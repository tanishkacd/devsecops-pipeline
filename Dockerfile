FROM python:3.11-slim
RUN apt-get update \
    && apt-get upgrade -y \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -u 1000 appuser

WORKDIR /app

COPY app/requirements.txt .

RUN pip install --no-cache-dir --upgrade pip wheel \
    && pip install --no-cache-dir -r requirements.txt \
    && pip install --no-cache-dir --upgrade "setuptools==84.2.1" \
    && rm -f /usr/local/lib/python3.11/site-packages/pip/_vendor/vendor.txt \
    && rm -f /usr/local/lib/python3.11/site-packages/pip/_vendor/bom.cdx.json

COPY app/ .
COPY dashboard/ ./dashboard/
COPY history/ ./history/

USER appuser

EXPOSE 5000

CMD ["python", "app.py"]
