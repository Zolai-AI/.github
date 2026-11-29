#!/usr/bin/env bash
# Zolai Services Management Menu
# Controls: zolai-core (API), zolai-tts (web UI), zolai-explorer (Studio), zolai-web, zolai-landing, zolai-journey
#
# No services are auto-started when the menu opens.
# Each service is started/stopped only when you select it from the menu.

set -uo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m'

# Paths
ROOT="/home/peter/Documents/Projects/zolai-ai"
CORE_DIR="$ROOT/zolai-core"
TTS_DIR="$ROOT/zolai-tts"
TTS_WEB_DIR="$ROOT/zolai-tts/web"
EXPLORER_DIR="$ROOT/zolai-explorer"
AI_KIT_DIR="$ROOT/zolai-ai-kit"
WEB_DIR="$ROOT/zolai-web"
LANDING_DIR="$ROOT/zolai-landing"
JOURNEY_DIR="$ROOT/zolai-journey"

# PID file directory
PID_DIR="/tmp/zolai-pids"
mkdir -p "$PID_DIR"

# Service ports
CORE_PORT=8000
TTS_WEB_PORT=5174
EXPLORER_PORT=5173
WEB_PORT=3000
LANDING_PORT=4321
JOURNEY_PORT=5175

# Log directory
LOG_DIR="/tmp/zolai-logs"
mkdir -p "$LOG_DIR"

# Helper functions
log() { echo -e "${GREEN}[$(date '+%H:%M:%S')]${NC} $*"; }
warn() { echo -e "${YELLOW}[$(date '+%H:%M:%S')] WARN:${NC} $*"; }
error() { echo -e "${RED}[$(date '+%H:%M:%S')] ERROR:${NC} $*"; }
info() { echo -e "${CYAN}[$(date '+%H:%M:%S')] INFO:${NC} $*"; }

# Check if process is running by PID file
is_running() {
    local pid_file="$1"
    if [[ -f "$pid_file" ]]; then
        local pid=$(cat "$pid_file" 2>/dev/null)
        if [[ -n "$pid" ]] && kill -0 "$pid" 2>/dev/null; then
            echo "$pid"
            return 0
        fi
    fi
    return 1
}

# Get PID by port
get_pid_by_port() {
    local port="$1"
    lsof -ti:"$port" 2>/dev/null | head -1
}

# Check if a port is reachable (actual health check)
is_port_reachable() {
    local port="$1"
    local host="${2:-127.0.0.1}"
    timeout 2 bash -c "echo > /dev/tcp/${host}/${port}" 2>/dev/null
}

# Wait for a port to become reachable (up to max_wait seconds)
wait_for_port() {
    local port="$1"
    local max_wait="${2:-15}"
    local elapsed=0
    while [[ $elapsed -lt $max_wait ]]; do
        if is_port_reachable "$port"; then
            return 0
        fi
        sleep 1
        elapsed=$((elapsed + 1))
    done
    return 1
}

# Start a service
start_service() {
    local name="$1"
    local dir="$2"
    local cmd="$3"
    local port="$4"
    local pid_file="$PID_DIR/$name.pid"
    local log_file="$LOG_DIR/$name.log"

    if pid=$(is_running "$pid_file"); then
        warn "$name already running (PID: $pid)"
        return 0
    fi

    if pid=$(get_pid_by_port "$port"); then
        warn "$name port $port occupied by PID $pid"
        return 1
    fi

    log "Starting $name on port $port..."
    cd "$dir"
    nohup bash -c "$cmd" >>"$log_file" 2>&1 &
    local new_pid=$!
    echo "$new_pid" > "$pid_file"
    # Wait for the port to become reachable (actual health check)
    # Vite can take 15-30s to start; uvicorn is faster
    local wait_time=15
    case "$name" in
        core) wait_time=10 ;;
        *) wait_time=20 ;;
    esac
    if wait_for_port "$port" "$wait_time"; then
        log "$name started (PID: $new_pid, port: $port reachable)"
        return 0
    else
        error "$name failed to start — port $port not reachable after ${wait_time}s. Check $log_file"
        rm -f "$pid_file"
        return 1
    fi
}

