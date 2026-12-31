# check CASE N EVEN ODD
check() {
  local c=$1; shift
  local n=$1 expected="$2 $3" got
  got=$(even_odd_palindrome "$n")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: even_odd_palindrome %s: got %q, expected %q\n' "$c" "$n" "$got" "$expected"
    exit 1
  fi
}
