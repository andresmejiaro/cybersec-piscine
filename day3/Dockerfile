FROM debian

RUN apt-get update && apt-get install tor  nginx curl openssh-server -y && mkdir -p /etc/nginx/certs /etc/tor /run/sshd
RUN rm -f /etc/nginx/sites-enabled/default


RUN useradd -m -s /bin/bash onionuser 
RUN passwd -d onionuser && echo 'onionuser:C0ntr453n4' | chpasswd

COPY sshd_config /etc/ssh/sshd_config
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html
COPY torrc /etc/tor/torrc


COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 4242
EXPOSE 80

CMD ["./start.sh"]