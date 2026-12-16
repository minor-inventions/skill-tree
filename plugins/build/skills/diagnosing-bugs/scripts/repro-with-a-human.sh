#!/usr/bin/env bash
# For bugs that only show up when a person clicks through the app.
#
# Make a copy, swap the example steps below for real ones, then run it. The
# person reads each prompt in their terminal and acts on it. When they finish,
# every answer is printed as NAME=value so you can read the results back.
#
# Assume the person running it doesn't write code. Each prompt should ask for
# one action and say exactly where: the screen, the button, the thing to watch.
#
#   do_step "text"          print an instruction, then pause until Enter
#   ask NAME "question"     print a question, keep the typed reply as NAME

set -euo pipefail

results=""

do_step() {
  echo
  echo "-> $1"
  echo -n "   (press Enter when done) "
  read -r _ignored
}

ask() {
  echo
  echo "?? $2"
  echo -n "   > "
  local reply
  read -r reply
  results+="$1=$reply"$'\n'
}

# ---- your steps ----------------------------------------------------------

do_step "Open the app and go to the screen where the problem happens (e.g. Settings > Export)."

ask FAILED "Click the button that fails (e.g. 'Export CSV'). Did it go wrong? (y/n)"

ask SEEN "What did you see? Copy the first line of any error message, or type 'nothing'."

# ---- end of steps --------------------------------------------------------

echo
echo "=== answers ==="
echo -n "$results"
