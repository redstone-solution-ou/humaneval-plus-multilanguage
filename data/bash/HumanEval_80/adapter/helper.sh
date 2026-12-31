# check CASE STRING EXPECTED   (EXPECTED is true or false)
check() {
  local c=$1; shift
  local expected=$2 status result
  ( is_happy "$1" ) >/dev/null
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: is_happy %q: got %s, expected %s\n' "$c" "$1" "$result" "$expected"
    exit 1
  fi
}
