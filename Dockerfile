# Use official PHP CLI image
FROM php:8.2-cli

# Set working directory
WORKDIR /app

# Copy project files into container
COPY . /app

# Create logs directory and set permissions
RUN mkdir -p /app/logs && chmod -R 755 /app/logs

# Expose port
EXPOSE 8000

# Start PHP built-in server
CMD ["php", "-S", "0.0.0.0:8000"]