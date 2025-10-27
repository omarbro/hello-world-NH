#!/bin/bash
# user_data.sh
sudo yum update -y
sudo amazon-linux-extras install docker -y
sudo service docker start
sudo usermod -a -G docker ec2-user
sudo chkconfig docker on

sudo docker pull ${docker_image_name}

sudo docker run -d -p 80:5000 -p 8000:8000 ${docker_image_name}