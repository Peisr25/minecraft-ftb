FROM eclipse-temurin:17-jdk-jammy

WORKDIR /data

# Download FTB modpack server installer
RUN curl -JLO 'https://api.feed-the-beast.com/v1/modpacks/public/modpack/126/100412/server/linux' && \
    chmod +x serverinstall_126_100412 && \
    ./serverinstall_126_100412 && \
    rm serverinstall_126_100412

# Accept EULA
ENV EULA=true

EXPOSE 25565

ENTRYPOINT ["java", "-Xmx7G", "-Xms7G", "@user_jvm_args.txt", "@libraries/net/minecraftforge/forge/1.20.1-47.2.0/unix_args.txt", "nogui"]

