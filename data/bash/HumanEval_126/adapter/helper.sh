# check CASE EXPECTED [NUMBER...]: EXPECTED is true or false.
check() {
  local c=$1; shift
  local want=$1; shift
  local got status
  ( is_sorted "$@" ) >/dev/null
  status=$?
  case $status in
    0) got=true ;;
    1) got=false ;;
    *) got="exit status $status" ;;
  esac
  if [[ $got != "$want" ]]; then
    echo "case $c: is_sorted $*: got $got, expected $want"
    exit 1
  fi
}
