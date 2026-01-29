# Quickstart: Phase 1 - Foundation & Setup

**Branch**: `001-phase1-foundation-setup`
**Date**: 2026-01-28
**Estimated Time**: 30-45 minutes

## Prerequisites

Before starting, ensure you have:
- Windows with WSL2 enabled, or Linux/macOS
- Administrative/sudo access for installing software
- Internet connection for downloading tools
- Anthropic API key (for Claude Code)
- Block API access (for Goose)

## Step 1: Install Docker

### WSL2 / Linux
```bash
# Install Docker
curl -fsSL https://get.docker.com | sh

# Add user to docker group
sudo usermod -aG docker $USER

# Start Docker (if not using Docker Desktop)
sudo systemctl enable docker
sudo systemctl start docker

# Verify
docker --version
docker run hello-world
```

### macOS
```bash
# Install Docker Desktop from https://docs.docker.com/desktop/mac/install/
# Or use Homebrew:
brew install --cask docker

# Start Docker Desktop, then verify:
docker --version
```

## Step 2: Install Minikube

```bash
# Download Minikube
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64
sudo install minikube-linux-amd64 /usr/local/bin/minikube

# Verify installation
minikube version
```

## Step 3: Start Minikube Cluster

```bash
# Start with required resources
minikube start --cpus=4 --memory=8192 --driver=docker

# Verify cluster is running
minikube status

# Expected output:
# minikube
# type: Control Plane
# host: Running
# kubelet: Running
# apiserver: Running
# kubeconfig: Configured
```

## Step 4: Install kubectl

```bash
# Download kubectl
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
sudo install kubectl /usr/local/bin/kubectl

# Verify installation and cluster connection
kubectl version --client
kubectl cluster-info
```

## Step 5: Install Helm

```bash
# Install Helm
curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash

# Verify installation
helm version
```

## Step 6: Install Claude Code

```bash
# Install Claude Code CLI
npm install -g @anthropic-ai/claude-code

# Authenticate
claude auth login

# Verify
claude --version
```

## Step 7: Install Goose

```bash
# Install Goose (follow latest instructions from Block)
# https://block.github.io/goose/docs/getting-started

# Verify
goose --version
```

## Step 8: Create Repository Structure

### skills-library

```bash
# Create and initialize
mkdir -p ~/projects/skills-library
cd ~/projects/skills-library
git init

# Create directory structure
mkdir -p .claude/skills
mkdir -p scripts

# Create initial files
cat > README.md << 'EOF'
# Skills Library

Reusable AI agent skills for Hackathon III.

## Structure

```
.claude/skills/          # Skill definitions
scripts/                 # Utility scripts
```

## Skills

- `agents-md-gen` - Generate AGENTS.md documentation
- `k8s-foundation` - Kubernetes cluster operations
EOF

cat > .gitignore << 'EOF'
# Dependencies
node_modules/
__pycache__/
*.pyc
.venv/

# IDE
.idea/
.vscode/
*.swp

# OS
.DS_Store
Thumbs.db

# Secrets
.env
*.pem
*.key

# Logs
*.log
EOF

# Initial commit
git add .
git commit -m "Claude: initialized skills-library repository"
```

### learnflow-app

```bash
# Create and initialize
mkdir -p ~/projects/learnflow-app
cd ~/projects/learnflow-app
git init

# Create directory structure
mkdir -p .claude/skills

# Create initial files
cat > README.md << 'EOF'
# LearnFlow App

AI-powered learning platform for Hackathon III.

## Structure

```
.claude/skills/          # Local skill definitions
```
EOF

cat > .gitignore << 'EOF'
# Dependencies
node_modules/
__pycache__/
*.pyc
.venv/

# IDE
.idea/
.vscode/
*.swp

# OS
.DS_Store
Thumbs.db

# Secrets
.env
*.pem
*.key

# Logs
*.log
EOF

# Initial commit
git add .
git commit -m "Claude: initialized learnflow-app repository"
```

## Step 9: Run Verification

