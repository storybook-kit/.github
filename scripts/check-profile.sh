#!/bin/sh
# The profile links only public repositories of this organization that
# exist; it links nothing else and carries no email address.
set -eu
readme=profile/README.md
status=0
for repo in $(grep -o 'github\.com/storybook-kit/[A-Za-z0-9._-]*' "$readme" | sed 's#.*/##' | sort -u); do
  private=$(gh api "repos/storybook-kit/$repo" --jq .private 2>/dev/null || echo missing)
  if [ "$private" != "false" ]; then
    echo "profile links storybook-kit/$repo, which is $( [ "$private" = true ] && echo private || echo missing )"
    status=1
  fi
done
for url in $(grep -oE '(https?://|www\.)[^]) >"<]+' "$readme" | sort -u); do
  case "$url" in
    https://github.com/storybook-kit/*)
      path=${url#https://github.com/storybook-kit/}
      case "${path%%#*}" in
        "" | */*)
          echo "profile links $url, which is not a repository of this organization"
          status=1
          ;;
      esac
      ;;
    *)
      echo "profile links $url, which is not a repository of this organization"
      status=1
      ;;
  esac
done
if grep -nE '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' "$readme"; then
  echo "profile carries an email address"
  status=1
fi
exit $status
