FROM debian

RUN apt-get update && apt-get install tor torsocks ssh -y  && mkdir -p /etc/nginx/certs /etc/tor /run/sshd


EXPOSE 4242
EXPOSE 80

CMD ["tor"]