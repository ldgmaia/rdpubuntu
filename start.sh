#!/bin/bash

# Start XFCE4 UI
su -c "startxfce4 &" ubuntu

# Start VNC Server
su -c "x11vnc -forever -display :0 -passwd ubuntu &" ubuntu

# Start NoVNC
/opt/novnc/utils/websockify/websockify --web /opt/novnc 6080 localhost:5900 &
echo "NoVNC server started at http://localhost:6080"

# Keep the container running
tail -f /dev/null
