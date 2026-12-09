
FROM python:3.11-slim

WORKDIR /usr/app

RUN apt-get update && \
    apt-get install -y git && \
    rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir \
    dbt-core==1.9.4 \
    dbt-postgres==1.9.0

ENTRYPOINT ["dbt"]
