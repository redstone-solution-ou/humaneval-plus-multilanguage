# check N S C EXPECTED_STRING EXPECTED_FLAG
check() {
  local c=$1; shift
  local got want
  want=$3$'\n'$4
  got=$(reverse_delete "$1" "$2")
  if [[ $got != "$want" ]]; then
    printf 'case %s: got %s, expected %s\n' "$c" "${got@Q}" "${want@Q}"
    exit 1
  fi
}
