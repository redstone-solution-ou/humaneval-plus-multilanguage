# check CASE EXPECTED A
# EXPECTED is "true" (exit status 0) or "false" (exit status 1).
check() {
  local c=$1; shift
  local expected=$1; shift
  local status result
  is_cube "$@" >/dev/null
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ "$result" != "$expected" ]]; then
    echo "case $c: is_cube $*: got $result, expected $expected"
    exit 1
  fi
}
