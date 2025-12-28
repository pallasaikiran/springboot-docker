FROM openjdk:11-jdk-slim

COPY ./target/springboot-docker.jar /usr/app/

WORKDIR /usr/app

RUN sh -c 'touch springboot-docker.jar'

ENTRYPOINT ["java", "-jar", "springboot-docker.jar"]