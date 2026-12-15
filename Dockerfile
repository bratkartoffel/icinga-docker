FROM docker.io/icinga/icinga2:latest@sha256:94b11e723bc5570e9214dac6d24f2a63b77172c848b202df226678125a18cfd5

USER root

RUN apt update \
	&& apt install -y nagios-nrpe-plugin libnet-dns-perl bind9-dnsutils fping \
	&& rm -rf /var/lib/apt/lists/*

USER icinga
