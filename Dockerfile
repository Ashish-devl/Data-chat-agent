FROM python:3.12-slim

WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1

COPY pyproject.toml README.md ./
COPY packages ./packages
RUN pip install --no-cache-dir .

# The embedding model (~130 MB) goes inside the image: hosts with a throwaway disk (Render's
# free plan) would otherwise download it again on every start.
ENV MODELS_CACHE_DIR=/models
RUN python -c "from datachat_agent.core.embeddings import get_embedder; get_embedder().embed_query('warm up')"

EXPOSE 8000
# Hosts such as Railway set PORT; the worker service overrides this command.
CMD ["sh", "-c", "datachat-agent init-db && datachat-agent serve --host 0.0.0.0 --port ${PORT:-8000}"]
