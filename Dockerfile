FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    XISHU_HOST=0.0.0.0 \
    XISHU_PORT=8080 \
    XISHU_DB_PATH=/data/xishu.db

WORKDIR /app

# The GitHub repository also contains the complete source archive so it can be
# restored with one click. Extract it during image build for cloud deployment.
COPY xishu-topic-radar-source.zip /tmp/xishu-source.zip
RUN python -c "import zipfile; zipfile.ZipFile('/tmp/xishu-source.zip').extractall('/app')" \
    && rm /tmp/xishu-source.zip \
    && mkdir -p /data

VOLUME ["/data"]
EXPOSE 8080

CMD ["python", "server.py", "--host", "0.0.0.0", "--port", "8080"]

