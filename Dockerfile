FROM alpine:3.23.3

WORKDIR /etc/mosquitto

COPY config/ .

RUN apk add mosquitto

EXPOSE 1883

CMD ["mosquitto", "-c", "/etc/mosquitto/mosquitto.conf"]