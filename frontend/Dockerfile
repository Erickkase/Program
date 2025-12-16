FROM nginx:alpine

# Custom nginx config (proxy /api -> backend)
COPY nginx/default.conf /etc/nginx/conf.d/default.conf

# Static site
COPY . /usr/share/nginx/html

EXPOSE 80
