#!/bin/bash
# nano Setup.sh 
# chmod +x Setup.sh
# ./Setup.sh

echo "Starting Ubuntu Server Setup..."

# Update system
echo "Updating and upgrading system..."
sudo apt update && sudo apt upgrade -y

# Install essential utilities
echo "Installing necessary packages..."
sudo apt install -y curl wget git unzip software-properties-common ufw fail2ban

# Install Nginx (Web Server & Reverse Proxy)
read -p "Do you want to install Nginx? (y/n): " NGINX_REPLY
echo  # Ensure new line
if [[ "$NGINX_REPLY" =~ ^[Yy]$ ]]; then
    echo "Installing Nginx..."
    sudo apt install -y nginx
    sudo systemctl enable nginx
    sudo systemctl start nginx
else
    echo "Skipping Nginx installation..."
fi

# Configure Fail2Ban (Brute Force Protection)
echo "Configuring Fail2Ban..."
sudo systemctl enable fail2ban
sudo systemctl start fail2ban

# Configure Firewall
#echo "Setting up Firewall..."
#sudo ufw allow OpenSSH
#sudo ufw allow 80/tcp  # Enable HTTP
#sudo ufw allow 443/tcp  # Enable HTTPS
#sudo ufw enable

# Configure SSH (optional)
read -p "Do you want to configure SSH? (y/n): " SSH_REPLY
echo  # Ensure new line
if [[ "$SSH_REPLY" =~ ^[Yy]$ ]]; then
    echo "Configuring SSH..."
    sudo sed -i 's/^#PermitRootLogin prohibit-password/PermitRootLogin no/' /etc/ssh/sshd_config
    sudo sed -i 's/^#PasswordAuthentication yes/PasswordAuthentication no/' /etc/ssh/sshd_config
    sudo systemctl restart ssh
else
    echo "Skipping SSH configuration..."
fi

# Install Docker (Optional)
read -p "Do you want to install Docker? (y/n): " REPLY
echo  # Ensure new line
if [[ "$REPLY" =~ ^[Yy]$ ]]; then
    echo "Installing Docker..."
    sudo apt install -y docker.io docker-compose
    sudo systemctl enable docker
    sudo systemctl start docker

    # Add user to Docker group (Optional)
    read -p "Do you want to add your user to the Docker group? (y/n): " USER_REPLY
    echo  # Ensure new line
    if [[ "$USER_REPLY" =~ ^[Yy]$ ]]; then
        sudo usermod -aG docker $USER  # Add user to Docker group
        echo "⚠️ You need to log out and log back in for Docker group changes to apply."
    else
        echo "Skipping adding user to Docker group..."
    fi
else
    echo "Skipping Docker installation..."
fi

# Set up Automatic Updates (optional)
read -p "Do you want to enable automatic security updates? (y/n): " AUTO_UPDATE
echo  # Ensure new line
if [[ "$AUTO_UPDATE" =~ ^[Yy]$ ]]; then
    echo "Enabling automatic security updates..."
    sudo apt install -y unattended-upgrades
    sudo dpkg-reconfigure -f noninteractive unattended-upgrades
else
    echo "Skipping automatic security updates..."
fi

# Install Certbot (SSL for Nginx)
read -p "Do you have a domain for SSL (Let's Encrypt)? (y/n): " DOMAIN_REPLY
echo  # Ensure new line
if [[ "$DOMAIN_REPLY" =~ ^[Yy]$ ]]; then
    read -p "Enter your domain name: " DOMAIN
    echo "Installing Certbot for Nginx..."
    sudo apt install -y certbot python3-certbot-nginx
    sudo certbot --nginx -d "$DOMAIN"
else
    echo "Skipping SSL setup..."
fi

# Install Monitoring Tools
echo "Installing monitoring tools..."
sudo apt install -y htop net-tools btop

# System Checks
echo "Running final system checks..."
sudo systemctl status nginx docker --no-pager
echo "Open Ports:"
sudo netstat -tulnp | grep LISTEN
# Display Installation Summary
echo ""
echo "======================================"
echo "🎉 INSTALLATION SUMMARY 🎉"
echo "======================================"
echo ""
echo "✅ INSTALLED COMPONENTS:"
for component in "${INSTALLED_COMPONENTS[@]}"; do
    echo "  - $component"
done
echo ""
echo "⏩ SKIPPED COMPONENTS:"
for component in "${SKIPPED_COMPONENTS[@]}"; do
    echo "  - $component"
done
echo ""
echo "======================================"
echo "Server setup complete!"
echo "======================================"

# Ask about reboot
read -p "Do you want to reboot now? (y/n): " REBOOT_REPLY
echo  # Ensure new line
if [[ "$REBOOT_REPLY" =~ ^[Yy]$ ]]; then
    echo "Rebooting in 5 seconds..."
    sleep 5
    sudo reboot
else
    echo "Reboot skipped. Please remember to reboot your system later."
fi