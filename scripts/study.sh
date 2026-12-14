# Study-session recorder. Source it (works in bash and zsh):
#   echo 'source ~/Hack4u/scripts/study.sh' >> ~/.bashrc   # or ~/.zshrc
#
#   study start "Introducción a Linux" "Clase 12"   # begin
#   ...practice in the terminal...
#   study end                                        # writes the notes file
#   study status                                     # is a session open?
#
# It takes the shell history written since "start", drops noise (ls, cd, clear...)
# and anything that looks like a secret, and fills templates/session-notes.md.
# Summary, errors and lessons learned stay as TODO for you to complete.
# shortcut: the history offset is a line count, so if HISTSIZE rotates the file
# mid-session the notes may miss commands; fine for sessions of an hour or two.

STUDY_DIR="${STUDY_DIR:-$HOME/study}"
STUDY_TEMPLATE="${STUDY_TEMPLATE:-$HOME/Hack4u/templates/session-notes.md}"

study() {
  local cmd="${1:-status}" f="$STUDY_DIR/.session" hist
  mkdir -p "$STUDY_DIR"
  if [ -n "$ZSH_VERSION" ]; then
    fc -W 2>/dev/null; hist="${HISTFILE:-$HOME/.zsh_history}"
  else
    history -a; hist="${HISTFILE:-$HOME/.bash_history}"
  fi

  case "$cmd" in
    start)
      if [ -f "$f" ]; then echo "A session is already open. Run: study end"; return 1; fi
      printf '%s\n%s\n%s\n%s\n' "${2:-Course}" "${3:-}" "$(date '+%F %H:%M')" \
        "$(wc -l < "$hist" 2>/dev/null || echo 0)" > "$f"
      echo "Session started: ${2:-Course} ${3:-}" ;;

    end)
      if [ ! -f "$f" ]; then echo 'No open session. Run: study start "Course" "Lesson"'; return 1; fi
      local course lesson started off now tmp raw slug out skipped
      course=$(sed -n 1p "$f"); lesson=$(sed -n 2p "$f")
      started=$(sed -n 3p "$f"); off=$(sed -n 4p "$f")
      now=$(wc -l < "$hist" 2>/dev/null || echo 0)
      [ "$now" -lt "$off" ] && off=0          # history was truncated: take everything
      tmp=$(mktemp); raw=$(mktemp)
      tail -n +$((off + 1)) "$hist" | sed -E 's/^: [0-9]+:[0-9]+;//' \
        | grep -vE '^#[0-9]+$' | grep -vE '^(study|ls|ll|cd|clear|exit|pwd|history)( |$)' \
        | awk 'NF && !seen[$0]++' > "$raw"
      skipped=$(grep -ciE 'password|token|secret|api[_-]?key|passwd=|sshpass' "$raw")
      grep -viE 'password|token|secret|api[_-]?key|passwd=|sshpass' "$raw" > "$tmp"
      slug=$(printf '%s' "$course" | tr '[:upper:]' '[:lower:]' | sed 's/á/a/g;s/é/e/g;s/í/i/g;s/ó/o/g;s/ú/u/g;s/ñ/n/g;s/[^a-z0-9]\{1,\}/-/g;s/^-//;s/-$//')
      out="$STUDY_DIR/$(date +%F)-$slug.md"
      [ -e "$out" ] && out="$STUDY_DIR/$(date +%F-%H%M)-$slug.md"
      sed -e "s|{{COURSE}}|$course|g" -e "s|{{LESSON}}|$lesson|g" \
          -e "s|{{DATE}}|$started|g" -e "/{{COMMANDS}}/{r $tmp" -e 'd}' \
          "$STUDY_TEMPLATE" > "$out"
      rm -f "$f" "$tmp" "$raw"
      echo "Notes written: $out ($(grep -c . "$out") lines; $skipped command(s) skipped as sensitive)" ;;

    status)
      if [ -f "$f" ]; then echo "Open session: $(sed -n 1p "$f") $(sed -n 2p "$f") since $(sed -n 3p "$f")"
      else echo "No open session."; fi ;;

    *) echo 'Usage: study start "Course" "Lesson" | study end | study status' ;;
  esac
}
