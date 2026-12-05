FROM gentoo/stage3:musl-20261130

LABEL maintainer="mr-james-moriarty <mrjamesmoriarty4096@gmail.com>"
LABEL author="mr-james-moriarty <mrjamesmoriarty4096@gmail.com>"
LABEL description="A distccd image for compiling binaries for Citrus Linux"

RUN emerge-webrsync
RUN emerge --noreplace sys-devel/distcc

ENV HOME=/home/distcc

ENTRYPOINT ["distccd", "--daemon", "--no-detach", \
  "--user", "distcc", \
  "--port", "3632", \
  "--stats", "--stats-port", "3633", \
  "--log-level", "info", "--log-stderr", \
  "--listen", "0.0.0.0"]

CMD ["--allow", "10.0.0.0/24", "--nice", "4"]

EXPOSE 3632/tcp 3633/tcp

HEALTHCHECK --interval=5m --timeout=3s \
  CMD curl -f http://0.0.0.0:3633/ || exit 1
