FROM node:22-alpine
RUN apk add --no-cache openjdk21-jre-headless git
RUN addgroup --gid 1001 "jenkins" && adduser --uid 1001 --ingroup "jenkins" --home "/home/jenkins" --shell "/bin/sh" --disabled-password --gecos "" "jenkins"
USER jenkins
WORKDIR /home/jenkins
CMD /bin/sh