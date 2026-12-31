source ./solution.sh

# Succeeds when two space-separated lists of numbers are equal within the tolerance.
floats_close() {
  got=$1 want=$2 gawk 'BEGIN {
    n = split(ENVIRON["got"], g, " ")
    m = split(ENVIRON["want"], w, " ")
    if (n != m) exit 1
    for (i = 1; i <= m; i++) {
      if (g[i] !~ /^[-+]?([0-9]+\.?[0-9]*|\.[0-9]+)([eE][-+]?[0-9]+)?$/) exit 1
      e = w[i] + 0
      d = g[i] - e
      if (d < 0) d = -d
      if (e < 0) e = -e
      if (d > 1e-06 + 1e-7 * e) exit 1
    }
    exit 0
  }'
}

# Usage: check CASE int|float [ARG...] -- [EXPECTED...]
check() {
  local c=$1; shift
  local kind=$1; shift
  local IFS=' '
  local -a args=()
  while (( $# > 0 )) && [[ $1 != -- ]]; do
    args+=("$1")
    shift
  done
  shift
  local want="$*" got
  got=$(incr_list "${args[@]}")
  if [[ $got == "$want" ]]; then
    return 0
  fi
  if [[ $kind == float ]] && floats_close "$got" "$want"; then
    return 0
  fi
  echo "case $c: got [$got], expected [$want]"
  exit 1
}

hep_chunk_0000() {
  check 0 int --
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 int 3 2 1 -- 4 3 2
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 int 5 2 5 2 3 3 9 0 123 -- 6 3 6 3 4 4 10 1 124
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 int 100 200 300 400 500 -- 101 201 301 401 501
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 int -1 -2 -3 -4 -5 -- 0 -1 -2 -3 -4
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 int 0 0 0 0 -- 1 1 1 1
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 float 2.5 3.7 8.9 1.2 0.5 -- 3.5 4.7 9.9 2.2 1.5
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 int 1 2 3 4 5 6 -- 2 3 4 5 6 7
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 int 10 100 1000 10000 -- 11 101 1001 10001
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 float 0.1 0.2 0.3 -- 1.1 1.2 1.3
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 int -10 0 10 -- -9 1 11
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 int 2 2 2 2 -- 3 3 3 3
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 int 1 1 1 1 1 1 1 1 -- 2 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 int 4 -2 -3 -4 -- 5 -1 -2 -3
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 int 1 1 1 1 1 1 1 -- 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 int -1 -5 -3 -5 -- 0 -4 -2 -4
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 int -1 -5 -3 -5 -3 -- 0 -4 -2 -4 -2
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 float 0.1 0.2 -- 1.1 1.2
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 int 1 1 1 1 1 1 1 1 1 -- 2 2 2 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 int 2 200 2 2 -- 3 201 3 3
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 float 0.1 0.3 -- 1.1 1.3
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 int 100 300 400 500 -- 101 301 401 501
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 int -1 -3 -4 -5 -1 -- 0 -2 -3 -4 0
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 int 10 100 1000 10 -- 11 101 1001 11
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 int -10 0 10 0 -- -9 1 11 1
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 int 0 0 0 0 0 -- 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 int 2 2 500 3 -- 3 3 501 4
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 int 0 0 0 6 0 0 0 -- 1 1 1 7 1 1 1
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 int -1 -3 -5 -5 -- 0 -2 -4 -4
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 int 2 200 3 2 -- 3 201 4 3
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 int 0 0 0 6 0 0 -- 1 1 1 7 1 1
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 int -10 0 10 0 0 -- -9 1 11 1 1
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 int 1 1 1 1 10 1 1 -- 2 2 2 2 11 2 2
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 int 2 -1 500 3 -- 3 0 501 4
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 int -1 -5 -3 -5 -3 -3 -- 0 -4 -2 -4 -2 -2
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 int -5 10 100 1000 10000 -- -4 11 101 1001 10001
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 int 2 2 2 2 2 -- 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 float 0.14907947235135702 0.1 -- 1.149079472351357 1.1
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 int -10 0 10 10 -- -9 1 11 11
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 int 2 200 2 2 2 -- 3 201 3 3 3
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 int 2 200 300 -- 3 201 301
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 int 2 -1 500 -- 3 0 501
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 int -1 -2 -3 -4 -5 -4 -- 0 -1 -2 -3 -4 -3
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 int 2 200 2 2 10000 2 -- 3 201 3 3 10001 3
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 int -10 200 10 -- -9 201 11
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 float 0.1 0.5 0.3 -- 1.1 1.5 1.3
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 float 3.7 0.1 1.2 -- 4.7 1.1 2.2
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 float -0.6821906440453559 0.3 -0.6821906440453559 -- 0.3178093559546441 1.3 0.3178093559546441
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 float 2.5 -- 3.5
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 int 6 200 10 -- 7 201 11
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 int 1 10000 1 1 1 1 1 1 100 1 1 -- 2 10001 2 2 2 2 2 2 101 2 2
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 int 2 2 500 3 2 -- 3 3 501 4 3
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 int 200 10 200 -- 201 11 201
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 int -1 -2 100 -4 -5 -- 0 -1 101 -3 -4
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 int 2 2 2 200 -- 3 3 3 201
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 int 1 2 3 4 5 6 5 -- 2 3 4 5 6 7 6
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 int 3 2 500 3 -- 4 3 501 4
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 int 0 0 0 100 0 -- 1 1 1 101 1
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 float 3.5652526206208957 3.7 8.9 1.2 0.5 -- 4.565252620620896 4.7 9.9 2.2 1.5
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 float -0.6821906440453559 -0.7691785226568567 -0.6821906440453559 -0.6821906440453559 -- 0.3178093559546441 0.2308214773431433 0.3178093559546441 0.3178093559546441
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 int 0 400 0 -1 0 0 0 -- 1 401 1 0 1 1 1
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 float -0.7691785226568567 0.1 1.2 -0.7691785226568567 -- 0.2308214773431433 1.1 2.2 0.2308214773431433
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 int 1 0 0 0 -- 2 1 1 1
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 float -0.6821906440453559 0.3 -0.6821906440453559 -0.6821906440453559 -- 0.3178093559546441 1.3 0.3178093559546441 0.3178093559546441
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 int -10 200 10 -10 -- -9 201 11 -9
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 int 1 1 0 0 -- 2 2 1 1
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 int 200 1 1 1 1 1 -- 201 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 float 0.1 1.2 1.2 0.1 -- 1.1 2.2 2.2 1.1
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 int -1 -2 -4 -4 -5 -4 -4 -- 0 -1 -3 -3 -4 -3 -3
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 int 2 2 1 2 2 2 -- 3 3 2 3 3 3
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 int 1 2 3 4 6 -- 2 3 4 5 7
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 int 0 0 400 0 -1 0 -2 -- 1 1 401 1 0 1 -1
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 float 3.5652526206208957 3.7 8.9 0.5 8.9 -- 4.565252620620896 4.7 9.9 1.5 9.9
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 int 4 -2 -3 1000 1000 -- 5 -1 -2 1001 1001
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 float 0.1 0.3 0.1 -- 1.1 1.3 1.1
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 float -0.6821906440453559 0.3 -0.6752788781109065 -0.6821906440453559 -- 0.3178093559546441 1.3 0.3247211218890935 0.3178093559546441
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 int -1 -2 -3 -4 -5 -4 -4 -- 0 -1 -2 -3 -4 -3 -3
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 float -0.7691785226568567 0.1 1.2 -0.7691785226568567 -0.7691785226568567 -0.7691785226568567 -- 0.2308214773431433 1.1 2.2 0.2308214773431433 0.2308214773431433 0.2308214773431433
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 float 0.5 88.08080880531568 -21.596861567647125 0.14907947235135702 -59.15962684129501 -0.6821906440453559 -0.6752788781109065 -4.166307314246723 0.14907947235135702 -- 1.5 89.08080880531568 -20.596861567647125 1.149079472351357 -58.15962684129501 0.3178093559546441 0.3247211218890935 -3.1663073142467226 1.149079472351357
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 int 1 1 1 1 10 1 1 10 -- 2 2 2 2 11 2 2 11
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 float 3.5652526206208957 3.7 8.9 8.9 -- 4.565252620620896 4.7 9.9 9.9
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 int -1 -5 -5 -- 0 -4 -4
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 int 0 400 0 0 0 0 -- 1 401 1 1 1 1
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 int 200 9 2 -- 201 10 3
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 int -1 -2 3 -3 -4 -5 -4 -4 -- 0 -1 4 -2 -3 -4 -3 -3
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 int -1 -5 -3 -4 -3 -3 -- 0 -4 -2 -3 -2 -2
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 int -1 0 -4 -4 -5 -4 -4 -- 0 1 -3 -3 -4 -3 -3
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 float 3.5747542777313726 3.7 8.9 0.5 8.9 -- 4.5747542777313726 4.7 9.9 1.5 9.9
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 float 0.5355425697452281 -- 1.535542569745228
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 int 1 1 1 1 1 1 -- 2 2 2 2 2 2
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 int -10 1 10 1 -- -9 2 11 2
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 int -1 -3 -4 -5 -1 -5 -- 0 -2 -3 -4 0 -4
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 int 2 501 0 -1 500 -- 3 502 1 0 501
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 int 1 10000 1 1 1 1 1 1 100 1 1 100 -- 2 10001 2 2 2 2 2 2 101 2 2 101
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 int 10 1000 100 1000 10000 -- 11 1001 101 1001 10001
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 float -0.6821906440453559 -0.7691785226568567 -0.6821906440453559 2.5 -- 0.3178093559546441 0.2308214773431433 0.3178093559546441 3.5
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 int -3 -4 -5 -1 -5 -- -2 -3 -4 0 -4
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 int 1 0 0 -1 -- 2 1 1 0
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 int 2 2 1 500 2 2 2 1 -- 3 3 2 501 3 3 3 2
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 int 1 1 1 1 1 -1 -- 2 2 2 2 2 0
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 float 8.9 -0.6821906440453559 -0.7691785226568567 -0.6821906440453559 2.5 -- 9.9 0.3178093559546441 0.2308214773431433 0.3178093559546441 3.5
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 int -1 -2 -4 -4 -5 -4 -4 -5 -- 0 -1 -3 -3 -4 -3 -3 -4
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 int 3 -1 6 0 10 -5 9 0 -2 -7 -- 4 0 7 1 11 -4 10 1 -1 -6
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 float 1.5 3.8 -2.1 6.4 7.9 -- 2.5 4.8 -1.1 7.4 8.9
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 int 0 1 0 1 0 -- 1 2 1 2 1
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 int -8 5 9 -2 6 5 0 -1 -8 3 -- -7 6 10 -1 7 6 1 0 -7 4
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 int 7 -- 8
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 int 2 4 6 8 10 12 14 16 18 20 -- 3 5 7 9 11 13 15 17 19 21
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 float -3.4 -2 -0.5 1 3.2 5.9 8.6 -- -2.4 -1 0.5 2 4.2 6.9 9.6
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 int 10000 20000 30000 40000 50000 60000 70000 80000 90000 100000 -- 10001 20001 30001 40001 50001 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 int 1 -2 3 -4 5 -6 7 -8 9 -10 -- 2 -1 4 -3 6 -5 8 -7 10 -9
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 int -5 -4 -3 -2 -1 -- -4 -3 -2 -1 0
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 int 1 -2 3 -4 5 7 40000 9 -10 -- 2 -1 4 -3 6 8 40001 10 -9
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 int 0 0 0 1 0 -- 1 1 1 2 1
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 int 2 4 6 8 10 12 14 16 18 0 20 -- 3 5 7 9 11 13 15 17 19 1 21
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 int 2 1 4 6 8 10 12 14 16 18 0 20 -- 3 2 5 7 9 11 13 15 17 19 1 21
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 int 1 4 6 8 10 12 14 16 18 20 -- 2 5 7 9 11 13 15 17 19 21
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 int 7 7 -- 8 8
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 int 1 4 6 8 10 14 16 18 20 -- 2 5 7 9 11 15 17 19 21
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 int -5 -4 -3 -2 0 -2 -1 -- -4 -3 -2 -1 1 -1 0
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 int 1 4 6 8 10 16 18 20 -- 2 5 7 9 11 17 19 21
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 int 1 4 6 8 10 20 16 18 20 -- 2 5 7 9 11 21 17 19 21
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 int 7 6 -- 8 7
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 int 1 4 6 8 10 16 18 -- 2 5 7 9 11 17 19
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 int 1 4 6 8 10 20 16 18 20 20 20 -- 2 5 7 9 11 21 17 19 21 21 21
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 int 0 0 1 0 -- 1 1 2 1
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 int 5 9 -2 6 5 0 -1 -8 3 -- 6 10 -1 7 6 1 0 -7 4
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 int 10000 20000 30000 40000 50000 -3 60000 70000 80000 90000 100000 -- 10001 20001 30001 40001 50001 -2 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 int 1 6 8 10 12 14 16 18 20 -- 2 7 9 11 13 15 17 19 21
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 int 90000 4 6 8 10 12 14 18 20 -- 90001 5 7 9 11 13 15 19 21
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 int 0 1 0 1 0 1 -- 1 2 1 2 1 2
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 int -5 20000 -3 -2 -2 -1 -- -4 20001 -2 -1 -1 0
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 int 2 4 6 6 8 10 12 17 14 16 18 20 16 -- 3 5 7 7 9 11 13 18 15 17 19 21 17
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 int 90000 2 17 4 6 6 8 10 12 17 14 16 18 20 16 -- 90001 3 18 5 7 7 9 11 13 18 15 17 19 21 17
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 float -3.4 -2 -0.5 0 3.2 5.9 8.6 5.9 -- -2.4 -1 0.5 1 4.2 6.9 9.6 6.9
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 int 1 4 6 8 10 20 16 14 20 -- 2 5 7 9 11 21 17 15 21
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 float 1.5 3.8 -2.1 6.4 7.9 6.4 -- 2.5 4.8 -1.1 7.4 8.9 7.4
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 int 0 1 0 0 1 -- 1 2 1 1 2
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 float -0.5 3.0555994730975744 0 3.2 5.9 8.6 5.9 -- 0.5 4.055599473097574 1 4.2 6.9 9.6 6.9
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 int 0 1 1 0 1 -- 1 2 2 1 2
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 int 5 9 6 5 0 -1 -8 3 -- 6 10 7 6 1 0 -7 4
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 int 10000 20000 30000 40000 20000 50000 60000 70000 80000 90000 100000 -- 10001 20001 30001 40001 20001 50001 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 int 1 4 6 8 10 16 9 18 9 -- 2 5 7 9 11 17 10 19 10
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 int 1 4 6 8 10 20 16 14 4 20 -- 2 5 7 9 11 21 17 15 5 21
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 int 0 1 1 0 -- 1 2 2 1
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 int 1 4 6 8 10 20 16 14 20 4 -- 2 5 7 9 11 21 17 15 21 5
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 int 0 1 0 0 1 0 1 -- 1 2 1 1 2 1 2
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 int 1 4 6 8 10 20 16 18 20 19 20 -- 2 5 7 9 11 21 17 19 21 20 21
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 int 1 4 6 8 10 14 16 20 20 -- 2 5 7 9 11 15 17 21 21
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 int 1 4 6 8 10 20 16 14 4 20 7 -- 2 5 7 9 11 21 17 15 5 21 8
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 int 0 1 0 0 1 0 -- 1 2 1 1 2 1
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 int 3 -1 0 10 -5 9 0 -2 -7 -- 4 0 1 11 -4 10 1 -1 -6
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 int 3 -1 0 10 -5 9 0 -2 -7 -5 -- 4 0 1 11 -4 10 1 -1 -6 -4
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 int 1 4 6 10 20 16 18 20 20 -- 2 5 7 11 21 17 19 21 21
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 int 0 1 0 1 -- 1 2 1 2
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 int 1 4 6 8 10 14 9 16 20 20 -- 2 5 7 9 11 15 10 17 21 21
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 int -5 -4 12 -3 -2 0 -2 90000 -1 -- -4 -3 13 -2 -1 1 -1 90001 0
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 int 5 10 6 5 0 -1 -8 3 -- 6 11 7 6 1 0 -7 4
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 int 1 -2 3 -4 7 40000 9 -10 -- 2 -1 4 -3 8 40001 10 -9
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 int 2 4 6 8 10 12 14 16 18 0 20 16 -- 3 5 7 9 11 13 15 17 19 1 21 17
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 int 1 4 6 8 17 14 9 16 20 -- 2 5 7 9 18 15 10 17 21
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 int 90000 2 17 4 6 6 8 10 12 17 14 16 18 20 16 20 -- 90001 3 18 5 7 7 9 11 13 18 15 17 19 21 17 21
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 int 1 4 6 8 10 20 16 15 20 4 -- 2 5 7 9 11 21 17 16 21 5
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 int 1 5 6 8 10 12 14 16 18 20 -- 2 6 7 9 11 13 15 17 19 21
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 int -4 1 -2 3 -4 5 7 40000 9 6 1 -- -3 2 -1 4 -3 6 8 40001 10 7 2
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 int -5 9 20000 -2 -1 -- -4 10 20001 -1 0
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 int 1 -2 3 -4 40000 9 -10 -- 2 -1 4 -3 40001 10 -9
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 int 1 4 20 6 8 10 20 16 15 20 4 -- 2 5 21 7 9 11 21 17 16 21 5
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 int 1 4 6 8 10 20 16 15 20 4 15 -- 2 5 7 9 11 21 17 16 21 5 16
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 int 10000 20000 30000 60000 40000 50000 60000 70000 80000 90000 100000 -- 10001 20001 30001 60001 40001 50001 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 int 1 4 6 8 10 20 16 14 4 20 20 -- 2 5 7 9 11 21 17 15 5 21 21
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 int 10000 20000 30000 40000 50000 -3 60000 70000 80000 90000 20 -3 -- 10001 20001 30001 40001 50001 -2 60001 70001 80001 90001 21 -2
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 int 1 4 6 8 10 20 16 14 20 20 -- 2 5 7 9 11 21 17 15 21 21
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 int 4 6 8 10 20 16 15 20 4 -- 5 7 9 11 21 17 16 21 5
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 int 1 4 6 8 10 20 16 14 4 20 20 20 10 -- 2 5 7 9 11 21 17 15 5 21 21 21 11
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 int -1 0 10 -5 9 -2 -7 -- 0 1 11 -4 10 -1 -6
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 int 10000 20000 30000 40000 50000 60000 70000 80000 90000 100000 70000 -- 10001 20001 30001 40001 50001 60001 70001 80001 90001 100001 70001
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 int 0 0 1 -- 1 1 2
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 int 1 4 6 8 10 20 16 14 4 20 7 6 -- 2 5 7 9 11 21 17 15 5 21 8 7
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 int 1 4 6 8 14 16 20 20 -- 2 5 7 9 15 17 21 21
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 int 1 4 6 8 10 20 20 16 15 20 4 -- 2 5 7 9 11 21 21 17 16 21 5
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 int -8 5 9 -2 1 6 5 0 -1 -8 3 1 -- -7 6 10 -1 2 7 6 1 0 -7 4 2
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 int 1 6 8 10 20 16 14 20 -- 2 7 9 11 21 17 15 21
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 int 16 4 6 8 10 12 14 16 18 20 -- 17 5 7 9 11 13 15 17 19 21
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 int 1 4 6 15 8 10 20 16 14 20 -- 2 5 7 16 9 11 21 17 15 21
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 int 3 -1 0 10 11 -5 9 0 -2 -7 -- 4 0 1 11 12 -4 10 1 -1 -6
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 int 90000 2 17 4 6 6 8 10 12 17 16 18 20 16 20 -- 90001 3 18 5 7 7 9 11 13 18 17 19 21 17 21
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 int 1 4 6 10 16 18 5 20 1 -- 2 5 7 11 17 19 6 21 2
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 int 1 4 6 8 10 12 16 18 20 -- 2 5 7 9 11 13 17 19 21
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 int 10000 20000 30000 40000 50000 60000 70000 80000 90000 100000 90000 -- 10001 20001 30001 40001 50001 60001 70001 80001 90001 100001 90001
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 int 1 4 6 8 10 10 16 18 18 20 -- 2 5 7 9 11 11 17 19 19 21
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 int 2 4 6 6 8 10 12 17 14 16 18 20 -- 3 5 7 7 9 11 13 18 15 17 19 21
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 int 1 -2 3 -4 5 40000 9 -10 -- 2 -1 4 -3 6 40001 10 -9
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 float -0.5 3.0555994730975744 0 3.8745762456886825 5.9 8.6 5.9 5.9 5.9 -- 0.5 4.055599473097574 1 4.874576245688683 6.9 9.6 6.9 6.9 6.9
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 int 1 -2 3 1 -4 5 40000 9 -10 -- 2 -1 4 2 -3 6 40001 10 -9
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 float 1.5 3.8 -2.1 6.4 7.9 -2.1 -- 2.5 4.8 -1.1 7.4 8.9 -1.1
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 int 2 4 6 8 12 12 14 16 18 20 -- 3 5 7 9 13 13 15 17 19 21
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 int 1 -2 3 1 -4 5 40000 9 1 -10 -- 2 -1 4 2 -3 6 40001 10 2 -9
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 int 3 -1 0 10 11 -5 9 0 -2 -2 -7 -- 4 0 1 11 12 -4 10 1 -1 -1 -6
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 int -5 9 20000 -1 9 -- -4 10 20001 0 10
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 int 1 -2 3 1 -4 -1 5 40000 9 1 -10 -- 2 -1 4 2 -3 0 6 40001 10 2 -9
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 int 1 -2 3 1 -4 5 40000 9 -10 1 -- 2 -1 4 2 -3 6 40001 10 -9 2
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 int -1 0 10 -5 -2 -7 -- 0 1 11 -4 -1 -6
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 int 5 9 -2 6 5 0 -1 -8 3 5 -- 6 10 -1 7 6 1 0 -7 4 6
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 int -5 18 9 20000 14 -1 9 -5 -- -4 19 10 20001 15 0 10 -4
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 int 3 -2 0 10 11 -5 9 -2 -7 -- 4 -1 1 11 12 -4 10 -1 -6
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 int 10000 20000 30000 40000 50000 -3 60000 70000 80000 90000 20 -3 20 -- 10001 20001 30001 40001 50001 -2 60001 70001 80001 90001 21 -2 21
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 int 1 6 10 16 18 5 20 1 -- 2 7 11 17 19 6 21 2
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 int 0 0 -- 1 1
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 int 20000 30000 40000 50000 60000 70000 80000 90000 100000 90000 60000 -- 20001 30001 40001 50001 60001 70001 80001 90001 100001 90001 60001
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 int 0 1 0 0 1 0 1 1 -- 1 2 1 1 2 1 2 2
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 int -5 20000 -3 -2 -2 -2 -- -4 20001 -2 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 int 5 10 5 0 -1 -8 3 10 -- 6 11 6 1 0 -7 4 11
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 int 1 4 6 8 20 12 14 4 20 7 20 -- 2 5 7 9 21 13 15 5 21 8 21
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 int 1 4 6 8 10 20 16 14 20 4 4 14 -- 2 5 7 9 11 21 17 15 21 5 5 15
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 int 0 1 0 0 1 0 1 1 1 -- 1 2 1 1 2 1 2 2 2
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 int 60000 4 6 8 10 16 9 18 9 -- 60001 5 7 9 11 17 10 19 10
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 int 10 1 4 6 8 17 14 9 16 20 -- 11 2 5 7 9 18 15 10 17 21
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 int 1 4 6 8 10 16 20 10 -- 2 5 7 9 11 17 21 11
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 int 0 1 1 1 -- 1 2 2 2
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 int 1 4 6 8 4 20 16 14 4 20 20 20 3 10 1 -- 2 5 7 9 5 21 17 15 5 21 21 21 4 11 2
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 int 1 -2 3 1 -4 -1 5 40000 9 1 -10 -1 -- 2 -1 4 2 -3 0 6 40001 10 2 -9 0
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 int 5 10 6 5 0 -1 -8 3 -1 -- 6 11 7 6 1 0 -7 4 0
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 int 2 -7 4 6 8 80000 12 14 16 18 0 20 2 -- 3 -6 5 7 9 80001 13 15 17 19 1 21 3
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 float -3.4 -0.5 0 3.2 -0.5 5.9 8.6 5.9 5.9 -- -2.4 0.5 1 4.2 0.5 6.9 9.6 6.9 6.9
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 int -5 -4 -3 -2 -1 -3 -- -4 -3 -2 -1 0 -2
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 int 90000 2 17 4 6 6 8 10 12 17 14 16 18 20 16 20 17 -- 90001 3 18 5 7 7 9 11 13 18 15 17 19 21 17 21 18
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 int 1 6 8 10 20 16 4 10000 20 7 -- 2 7 9 11 21 17 5 10001 21 8
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 int 5 11 6 5 0 -1 -8 3 -- 6 12 7 6 1 0 -7 4
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 int -5 -4 -3 8 -2 -1 -3 -3 -- -4 -3 -2 9 -1 0 -2 -2
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 int 10000 20000 30000 40000 50000 60000 70000 80000 70000 90000 100000 90000 -- 10001 20001 30001 40001 50001 60001 70001 80001 70001 90001 100001 90001
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 int 1 4 6 8 10 20 16 16 20 4 6 -- 2 5 7 9 11 21 17 17 21 5 7
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 int 1 4 6 100000 8 10 20 16 14 -- 2 5 7 100001 9 11 21 17 15
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 int 0 0 0 1 0 0 -- 1 1 1 2 1 1
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 int -5 8 9 20000 -1 9 -- -4 9 10 20001 0 10
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 int 1 4 6 10 16 18 20 -- 2 5 7 11 17 19 21
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 int 1 0 1 0 0 1 0 -- 2 1 2 1 1 2 1
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 int 1 4 6 8 20 50000 14 4 7 20 -- 2 5 7 9 21 50001 15 5 8 21
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 int 1 10000 4 6 8 9999 20 50000 14 4 7 20 -- 2 10001 5 7 9 10000 21 50001 15 5 8 21
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 int 1 -2 3 1 -4 -1 5 40000 9 1 -10 1 -- 2 -1 4 2 -3 0 6 40001 10 2 -9 2
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 int 1 -2 80000 3 -4 7 40000 9 -10 7 -- 2 -1 80001 4 -3 8 40001 10 -9 8
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 int 0 1 0 1 0 1 1 -- 1 2 1 2 1 2 2
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 int -2 3 1 -4 -1 5 40000 9 1 -10 -- -1 4 2 -3 0 6 40001 10 2 -9
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 int -5 20000 -3 -10 -2 -2 -1 -- -4 20001 -2 -9 -1 -1 0
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 int 1 4 6 8 10 20 16 15 4 15 -- 2 5 7 9 11 21 17 16 5 16
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 int 1 4 6 15 8 10 20 6 20 -- 2 5 7 16 9 11 21 7 21
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 int 1 6 8 10 20 16 14 20 8 -- 2 7 9 11 21 17 15 21 9
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 int 90000 17 4 6 6 8 10 12 17 14 16 18 20 16 20 17 -- 90001 18 5 7 7 9 11 13 18 15 17 19 21 17 21 18
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 int -5 -4 12 -3 -2 0 -2 90000 -1 -3 -- -4 -3 13 -2 -1 1 -1 90001 0 -2
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 int 1 5 6 8 10 12 14 16 18 20 14 -- 2 6 7 9 11 13 15 17 19 21 15
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 int 1 -2 3 -4 5 7 40000 9 -10 1 -- 2 -1 4 -3 6 8 40001 10 -9 2
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 int 1 4 6 8 4 20 16 14 4 20 20 20 10 1 -- 2 5 7 9 5 21 17 15 5 21 21 21 11 2
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 int 5 6 8 10 12 14 16 18 20 -- 6 7 9 11 13 15 17 19 21
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 int 10000 20000 30000 40000 50000 60000 70000 80000 90000 90000 -- 10001 20001 30001 40001 50001 60001 70001 80001 90001 90001
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 int 1 5 6 8 -1 20 16 14 4 20 7 6 -- 2 6 7 9 0 21 17 15 5 21 8 7
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 int 1 4 6 70000 10 20 16 14 20 20 5 -- 2 5 7 70001 11 21 17 15 21 21 6
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 int 10000 20000 30000 40000 50000 -3 -2 70000 80000 90000 20 -3 -- 10001 20001 30001 40001 50001 -2 -1 70001 80001 90001 21 -2
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 int 10000 20000 30000 60000 40000 50000 60000 70000 90000 100000 -- 10001 20001 30001 60001 40001 50001 60001 70001 90001 100001
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 int 0 1 0 0 0 -- 1 2 1 1 1
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 int 1 4 6 8 12 16 18 20 16 -- 2 5 7 9 13 17 19 21 17
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 int 5 70000 5 0 -1 -8 3 10 -- 6 70001 6 1 0 -7 4 11
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 int -5 20000 -3 -3 -- -4 20001 -2 -2
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 int 1 4 6 8 -4 20 16 15 20 4 15 -- 2 5 7 9 -3 21 17 16 21 5 16
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 int 1 4 6 8 10 12 16 18 19 -- 2 5 7 9 11 13 17 19 20
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 int 7 -5 8 9 20000 -1 9 -- 8 -4 9 10 20001 0 10
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 int 1 4 6 8 20 12 16 18 -- 2 5 7 9 21 13 17 19
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 int 1 4 12 8 17 14 9 16 -10 -- 2 5 13 9 18 15 10 17 -9
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 int 1 -2 3 1 -3 -1 5 40000 9 1 9999 -10 -- 2 -1 4 2 -2 0 6 40001 10 2 10000 -9
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 int -3 1 4 6 8 10 14 9 16 20 20 -- -2 2 5 7 9 11 15 10 17 21 21
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 int 90000 17 4 6 6 8 10 12 17 14 16 18 20 16 20 17 20 -- 90001 18 5 7 7 9 11 13 18 15 17 19 21 17 21 18 21
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 int 4 6 8 10 20 16 15 20 4 15 -- 5 7 9 11 21 17 16 21 5 16
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 int 10 1 4 6 8 17 14 9 20 -- 11 2 5 7 9 18 15 10 21
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 int 1 4 6 8 10 12 16 18 20 1 -- 2 5 7 9 11 13 17 19 21 2
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 int 1 6 8 10 20 4 10000 18 7 1 -- 2 7 9 11 21 5 10001 19 8 2
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 int -2 3 1 -1 5 40000 9 1 -10 -- -1 4 2 0 6 40001 10 2 -9
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 int 1 4 6 20 10 20 16 14 20 4 4 14 -- 2 5 7 21 11 21 17 15 21 5 5 15
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 int 7 -5 8 9 20000 -1 9 20000 -- 8 -4 9 10 20001 0 10 20001
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 int 0 1 0 1 1 -- 1 2 1 2 2
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 int 9 1 -2 3 1 -4 -1 5 40000 9 1 -10 1 -- 10 2 -1 4 2 -3 0 6 40001 10 2 -9 2
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 int 5 9 6 5 0 30000 3 -8 3 -- 6 10 7 6 1 30001 4 -7 4
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 int 10 1 -7 4 6 8 17 14 9 20 -- 11 2 -6 5 7 9 18 15 10 21
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 int 1 4 6 8 10 20 50000 14 4 20 20 -- 2 5 7 9 11 21 50001 15 5 21 21
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 int 1 4 6 8 10 3 16 14 4 20 20 -- 2 5 7 9 11 4 17 15 5 21 21
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 float 1.5 3.8 8.6 6.4 -- 2.5 4.8 9.6 7.4
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 int 1 4 6 8 10 20 50000 14 21 4 20 20 -- 2 5 7 9 11 21 50001 15 22 5 21 21
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 int 10000 20000 30000 40000 50000 60000 70000 80000 90000 100000 70000 100000 -- 10001 20001 30001 40001 50001 60001 70001 80001 90001 100001 70001 100001
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 int -5 -4 -3 8 -2 -1 -3 -- -4 -3 -2 9 -1 0 -2
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 int 10000 20000 30000 40000 50000 60000 70000 80000 90000 90000 70000 -- 10001 20001 30001 40001 50001 60001 70001 80001 90001 90001 70001
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 int -1 0 10 -5 9 -2 9 -- 0 1 11 -4 10 -1 10
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 int 90000 2 17 4 -7 6 8 10 12 17 13 14 16 18 20 16 20 2 -- 90001 3 18 5 -6 7 9 11 13 18 14 15 17 19 21 17 21 3
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 int 1 4 20 6 8 16 14 9 21 16 20 -- 2 5 21 7 9 17 15 10 22 17 21
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 int -2 -5 -4 -3 -2 -1 -3 -- -1 -4 -3 -2 -1 0 -2
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 int 0 0 1 0 0 -- 1 1 2 1 1
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 int 1 4 6 8 4 6 20 16 14 4 20 20 20 3 10 1 -- 2 5 7 9 5 7 21 17 15 5 21 21 21 4 11 2
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 int -3 4 6 8 10 20 16 14 4 20 20 20 -- -2 5 7 9 11 21 17 15 5 21 21 21
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 int 90000 2 17 4 6 6 8 10 12 16 14 16 18 20 16 20 17 90000 -- 90001 3 18 5 7 7 9 11 13 17 15 17 19 21 17 21 18 90001
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 float 1.5 8.6 3.8 -2.1 6.4 1.5 7.9 -2.1 -- 2.5 9.6 4.8 -1.1 7.4 2.5 8.9 -1.1
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 float 0.5090263789060623 -2.1 6.4 7.9 -- 1.5090263789060623 -1.1 7.4 8.9
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 float -0.5 3.0555994730975744 0 3.8745762456886825 5.9 8.6 5.9 7.9 5.9 -- 0.5 4.055599473097574 1 4.874576245688683 6.9 9.6 6.9 8.9 6.9
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 int 1 4 6 8 14 16 20 20 14 -- 2 5 7 9 15 17 21 21 15
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 int 1 4 6 8 10 10 20 16 14 20 -- 2 5 7 9 11 11 21 17 15 21
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 int 1 5 6 8 10 12 14 16 18 20 14 5 -- 2 6 7 9 11 13 15 17 19 21 15 6
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 int 1 4 6 8 10 12 16 18 20 6 10 -- 2 5 7 9 11 13 17 19 21 7 11
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 int 6 8 10 11 14 16 18 20 12 -- 7 9 11 12 15 17 19 21 13
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 int 7 6 6 -- 8 7 7
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 int 1 4 6 -1 16 18 5 20 12 -- 2 5 7 0 17 19 6 21 13
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 int 90000 17 4 6 6 8 10 12 17 14 16 18 16 20 17 20 -- 90001 18 5 7 7 9 11 13 18 15 17 19 17 21 18 21
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 int -5 -3 20000 -3 -2 -2 -- -4 -2 20001 -2 -1 -1
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 int 1 -2 80000 3 -4 7 40000 9 -10 7 7 -- 2 -1 80001 4 -3 8 40001 10 -9 8 8
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 int -3 1 4 6 8 2 10 14 9 16 20 20 -- -2 2 5 7 9 3 11 15 10 17 21 21
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 int 100000 20000 -3 -2 -2 -2 -2 -2 -- 100001 20001 -2 -1 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 int 5 10 5 12 0 -1 -8 20000 10 -- 6 11 6 13 1 0 -7 20001 11
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 int 1 6 8 20 17 18 -- 2 7 9 21 18 19
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 int 1 4 13 6 8 10 20 50000 14 4 20 20 -- 2 5 14 7 9 11 21 50001 15 5 21 21
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 int 3 -2 0 10 11 -5 11 9 -2 -7 -- 4 -1 1 11 12 -4 12 10 -1 -6
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 int 1 5 6 8 5 -1 20 16 14 4 20 7 6 -- 2 6 7 9 6 0 21 17 15 5 21 8 7
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 int 1 -2 3 1 -4 5 40000 9 -10 8 1 -- 2 -1 4 2 -3 6 40001 10 -9 9 2
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 int -5 -4 12 -3 -2 0 -2 90000 -1 -3 0 -- -4 -3 13 -2 -1 1 -1 90001 0 -2 1
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 float -3.4 -2 -0.5 0 5.9 8.6 3.8 -- -2.4 -1 0.5 1 6.9 9.6 4.8
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 int 1 21 4 6 8 10 16 20 10 -- 2 22 5 7 9 11 17 21 11
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 float -3.4 -2 -0.5 0 5.9 8.6 3.8 5.9 -- -2.4 -1 0.5 1 6.9 9.6 4.8 6.9
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 int 1 4 6 8 18 10 19 16 14 20 20 -- 2 5 7 9 19 11 20 17 15 21 21
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 int 19999 30000 40000 50000 60000 70001 80000 70000 90000 100000 90000 60000 -- 20000 30001 40001 50001 60001 70002 80001 70001 90001 100001 90001 60001
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 int 9999 20000 30000 40000 50000 60000 70000 80000 90000 100000 -- 10000 20001 30001 40001 50001 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 int 0 1 0 0 0 1 0 1 1 1 -- 1 2 1 1 1 2 1 2 2 2
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 int 4 6 8 10 20 16 15 10 20 4 -- 5 7 9 11 21 17 16 11 21 5
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 int 2 5 6 10 12 14 16 18 0 20 16 -- 3 6 7 11 13 15 17 19 1 21 17
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 int 1 4 6 8 10 20 16 18 20 19 20 20 -- 2 5 7 9 11 21 17 19 21 20 21 21
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 int 10000 20000 -10 40000 60000 70000 80000 90000 100000 -- 10001 20001 -9 40001 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 int 10000 -3 20000 30000 40000 50000 60000 70000 80000 90000 100000 90000 100000 -- 10001 -2 20001 30001 40001 50001 60001 70001 80001 90001 100001 90001 100001
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 int 4 6 8 10 12 14 16 18 0 20 -- 5 7 9 11 13 15 17 19 1 21
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 int 20000 30000 40000 50000 60000 70000 80000 100000 90000 60000 -- 20001 30001 40001 50001 60001 70001 80001 100001 90001 60001
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 int 7 8 7 -- 8 9 8
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 int 7 5 6 8 10 12 14 -8 18 20 -- 8 6 7 9 11 13 15 -7 19 21
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 int 1 -2 3 -4 5 7 40000 9 -10 1 3 3 -2 -- 2 -1 4 -3 6 8 40001 10 -9 2 4 4 -1
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 int 0 1 1 -- 1 2 2
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 float -0.5 3.0555994730975744 0 5.9 8.6 5.9 7.041313375938212 5.9 5.9 -- 0.5 4.055599473097574 1 6.9 9.6 6.9 8.041313375938213 6.9 6.9
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 int -8 5 9 -2 1 6 5 0 -1 -7 3 0 -- -7 6 10 -1 2 7 6 1 0 -6 4 1
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 int 90000 2 17 4 6 6 8 10 12 17 14 16 18 20 19 16 20 17 -- 90001 3 18 5 7 7 9 11 13 18 15 17 19 21 20 17 21 18
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 int 1 4 6 8 -4 10 12 16 18 20 -- 2 5 7 9 -3 11 13 17 19 21
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 int -5 8 9 20000 -1 9 9 -- -4 9 10 20001 0 10 10
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 int 1 4 6 8 10 20 16 18 20 19 20 20 20 -- 2 5 7 9 11 21 17 19 21 20 21 21 21
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 int 1 4 6 8 10 20 50000 15 4 20 10 20 -- 2 5 7 9 11 21 50001 16 5 21 11 21
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 int 1 4 6 8 10 16 20 10 10 -- 2 5 7 9 11 17 21 11 11
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 int -8 5 9 -2 1 5 0 -1 -8 4 1 -- -7 6 10 -1 2 6 1 0 -7 5 2
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 int 1 6 8 10 20 -5 14 20 -- 2 7 9 11 21 -4 15 21
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 int 1 4 6 8 19 4 20 16 14 4 20 20 20 3 10 1 3 -- 2 5 7 9 20 5 21 17 15 5 21 21 21 4 11 2 4
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 int -5 -4 -3 8 -2 9999 -1 -3 30000 -3 -- -4 -3 -2 9 -1 10000 0 -2 30001 -2
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 int 1 4 6 20 10 20 16 14 20 4 4 -7 14 -- 2 5 7 21 11 21 17 15 21 5 5 -6 15
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 int 60000 10 4 6 8 10 16 9 18 9 -- 60001 11 5 7 9 11 17 10 19 10
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 int 1 4 6 19 10 20 16 14 20 20 6 -- 2 5 7 20 11 21 17 15 21 21 7
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 int 0 0 0 0 1 0 1 -- 1 1 1 1 2 1 2
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 int 20 1 4 6 8 10 16 14 20 4 -- 21 2 5 7 9 11 17 15 21 5
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 int 1 4 6 8 10 20 16 16 15 20 4 -- 2 5 7 9 11 21 17 17 16 21 5
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 int 1 4 5 6 8 17 14 9 16 20 -- 2 5 6 7 9 18 15 10 17 21
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 int 7 6 6 7 -- 8 7 7 8
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 int 7 5 6 8 10 12 -8 18 20 -- 8 6 7 9 11 13 -7 19 21
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 int 3 -2 0 10 11 -5 11 9 -2 0 -7 -- 4 -1 1 11 12 -4 12 10 -1 1 -6
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 int 1 -2 3 -4 40000 12 9 -10 -- 2 -1 4 -3 40001 13 10 -9
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 int 2 4 6 6 8 9 12 17 9 14 16 18 20 -- 3 5 7 7 9 10 13 18 10 15 17 19 21
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 int -5 -4 12 -3 -2 0 -2 -1 -2 -- -4 -3 13 -2 -1 1 -1 0 -1
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 int 1 4 6 8 10 20 16 18 20 8 -- 2 5 7 9 11 21 17 19 21 9
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 int 4 6 8 10 20 16 15 10 20 4 4 -- 5 7 9 11 21 17 16 11 21 5 5
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 int 5 1 4 6 8 10 20 16 14 16 -- 6 2 5 7 9 11 21 17 15 17
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 int 1 4 6 8 4 20 16 14 4 20 20 3 10 1 -- 2 5 7 9 5 21 17 15 5 21 21 4 11 2
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 int 2 1 4 6 8 10 12 14 16 18 0 19 -- 3 2 5 7 9 11 13 15 17 19 1 20
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 int -5 8 21 20000 -1 9 -5 -- -4 9 22 20001 0 10 -4
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 float 1.5 8.6 3.8 -2.1 6.4 2.443642398169077 1.5 7.9 -2.1 -- 2.5 9.6 4.8 -1.1 7.4 3.443642398169077 2.5 8.9 -1.1
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 int 1 4 8 -4 20 16 15 20 4 15 -- 2 5 9 -3 21 17 16 21 5 16
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 int 80000 -2 3 -4 40000 12 9 -10 -- 80001 -1 4 -3 40001 13 10 -9
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 int 1 4 6 8 10 20 16 20 4 15 4 -- 2 5 7 9 11 21 17 21 5 16 5
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 int 1 4 6 8 10 14 8 16 20 20 -- 2 5 7 9 11 15 9 17 21 21
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 int 1 4 6 8 10 20 16 18 20 20 9999 20 -- 2 5 7 9 11 21 17 19 21 21 10000 21
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 int -2 80000 3 -4 7 40000 9 -10 7 7 -- -1 80001 4 -3 8 40001 10 -9 8 8
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 int 1 4 6 8 10 9 16 20 20 -- 2 5 7 9 11 10 17 21 21
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 int 1 4 6 8 -4 20 16 15 20 16 4 15 20 -- 2 5 7 9 -3 21 17 16 21 17 5 16 21
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 int 6 8 10 11 14 16 18 20 12 20 -- 7 9 11 12 15 17 19 21 13 21
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 int 80000 -2 3 -4 40000 12 9 -10 -1 -- 80001 -1 4 -3 40001 13 10 -9 0
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 int -5 -4 12 -3 -2 0 -2 90000 -1 -3 -3 0 -- -4 -3 13 -2 -1 1 -1 90001 0 -2 -2 1
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 int 0 6 8 17 20 17 -- 1 7 9 18 21 18
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 int 1 4 6 8 4 6 20 16 14 4 20 20 20 3 10 -- 2 5 7 9 5 7 21 17 15 5 21 21 21 4 11
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 int -2 3 1 -5 -1 5 40000 9 1 -10 -- -1 4 2 -4 0 6 40001 10 2 -9
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 int 1 4 6 8 4 20 16 14 4 20 3 10 1 -- 2 5 7 9 5 21 17 15 5 21 4 11 2
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 int 1 4 6 8 10 10 2 20 16 14 20 -- 2 5 7 9 11 11 3 21 17 15 21
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 int -2 3 3 1 -6 -4 -1 5 40000 9 1 -10 5 -- -1 4 4 2 -5 -3 0 6 40001 10 2 -9 6
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 int 1 4 6 8 10 12 16 18 20 6 10 10 -- 2 5 7 9 11 13 17 19 21 7 11 11
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 int 1 4 6 8 10 20 16 7 15 4 15 -- 2 5 7 9 11 21 17 8 16 5 16
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 int -5 20000 -3 -2 -2 -2 -2 -- -4 20001 -2 -1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 int 1 4 5 6 8 17 40000 9 16 20 -- 2 5 6 7 9 18 40001 10 17 21
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 int 2 4 6 8 10 12 14 16 18 0 16 20 -- 3 5 7 9 11 13 15 17 19 1 17 21
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 int 1 4 6 8 4 60000 20 16 14 4 20 20 20 3 10 1 3 -- 2 5 7 9 5 60001 21 17 15 5 21 21 21 4 11 2 4
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 float 1.5 8.6 3.8 -2.707945416165158 6.4 2.443642398169077 7.9 -2.1 -- 2.5 9.6 4.8 -1.707945416165158 7.4 3.443642398169077 8.9 -1.1
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 int 1 4 6 8 10 20 50000 14 4 20000 20 -- 2 5 7 9 11 21 50001 15 5 20001 21
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 int -6 -5 8 21 20000 -1 9 -5 -- -5 -4 9 22 20001 0 10 -4
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 int -8 5 9 -2 1 6 5 0 -7 3 0 -- -7 6 10 -1 2 7 6 1 -6 4 1
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 int 0 1 0 1 0 0 0 -- 1 2 1 2 1 1 1
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 int 3 -1 6 0 10 -5 9 0 -7 -- 4 0 7 1 11 -4 10 1 -6
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 int 0 0 0 -- 1 1 1
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 int 0 4 6 8 10 12 14 16 18 20 -- 1 5 7 9 11 13 15 17 19 21
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 int 1 4 6 15 8 10 20 6 20 20 -- 2 5 7 16 9 11 21 7 21 21
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 float -0.5 3.0555994730975744 0 8.6 5.9 7.041313375938212 5.9 5.9 -- 0.5 4.055599473097574 1 9.6 6.9 8.041313375938213 6.9 6.9
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 int -40 80000 90000 21 -3 14 18 -2 87 -- -39 80001 90001 22 -2 15 19 -1 88
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 int -5 -4 -3 -2 -- -4 -3 -2 -1
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 int 0 1 1 1 1 -- 1 2 2 2 2
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 int 4 6 8 10 20 16 15 20 4 15 15 -- 5 7 9 11 21 17 16 21 5 16 16
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 float 1.5 8.6 3.8 -2.707945416165158 6.6038246269482945 2.443642398169077 7.9 -2.1 -- 2.5 9.6 4.8 -1.707945416165158 7.6038246269482945 3.443642398169077 8.9 -1.1
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 int 1 -2 -4 40000 12 9 -10 -- 2 -1 -3 40001 13 10 -9
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 int 6 8 10 11 14 10 16 18 20 12 20 -- 7 9 11 12 15 11 17 19 21 13 21
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 int 20000 -3 -3 -- 20001 -2 -2
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 int 0 0 0 0 0 -- 1 1 1 1 1
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 int 1 4 6 8 10 20 16 14 4 20 8 6 -- 2 5 7 9 11 21 17 15 5 21 9 7
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 int 6 8 10 -4 14 10 16 18 20 12 20 -- 7 9 11 -3 15 11 17 19 21 13 21
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 int 20000 30000 40000 50000 60000 70000 80000 90000 100000 70000 -- 20001 30001 40001 50001 60001 70001 80001 90001 100001 70001
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 int 1 4 6 8 10 20 16 7 15 4 15 8 -- 2 5 7 9 11 21 17 8 16 5 16 9
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 int 80000 -2 3 -4 40000 12 9 -10 40000 -- 80001 -1 4 -3 40001 13 10 -9 40001
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 int 5 70000 0 -1 -8 3 10 -- 6 70001 1 0 -7 4 11
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 int -8 5 9 -2 1 6 5 0 0 -7 3 0 -- -7 6 10 -1 2 7 6 1 1 -6 4 1
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 int -5 18 9 14 -1 9 -5 -- -4 19 10 15 0 10 -4
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 int 1 8 10 20 -5 14 20 20 -- 2 9 11 21 -4 15 21 21
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 int 1 4 6 87 8 10 20 50000 15 4 20 10 19 -- 2 5 7 88 9 11 21 50001 16 5 21 11 20
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 int 1 4 6 8 4 6 20 16 14 4 20 20 20 3 10 1 3 -- 2 5 7 9 5 7 21 17 15 5 21 21 21 4 11 2 4
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 int 1 -2 3 -4 5 -6 7 -8 9 -10 1 -- 2 -1 4 -3 6 -5 8 -7 10 -9 2
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 int 1 4 6 2 10 20 16 5 15 4 20 -- 2 5 7 3 11 21 17 6 16 5 21
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 int 1 4 6 8 10 20 16 14 20 4 14 -- 2 5 7 9 11 21 17 15 21 5 15
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 int 1 4 6 8 4 60000 20 16 14 4 20 20 20 3 10 1 3 20 -- 2 5 7 9 5 60001 21 17 15 5 21 21 21 4 11 2 4 21
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 int 10000 20000 30000 40000 50000 60000 70000 80000 90000 9999 100000 -- 10001 20001 30001 40001 50001 60001 70001 80001 90001 10000 100001
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 int 2 4 6 6 8 10 12 17 14 16 20 -- 3 5 7 7 9 11 13 18 15 17 21
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 int 10000 20000 30000 7 40000 50000 60000 70000 80000 90000 100000 -- 10001 20001 30001 8 40001 50001 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 int 2 -7 4 6 8 80000 5 12 14 16 18 0 20 2 -- 3 -6 5 7 9 80001 6 13 15 17 19 1 21 3
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 int -5 -4 12 -3 -2 0 -2 90000 -- -4 -3 13 -2 -1 1 -1 90001
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 float 1.5 3.8 -2.1 6.4 3.8 3.8 -- 2.5 4.8 -1.1 7.4 4.8 4.8
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 float -0.5 1.5 3.8 -2.1 6.4 7.9 6.4 -- 0.5 2.5 4.8 -1.1 7.4 8.9 7.4
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 int 2 1 4 6 8 12 14 16 18 0 19 -- 3 2 5 7 9 13 15 17 19 1 20
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 int 5 9 -9 14 6 5 0 -1 -8 3 -- 6 10 -8 15 7 6 1 0 -7 4
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 int 1 -2 3 -4 9 -10 -- 2 -1 4 -3 10 -9
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 int -3 4 6 8 10 20 16 14 4 20 11 20 -- -2 5 7 9 11 21 17 15 5 21 12 21
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 int 6 8 10 20 16 15 10 20 4 4 -- 7 9 11 21 17 16 11 21 5 5
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 int 1 4 6 8 10 11 6 12 17 18 20 6 10 -- 2 5 7 9 11 12 7 13 18 19 21 7 11
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 int 7 -5 8 9 20001 -1 9 -1 -- 8 -4 9 10 20002 0 10 0
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 int 9 1 -2 3 1 -4 -1 5 40000 9 1 -10 1 9 -- 10 2 -1 4 2 -3 0 6 40001 10 2 -9 2 10
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 int 0 0 1 1 0 0 1 0 1 1 1 -- 1 1 2 2 1 1 2 1 2 2 2
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 int 10000 20000 30000 7 40000 50000 60000 70000 80000 90000 100000 70000 -- 10001 20001 30001 8 40001 50001 60001 70001 80001 90001 100001 70001
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 int -29 67 13 11 -- -28 68 14 12
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 int -5 18 -6 9 14 -1 9 -5 -- -4 19 -5 10 15 0 10 -4
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 int 0 1 0 1 0 0 1 0 0 -- 1 2 1 2 1 1 2 1 1
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 int 1 4 6 8 10 19 20 16 18 20 19 20 20 20 -- 2 5 7 9 11 20 21 17 19 21 20 21 21 21
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 int 2 2 4 6 8 10 12 14 16 18 0 20 -- 3 3 5 7 9 11 13 15 17 19 1 21
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 int 1 4 6 8 -40 14 16 20 20 14 -- 2 5 7 9 -39 15 17 21 21 15
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 int 6 6 7 7 -- 7 7 8 8
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 int 90000 2 17 4 6 6 8 12 17 16 18 20 16 20 -- 90001 3 18 5 7 7 9 13 18 17 19 21 17 21
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 int 17 1 4 6 8 10 16 18 -- 18 2 5 7 9 11 17 19
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 int 1 -2 3 1 -4 40000 9 -10 8 1 -- 2 -1 4 2 -3 40001 10 -9 9 2
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 int 2 4 6 6 8 10 80000 17 14 16 18 20 16 20 -- 3 5 7 7 9 11 80001 18 15 17 19 21 17 21
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 int 1 30000 6 10 20 16 18 20 2 -- 2 30001 7 11 21 17 19 21 3
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 int -5 -4 12 -2 0 -2 90000 -1 -- -4 -3 13 -1 1 -1 90001 0
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 int -5 -4 12 -3 -2 0 -2 -1 -2 -1 -- -4 -3 13 -2 -1 1 -1 0 -1 0
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 float -0.5 3.0555994730975744 0 5.9 8.6 5.9 7.041313375938212 5.9 1.5 5.9 8.6 -- 0.5 4.055599473097574 1 6.9 9.6 6.9 8.041313375938213 6.9 2.5 6.9 9.6
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 float -0.5 0 4.228643506945893 8.6 5.9 7.041313375938212 5.9 5.9 -- 0.5 1 5.228643506945893 9.6 6.9 8.041313375938213 6.9 6.9
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 int 90000 4 6 8 10 16 20 10 -- 90001 5 7 9 11 17 21 11
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 int 10000 20000 -9 60000 70000 80000 90000 100000 -- 10001 20001 -8 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 int 1 6 8 10 16 20 10 -- 2 7 9 11 17 21 11
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 int 20 -5 18 9 20000 -1 9 -5 -- 21 -4 19 10 20001 0 10 -4
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 float 1.5 8.6 3.8 -2.707945416165158 2.443642398169077 7.9 -2.1 -- 2.5 9.6 4.8 -1.707945416165158 3.443642398169077 8.9 -1.1
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 int 1 4 6 8 10 17 20 17 18 20 20 9999 20 -- 2 5 7 9 11 18 21 18 19 21 21 10000 21
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 int 1 4 6 8 -2 20 16 15 20 4 4 -- 2 5 7 9 -1 21 17 16 21 5 5
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 int 1 4 6 8 12 16 18 19 16 -- 2 5 7 9 13 17 19 20 17
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 int 1 5 6 8 -1 20 16 14 4 67 20 7 6 -- 2 6 7 9 0 21 17 15 5 68 21 8 7
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 int 0 1 0 1 1 0 1 -- 1 2 1 2 2 1 2
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 int 1 -9 4 6 18 8 10 16 20 10 10 -- 2 -8 5 7 19 9 11 17 21 11 11
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 int 5 11 6 5 0 -1 -8 3 -8 -- 6 12 7 6 1 0 -7 4 -7
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 int -2 3 1 -4 -1 5 40000 9 -10 5 -- -1 4 2 -3 0 6 40001 10 -9 6
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 int 9 1 -29 -2 3 1 -4 -1 5 0 40000 9 1 -10 1 9 -- 10 2 -28 -1 4 2 -3 0 6 1 40001 10 2 -9 2 10
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 int -29 13 11 -29 -- -28 14 12 -28
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 int 1 19 4 6 8 10 20 16 14 4 20 20 -- 2 20 5 7 9 11 21 17 15 5 21 21
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 int 1 5 6 13 8 -1 20 16 14 4 67 1 7 6 -- 2 6 7 14 9 0 21 17 15 5 68 2 8 7
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 float 2.443642398169077 -3.4 -2 -0.5 0 5.9 8.6 3.8 -- 3.443642398169077 -2.4 -1 0.5 1 6.9 9.6 4.8
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 int 2 1 4 6 8 10 12 14 16 18 16 19 -- 3 2 5 7 9 11 13 15 17 19 17 20
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 int 1 4 6 8 10 20 16 100000 15 4 15 8 -- 2 5 7 9 11 21 17 100001 16 5 16 9
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 int -5 -3 20000 -3 -2 -3 -- -4 -2 20001 -2 -1 -2
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 int 1 4 6 8 10 20 16 4 1 20 7 6 -- 2 5 7 9 11 21 17 5 2 21 8 7
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 int 90000 2 17 4 6 8 10 12 17 14 16 18 20 16 20 -- 90001 3 18 5 7 9 11 13 18 15 17 19 21 17 21
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 int 5 10 5 0 -1 -8 3 -1 -- 6 11 6 1 0 -7 4 0
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 int 1 -9 4 6 18 8 10 9 -- 2 -8 5 7 19 9 11 10
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 int 90000 2 17 4 6 8 10 12 17 14 40000 16 18 20 16 20 -- 90001 3 18 5 7 9 11 13 18 15 40001 17 19 21 17 21
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 int 49999 1 4 13 6 8 -1 10 20 50000 14 4 20 20 4 -- 50000 2 5 14 7 9 0 11 21 50001 15 5 21 21 5
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 int 20000 30000 40000 50000 19999 60000 70000 100000 90000 60000 -- 20001 30001 40001 50001 20000 60001 70001 100001 90001 60001
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 int -5 -4 -3 8 -2 -1 -3 -3 -4 -- -4 -3 -2 9 -1 0 -2 -2 -3
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 int -4 1 -2 3 -4 5 -3 7 40000 9 6 1 -- -3 2 -1 4 -3 6 -2 8 40001 10 7 2
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 int 60000 4 6 8 10 7 9 18 9 8 -- 60001 5 7 9 11 8 10 19 10 9
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 float -0.5 3.0555994730975744 0 5.9 8.6 5.9 5.9 5.9 -- 0.5 4.055599473097574 1 6.9 9.6 6.9 6.9 6.9
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 int 1 4 12 8 17 14 9 16 -10 8 -- 2 5 13 9 18 15 10 17 -9 9
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 int 1 -2 3 1 -3 -1 5 40000 9999 -10 1 -- 2 -1 4 2 -2 0 6 40001 10000 -9 2
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 int 2 4 6 8 9 12 17 9 14 16 18 20 -- 3 5 7 9 10 13 18 10 15 17 19 21
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 int -8 5 8 -2 6 5 0 -1 70001 -8 3 -- -7 6 9 -1 7 6 1 0 70002 -7 4
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 int 1 2 1 4 6 8 10 12 14 16 18 0 20 10000 -- 2 3 2 5 7 9 11 13 15 17 19 1 21 10001
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 int 10000 20000 30000 40000 49999 -3 60000 -7 70000 80000 90000 100000 -- 10001 20001 30001 40001 50000 -2 60001 -6 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 int -5 20000 -3 -7 -3 -5 -- -4 20001 -2 -6 -2 -4
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 float 1.5 8.6 3.8 -2.1 2.443642398169077 1.5 7.9 -2.1 8.6 7.9 -- 2.5 9.6 4.8 -1.1 3.443642398169077 2.5 8.9 -1.1 9.6 8.9
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 int 1 4 6 8 4 6 20 16 14 5 4 20 20 20 3 10 -- 2 5 7 9 5 7 21 17 15 6 5 21 21 21 4 11
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 int 1 4 14 15 8 10 20 16 14 20 -- 2 5 15 16 9 11 21 17 15 21
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 int 1 4 6 8 10 10 20 16 14 49999 20 -- 2 5 7 9 11 11 21 17 15 50000 21
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 int 2 4 6 8 10 14 16 18 0 20 16 -- 3 5 7 9 11 15 17 19 1 21 17
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 int -8 5 8 6 5 0 -1 70001 -8 3 -- -7 6 9 7 6 1 0 70002 -7 4
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 int 0 4 6 8 10 20 16 14 20 4 -- 1 5 7 9 11 21 17 15 21 5
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 int 0 1 0 0 0 1 0 1 1 0 -- 1 2 1 1 1 2 1 2 2 1
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 int -6 -5 8 21 20000 -1 9 -- -5 -4 9 22 20001 0 10
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 int 4 6 8 10 12 14 16 20000 0 20 -- 5 7 9 11 13 15 17 20001 1 21
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 float -3.4 0 3.2 -0.5 5.9 7.780292177637895 5.9 5.9 3.2 -- -2.4 1 4.2 0.5 6.9 8.780292177637895 6.9 6.9 4.2
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 int 4 6 8 10 20 16 70001 20 4 15 -- 5 7 9 11 21 17 70002 21 5 16
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 int 1 -2 3 10 1 -4 -1 5 40000 9 -10 -- 2 -1 4 11 2 -3 0 6 40001 10 -9
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 int 1 6 8 10 16 20 10 20 16 -- 2 7 9 11 17 21 11 21 17
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 int 90000 2 17 4 6 8 10 12 16 15 16 18 20 16 20 16 -- 90001 3 18 5 7 9 11 13 17 16 17 19 21 17 21 17
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 int -29 13 11 -29 -29 -- -28 14 12 -28 -28
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 int 9 1 -29 -2 3 1 -4 -1 -29 5 0 40000 9 1 -10 9 -4 -- 10 2 -28 -1 4 2 -3 0 -28 6 1 40001 10 2 -9 10 -3
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 int -5 -4 -3 8 -2 -1 -3 -3 -3 -- -4 -3 -2 9 -1 0 -2 -2 -2
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 int -5 -4 -3 8 -2 -1 -3 -3 -3 -3 -- -4 -3 -2 9 -1 0 -2 -2 -2 -2
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 int 80000 -2 3 -4 40000 12 9 3 -- 80001 -1 4 -3 40001 13 10 4
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 int 4 6 8 20 12 20 14 4 20 20 -- 5 7 9 21 13 21 15 5 21 21
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 int 10000 20000 -10 40000 15 70000 79999 90000 100000 -- 10001 20001 -9 40001 16 70001 80000 90001 100001
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 int 1 6 8 10 20 16 1 14 20 -- 2 7 9 11 21 17 2 15 21
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 int 10000 4 6 8 10 14 16 18 -- 10001 5 7 9 11 15 17 19
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 float -0.5 1.5 3.8 6.4 7.9 6.4 -- 0.5 2.5 4.8 7.4 8.9 7.4
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 int 6 1 3 -4 5 40000 9 -10 -- 7 2 4 -3 6 40001 10 -9
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 int 1 21 4 6 8 9 10 16 -40 10 -- 2 22 5 7 9 10 11 17 -39 11
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 int -5 -4 12 -3 -2 0 -2 20001 -1 -3 -- -4 -3 13 -2 -1 1 -1 20002 0 -2
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 float 2.443642398169077 5.9 -40 -0.5 0 5.9 8.6 3.8 -- 3.443642398169077 6.9 -39 0.5 1 6.9 9.6 4.8
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 int -6 -5 8 21 20000 -1 10 -5 -- -5 -4 9 22 20001 0 11 -4
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 int 80000 7 -- 80001 8
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 int 1 21 6 8 9 10 16 -40 10 -- 2 22 7 9 10 11 17 -39 11
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 int -5 20000 -3 -7 -3 21 -5 -5 -5 -- -4 20001 -2 -6 -2 22 -4 -4 -4
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 int 1 4 6 16 18 5 20 1 -- 2 5 7 17 19 6 21 2
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 int 0 6 5 9999 17 20 17 -- 1 7 6 10000 18 21 18
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 int 1 4 6 87 8 10 20 50000 15 4 21 10 19 -- 2 5 7 88 9 11 21 50001 16 5 22 11 20
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 int 17 1 6 8 10 16 18 -- 18 2 7 9 11 17 19
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 int 2 5 6 11 12 14 16 18 0 20 2 -- 3 6 7 12 13 15 17 19 1 21 3
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 int -5 -4 12 -3 -2 0 -2 -2 -2 -- -4 -3 13 -2 -1 1 -1 -1 -1
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 int 90000 17 4 6 6 8 10 12 17 14 16 18 20 17 -- 90001 18 5 7 7 9 11 13 18 15 17 19 21 18
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 int -5 9 20000 9 -- -4 10 20001 10
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 int 7 -5 8 9 -1 9 -- 8 -4 9 10 0 10
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 float 2.443642398169077 5.870022616692514 -40 0.5090263789060623 0 5.9 8.6 3.8 -- 3.443642398169077 6.870022616692514 -39 1.5090263789060623 1 6.9 9.6 4.8
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 int -5 14 -3 -7 -3 -5 -- -4 15 -2 -6 -2 -4
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 int 1 4 6 18 19 16 14 60000 20 20 -- 2 5 7 19 20 17 15 60001 21 21
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 int 1 -2 3 1 -4 -1 5 40000 9 1 -10 -10 1 -- 2 -1 4 2 -3 0 6 40001 10 2 -9 -9 2
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 float 0.5071788072948802 8.6 3.8 -2.707945416165158 2.443642398169077 7.9 -2.1 -- 1.5071788072948802 9.6 4.8 -1.707945416165158 3.443642398169077 8.9 -1.1
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 int -5 -4 -3 -2 -4 -1 -- -4 -3 -2 -1 -3 0
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 int -5 -1 12 -3 -2 0 -2 90000 -- -4 0 13 -2 -1 1 -1 90001
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 int 1 4 8 17 14 9 16 20 -- 2 5 9 18 15 10 17 21
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 int 1 4 6 8 10 20 16 14 20 4 4 -3 -- 2 5 7 9 11 21 17 15 21 5 5 -2
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 int 1 -2 3 1 -4 5 40000 9 1 -10 -4 -- 2 -1 4 2 -3 6 40001 10 2 -9 -3
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 int 1 4 6 8 87 10 12 16 18 20 1 -- 2 5 7 9 88 11 13 17 19 21 2
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 int 2 4 6 8 10 12 14 16 18 0 16 -- 3 5 7 9 11 13 15 17 19 1 17
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 int 6 8 10 10 14 16 18 20 12 -- 7 9 11 11 15 17 19 21 13
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 int 1 4 6 8 18 10 19 16 14 20 20 1 -- 2 5 7 9 19 11 20 17 15 21 21 2
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 int 0 1 1 1 0 1 -- 1 2 2 2 1 2
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 float -0.5 1.5 3.8 -2.1 6.4 7.9 -2.707945416165158 -- 0.5 2.5 4.8 -1.1 7.4 8.9 -1.707945416165158
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 int 1 4 6 8 18 10 19 -2 14 20 20 1 -- 2 5 7 9 19 11 20 -1 15 21 21 2
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 int 3 -2 0 10 11 -5 11 9 -2 0 -7 0 11 -- 4 -1 1 11 12 -4 12 10 -1 1 -6 1 12
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 int 10000 -10 40000 60000 70000 80000 90000 100000 -- 10001 -9 40001 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 int 2 4 8 10 12 14 100000 16 18 0 16 20 -- 3 5 9 11 13 15 100001 17 19 1 17 21
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 int 16 10 4 6 8 7 10 12 14 16 18 -- 17 11 5 7 9 8 11 13 15 17 19
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 int 1 4 6 8 10 20 20 16 15 4 6 -- 2 5 7 9 11 21 21 17 16 5 7
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 int 4 6 8 14 10 12 14 16 20000 0 20 -- 5 7 9 15 11 13 15 17 20001 1 21
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 int 3 -2 6 0 10 -5 -6 0 -2 -7 10 -- 4 -1 7 1 11 -4 -5 1 -1 -6 11
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 int 3 -1 0 11 -5 0 -2 -7 -- 4 0 1 12 -4 1 -1 -6
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 int 1 2 -2 3 -4 9 -10 -- 2 3 -1 4 -3 10 -9
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 int -5 -4 12 -3 -2 0 90000 -1 -3 0 -- -4 -3 13 -2 -1 1 90001 0 -2 1
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 int 1 4 6 8 19 4 20 16 14 4 20 20 20 3 10 20 -9 3 -- 2 5 7 9 20 5 21 17 15 5 21 21 21 4 11 21 -8 4
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 float 3.0555994730975744 0 3.8745762456886825 5.9 8.6 5.9 7.9 5.9 -- 4.055599473097574 1 4.874576245688683 6.9 9.6 6.9 8.9 6.9
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 int 90000 2 17 4 6 8 10 12 17 14 16 18 20 16 20 17 -- 90001 3 18 5 7 9 11 13 18 15 17 19 21 17 21 18
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 int -4 -5 -4 -3 -2 0 -2 -1 -4 -- -3 -4 -3 -2 -1 1 -1 0 -3
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 int -5 20000 -3 -7 -3 -29 21 -5 -5 -5 -- -4 20001 -2 -6 -2 -28 22 -4 -4 -4
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 int 1 4 6 15 8 10 20 6 20 20 20 -- 2 5 7 16 9 11 21 7 21 21 21
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 int 3 -1 6 -1 10 19 -5 9 0 -2 -7 -- 4 0 7 0 11 20 -4 10 1 -1 -6
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 int 3 -2 0 10 11 -5 11 9 -2 0 -7 -5 -- 4 -1 1 11 12 -4 12 10 -1 1 -6 -4
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 int 1 4 6 8 10 3 16 14 4 20 -- 2 5 7 9 11 4 17 15 5 21
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 int 5 10 6 5 -29 0 -1 -8 3 -- 6 11 7 6 -28 1 0 -7 4
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 int 10 5 0 -1 -8 3 10 -- 11 6 1 0 -7 4 11
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 int 1 -2 3 5 1 -11 -4 5 40000 9 1 -10 -- 2 -1 4 6 2 -10 -3 6 40001 10 2 -9
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 int 1 6 8 10 11 20 16 -6 20 -- 2 7 9 11 12 21 17 -5 21
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 int -5 -4 -3 -2 -4 -1 -5 -- -4 -3 -2 -1 -3 0 -4
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 int 1 4 6 8 10 20 16 18 20 20 9999 20 20 -- 2 5 7 9 11 21 17 19 21 21 10000 21 21
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 int -5 18 -6 -7 14 -1 9 -1 -- -4 19 -5 -6 15 0 10 0
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 int 1 4 6 8 14 16 20 14 -- 2 5 7 9 15 17 21 15
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 int -5 9 20000 7 8 -- -4 10 20001 8 9
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 float 1.5 3.4008996588420715 1.8239643704054163 -2.1 6.4 7.9 -- 2.5 4.4008996588420715 2.8239643704054163 -1.1 7.4 8.9
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 int 1 4 6 8 10 20 20 16 15 4 80000 -- 2 5 7 9 11 21 21 17 16 5 80001
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 int 90000 4 8 -29 79999 16 20 10 79999 -- 90001 5 9 -28 80000 17 21 11 80000
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 float 1.5 0.5071788072948802 3.8 -2.707945416165158 7.9 -2.8003143062363973 -- 2.5 1.5071788072948802 4.8 -1.707945416165158 8.9 -1.8003143062363973
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 int 2 -7 4 6 80000 5 100000 12 14 16 18 0 20 2 -- 3 -6 5 7 80001 6 100001 13 15 17 19 1 21 3
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 float -0.5 3.0555994730975744 0 5.9 8.500534435887722 8.6 5.9 7.041313375938212 5.9 5.9 -- 0.5 4.055599473097574 1 6.9 9.500534435887722 9.6 6.9 8.041313375938213 6.9 6.9
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 int 1 10000 4 20001 8 9999 20 50000 14 4 7 20 9999 -- 2 10001 5 20002 9 10000 21 50001 15 5 8 21 10000
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 float -3.4 10.746488790862529 0 3.2 -0.5 5.9 7.780292177637895 5.9 5.9 3.2 -- -2.4 11.746488790862529 1 4.2 0.5 6.9 8.780292177637895 6.9 6.9 4.2
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 int -5 -4 12 -3 -2 0 -2 90000 90000 12 -- -4 -3 13 -2 -1 1 -1 90001 90001 13
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 int 20001 2 17 4 6 6 8 10 12 16 14 16 18 20 16 20 17 90000 17 16 -- 20002 3 18 5 7 7 9 11 13 17 15 17 19 21 17 21 18 90001 18 17
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 int 5 10 6 5 0 -1 -8 3 -1 5 -- 6 11 7 6 1 0 -7 4 0 6
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 int 1 5 6 8 10 12 14 16 1 20 14 5 10 -- 2 6 7 9 11 13 15 17 2 21 15 6 11
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 int 1 4 6 8 17 10 20 18 20 19 20 4 -- 2 5 7 9 18 11 21 19 21 20 21 5
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 int 1 -2 3 1 -3 -1 5 40000 9 1 -10 -1 -- 2 -1 4 2 -2 0 6 40001 10 2 -9 0
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 int -5 -4 12 -3 -2 0 -2 90000 -1 -3 -3 0 -1 -- -4 -3 13 -2 -1 1 -1 90001 0 -2 -2 1 0
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 int 1 -2 -4 5 7 40000 9 -10 1 3 3 -2 -- 2 -1 -3 6 8 40001 10 -9 2 4 4 -1
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 int 1 6 15 8 10 20 6 20 6 -- 2 7 16 9 11 21 7 21 7
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 int 1 4 6 10 16 18 12 20 -- 2 5 7 11 17 19 13 21
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 int -2 6 0 10 -5 -6 0 -2 -1 -7 10 -- -1 7 1 11 -4 -5 1 -1 0 -6 11
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 int 4 6 8 10 12 16 18 4 0 20 -- 5 7 9 11 13 17 19 5 1 21
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 int 90000 2 7 17 4 6 8 10 12 17 14 16 18 20 16 20 14 -- 90001 3 8 18 5 7 9 11 13 18 15 17 19 21 17 21 15
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 int 1 4 6 8 11 20 16 100000 15 4 15 8 -- 2 5 7 9 12 21 17 100001 16 5 16 9
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 float -0.5 1.5 3.711610788062952 -2.1 6.4 7.9 6.4 -- 0.5 2.5 4.711610788062952 -1.1 7.4 8.9 7.4
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 int 1 4 6 8 10 20 16 100000 15 15 8 -- 2 5 7 9 11 21 17 100001 16 16 9
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 int -3 1 4 6 8 2 10 21 14 9 16 20 20 -- -2 2 5 7 9 3 11 22 15 10 17 21 21
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 int 2 -7 4 6 80000 5 100000 12 14 16 18 0 2 -- 3 -6 5 7 80001 6 100001 13 15 17 19 1 3
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 int -5 -- -4
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 int -3 -2 -1 -- -2 -1 0
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 int -5 0 5 -10 20 -30 -- -4 1 6 -9 21 -29
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 float 2.5 3.7 1.1 0.5 -- 3.5 4.7 2.1 1.5
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 int 0 -- 1
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 float 2 3.5 -4 0 5000000000 -- 3 4.5 -3 1 5000000001
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 float 0.0 0.0 0.0 -- 1.0 1.0 1.0
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 float 1.5 -1.5 0.0 2.3 -2.3 -- 2.5 -0.5 1.0 3.3 -1.2999999999999998
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 int 10000 20000 30000 40000 60000 70000 80000 2 100000 -- 10001 20001 30001 40001 60001 70001 80001 3 100001
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 int 20000 20000 30000 40000 50000 60000 70000 80000 90000 100000 -- 20001 20001 30001 40001 50001 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 int 100000 20000 30000 40000 60000 70000 80000 2 100000 -- 100001 20001 30001 40001 60001 70001 80001 3 100001
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 int 1 0 1 0 -- 2 1 2 1
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 int 6 20000 20000 49999 30000 40000 50000 60000 70000 80000 90000 100000 -- 7 20001 20001 50000 30001 40001 50001 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 int 10000 20000 30000 40000 60000 70000 2 14 100000 -- 10001 20001 30001 40001 60001 70001 3 15 100001
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 int 10000 20000 30000 40000 50000 60000 70000 80000 90000 99999 -- 10001 20001 30001 40001 50001 60001 70001 80001 90001 100000
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 int 10000 20000 30000 40000 60000 70000 80000 2 -- 10001 20001 30001 40001 60001 70001 80001 3
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 int 10000 49999 20000 30000 40000 60000 70000 14 100000 10000 -- 10001 50000 20001 30001 40001 60001 70001 15 100001 10001
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 int -5 70000 -3 -3 -1 -- -4 70001 -2 -2 0
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 int -8 40000 5 9 -2 6 5 0 -1 -8 3 -- -7 40001 6 10 -1 7 6 1 0 -7 4
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 int -8 40000 5 9 -2 6 5 0 -1 -8 3 -1 9 -- -7 40001 6 10 -1 7 6 1 0 -7 4 0 10
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 int 10000 20000 30000 40000 60000 70000 80000 2 100000 60000 -- 10001 20001 30001 40001 60001 70001 80001 3 100001 60001
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 int 1 0 1 0 0 -- 2 1 2 1 1
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 int 10000 20000 30000 40000 60000 70000 2 60001 100000 60000 60000 -- 10001 20001 30001 40001 60001 70001 3 60002 100001 60001 60001
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 int 10000 20000 30000 40000 50000 60000 70000 5 90000 100000 -- 10001 20001 30001 40001 50001 60001 70001 6 90001 100001
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 int 10000 20000 90000 40000 60000 70000 80000 2 100000 60000 -- 10001 20001 90001 40001 60001 70001 80001 3 100001 60001
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 int 1 -2 3 -4 -1 5 -6 7 -8 9 -10 -4 -- 2 -1 4 -3 0 6 -5 8 -7 10 -9 -3
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 int 20000 30000 90000 40000 60000 70000 80000 2 40000 -- 20001 30001 90001 40001 60001 70001 80001 3 40001
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 int 20000 20000 30000 40000 50000 60000 70000 80000 90000 3 40000 -- 20001 20001 30001 40001 50001 60001 70001 80001 90001 4 40001
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 int 10000 49999 20000 30000 40000 60000 70000 14 100001 10000 -- 10001 50000 20001 30001 40001 60001 70001 15 100002 10001
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 int 3 -1 6 0 10 -5 9 0 -2 -7 3 -- 4 0 7 1 11 -4 10 1 -1 -6 4
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 float -0.5 3.8 -2.1 6.4 7.9 -- 0.5 4.8 -1.1 7.4 8.9
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 int 10000 20000 30000 40000 60000 70000 80000 2 100000 60000 10000 60000 -- 10001 20001 30001 40001 60001 70001 80001 3 100001 60001 10001 60001
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 int 10000 20000 30000 40000 60000 70000 29999 2 60001 100000 60000 60000 -- 10001 20001 30001 40001 60001 70001 30000 3 60002 100001 60001 60001
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 int 6 20000 20000 49999 30000 40000 50000 -6 60000 70000 80000 90000 100000 -- 7 20001 20001 50000 30001 40001 50001 -5 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 int 2 4 6 8 10 12 14 16 18 20 10 -- 3 5 7 9 11 13 15 17 19 21 11
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 int 10000 20000 40000 60000 70000 80000 2 -- 10001 20001 40001 60001 70001 80001 3
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 int 0 0 1 1 0 -- 1 1 2 2 1
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 int -2 3 -1 6 0 10 -5 9 0 -2 -7 3 10 10 -- -1 4 0 7 1 11 -4 10 1 -1 -6 4 11 11
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 int 1 -2 0 -4 5 -6 7 -8 9 -10 -6 -- 2 -1 1 -3 6 -5 8 -7 10 -9 -5
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 int 2 4 6 8 10 12 14 16 18 8 8 -- 3 5 7 9 11 13 15 17 19 9 9
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 int 2 4 6 8 10 12 14 16 18 8 8 4 -- 3 5 7 9 11 13 15 17 19 9 9 5
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 int -5 -4 -2 -1 -- -4 -3 -1 0
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 int -5 70000 -3 -2 -1 -- -4 70001 -2 -1 0
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 int 10000 20000 30000 40000 60000 70000 29999 2 60001 100000 60000 -6 60000 -- 10001 20001 30001 40001 60001 70001 30000 3 60002 100001 60001 -5 60001
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 int 20000 30000 90000 40000 60000 70000 80000 2 40000 2 -- 20001 30001 90001 40001 60001 70001 80001 3 40001 3
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 int 100000 20000 30000 40000 60000 70000 80000 2 100000 60000 -- 100001 20001 30001 40001 60001 70001 80001 3 100001 60001
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 int 2 11 4 6 8 10 12 14 -5 16 18 8 8 4 -- 3 12 5 7 9 11 13 15 -4 17 19 9 9 5
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 int 20000 20000 7 30000 40000 50000 70000 80000 90000 100000 -- 20001 20001 8 30001 40001 50001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 int -2 3 -1 6 0 10 -5 1 -2 -7 3 10 10 -- -1 4 0 7 1 11 -4 2 -1 -6 4 11 11
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 int -8 40000 5 9 -2 6 5 0 1 -1 -8 3 0 -- -7 40001 6 10 -1 7 6 1 2 0 -7 4 1
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 int 40001 10000 20000 30000 40000 60000 70000 80000 2 100000 100000 -- 40002 10001 20001 30001 40001 60001 70001 80001 3 100001 100001
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 int -5 -3 -4 -2 -1 -- -4 -2 -3 -1 0
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 float -0.5 3.8 -2.1 3.2 7.9 -- 0.5 4.8 -1.1 4.2 8.9
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 int 6 2 20000 49999 30000 40000 50000 -6 60000 70000 80000 90000 100000 -- 7 3 20001 50000 30001 40001 50001 -5 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 int 2 4 6 8 10 20000 12 16 18 8 8 4 -- 3 5 7 9 11 20001 13 17 19 9 9 5
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 int -10 10000 20000 30000 40000 60000 70000 80000 2 100000 60000 10000 60000 -- -9 10001 20001 30001 40001 60001 70001 80001 3 100001 60001 10001 60001
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 int 2 4 6 8 10 20000 12 16 18 8 8 4 18 -- 3 5 7 9 11 20001 13 17 19 9 9 5 19
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 int 3 -1 6 0 10 9 6 -2 -7 -- 4 0 7 1 11 10 7 -1 -6
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 int -8 40000 5 9 -2 5 0 -1 -8 3 3 -- -7 40001 6 10 -1 6 1 0 -7 4 4
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 int -10 10000 20000 30000 40000 60000 70000 80000 2 100000 60000 10000 60000 70000 -- -9 10001 20001 30001 40001 60001 70001 80001 3 100001 60001 10001 60001 70001
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 float -3.4 -2 -0.5 1 3.2 5.9 -- -2.4 -1 0.5 2 4.2 6.9
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 float 3.8 -2.1 6.4 8.002455154762643 -- 4.8 -1.1 7.4 9.002455154762643
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 int 10000 20000 40000 60000 70000 29999 2 60001 100000 60000 60000 -- 10001 20001 40001 60001 70001 30000 3 60002 100001 60001 60001
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 int -8 40000 5 9 -2 6 5 0 -1 -8 3 2 9 -- -7 40001 6 10 -1 7 6 1 0 -7 4 3 10
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 int 1 0 1 0 0 0 -- 2 1 2 1 1 1
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 int 1 0 0 1 1 0 -- 2 1 1 2 2 1
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 int 2 11 4 6 8 10 12 14 -5 16 8 8 4 11 -- 3 12 5 7 9 11 13 15 -4 17 9 9 5 12
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 int 2 4 6 10 12 14 16 18 7 -- 3 5 7 11 13 15 17 19 8
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 int 10000 20000 10000 40000 70000 29999 2 60001 100000 60000 -6 60000 -- 10001 20001 10001 40001 70001 30000 3 60002 100001 60001 -5 60001
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 int 10000 20000 30000 40000 60000 70000 29999 2 100000 60000 -6 60000 10000 70000 -- 10001 20001 30001 40001 60001 70001 30000 3 100001 60001 -5 60001 10001 70001
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 int 60001 1 -2 0 -4 5 -6 7 -8 9 -10 -6 -- 60002 2 -1 1 -3 6 -5 8 -7 10 -9 -5
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 int 1 -2 3 -4 -1 5 -6 7 -8 9 -10 -4 -10 5 -- 2 -1 4 -3 0 6 -5 8 -7 10 -9 -3 -9 6
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 int 6 2 20000 49999 30000 90001 40000 50000 -6 60000 70000 80000 90000 100000 -- 7 3 20001 50000 30001 90002 40001 50001 -5 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 int -5 -4 -2 -1 -4 -- -4 -3 -1 0 -3
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 float -3.4 -0.5 1 6.4 5.9 -- -2.4 0.5 2 7.4 6.9
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 int 2 4 100001 8 10 20000 12 16 18 8 8 4 8 8 -- 3 5 100002 9 11 20001 13 17 19 9 9 5 9 9
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 int 2 4 100001 8 10 20000 12 16 18 8 8 4 90001 8 8 -- 3 5 100002 9 11 20001 13 17 19 9 9 5 90002 9 9
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 int 20000 30000 90000 50000 40000 60000 70000 80000 2 40000 -- 20001 30001 90001 50001 40001 60001 70001 80001 3 40001
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 int 1 -2 3 -4 5 -6 7 -8 8 9 -10 -- 2 -1 4 -3 6 -5 8 -7 9 10 -9
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 int 6 2 20000 49999 30000 12 50000 -8 60000 70000 80000 90000 100000 -- 7 3 20001 50000 30001 13 50001 -7 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 int 10000 20000 30000 40000 60000 70000 29999 2 60001 100000 60000 60001 60001 -- 10001 20001 30001 40001 60001 70001 30000 3 60002 100001 60001 60002 60002
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 float -3.4 -2 -0.5 1 -0.5135530221691029 3.2 5.9 8.6 -- -2.4 -1 0.5 2 0.4864469778308971 4.2 6.9 9.6
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 int 2 4 6 8 10 14 16 18 8 8 6 -- 3 5 7 9 11 15 17 19 9 9 7
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 int 2 -2 3 -4 5 -6 7 -8 9 -10 -- 3 -1 4 -3 6 -5 8 -7 10 -9
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 int 10000 20000 30000 30000 40000 60000 70000 80000 2 100000 60000 -- 10001 20001 30001 30001 40001 60001 70001 80001 3 100001 60001
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 int 20000 20000 7 30000 40000 50000 70000 80000 90000 100000 70000 50000 -- 20001 20001 8 30001 40001 50001 70001 80001 90001 100001 70001 50001
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 int 6 2 20000 49999 30000 40000 50000 -6 60000 70000 80000 100000 -- 7 3 20001 50000 30001 40001 50001 -5 60001 70001 80001 100001
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 int 6 2 20000 49999 30000 12 50000 50001 -8 60000 70000 80000 90000 100000 -- 7 3 20001 50000 30001 13 50001 50002 -7 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 int 6 2 20000 49999 30001 40000 50000 -6 60000 70000 80000 90000 49998 100000 60000 -- 7 3 20001 50000 30002 40001 50001 -5 60001 70001 80001 90001 49999 100001 60001
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 int 60001 1 -2 0 -4 5 -6 7 -8 9 -10 -6 -2 -- 60002 2 -1 1 -3 6 -5 8 -7 10 -9 -5 -1
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 int 20000 20000 7 18 30000 40000 50000 70000 80000 90000 100000 -- 20001 20001 8 19 30001 40001 50001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 float -3.4 -2 -0.5 1 3.2 5.9 7.9 -- -2.4 -1 0.5 2 4.2 6.9 8.9
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 int 60001 1 -2 0 -4 5 -6 7 60002 -8 9 -10 -6 -- 60002 2 -1 1 -3 6 -5 8 60003 -7 10 -9 -5
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 int 2 4 6 10 12 14 16 18 30000 7 14 -- 3 5 7 11 13 15 17 19 30001 8 15
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 float -0.5 3.8 -2.1 3.2 7.9 -0.5 -- 0.5 4.8 -1.1 4.2 8.9 0.5
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 int 0 1 1 1 0 0 -- 1 2 2 2 1 1
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 float -0.5 3.8 -2.1 -2.1 3.2 7.9 -- 0.5 4.8 -1.1 -1.1 4.2 8.9
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 int 10000 20000 30000 40000 60000 70000 80000 2 40000 -- 10001 20001 30001 40001 60001 70001 80001 3 40001
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 int 1 0 0 1 1 0 0 -- 2 1 1 2 2 1 1
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 int 2 4 100001 8 10 20000 12 16 18 8 8 4 90001 8 8 12 -- 3 5 100002 9 11 20001 13 17 19 9 9 5 90002 9 9 13
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 int 6 2 20000 49999 30000 40000 50000 -6 60000 70000 80000 100000 49999 -- 7 3 20001 50000 30001 40001 50001 -5 60001 70001 80001 100001 50000
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 int 0 -2 3 -4 -1 5 -6 7 -8 9 -10 -4 -6 -- 1 -1 4 -3 0 6 -5 8 -7 10 -9 -3 -5
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 int 10000 20000 40000 60000 70000 80000 90000 99999 -- 10001 20001 40001 60001 70001 80001 90001 100000
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 int 20000 -1 90000 40000 60000 70000 80000 2 40000 -- 20001 0 90001 40001 60001 70001 80001 3 40001
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 int 10000 20000 30000 2 40000 60000 80000 2 100001 -1 -- 10001 20001 30001 3 40001 60001 80001 3 100002 0
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 int -8 40000 5 9 -2 6 5 0 -1 -1 -8 3 -1 3 -- -7 40001 6 10 -1 7 6 1 0 0 -7 4 0 4
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 int 1 0 0 0 0 -- 2 1 1 1 1
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 int 10000 20000 30000 2 40000 60000 80000 2 100001 -1 2 -- 10001 20001 30001 3 40001 60001 80001 3 100002 0 3
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 int -10 10000 20000 30000 40000 60000 70000 80000 2 100000 60000 6 60000 -- -9 10001 20001 30001 40001 60001 70001 80001 3 100001 60001 7 60001
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 int 0 1 1 0 0 -- 1 2 2 1 1
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 int 100000 20000 30000 40000 60000 70000 80000 2 100000 30000 60000 -- 100001 20001 30001 40001 60001 70001 80001 3 100001 30001 60001
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 float -0.5 3.8 -2.1 3.2 9.406367499891232 3.2 -- 0.5 4.8 -1.1 4.2 10.406367499891232 4.2
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 int 10000 20000 30000 40000 60000 70000 29999 2 100000 60000 -6 60000 10000 7 -- 10001 20001 30001 40001 60001 70001 30000 3 100001 60001 -5 60001 10001 8
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 int 1 0 0 1 -- 2 1 1 2
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 int 1 1 0 0 0 -- 2 2 1 1 1
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 int 1 -2 3 -4 -1 5 -6 7 -8 9 -10 -10 5 -- 2 -1 4 -3 0 6 -5 8 -7 10 -9 -9 6
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 int 10000 20000 10000 70000 29999 2 60001 100000 60000 -6 60000 -- 10001 20001 10001 70001 30000 3 60002 100001 60001 -5 60001
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 int 6 2 20000 49999 30000 40000 50000 -6 60000 70000 80000 30000 -- 7 3 20001 50000 30001 40001 50001 -5 60001 70001 80001 30001
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 int 10000 20000 30000 2 40000 80000 2 100001 -1 -1 -- 10001 20001 30001 3 40001 80001 3 100002 0 0
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 int -5 40001 -4 -2 -1 -- -4 40002 -3 -1 0
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 int 10000 20000 40000 60000 70000 29999 2 100000 60000 60000 -- 10001 20001 40001 60001 70001 30000 3 100001 60001 60001
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 float 3.8 -2.1 9.406367499891232 3.2 7.9 -- 4.8 -1.1 10.406367499891232 4.2 8.9
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 int 10000 20000 60000 70000 2 -- 10001 20001 60001 70001 3
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 int 1 -2 -8 3 -4 5 -6 6 7 -8 9 -10 -- 2 -1 -7 4 -3 6 -5 7 8 -7 10 -9
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 int 20000 7 30000 40000 50000 70000 80000 90000 100000 70000 50000 -- 20001 8 30001 40001 50001 70001 80001 90001 100001 70001 50001
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 int 8 7 -- 9 8
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 int 3 -1 6 0 10 -5 9 -2 -7 3 -- 4 0 7 1 11 -4 10 -1 -6 4
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 int 10000 20000 40000 60000 70000 29999 2 100000 9999 60000 60000 -- 10001 20001 40001 60001 70001 30000 3 100001 10000 60001 60001
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 int -8 40000 5 9 -2 6 5 0 1 -1 -8 3 0 0 -1 -- -7 40001 6 10 -1 7 6 1 2 0 -7 4 1 1 0
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 int -8 5 9 -2 6 5 0 -1 -8 -- -7 6 10 -1 7 6 1 0 -7
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 int 1 0 1 0 0 0 0 -- 2 1 2 1 1 1 1
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 int 10000 20000 30000 2 60000 -2 9 70000 80000 2 40000 -- 10001 20001 30001 3 60001 -1 10 70001 80001 3 40001
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 int 10000 20000 30000 40000 60000 70000 80000 2 40000 20 80000 -- 10001 20001 30001 40001 60001 70001 80001 3 40001 21 80001
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 int 6 2 20000 10000 30000 40000 50000 -6 60000 70000 80000 90000 100000 -- 7 3 20001 10001 30001 40001 50001 -5 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 int 1 -2 3 -4 5 -6 7 -8 8 9 -10 7 -- 2 -1 4 -3 6 -5 8 -7 9 10 -9 8
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 int -5 -2 -1 -2 -- -4 -1 0 -1
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 int 20000 20000 7 30000 40000 70000 70000 80000 90000 100000 70000 50000 80001 -- 20001 20001 8 30001 40001 70001 70001 80001 90001 100001 70001 50001 80002
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 int -5 70000 -3 -3 -1 -3 -- -4 70001 -2 -2 0 -2
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 int 10000 20000 30000 40000 90000 60000 70000 12 90000 -- 10001 20001 30001 40001 90001 60001 70001 13 90001
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 float -0.5 3.8 -2.1 7.9 -0.5 -- 0.5 4.8 -1.1 8.9 0.5
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 int 10000 20000 30000 40000 60000 70000 2 60001 60000 60000 -- 10001 20001 30001 40001 60001 70001 3 60002 60001 60001
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 int 2 18 6 8 10 20000 12 16 18 8 8 4 -- 3 19 7 9 11 20001 13 17 19 9 9 5
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 int 10000 20000 30000 2 40000 80000 2 100001 -1 -- 10001 20001 30001 3 40001 80001 3 100002 0
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 float -0.5 3.8 -2.1 3.2 7.9 -0.5 -0.5 -- 0.5 4.8 -1.1 4.2 8.9 0.5 0.5
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 int 100000 20000 40000 60000 70000 80000 2 100000 30000 60000 -- 100001 20001 40001 60001 70001 80001 3 100001 30001 60001
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 int 3 -1 6 0 0 -5 9 0 -2 -7 3 -- 4 0 7 1 1 -4 10 1 -1 -6 4
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 int 6 20000 49999 30000 40000 50000 60000 70000 80000 90000 100000 -- 7 20001 50000 30001 40001 50001 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 int 2 4 6 8 10 20000 16 18 8 4 18 -- 3 5 7 9 11 20001 17 19 9 5 19
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 float -3.4 -2 -0.5 7.9 7 5.9 7.9 -- -2.4 -1 0.5 8.9 8 6.9 8.9
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 int 2 30000 4 6 8 10 30001 14 -5 16 8 8 4 11 8 -- 3 30001 5 7 9 11 30002 15 -4 17 9 9 5 12 9
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 int 20000 20000 30000 40000 60000 70000 80000 90000 100000 -- 20001 20001 30001 40001 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 int 2 4 100001 8 10 20000 12 16 18 8 8 4 90001 8 8 12 4 -- 3 5 100002 9 11 20001 13 17 19 9 9 5 90002 9 9 13 5
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 int 10000 20000 30000 2 40000 60000 80000 2 100001 -1 2 2 -- 10001 20001 30001 3 40001 60001 80001 3 100002 0 3 3
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 int -2 3 -1 6 0 10 20 -5 1 -2 -7 3 10 10 -- -1 4 0 7 1 11 21 -4 2 -1 -6 4 11 11
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 float -0.694286281155515 3.8 -2.1 3.2 7.9 -0.5 -0.5 3.2 7.9 -- 0.30571371884448495 4.8 -1.1 4.2 8.9 0.5 0.5 4.2 8.9
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 int 1 -3 -1 -3 -1 -- 2 -2 0 -2 0
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 int -5 70000 -3 -3 -4 0 -- -4 70001 -2 -2 -3 1
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 int 10000 20000 30000 40000 50000 60000 2 80000 90000 100000 80000 -- 10001 20001 30001 40001 50001 60001 3 80001 90001 100001 80001
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 int 10000 20000 30000 40000 50000 60000 2 80000 90000 100000 80000 90000 -- 10001 20001 30001 40001 50001 60001 3 80001 90001 100001 80001 90001
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 int 10000 49999 20000 30000 40000 60000 70000 14 100001 10000 60000 -- 10001 50000 20001 30001 40001 60001 70001 15 100002 10001 60001
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 int 1 1 0 -- 2 2 1
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 int 1 0 0 1 1 0 0 1 1 -- 2 1 1 2 2 1 1 2 2
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 int 2 4 100001 8 10 20000 12 16 18 8 7 4 90001 8 8 12 4 -- 3 5 100002 9 11 20001 13 17 19 9 8 5 90002 9 9 13 5
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 int 2 4 100001 8 10 20000 12 16 18 8 8 4 90001 7 8 12 4 -- 3 5 100002 9 11 20001 13 17 19 9 9 5 90002 8 9 13 5
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 int 20000 10000 40000 70000 9999 2 60001 100000 60000 -6 20000 60000 -- 20001 10001 40001 70001 10000 3 60002 100001 60001 -5 20001 60001
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 int 20000 20000 7 18 30000 40000 50000 11 80000 90000 100000 -- 20001 20001 8 19 30001 40001 50001 12 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 int 14 10000 20000 30000 40000 50000 60000 70000 80000 90000 100000 -- 15 10001 20001 30001 40001 50001 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 int 100000 20000 100000 30000 40000 60000 70000 80000 2 100000 30000 60000 -- 100001 20001 100001 30001 40001 60001 70001 80001 3 100001 30001 60001
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 int 10000 40000 70000 9999 2 60001 100000 60000 -6 20000 60000 -- 10001 40001 70001 10000 3 60002 100001 60001 -5 20001 60001
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 int 10000 20000 30000 40000 60000 70000 29999 2 60001 100000 60000 -6 -- 10001 20001 30001 40001 60001 70001 30000 3 60002 100001 60001 -5
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 int -10 10000 20000 30000 40000 50001 60000 70000 80000 2 100000 60000 6 60000 -- -9 10001 20001 30001 40001 50002 60001 70001 80001 3 100001 60001 7 60001
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 int 14 10000 30000 40000 50000 -10 60000 70000 80000 90000 100000 -- 15 10001 30001 40001 50001 -9 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 int 1 1 -- 2 2
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 int 20000 20000 30000 40000 60000 70000 80000 90000 3 40000 -- 20001 20001 30001 40001 60001 70001 80001 90001 4 40001
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 int 1 -2 -8 3 -4 5 -6 -5 6 7 -8 9 -10 -- 2 -1 -7 4 -3 6 -5 -4 7 8 -7 10 -9
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 int 10000 49999 20000 30000 40000 60000 70000 70000 14 100001 10000 -- 10001 50000 20001 30001 40001 60001 70001 70001 15 100002 10001
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 float 8.6 -0.5 3.8 -2.1 3.2 7.9 -0.5 3.2 8.6 -- 9.6 0.5 4.8 -1.1 4.2 8.9 0.5 4.2 9.6
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 int 100000 20000 100000 30000 40000 60000 70000 14 2 100000 30000 60000 -- 100001 20001 100001 30001 40001 60001 70001 15 3 100001 30001 60001
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 int 10000 20000 30000 2 40000 60000 80000 2 100002 -1 2 2 2 -- 10001 20001 30001 3 40001 60001 80001 3 100003 0 3 3 3
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 float 1.5 3.8 -2.1 7.9 3.8 -- 2.5 4.8 -1.1 8.9 4.8
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 int 2 4 30000 4 6 8 10 30001 14 -5 16 8 8 4 11 8 -- 3 5 30001 5 7 9 11 30002 15 -4 17 9 9 5 12 9
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 int 6 2 20000 49999 30000 40000 50000 -6 60000 70000 80000 90000 49998 100000 60000 -- 7 3 20001 50000 30001 40001 50001 -5 60001 70001 80001 90001 49999 100001 60001
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 int 1 0 0 -- 2 1 1
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 int 40000 70000 9999 2 60001 -10 60000 7 20000 60000 -- 40001 70001 10000 3 60002 -9 60001 8 20001 60001
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 float -3.4 -2 8.6 1 3.2 5.9 8.6 -- -2.4 -1 9.6 2 4.2 6.9 9.6
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 int 1 -2 0 -4 5 -6 7 -8 9 -10 -6 -6 -- 2 -1 1 -3 6 -5 8 -7 10 -9 -5 -5
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 int 10000 30000 40000 60000 70000 80000 2 40000 -- 10001 30001 40001 60001 70001 80001 3 40001
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 int -10 10000 20000 30000 40000 60000 70000 80000 2 100000 60000 6 60000 6 -- -9 10001 20001 30001 40001 60001 70001 80001 3 100001 60001 7 60001 7
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 int 20000 20000 30000 50000 60000 70000 80000 90000 100000 -- 20001 20001 30001 50001 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 int 20000 20000 7 18 30000 40000 50000 40000 70000 80000 90000 100000 -- 20001 20001 8 19 30001 40001 50001 40001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 int 4 2 4 6 8 10 12 14 16 18 -6 8 8 4 4 -- 5 3 5 7 9 11 13 15 17 19 -5 9 9 5 5
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 int 6 2 20000 10000 30000 40000 50000 -6 60000 2 80000 90000 100000 -- 7 3 20001 10001 30001 40001 50001 -5 60001 3 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 float -3.4 -0.5 3.8 3.2 7.9 -0.5 -- -2.4 0.5 4.8 4.2 8.9 0.5
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 float -0.694286281155515 3.8 -2.1 3.2 7.9 -0.5 -0.5 3.2 7.9 -0.694286281155515 -- 0.30571371884448495 4.8 -1.1 4.2 8.9 0.5 0.5 4.2 8.9 0.30571371884448495
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 int -5 70000 -3 -2 -1 -1 -- -4 70001 -2 -1 0 0
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 int 10000 1 40000 60000 70000 29999 2 60001 100000 60000 60000 60001 -- 10001 2 40001 60001 70001 30000 3 60002 100001 60001 60001 60002
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 float 3.8 -2.1 9.406367499891232 3.2 7.9 -2.1 -- 4.8 -1.1 10.406367499891232 4.2 8.9 -1.1
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 int 1 0 1 0 1 1 0 -- 2 1 2 1 2 2 1
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 int 3 -10 10000 20000 30000 40000 50001 60000 70000 80000 2 100000 60000 6 60000 -- 4 -9 10001 20001 30001 40001 50002 60001 70001 80001 3 100001 60001 7 60001
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 int -4 -2 -1 -- -3 -1 0
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 int 3 -1 0 10 -5 -2 -7 3 0 -- 4 0 1 11 -4 -1 -6 4 1
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 int 20000 70000 7 30000 40000 50000 70000 80000 90000 100000 -- 20001 70001 8 30001 40001 50001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 int 10000 49999 20000 30000 40000 60000 70000 14 100001 10000 59999 -- 10001 50000 20001 30001 40001 60001 70001 15 100002 10001 60000
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 int 10000 20000 30000 40000 50000 70000 80000 90000 100000 20000 -- 10001 20001 30001 40001 50001 70001 80001 90001 100001 20001
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 int 1 -2 3 -4 -1 5 -6 7 -8 9 -10 -4 1 -- 2 -1 4 -3 0 6 -5 8 -7 10 -9 -3 2
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 float -0.694286281155515 3.8 -2.1 3.2 7.9 -0.5 -0.5 3.2 -0.7414188614596702 7.9 -0.694286281155515 -- 0.30571371884448495 4.8 -1.1 4.2 8.9 0.5 0.5 4.2 0.2585811385403298 8.9 0.30571371884448495
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 int 20000 30000 40000 50000 60000 2 80000 90000 100000 80000 -- 20001 30001 40001 50001 60001 3 80001 90001 100001 80001
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 int 10000 20000 30000 40000 60000 70000 80000 2 100000 60000 10000 60000 60000 -- 10001 20001 30001 40001 60001 70001 80001 3 100001 60001 10001 60001 60001
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 int 20000 20000 30000 50000 59999 60000 70000 80000 60000 100000 -- 20001 20001 30001 50001 60000 60001 70001 80001 60001 100001
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 int 10000 20000 30000 40000 70000 29999 2 100000 60000 -6 60000 10000 70000 -- 10001 20001 30001 40001 70001 30000 3 100001 60001 -5 60001 10001 70001
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 int 100000 6 30000 40000 60000 70000 80000 2 100000 -- 100001 7 30001 40001 60001 70001 80001 3 100001
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 int 0 0 1 1 1 0 0 -- 1 1 2 2 2 1 1
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 int 10000 40000 69999 9999 2 60001 100000 60000 -6 20000 60000 60000 -- 10001 40001 70000 10000 3 60002 100001 60001 -5 20001 60001 60001
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 int 2 -2 3 -4 5 -6 7 -8 9 -10 9 -- 3 -1 4 -3 6 -5 8 -7 10 -9 10
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 int 20000 20000 7 30000 40000 70000 49999 80000 90000 100000 70000 50000 80001 -- 20001 20001 8 30001 40001 70001 50000 80001 90001 100001 70001 50001 80002
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 int 10000 20000 30000 40000 50000 60000 2 80000 90000 100000 80000 90000 20000 -- 10001 20001 30001 40001 50001 60001 3 80001 90001 100001 80001 90001 20001
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 int 50001 6 2 20000 49999 30000 12 50000 50001 -8 60000 70000 80000 90000 100000 -- 50002 7 3 20001 50000 30001 13 50001 50002 -7 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 int -4 -2 -1 -4 -- -3 -1 0 -3
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 int -4 1 -1 -1 -- -3 2 0 0
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 int 20000 20000 30000 14 50000 60000 70000 80000 90000 100000 80000 -- 20001 20001 30001 15 50001 60001 70001 80001 90001 100001 80001
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 int 1 0 0 1 0 0 -- 2 1 1 2 1 1
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 int 4 6 8 10 10 20000 16 18 8 4 18 10 -- 5 7 9 11 11 20001 17 19 9 5 19 11
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 float -0.5 6.4 5.9 -- 0.5 7.4 6.9
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 int 10000 20000 40000 60000 70000 29999 2 30001 100000 60000 60000 -- 10001 20001 40001 60001 70001 30000 3 30002 100001 60001 60001
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 int -5 -4 -3 -1 -- -4 -3 -2 0
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 int 0 1 1 1 0 -- 1 2 2 2 1
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 int -10 10000 20000 30000 40000 50001 60000 70000 79999 2 100000 60000 6 60000 -- -9 10001 20001 30001 40001 50002 60001 70001 80000 3 100001 60001 7 60001
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 int 1 1 1 -- 2 2 2
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 int 20000 20000 7 30000 40000 50000 70000 80000 90000 100000 70000 50000 100000 -- 20001 20001 8 30001 40001 50001 70001 80001 90001 100001 70001 50001 100001
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 int -8 40000 5 9 -2 6 5 0 -1 -8 -1 9 -8 -8 -- -7 40001 6 10 -1 7 6 1 0 -7 0 10 -7 -7
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 int 7 7 7 7 -- 8 8 8 8
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 float -2.1 3.2 7.9 -2.1 -- -1.1 4.2 8.9 -1.1
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 int -5 12 70000 -3 -3 -4 0 70000 -- -4 13 70001 -2 -2 -3 1 70001
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 int 10000 20000 30000 40000 60000 70000 80000 50000 100000 60000 10000 60000 -- 10001 20001 30001 40001 60001 70001 80001 50001 100001 60001 10001 60001
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 int 1 0 1 0 0 0 1 0 -- 2 1 2 1 1 1 2 1
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 int 60001 1 -2 0 -4 5 -6 7 60002 -8 49999 -10 -6 -4 -- 60002 2 -1 1 -3 6 -5 8 60003 -7 50000 -9 -5 -3
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 int 10000 30000 60000 70000 80000 2 40000 -- 10001 30001 60001 70001 80001 3 40001
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 int 2 4 100001 8 10 20000 12 16 18 8 7 4 90001 8 8 12 4 18 -- 3 5 100002 9 11 20001 13 17 19 9 8 5 90002 9 9 13 5 19
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 int 3 7 -- 4 8
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 float -0.694286281155515 3.8 -2.1 3.2 7.9 -0.5 -0.5 -0.5 -0.7414188614596702 7.9 -0.694286281155515 -- 0.30571371884448495 4.8 -1.1 4.2 8.9 0.5 0.5 0.5 0.2585811385403298 8.9 0.30571371884448495
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 int 40000 70000 9999 2 60001 -10 60000 -5 7 20000 60000 -- 40001 70001 10000 3 60002 -9 60001 -4 8 20001 60001
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 int 10000 20000 40000 59999 60000 70000 30000 2 100000 9999 60000 60000 -- 10001 20001 40001 60000 60001 70001 30001 3 100001 10000 60001 60001
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 float -2.417196937882896 -2 -0.5 1 3.2 5.9 7.9 -- -1.417196937882896 -1 0.5 2 4.2 6.9 8.9
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 int 7 20000 30000 40000 60000 70000 80000 2 100000 60000 -- 8 20001 30001 40001 60001 70001 80001 3 100001 60001
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 int 0 -- 1
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 float -0.5 3.8 -2.1 3.2 7.9 -0.5 3.8 -- 0.5 4.8 -1.1 4.2 8.9 0.5 4.8
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 int 1 -2 3 -4 -1 -1 -6 7 -8 9 -10 -4 -- 2 -1 4 -3 0 0 -5 8 -7 10 -9 -3
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 int 2 4 100001 8 9999 10 20000 12 16 18 8 8 4 90001 8 8 12 -- 3 5 100002 9 10000 11 20001 13 17 19 9 9 5 90002 9 9 13
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 int 10000 49999 20000 30000 40000 60000 70000 14 100002 10000 -- 10001 50000 20001 30001 40001 60001 70001 15 100003 10001
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 int 2 -4 -1 -5 -- 3 -3 0 -4
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 int 2 -2 3 -4 5 -6 -6 7 -8 9 -10 -- 3 -1 4 -3 6 -5 -5 8 -7 10 -9
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 int 2 4 100001 8 9 20000 12 16 18 8 8 4 90001 8 8 12 -- 3 5 100002 9 10 20001 13 17 19 9 9 5 90002 9 9 13
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 int 10000 20000 40000 70000 2 100000 9999 60000 60000 -- 10001 20001 40001 70001 3 100001 10000 60001 60001
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 int 14 10000 20000 30000 40000 50000 60000 70000 80000 90001 100000 -- 15 10001 20001 30001 40001 50001 60001 70001 80001 90002 100001
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 int -10 10000 20000 -8 40000 60000 70000 80000 2 100000 60000 10000 60000 -- -9 10001 20001 -7 40001 60001 70001 80001 3 100001 60001 10001 60001
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 int 100000 20000 100000 30000 40000 60000 70000 60001 2 100000 30000 60000 -- 100001 20001 100001 30001 40001 60001 70001 60002 3 100001 30001 60001
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 int 2 -2 3 -4 5 -6 -6 7 -8 9 -10 -8 -- 3 -1 4 -3 6 -5 -5 8 -7 10 -9 -7
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 int 10000 49999 10001 20000 30000 40000 60000 70000 14 100001 10000 60000 -- 10001 50000 10002 20001 30001 40001 60001 70001 15 100002 10001 60001
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 int 50001 6 2 20000 49999 30000 12 50000 50001 -9 60000 80000 90000 100000 -- 50002 7 3 20001 50000 30001 13 50001 50002 -8 60001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 int 3 -10 10000 20000 30000 40000 60000 70000 80000 2 100000 60000 6 60000 30000 -- 4 -9 10001 20001 30001 40001 60001 70001 80001 3 100001 60001 7 60001 30001
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 int 20000 20000 7 30000 40000 70000 49999 80000 90000 100000 70000 50000 80001 70000 -- 20001 20001 8 30001 40001 70001 50000 80001 90001 100001 70001 50001 80002 70001
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 int 6 20000 20000 49999 30000 40000 50000 60000 70000 80000 90000 100000 30000 -- 7 20001 20001 50000 30001 40001 50001 60001 70001 80001 90001 100001 30001
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 int 6 2 20000 49999 30000 40000 50000 -6 60000 70000 80000 90000 49998 40000 100000 60000 -- 7 3 20001 50000 30001 40001 50001 -5 60001 70001 80001 90001 49999 40001 100001 60001
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 int 10000 1 60000 70000 29999 2 60001 100000 60000 60000 60001 -- 10001 2 60001 70001 30000 3 60002 100001 60001 60001 60002
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 int 1 -2 3 -4 -1 -4 5 2 7 -2 -8 9 -10 -4 1 -- 2 -1 4 -3 0 -3 6 3 8 -1 -7 10 -9 -3 2
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 int 50001 -3 6 2 20000 49999 30000 12 50000 50001 -8 60000 70000 80000 90000 100000 -- 50002 -2 7 3 20001 50000 30001 13 50001 50002 -7 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 int -4 1 1 -1 -- -3 2 2 0
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 int 1 49998 -2 3 -4 5 -6 7 -8 8 9 -10 7 7 -- 2 49999 -1 4 -3 6 -5 8 -7 9 10 -9 8 8
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 int 1 -2 3 -4 -1 5 -6 7 -8 9 -10 -10 5 -10 -- 2 -1 4 -3 0 6 -5 8 -7 10 -9 -9 6 -9
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 int 5 10000 40000 70000 29999 2 60001 100000 60000 -6 60000 40000 10000 -- 6 10001 40001 70001 30000 3 60002 100001 60001 -5 60001 40001 10001
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 int 4 4 60001 8 3 10 12 14 16 18 -6 8 8 4 4 -- 5 5 60002 9 4 11 13 15 17 19 -5 9 9 5 5
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 int 10000 20000 30000 2 60000 -2 9 80000 2 40000 -- 10001 20001 30001 3 60001 -1 10 80001 3 40001
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 int 20000 20000 7 30000 40000 50000 70000 80000 90000 100000 70000 50001 100000 20000 -- 20001 20001 8 30001 40001 50001 70001 80001 90001 100001 70001 50002 100001 20001
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 int 10000 20000 30000 40000 90000 60000 70000 12 90000 90000 -- 10001 20001 30001 40001 90001 60001 70001 13 90001 90001
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 int 0 1 0 0 1 0 0 -- 1 2 1 1 2 1 1
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 int -8 40000 5 9 -2 6 6 0 -1 -8 3 -1 9 0 -- -7 40001 6 10 -1 7 7 1 0 -7 4 0 10 1
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 int 10000 20000 30000 60000 70000 80000 2 -- 10001 20001 30001 60001 70001 80001 3
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 float 2.5111971756682676 -0.694286281155515 3.8 -2.1 3.2 7.9 -0.5 -0.5 3.2 7.9 -- 3.5111971756682676 0.30571371884448495 4.8 -1.1 4.2 8.9 0.5 0.5 4.2 8.9
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 int 0 0 1 1 1 1 0 -- 1 1 2 2 2 2 1
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 int 14 10000 20000 30001 40000 50000 60000 70000 80000 90000 100000 -- 15 10001 20001 30002 40001 50001 60001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 int 1 1 1 1 -- 2 2 2 2
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 int 2 4 8 9 20000 12 16 18 8 8 4 90001 8 8 12 -- 3 5 9 10 20001 13 17 19 9 9 5 90002 9 9 13
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 int 9999 7 -- 10000 8
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 int 1 90001 -2 0 -4 5 -6 7 -8 9 -10 -6 9 -- 2 90002 -1 1 -3 6 -5 8 -7 10 -9 -5 10
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 int 2 4 100001 8 9999 10 20000 12 16 18 8 8 4 90001 8 9 8 12 8 8 -- 3 5 100002 9 10000 11 20001 13 17 19 9 9 5 90002 9 10 9 13 9 9
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 int 10000 20000 30000 7 2 40000 60000 80000 2 100002 -1 2 2 -- 10001 20001 30001 8 3 40001 60001 80001 3 100003 0 3 3
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 int 3 -1 6 0 10 9 6 -2 -7 6 -- 4 0 7 1 11 10 7 -1 -6 7
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 int 10000 20000 40000 70000 2 1 100000 9999 60000 60000 -- 10001 20001 40001 70001 3 2 100001 10000 60001 60001
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 int 2 4 100001 8 9999 11 20000 12 16 18 8 8 4 90001 8 8 12 -- 3 5 100002 9 10000 12 20001 13 17 19 9 9 5 90002 9 9 13
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 int 40000 70000 60001 -10 60000 -5 7 20000 60000 60001 -- 40001 70001 60002 -9 60001 -4 8 20001 60001 60002
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 int 20000 7 30000 40000 50000 70000 80000 90000 100000 -- 20001 8 30001 40001 50001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 int 1 40001 49998 -2 3 -4 5 -6 7 -8 8 9 -10 7 7 -- 2 40002 49999 -1 4 -3 6 -5 8 -7 9 10 -9 8 8
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 float -3.4 -2 -0.5 1 3.2 5.9 -3.4 -- -2.4 -1 0.5 2 4.2 6.9 -2.4
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 int 60001 1 -2 0 -4 5 -6 7 -8 49999 -6 -4 60000 -- 60002 2 -1 1 -3 6 -5 8 -7 50000 -5 -3 60001
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 int 2 -2 3 -4 5 -6 -6 7 -8 9 -10 -10 2 -- 3 -1 4 -3 6 -5 -5 8 -7 10 -9 -9 3
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 int 40000 70000 60001 -10 60000 -5 7 20 20000 60000 60001 -- 40001 70001 60002 -9 60001 -4 8 21 20001 60001 60002
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 float -0.694286281155515 3.8 -2.1 3.2 7.9 -0.5 -0.5 -0.7414188614596702 7.9 -0.694286281155515 -- 0.30571371884448495 4.8 -1.1 4.2 8.9 0.5 0.5 0.2585811385403298 8.9 0.30571371884448495
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 float -0.694286281155515 3.8 -2.1 3.2 7.9 -0.5 -0.5 -0.7414188614596702 7.9 -0.694286281155515 7.9 -0.5 -- 0.30571371884448495 4.8 -1.1 4.2 8.9 0.5 0.5 0.2585811385403298 8.9 0.30571371884448495 8.9 0.5
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 float -0.5 3.8 -2.1 1.5 3.2 7.34483500474661 -0.7414188614596702 3.8 1.5 -- 0.5 4.8 -1.1 2.5 4.2 8.34483500474661 0.2585811385403298 4.8 2.5
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 int -8 40000 5 9 -2 6 5 0 -1 -8 -1 9 -8 -8 40000 -- -7 40001 6 10 -1 7 6 1 0 -7 0 10 -7 -7 40001
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 int 1 -2 -3 3 -4 -1 -1 -6 7 -8 9 -10 -4 3 -4 -- 2 -1 -2 4 -3 0 0 -5 8 -7 10 -9 -3 4 -3
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 int 10000 20000 30000 40000 60000 70000 2 100000 -- 10001 20001 30001 40001 60001 70001 3 100001
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 float -3.4 -2 -0.5 1 3.2 -1 5.9 -- -2.4 -1 0.5 2 4.2 0 6.9
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 int -5 100001 70000 -3 -2 -1 -- -4 100002 70001 -2 -1 0
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 int -10 10000 20000 30000 40000 60000 70000 80000 2 100000 60000 6 60000 7 6 10000 -- -9 10001 20001 30001 40001 60001 70001 80001 3 100001 60001 7 60001 8 7 10001
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 int 10000 20000 30000 40000 60000 70000 2 100000 60000 10000 60000 60000 40000 -- 10001 20001 30001 40001 60001 70001 3 100001 60001 10001 60001 60001 40001
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 int 10000 20000 40000 6 70000 59999 2 100000 9999 60000 60000 -- 10001 20001 40001 7 70001 60000 3 100001 10000 60001 60001
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 float 1.5 3.8 -2.1 7.9 3.8 3.8 -- 2.5 4.8 -1.1 8.9 4.8 4.8
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 int 10000 20000 30000 40000 50000 60000 70000 5 90000 90000 100000 -- 10001 20001 30001 40001 50001 60001 70001 6 90001 90001 100001
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 int 6 6 -- 7 7
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 int 7 3 -1 6 0 10 -5 9 60002 0 -2 -7 -- 8 4 0 7 1 11 -4 10 60003 1 -1 -6
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 int 2 4 30000 4 6 10 30001 14 -5 16 8 8 4 11 8 -- 3 5 30001 5 7 11 30002 15 -4 17 9 9 5 12 9
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 int -10 70000 7 30000 40000 50000 70000 80000 90000 100000 -- -9 70001 8 30001 40001 50001 70001 80001 90001 100001
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 int -78 -17 90 16 -35 -6 -8 4 49 40001 -- -77 -16 91 17 -34 -5 -7 5 50 40002
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 int 69999 -5 70000 -3 -2 -1 -- 70000 -4 70001 -2 -1 0
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 int 0 1 1 1 0 0 0 -- 1 2 2 2 1 1 1
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 int -5 -4 -3 -2 -1 -2 -4 -- -4 -3 -2 -1 0 -1 -3
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 int -4 -3 -2 -- -3 -2 -1
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 float -3.4 -2 -0.5 7.9 7 5.9 6.4 7.9 -- -2.4 -1 0.5 8.9 8 6.9 7.4 8.9
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 int 20000 20000 7 30000 40000 70000 49999 80000 90000 100000 70000 80001 70000 -- 20001 20001 8 30001 40001 70001 50000 80001 90001 100001 70001 80002 70001
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 int -2 3 -1 90001 0 10 20 -5 1 -2 -7 10 3 10 10 -- -1 4 0 90002 1 11 21 -4 2 -1 -6 11 4 11 11
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 int 2 4 30000 4 6 8 30001 14 -5 16 8 8 4 11 8 -- 3 5 30001 5 7 9 30002 15 -4 17 9 9 5 12 9
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 int 20000 7 30000 40000 70000 49999 80000 90000 100000 70000 50000 80001 -- 20001 8 30001 40001 70001 50000 80001 90001 100001 70001 50001 80002
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 int 10000 20000 10001 30000 40000 60000 70000 29999 2 100000 -78 60000 -6 60000 10000 70000 -- 10001 20001 10002 30001 40001 60001 70001 30000 3 100001 -77 60001 -5 60001 10001 70001
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 int -10 10000 20000 30000 40000 50001 60000 70000 79999 2 100000 60000 6 60000 20000 20000 -- -9 10001 20001 30001 40001 50002 60001 70001 80000 3 100001 60001 7 60001 20001 20001
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 int 10000 20000 30000 40000 60000 70000 2 60001 60000 -- 10001 20001 30001 40001 60001 70001 3 60002 60001
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 int 3 -10 10000 20000 30000 40000 50001 60000 70000 80000 2 100000 60000 6 60000 60000 -- 4 -9 10001 20001 30001 40001 50002 60001 70001 80001 3 100001 60001 7 60001 60001
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 int 10000 1 60000 29999 2 60001 100000 60000 60000 60001 -- 10001 2 60001 30000 3 60002 100001 60001 60001 60002
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 int 20000 20000 7 30000 40000 70000 49999 80000 90000 100000 70000 49999 80001 70000 -- 20001 20001 8 30001 40001 70001 50000 80001 90001 100001 70001 50000 80002 70001
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 int 1 -2 3 -4 5 -6 7 -8 8 9 -- 2 -1 4 -3 6 -5 8 -7 9 10
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 int -5 -2 -1 -- -4 -1 0
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 int 3 -6 -1 6 0 10 -5 9 0 -2 -7 3 6 -- 4 -5 0 7 1 11 -4 10 1 -1 -6 4 7
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 int -2 -1 -- -1 0
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 int 10000 30000 20000 30000 40000 90000 60000 70000 12 90000 -- 10001 30001 20001 30001 40001 90001 60001 70001 13 90001
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 int 1 0 0 0 1 -- 2 1 1 1 2
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 int 19999 6 2 20000 49999 30000 40000 50000 -6 60000 70000 80000 100000 -- 20000 7 3 20001 50000 30001 40001 50001 -5 60001 70001 80001 100001
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 int 0 0 1 1 0 0 0 -- 1 1 2 2 1 1 1
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 int 7 30000 40000 60000 70000 80000 2 100000 -8 60000 -- 8 30001 40001 60001 70001 80001 3 100001 -7 60001
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 int 10000 20000 30001 40000 60000 70000 29999 2 60001 100000 60000 60001 60001 -- 10001 20001 30002 40001 60001 70001 30000 3 60002 100001 60001 60002 60002
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 int 4 2 4 6 8 10 12 14 16 18 -6 8 8 30000 -- 5 3 5 7 9 11 13 15 17 19 -5 9 9 30001
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 int 10000 40000 20000 40000 60000 70000 80000 90000 99999 -- 10001 40001 20001 40001 60001 70001 80001 90001 100000
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 int 2 4 6 8 10 20000 16 18 8 4 18 2 -- 3 5 7 9 11 20001 17 19 9 5 19 3
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 int 1 -2 3 -4 5 -6 7 -9 -8 8 9 -10 7 -- 2 -1 4 -3 6 -5 8 -8 -7 9 10 -9 8
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 int 10000 20000 40000 60000 70000 80000 2 60000 20000 -- 10001 20001 40001 60001 70001 80001 3 60001 20001
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 int -10 10000 -5 30000 40000 60000 70000 80000 2 100000 60000 6 60000 6 -- -9 10001 -4 30001 40001 60001 70001 80001 3 100001 60001 7 60001 7
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 int 20000 20000 7 30000 40000 50000 70000 14 90000 100000 70000 50000 80000 -- 20001 20001 8 30001 40001 50001 70001 15 90001 100001 70001 50001 80001
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 int 5 10000 40000 70000 29999 2 60001 100000 60000 -5 60000 40000 10000 -- 6 10001 40001 70001 30000 3 60002 100001 60001 -4 60001 40001 10001
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 int 20000 20000 7 30000 40000 70000 49999 80000 90000 6 100000 70000 80001 7 20000 -- 20001 20001 8 30001 40001 70001 50000 80001 90001 7 100001 70001 80002 8 20001
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 int 1 -2 3 -4 5 -6 7 -8 8 9 -10 7 3 -- 2 -1 4 -3 6 -5 8 -7 9 10 -9 8 4
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 int 100000 20000 100000 30000 40000 60000 29999 70000 60001 2 100000 30000 60000 -- 100001 20001 100001 30001 40001 60001 30000 70001 60002 3 100001 30001 60001
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 float -0.694286281155515 4.488801273710582 -2.1 3.2 7.9 -0.5 -0.5 3.2 -0.7414188614596702 7.9 -0.694286281155515 -- 0.30571371884448495 5.488801273710582 -1.1 4.2 8.9 0.5 0.5 4.2 0.2585811385403298 8.9 0.30571371884448495
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 int 10000 49999 20000 30000 40000 60000 70000 14 100001 59999 -- 10001 50000 20001 30001 40001 60001 70001 15 100002 60000
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 int 40001 10000 20000 30000 40000 60000 70000 99999 2 100000 100000 -- 40002 10001 20001 30001 40001 60001 70001 100000 3 100001 100001
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 int 100000 20000 100000 30000 40000 60000 29999 70000 60001 2 100000 60000 60000 -- 100001 20001 100001 30001 40001 60001 30000 70001 60002 3 100001 60001 60001
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 int 100000 6 30000 40000 60000 69999 80000 2 100000 -- 100001 7 30001 40001 60001 70000 80001 3 100001
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 int 0 6 -- 1 7
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 int -2 3 -1 6 14 0 10 20 -5 1 -2 -7 3 10 10 -- -1 4 0 7 15 1 11 21 -4 2 -1 -6 4 11 11
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 int 10000 1 3 -4 5 -6 7 -8 9 -10 -- 10001 2 4 -3 6 -5 8 -7 10 -9
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 int 10000 20000 29999 40000 60000 70000 2 100000 60000 10000 60000 60000 40000 -- 10001 20001 30000 40001 60001 70001 3 100001 60001 10001 60001 60001 40001
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 int 1 -2 3 -4 5 -6 7 -9 8 9 -10 -2 8 -- 2 -1 4 -3 6 -5 8 -8 9 10 -9 -1 9
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 int 20000 20000 30000 40000 -3 70000 80000 90000 3 40000 -- 20001 20001 30001 40001 -2 70001 80001 90001 4 40001
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 int -8 40000 5 9 -2 6 5 0 -1 -8 -78 2 9 -8 -- -7 40001 6 10 -1 7 6 1 0 -7 -77 3 10 -7
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 int 7 3 -1 6 0 10 -5 9 60002 0 -2 -7 0 -5 -- 8 4 0 7 1 11 -4 10 60003 1 -1 -6 1 -4
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 int 1 1 0 0 0 0 -- 2 2 1 1 1 1
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 int 6 20000 20000 49999 30000 40000 50000 60000 70000 80000 90000 100000 60000 100000 -- 7 20001 20001 50000 30001 40001 50001 60001 70001 80001 90001 100001 60001 100001
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 float -2 -0.5 1 3.2 -0.5 -3.4 -- -1 0.5 2 4.2 0.5 -2.4
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 int 1 90001 3 -4 -1 5 -6 7 -8 9 -10 19999 -10 5 -- 2 90002 4 -3 0 6 -5 8 -7 10 -9 20000 -9 6
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 int 10000 20000 10001 30000 40000 60000 70000 29999 2 100000 -78 60000 -6 60000 10000 70000 10000 -- 10001 20001 10002 30001 40001 60001 70001 30000 3 100001 -77 60001 -5 60001 10001 70001 10001
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 int 2 4 20001 100001 8 10 20000 12 16 18 8 8 4 8 8 8 -- 3 5 20002 100002 9 11 20001 13 17 19 9 9 5 9 9 9
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 int 100000 20000 40000 60000 80000 80000 2 100000 30000 60000 -- 100001 20001 40001 60001 80001 80001 3 100001 30001 60001
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 int 2 4 30000 4 6 8 30001 14 -5 16 8 8 4 11 8 -5 -- 3 5 30001 5 7 9 30002 15 -4 17 9 9 5 12 9 -4
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 int 2 4 7 8 10 20000 16 18 8 4 18 -- 3 5 8 9 11 20001 17 19 9 5 19
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 int 10000 20000 59999 40000 70000 2 1 100001 9999 60000 100000 -- 10001 20001 60000 40001 70001 3 2 100002 10000 60001 100001
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 int 2 -2 3 3 -4 5 6 -6 -8 9 -10 9 -- 3 -1 4 4 -3 6 7 -5 -7 10 -9 10
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 int 50001 -3 6 2 20000 49999 30000 12 50000 50001 -8 60000 70000 80000 100000 -- 50002 -2 7 3 20001 50000 30001 13 50001 50002 -7 60001 70001 80001 100001
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 int 1 1 1 0 0 1 -- 2 2 2 1 1 2
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 int 6 2 19999 49999 30000 40000 50000 -6 60000 70000 80000 100000 49999 -- 7 3 20000 50000 30001 40001 50001 -5 60001 70001 80001 100001 50000
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 int -5 -4 -3 1 -2 -- -4 -3 -2 2 -1
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 int 100000 20000 30000 40000 60000 80000 2 100000 -- 100001 20001 30001 40001 60001 80001 3 100001
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 int 10000 20000 30000 40000 50000 60000 80000 2 80000 90000 100000 80000 -- 10001 20001 30001 40001 50001 60001 80001 3 80001 90001 100001 80001
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 float -2 -0.5 1 -0.5135530221691029 3.2 5.9 8.6 -- -1 0.5 2 0.4864469778308971 4.2 6.9 9.6
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 float -0.5 8.6 5.9 -- 0.5 9.6 6.9
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 int 2 -1 3 -4 5 -6 90001 -8 9 -10 -8 -- 3 0 4 -3 6 -5 90002 -7 10 -9 -7
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 int 1 -2 3 -4 5 -6 7 -8 8 9 90000 7 -2 -- 2 -1 4 -3 6 -5 8 -7 9 10 90001 8 -1
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 float -0.694286281155515 -0.5 8.6 -- 0.30571371884448495 0.5 9.6
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 int -4 1 0 -1 -1 -1 -- -3 2 1 0 0 0
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 int 20000 20000 7 -10 40000 70000 49999 80000 90000 100000 70000 50000 80001 70000 -- 20001 20001 8 -9 40001 70001 50000 80001 90001 100001 70001 50001 80002 70001
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 int 2 4 30000 4 6 8 10 30001 14 -5 16 8 9 4 11 8 -- 3 5 30001 5 7 9 11 30002 15 -4 17 9 10 5 12 9
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 int 1 40001 49998 -2 3 -4 5 -6 7 -8 8 9 -10 7 7 8 -- 2 40002 49999 -1 4 -3 6 -5 8 -7 9 10 -9 8 8 9
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 float -3.4 -2 -0.5 1 3.2 5.9 7.9 7.9 -- -2.4 -1 0.5 2 4.2 6.9 8.9 8.9
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 int 20000 30000 90000 50000 40000 70000 80000 2 40000 -- 20001 30001 90001 50001 40001 70001 80001 3 40001
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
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
