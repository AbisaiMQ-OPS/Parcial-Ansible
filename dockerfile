FROM ubuntu:24.04

# Dependencias necesarias para que Ansible pueda usar apt correctamente
RUN apt update && apt install -y \
    openssh-server \
    python3 \
    python3-apt \
    sudo \
    curl

RUN useradd -ms /bin/bash ansible && echo 'ansible:ansible' | chpasswd && adduser ansible sudo

RUN mkdir /var/run/sshd

EXPOSE 22 80

CMD ["/usr/sbin/sshd", "-D"]
