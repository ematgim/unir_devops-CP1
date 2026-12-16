FROM jenkins/ssh-agent:debian-jdk21
USER root
RUN apt-get update && \
    apt-get install -y --no-install-recommends python3 python3-pytest python3-flask python3-requests python3-coverage flake8 bandit && \
    rm -rf /var/lib/apt/lists/*

ARG WIREMOCK_VERSION=3.9.1
ADD --chmod=777 https://repo1.maven.org/maven2/org/wiremock/wiremock-standalone/${WIREMOCK_VERSION}/wiremock-standalone-${WIREMOCK_VERSION}.jar /opt/wiremock/wiremock-standalone.jar

ARG JMETER_VERSION=5.6.3
ADD https://archive.apache.org/dist/jmeter/binaries/apache-jmeter-${JMETER_VERSION}.tgz /tmp/jmeter.tgz
RUN tar -xzf /tmp/jmeter.tgz -C /opt && \
    mv /opt/apache-jmeter-${JMETER_VERSION} /opt/jmeter && \
    ln -s /opt/jmeter/bin/jmeter /usr/local/bin/jmeter && \
    rm /tmp/jmeter.tgz