```bash
cd ~/projects/skills-library

# Create verification script
cat > scripts/verify-environment.sh << 'SCRIPT'
#!/bin/bash
set -e

GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

echo "╔════════════════════════════════════════════╗"
echo "║     Environment Verification Results       ║"
echo "╠════════════════════════════════════════════╣"

# Check Docker
if docker --version > /dev/null 2>&1; then
    VERSION=$(docker --version | cut -d' ' -f3 | tr -d ',')
    echo -e "║ ${GREEN}✅${NC} Docker          v$VERSION"
else
    echo -e "║ ${RED}❌${NC} Docker          NOT FOUND"
    FAILED=1
fi

# Check Minikube
if minikube status > /dev/null 2>&1; then
    VERSION=$(minikube version --short)
    echo -e "║ ${GREEN}✅${NC} Minikube        $VERSION    Running"
else
    echo -e "║ ${RED}❌${NC} Minikube        NOT RUNNING"
    FAILED=1
fi

# Check kubectl
if kubectl cluster-info > /dev/null 2>&1; then
    VERSION=$(kubectl version --client -o json | jq -r '.clientVersion.gitVersion')
    echo -e "║ ${GREEN}✅${NC} kubectl         $VERSION    Connected"
else
    echo -e "║ ${RED}❌${NC} kubectl         NOT CONNECTED"
    FAILED=1
fi

# Check Helm
if helm version > /dev/null 2>&1; then
    VERSION=$(helm version --short | cut -d'+' -f1)
    echo -e "║ ${GREEN}✅${NC} Helm            $VERSION"
else
    echo -e "║ ${RED}❌${NC} Helm            NOT FOUND"
    FAILED=1
fi

# Check Claude Code
if claude --version > /dev/null 2>&1; then
    VERSION=$(claude --version 2>&1 | head -1)
    echo -e "║ ${GREEN}✅${NC} Claude Code     $VERSION"
else
    echo -e "║ ${RED}❌${NC} Claude Code     NOT FOUND"
    FAILED=1
fi

# Check Goose
if goose --version > /dev/null 2>&1; then
    VERSION=$(goose --version 2>&1 | head -1)
    echo -e "║ ${GREEN}✅${NC} Goose           $VERSION"
else
    echo -e "║ ${RED}❌${NC} Goose           NOT FOUND"
    FAILED=1
fi

echo "╠════════════════════════════════════════════╣"
if [ -z "$FAILED" ]; then
    echo -e "║ Status: ${GREEN}ALL CHECKS PASSED${NC}                  ║"
    echo "╚════════════════════════════════════════════╝"
    exit 0
else
    echo -e "║ Status: ${RED}SOME CHECKS FAILED${NC}                 ║"
    echo "╚════════════════════════════════════════════╝"
    exit 1
fi
SCRIPT

chmod +x scripts/verify-environment.sh

# Run verification
./scripts/verify-environment.sh
```

## Step 10: Verify Completion

Run through this checklist:

- [ ] `docker --version` shows Docker version
- [ ] `minikube status` shows "Running"
- [ ] `kubectl cluster-info` shows cluster endpoints
- [ ] `helm version` shows Helm version
- [ ] `claude --version` shows Claude Code version
- [ ] `goose --version` shows Goose version
- [ ] skills-library repository exists with `.claude/skills/`
- [ ] learnflow-app repository exists with `.claude/skills/`
- [ ] Verification script passes all 6 checks

## Troubleshooting

### Docker daemon not running (WSL)

```bash
# Start Docker service
sudo service docker start

# Or if using Docker Desktop, ensure it's running
```

### Minikube start fails

```bash
# Clean up and restart
minikube delete
minikube start --cpus=4 --memory=8192 --driver=docker
```

### kubectl cannot connect

```bash
# Ensure Minikube is running
minikube status

# Update kubeconfig
minikube update-context
```

### Insufficient resources

```bash
# Check available resources
free -m
nproc

# Reduce Minikube resources if needed
minikube start --cpus=2 --memory=4096 --driver=docker
```

## Next Steps

Once all checks pass:

1. Create the `agents-md-gen` skill
2. Create the `k8s-foundation` skill
3. Test both skills with Claude Code
4. Test both skills with Goose
5. Verify token efficiency
6. Proceed to Phase 2
