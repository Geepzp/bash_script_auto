#!/bin/bash

# Function to display informational messages
log_info() {
    local message="$1"

    echo "[INFO] $(date '+%Y-%m-%d %H:%M:%S') $message"
}

# Function to display warning messages
log_warning() {
    local message="$1"

    echo "[WARNING] $(date '+%Y-%m-%d %H:%M:%S') $message"
}

# Function to display error messages
log_error() {
    local message="$1"

    echo "[ERROR] $(date '+%Y-%m-%d %H:%M:%S') $message" >&2
}

# Function to create directories
create_directory() {
    local directory="$1"

    if [[ -d "$directory" ]]; then
        log_info "Directory already exists: $directory"
    else
        mkdir -p -- "$directory" || return 1
        log_info "Directory created: $directory"
    fi
}

# Function to create files
create_file() {
    local filename="$1"
    local content="$2"

    if [[ -L "$filename" ]]; then
        log_error "Symbolic links are not allowed: $filename"
        return 1
    elif [[ -f "$filename" ]]; then
        log_info "File already exists: $filename"
    elif [[ -e "$filename" ]]; then
        log_error "Path is not a regular file: $filename"
        return 1
    else
        touch -- "$filename" || return 1
        echo "$content" > "$filename" || return 1
        log_info "File created: $filename"
    fi
}

# Function to compare usage against a threshold
check_threshold() {
    local resource="$1"
    local usage="$2"
    local threshold="$3"

    if [[ "$usage" -ge "$threshold" ]]; then
        log_warning "$resource usage is high: $usage%"
        return 1
    else
        log_info "$resource usage is normal: $usage%"
        return 0
    fi
}
