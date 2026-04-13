FROM python:3.9-slim

WORKDIR /app

# Install flask directly
RUN pip install --no-cache-dir flask

COPY app.py .

# We use 0.0.0.0 so it listens on all network interfaces
EXPOSE 5000

CMD ["python", "app.py"]