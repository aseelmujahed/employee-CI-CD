##  Git Branching Strategy (GitFlow)


### Main Branches:
- `main`: Stable production-ready code.
- `develop`: Latest development version.

###  Branches:
- `feature/<name>`: For new features. (from `develop` → to `develop`)
- `release/<version>`: For preparing releases. (from `develop` → to `main` and `develop`)
- `hotfix/<issue>`: For urgent production fixes. (from `main` → to `main` and `develop`)

### Brief Example:

```bash
# Create a new feature
git checkout -b feature/login develop

# Merge the feature into develop
git checkout develop
git merge feature/login

# Start a release
git checkout -b release/1.0.0 develop

# Merge a release
git checkout main
git merge release/1.0.0
git tag v1.0.0


