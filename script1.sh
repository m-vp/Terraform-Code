# #!/bin/bash

# sudo apt update && sudo apt upgrade -y
# sudo apt install -y curl wget git unzip

# git clone https://github.com/m-vp/Intellimed
# cd Intellimed/frontend

# # install node
# curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
# sudo apt install -y nodejs

# # install + build
# npm install
# npm run build

# # run app in background (robust)
# HOSTNAME=0.0.0.0 PORT=3000 nohup node .next/standalone/server.js > app.log 2>&1 &

#!/bin/bash

set -e

# Update system
sudo apt update
sudo apt install -y curl wget git unzip

# Clone repo
if [ ! -d "Intellimed" ]; then
  git clone https://github.com/m-vp/Intellimed
fi

cd Intellimed/frontend

# Install Node.js (only if not installed)
if ! command -v node > /dev/null; then
  curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
  sudo apt install -y nodejs
fi

# Install PM2 globally if not installed
if ! command -v pm2 > /dev/null; then
  sudo npm install -g pm2
fi

# Install dependencies and build
npm install
npm run build

#FIX: copy static + public for standalone
cp -r .next/static .next/standalone/.next/
cp -r public .next/standalone/

# Kill existing process (if any)
sudo pm2 delete intellimed || true

# Start app with PM2
PORT=3000 HOSTNAME=0.0.0.0 sudo pm2 start .next/standalone/server.js --name intellimed

# Save PM2 process (auto restart on reboot)
sudo pm2 save
