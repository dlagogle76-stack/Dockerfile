FROM alpine:latest
RUN apk add --no-cache ca-certificates wget tar
RUN wget https://github.com/ginuerzh/gost/releases/download/v2.12.0/gost_2.12.0_linux_amd64.tar.gz && \
    tar -xvzf gost_2.12.0_linux_amd64.tar.gz && \
    mv gost /usr/local/bin/ && chmod +x /usr/local/bin/gost
EXPOSE 8080
CMD ["gost", "-L", "ss://aes-256-gcm:mypassword123@:8080"]
