source ./solution.sh

# check CASE NUMBER NEED REMAINING EXPECTED
check() {
  local c=$1; shift
  local expected=$4 got
  got=$(eat "$1" "$2" "$3")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: eat %s %s %s: got %q, expected %q\n' \
      "$c" "$1" "$2" "$3" "$got" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 5 6 10 $'11 4'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 4 8 9 $'12 1'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 1 10 10 $'11 0'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 2 11 5 $'7 0'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 4 5 7 $'9 2'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 4 5 1 $'5 0'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 0 0 0 $'0 0'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 10 0 10 $'10 10'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 0 10 5 $'5 0'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 5 0 5 $'5 5'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 2 2 2 $'4 0'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 999 1 0 $'999 0'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 0 999 1 $'1 0'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 500 500 1000 $'1000 500'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 1 10 5 $'6 0'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 0 0 5 $'0 5'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 0 0 1 $'0 1'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 999 5 5 $'1004 0'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 999 5 500 $'1004 495'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 999 10 5 $'1004 0'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 5 6 6 $'11 0'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 999 2 1 $'1000 0'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 5 5 5 $'10 0'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 0 10 500 $'10 490'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 5 10 5 $'10 0'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 1 0 1 $'1 1'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 6 0 6 $'6 6'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 0 4 0 $'0 0'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 10 999 4 $'14 0'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 9 0 10 $'9 10'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 999 2 500 $'1001 498'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 999 0 0 $'999 0'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 7 7 6 $'13 0'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 9 1000 10 $'19 0'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 4 10 4 $'8 0'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 999 1 999 $'1000 998'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 0 5 1 $'1 0'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 3 9 4 $'7 0'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 7 6 6 $'13 0'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 10 5 10 $'15 5'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 5 10 10 $'15 0'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 999 2 10 $'1001 8'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 999 0 999 $'999 999'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 999 1 1 $'1000 0'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 1000 1 999 $'1001 998'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 6 10 5 $'11 0'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 999 6 7 $'1005 1'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 6 0 10 $'6 10'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 10 5 5 $'15 0'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 4 5 5 $'9 0'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 998 7 4 $'1002 0'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 7 4 6 $'11 2'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 0 500 0 $'0 0'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 0 1 1 $'1 0'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 997 2 10 $'999 8'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 1000 999 998 $'1998 0'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 997 999 0 $'997 0'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 998 7 10 $'1005 3'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 500 500 500 $'1000 0'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 997 0 3 $'997 3'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 0 0 999 $'0 999'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 4 999 4 $'8 0'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 9 0 7 $'9 7'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 5 7 5 $'10 0'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 1000 6 998 $'1006 992'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 2 10 10 $'12 0'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 6 2 499 $'8 497'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 999 2 7 $'1001 5'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 999 999 999 $'1998 0'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 5 10 500 $'15 490'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 10 10 10 $'20 0'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 3 10 4 $'7 0'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 3 1000 2 $'5 0'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 0 499 0 $'0 0'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 999 6 5 $'1004 0'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 9 999 7 $'16 0'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 9 999 4 $'13 0'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 500 10 500 $'510 490'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 999 5 2 $'1001 0'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 6 6 6 $'12 0'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 998 10 10 $'1008 0'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 5 10 1000 $'15 990'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 499 1 5 $'500 4'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 1 9 0 $'1 0'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 0 6 7 $'6 1'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 11 6 11 $'17 5'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 11 5 5 $'16 0'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 7 0 10 $'7 10'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 0 7 7 $'7 0'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 0 5 5 $'5 0'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 10 499 500 $'509 1'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 1 499 6 $'7 0'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 6 1 7 $'7 6'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 7 0 499 $'7 499'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 999 7 10 $'1006 3'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 0 999 4 $'4 0'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 1000 4 998 $'1004 994'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 2 3 1 $'3 0'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 999 2 998 $'1001 996'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 1 10 1 $'2 0'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 999 999 11 $'1010 0'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 1000 0 0 $'1000 0'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 6 5 1000 $'11 995'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 11 11 6 $'17 0'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 3 499 500 $'502 1'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 0 500 6 $'6 0'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 0 1000 1000 $'1000 0'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 1000 0 1000 $'1000 1000'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 500 500 800 $'1000 300'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 500 500 499 $'999 0'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 1000 1000 500 $'1500 0'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 1000 0 500 $'1000 500'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 250 750 300 $'550 0'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 800 300 600 $'1100 300'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 300 700 200 $'500 0'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 200 0 1 $'200 1'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 300 1000 600 $'900 0'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 500 801 801 $'1301 0'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 800 0 600 $'800 600'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 800 0 599 $'800 599'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 800 601 600 $'1400 0'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 800 700 600 $'1400 0'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 801 500 499 $'1300 0'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 800 1 600 $'801 599'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 800 601 599 $'1399 0'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 1000 801 0 $'1000 0'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 500 501 500 $'1000 0'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 501 501 501 $'1002 0'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 599 501 501 $'1100 0'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 801 499 801 $'1300 302'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 501 500 700 $'1001 200'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 800 700 201 $'1001 0'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 499 800 499 $'998 0'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 1000 500 500 $'1500 0'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 1000 500 1000 $'1500 500'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 500 500 498 $'998 0'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 601 600 499 $'1100 0'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 1000 1000 1000 $'2000 0'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 250 250 600 $'500 350'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 1 601 600 $'601 0'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 1000 801 801 $'1801 0'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 498 1000 1000 $'1498 0'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 250 201 600 $'451 399'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 801 801 801 $'1602 0'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 200 1 1 $'201 0'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 599 501 600 $'1100 99'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 800 202 201 $'1001 0'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 800 600 700 $'1400 100'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 700 800 600 $'1300 0'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 499 800 500 $'999 0'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 1000 0 1 $'1000 1'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 800 801 500 $'1300 0'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 800 600 800 $'1400 200'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 501 749 750 $'1250 1'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 600 749 750 $'1349 1'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 500 800 749 $'1249 0'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 501 501 500 $'1001 0'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 501 502 499 $'1000 0'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 799 601 600 $'1399 0'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 501 749 0 $'501 0'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 600 499 601 $'1099 102'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 600 749 0 $'600 0'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 0 600 499 $'499 0'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 300 1000 300 $'600 0'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 1 801 599 $'600 0'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 1 599 599 $'600 0'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 1000 800 801 $'1800 1'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 601 601 499 $'1100 0'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 600 1000 600 $'1200 0'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 1000 1000 998 $'1998 0'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 700 800 500 $'1200 0'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 750 750 300 $'1050 0'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 800 202 250 $'1002 48'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 800 300 800 $'1100 500'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 201 750 1000 $'951 250'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 249 700 250 $'499 0'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 700 749 600 $'1300 0'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 499 500 500 $'999 0'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 600 601 749 $'1201 148'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 601 600 601 $'1201 1'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 601 601 601 $'1202 0'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 501 748 0 $'501 0'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 300 200 300 $'500 100'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 799 1 600 $'800 599'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 1000 997 998 $'1997 1'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 499 700 499 $'998 0'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 1 600 599 $'600 0'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 599 600 601 $'1199 1'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 500 748 501 $'1001 0'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 601 997 501 $'1102 0'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 600 800 503 $'1103 0'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 799 600 499 $'1298 0'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 500 500 998 $'1000 498'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 800 801 700 $'1500 0'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 501 799 502 $'1003 0'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 700 249 699 $'949 450'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 499 499 800 $'998 301'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 599 200 601 $'799 401'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 801 600 599 $'1400 0'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 0 700 600 $'600 0'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 503 1 1 $'504 0'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 700 501 748 $'1201 247'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 202 0 1000 $'202 1000'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 500 500 750 $'1000 250'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 1 801 500 $'501 0'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 251 250 200 $'451 0'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 800 500 498 $'1298 0'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 801 800 500 $'1301 0'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 800 201 201 $'1001 0'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 750 1000 600 $'1350 0'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 498 599 600 $'1097 1'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 1 600 1 $'2 0'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 1000 800 0 $'1000 0'
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 500 1 504 $'501 503'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 498 599 498 $'996 0'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 749 700 600 $'1349 0'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 1000 1 600 $'1001 599'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 601 599 499 $'1100 0'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 201 801 801 $'1002 0'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 748 0 501 $'748 501'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 251 499 498 $'749 0'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 1000 999 1000 $'1999 1'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 498 499 800 $'997 301'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 801 1 1000 $'802 999'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 0 999 999 $'999 0'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 500 498 500 $'998 2'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 800 500 799 $'1300 299'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 998 801 998 $'1799 197'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 497 1000 1000 $'1497 0'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 300 800 800 $'1100 0'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 749 1 503 $'750 502'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 801 1 1 $'802 0'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 0 801 599 $'599 0'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 200 0 503 $'200 503'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 600 700 700 $'1300 0'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 998 499 500 $'1497 1'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 748 0 0 $'748 0'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 1000 500 504 $'1500 4'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 504 249 599 $'753 350'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 700 800 1 $'701 0'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 502 501 500 $'1002 0'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 0 1 501 $'1 500'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 801 1 498 $'802 497'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 1 999 599 $'600 0'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 700 499 500 $'1199 1'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 750 1000 201 $'951 0'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 999 502 999 $'1501 497'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 600 999 700 $'1300 0'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 600 601 599 $'1199 0'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 1 802 599 $'600 0'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 0 600 800 $'600 200'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 501 800 749 $'1250 0'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 601 997 601 $'1202 0'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 800 600 499 $'1299 0'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 800 500 500 $'1300 0'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 801 498 801 $'1299 303'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 998 601 601 $'1599 0'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 250 249 250 $'499 1'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 997 601 601 $'1598 0'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 800 800 800 $'1600 0'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 800 201 800 $'1001 599'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 801 201 201 $'1002 0'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 501 500 501 $'1001 1'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 749 2 2 $'751 0'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 599 749 1000 $'1348 251'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 250 250 250 $'500 0'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 600 500 500 $'1100 0'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 600 1000 1000 $'1600 0'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 498 499 599 $'997 100'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 999 1000 1000 $'1999 0'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 1000 1 1000 $'1001 999'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 299 249 600 $'548 351'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 498 800 799 $'1297 0'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 749 699 749 $'1448 50'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 799 800 800 $'1599 0'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 750 600 750 $'1350 150'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 602 600 602 $'1202 2'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 500 500 251 $'751 0'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 499 501 700 $'1000 199'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 750 1000 750 $'1500 0'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 750 801 602 $'1352 0'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 0 800 0 $'0 0'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 499 498 499 $'997 1'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 500 504 504 $'1004 0'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 500 501 501 $'1001 0'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 501 500 499 $'1000 0'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 599 503 502 $'1101 0'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 498 499 499 $'997 0'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 1000 500 501 $'1500 1'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 1 1 600 $'2 599'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 202 251 501 $'453 250'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 601 601 600 $'1201 0'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 799 2 800 $'801 798'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 999 1000 0 $'999 0'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 2 997 997 $'999 0'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 249 997 498 $'747 0'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 999 799 799 $'1798 0'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 801 800 499 $'1300 0'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 250 599 801 $'849 202'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 201 201 201 $'402 0'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 498 504 800 $'1002 296'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 747 699 601 $'1348 0'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 1000 1000 997 $'1997 0'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 998 499 601 $'1497 102'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 500 501 498 $'998 0'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 0 499 599 $'499 100'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 1000 999 799 $'1799 0'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 602 601 749 $'1203 148'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 498 300 499 $'798 199'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 2 200 503 $'202 303'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 251 800 202 $'453 0'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 499 601 499 $'998 0'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 0 1000 999 $'999 0'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 800 801 1 $'801 0'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 0 500 1000 $'500 500'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 500 497 500 $'997 3'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 601 802 601 $'1202 0'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 0 801 801 $'801 0'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 1 499 498 $'499 0'
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 501 502 501 $'1002 0'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 996 500 601 $'1496 101'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 800 602 600 $'1400 0'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 250 801 599 $'849 0'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 800 300 802 $'1100 502'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 502 503 500 $'1002 0'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 1 600 600 $'601 0'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 198 0 996 $'198 996'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 602 602 699 $'1204 97'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 500 250 499 $'750 249'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 602 500 502 $'1102 2'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 0 600 0 $'0 0'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 2 503 503 $'505 0'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 202 750 1000 $'952 250'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 504 1000 1000 $'1504 0'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 499 1000 700 $'1199 0'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 802 801 998 $'1603 197'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 499 499 500 $'998 1'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 1000 1 250 $'1001 249'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 601 202 499 $'803 297'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 799 250 250 $'1049 0'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 501 800 750 $'1251 0'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 499 499 299 $'798 0'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 599 1000 600 $'1199 0'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 2 202 497 $'204 295'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 499 503 499 $'998 0'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 201 1000 201 $'402 0'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 299 800 800 $'1099 0'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 750 802 749 $'1499 0'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 251 251 200 $'451 0'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 748 801 801 $'1549 0'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 300 200 200 $'500 0'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 500 748 499 $'999 0'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 251 800 600 $'851 0'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 601 300 802 $'901 502'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 802 499 800 $'1301 301'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 700 1000 1000 $'1700 0'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 202 201 202 $'403 1'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 1 1000 599 $'600 0'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 601 250 499 $'851 249'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 501 799 748 $'1249 0'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 200 1000 500 $'700 0'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 1 300 600 $'301 300'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 802 802 602 $'1404 0'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 500 503 504 $'1003 1'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 750 501 750 $'1251 249'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 251 202 1000 $'453 798'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 299 501 799 $'800 298'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 800 800 497 $'1297 0'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 700 201 201 $'901 0'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 502 249 250 $'751 1'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 999 504 0 $'999 0'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 299 503 502 $'801 0'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 747 499 499 $'1246 0'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 1 800 500 $'501 0'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 200 0 200 $'200 200'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 0 999 0 $'0 0'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 202 499 800 $'701 301'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 800 501 498 $'1298 0'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 600 500 499 $'1099 0'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 200 750 1000 $'950 250'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 500 999 799 $'1299 0'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 749 600 600 $'1349 0'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 501 749 501 $'1002 0'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 800 800 200 $'1000 0'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 700 699 700 $'1399 1'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 250 249 1000 $'499 751'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 999 502 700 $'1501 198'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 498 498 599 $'996 101'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 500 500 503 $'1000 3'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 801 201 200 $'1001 0'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 800 801 800 $'1600 0'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 598 499 599 $'1097 100'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 750 999 750 $'1500 0'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 497 750 999 $'1247 249'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 999 499 500 $'1498 1'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 599 600 599 $'1198 0'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 500 500 253 $'753 0'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 700 701 1000 $'1401 299'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 201 800 602 $'803 0'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 201 499 251 $'452 0'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 501 999 501 $'1002 0'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 997 997 2 $'999 0'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 1000 502 501 $'1501 0'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 501 502 800 $'1003 298'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 750 750 750 $'1500 0'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 748 0 999 $'748 999'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 298 501 799 $'799 298'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 599 0 999 $'599 999'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 501 600 501 $'1002 0'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 299 498 501 $'797 3'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 1 802 802 $'803 0'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 1000 1000 700 $'1700 0'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 599 501 599 $'1100 98'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 501 500 500 $'1001 0'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 1 501 500 $'501 0'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 801 800 602 $'1403 0'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 600 602 602 $'1202 0'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 748 801 748 $'1496 0'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 500 699 699 $'1199 0'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 202 501 501 $'703 0'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 600 603 2 $'602 0'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 997 998 998 $'1995 0'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 801 602 602 $'1403 0'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 249 998 250 $'499 0'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 499 250 250 $'749 0'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 499 198 749 $'697 551'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 602 799 602 $'1204 0'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 601 600 298 $'899 0'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 499 598 599 $'1097 1'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 498 498 499 $'996 1'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 0 497 504 $'497 7'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 200 748 1 $'201 0'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 497 504 497 $'994 0'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 501 0 1 $'501 1'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 499 250 251 $'749 1'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 1000 999 999 $'1999 0'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 1000 999 500 $'1500 0'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 801 601 599 $'1400 0'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 601 600 599 $'1200 0'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 1 500 1 $'2 0'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 998 502 700 $'1500 198'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 200 1 504 $'201 503'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 749 202 202 $'951 0'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 997 500 500 $'1497 0'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 503 501 500 $'1003 0'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 1 1000 200 $'201 0'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 750 599 751 $'1349 152'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 1 500 503 $'501 3'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 498 750 498 $'996 0'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 800 2 1 $'801 0'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 599 600 600 $'1199 0'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 699 502 300 $'999 0'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 998 999 999 $'1997 0'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 500 801 499 $'999 0'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 198 600 498 $'696 0'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 200 748 200 $'400 0'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 499 801 299 $'798 0'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 0 501 501 $'501 0'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 200 201 201 $'401 0'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 2 801 1 $'3 0'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 700 803 0 $'700 0'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 501 253 501 $'754 248'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 500 501 799 $'1001 298'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 1 699 1 $'2 0'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 503 250 1 $'504 0'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 701 501 748 $'1202 247'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 499 600 600 $'1099 0'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 602 602 602 $'1204 0'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 0 600 801 $'600 201'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 600 599 803 $'1199 204'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 601 601 750 $'1202 149'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 700 701 600 $'1300 0'
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 201 501 749 $'702 248'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 503 801 998 $'1304 197'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 499 299 299 $'798 0'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 300 800 803 $'1100 3'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 801 802 801 $'1602 0'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 499 499 499 $'998 0'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 499 700 498 $'997 0'
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 598 599 502 $'1100 0'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 601 1 751 $'602 750'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 802 801 300 $'1102 0'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 799 800 600 $'1399 0'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 500 503 503 $'1003 0'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 1 1000 1 $'2 0'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 600 801 299 $'899 0'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 997 601 802 $'1598 201'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 800 801 498 $'1298 0'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 201 799 201 $'402 0'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 0 200 801 $'200 601'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 1000 997 997 $'1997 0'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 750 751 750 $'1500 0'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 500 0 500 $'500 500'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 250 500 500 $'750 0'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 799 747 799 $'1546 52'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 501 599 501 $'1002 0'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 602 996 602 $'1204 0'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 601 599 0 $'601 0'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 502 700 700 $'1202 0'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 800 1 800 $'801 799'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 199 200 748 $'399 548'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 1000 498 498 $'1498 0'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 298 1000 600 $'898 0'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 499 500 700 $'999 200'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 200 202 499 $'402 297'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 998 251 998 $'1249 747'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 700 249 700 $'949 451'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 599 599 599 $'1198 0'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 497 1000 999 $'1496 0'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 503 998 801 $'1304 0'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 799 601 599 $'1398 0'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 500 250 750 $'750 500'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 599 251 500 $'850 249'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 201 802 599 $'800 0'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 504 800 502 $'1006 0'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 200 200 199 $'399 0'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 802 600 801 $'1402 201'
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 200 800 497 $'697 0'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 1 1000 0 $'1 0'
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 799 998 999 $'1797 1'
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 801 201 603 $'1002 402'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 500 251 501 $'751 250'
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 253 498 504 $'751 6'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 500 997 251 $'751 0'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 799 800 603 $'1402 0'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 198 1 3 $'199 2'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 250 250 248 $'498 0'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 997 751 999 $'1748 248'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 600 503 502 $'1102 0'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 299 202 600 $'501 398'
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 503 250 502 $'753 252'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 801 801 253 $'1054 0'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 500 1000 500 $'1000 0'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 248 249 701 $'497 452'
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 599 803 600 $'1199 0'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 1000 201 201 $'1201 0'
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 802 500 503 $'1302 3'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 499 299 601 $'798 302'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 2 1000 502 $'504 0'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 498 499 498 $'996 0'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 199 498 600 $'697 102'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 499 599 599 $'1098 0'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 0 803 800 $'800 0'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 199 750 1000 $'949 250'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 801 500 498 $'1299 0'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 498 498 498 $'996 0'
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 201 202 1 $'202 0'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 202 1000 497 $'699 0'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 2 200 750 $'202 550'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 1000 249 999 $'1249 750'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 749 749 749 $'1498 0'
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 800 600 250 $'1050 0'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 499 299 603 $'798 304'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 501 748 748 $'1249 0'
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 501 502 748 $'1003 246'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 300 601 300 $'600 0'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 600 600 600 $'1200 0'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 599 701 802 $'1300 101'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 0 200 800 $'200 600'
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 700 700 700 $'1400 0'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 999 601 599 $'1598 0'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 497 200 999 $'697 799'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 1000 699 502 $'1502 0'
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 501 599 800 $'1100 201'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 800 600 600 $'1400 0'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 499 498 700 $'997 202'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 501 996 502 $'1003 0'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 601 802 198 $'799 0'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 749 500 500 $'1249 0'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 1000 200 1 $'1001 0'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 502 1000 1000 $'1502 0'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 801 997 599 $'1400 0'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 502 500 503 $'1002 3'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 249 802 249 $'498 0'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 498 0 800 $'498 800'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 996 801 800 $'1796 0'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 502 701 701 $'1203 0'
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 499 298 251 $'750 0'
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 999 801 998 $'1800 197'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 748 253 799 $'1001 546'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 250 251 250 $'500 0'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 500 499 0 $'500 0'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 996 499 499 $'1495 0'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 749 748 249 $'998 0'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 601 1000 699 $'1300 0'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 499 598 499 $'998 0'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 202 502 501 $'703 0'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 600 299 751 $'899 452'
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 251 500 202 $'453 0'
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 700 750 300 $'1000 0'
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 253 600 700 $'853 100'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 600 601 2 $'602 0'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 799 250 799 $'1049 549'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 600 601 249 $'849 0'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 600 299 299 $'899 0'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 251 1000 251 $'502 0'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 504 751 751 $'1255 0'
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 498 198 749 $'696 551'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 799 250 1 $'800 0'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 201 250 503 $'451 253'
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 501 502 600 $'1003 98'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 997 998 999 $'1995 1'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 600 202 2 $'602 0'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 499 801 501 $'1000 0'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 699 802 801 $'1500 0'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 1 599 1 $'2 0'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 499 599 3 $'502 0'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 799 799 799 $'1598 0'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 600 201 201 $'801 0'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 1000 600 600 $'1600 0'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 0 1000 0 $'0 0'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 1000 1000 0 $'1000 0'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 0 0 1000 $'0 1000'
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 300 600 600 $'900 0'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 500 1000 0 $'500 0'
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 600 700 600 $'1200 0'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 250 750 250 $'500 0'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 299 701 200 $'499 0'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 1000 500 800 $'1500 300'
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 700 702 600 $'1300 0'
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 200 500 498 $'698 0'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 299 499 800 $'798 301'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 800 300 299 $'1099 0'
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 200 498 498 $'698 0'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 500 299 800 $'799 501'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 999 1000 702 $'1701 0'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 301 600 600 $'901 0'
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 1000 800 800 $'1800 0'
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 1000 600 0 $'1000 0'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 800 200 800 $'1000 600'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 800 300 200 $'1000 0'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 800 300 250 $'1050 0'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 700 499 600 $'1199 101'
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 800 701 200 $'1000 0'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 500 800 499 $'999 0'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 498 500 700 $'998 200'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 199 800 500 $'699 0'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 250 750 499 $'749 0'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 299 499 300 $'599 0'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 499 499 801 $'998 302'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 498 497 200 $'698 0'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 500 300 300 $'800 0'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 299 499 299 $'598 0'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 200 500 497 $'697 0'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 700 701 750 $'1401 49'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 750 250 251 $'1000 1'
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 1000 200 1000 $'1200 800'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 1000 599 500 $'1500 0'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 799 499 499 $'1298 0'
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 251 300 199 $'450 0'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 800 500 800 $'1300 300'
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 299 300 300 $'599 0'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 300 200 800 $'500 600'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 497 200 497 $'697 297'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 200 800 800 $'1000 0'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 501 299 800 $'800 501'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 199 999 999 $'1198 0'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 300 600 601 $'900 1'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 499 499 799 $'998 300'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 600 800 600 $'1200 0'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 200 500 1000 $'700 500'
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 500 599 500 $'1000 0'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 999 0 1000 $'999 1000'
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 199 299 299 $'498 0'
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 700 702 801 $'1402 99'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 800 497 702 $'1297 205'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 750 298 299 $'1048 1'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 250 499 499 $'749 0'
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 701 1000 700 $'1401 0'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 500 800 700 $'1200 0'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 600 599 600 $'1199 1'
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 500 250 498 $'750 248'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 799 499 799 $'1298 300'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 200 199 1000 $'399 801'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 499 800 800 $'1299 0'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 200 497 200 $'400 0'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 199 298 299 $'497 1'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 199 1000 0 $'199 0'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 199 500 700 $'699 200'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 1000 600 498 $'1498 0'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 599 499 800 $'1098 301'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 499 501 499 $'998 0'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 299 1000 0 $'299 0'
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 300 300 300 $'600 0'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 299 701 599 $'898 0'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 199 198 199 $'397 1'
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 501 496 200 $'701 0'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 801 750 498 $'1299 0'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 251 0 0 $'251 0'
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 500 999 999 $'1499 0'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 999 999 702 $'1701 0'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 200 199 200 $'399 1'
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 999 701 700 $'1699 0'
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 799 300 800 $'1099 500'
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 700 701 700 $'1400 0'
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 500 499 499 $'999 0'
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 601 1000 800 $'1401 0'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 801 200 801 $'1001 601'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 999 599 500 $'1499 0'
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 600 198 799 $'798 601'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 1000 1000 495 $'1495 0'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 799 199 500 $'998 301'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 800 301 600 $'1101 299'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 500 301 500 $'801 199'
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 298 800 298 $'596 0'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 800 200 700 $'1000 500'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 501 799 799 $'1300 0'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 298 800 599 $'897 0'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 251 300 0 $'251 0'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 1000 199 251 $'1199 52'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 498 1000 799 $'1297 0'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 999 702 700 $'1699 0'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 300 1000 1000 $'1300 0'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 252 300 0 $'252 0'
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 500 1000 799 $'1299 0'
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 300 301 300 $'600 0'
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 500 1000 199 $'699 0'
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 702 800 800 $'1502 0'
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 500 299 300 $'799 1'
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 701 700 801 $'1401 101'
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 999 600 600 $'1599 0'
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 0 601 498 $'498 0'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 299 1000 1 $'300 0'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 502 701 599 $'1101 0'
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 500 801 800 $'1300 0'
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 800 500 801 $'1300 301'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 1000 799 500 $'1500 0'
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 199 200 199 $'398 0'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 199 0 199 $'199 199'
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 801 702 801 $'1503 99'
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 999 600 999 $'1599 399'
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 199 749 499 $'698 0'
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 301 300 301 $'601 1'
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 700 298 702 $'998 404'
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 300 300 502 $'600 202'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 801 703 800 $'1504 97'
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 200 199 497 $'399 298'
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 749 299 800 $'1048 501'
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 250 500 499 $'749 0'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 501 703 500 $'1001 0'
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 702 1000 1000 $'1702 0'
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 800 199 800 $'999 601'
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 700 600 600 $'1300 0'
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 600 599 599 $'1199 0'
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 999 999 1000 $'1998 1'
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 1000 200 799 $'1200 599'
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 999 800 750 $'1749 0'
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 299 298 701 $'597 403'
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 200 301 801 $'501 500'
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 502 500 502 $'1002 2'
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 250 500 498 $'748 0'
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 199 198 198 $'397 0'
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 800 199 250 $'999 51'
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 252 300 299 $'551 0'
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 701 250 700 $'951 450'
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 500 499 800 $'999 301'
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 0 0 500 $'0 500'
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 250 499 198 $'448 0'
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 300 599 300 $'600 0'
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 499 703 499 $'998 0'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 499 801 999 $'1300 198'
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 499 500 499 $'998 0'
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 800 300 497 $'1100 197'
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 500 299 801 $'799 502'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 999 200 999 $'1199 799'
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 1000 499 499 $'1499 0'
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 201 200 799 $'401 599'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 199 601 500 $'699 0'
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 600 1000 0 $'600 0'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 201 200 499 $'401 299'
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 1000 199 298 $'1199 99'
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 0 200 0 $'0 0'
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 252 300 253 $'505 0'
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 300 0 200 $'300 200'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 200 499 201 $'401 0'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 1000 199 499 $'1199 300'
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 301 0 500 $'301 500'
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 300 800 300 $'600 0'
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 1000 749 1000 $'1749 251'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 599 500 500 $'1099 0'
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 251 800 800 $'1051 0'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 800 496 702 $'1296 206'
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 199 601 199 $'398 0'
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 298 496 298 $'596 0'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 299 300 0 $'299 0'
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 201 499 799 $'700 300'
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 700 500 599 $'1200 99'
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 501 802 801 $'1302 0'
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 750 249 251 $'999 2'
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 497 298 750 $'795 452'
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 503 701 599 $'1102 0'
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 500 799 500 $'1000 0'
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 500 599 599 $'1099 0'
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 504 250 504 $'754 254'
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 601 299 1 $'602 0'
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 602 500 601 $'1102 101'
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 502 502 502 $'1004 0'
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 300 701 700 $'1000 0'
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 299 799 500 $'799 0'
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 198 198 198 $'396 0'
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 504 200 500 $'704 300'
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 502 0 0 $'502 0'
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 600 699 600 $'1200 0'
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 600 700 602 $'1202 0'
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 301 499 301 $'602 0'
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 200 1000 200 $'400 0'
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 200 500 299 $'499 0'
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 500 499 500 $'999 1'
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 499 301 499 $'800 198'
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 500 298 800 $'798 502'
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 500 800 800 $'1300 0'
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 701 600 700 $'1301 100'
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 999 500 799 $'1499 299'
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 300 199 198 $'498 0'
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 200 201 199 $'399 0'
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 199 250 499 $'449 249'
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 702 749 701 $'1403 0'
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 600 999 999 $'1599 0'
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 801 500 801 $'1301 301'
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 299 599 299 $'598 0'
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 200 800 799 $'999 0'
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 799 198 301 $'997 103'
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 600 700 699 $'1299 0'
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 1000 199 300 $'1199 101'
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 199 496 599 $'695 103'
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 599 499 499 $'1098 0'
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 502 500 500 $'1002 0'
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 1000 199 999 $'1199 800'
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 502 498 498 $'1000 0'
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 495 500 1000 $'995 500'
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 299 299 299 $'598 0'
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 299 298 1 $'300 0'
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 300 600 599 $'899 0'
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 503 503 503 $'1006 0'
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 505 504 504 $'1009 0'
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 497 253 498 $'750 245'
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 600 600 699 $'1200 99'
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 501 802 701 $'1202 0'
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 250 200 999 $'450 799'
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 1 300 0 $'1 0'
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 800 198 301 $'998 103'
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 701 702 1000 $'1403 298'
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 301 600 599 $'900 0'
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 197 498 198 $'395 0'
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 499 0 298 $'499 298'
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 502 300 300 $'802 0'
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 600 699 700 $'1299 1'
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 500 498 498 $'998 0'
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 999 800 800 $'1799 0'
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 199 499 301 $'500 0'
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 999 703 601 $'1600 0'
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 301 0 1000 $'301 1000'
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 701 599 197 $'898 0'
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 1000 1000 298 $'1298 0'
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 252 602 602 $'854 0'
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 199 198 699 $'397 501'
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 500 701 301 $'801 0'
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 602 750 602 $'1204 0'
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 799 998 300 $'1099 0'
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 500 799 505 $'1005 0'
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 497 504 298 $'795 0'
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 999 999 601 $'1600 0'
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 503 498 700 $'1001 202'
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 801 800 800 $'1601 0'
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 599 0 598 $'599 598'
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 299 499 499 $'798 0'
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 500 198 799 $'698 601'
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 198 198 599 $'396 401'
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 300 251 198 $'498 0'
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 201 499 499 $'700 0'
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 249 200 302 $'449 102'
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 0 800 800 $'800 0'
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 299 1 299 $'300 298'
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 200 750 496 $'696 0'
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 250 300 800 $'550 500'
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 748 748 748 $'1496 0'
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 298 499 499 $'797 0'
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 799 199 199 $'998 0'
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 499 201 201 $'700 0'
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 301 703 500 $'801 0'
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 497 500 700 $'997 200'
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 600 599 300 $'900 0'
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 599 802 499 $'1098 0'
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 299 801 300 $'599 0'
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 300 1 200 $'301 199'
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 250 500 497 $'747 0'
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 1000 799 799 $'1799 0'
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 199 500 199 $'398 0'
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 200 201 200 $'400 0'
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 501 500 801 $'1001 301'
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 505 699 700 $'1204 1'
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 701 1000 799 $'1500 0'
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 599 499 0 $'599 0'
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 701 801 701 $'1402 0'
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 200 749 499 $'699 0'
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 501 701 701 $'1202 0'
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 199 750 496 $'695 0'
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 252 251 198 $'450 0'
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 802 702 801 $'1504 99'
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 700 999 702 $'1402 0'
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 800 200 801 $'1000 601'
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 200 200 252 $'400 52'
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 750 498 801 $'1248 303'
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 1000 200 300 $'1200 100'
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 800 300 799 $'1100 499'
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 499 499 198 $'697 0'
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 299 298 299 $'597 1'
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 298 300 299 $'597 0'
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 699 598 599 $'1297 1'
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 198 799 799 $'997 0'
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 498 802 499 $'997 0'
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 253 602 602 $'855 0'
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 749 499 198 $'947 0'
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 699 700 599 $'1298 0'
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 303 500 500 $'803 0'
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 999 500 800 $'1499 300'
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 301 299 300 $'600 1'
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 599 500 501 $'1099 1'
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 498 497 496 $'994 0'
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 299 0 300 $'299 300'
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 200 999 998 $'1198 0'
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 251 249 251 $'500 2'
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 299 300 301 $'599 1'
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 703 701 599 $'1302 0'
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 300 201 499 $'501 298'
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 502 501 800 $'1003 299'
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 199 501 200 $'399 0'
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 750 499 198 $'948 0'
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 799 249 799 $'1048 550'
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 800 748 748 $'1548 0'
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 703 701 303 $'1006 0'
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 999 249 499 $'1248 250'
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 499 253 301 $'752 48'
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 600 999 749 $'1349 0'
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 0 499 799 $'499 300'
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 702 748 1000 $'1450 252'
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 999 702 799 $'1701 97'
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 0 300 498 $'300 198'
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 300 200 799 $'500 599'
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 497 497 497 $'994 0'
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 251 748 500 $'751 0'
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 798 799 799 $'1597 0'
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 801 800 799 $'1600 0'
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 199 501 199 $'398 0'
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 999 0 251 $'999 251'
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 701 750 499 $'1200 0'
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 504 250 250 $'754 0'
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 198 197 198 $'395 1'
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 199 499 199 $'398 0'
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 998 702 700 $'1698 0'
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 801 505 505 $'1306 0'
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 699 1000 700 $'1399 0'
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 500 0 199 $'500 199'
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 750 700 700 $'1450 0'
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 798 1000 1000 $'1798 0'
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 998 502 801 $'1500 299'
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 200 0 505 $'200 505'
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 599 497 599 $'1096 102'
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 1000 998 800 $'1800 0'
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 503 502 702 $'1005 200'
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 301 500 500 $'801 0'
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 798 801 800 $'1598 0'
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 502 501 502 $'1003 1'
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 1000 199 199 $'1199 0'
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 500 250 600 $'750 350'
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 999 299 301 $'1298 2'
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 501 500 250 $'751 0'
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 702 1000 700 $'1402 0'
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 501 499 500 $'1000 1'
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 700 600 200 $'900 0'
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 799 799 600 $'1399 0'
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 298 500 500 $'798 0'
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 501 498 199 $'700 0'
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 500 800 500 $'1000 0'
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 301 999 600 $'901 0'
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 496 497 700 $'993 203'
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 504 1 200 $'505 199'
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 501 303 801 $'804 498'
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 299 505 300 $'599 0'
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 500 299 500 $'799 201'
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 599 500 600 $'1099 100'
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 299 600 299 $'598 0'
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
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
