# Usage: check CASE EXPECTED X N   (EXPECTED is true or false)
check() {
  local c=$1; shift
  local expected=$1; shift
  local status result
  ( simplify "$@" ) >/dev/null
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ $result != "$expected" ]]; then
    printf 'case %s: got %s, expected %s\n' "$c" "$result" "$expected"
    exit 1
  fi
}
