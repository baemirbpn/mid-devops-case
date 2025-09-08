FROM jenkins/jenkins:lts

USER root
RUN apt-get update && apt-get install -y docker.io docker-compose-plugin && rm -rf /var/lib/apt/lists/*

# Required plugins
RUN jenkins-plugin-cli --plugins "git workflow-aggregator docker-workflow configuration-as-code"

# JCasC + job seed
COPY init.groovy.d/ /usr/share/jenkins/ref/init.groovy.d/
COPY casc.yaml /usr/share/jenkins/ref/casc.yaml

ENV JAVA_OPTS -Djenkins.install.runSetupWizard=false
