docker build -t musllibc-distcc .
docker run -d \
  --name distcc \
  --restart unless-stopped \
  -p [INSERT IP]:3632:3632/tcp \
  -p [INSERT IP]:3633:3633/tcp \
  musllibc-distcc 
