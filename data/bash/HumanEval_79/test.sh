source ./solution.sh

# check CASE DECIMAL EXPECTED
check() {
  local c=$1; shift
  local decimal=$1 expected=$2 got
  got=$(decimal_to_binary "$decimal")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: decimal_to_binary %s: got %q, expected %q\n' "$c" "$decimal" "$got" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'0' $'db0db'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'32' $'db100000db'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'103' $'db1100111db'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'15' $'db1111db'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'100001' $'db11000011010100001db'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'255' $'db11111111db'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'999999999' $'db111011100110101100100111111111db'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'1000000000000' $'db1110100011010100101001010001000000000000db'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'7' $'db111db'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'1023' $'db1111111111db'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'1' $'db1db'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'2' $'db10db'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'3' $'db11db'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'4' $'db100db'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'1000000000' $'db111011100110101100101000000000db'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'6' $'db110db'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'1000000001' $'db111011100110101100101000000001db'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'1000000000002' $'db1110100011010100101001010001000000000010db'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'5' $'db101db'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'100002' $'db11000011010100010db'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'100000' $'db11000011010100000db'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'1022' $'db1111111110db'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'8' $'db1000db'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'1000000002' $'db111011100110101100101000000010db'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'1024' $'db10000000000db'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'100003' $'db11000011010100011db'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'1000000000001' $'db1110100011010100101001010001000000000001db'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'999999998' $'db111011100110101100100111111110db'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'999999999999' $'db1110100011010100101001010000111111111111db'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'256' $'db100000000db'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'257' $'db100000001db'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'1021' $'db1111111101db'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'259' $'db100000011db'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'1000000000003' $'db1110100011010100101001010001000000000011db'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'1000000004' $'db111011100110101100101000000100db'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'1000000000004' $'db1110100011010100101001010001000000000100db'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'1000000000005' $'db1110100011010100101001010001000000000101db'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'1000000005' $'db111011100110101100101000000101db'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'9' $'db1001db'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'1000000000006' $'db1110100011010100101001010001000000000110db'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'260' $'db100000100db'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'1000000000007' $'db1110100011010100101001010001000000000111db'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'100004' $'db11000011010100100db'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'999999999998' $'db1110100011010100101001010000111111111110db'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'999999999997' $'db1110100011010100101001010000111111111101db'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'258' $'db100000010db'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'1000000000008' $'db1110100011010100101001010001000000001000db'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'1000000006' $'db111011100110101100101000000110db'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'45' $'db101101db'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'100005' $'db11000011010100101db'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'99999' $'db11000011010011111db'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'1025' $'db10000000001db'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'999999997' $'db111011100110101100100111111101db'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'999999996' $'db111011100110101100100111111100db'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'1000000003' $'db111011100110101100101000000011db'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'44' $'db101100db'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'43' $'db101011db'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'1000000007' $'db111011100110101100101000000111db'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'42' $'db101010db'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'999999995' $'db111011100110101100100111111011db'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'46' $'db101110db'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'47' $'db101111db'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'254' $'db11111110db'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'10' $'db1010db'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'999999994' $'db111011100110101100100111111010db'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'28' $'db11100db'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'1000000000009' $'db1110100011010100101001010001000000001001db'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'100007' $'db11000011010100111db'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'41' $'db101001db'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'1020' $'db1111111100db'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'27' $'db11011db'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'1026' $'db10000000010db'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'23' $'db10111db'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'999999999996' $'db1110100011010100101001010000111111111100db'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'253' $'db11111101db'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'100006' $'db11000011010100110db'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'38' $'db100110db'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'100008' $'db11000011010101000db'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'39' $'db100111db'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'100009' $'db11000011010101001db'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'1027' $'db10000000011db'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'261' $'db100000101db'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'26' $'db11010db'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'1019' $'db1111111011db'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'1000000008' $'db111011100110101100101000001000db'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'11' $'db1011db'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'251' $'db11111011db'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'1018' $'db1111111010db'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'48' $'db110000db'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'22' $'db10110db'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'99998' $'db11000011010011110db'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'21' $'db10101db'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'40' $'db101000db'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'37' $'db100101db'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'20' $'db10100db'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'100011' $'db11000011010101011db'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'262' $'db100000110db'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'25' $'db11001db'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'1028' $'db10000000100db'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'24' $'db11000db'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'999999993' $'db111011100110101100100111111001db'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'274877906943' $'db11111111111111111111111111111111111111db'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'9223372036854775807' $'db111111111111111111111111111111111111111111111111111111111111111db'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'10000000000000000000000000000001' $'db1111110001101111011111000100000001000101100000010010001010010110010011010000000000000000000000000000001db'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'8892743' $'db100001111011000101000111db'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'1000' $'db1111101000db'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'274877906942' $'db11111111111111111111111111111111111110db'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'10000000000000000000000000000002' $'db1111110001101111011111000100000001000101100000010010001010010110010011010000000000000000000000000000010db'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'8892742' $'db100001111011000101000110db'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'8892740' $'db100001111011000101000100db'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'8892744' $'db100001111011000101001000db'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'10000000000000000000000000000003' $'db1111110001101111011111000100000001000101100000010010001010010110010011010000000000000000000000000000011db'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'8892745' $'db100001111011000101001001db'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'8892741' $'db100001111011000101000101db'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'999' $'db1111100111db'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'8892739' $'db100001111011000101000011db'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'274877906941' $'db11111111111111111111111111111111111101db'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'274877906940' $'db11111111111111111111111111111111111100db'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'998' $'db1111100110db'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'9223372036854775806' $'db111111111111111111111111111111111111111111111111111111111111110db'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'10000000000000000000000000000000' $'db1111110001101111011111000100000001000101100000010010001010010110010011010000000000000000000000000000000db'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'274877906939' $'db11111111111111111111111111111111111011db'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'1001' $'db1111101001db'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'1002' $'db1111101010db'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'9223372036854775808' $'db1000000000000000000000000000000000000000000000000000000000000000db'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'274877906938' $'db11111111111111111111111111111111111010db'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'8892737' $'db100001111011000101000001db'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'8892746' $'db100001111011000101001010db'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'8892747' $'db100001111011000101001011db'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'274877906944' $'db100000000000000000000000000000000000000db'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'1003' $'db1111101011db'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'9223372036854775805' $'db111111111111111111111111111111111111111111111111111111111111101db'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'252' $'db11111100db'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'8892748' $'db100001111011000101001100db'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'997' $'db1111100101db'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'274877906937' $'db11111111111111111111111111111111111001db'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'8892736' $'db100001111011000101000000db'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'274877906945' $'db100000000000000000000000000000000000001db'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'9223372036854775809' $'db1000000000000000000000000000000000000000000000000000000000000001db'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'274877906936' $'db11111111111111111111111111111111111000db'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'274877906946' $'db100000000000000000000000000000000000010db'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'8892735' $'db100001111011000100111111db'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'8892738' $'db100001111011000101000010db'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'1004' $'db1111101100db'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'10000000000000000000000000000004' $'db1111110001101111011111000100000001000101100000010010001010010110010011010000000000000000000000000000100db'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'996' $'db1111100100db'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'10000000000000000000000000000005' $'db1111110001101111011111000100000001000101100000010010001010010110010011010000000000000000000000000000101db'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'8892750' $'db100001111011000101001110db'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'8892749' $'db100001111011000101001101db'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'1006' $'db1111101110db'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'8892751' $'db100001111011000101001111db'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'99' $'db1100011db'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'98' $'db1100010db'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'9999999999999999999999999999999' $'db1111110001101111011111000100000001000101100000010010001010010110010011001111111111111111111111111111111db'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'92' $'db1011100db'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'1005' $'db1111101101db'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'9999999999999999999999999999998' $'db1111110001101111011111000100000001000101100000010010001010010110010011001111111111111111111111111111110db'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'8892752' $'db100001111011000101010000db'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'1007' $'db1111101111db'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'9223372036854775804' $'db111111111111111111111111111111111111111111111111111111111111100db'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'995' $'db1111100011db'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'16' $'db10000db'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'263' $'db100000111db'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'53' $'db110101db'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'30' $'db11110db'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'274877906947' $'db100000000000000000000000000000000000011db'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'29' $'db11101db'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'9223372036854775810' $'db1000000000000000000000000000000000000000000000000000000000000010db'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'67' $'db1000011db'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'66' $'db1000010db'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'9223372036854775811' $'db1000000000000000000000000000000000000000000000000000000000000011db'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'9999999999999999999999999999997' $'db1111110001101111011111000100000001000101100000010010001010010110010011001111111111111111111111111111101db'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'63' $'db111111db'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'9999999999999999999999999999996' $'db1111110001101111011111000100000001000101100000010010001010010110010011001111111111111111111111111111100db'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'81' $'db1010001db'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'82' $'db1010010db'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'80' $'db1010000db'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'68' $'db1000100db'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'9223372036854775812' $'db1000000000000000000000000000000000000000000000000000000000000100db'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'31' $'db11111db'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'83' $'db1010011db'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'79' $'db1001111db'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'62' $'db111110db'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'61' $'db111101db'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'84' $'db1010100db'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'65' $'db1000001db'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'60' $'db111100db'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'9223372036854775813' $'db1000000000000000000000000000000000000000000000000000000000000101db'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'250' $'db11111010db'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'249' $'db11111001db'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'9999999999999999999999999999995' $'db1111110001101111011111000100000001000101100000010010001010010110010011001111111111111111111111111111011db'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'85' $'db1010101db'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'89' $'db1011001db'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'9223372036854775814' $'db1000000000000000000000000000000000000000000000000000000000000110db'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'49' $'db110001db'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'78' $'db1001110db'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'50' $'db110010db'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'88' $'db1011000db'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'33' $'db100001db'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'90' $'db1011010db'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
echo OK