# Stop a service (force-kill: SIGTERM then SIGKILL, plus process group)
stop_service() {
    local name="$1"
    local port="$2"
    local pid_file="$PID_DIR/$name.pid"
    local stopped=0

    if pid=$(is_running "$pid_file"); then
        log "Stopping $name (PID: $pid)..."
        kill -TERM "$pid" 2>/dev/null && stopped=1
        sleep 1
        if kill -0 "$pid" 2>/dev/null; then
            warn "$name did not stop gracefully, force killing..."
            kill -KILL "$pid" 2>/dev/null && stopped=1
            sleep 1
            if kill -0 "$pid" 2>/dev/null; then
                error "$name could not be killed (PID: $pid)"
            fi
        fi
        # Also kill any child processes in the same group
        kill -KILL -"$pid" 2>/dev/null || true
    fi

    if pid=$(get_pid_by_port "$port"); then
        log "Stopping $name on port $port (PID: $pid)..."
        kill -TERM "$pid" 2>/dev/null && stopped=1
        sleep 1
        if kill -0 "$pid" 2>/dev/null; then
            warn "$name on port $port did not stop gracefully, force killing..."
            kill -KILL "$pid" 2>/dev/null && stopped=1
            sleep 1
            if kill -0 "$pid" 2>/dev/null; then
                error "$name on port $port could not be killed (PID: $pid)"
            fi
        fi
        kill -KILL -"$pid" 2>/dev/null || true
    fi

    rm -f "$pid_file"
    if [[ $stopped -eq 1 ]]; then
        log "$name stopped"
    else
        info "$name was not running"
    fi
    return 0
}

# Show service status (real port check, not just PID)
status_service() {
    local name="$1"
    local port="$2"
    local pid_file="$PID_DIR/$name.pid"

    if is_port_reachable "$port"; then
        echo -e "  ${GREEN}●${NC} $name: RUNNING (port: $port reachable)"
        return 0
    elif pid=$(is_running "$pid_file"); then
        echo -e "  ${YELLOW}●${NC} $name: PID alive ($pid) but port $port NOT reachable"
        return 0
    elif pid=$(get_pid_by_port "$port"); then
        echo -e "  ${YELLOW}●${NC} $name: RUNNING on port $port (PID: $pid, no PID file)"
        return 0
    else
        echo -e "  ${RED}●${NC} $name: STOPPED"
        return 0
    fi
}

# Show logs
show_logs() {
    local name="$1"
    local lines="${2:-50}"
    local log_file="$LOG_DIR/$name.log"
    if [[ -f "$log_file" ]]; then
        tail -n "$lines" "$log_file"
    else
        warn "No log file for $name"
    fi
}

# Follow logs
follow_logs() {
    local name="$1"
    local log_file="$LOG_DIR/$name.log"
    if [[ -f "$log_file" ]]; then
        tail -f "$log_file"
    else
        warn "No log file for $name"
    fi
}

# ===== Service-specific start commands with HOT RELOAD =====

# Core API: uvicorn with --reload --reload-dir for hot reload
start_core() {
    start_service "core" "$CORE_DIR" \
        "source .venv/bin/activate 2>/dev/null || true; python -m uvicorn zolai.api.server:app --host 0.0.0.0 --port $CORE_PORT --reload --reload-dir zolai" \
        "$CORE_PORT"
}

# TTS Web UI: Vite dev server with hot reload
start_tts_web() {
    start_service "tts-web" "$TTS_WEB_DIR" \
        "bun run dev --port $TTS_WEB_PORT --host 0.0.0.0" \
        "$TTS_WEB_PORT"
}

# Explorer Studio: Vite dev server with hot reload
start_explorer() {
    start_service "explorer" "$EXPLORER_DIR" \
        "bun run dev --port $EXPLORER_PORT --host 0.0.0.0" \
        "$EXPLORER_PORT"
}

# Web App: Vite/Next.js dev server with hot reload
start_web() {
    if [[ -f "$WEB_DIR/package.json" ]]; then
        start_service "web" "$WEB_DIR" \
            "bun run dev --port $WEB_PORT --host 0.0.0.0" \
            "$WEB_PORT"
    else
        warn "web: package.json not found"
    fi
}

