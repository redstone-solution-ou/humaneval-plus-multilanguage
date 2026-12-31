check() {
  local c=$1; shift
  local a=$1 b=$2 expected=$3 result status
  result=$(multiply "$a" "$b")
  status=$?
  if [[ $status -ne 0 || "$result" != "$expected" ]]; then
    printf 'case %s: multiply %s %s: got %q (exit status %s), expected %q\n' \
      "$c" "$a" "$b" "$result" "$status" "$expected"
    exit 1
  fi
}
