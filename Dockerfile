FROM alpine:latest

# نصب پیش‌نیازها
RUN apk add --no-cache wget unzip curl

# دانلود هسته Xray
RUN wget -O /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip && \
    unzip /tmp/xray.zip -d /usr/local/bin/ && \
    rm /tmp/xray.zip && \
    chmod +x /usr/local/bin/xray

# پورت پیش‌فرض رندر
ENV PORT=8080

# کپی کردن فایل اجرا
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

CMD ["/entrypoint.sh"]
