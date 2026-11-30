FROM debian:trixie-slim

# --no-install-recommends skips libstdc++-arm-none-eabi-newlib (~2.1GB),
# which is only needed to compile C++ code for the target.
# libnewlib-arm-none-eabi is a "Recommends" of gcc-arm-none-eabi but is
# required to link bare-metal binaries, so install it explicitly.
# The apt lists are removed in the same RUN so they don't end up in a layer.
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    gcc-arm-none-eabi \
    libnewlib-arm-none-eabi \
    build-essential \
    git \
    cmake \
    libgmp-dev libmpfr-dev libmpc-dev \
    zip \
    protobuf-c-compiler \
    python3 \
    python3-dev \
    python3-pyelftools \
    python3-usb \
    python3-pip \
    && rm -rf /var/lib/apt/lists/*

# Unfortunately, "--break-system-packages" is required to install a package
# system-wide. The recommended way to avoid this is to create and activate a
# venv but that seems redundant for a container where we're managing the
# environment. 
RUN pip install --break-system-packages --no-cache-dir \
    cryptography \
    pyhy \
    ar
