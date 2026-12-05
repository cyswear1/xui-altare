FROM ghcr.io/mhsanaei/3x-ui:latest
ENV XUI_DB_FOLDER=/home/container/db \
    XUI_LOG_FOLDER=/home/container/log
WORKDIR /home/container/app
ENTRYPOINT ["/bin/sh", "-c", "mkdir -p /home/container/db /home/container/log /home/container/app && cp -rn /app/* /home/container/app/ && /home/container/app/x-ui setting -port 26278 && /home/container/app/x-ui run"]
