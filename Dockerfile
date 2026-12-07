# Base image from the AWS ECR public mirror of Docker's official images, not Docker Hub,
# which rate-limits anonymous pulls.
FROM public.ecr.aws/docker/library/python:3.14-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Pull in Debian security fixes that are newer than the base image, so the vulnerability scan in
# CI has nothing fixable left to report.
RUN apt-get update \
 && apt-get upgrade -y --no-install-recommends \
 && rm -rf /var/lib/apt/lists/*

# A numeric, non-root user. Kubernetes can only verify "runAsNonRoot" against a numeric uid,
# so the manifest pins the same 10001.
RUN groupadd --gid 10001 app \
 && useradd --uid 10001 --gid 10001 --no-create-home --shell /usr/sbin/nologin app

WORKDIR /app
COPY requirements.txt .
# Install dependencies, then remove the build tooling. The running service does not need pip, and
# pip bundles copies of urllib3 and msgpack that scanners flag.
RUN pip install --no-cache-dir -r requirements.txt \
 && pip uninstall -y pip setuptools wheel
COPY app ./app

USER 10001:10001
EXPOSE 8080
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8080"]
