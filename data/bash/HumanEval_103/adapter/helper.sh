# check CASE EXPECTED N M
check() {
  local c=$1; shift
  local expected=$1; shift
  local actual
  actual=$(rounded_avg "$@")
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: rounded_avg %s: got %q, expected %q\n' "$c" "$*" "$actual" "$expected"
    exit 1
  fi
}
