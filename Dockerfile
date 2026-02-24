FROM alpine:latest

# Install tinyproxy and wget (for healthchecks)
RUN apk add --no-cache tinyproxy wget

# Create directories for configuration and runtime
RUN mkdir -p /etc/tinyproxy /var/run/tinyproxy /var/log/tinyproxy

# Expose tinyproxy port
EXPOSE 8888

# Run tinyproxy in foreground
CMD ["tinyproxy", "-d"]
