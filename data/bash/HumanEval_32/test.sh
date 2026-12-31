source ./solution.sh

# is_zero X COEFF...: succeeds if X is a zero of the polynomial
# f(x) = COEFF[0] + COEFF[1] * x + ..., that is:
#   - |f(X)| <= 1e-4, or
#   - f(X - d) and f(X + d) have opposite signs, or one of them is 0,
#     with d = 1e-6 * max(1, |X|).
# The terms are added left to right, in doubles.
is_zero() {
  local number='^[-+]?([0-9]+\.?[0-9]*|\.[0-9]+)([eE][-+]?[0-9]+)?$'
  [[ $1 =~ $number ]] || return 1
  # gawk -M with the default precision of 53 bits: a float is a double, and
  # x ^ i is correctly rounded. "* 0.5 * 2" makes a float of an integer
  # (exactly as a conversion to a double), so that no sum is an exact
  # integer sum of any size.
  gawk -M -- '
    function value(x,    i, c, p, sum) {
      sum = 0.5 - 0.5
      for (i = 2; i < ARGC; i++) {
        c = ARGV[i] * 0.5 * 2
        p = x ^ (i - 2) * 0.5 * 2
        sum = sum + c * p
      }
      return sum
    }
    BEGIN {
      x = ARGV[1] * 0.5 * 2
      sum = value(x)
      if (sum >= -1e-4 && sum <= 1e-4) exit 0
      a = x < 0 ? -x : x
      d = 1e-6 * (a > 1 ? a : 1)
      lo = value(x - d)
      hi = value(x + d)
      if (lo == 0 || hi == 0) exit 0
      if ((lo < 0 && hi > 0) || (lo > 0 && hi < 0)) exit 0
      exit 1
    }' "$@"
}

