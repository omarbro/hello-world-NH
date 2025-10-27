from flask import Flask
from prometheus_client import Summary, start_http_server
import time
import threading 

app = Flask(__name__)

REQUEST_DURATION = Summary('request_duration_seconds', 
                           'Time spent processing / route')

@app.route('/')
def hello_world():
    with REQUEST_DURATION.time():
        time.sleep(0.01) 
        return 'Hello, World!'

def start_metrics_server():
    print("Starting Prometheus HTTP server on port 8000...")
    start_http_server(8000)
    print("Prometheus HTTP server started.")

if __name__ == '__main__':
    metrics_thread = threading.Thread(target=start_metrics_server)
    metrics_thread.daemon = True 
    metrics_thread.start()

    print("Starting Flask app on port 5000...")
    app.run(host='0.0.0.0', port=5000)