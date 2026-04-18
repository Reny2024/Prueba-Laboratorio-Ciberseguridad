FROM mcr.microsoft.com/devcontainers/base:ubuntu
RUN apt-get update && apt-get install -y wget unzip
RUN wget https://github.com/gophish/gophish/releases/download/v0.12.1/gophish-v0.12.1-linux-64bit.zip && \
    unzip gophish-v0.12.1-linux-64bit.zip -d /opt/gophish && \
    rm gophish-v0.12.1-linux-64bit.zip && \
    chmod +x /opt/gophish/gophish
RUN wget https://github.com/mailhog/MailHog/releases/download/v1.0.1/MailHog_linux_amd64 && \
    mv MailHog_linux_amd64 /usr/local/bin/mailhog && \
    chmod +x /usr/local/bin/mailhog
