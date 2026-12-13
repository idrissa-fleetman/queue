FROM amazoncorretto:17-alpine

LABEL maintainer="Richard Chesterwood"

RUN apk add --no-cache wget tar gzip \
    && wget -O /tmp/activemq.tar.gz https://archive.apache.org/dist/activemq/5.17.3/apache-activemq-5.17.3-bin.tar.gz \
    && tar -xzf /tmp/activemq.tar.gz -C / \
    && rm /tmp/activemq.tar.gz

RUN sed -i 's/127\.0\.0\.1/0.0.0.0/g' /apache-activemq-5.17.3/conf/jetty.xml

CMD ["apache-activemq-5.17.3/bin/activemq", "console"]
