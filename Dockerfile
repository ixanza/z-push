# Use phusion/baseimage as base image. To make your builds
# reproducible, make sure you lock down to a specific version, not
# to `latest`! See
# https://github.com/phusion/baseimage-docker/blob/master/Changelog.md
# for a list of version numbers.
FROM phusion/baseimage:noble-1.0.2

# Use baseimage-docker's init system.
CMD ["/sbin/my_init"]

# ...put your own build instructions here...
RUN apt-get update && apt-get upgrade -y
RUN apt-get -y install php php-cli php-soap php-mbstring php-curl php-intl php-imap php-curl libawl-php php-curl php-xml php-ldap wget php-fpm

RUN mkdir /data /log
RUN chmod 755 /data /log

RUN wget -O z-push.tar.gz https://github.com/Z-Hub/Z-Push/archive/refs/tags/2.7.1.tar.gz
RUN tar xzvf z-push.tar.gz 
RUN cp -r Z-Push-2.7.1/src/* /data

VOLUME /data /log


# Clean up APT when done.
RUN apt-get clean && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*
