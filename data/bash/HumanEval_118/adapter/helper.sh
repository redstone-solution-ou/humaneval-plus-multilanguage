check() {
  local c=$1; shift
  local word=$1 expected=$2 got
  got=$(get_closest_vowel "$word")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got "%s", expected "%s"\n' "$c" "$got" "$expected"
    exit 1
  fi
}
