# Pull the official Crafty Controller image
FROM registry.gitlab.com/crafty-controller/crafty-4:latest

# Switch to root to fix directory ownership
USER root

# Create config folder and give ownership to the 'crafty' user (UID 1000)
RUN mkdir -p /crafty/app/config && chown -R 1000:1000 /crafty/app/config

# Switch back to the non-root crafty user for security
USER crafty
