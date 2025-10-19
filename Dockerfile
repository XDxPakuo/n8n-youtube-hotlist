FROM n8nio/n8n:latest

# Set timezone (optional)
ENV GENERIC_TIMEZONE="Asia/Shanghai"
ENV N8N_PORT=5678

# Copy entrypoint and workflows
COPY entrypoint.sh /entrypoint.sh
COPY workflows /workflows

RUN chmod +x /entrypoint.sh

EXPOSE 5678

# Start n8n (import workflows first, then run)
CMD ["/entrypoint.sh"]
