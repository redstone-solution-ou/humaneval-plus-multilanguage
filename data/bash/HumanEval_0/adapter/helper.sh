# check CASE EXPECTED [NUMBER...] THRESHOLD
# EXPECTED is "true" (exit status 0) or "false" (exit status 1).
check() {
  local c=$1; shift
  local expected=$1; shift
  local status result
  ( has_close_elements "$@" )
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ $result != "$expected" ]]; then
    echo "case $c: got $result, expected $expected" >&2
    exit 1
  fi
}
