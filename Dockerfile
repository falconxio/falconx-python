# syntax=docker/dockerfile:1
FROM python:3.12-slim
WORKDIR /app

# setup.py reads README.md, so both are needed to install the package.
# `requests` is imported by falconx.client but not declared in setup.py.
COPY setup.py README.md ./
COPY falconx ./falconx
RUN pip install --no-cache-dir requests . \
 && useradd --create-home --uid 10001 app
USER app

# Smoke test: the package imports. Override CMD to run your own script.
CMD ["python", "-c", "import falconx; print('falconx package import ok')"]
