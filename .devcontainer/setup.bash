#!/bin/bash

sudo chmod 0777 /cache_volume/
mkdir -p $UV_CACHE_DIR
mkdir -p $TECTONIC_CACHE_DIR

uv sync --locked --python 3.13

uv run pre-commit install

uv run playwright install --only-shell --with-deps chromium
uv run plotly_get_chrome -y

git config gpg.program gpg2
git config commit.gpgsign true
git config tag.gpgsign true

echo "source /usr/share/bash-completion/completions/git" >>~/.bashrc
