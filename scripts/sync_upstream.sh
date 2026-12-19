#!/bin/bash

# Script to synchronize the Intel Mac fork with upstream Ladybird repository

set -e # Exit on any error

echo "Starting synchronization with upstream..."

# Fetch latest changes from both upstream and origin
echo "Fetching latest changes..."
git fetch upstream
git fetch origin

# Get the latest commit from upstream
UPSTREAM_COMMIT=$(git rev-parse upstream/master)
# Get the latest commit from origin
ORIGIN_COMMIT=$(git rev-parse origin/master)

echo "Upstream commit: $UPSTREAM_COMMIT"
echo "Origin commit: $ORIGIN_COMMIT"

if [ "$UPSTREAM_COMMIT" = "$ORIGIN_COMMIT" ]; then
    echo "No new commits in upstream. Repository is up to date."
    exit 0
fi

echo "New commits found in upstream. Syncing..."

# Create a temporary branch for the sync
TEMP_BRANCH="sync-temp-$(date +%s)"
git checkout -b "$TEMP_BRANCH"

# Merge upstream changes
echo "Merging upstream changes..."
git merge upstream/master --no-commit --no-ff

# Commit the merge with a descriptive message
COMMIT_MSG="Sync with upstream/ladybird master ($(date '+%Y-%m-%d'))"
git commit -am "$COMMIT_MSG"

# Push to origin (master branch)
echo "Pushing changes to origin..."
git push origin "$TEMP_BRANCH:master"

# Clean up temporary branch
git checkout master
git branch -D "$TEMP_BRANCH"

echo "Synchronization completed successfully!"