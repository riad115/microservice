#!/bin/bash
# Install Microsoft cpprestsdk (Casablanca) for Ubuntu
# https://github.com/Microsoft/cpprestsdk

set -e

# Check for Ubuntu/Debian
if ! command -v apt-get &> /dev/null; then
    echo "Error: This script requires apt-get (Ubuntu/Debian)"
    exit 1
fi

INSTALL_FROM_SOURCE="${INSTALL_FROM_SOURCE:-0}"
CPPREST_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/cpprestsdk"

install_via_apt() {
    echo "Installing cpprestsdk via apt..."
    sudo apt-get update
    sudo apt-get install -y libcpprest-dev
    echo "cpprestsdk installed successfully via apt."
}

install_from_source() {
    echo "Installing build dependencies..."
    sudo apt-get update
    sudo apt-get install -y \
        g++ \
        git \
        cmake \
        ninja-build \
        libboost-atomic-dev \
        libboost-thread-dev \
        libboost-system-dev \
        libboost-date-time-dev \
        libboost-regex-dev \
        libboost-filesystem-dev \
        libboost-random-dev \
        libboost-chrono-dev \
        libboost-serialization-dev \
        libwebsocketpp-dev \
        openssl \
        libssl-dev

    echo "Cloning cpprestsdk..."
    if [ -d "$CPPREST_DIR" ]; then
        echo "Directory $CPPREST_DIR already exists. Pulling latest..."
        cd "$CPPREST_DIR"
        git pull
    else
        git clone https://github.com/Microsoft/cpprestsdk.git "$CPPREST_DIR"
        cd "$CPPREST_DIR"
    fi

    echo "Building cpprestsdk..."
    mkdir -p build
    cd build
    cmake -G Ninja .. -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=ON
    ninja

    echo "Installing cpprestsdk..."
    sudo ninja install
    sudo ldconfig

    echo "cpprestsdk installed successfully from source."
}

if [ "$INSTALL_FROM_SOURCE" = "1" ]; then
    install_from_source
else
    install_via_apt
fi
