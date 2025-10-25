# Gunakan image Debian 12 (Bookworm)
FROM debian:12

# Set environment agar tidak interaktif saat build
ENV DEBIAN_FRONTEND=noninteractive

# Update dan install paket dasar
RUN apt update && apt install -y \
    bash \
    curl \
    wget \
    vim \
    net-tools \
    iputils-ping \
    ca-certificates && \
    rm -rf /var/lib/apt/lists/*

# Set direktori kerja
WORKDIR /root

# Jalankan bash saat container dijalankan
CMD ["/bin/bash"]
