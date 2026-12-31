source ./solution.sh

check() {
  local c=$1; shift
  local n=$1 expected=$2 result
  result=$(fizz_buzz "$n")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: fizz_buzz %s: got %q, expected %q\n' "$c" "$n" "$result" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 50 0
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 78 2
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 79 3
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 100 3
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 200 6
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 4000 192
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 10000 639
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 100000 8026
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 1 0
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 10 0
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 20 0
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 30 0
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 70 0
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 71 0
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 72 0
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 73 0
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 74 0
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 75 0
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 31 0
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 69 0
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 9 0
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 77 0
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 76 0
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 8 0
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 2 0
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 21 0
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 68 0
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 22 0
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 29 0
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 23 0
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 32 0
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 3 0
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 11 0
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 33 0
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 19 0
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 86 3
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 7 0
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 12 0
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 4 0
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 28 0
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 6 0
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 60 0
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 85 3
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 5 0
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 80 3
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 61 0
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 59 0
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 62 0
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 63 0
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 84 3
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 18 0
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 27 0
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 81 3
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 64 0
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 26 0
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 83 3
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 82 3
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 13 0
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 66 0
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 24 0
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 34 0
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 43 0
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 42 0
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 14 0
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 65 0
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 67 0
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 94 3
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 25 0
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 51 0
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 17 0
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 52 0
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 41 0
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 40 0
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 16 0
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 58 0
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 15 0
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 555555 43688
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 303 10
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 12345 747
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 2000 95
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 9999 639
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 123456 9487
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 304 10
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 9998 639
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 12344 747
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 302 10
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 12346 747
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 12347 747
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 12348 747
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 12343 747
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 123455 9487
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 123454 9487
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 555554 43688
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 123453 9487
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 10001 639
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 301 10
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 123457 9487
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 12341 747
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 1999 95
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 12342 747
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 123452 9487
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 555556 43688
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 9997 638
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 92 3
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 90 3
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 91 3
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 123451 9487
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 93 3
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 12350 747
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 555552 43688
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 12351 747
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 555551 43688
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 123458 9487
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 9996 638
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 12352 747
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 555550 43688
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 555557 43688
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 12340 747
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 10002 639
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 555553 43688
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 555558 43688
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 44 0
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 12349 747
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 555549 43688
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 45 0
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 123459 9487
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 12339 747
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 305 10
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 49 0
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 300 10
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 555559 43688
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 555560 43688
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 123460 9487
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 95 3
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 1000 47
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 2001 95
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 2002 95
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 2004 95
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 1998 95
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 2003 95
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 53 0
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 54 0
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 2005 95
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 555561 43688
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 1997 95
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 55 0
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 48 0
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 555562 43688
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 1996 95
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 47 0
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 306 10
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 307 10
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
echo OK
