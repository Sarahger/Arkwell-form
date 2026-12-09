#!/bin/bash
set -Eeuo pipefail

PROJECT_DIR="/var/www/arkwell/app"
DEPLOY_DIR="/var/www/arkwell/public"
BRANCH="main"

echo "=================================="
echo "      ARKWELL Deployment"
echo "=================================="

cd "$PROJECT_DIR"

echo "Checking Git branch..."
if [ "$(git branch --show-current)" != "$BRANCH" ]; then
    echo "ERROR: Expected branch $BRANCH"
    exit 1
fi

echo "Pulling latest changes..."
git pull --ff-only origin "$BRANCH"

echo "Verifying website files..."
if [ ! -s "$PROJECT_DIR/index.html" ]; then
    echo "ERROR: index.html is missing or empty."
    exit 1
fi
if [ ! -s "$PROJECT_DIR/what-to-expect.html" ]; then
    echo "ERROR: what-to-expect.html is missing or empty."
    exit 1
fi
if [ ! -d "$PROJECT_DIR/images" ]; then
    echo "ERROR: images/ directory is missing."
    exit 1
fi

deploy_file() {
    local src="$1"
    local dest="$2"
    sudo install -o www-data -g www-data -m 644 "$src" "${dest}.new"
    sudo mv -f "${dest}.new" "$dest"
}

echo "Deploying website..."
deploy_file "$PROJECT_DIR/index.html" "$DEPLOY_DIR/index.html"
deploy_file "$PROJECT_DIR/what-to-expect.html" "$DEPLOY_DIR/what-to-expect.html"

echo "Deploying images..."
sudo mkdir -p "$DEPLOY_DIR/images"
# Sync images atomically-ish: copy into a staging dir, then replace
sudo rm -rf "$DEPLOY_DIR/images.new"
sudo mkdir -p "$DEPLOY_DIR/images.new"
sudo cp -a "$PROJECT_DIR/images/." "$DEPLOY_DIR/images.new/"
sudo chown -R www-data:www-data "$DEPLOY_DIR/images.new"
sudo find "$DEPLOY_DIR/images.new" -type f -exec chmod 644 {} \;
sudo find "$DEPLOY_DIR/images.new" -type d -exec chmod 755 {} \;
sudo rm -rf "$DEPLOY_DIR/images.old"
if [ -d "$DEPLOY_DIR/images" ]; then
    sudo mv "$DEPLOY_DIR/images" "$DEPLOY_DIR/images.old"
fi
sudo mv "$DEPLOY_DIR/images.new" "$DEPLOY_DIR/images"
sudo rm -rf "$DEPLOY_DIR/images.old"

echo "Checking website..."
curl --fail --silent --show-error \
    --max-time 15 \
    https://arkwell.supershyft.com/ > /dev/null

curl --fail --silent --show-error \
    --max-time 15 \
    https://arkwell.supershyft.com/what-to-expect.html > /dev/null

echo "=================================="
echo "   ARKWELL Deployment Successful"
echo "=================================="
echo "URL: https://arkwell.supershyft.com"
echo "Guide: https://arkwell.supershyft.com/what-to-expect.html"
