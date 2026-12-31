# check CASE STRING EXPECTED
# The final newline of the output is optional; everything else must match exactly.
check() {
  local c=$1; shift
  local s=$1 expected=$2 got
  # The sentinel keeps the trailing newlines that $(...) would strip.
  got=$(encrypt "$s"; printf x)
  got=${got%x}
  if [[ "$got" != "$expected" && "$got" != "$expected"$'\n' ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "${got%$'\n'}" "$expected" >&2
    exit 1
  fi
}
