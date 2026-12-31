# check CASE [ARG...] -- [EXPECTED...]
check() {
  local c=$1; shift
  local -a input=()
  while [[ $1 != -- ]]; do
    input+=("$1")
    shift
  done
  shift
  local expected="$*" result
  result=$(sort_array "${input[@]}")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got [%s], expected [%s]\n' "$c" "$result" "$expected"
    exit 1
  fi
}
