# check CASE [L1_ITEM...] -- [L2_ITEM...] -- [EXPECTED_ITEM...]
check() {
  local c=$1; shift
  local -a args=()
  local seps=0 expected="" got status
  while (( $# )); do
    if [[ $1 == -- ]] && (( seps++ )); then
      shift
      break
    fi
    args+=("$1")
    shift
  done
  if (( $# )); then
    expected=$(printf '%s\n' "$@")
  fi
  got=$(common "${args[@]}")
  status=$?
  if (( status != 0 )); then
    printf 'case %s: got exit status %d with output %q, expected %q\n' "$c" "$status" "$got" "$expected"
    exit 1
  fi
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"
    exit 1
  fi
}