# Landing Page: Vite dev server with hot reload
start_landing() {
    if [[ -f "$LANDING_DIR/package.json" ]]; then
        start_service "landing" "$LANDING_DIR" \
            "bun run dev --port $LANDING_PORT --host 0.0.0.0" \
            "$LANDING_PORT"
    else
        warn "landing: package.json not found"
    fi
}

# Journey: Vite dev server with hot reload
start_journey() {
    if [[ -f "$JOURNEY_DIR/package.json" ]]; then
        start_service "journey" "$JOURNEY_DIR" \
            "bun run dev --port $JOURNEY_PORT --host 0.0.0.0" \
            "$JOURNEY_PORT"
    else
        warn "journey: package.json not found"
    fi
}

# ===== Service Submenu =====
service_submenu() {
    local name="$1"
    local port="$2"
    local start_fn="$3"
    local log_name="$4"

    while true; do
        clear
        echo -e "${MAGENTA}=== $name Service (port $port) ===${NC}"
        status_service "$log_name" "$port" || true
        echo
        echo "  1) Start (with hot reload)"
        echo "  2) Stop"
        echo "  3) Restart"
        echo "  4) Show logs (last 50)"
        echo "  5) Follow logs (Ctrl+C to exit)"
        echo "  0) Back to main menu"
        echo
        read -rp "Choice: " choice
        case $choice in
            1) $start_fn || true ;;
            2) stop_service "$log_name" "$port" || true ;;
            3) stop_service "$log_name" "$port" || true; sleep 1; $start_fn || true ;;
            4) show_logs "$log_name" 50; read -rp "Press Enter..." ;;
            5) follow_logs "$log_name" ;;
            0) break ;;
            *) error "Invalid choice" ;;
        esac
    done
}

# Run tests
run_tests() {
    local repo="$1"
    local dir="$2"
    log "Running tests for $repo..."
    cd "$dir"
    case $repo in
        core)
            PYTHONPATH=. python -m pytest -v 2>&1 | head -100 || true ;;
        tts)
            PYTHONPATH=src python -m pytest -v 2>&1 | head -100 || true ;;
        explorer)
            bun test 2>&1 | head -100 || true ;;
    esac
    read -rp "Press Enter to continue..."
}

# Main Menu
show_menu() {
    clear
    echo -e "${MAGENTA}╔══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${MAGENTA}║           ZOLAI SERVICES MANAGEMENT MENU                     ║${NC}"
    echo -e "${MAGENTA}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo
    echo -e "${CYAN}Services Status (all with HOT RELOAD):${NC}"
    status_service "core" "$CORE_PORT" || true
    status_service "tts-web" "$TTS_WEB_PORT" || true
    status_service "explorer" "$EXPLORER_PORT" || true
    status_service "web" "$WEB_PORT" || true
    status_service "landing" "$LANDING_PORT" || true
    status_service "journey" "$JOURNEY_PORT" || true
    echo
    echo -e "${CYAN}Quick Actions:${NC}"
    echo "  1) Start ALL services (with hot reload)"
    echo "  2) Stop ALL services"
    echo "  3) Restart ALL services"
    echo "  4) Show ALL logs (last 50 lines)"
    echo
    echo -e "${CYAN}Individual Service Control (Hot Reload Enabled):${NC}"
    echo "  5)  Core API        (port $CORE_PORT)      [uvicorn --reload]"
    echo "  6)  TTS Web UI      (port $TTS_WEB_PORT)   [vite dev]"
    echo "  7)  Explorer/Studio (port $EXPLORER_PORT)  [vite dev]"
    echo "  8)  Web App         (port $WEB_PORT)       [vite/next dev]"
    echo "  9)  Landing Page    (port $LANDING_PORT)   [vite dev]"
    echo "  10) Journey         (port $JOURNEY_PORT)   [vite dev]"
    echo
    echo -e "${CYAN}Development:${NC}"
    echo "  11) Run tests (core)"
    echo "  12) Run tests (tts)"
    echo "  13) Run tests (explorer)"
    echo "  14) Typecheck (explorer)"
    echo "  15) Build (explorer)"
    echo "  16) Sync deps (all)"
    echo
    echo -e "${CYAN}System:${NC}"
    echo "  17) Show all processes"
    echo "  18) Clean PID/log files"
    echo "  19) Edit this menu"
    echo "  0)  Exit"
    echo
}

