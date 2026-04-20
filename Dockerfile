FROM alpine:latest
RUN apk add --no-cache iputils
COPY monitor.sh /monitor.sh
RUN chmod +x /monitor.sh
ENTRYPOINT ["/monitor.sh"]