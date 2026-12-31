source ./solution.sh

# check CASE EXPECTED [INTEGER...]
# EXPECTED is "true" (exit status 0) or "false" (exit status 1).
check() {
  local c=$1; shift
  local expected=$1; shift
  local status result
  ( triples_sum_to_zero "$@" ) >/dev/null
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ $result != "$expected" ]]; then
    echo "case $c: got $result, expected $expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 false 1 3 5 0
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 false 1 3 5 -1
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 true 1 3 -2 1
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 false 1 2 3 7
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 false 1 2 5 7
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 true 2 4 -5 3 9 7
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 false 1
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 false 1 3 5 -100
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 false 100 3 5 -100
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 true 0 0 0
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 true 1 1 -2 -2
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 true 2 3 -5 0 1 -1
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 true 5 -5 10 0 -10
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 true 1 2 -3 -4 5 6
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 true 1 1 1 -2 -2 -2
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 true 1 2 3 -6 7 0 -1
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 true 1 -1 0 0 2 -2
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 true 10 -20 30 -40 50 -60
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 true 1 2 3 4 5 -9
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 true 0 1 0 0
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 true 1 2 3 -6 7 -1
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 false -2 -2
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 true 5 -5 -60 0 -10
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 false -2 -1
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 true 2 3 -5 0 4 1 -1
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 false 1 -2 -4
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 false -2
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 true 10 -20 30 -40 50 30 -60
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 true 1 3 -5 1 -1 2
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 true 1 2 3 -6 7 0 -6 -1
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 true 1 -2 -2 1
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 true 2 3 -10 -5 0 4 1 -1
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 false -1 -2 1
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 false 1 2 3 4 5 2 4
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 true 1 1 2 3 4 5 -9 1
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 true 1 1 2 3 4 5 -9 1 1
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 false 1 2 3 7 -1
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 true 1 2 3 -6 7 0 -1 2
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 false 1 2 3 4 5 4
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 false 5
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 false 2 3 7 1
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 true 1 1 2 3 4 5 -9 1 1 1
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 true 1 2 3 -6 4 7 0 -1 2
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 true 1 2 4 5 -9 3
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 true 2 3 -10 -5 1 4 1 -1
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 false 7 -2 -4
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 false -2 -10 0 -2
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 false 5 5 5
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 true 1 1 3 4 5 -9 1 1
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 true 1 1 -2 0 -2
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 true 10 -20 30 -20 6 -40 50 -60 -60 10
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 false -2 30 0 -2
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 true 1 2 3 -6 7 0 -6 -1 7
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 true 1 2 3 -6 7 0 -6 -1 7 1
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 false 1 1 2 3 4 4 -9 1
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 true 2 3 -10 -5 1 4 1 -1 3
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 false 1 2 3 4 5 2 4 5 5
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 true 1 1 -1 1 -2
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 true 1 2 3 -6 7 0 6 -1 2
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 true 10 -20 30 -20 6 -40 50 -60 10 -40
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 true 1 1 -2 -3
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 false 1 2 3 4 -9 4 2
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 true 1 1 1 -2 -2 -2 1
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 true 1 2 3 -6 7 0 -6 -1 7 1 -1 -6
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 true -2 1 2 3 4 5 -9 1
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 true 1 2 3 -6 0 -1
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 true -1 -2 1 1
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 true 1 2 -3 -4 6 6
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 false 2 3 7 7 1
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 true 10 -20 30 -40 50 -60 30
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 true 1 2 3 -6 7 0 -1 2 1
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 false 2 3 -6 0 0
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 true 1 2 -3 2 6 6
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 false 1 2 3 7 -1 3
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 false 1 1 -3
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 true 10 -20 30 -40 50 30 -60 30
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 true 1 2 3 -6 7 0 -6 2 -1 7 1 -1 -6
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 true 2 3 -5 0 4 0 1 2 -1
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 false 1 4 2 3 -1 4 5 2 4
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 true 1 2 3 -6 7 5 -1
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 true 1 6 3 -6 7 0 -6 -1 7 1 -1 -6
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 true 10 -20 30 -39 31 50 30 -60
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 true 2 3 -5 0 3 0 1 2 -1
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 true 1 2 31 -6 7 0 -1 2 1 3
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 true 0 2 3 -6 -10 0 -1 2 1 1
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 true 1 2 3 -6 7 0 -6 -1 7 -6
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 true 10 -20 29 -20 6 -40 50 -60 10 -40
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 false 2 3 50 0 3 0 4 2 -1 2
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 true 1 2 3 -6 -6 7 -6 -1
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 true 2 5 3 -10 -5 0 4 1 -1
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 true -10 1 1 2 3 4 5 5 -9 1
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 false 0 1 -2 -3
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 true 1 2 3 -6 7 5 -1 5
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 true 1 2 3 -6 7 5 -1 5 1
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 false 1 2 3 2 5 4
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 true 2 3 -5 0 -3 4 1 -1
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 false -3 -2
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 true 10 -19 30 -40 50 30 -60
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 false 1 1 -1 6 1 -1
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 true 0 2 3 -6 -10 0 -1 2 1 1 -1
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 false 1 1 -1 6 1 -1 1
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 false 1 1 -6 6 1 -1 1
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 true 10 -20 30 -20 6 -40 50 -60 -60
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 true 1 2 3 -6 7 0 -6 -1 7 -1
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 true 1 2 -3 -4 5 6 -4
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 false -1
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 true 0 0 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 true 1 2 3 4 -5 -6 -10 7
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 true 11 12 13 14 -2 -3 -4 -8
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 true 100 -200 300 -400 -1 2 -3 4
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 true 25 -20 8 7 -5 33 -6 14 9
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 true 0 1 2 3 4 5 -10 -20 -30 10 20 30
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 true 1 2 -3 -4 5 6 -7 -8 9 10 -11 -12
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 true 100 200 300 -400 -500 -600 700 -800 -900 1000 -50 75
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 true 1 2 3 4 5 6 7 8 9 10 -11 -12 -13 -14 -15
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 1000 -50 75
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 true 1 2 3 4 5 6 7 8 9 10 -11 -12 -13 -14 -15 -11
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 true -401 100 -200 300 -400 -1 2 -3 4
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 true 25 -20 8 7 -5 33 -6 14 9 14 7
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 true 25 -20 8 7 -5 33 -6 14 9 14 7 -10
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 true 1 2 3 4 5 6 7 -15 8 9 10 -11 -12 -13 -14 -15
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 true 25 -20 8 7 -5 33 -6 14 9 7 7 14
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 true 1 2 3 4 -11 5 6 7 -15 14 8 9 10 -11 -12 -13 -14 -15 7
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 true 1 2 3 4 -11 5 6 7 -15 14 8 9 10 -11 -12 -13 -14 -15 7 2
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 -3 1000 -50 75
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 true 1 2 3 4 -5 -6 7
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 true 1 2 -3 -4 5 6 -7 -8 9 10 -12
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 true 1 3 4 -11 5 6 7 -15 14 9 10 -11 -12 -13 -14 -15 7 2 14
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 false 25 8 7 -5 33 -6 14 9 14 7
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 true 1 2 3 4 5 6 7 -15 8 9 11 -11 -12 -13 -14 -15
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 true 1 3 4 12 -11 5 6 7 -15 14 9 10 -11 -12 -13 -14 -15 7 2 14
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 true 25 -20 8 7 -5 33 -6 14 -4 9 14 7
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 -7 0 -50 75
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 false 25 8 -5 33 -6 14 9 14 7 -5
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 false 25 -20 8 7 33 -6 14 9 7 7
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 true -401 100 -200 300 -400 11 -199 -3 4
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 true 1 2 3 -800 4 5 6 7 -15 8 9 11 -11 -12 -13 -14 -15 -11
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 false -20 8 7 33 -6 14 9 7 7
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 false 25 8 7 -5 33 -6 14 9 14 7 14
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 false 25 -14 -5 33 -6 14 14 7 -5
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 false -5 8 7 -5 33 -6 14 9 14 -90 14
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 true 1 2 3 4 -5 -6 -15 -10 7
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 true 1 2 8 3 4 5 6 8 9 10 -12 -13 -14 -15
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 true 25 -20 7 -5 11 33 -6 14 9 14 7 8
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 true 25 -20 7 -5 11 33 -6 14 9 14 7 8 14
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 true 1 2 3 4 5 6 7 8 -12 10 -12 -11 -12 -13 -14 -15 7
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 true 1 2 3 -800 -15 4 5 6 7 -15 8 9 11 -11 -12 -13 -14 -15 -11
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 true 25 33 -20 7 -5 11 33 -6 14 9 14 7 8
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 false -20 8 7 33 -7 -6 14 9 7 7
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 false -20 8 -20 7 33 -6 14 8 7 7
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 true 1 1 3 4 5 6 7 8 9 11 -11 -12 -13 -14 -15
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 true 7 25 -5 -20 8 7 -5 33 -6 14 9 14 7 -10
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -70 -800 -900 -3 1000 -50 75 700
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 true 1 2 -3 -8 -4 5 6 -7 -8 9 -12 -8
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 true -20 8 7 33 -7 -6 13 9 7 7 33
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 true 1 2 -3 5 6 -7 -8 9 10 -11 -12
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -70 -800 -900 -3 1000 -50 75 700 -60
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 true 1 2 -3 5 6 -8 9 10 -11 -12
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 true 25 -20 8 7 -5 33 -6 14 -4 9 14 7 25 7
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 true -20 8 -21 7 33 -6 14 14 7 7
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 true 10 20 30 -40 -50 -60 -20 -70 -80 100 200 300 -400 -500 -600 3 -800 -900 1000 -50 75
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 true 1 2 3 4 -5 -6 3 -15 -10 7
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 true 1 2 3 4 -5 -6 3 -15 7
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 true -401 100 -200 300 -400 11 -199 -3 3
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 true 25 -20 7 -5 33 33 -6 14 9 14 7 8
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 true -20 8 7 33 -7 -6 13 9 7 7 9
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 true 2 -3 -4 5 6 -7 -8 9 10 -12
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 true 1 2 8 3 4 5 -2 6 8 9 10 -12 -13 -14 -15
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 true 12 13 14 -2 -3 -4 -8
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 false -600 -20 8 -20 7 33 -6 14 9 7 7
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 true 2 -3 -4 5 6 -7 -8 9 10 -12 5
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 true 25 32 -20 7 -5 33 33 -6 14 9 14 7 8
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 true 2 -2 -4 5 6 -7 -8 -6 9 10 -12 -3
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 true 1 2 3 4 5 6 8 9 10 -12 -13 -14 -15 3
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 false 25 33 7 -5 33 -6 14 9 14 7 8 -6
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 true 10 20 30 32 -40 -50 -60 -20 -70 -80 100 200 300 -400 -500 -600 3 -800 -900 1000 -50 75
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 true 11 6 12 13 14 -2 -3 -4 0 -8
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 false 25 8 8 -5 33 -6 14 9 7 -5
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 true 2 3 4 -5 -6 -15 -10 7 -5
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 true 1 2 -3 5 -50 6 -8 9 10 -11 -12
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 false -20 8 -20 -200 33 -6 14 8 7 7 -20
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 true 25 33 -20 7 -5 11 33 -6 14 9 14 7 33 8
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 true 25 -20 8 8 7 -5 33 -6 14 -4 9 14 7
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 true 11 12 13 14 -3 -9 -4 -8 -4
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 true 1 2 3 4 -11 5 6 7 -15 14 8 9 10 3 -11 -12 -13 -14 -15 7 2
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 true 10 20 30 -40 -50 -60 -70 -80 -91 100 200 1000 300 -400 -500 -600 700 -800 -900 -7 0 -50 75
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 true 0 2 3 4 5 -10 -20 -30 10 20 30 5
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 -7 0 -50 75 200 20
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 true 10 20 30 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 -7 0 -50 75
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 true 1 2 -3 -4 5 -7 -8 9 10 -11 -12 2
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 -7 0 -50 75 700
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 true 1 2 3 3 5 6 7 -15 8 9 11 -11 -12 -13 -14 -15
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 true 25 -20 8 8 7 -5 33 -4 9 14 7
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 true -21 -20 8 7 33 -7 -6 13 9 7 7 9
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 true 10 20 30 -40 75 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 1000 -50 75 -800 1000
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 true 1 2 3 4 5 6 7 8 -12 10 -12 -4 -11 -12 -13 -14 -15 7
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 false 25 8 8 -5 33 -6 14 7 -5
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 true 1 2 -3 -4 5 -7 -8 9 10 -11 -12
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 true 1 2 -3 -4 5 6 -7 -8 9 10 7 -12 2
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 false 25 8 -5 5 14 9 7 -5
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 false -20 8 -20 7 33 -6 14 8 200 7
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -600 700 -800 -900 1000 -50 75 -70
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 true 1 2 -3 -4 5 -8 -8 9 10 -11 -12 2 -8
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 true 1 2 -3 -4 5 6 1000 -8 9 10 7 -12 2
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 true 1 2 -3 -4 5 6 -8 9 10 -11 -11 6
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 true 1 -3 -4 5 6 1000 -8 9 10 7 -12 2 10 6
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 true -800 1 2 3 -800 -15 4 5 6 7 -15 8 9 11 -11 -12 -13 -14 -15 -11
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 true 1 2 3 4 -11 5 6 7 -15 8 9 10 -11 -12 -91 -14 -15 7
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 true 100 -200 300 -400 -1 2 -3 4 4
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 true 100 -200 300 -400 -1 2 -3 4 -200
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 true -600 -21 8 -20 7 33 -6 14 9 7 7
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 true -401 -5 100 -200 -400 -1 2 -3 4
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 true 12 -11 13 14 -2 -3 -4 -8
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 true 1 2 3 4 -5 -6 -60 3 -15 7 3
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 true 25 -20 7 -5 33 33 -6 14 9 14 6 8
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 true 1 2 8 10 3 4 5 6 9 10 -12 -13 -14 -15
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 true 1 2 3 1 4 5 6 7 8 -12 10 -12 -11 -12 -13 -14 -15 7
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 true 25 -20 8 8 33 -6 14 9 7 26 7
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 false -20 8 -20 -200 33 -6 4 14 8 7 7 -20
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 true 10 20 30 -40 -50 -60 -70 -80 -90 999 100 200 300 -400 -500 -600 700 -70 -800 -900 -3 1000 -50 75 700
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 true 10 20 30 -40 -50 -60 -70 -80 -91 100 200 1000 300 -400 -500 -600 700 -800 -900 -7 0 -50 75 30 -91
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 true 25 -20 8 -5 33 -6 14 9 7 7 14
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 false 25 -20 8 7 33 -6 14 -7 7 7
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 true 1 2 3 4 -5 -6 7 -5
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 false 25 8 7 -5 33 -6 14 9 14 3
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -500 -600 700 -800 -900 -7 0 -50 75 200 20
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 true 2 -2 -4 -80 6 -7 -8 -6 9 10 -12 -3 6
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 true 12 13 14 -2 -3 -4 -8 12
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 true 25 -20 8 8 33 -6 14 10 7 26 7
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 true 1 2 -3 -4 5 -7 -8 9 10 -11 -12 -12
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 true 0 0 100 0 0 12 0 0 0 0 0 100
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 false 25 8 700 -5 33 -6 14 10 14 7
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 false 25 32 7 -5 33 33 -6 14 9 14 7 8
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 true -401 100 -199 300 -400 -1 2 -3 4
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 false -5 8 7 -5 33 -7 14 9 14 -90 14
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 true 1 2 3 4 -5 -6 3 -15 7 -5
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 true 25 -20 8 6 -5 33 -6 14 9 14 7
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 true 1 2 3 -15 4 7 -15 8 9 11 -11 -12 -13 -14 -15 -11
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 false -20 8 -20 -200 33 -6 4 14 8 7 7 -20 33
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 true 1 2 3 4 -5 -5 -6 7
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 true 0 2 3 4 -800 -20 -30 10 20 30 5
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 true 25 -20 7 -5 11 33 -6 32 14 7 8 11 14 32
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 true 1 2 3 4 -5 -6 -60 3 -15 7 3 -60
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 true 10 20 30 -40 75 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 1000 -50 75 -8 1000
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 true 25 -20 8 7 -5 33 -6 14 9 14 7 -10 -10
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 true 25 -20 8 7 -5 33 -6 8 14 9 14 7 -10
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 true 1 2 3 4 -5 -6 -15 7
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 true 1 2 3 4 -11 6 7 -15 2 14 8 9 10 -11 -12 -14 -15 7
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 true 1 1 3 4 5 6 7 8 30 11 -11 -12 -13 -14 -15
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 true 25 -20 8 8 7 -5 33 -4 9 14 7 14
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 true -20 8 7 33 -7 -6 13 9 7 7 9 9
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 -7 0 -50 75 -900
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 false 25 8 8 -5 33 -6 14 25 9 7 -5
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 true 1 2 -13 3 -800 -15 4 5 6 7 -15 -14 8 9 11 -11 -12 -13 -14 -15 -11
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 true 11 12 13 14 -3 -9 -4 -8
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 true 1 2 3 4 -6 -14 7
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 true 11 6 12 13 14 -2 -3 -4 0 -8 6
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 true -800 1 2 3 -800 -15 4 5 6 7 -15 8 9 11 -11 -12 -13 -14 -15 6 -11
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 true 25 -20 7 -5 11 33 -6 14 9 14 7 8 8
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 true 1 3 -3 -4 5 6 -8 -15 9 10 -11 -11 6
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 true 1 2 3 4 -5 -16 -6 -60 3 -15 7 3 -60
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 true 1 3 4 12 -11 5 6 7 -15 14 9 10 -11 -12 -13 -15 7 2 14
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 true 25 -20 7 -5 33 33 -6 14 9 14 7 8 14
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 true -20 8 7 33 -7 -6 13 9 7 9
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 true 11 12 13 -30 -3 -9 -4
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 false 25 8 8 -5 33 -6 14 9 7 -5 -5
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 true 1 -3 4 5 6 9 10 -11 -11 3 6
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 true 1 2 8 3 4 5 -2 6 8 9 10 -12 -13 -14 5 -15 8
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 true 0 1 2 3 4 5 -10 -6 -20 -30 10 20 30
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 true 1 2 -3 -4 5 -6 75 -7 -8 9 10 -13 -11 -12 2
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 true 1 2 3 4 5 6 8 10 -12 -13 -14 -15 3
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 true 1 2 -3 5 -50 6 -8 9 10 -11
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 false -20 8 -20 7 33 -6 14 8 1000 7
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 true 2 -2 -4 -80 6 -7 -8 -6 9 10 -12 6
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 true 1 2 3 3 5 6 -15 9 11 -11 -12 -13 -14 -15
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 true 25 -20 8 7 -5 33 -6 32 14 9 14
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 true 0 12 1 2 3 4 5 -5 -10 -6 -20 -30 10 20 30
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 true 25 -40 8 7 -5 33 -6 32 14 14 -20
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 true 2 -2 -4 5 6 -199 -7 -8 -6 9 10 -12 -3
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 false -20 8 -20 7 33 -6 14 8 200 0 7
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 false -20 8 -20 7 33 -6 14 -9 200 7
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 true 1 2 3 -800 4 5 6 7 -15 9 9 11 -11 -12 -13 -14 -15 -11
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 true 1 2 -3 5 6 -8 9 10 -11 -12 1
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 false 8 -20 7 33 -6 14 -9 200 7
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 true 1 2 3 3 5 6 -15 9 11 -11 -12 -13 -14
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 true 1 2 3 4 -200 -600 -5 -6 3 -15 7
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 true 10 20 30 -40 -50 -60 -70 -80 -91 200 1000 300 -400 -500 -600 700 -800 -900 -7 0 -50 75 30 -91
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 true 1 2 -3 -8 5 6 -7 -8 9 -12 -8
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 false -5 8 7 -5 33 -7 14 9 14 -90 14 14
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 true 2 -2 -4 5 6 -7 -8 -6 9 10 -12 -3 6
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 true -21 -20 7 33 -7 -6 13 9 7 7 -3
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 false 25 8 -5 33 -6 14 7 -5 25
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 true 1 2 -7 -3 -8 -4 5 -7 -8 9 -12 -8
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 true 25 -20 7 -5 11 33 -6 14 9 14 7 8 11
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 false 25 8 -5 14 9 7 -5
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 true 25 -20 -19 8 7 -5 33 -6 32 14 9 14
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 true 25 -20 12 8 8 33 -6 14 10 7 26 7
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 false 25 8 -5 5 14 9 7 -5 -5
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 true -60 0 12 1 2 3 4 5 -5 -10 -6 -20 -30 10 20 30
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 true 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 -7 0 -50 75 -900
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 true -5 8 7 -5 -8 33 -7 14 9 14 -19 14 -7
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 true 10 20 -40 -50 -60 -20 -70 -80 100 200 2 300 -400 -500 -600 3 -800 -900 1000 -50 75 10
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 true 11 12 13 -30 12 -9 10 -4 -3
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 true 10 20 -40 -50 -60 -20 -70 -80 100 200 2 300 -400 -500 -600 3 -800 -900 1000 -50 75 -7 75
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 true 10 20 30 -50 -60 -70 -80 -90 100 200 300 5 -500 2 -600 700 -800 -900 -7 0 -50 75
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 true 2 -2 -4 -400 6 -7 -8 -6 9 10 -12 -3
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 true 1 2 -3 5 6 -8 9 10 -11 -12 -3 2 -8
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 true -8 1 2 3 4 5 -10 -6 -20 -30 10 20 30
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 true 10 20 30 -40 -50 -60 -70 -80 100 200 300 -500 -600 700 -800 -900 -7 0 -50 75 200 20
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 true 1 2 -3 -4 5 -7 -8 9 -6 10 -11 -12 -12
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 true 25 -20 13 8 8 33 -6 14 10 7 26 7
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 false 25 8 -4 33 -6 14 7 -5 33
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 true 1 2 3 -5 -6 -15 -10 7
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 true 1 2 3 -800 4 5 6 7 -15 9 9 11 -11 -12 -13 -40 -14 -15 -11
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 true 1 2 3 4 -5 -6 3 -15 3 7 -5
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 true -21 -20 7 33 7 -6 13 9 7 7 -3
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 true 1 2 -8 5 6 -8 9 26 10 -11 -12 -3 2 -8
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 true 2 -2 -4 6 -7 -8 9 10 -12 -3
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 true 10 20 30 -40 75 -50 -60 -80 -90 100 200 300 -400 -500 -600 700 -800 1000 -50 75 -8 1000
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 true 10 20 30 -60 -70 -80 -90 100 200 300 5 -500 2 -600 700 -800 -900 -7 0 -50 75
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 true -21 -20 7 33 7 8 -6 13 9 7 7 -3 -6
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 false -20 8 -20 7 33 -6 14 8 7 7 8
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 true -2 -4 6 -7 -8 9 10 -12 -3
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 false -20 8 -20 7 33 -6 14 -9 7
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 true 1 2 3 3 5 6 -15 9 11 -11 -12 -13 -14 -15 -12
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 true 11 12 13 -30 -9 10 -4 -3
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 true -20 8 7 33 -7 -6 13 9 7 7
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 true 10 20 30 -60 -70 -80 -90 100 200 300 5 -500 2 -600 700 -800 -900 -7 0 -50 75 -900
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 false 25 8 7 -5 33 -6 14 9 14 7 -6
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 true 2 -2 -4 -80 6 -7 -8 -6 9 10 -12 -3 6 6
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 true 1 2 -3 -4 5 6 -7 -8 9 10 -12 9 -3
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 false 25 33 7 -5 33 -6 14 14 7 8 25
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 true -20 8 7 33 -7 -6 13 9 7 9 13
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 true 1 2 3 -15 4 7 -15 8 9 11 -11 -12 -13 -14 -15 -11 9
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 true 6 7 25 -5 -20 8 7 -5 33 -6 14 -4 9 14 7 -10
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 true 2 -3 5 -50 6 -8 9 10 -11 -12 9
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 false -600 -20 8 -20 7 33 -6 14 7 8
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 true 1 1 3 -800 -15 4 5 6 7 -15 8 9 11 -11 -12 -13 -14 -15 -11 1
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 true 2 -3 5 -50 6 -8 9 10 -11 -6 9
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 true 1 2 3 -800 4 5 6 7 -15 8 9 11 -11 -12 -13 -13 -15 -11
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 true 10 20 30 -40 -50 -60 -70 -80 -91 9 200 1000 300 -400 -500 700 -800 -900 -7 0 -50 75 30 -91
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 false 25 8 33 -6 14 7 -5
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 true 1 700 2 -3 -4 5 -8 -8 9 10 -11 -12 2 -8
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 -7 0 -50 75 700 300
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 true -21 -20 7 33 1000 -7 -6 13 9 7 7 -3
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 true 1 2 3 4 5 6 7 8 9 10 -11 -12 -13 -14 -11
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 true 1 2 3 4 -11 5 6 7 -15 14 8 9 10 -11 -12 -13 -14 -15 7 7
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 true -30 10 20 30 -40 -50 -61 -70 -80 -90 100 100 300 -500 -600 -14 -800 -900 -7 0 -50 75 200 20
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 false 25 8 8 -5 33 -6 14 9 7 -5 8
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 true 2 -2 -4 5 6 -8 -12 -6 9 10 -12 -3
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 true 1 2 3 4 6 7 3 2 14 8 9 10 -11 -12 -14 -15 7
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 true 1 2 3 4 -11 5 6 7 -15 8 9 -11 -12 -91 -14 -15 7
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 true 1 2 -3 -4 5 6 -7 -8 9 10 -11 7 -12 2
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 false 32 25 8 7 -5 -6 5 9 14 3
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 true 25 -20 7 -5 11 33 -6 14 9 14 7 11 11 -5
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 true 1 1 -3 5 -50 6 -8 9 1000 -11 -12
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 true 0 0 100 0 0 12 0 0 0 0 -1 0 100
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 true 25 -20 8 7 33 -6 14 9 -21 14 7 -10 -10
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 true 1 5 2 3 4 5 6 7 9 9 10 -11 -12 -13 -14 -11
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 true 24 -20 8 8 7 -5 33 -4 9 14 7
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 true 2 -3 -3 5 6 -7 -8 9 10 -12
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 false 32 25 8 7 -5 -6 5 9 14 3 32
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 false -20 8 -20 7 33 14 -6 14 8 7 7 -20
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 true 12 13 14 -2 -10 -4 8
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 false 12 13 14 -2 -3 -4 12
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 true 2 2 3 -15 4 7 -15 8 9 11 -11 -12 -13 -14 -15 -11 7
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 true 2 -2 -4 6 -7 -8 9 10 -3 6
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 true 25 -20 7 -5 11 33 -6 32 14 7 8 11 14 32 11
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -500 700 -14 -800 -900 -7 0 -50 75 700 300 -50
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 true 1 2 -8 5 6 -8 9 26 10 -11 -12 2 -8
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 true 2 -2 -4 -80 6 -7 -8 -6 9 -12 -3 6
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 false 24 -20 8 7 -5 33 -6 14 9 14 7 -10 -10
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 true 1 2 3 4 5 6 7 8 9 10 -11 -12 -13 -13 -14 -11 -13
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 false -600 -20 8 -20 7 33 -6 14 9 7 7 9
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 true 2 -2 -4 5 6 -199 -7 -8 -6 9 10 -12 -3 -8
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 true 25 -20 8 7 -5 33 -6 14 -4 9 14 -800 25
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 true 0 0 100 0 0 12 12 0 0 0 0 -1 0 100
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 true -500 2 -2 -4 6 -7 -8 9 10 -3 6
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 true 1 2 3 -800 4 5 6 7 9 9 11 -11 -12 -13 -40 -14 -15 -11
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 true 1 2 8 3 4 5 -2 6 8 9 10 -12 -13 -14 -15 -2
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 true 1 2 -3 5 6 -8 9 10 -61 -12
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 true -20 8 7 33 -7 13 9 7 9
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 true -21 -20 7 33 -7 -6 999 13 9 7 7 -3 7
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 true 1 5 2 3 4 5 6 7 9 9 10 -11 -12 -13 -11
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 true 20 25 -20 8 -5 33 -6 14 9 7 7 14
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 true -2 -4 6 -7 -8 9 6 -12 -3
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 true 2 -2 -4 -400 -7 -8 9 10 -3 6 6
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 true 1 2 3 5 6 7 8 -12 -12 -6 -12 -13 -14 -15 7
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 true 11 6 13 9 14 -3 -4 0 -8
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 true 1 2 -3 5 6 -8 9 -12 -11 -12
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 true 32 25 8 7 -5 -6 5 9 14 3 3
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 true -60 0 12 1 2 3 5 -10 -6 -20 -30 10 20 30
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 true 1 2 -3 -4 5 6 -8 9 10 -11 -12
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 true 1 2 -3 5 6 -8 9 10 -11 -12 -8
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 true 1 2 -8 5 6 -8 26 10 -11 -12 2 -8
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 true 1 2 3 4 5 6 7 8 -12 10 -12 -4 -11 -12 -13 -14 -15 7 -12
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 true 1 2 8 3 4 4 -2 6 8 9 10 -12 -13 -14 -15 -14
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 true 1 2 3 4 7 3 14 8 9 10 2 -12 -14 -15 7 -12
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 true 10 20 30 -40 -50 -60 -20 -70 -80 100 200 300 -400 -500 -600 3 -800 -900 -501 1000 -50 75
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 false 25 33 7 33 -7 14 9 14 7 8 -6
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 true 25 -20 14 8 8 33 -6 14 10 7 26 7
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 true 1 2 3 1 4 5 6 7 8 10 -12 -11 -12 -13 -14 -15 7 -13
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 true 1 2 -4 3 4 -5 -6 -15 7
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 true 10 20 30 -50 -60 -70 -61 -90 100 200 300 -400 -500 700 -800 -900 -7 0 -50 75 700
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 true 1 2 3 4 5 6 7 8 -12 10 -500 -12 -4 -11 -12 -13 -14 -15 7
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 true 25 -20 8 7 -5 33 -6 32 14 9 14 25 33
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 true 1 25 -3 -4 5 6 1000 -91 -8 9 10 7 -12 2
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 false 25 9 8 7 -5 33 -6 14 9 14 7
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 true 1 2 -3 5 -50 6 -8 9 10 -12
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 true -401 -5 100 -200 -400 -1 2 -3 4 100
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 -400 -500 -600 700 -800 -900 -7 0 -50 75
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 false 25 -20 8 7 33 -6 14 7 7
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 true 2 -7 -3 -8 -4 5 -8 9 -12 -8
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 true -401 100 -400 -200 300 -400 11 -199 4
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 true 25 7 -14 -5 33 8 14 14 7 -5
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 true 25 -20 8 -5 33 -6 15 9 7 7 14
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 true 6 7 25 -5 -20 8 -5 33 -6 14 -4 9 14 7 -10
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 -7 0 -50 75 200 20 700
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 true 2 -2 -4 5 -7 -8 -6 9 10 -12 -3
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 true -401 -5 100 -200 -1 2 -3 4 -401
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 true 1 2 3 -800 4 5 6 7 -15 9 9 11 -11 -12 -13 -40 -41 -14 -15 -11
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 true 25 -20 8 8 33 -6 14 9 7 26 7 26
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 true -800 1 2 3 -800 5 6 7 -15 8 9 11 -11 -12 -13 -14 -15 -11
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 true 1 2 3 4 5 6 7 8 9 10 -11 -12 -13 -14 -11 -11
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 true 25 33 -20 7 -10 -5 11 33 -6 14 9 14 7 33 8
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 true -800 1 2 3 1 4 5 6 7 8 -12 10 -13 -11 -12 -13 -14 -15 7
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 true 2 -2 -80 6 -7 -8 -6 9 -12 -3 6
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 true 1 2 -3 5 4 6 -8 9 10 -61 -12
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 -400 -500 -600 700 -800 -900 -7 0 -15 75
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 true -800 1 2 3 -800 -15 4 5 6 7 -15 8 9 11 -11 -12 -13 -14 -15 -11 1
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -900 -7 0 -50 75 700
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 true 25 -20 8 7 -5 33 -6 14 -4 -7 9 14 7 25 7 -4
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 true 25 -20 -401 7 -5 11 33 300 -6 14 9 14 7 8
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 true 1 2 3 -5 -6 -15 7
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 true 1 33 3 4 -5 -6 -10 7
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 true 1 2 -13 -11 -800 -70 -15 4 5 6 7 -15 -14 8 9 11 -11 -12 -13 -14 -15 -11
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 true -800 1 2 3 -800 -15 4 5 6 7 -15 8 9 11 -11 -12 -13 -14 -15 -11 1 -11
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 true 2 -2 -4 5 6 -7 -8 -6 9 10 -12 -600 -3
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 false 26 32 7 -5 33 33 13 -6 14 9 14 7 8
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 false -20 -20 -200 33 4 -20 14 8 7 7 -20 33
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 true 10 20 30 -40 -50 -8 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 -7 0 -50 75 200 20 700 -90
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 true 20 25 -20 -14 8 -5 33 -6 14 9 7 7 14 7
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 true 1 3 -5 -6 -15 -10 7
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 false 25 8 8 -5 -50 33 -6 14 9 200 7 -5 7
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 true 1 2 3 -6 -6 -15 -10 7 -15
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 true 2 8 10 3 4 5 6 9 10 -12 -13 -14 -15 8
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 true 1 2 3 -6 -6 -15 -7 -10 7 -15
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 false -20 8 -20 -200 33 33 -6 14 8 7 7 -20
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 true 25 -20 7 -5 33 33 -6 14 9 14 8 7 8 14 9
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 true 2 3 4 -5 -6 -60 3 -15 7 3
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 false 25 -14 -5 33 -6 14 14 -41 7 -5
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 true 1 34 3 4 -5 -6 -10 -21 7
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 true 1 2 5 6 -8 9 -12 -11 -12
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 true 1 2 -3 -4 5 6 -20 -8 9 10 -12
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 true 25 -20 8 7 -5 33 -6 32 14 9 14 25 33 25 7
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 true 1 2 3 4 5 6 7 -15 -80 9 11 -11 -12 -13 -14 -15 -11
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 true 10 20 30 -40 -50 -60 -70 -80 -91 200 1000 300 -400 -500 -600 700 -800 -7 0 -50 75 30 -91 -7
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 true -20 8 7 33 -7 -6 13 7 9
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 false 8 -5 5 14 9 7 -5 -5
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 true 25 -20 8 -5 8 -6 8 14 14 7 -10
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 true 1 2 -13 -11 -800 -70 -15 4 5 6 7 -15 -14 8 9 11 -11 -12 -13 -14 -15 -11 4 -15
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 true 2 -3 -51 5 -50 6 -8 9 32 10 -12
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 true 1 2 3 4 -11 5 6 7 -15 14 8 9 10 -11 -12 -13 -14 -15 7 9
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 true 2 -2 -4 5 6 -7 -8 9 10 -12 -3 6
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 true 10 20 30 32 -40 -50 -60 -20 -70 100 200 300 -400 -500 -600 3 -800 -900 1000 -50 75
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 true 2 8 10 3 4 5 6 9 10 -12 -13 -14 -15 8 8
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 true 2 -3 5 -50 6 -8 9 10 -11 -6 9 9
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 true 1 3 4 -6 -14 7 2 2
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 true 2 -4 6 -7 -8 9 10 -12 -3 -8
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 true 10 20 30 -40 -50 -60 -70 -80 100 200 1000 300 -400 -500 -600 700 -800 -900 -7 0 -50 75 30 -91
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 true 1 2 8 3 4 5 -2 6 8 9 10 -12 -13 -14 -15 -2 4
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 true 0 0 0 0 0 0 0 -9 0 0
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 true 2 -2 -4 -80 6 -7 -8 -6 9 10 -12 -600 -3 6
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 true 10 20 30 32 75 -40 -50 -60 -20 -70 -80 100 200 300 -400 -500 -600 3 -800 -900 1000 -50 75
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 true -800 1 2 3 -800 -15 4 5 6 7 -15 8 9 11 -11 -12 -13 -14 -15 -11 1 2
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 true 2 -2 -4 5 -7 -8 9 10 -12 -3 6
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 -7 0 -50 75 -900 -70
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 true 1 2 -3 5 6 -8 9 10 -11
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 true 7 25 -5 -20 8 7 -5 33 -6 14 9 14 7 -20
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 true -60 0 12 1 2 3 5 -10 10 -6 -20 -30 10 20 30
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 true 10 30 -40 -50 -60 -70 -80 -90 999 100 200 300 -400 -500 -600 700 -70 -800 -900 -3 1000 -50 75 700
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 true 2 -4 6 -7 -8 9 10 -12 -500 -8
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 true 1 -3 -4 5 -7 -8 9 10 -12 -12
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 true -199 2 3 1 4 5 6 7 8 10 -12 -11 -12 -13 -14 -15 8 7 -13 7
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 false -5 8 7 -5 33 33 -7 14 9 14 -90 15
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 true -20 8 7 33 -7 -6 13 7 7 33
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 true 11 6 12 13 14 -2 -3 -4 0 -8 14
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 true 4 0 2 3 4 -800 -20 -30 20 30 5
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 true 25 32 -20 7 -5 33 33 -6 14 9 14 7 8 33
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 true 11 6 12 13 14 -3 -4 0 -8 -8
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 true 2 -3 -8 -4 5 -8 9 3 -12 -8
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 true 100 -200 300 -400 -1 2 -3 4 5 100 -200
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 true 25 -20 7 -5 11 33 -6 14 9 14 7 11 11 -5 11
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 true 10 20 30 -40 75 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 1001 -50 75 -8 1000
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 true -199 2 3 1 4 5 6 7 8 10 -14 -11 -12 -13 -14 -15 8 7 -13 7
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 true 2 -2 -4 -80 6 -7 -8 -401 9 10 -12 -3 6 6
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 true 1 2 -3 -4 4 6 -8 9 10 -11 -12
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 true -20 8 -20 7 33 14 15 -6 14 8 7 7 -21 -20 -20
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 false 25 8 -5 5 14 7 -5
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 true 1 2 -3 -4 5 -7 -8 9 -6 10 -11 -12 -6
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 false 8 -20 7 33 -6 14 -9 7 -6
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 true 1 2 -3 -4 5 -6 75 -7 -8 9 9 -13 -11 -12 2
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 true 1 5 2 3 4 5 6 -2 9 9 10 -11 -12 -13 -14 -11
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 false -20 8 -20 -200 33 -6 4 14 8 7 32 7 -20 33 -6
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 true 2 -2 -4 6 -7 -8 9 10 -12 -3 -8
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 true 25 -40 8 7 -5 33 -6 32 14 14 -20 8
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 true -21 -20 7 33 7 8 -6 13 9 7 7 -3 -6 33
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 true 1 2 3 -2 -5 -6 -15 7 -15
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 false -20 8 -20 7 33 -6 14 -9 7 33
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 true 2 8 10 3 4 5 6 -70 9 10 -13 -14 -15 8
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 true 1 2 3 4 5 6 7 -15 -80 9 11 -11 -12 -13 -15 -11
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 true 25 -20 -5 11 33 -6 14 9 14 7 8 11
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 true 2 -2 -80 6 -7 -8 9 10 -12 -3 6 -12
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 true 100 -400 -1 2 -400 4 -9 100 -200
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 true 25 -20 7 -61 11 33 -6 14 9 14 7 8 11
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 true -20 8 7 33 -7 -6 13 9 7 7 33 7 -6
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 true 0 0 100 10 0 12 0 0 0 0 0 100
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 true 1 2 3 -5 -6 -15 -10 7 7
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 true 12 13 14 -2 -3 -4 -8 12 12
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 true 2 -3 -4 5 -13 -7 -8 9 10 -12
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 true 1 3 4 5 6 7 -15 14 9 10 -11 -12 -13 14 -15 7 2 14 1
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 true 1 1 3 -800 -15 4 5 6 7 -15 9 11 -11 -12 -13 -14 -15 -11 9 1
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 true 25 9 8 7 -5 33 -6 14 -21 14 7 14
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 true 2 -2 -4 5 6 -199 -7 -8 -6 9 10 -3 -6
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 true 1 2 -13 -200 3 -800 -15 4 5 6 7 -15 -14 8 9 11 -11 -12 -13 -14 -15 -11 -14
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 true -21 -20 7 33 -4 -6 13 9 7 7 -3
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 true 1 2 9 3 3 5 6 -15 9 11 -11 -12 -13 -14 -15 -12
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 false -20 -20 -200 33 4 -20 14 32 7 7 -20 33
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 true 1 2 -7 -3 -8 -4 -6 5 -7 -8 9 -12 -8
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 true 1 -3 -4 5 9 -7 -8 9 10 -11 7 -12 2
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 false 25 8 -5 -10 -6 14 7 -5 25
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 true 12 13 14 12 -2 -3 -4 -8
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 true 25 12 -20 8 -5 33 -6 14 9 7 7
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 true 1 -90 2 -3 5 6 -8 9 10 -11 -12
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 false 25 33 -6 14 7 -5
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 true 25 -20 7 -5 11 33 -7 14 9 14 7 11 11 -5 11
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 true -20 8 -20 7 33 -5 14 -9 7 33
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -600 700 -800 -51 -900 1000 -50 75 -70 -80
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 true 25 -20 8 -5 33 -6 9 7 7 14
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 true 2 -4 6 -7 -8 9 10 -12 -3 -8 -8
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 true 0 -1 0 100 0 0 12 0 0 0 0 -1 0 100 0
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 false 13 14 -2 -4 12
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 true 1 2 3 -800 4 5 6 7 9 9 12 -11 -12 -13 -40 -14 -15 -11
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 true 1 2 -12 3 4 5 6 7 8 -12 10 -12 -11 -12 -13 -14 -15 7
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 true 1 2 3 4 -5 4 -6 3 -15 3 7 -5
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 true 25 7 -5 11 33 -6 14 9 7 11 33 11 -200 11
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 true 1 2 3 4 -11 5 6 7 -15 14 8 9 5 10 3 -11 -12 -13 -14 -15 -20 2
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 true 13 7 25 -5 75 -20 8 7 -5 33 -6 14 -4 9 14 7 -10
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 false -600 -20 8 -20 7 33 -7 14 9 7 9 9
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 true 25 -20 7 -5 11 33 -6 -21 14 9 14 7 11 11 -5 11
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 true 1 2 -13 -200 3 -800 -15 4 5 6 7 -15 -14 8 9 -11 -12 -13 -14 -15 -11 -14
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 true -21 -20 7 33 7 -6 13 7 -3
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 true 0 12 1 2 3 3 4 5 -5 -10 -6 -20 -30 10 20 30
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 true 25 -20 999 8 7 -5 33 -6 14 9 7 7 14
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 true 10 20 30 32 75 -40 -50 -20 -70 100 200 300 -400 -500 -600 -80 3 -800 -900 1000 -50 75 -80
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 true 25 -20 8 7 -5 33 -6 32 14 9 14 25 33 25 7 14
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 true 1 2 3 4 -5 7
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 true 1 2 3 4 -11 6 7 -15 2 14 8 9 10 -11 -12 -14 -15 7 3
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 true 2 8 10 3 4 5 6 9 10 9 -14 -12 -13 -14 -15 8
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 true 25 9 8 7 -5 33 -60 14 -21 14 7 14
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 false 25 -14 -5 33 -6 14 14 -41 7 -5 33
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 true 1 2 3 -800 -15 4 5 -16 7 -15 8 9 11 -11 -12 -13 -14 -15 -16 -11
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 true -20 8 -20 -200 33 33 -6 6 14 8 7 7 10
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 true 2 -2 -4 -80 6 -7 -8 9 10 -12 -3 6 6
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 true 1 2 -3 13 6 -8 9 -12 -11 -12
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 true 11 6 13 14 -2 -3 -4 0 -8 6
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 true 8 10 3 4 5 6 9 10 -12 -13 -14 -15 8 8
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 true 1 -90 2 -3 5 -8 9 10 -11 -12 -8
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 false -20 8 -20 7 33 -6 14 8 7 7 8 -6
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 true 10 20 30 -40 75 -50 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 1000 -50 75 -8 1000
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 true -20 8 -20 -21 7 33 -6 14 8 7 7
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 true 99 0 0 100 0 0 12 12 0 0 0 -1 0 100
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 true 1 2 -3 -4 5 6 -20 -8 9 -12
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 true 1 2 2 -10 5 6 -8 9 10 -11 -12 1
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 true 10 20 30 -40 -50 -60 -70 -80 100 200 1000 300 -400 -500 -600 700 -800 -501 -7 0 -50 75 30 -91 300
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 true 1 33 3 4 -5 -500 -10 7
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 true 1 2 -3 -20 5 6 -8 9 10 -11 -12
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 false 25 8 -5 -10 -6 14 7 25
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 true 25 -20 8 7 -20 -5 33 -6 14 9 7 7 14
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 true -900 1 2 3 4 -11 6 7 -15 2 14 8 9 10 -11 -12 -14 -15 7
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 true 11 12 13 -9 10 -4 -3
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 true 6 7 25 -5 -20 8 -5 33 -6 14 -4 9 15 7 -10
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 true 2 -3 -3 5 -11 6 -7 -800 -8 9 10 -12
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 true -800 1 2 3 -800 -15 4 5 6 7 -15 8 9 11 -11 -12 -13 -14 -15 -11 9
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 true 2 -2 -4 -80 6 -7 -8 -6 9 10 -12 -600 -90 -3 6
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 true 1 2 8 3 4 5 -2 6 8 9 10 -12 -14 -15 -2 4
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 true 1 2 3 3 5 6 7 -15 8 9 11 -11 -12 -80 -14 -15
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 true 1 -500 2 -3 5 4 6 -8 9 10 -61 -12
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 false 25 33 7 33 -7 14 9 14 7 8 -6 -6 -5 -6 -6
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 true 1 2 3 -800 4 -9 5 6 7 -15 9 9 11 -11 -12 -13 -40 -41 -14 -15 -11 -11
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 true -600 1 2 3 4 7 -5 -6 7 -5
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 true 1 2 3 4 5 6 7 8 9 10 -11 -12 -13 -14 -11 -11 9
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 true 1 700 2 -3 -4 5 -8 -8 9 10 -11 -2 2 -8 -11
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 true 1 2 3 1 -2 -5 -15 7 -15
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 false 32 7 8 7 -5 -6 -91 5 9 14 3
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 true -800 1 -30 2 3 -800 -15 4 5 6 7 -15 8 24 9 11 -11 -12 -14 -15 -11 1
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 true -401 -5 -199 100 -200 -400 -1 2 -3 -14 100
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 true 0 0 0 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 true 25 -20 7 -5 11 33 -7 14 9 14 7 11 11 -5 11 -5
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 false 25 8 7 -5 33 -6 14 9 14 7 -6 -6
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 true 24 -20 8 8 7 -5 -91 33 -4 9 14 7 7
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 true 1 2 3 5 4 7 3 14 8 9 10 2 -12 -14 -15 7 -12
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 false -20 8 7 33 -6 14 8 7 7 8 -6
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 true 1 2 1000 4 5 6 7 -15 -80 9 11 -11 -12 -13 -15 -11 2
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 true 10 20 30 -40 -50 -60 -20 -70 -80 100 20 200 300 -400 -500 -599 3 -800 -900 -501 1000 -50 75
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 false -6 25 7 -5 33 -6 14 7 25
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 false
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 false 1 -1
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 false 2 2 2
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 true -1 0 1 2 -2 -1
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 false 1 2
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 false 1 2 3
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 true -1 0 1
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 false 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 false -1 -2 -3 -4 -5
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 true 0 0 0 -20 0 0 -7 0 0
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 true 0 1 2 3 4 5 -10 -20 -30 10 20 30 -10
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 true 25 -20 8 7 -5 33 -6 14 9 14
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 true 25 -20 8 -5 33 -6 14 9 14
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 true 1 2 3 4 5 6 7 8 9 -40 10 -11 -12 -13 2 -15 1
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 true 25 -20 8 0 7 -5 33 -6 14 9 14
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 true 100 200 300 -400 -500 300 14 700 -800 -900 1000 75
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 true 0 0 -20 0 0 -14 0 0
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 true 1 2 3 4 5 6 7 8 9 10 -11 -12 -13 2 -15 1 -12 2
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 1000 -50 75 100
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 true 100 -200 300 -400 -1 2 0 -3 4 -1
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 true 25 -20 8 0 7 -5 33 -6 14 9 14 14
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 true 1 2 -3 -4 6 -7 -8 9 10 -11 -12
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 true 25 -20 8 -5 33 -6 14 9 14 -50 -20
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 true 100 300 -400 -1 2 -3 4
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 false 11 12 13 14 -2 -3 14 -4 11 11
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 true 25 -20 8 7 -5 33 14 9
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 false 25 7 -5 33 -6 14 9 14
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 true 100 200 300 -400 -500 300 14 700 -800 -900 1000 75 -500 300
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 false 7 -20 8 7 -5 33 -6 14 9 14
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 true 100 200 300 -400 -500 -600 700 -800 1000 -50 75 75
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 true -12 -200 300 -400 -1 2 0 -3 4 -1
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 true 1 2 3 4 5 6 7 8 9 -40 10 -11 -12 -90 1 -13 2 -15 1
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 true 0 0 0 -20 0 0 -40 -7 0 0
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 false 10 12 13 14 -2 -3 -4 11
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 true 0 0 -20 0 0 -14 0 -11
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 true 25 -20 8 0 7 -5 33 -6 14 9 14 14 25
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 true 1 2 3 4 5 6 7 8 9 -40 10 -11 -12 -13 2 -14 1 2
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 true 10 200 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 1000 -50 7 100
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 true 100 -200 300 -1 2 -3 300 4
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 true 25 -20 8 -5 33 -6 14 9 14 -50 -20 9
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 true 1 2 -3 -4 5 6 -7 -8 9 10 -11 -12 -8
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 true 10 200 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 1000 -50 100
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 true 1 2 3 4 5 6 7 -13 8 9 -40 10 -11 -12 -13 2 -14 1 2
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 true 0 0 0 0 0 -12 0 0 0 0
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 true 0 0 0 0 0 -7 0 0 0
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 true 1 2 3 4 5 6 7 8 9 10 -11 -12 -13 2 -15 1 -12 2 -12
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 true 0 1 25 3 4 5 -10 -20 -30 10 20 30
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 true 1 2 2 -4 6 -7 -8 9 10 -11 -12
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 true 1 2 3 4 5 6 7 -13 8 9 -40 10 -11 -12 -13 2 -14 1 2 6
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 true 1 2 3 4 5 6 7 8 9 -40 10 -10 -12 -13 -2 2 -15 1
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 false 100 -200 300 -1 2 -3 300 -10
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 true 25 -20 8 7 -5 33 -6 14 4 9 14
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 true 100 300 -400 -500 300 14 700 -800 -900 1000 75 1000
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 true 25 -20 8 0 7 -5 33 -6 14 9 14 8
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 false 10 12 13 14 -2 -3 -4 11 75
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 true 25 -20 8 -5 33 -6 14 9 14 -50 -20 9 9
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 true 10 100 199 300 -400 -500 300 14 700 -800 1000 75
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 false 25 -20 8 0 1 7 33 -6 14
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 true 1 2 -3 -4 5 6 -7 -8 9 100 -11 -12 -8
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 true 25 -20 8 7 -5 33 -6 9 -5
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 true 0 0 0 -20 0 -40 -7 0 0 0
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 false 100 -200 300 -1 -3 300 -10
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 true 100 -40 -400 -1 2 -3 4 4
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 true 25 -20 8 -5 33 -6 14 9 14 -50 -20 -20
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 true 100 -40 -400 -1 2 -3 -13 4
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 true 100 200 300 -400 -500 300 14 700 -800 -900 1000 75 -500
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 true 0 0 0 0 0 -1 -12 0 0 0 0
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 true 1 2 3 4 0 -5 -6 -10 7
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 true 1 2 3 4 5 6 7 -13 8 9 -40 10 -11 -12 -13 2 1 2
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 true 100 300 -400 -1 4
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 false -20 8 -5 33 -6 14 9 14 -50 -20 -20
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 true 10 200 20 30 -40 -41 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 1000 -50 100
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 true 200 300 -399 -500 300 14 700 -800 -900 1000 75 -500
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 true 1 2 3 4 5 6 7 8 9 10 -13 -12 -13 2 -15 1 -12 2 3
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 true 0 -1 0 -20 0 0 -14 0 0
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 true 1 2 3 4 0 -5 -6 -10 -40 7 3
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 true 25 -20 8 -5 33 -6 14 9 14 -50 -20 -20 -20
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 true -12 -200 300 -400 -1 2 0 -3 4 -1 300
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 false 25 -20 8 7 33 -6 9
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 true 100 200 299 -400 -500 300 14 700 -800 -900 1000 75 -500 300
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 true 0 1 2 3 4 5 -41 -20 -30 10 20 30
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 true 0 -1 0 0 -20 0 0 -14 0 0
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 true 25 -20 -12 9 7 -5 33 -6 9 -5 2 9
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 true 100 200 -400 -500 -600 700 -800 -900 1000 -50 75
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 true 100 200 300 -400 74 -500 -600 700 -800 1000 -50 75 75
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 true 25 -20 8 0 -12 7 -5 33 -6 14 9 14 14 25
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 true 0 0 0 0 0 -1 -12 0 0 1 0
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 true 200 300 -399 -500 300 14 700 -800 -900 1000 75 -500 1000
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 true 10 200 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -41 -500 -600 700 -800 -900 1000 -50 7 100
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 true 100 200 300 -400 -500 300 10 700 -800 -900 1000 75 -500 300
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 true 25 -20 8 7 3 33 -6 9 -5
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 true -12 -200 300 -400 -1 0 -3 4 -1 300
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 700 300 -400 -500 -600 700 -800 -900 1000 -50 75 700
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 true 100 -199 300 -199 -400 -1 2 -3 4
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 false 10 12 13 14 -2 -3 12 -4 11
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 true 100 200 300 -400 -500 -601 700 -800 1000 -50 75 75
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 true 25 -20 -12 9 7 -5 33 -6 9 -5 2 9 -20
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 true 1 2 3 4 5 6 7 -13 8 9 -40 10 -11 -12 -13 2 -14 1 6
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 true 200 -399 -500 300 14 700 -800 -900 1000 75 -500
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 true 100 200 299 -400 -500 300 14 700 -800 -900 1000 75 -500 300 700
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 true 11 13 14 -2 -3 -4 -8
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 true 25 -20 8 -5 33 -6 14 9 34 14 -50 -20 9 -50
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 true 0 1 2 3 4 5 -41 -20 -30 10 20 29
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 true -70 -200 300 -400 -1 2 0 -3 4 -1
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 true 25 8 -5 33 -6 14 9 14 -50 -20
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 true 100 200 300 -400 -500 300 14 700 -800 -900 1000 75 -500 300 -500
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 true 0 1 1000 25 4 5 0 -20 -30 20 30 0
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 true 25 -20 8 0 -12 7 -5 33 -6 9 14 14 25
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 true 25 8 -5 33 -6 14 9 14 -50 -20 8
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 true 0 1 1000 25 4 5 0 -20 -30 20 30 -199 0
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 true 25 -20 8 -5 33 -6 14 9 14 -51 -20 9 33 -20
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 true 10 20 30 -40 -50 -60 -80 -90 100 200 700 300 -400 -500 -600 700 -800 -900 1000 -50 75 700
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 true 1 2 3 4 5 6 7 8 9 10 -11 -12 -13 -14 -15 2
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 700 300 -400 -500 -600 700 -800 -900 1000 -50 75 700 -900 -70
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 true 1 2 3 4 5 6 7 8 9 -40 10 -10 -12 -13 -2 2 -15 1 -10
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 false -20 8 -5 33 -6 14 9 14 -50 -20 -20 9
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 true 1 2 3 4 5 6 7 8 9 10 -11 -12 -13 -14 -15 2 -11
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 true 0 0 0 0 -12 0 0 0 0
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 true 1 2 3 4 5 6 -13 8 9 10 -11 -12 -13 2 1 2 4
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 true 100 300 -400 -1 -400 4
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 true 100 300 -400 -400 4 100
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 true 10 20 30 -40 -50 -60 -80 -90 100 200 700 300 -400 -500 -600 -800 -900 1000 -50 75 700
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 true 1 2 -3 -4 6 -7 -8 9 10 -11 -12 -7
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 true 25 -20 8 -5 1 33 -6 14 9 14 -50 -20
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 true 200 300 -399 -500 300 14 700 299 -900 1000 75 -500 1000
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 true 100 200 300 -400 -500 -600 700 -800 1000 -50 75
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 true -12 -200 300 -1 0 -3 4 -1 300
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 true 26 32 -20 8 -5 33 -6 14 9 14 -50 -20 -20
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 true 25 -12 -200 300 -400 -1 2 0 -3 4 -1
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 false 10 12 13 14 -2 -3 12 -4 11 -2
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 true 100 300 -400 2 -3 4
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 true 200 300 -399 -500 300 14 700 301 -800 -900 1000 75 -500 300
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 true 100 300 -400 -3 4
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 true 1 2 3 4 5 6 7 8 9 10 -11 -12 -13 -7 -14 -15 2 -11
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 true 25 -20 8 7 -5 33 -6 14 9 33
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 true 100 200 300 74 -500 -600 700 -800 1000 -50 75 75 -800
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 false -12 -200 300 -400 -1 0 -3 -1 300
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 true 0 0 0 -20 0 -7 0 0
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 true 100 200 300 -400 -500 -600 700 -800 1000 -50 75 75 -800
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 true 1 2 3 4 5 6 7 8 9 -40 10 -10 -12 -13 -2 2 -14 1
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 true 0 0 -20 0 -40 -7 0 0 0
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 true 201 300 -399 -500 300 14 700 -800 -900 1000 75 -500 1000
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 true 200 300 -400 -500 300 14 700 -800 -900 1000 75
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 true 201 300 -399 -500 300 14 700 -800 -900 1000 75 -500 1000 -500
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 false 10 12 13 14 -2 -3 -4 -2
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 true 1 2 3 4 5 7 8 9 10 -11 -12 -13 -14 -15 2
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 true 0 1 1000 25 4 5 0 -20 -30 20 30 -12 -199 0 0
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 true 0 1 2 3 4 5 -41 -20 -2 -30 10 20 29
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 true 1 2 3 4 5 6 7 8 9 10 -11 -12 -13 2 -15 1 -12 -11 2 -12
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 false -2 11 12 13 14 -2 -3 14 -4 11 11
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 true 25 -20 8 7 -5 33 -6 14 -60 9
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 true 100 200 300 -400 -500 -600 700 -800 -900 1000 -50 75 -50
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 true 1 2 3 4 5 6 7 8 9 -40 10 2 -11 -12 -13 2 -14 1 2
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 true 200 300 74 -500 -600 700 -800 1000 -50 75 75 -800
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 true 200 300 -399 -500 14 700 299 -900 1000 75 -500 1000
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 true 10 200 20 30 -40 -50 -60 -70 -600 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 1000 -50 7 100
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 true 0 1 2 3 4 5 -10 -20 -30 10 20 30 -10 -30 10 4
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 false 10 12 13 14 -2 -3 11 12 -4 11 -3
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 true 0 0 0 0 0 -1 -12 0 -1 0 0 0
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 false 10 12 13 14 -2 -3 -4 3 11 75
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 false 10 -14 12 13 14 -2 -3 12 -4 11 13
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 false 100 -200 300 -1 -3 300 -10 -1
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 true 0 1 2 3 4 5 -10 -20 -30 10 20 30 -10 -30 10 4 20
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 true 100 200 300 -400 -600 -400 700 -800 -900 1000 -50 75
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 true 1 2 3 199 4 5 6 7 -13 8 9 -40 10 -11 -12 -13 2 -14 2
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 true 0 1 2 3 4 5 -10 -20 -30 20 30 -10 -30 10 4
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 true 25 -20 8 -5 33 -6 14 2 34 14 -50 -20 9 -50
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 true 0 1 2 3 4 5 -41 -20 -2 -30 10 20 29 29
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 false -2 11 12 13 14 -2 -3 14 -4 11
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 true 25 -20 8 8 -5 33 -6 14 9 14
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 false 10 12 13 14 -2 -4 11 75
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 true 0 1 2 2 4 5 -10 -20 -30 10 20 30
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 true 200 -399 -500 300 -50 700 -800 199 -900 1000 75 -500
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 true 25 -20 0 -12 7 -5 33 -6 9 14 14 25 25
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 true 0 0 0 -20 0 0 -40 -7 0 0 0 0
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 true -12 -200 301 -400 -1 0 -3 4 -1 300
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 true 25 -20 8 -5 33 -6 14 9 14 -20 9 33 -20 25
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 true 0 1 2 3 4 5 -10 -20 -30 2 10 20 30 -10 -30 10 4 20
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 true 100 -200 300 -1 2 -3 300 4 100
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 true 25 -20 8 -6 0 -4 7 -5 200 -6 14 9 14
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 true 10 12 13 14 -2 -3 12 -4 11 -8 13
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 true 100 300 -400 14 -3 4
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 true 1 2 3 4 0 -5 -6 -10 -40 8 3 -40
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 true 25 -20 8 -5 1 33 7 14 9 14 -50 -20
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 true -12 -200 300 -400 -1 0 -200 -3 4 -1 300
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 true 25 -20 8 13 -5 33 -6 14 9 14 -50 -20 9
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 true 100 200 74 -500 -600 700 -800 6 1000 -50 99 75 75 -800 200
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 true 0 -1 0 -20 0 0 -15 0 0
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 true 25 -20 9 74 -5 33 -6 14 4 9 14
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 false 25 8 0 -12 7 -5 33 -6 14 14 25
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 true 10 100 199 20 -400 -500 300 14 700 9 -800 1000 75
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 true 1 2 3 4 -5 -6 34 -10 7
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 true 1 2 3 4 5 6 7 8 9 -40 10 -11 -12 -13 2 -39 -15 1
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 true 100 200 300 -400 -500 -600 700 -800 1000 -50 75 -800
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 true 0 0 0 -20 0 0 -40 -7 1 0 0
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 false 10 11 13 14 -2 -3 12 -4 11 -2 12
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 700 300 76 -400 -500 -600 700 -800 -900 1000 -50 75 700 -40
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 false -600 -20 -30 8 7 34 -6 9 8
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 true 0 13 2 3 4 5 -10 -20 -30 20 30 -10 -30 10 4
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 true 10 20 30 -40 -50 -60 -70 -80 -90 -500 100 200 300 -400 -500 -600 700 -800 -900 1000 -50 75 -500
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 true 1 2 3 4 5 6 7 -13 8 9 -40 10 -11 -12 -13 2 1 2 6
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 true 1 2 3 4 -5 -6 34 -10 7 -6
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 false 25 8 7 -5 33 14 9
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 true 100 200 300 74 -500 -600 700 -800 1000 75 75 -800
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 true 10 20 30 -40 -50 -60 -69 -80 -90 100 200 700 300 76 -400 -500 -600 700 -800 -900 1000 -50 75 700 -40
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 true 0 1 2 3 4 -10 -20 -31 9 20 2 30
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 true 0 -1 0 0 -20 0 -14 0 -14 0 0
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 true 25 -20 8 8 -5 33 -6 14 9 14 -5
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 true 100 300 -400 -1 2 -3 -400 4
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 true 100 200 300 -400 -500 -600 700 -800 1000 -50 75 75 -800 -50
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 true 200 300 -400 -500 300 14 -800 -900 1000 75
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 true -70 -200 300 -400 -1 2 0 -3 4
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 false -600 -20 -30 8 7 34 -6 9 8 8
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 true 25 5 -20 8 7 -5 33 -6 14 -60 9
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 true 0 1 2 3 4 -10 -20 -31 9 20 2
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 true 100 200 300 -400 -500 -600 700 4 1000 -50 25 -800 100
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 700 300 -400 -600 700 -800 -900 999 -50 75 700 -900 -70
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 true 10 200 20 30 -40 -41 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 10 -900 1000 -50 100
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 true 25 5 -20 8 7 -5 33 -6 -10 -60 9
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 true 25 -20 8 -5 33 -6 14 9 14 -20 9 33 25 14
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 true 200 299 -399 -500 300 -10 301 -800 -900 1000 75 -500 300
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 true 1 2 3 4 -5 -6 34 -10 -6 -6
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 true 1 -30 3 4 5 6 -13 8 9 10 -11 -12 -13 2 1 2 4
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 false 100 -200 300 -1 -3 -10 -11 -1
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 true 200 300 -399 -500 300 14 700 301 -800 -900 1000 75 -500 300 -800
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 true 26 -6 32 -20 8 -5 33 -6 14 9 14 -50 -20 -20
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 true -2 11 -11 13 14 -2 -3 14 -4 11 11 14
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 true 1 2 -3 -4 5 -7 -8 9 10 -11 -12 -8
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 true 100 -40 -400 -1 2 2 -3 4 4
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 true 0 1 2 3 4 5 -10 -20 -30 10 20 30 -10 -30 10 7 75
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 true 25 -20 8 -5 100 33 -6 14 9 13 -50 9 -20 14
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 false 25 -20 8 7 33 -2 -7
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 true 0 0 0 -20 0 -7 0 0 0
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 true 0 1 2 3 1 4 5 -41 -20 -2 -30 20 29 29
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 1000 -50 75 -60
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 true 0 1 25 3 4 5 -1 -10 -20 20 -30 10 20 30
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 true 1 2 3 4 5 6 7 8 9 -40 10 -11 -12 -90 1 -13 1 -15 1 -40
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 false -20 -5 33 -6 14 9 14 -20 -20 9
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 true 0 -1 0 0 -20 0 0 1 -14 0 0
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 true 1 2 3 4 -800 5 6 7 -13 8 9 -40 10 -11 -12 -13 2 1 2 6
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 true -12 -200 300 -1 -1 -3 4 -1
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 true 100 200 300 -400 -500 -600 700 -800 -900 999 -50 75 75
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 true 1 2 3 5 -5 -6 34 -10 7
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 true 0 1 25 3 4 5 -9 -20 -30 10 20 30 4
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 true 0 0 0 -20 0 0 0 0
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 false 25 8 0 -12 7 -5 -6 14 14 25 7
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 true 100 300 5 -400 0 -1 4
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 true 10 200 20 30 -40 -399 -50 -60 -70 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 1000 -50 100
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 true 25 -20 8 -5 9 33 -6 14 9 34 14 -50 -20 9 -50
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 true 200 300 -399 -500 300 14 700 301 -800 -900 1000 -500 300 -800 -900
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 true 1 2 3 4 5 6 7 8 9 10 3 -12 -13 2 -15 1 -12 2 3
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 true -12 -200 300 -1 -3 4 -1 300 -12
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 true 25 -20 8 7 -5 33 14 9 8
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 true 100 -200 300 -400 -1 2 0 4 -1
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 true 25 -20 8 0 7 -5 33 -6 14 9 14 8 -5
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 true 100 -200 300 -3 -1 201 2 -3 300 4 100
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 false 100 -200 300 2 -3 300 -10
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 false 10 12 13 -2 -3 12 -4 11 12
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 true 10 100 199 20 -400 -500 300 14 700 9 -800 1000 75 20
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 true 200 300 -399 -500 300 14 700 -800 -900 1000 75 -500 -501 -800 14
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 true 25 5 -20 7 -5 33 -6 14 -60 9
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 true 0 0 0 -6 0 0 0 -12 0 0 0 0
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 true 10 20 30 -40 -50 -60 -70 -80 -90 200 300 -400 -500 -600 700 -800 -900 1000 -50 75 200
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 false -600 -20 -30 8 7 34 -6 9 8 34
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 true 0 -1 0 0 -20 100 0 0 -14 0 0
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 true 100 200 300 -400 -500 -601 700 -800 1000 -50 75 -49 75
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 true -70 -200 300 -400 -1 -69 0 -3 4 300 -1
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 true 1 -800 2 3 4 5 6 7 8 9 -40 10 -11 -12 -13 2 -14 1 2
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 false -399 7 -5 33 -6 14 9 14
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 true 1 2 3 4 5 6 7 8 9 -40 10 -11 -12 -90 1 -13 1 1 -40
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 true 0 0 0 0 0 -1 -12 -1 0 0 0
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 true 1 2 2 -4 6 -7 -9 9 10 -11 -12
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 true 25 -20 7 -5 33 -6 14 2 34 14 -50 -20 9 -50
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 false -20 -5 33 -6 14 9 14 -20 -20 9 -20
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 false -20 8 7 -5 33 14 9
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 true 10 200 20 30 -40 -50 -60 -70 -80 -90 100 200 -400 -41 -500 -600 700 -800 -900 1000 -50 7 100
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 true 25 -20 7 -5 33 -6 -10 -60 9 -60
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 true 1 -10 2 3 4 5 6 7 8 9 10 -11 -12 -13 -14 -16 2
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 false -20 8 7 -5 33 14 9 33
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 true 0 76 25 3 4 5 -1 -10 -20 20 -30 10 20 30
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 false -399 -5 33 -6 14 9 14
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 700 300 -400 -600 700 -800 -900 999 -50 75 700 -900 -70 700
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 false 10 -14 12 13 -69 14 -2 -3 12 -4 11 13
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 true 0 0 0 -19 0 -7 0 0 0
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 false 7 -20 8 7 200 -5 -6 14 9 14
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 true 0 1 2 3 4 5 -10 -20 -30 10 20 30 -10 -30 10 4 1
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 true 25 -20 8 -5 33 14 9 26 14 -20 9 33 -20 25
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 true 10 200 20 30 -40 -50 -60 -70 -600 -80 -90 100 200 300 -400 -500 -600 700 -800 -900 1000 -50 7 100 -50
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 700 300 -400 -500 -600 700 -800 -900 1001 -50 75 700 -900 13 -70
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 true 1 2 3 4 5 6 7 8 9 -40 9 10 -10 -12 -13 -2 2 -15 1 -10
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 true 0 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 true 25 5 -20 8 7 -5 33 -6 -60 9
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 false 10 12 13 -2 -3 12 -4 11 11 -2
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 false -2 11 15 12 13 14 -2 -3 14 -4 11
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 true 100 200 300 74 -500 -600 700 -800 1000 -50 75 75 -800 300
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 true 25 -20 26 13 -5 33 -6 14 9 14 -50 -20 9
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 true 1 -10 2 3 4 5 6 7 8 9 10 -11 -12 -13 -14 -16 -13
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 true 1 2 -3 -4 5 6 -7 -8 9 100 -11 -8
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 true 1 2 3 4 -5 -6 34 -15 -10 7 -6
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 true 1 2 3 4 5 7 8 9 -40 10 -11 -12 -90 1 -13 2 -15 1
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 true 200 300 -399 -500 14 700 299 -900 1000 75 -500 1000 -500
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 true 100 200 300 -400 -500 -600 700 -800 -900 1000 -50 75 100
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 true -70 -200 300 -400 -2 -1 2 0 -3 4 -1
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 false 24 -20 8 7 -5 33 -6 14 9
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 true 100 300 -400 -400 4 100 100
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 true 25 -20 8 7 3 33 -6 9 -5 -20 3
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 true 25 -20 8 -5 33 -6 14 2 34 14 -50 -20 -19 9 -50
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 true 1 2 3 4 5 6 8 8 9 -40 10 -11 -12 -90 1 -13 1 1 -40
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 false 25 -20 7 33 -2 -7
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 true 1 2 -13 3 4 5 6 7 8 9 -40 10 -11 -12 -13 2 -6 3 1 2
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 true 100 300 -400 -400 4 100 300
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 true 1 -4 2 3 5 -5 -6 34 7 -10 7 -10
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 true 100 200 -400 -500 -600 700 -800 -900 1000 -50 75 -50
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 true 100 200 299 -400 -500 300 14 700 -800 -900 1000 75 -500 -30 300 700
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 false 300 -400 -500 300 14 700 -800 -900 1000 75 1000
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 true 100 200 300 201 -400 -500 -600 700 -800 1000 -50 75 75 200
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 true 0 -1 0 0 -20 0 0 1 -14 0 0 -14
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 true 25 5 -20 7 -5 75 33 -6 14 -60 9
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 true 25 -20 8 7 -5 -50 14 9
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 true 100 200 300 -400 -500 -601 700 -800 1000 -50 75 75 -800
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 true 100 300 -400 -500 -600 700 4 1000 -50 25 -800 100
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 true 1 2 3 4 5 6 7 8 9 -40 10 -11 -12 2 -14 1 2 9
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 false -12 -200 301 -400 -1 0 4 -1 300
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 false 0
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 true 1 2 3 4 5 6 7 -13 8 9 -40 10 -11 -12 -13 2 1 2 6 8
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 true 0 1 2 3 4 5 -41 -20 -2 -30 10 20 29 29 3
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 true 0 1 2 3 4 5 -10 -20 -30 2 -2 20 30 -10 -30 10 4 20
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 false 10 12 13 199 -2 12 -3 12 -4 11 12
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 true 1 2 3 5 6 7 8 9 -40 9 10 -10 -12 -13 -2 2 -15 1 -10
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 true 0 1 2 3 4 5 -10 -30 10 20 30 -10
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 true -12 25 -20 -12 9 7 -5 33 -6 9 -5 2 10 -20
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 true 1 2 2 -4 6 -7 -8 9 -14 -11 -12 -7
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 true 10 20 30 -40 -50 -60 -70 -80 -90 100 200 700 300 -400 -500 -600 700 -800 -900 1001 -50 75 700 -900 13 -70 -900
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 true 0 0 0 0 -1 -12 0 -1 0 0 0
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 false 10 11 13 10 14 -2 -3 12 -4 11 -2 12
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 true 0 -1 1 0 0 -20 0 0 1 -14 0 0
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 true 0 1 2 3 4 5 -10 -30 10 20 31 30 -10
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 true 10 -601 20 30 -40 -50 -60 -70 -80 -90 100 200 700 300 -400 -600 700 -900 999 -50 75 700 -900 -70 700 -70
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 true 2 3 4 5 6 7 -13 8 9 -40 10 -11 -12 -13 2 1 2 6
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 true 25 -20 8 7 -5 33 -6 -1 4 9 14 33
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 true 1 2 3 5 -3 6 7 8 9 -40 9 10 -10 -12 -12 -2 2 -15 1 -10
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 true 100 200 300 -400 -500 -600 700 -800 -900 1000 75 100
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 true 1 2 3 4 5 6 7 8 9 10 -11 -12 -90 1 -13 1 1 -40
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 true 1 2 3 4 5 6 7 -13 8 9 -40 10 -11 -12 -13 1 2
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 true -12 -200 300 -400 -1 0 -3 4 -1
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 true 25 -20 8 7 -5 33 14 10 9
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 true 0 0 -20 0 0 -40 -7 1 0 0
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 true 100 199 20 -400 -500 300 14 700 9 -800 1000 75 20
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 true 25 12 -20 8 7 -5 33 -6 14 9
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 true 1001 1 2 3 4 5 -41 -20 -30 10 20 29
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 true 1 3 4 5 6 7 8 9 10 -11 -12 -13 -14 -15 2
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 false -200 300 -1 2 -3 300 -10
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 true 0 1 1001 1000 25 4 5 0 -20 -30 20 30 -12 -199 0 0
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 true 100 300 -400 -400 4 100 100 -400 -400
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 true 10 20 30 -40 -50 -60 -80 -90 200 700 300 -400 -500 -600 700 -800 -900 1000 -50 75 -50
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 true 0 -1 0 -20 0 0 1 -14 0 0
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 false 25 8 0 1 7 33 -6 14
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 true -12 25 -20 -12 7 -5 33 -6 9 -5 2 10 -20
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 true 10 -601 20 30 -40 -50 -60 -70 -80 -90 100 200 700 300 -400 -600 700 -900 999 -50 75 700 -900 -70 700 -70 300
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 true 1 2 3 4 5 7 8 9 -40 10 -10 -12 -600 -2 2 -15 1 -10 -600
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 true 1 2 3 4 5 6 7 8 9 -40 10 -10 -12 -13 -2 2 -15 1 -10 -13
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 true 200 -400 -500 300 14 700 -800 -900 1000 75 -500
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 true -80 -199 300 -199 -400 -1 2 7 -3 4
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 true 0 0 0 -20 0 0 -15 0 0
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 true 25 12 -20 8 7 -5 33 0 -6 14 9
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 true 1 2 3 4 5 6 7 8 9 10 -11 -12 -13 2 -15 4 1 -12 2 -12
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 true -60 100 -40 -400 5 3 -1 2 -3 -13 4
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 true 25 -20 8 7 -5 33 -6 14 -60 9 7
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 true 0 0 -20 0 0 -14 0 -11 -11
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 true -2 11 -11 13 14 -2 -3 14 -4 11 11 14 11
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 true 2 3 4 5 6 6 -13 8 9 -40 10 -11 -12 -13 2 1 2 6
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 false 7 14 -20 8 7 199 -5 -6 31 14 9 14
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 true 25 -12 -200 300 -400 -1 2 0 11 4 -1
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 true 1 2 -13 3 4 5 6 7 8 9 -40 10 -11 -12 -13 2 -6 4 1 2 1
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 true 1 -10 2 3 5 4 5 6 7 8 9 10 -11 -12 -13 -14 -16 -13 9
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 true 100 -40 -400 -1 2 2 -3 4 4 2
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 true 1 2 3 4 -13 5 6 7 -13 8 9 -40 10 -11 -12 -13 2 -14 1 2
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 true 1 2 3 4 -5 -6 34 -10 7 -6 7
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 true 200 300 74 -500 -600 700 -800 1000 -50 75 -801 75 -800
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 true 25 -20 8 -5 1 33 -6 14 9 -8 14 -50 -20
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 true 1 2 3 4 5 6 7 -13 8 9 -40 10 -11 -12 -13 2 1 6
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 true 25 -20 8 14 -5 33 -6 14 9 14 -50 -20 -20
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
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
echo OK
