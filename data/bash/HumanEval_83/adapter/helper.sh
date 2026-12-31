# check CASE EXPECTED N
check() {
  local c=$1; shift
  local expected=$1; shift
  local got
  got=$(starts_one_ends "$@")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %s, expected %s\n' "$c" "${got:-<nothing>}" "$expected"
    exit 1
  fi
}
