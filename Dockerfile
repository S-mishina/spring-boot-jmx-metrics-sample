FROM eclipse-temurin:25-jdk as builder
WORKDIR /build
COPY . .
RUN ./mvnw clean package
FROM eclipse-temurin:25-jre as executor
COPY --from=builder /build/target/app.jar /app.jar
COPY --from=builder /build/target/dd-java-agent.jar /dd-java-agent.jar
