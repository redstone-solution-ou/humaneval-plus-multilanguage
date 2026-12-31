# check CASE EXPECTED TXT, where EXPECTED is true or false
check() {
  local c=$1; shift
  local expected=$1; shift
  local got status
  ( check_if_last_char_is_a_letter "$@" ) >/dev/null
  status=$?
  case $status in
    0) got=true ;;
    1) got=false ;;
    *) got="exit status $status" ;;
  esac
  if [[ $got != "$expected" ]]; then
    printf 'case %s: got %s, expected %s\n' "$c" "$got" "$expected" >&2
    exit 1
  fi
}
