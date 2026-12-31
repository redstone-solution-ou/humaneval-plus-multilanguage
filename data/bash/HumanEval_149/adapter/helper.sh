# check CASE COUNT EXPECTED... WORD...
# COUNT is the number of expected words; the words after them are the arguments.
check() {
  local c=$1; shift
  local n=$1; shift
  local want='' got
  if (( n > 0 )); then
    printf -v want '%s\n' "${@:1:n}"
    shift "$n"
  fi
  # The final "x" protects the trailing newlines from the command substitution.
  got=$(sorted_list_sum "$@"; printf x)
  got=${got%x}
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$want"
    exit 1
  fi
}
