# check CASE EXPECTED S0 S1  (EXPECTED is true or false)
check() {
  local c=$1; shift
  local expected=$1; shift
  local status got
  (same_chars "$@") >/dev/null
  status=$?
  case $status in
    0) got=true ;;
    1) got=false ;;
    *) got="exit status $status" ;;
  esac
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %s, expected %s\n' "$c" "$got" "$expected"
    exit 1
  fi
}