# check CASE EXPECTED COEFF...
check() {
  local c=$1; shift
  local expected=$1; shift
  local got
  got=$(find_zero "$@")
  if ! is_zero "$got" "$@"; then
    printf 'case %s: find_zero %s: got %q, which is not a zero of these coefficients (expected a zero such as %s)\n' \
      "$c" "$*" "$got" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 -5.0 -10 -2
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 1.6679422344071086 -3 -6 -7 7
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 -2.6666666666666665 8 3
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 -1.25 -10 -8
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 0.3763741272657057 -3 6 9 -10
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 2.4815587522079756 10 7 3 -3
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 0.7057115511709099 8 -2 -10 -5 3 1 -2 -6
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 0.12543848593595794 1 -7 -8 2
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 -1.0 1 1
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 -0.8164280553160108 -9 4 7 -7 2 -8
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 -1.2766986846872457 10 9 1 8 -4 -8
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 -3.0 -3 -1
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 -0.42857142857142855 -3 -7
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 0.2908351937976529 -2 4 10 1 -5 1 1 -4
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 -1.07310389015689 10 -8 9 10 -5 7
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 -1.4836825707186396 -5 4 2 -2
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 0.10615823036409335 1 -9 -3 -9
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 1.190784602236192 2 -2 -8 -4 8 1
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 -0.8933423025111595 10 5 2 10
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 0.960070610877989 -6 -2 -6 -3 7 7 -2 8
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 1.1312650071522643 8 2 1 -3 -6 6 5 -8
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 -1.1666666666666667 -7 -6
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 -0.26616881903379663 3 9 -8 2
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 -1.2858021693375896 9 4 6 -2 7 -10 -7 7
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 1.0328693958196171 10 1 -7 -1 3 -5
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 -0.7015198788268473 -10 -2 6 -5 6 -7 10 -1
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 1.1949840263103098 -6 1 -5 7
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 -9.0 9 1
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 1.5114667445873764 -10 -7 1 -1 -3 -9 -3 8
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 1.6 -8 5
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 1.1666666666666667 7 -6
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 -0.5472144844465354 5 7 -5 -2
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 0.6221469265945829 -4 7 -4 -1 2 10 1 4
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 -2.004351767658384 -7 -3 -3 -8 1 -10 8 7
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 0.6355658373975246 8 -3 -10 -8
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 -0.375 -3 -8
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 0.125 1 -8
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 0.4360396215500477 -2 5 -4 7
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 2.902142910961136 8 8 5 -3
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 0.3945686794027269 3 -4 -7 -7 3 1 3 3
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 -1.0938426014292066 -9 10 10 -7 -9 2 1 -7
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 -0.5930703238279362 -4 -4 7 4
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 0.651387813458446 3 -5 -2 4
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 -0.9312933493196134 -8 4 7 -7
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 -1.4285714285714286 10 7
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 -2.6666666666666665 -8 -3
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 2.0420076280017767 3 5 5 -4
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 -0.6912828061190064 -9 -5 2 -10 2 -2 4 -1
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 -0.7303538546846042 7 5 -6 -4 -1 -4 -9 8
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 0.1111111111111111 1 -9
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 -1.6 8 5
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 -2.408522928295524 -9 6 -8 -5
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 1.125 9 -8
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 0.6666666532827593 2 -7 8 -3
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 1.2670063990533957 8 8 6 1 -2 -4 1 -3
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 -4.721426613958775 2 -6 10 -1 4 1
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 2.5 -10 4
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 1.1428571428571428 -8 7
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 0.9066403799501622 6 -2 -6 1
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 3.0 -3 1
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 0.5266727586362528 -5 4 7 -1 9 10
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 7.0 7 -1
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 -3.0 -6 -2
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 1.0 -7 7
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 -0.3903882210991383 -2 -1 9 -4
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 0.3859218130812834 -4 10 -2 6 5 -2
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 0.8 -8 10
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 -1.901648978305854 -2 -9 -10 1 -6 10 -2 -5
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 -1.1438701575748802 7 3 7 -10 -7 -8 -6 7
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 -0.125 1 8
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 0.3303230498267381 3 -6 -9 -1
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 7.473522339226053 -9 1 -4 -3 -7 1
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 0.6800906584848322 9 -6 -3 -5 -5 3 -10 -5
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 0.5000000002574285 3 -3 -2 -5 -7 2
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 1.6666666666666667 5 -3
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 1.091414272383764 4 1 -1 -3
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 2.117942271455217 -10 -4 2 1
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 0.8199922739620269 -8 -2 1 10 6 2
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 -0.7751167178723505 -10 -7 -2 -5 8 -2
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 0.7777777777777778 -7 9
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 -1.0796475563152408 1 1 3 9 6 -7 2 8
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 -0.2000001230542504 -2 -9 3 -10
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 -0.21122096950972186 1 3 -8 1
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 -3.6929551973151455 -7 -1 6 -1 3 1
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 0.1700721777911341 -1 7 -6 -4 3 2 -5 9
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 -0.2187870224956706 2 7 -10 -1 -1 -4
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 2.018535319876459 8 9 10 1 4 4 4 -4
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 -0.7318775289282917 -5 -8 -1 6 10 9 1 -8
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 -0.4203806159365355 -1 -3 -4 -6
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 -3.0 -9 -3
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 -1.2079210931679463 9 -8 4 3 10 8 -4 2
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 0.4243726070846436 2 -3 -6 10 -10 -7 3 -3
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 -0.5456791535804649 6 4 -9 7
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 1.5720203886659294 -7 4 -6 4
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 -1.4282609139932103 4 9 6 3 7 4
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 1.3137955382283977 5 4 -2 -3
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 -1.3557374680626677 6 5 10 -3 -2 4
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 -0.3333333333333333 -1 -3
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 0.6961120651027431 1 1 7 -8 -6 -6
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 -0.4350015266201541 5 10 -3 1
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 0.08765110993608646 1 -20 156 -864 2667 -4392 3744 -1440
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 0.0 0 2
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 -1.0 -1 -1 1 1
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 -1.3247187886152572 1 -1 0 1
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 -1.187718733839051 6 -1 2 1 -3 1
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 0.09892473118279571 -1 10 1 1
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 -0.026880431062172767 -1 -36 6 -1440 1 1
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 -12.310957080300778 3744 1 0 2
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 0.0876518285627503 1 -20 156 -864 2667 -4391 3743 -1440
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 0.08765955480418011 1 -20 156 -864 2667 -4391 3743 -4 -1440 -4391
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 0.0 0 -36 0 54 7 54
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 1.5 -3 2
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 0.0 0 -36 0 -3 7 54
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 -1.2319217662490156 -20 156 -864 2667 -4391 3743 -4 -1440 -1440 -4391
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 -1.0427678679212786 6 1 -1 2 1 -3 -4 1
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 -1.0000000433947065 6 1 -1 2 1 -2 -4 1
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 0.0 0 0 6 -1
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 0.0 0 -36 0 -4 7 54
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 3.013477073559148 2667 6 1 -1 -2 -4 1 -1
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 0.0 0 -1 -36 6 -1440 1 1 -36
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 5.25961050782721 6 -1 -4392 2 1 -3 1 1
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 -0.2752700060363878 -36 -20 6 -1440 1 1
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 -0.1789964601028071 2 5 -36 1 54 7
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 124 0.0 0 -36 0 4 -4 7 54 7
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 -0.2956779104314713 -36 6 6 -1441
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 0.0 0 -1 0 1
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 5.035609876270756 2667 6 1 -1 1 -1
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 0.0 0 6 -1440 1 1 -36
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 -40.00479101796987 -36 6 -1440 -36
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 131 -0.9679272934146625 6 1 -1 1 -3 -4 1 6
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 -12.059193544116292 -4392 -1 6 -2
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 -0.999571390253503 2667 6 1 -1 -2 1 -1 2667
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 -0.279583081619898 6 -1 2 1 -3 3744
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 0.08592245940460468 1 -1 0 -1441
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 1.7963219840368871 -4 -1 0 1
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 0.0 0 -1 1 1
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 9.993842479732482 -4392 -20 6 4
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 -0.5 1 2
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 1.0539274665497185 6 -1 -4392 2 1 3743 1 1
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 -0.5222723524388438 5 10 7 10 -3 1
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 143 0.08765104090435215 1 -20 156 -864 2667 -4392 3743 -1440
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 0.0 0 -1 -36 6 -1440 1 1 -36 0 1
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 0.4698598482945698 -3 6 -2 6
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 148 -10.10871065774252 1 -1 10 1
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 0.4908906634053691 -3 6 -2 6 -2 -2
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
  check 150 -0.28204015546382133 6 -2 2 1 -3 3744
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 153 3.6952282777127046 6 -1 -4392 2 1 1 1 6
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 -1.7050011720152574 6 2 1 -3 1 2
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 0.0 0 -36 0 -4 -5 7 54 -36
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 0.0 0 -36 0 -3 -5 7 54 -36
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 157 -0.23739246939517453 -36 -19 6 -1440 3743 1
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 -0.5128118794785461 5 10 1 1
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 160 -2.4337642991974264 6 2 1 -3 1 1
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 0.16666666666666666 6 -36
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 -0.00022775556742004268 -1 -4391 -1440 0 0 -4391
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 166 0.0 0 -4 0 -4 6 54
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 -0.15960655634153423 2 7 -36 0 54 7
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 3.7038807193975494 6 -1 -4392 2 1 0 1 6
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 3.7038682771815767 7 -1 -4392 2 1 0 1 6
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 0.0 0 -3 4 7 54 -36
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 -0.725666737291203 6 10 1 -1 2 1 1 -2 -4 1
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 -0.9996249061964145 2667 6 1 -1 -2 1 0 2667
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 174 0.13592995267624453 -20 156 7 -3 -4391 3743 -4 -1440 -1440 -4391
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 -0.7997218514303636 6 5 10 7 10 -3 -37 1
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 0.1923322178554387 6 1 -1 -864 1 -36 -2 -4
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 3.717098467380883 7 -1 -4392 -19 1 0 1 6
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 0.0 0 2 0 1 54 7
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 180 0.0 0 0 0 0 0 1
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 0.0 0 -3 0 1
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 0.0 0 0 0 0 0 0 0 0 0 -10
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 0.0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 0.7470540755685257 1 -2 3 -4 5 -6 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 0.17509038597365037 -300 21000 -630000 9450000 -78840000 395580000 -1186740000 1935360000 -1663750000 725760000
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 -0.5459242539281914 -2 -5 -10 -17 -26 -37
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 -0.5459242539281914 2 5 10 17 26 37
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 0.0 0 2 0 3 0 4 0 5
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 5.729149434497905 9 -7 3 2 8 -4 -10 6 5 -1
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 193 0.0 0 0 -1186740000 1
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 0.7327024614607108 1 -2 3 -4 5 -6 7 -8 9 -11
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 1.113014636061806 1 3 10 -4 5 -6 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 1.1816808514865689 1 3 10 -4 4 8 2 -6 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 198 -0.5739001515549846 2 5 17 26 4 4
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 -0.9248819991566677 2 5 10 17 26 17
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
  check 200 -0.6527869018674961 3 5 17 26 4 4
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 -0.2484578818328632 2 5 -6 26 4 4
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 5.898489322406963 9450000 9 -7 3 2 8 2 -4 -10 6 5 -1
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 5.897891162989776 9450000 9 -7 3 2 8 1 -4 -10 6 5 -1
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 -1.8906678814142326 5 17 26 3 4 4
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 5.902387859881303 9450000 9 9450000 -7 3 2 6 8 2 -4 -10 6 5 -1
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 -0.5796651080897091 2 5 10 17 26 37 10 2
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 208 -3.665723089670468 9450000 9 3 2 8 2 -4 -8 -10 6 -1 5
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 -0.4833255278784593 -2 -5 -10 -17
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 211 -2.094796793706258 2 2 26 3 4 4
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 5.897688242113599 9450000 9 -7 3 2 6 1 -4 -10 6 5 -1
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 0.8210131082675783 1 -2 4 -4 5 -6 7 -8 9 -11
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 5.729154043920292 9 -6 3 2 8 -4 -10 6 5 -1
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 -0.6899567475717312 5 17 26 3 4 26 4 26
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 -1.0000001953601731 9450000 6 9 -7 3 2 8 2 -4 -10 7 5 -1 9450000
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 17.3124550475086 9450000 9 -7 3 2 6 1 -4 -10 6 17 -1
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 -0.2836797141610737 -1 -3 1 -3
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 220 -0.9999998697597553 9450000 9 -6 3 -7 2 6 1 -4 -10 6 5 -1 9450000
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 0.0 0 2 -630000 3 0 4 0 5
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 -0.9226778791152658 9 -6 3 2 8 -4 -10 26 6 5 -1 8
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 -1.0 9450000 9 -6 3 -7 2 6 1 -4 -10 6 -11 -1 9450000
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 1.166730084177469 26 -2 4 -4 5 -6 7 -8 9 -11
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 226 -0.5178219626443163 -2 -5 -11 -17
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 5.897890240743194 9450000 -2 -7 3 2 8 1 -4 -10 6 5 -1
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 0.0 0 0 0 -4 0 1
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 -0.3853553170647028 26 1 3 -4 5 -10 7 21000 -8 9 -10 26
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 -0.7646575582441326 1 3 10 -4 -3 5 -6 7 -8 9
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 0.19038947452065735 -5 26 1 3 -10 -4 5 -10 7 21000 -8 9 -10 26
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 -0.9284016805579992 9 -6 4 2 8 -4 -10 26 6 5 -1 8
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 1.5873015873015873e-06 1 -630000 3 -4 5 -10 7 -8 -8 9 -10 26
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 -0.8486830407749522 9 -6 -8 2 8 -4 -10 26 6 5 -1 8
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 -1.0000000732600918 9450000 6 9 8 3 2 8 2 -4 -10 7 5 -1 9450000
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 -1.1221055003177514 1 3 10 -4 5 -6 7 -8 9 9 -10 9
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 -1.000000415140824 9450000 6 9 -7 3 2 8 2 -4 -10 7 -22 -1 9450000
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 0.06079481887265221 9 -6 -8 2 -630000 -4 -10 26 6 5 -1 8 10 -8
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 1.5873015873015873e-06 1 -630000 3 -4 5 -10 7 -8 -8 9 -10 26 5 -10
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 -2.9061917837411917 2 5 10 26 37 10
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 -0.38530897935358976 26 1 3 -4 4 -10 7 21000 -8 9 -10 26
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 0.9387715798839086 1 3 10 -4 5 -6 7 -8 9 -10 -8 -8
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 0.0 0 2 0 2 0 4 0 5
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 7.14926290058329 9450000 9 -7 3 2 1 -4 6 5 -1
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 0.09570808786613672 9 -7 2 8 -4 -10 6 5 -1186740000 -1
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 6.027365935970987 9450000 -2 -7 3 2 8 1 -2 -4 6 5 -1
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 -1.0000000244201048 9450000 9 -6 3 -7 2 6 1 -4 -10 6 -11 -1 9450000 9 6
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 -0.8908393230030833 1 -2 4 -4 5 7 -8 9
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 -0.23241393638551022 1 3 -4 5 -6 7 -8 9 -11 -6
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
  check 250 -1.9689693015892136 5 10 17 26 37 10 2 2
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 3.011631720480615 -10 10 0 -83 0 0 0 1
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 -1.1084579746969052 1 3 4 -4 5 -6 7 -8 9 9 -10 8
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 1.2745307907851684 -300 -6 4 2 8 -4 -10 26 6 5 -1 8
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 -0.9999999918599795 9450000 9 -6 3 -7 2 6 2 -4 -10 6 -11 -1 9450000
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 0.534706246036787 -11 5 10 17 26 17
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 -0.017440952634088524 -2 -5 -10 -17 -26 -1186740000 -37 -1186740000
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 -2.344060747978516 9 -6 21000 2 8 -4 -10 26 6 5 -1 8
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 -0.7469291874230286 2 5 26 37 10 2
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 -1.1945763425538987 9 -7 3 2 8 -4 -10 6 5 -1 -1 2
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 1.2179657600280238 1 3 10 -4 5 8 2 -6 7 -8 9 -9
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 -11.482057030882961 2 5 10 17 26 37 26 2
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 0.0 0 -78840000 0 3 0 4 26 5 0 26
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 -0.04101613212295667 2 5 -6 26 -630000 4
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 0.9652944878329875 1 -2 4 -4 5 -6 7 9 -11 -4
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 2.9360469310675854 9450000 9 -7 3 2 8 2 -4 -10 6 5 -1 6 -10
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 -1.4655712173592748 -2 -5 -10 6 -17 -26 -1186740000 -37 -1186740000 -1186740000
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 -0.4079231066606431 -2 -5 -4 -10 -17 -37
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 -0.07366840251514217 2 5 -300 10 17 26 37 10 2 10
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 -1.0000001872201598 9450000 6 9 -7 3 2 8 2 -4 -10 6 5 -1 9450000
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 0.0 0 0 0 2 0 1
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 271 -1.4908516055875025 5 17 26 3 4 -6 26 4 26 26
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 -0.5154673591639428 2 6 17 26 4 4
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 -0.3604592161872438 17 6 9 -7 3 2 8 2 -4 -10 7 -22 -1 9450000
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 0.0 0 1 2 -3 -630000 3 0 4 0 5
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 -2.3440476479552648 9 -6 20999 2 8 -4 -10 26 6 5 -1 8
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 -0.3960021902905575 2 5 10 17 -7 37
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 1.3781133167668724 -300 -6 2 2 8 -4 -10 -6 6 5 -1 8
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 1.3992023469925534 1 3 80 -4 5 8 2 -6 7 -8 9 -9
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 -1.0000004232808333 9450000 6 9 -7 4 2 8 2 -4 -10 7 -22 -1 9450000
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 -0.10995065356385858 26 6 1 3 -4 5 -6 7 -1186740000 21000 -8 9 -10 21000
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 0.0 0 2 0 3 -4 0 4 8 5 -5 0 -5
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 0.0 0 0 2 0 0 1
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 1.24639971101275 -300 21000 -630000 9450000 -78840000 -6 -1186740000 1935360000 -1663750000 725760000
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 -2.061094622289427 26 1 2 80 -4 5 8 2 -6 7 -8 9 -9 -8
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 286 1.0273102504113836 1 3 5 -6 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 -0.641380217817809 5 10 17 37 26 2
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 -1.699958805224867 9450000 6 9 -7 3 2 8 2 -4 -78840000 6 5 -1 9450000
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 0.9393895300020506 26 -2 4 -4 5 -6 -26 -8 9 -11
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 -0.09668465417043581 1 10 -3 5 -6 7 -8 9
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 292 -0.38737619446311455 27 1 3 -4 4 -10 7 21000 -9 9 -10 26
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 -3.7597274923300157 2 10 26 4 37 10
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 2.4077116560402225 -630000 3 -4 5 -11 7 -8 -8 9 -10 37 26
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 0.0 0 2 0 3 -4 0 4 8 5 -5 0 -5 -5 3
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 1.0194917057335786 1 3 10 -9 -4 5 -6 3 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 0.0 0 -37 -78840000 0 3 0 4 26 0 26
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 -0.8253145957454253 2 3 4 4
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 -0.2573697512579964 -2 -7 3 2 8 1 -2 -4 5 -1
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
  check 300 -2.9872853665027503 9450000 5 9 3 2 8 2 -4 3 -8 -10 6 -1 5
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 10.476754533045337 -630000 2 -630000 3 0 4 0 5
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 1.432399620368445 1 3 80 -4 17 8 2 -6 7 -8 9 -9
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 1.148637756878802 9 -6 3 2 8 -4 -10 6 5 -1 2 -6
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 -2.1353397737473174 2 -6 26 4 4 4
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 306 -0.19528378809233582 1 4 -4 7 -8 9
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 -0.9999999990169147 -2 -5 -10 6 -17 -26 -1186740000 -37 -1186740000 -1186740000 -26 -1186740000
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 -0.07366837560225578 2 5 -300 10 17 26 37 10 2 20999
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 0.0 0 2 0 0 3 -4 0 4 8 5 -5 0 -5 -5 27 3
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 0.0 0 0 0 0 0 0 0 0 0 26 0 0 0 0 1 1
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 -3.174603174603175e-07 3 9450000 5 17 26 4
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 1.1714899909141792 -300 3 -6 4 2 8 -4 -10 27 26 6 5 -1 8
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 -0.07361741842500544 2 5 -300 17 26 17
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 -0.9999998778997338 9450000 9 -6 3 -7 2 6 2 -4 4 6 -11 -1 9450000
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 317 0.3371337789842996 -300 21000 -630000 9450000 -78840000 -6 37 1935360000 -1663750000 725760000
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 319 0.546014278312076 -10 10 0 27 0 0 0 10
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 -2.9496641120244247 27 5 10 26 37 10
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 322 0.000843451274783286 1 -2 4 -1663750000 5 3 -1 9
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 -0.129061171465517 2 16 6 17 9 26 4 4
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 0.015768585576767354 1 10 -3 5 -6 -1186740000 9 7 -8 9
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 -3.174603174603175e-07 3 9450000 -1 17 26 4
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 -0.0736165749518459 2 5 -300 17 26 37 10 2
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 0.0005849711305693053 27 -37 -78840000 0 3 0 4 26 0 26
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 328 -3.8844379083769205 1 -2 3 -4 5 -6 7 -8 9 3
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 330 -0.36048927052403407 17 6 9 -7 4 2 8 -4 -10 7 -7 -22 -1 9450000
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 -0.6528011083876162 -2 -3 -11 -17
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 -1.0000002116368185 17 -6 6 9 -7 4 2 8 -4 -10 7 -7 -22 -1 9450000 9450000
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 -1.000000016280084 9449999 9 -6 3 -7 2 6 1 -4 -10 6 -11 -1 9450000 9 6
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 0.0 0 2 -630000 3 1 0 0 5
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 0.0 0 2 0 3 0 4 8 5 -5 0 -5 5
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 0.0 0 -6 -8 2 8 -4 -10 26 6 5 -1 8
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 -0.33030454145497606 -300 21000 -630000 9450000 -78840000 9449999 395580000 -1186740000 1935360000 -1663750000 725760000 -1186740000
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 0.34127560145126634 -26 9 -6 3 -7 2 6 -4 -10 6 -11 -1 9450000 -26
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 -1.5338373758770694 9 -7 3 2 -4 -10 6 5 -1 -1 2 2
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 -0.512313250823589 2 5 9 17 26 37
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 -6.661259909470976 2 5 10 26 37 5
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 0.8239889192431975 1 3 10 -4 5 -22 7 -8 9 -10 -8 -8 5 -8
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 -17.795900857532047 2 5 17 26 37 2
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 -1.0952853052070364 -4 1 -2 4 -4 5 -6 7 9 -11 -4 -6
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 2.2069681385603857 3 5 17 26 4 -9
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 347 0.0033333333333333335 1 -300
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 4.987793087536496 9450000 5 9 3 8 2 -4 3 -8 -10 6 -1 5 -1
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 -0.9653828707596185 27 5 26 37 10 26
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
  check 350 0.0 0 -7 0 0 0 0 0 0 0 0 26 0 0 -1 1 1
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 -2.6520884482032887 -630000 3 5 -11 7 -8 -8 9 -10 37 26 -10
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 -0.6815088864662953 -2 -3 -11 -16
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 354 10.47317383480969 -630000 2 -630000 2 10 4 0 5
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 -1.1198323957713934 1 3 10 -4 5 -6 8 7 10 -8 9 9 -10 9
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 -0.5000000000301613 -2 -5 -11 -18
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 -1.010715854936165 9 -6 3 2 8 -4 -10 6 7 5 -1 2 -6 3
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 1.4729385880464159 9 -6 3 2 8 -4 -10 -4 6 -5 5 -1
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 -0.13333333333333333 -2 -15
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 -1.0882039695992465 2 10 26 17
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 0.0 0 -4 0 0 2 0 1 1
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 -0.3089562991224795 2 5 3 26 4 4
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 364 -0.2809922124567525 9 -6 21000 2 8 -4 -10 26 6 5 -1 1935360000
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 -1.2177639468692476 2 2 26 3 -10 4
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 1.137963787375853 1 3 10 0 -4 5 -6 3 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 0.0 0 2 -630000 3 16 4 0 5
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 0.0008434512747832859 1 -2 4 -1663750000 5 -4 -1 9
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 -0.3850429813410197 26 1 2 -4 5 -10 7 21000 -8 9 -10 26
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 -1.000000154660365 9450000 9 -6 3 -7 -18 6 2 -4 -10 6 -11 -1 9450000
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 0.00047621315300728606 -10 20999 0 -1 0 0 0 1
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 1.229331858062003 9 -6 3 8 -10 6 5 -1 2 -6
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 0.0 0 2 0 80 0 4 0 5
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 -0.05437924670999594 -300 -300 21000 -630000 9450000 -78840000 -6 37 1935360000 -1663750000 725760000 -300
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 -0.49367193482909716 2 5 -300 10 17 26 37 2 20999 37
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 0.2756710776301124 -26 9 -6 3 -7 2 -4 -10 6 -1 9450000 -26
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 1.015960263332632 9 -7 3 2 8 -4 -10 -3 6 5 -1 -7
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 -0.6742558237587978 26 1 2 80 -4 5 8 2 -6 7 -8 9 -9 -8 -8 7
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 0.5134268332440799 -11 5 10 25 26 17
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 2.0683668375269484 1 3 10 -4 -7 -3 5 -6 7 -8 9 -3
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 1.8946799633108025 9 -6 2 8 -4 -10 26 6 5 -1 8 -6
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 382 1.1183141216670036 1 3 10 0 -4 5 -6 3 7 -9 9 -10
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 384 -2.3011595258841133 8 -16 26 3 4 4
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 -0.0543792467099166 -300 -300 21000 -630000 9450000 -78840000 -6 36 1935360000 -1663750000 725760000 -300
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 1.0434608090205786 1 3 10 -4 5 10 7 -8 9 -10 -8 -8
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 1.0422375426360488 26 -2 4 -4 5 -6 -8 9 -11 -6
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 389 5.828232261723868 9 -7 3 2 8 17 -10 6 5 -1
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 -2.9702535868305366 -5 -2 -5 -11 -18 -5
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 0.0 0 1935360000 0 3 0 4 26 5 0 26
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 -2.973340421305587 -6 -2 -5 -11 -18 -5
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 0.06079481887267009 9 -6 -8 2 -630000 -4 -10 26 6 5 -1 -15 10 -8
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 2.154399055594508 5 17 26 3 4 -6
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 5.897729083432785 9450000 9 -7 17 2 6 1 -4 -10 6 5 -1
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 -0.05437924668260829 -300 -300 21000 -630000 9450000 -78840000 -6 37 1935360001 -1663750000 725760000 -300 725760000 -300
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 0.4727622564009544 1 -2 3 -4 5 -26 7 -8 9 3
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 399 -2.0 -2 -1
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
  check 400 0.8563786651224601 3 5 17 26 4 -83
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 -0.051021445889027545 3 5 17 21000 4 -9
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 -1.0000002035001887 9450000 6 9 -7 3 2 8 2 -4 -10 7 4 -1 9450000
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 0.0019636973677250934 9 -7 3 -1186740000 2 8 17 6 5 -1
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 -0.07361644581708267 2 5 -300 17 26 17 -300 26
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 406 -0.22554025571562075 1 2 3 5 -6 7 -8 21000 -10 5
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 -0.0736683756015033 2 5 -300 10 17 26 37 10 2 20999 -10 2
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 -0.01750319069760856 -2 -5 -10 -17 -26 -1186740000 -1186740000 -26
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 0.8271583621080975 1 -2 3 -3 5 -6 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 7.14926250477305 9450000 8 -7 3 2 1 -4 6 5 -1
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 0.8871767884179983 1 -2 3 -3 5 -6 7 -8 9 -10 5 -3
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 0.2755860233474346 9 -6 -8 6 -630000 -4 -10 26 6 395580000 -1 -15 10 -8
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 1.2872738985265073 -300 -6 4 -11 8 -4 -10 26 6 5 -1 8
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 0.0 0 -4 0 0 1 2 0 1 0 80
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 -0.18963573700895797 1 4 -4 16 7 -8 9 -8
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 0.0 0 2 0 3 0 5 0 26 9450000 -18
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 1.4280840227692182 9 -6 2 8 -4 -10 26 6 5 -15 -1 8 4 -6
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 5.418540589369122 27 1 3 -4 4 -10 7 7 21000 -9 9 -10 26 -9
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 0.6792063086944856 -26 9 -6 3 2 -630000 6 -4 -10 6 -11 -1 9450000 -26
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 0.0 0 2 0 3 -4 0 4 8 5 -5 25 -5
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 1.1579490435316253 26 -2 4 -4 4 -6 7 -8 9 -11
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 424 -0.07362465161707288 2 5 -300 16 26 37 10 2
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 -1.7904382901365838 2 2 16 3 4 4
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 0.9123136001758723 1 3 5 -6 7 -8 -10 5
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 -2.98742229312026 9450000 5 9 3 2 -15 2 -4 3 -8 -10 6 -1 5
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 -0.0004728238117990442 -300 -630000 9450000 -78840000 9449999 395580000 -1186740000 1935360001 1935360000 -1663750000 725760000 -1186740000
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 0.0 0 -630000 3 16 4 0 -630001 5
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 -3.174603174603175e-07 3 9450000 -1 16 26 4
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 -0.8742137505993305 1 3 10 10 -4 5 -6 3 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 433 0.0 0 0 0 -4 0 5
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 -0.07366837584069015 2 5 -300 10 17 26 37 9 2 20999
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 0.0 0 -78840000 3 0 4 26 -1663750000 5 0 26
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 0.16235281930866205 1 -6 -1 0 0 0 26 0 0 -10
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 438 0.00028571428571428574 -6 21000 3 2 8 -4 26 6 5 -1 1935360000 26
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 -0.07366837260161659 2 5 -300 10 17 26 36 9 2 20999
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 440 -0.8700002424292173 9 -7 3 2 8 -4 -10 -3 6 80 5 -1
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 0.0008434512747832863 1 -2 4 -1663750000 5 -4 -1 -3
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 -1.2774676547440378 9 -6 3 2 8 -4 -10 -4 6 -5 4 5 -1 3
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 -1.0000004477009652 9450000 6 9 -7 3 2 8 2 -4 -10 6 -27 -1 9450000
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 0.09570808650930328 9 -7 2 8 -4 -10 6 -8 -1186740000 -1
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 2.139583178524197 5 17 25 3 4 -6
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 1.0362779015329158 26 -2 4 -5 5 -6 -8 9 -11 -6
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 -4.7719855054734595 -2 -3 -11 -15 -17 -3
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 1.0209971460966847 1 3 4 -4 5 -6 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 0.01668284346552921 5 -300 17 26 17 -300 26 26
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
  check 450 1.836604948449632 9 -6 2 8 7 -10 26 6 5 -1 7 -6
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 0.560373818860445 -11 5 10 17 26 -9
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 0.06864945369845278 9 -7 2 -4 -10 6 -8 -1186740000
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 0.0 0 0 2 0 1 1
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 0.0009448250906302011 1 1 0 -1186740000 1 -1186740000
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 456 -1.826783325663966 2 2 6 17 26 4 4 4
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 -3.092258179194818 80 -11 5 10 17 10 26 -9 10 5
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 -0.5405726943607678 -2 -5 -10 -17 -26 -38
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 -0.3111264927626728 2 5 3 26 4 4 26 4
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 -0.6133234179460287 5 10 17 38 26 2
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 -0.9756489293364773 1 3 10 -4 5 -6 3 7 -9 9 -10 -6
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 -0.07366837894035135 2 5 -300 10 17 26 37 -4 2 20999
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 -0.8730127576718605 -27 4 -4 16 7 -8 9 -83
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 0.4967398160914861 -8 2 9 17 26 37
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 -0.6823278039465127 1 1 0 1
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 -1.0693522745359416 9 -6 3 2 8 -4 -10 -4 7 5 -1 2 -6 3
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 -1.4066947829450651 -26 -1 26 0 3 0 5 0 26 5 -1 0 0 4
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 0.0005849711305693066 27 -37 -78840000 0 4 0 4 26 0 26
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 -0.11950056082267327 5 17 26 3 4 -6 4 9450000 26 9450000
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 0.8718687782435086 1 3 4 -10 5 -6 7 -8 9 -10
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 0.985029716311757 9 -6 2 8 -4 -10 6 5 -1 -10
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 0.2848543405095187 1 -2 -6 3 -3 5 -6 7 -8 9 -10 5 -3 3
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 -0.9999999918599797 9450000 9 -6 3 -7 2 6 1 -4 -10 5 -11 -1 9450000
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 -0.8258335212963668 -4 1 -2 4 -4 -26 -6 7 9 -11 -4 -6
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 1.1612913909014462 1 3 10 -4 4 8 2 -6 7 -8 8 -10
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 -0.07366852433574356 2 5 -300 10 17 25 37 -300 -4 2 20999 37
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 0.6822619029413265 -26 9 3 2 -630000 6 -4 -10 6 -11 -1 9450000 -26 -630000
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 2.361960065188891 1 3 5 -6 7 -8 26 -10
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 -0.2490666710552679 2 5 -6 26 6 4
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 0.06036913535825374 9 -10 -8 2 -630000 -4 -10 26 6 5 -1 -15 10 -8
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 482 -2.3465896321352457 9 -6 20999 2 8 -5 -4 26 6 5 -1 8
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 -0.384142820095581 26 1 3 -4 4 -10 7 21000 9 -10 26 21000
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 -0.30817332504689704 2 5 3 27 4 4 26 4
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 1.6852891113470517e-09 2 -1186740000 26 3 -10 4
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 0.4915363118189463 -11 5 27 17
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 1.1533061399049718 1 3 10 -4 3 8 2 -6 7 -8 8 -10
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 0.2848542545172484 1 -2 -6 3 -3 5 -6 7 -8 9 -10 5 -3 -3
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 -0.3532547371359646 -2 -6 -4 -10 -17 -37
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 -0.07361644903831517 2 5 -300 17 26 17 -299 26
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 -0.9637550647875017 -6 -2 -15 -11 -5 -15
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 492 0.00028571428571428574 -6 21000 2 8 -4 -10 26 -300 -37 5 -1 1935360000
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 0.5859513700256415 -8 5 -300 10 17 26 26 36 9 2 20999 9
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 0.9602952973878143 -26 2 16 3 4 4
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 -1.880302268168891 4 17 26 3 4 4
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 -0.3876841664215098 26 -2 3 -4 5 -6 7 21000 -8 9 -10 7
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 13.091719521058346 26 1 -2 3 -4 6 -6 7 21000 -8 9 -10
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 0.11020581408675346 26 -2 4 -5 5 -6 -8 9 -1186740000 -7 -11 -6
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 -1.0004268866305837 26 1 3 -4 4 -10 21000 9 -10 21000
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
  check 500 -6.34920634920635e-07 6 9450000 9 -6 -7 2 6 1 -4 -10 6 -11 -1 9450000 9 6
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 502 -1.0 1 1 1 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 0.6685233265271321 -4 7 -4 -1 2 10 -1 -4
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 0.0 0 5 0 4 0 -3
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 0.0 0 0 0 0 0 0 -3 0 0 0 -10 -3
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 -1.2707940171564798 9 -6 3 2 8 -4 -10 6 5 -1 2 3
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 0.34729635316386803 1 -3 0 1
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 0.0 0 2 0 3 1 4 0 5
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 0.17512599177964117 -300 21000 -630000 9450000 -78840000 395580000 -1186740000 1935360000 -1663750000 725760000 9450000 -630000
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 0.0 0 5 10 17 26 37
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 5.561291981100573 9 -7 3 2 8 -4 -10 5 5 -1
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 0.5015178169368306 1 -2 3 -4 -6 7 -8 9 -10 3
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 0.0 0 2 0 5 1 4 0 5
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 0.0 0 2 0 3 1 0 0 5
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 -0.07382122524916646 9 4 -6 3 2 8 -4 725760000 -10 6 5 -1 2 3
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 0.0 0 2 0 6 1 4 0 5
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 0.4985511146109586 1 -2 3 -4 -6 7 -8 9 -10 -3
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 -0.35743623742995195 -2 -5 -10 -37 -17 -26 -37 -5
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 -0.12798862608245573 -2 -17 -10 3 -26 -37
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 0.0 0 0 0 -1 0 1
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 1.0000000004319263 9 -7 3 2 8 -3 -4 -10 6 5 -8 -1
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 0.49756624822288065 1 -2 3 -4 -6 7 -9 9 -10 3
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 0.4833209751708676 1 -2 3 -4 -6 7 -8 -2 -10 3
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 -0.6505040365341035 -300 21000 -630000 9450000 -78840000 -300 -1186740000 -1663750000 725760000 -78840000
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 0.14489952801455072 -1 5 10 17 26 37
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 -1.1888384382382953 9 -6 3 2 8 -10 6 5 -1 2 3 9
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 -0.4770919150025491 -2 -6 -10 -17 -26 -37
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 529 0.5090263979780976 1 -2 3 -4 -6 7 -9 8 9 -10
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 0.3387187669074771 7 -10 -17 -26 -37 -37
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 -0.9698355422791762 9 -7 3 2 8 -4 -10 5 -6 5 -1 8
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 -0.6092612482411652 1 -2 3 5 -6 7 -8 9 -10 -8
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 0.0721205720034339 1 -2 3 -7 -4 -6 7 -8 -1186740000 9 -10 -3
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 -0.5564214901356638 -2 -5 -10 -17 -27 -37
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 0.17512167771396808 -300 21000 -630001 9450000 -78840000 395580000 -1186740000 1935360000 -1663750000 725760000 9450000 -630000
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 -1.278164396460054 9 -7 3 2 8 -4 -10 6 5 -1 2 3
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 0.08827426641682591 -300 21000 -630001 9450000 -78840000 395580000 -1186740000 1935360000 725760000 7 -630000 -1186740000
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 0.0 0 0 0 0 0 0 0 0 0 0 0 -10 0 0 0 1
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 -0.7257656595623371 -2 -6 -10 -7 -26 -37
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 -0.7217843541033326 -5 -10 -17 -27 -18 -7
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 0.004707047938731294 -300 21000 9450000 -78840000 -300 -1186740000 -1663750000 725760000 -78840000 -300
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 -0.4810973495929388 -2 -6 -10 -17 -26 -36
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 2.4284120321686435 -2 3 -3 5 -6 7 -8 9 -10 3
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 544 -0.711959640416942 -2 -6 -10 -7 -26 -38
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 -2.9925215335549638 -2 -6 -10 9 -26 -10
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 -6.696128485733853 2 5 17 26 37 5
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 -0.02338951751578517 -300 21000 -630001 -78840000 395580000 -1186740000 1935360000 -1663750000 725760000 -630000
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 -0.023392794628534157 -300 21000 -630001 -78840000 395580000 -1186740000 -36 1935360000 -1663750000 -630001 725760000 -630000
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 1.0000018110947835 1 -2 3 -4 5 -6 7 -8 9 -5
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
  check 550 -0.43187263715169827 -2 -6 -10 -7 4 -38
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 0.8443622297615769 1 3 5 -6 7 -8 9 -10 -8 -8
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 9.416725706757301 -6 -10 -7 4 -38 4
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 554 -0.0004597263554724856 -2 -6 9450000 -10 -17 -38 -26 -37
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 0.6051780556448757 1 -2 3 5 -6 7 -8 -37 -10 -8
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 -0.023389517516574587 -300 21000 -630001 -78840000 395580000 -1186740000 1935360000 -1663750000 725760000 -630000 -1663750000 -78840000
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 -68.21485410643007 -1663750000 10 17 26 9 -1
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 0.0 0 0 0 -1663750000 0 0 0 0 0 0 -10 -1663750000
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 0.0 0 -1186740000 0 0 0 0 0 -3 0 0 -10 -3
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 -0.6002190527859554 1 -2 3 5 -6 7 -8 9 -10 8
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 0.17512674723302937 -300 21000 -630000 9450001 -78840000 395580000 -1186740000 1935360000 -1663750000 725760000 9450000 -630000
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 -0.863183500655786 -9 1 -2 3 -4 -6 7 -9 9 -10 3 -2
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 -0.838367510473851 2 5 10 4 26 37
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 0.0386243146835278 1 -26 3 -4 -6 7 -9 9 -10 3
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 0.0 0 10 17 26 0 26
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 -68.21512706882596 -1663750000 10 10 26 9 -1
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 0.02777837319024381 1 -36 0 1
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 0.0 0 17 0 26
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 0.0 0 0 0 0 0 0 -10 0 0 -10
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 0.0 0 2 0 3 1 0 1 5
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 -0.9743370341669462 9 -7 3 8 -4 -10 -6 5 -1 8
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 -0.9130269485076518 -9 1 -2 3 -4 -6 7 -9 9 3 -3 -6
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 1.1086015574335162 1 -2 3 5 -6 7 5 -8 9 -10
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 575 0.8805322945945755 9 -7 3 8 -4 -10 -6 -7 5 -1 8 -4
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 0.0 0 10 26 37 0 26
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 0.0 0 0 0 0 -26 1
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 1.0632025034280095 9 -7 3 2 8 -3 -4 -10 6 5 -8 2
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 0.014357474141825834 -300 21000 4 -630001 9450000 -78840000 395580000 -1186740000 1935360000 725760000 7 -630000
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 -0.0760197914882536 -2 -6 -10 -7 -26 -630001
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 0.17512674722921054 -300 21000 -630000 9450001 -78840000 395580000 -1186740000 1935360000 -1663750000 725760000 9449999 -630000
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 583 -5.166997354497355e-10 1 1935360000 3 -7 -4 -6 7 -8 -1186740000 9 -10 -3
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 0.4966918261420203 1 -2 3 -4 -6 7 -8 8 -10 -3
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 -0.5656644078934369 -1 -6 -10 -7 -26 -38
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 0.05522142218457339 2 -36 -4 1
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 1.1444130686975609 1 -2 3 5 -6 7 5 -8 10 -10
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 -0.023389577254018537 -300 21000 -630000 -78840000 395580000 -1186740000 1935360000 1 -1663750000 725760000 1 -630000
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 0.08827426641681362 -300 21000 -630001 9450000 -78840000 395580000 -1186740000 1935360000 725760000 7 -629999 -1186740000
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 0.04632750665163643 -300 21000 -630000 9450000 -78840000 395580000 1935360000 -1663750000 725760000 9450000
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 -0.008378527691372813 -2 -6 4 -7 395580000 -630001
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 -0.07596311919214628 -2 -6 -9 -8 -26 -630002
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 0.0 0 -1186740000 0 0 0 0 0 0 -10 -3
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 0.0726331068588413 -8 4 -6 3 2 8 -4 725760000 -10 6 5 -1 2 3
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 -1.4870888861093583 9 -7 3 2 8 -3 -4 -10 5 -8 2 9
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 0.7206489410490603 1 3 5 -6 -8 9 -10 -8 -8 -6
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 597 -0.2497128540366759 -3 -2 3 3 -6 -3 5 -6 37 -630001 -38 -8 9 -10 3 -10
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 -0.024743338247187885 -300 21000 -630001 -78840000 -36 -1186740000 -36 1935360000 -1663750000 -630001 725760000 -630000
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 1.5951126848920865e-06 1 -630002 1935360000 3 -7 -4 -6 7 -4 -8 -1663750000 -1186740000 9 -10 -3 9
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
  check 600 1.5951126848920865e-06 1 -630002 1935360000 3 -7 -630002 -4 -6 7 -4 -8 -1663750000 -1186740000 9 -10 8 -3 9
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 -1.1411309270284238 9 -7 3 2 8 -4 -10 6 5 5
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 -0.29461883849001824 1 3 -4 -6 7 -8 8 -10 -3 -8
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 -1.6130623077604314 -9 3 5 -6 -8 9 -10 -8 -8 -6
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 0.4177079510447607 -1 2 0 3 1 0 -17 0 5 3
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 0.0 0 9450001 0 0 0 0 -10 0 0 -10
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 0.0 0 0 0 0 0 8
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 1.6921365878856063 -1 2 0 3 -36 0 -17 0 5 3
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 -0.6697724893102126 -2 -6 -10 -3 -17 -37
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 -4.213222778367629e-09 -5 -1186740000 0 0 0 0 0 0 -10 -3
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 -0.00045972635545627296 -2 -6 9450000 -11 -10 -17 -38 -26 -37 9450000
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 8.971053771008108 -2 -6 -10 -7 -26 3
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 0.0 0 9450001 0 0 0 0 -10 0 0 1 -10 -10
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 0.0 0 -8 2 0 3 1 0 1 5 1
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 0.04632747785339615 -300 21000 -630000 9450001 -78840000 395580000 1935360000 -1663750000 725760000 9449999 -630000 1935360000
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 0.0 0 2 0 3 1 1 4 5
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 -0.6017145467657871 -2 -4 -10 -17 -26 -37
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 -1.1144845330504607 1 -2 3 8 -6 37 5 -8 10 -10
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 0.051724295834049604 -2 -17 -10 21000 3 -10 -26 -37
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 -2.7746611002270165 2 -2 3 -4 8 -6 7 -8 9 -10 3 3
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 0.0 0 0 0 0 -1 0 0 -3 0 0 0 -10 -3 -3
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 0.022117196687583756 -2 -4 -10 -17 -26 395580000
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 0.0 0 10 17 26 0 27
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 -1.1211184079318846 9 -7 3 2 8 -4 -10 6 5 6
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 -1.1420929133971702 -17 -6 -10 3 -26 -37
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 1.0767546123788132 1 -2 3 5 -6 7 5 -8 8 -10
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 -8.426445556735258e-10 -1 -1186740000 0 0 0 0 0 -3 4 0 -10 -3
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 628 0.0 0 5 10 18 26 37
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 0.0 0 2 0 5 1 -1663750000 0 5
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 0.019828449532191532 -300 21000 -630001 9450000 395580000 -1186740000 1935360000 -1663750000 725760000 9450000 -630000 -1186740000
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 0.0 0 0 0 0 -630000 1
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 0.0 0 0 0 0 -630000 1 0 1
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 -0.02338960865663902 -300 21000 -630001 -78840000 395580000 -1186740000 1935360000 725760000 -630000 -1663750000 -78840000 -1663750000
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 -0.0233895229274179 -300 21000 -630002 -78840000 395580000 -1186740000 1935360000 -1663750000 725760000 -630000
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 0.026073148428645068 1 -2 3 5 -6 -78840000 27 10 5 -8 10 -10
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 0.0 0 0 0 0 0 -27
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 -1.000000196522804 9450000 -17 -6 -10 3 -26 -37 9450000
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 -0.9587994285221882 -28 -2 -5 -10 -17 -27 -17 -37
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 0.4183971799705861 1 -2 3 -7 -4 -6 7 -8 9 -10 -3 3
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 0.251679230421936 -300 21000 -630000 9450000 -78840000 6 395580000 1935360000 -1663750000 725760000 9450000 395580000
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 642 1.1617492493573909 -1663750000 10 395580000 10 26 9 -1 395580000
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 1.1617492580471367 -1663750000 10 395580000 9 -10 9 -1 395580000
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 0.10592616055101826 9 -6 3 2 8 -630000 6 5 -1 2 3 9
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 -0.8672095544537338 -9 2 -2 3 -4 -6 8 -9 9 -10 3 -2
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 0.0 0 0 -629999 0 0 0 0 0 0 -10
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 0.0 0 0 -7 -1 0 1
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 649 1.4966571661280466 9 -6 395580000 0 3 2 -78840000 8 -10 6 5 -1 2 3 9 -1
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 650 -1.1640210408443344e-06 11 9450001 0 0 0 0 -10 0 0 1 -10 -10
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 5.012466869139458 9450000 -2 3 -4 -6 7 -8 8 -10 -3
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 0.0 0 2 0 1 -1663750000 0 5 5
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 0.49952516619183285 1 -2 3 -4 -6 7 -3 -2 -10 3
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 0.0 0 2 0 10 1 4 0 5
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 0.0 0 -3 0 2
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 -0.008378527691416879 -2 -6 4 -7 395580000 -630000
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 0.0 0 -17 0 0 0 0 -10 0 0 -10
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 0.04614604523073008 -300 20999 -630000 9450001 -78840000 395580000 1935360000 -629999 -1663750000 -301 725760000 9449999 -630000 1935360000
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 -5.559033395229633 -2 -6 -7 4 -38 -7
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 13.04201282531339 -1663750000 10 10 26 9 -1 -1 26
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 -9.730454390642176 -630000 -2 -10 9 -26 -10
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 -0.18741674478088172 -300 21000 -78840000 -36 1935360000 -1663750000 -630001 9450000 725760000 -630000
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 -0.3443234988340114 -2 -5 -9 -37 -17 -26 -37 -17
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 665 -2.0561896805931 1 -2 3 4 -4 -6 7 -3 -2 -10 3 4
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 1.5951126848920862e-06 1 -630002 1935360000 -7 -4 -6 7 -4 -8 26 9 -10 -3 9
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 0.013337236099604821 -300 21000 -1 9450000 -78840000 -300 -1186740000 -1663750000 725760000 -78840000
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 4.808414725770098e-09 8 -1663750000 10 10 26 -1 -1 26
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 0.014299325612076136 -300 21000 4 -630001 9450000 1935360000 395580000 -1186740000 1935360000 725760000 7 -630000
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 1.5951126848920865e-06 1 -630002 1935360000 3 -7 -4 -6 7 -7 -4 -8 -1663750000 -1186740000 -7 9 -10 -3 9
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 -0.6010979284777185 -2 3 4 -4 -6 7 -3 -2 -10 -300 3 4
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 0.0 0 0 0 0 -1 0 1 1
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 0.019838648508797664 -300 21000 -630000 9450000 395580000 -1186740000 -1186740000 -1663750000 725760000 21000
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 0.04753369598089132 1 -2 3 5 -6 7 5 -1663750000 9 -10
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 -0.39312368565346617 -2 -6 -8 -7 4 -38
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 0.0 0 0 0 -26
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 -0.3203623663078556 -2 -6 -9 -8 -26 -300
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 0.0 0 0 0 0 -629999 -1
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 2.4515757583523056e-05 1 -2 -1663750001 4 -4 -6 7 -3 -2 -10 3 4
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 -0.026840857732557864 -1 -37 10 17 26 37
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 0.01983864850045812 -300 21000 -630000 9450000 395580001 -1186740000 -1186740000 -1663750000 725760000 21000
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 -0.6861901160663108 -4 -10 -26 -37 -37 -37
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 0.0 0 2 0 5 1 4 0 4
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 -0.07597984836649915 -2 -6 -10 -17 -26 -630001 -36 -17
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 0.0 0 -7 -1 0 1 -7
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 0.6149260885213693 1 -2 3 5 -5 7 -8 -37 -10 -8
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 0.17322120708962152 7 -38 -10 -17 -26 -37
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 1.6859955136118994 -9 1 -2 3 -4 -6 7 9 9 -10 4 -2
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 -5.824338779714899 -9 2 -2 3 -4 8 -2 9 -10 -2
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 0.5111908875721658 -300 -300 21000 -630001 -78840000 395580000 -1186740000 1935360000 -1663750000 725760000 -630000 1935360000
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 0.055560319774366596 2 -36 0 1
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 0.17310251018018388 7 -38 -10 -18 -26 -37
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 -7.109715980786148e-05 -2 -6 395580001 -7 -26 -630001
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 0.013330556586028818 -300 21000 11 9450000 -78840000 395580000 -1186740000 1935360000 -1663750000 725760000 9450000 -630000
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 0.0 0 -3 -2 1
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 0.0 0 0 -629999 -1
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 0.0 0 -17 0 0 0 -8 0 -10 -7 -10
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 -0.12572224592914105 -1 -8 0 3 1 0 -17 0 5 3
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 0.017757856510155882 -300 21000 -630000 9450001 725760000 395580000 -1186740000 1935360000 -1663750000 725760000 9450000 -629999 -630000 -630000
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
  check 700 -0.12430050707635083 -2 -17 -10 -26 -37 -10
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 701 -0.5476282757434161 -2 -5 -9 -18 -17 -26 -37 -17
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 0.0 0 2 0 18 0 3 4 0 5 5
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 0.19469058548216595 7 -28 -38 -10 -17 -37 7 -10
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 0.9852745702201557 9 -7 3 2 8 -4 -10 6 -1 -7
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 -1.3620443118103527 -300 -2 -5 -10 -17 -27 -17 -37
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 0.5296244791342065 1 -2 3 -2 -4 -6 7 -8 9 -10 -3 1
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 0.0 0 2 -1 3 1 0 1 5
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 1.2321504478116667 9 -6 395580000 0 -78840000 3 2 7 -78840000 8 -10 6 5 -1 2 3 9 -1 -10 2
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 0.0 0 -8 2 0 3 1 0 0 5 1
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 0.0 0 -1186740000 0 0 0 0 -10 4
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 1.5873041068319156e-06 1 -629999 -630002 1935360000 37 -7 -4 -6 7 -4 -8 26 9 -10 17 9
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 1.4966571670694773 9 -6 395580000 0 3 2 -78840000 8 -10 5 -1 2 3 9 -1 3
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 -0.026845343278695387 -1 -37 10 26 37 26
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 1.2301861919400896 -300 21000 -630001 9450000 -78840000 -8 -1186740000 1935360000 -1663750000 725760000 9450000 -630000
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 -0.0732092512857687 -2 -10 -11 -7 -26 -630001
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 0.0 0 -4 0 -26
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 0.1649156597044857 -300 21000 -630001 9450000 -78840000 395580000 -1186740000 1935360000 -1663750000 -5 725760000 9450000 -630000 -1663750000
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 0.0 0 -4 0 0 0 0 -10 4
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 -4.126984126984127e-05 -26 -630000 1 -36 0 -36
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 0.0 0 0 0 0 -1 0 0 -3 0 -629999 0 -10 -3 -3
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 0.038624318016297655 1 -26 3 -4 -6 8 -9 9 -10 3
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 723 0.17511675436215196 -300 21000 -630000 9450000 -78840000 395580000 -1186740000 1935360000 -1663750000 725760000 9450000 -630000 -78840000 -630000
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 725 -0.6012333807541949 -2 3 4 -4 -6 7 -3 -2 -10 -300 3 4 -6 -6
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 0.0 0 3 0 3 1 1 4 5
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 3.277975540011685 -9 2 -2 3 -4 -6 8 -9 9 -10 3 -2 -6 2
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 0.01982829578525461 -300 21000 -630001 9450000 395580000 -1186740000 1935360000 725760000 7 -630000
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 0.04407286025315969 9 -7 3 -1 10 8 -1186740000 -10 6 5 -26 6
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 -0.12088749159416111 -2 -17 -5 -10 3 10 -26 -37
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 -0.07596281542152894 -2 -6 -9 -8 -25 -630002
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 2.1944574505725276 -9 1 -2 20999 3 -4 -6 7 -300 -9 9 -10 3 -2
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 1.6937054595062613 2 -1 0 3 -36 0 -17 0 5 3
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 -0.9865105827024968 10 17 26 -6 0 26
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 0.0 0 -26 3 -4 -6 8 -9 9 -10 -36
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 -0.07319097152158965 -2 -10 -11 -7 37 -630001
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 0.054414323687951405 -300 21000 -630000 9450001 -78840000 395580000 -301 1935360000 -1663750000 725760000 9449999 -1 -630000 1935360000
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 -0.8607918018813911 -9 1 -2 3 -4 -6 7 -9 10 -10 3 -2 -2 -2
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 -25.598287577657278 395580000 5 10 4 26 37
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 -0.9373665265264222 -2 3 -5 -10 3 10 -26 -37
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 0.0 0 0 0 0 -630000 7 0 1
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 0.0 0 20999 2 0 3 1 0 1 5 1
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 0.046119826329506536 -300 21000 -630000 9450001 -78840000 395580000 1935360000 -629999 725760000 9449999 -630000 1935360000
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 0.019838493883665848 -300 21000 -630000 9450000 395580001 -1186740000 -1186740000 725760000 21000 -1186740000
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 0.038626552679216705 1 -26 3 -3 -6 8 -9 9 -10 3
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 1.5500992063492063e-07 -300 1935360000 21000 -630000 9450000 -78840000 395580000 -1186740000 1935360000 -1663750000 725760000 9450000 -630000 -78840000 -630000 -630000
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 5.50069485772542 -1186740000 9 -7 2 8 -4 -10 7 5 6 -4 9
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 7999.418311588737 -1663750000 10 10 -1663750001 26 -1663750001 -1 -1663750001 -1 26
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 0.9682060346206943 9 -9 3 2 8 -3 -4 -10 6 5 -8 -1
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
  check 750 0.08951488136759193 -300 37 21000 -630000 9450000 20999 -78840000 395580000 -1186740000 1935360000 -1663750000 725760000 9450000 -630000 -78840000 -630000 -630000 9450000
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 2.1164021164021165e-07 -2 9450000 -300 -17 -38 -26 -37 -2
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 1.3491521868990093 9 -7 3 -28 2 8 -4 -10 6 -1 -7 8
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 753 0.17512674794361302 -300 21000 -630000 9450001 -78840000 395580000 -1186740000 1935360001 -1663750000 725760000 9450000 -630000
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 -1246.1993868845923 1935360000 -3 0 1
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 -0.024743338247187885 -300 21000 -630001 -78840000 -36 -1186740000 -36 1935360000 -1663750000 -630001 725760000 -630000 -36 -630001
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 0.019828295785251346 -300 21000 -630001 9450000 395580000 -1186740000 1935360001 725760000 7 -630000
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 -8.216172041073781 -4 -10 -26 -37 -37 -4
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 0.0 0 2 0 3 1 0 1 -10
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 0.072633106858851 -8 4 -6 3 2 8 -4 725760000 -10 6 5 -1 2 17
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 -1.0891710979023648 9 -6 3 2 8 -4 -10 6 -1 2
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 -0.1872922279506641 -300 -36 -78840000 -36 1935360000 -1663750000 -630001 9450000 725760000 -630000
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 -0.6328944969665826 -1 -6 -10 -6 -26 -38
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 1.5873041068319156e-06 1 -629999 -630002 1935360000 37 -7 -4 -5 -6 7 -4 -8 26 37 -10 17 9 17
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 0.04632750551536969 -300 21000 -630000 9450000 -78840000 395580000 1935360000 -1663750000 725760000 9450000 -300 1935360000
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 1.2897721049937054 9 -9 3 2 8 -3 -10 6 8 5 -8 -1
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 0.284793998288177 1 -2 -4 -6 7 -9 9 -10 3 1
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 0.4060709589864673 -6 5 10 18 26 37
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 0.026073630063962246 1 -2 3 10 -6 -78840000 27 10 5 -8 10 -10
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 -0.00045972635545630944 -2 -6 9450000 -11 -17 -38 17 -26 -37 9450000
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 0.004707047938731113 -300 21000 9450000 -78840000 -300 -1186740000 -1663750000 725760000 3 -300
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 772 -0.017472329725862042 -1 -7 -10 -6 9450001 -38
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 -6.95536417941631 -630002 -2 -6 -7 4 -38
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 1.0947989580289412 1 -2 4 5 -6 7 5 -8 8 -10
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 0.0 0 2 0 3 -630000 0 1 5
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 0.03862655267900155 1 -26 3 -3 -6 8 -9 9 -10 -26
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 0.027693156184240737 1 -36 -4 1
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 0.0386264981474496 1 -26 3 -3 -6 -9 9 -25
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 0.27968289872402 -300 21000 -630000 9450000 -78840000 -300 725760000 -78840000 -630000 -1663750000
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 -0.572816387392289 -2 -6 -7 -7 -26 -38
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 0.528430068285677 1 -2 3 -2 -4 -6 7 -8 9 -10 -3 -5
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 -0.41405613905500993 -11 -27 -2 -6 -10 -7 -26 -37
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 0.0 0 5 10 395580001 26 10
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 -0.3595685016745704 -2 -10 -17 -26 -37 -2
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 -4.126984126984127e-05 -26 -630000 -36 -36 0 -36
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 0.10066824758459561 -8 4 -6 3 2 8 -4 4 725760000 -10 6 5 -1 2 3 6
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 1.1966189121341424 2 5 17 -36 26 37 4 -36
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 0.5760727473821936 1 -2 3 -2 -6 7 -8 9 -10 -3 -5 9
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 -0.020248698321712253 -300 21000 11 -78840000 395580000 -1186740000 1935360000 -1663750000 9450000 -630000
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 0.08828672705617913 -300 21000 -630001 9450000 -78840000 395580000 -1186740000 1935360000 725760000 7 -1186740000 725760000
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 0.028778002614626045 1 -2 3 5 -6 5 -1663750000 3 9 -10
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 5.466421282858954 -3 -2 3 3 -6 -3 5 -6 37 3 -630001 -38 9 -10 3 -10 9 3
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 -0.2707561988612704 -3 -2 3 3 -6 -3 5 -6 37 3 -630001 -38 9 -10 3 -1186740000 9 3
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 795 -2.774667440266925 3 -2 3 -4 8 -6 7 -8 9 -10 3 3
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 -0.023389517514874395 -300 21000 -630001 -78840000 395580000 -1186740000 1935360000 -1663750000 725760000 -630000 1935360000 725760000
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 -0.0004597263554724855 -2 -6 9450000 -10 -17 -38 -26 -37 -37 -37
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 -0.3596488799279956 -300 21000 -78840000 -36 -28 -1663750000 -630001 9450000 725760000 -630000
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 0.01984010729769771 -300 21000 -630000 9450000 395580001 -1186740000 -1663750000 21000
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
  check 800 0.4903431583404371 1 -2 3 -4 -6 6 -9 9 -10 3
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 0.5001319600229306 6 1 -26 3 -4 -6 7 -9 9 0 -10 3
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 0.17512674723236038 -300 21000 -630000 9450001 -78840000 395580000 -1186740000 1935360000 -1663750000 725760000 9450000 -630001
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 -0.3233568373404774 -2 -8 -3 5 -6 7 -8 9 -10 3
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 0.014532419809666536 -300 21000 -25 -630000 -78840000 395580000 1935360000 -1663750000 1935360000 725760000 9449999 -1 -630000 1935360000
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 805 0.08576078989475899 -1 10 17 26 17 9 0 17
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 -0.026846354557993533 -1 -37 10 26 -36 26
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 0.0 0 20999 2 0 3 1 0 1 5 8 1 5
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 -1.199795360080766 9 -6 3 2 8 -10 6 5 0 2 3 9
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 -0.00564342702045441 -301 -6 9450000 -10 -17 -38 -26 -37
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 0.01775859623879309 -300 20999 -630000 9450001 725760000 395580000 -1186740000 1935360000 -1663750000 725760000 9450000 -630000 -630000 725760000
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 0.0 0 2 0 3 1 4 5 1
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 -7.109578689828798e-05 -2 -7 395580001 -7 -26 -630001
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 -0.12574320334333725 -1 -8 0 3 1 0 -17 0 5 21000
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 816 1.5790149899979111 -9 1 -2 3 -4 -6 7 -9 9 3 6 -6
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 818 0.08532465432943195 3 -2 3 -4 8 -630000 7 -8 9 -10 3 3
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 0.4878638590461901 1 -2 3 -4 -6 7 -8 9 -26 3
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 -0.0023160288077218798 9 -7 3 725760000 -28 2 8 -6 -4 -10 6 -1 -7 8
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 0.0 0 -1663750001 0 3 1 4 0 5
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 823 1.5951126848920865e-06 1 -630002 1935360000 3 -7 -4 -6 7 -1 -4 -8 -1663750000 -1186740000 9 -10 -3 9 -6
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 -1.3518857267269035 -2 3 -2 -4 -6 7 -8 9 -10 -3 1 -8
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 0.02795541264279196 -300 21000 -630000 9450001 -38 -78840000 395580000 -1186740000 1935360000 -1663750000 725760000 9449999 -630000 1935360000
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 -0.023394576784270666 -300 21000 -630000 -78840000 395580000 -1186740000 -1186740000 -1663750000 725760000 -1186740000
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 0.0011576141609444814 -3 -2 3 1935360001 9449999 -3 5 -6 37 3 -630001 -630000 -8 9 -10 3 -10 9
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 -3.8051749897872276e-06 -300 -78840001 21000 -630001 -78840000 -36 -1186740000 -36 1935360000 -1663750000 -630001 -630000
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 0.2885264262869936 -300 21000 -630000 7 9450000 -78840000 -18 395580000 1935360000 -1663750000 725760000 9450000 -300 1935360000
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 0.08576078737779089 -1 10 17 26 17 9 0 18
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 -1.0289539621780273 -5 -10 -27 -18 -7 -10
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 0.08697724312815283 -300 37 21000 -630000 9449999 20999 -17 395580000 -1186740000 1935360000 -1663750000 725760000 9450000 -630000 -78840000 -630000 -630000 9450000
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 0.0 0 1 0 -26
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 -0.3401588100263433 2 5 10 37
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 0.3104069341444258 7 -17 -10 -18 -26 7
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 -0.4625856544977601 -4 -10 -26 -37 26 -4
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 0.0 0 1935360001 0 3 1 0 1 5
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 1.2009369325178294 -1186740000 9 -7 2 8 -4 395580001 7 5 6 -4 9
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 5.72930071120743 9 -7 3 3 8 -4 -10 6 5 -1
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 0.0013495147545765963 -27 21000 -630000 -78840000 395580000 -1186740000 1935360000 1 -1663750000 725760000 1 -630000
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 0.04065958880895577 9 -6 3 2 8 -78840001 6 5 -1 2 3 9
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 -1.4101622960054958 9 -6 3 2 8 -9 -4 -10 6 5 -1 3
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 2.4148624415671787 -2 3 -3 5 -5 7 -8 9 -10 3
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 -0.05658740845980001 -17 -301 -10 3 -26 -37
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 0.5506333651962809 1 -2 3 -6 6 -9 9 -10
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 0.019840081198517573 -300 21000 -630001 9450000 395580000 -1186740000 -1663750000 725760000 9450000 -630000 -1186740000 -1186740000
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 0.028778006063813304 1 -2 3 5 -5 5 -1663750000 3 9 -10
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 0.2244002446010971 -300 21000 -78840000 -36 1935360000 -1663750000 -630001 9450000 725760000 -630000 21000 -630000
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 0.038626552679000406 1 -26 3 -3 -6 8 -9 9 -10 -26 -3 -26
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
  check 850 -1.2877892085026725 -2 3 -2 -4 -6 7 -8 9 -10 -3 1 -8 -6 -6
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 0.9350477126807893 725759999 -300 21000 -630001 9450000 -1186740000 1935360000 -1663750000 725760000 9450000 -630000 -1186740000
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 1.5951126848920865e-06 1 -630002 1935360000 3 -7 -630002 -4 -6 7 -4 -8 -1663750000 -1186740000 9 -18 8 -3 9
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 0.014533619126281329 -300 21000 0 -630001 -78840000 395580000 -1186740000 1935360000 -1663750000 -7 725760000 -630000 1935360000 725760000
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 -3.8051749897872276e-06 -300 -78840001 21000 -630001 -78840000 -36 -1186740000 -36 1935360000 -1663750000 -630001 -630000 -300 1935360000
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 1.2608224780549024 9 -7 3 2 8 -4 -10 -10 6 -1 -7 9
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 -1.1472598517110633 -1 -10 -38 -6 -26 -38
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 0.07551172792881743 -2 27 -6 -10 -7 -26 -38 -26
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 1.5873041068319156e-06 1 -629999 -630002 1935360001 37 -7 -4 -6 7 -4 -8 26 9 -10 17 9
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 859 0.03861433955543684 1 -26 3 -9 9 -25
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 0.0 0 17 0 7
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 0.037182631144272914 1 -27 3 -4 -6 8 -9 9 -10 3
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 -0.04688831175641853 -8 -6 3 2 8 -4 725760000 -10 5 -1 5 3
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 864 0.17334323068788443 7 -38 -10 -17 -26 4 -37 -17
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 0.061062995145162315 1 -11 -2 3 5 -6 7 5 -1663750000 9 -10 -11
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 0.8171877731007549 1 -2 3 5 18 7 -8 -37 -10 -8
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 868 3.6142297195700164 -9 3 5 -6 -8 9 -10 -8 -8 3
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 -0.07382122525023274 9 4 -6 3 2 8 -4 725760000 -9 6 5 -1 2 3
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 0.014588391041906148 -300 21000 -299 -630001 -78840000 -1186740000 1935360000 -1663750000 725760000 -630000 -1663750000 -78840000
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 0.03391102612359204 -1 5 10 21000 17 37
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 0.0 0 26 0 3 -9 0 5 -9
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 0.17500334944828996 -300 21000 -630000 9450001 -78840000 395580000 -1186740000 1935360000 -1663750000 725760000 9450000 -630000 -1186740000 725760000
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 -3.3100287796826193 -630001 -2 3 5 -6 7 5 -8 8 -10
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 -0.02671211415775957 -1 -37 17 26 37 10
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 0.0 0 0 0 0 -630000 1 0 1 0 -630000
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 878 -0.960250738834117 -300 21000 -630000 9450000 -78840000 395580000 -1186740000 -1186740000 -1663750000 -1663750001 725760000 21000
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 -1.6479182782711335 -2 -6 -10 9 -26 -10 -10 -10
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 -0.020248651835651044 -300 21000 27 -78840000 395580000 -1186740000 1935360000 1 -1663750000 725760000 1 -630000
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 12.999172263619007 -16 -17 -301 -10 3 -26 -37 3
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 -0.028215096045552092 -17 -10 21000 3 -10 -26 -37 -10
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 0.5101023787927617 1 -2 3 -3 -6 7 -8 -2 -10 3
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 -3.3102687601196803 -630001 -2 3 5 -6 8 5 -8 8 -10
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 0.1919905686824449 7 -28 -38 -27 -17 -37 7 -10
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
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
