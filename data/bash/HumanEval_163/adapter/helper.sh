# check CASE A B [EXPECTED_DIGIT...]
check() {
  local c=$1; shift
  local a=$1 b=$2; shift 2
  local -a want=("$@") got=()
  local i ok=1
  mapfile -t got < <(generate_integers "$a" "$b")
  if (( ${#got[@]} != ${#want[@]} )); then
    ok=0
  else
    for i in "${!want[@]}"; do
      if [[ "${got[i]}" != "${want[i]}" ]]; then
        ok=0
        break
      fi
    done
  fi
  if (( ! ok )); then
    echo "case $c: got (${got[*]@Q}), expected (${want[*]@Q})"
    exit 1
  fi
}
