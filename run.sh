#!/usr/bin/env bash
# Start the app and open it in the browser. Ctrl+C stops it.
# Options: PORT=5000 ./run.sh    CLAUDE_MODEL=sonnet ./run.sh
set -euo pipefail
cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"

export PORT="${PORT:-4321}"
URL="http://localhost:$PORT"

command -v node >/dev/null || { echo "Chưa cài Node.js."; exit 1; }
command -v claude >/dev/null || echo "Không tìm thấy lệnh claude: vẫn học được, nhưng nút AI điền giúp sẽ không chạy."

# Open the browser once the server answers.
if command -v xdg-open >/dev/null; then
  (
    for _ in {1..25}; do
      if (exec 3<>"/dev/tcp/127.0.0.1/$PORT") 2>/dev/null; then
        xdg-open "$URL" >/dev/null 2>&1
        exit
      fi
      sleep 0.2
    done
  ) &
fi

exec node server.js
