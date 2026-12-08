# Python runtime: keep in sync with .python-version; Renovate updates both.
FROM python:3.15-slim@sha256:08a4c22c92b79ec821a7ad49768480039ee5b7accac3955228e75366e30abc8e

ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1
ENV PIP_ROOT_USER_ACTION ignore
WORKDIR /app
COPY . /app

RUN pip install --no-cache --upgrade pip \
 && pip install --no-cache /app \
 && addgroup --system app && adduser --system --group app \
 && mkdir -p /tmp/ca-pwt \
 && chown -R app:app /tmp/ca-pwt

USER app

VOLUME /tmp/ca-pwt

ENTRYPOINT ["ca-pwt"]
