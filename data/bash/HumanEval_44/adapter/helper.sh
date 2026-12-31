check() {
  local c=$1; shift
  local x=$1 base=$2 expected=$3 got
  got=$(change_base "$x" "$base")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: change_base %s %s: got %q, expected %q\n' \
      "$c" "$x" "$base" "$got" "$expected"
    exit 1
  fi
}
