#!/bin/bash
apt update -y
apt install openjdk-17-jdk tomcat9 -y
systemctl start tomcat9
