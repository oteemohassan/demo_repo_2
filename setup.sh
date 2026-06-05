#!/bin/sh
# ── Configure this before running ──────────────────────────────────────
SKILLS_REPO_URL="https://github.com/oteemohassan/demo_skills_repo.git"
SKILLS_BRANCH="main"
SKILLS_DIR="skills"
# ────────────────────────────────────────────────────────────────────────
 
# Initialize submodule if not yet added
if [ ! -f .gitmodules ] || ! grep -q "$SKILLS_DIR" .gitmodules; then
  git submodule add -b "$SKILLS_BRANCH" "$SKILLS_REPO_URL" "$SKILLS_DIR"
fi
 
git config core.hooksPath .githooks
git config submodule.recurse false
git config alias.skills '!git submodule update --init --remote --merge'
git pull
git submodule update --init --remote --merge