FROM registry.access.redhat.com/ubi10:latest AS builder

RUN dnf -y install \
    fuse            \
    fuse-libs       \ 
    nspr            \
    nss             \
    atk             \
    at-spi2-atk     \
    cups-libs       \ 
    libdrm          \
    libxkbcommon    \
    libXcomposite   \
    libXdamage      \
    libXfixes       \
    libXrandr       \
    mesa-libgbm     \
    alsa-lib        \
    pango           \
    cairo           \
    gtk3            \
    dbus-libs       \
    libatomic       \
    && dnf clean all

WORKDIR /app/lmstudio/

RUN curl -L -o lmstudio-linux-x64.AppImage https://lmstudio.ai/download/latest/linux/x64

RUN chmod +x lmstudio-linux-x64.AppImage

CMD ./lmstudio-linux-x64.AppImage --no-sandbox