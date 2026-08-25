#!/bin/sh

if [ "$(id -u)" -ne 0 ]; then
  echo "Please run this script with root privileges!"
  echo "Try again with sudo."
  exit 1
fi

echo "This script will install NotionAI My Mind Server"
echo "NotionAI My Mind will install necessary dependencies for program to work"
echo "Do you wish to continue? (y/n)"

while true; do
  read -r yn
  case $yn in
      [Yy]* ) break;;
      [Nn]* ) exit 0;;
      * ) echo "Please answer with Yes or No [y|n].";;
  esac
done

echo ""
echo "============================================================"
echo ""
echo "Installing necessary dependencies... (This could take a while)"
echo ""
echo "============================================================"

if ! apt-get update || ! apt-get install -y python-pip git jq python3-pip python3.6; then
  echo "An unexpected error occurred during apt-get!"
  exit 1
fi

echo "============================================================"
echo ""
echo "============================================================"
echo ""
echo "Cloning project from GitHub.."
echo ""
echo "============================================================"

if ! command -v pip3 >/dev/null 2>&1; then
  echo 'Error: PIP software for python3 (pip3) is not installed. I will install it for you!' >&2
  if ! curl --fail --show-error --location --proto '=https' --tlsv1.2 \
    "https://bootstrap.pypa.io/get-pip.py" -o "get-pip.py"; then
    echo "Failed to download get-pip.py"
    exit 1
  fi
  if ! python3 get-pip.py --user; then
    echo "Failed to install pip3"
    exit 1
  fi
fi

if [ ! -d "NotionAI-MyMind" ]; then
  git clone https://github.com/elblogbruno/NotionAI-MyMind
fi

cd NotionAI-MyMind/Python-Server/app || exit 1

if ! pip3 install -r requirements.txt; then
  echo "An unexpected error occurred during pip install!"
  exit 1
fi

echo "============================================================"
echo "Setup was successful."
echo "You can run 'python server.py' to start the server!"
echo "Next steps are configuring the notion credentials!"
echo "============================================================"

sleep 2
exit 0
