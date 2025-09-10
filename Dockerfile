
FROM debian:bookworm

# Install Node.js (LTS), ffmpeg, and VAAPI libraries
RUN apt-get update && \
    apt-get install -y --no-install-recommends gnupg2 curl ca-certificates && \
    curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get update && \
    apt-get install -y nodejs ffmpeg vainfo libva-drm2 libva-x11-2 && \
    rm -rf /var/lib/apt/lists/*WORKDIR /app

COPY start_hls.sh ./
COPY package.json ./
COPY server.js ./
COPY hls ./hls
COPY public ./public

# Make the script executable
RUN chmod +x start_hls.sh

EXPOSE 1337

RUN npm install

CMD bash -c "./start_hls.sh & npm start"
