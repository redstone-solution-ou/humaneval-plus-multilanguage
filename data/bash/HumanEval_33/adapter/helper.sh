# check CASE [ARG...] -- [EXPECTED...]
check() {
  local c=$1; shift
  local -a args=()
  while (($# > 0)) && [[ $1 != -- ]]; do
    args+=("$1")
    shift
  done
  shift
  local IFS=' '
  local expected="$*" actual
  actual=$(sort_third "${args[@]}")
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: got [%s], expected [%s]\n' "$c" "$actual" "$expected"
    exit 1
  fi
}
