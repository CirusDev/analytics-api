# Use the official Python 3.9 image as the base
FROM python:3.13.9

# Create and activate a virtual environment
RUN python -m venv /venv
ENV PATH="/venv/Scripts:$PATH"

# Upgrade pip in the virtual environment
RUN pip install --upgrade pip

# Set environment variables to optimize Python behavior
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Create and set the working directory
RUN mkdir -p /code
WORKDIR /code

# Copy and install requirements
COPY requirements.txt /tmp/requirements.txt
RUN pip install -r /tmp/requirements.txt

# Copy the application source code
COPY ./src /code

# Define default arguments for host and port
ARG RUN_HOST=0.0.0.0
ARG RUN_PORT=8002
ENV HOST=$RUN_HOST
ENV PORT=$RUN_PORT

# Command to run the application with Gunicorn and Uvicorn
CMD ["sh","-c","gunicorn -k uvicorn.workers.UvicornWorker -b ${RUN_HOST}:${RUN_PORT} main:app"]
