FROM postgres:16

RUN apt-get update \
 && apt-get install -y postgresql-16-cron \
 && rm -rf /var/lib/apt/lists/*

ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["postgres", "-c", "shared_preload_libraries=pg_cron", "-c", "cron.database_name=fin_control_db"]