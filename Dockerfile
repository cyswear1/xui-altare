FROM cloudflare/cloudflared:latest AS cf
FROM ghcr.io/mhsanaei/3x-ui:latest
ENV XUI_DB_FOLDER=/home/container/db \
    XUI_LOG_FOLDER=/home/container/log
WORKDIR /home/container/app
COPY --from=cf /usr/local/bin/cloudflared /usr/local/bin/cloudflared
ENTRYPOINT ["/bin/sh", "-c", "mkdir -p /home/container/db /home/container/log /home/container/app && cp -rn /app/* /home/container/app/ && /usr/local/bin/cloudflared tunnel --no-autoupdate run --token eyJhIjoiNjU1ZTM2MjU0M2EyMGM1ZDMwMmNkNTEyM2U2NzVkZGIiLCJ0IjoiMDUwZGJmOWItM2IwZS00ZDM4LWE5NzgtOWM2ZGU4MjJlYTlhIiwicyI6Ik1UY3dObVZoT0RRdE9ERTNNQzAwTlRsa0xXRmlOell0TVRGaE1qSm1NRGN5WW1NeiJ9 & /home/container/app/x-ui setting -port 26278 && /home/container/app/x-ui run"]
