# === Adjust these two lines ===
GH_USER="giosuter"
REPO="epam-interview-java-se"
REPO_URL="git@github.com:${GH_USER}/${REPO}.git"

# === Create and init project ===
mkdir -p "${REPO}" && cd "${REPO}"
git init

# .gitignore
cat > .gitignore <<'EOF'
/build/
/dist/
/out/
/pdf/
*.log
.DS_Store
EOF

# README
cat > README.md <<'EOF'
# Java SE — Professional Interview Library

This repo contains topic-based notes for Java SE (Standard Edition) at basic, advanced, and senior/architect level.
On every push, GitHub Actions builds **PDFs** (one per topic) and publishes them as workflow artifacts.

- Author: Giovanni Suter
- Fonts: Helvetica (text), Courier (code)
- Each PDF includes Table of Contents and code examples
EOF

# Build script with Pandoc
mkdir -p scripts pdf docs/java-se
cat > scripts/build_pdfs.sh <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
mkdir -p pdf
for f in docs/java-se/*.md; do
  base="$(basename "$f" .md)"
  pandoc "$f" \
    --from markdown \
    --pdf-engine=xelatex \
    -V mainfont=Helvetica \
    -V monofont=Courier \
    -V geometry:margin=2.2cm \
    --toc --toc-depth=3 \
    -o "pdf/${base}.pdf"
  echo "Built pdf/${base}.pdf"
done
EOF
chmod +x scripts/build_pdfs.sh

# GitHub Actions workflow
mkdir -p .github/workflows
cat > .github/workflows/build-pdfs.yml <<'EOF'
name: Build PDFs

on:
  push:
    branches: [ main, master ]
  workflow_dispatch:

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v4

      - name: Install pandoc & LaTeX
        run: |
          sudo apt-get update
          sudo apt-get install -y pandoc texlive-xetex fonts-dejavu

      - name: Build PDFs
        run: |
          bash scripts/build_pdfs.sh

      - name: Upload PDFs as artifact
        uses: actions/upload-artifact@v4
        with:
          name: java-se-pdfs
          path: pdf/*.pdf
          if-no-files-found: error
EOF

# 11 Java SE topic files (placeholders; you can replace/expand content anytime)
cat > docs/java-se/java-se-01-oop-principles.md <<'EOF'
% Java SE — OOP Principles
% Author: Giovanni Suter
% Date: \today

# Overview
Encapsulation, Inheritance, Polymorphism, Abstraction.

# Key Questions (Basic → Senior)
- Explain encapsulation with examples.
- LSP and composition-over-inheritance?
- Polymorphism: `Shape s = new Circle()`—dispatch rules.
- Abstraction vs interfaces; default/static methods.

# Code Examples
```java
public interface Engine { void start(); }
public class JetEngine implements Engine { public void start() {} }
public class Airplane {
  private final Engine engine;
  public Airplane(Engine engine) { this.engine = engine; }
  public void takeOff(){ engine.start(); }
}
