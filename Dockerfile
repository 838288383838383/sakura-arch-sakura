FROM archlinux:latest

LABEL maintainer="Sakura Package Manager"
LABEL description="Arch-Sakura - Cherry Blossom Edition"

COPY setup.sh /tmp/setup.sh
RUN chmod +x /tmp/setup.sh
RUN /tmp/setup.sh

CMD ["/bin/bash"]
