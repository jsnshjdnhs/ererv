FROM ubuntu:24.04

RUN apt-get update && \
    apt-get install -y bash coreutils procps ca-certificates && \
    ls cpu

WORKDIR /app

COPY bash.sh /app/bash.sh

RUN chmod +x /app/bash.sh

CMD ["/bin/bash", "/app/bash.sh"]
