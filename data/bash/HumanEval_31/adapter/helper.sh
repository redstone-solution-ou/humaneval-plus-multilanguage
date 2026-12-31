# Usage: check CASE EXPECTED N
# EXPECTED is true or false: the expected exit status 0 or 1 of is_prime N.
check() {
  local c=$1; shift
  local expected=$1; shift
  local status got
  ( is_prime "$@" ) >/dev/null
  status=$?
  case $status in
    0) got=true ;;
    1) got=false ;;
    *) got="exit status $status" ;;
  esac
  if [[ $got != "$expected" ]]; then
    echo "case $c: is_prime $*: got $got, expected $expected"
    exit 1
  fi
}
