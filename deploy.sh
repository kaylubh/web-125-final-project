#/usr/bin/env sh
set -e
npm run build
cd dist
git init
git add -A
git commit -m 'New Deployment'
git push -f git@github.com:kaylubh/web-125-final-project.git HEAD:gh-pages
cd -
