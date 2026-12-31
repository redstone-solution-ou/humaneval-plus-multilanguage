source ./solution.sh

# Usage: check CASE EXPECTED N
# EXPECTED is true or false: the expected exit status 0 or 1 of is_prime N.
check() {
  local c=$1; shift
  local expected=$1; shift
  local status got
  ( is_prime "$@" ) >/dev/null
  status=$?
  case $status in
    0) got=true ;;
    1) got=false ;;
    *) got="exit status $status" ;;
  esac
  if [[ $got != "$expected" ]]; then
    echo "case $c: is_prime $*: got $got, expected $expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 false 6
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 true 101
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 true 11
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 true 13441
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 true 61
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 false 4
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 false 1
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 true 5
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 true 17
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 false 85
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 false 77
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 false 255379
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 false -5
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 false 0
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 true 2
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 true 31
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 false 40
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 true 103
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 true 199
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 true 1009
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 true 8999
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 false 1234567
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 false 9000
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 false 32
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 true 9001
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 false -1
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 false 39
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 false 1234566
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 false -4
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 false 9002
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 false -6
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 false 102
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 false 200
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 false 56
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 false 38
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 true 37
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 false 1010
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 false 1234568
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 false 1008
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 false 33
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 false 35
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 false 64
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 false 63
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 false 1234564
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 false 34
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 false 1011
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 false 1234569
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 true 197
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 false -3
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 false 8998
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 false 57
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 false 28
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 false -2
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 true 3
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 false 1234563
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 false 36
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 false 9003
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 false 30
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 false 1234570
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 false -29
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 false 9004
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 false -7
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 false 16
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 false 1012
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 false 55
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 false -30
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 false -17
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 true 7937
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 true 34981
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 true 42043
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 false -10
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 false 10000000029
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 false 123456789
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 false -9
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 false -18
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 false 10000000028
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 false 42042
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 false 12
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 false 123456790
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 false -16
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 false 10000000030
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 false -15
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 false 7939
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 false 7938
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 false 7936
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 true 13
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 false 7935
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 true 23
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 false 42044
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 false -11
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 false -14
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 false 7934
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 true 7933
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 false 10000000027
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 false 14
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 false 34980
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 false 24
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 false 15
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 false 42041
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 false -8
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 false 7940
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 false 70
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 false -13
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 false -40
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 false 18
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 false -12
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 false -47
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 false -49
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 false 34979
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 false 42040
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 false 34978
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 false -41
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 false -42
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 false 22
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 false 25
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 false 10
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 true 67
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 false -39
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 false 26
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 false 62
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 false -48
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 false 66
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 false -20
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 false 7941
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 false -50
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 false -37
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 false -21
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 false -28
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 false -101
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 false -255379
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 false -2147483648
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 true 9999991
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 false 7567216125
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 false 34982
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 false 34977
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 false 123456788
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 true 123456791
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 false -91
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 false 93
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 false 10000000031
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 false -90
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 false 92
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 false 34983
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 false -92
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 false -89
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 false -78
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 false 82
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 false -76
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 false 45
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 false 10000000032
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 false 42045
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 false 44
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 false 46
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 false -100
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 true 19
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 false 72
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 false 91
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 false -38
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 false -75
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
echo OK
