source ./solution.sh

# check CASE COUNT EXPECTED... ARG...
# COUNT is the number of expected lines; the words after them are the arguments.
check() {
  local c=$1; shift
  local count=$1; shift
  local -a want=("${@:1:count}") got=()
  shift "$count"
  mapfile -t got < <(by_length "$@")
  if [[ ${#got[@]} -ne ${#want[@]} || "${got[*]@Q}" != "${want[*]@Q}" ]]; then
    printf 'case %s: got (%s), expected (%s)\n' "$c" "${got[*]@Q}" "${want[*]@Q}"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 8 $'Eight' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' $'One' 2 1 1 4 5 8 2 3
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 0
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 1 $'One' 1 -1 55
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 3 $'Three' $'Two' $'One' 1 -1 3 2
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 3 $'Nine' $'Eight' $'Four' 9 4 8
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 9 8 7 6 5 4 3 2 1
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 2 $'Six' $'Five' -1 0 5 6 10
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 8 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Two' $'One' $'One' 9 5 2 1 1 5 6 8
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 8 $'Nine' $'Eight' $'Seven' $'Five' $'Four' $'Three' $'Two' $'One' 8 9 7 5 4 3 2 1 0
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 6 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 12 $'Nine' $'Nine' $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'One' $'One' $'One' 9 9 9 8 8 8 7 7 7 1 1 1
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Three' $'Two' $'One' 5 3 2 1 9 8 7 6
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 5 $'Nine' $'Eight' $'Seven' $'Six' $'Four' 4 8 15 6 7 21 9
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 5 $'Six' $'Three' $'Three' $'Three' $'Three' 6 3 3 3 3
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 8 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Two' $'One' 4 3 2 1 9 8 7 6
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Three' $'Two' $'One' 1 2 3 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 9 $'Nine' $'Eight' $'Seven' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 8 9 7 5 4 3 2 1 5
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 8 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Two' $'One' $'One' 9 5 2 1 1 5 6 0 8
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 9 $'Nine' $'Eight' $'Eight' $'Six' $'Five' $'Five' $'Two' $'One' $'One' 9 5 2 1 1 8 5 6 0 8
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 9 8 7 6 5 5 4 3 2 1
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 8 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Two' $'One' $'One' 9 5 2 1 1 5 21 6 8
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 9 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Two' $'Two' $'One' 4 3 2 1 9 8 7 6 2
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 8 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Two' $'One' $'One' 9 5 2 0 1 1 5 6 0 8
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 9 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Five' $'Two' $'One' $'One' 9 5 2 1 1 5 6 0 8 5
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 9 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Six' $'Five' $'Four' $'One' 1 6 4 5 10 6 7 7 8 9
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 8 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Two' $'One' 1 2 3 4 6 21 7 8 9 10
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 9 $'Nine' $'Eight' $'Five' $'Four' $'Four' $'Three' $'Two' $'Two' $'One' 9 8 5 4 4 3 2 1 2
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 8 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'One' 4 8 7 6 5 4 3 1
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 8 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Two' $'One' 1 22 2 3 4 6 21 7 8 9 10
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 9 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Two' $'Two' $'Two' $'One' 4 2 2 1 9 8 7 6 2
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 7 8 9 4
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 8 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Two' $'Two' $'One' 4 2 1 9 8 7 6 2
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 9 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Two' $'Two' $'One' 1 2 3 4 6 21 7 8 9 10 2
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Three' $'Two' $'Two' $'Two' 2 2 3 5 6 2 7 8 9
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 10 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Four' $'Three' $'Three' $'One' 4 8 3 4 7 6 5 4 3 1
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 8 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Two' $'One' 4 3 1 9 8 7 6 2
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 7 $'Nine' $'Eight' $'Eight' $'Five' $'Five' $'Two' $'One' 9 5 2 1 5 8 8
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 8 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Three' $'Two' $'One' 1 2 3 6 21 7 8 9 10 10 8
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 9 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Three' $'Two' $'Two' $'One' 1 2 3 6 21 7 8 9 10 10 8 2
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 11 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 7 8 9 4 4
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 9 $'Nine' $'Seven' $'Seven' $'Six' $'Four' $'Two' $'Two' $'Two' $'One' 4 2 2 1 9 7 7 6 2
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 13 $'Nine' $'Nine' $'Nine' $'Nine' $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Seven' $'One' $'One' $'One' 9 9 9 8 8 8 9 7 9 7 1 1 1
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 10 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' 4 3 3 2 1 9 8 7 6 2
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 8 $'Eight' $'Seven' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 8 7 5 4 3 2 1 5
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 12 $'Nine' $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'One' $'One' $'One' 9 9 6 8 8 8 7 7 7 1 1 1
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 9 $'Eight' $'Seven' $'Five' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 8 7 5 4 3 2 1 5 4
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 9 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Two' $'Two' $'Two' 4 2 2 22 9 8 7 6 2 9
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 8 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Two' $'One' 4 2 1 9 8 7 6 3
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 7 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'One' 4 3 1 9 8 7 6
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 9 $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Two' $'One' $'One' 8 5 7 2 1 7 1 6 8
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 7 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Two' $'One' 9 5 2 1 5 6 8
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 12 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Three' $'Three' $'Two' $'One' 9 8 7 3 6 5 5 4 3 2 1 3
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 10 $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Four' $'Four' $'Three' $'One' 4 8 4 7 6 5 4 3 1 6
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 12 $'Nine' $'Nine' $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'Three' $'One' $'One' $'One' 9 9 9 3 8 8 7 7 7 1 1 1
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 10 $'Eight' $'Seven' $'Six' $'Six' $'Four' $'Four' $'Four' $'Four' $'Three' $'One' 4 8 4 4 7 6 -1 4 3 1 6
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 6 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Four' 4 8 15 6 7 21 9 4
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 9 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'One' 8 3 4 7 6 5 4 3 1
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 8 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Two' $'One' 1 0 22 2 3 4 6 21 7 8 9 10
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 13 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Three' $'Three' $'Three' $'Two' $'One' 9 8 7 3 6 3 5 5 4 3 2 1 3
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 6 $'Nine' $'Eight' $'Five' $'Five' $'Two' $'One' 9 5 2 1 5 21 8
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 9 $'Nine' $'Eight' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' $'One' 1 2 3 4 5 6 1 8 9 10
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 9 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Two' $'Two' $'One' 1 22 2 3 4 6 21 7 8 2 9 10 21
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 8 $'Nine' $'Eight' $'Four' $'Four' $'Four' $'Three' $'Two' $'One' 9 8 4 4 4 3 1 2
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 7 $'Nine' $'Seven' $'Six' $'Four' $'Three' $'Two' $'One' 1 22 2 3 4 6 21 7 9 10
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 9 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Four' $'Two' $'Two' $'One' 4 2 1 9 8 7 6 2 4
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 10 $'Eight' $'Seven' $'Six' $'Six' $'Four' $'Four' $'Four' $'Four' $'Three' $'One' 4 8 4 4 7 6 -1 4 10 3 1 6
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 8 $'Nine' $'Nine' $'Seven' $'Six' $'Three' $'Two' $'Two' $'One' -1 3 2 2 1 9 9 7 6
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 9 $'Eight' $'Seven' $'Five' $'Four' $'Four' $'Four' $'Three' $'Three' $'One' 4 8 3 4 7 5 4 3 1
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 7 $'Nine' $'Eight' $'Seven' $'Six' $'Three' $'Three' $'One' 3 3 1 9 8 7 6
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 9 $'Eight' $'Seven' $'Five' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 8 7 5 5 4 3 2 1 5
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 2 $'Six' $'Five' -1 5 6 10
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 9 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Six' $'Five' $'Four' $'One' 1 6 4 5 10 6 7 15 7 8 9
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 14 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Three' $'Three' $'Three' $'Three' $'Two' $'One' 3 9 8 7 3 6 3 5 5 4 3 2 1 3
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 9 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Six' $'Four' $'Two' $'One' 1 6 4 10 6 7 15 2 7 8 9
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 5 $'Nine' $'Eight' $'Seven' $'Six' $'Four' 4 8 10 15 6 7 21 9
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 13 $'Nine' $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'Seven' $'Six' $'One' $'One' $'One' 9 9 6 8 8 8 7 7 7 10 1 1 1 7
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 10 $'Eight' $'Seven' $'Seven' $'Five' $'Four' $'Four' $'Four' $'Three' $'Three' $'One' 4 8 3 4 7 5 4 3 1 7
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 11 $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Four' $'Three' $'One' 4 8 5 4 7 6 5 4 3 1 6
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 7 $'Nine' $'Seven' $'Six' $'Four' $'Three' $'Two' $'One' 1 22 2 -1 3 4 6 21 7 9 10
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 8 $'Nine' $'Eight' $'Four' $'Four' $'Four' $'Three' $'Three' $'One' 9 8 4 3 4 3 1 4
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 10 $'Nine' $'Eight' $'Five' $'Four' $'Four' $'Four' $'Four' $'Three' $'Three' $'One' 9 8 4 3 4 4 3 1 5 4
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 7 $'Nine' $'Eight' $'Seven' $'Six' $'Three' $'Two' $'One' 1 2 3 6 21 7 8 9 10 10 0
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 8 $'Nine' $'Nine' $'Eight' $'Seven' $'Five' $'Four' $'Three' $'One' 4 3 1 9 9 8 7 5
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 9 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Three' $'Three' $'Two' 4 3 3 2 9 8 7 6 3
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 15 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Three' $'Three' $'Three' $'Three' $'Two' $'One' 3 9 8 7 3 6 3 5 5 4 3 2 1 3 7
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 10 $'Nine' $'Eight' $'Eight' $'Six' $'Five' $'Five' $'Five' $'Two' $'One' $'One' 9 5 2 1 1 5 6 0 8 5 8
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 10 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Three' $'Two' $'Two' $'Two' 2 2 3 5 6 2 7 10 8 6 9
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 11 $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Four' $'Four' $'Four' $'Three' $'Two' 10 5 4 8 4 4 7 6 -1 4 3 2 6
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 8 $'Nine' $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Two' $'One' 9 5 2 1 9 5 6 0 8
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 7 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Two' $'One' 1 2 4 6 21 7 8 9 10
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 10 $'Eight' $'Seven' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 8 4 7 5 5 4 3 2 1 5
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 11 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 9 8 7 6 5 5 4 3 2 1 8
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 9 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Five' $'Two' $'One' $'One' 9 5 2 1 1 5 -1 6 0 8 5
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 9 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Two' $'Two' $'One' $'One' 4 2 1 1 9 8 7 6 2
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 6 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Four' 4 8 10 15 6 7 21 9 6
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 15 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Three' $'Three' $'Three' $'Three' $'Two' $'One' $'One' 9 8 7 3 6 3 5 5 4 1 3 2 1 3 3
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 8 $'Nine' $'Eight' $'Seven' $'Six' $'Three' $'Two' $'Two' $'One' 1 2 3 6 21 7 8 9 10 10 10 2
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 12 $'Nine' $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'Seven' $'One' $'One' $'One' 22 9 9 8 8 8 7 7 7 1 1 1 7
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 5 $'Eight' $'Six' $'Four' $'Four' $'Four' 4 8 15 6 4 10 4
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 10 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Four' $'Two' $'One' 9 8 7 6 5 4 2 1 4 6
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 9 $'Nine' $'Nine' $'Eight' $'Six' $'Six' $'Five' $'Five' $'Two' $'One' 9 6 5 2 1 9 5 6 0 8
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 13 $'Nine' $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'One' $'One' $'One' $'One' 9 9 6 1 8 8 8 7 7 7 1 1 1
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 0 0 10 11 12 13 14 15 16 -1 -5 20 25 30 100 200 300
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 15 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -10 -20 -30 7 8 9 1
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 20
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 9 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 3 3 3 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 0 -1 -2 -3 -4 -5 -6 -7 -8 -9
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 0 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 20 11
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 0 0 10 11 12 13 14 15 16 0 -1 -5 20 25 30 100 200 300 -5
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'One' 1 3 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' 9 8 7 2 6 5 4 3 2 1
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 16 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -10 -20 -30 7 8 9 1 3
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 0 0 10 11 12 13 14 11 15 16 0 -1 -5 20 25 30 100 200 300 -5 16
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 20 18
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 9 $'Four' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 3 3 3 4 3 3 3 3
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' 100000 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 11 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' 9 8 7 2 6 3 5 4 3 2 1
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 0 1 2 3 4 5 6 7 8 9 -4
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 5 6 7 8 9 3
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Three' $'Three' $'One' 1 3 3 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'One' 1 3 3 4 5 25 6 7 8 9
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' 100000 -1000 4 2 8 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 20
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 8 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 7 8 30
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 0 0 10 11 12 13 14 15 16 -1 -5 20 25 30 100 300
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 9 $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 10 8 7 6 5 7 4 3 2 1
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 18 19 20 18
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 0 0 10 11 12 13 14 15 16 -1 -5 20 25 30 25 200 300
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 11 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 0 1 8 2 3 7 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Three' $'Two' $'One' 0 1 2 3 -1000 5 6 7 8 9 -4
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 8 $'Nine' $'Eight' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 8 9
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 17 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 8 1 1 2 2 3 3 4 4 5 5 6 -10 -20 -30 7 8 9 1 3
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 9 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 6 7 8 9 3
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 16 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 7 5 5 6 -20 -30 7 8 9 1
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 100000 -1000 4 2 8 1 9 7 5 6 0 11 20 12 13 14 15 16 17 18 19 20 18
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 4 3 7 5 6 0 11 13 13 14 15 16 -4 18 19 20 18
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'One' 1 3 3 4 5 25 6 7 8 9 4
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 8 $'Eight' $'Eight' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 8 8
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 8 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'One' 1 3 3 4 5 25 6 7 -20 9
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 16 $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 7 5 5 6 -20 -30 7 8 8 1
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 9 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 3 3 100 3 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 7 8 9 5
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 9 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 5 25 6 7 -20 9 3
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 9 $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 0 1 2 3 5 4 5 6 7 8 -4
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 12 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'Two' 9 8 7 2 6 7 3 5 4 3 2 6
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 12 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 0 1 8 2 3 7 4 5 6 7 8 9 10 7
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 0 0 10 11 12 14 15 16 -1 -5 20 25 30 25 200 300
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Three' $'Three' $'Three' $'One' 1 3 3 5 6 7 8 9 3
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 7 $'Nine' $'Eight' $'Seven' $'Five' $'Three' $'Three' $'One' 1 300 3 3 5 7 8 9
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 0 -1 -2 -3 -4 -5 -20 -6 -7 -8 -9
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 4 3 7 5 6 0 11 13 14 15 16 -4 18 19 20 18
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 16 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -10 -20 -30 7 8 9 1 6 -10
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' 100000 -1000 4 2 8 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 20 17
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 10 $'Eight' $'Eight' $'Eight' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 8 8 5 8
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 12 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 0 1 8 2 3 7 4 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 7 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' 100000 -1000 4 8 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 20
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 10 $'Eight' $'Eight' $'Six' $'Five' $'Five' $'Four' $'Three' $'Three' $'Two' $'Two' -1000 8 8 2 6 3 5 4 3 2 5
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 9 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Two' 3 3 2 100 3 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 16 $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 2 4 4 7 5 5 6 -20 -30 7 8 8 1
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 5 $'Eight' $'Seven' $'Six' $'Five' $'Two' 100000 -1000 2 8 7 5 6 0 11 12 13 14 15 16 17 18 19 20
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 15 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 6 -10 -30 7 8 9 1 6 -10 -10
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 9 $'Nine' $'Nine' $'Six' $'Five' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 5 6 9 9 3
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 9 $'Nine' $'Seven' $'Six' $'Four' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 4 25 6 7 -20 9 3 -20
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 7 $'Eight' $'Eight' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 -20 8 8
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 1 $'Seven' 0 10 11 12 13 7 15 16 -1 -5 20 25 30 100 300 16 0
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 8 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 7 31 8 30
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 16 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -20 -30 7 8 9 1 3
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 0 0 10 11 12 13 14 11 15 16 0 -1 -9 20 25 30 100 200 300 -5 16 0
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' $'One' 100000 -1000 4 2 8 1 9 7 5 6 0 11 20 12 13 14 15 16 17 18 19 20 18 1
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 11 $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Four' $'Three' $'Two' $'Two' $'Two' $'One' 9 8 7 2 8 4 3 2 1 8 2
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 12 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'One' 0 1 8 3 3 7 4 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 0 -1 -2 -3 0 -4 -5 -6 -7 -8 -9
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 11 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' 9 8 7 2 6 5 4 3 5 2 1
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 15 $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 5 5 6 -10 -20 -30 7 8 1 3 2
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 0 0 10 11 12 13 -1000 15 16 -1 -5 20 25 30 100 300
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 8 $'Nine' $'Eight' $'Seven' $'Five' $'Three' $'Three' $'Three' $'One' 1 300 3 3 3 5 7 8 9
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 16 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 7 5 5 6 -20 -29 7 8 9 1
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 7 $'Eight' $'Seven' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 -7 7 8 30
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 9 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Two' $'One' $'One' 100000 -1000 -29 2 8 1 9 7 5 6 0 11 20 12 13 14 15 16 17 18 19 20 18 1 8
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 12 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' 9 8 7 2 6 3 5 4 3 6 1 5
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 13 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'One' 0 1 8 3 3 7 4 4 5 6 7 8 9 3
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 8 $'Eight' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 8 5
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 11 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 4 3 7 5 6 0 11 13 14 15 16 -4 18 19 20 18 8
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 8 $'Four' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 -2 3 3 3 4 3 3 -3 3
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 8 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Two' 3 3 2 100 3 3 3 3 100 3
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 9 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' $'One' 10 8 7 6 5 4 3 1 1 2
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 12 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 0 1 8 2 3 13 7 4 5 6 7 8 9 10 7
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 15 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' -1 1 1 2 2 3 3 4 4 5 5 6 -20 -30 300 8 9 1 3
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 18 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 8 1 1 2 2 3 3 4 4 5 5 6 -10 -20 -30 7 8 9 1 3 4
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 11 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 5 6 7 8 9 3 5
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 8 $'Nine' $'Eight' $'Six' $'Five' $'Four' $'Three' $'Three' $'One' 1 3 3 4 5 6 8 9
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 15 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'One' $'One' $'One' 1 18 1 2 3 3 4 4 5 5 6 -20 -30 7 8 9 1 3
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 16 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'One' $'One' $'One' 1 18 1 2 3 3 4 -8 4 5 5 6 -20 -30 7 8 9 1 3 6
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 6 $'Eight' $'Seven' $'Five' $'Four' $'Two' $'One' 1 2 4 5 -7 7 8 30
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 0 0 10 11 12 13 14 15 16 0 -1 -5 20 25 30 100 200 300 -5 13
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 11 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 4 3 7 5 6 0 11 13 14 15 16 -4 18 19 20 18 8 16
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' -1 1 2 3 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 0 0 10 11 12 13 14 15 16 0 -1 -5 20 25 30 100 200 300 -5 10 10
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 1 $'Seven' 0 10 11 12 13 7 15 16 -1 -5 20 25 30 100 300 16 0 30 16
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 11 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'Two' $'One' 100000 -1000 4 2 8 1 9 4 3 7 5 6 0 2 11 13 14 15 16 -4 18 19 20 18
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 10 $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 4 3 7 5 6 0 11 13 14 15 16 -4 18 19 20 18 8 16
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 9 $'Eight' $'Eight' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' 1 2 3 4 5 6 8 8 3
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 10 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 0 1 2 3 4 5 6 7 8 9 -4 8
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 10 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 18 3 7 5 6 0 11 13 14 15 16 -4 18 19 20 18 8 16
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 17 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' -1 1 1 2 2 3 3 4 4 5 5 6 -20 -30 300 8 9 1 3 5 3 -1
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 0 0 10 11 12 13 -1000 15 16 -1 -5 20 25 30 100 300 16
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' 100000 2 3 4 5 7 8 9 6 10
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 0 -8 0 10 11 12 13 14 15 16 0 -1 -5 20 25 30 100 200 300 -5 10 10
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 100000 -1000 4 2 8 1 9 7 5 6 0 11 20 12 13 14 15 16 17 18 19 20 18 14
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 0 0 10 11 12 13 14 15 16 -1 -5 20 25 30 100 300 -1
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 18 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 8 1 1 2 2 3 3 4 4 5 5 6 -10 -20 -30 7 8 9 1 3 5
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 9 $'Eight' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 8 4 5
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 100000 -1000 4 2 8 1 9 7 5 6 0 11 20 12 13 14 15 16 17 18 19 20 18 16
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 0 0 10 11 12 13 14 15 16 0 -1 -5 20 25 30 100 200 300 -5 10 10 100
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 7 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Two' 3 3 2 100 3 3 3 100 3
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 11 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 8 2 3 7 4 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 13 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 0 1 8 2 3 13 7 4 5 6 7 8 9 10 7 5
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 0 0 10 11 12 13 14 11 -10 16 0 -1 -9 20 25 30 100 200 300 -5 16 0 100 -9
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 8 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Two' $'Two' 3 3 2 100 3 3 3 100 3 2
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 9 $'Eight' $'Eight' $'Six' $'Five' $'Five' $'Five' $'Four' $'Two' $'One' 1 2 4 5 8 5 6 8 5
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 9 $'Nine' $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'One' 1 3 3 4 5 6 7 9 9
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 11 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' 9 8 7 3 2 6 5 4 3 2 1
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 10 $'Nine' $'Seven' $'Six' $'Six' $'Four' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 4 -7 6 7 -20 9 3 -20 6
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 0 0 10 11 13 14 15 16 0 -1 -5 20 25 30 100 200 300 -5 10 10 100
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 4 $'Eight' $'Seven' $'Two' $'One' 1 2 17 -8 -7 7 8 30
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 17 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 18 1 2 2 3 4 -8 4 5 5 6 -20 -30 7 8 9 1 3 6 3
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 0 0 15 10 11 12 13 14 15 16 0 -1 -5 20 25 30 100 200 300 -5 10 10 100
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 9 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 11 3 3 3 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 0 0 10 11 12 14 15 16 -1 -5 20 25 12 30 25 200 300
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 14 $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 0 1 8 2 3 13 7 4 5 6 7 8 9 10 7 5 8
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 17 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 6 -10 -30 7 8 9 1 6 -10 -10 1 3
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 18 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 18 1 2 2 3 4 -8 4 5 5 6 -20 -30 7 8 9 2 1 3 6 3
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 9 $'Nine' $'Eight' $'Seven' $'Five' $'Five' $'Four' $'Four' $'Two' $'One' 1 2 4 4 5 7 8 9 5
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 11 $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 5 6 7 8 3 5 5
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' 100000 -1000 4 2 8 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 20 17 12
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 7 $'Eight' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 -29 8 4 -4
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 9 $'Four' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 11 3 3 3 3 3 3 4 3
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 100000 -1000 4 2 8 1 9 7 5 6 0 11 20 12 13 14 15 16 17 18 19 20 14
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 0 -1 -3 -1 0 -4 -5 -6 -7 -8 -9
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 10 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' -1 1 7 2 3 20 4 5 6 7 8 9 10 10
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 10 $'Nine' $'Eight' $'Eight' $'Seven' $'Four' $'Three' $'Two' $'Two' $'Two' $'One' 9 8 7 2 8 4 3 2 1 2
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'One' 1 3 4 5 6 14 7 8 9 4
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 10 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Three' $'Three' $'Three' $'One' 1 3 3 5 6 7 8 9 3 7
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Two' $'Two' $'One' 1 2 2 4 5 6 7 8 9 5
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' 1 2 3 4 5 6 7 8 9 10 2
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 15 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' -1 1 1 2 2 3 2 4 4 5 5 6 -20 -30 300 8 9 1 3
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 0 0 10 11 12 13 14 15 16 0 -1 -5 20 25 30 100 200 300 -5 25
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 12 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' 1 8 2 3 7 4 5 6 7 8 9 10 3
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 7 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'One' -1 1 3 4 5 6 7 8 10 10
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 15 $'Nine' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 7 5 5 6 -20 -29 9 1 2
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 10 $'Eight' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 0 1 2 3 4 5 6 7 8 -4 6 8
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 9 $'Nine' $'Eight' $'Eight' $'Seven' $'Four' $'Three' $'Two' $'Two' $'One' 9 8 7 8 4 3 2 1 2
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 12 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' 9 8 7 3 2 6 5 4 3 2 1 1
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 9 $'Nine' $'Seven' $'Six' $'Four' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 4 25 6 7 -20 9 3
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 8 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 3 100 3 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 15 $'Nine' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'Two' $'One' $'One' 2 1 2 2 3 3 4 4 7 5 5 6 -20 -29 9 1 2
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 100000 -1000 4 2 8 1 9 7 5 6 0 11 20 12 13 14 15 16 18 18 19 20 14
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 10 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' $'One' 100000 -1000 4 2 8 1 9 7 5 6 0 11 20 12 13 14 15 16 17 18 19 20 18 1 7
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 11 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Three' $'Three' $'Three' $'One' 1 3 3 5 6 7 8 9 3 7 9
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 7 $'Nine' $'Eight' $'Six' $'Five' $'Three' $'Three' $'One' 1 3 3 5 6 -3 12 8 9
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 1 $'Three' 0 10 11 12 13 14 15 16 0 -1 -5 20 25 30 100 200 300 -5 10 10 3 100
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 12 $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Three' $'Three' $'Three' $'One' $'One' 1 3 3 4 5 6 7 8 3 5 5 1
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 15 $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 2 4 7 5 5 6 -20 -30 7 8 8 1
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 11 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 5 6 7 8 9 3 7
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 8 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'One' 1 3 4 5 6 14 7 9 4
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 1 $'Three' 0 10 11 30 12 13 14 15 16 0 -1 -5 20 25 30 100 200 300 -5 10 10 3 100
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 16 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 4 3 4 4 5 5 6 -20 -30 7 8 9 1 3
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 11 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' -3 8 2 3 7 4 5 6 7 8 9 10 3
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 16 $'Nine' $'Nine' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -20 -30 7 9 9 1 3
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 17 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' $'One' 1 1 2 2 1 4 3 4 4 5 5 6 -20 -30 7 8 9 1 3
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 9 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Two' $'One' 100000 -1000 4 2 8 1 9 7 5 6 0 11 20 12 13 14 15 16 17 18 19 20 18 6
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 18 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 6 -10 -30 7 8 9 1 6 -10 1 3 5
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 4 $'Eight' $'Seven' $'Two' $'One' 1 2 17 -8 -7 7 8 30 30
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' $'One' 100000 -1000 4 2 8 1 9 7 5 6 0 11 20 12 13 14 15 16 17 18 19 20 18 1 20
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 10 $'Nine' $'Nine' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 5 4 6 9 9 3
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 7 $'Nine' $'Eight' $'Seven' $'Five' $'Three' $'Three' $'One' 1 3 3 5 7 -3 12 8 9
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 11 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 4 3 9 7 5 6 0 11 13 13 14 15 16 -4 18 19 20 18 -4
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' 100000 -1000 4 2 8 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 20 17 16
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 7 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' 100000 -1000 4 2 8 3 7 5 6 0 11 12 13 14 15 16 17 18 19 20 17 12
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 1 $'Seven' 0 10 11 12 13 7 15 16 -1 -5 20 25 31 100 300 16 0 30 16 10
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 15 $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 2 4 7 5 5 6 -30 7 8 8 1
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 0 -3 -1 -2 -3 -4 -5 -20 -7 -8 -9 -2
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 15 $'Nine' $'Eight' $'Seven' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 -20 -30 7 8 9 1 3
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 7 $'Eight' $'Seven' $'Seven' $'Six' $'Six' $'Three' $'One' 10 8 7 6 7 100 3 1 6
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 9 $'Eight' $'Eight' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'Two' -1000 8 8 2 6 -4 5 4 3 2 5
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 8 $'Nine' $'Eight' $'Seven' $'Five' $'Three' $'Three' $'One' $'One' 1 300 3 3 5 7 8 9 1
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 13 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 0 1 8 2 3 13 7 4 5 6 7 8 9 10 7 13 7
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 11 $'Eight' $'Eight' $'Eight' $'Six' $'Five' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 5 3 4 5 6 8 8 5 8
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 9 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Two' $'One' $'One' 100000 -1000 -29 2 8 1 9 7 5 6 0 11 20 12 13 14 15 16 17 18 19 20 18 1 8 14
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 8 $'Nine' $'Nine' $'Six' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 6 9 9 3
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 10 $'Nine' $'Nine' $'Eight' $'Seven' $'Five' $'Three' $'Three' $'Three' $'One' $'One' 1 300 3 3 3 5 7 8 9 9 1
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 11 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' 9 8 7 3 2 6 5 4 3 2 1 -9
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 19 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 2 3 3 4 4 5 5 6 8 -10 -20 -30 7 8 9 1 6 -10 2
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 11 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 4 3 7 5 6 0 11 13 14 15 16 -4 18 19 20 18 3
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 12 $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Four' $'Three' $'Two' $'Two' $'Two' $'One' $'One' 9 1 8 7 2 8 4 3 2 1 8 2
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 14 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' 1 2 2 3 -29 3 4 4 5 6 -10 -30 7 8 9 1 6 -10 -10
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 14 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' 1 0 2 2 3 3 4 4 5 5 6 -10 -20 -30 7 8 9 1
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 10 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'One' 100000 -1000 4 2 1 9 4 3 7 5 6 0 11 13 14 15 16 -4 18 19 20 18 3 13
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 17 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 8 1 1 2 2 3 3 4 4 7 5 5 6 -20 -29 7 8 9 1
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' $'Two' $'One' 100000 -1000 4 2 8 1 9 7 5 6 0 11 20 12 13 14 15 -9 16 17 18 20 18 16 2
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 13 $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Five' $'Four' $'Three' $'Three' $'Three' $'One' $'One' 1 6 3 3 4 5 6 7 8 3 5 5 1
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 10 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 3 100 3 3 3 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 8 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Four' $'Two' $'One' 100000 -1000 4 2 8 1 9 7 4 6 0 11 20 12 13 14 15 16 17 18 19 20 14
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 10 $'Nine' $'Eight' $'Eight' $'Seven' $'Four' $'Three' $'Two' $'Two' $'Two' $'One' 9 8 7 8 4 3 2 1 2 2
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 0 0 10 11 12 13 -1000 -7 16 -1 -5 20 25 30 100 300 20
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 10 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 4 -7 5 7 -20 9 3 -20 6
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Three' $'Two' $'One' 100000 -1000 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 20 11
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 2 $'One' $'One' -1 -3 1 -1 0 -4 -5 -6 -7 -8 1 -9 0
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 0 0 10 11 12 13 14 15 16 0 -1 -5 20 25 30 200 300 -5 25 -5
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 8 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Four' $'Two' $'One' 100000 -1000 4 2 8 1 9 7 4 6 0 11 20 12 13 14 15 16 17 18 20 14
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Three' $'Three' $'Two' $'One' 0 1 2 3 5 5 6 300 7 8 9 3
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 0 0 10 11 12 13 14 15 16 -1 -5 20 25 -4 25 200 300 13
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 0 30 0 10 11 12 13 14 15 16 -1 -5 20 25 30 100 300
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 12 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' 9 8 7 3 2 6 5 4 3 2 1 9
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 15 $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 2 4 7 5 5 6 -30 7 -4 8 8 1
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 6 $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Two' 100000 -1000 2 8 7 5 6 0 11 12 13 14 15 16 17 18 19 20 8
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 7 $'Nine' $'Eight' $'Seven' $'Five' $'Three' $'Three' $'One' 1 3 3 5 7 8 9
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 9 $'Nine' $'Seven' $'Six' $'Four' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 4 25 6 7 -20 9 3 -20 -20
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Two' $'One' 100000 -1000 15 2 8 1 9 7 5 6 0 11 20 12 13 14 15 16 17 18 19 20 16 5
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 10 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Two' $'One' $'One' $'One' 100000 -1000 -29 2 8 1 9 7 5 6 0 11 20 12 16 13 14 15 16 17 18 19 20 18 1 8 1
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 12 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 4 3 7 5 6 0 17 11 13 14 15 16 -4 18 6 19 20 18 3
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 17 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' 8 1 2 2 2 3 3 4 4 7 5 5 6 -20 -29 7 8 9 1
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 7 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Two' $'One' 100000 -1000 4 2 8 1 9 7 6 0 11 20 12 13 14 15 16 18 18 19 20 14
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 0 0 10 11 12 14 15 16 -1 -5 20 25 12 30 -2 200 300
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 8 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'One' 1 3 3 4 5 25 6 7 -20 9 -20
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 10 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'One' 100000 -1000 4 0 8 1 9 4 3 7 5 6 0 11 13 14 15 16 18 19 20 18 8
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 7 $'Nine' $'Eight' $'Five' $'Three' $'Three' $'One' $'One' 1 300 3 3 5 16 8 9 1
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 0 -8 0 10 11 12 13 14 15 0 -1 -5 20 25 30 100 200 300 -5 10 10 25
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 10 $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 8 2 200 7 4 5 6 7 8 10 3
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 15 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' 1 2 2 3 3 4 4 5 5 6 -10 -20 -30 7 8 9 1 6 -10
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 7 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Two' $'One' 100000 -1000 15 2 8 1 9 7 4 6 0 11 20 12 13 14 15 16 17 18 19 20 14
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 18 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 8 1 1 2 2 3 3 4 4 5 5 6 -10 -20 -30 7 8 9 1 3 5 -30
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 11 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'One' 1 7 3 3 4 5 25 6 7 19 8 9 4
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 17 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' $'One' 1 -29 1 2 2 3 4 4 5 5 1 6 -10 -20 -30 7 8 9 1 3 3
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 3 7 -8 5 6 0 11 12 13 14 15 16 17 18 19 20 11
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 0 0 10 11 12 13 14 15 16 -1 -5 20 25 30 -6 100 300
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 9 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Three' $'Three' $'One' 1 3 3 5 6 7 8 9 6
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 9 $'Nine' $'Eight' $'Seven' $'Five' $'Five' $'Four' $'Three' $'Three' $'One' 1 20 3 3 4 5 25 5 7 8 9
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 14 $'Eight' $'Seven' $'Six' $'Six' $'Six' $'Five' $'Five' $'Five' $'Four' $'Three' $'Three' $'Three' $'One' $'One' 1 6 3 3 4 5 6 7 8 3 5 5 1 6
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 14 $'Eight' $'Seven' $'Six' $'Six' $'Six' $'Five' $'Five' $'Five' $'Four' $'Three' $'Three' $'Three' $'One' $'One' 1 6 3 6 3 4 5 6 7 8 3 5 5 1
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 10 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 4 -7 5 7 -20 9 3 -20 6 -20
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 7 $'Nine' $'Eight' $'Seven' $'Five' $'Three' $'Three' $'One' 1 3 3 5 7 -3 12 8 9 12
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 19 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 2 3 3 4 -10 4 5 5 6 8 -10 -20 -30 7 8 9 1 6 -10 2
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 7 $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Two' $'One' 1 2 3 4 6 7 31 8 30
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 11 $'Nine' $'Nine' $'Eight' $'Seven' $'Five' $'Three' $'Three' $'Three' $'One' $'One' $'One' 1 300 3 3 3 5 7 8 9 9 1 1
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 9 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Two' $'Two' 3 3 100 2 100 3 3 3 3 3 2
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 8 $'Eight' $'Six' $'Five' $'Five' $'Four' $'Three' $'Three' $'Two' 2 3 4 5 6 8 3 5
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 5 $'Eight' $'Eight' $'Seven' $'Two' $'One' 1 2 17 -8 -7 7 8 30 8 17
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 12 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' 9 8 7 3 2 6 5 4 3 2 1 7
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 10 $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Four' $'Three' $'Two' $'One' 10 8 7 6 9 7 4 3 2 1 7
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 0 0 10 11 12 13 -1000 -7 16 -1 -5 20 25 13 30 100 300 20 -7
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 10 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 5 25 6 7 -20 9 3 4
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 14 $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 2 4 7 5 6 -20 -30 7 8 8 1
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 17 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Two' $'One' $'One' $'One' 1 18 1 2 3 3 4 -8 4 5 5 6 -20 -30 7 8 9 1 3 6 3
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 0 0 10 11 12 13 -1000 -7 -1 -5 20 25 30 100 300 20
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 13 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Three' $'Two' $'One' $'One' 1 1 8 2 3 13 7 5 19 6 7 8 9 10 7 13 7
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 5 $'Eight' $'Seven' $'Six' $'Five' $'Two' 100000 -1000 2 8 7 5 6 0 11 12 13 14 15 16 17 18 20
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 15 $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 2 4 4 7 5 6 -20 -30 7 8 8 1
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 15 $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Three' $'Two' $'One' $'One' 1 1 8 2 3 8 13 7 5 19 6 7 8 9 10 7 7 13 7
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 8 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Three' $'Two' 2 3 5 6 7 8 9 10 6
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 8 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Two' $'One' 100000 -1000 2 8 0 9 7 5 6 0 11 20 12 13 14 15 16 17 18 19 20 18 1 8 14
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Two' $'One' $'One' 100000 -1000 -29 2 8 1 9 -3 7 5 6 0 11 20 12 13 14 15 16 5 17 18 19 20 18 1 -2 14
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 13 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'Two' $'One' 0 1 8 2 3 7 4 4 5 6 7 8 9 10 2
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 11 $'Nine' $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Two' $'One' $'One' $'One' 100000 -1000 -29 2 8 1 9 7 5 6 0 11 20 12 16 13 14 15 16 17 18 19 20 18 1 8 1 16 9
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 9 $'Eight' $'Eight' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 8 8 6
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' 100000 -1000 4 2 8 9 3 7 100000 5 6 0 11 12 13 14 15 16 17 18 19 20 17 12
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 14 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Three' $'Three' $'Two' $'One' $'One' 1 1 8 2 3 13 7 5 19 6 7 8 9 10 7 13 12 7 3
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 10 $'Nine' $'Eight' $'Eight' $'Eight' $'Four' $'Three' $'Two' $'Two' $'Two' $'One' 9 8 8 8 4 3 2 1 2 2
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 15 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'One' $'One' $'One' 1 18 1 2 3 3 4 4 5 17 6 -20 -30 7 8 9 1 7 6
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 0 10 0 10 11 12 13 -1000 -7 16 -1 -5 20 25 13 30 100 300 20 -7
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 19 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 6 -10 -30 7 8 9 1 6 -10 3 3 5 9
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 8 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Three' $'Two' $'One' 0 1 2 20 5 5 6 300 8 9 3
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 14 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 12 5 6 -10 -30 7 8 9 1 6 -10 -10
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 8 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'One' 1 3 100000 5 25 6 7 -20 9 3 4
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 11 $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' 1 8 2 3 200 7 4 5 6 7 8 10 3
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 8 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Two' $'One' 100000 -30 -1000 2 8 0 9 7 5 6 0 11 20 12 13 14 15 16 17 18 19 20 18 1 8 14 18
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 10 $'Nine' $'Nine' $'Six' $'Five' $'Four' $'Three' $'Three' $'Three' $'Three' $'One' 1 3 3 4 5 6 9 9 3 3
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 0 0 15 10 11 12 13 14 15 16 0 -1 -5 20 25 30 100 200 300 -5 10 10 100 12
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 13 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 6 8 2 3 7 4 5 6 7 8 9 10 6
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 13 $'Nine' $'Seven' $'Seven' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Three' $'Three' $'Two' $'Two' 9 7 7 2 6 7 3 5 4 3 2 6 5
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 0 0 10 11 12 13 -1000 -1 -5 20 25 30 100 300 20
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 17 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Three' $'Three' $'Two' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 2 3 3 5 5 6 8 -10 -20 -30 7 8 9 1 6 -10 2
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 11 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' 10 8 7 3 2 6 5 4 3 2 1 1
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 9 $'Nine' $'Eight' $'Eight' $'Eight' $'Four' $'Three' $'Two' $'Two' $'One' 9 8 8 8 4 3 2 1 2
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 6 $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Two' 100000 -1000 2 8 7 5 6 0 11 31 12 13 14 15 16 17 18 19 20 8
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 8 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'One' 100000 -30 -1000 -5 18 8 0 9 7 5 6 0 6 11 20 12 13 14 15 16 17 18 19 20 18 1 8 14 18 20
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 12 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Three' $'Three' $'Three' $'One' 1 3 3 5 6 7 8 9 3 7 9 7
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 0 0 -8 11 12 13 -1000 -7 16 -1 -5 20 25 30 100 300 20
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 12 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' $'One' 100000 -1000 4 2 8 1 9 4 3 7 5 6 1 11 13 14 15 16 -4 18 19 20 18 8 16
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Two' $'One' 100000 -1000 4 2 8 1 9 7 4 6 0 11 20 12 13 14 15 16 17 18 5 19 20 14
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 13 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 4 3 7 5 6 0 11 13 14 15 16 -4 18 19 20 18 7 8 0 7
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 16 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 18 1 2 2 3 4 -8 4 5 5 6 -20 -30 7 8 9 1 3 6 18
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 12 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' $'One' 100000 -1000 4 2 8 1 9 4 3 7 5 6 1 11 13 14 15 16 -4 19 20 18 8 16
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Two' $'One' $'One' -29 -1000 -29 15 2 8 1 9 -3 7 5 6 0 11 20 12 13 14 15 16 5 17 19 20 18 1 -2 14 -29
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 7 $'Eight' $'Seven' $'Six' $'Six' $'Three' $'One' $'One' 10 8 13 6 7 100 3 1 6 1
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 0 -3 -1 -2 -3 -4 -5 -7 -8 -9 -2
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 11 $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Four' $'Three' $'Two' $'Two' $'Two' $'One' 9 8 7 2 8 4 3 100 2 1 8 2
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'Two' $'Two' 100000 2 -11 3 4 5 7 8 9 -10 6 2 10 2
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 9 $'Nine' $'Eight' $'Seven' $'Seven' $'Five' $'Three' $'Three' $'Three' $'One' 1 3 3 5 7 8 9 3 7
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 9 $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 -2 3 3 3 4 3 3 4 -3 3
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 9 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Three' $'One' 1 20 3 100000 5 25 6 7 -20 9 3 4 3
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 10 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'One' 1 3 3 4 5 6 7 -30 8 9 7
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 11 $'Nine' $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 4 -7 5 7 -20 9 9 3 -20 6 -20
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 13 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'One' $'One' $'One' 1 18 1 2 3 3 4 4 5 17 -20 -30 8 9 1 7 6
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 0 0 10 11 12 13 14 15 -4 16 0 -1 -5 20 25 30 100 200 300 -5 10 10 100 14
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 0 -3 -1 0 -4 -5 -6 -7 -11 -8 -9 -5
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 0 10 0 10 11 12 13 -1000 -7 16 -1 -5 20 13 30 100 300 20 -7
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 6 $'Eight' $'Seven' $'Six' $'Three' $'One' $'One' 10 8 13 6 7 100 3 1 -10 1
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 0 -8 0 10 11 12 13 14 15 0 -1 -5 20 25 30 100 200 300 13 -5 10 10 25 13 -1
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 6 $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Two' 100000 -1000 2 8 7 5 6 0 11 31 14 12 12 13 14 15 16 17 18 19 20 8
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 12 $'Nine' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'One' 1 5 3 3 4 4 -7 5 7 -20 9 3 -20 6 -20 6
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 13 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 6 8 2 3 7 4 5 14 7 8 9 10 6 6
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 10 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 20 18 18 6
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 7 $'Nine' $'Eight' $'Six' $'Five' $'Three' $'Three' $'One' 1 3 3 31 5 6 8 9
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 11 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'One' 1 7 3 3 4 5 25 6 -4 7 19 8 9 4
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 8 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Four' $'Two' $'One' 100000 -1000 15 2 8 1 9 7 4 6 0 11 20 12 13 14 15 16 17 18 19 31 20 14 8
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 8 $'Nine' $'Nine' $'Eight' $'Five' $'Four' $'Three' $'Three' $'One' 1 20 3 3 4 16 25 5 9 8 9
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 4 $'Eight' $'Seven' $'Two' $'One' 1 2 17 -8 -7 7 -29 8 30
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 0 -8 0 10 11 13 14 15 0 -1 -5 20 25 30 100 200 300 -5 10 10 25 200
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 9 $'Nine' $'Eight' $'Eight' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 8 8 9 10
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 16 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 100 2 3 3 4 4 7 5 5 6 -20 -29 6 8 9 1
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 5 $'Eight' $'Seven' $'Seven' $'Two' $'One' 1 2 17 7 -8 -7 7 8 30 30
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 0 0 10 11 12 13 14 15 16 0 -1 -5 20 25 30 100 200 300 -5 10 10 100 13
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 11 $'Nine' $'Nine' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 5 4 6 9 5 10 9 3
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' 100000 -1000 -1 2 8 1 9 4 7 5 6 0 11 13 14 15 16 -4 18 19 20 18 3 19 2
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 6 $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'One' 100000 -1000 1 8 7 5 6 0 11 31 12 13 14 15 16 17 18 19 20 8
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 8 $'Eight' $'Eight' $'Six' $'Five' $'Three' $'Three' $'Two' $'One' 1 2 3 5 6 8 8 3
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 13 $'Nine' $'Eight' $'Seven' $'Seven' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'One' $'One' 18 1 3 3 7 4 4 5 5 -20 -30 7 8 9 1 3
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Two' $'One' $'One' 100000 -1000 2 8 1 9 7 5 6 0 11 20 12 13 14 15 16 17 18 19 20 18 1
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 6 $'Eight' $'Seven' $'Seven' $'Six' $'Three' $'One' 10 8 7 -8 31 7 100 3 1 6
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 10 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Two' $'One' $'One' $'One' 100000 -1000 -29 2 8 1 9 7 5 6 0 11 20 12 13 14 15 16 1 18 19 20 18 1 8
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 11 $'Nine' $'Eight' $'Eight' $'Seven' $'Four' $'Three' $'Two' $'Two' $'Two' $'Two' $'One' 9 8 7 8 4 3 2 1 2 2 2
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 7 $'Nine' $'Seven' $'Five' $'Four' $'Four' $'Three' $'One' 1 300 3 4 5 7 4 9
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 13 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 4 3 7 5 6 0 11 13 14 15 16 -4 19 19 20 18 7 8 0 7
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 12 $'Nine' $'Nine' $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Two' $'One' $'One' $'One' 100000 -1000 -29 2 8 1 9 7 5 6 0 11 20 12 16 13 14 15 16 17 18 19 20 18 1 8 1 16 9 18 9
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 4 $'Eight' $'Eight' $'Two' $'One' 1 2 17 -8 -7 -1000 8 30 8 17
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 10 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Four' $'Four' $'Three' $'Three' $'One' 1 3 3 4 4 25 6 7 8 9 4
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 11 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'One' $'One' 1 3 4 4 5 6 7 8 9 3 1
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 11 $'Nine' $'Nine' $'Six' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 5 4 6 6 9 9 3
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 15 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Three' $'Two' $'One' $'One' 1 1 8 2 3 13 7 5 19 6 7 8 9 10 7 13 7 7 7
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 9 $'Eight' $'Eight' $'Six' $'Six' $'Five' $'Five' $'Five' $'Two' $'One' 1 2 -3 5 8 5 6 8 5 6
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 9 $'Eight' $'Six' $'Five' $'Five' $'Five' $'Four' $'Three' $'Three' $'Two' 2 3 4 5 6 8 3 5 5
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 10 $'Nine' $'Eight' $'Eight' $'Eight' $'Eight' $'Four' $'Three' $'Two' $'Two' $'One' 9 8 8 8 4 8 3 2 1 2
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 16 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' -1 1 1 2 2 3 3 4 4 5 6 -20 -30 300 8 9 1 3 5 3 -1
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 10 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Two' 3 3 100 3 3 3 3 3 2 3 3
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 7 $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Three' $'One' 100000 -1000 1 8 7 5 6 0 11 31 12 13 14 15 16 17 19 3 8
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Three' $'Three' $'Two' 0 0 2 3 5 5 6 300 7 8 9 3
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 6 $'Eight' $'Seven' $'Five' $'Four' $'Two' $'One' 1 2 4 5 -7 7 8
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 0 0 10 11 12 13 -1000 -7 -1 -5 18 25 30 100 300 20 -7
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 0 10 0 10 11 13 -1000 -7 16 -1 -5 20 25 13 30 100 300 20 -7
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 8 $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Three' $'One' $'One' 10 8 13 6 7 -20 100 5 3 1 -1 1 7
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 5 $'Eight' $'Eight' $'Seven' $'Two' $'One' 1 2 17 8 -8 -7 7 8 30 30
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 20 18 14
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 14 $'Nine' $'Eight' $'Six' $'Six' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 12 5 6 -10 -30 6 8 9 1 6 -10 -10
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 13 $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Five' $'Four' $'Three' $'Three' $'Three' $'One' $'One' 1 6 3 6 3 4 5 20 7 8 3 5 5 1
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 0 0 10 11 12 13 14 11 -10 100 0 -1 -9 20 25 30 100 200 300 -5 16 0 100 -9
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 0 -1 -2 -3 -4 -5 -20 -6 -7 -8 -9 -9
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 19 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 8 1 2 2 2 3 3 4 4 5 5 6 -10 -20 -30 7 8 9 1 3 4 1
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 12 $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 0 1 8 2 3 7 4 5 6 7 8 9 10 8
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 10 $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 4 3 7 5 6 0 11 13 14 15 16 -4 18 19 20 18 8
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 8 $'Nine' $'Seven' $'Six' $'Four' $'Three' $'Three' $'Three' $'One' 1 20 3 100000 -20 25 6 7 -20 9 3 4 3
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 8 $'Nine' $'Eight' $'Eight' $'Seven' $'Four' $'Two' $'Two' $'One' 9 8 7 8 4 19 2 1 2
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 11 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 9 1 9 4 3 7 5 6 0 13 14 15 16 -4 18 -11 20 18 8
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' $'One' 100000 31 4 2 1 8 1 9 7 5 6 0 11 20 12 13 14 15 16 17 18 19 20 18 14 18
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 18 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Three' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 5 6 -10 -30 7 8 9 1 6 -10 3 3 5 9
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 10 $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' 1 8 2 200 7 4 5 6 7 10 3 2
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 10 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' -1 1 7 2 3 20 11 4 5 6 7 8 9 10 10
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 9 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 0 3 3 3 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 9 $'Nine' $'Nine' $'Six' $'Four' $'Three' $'Three' $'Three' $'Three' $'One' 1 3 3 4 6 9 9 3 3
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 14 $'Nine' $'Eight' $'Six' $'Six' $'Five' $'Five' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 10 1 2 2 3 3 4 12 5 6 -10 -30 8 9 1 6 -10 -10 5
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 11 $'Nine' $'Eight' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' 9 8 3 2 6 5 4 3 2 1 1
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 17 $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 2 4 7 5 5 6 -30 7 -4 8 8 6 1 2
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 1 3 2 4 5 25 6 7 8 9 4
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 9 $'Nine' $'Eight' $'Eight' $'Eight' $'Four' $'Three' $'Two' $'Two' $'Two' 9 8 8 8 4 3 2 2 2
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 8 $'Nine' $'Eight' $'Eight' $'Seven' $'Five' $'Four' $'Three' $'One' 1 3 4 5 8 7 -3 12 8 9 -3
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 5 $'Eight' $'Seven' $'Seven' $'One' $'One' 1 17 30 7 1 -20 -7 7 8 30 30
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 7 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Six' $'Five' 100000 -30 -1000 -5 18 8 0 9 7 5 6 0 6 11 20 12 13 14 15 16 17 18 19 20 18 8 14 18 20
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 8 $'Eight' $'Six' $'Five' $'Five' $'Five' $'Four' $'Two' $'One' 1 2 4 5 8 5 6 -6 5
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 8 $'Four' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 -2 3 3 3 4 3 3 -3 3 -2
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 10 $'Nine' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 5 25 6 7 -20 9 7 3
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 10 $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 4 3 7 5 6 0 11 13 14 15 -5 -4 18 19 20 18 8
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 7 $'Nine' $'Eight' $'Seven' $'Five' $'Three' $'Three' $'Two' 0 0 2 3 5 300 7 8 9 3
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 8 $'Nine' $'Eight' $'Seven' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 7 8 9 3
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 11 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' 0 8 2 3 7 4 5 15 6 -30 7 8 9 10 7
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 11 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 3 3 100 3 3 3 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 8 $'Nine' $'Eight' $'Seven' $'Four' $'Three' $'Two' $'Two' $'One' 9 8 7 -29 4 3 2 1 2
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 12 $'Eight' $'Eight' $'Eight' $'Eight' $'Six' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 6 3 4 5 6 8 8 5 8 8
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 15 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 12 5 6 -10 -30 7 8 9 1 6 -10 -10 3
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 11 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'One' 1 3 3 4 5 25 6 7 -20 9 3 4 3
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 9 $'Nine' $'Eight' $'Eight' $'Six' $'Five' $'Five' $'Four' $'Three' $'One' 1 5 3 4 5 6 8 8 9 10
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 0 0 10 11 12 13 14 11 15 16 0 -1 -5 20 25 30 100 200 300 -5 16 0 16
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 10 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' 1 8 2 7 4 5 6 3 10 3 2
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 9 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Four' $'Four' $'Three' $'One' 1 3 4 4 25 6 7 8 9 4
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 5 4 6 7 8 9 3
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 11 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' $'One' $'One' 10 8 7 3 2 6 5 1 4 3 1 1
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Three' $'Two' $'One' 100000 -1000 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 20 11 100000
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 13 $'Nine' $'Nine' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 5 6 7 9 9 3 7 5 7
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 7 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Three' $'One' 1 3 100000 5 25 6 7 -20 9 4
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 9 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 -30 4 -7 5 7 -20 9 3 -20 6
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 10 $'Nine' $'Nine' $'Six' $'Four' $'Three' $'Three' $'Three' $'Three' $'Three' $'One' 1 3 3 4 6 9 9 3 3 3
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 13 $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' $'One' 0 1 8 2 3 7 4 5 6 7 8 9 10 8 0 1
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 0 -8 0 11 12 13 14 15 0 -1 -5 20 25 30 100 200 300 -5 10 -9 25
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 8 $'Nine' $'Seven' $'Six' $'Four' $'Four' $'Three' $'Three' $'One' 1 3 11 4 4 25 -21 6 7 -20 9 3 -20
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 14 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' $'One' 0 1 8 2 3 13 1 7 4 5 6 7 8 9 10 7 3
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 6 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Three' 200 3 100000 5 25 6 7 -20 9 4
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 11 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Two' $'One' $'One' $'One' $'One' 100000 -1000 -29 2 8 1 9 7 5 6 0 11 20 12 13 14 15 16 1 18 19 20 18 1 8 1
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 0 0 10 11 12 13 14 15 16 12 0 -1 -5 20 25 30 100 200 300 -5 10 10 100
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Two' $'One' $'One' 100000 -1000 2 8 1 9 7 5 -5 6 0 11 20 12 13 14 15 16 17 18 19 20 18 1 18
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 9 $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 -2 3 3 3 100000 4 3 3 4 -3 3
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 9 $'Nine' $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'One' 1 3 100000 5 25 9 6 7 -20 9 100000 3 4
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 7 $'Nine' $'Eight' $'Six' $'Five' $'Four' $'Four' $'Two' 100000 2 4 4 5 8 9 6 10
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 100000 -1000 4 2 8 1 9 7 5 6 0 11 20 12 13 14 15 -9 16 17 18 20 18 16
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 10 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'One' 1 3 3 4 4 -7 5 -1000 7 -20 9 3 -20 6
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 2 $'One' $'One' -3 1 -1 0 -4 -5 -6 -7 -8 1 -9 0
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 15 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'One' $'One' $'One' 1 18 1 2 3 4 -8 4 5 5 6 -20 -30 7 8 9 1 3 6
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 10 $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 0 1 2 3 5 4 5 6 7 8 -4 8
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 -1000 2 8 1 9 3 7 5 6 0 11 12 13 14 15 4 17 18 19 20 11
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 9 $'Eight' $'Eight' $'Eight' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' -1000 8 8 6 -4 5 4 3 2 13 5 8
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 18 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'Two' $'One' $'One' $'One' 8 1 2 2 2 2 3 4 4 5 5 6 -10 -20 -30 7 8 9 1 3 1
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 17 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Three' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' 1 1 2 2 3 3 4 5 6 -10 -30 7 8 9 -21 6 -10 3 3 5 9
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 7 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Three' $'One' 1 3 5 6 14 7 9 4
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 8 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Two' $'One' 1 2 3 4 -10 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 0 0 10 11 12 14 16 -1 -5 20 10 30 25 200 300
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 18 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' $'One' 1 1 2 2 1 4 16 3 2 4 4 5 5 6 -20 -30 7 8 9 1 3
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 0 0 10 11 -6 12 13 14 15 16 0 -1 -5 20 25 30 100 200 300 -5
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 8 $'Four' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 3 3 3 3 3 3 4
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Two' $'Two' $'One' 1 2 2 4 5 6 7 8 9 -30 5
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 7 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Three' $'One' 1 3 5 6 14 7 9 4 14
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'One' 1 3 4 5 25 6 7 8 9 4
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'Two' $'Two' 100000 2 -11 3 4 5 7 8 9 -10 6 2 20 2
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 8 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Four' $'Four' $'One' 1 -1 4 4 24 25 6 7 8 9 4
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 10 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Four' $'Four' $'Four' $'Three' $'One' 1 3 4 4 25 6 8 7 8 9 4
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' 3 100000 -1000 2 8 1 9 3 7 5 6 0 11 12 13 14 15 4 17 18 19 20 11
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 0 0 15 10 11 12 13 14 15 16 0 -1 -5 20 25 30 100 200 300 -5 10 10 100 12 25
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 10 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'One' 1 3 4 5 6 14 7 8 9 4 14 9
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 11 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' 3 100000 -1000 2 8 1 9 3 7 5 6 0 11 12 13 14 15 4 17 18 19 20 11 9
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 14 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' -1 1 2 2 3 -29 3 4 4 5 6 -10 -30 7 8 9 1 18 6 -10 -10
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 100000 -1000 4 2 8 1 9 7 5 6 0 11 20 12 13 14 15 16 17 18 19 20 18 14 15
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 7 $'Nine' $'Five' $'Five' $'Four' $'Three' $'Three' $'One' 1 20 3 3 4 5 25 5 -21 0 9
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 15 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 7 5 5 6 -20 -29 8 -1 9 1
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 11 $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' $'One' $'One' 10 7 7 3 2 6 5 1 4 3 1 1
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Three' $'Three' $'Three' $'One' 1 3 3 5 19 6 7 8 9 3
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 8 $'Nine' $'Nine' $'Eight' $'Eight' $'Seven' $'Four' $'Two' $'One' 9 8 7 8 4 -5 9 1 2
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 3 7 5 6 0 11 12 13 14 15 10 17 18 19 20
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 2 $'Two' $'One' 2 71 1 64 90 24 41
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 0 -1 -2 -3 -4 -5 -20 -6 -10 -7 -8 -9 -9 -9 -5
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 11 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'One' 1 8 3 7 4 5 6 7 8 9 10 3
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 0 14 25 19 31
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 0 -5 0 11 20 100
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 12 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' $'One' 9 4 3 1 1 9 2 8 6 5 7 2
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 1 $'Seven' 7
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 25 -1000 4 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 20
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 10 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 9 8 7 6 5 4 3 2 9 1
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 15 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 8 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Two' $'One' 0 1 2 3 4 -3 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 11 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Four' $'Two' $'One' 9 8 7 6 5 4 4 4 2 9 1
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 16 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 10 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 7 8 9 6
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 8 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 10 8 7 6 5 4 3 2 1
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 8 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 3 3 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 0 0 10 12 13 14 15 16 -1 -5 20 25 30 100 200 300
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 20 13
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 11 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' $'One' 9 8 7 6 5 7 4 14 2 9 1 1
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 11 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' $'One' 9 8 7 6 5 7 4 -2 14 2 9 1 1
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 10 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Five' $'Four' $'Two' $'One' $'One' 9 8 7 5 7 4 -2 14 2 9 -1000 1 1 14
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 16 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 14 2 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 0 0 10 11 12 13 14 15 16 -1 -5 20 100000 25 30 100 200 300
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 0 0 10 11 12 17 14 15 16 -1 -5 20 25 30 100 200 300
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 14 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 100 4 4 5 5 6 -10 16 -30 8 9 1 -30 5
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 13 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Two' $'Two' $'One' $'One' 1 2 2 3 100 4 4 5 5 6 -10 16 -30 8 9 1 -30 5
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 10 $'Nine' $'Nine' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' $'One' 9 7 6 5 7 4 -2 14 2 9 1 1
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 1 2 100 4 5 6 101 7 8 9
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 -2 7 8 9
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 10 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'One' $'One' 9 8 7 6 5 7 4 14 9 1 1
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 11 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' $'One' 9 8 7 6 5 7 14 4 14 2 9 1 1 14
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 5 $'Three' $'Three' $'Three' $'Three' $'Three' 3 3 3 3 200 3
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 15 $'Nine' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -10 -20 -30 7 7 9 1
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 100000 20
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 17 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 3 1 1 2 18 14 2 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 7 $'Nine' $'Eight' $'Seven' $'Four' $'Three' $'Two' $'One' 0 1 2 3 4 -3 -4 7 8 9 10
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 14 $'Nine' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -10 -20 -30 -30 7 9 1
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 16 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 2 -10 16 -30 7 8 9 1 -30
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 15 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 2 -10 16 -30 7 8 9 -30
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 5 $'Three' $'Three' $'Three' $'Three' $'Three' 3 3 3 3 200 3 200
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 9 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'One' $'One' 8 7 6 5 7 4 14 9 1 1
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 9 $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 7 8 6
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' 0 1 2 3 4 5 6 3 7 8 9 10
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 8 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 3 3 -1000 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 15 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 -29 2 14 2 3 3 4 4 5 6 -10 16 -30 7 8 9 1 -30 5 16
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 0 0 10 11 12 13 14 15 16 -1 -5 20 25 30 101 200 300
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 12 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Four' $'Four' $'Two' $'One' 9 8 7 6 5 4 4 4 2 9 1 4
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 7 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' 200 8 7 6 5 4 3 2 0
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 17 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Two' $'One' $'One' $'One' 3 1 1 2 18 14 3 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 6 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' 200 8 7 6 5 4 -10 2 0
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 15 $'Nine' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -20 -30 7 7 9 1
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 0 0 10 11 12 13 14 15 16 -1 -5 20 100000 25 30 200 300
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 9 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' $'One' 10 8 7 6 5 4 3 2 1 1
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 8 $'Nine' $'Eight' $'Eight' $'Seven' $'Four' $'Three' $'Two' $'One' 0 1 2 3 4 -3 -4 7 -4 8 9 10 8
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 8 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Two' $'One' 1 2 3 4 18 6 7 8 9
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 16 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'One' $'One' $'One' 3 1 1 2 18 14 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 14 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 100 4 4 5 5 6 -10 16 -30 -5 8 9 1 -30 5
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 14 $'Nine' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -20 -30 7 9 1
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 0 0 10 11 12 14 15 16 -1 -5 21 20 25 30 100 200 300
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 7 $'Nine' $'Eight' $'Eight' $'Seven' $'Four' $'Three' $'Two' 0 21 2 3 4 -3 -4 7 -4 8 9 10 8
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 16 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'One' $'One' 3 1 2 18 14 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5 9
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 11 $'Nine' $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 9 8 7 6 5 4 3 2 9 1 8
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 15 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 6 2 -10 16 -30 7 8 9 1 -30
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 10 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' $'One' 1 2 100 4 5 6 1 101 7 8 9 7
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 10 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 4 2 3 -1000 0 5 6 7 8 9 6
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 17 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'One' $'One' $'One' 3 1 2 18 14 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5 9 1
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'One' 9 8 7 6 5 4 3 -9 1
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 9 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Three' $'Three' $'Two' $'One' 0 1 2 3 3 -3 6 7 8 9 10 7
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 10 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' $'One' 1 2 100 4 5 6 1 101 7 8 -1 9 7
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 10 $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 7 8 4 6
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 12 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Four' $'Four' $'Two' $'One' 9 8 7 6 5 4 4 4 2 18 9 1 4
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 10 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Five' $'Four' $'Two' $'One' $'One' -1 9 8 7 5 7 4 -2 2 9 -1000 1 1 14
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' 100000 25 -1000 4 2 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 200 20
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 11 $'Nine' $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Five' $'Four' $'Two' $'One' $'One' 9 8 7 5 7 4 -2 14 2 9 -1000 1 1 14 8
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 0 -1 -2 -3 -4 -5 -6 -5 -8 -9
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 1 2 200 100 4 5 6 101 7 8 9
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 15 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' 1 1 2 2 3 3 4 -30 4 5 5 6 2 -10 16 -30 7 8 9 -30
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 16 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' 1 1 2 2 3 3 5 4 4 100 5 5 6 2 -10 16 -30 7 8 9 -30
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 14 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'One' $'One' 3 1 2 18 14 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 11 5
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 3 7 5 6 0 11 12 13 14 14 16 17 18 19 100000 20 17
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 0 1 2 3 4 5 -3 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 12 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' 9 8 7 6 5 4 3 2 6 9 1 2
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 9 8 7 6 5 4 3 2 1 4
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 17 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Two' $'One' $'One' $'One' 3 1 1 2 18 14 3 3 4 4 5 5 6 -10 16 -30 7 3 8 9 1 -30 12 5
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 10 $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'One' $'One' 8 7 7 6 5 7 4 14 9 1 1
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 14 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'One' $'One' 3 1 2 18 14 3 4 4 5 6 6 -10 16 -30 7 8 9 1 -30 11 5
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 0 0 30 10 11 12 13 14 15 16 -1 -5 20 25 30 100 200 300
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 14 $'Nine' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -19 -30 7 9 1
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 0 -1 -2 -3 -4 -5 -6 -6 -7 -8 -9
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 17 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 14 2 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5 9
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 9 $'Nine' $'Nine' $'Eight' $'Seven' $'Five' $'Four' $'Two' $'One' $'One' -1 9 8 7 5 17 4 -2 2 9 -1000 1 1 14
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 8 $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' 300 10 8 7 6 6 5 4 3 2
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 13 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Four' $'Four' $'Three' $'Two' $'One' 9 8 3 7 6 5 4 4 4 2 9 1 4
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 13 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Four' $'Four' $'Two' $'Two' $'One' 9 8 7 6 5 4 4 4 2 9 1 4 2
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 13 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Two' $'Two' $'One' $'One' 1 2 2 3 100 4 4 5 5 6 -10 17 -30 8 9 1 -30 5 0
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 16 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'One' $'One' $'One' 3 1 1 2 18 14 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5 16
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 16 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'One' $'One' 3 1 2 14 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5 9
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 10 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 12 5 6 7 8 9 6
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 9 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'One' 9 8 7 6 5 4 3 -9 1 8
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' 0 1 2 3 4 5 6 14 3 7 8 9 10
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 9 $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'Two' 2 10 8 7 6 6 5 4 3 2
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' 2 3 4 5 6 -2 7 8 9 -3
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 10 $'Nine' $'Nine' $'Seven' $'Seven' $'Six' $'Six' $'Four' $'Two' $'One' $'One' 9 6 7 6 -19 7 4 -2 14 2 9 1 1 -2
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 10 $'Nine' $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'One' $'One' 9 8 7 6 5 4 14 9 1 1 8
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 0 -9 -2 -3 -4 -5 -6 -7 -8 -9
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 14 $'Nine' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -20 -30 -30 7 9 1
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 9 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Two' 3 3 3 -1000 3 2 3 3 3 3
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 16 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 3 3 3 4 4 5 6 2 -10 16 -30 7 8 9 1 -30 3
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 10 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Two' $'One' $'One' 12 8 7 6 5 6 4 14 2 9 1 1
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 5 $'Three' $'Three' $'Three' $'Three' $'Three' 3 3 300 3 3 200 3
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 17 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Two' $'One' $'One' $'One' 1 1 3 2 3 3 4 4 5 5 6 -10 5 -30 7 8 9 1 -30 3
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 0 1 2 -9 4 5 6 14 3 7 8 9 10
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 8 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 7 8 10
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 8 $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Two' $'One' $'One' 10 8 7 6 4 3 2 1 1
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 14 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'One' $'One' 3 1 2 18 14 3 4 4 5 6 -1000 6 -10 16 -30 7 8 9 1 -30 11 5
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 0 0 10 11 12 13 14 15 16 -1 -6 -5 20 25 30 101 200 300
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 9 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'One' $'One' 8 7 6 5 7 -7 4 14 9 1 1
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 9 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Four' $'Four' $'One' $'One' 8 7 6 4 7 -7 4 14 9 1 1
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 8 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Two' $'One' 1 2 3 4 -3 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 7 $'Nine' $'Eight' $'Eight' $'Seven' $'Four' $'Three' $'Two' 0 21 2 -4 3 4 -3 -4 7 -4 8 9 10 8
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 11 $'Nine' $'Nine' $'Seven' $'Seven' $'Seven' $'Six' $'Six' $'Four' $'Two' $'One' $'One' 9 6 7 6 -19 7 4 -2 14 2 9 1 1 -2 7
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 9 $'Nine' $'Nine' $'Eight' $'Seven' $'Five' $'Four' $'Two' $'One' $'One' -1 9 8 7 5 4 -2 2 9 -1000 1 1 14
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 10 $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 1 4 5 2 3 -1000 0 5 6 7 8 6
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 15 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'One' $'One' 3 5 1 2 18 14 3 4 4 5 6 6 -10 16 -30 7 8 9 1 11 5
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 12 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Six' $'Four' $'Three' $'Two' $'Two' $'One' 9 8 7 6 16 4 3 2 6 9 1 2 6
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' 0 1 2 3 4 5 6 3 7 8 9 10 0
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 6 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 3 3 300 3 3 200 100000 3
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 7 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' 2 3 4 5 6 7 8 10
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 13 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' 8 8 7 6 5 4 3 2 6 9 1 2 5
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 7 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' 9 8 7 6 5 4 3 -9 -1000
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 1 $'Two' 0 2 10 11 12 13 14 15 16 -1 -6 -5 20 25 30 101 200 300
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Three' $'Two' $'Two' $'One' 100000 25 -1000 2 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 200 20
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 9 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 9 7 6 5 4 3 2 1 4
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 8 $'Four' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 3 3 -1000 3 3 3 4 3
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 0 0 30 10 11 12 13 14 15 16 301 -1 -5 20 25 30 100 200 300 12
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 11 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Five' $'Four' $'Two' $'One' $'One' $'One' 9 8 7 5 7 -3 4 14 2 9 1 1 14 1
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 9 $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'One' 8 7 7 6 5 7 4 14 9 1 0
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 2 100 1 4 5 6 101 7 8 9
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 0 -1 -2 -3 -4 -6 -6 -7 -8 -9 -6
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 10 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Six' $'Three' $'Three' $'Two' $'One' 0 1 2 3 3 -3 6 7 8 9 10 7 6
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 25 -1000 4 2 8 1 9 3 7 5 6 0 11 12 13 14 16 17 18 19 20
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 10 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 0 1 2 3 4 7 5 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 17 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 14 2 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5 2
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 15 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' 1 1 2 2 3 3 4 -30 4 5 5 6 2 -10 16 0 -30 7 8 9 -30
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 0 -1 -2 -5 -6 -5 -1000 -8 -9
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 17 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 3 1 1 2 18 14 2 3 3 4 4 5 5 6 -10 -30 7 8 9 1 -30 5
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 11 $'Nine' $'Eight' $'Seven' $'Seven' $'Five' $'Four' $'Three' $'Two' $'One' $'One' $'One' 9 8 7 5 7 -3 4 14 2 3 1 1 14 1
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 10 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Five' $'Four' $'Two' $'One' $'One' 9 8 7 5 7 4 -2 14 2 9 10 -1000 100 1 14 1
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 16 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' 1 1 2 2 6 3 3 4 -30 4 5 5 6 2 -10 16 -30 7 8 9 -30
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 8 $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Four' $'Three' $'Two' 0 21 2 3 4 -3 -4 7 -4 8 8 9 10 8
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 16 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 2 -10 16 7 8 9 1 -30
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 15 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' 1 1 2 2 3 3 4 -30 4 5 5 6 2 -10 16 0 -30 301 7 8 9 -30
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 15 $'Nine' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -10 -20 -30 7 9 1 4
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 7 $'Nine' $'Eight' $'Eight' $'Seven' $'Four' $'Three' $'Two' 0 21 2 -4 3 4 -3 -4 7 -4 8 9 10 8 21
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 18 $'Nine' $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 14 2 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5 9 8
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 9 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 2 100 1 4 5 9 6 101 7 8 9
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 8 $'Nine' $'Nine' $'Eight' $'Eight' $'Six' $'Five' $'Four' $'Three' 9 8 8 6 5 4 3 -9 -1000 9
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Three' $'Two' $'Two' $'One' 100000 25 15 -1000 2 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 200 20
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 11 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Six' $'Three' $'Three' $'Two' $'Two' $'One' 0 1 2 3 3 6 7 8 9 10 7 6 2
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 0 0 10 -30 12 13 14 15 16 -1 -5 20 100000 25 30 200 300
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 9 $'Nine' $'Nine' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 9 7 6 5 7 4 14 2 9 1
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 10 $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 1 2 100 4 5 6 7 101 7 8 9 7
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 0 0 12 10 11 12 17 14 15 16 -1 -5 20 25 30 100 200 300
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 17 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Three' $'Two' $'One' $'One' 3 1 2 18 14 3 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5 3
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 1 $'Seven' 0 10 7 11 12 13 14 15 16 -1 -5 20 25 30 101 200 200
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 25 -1000 4 2 8 1 9 3 7 5 6 0 11 12 13 14 16 17 18 19 20 100000
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 13 $'Nine' $'Eight' $'Seven' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'One' $'One' -8 1 2 18 14 3 4 4 5 5 -10 16 -30 7 8 9 3 1 -30 11 5
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' 0 1 -9 2 3 4 5 6 3 7 8 9 10
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 7 $'Nine' $'Nine' $'Eight' $'Eight' $'Six' $'Five' $'Four' 9 8 8 6 5 4 -9 -1000 9
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 9 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 8 7 6 5 4 3 2 1 4
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 15 $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Two' $'One' $'One' 1 1 3 2 0 3 3 4 4 5 5 6 -10 5 -30 7 8 -30 3
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 15 $'Nine' $'Eight' $'Six' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 100 4 6 4 5 5 6 -10 16 -30 -5 8 9 1 -30 5
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 10 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Five' $'Four' $'Two' $'One' $'One' 9 8 7 5 7 4 -2 14 2 9 10 -1000 100 1 13 1
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 6 $'Nine' $'Eight' $'Eight' $'Seven' $'Four' $'Two' 0 21 2 11 4 -3 -4 7 -4 8 9 10 8
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' $'One' 9 10 8 7 6 5 4 3 10 2 1 1
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 8 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'One' 8 7 6 5 7 4 14 9 12 1
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 13 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' 5 9 8 7 6 16 4 3 2 6 9 1 2 6
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 17 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 14 2 3 3 4 4 5 5 6 -10 16 -30 7 8 0 9 1 -30 5 9
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 0 0 10 11 12 13 14 15 16 -1 -5 20 25 30 100 200 300 14
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' 0 1 -9 2 3 4 5 6 3 7 8 9 10 -9
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 0 -1 -2 -3 -5 -5 -6 -7 -8
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 0 -9 0 -3 -4 -5 -6 -7 -8 -9
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 16 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 14 2 3 3 4 4 5 6 -10 16 -30 7 8 9 1 -30 5 9
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 12 $'Nine' $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'One' $'One' 5 9 8 7 6 5 4 14 9 1 1 8 8
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 8 $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' 200 8 7 6 5 7 4 3 2 0
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 12 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Two' $'One' $'One' 9 8 7 6 5 7 14 4 14 2 9 1 1 14 6
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 15 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 6 -10 16 -30 7 8 9 1 5
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 0 0 10 11 12 13 14 15 16 -1 -5 20 100000 25 200 300
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 7 $'Nine' $'Seven' $'Seven' $'Six' $'Four' $'Three' $'Two' 2 3 4 -3 6 7 7 9 10
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 8 $'Eight' $'Seven' $'Six' $'Five' $'Three' $'Three' $'Two' $'One' 10 8 7 6 5 3 3 2 1
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 18 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Five' $'Five' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 14 2 3 3 6 4 5 5 -5 6 5 -10 16 -29 -30 7 8 9 1 -30 5 2
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 25 -1000 4 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 20
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 25 -1000 4 2 8 1 9 3 7 5 6 0 -30 12 14 15 16 17 18 20
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 6 $'Nine' $'Seven' $'Six' $'Four' $'Two' $'One' 1 2 4 18 6 7 9
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 1 $'Eight' 0 10 11 12 14 15 16 -1 -5 21 20 25 30 8 100 200 300
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 0 -1 -2 -3 -4 -6 -7 -8 -9 -6
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 14 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Two' $'Two' $'Two' $'One' $'One' 1 1 2 2 3 4 -30 4 5 5 6 2 -10 16 0 -30 301 7 8 9 -30
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 12 $'Nine' $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 9 1 2 3 4 5 6 7 8 9 6 8
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 15 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 -7 4 4 5 6 2 -10 16 -30 7 8 9 1 -30
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 10 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Two' $'One' $'One' $'One' 9 8 13 6 7 -3 4 14 2 9 1 1 14 1 -3
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 10 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Four' $'Four' $'One' $'One' 8 7 6 4 7 -7 4 9 9 1 1
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 11 $'Nine' $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 9 8 7 6 5 7 14 4 14 2 9 1 9 14
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 9 $'Nine' $'Eight' $'Seven' $'Five' $'Four' $'Four' $'Four' $'Two' $'One' 9 8 7 5 4 4 4 2 1
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 10 $'Eight' $'Seven' $'Six' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 7 8 6 6
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 7 $'Four' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 11 3 4 -1000 3 3 3 3 3 -1000
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 0 0 10 11 13 14 15 16 -1 -5 20 25 29 100 200 300 25
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 1 2 100 4 5 6 101 7 8 9 101 101
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 11 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 9 8 8 6 5 4 3 2 1 4 7
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 10 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Three' $'Three' $'Two' $'One' 1 2 3 3 -3 6 7 8 9 10 7 8
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 9 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'One' $'One' 8 7 6 5 7 -7 -1 4 0 -6 14 9 25 1 1
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Two' $'One' 2 100 1 4 5 6 101 7 8 9 4
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 10 $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'One' 8 7 7 6 5 7 4 14 9 1 0 7
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 10 $'Nine' $'Nine' $'Eight' $'Eight' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 25 -1000 4 2 8 1 9 3 8 5 6 0 11 12 13 14 16 17 18 19 20 100000 9
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 8 $'Nine' $'Eight' $'Seven' $'Seven' $'Four' $'Three' $'Two' $'One' 1 2 3 4 18 7 7 8 9
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 17 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -10 16 -30 7 8 9 4 -30 5 -10 2
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 15 $'Nine' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 12 1 1 2 2 3 3 4 4 5 5 6 -10 -20 -30 7 7 9 1
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 7 $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' 200 8 7 6 5 7 4 21 2
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 14 $'Nine' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' 1 2 2 3 3 4 4 5 5 6 -10 -20 -30 7 7 9 1
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 1 $'Eight' 0 10 11 12 15 16 -1 -5 21 20 25 30 8 100 200 300
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 10 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'One' $'One' 9 8 7 6 5 7 -2 14 9 1 1 5
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 11 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Four' $'Two' $'One' $'One' 12 8 7 6 5 6 4 14 2 9 1 1 4
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 16 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 -7 4 4 5 6 2 -10 16 -30 7 8 9 1 -30 3
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 9 $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Five' $'Five' $'Four' $'One' 8 7 7 5 5 7 4 14 9 1 0
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 12 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Five' $'Four' $'Three' $'Two' $'One' $'One' $'One' 9 8 7 5 7 -3 4 14 2 9 1 1 14 1 3
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 14 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Four' $'Three' $'Two' $'Two' $'One' $'One' 4 1 2 2 3 100 4 4 5 5 6 -10 17 -30 8 9 1 -30 5 0
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 10 $'Nine' $'Nine' $'Nine' $'Eight' $'Seven' $'Five' $'Four' $'Two' $'One' $'One' -1 9 8 7 5 17 4 -2 2 9 -1000 1 1 14 9
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 11 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Four' $'Three' $'Three' $'Two' $'One' 1 2 3 3 -3 4 6 7 8 9 10 7 8
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 10 $'Nine' $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 9 7 6 5 4 3 2 1 4 9
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 10 $'Nine' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 9 7 6 5 6 4 3 2 1 4
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 1 $'Two' 0 2 10 11 13 14 15 16 -1 -6 -5 20 25 30 101 200 300
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 16 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Two' $'One' $'One' 3 1 2 18 14 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5 3
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 11 $'Nine' $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Four' $'Four' $'One' $'One' 8 7 6 4 7 -7 4 9 9 1 1 9
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 0 0 30 10 11 12 13 14 15 16 -1 -5 20 25 30 100 200
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'One' 9 8 7 6 5 4 3 1 4
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 10 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 9 8 7 6 5 7 14 4 14 2 -2 1 9 14
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 11 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 7 8 9 6 5
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 14 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' $'One' 1 2 3 4 5 6 7 8 9 6 5 2 6 1
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 8 $'Eight' $'Seven' $'Five' $'Four' $'Four' $'Four' $'Two' $'One' 8 7 5 4 4 4 2 1
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 10 $'Nine' $'Nine' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'Two' $'One' 9 7 6 5 7 4 -2 14 2 9 1 2
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 10 $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 1 4 5 2 3 -1000 5 6 7 8 -19 6
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 6 $'Three' $'Three' $'Three' $'Three' $'Three' $'Two' 3 3 300 3 3 2 3
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 16 $'Nine' $'Nine' $'Eight' $'Seven' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 14 2 3 3 4 4 5 5 13 -10 16 7 8 9 1 -30 5 9 16
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 6 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 3 3 300 3 3 200 3
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 8 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'One' 8 7 6 5 7 -7 4 14 9 1 0
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 9 $'Nine' $'Eight' $'Eight' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 9 8 6 5 4 3 2 8 1
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 17 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 -6 2 14 2 -9 3 3 18 4 4 5 5 6 -10 16 -30 7 8 0 9 1 -30 5 9
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 17 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 14 2 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -9 15 5 2
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 101 17 18 19 20 13
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 0 0 10 11 12 13 14 15 16 -1 20 25 13 30 101 200 300
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 7 $'Eight' $'Seven' $'Six' $'Five' $'Three' $'Two' $'One' 10 8 7 6 5 3 -4 2 1
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 9 $'Nine' $'Eight' $'Eight' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 9 8 5 4 3 2 8 1 4
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 16 $'Nine' $'Eight' $'Six' $'Six' $'Five' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 5 2 3 100 4 6 4 5 5 6 -10 16 -30 -5 8 9 1 -30 5
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 0 -1 -2 -3 18 -4 -5 -6 -6 -7 -8 -9
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 15 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Two' $'Two' $'One' $'One' $'One' $'One' 1 1 2 2 3 100 4 4 5 5 6 -10 1 16 -30 -5 8 9 1 -30 5
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 10 $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 1 4 5 2 3 -1000 5 6 7 8 6
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 8 $'Nine' $'Nine' $'Seven' $'Seven' $'Four' $'Three' $'Two' $'One' 1 2 3 4 18 7 7 9 9
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 9 $'Nine' $'Nine' $'Seven' $'Seven' $'Seven' $'Seven' $'Six' $'One' $'One' 9 7 7 6 7 14 9 1 1 7
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 16 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -10 16 -30 -10 8 9 4 -30 5 -10 2
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 18 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' 1 1 2 2 3 4 3 4 4 5 5 6 -10 16 -30 7 8 9 4 -30 5 -10 2
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 11 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' $'One' 9 10 8 7 6 5 4 3 10 2 1 1 4
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 10 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 6 7 8 9 10
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 0 0 10 11 12 13 14 15 16 -1 -6 -5 20 25 30 200 300
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 15 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'One' $'One' 3 1 2 18 14 3 4 4 5 -30 6 -1000 6 -10 16 -30 7 8 9 1 -30 11 5 5 -30
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 11 $'Nine' $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 9 8 7 6 5 7 14 4 14 2 9 -2 1 9 14
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 7 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' -1 3 3 -1000 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 6 $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 3 3 3 -1000 200 3 3
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 15 $'Nine' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -20 -30 7 7 -20 9 1
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 15 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 3 3 3 4 4 5 6 2 -10 16 -30 7 8 9 1 -30
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 9 $'Nine' $'Eight' $'Seven' $'Five' $'Five' $'Four' $'Four' $'Four' $'One' 9 8 7 5 4 4 4 18 1 5
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' $'One' 1 2 100 4 5 6 1 101 7 8 9 25
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 1 $'Seven' 0 14 10 7 11 12 13 14 15 16 -1 -5 20 25 30 101 200 200
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 8 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'One' 8 7 6 5 7 -7 4 14 9 1 -2
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 14 $'Nine' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' 12 1 2 2 3 3 4 4 5 5 6 -10 -20 -30 7 7 9 1
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 0 0 10 11 13 -1 15 16 -1 -5 20 25 29 100 200 300 25
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 18 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 3 1 1 2 18 14 2 3 3 4 4 5 5 6 -10 -30 7 8 9 1 -30 5 3
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 9 $'Nine' $'Eight' $'Eight' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 9 8 17 6 5 4 3 2 8 1
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 12 $'Nine' $'Nine' $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 9 8 7 6 5 7 14 4 14 2 9 -2 1 9 14 9
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 0 0 10 11 12 13 14 15 16 -1 -6 -5 20 25 30 200 300 -5
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 10 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Four' $'One' $'One' 8 7 6 5 7 -7 4 14 4 9 1 1
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 9 $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'Two' 100 2 10 8 7 6 6 5 4 3 2
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 10 $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Three' $'Two' $'One' 1 2 100 3 5 6 7 101 7 8 9 7
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 1 $'Seven' 0 14 10 7 11 12 13 14 15 16 -1 -5 20 25 30 101 200 200 12 -5
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 16 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 -30 4 5 5 6 2 -10 16 0 -30 1 7 8 9 -30
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 25 -1000 4 14 2 8 -1 1 9 3 7 5 6 0 -30 12 14 15 16 17 18 20
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 19 $'Nine' $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 14 2 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5 9 8 5
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 13 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' 1 1 2 2 3 3 -7 4 4 5 6 2 -10 16 -30 7 8 -1000 -30
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 14 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Four' $'Four' $'Two' $'One' $'One' 9 8 7 6 5 4 4 4 2 9 1 4 5 1
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 9 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Two' $'One' $'One' $'One' 8 13 6 7 -3 4 14 2 9 1 1 14 1 -3
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 10 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 9 8 7 6 5 7 4 14 2 8 1
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 8 $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Four' $'Three' $'Two' 0 21 2 -4 3 4 -3 -4 7 -4 8 9 10 8 8 -4
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 0 0 10 11 12 13 14 15 16 -1 -5 20 100000 25 200 300 15
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 8 $'Nine' $'Eight' $'Eight' $'Seven' $'Four' $'Three' $'Two' $'One' 0 1 2 3 4 -3 -4 7 -4 8 9 10 8 -4
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 11 $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'Two' $'One' 1 2 100 4 5 6 7 101 7 8 9 7 2
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 10 $'Eight' $'Six' $'Six' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 4 6 2 3 -1000 5 6 6 8 -19 6
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 18 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 3 1 1 2 18 14 2 3 3 4 4 5 5 6 -10 -30 7 -30 8 9 1 -30 5 3
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 0 -1 -2 -5 -6 -5 -1000 -8 -9 -8
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 8 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'One' 8 7 7 6 5 18 4 14 9 1 0 14
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 7 $'Eight' $'Seven' $'Six' $'Five' $'Three' $'Three' $'One' 10 8 7 6 5 3 3 1
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' 100000 25 4 2 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 200 20
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 11 $'Nine' $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'One' 9 1 3 4 5 6 7 8 9 6 8
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 0 0 10 11 13 14 16 -5 20 25 29 100 200 300 25
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Three' $'Two' $'Two' $'One' 100000 25 15 -1000 2 2 8 1 9 3 7 5 6 0 11 13 14 15 16 17 18 19 200 20
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 16 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'One' $'One' 3 1 2 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5 9
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 15 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'One' $'One' $'One' 1 1 2 14 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 2 $'Seven' $'Six' 0 14 10 7 11 12 13 14 15 16 -1 -5 20 25 30 101 200 6 12 -5 200
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 10 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 9 1 9 3 7 5 6 0 11 12 13 14 8 16 17 18 19 100000 20
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 0 0 10 -30 12 13 14 15 16 -1 -5 20 100000 25 30 200 300 -30
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 17 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 3 1 1 2 18 14 2 3 3 4 4 5 6 -10 -30 7 -30 8 9 1 -30 5 3
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 15 $'Nine' $'Nine' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'One' $'One' 3 1 2 3 3 4 4 5 5 6 -10 16 -30 7 9 1 -30 5 9
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 8 $'Nine' $'Eight' $'Six' $'Four' $'Two' $'One' $'One' $'One' 8 13 6 17 -3 4 14 2 9 1 1 14 1 -3
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 14 $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'One' $'One' 3 5 1 2 18 14 3 4 4 5 6 6 -10 16 -30 7 8 25 1 11 5
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 9 $'Eight' $'Seven' $'Six' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' 200 8 7 6 5 4 3 2 0 6 6
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 9 $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Four' $'Three' $'Two' $'Two' 0 21 2 -4 3 4 -3 -4 7 -4 8 9 10 8 8 -4 2
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 9 $'Nine' $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Four' $'Three' $'Two' 0 21 2 3 4 -3 -4 7 -4 8 8 9 9 10 8 0
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 10 $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'One' 1 4 5 2 3 -1000 5 6 7 8 -20 20 6
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 14 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'One' $'One' $'One' 29 1 1 14 2 3 3 4 4 5 5 6 -10 16 -30 19 8 9 1 -30 5
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 9 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Four' $'One' $'One' 8 7 6 4 7 -7 9 9 1 1
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 17 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 -30 4 5 5 6 2 -10 16 0 -30 1 7 8 9 -30 7
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 1 $'One' 0 10 11 13 14 15 16 1 -1 -5 20 25 30 101 200 300 101
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 14 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Four' $'Two' $'One' $'One' 9 8 7 6 5 4 4 4 2 9 1 5 5 1
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 12 $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'One' $'One' 8 7 6 5 7 -7 4 14 4 9 1 1 7 5
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 7 $'Eight' $'Seven' $'Six' $'Five' $'Three' $'Three' $'One' 10 8 7 6 5 3 3 1 10
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 13 $'Nine' $'Eight' $'Six' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'One' $'One' 3 1 2 18 14 3 4 4 5 6 -1000 6 -10 16 -30 8 9 1 -30 11 5
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 11 $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Three' $'Three' $'Two' $'Two' $'One' 0 1 2 3 3 7 7 8 9 10 7 6 2
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 101 17 18 19 20 13 11
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 12 $'Nine' $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Four' $'One' $'One' 9 8 7 6 5 4 4 4 1 9 9 1
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 11 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Five' $'Four' $'Two' $'Two' $'One' $'One' 9 8 7 5 7 4 -2 14 2 -1001 1 1 14 8 2
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 14 $'Nine' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 100 4 5 5 6 -10 -20 -30 7 9 1 4
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 9 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Two' $'One' 9 8 7 6 4 3 2 9 1
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 8 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 25 -1000 4 2 300 1 9 3 7 5 6 0 11 12 -6 13 14 16 17 18 19 20
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 8 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 0 1 2 -9 4 5 6 3 7 9 10
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 17 $'Nine' $'Nine' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Three' $'Two' $'One' $'One' 3 1 2 3 3 3 4 4 5 5 6 -10 16 -30 7 9 1 -30 5 9 3
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 8 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Three' $'Three' $'Two' 0 2 3 3 -3 6 7 8 9 10 13 7
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 4 $'Three' $'Three' $'Three' $'Three' 3 3 3 3 200
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' 0 -9 2 3 4 5 6 3 7 8 9 10
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 8 $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Four' $'Three' $'Two' 0 21 2 3 4 -3 -4 7 -4 8 8 9 10 8 0
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' 100000 24 -1000 4 2 2 8 1 9 3 7 5 6 0 11 12 199 13 14 15 16 17 18 19 200 20
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 0 -1 -2 -3 25 -4 -6 -7 -8 -9 -6
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 4 $'Three' $'Three' $'Three' $'Three' 3 3 3 3 200 -1000 200
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 10 $'Nine' $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'One' 9 1 3 4 5 7 8 9 6 8
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 25 -1000 4 2 8 1 9 3 7 5 6 12 13 14 15 16 17 18 19 20
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 16 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 -7 4 4 5 6 2 -10 16 -30 7 8 9 1 -30 3 -10
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 16 $'Nine' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 -7 4 4 12 5 6 2 -10 16 -30 7 7 9 1 -30 3 -10
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 14 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' $'One' 1 2 3 4 5 6 7 8 9 6 5 -1 2 6 1
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 10 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'One' $'One' 9 8 7 1 6 5 4 3 -9 1 8
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 7 $'Nine' $'Seven' $'Six' $'Five' $'Three' $'Three' $'One' 10 9 7 6 5 3 3 1 11 24 10
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 17 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 14 2 3 3 4 4 5 5 6 -10 16 -30 7 8 -3 9 1 -9 15 5 2
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 17 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Two' $'One' $'One' $'One' 3 1 1 2 18 14 3 3 4 4 5 5 6 -10 16 -30 7 3 8 9 1 -30 12 7 15
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' 0 1 -9 2 3 4 5 6 3 7 8 9 17 10 -9
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 9 $'Nine' $'Nine' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'One' $'One' 9 7 6 5 7 -2 14 9 1 1 5 14
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 15 $'Nine' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -20 -30 7 9 1 1
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 8 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Two' $'One' 1 2 3 4 18 6 7 8 9 18
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 11 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Five' $'Four' $'Two' $'One' $'One' 9 -7 8 7 5 7 4 -2 14 2 9 10 -1000 100 1 13 1 7 -2
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' 100000 25 4 2 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 200
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 6 $'Nine' $'Eight' $'Eight' $'Seven' $'Three' $'Two' 0 21 2 3 -3 -4 7 -4 8 9 10 8
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 10 $'Nine' $'Nine' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'Two' $'One' 9 7 6 5 7 4 -2 14 2 9 20 1 2
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 0 0 10 11 0 13 14 15 16 -1 -5 20 25 100 200 300 14
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 17 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 3 1 1 2 18 24 2 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 8 $'Nine' $'Eight' $'Eight' $'Seven' $'Four' $'Three' $'Two' $'One' 0 1 2 3 4 -4 7 -4 8 9 10 8
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 11 $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Three' $'Three' $'Two' $'Two' $'One' 1 -30 2 3 3 -10 6 7 8 2 9 10 7 7
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 11 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Six' $'Four' $'Two' $'One' $'One' 9 6 7 6 -19 8 4 -2 14 2 9 1 1 -2 7
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 7 $'Nine' $'Eight' $'Seven' $'Seven' $'Four' $'Three' $'Two' 7 0 21 2 -4 3 4 -3 -4 7 -4 8 9 10 21
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 10 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Five' $'Four' $'Two' $'One' $'One' -1 9 8 13 7 5 7 4 -2 2 9 -1000 1 1 14
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 8 $'Eight' $'Seven' $'Five' $'Four' $'Four' $'Four' $'Two' $'One' -10 8 7 5 4 4 4 2 -4 1
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 9 $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Seven' $'Four' $'Three' $'Two' 0 21 2 3 7 4 -3 -4 7 -4 8 8 9 10 8
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 9 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Three' $'Three' $'Three' $'Two' 0 2 3 3 -3 6 7 8 9 10 13 7 3
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 10 $'Nine' $'Nine' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'Two' $'One' 9 7 6 5 7 4 -2 -10 14 2 9 20 1 2
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 8 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 0 2 100 4 5 6 1 101 7 8 9 25
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 11 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Five' $'Four' $'Two' $'One' $'One' 9 8 7 5 7 4 -2 14 2 9 10 -1000 100 1 13 1 7
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 9 $'Nine' $'Eight' $'Eight' $'Eight' $'Seven' $'Seven' $'Four' $'Three' $'Two' 0 21 7 2 -4 3 4 -3 -4 7 -4 8 9 10 8 8 -4
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 0 -1 -2 -3 18 -4 -5 -6 -6 -7 -6 -8 -9
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 1 $'Eight' 0 10 11 12 14 15 16 -1 -5 21 20 25 11 30 8 100 200 300 300
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 11 $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Three' $'Two' $'One' 1 2 100 3 5 6 7 101 7 7 8 9 7 100
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 11 $'Eight' $'Six' $'Six' $'Six' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 4 6 2 3 -1000 5 6 6 8 6 -19 6
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 19 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' $'One' 3 1 1 2 18 14 3 0 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -30 5 2 1
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 6 $'Nine' $'Six' $'Five' $'Three' $'Three' $'One' 10 9 15 6 5 3 3 1 11 24 10
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 0 0 10 11 13 -1 15 16 -1 -5 20 25 29 100 200 300 25 0
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 9 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 2 100 4 5 6 1 101 7 8 -1 9 7
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 10 $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 7 8 6 4
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 12 $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Three' $'Two' $'One' 1 2 100 3 5 6 7 101 7 7 8 9 7 100 7
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 16 $'Nine' $'Eight' $'Six' $'Six' $'Five' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 100 4 6 4 5 5 6 -10 5 16 -30 -5 8 9 1 -30 5
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 16 $'Nine' $'Eight' $'Six' $'Six' $'Five' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 100 4 6 4 5 5 6 -10 5 0 16 -30 -5 8 9 1 -30 5
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 14 $'Nine' $'Eight' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 2 -10 16 0 -30 8 9 -30
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 14 $'Nine' $'Eight' $'Six' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'One' $'One' 3 1 2 18 14 3 4 4 5 -30 6 -1000 6 -10 16 -30 10 8 9 1 -30 11 5 5 -30
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 8 $'Four' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' 3 3 3 -1000 3 3 4 3 3
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 11 $'Nine' $'Nine' $'Eight' $'Eight' $'Eight' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 9 8 8 6 5 4 3 2 9 1 8
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 11 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Three' $'Three' $'Two' $'Two' $'One' 100000 25 15 -1000 2 2 8 1 6 9 3 7 5 6 0 11 12 13 14 15 3 16 17 18 19 200 20
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 1 $'One' 0 10 11 13 14 15 16 1 -1 -5 20 25 30 101 200 300 101 11 -5
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 11 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' 9 8 7 6 5 4 3 2 9 1 3
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 13 $'Nine' $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Four' $'One' $'One' 9 8 7 6 5 4 4 4 1 9 9 1 5
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 5 $'Nine' $'Seven' $'Four' $'Two' $'One' 1 2 4 18 0 7 9
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 10 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 9 8 7 6 5 7 14 4 14 2 -2 1 9 14 14
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 9 $'Nine' $'Eight' $'Seven' $'Seven' $'Four' $'Two' $'One' $'One' $'One' 8 13 7 7 -3 4 14 2 9 1 1 14 1 -3
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 17 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 -7 4 4 5 6 2 -10 16 -30 7 8 9 1 -30 3 8
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 10 $'Nine' $'Nine' $'Eight' $'Eight' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 25 -1000 4 2 8 1 9 3 8 5 6 0 11 26 12 13 14 16 17 18 19 20 100000 9
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 16 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Four' $'Three' $'Three' $'Two' $'One' $'One' $'One' 1 1 2 14 3 3 4 4 5 5 6 -10 16 -30 7 8 9 1 -29 5 4
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Three' $'Two' $'Two' $'One' 100000 25 15 -1000 2 2 8 1 9 3 7 5 6 0 13 14 15 16 17 18 19 200 20
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 1 $'Two' 0 2 10 11 13 14 15 -5 16 -1 -6 -5 20 25 30 101 200 300
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 6 $'Seven' $'Seven' $'Six' $'Five' $'Two' $'Two' 200 301 7 6 5 7 2 2 0
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 15 $'Nine' $'Seven' $'Five' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Two' $'Two' $'One' $'One' $'One' $'One' 1 1 2 2 21 3 5 4 4 5 5 -20 -30 7 9 1 1 5
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 9 $'Nine' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Four' $'Two' $'One' 9 7 6 5 6 4 2 1 4
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 11 $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Four' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 7 4 8 4 6
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 11 $'Nine' $'Eight' $'Seven' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' $'One' $'One' 9 8 7 5 26 -3 4 3 14 2 3 1 1 14 1
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 16 $'Nine' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 0 5 6 -10 -20 -30 7 7 9 1 4
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 11 $'Nine' $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Five' $'Four' $'Two' $'One' $'One' 9 8 7 5 7 4 -2 14 2 9 10 -1000 100 1 14 1 8
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 10 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 25 -1000 4 2 8 1 9 3 7 5 6 9 0 11 12 13 14 15 16 17 18 19 20
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 13 $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Seven' $'Seven' $'Six' $'Three' $'Three' $'Two' $'Two' $'One' 1 -30 2 3 3 -10 6 7 8 7 2 7 9 10 7 7
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 11 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Two' $'One' 9 8 7 6 5 4 -2 4 2 18 9 1 5
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 8 $'Nine' $'Eight' $'Eight' $'Seven' $'Seven' $'Four' $'Three' $'One' 0 1 7 3 4 -3 17 -4 7 -4 8 9 10 8
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 11 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' 100000 24 -1000 4 2 2 8 1 9 3 7 5 6 0 11 12 199 13 14 15 16 17 18 19 200 20 5
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 9 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 25 -1000 -10 4 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 19 20
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 9 $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 1 2 3 4 5 6 7 8 10 4
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 10 $'Eight' $'Seven' $'Seven' $'Five' $'Four' $'Three' $'Two' $'One' $'One' $'One' 8 7 5 7 -3 4 14 2 3 1 1 14 1
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 14 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' 1 1 2 2 3 3 4 -30 4 5 6 2 -10 16 0 -30 7 8 9 -30
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 8 $'Nine' $'Nine' $'Nine' $'Eight' $'Seven' $'Four' $'Two' $'One' -1 9 8 7 -6 17 4 -2 2 9 -1000 1 14 9
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 14 $'Nine' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -20 -30 7 -20 9 1
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' 1 -9 2 3 4 5 6 3 7 8 9 17 10 -9
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 10 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' 100000 25 -1000 4 2 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 29 200 -1 20
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 9 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' 100000 -1000 4 2 8 9 3 7 5 6 0 11 12 13 14 15 16 101 17 18 19 20 13 11 6
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 9 $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 1 2 3 4 6 5 6 7 8 10
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 11 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'Two' $'Two' $'One' 100000 25 -1000 4 2 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 17 18 29 200 -1 20 2
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 8 $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' 8 7 6 5 7 4 3 2 0
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 13 $'Nine' $'Eight' $'Six' $'Six' $'Six' $'Five' $'Five' $'Four' $'Three' $'Two' $'Two' $'One' $'One' 1 2 3 4 5 6 15 8 9 6 5 2 6 1
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 16 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 3 1 1 2 18 14 2 3 4 4 5 6 -10 -30 7 -30 8 9 1 -30 5 3
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 15 $'Nine' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 2 -10 16 7 9 1 -30
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 8 $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' $'One' 10 7 6 5 4 3 2 1 1
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 12 $'Nine' $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'One' $'One' 9 8 7 6 5 7 4 7 14 9 1 1 9
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 11 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 9 8 7 7 6 5 7 14 4 14 2 -2 1 9 14 14
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 10 $'Nine' $'Nine' $'Eight' $'Eight' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 25 -1000 4 2 8 1 9 3 8 5 6 0 11 26 12 13 14 16 17 19 20 100000 9
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 14 $'Nine' $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Four' $'Four' $'One' $'One' 9 8 7 6 5 4 4 4 1 9 9 1 5 4
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 7 $'Nine' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' 200 9 7 6 5 4 3 2 0
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 10 $'Nine' $'Eight' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Three' $'Two' $'One' 100000 -1000 4 2 8 1 9 3 7 5 6 0 11 12 13 14 15 16 101 17 18 19 20 13 11 8
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 18 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' $'One' 3 1 1 2 18 14 2 3 3 4 4 5 5 6 -10 -30 7 8 9 1 -30 5 1
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 9 $'Nine' $'Eight' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Three' $'One' 1 3 4 12 5 6 7 8 9 6
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 11 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Five' $'Four' $'Two' $'One' $'One' 9 8 7 5 7 4 -2 14 2 9 10 -1000 100 1 13 1 7 -2
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 12 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' 100000 24 -1000 4 2 2 8 1 9 3 7 5 6 0 11 12 199 13 14 15 16 17 18 19 200 20 5 3 18
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 15 $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'Two' $'One' $'One' 1 1 2 2 3 3 4 -30 4 5 6 2 -10 16 0 -30 7 8 9 -30 9
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 11 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'Two' $'One' 9 8 7 7 6 5 7 14 4 14 2 -2 1 9 14 14 14
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 9 $'Four' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Three' $'Two' 3 3 3 -1000 3 3 4 2 3 -1000 3
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 18 $'Nine' $'Nine' $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 14 2 3 3 4 4 5 5 6 -10 16 -30 7 8 0 9 1 -30 5 9 9
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 8 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'One' 8 7 6 5 7 -7 4 14 9 0 1 -7
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 0 -1 -2 -4 -5 -6 -5 -8 -9
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 3 $'Seven' $'Six' $'Six' 0 14 10 7 11 12 13 14 15 16 -1 -5 20 6 30 101 200 6 12 -5 200 14 200
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 10 $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Four' $'One' $'One' $'One' 8 7 6 4 7 -7 9 1 9 1 1
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 11 $'Nine' $'Eight' $'Seven' $'Seven' $'Seven' $'Six' $'Six' $'Five' $'Four' $'Two' $'One' 1 2 100 4 5 6 7 101 7 8 6 9 7
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 0 0 10 11 13 14 16 -5 20 25 0 100 200 300 25
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 8 $'Nine' $'Eight' $'Seven' $'Six' $'Four' $'Three' $'Two' $'One' 100000 25 -1000 4 2 8 1 9 3 7 6 12 13 14 15 16 17 18 19 20
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 12 $'Nine' $'Nine' $'Nine' $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Four' $'Four' $'One' $'One' 8 7 6 4 7 -7 4 9 9 1 1 9 9
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 8 $'Nine' $'Eight' $'Seven' $'Seven' $'Six' $'Five' $'Four' $'One' 8 7 6 5 7 -7 29 4 14 9 0 1 -7
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 12 $'Eight' $'Six' $'Six' $'Six' $'Six' $'Six' $'Five' $'Four' $'Three' $'Three' $'Two' $'One' 1 4 6 2 3 -1000 5 6 6 8 6 -19 6 3
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 10 $'Nine' $'Eight' $'Eight' $'Six' $'Five' $'Four' $'Four' $'Three' $'Two' $'One' 100000 25 -1000 25 4 2 8 1 9 3 5 6 0 11 12 13 14 16 17 18 19 20 100000 8 4
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 14 $'Nine' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 2 3 3 4 4 5 5 6 -20 -30 -29 7 9 1
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 0 0 10 -30 12 13 14 15 16 -1 20 100000 25 30 200 300
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 12 $'Nine' $'Nine' $'Seven' $'Seven' $'Seven' $'Six' $'Six' $'Four' $'Four' $'Two' $'One' $'One' 9 6 7 6 -19 7 4 -3 14 2 9 1 1 -2 7 4
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 15 $'Nine' $'Seven' $'Seven' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' 12 1 2 2 3 3 4 4 5 5 6 -10 -20 -30 7 7 9 1 7
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 15 $'Nine' $'Eight' $'Seven' $'Six' $'Five' $'Five' $'Four' $'Four' $'Three' $'Three' $'Two' $'Two' $'One' $'One' $'One' 1 1 2 14 2 3 3 4 4 5 16 6 -10 16 -30 7 8 1 -30 5 9
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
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
