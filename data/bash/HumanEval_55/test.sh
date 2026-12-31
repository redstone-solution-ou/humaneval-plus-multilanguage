source ./solution.sh

# check CASE EXPECTED N
check() {
  local c=$1; shift
  local expected=$1; shift
  local result
  result=$(fib "$@")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 55 10
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 1 1
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 21 8
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 89 11
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 144 12
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 0 0
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 0 0
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 1 1
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 987 16
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 1 2
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 1597 17
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 610 15
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 377 14
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 6557470319842 63
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 10610209857723 64
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 233 13
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 2 3
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 308061521170129 71
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 498454011879264 72
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 190392490709135 70
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 9227465 35
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 4052739537881 62
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 117669030460994 69
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 14930352 36
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 5702887 34
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 2504730781961 61
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 44945570212853 67
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 3 4
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 5 5
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 27777890035288 66
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 17167680177565 65
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 1304969544928657 74
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 806515533049393 73
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 2111485077978050 75
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 701408733 44
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 317811 28
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 2584 18
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 8 6
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 1134903170 45
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 72723460248141 68
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 514229 29
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 13 7
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 196418 27
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 420196140727489673 86
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 1548008755920 60
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
}

hep_chunk_0000
echo OK