main() {
    while true; do
        show_menu || true
        read -rp "Choice: " choice
        case $choice in
            1)
                start_core || true
                start_tts_web || true
                start_explorer || true
                start_web || true
                start_landing || true
                start_journey || true
                read -rp "Press Enter..."
                ;;
            2)
                stop_service "core" "$CORE_PORT" || true
                stop_service "tts-web" "$TTS_WEB_PORT" || true
                stop_service "explorer" "$EXPLORER_PORT" || true
                stop_service "web" "$WEB_PORT" || true
                stop_service "landing" "$LANDING_PORT" || true
                stop_service "journey" "$JOURNEY_PORT" || true
                read -rp "Press Enter..."
                ;;
            3)
                stop_service "core" "$CORE_PORT" || true
                stop_service "tts-web" "$TTS_WEB_PORT" || true
                stop_service "explorer" "$EXPLORER_PORT" || true
                stop_service "web" "$WEB_PORT" || true
                stop_service "landing" "$LANDING_PORT" || true
                stop_service "journey" "$JOURNEY_PORT" || true
                sleep 2
                start_core || true
                start_tts_web || true
                start_explorer || true
                start_web || true
                start_landing || true
                start_journey || true
                read -rp "Press Enter..."
                ;;
            4)
                for svc in core tts-web explorer web landing journey; do
                    echo -e "\n${CYAN}=== $svc ===${NC}"
                    show_logs "$svc" 30 || true
                done
                read -rp "Press Enter..."
                ;;
            5) service_submenu "Core API" "$CORE_PORT" start_core "core" ;;
            6) service_submenu "TTS Web UI" "$TTS_WEB_PORT" start_tts_web "tts-web" ;;
            7) service_submenu "Explorer/Studio" "$EXPLORER_PORT" start_explorer "explorer" ;;
            8) service_submenu "Web App" "$WEB_PORT" start_web "web" ;;
            9) service_submenu "Landing Page" "$LANDING_PORT" start_landing "landing" ;;
            10) service_submenu "Journey" "$JOURNEY_PORT" start_journey "journey" ;;
            11) run_tests "core" "$CORE_DIR" ;;
            12) run_tests "tts" "$TTS_DIR" ;;
            13) run_tests "explorer" "$EXPLORER_DIR" ;;
            14)
                log "Typechecking explorer..."
                cd "$EXPLORER_DIR" && bun run typecheck || true
                read -rp "Press Enter..."
                ;;
            15)
                log "Building explorer..."
                cd "$EXPLORER_DIR" && bun run build || true
                read -rp "Press Enter..."
                ;;
            16)
                log "Syncing dependencies..."
                cd "$AI_KIT_DIR" && bun install || true
                cd "$EXPLORER_DIR" && bun install || true
                cd "$WEB_DIR" && bun install 2>/dev/null || true
                cd "$LANDING_DIR" && bun install 2>/dev/null || true
                cd "$JOURNEY_DIR" && bun install 2>/dev/null || true
                cd "$TTS_WEB_DIR" && bun install 2>/dev/null || true
                cd "$CORE_DIR" && pip install -e . 2>&1 | tail -5 || true
                cd "$TTS_DIR" && pip install -e . 2>&1 | tail -5 || true
                read -rp "Press Enter..."
                ;;
            17)
                echo -e "\n${CYAN}All Zolai processes:${NC}"
                ps aux | grep -E "(zolai|uvicorn|vite|bun.*dev)" | grep -v grep || echo "None found"
                read -rp "Press Enter..."
                ;;
            18)
                rm -rf "$PID_DIR" "$LOG_DIR"
                mkdir -p "$PID_DIR" "$LOG_DIR"
                log "Cleaned PID and log directories"
                read -rp "Press Enter..."
                ;;
            19)
                ${EDITOR:-vim} "$0"
                ;;
            0)
                log "Goodbye!"
                exit 0
                ;;
            *)
                error "Invalid choice: $choice"
                sleep 1
                ;;
        esac
    done
}

main
