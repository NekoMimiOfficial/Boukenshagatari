#!/usr/bin/env bash
set -e

# user-kun... change the IP please :3
VITA_IP="192.168.1.10"
TITLE_ID="NEMIKO002"

if [ -f "eboot.bin" ]; then
  rm eboot.bin
  cp ./boukenshagatari.self ./eboot.bin

  curl --ftp-method nocwd -T eboot.bin ftp://$VITA_IP:1337/ux0:/app/$TITLE_ID/
  echo "launch $TITLE_ID" | nc $VITA_IP 1338
  echo "Deployed and started, check your vita."
else
  echo "You have to build for vita to be able to deploy."
fi
