# check CASE STRING EXPECTED
check() {
  local c=$1; shift
  local s=$1 want=$2 got
  # The sentinel keeps the trailing newlines of the output.
  got=$(anti_shuffle "$s"; printf x)
  got=${got%x}
  # The newline that ends the output is optional.
  if [[ "$got" != "$want" && "$got" != "$want"$'\n' ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "${got%$'\n'}" "$want"
    exit 1
  fi
}
