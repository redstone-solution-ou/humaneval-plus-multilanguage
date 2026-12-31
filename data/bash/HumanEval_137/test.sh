source ./solution.sh

# float_close RESULT EXPECTED: succeeds if RESULT is a number close to EXPECTED.
float_close() {
  [[ $1 == "$2" ]] && return 0
  [[ $1 =~ ^[+-]?([0-9]+\.?[0-9]*|\.[0-9]+)([eE][+-]?[0-9]+)?$ ]] || return 1
  gawk -- 'BEGIN {
    r = ARGV[1] + 0; e = ARGV[2] + 0
    d = r - e; if (d < 0) d = -d
    m = e < 0 ? -e : e
    exit !(d <= 1e-06 + 1e-7 * m)
  }' "$1" "$2"
}

# check CASE KIND EXPECTED A B
# KIND is "none" (nothing must be printed), "float" (compared with a
# tolerance) or "exact" (compared as text).
check() {
  local c=$1; shift
  local kind=$1 expected=$2; shift 2
  local result status ok=1
  result=$(compare_one "$@")
  status=$?
  if (( status != 0 )); then
    ok=0
  elif [[ $kind == float ]]; then
    float_close "$result" "$expected" || ok=0
  else
    [[ $result == "$expected" ]] || ok=0
  fi
  if (( ! ok )); then
    if [[ $kind == none ]]; then
      expected="(no output)"
    fi
    printf 'case %s: compare_one %s: got "%s" (exit status %d), expected "%s"\n' \
      "$c" "${*@Q}" "$result" "$status" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 exact 2 1 2
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 float 2.5 1 2.5
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 exact 3 2 3
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 exact 6 5 6
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 exact $'2,3' 1 $'2,3'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 exact $'6' $'5,1' $'6'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 exact $'2' $'1' $'2'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 none $'' $'1' 1
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 none $'' 3 3
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 none $'' -1 -1
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 none $'' 0 0
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 float 2.5 -2.5 2.5
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 none $'' 10 $'10.0'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 exact 5000 $'5,000' 5000
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 none $'' $'7.3' 7.3
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 none $'' -3 $'-3.0'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 exact $'-4.0' $'-4,1' $'-4.0'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 exact 3 -2.0 3
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 exact 1 1 0
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 exact $'77.3' $'77.3' $'7.3'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 exact 10 10 0
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 float -1.0425166390148266 -1.0425166390148266 -1.123543564552395
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 exact 4999 $'5,000' 4999
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 exact $'773.3' $'773.3' $'7.3'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 exact 1 1 -1
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 exact $'7.3' $'7.3' -2.5
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 exact 5000 5000 0
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 exact 5000 4999 5000
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 exact 4999 4999 -1
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 exact $'7.3' $'7.3' -2.0
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 exact 10 -1 10
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 exact $'7.30' $'7.30' $'-3.0'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 exact $'77.3' 10 $'77.3'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 exact 5001 5001 0
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 exact 5001 5000 5001
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 none $'' 5000 5000
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 exact 5001 0 5001
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 float 2.5 -2.0 2.5
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 exact 10 10 -1
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 exact 10 $'5,0050' 10
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 exact 11 11 10
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 none $'' $'7.3' $'7.3'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 exact -1 -1 -3
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 none $'' 10 10
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 exact 10 10 $'1.0'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 exact 4999 0 4999
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 none $'' $'5,000' $'5,000'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 exact 5001 4999 5001
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 exact 5000 $'773.3' 5000
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 exact 5000 5000 3
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 exact 2 2 1
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 none $'' $'5,000' $'05,000'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 exact 0 0 -1
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 exact 3 3 0
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 exact 3 3 -1
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 exact $'77.3' -1 $'77.3'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 exact 5001 1 5001
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 exact 5001 5001 -3
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 float 2.5 1.496091849454374 2.5
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 exact 2 -2.0 2
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 exact -1 -1 -2
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 exact 2 -3 2
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 none $'' -1.0425166390148266 -1.0425166390148266
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 exact 10 9 10
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 exact 5002 5002 -3
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 none $'' 1 1
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 exact 2 1.496091849454374 2
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 exact 4999 4999 1
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 exact 9 1 9
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 none $'' -3 -3
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 exact 1 0 1
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 exact -2 -3 -2
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 exact $'11.0' $'11.0' $'1.0'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 exact $'7.3' $'7.3' $'-4,1'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 exact 5000 10 5000
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 exact 5002 5002 5000
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 exact 5000 -3 5000
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 none $'' 7.3 7.3
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 exact $'7.3' $'7.3' 1.496091849454374
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 exact 5002 -2.0 5002
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 exact 41 41 40
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 none $'' $'-4.0' $'-4.0'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 exact 5002 2.5 5002
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 none $'' 4999 4999
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 exact 1 1 -2
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 float 2.5 -1.123543564552395 2.5
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 exact $'77.3' 9 $'77.3'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 exact 41 41 -2
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 exact 5000 5000 2
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 exact $'10.0' 9 $'10.0'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 exact 3 -1.123543564552395 3
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 none $'' -2.0 -2.0
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 exact 5002 5002 $'77.3'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 exact 5002 10 5002
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 exact 10 1 10
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 exact 11 11 0
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 exact 5000 5000 4998
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 float 1.496091849454374 1.496091849454374 -1.0425166390148266
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 exact 4999 -2 4999
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 exact $'7.33' $'7.33' $'7.3'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 exact 2 -2 2
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 exact $'7.3' $'-4,1' $'7.3'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 exact 10 10 $'-4,1'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 exact 40 40 -2
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 none $'' 11 11
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 exact $'05,000' $'05,000' $'1.0'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 exact $'77.3' $'11.0' $'77.3'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 float 3.14 -3 3.14
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 exact $'-9.123' -9.876 $'-9.123'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 float -7.654 $'-8,9' -7.654
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 exact $'1,45' $'1.23' $'1,45'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 exact $'6.7' $'-6.7' $'6.7'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 none $'' $'3' $'3.0'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 none $'' $'-2' $'-2.0'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 none $'' $'0' 0
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 exact $'1.00000001' 1 $'1.00000001'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 none $'' $'1.25' $'1,250'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 exact $'1,45' $'1,45' $'1.25'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 exact $'15,415' $'15,415' $'1,45'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 exact $'3' $'3' $'1.25'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 exact $'6.7' $'6.7' $'1.25'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 exact $'1,45' $'1,45' $'1.225'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 none $'' $'1.25' $'1.25'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 exact $'1,45' $'1,45' 0
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 exact $'1.25' $'0' $'1.25'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 exact $'6.7' $'1.25' $'6.7'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 none $'' $'00' 0
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 exact $'15.25' $'15.25' $'1.25'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 float -7.654 -7.915238266264661 -7.654
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 exact $'7' $'7' $'1.25'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 exact 1 1 -3
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 exact $'1.125' $'1' $'1.125'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 exact $'1,45' 1 $'1,45'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 exact $'41,45' $'3,415' $'41,45'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 float -8.74973784205587 -8.74973784205587 -9.876
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 none $'' $'-9.123' $'-9.123'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 exact $'-9.12' $'-9.12' $'-9.123'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 exact $'1.25' $'1.205' $'1.25'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 exact $'15.25' $'3' $'15.25'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 exact -3 -3 -7.915238266264661
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 exact $'1.25' $'-2.0' $'1.25'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 none $'' $'00' $'00'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 exact $'3' $'3' $'1.205'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 none $'' $'1.225' $'1.225'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 exact $'00' $'-8,9' $'00'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 exact $'1.23' $'1.23' $'1.225'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 none $'' $'15.25' $'15.25'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 exact $'3' $'3' $'1.215'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 exact $'6.7' $'6.7' $'-15,4159'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 exact $'1,250' $'1,250' $'1.2'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 exact $'3.0' $'3.0' $'-2.0'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 none $'' $'16.7' $'16.7'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 exact $'15,415' $'15,415' $'1'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 none $'' $'41,45' $'41,45'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 exact -2 -2 -3
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 float 3.14 2.767386384178415 3.14
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 exact $'41,45' $'41,45' $'4,45'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 none $'' $'145' $'145'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 exact $'-2.0' $'-6.7' $'-2.0'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 float -7.014581866391794 -7.654 -7.014581866391794
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 exact $'1.25' $'00' $'1.25'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 none $'' -8.74973784205587 -8.74973784205587
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 exact $'16.7' $'1.23' $'16.7'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 none $'' $'1,45' $'1,45'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 exact $'1,45' $'0' $'1,45'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 exact $'1,45' $'1,45' $'1,4'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 exact $'1,45' $'1,45' $'1,'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 exact $'33' $'33' $'1.25'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 exact $'00' $'00' -1
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 float -4.51094653769451 -12.967215344684003 -4.51094653769451
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 exact $'33.0' $'1.20' $'33.0'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 exact $'1.23' $'1.23' $'-6.7'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 exact $'1.23' $'1.23' $'1.125'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 none $'' $'1.215' $'1.215'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 exact $'15,415' $'1' $'15,415'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 exact $'6337' $'1.25' $'6337'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 none $'' $'-.123' $'-.123'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 exact $'0' $'0' -1
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 exact $'63371.25' $'1.25' $'63371.25'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 exact $'1.23' $'1.23' $'1.1'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 none $'' $'0' $'0'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 exact $'33.0' $'33.0' $'1.215'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 exact $'1.225' $'1' $'1.225'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 exact $'1.25' $'1.0205' $'1.25'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 exact $'0' $'0' -2
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 exact $'415' $'415' $'41,45'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 float -12.774935986016603 -12.774935986016603 -12.967215344684003
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 exact $'.0' $'.0' $'-2.0'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 exact $'1.25' $'1.1' $'1.25'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 none $'' $'1.23' $'1.23'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 exact $'1,' $'000' $'1,'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 none $'' $'415' $'415'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 exact $'2151,250' $'2151,250' $'1.2155'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 exact -1 -2 -1
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 float -7.014581866391794 -7.915238266264661 -7.014581866391794
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 none $'' $'3' $'3'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 exact $'415' $'-9.12' $'415'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 exact $'1.25' $'1.20' $'1.25'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 none $'' -12.774935986016603 -12.774935986016603
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 exact 34 34 -2
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 none $'' $'-2.000' $'-2.0'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 exact $'41,45' $'41,45' $'6.7'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 exact $'11.23' $'11.23' $'1.225'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 exact $'1.1' $'-9.12' $'1.1'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 none $'' $'1,250' $'1,250'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 exact $'1.2' $'1.2' $'-9.1'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 exact $'33' $'1.1' $'33'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 exact $'1.23' $'-6.7' $'1.23'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 exact $'63371.25' $'63371.25' $'-2'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 exact $'115.25' $'115.25' $'15.25'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 exact $'1,45' $'1,45' $'0'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 exact $'1,45' $'1,4' $'1,45'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 exact 34 -3 34
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 none $'' -2 -2
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 exact $'333' $'333' $'1.1'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 float 3.14 -2 3.14
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 exact $'-2.000' $'-2.000' $'-9.1'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 exact $'1.1' $'1.0205' $'1.1'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 none $'' $'-8,9' $'-8,9'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 exact $'16.7' $'-2.0' $'16.7'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 exact $'1.03' $'1.03' $'-6.7'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 exact $'3.0' $'3.0' $'-2.'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 exact $'415' $'1.23' $'415'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 exact $'33' $'33' $'1.205'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 exact $'330003' $'330003' $'1.25'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 float -6.4514534689514935 -6.4514534689514935 -9.876
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 exact $'63371.25' $'63371.25' $'1.0205'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 exact $'1.2' $'1.1' $'1.2'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 exact $'11' $'11' $'1.225'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 exact $'00' $'00' -3
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 exact $'000' $'000' -2
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 exact 11 1 11
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 none $'' $'333' $'333'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 exact $'41,45' $'1.23' $'41,45'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 exact $'63371.25' $'-2.000' $'63371.25'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 exact $'115.25' $'115.25' $'11.23'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 exact $'4,45' $'-.123' $'4,45'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 exact $'16.7' $'-6.7' $'16.7'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 float -7.014581866391794 -8.298650833465093 -7.014581866391794
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 exact $'1.205' $'1.205' -1
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 exact $'1.20000' $'-2.0' $'1.20000'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 none $'' $'00' $'0'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 exact $'41,45' $'41,45' $'000'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 exact 34 -2 34
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 exact $'33' $'33' $'4,45'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 exact $'15' $'15' $'1.25'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 exact $'1.323' $'1.323' $'1.23'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 float -7.014581866391794 -7.014581866391794 -7.915238266264661
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 exact $'6337' $'15,4115' $'6337'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 exact 34 1 34
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 exact $'16.7' $'.7' $'16.7'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 none $'' $'7' $'7'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 float -8.298650833465093 -8.298650833465093 -12.967215344684003
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 exact $'333' $'333' $'33'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 none $'' $'000' $'00'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 none $'' -7.654 -7.654
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 exact 35 35 -2
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 exact $'21.25' $'15.25' $'21.25'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 exact $'5' $'5' $'-2.0'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 exact 34 -1 34
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 none $'' $'1.1' $'1.1'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 none $'' $'1.205' $'1.205'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 exact $'415' $'415' $'-9.12'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 exact $'3113' $'-8,9' $'3113'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 exact $'3' $'-9.12' $'3'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 exact $'6.7' $'6.7' $'3,415'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 exact $'63371.25' $'1.23' $'63371.25'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 exact $'21.20' $'21.20' $'00'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 exact $'63371.25' $'3113' $'63371.25'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 float -5.75363867961704 -15.232196952601557 -5.75363867961704
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 exact $'11' $'11' $'1.125'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 exact $'13.323' $'13.323' $'1.323'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 exact $'11' $'11' $'1.20'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 exact 12 12 11
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 float -7.654 $'-84,45' -7.654
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 exact 84 84 -2
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 exact -1 -3 -1
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 exact $'13.323' $'13.323' $'1.225'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 exact $'15.25' $'1.23' $'15.25'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 exact $'145' $'145' $'1.0205'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 exact 35 1 35
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 exact $'-2.000' $'-2.000' $'-9.123'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 exact $'3300' $'3300' $'4,45'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 exact $'3,415' $'3,415' $'0'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 exact $'3415' $'3415' $'3,415'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 exact $'21.25' $'1.00000001' $'21.25'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 none $'' $'33.0' $'33.0'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 float 2.767386384178415 2.767386384178415 -7.654
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 exact $'000' $'000' $'-2.000'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 none $'' -15.232196952601557 -15.232196952601557
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 exact $'5' $'5' $'-15,4159'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 float 2.767386384178415 2.767386384178415 -8.226976895748662
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 exact $'41,45' $'1.00000001' $'41,45'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 exact $'-6.00075' $'-6.75' $'-6.00075'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 float -8.900537956858544 -8.900537956858544 -12.774935986016603
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 exact $'1.11' $'-9.12' $'1.11'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 exact $'7' $'-6.00075' $'7'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 exact 84 $'0' 84
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 exact $'15,4115' $'-6.7' $'15,4115'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 exact $'1.33000323' $'1.133000323' $'1.33000323'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 exact $'21.25' $'-6.75' $'21.25'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 none $'' 12 12
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 exact $'63371.25' $'1.1' $'63371.25'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 float -5.75363867961704 -5.75363867961704 -12.774935986016603
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 exact $'6337' $'6337' $'-84,45'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 exact $'11.1' $'11.1' $'1.1'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 float 3.712550934925414 3.712550934925414 2.767386384178415
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 exact $'1.25' $'-8,9' $'1.25'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 none $'' $'-9.12' $'-9.12'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 exact $'6.7' $'6.7' $'-15,41159'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 float -4.5668177959472835 -7.654 -4.5668177959472835
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 none $'' $'-6.7' $'-6.7'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 exact 70 1 70
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 exact $'125' $'125' $'21.25'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 exact $'15,41' $'15,41' $'1'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 exact $'1.00000001' $'1.000000001' $'1.00000001'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 exact $'115.25' $'-2.0' $'115.25'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 exact $'11.23' $'-15,41159' $'11.23'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 float -7.654 -9.13887722899935 -7.654
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 exact $'1.125' $'-2.000' $'1.125'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 exact $'6.7' $'00' $'6.7'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 none $'' $'11.23' $'11.23'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 exact 11 -3 11
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 exact $'41,4' $'41,4' $'4,45'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 exact 70 -2 70
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 none $'' 34 34
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 exact 11 -4 11
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 none $'' $'1.20' $'1.20'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 exact $'44' $'-9.12' $'44'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 exact $'41,45' $'-6.7' $'41,45'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 exact $'151,411115' $'151,411115' $'15,4115'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 exact $'3415' $'-6.7' $'3415'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 exact $'1.23' $'-.123' $'1.23'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 exact $'1.215' $'1.20000' $'1.215'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 none $'' -12.967215344684003 -12.967215344684003
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 exact $'1.23' $'-9.1' $'1.23'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 exact $'1225' $'1.23' $'1225'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 none $'' $'4,45' $'4,45'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 exact $'1415.23' $'-.123' $'1415.23'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 exact $'15,41' $'15,41' $'11'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 exact $'13.02125' $'1.23' $'13.02125'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 none $'' $'1.02205' $'1.02205'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 exact $'77' $'77' $'7'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 exact -3 -4 -3
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 exact $'11' $'6.7' $'11'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 exact $'115.25' $'115.25' $'-2'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 float -7.654 -8.648925493228285 -7.654
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 float -7.654 -12.774935986016603 -7.654
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 exact $'000' $'-2.0044' $'000'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 exact $'1415.23' $'415' $'1415.23'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 exact $'115.25' $'.0' $'115.25'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 exact 1 -2 1
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 exact $'3.0' $'.7' $'3.0'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 exact $'41,45' $'41,45' $'1.1'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 exact $'3415' $'1,545' $'3415'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 exact $'1.03' $'00' $'1.03'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 exact $'-8,9' $'-8,9' -9.761009327429885
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 float 3.14 2.8215418518706716 3.14
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 exact $'1.11' $'-2.0' $'1.11'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 none $'' -7.014581866391794 -7.014581866391794
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 none $'' -7.947227268681752 -7.947227268681752
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 exact $'15,4115' $'1.225' $'15,4115'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 float 2.8215418518706716 2.8215418518706716 -7.014581866391794
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 exact $'13.02125' $'-8,9' $'13.02125'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 exact $'41,4' $'41,4' $'33'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 float -10.397627547678898 -10.397627547678898 -11.107660229810385
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 exact $'11.23' $'-9.12' $'11.23'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 exact $'7' $'-125.00075' $'7'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 exact $'1.20000' $'1.20000' $'1.00000001'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 exact 33 -1 33
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 none $'' $'0011' $'0011'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 exact 34 2 34
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 exact $'1225' $'1225' $'13.02125'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 exact $'1.25' $'1.25' $'-2'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 float 4.569736337135209 2.767386384178415 4.569736337135209
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 none $'' $'-2' $'-2'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 exact $'145' $'1,45' $'145'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 exact $'000' $'000' -3
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 exact 35 -1 35
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 none $'' $'33' $'33'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 exact $'155' $'155' $'15'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 exact 36 -1 36
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 exact $'000' $'-8,9' $'000'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 exact $'151,411115' $'1,250' $'151,411115'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 exact $'63371.25' $'63371.25' $'6337'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 float -7.014581866391794 -12.774935986016603 -7.014581866391794
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 exact $'3333300' $'1,545' $'3333300'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 float -8.648925493228285 -8.648925493228285 -98.33564388101799
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 exact $'00' $'00' $'-9.123'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 exact $'0' $'0' $'-9.123'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 exact $'415' $'415' $'-9.1'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 none $'' $'155' $'155'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 exact $'1' $'1' $'-9.12'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 float -5.75363867961704 -5.75363867961704 -7.654
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 none $'' $'1.000000001' $'1.000000001'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 exact $'3,415' $'00' $'3,415'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 float -8.226976895748662 -9.761009327429885 -8.226976895748662
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 exact $'1.205' $'1.205' $'1.00000001'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 exact $'115.25' $'115.25' $'15,415'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 float -6.4514534689514935 -6.4514534689514935 -7.654
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 none $'' -6.122895581745484 -6.122895581745484
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 exact 38 -1 38
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 exact $'15500' $'15500' $'67.7'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 float 4.569736337135209 4.569736337135209 2.767386384178415
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 exact $'11.23' $'11.23' $'.7'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 exact $'16.77' $'16.7' $'16.77'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 exact $'77' $'33' $'77'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 exact $'12257' $'12257' $'13.02125'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 none $'' $'-6.00075' $'-6.00075'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 exact $'63371.25' $'-15,4159' $'63371.25'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 exact $'11.125' $'1.125' $'11.125'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 exact $'55' $'55' $'5'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 exact $'03415' $'03415' $'1,45'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 exact $'1,5' $'1,5' $'1.25'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 exact $'1,45' $'1,45' $'00'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 none $'' -69.38740384414959 -69.38740384414959
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 exact $'11' 1 $'11'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 exact $'.0' $'-8,9' $'.0'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 float -8.648925493228285 -8.648925493228285 -8.74973784205587
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 exact $'2151,250' $'2151,250' $'-2'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 exact $'12251' $'1' $'12251'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 exact $'-9.12' $'-91.12' $'-9.12'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 exact $'41.22515' $'41.22515' $'-9.1'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 exact $'1.2155' $'.7' $'1.2155'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 exact $'33.0' $'33.0' $'-2.0'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 exact $'1.233' $'1.233' $'1.23'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 exact $'1.0000' $'-9.1' $'1.0000'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 exact $'41,455' $'41,455' $'-9.1'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 exact $'415' $'415' $'414,45'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 exact $'1.125' $'1.125' $'-8,9'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 exact $'4,45' $'4,45' $'1.1'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 none $'' $'000' 0
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 exact $'63371.25' $'63371.25' $'3415'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 float -4.5668177959472835 -9.13887722899935 -4.5668177959472835
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 exact $'3333' $'333' $'3333'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 exact $'3333' $'-15,41593' $'3333'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 exact 84 -3 84
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 exact $'41,45' $'1,45' $'41,45'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 exact 84 36 84
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 exact $'41,4' $'41,4' $'1,'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 exact $'-9.12' $'-9.12' $'-15,4159'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 exact $'151.25' $'151.25' $'-2.0'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 exact $'12257' $'12257' $'-9.1'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 exact $'1,45' $'1.3300023' $'1,45'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 exact $'155' $'1.2155' $'155'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 exact -2 -4 -2
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 float -4.51094653769451 -7.915238266264661 -4.51094653769451
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 exact $'6337' $'6337' $'1.215'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 exact $'12215' $'12215' $'1225'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 exact $'16.77' $'5' $'16.77'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 exact $'1.02205' $'-2.0' $'1.02205'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 exact 75 75 -68
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 none $'' -68 -68
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 exact $'155' $'151.235' $'155'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 float -7.014581866391794 -7.945789698508423 -7.014581866391794
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 exact $'1,5' $'0' $'1,5'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 exact 84 $'00' 84
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 exact $'3333300' $'3333300' $'13415,545'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 exact $'444' $'-9.12' $'444'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 exact $'1.2205' $'1.2205' $'1.00000001'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 float -7.915238266264661 -12.774935986016603 -7.915238266264661
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 exact $'15500' $'15500' $'41,45'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 exact $'777' $'777' $'000'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 exact $'3300' $'00' $'3300'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 none $'' $'1' $'1'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 exact $'03415' $'03415' $'1.23'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 float -7.654 -7.654 -12.774935986016603
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 exact $'0011' $'1.20' $'0011'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 exact $'1.5' $'-9.123' $'1.5'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 exact 34 11 34
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 exact $'111' $'111' $'1'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 float -7.014581866391794 -15.232196952601557 -7.014581866391794
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 float -69.38740384414959 -69.90474800626136 -69.38740384414959
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 exact $'151.25' $'00' $'151.25'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 exact $'-9.12' $'-9444.12' $'-9.12'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 none $'' $'15' $'15'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 exact $'11.23' $'11.23' $'11.123'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 float -5.649489992448723 -15.232196952601557 -5.649489992448723
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 exact 0 0 -4
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 exact $'1.000000001' $'1.0000000001' $'1.000000001'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 none $'' -9.876 -9.876
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 exact $'1.25' $'-91.1215' $'1.25'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 exact $'0' $'0' $'-91.1215'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 exact $'55' $'55' $'-2.0'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 exact $'3113' $'3113' $'151.235'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 exact $'1.2333330025' $'-91.12' $'1.2333330025'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 exact $'0' $'0' $'-2'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 exact $'77' $'-125.00075' $'77'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 exact $'13415,5451' $'13415,5451' $'1'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 exact $'01.03' $'00' $'01.03'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 exact 35 34 35
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 none $'' $'3,4415' $'3,4415'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 float -8.298650833465093 -8.298650833465093 -12.0138597047669
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 exact 34 34 0
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 none $'' $'115.25' $'115.25'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 exact $'-2.0' $'-84,45' $'-2.0'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 float -9.876 -14.727099773983543 -9.876
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 exact $'1,45' $'1,45' $'-9.1'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 none $'' $'63371.25' $'63371.25'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 exact $'-2.0' $'-15,41159' $'-2.0'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 exact $'1,545' $'1,545' $'-84,45'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 none $'' -8.298650833465093 -8.298650833465093
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 none $'' $'414,45' $'414,45'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 exact $'21.125' $'11' $'21.125'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 exact $'1.5' $'1.5' $'1.233'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 exact 2 -1 2
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 exact $'1,250' $'1,250' $'1.2155'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 exact $'111.23' $'111.23' $'11.23'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 exact $'15,41' $'1' $'15,41'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 exact $'1.33003' $'1.25' $'1.33003'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 exact $'1.2205' $'1.2205' $'1.000000001'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 exact $'-2.0' $'-91.1215' $'-2.0'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 exact $'11.23' $'11.223' $'11.23'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 none $'' $'3415' $'3415'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 exact $'13415,5451' $'-15,4159' $'13415,5451'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 exact 11 11 2
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 exact $'-6.00075' $'-6.050075' $'-6.00075'
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 exact $'33' $'33' $'-9.123'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 exact 1 1 -4
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 float -4.9122923154404425 -5.75363867961704 -4.9122923154404425
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 none $'' $'-6.050075' $'-6.050075'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 exact 38 38 -50
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 exact $'9.1' $'9.1' $'-9.1'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 exact $'6337' $'6337' $'-.123'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 float -7.915238266264661 -7.915238266264661 -8.22566929632332
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 exact $'77' $'0' $'77'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 exact $'3333' $'3333' $'33'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 none $'' -9.084182019357039 -9.084182019357039
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 exact $'-2' $'-2.0044' $'-2'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 none $'' $'13.02125' $'13.02125'
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 exact $'63371.275' $'1.23' $'63371.275'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 exact $'15500' $'15500' $'1.5'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 exact $'3415' $'3415' $'1.2'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 float -5.649489992448723 -5.649489992448723 -7.959931287366305
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 exact $'1.205' $'1.2034155' $'1.205'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 exact 12 -68 12
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 exact $'1.22205' $'1.22205' $'1.2205'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 exact $'115' $'115' $'1.225'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 exact $'55' $'55' $'-2.0044'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 exact $'33' $'1,54533' $'33'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 exact $'12251' $'444' $'12251'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 exact $'1.5' $'0' $'1.5'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 exact $'13.02125' $'1.02125' $'13.02125'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 exact $'3333' $'-6.7333' $'3333'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 exact $'1.2155' $'1.2155' $'-6.050075'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 exact $'33' $'-6.75' $'33'
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 exact $'-15,41159' $'-11159' $'-15,41159'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 exact $'1,45' $'1.2' $'1,45'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 none $'' $'-2.0' $'-2.0'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 exact $'215150' $'215150' $'2151,2550'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 exact $'1,4' $'1.0205' $'1,4'
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 exact $'11.23' $'1.125' $'11.23'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 exact $'41,4' $'41,4' $'3,415'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 exact $'115.255' $'115.255' $'115.25'
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 float -4.51094653769451 -4.51094653769451 -5.4389252401123995
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 exact $'41533' $'41533' $'1415.23'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 exact $'1.020000' $'1.020000' $'1.00000001'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 exact $'414' $'414' $'41,4'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 float -7.654 -7.654 -9.761009327429885
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 exact $'15500' $'15500' $'1515'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 none $'' $'000' $'000'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 float 3.14 3.14 -6.122895581745484
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 none $'' $'3300' $'3300'
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 exact $'11.1' $'1.0205' $'11.1'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 exact $'3,415' $'1.02125' $'3,415'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 exact $'01.03' $'01.03' $'0'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 exact $'3,44115' $'1.5' $'3,44115'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 none $'' $'1.2034155' $'1.2034155'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 none $'' $'1225' $'1225'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 exact $'115' $'11' $'115'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 exact $'1.2333330025' $'1.2333330025' $'-91.12'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 exact $'3113' $'3113' $'-2'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 exact $'77' $'-6.00075' $'77'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 none $'' $'1.1333000323' $'1.1333000323'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 float -9.876 -9.876 -13.001526912961886
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 exact $'15500' $'15500' $'67.'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 exact $'12215' $'12215' $'11225'
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 none $'' $'-2.' $'-2.000'
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 none $'' $'3,4341515' $'3,4341515'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 exact $'13.323' $'13.323' $'1.23'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 exact $'16.7' $'5' $'16.7'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 float -5.75363867961704 -8.74973784205587 -5.75363867961704
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 exact $'1.2205' $'-9444.12' $'1.2205'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 none $'' $'15,41000' $'15,41000'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 exact $'1,45' $'1,45' -50
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 exact $'1.2125' $'1.2125' $'1.2'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 float 3.712550934925414 3.712550934925414 -6.06088794991491
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 float 2.767386384178415 -7.947227268681752 2.767386384178415
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 float -9.084182019357039 -98.33564388101799 -9.084182019357039
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 exact $'701.037' $'701.037' $'77'
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 exact $'9.1' $'1.23335' $'9.1'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 exact 75 75 1
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 exact $'13.323' $'1.20' $'13.323'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 exact $'1.03' $'0' $'1.03'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 exact $'1.123' $'1.123' $'-6.7'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 exact $'15,4115' $'1.22205' $'15,4115'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 exact 0 $'-15,41159' 0
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 exact $'155' $'-15,41593113' $'155'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 exact $'13.323' $'13.323' $'-9.123'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 float -5.75363867961704 -69.90474800626136 -5.75363867961704
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 exact $'11' $'1.20' $'11'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 exact $'155' $'-6.7' $'155'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 exact $'12.2155' $'12.2155' $'1.2155'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 exact $'1225' $'1.02205' $'1225'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 exact $'71.33003' $'3,4415' $'71.33003'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 exact $'44115' $'44115' $'4415'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 none $'' $'441,45' $'441,45'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 none $'' $'13415,5451' $'13415,5451'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 exact 2 $'1,' 2
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 none $'' 1 $'1.'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 exact $'100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000' $'100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000' 2
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 float -1.0 -1.0 $'-2,3'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 exact $'5,1' $'5,1' -6
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 exact $'1.1' $'1.1' $'1.0'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 none $'' $'1.' 1
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 none $'' $'0.0' 0
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 float -9.876 -11.11171337843259 -9.876
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 exact $'-9.123' $'-23' $'-9.123'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 none $'' $'-2.0' $'-2'
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 float -7.654 -7.654 $'-9.123'
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 exact 0 0 -3
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 exact $'-9.123' -11.11171337843259 $'-9.123'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 none $'' 3.14 3.14
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 exact $'-3.023' $'-3.023' $'-9.123'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 exact $'-9.123' $'-26.73' $'-9.123'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 float 3.5098365670180556 3.14 3.5098365670180556
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 exact 0 -3 0
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 exact $'0' $'0' -3
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 exact $'1.25' $'1.2' $'1.25'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 float 3.5098365670180556 3.5098365670180556 3.14
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 exact $'1,250' $'1,250' $'-3.023'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 exact $'1.2' 1 $'1.2'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 exact $'1,45' $'1,45' $'1.23'
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 exact $'1.00000001' $'-26.73' $'1.00000001'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 exact $'-2' $'-6.7' $'-2'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 exact $'1.00000001' $'-2' $'1.00000001'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 exact $'1.2' $'.2' $'1.2'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 none $'' -11.11171337843259 -11.11171337843259
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 float 4.452161057484629 4.452161057484629 -9.876
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 none $'' 4.452161057484629 4.452161057484629
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 none $'' $'3.0' $'3.0'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 exact $'-9.123' -11.931240615627274 $'-9.123'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 exact $'-2.03' $'-9.123' $'-2.03'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 exact $'1,250' $'1,250' $'1.00000001'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 exact $'11.000000010' $'1,250' $'11.000000010'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 float -9.707613442054273 -9.876 -9.707613442054273
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 exact $'11.000000010' $'-23' $'11.000000010'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 exact $'11.00000001' $'1,250' $'11.00000001'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 exact $'.2' -5.403249230556667 $'.2'
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 exact $'-2.0' $'-2.0' $'-9.123'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 exact $'-3.023' $'-3.023' -7.654
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 exact $'-2' $'-2' $'-9.123'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 none $'' $'6.7' $'6.7'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 float -9.514520957128042 -9.514520957128042 -9.876
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 none $'' -9.514520957128042 -9.514520957128042
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 exact $'23' $'23' 0
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 float 3.14 1.9155795783061915 3.14
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 exact 11 11 -2
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 float -8.997546011069746 -9.876 -8.997546011069746
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 float -9.514520957128042 -9.876 -9.514520957128042
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 float -5.403249230556667 -5.403249230556667 -7.654
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 exact $'-2.0' $'-9.123' $'-2.0'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 exact 11 $'0' 11
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 float -8.997546011069746 -9.514520957128042 -8.997546011069746
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 exact $'1.00000001' $'1.00000001' $'-6.7'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 exact $'-2' $'-21.00000001' $'-2'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 exact $'0' -6.410274451315487 $'0'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 float -9.876 -9.876 -12.944537034527363
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 none $'' 2.1344375030805596 2.1344375030805596
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 exact $'1,250' $'1,250' $'-2.03'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 float 2.506774567617957 2.506774567617957 1.6388390454446027
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 none $'' $'-3.023' $'-3.023'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 exact $'23' $'23' $'1.000000001'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 float 2.506774567617957 2.506774567617957 1.0206072532818764
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 exact $'1.000000001' $'1.000000000' $'1.000000001'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 float -4.636255829707621 -4.636255829707621 -8.997546011069746
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 exact $'3' -6.410274451315487 $'3'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 exact $'1.23' $'1.23' $'-9.2'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 exact $'11.000000010' -7.654 $'11.000000010'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 exact $'1.00000001' $'-2.73' $'1.00000001'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 float -9.876 -11.651945761505571 -9.876
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 none $'' -4.636255829707621 -4.636255829707621
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 exact $'0' -4 $'0'
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 exact $'116.700000001' $'116.700000001' $'1.000000001'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 exact $'1.000000001' $'1.000000001' $'-9.2'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 none $'' $'116.700000001' $'116.700000001'
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 exact $'6.7' $'1.000000000' $'6.7'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 exact $'6.77' $'-8,9' $'6.77'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 exact 11 -2 11
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 float -6.104752540884294 -6.104752540884294 -9.876
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 float -7.934743523840704 $'-8,9' -7.934743523840704
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 float -6.104752540884294 -9.514520957128042 -6.104752540884294
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 float -8.997546011069746 -9.05245650953129 -8.997546011069746
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 float -11.11171337843259 -11.11171337843259 -11.931240615627274
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 none $'' 2.091017020991142 2.091017020991142
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 none $'' -5.403249230556667 -5.403249230556667
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 exact $'116.700000001' $'116.700000001' $'-9.2'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 exact $'-9.123' -9.686625445264218 $'-9.123'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 float 3.1711504871820364 3.1711504871820364 3.14
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 exact $'116.700000001' $'116.7000000001' $'116.700000001'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 exact 0 0 $'-22'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 none $'' -11.651945761505571 -11.651945761505571
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 exact $'11.0000000100' $'1,250' $'11.0000000100'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 float 3.1711504871820364 -4.636255829707621 3.1711504871820364
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 none $'' $'-22' $'-22'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 none $'' $'11.0000000100' $'11.0000000100'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 exact $'-9' $'-9' $'-9.123'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 float 3.14 3.14 2.091017020991142
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 exact $'-2.03' $'-2.73' $'-2.03'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 none $'' $'-2.03' $'-2.03'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 exact $'3' -5.980190696257784 $'3'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 exact $'-3.023' $'-33.023' $'-3.023'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 exact $'6.7' $'6.7' $'-2.0'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 float 4.073918637875315 3.865653910216933 4.073918637875315
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 exact $'33' $'31.2' $'33'
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 exact $'-2.023' $'-2.023' $'-2.03'
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 float -5.980190696257784 -5.980190696257784 -9.514520957128042
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 none $'' -8.374241519953129 -8.374241519953129
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 exact $'23' $'23' $'-9.123'
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 float 1.8062716857029506 -3 1.8062716857029506
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 none $'' 3.1711504871820364 3.1711504871820364
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 exact $'-2' $'-2' $'-22'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 float 1.6388390454446027 -6.104752540884294 1.6388390454446027
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 float 2.079441987825791 -5.980190696257784 2.079441987825791
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 float 3.5119518593157366 3.5119518593157366 2.506774567617957
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 exact $'-2.00' -6.410274451315487 $'-2.00'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 exact $'116.7000000001' $'116.7000000001' $'-6.7'
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 exact $'1.00000001' -6.410274451315487 $'1.00000001'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 exact $'6.7' $'-8,9' $'6.7'
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 float 3.14 1 3.14
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 float 1.8180729788847423 1.8180729788847423 1.7876030675945356
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 float -7.654 -8.906662049468062 -7.654
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 float -5.980190696257784 -5.980190696257784 -9.804910491929277
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 float -11.651945761505571 -11.651945761505571 -12.944537034527363
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 exact $'-8,9' $'-89' $'-8,9'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 float 2.1344375030805596 1.1541131551442234 2.1344375030805596
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 none $'' -9.707613442054273 -9.707613442054273
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 float -8.906662049468062 -8.906662049468062 -11.11171337843259
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 exact $'33' $'23' $'33'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 float 4.073918637875315 4.063414424831626 4.073918637875315
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 exact $'31.23' $'31.23' $'1.23'
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 float -9.707613442054273 -11.617559750797245 -9.707613442054273
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 float -9.05245650953129 -11.651945761505571 -9.05245650953129
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 float 1.8062716857029506 1.8062716857029506 -9.514520957128042
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 exact $'-9.123' $'-9.123' $'-26.73'
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 exact $'116.700000001' $'-2.73' $'116.700000001'
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 float 4.063414424831626 4.063414424831626 -9.755810211622222
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 exact $'-9.123' -9.208288330318375 $'-9.123'
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 exact 49 0 49
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 exact $'11.00000001' $'1,5250' $'11.00000001'
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 float 1.1541131551442234 -11.651945761505571 1.1541131551442234
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 float -7.7849907211524485 -7.7849907211524485 -8.997546011069746
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 exact $'11.00000001' $'1.00000001' $'11.00000001'
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 float 2.8877032195044543 -9.804910491929277 2.8877032195044543
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 exact $'-21.00000001' $'-29.123' $'-21.00000001'
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 float 1.8180729788847423 1.8180729788847423 -9.514520957128042
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 exact $'1.000000001' $'1.000000001' $'-29.123'
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 float 3.898938614903911 3.898938614903911 3.1711504871820364
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 float -7.654 -8.543777712835121 -7.654
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 exact $'3.0' $'-2.00' $'3.0'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 exact $'11.0000000100' $'-26.73' $'11.0000000100'
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 exact $'1.2' $'1.2' $'-2.00'
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 float -4.636255829707621 -4.636255829707621 -11.651945761505571
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 exact $'1,45' $'1,45' $'-21.00000001'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 float -11.651945761505571 -11.651945761505571 -18.187100371299287
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 exact $'116.700000001' $'3.0' $'116.700000001'
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 exact $'116.7000000001' $'116.7000000001' $'-9.123'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 exact $'11.0000000100' $'1.000000001' $'11.0000000100'
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 exact $'11.000000010' $'-2.03' $'11.000000010'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 none $'' 2 2
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 float 1.9155795783061915 1.9155795783061915 -11.651945761505571
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 float 4.452161057484629 4.452161057484629 2.506774567617957
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 none $'' 1.8180729788847423 1.8180729788847423
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 exact $'116.700000001' $'3.' $'116.700000001'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 exact $'-9.123' $'-9.2' $'-9.123'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 float 4.452161057484629 3.5119518593157366 4.452161057484629
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 none $'' $'-9.2' $'-9.2'
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 exact $'116.700000001' $'116.700000001' $'1.0001'
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 none $'' $'.2' $'.2'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 float 2.6874712351441374 2.6874712351441374 -9.514520957128042
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 exact $'.2' $'.2' $'-9.123'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 exact 2 0 2
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 float 3.865653910216933 -4.636255829707621 3.865653910216933
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 exact $'.2' $'.2' $'-2.023'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 none $'' $'-9.1213' $'-9.1213'
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 exact $'31.2' $'31.2' $'-9.2'
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 float 4.073918637875315 -11.651945761505571 4.073918637875315
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 exact $'33.' $'3.' $'33.'
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 exact $'23' $'23' -11.11171337843259
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 float -8.997546011069746 -11.651945761505571 -8.997546011069746
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 exact 11 $'-2.023' 11
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 none $'' -9.686625445264218 -9.686625445264218
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 float 1.7459388376772054 1.7459388376772054 1.322437089578019
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 float 2.226295551080672 -7.934743523840704 2.226295551080672
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 exact $'1.00000001' $'-6.72' $'1.00000001'
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 float 2.2929741837650237 2.2929741837650237 1.322437089578019
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 float 4.063414424831626 4.063414424831626 3.14
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 float 4.031158731806144 4.031158731806144 -9.514520957128042
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 exact 12 -3 12
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 exact 11 0 11
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 exact $'3.0' $'3.0' $'1.2'
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 exact $'1123700000001' $'1123700000001' $'116.700000001'
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 float 1.8062716857029506 -2 1.8062716857029506
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 float -9.686625445264218 -9.707613442054273 -9.686625445264218
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 float -4.636255829707621 -4.636255829707621 -15.114554817875211
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 none $'' $'-21.00000001' $'-21.00000001'
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 none $'' 1.6388390454446027 1.6388390454446027
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 none $'' $'-99.2' $'-99.2'
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 float 1.8180729788847423 1.8180729788847423 -6.410274451315487
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 float 0.2002599393512665 -11.651945761505571 0.2002599393512665
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 exact $'8,9' $'8,9' $'-8,9'
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 float -9.686625445264218 -9.804910491929277 -9.686625445264218
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 float 2.1344375030805596 -7.187050569843611 2.1344375030805596
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 exact $'31.23' $'31.23' $'1.000000001'
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 exact -3 -3 -4
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 float 4.031158731806144 4.031158731806144 -9.804910491929277
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 float 3.898938614903911 3.898938614903911 -5.403249230556667
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 none $'' 2.6874712351441374 2.6874712351441374
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 exact 12 12 2
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 exact $'11.0000000100' $'-9.2' $'11.0000000100'
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 exact $'1.0000001' $'1.000000001' $'1.0000001'
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 exact $'00100' $'-9.2' $'00100'
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 float 1.6412621306995587 1.6412621306995587 1.6388390454446027
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 float -6.410274451315487 -18.187100371299287 -6.410274451315487
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 exact $'-2' $'-3.023' $'-2'
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 float 1.6388390454446027 1.6388390454446027 -11.931240615627274
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 exact $'1123700000001' $'1123700000001' $'3.0'
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 exact $'1.0010000001' $'1.0010000001' $'1.000000001'
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 exact $'111.0000' $'111.0000' $'11.0000000100'
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 exact $'-22' $'-22' $'-26.73'
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 float 3.8141252898018707 3.8141252898018707 3.7057202433370326
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 exact $'-9.123' $'-9.123' $'-9.1323'
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 float 3.865653910216933 3.865653910216933 2.6874712351441374
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 float -5.980190696257784 -5.980190696257784 -6.631137567433889
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 exact $'-2.0' $'-2.0' -7.654
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 float 3.5119518593157366 3.5119518593157366 -9.707613442054273
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 exact $'11.000000010' $'-20.03' $'11.000000010'
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 float -4.076712034563361 -4.076712034563361 -9.05245650953129
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 float 2.8877032195044543 1.6388390454446027 2.8877032195044543
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 exact $'00' -6.410274451315487 $'00'
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 exact 11 11 1
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 exact $'31.2' $'31.2' $'-9.123'
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 float 3.5605751592559205 3.5605751592559205 -9.876
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 exact $'00100' $'00100' $'1.23'
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 float 4.063414424831626 4.063414424831626 -9.208288330318375
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 float -5.403249230556667 -5.403249230556667 -6.410274451315487
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 exact $'1.25' $'1.25' $'-9.123'
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 none $'' -7.934743523840704 -7.934743523840704
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 float -8.468456444880985 -9.344465870872105 -8.468456444880985
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 exact $'11.000000010' $'1.0010000001' $'11.000000010'
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 exact $'0' -3 $'0'
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 exact $'1.000000000' $'-9.123' $'1.000000000'
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 exact $'116.700000001' $'116.700000001' $'-9.92'
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 exact $'1.001' $'1.001' $'-6.7'
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 exact $'116.700000001' $'33.' $'116.700000001'
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 exact $'-9.' $'-9.' $'-9.2'
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 none $'' -4 -4
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 none $'' $'-9.11223' $'-9.11223'
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 float 1.5604055856320835 1.5604055856320835 1.1541131551442234
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 float 4.452161057484629 4.073918637875315 4.452161057484629
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 none $'' 3.7057202433370326 3.7057202433370326
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 exact $'-6.72' $'-6.72' $'-9.123'
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 float -3.105257478570193 -3.105257478570193 -4.636255829707621
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 exact $'-9' $'-9' $'-93.123'
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 float 5.408759332706278 -8.468456444880985 5.408759332706278
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 none $'' $'11.0000000010' $'11.0000000010'
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 exact $'116.7000000001' $'-20.03' $'116.7000000001'
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 float 3.5119518593157366 -13.993306012707142 3.5119518593157366
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 float 3.14 -11.651945761505571 3.14
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 float -5.403249230556667 -5.403249230556667 -9.755810211622222
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 float -8.468456444880985 -20.35575943991219 -8.468456444880985
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 float 4.452161057484629 2.1344375030805596 4.452161057484629
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 float -5.129467798985429 -5.129467798985429 -7.654
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 exact $'1.00000001' $'1.00000001' $'-9.123'
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 exact $'.2' -11.328754454519512 $'.2'
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 float -8.906662049468062 -8.906662049468062 -11.210098728611017
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 exact 12 12 1
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 exact $'-212.00000001' $'-2201' $'-212.00000001'
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 none $'' 3.898938614903911 3.898938614903911
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 float -6.104752540884294 -9.876 -6.104752540884294
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 float 3.865653910216933 -9.755810211622222 3.865653910216933
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 float 1.4502280067005207 -6.104752540884294 1.4502280067005207
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 exact $'1232' $'.2' $'1232'
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 float 3.14 3.14 1.9155795783061915
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 float 3.5605751592559205 3.5605751592559205 -13.304004571051902
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 float -8.468456444880985 -18.187100371299287 -8.468456444880985
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 exact $'1.000000000' $'1.000000000' $'-9.1233'
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 none $'' $'1,5250' $'1,5250'
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 exact -4 -5 -4
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 float -8.056337912443711 -8.056337912443711 -8.997546011069746
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 none $'' $'11.000000010' $'11.000000010'
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 none $'' 1.9155795783061915 1.9155795783061915
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 exact $'116.7000000001' $'33' $'116.7000000001'
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 float 0.6862384998319798 -11.651945761505571 0.6862384998319798
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 float 3.14 3.14 1.3891044281947666
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 exact $'.2' $'-26.73' $'.2'
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 exact 11 10 11
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 float -11.651945761505571 -12.623799923993685 -11.651945761505571
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 exact 48 0 48
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 float -11.328754454519512 -11.651945761505571 -11.328754454519512
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 none $'' 1.5604055856320835 1.5604055856320835
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 float -9.686625445264218 -9.686625445264218 -9.707613442054273
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 float -11.05875160279082 -11.05875160279082 -11.651945761505571
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 float 2.1873356443842775 2.1873356443842775 1.9155795783061915
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 float -6.484980695659161 -6.484980695659161 -6.642959048484541
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 exact $'1,20' $'1,20' $'-3.023'
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 float 3.5119518593157366 3.5119518593157366 1.4502280067005207
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 float -8.997546011069746 -9.064301674215525 -8.997546011069746
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 exact $'-9.123' -13.962701352806974 $'-9.123'
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 float 4.073918637875315 -9.804910491929277 4.073918637875315
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 float 3.14 2.581352134350697 3.14
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 float 1.1019679079350322 0.8812652369326962 1.1019679079350322
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 float -5.436029261483907 -5.436029261483907 -9.876
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 exact $'-9.123' $'-30.023' $'-9.123'
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 exact 11 11 -3
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 float 1.1541131551442234 -7.934743523840704 1.1541131551442234
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 float -8.468456444880985 -22.122410199397468 -8.468456444880985
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 exact $'3.0' $'-9' $'3.0'
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 float 3.865653910216933 1.910960686555556 3.865653910216933
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 float 1.5604055856320835 1.5604055856320835 -4.636255829707621
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 none $'' -5.436029261483907 -5.436029261483907
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 float 3.5119518593157366 -13.056145599512103 3.5119518593157366
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 float 2.1344375030805596 2.1344375030805596 -13.962701352806974
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 float -6.887985839769855 -6.887985839769855 -8.906662049468062
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 exact $'11.000000001' $'11.000000001' $'1,5250'
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 exact 49 -3 49
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 none $'' $'1,20' $'1,20'
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 float 2.0493903471747634 1.6388390454446027 2.0493903471747634
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 exact $'.2' $'.2' $'-9.92'
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 none $'' 1.7459388376772054 1.7459388376772054
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 exact $'1,250' $'1,250' $'-9.1213'
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 float -9.514520957128042 -11.617559750797245 -9.514520957128042
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 float 3.865653910216933 1.5604055856320835 3.865653910216933
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 float 2.226295551080672 2.226295551080672 1.4502280067005207
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 exact $'-9.1213' $'-9.1213' $'-91.1213'
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 float 2.971135439138305 2.091017020991142 2.971135439138305
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 float -13.962701352806974 -15.114554817875211 -13.962701352806974
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 exact $'116.700000001' $'116.700000001' $'1.0010000001'
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 exact $'-8,9' $'-8,99' $'-8,9'
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 none $'' $'00100' $'00100'
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 exact $'1232' $'-2.0300' $'1232'
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 exact $'31.23' $'1.3323' $'31.23'
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 exact $'116.700000001' $'-29.123' $'116.700000001'
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 exact $'-2.0300' $'-2.0300' $'-8,9'
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 float 2.226295551080672 2.226295551080672 1.9861619902493355
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 float 4.044626695207136 3.898938614903911 4.044626695207136
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 float -4.636255829707621 -8.056337912443711 -4.636255829707621
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 exact $'11237000000011,5250' $'11237000000011,5250' 1.322437089578019
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 float -6.887985839769855 -6.887985839769855 -8.976482342288637
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 float 2.581352134350697 2.581352134350697 -12.38768626074286
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 float -5.980190696257784 -13.962701352806974 -5.980190696257784
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 float 3.14 3.14 2.7956678864919873
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 exact 3 3 -4
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 float 4.488747947339361 3.14 4.488747947339361
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 float 1.3891044281947666 1.3891044281947666 -6.104752540884294
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 exact 10 -63 10
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 float 4.063414424831626 4.063414424831626 -11.617559750797245
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 exact $'116.7000000001' $'116.7000000001' $'1,250'
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 float 2.1964045622059976 2.1964045622059976 1.8830987968399917
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 float 2.971135439138305 -3 2.971135439138305
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 exact $'31.23' $'31.23' $'-2.023'
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 float 1.8062716857029506 1.8062716857029506 -8.374241519953129
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 none $'' 1.1541131551442234 1.1541131551442234
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 float 1.4502280067005207 1.4502280067005207 -15.114554817875211
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 float -5.403249230556667 -5.403249230556667 -13.962701352806974
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 exact $'150' $'150' $'51,250'
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 exact $'6.7' $'1.0010000001' $'6.7'
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 none $'' 2.226295551080672 2.226295551080672
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 float 4.419932179709408 4.419932179709408 1.322437089578019
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 exact 10 0 10
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 float 5.408759332706278 -9.876 5.408759332706278
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 float 2.0493903471747634 1.784943491672312 2.0493903471747634
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 float -11.651945761505571 -11.94746282248088 -11.651945761505571
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 none $'' 1.322437089578019 1.322437089578019
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 float 2.226295551080672 2.226295551080672 -7.934743523840704
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 float 2.757142833975825 -9.804910491929277 2.757142833975825
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 none $'' 1.6412621306995587 1.6412621306995587
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 float 2.2669562582463536 2.2669562582463536 1.8062716857029506
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 float 2.6845541156529644 1.2806826733888153 2.6845541156529644
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 float 2.6874712351441374 -5.980190696257784 2.6874712351441374
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 exact $'51,250' $'-9.2' $'51,250'
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 float 3.5605751592559205 -9.707613442054273 3.5605751592559205
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 float 2.1964045622059976 -9.514520957128042 2.1964045622059976
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 float -12.000815116055994 -14.862049118108715 -12.000815116055994
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 none $'' $'1123700000001' $'1123700000001'
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 exact $'33.0' $'3' $'33.0'
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 float 1.5700165584201082 1.5700165584201082 1.1541131551442234
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 none $'' 1.1019679079350322 1.1019679079350322
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 none $'' -12.944537034527363 -12.944537034527363
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 exact $'3.0' $'-2.0' $'3.0'
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 float -9.208288330318375 -9.514520957128042 -9.208288330318375
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 exact $'1,2550' $'1,250' $'1,2550'
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 float -9.876 -22.122410199397468 -9.876
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 exact 49 2 49
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 float -8.997546011069746 -9.208288330318375 -8.997546011069746
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 exact $'33.' $'-21.00000001' $'33.'
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 float -7.654 -9.514520957128042 -7.654
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 none $'' -11.617559750797245 -11.617559750797245
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 float -5.980190696257784 -5.980190696257784 -15.114554817875211
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 float 1.6412621306995587 1.6412621306995587 -7.654
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 float 1.9455316441084491 -6.104752540884294 1.9455316441084491
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 float 3.1711504871820364 1.9155795783061915 3.1711504871820364
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 float 2.1140423577676475 2.1140423577676475 1.6388390454446027
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 none $'' $'11.00000001' $'11.00000001'
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 float 1.8062716857029506 1.8062716857029506 -8.997546011069746
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
  check 1005 float -7.654 -7.654 -9.804910491929277
  [ $? -eq 0 ] && echo "ok 1005 HEP_OK_TOKEN"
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
