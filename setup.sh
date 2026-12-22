```bash
#!/bin/bash

set -e

PROJECT_NAME=$(basename "$PWD")

echo "Initializing Python project: $PROJECT_NAME"

# Create virtual environment
python3 -m venv .venv

# Activate virtual environment
source .venv/bin/activate

# Upgrade pip
python -m pip install --upgrade pip

# Install dependencies
python -m pip install numpy pandas matplotlib ipykernel

# Register Jupyter kernel
python -m ipykernel install --user \
    --name="$PROJECT_NAME" \
    --display-name="Python ($PROJECT_NAME)"

echo ""
echo "Project initialization completed!"
echo "Activate environment with: source .venv/bin/activate"
```

# python -m pip freeze > requirements.txt
# python -m pip install -r requirements.txt