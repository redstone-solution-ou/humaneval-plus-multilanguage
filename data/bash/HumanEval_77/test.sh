source ./solution.sh

# check CASE EXPECTED A
# EXPECTED is "true" (exit status 0) or "false" (exit status 1).
check() {
  local c=$1; shift
  local expected=$1; shift
  local status result
  is_cube "$@" >/dev/null
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ "$result" != "$expected" ]]; then
    echo "case $c: is_cube $*: got $result, expected $expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'true' 1
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'false' 2
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'true' -1
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'true' 64
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'false' 180
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'true' 1000
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'true' 0
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'false' 1729
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'true' 1728
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'true' -8
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'true' 27
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'true' 125
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'true' 729
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'true' 512
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'true' -27
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'true' -64
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'true' 1000000
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'true' -1000000
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'false' 120
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'false' 57
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'false' -63
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'false' 510
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'false' 728
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'false' 999999
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'false' -999999
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'false' 55
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'false' 123
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'false' 56
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'false' 26
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'false' -1000001
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'false' 730
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'false' -7
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'false' 119
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'false' -28
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'false' 126
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'false' -6
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'false' -62
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'false' 58
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'false' -5
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'false' 727
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'false' -26
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'false' -39
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'false' -1000002
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'false' -46
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'false' 999998
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'false' 726
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'false' 731
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'false' 54
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'false' 725
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'false' -29
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'false' 59
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'false' -47
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'false' 31
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'false' 25
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'false' 509
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'false' 124
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'false' -40
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'false' 511
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'false' 99
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'false' 45
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'false' -45
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'false' -999997
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'false' 121
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'false' -48
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'false' 4
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'false' 732
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'false' -726
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'false' 1111
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'true' 1331
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'true' -13824
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'true' 1000000000
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'true' -1000000000
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'false' 987654321
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'false' -987654321
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'false' -13825
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'false' -987654320
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'false' -987654319
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'false' -13823
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'false' -727
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'true' -729
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'false' -1000000001
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'false' 1332
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'false' 3
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'false' -25
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'false' 987654322
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'false' -725
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'false' 5
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'false' 1112
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'false' 6
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'false' -1000000002
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'false' 7
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'false' -68
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'false' 999999999
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'false' -728
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'false' -24
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'false' -724
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'false' -13822
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'false' -987654322
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'false' 1110
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'true' 8
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'false' -69
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'false' -70
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'false' -723
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'false' -730
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'false' 999999998
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'false' -23
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'false' 10
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'false' -13821
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'false' 1113
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'false' 122
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'false' -987654318
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'false' 1330
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'false' -1000000003
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'false' -1000000004
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'false' -71
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'false' 9
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'false' 81
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'false' -22
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'false' 999999997
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'false' -21
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'false' -987654317
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'false' -75
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'false' 999999996
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'false' -73
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'false' -13826
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'false' -2
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'false' -13820
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'false' 82
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'false' 987654320
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'false' 1109
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'false' 28
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'false' -41
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'false' 46
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'true' -1000
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 136 $'false' -1729
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'false' -2147483648
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'false' 2147483647
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'false' 9223372036854775807
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'true' -9223372036854775808
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'false' 1000000001
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'false' 127
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'false' 1108
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'false' 1333
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'false' 130
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'false' 128
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'false' 129
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'false' 1107
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'false' 1334
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
  check 150 $'false' 32
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'false' 1336
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 152 $'false' 1000000002
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'false' -18
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'false' 1000000003
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'false' 30
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'false' -19
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'false' 117
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'false' 69
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'false' 118
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'false' 1000000004
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'false' -999999998
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'false' -94
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'false' 29
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
echo OK
