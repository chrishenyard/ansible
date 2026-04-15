FROM alpine/ansible:2.20.0

USER root
RUN apk add nano

ARG USERNAME
ARG UID=1000
ARG GID=1000

# Create a non-root user and install a few useful tools
RUN addgroup -g ${GID} ${USERNAME} && \
    adduser -D -u ${UID} -G ${USERNAME} ${USERNAME} && \
    apk add --no-cache bash openssh-client git sudo && \
    mkdir -p /workspace /workspace/project /home/${USERNAME}/.ssh /home/${USERNAME}/.ansible/tmp && \
    chown -R ${USERNAME}:${USERNAME} /workspace /home/${USERNAME}

COPY ./.ssh/id_rsa /home/${USERNAME}/.ssh/id_rsa
COPY ./.ssh/id_rsa.pub /home/${USERNAME}/.ssh/id_rsa.pub

RUN chmod 666 /home/${USERNAME}/.ssh/id_rsa
RUN chmod 666 /home/${USERNAME}/.ssh/id_rsa.pub

WORKDIR /workspace

USER ${USERNAME}

CMD ["/bin/sh"]
