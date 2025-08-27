# Start with the latest Alpine
FROM alpine:latest

# Install required packages
RUN apk update && apk add --no-cache \
    bash \
    curl \
    unzip \
    git \
    libc6-compat \
    openjdk11-jre # Temporary JRE for bootstrapping if needed

# Set environment variables
ENV JAVA_VERSION=23 \
    GRADLE_VERSION=8.12 \
    JAVA_HOME=/opt/java/openjdk \
    PATH=$JAVA_HOME/bin:/opt/gradle/bin:$PATH

# Install Eclipse Temurin JDK 23
RUN curl -L https://github.com/adoptium/temurin23-binaries/releases/latest/download/OpenJDK23U-jdk_x64_linux_hotspot.tar.gz \
    | tar -xz -C /opt/java && \
    mv /opt/java/* /opt/java/openjdk

# Install Gradle
RUN curl -sSL https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip -o gradle.zip && \
    unzip gradle.zip -d /opt && \
    ln -s /opt/gradle-${GRADLE_VERSION} /opt/gradle && \
    rm gradle.zip

# Create working directory
WORKDIR /app
COPY . .

# Optional: Set permissions if needed
RUN chmod +x gradlew

# Build the project
RUN ./gradlew build

# Default command
CMD ["java", "-jar", "build/libs/your-app.jar"]
