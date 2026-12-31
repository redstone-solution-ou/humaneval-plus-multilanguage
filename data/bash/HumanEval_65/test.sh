source ./solution.sh

# check CASE X SHIFT EXPECTED
check() {
  local c=$1; shift
  local x=$1 places=$2 expected=$3 got
  got=$(circular_shift "$x" "$places")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: circular_shift %s %s: got %q, expected %q\n' \
      "$c" "$x" "$places" "$got" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 100 2 $'001'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 12 2 $'12'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 97 8 $'79'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 12 1 $'21'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 11 101 $'11'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 16 3 $'61'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 1234 6 $'4321'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 341209 4 $'120934'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 789456123 10 $'321654987'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 500 4 $'005'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 345 1 $'534'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 86314 3 $'31486'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 22 4 $'22'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 987654321 9 $'987654321'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 777 10 $'777'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 23 789456124 $'32'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 341209 3 $'209341'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 341209 341209 $'902143'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 789456123 23 $'321654987'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 789456122 789456123 $'221654987'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 500 3 $'500'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 23 16 $'32'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 789456123 777 $'321654987'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 15 2 $'15'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 789456122 789456122 $'221654987'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 23 22 $'32'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 789456124 789456124 $'421654987'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 2 3 $'2'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 10 6 $'01'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 2 345 $'2'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 789456123 789456123 $'321654987'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 15 6 $'51'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 23 10 $'32'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 22 777 $'22'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 789456124 3 $'124789456'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 3 3 $'3'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 789456123 11 $'321654987'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 501 3 $'501'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 15 23 $'51'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 9 777 $'9'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 1 777 $'1'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 1235 23 $'5321'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 15 9 $'51'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 341209 5 $'412093'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 5 789456123 $'5'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 499 3 $'499'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 1 776 $'1'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 12 4 $'21'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 341209 789456124 $'902143'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 776 23 $'677'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 10 1 $'01'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 2 777 $'2'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 3 2 $'3'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 14 14 $'41'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 341210 5 $'412103'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 22 8 $'22'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 341208 4 $'120834'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 777 777 $'777'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 12 12 $'21'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 4 3 $'4'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 987654321 3 $'321987654'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 15 15 $'51'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 500 500 $'005'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 987654321 987654321 $'123456789'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 501 4 $'105'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 12 10 $'21'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 5 776 $'5'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 2 22 $'2'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 341208 345 $'802143'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 15 1 $'51'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 3 341209 $'3'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 789456124 341209 $'421654987'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 22 23 $'22'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 14 10 $'41'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 5 341209 $'5'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 1234 10 $'4321'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 22 5 $'22'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 6 776 $'6'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 8 8 $'8'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 11 10 $'11'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 1234 1235 $'4321'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 341208 10 $'802143'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 789456124 23 $'421654987'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 3 9 $'3'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 5 23 $'5'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 5 4 $'5'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 789456122 3 $'122789456'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 14 15 $'41'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 9 8 $'9'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 777 12 $'777'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 501 777 $'105'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 499 499 $'994'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 3 6 $'3'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 2147483647 11 $'7463847412'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 55672 10 $'27655'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 9999999999 15 $'9999999999'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 123456789 100 $'987654321'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 98 123456789987654321 99 $'123456789987654321'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 1234567890 1000 $'0987654321'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
  check 100 0 1000 $'0'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 101 1234567890987654321 158 $'1234567890987654321'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 103 9999999998 55671 $'8999999999'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 105 9999999998 9999999998 $'8999999999'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 107 1234567891 1234567890 $'1987654321'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 110 123456789 123456789 $'987654321'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 1000 1000 $'0001'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 100 55671 $'001'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 114 158 25 $'851'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 116 9999999999 123456789 $'9999999999'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 123456789 123456790 $'987654321'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 119 1000 123456788 $'0001'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 1234567891 1000 $'1987654321'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 2147483647 9999999998 $'7463847412'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 123 10000000000 9999999999 $'00000000001'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 125 2147483646 11 $'6463847412'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 123456789987654321 1000 $'123456789987654321'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 55672 1000 $'27655'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 10000000000 10000000000 $'00000000001'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 99 1000 $'99'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 99 99 $'99'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 10000000000 1000 $'00000000001'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 123456789 99 $'987654321'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 9999999999 10000000000 $'9999999999'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 137 1234567890987654321 98 $'1234567890987654321'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 1000 98 $'0001'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 140 1234567891 1234567891 $'1987654321'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 2147483647 1001 $'7463847412'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 55672 26 $'27655'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 1234567890 123456789 $'0987654321'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 2147483647 1234567890987654322 $'7463847412'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 10000000001 9999999999 $'10000000001'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 123456788 123456789 $'887654321'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 148 123456789987654322 123456789987654322 $'223456789987654321'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 9999999998 1001 $'8999999999'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
  check 150 9999999997 9999999998 $'7999999999'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 152 27 11 $'72'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 999 1000 $'999'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 25 25 $'52'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 55672 25 $'27655'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 1234567890987654322 1234567890987654322 $'2234567890987654321'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 9999999999 9999999998 $'9999999999'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 199 200 $'991'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 157 25 $'751'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 9999999999 9999999999 $'9999999999'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 2147483648 11 $'8463847412'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 159 158 $'951'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 100 100 $'001'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 165 11 12 $'11'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 55674 24 $'47655'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 1234567890987654321 100 $'1234567890987654321'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 168 26 26 $'62'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 2147483648 1234567890 $'8463847412'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 123456789987654321 123456789987654321 $'123456789987654321'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 123456789 1000 $'987654321'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 10000000000 11 $'10000000000'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 158 158 $'851'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 98 99 $'89'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 176 98 25 $'89'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 1234567890987654321 1234567890987654321 $'1234567890987654321'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 179 1000 28 $'0001'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 55675 24 $'57655'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 28 55671 $'82'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 199 1234567890987654322 $'991'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 26 11 $'62'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 27 2147483646 $'72'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 55672 1234567890 $'27655'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 24 25 $'42'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 55671 10 $'17655'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 189 998 123456789 $'899'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 25 26 $'52'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 9999999997 9999999997 $'7999999999'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 159 1234567890987654321 $'951'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 123456790 123456790 $'097654321'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 15 99 $'51'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 159 123456790 $'951'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 197 1234567890987654323 1234567890987654322 $'3234567890987654321'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 0 1234567890987654321 $'0'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 158 1000 $'851'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
  check 200 27 27 $'72'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 9999999999 123456789987654321 $'9999999999'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 204 10000000001 10000000002 $'10000000001'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 10000000000 98 $'00000000001'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 1002 123456789987654321 $'2001'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 2147483646 1001 $'6463847412'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 55675 2147483646 $'57655'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 13 11 $'31'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 28 27 $'82'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 1234567890987654321 9999999999 $'1234567890987654321'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 28 1000 $'82'
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 159 159 $'951'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 98 55672 $'89'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 216 10000000000 123456790 $'00000000001'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 123456789 1234567890987654322 $'987654321'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 123456789987654322 98 $'223456789987654321'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 2147483646 100 $'6463847412'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 99 98 $'99'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 1234567890 27 $'0987654321'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 1234567890987654323 25 $'3234567890987654321'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 200 200 $'002'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 225 98 98 $'89'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 226 123456789987654321 9999999998 $'123456789987654321'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 228 27 159 $'72'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 123456789 9999999999 $'987654321'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 999 2147483646 $'999'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 2147483647 200 $'7463847412'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 233 1001 1234567890 $'1001'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 2147483646 10000000002 $'6463847412'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 1234567890987654323 1234567890987654323 $'3234567890987654321'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 11 11 $'11'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 238 55674 9999999998 $'47655'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 1234567890987654321 99 $'1234567890987654321'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 11 1000 $'11'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 123456789 10000000002 $'987654321'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 12 1234567890987654322 $'21'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 98 1001 $'89'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 2147483647 1234567891 $'7463847412'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 1234567891 0 $'1234567891'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 123456789 1234567890 $'987654321'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 123456789987654322 55671 $'223456789987654321'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 1002 123456789987654320 $'2001'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 123456789987654320 123456789987654320 $'023456789987654321'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
  check 250 2147483648 1234567891 $'8463847412'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 2147483647 2147483647 $'7463847412'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 123456789987654319 1002 $'913456789987654321'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 10000000000 24 $'00000000001'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 27 9999999997 $'72'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 9999999996 123456789987654319 $'6999999999'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 257 9999999999 123456790 $'9999999999'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 123456789987654321 1234567890987654323 $'123456789987654321'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 260 156 157 $'651'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 1234567891 98 $'1987654321'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 156 99 $'651'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 123456789987654320 123456789987654321 $'023456789987654321'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 10 11 $'01'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 2147483647 2147483648 $'7463847412'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 123456787 11 $'787654321'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 1001 27 $'1001'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 25 199 $'52'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 25 158 $'52'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 9999999998 9999999999 $'8999999999'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 123456789 200 $'987654321'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 1234567892 1234567892 $'2987654321'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 99 100 $'99'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 27 12 $'72'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 55674 15 $'47655'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 199 9999999999 $'991'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 1001 1000 $'1001'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 998 13 $'899'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 2147483648 2147483648 $'8463847412'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 2147483646 26 $'6463847412'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 281 28 1234567891 $'82'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 283 1234567890987654324 1234567890987654323 $'4234567890987654321'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 123456789987654323 98 $'323456789987654321'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 55672 123456787 $'27655'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 55672 0 $'55672'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 1234567890987654324 26 $'4234567890987654321'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 13 1000 $'31'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 26 99 $'62'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 55671 200 $'17655'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 1234567891 26 $'1987654321'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 293 2147483647 1234567892 $'7463847412'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 295 123456789987654320 123456788 $'023456789987654321'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 55672 55672 $'27655'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 55674 10000000000 $'47655'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 157 199 $'751'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 300 159 2147483647 $'951'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 123456787 123456787 $'787654321'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 2147483648 12 $'8463847412'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 200 11 $'002'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 1234567890987654321 123456789 $'1234567890987654321'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 998 11 $'899'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 307 157 123456789987654323 $'751'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 2147483647 99 $'7463847412'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 310 10000000000 0 $'10000000000'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 1234567891 25 $'1987654321'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 314 123456790 123456789 $'097654321'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 24 100 $'42'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 1234567891 123456789987654319 $'1987654321'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 201 199 $'102'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 26 25 $'62'
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 998 123456787 $'899'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 1234567890 99 $'0987654321'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 100 11 $'001'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 10000000001 1000 $'10000000001'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 1234567890987654322 200 $'2234567890987654321'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 325 1002 1002 $'2001'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 327 123456789987654319 123456789 $'913456789987654321'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 329 55671 99 $'17655'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 9999999998 55674 $'8999999999'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 1002 9999999999 $'2001'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 1001 200 $'1001'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 1234567890987654322 98 $'2234567890987654321'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 335 123456789 999 $'987654321'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 1234567891 123456789987654321 $'1987654321'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 1234567890 123456789987654321 $'0987654321'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 55671 55671 $'17655'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 1234567890987654324 55672 $'4234567890987654321'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 55671 123456789987654319 $'17655'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 55672 1234567890987654324 $'27655'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 343 201 11 $'102'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 344 13 123456789 $'31'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 123456789 2147483647 $'987654321'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 100 9999999998 $'001'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 10000000000 15 $'00000000001'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 98 1234567890987654322 $'89'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 55673 25 $'37655'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
  check 350 100 55673 $'001'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 123456790 2147483647 $'097654321'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 97 97 $'79'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 355 27 123456789987654323 $'72'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 10000000003 2147483646 $'30000000001'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 358 200 201 $'002'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 97 2147483646 $'79'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 199 1000 $'991'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 9999999996 9999999996 $'6999999999'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 25 200 $'52'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 12 1234567890987654321 $'21'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 123456789987654319 99 $'913456789987654321'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 366 9999999999 98 $'9999999999'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 10000000003 10000000003 $'30000000001'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 10000000000 10000000001 $'00000000001'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 97 123456789987654323 $'79'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 371 123456787 28 $'787654321'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 123456789 98 $'987654321'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 9999999997 2147483646 $'7999999999'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 1234567890 2147483647 $'0987654321'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 55672 55671 $'27655'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 1234567890 1234567890 $'0987654321'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 158 1234567890 $'851'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 380 9999999997 98 $'7999999999'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 123456789987654320 11 $'899876543201234567'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 9999999997 156 $'7999999999'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 384 123456787 1001 $'787654321'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 123456789 2147483646 $'987654321'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 1234567890987654324 0 $'1234567890987654324'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 123456787 98 $'787654321'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 389 100 99 $'001'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 157 1234567892 $'751'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 1234567892 1234567890 $'2987654321'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 55672 9999999998 $'27655'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 55672 9999999999 $'27655'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 0 55672 $'0'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 159 0 $'159'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 397 2147483648 998 $'8463847412'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 9999999997 1234567890987654324 $'7999999999'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 2147483648 997 $'8463847412'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
  check 400 202 11 $'202'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 199 2147483646 $'991'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 15 9999999997 $'51'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 202 55676 $'202'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 404 997 200 $'799'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 9999999997 1234567890 $'7999999999'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 27 16 $'72'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 1001 1001 $'1001'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 123456789987654319 123456789987654319 $'913456789987654321'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 1234567891 12 $'1987654321'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 99 1234567890 $'99'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 412 10000000001 10000000003 $'10000000001'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 1 1234567892 $'1'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 998 55674 $'899'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 25 99 $'52'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 417 1234567890987654321 123456788 $'1234567890987654321'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 201 55676 $'102'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 123456788 2147483646 $'887654321'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 1000 1001 $'0001'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 1234567890987654325 1234567890987654325 $'5234567890987654321'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 9999999999 55675 $'9999999999'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 9999999998 27 $'8999999999'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 14 9999999996 $'41'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 10000000000 2147483647 $'00000000001'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 998 123456786 $'899'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 10000000000 9999999998 $'00000000001'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 9999999996 2147483646 $'6999999999'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 12 13 $'21'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 431 123456789 1234567889 $'987654321'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 433 1000 157 $'0001'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 1234567890987654321 1234567890 $'1234567890987654321'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 100 2147483647 $'001'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 998 998 $'899'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 27 1234567891 $'72'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 158 10000000002 $'851'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 1234567890987654322 1234567890987654323 $'2234567890987654321'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 24 99 $'42'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 201 201 $'102'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 10000000001 11 $'10000000001'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 1234567892 0 $'1234567892'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 123456789987654319 1234567890987654323 $'913456789987654321'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 1001 0 $'1001'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 1234567892 27 $'2987654321'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 1234567891 1234567892 $'1987654321'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 97 10 $'79'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 123456787 158 $'787654321'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
  check 450 123456788 13 $'887654321'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 55673 123456789 $'37655'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 999 9999999997 $'999'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 11 123456789 $'11'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 123456788 123456788 $'887654321'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 159 160 $'951'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 9999999998 1234567890 $'8999999999'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 1234567891 13 $'1987654321'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 458 999 100 $'999'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 123456786 10000000000 $'687654321'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 1001 14 $'1001'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 200 1234567892 $'002'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 463 1000 999 $'0001'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 158 123456787 $'851'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 26 27 $'62'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 55675 55675 $'57655'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 55674 1234567890 $'47655'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 202 1234567890987654323 $'202'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 1234567890987654322 1234567890987654321 $'2234567890987654321'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 12 123456789 $'21'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 474 9999999999 55671 $'9999999999'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 10000000003 101 $'30000000001'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 123456789 159 $'987654321'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 12 11 $'21'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 1002 1001 $'2001'
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 160 158 $'061'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 159 123456791 $'951'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 100 101 $'001'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 55671 9 $'17655'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 123456788 1001 $'887654321'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 1000 27 $'0001'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 55676 24 $'67655'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 201 27 $'102'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 199 24 $'991'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 1234567890987654321 26 $'1234567890987654321'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 25 9999999996 $'52'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 999 1234567890987654323 $'999'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 1234567890987654324 1234567890987654324 $'4234567890987654321'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 159 1234567890 $'951'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 24 123456787 $'42'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 157 157 $'751'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 157 55671 $'751'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 497 100 1000 $'001'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 9 1234567890987654325 $'9'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 199 123456788 $'991'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
  check 501 9999999997 123456788 $'7999999999'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 200 9999999999 $'002'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 504 11 100 $'11'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 506 10000000001 10000000000 $'10000000001'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 508 10000000003 10000000002 $'30000000001'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 1000 200 $'0001'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 1234567890987654322 9 $'9876543221234567890'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 1234567890987654321 9 $'9876543211234567890'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 123456789987654323 9999999997 $'323456789987654321'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 1234567890987654323 0 $'1234567890987654323'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 55671 8 $'17655'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 26 10000000000 $'62'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 517 8 1234567890987654323 $'8'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 518 1234567891 9 $'2345678911'
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 1234567889 1234567890 $'9887654321'
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 99 158 $'99'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 522 8 1001 $'8'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 10000000000 123456788 $'00000000001'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 2147483646 2147483646 $'6463847412'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 1234567889 1234567888 $'9887654321'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 1234567891 2147483647 $'1987654321'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 1234567890987654321 1234567890987654322 $'1234567890987654321'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 529 1234567892 158 $'2987654321'
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 26 0 $'26'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 123456789987654322 0 $'123456789987654322'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 534 100 0 $'100'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 1234567891 156 $'1987654321'
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 537 2147483648 98 $'8463847412'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 55675 55674 $'57655'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 1234567891 1003 $'1987654321'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 1234567890987654323 997 $'3234567890987654321'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 1003 1003 $'3001'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 158 2147483648 $'851'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 55673 9999999998 $'37655'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 1234567890987654321 0 $'1234567890987654321'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 13 12 $'31'
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 547 123456789 123456789987654320 $'987654321'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 549 123456789987654322 1003 $'223456789987654321'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
  check 550 16 2147483646 $'61'
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 9999999998 10000000001 $'8999999999'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 9999999995 9999999996 $'5999999999'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 1234567890987654324 1234567890987654325 $'4234567890987654321'
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 15 55674 $'51'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 1000 156 $'0001'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 15 2147483646 $'51'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 123456789987654323 9 $'987654323123456789'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 559 9999999996 2147483648 $'6999999999'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 55674 9999999999 $'47655'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 199 998 $'991'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 563 123456790 11 $'097654321'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 11 10000000001 $'11'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 999 159 $'999'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 15 13 $'51'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 1234567891 99 $'1987654321'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 1234567890987654322 123456789987654320 $'2234567890987654321'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 570 9999999996 0 $'9999999996'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 9999999999 99 $'9999999999'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 1234567889 10000000002 $'9887654321'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 200 55675 $'002'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 25 998 $'52'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 98 10 $'89'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 1234567890987654320 1234567890987654322 $'0234567890987654321'
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 578 10000000003 160 $'30000000001'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 579 123456791 27 $'197654321'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 123456789987654321 123456789 $'123456789987654321'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 123456789 1234567892 $'987654321'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 584 8 1234567890987654325 $'8'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 123456791 123456790 $'197654321'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 158 2147483647 $'851'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 100 102 $'001'
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 10000000003 102 $'30000000001'
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 123456789987654319 2147483646 $'913456789987654321'
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 202 2147483648 $'202'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 1002 27 $'2001'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 2147483648 999 $'8463847412'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 15 200 $'51'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 0 5 $'0'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 12 0 $'12'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 12 3 $'21'
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 1 0 $'1'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 123456789 10 $'987654321'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 11 201 $'11'
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
  check 600 9 9 $'9'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 123456790 99 $'097654321'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 0 9999999999 $'0'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 10 9 $'01'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 10 100 $'01'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 606 158 9999999999 $'851'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 11 9999999999 $'11'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 200 123456789987654321 $'002'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 15 26 $'51'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 11 0 $'11'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 123456789 101 $'987654321'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 9 10 $'9'
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 25 9 $'52'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 615 123456788 100 $'887654321'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 158 9999999998 $'851'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 10 101 $'01'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 15 1000 $'51'
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 8 10 $'8'
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 55671 0 $'55671'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 17 17 $'71'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 28 158 $'82'
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 0 0 $'0'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 625 10 12 $'01'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 8 11 $'8'
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 16 18 $'61'
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 28 999 $'82'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 10 10 $'01'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 201 15 $'102'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 15 25 $'51'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 634 123456790 8 $'234567901'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 7 11 $'7'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 636 7 123456790 $'7'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 200 12 $'002'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 123456788 123456787 $'887654321'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 17 16 $'71'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 641 123456786 123456787 $'687654321'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 55672 1 $'25567'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 11 2147483647 $'11'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 55671 16 $'17655'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 199 999 $'991'
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 6 2147483647 $'6'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 158 123456790 $'851'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 123456789987654322 123456789987654321 $'223456789987654321'
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 199 12 $'991'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
  check 650 1234567890987654321 10000000000 $'1234567890987654321'
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 7 158 $'7'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 1000 26 $'0001'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 55673 55672 $'37655'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 16 55671 $'61'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 2147483647 6 $'4836472147'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 8 123456790 $'8'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 10 8 $'01'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 201 200 $'102'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 29 999 $'92'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 123456790 123456791 $'097654321'
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 29 7 $'92'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 123456789 8 $'234567891'
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 664 55672 11 $'27655'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 28 28 $'82'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 28 99 $'82'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 18 55672 $'81'
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 671 123456791 55671 $'197654321'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 29 123456790 $'92'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 7 28 $'7'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 1234567891 11 $'1987654321'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 10 2147483647 $'01'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 123456791 123456789987654323 $'197654321'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 29 55671 $'92'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 123456789987654323 123456789987654323 $'323456789987654321'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 0 8 $'0'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 100 15 $'001'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 12 999 $'21'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 684 999 123456788 $'999'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 686 200 199 $'002'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 123456790 17 $'097654321'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 123456787 123456786 $'787654321'
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 158 123456789 $'851'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 25 9999999999 $'52'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 1234567891 28 $'1987654321'
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 694 16 16 $'61'
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 11 158 $'11'
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 696 123456790 999 $'097654321'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 7 7 $'7'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 123456789 26 $'987654321'
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 6 28 $'6'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
  check 700 999 28 $'999'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 9999999999 103 $'9999999999'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 12 19 $'21'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 28 998 $'82'
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 12 123456789987654323 $'21'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 998 123456790 $'899'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 200 999 $'002'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 1000 17 $'0001'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 709 123456790 26 $'097654321'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 15 2147483647 $'51'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 9 101 $'9'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 713 123456788 158 $'887654321'
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 16 15 $'61'
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 10 18 $'01'
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 998 55671 $'899'
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 55674 17 $'47655'
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 98 8 $'89'
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 123456790 123456788 $'097654321'
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 123456791 12 $'197654321'
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 101 100 $'101'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 17 55671 $'71'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 724 999 999 $'999'
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 16 17 $'61'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 29 9999999998 $'92'
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 101 101 $'101'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 123456791 123456791 $'197654321'
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 999 1234567889 $'999'
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 18 123456791 $'81'
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 10 55672 $'01'
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 55671 55672 $'17655'
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 1234567889 158 $'9887654321'
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 11 10000000000 $'11'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 1234567891 8 $'3456789112'
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 25 123456790 $'52'
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 738 1234567890987654321 123456791 $'1234567890987654321'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 19 19 $'91'
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 11 19 $'11'
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 123456788 9999999999 $'887654321'
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 99 103 $'99'
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 9999999998 123456788 $'8999999999'
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 18 27 $'81'
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 746 16 55673 $'61'
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 748 25 1234567890 $'52'
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 17 1 $'71'
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
  check 750 1234567890 98 $'0987654321'
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 11 20 $'11'
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 752 123456789987654323 26 $'323456789987654321'
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 20 998 $'02'
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 5 5 $'5'
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 758 12 100 $'21'
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 123456789987654321 123456787 $'123456789987654321'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 761 25 8 $'52'
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 10 1234567890987654321 $'01'
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 1000 199 $'0001'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 1234567890 8 $'3456789012'
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 100 123456789 $'001'
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 29 100 $'92'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 28 100 $'82'
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 6 7 $'6'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 999 998 $'999'
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 123456791 123456789987654321 $'197654321'
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 772 1234567890 100 $'0987654321'
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 999 199 $'999'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 10 123456787 $'01'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 123456789987654323 123456789987654321 $'323456789987654321'
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 198 199 $'891'
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 778 15 0 $'15'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 123456789 55671 $'987654321'
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 1234567890987654320 1234567890987654321 $'0234567890987654321'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 1234567889 123456789 $'9887654321'
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 123456790 55674 $'097654321'
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 16 55674 $'61'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 99 55671 $'99'
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 1234567891 100 $'1987654321'
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 123456789987654323 123456789987654320 $'323456789987654321'
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 788 123456789987654323 123456789987654322 $'323456789987654321'
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 790 29 11 $'92'
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 10 20 $'01'
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 20 20 $'02'
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 1234567890987654322 1234567890987654320 $'2234567890987654321'
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 103 28 $'301'
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 25 123456788 $'52'
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 19 10 $'91'
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 798 26 100 $'62'
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 6 2147483646 $'6'
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
  check 801 29 158 $'92'
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 9 1234567890987654321 $'9'
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 804 123456788 1234567890987654322 $'887654321'
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 2147483647 201 $'7463847412'
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 11 26 $'11'
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 123456788 123456789987654321 $'887654321'
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 102 198 $'201'
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 123456786 15 $'687654321'
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 7 8 $'7'
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 20 27 $'02'
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 100 1234567890 $'001'
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 814 18 17 $'81'
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 10000000000 100 $'00000000001'
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 17 29 $'71'
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 8 123456789987654321 $'8'
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 123456787 123456790 $'787654321'
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 1234567888 1234567888 $'8887654321'
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 4 5 $'4'
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 123456789987654323 123456790 $'323456789987654321'
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 823 29 29 $'92'
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 10000000000 123456787 $'00000000001'
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 826 17 198 $'71'
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 999 123456790 $'999'
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 16 10 $'61'
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 46 45 $'64'
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 831 29 201 $'92'
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 833 123456790 15 $'097654321'
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 123456791 101 $'197654321'
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 1234567890987654322 29 $'2234567890987654321'
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 998 2147483647 $'899'
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 10000000001 10000000001 $'10000000001'
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 123456790 28 $'097654321'
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 46 1234567890987654322 $'64'
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 123456790 45 $'097654321'
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 1234567892 11 $'2987654321'
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 843 18 4 $'81'
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 15 100 $'51'
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 1234567890987654321 2147483647 $'1234567890987654321'
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 123456786 123456786 $'687654321'
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 1234567888 45 $'8887654321'
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 849 1000 9 $'0001'
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
  check 850 1234567891 5 $'6789112345'
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 45 1000 $'54'
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 853 2147483647 15 $'7463847412'
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 5 99 $'5'
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 159 123456789 $'951'
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 1 123456789987654323 $'1'
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 12 7 $'21'
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 860 99 102 $'99'
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 862 24 9999999998 $'42'
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 20 99 $'02'
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 101 2147483647 $'101'
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 19 11 $'91'
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 1234567890 11 $'0987654321'
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 1234567890 999 $'0987654321'
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 12 123456787 $'21'
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 1234567888 999 $'8887654321'
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 30 25 $'03'
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 1 123456786 $'1'
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 17 4 $'71'
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 11 27 $'11'
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 874 103 103 $'301'
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 24 123456789987654321 $'42'
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 11 25 $'11'
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 878 46 2147483647 $'64'
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 103 104 $'301'
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 123456791 102 $'197654321'
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 25 123456789987654323 $'52'
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 884 46 10000000000 $'64'
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 6 6 $'6'
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 123456790 0 $'123456790'
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 55671 11 $'17655'
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 8 10000000001 $'8'
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 890 7 25 $'7'
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 892 123456789987654323 1234567888 $'323456789987654321'
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 4 4 $'4'
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 14 13 $'41'
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 896 158 157 $'851'
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 200 100 $'002'
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 13 14 $'31'
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 100 1234567890987654320 $'001'
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
  check 900 1234567890987654322 26 $'2234567890987654321'
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 104 28 $'401'
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 10 99 $'01'
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 101 102 $'101'
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 4 123456789987654321 $'4'
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 906 13 2147483647 $'31'
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 98 158 $'89'
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 909 9999999998 123456787 $'8999999999'
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 912 17 123456790 $'71'
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 20 55675 $'02'
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 915 11 123456789987654321 $'11'
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 200 28 $'002'
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 1234567890987654321 103 $'1234567890987654321'
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 919 55674 11 $'47655'
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 55673 6 $'37655'
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 1234567888 13 $'8887654321'
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 923 46 46 $'64'
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 123456789 12 $'987654321'
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 1234567889 10000000000 $'9887654321'
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 123456787 123456788 $'787654321'
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 7 55674 $'7'
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 198 0 $'198'
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 1234567888 40 $'8887654321'
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 931 123456789987654322 28 $'223456789987654321'
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 98 1234567890987654320 $'89'
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 934 1 17 $'1'
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 123456789987654323 8 $'876543231234567899'
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 26 1000 $'62'
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 55672 17 $'27655'
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 939 12 15 $'21'
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 940 104 1000 $'401'
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 1234567890987654321 11 $'9098765432112345678'
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 55673 55674 $'37655'
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 55675 26 $'57655'
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 12 201 $'21'
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 946 103 102 $'301'
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 98 103 $'89'
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 8 28 $'8'
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 55674 2147483646 $'47655'
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
  check 950 0 1 $'0'
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 123456790 123456787 $'097654321'
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 123456790 123456792 $'097654321'
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 55672 55673 $'27655'
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 955 123456791 7 $'345679112'
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 158 14 $'851'
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 10 123456789 $'01'
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 27 26 $'72'
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 24 24 $'42'
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 55674 55674 $'47655'
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 962 998 123456791 $'899'
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 17 199 $'71'
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 965 1 7 $'1'
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 967 20 201 $'02'
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 0 12 $'0'
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 101 15 $'101'
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 12 55672 $'21'
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 12 8 $'21'
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 123456792 17 $'297654321'
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 974 198 15 $'891'
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 123456789987654321 123456789987654323 $'123456789987654321'
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 101 8 $'101'
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 55676 1234567890987654323 $'67655'
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 104 999 $'401'
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 1001 2147483647 $'1001'
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 981 20 21 $'02'
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 198 10000000001 $'891'
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 55671 98 $'17655'
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 199 199 $'991'
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 18 55671 $'81'
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 123456792 123456791 $'297654321'
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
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
echo OK
