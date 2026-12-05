#!/usr/bin/env bash
# Create a new blog post.
#   English:  ./new-post.sh "My post title" [tag1,tag2]
#   Persian:  ./new-post.sh --fa english-url-slug "عنوان نوشته" [tag1,tag2]
# (A Persian title can't be turned into a URL, so you pick the slug yourself.)
set -euo pipefail
usage() { echo "usage: $0 \"Post title\" [tag1,tag2]"; echo "       $0 --fa url-slug \"عنوان\" [tag1,tag2]"; exit 1; }
lang="en"; slug=""
if [ "${1:-}" = "--fa" ]; then
  [ $# -ge 3 ] || usage
  lang="fa"; slug="$2"; shift 2
fi
[ $# -ge 1 ] || usage
title="$1"
tags="${2:-}"
date="$(date +%Y-%m-%d)"
[ -n "$slug" ] || slug="$title"
slug="$(echo "$slug" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$//g')"
if [ -z "$slug" ]; then echo "could not build a URL slug from the title; for Persian use: $0 --fa url-slug \"عنوان\""; exit 1; fi
file="$(dirname "$0")/_posts/${date}-${slug}.md"
if [ -e "$file" ]; then echo "already exists: $file"; exit 1; fi
if [ "$lang" = "fa" ]; then
  intro="مقدمه را اینجا بنویسید. هر چه بالای نشانگر زیر باشد در فهرست وبلاگ به عنوان خلاصه نمایش داده می‌شود."
  section="بخش"
else
  intro="Write your intro here. Everything above the marker below shows up as the excerpt on the blog index."
  section="Section"
fi
{
  echo "---"
  echo "title: \"$title\""
  echo "subtitle:"
  echo "tags: [${tags}]"
  echo "lang: $lang"
  echo "---"
  echo
  echo "$intro"
  echo
  echo "<!--more-->"
  echo
  echo "## $section"
  echo
} > "$file"
echo "created $file"
