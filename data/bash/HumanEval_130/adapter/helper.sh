# numbers_close COUNT RESULT... EXPECTED...
# Succeeds if the COUNT results are numbers that are close to the expected ones.
numbers_close() {
  gawk 'BEGIN {
    n = ARGV[1] + 0
    for (i = 2; i <= n + 1; i++) {
      if (ARGV[i] !~ /^[-+]?([0-9]+\.?[0-9]*|\.[0-9]+)([eE][-+]?[0-9]+)?$/) exit 1
      got = ARGV[i] + 0
      want = ARGV[i + n] + 0
      diff = got - want
      if (diff < 0) diff = -diff
      size = want < 0 ? -want : want
      if (!(diff <= 1e-06 + 1e-7 * size)) exit 1
    }
    exit 0
  }' "$@"
}

# check CASE N EXPECTED...
check() {
  local c=$1; shift
  local n=$1; shift
  local -a want=("$@") got=()
  local out
  out=$(tri "$n")
  IFS=$' \t\n' read -r -d '' -a got <<< "$out"
  if ((${#got[@]} != ${#want[@]})) ||
    ! numbers_close "${#want[@]}" "${got[@]}" "${want[@]}"; then
    printf 'case %s: tri %s: got [%s], expected [%s]\n' "$c" "$n" "$out" "${want[*]}"
    exit 1
  fi
}
