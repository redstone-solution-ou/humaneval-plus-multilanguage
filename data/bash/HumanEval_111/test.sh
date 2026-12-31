source ./solution.sh

# check CASE TEXT [LETTER COUNT]...
check() {
  local c=$1; shift
  local text=$1; shift
  local got status want=''
  got=$(histogram "$text")
  status=$?
  if (( $# > 0 )); then
    want=$(printf '%s %s\n' "$@" | LC_ALL=C sort)
  fi
  got=$(printf '%s\n' "$got" | LC_ALL=C sort)
  if (( status != 0 )); then
    printf 'case %s: exit status %s, got %q, expected %q\n' "$c" "$status" "$got" "$want"
    exit 1
  fi
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: got %q, expected %q (sorted lines)\n' "$c" "$got" "$want"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'a b b a' $'a' 2 $'b' 2
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'a b c a b' $'a' 2 $'b' 2
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'a b c d g' $'a' 1 $'b' 1 $'c' 1 $'d' 1 $'g' 1
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'r t g' $'r' 1 $'t' 1 $'g' 1
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'b b b b a' $'b' 4
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $''
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'a' $'a' 1
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'x y z x y z x' $'x' 3
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'c a r s' $'c' 1 $'a' 1 $'r' 1 $'s' 1
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'h e l l o' $'l' 2
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'a b b b b b' $'b' 5
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'p u z z l e' $'z' 2
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'a a a a a a a b b b b b b b' $'a' 7 $'b' 7
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'c c c c b b b a a a' $'c' 4
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'p p p r r r' $'p' 3 $'r' 3
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'a b c d e f g' $'a' 1 $'b' 1 $'c' 1 $'d' 1 $'e' 1 $'f' 1 $'g' 1
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'h i j j k l m m m n o o o o p' $'o' 4
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'a b b  b b b' $'b' 5
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'h i j j k l m m m p' $'m' 3
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'a a a a a a a b b b b b b' $'a' 7
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'a b h i j j k l m m m n o o o o p' $'o' 4
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'h i j j k l m m m n o o o o  p' $'o' 4
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'a b b  b b  b' $'b' 5
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'h i j j  k l m m m n o o o o  p' $'o' 4
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'a b c  d e f g' $'a' 1 $'b' 1 $'c' 1 $'d' 1 $'e' 1 $'f' 1 $'g' 1
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'p  l  e' $'p' 1 $'l' 1 $'e' 1
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'h i j j   k l  m m m n o o o o  p' $'o' 4
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'p u z l e' $'p' 1 $'u' 1 $'z' 1 $'l' 1 $'e' 1
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $' p p p r r r' $'p' 3 $'r' 3
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $' p p p  r r r' $'p' 3 $'r' 3
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'a a a a a a a b b  b b b b' $'a' 7
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'p l  e' $'p' 1 $'l' 1 $'e' 1
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'h i j j   k l  m  o o  p' $'j' 2 $'o' 2
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $' p r' $'p' 1 $'r' 1
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'a b b b b b  b' $'b' 6
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $' p ' $'p' 1
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'a b c  d  e f g' $'a' 1 $'b' 1 $'c' 1 $'d' 1 $'e' 1 $'f' 1 $'g' 1
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'a b b b b' $'b' 4
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'h i j m m m p' $'m' 3
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'h i j j   k l  m  p' $'j' 2
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'h  i j j   k l  m  o o  ' $'j' 2 $'o' 2
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'h i j j    k l  m   p' $'j' 2
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'a a a a a a a b b  b' $'a' 7
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'a b b  b b   b' $'b' 5
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $' p  ' $'p' 1
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'  p p r r r' $'r' 3
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'h  i j j   k l  m  o  ' $'j' 2
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'h i j j k l m m m n  o o o o  p' $'o' 4
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'h  i j j k l  m  o  ' $'j' 2
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'h i j j   k l  m  o p' $'j' 2
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'x y z x y  z x' $'x' 3
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $' p h  i j j k l  m  o  ' $'j' 2
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'h  i j j   k l  m  o   ' $'j' 2
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'a b c  e f g' $'a' 1 $'b' 1 $'c' 1 $'e' 1 $'f' 1 $'g' 1
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'c c c c b b b a  a a' $'c' 4
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'p u z z  l e' $'z' 2
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'h i j j k l m m m n o  o o o  p' $'o' 4
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'a b c d e  p  f g' $'a' 1 $'b' 1 $'c' 1 $'d' 1 $'e' 1 $'p' 1 $'f' 1 $'g' 1
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'a b h i j j m m m n o o o o p' $'o' 4
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'x y z x y  z x ' $'x' 3
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'h i j j k l m m m n o o p' $'m' 3
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'a b  b b b b' $'b' 5
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'h   i j j   k l  m  o   ' $'j' 2
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'p  l h i j j k l m m m p e' $'m' 3
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'a b b  b b b  b' $'b' 6
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'h e' $'h' 1 $'e' 1
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'h i j j k l m m m n o  o o   p' $'m' 3 $'o' 3
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'p  l h i j j k l m  e' $'l' 2 $'j' 2
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $' p p p r r r p ' $'p' 4
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'  p p  r r r' $'r' 3
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'a b c h  i j j k l  m  o  d e  p  f g' $'j' 2
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'p u z z  e' $'z' 2
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'p  u z z  e' $'z' 2
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'p u z z  l  e' $'z' 2
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'  p  ' $'p' 1
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'  s' $'s' 1
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'h i j j k  h i j j   k l  m  o o  p p p p r r r m m n o o o o  p' $'o' 6
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'h  i j m m m p' $'m' 3
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'p  l h i j j k  l m  e' $'l' 2 $'j' 2
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'  p p r h i j j k l m m m n  o o o o  p r' $'o' 4
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $' p' $'p' 1
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $' a b b  b b   b' $'b' 5
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $' a b b  b b    b' $'b' 5
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $' a  b b  b b   b' $'b' 5
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'h  i j  p p r r r j   k l  m' $'r' 3
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'c c c c b b a a' $'c' 4
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $' p p p r  r r' $'p' 3 $'r' 3
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $' r' $'r' 1
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'a b b  b' $'b' 3
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'h  i  j m m m' $'m' 3
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'h  i j j k l   m  o  ' $'j' 2
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'h i j j k  h i j j   k l  m  o o  p p p p r r r m m n  o o o o  p' $'o' 6
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'a a a a a a a b b b  b' $'a' 7
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'  p p p  r r r ' $'p' 3 $'r' 3
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'p  l  h i j j k l m  e' $'l' 2 $'j' 2
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'p  p p r h i j j  p p p r r r p k l m m m n  o o o o  p r  u z z  e' $'p' 8
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'a  b c d e f g' $'a' 1 $'b' 1 $'c' 1 $'d' 1 $'e' 1 $'f' 1 $'g' 1
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'  p' $'p' 1
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'   p  ' $'p' 1
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'a a p h  i j j k l  m  o   a a a a a b b b b b b' $'a' 7
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'a  a a a a a a b b  b b b b' $'a' 7
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'  p   p ' $'p' 2
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'p   l  e' $'p' 1 $'l' 1 $'e' 1
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'h  i p p r h  i j j   k l  m  o o   r r j   k l  m' $'r' 3 $'j' 3
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'c a a a a b b d d d d f f f g h i' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'p p q q q r r r s s s t t t u u u v v w w x x y y z z' $'q' 3 $'r' 3 $'s' 3 $'t' 3 $'u' 3
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y y y y y z z z z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6 $'u' 6 $'v' 6 $'w' 6 $'x' 6
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'l m m m m m m m m n n n n n n n n n n n n n n o o p p q q r r s' $'n' 14
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'     a a a a b b d d d d f f f g h i  ' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'x y z x y z x y z x y z x y z x y z x y z x y z x' $'x' 9
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g' $'a' 3 $'b' 3 $'c' 3 $'d' 3 $'e' 3 $'f' 3 $'g' 3
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w' $'t' 8
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'    x      a b c d e f   a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'s' 7
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'h' $'h' 1
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'l' $'l' 1
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w' $'t' 8
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'d' $'d' 1
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'u' $'u' 1
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'b' $'b' 1
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'p' $'p' 1
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'z' $'z' 1
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n o p q r r r s s      a a a a b b d d d d f f f g h i  s s s s s t t t t t t t t u v w' $'d' 8 $'t' 8
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'g' $'g' 1
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t t u v w' $'t' 8
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'s' $'s' 1
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t t u v  w' $'t' 8
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'c' $'c' 1
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t t  t t u v w' $'t' 8
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'n' $'n' 1
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'v' $'v' 1
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'x y z x y z  x y z x y z x y z x y z x y z x y z x' $'x' 9
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'f' $'f' 1
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y     a a a a b b d d d d f f f g h i   y y y y z z z z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6 $'u' 6 $'v' 6 $'w' 6 $'x' 6
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'i' $'i' 1
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v  w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'    x      a b c d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'s' 7
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'t' $'t' 1
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'    a b   k k l l t t t t t t u v w x y z' $'t' 6
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'o' $'o' 1
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'x y a a a b b d d d d f f f g h i i i i i  j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w' $'t' 8
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'m' $'m' 1
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6 $'u' 6 $'v' 6 $'w' 6
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'x y z x y z  x y z x y z x y z x y z x y z x y z  x' $'x' 9
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'     a b   k k l l t t t t t t u v w x y z' $'t' 6
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'w' $'w' 1
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t     x      a b c d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w' $'s' 14
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'x' $'x' 1
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'r' $'r' 1
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'j' $'j' 1
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'    a b        c d e f   a g g h h h i j a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g m n o p q r r r s s s s s s s t t t t t t t t u v w x y z' $'t' 10
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v s x x x x y     a a a a b b d d d d f f f g h i   y y y y z z z z z' $'s' 7
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'    a b        c d e f   a g g h  h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'e' $'e' 1
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'x y a a a b b d d d d f f f g h i i i i i  j j j  j k k k k  l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w' $'t' 8
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'l     a a a a b b d d d d f f f g h i  ' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'x y z x y z  x y z x y z x y z z x y z x y z x' $'x' 8 $'z' 8
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'    x      a b c d e f   a g   g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'s' 7
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'x y a a  a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t     x      a b c d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w' $'s' 14
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'  l  a b   k k l l t t t t t t u v w x y z' $'t' 6
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'s' 13
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'x y z x y z x y z x y z x y  z x y z x y z x  y z x' $'x' 9
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'     a b        c d e f   a g g h  h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y z   x      a b c d e f   a g   g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'s' 14
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'x y z x y z  x y x y z x' $'x' 5
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t' $'s' 13
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'    x      a b c d e f   a g   g h h h h i j j j k k k k l l l l m n o p q r r r  s s s s s s s t t t t t' $'s' 7
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'l m m m m m m m m n n n n n n n n n n n n n  p p q q r r s' $'n' 13
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'     a b    s s s s s t t t t t t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t   x      a b c d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w' $'s' 14
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'x y z x y z x y z l     a a a a b b d d d d f f f g h i  x y z x y z x y z x y z x y z x' $'x' 9
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'k' $'k' 1
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'    x      a b c d e f   a g g h h h h i    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'s' 14
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'l     a a a a b b d  d d d f f f g h i  ' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x  z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6 $'u' 6 $'v' 6 $'w' 6
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'l     a a a a b b d  d d d f f f g h i' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'x y a a a o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z s s s s s s s t t t t t t t t u v w' $'t' 14
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'y' $'y' 1
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t   a a a a b b d d d d f f f g h i  ' $'s' 13
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'x y z x y z  x y z x y z x y z x y z  x' $'x' 7
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l  l l l m n o p q r r r s s s s s s s t t t t t   a a a a b b d d d d f f f g h i  ' $'s' 13
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'l a b b d  d d d f f f g h i' $'d' 4
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'x y z x y z  x y z x y z x y z x y z e y z  x' $'x' 7 $'y' 7 $'z' 7
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'    x      a b c d e f   a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t  t' $'s' 7
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'x y z x y z  x y z o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y y y y y z z z z z y z e y z  x' $'x' 10 $'y' 10 $'z' 10
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'x x y y z z' $'x' 2 $'y' 2 $'z' 2
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'     a a a a b b d d d d f f f g  h i  ' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y s s t t t t t' $'t' 11
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'     a a a a b b x y z x y z x y z l     a a a a b b d d d d f f f g h i  x y z x y z x y z x y z x y z x' $'x' 9
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'x y z x  z x y z x y z x' $'x' 5
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'l     a a a a  b b d d d d f f f g h i  ' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t   x      a b c d e f  x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t     x      a b c d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w' $'s' 28
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t  t t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'x y a a a b b d d  d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s  s s s t t t   t t t t t u v w' $'t' 8
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'p p q q q r r r s s s t t t  u u u v v w w x x y y z z' $'q' 3 $'r' 3 $'s' 3 $'t' 3 $'u' 3
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6 $'u' 6
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'x y z x y z  x y z x y z x y z z x y z x  y z x' $'x' 8 $'z' 8
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t   x      a b c d e f   a g  g h    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w' $'s' 21
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t     x  j    a b c d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w' $'s' 14
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y     a a a a b b d d d d f f f g h i  p y y y y z z z z z' $'p' 7
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t  t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'x y z x y z  x y z  x y z x y z z x y z x  y z x' $'x' 8 $'z' 8
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'    x      a b c d e f   a g   g h h h h  i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'s' 7
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'    a b       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z' $'t' 16
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'x y z x y z  x y z x y z x  y z z x y z x y z x' $'x' 8 $'z' 8
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'x y a a a b b d d  d d f f f g l m n o p q r r r s s s s  s s s t t t   t t t t t    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z v w' $'t' 16
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'x y z x y z  x y z  x y z x y z z x y z    x      a b c d e f   a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t  t x  y z x' $'x' 9
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'    x      a b c d e f   a g   g h l     a a a a  b b d d d d f f f g h i  h h h i j j j k k k k l l l l m n o p q r r r  s s s s s s s t t t t t' $'s' 7
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'x y a a a b b d d d d f f f g h i i i i  i j j j j k k k k l l l l m t t t u v w' $'i' 5
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'c a a a a i' $'a' 4
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t' $'t' 27
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'    x      a b c d e f    a g   g h h h h  i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'s' 7
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'c a a a  a i' $'a' 4
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'x y z x y z  x y z x y z x  y z x' $'x' 6
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'x y z x y z x y z x y z x y z x  z x y z x y z x z x y z x y z x y z x' $'x' 13
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'l    a b   k k l l t t t t t t u v w x y z' $'t' 6
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'     a b   k k l l t t t t t t u v w    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l  l l l m n o p q r r r s s s s s s s t t t t t   a a a a b b d d d d f f f g h i  x y z' $'t' 17
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t  t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'s' 13
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'     a b    k k l l t t t t t t u v w x y z' $'t' 6
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'x y z x y z x y     a b   k k l l t t t t t t u v w x y z z x y z x y z x y z x y z x y z x' $'x' 10
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o  p q r r r  s s s s s s s t t x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t' $'s' 25
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'x y z x y z  x y z  x y z x y z z x y z    x      a b c d e f   a g g h h h h i j j j k k k k l l m n o p q r r r s s s s s s s t t t  t x  y z x' $'x' 9
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'l     a a a  a b b  f f g h i  ' $'a' 4
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'x y z x y z  x y z x y z x y z x y z e y z  ' $'y' 7 $'z' 7
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'c a a a  a i    a b        c d e f   a g g h  h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'x y z x y z x y z x y z z x y z x y z x y z x' $'x' 8 $'z' 8
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'l     f f f g h i  ' $'f' 3
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'x y z x y z  x y z x y z x y z z x y z x  y z  x' $'x' 8 $'z' 8
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'o o o o o o p p p p p p q q q q q q r r r r r    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o  p q r r r  s s s s s s s t t x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y y y y y z z z z z' $'s' 31
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'x y a a a o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z s s s s s t t t t t t t t u v w' $'t' 14
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'     a b   k k l l t t t t l     a a a a  b   b d d d d f f f g h i  t t u v w x y z' $'t' 6
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'x y z x y z x y     a b   k k l l t  t t t t t u v w x y z z x y z x y z x y z x y z x y z x' $'x' 10
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'x y z x y z   x y z o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y y y y y z z z z z y z e y z  x' $'x' 10 $'y' 10 $'z' 10
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'    o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a a a a b b d d d d f f f g  h i  ' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6 $'u' 6 $'v' 6 $'w' 6
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t    t t t t t u v  w' $'t' 8
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t     x  j    a b c d e f   a g  g h h h  j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w' $'s' 14
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'x y z x y z  x y z  x y z x y z z x    a b        c d e f   a g g h h h i j a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g m n o p q r r r s s s s s s s t t t t t t t t u v w x y z y z    x      a b c d e f   a g g h h h h i j j j k k k k l l m n o p q r r r s s s s s s s t t t  t x  y z x' $'s' 16
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t     x  j    a b c d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v  w' $'s' 14
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'l      a a a  a b b  f f g h i  ' $'a' 4
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'c a a a a b b d f g h i' $'a' 4
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r  s s s s s s s t t t t     a b   k k l l t t t t l     a a a a  b   b d d d d f f f g h i  t t u v w x y z t  t t t u v w x y z' $'t' 14
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'l     a a a  a b b  f f g  i  ' $'a' 4
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s    x      a b c d e f   a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t  t s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t' $'s' 20
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'    a b   k k l l  l l m n o p q r r r  s s s s s s s t t t t  t t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t   a a     x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t   a a a a b b d d d d f f f g h i  a a b b d d d d f f f g h i  ' $'s' 26
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'l     a a a  a b b d  d d d f f f g h i  ' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'x y z x y z  x y z  x y z x y z z x y z    x      a b c d e f   a g g h h h h  i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t  t x  y z x' $'x' 9
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'    x      a b c d e f  o o o o o o p p p p p p  q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t' $'t' 27
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'l     a a a  a b b  f f g  i ' $'a' 4
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'x y z x y z  x y z  x y z x y z z x    a b        c d e f   a g g h h x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t t u v w h h i j j j k k k k l l m n o p q r r r s s s s s s s t t t  t x  y z x' $'s' 14
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b        a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o  p q r r r  s s s s s s s t t x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t' $'s' 25
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'      a b   k k l l t t t t t t u v w x y z' $'t' 6
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'x y a a a b b d d d d f f f g h i i i i i  j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t t t t t u v w' $'s' 7 $'t' 7
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s  s s s t t t t t' $'t' 27
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'    a b   k k l l l l m n o p q r r r  s s s s s s s  t t t t t t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'l      a a a  a b b d  d d d f f f g h i  ' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'    x      a b c d e f   a g g h h h h  i    a b        s s t t t t t t t t u v w x y z j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'t' 13
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s     a a a a b b x y z x y z x y z l     a a a a b b d d d d f f f g h i  x y z x y z x y z x y z x y z x s s s s s s t t t   t t t t t u v  w' $'a' 11
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t  t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z t t t' $'s' 20
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'x y a a a b b d d d d f f f g h i i i i i  j j j  j k s s s s t t t t t t t t u v w' $'t' 8
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b        a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o  p q r r r  s s s  s s s s s t t t t t' $'s' 19 $'t' 19
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'x y a a a b b d d d d f f f g h  i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t t u v w' $'t' 8
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t  t t t t u u u u u u v v v v v v w w w w w w x x x x  y  y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z t t t' $'s' 20
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s    x      a b c d e f   a g g h h h h i j j j k k k k l l l l     a a a  a b b  f f g  i  l m n o p q r r r s s s s s s s t t t  t s s s t t t t t t u u u u u u v v v l l l m n o p q  r r s s s s s s s t t t t t' $'s' 20
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'x y z x y z x  y z l     a a a a b b d d d d f f f g h i  x y z x y z x y z x y z x y z x' $'x' 9
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'x y a a a b b d d d d  f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t t u v  w' $'t' 8
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'x y z x y z  x  y z  x y z x y z z x y z x  y z x' $'x' 8 $'z' 8
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'    x      a b c d e f   a g g h h h h i    a b        c  d e f   a g g h h h i j j j k k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'s' 14
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'l a b b d  d d d f f    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s  s s t t t t t   a a     x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t   a a a a b b d d d d f f f g h i  a a b b d d d d f f f g h i   f g h i' $'s' 26
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'x y z x y z  x y z x y z x y z x y z x y z x y z u x' $'x' 9
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'l     a a a  a b b      a b   k k l l t t t t t t u v w x y z f f g h i  ' $'t' 6
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'t    a b   k k l l  l l m n o p q r r r  s s s s s s s t t t t  t t t t u v w x y z' $'t' 9
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'x y a a a b b d d d d f f f g      a a a a b b x y z x y z x y z l     a a a a b b d d d d f f f g h i  x y z x y z x y z x y z x y z x i i i i  i j j j j k k k k l l l l m t t t u v w' $'a' 11
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'x y z x y z   x y z o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y y y y y    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b        a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o  p q r r r  s s s  s s s s s t t t t t z z z z z y z e y z  x' $'s' 25 $'t' 25
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t  t t t u v  z' $'t' 8
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'x y z x y z x y     a b   k k l l t t t t t t u v w x y z z x y z x y z x y z x y z x y z     a b   k k l l t t t t t t u v w x y z' $'t' 12
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'    x t t t t t' $'t' 5
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'x y z x y z  x y z x y z  x  y z x' $'x' 6
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'x y z x y z  x y z x y z x y z z x y  z x  y z x' $'x' 8 $'z' 8
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'x y z x y z  x y z  x y z x y z z x    a b        c d e f   a g g h h h i j a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y  z a b c d e f g m n o p q r r r s s s s s s s t t t t t t t t u v w x y z y z    x      a b c d e f   a g g h h h h i j j j k k k k l l m n o p q r r r s s s s s s s t t t  t x  y z x' $'s' 16
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'    o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s  t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a a a a b    x t t t t t b d d d d f f f g  h i  ' $'t' 8
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'l     f f f g h  i  ' $'f' 3
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'x y z x y    x      a b c d e f    a g   g h h h h  i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t z  x y z x y z x y z z x y  z x  y z x' $'x' 9
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b        a b    s s s s s  t t t t t t t t u v w x y z k k  l l l l m n o  p q r r r  s s s  s s s s s t t t t t' $'s' 19 $'t' 19
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'    x      a b c d e f  o o o o o o p p p p p p  q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z v  v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t' $'t' 27
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w  z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6 $'u' 6 $'v' 6
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'l     a a a  a b b      a b   k k l l t  t t t t t u v w x y z f f g h i  ' $'t' 6
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'   h x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s  s s s t t t t t' $'t' 27
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'x y z x' $'x' 2
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'o o u u u v v v v v v w w w w w w x x x  z z' $'v' 6 $'w' 6
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'x y z x y z x y z x y z x y z x  z x y z x y z x z x y z x y z x' $'x' 12
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'    a b        c d e f   a g g h h h i j a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q s t u v w x y z a b c d e f g m n o p q r r r s s s s s s s t t t t t t t t u v w x y z' $'t' 10
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'x y z x y z   x y z o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y y y y y z z z z z y z e y z  x' $'x' 10 $'y' 10 $'z' 10
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'x z x' $'x' 2
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'x y z x y z  x y z x y z z e y z  x' $'z' 6
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'x y z x y z   x y z o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t v v v v v w w w w w w x x x x x x y y y y y z z z z z y z e y z  x' $'x' 10 $'y' 10 $'z' 10
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'s    a b   k k l l  l l m n o p q r r r  s s s s s s s t t t t  t t t t u v w x y z' $'s' 8 $'t' 8
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'x y y z x y z  x y z x y z x  y z z x y z x y z x' $'x' 8 $'y' 8 $'z' 8
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'x y z x y z  x y z  x y z x y z z x y z    x      a b c d e f   a g g h h h h i j j j k k  k k l l l t x  y z x' $'x' 9
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'l      a a a  a   f f g h i  ' $'a' 4
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'x y z x y z x y z x y z x y  z x y z     a a a a b b x y z x y z x y z l     a a a a b b d d d d f f f g h i  x y z x y z x y z x y z x y z x x y z x  y z x' $'x' 18
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'x y z x y z   x y z o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t v v v v v w w w w w w x x x x x x y y y y y z z z z z y  z e y z  x' $'x' 10 $'y' 10 $'z' 10
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'     a a a a c a a a  a i    a b        c d e f   a g g h  h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y z  h i  ' $'a' 10
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'p p q q q r r r s s s  y y z z' $'q' 3 $'r' 3 $'s' 3
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'x y z x y z  x y z x y z   x  y z x' $'x' 6
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o  p q r r r  s s s s s s s t t x x  y y z z z z z a g g h h h h i j j j k k k k l l  n o p q  r r s s s s s s s t t t t t' $'s' 25
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'c a    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t  t t t t u u u u u u v v v v v v w w w w w w x x x x  y  y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z t t t a a a b b d f g h i' $'s' 20
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'x y z x  x y z x  y z x' $'x' 5
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'     a b   k k l l t t t t l     a a a a  b   x y z x y z  x y z x y z x y z x y z e y z   u v w x y z' $'y' 8 $'z' 8
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $' x y z x y z x  y z l     a a a a b b d d d d f f f g h i  x y z x y z x y z x y z x y z x   x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b        a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o  p q r r r  s s s s s s s t t x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t' $'s' 25
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b        a b    s s s s  s  t t t t t t t t u v w x y z k k  l s t t t t t' $'t' 19
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'     a b   k k l l t t t t l     a a a a  b   x y z x y z   u v w x y z' $'a' 5
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'     a b   k k l l t t t t l     a a a a  b   x y z x y z  x y z x y z x y z x y  y z' $'y' 7
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'x y z x y z x y z x y z x y z x y z x y z x' $'x' 8
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'x y z x y z  x y z  x y z x y z z x y z    x      a b c d e f   a g g h h h h i j j j k k k k l l m n o p q r r r  s s s s s s s t t t  t x  y z x' $'x' 9
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'x y  z x y z  x y z x y z x y z z x y z x  y z  x' $'x' 8 $'z' 8
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t  t t t t u u u u u u v v v v v v w w w w w w x x x x  y  y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z t t ' $'s' 20
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'l     a a a  a b b      a b   k k l l t  t t t t t u v w     a b   k k l l t t t t l     a a a a  b   x y z x y z  x y z x y z x y z x y z e y z   u v w x y z x y z f f g h i  ' $'a' 10 $'t' 10
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'x y z x y z  x y z  x y z x y z z x y z    x      a b c d e f   a g g h h h h i j j j k k k k l l m n o p q r r r s t x  y z x' $'x' 9
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'x l     a a a a  b b d d d d f f f g h i  y z x y z  x y x y z x' $'x' 5
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'c a    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t  t t t t u u u u u u v v v v v v w w w w w w x x x x  y  y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t t t    a b   k k l l t t t t t t u v w x y z t u v w x y z t t t a a a b b d f g h i' $'t' 25
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'x y a a a o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z s s s s  u v w' $'s' 10
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'    a b   k    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b        a b    s s s s  s  t t t t t t t t u v w x y z k k  l s t t t t t k l l t t t t t t u v w x y z' $'t' 25
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'x y z x y z   x y z o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s y z  x' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'o o u u u v v v v v v w w w w w' $'v' 6
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'p p  s t t t u u u v v w w x x y y z z' $'t' 3 $'u' 3
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'x y z x y z  x y z  x y z x y z z x    a b        c d e f   a g g h h h i j a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q r  s t u v w x y z a b c d e f g m n o p q r r r s s s s s s s t t t t t t t t u v w x y z y z    x      a b c d e f   a g g h h h h i j j j k k k k l l m n o p q r r r s s s s s s s t t t  t x  y z x' $'s' 16
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'x y z x y z     a b   k k l l  l l m n o p q r r r  s s s s s s s t t t t  t t t t u v w x y z y z x y z x y z x y z x y z x y z u x' $'x' 9 $'y' 9 $'z' 9
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'    x      a b c d e f  o t u u u u u u v    a b        a b    s s s s  s  t t t t t t t t u v w x y z k k  l s t t t t t' $'t' 14
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'x y z x y z x y     a b   k k l l t  t t t t t u v w x y z z x y z x y z x y z x  y z x y z x' $'x' 10
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'l  f f f g h  i  ' $'f' 3
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'    a b   k k l l l l m n o p q r r r  s s s s s    x      a b c d e f   a g g h h h h  i    a b        s s t t t t t t t t u v w x y z j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v  z' $'t' 16
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'c a a a a b b d d d d f f  f g h i' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'x y a a a b b d d d d f f f g      a a a a b b x y z x y z x y z l     a a a a b b d d d d f f f g h i  x y z x y z x y z x y z x y z x i i i i  i j j j j k k k k l l l l m t t t u v w   a a a  a b b      a b   k k l l t  t t t t t u v w x y z f f g h i  ' $'a' 16
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'l     a a a  a b b  f f g x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w i  ' $'t' 8
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'x y z x y  z  x y z x y z   x  y z x' $'x' 6
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l  m n o p q  r r s s s s s s s t t t t t' $'s' 13
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'    a b   k k l l l l m n o p q r r r  s s s s s s s   v w x y z' $'s' 7
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'    a b        c d e f   a g g h h h i j a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g m n o    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v    a b        a b    s s s s  s  t t t t t t t t u v w x y z k k  l s t t t t t p q r r r s s s s s s s t t t t t t t t u v w x y z' $'t' 29
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'    o o o  v w w w w w w x x   h i  ' $'w' 6
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'     x t t t t t' $'t' 5
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'    a b   k k l l  l l m n o   t t t t u v w x y z' $'l' 4 $'t' 4
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'o o o o o o p p p  r r r s s s s s s t t t t t t u u u u u u v v v v v z' $'o' 6 $'s' 6 $'t' 6 $'u' 6
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'    x      a b c d e f   a g g h h h h i    a b        c  d e f   a g g h h h i j j j k k k l l l l m n o p q r r r  s s s s s t t t t t' $'h' 7
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v  w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t' $'s' 13
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'x y z x y z  x y z  x y z x y z z x    a b        c d e f   a g g h h h i j a b c d e f g h i j k l m n o p  q r s t u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y  z a b c d e f g m n o p q r r r s s s s s s s t t t t t t t t u v w x y z y z    x      a b c d e f   a g g h h h h i j j j k k k k l l m n o p q r r r s s s s s s s t t t  t x  y z x' $'s' 16
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'l     a a a  a b b  f f g  ' $'a' 4
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'x  x' $'x' 2
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'l     a a a  a b b      a b   k k l l t t t t t t u v w x y z f f g h i ' $'t' 6
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r u v w' $'i' 5
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'    a b        c d e f   a g g h h h i j j j k k k l l l l m n o     a b    k k l l t t t t t t u v w x y z p q r r r s s s s s s s t t t t t t t t u v w x y z' $'t' 14
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'    x      a b c d e f    a g g h h h h i    a b        c  d e f   a g g h h h i j j j k k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'s' 14
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'    x    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v  w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q  r r s s s s s s s t t t t t      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t  t t t t u u u u u u v v v v v v w w w w w w x x x x  y  y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t    a b   k k l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z t t ' $'s' 33
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'x y z x y  z  x y z x y z   x  y z ' $'x' 5 $'y' 5 $'z' 5
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'x y a a a b b d d d d f f f g h i i i i i j j j  j k k k k l l l l m n o p q r r r s s s s s s s t t t   t t t t   x      a b c d e f   a  g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w' $'s' 14
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'c a  a a a b b d f g h i' $'a' 4
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'    x t t t t' $'t' 4
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'p p  s t t t u u u v    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t v w w x x y y z z' $'s' 14 $'t' 14
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'l     a a a  a  ' $'a' 4
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'     a b   k k l l t t t z' $'t' 3
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'p p  s t t t u u u v    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u q r r r s s s s s s s t t t t  t v w w x x y y z z' $'s' 14 $'t' 14
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'    a b     a b    s s s s s t t t t t t t t u v w x y z       a b    s s s s s t t t t t t t t u v w x y z k k  l l l l m n o p q r r r  s s s s s s s t t t t t t t t u v w x y z' $'t' 24
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'x y z x y z x x y z x y z x y z x y z  x' $'x' 8
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'l    p p q q q r r r s s s t t t u u u v v w w x x y y z z a a a a  b b d d d d f f f g h i  ' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'t    a b   k k l l  l l m n o p q r r r   s s s s s s s t t t t  t t t t u v w x y z' $'t' 9
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'    x      a b c d e f   a g g h h h h i    a b        c  d e f   a g g h h h i j j j k k      a b   k k l l t t t t t t u v w    x      a b c d e f  o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x  y y z z z z z a g g h h h h i j j j k k k k l  l l l m n o p q r r r s s s s s s s t t t t t   a a a a b b d d d d f f f g h i  x y z o p q r r r  s s s s s t t t t t' $'t' 22
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'x y z x  z x y z x  y  x' $'x' 5
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'x y z x y z  x y z  x y z x y z z x y z    x      a b c d e f   a g  g h h h h  i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t  t x  y z x' $'x' 9
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'x y z x y z  x y z x y z x y  z z x y z x  y z  x' $'x' 8 $'z' 8
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'a a b b c c d d' $'a' 2 $'b' 2 $'c' 2 $'d' 2
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'x x x x x' $'x' 5
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'a b c d a b c d a b c d' $'a' 3 $'b' 3 $'c' 3 $'d' 3
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $' a' $'a' 1
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'\xc3\xa4 \xc3\xa5 \xc3\xb6' $'\xc3\xa4' 1 $'\xc3\xa5' 1 $'\xc3\xb6' 1
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'    x      a b c d e f   a g g  t t' $'a' 2 $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'    x      a b  c d e f   a g g  t t' $'a' 2 $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'l m m m m m m m m n n n n n n n n n n n n n n o o p p q  q r r s' $'n' 14
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'    x      a  b  c d e f   a g g  t t' $'a' 2 $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'c a a a a b b d d d d f f f  g h i' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y ' $'t' 8
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'      g h i  ' $'g' 1 $'h' 1 $'i' 1
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'o o o o o o p p p p p  p q  q q q q q r r r r r r s s s s s  y y y z z z z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n p q r r r s s s s s s s t t t t t t t t u v w' $'t' 8
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'c       g h i  ' $'c' 1 $'g' 1 $'h' 1 $'i' 1
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'  o t x      a b c d e f   a g g  t t' $'t' 3
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'     a a a a b b d d d d f f f g h    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   ' $'t' 8
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'    x b     a  b  c d e f   a g g  t t' $'b' 2 $'a' 2 $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'l m  m m m m m m m n n n n n n n n n n n n n n o o p p q q r r s' $'n' 14
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'o o o o o o p p p p p p q q q q  q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y y y y y z z z z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6 $'u' 6 $'v' 6 $'w' 6 $'x' 6
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t  t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n p q r r r s s s s s s s t t t t t    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t  t t t u v w x y z t t t u v w' $'t' 16
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'    x      a b c  d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'s' 7
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'q' $'q' 1
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'  o t x  t    a b c d e f   a g g  t t' $'t' 4
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'     a a a a b b d d d d f f f g h i  e' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'o o o o o o p p p p p  p q  q q q q q r r r r r r s s s    x      a b c d e f   a g g  t t s s  y y y z z z z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t' $'a' 6
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'l m m m m m m m m n n n n n n n n n n n n  n n o o p p q q r r s' $'n' 14
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'c a a a a b b d d d d  f f f g h i' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'    a b        c d e f   a g g  h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t  t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'a b c d e f z b c d e f g' $'b' 2 $'c' 2 $'d' 2 $'e' 2 $'f' 2
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'l m m m m m m m m n n n n n n n n n n n n m n n o o p p q q r r s' $'n' 14
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u v w x y ' $'t' 8
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'    x b     a  b  c d e f   a t t' $'b' 2 $'a' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'    x      a  b  c d e  f   a g g  t t' $'a' 2 $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'    x      a  b  c d e f e  a g g  t t' $'a' 2 $'e' 2 $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t t t t t u u z z z z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p  v w x y ' $'l' 4
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z' $'t' 8
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t t t t t u  u z z z z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u v v v v v v w w w w w w x x x x x x y y y y y z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6 $'u' 6 $'v' 6 $'w' 6 $'x' 6
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'  o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z d e f   a t t' $'t' 10
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'    a b        c d e f   a g g h h h i  j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'o o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t u u z z z z z' $'o' 6 $'p' 6 $'q' 6 $'s' 6 $'t' 6
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'    x      a b  c d e f   a g g  t' $'a' 2 $'g' 2
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t  t t t u  u z z z z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'  o  t x      a  b c d e f   a g g  t t' $'t' 3
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'    x      a b  c d e f   a g g t' $'a' 2 $'g' 2
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'a b c d e f g    x b     a  b  c d e f   a t t h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g' $'a' 5 $'b' 5
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'l m m m m  p p q q r r s' $'m' 4
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'    a b        c d e f   a g g h h s s s t t t t t t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n p q r r r s s s s s s s t z t t t u v w' $'s' 7
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u  v w x y ' $'t' 8
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'    x      a b   c d e f   a g g t' $'a' 2 $'g' 2
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'    a b        c d e f   a g g  h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t      a a a a b b d d d d f f f g h    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z' $'t' 16
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'x y a a a b b d d d d f f f g h i i i i i j j j  j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t  t t t u v w x y z t t t u v w' $'t' 11
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t  u u z z z z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'l m m m m m m m m n n  n n n n n n n n n n n n o o p p q q r r s' $'n' 14
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'l m  m m  m m m m m n n n n n n n n n n n n n n o o p p q q r r s' $'n' 14
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'  g    g h i  ' $'g' 2
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q  q r r r r r r s s s s s s t t t t t t u u z z z z z' $'t' 8
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'o o o o  b     a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z' $'t' 8
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'p p q q q r r r s s s t t t u u u v v  g    g h i   w w x x y y z z' $'q' 3 $'r' 3 $'s' 3 $'t' 3 $'u' 3
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'  o o o o       a a a a b b d d d d f f  f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z d e f   a t t' $'t' 10
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'    a b        c d e  f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t  t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'    x      a b c d e f   a g g    t' $'a' 2 $'g' 2
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u  v v v v v v w w w w w w x x x x x x y y y y y z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6 $'u' 6 $'v' 6 $'w' 6 $'x' 6
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'  o o o o        a a a a b b d d d d f f  f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z d e f   a t t' $'t' 10
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'d      g h i  ' $'d' 1 $'g' 1 $'h' 1 $'i' 1
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'o o o o  b     a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z' $'t' 8
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'o o o o o o p  x x x x y y y y y z z' $'o' 6
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'p p q q r r r s s s t t t u u u v v w w x x y y z z' $'r' 3 $'s' 3 $'t' 3 $'u' 3
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'o o o o o o p p p p p p q q q q q q r r r  z z' $'o' 6 $'p' 6 $'q' 6
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'a    x      a b c d e f   a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'s' 7
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'p p q q r r r s s  s t t t u u u v v w w x x y y z z' $'r' 3 $'s' 3 $'t' 3 $'u' 3
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'l m m m m m m m m n n n n n n n n n n n n n n o o p p q o o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t u u z z z z z q r r s' $'n' 14
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'p p q q r r r s s s t t t u x x y y z z' $'r' 3 $'s' 3 $'t' 3
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n p q r r r s s s s s s s t t t t t    a b        c d e f   a g g h h h i j j j k k k l l l l m n o     a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y p q r r r s s s s s s s t t t t t  t t t u v w x y z t t t u v w' $'t' 24
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'    x b     a  b  c d e f    a g g  t t' $'b' 2 $'a' 2 $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'l m m m m m m m m n n n n n n n n n n n n n n o o p p q o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t u u z z z z z q r r s' $'n' 14
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'  o o o o        a a a a b b d d d d f f  f g h i    x      a b c d e f   a z s s t t t t t t u u z z z z z d e f   a t t' $'t' 8
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'    a b        c d e f   a g g h h h i j j j   o o o o       a a a a b b d d d d f f  f     a a a a b b d d d d f f f g h i  w x y z' $'a' 10
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'    x      a  b  c d e f  t' $'x' 1 $'a' 1 $'b' 1 $'c' 1 $'d' 1 $'e' 1 $'f' 1 $'t' 1
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'    x      a  b  c d e f   a  g g  t t' $'a' 2 $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'    x      a  b c d  e f   a g g  t t' $'a' 2 $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'  o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z d e f   a t  t' $'t' 10
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'    x       a  b  c d e  f   a  t t' $'a' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'l m m m m m m m m n n n n n n n n n n n n  n n  o o o o        a a a a b b d d d d f f  f g h i    x      a b c d e f   a z s s t t t t t t u u z z z z z d e f   a t t r r s' $'n' 14
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'d      g h i d ' $'d' 2
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'    x      a b  c d e  f   a g g  t t' $'a' 2 $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t  t t t t u u z z z z z' $'t' 8
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u  z z z z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'o o o o o o p p  s s s s  y y y z z z z z' $'o' 6
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'    c d e f   a g g t' $'g' 2
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'    a b        c d e f   a g g  h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t      a a a a b b d d d d f f f g h    a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z' $'t' 16
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'    x b     a       a a a a b b d d d d f f f g h    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   b  c d e f   a g g  t t' $'t' 10
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'o o o o o o p p p p p p q q q q q q r r r    a b  s s s s s s t t t t      a a a a b b d d d d f f f g h    a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z r r r s s s s s s t t t t t t u u u  z z z z z' $'t' 22
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'l m m m  o t x  t    a b c d e f   a g g  t t m m m m m n n n n n n n n n n n n n n o o p p q o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t u u z z z z z q r r s' $'n' 14
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'    x      a g g    t' $'g' 2
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r  r r s s s t t t t t t t t u v w x y ' $'t' 8
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'p p q q q r r r s s s t t t u u u v v w  w x x y y z z' $'q' 3 $'r' 3 $'s' 3 $'t' 3 $'u' 3
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'c a  a a a b b d d d d  f f f g h i' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p  p p p p q q q q q  q r r r r r r s s s s s s t t t t t t u u z z z z z' $'t' 8
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'    a b        c d e f   a g g h h h s t t t t t t t t u v w x y ' $'t' 8
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'o o o o o o p p p p p p q q q q q  q r r r r r r s s s s s s t t t t t t u u u u u u  v v v v v v w w w w w w x x x x x x y y y y y z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6 $'u' 6 $'v' 6 $'w' 6 $'x' 6
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'      a  b  c d e  f   a g g  t t' $'a' 2 $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'     c a  a a a b b d d d d  f f f g h i g h i  ' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t t t t t u u u  z z z z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'    x       a b c d e f   a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'s' 7
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'l m m m m  p  p q q r r s' $'m' 4
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u  v v v v x x x x y y y y y z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6 $'u' 6
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'     b c d  e f   a g g  t t' $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'       a  b c d e f   a g g  t t' $'a' 2 $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'    a b        f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u v w x y ' $'t' 8
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'o o o o o o p p p p p p q q q q q  q r r r r r r s s s s s s t t t  z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'    x    a b        c d e f   a g g h h h i j j j   o o o o       a a a a b b d d d d f f  f     a a a a b b d d d d f f f g h i  w x y z      a b c d e f   a g g  t t' $'a' 12
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'d       g h i d ' $'d' 2
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'    x      a g g t' $'g' 2
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'x y a a a b b d d d d f f f g h i i i  i i j j j  j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t  t t t u v w x y z t t t u v w' $'t' 11
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'     a a a a b b f f g h i  e' $'a' 4
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'    a b        c d e f   a g g  h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t  v    a a a a b b d d d d f f f g h    a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z' $'t' 16
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'    x  o o o o        a a a a b b d d d d f f  f g h i    x      a b c d e f   a z s s t t t t t t u u z z z z z d e f   a t t      a b c d e f   a g g  t t' $'t' 10
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'   g h i  ' $'g' 1 $'h' 1 $'i' 1
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'   f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'a    x      a b c d e f   a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s t t t t t' $'t' 5
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'    x        a  b  c d e  f   a  t t' $'a' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'     a a a a  e' $'a' 4
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'x y a a a b b d d  j j j j k k k k l l l l m n p q r r r s s s s s s s t t t t t t t t v w' $'t' 8
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $' p p q q r r r s s  s t t t u u u v v w w x x y y z z    a a a a b b d d d d f f f g h i  ' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'     a a a a b b d d d d f f f g h o o o o o o p p p p p p q q q q q q r r r    a b  s s s s s s t t t t      a a a a b b d d d d f f f g h    a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z r r r s s s s s s t t t t t t u u u  z z z z z  ' $'t' 22
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'    x      a g g    x      a b c  d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'s' 7
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'o o o o o o p p p p p p q r r  z z' $'o' 6 $'p' 6
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'    x      a b  c d e f g  a g g  t t' $'g' 3
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'     b c d  e f   a g g  g t t' $'g' 3
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'p p q q r r r s s  s t t t u u u v v w     a a a a b b f f g h i  e w x x y y z z' $'a' 4
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'a    x       a b c d e f   a g g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'s' 7
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'x y a a a b b d d  j j j j k k k k l l l l m n p q r r r s s s s s s s t t t t t t t t v     a a a a b b d d d d f f f g h o o o o o o p p p p p p q q q q q q r r r    a b  s s s s s s t t t t      a a a a b b d d d d f f f g h    a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z r r r s s s s s s t t t t t t u u u  z z z z z   w' $'t' 30
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'c a a a a b b    x b     a       a a a a b b d d d d f f f g h    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   b  c d e f   a g g  t t d d d d f f f g h i' $'a' 12
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'    a b        c d e f   a g g  h h h i j j j k k k l   a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z' $'t' 12
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'o o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t  u u z z z z z' $'o' 6 $'p' 6 $'q' 6 $'s' 6 $'t' 6
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'    a b        f   a g g h h    x      a g g t h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u v w x y ' $'t' 9
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'    a b        f   a g g h h    x      a g g t h i j j    x      a  b  c d e f   a g g  t t j k k k l l l l m n o p q r r r s s s t t t t t t t t u v w x y ' $'t' 11
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'c a a  a a b b d d d d f f f  g h i' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'       a a a a b b d d   t t' $'a' 4
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $' p p q q r r r s s  s t t t u u u v v w w x x y y z z     a a a a b b d d d d f f f g h i  ' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'     a a a a b b d  d d d f f f g h i  e' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'       a     c a  a a a b b d d d d  f f f g h i g h i   f   a g g  t t' $'a' 6
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q r s t u v d e f g' $'d' 3 $'e' 3 $'f' 3 $'g' 3
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'o o o o o o p  x x     a a a a  e x x y y y y y z z' $'o' 6
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'       a a a a b b d d d d f f a g g  t t' $'a' 5
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'  o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s  s s s s t t t t t t u u z z z z z d e f   a t  t' $'t' 10
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'    x     x      a g g t     a b  c d e f   a g g t' $'g' 4
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'d       g h i  ' $'d' 1 $'g' 1 $'h' 1 $'i' 1
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'     a  a a a  e' $'a' 4
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'l m m m  o t x  t    a b c d e f   a g g  t t m m m m m n n n n n n n n n n n n n n o o p p q o o o o o p p p p p p q q q q q q r r r r r s s s s s   s t t t t t t u u z z z z z q r r s' $'n' 14
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'o o o o       a a a a b b d d d d f f f g h    x      a g g    t r r r s s s s s s t t t t t t u u z z z z z' $'t' 7
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'x y a a a b b d d  j j j j k k k k l l l l m n p q r r r s s s s s s s t t t t t t t t v w       a  b c d e f   a g g  t t' $'t' 10
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r z z' $'o' 6 $'a' 6 $'p' 6 $'q' 6
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'  g    g h i      x     x      a b  c d e f   a g g  t t  c d e f   a g g  t t' $'g' 6
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'  o o o o        a a a a b b d d d d f f  f g h i    x      a b c d e f    a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z d e f   a t t' $'t' 10
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'o o o o o o p p p p    x      a  b  c d e f  t p p q q q q q q r r r r r r s s s s s  s t t t t t p p q q r r r s s  s t t t u u u v v w w x x y y z z    a a a a b b d d d d f f f g h i   t u u u  z z z z z' $'t' 10
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'a b c d e f g    x b     a  b  c d e f   a t t h i j k l m n o p q r s t  u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g' $'a' 5 $'b' 5
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $' p p q   a a a  d d d f f f g h i  ' $'a' 3 $'d' 3 $'f' 3
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'c a a a a b b    x b     a       a a a a b b d d d d f f f g h    a b    r s s s s s s s t t t t t t t t u v w x y   b  c d e f   a g g  t t d d d d f f f g h i' $'a' 11
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'  o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s  s s s s t t t t t z z z d e  f   a t  t' $'t' 9
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'    x   o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t  t t t u  u z z z z z   a  b  c d e f e  a g g y t t' $'t' 7
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'    a b        c d t t t u v w x y ' $'t' 3
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'   a b        c d e f   a g g h h h s t t t t t t t t u v w x y ' $'t' 8
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'  o o o o         a a a a b b d d d d f f  f g h i    x      a b c d e f   a z s s t t t t t t u u z z z z z d e f   a t t' $'t' 8
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'    n   a  b c d e f   a g g  t t' $'a' 2 $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'     a a a  a b b f f g h i  e' $'a' 4
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t t t t t u u z     a a a a b b d d d d f f f g h    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y    z z z z' $'t' 14
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'o o o o o o p p p p p p q q q q q q r    x b     a  b  c d e f   a t t r r r r r s s s s s  s t t t t t t u u u  z z z z z' $'t' 8
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'d      g h  i  ' $'d' 1 $'g' 1 $'h' 1 $'i' 1
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'d    x      a b c d e f   a g g  t t      g h  i  ' $'g' 3
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'o o o o o o p p p p    x      a  b  c d e f  t p p q q q q q q r r r r r r s s s s s  s t t t t t p p q q  r r r s s  s t t t u u u v v w w x x y y z z    a a a a b b d d d d f f f g h i   t u u u  z z z z z' $'t' 10
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'o o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t  u u z z z z' $'o' 6 $'p' 6 $'q' 6 $'s' 6 $'t' 6
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'p p q q q  r r r s s s t t t u u u v v  g    g h i   w w x x y y z z' $'q' 3 $'r' 3 $'s' 3 $'t' 3 $'u' 3
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f  a a g g  t t o o p p p p p p q q q q q q r r z z' $'a' 7
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'o o o o o o p  x x     a a a a  e x x y  y y y y z z' $'o' 6
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'  o o o o         a a a a b b d d d d f f  f g h i l m m m  o t x  t    a b c d e f   a g g  t t m m m m m n n n n n n n n n n n n n n o o p p q o o o o o p p p p p p q q q q q q r r r r r s s s s s   s t t t t t t u u z z z z z q r r s   x      a b c d e f   a z s s t t t t t t u u z z z z z d e f   a t t' $'t' 18
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'o o o o       a a a a b b d d d d f f f g h i    x      a b c    x b     a       a a a a b b d d d d f f f g h    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   b  c d e f   a g g  t t d e f   a g g  t t o o p p p p p p q q q q q q r r z z' $'a' 14
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'    a b        c d e f   a g g  h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t      a b        c d t t t u v w x y  v w x y z' $'s' 7 $'t' 7
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'   o o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t  u u z z z z x      a b   c d e f   a g g t' $'t' 7
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'    x b     a       a a a a b b d d d d f f  t t t t t t t u v w x y   b  c d e f   a g g  t t' $'t' 9
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'    x      a b c j d e f   a g  g h h h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'s' 7
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'    x      f   a g g    t' $'g' 2
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'l m m m m  p  p q q r s' $'m' 4
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'p p q q q r r r s s s t t t u u u v v  g    g h i    a b        f   a g g h h    x      a g g t h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u v w x y    w w x x y y z z' $'t' 12
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'  o o o o        a a a a b b d d d d f f  f g  h i    x      a b c d e f   z z d e f   a t t' $'a' 6 $'d' 6
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n p q r r o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u  v v v v x x x x y y y y y z z z t t t u v w' $'t' 9
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'    x b     a  b  c d e f    a  g g  t t' $'b' 2 $'a' 2 $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'    x       x b     a  b  c d e f   a t t   a  b  c d e  f   a g g  t t' $'a' 4 $'t' 4
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'p p q q q r r r s s s t t t u u u v v  g    g h i    w w x x y y z z' $'q' 3 $'r' 3 $'s' 3 $'t' 3 $'u' 3
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'l m m m      a a a a b b d d d d f f f g h o o o o o o p p p p p p q q q q q q r r r    a b  s s s s s s t t t t      a a a a b b d d d d f f f g h    a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z r r r s s s s s s t t t t t t u u u  z z z z z  m  p  p q q r s' $'t' 22
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'    n   a  b c d e f   a g g l' $'a' 2 $'g' 2
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'    x      a b c j d e f   a g  g h  h h i j j j k k k k l l l l m n o p q r r r s s s s s s s t t t t t' $'s' 7
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'l m m m m  p  p q q r s    x      a b  c d e f   a g g  t' $'m' 4
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'    x     a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g h i j k l m n o p q r s t u v d e f g a b c d e f   a g g  t t' $'g' 5
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'  a b  c d e f   a g g t' $'a' 2 $'g' 2
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'l m m m  o t x  t    a b c d e f   a g g  t t m m m m m n n n n n n n n n n n n n n o o p p q o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t u u    a b        f   a g g h h    x      a g g t h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u v w x y  z z z z z q r r s' $'t' 19
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'d        g h i d ' $'d' 2
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'l m n n n o o p p q o o o o o o p p p p q q q r r r r r s s s s s  s t t t t t t u u z z z z z q r r s' $'o' 8
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'    x b     a  b  c d e f    a  g  t t' $'b' 2 $'a' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'    a b        c d e f   a g g h h h i  j j j k k  k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'    x b     a       a a a a b b d d d d f f f g h    a b        c  d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   b  c d e f   a g g  t t' $'t' 10
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'    a b        c d e f   a g g  h h h i j j j k k k l   a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v  w x y   t  t t t u v w x y z' $'t' 12
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'    x      a b   c d e f     o o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t  u u z z z z x      a b   c d e f   a g g t a g g t' $'t' 8
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f  a a g g  t t o o p p p p p p q q q q q q r r z z s s t t t t t  t t t u v w x y z' $'t' 10
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'p  p q q r r r s s s t t t u u u v v w w x x y y z z' $'r' 3 $'s' 3 $'t' 3 $'u' 3
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'     a a a a b b d d d d f f f g h    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v ' $'t' 8
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'    x      a b  c d e f g  a g g   t' $'g' 3
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'l m m m m m m m m n n n n n n n n n  n n n  n n o o p p q q r r s' $'n' 14
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'d      g   ' $'d' 1 $'g' 1
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'d       g h i  d ' $'d' 2
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'x y a a a b  b d d  j j j j k k k k l l l l m n p q r r r s s s s s s s t t t t t t t t v w' $'t' 8
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'      g h i  t' $'g' 1 $'h' 1 $'i' 1 $'t' 1
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'p p q q r r r s s s t t t u x x y y  z z' $'r' 3 $'s' 3 $'t' 3
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'    a b        c d e  f   a g g h h h i j j j k k k l l l l m n  o p q r r r s s s s s s s t t t t t  t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'    n   a  b c d e f   a g g   t t' $'a' 2 $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s     x b     a       a a a a b b d d d d f f f g h    a b        c  d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   b  c d e f   a g g  t t t t t t t u u z z z z z' $'t' 17
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'  x y z x y z x y z x y z x y z x y z x y z x y z x  x      a b  c d e f   a g g t' $'x' 10
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'     a a a a b b    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u v w x y  f f g h i  e' $'t' 8
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'    x   o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t  t t t u  u z z z z z   a  b  c d e f e  a g g y t ' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'  o o o o        a a a a b b d d d d f f  f g  h i    x      a b c d e f   a z s s t t t t t t u u z z z z z d e f   a t t' $'t' 8
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'a b c d e f z b c d e  f g' $'b' 2 $'c' 2 $'d' 2 $'e' 2 $'f' 2
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'    a b        c d e  f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u  v w x y ' $'t' 8
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'  o o o o        a a a a b b d d d d f f  d e f    a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z d e f   a t t' $'t' 10
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'    a b         c d e f   a g g h h h i j j j k k k l l l l m n o p  v w x y ' $'l' 4
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'o o o o       a a a a b b d d d d f f f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r z  z' $'o' 6 $'a' 6 $'p' 6 $'q' 6
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'l m m m  o t x  t    a b c d e f   a g g  t t m m m m m n n n n n n n n n n n n n n o o p p q o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t u u   w x y  z z z z z q r r s' $'n' 14
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'    x      a g g    x      a b c  d e f   a g  g h h h h i j j j k k k k l s s s s  t t' $'g' 4 $'h' 4 $'k' 4 $'s' 4
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'   o o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t  u u z z z z x      a b   c d e f   a g  g t' $'t' 7
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'x y a a a b b d d  j j j j k k k k l l l l m q r r r s s s s s s s t t t t t t t t v w       a  b c d e f   a g g  t t' $'t' 10
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'    a b         c d e  f   a g g h h h i j j j k k k l l l l m n  o p q r r r s  t u v w x y z' $'l' 4
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'     b  c d  e f   a g g  g t t' $'g' 3
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'    a b        c d e f   a g g h h h i  j j j k k k l l l l m n o p q r r r  s s s s s s  y z' $'s' 6
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $' p p q q r r r s s  s t t t u u u v v w w x x y y z z     a a a a b b d d d d f f f g h i    a b        f   a g g h h    x      a g g t h i j j    x      a  b  c d e f   a g g  t t j k k k l l l l m n o p q r r r s s s t t t t t t t t u v w x y   ' $'t' 14
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'      a      a b         c d e f   a g g h h h i j j j k k k l l l l m n o p  v w x y b  c d e  f   a g g  t t' $'a' 4 $'g' 4 $'l' 4
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'     a a a a b b d d d d f f f g h o o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t u u z z z z z   a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v ' $'t' 14
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'    x b     a  b  c d e f    a   g g  t t' $'b' 2 $'a' 2 $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'      g h i   ' $'g' 1 $'h' 1 $'i' 1
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'  a  b c d e f   a g g  t t' $'a' 2 $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'a b c d e f g    x b   i j k l m n o p q r s t  u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g' $'b' 4
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'  o o o o       a a a a b b d d d d f f  f g h i    x      a b c d e f   a g g  t t o o p p p p p    x      a g g    x      a b c  d e f   a g  g h h h h i j j j k k k k l s s s s  t t a t t' $'a' 10
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'l m m m m m m m m n n n n n n n n n n n n n n o o p p q p p p q q q q q q r r r r r s s s s s  s t t t t t t u u z z z z z q r r s' $'n' 14
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $' d   x       x b     a  b  c d e f    a t t   a  b  c d e  f   a g g  t t' $'a' 4 $'t' 4
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'o o o o o o p p p p p p q q q q q q r r r r r s s s s s  s t t t t t t  u u z z z z x y a a a b b d d d d f f f g h i i i i i j j j j k k k k l l l l m n p q r r r s s s s s s s t t t t t    a b        c d e f   a g g h h  j k k k l l l l m n o p q r r r s s s s s s s t t t t t  t t t u v w x y z t t t u v w' $'t' 22
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'c a a a a b b    x b      a       a a a a b b d d d d f f f g h    a b    r s s s s s s s t t t t t t t t u v w x y   b  c d e f   a g g  t t d d d d f f f g h i' $'a' 11
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'l m m m m  p m p q q r s' $'m' 5
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'    x       a  b     t t t t t u  v w x y    a g g    t' $'t' 6
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s o o o o o o p p p p p p q q q q q q r r r  z z s t t t t t t u  u z z z z z' $'o' 12 $'p' 12 $'q' 12
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'d      g h i d l' $'d' 2
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'    a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t    a b        c d e f   a g g  h h h i j j j k k k l   a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z t t t t t u v w x y z' $'t' 20
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'    x      a b   c d e f   a g g  t' $'a' 2 $'g' 2
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'    a b        c d e  f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u  v w x y h' $'t' 8
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'   g     a a a a b b d d d d f f f g h i  e h i  ' $'a' 4 $'d' 4
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'      x   a   a  b  c d e f  t' $'a' 2
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'    t' $'t' 1
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'o o o o o o  p p p p p p q q q q q q r r r r r r s s s s s  s t t t t t t u u  u  z z z z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'   o t x      a  b c d e f  t t' $'t' 3
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'a b c d e f g    x b  d       g h i  d  c d e f   a t t h i j k l m n o p q r s t  u v w x y z a b c d e f g h i j k l m n o p q r s t u v w x y z a b c d e f g' $'d' 6
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'l m m m  o t x  t    a b c d e f   a g g  t t m m m m m n n n n n n n n n n n n n n o o p p q o o o o o p p p p p p q q q q q q r r r r r s s s s s   s t t t t t t u u z z z z z q r  s' $'n' 14
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'  o o o o       a a a a b b d d d d f f  f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z d e f   a t t     a a a' $'a' 10 $'t' 10
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'s    a b         c d e f   a g g h h h i j j j k k k l l l l m n o p  v w x y ' $'l' 4
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'  o o o o        a a a a b b d d d d f f  d e f    a g g  t t  o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z d e f   a t t' $'t' 10
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'l m m m m  p  p q o o o o o o p p p p p p q q q q q  q r r r r r r s s s s s s t t t  z z r s' $'p' 8
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'x y a a a b  b d d  j j j j k k k k l    x b     a  b  c d e f    a g g  t t l l l m n p q r r r s s s s s s s t t t t t t t t v w' $'t' 10
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'l m m m m m m m m n o q q r r s' $'m' 8
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'    x     x  g    a g g t     a b  c d e f   a g g t' $'g' 5
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'  o o o o   d     a a a a b b d d d d f f  f g h i    x      a b c d e f   a g g  t t o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u z z z z z d e f   a t t' $'t' 10
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'     x      a b  c d e  f   a g g  t t' $'a' 2 $'g' 2 $'t' 2
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'  x y z x y z x y z x y z x y z x y z x y z x y z x  x      a b  c d e f   a  g g t' $'x' 10
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'o o o o o o p p p p p p q q q q q q r    x b     a  b  c d e f   a t t u  z z z z z' $'o' 6 $'p' 6 $'q' 6
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'   e c d e f   a g g t    a b        c d e f   a g g  h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t      a a a a b b d d d d f f f g h    a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z' $'t' 17
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'    x      e c d e f   a g g t    a b        c d e f   a g g  h h h i j j j k k k l l l l m n o p q r r r s s s s s s s t t t t      a a a a b b d d d d f f f g h    a b        c d j j j k k k l l l l m n o p q r r r s s s s s s s t t t t t t t t u v w x y   t  t t t u v w x y z   a b c d e f   a g g    t' $'t' 18
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'  o t x  t    a  b c d e f   a g g  t t' $'t' 4
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'a b c d e  f g h i j k l m n o p q r s t u v w x y z a b c d e f g    x      a b  c d e f   a g g  t h i j k l m n o p q r s t u v w x y z a b c d e f g' $'a' 5 $'g' 5
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s  s t t t t t  t u u u  z z z z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'o o o o o o p p p p p p q q q q q  q r s s s s t t t  z z' $'o' 6 $'p' 6 $'q' 6
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s o o o o o o p p p p p p q q q q q q r r r  z z s t t t z z z z' $'o' 12 $'p' 12 $'q' 12
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'o o o o o o p p p p p p q q q q q q r r r r r r s s s s s s t t t t t t u u u u u u  v v v v v v w w w w w w x x x x x x y y y y  z z' $'o' 6 $'p' 6 $'q' 6 $'r' 6 $'s' 6 $'t' 6 $'u' 6 $'v' 6 $'w' 6 $'x' 6
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'    a b        c d e f   a g g  h h h i j j j k k k l l l l m n o p q  r r r s s s s s s s t t t t t  t t t u v w x y z' $'t' 8
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'d       g h i  d' $'d' 2
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'      g h' $'g' 1 $'h' 1
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'    x      a b  c d e f     a b        c d e f   a g g h h h i j j j k k k l l l l m n o p q r r r s s s t t t t t t t t u  v w x y g  a g g   t' $'t' 9
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'x y a a a b  b d d  j j j j k k k k l    x b     a  b  c d e f    a g g o o o o o o p p p p p  p q  q q q q q r r r r r r s s s    x      a b c d e f   a g g  t t s s  y y y z z z z z t t l l l m n p q r r r s s s s s s s t t t t t t t t v w' $'s' 12 $'t' 12
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $' p p q q r  r r s s  s t t t u u u v v w w x x y y z z    a a a a b b d d d d f f f g h i  ' $'a' 4 $'d' 4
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
