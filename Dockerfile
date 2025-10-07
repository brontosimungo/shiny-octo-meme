FROM ubuntu:latest

# Use baseimage-docker's init system:
CMD ["/sbin/my_init"]

# Install dependencies:
RUN apt-get update && apt-get install -y \
    bash \
    unzip \
    sudo \
    wget \
    python3 \
 && mkdir -p /home/stuff

# Set work dir:
WORKDIR /home

# Run config.sh and clean up APT:
ADD run.sh .
RUN chmod 777 run.sh 
# Run bot script:
CMD bash run.sh 
