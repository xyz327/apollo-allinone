# Dockerfile for apollo quick start
# Build with:
# docker build -t nobodyiam/apollo .
# Run with:
# docker-compose up
# or if you are using a machine with an ARM architecture, such as a Mac M1, run with:
# docker-compose -f docker-compose-arm64.yml up

FROM eclipse-temurin:8u462-b08-jre-jammy

LABEL maintainer="xyz327<https://github.com/xyz327>"

WORKDIR /apollo
# Copy necessary files into the image
COPY apollo-all-in-one.jar apollo-all-in-one.jar
COPY apollo-all-in-one.conf apollo-all-in-one.conf
#COPY client /apollo/client
COPY start.sh start.sh

# Expose the necessary ports
EXPOSE 8070 8080

# Install dependencies, set timezone, and modify the demo.sh script
RUN chmod +x start.sh && \
    mkdir -p service && \
    mkdir -p portal 



# Set the default command to execute the demo.sh script
CMD ["./start.sh","start"]
