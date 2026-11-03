#!/bin/bash
#source ./1env.sh で実行することでいまの環境にも変数が残る。
#bash: $'\r': command not foundというエラーが出たらCRLF改行が混ざっていることが原因なので、以下を実行。
#sed -i 's/\r$//' 1env.sh

sudo apt update
sudo apt install -y git python3 python3-venv python3-pip cmake ninja-build build-essential pkg-config libicu-dev libcapstone-dev
mkdir -p anaEnv
cd anaEnv
mkdir -p input
mkdir -p output
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install pyelftools requests
git clone https://github.com/worawit/blutter.git
cd ..

cat << EOF > 1ana.sh
#!/bin/bash
cd anaEnv
rm -rf output/*
source .venv/bin/activate
python blutter/blutter.py input output
zipName=$(for i in $(seq -w 0 99); do [[ ! -e "AA_$i" ]] && { echo "AA_$i"; break; }; done)
zip -r zipName output
cd ..
EOF
chmod +x ./1ana.sh


cat << EOF > 2dl.sh
#!/bin/bash
(cd anaEnv && python3 -m http.server 8080)
EOF
chmod +x ./2dl.sh