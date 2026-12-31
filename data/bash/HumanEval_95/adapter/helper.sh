# check CASE EXPECTED [KEY VALUE]...
# EXPECTED is true (exit status 0) or false (exit status 1).
check() {
  local c=$1 expected=$2 status result
  shift 2
  ( check_dict_case "$@" ) >/dev/null
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ "$result" != "$expected" ]]; then
    echo "case $c: got $result, expected $expected"
    exit 1
  fi
}
