source ./solution.sh

# check CASE EXPECTED [INTEGER...]
# EXPECTED is the empty string when the function must print nothing.
check() {
  local c=$1; shift
  local expected=$1; shift
  local got status
  got=$(prod_signs "$@")
  status=$?
  if (( status != 0 )); then
    printf 'case %s: got exit status %s with output [%s], expected [%s]\n' "$c" "$status" "$got" "$expected"
    exit 1
  fi
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got [%s], expected [%s]\n' "$c" "$got" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 -9 1 2 2 -4
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 0 0 1
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 -10 1 1 1 2 3 -1 1
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $''
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 20 2 4 1 2 -1 -1 9
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 4 -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 -4 -1 1 1 1
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 0 -1 1 1 0
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 9 -1 -2 -2 -4
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 0 -1 0 1 2
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 -10 -2 -2 -2 4
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 0 1 1 1 0
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 24 -3 5 -7 9
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 0 100 10 1 0 -1 -10 -100
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 -16 2 2 2 2 2 2 2 -2
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 0 1 1 1 -1 -1 -1 0
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 0 5 -3 0 4
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 0 -1 0 2 2 2
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 0 -1 0 1 -100 0 2
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 15 -3 5 -7
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 17 -1 -2 -2 -4 -4 -4
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 -21 -1 -2 -2 -4 -4 -4 -4
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 0 -1 0 0 -100 0 2
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 0 0 0
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 18 -1 -3 -2 -4 -4 -4
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 0 0 4 0 -100 0
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 17 -2 -2 9 4
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 -20 2 2 2 2 2 2 4 2 -2
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 0 2 1 1 -1 -1 0
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 0 0 1 0
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 0 2 1 1 0 -1 0
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 5 -1 1 2 -1
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 -24 2 2 2 2 2 2 3 5 2 -2
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 0 0 0 0 -1 1
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 0 -1 0 1
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 0 2 3 1 1 -1 -1 0
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 -232 100 10 1 -1 -10 -100 10
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 -16 2 2 2 2 2 2 -2 2
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 0 9 -1 -7 0 1 9
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 0 1 2 1 1 0 -1 0
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 0 5 -3 0 4 -3
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 0 -2 0 0 -100 0 2
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 18 2 2 2 2 2 2 2 -2 -2
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 -17 -2 -2 9 -4
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 0 1 2 1 1 0
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 -17 -3 -2 -4 -4 -4
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 16 2 2 2 2 2 2 -2 -2
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 0 -1 0 -100 0 2 1
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 17 3 -2 -4 -4 -4
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 0 -1 0 -100 0 -2 1
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 18 2 2 2 2 2 2 -2 -2 2
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 0 2 0 0 -100 0 2 0
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 -26 2 2 2 2 2 2 3 5 2 -2 2
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 0 -1 0 0 -2 1
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 13 -3 -2 -4 -4
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 16 -1 -3 -2 -2 -4 -4
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 0 1 10 1 0 -1 0
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 0 0 1 4 0
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 17 1 1 -1 -1 -2 -1 10
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 0 2 2 2 2 0 2 2 4 2 -2
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 0 1 1 0
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 -27 -3 5 -7 9 -3
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 21 -3 -10 -4 -4
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 33 -3 3 -10 9 -4 -4
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 35 -3 3 -10 10 -4 -5
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 0 -1 0 0 -2 1 0
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 0 4 10 -2 -1 0
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 -26 -3 -1 -2 -2 -4 -4 -4 -4 -2
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 26 2 2 2 -1 2 1 2 3 5 2 -2 2
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 0 0 1 1
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 1 1
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 -6 -1 1 2 2
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 0 -1 0 1 -100 -1 2
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 -20 2 2 2 2 2 2 2 -2 -2 -2
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 0 1 2 1 1 0 -1 0 2
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 28 9 -1 -7 1 1 9
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 0 -4 0 5 -10 83 4
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 0 -2 0 0 -100 0 2 0
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 -14 2 2 2 2 2 2 -2
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 -4 -3 1
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 -31 -3 -10 -4 -4 -10
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 30 -3 -1 -2 -2 -4 -4 -4 -4 -2 -4
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 0 0 1 1 1
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 0 1 1 1 0 -1 0
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 0 3 1 1 -1 -1 0 0
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 -41 -3 3 -10 10 -4 -3 -5 3
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 0 9 -1 -7 0 1 9 0
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 0 -1 0 -100 0 -2 1 0
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 0 1 1 1 -7 0 1
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 0 1 -10 1 1 0 -1 0
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 19 2 2 2 2 2 3 2 -2 -2
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 0 0 -1 -1 0 0
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 96 -3 -10 83
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 0 2 0 -100 0 2 0
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 0 100 1 1 -1 -1 -1 0
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 0 -1 0 1 -100 0 -1 2
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 -233 100 10 1 -1 -10 -100 10 1
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 0 0 0 -2 1 0
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 42 -10 3 -10 10 -4 -5
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 0 -2 0 0 -100 0 2 0 2
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 -18 2 2 2 2 2 4 2 -2
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 0 0 0 0 -1
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 0 9 -1 -7 0 1 1 9
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 0 0 1 4 0 0 1
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 0 -1 0 0 2 1
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 18 4 -7 -7
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 0 1 1 2 -1 -1 0 1
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 -55 1 2 3 4 5 -6 -7 -8 -9 -10
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 55 -1 -2 -3 -4 -5 -6 -7 -8 -9 -10
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 0 0 0 0 0 0 0 -1 -1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 0 1 2 3 0 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 0 1 2 -3 -4 0 5 6 -7 -8 9 10 11 -12 13 14 -15 16 17 -18 -19 -20
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 0 0 0 0 0 0 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 -6 -7
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 0 -1 -2 -3 -4 -5 -6 0
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 0 0 1 2 3 -4 -5 -6 7 8 -9 -10
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 15 1 2 3 -4 -5
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 0 1 2 3 0 -3 6 -1
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 0 0 1 2 3 -4 -5 -6 7 8 -9 -10 -10
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 0 1 2 -3 -4 0 5 6 -7 9 10 11 -12 13 14 -15 16 17 -18 -19 -20 9
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 0 0 1 2 2 3 -4 -5 10 7 8 -9 -10 -10 7
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 0 0 0 0 0 0 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 -6 -7 -6
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 0 0 1 2 2 3 -4 -5 10 7 8 2 -10 -10 7 -10
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 0 0 0 0 0 0 4 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 -6 -7 -6
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 0 0 0 0 0 4 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 -7 -6 7
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 0 0 1 2 2 3 -5 10 7 8 2 -10 -10 7 -10 10
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 0 0 0 0 0 0 3 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 -6 -7 -6
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 0 0 0 0 0 0 13 0 0
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 0 1 2 3 0 0 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 0 0 1 2 2 3 -5 10 7 8 2 -10 7 -10 10
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 45 1 2 3 4 5 -6 -7 -8 -9
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 0 -18 0 0 0 0 0 0 0 -1 1 1 1 1 1 -1
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 0 1 2 3 0 -3 6 -1 1
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 0 1 2 -3 0 5 6 -7 9 10 11 -12 13 14 -15 16 17 -18 -19 -20 9
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 0 2 2 3 0 -3 6 -1
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 -23 1 2 5 -4 -6 -5
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 -56 1 2 3 4 5 -6 -7 -8 -9 -10 1
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 0 1 2 -3 -4 0 5 6 -7 9 -20 10 11 -12 13 14 -15 16 17 -18 -19 -20 9
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 0 1 2 0 5 6 -7 9 10 11 -12 13 14 -15 16 17 -18 -19 -20 9
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 -52 1 2 3 4 5 -6 -7 -8 -9 -7
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 0 0 0 0 0 0 1 2 3 4 -2 -3 -4 5 6 17 -5 -6 -7
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 0 1 2 -9 3 0 -3 -2 -1 1
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 0 -18 0 0 0 0 0 0 -1 1 1 1 1 1 -1
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 0 0 0 0 0 0 1 2 3 3 4 -2 -3 -4 5 6 17 -5 -6 -7
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 0 0 2 2 3 -5 10 7 8 2 -10 7 -10 10 10
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 0 0 2 2 3 -5 10 8 2 -10 7 -10 10 10
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 0 2 3 0 -3 6 -1 2
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 0 1 2 -3 0 5 6 -7 9 11 -12 13 14 -15 16 17 -18 -19 -20 10
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 0 0 0 0 -1 0 1 2 3 4 -1 -7 -2 -3 -4 5 6 7 -6 -7 -6
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 0 1 2 -3 -4 0 5 6 -7 9 10 11 -12 13 14 -15 16 17 -18 -8 -20 9
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 0 1 2 -9 -12 3 0 -3 -2 -1 1
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 0 0 1 2 2 3 -4 -5 10 7 8 -9 -10 -5 -10 7
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 0 0 0 0 0 0 1 2 3 3 4 -2 -3 -4 5 6 17 -5 -6 -7 -2
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 0 0 0 0 0 0 0 -1 1 1 1 1 1 0
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 54 1 2 -9 -13 3 -19 -3 -2 -1 1
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 17 1 2 5 -4 -5
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 0 1 2 -9 -12 1 3 0 -3 -2 -1 1 -5 -12
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 0 -18 0 0 0 0 0 0 -1 1 1 1 1 -1 0
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 0 1 2 -3 -4 0 5 6 -7 -8 9 10 11 -12 13 14 -15 16 17 -18 -19 -20 0
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 0 1 2 -3 0 5 6 -7 8 10 11 -12 13 14 -15 16 17 -19 -20 9
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 0 0 0 0 0 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 -7 -6 7
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 18 1 2 5 -4 -5 1
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 0 1 -9 3 0 -3 -2 17 -1 1
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 53 1 2 -9 -13 3 -19 -2 -2 -1 1
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 -81 1 2 2 3 -4 -5 10 7 8 2 -10 -10 7 -10
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 125 -20 1 2 2 -18 3 -5 10 7 8 2 -10 -10 7 -10 10
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 0 1 2 -9 -12 1 3 0 -2 -1 1 -5 -12 1
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 0 0 0 0 0 0 0 -1 2 1 1 1 1 0 0 0
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 0 0 0 0 0 0 0 -1 2 -1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 0 -18 0 2 0 0 0 0 -1 1 0 1 -2 1 1 1 -1
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 0 1 -3 0 5 6 -7 9 10 11 -12 13 14 -15 16 17 -18 -3 -19 -20 9
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 0 1 2 -9 8 -12 1 3 0 -2 -1 1 -5 -12 1
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 71 1 2 -9 -13 3 -19 -2 -2 -20
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 0 -18 0 0 0 0 0 0 -1 1 1 1 1 1 -1 -18
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 0 1 2 -3 0 5 6 -7 8 10 11 -12 13 14 -15 16 17 -19 -20 9 0
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 0 0 0 0 0 1 2 3 4 -1 -2 -3 -4 5 7 -5 -7 -6 7 0
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 0 0 0 0 0 0 0 -1 2 -1 1 1 1 1 1 0
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 0 1 2 3 0 0 -3 -19 -2 -1
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 0 0 2 2 3 -5 10 8 2 -10 -1 7 -10 10 10
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 0 1 -3 -4 0 5 6 -7 -8 9 10 11 -12 13 14 -15 16 17 -18 -19 -20 0
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 0 1 -3 -4 0 5 6 -7 -8 9 10 11 -12 13 14 -15 16 17 -18 -19 -20 0 17
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 0 1 2 -10 0 -3 -19 -2 -1
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 0 2 2 3 0 -3 4 -1
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 21 1 3 -4 -12 1
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 0 0 2 2 3 -5 10 -19 -3 2 -10 7 -10 10 10
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 0 1 2 -3 -4 0 5 -7 -8 9 10 11 -12 13 14 -15 16 17 -18 -19 -20 1
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 0 0 2 2 3 -5 10 7 2 -10 -10 10 10
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 0 0 1 9 2 3 -4 -5 10 7 8 -9 -10 7
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 0 1 2 3 -1 -3 -2 -1 0
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 0 0 1 2 2 -4 -5 10 7 8 -9 -10 -5 -10 7
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 0 0 0 0 -1 1 2 3 4 -1 -7 -2 -3 -4 5 6 7 -6 6 -7 -6
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 0 0 2 2 3 -5 10 8 2 -10 7 -10 10 10 10
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 0 1 2 -3 -4 0 5 2 6 -7 9 10 11 -12 13 14 -15 16 17 -18 -8 -20 9
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 0 0 0 0 0 4 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 11 -7 -6 7 5
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 -12 1 2 3 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 54 1 -4 3 4 5 -6 -7 -8 -9 -7
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 0 1 1 4 0 -3 6 -1 1
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 0 1 2 0 5 6 -7 9 16 11 -12 13 14 -15 16 17 -18 -19 17 -20 9
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 -12 1 5 -5 1
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 0 1 4 0 -3 6 -1 1
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 0 0 0 0 0 0 1 2 3 3 4 -2 -3 -4 5 6 17 -5 -6 -7 -2 -6
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 0 0 2 2 3 -5 10 7 2 -10 -10 10 10 7
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 0 0 0 0 0 1 1 2 3 4 -2 -3 -4 5 6 17 -5 -6 -7
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 0 0 0 0 -12 -1 1 2 3 4 -1 -7 -2 -3 -4 5 6 7 -6 6 -7 -6 -12
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 0 1 2 3 -1 -3 -2 -1 0 2
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 0 1 -6 3 0 -9 6 -1
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 75 1 9 2 3 -4 -5 10 7 8 -9 -10 7
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 0 -18 0 2 0 0 0 -1 1 0 1 -2 1 1 1 -1
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 0 1 2 -3 -4 0 5 -7 -8 9 10 11 -12 13 14 -15 16 17 -18 -19 -20 1 -3
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 0 0 1 2 3 -4 -5 -6 7 8 -9 -10 -19 -10
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 0 0 0 0 0 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 -7
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 0 0 0 0 0 1 2 4 -1 -2 -3 -4 5 7 -5 -7 -6 7 0
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 0 -8 0 0 -18 0 1 2 3 3 4 -2 -3 -4 5 6 17 -5 -6 -7
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 0 1 -4 2 3 0 -3 6 -1 1
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 0 1 2 -3 0 5 6 -7 8 10 11 -12 13 14 -15 16 17 -19 -20 9 13
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 19 1 2 5 -6 -5
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 0 1 2 -3 0 5 6 -7 8 10 9 -12 13 14 -15 16 17 -19 -20 9 13
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 0 0 2 2 3 -5 10 8 2 -10 -1 7 -10 10 10 2
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 -17 1 2 5 -6 3
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 0 0 0 0 0 1 2 3 4 -1 -2 -3 -4 5 6 7 -2 -7
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 0 0 0 0 0 0 1 2 3 4 -1 -2 -3 -3 5 6 7 -5 -6 -7
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 44 1 2 3 4 5 -6 -7 -8 -8
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 0 1 2 -9 -12 1 3 0 -3 -2 -1 -11 1 -5 -12
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 47 1 2 3 4 5 -6 3 -7 -8 -8
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 0 0 0 0 0 4 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 -7 -6 7 7
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 -71 1 2 3 4 5 14 -6 -7 -8 -9 -10 1 1
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 0 1 -13 2 -10 0 -3 -19 -2 -1 -19
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 0 1 -4 2 16 0 -3 6 -1 1
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 0 0 0 0 -12 -1 1 2 3 4 -1 -7 -2 -3 -4 5 6 7 -6 6 -7 -6 -12 -12
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 0 0 0 0 0 0 1 2 3 4 -1 10 -3 -4 5 6 7 -5 -6 -7
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 -63 1 -4 -9 3 4 5 -6 -7 -8 -9 -7
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 -79 1 2 3 -4 -5 10 7 8 2 -10 -10 7 -10
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 0 2 3 0 -3 6 -1 2 2
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 0 0 0 -2 0 0 0 0 -1 2 1 1 1 1 1 2 0
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 0 0 0 0 0 0 4 1 2 3 4 -1 -3 -4 5 6 7 -5 -6 -7 -6
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 0 0 0 0 0 1 2 3 4 -1 -2 -3 -4 5 7 -5 -7 -6 7 0 -5
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 0 2 3 4 0 -3 6 -1 2 2
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 0 1 2 -3 0 5 6 -7 8 10 -11 9 -12 13 14 -15 16 17 -19 -20 9 13
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 0 1 2 3 0 -2 -1
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 0 -18 0 0 0 0 0 0 -1 1 1 1 1 1 -1 1
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 0 0 1 2 2 3 -4 -5 10 7 8 -9 -10 -5 -10 7 -9 -5
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 0 0 0 0 0 4 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 10 -7 7 5
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 0 0 2 3 10 -5 10 7 2 -10 -10 10 10
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 0 1 2 -3 -4 0 5 6 -7 9 10 11 -12 13 14 -15 16 17 -18 -8 -20 9 2
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 0 0 2 2 3 10 7 2 -10 -10 10 10 7
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 67 1 2 -9 -13 3 -19 13 -3 -2 -1 1
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 0 0 0 0 0 0 0 -1 -1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 0 0 1 2 3 -4 -5 -6 7 8 -9 -10 1 -10
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 0 -5 0 0 0 0 1 1 2 3 4 -2 -3 -4 5 6 17 -5 -6 -7 4 0
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 0 0 1 2 2 3 -4 -5 10 7 7 -9 -10 -5 -10 7 -10
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 0 0 0 0 -12 -1 1 2 3 4 -1 -7 -2 -3 -4 5 6 7 -6 6 -7 -6 -12 -2 -12
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 73 1 -4 -9 -10 3 4 5 -6 -7 -8 -9 -7
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 0 0 1 9 2 3 -4 -5 10 7 -8 8 -9 -10 7
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 0 1 2 0 -3 6 -1
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 21 1 2 5 -6 -5 2
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 0 0 1 2 2 3 -4 -5 10 7 8 -9 -10 2 -5 -10 7 -9 -5 -9
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 20 1 2 5 -4 -6 2
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 0 0 0 0 0 0 4 1 2 3 4 -1 -2 6 5 6 7 -5 -6 -7 -6 0
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 29 1 2 -11 -4 -6 -5
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 60 1 2 3 4 5 -6 3 -7 -8 -8 -6 -7
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 -70 1 2 4 5 14 -6 -9 -8 -9 -10 1 1
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 0 0 0 0 0 0 1 2 4 -1 -2 -3 -4 5 7 -5 -7 -6 7 0 2
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 -53 -1 -2 -3 -5 -6 -7 -9 -10 -10
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 0 1 2 3 -1 -3 -2 -1 0 2 1
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 0 0 2 2 3 -5 10 7 -10 -10 10 10 -10
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 0 0 0 0 0 0 4 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 -6 -7 -6 0 -6 0
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 0 1 2 -3 -4 0 5 6 -7 9 10 6 11 -12 13 14 -15 16 17 -18 -8 -20 9 2 -4
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 0 2 2 3 0 -3 3 -1
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 0 0 10 2 2 3 -5 10 8 2 -10 7 -10 -10 -11 10 0
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 0 -18 0 0 0 0 0 0 -1 1 1 1 1 -1
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 0 0 0 0 0 0 0 -1 1 1 1 1 1 0 0 -1
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 0 -5 0 0 0 0 1 1 2 3 4 -2 -3 -4 5 6 17 -5 -6 -7 4 0 -6 3
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 55 1 -4 3 4 5 -6 -7 -8 -9 -7 1
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 69 1 -4 -9 -10 3 5 -6 -7 -8 -9 -7
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 0 0 0 0 -1 1 2 3 4 -1 -7 -2 -3 -4 5 7 7 -6 6 -7 -6
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 0 0 2 2 3 -5 10 7 -10 -18 10 -10
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 0 0 0 0 0 0 1 2 3 3 4 -2 -3 16 -4 5 6 17 -5 -6 -7
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 0 1 2 3 0 -3 -19 -2 -1
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 0 0 0 0 0 0 0 -1 -1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 0 0 2 2 3 -5 11 -4 7 -10 -10 10 10 -10
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 16 1 -5 2 3 -5
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 0 -2 0 0 0 0 0 0 -1 2 -1 1 1 1 1 1 0
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 0 -2 -3 -4 -5 -6 0
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 0 0 0 0 0 2 1 2 4 -1 -2 -3 -4 5 7 -5 -6 7 0 2
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 0 1 2 0 -3 -1
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 -77 1 -12 -9 -13 3 -19 -20
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 0 -1 0 0 0 0 1 2 3 4 -1 -2 -3 5 7 -5 -7 -6 7 0
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 0 1 2 3 -1 -3 -2 -1 0 2 0
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 0 1 -9 -12 3 0 -3 -2 -11 -1 1
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 0 1 2 -3 -4 0 5 6 -7 9 -20 10 11 -12 13 14 -15 16 17 -18 -19 -20
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 64 1 9 2 2 -4 -5 7 8 -9 -10 7
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 69 1 -4 -9 3 17 5 -6 -8 -9 -7
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 0 -8 1 2 -3 -4 0 5 6 -7 9 -20 10 11 -12 13 14 -15 16 17 -18 -19 -20 9
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 -22 2 -10 -3 6 -1
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 0 1 0 0 0 0 0 1 2 4 -1 -2 -3 -4 5 7 -5 -7 -7 7 0 2
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 -72 1 2 4 5 14 -6 -9 -8 -11 -10 1 1
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 0 0 0 0 0 13 0
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 0 0 0 0 0 0 -1 2 -1 1 1 1 1 1 0
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 0 1 2 -3 -4 0 5 6 -7 9 -20 10 11 -12 13 -3 14 -15 16 17 -18 -19 -20
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 80 1 2 -6 -9 -13 -6 -19 -2 -2 -20
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 0 1 2 0 5 -7 9 16 11 -12 13 14 -15 16 17 -18 -19 17 -20 9
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 0 1 2 3 0 -3 -1
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 83 1 2 3 -4 -5 10 7 -4 8 2 -10 -10 7 -10
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 0 0 0 0 -12 -1 1 2 4 4 -1 -7 -2 11 -4 5 6 7 -6 6 -7 -6 -12 -2 -12
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 0 0 1 2 3 -4 -5 -6 7 8 -9 13 -19 -10
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 -67 1 2 -9 -13 3 -19 -3 -2 -1 1 -13
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 0 -18 0 -18 0 0 0 0 -1 1 1 1 1 1 -1
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 -24 2 -10 -3 6 -1 2
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 0 -18 0 0 0 0 0 -1 1 1 1 1 -1 0 1
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 59 -1 -2 -3 -4 -5 -6 -7 8 -4 -9 -10
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 -75 1 -4 -9 3 17 5 -6 -8 -9 -7 -6
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 0 1 2 2 0 -3 -19 -2 -1
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 -41 1 2 3 4 5 3 -7 -8 -8
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 -40 -20 3 -4 -12 1
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 0 0 0 0 0 4 -5 1 2 3 4 -1 -2 -3 -4 6 7 -5 11 -7 -6 7 5 7 0
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 0 1 -13 2 -10 0 -3 -19 -11 -2 -1 -19
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 -33 1 10 2 5 -4 -6 -5
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 -34 1 2 -9 -12 3 -3 -2 -1 1
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 0 0 2 2 3 -4 10 8 2 -10 7 -10 10 10 10
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 0 0 0 0 0 0 4 1 2 3 3 -1 -2 6 5 6 7 -5 -6 -7 -6 0
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 0 -18 0 0 0 0 0 0 -2 1 1 1 1 1 1 -1 1
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 0 1 -13 9 -10 0 -3 -19 -11 -2 -1 -19
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 0 0 0 2 1 0 0 0 0 -1 2 -1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 0 1 2 -3 0 5 6 -7 8 10 11 -12 13 14 -15 16 17 -19 -20 9 5 0
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 15 1 5 -4 -5
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 0 0 0 0 0 0 0 -1 2 -1 1 1 1 1 1 0 -1
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 0 -18 0 -18 0 1 0 0 -1 1 1 1 1 1 -1
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 0 0 0 0 4 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 -7 -6 7
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 0 1 2 -3 -4 0 5 6 -7 9 10 11 -12 13 14 -15 16 17 -18 -8 -20 9 2 -4
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 0 0 0 0 0 4 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 10 -15 -7 7 5 6
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 0 0 1 2 3 -4 -5 7 8 -9 13 -19 -10
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 -36 1 2 3 4 5 -6 -7 -8
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 0 1 2 -19 3 0 0 -3 -2 -1 -1 1
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 0 0 0 0 0 0 0 -1 2 -1 1 1 1 1 0
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 -66 1 -7 -9 3 4 5 -6 -7 -8 -9 -7
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 0 1 2 -9 -12 3 0 -3 -2 -1 1 0
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 0 0 0 0 0 1 2 3 4 -1 -2 -3 -4 5 6 7 -5
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 0 0 2 2 3 -5 11 -4 7 -2 -10 10 10 -10
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 0 1 2 2 0 -3 -19 -2 -1 -1
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 0 0 1 2 2 -4 -5 10 7 8 -9 -10 -5 -10 7 -10 8
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 0 0 0 0 0 0 0 -1 2 -1 1 1 1 1 -3 1 0
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 46 1 2 4 4 5 -6 -7 -8 -9
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 0 1 2 -3 -4 0 5 6 -7 9 10 6 11 -12 13 14 -15 16 17 -18 -8 -20 9 2 -4 16
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 0 1 2 0 -3 6 -1 6
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 0 0 1 2 2 3 -5 10 7 8 2 -10 -10 8 10
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 63 1 2 3 4 5 -6 -7 -8 -3 -9 5 -10
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 0 0 1 2 3 -4 -5 -6 7 2 8 -9 -10 -10
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 0 3 0 -3 6 -1 0
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 0 0 0 0 0 0 0 -1 -1 1 1 1 1 -1
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 0 0 0 0 0 4 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 10 -15 -7 7 5 6 -7
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 0 0 6 1 2 3 -4 -5 -6 8 -9 13 -19 -10
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 -15 2 2 -3 6 -1 -1
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 0 3 1 1 4 0 -3 6 -1 1
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 0 0 2 3 -5 10 8 2 -10 7 -10 10 10 10
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 0 0 0 0 0 0 1 2 3 4 -1 -2 -3 -3 5 -1 6 7 -5 -6 -7 -3
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 0 4 2 2 3 0 -3 6
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 0 0 1 2 3 -4 -5 -6 7 -9 -10 1 -10
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 0 0 1 2 3 13 -4 -5 -6 7 8 -9 -10 1 -10
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 -21 1 -5 2 3 -5 -5
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 0 0 2 2 3 -5 10 7 -10 1 -18 10 -10
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 0 1 -6 3 0 -9 -1
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 21 2 -10 2 6 -1
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 0 0 2 2 3 -5 10 -19 -3 -18 2 -10 7 10 10 2
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 0 0 0 0 0 0 -1 -1 1 1 1 1 1 1 1 0
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 0 1 2 -3 -10 0 -3 -19 -2 -1 -3
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 0 0 0 0 -12 3 1 2 4 0 -1 -7 -2 11 -4 5 6 7 -6 6 -7 -6 -12 -2 -12
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 0 1 -3 -4 0 5 6 -7 9 10 11 -12 13 14 -15 16 17 -18 -8 -20 -2 9 2 -4
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 0 1 1 4 0 -3 6 -1 1 6
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 0 0 0 0 0 1 2 3 4 -1 -2 -3 -4 5 7 -5 -7 -6 7 0 -2
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 0 -1 -2 -3 -4 -5 -6 0 0
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 0 0 6 1 2 3 -4 -5 -6 8 -9 13 -19 -10 -6
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 0 0 0 0 -12 3 1 2 4 0 -1 -7 -2 11 -4 6 -2 -6 6 -7 -6 -12 -2 -12 0
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 73 1 2 -6 -13 -6 -19 -2 -2 -20 -2
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 0 1 -3 -4 10 0 5 6 -7 -8 -4 9 10 11 -12 13 14 -15 16 17 -18 -19 -20 0 -8
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 0 1 2 -9 0 5 6 -7 8 10 11 -12 13 14 -15 16 17 -19 -20 9 0
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 -64 -1 -2 -3 -5 -4 -5 -6 -7 8 -4 -9 -10
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 0 1 -2 0 -3 6
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 66 1 -4 3 17 5 -6 -8 -9 -7 -6
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 0 1 2 0 5 -7 9 11 -12 13 14 -14 16 17 -18 -19 17 -20 9 -12
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 0 0 2 2 3 -4 10 8 1 -10 7 -10 10 10 10 3
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 0 0 1 2 2 3 10 7 8 2 -10 -10 7 -10 10 7
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 0 0 0 0 0 0 3 1 2 4 -1 1 -2 -3 -4 5 6 7 -5 -6 -7 -6
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 0 -2 -3 -6 -4 -5 -6 0
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 0 0 0 0 -12 3 -8 2 4 0 -1 -7 -2 11 -4 5 6 7 -6 6 -7 -6 -12 -2 -12
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 0 -18 0 0 -2 0 0 0 0 -1 1 1 1 1 1 -1 1
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 0 0 2 2 3 -5 10 7 8 -10 -18 10 -10
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 0 1 -13 2 -10 0 -3 -19 -2 -1 -19 -1
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 0 0 0 2 1 0 0 -5 0 0 -1 2 -1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 0 1 -3 -4 10 0 5 6 -7 -8 -4 9 10 11 -12 13 14 -15 16 17 -18 -19 0 -8
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 0 0 0 0 0 4 1 2 3 4 -1 -2 -3 5 6 7 -5 10 -15 -7 7 5 6
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 0 1 2 -9 3 0 -3 -2 -1 1 1 0
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 -11 2 2 6 -1
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 42 1 3 4 5 -6 -7 -8 -8
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 0 0 2 2 3 -5 10 8 2 -10 7 -10 17 10 10 10
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 0 1 0 2 -3 -4 0 5 -7 -8 9 10 11 -12 13 14 -15 16 17 -18 -19 -20 1 -3
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 0 0 1 2 2 3 -4 -5 10 7 8 -9 -10 -5 -10 7 1
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 -45 1 2 3 4 5 3 4 -7 -8 -8
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 0 0 0 0 0 4 1 2 3 4 -1 -2 -3 -4 -3 5 6 7 -5 10 -15 -7 7 6 6 -7
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 0 1 14 2 0 5 6 -7 9 16 11 -12 13 14 -15 16 17 -18 -19 17 -20 9 16
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 86 1 9 2 3 -4 -5 10 7 8 10 -9 -10 7 1
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 -24 1 2 -9 3 -1 -3 -2 -1 2
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 0 0 1 2 2 1 3 -4 -5 10 7 8 2 -10 -10 7 3
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 0 0 0 0 0 0 1 2 3 4 -1 -2 -3 -3 5 6 7 -5 -6 -7 -5
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 0 1 -4 2 16 0 -3 6 1
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 0 0 0 0 0 0 -1 2 1 1 1 1 0 0 0
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 0 2 3 0 -3 6 -1 2 3 3
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 23 2 -10 2 6 -1 2
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 0 0 2 0 0 0 0 -1 1 0 1 -2 1 1 1 -1
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 -54 1 2 3 -9 4 5 -6 -7 -8 -9
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 -26 2 -10 -3 6 -1 2 2
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 -60 1 2 3 4 5 -6 -7 -8 -9 -10 1 4
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 0 0 17 0 0 1 2 3 4 -1 -2 -3 -4 5 6 7 -2 0
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 -94 1 9 -6 -13 -6 -19 -2 16 -20 -2
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 0 1 2 -3 0 5 6 -7 8 10 11 -12 14 -15 16 17 -19 -20 9 5 0
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 54 1 -7 4 5 -6 -7 -8 -9 -7
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 -53 1 2 -9 -13 3 -19 -3 -2 1
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 0 0 0 0 0 -6 1 2 3 3 4 -2 -3 -4 5 6 17 -5 -6 -7 -2 -6
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 0 1 2 0 -3 6 -1 6 -1
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 0 0 10 0 -12 3 -8 2 4 1 0 -1 -7 -2 11 -4 5 6 7 -6 6 -7 -6 -12 -2 -12 0
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 -55 1 2 -9 -13 3 -19 -2 -2 -1 1 -2
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 0 1 1 4 0 -3 6 1
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 0 0 1 2 2 1 3 -4 -5 10 7 8 2 -10 -10 7 3 -5
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 0 1 -13 2 -9 0 -3 -19 -2 -1 -19
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 0 1 -5 0 3 -5
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 0 0 0 0 0 0 1 2 3 4 -1 -2 -3 -3 5 -1 7 -5 -6 -7 -3
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 0 1 -9 -12 3 0 2 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 0 -8 0 0 -18 0 1 3 3 3 4 -2 -3 -4 5 6 17 -5 -6 -7 -7
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 -29 5 -15 -4 -5
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 0 1 2 -3 -4 0 5 -7 9 11 13 14 -15 16 17 -18 -19 -20 1
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 0 0 2 2 3 -5 11 -4 7 -2 -10 10 -10
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 0 1 2 3 0 -3 17 -19 -2 -1
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 0 0 0 0 0 0 0 -1 2 -1 1 1 -2 1 1 1 0
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 0 0 3 2 3 -5 10 7 -10 -10 10 10 -10
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 53 1 2 3 4 5 -6 3 -7 -8 -8 3 3
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 0 1 3 0 0 -3 -19 -2 -1
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 0 4 0 0 0 0 0 -1 2 -1 1 1 1 1 1 0 1
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 0 2 -10 0 -3 6 -1 2 2
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 -65 -1 -2 -4 -5 -6 -7 -8 -8 -9 -10 -5
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 0 0 1 2 3 -4 -5 -6 7 8 -9 -10 -6 2
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 0 1 2 -3 0 5 6 -7 8 10 11 -12 13 14 -15 -19 -20 9
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 0 1 2 0 5 6 -7 9 16 11 -12 13 14 -15 16 17 3 -18 -19 17 -20 9
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 36 1 2 -18 5 -4 1 5
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 0 0 1 2 2 -6 3 -4 -5 10 8 -9 -10 -10 7
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 60 -1 -2 -4 -6 -7 -8 -8 -9 -10 -5
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 0 0 1 2 3 -4 -5 -6 7 8 -9 -9 5
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 0 -8 0 1 2 3 -4 -5 -6 7 8 -9 -9 5
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 0 0 2 3 10 -5 10 7 2 -10 -10 10 10 -14 10 -5
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 -76 1 2 -5 -9 -13 3 -19 -2 -2 -20
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 0 1 -1 -6 -4 0 -9 6 -1
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 0 1 2 -3 -8 -4 0 5 6 -7 9 10 6 11 -12 13 14 -15 16 17 -18 -8 -20 9 2 -4 16 -15
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 0 0 0 0 -4 0 1 2 3 4 -1 -2 -3 -4 5 6 16 -5
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 0 1 2 3 3 -1 -3 -4 -1 0 2 0
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 0 0 0 0 -12 -1 1 2 4 4 -1 -7 -2 11 -4 5 6 7 -6 6 -7 -6 -12 -2 -13 0
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 0 -2 1 14 0 -1
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 76 1 9 2 3 -4 -5 11 7 8 -9 -10 7
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 0 -2 1 0 -1 0
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 0 1 -13 -10 0 -3 -19 -11 -2 -1 -19
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 0 0 2 2 3 -4 -5 -6 7 8 -9 -10 -10 0
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 0 2 3 0 -3 -10 -1 -2 1 2 2
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 -47 1 2 3 4 -6 -7 -8 -9 -7
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 0 1 2 -19 3 0 0 -3 -2 -1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 -67 8 1 2 3 -4 -5 -6 7 8 -9 -9 5
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 0 1 2 -3 0 5 6 -7 9 11 -12 13 14 -15 16 17 -18 -19 -20 9
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 0 4 0 0 0 0 -1 2 -1 1 1 1 1 1 0 2
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 0 1 -9 3 0 -3 -2 -1 1 -9
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 0 0 0 0 0 0 -1 2 -1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 -27 2 -10 -3 7 -1 2 2
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 0 1 2 -12 1 3 0 -3 -2 -1 1 -5 -12 -1
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 78 1 2 -9 -13 3 -19 13 -3 14 1
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 0 0 0 -5 0 0 0 -1 1 1 1 1 1 0
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 0 0 0 -5 0 0 0 0 -1 1 1 1 1 1 0
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 0 0 1 2 3 -4 -5 7 8 -9 -9 5
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 45 4 3 4 5 -6 -7 -8 -8
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 0 0 0 0 0 0 0 -1 -1 1 1 1 1 1 3
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 0 2 3 0 -3 6 -1 2 3 3 -1
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 0 0 0 13 0
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 -22 1 1 4 -5 -3 6 -1 1
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 0 2 3 0 -3 -10 -1 -1 1 2 2
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 0 0 2 2 3 -5 10 8 2 -10 -1 7 -12 10 10
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 21 7 2 3 -4 -5
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 0 1 -6 -4 0 5 6 -7 9 10 11 -12 13 14 -15 16 17 -18 -8 -20 -2 9 2 -4
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 0 -1 -2 -3 -4 -6 0
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 0 2 2 1 3 0 -3 4 -1
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 0 1 2 -3 -4 0 5 -7 9 11 -20 13 14 -15 16 17 -18 -19 -20 1
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 0 1 -13 2 -10 0 -3 -19 -2 -1 -19 0
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 0 1 2 -3 -8 -4 0 5 6 -7 9 10 6 11 -12 13 14 -15 16 17 -18 -8 -20 10 2 -4 16 -15
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 68 1 9 2 3 -4 -5 11 7 -9 -10 7
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 0 0 1 2 2 -10 3 -4 -5 10 7 8 -9 -10 -5 -10 7 1
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 0 0 0 0 0 0 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 -9 -7 -1
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 0 0 1 2 2 -6 -4 -5 10 8 -9 -10 -10 7
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 -12 2 2 6 -2
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 0 0 0 0 0 0 4 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 -6 -7 -6 4
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 0 0 1 2 3 -4 -5 -6 7 8 -9 11 -5
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 0 1 2 3 0 -3 -2 -1 -1
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 0 0 2 2 3 -5 10 -18 -10 2 -18 10 -10
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 0 0 1 3 2 2 -4 -5 10 7 8 -9 -10 -5 -10 7
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 0 1 2 3 0 -2 -1 2
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 0 1 2 3 0 -3 0
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 0 0 0 0 0 1 0 -1 2 1 1 1 1 1 0
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 0 1 -9 3 0 -3 -2 -1 1 -9 3
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 0 0 0 0 0 0 0 -1 2 1 1 1 1 1 0 0 0 -1
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 0 0 1 2 2 3 -4 10 7 8 2 -10 -10 7 -10 7
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 84 1 -4 -9 -10 3 4 5 -6 -7 -8 -20 -7
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 -41 -20 3 -4 1 -12 1
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 0 0 -5 1 2 3 -4 -5 7 8 -9 13 -19 -10
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 10 2 2 6
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 0 0 17 1 1 2 3 4 -1 -2 -3 -4 5 6 7 -2 0 17 6 6
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 -80 1 1 2 3 -4 -5 10 7 8 2 -10 -10 7 -10
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 0 0 0 0 0 4 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 10 -15 -7 7 5 6 7
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 -35 1 2 3 3 5 -6 -7 -8
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 16 2 2 -3 6 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 0 1 -4 -4 0 3 7
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 26 2 -10 -3 7 2 2
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 0 0 0 0 -4 0 1 2 3 4 -1 -2 -3 -4 5 16 -5
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 0 0 2 2 3 -5 11 -4 7 -10 10 10 -10 -10
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 0 0 6 1 2 3 -4 -6 8 -9 13 -19 -6
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 -74 1 6 2 5 14 -6 -9 -8 -11 -10 1 1
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 0 1 2 -3 -8 -4 0 5 6 -7 9 10 6 11 -12 13 14 -15 16 17 -18 -8 -20 10 2 -4 16 -15 -3
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 0 0 0 0 -2 0 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 -6 -7
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 -49 1 2 3 4 5 3 4 -7 -8 -8 4
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 0 0 1 2 2 3 -5 10 7 8 -9 -10 -5 -10
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 88 1 9 -6 -13 -19 -2 16 -20 -2
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 -35 1 2 -9 -12 3 -3 -2 -2 1
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 0 1 2 -3 0 5 6 -7 8 10 9 -12 13 14 -15 16 17 -19 -20 9 13 -20
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 0 -12 2 -3 -4 0 5 6 -7 9 10 11 -12 13 14 -15 16 17 -18 -19 -20 9
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 0 0 2 2 3 -5 10 7 8 -10 -18 10 -10 10
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 0 0 0 0 0 0 1 1 4 -1 -3 -3 -4 5 7 -5 -7 -6 7 0 2
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 -35 1 -5 -9 2 3 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 -70 1 -4 -9 3 17 -6 -8 -9 -7 -6
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 47 1 -7 4 5 -6 -7 -8 -2 -7
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 0 0 3 1 2 3 -4 -5 -6 7 8 -9 -10 -10
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 0 0 0 0 0 0 1 2 3 3 4 -2 14 16 -4 5 6 17 -5 -6 -7 0
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 0 0 1 2 -4 -5 10 7 8 -9 -10 -5 -10 7
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 0 0 0 0 0 1 2 3 1 4 -1 -2 -3 -4 5 6 7 -5 -7
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 0 4 -4 2 3 0 -3 6
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 0 1 2 -3 -4 0 5 6 -7 -8 9 10 11 -12 13 14 -15 16 -15 17 -18 -19 -20 0
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 -85 4 1 2 2 3 -4 -5 10 7 8 2 -10 -10 7 -10
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 0 1 -4 2 3 0 -3 6 -1 1 2
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 0 1 -3 -4 0 5 6 -7 9 10 11 -12 13 14 -15 16 17 -19 -8 -20 -2 9 2 -4
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 -125 1 9 -6 -20 -13 -19 -19 -2 16 -20
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 0 0 1 3 2 2 -4 -5 10 7 -13 -9 -10 -5 -10 7 -10
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 0 0 0 0 0 1 0 -1 2 1 1 1 1 -7 1 0
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 0 1 2 -3 -4 0 5 6 -7 9 10 11 -12 13 14 -15 16 17 -18 -8 -20 9 2 -4 -3
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 0 0 0 0 -12 -1 1 2 3 4 -1 -7 -2 -3 -4 5 6 7 -6 6 -9 -7 -6 -12 -2 -12
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 0 0 6 1 2 3 -4 -6 -9 13 -19 -6
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 -74 -1 -2 -3 -4 -5 -6 -7 8 -3 6 -9 -10 -10
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 0 0 0 0 0 0 1 2 3 3 4 -2 14 16 -4 5 6 17 -5 -6 0
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 0 0 0 0 0 0 4 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 -6 -7 -6 -18
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 0 1 2 -3 -8 -4 0 5 6 -7 9 10 -19 6 11 -12 13 14 -15 16 17 -18 -8 -20 9 2 -4 16 -15
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 0 0 2 -7 3 -5 11 -4 7 -10 10 10 -10 -1 -10
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 30 1 2 -9 3 -1 4 -3 -2 -1 2 -2
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 0 0 6 1 2 3 14 -4 -5 -6 8 -9 13 -19 -10
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 0 2 2 3 0 -3 -1
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 0 1 -6 -4 0 5 6 -7 9 10 11 -12 13 14 -15 16 17 -18 -8 -20 -2 10 9 2 -4
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 0 1 0 5 6 -7 9 10 11 -12 13 14 -15 16 17 -18 -19 -20 9
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 -73 1 2 -9 -13 3 -19 -2 -2 -20 -2
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 0 0 0 0 0 0 2 3 4 -1 -2 6 5 6 7 -5 -6 -7 -6 0
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 0 0 0 0 0 1 13 0
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 0 0 2 2 4 -5 10 8 2 -10 7 -10 10 10 10
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 0 0 0 0 0 -1 2 1 11 1 1 0 0 0
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 0 1 2 -3 -4 0 5 6 -7 9 -20 5 10 11 -12 13 14 -15 16 17 -18 -19 -20
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 0 0 -12 0 0 0 0 -1 2 1 1 1 1 1 0 0 0 -1
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 0 0 13 0 -1 1 2 3 4 -1 -7 -2 -3 -4 5 6 7 -6 6 -7 -6
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 0 0 1 2 2 3 -4 10 7 8 -9 -10 -10 7
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 0 1 2 0 5 6 -7 0 9 16 11 -12 13 14 -15 16 17 -18 -19 17 -20 9
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 0 0 2 2 3 10 7 2 -10 -10 10 6 10 7
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 0 0 0 0 -1 1 2 0 3 4 -1 -7 -2 -3 -4 5 6 -6 6 -7 -6 1 -6
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 0 -18 0 2 0 0 0 -1 -3 0 1 -2 1 1 -1
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 0 1 0 2 -4 0 5 -7 -8 9 10 11 -12 13 14 -15 16 17 -18 -19 -20 1 -3
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 0 0 0 0 0 0 -15 2 3 3 4 -2 -3 -4 5 6 17 -5 -6 -7 2
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 0 1 -3 -4 0 5 6 -7 9 10 11 -12 13 -21 14 -15 16 17 -19 -8 -20 -2 9 2 -4
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 -10 1 2 3 -2 -1 -1
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 0 0 2 2 -5 10 7 8 2 -10 7 -10 10 10
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 0 1 2 3 -1 -3 8 -2 -1 0 2
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 75 1 2 -6 -13 -6 -19 -2 -2 -20 -2 2
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 0 1 14 2 0 5 6 -7 9 16 11 -12 13 14 -15 16 17 -18 -19 17 -20 -8 16
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 0 1 2 0 -3 6 -1 6 0
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 0 0 1 9 2 -4 10 7 8 -9 -10 7
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 0 1 2 3 4 5 -6 3 -7 0 -8 -6 -7
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 0 1 13 0 -1 1 2 3 4 -1 -7 -2 -3 -4 5 6 7 -6 6 -12 -6
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 0 0 2 2 3 -4 10 8 1 -10 7 -10 10 10 10 3 3
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 -44 2 3 4 5 4 -7 -8 -8 3
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 0 -1 0 0 0 0 1 2 3 4 -1 -2 -3 5 7 -5 -9 -6 7 0
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 0 1 2 -19 3 0 0 -3 -2 -1 -1 1 3
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 0 0 1 2 3 -4 -5 7 -9 13 -19 -10
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 -103 -1 -2 -3 -4 -5 -6 -7 8 -3 6 -9 -10 -10 -20 -9
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 0 1 2 -3 -4 0 10 5 -7 -8 14 9 10 11 3 13 14 -15 16 17 -18 -20 1 -3
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 0 0 0 0 0 0 0 2 3 3 4 -2 14 16 -4 5 6 17 -5 -6 0
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 -77 3 6 2 5 14 -6 -9 -8 -11 -10 1 1 1
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 0 1 2 0 5 6 -7 9 16 11 -12 13 14 -15 16 17 3 -18 -19 17 -20 9 17
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 0 0 1 2 2 1 3 -4 -5 10 7 8 2 -10 -10 1 7 3 -5
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 0 1 2 -3 0 5 6 -7 8 10 11 -12 14 -15 17 -19 -20 9 11
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 -68 1 -6 2 4 4 -7 5 -6 -7 -8 -9 -9
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 95 4 1 2 2 3 -4 -5 10 7 8 2 -10 -10 7 -10 -10
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 0 1 2 -3 -4 9 0 5 6 -7 9 -20 5 11 -12 13 14 -15 16 17 -18 14 -19 -20
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 0 1 2 -7 3 0 -2 -1
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 0 0 1 3 2 2 -4 -5 10 -13 -9 -10 -5 -10 7 -10
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 75 9 2 3 -4 -5 11 7 8 -9 -10 7
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 0 1 2 2 3 -4 -5 0 10 8 8 2 -10 -10 7 -10
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 0 0 0 0 0 0 4 1 2 3 4 -1 -2 6 5 6 7 -5 -6 -7 -6 0 0
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 0 1 -4 2 16 0 -3 7 1
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 0 1 -4 2 3 0 -3 6 -1 1 -19 2 2 6
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 0 0 2 0 0 0 0 0 -1 -1 -1 1 1 1
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 0 0 0 0 0 1 2 3 4 -1 -2 -3 -4 5 6 7 -5 1
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 0 0 0 0 0 1 0 2 1 1 1 1 1 0
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 0 1 2 3 0 -3 -19 -2
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 -42 3 4 5 4 -7 -8 -8 3
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 0 0 0 0 0 0 -15 2 0 3 3 4 -2 -3 -4 5 6 17 -5 -6 -7 2
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 79 1 -3 -4 -9 -10 3 5 -6 -7 -8 -9 -7 -7
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 0 -9 3 0 -3 -2 -1 1 -9
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 -1 -1
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 0 0
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 0 1 -1 0 2 -2 0
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 7 7
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 0 0 0 0
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 17 2 5 10
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 -16 -1 -5 -10
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 -12 1 -1 2 -2 3 -3
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 0 1 2 3 0 -3 -2 -8
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 13 1 3 -4 -5
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 0 1 2 -3 -4 0 5 6 -7 -8 9 10 11 -12 13 14 -15 16 17 -3 -18 -19 -20
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 -58 -1 -2 -3 -4 -5 -6 -7 -8 -9 -3 -10
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 22 1 2 3 -3 -4 -5 -4
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 0 1 2 3 0 -3 -2 -8 -3
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 -15 1 -2 3 -4 -5
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 -17 -1 2 4 -4 -5 1
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 0 -1 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 0 1 2 -3 -4 0 5 6 -7 -8 9 10 11 -12 2 13 14 -15 16 17 -3 -18 -19 -20
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 0 -1 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 0 1 2 3 0 -3 16 -8
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 0 1 2 -3 -4 0 5 6 -7 -8 9 10 11 -12 13 14 -15 16 17 -18 -19 -20 1
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 0 1 2 3 0 -3 -2 -1 3
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 -18 1 2 3 -3 -5 -4
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 47 1 2 3 4 5 -6 -7 -9 -10
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 0 -1 2 4 -4 -5 0
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 20 1 3 -3 -4 -5 -4
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 0 2 4 -4 -5 0 -5
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 -15 1 2 3 -3 -2 -1 3
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 0 2 4 -4 -5 0 10 -5 -5
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 -20 2 4 -4 -5 -5
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 -50 1 2 3 4 -6 -7 -8 -9 -10
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 -20 1 2 3 1 -3 -2 -8
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 29 1 2 3 -10 -3 -2 -8
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 -53 1 2 3 4 -6 -8 -9 -10 -10
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 0 2 3 0 -3 16 -8 -8
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 0 1 2 3 0 -3 -2 3 -8
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 0 -1 2 -4 -4 -5 0
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 0 1 2 -3 -4 0 5 6 -7 -8 9 10 11 -12 13 14 -15 16 3 -18 -19 -20
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 0 -1 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 -50 1 13 2 3 -3 -15 -4 -5 -4
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 -19 1 2 3 -3 -5 -4 1
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 0 2 3 0 -7 16 -8 -8
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 0 0 0 0 0 0 0 -1 -1 1 1 1 1 1 0
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 0 0 1 2 3 -4 -5 -6 7 8 -9 -20
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 0 0 1 2 3 -4 -5 -20 7 -9 -20 -20
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 57 1 13 -8 3 -3 -15 -4 -5 -5
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 0 1 2 3 0 -1 -3 -2 9
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 0 1 -2 0 -4 -5
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 28 1 2 3 1 -3 -2 -8 -8
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 51 -1 -2 -3 -4 -5 -6 -8 -9 -3 -10
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 -50 1 2 4 -6 -8 -9 -10 -10
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 0 1 2 3 0 -3 0 -2 -8
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 0 1 2 -3 -4 10 0 5 6 -7 -8 9 10 11 -12 13 14 -15 16 17 -18 -19 -20 1 0
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 0 -1 8 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 0 2 4 -5 0 -5
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 0 -1 2 -4 -4 -5 0 -5
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 0 -2 2 4 -4 -4 -5 0
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 0 1 2 3 0 -3 -2 9 -8
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 15 2 4 -4 -5
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 0 1 4 -4 -5 0 10 -5 -5 2
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 0 1 2 3 0 -1 -2 9
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 20 1 -7 -3 -4 -5
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 0 1 2 3 0 -1 -3 -6 9
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 0 -1 0 0 0 0 0 0 0 -1
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 0 9 2 3 0 -2 9
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 0 2 4 -5 0 -5 2
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 0 1 2 -3 -4 0 5 6 -7 -8 9 10 11 -12 13 14 -15 16 17 -19 -20 1
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 0 0 0 0 0 0 0 -1 -1 1 1 1 1 1 -1 0
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 0 1 1 2 3 0 -3 16 -8
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 51 2 4 -4 -5 16 10 -5 -5
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 0 -1 5 2 4 -4 0 4
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 -34 1 2 3 -3 -5 -4 16
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 0 2 -8 0 -7 -6 16 -8 -8
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 21 2 3 -3 -4 -5 -4
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 0 -1 2 -4 -4 -5 0 -5 -1
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 17 -1 2 4 -4 -5 -1
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 19 2 4 -4 -5 4
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 0 1 0 3 4 -6 -7 -8 -9 -10
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 0 1 8 3 0 -3 -2 -8 -3
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 -19 1 2 3 4 -3 -2 -1 3
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 -59 -1 -2 -3 -4 -5 -6 -7 -8 -9 -3 -11
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 0 1 2 3 0 -1 -3 -6 -4
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 0 -5 -1 5 2 4 -4 0 4
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 39 9 2 3 -15 -1 9
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 0 0 0 0 0 0 -1 -1 1 1 1 1 1 -1 0
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 0 1 2 -3 -4 0 5 6 -7 -8 9 10 11 -12 13 14 -15 16 17 -3 -18 -19 -20 -3
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 0 1 2 3 0 -3 -2 -3
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 0 -1 -2 -3 -4 -5 -6 0 -1
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 -17 1 3 -4 -5 -4
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 0 -1 0 0 0 0 -20 0 0
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 0 1 2 3 0 -1 -3 -6 9 -6
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 0 2 4 11 0 -5
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 66 1 2 3 4 5 -6 -7 -8 -9 1 -10 -10
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 0 -1 0 0 0 0 0 0 -1
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 17 2 4 -4 -5 2
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 17 1 2 3 1 -2 -8
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 0 -1 2 -4 -4 9 -5 0 -5 -1
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 0 0 1 2 3 -4 -5 -6 7 8 -9 -6
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 0 -1 0 0 0 0 0 -1
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 0 -1 0 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 0 0 0 0 0 1 0 0 -1 -1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 0 1 2 3 0 -1 -3 9
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 0 -1 0 0 0 0 0 0 -1 0
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 0 -1 8 0 0 0 0 -1
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 17 1 3 -8 -5
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 -20 1 3 -4 -5 -4 3
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 0 -1 -1 0 0 0 -12 0 8
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 0 2 1 2 3 0 -1 -3 -2 9
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 0 1 -20 2 -3 -4 0 5 6 -7 -8 9 10 12 -12 13 14 -15 16 17 -18 -19 -20 1 -3
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 0 0 0 0 0 1 0 0 -1 -1 1 -20 1 1 -1 0
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 0 -2 2 4 -4 -4 -5 0 -2
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 15 1 2 3 -5 -4
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 0 1 4 -4 -5 0 -5 -5 2
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 0 0 0 0 1 0 0
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 -61 1 9 2 4 5 -6 -7 -8 -9 -10
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 -16 -1 -1 4 -4 -5 -1
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 -12 1 -2 -4 -5
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 -64 14 1 2 4 -6 -8 -9 -10 -10
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 0 2 1 2 3 0 -1 0 -3 -2 0 0
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 0 -1 -4 2 -4 -4 9 -5 0 -5 -1 -4
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 51 -1 -2 5 -5 -8 -6 -7 -8 -9
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 0 2 3 0 -7 16 -8 -8 -8
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 62 1 8 13 3 -3 -15 -4 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 61 -1 10 -2 -3 -4 -5 -6 -8 -9 -3 -10
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 0 1 13 -3 -4 0 5 6 -7 -8 9 10 11 -12 13 14 -15 16 17 -3 -18 -19 -9 -3
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 -20 1 3 3 4 -3 -2 -1 3
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 0 2 -6 -5 0 -5 2
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 58 -1 -2 -3 -4 -5 3 -6 -7 -8 -9 -10
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 0 -5 -1 5 2 4 -4 0 4 5
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 0 0 0 0 0 0 0 -1 -1 1 1 1 0 1 0 0 0
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 0 -1 8 0 0 0 -1
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 0 -5 -1 5 2 4 -4 6 0 -12
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 23 1 13 -4 -5
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 -18 2 1 1 -2 3 -4 -5
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 -47 1 8 13 3 -3 -4 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 23 -1 2 4 -5 -5 1 -5
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 -35 2 3 -10 -3 -2 -8 -7
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 -58 1 2 5 3 4 -6 -8 -9 -10 -10
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 0 0 1 2 3 -4 -5 -6 7 8 -9 -10 -4
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 0 -1 8 0 0 0
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 0 0 0 0 0 1 7 0 0 -1 -1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 -36 1 2 3 -3 2 -5 -4 16
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 -20 1 2 3 -5 -4 -5
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 -49 -1 5 -5 -8 -6 -7 -8 -9
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 37 2 3 12 -3 -2 -8 -7
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 0 1 1 2 3 0 -4 -3 -2 -3
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 0 9 2 3 0 -2 9 9
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 30 2 -6 4 9 -5 4
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 0 1 7 2 0 -3 0 -2 -8
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 -48 1 4 -6 -8 -9 -10 -10
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 0 -1 5 2 4 -4 5 0 4
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 0 1 7 2 0 -3 0 -2 -8 2
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 0 -5 -1 5 2 4 -4 0 5
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 44 1 2 4 5 -6 -7 -9 -10
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 0 1 2 3 0 -1 -3 -2
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 0 9 2 3 0 -2 9 2
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 0 -12 -1 0 0 0 0 0 0 -1
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 0 1 2 0 -3 -2 3 -8
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 0 1 4 -4 -5 0 -5 17 -5 2
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 53 1 8 13 3 11 -3 -4 -5 -5
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 0 0 1 2 3 -4 -5 -6 8 -9 -6
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 0 -1 0 0 0 0 0 0 1 -1
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 18 1 2 3 4 -3 -2 3
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 0 -5 -1 5 2 4 -4 0 5 4
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 0 1 7 2 0 1 -3 0 -2 -8 2
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 53 2 4 -4 -5 16 10 -5 -5 2
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 0 -1 0 -3 -4 -5 -6 -7 -8 -9 -3 -11
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 37 1 13 14 -4 -5
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 0 0 1 2 3 -4 -5 -6 8 -10 -9 -6
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 0 2 3 0 -7 16 -7 -8
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 -59 -2 -2 -3 -4 -5 -6 -7 -8 -9 -3 -10
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 0 4 0 0 0 0 0 1 2 3 4 -1 -2 -3 -4 6 7 -5 -6 -7
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 0 -1 -1 0 0 0 -11 0 8
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 0 0 3 -4 -5 -4 3
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 0 1 5 -4 -5 0 -5 -5 2
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 0 -18 -1 0 0 0 0 0 -1
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 0 1 2 -3 -4 0 5 6 -7 -8 9 10 11 -12 13 14 -15 16 17 -18 -19 -20 1 17
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 0 -1 8 0 0 -1
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 0 4 -4 -5 0 -5 0
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 0 0 1 2 3 -4 13 -6 7 8 -9 10 -10 -4
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 0 14 0 0 0 0 0 0 1 -1
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 18 3 1 2 3 -5 -4
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 15 1 2 3 -3 -5 1
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 20 -1 2 3 4 -4 -5 -1
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 -16 1 2 4 -3 -2 -1 3
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 30 2 11 4 -4 -5 4
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 -21 2 4 -4 -5 2 -4
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 -39 1 1 2 3 4 5 -6 -7 -10
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 -33 -1 2 4 -10 -5 1 -5 -5
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 0 1 7 2 0 -3 0 -2 -8 -8
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 0 1 1 8 3 0 12 -2 -8 -3
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 66 -1 -2 -3 11 -4 -5 -6 -7 -8 -9 -10
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 0 8 0 2 3 -5 -4 -5
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 -52 1 2 3 -3 2 -5 -4 16 16
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 -23 -2 2 4 -4 -4 -5 -2
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 0 0 1 2 3 -9 2 -4 -5 -6 7 8 -9 -10
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 0 -1 0 0 1 0 0 0
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 0 16 -1 5 2 4 -4 0 5 4
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 0 0 1 2 -15 3 -4 -5 -6 7 8 -9
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 0 1 -3 -4 0 5 6 -7 -8 9 10 11 -12 13 14 -15 16 17 -3 -18 -19 -20
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 0 2 3 0 -7 16 -8 -8 -8 -8
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 0 -1 0 0 0 0 7 7 0 0 0
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 0 2 3 0 -7 16 -8 -8 -9 -8 -8
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 0 0 1 2 3 -4 13 -6 7 8 -9 10 1 -10 -4 -4 -4
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 0 1 7 2 -19 -3 0 -2 -8 2
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 0 1 2 3 0 4 -1 -2 9
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 0 1 1 2 3 0 -4 -3 -2 -3 1 0
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 35 -6 3 12 -5 -2 -7
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 -16 1 3 3 4 -2 -2 -1
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 -61 1 2 3 4 8 -6 -8 -9 -10 -10
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 0 1 2 -3 -4 0 5 6 -7 -8 9 10 11 -12 13 14 -15 16 17 -3 -18 -19 -20 1
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 21 1 2 3 -4 6 -5
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 0 0 0 0 8 0 0
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 0 0 1 -8 2 3 -9 2 -5 -5 -6 7 8 -9 -10
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 16 3 1 3 -5 -4
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 -63 1 2 3 2 4 8 -6 -8 -9 -10 -10
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 0 0 1 3 -4 -5 -6 7 -6 8 -9 -10
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 -30 1 2 3 -5 -5 -4 -5 -5
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 46 -1 -2 -5 -8 -6 -7 -8 -9
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 0 -1 4 2 4 -4 3 5 0 -20 4
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 36 1 2 3 -11 -1 -3 1 3 -2 9
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 -57 1 8 13 3 -3 -15 -4 -5 -5
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 68 4 6 -2 -3 -4 -5 -6 -7 -8 -9 -3 -11
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 -67 -2 -3 -4 -5 -6 -7 -8 -9 -3 -10 -10
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 -23 2 3 -2 -3 -4 -5 -4
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 0 0 0 0 0 0 1 2 4 -1 -2 -3 -4 5 6 7 -5 -6 -7 0
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 39 4 1 2 3 -3 -4 12 -5 -4 1
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 0 1 7 2 0 -3 0 -2 2 -8 2
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 0 -1 -2 -3 -4 -5 -6 0 -4
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 -55 -1 -2 10 -5 -8 -6 -7 -8 8
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 -36 4 1 2 3 -4 12 -5 -4 1
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 19 1 2 3 2 1 -2 -8
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 0 -1 0 0 0 7 7 0 0 0
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 0 0 0 0 0 0 0 -1 -1 -2 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 0 2 3 0 -7 16 -8 -8 -9 -8 6 -8
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 0 1 9 0 -2 -2 3 -8
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 0 -6 1 7 2 2 -3 -19 -3 0 -2 -8 2
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 0 -1 0 0 0 7 7 0 0 0 -1
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 40 2 3 12 -3 -2 -8 -7 3
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 0 -1 2 -4 -4 -5 0 1 -1
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 -11 3 1 3 -4
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 0 2 9 3 0 -7 16 -8 -8 -8 -8 -7
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 -21 1 3 2 3 -3 -5 -4
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 0 0 1 2 3 -4 13 -6 7 5 8 -9 10 1 -19 -10 -4 -3 -4
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 51 1 2 3 4 -6 -7 -8 -1 -10 -9
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 -16 1 -2 3 -4 -5 1
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 -15 -2 3 -4 -5 1
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 0 2 4 -5 0 -5 2 4
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 0 -1 0 0 -9 0 7 7 0 0 0 -1
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 0 0 0 0 0 0 0 0 -1 1 1 1 1 1 0
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 -30 1 2 3 -4 6 14
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 0 0 1 2 -5 -15 3 -4 -5 -6 7 8 -9
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 28 1 5 -4 -5 -5 -5 2 1
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 -37 1 2 4 5 -6 -7 -9 3
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 34 -1 2 4 -10 -5 1 -5 -5 -1
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 93 4 11 6 -2 -3 -4 -5 -7 -6 -7 -8 -9 -3 -11 -7
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 -21 1 3 -5 -5 -4 3
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 44 1 4 2 4 5 -6 -3 -9 -10
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 0 1 7 2 0 -3 0 -2 2 2 2
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 0 -1 0 0 0 0 0 -1 0 -1 0 0
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 -14 3 1 3 -4 3
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 -48 1 2 4 -4 5 -6 -7 -9 -10
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 31 1 8 3 -5 -4 -5 -5
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 0 -1 0 0 0 0 0 0 0 -1 0 0
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 -38 2 -6 4 9 -5 -12
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 0 1 2 -3 -4 0 5 6 -7 -8 9 10 11 -12 13 13 14 -15 16 3 -18 -19 -20
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 0 -5 -1 5 2 4 -4 -3 0 4 4
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 -11 1 3 2 -5
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 0 3 0 -7 16 -8 -8
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 23 2 3 -2 -3 4 -5 -4
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 25 -6 2 3 1 -3 -2 -8
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 32 2 11 4 2 -4 -5 4
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 0 1 2 -3 -4 0 6 -7 -8 9 10 11 -12 13 14 -15 16 17 -19 -20 1 1
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 0 2 3 0 -7 16 -8 -8 9 -9 -8 -8 -8
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 21 -1 2 4 -4 -5 -1 4
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 0 2 1 3 3 0 -1 -3 -2 2
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 -95 4 11 6 -2 -3 -4 -5 -7 -6 -7 -8 -9 -3 -11 9
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 0 8 0 2 3 -4 -5 -5
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 -12 2 1 1 3 -5
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 10 1 -4 -5
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 0 2 3 0 -7 16 -8 -9 -8
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 28 2 3 -10 -3 -2 -8
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 0 2 1 3 0 -1 -3 -2 2
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 0 3 4 0 10 -5 -5 3
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 0 -18 1 -1 0 0 0 -3 0 0 -1 1
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 -209 1 2 -3 -4 5 6 -7 -8 9 10 11 -12 13 13 14 -15 16 3 -18 -19 -20
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 0 2 4 -4 -5 0 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 0 0 2 3 8 -4 13 -6 7 5 8 -9 10 1 -19 -10 8 -4 -3 -4
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 0 1 2 3 0 -3 0 -2 -1
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 19 -2 2 4 -4 -5 -2
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 0 0 -7 2 3 -4 -5 -20 7 -9 -20 -20
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 0 0 3 -4 -5 -4 3 3
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 0 1 2 3 0 -3 16 -7 -8 0
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 0 -1 -1 0 0 0 -12 0 8 8
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 -56 -15 2 4 -4 -5 16 -5 -5
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 0 -10 1 5 -4 -5 0 -5 -5 2
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 16 1 3 -7 -5
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 0 1 -8 1 2 3 0 -3 16 -8
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 0 -1 8 0 0 0 8
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 0 0 -1 -4 2 -4 -4 9 -5 0 -5 -1 -4
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 53 1 4 2 4 5 5 -6 -3 -9 -10 4
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 0 1 0 -7 3 4 -6 -7 -8 -9 -10
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 -37 2 3 -10 -3 -2 -8 -7 2
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 0 0 1 -15 3 -3 -5 -6 7 8
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 0 1 -5 4 2 0 -3 -19 -2 3 -8
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 -35 1 3 3 4 16 -2 -2 -1 3
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 0 3 -8 0 -7 -8 -8
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 0 -1 2 -4 -4 9 -5 0 -5 -1 -1
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 -40 -18 13 -4 -5
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 -30 1 2 -18 -4 -5
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 -59 1 2 3 -3 2 7 -5 -4 16 16
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 0 1 2 -3 -4 0 5 -7 -8 9 10 11 -12 13 13 14 -15 16 3 -18 -19
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 0 1 2 0 -3 16 -8
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 0 1 2 3 0 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 0 -18 3 0 -7 16 -8 -8 9 -9 -8 -8 -8
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 0 0 0 0 8 0 0 0
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 49 -2 -2 -3 -4 -5 -6 -7 -8 -9 -3
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 0 1 2 -3 -4 0 5 6 -7 -8 9 10 11 3 -12 13 14 -15 16 3 -18 -19 -20
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 -47 -1 2 4 -10 14 -5 1 -5 -5
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 20 -1 5 2 4 -4 4
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 0 -2 2 13 4 -4 -4 -5 0
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 0 -6 1 7 2 2 -3 -19 -3 0 -2 -8 2 -3
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 0 1 14 2 -3 -4 0 5 6 -7 9 10 11 -12 13 14 -15 16 17 -3 -19 -20
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 0 1 1 2 3 0 1 -4 -3 -2 -3
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 0 2 -6 0 -5 2
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 0 16 -1 5 2 4 -4 0 5 -15 0
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 0 0 0 0 0 0 1 -1 0 -1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 32 -2 2 17 -4 -5 -2
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 -17 1 3 3 4 -2 -2 -1 1
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 0 2 3 0 -3 16 -8
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 0 0 3 -4 -5 -4 3 3 3
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 0 -6 1 7 2 2 14 -3 -19 -3 0 -2 -8 2 -3
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 15 1 3 -4 -6 1
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 -34 -1 -11 2 4 -5 -5 1 -5
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 -96 4 11 6 -2 -3 -4 -5 -3 -7 -6 -7 -8 -9 -3 -11 -7
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 0 1 -4 0 5 6 -7 -8 9 10 11 -12 5 13 14 -15 16 17 -3 -19 -19 -20
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 -38 2 3 -10 -3 -2 -9 -7 2
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 0 -1 5 2 14 -4 5 0 4
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 0 -5 -1 5 2 4 -4 0 5 4 2
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 0 1 9 2 0 -3 0 -2 -8 -8
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 0 0 0 0 0 0 -1 -1 1 1 1 1 1 0 -1 0
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 0 4 -4 -5 0 -5 0 4
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 61 1 2 3 4 -6 -8 -9 -10 -10 -8
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 -75 4 -7 6 -2 -3 -4 -5 -6 -7 -8 -9 -3 -11
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 35 -1 -11 2 -1 4 -5 -5 1 -5
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 48 2 3 -10 -3 -2 -9 -7 2 -10
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 0 4 -4 -5 5 0 -5 0
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 -18 1 -1 3 2 1 -2 -8
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 0 2 4 -4 -5 0 10 -5 -5 0
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 0 0 0 0 0 0 0 -1 -1 1 1 2 0 1 0 0 0
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 0 -1 -4 5 2 4 -4 0 4
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 0 3 9 3 0 -7 16 -8 -8 -8 -8 -7 -7
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 0 1 -3 -4 0 5 6 -7 -8 9 10 11 -12 13 14 -15 16 17 -3 -18 -19 -20 -4
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 0 -5 -1 5 2 4 -4 0 5 -4
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 0 2 3 0 -7 16 -8 -8 -9 -8 6 -8 -8
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 -67 -1 -2 -3 -4 -5 3 -6 -7 -8 -9 -10 -9
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 -69 1 2 3 4 8 -6 -8 -9 -10 -10 8
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 -27 3 13 1 3 -4 3
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 -34 1 2 3 -1 -3 16 -8
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 53 1 2 3 3 5 -6 -7 -9 -10 2 5
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 -25 2 3 -4 -3 -4 -5 -4
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 0 1 -13 2 -3 -4 0 5 6 -7 -8 9 10 11 -12 13 14 -15 16 17 -18 -19 -20
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 0 16 0 0 0 0 1 -1 0 -1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 0 -6 1 7 2 2 -19 -3 0 -8 -8 2 -3
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 0 0 1 2 4 -4 13 -6 7 8 -9 10 1 -10 -4 -4 -4
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 -50 1 2 3 -3 -5 -4 16 16
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 0 2 -5 0 -5 2
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 0 1 -4 0 16 6 -7 9 10 11 -12 5 13 14 -15 16 17 -3 -19 -19 -20
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 0 1 1 8 -6 0 12 -2 -8 -3
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 0 2 11 0 1 4 2 -4 -5 4 -5
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 0 1 2 0 4 5 -6 -7 -9 -10
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 0 8 0 2 3 -5 -4
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 76 -1 -2 -5 -3 11 -4 -5 -6 -7 -8 -9 -10 -5
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 0 0 1 2 -5 -15 3 -4 -5 -6 7 8 -9 2 -9
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 0 3 9 3 -12 0 -7 16 -8 -8 -8 -8 -7 -7
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 0 1 8 3 0 12 -2 -8 -3
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 0 0 -1 -4 2 -4 -4 9 -5 0 -5 3 -4
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 -51 1 13 2 3 -3 -15 -4 -5 -4 1
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 0 1 5 -6 -4 -5 0 -5 -5 2
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 17 2 4 -5 2 -4
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 30 -5 3 -4 -3 -4 -5 -4 2
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 32 1 2 4 5 -6 -9 3 2
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 -23 1 3 3 4 -2 -2 -1 3 4
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 0 -1 0 0 0 7 7 0 0 0 -1 0
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 -14 1 -4 -5 -4
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 0 1 -4 0 5 6 -7 -8 9 10 11 -12 13 14 -15 16 17 -3 -19 -19 -20
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 0 3 2 3 0 -2 9 9
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 -24 -1 2 4 -5 1 -5 -5 -1
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 0 -4 3 0 -7 16 -8 -8 -9 -8 -8
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 33 1 2 4 5 -6 -9 3 2 1
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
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
