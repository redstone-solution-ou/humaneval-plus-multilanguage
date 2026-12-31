# check CASE EXPECTED [INTEGER...]
# EXPECTED is true (exit status 0) or false (exit status 1).
check() {
  local c=$1; shift
  local expected=$1; shift
  local status result
  (move_one_ball "$@") >/dev/null
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ $result != "$expected" ]]; then
    echo "case $c: move_one_ball $*: got $result, expected $expected"
    exit 1
  fi
}
