FROM jenkins/ssh-agent:debian-jdk25
USER root
RUN apt-get update && \
    apt-get install -y --no-install-recommends python3 python3-pytest python3-flask python3-requests bandit && \
    rm -rf /var/lib/apt/lists/*

ARG WIREMOCK_VERSION=3.9.1
ADD --chmod=777 https://repo1.maven.org/maven2/org/wiremock/wiremock-standalone/${WIREMOCK_VERSION}/wiremock-standalone-${WIREMOCK_VERSION}.jar /opt/wiremock/wiremock-standalone.jar
