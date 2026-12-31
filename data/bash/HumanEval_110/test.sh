source ./solution.sh

# check CASE EXPECTED LST1_ITEM... -- LST2_ITEM...
check() {
  local c=$1; shift
  local expected=$1; shift
  local result
  result=$(exchange "$@")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'YES' 1 2 3 4 -- 1 2 3 4
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'NO' 1 2 3 4 -- 1 5 3 4
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'YES' 1 2 3 4 -- 2 1 4 3
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'YES' 5 7 3 -- 2 6 4
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'NO' 5 7 3 -- 2 6 3
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'NO' 3 2 6 1 8 9 -- 3 5 5 1 1 1
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'YES' 100 200 -- 200 200
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'YES' 2 4 6 -- 1 3 5
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'YES' 1 3 5 -- 2 4 6
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'YES' 2 2 2 -- 1 3 5
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'YES' 1 3 5 -- 2 2 2
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'NO' 1 3 5 7 -- 2 4 6
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'YES' 2 4 6 -- 1 3 5 7
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'YES' 1 3 5 7 -- 2 4 6 8
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'YES' 2 4 6 8 -- 1 3 5 7
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'NO' 1 3 5 7 -- 5 7 9 11
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'NO' 5 7 9 11 -- 1 3 5 7
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'NO' 1 5 7 -- 5 7 9 11
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'YES' 2 4 6 8 8 -- 1 3 5 7
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'NO' 5 7 11 -- 1 3 5 7
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'NO' 1 3 5 7 7 -- 2 4 6 8
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'NO' 1 3 5 7 -- 1 3 5 7
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'YES' 1 3 5 7 7 -- 2 4 6 8 6
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'NO' 1 3 5 7 -- 5 7 4 11
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'YES' 1 3 2 7 4 7 -- 2 4 6 8
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'YES' 2 4 6 8 -- 1 3 11 7
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'NO' 1 3 5 7 5 -- 1 3 5 7 5
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'NO' 1 3 5 -- 1 3 5
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'YES' 2 4 6 6 8 6 8 -- 1 4 3 5 7 7
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'NO' 1 3 2 5 7 3 -- 1 3 2 5 7 3
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'NO' 5 4 3 5 7 -- 5 4 3 5 7
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'NO' 1 3 5 7 3 -- 1 3 5 7 3
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'YES' 1 3 2 2 7 4 7 -- 2 4 6 8
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'NO' 1 3 2 5 7 3 3 -- 1 3 2 5 7 3 3
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'NO' 1 3 2 5 7 7 -- 1 3 2 5 7 7
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'NO' 1 3 2 5 -- 1 3 2 5
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'NO' 2 4 11 6 6 -- 1 3 5
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'NO' 1 2 5 7 3 3 -- 1 2 5 7 3 3
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'NO' 3 5 7 -- 3 5 7
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'NO' 4 1 3 5 7 3 3 -- 4 1 3 5 7 3 3
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'YES' 6 -- 1 7 7
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'NO' -1 3 5 -- -1 3 5
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'NO' 1 3 5 7 1 5 -- 1 3 5 7 1 5
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'NO' 1 2 5 7 3 -- 1 2 5 7 3
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'NO' 1 3 5 7 7 -- 1 3 5 7 7
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'YES' 1 3 2 7 -- 2 4 6
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'YES' 2 5 4 6 -- 2 5 4 6
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'NO' 1 3 5 7 1 -- 5 7 4 11
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'NO' 2 4 6 3 8 -- 1 3 5 7
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'NO' 1 3 5 5 1 -- 1 3 5 5 1
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'YES' 2 3 6 8 2 -- 1 3 2 7 4 7
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'NO' 5 7 11 -- 1 4 3 5 7 1
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'NO' 1 4 5 7 -- 1 4 5 7
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'NO' 5 1 3 9 5 7 -- 5 1 3 9 5 7
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'NO' 4 3 5 7 7 -- 4 3 5 7 7
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'NO' 3 4 7 3 -- 3 4 7 3
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'NO' 1 6 3 2 5 3 5 -- 1 6 3 2 5 3 5
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'NO' 5 7 4 11 -- 1 4 3 5 7
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'NO' 1 8 2 5 3 3 3 -- 1 8 2 5 3 3 3
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'NO' 4 1 3 5 7 3 1 3 -- 4 1 3 5 7 3 1 3
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'NO' 1 3 7 3 -- 1 3 7 3
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'NO' 1 3 11 -- 2 2
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'YES' 2 6 8 8 -- 2 6 8 8
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'NO' 1 6 3 2 5 3 5 2 -- 1 6 3 2 5 3 5 2
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'YES' 1 3 2 7 -- 2 6 6
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'YES' 2 4 11 6 3 11 6 -- 2 4 11 6 3 11 6
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'NO' 1 3 5 7 4 7 -- 1 3 5 7 4 7
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'YES' 2 2 -- 1 3 5
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'NO' 1 3 3 -- 1 3 3
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'YES' 2 4 6 -- 2 4 6
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'NO' 5 2 3 9 5 7 2 -- 5 2 3 9 5 7 2
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'NO' 7 2 4 6 8 8 -- 1 3 5 7
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'YES' 6 2 2 -- 6 2 2
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'NO' 1 3 2 7 8 4 7 -- 1 3 2 7 8 4 7
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'YES' 2 2 -- 3 5
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'NO' 5 4 4 5 7 -- 5 4 4 5 7
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'NO' 1 4 5 1 7 5 -- 1 4 5 1 7 5
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'NO' 1 3 5 7 0 5 -- 1 3 5 7 0 5
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'NO' -1 1 3 -- -1 1 3
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'NO' 5 0 2 3 9 5 7 2 -- 5 0 2 3 9 5 7 2
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'NO' 1 3 5 7 1 -- 1 3 5 7 1
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'NO' 1 3 2 5 7 3 5 -- 1 3 2 5 7 3 5
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'NO' 1 3 2 8 5 7 3 -- 1 3 2 8 5 7 3
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'YES' 2 4 6 6 -- 2 4 6 6
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'NO' 1 4 11 6 3 11 6 -- 1 4 11 6 3 11 6
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'YES' 2 4 6 -- 1 3 1 4 7
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'NO' 1 3 1 2 2 7 4 7 -- 1 3 1 2 2 7 4 7
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'NO' 1 3 2 1 2 2 7 4 7 -- 1 3 2 1 2 2 7 4 7
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'NO' 1 3 11 0 7 -- 1 3 11 0 7
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'NO' 1 7 7 -- 1 7 7
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'YES' 2 -1 11 8 -- 2 -1 11 8
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'NO' 4 1 3 7 3 8 3 3 -- 4 1 3 7 3 8 3 3
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'NO' 5 1 3 0 9 5 7 -- 5 1 3 0 9 5 7
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'NO' 1 4 5 -- 1 4 5
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'NO' 4 2 3 6 7 3 1 3 -- 4 2 3 6 7 3 1 3
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'NO' 1 3 2 5 5 -- 1 3 2 5 5
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'NO' 4 2 3 6 7 3 1 3 4 -- 4 2 3 6 7 3 1 3 4
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'NO' 3 5 7 0 5 -- 3 5 7 0 5
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'YES' 5 2 4 6 4 -- 5 2 4 6 4
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'YES' 0 1 4 5 -- 0 1 4 5
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'NO' 1 3 5 5 5 -- 1 3 5 5 5
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'NO' 3 5 4 7 -- 3 5 4 7
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'YES' 2 2 2 -- 1 -1 5
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'YES' 4 11 6 3 11 6 -- 4 11 6 3 11 6
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'YES' 2 4 8 -- 1 3 11 7
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'YES' 1 3 5 7 -- 2 4 6 8 8
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'NO' 1 5 7 1 7 -- 1 5 7 1 7
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'YES' 1 1 1 1 -- 2 2 2 2
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'YES' 7 3 5 2 -- 4 6 8 1
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'YES' 1 9 11 13 -- 2 4 6 8
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'YES' 1 1 1 1 1 1 1 -- 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'YES' 2 2 2 2 2 2 2 -- 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'YES' 1 3 5 7 1 3 5 7 -- 2 4 6 8 2 4 6 8
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'YES' 1 2 3 4 -- 5 6 7 8
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'YES' 1 1 1 1 -- 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'YES' 1 1 1 2 -- 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'YES' 1 1 1 2 -- 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'YES' 1 1 1 1 -- 2 2 2 2 9 2 2
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'YES' 1 1 1 3 -- 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'YES' 3 2 2 6 2 -- 3 2 2 6 2
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'YES' 2 2 6 2 -- 2 2 6 2
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'NO' 1 1 0 1 1 -- 1 1 0 1 1
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'NO' 1 1 1 2 6 1 1 -- 1 1 1 2 6 1 1
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'NO' 1 1 0 1 0 -- 1 1 0 1 0
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'NO' 1 5 1 0 1 1 -- 1 5 1 0 1 1
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'YES' 1 0 1 0 1 0 0 -- 1 0 1 0 1 0 0
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'YES' 4 2 2 2 2 2 2 2 -- 4 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'YES' 2 2 2 2 2 2 2 -- 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'NO' 1 1 1 1 1 1 1 1 -- 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'YES' 2 2 0 6 2 -- 2 2 0 6 2
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'YES' 4 2 2 2 2 2 2 2 2 -- 4 2 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'NO' 1 1 0 1 -- 1 1 0 1
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'YES' 2 2 2 2 2 2 2 2 -- 2 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'YES' 5 6 2 8 2 -- 5 6 2 8 2
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'NO' 1 1 1 0 1 -- 1 1 1 0 1
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'NO' 1 1 1 6 1 1 -- 1 1 1 6 1 1
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'NO' 4 7 7 8 1 -- 7 3 5 2
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'YES' 1 1 1 11 1 -- 2 2 2 2 9 2 2
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'YES' 1 9 13 -- 2 4 6 8
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'YES' 5 6 6 2 8 2 -- 5 6 6 2 8 2
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'YES' 2 2 2 2 2 2 -- 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'NO' 1 1 1 9 6 1 1 1 -- 1 1 1 9 6 1 1 1
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'NO' 1 3 5 7 1 3 5 7 7 3 -- 1 3 5 7 1 3 5 7 7 3
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'YES' 1 1 1 1 1 1 -- 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'YES' 1 2 1 1 1 -- 2 2 2 2
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'YES' 3 2 2 2 -- 3 2 2 2
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'NO' 1 1 1 1 9 6 1 1 1 -- 1 1 1 1 9 6 1 1 1
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'NO' 2 3 6 8 -- 1 9 11 13
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'YES' 1 1 0 0 1 0 -- 1 1 0 0 1 0
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'YES' 3 4 2 2 4 -- 3 4 2 2 4
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'YES' 2 4 6 8 2 4 6 8 -- 1 3 5 7 1 3 5 7
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'YES' 3 4 2 2 4 2 4 -- 3 4 2 2 4 2 4
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'NO' 1 1 0 1 1 1 -- 1 1 0 1 1 1
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'NO' 2 4 6 8 1 4 6 8 -- 1 3 5 7 1 3 5 7
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'NO' 6 1 1 0 1 -- 6 1 1 0 1
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'NO' 1 1 0 -- 1 1 0
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'NO' 9 6 1 1 0 1 -- 9 6 1 1 0 1
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'NO' 1 1 1 1 -- 1 1 1 1
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'NO' 1 1 1 9 6 1 1 -- 1 1 1 9 6 1 1
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'YES' 3 4 2 2 4 3 2 4 -- 3 4 2 2 4 3 2 4
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'NO' 9 6 1 1 0 1 2 -- 9 6 1 1 0 1 2
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'YES' 5 2 8 2 -- 5 2 8 2
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'NO' 4 7 7 8 5 1 7 -- 4 7 7 8 5 1 7
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'YES' 1 1 1 2 -- 2 2 5 2 2 2 2
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'NO' 1 1 0 0 1 1 0 -- 1 1 0 0 1 1 0
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'YES' 5 6 6 2 8 2 2 -- 5 6 6 2 8 2 2
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'YES' 2 2 2 2 2 -- 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'NO' 7 3 5 2 2 -- 7 3 5 2 2
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'NO' 1 1 1 1 1 -- 2 2 2 2
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'YES' 2 2 2 2 2 2 2 -- 6 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'NO' 1 1 1 1 1 -- 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'YES' 2 4 6 8 8 -- 2 4 6 8 8
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'NO' 9 6 1 1 1 2 -- 9 6 1 1 1 2
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'NO' 13 1 0 1 0 -- 13 1 0 1 0
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'NO' 6 1 3 5 7 1 9 7 5 7 -- 2 4 6 2 4 6 8
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'YES' 1 1 1 1 -- 2 2 2 2 1 9 2 2
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'NO' 1 1 1 1 9 6 1 1 -- 1 1 1 1 9 6 1 1
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'NO' 1 0 1 1 1 -- 2 2 2
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'NO' 1 1 11 0 0 1 0 -- 1 1 11 0 0 1 0
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'NO' 1 2 3 4 3 -- 5 6 7 8
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'YES' 3 3 2 2 2 2 2 -- 3 3 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'NO' 1 5 1 0 1 1 0 -- 1 5 1 0 1 1 0
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'YES' 2 2 2 2 1 2 -- 2 2 2 2 1 2
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'YES' 3 2 2 2 2 -- 3 2 2 2 2
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'YES' 13 2 2 2 2 -- 13 2 2 2 2
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'YES' 2 2 2 -- 2 2 2
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'NO' 4 7 7 8 13 5 1 7 7 -- 4 7 7 8 13 5 1 7 7
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'YES' 2 4 6 9 3 1 -- 2 4 6 9 3 1
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'YES' 2 2 2 2 -- 2 2 2 2
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'NO' 1 2 1 1 1 1 1 -- 1 2 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'YES' 2 2 2 1 2 -- 2 2 2 1 2
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'NO' 1 1 6 -- 1 1 6
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'NO' 9 6 1 1 0 1 5 -- 9 6 1 1 0 1 5
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'YES' 1 0 1 0 0 -- 1 0 1 0 0
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'YES' 2 4 6 8 8 2 -- 2 4 6 8 8 2
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'YES' 3 2 2 2 2 3 -- 3 2 2 2 2 3
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'NO' 2 1 1 1 1 1 -- 2 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'YES' 2 2 0 2 2 2 1 -- 2 2 0 2 2 2 1
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'NO' 1 2 1 1 1 1 1 1 1 -- 1 2 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'NO' 4 7 7 8 13 5 1 7 7 7 -- 4 7 7 8 13 5 1 7 7 7
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'YES' 13 2 2 5 2 2 -- 13 2 2 5 2 2
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'YES' 6 1 0 1 -- 6 1 0 1
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'YES' 5 5 2 8 2 -- 5 5 2 8 2
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'NO' 1 1 0 1 0 1 -- 1 1 0 1 0 1
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'YES' 6 1 1 0 0 -- 6 1 1 0 0
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'NO' 5 5 7 2 8 2 5 -- 5 5 7 2 8 2 5
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'YES' 2 5 2 2 2 2 -- 2 5 2 2 2 2
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'NO' 9 6 1 1 0 -- 9 6 1 1 0
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'NO' 4 7 8 5 1 7 -- 4 7 8 5 1 7
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'YES' 9 6 1 1 0 2 -- 9 6 1 1 0 2
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'YES' 3 4 2 3 2 4 2 4 4 -- 3 4 2 3 2 4 2 4 4
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'YES' 4 6 4 4 -- 4 6 4 4
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'NO' 4 7 7 8 1 -- 4 7 7 8 1
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'YES' 3 4 2 3 2 4 2 4 4 4 -- 3 4 2 3 2 4 2 4 4 4
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'YES' 3 0 2 6 2 -- 3 0 2 6 2
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'YES' 2 2 2 2 2 2 2 2 -- 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'YES' 4 6 8 8 2 -- 4 6 8 8 2
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'YES' 2 4 6 8 8 2 8 -- 2 4 6 8 8 2 8
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'NO' 13 5 2 2 5 1 2 -- 13 5 2 2 5 1 2
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'YES' 2 4 8 8 -- 2 4 8 8
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'YES' 1 1 1 1 1 1 1 -- 2 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'YES' 1 1 1 1 -- 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'NO' 1 1 0 3 1 0 -- 1 1 0 3 1 0
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'NO' 4 7 7 8 13 5 1 7 7 13 -- 4 7 7 8 13 5 1 7 7 13
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'NO' 4 7 7 7 8 13 5 1 7 7 7 -- 4 7 7 7 8 13 5 1 7 7 7
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'NO' 1 1 2 -- 1 1 2
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'NO' 9 6 1 0 1 -- 9 6 1 0 1
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'NO' 1 1 1 1 1 1 1 1 1 -- 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'YES' 1 9 -- 2 4 6 8
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'NO' 1 4 7 7 8 13 5 1 7 7 7 -- 1 4 7 7 8 13 5 1 7 7 7
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'YES' 2 4 6 2 4 6 8 -- 1 3 5 7 1 3 5 7
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'YES' 2 2 2 0 6 2 2 -- 2 2 2 0 6 2 2
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'NO' 5 5 2 7 2 -- 5 5 2 7 2
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'NO' 2 1 1 -- 2 1 1
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'NO' 1 5 1 0 1 1 1 -- 1 5 1 0 1 1 1
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'NO' 1 4 7 7 8 13 1 7 7 7 -- 1 4 7 7 8 13 1 7 7 7
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'NO' 1 1 5 2 -- 1 1 5 2
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'YES' 1 3 7 1 3 5 7 -- 2 4 6 8 2 4 6 8
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'YES' 1 5 7 1 3 5 7 -- 2 4 6 8 2 4 6 8
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'YES' 6 1 3 5 7 -- 2 4 6 8 8
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'YES' 2 2 2 2 2 2 2 -- 1 1 1 2
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'YES' 1 9 -- 4 6 8
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'YES' 7 2 2 2 2 -- 7 2 2 2 2
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'YES' 2 4 6 5 3 1 -- 2 4 6 5 3 1
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'YES' 2 4 6 2 4 6 8 -- 1 3 7 5 7 1 3 5 6
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'NO' 1 1 7 0 1 -- 1 1 7 0 1
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'NO' 6 1 4 5 7 1 9 7 5 7 -- 6 1 4 5 7 1 9 7 5 7
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'YES' 5 6 8 8 -- 5 6 8 8
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'NO' 1 0 7 0 1 -- 1 0 7 0 1
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'YES' 3 0 2 7 2 -- 3 0 2 7 2
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'NO' 0 7 8 5 1 7 4 -- 0 7 8 5 1 7 4
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'YES' 12 2 1 2 5 2 2 2 -- 12 2 1 2 5 2 2 2
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'NO' 1 2 3 4 3 -- 6 7 8
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'YES' 2 2 2 2 9 2 2 -- 2 2 2 2 9 2 2
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'YES' 2 2 2 2 2 2 2 2 2 -- 2 2 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'NO' 1 1 1 1 1 1 1 1 1 1 -- 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'YES' 3 2 0 2 -- 3 2 0 2
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'YES' 2 0 2 2 2 2 2 2 -- 2 0 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'NO' 13 1 0 1 -- 13 1 0 1
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'NO' 1 1 11 0 0 0 1 0 1 -- 1 1 11 0 0 0 1 0 1
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'YES' 2 6 2 -- 2 6 2
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'YES' 2 2 0 6 2 0 -- 2 2 0 6 2 0
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'YES' 2 0 2 1 2 2 2 2 2 2 -- 2 0 2 1 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'YES' 3 2 2 6 2 2 -- 3 2 2 6 2 2
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'NO' 1 1 0 0 1 1 1 -- 1 1 0 0 1 1 1
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'NO' 1 0 7 0 5 1 -- 1 0 7 0 5 1
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'YES' 1 9 13 -- 2 4 6 6 8
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'NO' 1 4 7 7 13 5 1 7 7 7 -- 1 4 7 7 13 5 1 7 7 7
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'NO' 4 7 7 8 13 5 7 7 13 -- 4 7 7 8 13 5 7 7 13
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'NO' 1 2 1 1 1 -- 2 2 2
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'NO' 1 1 1 1 9 6 1 1 1 1 1 -- 1 1 1 1 9 6 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'YES' 2 2 1 2 2 2 2 2 -- 2 2 1 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'NO' 6 1 3 5 7 -- 6 1 3 5 7
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'YES' 2 2 2 2 2 2 5 2 -- 1 1 1 2
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'NO' 1 3 7 5 4 7 1 3 5 6 -- 1 3 7 5 4 7 1 3 5 6
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'YES' 2 4 6 6 9 3 1 6 -- 2 4 6 6 9 3 1 6
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'YES' 5 6 6 2 8 2 1 -- 5 6 6 2 8 2 1
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'NO' 9 6 1 1 0 1 2 1 -- 9 6 1 1 0 1 2 1
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'NO' 2 1 1 1 1 1 -- 2 2 2 2
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'NO' 1 8 4 7 7 13 5 1 7 7 7 7 -- 1 8 4 7 7 13 5 1 7 7 7 7
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'NO' 1 2 1 1 1 -- 1 2 1 1 1
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'YES' 2 2 3 2 2 2 -- 2 2 3 2 2 2
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'YES' 4 8 8 2 -- 4 8 8 2
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'YES' 1 8 -- 4 6 8
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'YES' 5 6 6 3 8 2 -- 5 6 6 3 8 2
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'NO' 7 3 1 5 2 2 5 -- 7 3 1 5 2 2 5
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'NO' 6 1 1 1 0 1 -- 6 1 1 1 0 1
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'NO' 9 0 6 13 1 1 -- 9 0 6 13 1 1
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'YES' 6 0 1 1 -- 6 0 1 1
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'NO' 1 1 0 0 1 13 1 1 -- 1 1 0 0 1 13 1 1
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'NO' 8 1 2 1 1 1 1 1 2 -- 8 1 2 1 1 1 1 1 2
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'NO' 1 4 7 7 11 8 13 1 7 2 7 7 -- 1 4 7 7 11 8 13 1 7 2 7 7
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'NO' 9 6 1 5 5 0 -- 9 6 1 5 5 0
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'YES' 5 4 6 4 -- 5 4 6 4
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'NO' 1 2 6 1 1 1 1 1 1 -- 1 2 6 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'NO' 4 7 7 8 5 1 7 7 7 -- 4 7 7 8 5 1 7 7 7
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'YES' 2 4 13 8 8 -- 2 4 13 8 8
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'NO' 13 5 2 2 8 5 1 1 -- 13 5 2 2 8 5 1 1
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'YES' 3 6 2 3 2 4 2 4 4 -- 3 6 2 3 2 4 2 4 4
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'NO' 1 1 -- 1 1
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'NO' 13 5 2 5 2 8 5 1 1 -- 13 5 2 5 2 8 5 1 1
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'YES' 1 0 1 0 1 0 0 0 -- 1 0 1 0 1 0 0 0
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'YES' 2 13 1 0 1 0 -- 2 13 1 0 1 0
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'YES' 2 2 2 2 -- 2 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'NO' 9 6 1 -1 1 0 1 2 -- 9 6 1 -1 1 0 1 2
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'YES' 2 2 6 2 2 2 -- 2 2 6 2 2 2
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'NO' 1 0 1 1 12 -- 1 0 1 1 12
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'YES' 2 4 6 8 8 -- 1 3 7 3
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'YES' 2 2 2 2 2 2 2 2 -- 1 1 1 1 2 1 1 1
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'YES' 3 4 2 2 5 2 4 -- 3 4 2 2 5 2 4
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'YES' 3 5 2 2 4 -- 3 5 2 2 4
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'YES' 12 12 8 -- 12 12 8
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'YES' 2 1 0 1 0 -- 2 1 0 1 0
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'NO' 1 5 0 1 1 -- 1 5 0 1 1
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'NO' 1 5 7 1 3 5 7 7 -- 1 5 7 1 3 5 7 7
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'NO' 9 1 1 1 2 -- 9 1 1 1 2
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'NO' 1 2 1 1 1 1 -- 1 2 1 1 1 1
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'YES' 12 1 1 0 1 6 -- 12 1 1 0 1 6
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'YES' 1 1 11 0 0 0 1 0 1 0 -- 1 1 11 0 0 0 1 0 1 0
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'NO' 5 5 2 9 2 5 -- 5 5 2 9 2 5
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'NO' 1 2 1 6 1 1 1 1 1 1 1 -- 1 2 1 6 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'YES' 1 3 7 1 3 5 7 -- 12 4 6 8 2 4 6 8
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'YES' 2 4 6 2 4 6 8 -- 1 3 7 5 7 3 5 6
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'YES' 5 5 7 2 8 6 2 5 -- 5 5 7 2 8 6 2 5
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'YES' 2 4 6 9 3 1 2 -- 2 4 6 9 3 1 2
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'YES' 2 4 8 2 -- 2 4 8 2
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'NO' 9 6 0 5 1 1 0 1 -- 9 6 0 5 1 1 0 1
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'YES' 3 3 2 2 2 2 -- 3 3 2 2 2 2
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'YES' 6 0 1 1 6 -- 6 0 1 1 6
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'NO' -1 7 8 5 1 7 5 4 -- -1 7 8 5 1 7 5 4
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'NO' 9 6 1 -1 0 1 2 -- 9 6 1 -1 0 1 2
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'YES' 3 4 2 2 4 2 -- 3 4 2 2 4 2
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'NO' 1 1 1 1 9 6 7 1 1 1 1 1 -- 1 1 1 1 9 6 7 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'YES' 2 4 1 1 1 1 -- 2 2 2 2
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'YES' 2 4 6 2 4 6 8 -- 3 7 5 7 3 5 6
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'NO' 9 6 1 1 1 2 2 -- 9 6 1 1 1 2 2
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'YES' 2 1 1 1 1 1 -- 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'YES' 5 4 6 6 4 5 -- 5 4 6 6 4 5
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'NO' 7 7 3 8 1 7 7 7 -- 7 7 3 8 1 7 7 7
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'YES' 5 6 13 8 8 -- 5 6 13 8 8
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'YES' 5 6 9 13 8 8 -- 5 6 9 13 8 8
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'YES' 5 6 6 2 8 2 8 -- 5 6 6 2 8 2 8
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'NO' 2 13 1 1 0 -- 2 13 1 1 0
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'NO' 3 2 1 1 1 1 1 1 2 -- 3 2 1 1 1 1 1 1 2
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'YES' 6 1 1 0 2 0 -- 6 1 1 0 2 0
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'NO' 1 2 1 6 1 1 1 1 1 1 1 1 -- 1 2 1 6 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'NO' 1 2 6 1 1 1 1 1 -- 1 2 6 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'YES' 2 2 2 2 2 2 5 2 -- 2 2 2 2 2 2 5 2
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'NO' 1 5 1 0 1 1 0 1 -- 1 5 1 0 1 1 0 1
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'NO' 2 1 1 5 2 -- 2 1 1 5 2
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'YES' 1 8 -- 4 6 8 4
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'NO' 1 1 1 9 1 1 1 1 1 -- 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'YES' 6 6 8 8 -- 6 6 8 8
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'YES' 13 2 2 5 5 2 2 -- 13 2 2 5 5 2 2
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'NO' 1 1 2 1 1 1 1 1 -- 1 1 2 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'YES' 1 0 1 0 1 0 0 0 0 -- 1 0 1 0 1 0 0 0 0
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'YES' 2 2 2 2 2 2 5 2 2 -- 1 1 1 2
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'YES' 1 0 0 1 -- 1 0 0 1
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'NO' 13 1 1 -- 13 1 1
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'YES' 2 2 2 2 -- 2 1 1 1 2 1 1
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'YES' 1 6 -- 1 6
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'NO' 1 2 7 5 4 7 1 3 5 6 -- 1 2 7 5 4 7 1 3 5 6
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'NO' 4 9 11 10 13 -- 4 9 11 10 13
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'NO' 9 6 0 0 5 1 1 0 1 -- 9 6 0 0 5 1 1 0 1
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'NO' 1 1 1 9 6 1 1 1 1 1 -- 1 1 1 9 6 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'YES' 1 0 1 0 -- 1 0 1 0
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'YES' 6 -- 6
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'YES' 13 2 2 5 2 2 2 -- 13 2 2 5 2 2 2
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'NO' 5 5 2 7 2 7 -- 5 5 2 7 2 7
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'NO' 5 5 7 2 8 11 6 2 5 -- 5 5 7 2 8 11 6 2 5
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'YES' 2 8 2 -- 2 8 2
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'YES' 1 1 2 -- 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'NO' 1 1 -1 1 6 1 1 -- 1 1 -1 1 6 1 1
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'YES' 3 -1 2 6 2 3 -- 3 -1 2 6 2 3
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'NO' 4 7 7 7 8 13 5 1 8 7 -- 4 7 7 7 8 13 5 1 8 7
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'NO' 1 3 5 7 1 3 5 7 5 -- 2 4 6 2 4 6 8
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'YES' 1 1 1 1 1 -- 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'NO' 1 1 0 1 0 1 0 1 -- 1 1 0 1 0 1 0 1
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'YES' 5 2 8 2 2 -- 5 2 8 2 2
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'NO' 13 2 13 -- 13 2 13
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'NO' 1 1 1 1 2 9 6 1 1 -- 1 1 1 1 2 9 6 1 1
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'YES' 1 3 5 7 1 3 5 7 -- 2 4 6 12 2 4 6 8
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'YES' 6 1 1 0 -- 6 1 1 0
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'YES' 2 2 5 2 2 -- 2 2 5 2 2
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'YES' 6 1 0 2 0 -- 6 1 0 2 0
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'NO' 5 5 7 2 2 5 5 -- 5 5 7 2 2 5 5
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'YES' 4 6 8 8 2 8 -- 4 6 8 8 2 8
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'YES' 2 2 0 2 2 2 2 -- 2 2 0 2 2 2 2
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'NO' 1 1 1 2 6 1 1 6 -- 1 1 1 2 6 1 1 6
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'YES' 9 6 6 1 1 2 -- 9 6 6 1 1 2
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'NO' 1 2 3 4 3 1 -- 5 6 7 8
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'YES' 2 2 2 2 2 2 7 2 2 -- 2 2 2 2 2 2 7 2 2
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'YES' 0 1 6 0 1 0 0 0 -- 0 1 6 0 1 0 0 0
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'YES' 2 5 6 2 4 6 8 -- 2 5 6 2 4 6 8
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'NO' 13 13 5 2 2 8 5 1 1 -- 13 13 5 2 2 8 5 1 1
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'NO' 1 3 7 1 3 5 7 1 -- 1 3 7 1 3 5 7 1
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'YES' 6 1 2 0 3 -- 6 1 2 0 3
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'NO' 1 2 7 5 4 7 1 3 5 5 -- 1 2 7 5 4 7 1 3 5 5
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'YES' -1 4 13 8 8 -- -1 4 13 8 8
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'YES' 3 4 2 1 2 5 2 4 -- 3 4 2 1 2 5 2 4
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'YES' 9 6 1 0 -- 9 6 1 0
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'YES' 2 4 1 1 1 1 -- 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'YES' 2 4 6 2 4 6 8 6 -- 2 4 6 2 4 6 8 6
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'YES' 9 6 1 -1 0 1 2 6 -- 9 6 1 -1 0 1 2 6
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'YES' 2 2 2 2 2 5 2 -- 2 2 2 2 2 5 2
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'NO' 13 1 1 13 -- 13 1 1 13
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'YES' 3 3 10 2 2 6 2 2 6 -- 3 3 10 2 2 6 2 2 6
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'YES' 2 2 0 2 -- 2 2 0 2
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'NO' 1 9 -- 1 9
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'YES' 13 2 2 2 2 2 -- 13 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'YES' 1 2 -- 1 2
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'NO' 6 1 1 1 0 1 1 -- 6 1 1 1 0 1 1
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'NO' 3 2 1 1 1 1 0 1 2 -- 3 2 1 1 1 1 0 1 2
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'NO' 2 -1 1 1 1 1 -- 2 -1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'NO' 1 2 1 1 1 1 1 1 1 1 -- 1 2 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'YES' 2 4 6 8 2 4 6 8 8 -- 2 4 6 8 2 4 6 8 8
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'YES' 2 2 3 2 2 2 2 -- 2 2 3 2 2 2 2
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'NO' 4 7 7 5 10 7 7 7 -- 4 7 7 5 10 7 7 7
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'YES' 2 2 2 2 2 2 6 -- 2 2 2 2 2 2 6
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'YES' 2 1 0 0 1 1 1 2 -- 2 1 0 0 1 1 1 2
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'NO' 1 1 0 0 1 1 -1 1 -- 1 1 0 0 1 1 -1 1
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'NO' 1 5 1 5 8 7 2 2 5 5 -- 1 5 1 5 8 7 2 2 5 5
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'NO' 4 7 7 7 8 1 7 7 7 -- 4 7 7 7 8 1 7 7 7
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'YES' 2 4 8 6 8 8 2 -- 2 4 8 6 8 8 2
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'NO' 1 4 7 6 7 13 5 1 7 7 7 -- 1 4 7 6 7 13 5 1 7 7 7
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'NO' 9 2 2 2 2 2 2 2 2 -- 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'YES' 6 0 1 1 0 0 -- 6 0 1 1 0 0
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'YES' 7 2 2 2 2 2 -- 7 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'YES' 2 4 6 9 9 3 1 2 -- 2 4 6 9 9 3 1 2
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'NO' 1 1 -1 1 1 9 6 1 1 -- 1 1 -1 1 1 9 6 1 1
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'NO' 1 1 1 2 6 1 1 2 -- 1 1 1 2 6 1 1 2
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'NO' 4 7 7 8 13 4 5 1 7 7 -- 4 7 7 8 13 4 5 1 7 7
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'YES' 10 1 11 0 0 -1 1 0 -- 10 1 11 0 0 -1 1 0
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'NO' 13 5 1 0 1 1 -- 13 5 1 0 1 1
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'YES' 6 1 1 1 0 0 -- 6 1 1 1 0 0
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'YES' 1 9 9 13 -- 2 4 6 8
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'YES' 4 2 1 7 2 2 -- 4 2 1 7 2 2
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'YES' 2 4 6 8 2 4 6 8 8 6 -- 2 4 6 8 2 4 6 8 8 6
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'YES' 1 1 1 6 1 -- 2 2 2 9 2 2
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'NO' 1 3 7 4 6 1 3 5 6 -- 1 3 7 4 6 1 3 5 6
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'YES' 2 2 2 2 2 3 2 2 2 -- 1 1 1 2
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'YES' 3 2 2 6 2 2 2 -- 3 2 2 6 2 2 2
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'NO' 13 13 -- 13 13
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'YES' 3 4 2 2 4 3 -- 3 4 2 2 4 3
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'NO' 4 7 7 8 13 5 1 7 7 13 8 -- 4 7 7 8 13 5 1 7 7 13 8
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'NO' 9 5 1 1 1 2 -- 9 5 1 1 1 2
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'NO' 2 1 1 1 0 1 0 -- 2 1 1 1 0 1 0
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'YES' 7 3 2 2 2 9 2 2 -- 7 3 2 2 2 9 2 2
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'YES' 2 4 6 8 2 4 6 8 8 6 6 4 -- 2 4 6 8 2 4 6 8 8 6 6 4
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'YES' 8 12 -1 1 -1 2 5 2 2 8 -- 8 12 -1 1 -1 2 5 2 2 8
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'NO' 5 5 7 2 6 2 5 -- 5 5 7 2 6 2 5
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'YES' 1 3 5 12 7 -- 2 4 6 8
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'NO' 13 1 1 1 -- 13 1 1 1
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'YES' 13 2 14 13 -- 13 2 14 13
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'YES' 1 3 5 7 1 3 5 7 -- 2 4 6 8 2 4 6 8 4
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'NO' 9 6 1 1 2 0 1 -- 9 6 1 1 2 0 1
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'YES' 13 2 2 2 2 2 2 -- 13 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'YES' 0 1 1 6 -- 0 1 1 6
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'NO' 1 1 6 1 6 1 1 -- 1 1 6 1 6 1 1
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'NO' 9 5 1 1 1 2 1 -- 9 5 1 1 1 2 1
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'YES' 4 11 2 2 2 2 2 2 -- 4 11 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'YES' 1 2 1 2 -- 2 2 5 2 2 2 2
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'NO' 2 4 6 8 2 3 6 8 -- 1 3 5 7 1 3 5 7
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'YES' 1 12 1 1 2 -- 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'YES' 1 2 1 2 -- 1 2 1 2
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'NO' 9 1 1 0 -- 9 1 1 0
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'NO' 4 7 7 8 5 1 7 9 7 4 -- 4 7 7 8 5 1 7 9 7 4
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'NO' 9 6 1 -- 9 6 1
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'YES' 6 6 8 8 8 -- 6 6 8 8 8
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'YES' 2 4 6 8 2 4 8 8 -- 2 4 6 8 2 4 8 8
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'YES' 7 2 2 7 -- 7 2 2 7
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'NO' 1 3 -- 1 3
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'YES' 5 5 8 2 -- 5 5 8 2
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'YES' 2 1 2 1 1 0 1 0 -- 2 1 2 1 1 0 1 0
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'YES' 2 2 0 2 2 -- 2 2 0 2 2
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'YES' 4 1 2 2 2 2 2 2 2 2 2 -- 4 1 2 2 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'NO' 2 5 2 2 2 2 2 2 -- 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'YES' 2 2 2 2 2 2 2 2 -- 0 1 1 2 2
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'NO' 1 5 1 0 1 -- 1 5 1 0 1
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'YES' 2 13 1 0 -- 2 13 1 0
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'YES' 5 6 7 8 8 -- 5 6 7 8 8
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'YES' 5 5 7 2 6 2 5 6 -- 5 5 7 2 6 2 5 6
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'YES' 3 4 2 2 4 3 2 4 2 -- 3 4 2 2 4 3 2 4 2
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'YES' 0 1 6 0 1 0 0 0 1 -- 0 1 6 0 1 0 0 0 1
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'YES' 12 4 6 8 2 4 6 8 4 -- 12 4 6 8 2 4 6 8 4
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'NO' 2 6 9 3 1 5 2 -- 2 6 9 3 1 5 2
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'NO' 8 6 1 4 5 7 1 9 6 7 5 7 -- 8 6 1 4 5 7 1 9 6 7 5 7
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'NO' 1 2 3 4 3 -- 5 5 7 8 8
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'YES' 5 5 7 2 8 2 5 2 -- 5 5 7 2 8 2 5 2
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'YES' 2 4 6 6 3 9 3 1 6 4 -- 2 4 6 6 3 9 3 1 6 4
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'YES' 2 2 4 -- 2 2 4
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'NO' 4 7 7 8 5 1 7 7 -- 4 7 7 8 5 1 7 7
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'NO' 6 1 3 1 2 0 1 1 -- 6 1 3 1 2 0 1 1
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'YES' 6 6 2 8 2 2 -- 6 6 2 8 2 2
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'YES' 2 4 6 2 4 9 6 8 8 -- 1 3 7 5 7 1 3 5 6
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'NO' 13 5 2 5 2 8 5 1 1 5 -- 13 5 2 5 2 8 5 1 1 5
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'YES' 2 2 3 2 2 2 2 3 -- 2 2 3 2 2 2 2 3
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'NO' 1 1 0 9 1 -- 1 1 0 9 1
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'NO' 14 5 2 5 2 8 5 1 1 7 5 -- 14 5 2 5 2 8 5 1 1 7 5
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'YES' 12 2 2 1 2 5 2 2 -- 12 2 2 1 2 5 2 2
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'YES' 5 6 6 3 8 2 5 -- 5 6 6 3 8 2 5
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'YES' 2 13 8 8 -- 2 13 8 8
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'YES' 2 3 4 -- 5 6 7 8
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'NO' 1 1 1 1 1 1 1 -- 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'NO' 5 7 1 3 5 7 7 -- 5 7 1 3 5 7 7
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'YES' 2 2 2 2 2 2 2 -- 1 1 1 2 2 1
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'NO' 1 2 3 5 3 2 -- 5 5 7 8 8
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'YES' 2 2 1 2 2 2 2 -- 2 2 1 2 2 2 2
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'NO' 1 1 1 7 1 6 1 1 1 -- 1 1 1 7 1 6 1 1 1
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'YES' 1 4 7 1 3 5 7 7 -- 2 4 6 8 2 4 6 8
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'NO' 9 6 1 1 0 2 9 -- 9 6 1 1 0 2 9
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'YES' 13 2 5 2 2 -- 13 2 5 2 2
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'NO' 13 5 2 5 2 8 5 1 1 0 5 -- 13 5 2 5 2 8 5 1 1 0 5
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'YES' 5 6 6 2 11 8 2 8 2 -- 5 6 6 2 11 8 2 8 2
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'YES' 1 1 2 1 -- 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'NO' 4 8 5 1 7 -- 4 8 5 1 7
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'YES' 2 2 1 2 2 1 2 4 2 2 -- 2 2 1 2 2 1 2 4 2 2
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'YES' 2 4 6 8 2 4 6 8 -- 1 3 5 7 1 3 5 7 7
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'NO' 0 2 6 1 1 1 1 1 -- 0 2 6 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'YES' 5 1 5 2 8 2 -- 5 1 5 2 8 2
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'YES' 14 2 0 2 2 2 1 -- 14 2 0 2 2 2 1
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'NO' 1 9 2 1 1 1 1 -- 1 9 2 1 1 1 1
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'NO' 1 1 9 4 7 7 13 5 1 7 7 7 1 -- 1 1 9 4 7 7 13 5 1 7 7 7 1
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'YES' 3 6 3 2 3 2 4 5 4 -- 3 6 3 2 3 2 4 5 4
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'NO' 7 7 8 13 1 12 13 8 -- 7 7 8 13 1 12 13 8
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'NO' 2 2 2 2 2 1 -- 1 1
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'NO' 1 1 7 13 5 1 7 7 7 1 -- 1 1 7 13 5 1 7 7 7 1
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'YES' 0 1 1 2 2 -- 0 1 1 2 2
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'YES' 9 2 4 8 2 -- 9 2 4 8 2
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'NO' 4 8 5 7 5 -- 4 8 5 7 5
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'NO' 13 1 1 13 1 -- 13 1 1 13 1
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'YES' 1 8 2 -- 1 8 2
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'YES' 2 4 6 2 4 6 8 -- 1 3 5 7 1 3 5 7 7
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'NO' 6 1 3 5 7 1 9 7 5 7 -- 2 10 6 2 4 6 -1 8
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'YES' 3 -1 2 2 6 2 7 -- 3 -1 2 2 6 2 7
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'YES' 3 2 6 2 -- 3 2 6 2
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'YES' 2 2 6 2 6 -- 2 2 6 2 6
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'NO' 1 4 7 7 8 13 12 1 7 7 -- 1 4 7 7 8 13 12 1 7 7
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'NO' 1 3 5 6 0 7 1 3 5 7 5 1 -- 1 3 5 6 0 7 1 3 5 7 5 1
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'NO' 1 2 3 4 3 1 -- 1 2 3 4 3 1
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'YES' 2 4 6 2 4 6 -- 1 3 5 7 1 3 5 7 7
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'YES' 3 4 2 2 4 3 2 5 -- 3 4 2 2 4 3 2 5
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'YES' 2 4 6 8 2 4 6 8 -- 2 4 6 8 2 4 6 8
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'YES' 2 8 6 8 -- 2 8 6 8
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'NO' 1 2 3 5 2 -- 5 5 7 8 8
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'YES' 1 12 1 1 2 -- 2 2 2 2 1 2
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'YES' 2 0 2 2 2 1 -- 2 0 2 2 2 1
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'NO' 1 1 1 6 1 -- 1 1 1 6 1
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'NO' 1 2 1 1 1 1 2 1 1 1 -- 1 2 1 1 1 1 2 1 1 1
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'NO' 1 1 1 1 2 9 6 1 1 1 -- 1 1 1 1 2 9 6 1 1 1
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'YES' 0 1 0 -- 0 1 0
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'YES' 3 2 0 5 0 -- 3 2 0 5 0
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'NO' 1 2 3 4 3 2 -- 6 7 8
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'NO' 9 6 1 -1 1 0 1 2 2 -- 9 6 1 -1 1 0 1 2 2
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'NO' 1 3 4 2 1 3 5 7 -- 1 3 4 2 1 3 5 7
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'NO' 13 9 7 11 13 -- 13 9 7 11 13
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'NO' 1 2 1 6 1 1 1 0 13 1 1 -- 1 2 1 6 1 1 1 0 13 1 1
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'YES' 2 2 2 2 2 6 -- 2 2 2 2 2 6
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'YES' 1 -- 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'YES' 4 2 2 3 2 2 2 2 2 2 -- 4 2 2 3 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'NO' 5 6 7 8 7 -- 5 6 7 8 7
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'YES' 1 12 1 1 2 -- 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'YES' 2 4 6 8 2 4 6 8 8 8 -- 2 4 6 8 2 4 6 8 8 8
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'NO' 9 11 8 -- 9 11 8
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'NO' -1 13 1 0 1 0 -- -1 13 1 0 1 0
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'NO' 4 7 7 8 13 4 5 1 7 7 8 -- 4 7 7 8 13 4 5 1 7 7 8
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'YES' 13 2 3 5 2 2 -- 13 2 3 5 2 2
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'NO' 2 1 6 8 2 3 6 8 -- 1 3 5 7 1 3 5 7
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'YES' 6 6 3 8 2 5 5 -- 6 6 3 8 2 5 5
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'NO' 1 0 1 -- 1 0 1
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'YES' 5 6 2 8 -- 5 6 2 8
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'YES' 9 6 1 1 0 2 8 -- 9 6 1 1 0 2 8
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'YES' 9 14 6 10 1 0 -- 9 14 6 10 1 0
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'YES' 2 4 -- 2 4
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'YES' 3 3 2 2 2 3 -- 3 3 2 2 2 3
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'NO' 1 3 7 5 7 1 4 5 6 -- 1 3 7 5 7 1 4 5 6
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'NO' 1 1 1 1 1 1 1 1 0 -- 1 1 1 1 1 1 1 1 0
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'NO' 9 6 5 1 1 0 5 -- 9 6 5 1 1 0 5
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'YES' 2 6 3 1 5 2 2 -- 2 6 3 1 5 2 2
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'NO' 4 7 8 5 6 1 7 1 -- 4 7 8 5 6 1 7 1
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'NO' 1 1 11 0 0 1 0 1 -- 1 1 11 0 0 1 0 1
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'YES' 3 0 2 7 -- 3 0 2 7
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'NO' 1 1 1 1 1 1 -- 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'YES' 12 2 4 8 8 -- 12 2 4 8 8
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'YES' 1 9 13 13 -- 2 4 6 6 8
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'NO' 1 2 1 1 1 1 1 1 -- 1 2 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'NO' 1 0 0 1 13 1 -- 1 0 0 1 13 1
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'YES' 2 0 2 2 1 -- 2 0 2 2 1
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'YES' 2 2 2 2 2 2 2 -- 11 1 1 1 1
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'YES' 2 2 3 1 2 11 2 2 2 -- 2 2 3 1 2 11 2 2 2
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'NO' 13 1 0 13 -- 13 1 0 13
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'YES' 1 1 11 0 0 1 0 0 0 -- 1 1 11 0 0 1 0 0 0
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'YES' 6 6 2 8 2 2 6 -- 6 6 2 8 2 2 6
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'NO' 1 1 11 5 0 1 0 0 0 -- 1 1 11 5 0 1 0 0 0
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'NO' 1 0 0 1 1 -- 1 0 0 1 1
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'YES' 3 2 2 4 -- 3 2 2 4
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'NO' 1 -- 1
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'YES' 1 1 2 -- 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'YES' 5 8 3 6 6 2 11 8 2 8 -- 5 8 3 6 6 2 11 8 2 8
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'YES' 5 6 2 8 10 -- 5 6 2 8 10
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'YES' 1 0 12 1 -- 1 0 12 1
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'YES' 0 1 6 0 1 0 0 -- 0 1 6 0 1 0 0
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'NO' 4 7 7 8 5 1 7 9 4 -- 4 7 7 8 5 1 7 9 4
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'NO' 8 6 1 4 5 7 1 9 6 7 7 -- 8 6 1 4 5 7 1 9 6 7 7
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'NO' 1 4 6 8 8 -- 1 3 7 3
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'YES' 2 4 6 5 0 1 -- 2 4 6 5 0 1
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'YES' 9 1 5 2 2 2 -- 9 1 5 2 2 2
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'NO' 4 7 8 5 1 7 7 -- 4 7 8 5 1 7 7
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'YES' 10 2 5 2 2 -- 10 2 5 2 2
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'YES' 2 2 2 2 2 3 2 2 2 2 -- 2 2 2 2 2 3 2 2 2 2
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'YES' 0 0 2 6 1 1 1 1 -- 0 0 2 6 1 1 1 1
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'YES' 2 2 13 8 -- 2 2 13 8
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'YES' 5 8 3 6 6 2 11 3 2 8 -- 5 8 3 6 6 2 11 3 2 8
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'YES' 3 4 2 7 2 4 3 2 4 -- 3 4 2 7 2 4 3 2 4
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'NO' 1 3 5 12 7 12 12 -- 1 3 5 12 7 12 12
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'NO' 3 -- 5
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'YES' 6 -- 8
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'NO' 1 3 5 -- 2 4
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'YES' 1 3 -- 2 4 6
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'NO' 1 3 5 -- 7 9 11
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'YES' 2 4 6 -- 8 10 12
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'YES' 1 3 5 7 9 -- 2 4 6 8 10
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'YES' 1 1 1 -- 2 2 1 2
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'YES' 3 2 2 2 2 2 2 2 2 -- 3 2 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'YES' 1 1 2 1 1 1 1 -- 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'NO' 9 11 13 -- 9 11 13
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'YES' 2 2 2 2 2 2 -- 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'NO' 3 11 13 -- 3 11 13
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'NO' 12 9 11 13 -- 12 9 11 13
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'YES' 3 2 2 2 2 2 2 2 6 2 2 -- 3 2 2 2 2 2 2 2 6 2 2
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'YES' 2 2 -- 2 2
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'YES' 1 3 5 4 7 -- 2 4 6 9 8
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'NO' 3 11 13 5 11 11 -- 3 11 13 5 11 11
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'YES' 2 2 2 2 2 2 2 -- 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'YES' 2 2 2 2 2 2 2 -- 1 1 1 11 1 1 1
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'NO' 9 11 2 13 -- 9 11 2 13
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'NO' 3 11 13 5 11 11 13 -- 3 11 13 5 11 11 13
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'YES' 2 4 6 8 7 -- 2 4 6 8 7
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'YES' 3 2 2 2 2 2 2 2 6 2 2 2 -- 3 2 2 2 2 2 2 2 6 2 2 2
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'NO' 9 11 10 13 11 -- 9 11 10 13 11
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'NO' 9 11 -- 9 11
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'NO' 9 10 2 11 13 -- 9 10 2 11 13
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'NO' 1 1 1 1 1 -- 2 2 2 1 2
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'NO' 1 1 1 11 1 1 1 -- 1 1 1 11 1 1 1
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'NO' 10 2 7 13 13 -- 10 2 7 13 13
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'YES' 5 2 8 1 -- 5 2 8 1
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'YES' 1 5 7 1 3 5 7 3 -- 2 4 6 8 2 4 6 8
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'NO' 1 1 1 -- 1 1 1
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'YES' 2 2 2 2 2 2 -- 1 1 1 11 1 1 1
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'YES' 5 2 8 0 -- 5 2 8 0
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'NO' 11 11 -- 11 11
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'YES' 2 3 2 -- 2 3 2
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'YES' 2 4 7 8 7 7 -- 2 4 7 8 7 7
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'NO' 12 9 11 10 13 9 -- 12 9 11 10 13 9
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'NO' 2 2 11 2 2 3 2 -- 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'YES' 9 6 0 0 -- 9 6 0 0
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'YES' 9 10 2 11 -- 9 10 2 11
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'NO' 9 10 5 2 11 -- 9 10 5 2 11
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'NO' 1 5 7 1 3 5 7 3 5 -- 2 4 6 8 2 4 6 8
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'NO' 1 1 1 1 1 -- 2 2 1 2 1 2
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'YES' 5 2 8 4 1 -- 5 2 8 4 1
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'NO' 1 1 1 1 1 1 1 1 1 -- 1 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'NO' 1 5 7 1 3 6 7 3 5 -- 1 5 7 1 3 6 7 3 5
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'YES' 9 0 10 2 11 -- 9 0 10 2 11
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'YES' 2 8 0 -- 2 8 0
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'YES' 1 8 3 4 -- 5 6 7 8
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'NO' 3 13 5 11 11 13 -- 3 13 5 11 11 13
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'YES' 3 2 2 2 2 2 2 2 2 2 -- 3 2 2 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'NO' 9 11 10 9 11 13 -- 9 11 10 9 11 13
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'NO' 3 11 13 11 5 11 11 -- 3 11 13 11 5 11 11
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'YES' 5 8 4 1 -- 5 8 4 1
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'YES' 1 1 1 -- 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'NO' 3 11 13 11 5 10 11 -- 3 11 13 11 5 10 11
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'NO' 9 6 11 13 10 -- 9 6 11 13 10
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'YES' 1 1 1 2 1 -- 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'YES' 10 2 -- 10 2
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'NO' 3 4 13 11 5 10 11 -- 3 4 13 11 5 10 11
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'YES' 8 11 10 10 11 13 -- 8 11 10 10 11 13
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'NO' 1 1 1 1 1 1 1 1 11 -- 1 1 1 1 1 1 1 1 11
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'NO' 9 2 11 13 -- 9 2 11 13
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'YES' 9 10 2 11 10 -- 9 10 2 11 10
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'NO' 1 1 1 11 11 1 1 1 -- 1 1 1 11 11 1 1 1
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'NO' 8 9 11 2 13 11 -- 8 9 11 2 13 11
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'NO' 1 5 7 1 -- 1 5 7 1
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'NO' 5 2 8 1 5 -- 5 2 8 1 5
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'NO' 9 6 11 13 10 9 -- 9 6 11 13 10 9
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'NO' 9 11 13 9 -- 9 11 13 9
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'NO' 1 5 7 1 3 5 7 3 7 3 -- 1 5 7 1 3 5 7 3 7 3
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'NO' 1 5 7 -- 1 5 7
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'YES' 5 6 7 8 -- 5 6 7 8
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'NO' 3 12 11 -- 3 12 11
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'NO' 1 5 7 1 3 6 7 5 -- 1 5 7 1 3 6 7 5
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'YES' 9 11 2 14 -- 9 11 2 14
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'YES' 3 12 11 12 12 -- 3 12 11 12 12
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'YES' 9 0 10 5 2 11 -- 9 0 10 5 2 11
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'NO' 9 -- 9
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'NO' 1 5 7 1 3 10 6 7 3 5 -- 1 5 7 1 3 10 6 7 3 5
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'NO' 1 1 0 1 1 1 1 1 1 -- 1 1 0 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'YES' 10 9 10 2 11 10 -- 10 9 10 2 11 10
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'YES' 2 2 2 2 2 -- 1 1 8 11 1 1 1
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'YES' 3 2 2 2 2 2 2 2 6 2 -- 3 2 2 2 2 2 2 2 6 2
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'YES' 2 2 2 2 2 2 2 2 -- 1 1 1 11 1 1 1
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'NO' 1 5 7 1 3 5 7 3 2 7 3 -- 1 5 7 1 3 5 7 3 2 7 3
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'NO' 3 11 13 11 5 10 11 13 -- 3 11 13 11 5 10 11 13
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'YES' 2 2 5 2 2 2 2 2 2 -- 2 2 5 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'NO' 11 3 12 -- 11 3 12
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'YES' 8 10 11 13 -- 8 10 11 13
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'YES' 2 2 2 2 2 -- 1 12 8 11 1 1 1
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'NO' 1 1 1 1 -- 2 2 2
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'NO' 9 11 11 13 13 -- 9 11 11 13 13
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'YES' 5 2 8 1 8 8 -- 5 2 8 1 8 8
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'YES' 5 2 8 1 8 8 2 -- 5 2 8 1 8 8 2
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'NO' 1 1 11 11 1 1 1 -- 1 1 11 11 1 1 1
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'YES' 2 8 -- 2 8
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'YES' 2 6 8 2 10 4 6 8 -- 2 6 8 2 10 4 6 8
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'NO' 3 11 13 5 11 13 -- 3 11 13 5 11 13
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'NO' 3 11 13 5 11 11 11 -- 3 11 13 5 11 11 11
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'NO' 11 13 9 -- 11 13 9
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'NO' 9 6 11 13 1 9 -- 9 6 11 13 1 9
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'YES' 2 8 0 8 -- 2 8 0 8
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'NO' 9 9 11 10 13 11 -- 9 9 11 10 13 11
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'NO' 1 7 1 -- 1 7 1
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'NO' 1 12 13 8 11 1 1 1 1 -- 1 12 13 8 11 1 1 1 1
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'NO' 1 5 7 1 3 2 5 7 3 2 7 3 -- 1 5 7 1 3 2 5 7 3 2 7 3
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'NO' 11 9 -- 11 9
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'NO' 5 2 1 5 1 -- 5 2 1 5 1
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'YES' 9 0 10 10 11 -- 9 0 10 10 11
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'NO' 1 5 7 1 3 2 5 7 3 2 7 7 3 7 -- 1 5 7 1 3 2 5 7 3 2 7 7 3 7
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'YES' 8 2 8 1 5 -- 8 2 8 1 5
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'YES' 8 10 10 13 10 -- 8 10 10 13 10
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'YES' 10 9 -- 10 9
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'NO' 7 2 11 13 -- 7 2 11 13
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'NO' 12 9 11 13 10 13 13 9 -- 12 9 11 13 10 13 13 9
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'YES' 2 2 2 2 2 2 2 -- 0 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'YES' 8 2 8 1 5 8 -- 8 2 8 1 5 8
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'YES' 2 2 4 6 8 -- 2 2 4 6 8
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'YES' 1 1 2 1 1 7 1 -- 2 2 2 2 2 3 2
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'NO' 10 9 6 10 13 1 9 -- 10 9 6 10 13 1 9
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'YES' 9 0 0 -- 9 0 0
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'NO' 13 9 11 13 -- 13 9 11 13
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'NO' 1 5 -- 1 5
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'NO' 1 0 1 1 1 1 1 1 -- 1 0 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $'NO' 3 4 4 13 11 5 10 11 -- 3 4 4 13 11 5 10 11
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $'NO' 1 1 1 11 2 1 1 1 -- 1 1 1 11 2 1 1 1
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'NO' 1 1 1 1 1 1 1 1 -- 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'YES' 3 2 2 2 2 2 2 2 3 2 -- 3 2 2 2 2 2 2 2 3 2
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $'YES' 2 6 8 2 10 6 -- 2 6 8 2 10 6
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'NO' 1 5 7 1 3 7 7 -- 1 5 7 1 3 7 7
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'NO' 9 11 8 2 13 -- 9 11 8 2 13
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'YES' 7 5 2 8 1 8 8 -- 7 5 2 8 1 8 8
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'YES' 3 7 2 2 2 2 2 2 6 2 2 2 -- 3 7 2 2 2 2 2 2 6 2 2 2
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'YES' 2 2 4 7 9 -- 2 2 4 7 9
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'NO' 2 2 2 2 2 2 3 2 -- 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'YES' 2 10 9 12 10 1 9 -- 2 10 9 12 10 1 9
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'YES' 2 2 5 2 2 11 3 2 2 2 -- 2 2 5 2 2 11 3 2 2 2
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'NO' 3 13 7 11 11 13 -- 3 13 7 11 11 13
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'YES' 2 2 2 8 2 -- 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'NO' 9 9 11 13 -- 9 9 11 13
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'YES' 5 2 0 8 1 -- 5 2 0 8 1
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'NO' 1 1 0 1 1 1 1 1 -- 1 1 0 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'YES' 2 8 6 8 2 4 6 8 8 2 -- 2 8 6 8 2 4 6 8 8 2
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'YES' 10 2 2 -- 10 2 2
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'NO' 3 4 13 11 5 10 11 5 -- 3 4 13 11 5 10 11 5
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'NO' 3 4 13 5 10 11 -- 3 4 13 5 10 11
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'YES' 2 2 2 2 2 2 2 -- 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'NO' 3 13 11 5 10 11 -- 3 13 11 5 10 11
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'NO' 8 8 1 5 5 -- 8 8 1 5 5
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'NO' 9 2 11 11 1 13 -- 9 2 11 11 1 13
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'NO' 2 3 7 8 7 7 7 -- 2 3 7 8 7 7 7
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'NO' 9 11 11 1 13 13 -- 9 11 11 1 13 13
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'NO' 1 5 7 1 3 10 12 7 3 5 -- 1 5 7 1 3 10 12 7 3 5
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'NO' 10 11 13 -- 10 11 13
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'YES' 2 2 2 2 2 2 2 2 -- 1 1 1
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'NO' 2 2 11 4 2 2 3 2 -- 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'YES' 3 2 2 2 2 4 2 2 2 2 -- 3 2 2 2 2 4 2 2 2 2
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $'NO' 3 11 13 5 13 -- 3 11 13 5 13
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'YES' 2 2 2 5 2 -- 2 2 2 5 2
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'YES' 10 9 6 10 13 9 -- 10 9 6 10 13 9
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'YES' 2 3 7 8 6 7 7 2 -- 2 3 7 8 6 7 7 2
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'YES' 3 2 2 2 2 2 2 2 3 2 2 -- 3 2 2 2 2 2 2 2 3 2 2
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $'NO' 1 5 7 1 3 6 7 -- 1 5 7 1 3 6 7
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'YES' 0 1 1 1 1 -- 2 2 1 2 1 2
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'NO' 1 1 2 1 1 1 1 -- 1 1 2 1 1 1 1
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'NO' 9 10 5 11 -- 9 10 5 11
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 $'NO' 12 9 11 13 10 10 13 9 12 -- 12 9 11 13 10 10 13 9 12
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'YES' 1 1 1 1 -- 1 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 $'YES' 5 2 8 1 8 2 -- 5 2 8 1 8 2
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'NO' 3 4 14 13 11 5 10 11 -- 3 4 14 13 11 5 10 11
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 $'YES' 10 1 11 10 -- 10 1 11 10
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 $'NO' 11 13 4 9 -- 11 13 4 9
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'YES' 10 13 -- 10 13
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'YES' 5 2 8 1 8 7 2 -- 5 2 8 1 8 7 2
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'YES' 1 2 1 1 7 1 -- 2 2 2 2 2 3 2 2
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'YES' 2 3 7 8 6 1 7 2 -- 2 3 7 8 6 1 7 2
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 $'YES' 9 6 0 0 0 -- 9 6 0 0 0
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 $'YES' 5 2 2 4 7 9 2 -- 5 2 2 4 7 9 2
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 $'YES' 3 2 2 2 2 2 2 3 2 2 3 -- 3 2 2 2 2 2 2 3 2 2 3
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $'NO' 1 1 2 1 1 1 1 1 2 -- 1 1 2 1 1 1 1 1 2
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'NO' 9 11 11 -- 9 11 11
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 $'NO' 0 9 11 9 -- 0 9 11 9
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'YES' 10 1 -- 10 1
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'YES' 2 2 2 9 2 14 -- 2 2 2 9 2 14
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'NO' 9 1 1 9 -- 9 1 1 9
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 $'YES' 5 2 8 -1 -- 5 2 8 -1
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 $'NO' 10 9 2 11 9 -- 10 9 2 11 9
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 $'YES' 2 2 2 2 2 3 2 -- 2 2 2 2 2 3 2
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 $'NO' 13 5 11 11 1 -- 13 5 11 11 1
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'YES' 2 2 2 2 1 3 2 -- 2 2 2 2 1 3 2
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 $'YES' 8 10 10 13 10 10 -- 8 10 10 13 10 10
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'NO' -1 5 7 1 3 10 6 7 3 5 10 -- -1 5 7 1 3 10 6 7 3 5 10
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 $'YES' 2 2 2 -1 0 2 1 3 2 -1 1 -- 2 2 2 -1 0 2 1 3 2 -1 1
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 $'NO' 1 1 1 2 1 -- 1 1 1 2 1
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 $'YES' 2 2 2 -1 0 2 1 3 2 -1 1 -1 2 2 -- 2 2 2 -1 0 2 1 3 2 -1 1 -1 2 2
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'YES' 2 2 11 2 2 2 2 -- 2 2 11 2 2 2 2
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'YES' 2 2 2 5 2 2 -- 2 2 2 5 2 2
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 $'NO' 1 5 7 1 3 10 6 7 3 5 7 -- 1 5 7 1 3 10 6 7 3 5 7
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'NO' 8 9 11 13 13 11 -- 8 9 11 13 13 11
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 $'NO' 1 2 7 -- 1 2 7
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 $'NO' 10 13 13 -- 10 13 13
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 $'YES' 5 2 8 4 8 7 2 -- 5 2 8 4 8 7 2
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 $'NO' 1 1 1 1 -- 2 2
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'YES' 9 10 5 11 10 10 -- 9 10 5 11 10 10
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'YES' 8 2 8 5 8 1 8 -- 8 2 8 5 8 1 8
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 $'YES' 3 2 2 3 2 2 2 2 3 2 2 6 6 2 -- 3 2 2 3 2 2 2 2 3 2 2 6 6 2
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'YES' 2 0 8 1 2 -- 2 0 8 1 2
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 $'NO' 9 12 11 -- 9 12 11
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $'NO' -1 10 9 -- -1 10 9
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'YES' 2 2 2 9 0 2 14 -- 2 2 2 9 0 2 14
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 $'YES' 3 12 11 12 12 12 -- 3 12 11 12 12 12
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 $'NO' 1 5 7 1 3 6 7 7 -- 1 5 7 1 3 6 7 7
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'NO' 9 8 11 13 -- 9 8 11 13
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'YES' 3 2 2 14 2 2 2 2 2 3 2 2 -- 3 2 2 14 2 2 2 2 2 3 2 2
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'YES' 2 2 11 3 2 2 2 2 2 2 -- 2 2 11 3 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 $'YES' 9 10 1 11 10 10 -- 9 10 1 11 10 10
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 $'NO' 1 1 2 1 7 1 -- 1 1 2 1 7 1
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'YES' 3 2 2 2 2 2 2 2 6 2 2 2 2 -- 3 2 2 2 2 2 2 2 6 2 2 2 2
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 $'NO' 10 5 11 -- 10 5 11
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'NO' 5 5 6 7 8 -- 5 5 6 7 8
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 $'YES' 2 6 8 2 10 4 6 -- 2 6 8 2 10 4 6
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 $'NO' 1 1 2 1 -- 1 1 2 1
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 $'YES' 2 2 5 2 2 2 2 1 2 -- 2 2 5 2 2 2 2 1 2
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'NO' 3 3 6 13 7 11 11 6 11 -- 3 3 6 13 7 11 11 6 11
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'YES' 11 0 3 12 -- 11 0 3 12
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'NO' 3 4 13 8 5 11 5 -- 3 4 13 8 5 11 5
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'NO' 9 0 10 1 11 -- 9 0 10 1 11
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 $'YES' 2 2 2 2 9 2 2 2 -- 2 2 2 2 9 2 2 2
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 $'NO' 9 11 11 1 13 1 -- 9 11 11 1 13 1
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 $'YES' 2 2 2 1 -1 0 2 1 3 2 -1 1 -- 2 2 2 1 -1 0 2 1 3 2 -1 1
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 $'YES' 3 2 0 2 2 2 2 2 6 2 2 -- 3 2 0 2 2 2 2 2 6 2 2
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'YES' 1 5 5 8 1 -- 2 4 6 8
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'NO' 3 13 7 11 7 11 13 -- 3 13 7 11 7 11 13
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'YES' 5 2 0 8 -- 5 2 0 8
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 $'YES' 7 5 2 8 1 8 7 2 -- 7 5 2 8 1 8 7 2
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'YES' 8 10 11 13 8 -- 8 10 11 13 8
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 $'NO' 9 2 10 13 9 -- 9 2 10 13 9
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'NO' 14 1 3 1 -- 14 1 3 1
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'NO' 9 1 1 2 -- 9 1 1 2
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 $'NO' 9 5 11 5 -- 9 5 11 5
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 $'YES' 2 2 2 1 -1 4 2 1 3 2 -1 1 -- 2 2 2 1 -1 4 2 1 3 2 -1 1
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'YES' 1 1 1 1 -- 0 1 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 $'YES' -1 4 6 8 7 -- -1 4 6 8 7
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 $'NO' 0 1 1 9 1 1 -- 0 1 1 9 1 1
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'YES' 9 6 11 13 10 10 6 -- 9 6 11 13 10 10 6
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 $'YES' 8 2 6 1 5 8 -- 8 2 6 1 5 8
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 $'NO' 11 13 5 11 13 -- 11 13 5 11 13
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 $'NO' 1 7 1 3 1 6 7 3 3 5 7 -- 1 7 1 3 1 6 7 3 3 5 7
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 $'NO' 3 4 13 11 5 10 11 11 -- 3 4 13 11 5 10 11 11
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 $'YES' 11 0 3 0 -- 11 0 3 0
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 $'NO' 13 9 4 13 -- 13 9 4 13
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 $'NO' 9 2 13 -- 9 2 13
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 $'NO' 3 3 6 5 13 7 11 11 6 4 -- 3 3 6 5 13 7 11 11 6 4
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 $'YES' 8 11 10 10 11 13 8 -- 8 11 10 10 11 13 8
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 $'NO' 5 1 3 5 7 3 2 7 3 2 -- 5 1 3 5 7 3 2 7 3 2
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 $'YES' 2 2 3 2 2 -1 2 2 2 -- 2 2 3 2 2 -1 2 2 2
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 $'NO' 4 3 3 -- 4 3 3
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 $'YES' 2 2 2 2 2 9 2 -- 2 2 2 2 2 9 2
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 $'NO' 3 12 4 4 13 11 5 10 11 -- 3 12 4 4 13 11 5 10 11
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 $'NO' 13 9 13 -- 13 9 13
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 $'YES' 11 10 2 -- 11 10 2
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 $'NO' -1 2 11 13 -- -1 2 11 13
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 $'YES' 2 4 6 7 2 4 6 8 -- 2 4 6 7 2 4 6 8
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 $'NO' 9 11 10 10 9 11 13 -- 9 11 10 10 9 11 13
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 $'NO' 1 1 11 12 4 1 1 -- 1 1 11 12 4 1 1
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 $'NO' 11 -- 11
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 $'NO' 9 6 11 13 7 10 9 -- 9 6 11 13 7 10 9
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 $'YES' 2 2 5 1 2 2 2 2 2 -- 2 2 5 1 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 $'YES' 3 2 0 2 2 6 2 2 6 2 -- 3 2 0 2 2 6 2 2 6 2
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 $'YES' 5 14 4 1 -- 5 14 4 1
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 $'YES' 1 1 1 1 1 1 1 -- 2 2 5 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 $'NO' 8 1 5 1 -- 8 1 5 1
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 $'YES' 3 2 5 2 2 2 2 2 2 -- 3 2 5 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 $'YES' 7 0 10 5 2 11 -- 7 0 10 5 2 11
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 $'NO' 1 5 1 3 10 6 9 7 3 5 -- 1 5 1 3 10 6 9 7 3 5
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 $'YES' 2 2 11 4 2 2 3 2 4 -- 2 2 11 4 2 2 3 2 4
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 $'NO' 9 11 13 11 -- 9 11 13 11
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 $'YES' 9 0 10 11 -- 9 0 10 11
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 $'NO' 1 5 1 3 10 6 9 7 9 3 5 -- 1 5 1 3 10 6 9 7 9 3 5
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 $'YES' 2 2 2 2 2 2 2 -- 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 $'NO' 9 6 11 13 7 13 10 9 -- 9 6 11 13 7 13 10 9
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 $'YES' 5 2 8 0 8 1 0 -- 5 2 8 0 8 1 0
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 $'NO' 11 13 14 9 9 -- 11 13 14 9 9
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 $'NO' 10 11 13 11 -- 10 11 13 11
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 $'YES' 11 4 6 10 11 -- 11 4 6 10 11
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 $'NO' 1 2 1 1 7 1 -- 1 2 1 1 7 1
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 $'YES' 2 2 2 -1 2 1 3 2 -1 1 -- 2 2 2 -1 2 1 3 2 -1 1
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 $'NO' 2 3 7 8 6 7 13 7 2 -- 2 3 7 8 6 7 13 7 2
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 $'YES' 9 6 0 4 0 9 -- 9 6 0 4 0 9
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 $'YES' 2 6 8 2 10 6 2 -- 2 6 8 2 10 6 2
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 $'NO' 1 5 7 6 1 3 10 6 1 3 5 -- 1 5 7 6 1 3 10 6 1 3 5
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 $'YES' 8 10 11 13 8 13 -- 8 10 11 13 8 13
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 $'YES' 2 1 2 2 9 2 -- 2 1 2 2 9 2
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 $'NO' 9 11 9 2 13 -- 9 11 9 2 13
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 $'NO' 5 13 14 9 14 9 -- 5 13 14 9 14 9
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 $'YES' 1 9 11 12 9 -- 2 4 6 8
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 $'NO' 7 10 5 2 11 -- 7 10 5 2 11
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 $'YES' 2 6 8 2 10 3 6 8 -- 2 6 8 2 10 3 6 8
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 $'NO' 9 5 11 -- 9 5 11
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 $'NO' 3 14 5 11 11 13 -- 3 14 5 11 11 13
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 $'NO' 1 5 1 3 10 6 9 4 7 3 5 -- 1 5 1 3 10 6 9 4 7 3 5
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 $'NO' 5 1 8 1 8 7 2 -- 5 1 8 1 8 7 2
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 $'YES' 11 8 2 13 -- 11 8 2 13
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 $'NO' 10 9 2 3 11 9 -- 10 9 2 3 11 9
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 $'NO' 3 4 13 8 5 11 5 3 -- 3 4 13 8 5 11 5 3
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 $'YES' 2 2 1 2 1 2 -- 2 2 1 2 1 2
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 $'NO' 1 1 2 1 1 -- 1 1 2 1 1
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 $'NO' 3 4 13 11 5 11 5 -- 3 4 13 11 5 11 5
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 $'YES' 9 11 0 0 0 -- 9 11 0 0 0
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 $'NO' 11 3 -- 11 3
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 $'YES' 14 2 3 1 2 -- 14 2 3 1 2
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 $'NO' 1 1 2 1 1 1 -- 1 1 2 1 1 1
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 $'NO' 1 5 6 1 4 5 7 3 5 1 1 -- 1 5 6 1 4 5 7 3 5 1 1
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 $'YES' 3 2 2 2 2 2 2 8 2 3 2 -- 3 2 2 2 2 2 2 8 2 3 2
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 $'YES' 2 2 2 1 -1 0 2 1 3 2 -1 8 1 -- 2 2 2 1 -1 0 2 1 3 2 -1 8 1
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 $'YES' 2 2 2 2 -- 1 1 0 1 1
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 $'YES' 8 10 11 0 13 8 -- 8 10 11 0 13 8
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 $'NO' 3 11 13 5 11 11 13 13 -- 3 11 13 5 11 11 13 13
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 $'NO' -1 1 5 7 1 3 10 6 7 3 5 10 10 -- -1 1 5 7 1 3 10 6 7 3 5 10 10
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 $'NO' 11 13 5 11 13 11 -- 11 13 5 11 13 11
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 $'NO' 9 1 1 1 11 2 1 1 11 -- 9 1 1 1 11 2 1 1 11
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 $'NO' 1 1 2 1 2 -- 1 1 2 1 2
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 $'NO' 0 1 9 1 1 -- 0 1 9 1 1
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 $'NO' 1 1 4 1 1 1 1 1 1 1 -- 1 1 4 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 $'YES' 10 2 11 10 11 -- 10 2 11 10 11
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 $'NO' 9 4 11 5 9 -- 9 4 11 5 9
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 $'NO' 3 0 11 13 12 5 11 11 13 13 -- 3 0 11 13 12 5 11 11 13 13
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 $'YES' 2 8 2 10 3 6 8 7 -- 2 8 2 10 3 6 8 7
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 $'YES' 14 3 12 11 12 12 12 12 -- 14 3 12 11 12 12 12 12
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 $'YES' 12 9 11 10 9 12 -- 12 9 11 10 9 12
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 $'YES' 4 9 11 0 0 0 -- 4 9 11 0 0 0
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 $'YES' 8 0 8 -- 8 0 8
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 $'YES' 2 2 5 2 2 2 2 3 1 2 -- 2 2 5 2 2 2 2 3 1 2
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 $'NO' 9 5 11 5 5 -- 9 5 11 5 5
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 $'YES' 10 11 13 14 10 9 -- 10 11 13 14 10 9
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 $'NO' 8 9 11 2 11 -- 8 9 11 2 11
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 $'NO' 1 1 1 1 7 -- 2 2 1 2 1 2
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 $'NO' 1 2 1 7 1 -- 1 2 1 7 1
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 $'NO' 9 1 11 11 1 13 -- 9 1 11 11 1 13
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 $'YES' 3 2 2 2 2 2 8 2 3 2 -- 3 2 2 2 2 2 8 2 3 2
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 $'NO' 3 13 7 11 12 13 -- 3 13 7 11 12 13
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 $'YES' 5 2 8 0 0 -- 5 2 8 0 0
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 $'YES' 2 4 13 6 -- 2 4 13 6
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 $'YES' 2 3 7 8 6 7 7 2 8 -- 2 3 7 8 6 7 7 2 8
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 $'NO' 9 14 11 13 9 -- 9 14 11 13 9
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 $'NO' 9 11 13 2 -- 9 11 13 2
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 $'NO' 8 14 11 13 9 -- 8 14 11 13 9
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 $'NO' 1 5 5 -- 1 5 5
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 $'YES' 2 2 -1 5 2 2 2 2 2 2 2 -- 2 2 -1 5 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 $'YES' 2 2 11 2 2 2 1 2 -- 2 2 11 2 2 2 1 2
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 $'YES' 2 8 0 8 8 -- 2 8 0 8 8
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 $'NO' 3 12 13 -- 3 12 13
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 $'YES' 2 2 2 2 13 2 -- 2 2 2 2 13 2
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 $'NO' 13 11 13 13 -- 13 11 13 13
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 $'YES' 9 10 5 12 11 10 10 10 -- 9 10 5 12 11 10 10 10
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 $'YES' 14 2 3 1 -- 14 2 3 1
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 $'YES' 2 8 2 10 3 6 8 7 7 -- 2 8 2 10 3 6 8 7 7
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 $'YES' 3 2 2 2 2 2 2 3 2 2 -- 3 2 2 2 2 2 2 3 2 2
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 $'YES' 3 2 2 2 2 1 3 2 -- 3 2 2 2 2 1 3 2
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 $'YES' 2 2 9 0 2 -1 14 -- 2 2 9 0 2 -1 14
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 $'NO' 3 4 13 3 6 10 5 11 5 3 -- 3 4 13 3 6 10 5 11 5 3
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 $'NO' 5 2 0 1 5 1 -- 5 2 0 1 5 1
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 $'NO' -1 5 2 8 1 5 -- -1 5 2 8 1 5
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 $'YES' 12 9 11 10 4 9 12 -- 12 9 11 10 4 9 12
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 $'NO' 1 7 1 3 1 6 7 3 3 5 7 7 -- 1 7 1 3 1 6 7 3 3 5 7 7
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 $'NO' 9 12 11 12 11 9 -- 9 12 11 12 11 9
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 $'NO' 10 11 1 -- 10 11 1
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 $'NO' 1 1 1 1 2 1 -- 1 1 1 1 2 1
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 $'NO' 3 13 7 11 12 13 11 -- 3 13 7 11 12 13 11
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 $'YES' -1 4 6 8 8 7 -- -1 4 6 8 8 7
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 $'NO' 3 0 11 13 12 5 11 11 13 13 11 -- 3 0 11 13 12 5 11 11 13 13 11
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 $'NO' 1 7 -- 1 7
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 $'NO' 1 1 2 7 1 -- 1 1 2 7 1
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 $'NO' 11 13 9 9 -- 11 13 9 9
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 $'NO' 1 1 2 1 1 7 -- 2 2 1 2 1 2
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 $'NO' 9 8 11 13 9 -- 9 8 11 13 9
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 $'YES' 2 2 5 1 2 2 2 2 3 2 -- 2 2 5 1 2 2 2 2 3 2
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 $'YES' 2 2 2 3 2 3 2 2 -- 2 2 2 3 2 3 2 2
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 $'YES' 8 -1 8 8 -- 8 -1 8 8
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 $'YES' 2 2 2 2 3 3 2 2 -- 2 2 2 2 3 3 2 2
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 $'YES' 12 9 11 10 13 8 -- 12 9 11 10 13 8
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 $'NO' 1 0 1 1 1 1 1 -- 1 0 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 $'YES' 10 10 9 -- 10 10 9
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 $'YES' -1 4 0 6 8 8 7 -- -1 4 0 6 8 8 7
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 $'NO' 0 1 9 1 -- 0 1 9 1
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 $'YES' 9 11 2 14 14 -- 9 11 2 14 14
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 $'NO' 1 2 1 1 7 1 1 -- 1 2 1 1 7 1 1
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
  check 1005 $'YES' 1 1 12 -- 2 2 1 2
  [ $? -eq 0 ] && echo "ok 1005 HEP_OK_TOKEN"
  check 1006 $'NO' 5 2 11 13 -- 5 2 11 13
  [ $? -eq 0 ] && echo "ok 1006 HEP_OK_TOKEN"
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
hep_chunk_0017
hep_chunk_0018
hep_chunk_0019
hep_chunk_0020
echo OK
