FROM python:3.9.1-alpine3.12
RUN adduser -D -u 10001 web
WORKDIR /app
COPY . .
USER web
EXPOSE 8080
CMD ["python", "-m", "http.server", "8080"]