source ./solution.sh

# check CASE EXPECTED [INT...]
# EXPECTED is the empty string when there is no 2nd smallest element.
check() {
  local c=$1; shift
  local expected=$1; shift
  local got status
  got=$(next_smallest "$@")
  status=$?
  if (( status != 0 )); then
    echo "case $c: got exit status $status with output '$got', expected status 0 with output '$expected'"
    exit 1
  fi
  if [[ "$got" != "$expected" ]]; then
    echo "case $c: got '$got', expected '$expected'"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 2 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 2 5 1 4 3 2
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $''
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'' 1 1
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 1 1 1 1 1 0
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 -35 -35 34 12 -45
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 2 1 2 3 4 5 6
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 8 10 8 14 9 7 15
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 -5 -5 -3 -2 -8 -1
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 3 2 2 2 2 2 2 3 3 3 3
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'' 4 4 4 4 4 4 4
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 3 2 2 2 3 3 3
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 5 5 5 5 5 1
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 5 7 6 5 4
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 1 0 0 0 0 1 1 1
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 -1 1 4 2 6 9 0 -1 -5
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 4 4 15 4 4 3 4 4 4
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 5 7 5 4 5
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 5 7 6 5 4 4
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 3 2 2 2 2 2 2 3 3 3 3 2
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 -1 1 4 2 6 9 0 -1 -5 1
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 1 5 5 5 -5 5 1
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'' 4 4 4 4 4 4 4 4
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 2 2 2 1 2 2 10 2 3 3 3 3
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 5 4 4 4 5 4 4 4
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 -1 1 4 10 6 9 0 -1 -5 1 -1
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 -1 1 4 2 6 9 0 -1 -5 -5
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 4 4 15 4 4 3 4 4 4 4
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 2 5 5 2 5 5 1 5 5
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 5 6 5 5 5 1
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 1 5 5 5 -5 5 1 1
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 2 5 2 5 2 5 5 5 1 5 5
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 1 -5 5 5 5 -5 5 1
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 3 9 2 2 2 3 3 3
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 4 7 -2 10 4
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 9 10 8 14 9 15
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 8 13 10 8 14 9 7
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 -1 3 1 4 2 6 9 0 -1 -5 -1
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 3 2 2 2 2 2 2 3 3 3 3 2 2
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 5 7 6 5 4 8 4
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 2 2 2 2 2 1 1 3 3 3 3 2 2
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 5 5 2 5 5 14 5 5
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 8 10 8 14 7 9 7 15
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 2 2 2 2 2 3 1 1 3 3 3 3 2 2 2
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 4 7 15 4 4 3 4 4 4 4
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 -1 2 6 9 0 -1 -5 -5
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 2 2 2 2 2 3 1 1 3 3 3 3 2 2 2 1
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 2 5 2 5 2 5 5 10 5 1 5 5
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 5 4 4 4 4 5 4
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 5 6 6 5 5 5 1
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 8 8 14 7 9 7 15
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 3 2 2 2 2 2 2 3 3 3 3 2 3
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 5 4 4 4 4 4 5 4 4
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 8 10 8 14 7 9 7 7
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 4 7 15 4 4 3 4 4 4 4 3 15
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 9 10 8 14 9 14
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 5 4 4 15 4 4 5 4
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 5 4 4 5 10 4 4 10
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 59 8 8 14 7 9 7 15 7
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 6 6 5 5
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 -1 1 4 2 6 9 0 -1 -5 9
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 8 10 8 14 9 7 10 15
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 5 4 4 15 4 4 5 4 4
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 1 5 5 5 5 -5 5 1
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 3 2 2 2 2 2 2 3 4 3 3 3
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 8 10 8 14 9 7 15 9
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 4 15 4 4 3 4 4 4
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 2 2 2 2 2 3 2 1 3 3 3 3 2 2 2 1
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 -5 1 4 2 6 -6 9 -5 9 9
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 4 7 15 4 3 4 4 4 4 3 15
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 5 7 6 5 4 4 7
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 4 7 6 5 3 4 7
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 -1 1 4 2 9 0 -1 -5 -5
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 8 8 14 7 7 15 7
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 4 7 15 4 4 4 4 4 3 15
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 -1 1 4 2 8 6 9 0 -1 -5
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 -5 -5 5 -2 -8 -1
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 8 10 8 14 8 7 7 9 7 7
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 7 8 14 9 7 15 -8
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 -5 5 6 9 0 -1 -8 -5 -5
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 6 7 6 4 4
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 4 7 6 5 3 4 7 4
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 8 8 10 8 14 8 9 7 15 9
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 -1 1 4 2 2 6 9 0 -1 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 4 4 4 -1 4 4 5 4 4
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 -1 3 1 4 2 6 0 -1 -5 -1
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 3 2 2 2 3 3 2 3 3 3 3
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 5 6 5 5 5 1 5
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 5 7 6 5 4 6 7
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 7 8 14 -78 7 9 7 15 7
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 2 2 3 2 1 2 2 10 2 3 3 3 3
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 -1 1 4 2 6 9 0 -1 -5 1 6
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 8 10 8 14 10 9 7 10 15 15
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 -1 2 6 10 0 -1 -5 -5
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 5 7 6 5 3 7
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 8 8 10 8 14 9 7 15
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 -5 -5 -5 -3 -8 -1
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 4 4 4 -1 4 5 5 4 4
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 3 -8 14 6 5 3 4 7
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
  check 100 7 10 14 7 5 10 7 9 7 7
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 101 7 8 14 -78 7 9 7 15 7 7
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 -3 1 2 -3 -4 5
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 -1 1 1 1 0 -1 -2 2 3
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 12 11 15 13 16 12 14 15
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 -1 5 3 7 8 2 1 9 -1 -10 0
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 -100 -10 -20 -30 -40 -50 -60 -70 -80 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 -9 1 2 3 4 5 6 7 8 9 10 -1 -2 -3 -4 -5 -6 -7 -8 -9 -10
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 5 1 5 7 9 11 13 15 17 19 21 23
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 5 23 21 19 17 15 13 11 9 7 5 1
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 -1 1 1 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 7 8
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 -8 1 2 3 4 5 6 7 8 9 10 -1 -2 -3 -4 -5 -6 -7 -8 -10
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 11 11 15 13 16 12 10 14 15
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 -10 5 3 7 8 -80 1 9 -1 -10 0
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 -1 1 1 1 0 -1 -2 16 2 3
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 1 1 2 -4
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 -100 -10 -20 -30 -50 -61 -70 -80 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 -100 -10 -20 -30 -40 -50 -60 -70 -80 -90 -100 15 -110 -30 -90
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 5 1 5 7 9 11 13 22 15 17 19 21 23
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 5 23 15 13 11 9 7 5 1
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 -10 5 3 7 -80 1 9 -1 -10 0
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 -1 5 3 8 2 1 9 -1 -10 0
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 11 11 15 13 13 16 12 10 14 15
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 -1 1 1 1 -1 -2 12 2
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 -100 -10 -20 -51 -30 -40 -50 -60 -70 -80 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 -8 1 2 3 4 5 6 7 9 10 -1 -2 -3 -4 -5 -6 -7 -8 -10 2
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 -8 1 2 3 3 5 6 7 9 10 -1 -2 -3 -4 -5 -6 -7 -8 -10 2
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 12 11 15 13 16 12 14 15 15
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 11 11 15 13 13 16 12 10 14
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 -100 -10 -20 -30 -50 -60 -70 -80 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 -1 1 1 2 1 0 -1 -2 -2 16 2 3
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 -100 -10 -20 -30 -30 -61 -70 -80 -90 -100 7 -110
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 -8 1 2 3 3 5 6 7 9 10 -1 -2 -3 -5 -6 -7 -8 -10 2 3
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 12 11 15 13 16 12 14 15 15 15
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 -8 1 2 3 3 5 6 7 9 10 -1 -2 -6 -3 -4 -5 -6 -7 -8 -10 2
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 -1 1 1 74 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 7 8
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 0 5 3 8 2 1 9 -10 0
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 5 1 5 7 9 11 13 22 15 17 19 21 12 23 13
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 -10 5 3 7 8 8 -6 1 9 -1 -10 0 -10 -80
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 -2 5 3 7 8 2 1 9 -1 -10 -2 0
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 -100 -10 -20 -30 -30 -61 -69 -80 -90 -100 7 4 -110
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 -100 -10 -30 -30 -61 -69 -80 -9 -90 -100 7 4 -110
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 -100 -10 -20 -51 -30 -40 -50 -60 -70 -80 -90 -100 -110 -10
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 -1 1 1 1 -1 -2 12 2 1
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 11 -90 11 13 16 12 14 15 15
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 8 -90 11 13 8 14 15
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 11 11 15 13 16 12 10 14 15 15
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 -1 1 2 0 1 1 -1 -2 12 2 1
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 -8 1 2 3 3 5 6 7 9 10 -1 -2 -4 -3 -4 -6 -7 -8 -10 2
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 -1 1 2 0 1 1 -1 -2 12 10 2 1
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
  check 150 -100 -10 -20 -30 -40 -50 -60 -80 -90 -100 -110 -50
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 151 -7 1 2 3 4 5 6 7 9 10 -1 -2 -3 -4 -5 -6 -7 -8 2
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 -3 1 2 -3 -4 5 1
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 -100 -10 -20 -50 -61 -70 -80 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 -100 -10 -19 46 -51 -30 -40 -50 -60 -70 -80 -90 -100 -110 -10
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 13 15 13 16 12 14 15 15
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 -100 -10 -20 -30 -30 -61 -69 -80 -90 -100 13 4 -110
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 10 11 15 13 13 16 12 10 1 14 15
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 -100 -10 -20 -30 -40 -50 -60 -80 -90 -100 -110 -50 -10
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 -100 -10 -20 -50 -61 -70 -80 -90 -100 -110 -20
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 11 -90 11 13 20 12 14 15 15
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 12 11 12 13 16 19 12 14 15
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 -1 1 1 -1 1 -1 -2 12 2 1 -2
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 -100 -10 6 -20 -30 12 -61 -70 -80 -90 -100 -110 -110
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 -1 1 1 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 7 8 6
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 12 11 15 13 16 12 14 15 15 15 13
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 11 11 15 13 -9 12 14 15 15
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 -8 1 2 3 3 -6 5 6 7 9 10 -1 -2 -3 -4 -5 -6 -7 -8 -10 2
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 -100 -10 -20 -51 -30 -40 -50 -60 -70 -80 -90 -100 -110 -10 -70 -60
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 11 -90 11 13 20 12 14 15 15 15
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 -100 -10 -19 46 -51 -30 -40 -50 -60 -70 -90 -100 -110 -10
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 -1 1 1 2 1 0 -1 -2 -2 16 2
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 -100 -8 -20 -30 -40 -50 -60 -80 -90 12 -100 -9 -110 -50 -10
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 -100 -10 -20 -30 -50 -7 -61 -70 -80 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 5 23 16 13 11 9 7 5 1 11
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 -2 1 1 2 1 0 -1 -70 -2 16 2 3
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 -90 -10 -20 -51 -30 -40 -50 -60 -70 -80 -90 -100 -90
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 -100 -11 -20 -30 -40 -50 -60 -80 -90 -100 -110 -50 -40
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 1 1 1 1 -1 16 2 2 3
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 1 1 5 -50 9 11 13 15 17 19 21 10 23
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 -100 -10 -19 46 -51 -30 -40 -50 -60 -70 -80 74 -100 -110 -10
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 -1 1 1 74 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 7 8 1
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 -2 1 1 74 1 0 0 -1 -1 -2 -2 -60 2 3 3 4 5 5 5 6 7 7 8
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 8 -30 11 13 8 14 15
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 -90 -10 -20 -30 -40 -50 -60 -80 -90 -100 -50
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 11 -90 11 13 16 12 14 15 15 15
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 -2 1 1 74 1 0 0 -1 -1 -2 -2 -60 3 3 3 4 5 5 5 6 7 7 8
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 -90 -10 -20 -51 -69 -30 -40 -50 10 -70 -80 -90 -100 -90
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 -1 1 2 1 0 -1 -2 -2 16 2
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 10 -19 15 23 13 13 16 12 10 14 15
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 -20 -90 11 13 -20 8 21 14 15
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 -100 -10 -20 -30 8 -60 -80 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 -100 -10 -20 -10 13 8 -60 -80 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 11 17 11 15 13 13 17 16 12 10 14 15
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 -90 -10 -20 -51 -69 -30 -40 -50 10 -70 -80 -90 -100 -90 -50
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 7 23 16 13 11 9 7 16 1 11
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 -1 1 2 0 1 1 -2 -1 -2 12 10 2 1
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 11 -90 11 13 20 12 14 15 15 15 14
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 1 1 2 1 1 -1 12 10 2 1 1
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 1 1 5 -50 9 11 13 15 17 19 21 10 23 11
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
  check 200 13 11 74 13 16 13 14 15 15 15 15
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 201 0 1 1 1 0 -2 2 3
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 11 11 15 13 16 12 10 14 15 15 15
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 -90 -10 -20 -51 -69 -30 -40 -50 10 -70 -80 -90 -100 -90 -50 -80
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 -8 1 2 3 3 5 -7 7 9 10 -1 -2 -3 -4 -5 -6 -7 -8 -10 2 -8
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 -8 1 9 2 3 3 5 -7 7 9 10 -1 -2 -3 -4 -5 -6 -7 -8 -10 2 -8
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 -100 -10 -20 -50 -61 -70 -80 -90 -100 -110 -20 -20
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 -3 2 1 2 -3 -4 5
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 11 -90 11 13 16 15 12 14 15 15 15
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 -100 -10 -20 -30 -50 -7 -61 -70 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 -1 1 1 -1 1 -1 -2 12 2 1 -2 1
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 11 -90 11 13 16 12 14 15 15 15 -90
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 -1 1 1 1 0 0 -1 -1 -2 2 2 3 3 4 5 5 5 7 7 8
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 -100 -10 -20 -9 -51 -30 -40 -50 -60 -70 -80 -90 -100 -110 -10
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 0 1 1 0 -1 13 3 2 3
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 -8 1 2 3 3 5 -7 7 9 10 -2 -3 -4 -5 -8 -6 -7 -8 -10 2 -8 3 1
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 -8 1 2 3 4 5 6 7 9 10 -1 -2 -3 -4 -5 -7 -8 -10 2
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 -90 -10 -20 -30 -50 -61 -70 -80 -90 -10 -69 -110 -10
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 -9 1 2 3 4 5 7 8 9 10 -1 -2 -3 -4 -5 -6 -7 -8 -9 -10
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 -100 -10 -20 -50 -61 -70 -80 -100 -110 -20
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 -1 1 1 1 0 0 -1 -1 -2 -2 2 3 4 5 5 5 6 7 7 8 6
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 -8 1 2 3 4 5 -3 6 7 9 10 -1 -2 -3 -4 -5 -7 -8 -10 2 -7
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 12 11 15 13 16 12 14 15 15 16 15
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 -100 -10 -20 -69 -60 19 -60 -80 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 -100 -10 -20 -30 8 -60 -80 -90 -100 -110 -10 -60
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 11 -90 11 13 14 15 14
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 1 11 15 13 13 16 12 10 1 -61 14 15
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 -100 -10 -20 -30 -50 -60 -80 -90 -100 -110 -50 -10 -30
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 10 11 15 12 -61 16 12 53 10 14 15 15 15
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 12 11 12 13 16 19 12 14 15 15
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 1 1 5 -50 9 11 13 15 17 19 21 10 23 11 13
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 11 -90 11 13 16 15 12 14 53 15 15
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 -10 5 3 7 8 -1 5 -6 0 9 -1 -10 -10 -80
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 -90 -10 -51 17 -40 -50 -61 -70 -80 -90 -100 -90
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 -1 5 3 8 2 1 3 9 -1 -10 0
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 12 11 12 13 16 19 12 14 15 15 16
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 -10 5 7 9 8 -80 1 9 -1 -10 0
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 -100 -10 -20 -51 -30 -40 -50 -60 -70 -80 -90 -100 -2 -110 -10 -70 -60
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 -1 5 3 7 8 1 9 -1 -10 0
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 1 1 1 2 -4
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 -1 1 1 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 7 8 1
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 -1 5 3 8 8 1 9 -1 -10 0
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 -100 -10 -20 -30 -40 -50 -60 -80 -90 -100 -80 -110 -50
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 -8 1 3 3 5 6 7 9 10 -1 -2 -3 -5 -6 -7 8 -8 -10 2 3 -10
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 -100 -10 -20 -30 8 -60 -80 -7 -90 -100 -110 -20
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 11 -90 11 13 20 14 15 15 15
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 -1 5 3 8 8 1 9 -1 -10 0 9
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 -90 -10 -20 -51 -30 -50 -60 -70 -80 -90 -100 -90
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 12 11 15 13 16 12 15 14 15
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 5 1 22 5 7 9 11 13 22 15 17 19 21 12 23 13
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
  check 250 -1 1 2 1 0 -1 -2 -2 17 2
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 251 -1 1 1 74 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 7 8 -1
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 -100 -10 -30 8 -60 -80 -7 -90 -100 -110 -20
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 11 -90 11 13 16 12 15 15 15
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 0 5 3 7 8 1 9 -1 0
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 -3 1 -3 -4 5
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 10 15 12 -61 16 12 53 10 14 15 15 15
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 -8 1 2 3 3 5 6 7 9 10 -1 -2 -3 -5 -6 -7 -8 -10 2
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 11 11 15 13 16 12 10 14 15 15 11 15
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 -8 1 2 3 3 5 -7 7 9 10 -1 -2 -3 -4 -5 -6 -7 -8 -10 2 -8 5
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 10 11 15 12 -61 16 12 10 14 15 15 15
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 -1 5 3 9 -80 1 9 -1 0
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 -2 1 1 74 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 -20 -2
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 -101 -10 -20 -50 -61 -70 -80 -90 -101 -110 -20 -20
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 5 1 5 7 9 11 13 22 15 17 19 21 12 23 13 1
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 7 23 16 13 11 9 7 16 1
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 -10 5 7 9 8 -81 2 9 -1 -10 0
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 -90 -10 -20 -51 -50 -60 -70 -80 -90 -100 -90 -20
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 -2 1 1 74 1 0 0 -1 -1 -2 -60 3 3 3 4 5 5 5 6 7 7 8 7
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 11 -90 11 13 20 14 15 15
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 12 11 13 16 15 12 14 15 15 15 15 14
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 7 23 16 14 11 9 7 16 1 11
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 11 11 15 13 16 12 5 14 15 15 15
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 10 11 15 13 14 16 -11 12 10 14 15
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 -1 1 -1 1 -1 -2 12 2 1 -2
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 -100 -10 -30 8 -60 -80 -7 -90 -100 -110 -20 -20
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 -8 1 2 3 3 5 -7 7 9 10 -1 -2 -3 -4 -5 2 -6 -7 -8 -10 2 -8
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 0 5 3 8 2 1 9 -10 0 5
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 11 -90 11 13 16 12 15 15
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 -90 -10 -20 -30 8 -60 -80 -90 -110 -10 -60
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 -11 11 15 13 -20 14 16 -11 12 10 14 15
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 -8 1 2 3 3 5 7 9 10 -1 -2 -3 -4 -5 2 -6 -7 -8 -10 2 -8 10
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 -90 -10 -20 -30 -30 -61 -69 -80 -90 -100 7 4 13
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 5 23 21 19 17 15 13 5 11 9 7 5 1 5
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 -10 1 2 3 3 5 6 -11 7 9 10 -1 -2 -3 -4 -5 -6 -7 -8 -10 2 1
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 7 5 7 9 11 13 22 15 17 19 21 12 23 13
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 -100 -10 -20 -30 -40 -50 -60 -70 -80 -90 -100 15 -110 -30 -90 -50 -110
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 12 11 15 13 16 12 14 15 16
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 -100 -10 -20 -9 -51 -30 -40 -50 -60 -70 -80 -90 -100 -110 -10 -51
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 -100 -10 -20 -30 -30 -61 -69 -90 -100 7 4 -110
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 -10 -5 1 2 3 3 5 6 -11 7 9 10 -1 -2 -3 -4 -5 -6 -7 -8 -10 2 1
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 -9 1 2 3 4 5 7 8 9 10 -1 -2 -3 -5 -6 3 -7 -8 -9 -10 -8
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 11 11 12 13 16 19 12 -80 15 15 15
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 -5 -5 -90 11 13 16 -3 15 12 14 15 15 15
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 1 1 1 1 -1 12 2 1
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 -100 -10 -20 -50 -61 -70 -80 -100 -110 -20 -80
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 -1 1 1 -1 -2 12 2 1
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 9 -90 11 13 20 12 14 15 9
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 11 11 15 13 16 12 10 15 15 11 16
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 1 1 1 1 -1 2 12 2 1
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
  check 300 -8 1 9 2 3 3 5 -7 7 9 10 -1 -2 -3 -4 -6 -7 -8 -10 2 -8
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 301 -90 -10 -20 -30 8 -60 -80 -90 -110 -10
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 12 15 13 16 -70 12 14 15 15
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 -1 5 3 7 8 2 9 -1 -10 0
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 -20 -90 11 13 -20 8 21 14 15 13
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 5 23 16 13 11 9 7 7 5 1 11
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 11 11 -20 15 13 16 12 14 15 15
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 -10 -5 1 3 3 5 6 -11 7 9 10 -1 -2 -3 -4 -5 -6 -7 -8 -10 2 1
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 -2 0 -60 2 0 -1 -2 12 2 1 -60
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 -8 1 2 3 3 -6 5 6 7 9 10 -1 -2 -3 -4 -5 -6 -8 -10 2
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 -90 -10 -20 -30 -40 -50 -60 -80 -90 -100 -50 -30
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 -1 1 1 2 1 0 -1 -2 -2 16
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 -30 0 -60 2 0 0 -30 12 2 1 -60
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 12 11 15 13 16 12 14 15 15 16 15 15
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 1 23 16 13 11 -80 7 5 1 11
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 -8 1 2 3 5 6 7 9 10 -1 -2 -4 -3 -4 -6 -7 -8 -10 2 2 2
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 0 -30 11 13 8 14 0
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 10 11 15 12 -61 16 23 10 14 15 15 15
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 -90 14 -100 -90 11 13 20 14 15 15 15 15
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 -100 -10 -19 46 -51 -30 -40 -50 -60 -70 -80 74 -100 -110 -10 -40
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 12 11 12 13 16 19 12 13 15 15 12
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 -1 5 3 7 8 -10 9 -1 -10 0
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 12 15 13 16 -70 12 14 15 15 15 13
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 -5 -5 -90 11 13 16 -3 12 14 15 15 15
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 11 11 15 12 15 -61 16 23 14 15 15 15
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 -2 1 1 1 2 -1 -2 12 2 -10
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 -8 -2 1 2 3 3 5 6 7 9 10 -1 -2 -6 -3 -4 -5 -6 -7 -8 -10 2
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 -81 -90 11 13 8 17 -81 15
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 -10 5 3 7 8 8 -6 1 9 -1 -10 0 -10 -80 7
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 -100 -10 -20 -51 -30 -40 -50 -60 -80 -90 -100 -2 -110 -10 -70 -60
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 -1 1 1 1 0 0 -1 -1 -2 -2 2 3 3 4 5 13 5 6 7 7 8 6
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 -8 1 2 3 3 -6 5 7 9 10 -1 -2 -3 -4 -5 -6 -8 -10 2
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 5 23 21 19 17 15 13 5 11 9 8 5 1 5 15
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 12 11 13 13 16 12 14
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 -8 1 9 2 3 2 3 5 -7 7 9 10 -1 -2 -3 -4 -5 -6 -7 -8 -10 2 -8
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 -90 -20 -30 -50 -60 -20 -80 -90 -100 -50 -30
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 -4 0 2 -3 -4 10 2 -61 1
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 7 23 16 14 11 7 16 1 11
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 -8 -2 1 2 3 3 5 6 7 9 10 -1 -2 -6 -3 -4 -5 -6 -7 -8 -9 2
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 -1 1 1 -1 -2 12 13 2 1 12
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 1 1 1 2 2 -4
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 -1 1 1 1 0 0 -1 -1 -2 16 2 3 3 4 5 13 5 6 7 7 8 6 3
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 -3 15 12 -61 16 12 53 10 -3 15 15 15
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 -2 1 1 1 -80 -2 2 3
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 -100 -10 -20 -30 -50 -61 -70 -80 -90 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 -8 1 3 3 5 6 7 9 10 -1 -2 -3 -5 -6 -7 8 -8 -10 -2 2 3 -10
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 -100 -10 -20 -30 -30 -61 -69 -90 -100 7 4 -110 -90
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 -2 1 1 74 1 0 0 -1 -1 74 -2 -2 -60 2 3 3 4 5 5 5 6 7 7 8
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 -100 -10 -20 -31 -30 -61 -69 -90 -100 7 4 -110
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 12 11 15 13 16 12 14 15 15 15 15
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
  check 350 -10 1 2 3 4 5 6 7 8 9 10 -1 -2 -3 -4 -5 -6 -20 -8 -10 -4
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 351 -100 -10 -20 -51 -30 -40 -50 -60 -70 -79 -90 -100 -110 -10 -70 -60
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 -100 -10 -20 -9 -30 -40 -50 -60 -70 -80 -90 -100 -110 -10
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 -50 1 5 -50 9 11 13 15 17 19 21 10 -80 11
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 11 11 12 13 16 19 12 -80 15 15 15 15
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 -1 1 1 1 0 -1 -2 2 3 -2
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 -1 5 9 -80 9 -1 0
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 -2 5 3 -2 2 1 -1 -10 0
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 11 -90 11 13 12 14 15 15
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 11 -90 11 13 13 12 14 15 15
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 -90 -10 -20 -30 13 -61 -70 -80 -90 -90 -100 -30
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 8 -90 11 13 20 12 14 8 15 9
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 -1 1 2 1 0 -1 -2 -2 0 16 2
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 -1 1 1 74 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 11 8 1
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 -2 1 1 1 0 0 -1 -19 -2 2 2 3 3 4 5 5 5 7 7 8
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 -10 5 3 7 8 8 -6 1 -5 9 -1 -10 0 -10 -80
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 11 -90 11 13 16 13 14 15 15
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 13 11 74 13 16 15 13 14 15 15 15 15 13
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 1 1 5 -50 9 11 -50 13 15 17 19 21 10 23 9
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 11 11 15 13 16 12 10 14 15 15 15 16
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 -1 1 2 1 0 -1 -2 -2 17 2 -2
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 -8 1 2 3 3 5 -7 7 9 10 -1 -2 -3 -4 -5 -6 -7 -8 -10 2 3
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 -10 1 2 3 3 5 -7 7 9 10 -1 -2 -3 -4 -5 -6 -7 -11 -8 -10 2 -8 5
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 -30 -30 11 13 -51 8 14 0 -30
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 -100 -10 -20 -50 -61 -70 -80 -100 -110 -20 -70
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 -100 -10 -9 -40 -50 -69 -70 -80 -90 -100 -110 -10
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 -1 1 1 -1 1 -1 -2 12 2 1 -2 2
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 -2 1 1 2 1 0 -1 -70 -2 16 2 3 1
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 -3 2 1 2 -3 -4 5 2
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 -10 1 2 3 4 5 5 7 9 10 -1 -2 -3 -101 -4 -5 -6 -7 -8 -10 2
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 -40 11 15 12 15 -40 -61 16 23 14 15 15 15
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 11 -90 11 13 12 15 15
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 -1 1 1 74 13 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 11 8 1 6
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 5 23 15 13 11 9 7 5 1 9
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 -2 1 1 1 -80 -2 2
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 10 11 15 13 16 12 10 15 13 -51 15 16
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 0 1 2 0 1 1 -1 12 10 2 1
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 -100 -10 -9 -40 -50 -69 -70 -80 -90 -100 -110 -10 -9
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 11 -90 11 13 16 15 12 14 53 15 16
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 -1 1 1 74 1 0 0 -1 -1 74 -2 -2 2 3 3 4 5 5 5 6 7 7 8
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 -100 -10 -20 -30 -30 -61 -69 -91 -100 7 4 -110 -90
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 -100 -10 -20 -9 -30 -40 -50 22 -60 -70 -80 -90 -100 -110 -10
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 1 1 1 2 -4 -4 2
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 -100 -10 -20 -9 -51 -30 -40 -50 -60 -70 -80 -100 -110 -10 -51
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 -100 -10 -20 -30 -50 -60 -70 -79 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 0 -30 11 1 46 8 14 0
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 11 -90 11 13 20 15 15
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 1 1 5 -50 11 13 15 17 19 10 23 11
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 -1 1 -1 1 -1 1 -1 -2 12 2 1 -2 2
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 -1 -1 1 2 1 -2 0 -2 -2 0 16 2 2
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
  check 400 -90 -10 -20 -90 -51 -30 -40 -50 -60 -70 -80 -90 -110 -10 -10
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 401 -2 -100 1 1 0 0 -1 -2 16 2 3 3 4 5 13 5 6 7 7 8 6 3
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 -10 2 4 5 5 7 9 10 -1 -2 -3 -101 -4 -5 -6 -7 -8 -10 2
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 -1 1 1 1 0 0 -1 -1 -2 2 2 3 3 4 5 5 5 7 7 8 4
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 -1 5 3 7 8 2 1 9 -1 -10 0 -1
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 -8 1 3 3 5 6 7 9 10 -2 -3 -5 -6 -7 -8 -10 2 3 -10
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 -8 1 9 2 3 2 3 5 -7 7 9 10 -1 -2 -3 -4 -5 -6 -7 -8 -10 53 -8 1 -7
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 11 -90 11 13 16 15 12 14 53 15
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 -7 1 2 3 3 5 6 7 9 10 0 -1 -2 -3 -5 -6 -7 -6 -10 2 3
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 -100 -10 -30 8 -60 -80 -7 6 -100 -110 -20
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 -1 1 1 1 0 0 -1 -1 -2 16 2 3 3 4 5 13 5 6 7 7 8 6 3 0
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 1 1 1 2 -4 1
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 -8 1 2 3 5 -7 7 9 10 -1 -2 -3 -4 -5 2 -6 -7 -8 -10 2 -8
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 11 -90 11 13 16 13 14 16 15
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 -8 1 2 3 5 6 7 10 -1 -2 -3 -5 -6 -7 -8 -10 2
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 -90 -10 -20 -30 -50 -60 -70 -79 -90 -100
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 -10 5 9 8 -80 1 9 -1 -10 0
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 -100 -10 -19 -61 -51 -30 -40 -50 -60 -70 -80 74 -100 -110 -10 -40
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 10 11 15 13 16 12 10 15 13 -51 16
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 -20 -90 11 13 -20 8 17 14 15
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 -100 -10 -20 -10 13 8 -60 -80 -90 -100 -110 -20
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 -100 -10 -40 -50 -69 -70 -80 -90 -100 -110 -9
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 -8 1 2 3 5 -7 7 9 10 -1 -2 -3 -4 -5 2 19 -6 -7 -8 -10 2 -8
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 -8 1 2 3 4 6 7 9 10 -1 -2 -3 -4 -5 -7 -8 -10 2
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 11 11 15 12 -61 16 12 14 15 15 15
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 -100 -10 -20 -50 -61 -70 -80 -69 -90 -100 -110 -20 -90
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 10 -19 15 23 13 13 74 16 12 10 14 15 14
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 -5 -5 -90 11 13 16 -3 15 12 15 15 15
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 -100 -10 -20 -30 -40 -50 -60 -70 -80 -90 -100 16 -110 -30 -90
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 12 11 13 13 17 12 14
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 -5 5 3 8 2 1 -5 -1 -10 0 1 5
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 10 15 12 -61 16 12 53 10 14 15 15 15 10
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 -9 1 2 3 3 5 -7 7 9 10 -2 -3 -4 -5 -8 -6 -7 -8 -10 2 -8 -9 3 1
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 -1 1 1 1 0 0 -1 -1 -2 2 3 3 4 5 5 5 6 7 7 8
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 -100 23 -10 -30 8 -60 -80 -7 -90 -100 -110 -20 -20
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 -3 1 2 -3 -31 5 1
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 10 11 15 13 -20 14 16 15 12 10 14 15
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 -1 1 1 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 7 8 1 1
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 0 1 1 1 0 -1 12 2 1
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 2 -19 15 23 2 16 12 10 14 15
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 -1 1 1 -1 1 -1 3 -2 12 2 1 -2 1
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 -100 -1 -20 -9 -30 -40 -50 -60 -70 -80 -90 -100 -110 -10
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 0 1 1 1 0 0 -1 -1 -1 16 2 3 3 4 5 13 5 6 7 7 8 6 3
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 -3 15 12 -61 16 12 53 10 -3 15 1 15 15
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 10 11 15 13 16 12 10 14 15 -30 15 11 15
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 -90 -10 -20 -49 -30 -40 -50 -60 -80 -90 -100 -50 -30
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 1 1 5 7 9 11 13 22 15 17 19 21 12 -40 23 13 1
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 11 -90 11 13 16 12 15 15 15 15
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 11 11 12 13 16 19 12 19 -80 15 15 15 13 13
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 -6 1 5 -6 -50 9 11 13 15 17 19 21 23 17
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
  check 450 11 -90 11 13 16 12 14 15 15 12
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 451 -8 1 3 3 5 -7 7 4 10 -1 -2 -3 -4 -5 -6 -7 -8 -10 2 -8
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 -90 5 -20 -30 8 -60 -80 -90 -110 -10 -60 5
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 12 11 13 16 15 12 14 15 15 15 15 14 12
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 -90 -10 -20 -30 -40 -50 -60 -80 -90 -100 -50 -30 -10 -50
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 -90 -10 -51 17 -40 -50 -61 -70 -80 -90 -100 -90 -61
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 -90 -10 -50 17 -40 -50 -61 -70 -80 -90 -100 -90 -90
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 11 11 -101 12 13 16 19 12 13 15 15 12
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 -5 -5 -90 11 13 16 -3 15 12 0 15 15 15
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 -69 -69 7 9 -81 2 9 -1 -10
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 -90 -10 -20 -51 -60 -70 -80 -90 -100 -90 -20
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 -100 -10 -20 -9 -51 -30 -40 -50 -60 -80 -90 -100 -110 -10
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 -100 -10 -20 -51 -20 -30 -40 -50 -60 -80 -90 -100 -2 -110 -10 -70 -60
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 -2 -100 1 1 0 0 -1 -2 16 2 3 3 4 5 13 5 6 7 7 8 6 3 7
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 -9 -2 1 -9 2 3 3 5 6 7 9 10 -1 -2 -6 -3 -4 -5 -6 -7 -8 -10 2
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 -7 1 2 3 4 5 6 7 0 10 -1 -2 -3 -4 -5 -6 -7 -8 2
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 11 11 15 21 13 16 12 10 14 15 15
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 -90 -10 -20 -51 -60 -70 -90 -100 -90 -20
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 -1 1 2 1 0 -1 -2 -2 15 2
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 12 11 15 13 16 12 14 15 15 15 16
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 -100 -10 -20 -50 -61 -70 -80 -90 -100 -110 -20 -80
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 -90 -10 -51 17 -40 -11 -50 -61 -70 -80 -90 -100 -90
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 -100 -10 -20 -10 8 -60 -80 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 12 -81 15 13 16 12 14 15 16
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 -3 2 1 1 1 -3 -4 2
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 -90 -10 -20 -30 -50 -61 -70 -80 -90 -10 -69 -110 -89 -10
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 11 11 15 13 16 12 10 21 15 15 15 16 15
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 -8 1 3 3 5 6 7 9 10 -1 -2 -3 -5 -6 -7 8 -8 -10 2 3 -10 -5
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 -100 -10 -20 -30 -40 -50 -60 -90 -100 -80 -110 -50
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 11 -90 11 15 12 14 15 15
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 7 5 7 9 11 13 22 15 17 19 21 12 23 13 15
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 -100 -10 -20 -9 -51 -30 -40 -50 -60 -70 -80 -100 -110 -10 -51 -80
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 0 1 1 1 0 -1 12 2 1 1
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 -1 1 1 0 0 -1 -1 -2 -2 2 3 4 5 5 5 6 7 7 8 6
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 -61 -61 11 -101 12 13 16 19 12 13 15 15 12
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 -100 -10 -20 -51 -30 -40 -50 -60 -70 -80 -100 -60 -110 -10 -70 -60
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 -100 -10 -20 -50 -61 -70 -80 -90 -100 -110 -20 -80 -100
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 -8 1 3 3 18 5 -7 7 9 10 -1 -2 -3 -4 -5 2 19 -6 -7 -8 -10 2 -8
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 -60 0 -60 2 0 -89 0 -30 12 2 1 -60
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 -100 -10 -20 -30 -50 -61 -70 -80 -90 -90 -100 -110 -70
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 -2 1 1 74 1 0 0 -1 -1 74 -2 -2 -60 2 0 3 3 5 5 5 6 7 7 8
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 -3 15 12 -61 16 53 10 -3 15 1 15 53
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 -69 -69 3 9 -81 2 9 -1 -10
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 -1 1 1 2 1 0 -1 -2 15 16 2 1
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 -2 1 1 74 1 0 0 -1 -1 74 -2 -2 -60 2 0 3 3 5 5 5 6 7 7 8 74
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 10 11 15 12 21 -61 16 12 10 14 15 15 15
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 -3 2 1 1 1 -3 -4 2 -3 -3 -3
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 -2 1 1 0 74 1 0 0 -1 -1 -2 -2 2 -70 2 3 4 5 5 5 6 7 11 8 1
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 -90 -10 -20 -51 4 -69 -30 -40 -50 10 -70 -80 -90 -100 -90 -50
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 -109 -10 6 -109 -20 -30 12 -61 -70 -80 -90 -100 -110 -110
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
  check 500 -90 -79 -21 -10 -20 -30 -50 -60 -70 -79 -90 -100 -21
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 501 -100 -10 -20 -30 -50 -61 -70 -80 -90 -90 -100 -110 -70 -90
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 -10 5 3 7 8 8 -6 1 9 -1 -10 0 -10 1 -80 7 -6
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 -1 5 3 7 8 2 1 9 10 -10 0 -1
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 -9 1 2 3 3 5 -7 7 9 10 -2 -3 -4 -5 -8 -6 -7 -8 -10 -7 2 -8 -9 3 1 9
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 1 1 5 7 9 11 13 22 15 17 19 21 12 23 13 0
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 -100 -51 -10 -20 -9 -51 -30 -40 -50 -60 -70 -80 -90 -100 -110 -52 -10
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 -109 -10 6 -109 -20 -30 12 -61 -10 -70 -80 -90 -20 -110 -110
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 -100 -10 -20 -30 -40 -50 -60 -70 -80 -80 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 -90 14 -100 -90 11 13 20 14 15 15 15
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 -90 -10 -20 -30 -40 -50 -51 -60 -80 -90 -100 -50 -30
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 5 23 15 13 9 7 5 1 9
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 5 1 5 7 9 11 13 22 15 17 17 21 23
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 -100 -11 -20 -50 -61 -70 -80 -90 -100 -110 -20 -20
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 -100 -10 -20 14 -10 13 8 -60 -80 -90 -100 -110 -20
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 -100 -10 -10 -101 8 -60 -80 -90 -100 22
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 -70 -90 11 -70 13 14 13 14 15 15
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 -90 -10 -20 -60 -70 -90 -100 -90 -20
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 -100 -10 -20 -9 -9 -51 -30 -40 -50 -60 -70 -80 -90 -100 -110 -10 -51
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 -100 -10 -19 46 -51 -30 -40 -50 -60 -70 -80 -100 10 -110 -10 -70
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 -100 -8 -20 -30 -40 -50 -60 -80 -90 12 -100 -9 -110 -50 -10 -50
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 -81 5 7 9 8 -81 2 9 -90 -10 0
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 -8 1 3 3 5 6 7 -6 9 10 -2 -3 -6 -7 -8 -10 2 3 -10
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 11 -90 11 13 -90 12 14 15 15
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 -90 -10 -20 -30 -40 -50 -60 -80 -90 -100 -50 -30 -51 -10 -50
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 10 11 15 -61 16 12 53 10 14 15 15 15
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 -10 1 2 3 4 5 5 7 9 10 -1 -2 -3 -2 -101 -4 -5 -6 -7 -8 -10 2
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 -8 1 3 3 5 6 7 9 10 -1 -2 -3 -5 -6 -7 8 -8 -10 -2 2 3 -10 6
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 12 11 12 13 16 19 12 14 15 16 14 16
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 13 11 13 16 13 14 15 15
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 -8 1 3 3 6 7 9 10 -1 -2 -3 -5 -6 -7 8 -8 -10 -2 2 3 -10
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 -90 -10 -20 -5 13 -61 -70 -10 -80 -90 -100 -30 -90
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 -90 -10 -20 -30 8 -60 -80 -90 -110 -10 -60 -30
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 -100 -10 -19 46 -51 -30 -40 -50 -60 -70 -21 -80 -90 -100 -110 -10
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 1 1 1 5 -4 1
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 -100 -9 -10 -40 -50 -69 -70 -80 -90 -100 -110 -9 -40
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 -90 -10 -20 -30 -50 -60 -70 -79 -90 -100 -100
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 -50 1 5 -6 -50 -80 11 13 15 17 19 21 23 17
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 -90 -10 -20 -9 -9 -51 -30 -40 -50 -60 -70 -80 -90 -4 -110 -10 -51
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 -70 15 13 16 -70 -109 12 14 15 15 15
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 -60 11 12 13 16 19 12 -80 15 -60 15 15 15
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 1 1 1 1 -1 16 2 2 3 2
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 -90 -10 -20 -30 -50 -70 -80 -90 -10 -69 -110 -89 -10
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 1 1 5 -50 9 11 13 15 3 19 21 10 23 11 13
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 -10 5 3 7 8 8 -6 1 9 -1 -10 -10 1 -80 7 -6
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 -15 -5 -3 -10 -7 -20 -15
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'' 5
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'' 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'' 1
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'' 1 1 1 1
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
  check 550 2 5 4 3 2 1
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 551 -4 -1 -2 -3 -4 -5
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'' 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 1 0 1 1 1 1
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 2 1 1 2 2 3 3 4 4 5 5
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 5 23 21 17 15 13 11 9 7 5 1
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 5 23 21 19 17 15 13 11 9 7 5 1 11
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 -100 -10 -20 -30 -40 -50 21 -70 -80 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 -2 -20 1 1 0 -1 -2 2 4
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 -9 1 2 3 4 5 7 8 9 10 -1 -2 -3 -4 -5 -6 -7 -7 -8 -9 -10
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 -10 5 3 7 8 -30 1 9 23 -10 0
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 -3 1 2 -3 -4 5 -3
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 -2 -20 1 1 0 -2 -1 -2 2 4
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 0 5 3 7 8 2 1 9 -1 14 0
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 -1 1 1 1 0 0 -1 -1 -2 3 -2 2 3 3 4 5 5 6 7 7 8 0
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 -9 1 2 3 4 5 6 7 8 10 -1 -2 -3 -4 -5 -6 -7 -8 -9 -10 -8
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 -50 -80 1 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 -50 8
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 11 11 -4 15 13 16 12 14 15 15
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 -2 -20 1 1 1 -2 -1 -2 2
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 -7 1 0 2 -7 -10 -4 5 -3 1
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 5 23 21 19 17 15 12 11 9 7 5 1 11
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 -20 -20 1 1 1 -2 -1 -2 -1 -21 2
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 12 -4 15 13 16 12 14 15 15 15
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 5 23 21 19 17 15 13 11 9 6 5 1 19
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 -2 1 1 1 0 0 -1 -1 -2 3 -2 -50 3 3 4 5 5 6 7 7 8 0 6
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 5 23 21 19 17 15 12 11 9 7 5 1 11 11 11
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 0 5 3 3 7 8 2 1 9 -1 14 0
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 -9 1 2 3 4 5 6 8 10 -1 -2 -3 -4 -5 -6 -7 -8 -9 -10 -8 4
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 -50 -80 1 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 -50 8 7
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 -1 1 1 1 0 -1 -1 -2 2 -2 2 3 3 4 5 5 5 6 7 7 8
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 -20 -20 1 1 1 -2 -1 -2 -1 -21 2 -1 1
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 -2 -2 -20 2 1 -2 -1 -2 2 -2
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 -20 -40 -20 2 1 -2 -1 -2 2 -2
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 5 23 21 19 17 15 12 11 9 7 5 1 11 5
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 1 23 21 17 15 13 11 9 7 -90 1
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 -30 5 3 -110 8 -30 1 9 23 -10 0 23
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 -4 -8 2 -3 -4 -3 2
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 5 22 21 19 17 15 13 11 9 6 5 1 19
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 -30 5 3 -110 8 -2 -30 1 9 23 -10 0 23
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 5 23 14 19 17 15 12 11 9 7 5 1 11 5 7
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 5 1 5 9 13 17 19 21 23
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 5 23 17 21 19 17 15 13 11 9 7 5 1
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 -4 -8 3 -3 -4 -3 2
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 -1 3 7 8 2 1 9 -1 -10 0
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 -30 5 3 -110 8 1 -30 1 9 23 -10 0 23
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 1 23 21 19 17 15 12 11 9 7 -2 1 11
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 -4 -8 2 -3 -4 -3 -3 2
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 -1 1 1 0 -1 -2 2 3
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 -1 5 16 -110 3 7 2 1 9 -1 14 0 1
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 0 23 2 19 17 15 12 11 -2 9 7 5 0 11 5
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
  check 600 -1 1 1 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 7 8 7
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 601 -109 -10 -20 -30 -40 -50 -109 21 -70 -80 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 -4 -4 -20 15 13 16 12 14 15 15 15 14
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 -109 3 -20 -20 -30 -40 -50 -109 21 -70 -80 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 -4 -8 3 -3 -4 -3 -3 2 -3
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 5 23 21 19 17 15 13 9 9 6 5 1 19
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 -3 1 2 -4 5 -3
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 -4 -8 2 -3 -4 -3 -3 2 2
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 -1 6 3 7 8 1 9 -1 -10 0 -1
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 -9 1 2 3 4 5 6 7 8 9 10 -1 -2 -9 -3 -4 -5 -6 -7 -8 -9 -10
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 -4 -8 3 -3 -4 2
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 -50 -80 1 1 0 0 -1 -1 -2 -2 2 9 3 3 4 5 5 5 6 7 -50 8 7
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 -1 1 2 1 0 -1 -2 2 3
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 -5 -8 3 -3 -5 2
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 -1 1 1 0 1 0 -1 -2 8 3
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 -8 1 1 1 0 -1 -1 -2 2 -2 2 -80 3 4 5 5 5 -8 6 7 7 8
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 -1 5 3 3 7 8 2 1 -50 -1 14 0
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 -9 1 2 3 22 5 6 8 10 -1 -2 -3 -4 -5 -6 -7 -8 -9 -10 -8 4
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 -100 -10 -20 -30 -40 -50 21 -70 -50 -90 -100 -110 -80
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 0 23 2 19 17 15 12 11 -2 9 7 5 0 11 5 7
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 -1 -20 1 1 1 -1 2
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 -10 5 3 7 8 -30 1 9 23 -10 0 -30
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 -50 -80 1 1 0 0 -1 -1 -30 -2 2 3 3 4 5 5 5 6 7 -50 8 4
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 -1 1 1 1 0 -1 -2 8 3
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 -20 -20 1 1 1 -2 -1 -2 -1 -21 2 6 -1 1
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 -1 1 2 1 0 -1 -2 2 3 -1
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 -30 5 3 -110 8 1 -30 1 9 23 -10 16 23
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 11 11 -4 15 16 12 14 15 15
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 -8 -8 -20 3 -3 -4 2 3
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 -20 -40 -20 2 -2 -1 -2 -2 2 -2 -2
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 5 1 5 9 13 17 19 21 23 23
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 -9 1 2 3 4 5 7 8 9 10 -1 -2 -3 -4 -5 -6 -7 -7 -8 -9 -10 9 -6
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 -10 5 3 7 8 -10 1 9 23 -10 0 -30 9
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 -1 1 1 1 0 0 -1 -1 -2 3 -2 2 3 3 5 5 6 7 7 8 0
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 -2 -20 1 1 -2 -1 -2 2 4
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 -2 -2 -20 2 1 -2 -1 -2 2 -2 -2
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 1 23 21 17 15 13 11 9 7 -90 1 17
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 -30 5 3 -110 7 -2 -30 1 9 23 -10 0 23
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 1 23 21 17 15 13 11 9 7 -90 1 17 9
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 -4 11 -4 15 16 12 -7 15 15
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 5 1 5 7 9 11 13 15 17 19 21
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 -2 1 1 1 0 0 -1 -1 -2 3 -2 -50 3 3 4 5 6 5 6 7 7 8 0 6
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 -100 -10 -20 -30 -40 -50 -60 -70 -80 -90 -100 -110 -40
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 -1 1 1 1 0 -1 -2 8 3 -1
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 -1 -20 1 1 1 -1 2 2
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 -1 1 2 1 0 -1 -2 2 3 -1 2
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 -1 1 1 0 1 -1 -2 8 3
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 -2 1 1 1 -2 -1 -2 -1 -21 2
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 -8 1 2 3 22 5 6 8 10 -1 -2 -3 -4 -5 -6 -7 -8 -10 -8 4 -10
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 -1 5 3 8 2 1 10 -1 -10 0 10
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
  check 650 5 1 5 9 13 17 19 21 23 23 17
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 651 10 1 10 13 17 19 21 17
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 -3 1 2 -3 -4 5 -3 5 1
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 -100 -10 -20 21 -40 -50 -60 -70 -80 -90 -100 -110 -40
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 -50 -80 1 1 0 0 -1 -1 -30 -2 2 3 3 4 5 5 5 6 7 -50 8 4 5
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 -100 -10 -20 -30 -40 -100 -50 21 -70 -80 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 -2 -20 1 1 1 0 -2 -1 -2 2 4
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 -100 -10 -20 -30 -40 -50 21 -70 -50 -90 -100 -110 -80 -100
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 -1 5 3 7 7 2 9 -1 -10 0
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 -100 -10 -20 -30 -40 -50 -60 -70 -80 -50 -90 -100 -110 -30
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 -2 -20 1 1 -2 -1 -2 2 4 -20
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 -30 2 5 3 -110 8 1 -30 1 9 23 -10 0 23
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 -4 -3 -8 2 -3 -4 -3 2
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 -50 -80 1 1 0 0 -1 -29 -1 -2 -2 2 3 3 4 5 5 5 6 7 -50 8
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 -6 -6 1 -5 5 9 13 17 -80 21 23 23
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 5 23 21 19 17 15 13 9 9 6 5 1 19 21 15
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 -100 -10 -20 -30 -40 -50 -60 -70 -80 -50 -90 -100 -110 -30 -40
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 -1 -20 2 1 1 1 -1 2 2
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 -4 -4 -20 15 13 16 12 14 15 15 15 14 14
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 -2 -2 -20 2 1 -1 -2 2 -2
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 -1 -4 15 13 16 12 -1 15 14 15 15 15
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 -109 -10 -20 -30 -40 2 -91 -109 21 -70 -80 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 -1 1 1 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 7 8 -2
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 -10 5 3 7 8 -10 1 9 23 -10 0 -30 19
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 -4 -8 3 -3 -4 -3 -3 2 -3 2
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 4 23 21 19 15 13 11 9 7 4 1 11
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 -5 -8 3 -3 -5 2 2
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 -2 -20 1 1 0 0 -1 -2 2
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 -90 -109 23 21 17 15 13 11 9 7 -90 1 17 9
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 -8 -8 -10 -3 -4 -3 -3 -4
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 5 1 5 7 8 11 13 15 17 19 21 23 21
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 -1 1 1 1 0 0 -1 -1 -2 3 -2 2 3 3 4 5 5 6 7 7 8 0 0
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 -91 -10 -20 -30 -40 -50 -80 -90 -91 -110
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 -4 -4 17 -20 15 13 16 12 14 15 15 15 14 14
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 -4 -4 -20 15 13 16 12 13 15 15 15 14 -20
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 0 0 1 2 1 0 -1 -1 2 3
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 -10 5 3 7 8 -30 1 9 23 -10 0 23
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 -2 1 1 1 15 -1 -2 -1 -21 2
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 0 23 2 19 17 15 12 11 -2 9 7 5 0 11 5 7 5
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 -4 -8 1 -3 -4 -3 -3 2
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 -20 -20 1 1 1 -2 -1 -2 2 -1 -21 2 6 -1 1
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 5 22 21 19 17 15 13 11 9 5 1 19
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 -3 1 2 -3 -4 5 -3 5 1 -3
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 -100 -10 -20 -30 -40 -50 -60 -70 -80 -90 -100 -110 -90
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 -10 5 3 7 7 2 -100 9 -1 -10 5 0
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 -10 2 5 3 -110 8 1 1 9 23 -10 0 23
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 -11 5 3 7 8 -10 1 9 23 -11 0 -30 9
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 4 23 4 21 19 17 15 13 11 9 7 5 1 11
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 -100 -61 -10 -20 21 -40 -50 -60 -70 -80 -90 -100 -110 -40
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 -2 1 1 0 -1 -2 -31 2 3 -1 -2
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
  check 700 -9 2 0 3 4 5 6 7 8 9 10 -1 -2 -3 -4 -5 -6 -7 -8 -9 -10
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 701 5 23 21 19 17 15 13 9 9 6 5 1 19 21
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 -1 1 2 1 0 -1 -2 2 3 2
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 0 5 3 21 7 7 9 -10 5 0
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 1 23 21 19 17 15 13 9 9 6 5 1 19 -31 21 15
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 -109 -20 -30 -40 -50 -109 21 -70 -80 -90 -100 -110 -90
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 5 23 21 19 17 16 13 11 9 5 1 11 19
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 -30 5 3 -110 -1 -30 0 9 23 -10 0 23 5
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 -2 1 23 1 15 -1 -2 -1 -21 2
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 -100 -10 -20 -30 -40 -50 -60 -70 -110 -80 -90 -100 -110 -90 -90
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 -5 -8 0 -3 -5 2
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 5 23 21 17 15 13 11 9 7 5 1 13
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 12 -4 15 13 16 12 14 15 15
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 -10 5 3 7 8 -10 1 9 23 -10 0 -30
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 -8 1 -8 3 22 5 6 8 10 -1 -2 -3 -4 -5 -6 -7 -8 -10 -8 4 -10
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 -1 6 3 8 1 9 -1 -10 0 -1 8
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 -50 -80 1 1 0 0 -1 -1 -30 -2 2 3 3 4 5 5 5 6 7 -50 8 5
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 -9 2 0 3 4 5 6 8 9 10 -1 -2 -3 -4 -5 -6 -7 -8 -9 -10 6
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 -90 -109 23 21 17 15 13 11 9 -109 7 -90 1 17 9
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 -1 6 3 8 1 9 -1 -10 -10 0 0 8
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 -11 22 -11 19 17 15 13 9 9 6 5 1 19 -31 21 15 19
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 -5 -8 3 -5 2
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 1 23 4 21 -100 17 15 13 11 9 7 5 1 11
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 -20 -20 1 1 1 -2 -21 -2 -1 -21 2 2
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 4 23 4 21 19 17 13 11 9 7 1 11
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 -1 5 3 8 2 1 -50 -1 14 0
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 0 1 2 0 -2 2 17
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 -1 1 1 1 0 -1 -2 17 8 3
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 -11 -5 -8 -20 3 -3 -4 -11 3
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 -1 1 1 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 7 8 -2 2
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 -1 6 3 7 8 9 -1 -10 0 -1
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 0 5 3 8 2 1 -1 14 0
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 -5 2 -8 3 -5 2
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 5 24 21 19 17 15 12 11 9 7 5 1 11 5
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 -20 -40 -20 2 -2 -1 -1 -2 2 -2 -2
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 -3 11 -4 15 23 16 12 14 15 -3 15
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 -109 -10 -20 -40 2 -91 -109 21 -70 -80 -90 -100 -110 -109
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 12 -4 15 13 16 14 12 14 15 15
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 7 1 7 9 11 13 15 17 19 21 23
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 -9 1 2 3 4 5 6 7 8 9 10 -1 -2 -9 -3 -4 -5 -6 -7 -8 -9 -10 -4
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 5 22 21 19 17 15 13 11 9 5 5 1 19
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 -1 6 3 1 9 -1 -10 0 -1 8
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 -4 -8 2 -3 -4 -3 2 -3
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 -1 1 1 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 7 8 -2 2 -2
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 -20 -40 -20 2 -2 -1 -2 -2 2 -2 -2 -2
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 4 23 21 19 13 11 9 7 4 1 11
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 -3 1 2 -3 -4 5 -2
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 1 23 17 15 13 11 9 7 -90 1
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 -9 1 2 3 4 5 6 8 10 -1 -2 -3 -4 -5 -6 -7 -9 -10 -8 4 -9
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 -9 1 2 3 4 5 6 7 8 9 10 -1 -2 -9 -3 -4 -5 -6 -7 -8 -9 -10 -1
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
  check 750 -2 -20 1 1 -2 -1 -2 1 4
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 751 -4 11 -4 4 16 -7 15 15
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 -8 -8 -10 -3 -4 -4 -3 -3 -4
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 -10 5 3 7 8 -10 0 1 9 23 -10 0 6 -30
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 -11 22 -11 19 17 15 13 9 9 6 5 1 13 19 -31 21 15 19
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 -109 5 -10 -20 -30 -40 2 -91 -109 21 -70 -80 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 1 22 21 19 17 15 13 9 9 6 5 1 19 -31 21 15
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 758 -9 2 3 4 5 6 8 10 -1 -2 -3 -4 -5 -6 -7 -9 -10 -8 23 4 -9
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 -1 23 21 19 17 15 13 9 -1 6 6 1 19 -31 21 15
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 -10 -20 2 3 22 5 6 8 22 -1 -2 -3 -4 -5 -6 -8 -10 -8 4 -10
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 -80 23 2 -90 17 15 12 11 -2 9 7 5 -80 0 11 5 7 17
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 -30 5 3 -110 -1 -30 0 9 23 -10 0 23
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 3 5 3 21 7 7 9 5 0
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 -9 1 2 3 5 7 8 9 10 -1 -2 -3 -5 14 -6 -7 -7 -8 -9 -10 9 -6 -5
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 -100 -10 -20 -30 -40 -60 -70 -80 -90 -100 -110 -90
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 -30 5 -110 8 -2 -30 1 9 23 -10 0 23
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 -9 1 2 3 4 5 6 7 8 9 10 -1 -2 -9 -3 -4 -5 -6 -7 -8 -9 -10 -8
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 -91 2 5 3 -110 8 1 1 9 -91 -10 0 23
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 11 11 -4 15 13 16 12 14 15
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 -109 -20 -30 -40 -50 -109 21 -70 -80 -90 -100 -110 -90 -70
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 5 1 5 22 9 13 17 19 21 23 23
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 -1 1 20 1 0 1 -1 -2 8 4
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 -50 -80 1 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 -50 8 7 -1
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 5 21 19 17 15 13 11 9 5 1 19
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 -100 -10 -20 -30 -40 -50 21 -50 -90 -100 -110 -80 21
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 -100 -10 -20 -30 -40 -50 21 -50 -90 -100 -110 -80 21 -50
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 -1 1 1 1 0 -1 -2 8 3 -1 -1
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 5 23 17 21 19 17 15 13 11 9 7 5 1 1
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 -91 -10 -20 -30 -40 -50 -90 -21 -91 -110
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 -1 1 1 1 0 -1 -2 17 8 11
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 -9 1 2 3 4 5 6 7 8 9 10 -1 -2 -9 -3 -4 -5 -6 0 -8 -9 -10 -8
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 -1 20 2 1 0 -1 -2 2 3 -1
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 -80 23 2 -90 17 15 12 11 -2 9 7 5 -80 0 7 17 2
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 -1 23 19 21 17 15 13 11 9 7 -90 1 -1
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 -80 -80 1 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 -81 8
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 5 23 21 19 17 15 13 9 9 6 5 1 21 15
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 -21 -60 -20 1 1 1 -2 -1 -2 -1 -21 2 -1 1
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 1 23 21 19 17 15 12 11 9 7 -109 1 11
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 -4 -5 1 1 2 -4 5 -3
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 5 23 21 19 17 15 12 11 8 9 7 5 1 11 5
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 -80 23 2 -90 17 15 12 11 -2 9 7 5 -80 0 11 5 7 17 12 -90
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 -1 1 2 1 0 -1 -2 2 3 -1 2 -2
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 1 23 21 19 17 -29 13 9 9 6 5 1 19 21
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 -109 -10 -5 -30 -40 2 -91 -109 21 -70 -80 -90 -100 -110
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 -1 6 3 7 8 9 -1 -10 1 -1
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 -1 0 1 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 5 6 7 7 8
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 -9 1 9 3 4 5 6 8 10 -1 -2 -3 -4 -5 -6 -7 -9 -10 -8 4 -9
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 0 5 3 21 7 7 9 -10 5 0 9
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 -10 5 3 7 8 -30 1 9 23 -10 0 0 -30 7
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
  check 800 4 23 21 19 15 13 11 9 7 4 1 11 11
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 5 1 5 9 13 11 17 19 21 23
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 802 -1 5 3 9 2 1 10 -1 -10 0 10
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 5 23 21 19 17 16 11 9 5 1 11 19
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 -9 1 2 3 4 5 7 8 9 10 -1 -2 -9 -5 -3 -4 -5 -6 -7 -8 -9 -10 -1
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 -3 1 1 1 0 0 -1 -1 -3 3 -2 -50 3 3 4 5 5 6 7 7 8 0 6
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 2 13 21 19 17 16 11 9 5 1 11 13 2 19
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 -2 1 1 1 0 0 -1 -1 -2 3 -2 -50 3 3 4 5 5 6 7 7 8 0 6 1
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 -2 1 2 1 0 -1 -2 3 3 -1 -60 -1 2 -2
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 12 11 14 13 16 12 14 15
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 -100 -10 -20 21 -40 -50 -60 -70 -80 -90 -100 -110 -90 -40
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 -2 1 2 1 0 -1 -2 -81 3 -1
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 -10 1 2 3 4 5 6 7 8 -20 10 -1 -2 -9 -3 -4 -5 -6 0 -8 -9 -10 -8
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 -1 1 1 1 0 -1 -1 -2 2 -2 2 3 3 4 5 5 5 7 7 8
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 -100 -10 -20 -30 -40 -50 -60 -70 -80 -90 -91 -100 -110 -90
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 -100 -10 -20 -30 -40 -50 21 -70 -50 -90 -100 -110 -80 -100 -40
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 -100 -10 -20 -30 -40 -50 -60 -70 -80 -1 -90 -100 -110 -40
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 -1 5 3 7 8 2 1 -1 -10 0
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 5 23 21 17 15 13 11 9 7 5 8 1 13 9
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 -5 -8 3 -3 -5 -3
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 -9 1 2 3 4 5 7 8 9 10 -1 -2 -3 -4 -5 -6 -7 -7 -8 -9 -10 -7
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 -10 -8 -100 -10 -3 -4 -4 -3 -3 -4
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 -91 -10 -20 -30 -51 -40 -50 -80 -91 -110
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 -1 1 1 1 0 0 -1 -1 -2 -2 2 3 3 4 5 5 6 7 7 8 7
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 -21 1 1 1 -2 -30 -1 -2 -1 -21 2 1
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 5 1 5 9 13 17 19 23 23
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 5 23 17 21 19 17 15 13 11 9 7 5 1 7
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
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
