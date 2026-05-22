# Start mit Ubuntu
FROM ubuntu:latest

# Installiere benötigte Pakete: curl und nginx
RUN apt-get update && \
    apt-get install -y nginx vim iputils-ping && \
    apt-get clean

# Kopiere die Website-Dateien in das Standardverzeichnis von nginx
COPY index.html /var/www/html/index.html
COPY style.css /var/www/html/style.css
COPY script.js /var/www/html/script.js

# Starte nginx im Vordergrund
CMD ["nginx", "-g", "daemon off;"]
