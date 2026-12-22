FROM python:3.11-slim

RUN useradd -m -u 1000 appuser

WORKDIR /app

COPY app/requirements.txt .

RUN pip install --no-cache-dir --upgrade pip wheel \
    && pip install --no-cache-dir -r requirements.txt \
    && pip install --no-cache-dir --upgrade "setuptools>=78.1.1"

COPY app/ .
COPY dashboard/ ./dashboard/
COPY history/ ./history/

USER appuser

EXPOSE 5000

CMD ["python", "app.py"]
