FROM eclipse-temurin:17-jre

RUN apt-get update && apt-get install -y --no-install-recommends \
      xvfb x11vnc novnc websockify fluxbox \
    && rm -rf /var/lib/apt/lists/* \
    && ln -s /usr/share/novnc/vnc.html /usr/share/novnc/index.html

WORKDIR /app
COPY target/tetris.jar /app/tetris.jar
COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh

EXPOSE 6080
CMD ["/app/start.sh"]