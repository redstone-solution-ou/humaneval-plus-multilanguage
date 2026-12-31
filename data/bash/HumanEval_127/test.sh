source ./solution.sh

# Usage: check CASE EXPECTED START1 END1 START2 END2
check() {
  local c=$1; shift
  local expected=$1; shift
  local actual
  actual=$(intersection "$@")
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: intersection %s: got %q, expected %q\n' "$c" "$*" "$actual" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'NO' 1 2 2 3
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'NO' -1 1 0 4
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'YES' -3 -1 -5 5
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'YES' -2 2 -4 0
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'NO' -11 2 -1 -1
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'NO' 1 2 3 5
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'NO' 1 2 1 2
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'NO' -2 -2 -3 -2
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'NO' 0 0 0 1
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'YES' 10 20 15 25
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'NO' -15 15 -10 10
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'NO' 0 5 6 10
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'YES' 5 10 1 7
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'NO' 11 11 11 11
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'YES' 1 5 3 7
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'NO' -6 -2 -1 1
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'YES' 7 13 10 23
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'YES' -10 0 -2 2
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'NO' -6 -2 -6 -2
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'NO' 6 6 6 6
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'NO' 0 1 0 0
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'NO' 3 7 3 7
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'YES' 7 12 10 23
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'NO' -6 -2 -1 0
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'NO' 1 5 1 5
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'NO' 5 6 5 6
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'NO' 5 5 5 5
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'NO' 0 0 0 0
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'NO' 3 13 3 13
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'NO' -2 -2 -2 -2
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'NO' 2 3 2 3
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'YES' 10 23 10 23
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'NO' -15 20 -15 20
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'NO' 10 20 10 20
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'YES' 5 11 1 7
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'YES' 7 12 7 12
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'YES' 5 10 -1 7
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'YES' 2 5 3 7
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'NO' 0 3 0 0
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'YES' 5 10 5 10
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'NO' -10 0 -10 0
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'NO' 2 2 2 2
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'NO' -15 12 -10 10
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'NO' -2 7 -2 7
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'NO' -15 15 -15 15
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'NO' -10 10 -10 10
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'NO' 11 15 11 15
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'NO' -15 6 -15 6
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'NO' -15 1 -15 1
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'NO' 12 12 12 12
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'YES' -10 1 -2 2
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'NO' 12 13 12 13
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'NO' 1 1 1 1
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'YES' 2 5 2 5
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'YES' -10 1 -10 1
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'NO' 7 13 9 10
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'YES' 10 15 10 15
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'NO' 6 10 6 10
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'YES' 1 6 3 7
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'NO' -10 -1 -10 -1
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'YES' 2 13 2 13
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'NO' 5 9 5 9
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'YES' 10 21 10 21
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'NO' 15 25 15 25
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'NO' 10 10 10 10
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'NO' -15 12 -15 12
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'YES' 7 13 3 10
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'NO' 1 5 -1 7
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'YES' -1 1 -1 1
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'YES' -7 -2 -7 -2
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'NO' 4 10 4 10
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'NO' -1 0 -1 0
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'NO' 9 23 9 23
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'NO' 0 5 9 10
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'YES' 2 7 2 7
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'NO' 6 7 6 7
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'NO' -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'NO' 23 23 23 23
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'NO' 9 9 9 9
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'NO' 1 7 1 7
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'NO' 10 11 10 11
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'NO' 7 13 7 13
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'YES' 0 5 0 5
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'YES' 0 2 0 2
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'NO' 8 8 8 8
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'NO' -15 10 -15 10
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'NO' -7 5 -7 5
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'NO' 5 10 -1 6
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'NO' 2 12 2 12
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'YES' -15 -10 -15 -10
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'YES' -7 4 -7 4
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'YES' -7 10 -7 10
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'NO' 19 23 19 23
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'NO' 0 1 0 1
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'NO' -10 10 -15 15
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'YES' 2 4 2 4
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'NO' -12 2 -12 2
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'NO' 9 10 9 10
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'NO' 15 15 -10 -10
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'NO' -15 9 -15 9
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'YES' 4 10 -1 7
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'NO' -11 10 -15 15
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'NO' -11 3 -11 3
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'YES' 1 12 1 12
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'NO' 5 23 5 23
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'YES' 1 6 1 6
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'YES' 0 5 3 10
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'NO' -10 10 -20 20
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'NO' -100 50 25 150
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'NO' -3 5 -9 -2
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'NO' -7 -5 0 5
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'NO' -1000 -999 -1000 -999
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'NO' 1000000000 1000000001 1000000001 1000000002
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'NO' -999999999 1000000000 -1000000000 1000000001
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'NO' 7 11 13 19
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'NO' 100000007 100000009 100000009 100000011
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'NO' -1000000000 1000000000 1 1000000001
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'NO' -100 50 -100 50
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'YES' -3 50 -3 50
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'NO' 50 50 50 50
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'NO' 1000000000 1000000002 1000000001 1000000002
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'NO' -10 1000000001 -10 1000000001
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'NO' 1000000001 1000000002 1000000000 1000000002
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'NO' 1000000001 1000000002 1000000001 1000000002
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'NO' -20 20 -10 10
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'NO' 1000000000 1000000001 1000000000 1000000001
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'NO' -4 -4 0 5
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'YES' 100000007 100000009 100000007 100000009
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'NO' 1000000000 1000000001 1000000001 1000000001
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'NO' -20 20 -20 20
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'NO' -999 -5 -999 -5
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'NO' -20 20 -4 10
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'YES' -100 49 -100 49
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'NO' -4 11 -4 11
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'NO' 1000000001 1000000001 1000000001 1000000001
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'NO' 0 1000000001 0 1000000001
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'NO' -1000000000 1000000000 -1000000000 1000000000
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'YES' 1000000000 1000000002 1000000000 1000000002
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'NO' -999 5 -999 5
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'NO' -999 -100 -999 -100
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'NO' -100 -100 -100 -100
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'NO' -999 -99 -999 -99
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'NO' 100000009 100000011 100000007 100000009
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'YES' -4 5 -9 -2
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'YES' -20 20 -4 9
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'NO' 26 150 26 150
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'NO' 19 19 19 19
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'NO' -999 0 -999 0
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'NO' 7 11 7 11
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'NO' -9 -9 -9 -9
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'NO' 9 11 13 19
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'NO' -4 -4 -4 -4
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'NO' -999 1 -999 1
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'YES' 9 11 9 11
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'NO' -999 9 -999 9
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'NO' 1000000000 1000000003 1000000001 1000000002
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'NO' -4 1000000000 -4 1000000000
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'NO' -1000000000 999999999 -1000000000 999999999
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'NO' -20 20 -4 5
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'NO' 26 27 26 27
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'NO' -100 11 -100 11
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'NO' -3 -3 -3 -3
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'NO' -1000 -5 -1000 -5
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'NO' -999 6 -999 6
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'NO' -999999999 1000000000 -999999999 1000000000
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'NO' -4 50 -4 50
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'NO' 999999999 999999999 999999999 999999999
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'YES' -9 10 -9 10
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'NO' -4 150 -4 150
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'NO' -4 5 -4 5
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'NO' -1001 -1000 -1001 -1000
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'NO' 49 1000000000 49 1000000000
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'NO' -1000 -1000 -1000 -1000
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'NO' -20 150 -20 150
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'NO' -1000 7 -1000 7
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'NO' -1001 -1001 -1001 -1001
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'NO' 25 25 25 25
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'NO' -999 -999 -1000 -999
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'NO' 13 100000009 13 100000009
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'NO' -1000 0 -1000 0
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'NO' -999 -999 -999 -999
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'YES' -999999999 20 -4 9
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'NO' -100 -99 -100 -99
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'NO' -10 50 -10 50
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'NO' -1000 -1 -1000 -1
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'NO' -999 25 -999 25
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'NO' 13 1000000000 1 1000000001
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'NO' 150 150 150 150
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'NO' 1000000002 1000000002 1000000002 1000000002
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'NO' -20 20 -4 -4
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'NO' -1000 -6 -1000 -6
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'NO' -1000 11 13 19
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'YES' 19 150 19 150
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'NO' -3 999999999 -3 999999999
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'NO' 26 151 26 151
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'NO' -3 51 -3 51
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'NO' -3 1000000000 -3 1000000000
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'NO' -4 0 -4 0
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'YES' -5 0 -5 0
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'NO' -4 10 -4 10
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'NO' 100000009 100000011 100000008 100000009
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'NO' -3 25 -3 25
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'NO' 49 49 49 49
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'NO' -99 -99 -99 -99
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'NO' -99 25 -99 25
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'NO' 100000009 100000011 100000008 100000008
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'NO' -6 999999999 -6 999999999
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'NO' 50 1000000001 50 1000000001
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'NO' 100000008 100000008 100000008 100000008
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'NO' 100000007 1000000000 100000007 1000000000
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'NO' 19 1000000000 19 1000000000
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'YES' -20 1 -4 10
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'YES' -3 0 -3 0
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'NO' 50 1000000002 50 1000000002
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'NO' 50 1000000000 50 1000000000
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'NO' 25 150 25 150
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'NO' -5 -5 -5 -5
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'NO' 25 1000000001 25 1000000001
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'YES' -4 13 -4 13
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'NO' 8 11 13 19
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'NO' -4 10 -20 20
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'NO' -3 100000009 -3 100000009
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'NO' 13 19 9 11
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'NO' -3 100000008 -3 100000008
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'NO' -20 1 -20 1
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'YES' -4 19 -4 19
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'YES' -7 5 0 5
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'YES' -4 9 -20 20
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'YES' 8 11 8 11
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'NO' -20 2 -4 10
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'NO' 0 1000000002 0 1000000002
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'NO' 11 1000000000 11 1000000000
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'NO' -1000 -99 -1000 -99
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'NO' 26 26 26 26
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'YES' 1000000000 1000000003 1000000000 1000000003
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'NO' 1000000000 1000000004 1000000000 1000000004
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'YES' 6 25 6 25
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'YES' -20 11 -20 11
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'NO' -11 10 -11 10
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'NO' 100000009 100000011 100000009 100000009
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'YES' 0 11 0 11
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'YES' 100000009 100000011 100000009 100000011
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'NO' 14 100000009 14 100000009
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'NO' -999 -101 -999 -101
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'NO' 100000008 100000009 100000008 100000009
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'NO' -10 151 -10 151
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'NO' -1001 -1 -1001 -1
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'NO' -11 1 -11 1
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'NO' -100 10 -100 10
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'NO' 149 150 149 150
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'NO' -4 6 -4 6
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'NO' -1000000000 -4 -1000000000 -4
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'NO' -10 -9 -10 -9
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'NO' -999 151 -999 151
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'NO' -100 -4 -100 -4
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'NO' 26 149 26 149
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'YES' -4 7 -4 7
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'NO' 13 1000000000 13 1000000000
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'NO' -2 10 -2 10
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'NO' 1000000000 1000000001 11 1000000001
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'NO' -9 1 -9 1
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'NO' -100 0 -100 0
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'NO' 1 1000000002 1 1000000002
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'YES' -7 -5 -7 -5
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'NO' 151 1000000001 151 1000000001
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'NO' -9 11 -9 11
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'NO' 100000009 100000009 100000009 100000009
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'NO' 13 19 13 19
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'NO' 11 50 11 50
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'NO' -1000 11 -1000 11
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'NO' -100 150 -100 150
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'NO' 1000000001 1000000001 1000000000 1000000001
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'NO' -7 -6 -7 -6
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'NO' 100000011 1000000002 100000011 1000000002
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'NO' 8 1000000004 8 1000000004
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'NO' -6 50 -6 50
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'NO' -1000 -2 -1000 -2
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'NO' -999999999 1 -999999999 1
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'NO' -19 150 -19 150
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'YES' -1002 -1000 -1002 -1000
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'NO' -9 1000000001 -9 1000000001
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'NO' -3 24 -3 24
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'YES' -2 51 -2 51
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'NO' -999999999 50 -999999999 50
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'NO' -998 0 -998 0
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'NO' 48 49 48 49
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'YES' 999999999 1000000002 999999999 1000000002
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'NO' 14 150 14 150
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'NO' 48 999999999 48 999999999
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'NO' 100000008 100000011 100000008 100000008
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'NO' -7 -3 -7 -3
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'NO' -1000000000 -998 -1000000000 -998
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'NO' -998 -100 -998 -100
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'NO' 27 1000000001 27 1000000001
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'NO' 999999999 1000000000 999999999 1000000000
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'YES' -10 9 -10 9
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'YES' 13 20 13 20
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'YES' -4 27 -4 27
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'NO' 11 1000000000 -1000000000 1000000001
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'NO' -1 51 -1 51
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'NO' 5 100000011 5 100000011
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'YES' 27 50 27 50
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'NO' -20 1000000000 -20 1000000000
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'NO' -1 11 -1 11
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'NO' -20 1 -4 -4
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'NO' 5 1000000002 5 1000000002
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'NO' -999999999 51 -999999999 51
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'NO' 100000010 100000011 100000010 100000011
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'NO' -3 100000008 -9 -2
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'NO' 999999998 1000000002 999999998 1000000002
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'YES' -19 0 -19 0
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'YES' -999 -2 -999 -2
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'YES' 14 19 14 19
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'YES' -2 11 -2 11
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'NO' -999 -1 -999 -1
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'NO' -4 28 -4 28
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'NO' -6 -6 -6 -6
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'NO' -7 -4 0 5
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'NO' -999999999 0 -999999999 0
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'YES' -99 10 -99 10
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'NO' -3 2 -9 -2
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'YES' 10 13 10 13
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'NO' -1000000000 1000000001 -1000000000 1000000001
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'NO' -5 9 -5 9
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'NO' 0 6 0 6
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'NO' 1000000000 1000000000 1000000000 1000000000
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'YES' -21 2 -21 2
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'NO' -4 100000007 -4 100000007
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'NO' 13 149 13 149
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'YES' -7 -4 -6 5
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'NO' 20 150 20 150
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'NO' -5 10 -5 10
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'NO' -999999999 20 -999999999 20
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'NO' 19 151 19 151
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'NO' 48 48 48 48
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'YES' -21 50 -21 50
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'NO' -20 2 -4 -4
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'NO' 100000011 100000011 100000011 100000011
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'NO' -11 -10 -11 -10
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'YES' 10 27 10 27
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'YES' -4 10 -20 9
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'NO' -998 1 -998 1
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'NO' -998 -5 -998 -5
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'NO' -999999998 -999999998 -999999998 -999999998
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'NO' -999 24 -999 24
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'NO' -21 20 -4 10
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'NO' -1001 7 -1001 7
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'NO' -10 -5 -3 -1
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'NO' -10 -5 -3 0
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'NO' -1 0 0 1
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'NO' 0 1 2 3
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'NO' 0 0 1 1
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'YES' 1 6 4 10
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'NO' 0 4 -3 -1
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'YES' -10 7 -20 20
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'YES' -8 -5 -8 -5
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'NO' -999999999 1000000001 1000000001 1000000002
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'NO' -1000 7 -20 20
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'NO' -1 5 -1 5
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'YES' -1001 -999 -1001 -999
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'NO' -8 -7 -8 -7
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'NO' -19 20 -19 20
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'YES' -8 -6 -8 -6
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'NO' -1001 100000009 -1001 100000009
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'YES' -1 150 -1 150
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'YES' -10 -8 -10 -8
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'NO' -1000 1000000001 -1000 1000000001
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'NO' -1001 100000010 -1001 100000010
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'NO' -999 1000000000 1 1000000001
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'YES' -6 25 -6 25
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'NO' -1000000000 100000010 -1000000000 100000010
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'NO' 13 13 13 13
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'NO' -6 19 -6 19
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'NO' -1 1000000002 -1 1000000002
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'NO' -7 149 -7 149
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'NO' -999999999 1000000000 -8 1000000001
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'NO' -100 50 25 151
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'NO' 25 151 25 151
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'NO' -99 50 25 150
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'NO' 151 151 151 151
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'NO' -8 1000000002 -8 1000000002
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'NO' -9 25 -9 25
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'NO' -1 50 -1 50
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'NO' -999 1000000000 1000000000 1000000001
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'NO' 1 1000000001 1 1000000001
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'NO' 100000007 100000007 100000007 100000007
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'NO' 1 26 1 26
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'YES' -10 7 -10 7
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'NO' -19 -19 -19 -19
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'NO' -999 1000000000 -999 1000000000
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'NO' -19 149 -19 149
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'NO' 100000011 1000000003 100000011 1000000003
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'NO' -19 25 -19 25
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'YES' -999 20 -999 20
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'NO' 1000000001 1000000002 -999999999 1000000001
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'NO' 23 151 23 151
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'NO' 12 100000007 12 100000007
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'NO' -999999999 1000000000 -8 -8
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'NO' 7 1000000000 7 1000000000
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'NO' -8 1000000001 -999999999 1000000000
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'NO' 0 5 -7 -5
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'NO' -5 19 -5 19
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'NO' -19 26 -19 26
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'NO' -1001 1000000002 -1001 1000000002
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'NO' 11 100000007 11 100000007
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'YES' 13 50 13 50
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'NO' 149 149 149 149
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'NO' -20 26 -20 26
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'YES' -9 -2 -9 -2
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'NO' 11 151 11 151
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'NO' -10 11 -10 11
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'NO' -9 24 -9 24
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'NO' 7 7 7 7
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'YES' 0 100000007 0 100000007
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'NO' -999999999 11 -999999999 11
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'NO' -1002 -1001 -1002 -1001
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'NO' -3 5 -3 5
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'NO' -10 -10 -10 -10
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'NO' 151 152 151 152
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'NO' -7 151 -7 151
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'NO' 100000006 100000007 100000006 100000007
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'NO' -999999999 1000000001 -999999999 1000000001
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'NO' -2 1000000002 -2 1000000002
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'NO' 8 1000000000 8 1000000000
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'NO' -2 151 -2 151
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'NO' -8 -8 -8 -8
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'NO' -1000000001 1000000000 1 1000000001
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'NO' 100000010 1000000002 100000010 1000000002
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'NO' 12 50 12 50
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'NO' 100000009 1000000002 -999999999 1000000001
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'YES' -11 -8 -11 -8
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'NO' 12 100000006 12 100000006
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'NO' 12 20 12 20
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'NO' 1000000000 1000000002 -999999999 1000000001
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'NO' -20 10 -20 10
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'YES' -1000000001 20 -1000000001 20
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'NO' 11 1000000001 11 1000000001
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'NO' 1000000001 1000000002 1000000000 1000000001
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'NO' 1000000002 1000000002 1000000000 1000000001
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'NO' 20 20 20 20
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'NO' -11 -7 -11 -7
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'NO' -8 1000000000 -999999999 1000000000
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'YES' -1000000001 100000008 -1000000001 100000008
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'NO' -8 100000011 -8 100000011
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'NO' -10 8 -10 8
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'NO' -5 -1 -5 -1
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'NO' -9 1000000001 1000000001 1000000002
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'NO' -1000000000 20 -1000000000 20
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'NO' 13 14 13 14
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'NO' -999999999 1000000001 1000000000 1000000002
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'NO' -8 7 -8 7
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'YES' 12 14 12 14
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'NO' -1001 100000011 -1001 100000011
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'NO' 150 1000000002 150 1000000002
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'NO' -2 150 -2 150
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'NO' 100000007 100000011 100000007 100000011
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'NO' -2 19 -2 19
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'NO' -1000000000 -1001 -1000000000 -1001
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'NO' 23 50 23 50
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'NO' -1002 -1002 -1002 -1002
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'NO' 24 150 24 150
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'NO' 999999999 1000000000 -8 1000000001
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'NO' -11 1000000000 -8 -8
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'NO' -9 12 -9 12
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'NO' -1003 -1002 -1003 -1002
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'YES' -8 1000000001 -8 1000000001
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'NO' -11 19 -11 19
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'NO' -1000000000 1000000000 -999999999 -20
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'NO' 14 149 14 149
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'YES' 12 19 12 19
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'YES' 100000010 100000012 100000010 100000012
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'YES' 100000009 100000012 100000009 100000012
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'NO' 149 100000008 149 100000008
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'NO' 11 1000000002 11 1000000002
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'NO' 11 23 11 23
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'NO' 14 100000010 14 100000010
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'NO' 20 21 20 21
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'NO' 150 100000008 150 100000008
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'NO' 11 12 11 12
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'NO' 151 100000008 151 100000008
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'NO' 100000010 1000000003 100000010 1000000003
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'NO' -8 25 -8 25
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'NO' -7 -7 -7 -7
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'NO' -8 1000000001 1000000000 1000000000
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'NO' -6 27 -6 27
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'NO' -999 -11 -999 -11
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'NO' 26 100000007 26 100000007
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'NO' -20 50 -20 50
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'YES' -7 1000000002 -7 1000000002
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'NO' -1000 1000000000 -1000 1000000000
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'NO' -1000 -999 -999 -999
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'YES' -9 1000000001 -999999999 1000000000
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'NO' -1000 100000009 -1000 100000009
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'NO' -999 26 -999 26
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'NO' -1 19 -1 19
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'NO' -6 18 -6 18
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'NO' -8 -8 -999999999 1000000000
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'NO' -7 100000007 -7 100000007
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'NO' -999999999 1000000001 13 1000000002
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'NO' 24 24 24 24
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'NO' -999 1000000000 0 1000000001
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'NO' -11 1000000002 -11 1000000002
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'NO' 18 18 18 18
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'NO' 8 50 8 50
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'NO' -6 -5 -6 -5
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'NO' -8 1000000001 999999999 1000000000
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'NO' -10 10 -20 0
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'YES' 50 151 50 151
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'YES' -11 20 -11 20
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'YES' 10 149 10 149
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'NO' -20 1000000002 -20 1000000002
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'NO' -100 100000009 -100 100000009
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'NO' -999 100000011 -999 100000011
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'NO' -1000 12 -1000 12
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'YES' 50 100000009 50 100000009
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'YES' -5 14 -5 14
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'NO' -6 149 -6 149
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'NO' 27 149 27 149
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'NO' 150 1000000000 150 1000000000
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'NO' -2 12 -2 12
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'YES' -1000 151 -1000 151
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'YES' -5 1000000002 -5 1000000002
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'NO' 1000000001 1000000002 -999999999 999999999
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'NO' -1000000000 -999999999 -1000000000 -999999999
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'NO' -1000000001 13 -1000000001 13
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'NO' -7 11 -7 11
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'NO' -6 147 -6 147
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'NO' -100 149 -100 149
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'NO' -1000000001 -3 -1000000001 -3
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'NO' -2 1000000001 -2 1000000001
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'NO' -1003 -7 -1003 -7
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'NO' -1000000000 1000000001 -999999999 1000000000
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'NO' -19 13 -19 13
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'NO' -8 1000000000 -8 1000000000
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'YES' -8 11 -8 11
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'NO' -999 -998 -999 -998
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'YES' -1002 -5 -1002 -5
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'NO' -11 -11 -11 -11
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'NO' -999 100000007 -999 100000007
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'NO' 49 151 49 151
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'NO' -1000000000 100000011 -1000000000 100000011
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'NO' -1000000000 100000008 -1000000000 100000008
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'NO' 14 14 14 14
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'NO' -8 1000000001 -1000000000 1000000000
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'YES' -9 1000000000 -9 1000000000
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'YES' 11 22 11 22
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'NO' -9 -8 -9 -8
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'NO' 14 50 14 50
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'NO' -1000000001 1000000000 -1000000001 1000000000
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'NO' 100000007 1000000002 100000007 1000000002
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'NO' 50 149 50 149
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'YES' -2 21 -2 21
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'YES' 14 151 14 151
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'YES' -1000 -998 -1000 -998
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'NO' -1000000000 1000000000 1 21
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'NO' -3 18 -3 18
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'NO' -999999998 1000000000 -8 1000000001
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'NO' -3 21 -3 21
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'NO' -999999999 19 -999999999 19
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'NO' 25 100000007 25 100000007
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'NO' -999 21 -999 21
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'NO' 4 5 4 5
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'YES' 6 8 6 8
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'NO' 49 1000000001 49 1000000001
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'NO' 100000009 1000000002 -999999999 1000000002
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'NO' -998 -998 -998 -998
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'NO' -1001 19 -1001 19
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'NO' -1003 1000000001 -1003 1000000001
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'NO' -999 19 -999 19
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'NO' 100000009 1000000001 100000009 1000000001
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'NO' -19 49 -19 49
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'NO' 21 21 21 21
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'NO' -999999999 1000000002 -999999999 1000000002
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'NO' -1 151 -1 151
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'YES' 4 1000000001 999999999 1000000001
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'NO' -999999998 -7 -999999998 -7
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'NO' -1000000001 1000000000 0 1000000001
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'NO' -6 150 -6 150
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'NO' -1000000000 -1000000000 -1000000000 -1000000000
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'NO' -1000 26 -1000 26
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'NO' -99 -1 -99 -1
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'NO' -9 100000012 -9 100000012
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'NO' -11 27 -11 27
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'YES' 21 23 21 23
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'NO' 15 100000010 15 100000010
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'NO' 20 1000000002 20 1000000002
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'NO' -999 153 -999 153
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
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
echo OK
