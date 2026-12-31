# check CASE MUSIC_STRING [EXPECTED_BEAT...]
check() {
  local c=$1; shift
  local music_string=$1; shift
  local expected="$*" actual status
  actual=$(parse_music "$music_string")
  status=$?
  if (( status != 0 )); then
    printf 'case %s: got exit status %d with output [%s], expected [%s]\n' \
      "$c" "$status" "$actual" "$expected"
    exit 1
  fi
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: got [%s], expected [%s]\n' "$c" "$actual" "$expected"
    exit 1
  fi
}
