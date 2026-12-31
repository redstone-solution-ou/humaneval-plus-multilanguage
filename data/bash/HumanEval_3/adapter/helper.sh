# check CASE EXPECTED [OPERATION...]
# EXPECTED is "true" (exit status 0) or "false" (exit status 1).
check() {
  local c=$1; shift
  local expected=$1; shift
  local status got
  ( below_zero "$@" ) >/dev/null
  status=$?
  case $status in
    0) got=true ;;
    1) got=false ;;
    *) got="exit status $status" ;;
  esac
  if [[ $got != "$expected" ]]; then
    echo "case $c: got $got, expected $expected"
    exit 1
  fi
}
