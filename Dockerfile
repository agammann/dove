FROM node:26.13.1-alpine AS frontend
WORKDIR /frontend
RUN npm install --global pnpm@10.16.1
COPY frontend/package.json frontend/pnpm-lock.yaml frontend/pnpm-workspace.yaml ./
RUN pnpm install --frozen-lockfile
COPY frontend/ ./
RUN pnpm build

FROM python:3.15.3-slim@sha256:0f67aa500f18586fe4e9bb124c4431661e28e5254fddab76027fc8b8fc751b8a
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
WORKDIR /app/backend
COPY backend/requirements.txt ./
RUN pip install --no-cache-dir --require-hashes -r requirements.txt
COPY backend/ ./
COPY --from=frontend /frontend/dist /app/frontend/dist
RUN useradd --create-home --uid 10001 dove && mkdir -p /data/objects && chown -R dove:dove /data /app
USER dove
EXPOSE 8000
CMD ["python", "-m", "uvicorn", "dove.main:app", "--host", "0.0.0.0", "--port", "8000", "--no-access-log"]
