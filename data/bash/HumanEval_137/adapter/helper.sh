# float_close RESULT EXPECTED: succeeds if RESULT is a number close to EXPECTED.
float_close() {
  [[ $1 == "$2" ]] && return 0
  [[ $1 =~ ^[+-]?([0-9]+\.?[0-9]*|\.[0-9]+)([eE][+-]?[0-9]+)?$ ]] || return 1
  gawk -- 'BEGIN {
    r = ARGV[1] + 0; e = ARGV[2] + 0
    d = r - e; if (d < 0) d = -d
    m = e < 0 ? -e : e
    exit !(d <= 1e-06 + 1e-7 * m)
  }' "$1" "$2"
}

# check CASE KIND EXPECTED A B
# KIND is "none" (nothing must be printed), "float" (compared with a
# tolerance) or "exact" (compared as text).
check() {
  local c=$1; shift
  local kind=$1 expected=$2; shift 2
  local result status ok=1
  result=$(compare_one "$@")
  status=$?
  if (( status != 0 )); then
    ok=0
  elif [[ $kind == float ]]; then
    float_close "$result" "$expected" || ok=0
  else
    [[ $result == "$expected" ]] || ok=0
  fi
  if (( ! ok )); then
    if [[ $kind == none ]]; then
      expected="(no output)"
    fi
    printf 'case %s: compare_one %s: got "%s" (exit status %d), expected "%s"\n' \
      "$c" "${*@Q}" "$result" "$status" "$expected"
    exit 1
  fi
}
