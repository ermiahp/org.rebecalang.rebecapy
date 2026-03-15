# Multi-architecture Dockerfile for RebecaPy
# Supports linux/amd64 and linux/arm64 (Intel & Apple Silicon)
#
# Build:       docker build -t rebecapy .
# Run:         docker run rebecapy
# Run sample:  docker run rebecapy samples/basics/list.rebeca
# Run own file: docker run -v /path/to/your/file.rebeca:/app/input.rebeca rebecapy input.rebeca
#
# Cross-platform build (requires buildx):
#   docker buildx build --platform linux/amd64,linux/arm64 -t rebecapy .

FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY src/ src/
COPY apps/ apps/
COPY samples/ samples/

ENV PYTHONPATH=/app/src:/app/apps/rebeca

ENTRYPOINT ["python", "apps/rebeca/rebeca.py"]
CMD ["samples/basics/helloworld.rebeca"]
