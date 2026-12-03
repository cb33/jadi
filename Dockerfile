# syntax=docker/dockerfile:1

FROM ubuntu:latest AS base

# Correct Timezone
RUN ln -fs /usr/share/zoneinfo/Europe/Berlin /etc/localtime

# Basic Tools
RUN apt-get update
#RUN DEBIAN_FRONTEND=noninteractive apt-get -o Acquire::http::proxy=http://localhost:3142

#RUN DEBIAN_FRONTEND=noninteractive apt-get install --no-install-recommends -yq \
RUN DEBIAN_FRONTEND=noninteractive apt-get install -yq \
    fish \
    golang \
    mc

# install latest taskfile (https://taskfile.dev/)
RUN go install github.com/go-task/task/v3/cmd/task@latest

## MySQL Client
#RUN DEBIAN_FRONTEND=noninteractive apt install -yq \
#    mariadb-client

# mysqlsh https://dev.mysql.com/downloads/repo/apt/
#RUN wget https://dev.mysql.com/get/mysql-apt-config_0.8.33-1_all.deb
#RUN DEBIAN_FRONTEND=noninteractive \
#    dpkg -i mysql-apt-config_0.8.33-1_all.deb \
#    && apt-get update \
#    && apt-get install -yq mysql-shell \
#    && apt-get full-ugrade -y

##RUN apt-get update
##RUN DEBIAN_FRONTEND=noninteractive apt install -yq \
##    mysql-shell

RUN chsh -s $(which fish)

# Clean up
RUN rm -rf /var/lib/apt/lists/*
RUN rm -rf /var/cache/apt/*
#RUN rm -rf ./percona-release_latest.generic_all.deb
#RUN rm -rf ./mysql-apt-config_0.8.*.deb

FROM base AS custom

COPY whatismyip.sh /usr/local/bin/

WORKDIR /root
