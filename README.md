I have deployed a Python Flask web application onto an AWS EC2 instance. The infrastructure
was provisioned (created and configured) using Terraform. The Flask application itself is running
inside a Docker container, which was automatically pulled and launched via the EC2 User Data
script.Included the Prometheus client library in the web application, 
add instrumentation to track how long it took to serve “hello world” for each query.

Final Output:
At http://3.92.129.15:5000/ :
<img width="709" height="175" alt="Screenshot 2026-01-28 195145" src="https://github.com/user-attachments/assets/3b8ed418-7da7-49cc-a822-5252c3011784" />

For Prometheus tracking at http://3.92.129.15:8000/ :
<img width="1041" height="949" alt="Screenshot 2026-01-28 195438" src="https://github.com/user-attachments/assets/5c3d9424-676c-4efa-aebe-01ed8c059639" />
