FROM nginx:alpine

# Serve the whole site (index.html, img/, CVs, favicon, robots, sitemap)
COPY . /usr/share/nginx/html/
