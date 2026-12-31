source ./solution.sh

# check CASE EXPECTED K N...
# EXPECTED is one word: the expected numbers, separated by single spaces.
check() {
  local c=$1; shift
  local expected=${1// /$'\n'}; shift
  local got status
  got=$(maximum "$@")
  status=$?
  if (( status != 0 )); then
    printf 'case %s: exit status %s, got %q, expected %q\n' "$c" "$status" "$got" "$expected"
    exit 1
  fi
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 "-4 -3 5" 3 -3 -4 5
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 "4 4" 2 4 -4 4
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 "2" 1 -3 2 1 2 -1 -2 1
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 "2 20 123" 3 123 -123 20 0 1 2 -3
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 "0 1 2 20" 4 -123 20 0 1 2 -3
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 "-13 -8 0 0 3 5 15" 7 5 15 0 3 -13 -8 0
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 "3 5" 2 -1 0 2 5 3 -10
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 "5" 1 1 0 5 -7
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 "-4 4" 2 4 -4
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 "-10 10" 2 -10 10
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 "" 0 1 2 3 -23 243 -400 0
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 "3 4 5" 3 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 "-2 -1" 2 -1 -2 -3 -4 -5
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 "2 2 2" 3 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 "0 0 0 0" 4 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 "3" 1 1 2 3
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 "" 0 1
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 "0" 1 0
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 "3 5 8 10" 4 -2 5 10 3 8
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 "-1000 0 1000" 3 -1000 0 1000
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 "5" 1 5 2 1
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 "4 5 8 10" 4 -2 5 4 10 3 8
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 "2 2 2" 3 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 "4" 1 1 4 4
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 "" 0 1 1
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 "2 2" 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 "2" 1 1 2 -3 2
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 "2 2" 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 "" 0 1 1 1
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 "2" 1 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 "1" 1 1 1 1
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 "2 3" 2 1 2 3
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 "-1 10" 2 -1 -3 -2 -3 -4 10 -5
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 "2" 1 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 "3" 1 2 3 2 2 2
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 "3" 1 1 2 3 3
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 "" 0 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 "-2 -1 10" 3 -1 -2 -3 -3 10 -5
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 "2 8" 2 2 2 8 2 2 2
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 "0 0 0 0 0" 5 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 "0 0 0 0" 4 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 "4" 1 1 4 4 4
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 "" 0 -3 1
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 "" 0 -3
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 "" 0 0 -3 1 -3
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 "2 3" 2 2 3 2 2 2
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 "-2 -1" 2 -1 -2 -3 -4 -5 -4
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 "2 3" 2 2 3
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 "0 0 0 0" 4 0 0 0 0
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 "1" 1 -3 1
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 "4 4" 2 0 1 4 4
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 "4" 1 1 4 4 1
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 "3 4 5" 3 1 2 2 3 4 5
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 "" 0 0
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 "1" 1 -4 -3 1
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 "5 8 10" 3 -2 5 4 10 3 8 3
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 "1" 1 1
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 "5" 1 -1 5 4 4 4
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 "2 5" 2 5 2 1
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 "0 0 0 1000" 4 0 1000 0 0
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 "3 3" 2 2 3 2 3 2
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 "2 2 2 2 2" 5 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 "10" 1 1 10 4 4
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 "3 3" 2 2 3 2 3 2 2
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 "" 0 0 0
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 "" 0 0 -3 1 -3 -3
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 "-3 -3 -2 10" 4 -2 -3 -3 10 -5
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 "2" 1 1 2 -3
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 "" 0 1 2 3 3
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 "-2 -1 10" 3 -1 -2 -3 10 -5
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 "0 0 0 0" 4 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 "-1 10" 2 -1 -2 -3 10 -5
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 "" 0 2 2 2 -999 2
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 "1" 1 1 1
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 "1000" 1 -1000 0 1000
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 "2 2" 2 1 2 -3 2 2
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 "" 0 2 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 "10" 1 1 10 4
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 "2 2 2 2" 4 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 "-1 10 10" 3 -1 -2 -3 -3 10 10 -5
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 "" 0 -3 -3
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 "-1 10 11" 3 -1 11 -2 -3 10 -5
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 "-3 -2" 2 -2 -3 -4 -5
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 "0" 1 0 0
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 "4" 1 1 4
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 "2 3 4 5" 4 1 2 2 3 4 5
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 "8 8 10" 3 -2 5 4 10 3 8 3 8
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 "" 0 2 2 2 2
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 "8 8 10" 3 -2 5 4 10 3 8 3 8 8
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 "-3 -2 -1 10 10" 5 -1 -2 -3 -3 10 10 -5
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 "0 0 1 1000" 4 1 0 1000 0 0
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 "-1 8" 2 -1 -2 -3 8 -5
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 "3" 1 1 1 3
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 "5 8 10" 3 -2 5 4 10 3 8
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 "4 4" 2 1 4 4 4
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 "2 5" 2 5 2 0
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 "3" 1 2 3 2 2 2 2
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 "2" 1 1 2 -3 -2
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 "" 0 1 4 4 1
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 "3 4 5" 3 3 4 5
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 "2 2" 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 "2" 1 2 2 2 2
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 "2 3 5" 3 1 2 2 3 5 2
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 "1000" 1 -1000 -4 1000
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 "1 1" 2 1 1
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 "" 0 -3 1 -3
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 "-3 -3 -2 10" 4 -2 -3 -3 10 -5 -5
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 "" 0 -3 1 -3 1
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 "0 0 0 0 1" 5 0 0 0 0 0 1
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 "" 0 1 4
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 "0 0 0 0 0" 5 0 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 "5 5 5 5 5 5 5 5 5 5" 10 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 "100 100 100 100 100" 5 100 -100 100 -100 100 -100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 "5 5 5 5" 4 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 "10 30 50" 3 10 -20 30 -40 50 -60
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 "6 7 8" 3 4 2 5 6 7 4 8 4
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 "3 243" 2 1 2 3 -23 243 -400 -400 0
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 "-1000 1000" 2 1000 -1000
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 "-1 0 0 0 1 1000 1000" 7 0 0 0 1 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 "243 243" 2 1 2 3 -23 243 -400 -400 0 243 -400
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 "3 243" 2 1 2 3 -23 243 -399 -400 -400 0
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 "-20 10 30 50" 4 10 -20 30 -40 50 -60
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 "243" 1 1 2 3 -23 243 -400 -400 0 -400
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 "-20 10 30 50" 4 10 -20 30 -40 50 -60 -60
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 "5 5 5 5" 4 5 5 5 4 5 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 "243 243" 2 1 2 3 -23 243 -400 -400 4 0 243 -400
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 "-5 5 5 5 5 5 5 5 5 5 5" 11 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 "-1000 1000" 2 1000 -1000 -1000
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 "5 5 5" 3 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 "-1 0 0 1 3 1000 1000" 7 3 0 0 1 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 "3 243" 2 1 2 3 -23 243 -400 -400 0 1
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 "6 7 8" 3 2 5 6 7 4 8 4
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 "30 50" 2 10 -20 30 -40 50 -60
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 "-1000 999" 2 999 -1000
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 "5 5 5 5 5 5 5 5 5 5" 10 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 "10 30 50" 3 10 -20 30 -40 50 -60 -40
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 "11" 1 11
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 "3 243" 2 2 3 -23 243 -400 -400 0 1
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 "" 0 -1 0
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 "11" 1 11 11
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 "2 3 243" 3 1 2 3 -23 243 -400 -400 0
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 "5 5 5 5 5 5 5 5 5" 9 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 "-23 0 1 2 3 243" 6 1 2 3 -23 243 -400 -400 0
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 "243 243" 2 1 2 3 -23 243 -400 0 243 -400 -23
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 "30 50" 2 10 -20 30 -40 50 -59
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 "5 5 5 5 5 5" 6 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 "2 3 243" 3 2 3 -23 243 -400 -400 0 1
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 "5 5 5 7" 4 5 5 5 4 5 5 5 5 5 5 -5 7 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 "-20 10 30 50" 4 10 -20 30 -60 -40 50 -60 -60
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 "30 100 100 100 100" 5 100 -100 100 30 -100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 "-400 -23 0 1 1 2 3 243" 8 1 2 3 -23 243 -400 -400 0 1
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 "50 50" 2 10 -20 30 -40 50 -60 50
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 "999" 1 999 -1000
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 "30 50" 2 10 -20 30 -40 50 -59 10
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 "10 30 50" 3 10 30 -40 50 -60 -40
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 "30 50 50" 3 10 -20 30 -40 50 -60 50
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 "243 243" 2 1 2 3 -23 243 3 -400 -400 0 243 -400
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 "7" 1 7
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 "243 243" 2 1 2 3 243 3 -400 -400 0 243 -400 -400
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 "5 5 5 5" 4 5 5 5 5 2 5 5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 "-20 10 30 50" 4 10 -20 30 -40 50 -60 -20
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 "-401 -1 0 0 1 1000 1000" 7 -401 0 0 1 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 "" 0 1 2 3 -23 243 -400 -400 0
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 "" 0 11 11
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 "999" 1 998 999 -1000
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 "5 5 5 5 5 5 5 5 5" 9 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 "50" 1 50 1
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 "0 1 2 3 100 243" 6 1 2 3 -23 243 100 -400 -400 0 -400
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 "" 0 1 2 3 -23 243 -400 -400 0 -400
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 "243" 1 1 -399 2 3 -23 243 -400 -400 0 1 3
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 "30 50" 2 10 -20 30 -40 50 -60 -40
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 "5 5 5 5" 4 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 "7 8" 2 2 5 6 7 4 8 4
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 "-23 0 1 1 2 3 243" 7 1 2 3 -23 243 -400 -400 0 1
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 "30 50" 2 10 -100 30 -40 50 -60 -40
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 "-1000 -401 -1 0 1 100 1000 1000" 8 -401 100 0 1 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 "5 5 5" 3 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 "50 1000" 2 10 -20 30 1000 -40 50 -59 10
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 "5 5 5 5" 4 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 "-1000 1000" 2 1000 -1000 -1000 -1000
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 "" 0 1 2 3 -23 -5 -400 -400 0 -400
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 "10 30" 2 10 -20 30 -40 1 -60 -40 -40
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 "5 5 5 5" 4 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 5 -5
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 "-400 -400 -23 0 1 2 3 243" 8 2 3 -23 243 -400 -400 0 1
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 "5 5 5 30" 4 5 5 5 5 5 5 5 5 5 5 30 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 "7 8 100" 3 2 5 6 7 4 100 8 4
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 "5 5 5 30" 4 5 5 5 4 5 5 5 5 -1000 5 30 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 "2 243" 2 2 -23 243 -400 -400 0 1
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 "243 243" 2 1 2 3 243 -400 -400 0 243 -400
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 "-400 -22 0 1 2 3 243" 7 1 2 3 -22 243 -400 -400 0
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 "1" 1 1 0
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 "-20 10 50" 3 10 -20 -40 50 -60
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 "100 243 243" 3 100 2 3 -23 243 -400 0 243 -400 -23
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 "1000" 1 1000 -1000 -1000
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 "10 30 50" 3 10 30 -40 50 -60 -1 -40
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 "3 243 243" 3 1 2 3 -23 243 -400 -400 0 243 -400
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 "50" 1 10 -20 30 -40 50 50
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 "30 50" 2 -100 30 -40 50 -60 -40
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 "10 30" 2 10 -20 30 -40 1 -59 -40 -40
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 "243" 1 8 1 2 3 -23 243 8 -400 0 -400
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 "-22 0 1 2 3 243" 6 1 2 3 -23 243 -22 -400 -400 0 -400
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 "-401" 1 -401 -1000 -1000
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 "50" 1 -100 30 -40 50 -60 -40
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 "1 30" 2 -40 30 -40 1 -60 -40 -40
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 "" 0 11
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 "0 1 2 3 3 243 243" 7 1 2 3 243 3 -400 -400 0 243 -400 -400
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 "10 50" 2 10 -20 -40 50 -59 10
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 "10 30 50" 3 10 -20 6 30 -40 50 -60
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 "1000" 1 10 -20 30 1000 -40 50 -59 10
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 "10 30 50" 3 10 -20 30 -40 50 -59
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 "5 5 5 5 5 5 5 5" 8 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 "-20 999" 2 999 -20 -1000
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 "243 243" 2 1 2 -20 4 243 -400 -400 0 243 -400
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 "30 30 50" 3 10 -20 30 -40 30 50 -60
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 "0 1 1 2 3 243" 6 1 2 3 -22 243 -400 -400 0 1
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 "10 30" 2 10 -20 30 -40 -59 10
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 "30 100 100 100 100" 5 100 -100 100 30 -100 100 -100 100 -100 30
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 "243 243 243" 3 1 2 3 -23 243 -400 -400 243 -400 243
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 "10 30 50" 3 10 -20 6 30 -40 50 -60 -40
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 "5 5 5 5 5 5 5 5 7" 9 5 5 5 4 5 5 5 5 5 5 -5 7 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 "243" 1 1 2 3 243 -400 -400 0 243 7
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 "" 0 9 0
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 "-400 -23 0 1 2 3 243" 7 2 3 -23 243 -400 -400 0 1
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 "10 30 50 50" 4 10 -20 30 -40 50 -60 50
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 "10 30 50" 3 10 -20 30 -40 50 -60 -40 -40
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 "-5 5 5 5 5 5 5 5 5" 9 5 5 5 5 -22 5 5 5 5 -5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 "0 0 1 3 1000 1000" 6 3 0 0 1 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 "-1000" 1 -1000 -1000
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 "0 1 2 3 3 243 244" 7 1 2 3 244 3 -400 -400 0 243 -400 -400
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 "10 30" 2 10 -20 30 -40 10
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 "-20 -20 30 50" 4 -20 30 -40 50 -60 -20
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 "10" 1 -1000 10
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 "9" 1 9 2 5 6 6 4 8 4
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 "" 0 1 2 3 -23 243 -400 -400 0 243
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 "5 7 8" 3 2 5 7 4 8 4
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 "" 0 1 2 3 243 -400 -400 0 -400
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 "30 50 50" 3 10 -20 50 6 30 -40 50 -60 -40
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 "243" 1 1 2 3 243 -400 -400 0 243 7 -400
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 "5 5 5 6" 4 5 5 5 5 5 5 5 5 6 5 5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 "5 5 5 5" 4 5 5 5 5 5 2 5 5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 "-400 -400 -23 0 1 2 3 243 243" 9 1 2 3 -23 243 -400 -400 0 243
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 "30 50" 2 10 -20 30 -40 50 10
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 "5 5 5 5 5 5 5 5 5 5" 10 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 "5 5 5 5" 4 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 "5 5 5 5 5 5 5 5 5" 9 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 "100 243 243" 3 100 -401 2 3 -23 243 -400 0 243 -400 -23
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 "30 100 100 100 100" 5 -99 100 -100 100 30 -100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 "10 30 50" 3 10 -20 30 -40 50 -61 -40
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 "10 30" 2 10 -20 30 -40 1 -60 -40
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 "-400 0 1 2 3 243 1000" 7 1 2 3 1000 243 -400 -400 0
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 "243 243" 2 1 2 3 -23 243 -400 -400 243 -400 243
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 "5 5 5 30" 4 5 5 5 4 5 5 5 5 -1000 5 30 -5 -5 0 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 "5 6 8" 3 2 5 6 4 8 4
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 "3 243" 2 1 3 -23 243 -399 -400 -400 0 -23
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 "-20 999" 2 999 -20
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 "-20 10 30 50" 4 10 -20 30 -20 50 -60 -60
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 "1" 1 -400 1
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 "3 30 243 243" 4 1 2 3 -23 30 -400 -400 243 -400 243
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 "100 243 243" 3 100 2 5 3 -23 243 -400 0 243 -400 -23
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 "5 7 8" 3 2 5 7 4 8 4 4
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 "0 0 1 2 3 243" 6 1 2 3 -23 243 -22 -400 0 0 -400
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 "50 1000" 2 -61 -20 30 1000 -40 50 -59 10 30
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 "30 49 50 50" 4 10 -20 30 50 -60 49 -21 50
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 "-19 999" 2 -19 999 -20 -1000
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 "-400 -23 0 1 1 2 3 243" 8 1 2 3 -23 243 -400 -400 0 1 -400
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 "243" 1 1 2 3 -23 243 8 -400 0 -401
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 "5 5 5 5 5 5 5 5 5" 9 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 "-400 -400 -22 0 2 3 243" 7 2 3 -22 243 -400 -400 0
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 "5 6 7 8" 4 2 5 6 7 4 8 4
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 "" 0 1 -399 3 -23 243 -61 -400 0 -400
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 "1000" 1 29 10 30 -20 30 1000 -40 50 -59 10
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 "" 0 -400 1
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 "-61 -23 0 1 1 2 3 243" 8 1 2 3 -23 243 -400 -61 -400 0 1 -400
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 "-20 30 50 50" 4 -20 30 -40 50 -60 50
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 "5 5 5" 3 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 "10 30 50" 3 -99 10 30 -40 50 -60 -40
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 "-1 -1 0 0 1 3 1000 1000" 8 3 0 0 1 -1 1000 -1000 1000 -1000 -1
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 "5 5 5 5 5 5 5 5" 8 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 "242 243" 2 1 2 3 -23 243 3 -400 -400 0 242 -400
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 "10 30 50" 3 -21 10 -20 6 30 -40 50 -60 -40
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 "10 30 50" 3 10 -1 -20 30 -40 50 -61 -40
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 "8 29" 2 2 5 6 7 29 4 8 4
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 "999" 1 999 -1000 999
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 "-22 0 1 2 3 243" 6 1 2 3 -22 243 -400 -400 0
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 "30 50" 2 10 -21 30 -40 50 -60
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 "0" 1 -1 0
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 "243" 1 1 2 3 243 -400 -400 0 243 -1
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 "31 100 100 100 100" 5 -99 100 -100 100 31 30 -100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 "49 243" 2 1 2 3 -23 243 8 -400 0 49
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 "-5 10 50" 3 10 -5 50 -60 -40 -40
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 "30 50" 2 10 -20 30 -59 -40 50 -59
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 "30 50 50" 3 10 -20 30 -401 -40 50 -60 50
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 "-40 30 50" 3 -100 30 -40 50 -60 -40 -100
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 "" 0 1 -19 3 -23 243 -400 -400 0 -400
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 "3 5 100 243 243" 5 100 2 5 3 -23 243 -400 0 243 -400 -23
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 "243 243" 2 1 2 3 243 3 243 -400 -400 0 243 -400 -400
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 "10 50 100" 3 10 -20 6 100 -40 50 -60
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 "999" 1 999 7
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 "5 5 998" 3 5 5 5 5 5 5 5 5 5 5 998 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 "999" 1 1 2 3 999 243 -400 -400 0 243 7 -400
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 "2 3 30 243 243" 5 1 2 3 -23 30 -400 -400 243 -400 243
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 "30 30 50" 3 10 -20 30 -40 30 50 -60 30 -20
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 "1 2 3 3 3 243 244" 7 1 2 3 244 3 -400 -400 0 243 -400 -400 3
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 "7 8" 2 2 6 7 4 8 4
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 "243" 1 8 1 2 3 -23 243 8 -400 -400
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 "9 10 30 50" 4 10 -20 30 9 -40 50 -60 -60
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 "999" 1 999 -20
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 "999" 1 999 -20 -1000
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 "0 1 2 2 3 243 1000" 7 1 2 3 1000 243 -401 -400 -400 0 2
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 "1000" 1 1000 1 2 3 -23 243 8 -400 -400
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 "-400 -22 0 2 3 243" 6 2 3 -22 243 -400 -400 0
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 "50" 1 10 -20 30 -40 50 10
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 "-1000 -1 0 0 1 1000 1000" 7 0 0 1 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 "1 2 3 3 50 243 244" 7 1 2 3 244 3 -400 -400 0 243 -400 -400 50
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 "50 50" 2 -100 30 -40 50 -60 -40 50
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 "-20 10 30 50 50" 5 10 -20 30 -40 50 -60 50
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 "100 100 100 100 100" 5 100 99 -100 100 -100 100 -100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 "999" 1 999 -20 999
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 "1 30" 2 -40 30 -40 1 -60 -40 -40 -40
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 "-60 -40 -40 -40 -40 1 30" 7 -40 30 -40 1 -60 -40 -40
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 "100 100 100 100 100" 5 100 99 -100 100 -100 100 -100 100 -100 100 -100 -100
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 "3 243" 2 2 3 -23 243 -400 -400 0
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 "-40 10 30 50" 4 10 30 -40 50 -60 -40
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 "-401 -1 0 1 30 1000 1000" 7 -401 0 30 1 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 "243" 1 1 2 -20 4 243 -400 -400 0 243 -400
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 "" 0 10 -20 30 999 -40 50 -59 10
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 "30 30 50" 3 10 30 -40 30 50 -60 30 -20
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 "30 30 50" 3 10 9 30 -40 30 50 -60 30 -20
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 "" 0 -18 1 -19 3 -23 243 -400 -400 0 -400
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 "-1000 -401 -1 0 0 1 1000 1000" 8 -401 0 0 1 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 "-401 -1 0 1 100 1000 1000" 7 -401 100 0 1 -1 1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 "50" 1 -100 30 -40 50 -60 -40 50
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 "0 0 1 3 1000 1000" 6 3 0 0 1 -1 1000 -1000 -1 1000 -1000
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 "-1 0 1 10 30 1000 1000" 7 -401 0 30 1 -1 1000 -1000 1000 10 -1000
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 "-100 99 100 100 100 100 100" 7 100 99 -100 100 -100 100 -100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 "243 243" 2 1 2 3 243 3 -400 -400 0 243 -400 242 -400
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 "6 100 243" 3 100 2 3 6 0 243 -400 -23
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 "-22 0 1 2 3 243" 6 1 2 3 -23 243 -22 -400 -400 0 -400 -23
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 "5 5 5 5 998" 5 5 5 5 5 2 5 5 5 5 5 998 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 "-1 0 0 0 1 1000 1000" 7 0 0 1 -1 1000 -1000 1000 -1000 0
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 "-5 10 50" 3 10 -5 50 -60 -40 -59 -40
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 "243" 1 1 2 3 -23 243 -400 -400 0 243
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 "50 1000" 2 10 -20 30 1000 -40 50 -59 10 -40 10 -59
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 "0" 1 -5 0
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 "5 5 5 5 7" 5 5 5 5 4 5 5 5 5 5 5 -5 7 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 "31 100 100 100 100" 5 -99 100 -100 -99 100 31 30 -100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 "50 243" 2 10 243 -20 30 -40 50 10
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 "5 5 6 6" 4 5 5 5 5 5 5 5 5 5 6 5 6 5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 "-1000 -1 0 1 244 1000 1000" 7 0 244 1 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 "1000" 1 1000 -1000 -1000 -1000
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 "10 30 50" 3 10 30 -40 50 -60 -1 -40 -60
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 "" 0 1 2 3 -23 -5 -400 -400 9 0 -400
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 "5 5 5 99" 4 5 5 5 5 99 5 5 5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 "-20 9 30" 3 9 -20 30 -40 -59
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 "6 7 8" 3 4 2 3 5 6 7 4 8 4
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 "6 7 8 100" 4 2 5 6 7 4 100 8 4
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 "50 50 242" 3 10 -20 30 -59 -40 50 242 50
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 "-100 -100 99 100 100 100 100 100" 8 100 99 -100 100 -100 100 -100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 "" 0 1 2 3 -23 -5 -400 0 -400
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 "0 0 0 1 1 1000 1000" 7 0 0 1 -1 1000 -1000 1000 -1000 0 1
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 "0 1 1 100 1000 1000" 6 100 1 0 0 1 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 "6 7 8" 3 2 6 7 4 8 4
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 "0 1 2 2 3 243 1000" 7 1 2 3 1000 243 -401 -400 0 2
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 "243 243" 2 1 2 3 -23 243 -400 -400 243 100 -400 243
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 "5 5 5 5" 4 5 5 5 5 5 2 5 5 5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 "-20 10 29 30" 4 10 -20 30 -40 29 -60
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 "100 100 100 100" 4 100 99 -100 100 -100 100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 "243 243 243" 3 1 2 9 -23 243 -400 -400 243 -400 243
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 "50" 1 10 -20 30 -40 50 -59 10
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 "5 6 7 8" 4 2 5 6 7 4 4 8 4
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 "999" 1 999 999
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 "-400 -400 -23 0 2 3 243" 7 2 3 -23 243 -400 -400 0
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 "243 1000" 2 10 -20 30 1000 -40 50 243 10
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 "5 5 5" 3 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 5 -5
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 "30 50" 2 10 -20 30 -59 -40 50 -59 30
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 "30 50 1000" 3 10 -20 30 1000 -40 50 -59 10
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 "" 0 1 2 3 243 -400 -400 0 1 -400 243
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 "1000 1000" 2 100 1 0 0 1 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 "243" 1 1 243 2 3 -23 243 -400 -400 0 1 3
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 "30 51" 2 10 -20 30 -40 51 10
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 "30 30" 2 10 -20 30 -40 1 -59 -40 -40 30
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 "5 5 5 6" 4 5 5 5 5 5 2 5 5 5 5 5 -5 -5 -5 -5 -5 6 -5
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 "999" 1 1 3 999 243 -400 -400 0 243 7 -400
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 "5 6 7 8" 4 4 2 5 6 7 4 8 4
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 "999" 1 1 3 999 243 -400 -400 0 243 998 7 -400
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 "30 50 50 50" 4 10 -20 30 -40 50 -60 50 50
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 "5 5 5 5 5 5 5 5 5 5" 10 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -4 -5 -5 5
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 "2 3 5 100 243 243" 6 100 2 5 3 -23 243 -400 0 243 -400 -23
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 "-400 -61 -23 0 1 2 3 243" 8 1 2 3 -23 243 -400 -61 -400 0 -400
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 "100 100 100 100 100" 5 100 99 -100 100 -100 100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 "-20" 1 -20
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 "-40 -40 10 30 50" 5 10 30 -40 50 -60 -40
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 "243 243" 2 30 1 2 3 -23 243 -400 -400 0 243 -400
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 "5 5 5 30" 4 5 5 5 4 5 5 5 5 -1000 5 30 -5 -5 -5 -5 -5 5 4
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 "-401 -1 0 1 101 1000 1000" 7 -401 101 0 1 -1 1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 "3 3 242 243" 4 1 2 3 243 3 -400 -400 0 242 -400
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 "2 3 3 50 243 244" 6 1 2 3 244 3 -400 -400 0 243 -400 -400 50
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 "-400 -400 -23 0 2 3 243" 7 2 3 -23 -400 243 -400 0
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 "9 243 243 243" 4 1 2 9 -23 243 -23 -400 -400 243 -400 243
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 "30 30" 2 10 -20 30 -40 1 -59 -40 -40 30 30
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 "10" 1 -1000 10 10
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 "5 5 5 5 5" 5 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 "5 5 998" 3 5 5 5 5 5 5 5 5 5 5 998 -5 -5 -5 -5 -5 5 5
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 "243" 1 1 2 3 243 -400 -400 0 243 8
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 "50 243" 2 10 243 30 -40 50 10
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 "30 50" 2 10 30 -40 30 50 -60 30 -20
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 "243" 1 1 2 3 -23 243 -400 -400 0 243 3
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 "243 1000" 2 10 -20 30 1000 -40 50 9 243 10 30 10
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 "30 50" 2 10 0 30 -40 50 -59
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 "2 3 243" 3 2 3 -23 243 -400 -400 0 2 -23
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 "5 5 5 5" 4 5 5 5 5 2 5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 "50 1000" 2 -61 -20 30 49 1000 -40 50 -59 10 30
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 "243" 1 1 2 3 243 -400 -400 0 -400 243
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 "5 5 5" 3 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 "6 7 8" 3 1 2 6 7 4 8 4
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 "9 10 30 50" 4 10 -20 30 9 -21 -40 50 -60 -60
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 "3 3 50 243 244" 5 1 2 3 244 3 2 -399 0 243 -400 -400 50
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 "30 50" 2 10 -20 30 -40 50 -60 -40 -40
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 "50 50 242" 3 10 -20 30 -59 -40 50 242 50 50
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 "5 5 5 99" 4 5 5 5 5 99 5 5 5 -5 -5 -5 -5 -5 5 -5
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 "999 999" 2 999 999 -20
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 "-40 -40 -5 10 50" 5 10 -5 50 -60 -40 -59 -40
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 "30 243 243 999" 4 1 2 3 -23 30 -400 -400 243 999 243
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 "0 1 3 1000 1000" 5 3 0 0 1 -1 1000 -1000 -1 1000 -1000
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 "50 50 242" 3 10 -20 30 -59 50 242 50
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 "-1 0 0 0 1 1000 1000" 7 0 -400 0 0 1 -1 1000 -1000 1000 -1000 -1
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 "-40 -5 50" 3 -5 50 -60 -40 -40
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 "5 5 5 5 5" 5 5 5 5 5 2 5 5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 "-100 -100 100 100 100 100 100" 7 100 -100 100 -100 100 -100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 "10 30 50" 3 10 -21 30 -40 50 -60
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 "999" 1 10 -40 -20 30 999 -40 50 -59 10
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 "50" 1 10 -20 30 -40 50
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 "-999 1000" 2 1000 -999 -1000 -1000
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 "-19 10 30 50" 4 10 -19 30 -20 50 -60 -60
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 "-23 1 2 3 8 243 1000" 7 1000 1 2 3 -23 243 8 -400 -400
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 "30 50" 2 10 -20 30 -40 50 -61 -40
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 "5 5" 2 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 5 -5
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 "-22 1 1 2 3 243" 6 1 2 3 -22 243 -400 -400 1
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 "5 5 998" 3 5 5 5 5 5 5 5 5 5 5 1 998 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 "243 1000" 2 -20 30 1000 50 9 243 10 30 -59
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 "0 1 2 3 99 243" 6 1 2 3 -23 243 99 -22 -400 -400 0 -400 -23
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 "-40 -20 10 30 50" 5 10 -20 30 -40 50 -60
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 "5 5 5 5 6" 5 5 5 5 5 2 5 5 5 5 5 -5 -5 -5 6 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 "5 5 5 6" 4 5 5 5 5 5 5 5 6 5 5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 "50" 1 -20 30 -40 50 10
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 "0 1 2 3 3 243" 6 1 2 3 -23 243 -400 -400 3 0
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 "-1000 -401 -1 0 1 101 1000" 7 -401 101 0 1 -1 1000 -1000
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 "5 5 5 5" 4 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -6
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 "50 50 242" 3 10 -20 -59 -40 50 242 50
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 "999" 1 999 -21
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 "49 50 1000" 3 -61 -20 30 49 1000 -40 50 -59 10 30
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 "999" 1 999 -20 998 999
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 "5 5 5 5 5 5 5 5" 8 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -6
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 "6 7 8" 3 5 2 5 6 7 4 8 4
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 "5 5 998" 3 5 5 5 5 5 5 5 5 5 998 -5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 "5 5 5 5" 4 5 5 5 2 5 5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 "30 50 50" 3 10 -20 30 -40 50 -60 50 10
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 "-40 10 30 50" 4 10 30 -41 50 -60 -40
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 "30 100 100 100 100" 5 100 -100 100 30 -399 -100 100 -100 100 -100 30
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 "5 5 6" 3 5 5 5 5 5 6 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 "30 30 50" 3 10 -20 30 -41 -40 30 50 -60
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 "1000 1000" 2 1000 -1000 -999 1000
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 "243 243" 2 1 2 3 -23 243 -400 243 0 243 -400
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 "243 243" 2 1 2 3 -23 243 -400 243 0 243 -400 -23
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 "-5 0" 2 -5 0
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 "" 0 1 2 3 -23 243 8 -400 0 -401
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 "243" 1 1 2 3 -23 243 8 -400 0 -400
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 "6 7 8" 3 5 2 5 6 7 4 -1 8 4
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 "30 30" 2 10 -20 30 -40 1 -60 -59 -40 -40 30
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 "-400 -400 0 1 2 3 243 1000" 8 1 2 3 1000 243 -400 -400 0
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 "100 243 243" 3 100 -401 2 -23 243 -400 0 243 -400 -23
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 "10 30 51" 3 10 -5 51 30 -40 -59 -40
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 "5 5 5 5 5 5 5" 7 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -6
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 "999" 1 10 -40 -20 30 999 -40 50 50 10
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 "7 7 8" 3 2 5 7 4 8 4 7
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 "-59 -40 -40 -5 10 50" 6 10 -5 50 -60 -40 -59 -40
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 "243" 1 2 3 -23 -400 0 243 3
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 "" 0 -400 0
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 "10 30 50 50" 4 10 -20 30 -20 50 -60 -60 50
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 "-19 -4 10 30" 4 10 -19 30 -20 -4 -60 -60
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 "30 50" 2 10 30 -40 50 -60 -40 -60
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 "10 50" 2 10 -20 -40 50 -60
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 "5 5 5 5 5 5 5 5 5" 9 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 "10" 1 -1000 10 -1000
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 "999" 1 1 2 3 999 243 -400 -400 0 0 243 7 -400 2
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 "7 8 8" 3 2 5 7 4 8 8 4 4
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 "2 3 243 243" 4 1 2 3 -23 243 -400 -400 0 243
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 "" 0 10 -40 -20 30 999 -40 50 50 10
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 "30 50 244" 3 10 -20 244 30 -40 50 -61 -40
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 "1 2 3 243 243" 5 1 2 3 243 -400 -400 0 243 -1
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 "5 5 5 5" 4 5 5 5 5 2 5 5 5 5 5 -5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 "10 10 29 30" 4 10 -20 30 -40 29 -60 10 10
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 "-1000 -1 0 0 3 1000 1000" 7 3 0 0 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 "5 5 5 100 243" 5 5 100 5 5 2 5 5 243 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 "" 0 10 -20 30 -40 50 -59 10
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 "999" 1 1 3 999 243 -400 -400 0 243 244 998 7 -400
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 "-20 10 30 50" 4 10 -20 30 -60 -40 -39 50 -60 -60
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 "100 243 243" 3 100 2 3 -23 243 -400 0 243 -400 5
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 "-1 0 0 3 1000 1000 1000" 7 3 0 0 -1 1000 -1000 1000 -1000 1000
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 "5 5 5" 3 5 5 5 5 2 5 5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 "5 5 5 5" 4 5 5 5 5 5 5 4 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 "-4 0 2 3 3 243 1000" 7 -4 2 3 1000 243 -400 -400 0 3
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 "-20 30 50" 3 -100 30 -40 50 -60 -40 -20 -100
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 "7 8" 2 2 5 6 7 4 8 4 2
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 "4" 1 4
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 "30 51" 2 10 -20 30 -40 51 10 -40
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 "4 7 8" 3 2 7 4 8 4
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 "5 5 5 5 5 5 5 5" 8 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 "243 243" 2 1 2 3 243 3 -400 -400 0 243 -400 242 -400 1
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 "5 5 5 5 5 5" 6 5 5 5 5 5 5 5 -5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 "-60 -40 -40 10 30 50" 6 10 30 -40 50 -60 -40
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 "-400 -23 0 1 3 3 243" 7 3 3 -23 243 -400 -400 0 1
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 "243 243" 2 1 2 3 -23 243 3 -400 -1 -400 0 243 -400
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 "243 243" 2 1 2 3 243 -400 -400 243 -400
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 "5 5 5 5 5 5 5 100 243" 9 5 100 5 5 2 5 -4 5 -40 243 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 "50" 1 10 30 -40 50 -60 50
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 "7 8 100" 3 2 5 7 4 100 8 4
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 "30 50" 2 -21 10 -20 30 -40 50 -60 -40
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 "5 5 5 5 5 5" 6 5 5 5 5 2 5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 "1 2 3 243" 4 2 3 -23 243 -400 -400 1
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 "0 0 1 1 3 1000 1000" 7 3 0 0 1 -1 1000 -1000 1000 -1000 -1 1
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 "-1 5 5 5 5 5 5 5" 8 5 -1 5 5 -22 5 5 5 5 -5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 "2 3 243" 3 1 2 3 -23 243 -400 0
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 "7 8 100" 3 2 5 -60 6 7 4 100 8 4
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 "10 10 30 100" 4 10 -19 30 -20 100 -4 -60 -60 10
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 "" 0 -1 0 -1
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 "-5 10 50" 3 10 -5 50 -60 -399 -40
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 "0 1 1 100 1000 1000" 6 100 1 0 1 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 "30 50 244" 3 10 -20 244 30 50 -40 -40
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 "5 5 5 5 5 5 5 5" 8 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 "10 30 50" 3 10 30 -40 -61 50 -60 -1 -40 -60
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 "6 10 30 50" 4 10 -20 6 30 -40 50 -60
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 "243 243" 2 30 1 2 3 -23 243 -400 -400 0 29 243 -400
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 "30 49 50 50" 4 10 -20 30 50 -60 49 5 -21 50
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 "5 5 5 5" 4 5 5 5 5 5 2 5 5 5 5 5 -5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 "50" 1 10 30 -40 49 50 -40 50
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 "1000 1000" 2 1000 -1000 -999 1000 -999
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 "-40 5 10 30 50" 5 10 5 30 -40 50 -60
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 "1000" 1 1000 -999 -1000 -1000
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 "30 50" 2 10 -20 6 30 -40 50 -60
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 "10 30" 2 10 -40 -20 30 -40 10 10
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 "243 243" 2 2 3 -23 243 243 -400 0
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 "1 10 30" 3 10 -20 30 -40 1 -60 -40 -40
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 "-400 -22 1 1 2 3 243" 7 1 2 3 -22 243 -400 -400 1
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 "999" 1 998 999 -21
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 "5 5 5 5 5 7" 6 5 5 5 4 5 5 5 5 5 5 -5 7 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 "243 243" 2 1 2 -23 243 3 -400 -400 0 243 -400 243
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 "-40 -5 10 50" 4 10 -5 50 -60 -40 -40
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 "3 8 243 1000" 4 1000 1 2 3 -23 243 8 -400 -400
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 "3 243 243" 3 1 2 3 243 3 -400 -400 0 243 -400 -400
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 "5 5 5 5" 4 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 "-400 -400 -23 0 1 2 3" 7 2 3 -23 -400 -400 0 1
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 "-1 5 5 5 5 5 5 5" 8 5 -1 5 5 -22 5 5 5 5 -5 -4 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 "10 30 30 50" 4 10 -20 30 -40 30 50 -60
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 "30" 1 10 -20 30 -40 1 -60 -40 -40 -40
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 "30 50 50" 3 4 -20 30 -40 50 -60 50 10
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 "1 2 3 243" 4 1 2 3 -23 243 -400 -400 0
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 "243 243" 2 1 2 3 243 -400 -400 0 1 -400 243 -400
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 "" 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 "243 243 243" 3 1 2 3 243 3 -400 -400 0 243 -400 -400 3 243
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 "50 1000" 2 29 10 30 -20 30 1000 -40 50 -59 10
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 "29 50" 2 10 -20 29 -40 -60 50
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 "5 5 5 5 5 5 5 5 5 5 5" 11 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 "1000 1000" 2 100 1 0 0 1 -1 1000 -1000 1000
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 "5 5 5 5 30" 5 5 5 5 4 5 5 5 5 -1000 5 30 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 "" 0 0 1 0 0
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 "243" 1 2 3 -23 243 -400 -400 0 1
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 "30 50 244" 3 10 -20 244 30 -40 -62 50 -61 -40
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 "30 50 51" 3 30 -40 50 -60 51
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 "0 1 2 2 3 243 1000" 7 1 2 3 1000 243 -400 -400 0 2
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 "-23 1 2 3 8 243 1000" 7 1000 1 2 3 -23 243 8 -400
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 "100 243 243" 3 100 3 5 3 -23 243 -400 0 243 -400 -23
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 "1 3 1000 1000" 4 3 0 0 1 -1 1000 -1000 -1 1000 -1000
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 "5 5 5 5" 4 5 5 5 2 5 5 5 5 5 -5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 "30 50 51" 3 10 -20 30 -40 50 -60 51
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 "30 50" 2 -6 10 -20 30 -59 -40 50 -59 30
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 "3 243" 2 1 2 3 -23 243 -400 0 -400 -23
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 "10 30 50" 3 10 30 -41 50 -60 -40
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 "30 50 50" 3 4 11 -20 30 -40 50 -60 50 10
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 "-5 -5 5 5 5 5 5 5 5 5 5" 11 5 5 5 5 5 5 5 5 -5 -5 -5 -5 5 -5
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 "5 5 5 5 5" 5 5 5 5 5 5 2 5 5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 "-22 0 1 2 3 99 243" 7 1 2 3 -23 243 99 -22 -400 -400 0 -400 -23
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 "243" 1 1 2 3 243 -400 -400 0 -400
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 "" 0 1 2 -20 4 243 -400 -400 0 243 -400
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 "9 30" 2 9 -20 30 -40 -59
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 "-99" 1 -99 -1000 -1000 -1000
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 "1000" 1 10 -20 30 1000 -40 50 243 10
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 "5 5 5 5" 4 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 "-20 10 30 50" 4 10 -20 30 -40 50 -60 -20 -60
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 "999" 1 999 3
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 "3 243 243" 3 1 2 3 -23 243 3 -400 -1 -400 0 243 -400
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 "-5 50 51" 3 -5 50 -60 51 -40 -40
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 "999" 1 10 -40 -20 30 999 50 50 10
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 "243" 1 2 3 -23 243 8 -400 0 -400
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 "10 10 30 51" 4 10 -20 30 -40 51 10 -40
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 "1000 1000" 2 10 -20 30 1000 -40 50 -59 10 1000
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 "5 5 5 5 5 7" 6 5 5 5 5 4 5 5 5 5 5 5 -5 7 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 "" 0 5 5 5 5 5 5 5 6 5 5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 "50 1000" 2 -61 -20 30 1000 -40 50 -59 10 30 30
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 "50 51" 2 30 -40 50 -60 51
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 "6 100 243" 3 100 2 3 6 0 243 -400 -23 -23
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 "-23 0 1 3 243" 5 1 3 -23 243 -399 -400 -400 0 -23
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 "6 8 10" 3 2 10 6 4 8 4
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 "30 50 51" 3 10 -20 6 30 -40 51 50 -60
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 "50 1000" 2 -61 -20 30 49 1000 -40 50 -59 30
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 "244 1000" 2 1000 -21 244 -1000 -1000
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 "2 3 243" 3 1 2 3 -23 243 -400 -400 0 -23
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 "100 243 243" 3 100 2 1 3 -23 243 -400 0 243 -400 -23
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 "-1 0 1 3 1000 1000" 6 3 0 1 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 "-19 999" 2 -19 999 -20 -1000 -1000
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 "-20 10 30 50 50" 5 10 -20 30 -59 50 -60 50
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 "5 5 5 5 5" 5 5 5 5 2 5 5 5 5 -5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 "4 7 100" 3 2 7 4 100 4
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 "" 0 1 -19 2 -23 243 -400 -400 0 -400
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 "-1000 -1 0 0 3 1000 1000 1000" 8 3 0 0 -1 1000 -1000 1000 -1000 1000
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 "30 50" 2 10 -20 30 -20 -40 50 -61 -40
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 "-10 -5" 2 -5 -10 -15
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 "30" 1 10 20 30
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 "7 10" 2 5 10 5 7
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 "" 0 1 2 3
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 "" 0 -1 0 1
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 "5 5" 2 5 5 5 5
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 "-2 -1" 2 -3 -4 -1 -2
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 "999 1000" 2 -1000 1000 -999 999
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 "-5" 1 -5 -10 -15
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 "1000" 1 1000 -1000
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 "6 8 243" 3 4 2 5 6 243 4 8 4
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 "100 100 100 100 100" 5 100 -100 100 -100 100 -100 100 -100 100 -100 -100
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 "-1 80" 2 80 -1
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 "" 0 -1000
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 "-100 100 100 100 100 100" 6 100 -100 100 -100 100 -100 100 -100 100 -100 -100
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 "999 1000" 2 1000 999 -999
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 "5 6 7" 3 2 4 2 5 6 7 4 4
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 "6 7 8" 3 4 2 5 6 7 4 8 4 4
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 "-20 10 30 50" 4 10 -20 30 -40 50
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 "80 243" 2 1 2 80 3 -23 243 -400 -400 0
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 "6 8 243" 3 2 5 6 243 4 8 4
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 "-40 10 30" 3 10 30 -40 -60
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 "6 8 243" 3 -100 2 5 6 243 4 8 4
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 "-5 100 100 100 100" 5 -100 100 -100 100 -100 100 -100 100 -5
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 "80 100 100 100 100 100" 6 100 80 -100 100 -100 100 -100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 "-5 100 100 100 100" 5 -100 100 -100 100 -5 100 -100 100 -5
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 "7 8" 2 4 2 5 6 7 4 8 4 4
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 "80 80" 2 80 -1 80
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 "-5 30 100 100 100 100" 6 -100 100 -100 100 -5 100 -100 30 100 -5
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 "999 1000" 2 1000 999
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 "5 5 5 5 5 5 5 5 6" 9 6 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 "5 5 5 5 5 5 5 5 6" 9 6 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 "10 30 50" 3 10 -20 30 9 50 -60
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 "30 49 50" 3 10 49 -20 30 -40 50 -60
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 "5 6 8 243" 4 4 2 5 6 243 4 8 4
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 "-1000 -1 0 0 0 1 1000 1000" 8 0 0 0 1 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 "80 80" 2 80 -1 6 80
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 "9 10 30 49" 4 10 -20 30 9 49 -60
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 "-5 100 100 100 100" 5 -100 100 -100 100 -5 100 -100 100 -5 -5
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 "6 80" 2 -60 -1 6 80
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 "10 10 30 50" 4 10 -1000 -20 30 -40 50 10
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 "100 100 100 100 100" 5 100 80 -100 100 -100 100 -100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 "10 80" 2 -60 10 -1 6 80
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 "80 100 100 100 100 100" 6 100 80 -100 100 -100 100 -100 100 -100 100 0
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 "7 8" 2 4 2 5 6 7 4 8 4 4 4
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 "6 7 8" 3 4 2 5 6 7 4 8 4 4 5
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 "100 100 100 100 999" 5 -100 100 -100 100 -5 100 -100 100 999
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 "80 80" 2 80 -40 -1 80
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 "0 80 100 100 100 100 100" 7 100 80 -100 100 -100 100 -100 100 -100 100 0
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 "7 8 9" 3 4 2 5 6 7 9 4 8 4 4
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 "80 81" 2 80 -1 6 80 81 -2
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 "-1 80" 2 80 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 "80 80" 2 80 -1 6 80 80
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 "1 30 100 100 100 101" 6 -100 100 -100 100 -5 1 101 -100 30 100 -5
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 "100 100 100 100" 4 -100 100 -100 100 -5 100 -100 100 -5 -5
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 "80 80" 2 80 -1 80 6 80 80
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 "1000" 1 1000 49
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 "7 8" 2 3 3 5 6 7 4 8 4 4 4
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 "30 49 50" 3 10 49 -20 30 -40 50
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 "-1000 -1000 -1 0 0 1 1000 1000" 8 0 -1000 0 1 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 "6 7 8" 3 4 2 5 6 7 4 8 4 4 5 5
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 "-999 999 1000" 3 1000 999 -999
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 "5 5" 2 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 "5 6 7" 3 2 4 2 5 6 7 4 4 4 4
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 "30 49 50" 3 9 49 -20 30 -40 50
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 "7 8" 2 4 2 5 6 7 4 8 4 4 4 4
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 "7 8" 2 4 2 5 6 7 4 8 4 4 5 5 4
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 "-1000 -1 -1 0 1 4 1000 1000" 8 -1 -1000 0 4 1 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 "10 80" 2 8 -60 10 -1 6 10 80
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 "-1" 1 -1
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 "5 5 5" 3 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 "30 50 1000" 3 10 -20 30 1000 50 -60
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 "81" 1 80 -1 6 80 81 -2
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 "0 0 0 0 1 1000 1000" 7 0 0 0 1 -1 1000 -1000 1000 -1000 0
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 "-1 -1 0 1 4 5 1000 1000" 8 -1 -1000 0 5 4 1 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 "6 8 243" 3 -100 2 5 6 243 8 4
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 "100 100 100 100" 4 -100 100 -100 100 -5 100 -100 100 -5 -5 100
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 "11 30 49 50" 4 11 49 -20 30 -40 50 -60
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 "7 8" 2 3 3 5 6 7 4 8 4 4
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 "-1 -1 80" 3 80 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 "10 80" 2 8 -60 -1 6 10 80
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 "-100 -5 100 100 100 100" 6 -100 100 -100 100 -100 100 -100 100 -5
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 "-20 10 30 30 49" 5 10 -20 30 30 49 -60
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 "-100 100 100 100 100" 5 -100 100 -100 100 -100 100 -100 100
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 "-1 -1 -1 80" 4 80 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 "5 8" 2 4 2 5 5 4 8 4 4 5 5 4
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 "5 6 8 242" 4 4 2 5 6 242 4 8 4
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 "6 7 8" 3 4 2 5 6 7 5 8 -400 4 4
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 "100 100 100 100" 4 -100 100 -1 -100 100 -5 100 -100 100 -5 -5 100
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 "7 8" 2 4 2 5 6 7 5 8 -400 4 4
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 "-5 100 100 100 101" 5 -100 100 -100 101 -5 100 -100 -60 100 -5
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 "5 6 7" 3 2 4 2 5 6 7 5 4
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 "" 0 -1
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 "10 80" 2 7 8 -60 -1 6 10 80
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 "30 50 50 51" 4 -20 51 30 -40 50 -60 50 30
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 "80 101" 2 7 8 101 -60 -1 6 80
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 "5 5" 2 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 "6 7" 2 2 4 2 5 6 7 4 4
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 "-1 -1 80" 3 80 -1 -1
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 "-1 79 80" 3 79 80 -1 -1
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 "-1" 1 -1 -1
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 "5 6 7 8" 4 4 2 5 6 7 4 8 4 4
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 "10 10 30 50" 4 10 -1000 -20 30 50 10
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 "-5 5 5 5 5 5 5 5 5 5" 10 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 "6 8 243" 3 -100 2 5 6 3 243 4 8 4
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 "-5 -5 100 100 100 101" 6 -100 100 -100 101 -5 100 -100 -60 100 -5
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 "-5 100 100 100 101" 5 -100 100 -100 101 -5 100 -100 100 -5
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 "80 81" 2 80 -1 6 80 81 -1 -2
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 "1000" 1 1000 -1000 1000
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 "10 10 80" 3 8 -60 10 -1 6 10 80
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 "100 100 100 100" 4 -100 100 -1 -100 100 -5 100 -100 100 -5 -6 100
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 "10 10 30 50" 4 10 -1000 -20 30 -40 50 10 10
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 "100 100 100 100 100" 5 100 80 -100 100 -100 100 -100 100 -100 100 -100 100
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 "-5 30 100 100 100 100" 6 -100 100 -101 100 -5 100 -100 30 100 -5
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 "10 10 79" 3 8 -60 10 -1 6 10 79
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 "49 50 999" 3 999 9 49 -20 30 -40 50
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 "-100 100 100 100 100" 5 -100 100 -100 100 -100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 "5 5 5 5 5 5 5 6 999" 9 6 5 5 5 5 5 999 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 "100 100 100 100" 4 -99 99 100 -1 -100 100 -5 100 -100 100 -5 -6 100
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 "80 100 100 100 100 100" 6 100 80 -100 100 -100 100 -99 -100 100 -100 100 0
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 "1" 1 1 0 0
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 "99 100 100 100 999" 5 -100 100 -100 100 -5 100 -100 99 999
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 "100 100 100 100 242" 5 100 80 -100 242 -100 100 -100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 "5 5 5" 3 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 "80 101" 2 7 8 101 -60 -1 6 80 6
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 "0 80 100 100 100 100" 6 100 80 -100 100 -100 100 -99 -100 -100 100 0
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 "80 80 243" 3 80 243 -1 6 80
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 "49 50 999" 3 999 9 49 -20 29 49 -40 50
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 "5 5 5 5 5 5 5 6 8" 9 6 5 5 5 8 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 "5 5 5 5 5 5 5 6 999" 9 6 5 5 5 5 5 999 5 5 5 5 -5 -5 -5 -5 -5 5 5
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 "-5 100 100 100 100 100" 6 -100 100 -100 100 -100 100 -100 100 -5 100
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 "8" 1 4 5 6 7 4 8 4 4
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 "-1 80" 2 80 -2 -1
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 "8 8" 2 4 2 5 6 7 4 8 4 4 4 8
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 "6 7" 2 2 4 2 5 6 7 4 4 6
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 "" 0 81 -1000
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 "81" 1 80 -101 -1 6 -60 80 81 -2
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 "80 81" 2 80 -1 6 80 81 79 -1 -2
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 "7 8" 2 3 3 5 6 7 4 8 5 4 4 4
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 "81" 1 80 -1 6 80 81 79 -1 -2
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 "80" 1 80 -1 6 80 80
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 "30 49 50" 3 10 49 -20 30 -40 -20 50
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 "5 6 7" 3 2 5 2 5 6 7 5 4
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 "100 100 100 100" 4 -100 100 -100 100 -5 100 -101 100 -5 -5
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 "5 5 5 6" 4 5 5 6 5 5 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 "80 81" 2 80 6 80 81 -1 -2
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 "80 81" 2 80 -1 6 80 81 -2 -2
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 "-100 -5 100 100 100 100 100" 7 -100 100 -100 100 -100 100 -100 100 -5 100
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 "1" 1 1 0 0 1
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 "81" 1 80 -101 -1 6 -60 80 81 -2 80
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 "7 8" 2 3 3 5 6 7 5 8 4 4 4
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 "5 5 5 5 5 5 5 6 50" 9 6 5 5 5 50 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 "-5 5 5 5 5 5 5 5 5 5" 10 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 "-5 5 5 5 5 5 5 5 5 5" 10 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 "81" 1 -1 80 -101 -1 6 -60 80 81 -2 80
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 "49 50 999" 3 999 9 49 -20 30 50 -40
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 "5 5 5 5 5 5 5 5 6" 9 6 5 5 5 -400 4 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 "-5 30 100 100 100 100" 6 -1000 -100 100 -100 100 -5 100 -100 30 100 -5
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 "0" 1 -5 0 -5
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 "10 30 49" 3 10 49 -20 30 -40 -60
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 "100 100 100" 3 -100 100 -1 -100 100 -5 100 -100 100 -5 -5
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 "10" 1 1 10 0 1
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 "8 243" 2 -100 2 5 6 243 4 8 4
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 "5 5 5" 3 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 "101" 1 7 8 101 -60 -1 6 80
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 "-1 0 0 0 0 1 1000 1000" 8 0 0 0 1 -1 1000 -1000 1000 -1000 0
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 "5 6 8 243" 4 -100 2 5 6 243 4 8 4
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 "8 81" 2 4 2 5 81 6 7 4 8 4 4 4 8
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 "80 101" 2 7 8 101 -60 -1 6 80 6 7
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 "5 6 7" 3 2 4 2 5 6 7 4 4 4 4 4
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 "6 7 8" 3 4 2 5 6 7 4 8 4 4 4
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 "10 10 80" 3 8 -60 10 -1 6 -1 10 80
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 "4 4 4 4 4 5 6 7 8" 9 4 2 5 6 7 4 8 4 4 4
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 "5 6 7 8" 4 4 2 5 6 7 5 8 -400 4 4 5
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 "7 8" 2 3 3 5 6 7 4 8 4 4 4 5
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 "5 5 5 5 5 5 5 6 8" 9 6 5 5 5 8 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 "81" 1 80 29 6 81 -2
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 "30 49 50" 3 -40 9 49 -20 30 -40 50
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 "10 80" 2 7 -60 -1 6 10 80
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 "8 243 244" 3 -100 2 5 6 244 3 243 4 8 4 4
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 "6 7 51" 3 4 51 4 2 5 6 7 4 4 4 4 4
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 "10 30 30 30 49" 5 10 -20 30 30 49 -60 30
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 "0 80 100 100 100 100" 6 100 80 -100 100 -100 100 -99 -100 -1 -100 100 0
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 "100 100 100 100 100" 5 -100 100 -100 100 -5 100 -100 100 -5 -5 100
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 "-5" 1 -5
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 "100 100 100 999" 4 -100 100 -100 100 -5 100 3 -100 100 999
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 "6 7 8" 3 4 -2 5 6 7 4 8 4 4 5
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 "-1 6 79 80 80 81" 6 80 -1 6 80 81 79 -1 -2
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 "" 0 82 -6
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 "80 100 100 100 100 100" 6 100 80 -100 100 -100 100 -99 -100 -99 100 -100 100 0
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 "-100 -99 -99 0 80 100 100 100 100 100" 10 100 80 -100 100 -100 100 -99 -100 -99 100 -100 100 0
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 "100 100 100 100 100" 5 100 80 -100 -5 100 -100 100 -100 100 -100 100 -100 100
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 "5 5 5 5 5 5 5 6 999" 9 6 5 5 5 5 5 999 5 5 -101 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 "100 100 100 100 999" 5 -100 100 -100 100 -5 100 -100 100 999 100
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 "10 30 30 30 49" 5 10 -19 30 30 49 -60 30
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 "81" 1 80 6 80 81 79 -1 -2
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 "" 0 -5 0 -5
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 "10" 1 2 10 0 1
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 "4 5 6 7 8 8" 6 4 2 5 6 7 4 8 4 4 4 8
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 "-100 80 100 100 100 100 100" 7 100 80 -100 100 -100 100 -100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 "100 100 100 100 999" 5 -100 100 -1 -4 -100 100 -5 100 999 100 -5 -5 100
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 "3 243" 2 1 2 3 -23 243 -400 -400 0 3
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 "6 8 8 242" 4 4 2 5 6 242 4 8 4 8
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 "5 6 8" 3 4 -2 5 6 4 8 4 4 5
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 "100 100 100 101 999" 5 100 -100 100 -5 101 -100 100 999 100
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 "81" 1 80 -1 6 80 81 78 -1 -2
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 "6 8 30" 3 4 -2 5 30 6 4 8 4 4 5
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 "243 243" 2 243 2 5 6 7 4 8 4 243 4 4
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 "100 100 100 100 100" 5 100 5 -100 -5 100 -100 100 -100 100 -100 100 -100 100
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 "7 51 101" 3 4 51 4 2 5 6 7 4 4 101 4 4
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 "80 82" 2 80 80 -40 -1 82
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 "30 100 100 100 100" 5 -1000 -100 100 -100 100 -5 100 -100 30 100 -5
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 "7 8" 2 3 3 6 7 4 8 4 4 4
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 "-100 80 100 100 100 100 100" 7 100 80 -100 100 -100 -100 100 100 100 -100
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 "7 8" 2 3 3 6 7 8 4 4 4
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 "100 100 100 999" 4 -100 100 -101 -100 100 -5 100 3 -100 100 999
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 "5 5 5" 3 5 5 5 5 5 5 5 5 5 -5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 "100 100 100 100 100 999" 6 100 80 -100 100 -100 100 -100 999 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 "49 50 999" 3 999 -60 9 49 -20 30 -40 50
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 "5 80 100 100 100 100" 6 100 80 -100 5 -100 100 -100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 "" 0 80 -1 6 80 81 -2
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 "5 8" 2 4 5 2 5 5 4 8 4 4 5 5 4 5
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 "-1 0 0 0 1 1 1000 1000" 8 0 0 0 1 -1 1000 -1000 1000 -1000 1
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 "5 5 5 5 5 5 5 5 5 5" 10 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 "6 7" 2 4 2 6 7 4 4 4
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 "2 4 4 4 4 5 6 7 8" 9 2 5 6 7 4 8 4 4 4
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 "4 4 4 4 4 5 6 7 8" 9 4 4 2 5 6 7 4 8 4 4 4
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 "80" 1 80 -1 6 80 80 80
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 "30 49 50" 3 49 -20 30 -40 50 -60
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 "" 0 1000 49
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 "100 100 100 100 100" 5 100 -100 100 -100 100 -100 100 -100 100 -100 100
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 "10" 1 2 10 10 0 1
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 "6 8 9" 3 4 2 5 6 9 4 8 4 4
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 "-1 79 80" 3 79 80 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 "30 30 49" 3 10 -20 30 30 49 -60 -20
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 "-5 100 100 100 100" 5 -100 100 -100 100 -5 100 -100 100 -5 -100
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 "30 51 100 100 100 100" 6 51 100 -100 100 -5 100 -100 30 100 -5
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 "7 8" 2 3 3 5 6 7 4 8 6 4 4
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 "10 10 79" 3 8 -60 10 -1 10 79
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 "10 51" 2 2 51 10 0 1
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 "80 80 81" 3 80 -1 6 80 81 -1 -2
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 "80 82" 2 -999 80 80 -40 -1 82
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 "" 0 -5 -5
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 "" 0 -100 100 -100 100 -5 100 -101 100 -5 -5 100
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 "80 81" 2 80 -1 6 80 81 78 -1 -2
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 "8 243" 2 3 243 3 5 6 7 5 8 4 4 4
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 "100 100 100 100" 4 4 -100 100 -100 100 -5 100 -100 30 100 -5 -100
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 "6 7 8" 3 4 5 6 7 5 8 5 -400 4 4 4
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 "100 100 100 999" 4 -100 100 -101 -100 100 -5 100 3 -100 79 999
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 "-1 80 81" 3 80 -1 81 -1 -1
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 "100 100 100 100 100 100" 6 100 5 -100 -5 100 -100 100 -100 100 -100 100 -100 100
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 "2 4 4 4 4 5 5 5 6 7 8" 11 4 2 5 6 7 4 8 4 4 5 5
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 "80 243" 2 1 2 80 3 -23 243 -400 -400 0 1
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 "100 100 101 999 999" 5 -100 100 -100 100 101 -5 100 -100 99 999 999
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 "5 6 8 243" 4 -100 2 5 6 3 243 4 8 4
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 "30 49 50" 3 10 49 30 -40 50 30
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 "100 100 100" 3 -100 100 -100 100 -5 100 -100 100 -5 -5
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 "7 8 29" 3 4 2 5 6 7 4 8 4 4 29 2
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 "100 100 100 100" 4 -100 100 -100 100 -5 99 100 -100 100 -5 -5
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 "30 30 50 51" 4 -20 51 30 -40 -60 50 30
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 "5 5 5 5 5 5 6 999" 8 6 5 5 5 5 5 999 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 "5 5 5" 3 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 5 5
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 "-1 -1" 2 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 "100 101 101 101" 4 -100 101 101 -100 100 -100 101 -5 100 -100 -60 100 -5
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 "0" 1 -5 -5 0 -5
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 "80 81" 2 80 -1 7 80 81 79 -1 -2
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 "5 5 6 7 8" 5 4 2 5 6 7 4 8 4 4 5 5
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 "100 100 999 999" 4 -100 100 -101 -100 100 -5 100 3 -100 79 999 999
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 "5 6 7 8" 4 3 3 5 6 7 4 8 5 4 4 4
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 "-1 6 8 10 10 80" 6 8 -60 10 -1 6 10 80
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 "-1 -1 -1" 3 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 "-5 30 100 100 100 100" 6 -1000 -100 100 -100 100 -5 100 -100 30 100 -5 -5
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 "4 5 6 7 51" 5 4 51 4 2 5 6 7 4 4 4 4 4
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 "99 100 100 100 999" 5 -100 100 -100 100 100 -100 99 999
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 "2 3 243" 3 2 3 -23 243 -400 -400 0
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 "-20 30 30 50" 4 -20 30 -40 -60 50 30
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 "5 5 5 101" 4 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 101 -5
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 "-1000 -1 0 0 0 0 1000 1000" 8 0 0 0 -1 1000 -1000 1000 -1000 0
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 "80 243" 2 1 2 80 3 243 -400 -400 0
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 "4 4 4 4 4 5 6 7 8" 9 4 4 2 5 6 7 4 8 4 4 4 4
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 "5 6 8 242" 4 4 5 6 242 4 8 4
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 "100 100 100" 3 -100 100 -1 -100 100 -5 100 -100 100 -5 -6 100
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 "8 29" 2 4 2 5 6 7 4 8 4 4 29 2
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 "-1000 -1000 -1 -1 0 4 1000 1000" 8 -1 -1000 0 4 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 "80 81" 2 80 -1 6 80 81 78 -1
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 "11 30 50" 3 10 -20 11 30 -40 50 -60
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 "100 100 100" 3 -100 100 -100 100 -5 100 -100 30 100 -5 -100
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 "50 50 51" 3 -20 51 30 -40 50 -60 50 -40
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 "5 5 5 5 6" 5 5 5 6 5 -6 5 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 "81 99" 2 4 2 99 81 6 2 4 8 4 4 4 8
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 "5 5 5 5 5 5 5 5 5 51" 10 5 5 5 5 5 5 5 5 5 51 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 "5 6 7" 3 2 4 2 5 6 7 4 4 2
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 "101" 1 7 8 101 101 -60 -1 6 80
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 "80 100 100 100 100 100" 6 100 80 -100 -100 100 -100 100 -100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 "80 100 100 100 100 100" 6 0 100 80 -100 100 -100 100 -99 -100 -99 100 -100 100 0 -99
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 "-5 99 100 100 100" 5 -100 100 -100 99 -5 100 -100 100 -5
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 "-1000 -40" 2 -40 -1000
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 "5 5 5" 3 5 5 5 5 5 5 5 5 5 5 -5 -60 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 "7 8 30" 3 4 2 30 5 6 7 5 8 -400 4 4
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 "4 5 6 7" 4 2 4 2 5 6 7 4 4 4 4 4
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 "-5 5 5 5 5 5 5 5 5 5 5" 11 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 "" 0 1000 -1000
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 "7 8" 2 3 3 5 7 4 8 4 4 4
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 "5 6 8 243" 4 -100 2 5 6 243 4 8 4 4
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 "3 243" 2 1 3 -23 243 -400 -400 0 3 3
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 "4 5 6 8 242" 5 4 2 5 6 242 4 8 4
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 "7 10 80" 3 7 -60 -1 6 10 80
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 "100 100 100 101" 4 -100 100 -100 100 101 -5 100 -101 100 -5 -5
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 "6 7" 2 4 5 6 7 4 4 4
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 "" 0 -1 -1
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 "100 100" 2 -1000 -100 100 -100 100 -5 100 -100 30 100 -5 -5
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 "80 80 81" 3 80 6 80 81 -1 -2
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 "5 6 7" 3 2 4 2 5 6 7 5 4 4 4 4 4
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 "100 100 100" 3 -100 100 -100 100 -5 100 -100 100 -5 -5 100
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 "-5 -5 100 100 100 100" 6 -100 100 -100 100 -5 100 -100 100 -5 -5
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 "100 100" 2 -100 100 -1 -100 100 -5 100 -100 100 -5 -5
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 "1" 1 1 0 0 0
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 "" 0 -6 -5
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 "-5 5 5 5 5 5 5 5 5 5 5" 11 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 "-5 -5 100 100 100 101" 6 -100 100 -100 101 -5 100 -100 -60 100 -5 -100
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 "5 5 5" 3 5 5 5 5 5 5 5 5 5 -5 -5 -5 -5 5
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 "4 4 4 4 5 5 5 6 7 8" 10 4 2 5 6 7 4 8 4 4 5 5
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 "5 5 5 5 6" 5 6 5 5 4 5 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 "0 80 100 100 100 100" 6 100 80 -100 100 -100 100 -99 -100 -100 100 0 -100
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 "4 5 5 6 7" 5 3 3 5 6 7 4 4 5 4 4 4
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 "10" 1 1 10 0 1 0
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 "81" 1 5 80 -1 6 80 81 79 -1 -2
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 "243 243" 2 243 2 5 6 83 7 4 8 4 243 29 4 4
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 "" 0 80 -1 80 -1000
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 "80 80 81" 3 80 6 80 81 -1 -2 -2
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 "0 80 100 100 100 100 100" 7 100 80 -100 100 -100 100 -99 -100 100 -100 100 0
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 "80" 1 80 6 80 80 80
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 "5 5 5" 3 5 5 5 5 5 5 5 5 5 -5 5 -5 -5 -5 4 -5 -5
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 "-5 -5 5 5 5 5 5 5 5 5" 10 5 5 5 5 5 5 5 5 -5 -5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 "80 100 100 100 100 100" 6 100 80 -100 100 -100 100 79 -99 -100 100 -100 100 0
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 "-5 30 100 100 100 100" 6 -1000 -100 100 -100 100 -5 100 -100 30 100 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 "-1 -1 0 0 1 4 1000 1000" 8 -1 -1000 0 4 1 -1 1000 -1000 1000 -1000 0
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 "100" 1 2 10 10 0 100
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 "-2 4 4 4 5 5 6 7 8" 9 -2 5 6 7 4 8 4 4 5
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 "10" 1 1 1 10 0 1
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 "8" 1 3 3 5 6 7 4 8 5 4 4 4
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 "100 100 100 999" 4 -100 100 -101 -100 100 -5 100 3 -100 79 -99 999
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 "100 100 100 999" 4 -100 9 100 -101 -100 100 -5 100 3 -100 -99 999 3
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 "80 81" 2 80 -1 80 6 80 81 80 80
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 "100 100 100 100 100" 5 100 80 100 -100 100 -100 100 -100 100 -100 100
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 "7 8 243" 3 -100 2 7 5 6 243 8 4
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 "30 30 50" 3 -20 30 -40 -60 50 30
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 "9 10 30 49" 4 10 30 9 49 -60
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 "6 7" 2 2 5 2 5 6 7 4 4
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 "-100 -100 100 100 100 100 100" 7 100 -100 100 -100 100 -100 100 -100 100 -100 -100
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 "" 0 80 -1 6 80 80
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 "-100 -100 100 100 100 100" 6 100 -100 -100 100 -100 100 -100 100 -100 -100
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 "7 8 30" 3 4 2 30 5 6 7 5 8 4 4
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 "10 10 30 50" 4 10 -1000 -20 30 -40 50 10 10 10
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 "7 8" 2 3 3 6 7 8 4 4 4 7
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 "-6 100 100 100 100 100" 6 -100 100 -100 100 -100 100 -100 100 -6 100
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 "49" 1 49
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 "8" 1 3 3 6 7 4 8 4 4 4
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 "-1 -1" 2 -23 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 "5 5 5 5 5 5 5 5 5 10" 10 5 5 10 5 5 5 5 5 5 5 -5 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 "8 8" 2 4 2 5 6 7 4 8 4 4 5 5 4 8
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 "1 4 1000 1000" 4 -1 0 4 1 -1 1000 -1000 1000 -1000
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 "80" 1 80 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 "" 0 80 79 -1 6 80 80
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 "999 1000" 2 1000 999 -999 999 -999
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 "5 6 7" 3 2 4 2 5 6 7 5 4 4 4 4 4 4
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 "7 8" 2 3 3 5 6 7 4 8 5 4 4 4 4
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 "100 100 100 100" 4 100 -100 100 -100 100 -100 100 -100 100 -100 100 -100
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 "-20 10 30 49 50" 5 10 49 -20 30 -40 50
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 "0 0 1 1 1000 1000" 6 0 0 0 1 -1 1000 -1000 1000 -1000 1
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 "100 100 101 999 999" 5 -100 100 -100 100 101 -5 100 82 -100 99 999 999 -100
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 "" 0 80 -1 6 80 82
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 "100 100 100 100" 4 -1000 -100 100 -100 100 -5 100 -100 30 100 -5
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 "50 50 999" 3 999 9 49 50 -20 30 -40 50
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 "-60 -40 -20 11 30 49 50" 7 11 49 -20 30 -40 50 -60
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 "-5 -5 5 5 5 5 5 5 5 6" 10 5 5 5 5 5 5 5 -5 -5 -5 6 -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 "100 100 100 100" 4 100 -100 100 -5 100 -100 100 -5
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 "5 7 8" 3 3 3 5 7 4 8 4 4 4
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 "5 6 7 51" 4 4 51 4 2 5 6 7 4 4 4 4 4
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 "30 50" 2 -59 10 -20 30 9 50 -60
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 "80 81" 2 80 -1 6 80 78 81 79 -1 -2 -1
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 "100 100 100 999" 4 -100 100 -101 -100 100 -5 100 3 -100 79 999 -100
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 "" 0 244
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 "49 50 100" 3 49 -20 100 -40 50 -60
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 "-5 99 100 100 100 101" 6 -100 100 -100 101 -5 100 -100 -60 100 99 -5
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 "" 0 5 5 5 5 5 5 5 5 5 5 -5 -5 -5 101 -5
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 "80" 1 80 -1 -2 -1
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 "0" 1 -5 0 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 "-1000 -1 0 0 0 1 1 1000 1000" 9 0 0 0 1 -1 1000 -1000 1000 -1000 1
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
  check 1005 "100 100 100 101 999" 5 100 83 100 -5 101 -100 100 999 100
  [ $? -eq 0 ] && echo "ok 1005 HEP_OK_TOKEN"
  check 1006 "-1 0 0 0 0 0 83 1000 1000" 9 0 0 0 -1 83 1000 -1000 1000 -1000 0 0
  [ $? -eq 0 ] && echo "ok 1006 HEP_OK_TOKEN"
  check 1007 "4 5 7 8" 4 3 3 5 7 4 8 4 4 4
  [ $? -eq 0 ] && echo "ok 1007 HEP_OK_TOKEN"
  check 1008 "-1 80" 2 80 -2 -1 -2
  [ $? -eq 0 ] && echo "ok 1008 HEP_OK_TOKEN"
  check 1009 "3 243" 2 1 -6 3 -23 243 -400 -400 3 3
  [ $? -eq 0 ] && echo "ok 1009 HEP_OK_TOKEN"
  check 1010 "-60 -1 6 8 10 10 80" 7 8 -60 10 -1 6 10 80
  [ $? -eq 0 ] && echo "ok 1010 HEP_OK_TOKEN"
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
