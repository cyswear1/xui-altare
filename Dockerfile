FROM ghcr.io/mhsanaei/3x-ui:latest
ENV XUI_DB_FOLDER=/home/container/db \
    XUI_LOG_FOLDER=/home/container/log
ENTRYPOINT ["/bin/sh", "-c", "mkdir -p /home/container/db /home/container/log && /app/x-ui setting -port 25489 && /app/x-ui run"]
