FROM python:3.11-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends dialog openssh-server \
    && echo "root:Docker!" | chpasswd \
    && chmod 755 /usr/local/bin

COPY sshd_config /etc/ssh/
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
EXPOSE 5000 2222
ENTRYPOINT ["./init.sh"]
