# Pull the official Crafty Controller image
FROM binhex/arch-crafty-4

# Switch to root to fix directory ownership
USER root

# Create the 'crafty' user (UID 1000) since binhex/arch-crafty-4 does not include it
RUN useradd -u 1000 -m -s /bin/bash crafty || true

# Create config folder and give ownership to the 'crafty' user (UID 1000)
RUN mkdir -p /crafty/app/config && chown -R 1000:1000 /crafty/app/config

# Switch back to the non-root crafty user for security
USER crafty
