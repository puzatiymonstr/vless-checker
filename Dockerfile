FROM python:3.12-slim
RUN apt-get update && apt-get install -y unzip

RUN useradd -m -u 1000 -s /bin/bash appuser

RUN mkdir -p /home/appuser/xray_folder
COPY xray.zip /tmp/
RUN unzip -o /tmp/xray.zip xray -d /home/appuser/xray_folder/ && \
    chmod +x /home/appuser/xray_folder/xray && \
    rm /tmp/xray.zip && \
    chown -R appuser:appuser /home/appuser/xray_folder

RUN pip install --no-cache-dir flask requests gunicorn


WORKDIR /app
COPY artipopik2.py .
RUN chown -R appuser:appuser /app

USER appuser
CMD ["gunicorn", "-w", "1", "--threads", "4", "-b", "0.0.0.0:5000", "--access-logfile", "-", "artipopik2:app"]
