#!/usr/bin/env bash
# Run locally with GitHub CLI signed in as basilwaz.
set -euo pipefail
cd "$(dirname "$0")"
repo=basilwaz/basilwaz.github.io
url=https://basilwaz.github.io
if [[ $(gh api user --jq .login) != basilwaz ]]; then
    echo "Sign in as basilwaz with gh auth login first."
    exit 1
fi
if ! gh repo view "$repo" >/dev/null 2>&1; then
    gh repo create "$repo" --public
fi
if [[ $(gh api "repos/$repo" --jq .size) != 0 ]]; then
    echo "The site repository already contains files. Review it before publishing."
    exit 1
fi

# Push the prepared root layout without overwriting any existing main branch.
folder=$(mktemp -d)
git clone --single-branch --branch hugo-source https://github.com/basilwaz/ase230-project2-laravel-portfolio.git "$folder"
cd "$folder"
git remote add pages "https://github.com/$repo.git"
git push pages HEAD:main
if gh api "repos/$repo/pages" >/dev/null 2>&1; then
    gh api -X PUT "repos/$repo/pages" -f build_type=workflow
else
    gh api -X POST "repos/$repo/pages" -f build_type=workflow
fi

wait_for_page() {
    for attempt in {1..40}; do
        if curl -fsSL "$url/?check=$(date +%s)" 2>/dev/null | grep -F "$1" >/dev/null; then
            return 0
        fi
        sleep 10
    done
    echo "Check https://github.com/$repo/actions for deployment errors."
    exit 1
}
gh api -X POST "repos/$repo/actions/workflows/hugo.yml/dispatches" -f ref=main
wait_for_page "Movie Collection API"
for page in about projects projects/api-tutorial projects/docker-deployment; do
    curl -fsSL "$url/$page/" >/dev/null
done
sentence='The demo collection starts with two movies and two genres.'
echo >>content/_index.md
echo "$sentence" >>content/_index.md
git add content/_index.md
git commit -m "Explain what the movie demo includes"
git push pages HEAD:main
wait_for_page "$sentence"
echo "Verified both versions at $url. Save screenshots of the site and https://github.com/$repo/actions."
echo "The site checkout is in $folder. Copy the updated content/_index.md back to presentation/content/."
