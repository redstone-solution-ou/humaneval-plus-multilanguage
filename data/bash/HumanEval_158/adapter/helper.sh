# check CASE EXPECTED WORD...
check() {
  local c=$1; shift
  local want=$1; shift
  local got
  # The sentinel keeps trailing newlines; only the final one is removed.
  got=$(find_max "$@"; printf x)
  got=${got%x}
  got=${got%$'\n'}
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$want"
    exit 1
  fi
}
