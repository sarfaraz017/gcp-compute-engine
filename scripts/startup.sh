#!/bin/bash

apt update
apt install -y nginx

cat <<EOF > /var/www/html/index.html
<h1>Production DevOps Project</h1>
<h2>Running on GCP VM</h2>
EOF

systemctl restart nginx
