# Stage 1: Base image with JDK and Gradle
FROM alpine:latest

# Install required tools
RUN apk add --no-cache bash unzip libc6-compat

# Environment setup
ENV JAVA_HOME=/opt/java/openjdk
ENV GRADLE_HOME=/opt/gradle
ENV PATH=$JAVA_HOME/bin:$GRADLE_HOME/bin:$PATH

# Copy and extract JDK
COPY OpenJDK21U-jdk_aarch64_linux_hotspot_21.0.8_9.tar.gz /tmp/jdk.tar.gz
RUN mkdir -p /opt/java && \
    tar -xzf /tmp/jdk.tar.gz -C /opt/java && \
    mv /opt/java/* /opt/java/openjdk && \
    rm /tmp/jdk.tar.gz

# Copy and extract Gradle
COPY gradle-8.12.1-bin.zip /tmp/gradle.zip
RUN unzip /tmp/gradle.zip -d /opt && \
    ln -s /opt/gradle-8.12.1 /opt/gradle && \
    rm /tmp/gradle.zip

# Set working directory for next stage
WORKDIR /app
