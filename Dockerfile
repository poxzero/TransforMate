FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
# main.py moves to the repo root (/app) itself; CACHE_PATH points at the volume (e.g. /data)
CMD ["python", "src/main.py"]
