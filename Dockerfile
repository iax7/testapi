FROM python:3.13-slim
ARG app_version

LABEL maintainer="IAX"
LABEL version="${app_version}"
ENV APP_VERSION=${app_version}

WORKDIR /project

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 8000
CMD ["gunicorn", "-b", "0.0.0.0:8000", "api:APP"]
