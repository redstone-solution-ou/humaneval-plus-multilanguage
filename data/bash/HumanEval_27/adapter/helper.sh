check() {
  local c=$1; shift
  local input=$1 expected=$2 got
  # The final "x" keeps the trailing newlines of the output.
  got=$(flip_case "$input"; printf x)
  got=${got%x}
  got=${got%$'\n'}
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"
    exit 1
  fi
}
