check() {
  local c=$1; shift
  local sentence=$1 expected=$2 result
  result=$(words_in_sentence "$sentence")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: words_in_sentence %q: got %q, expected %q\n' "$c" "$sentence" "$result" "$expected"
    exit 1
  fi
}
