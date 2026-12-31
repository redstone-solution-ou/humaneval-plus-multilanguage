source ./solution.sh

# check CASE EXPECTED STR...
check() {
  local c=$1; shift
  local expected=$1; shift
  local got
  got=$(match_parens "$@")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected" >&2
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'Yes' $'()(' $')'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'No' $')' $')'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'No' $'(()(())' $'())())'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'Yes' $')())' $'(()()('
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'Yes' $'(())))' $'(()())(('
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'No' $'()' $'())'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'Yes' $'(()(' $'()))()'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'No' $'((((' $'((())'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'No' $')(()' $'(()('
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'No' $')(' $')('
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'Yes' $'(' $')'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'Yes' $')' $'('
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'No' $'(' $'('
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'No' $'))' $'))'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'No' $'(' $'()())('
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'Yes' $'()()' $'()()()'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'No' $'(())' $')()('
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'No' $'()()' $'))'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'Yes' $'((' $'))'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'Yes' $'(((' $')))'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'No' $'()' $')()('
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'No' $'())(' $'()'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'No' $'(' $'(('
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'No' $'()()()()' $'))'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'No' $'()()()(' $'))'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'No' $'()()()(()())' $'))'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'No' $'' $'('
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'No' $'()()(()()()()()' $'))'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'No' $'()()()(' $')()()()(()()))'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'No' $')()()()(' $')()()()(()()))'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'No' $')()(' $')()('
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'No' $')()(' $')())()()()('
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'No' $')()()()(()()))' $'('
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'No' $'()(()()()(()()))()(()())' $'))'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'No' $'((' $'('
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'No' $'()(()()()(()()))()(()())' $'()(()(()()(()()))()(()())'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'No' $'())(' $'(('
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'Yes' $'()()' $'()()()()()()()'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'No' $'())))(' $'(('
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'No' $'' $'(('
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'No' $'(((' $'('
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'No' $'()(()()()()))()(()())' $'))'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'No' $'())(' $'())'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'Yes' $'()()' $'()()'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'No' $'((' $'(('
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'No' $')()(' $')()))()()()('
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'No' $'(())(' $'()'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'No' $'()()()(' $'))())'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'No' $'))())' $'(('
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'Yes' $'' $''
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'No' $'(' $'()('
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'No' $'()())((((' $')))'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'No' $'((' $')()('
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'No' $'()(()()()(()()))()(()())' $'()(()(()()(()()())(()())'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'No' $'((' $'()())('
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'No' $'(())(((' $'))'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'No' $'(((' $')'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'Yes' $'()()()()()()()' $''
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'No' $'()()((' $')()('
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'No' $'((' $')()))()()()('
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'No' $'((' $''
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'No' $'(())' $')))()))('
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'No' $'()()(())())' $'))())'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'Yes' $'()()()()()()()()()()()' $'()()()()()()()'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'No' $'())))(' $')()()()(()()))'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'Yes' $')()()()(()()))' $'(('
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'No' $'()())(())(' $'(('
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'No' $'()()()(()())' $')()()()())'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'No' $'((' $'()()()()(()()))('
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'No' $'())(' $'())('
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'No' $'((((' $'('
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'No' $'(())' $'()())()))()()(('
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'No' $'()())((((' $'))))'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'No' $'' $'()()(()()()()()'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'No' $'()()()((' $'))())'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'No' $'()())(())(' $')()()()(()()))'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'No' $')()()()(()()))' $'())))('
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'Yes' $'' $'()'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'No' $')()))()))))()()(' $')()))()()()('
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'No' $')()(' $')()()()(()()))'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'No' $'()(()()()()))()(()())' $')()()()())'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'No' $'())(' $')()'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'No' $'((' $'()()('
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'No' $')()))()))))()()(' $')()))()(()((())('
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'No' $'(())(' $'()())(())((()'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'No' $'(()(' $'()'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'No' $'(())(((' $'()()()()()()()()()()()'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'No' $'()()()()()()()' $'))))'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'No' $'()()()((' $'))('
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'No' $'' $'())'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'No' $')())()()()(' $'()'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'Yes' $'()' $'()'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'No' $'((' $'()()()()()()()()()('
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'No' $'((((' $')()))()))))()()('
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'No' $'(())(' $'()()()()()()()()())(())((()'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'No' $'((' $'()())()))()()(('
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'No' $'()())(()))(' $')()()()(()()))'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'No' $'()(((' $'()()(('
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'No' $')()(' $')()))()()(()('
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'No' $')()))()()(()((((' $'('
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'No' $'())()()()()(' $'()'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'No' $'()()()(' $')()))()()(()(((('
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'No' $'()()()))))((' $'))('
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'No' $'()(()()()()))()(()())' $'(('
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'No' $'()()((' $'()()('
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'No' $'(())' $'((('
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'No' $'(()(()()(()()())' $')))()))('
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'No' $'()(()()()(()()))()(()())' $'(((('
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'No' $'(((' $'()()('
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'No' $'()()()()(()()))(' $'(()))((('
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'No' $'())))(' $'('
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'Yes' $'(' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'No' $'(((((((' $'((((())))))))'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'No' $'()(((' $'))))'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'No' $')(()()' $'((((((())))'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'No' $'())()()(' $')))))('
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'Yes' $'(((())))' $'()'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'No' $')()()(' $'(()))'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'Yes' $')))))' $'((((('
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'No' $'((' $')))))((('
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'No' $'(()(' $'))))'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'No' $'())()()(' $')))(()()))('
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'Yes' $'(((())))' $'(((())))'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'No' $'())()()(' $')))))((('
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'No' $')()())(' $'(()))'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'No' $'(((())))' $'(()))'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'No' $'())()())))))(' $')))(()()))('
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'No' $'((((())))))))' $'))))'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'No' $'()(((' $')))))'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'No' $'((((())))))))' $'((((()))))((((()))))))))))'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'No' $'(' $')))))((('
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'No' $'((()(' $'))))'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'No' $'((((())))))))' $'((((()))))(())'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'No' $'(' $')))))'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'No' $'((((())))))))' $'((((()))))((((())))))))))))))((())'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'No' $')))(()()))(' $')))(()()))('
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'No' $'((((((())))' $'))))'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'No' $')))(' $')))(()())))('
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'Yes' $'((()((' $'))))'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'No' $'((((())))))))' $'((((()))))((((()))))))))))))))((())'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'No' $'(((())))))))((()' $'(((())))'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'Yes' $'((((((())())' $'))))'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'No' $')))))(((' $'())()()('
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'No' $'()(((' $'((((()))))(())'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'No' $'((((())))))))' $'((((()))))(()))(()())))()))))))))))((())'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'No' $'(()(' $')))(()()))('
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'No' $'(((((' $'()'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'No' $')()()(' $'('
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'No' $'()(((' $'((((())))))))))(())'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'Yes' $'((((()((((((()))))))' $'))))'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'No' $'((((()(()))))))' $')))))'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'No' $')()(((' $'((((()))))(())'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'No' $'((((((((()))))(()))(()())))()))))))))))((())()((((((()))))))' $'))))'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'No' $'(((()()))' $'(((())))'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'No' $'((((()))))(((((())))))))))))))((())' $'((((()))))((((())))))))))))))((())'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'No' $'((((()))))(((((())))))))))))))((())' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'Yes' $'()' $'(((())))'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'No' $'((((((((()))))(()))(()())))()))))))))))((())()((((((()))))))' $')))(()())))('
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'No' $')))))(((' $'))))'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'No' $'(()()()()(' $'(()))'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'No' $')))(()()))(((((()))))(((((())))))))))))))((())' $')))(()())))('
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'No' $'(()))))(' $'))))'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'No' $')((((()((((((()))))))))))' $'((((('
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'No' $'())()()(' $'())()()('
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'No' $'(' $'()((((()((()'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'No' $'((((()))))' $'((((()))))((((()))))))))))))))((())'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'No' $'(((((((' $'('
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'No' $'())()()(' $'(()('
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'No' $'()((()))(' $'((((()))))(())'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'No' $'())()())))))(' $'()()))('
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'No' $')()(' $'(()))'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'No' $'(()(' $'))))()((('
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'No' $'()((()))(())()()(' $'(()('
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'No' $'(((((((' $'(('
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'No' $'(()(' $'(('
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'No' $'()(((' $'()((('
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'No' $'((' $'()((((()((()'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'Yes' $')))))' $'((()(()()(('
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'No' $'((((((()()))((((((()((((((()))))))(())))' $'((((((()()))(((())))'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'No' $'())()()))))' $'()()))('
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'No' $'()((()))(' $'((((((('
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'No' $')))(((())))()))(' $')))(()()))('
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'No' $'(((((((' $'((((()))))(())'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'No' $')()(' $'()'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'No' $')(()()' $')))))((('
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'No' $'(()(' $')))))'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'No' $'((()((()))()()()()(' $'(()))'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'No' $')))))' $')))))'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'No' $')()(((' $')))(()()))('
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'No' $'(()((' $')))(()()))('
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'No' $'((((((())))' $')))))'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'No' $'())()()))))' $'((((())))))))'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'No' $'())()()))(()()))()(' $')))))((('
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'No' $'))))' $'((((()))))((((()))))))))))))))((())'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'No' $')))))' $'()((()))('
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'No' $'(()((' $')()())('
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'No' $'(()(' $'(()))'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'No' $')(()()' $')(()()'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'No' $')))))((' $')))))((('
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'No' $')()())(' $'()((()))(())()()('
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'No' $')))(()())))(' $'))))'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'No' $'((((()))))((((())))))))))))))((())' $'(()))'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'No' $')))))' $'))))'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'No' $')))))((' $'(()))))('
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'No' $'((((())))))))' $''
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'No' $'())()())))()())())' $'((((())))))))'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'No' $'))))' $'((((()))))(())'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'No' $'(((((' $'((((()))))(())'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'No' $'((()((()))()()()()(' $'()((((()((()'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'No' $')()(' $'(())))'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'No' $'((()((' $')))(()()))('
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'No' $'()(((' $'()((((((())))))))))(())('
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'No' $'()((()))(' $'(((((((()))))(((((())))))))))))))((())(((('
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'No' $'()(()))()' $'))))'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'No' $')))))' $'((((()((((((()))))))'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'Yes' $'((((()))))(())' $'((((()))))(())'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'No' $'()))))()(((' $'()((('
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'No' $'()(((' $')()((('
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'No' $'())(()()(' $'(()('
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'No' $')))))' $'))(()))))))'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'No' $'((((()))))' $'(()))'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'No' $')()(' $'((()('
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'No' $'()((()))(' $'((((()()))(((((('
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'No' $'()()))(' $'()'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'No' $'(()(' $'((('
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'No' $')))))((' $'()()))('
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'No' $'()))(((())))()))((()(()()((' $'((()(()()(('
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'No' $'(()(((((()((((((()))))))' $'(()('
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'No' $'))(()))))))' $'))(()))))))'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'No' $'()))()())))))(' $'())()())))))('
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'No' $'()((((' $'()((((((())))))))))(())('
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'No' $'((((((' $'()'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'No' $'()))()())))))(' $'()((('
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'No' $')))))' $'()((('
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'No' $'((((()))))))))))(())' $'())()())))))('
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'No' $'())()()))))' $'))))'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'No' $')))(' $'(()(('
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'No' $'(((((((())))' $')))))'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'No' $'((((()((((((()))))))' $'))())))))()((()'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'No' $'(((((' $')()'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'No' $')))))(((' $'())()()))(()()))()('
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'No' $'())()()))))' $'((((()))))((((()))))))))))))))((())'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'No' $'()(((' $'(())))'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'No' $')()(' $'((())('
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'No' $'()))))()(((' $')))(()()))('
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'No' $'())()())))(((()())))' $'))))'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'No' $')))))((' $'))))))((('
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'No' $'()(((' $')((((()))'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'No' $')()()(' $')))(()()))('
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'No' $'))))' $'())()())))))('
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'No' $'))))' $'())()()))))'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'No' $'((((((()()))((((((()((((((()))))))(())))' $'((((((()())(((((((()))))(((())))'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'No' $'((((((((()))))(()))(()())))()))))))))))((())()((((((()))))))' $'((((((((()))))(()))(()())))()))))))))))((())()((((((()))))))'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'No' $')()()(' $')()()('
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'No' $')))(()())))(' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'No' $'((()((' $')))))((('
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'No' $'))))' $')))))'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'No' $'((((()((((((()))))))' $')))))'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'No' $'())()()))))' $'((((()))))((((()))))))))))))))((()())()()))(()()))()('
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'No' $'((((((())())' $')))))('
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'No' $'()))))()(((' $'))()((((()((())))'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'No' $'(((((((' $'((((((('
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'No' $'()()))(' $'()()))('
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'No' $'())()()(' $'((((()))))((((()))))))))))))))((())'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'No' $'(((((((' $'((((()))))(()))))((())'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'No' $'()(((' $'((()('
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'No' $'((((()))))(((((())))))))))))))((())' $'((()((()))()()()()('
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'No' $')()()' $'((((((())))'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'No' $'()(((' $')((((()'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'No' $'()((()))(' $'((((()())()(((((('
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'No' $'((((())))))))' $'((((()))))(()))(()())))())))))))()(()))())))((())'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'No' $'()))))()(((' $')))(((())))()))('
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'No' $'()))()())))))(' $'(()((((((())))))))))(())()((('
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'No' $'((((()))))(())' $'(()((()))))(())'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'No' $')))(((((()))))())(' $')))(()()))('
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'No' $'((((((()()))((((((()((((((()))))))(())))' $'((((((()())(((((((())))((((()))))))))))(())((())))'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'No' $'()))()())))))(' $'()))(((((()))))())(((('
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'No' $'())()()))(()()))()(' $'((((((()())(((((((()))))(((())))'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'No' $'(((((()))))((((()))))))))))))))((())' $'(((((()))))((((()))))))))))))))((())'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'No' $'()(()))()' $'(()))))'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'No' $'()((()))(' $'(((((((((((((())))'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'No' $'()(((())))))))' $'((((())))))))'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'No' $')))))(((' $')))))((('
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'No' $'()))()())))))(' $'()))()())))))('
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'No' $'((()(()(((()()((' $'((()(()()(('
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'No' $'((((()))))(()))(()())))())))))))()(()))())))((())()))()())))))(' $'()((('
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'No' $'()((()))(' $'((((())))'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'No' $')()(((' $'((((((((((()))))(((((())))))))))))))((())(((((()))))(())'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'No' $'()(((((()))))((((())))))))))))))((())((' $')()((('
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'No' $')((((()' $')((((()'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'No' $')()(' $'()((((()))))((((()))))))))))'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'No' $'((((((' $'((((('
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'No' $'))))' $'(()('
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'No' $'())()()(' $'((((()((((((()))))))'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'No' $'((((((((()))))(()))(()())))()))))))))))((())()((((((()))))))' $')))(()())))(((((((('
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'No' $')))(()())))(' $')))((()((()))()()()()()'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'No' $'))(()))))((((()))))(()))(()())))())))))))()(()))())))((())()))()())))))())' $'))(()))))))'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'No' $')))(()()))))((((((((' $')))(()()))('
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'No' $'((((((((()))))(()))(()())))()))))))))))((())()((((((()))))))' $'((((((((()))))(())(((()))))))'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'No' $'((()(' $'(()))'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'No' $'())()())())))(' $')))(()()))('
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'No' $'()))(((())))()))((()(()()((' $')))))'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'No' $'((((((((()))))(()))(()())))()))))))))))((())()((((((()))))))' $')))(()())))((((((((('
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'No' $'((' $'((('
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'No' $'(()))))(' $'))(((((((())))'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'No' $'(()(((((()(((((((()))))))' $'(()('
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'No' $')))(()()))((((())((())' $')))(()())))('
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'No' $'))()(' $'(()))'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'No' $')))))' $'(()('
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'No' $')()())()())))(((()())))(((' $'((((()))))(())'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'No' $'((((()()))((((((' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'No' $'((((())))))))' $'((((())))))))'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'No' $'()(((' $'((((())))))))))((()(((((()((((((()))))))())'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'No' $'((((((())))' $')))(()())))('
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'No' $'()()))' $'()()))('
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'No' $'((((((())))' $'))'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'No' $'((((((()())(((((((())))((((()))))))))))(())((())))' $'((((()))))((((()))))))))))))))((())'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'No' $'())()()(' $'((((()(((((((()))))))'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'Yes' $'))))' $'((()(('
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'No' $')))())))))()((()((((()' $')((((()'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'No' $'((((()()))((((((' $'((((()))))((((())))))))))))))((())'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'No' $'(()((((((())))))))))(())()(((' $'())()()('
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'No' $'(())))' $'(())))'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'No' $')()()(' $')))))'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'No' $'())))()())))))(' $'()))()())))))('
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'No' $'((((((((()))()))))))' $')))(()())))(((((((('
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'No' $'()))()(' $')))))((('
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'No' $')()((((' $'((((()))))(())'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'No' $'()((())))))))((' $'(((((((()))))((((((())))))))))))))((())(((('
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'No' $'())()()))))' $'))()((((()((())))'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'No' $'()))()(' $')((((()'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'No' $'()(((((())))' $'((((()(((((((()))))))((((((())))'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'No' $')()()(' $')()((('
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'No' $'())()())))(((()())))' $'())()())))(((()())))'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'No' $'())()()))))' $')((((()))))(((((()())))))('
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'No' $'((((((((()))))(()))(()())))()))))))))))((())()((((((((()()))(((())))((((()))))))' $'(()((((((())))))))))(())()((('
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'No' $'))(()))))((((()))))(()))(()())))())))))))()(()))())))((()))()))()())))))())' $'))(())))))()'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'No' $')))(()()))))(((((((()(()()' $'((((((())))'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'No' $'()((((((())))))))))(())(' $'((((()()))(((((('
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'No' $'(()))))(' $'))(()))))((((()))))(()))(()())))())))))))()(()))())))((()))()))()())))))())'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'No' $')(()()' $'((((())))))))'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'No' $'((()(((()))()()()()(' $'(()))'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'No' $'())()()))))' $')((((()))))(((((()())))('
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'No' $'((()((' $''
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'No' $')))))))))))(((()(())' $'())()())))))('
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'No' $'()(((()))(' $'((((()())()(((((('
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'No' $'))()(((' $'))()((('
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'No' $'((()(((()))()()()()())()()(' $'(()))'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'No' $'()(((()))(' $'(((((()())(()(((((('
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'No' $'(()(' $'((((()))))(()))(()())))())))))))()(()))())))((())'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'No' $'())()()))))' $'((((()))))(((((()()()()(()))))))))))))))((())'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'No' $'))(()))))))' $'((((()(((((((()))))))((((((())))'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'No' $'()(((((()))))((((())))))))))))))((())((' $')()(('
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'No' $'))))))(((' $'))))))((('
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'No' $'())()()))))' $')))(()())))('
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'No' $'()()))' $'(((((()))))(()))))((()))()))('
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'No' $'((((()))))(()))(()())))())))))))))(()))))))()(()))())))((())()))()())))))(' $'()((('
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'No' $')()(' $'(((((()))))))))))(())())))'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'No' $'((((()((((((())))))))' $'))))'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'No' $'((((((((()))))(()))((()())))()))))))))))((())()((((((()))))))' $'((((((((()))))(()))(()())))()))))))))))((())()((((((())(())))))))'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'No' $'())())()))))' $'())()()))))'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'No' $'((((((()()))(((())))' $'((((((()))()'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'No' $'()(((' $')(()((()'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'Yes' $'((((()))))(())' $'(()((())()))(())'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'No' $'((' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'No' $'()' $'(((()))))(()()))())'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'No' $'((()(' $')))))'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'No' $'((((((((()))))(()))(()())))()))))))))))((())()((((((((()()))(((())))((((()))))))' $'(((((()))))))))))(())())))'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'No' $'())()()))))' $')))))'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'No' $'())()())))))(()(((' $'()((('
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'Yes' $'(((())))' $'(()((())()))(())'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'No' $'((()(((()))()()()()(' $'(()(((((()())(()(((((())'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'No' $')()(' $'((((()))))(()))'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'No' $'((((((' $'()))(()()))))(((((((()(()())'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'No' $'()))()()(' $')))(()()))('
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'No' $'(()((' $'(()(((((()((((((()))))))'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'No' $')()' $')))))((('
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'No' $'((((()))))(((((())))))))))))))((())' $'((()((()))()))(((((()))))())((((()()('
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'No' $'((((((((()))))(()))(()())))()))))))))))((())()((((((()))))))' $'(((()()))'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'No' $'((()()()()(' $'(()))'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'No' $')))(()()))))))((()((()))()()()()()(' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'No' $'()(((' $'(()('
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'No' $')))))' $'()((()))(()))(((())))()))((()(()()(('
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'No' $'))((((((((()))))(()))((()())))()))))))))))((())()((((((())))))))))' $'))((((((((()))))(()))((()())))()))))))))))((())()((((((())))))))))'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'No' $'((((()))))))))((()((()))()()()()()))' $'((((()))))(()))(()())))())))))))()(()))())))((())'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'No' $'((' $'(()('
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'No' $'())()))()())))))()()())))))(' $'))))'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'No' $'((((((((((()))))(((((())))))))))))))((())(((((()))))(())' $'((()(('
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'No' $'((((()()))((((((' $'((((((((()))))(()))(()())))()))))))))))((())()((((((())(())))))))'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'No' $'()(((' $')(()(((()'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'No' $'((((((())))' $'))))))(())(()())))('
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'No' $'(()))))(' $')))((((())))))))))(()))'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'No' $'))(()))))))' $'((((()(((((((())))()))((((((())))(((()))))(()()))())'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'No' $')(((((' $')()(((('
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'No' $')()()))())))))()((()((((())(' $')()((('
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'No' $')((((()))))(((((()())))))(' $')(((()()'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'No' $'()((((((((()))())))))))))))' $'())()()))))'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'No' $'((()(' $'(()()()()('
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'No' $')(()()' $'((('
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'No' $')))))((((' $')))))(((('
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'No' $'()((())))(' $'()((()))('
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'Yes' $'()' $''
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'No' $'(' $'))'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'No' $'))' $')'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'No' $'()(' $')('
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'No' $'()' $'((((((())))'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'No' $')()()(' $'((()))'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'No' $'()(()))()' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'No' $')(())()()(()()' $')(()()'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'No' $')))))(((' $'(()('
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'No' $'(((())))' $'())'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'No' $'()((())))' $'()))'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'No' $'()(()))()' $')))))((('
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'No' $'(()(' $'(()('
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'No' $'()((())))' $'(()))'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'No' $'((' $'(()))'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'No' $'((((((((' $'((((())))))))'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'No' $'(()(' $'))))))((()))'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'No' $'(())())()()(()(()((()))))(' $'(())())()()(()()('
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'No' $'))()))(((' $'(()('
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'No' $'(()))' $'(('
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'No' $')()()(' $'(()('
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'No' $'((((((((' $'(((())))'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'No' $'((()))' $'(()))'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'No' $'(((' $'(()))'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'No' $'()(()))()(((((' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'No' $'(())())()()(()()(' $'()((())))'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'No' $'(((()(((((((' $'((((())))))))'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'No' $'()))' $'(((())))'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'No' $'(()))' $'(()('
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'No' $'(())())()()()(()))()(()()(' $'()((())))'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'No' $'))()))(((' $'(('
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'No' $')()()(' $'(((())))'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'No' $'((()(' $'))()))()()())'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'No' $'(()(' $'))))))(()))(()))'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'No' $'(' $')(()()('
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'No' $'()))(((' $'(((())))'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'No' $'((())))))(' $'))()))()()())'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'No' $'(' $'()(()))('
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'No' $'((())))))(' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'No' $'()(()))(' $'(()('
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'No' $')(()()' $'(()()()((((((('
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'No' $'(((())))' $'()())(()()((()))('
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'No' $'(((())))' $'(()('
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'No' $')(()()(' $'(()))'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'No' $'(((()))' $'()(())('
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'No' $'()))))(((' $'(()('
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'No' $'()(()))(()' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'No' $')))))(((' $'(()))'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'No' $')()()(' $'(((()()))'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'No' $')()()((' $'(()('
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'No' $'((())))))(' $'(((())))'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'No' $'(()))' $')(()()('
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'No' $'((((((((' $'))))'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'No' $'(((()((((((()(()))()' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'No' $'()(()))()(((((' $'()(())))))))()'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'No' $'((((((((' $'((()))'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'No' $'(((()()()((((((((((((' $'((((())))))))'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'No' $'((((((((' $'((((()))'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'No' $'()(()))(' $'((()('
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'Yes' $'(' $'(()))'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'No' $'((())))))(' $'()(())'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'No' $'(()()()(((((((' $'((((())))))))'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'No' $'((())))))(' $'()(()))()((((('
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'No' $'(((((((' $'((((())))))())'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'No' $'(()))' $'(()))'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'No' $'(()))' $'((((((())))'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'No' $'((()(' $'))()))()()()))()))((()'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'No' $'))()))(((' $'((('
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'No' $')(()()' $'((()()()((((((('
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'No' $'()))(((' $'((((())))))))'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'No' $'(()()()(((((((' $'))()))()()()))()))(((((()()))()'
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'No' $')(()()' $'))()))()()()()(()())'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'No' $'(((()()()((((((((((((' $'((()('
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'Yes' $'(((()()))' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'No' $'(((' $'(((((())))))())'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'No' $'((' $'(()'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'No' $'((()())))' $'()())(()()((()))('
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'No' $'((()(((' $'(()((('
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'No' $'(()((()()()((((((())' $'(()))'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'No' $'((()' $'()(())('
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'No' $'((())())))' $'(()))'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'No' $'((()))' $')(()()('
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'No' $')(()()' $'))))'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'No' $'())((((())))()(' $')))))('
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'No' $'(((())))(()))()(((((' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'No' $'((((((())))' $'(()('
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'No' $'(((()))' $'()())(()()((()))('
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'No' $'((((((())))' $'()'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'No' $'(((()()(())()))' $'(((()()))'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'No' $'((()(' $'))()))()()()))())))((()'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'No' $'(' $'()(()()'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'No' $')(()(()))(()()' $')(()()'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'No' $')()()' $')(()()'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'No' $'((()' $'((((()())))(())('
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'No' $'(((((((())))' $'(()('
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'Yes' $'(((()()(())()))' $'(()))'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'No' $'()((())))' $'((((())))))))'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'No' $'((()((' $'))()))()()()))())))((()'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'No' $'()(())))))))(()' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'No' $'((((((((' $'((((((('
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'Yes' $'()(((' $'((((())))))))'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'No' $')(()()()))(((' $'(()()()((((((('
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'No' $'()(())(()' $'()(())))))))(()'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'No' $')()()(' $'((((((((('
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'No' $'(((()' $'((((()())))(())('
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'No' $'()(()())))' $'()())(()()((()))('
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'Yes' $'(()' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'No' $')()()' $')((())())()()(()()(()()'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'No' $'((()((' $'(()()()((((())))))(()))(()))'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'No' $'' $'()(()))('
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'No' $'(((((((' $')(()()'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'No' $'(()))' $'(((((((())))'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'No' $'(()(' $')(()()()((((((('
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'No' $'(())())()()()(()))()(()()(' $'((()(()))())'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'No' $'((()(' $'))()))()())())'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'No' $'(((())))(()))()(((((' $'()(())))()'
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'Yes' $'((()(()))())' $'((()(()))())'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'No' $'(()()))))(((' $'(()('
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'No' $')(()())(' $')(()()('
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'No' $'(((()()(())()))' $'(((()()(())()))'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'No' $'(())())()()(()(()((()))))(' $'(())((()((()()()((((((())))()()(()()('
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'No' $'))))))(()))(()))' $'))))))(()))(()))'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'No' $')(()())(' $')('
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'No' $'(((())))(()))()(((((' $'(((())))(()))()((((('
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'No' $'(((()()(())()))' $'))))'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'No' $'))()))(((' $')))))('
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'No' $'(((()()(())()))' $'))'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'No' $')()(()' $')()()'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'No' $'((()()()(((((((' $'(()))'
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'No' $'(((()(())))))))(()()((' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'No' $'()(()()(()' $'()(())))))))(()'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'No' $'(((()()(())()))' $'((((((((())))()))'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'No' $'))()))()()()))()))))((()' $'))()))()()()))())))((()'
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'No' $'()(()))()(((((' $'()(()))()((((('
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'No' $')(()()((()()()((((((((' $')(()()('
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'No' $'((()())))' $'()())(()()(()()))('
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'No' $'()((())))' $'()(()())))'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'No' $'((((((((())))))())((((' $'((((()))'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'No' $')(()(()))(()()' $'((((())))))))'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'No' $'(((()))' $'(((())))'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'No' $')))))(((' $'(())'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'No' $'(())())()()(()()(' $'()))))((('
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'No' $'())((((())))()(' $')(()((()()()((((((())())))((())'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'No' $'((((((())))' $'(()'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'No' $'(()()()((((())))))(()))(()))' $')()()('
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'No' $'(((((((' $'(((()((((((('
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'No' $'()(())(()' $'()(())(()'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'No' $')(()()((()()()((((((((' $'((()((('
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'No' $')())()' $')((())())()()(()()(()()'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'No' $'((((((())))' $'((()((((()('
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'No' $'((((((())))' $'))()))()()()))()))(((((()()))()'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'No' $'()(())))()' $'(()))'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'No' $'()())(()()((()))(' $'()())(()()((()))('
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'No' $'(())()' $'(()))'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'No' $')(()()' $'()(())())()'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'No' $'()(())))()' $'(((()()(())()))'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'Yes' $'((' $'(())))'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'No' $')((())())()()(()(()((()))))(()())(' $')('
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'No' $'((()((' $'((()(('
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'No' $')(())()' $'()(())())()'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'No' $'(((()(())))))))(()()((' $'((((())))))())'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'No' $'(()()))))(((' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'No' $')((())())()()(()()(()()' $'((((())))))))'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'No' $'((((((((' $'(((('
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'No' $')()((' $'(()('
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'No' $'(())())()()()(()))()(()()(' $'('
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'No' $'())((((())))()(' $'())((((())))()('
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'No' $'(()()))))(((' $'(()()))))((('
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'No' $'()(' $'((()'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'No' $'(((())))' $'(())('
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'No' $'()))(((' $'()(())('
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'No' $'(())())()()(()(()((()))))(' $'(())()(()((()()()((((((())))()()(()()('
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'No' $')((())())()()(()()(()()' $'()(())('
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'No' $'))()))()()()))())))((()' $'))()))()()()))())))((()'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'No' $'(()(' $'()(('
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'No' $'(()()))))(((' $'()(()))('
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'No' $'(((()()))' $'(())))'
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'No' $'((((((((' $'('
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'No' $'()))(((' $'()))((('
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'No' $')))))(' $'((((())))))))'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'No' $'((()())))' $'((()())))'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'No' $'()(())(' $'())((((())))()('
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'No' $')(()())(' $'((((())))))))'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'No' $')()()' $')(()(())))))))()()'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'No' $'((())())))' $'()(()())))'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'No' $'(((())))(()))()(((((' $'))()))()()()))())))((()'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'No' $'(((((' $'))))'
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'No' $'(())())()()(()(()((()))))(' $'))'
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'No' $')(()()(' $')(()()('
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'No' $'()()(())))' $'()((())))'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'No' $'(())())(((((((((' $'()((())))'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'No' $'(()())))))(((' $'()(()))('
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'No' $'(())())()()()(()))()(()()(' $'(()))())'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'No' $'(()(' $')))((()))'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'No' $')(()(()))(()()' $'((((((((())))))())(((('
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'No' $')()()' $')(()(())))))))()())'
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'No' $'(((()(' $'))()))()()()))()))((()'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'No' $'(())))' $'((((())))))())'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'No' $'()(())(()' $'()(()))('
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'No' $'(())(())())()()(()()(' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'No' $'(((((' $'))()))()()()))()))((()'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'No' $'(()()()((((())))))(()))(()))' $'(((((((())))'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'No' $')(' $'(()('
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'No' $')))()))()()()))()))))((()' $'))()))()()()))())))((()'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'No' $'()))))(((' $'(())))'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'No' $'))()))()()()))()))((()' $'()((())))'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'No' $'((())))))(' $'(()()()((((())))))(()))(()))'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'No' $')(())()()(()()' $'((()('
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'No' $'()()())))))))(()' $'()(())))))))(()'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'No' $'(((((' $'(((('
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'No' $'(()(' $'))()))()()()()(()())'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'No' $'))()))(((' $')))))((('
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'No' $'((((' $'))()))()())())'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'No' $'(()((()()()((((((())' $'(())))'
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'No' $')(()(())((((())))()()(' $'(()))'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'No' $'(((()()(())()))' $'(()))()))()()()))()))))((()(()()(())()))'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'No' $'()())(()()((()))(' $'(((())))'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'No' $'(((()()))' $'((((())))))))'
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'No' $')(()()(' $')(()()(())()('
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'No' $'))())()(())(((' $')))))('
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'No' $'(((((' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'No' $')(()(()))(()()' $'()))((('
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'No' $'((((((((' $'()((())))'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'No' $'(((())))' $'()))((('
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'No' $'(()(' $')))((()))((())))))('
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'No' $')()()(' $'(())(())()('
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'No' $'(())())()()()(()))()(())()(' $'('
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'No' $'((' $'((((((((('
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'No' $'(()(((' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'No' $')(())()' $')))))((('
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'No' $'()()(' $'())((((())))()('
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'No' $'(((()())' $'())((((())))()('
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'No' $'()())(()(()((()))(' $'()(()())))'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'Yes' $'(()()()(((((((' $'))))))(()))(()))'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'No' $'((((((())))' $'()()(())))((()((((()('
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'No' $')()()(' $'(()))()('
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'No' $'))()))()()()))())))((()' $'())()))()()()))())))((()'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'No' $'(((()))' $'()()(()()()(((((((())('
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'No' $')(()(()))(()()' $'()))((((())()'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'No' $'(()(())(()(((((())))' $'(()('
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'No' $'((((()())))(())(' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'No' $'((()(((' $'((((()())))(())('
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'No' $'()((())))' $'))))))(()))(()))'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'No' $'(()()()((((())))))(()))(()))' $'((((((())))'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'No' $'((())))))' $'()(()))()((((('
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'No' $'((()())))' $'))()))()()()))())))((()'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'No' $')()()' $')((())())()()(()()(()(()'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'No' $'(((()(((((((' $'(((()((((((('
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'No' $'))(()()((()()()((((((((' $'()(()))()'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'No' $'(()))' $'()(()()('
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'No' $'(()))' $')()(()(())))))))()())()()('
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'No' $'))()))()()())' $'))()))()()())'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'No' $')(()())(' $')(()()(((()((((((('
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'No' $'(()()()((((())))))(()))(()))' $'(()()()((((())))))(()))(()))'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'No' $'((' $'(((('
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'No' $'((((' $'(((()()))'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'No' $')(()(())))))))()()' $'()))((('
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'Yes' $'(()))' $'(())('
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'No' $'()(()))()(((((' $'(())))'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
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
echo OK
