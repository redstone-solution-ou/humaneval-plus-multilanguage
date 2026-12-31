# check CASE EXPECTED N   (EXPECTED is "true" or "false")
check() {
  local c=$1; shift
  local expected=$1; shift
  local status result
  is_equal_to_sum_even "$@"
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ $result != "$expected" ]]; then
    echo "case $c: is_equal_to_sum_even $*: got $result, expected $expected"
    exit 1
  fi
}
