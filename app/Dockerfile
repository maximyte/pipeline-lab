FROM python:3.15-slim AS build
COPY requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir --target=/deps -r /tmp/requirements.txt

FROM python:3.15-slim
# В runtime не нужны pip и его встроенная копия setuptools
RUN python -m pip uninstall -y pip
WORKDIR /app
COPY --from=build /deps/ /app/
COPY app.py .
ARG APP_VERSION=dev
ENV APP_VERSION=${APP_VERSION} PYTHONDONTWRITEBYTECODE=1
USER 10001
EXPOSE 8000
CMD ["python", "-m", "flask", "--app", "app", "run", "--host", "0.0.0.0", "--port", "8000"]
