# check CASE EXPECTED [SCORE...] [GUESS...]
# EXPECTED is one word: the expected values, separated by single spaces.
check() {
  local c=$1 expected=$2
  shift 2
  local actual
  actual=$(compare "$@")
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: got [%s], expected [%s]\n' "$c" "$actual" "$expected"
    exit 1
  fi
}
