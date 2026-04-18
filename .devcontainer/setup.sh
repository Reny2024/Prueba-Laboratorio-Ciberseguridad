#!/bin/bash
# 1. Descargar MailHog si no existe
if [ ! -f "MailHog" ]; then
    wget -q https://github.com/mailhog/MailHog/releases/download/v1.0.1/MailHog_linux_amd64 -O MailHog
    chmod +x MailHog
fi

# 2. Descargar y extraer Gophish si no existe
if [ ! -d "gophish" ]; then
    wget -q https://github.com/gophish/gophish/releases/download/v0.12.1/gophish-v0.12.1-linux-64bit.zip
    unzip -q gophish-v0.12.1-linux-64bit.zip -d gophish
    chmod +x gophish/gophish
fi

# 3. Iniciar servicios en segundo plano
./MailHog -ui-bind-addr 0.0.0.0:8025 -api-bind-addr 0.0.0.0:8025 > /dev/null 2>&1 &
./gophish/gophish > /dev/null 2>&1 &