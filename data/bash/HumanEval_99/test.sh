source ./solution.sh

# check CASE VALUE EXPECTED
check() {
  local c=$1; shift
  local value=$1 expected=$2 got
  got=$(closest_integer "$value")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: closest_integer %q: got %q, expected %q\n' \
      "$c" "$value" "$got" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'10' $'10'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'14.5' $'15'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'-15.5' $'-16'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'15.3' $'15'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'0' $'0'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'-2.8' $'-3'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'3.6' $'4'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'5.5' $'6'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'-6.5' $'-7'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'0.5' $'1'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'1.6' $'2'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'-1.6' $'-2'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'0.0003' $'0'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'99.99' $'100'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'-99.99' $'-100'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'-99.9' $'-100'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'00' $'0'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'999.99' $'1000'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'99.9999' $'100'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'99.999' $'100'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'9.999' $'10'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'999.999' $'1000'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'000' $'0'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'09.99900' $'10'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'-999.99' $'-1000'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'99.9' $'100'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'-99' $'-99'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'-6.' $'-6'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'0900' $'900'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'0000' $'0'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'-6.00000' $'-6'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'6' $'6'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'-999' $'-999'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'999' $'999'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'11.6' $'12'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'-6.00099900' $'-6'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'111.6' $'112'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'00900' $'900'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'-66.' $'-66'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'11.' $'11'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'-9111.699' $'-9112'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'-6.65' $'-7'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'5' $'5'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'0009000' $'9000'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'-99.' $'-99'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'-9.' $'-9'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'-99000' $'-99000'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'-5' $'-5'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'900.999' $'901'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'911.600' $'912'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'-66666.' $'-66666'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'-9111.6919' $'-9112'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'999.9999' $'1000'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'-090109111.6919' $'-90109112'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'-9111.19' $'-9111'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'009090' $'9090'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'-6.000999006' $'-6'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'9999.99' $'10000'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'0009000000' $'9000000'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'-91111.691' $'-91112'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'999000.999' $'999001'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'-6.00' $'-6'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'-6.000999900' $'-6'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'-090109111.6919999' $'-90109112'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'-6.9096' $'-7'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'911' $'911'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'-6.000000' $'-6'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'-666666.' $'-666666'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'66666.' $'66666'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'9999.9999' $'10000'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'9.9' $'10'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'1' $'1'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'999.99999' $'1000'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'-699.990' $'-700'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'-66.6000' $'-67'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'9999' $'9999'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'00090000' $'90000'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'0099090' $'99090'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'00009000' $'9000'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'9' $'9'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'-919' $'-919'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'000600' $'600'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'-9900' $'-9900'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'00090099990' $'90099990'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'-6666666.' $'-6666666'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'.9096' $'1'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'00090000000' $'90000000'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'00600' $'600'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'9.9999' $'10'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'111.' $'111'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'99' $'99'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'00090000009.999000' $'90000010'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'-6999.99000' $'-7000'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'0.000' $'0'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'000900' $'900'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'-66666666.' $'-66666666'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'000900000000' $'900000000'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'-9111191.691' $'-9111192'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'99990099090.99' $'99990099091'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'99999' $'99999'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'0090900' $'90900'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'-60.00099900' $'-60'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'-66966666.' $'-66966666'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'-111.900090099990900' $'-112'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'-54.9999' $'-55'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'0.0001' $'0'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'12345678.54321' $'12345679'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'-87654321.12345' $'-87654321'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'0.0000000009' $'0'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'1.234567890000000001' $'1'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'-1.234567890000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'-5.5' $'-6'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'1.2345678900040000001' $'1'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'0.00000000009' $'0'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'0.000000000009' $'0'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'0.9' $'1'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'-787654321.12345' $'-787654321'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'1.0001' $'1'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'1.01' $'1'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'-87654321.123345' $'-87654321'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'4.9999' $'5'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'11' $'11'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'10.2345678900000000001' $'10'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'10.23456789000000000001' $'10'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'1.0' $'1'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'-187654321.123345' $'-187654321'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'1.' $'1'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'-51.234567890000000001' $'-51'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'0.09' $'0'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'-9' $'-9'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'-51.2354567890000000001' $'-51'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'0.' $'0'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'1.001' $'1'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'1.011' $'1'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'-51.27890000000001' $'-51'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'5.55' $'6'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'-91.01' $'-91'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'-87654321.212345' $'-87654321'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'-51.278900000000001' $'-51'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'10.234567890000000000091' $'10'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'0.000000000000' $'0'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'11.99' $'12'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'55.5' $'56'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'1.00001' $'1'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'-51.278590000000001' $'-51'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'0.00000000' $'0'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'1234567821' $'1234567821'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'111' $'111'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'01' $'1'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'-51.1234567890000000001' $'-51'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'11.9' $'12'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'-5787654321.12345' $'-5787654321'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'1.00' $'1'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'1111' $'1111'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'00.0000000000000' $'0'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'-599.5' $'-600'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'001' $'1'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'00.00000000000000' $'0'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'11111' $'11111'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'0.0000000010' $'0'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'10.23456789000000000011101' $'10'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'911.99' $'912'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'10.23456789000000011111000091' $'10'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'111111' $'111111'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'10.00001' $'10'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'000.000000000000000' $'0'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'-51.123456789001111100000001' $'-51'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'-91.' $'-91'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'00000000' $'0'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'0.0000000000000' $'0'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'10001' $'10001'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'-511.23545678900000500001' $'-511'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'-687654321.12345' $'-687654321'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'-578000000007654321.12345' $'-578000000007654321'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'-51.1223456789001111100000001' $'-51'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'-5780000000076254321.162345' $'-5780000000076254321'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'-01.234567890000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'0.0' $'0'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'000.00000000000000000' $'0'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'-687654321.152345' $'-687654321'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'-5787.12345' $'-5787'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'10.2345678900000001' $'10'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'5.555' $'6'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'1111.' $'1111'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'00.0001' $'0'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'-54.99999' $'-55'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'1111111' $'1111111'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'1.1001' $'1'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'-51.2345678900000002001' $'-51'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'0.011111' $'0'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'12534567821' $'12534567821'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'1.0000011' $'1'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'9111.9900' $'9112'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'1000101' $'1000101'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'12345678.521' $'12345679'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'1.0111' $'1'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'10.234567890000001' $'10'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'555.5' $'556'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'-51.20000000001' $'-51'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'101.234567890000001' $'101'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'1.0099' $'1'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'911001.99' $'911002'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'-787654321.12' $'-787654321'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'1.00111' $'1'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'-54.999' $'-55'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'-191.01' $'-191'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'-5780007.12345' $'-5780007'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'-7876521.12345' $'-7876521'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'-599' $'-599'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'0010.234567890000000000091000000' $'10'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'1.000001' $'1'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'125345678221' $'125345678221'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'10.0000000010' $'10'
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'-687654321.122345' $'-687654321'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'-5780017.12345' $'-5780017'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'1.10001010' $'1'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'100001' $'100001'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'111.9' $'112'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'-51.12340001' $'-51'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'10.234567890000000001' $'10'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'91000000' $'91000000'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'99.99999' $'100'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'10.21' $'10'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'9911.99' $'9912'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'-051.278900000000001' $'-51'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'11100' $'11100'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'-5787.122345' $'-5787'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'4.94999' $'5'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'-051.123456789001111100000001' $'-51'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'10.234556789000000000011101' $'10'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'1.1001010' $'1'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'12534567' $'12534567'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'000000000' $'0'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'-511.235456789000005000001' $'-511'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'00.' $'0'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'-51.2789000' $'-51'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'101' $'101'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'0101' $'101'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'125345678.521' $'125345679'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'123456782101.2345678900000011' $'123456782101'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'654321.12345' $'654321'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'-6876542345' $'-6876542345'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'0111111101' $'111111101'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'-87654321.123485' $'-87654321'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'-0051.123456789001111100000001' $'-51'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'1.000011011' $'1'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'-51.1234001' $'-51'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'-57008000000007654321.12345' $'-57008000000007654321'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'-5780000000076254654321.123452345' $'-5780000000076254654321'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'11111111' $'11111111'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'-876514321.212345' $'-876514321'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'9911.919' $'9912'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'-00.55' $'-1'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'94.9999' $'95'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'-570080000000076543221.12345' $'-570080000000076543221'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'55' $'55'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'000.0000000000000000' $'0'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'-57817654321.12345' $'-57817654321'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'1.00111100015' $'1'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'-0000921.12345' $'-921'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'-5700800.12345' $'-5700800'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'00.000001' $'0'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'111111111' $'111111111'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'9100' $'9100'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'995' $'995'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'-51.279989000' $'-51'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'-0.000000000099599' $'0'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'10.2345567890000000000111091001' $'10'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'10.000001' $'10'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'-876543345' $'-876543345'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'10.234556789000000011101' $'10'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'-5787.123345' $'-5787'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'10.234567890001' $'10'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'10.2345567189000000000011101' $'10'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'0000.0000' $'0'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'3231.12345' $'3231'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'601111111101345' $'601111111101345'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'-876000.000000000000000543345' $'-876000'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'94999' $'94999'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'00.000000000000011111' $'0'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'1111111111' $'1111111111'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'0.1011111' $'0'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'10.2345678900000011' $'10'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'10.23456789000000001' $'10'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'100011.0011110001501' $'100011'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'12345678.543211' $'12345679'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'-55.5' $'-56'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'011' $'11'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'-27890000000001' $'-27890000000001'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'0010.234567890000000601111111101345000091000000' $'10'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'11.1011' $'11'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'-87654' $'-87654'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'-26876542345' $'-26876542345'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'-9599.5' $'-9600'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'0101.234567890000001' $'101'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'109100' $'109100'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'-5787.123' $'-5787'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'10.23000091' $'10'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'990.001' $'990'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'-87654321.1213485' $'-87654321'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'5125345678215' $'5125345678215'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'111.10111' $'111'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'111.5510111' $'112'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'125345678221111' $'125345678221111'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'9955' $'9955'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'-574321.12345' $'-574321'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'-51.02789000' $'-51'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'-5.55' $'-6'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'-8761.0154' $'-8761'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'1911.9925345678221' $'1912'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'-68765424345' $'-68765424345'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'11.00001000' $'11'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'-51.2785900000000001' $'-51'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'9995100' $'9995100'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'123475678.521' $'123475679'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'0.000000' $'0'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'000.' $'0'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'-59654321.12345' $'-59654321'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'-2687654245' $'-2687654245'
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'-278900000' $'-278900000'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'1000.00000000000000001111' $'1000'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'-26876540010.234567890000000010000002345' $'-26876540010'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'-57101817654321.12345' $'-57101817654321'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'5.5125345678215555' $'6'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'1000012345678.5432111' $'1000012345679'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'-51.1234567890011111000000' $'-51'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'4.994999' $'5'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'1.00111101' $'1'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'494.9999' $'495'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'94.99999' $'95'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'654321.123345' $'654321'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'.12345' $'0'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'-9999955' $'-9999955'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'-57121.12345' $'-57121'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'-99999955' $'-99999955'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'-51.23456789000000002001' $'-51'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'654321.122345' $'654321'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'-51234567820.10111111' $'-51234567820'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'111.1' $'111'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'-57121.125345' $'-57121'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'604555.55' $'604556'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'000.0001253456700000000000000' $'0'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'-151.0279000' $'-151'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'1001' $'1001'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'10.001' $'10'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'-9999995' $'-9999995'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'0010.2345678900000000091000000' $'10'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'00125345678.521000000' $'125345679'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'-8769955543345' $'-8769955543345'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'10.2300' $'10'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'-99999995' $'-99999995'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'-51.12314567890011111000500001' $'-51'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'0000.' $'0'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'1100010.234567890001' $'1100010'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'0.0111011' $'0'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'-00009121.12345' $'-9121'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'5.5551' $'6'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'-51.1234567890011511100000001' $'-51'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'11001' $'11001'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'10.234569100000078900000000001' $'10'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'99501015' $'99501015'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'0000.00000' $'0'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'-51.27859000000001' $'-51'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'-268555.576542345' $'-268556'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'10.234100015678900000011' $'10'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'1111.5510111' $'1112'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'-0.00000099599' $'0'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'00000.0000' $'0'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'-.27859000000001' $'0'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'-154.949990' $'-155'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'1.0011110' $'1'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'1000.000125345670000000000000011111' $'1000'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'12345678.5251' $'12345679'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'1100010.2934567890001' $'1100010'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'1111.11011' $'1111'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'5.51253345678215555' $'6'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'94.99991111119' $'95'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'111.511' $'112'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'0.00000099550009' $'0'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'00.00001' $'0'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'-876543211001.123345' $'-876543211001'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'99.001' $'99'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'0.011' $'0'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'110.00001' $'110'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'0.0000000000099' $'0'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'10001011' $'10001011'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'0.00000000010' $'0'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'-51.202789000' $'-51'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'12345678.5431' $'12345679'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'111001' $'111001'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'10.230' $'10'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'-91.011' $'-91'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'1911.99253452678221' $'1912'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'-51.2729989000' $'-51'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'110010.9' $'110011'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'9911.999' $'9912'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'11.000001000' $'11'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'9911999' $'9911999'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'6045555.55' $'6045556'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'01111111101' $'1111111101'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'-51.2789000000001' $'-51'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'-9991.011' $'-9991'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'0.0000000' $'0'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'-187654321.1345' $'-187654321'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'-268765410.000001245' $'-268765410'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'1000101.0011110001501' $'1000101'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'10.2341006015678900000011' $'10'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'1253456782211111.0' $'1253456782211111'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'9499' $'9499'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'5123475678.521' $'5123475679'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'19111.99253452678221' $'19112'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'10.12345678900000000001' $'10'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'1111.50111' $'1112'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'-876514321.21234' $'-876514321'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'789000001.123345' $'789000001'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'-051.02789000' $'-51'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'-2687654235' $'-2687654235'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'10011' $'10011'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'9911.9999' $'9912'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'-5787.1233' $'-5787'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'1909100' $'1909100'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'-51.23001' $'-51'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'1000.000000000000000001111' $'1000'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'.011' $'0'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'-51.027890000' $'-51'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'-268765421.0000145' $'-268765421'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'-999.011' $'-999'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'100.001' $'100'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'-999999955' $'-999999955'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'0.000000000000000000000000000000000000000000000000000000000000000000000000000001' $'0'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000' $'1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'-1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000' $'-1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'-0.000000000000000000000000000000000000000000000000000000000000000000000000000000001' $'0'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'-0' $'0'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'-0.5' $'-1'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'9999999999999999999999999999999999999999999999999999999999999.5' $'10000000000000000000000000000000000000000000000000000000000000'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'-9999999999999999999999999999999999999999999999999999999999999.5' $'-10000000000000000000000000000000000000000000000000000000000000'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'0.00001' $'0'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'-1.23405678900000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'-8761.12345' $'-8761'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'-1.2034567890000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'-454.9999' $'-455'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'1.2345607890000000001' $'1'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'-1.201345678900000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'-1.2013456789000000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'-876544321.12345' $'-876544321'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'1.2345678900000000001' $'1'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'-876654321.12345' $'-876654321'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'-1.20134560789000000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'1.23456078900000000001' $'1'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'-8765421.12345' $'-8765421'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'-2345' $'-2345'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'-234' $'-234'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'-1.2345607890000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'0.000001' $'0'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'-87654432.12345' $'-87654432'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'-1' $'-1'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'-1.20134567890000000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'-54.9' $'-55'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'-454.59999' $'-455'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'-1.234056789000000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'-1.20134567899000000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'-1.2013945678900000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'-1.20345672890000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'12678.54321' $'12679'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'-1.234055670001' $'-1'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'.5' $'1'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'-24345' $'-24345'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'12678.254321' $'12678'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'12678.543251' $'12679'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'-2334' $'-2334'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'-23' $'-23'
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'-1.2340567890000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'-87565421.12345' $'-87565421'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'-1.20304567890000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'-1.2034567890001' $'-1'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'-1.201345678900000000000091' $'-1'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'-243545' $'-243545'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'-11.234055670001' $'-11'
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'1.230456789000000001' $'1'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'-1.230304567890000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'-21.23456789000000000013' $'-21'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'-1.201394567890000001' $'-1'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'-1.20134567899000000000' $'-1'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'-454.' $'-454'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'-1.23405567000' $'-1'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'-1.203045678900000000901' $'-1'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'00.0000000009' $'0'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'-1.203456728900000000401' $'-1'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'-234523' $'-234523'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'126784.2544321' $'126784'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'-1.234560789000000000010000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'-41.20134560789000000000001' $'-41'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'-245' $'-245'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'-23412345678.54321' $'-23412345679'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'-2344' $'-2344'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'1.237890000000001' $'1'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'9999.99999' $'10000'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'-2234' $'-2234'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'-87654321.121345' $'-87654321'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'1.234560789000000000091' $'1'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'000001' $'1'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'-1.2013456780900000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'000000' $'0'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'-1.2013456078900000300' $'-1'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'00.00000000009' $'0'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'-1.2303045678900000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'-875654221.12345' $'-875654221'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'12678.5432' $'12679'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'-2435545' $'-2435545'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'0.0000001' $'0'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'-22234' $'-22234'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'-1.2345607890000000000100000700001' $'-1'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'-1.2303045067890000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'-1.23456078900100000000100000700001' $'-1'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'-222324' $'-222324'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'-1.20134567809000000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'-1.230304501' $'-1'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'-2' $'-2'
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'-1.2030456708900000000901' $'-1'
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'-8235412345678.5' $'-8235412345679'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'-87654321.123450000000' $'-87654321'
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'-876654321.125345' $'-876654321'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'-2312678.54325134' $'-2312679'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'-1.2345678900000050001' $'-1'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'123456678.54321' $'123456679'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'-1.23405670001' $'-1'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'-1.203456724890000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'-1.201345678900000000000000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'-2223224' $'-2223224'
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'99999.99999' $'100000'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'-200.00000000009' $'-200'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'-24' $'-24'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'-1.23400000000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'-87654321.1213435' $'-87654321'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'999999999' $'999999999'
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'-8745' $'-8745'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'-23434' $'-23434'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'-22324' $'-22324'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'-323' $'-323'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'-22434' $'-22434'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'-1.20139456789000000050001' $'-1'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'0.000000009009' $'0'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'-541.234567890000000000199999' $'-541'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'-8745654221.12345' $'-8745654221'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'00005' $'5'
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'-2312678.543251334' $'-2312679'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'-24512345678.54321' $'-24512345679'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'999999.99999' $'1000000'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'-10.00001' $'-10'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'-1.201' $'-1'
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'123456678.543221' $'123456679'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'-1.23456078900000050001' $'-1'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'-8235412345678.25' $'-8235412345678'
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'-22' $'-22'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'99.999999' $'100'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'-31.2303045067890000000001' $'-31'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'999999.999999' $'1000000'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'00999.999990001' $'1000'
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'-1.20131' $'-1'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'1.234560789000000000001' $'1'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'-87654432.1234' $'-87654432'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'1.2345607890000000000091' $'1'
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'1234566678.543221' $'1234566679'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'-87654432.212345' $'-87654432'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'-1.234056711' $'-1'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'-299.9999992434' $'-300'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'-1.23030450678900000030001' $'-1'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'-1.23456078900000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'-454.59' $'-455'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'-1.2034567289000200000401' $'-1'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'-1.234105678900000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'-5.555' $'-6'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'-87654321.12145' $'-87654321'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'-877654321.12345' $'-877654321'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'-2434123456738.54321' $'-2434123456739'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'39456789009000000001' $'39456789009000000001'
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'-1.201345670809000000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'-11.201' $'-11'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'-224' $'-224'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'-544.95999' $'-545'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'-1.2101' $'-1'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'-1.2013456708090008000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'-243554500' $'-243554500'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'-876754321.12134335' $'-876754321'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'-5944.95999' $'-5945'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'1.23456078900000000000091' $'1'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'000.00000000009' $'0'
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'-41.0000001' $'-41'
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'1.234560578900000000001' $'1'
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'-87456542121.12345' $'-87456542121'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'-24341' $'-24341'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'1.234560789000000000000091' $'1'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'-1.23030567890000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'1.2345060578900000000001' $'1'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'-1.2013435678900000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'-1.230305678890000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'1.234500000' $'1'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'-1.23900000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'-875654221.123445' $'-875654221'
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'-1.2341050678900000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'-8890090000000013435' $'-8890090000000013435'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'-1.201394567890' $'-1'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'-1.2021345678900000000000000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'1.23457890000000001' $'1'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'-1.2034567289' $'-1'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'-876543211.121345' $'-876543211'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'1.23435678900000000001' $'1'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'-1.230405670001' $'-1'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'-5000054.99999' $'-5000055'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'-872654321.121345' $'-872654321'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'-1.203456728890000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'-1.2013645678900000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'-88990090000000013435' $'-88990090000000013435'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'-2222324' $'-2222324'
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'-5941.23450000095999' $'-5941'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'1.2304567890000000901' $'1'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'-13.234056789000000000001' $'-13'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'01.23456078900000000' $'1'
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'-45554.59' $'-45555'
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'12678.85432' $'12679'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'-2312678.5432511334' $'-2312679'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'-1.20345678900000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'-88900900080000013435' $'-88900900080000013435'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'-2424345' $'-2424345'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'-1.2134560789000000000010000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'0000000' $'0'
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'000001.234560789000000000000911' $'1'
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'-454.99' $'-455'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'-1.23456001' $'-1'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'-871.12345' $'-871'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'1.234560789000001' $'1'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'-1.234560789001000000001000007600001' $'-1'
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'-1.23030456789000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'-8765421.122345' $'-8765421'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'-1.201345678909000000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'-812345' $'-812345'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'-1.203045607890000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'-8776654321.12345' $'-8776654321'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'-594.9999' $'-595'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'3456789000000000001' $'3456789000000000001'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'-001' $'-1'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'-594.9' $'-595'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'-876654321.142345' $'-876654321'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'-2435544500' $'-2435544500'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'-1.23456078900000001' $'-1'
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'9999999' $'9999999'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'-871.125' $'-871'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'-21.234567890000000003' $'-21'
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'-24355450099.9999' $'-24355450100'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'-8765443241.12345' $'-8765443241'
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'-8766543821.142345' $'-8766543821'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'-1.2013456789000000000000091' $'-1'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'-5944.959999' $'-5945'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'1.2345300000' $'1'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'-11.2343055670001' $'-11'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'-1.2034560728900000000401' $'-1'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'61.23435678900000000001' $'61'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'-1.20134569078900000300' $'-1'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'-1.2034567248900005000001' $'-1'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'999999' $'999999'
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'-0304567089000000901' $'-304567089000000901'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'-234123455678.54321' $'-234123455679'
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'-1.20345672890000000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'012678.543210' $'12679'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'-1.203456789000000100001' $'-1'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'-1.2034567248900000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'00.000000000009' $'0'
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'-455554.59' $'-455555'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'-876654342345' $'-876654342345'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'-29999934' $'-29999934'
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'-244' $'-244'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'-11.234305567004301' $'-11'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'-1.234000000000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'-876543211.1215' $'-876543211'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'-1.201394567890000000000' $'-1'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'0.00000010001' $'0'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'-1.201394567890000000050001' $'-1'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'-23126578.54325134' $'-23126579'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'1234566178.54321' $'1234566179'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'-1.2013945678900000000050001' $'-1'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'1234566781.543221' $'1234566782'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'-5944.995999' $'-5945'
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'0000000001.2345607890000000001' $'1'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'991.23453000009999999' $'991'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'-000052' $'-52'
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'4512345678.54321' $'4512345679'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'-82354123645' $'-82354123645'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'1.23045678900000901' $'1'
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'-594.99949' $'-595'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'-10.0000' $'-10'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'-23126781.543251334' $'-23126782'
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'-1.2013456789090000000900001' $'-1'
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'-1.23141050678900000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'-45.59' $'-46'
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'54.9' $'55'
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'00000' $'0'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'-1.2011' $'-1'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'-234123456728.54321' $'-234123456729'
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'-22312678.543251334' $'-22312679'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'-5954.9999' $'-5955'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'0.0009' $'0'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'-991.23453000009999999001' $'-991'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'-1.21345607890000000000100000000011' $'-1'
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'-1.201345670809000000000999999001' $'-1'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'100901' $'100901'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'1.2304567890000000001' $'1'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'1.23400091' $'1'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'123456378.54321' $'123456379'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'-1.203045670890000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'-1.2013456750809000000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'-1.2034567890' $'-1'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'-1.2034567289000000000401' $'-1'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'-1.2345678900000000001' $'-1'
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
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
echo OK
