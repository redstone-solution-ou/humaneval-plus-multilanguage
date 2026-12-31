# check CASE STRING EXPECTED   (EXPECTED is true or false)
check() {
  local c=$1; shift
  local want=$2 got status
  ( prime_length "$1" ) >/dev/null
  status=$?
  case $status in
    0) got=true ;;
    1) got=false ;;
    *) got="exit status $status" ;;
  esac
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: prime_length %q: got %s, expected %s\n' "$c" "$1" "$got" "$want"
    exit 1
  fi
}
