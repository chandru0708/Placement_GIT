# Use the lightweight Alpine version of Nginx
FROM nginx:alpine

# Copy all website files (index.html, style.css, sample-5s.mp4) into Nginx's web folder
COPY . /usr/share/nginx/html/

# Configure Nginx to listen on port 3000 for both IPv4 and IPv6
RUN sed -i 's/listen\s*80;/listen 3000;/g; s/listen\s*\[::\]:80;/listen [::]:3000;/g' /etc/nginx/conf.d/default.conf

# Document that the container listens on port 3000
EXPOSE 3000

# Start Nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]
