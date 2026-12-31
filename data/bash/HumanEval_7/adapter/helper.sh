# check CASE SUBSTRING COUNT STRING... EXPECTED...
# COUNT is the number of STRING words; the words after them are the expected lines.
check() {
  local c=$1; shift
  local substring=$1 count=$2; shift 2
  local -a strings=("${@:1:count}")
  shift "$count"
  local want='' got
  if (( $# > 0 )); then
    printf -v want '%s\n' "$@"
  fi
  # The trailing "x" keeps the final newlines of the output.
  got=$(filter_by_substring "$substring" "${strings[@]}"; printf 'x')
  got=${got%x}
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$want"
    exit 1
  fi
}
