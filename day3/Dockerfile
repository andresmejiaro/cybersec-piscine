FROM debian

RUN apt-get update && apt-get install tor -y nginx tor curl openssh-server && mkdir -p /etc/nginx/certs /etc/tor /run/sshd
RUN rm -f /etc/nginx/sites-enabled/default


RUN useradd -m -s /bin/bash onionuser \
    && mkdir -p /home/onionuser/.ssh


COPY ft_onion.pub /home/onionuser/.ssh/authorized_keys

RUN chown -R onionuser:onionuser /home/onionuser/.ssh \
    && chmod 700 /home/onionuser/.ssh \
    && chmod 600 /home/onionuser/.ssh/authorized_keys
RUN passwd -d onionuser
    
COPY sshd_config /etc/ssh/sshd_config
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html
COPY torrc /etc/tor/torrc


COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 4242
EXPOSE 80

CMD ["./start.sh"]