# check CASE EXPECTED X Y Z, where EXPECTED is true or false
check() {
  local c=$1; shift
  local expected=$1; shift
  local status result
  any_int "$@"
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ $result != "$expected" ]]; then
    echo "case $c: any_int $*: got $result, expected $expected"
    exit 1
  fi
}
