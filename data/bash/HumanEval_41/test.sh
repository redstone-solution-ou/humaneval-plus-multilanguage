source ./solution.sh

check() {
  local c=$1; shift
  local n=$1 expected=$2 result
  result=$(car_race_collision "$n")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 2 4
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 3 9
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 4 16
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 8 64
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 10 100
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 5 25
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 6 36
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 12 144
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 15 225
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 20 400
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 1 1
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 25 625
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 7 49
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 100 10000
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 500 250000
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 24 576
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 101 10201
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 14 196
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 99 9801
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 23 529
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 19 361
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 47 2209
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 48 2304
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 46 2116
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 26 676
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 499 249001
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 27 729
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 98 9604
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 28 784
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 18 324
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 45 2025
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 498 248004
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 13 169
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 102 10404
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 11 121
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 17 289
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 501 251001
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 68 4624
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 21 441
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 30 900
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 10000 100000000
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 987654 975460423716
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 1000 1000000
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 1002 1004004
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 97 9409
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 9999 99980001
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 987653 975458448409
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 22 484
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 29 841
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 10001 100020001
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 16 256
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 31 961
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 9998 99960004
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 89 7921
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 44 1936
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 9997 99940009
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 1003 1006009
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 83 6889
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 43 1849
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 84 7056
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 100000 10000000000
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 1000000000 1000000000000000000
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 59 3481
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 58 3364
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 999 998001
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 987652 975456473104
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 998 996004
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 57 3249
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 997 994009
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 996 992016
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 56 3136
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 9 81
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 55 3025
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 92 8464
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 50 2500
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 42 1764
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 54 2916
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 53 2809
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 87 7569
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
echo OK
