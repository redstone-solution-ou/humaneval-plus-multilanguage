# check CASE STRING [PREFIX...]
check() {
  local c=$1; shift
  local string=$1; shift
  local got want=''
  if (($# > 0)); then
    printf -v want '%s\n' "$@"
  fi
  # The final "x" keeps the trailing newlines of the output.
  got=$(all_prefixes "$string"; printf x)
  got=${got%x}
  if [ "$got" != "$want" ]; then
    printf 'case %s: all_prefixes %q: got %q, expected %q\n' "$c" "$string" "$got" "$want"
    exit 1
  fi
}
