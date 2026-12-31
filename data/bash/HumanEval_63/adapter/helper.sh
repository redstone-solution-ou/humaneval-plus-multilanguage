check() {
  local c=$1; shift
  local n=$1 expected=$2 result
  result=$(fibfib "$n")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: fibfib %s: got %q, expected %q\n' "$c" "$n" "$result" "$expected"
    exit 1
  fi
}
