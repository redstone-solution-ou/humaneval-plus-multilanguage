# check CASE EXPECTED [INT...]
# EXPECTED is the empty string when there is no 2nd smallest element.
check() {
  local c=$1; shift
  local expected=$1; shift
  local got status
  got=$(next_smallest "$@")
  status=$?
  if (( status != 0 )); then
    echo "case $c: got exit status $status with output '$got', expected status 0 with output '$expected'"
    exit 1
  fi
  if [[ "$got" != "$expected" ]]; then
    echo "case $c: got '$got', expected '$expected'"
    exit 1
  fi
}
