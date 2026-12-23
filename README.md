cat << 'EOF' > ~/vpn_docker/README.md
# VLESS Checker

Веб-интерфейс на Flask + Gunicorn для проверки VLESS-ключей через Xray-core, упакованный в Docker Compose за обратным прокси Nginx.

## Архитектура
```text
Браузер ──> Nginx (:80, vpn-nginx) ──[Docker DNS]──> Gunicorn/Flask + Xray (:5000, izvini)
