# check CASE STRING EXPECTED   (EXPECTED is true or false)
check() {
  local c=$1; shift
  local input=$1 expected=$2 got status
  ( is_nested "$input" ) >/dev/null
  status=$?
  case $status in
    0) got=true ;;
    1) got=false ;;
    *) got="exit status $status" ;;
  esac
  if [[ $got != "$expected" ]]; then
    printf 'case %s: got %s, expected %s\n' "$c" "$got" "$expected"
    exit 1
  fi
}
