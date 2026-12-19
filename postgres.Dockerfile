FROM postgres:18@sha256:d1c808ec33bc29f4c3cc461e6fb551b6c3573efa740e807b65834d349df1959d

RUN apt-get update && \
    apt-get install -y --no-install-recommends postgresql-16-pgvector && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /docker-entrypoint-initdb.d
ADD create_extension.sql /docker-entrypoint-initdb.d