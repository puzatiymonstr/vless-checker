FROM python:3.12-slim

ARG XRAY_VERSION=26.11.9

RUN apt-get update && \
    apt-get install -y --no-install-recommends unzip curl ca-certificates && \
    rm -rf /var/lib/apt/lists/*

RUN useradd -m -u 1000 -s /bin/bash appuser

RUN mkdir -p /home/appuser/xray_folder && \
    curl -fsSL "https://github.com/XTLS/Xray-core/releases/download/v${XRAY_VERSION}/Xray-linux-64.zip" -o /tmp/xray.zip && \
    unzip -o /tmp/xray.zip xray -d /home/appuser/xray_folder/ && \
    chmod +x /home/appuser/xray_folder/xray && \
    rm -f /tmp/xray.zip && \
    chown -R appuser:appuser /home/appuser/xray_folder

RUN pip install --no-cache-dir flask requests gunicorn

WORKDIR /app
COPY artipopik2.py .
RUN chown -R appuser:appuser /app

USER appuser

CMD ["gunicorn", "-w", "1", "--threads", "4", "-b", "0.0.0.0:5000", "--access-logfile", "-", "artipopik2:app"]
