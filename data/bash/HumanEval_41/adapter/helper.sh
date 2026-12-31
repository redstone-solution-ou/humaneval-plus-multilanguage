check() {
  local c=$1; shift
  local n=$1 expected=$2 result
  result=$(car_race_collision "$n")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected"
    exit 1
  fi
}
