source ./solution.sh

# Usage: check CASE EXPECTED N
check() {
  local c=$1; shift
  local expected=$1; shift
  local result
  result=$(prime_fib "$@")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 2 1
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 3 2
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 5 3
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 13 4
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 89 5
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 233 6
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 1597 7
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 28657 8
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 514229 9
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 433494437 10
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 2971215073 11
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 99194853094755497 12
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
}

hep_chunk_0000
echo OK
