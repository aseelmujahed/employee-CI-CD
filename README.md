##  Git Branching Strategy (GitFlow)


### Main Branches:
- `develop`: Latest development changes.
- `test` : Pre-production staging environment for testing releases.
- `main`: Stable production-ready code.

###  Branches:
- `feature/<name>`: For new features. (from `develop` )
- `release/<version>`: For preparing releases. (from `develop`)
- `hotfix/<issue>`: For urgent production fixes. (from `main`)

### Brief Example:

```bash
# Create a new feature
git checkout -b feature/login develop

# Work on the feature and commit
git commit -am "Add login feature"

# Merge the feature into develop
git checkout develop
git merge feature/login

# Start a release from develop
git checkout -b release/1.0.0 develop

# Merge release into test (for staging validation)
git checkout test
git merge release/1.0.0

# After testing is successful, merge into main
git checkout main
git merge release/1.0.0

# Tag the release
git tag v1.0.0

# Also merge the release back into develop to keep it up to date
git checkout develop
git merge release/1.0.0



