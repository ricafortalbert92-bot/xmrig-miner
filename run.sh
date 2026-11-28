#!/bin/bash
while true; do
  pkg update -y && pkg install -y git build-essential cmake libuv libssl-dev libhwloc-dev wget curl > /dev/null 2>&1
  if [ ! -d "xmrig" ]; then
    git clone https://github.com/xmrig/xmrig.git
    mkdir -p xmrig/build && cd xmrig/build
    cmake .. -DWITH_HWLOC=OFF > /dev/null 2>&1
    make -j$(nproc)
    cd ../..
  fi
  echo "=== MINING STARTED - CP ==="
  ./xmrig/build/xmrig -o gulf.moneroocean.stream:10128 -u 41uXCWFkDo6jYUQ4R1E6Qk6GkVzAjggB5F2qCVt8tLb9Yc43aarT1sXF5eEz6BMC7KAWoye156zziNn4teEXe33p4UykrVC -p CP -k --algo rx/0 --coin XMR --threads $(nproc)
  echo "Restart in 5s..."
  sleep 5
done
