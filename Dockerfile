# 1. On part de la boîte officielle de Paperclip
FROM ghcr.io/paperclipai/paperclip:latest

# 2. On passe en mode administrateur pour avoir le droit d'installer des choses
USER root

# 3. On installe Python, Pip, et enfin Hermes Agent
RUN apt-get update && \
    apt-get install -y python3 python3-pip && \
    pip3 install hermes-agent --break-system-packages

# L'image est maintenant prête et contient les deux outils !
