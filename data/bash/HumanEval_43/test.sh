source ./solution.sh

# check CASE EXPECTED [INTEGER...]
# EXPECTED is true (exit status 0) or false (exit status 1).
check() {
  local c=$1; shift
  local expected=$1; shift
  local status got
  ( pairs_sum_to_zero "$@" ) >/dev/null
  status=$?
  case $status in
    0) got=true ;;
    1) got=false ;;
    *) got="exit status $status" ;;
  esac
  if [[ $got != "$expected" ]]; then
    echo "case $c: pairs_sum_to_zero $*: got $got, expected $expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 false 1 3 5 0
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 false 1 3 -2 1
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 false 1 2 3 7
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 true 2 4 -5 3 5 7
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 false 1
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 true -3 9 -1 3 2 30
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 true -3 9 -1 3 2 31
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 false -3 9 -1 4 2 30
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 false -3 9 -1 4 2 31
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 true 0 0
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 true 0 1 -1
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 true 1 -1
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 true 1 -1 0
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 true 2 4 -2 -4
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 true 2 4 -2 -4 0
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 true 2 4 -2 -4 6 -6
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 true -2 2 -4 4
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 false
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 false 2 3 4 5 -9
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 true 2 -4 4 -2
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 true 2 4 -2 -4 -2
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 true 2 -4 5 4 -2 -4 6 -6 2
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 false 0
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 true 2 4 -4 6 -6
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 true 2 4 -2 -4 1 -2
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 true 2 4 5 -4 5
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 true 2 4 -4 6 -9
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 true 2 -4 4
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 true 2 5 4 -2 -4 6 -6 2
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 true 2 4 -2 -4 1 -2 -2
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 true -2 2 -4
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 false -1 75 -2 -6 -1 26 -54
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 true 0 0 0
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 true -2 2 -4 75 4 4
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 true 2 3 -2 -4 0
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 false 0 1
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 true 2 3 0 0
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 true 5 2 -4 4
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 true 2 4 5 -4 5 4
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 false -2 -1 6 75 4 4
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 true -2 -4 2 -4
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 false 2 3 4 5 -9 3
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 true 1 1 1 1 0 0
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 false -2 -4
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 false -2 75 -2
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 true 2 2 4 5 -4 5
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 true -54 5 4 -2 -4 6 -6 2
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 true -54 5 5 4 -2 -4 6 -6 2 2
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 false -4 5
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 true 2 5 4 -4 6 -6 2 2
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 true 2 4 -2 -4 1 -2 1
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 false 2 3 0
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 false 2 3 4 5 -9 3 -9
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 true 1 1 1 1 0 0 1
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 true 2 -4 5 4 -2 6 75 2
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 false 2 3 -4
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 false -4 5 -4
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 false 5
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 false 2 4 5 -9 3
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 true -6 -54 5 4 -2 -4 6 -6 2
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 true -2 2 1 -4 4
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 true 2 4 -4 0
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 true 2 3 -2 0
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 false 2 4 5 -9 3 4
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 false -2 -1 6 75 4 4 75
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 false 2 -4
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 true 2 4 -2 -4 -3
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 false -4 5 -3 -4 -4
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 true 0 0 -1
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 false -1
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 false -2
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 true 2 6 4 -2 -4 6 -6 2
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 true 2 4 -4 -5 0 2
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 true 0 0 -1 0
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 false -4 5 -4 -4
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 true 0 1 0 1 1 1 0 0 1
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 false -2 75 75
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 true 2 6 4 -2 -4 6 -6 2 -4
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 true 5 5 2 -4 4
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 true 2 -2 -6 0 2
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 false -2 75 75 -2
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 true -2 2 1 1 -4 4
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 true 2 2 4 -4 5
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 true 2 6 4 -2 -4 6 -6 2 -4 6
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 false 2 4 5 -9
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 true 5 2 4 -4 5 4
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 true 1 1 1 0 0 0 1
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 true 1 -54 -1
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 false 2
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 false -1 75 -2 -6 -1 26 -54 75
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 false 2 3 4 -9 3
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 false 2 3 -8 4 2 -9 3
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 false -2 -2 26
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 false -1 5
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 false 5 5
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 true 26 -2 2 -4
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 true -2 2 1 -4 -4 4
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 true 2 4 6 -4 5 4 4
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 false -4 5 -2 -3 -4 -4
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 false -2 0 -4
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 true 2 6 4 -2 6 -6 2 -4 6
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 true 4 -2 -4
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 false -4 5 -3 -4 -4 5
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 false -4
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 true 2 6 4 3 -4 6 -6 2 -4 -4
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 true 0 1 -1 2 -2 3 -3 4 -4 5 -5
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 true 1 2 3 -1 -2 -3 -4 -5 6 7 8 9 -6
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 true 1 2 3 4 5 6 7 8 9 10 -10 -9 -8 -7 -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 true 1000 -1000 2000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 9000 -9000 10000 -10000
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 true 1 1 1 1 1 1 1 -1 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 true 10 -10 5 -5 3 -3 1 -1
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 true 0 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 true -100 50 70 -80 90 -50 100 30 -90 -70 80 -30 -10 10
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 false 1 2 3 4 5 6 -7 -8 -9 -10 -11 -12
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 false 10 -5 7 3 -4 -1 0 -6 -9 2 14
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 false 1 2 3 -70 5 6 -7 -8 -9 -10 -11 -12 5
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 true 10 5 -5 3 -3 2 -1
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 true 10 -2 -10 5 -5 3 -3 1 -1
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 false 1 2 3 -70 5 6 -7 -8 6000 -10 -11 -12 5
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 true 10 5 3 5000 -3 2 -1 2
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 true 3 10 5 -5 3 -3 2 -1 3
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 false 1 2 3 -70 5 6 -5000 -7 -8 6000 -10 -11 -12 5 -8
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 true 0 0 0 0 0 0 -1 0 0
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 false 1 2 3 -70 5 6 -7 -8 6000 -10 -11 5000 5
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 true 10 -2 5 5 -5 3 -3 1 -4
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 true 0 1 0 0 0 0 0 0 -1 0 0
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 true 1 1 50 1 1 1 1 -1 -1 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 false 10 -5 7 3 -4 -1 0 -9 2 14
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 true 0 1 0 0 0 100 0 0 0 -1 0 0 -1
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 true 10 -2 5 5 -5 3 -3 1 -4 -2
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 true 3 10 5 -5 3 -3 2 -6 -1 3 5
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 true 3 10 5 -5 -3 -6 -1 3 5
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 true 3 10 5 -5 3 -3 2 -6 -1 3 5 3
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 true 1 1 50 1 1 2 1 1 -1 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 true 1 2 3 -70 5 10 -7 -8 6000 -10 -11 -12 5
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 false 1 2 3 2 -70 5 6 -5000 -7 -8 6000 -10 -11 -12 5 -8
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 true 1000 -1000 2000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -6000 -4000 -7000 8000 -8000 9000 -9000 10000 -10000
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 true 0 0 0 0 0 0 0 1 0 0
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 true 1 2 3 4 5 6 7 8 9 10 -10 -9 -8 -7 -6 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 true 3 10 5 -5 3 -3 -12 -6 -1 3 5 3
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 true 1 -2 1 1 1 10000 1 1 1 -1 80 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 true 0 0 0 0 0 0 1 0 0 9000 0
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 true 3 10 5 -5 3 -3 2 7000 -1 3 6
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 true 1 1 1 1 1 1 1 -1 -1 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 true 1 2 3 -70 5 10 -7 -8 6000 -10 -11 -12
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 true 0 5 1 -1 -2 3 -3 4 -4 5 -5 -2
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 true 10 5 -5 2 -3 2 -1
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 true 10 3 5000 -3 2 -1 2
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 true 0 1 7000 0 0 0 100 0 0 0 -1 0 0 -1
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 true 1 2 3 -70 5 -9 -13 10 -7 -8 6000 -10 -12 5
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 true 3 -6000 5 -5 3 -3 2 -1 3
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 true 1 2 3 -70 5 -9 -13 10 -7 -8 6000 -10 -12 5 -9
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 true 10 5 -5 3 -3 -12 -6 -1 3 5 3
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 true 1000 -1000 2000 -2000 3000 -3000 -4000 5000 -5000 6000 -6000 -4000 -7000 8000 -8000 9000 -9000 10000 -10000
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 true 10 -2 -10 5 -5 3 -3 1 30 -1 -1
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 false 10 -5 7 3 -4 -1 -9 2 14
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 true 0 0 0 0 0 1 0 0 9000 0 0
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 true 1 -2 1 1 1 10000 2 1 1 -1 80 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 true 3 -6000 5 3 -3 2 2 -1 3
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 true 1 -2 1 1 1 10000 2 1 1 -1 80 -1 -2 -1 -1 -2
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 true 10 -2 5 5 -5 3 -3 1 -4 -2 10
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 true 1 -2 1 1 1 10000 1 1 1 -1 80 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 false 1 2 3 -70 5 6 -7 -8 6000 -10 -12 5000 5 5
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 true 10 5 3 5000 -3 -30 2 -1 2 -3
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 true 1 -2 1 1 1 10000 2 1 1 -1 80 -1 -2 -2 -1 -1 -2
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 true 9 5 -5 3 -3 -12 -6 -1 3 5 3
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 true 11 90 3 5000 -3 2 -1 2
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 true 1 1 6 1 1 1 1 1 -1 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 true 1 1 1 1 1 5 1 1 -1 -1 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 false 1 2 3 -70 6 -5000 -7 -8 6000 -10 -11 -12 -8
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 true 10 4 5 -5 3 -3 -12 -6 -1 3 5 3
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 true 0 1 0 0 0 0 0 1 0 0
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 true 1 -2 1 1 1 10000 1 1 1 -1 80 -1 -1 -2 -1 -1
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 true 1 2 3 -70 5 -9 10 -7 -8 6000 -10 -12 5 -9 -70
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 true 1 1 50 1 1 80 1 1 -1 -1 -1 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 true 0 1 7000 -1 0 0 100 0 0 0 -90 -1 0 0 -1
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 false 1 -10 3 -70 6 -5000 -7 -8 6000 -10 -11 -12 -8
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 true 1 2 3 5 10 -7 -8 6000 -10 -11 -12
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 true 10 4 5 -5 3 -3 -12 -7 -1 3 5 3
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 true 0 1 0 0 0 100 0 0 0 -1 0 -1 -1
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 true 1 1 1 1 1 1 -1 -1 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 true 0 1 -1 -2 3 -3 4 -4 5 -5
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 true 1 2 3 -69 5 10 -7 -8 6000 -10 -11 -12
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 true 1 -2 1 1 1 10000 1 1 1 -1 80 -1 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 true 0 1 0 0 0 0 1 0 0
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 true 9 5 -5 3 -3 -12 -6 -1 3 5 3 -5
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 true 1 -2 1 1 1 10000 -5 2 1 1 -1 80 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 true 1 -2 1 1 1 10000 2 1 1 8 -1 80 -1 -2 -2 -1 -1 -2
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 true 1 3 -70 5 -9 10 -7 -8 6000 -10 -12 5 -9 -10
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 true 3 10 -5 3 4 -3 2 -1 3 3
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 true 9 5 -5 3 -3 -6 3 5 3 -5
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 true 1 -2 1 1 10000 -5 2 1 1 -1 80 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 true 0 1 7000 0 0 0 100 0 0 0 -1 0 0 -1 0
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 true 1 3 -70 6 -9 10 -7 -8 6000 -10 -12 5 1000 -9 -10 1000
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 true 10 -2 5 5 -5 3 -3 -3 1 -4 -2
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 true 10 -2 5 5 -5 3 -3 -3 1 -4 -2 10
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 true 1 -2 1 1 1 10000 -5 2 1 -1 80 -1 9000 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 true 10 10 -2 -10 5 -5 3 -3 1 -1
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 false 2 2 3 -70 6 -8 -9 -10 -11 -12 5
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 true 9 5 3 -3 -12 -6 3 5 3
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 true 0 1 0 0 100 0 0 0 -1 0 -1 -1 0 1
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 true 1 2 3 4 5 6 7 8 9 10 -9 -8 -7 -6 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 true 1 2 3 -70 5 -9 9 -7 -6000 6000 -10 -12 5 -9 -70
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 true 10 -2 5 4 -5 3 -3 4000 1 -2 10
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 true 3 10 -5 3 4 -3 2 10 3 -1 3 -1000 3
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 true 1 -2 1 1 1 10000 -5 2 1 1 -1 80 -1 -1 -1 -1 -1 80 1
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 true 1 3 -70 6 -9 10 -7 -8 6000 -10 -12 5 1000 -9 -10 1000 -9 5
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 true 9 5 3 -9 -3 -12 -1 3 5 3 -5
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 true 10 -2 5 -5 3 -3 -3 1 -4 -2
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 true 10 -2 5 4 -5 3 -3 4000 1 -2 10 5
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 true 4 1 -2 1 1 1 10000 -5 2 1 1 -1 80 -1 -1 -1 -1 -1 80 1
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 false 1 2 3 -70 5 -9 -100 -7 -8 6000 -10 2000 5 -9 -70
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 true 1 -2 1 1 1 10000 2 1 1 8 -1 10000 80 -1 -2 -2 -1 -1 -2
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 true 3 10 4 5 -5 3 -3 2 -6 -1 2 5
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 true 3 5 -5 3 -3 2 7000 -1 3 6
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 false 1 -10 3 -70 6 -5000 -7 -8 6000 -10 -11 -12 -8 3
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 true 10 -2 5 -5 3 -3 -3 1 -4 -2 -2 -2 -5
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 true 3 10 5 -5 -3 -1 3 5
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 true 0 1 7000 0 0 0 100 0 0 0 -1 0 -1 0
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 true 9 5 3 -9 -3 -12 -1 -10 5 3 -5
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 true 9 5 3 -3 -12 -6 5 3
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 true 3 -6000 5 3 -3 2 -1 2
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 false 1 2 3 -70 5 -12 -9 -100 -7 -8 6000 -10 2000 5 -9 -70
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 false -8 1 2 3 -70 5 -7 -8 6000 -10 -11 5000 5
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 true 1 -2 1 1 1 10000 2 1 1 8 -1 80 -1 -2 -1 -1 -2
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 true 11 90 3 5000 -3 1 2 -1 2
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 true 4 1 -2 1 -3 1 10000 -5 2 1 1 -1 80 -1 -1 -1 -1 -1 80 1
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 true 0 1 7000 0 0 0 100 0 0 0 -1 0 -1 0 1
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 true 1 1 6 1 1 1 1 1 -1 -1 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 true 9000 1 2 3 -70 5 10 -7 -8 6000 -10 -11 -12 5
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 true 3 10 5 -70 -5 3 -3 -12 -6 -1 3 5 3 3
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 true 3 10 5 -5 3 -3 2 -6 -1 3 5 3 -1
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 true 81 1 -2 1 1 1 10000 -5 2 1 1 -1 80 -1 -1 -1 -1 -1 80 1
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 true 9 5 3 -9 -3 -12 -1 3 5 3 -9
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 true 4 1 -1 1 1 1 10000 -5 2 1 1 -1 80 -1 -1 -1 -1 -1 80 1
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 true 10 -2 5 4 -5 3 11 -3 4000 30 10
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 true 1 1 50 1 1 2 1 1 -1 -1 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 true 1000 -1000 2000 -2000 -3000 -4000 5000 -5000 6000 -6000 -4000 -7000 8000 -8000 9000 -9000 10000 -10000
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 true 1 2 3 4 5 6 -7 -8 -10 -10 -3 -11 -12
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 true 7 1 1 6 1 1 1 1 1 -1 -1 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 false 1 2 3 3 5 -7 -8 -9 -10 -11 -12
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 true 1 2 3 4 5 6 7 8 9 10 -9 -8 -7 -7 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 false 1 2 3 2 -70 5 6 -5000 -7 -8 6000 -10 -11 -12 5 -8 -12
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 true 1 -2 -50 1 80 10000 1 1 1 -1 80 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 true 1 -2 1 1 1 10000 -10000 2 1 1 8 -1 80 -1 -2 -2 -1 -1 -2
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 true 1 1 50 1 2 2 1 1 -1 -1 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 true 1 1 50 1 1 2 1 1 -1 -1 -1 0 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 true 0 1 7000 -1 0 0 100 0 0 0 -90 -1 0 -1
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 true 0 1 7000 0 -1 0 100 0 0 0 -1 0 0 -1 0
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 true 99 0 1 0 0 100 0 0 0 -1 0 -1 -1 0 1 -1 1
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 true 10 5 -5 -3 -12 -1 3 5
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 true 1 3 99 -70 5 -9 10 -7 -8 6000 -10 -12 5 -9 -10
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 false -8 1 2 3 -70 5 -7 -8 6000 -10 -11 5
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 true 3 10 5 -5 3 -3 -6 -1 3 5 3
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 true 9 5 3 -9 -12 -12 -1 3 5 3 -9
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 true 1 3 99 -70 5 -9 10 -7 -8 6000 -10 -12 5 -9 -10 99
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 true 50 70 -80 90 -50 100 30 -90 -70 80 -30 -10 10
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 true 9 5 -5 3 -3 -12 -6 -1 3 5 3 3
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 false 1 -10 3 -70 6 -5000 -7 -8 6000 -11 -12 -8 3
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 true 10 -2 5 3 -3 1 -2 10
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 true 10 5 -5 -12 -3 2 -1 5
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 true 1001 -1000 2000 -2000 3000 -3000 -4000 5000 -5000 6000 -6000 -4000 -7000 8000 -8000 9000 -9000 10000 -10000
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 true 1000 -1000 2000 -2000 -3000 -4000 5000 -5000 6000 -6000 -4000 -4 8000 -8000 9000 -9000 10000 -10000 -1000
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 true 11 3 5000 -3 2 -1 2
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 true 1 2 3 -70 5 -9 9 -6000 6000 -10 -12 5 -9
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 true 1 2 3 4 5 6 7 8 9 10 -10 -9 -8 -7 -6 -5 -4 -3 -2 -1 9
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 false -10 3 -70 6 -5000 -7 -8 6000 -10 -11 -12 -8
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 true 10 -10 5 -5 3 1 -1
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 true 0 0 7000 0 0 0 100 0 0 0 -1 0 -1 0 1
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 true 9 5 -5 3 -3 -12 -6 -1 3 5 3 -5 -12
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 true 1000 -1000 2000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -6000 -4000 -7000 8000 -8000 9000 2001 -9000 10000 -10000
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 true 4 1 -2 1 1 1 10000 -5 2 1 -1 80 -1 -1 -1 -1 -1 1 -2
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 true 3 10 5 -5 4 3 -3 2 -1 3 5 3
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 true 5 10 4 5 -5 3 -3 -12 -7 -1 3 5 3
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 false 1 -10 3 -70 6 -5000 -7 -8 6000 -10 -11 -12 -8 3 1
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 true 3 -70 5 -9 10 -7 -8 6000 -10 -12 5 -9 -10 -9
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 false 1 2 4 5 6 -7 -8 -9 -10 -11 -12
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 true 0 0 0 0 0 0 -1 0
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 true 0 1 7000 -1 0 0 100 0 0 0 -90 -1 0 0 -1 -1
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 true 10 5 -5 -3 -12 -1 3 5 -3
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 true 10 -2 5 -2 -5 3 -3 -3 -4 -2
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 true 2 3 4 5 6 7 8 9 10 -10 -9 -8 -7 -6 -5 -4 -3 -2 -1 9 7
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 true 0 0 0 0 0 0 1 0 0 9000 0 0
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 true 10 4 5 -5 3 -3 -12 -1 3 5 3 3
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 true 1 2 3 4 5 6 7 8 9 10 -10 -9 -8 -7 -6 -5 -4 -3 -2 -1 -5
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 true 1 3 6 -9 10 -7 -8 6000 -10 -12 5 1000 -9 -10 1000 -9 5
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 true 5 -5 -3 -12 -1 50 3 5 -3
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 true 1 2 3 4 5 6 7 8 9 10 -9 -8 -7 81 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 true 0 0 0 0 0 1 0 0 9000 0
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 true 10 5 3 5000 5000 -3 2 -1 2 5000
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 true 3 10 5 -5 3 -4 -6 -1 3 5 3 5
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 true 10 4 5 8000 -5 3 -3 -12 -6 -1 3 5 3 10 -12
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 true 1 2 3 4 5 6 7 8 9 10 -9 -8 -7 -7 -4 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 true 1 2 3 4 5 6 -7 -8 -10 -10 -3 -11 -12 4
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 true 10 -50 -3 3 1 -2 10
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 true 1 2 3 4 5 6 7 8 9 10 -10 -9 -8 -7 -6 -5 -4 -3 -2 -1 -5 -1
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 true 3 10 5 -5 4 3 -3 2 -1 3 6 3
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 true 9 5 3 5 -9 -3 -12 -1 3 5 3 -5
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 true 1001 -1000 2000 -2000 3000 81 -3000 -4000 5000 -5000 6000 -6000 -4000 -7000 8000 -8000 9000 -9000 10000 -10000
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 true 0 1 7000 -1 0 0 0 0 0 -90 -1 0 0 -1 -1
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 true 1 3 6 -9 10 -7 -8 6000 -10 -12 5 1000 -9 -10 1000 -9 5 -9
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 false 10 -2 5 3 -2 10
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 true 1 2 3 5 -12 -9 -100 -2000 6000 -4 2000 5 -9 -70
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 true 1 3 -70 5 10 -7 -8 6000 -10 -11 -12 5 1
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 true 1000 -1000 2000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -6000 -7000 8000 -8000 -9000 10000 -10000
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 true 0 0 0 0 0 1 0 0
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 true 1 1 50 1 1 80 1 1 -1 -1 -1 -1 -1 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 true 10 4 5 8000 -5 3 -3 -12 -6 -1 3 2001 5 -6000 10 -12
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 true 1 1 3000 1 1 1 1 1 -1 -1 -1 -1 -1 2 -1 -1
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 true 2 2 3 -70 5 -9 -13 10 -7 -8 6000 -10 -12 5 -10
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 true -4 10 5 3 5000 -3 -30 2 -1 2 0 -6 -3
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 true 9 5 3 -9 -3 -12 -1 3 5 3 -9 -3
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 false 1 -10 3 -70 6 -5000 -7 -8 1 6000 -10 -11 -12 -8 3 1 -5000
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 true 3 10 5 -70 10 3 -3 -12 -6 -1 3 5 3 3
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 true 0 1 -1 2 -2 3 -3 4 -4 -5
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 true -11 50 1 1 80 1 1 -1 -1 -1 -1 -1 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 true 4 1 -2 1 -3 1 10000 -5 2 1 1 -1 80 -1 -1 -1 -1 -1 -2 81 1
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 true 10 5 -5 2 -3 2 0
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 false 1 2 3 -70 5 6 -7 -8 6000 -10 -11 5000 5 -11
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 true 81 1 -2 1 1 1 10000 -5 2 1 1 -1 -1 -1 -1 -1 -1 80 1 1
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 true 3 -70 6 -9 10 -7 -8 6000 -10 -12 5 1000 -9 -10 1000
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 false -8 1 2 3 3000 -70 5 -7 -8 6000 -10 -11 5000
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 true 11 3 5000 -3 4999 2 -1 2 4999
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 true 1 1 3000 1 1 1 1 1 -1 -1 -1 -1 -1 2 -1 -1 1
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 true 10 -2 5 5 -5 3 -3 -3 1 -4 -2 10 -3
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 true 3 10 5 -70 10 3 7 -3 -12 -6 -1 3 5 3 3 -6
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 true 1 2 3 4 5 6 7 8 9 -5 10 -10 -9 -8 -7 -6 -5 -4 -3 -2 -1 -5
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 true 1000 1000 -1000 2000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 9000 -9000 10000 -10000 3000
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 true 1 -10 3 -70 6 -5000 -7 -8 6000 -10 -11 -1 -8 3 1
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 true 3 10 5 -5 4 3 -3 2 -1 3 5 3 5
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 true 10 -2 5 5 -5 3 -3 -3 1 -4 -2 4 10
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 true -11 50 1 1 80 1 1 -1 -1 -1 -1 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 true 9 5 3 2001 -12 -1 3 5 4 -9
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 true 1 2 3 5 -12 -9 -100 -2000 6000 2000 -4 2000 5 -9 -70 -9
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 true -3 10 5 -5 -3 -6 -1 3 5 -5
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 true 9 1001 5 -5 3 -3 -12 -6 -1 3 5 3 -5
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 true 9000 1 2 3 -70 5 10 -7 -8 6000 -10 -12 -12 5
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 true 1 1 50 1 2 2 1 -1 -1 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 false 10 -2 5 3 -2 10 10
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 true 10 -2 5 4 -6 3 -3 4000 1 -2 10 5 3
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 true 3 10 5 10 3 -3 -12 -6 -1 3 5 3 3
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 true 3 10 5 -5 -3 -6 -1 4 5
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 true 0 1 7000 -1 0 5 0 100 0 0 0 -90 -1 0 -1
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 true -9 0 1 0 0 -10 0 1 0 0
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 true 4 5 -5 3 -3 -12 -7 -1 -1 3 5 3
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 true -11 50 1 1 80 1 1 -1 -1 -1 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 true 9 5 3 -9 -3 -12 4 -1 3 5 3 -5
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 true 0 1 7000 0 0 0 100 0 0 -1 0 -1 0 1
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 true 3 -5 3 4 -3 2 -1 3 3
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 true 0 1 -1 10 -2 3 -3 -4 5 -5
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 true 3 10 5 -80 2 -3 2 0
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 true 10 -2 5 -5 3 -3 -3 -2 -2
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 true 0 0 0 0 0 1 7 0 0 9000 0 0
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 true 0 1 -1000 0 0 0 100 0 0 0 -1 0 -1 1 1
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 true 10 5 -5 2 -3 2 0 -3
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 true 2 3 -70 5 -9 -14 10 -7 -8 6000 -10 -12 5 -9 2
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 false 10 -2 5 3 -2 10 3
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 true -70 -1000 2000 -2000 3000 -3000 4000 -4000 3000 -5000 6000 -6000 -4000 -7000 8000 -8000 9000 2001 -9000 10000 -10000 -3000
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 true 10 5000 -10 5 -5 3 -3 1 -1
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 true 11 3 5000 -3 2 -3000 -1 2
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 true 0 0 0 0 0 0 1 0 0
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 true 9 5 3 -9 -3 -12 -5 -1 3 5 3 -5 5
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 false 1 2 3 -70 4 5 6 -7 -8 6000 -10 5000
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 true 9 5 50 -5 3 -3 -12 -6 -1 3 5 3 3
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 true 3 -6000 5 -5 3 -3 2 3
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 true 10 -2 5 -5 3 -2 -3 -2 -2
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 true -10000 3 10 5 -70 10 3 7 -3 -12 -6 -1 3 5 3 3 -6 5
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 true 0 2 1 0 0 0 0 0 1 0 0
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 true 9 5 3 -9 -3 80 -12 -5 -1 3 5 3 -5 5
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 true 11 3 5000 -3 2 -3000 -1 2 -1
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 true 10 5 -14 3 -3 2 -1 5
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 false 1 2 4 5 6 -7 -8 -9 -10 -11 -12 2
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 true 0 1 0 0 0 0 0 -1 0 0
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 true 2 1 2 3 -70 5 6 -9 9 -6000 6000 -10 -12 5 -9
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 true 1 -2 81 1 1 10000 -5 2 1 1 -1 80 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 true 10 5 -5 -3 -12 10000 10 3 5 3
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 true 0 0 0 0 0 -1 0 -1
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 false 1 -10 3 -70 -5000 -7 -8 6000 -10 6000 -11 -12 -8
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 true 10 5 3 5000 5000 -3 2 -1 2 5000 10
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 true 1 3 -70 6 -9 10 -7 -8 6000 -10 -12 5 1000 -9 1000 5
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 false 1 -10 3 -70 6 -5000 -7 -8 5999 -10 -11 -12 -8 3 1
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 false 1 2 3 -70 6 -5000 -8 -7 -8 6000 -10 -11 -12 -8 2
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 true 9 5 -5 3 -2 -5 3 5 3 -5
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 true 1 3 4 5 6 7 8 9 10 -10 -9 -8 -7 -6 -5 -4 -3 -2 -1 -5
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 true 1 2 -11 -70 5 -9 -13 10 -7 -8 6000 -10 -12 5
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 true 10 5 -5 -3 -12 -1 3 5 5
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 true 3 10 4 5 -5 3 -3 -6 -1 2 4 5
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 true 1 -2 1 1 1 10000 1 1 1 -1 80 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 true 1 1 50 1 2 2 1 -12 -1 -1 -1 -1 -1 -1 1 -1 -100
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 true 1 2 3 4 5 6 7 8 9 10 -10 -9 -8 -7 -6 -5 -4 2000 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 true 9 5 -5 3 -3 -12 -6 -1 3 5 3 -5 -12 3
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 false 1 -6000 3 4 5 6 -7 -8 -9 -10 -11 -12
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 true -1000 2000 -2000 3000 -3000 -4000 5000 -5000 6000 -6000 -7000 8000 -8000 9000 -9000 10000 -10000
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 false 1 -10 3 -70 6 -5000 -7 -8 5999 -10 -11 5 -12 -8 3 1 1
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 true 1 3000 0 2001 1 1 1 1 -1 -1 -1 -1 -1 2 -1 -1
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 true 0 0 0 0 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 true 3 10 5 -70 10 3 7 -3 -12 -6 -1 4 3 5 3 3 -6 4000
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 true 1 2 3 5 10 -7 -8 6000 -10 -12 -12
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 true 7 1 1 6 1 1 1 1 1 -1 -1 -1 -1 -1 6000 -1 -1 1
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 false 1 2 3 4999 -70 5 6 -7 -8 6000 -10 -12 5000 5 5
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 true 10 -2 5 4 -5 3 -3 4000 1 -2 9 10 5
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 true 1001 -1000 2000 -2000 3000 81 -3000 -4000 5000 -5000 6000 -6000 -4000 -7000 8000 -8000 -9000 10000 -10000
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 true 10 10 -2 -10 5 -5 3 -3 -11 -1
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 true 1000 1000 -1000 2000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -6000 7000 2000 -7000 8000 -8000 9000 -9000 10000 -10000 3000 8000
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 true 10 10 -2 -10 5 -5 3 -3 -11 -1 -10 -10
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 true 1 1 1 1 1 -1 -1 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 false 10 -2 5 3 -2 10 3 3
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 false 1 2 3 -70 6 -5000 -8 -7 -8 6000 -10 -11 -12 -8 2 -8 -8
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 true 3 10 5 -5 3 -4 -6 -1 3 3 5
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 false -8 2 3 3000 -70 5 -7 -8 6000 -10 -11 5000
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 true 4 1 -2 1 2 10000 -5 2 1 1 -1 80 -1 -1 -1 -1 -1 -2 81 1
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 true 1 1 1 1 1 5 1 1 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 true 0 1 7000 0 -1 0 100 0 -12 0 -1 0 0 -1 0
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 true 3 -6000 5 -5 3 -3 2 -1 3 3
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 true 1 3 6 -9 10 -7 -13 6000 -10 -12 5 1000 -9 -10 1000 -9 5 -9
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 false 1 2 3 -70 6 -5000 -8 -7 6000 -10 -11 -12 -11 2
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 true 0 1 0 0 0 1 0 0
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 true 2 1 2 3 -70 5 -9 -4000 -6000 6000 -10 -12 5 -9
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 true 9 5 -5 3 -3 -6 -1 3 5 3 -5 -12
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 true 1 -2 1 1 1 10000 2 1 1 8 -1 80 -1 -2 -1 -2
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 false 1 2 4 5 6 -7 -8 -9 -10 -11 -12 -12
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 true 1 1 50 51 1 2 2 1 -12 -1 -1 -1 -1 -1 -1 1 -1 -100
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 true 10 -2 5 5 -5 3 -3 1 -4 1
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 true 10 4 -2 5 -5 -12 -1 3 5 3 3
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 true 9 5 -5 3 -3 -6 -1 4 5 3 -5 -12
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 true 9 5 -5 3 -3 -12 -6 -1 3 5 3 5 -12 3
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 true 9 5 -5 3 -3 -3000 -1 4 5 3 -5 -12
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 true 9 -2000 5 -5 3 -3 -3000 -1 4 5 3 -5 -12
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 true 1 2 3 5 -12 -9 -100 -2000 6000 2000 -4 2000 5 -9 -9
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 false 1 3 -70 6 -9 3000 -7 -8 6000 -10 5 1000 -9 1000 5
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 true 3 -70 5 -9 10 -7 99 6000 -10 -12 5 -9 -10 -9
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 true 0 0 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 true 3 10 5 -5 3 -4 -6 -1 3 5 3 5 -4
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 true 11 90 -11 3 4999 5000 -3 2 -1 2
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 true 1 -2 1 1 1 10000 2 1 1 -1 80 -1 -1 -1 -1 -1000 -1 -1
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 false -10 3 -70 6 -5000 -7 -8 6000 -10 -11 -12 -8 3
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 true 1 1 1 1 1 5 1 1 -1 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 true 1 -2 1 1 1 10000 2 1 1 8 -1 80 -1 -2 -1 -1 4999
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 true 0 0 0 0 0 -1 0 0
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 true 3 10 5 -5 4 3 -3 2 -1 3 5 3 5 3
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 true 0 2 3 2 -70 10 6 -5000 -7 6000 -10 -11 -12 5 -8
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 true 1 3 -70 5 -9 10 -7 -8 6000 -10 -12 5 -9 10 -10
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 true 0 1 7000 0 0 0 100 0 0 0 -1 0 -1 1 0 0
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 false 11 3 5000 2 -1 2
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 true 5 -5 -3 -12 -1 50 3 5 -3 5
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 true 1 3 -70 90 -9 10 -7 -8 6000 -10 -12 5 1001 -9 -10 1000
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 true 1 2 3 4 5 6 7 8 9 10 -9 -8 -7 -7 -4 -3 -2 -1 -1
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 true 9000 1 2 3 -70 5 10 -7 -8 6000 -10 -11 -12 5 -70
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 true 1 2 3 -70 4 -9 9 -6000 6000 -10 -12 5 -9
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 true 3 9 5 -5 3 -3 2 -1 -10000
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 true 0 1 0 0 10000 100 0 0 0 -1 0 -1 -1
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 true 10 -2 5 5 3 -3 -3 1 -4 -2
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 true 1001 -1000 2000 -2000 81 -3000 -4000 5000 -5000 6000 -6000 -4000 -7000 -9000 8000 -8000 9000 -9000 10000 -10000
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 true 1 2 3 5 -12 -9 -100 -2000 6000 2000 -4 2000 5 -9 -9 5
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 true 10 -2 5 4 -5 3 -3 4000 1 9 10 5
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 true 1000 -1000 2000 99 -3000 5000 -5000 6000 -6000 -4000 -4 8000 -8000 9000 -9000 10000 -10000 -1000 -1000
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 true 10 -2 5 5 -5 3 -3 -3 1 -4 -2 10 -3 5
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 true 0 1 7000 0 0 100 0 0 0 -1 0 0
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 false 1 2 3 2 -70 5 6 -5000 -7 6000 -10 -11 -12 5 -8 -12
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 true 5 3 -9 -3 -12 -1 1 3 5 4 -5
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 false 10 -2 5 3 -2 10 3 5
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 true 1 1 1 1 1 1 -1 0 -1 -1 -1 0 -1 -1 1
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 true 1 3000 0 2001 1 1 1 1 -1 -1 -1 -1 -1 2 -1 2
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 true 10 -2 5 4 -5 3 11 -3 4000 30 10 5
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 true 0 1 7000 0 0 0 100 1 0 -1 0 -2 1 0 0 7000
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 true 10 5 -5 -6000 3 -3 2 -1
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 true 10 -2 5 -5 3 -3 -3 1 2000 -2 -2 -2 -5
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 true 3 10 5 -70 1 10 3 -3 -12 -6 -1 3 5 3 3
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 true 3 5 -5 3 -3 2 7000 -1 3 -5000 6
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 true 1 1 50 1 1 2 1 1 -1 -1 -1 0 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 true 11 3 5000 -3 2 -3000 -1 2 -2
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 true 3 -6000 5 -5 3 -3 3 2 -1 3
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 true -1000 2000 -2000 3000 -3000 -4000 5000 -5000 6000 -6000 -7000 8000 -8000 9000 -9000 6 -10000
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 true -3 10 5 -5 -3 -6 -1 3 5 -5 -1 -5
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 true 50 70 -80 90 -50 100 30 -90 -70 80 -30 -10 10 50
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 true 0 1 6999 0 0 0 100 0 0 -1 0 -1 0 1
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 true 3 -70 -9 10 -7 -8 6000 -10 -12 5 -9 -10 -6000 -6000 -6000
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 true 10 5 -5 3 -3 -3 -2 -2
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 false 1 2 3 4999 -70 5 80 6 -7 -8 6000 -10 -12 5000 5 5
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 true 10 -2 5 -5 3 -1 -3 -2 -2 -2
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 true 4 1 -1 1 1 1 10000 -5 2 1 1 -1 80 50 -1 -1 -1 -1 80 1 80
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 true 9 -5 3 -3 -6 -1 3 5 3 -5 -12
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 true 1 3 4 5 6 7 8 9 10 -70 -9 -8 -7 -6 -5 -4 -2 -1 -5
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 true -3 10 5 10000 -5 -3 -6 -1 3 5 -1 -5
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 false 1 3 -70 5 6 -7 -8 -9 -10 -11 -12 5
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 true 1 3 -70 6 -9 10 -7 -8 6000 -10 -12 5 1000 -9 -10 1001 -9 5
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 true 1 1 50 1 1 2 1 1 -1 -1 -1 -1 -1 -1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 true 0 0 0 0 0 0 -1 0 0 0
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 true 1 3000 0 2001 1 1 1 1 -1 -1 2 -1 -1 -1 2 -1 2 2
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 false 1 2 3 3 -70 5 6 -5000 -7 -10 -11 -12 5 -8 -12
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 true 0 1 7000 0 0 0 0 100 1 0 -11 0 -2 1 0 0 7000
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 true 0 7000 0 0 0 100 0 0 0 -1 0 -1 0 1
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 true 3 10 4 5 -5 3 -3 2 -6 -1 2 5 3
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 true 1 -2 1 1 10000 1 1 1 -1 80 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 true 3 10 5 -4 4 3 2 -1 3 5 3
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 false 1 2 3 5 -12 -9 -100 6000 2000 -4 2000 5 -9 -9
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 true 1 1 -2 1 1 1 10000 -10000 2 1 1 8 -1 80 -1 -2 -2 -1 -1 -2 -2
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 true 0 1 -3000 0 0 0 1 0 0
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 true 1 1 50 1 1 2 1 1 -1 -1 -1 0 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 false 1 2 3 4 5 6 -7 -9 -10 -11 -12 6
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 true 1 2 3 5 -12 -9 -100 -2000 6000 2000 -4 2000 2001 5 -9 -9 5
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 true 10 4 5 3 -3 -12 -7 -1 3 5 3
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 true 1 2 3 -70 6 -5000 -7 -8 6000 -10 -11 -12 -2 6000
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 true 10 -2 5 5 -5 2 -3 1 -4 -2 10 -3
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 true 10 -2 5 -5 3 -3 1 -4 1
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 false 1 2 3 4999 -70 5 80 6 -7 -8 6000 -10 -12 5000 5 5 5
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 false -6000 5 3 2 2 -2000 3
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 false 1 3 6 -9 11 -7 -8 6000 -7 -12 5 1000 -9 -10 1000 -9 5 -9
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 false 4000 -17 59 6000 0 -6 -5
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 true 9 7 3 -9 -3 -12 -5 -1 3 5 3 -5 5
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 true 5 10 4 5 -5 3 -3 -12 -7 -1 3 5 3 5
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 true 4 5 -5 3 -3 -12 -7 -1 -1 7 3 5 3
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 true 10 -2 5 4 -5 3 -3 4000 1 -2 10 1 1
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 true 1 -2 1 1 1 2 1 1 -1 80 -1 -2 -2 -1 -1 -2 1 80
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 true 10 10 -2 -10 5 0 3 -3 -11 -1 -11
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 true 1 2 3 -1 8 -2 -3 -4 -5 6 7 8 9 -6
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 true 0 1 7000 -1 0 0 0 0 0 -90 -1 0 0 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 true 1 -4 50 1 2 50 2 1 -1 -1 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 true 5 3 -9 -3 -12 -1 1 3 5 4 -5 -5
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 true 1 2 3 5 10 -7 -8 6000 -10 -11
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 false 99 2 3 2 -70 6 -5000 -7 -8 6000 -10 -11 -12 5 -8 -12
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 true -70 -1000 2000 -2000 3000 -3000 4000 -4000 3000 -5000 6000 -6000 -4000 -7000 8000 -8000 9000 2001 -9000 10000 81 -10000 -3000
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 true 1 2 3 4 5 6 -7 -8 -10 -10 -3 -11
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 true 3 10 5 99 -5 90 3 -3 2 -1 3 5 3 5 3 5
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 true 1000 1000 2000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -6000 7000 2000 -7000 8000 -8000 9000 -9000 10000 -10000 3000 8000
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 false 1 2 3 2 -70 5 6 -5000 -7 6000 -10 -12 -12 5 -8 -12
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 true 10 4 -5 3 -3 -12 -7 -1 3 -11 5 3
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 true 0 -2 1 0 0 0 0 1 0
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 true 7 1 1 6 1 1 1 1 -1 -1 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 false -4 -3 2 -1 2
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 true 1 2 3 -12 -9 -100 -2000 6000 -4 2000 5 -9 -70
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 true 1 -2 -50 1 80 10000 1 1 1 -1 80 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 true 3 4 10 -5 3 4 -3 2 2 10 3 -1 3 -1000 3
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 true 0 0 1 1 0 0 1 0 4
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 true 4 5 -5 3 -3 -12 -7 4 -1 3 5 3 5
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 true 3 10 5 -5 3 -3 2 3 3
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 true 1 1 1 1 1 1 -1 -1 -1 -1 -1 -1 -9000 -1 1
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 true 1 -2 1 1 1 10000 2 1 1 -1 80 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 true 1 3 -70 6 -9 10 -7 -8 6000 -10 -12 5 1000 -9 -10 -9 5
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 true -13 0 1 0 0 0 0 0 0 -1 0 0
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 true 0 7000 0 0 0 100 0 0 0 -1 0 -1 1 0 0
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 true 9000 1 2 3 -70 5 10 -7 -8 6000 -10 -12 -12 5 -12
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 true 3 10 11 -13 -5 -5 3 -3 2 3 3
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 false -8 1 2 3 3000 -71 5 -7 -8 6000 -10 -11 5000
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 true 2 3 4 5 6 7 8 9 10 -9 -8 -7 -7 -4 -3 -2 -1 -1 9
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 true 10 -1 5 -5 -3 -12 -1 3 5
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 true -7000 1 2 -11 -70 5 -9 -13 10 -7 -8 6000 -10 -12 5
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 false 1 2 3 -70 5 -9 -100 -7 -8 6000 -10 2000 5 -9 5 -70 1 1
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 true 10 5 -5 -12 -3 2 -1 5 5 -3
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 true 1 2 3 4 6 6 -7 -8 -10 -10 -3 -11 6
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 true 1 2 3 4 5 6 -7 -8 -10 -3 -11 -13 4
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 false 4 1 -10 3 -70 6 -5000 -7 -8 6000 -10 -11 -12 -8
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 true 10 -2 5 5 -5 3 -3 1 -4 -2 6 10
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 true 1 1 1 1 1 5 1 1 -1 -1 -1 -1 -1 -1 -1 -7 1
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 false 11 90 3 5000 59 2 -1 2
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 true 3 10 -5 3 4 -3 2 -1 3 2 3
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 true 1 2 3 4 5 6 7 8 9 10 -10 -9 -7 -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 true 10 -2 5 5 -5 -100 3 -3 1 -4 -2
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 true 2 2 3 5 10 -7 -8 6000 -10 -11 -12
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 true 1 1 6 1 1 1 1 -1 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 true 3 10 5 -5 3 -4 -6 14 -1 3 5 3 5
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 true 1 1 1 1 1 1 -1 -1 -1 -1 -1 -1 -9000 -1 1 1
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 true 0 2 3 2000 2 -70 10 6 -5000 -7 6000 -10 -11 -12 5 -8
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 true 10 -2 5 5 -5 -100 3 -3 1 -4 -2 1
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 true -10000 3 90 10 5 -70 10 3 7 -3 -12 -6 -1 3 5 3 3 -6 5
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 true 9 5 -5 3 -3 -6 -4 -1 3 5 3 -5
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 true 1 1 50 59 1 1 2 1 1 -1 -1 -1 -1 -1 -1 -2 1
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 true 0 0 0 0 0 0 -1 0 99 0 0
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 false 1 2 3 -70 5 -9 -100 -7 -8 6000 -10 2000 5 -9 5 -5000 1
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 true 10 -5 -3 -12 -1 5
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 true 0 1 -3000 0 0 0 1 0 1
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 true 1 3 -70 5 -9 10 -7 -8 -10 -12 5 -9 -10
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 false 1 2 3 -70 5 6 -7 -8 6000 -10 -11 -12 5 1
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 true 3 -6000 -5 3 -3 3 2 -1 3 2
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 false 10 -5 7 3 -4 -1 -9 2 14 7
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 true 3 10 5 -5 3 -4 3 5 3 5
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 true 1 -2 1 1 1 10000 2 1 1 8 -1 10000 80 -1 -2 -2 -1 -1 -2 1 1
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 true 10 5 -5 -3 2 0 -3
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 true 9000 -10 3 -71 6 -5000 -7 -8 6000 -10 -11 -1 -8 3 1
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 true 3 10 3 5 -5 3 -3 -12 -7 -1 3 5 3 5
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 true 1 2 3 2 -70 5 6 -5000 -7 6000 -10 -5 -12 5 -8 -12
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 true 10 5 14 5000 -3 -30 2 -2 -1 2 -3 -3
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 false 1 2 3 5 -12 -9 -100 6000 2000 -4 2000 5 -9 -9 -9
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 true 10 -2 5 5 -5 3 -3 -3 1 -4 -2 -3
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 true 1 2 4 5 6 7 8 9 10 -10 -9 -8 -7 -6 -5 -4 -3 -2 -11 -1
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 false 1 2 3 2 -70 5 6 -5000 -7 6000 -10 -12 5 -8 -12
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 true 4 1 -2 1 1 1 10000 -5 2 1 1 -1 -1 -1 -1 -1 -1 80 1
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 true 10 5 14 5000 -3 -30 2 -2 -1 2 -3 -3 5
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 true 0 1 7000 0 0 0 0 100 1 0 -11 0 -2 1 2 0 0 7000
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 true 1 -2 80 1 1 30 10000 -5 2 1 1 -1 80 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 true 3 10 5 -5 3 -4 -6 14 -1 3 5 3 5 5
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 false 1 2 3 4999 -70 6 80 6 -7 -8 6000 -10 -12 5000 -13 5
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 true 9 5 -5 3 -3 -6 3 5 3 -5 3
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 false 1 2 3 -70 5 -9 10 -7 -8 6000 -12 5 -9 -12 -70
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 true 10 -2 5 5 -5 -100 3 -3 1 -4 -2 1 10
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 true 5 -2 5 5 -5 3 -3 -3 1 -4 -2
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 true 1 1 1 1 1 1 -1 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 false 1 2 3 -70 5 -9 -7 -8 5999 -10 2000 5 -9 5 -5000 1
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 true 0 0 1 0 0 0 0 -1 0 0 0 0
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 true -4 10 5 3 5000 -3 -30 2 -1 0 -6 -3
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 true 1 3 -70 -1 -9 10 -7 -8 6000 -10 -12 5 1000 -9 -10 1001 -9 5
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 false 1 2 3 -70 5 -7 -8 6000 -10 -11 5 2
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 false 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 false -1 -2 -3 -4 -5
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 true 1 2 -2 3 -3 4 -4
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 true 2147483647 -2147483647
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 true -1 0 1
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 false 2147483647
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 false 10 -5 7 3 -4 -1 0 -6 -9 3 14
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 true 1 1 1 1 1 1 1 -1 -1 -10000 -1 -1 -3 -1
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 true 0 0 0 0 0 100 0 0
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 false 10 -5 7 3 -4 -1 0 -5 -9 3 14 3
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 true 0 0 0 0 0 0 0 1 0
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 true 1 2 -5 -1 -2 -3 -4 -5 6 7 8 9 -6
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 false 10 -5 7 3 -4 -1 0 -6 -9 3 14 -1
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 false 10 -5 7 3 -4 -1 0 -6 -9 3 14 3
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 false 10 -5 3 -4 -1 0 -6 -9 3 14 3
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 true 1000 -1000 2000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 9000 -9000 10000 -10000 10000
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 false 10 -5 7 3 -2 -1 0 -6 -9 3 14
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 false 10 90 -4 7 -8 -4 -1 0 -6 -9 3 14 -1
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 true 1 2 3 4 5 7 7 8 9 10 -10 -9 -8 -7 -6 -5 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 false 10 -5 7 3 -4 -1 0 -9 3 14
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 true 1000 6000 -1000 2000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 9000 -9000 10000 -10000 -8000
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 false 10 -5 7 3 -4 -1 0 -9 3
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 true 0 -1 2 -2 3 -3 4 -4 5 -5 0
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 true 0 0 0 1 0 100 0 0 0
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 true 1 1 1 1 1 1 -1 -1 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 true 1 1 2 1 1 1 1 -1 -1 -10000 -1 -1 -3
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 true -2 0 -1 2 -2 3 -3 4 -4 5 -5 0
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 true -100 50 70 -80 90 -50 100 30 -90 -70 80 -30 -10 10 -80
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 true -100 50 70 -80 90 -50 100 30 -90 -70 80 -30 -10 10000 10 -80
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 true 0 0 100 0 0 0
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 false 90 -4 7 -8 -4 -1 0 -6 3 14 -1 -1
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 true 0 0 0 -1 0 0 0 0
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 true 10 -5 7 4 -4 -1 0 -6 -9 3 14 0 3
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 true 0 -1 2 -2 3 -3 4 -4 5 5 -5 0
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 true 3 0 0 1 0 100 0 0 0
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 true -100 50 70 -80 90 -50 100 30 -90 -70 80 -30 -10 10 -80 90
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 true 0 -1 2 -2 3 -50 -3 -2 4 -4 5 5 -5 0
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 false 10 -5 7 3 -4 -1 0 -6 -9 2 14 -1
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 false 10 -5 7 3 -4 -1 0 -5 -9 3 14 3 -1
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 true 1 2 -5 -1 -2 -3 -4 7 -5 6 7 8 9 -6
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 true 1000 -1000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 -9000 10000 -10000
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 true 1000 -1000 2000 -2000 3000 -3000 -4000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 9000 -9000 10000 -10000 -5000
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 true 10 -10 5 3 -3 1 -1
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 true 0 100 0 0 0
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 true 0 -1 2 -2 3 -3 4 -4 5 -5 0 -2
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 true 0 0 0 1 0 0 100 0 0 0
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 true -2 0 -1 -2 3 -3 4 -4 5 -5 0
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 true 10 -5 7 2 -2 3000 -6 -9 3 14
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 true -1 0 1 0 0 -1 0 0 0 0
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 true 0 -1 2 3 -3 4 -4 5 -5 0 -2
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 false 10 -5 7 3 -4 -1 1000 -5 -9 3 14 3
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 false 11 -5 7 3 -4 0 -9 3
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 true -1 0 1 0 0 -1 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 false 10 -5 7 3 -4 -1 0 -5 -9 3 14 7 -1
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 false 1 2 3 4 5 6 -7 -8 -9 -10 -12
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 true -100 50 70 -80 90 -50 100 30 -80 -70 80 -30 -10 10000 10 -80
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 true 0 0 0 0 0 0 1 0 0 0 0
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 false 1 2 3 5 5 6 -7 -8 -9 -10 -11 -12
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 true 0 0 0 0 100 0 0
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 true -100 50 70 -80 90 -50 30 -90 -70 80 -30 -10 10 -80 90
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 true 1000 6000 -1000 2000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 -11 -9000 10000 -10000 -8000
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 true 1 2 -5 -1 -2 -3 -4 -5 6 7 8 9 -6 -4
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 true 0 0 1 0 0 100 0 0 0
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 true 1 1 1 1 1 1 -1 50 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 false 10 -5 7 3 -4 -1 0 -6 -9 3 14 -1 -9
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 false 10 -5 7 3 -4 -1 0 -5 -9 14 3000 -1
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 true -100 50 70 -80 90 -50 100 -90 -70 80 -30 -10 10 -80 90
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 true 0 -1 2 -2 3 -1000 4 -10000 -4 4 -5 0 -2
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 true 0 1 -1 2 3 -3 4 -4 5 -5
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 true 0 1 -1 2 -2 3 -3 6 -4 5 -5
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 true 1 2 3 5 7 7 8 9 10 -10 -9 -8 -7 -6 -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 true -2 0 -1 4 -3 4 -4 5 -5 0
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 true 0 0 0 0 0 1 0 1 0 0 1
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 true 0 0 0 0 0 0 0 2 1 0
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 true 0 0 0 0 0 1 0 -80 1 0 0 1
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 true 0 0 0 0 0 0 0 2 0
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 true 1 1 1 1 1 1 1 7 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 true 0 0 1 0 100 0 0 0
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 false -12 -5 7 3 -4 0 -9 3
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 false 10 -5 3 -4 -1 0 -6 -9 3 -50 3
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 true -100 50 -50 70 -80 90 -50 100 30 -90 -70 80 -30 -10 10 -80 90
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 true 1 1 2 1 1 1 1 -1 -1 -10000 -1 -1 -3 -3
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 true -100 50 5 -50 70 -80 90 -50 8000 30 -90 -70 80 -30 10 -80 90
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 true 10 -5 3 -4 -1 0 -6 -9 3 -50 4
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 true -1 0 1 0 0 -1 0 0 0 0 -1
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 true 10 -5 7 3 -4 -1 0 -5 -9 3 14 3 0
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 true 1 1 1 1 1 1 1 -1 -1 -10000 -1 -1 -3 -1 -1
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 true 1000 -1000 -2000 3000 -3000 4000 5000 -4000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 -9000 10000 -10000 4000
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 false 10 -4 7 3 -4 -1 0 -9 3
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 true 1000 6000 6001 -1000 2000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 -11 -9000 10000 -10000 -8000
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 false 1 2 3 5 5 6 -7 -8 -9 -10 -11 9000
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 false 7 3 -4 -1 0 -9 3 14
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 false 90 -4 7 -8 -4 -1 0 -6 3 14 -1 -1 -8
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 false 10 -5 14 7 3 -4 -1 0 -6 -9 3 14
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 false 10 -5 8 3 -4 -1 0 -6 -9 3 -50 3
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 true 1 2 3 5 7 7 8 9 10 -9 -8 -7 -6 -4 -3 -2 -1 8 9 7
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 true 1000 -1000 -2000 -3000 4000 5000 -4000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 -9000 10000 -10000 4000
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 true 0 0 0 0 0 0 1 0
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 true 0 0 0 0 0 0 0 2 1 1
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 true -100 50 70 -80 90 -50 100 30 -90 -70 80 -30 -10 10000 10 -80 -80
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 false 10 -5 3 -4 -1 0 -6 -9 3 -50 3 -4
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 true -100 50 70 -80 90 -50 100 30 -81 -90 -70 80 -30 -10 10 -80
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 true 10 -4 7 2 -2 3000 -6 -9 3 14
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 true -1 1 0 0 -1 0 0 0 0
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 true 0 -1 2 -2 3 80 -3 -2 4 -4 5 5 -5 0
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 false 11 7 3 100 0 -9 3 3
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 true 1 2 3 5 7 7 8 9 10 -9 -8 -7 -6 -4 -3 -2 -1 -4 9 7
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 false 1 2 3 4 5 6 -7 -8 -9 -10 -11 -12 5
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 true 1 2 3 4 5 7 7 8 9 10 -10 -9 -8 -7 -6 -5 -4 -2 -2 -1 -4 1
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 true 0 6001 0 0 0 0 0 0 2 1 1 0
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 false 10 -5 7 -4 -1 0 -6 -9 2 14 -1 14
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 true -6000 -30 0 100 0 0 0
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 true 0 0 0 0 0 1 -80 1 0 0 1
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 false 1 2 3 5 5 -8 6 -7 -8 -9 -10 -11 -12 6
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 false 10 -5 7 3 -4 -1 0 -5 -9 3 14 3 -4
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 true 1 1 1 1 1 1 -1 -1 -1 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 true -1 0 1 0 -1 0 0 0 0
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 true 0 -1 2 -2 3 -1000 4 -10000 -4 1 4 -5 14 0 -2
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 false 10 -4 7 3 -4 -1 0 -9 3 3
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 true -100 50 70 -80 90 -50 100 30 -81 -90 -70 80 -30 -10 10 -91 -80 80
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 true 0 0 0 0 0 100 0 0 2
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 true 0 1 -1 2 -2 3 -3 4 -4 5 -3 -5
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 true 0 100 0 0
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 true 1 2 -5 -1 -2 -4 -5 6 7 8 9 -6 -4
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 false 10 -5 -4 -1 0 -6 -9 2 14 -1 14
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 true 1 1 2 1 1 1 1 -1 -10000 -1 -1 -3 -3
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 true 0 0 0 1 0 100 0 0
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 true 1 1 1 1 1 1 1 -1 -1 -1 -1 0 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 true 1 -2000 2 3 4 5 6 -7 -8 -9 -10 -1 -11 -12 5
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 true -100 50 70 -80 90 -50 30 -90 -70 80 -10 10 -80 90
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 true -4 -10 5 -3 1 -1
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 true 10 90 -4 70 -8 -4 5 0 -6 -9 3 14 0
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 true 0 1 -1 2 -2 3 -12 -3 4 -4 5 -5 1
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 true -1 0 1 0 0 -1 0 0 0 5000
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 true -100 50 70 -80 90 -50 100 30 -81 -90 -70 80 -30 8 10 -80
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 true 0 0 0 0 0 1 0 0 0 2 0
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 true -1 0 0 -1 0 0 0 0
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 true 1 2 -5 -1 -2 -3 -4 -5 6 7 9 -6
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 true 0 -1 2 -2 3 -50 -4 -3 -2 4 -4 5 5 -5 0
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 false 10 -5 7 3 -4 -1 0 7 -9 3 14 3 -1
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 true 10 -5 7 3 -4 8 -1 0 -9 -10 3 14 3 -1
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 true 1 1 2 1 4000 1 1 1 -1 -10000 -1 11 -3 -3
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 false 10 90 -4 7 -8 -4 -1 0 -6 -9 3 14 -1 -1 -4
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 true 1000 6000 -1000 2000 -2000 -3000 4000 -4000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 -11 -9000 10000 -10000 -8000
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 false 10 -5 3 -4 -1 0 -6 -9 3 14 -30 3
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 true -1 1 0 1 -1 0 0 0 0 1
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 false 1 2 80 3 5 5 -8 6 -7 -9 -10 -11 -12 6
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 true -11 10 3 -3 1 -1
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 false 1 -1000 2 80 3 5 5 -8 6 -7 -9 -10 -11 -12 6
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 false 7 3 -4 -1 0 -9 3 14 7
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 false 100 -5 -1 3 -4 -1 0 -6 -9 3 14 3
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 true 0 0 0 0 -1 0 1 0 0 0 2 0
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 true 1000 -1000 -2000 3000 -3000 4000 5000 -4000 5000 -5000 6000 -6000 7000 -7000 8000 -3000 -8000 -9000 10000 -10000 4000 -3000
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 true -100 50 70 -80 90 -50 100 30 -2000 80 -30 10000 2 10 -80 -80
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 true 0 -1 2 -2 4 80 -3 -2 4 -4 5 5 -5 3 0
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 false 10 -5 7 3 -4 -1 0 -6 -9 3 -9 14
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 true 10 -5 7 4 -4 -1 0 -9 3
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 true -1 0 -6000 1 0 -1 0 1 0 0 0 1 0
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 true -100 50 -50 70 -80 90 -50 100 30 -90 -70 80 -30 -10 -100 10 -80 90
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 true 0 0 0 1 0 100 0 14 0
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 false 10 -5 7 3 -4 -1 0 7 -9 3 14 3 -1 -1
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 true 8 0 1 -1 2 -2 3 -3 6 -4 5 -5
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 true 3 0 -7000 1 0 100 0 0 0
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 true 0 -1 2 -2 3 -50 -4 -3 -2 4 10000 5 5 -5 0
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 false 10 -5 3 -4 -1 0 -6 -9 3 -50 3 -1
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 true 1000 2999 -1000 -2000 3000 -3000 4000 5000 -4000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 -9000 10000 -10000 4000
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 true 1000 6000 -1000 2000 -2000 3000 -3000 4000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 9000 -9000 10000 -10000 -8000
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 true 1 1 2 -5 -1 -2 -4 -5 6 7 8 9 -6 -4
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 true 10 -5 3 -4 -1 -1 0 -6 -9 3 -50 4
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 true 1 1 1 1 1 1 1 7 -9000 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 true -2 0 -1 -2 3 -3 4 -4 5 -5 0 0
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 true 1 1 1 1 1 1 7 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 true -2 0 -1 -2 3 -3 4 -4 5 0 0
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 true 1 1 2 1 4000 1 1 1 -1 -10000 -1 11 -3 -3 1
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 true -1 0 1 0 0 -1 0 0 0 0 -1 0
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 true 0 11 0 0 0
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 true 10 -5 7 3 -4 -1 0 14 -5 -9 3 14 3 -1 0
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 true 10 -5 7 -4 -1 0 -5 -9 3 14 3 0
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 true 10 -5 3 -4 -1 0 -6 -9 3 -50 3 0
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 true 100 -6000 -30 0 100 0 0 0
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 true 0 0 0 0 0 0 1 0 0 0 2 0 0 0
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 true -100 50 70 -80 90 -50 100 -90 -70 71 80 -30 -10 10 -80 90
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 true 1 1 2 -1 -2 -4 -5 6 7 8 9 -6 -4 8 8
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 true 0 1 -1 -3 3 -3 4 -4 5 -5
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 true -1 0 0 0 -1 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 true -100 50 70 -80 90 -50 100 30 -90 -70 80 -30 -10
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 true 0 0 0 30 0 100 0 0
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 true 0 1 -1 2 -2 3 -3 4 -4 5 -3 -5 3
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 true -100 50 70 -80 90 -50 30 -90 -70 80 -30 10 -80 90
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 true 1000 -3001 -1000 2000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -6000 -7 -7000 8000 -8000 9000 -9000 10000 -10000
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 true 10 90 -4 70 -8 -4 5 0 -6 -9 3 7000 14 0
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 true 1 1 1 1 1 1 -1 -5000 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 true 10 -5 3 -4 -1 0 -6 -9 -3 3 -50 3 -1 0
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 true 10 -5 7 4 -4 -1 0 3
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 true 0 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 false 10 -5 7 3 -4 -1 -5 -9 3 14 3
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 false 10 -5 7 3 -4 -1 0 -6 -9 3 14 -1 -9 -9
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 true -1 0 0 -1 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 true 8 0 1 -1 2 -2 3 -3 5 -4 5 -5
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 true -100 50 70 -7 -80 90 -50 100 -90 -70 71 80 -30 -10 10 -80 90
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 false 90 -4 7 -8 -4 -1 0 2 -6 3 14 -1 -1
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 true 1000 6000 6001 -999 2000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 -11 -9000 10000 -10000 -8000
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 true 10 -5 -4 -1 0 -6 -9 2 14 -1 14 -6 -6 0
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 true -100 50 70 -80 90 30 -50 100 -90 -70 80 -30 -10 10 -80 90
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 false -5 7 3 -4 -1 0 -5 -9 3 3 -4 14
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 true 0 0 100 0 0 -7 0
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 true 0 -1 2 -2 3 -3 4 -4 5 4 -6 0
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 true 1 1 1 -9000 1 1 1 1 -1 -1 -1 -1 0 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 true -100 50 70 -80 90 -50 100 30 -81 -90 -70 80 -30 -10 -7 10 -80
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 true 10 -5 3 -4 -1 -1 0 -91 -9 3 -50 4
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 true -1 0 1 0 0 -1 0 0 0
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 true 0 0 0 0 0 0 0 2
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 true -100 50 70 -80 90 -50 100 30 -80 -70 80 -30 10000 10 -80
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 true -100 50 70 -80 90 -50 100 -90 -70 71 80 -30 -10 10 90
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 true 0 1 -1 2 -2 3 -3 6 -4 5 -5 5
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 true 1 1 1 -9000 1 1 1 1 -1 -1 -1 -1 0 -1 -1 -1 1 1
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 false 10 90 -4 7 2 -8 -4 -1 0 -6 -9 3 14 -1 -1 -4
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 true -1 2 -2 3 -1000 4 -10000 -4 1 4 -5 14 0 -2
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 true 10 -5 3 -10 -1 0 -6 -9 3 -50 3
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 true 10 -5 -4 -1 0 -6 -9 2 14 -1 14 -6 -6 0 14
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 false 1 2 3 4 5 6 -8 -9 -10 -11 -12
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 true 0 0 -30 1 0 100 0 14 0
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 true 0 0 0 30 0 100 0 0 100
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 true 1 1 1 2 1 1 1 1 7 -9000 -1 -1 -1 -1 -1 3
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 true 1000 -1000 2000 -2000 3000 -3000 -4000 5000 -5000 6000 -6000 -7000 8000 -8000 9000 -9000 10000 -10000 -5000 -2000
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 true -100 50 5 -50 70 -80 90 -50 8000 30 -90 51 -70 80 -30 10 -80 90
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 true 0 0 0 30 0 4000 7000 0 0
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 true 1 1 -9000 1 1 1 1 -1 -1 -1 -1 0 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 true 1 6 1 1 1 1 1 1 -1 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 false 11 -5 7 3 0 -9 3
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 true 10 -5 4 -4 -1 0 -9 3
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 true -1 2 -2 3 -1000 4 -10000 -4 1 4 -2 -5 14 0 -2 3
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 true 1 1 1 -1 1 1 1 -1 -5000 -1 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 836 true -3 -10 5 -3 1 -1 -1
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 true 0 1 -1 2 -2 3 -3 4 5 -3 -5 3
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 false 11 -5 12 7 3 -4 0 -9 3
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 true -100 50 30 5 -50 70 -80 90 -50 12 8000 30 -90 51 -70 80 -30 7 10 -80 90
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 true 10 -10 5 -5 3 -3 1 -1 -1
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 true -100 50 -50 51 -80 90 -50 100 30 -90 -70 80 -30 -10
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 true 10 -5 1 4 -4 -1 -81 0 -9 3
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 true 0 0 0 0 -1 0 0 0 0 -1 0
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 false 10 -5 3 -4 0 -6 -9 3 -50 3 -4
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 true 10 -5 3 -4 -1 -1 0 -6 -9 3 -50 4 3
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 true 10 -5 -4 -1 0 -6 -9 2 2 14 -1 14 -6 -6 0
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 true 0 -1 2 -3 3 -3 4 -4 5 5 -5 0
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 false 10 -5 3 -5 -1 -1 0 -6 -9 3 -50 4 3
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 true 0 -1 2 -2 4 80 -3 -2 -81 -4 5 4 5 -5 3 0
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
  check 850 true -100 -79 50 70 -80 90 -50 100 30 -91 -70 80 -30 -10 10000 10 -80
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 851 true 1000 -1000 -2000 3000 -3000 4000 -4000 5000 -5000 -10000 6000 -6000 7000 -7000 8000 -8000 -9000 10000 -10000
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 true 1000 -3001 -1000 2000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -6000 -7 -7000 8000 -8001 9000 -9000 10000 -10000
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 false 7 3 -4 -1 0 -9 3
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 true 0 0 0 -4 0 -9000 1 0 0 0 1 0
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 true 2 100 0 0 0
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 true 1 3 5 7 7 8 9 10 -9 -8 -7 -6 -4 -3 -2 -1 -4 9 7
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 true 10 -5 3 -4 -1 0 -6 -9 -3 3 -50 3 -1 -2000 0
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 true 0 0 0 1 0 100 3000 0 14 0
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 true 0 -1 2 -2 3 -50 -3 -2 -4 5 5 -5 0
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 true 0 0 0 0 -1 0 1 -4000 0 0 0 2 0
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 true 0 0 51 0 8000 0 100 0 0
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 false 10 -5 7 2 3000 -6 -9 3 14
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 true 10 5 -5 3 -3 1 -1
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 true 10 -5 7 3 -4 -1 0 14 -5 -9 3 14 -1 0
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 false -6 10 -5 3 -4 -1 0 -6 -9 3 -50 3 -1
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 true 0 0 0 1 0 -50 100 0 0
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 true 1000 5 -1000 2000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 -11 -9000 10000 -10000 -8000
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 true 1 6001 1 2 1 1 1 1 7 -9000 -1 -10000 -1 -1 -1 -1 3
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 true 0 0 -30 14 1 0 100 0 14 0
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 true -100 50 -6 -80 90 -50 100 30 -80 -70 80 -30 -10 10000 10 -80 90
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 false 1 3 3 4 5 6 -7 -8 -9 -10 -12 -12
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 false 10 -5 7 3 -4 0 -5 -9 3 14 3 -1
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 true 0 0 0 0 0 0 1 0 0 5 0 2 0 0 0
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 true 0 1 -1 2 -3 -91 3 -3 6 -4 5 -5
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 false 10 -5 -4 -1 0 -6 -9 2 14 -1 14 -1
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 false 10 90 -4 7 -8 -4 -1 0 -6 -9 3 2 14 -1
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 true 0 1 -5 -1 2 -2 14 3 -3 4 -4 5 -5
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 false 10 -5 3 -4 -1 0 -9 3 14
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 true 1000 -1000 2000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 3000 -6000 7000 -7000 8000 -8000 9000 -9000 10000 -10000 10000
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 true 10 -5 7 4 -4 -1 0 3 10
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 true -3 11 -5 12 7 3 -4 0 -9 3
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 true 1 1 1 1 1 1 1 -1 -1 -1 -1 0 -81 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 true 1 1 1 1 -9 1 1 1 7 -9000 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 true 10 -5 -4 -1 0 -6 -9 3 -50 3 0
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 true -100 50 70 -80 90 30 -90 -70 80 10 -80 90 -70
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 true 0 0 -4 0 -9000 1 0 0 0 1 0
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 true 10 -5 7 4 -4 -1 -3 3
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 true 10 -5 7 3 -4 -1 0 -9 3 0
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 true 1000 -1000 2000 -2000 3000 -3000 -4000 -5000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 9000 -9000 -10000 -5000 -6000 -6000
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 false 10 -5 3 -4 -1 0 -6 51 3 14 -30 3 -4
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 true -100 50 -50 70 -80 90 -50 8000 30 -90 -70 80 -30 10 -80 90 70
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 true 3 0 0 1 0 100 0 0 0 1
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 true 0 -1 2 -2 3 -3 4 -4 5 -5 0 -2 0
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 true 1000 -1000 2000 -1999 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 9000 -9000 10000 -10000
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 true 0 0 0 1 5 0 -50 100 0 0 0
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 true -5000 0 -1 2 -2 3 -3 4 -4 5 5 -5 0
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 false 10 -5 3 -4 -1 0 -6 51 3 14 -30 -4 -6
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 false 10 -5 3 -4 6001 0 -6 -9 3 14 -30 3 -6
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 true 10 -5 3 -4 -1 0 -6 -9 -90 -50 4
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
  check 900 true -1 0 1 0 0 0 -1 0 0 0 0 -1 0 0
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 901 true 1000 6000 -1000 2000 -2000 -8000 -3000 4000 -4000 5000 -5000 6000 -6000 -7000 8000 -8000 9000 -9000 10000 -10000 -8000
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 true 0 -9 0 30 0 100 0 0 100
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 true 1000 6000 -1000 2000 -2000 -3000 4000 -4000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 -11 -9000 10000 80 -10000 -8000
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 true 0 0 0 0 0 0 1 0 0 0 2 0 0 0 0
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 true 3 0 0 1 0 100 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 true 0 0 0 0 0 1 0
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 true 11 -1 0 0 -1 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 false 10 90 -4 7 -8 -4 -1 0 -6 -9 3 2 14 -1 -4
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 true 10 -5 4 -4 -1 0 -9
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 true 0 0 100 0 101 0 0 0
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 false 10 -5 7 4 3 9 -1 0 3
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 true -100 50 70 -80 9000 -50 100 30 -82 -90 -70 80 -30 -10 -7 -7 10 -80 -70
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 true 1 2 -5 -1 -2 -3 -4 7 8 -5 6 7 8 9 -6
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 true -100 50 70 -80 90 -50 30 -90 -70 7 -10 -80 90
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 true 0 0 1 0 100 0 0 0 0
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 true -5 10 -5 3 -10 -1 0 -6 -9 3 -50 3 -5
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 true 1 1 2 1 4000 3 1 1 1 -1 -10000 -1 11 -3 -3
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 true 0 -9000 -1 2 -3 3 -3 4 -4 5 5 -5 0
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 true 1 5 1 2 1 1 1 1 -1 -1 -1 0 -81 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 true 1 1 1 1 1 1 1 7 80 -9000 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 true 1 2 -5 -1 -2 -3 -4 -5 6 7 8 9 -6 2 6
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 true 1 6001 -3000 -30 1 1 1 1 7 -9000 -1 -10000 -1 -1 -1 -1 3
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 true 1 3 5 7 7 8 9 10 -9 -8 -7 -6 -4 -3 -2 -1 9000 9 7 -1
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 true -3001 2 -2 3 -1000 4 -10000 -4 1 4 -5 14 0 -2
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 true 0 1 -5 -1 2 -2 14 3 -3 4 -5 5 -5
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 true -100 50 70 -80 90 -50 30 -90 -70 80 -30 10 -80 90 30
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 true 3 0 0 1 0 100 0 0 0 0 1
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 true -100 50 70 -80 90 -50 30 -90 7 -10 -80 90
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 true 1000 5 -1000 2000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -6000 7000 -7000 8000 -8000 30 -11 -9000 10000 -10000 -8000
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 true 1 0 0 0 1 0 100 0 0 0
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 true -3 11 -5 12 7 3 -4 0 -9 3 11 3
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 false 10 -5 7 3 -4 -1 0 -5 -9 3 14 3 -4 3
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 true 1 6001 -3000 -30 1 1 1 7 -9000 -1 -10000 -1 -1 -1 -1 3
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 true 1000 -1000 2000 -2000 3000 -3000 -4000 5000 -5000 6000 -6000 -7000 8000 -8001 9000 -9000 10000 -10000 -5000 -2000 -4000
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 true 1000 -3001 -1000 2000 -2000 3000 -3000 4000 -4000 5000 -5000 6000 -9 -6000 -7 -7000 8000 -8001 9000 -9000 10000 -10000
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 true -100 50 70 -80 90 -50 100 30 -90 80 -30 -10 -80 90
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 true 1 1 2 1 1 -8001 1 1 -1 -1 -10000 -1 -1 -3
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 true 1000 -1000 2000 -2000 3000 -3000 -4000 5000 -5000 6000 -6000 -7000 8000 -8001 9000 -9000 10000 -10000 -5000 -2000 -4000 2000
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 false 1 2 3 5 5 6 -7 -8 -9 -10 9000 -7
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 true 10 -5 -4 -1 0 -6 -9 2 2999 14 -1 14 -6 -6 0
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 false 10 -5 7 1000 -4 -1 0 -5 -9 3 14 3 3
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 true -1 0 1 0 -1 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 true 3 0 0 1 0 100 0 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 true -5 -4 -1 0 -6 -9 2 14 8000 14 -6 -6 0 -6
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 true 1 1 -79 1 -9000 1 1 1 1 -1 -1 -1 -1 0 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 true -100 50 70 -80 90 -50 30 -90 -70 7 -10 -80 90 -80
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 false 7 -8 -4 -1 0 -6 3 14 2 -1 -8
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 true 0 -3001 0 100 0 101 0 0 0
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 false 7 3 -4 -2 0 -9 3 14 7
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
  check 950 true -100 50 5 -50 70 -80 90 -50 8000 30 -90 -70 80 101 10 -80 90
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 951 false 1 2 3 4 5 -6000 -7 -8 -9 -10 -11 -12
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 true 1 6001 1 2 1 1 1 1 7 -9000 -1 -10000 -1 -1 -1 -1 3 -10000
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 true -100 -81 50 -50 51 -80 90 -50 100 30 -90 -70 80 -30 -10
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 true 0 0 0 0 0 0 0 2 -1 -1
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 false 1 3 3 4 5 6 -7 -8 -9 -10 -12 -12 5
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 true 1000 -1000 2000 -2000 3000 -3000 -4000 5000 -5000 6000 -6000 8001 -6001 7000 -7000 8000 -8000 9000 -9000 11 -10000 -5000
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 false 10 -5 7 3 -4 -1 0 -5 -9 3 14 3 -1 10
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 false -12 -5 7 3 -4 -9 3
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 true -100 50 70 -80 90 -50 100 -90 -70 71 -91 -30 -10 10 -80 90
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 true 1 1 -82 1 1 1 1 -1 -5000 -1 -1 -1 -1 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 true 0 1 -1 2 -2 3 -3 4 -4 5 -3 -5 -2
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 false 10 -5 -80 3 -4 -1 0 -5 -9 3 14 3 -4
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 true 3 -4 0 0 -9 3
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 true 1 1 1 1 1 1 1 -1 70 -1 -1 -1 -1 -1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 true 0 0 0 0 4000 7000 0 0
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 false 7 3 -4 -1 7 0 14
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 true -100 50 70 -80 90 -50 -7 -90 -70 80 -10 10 -80 90
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 true 0 0 0 1 0 -2 3000 0 14 0
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 true 0 0 1 0 100 0 0 0 0 0
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 true 1 1 1 1 1 1 1 -1 -1 -1 -1 0 -81 -1 -1 -1 1
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 true 10 -5 -4 -1 0 -6 -9 3 -50 3 0 3 3
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 true 10 90 -4 70 -8 -4 5 0 -6 -9 3 7000 14 0 0
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 true -2 -2 0 -1 2 -2 3 -3 4 -4 5 -5 -2 0
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 false 10 -5 3 -4 0 51 3 -30 -4 -30 -6
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 true 10 -5 -4 -1 0 -6 -9 2 2 14 -1 -6 -6 0
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 true 1 1 2 1 1 1 1 -1 -12 -1 -10000 -1 -1 -3 -3
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 true -100 50 70 -80 90 -80 -50 30 -90 -70 80 -30 10 -80 90
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 true 1 5 1 2 1 1 1 1 -1 -1 -1 0 -81 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 true 1 1 2 -5 -1 -2 -4 -5 6 7 8 9 -6 -4 -1
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 true 8 0 1 -1 2 -2 3 -3 5 -4 5 -5 1
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 true -100 50 70 -80 91 30 -50 100 -90 -70 80 -30 -10 10 -80 90
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 false 10 90 -4 7 -8 -4 -1 0 -6 -9 3 2 14 -1 -4 -4
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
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
