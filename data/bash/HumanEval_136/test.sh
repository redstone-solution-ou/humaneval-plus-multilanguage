source ./solution.sh

# check CASE EXPECTED_A EXPECTED_B [INTEGER...]
check() {
  local c=$1; shift
  local expected="$1 $2"; shift 2
  local got
  got=$(largest_smallest_integers "$@")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'none' 1 2 4 1 3 5 7
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'none' 1 2 4 1 3 5 7 0
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 -2 1 1 3 2 4 5 6 -2
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 -7 2 4 5 3 6 2 7 -7
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 -9 2 7 3 8 4 9 2 5 -9
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'none' $'none'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'none' $'none' 0
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 -1 $'none' -1 -3 -5 -6
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 -1 $'none' -1 -3 -5 -6 0
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 -3 1 -6 -4 -4 -3 1
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 -3 1 -6 -4 -4 -3 -100 1
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 -2 5 9 -4 -6 5 0 -2
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'none' 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 -2 3 -2 -2 -2 3 3 3
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 -10 10 -10 0 10 -20 30
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 -1 1 0 0 0 0 1 -1
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 -1 1 1 2 3 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'none' 1 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 -1 $'none' -1 -2 -3 -4 -5
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 -1 2 0 -1 2 3 -4 5 -6
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 -4 1 1 3 -5 -7 2 -4 6
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 -5 10 -5 -10 0 10 -20 30
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'none' 1 1 1 0 1 1 1 1
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 -1 1 0 0 0 0 1 -1 0 -1
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 -2 5 9 -4 -6 5 0 -2 9
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'none' 1 1 2 3 5
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 -1 1 1 2 3 -3 9 -1
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 -10 10 -10 0 30 10 30
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 -2 5 9 -4 -6 5 0 -6 -2 9
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 -2 1 1 1 0 1 -2 1 1
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 -7 10 -10 0 10 -7 30
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 -5 1 -5 -10 1 10 30
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 -2 1 1 0 1 -2 1
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 -10 1 -10 1 10 30
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 -1 1 0 0 0 1 -1
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 -1 1 -1 1 -2 1
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 -2 3 -2 -2 3 3 3
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 -1 3 3 -1 -2 -3 -4 -5
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'none' 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 -20 3 3 10 -20 30
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'none' 1 1 2 2 5
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 -1 1 -1 1 1 1
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'none' 2 2 3 5
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'none' 2 2 2 6
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 -10 6 -10 6 0 30 10 30 30
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 -1 1 0 0 0 1 0 1 -1
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'none' 2 2 5 2
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 -4 2 0 3 -5 -7 2 -4 6
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'none' 1 1 2 3 3 4 5
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 -1 2 0 5 -1 2 3 -4 5 -6
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 -1 3 3 -1 -3 -4 -5
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 -2 $'none' -2 -3 -4 -5 -4
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 -1 1 0 0 0 1 -1 1
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 -5 1 1 2 2 5 -5 1
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 -5 1 1 2 -5 5
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 -4 2 -7 2 -4 5
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 -1 1 0 0 0 1 -2 0 1 -1
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 -2 1 0 -2 0 1 -2 1 3
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 -1 3 0 -1 3 -4 5 -6
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 -2 $'none' 0 0 0 -2
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'none' 1 1 1 1 3 6 1 1
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 -1 3 -10 3 6 0 30 10 30 -1 30 30
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 -6 3 3 10 -20 -6
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 -5 10 -5 -10 0 10 30 -5
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'none' 2 2 3 4
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 -1 1 1 1 2 1 -1 1 -6
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 -4 6 -5 -10 6 -4 -20 -10
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 -1 3 -4 -4 -1 3 -4 5 -6 -4
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'none' 2 2 5 2 6
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 -5 1 1 1 2 -5
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 -1 2 0 -7 -1 2 3 -4 5 -6
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 -1 1 1 1 1 -1 1 -6
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'none' 1 1 2 2 5 1 5
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 -1 1 0 0 0 1 -1 -1 5
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 -2 $'none' 0 -2 0 -2 0
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 -1 3 -4 -4 -1 3 -4 5 -7 -4
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 -1 1 1 2 1 -1 1 -6 -1
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 -3 3 3 -3 -4 10 -5
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'none' 3 3 10 30
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 -1 1 0 0 0 1 0 1 -1 0 -1
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'none' 2 2 3
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 -2 5 9 -6 5 0 -6 -2 9
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 -1 1 0 0 0 0 0 1 -1 -1
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 -5 1 1 2 -5
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 -1 1 0 0 0 1 0 -1
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 -4 1 1 3 -5 -5 2 -4 6
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 -1 1 0 0 0 1 -2 0 1 2 -1 0
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'none' 3 4 3 10 30
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 -1 3 -1 -6 3 4
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 -1 3 -10 3 6 0 30 10 30 -1 30 30 30
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 -4 1 2 1 3 9 -7 2 -4 6
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 -1 3 3 -1 -3 -4 -5 -3
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 -1 3 3 -2 -1 -2 -3 -4 -5 -2
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 -2 2 3 2 -2 -2 -3 -4 -6 -5 -2
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'none' 2 2 5 6
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'none' 1 1 0 1 9 1
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 -1 3 -1 30 3 4
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 -1 1 1 0 1 2 1 -1 1 -6
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 -2 3 -2 3 3 3
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 -1 1 -4 -1 3 -4 5 -7 1
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'none' 3 3 9 30
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 -2 $'none' -2 -3 -4 -5 -4 -3
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 -1 1 -1 -10 -10 1 10 30 1
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 -5 1 1 2 5 -5 1
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 -1 $'none' 0 0 0 0 -5 -1
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 -1 1 1 1 1 -1 1 -6 1
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'none' 1 1 2 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 -1 2 0 -1 2 3 5 -6 5
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'none' 1 1 2 1 2 1 1 1
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 -1 5 0 -1 5 -3 7 -9 10 -15 20
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 -2 5 -20 5 10 -5 15 11 -8 -2 -15
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 -3 1 2 4 6 -8 -10 1 -3 -5
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 -1 2 0 0 -1 -3 -7 2 4 6
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 -2 1 1 2 3 4 5 6 7 -2 -4 -6
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 -10 5 -10 -15 -20 10 5 0
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 -1 1 0 0 -1 2 1 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 -1 $'none' -2 -4 -6 -4 -10 -8 0 -1
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 -5 1 1 3 -5 7 9 -8 -7 -9 5
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 -2 2 -10 -2 0 2 8 10 15
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 -5 1 6 1 3 -5 7 9 -8 -7 -9 5
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 -2 2 -10 -2 0 2 -6 8 10 15
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 -3 2 0 0 -3 -7 2 4 6
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 -10 5 -10 -20 10 5 0
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 -1 4 0 0 -1 -3 -7 -2 4 6 -2
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 -1 1 0 0 -1 3 -8 2 1 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 -2 4 -19 5 10 -5 4 15 11 -8 -2 -15
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 -1 5 -1 5 -3 7 -9 10 -15 20
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 -5 1 1 -5 20 9 -8 -7 5
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 -1 2 0 0 -1 -3 -7 2 4 -7
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 -2 4 -19 5 10 -5 4 15 11 -8 -2 11 -15
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 -2 5 -20 5 10 -5 15 11 -8 14 -2 -15
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 -1 5 0 -1 5 -3 7 -9 10 -15 20 -3
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 -1 2 0 0 -1 3 -3 2 4 6
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 -2 1 1 2 3 4 5 6 7 -2 -4 -6 5
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 -1 1 0 0 -1 3 -8 2 1 -2 0 0 2 2
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 -5 1 1 -5 9 -8 -7 5 1
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 -10 5 -10 -20 10 5 0 10
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 -1 1 0 0 -1 3 2 1 -2 0 0 2 2
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 -1 2 0 -19 -1 7 -3 -7 2 4 -7
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 -1 1 0 0 -1 3 2 3 1 10 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 -5 1 6 1 3 -5 7 9 -8 -7 5
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 -5 1 6 1 3 -5 7 8 -8 -7 5
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 -1 4 0 0 -1 -3 -7 4 6 -2
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 -7 1 1 9 -8 -7 -7 5 1
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 -5 1 1 3 -5 1 7 9 -8 -7 -9 5
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 -1 5 0 -1 5 -3 7 -9 10 20 -15 20
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 -2 6 -20 6 10 -5 15 11 -8 -2 -15
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 -2 2 -10 -2 0 2 -6 8 10 15 0
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 -2 1 -10 -2 0 2 -6 8 10 15 1
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 -5 1 6 1 3 -5 4 9 -8 -7 5
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 -10 10 -10 10 0
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 -10 10 -10 -20 -20 10 0
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 -1 2 0 0 -1 2 3 20 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 -2 2 -10 -2 0 2 8 10 15 15
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 -1 5 -1 5 -3 7 -9 11 -15 20 5
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 -2 2 2 3 4 5 6 7 -2 -4 -6
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 -10 5 -10 -15 -20 10 5 0 -15 -15
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 -2 1 1 2 3 10 20 6 7 -2 -4 -6 7
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 -1 1 0 0 -1 3 2 3 1 10 -2 0 0 2 -1
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 -1 2 0 0 -1 2 3 20 -2 0 -7 0 2
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 -1 2 0 0 -1 2 3 20 -2 0 -7 0 3
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 -1 4 0 0 -1 -3 -7 -2 4 -2 0
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 -7 1 9 -7 -7 5 1
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 -1 $'none' 0 0 -1 -3 -7 -2 -7 -2 0
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 -10 5 -10 -20 10 5 0 -20
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 -2 2 -15 -10 -2 0 2 8 10 15
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 -2 2 -10 -2 0 2 -6 2 10 15
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 -5 3 6 3 -5 7 8 -8 -7 5 6
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 -2 4 -19 5 10 -5 4 15 12 -8 -2 -15
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 -1 2 0 0 -1 2 3 20 -2 0 -7 0 3 3 3
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 -5 1 1 3 -5 7 9 -8 -7 5
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 -1 2 0 0 -1 3 -3 6 4 6 2
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 -5 1 1 3 -5 1 7 9 2 -7 -9 5
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 -1 1 0 0 -1 3 -8 2 1 -2 0 -8 2 2
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 -3 1 2 4 6 -8 -10 1 -3 -5 2
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 -1 5 0 -1 5 -3 7 -9 10 -15 20 10
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 -10 10 -10 -20 10 0
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 -2 5 -20 5 10 -5 15 11 -8 10 -2 -15
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 -1 1 0 0 -1 3 2 3 1 7 -19 -2 0 0 2 -1
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 -2 1 5 1 2 3 4 5 6 7 -2 -4 -6 5
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 -1 1 0 0 -1 3 2 3 1 10 -2 0 0 2 11 -1
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 -3 1 2 4 6 -8 -10 1 -3 0
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 -3 1 -7 1 -6 0 0 -3 -7 2 4 6
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 -2 4 -19 5 10 -5 4 15 11 -8 -2 11 -15 5
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 -10 10 -10 12 10 0
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 -2 2 -10 -2 0 2 10 15
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 -1 1 0 0 -1 3 -8 1 -2 0 0 2 1
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 -1 $'none' -2 -4 -6 -4 -5 -10 -8 0 -1
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 -10 5 -10 -15 -20 10 5 0 -16 -15 -15 -20
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 -7 1 9 -7 -7 -7 2 5 0 1
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 -10 5 -10 7 -20 10 5 0 -20
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 -5 3 6 3 5 -5 7 8 -8 -7 5 6
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 -2 2 -2 0 2 -6 2 15
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 -2 1 1 -10 -2 0 2 8 10 15
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 -2 5 -20 5 10 -5 15 11 -8 10 -2 -15 5
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 -2 5 -20 5 10 -5 15 11 -8 15 14 -2 -15
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 -10 5 5 -10 -20 10 5 0 -20
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 -10 10 -10 10 0 0
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 -7 1 1 8 9 -8 -7 -7 5 1
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 -3 1 -7 1 -6 0 0 -3 -7 2 -9
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 -10 1 -10 -20 -20 1 10 0
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 -1 2 0 -1 2 3 20 -2 0 -7 0 3
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 -1 5 5 -1 -10 -20 10 5 0 -20
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 -1 4 0 0 -1 -3 -7 -2 -9 4 -2 0
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 -10 5 6 -10 -20 10 5 0 -20
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 -5 3 3 -5 7 9 -8 -7 -9 5
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 -5 1 6 1 3 -5 7 8 -8 -7 6 6
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 -5 1 1 -5 19 9 -8 -7 5
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 -2 2 2 -10 -2 0 2 10 15
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 -1 1 0 0 -1 3 -8 2 1 -2 0 -5 0 2 -2 0 0
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 -1 1 0 0 -1 3 -8 2 1 -2 0 0 2 2 2
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 -1 2 0 0 -1 3 -3 6 4 6 2 -5 6
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 -3 2 0 0 -3 -8 2 4 6 2
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 -2 4 10 5 10 -5 4 15 11 -8 -2 -15
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 -3 1 -7 1 -6 0 -3 -7 2 4 6
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 -1 2 0 -1 2 3 20 -2 12 -7 0 3
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 -2 2 -10 -2 0 2 -7 8 10 0
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 -3 5 0 5 -3 7 -9 10 -15 20 -3
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 -2 1 1 10 2 -10 -2 2 0 2 9 10 15
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 -1 1 0 0 -1 3 -8 1 -2 0 0 2 -3 1
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 -2 5 -20 5 -3 10 -5 15 11 -2 -15
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 -1 2 0 -1 2 3 20 -2 0 -7 0 2
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 -3 1 -7 1 -3 0 -3 -7 2 4 6 -3
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 -2 1 1 10 2 -10 -2 2 0 2 9 1 10 15
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 -5 1 1 3 -5 1 7 9 -8 -9 5
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 -2 4 10 5 10 -5 4 15 11 -8 -2 0 -15
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 -1 5 0 -1 5 -3 -9 10 -16 20 -3
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 -2 4 -19 5 10 -5 4 15 11 -8 -2 11 -15 5 5
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 -5 3 6 -19 3 -5 4 9 -8 -7 5
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 -10 5 -10 -20 10 5 0 -20 5
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 -5 1 1 3 -5 1 7 9 2 7 -10 -7 -9 5
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 -3 1 -7 1 0 0 -3 -7 2 -9 -7 1
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 -1 2 0 0 -1 2 3 20 -2 0 -7 0 15 3 20
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 -1 5 -1 5 -3 7 -9 10 -15 10 10
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 -5 1 1 -5 9 -8 -7 -7 1
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 -2 1 1 2 -10 -2 2 0 2 9 10 15
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 -2 4 10 5 10 -5 4 15 11 -8 -2 0 -16
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 -3 2 0 0 9 -3 -7 2 4 6
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 -1 2 0 -1 2 -9 20 -2 0 -7 3 0
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 -2 2 -2 0 2 -6 8 15 10 15 0
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 -5 3 6 3 5 -5 7 8 -8 -8 5 6
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 -3 1 2 4 6 -10 -9 1 -3 -5
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 -10 5 -10 -15 -20 10 5 0 15 -15
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 -5 1 6 1 3 -5 4 9 -8 -6 5
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 -3 2 0 0 -3 -7 -9 2 4 6
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 -2 1 1 2 -10 -16 -2 2 0 2 9 10 15 10
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 -3 2 0 0 -3 -7 -9 2 4 6 6
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 -3 1 -7 1 -5 0 0 -3 -16 2 -9 0
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 -1 2 0 0 -1 3 -3 2 4 6 -3
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 -3 1 15 0 14 -3 -8 2 4 6 1 2 0
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 -4 1 1 2 3 -14 4 6 7 -15 -4 -6 5 -4
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 -2 2 0 -2 2 -9 20 -2 0 3 0
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 -1 5 -1 5 -3 7 -9 10 -15 20 -3
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 -2 10 -20 10 -5 15 11 -8 -2 -15
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 -2 2 -2 -7 12 2 -6 2 15 2
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'none' 10 10 0 0 0
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 -5 1 1 3 -5 7 9 2 6 -7 -9 5 5 3
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 -1 2 0 0 -1 -3 -7 2 4 0 6 -7 -7 -7
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'none' 10 10 0 0 0 10
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 -7 1 1 8 9 -8 -7 -7 5 1 -8
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 -5 3 6 -19 3 -5 4 9 -8 -14 5 -5
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 -3 2 0 -3 -7 -9 2 3 8 -9 6 6
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 -2 4 10 5 10 -5 4 15 11 -8 -2 0 -15 11
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 -7 1 1 8 9 -8 -7 -7 5 1 1
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 -1 2 0 0 -1 3 -3 6 4 6 2 -5 6 2
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 -3 1 2 4 6 -3 -8 -10 1 -3 0
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 -1 1 0 0 -1 3 2 3 1 10 -2 -4 0 0 2 11 -1
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 -1 1 -7 1 -3 -7 -1 15 -7 2 4 6 -3
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 -2 1 1 10 2 -2 2 0 2 9 10 15
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 -10 4 -10 5 4 10 0 0 10
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 -1 1 0 6 -1 2 3 1 10 -2 0 0 2 11 -1 3
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 -10 5 15 -10 7 -20 10 5 0 -20
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 -3 1 1 3 -14 4 6 7 -15 -4 -3 5 -4
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 -2 1 -10 -2 0 2 8 10 15 1 2
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 -2 1 -2 0 2 1 -6 8 15 10 15 0
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 -5 5 -20 5 10 -5 15 11 -8 10 -15
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 -2 3 6 -19 3 -5 4 9 -8 -14 5 -2
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 -2 1 -7 1 -5 0 0 -2 -16 2 -9 0 -9 -5
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'none' 1 1 10 0 0 0 0
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 -1 5 5 -1 -10 -20 5 0 -20 -1
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 -10 10 -10 -20 -19 10 0
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'none' 10 10 0 0 0 10 0
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 -3 1 1 3 -5 -3 1 7 9 -8 -7 -9 5
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 -7 1 1 10 8 9 -8 -7 -7 5 1 -8
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 -10 1 -10 -20 -20 1 10 0 -20
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 -2 4 -19 5 10 -5 4 15 11 -8 7 -2 -15
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 -5 3 6 3 5 -5 7 -8 -7 5 6
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 -1 4 0 -1 -3 -7 -2 4 -2 0
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 -1 2 0 0 -1 2 3 20 -2 -1 -7 0 2
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 -1 2 0 -1 2 3 20 -2 0 -7 0 2 -7
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 -2 4 0 -7 0 -7 4 6 -2
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 -1 1 0 0 -1 3 2 3 1 7 -19 -2 0 0 2 -1 0
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 -10 5 -11 -10 -20 10 5 0 -20
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 -2 4 -19 5 10 -5 4 15 11 -9 -2 -15
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 -5 4 -19 5 -5 4 15 11 -8 5 15 11 -15 5 5
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 -6 1 0 2 1 -6 8 15 10 15 0
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 -2 2 -10 -2 -19 2 -6 8 10 15 11
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 -5 1 1 3 -5 1 7 9 -8 -7 -9 5 1
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 -1 2 0 0 -1 2 3 20 -2 -7 0 2 -2
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 -1 2 0 0 -1 -17 3 -8 2 2 -2 -16 0 2 2 2 2
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 -10 5 6 -10 -20 10 5 0 -20 6
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 -1 3 -1 -3 7 -9 -14 3 -15 20
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 -5 1 1 1 -5 9 -8 -7 5 1
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 -1 4 0 0 -1 -3 -7 4 -8 -2
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 -1 3 -1 -3 -9 -14 3 -15 20 -9
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 -5 5 6 5 -5 -16 8 -8 -7 5 6 -7
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 -5 1 0 2 1 -6 8 15 10 -5 15 0
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 -1 1 -1 15 0 14 -3 -8 2 4 6 1 2 0
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 -1 5 0 -1 5 7 -9 19 10 -16 11 20 -3
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 -2 1 1 2 3 4 5 6 7 -2 -4 -6 3
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 -1 1 0 6 -1 2 3 1 10 -2 0 0 2 11 -1 3 11
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 -3 1 2 4 6 -10 1 -3 0 1
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 -1 1 0 0 -1 3 -8 1 -2 0 2 -3 1 1
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 -2 4 -19 5 10 -5 4 15 11 -8 -2 11 -15 15
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 -1 5 -1 5 -3 7 -9 10 20 20
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 -3 1 2 4 6 -10 1 -3 0 1 1
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 -1 4 0 0 -1 -7 4 6
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 -1 2 0 0 -1 2 9 3 20 -2 0 -7 0 15 3 20
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 -7 1 9 -7 -16 -7 -7 2 5 0 1
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 -5 3 6 -14 -19 3 -5 4 9 -8 -7 5
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 -7 1 1 8 9 -8 -7 -7 1 -8
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 -5 1 1 3 0 -5 1 7 9 2 -7 5
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 -10 5 -11 -10 -20 10 5 0 -20 10
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 -5 1 1 3 -5 1 7 9 -8 0 -7 -9 5
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 -10 5 6 -10 -20 5 0 -20
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 -1 5 0 -1 5 -3 7 -9 10 -15 20 -3 -15
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 -7 1 14 8 9 -8 -7 -7 5 1 9
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 -10 5 6 -10 -20 10 5 0 -20 10
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 -2 2 -2 0 2 -6 8 4 15 10 19 15 0
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 -2 2 2 -9 -2 0 2 10 15
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 -1 1 0 0 -1 3 2 1 -2 0 0 2 2 0
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 -1 5 0 -1 5 -3 7 6 -9 10 -15 20 -3 -15 -3
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 -1 2 0 0 -1 2 3 -2 0 -7 0 3
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 -1 3 -1 -3 7 -9 -14 3 -15 -16
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 -5 4 -19 5 -5 4 15 11 -8 5 15 11 -15 5 5 -15
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 -2 5 -20 5 10 15 11 -8 -2 -15 11
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 -1 1 6 -1 2 3 1 10 -2 0 0 2 11 -1 3
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 -1 1 0 0 -1 3 -8 2 1 -2 0 0 2 2 -8
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 -1 1 0 0 -1 3 -1 2 3 1 7 -19 -2 0 0 2 -1 0 2
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 -2 2 46 -41 77 -2 -5 -2 4 -10 -73 2
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 -2 5 -20 5 -3 10 -5 15 11 -2 -15 -15 -2
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 -2 1 1 -10 -2 -73 0 2 8 10 2 15
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 -10 7 15 -10 7 -20 10 0 -20
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 -1 1 0 -1 3 -8 1 -2 0 0 2 -3 1
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 -1 2 0 0 -1 2 -1 9 3 20 -2 0 -7 0 15 3 20
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 -10 1 -10 -20 -20 1 10 0 -20 0
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 -2 4 -16 10 5 10 -5 4 11 -8 -2 0 -15 11
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 -10 5 15 -10 7 -20 10 5 0 -20 -20
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 -1 1 -1 15 0 14 -3 -8 2 4 6 1 2 -2
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 -5 1 0 1 -5 2 9 -8 -7 5 1
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 -1 5 0 -1 5 -3 8 -9 10 -15 20 10
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 -19 5 6 8 -19 10 5 0 -20
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 -2 2 46 -41 77 -2 -5 -2 -10 6 -73 2
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 -2 1 5 1 2 3 4 5 6 7 -2 -4 -6 5 -2
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 -10 5 -10 -15 -20 10 5 0 10
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 -5 1 1 3 0 -5 7 0 2 -7 5 7
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 -10 5 5 -10 -20 -17 10 5 0 -20
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 -2 1 1 -10 -2 -10 0 2 8 10 15
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 -5 3 6 3 -6 -5 7 8 -8 -7 6 6 6 6
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 -1 1 1 -1 2 3 20 -2 0 -7 0 3
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 -5 1 1 -5 9 -8 -7 6 1
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 -1 1 0 0 -1 3 2 3 1 10 -2 0 0 2 -1 -2
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 -2 4 0 0 -2 -3 -7 -2 -9 4 -2 0
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 -2 1 1 2 3 10 5 20 6 7 -2 -4 -6 7
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 -2 4 -19 5 10 -5 4 5 15 11 -8 -2 11 5 5
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 -5 1 0 1 -5 2 9 -8 -7 5 1 -7
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 -2 1 1 10 2 -10 -2 15 2 0 2 9 1 10 15
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 -1 1 0 0 -1 3 2 3 1 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 -2 4 -19 10 -5 4 15 10 -8 -2 11 -15
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 -5 1 1 3 -5 1 7 9 2 -7 -9 -41 5
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 -10 1 -10 -20 -20 1 10 3 0
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 -2 1 1 2 3 10 20 20 6 7 -2 -4 -6 7
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 -2 5 -20 5 10 -5 15 11 -8 10 -2 -15 -2
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 -1 2 46 -41 77 -1 -5 -2 4 -10 -73 2
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 -2 4 -19 5 10 -5 4 -7 15 11 -8 -2 11 5 5
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 -5 3 6 3 -5 7 8 -8 -7 5 6 7 -8
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 -5 2 3 0 -5 7 0 2 -7 5 7
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 -1 1 0 0 -1 3 -8 2 1 0 0 2 2 -8 0
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 -10 1 -10 -20 -20 1 11 0
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 -7 1 9 -7 -16 -7 -16 -7 2 5 0 1
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 -10 4 15 -10 4 7 -20 10 5 0 -20 10
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 -1 1 0 6 -1 2 1 10 -2 0 0 2 11 -1 3 11
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 -2 1 -10 -2 0 -19 2 -6 8 15 1
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 -3 1 1 3 -5 -3 1 7 9 -8 -7 -9 5 1
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 -1 2 0 0 -1 -1 2 3 -2 0 -7 0 3
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 -10 10 -10 -20 -20 12 10 0
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 -2 1 -2 0 2 8 10 -2 1 2
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 -1 1 0 6 -1 2 1 10 -2 0 0 2 11 -1 3 11 -1
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 -1 1 -10 -20 -20 1 10 -1
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 -1 1 0 0 -1 -8 1 -2 0 0 0 2 1
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 -1 1 0 0 -1 3 -8 2 1 -2 0 2
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 -2 6 -20 6 10 -5 15 11 -8 -2 -15 -20
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 -1 2 0 0 -1 3 -8 10 0 0 2 2 2
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 -2 1 2 4 6 -3 -8 -10 1 -2 0
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 -1 2 2 -1 2 3 20 -2 0 8 0 3
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 -1 5 0 -1 5 -3 7 -9 10 -15 20 -14 10
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 -2 2 0 0 -17 3 -8 2 2 -2 -16 0 2 2 2 2
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 -2 4 -19 5 10 4 -4 4 15 11 -8 -2 46 -15
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 -3 1 -4 -7 1 -5 0 0 -3 -16 2 -9 0
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 -10 5 -10 -15 -20 10 5 0 10 -15
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 -1 2 -1 0 -1 -3 -7 2 4 14
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 -11 5 5 -11 -20 -17 10 5 0 -20 -17
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 -7 1 1 8 9 -9 -7 -7 6 1 1
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 -1 1 6 -1 2 3 3 1 10 -2 0 0 2 11 -1 3
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 -1 2 9 0 -1 -3 -7 2 4 14
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 -2 1 1 -10 -2 -10 -19 2 10 15
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 -1 5 0 -1 5 -3 8 -9 10 -15 20 10 0
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 -3 4 0 4 5 -3 8 -9 10 -15 20 10 0
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 -5 1 1 -5 20 8 -8 -7 5
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 -1 2 0 0 -1 3 -3 6 4 6 2 4
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 -1 2 0 -1 2 -9 20 -2 -1 -7 3 0
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 -3 1 1 -5 -5 -3 1 7 9 -8 -7 -9 5 -5
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'none' 7 0 7 0 0
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 -4 1 1 -5 9 -8 -4 5 1
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 -10 5 -10 7 9 -20 10 5 0 -20
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 -5 1 14 1 3 -5 1 7 9 2 -7 -9 5
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 -5 3 6 3 -5 9 -8 -7 5
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 -1 1 -1 1 -5 0 0 -2 -16 2 -9 0 -9 -5
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 -19 5 5 8 -19 10 5 0 -19
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 -2 4 10 5 10 -5 4 15 11 -8 -2 0 -15 10
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 -3 2 0 0 -3 -8 4 4 6 2 0
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 -2 1 1 2 3 4 5 6 7 -2 -4 -6 -20 20 3 1
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 -1 5 0 -1 5 7 -9 18 10 -16 11 20 -3 -1
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 -10 3 -10 3 10 5 0 -20
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 -1 2 9 5 -1 -3 -7 2 4 14
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 -2 11 -20 -19 -15 -5 15 11 -8 14 -2 -15
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 -2 1 1 -10 -2 0 2 8 10 15 1
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 -10 10 -10 -20 -20 10 0 0
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 -1 5 0 -1 5 -3 7 -9 10 -15 5 20 -17 10
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 -1 2 0 0 -1 3 2 3 10 -2 0 0 2 -1 -2
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 -2 1 1 10 2 -10 -2 15 2 0 2 9 1 10
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 -2 3 3 0 0 -2 -3 -2 -9 4 -2 0
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 -5 4 -19 5 -5 4 16 11 -8 5 15 11 -15 5 5
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 -2 5 -20 5 10 -5 15 11 -8 10 -2 -14 5
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 -1 1 1 -1 5 -3 7 6 -15 20 -3 -15 -3
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 -3 2 0 0 -3 -7 -9 2 4 6 0
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 -2 4 15 -19 5 10 -5 4 15 11 -8 -2 11 -15
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 -7 1 1 3 5 1 7 9 -8 2 -7 -9 5
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 -7 1 1 8 9 7 -8 -7 -7 5 1 1
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 -2 4 -19 5 10 -5 4 15 11 -8 -2 11 5 5
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 -2 5 -20 5 -3 10 -5 15 11 -2 -15 -2
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 -3 4 0 -15 0 -3 -7 4 6 -3
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 -1 2 0 0 -1 2 20 -2 -1 -6 0 2
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 -1 1 0 0 -1 -16 -8 2 1 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 -1 2 0 0 -1 3 -8 2 -2 0 -5 0 -2 0 0
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 -2 2 2 -10 -2 0 2 10 15 -2
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 -10 10 -11 -10 -20 10 0 -20 10
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 -1 4 -3 0 -1 -3 -7 4 -8 0 -2 -3
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 -2 1 -20 -10 -2 0 -19 -20 3 2 -6 8 15 1
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 -10 4 6 -10 -20 10 4 0 6
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 -10 5 5 -10 -20 10 5 0 -20 5
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 -5 5 6 5 -5 -16 -17 8 -8 -7 19 5 6 -7
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 -1 1 0 0 -1 3 -8 1 -2 0 0 7 2 -3 1
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 -2 2 0 -2 2 -9 20 -2 0 3 0 2
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 -2 1 1 10 2 3 -10 -2 2 0 -20 9 1 10 15
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 -1 2 0 0 -1 3 2 3 0 10 -2 0 0 2 -1 -2
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 -2 2 12 -2 0 2 -6 2 15
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 -2 5 -20 5 10 -5 15 11 12 16 -2 -15
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 -2 5 -20 5 10 -5 15 11 -7 15 14 -2 -15
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 -2 1 -10 -2 0 -19 2 -6 8 15 1 0 0
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 -1 2 9 0 -1 -3 -7 2 4 14 -7
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 -7 1 1 3 5 1 -7 7 9 -8 2 -7 5
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 -1 1 0 -1 3 -8 1 -2 0 0 2 -3 1 3
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 -1 2 -1 0 -1 -3 -7 2 4 14 0
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 -1 2 -1 0 0 -3 -7 -9 2 4 6 6
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 -5 1 6 1 4 -5 7 8 -8 -7 5
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 -20 10 -41 -20 10 0
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 -2 4 -19 5 10 -5 4 15 11 -9 7 -2 -15
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 -1 1 0 6 -1 2 1 10 -2 0 0 2 11 -1 3 11 0
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 -11 5 -20 -11 -20 -17 10 5 0 -20 -17
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 -1 1 0 -8 0 -1 3 -8 1 -2 0 2 -3 1 1 3
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 -1 2 0 -1 3 -3 6 4 6 2 -5 6 2 6
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 -2 4 -19 5 10 -5 4 -8 11 -2 -15
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 -1 1 -7 1 -3 -7 -1 15 -7 2 4 6
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 -1 2 0 0 -1 2 3 20 -2 0 0 2 2
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 -10 5 15 -10 7 -20 10 5 -20
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 -5 10 -20 10 -5 15 11 -8 -15
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 -10 5 -10 -15 -20 10 5 0 5
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 -1 2 0 0 -1 2 9 20 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 -2 2 0 -2 2 -9 20 -2 0 3 0 2 0
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 -1 2 -1 0 0 -3 -7 -17 2 4 6 6
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 -1 1 0 0 -1 -8 1 -2 0 0 2 1
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 -1 1 0 0 -1 2 0 1 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 -3 2 2 10 4 6 -10 11 -3 -5
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 -1 2 0 -1 3 -3 6 4 7 2 -5 6 2 6
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 -1 1 0 0 -1 3 -8 -41 1 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 -1 1 0 0 -1 3 -5 3 1 10 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 -1 1 -1 2 3 3 1 10 -2 0 0 2 11 -1 3 11
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 -3 2 0 0 -3 -7 -9 2 4 6 0 2
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 -1 2 46 -41 4 2 -1 -5 -2 4 -10 -73 2
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 -11 1 5 -11 1 -17 10 5 0 -20 -17
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 -5 1 1 0 3 -5 1 7 9 2 -9 -41 5
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 -8 2 0 0 -8 4 4 6 2 0
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 -3 2 0 5 -3 -7 -9 2 4 6 6
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 -10 2 -10 -20 -20 2 4 0
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 -5 1 1 0 3 -5 1 7 9 2 -9 -41
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 -1 2 -1 -5 0 0 -2 -16 2 -9 0 -9 -5
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 -1 2 0 0 -10 -1 2 9 3 20 -2 0 -7 0 3 20
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 -5 1 1 0 3 -5 1 7 9 20 -9 -41 5
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 -19 5 8 -19 10 5 0 -20
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 -1 2 0 0 -1 2 3 20 -2 0 -7 0 15 3 20 20
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 -5 1 1 0 -5 7 0 2 -7 5 7
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 -3 1 -17 2 4 -10 -9 1 -3 -5
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 -1 1 20 0 -1 2 1 -2 0 0 2 -2
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 -1 2 46 -41 77 -1 -5 -2 4 -10 2
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 -7 4 15 -10 4 20 7 -7 -20 10 5 0 -20 10
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 -2 1 1 2 3 4 5 6 9 7 -2 -4 -6 5
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 -10 4 6 -10 -20 10 4 0 -20
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 -3 5 0 5 -3 7 -9 10 -15 20 -3 10
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 -5 1 1 10 8 -5 -8 -7 -7 5 1 -8
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 -5 1 3 -5 1 7 9 -8 -7 -9 5 1
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 -1 3 -1 -3 -9 -14 3 -15 20 -9 -9
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 -2 1 5 1 2 3 4 5 6 7 -2 -4 -6 5 2
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 -2 2 6 2 3 10 20 20 6 7 -2 -4 -6 7
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 -1 1 -10 -2 0 -19 2 -6 -1 15 1 0 0
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 -4 2 0 0 9 -4 -7 2 4 6
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 -10 5 5 -10 -20 10 5 0 -20 5 5
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 -1 2 4 0 0 -1 3 -3 6 4 6 2 4
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 -7 1 1 10 8 9 -8 -7 -7 5 1 -8 9
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 -1 1 0 0 -1 3 2 3 1 -19 -2 0 0 2 -1 0
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 -1 4 0 0 -1 -3 -7 -2 4 -2 0 -2 -2
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 -5 1 1 3 -5 2 7 9 -8 -7 -9 5 1
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 -2 5 -19 5 10 -19 15 11 -8 -2 -15 11 -15 15
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 -3 1 2 4 6 -10 -9 1 -3 -5 -10
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 -10 5 6 -10 -19 5 0 -21 -20 -20
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 -2 1 1 10 2 -10 -2 2 0 9 1 10 15
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 -7 1 9 2 -7 -7 5 1 9
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 -4 1 1 2 3 -14 4 6 7 -15 -4 -6 5 -4 7
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 -1 2 6 -1 2 3 3 10 -2 0 2 11 -1 3
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 -2 5 -19 5 10 -5 16 11 -9 -2 -15
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 -7 1 1 3 5 1 7 -8 2 -7 -9 5
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 -1 1 0 0 -1 3 -8 2 1 -2 0 0 1
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 -1 2 -1 0 0 -3 -7 -9 2 4 6 5
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 -11 5 -11 -20 10 5 0 -20
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 -1 2 0 0 -1 -3 -7 2 4 0 6 -7 -7
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 -1 1 0 1 -1 3 -9 -41 1 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 -4 5 5 -10 -20 10 5 -4 0 -20
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 -1 1 0 0 -1 3 2 3 1 -19 -2 0 0 2 -1 1 0
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 -7 1 9 -7 -19 -7 -16 -7 2 5 0 1
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 -5 1 0 1 -5 2 9 -8 16 -7 5 1 -7 -8
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 -1 1 0 -8 0 -1 3 -8 1 -2 0 2 -3 14 1 1 3 -8
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 -3 2 0 -3 -7 -9 2 3 8 -9 6
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 -2 1 1 2 3 10 5 6 7 -2 -4 -6 7
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 -1 2 0 0 -1 3 -2 6 4 6 2 4
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 -2 4 15 -19 5 10 -5 16 4 15 11 -8 -2 11 -15
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 -1 2 0 0 -1 2 -20 20 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 -5 1 -7 1 -5 0 0 -16 2 -9 0 0
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 -5 1 -7 1 -5 0 0 -16 2 -9 0
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 -5 1 6 1 3 -10 -5 7 9 -8 -7 -9 19 5 -9
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 -2 2 5 11 2 3 4 5 6 7 -2 -4 -6 5
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 -2 4 -7 0 -7 4 6 -2
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 -1 1 0 0 -1 3 -8 1 -2 0 0 7 2 -3 1 1
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 -2 1 -7 1 -5 0 0 -2 -16 -20 2 -9 0 -15 -5
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 -2 4 10 5 10 8 4 15 11 -8 -2 0 -15 10
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 -2 1 1 -10 -2 0 2 9 10 15 15
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 -1 1 1 10 0 0 -1 0 0 0
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 -1 1 0 0 -1 3 2 3 46 1 10 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 -2 1 -10 -2 0 1 2 10 15 15
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 -19 5 5 8 20 10 5 0 -19
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 -7 1 1 8 9 -9 -7 -7 15 1 1
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 -1 1 0 0 -1 3 -1 2 1 7 -19 -2 0 0 2 -1 0 2
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 -1 1 0 -1 3 2 1 -2 0 0 2 2
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 -2 1 5 -17 1 2 3 4 5 6 7 -2 -4 -6 5 2 2
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 -1 1 -1 0 1 -3 -7 -17 2 4 6 6 -7
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 -1 1 0 0 -15 3 2 3 1 10 -2 0 0 2 -1 -2
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 -2 1 1 2 3 10 5 20 6 7 -2 -4 -6
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 -2 8 -10 -2 0 -6 8 10 15
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 -19 5 6 5 8 -19 10 5 0 -20
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 -1 2 0 0 -1 2 3 20 -2 0 -7 0 2 2
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 -1 5 -1 5 -3 7 -9 10 -15 10 10 -9
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 -2 4 -19 5 10 -5 4 15 11 -8 -2 11 -8 -15 15
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 -2 5 -20 5 -3 10 -5 15 11 -2 14 -2 -2 -2
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 -5 1 6 1 3 9 -5 7 8 -8 -7 5
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 -5 1 1 3 -5 1 7 9 2 -9 -41 5 -41
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 -2 1 0 0 3 -8 2 1 -2 0 0 2 2 2
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 -3 2 0 -3 -7 -9 2 3 8 6 6 -7
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 -10 1 -10 -20 -20 1 3 0
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 -5 4 -19 5 -5 4 16 11 -8 5 15 11 -15 5 5 11
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 -6 5 -6 8 -19 10 5 0 -20
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 -3 1 4 6 -10 1 -3 0 1
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 -7 1 1 3 5 1 7 9 -8 2 -7 -9 5 5
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 -1 4 0 0 -1 -3 -7 -2 -9 4 -2 0 -2
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 -5 3 3 -5 7 9 -8 -15 -7 -9 5
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 -5 5 6 -5 7 8 -8 -7 5 6 7 -8
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 -5 1 -7 1 -5 0 0 -16 2 -9 0 1
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 -1 2 0 -1 3 -3 6 4 2 -5 6 2 6
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 -1 1 -1 15 0 14 -3 2 -8 2 6 1 2 0 0
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 -1 1 0 0 -1 3 2 3 46 1 10 -2 0 0 2 -2
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 -2 2 -73 -2 0 2 8 10 15 15
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 -11 5 -20 -11 -20 -17 10 5 0 -20
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 -2 4 -20 5 10 -5 4 11 12 16 -2 -15 16
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 -1 1 -1 2 3 3 1 10 0 0 2 11 -1 3 11
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 -2 2 12 -2 2 -6 2 15
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 -5 1 1 -5 20 8 -8 -7 4
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 -2 2 -20 -5 0 0 -5 -2 -16 2 -9 0 -5
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 -10 5 -10 -15 -20 10 5 0 5 -20
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 -2 1 1 -10 -2 46 0 2 9 10 15 15
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 -10 1 0 1 -10 -10 -19 2 10 15
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 -1 5 -1 5 -3 7 -9 10 -15 20 -3 5
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 -1 1 -8 1 -1 2 3 20 -2 0 -7 0 3
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 -10 5 -21 5 -10 -20 10 5 0 -20 5
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 -1 2 -1 3 -3 6 4 7 2 -5 6 2 6
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 -1 1 0 0 -1 3 -1 -19 2 1 7 -19 -2 0 0 2 -1 0 2 2
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 -2 4 15 -19 5 10 -5 4 11 -8 -2 11 -15 15
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 -5 1 1 -5 0 0 -16 2 -9 0 0
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 -10 5 6 -19 12 -10 -19 5 0 -21 -20 -20 0
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 -1 1 0 0 -1 3 2 3 1 7 -19 -2 0 14 2 -1 0 1
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 -1 1 0 0 -1 3 2 3 1 7 -19 -2 0 14 2 -1 0 1 -2
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 -1 1 -1 15 0 14 -3 2 -8 2 77 1 2 0 0 -1
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 -2 4 10 5 10 -5 4 15 11 -8 -2 0 18 -15 -8 16 10
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 -5 5 6 5 -5 -16 8 -8 -7 5 6 -7 6 -7
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 -10 10 -10 -20 10 0 10
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 -1 2 0 0 12 -1 2 3 20 -2 0 -7 0 2 0
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 -2 5 -19 5 10 -19 15 11 8 -8 -2 -15 11 -15 15
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 -5 4 4 6 5 -5 -16 8 -8 -7 5 4 6 -16
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 -19 5 7 -19 10 5 -20
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 -5 1 1 -5 9 -8 -7 -7 1 -5
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 -5 1 3 -5 2 7 9 -8 -7 -9 5 1
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 -5 5 -5 0 5
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 -5 5 -5 0 5 0 -5
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'none' $'none' 0 0 0
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 -1 $'none' -1 -2 -3
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'none' 1 1 2 3
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 -1000000 1000000 -1000000 0 1000000
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 -1 $'none' -9 -6 -3 -1 -8
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 -10 $'none' -10
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 -5 10 -5 10
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'none' 1 1 2 3 4
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 -1 1 0 0 -1 2 1 2 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 -3 1 3 2 4 6 -8 -10 1 -3 -5 3
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 -1 $'none' -2 -4 -6 0 -4 -10 0 -1
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 -1 1 0 -1 -1 2 1 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 -5 1 7 1 3 -5 7 9 -8 -7 -9 5
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 -1 1 0 2 -1 -1 2 1 -2 0 0 2 0
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 -1 5 0 -1 5 -3 7 -9 10 -15
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 -1 1 0 0 -1 2 1 -2 0 0 2 -1
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 -10 5 -10 -15 -20 10 5 -20 0
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 -2 5 -20 5 10 -5 -4 15 11 -8 -2 -15
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 -2 5 -20 5 10 -5 16 -4 15 11 -8 -2 -15
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 -1 1 0 2 -1 -1 2 1 -2 0 0 2 0 0
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 -2 5 5 10 -5 15 11 -2 -15
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 -1 1 0 2 -1 -1 2 1 -2 0 0 8 2 0
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 -1 $'none' -2 -4 -6 0 -4 -10 0 -1 -10
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 -2 5 5 10 -5 15 6 -2 -15
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 -2 5 -20 5 -5 -4 15 11 -8 -2 -15 -20
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 -3 1 2 4 1 6 -8 -10 1 -3 -5
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 -5 1 1 3 -5 7 9 -8 -7 -9 5 -9
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 -3 1 3 2 4 6 -8 -10 1 -3 -5 3 3 3
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 -1 1 0 2 -1 -1 2 1 -2 0 -7 2 0 0 0
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 -1 1 0 2 -1 -1 2 1 -2 -1 0 8 2 0
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 -1 1 0 2 -1 -1 2 1 -2 0 -7 2 0 0 0 -7
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 -3 1 2 4 6 -8 -10 1 -3
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 -1 1 0 -1 -1 2 1 -2 -1 0 8 2 0
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 -1 2 0 2 -1 -1 2 -2 0 0 2 0 -1
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 -1 1 0 2 -1 -1 2 1 8 -2 0 -7 2 0 0 0 -7
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 -3 1 2 4 6 -10 1 -3 -5
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 -3 1 2 4 6 -10 1 -3 -5 1
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 -2 5 -20 5 -5 -4 15 11 -8 -2 -15 -20 -20
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 -1 2 0 2 -1 -1 2 -2 0 0 2 0
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 -2 10 -20 0 10 -5 15 11 -8 -2 -15
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 -1 1 0 -1 2 -1 -1 2 1 -2 -1 0 8 2 0
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 -1 $'none' -2 -4 -6 -4 -10 -8 0 -1 -6
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 -1 2 0 -4 0 -1 -1 2 -2 0 0 2 0 -4
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 -1 16 -2 -4 -6 16 -4 -10 0 -1
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 -3 5 0 5 -3 7 -9 10 -15 6 20
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 -1 5 0 -2 -1 5 -3 7 10 -15
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 -2 5 -20 0 -5 5 15 11 -2 -15 -20
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 -1 16 -1 -4 -6 16 -4 -10 0 -1
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 -2 1 1 5 -5 -4 15 11 -8 -2 -15 -20
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 -3 1 2 4 1 6 -8 -9 -6 -3 -5
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 -3 1 2 5 6 -10 1 -3 -5 1
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 -10 5 -10 -15 -20 5 -20 0 0
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 -3 1 2 5 6 -10 1 -3 -3 -5 20
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 -1 1 0 2 -1 -1 2 1 8 -2 0 -7 2 2 0 0 0 -7
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 -2 1 1 2 3 5 6 7 -2 -4 -6
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 -1 1 0 2 -1 -1 2 1 8 -2 0 -7 2 2 0 0 0 -7 -7 -7
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 -2 1 1 2 3 5 4 5 6 7 -2 -4 -6 6
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 -3 1 3 2 4 6 -8 -10 1 -3 -5 3 -10
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 -1 1 2 -1 -1 2 1 -2 0 0 2 0 0
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 -1 1 1 2 3 5 -1 6 7 -2 -4 -6
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 -1 1 0 2 -1 -1 2 1 15 -2 -1 0 8 16 0
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 -1 1 -6 0 0 -1 2 1 2 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 -4 1 3 2 4 6 -8 -10 1 -4 -5 3
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 -6 1 1 2 -6 3 5 -8 6 7 16 -6
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 -1 1 0 2 1 -1 -1 2 1 -2 0 2 0 0 0 -7 -7
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 -1 2 0 2 -1 -1 2 -2 0 0 2 -3
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 -1 1 0 -1 -1 2 1 -2 -1 0 8 2 0 1
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 -10 4 -10 -15 -20 4 10 0
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 -10 5 -10 -15 -20 10 5 -20 0 0
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 -2 10 -20 0 10 -5 15 11 0 -8 -2 -15
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 -1 1 0 2 -1 -1 2 1 8 -2 0 -7 2 2 0 0 3 0 -7 0
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 -2 4 -20 5 -5 15 11 4 -2 -15 -20 -20
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 -2 11 -20 0 -5 -20 15 11 -2 -15 -20
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 -3 1 3 2 4 6 -8 -7 -10 1 -3 -5 -4 3 -10 -8
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 -3 5 0 5 6 -3 7 -9 10 -15 6 20 20
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 -1 1 0 0 -1 2 1 2 -2 0 8 2
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 -1 1 0 2 -1 -1 2 1 -2 -1 0 8 2 0 1 0
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 -1 1 0 2 -1 -1 2 1 8 -2 0 -7 2 2 0 0 -7 -7 -7
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 -3 1 2 5 6 -10 1 -3 -5 20
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 -1 1 2 -1 -1 2 1 -2 0 2 0 0
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 -1 1 0 2 -1 -1 2 2 1 -2 0 -7 2 0 0 -7
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 -2 4 -20 5 10 -5 15 11 -8 -2 4 -15
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 -3 1 3 2 4 6 -8 -10 1 -3 -5 3 -8
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 -10 5 -10 -15 -20 -15 10 5 0
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 -6 1 7 1 3 -20 7 9 -8 -6 -9 5 -8
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 -1 1 -1 -1 2 1 -2 0 0 2 0 0
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 -1 1 0 0 -1 2 1 2 -2 0 0 2 0 2
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 -1 1 0 -1 2 -1 -1 2 1 -2 -1 0 8 2 0 0
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 -1 1 0 0 -1 2 1 2 -2 0 0 2 0 2 2
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 -1 2 0 -1 5 -3 7 -9 10 -15 2
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 -3 1 2 4 1 6 -8 -9 -6 -3
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 -3 1 3 2 4 6 -8 -10 1 -3 -5 3 3
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 -2 1 2 4 6 -8 -10 -2 1 -3
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 -7 5 -7 -10 -15 -20 10 5 -20 0 0 -15
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 -1 $'none' -2 -4 -6 0 -4 -10 0 -1 -10 -10
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 -3 1 2 4 6 -10 1 -3 -5 0
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 -1 1 0 2 -1 -1 2 1 8 -2 0 -7 2 2 0 0 -7 -7 0
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 -2 1 1 2 -6 3 5 -8 6 -2 16 -6
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 -3 1 3 2 4 6 -8 -7 -10 1 -3 -5 -4 3 -8
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 -3 1 2 4 6 -8 4 1 -3 -5 4
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 -3 1 3 2 4 6 -8 -10 1 -3 -5 3 3 0 3
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 -1 1 -6 0 -1 2 1 2 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 -1 1 0 2 -1 -1 2 1 8 -2 -95 0 -7 2 2 0 0 0 -7 0 8
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 -4 1 2 7 1 3 -5 7 9 -8 -7 -9 -4 5
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 -3 1 2 5 6 2 1 -3 -5 1
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 -3 1 2 5 6 2 -95 -3 -5 1
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 -10 5 -10 -15 -20 10 5 -20 -19 0
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 -10 5 -10 -15 -20 10 5 -15 -20 0 -10
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 -10 4 -10 -20 -15 -20 4 10 0
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 -1 2 0 -1 5 -3 0 7 -9 10 -15 2 5
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 -3 1 2 -10 4 1 6 -8 -9 -6 -3 -5
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 -2 10 -20 -5 10 -5 16 -4 15 11 -8 -2 -15
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 -10 5 -10 -15 -11 9 10 5 -20 0
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 -3 1 2 11 4 6 -10 1 -3 -5 10 1
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 -3 1 2 4 6 -8 -7 -10 1 -3 -5 -4 3 -8 -3 -3
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 -3 1 2 2 4 6 -8 -10 1 -3 15 3 3 0 3 4
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 -1 5 0 -1 5 -3 7 -9 10 20
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 -3 1 2 5 6 -10 1 -3 -5 20 2
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 -3 1 2 -10 4 1 6 -8 -9 -6 -3 -5 2
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 -10 4 -10 -15 -20 4 10 0 10 4 -10
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 -1 1 0 2 -1 -1 1 8 -2 -95 0 -7 2 2 0 0 0 -7 0 8
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 -3 1 3 2 4 6 -8 -10 1 -3 -5 3 3 4
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 -1 5 0 -1 5 -3 7 -9 20 -3
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 -2 1 1 2 10 3 5 -8 6 -2 16 -6 6
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 -2 2 -20 0 -5 -20 15 11 -2 -15 2
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 -3 1 3 2 4 6 7 -10 1 -3 -5 3 3
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 -2 5 -20 5 -5 -4 15 11 -8 -2 -15 -20 -20 -5
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 -10 5 -10 -15 -20 10 5 0 0 -20 -10
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 -2 1 2 4 6 -8 -10 -2 1 -3 6 -2
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 -3 2 3 2 4 6 -8 -10 20 -3 -5 3 3 0 3
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 -1 1 2 -1 -1 2 1 0 0 2 0 0
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 -1 1 0 2 -1 -1 2 1 8 -2 0 -7 2 2 0 0 0 -7 0
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 -1 1 0 0 -1 1 2 1 2 -2 0 0 2 0 2 2
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 -3 2 3 2 4 6 -11 -10 2 -3 -5 3 2
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 -1 2 0 -1 5 -3 7 -9 10 -15 -16 2
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 -1 1 0 0 -1 2 1 2 -2 -1 0 2 0 2
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 -2 5 -20 5 10 -5 15 11 -8 -2 -15 14
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 -3 1 2 5 5 6 6 -10 1 -3 -5
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 -1 1 0 -1 2 1 -2 -1 0 8 2 0 1
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 -3 1 2 4 -8 -10 1 -3 -5 -4 3 -8 -3 -3
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 -2 1 1 2 10 3 5 -8 6 -2 -6 6 1
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 -1 1 0 2 -1 -1 2 1 -2 0 -7 2 0 0 0 -11 -7
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 -2 10 -20 0 10 -5 15 11 0 -4 -2 -15
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 -1 $'none' -2 -4 -6 0 -4 -10 0 -1 -10 -10 0
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 -1 1 0 -1 2 -1 -1 -1 2 1 -2 -1 0 8 2 0 0
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 -3 1 2 4 6 -8 4 1 -3 -5 4 -3 6
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 -2 4 -20 5 10 -5 15 11 -8 -2 4 -15 -20
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 -3 5 0 5 6 -3 7 -9 -4 10 -15 6 20 20
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 -1 5 0 -1 -10 5 -3 -9 10 -15
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 -5 2 3 2 4 6 -11 -10 2 -5 3 2
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 -1 5 0 -1 -10 5 -3 10 -15
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 -3 1 2 5 5 6 6 3 -10 1 -3 -5
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 -4 1 3 2 4 6 -9 -10 1 -4 -5 3
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 -2 1 1 2 10 3 5 -8 6 -2 -6 6 1 6
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 -1 1 0 2 -1 2 1 15 -2 -1 0 8 16 0 0 -1
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 -3 1 2 4 6 -8 -10 1 -3 -5 1
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 -2 5 -20 5 -5 -4 15 20 11 -8 -2 -15 -20
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 -1 16 -2 -4 -6 16 -4 -10 0 -1 -4
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 -1 1 2 -1 -1 2 1 -2 0 9 0 2 0 0
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 -15 5 -15 -20 5 -20 0
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 -1 $'none' -2 -4 -6 -20 -4 -10 -2 0 -1 -6
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 -2 1 1 5 -5 -4 15 11 -8 -2 -15 -20 3
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 -3 5 5 6 -3 7 -9 -4 10 -15 6 20 20
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 -2 1 2 4 6 -10 -2 1 -3
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 -3 1 2 5 -6 15 6 3 1 -3 -5 6
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 -5 1 3 2 4 6 -8 -10 1 -5 -5 3
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 -2 1 1 9 2 10 10 3 5 -8 6 -2 -6 6 -4 1
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 -3 1 2 2 4 6 -8 3 -10 1 -3 15 3 3 0 3 4
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 -3 4 4 6 -10 -3 -5 -5
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 -6 1 7 1 -10 3 -20 7 9 -8 -6 -11 -9 5 -8
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 -3 1 2 5 6 -10 1 -15 20 -3 -5 20
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 -1 7 0 -1 -3 7 -9 10 -15 20
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 -3 2 2 5 6 -10 -19 -15 20 -3 -5 20
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 -3 1 9 5 6 2 1 -3 -5 1
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 -2 1 -20 5 10 -5 16 -4 15 11 -8 -2 1
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 -1 1 -15 85 0 0 -1 2 1 2 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 -3 1 2 4 1 6 -9 -6 -3 -5
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 -3 4 4 5 -10 -3 -5 -5 4
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 -1 1 0 -1 -1 1 8 -2 0 -7 2 2 0 7 0 0 -7 -7 -7
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 -2 5 -20 5 10 -5 -4 15 11 -8 -2 -15 5
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 -4 1 3 2 2 4 6 -8 -10 1 -4 -5 3
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 -1 1 0 2 -1 -1 2 1 -2 0 0 2 0 0 0
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 -3 1 2 4 6 -10 1 -3 -5 -3
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 -1 1 0 2 -1 -1 2 1 8 -2 0 -7 2 2 0 0 0 -7 -7 0
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 -1 1 0 -6 2 -1 -1 2 1 8 -2 -95 0 -7 2 2 0 0 0 -7 0 8
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 -3 1 -15 2 4 1 6 -9 -6 -3
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 -1 2 0 2 -1 -1 2 0 0 2
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 -8 1 2 4 6 -8 -10 1 8
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 -2 4 -20 5 10 -5 15 -6 11 -8 -2 4 -15
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 -10 5 -10 -15 -20 10 5 -20 -15 -20 0 -10
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 -1 1 0 -1 2 -1 -1 -1 2 1 -2 -1 0 8 2 0 0 -1
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 -1 2 2 -1 -1 2 0 0 2 0 -1
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 -3 2 2 5 6 -10 -19 -15 20 -3 -3 -5 20
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 -2 1 1 9 2 10 10 3 5 -8 5 -2 -6 6 -4 1
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 -3 1 2 2 4 6 -8 3 -10 1 -3 15 3 3 0 3 4 3 15
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 -5 1 3 2 4 6 -8 -10 1 -5 -5 3 -5
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 -2 5 5 6 -3 -2 7 -9 -4 10 -15 6 20 20
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 -2 2 5 6 -3 -2 7 -9 2 -4 10 -15 6 20 20 6
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 -2 1 -2 2 5 5 6 4 -10 1 -3 -5 6
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 -2 1 1 9 2 -16 10 3 6 -8 5 -2 -6 6 -4 1
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 -1 1 0 0 2 -1 2 1 2 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 -1 1 0 2 -1 -1 2 1 8 -2 0 -7 2 2 0 0 0 -7 1
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 -3 1 3 2 4 6 -8 -10 1 -3 -5 3 6 3 3
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 -1 1 2 -1 -1 -95 2 1 0 0 2 0 0
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 -1 1 2 4 -8 -7 -10 1 -3 -1 -4 3 -8 -3 -3
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 -2 11 -20 0 -5 -20 15 11 -2 -15 -20 -20
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 -1 1 0 -1 -1 2 1 -2 0 -1 0 8 2 0 1 1
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 -1 $'none' -2 -4 -6 -4 -10 -9 0 -1 -6
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 -1 1 0 2 -1 -1 2 1 8 -2 0 -7 2 2 0 0 3 0 -7 0 0
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 -3 1 2 5 6 -10 1 -15 20 -3 -5 20 -15
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 -3 1 2 4 6 -10 1 -3 9 1
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 -3 1 3 2 6 -8 -7 -10 1 -3 -5 -4 3 -10 -8
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 -1 1 0 -1 -1 1 8 -2 0 -7 2 2 0 7 0 0 -7 -7 -7 0
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 -1 5 0 -2 -1 5 -3 7 -2
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 -3 2 0 5 -3 7 10 -15 -16 2
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 -3 1 2 5 6 -10 1 -15 20 -3 -5 20 8 -15
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 -3 1 2 4 1 6 2 -9 -6 -3 -5 -9
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 -3 1 3 2 6 -8 -7 1 -3 -5 -4 3 -10 -8
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 -5 1 3 2 4 6 -9 -10 1 -5 -5 3
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 -2 1 1 2 10 3 -16 11 6 -2 16 -6 6
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 -2 10 -20 0 10 -5 15 11 -2 -15
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 -9 4 -10 -15 -20 -9 4 10 0
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 -1 1 0 2 -1 2 1 15 -2 4 0 8 16 0 0 -1
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 -1 2 2 -1 2 0 0 2 -1
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 -1 1 0 2 -1 2 1 15 -2 4 0 8 16 0 -7 -20 -1
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 -4 1 3 6 4 6 -9 -10 1 -4 -5 3
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 -4 5 -20 5 -5 -4 15 11 -8 -15 -20 -20 -5
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 -3 1 2 4 6 -8 4 1 3 -5 4 -3 6
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 -2 11 -20 0 -5 -20 15 11 -2 -15 -20 -20 -20
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 -3 1 3 2 6 -8 -7 -4 1 -3 -5 -4 3 -10 -8
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 -3 1 2 4 6 15 -8 -10 1 -3 -5 1 1
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 -3 1 2 6 1 6 2 -9 -6 -3 -5 -9
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 -3 1 2 -10 4 1 6 -8 -9 -6 -3 2 -5 2
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 -2 4 -20 5 10 -2 15 -6 11 -8 -2 4 -15
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 -2 1 1 2 11 3 5 -8 6 -2 -6 6 1
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 -7 5 -7 -15 -20 10 5 -15 -20 0 -10
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 -1 1 0 2 -1 -1 2 1 8 -2 0 -7 2 2 0 0 -7 0
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 -2 1 1 2 -16 10 3 6 -8 5 -2 -6 6 -4 1
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 -1 1 0 0 2 -1 2 1 8 -2 0 -7 2 2 0 0 0 -7 -7 -7
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 -4 1 3 2 6 -8 -7 -4 7 1 -4 -5 -4 3 -10 -8
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 -2 1 -20 5 10 -5 16 -4 15 11 -8 -2 1 1 -20
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 -1 1 0 2 -1 -1 1 8 -2 -95 0 -7 2 2 0 0 0 -7 0 8 1
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 -1 1 0 0 -1 2 1 2 -2 0 0 2 0 2 2 4
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 -1 1 0 -7 0 -1 2 1 2 -2 0 2 0 2
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 -9 5 0 5 6 7 -9 10 -15 6 20 20
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 -2 1 1 2 10 7 3 5 -8 6 -2 -6 6
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 -3 1 3 -95 6 -8 -7 -10 1 -3 -5 -4 3 -10 -8 -8
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 -3 1 2 2 4 6 -8 -10 1 -3
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 -3 4 4 5 -10 -3 -5 -5
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 -3 1 2 4 -8 -10 1 -3 -4 3 -8 -3 -3 -3
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 -1 1 0 2 -1 -1 2 1 8 -2 0 -7 2 0 0 -7 0 8
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 -3 1 3 2 6 -8 -10 1 -3 -5 3 6 3 3 6
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 -2 2 5 6 -3 -2 7 11 -9 2 -4 10 -15 6 20 20 6 6
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 -2 4 -20 5 10 -5 15 11 -8 -2 4 -15 -20 10
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 -2 5 -20 5 10 -4 -4 16 15 11 -8 -2 -15 15
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 -2 1 9 -20 5 10 -5 15 -6 11 1 11 -8 -2 4 -15
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 -8 1 2 -11 4 6 -8 -10 1 8
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 -1 1 2 -1 2 1 -2 0 0 2 0 0
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 -2 5 5 10 -4 -4 15 11 -2 11 -15
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 -1 $'none' -2 -4 -6 0 -4 -10 -10 0 -1 -10 -10 0
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 -1 2 0 -1 5 -3 7 -9 10 -15 -16 2 0
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 -3 1 2 4 6 -10 1 -3 9 85 1
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 -3 1 3 2 4 6 -8 -10 1 -3 -5 3 6 3 3 3
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 -1 1 0 2 -1 -1 2 1 8 -2 -95 0 -7 2 2 0 0 0 -7 0 8 2
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 -2 5 -20 5 10 -5 16 -4 15 12 -8 -2 -15
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 -1 1 0 0 -1 1 -2 0 0 2 0 -5 85 2
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 -3 1 2 2 4 6 -8 3 1 -3 15 3 3 0 3 4
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 -1 1 2 -1 2 1 -2 0 -4 0 2 0 0
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 -9 5 0 5 6 7 7 -9 10 -15 6 20 20
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 -5 1 1 3 -5 7 9 3 -8 -7 -9 5
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 -1 2 0 2 -1 -1 2 0 0 2 -3
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 -1 1 -1 -1 2 1 -2 -1 0 0 2 0 0
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 -3 2 0 -3 7 10 -15 -16 2
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 -3 5 0 5 -3 -9 10 -15 20
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 -2 5 -20 5 10 -5 16 -4 15 12 -8 -2 -15 -5
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 -3 1 3 -95 6 -8 -7 -10 1 -3 -5 -4 3 -10 -8 -6 -8
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 -1 5 0 -2 -1 5 -3 7 10 -15 -1
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 -1 2 2 -8 -1 2 0 0 2 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 -1 16 -2 -4 -6 16 -4 -10 0 -1 -4 -1
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 -3 1 3 2 6 -8 1 -3 -5 -4 3 -10 -8
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 -2 5 -20 5 -5 -4 11 -8 -2 -15 -20
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 -2 1 1 9 2 10 10 3 -10 -8 5 -2 -6 6 -4 1
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 -9 4 -10 -15 -20 -9 4 10 0 10 10
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 -2 1 1 2 10 3 5 -8 6 -2 -20 -6 6
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 -1 1 0 2 -1 2 1 -2 0 0 8 2 0
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 -8 1 2 -11 4 -8 -10 1 8
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 -2 5 -20 5 10 -5 16 -4 15 12 -8 -2 -15 -5 10
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 -3 2 0 5 -3 7 10 -15 -16 2 -16
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 -1 1 2 -1 -1 2 1 -2 0 0 2 0 0 -2
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 -2 1 1 2 3 5 6 7 -2 -3 -6 -6
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 -3 1 2 6 -10 1 -3 -5 -3
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 -9 4 -9 -10 -15 -20 4 0
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 -3 1 3 16 2 4 6 -8 -10 1 -3 -5 3 3 3 4 -8
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 -3 1 3 2 6 -8 1 -3 -5 -4 3 -10 -4
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 -3 2 3 2 4 6 -8 -10 0 -3 -5 3 3
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 -1 1 2 -1 -1 2 1 -2 0 2 0 0 0 0
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 -10 4 -10 -15 -20 10 5 0 0 -20 4 -10
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 -1 1 0 -1 2 -1 -1 2 1 -2 -1 0 8 2
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 -1 4 -1 -10 -16 -20 4 0
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 -2 5 -20 5 10 -4 -4 16 15 11 -8 -2 15
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 -1 1 0 0 -1 85 1 2 -3 0 0 2
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 -5 1 1 -5 7 9 -8 -7 -9 5 -9 1
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 -2 2 -6 0 2 2 2 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 -3 1 2 5 6 -10 1 -9 -3 -5 1 -10 -10
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 -4 1 2 7 1 3 -5 7 9 -7 -7 -9 -4 5
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 -2 5 -20 5 10 -5 16 -4 15 12 -8 -2 -15 -15
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 -1 5 0 -2 -1 11 5 -3 7 10 -15 -1
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 -15 5 -15 -20 10 5 -20 -19 0
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 -1 1 0 0 -4 -1 2 1 2 -2 0 0 2
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 -1 1 -15 85 0 0 -1 2 1 2 -1 0 0 2
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 -1 4 0 -1 4 -3 7 -9 20 -3
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 -8 1 1 -11 4 6 -8 -10 1 8
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 -2 1 1 2 10 10 3 5 -8 5 -2 -6 6 -4 1
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 -8 1 2 2 4 -8 -10 1
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 -1 1 0 2 0 -1 -1 2 1 8 -2 -95 0 -7 2 2 0 0 0 0 -7 0 8 -1 8
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 -1 1 -1 -1 2 1 -2 -1 0 2 0 0
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 -3 1 3 2 4 6 2 7 -10 1 -3 -5 3 3
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 -1 1 0 -1 -1 1 8 0 -7 2 2 0 7 0 -7 -7 -7
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 -6 1 7 1 7 -20 7 9 -6 -9 5 -8
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 -3 1 3 2 -9 -8 -7 -10 1 -3 -5 -4 3 -10 -8
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 -3 1 2 6 1 6 2 -9 -6 -3 -5 -5 -9 -6
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 -3 1 2 4 6 -11 4 1 3 -5 4 -3 6
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 -3 5 0 5 6 -3 7 -9 -4 10 -15 6 20 20 -3
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 -1 1 0 3 0 -1 2 1 2 -2 0 0 2 0 2 2 4 0 2
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 -1 1 0 2 -1 -1 2 0 0 1 -3
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 -2 1 1 2 10 3 -8 6 -2 -6 6 1
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 -2 5 -20 5 -5 -4 15 11 -8 -2 -15 -20 -20 5
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 -3 1 2 4 1 6 -8 -8 -9 -6 -3 -5
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 -2 2 2 4 6 -10 -2 -3
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 -2 1 1 2 10 10 3 5 -8 5 -2 -6 6 -4
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 -2 1 9 -20 5 10 -5 15 -6 11 1 11 -8 -2 4 -15 -15
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 -2 5 -20 5 10 -5 16 -4 15 -8 -8 -2 -15 -5
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 -3 1 3 2 4 6 -8 1 6 -3 -5 3 -8
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 -3 2 2 2 4 6 -8 3 -10 -3 15 3 3 0 3 4 4
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 -1 2 0 -1 5 -3 7 -9 10 -15 -16 2 -16
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 -3 1 2 -20 5 -6 15 6 11 3 1 -3 -5 6
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 -3 1 3 2 4 6 -8 -10 1 -3 -5 3 3 0 3 2
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 -1 5 0 -2 0 -1 5 -3 7 -2
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 -1 $'none' -2 -4 -6 -4 -10 0 -1 -4
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 -1 16 -1 -4 -6 16 -4 -10 0 -1 0
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 -3 2 2 2 6 -8 3 0 -3 15 3 3 0 3 4
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 -3 1 3 0 2 3 6 -8 1 6 -3 -5 3 -8
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 -20 5 20 -20 5 -20 0
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 -1 5 0 -1 5 -3 -9 10 -15
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 -2 1 1 9 2 10 10 3 5 -8 7 -2 -6 6 -4 0 1 -2
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 -4 1 2 7 1 3 -5 9 -8 -7 -9 -4 5
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 -1 $'none' -2 -4 -6 -4 -10 -8 0 -1 -6 -8
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 -1 16 20 -6 16 -4 -10 0 -1 16 -4 -1
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 -1 1 0 0 -1 2 1 2 -2 -1 0 2 1
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 -3 5 0 5 -3 7 -9 10 -15 7 20
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 -1 2 0 2 -1 -1 2 0 6 2
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 -3 1 2 11 6 -10 1 -3 -5 10 1
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 $'none' 5 20 7 5 0
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 -1 2 0 3 -1 -1 2 0 0 2
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 -8 5 0 5 6 7 7 -9 10 -15 -8 6 20 20 -15
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 -1 2 -1 2 -1 2 -4 0 2
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 -1 1 0 2 -1 -1 2 1 8 -2 -95 15 0 -7 2 2 0 0 0 -7 0 7 8 -2
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 -1 16 -2 -3 -6 16 -4 -10 0 -1 -4
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 -2 1 2 4 -8 -8 -10 -2 1 -3 6 -2
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 -9 4 0 5 7 -9 10 -15 4 7 20
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 -3 1 3 2 4 6 2 7 -10 1 -3 -5 3 -8
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 -3 1 2 4 6 -10 1 -3 5 -5 2
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 -1 1 0 0 -1 2 1 2 -2 0 3 8 2
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 -3 1 2 4 6 -8 -7 -10 1 -3 -5 -4 -8 -3 -3
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 -1 $'none' -2 -4 -4 -10 -8 0 -1 -6
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 -2 1 1 2 3 -3 5 -8 6 -2 16 6 1
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 -1 2 0 -4 0 -1 -1 2 -2 -16 0 2 0 -4
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 -1 1 0 2 -1 -1 2 1 -2 0 0 8 2 0 2
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 -1 2 0 2 -1 2 -2 0 0 8 2 0 2
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 -2 11 -20 -20 0 -5 -20 15 11 -2 -15 -20 -20 -20
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 -1 1 0 -1 2 -1 -1 2 1 -2 -1 0 8 2 1 0
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 -1 1 0 0 -1 9 1 2 -2 0 3 8 2
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 -3 1 3 2 6 -8 -8 -7 1 -3 -5 -4 3 -10 -8
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 -1 1 0 2 -1 -1 2 1 8 -2 0 -7 -1 2 2 0 0 0 -7 0
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 -2 5 -20 0 -5 -2 5 15 11 -2 -15 -20
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 -1 $'none' -2 -4 -6 -4 -10 -8 0 -1 -8 -8
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 -3 1 2 2 4 6 -8 -10 1 -3 6
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 -2 1 1 5 -5 -4 15 11 -8 -2 -15 -20 1
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 -1 $'none' -2 -4 -6 -4 -10 -8 0 -1 -8 -8 -8
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 -1 1 0 -1 -1 1 -4 8 -2 0 -7 2 2 0 7 0 0 -7 -7 1 -7 0
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 -3 1 4 1 6 -8 -9 -6 -3 -5
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 -1 2 0 2 -1 2 -2 0 0 8 2 0 2 0
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 -1 1 1 2 3 5 -1 7 -2 -4 -6
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 -2 1 1 5 -5 -4 15 11 -8 10 -2 -15 -20 -15
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 -2 4 -20 5 10 -5 15 11 -8 -2 4 85 -15
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
  check 1005 -2 4 -20 5 10 -6 15 11 -8 -2 4 -15 -20 5
  [ $? -eq 0 ] && echo "ok 1005 HEP_OK_TOKEN"
  check 1006 -1 2 0 -4 0 -1 -1 2 -2 -16 0 2 0 -4 -4
  [ $? -eq 0 ] && echo "ok 1006 HEP_OK_TOKEN"
  check 1007 -1 1 0 0 -1 -95 1 2 -2 0 3 8 2
  [ $? -eq 0 ] && echo "ok 1007 HEP_OK_TOKEN"
  check 1008 -4 5 -20 5 10 -5 -4 15 11 -8 -5 -15
  [ $? -eq 0 ] && echo "ok 1008 HEP_OK_TOKEN"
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
