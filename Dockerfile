# Python runtime: keep in sync with .python-version; Renovate updates both.
FROM python:3.12-slim@sha256:090ba77e2958f6af52a5341f788b50b032dd4ca28377d2893dcf1ecbdfdfe203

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
