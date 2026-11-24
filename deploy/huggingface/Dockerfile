# DataChat Agent on a free Hugging Face Space (Docker). Copy this folder into the Space.
# It installs the latest code from GitHub; "Factory rebuild" in the Space picks up new pushes.
FROM python:3.12-slim

RUN apt-get update && apt-get install -y --no-install-recommends git \
    && rm -rf /var/lib/apt/lists/* \
    && pip install --no-cache-dir "datachat-agent @ git+https://github.com/Ashish-devl/Data-chat-agent@main"

# Spaces run as user 1000 with a read-only home; keep downloads in /tmp.
ENV PYTHONUNBUFFERED=1 HOME=/tmp MODELS_CACHE_DIR=/tmp/models PORT=7860 \
    JOBS_BACKEND=inline RATE_LIMIT_BACKEND=memory
EXPOSE 7860
CMD ["sh", "-c", "datachat-agent init-db && datachat-agent serve --host 0.0.0.0 --port $PORT"]
