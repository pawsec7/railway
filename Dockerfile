FROM ubuntu:24.04

RUN apt-get update && \
    apt-get install -y openssh-server sudo curl nano && \
    mkdir /var/run/sshd && \
    echo 'root:1337Archive!' | chpasswd && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config && \
    apt-get clean

EXPOSE 22
CMD ["/usr/sbin/sshd", "-D"]
