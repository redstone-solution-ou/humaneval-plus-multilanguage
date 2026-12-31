source ./solution.sh

# check CASE EXPECTED CAPACITY [ROW...]
check() {
  local c=$1; shift
  local expected=$1; shift
  local got
  got=$(max_fill "$@")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 6 1 $'0 0 1 0' $'0 1 0 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 5 2 $'0 0 1 1' $'0 0 0 0' $'1 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 0 5 $'0 0 0' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 4 2 $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 2 9 $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 5 2 $'1 0 0 1' $'0 1 1 1' $'0 0 0 0' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 4 3 $'1 1 1' $'1 0 1' $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 0 1 $'0 0 0' $'0 0 0' $'0 0 0' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 4 2 $'0 1 0 1' $'1 0 0 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 3 2 $'1 0 0' $'0 1 0' $'0 0 1'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 3 1 $'1 0 0' $'0 1 0' $'0 0 1'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 4 2 $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 4 2 $'0 0 1 0' $'0 0 1 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 0 1 $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 3 3 $'1 0 0 1' $'0 1 1 0' $'1 0 0 1'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 5 2 $'0 0 1 0' $'0 0 1 0' $'1 1 1 1' $'0 0 1 0'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 4 3 $'0 1 0 1' $'1 0 0 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 4 2 $'1 0 0' $'0 1 0' $'0 0 1' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 0 1 $'0 0 0' $'0 0 0' $'0 0 0' $'0 0 0' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 2 3 $'0 1 0 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 4 3 $'1 0 0' $'0 1 0' $'0 0 1' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 4 4 $'1 1 1' $'1 0 1' $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 0 1 $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 3 2 $'0 1 0' $'0 0 1' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 0 2 $'0 0 0' $'0 0 0' $'0 0 0' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 3 4 $'0 1 0' $'0 0 1' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 2 4 $'0 1 0' $'0 0 1'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 3 3 $'0 1 0' $'0 0 1' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 4 3 $'0 1 0' $'0 1 0' $'0 0 1' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 6 2 $'0 0 1 0' $'0 1 1 0' $'0 1 1 0' $'1 1 1 1' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 0 3 $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 2 2 $'1 1 1'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 6 4 $'1 1 1' $'1 0 1' $'1 1 1' $'1 1 1' $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 0 4 $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 2 1 $'1 0 0' $'0 1 0'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 7 1 $'0 0 1 0' $'0 0 1 0' $'1 1 1 1' $'0 0 1 0'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 3 4 $'0 0 1 0' $'0 0 1 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 1 1 $'0 0 1' $'0 0 0' $'0 0 0' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 0 3 $'0 0 0' $'0 0 0' $'0 0 0' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 0 4 $'0 0 0' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 4 4 $'1 0 0' $'0 1 0' $'0 0 1' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 17 1 $'1 1 1' $'1 0 1' $'1 1 1' $'1 1 1' $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 3 1 $'0 1 0 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 3 1 $'0 1 0' $'0 0 1' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 4 1 $'1 0 0' $'0 1 0' $'0 0 1' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 4 3 $'0 0 1 0' $'0 0 1 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 8 1 $'1 1 1' $'1 0 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 6 1 $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 0 2 $'0 0 0'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 2 4 $'0 1 0' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 5 2 $'0 1 0' $'1 0 0' $'0 0 1' $'1 0 0' $'0 1 0'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 1 4 $'1 1 1'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 5 3 $'0 0 1 0' $'0 0 1 0' $'1 1 1 1' $'0 0 1 0'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 0 5 $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 3 2 $'1 0 0 1' $'0 1 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 2 6 $'0 0 1 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 0 4 $'0 0 0' $'0 0 0' $'0 0 0' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 5 1 $'1 0 0' $'0 1 0' $'0 0 1' $'1 0 0' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 3 4 $'0 1 0 1' $'1 0 0 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 0 3 $'0 0 0' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 2 3 $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 6 3 $'0 0 1 0' $'0 0 1 0' $'1 1 1 1' $'0 0 1 0' $'0 0 1 0'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 4 3 $'1 0 0' $'1 1 0' $'0 0 1' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 6 2 $'1 1 1' $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 4 4 $'0 1 0' $'0 1 0' $'0 0 1' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 11 1 $'1 1 1' $'1 0 1' $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 0 2 $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 1 6 $'1 0'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 0 6 $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 4 5 $'1 0 0' $'0 1 0' $'0 0 1' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 0 5 $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 6 3 $'1 0 0' $'0 1 0' $'0 0 1' $'1 0 0' $'1 0 0' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 0 7 $'0 0 0'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 0 3 $'0 0 0'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 4 2 $'1 0 0 1' $'0 1 1 1' $'0 0 0 0' $'1 0 0 1'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 3 6 $'1 0' $'1 0' $'1 0'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 2 4 $'1 0 0' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 0 3 $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 2 2 $'1 0 0 1' $'0 0 0 0' $'1 0 0 1'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 1 7 $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 5 2 $'1 0 0 1' $'0 1 1 1' $'0 0 0 0' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 2 1 $'1 0 0 0' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 7 4 $'0 1 1' $'0 1 1' $'1 0 1' $'1 1 1' $'1 1 1' $'0 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 2 3 $'1 0 0 1' $'0 0 0 0' $'1 0 0 1'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 2 2 $'0 1 0 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 1 1 $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 0 6 $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 3 3 $'1 0 0' $'0 1 0' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 0 6 $'0 0 0'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 2 4 $'1 0 0 1' $'0 0 0 0' $'1 0 0 1'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 7 2 $'1 0 1 0' $'0 1 1 0' $'0 1 1 0' $'1 0 1 0' $'1 1 1 1' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 0 3 $'0 0 0 0' $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 0 4 $'0 0 0' $'0 0 0' $'0 0 0' $'0 0 0' $'0 0 0' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 5 7 $'0 1 0' $'0 1 0' $'0 1 0' $'0 0 1' $'0 1 0'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 1 7 $'1 1 1'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 0 6 $'0' $'0' $'0'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 4 3 $'1 0 0 1' $'0 1 1 1' $'0 0 0 0' $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 1 6 $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 0 6 $'0' $'0' $'0' $'0'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 3 1 $'1 1 1'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 0 3 $'0 0 0' $'0 0 0' $'0 0 0' $'0 0 0' $'0 0 0' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 7 2 $'0 0 1 0' $'0 1 1 0' $'0 1 1 0' $'1 1 1 1' $'0 1 1 0' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 3 2 $'0 0 1 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 14 1 $'1 0 1 0' $'0 1 1 0' $'0 1 1 0' $'1 0 1 0' $'1 1 1 1' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 0 4 $'0 0 0 0' $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 4 2 $'1 0 0 0' $'0 1 1 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 6 1 $'0 0 1 1' $'0 0 1 1' $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 2 3 $'0 0 0' $'0 0 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 3 4 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 4 3 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 5 2 $'1 0 0' $'0 1 0' $'0 0 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 3 2 $'0 0 0 0 0' $'1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 16 1 $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 3 3 $'0 1 1 1' $'1 0 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 5 2 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 3 2 $'0 0 0 0 0' $'1 1 1 1 1' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 6 2 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 8 1 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 20 1 $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 4 3 $'1 0 0 0' $'0 1 1 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 4 2 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 6 1 $'1 1 1 1' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 6 1 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 4 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 3 4 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 2 3 $'0 0 0 0 0' $'1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 6 2 $'0 0 0 0 0' $'1 1 1 1 1' $'1 1 1 1 1' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 8 1 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 3 4 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 5 3 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 5 1 $'0 0 0 1' $'0 1 1 1' $'0 0 0 0' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 5 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 6 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 6 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 5 3 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 6 1 $'1 1 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 3 2 $'0 0 0 0 0' $'1 1 1 1 1' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 5 2 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 6 1 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 9 2 $'0 0 0 0 1' $'0 0 0 0 1' $'1 1 1 1 1' $'1 1 1 1 1' $'0 0 0 0 1'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 4 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 0' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 4 3 $'1 1 1 1 1' $'1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 4 1 $'0 0 1 1' $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 5 1 $'0 0 0 0 0' $'1 1 1 1 1' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 7 2 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 3 2 $'0 0 0 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 5 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 0' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 2 3 $'0 0 0 0 0' $'1 1 1 1 1' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 3 3 $'0 0 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 6 3 $'1 0 0 0' $'0 1 1 0' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 2 4 $'0 0 0 0 0' $'1 1 1 1 1' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 2 3 $'0 0 1 1' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 6 3 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 7 4 $'0 0 0 0 1' $'0 0 0 0 1' $'1 1 1 1 1' $'1 1 1 1 1' $'0 0 0 0 1'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 7 3 $'1 0 0 0' $'0 1 1 0' $'1 1 1 1' $'1 1 1 1' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 5 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 3 2 $'0 0 0' $'0 0 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 3 3 $'0 0 1 1' $'0 0 1 1' $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 5 3 $'0 0 0 1' $'0 1 1 1' $'0 0 0 0' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 4 3 $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 3 4 $'0 0 1 1' $'0 0 1 1' $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 5 3 $'0 1 1 0' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 8 1 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 1 1 $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 5 4 $'1 0 0 0' $'0 1 1 0' $'1 1 1 1' $'1 1 1 1' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 6 3 $'1 1 1 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 4 1 $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 7 1 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 2 1 $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 2 2 $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 6 1 $'0 0 1 1' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 8 2 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 3 2 $'0 0 1 1' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 6 5 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 4 2 $'0 0 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 8 1 $'0 0 1 1' $'0 0 1 1' $'1 1 0 0' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 2 4 $'0 0 0 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 2 4 $'0 1 1 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 10 1 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 2 2 $'1 0 0 0' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 7 3 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 2 4 $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 2 3 $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 5 3 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1' $'0 0 0 0' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 6 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 4 5 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 7 2 $'1 0 0 0' $'0 1 1 0' $'1 1 1 1' $'1 0 0 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 6 2 $'0 0 0 0 0' $'1 1 1 1 1' $'1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 4 3 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 24 1 $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 2 3 $'1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 8 3 $'1 0 0 0' $'0 1 1 0' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 7 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 1 2 $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 8 3 $'0 0 0 1' $'1 1 1 1' $'1 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 5 4 $'0 0 0 0 1' $'1 1 1 1 1' $'1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 3 1 $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 5 4 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 3 5 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 5 3 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 2 3 $'0 0 0' $'0 0 1' $'1 1 1' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 2 2 $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 3 4 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 5 1 $'1 1 1 1 1' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 6 2 $'0 1 1 1' $'1 0 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 4 4 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 3 3 $'1 1 1' $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 12 1 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1' $'0 0 0 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 4 6 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 5 3 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 7 3 $'0 0 0 0 1' $'0 0 0 0 1' $'1 1 1 1 1' $'1 1 1 1 1' $'0 0 0 0 1'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 2 3 $'0 1 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 6 1 $'0 0 1 1' $'1 1 0 0' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 2 4 $'0 0 0 0 0' $'1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 2 3 $'1 0 0 0' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 1 2 $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 1 6 $'0 0 0 0 0' $'1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 4 2 $'0 1 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 4 3 $'1 0 0' $'0 1 0' $'0 0 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 3 2 $'1 1 1 1 1' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 4 3 $'0 1 1 1' $'1 0 1 1' $'1 1 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 2 5 $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 6 3 $'1 1 1 1 1' $'1 1 1 1 1' $'1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 7 4 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 7 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 11 1 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 13 1 $'1 0 0 0' $'0 1 1 0' $'1 1 1 1' $'1 1 1 1' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 5 2 $'0 0 0' $'0 0 1' $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 2 2 $'0 0 1 1' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 4 1 $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 3 5 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 4 2 $'1 0 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 10 2 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 8 2 $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 2 4 $'1 1 1 1 1' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 3 4 $'1 1 1 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 3 2 $'1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 2 6 $'0 1 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 3 3 $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 5 3 $'1 0 0 0' $'0 1 1 0' $'1 1 1 1' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 5 7 $'0 0 0 0 1' $'0 0 0 0 1' $'1 1 1 1 1' $'1 1 1 1 1' $'0 0 0 0 1'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 2 4 $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 2 7 $'0 1 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 0 2 $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 3 7 $'1 0 0 0' $'0 1 1 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 5 5 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 9 2 $'0 0 0 1 0' $'1 1 1 1 1' $'0 0 0 1 0' $'1 1 1 1 1' $'0 0 0 1 0'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 2 3 $'1 0 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 1 7 $'0 0 0 0 0' $'1 1 1 1 1' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 7 3 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 1 1' $'0 0 0 1' $'0 1 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 5 2 $'0 0 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 5 5 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 3 3 $'1 1 1 1' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 1 5 $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 4 4 $'0 1 1 1' $'0 1 1 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 7 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 10 1 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 4 4 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 4 2 $'0 0 1 1 1' $'0 0 1 1 1'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 2 1 $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 1 7 $'1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 1 3 $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 2 5 $'0 1 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 4 4 $'0 1 0 1 1' $'0 1 0 1 1' $'0 1 0 1 1' $'0 1 0 1 1'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 7 6 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 1 1' $'0 0 0 1' $'0 1 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 4 3 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 2 4 $'1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 4 1 $'0 0 0 1' $'0 1 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 6 1 $'0 0 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 8 3 $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 9 1 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 7 3 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 3 2 $'1 1 1 1 1' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 2 5 $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 3 3 $'0 0 0 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 3 7 $'0 0 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 5 5 $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 2 3 $'1 0 0 0 1' $'1 0 0 0 1'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 8 1 $'0 0 1 1' $'0 0 1 1' $'0 0 0 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 7 2 $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 5 3 $'0 0 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 2 6 $'1 1 1 1 1' $'1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 6 2 $'1 1 1 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 8 1 $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 5 5 $'1 0 0 0' $'0 1 1 0' $'1 1 1 1' $'1 1 1 1' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 2 2 $'0 0 1 1' $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 3 4 $'0 1 1 1' $'1 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 3 7 $'0 0 1 0' $'0 0 1 0' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 5 5 $'0 1 0 1 0 1' $'0 1 0 1 0 1' $'0 1 0 1 0 1' $'0 1 0 1 0 1' $'0 1 0 1 0 1'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 3 2 $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 3 3 $'1 0 0 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 3 5 $'0 0 1 1' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 1 6 $'1 1 1 1 1' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 8 3 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 1 1' $'0 0 0 1' $'0 1 1 1' $'0 0 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 4 3 $'0 0 1 1' $'0 0 0 0' $'1 1 1 1' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 4 5 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 2 6 $'1 0 1 1' $'0 0 0 0' $'1 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 6 5 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 1 5 $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 6 3 $'1 1 0 1' $'1 1 0 1' $'1 1 0 1' $'1 1 0 1' $'1 1 0 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 5 6 $'0 0 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 3 5 $'0 1 1 0' $'0 1 1 0' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 2 2 $'0 0 1 1 1'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 7 2 $'1 0 0 0' $'0 1 1 0' $'1 1 1 1' $'1 1 1 1' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 7 3 $'0 1 1 0' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 6 3 $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 6 4 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 0 2 $'0 0 0 0 0 0' $'0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 8 1 $'0 0 0 1' $'0 1 1 1' $'0 0 0 0' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 5 6 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 2 6 $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 10 2 $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 3 6 $'0 0 1 1' $'0 0 1 1' $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 0 2 $'0 0 0 0 0 0' $'0 0 0 0 0 0' $'0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 1 5 $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 9 3 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 1 1' $'0 0 0 1' $'0 1 1 1' $'0 0 1 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 10 3 $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 8 2 $'1 0 0 0' $'0 1 1 0' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 9 3 $'0 1 1 0' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 6 6 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 2 4 $'0 0 0 0 0' $'1 1 1 1 1' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 7 3 $'0 1' $'0 1' $'0 1' $'0 1' $'0 1' $'0 1' $'0 1'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 7 3 $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 7 5 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 4 4 $'0 1 1 1' $'1 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 6 6 $'0 0 0 1' $'1 1 1 1' $'1 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 6 6 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 4 3 $'0 0 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 1 3 $'0 0 0' $'0 0 1' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 9 1 $'0 1 1 1' $'1 0 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 3 3 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 12 1 $'1 1 1 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 2 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 3 7 $'0 1 1 0' $'0 1 1 0' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 7 4 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 5 3 $'0 0 0 1' $'0 1 1 0' $'0 0 0 1' $'0 0 0 1' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 3 4 $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 6 4 $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 2 6 $'0 0 1 1 1' $'0 0 1 1 1'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 7 4 $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 7 3 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 1 1' $'0 0 1 1' $'0 1 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 12 2 $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 4 1 $'0 0 0 1' $'0 1 1 1' $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 4 1 $'0 0 0 1' $'0 1 1 1' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 4 5 $'0 0 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 2 7 $'0 1 1 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 2 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 10 1 $'0 0 1 1' $'0 0 1 1' $'0 0 0 0' $'1 1 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 4 6 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 6 2 $'1 1 1 1 1' $'1 1 1 1 1' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 4 3 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 4 4 $'1 1 1' $'1 1 1' $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 13 1 $'0 0 0 0 1' $'0 0 0 0 1' $'1 1 1 1 1' $'1 1 1 1 1' $'0 0 0 0 1'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 0 2 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 7 3 $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 0' $'0 0 0 1' $'0 0 0 1' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 10 1 $'0 0 1 1' $'0 0 1 1' $'1 1 0 0' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 4 7 $'0 0 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 4 4 $'0 0 0 0 0' $'1 1 1 1 1' $'1 1 1 1 1' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 7 2 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 4 4 $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 7 6 $'0 0 0 1' $'1 1 1 1' $'1 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 7 2 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 1 3 $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 2 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 4 2 $'0 0 1 1' $'0 0 0 0' $'1 1 1 1' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 2 2 $'0 0 0 0 1' $'0 0 0 0 1'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 2 3 $'1 1 1 1 1' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 3 3 $'0 0 1 1' $'0 0 1 1' $'0 0 0 0' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 2 5 $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 2 4 $'1 0 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 3 3 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 7 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 4 3 $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 2 7 $'0 0 0' $'0 0 1' $'1 1 1' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 5 3 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 5 2 $'0 0 1 1' $'0 0 1 1' $'1 1 0 0' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 4 4 $'0 0 0 0 0' $'1 1 1 1 1' $'0 0 0 0 0' $'0 0 0 0 0' $'1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 1 6 $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 4 3 $'0 0 0 1' $'1 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 5 7 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 10 1 $'1 1 1 1' $'0 0 1 1' $'0 0 0 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 2 6 $'1 1 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 12 1 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 1 6 $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 2 3 $'0 0 0' $'0 0 1' $'1 1 1' $'0 0 0' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 8 3 $'1 0 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 4 7 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 3 7 $'0 0 1 1' $'0 0 1 1' $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 1 3 $'0 0 1 1 1'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 2 3 $'0 0 0 1' $'0 1 1 1' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 5 1 $'1 1 1 1 1' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 3 5 $'0 0 0 1' $'0 1 1 1' $'0 0 0 0' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 7 6 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 3 6 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 3 7 $'0 0 1 1' $'1 1 0 0' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 8 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 1 4 $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 8 1 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 8 4 $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 1 2 $'0 0 0 1 0'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 3 6 $'1 1 1 1' $'0 0 1 1' $'0 0 0 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 6 5 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 3 5 $'0 0 1 1' $'0 0 1 1' $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 9 1 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 6 7 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 2 5 $'0 0 1 1 0' $'0 0 1 1 0'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 5 2 $'1 0 0 0' $'0 1 1 0' $'1 1 1 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 2 7 $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 1 6 $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 5 4 $'0 1 1 1' $'0 0 0 0' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 8 6 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 1 1' $'0 0 0 1' $'0 1 1 1' $'0 0 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 6 3 $'0 0 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 4 2 $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 8 2 $'1 0 1 1' $'0 0 1 1' $'1 1 1 1' $'0 0 1 1' $'1 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 3 3 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 6 3 $'1 0 0 0' $'1 1 1 1' $'1 0 0 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 6 4 $'0 1 0 1 0 1 0' $'0 1 0 1 0 1 0' $'0 1 0 1 0 1 0' $'0 1 0 1 0 1 0' $'0 1 0 1 0 1 0' $'0 1 0 1 0 1 0'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 7 5 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 9 3 $'0 1 1' $'0 1 1' $'0 1 1' $'0 1 1' $'0 1 1' $'0 1 1' $'0 1 1' $'0 1 1' $'0 1 1'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 1 3 $'0 0 0 1 1'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 5 2 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 4 4 $'0 0 1 1' $'0 0 1 1' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 2 3 $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 5 7 $'0 0 0 1' $'0 1 1 0' $'0 0 0 1' $'0 0 0 1' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 5 3 $'0 0 0 1' $'0 1 1 1' $'0 0 1 1' $'0 1 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 0 6 $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 3 4 $'1 1 1' $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 4 4 $'0 1 1 1' $'1 0 1 1' $'1 1 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 0 7 $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 10 1 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 12 1 $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1' $'1 0 1'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 3 2 $'0 0 1 1' $'1 1 0 0' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 0 3 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 5 3 $'0 1 1 1' $'1 0 1 1' $'1 1 0 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 2 7 $'0 0 1 1' $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 1 3 $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 2 5 $'0 0 0 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 2 3 $'0 0 0 0 0' $'1 1 1 1 1' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 5 7 $'0 1 1 1' $'1 1 0 0' $'0 1 1 1' $'0 1 1 1' $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 0 3 $'0 0 0 0 0 0' $'0 0 0 0 0 0' $'0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 8 2 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 10 1 $'0 0 1 1' $'1 0 0 1' $'1 0 0 1' $'1 0 0 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 5 7 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 10 2 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 1 6 $'1 1 1'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 7 7 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 3 3 $'0 0 1 1' $'1 1 0 0' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 8 2 $'0 1 1 1' $'1 0 1 1' $'1 1 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 4 2 $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 3 3 $'0 0 0' $'0 0 1' $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 1 3 $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 3 6 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 2 7 $'0 0 1 1 1' $'0 0 1 1 1'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 4 5 $'0 0 0 1' $'0 1 1 1' $'0 0 0 0' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 7 7 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 10 1 $'1 1 1 1 1' $'0 0 0 0 0' $'0 0 0 0 0' $'1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 3 6 $'0 0 0 1' $'0 1 1 1' $'0 0 0 0' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 5 3 $'0 0 0 1' $'0 1 1 0' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 8 3 $'1 1 1 1 1 1' $'1 1 1 1 1 1' $'1 1 1 1 1 1' $'1 1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 11 1 $'1 0 0 0' $'1 1 1 1' $'1 1 1 1' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 18 1 $'1 0 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 4 1 $'0 1 1' $'0 1 1'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 3 6 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 3 5 $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 12 1 $'0 0 0 0 1' $'1 1 1 1 1' $'1 1 1 1 1' $'0 0 0 0 1'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 1 5 $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 4 6 $'0 0 1 1' $'0 0 0 1' $'0 0 1 1' $'0 0 0 0' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 2 2 $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 3 5 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 2 5 $'1 0 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 6 5 $'1 0 0 0' $'0 1 1 0' $'1 1 1 1' $'1 1 1 1' $'0 1 1 0' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 4 6 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 1 2 $'0 0 1 0'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 4 2 $'0 0 1 1' $'1 1 0 0' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 1 1 $'1'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 1 5 $'1'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 0 1 $'0 0 0' $'0 0 0' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 8 1 $'1 0 1 0' $'0 1 0 1' $'1 0 1 0' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 1 10 $'1'
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 9 1 $'1 1 1' $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 3 1 $'0 0 0' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 0 1 $'0'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 4 3 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 4 4 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 2 4 $'1 0 0 0' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 7 1 $'1 0 0 0' $'0 1 1 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 8 2 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 2 2 $'1 0 0 0' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 0 1 $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 3 4 $'0 1 1 1' $'1 0 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 0 4 $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 0 1 $'0 0 0 0 0 0' $'0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 6 2 $'1 0 1 1' $'1 0 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 9 1 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 12 1 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 4 4 $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 0 1 $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 0 1 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 12 1 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 0 1 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 6 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 7 1 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 3 3 $'1 0 1 1' $'1 0 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 9 1 $'1 0 1 1' $'1 0 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 5 1 $'1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 8 2 $'1 0 1 1' $'1 0 1 1' $'1 1 0 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 0 4 $'0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 5 1 $'1 0 0 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 6 1 $'1 0 0 0' $'1 1 1 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 14 1 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 0 2 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 9 2 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 10 1 $'0 0 0 1' $'0 0 1 0' $'0 0 1 0' $'0 0 1 0' $'0 0 0 1' $'0 0 0 1' $'0 0 1 0' $'0 0 1 0' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 2 4 $'0 0 0' $'0 0 1' $'1 1 1' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 8 1 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'0 0 0 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 2 3 $'0 0 1 1' $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 7 2 $'1 0 0' $'0 1 0' $'0 0 1' $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 1 4 $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 6 2 $'1 1 1 1 1 1' $'1 1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 4 4 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 4 4 $'0 1 1 1' $'1 0 1 1' $'1 1 0 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 2 4 $'0 0 0' $'0 0 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 1 2 $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 6 2 $'1 0 1 1' $'1 1 0 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 0 4 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 2 2 $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 0 3 $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 4 3 $'0 0 0' $'0 0 1' $'1 1 1' $'0 0 1' $'0 0 1'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 2 1 $'1 0 0 0 0 0 0' $'1 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 2 1 $'1 0 0 0' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 5 4 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 0 2 $'0 0 0 0' $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 6 2 $'1 0 0' $'0 1 0' $'0 0 1' $'1 1 1' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 4 2 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 1 3 $'0 0 0' $'1 1 1' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 13 1 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 11 3 $'0 0 0 1' $'0 0 1 0' $'0 0 1 0' $'0 0 1 0' $'0 0 0 1' $'0 0 0 1' $'0 0 1 0' $'0 0 1 0' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 4 4 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 4 4 $'0 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 3 4 $'1 0 0 0' $'0 1 1 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 6 2 $'0 1 1 1 1 1 1' $'0 1 1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 5 3 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 5 3 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 1 4 $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 10 2 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 1 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 2 4 $'1 0 0 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 3 1 $'1 0 0' $'1 0 0' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 0 3 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 0 4 $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 9 1 $'1 0 0' $'0 1 0' $'0 0 1' $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 0 4 $'0 0 0 0' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 5 3 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 1 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 8 3 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 7 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 15 1 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 1 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 0 1 $'0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 0 2 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 6 3 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 4 2 $'1 1 1 0' $'1 1 1 0'
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 0 3 $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 4 4 $'0 0 1 0' $'0 0 1 0' $'1 1 1 1' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 8 4 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 2 3 $'1 0 0 0' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 10 2 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 1 0 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 28 1 $'1 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 1 0 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 5 3 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 1 0 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 6 2 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 2 2 $'1 1 0' $'1 1 0'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 8 2 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 2 1 $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 5 4 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'0 0 0 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 1 2 $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 4 1 $'1 0 0 0' $'0 1 1 0' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 8 1 $'0 0 1 0' $'0 0 1 0' $'0 0 1 0' $'0 0 0 1' $'0 0 0 1' $'0 0 1 0' $'0 0 1 0' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 9 2 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 0 5 $'0 0 0 0' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 13 1 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 0 1 $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 6 4 $'0 1 1 1' $'1 0 1 1' $'1 1 0 1' $'1 1 0 1' $'1 0 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 7 3 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 2 3 $'0 0 1' $'0 0 1'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 8 5 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 6 1 $'1 0 0' $'0 1 0' $'0 0 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 5 4 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 1 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 4 2 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 6 4 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 5 3 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 0 4 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 11 1 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 8 3 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 9 1 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'0 0 0 1' $'1 0 0 0' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 18 1 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 1 0 1' $'0 1 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 8 3 $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 8 2 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'0 0 0 1' $'0 0 0 1' $'1 0 0 0' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 0 4 $'0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 0 4 $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 1 2 $'1 1 0'
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 5 3 $'1 0 0' $'0 1 0' $'0 0 1' $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 0 1 $'0 0 0 0' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 0 3 $'0 0 0 0 0 0' $'0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 3 4 $'0 0 0' $'0 0 1' $'1 1 1' $'0 0 1'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 3 3 $'1 0 0 0' $'0 1 1 0' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 7 3 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 3 3 $'1 0 1 1' $'1 1 0 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 1 1 $'1 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 8 4 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 8 2 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 10 1 $'1 0 0 0' $'1 1 1 1' $'1 0 0 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 10 2 $'1 0 1 1' $'1 0 1 1' $'1 1 0 1' $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 1 4 $'1 1 0 0 0'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 4 2 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 0 2 $'0 0 0 0' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 0 5 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 3 4 $'1 0 1 1' $'1 0 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 4 5 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 10 1 $'0 0 1 1' $'0 0 1 1' $'1 1 0 0' $'0 0 1 1' $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 8 4 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 4 2 $'1 0 0 0' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 5 5 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 2 1 $'1 0 0 0 0 0 0 0' $'1 0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 1 5 $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 7 2 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 3 4 $'0 0 0' $'0 0 1' $'1 1 1' $'0 0 0' $'0 0 1'
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 0 2 $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 0 5 $'0 0 0 0' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 4 2 $'1 0 0' $'0 0 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 3 3 $'0 0 1 1' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 5 2 $'0 0 1 1' $'0 0 1 1' $'1 1 0 0' $'0 0 1 1' $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 0 4 $'0 0 0 0 0 0' $'0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 4 3 $'1 1 1 1 1 1' $'1 1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 0 5 $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 8 3 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 4 2 $'0 0 1 1' $'0 0 1 1' $'1 1 0 0' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 5 3 $'1 0 1 1' $'1 0 1 1' $'1 1 0 1' $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 2 5 $'0 0 1' $'0 0 1'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 4 1 $'1 0 0 0' $'1 0 0 0' $'1 0 0 0' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 0 2 $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 5 2 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 2 4 $'0 0 0' $'0 0 1' $'0 0 0' $'0 0 1'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 7 1 $'0 0 1 0' $'0 0 1 0' $'0 0 1 0' $'0 0 0 1' $'0 0 0 1' $'0 0 1 0' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 3 6 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 10 3 $'0 0 1 0' $'0 0 1 0' $'0 0 1 0' $'0 0 0 1' $'0 0 0 1' $'0 0 1 0' $'0 0 1 0' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 5 4 $'0 1 1 1' $'1 0 1 1' $'1 1 0 1' $'1 0 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 2 3 $'0 0 1 0' $'0 0 1 0'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 0 3 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 5 6 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 1 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 12 1 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 0 6 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 4 1 $'1 1 0 0' $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 6 2 $'0 0 1 1' $'0 0 1 1' $'1 1 0 0' $'0 0 1 1' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 7 3 $'0 0 0 1' $'0 1 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 0 4 $'0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 0 5 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 3 4 $'0 1 1 0' $'1 1 1 1' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 2 4 $'1 0 0 0' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 0 4 $'0 0 0 0' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 6 3 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 1 1 $'1 0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 0 2 $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 3 4 $'0 0 0' $'0 0 1' $'1 1 1' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 7 3 $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 1 4 $'0 0 0' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 3 2 $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 0 4 $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 0 3 $'0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 9 1 $'1 1 1 0' $'1 1 1 0' $'1 1 1 0'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 0 3 $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 6 4 $'0 1 0 1 0 0 0 0 0' $'0 1 0 1 0 0 0 0 0' $'0 1 0 1 0 0 0 0 0' $'0 1 0 1 0 0 0 0 0' $'0 1 0 1 0 0 0 0 0' $'0 1 0 1 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 6 2 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 6 2 $'1 1 1 1 1' $'1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 15 1 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 4 2 $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 3 6 $'1 0 0 0' $'0 1 1 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 0 5 $'0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 3 2 $'1 0 0' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 4 6 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 9 3 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 5 2 $'0 0 0 1' $'0 0 0 1' $'0 0 1 1' $'1 1 0 0' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 1 3 $'0 0 0' $'1 1 1'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 5 5 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 1 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 1 3 $'0 0 0' $'1 1 1' $'0 0 0' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 8 2 $'1 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 0 5 $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 0 3 $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 6 3 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'0 0 0 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 9 2 $'0 1 1 1 1 1 1' $'0 1 1 1 1 1 1' $'0 1 1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 0 2 $'0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 4 3 $'1 0 0 0' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 8 1 $'1 1 0' $'1 1 0' $'1 1 0' $'1 1 0'
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 9 1 $'0 0 1 0' $'0 0 1 0' $'0 0 1 0' $'0 0 0 1' $'0 0 0 1' $'0 0 1 0' $'0 0 1 0' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 7 6 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 7 3 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 5 5 $'0 0 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 0 5 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 0 3 $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 0 6 $'0 0 0 0' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 4 2 $'0 0 0 1' $'0 0 0 1' $'0 0 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 4 3 $'1 0 0' $'1 1 1' $'1 1 1' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 0 6 $'0 0 0 0 0 0' $'0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 6 5 $'0 1 0 1 0 0 0 0 0' $'0 1 0 1 0 0 0 0 0' $'0 1 0 1 0 0 0 0 0' $'0 1 0 1 0 0 0 0 0' $'0 1 0 1 0 0 0 0 0' $'0 1 0 1 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 7 3 $'1 0 0 0' $'0 0 0 1' $'1 1 1 1' $'0 0 0 1' $'0 0 0 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 2 3 $'1 1 0 0 0' $'1 1 0 0 0'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 2 6 $'0 0 1 1' $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 4 3 $'1 0 0 0' $'0 0 0 1' $'0 0 0 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 0 4 $'0 0 0 0' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 9 2 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 3 2 $'1 0 0 0' $'0 1 1 0' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 0 6 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 12 2 $'0 1 1 1 1 1 1' $'0 1 1 1 1 1 1' $'0 1 1 1 1 1 1' $'0 1 1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 8 3 $'0 0 0 1' $'0 1 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 1 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 0 6 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 9 4 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 3 6 $'0 1 1 1 1 1 1' $'0 1 1 1 1 1 1' $'0 1 1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 6 3 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 10 1 $'1 1 0' $'1 1 0' $'1 1 0' $'1 1 0' $'1 1 0'
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 0 5 $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 7 2 $'0 0 0 1' $'0 1 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 4 5 $'0 0 1' $'0 0 1' $'0 0 1' $'0 0 1'
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 4 3 $'1 0 1 1' $'1 0 1 1' $'1 1 0 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 4 1 $'1 0 0 0' $'0 0 0 1' $'1 0 0 0' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 0 1 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 7 2 $'0 1 1 1' $'0 0 1 1' $'1 1 0 0' $'0 1 1 1' $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 0 4 $'0 0' $'0 0' $'0 0' $'0 0'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 2 4 $'0 0 0' $'0 0 1' $'0 0 1'
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 18 1 $'0 1 1 1 1 1 1' $'0 1 1 1 1 1 1' $'0 1 1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 2 1 $'0 0 0' $'0 0 1' $'0 0 1'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 0 6 $'0 0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 4 6 $'0 1 1 1 1 1 1' $'0 1 1 1 1 1 1' $'0 1 1 1 1 1 1' $'0 1 1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 6 3 $'1 0 1 1' $'1 0 1 1' $'1 1 0 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 6 2 $'1 0 1 1' $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 4 5 $'1 0 0 0' $'0 0 0 1' $'0 0 0 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 4 1 $'1 0 0 0 0 0 0 0 0 0' $'1 0 0 0 0 0 0 0 0 0' $'1 0 0 0 0 0 0 0 0 0' $'1 0 0 0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 0 5 $'0 0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 3 1 $'1 0 0 0 0 0 0' $'1 0 0 0 0 0 0' $'1 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 25 1 $'1 1 1 1' $'1 0 1 1' $'1 1 0 1' $'1 1 1 1' $'1 1 1 1' $'1 1 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 0 5 $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 16 1 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 11 1 $'0 0 0 1' $'0 0 1 0' $'0 0 1 0' $'0 0 1 0' $'0 0 0 1' $'0 0 0 1' $'0 0 1 0' $'0 0 1 0' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 3 8 $'0 1 1 1 1 1 1' $'0 1 1 1 1 1 1' $'0 1 1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 12 1 $'0 1 1 1 1 1 1' $'0 1 1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 3 2 $'1 1 0' $'1 1 0' $'1 1 0'
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 8 2 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 7 3 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 11 1 $'1 0 0 0' $'1 1 1 1' $'1 0 0 0' $'1 1 1 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 0 5 $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0' $'0 0 0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 1 3 $'0 0 1 0 0'
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 2 8 $'1 0 0 0' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 3 6 $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 5 3 $'0 1 1 1' $'1 0 1 1' $'1 1 0 1' $'1 0 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 10 6 $'0 1 1 1 1 1 1 1' $'0 1 1 1 1 1 1 1' $'0 1 1 1 1 1 1 1' $'0 1 1 1 1 1 1 1' $'0 1 1 1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 6 3 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 1 0 1' $'0 1 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 2 4 $'0 0 1 1' $'0 0 1 1'
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 3 6 $'1 0 1 1' $'1 0 1 1' $'1 1 0 1'
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 0 1 $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 5 5 $'1 0 0 0' $'0 0 0 1' $'0 0 0 1' $'1 0 0 0' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 4 8 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 5 4 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 8 3 $'1 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 7 5 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 2 3 $'0 0 1' $'1 1 1' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 2 4 $'1 1 0 0' $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 2 5 $'0 1 1 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 0 4 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 5 3 $'0 1 1 1' $'1 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 4 3 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 9 5 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 0 6 $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 5 1 $'1 0 0 0' $'0 0 0 1' $'1 0 0 0' $'0 0 0 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 5 4 $'1 1' $'1 1' $'1 1' $'1 1' $'1 1'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 3 2 $'0 0 0 1' $'0 0 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 15 1 $'1 0 1 1' $'1 0 1 1' $'1 1 0 1' $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 3 8 $'1 0 1 1' $'1 1 0 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 0 8 $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 0 4 $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0' $'0 0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 3 2 $'1 0 0 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 4 6 $'0 0 1 1' $'1 1 1 1' $'0 0 1 1' $'0 0 0 0' $'1 1 1 1'
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 3 2 $'1 0 0' $'1 0 0' $'1 0 0'
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 10 2 $'0 0 0 1' $'0 0 1 0' $'0 0 1 0' $'0 0 1 0' $'0 0 0 1' $'0 0 0 1' $'0 0 1 0' $'0 0 1 0' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 6 5 $'0 1 1 1' $'1 0 1 1' $'1 1 0 1' $'1 1 0 1' $'1 0 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 5 3 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 10 4 $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 4 1 $'0 0 0' $'0 0 1' $'1 1 1' $'0 0 0'
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 0 6 $'0 0 0 0' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 6 1 $'1 0' $'1 0' $'1 0' $'1 0' $'1 0' $'1 0'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 4 1 $'0 0 0 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 9 1 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 0 6 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 7 3 $'0 0 0 1' $'0 1 0 1' $'0 0 0 1' $'0 1 0 1' $'0 1 0 1' $'0 1 0 1' $'0 1 0 1'
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 6 8 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 5 3 $'0 1 1 0' $'1 1 1 1' $'0 1 1 0' $'0 1 1 0'
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 7 8 $'0 1 1 1' $'0 0 0 1' $'0 0 0 1' $'0 1 1 1' $'0 1 1 1' $'0 1 1 1' $'0 1 1 1'
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 3 2 $'0 0 1 1' $'0 0 1 1' $'1 1 0 0'
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 3 1 $'1 0 0 0' $'0 0 0 1' $'1 0 0 0'
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 9 2 $'0 0 1 0' $'0 0 1 0' $'0 0 1 0' $'0 0 0 1' $'0 0 0 1' $'0 0 1 0' $'0 0 1 0' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 1 2 $'0 0 1 0 0'
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 3 5 $'0 0 0 1' $'0 1 1 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 0 9 $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 3 6 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 9 2 $'1 1 1 1 1 1' $'1 1 1 1 1 1' $'1 1 1 1 1 1'
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 0 1 $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0' $'0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 21 1 $'0 1 1 1' $'1 0 1 1' $'1 0 1 1' $'1 1 0 1' $'0 1 1 1' $'1 0 1 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 8 4 $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1' $'0 0 0 1'
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 0 9 $'0 0 0 0' $'0 0 0 0'
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 3 6 $'1 0 1 1' $'1 1 0 1' $'1 0 1 1'
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 0 3 $'0 0 0 0 0 0' $'0 0 0 0 0 0' $'0 0 0 0 0 0' $'0 0 0 0 0 0'
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 3 2 $'0 0 0 0 1' $'0 0 0 0 1' $'0 0 0 0 1'
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
hep_chunk_0004
hep_chunk_0005
hep_chunk_0006
hep_chunk_0007
hep_chunk_0008
hep_chunk_0009
hep_chunk_0010
hep_chunk_0011
hep_chunk_0012
hep_chunk_0013
hep_chunk_0014
hep_chunk_0015
hep_chunk_0016
echo OK
