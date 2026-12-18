FROM python:3.13-slim
WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
COPY pyproject.toml uv.lock ./
RUN pip install --no-cache-dir uv && uv export --frozen --no-dev --no-emit-project --no-hashes -o requirements.txt && pip install --no-cache-dir -r requirements.txt && pip uninstall -y uv
COPY app.py index.html ./
EXPOSE 8000
CMD sh -c 'uvicorn app:app --host 0.0.0.0 --port ${PORT:-8000}'
