# check CASE N EXPECTED...
check() {
  local c=$1; shift
  local n=$1; shift
  local actual expected
  actual=$(get_odd_collatz "$n")
  expected=$(printf '%s\n' "$@")
  if [[ "$actual" != "$expected" ]]; then
    echo "case $c: get_odd_collatz $n: got [${actual//$'\n'/ }], expected [${expected//$'\n'/ }]"
    exit 1
  fi
}
