FROM python:3.12-alpine

RUN cat << 'EOF' > /app.py
import os, socket, json
from http.server import HTTPServer, BaseHTTPRequestHandler

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.end_headers()
        data = {
            "status": "SUCCESS",
            "cloud_provider": os.getenv("CLOUD_TARGET", "local"),
            "hostname": socket.gethostname(),
            "internal_port": 8080
        }
        self.wfile.write(json.dumps(data, indent=2).encode())

HTTPServer(("0.0.0.0", 8080), Handler).serve_forever()
EOF

EXPOSE 8080
CMD ["python3", "/app.py"]
