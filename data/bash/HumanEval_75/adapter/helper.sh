# check CASE A EXPECTED: EXPECTED is true or false.
# The stub also returns 1, so any output (stdout or stderr) is a failure too.
check() {
  local c=$1; shift
  local a=$1 expected=$2 out status result
  out=$(is_multiply_prime "$a" 2>&1)
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ -n $out ]]; then
    printf 'case %s: is_multiply_prime %s: got %s with unexpected output %q, expected %s\n' \
      "$c" "$a" "$result" "$out" "$expected"
    exit 1
  fi
  if [[ $result != "$expected" ]]; then
    printf 'case %s: is_multiply_prime %s: got %s, expected %s\n' \
      "$c" "$a" "$result" "$expected"
    exit 1
  fi
}
