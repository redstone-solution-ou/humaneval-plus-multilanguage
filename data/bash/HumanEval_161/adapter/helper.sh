# check CASE STRING EXPECTED
# The output must be EXPECTED followed by one newline. The "x" keeps the
# trailing newlines that a command substitution removes.
check() {
  local c=$1; shift
  local got want=$2$'\n'
  got=$(solve "$1"; printf x)
  got=${got%x}
  if [[ $got != "$want" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$want"
    exit 1
  fi
}
