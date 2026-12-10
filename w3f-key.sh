#!/bin/sh
# Runs when the container starts: puts the Web3Forms key into the contact form.
# The key comes from the W3F_KEY variable in Easypanel (App > Environment).
# Without it, the "Send message" button opens the visitor's email app instead.
f="${W3F_HTML:-/usr/share/nginx/html/index.html}"
if [ -z "$W3F_KEY" ]; then
  echo "w3f-key: W3F_KEY is not set, the contact form will open the email app"
  exit 0
fi
case "$W3F_KEY" in
  *[!0-9a-fA-F-]*) echo "w3f-key: W3F_KEY has unexpected characters, not used"; exit 0 ;;
esac
sed -i "s/__W3F_KEY__/$W3F_KEY/" "$f" && echo "w3f-key: Web3Forms key added to the contact form"
