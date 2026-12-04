#!/bin/bash
cd "$(dirname "$0")"
if ! command -v node >/dev/null; then echo "Instale o Node.js (nodejs.org) e abra de novo."; read -p "Enter para fechar"; exit 1; fi
node server.js
