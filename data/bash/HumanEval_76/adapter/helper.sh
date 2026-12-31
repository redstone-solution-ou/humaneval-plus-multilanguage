# check CASE EXPECTED X N   (EXPECTED is true or false)
check() {
  local c=$1; shift
  local expected=$1; shift
  local status result
  ( is_simple_power "$@" ) >/dev/null
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ $result != "$expected" ]]; then
    echo "case $c: is_simple_power $*: got $result, expected $expected"
    exit 1
  fi
}
