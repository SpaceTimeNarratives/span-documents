# SPAN Documentation

This repository contains the central technical documentation for SPAN.

## Local preview

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
mkdocs serve
```

Open:

```text
http://127.0.0.1:8000
```

## Build

```bash
mkdocs build
```

## Publish to GitHub Pages

```bash
mkdocs gh-deploy
```

The documentation should be maintained as the single operational reference for Lancaster University IT Services.
