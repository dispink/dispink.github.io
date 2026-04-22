rm Gemfile.lock || true;
sudo apt update && sudo apt upgrade -y && sudo apt install ruby-dev ruby-bundler -y;
bundle install;
bundle clean --force;
pip3 install --upgrade --user pip;
pip3 --no-cache-dir install --user -r .devcontainer/requirements.txt;
sudo chown -R vscode:vscode /home/vscode/.claude /commandhistory;
npm install -g @anthropic-ai/claude-code;
