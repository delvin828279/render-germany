#!/bin/sh

# دریافت UUID از تنظیمات رندر
UUID=${UUID:-"90cd4a77-141a-43c9-991b-08263cfe9c10"}
PORT=${PORT:-8080}

echo "Starting Xray on port $PORT with UUID: $UUID"

# ساخت کانفیگ
cat << EOF > /config.json
{
  "log": { "loglevel": "warning" },
  "inbounds": [
    {
      "port": $PORT,
      "protocol": "vless",
      "settings": {
        "clients": [ { "id": "$UUID", "level": 0 } ],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": { "path": "/" }
      }
    }
  ],
  "outbounds": [ { "protocol": "freedom" } ]
}
EOF

# اجرا
/usr/local/bin/xray -config /config.json
