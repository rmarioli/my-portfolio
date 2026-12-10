FROM nginx:alpine

# Serve the whole site (index.html, img/, CVs, favicon, robots, sitemap)
COPY . /usr/share/nginx/html/

# Startup script: adds the Web3Forms key from the W3F_KEY variable set in Easypanel
RUN mv /usr/share/nginx/html/w3f-key.sh /docker-entrypoint.d/40-w3f-key.sh \
 && chmod +x /docker-entrypoint.d/40-w3f-key.sh
