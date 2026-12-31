# check CASE [ARG...] -- [EXPECTED...]
check() {
  local c=$1; shift
  local -a args=()
  while (( $# > 0 )) && [[ $1 != -- ]]; do
    args+=("$1")
    shift
  done
  shift
  local expected="$*" got status
  got=$(strange_sort_list "${args[@]}")
  status=$?
  if (( status != 0 )); then
    echo "case $c: exit status $status, got [$got], expected [$expected]"
    exit 1
  fi
  if [[ "$got" != "$expected" ]]; then
    echo "case $c: got [$got], expected [$expected]"
    exit 1
  fi
}
