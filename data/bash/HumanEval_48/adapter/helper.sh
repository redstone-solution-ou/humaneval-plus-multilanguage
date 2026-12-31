# check CASE TEXT EXPECTED   (EXPECTED is true or false)
check() {
  local c=$1; shift
  local text=$1 expected=$2 status result
  ( is_palindrome "$text" ) >/dev/null
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: is_palindrome %q: got %s, expected %s\n' "$c" "$text" "$result" "$expected"
    exit 1
  fi
}
