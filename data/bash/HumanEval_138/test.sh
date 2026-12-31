source ./solution.sh

# check CASE EXPECTED N   (EXPECTED is "true" or "false")
check() {
  local c=$1; shift
  local expected=$1; shift
  local status result
  is_equal_to_sum_even "$@"
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ $result != "$expected" ]]; then
    echo "case $c: is_equal_to_sum_even $*: got $result, expected $expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 false 4
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 false 6
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 true 8
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 true 10
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 false 11
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 true 12
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 false 13
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 true 16
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 true 20
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 true 22
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 true 24
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 true 30
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 true 36
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 true 40
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 true 42
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 true 48
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 true 50
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 true 28
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 false 41
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 false 21
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 false 39
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 false 23
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 false 25
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 false 35
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 false 19
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 false 49
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 false 51
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 true 52
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 false 47
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 false 37
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 true 34
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 false -79
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 false 29
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 false 53
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 false 57
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 true 56
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 false -2
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 false 0
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 false 2
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 false 5
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 false 9
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 false 15
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 false 27
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 true 100
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 false 105
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 false -3
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 true 76
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 false 101
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 true 98
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 false 3
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 false 97
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 false 7
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 false 1
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 false 99
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 false -50
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 true 102
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 false -71
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 false -1
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 false -72
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 false -27
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 true 104
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 true 96
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 false -26
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 false -39
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 false -55
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 false -29
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 false -66
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 true 14
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 false -42
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 false 77
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 false -38
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 false -30
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 false -25
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 false -34
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 true 78
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 false 103
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 false -65
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 false -49
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 false -18
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 false -7
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 false 75
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 false -37
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 false -73
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 false -51
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 true 106
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 true 64
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 false -52
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 false -8
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 false -6
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 false -10
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 false 107
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 true 26
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 true 18
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 true 108
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 false 109
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 false 17
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 true 110
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 false 31
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 false -98
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 false -87
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 false -5
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 false -40
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 false -88
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 false -4
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 false 55
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 false -86
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 true 32
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 true 54
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 false -68
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 false -90
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 false -91
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 false -78
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 false -80
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
echo OK
