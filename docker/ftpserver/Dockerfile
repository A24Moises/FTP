FROM debian:13

RUN apt update  && apt install -y \
    procps \
    iproute2 \
    iputils-ping \
    ftp \
    vsftpd \
    rsyslog \
    openssl \
    && apt clean && rm -rf /var/lib/apt/lists/*

RUN useradd -m frodo -s /bin/bash && echo "frodo:frodo" | chpasswd
RUN chmod a-w /home/frodo
RUN mkdir /home/frodo/public_html
RUN chown frodo:frodo /home/frodo/public_html

RUN useradd -m sam -s /bin/bash && echo "sam:sam" | chpasswd
RUN chmod a-w /home/sam
RUN mkdir /home/sam/public_html
RUN chown sam:sam /home/sam/public_html

RUN useradd -m aragorn -s /bin/bash && echo "aragorn:aragorn" | chpasswd
RUN useradd -m legolas -s /bin/bash && echo "legolas:legolas" | chpasswd  

RUN useradd -r -s /usr/sbin/nologin saruman
RUN mkdir -p /sauron
RUN chown root:root /sauron
RUN chmod 755 /sauron

RUN mkdir -p /sauron/subidas
RUN chown ftp:ftp /sauron/subidas
RUN chmod 755 /sauron/subidas

# Lista de usuarios por defecto (usuario:contrasinal separados por espazos ou comas)
ENV FTP_USERS="ana:ana eva:eva"

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["vsftpd"]