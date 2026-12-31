#!/bin/bash

service=nginx

if dpkg -s $service &> /dev/null; then
    echo "$service is already installed."
else
    echo "$service is not installed. Installing..."
    sudo apt-get update
    sudo apt-get install -y $service
    echo "<h1>Welcome to Nginx!</h1>" | sudo tee /var/www/html/index.html
    sudo systemctl start $service
    sudo systemctl enable $service
fi
