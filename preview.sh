#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# Serves the whole site at http://localhost:8001 in Zensical's own image, so nothing is installed locally.
# The main page is home/, the docs are under /documentation/, as on jaitool.com.
# The JAI Tool repo must sit next to this one as ../jaitool: the site takes its logo and favicon, the docs its icons.
# The docs are built once at start: run it again to see a change.
# ---------------------------------------------------------------------------
set -euo pipefail

cd "$(dirname "$0")"
web=$(basename "$PWD")
version=$(sed -n 's/^zensical==//p' docs/requirements.txt)

docker run --rm -it -p 8001:8000 -v "$(dirname "$PWD")":/work -w "/work/$web" --user "$(id -u):$(id -g)" \
  --entrypoint sh "zensical/zensical:$version" -c '
    sh docs/build.sh build --clean
    rm -rf _site && cp -r home _site && cp -r docs/site _site/documentation && cp docs/site/404.html _site/404.html
    cp ../jaitool/logo/jai-tool-logo-on-dark.svg _site/logo.svg && cp ../jaitool/logo/jai-tool-icon.svg _site/favicon.svg
    echo "Serving http://localhost:8001"
    python -m http.server 8000 -d _site'
