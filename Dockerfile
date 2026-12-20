FROM python:3.12-alpine
RUN adduser -D -u 10001 web
WORKDIR /app
COPY . .
USER web
EXPOSE 8080
CMD ["python", "-m", "http.server", "8080"]