source ./solution.sh

# check CASE EXPECTED NUMBERS
check() {
  local c=$1; shift
  local expected=$1; shift
  local got status
  got=$(sort_numbers "$@")
  status=$?
  if (( status != 0 )); then
    printf 'case %s: exit status %d, got %q, expected %q\n' "$c" "$status" "$got" "$expected" >&2
    exit 1
  fi
  if [[ $got != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected" >&2
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'' $''
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'three' $'three'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'three five nine' $'three five nine'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'zero four five seven eight nine' $'five zero four seven nine eight'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'zero one two three four five six' $'six five four three two one zero'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'two four eight' $'four eight two'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'nine' $'nine'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'one two four six nine' $'one six two four nine'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'zero two five seven eight' $'two seven eight zero five'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'zero nine' $'nine zero'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'one three seven' $'seven three one'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'two two three three four five six' $'two two three three four five six'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'zero one two four five six seven eight' $'zero five four one seven eight two six'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'zero one two three four five six seven eight nine' $'nine eight seven six five four three two one zero'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'zero two four five six nine' $'two zero nine four five six'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'zero one four five six seven eight nine' $'nine eight seven six five four one zero'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'zero two nine' $'two zero nine'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'four eight' $'four eight'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'zero one four five seven' $'zero five four one seven'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'six' $'six'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'two two four five six' $'two two four five six'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'zero one four five' $'zero five four one'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'zero five seven' $'zero five seven'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'two four' $'four two'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'four' $'four'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'two six' $'two six'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'two two five six' $'two two five six'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'seven' $'seven'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'zero zero one two four four five five six seven eight' $'zero five four zero five four one seven eight two six'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'zero one two five six seven eight' $'zero five one seven eight two six'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'two four four eight' $'four four eight two'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'three seven' $'seven three'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'zero one two three four five seven eight nine' $'nine eight seven five four three two one zero'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'two four five six' $'two four five six'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'zero one four' $'zero four one'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'zero two six seven eight' $'zero seven eight two six'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'zero two five six eight' $'zero five eight two six'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'zero' $'zero'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'one six' $'one six'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'six nine' $'nine six'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'two five seven eight' $'two seven eight five'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'two' $'two'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'two three three four five six' $'two three three four five six'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'zero four five seven' $'zero five four seven'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'zero one seven eight nine' $'nine eight seven one zero'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'four five six' $'four five six'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'two nine' $'two nine'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'two two three' $'two two three'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'zero one two five six seven eight nine' $'nine eight seven six five two one zero'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'zero five six' $'zero five six'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'zero five' $'zero five'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'zero two five six' $'zero five two six'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'zero zero one two four four five six seven eight' $'zero five four zero four one seven eight two six'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'two two three four eight' $'four eight two two three'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'one two four five six seven eight' $'five four one seven eight two six'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'zero one two five six seven nine' $'nine seven six five two one zero'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'zero six seven eight nine' $'nine eight seven six zero'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'zero one two two five six seven nine' $'two nine seven six five two one zero'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'two four six' $'two four six'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'zero one nine' $'nine one zero'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'four six' $'four six'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'zero four five' $'zero five four'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'zero two six' $'zero two six'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'zero one five' $'zero five one'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'zero one two five six nine' $'nine six five two one zero'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'zero one two four five six seven eight nine' $'two nine eight seven six five four one zero'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'zero one four seven' $'zero four one seven'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'zero zero one two four four nine' $'two zero nine four zero four one'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'zero one five six' $'one zero five six'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'zero two five six seven nine' $'nine seven six five two zero'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'zero zero one one two four five six seven eight nine' $'two nine eight seven six five four one zero one zero'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'zero one two two two five five six six seven nine' $'two nine seven six five two one zero five two six'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'one' $'one'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'one two three four five seven eight nine' $'nine eight seven five four three two one'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'two seven' $'two seven'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'six seven eight nine' $'nine eight seven six'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'zero one five six seven' $'zero five one seven six'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'zero one one two four five six seven eight nine' $'nine one zero five four one seven eight two six'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'zero two' $'zero two'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'zero one two four four' $'two four zero four one'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'zero zero one four four five five seven' $'zero five four zero five four one seven'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'two two four five' $'two two four five'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'zero one two six seven eight' $'zero one seven eight two six'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'two six nine' $'nine two six'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'zero one one four five six nine' $'nine one zero five four one six'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'zero two two four five five six seven eight' $'two two seven eight zero five four five six'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'zero two four four' $'two four zero four'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'zero two six' $'two zero six'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'two three' $'two three'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'zero one two two four five five six six seven nine' $'two nine seven six five two one zero four five six'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'zero one two three three four five five six six nine' $'nine six five two three three four five six one zero'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'zero one eight nine' $'nine eight one zero'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'two four' $'two four'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'zero one two four four five six seven eight nine' $'four two nine eight seven six five four one zero'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'two two' $'two two'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'one two five six seven nine' $'nine seven six five two one'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'one two six nine' $'one six two nine'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'zero one four five six seven eight' $'zero five four one seven eight six'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'four six seven nine' $'nine seven four six'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'five six' $'five six'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'zero one two four nine' $'two zero nine four one'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'zero one two four five six eight' $'zero five four one eight two six'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'zero one one four five nine' $'nine one zero five four one'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'one two three four five six seven eight nine' $'one two three four five six seven eight nine'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'one two three four five six seven eight nine' $'nine eight seven six five four three two one'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'zero one two three four five six seven eight nine' $'five seven eight six nine four zero two one three'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'zero one two three four five six seven eight nine' $'four six nine eight seven one five zero two three'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'zero one two three four five six seven eight nine' $'seven one zero five two four eight six nine three'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'zero one two three four five six seven eight nine' $'zero one two three four five six seven eight nine'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'zero one two three four five six seven eight nine' $'two four six eight zero one three five seven nine'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'zero one two three four five six seven eight nine' $'nine seven five three one eight six four two zero'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'zero one two three four five six seven eight nine' $'one zero three four two six five seven eight nine'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'zero one two three four five six seven eight nine' $'seven five zero four nine eight two six one three'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'five' $'five'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'eight' $'eight'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'zero two three four five six eight nine' $'four six nine eight five zero two three'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'one two three three' $'one two three three'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'one two two three four five six seven seven eight nine nine' $'two nine eight seven six five four three two one seven nine'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'zero one two five six seven eight nine' $'zero one two five six seven eight nine'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'zero one one two two three three four five five six seven eight nine' $'five four six nine eight seven one five zero two three two one three'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'one two four five six seven eight nine' $'nine eight seven six five four two one'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'one one two four' $'one two one four'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'one one one one one' $'one one one one one'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'one two' $'one two'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'zero two two four four six nine' $'four four two six nine two zero'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'one two two three five six seven eight nine' $'nine eight seven six five two three two one'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'one two seven eight nine' $'nine eight seven two one'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'zero one three nine' $'one zero three nine'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'eight nine' $'nine eight'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'zero one three five seven' $'seven one zero five three'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'zero two three' $'zero two three'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
echo OK
