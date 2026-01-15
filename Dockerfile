# Stage 1: Build
FROM openjdk:17-jdk-alpine AS builder
WORKDIR /app
COPY src/Main.java .
RUN javac Main.java

# Stage 2: Run
FROM openjdk:17-jre-alpine
WORKDIR /app
COPY --from=builder /app/Main.class .
CMD ["java", "Main"]

