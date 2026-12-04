FROM caddy:alpine

# Install apache2-utils for htpasswd (bcrypt password hashing)
RUN apk add --no-cache apache2-utils

# Copy configuration files
COPY Caddyfile /etc/caddy/Caddyfile
COPY startup.sh /scripts/startup.sh

# Fix CRLF → LF in case of Windows line endings
RUN sed -i 's/\r//' /scripts/startup.sh
RUN sed -i 's/\r//' /etc/caddy/Caddyfile

# Make startup script executable
RUN chmod +x /scripts/startup.sh

# Create directory for generated configs
RUN mkdir -p /etc/caddy/generated

ENTRYPOINT ["/scripts/startup.sh"]