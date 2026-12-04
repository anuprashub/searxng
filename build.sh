#!/bin/sh
set -e
apk add --no-cache git build-base python3 python3-dev py3-pip libxml2-dev libxslt-dev libffi-dev openssl-dev brotli
[ -d searxng ] || git clone --depth 1 https://github.com/searxng/searxng
python3 -m venv venv
. venv/bin/activate
pip install -U pip setuptools wheel pyyaml msgspec typing_extensions
cd searxng && pip install --use-pep517 --no-build-isolation -e .
