FROM ubuntu:latest
#-y - буквально автоматическое подтверждение на установку пакетов
#\ - перенос на другую строчку
RUN apt-get update && apt-get install -y \
    openjdk-17-jre \
    xauth \
    && rm -rf /var/lib/apt/lists/*
#host.docker.internal -  это снятие изоляции с контейнера, для того чтобы контейнер мог обращатся к нашему устройству

ENV DISPLAY=host.docker.internal:0
WORKDIR /app

COPY calc.jar /app/calc.jar

CMD ["java", "-jar", "/app/calc.jar"]