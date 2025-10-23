source /venv/Scripts/activate

cd /code
RUN_HOST=${HOST:-0.0.0.0}
RUN_PORT=${PORT:-8000}

gunicorn -k uvicorn.workers.UvicornWorker -b $RUN_HOST:$RUN_PORT main:app