FROM nginx:alpine
RUN echo '<!DOCTYPE html><html><head><title>Zeabur Deploy Test</title></head><body><h1>Zeabur deploy test OK</h1><p>If you see this page, Zeabur source build pipeline works for this account.</p></body></html>' > /usr/share/nginx/html/index.html
EXPOSE 80
