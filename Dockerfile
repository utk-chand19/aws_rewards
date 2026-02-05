# Use official PHP CLI image
FROM php:8.2-cli

# Set working directory
WORKDIR /app

# Copy project files
COPY . /app

# Create logs directory
RUN mkdir -p /app/logs && chmod -R 755 /app/logs

# Use Render's dynamic port
CMD sh -c "php -S 0.0.0.0:${PORT:-8000}"
