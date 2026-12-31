# is_close GOT EXPECTED: succeeds if GOT is a number close enough to EXPECTED.
is_close() {
  local number='^[+-]?([0-9]+\.?[0-9]*|\.[0-9]+)([eE][+-]?[0-9]+)?$'
  [[ $1 =~ $number ]] || return 1
  gawk -- 'BEGIN {
    got = ARGV[1] + 0
    want = ARGV[2] + 0
    diff = got - want
    if (diff < 0) diff = -diff
    size = (want < 0 ? -want : want)
    exit !(diff <= 1e-06 + 1e-7 * size)
  }' "$1" "$2"
}

# check CASE EXPECTED NUMBER...
check() {
  local c=$1; shift
  local expected=$1; shift
  local got
  got=$(mean_absolute_deviation "$@")
  if ! is_close "$got" "$expected"; then
    printf 'case %s: got %q, expected %s\n' "$c" "$got" "$expected" >&2
    exit 1
  fi
}
