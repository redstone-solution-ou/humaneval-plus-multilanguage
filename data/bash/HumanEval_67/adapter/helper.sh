# check CASE DESCRIPTION TOTAL EXPECTED
check() {
  local c=$1; shift
  local s=$1 n=$2 expected=$3 actual status
  actual=$(fruit_distribution "$s" "$n")
  status=$?
  if [[ $status -ne 0 || "$actual" != "$expected" ]]; then
    printf 'case %s: fruit_distribution %q %s: got %q (exit status %s), expected %q\n' \
      "$c" "$s" "$n" "$actual" "$status" "$expected"
    exit 1
  fi
}
