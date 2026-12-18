# DHI source: https://hub.docker.com/repository/docker/octopusdeploy/dhi-docker
FROM octopusdeploy/dhi-docker:29.10.2-cli@sha256:94b8e310176653de66db01e39c2812d3828ddd359373e54863872a3ec12d08f4 AS docker


# DHI source: https://hub.docker.com/repository/docker/octopusdeploy/dhi-debian-base
FROM octopusdeploy/dhi-debian-base:trixie-debian13@sha256:f25b24692a733466451dfb1a39af9bba2c665b5763d3f055d46530ca8f324ccf AS compose-plugin
WORKDIR /home/compose
COPY --chown=nonroot:nonroot --chmod=755 --from=docker /usr/libexec/docker/cli-plugins/docker-compose /usr/local/bin/docker-compose
ENV COMPOSE_COMPATIBILITY=true
USER nonroot:nonroot
RUN docker-compose --version
ENTRYPOINT [ "docker-compose" ]
