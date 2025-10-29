#!/usr/bin/env bash
set -euo pipefail

echo "=== Installing dependencies (curl, rlwrap, default-jdk/jre if needed) ==="
if command -v apt-get >/dev/null 2>&1; then
  sudo apt-get update
  sudo apt-get install -y curl rlwrap default-jre default-jdk
fi

echo "=== Downloading official Clojure Linux installer ==="
curl -O https://download.clojure.org/install/linux-install-1.11.1.1413.sh

echo "=== Running Clojure installer ==="
chmod +x linux-install-1.11.1.1413.sh
sudo ./linux-install-1.11.1.1413.sh

echo "=== Verifying installation ==="
clojure -Sdescribe || true
clojure -e '(println (str "Clojure version: " *clojure-version*))'
