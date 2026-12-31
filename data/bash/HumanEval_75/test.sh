source ./solution.sh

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

hep_chunk_0000() {
  check 0 5 false
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 30 true
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 8 true
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 10 false
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 33 false
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 49 false
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 77 false
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 91 false
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 99 true
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 6 false
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 90 false
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 98 true
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 25 false
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 21 false
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 48 false
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 20 true
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 22 false
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 32 false
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 26 false
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 78 true
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 19 false
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 47 false
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 31 false
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 29 false
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 -98 false
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 -37 false
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 -38 false
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 28 true
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 18 true
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 23 false
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 -92 false
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 -2 false
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 57 false
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 -99 false
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 58 false
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 56 false
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 -1 false
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 92 true
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 1 false
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 -80 false
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 34 false
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 -75 false
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 -100 false
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 -95 false
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 16 false
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 -94 false
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 17 false
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 59 false
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 -7 false
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 93 false
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 -82 false
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 -15 false
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 -81 false
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 -96 false
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 -74 false
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 2 false
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 3 false
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 7 false
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 97 false
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 42 true
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 -101 false
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 43 false
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 44 true
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 45 true
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 -56 false
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 60 false
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 -55 false
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 46 false
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 62 false
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 55 false
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 61 false
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 41 false
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 40 false
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 -57 false
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 63 true
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 -102 false
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 52 true
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 -72 false
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 -97 false
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 94 false
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 12 true
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 89 false
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 53 false
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 0 false
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 64 false
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 -58 false
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 65 false
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 -71 false
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 95 false
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 35 false
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 -70 false
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 96 false
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 -59 false
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 15 false
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 -33 false
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
echo OK
