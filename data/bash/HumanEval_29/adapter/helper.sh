# check CASE PREFIX COUNT STRING... EXPECTED...
# COUNT is the number of STRING words; the words after them are the expected result.
check() {
  local c=$1; shift
  local prefix=$1 n=$2; shift 2
  local -a strings=("${@:1:n}")
  shift "$n"
  local expected='' actual
  if (( $# > 0 )); then
    printf -v expected '%s\n' "$@"
  fi
  # The trailing "x" keeps the final newlines of the output.
  actual=$(filter_by_prefix "$prefix" "${strings[@]}"; printf x)
  actual=${actual%x}
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$actual" "$expected"
    exit 1
  fi
}
