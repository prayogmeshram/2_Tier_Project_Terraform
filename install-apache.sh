#!/bin/bash

apt update
apt install -y apache2 unzip
systemctl enable apache2
systemctl start apache2
systemctl status apache2
mkdir temp
cd temp/
wget https://www.free-css.com/assets/files/free-css-templates/download/page296/spering.zip
unzip spering.zip
cd spering-html/
mv * /var/www/html/