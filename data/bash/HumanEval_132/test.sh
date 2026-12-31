source ./solution.sh

# check CASE STRING EXPECTED   (EXPECTED is true or false)
check() {
  local c=$1; shift
  local input=$1 expected=$2 got status
  ( is_nested "$input" ) >/dev/null
  status=$?
  case $status in
    0) got=true ;;
    1) got=false ;;
    *) got="exit status $status" ;;
  esac
  if [[ $got != "$expected" ]]; then
    printf 'case %s: got %s, expected %s\n' "$c" "$got" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'[[]]' true
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'[]]]]]]][[[[[]' false
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'[][]' false
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'[]' false
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'[]]]]]]]]]]' false
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'[][][[]]' true
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'[[]' false
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'[]]' false
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'[[]][[' true
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'[[][]]' true
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'' false
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'[[[[[[[[' false
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $']]]]]]]]' false
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'[[]][]' true
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'[[]]]' true
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'[]][[]' false
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'[][][]' true
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'[[][][' true
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'[[[][]]]' true
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'[][][][[][]][]' true
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'][[][][' true
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'[[[[[[]]]]]]' true
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'[[][[][' true
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'][]][[]' false
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'[[[[][]]]][]' true
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'[[[[][]]]]][]' true
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'][]][][]][[][]' true
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $']][[][[[]]]][' true
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $']][[][[]]]][' true
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'[[[][]][[][][]]]]][]' true
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $']][[][[]]]][[[[[[][]]]]][][]]]][][' true
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'[[[]]]' true
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'[[[[[[]]]]]]][[][[]]]][[[[[[][]]]]][][]]]][][]' true
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'][]][[[]]' true
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'][]][]' false
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'][][][' false
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'][]][[[]' false
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'][]][[[][]]]]]][[][[]]]][[[[[[][]]]]][][]]]][][' true
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'[[[[[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'[[]]]]]]][]' true
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'[[[]]]][]][][]][[][]]' true
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'][][]][[[]]][[[]' true
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'][]]][[][]' true
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'[[[[[[]]]]]]][[][[]]]][[[[[[][]]]]][][]]]][][' true
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'][][[[]' false
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'][][][][]][[][]' true
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'][][][[[]' true
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'[[]]]]][[][[]]]][' true
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $']]' false
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'[[]]]]]]][[[]]]][]][][]][[][]][]]' true
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'[[[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'[[[[[[]]]]][]]]' true
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'[[]]]]]][]' true
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'[][][][][][]' true
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'][][][][][][][]][[[]' true
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'[[]]]]][[][[]]]][[' true
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'[[[[[][]]]]]]' true
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'[][][][][]][[[]]][][]' true
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'[][][][][]][]][]][][]][[][]' true
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $']][[][[[]][' true
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'[[[[][]]]][][[[[[[]]]]]]][[][[]]]][[[[[[][]]]]][][]]]][][[[][' true
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'[[[[[[]]]]]]][[][[]]]]][' true
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'][][[][[[[[[[[[][]][[[]]]]]]]]][[][[]]]][[[[]]][][]' true
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'][[[[[[]]]]][]]][][[[]' true
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $']][[][[]' true
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'[[[[][]]]][][[[[[[]]]]]]][[][[]]]][[[[[[][]]]]][][]]][][[[]][]][][]][[][][' true
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'[[[[][]]]][][[[[[[]]]]]]][[][[]]]][[[[[[][]]]]][][]]]][][[[][[[]]]]][[][[]]]][' true
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'][]]][][][]' true
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'[[[][[][' true
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'][][][][[[[]]]]][[][]' true
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'[[]]]]][[' true
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'[[]]]]]][][][][[[[]]]]][[][][[][[]]]][' true
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'][]][[[][]]]]]][[][[]]]][[[[[[][]]]]][][]]]][][[[[[][]]]]][]' true
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'[][][][][][[]' true
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'[[[[[[]]][[[[[[]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'[[]]]]]]]][]' true
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'[][[]]]]]][]][[][[[[[[]]][[[[[[]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'[[[[[][]]]]][]' true
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $']]]' false
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'[[[[[[]]]]]][]][[[]][]]]][][]' true
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'[[[[[[]]]][[[][]][[][][]]]]][]]][[][[]' true
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'][]]][[]][]' true
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'][][[][[[[[[[[[][]][][[]]]]]]]]][[][[]]]][[[[]]][[][]' true
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $']][[][[]]]][[[[[[][]]]]]]]][]][]]]][][' true
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'][[[[[[]]]]]][]][[[]][]]]][][]]' true
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'[[]]]]][[][[[[[[][]]]][]]]]][' true
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'[[]]]]][[][[]]]][[[' true
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'][]][[][[[[[[[[[][]][[[]]]]]]]]][[][[]]]][[[[]]][][]' true
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'][[][' false
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $']][[][[]]]]][[[[[[][]]]]][][]]]][][' true
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'[[]]]]][][[[' true
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'][]][[[][]]]]]][[][[]]]][[[[[[][]]]]][][]]]][][[[[[][]]]]]][]' true
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $']]][[][[]' true
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'[]]]]][]' false
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'[[[[[[]]]]][]]' true
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'[[[[][]]]][][[[[[[]]]]]]][[][[]]]][[[[[[][]]]]][][]]]][][[[[][[[]][]]][[][[]]]][' true
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'[[[[]]]]]][][][][[[[]]]]][[][][[][[]]]][]]]]]]][]' true
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'[[[[][]]]][][[[[[[]]]]]]][[][[[[[[[][][][[[]]]]][[[][]][[][][]]]]][]]][[][[][]]]][[[[[[][]]]]][][]]]][][[[][[[]]]]][[][[]]]][' true
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'[[]]]]][[][[][[[[][]]]][][[[[[[]]]]]]][[][[[[[[[][][][[[]]]]][[[][]][[][][]]]]][]]][[][[][]]]][[[[[[][]]]]][][]]]][][[[][[[]]]]][[][[]]]][]]][' true
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'[[[[]]]]]][][][][[[[]]]]][[][][[][[]]]][[][[][' true
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'[[]]]][[]][[[]]' true
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'][][][][][][][]][[][]' true
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'[[[]]]]]]]][][[[]]]]]][][][][[[[]]]]][[][][[][[]]]]][]][[[]][][[[]][' true
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'][]][[[][]]]]]][[][[]]]][[[[[[]][]]]]][][]]]][][[[[[][]]]]]][]' true
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'[[[]]]]]]]][][[[]]]]]][][][][[[[]]]]]][[][][[][[]]]]][]][[[]][][[[]][' true
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'][][[][[[]]]]]]]][][[[[[[[[][]][][[]]]]]]]]][[][[]]]][[[[]]][[][]' true
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'[][][][][]' true
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'][][[][[[]]]]]]]]][][[[[[[[[][]][][[]]]]]]]]][[][[]]]][[[[]]][[][]' true
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'[[[[]]]]]][][][[][[[[]]]]][[][][[[][[]]]][]]]]]]][]' true
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $']][[][][][][][[][][[]]]][' true
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'[[[[]]]]]]][[[]]]][]][][]][[][]][]][[[[]]]]][]]]' true
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'[[[[[[]]]]]][[][][]][[[]][]]]][][[]' true
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'[[]]]][[[[[]' true
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'[[[[]]][]' true
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'[[[[]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'[[]][[[]][][]]' true
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'][[[' false
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'[[[[]]]][][][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'[][[[[[[]]]][[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'[[][]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'[[[[[[[[[[[[[]]]]]]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $']][[[' false
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'[[[[][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'[[[[[][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'[[]]]][[[[[[][[[[[][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'[[[[]][[[]]][]' true
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $']' false
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'[[][[]]]][][][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'[][]]]' true
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'[[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'[[]]]][[[[[[]' true
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'[[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'[[[[' false
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'[[[[[][[][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'[[][[]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'[[[[][[[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'[[[][[]]]][][][][[][]]][[[][]]][[]]][[[]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'][[' false
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'[[[][]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'[[]][[[]][][[[][[]][[[[[]]][' true
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'[[[[]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'[[[][]][[[[][[[[[]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'[[]][[[[]][][]]' true
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'[[]]][][[[[[[]][][][[]]][[][]][[[[[]]]][][][[]]][[[[[]' true
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'][[[[[[]][[[]]][]' true
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'[[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'][][[][]][[[[[]]][[' true
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'[[[[[][[][[[]]][]' true
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]]' true
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'[[[[[][[[[[[][[][[[][]]][][[[]]][' true
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'[[]]]][[[][[[[[[]' true
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'][[[[[[]]][[[][[[]]][]' true
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'[[][]][[[[[][]]' true
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $']][[[[[[]][[[]]][]' true
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'][[[[]]]][][][][[][]]][[[][]][[]]]]' true
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'[[]]][][[[[[[]][][][[]]][[][]][[[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[[[[]]]][][][[]]][[[[[]' true
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'[[]]][[[[[[[[[[[[[]][[]][[[]][][[[][[]][[[[[]]][[[[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[][]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]]][][[[]]][' true
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'[[[[]]][][[[[]][[[]]][]' true
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]]]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'[][[[[[[]]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]]' true
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'[[]][[[[]][[]]][][[[[[[]][][][[]]][[][]][[[[[]]]][][][[]]][[[[[][][]]' true
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $']][[[[' false
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'[[]][][[]][][]]' true
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $']][[[[[' false
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[]]]]]]]][][[]]]]]]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'][]][[[' false
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'[[[[]]]][[[[[[][[][[[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'][][' false
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'[[][]][[[[[]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'[[]][[[[][]]' true
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'[[[[]]]][][]]][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'[[][]][[[[[]]][[[][]][[[[][[[[[]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'[[]][[[[][]]]' true
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'[][[[[[[[]]]][[[][[[[[[][]]]][[]]][[][]][[[[[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'[[][]][[[[[[[]]]][[[[[[][[[[[][[[[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'[[[[]]]][][][][[][]]][[[][]][[[[[][[[[[]]]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'[]][]]]' true
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'[][][[[[][[[[[[]]]][[[' true
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'[][[[[[[[]]]][[[][[[[[[][]]]][[]]][[][]][[[[[]]]]][[[]]]]][[]]' true
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'[[][]][[[[[[[]]]][[[[[[][[[[[][[[[[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'[][[[[[[]][][[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]]][[]]][[][]][[[[[]]]][][][[[]]' true
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'[[[[]][[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]][]]]]' true
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'[[][]][[[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'[[[[]][[[[]]][]' true
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'[[[[[][[[[[[]' true
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'[[[[[][[[[[[]]][][[[[]][[[]]][]][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'[][[[[[[[]]]][[[][[[[[[][]]]][[]]][[][]][[[[[]][]]][[[]]]]][[]]' true
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'[[[[[][[][[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]]]]]][][[]]]]]]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'[[]][[[[]][[]]]][][[[[[[]][][][[]]][[][]][[[[[]]]][][][[]]][[[[[][][]]' true
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'[[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]][[[[[][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'[[]]]][[[[[[[][[[[[][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'][' false
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'[[]][[[][[]]]][][][][[][]]][[[][]]][[]]][[[]][[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'[[[[][[[[]]]][][]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'[[][[][][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[][[]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]]][][[[]]][' true
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'][[][]][[[[[]]][[[[[]]]][[[[' true
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'[][[[[[[]]]][[]]]][[][][[]]' true
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'[[[[]]]][[[][[[][[][[[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'[[]][[[[]][[]]][][[[[[[]][][][[]]][[][]][[[[[]]]][[][][[]]][[[[[][][]]' true
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'[[[[[[[]][[[[[[[[[[[]]]]][[[]]]]]]][[[[][[]]]]]]]][][[]]]]]]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'[[]]][[[[[[[[[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'[[[[[[[]][[[[[[[][[]]]]]]]][][[]]]]]]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][][[[[]]][[]]' true
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'][[[][]][[[[[][]]' true
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'[[[[][[][]][[[[[]]][[[[[]]]][[[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'[[[][]][[[[[][]]' true
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'[[[[[][[][[[[][[[[[[]]]][[]]][[[[[[][[[[[[]]][][[[[]][[[]]][]][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]][][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'[[[[[][[][[[][[]]]][][][][[][]]][[[][]]][[]]][[[]][[[]]]][[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'[[]]][[[[[[[[[[[[[]][[]][[[]][][[[][[]]' true
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'[[[[[][[[[[]]' true
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'[[]][][[]][][]]][[[[[[]][[[]]][]' true
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'[[[]][[[[]][][]][[[]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'[[[[[][][[[[]]' true
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[[][]][[]]][[[]][[[]]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[[' true
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'[[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][]][]]][[][]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'][[[[]][][[]][][]][[[[]]][[[][[[]]][]' true
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[]]][[[[[[[[[[[[[]][[]][[[]][][[[][[]][[[[[]]][[[[[]]]]]]][[[]][[]]]]]][][][][[][]]][[[][]][[][[[[][[[[[]]]]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'[[][]][[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]]]]]][][[]]]]]]]]]]]]][[[]]]' true
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'[[]]]][[[[[[][][[[[[][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'[[[[]' false
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $']][[[][]][[[[[][[[[[[][[[[[[]]][' true
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'[][][[[[[][[]]]][][][][[][]]][[[][]][[]]][][[[[[[]]]][[[' true
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'[[[[][]][[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'[[]][[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[[[[[][[[[[[][[][[[][]]][][[[]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'][[[[[[]][[[[]]][][[[[][]][[[[][[[[[]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'[[[[]][[[[]]' true
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'[[]][[[]][][[[][[]][[[[[]]]][' true
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]][[[[][]][[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'[[[[]][[[]][[[[]]][]][]' true
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'[[[[[][[][[]]' true
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'[][[[][]][[[[[][][][[[[][[[[[[]' true
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'[[][[][][[[[]' true
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'[][[[[[[[]]]][[[][[[[[[][]]]][[]]][[][]][[[[[]]]][]]]' true
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[[[][]][[]]][[[]][[[]]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'[[[[]]][][[[][]][[[[][[[[[]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'[[[][[[[]]]][][][][[][]]][[[][]][[]]]][]][[[[]]' true
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'[[[[[[[[]]]][][][][[][]]][[[][]][[]]]]][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[][[[[[[]][[[]]][][[' true
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'[[][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]]' true
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'[[][[]]]][[[[[][][[]]]' true
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'][[][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]]' true
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $']][[[[[[' false
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $']][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][' true
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'[[][[]]]][[[[[][][[]][[][[][][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'[[][][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[]][[[[[]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $']][[[][]][[[][[[]][][[]][][]][][[[[[[][[[[[[]]][' true
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'[][]]]]' true
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[[][]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'[[[][][[[[]' true
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'][[[[[][]]' true
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'[[[][]][[[[][[[[[]]]][[[[[]][[[]]]][[[[]]]' true
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'[[][[]]]][[[[[][][[]][[][][][[][[[[][]]]]' true
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[][]][[[[[][][][[[[][[[[[[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]]]]]][' true
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]][][[[][]][[[[[][][][[[[][[[[[[]' true
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'[[]][[[]]][[[[[]]][' true
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'[[[[[][]][[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[]]][][[[][]][[[[][[[[[]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'[[[[[[[[]]]][][][][[][]]][[[][]][[][]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'[[[[][[[' false
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'[[]][[[[]][[]]][][[[[[[]][][][[]]][[][]][[[[[]]]][[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]][][][[]]][[[[[][][]]' true
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][][[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][]][]]][[][]][[[]]]][[[[[]]][[]]' true
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[][[]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[[[[[]]]]][[[][]][[]]]][][[[]]][' true
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'[][[[[[[]][][][[]]][[][]][[[[[]][[[[]][[[]][[[[]]][]][]]][][][[][][[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][]][]]][[][]][[[]]]][[[[[]]][[]]' true
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]' true
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'[][[[[[[]]]]][[]]][[][]][[[[[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'[][[[[[[]][][[][[[[[[]][][][[]]][[][]]]]]][][][[[]]' true
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'[[]][[[][][]]' true
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'[[[[[][[[[[[]]' true
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]][[[[[][[[[[][[][]][[[[[]]]]]]' true
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'[[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]]][]]' true
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'[[[[]][[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][]][][[[][]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'[[[[]]]][][][][[][]]][[[][]]]][[[[[[[[][[[[[]]]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $']]][[[' false
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'[[[[][][[[[]' true
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'][[[[]]]][][]][][[][]][[[][[]]]][][][][[][]]][[[[[][]][[]]][[[]][[[]]]][[]]][[][]][[[[[]]][[[[[]]]][[[[' true
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'][[[[[[]][[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[][[[[[[]][[[]]][][[[[]]][]' true
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'[[][][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]]][[]]]][[[[[[]][[[[[]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'[[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][]][][[[][]]][[[][]][[]]][[]]]][[[[[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'[[]][[[][[]]]][][][][[][]][[[[]]]][][][][[][]]][[[][]][[]]]]]][[[][]]][[]]][[[]][[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $']][[[[]]]][][][][[][]]][[]]' true
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'[[[][]][[[[][[[[[]]]][[[[[[[[[]]]][][][][[][]]][[[][]][[][]]][[[[[]]][[[[]]]' true
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'[[[][]][[[][][[[[[]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]][[[[[[][[[[[[]]]]][[]]][[][]][[[[[]]]][][][[]]][[[[[][[][]][[[[[]]]]]]' true
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'[[[[[][[[[[[][[][[[[][]][[[[]]]][][][][[][[]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[[[[[]]]]][[[][]][[]]]][][[[]]][' true
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'[[]]]][[[[[[][][[[[[[][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'[[[[[[[[[]]]][][][][[][]]][[[][]][[][]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'][[[][[]]]][][][][[][]]][[[][]]][[]]][[[]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'[[]]][][[[[[[]][][][[]]][[[[]]][[[[[[[[[[[[]]]][]][[[[[[][[[[]]]][][][][[][]]][[[][]][][]]]][[][]]][[[][]][[]]][[]]]][[[[[[[[[]]]][][][[]]][[[[[]' true
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'[[][[][][[[[[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][][[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][]][]]][[][]][[[]]]][[[[[]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'[[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[[]]]]][]]' true
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $']]][' false
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'][[[[[[][[[][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]][[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[[][]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'[[]][][[]][]][]]][[[[[[]][[[]]][]' true
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[[]]]]]]][[[[[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'[][[[[[[]][][][[]]][[][]][[[[[]]]][][[][[][]][[[[[[]]][[]][][[[][]][[[[[[[[][[[[[[]]]][][][][[[[][[[[[[]' true
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $']][[[[[[[' false
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'[[[[][]][[[[[][]]' true
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'[[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]]]]]][][[]]]]]]]]]]]]]]]]][[[[[[]' true
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'[[[[][[[[]]]][][][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[][]][[]]]]]][][][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'[[]][[][]][][[[][[]][[[[[]]]][' true
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'[[[[]][[[]' true
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'[[[][]][[[][][[[[[[[][]][[[[[]]]]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'][[]][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]]' true
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'[[[[]][[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][][]]][[[]][[[]]]]][[[][]][[]]][]]]]' true
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'[[[[]][[[[]' true
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'[[]][[[[][]][[][][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[]][[[[[]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'[[[[[[[[[[[[[]]]]][[[]]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]][]]]][[[[][[[[[[]]]][[[[[][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'[[[[[[[]][[[[[[[][[]]]]]]]][[[[]][[[]][[[[]]][]][][][[]]]]]]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'[[[[[][]][[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[]]][][[[[[][[][[[]]]]][[[][]][[[[][[[[[]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'[[[[[[]]]][][][][[]][[[[]]]][][]][][[][]][[[][[]]]][][][][[][]]][[[[[][]][[]]][[[]][[[]]]][[]]][[][]][[[[[]]][[[[[]]]][[[[[]]][[[][[[[[[][[][[[]]]]]]][[]]]][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'[[]]][][[[[[[]][][][[]]][[][]][[[[][]]]][][][[]]][[[[[]' true
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'[]][[[[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'[[[[]]]]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]]][]]][[[[][]][[]]][[[]][[[]]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'[[]][[[]][[]]][' true
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'[[[[]]]][][][][[][][[[[[[]][][[][[[[[[]][][][[]]][[][]]]]]][][][[[]][]]][[[][]][[]]][[]][][[[][]][[[[[][][][[[[][[[[[[[[[[[[[]][[[[[[[[[[[[[]]]]][][[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]]]]]][' true
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'[[][[][][[[[[]' true
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'[][[[[[[]][]][[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]]][[]]][[][]][[[[[]]]][][][[[]]' true
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'[[[[[[[]][[[[[[[][[]]]]]]]][]][[]]]]]]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'[[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]]]]]][][[]]]]]]]]]]]]]]]]]][[[[[[]' true
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'[[[[][]][[[[[[][]]' true
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]]][]]][[[[][]][[]]][[[]][[[[[[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'[[[[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'[[[[[[[[[[[[[]]]]][[[]]]]][[[[[[[[[[][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[]]][[[[[[[[[[[[[]][[]][[[]][][[[][[]][[[[[]]][[[[[]]]]]]][[[]][[]]]]]][][][][[][]]][[[][]][[]][[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]][]]]][[[[][[[[[[]]]][[[[[][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'[[][]][[[[]]]' true
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'[[]][[[[][]][[][][[[[[[][[[[]]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[]][[[[[]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'[[[[]]]][][][][[][]]][[[][]][[]]][[][][[[[][[[[[[]]]][[[[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'[[[[[]][[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'[[][]][[[[[[[]]]][[[[[[][[[[[][[[[[[[[][[][[[]]]]][[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'[[[[[][[[[[[][[[][[[][]]][][[[]]][' true
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'[[[[[][]][[[][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]][[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[]]][][[[[[][[][[[]]]]][[[][]][[[[][[[[[]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'[[[[[]][[[[]]][[]][[][][[[[[[[[]]][][[[[[[]][][][[]]][[][]][[[[][]]]][][][[]]][[[[[][[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'[[[[[[[[[[]]]]][[[]]]]]]][[[[][[]]]]]]]][][[]]]]]]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'[[]][[[[]][]]' true
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'[[[[[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[[[][]][[]]][[[]][[[]]]][[]]][[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'[[[[[[[[]]]][][][][[][]]][[[][]][[]]]]][[[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[[]]]][][][][[][]]][[[][]][[]]]]][[[]][[[]]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[[[[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]]]]]][' true
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'[[][][][[[[]' true
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'][[[[]]]][][]][][[][]][[[][[]]]][][][][[][]]][[[[[][]][[]]][[[]][[[]]]][[]]][[][]][[[[[]]]][[[[[]]]][[[[' true
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'[[[[[[[[[]][[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]][[]]][[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]]]]]][][[]]]]]]]]]]]]]]]]]][[[[[[]' true
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'[[][]][[[[[][[[[[[]]]][[[[][[]]' true
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'[[[[][[[[]]]][][][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[][]][[]]]]]][][][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[[' true
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $']][[[[]]][]][' true
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $']][[[[[[]]]][[[[[]' true
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'[[][[][][[[[[]][[[[[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[[[][]][[]]][[[]][[[]]]][[]]][[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'[[[[]]]][][][][[][]]][[[][]]]][[[[[[[[[][[[[[]]]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]]]]]]]]]][][]]]' true
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'[[]][[[[]][[]]]][][[[[[[]][][][[]]][[][[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]]][]]][[[[][]][[]]][[[]][[[[[[[]]]]]]][[[[[]]]][][][[]]][[[[[][][]]' true
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'[[]]][][[[[[[]][][][[]]][[][]][[[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][]][][[]]][[[[[]' true
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[[[[[[[[][[][[[[][[]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]]]]]][' true
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $']][][[][]][[[[[]]][[' true
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'[][[[[[[]]]][[]]]][][[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]]][][[[][[[]][[[]]][]' true
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'[[[[][[[[]]]][][][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[][]][[]]]]]][][[[]]]][[[[[]][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[[' true
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'[[[[[][]][[[][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]][[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]][[[[[][[[[[][[][]][[[[[]]]]]][]]][][[[[[][[][[[]]]]][[[][]][[[[][[[[[]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'[[[][]][[[[[[[[[[]]]][][][[][[][]]][[[][]][[]]]]][[[[[]]]][[[][]]' true
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'[[[[[[[]][[[[[[[][[]]]]]]]][]][[]][[[][[[[]]]][][][][[][]]][[[][]][[]]]][]][[[[]]]]]]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'[]][]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'[[]][[[][[][][[[[][[[[[[]]]][[[][]]' true
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'[][[[[[[[]]]][[[][[[[[[][]]]][[]]][[][]][[[[[]]][]][[[]]]]][[]]' true
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[][[][[]]]][[[[[][][[]]][[[[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'[[[[[[[[[]]]][][][][[][]]][[[][[[][]][[[[][[[[[]]]][[[[[]][[[]]]][[[[]][][]][[][]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'[[[[]]]][][][][[][][' true
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'[[[]' false
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'][[[[[[][[[][[][][[[[]][[[[]][[]]]][][[[[[[]][][][[]]][[][]][[[[[]]]][][][[]]][[[[[][][]]]][[[]]][[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[[][]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'[[[[]]][][[[][]][[[[][[[[[]]]][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'[[[[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[]]]][][][[]][][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'[[[[]]]][][[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[[][][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]]][[]]]][[[[[[]][[[[[]]][[[[[]]][][[[[[[]]]][[[[[][[[[[][[][]][[[[[]]]]]]][[]]][[[]][[[]]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'[[[[]]]][[[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]][[[[][[][[[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'[[[[]][[[[]][]]' true
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]][[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[[[[[[[[][[][[[[][[]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]][[[[]][[[]]][]]]]][' true
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'[[[[[[[[[[[[[]]]]][[]][[[][[]]]][][][][[][]]][[[][]]][[]]][[[]][[[]]]]]]]]]]][[[[][[[[[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'[[[[][[[[]]]][][[][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'[[[[]]][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[]][[[][][]]]]][[[]][[[]]]][][[[][]][[[[[][][][[[[][[[[[[]][[[][]][[]]]][][[[]]][' true
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'[[][]][[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]][[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]]]]]]][][[]]]]]]]]]]]]][[[]]]' true
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'[[]]][][[[[[[]][][][[]]][[][]][[[[[[][[[[]][]]][[[[[]' true
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'[[]]][[[[[[[[[[[[[[[[]]]][][]]][][[][]]][[[][]][[]]]]]][]' true
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'[][[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]][[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'[[[[[][[[[[[][[][[[[][]][[[[]]]][][][][[][[]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[[[[[]]]]][[[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[][[]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]]][][[[]]][[][]][[]]]][][[[]]][' true
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'[[[]][[[[[[]]]][[[[[][]][[[]][[[[]]][]][]' true
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'[[[[]][[[[]][][[[][]][[[[[[[[[[]]]][][][[][[][]]][[[][]][[]]]]][[[[[]]]][[[][]]]' true
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'[[[][]][[[][][[[[[[[][]][[[][[]]]][][][][[][]]][[[][]][[]]]]]]' true
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'[][[[[[[]]]]][[]]][[][]][[[][[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'[[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'[[[[][[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[[[[[' true
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'[[[[[][]][[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[]]][][[[][]][[[[]][[[[[]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'[[[[[]][[[[]]][[]][[][][[[[[[[[]]][][[[[[[]][][][][[[[[[]][]][[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]]][[]]][[][]][[[[[]]]][][][[[]][[]]][[][]][[[[][]]]][][][[]]][[[[[][[[[[][[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'[[[[[]][[[]]]][][[]]]][[[[[][][[]]]' true
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'[][[[[[[[]]]][[[][[[[[[][]]]][[]]][[][[]][[[]]][[[[[]]][' true
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'[[[[[]]][]' true
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'[[][[][][[[[[]][[[[[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[[[][]]]][[]]][[][][[][]][[[[[[]]]][[[[[]]]][][][[]][][[[[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[[]]]][][][][[][]]][[[][]][[[]]]]][[[]][[[]]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'[[][]][[[[[[[]]]][[[[[[][[[[[[][[[[[[[[][[][[[]]]]][[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'[[[[[][[[[[[][[][[[][]]][[[[]]]][][][][[][]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]]][][[[]]][' true
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][]][]]][[][]][[[]]]][[[[[]]][[]]' true
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'[[[]][]' true
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'[][[]]][]' true
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[[[][]][[]]][[[]][[]]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'[[]][[[[]][[]]]][][[[[[[]][][][[]]][[][[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]]][]]][[[[][]][[]]][[[]][[[[[[[]]]]]]][[[[[]]]][][[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]][[[[[][[[[[][[][]][[[[[]]]]]]][[]]][[[[[][][]]' true
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'[[[][]][]' true
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'[[][[]][[[[[[[]]]][[[[[[[][[[[[][[[[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'[[[[[[[[[[[[[]]]]][[[[]]]]][]][[[[][[[[[]]]][[[[[][[[[[][[][]][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'[[]][[[[]][[]]]][][[[[[[]][][][[]]][[][[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]]][]]][[[[][]][[]]][[[]][[[[[[[]]]]]]][[[[[]]]][][[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]][][[][[[[[[]][][][[]]][[][]]]]]][][][[[]]][[[[[[]]]][[[[[][[[[[][[][]][[[[[]]]]]]][[]]][[[[[][][]]' true
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'[[[[[[[[[[[[[]][]]]]]]]]][[[[][[[[[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'[[[[]][[[[][]][[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]][[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]]]]]]][][[]]]]]]]]]]]]][[[]]][]]' true
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'[[[][]][[[][[]]]][[[][[[[[[][]]]]]]][[[[[]]' true
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'[[[][]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]]][[[[[[]]]][[[]]' true
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'[[[[[[[[]]]][][][][[][]]][[[][]][[][]]][[]' true
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $']][[[]][]][[[[[[]][][[]][][]][][[[[[[][[[[[[[]]][' true
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'[[]][][[]][]][]]][[[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'[[[[][[[[[[]]' true
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'[[[[]]]]][][][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'[[[[[][[][[[[][[[[[[]]]][[]]][[[[[[][[[[[[]]][][[[[]][[[]]]][]][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]][][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'[[[[][[[[]]]][][]][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[][]][[]]]]]][][[[]]]][[[[[]][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[[' true
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[][]][[]]][[[][[]]]][][][][[][]]][[[][]][[[[[[][[[[]]]][][]][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[][]][[]]]]]][][[[]]]][[[[[]][][[][[[[[]][[[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[[]]][[[]][[[]]]]][[[][]][[]]]][][[[]]][' true
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'[[[][]]][[[[[[]][[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[][[[[[[]][[[]]][][[[[]]][][[[[][[[[[]]]][[[[[]][[[]]]][[[[]]]' true
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'[][[[[[[]]][][][[[]]' true
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'[[[[[][[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'[[][[][][[[[[]][][[[[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[[[][]]]][[]]][[][][[][]][[[[[[]]]][[[[[]]]][][][[]][][[[[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'[[[[]][]' true
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'][[][[[[[[]][][][[[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]][][[[][]][[[[[][][][[[[][[[[[[][[' true
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'][[]]]' true
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'[[[][]][[[][[]]]][[[][[[[[[][]]]]]]][[[[[[[]]]][][][][[][][[[]]' true
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'[[[[][[[[]]]][][][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[[[[[]][[[]]][]][]][[]]]]]][][][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'[[[[[][[][[]][[[[]][[]]][][[[[[[]][][][[]]][[][]][[[[[]]]][[][][[]]][[[[[][][]][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'[][[[[[][]][[[[[][]]]]]' true
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[][]][[[[[][][][[[[][[[[[[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]][]]]]][' true
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'[[]][[[[]][[]]][][[[[[[]][][][[]]][[[[[[]][[[[]]][][[[[][]][[[[][[[[[]]]][[[[[]]]][[][]][[[[[]]]][][][[]]][[[[[][][]]' true
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'[[[[[][[[[[[[][]][[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[]]][][[[[[][[][[[]]]]][[[][]][[[[][[[[[]]]][[[[[]]][[[[]' true
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[[[[]]][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'[[[[][[]][][[]][]][]]][[[[[[]][[[]]][][]][[[[[[][]]' true
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'[[][]][[[[[[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[][]][[]]][[[][[]]]][][][][[][]]][[[][]][[[[[[][[[[]]]][][]][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[][]][[]]]]]][][[[]]]][[[[[]][][[][[[[[]][[[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[[]]][[[]][[[]]]]][[[][]][[]]]][][[[]]][]]][[[][]][[[[][[[[[]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'[[][][[[[]]][[[[[[[[[[[[[]][[]][[[]][][[[][[]][[]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'[][[[[[[]]]][[]]]][][[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]]][][[[][[[]][[[[]][[[[[[[]]]]]][]' true
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'[[[[][[[[[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[[[[[' true
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'[[]][][[]][]][]]][[][]][[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]]]]]][][[]]]]]]]]]]]]][[[]]][[[[[]][[[]]][]' true
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'[[[][]][[[[[[[[[[]]]][][][][[][]]][[[][]][[]]]]][[[[[[]]]][[[]]' true
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'[[]][]][[]][]][]]][[[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'[][[[[[[]]][][][[]]][[][]][[[[[]]]][][][[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]][[]]]][]][[[[[]]][[]]' true
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'[[[[]][[[[[[]]]][][][][[][]][[[][[]]]][][][]][[][]]][[[][]][][]]][[[]][[[]]]]][[[][]][[]]][]]]]' true
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'[][[[[[[]]]][[]][[][][[]]' true
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'[[[[]]]][[[[[[[[[[[[[]]][][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]][]][[]]][[[]][[[]]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'[[][]][[[[[[[]]]][[[[[[][[[[[[][[[[[[[[][[][[]]][[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'[[]][[[[]][[]]]][]][[[[[[]][][][[]]][[][][[[[[]]]][][][[]]]][[[[[][][]]' true
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[[[[[[][[[[[[][[][[[][]]][[[[]]]][][][][[][]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]]][][[[]]][]]]' true
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'[[[[[[[[]]]][][][][[][]]][[[][]][[]]]]][[[[[]]]][[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'[[[[]]]][][][][[][]]][[[][]]]][[[[[[[]][[[]]]][][[]]]][[[[[][][[]]][[[[[[][[[[[]]]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'[[[[]]]][][][][[][]]][[[][]]]][[[[[[[]][[[]]]][][[]]]][[[[[][][[]]][[[[[[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]]][]][[][[[[[]]]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'[[[][]][[[[][[[[[]]]][[[[[[]][[[]]]][[[[]]]' true
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'][[[[[[]]][[[][[[]][[[[]]]][][][][[][]]][[[][]]]][[[[[[[[[][[[[[]]]]]][[[[[[][]' true
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'[[[[]]]][[[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]][][[[[[]]]][][][[]][[[[][[][[[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'[[[[[][]][[[][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]][[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][]][][[[][]]][[[][]][[]]][[]]][][[[[[[]][][][[]]][[][]][[[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[[[[]]]][][][[]]][[[[[][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'[[][]][[[[[[[]]]][[[[[[[]]]][[[[[[][][[[[[][[[[[]]]][][[[[[[][[[[[[[[][[][[]]][[[][]]]]]]' true
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $']][[[[]][][[]][][]][[[[]]][[[][[[]]][][' true
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]][[[[][]][[][[]]' true
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]][[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[[[[][]][[[[[][]]]]][][[]]]][][][[]][][[][]][[[[[]]][[]]' true
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'[[[]]' true
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'[[]][[]][[[[[[[][[[][[]][[[[[]]]][[[][]]' true
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'[[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][]][]]][[[[]]]]][][][][[][]]][[[][]][[]]]][[][]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'[[[[][[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]]]]]][][[]]]]]]]]]]]]]]]]]][[[[[[]' true
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'[[[]][[[[[[]]]][[[[[][]][[[]]][[[[]]][]][]' true
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'[[[[]]]][[[[[[][[][[[[[[][]]]' true
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'[[[[]]]][[[[[[[[[[[[[]]][][[[[[[]]]][[]]][[][]][[[[[]]][][][][[]][]][[]]][[[]][[[]]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'[[][[][][[[[[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][][[[][[]]]][][][][[][]]][[[]][]][[[]][[[]][][]][]]][[][]][[[]]]][[[[[]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'[]]][][[][]][[[[[]]][[][[[[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'[[]][]][[]][]]]' true
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'[[[[]]]]]][[[][]][[]]][[]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'[[[[[' false
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'[[]][[][][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'[[[[]]][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][[][[[[[[]]][][][[]]][[][]][[[[[]]]][][][[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]][[]]]][]][[[[[]]][[]]][][][[][]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]][[[[[[][[[[[[]]]]]][[]]][[][]][[[[[]]]][][][[]]][[[[[][[][]][[[[[]]]]]]' true
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]][[[[[[][[[[[[]]]]]][[]]][[][]][[[[[]]]][][][[]]][[[[[][[][[[[[]]]]]]' true
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'][[[][[]]]][][][][[][]]][[[][]]][[]]][[[][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'[[[[[[[]][[[[[[[][[]]]]]][]][]][[]][[[][[[[]]]][][][][[][]]][[[][]][[]]]][]][[[[]]]]]]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][]][]]][[[[][]][[]]][[[]][[[[[[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'[][[[[[[[]]][][[[][[[[[[][]]]][[]]][[[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]][][[[][]][[[[[][][][[[[][[[[[[]][]][[[[[]][]]][[[]]]]][[]]' true
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'[[[[[[[[]]]][][[[[[][[[[[[[][]][[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[]]][][[[[[][[][[[]]]]][[[][]][[[[][[[[[]]]][[[[[]]][[[[][][][[][]]][[[][]][[]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'[][]]][]' true
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'[[[[[][[[[[[][[][[[[][]][[[[]]]][][][][[][[]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[[[[[]]]]][[[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[][[]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]]][[[[[]]]][[[[[[[[[[[[[]]][][[[[[[]]]][[]]][[][]][[[[[[]]]][][][[]][]][[]]][[[]][[[]]]][[]]][[[]]][[][]][[]]]][][[[]]][' true
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'][[][[][]]][[[][]]][[]]][[[][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'[[[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]]][[[[[[][[[[[[]]]]][[]]][[][]][[[[[]]]][][][[]]][[[[[][[][]][[[[[]]]]]]' true
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'[][[[[]]][[]]][[][]][[[[[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'][[][[[][]]' true
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'[[[[[]][[][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'[[[[[]][[[]]]][][[]]]]]]' true
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'[][[[[[[[]]]][[]]][[][]][[[[[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'[[[[]]]][][][][[][]]][[[][]][[]]][[]]][][[[[[[[[[[][[][[[[][[]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]][[[[]][[[]]][]]]]][' true
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[[]]]][][]][][[][]]][[[][]][[]]]]][[[]][[[]]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'[[[[[][]][[[][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]][[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'[[[[]][][[[[][[[[]]]][][][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[[[[[]][[[]]][]][]][[]]]]][[[][]]][[[[[[]][[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[][[[[[[]][[[]]][][[[[]]][][[[[][[[[[]]]][[[[[]][[[]]]][[[[]]]][][][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[[[[[[[[][[][[[[][[]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]][[[[[[[[[]]]][][][][[][]]][[[][]][[][]]][[[[[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]]]]]][' true
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'[[[[[][[[[[[[]' true
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'[[[[[][[][[[[][[[[[[]]]][[]]][[][[[[][[[[[[]]][][[[[]][[[]]][]][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]][][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'][[[[[[][[[][[][][[[[]][[[[]][[]]]][[[[[[[[[]]]][][][][[][]]][[[][[]][[]]]]][[[[[]]]][[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]]][[[[[[]][][][[]]][[][]][[[[[]]]][][][[[]]][[[[[][][]]]][[[]]][[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]][[[[][[[][][][][[[][]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $']][[[][]][[[][[[]][[[[[]]]][][][][[][]]][[[][]][[]]][[][][[[[][[[[[[]]]][[[[]]]][[[[[[]][' true
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'[[[]][[[[[[][[[][[][][[[[]][[[[]][[]]]][][[[[[[]][][][[]]][[][]][[[[[]]]][][][[]]][[[[[][][]]]][[[]]][[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[[][]]][[[][]][[]]][[]]]][[[[[[[]][[[[][[[[[]]]][[[[[[]][[[]]]][[[[]]]' true
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $']][' false
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'[[[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[][]][[]]][[[][[]]]][][][][[][]]][[[][]][[[[[[][[[[]]]][][]][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[][]][[]]]]]][][[[]]]][[[[[]][][[][[[[[]][[[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[[]]][[[]][[[]]]]][[[][]][[]]]][][[[]]][]]]][[[][[[[[[]' true
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'[[[][][][[[][][[[[[[[][]][[[[[]]]]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'[[[[[[][[][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'[][[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]][[[[[][[][[[[][[[[[[]]]]][[[[]]]][][]][][[][]][[[][[]]]][][][][[][]]][[[[[][]][[]]][[[]][[[]]]][[]]][[][]][[[[[]]][[[[[]]]][[[[]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'[[[[]][[[[[[]]]][][][][[][]]]]' true
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'[][[[[[[]]][][[][[[]]' true
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $']][[[[[[][][[[]]][]' true
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'][[[[[[][[[[]]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][]][][[[][]]][[[][]][[]]][[]]][][[[[[[]][][][[]]][[][]][[[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[[[[]]]][][][[]]][[[[[][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'[[][]][[[[[[[]]]][[[[[[[]]]][[[[[[][][[[[[][[[[[]]]][][[[[[[][[[[[[[[]][[][[]]][[[][]]]]]]' true
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'][[][[[[]][[[[]]][][[[[][]][[[[][[[[[]]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[[[[[[[[][[][[[[][[]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]][][[[][]][[[[[][][][[[[][[[[[[]]]]][][]][][[][]]][[[][]][[]]]]]]][[[[]][[[]]][]]]]][' true
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $']][[[][]][[[][[[]][[[[[]]]][][][][[][]]][[[][]][[]]][[][][[[[][[[[[[]]]][[[[]]]][[[[][[]][' true
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'[[][[]]]][[[[[][[]]]' true
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'[[[]][[[[]][[]]][][[[[[[]][][][[]]][[][]][[[[[]]]][][][[]]][[[[[][][]]' true
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[[[]]]]]]][[[[[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'[[]]][][][[[[[]][][][[]]][[][]][[[[[]]]][][][[]]][[[[[]' true
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'[[[[[[[[[[[[[]]]]][[[[[][[[[[[][[[]]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]][]]]][[[[][[[[[[]]]][[[[[][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'[[[[[[]]][[[[]]][]][]' true
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'[[]][[[][[]]]][][][][[][]]][[[][]]][[][[[[[[]]][[[][[[]]][]]]][[[]][[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'[[[[[[][]][[[][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]][[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[]]]][[[[[]]][[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]][[[[[][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[[[[[[[[][[][[[[][[]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]][[[[[][[[[[[]][[[[]]][][[[[][]][[[[][[[[[]]]][[[[[]]][[[[]]]][][][][[][]]][[[][]][[][]]][[[[[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]]]]]][' true
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'][][[][]][[[[[]][[][[]][[[[[[]]][[' true
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'[][[[[[][]][[[[[][]]]' true
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'[[[][[]]]][][][][[][]]][[[][[[][]][[[[[[[]]]][[[[[[[]]]][[[[[[][][[[[[][[[[[]]]][][[[[[[][[[[[[[[][[][[]]][[[][]]]]]]]][[[]][[[]][][]][]]][[[[]]]]][][][][[][]]][[[][]][[]]]][[][]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'[[[[[[[[[[]]]]][[[]]]]]]][[[[][[]]]]]]]][][[]]]]]]]]]]]]][[]]][[[[[[[[[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'[[][[][][[[[[][[[[]]]][][[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[[][][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]]][[]]]][[[[[[]][[[[[]]][[[[[]]][][[[[[[]]]][[[[[][[[[[][[][]][[[[[]]]]]]][[]]][[[]][[[]]]][[]]]]]' true
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'[[[[]]]]]][[[][]][[]]]][[]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'[[[][[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]]][]]][[[[][]][[]]][[[]][[[]]]][[]]]]][]' true
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'[[[[]]]][][][][[][]]][[[][[[[' true
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'[[]][[[[]][[]]]][][[[[[[]][][][[]]][[][[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[]][[[[[[]]]]]]][]]][[[[][]][[]]][[[]][[[[[[[]]]]]]][[[[[]]]][][[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]][[[[[][[[[[][[][]][[[[[]]]]]]][[]]][[[[[][][]]' true
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'[[[[[[[[]]]][][][][[][]]][[[][]][[]]]]][[[[]]]' true
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'[[[[]][[[[[[]]]][][][][[][]][[[][[]]]][][][]][[][]]][][[][]][][]]][[[]][[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[[[]]]]][[[][]][[]]][]]]]' true
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'[[]][[[[][[]]]][][][][[][]]][[[][]]][[][[[[[[]]][[[][[[]]][]]]][[[]][[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'][[[][[]]]][][][][[][]]][[[][]]][[]]]][[[]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'[[]][[[[][[[[]]]][][][][[][]]][[[]][[[[[[]]][[[][[[]][[[[]]]][][][][[][]]][[[][]]]][[[[[[[[[][[[[[]]]]]][[[[[[][][]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[[[[[][[[[[[][[][[[][]]][][[[]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'[[[[]]]][[[[[[][[][[[[[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]]]]]]]]]][]]]]' true
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'[[[[][[[[]][][[[[[[[]]]][[[][[[[[[][]]]][[]]][[][]][[[[[]]]]][[[]]]]][[]]]][][[][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[[][' true
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'[[[[[[[[]]]][][][][[][]]][[[][]][[][]]][[[[[]]][][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][][[[[]]][[]]' true
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'[[][[]]]][][][][[][]]][[[][]]' true
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'[[[][]][[[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][]][]]][[[[]]]]][][][][[][]]][[[][]][[]]]][[][]][[[]]]][[[[][]]' true
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'[[[[]]]][[[[[[[[[[[[[]]][][[[[[[]]]][[]]][[][]][[[[[]]][][][][[]][]][]][[[]]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[]]]]]]]][][[]]]]]]]]]]]]][[[[]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'[[[[[[][]]' true
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'[[[[][[[[]]]]][][][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[][]][[]]]]]][][][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[[[[[[[[][[][[[[][[]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]][[[[[][[[[[[]][[[[]]][][[[[][]][[[[][[[[[]]]][[[[[]]][[[[]]]][][][][[][]]][[[][]][[][]]][[[[[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]]]]]][[[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $']]][[[[[' false
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'][]][[[[' false
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'[[[[[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[[[[[[[[][[][[[[][[]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]][[[[]][[[]]][]]]]][]]]][][][][[][][[[[[[]][][[][[[[[[]][][][[]]][[][]]]]]][][][[[]][]]][[[][]][[]]][[]][][[[][]][[[[[][][][[[[][[[[[[[[[[[[[]][[[[[[[[[[[[[]]]]][][[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]]]]]][' true
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[][]][[[[[][][][[[[][[[[[[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][][[]]]]]][]]]]][' true
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'[[[[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[]]]][[]][][[]][]][]]][[[[[[]]][][][[]][][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'[[[[]]]][[[[[[[[[[[[[]]][][[[[[[]]]][[]]][[][]][[[[[]]][][][][[]][[]][]][[[]]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'[[[][]][[[[][[[[[]]]][[[[[[]][[[]]]][[[[]]][][[[[[[[]]]][[[][[[[[[][]]]][[]]][[][]][[[[[]]]]][[[]]]]][[]]' true
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'[[]][][[]][]][]]]][[[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'[[[[[][[[[[[][[][[[][]]][][[[][]][[[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][]][]]][[[[]]]]][][][][[][]]][[[][]][[]]]][[][]][[[]]]][[[[][]][[[]]][' true
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'[[[[[]][[[]]]]][][[]]]]]]' true
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'[][[[[[[[[[[][[[[[[[][]][[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[]]][][[[[[][[][[[]]]]][[[][]][[[[][[[[[]]]][[[[[]]][[[[][]]]][[]]]][[][][[]]' true
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'[[][[[][][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][][[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][[[[]][[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][][]]][[[]][[[]]]]][[[][]][[]]][]]]][]][]]][[][]][[[]]]][[[[[]]][[]]' true
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'[[[][[[' false
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'[][[[[[[]][][[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]]][[]]][[][[]][[[[[]]]][][][[[]]' true
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'][[][[][][[[[[[[[[[[[[[[]]]]]]]][]][[[[][[[[[[]]]]]]][[[]]]' true
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'][[[[]]]][][][][[][]]][[[][][[]]]]' true
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'[[[[[[[[[[]][[[][]][[[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][]][]]][[[[]]]]][][][][[][]]][[[][]][[]]]][[][]][[[]]]][[[[][]]]]][[[]]]]]]][[[[][[]]]]]]]][][[]]]]]]]]]]]]][[]]][[[[[[[[[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'[[]]][[[[[[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[[[]]]]]]][[[[[]]]][][][[]]][[]]]]]][]' true
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'[[[[[][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'[[[[[][[][[[[][[[[[[]]]][[]]][[][[[[][[[[[[]]][][[[[]][[[]]][]][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[]][[[][[]]]][][][][[][]]][[[][]]][[]]]][[[]][[[]]]][[[[[[]]]]]]][[[[[]]]][][][[]][][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]][[[[[][[][[[[][[]][[[[]][][]][[[[[[]]]][[]]][[][]][[[[[]]]][][[[][]][[[[][[[[[]]]][[[[[]]][][[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][]][][[' true
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'[][[[[[[[[[][[[[[[][[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]][][[[][]][[[[[][][][[[[][[[[[[]' true
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'[[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]]]]]][][[]]]]]][[[][][][[[][][[[[[[[][]][[[[[]]]]]]][[[[[]]]]]]]]]]]]]]][[[[[[]' true
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'[[[[[]][[[][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'[[[[][[[[]]]][][][][[][]][][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[[[[[]][[[]]][]][]][[]]]]]][][][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $']][][[][]][[[[[]]][[[]][[[[[[][]]]' true
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'[[[[][[[[]]]][][[][][[][]]][[[[][]][[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'[[[[[[[[[[[]]]]]]' true
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'[[[[[[[[[[[[[]]]][[]]][[[[[[[[[[[[]]]]]]]]][[[[][[[[[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $']][[[[]][][[]][][]][[][' true
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]][[[[[[][[[[[[]]]]]][[]]][[][[]][[[[[]]]][][][[]]][[[[[][[][[[[[]]]]]]' true
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]]][]]][[[[][]][[]]][[[[]]]' true
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'[[[[]]]][][][][[]][' true
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'[[]]]][[[[[[[][[[[[][[[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'[[]][][[[]][]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[[]]]]]]]]][]][]]][[[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'[[][]][[[[[[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[][]][[]]][[[][[]]]][][][][[][]]][[[][]][[[[[[][[[[]]]][][]][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[][]][[]]]]]][][[[]]]][[[[[]][][[][[[[[]][[[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[[][]][[]]][[]]]][[[[[[[]]][[[]][[[]]]]][[[][]][[]]]][][[[]]][]]][[[][]][[[[][[[[[]]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]][[[[]][[[]]][]]][]]][[[[][]][[]]][[[]][[[[[[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'[][[[][[]]]][][][][[][]]][[[][]]][[]]][[[]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'[[][]][[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]]]]]][][[]]]]]]]][[[][]][[[[[][]]]]]]][[[]]]' true
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'[[[[[[[[]][[[[[[[][[]]]]]]]][]][[]][[[][[[[]]]][][][][[][]]][[[][]][[]]]][]][[[[]' true
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]]][[]][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'[][' false
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'[[][[][[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[[[[[[[[][[][[[[][[]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]][][[[][]][[[[[][][][[[[][[[[[[]]]]][][]][][[][]]][[[][]][[]]]]]]][[[[]][[[]]][]]]]][][[[[[[[]]]][[[[[[[][[[[[][[[[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[[[[[[][[[[[[][[][[[][]]][[[[]]]][][][][[][]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]]]][][[[]]][]]]' true
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'[[]]]][[[[[[[][[[[[][[[[[[]][][[]]]]' true
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'][[[[[[][[[][[][][[[[]][[[[]][[]]]][[[[[[[[[]]]][][][][[][]]][[[][[]][[]]]]][[[[[]]]][[[[[[[[]]]][][][][[][]]][[[][]][[]]][[[[[][[][[]][[[[]][[]]][][[[[[[]][][][[]]][[][]][[[[[]]]][[][][[]]][[[[[][][]][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]]][[[[[]]]][[[[[[]][][][[]]][[][]][[[[[]]]][][][[[]]][[[[[][][]]]][[[]]][[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]][[[[][[[][][][][[[][]]][[[][]][[]]][[]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'[[]][[[[]][[]]]][][[[[[[]][][][[]]][[][[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]]][]]][[[[][]][[]]][[[]][[[[[[[]]]]]]][[[[[]]]][][[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]][[[[[][[[[[][[][]][[[[[]]]]]]]][[]]][[[[[][][]]' true
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $']][[' false
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'[' false
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'[[' false
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'[][][][][][][][][][][][][][][][][][][[[[[[[[[[[[[[[[[[[[' true
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $']][]' false
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'[]][' false
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'[][[[][[' false
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'[[[]][[[]][][]][[[]]]][][][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'[[[][]][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'[[[]]]][[[[[[][[[[]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $']][[][]][[[[[]]][[[' true
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $']][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][' true
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $']][[]][]][[[[[]]][[[' true
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'[[[[]][[[[[[]]]][][][][[][]]][[[][]][[]]][]]]]' true
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'[[]]]][[[[' true
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $']][[][]][[[[[[[[][]][][[][]]][[[][[]][[]]][' true
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $']][[[]]]][[[[[[][[[[]][[[]]]][[][]][[[[[]]][[[' true
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'[[][]][[[]]]' true
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'[[[]]]][[[[[]' true
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $']][[][]][[[[[]][[[]][[[]][][]][[[]]]][][][][[][]]][[[][]][[]]][[' true
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'[[]]][[[]][][]]' true
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'[[]][[[[[]' true
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'[[[[]]]][][][][[][][]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $']][[][][][[[[[[[[][]][][[][]]][[[][[]][[]]][' true
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'[[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][]][]' true
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'[[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'[[]]]][[[[[]][[[]][[[]][][]][[[]]]][][][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'[[[[]]][[]' true
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'[[[[]]]][[[[[]' true
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'[[]]]][[[[[' true
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'[][[[[[[]]]][[]]][][][][[]]' true
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'[[[]][[[]][][]][[[]]]]][[][]][[[[[]]][[[][][][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'[[[[[][]][[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'][[[]]]][[[[[[][[[[]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'[[[]][]][[[[[]' true
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $']][[]][]][[[[[[]]][[[' true
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'[[[][]][][[][]]][[[][]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'[[][]][[[[]]]]][[][]][[[[[[[[][]][][[][]]][[[][[]][[]]][' true
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'[[][[[[]]]][[[[[[][[[[]][[[]]]]]]' true
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'[[]][[[[[[]' true
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'[[[[]]][[[]' true
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'[[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[]]]][[[[[[][[[[]][[[]]]][]' true
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'[[[[][[[][]][][[][]]][[[][]][[]]]]][[[]' true
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'[[[][]][][[][]][][[[][]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'[[[[]]][[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][]' true
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'][[[]]]][[[[[[][[[[]][[[[][]][][[][]]][[[][]][[]]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $']][[][]][[[[[]][[[]][[[]][][]][[[]]]][][][][[][]]][[[[][]][][[][]]][[[][]][[]]]]][[' true
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'[[[[]][[[]][][]][[[]]]][][][][[][]]][[[][]][[]]][]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'[[[[]]]][[[]' true
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'[[][[[[[[]]]][[]]]][][][[]][]][[[]][][]]' true
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'[[[[[]]][[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][]][]' true
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'[[[]][]][][[][]][][[[][]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'[[[[]][[]]][[[]][][]]][]' true
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'[[][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]]' true
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'[[[][]][][[][]]]][[][]][[[[[]][[[]][[[]][][[[[]]]][[[]]]][][][][[][]]][[[[][]][][[][]]][[[][]][[]]]]][[][[[][]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'[[[][]][][[][]]]][[][]][[[[[]][[[]][[[]][][[[[]]]][[[]]]][][][[[[][]][][[][]]][[[][]][[]]][[][]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'[[][]][[[]' true
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'[[[]][[[]][][]][[[]]]]][[][]][[[[[]]]][[[][][][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'[[][]]]]' true
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $']][[]][]][[[[[[[]]][[[' true
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'[[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[]]]][[[[[[][[[[]][[[[]]]][[[[[[][[[[]][[[]]]][[]]]][]' true
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'[[[]][]][][[][]][][[[]][]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'[[]][[[[[[]]][[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][]][][[[[]' true
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'[[[]][[[]][][]][[[]]]][][][][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'[[[]][[[]]]][[[[[[][[[[]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'[[[[]][[[]]]]]]' true
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'[[[][]][][[]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'[[[]][]][][[][]][][[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'[[[[]]][[[[]' true
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'[[[]][[[]][[[]]]][[[[[[][[[[]][[[]]]][[][]][[[[[]]][[[[]]][][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $']][[][]][[[[[]]][[[]][[[' true
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'[[[[]]][[][]][[[[[]]][[[][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'[[[][]]][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'[[[[[]]][[][]][[[[[[[[][]][][[]][[[]]]][][[[[]][[[]]]][][]][]' true
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'[[[[[[][]][][[][]]][[[][]][[]]]]]]][[[[[]' true
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'[[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[]]]][[[[[[][[[[]][[[[]]]][[[[[[][[[[]][[[]]]][[[[[[]]][[[[]]]]][]' true
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'[[[[]]][[][]][[[[[[[[[[[[]]][[[[]]]]][]' true
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'[[[]][[[]][][]][[[]]]][][][][][[][]]][[[]][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'[[[[]]][[[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][]' true
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'[[[]][[[]][][]][[[][[]]]][[[[[]][][[[[[[]]]][[]]]][][][[]]]]]' true
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'[[]]]][[[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][[[[]' true
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $']][[][]][[[[[[[]]][[[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[]][[[' true
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'[[[]]][[][]][][[[][]][[]]][[]' true
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'[[]][[[]]]]]]' true
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'[[[]][][][[[[[[]]]][[]]]][][][[]][]][[[]][][]]' true
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][]][[][]]][[[][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'[[[]][[[]]][][]][[[]]]]][[][]][[[[[]]][[[][][][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'[[[[[]]][[][]][[[[[[[[][]][][[]][[[]]]][][[[[]][[[]]]][][[]][]' true
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'[[[]][[[]][][]][[[][[]]]][[[[[]][][[]]]][][][[]]]]]' true
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'[[[]][[[]][][]][[[]]]][]][][][][[][]]][[[]][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'[[[[]]][[]]][[][]][[[[[]]][[[]][[[[]][[[[[[[[[[[[]]][[[[]]]]][]' true
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'[[[[]]]][][][][[][][]][[[][]][[]]][[[[]]][[]]][[][]][[[[[]]][[[]][[[[]][[[[[[[[[[[[]]][[[[]]]]][]' true
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'[[[]]]][[[[[]][[[]][[[]][][]][[[]]]][][][][[][]]][[[[][]][[]]]]]' true
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'[[[][]][][[][]]]][[][]][[[[[]][[[]][[[]][][[[[]]]][[[]]]][][' true
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $']][[]][]][[[[[[[]][[[[[[]]][[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][]][][[[[][[[[]]]][][][][[][][]][[[][]][[]]][[]]][[[' true
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'[[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]]][[[]][]][[]]][' true
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'[[[]][]][][[][]][][[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][[][][[][]]][[[][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'][[[]][[[]][][]][[[][[]]]][[[[[]][][[]]]][][][[]]]]]' true
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $']][[][]][[[[[]][[[]][[[[]][][]][[[]]]][][][][[][]]][[[][]][[]]][[' true
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'[[][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][[]][][]]' true
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'[[[]][[[]][][]][[[][[[][][][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'[[[][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][][]][[[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'[[[[]][[[[[[[[[[[[[]]]]]]]]]]]]]]][][][][[][][]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'[[[]][[[]][][]][[[]]]][][][][[][]]][[[[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]]]' true
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'[[][[[]][][]]' true
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'[[[]][[[]]]]][[[[[[][[[[]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'[[]]][[[]]]]]]' true
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'[[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]]][[[]]][]][[]]][' true
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'[[[[]]]][][][][[][][]][[[[[]]][[][[]][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'[[[]][[[]][][]][[[]]]]][[][]][[[[[]]][[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][[[[][[]]][[[]]]]]]]][[[][][][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'[[[][]]][[[][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][][]][[[[[[]]][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'[[[]]][[[][]]][[]]][[[[]' true
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'[[][[[[[[]]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][[]][][]]' true
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'[[[[]]][[][[[[]]]]][]' true
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'[[[[][]]][[[]' true
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'[]][[][]][[[[[[[]]][[[][]][[[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[]][[[[]' true
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'[[][]][[[[[[]]][[[]][][]][]]]' true
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'[[[]][[[]][][]][[[]]]]][[][]][[[[[]]]][[[]][[]]]' true
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'[[[[[]]][[][]][[[[[]]][[[][[[]]]][[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'[[[][[[[]]][[]]][[][]][[[[[]]][[[]][[][[]][[[[[[[[[[[[]]][[[[]]]]][]][[[[[[[]' true
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'[[[[[]][[[[]' true
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $']][[][]][[[[[]][[[][]][][[][]]]][[][]][[[[[]][[[]][[[]][][[[[]]]][[[]]]][][][[[]][[[' true
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $']][[][]][[[[[]][[[]][[[]][][]][[[]]]][][][][[][]]][[[[][]][]]][[[]]]][[[[[[][[[[]][[[]]]][[][]][[[[[]]][[[[[[][]][[]]]]][[' true
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'[[[]][[[]]]][[[[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'[[[[[]]]]][[[[[]]][]][[[[[]' true
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $']][[][]][[[[]][[[[[[]]][[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][]][][[[[][[[]][[[]][[[[]][][]][[[]]]][][][][[][]]][[[][]][[]]][[' true
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'[[[]][]][][[][]][][[[]][]][[]]][][[[]]][[[]]]][][]][[[]]]][][][][[][]]][[[][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'[[[[[[[]][]][][[][]][][[[]][]][[]]][]]]][[][]][[[[[]]][[[][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'[[]]]][[[[[[]][[[]]][[[][]][][[][]]]][[][]][[[[[]][[[]][[[]][][[[[]]]][[[]]]][][][[[[][]][][[][]]][[[][]][[]]][[][]][[]]][]]]][[[]' true
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'[[[[]][]][][[][]][][[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][[]]' true
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'[[[]][[[]][[[]]]][[[[[[][[[[]][[[]]]][[][]][[[[[]]][[[[]]][][][[][]]][[[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][]][[][]]][[[][]]][[]]]]' true
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'[[[][]][][[][[][]]][[[][]][[]]]]][[][[[][]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'[[[[]]]][][[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[]]]][[[[[[][[[[]][[[[]]]][[[[[[][[[[]][[[]]]][[]]]][][][][[][][]][[[[[]]][[][[]][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'[[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[[]]]' true
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'[[[[[[[]][[[]][][]][[[]]]][][][][[][]]][[[][]][[]]][]]][[[[[]]][]]][]' true
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'[[]][[[[[[[]' true
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'[[][[[]][][][[[[[]][[[[]]' true
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'[[[][]]][][[][]]][[[][]][[[]][[[[[[[][]]]' true
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'[[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]][]][[]]][' true
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'][[[]][][]]' true
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $']][[]][]][[[[[]][[[]][[[]][][]][[[]]]]][[][]][[[[[]]]][[[][][][][[][]]][[[][]][[]]]][[[' true
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'[[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[]]]][[[[[[][[[[]][[[[]]]][[[[[[][[[[][[[[][]]][[[]][[[]]]][[[[[[]]][[[[]]]]][]' true
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'[]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[]][[[[]' true
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'[[][[[][]][[][]][[[[[[[]]][[[][]][[[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[]][[[[]][][]]' true
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'[[[]][[[]][][]][[[]]]][][][][[][]]][[[][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'[[[[[][]]][][[][]]][[[][]][[[]][[[[[[[][]]][][]][][[]][[[[][]][[[]]]' true
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'[[[[][[[][]]][][[][]]][[[][]][[]]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][]][]' true
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'[]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[[[[[]]][[][]][[[[[[[[][]][][[]][[[]]]][][[[[]][[[]]]][][[]][][]][[[[]' true
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'[[][]][[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'[[][[[[]]]][[[[[[][[[[]][[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'[[[]][[[]][][]][[[]]]][][][][][[][]]][[[][]][[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]]]]]' true
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'[]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[[[[[]]][[][]][[[[[[[[[]][[[]]]][][[]][][]][[[[]' true
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'[[][[[[]]][]' true
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $']][[[]]]][[[[[[][[[[]][[[]]]][][][]][[[[[]]][[[' true
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'[[[][]][[]]][[[]][][]]][]' true
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'[[[[[]]][]]][[[][]]][[]]][][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'[[[][]][][[]]]][[[]]]][][][[[[][]][][[][]]][[][[[[[[]]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][[]][][]][[[][]][[]]][[][]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $']][[]][]]][[[[[[[]]][[[' true
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $']][[][][][[[[[[[[][]][][[][]]][[[][[]][[]]' true
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'[[[]][[[]]]]][[[[[[][[[[]][[[]][[[[[][]][[[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'[[]]]][[[[[[[]][[[]][][[]][[[]]]][]][][][][[][]][]][[]]][' true
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'[][[[[[[][[[][]][][[][]]][[[][]][[]]]]][[[][[[[]]]][[]]]][][][[]]' true
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 $'[[[]]][[][]][][[[][]][[[[[]][[[]][][]][[[]]]]][[][]][[[[[]]][[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][[[[][[]]][[[]]]]]]]][[[][][][][[][]]][[[][]][[]]]]]][[]' true
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'[][[]]]][[[[[]' true
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 $'[[]][[[[[][[[][]][[]]][[[]][][]]][]' true
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'[[[]][[[]][][]][[[]]]][][][][][[][]]][[[][]][][]]]' true
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 $'[[[[]]]][][][][[][][][][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 $'[[]]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'[[][]][[[[[[[][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][[]][][]][]]]' true
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'[[][[[[]]]][[[[[[][[[[]]][[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'[[[]][[[]][][]][[[]]]]][[]][]][[[[[]]]][[[]][[]]]' true
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'[[[[[[][]][][[][]]][[[][]][[]]]]]]][[[[[][[]' true
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 $'[[]][][[[][]]][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 $'[[[]][[[]][][]][[[]]]]][[][][][[[[[[[[][]][][[][]]][[[][[]][[]]][[][][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 $'[[][[]]]]' true
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $']]][[]][]][]][[][]][[[[[[[]]][[[][]][[[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[]][[[[]][[[[[[[]]][[[' true
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'[[[][[[[[[]]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][[]][][]][][]]]]' true
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 $'[]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[][[[]][][]][[[[]][[[]]]][][[]]][[[[[[[]]][[][]][[[[[[[[[]][[[]]]][][[]][][]][[[[]' true
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'[[][[[]][][][[[[[]][][[[]]' true
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'[[][]][[[[[[]]][[[]][][]]][]]]' true
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][]][][][]]][[[][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 $'[[[[]]][[][[[[][]]]][]' true
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 $'[[][[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 $'[[[][]][][[][[][]]][[[][]][[]]]]][[][[[][]]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 $']][[]]]][[[' true
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'[[]][[][][][[[[[[[[][]][][[][]]][[[][[]][[]][[[]][[[[]' true
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 $'[[[]][[[[]]][[]]][[][]][[[[[]]][[[]][[[[]][[[[[[[[[[[[]]][[[[]]]]][][[[]][][]][[[]]]]][[][]][[[[[]]][[[][][][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'[[[]]][[[][[[]]][[[[]' true
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 $'[]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]]]][[[[][[]]][[[[[[[]]][[][]][[[[[[[[[][]][][[]][[[]]]][][[[[]][[[]]]][][[]][][]][[[[]' true
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 $'[[]]]][[[[]][[][]][[[[[[[[][]][][[][]]][[[][[]][[]]][[]' true
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 $'[[[[]][]][][[][]][][[[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][[][][[][]]][[[][]]][[]]]]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[[[[[]]][[][]][[][]][][[]][[[]]]][][[[[]][[[]]]][][[]][][]][[[[]' true
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'[[[][]][][[][]]]][[][]][[[[[]][[[]][[[]][][[[[]]]][[[]]]][][][[[[][]][][[][]]][[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]]][[[]]][]][[]]][[[[][]][[]]][[][]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'[[[]][[[]]][][]][[[]]]][][][][[][]]][[][]][[[][[[][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 $'[]][[]][]][[[[[[]]][[[[[[]]][[[]' true
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'[[[]][[[]]]][[[]]]' true
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 $']][[[]]][[][]][][[[][]][[]]][[][[[' true
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 $'[[]]][[[]]' true
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 $'[[][[[[[[[][]]' true
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 $']][[]][]][[]]][[[' true
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'[[[]][[[]][][]][[[][[[][][][][[][]]][[[][]][[]]' true
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'[[[][[[[]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 $'[[[[[]]][[][]][[[[[]]][[[][[[]]]][[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][][[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'[[[[][][[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 $'[[[][]]][][[][]]][[[][]][[[]][[[[[[[[][]]]' true
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $']]][[]][]][]][[][]][[[[[[[]]][[[][]][[[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][][[]][[[[]][[[[[[[]]][[[' true
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'[[[[]][[[[[[[[[[[[[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][]][[][]]][[[][]]][[]]]][]]]]]]]]]]]]]]][][][][[][][]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 $'[[][[[[]]]][[[[[[][[[]]][[[]]][[[]]]]]][[]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 $'[[[[]]]][][][][[][][]][[[][]][[[][]]][[[][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][][]][[[[[[]]][][[][]]][[[][]][[]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'[[]]][[[]][][[[][[[]][][][[[[[]][[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'[[[]][[[]][][]][[[]]]][][][][[][]]][[[][[[[][[[][]][][[][]]][[[][]][[]]]]][[[][]]]' true
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'[[[]][]][[[[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]]][[[]][]][[]]][[[[]' true
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 $'[[[[]]][[][][[[]][[[]]][][]][[[]]]]][[][]][[[[[]]][[[][][][][[][]]][[[][]][[]]]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][]' true
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 $'[[[[]]][[][[[[][]][[[[]]][[][[[[]]]]][]]][]' true
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'[[[][[]]][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 $'[[[[[]]][]]][[[][]]][[]]]][][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'[[]]]][[[[]][[][]][[[[[[[[][]][][[][[[]][[[]]]][[[]]][]]][[[]]][[]' true
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 $'[[][]][[[[[[]]][[[]][][]]][]]][[][[[[]]]][[[[[[][[[[]]][[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 $'[[[[]][[][]' true
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 $'[[[[]]]][][][][[][]]][[[][]][[[]][[[]]]][[[]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'[[]]]][[[[[[[]][[[]][][]][[[]]]][[]][][][][[][]][]][[]]][' true
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'[[]]][[[]]]' true
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'[[]]][]' true
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'[]][[][]]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[[[[[]]][[][]][[[[[[[[[]][[[]]]][][[]][][]][[[[]' true
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 $'[[[]][[[[]]][[]]][[][]][[[[[]]][[[]][[[[]][[[[[[[[[[[[]]][[[[]]]]][][[][[]]]][[[]][][]][[[]]]]][[][]][[[[[]]][[[][][][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 $']][[][]][[[[[[[]]][[[][][][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][][]]][[[]][[[' true
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 $'[[[][]]][[[][[[[[[]]]][[]]]][[][[[]][[[]][][]][[[][[]]]][[[[[]][][[]]]][][][[]]]]]][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][][]][[[[[[]]][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 $'[[[]][[[]]]]][[[[[[' true
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'[[[[]]][[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[[]][[[[[[]]]][][][][[][]]][[[][]][[]]][]]]][[[]]]][]' true
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'[[[]][[[]]]]]][[]][]][]][[][]][[[[[[[]]][[[][]][[[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][][[]][[[[]][[[[[[[]]][[[][[[[[[[][[[]][][]]]]]]' true
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'[[]][][[[][]]][][[][]]' true
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 $'[[[]][[[]][][]][[[]]]][][][][][[[][]]][[[][]][][]]]' true
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'[[[]][[[]]][][]][[]][[[]]]][[[[[[][[[[]][[[]]]][[][]][[[[[]]][[[[][]]][[[]]]' true
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 $'[[[]][[[]][][]][[[][[[]][[[]][][]][[[][[[][][][][[][]]][[[][]][[]]][[[][][][][[][[[]]]][[[[[[[]][[[]][][[]][[[]]]][]][][][][[][]][]][[]]][[[[]][[[]]]]][[[[[[][[[[]][[[]]]]]]][[[][]][[]]' true
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'[[][[[]][[[]][][]][[[]]]][][][][][[][]]][[[[][]][[]]]][[[]][][]]' true
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'[[]]][[[[[[]][[[]][[[]]]][[[[[[][[[[]][[[]]]][[][]][[[[[]]][[[[]]][][][[][]]][[[[][]][[]]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 $'[[][]][[[[[[[][[[]]]][[[[[[][[[[]][[[]]]]][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][[]][][]][]]]' true
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 $'[][[[[[[]]]][[]]]][][][][[]]' true
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'[[[[]]]][[[[]][[][]][[[[[[[[][]][][[][[[]][[[]]]][[[]]][]]][[[]]][[]]' true
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 $'[[[]][[[]][][][][][][[][]]' true
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 $'[[[]][]][][][[[][]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'[[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[[]]]][[[[[[][[[[]][[[[]]]][[[[[[][[[[]][[[]]]][[[[[[]]][[[[]]]]][]' true
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 $'[[[]]]]][[[[[[][[[[]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 $'[[[[[[[[]]][[][]][[[[[[[[[[[[]]][[[[]]]]][]]][[[]][][]][][[]]]][][][][[][]]][[[][][[[][]][][[][]][][[[][]][[]]][]][[]]][]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 $'[[[[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][]][[][]]][[[][]]][[]]]][]]][][[][]]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 $']][[[]]]][[[[[[][[[[][][[[]]]][[][]][[[[[]]][[[' true
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 $'[[][]][[[[[[[][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][[]][][]][]][[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[]]]][[[[[[][[[[]][[[]]]][]]' true
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 $'[[[[[[[]]][[[]]]][[[]]][][]][[[]]]][][][][[][]]][[[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 $'[[[]]][[][]][][]][[]' true
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 $'[][[[]]' true
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 $'[[[]][[[[]][[[]][][]][[[]]]][][][][][[[][]]][[[][]][][]]]][][[[][]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 $']]][[]][]][]][[][]][[[[[[[]]][[[][]][[[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[]][[][[]][[[[[[[]]][[[' true
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 $'[[[]][[[]][][]][[[]]]][][][][[][]]][[[][[[[][[[][]][][[][]]][[[][]][[]]]]][[[[][[[]][[[]][][]][[[]]]][][][][][[][]]][[[[][]][[]]]][[[]][][]][][]][[[[]]][[][[[[][]]]][]]' true
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 $']][[[]]]][[[[[[][[[[][[[[[]]][[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][]][[[]]]][[][]][[[[[]]][[[' true
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 $'[[[]][[[][][[][]]][[[][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 $'[[[[]]][[][]][[[[[[][]]][[[][[[]]][[[][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 $'[[[][]][][[][]][]]][[]][]][[[[[]][[[]][[[]][][]][[[]]]]][[][]][[[[[]]]][[[][][][][[][]]][[[][]][[]]]][[[[[[][]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 $'[[[[[[[[]]][[][]][[[[[[[[[[[[]]][[[[]]]]][]]][[[]][][]][][[]]]][][][][[][]]][[[][][[[][]][][[][]][][[[][]][[]]][]][[]]][]][[[[[]]][[]][[[]][][]]' true
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 $'[[[[[]]]]][[[[[]]][]][[[[][]][[[][[[]' true
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 $'[[[[]]]][[[[]][[][]][[[[[[[[][]][][[][[[]][[[]]]]][[[]]][]]][[[]]][[]]' true
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 $'[[[]]]]][[[[[[][[[]][]][][[][]][][[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 $'[[]]][[[[[][]][[[[[[]]][[[]][][]]][]]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 $'[[[[[]]][[][]][[[[[[[[][]][][[]][[[]]]][][[[[]][][][]][]' true
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 $'[[[]][[[]][][]][[[]]]][][][][][[][]]][[[]' true
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 $'[[[]][[[]][][]][][[[[[[][[[][]][][[][]]][[[][]][[]]]]][[[][[[[]]]][[]]]][][][[]][[[]]]][][][][][[][]]][[[][]][][]]]' true
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 $'[[[]][[[]][][][][[[][[]]]][[[[[]][][[[[[[]]]][[]]]][][][[]]]]]' true
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 $']][[][]][[[[[]][[[]][[[]][][]][[][]]]][][][][[][][]][[[[][]][][[][]]][[[][]][[]]]]][[' true
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 $'[[[]]][[][]][[[[[[[]]][[[][][][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][][]]][[[]][[[]]][[[[[[][[[[]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 $'[[[[[]]][[[]' true
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 $'[[[[[[[[]]][[][]][[[[[[[[[[[[]]][[[[]]][[[]][[[]][][]][[[]]]][][][][][[][]]][[[]]][]]][[[]][][]][][[]]]][][][][[][]]][[[][][[[][]][][[][]][][[[][]][[]]][]][[]]][]][[[[[]]][[]][[[]][][]]' true
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 $'[[]]][[[][[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]][]][[]]][]]]]]' true
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 $']][[[]]]][[[[[[][[[[[]][[[]]]][[][]][[[[[]]][[[' true
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 $'[[[[[[]]]][][][][[][][][][[[][]][[]]]][[[[]]][]' true
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 $'[[[]][][][[[[[[]]]][[]]]][][][[]][]][[[]]]' true
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 $'[[][[[]][][][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 $'[[[]][[[]][][]][][[[[[[][[[][][[[[]][[[[[[[[[[[[[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][]][[][]]][[[][]]][[]]]][]]]]]]]]]]]]]]][][][][[][][]][[[][]][[]]]][][[][]]][[[][]][[]]][[[[]]]][[]]]][][][[]][[[]]]][][][][][[][]]][[[][]][][]]]' true
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 $']][[][][][[[[[[[[][]][][[][]]][[[][[[[[[[[[[]]][[[]]][[[]]][[[]]]]][[[[[[][[[[]][[[]]]][][]][[[]]]][][][]][[][]]][[[][]]][[]]]][]]][][[][]]]][[]]][[]][[]]][' true
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 $'[[[][]][][[][]][]]][[]][]][[[]][[[]][][]][[[]]]]][[][]][[[[[]]]][[[][][][][[][]]][[[][]][[]]]][[[[[[][]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 $'[[[[]]]]][[[[[[][[[[]][[[]]]][[[[]][[[[]' true
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 $'[[]][][[[][][[][]]' true
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 $'[[[]][[[]]]]][[[][[[][[[[]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 $'[[[[]][]][][[]][]][][[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][[]]' true
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 $'[[[[]]]][][][][[][[]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 $'[[[[]][]][][[][]][][[[]][]][]]][][[[]][[[]]][][]][[[]]]][]]][[]]][[]]' true
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 $'[[[]][]][][[][]][][[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][[][][[][]]][[[][]]][[[[[]]]]][[[[[]]][]][[[[[][[]]]' true
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 $'[[[]]]]][[[[[[][[[]][]][][[][]][][[[]][]][[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 $'[[[][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][]]]' true
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 $'[[[[[[[[[]]][[][]][[[[[[[[[[[[]]][[[[]]]]][]]][[[]][][]][][[]]]][][][][[][]]][[[][][[[][]][][[][]][][[[][]]]][]][[]]][]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 $'[[[[[[[[]]][[][]][[[[[[[[[[[[]]][[[[]]]]]][]]][[[]][][]][][[]]]][][][][[][]]][[[][][[[][]][][[][]][][][[][]][[]]][]][[]]][]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 $']][[][]][[[[[]][[[][[[[]]]][[[]]]][][][[[]][[[' true
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 $'[][[[[[[]]]][[]]][][][][][]]' true
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 $']][[][]][[[[[]]][[[[][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][]]]' true
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 $'[[]]][[[][[[]][[[]]]]][[[[[[][[[[]][[[]]]]]]' true
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 $'[[[][]][][[][]]][]][[[]]][[][]][][[[][]][[]]][[][[[[[]][][[[]][[[]]][][]][[[]]]][][][][[][[[[]]][[][]]][[][]][[[][[[][]]][[]]]]][[[][]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 $']][[][]][[[[[[[[][]][][[]]][' true
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 $'[[[][]]][[[][[[[[[]]]][[]]]][[][[[]][[[]][][]][[[][[]]]][[[[[]][][[]]]][][][[]]]]]][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][][]][[[[[[]]][][[][]]][[[][]][[[]][[[]]]][[[[[[[]]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 $'[]][[][]]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]][[][]][[[[[[]]][[[]][][]]][]]][[][[[[]]]][[[[[[][[[[]]][[[]]]]]]]][[[[[[[][]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[[]]][[[[[[[]]][[][]][[[[[[[[[]][[[]]]][][[]][][]][[[[]]][[][]][[[[[[[[[]][[[]]]][][[]][][]][[[[]' true
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 $'[[][[[[]]]][[[[[[][[[[]][]]][[]][]][]][[][]][[[[[[[]]][[[][]][[[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][][[]][[[[]][[[[[[[]]][[[[[]]]]' true
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 $'[][[[[[[][[[][]][][[][]]][[[][]][[]]]]][[[][[[[]]]][[]]' true
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 $'[[[[][]]]][[[]' true
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 $'[[[]][[[][][[][]][][[[][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 $'[[]]]][[[[[[]][[[]]][[[][[[][[[[]]][[]]][[][]][[[[[]]][[[]][[][[]][[[[[[[[[[[[]]][[[[]]]]][]][[[[[[[][]][][[][]]]][[][]][[[[[]][[[]][[[]][][[[[]][[][[[[]]]][[[[[[][[[[]]][[[]]]]]]]]][[[]]]][][][[[[][]][][[][]]][[[][]][[]]][[][]][[]]][]]]][[[]' true
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 $'[[][]][[[[[[]]][[[]][][]]][[[][[[]][][][[[[[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 $'[[[[]]]][][][][[][][]][[[][]][[[][]]][[[][[[[[[]]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][][]][[[[[[]]][][[][]]][[[][]][[]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 $'[[[[]]][[][][][[[[[[[[][]][][[][]]][[[][[[[[[[[[[]]][[[]]][[[]]][[[]]]]][[[[[[][[[[]][[[]]]][][]][[[]]]][][][]][[][]]][[[][]]][[]]]][]]][][[][]]]][[]]][[]][[]]][' true
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 $'[[[]]]][[]][[[[[[][[[[[]' true
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 $'[[][[[[[[]]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]]' true
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 $'[[[[[[]]]][][][][[][][][][[[][]][[]][[[[]]]]][[[[[[][[[[]][[[]]]][[[[]][[[[]]][[[[]]][]' true
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 $'[[[[]][]][][[][]][][[[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][[]]' true
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 $'[[][]]][]]' true
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 $'[[][[[[[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 $'[[[[[[[]]]][[[]]][[[]]][][]][[[]]]][][][]][[][]]][[[][]]][[]]]]' true
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 $'[[[[]]][]][[]][]]][[[[[[[]]][[[[][]][[[[[]]][[[][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 $'[[][]][[]][]][[[[[[[]]][[[[]]]' true
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 $'[[[]]]]][[[[[[][[[]][]][][[][]][][[[]][]][[[]][[[]]][][]][[[]]]][][][][[][]]][[[[[[[]]]][][][][[][][]][[[][]][[[][]]][[[][[[[[[]]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][][]][[[[[[]]][][[][]]][[[][]][[]]][[]]]][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 $'[[][]][[[]]][[][]][[[[[[[]]][[[][][][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][][]]][[[]][[[]]][[[[[[][[[[]][[[]]]][[[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 $'[[[[[[]]][]' true
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 $'[[[[]]][[][[[[]][[[]]]][[[[[[][[[[]][[[]]]]]][[[[[]]][[[][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 $'[[[]][[[]][][]][[[]]]]][[][]][[[[[]]][[[][][][][[][]]][[[]][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 $'[[[][[[[][[[]]]][[[[[]][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 $'[[[[]]][[][[[[][[[][]][][[][]][]]][[]][]][[[]][[[]][][]][[[]]]]][[][]][[[[[]]]][[[][][][][[][]]][[[][]][[]]]][[[[[[][]][[]]][]]]][]' true
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 $'[[[[[][[[[][[[]]][]]]' true
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 $'[[[[]]][[][]][[[[[[[[[[[[]]][[[[[[[[[[[[[[]]][[[]]][[[]]][][]][[[]][[[]]]]][[[[]][]][][[][]][][[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][[]][[[[[[[[[]]]][][][]][[][]]][[[][]]][[]]]][]]][][[][]]]][[]]]]' true
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 $'[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[[[[[[[]][[]]][[[[[][]][[[[[[]]][[[]][][]]][]]]]]]]]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 $'[[[[][[[][]][][[][]]][[[][]][[]]]]]][[[]' true
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 $']][[]][]][[]]][[[]][[[[' true
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 $'[[[[][[[][]][[][[[[]]]][[[[[[][[[[]]][[[]]]]]]]]]]]][[[]' true
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 $'[[][[[[[[]]]]]][[]]]][[][]][[[[[[[[][]][[][[][]]][[[][]][[]]][[]][][]]' true
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 $'[[[][][[[]][][]][[[]]]]][[][]][[[[[]]]][[[]][[]]]' true
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 $'[[[]][][][][][[][]]][[[][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 $'[[][[[[]]]][[[[[[][[[[]][]]][[]][]][]][[][]][[[[[[[]]][[[][]][[[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][][[]][[[[]][[[[[[[]]][[[[[]]]][[[[]]][[][[[[]]]]][]' true
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 $'[[[]][[[]][][]][[[]]]][]][][][][[][]]][[[]][]][[[[[[]]][[][[[[][[[][]][][[][]][]]][[]][]][[[]][[[]][][]][[[]]]]][[][]][[[[[]]]][[[][][][][[][]]][[[][]][[]]]][[[[[[][]][[]]][]]]][]]' true
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 $']][[[][[[[[]]][[][]][[[[[[[[][]][][[]][[[]]]][][[[[]][[[]]]][][[]][]]]][[[[[[][[[[][][[[]]]][[][]][[[[[]]][[[' true
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 $'[[[][]][][[][]]]][[][]][[[[[]][[[]][[[][[]]][[[][[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]][]][[]]][]]]]]][][[[[]]]][[[]]]][][][[[[][]][][[][]]][[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]]][[[]]][]][[]]][[[[][]][[]]][[][]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 $'[[[]]][[[[][[[[]]]][[[[[[][[[[]]][[[]]]]]]]][[[]]][[[[]' true
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 $'[[[]][[[[[]][[[]]]]]][[]][][]][[[]]]][][][][][[][]]][[[]' true
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 $'[[[[]][]][][[][]][][[[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][[][][[][]]][[[][]]][[]]]]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][][[]]]][][[]]][[[[[[[]]][[][]][[][]][][[]][[[]]]][][[[[]][[[]]]][][[]][][]][[[[]' true
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 $'[[]][[[[[[[][[[][][[[]][][]][[[]]]]][[][]][[[[[]]]][[[]][[]]]' true
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 $'[[[[[]]][]]][][][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 $'[][[[]]][[[]' true
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 $']][[][][[[[[][[[][]]][][[][]]][[[][]][[]]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][]][][[[][[]][[]]][' true
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 $'[[[]][[[]][][]][[[]]]]][][][][][[][]]][[[]][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 $'[[]]][[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 $']][[[][[[[[[]][]][][[][]][][[[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][[][][[][]]][[[][]]][[]]]]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[[[[[]]][[][]][[][]][][[]][[[]]]][][[[[]][[[]]]][][[]][][]][[[[][[]]][[[' true
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 $'[[][][[]]][[[]]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 $'[[[]][[[]][[[]]]][[[[[[][[[[[[]][[[]]]][[[[[[][[[[]][[[]]]][]][[[]]]][[][]][[[[[]]][[[[]]][][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 $'[[[][[[[]][[[[][[[[]][[[]]]][[]]]]' true
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 $'[[]]][[[]]]]][[]]]][[[[[[[]][[[]][][]][[[]]]][[]][][][][[][]][]][[]]][' true
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 $'[[[]]][[][]][][[[[[[[[[[]]][[][]][[[[[[[[[[[[]]][[[[]]]]]][]]][[[]][][]][][[]]]][][][[[]]][[[]]]]][[]]]][[[[[[[]][[[]][][]][[[]]]][[]][][][][[][]][]][[]]][][[][]]][[[][][[[][]][][[][]][][][[][]][[]]][]][[]]][]][[[[[]]][][]][[]]][[]' true
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 $'[[[[[[[[]]]][[[]]][[[]]][][]][[[]]]][][][]][[][]]][[[][]]][[]]]]' true
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 $'[[][]][[[[[[]]][[[]][][]]][[[][[[]][][][[[][[]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 $'[[[]][[[[[[[]' true
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 $'[[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[]]]][[[[[[][[[[]][[[[]]]][[[[[[][[[[][[[[][]]][[[]][[[]]]][[[[[[]]]]][]' true
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 $'[[[]]][[[][]]][[]]][[[[]]' true
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 $'[[[[[][[[]][][]]][]][][[]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 $'[[[]][[[]][][]][[[]]]][][][][][[][]]][[[]]][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 $']][[[]]][[][]][][[]][[]][]][[]]][[[[][]][[]]][[][[[' true
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 $'[[]][[][][][[[[[[[[][]][][[][]]][[[][[]][][]][[[]][[[[]' true
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 $'[[[]][[[][][[][]][][[[][]]][[[[]][[[]][][]][[[]]]][][][][][[][]]][[[][]]]' true
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 $'[[[]][[[]][][]][[[]]]][][][][[][]]][[[][[[[][[[][]][][[][]]][[[][]][[]]]]][[[[][[[]][[[]][][]][[[]]]][][]][[]][]]][[[[[[[]]][[[][][][[][]]][[[[][]][[]]]][[[]][][]][][]][[[[]]][[][[[[][]]]][]]' true
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 $']]][[][]][[[[[]]][[[' true
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 $'[[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[]]]][[[[[[][[[[]][[[[]]]][[[[[[][[[]][]][][[][]][][[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][[][][[][]]][[[][]]][[]]][[[[]][[[]]]][[[[[[]]][[[[]]]]][]' true
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 $'[[[]][[[]]]]][[[[[[][[[[]][[[][][[[[[][]][[[[]]]]]' true
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 $'[[[]][[[[]]][[]]][[][]][[[[[]]][[[]][[[[]][[[[[[[[[[[[]]][[[[]]]]][][[][[]]]][[[]][][]][[[]]]]][[][]][[[[[]]][[[][][[[[][]]][[[][[[[[[]]]][[]]]][[][[[]][[[]][][]][[[][[]]]][[[[[]][][[]]]][][][[]]]]]][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][][]][[[[[[]]][][[][]]][[[][]][[]]]][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 $'[[]]][[[[[[][[[[][[[]]][]]][[]]]]' true
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 $'[[[][]][][[][]]]][[][]][[[[[]][[[]][[[][[]]][[[][[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]][]][[]]][]]]]]][][[[[]]]][[[]]]][][][[[[][]][][[[][]]][[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]]][[[]]][]][[]]][[[[][]][[]]][[][]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 $'[[[]][]][][[][]][][[[]][]][[]]]][][[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 $'[[][]][[[]]][[][]][[[[[[[]]][[[]][[][[[[[[]][[[]]][[[[[[][[[[]][[[]]]][[[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 $'[[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[]][][[[[]][[[]]]][]' true
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 $'[[[[]]][[][]][[[[[[[[[[[[]]][[[[[[[[[[[[[[]]][[[]]][[[]]][][]][[[]][[[]]]]][[[[]][]][][[][]][][[[]][]]][[]]][][[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][[]][[[[[[[[[]]][[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]][]][[]]][][][][]][[][]]][[[][]]][[]]]][]]][][[][]]]][[]]]]' true
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 $'[[[]][[[]][][]][[[]]]]][][][][][[][]]][[[[[]]][][[[]][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 $'[[][]][[[[[[][]][[[]][][]][]]]' true
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 $'][][[][]]][[[][]][[]]][[' true
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 $'[[]]][[[[[][]][[[[[[[[[][]][][[]]]][[[]]]][][][[[[][]][][[][]]][[][[[[[[]]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][[]][][]][[[][]][[]]][[][]][[]]][]]]][[[]][][]]][]]]]]]]]]' true
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 $'[[][]][[[[][[[[[[]]][]]]' true
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 $'[[[]][[[]][][]][[[]]]][][][][[][]]][[[][[[[][[[][]][][[][]]][[[][]][[]]]]][[[[][[[]][[[]][][]][[[]]]][]][][[][]]][[[[][]][[]]]][[[]][][]][][]][[[[]]][[][[[[][]]]][]]' true
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 $'[[[[[][]][][][]][]' true
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 $'[[[]][[[][]][[[[[]]][[][][[][]]][[[][]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 $'[]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][][]][][[]][[[]]]][][[[[]][[[]]]][][[]][][]][[[[]' true
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 $'[]][]][[][]][[[[[[[[][]][][[][]]][[[][[]][[]]][[][]]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[[[[[]]][[][]][[[[[[[[[]][[[]]]][][[]][][]][[[[]' true
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 $'[[]]]][[[[]][[][]][[[[[[[[[[]]]][[[[][]][][[][]]][[[][[]][[]]][[]' true
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 $'[[[[]][[]][[]][]][[[[[[[]][[[[[[]]][[][]][[[[[[[[]]][[][[[[][[[][]][][[][]][]]][[]][]][[[]][[[]][][]][[[]]]]][[][]][[[[[]]]][[[][][][][[][]]][[[][]][[]]]][[[[[[][]][[]]][]]]][][]][[[]]]][][[[[]][[[[[[[[[]]][[[]]][[[]]][][]][[[]]]][[][][]][[][]]][[[][]]][[]]]][]][[[[]]][[][[[[][]][[[[]]][[][[[[]]]]][]]][]]][][]][][[[[][[[[]]]][][][][[][][]][[[][]][[]]][[]]][[[[]][][]][[[]]]][][][][[][]]][[[][]][[]]][]][[[[[]]]' true
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 $'[[[[[][]][]][[][][][[[[[[[[][]][][[][]]][[[][[]][[]][]]]]' true
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 $'[[[][]][][[][[][]]][[[[]][[][]]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]][[][]][[[[[[]]][[[]][][]]][]]][[][[[[]]]][[[[[[][[[[]]][[[]]]]]]]][[[[[[[][]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[[]]][[[[[[[]]][[][]][[[[[[[[[]][[[]]]][][[]][][]][[[[]]][[][]][[[[[[[[[]][[[]]]][][[]][][]][[[[]][]][[]]]]][[][[[][]]][[]]][]' true
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
  check 1005 $'[[[[]]][]][[]][[[[[]]]][][][][[][]]][[[][]][[[]][[[]]]][[[]]][[]]]]]][[[[[[[]]][[[[][]][[[[[]]][[[][[[]]]]' true
  [ $? -eq 0 ] && echo "ok 1005 HEP_OK_TOKEN"
  check 1006 $'[[][[[[[[]]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][[[]][[[]][[[]]]][[[[[[][[[[[[]][[[]]]][[[[[[][[[[]][[[]]]][]][[[]]]][[][]][[[[[]]][[[[]]][][][[][]]][[[][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 1006 HEP_OK_TOKEN"
  check 1007 $'[[[]][[[]][][]][[[[][][][[][]]][[[]][]][[]]]' true
  [ $? -eq 0 ] && echo "ok 1007 HEP_OK_TOKEN"
  check 1008 $'[[][]][[[[[[[][[[[[[]]]][[][]]][[][]][[[[[[[][]][][[][][[[[[[]]]][[]]][][][][][]][]]][[[][[]][][]][]]]' true
  [ $? -eq 0 ] && echo "ok 1008 HEP_OK_TOKEN"
  check 1009 $'[[[[]]][[[[[[[]]]][[[[]][[][]][[[[[[[[][]][][[][[[]][[[]]]][[[]]][]]][[[]]][[]]]' true
  [ $? -eq 0 ] && echo "ok 1009 HEP_OK_TOKEN"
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
