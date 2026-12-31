# check CASE NUM EVEN ODD
check() {
  local c=$1; shift
  local num=$1 expected="$2 $3" got
  got=$(even_odd_count "$num")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: even_odd_count %s: got %q, expected %q\n' "$c" "$num" "$got" "$expected"
    exit 1
  fi
}
