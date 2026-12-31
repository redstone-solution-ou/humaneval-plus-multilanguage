# Usage: check CASE TEXT [EXPECTED]
# Without EXPECTED, the solution must print nothing.
check() {
  local c=$1; shift
  local text=$1 expected=${2-} got status
  got=$(string_to_md5 "$text")
  status=$?
  if (( status != 0 )); then
    printf 'case %s: got exit status %d with output %q, expected exit status 0 with output %q\n' \
      "$c" "$status" "$got" "$expected"
    exit 1
  fi
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"
    exit 1
  fi
}
