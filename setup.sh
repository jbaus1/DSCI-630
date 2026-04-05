#!/usr/bin/env bash
# setup.sh — Scaffold the DSCI-630 Python course repository.
# Compatible with macOS and Linux (Git Bash / WSL on Windows).
# Usage: bash setup.sh

set -euo pipefail

# ---------------------------------------------------------------------------
# Week metadata
# ---------------------------------------------------------------------------
declare -A WEEK_TOPICS=(
  [01]="Introduction to Python"
  [02]="Data Types and Structures"
  [03]="Control Flow and Functions"
  [04]="File I/O and Modules"
  [05]="NumPy and Pandas"
  [06]="Data Visualization"
  [07]="Machine Learning Basics"
  [08]="Final Project"
)

# ---------------------------------------------------------------------------
# Create week directories with boilerplate files
# ---------------------------------------------------------------------------
for week in 01 02 03 04 05 06 07 08; do
  dir="week-${week}"
  mkdir -p "${dir}"

  # Empty assignment file
  touch "${dir}/assignment.py"

  # Week README with placeholder title
  cat > "${dir}/README.md" <<EOF
# Week ${week}: ${WEEK_TOPICS[${week}]}

## Overview

<!-- Add a brief description of this week's topic here. -->

## Learning Objectives

- <!-- Objective 1 -->
- <!-- Objective 2 -->
- <!-- Objective 3 -->

## Assignment

Complete the exercises in \`assignment.py\`.

## Resources

- <!-- Link or reference 1 -->
- <!-- Link or reference 2 -->
EOF

  echo "Created ${dir}/"
done

# ---------------------------------------------------------------------------
# Root README
# ---------------------------------------------------------------------------
cat > README.md <<'EOF'
# DSCI-630: Python for Data Science

## Course Overview

Welcome to DSCI-630! This 8-week course introduces Python programming concepts and tools
commonly used in data science workflows.

## Schedule

| Week | Topic |
|------|-------|
| [Week 01](week-01/README.md) | Introduction to Python |
| [Week 02](week-02/README.md) | Data Types and Structures |
| [Week 03](week-03/README.md) | Control Flow and Functions |
| [Week 04](week-04/README.md) | File I/O and Modules |
| [Week 05](week-05/README.md) | NumPy and Pandas |
| [Week 06](week-06/README.md) | Data Visualization |
| [Week 07](week-07/README.md) | Machine Learning Basics |
| [Week 08](week-08/README.md) | Final Project |

## Getting Started

1. Clone this repository:
   ```bash
   git clone https://github.com/<your-username>/DSCI-630.git
   cd DSCI-630
   ```

2. Create and activate the virtual environment:
   ```bash
   python3 -m venv .venv
   # macOS/Linux
   source .venv/bin/activate
   # Windows
   .venv\Scripts\activate
   ```

3. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```

## Repository Structure

```
DSCI-630/
├── week-01/
│   ├── assignment.py
│   └── README.md
├── ...
├── week-08/
│   ├── assignment.py
│   └── README.md
├── .gitignore
├── requirements.txt
└── README.md
```
EOF
echo "Created root README.md"

# ---------------------------------------------------------------------------
# .gitignore (Python + macOS + Windows)
# ---------------------------------------------------------------------------
cat > .gitignore <<'EOF'
# Python
__pycache__/
*.py[cod]
*$py.class
*.so
*.egg
*.egg-info/
dist/
build/
eggs/
parts/
var/
sdist/
develop-eggs/
.installed.cfg
lib/
lib64/
*.pyo
*.pyc
*.pyd
.Python
pip-log.txt
pip-delete-this-directory.txt
.tox/
.coverage
.coverage.*
.cache
nosetests.xml
coverage.xml
*.mo
*.pot
*.log
local_settings.py
*.sqlite3
*.db
htmlcov/
.pytest_cache/
.mypy_cache/
.dmypy.json
dmypy.json
.pyre/
.pytype/

# Virtual environment
.venv/
venv/
ENV/
env/
env.bak/
venv.bak/

# Jupyter Notebook
.ipynb_checkpoints
*.ipynb_checkpoints/

# Distribution / packaging
*.tar.gz
*.whl

# macOS
.DS_Store
.AppleDouble
.LSOverride
._*
.Spotlight-V100
.Trashes
.fseventsd
.VolumeIcon.icns
.com.apple.timemachine.donotpresent
.DocumentRevisions-V100
.TemporaryItems
.apdisk
Icon

# Windows
Thumbs.db
Thumbs.db:encryptable
ehthumbs.db
ehthumbs_vista.db
Desktop.ini
$RECYCLE.BIN/
*.cab
*.msi
*.msm
*.msp
*.lnk
EOF
echo "Created .gitignore"

# ---------------------------------------------------------------------------
# requirements.txt (empty placeholder)
# ---------------------------------------------------------------------------
touch requirements.txt
echo "Created requirements.txt"

# ---------------------------------------------------------------------------
# Virtual environment
# ---------------------------------------------------------------------------
python3 -m venv .venv
echo "Created virtual environment .venv"
echo "  Activate with:  source .venv/bin/activate   (macOS/Linux)"
echo "                  .venv\\Scripts\\activate       (Windows)"

# ---------------------------------------------------------------------------
# Git initialisation and initial commit
# ---------------------------------------------------------------------------
if [ ! -d ".git" ]; then
  git init
  echo "Initialised git repository"
fi

git add .
git commit -m "Initial project scaffold: 8-week Python course structure"
echo ""
echo "✅  Repository scaffold complete!"
