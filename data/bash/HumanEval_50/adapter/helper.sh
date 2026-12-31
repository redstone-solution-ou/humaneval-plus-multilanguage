check() {
  local c=$1; shift
  local s=$1 expected=$2 got status
  got=$(decode_shift "$s")
  status=$?
  if ((status != 0)); then
    printf 'case %s: exit status %d, got %q, expected %q\n' "$c" "$status" "$got" "$expected"
    exit 1
  fi
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"
    exit 1
  fi
}
