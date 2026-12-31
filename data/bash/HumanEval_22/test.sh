source ./solution.sh

# check CASE [EXPECTED...] -- [VALUE...]
check() {
  local c=$1; shift
  local -a want=()
  while (( $# > 0 )) && [[ $1 != -- ]]; do
    want+=("$1")
    shift
  done
  shift
  local expected='' result
  if (( ${#want[@]} > 0 )); then
    expected=$(printf '%s\n' "${want[@]}")
  fi
  result=$(filter_integers "$@")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 --
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 4 9 -- 4 $'{}' $'[]' $'23.2' 9 $'"adasd"'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 3 3 3 -- 3 $'"c"' 3 3 $'"a"' $'"b"'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 1 2 3 4 5 -- 1 2 3 4 5
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 -- $'2.5' $'4.6' $'7.8' $'"abc"' $'{}' $'[]'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 0 -10 -- $'true' $'false' $'null' 0 -10 $'"test"' $'[]' $'{}' $'3.14'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 1 4 -5 -- 1 $'"2"' $'"3"' 4 -5
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 1000000 -1000000 -- 1000000 -1000000 $'1.32' $'"-1"' $'"-2"' $'[1, 2, "three"]'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 42 -- $'"apple"' $'2.71828' $'null' $'false' $'"watermelon"' 42
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 1 -1 0 999 -- 1 -1 0 999
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 0 1 2 3 4 5 6 7 8 9 -- 0 1 2 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 -- $'1.5' $'2.7' $'3.0' $'-4.6'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 -- $'"hello"' $'"world"' $'"how"' $'"are"' $'"you"'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 0 -10 -- $'true' $'false' $'null' 0 $'3.253739830287621' -10 $'"test"' $'[]' $'{}' $'3.14'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 -- $'"arare"' $'"world"' $'"how"' $'"are"' $'"you"'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 -- $'"hello"' $'"worldd"' $'"how"' $'"are"' $'"you"' $'"hellhelloo"' $'"how"'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 -- $'1.5' $'2.7' $'3.0' $'-4.6' $'1.5' $'1.5'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 -- $'1.5' $'2.7' $'3.0' $'1.5'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 -- $'4.6' $'7.8' $'"aapplebc"' $'{}' $'[]' $'2.5'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 42 -- $'"apple"' $'2.71828' $'null' $'false' $'"watermelon"' 42 $'2.71828'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 -- $'1.5' $'2.7' $'3.0' $'-4.6' $'-4.6'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 -- $'2.7' $'3.0' $'-4.6' $'1.5' $'1.5'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 -- $'"hello"' $'"how"' $'"world"' $'"how"' $'"test"' $'"you"'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 0 -10 -- $'true' $'false' $'null' 0 -10 $'"test"' $'[]' $'{"1.5": "hellhelloo", "2.5": "-2", "2.7": "-2", "3.0": "-2", "82.08860694438306": "hello", "-51.08332919278058": "Guxr", "18.590257578242174": "are", "61.76736727274371": "HECIzOixT", "62.37768526891736": "hello"}' $'3.14'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 0 -10 -- $'{"1.5": "hellhelloo", "2.5": "-2", "2.7": "-2", "3.0": "-2", "82.08860694438306": "hello", "-51.08332919278058": "Guxr", "18.590257578242174": "are", "61.76736727274371": "HECIzOixT", "62.37768526891736": "hello", "4.6": "watermelon"}' $'true' $'false' $'null' 0 -10 $'"test"' $'[]' $'{"1.5": "hellhelloo", "2.5": "-2", "2.7": "-2", "3.0": "-2", "82.08860694438306": "hello", "-51.08332919278058": "Guxr", "18.590257578242174": "are", "61.76736727274371": "HECIzOixT", "62.37768526891736": "hello", "4.6": "watermelon"}' $'3.14'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 -- $'1.5' $'2.7' $'3.0' $'-51.08332919278058' $'-4.6'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 -- $'78.61928819331277' $'-6.77509560458482' $'-16.107923403329096' $'-80.34678514569492'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 -- $'1.5' $'2.7' $'3.0' $'1.5' $'2.7'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 -- $'"hello"' $'"how"' $'"world"' $'"how"' $'""' $'"ho-2w"' $'"worldhow"' $'"test"' $'"you"'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 -- $'2.7' $'3.0' $'1.5' $'1.5'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 0 -10 -- $'true' $'false' $'null' 0 -10 $'"test"' $'[]' $'{}' $'3.14' $'"test"'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 -- $'4.6' $'7.8' $'"aapplebc"' $'{}' $'[]' $'2.5' $'[]'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 -- $'2.5' $'4.178596277327428' $'7.8' $'"abc"' $'{}' $'[]' $'{}'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 8 1 2 3 4 5 5 1 -- 8 1 2 3 4 5 5 1
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 42 -- $'"apple"' $'"appaapplebcle"' $'2.71828' $'null' $'false' $'"watermelon"' 42 $'2.71828' $'"apple"'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 -- $'2.5' $'4.6' $'7.8' $'"abc"' $'{}' $'[]' $'7.8'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 -- $'1.5' $'2.7' $'3.0' $'-16.107923403329096' $'-4.6' $'-4.6'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 -- $'2.7' $'1.5' $'1.5'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 -- $'1.5' $'1.32' $'3.0' $'1.5'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 -- $'"hello"' $'"worldd"' $'"how"' $'"are"' $'"you"' $'"hellhelloo"' $'"howatermelonw"'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 -- $'2.5' $'4.6' $'7.8' $'"abc"' $'"cabc"' $'{}' $'[]'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 0 -10 -- $'true' $'false' $'null' 0 -10 $'"test"' $'[]' $'{}' $'3.14' $'null'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 0 -10 -- $'true' $'false' $'null' 0 -10 $'"test"' $'[8]' $'{}' $'3.14' $'null'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 -- $'"hello"' $'"worldd"' $'"how"' $'"heho-2wllhelloo"' $'"are"' $'"you"' $'"hellhelloo"' $'"how"'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 -- $'2.7' $'1.32' $'3.0' $'1.5' $'1.5'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 -- $'"hello"' $'"worldd"' $'"how"' $'"-2"' $'"you"' $'"htestlHECIzOixTonw"' $'"hellhelloo"' $'"howatermelHECIzOixTonw"'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 -- $'2.7' $'1.5' $'2.8509645275834243' $'2.212995480233853' $'2.8509645275834243'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 1 -1 0 999 1 -- 1 -1 0 999 1
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 -- $'"hello"' $'"worldd"' $'"-22"' $'"how"' $'"-2"' $'"you"' $'"htestlHECIzOixTonw"' $'"hellhelloo"' $'"howatermelHECIzOixTonw"'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 -- $'3.0' $'1.5' $'1.5'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 0 -10 -- $'true' $'false' $'null' 0 -10 $'"watermelon"' $'[]' $'{}' $'3.14' $'"test"'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 -- $'2.5' $'4.6' $'7.8' $'"abc"' $'{}' $'[]' $'7.8' $'4.6'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 -- $'2.7' $'3.0' $'1.5' $'1.5' $'3.0'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 -- $'"hello"' $'"worldd"' $'"-22"' $'"htestlHECoIzOixTonw"' $'"how"' $'"-2"' $'"you"' $'"htestlHECIzOixTonw"' $'"hellhelloo"' $'"howatermelHECIzOixTonw"'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 -- $'4.6' $'7.8' $'3.14' $'"aapplebc"' $'{}' $'5.274713462957015' $'[]' $'2.5' $'7.8'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 -- $'2.7' $'1.5' $'2.8509645275834243' $'2.212995480233853' $'2.5072599122885295' $'2.8509645275834243' $'2.7'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 0 1 42 3 4 5 6 7 8 9 -- 0 1 42 3 4 5 6 7 8 9
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 -- $'"hello"' $'"how"' $'"world"' $'"habcow"' $'"te"'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 -- $'2.5' $'4.750003778215635' $'7.8' $'"abc"' $'{}' $'[]' $'7.8'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 -- $'1.5' $'2.7' $'3.0' $'-16.107923403329096' $'-4.6' $'-4.6' $'-16.107923403329096'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 -- $'"hello"' $'"how"' $'"world"' $'""' $'"ho-2w"' $'"worldhow"' $'"test"' $'"you"'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 -- $'"hello"' $'"world"' $'"hhow"' $'"how"' $'"are"'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 -- $'2.5' $'4.6' $'7.8' $'"abc"' $'"cabc"' $'{}' $'[]' $'"cabc"'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 -- $'2.5' $'4.6' $'8.693163028136272' $'"abc"' $'{}' $'[]'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 -- $'2.5' $'8.693163028136272' $'"abc"' $'2.5'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 -- $'78.61928819331277' $'2.8509645275834243' $'2.71828' $'-80.34678514569492'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 42 -- $'"apple"' $'2.71828' $'null' $'false' $'"watermelon"' 42 $'2.71828' $'"watermelon"'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 -- $'2.5' $'7.554464521917485' $'4.6' $'-80.34678514569492' $'"abc"' $'1.5283152591294504' $'{}' $'[]' $'7.8' $'4.6'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 -- $'"hello"' $'"how"' $'"world"' $'""' $'"ho-2w"' $'"worldhow"' $'"test"' $'"you"' $'"test"'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 42 -- $'"apple"' $'2.71828' $'null' $'false' $'"wahellhellootermelon"' 42
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 -- $'1.5' $'1.5'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 -- $'"hello"' $'"how"' $'"world"' $'"how"' $'""' $'"ho-2w"' $'"worldhowhow"' $'"test"' $'"you"'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 -- $'78.61928819331277' $'2.8509645275834243' $'2.71828' $'-80.34678514569492' $'-80.34678514569492'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 -- $'2.5' $'4.6' $'7.8' $'"abc"' $'{}' $'"abchaFbcowF"' $'[]'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 1 4 -5 -- 1 $'"2"' $'"3"' 4 -5 $'"2"'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 -- $'2.7' $'3.0' $'1.8262900227722207' $'-4.6' $'1.5' $'1.5'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 -- $'"hello"' $'"how"' $'"world"' $'"how"' $'""' $'"ho-2w"' $'"worldhowhowworldhow"' $'"test"' $'"you"'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 1 4 -5 1 -- 1 $'"2"' $'"3"' 4 -5 1
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 -- $'1.5' $'3.0' $'1.5' $'3.0'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 -- $'2.5' $'4.750003778215635' $'7.8' $'"abc"' $'{}' $'[]' $'8.164599210590822'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 42 -- $'"apple"' $'2.71828' $'null' $'"-2"' $'false' $'"wahellhellootermelon"' 42
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 -- $'1.5' $'3.253739830287621' $'3.0' $'-4.6' $'-4.6'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 -- $'7.8' $'"aapplebc"' $'{}' $'[]' $'2.5' $'[]'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 -- $'2.7' $'3.0' $'1.9007953338604962' $'1.8262900227722207' $'1.5' $'1.5'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 1 -1 0 999 999 1 -- 1 -1 0 999 999 1
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 -- $'4.6' $'7.8' $'3.14' $'"aapplebc"' $'[39]' $'{}' $'5.274713462957015' $'[]' $'2.5' $'7.8'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 -- $'"hello"' $'"how"' $'"world"' $'""' $'"ho-2w"' $'"worldhow"' $'"test"' $'"you"' $'"how"'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 -- $'1.5' $'3.0' $'1.5' $'61.76736727274371'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 -- $'2.5' $'3.2332014890113814' $'4.6' $'7.8' $'"abc"' $'{}'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 0 -10 -- $'true' $'false' $'null' 0 -10 $'"test"' $'[]' $'{}' $'3.14' $'3.14'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 -- $'"hello"' $'"worldd"' $'"how"' $'"are"' $'"you"' $'"hellhelloo"'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 1 -1 0 999 5 998 1 1 -- 1 -1 0 999 5 998 1 1
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 -- $'2.7' $'3.0' $'-16.107923403329096' $'-4.6' $'2.7' $'-4.6' $'-4.6'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 -- $'4.178596277327428' $'7.8' $'"abc"' $'{}' $'[]' $'4.6' $'{}'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 -- $'2.5' $'3.9551271039754745' $'7.8' $'5.274713462957015' $'"abc"' $'"cabc"' $'{}' $'[]' $'"cabc"'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 -- $'2.7' $'1.5' $'2.5072599122885295' $'1.5'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 8 1 2 3 4 5 5 1 1 -- 8 1 2 3 4 5 5 1 1
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 0 -10 -- $'true' $'null' 0 -10 $'"watermelon"' $'[]' $'{}' $'3.14' $'"test"'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 -- $'1.5' $'1.32' $'3.0' $'1.5' $'1.5'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 42 -- $'"apple"' $'7.554464521917485' $'null' $'"-2"' 42
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 -- $'"hello"' $'"worldd"' $'"how"' $'"heho-2wllhelloo"' $'"are"' $'"you"' $'"hellhelloo"' $'"how"' $'"you"'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 -- $'2.7' $'3.0' $'8.164599210590822' $'1.5' $'3.0'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 1 -- 1 $'"2"' $'{"three": 3}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 1 7 -- 1 $'[2, "3"]' $'"4"' $'["5", 6]' 7
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 -- $'[1, "2"]' $'["3", [4, "5"]]' $'[]' $'["abc", "def"]'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 -- $'[1, "2"]' $'["3", 4]' $'[5, "six"]' $'[]' $'["seven", "8"]'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 -- $'{"one": 1, "two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"five": 5, "six": "6"}' $'{"seven": "7", "eight": 8}'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 1 2 3 6 -- 1 2 3 $'"four"' $'5.5' 6 $'"seven"' $'"8"' $'9.0'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 1 9 -- 1 $'[2, "3"]' $'[4]' $'[5, 6]' $'[7, 8]' 9
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 5 -7 0 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 1 2 4 -- 1 2 $'"3"' 4 $'5.6' $'[]' $'{}' $'true' $'false'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 1 4 -- 1 $'[2, 3]' 4 $'[5, 6]' $'[]' $'[7, "8"]' $'{}' $'"9"'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 5 -7 0 -- $'false' $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 1 9 -- 1 $'[4]' $'[5]' $'[7, 8]' 9
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 1 7 -- 1 $'[2, "3"]' $'"4"' $'["5", 6]' 7 $'[2, "3"]'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 1 9 9 -- 1 $'[]' $'[]' $'[5]' $'[7, 8]' 9 9
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 5 -7 0 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'[]' $'[]' $'[4]' $'{}' $'{"a": 1, "b": 2}' $'[4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 1 8 9 9 -- 1 $'[]' $'[]' 8 $'[5]' $'[7, 8]' 9 9 $'[]'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 1 9 -- 1 $'[4]' $'[5]' $'[7, 8, 8]' 9
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 1 4 -- 1 $'[2, 3]' 4 $'[5, 6]' $'[]' $'[7, "8"]' $'{}' $'"9"' $'[5, 6]'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 1 9 -- 1 $'[2, "3"]' $'[8]' $'[5, 6]' $'[7, 8]' 9
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 1 8 9 9 -- 1 $'[]' $'[]' 8 $'[5]' $'[7, 8]' 9 9 $'[]' $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 1 2 3 3 6 -- 1 $'false' 2 3 $'"four"' 3 $'5.5' 6 $'"seven"' $'"8"' $'9.0' $'"8"'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 1 2 4 6 -- 1 2 4 $'"four"' $'5.5' 6 $'"seven"' $'"8"' $'9.0'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 1 9 -- 1 $'[4]' $'[5]' $'[7, 8]' 9 $'[4]'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 5 -7 1 -- $'true' $'false' $'null' $'1.3' 5 -7 1 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 1 10 9 -- 1 10 $'[2, "3"]' $'[4]' $'[5, 6]' $'[7, 2]' $'[7, 2]' 9
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 1 8 9 9 -- 1 $'[]' $'[]' 8 $'[5]' $'[7, 8]' 9 9 $'["", false]' $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 -- $'[1, "2"]' $'["3", [4, "5"]]' $'[]' $'["abc", "def"]' $'[1, "2"]'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 -- $'[1, "2"]' $'["3", [4, "5"], [4, "5"]]' $'[3.2561962704756695, 5.6, 9.0, 78.78537654009631, 5.5, 9.0, -64.85350532834121]' $'["3", [4, "5"], [4, "5"]]' $'[]' $'["abc", "def"]'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 5 -7 0 -- $'false' $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'"b"'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 1 7 1 -- 1 $'[2, "3"]' $'"4"' $'["5", 6]' 7 $'[2, "3"]' 1
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 1 8 -- 1 $'[4]' $'[5]' $'[7, 8]' 8
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 1 -- 1 $'"one"' $'[1, 2, 3]' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 1 8 9 9 -- 1 $'[]' $'[]' 8 $'[5]' $'[8]' 9 9 $'[]' $'[8]'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 1 9 1 -- 1 $'[2, "3"]' $'[4]' $'[5, 6, 6]' $'[7, 8]' 9 1
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 1 7 -- 1 $'[2, "3"]' $'[5, "5", 6]' $'"4"' $'[5, "5", 6]' 7 $'[2, "3"]'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 1 7 -- 1 $'[4]' $'[5]' $'[7, 8]' 7 $'[5]'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 1 9 1 -- 1 $'[2, "3"]' $'[4]' $'[5, 8, 6, 6]' $'[5, 8, 6, 6]' $'[7, 8]' 9 1
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 7 -- $'[2, "3"]' $'["5", 6]' 7
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 9 9 -- $'[]' $'[]' $'[5]' $'[true, true, true, true, false, true, true, true, true]' $'[7, 8]' 9 9 $'[5]'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 1 8 9 9 9 -- 1 $'[]' $'[]' 8 $'[5]' $'[8]' 9 9 $'[]' $'[8]' 9
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 1 9 -- 1 $'[2, "3"]' $'[8]' $'[5, 6]' $'[7, 8]' 9 $'[2, "3"]'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 5 -7 0 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'[]' $'[78.78537654009631]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]' $'null' $'[3, 4]'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 5 -7 0 -- $'false' $'false' $'null' $'1.3' 5 $'[5, "7"]' -7 0 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, "7"]'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 10 8 9 9 9 -- 10 $'[]' $'[["gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"], false, true, 9.0, false]' 8 $'[5]' $'[9]' 9 9 $'[]' $'[9]' 9 $'[9]'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 2 1 -- 2 1 $'"one"' $'[1, 2, 3]' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 1 2 4 7 -- 1 2 4 $'"four"' $'5.5' 7 $'"seven"' $'"8"' $'9.0'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 10 8 9 9 6 9 -- 10 $'[]' $'[["gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"], false, true, 9.0, false]' 8 $'[5]' $'[9]' 9 9 6 $'[]' $'[9]' 9 $'[9]'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 1 4 -- 1 $'[2, 3]' 4 $'[5]' $'[]' $'[7, "8"]' $'{}' $'"9"'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 9 -- $'[]' $'[]' $'[6]' $'[true, true, true, true, false, true, true, true, true]' $'[7, 8]' 9 $'[6]'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 1 9 1 -- 1 $'[2, "3"]' $'[4]' $'[5, 8, 6, 5, 6]' $'[5, 8, 6, 5, 6]' $'[7, 8]' 9 1
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 0 9 1 -- 0 $'[2, "3"]' $'[4]' $'[5, 8, 6, 6]' $'[5, 8, 6, 6]' $'[7, 8]' 9 1
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 2 2 3 3 6 -- 2 $'false' 2 3 $'"four"' 3 $'5.5' 6 $'"seven"' $'"8"' $'9.0' $'"8"'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 2 1 -- 2 1 $'"one"' $'[1, 3]' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 -- $'[1, "2"]' $'["3", "33", 4]' $'[5, "six"]' $'[]' $'["seven", "8"]'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 1 9 1 -- 1 $'[2, "3"]' $'[4]' $'[5, 6, 6]' $'[7, 8]' 9 1 $'[4]'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 9 9 -- $'[]' $'[]' $'[5]' $'[true, true, true, true, false, true, true, true, true]' $'[7, 8]' 9 9 $'[5]' $'[true, true, true, true, false, true, true, true, true]'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 2 0 1 -- $'[5, 8, 1, 6]' 2 0 $'[2, "3"]' $'[4]' $'[5, 8, 1, 6]' $'[5, 8, 1, 6]' $'[7, 8]' 1
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 7 -- $'["5", 6]' 7 $'[2, "3"]'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 1 7 7 -- 1 $'[2, "3"]' $'"4"' $'["5", 6]' 7 7
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 0 2 3 6 -- 0 2 3 $'"four"' $'5.5' 6 $'"seven"' $'"8"' $'9.0'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 0 1 -- $'[5, 8, 1, 6]' 0 $'[2, "3"]' $'[4]' $'[5, 8, 1, 6]' $'[5, 8, 1, 6]' $'[7, 8]' 1
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 8 -- $'[4]' $'[5]' 8
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 0 1 -- $'[5, 8, 1, 6]' 0 $'[2, "3"]' $'[4]' $'[5, 8, 1, 6]' $'[5, 8, 1, 6]' $'[7, 8]' 1 $'[4]'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 1 -- 1 $'{"three": 3}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 1 9 1 -- 1 $'[2, "3"]' $'[8, 5, 8, 6, 6]' $'[4]' $'[8, 5, 8, 6, 6]' $'[8, 5, 8, 6, 6]' $'[7, 8]' 9 1
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 1 2 3 6 -- 1 2 3 $'5.5' 6 $'"seven"' $'"8"' $'9.0'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 1 9 -- 1 $'[2, "3", 2]' $'[4]' $'[5, 6]' $'[7, 8]' 9
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 -- $'["2"]' $'["3", [4, "5"]]' $'[]' $'["2"]' $'["abc", "def"]'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 9 9 -- $'[]' $'[]' $'[5]' $'[true, true, true, true, false, true, true, true, true]' $'[7, 8]' 9 9 $'[5]' $'[5]'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 8 -- $'[5]' 8
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 1 9 -- 1 $'[4]' $'[5]' $'[7, 8, 8]' 9 $'[5]'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 1 4 1 -- 1 $'[2, 3]' 4 $'[5]' $'[]' $'[7, "8"]' $'"9"' $'"9"' $'{}' 1
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 1 2 4 6 -- 1 2 4 $'"four"' $'5.5' 6 $'"33"' $'"seven"' $'"8"'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 -- $'[1, "2"]' $'["3", 4]' $'["sixx", 5, "six"]' $'[]' $'["sixx", 5, "six"]' $'["seven", "8"]'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 10 9 9 9 -- 10 $'[]' $'[["gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"], false, true, 9.0, false]' $'[5]' $'[9]' 9 9 $'[]' $'[9]' 9 $'[9]'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 1 8 -- 1 $'[4]' $'[5]' $'[7, 8, 8]' 8
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 1 2 4 1 -- 1 2 $'"3"' 4 $'5.6' $'[]' $'{}' 1
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 7 -- $'["5"]' $'["5"]' 7 $'[2, "3"]'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 1 8 9 9 -- 1 $'[91, -6, -34, -7, 1, -62, 8, 3]' $'[]' $'[]' 8 $'[5]' $'[7, 8]' 9 9 $'[]' $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 1 7 -- 1 $'[]' $'[]' $'[7, 8]' 7 $'[]'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 1 9 1 1 -- 1 $'[2, "3"]' $'[4]' $'[5, 6, 6]' $'[7, 8]' 9 1 1
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 8 -- $'[6, 5]' 8 $'[6, 5]'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 1 4 1 -- 1 $'[2, 3]' 4 $'[5]' $'[]' $'[7, "8"]' $'"KGNzr"' $'"9"' $'"9"' $'{}' 1
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 9 -- $'[]' $'[]' $'[6]' $'[false, true, true, true, true, false, true, true, true, true]' $'[7, 8]' 9 $'[6]'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 9 -- $'[4]' $'[5]' $'[7, 8]' 9 $'[4]' $'[4]' $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 0 2 3 6 2 -- 0 2 3 $'"four"' $'-64.85350532834121' $'5.5' 6 $'"seven"' $'"8"' $'9.0' 2
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 1 8 9 9 -- 1 $'[]' $'[]' 8 $'[5]' $'[8, 7, 8]' $'[8, 7, 8]' 9 9 $'[]'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 5 -7 0 -8 5 -- $'false' $'false' $'null' $'1.3' 5 $'[5, "7"]' -7 0 $'"a"' $'"b"' $'[-77.73982610929997, 38.97150492748381, 5.5, -60.70727279859112]' $'2.160209422392441' $'[]' $'{}' $'{"a": 1, "b": 2}' -8 $'[3, 4]' $'[5, "7"]' 5
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 -6 2 0 1 -- -6 $'[5, 8, 1, 6]' 2 0 $'[2, "3"]' $'[4]' $'[5, 8, 1, 6]' $'[5, 8, 1, 6]' $'[7, 8]' 1
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 8 8 -- $'[]' $'[]' 8 8
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 1 4 1 -- 1 $'[2, 3]' 4 $'[5]' $'[]' 1 $'[7, "8"]' $'{}' $'"9"'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 2 9 1 -- 2 $'[2, "3"]' $'[8, 5, 8, 7, 6, 6]' $'[4, 4]' $'[8, 5, 8, 7, 6, 6]' $'[8, 5, 8, 7, 6, 6]' $'[7, 8]' 9 1
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 1 8 9 9 -- 1 $'[]' $'[]' 8 $'[]' $'[7, 8]' 9 9 $'[]' $'[]' $'[7, 8]' $'[]'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 -- $'[1, "2"]' $'["3", [4, "5"]]' $'[]' $'["abc", "def"]' $'["abc", "def"]'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 2 0 1 -- $'[5, 8, 1, 6]' 2 0 $'[2, "3"]' $'[4]' $'[5, 8, 1, 6]' $'[5, 8, 1, 6]' $'[7, 8]' 1 $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 1 2 4 1 -- 1 2 $'"33"' 4 $'5.6' $'[]' $'{}' 1
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 1 9 -- 1 $'[4]' $'[5]' 9 $'[5]'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 1 2 3 6 -- 1 2 3 $'"8"' $'5.5' 6 $'"seven"' $'"8"' $'9.0'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 10 9 9 9 9 -- 10 $'[]' $'[["gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"], false, true, 9.0, false]' $'[5]' $'[9]' 9 9 $'[]' $'[9]' 9 $'[9]' 9
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 1 4 1 -- 1 $'[2, 3]' 4 $'[5]' $'[]' $'[7, "8"]' $'"9"' $'{}' 1
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 9 -- $'[2, "8", "3"]' $'[8]' $'[5, 6]' $'[7, 8]' 9 $'[2, "8", "3"]'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 0 2 3 6 -- 0 2 3 $'"foneour"' $'5.5' 6 $'"seven"' $'"8"' $'9.0'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 2 1 -- $'[5, 8, 1, 6]' 2 $'[2, "3"]' $'[4]' $'[5, 8, 1, 6]' $'[5, 8, 1, 6]' $'[7, 8]' 1 $'[5, 8, 1, 6]'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 1 2 4 -- 1 2 $'"3"' 4 $'5.6' $'{}' $'true' $'false' $'"3"'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 9 -- $'[]' $'[]' $'[6]' $'[7, 8]' 9 $'[6]'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 1 8 9 9 -- 1 $'[]' $'[]' 8 $'[5]' $'[7, 3, 8]' 9 9 $'["", false]' $'[7, 3, 8]'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 5 -7 0 -8 5 -- $'false' $'false' $'null' $'1.3' 5 $'[5, "7"]' -7 0 $'"a"' $'"b"' $'[-77.73982610929997, 38.97150492748381, 5.5, -60.70727279859112]' $'2.160209422392441' $'{}' $'{"a": 1, "b": 2}' -8 $'[3, 4]' $'[5, "7"]' 5 $'[5, "7"]'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 6 1 7 -- 6 $'[7, 8, 8]' 1 $'[]' $'[]' $'[7, 8, 8]' 7 $'[]'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 -- $'[1, "2"]' $'["3", "fe", 4]' $'[5, "six"]' $'[]' $'["seven", "8"]'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 2 -1 1 -- $'[5, 8, 1, 6]' 2 -1 $'[2, "3"]' $'[4]' $'[5, 8, 1, 6]' $'[5, 8, 1, 6]' $'[7, 8]' 1 $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 1 9 -- $'[]' 1 $'[8, 4]' $'[]' $'[8, 4]' $'[7, 8]' 9
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 8 -- $'[4]' 8 $'[4]'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 1 4 91 1 -- 1 $'[2, 3]' 4 $'[5]' 91 $'[]' $'[7, "8"]' $'"9"' $'{}' 1
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 1 4 1 -- 1 $'[2, 4, 3]' 4 $'[5]' $'[]' $'[7, "8"]' $'"9"' $'"9"' $'{}' 1
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 1 8 9 9 -- 1 $'[]' 8 $'[5]' $'[8]' 9 9 $'[]' $'[8]'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 -- $'["3", "33", 4]' $'[5, "six"]' $'[]' $'["seven", "8"]'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 -- $'["3", "fe", -8, 4]' $'[1, "2"]' $'["3", "fe", -8, 4]' $'[5, "six"]' $'[]' $'["seven", "8"]' $'[5, "six"]' $'[5, "six"]'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 2 1 -- $'[5, 8, 1, 6]' 2 $'[2, "3"]' $'[4]' $'[5, 8, 1, 6]' $'[5, 8, 1, 6]' $'[7, 8]' 1 $'[5, 8, 1, 6]' $'[5, 8, 1, 6]' $'[5, 8, 1, 6]'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 2 1 2 -- 2 1 $'"one"' $'[1, 2, 3]' $'{"six": 6}' 2 $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 10 9 9 9 9 -- 10 $'[91, 31, 89, 1, -8, -1]' $'[["gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"], false, true, 9.0, false]' $'[5]' $'[9]' 9 9 $'[]' $'[9]' 9 $'[9]' 9
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 1 2 4 6 -- 1 2 4 $'"four"' 6 $'"KmDGrOFc"' $'9.0'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 1 8 9 9 -- 1 $'[]' $'[]' 8 $'[5]' $'[7, 8]' 9 9 $'["", false]' $'[7, 8]' $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 10 9 9 9 -- 10 $'[]' $'[["gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"], false, true, 9.0, false, ["gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"]]' $'[5]' $'[9]' 9 9 $'[]' $'[9]' $'[["gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"], false, true, 9.0, false, ["gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"]]' 9 $'[9]'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 -- $'[1, "2"]' $'["3", [4, "5"]]' $'["abc", "def"]' $'[1, "2"]'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 1 8 9 9 -- 1 $'[]' $'[]' 8 $'[8, 3, 8]' $'[5]' $'[8, 3, 8]' 9 9 $'["", false]' $'[8, 3, 8]'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 -- $'[1, "2"]' $'["3", "33", 4]' $'[]' $'["seven", "8"]' $'[]' $'[]'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 1 9 9 -- 1 $'[4]' $'[5]' $'[7, 8, 8]' 9 $'[5]' 9
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 1 8 9 9 9 91 9 -- 1 $'[]' $'[]' 8 $'[5]' $'[8]' 9 9 $'[]' $'[8]' 9 91 9
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 5 -7 1 -- $'true' $'false' $'null' $'1.3' 5 -7 1 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 -- $'["3", "fe", -8, 4]' $'[1, "2"]' $'["3", "fe", -8, 4]' $'["six"]' $'[]' $'["seven", "8"]' $'["six"]' $'["six"]' $'["six"]'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 9 -- $'[]' $'[]' $'[5]' $'[true, true, true, true, false, true, true, true, true]' $'[7, 8]' 9 $'[5]' $'[5]'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 -34 2 0 1 -- $'[5, 8, 1, 9, 6]' $'[5, 8, 1, 9, 6]' -34 2 0 $'[2, "3"]' $'[4]' $'[5, 8, 1, 9, 6]' $'[5, 8, 1, 9, 6]' $'[7, 8]' 1
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 1 4 4 1 -- 1 $'[2, 3]' 4 $'[5]' $'[]' 4 $'[7, "8"]' $'"9"' $'{}' 1
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 6 -- 6 $'[2, "3"]'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 -- $'[1, "2"]' $'[5, "six", 5, "six"]' $'["3", 4]' $'[5, "six", 5, "six"]' $'[]' $'["seven", "8"]'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 10 9 9 9 -- 10 $'[]' $'[5]' $'[9]' 9 9 $'[]' $'[9]' 9 $'[9]'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 0 2 3 6 2 -- 0 2 3 $'"four"' $'5.5' 6 $'"seven"' $'"8"' $'9.0' 2
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 1 9 1 -- 1 $'[2, "3"]' $'[4]' $'[6, 8, 6, 5, 6]' $'[6, 8, 6, 5, 6]' $'[7, 8]' 9 1 $'[4]'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 -- $'{"one": 1, "two": "2"}' $'{"three": [3, "four"]}' $'{"mA": false, "8": "five", "": null, "two": [1, 0, 3, 98, 9], "oZAXtkfeOn": "AFlfnbQj", "gxqoouhnE": [true, true, true, true, true, true, false, true], "rHiG": -64.18845567266615, "Xd": false, "rjpWKmrF": false}' $'{"five": 5, "six": "6"}' $'{"seven": "7", "eight": 8}'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 1 9 -- 1 $'[2, "3"]' $'[8]' $'[-8, 5, 6]' $'[7, 8]' $'[-8, 5, 6]' 9
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 1 -- 1 $'"2"' $'{"six": -1}' $'{"three": 3}' $'[1, 2, 3]' $'"rjpWKmrF"' $'[4, 5, 4]' $'{"six": -1}'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 1 8 1 -- 1 $'[4]' $'[5]' $'[7, 8, 8]' 8 1
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 89 1 -- 89 1 $'"one"' $'[1, 2, 3]' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 5 -7 1 -- $'true' $'false' $'null' $'1.3' 5 -7 1 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]' $'false'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 1 4 1 -- 1 $'[2, 4, 3]' 4 $'[5]' $'[]' $'[7, "8", 7]' $'"9"' $'"9"' $'{}' 1
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 8 9 9 -- $'[]' $'[]' 8 $'[5]' $'[8, 7, 8]' $'[8, 7, 8]' 9 9 $'[]'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 -- $'[1, "2"]' $'[5, "six", 5, "six"]' $'["3", 4]' $'[5, "six", 5, "six"]' $'[]' $'["seven", "8"]' $'[5, "six", 5, "six"]'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 9 1 -- $'[2, "3"]' $'[8, 5, 8, 7, 6, 6]' $'[4, 4]' $'[8, 5, 8, 7, 6, 6]' $'[8, 5, 8, 7, 6, 6]' $'[7, 8]' 9 1
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 1 10 8 -- 1 10 $'[2, "3"]' $'[4]' $'[5, 6]' $'[7, 2]' 8
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 9 -- $'[8, 5, 8, 7, 6, 6]' $'[4, 4]' $'[8, 5, 8, 7, 6, 6]' $'[8, 5, 8, 7, 6, 6]' $'[7, 8]' 9 $'[8, 5, 8, 7, 6, 6]'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 9 9 -- $'[]' $'[]' $'[6]' $'[7, 8]' 9 $'[6]' $'[7, 8]' 9
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 1 9 1 1 9 -- 1 $'[2, "3"]' $'[4, 4]' $'[5, 6, 6]' $'[7, 8]' 9 1 1 9
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 1 4 1 -- 1 $'[2, 3]' 4 $'[5]' $'[]' 1 $'[7, "8"]' $'{}' $'"9rHiG"' $'"9"'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 1 8 9 9 -- 1 $'[91, -6, -34, -7, 1, -62, 8, 3]' $'[]' $'[]' 8 $'[5]' $'[7, 8, 7]' 9 9 $'[]' $'[7, 8, 7]'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 1 8 9 9 1 -- $'[true, true, false, false]' 1 $'[]' $'[]' 8 $'[5]' $'[7, 8]' 9 9 $'["", false]' $'[7, 8]' 1
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 1 2 3 6 -- 1 2 3 $'"8"' $'5.5' 6 $'"seven"' $'"8"' $'9.0' $'5.5'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 -- $'[1, "2", "2"]' $'[5, "six", 5, "six"]' $'[1, "2", "2"]' $'["3", 4]' $'[5, "six", 5, "six"]' $'[]' $'[1, "2", "2"]' $'["seven", "8"]' $'[5, "six", 5, "six"]'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 1 9 -- 1 $'[2, "3", 2]' $'[8]' $'[5, 6]' $'[7, 8]' 9 $'[2, "3", 2]'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 1 4 1 -- 1 $'[2, 3]' 4 $'[8, -34]' $'[5]' $'[]' 1 $'[7, "8"]' $'{}' $'"9rHiG"' $'"9"'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 1 9 -- 1 $'[2, "3"]' $'[4]' $'[5, 6]' $'[7, 8]' 9 $'[5, 6]'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 6 2 1 -- 6 2 1 $'"one"' $'[1, 3]' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 9 -- $'[4, 4]' $'[8, 5, 8, 7, 6, 6]' $'[8, 5, 8, 7, 6, 6]' $'[7, 8]' 9 $'[8, 5, 8, 7, 6, 6]'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 1 4 1 4 -- 1 $'"33"' 4 $'5.6' $'[]' $'{}' 1 4
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 1 -- 1 $'{"three": 3}' $'[4, 5, 5]' $'[1, 31, 2, 3]' $'[1, 31, 2, 3]' $'[4, 5, 5]' $'{}'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 9 -- $'[]' $'[]' $'[5]' $'[true, true, true, true, false, true, true, true, true]' $'[3, -82, 4, -7, -85]' $'[7, 8]' 9 $'[5]' $'[5]' $'[5]' $'[]'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 -- $'[1, "2"]' $'["abc", "def"]' $'[1, "2"]'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 10 8 9 9 6 9 9 -- 10 $'[]' $'[["gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"], false, true, 9.0, false]' 8 $'[-12.150421779464011, 26.154702412083537, 5.6]' $'[5]' $'[9]' 9 9 6 $'[]' $'[9]' 9 $'[9]' 9
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 0 1 -- $'[5, 8, 1, 6, 6]' 0 $'[2, "3"]' $'[4]' $'[5, 8, 1, 6, 6]' $'[5, 8, 1, 6, 6]' $'[5, 8, 1, 6, 6]' $'[7, 8]' 1
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 -- $'["3", "33", 4]' $'[5, "six"]' $'[]' $'["8", "seven", "8"]' $'["8", "seven", "8"]'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 4 -7 0 -- $'false' $'false' $'null' $'1.3' 4 $'[5, "7"]' -7 0 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, "7"]'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 0 2 3 6 -- 0 2 3 $'"four"' $'5.5' 6 $'"seven"' $'"8"' $'9.0' $'"four"'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 1 10 9 -- 1 $'[4]' $'[5]' 10 9 $'[5]'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 1 4 1 4 4 -- 1 $'"33"' 4 $'5.6' $'[]' $'{}' 1 4 4
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 1 -8 4 -- 1 -8 $'[2, 3]' 4 $'[5]' $'[7, "8r"]' $'[]' $'[7, "8r"]' $'{}' $'"9"'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 2 2 3 3 6 -- $'"8seven"' 2 $'false' 2 3 $'"four"' 3 $'5.5' 6 $'"seven"' $'"8"' $'9.0' $'"8"'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 1 7 -- 1 $'"33"' $'[2, "3"]' $'[5, "5", 6]' $'"4"' $'[5, "5", 6]' 7 $'[2, "3"]'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 7 9 9 -- 7 $'[]' $'[]' $'[5]' $'[true, true, true, true, false, true, true, true, true]' $'[7, 8]' 9 9 $'[5]' $'[true, true, true, true, false, true, true, true, true]'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 1 -- $'{"three": 3}' 1 $'{"three": 3}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 1 3 -- 1 $'[4]' $'[5]' $'[7, 8]' 3
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 -1 1 -- $'[5, 8, 1, 6]' -1 $'[2, "3"]' $'[4]' $'[5, 8, 1, 6]' $'[5, 8, 1, 6]' $'[7, 8]' 1 $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 5 -7 0 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'[]' $'[78.78537654009631]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]' $'null' $'[3, 4]' $'[78.78537654009631]'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 1 9 1 -- 1 $'[2, "3"]' $'[6, 8, 6, 5, 6, 5]' $'[6, 8, 6, 5, 6, 5]' $'[6, 8, 6, 5, 6, 5]' $'[7, 8]' 9 1 $'[4]'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 2 3 6 -- 2 3 $'"foneour"' $'5.5' 6 $'"seven"' $'"8"' $'9.0'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 1 -8 4 0 -- 1 -8 $'[2, 3]' 4 $'[5]' $'[7, "8r"]' $'[]' $'[7, "8r"]' $'{}' 0 $'"9"'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 1 2 3 6 -8 -- 1 2 3 $'"8"' $'5.5' 6 -8 $'"seven"' $'"8"' $'9.0'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 1 8 9 9 -- 1 $'[]' 8 $'[]' $'[5]' $'[7, 8]' 9 9
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 1 9 1 -- 1 $'[2, "3"]' $'[5]' $'[5, 8, 6, 6]' $'[5, 8, 6, 6]' $'[7, 8]' 9 1
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 10 9 9 -- 10 $'[]' $'[5]' $'[9]' 9 9 $'[51, 10]' $'[]' $'[9]' $'[9]'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 -- $'[1]' $'["3", [4, "5"]]' $'["abc", "def"]' $'[1]'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 1 10 9 -- 1 10 $'[2, "3"]' $'[-82, 4]' $'[5, 6]' $'[7, 2]' $'[7, 2]' 9
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 1 10 8 -- 1 10 $'[3]' $'[2, "3"]' $'[3]' $'[5, 6]' $'[7, 2]' 8
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 10 9 9 -- 10 $'[]' $'[5]' $'[9]' 9 $'[]' $'[9]' $'[false, false, false, true, true, true, false]' 9 $'[9]'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 1 2 3 6 6 -- 1 2 3 $'"four"' $'5.5' 6 $'"seven"' 6 $'"8"' $'9.0'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 1 7 -- 1 $'[4]' $'[false]' $'[7, 8]' $'[false]' 7 $'[false]'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 2 2 3 3 6 -- 2 $'false' 2 3 $'"four"' $'"sevefour"' 3 $'5.5' 6 $'"seven"' $'"8"' $'9.0' $'"8"'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 1 -8 4 31 0 -- 1 -8 $'[2, 3]' 4 $'[5]' $'[7, "8r"]' $'[]' $'[7, "8r"]' $'{}' 31 0 $'"9"'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 1 -- 1 $'"2"' $'{"six": -1}' $'{"three": 3}' $'[1, 2, 3]' $'"8seven"' $'[4, 5, 4]' $'{"six": -1}' $'{"six": -1}'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 1 4 4 1 -- 1 $'[2, 3]' 4 $'[5]' $'[false, false, false, false, false, false, false, true]' 4 $'[7, "8"]' $'"9"' $'{}' 1
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 10 9 10 -- 10 $'[]' $'[5]' $'[9]' 9 $'[]' $'[9]' $'[false, false, false, true, true, true, false]' 10 $'[9]' $'[9]'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 1 4 8 4 -- 1 $'"33"' 4 $'5.6' $'[]' $'{}' 8 4
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 1 2 4 1 -- 1 2 $'"3"' 4 $'4.38335732992138' $'[]' $'{}' 1
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 0 2 3 6 -- 0 2 3 $'"four"' $'-64.85350532834121' $'5.5' 6 $'"r7"' $'"8"' $'9.0'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 1 8 9 9 -- 1 $'[]' 8 $'[]' $'[7, 8]' 9 9 $'[]' $'[]' $'[7, 8]' $'[]'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 6 7 -- 6 $'[7, 8, 8]' $'[]' $'[]' $'[7, 8, 8]' 7 $'[]'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 1 -- 1 $'[2, "3"]' $'[4]' $'[5, 6, 5]' $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 9 -- $'[]' $'[]' $'[5]' $'[true, true, true, true, false, true, true, true, true]' $'[3, -82, 4, -7, -85]' $'[7, 8]' 9 $'[5]' $'[33]' $'[5]' $'[5]' $'[]' $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 8 -- $'[6, 5, 5, 5]' 8 $'[6, 5, 5, 5]' $'[6, 5, 5, 5]' $'[6, 5, 5, 5]'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 1 2 4 1 -- 1 2 $'"3"' 4 $'5.6' $'{}' 1 $'5.6'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 9 -- $'[33, 4, 4]' $'[8, 5, 8, 7, 6, 6]' $'[8, 5, 8, 7, 6, 6]' $'[7, 8]' 9 $'[33, 4, 4]' $'[8, 5, 8, 7, 6, 6]'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 1 9 -- 1 $'[2, "3"]' $'[4]' $'[5, 6]' $'[7, 8]' 9 $'[5, 6]' $'[5, 6]' $'[5, 6]'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 1 9 1 -- 1 $'[2, "3"]' $'[4]' $'[5, 8, -6, 6, 5, 6]' $'[5, 8, -6, 6, 5, 6]' $'[7, 8]' 9 1
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 -- $'[1, "2"]' $'[5, "six"]' $'[]' $'["seven", "8"]'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 2 4 6 -- 2 4 $'"foneour"' $'5.5' 6 $'"seven"' $'"8"' $'9.0'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 10 9 9 -- 10 $'[]' $'[5]' $'[9]' 9 $'[]' $'[9]' $'[false, true, false, true, true, true, false]' 9 $'[9]'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 1 9 9 -- 1 $'[4]' $'[5]' 9 9
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 1 9 1 -- 1 $'[3, 2, "3"]' $'[4]' $'[6, 8, 6, 5, 6]' $'[3, 2, "3"]' $'[6, 8, 6, 5, 6]' $'[7, 8]' 9 1 $'[4]'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 9 9 -- $'[]' $'[]' $'[6]' $'[7, 8]' 9 $'[7, 8]' 9
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 10 9 10 -- 10 $'[]' $'[5]' $'[9]' 9 $'[true, false, false, 2.160209422392441, "OCEUXUKZO", false, 49, true]' $'[9]' $'[false, false, false, true, true, true, false]' 10 $'[9]' $'[9]'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 2 1 -- $'[5, 8, -62, 6]' 2 $'[2, "3"]' $'[4]' $'[5, 8, -62, 6]' $'[5, 8, -62, 6]' $'[7, 8]' 1 $'[5, 8, -62, 6]' $'[5, 8, -62, 6]' $'[5, 8, -62, 6]'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 8 -- $'[4]' 8
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 1 -- 1 $'"2"' $'{"six": -1}' $'{"three": 3}' $'[1, 2, 3]' $'"8seven"' $'[4, 5, 4]' $'"n8seven"' $'{"six": -1}' $'{"six": -1}'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 1 9 1 -- 1 $'[2, "3"]' $'[6, 8, 6, 5, 6]' $'[6, 8, 6, 5, 6]' $'[6, 8, 6, 5, 6]' $'[7, 8]' 9 1 $'[4]'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 1 9 -- $'[]' 1 $'[3, 8, 4]' $'[3, 8, 4]' $'[]' $'[3, 8, 4]' $'[7, 8]' 9
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 1 9 9 -- 1 $'[2, "3"]' $'[8]' $'[-8, 5, 6, -8]' $'[7, 8]' $'[-8, 5, 6, -8]' 9 9
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 0 2 3 6 -- 0 2 3 $'"four"' $'5.5' 6 $'"seven"' $'"8"' $'9.0' $'"four8"'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 5 -7 0 -- $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'[]' $'[]' $'[4]' $'{}' $'{"a": 1, "b": 2}' $'[4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 5 -7 0 -- $'true' $'false' $'null' $'1.3' 5 $'null' -7 0 $'"a"' $'"b"' $'[]' $'[78.78537654009631]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]' $'null' $'[3, 4]' $'[78.78537654009631]' $'false' $'"a"'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 4 -7 0 -- $'false' $'false' $'null' $'1.3' 4 $'["7"]' -7 0 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'["7"]'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 -- $'[1, "2"]' $'["3", "33", 4]' $'[5]' $'[]' $'["seven", "8"]'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 1 9 -- 1 $'[4]' $'[5]' $'[7, -85, 8, 8]' 9 $'[7, -85, 8, 8]'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 6 7 -- 6 $'[7, 8, 8]' $'[]' $'[]' $'[7, 8, 8]' 7 $'[]' $'[]'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 1 4 1 -- 1 $'[2, 3]' 4 $'[5, 6]' $'[]' $'[7, "8"]' $'{}' $'"9"' 1
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 9 -- $'[33, 4, 4]' $'[8, 5, 8, 7, 6, 6]' $'[8, 5, 8, 7, 6, 6]' $'[7, 8]' 9 $'[33, 4, 4]' $'[8, 5, 8, 7, 6, 6]' $'[8, 5, 8, 7, 6, 6]'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 -7 0 -- $'false' $'false' $'null' $'1.3' -7 0 $'"b"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 9 1 -- $'[2, "3"]' $'[4]' $'[5, 8, 6, 5, 6]' $'[5, 8, 6, 5, 6]' $'[7, 8]' 9 1
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 1 2 3 6 -- 1 2 3 $'"four"' $'5.5' 6 $'"seven"' $'"8"' $'9.0' $'"four"'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 5 -7 0 -- $'false' $'true' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 1 -8 4 31 0 -- 1 -8 4 $'[7, "8r"]' $'[]' $'[7, "8r"]' $'{}' 31 0 $'"9"'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 9 1 -- $'[2, "3"]' $'[8, 5, 8, 7, 6, 6]' $'[4, 4]' $'[8, 5, 8, 7, 6, 6]' $'[8, 5, 8, 7, 6, 6]' $'[7, 8]' 9 1 $'[8, 5, 8, 7, 6, 6]'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 8 31 9 -- $'[]' $'[]' 8 $'[5]' $'[8, 7, 8]' $'[8, 7, 8]' 31 9 $'[]'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 2 1 -- $'[5, 8, 1, 6]' 2 $'[2, "3"]' $'[4]' $'[5, 8, 1, 6]' $'[7, 8]' 1 $'[5, 8, 1, 6]' $'[5, 8, 1, 6]' $'[5, 8, 1, 6]'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 1 7 -- 1 $'[4]' $'[33]' $'[-34, 7, 8]' 7 $'[33]'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 1 33 4 1 -- 1 33 $'[2, 4, 3]' 4 $'[]' $'[7, "8"]' $'"9"' $'"9"' $'{}' 1
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 1 -- 1 $'{"three": 3}' $'[4, 5, 5]' $'[1, 31, 2, 3, 1]' $'[1, 31, 2, 3, 1]' $'[4, 5, 5]' $'{}'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 1 9 1 1 5 5 -- 1 $'[2, "3"]' $'[4, 4]' $'[5, 6, 6]' $'[7, 8]' 9 1 1 5 5
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 98 1 2 4 6 -- 98 1 2 4 $'"four"' $'5.5' 6 $'"33"' $'"8"'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 1 9 -- $'[7, -1, 2]' 1 $'[2, "3"]' $'[4]' $'[5, 6]' $'[7, -1, 2]' $'[7, -1, 2]' 9
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 1 4 -- 1 $'[2, 3]' 4 $'[5, 6]' $'[]' $'[7, "8"]' $'{}' $'"9"' $'[5, 6]' $'[]'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 1 1 4 1 -- 1 $'"33"' $'5.6' $'[]' $'{}' 1 4 1
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 4 4 -- 4 $'[2, 3]' 4 $'[5]' $'[]' $'[7, "8"]' $'{}' $'"9"'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 1 7 -- 1 $'[2, "3"]' $'"4"' $'["5", 6]' 7 $'[2, "3"]' $'"4"' $'[2, "3"]'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 1 4 4 -- $'"33"' $'5.6' $'[]' $'{}' 1 4 4
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 7 -- $'["5", 6]' 7 $'[2, "3"]' $'[2, "3"]'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 1 9 -- 1 $'[2, "3", 2]' $'[7, 8, 7]' $'[4]' $'[5, 6]' $'[7, 8, 7]' 9
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 5 -7 0 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'"bb"' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 0 1 -- $'[5, 8, 1, 6]' 0 $'[2, "3"]' $'[4]' $'[5, 8, 1, 6]' $'[7, 8]' 1 $'[4]'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 5 -7 0 5 -- $'false' $'false' $'null' $'1.3' 5 $'[5, "7"]' -7 0 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, "7"]' $'[5, "7"]' 5
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 1 10 9 -- 1 10 $'[2, "3"]' $'[-82, 6]' $'[5, 6]' $'[-82, 6]' $'[7, 2]' $'[7, 2]' 9
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 1 9 -- 1 $'["3"]' $'[4]' $'[7, 5, 6]' $'[7, 8]' 9 $'[7, 5, 6]' $'[7, 5, 6]'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 3 0 2 3 6 3 -- 3 0 2 3 $'"four"' $'5.5' 6 $'"seven"' $'9.0' $'"four"' 3
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 1 8 9 10 -- 1 $'[]' 8 $'[]' $'[7, 8]' 9 10 $'[]' $'[]' $'[7, 8]' $'[]'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 1 2 4 1 -- 1 2 4 $'5.6' $'[]' $'{"64": true, "-39": false, "-34": false, "7": true, "-75": false, "10": true, "-46": true}' 1
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 1 2 4 6 -- 1 2 4 $'"four"' $'5.5' 6 $'"b"' $'9.0'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 9 9 -- $'[]' $'[]' $'[5]' $'[true, true, true, true, false, true, true, true, true]' $'[7, 8, 8]' 9 9 $'[5]' $'[7, 8, 8]' $'[5]' $'[]'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 1 9 -- 1 $'[2, "3", 2]' $'[88, 89]' $'[5, 6]' $'[7, 8]' $'[88, 89]' $'[88, 89]' 9 $'[2, "3", 2]'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 8 -1 -- $'[]' $'[]' 8 $'[5]' $'[8, 7, 8]' $'[8, 7, 8]' -1 $'[]'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 5 -7 0 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'[]' $'[]' $'[4]' $'{}' $'{"a": 1, "b": 2}' $'[4]' $'[5, 6, "7"]' $'[4]'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 1 10 9 10 -- 1 $'[4]' $'[5]' 10 9 $'[5]' 10
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 0 2 3 6 -- 0 2 3 $'5.5' 6 $'"seven"' $'"8"' $'9.0' $'"four"'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 9 -- $'[]' $'[]' $'[5, 5]' $'[true, true, true, true, false, true, true, true, true]' $'[3, -82, 4, -7, -85]' $'[7, 8]' 9 $'[5, 5]' $'[5, 5]' $'[5, 5]' $'[5, 5]' $'[]'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 1 9 -- 1 $'[2, "3"]' $'[4]' $'[5, 6]' $'[7, 8]' 9 $'[5, 6]' $'[5, 6]' $'[5, 6]' $'[5, 6]'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 9 -- $'[4]' $'[5]' $'[7, 8]' 9 $'[4]' $'[4]' $'[7, 8]' $'[4]' $'[5]'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 1 9 1 -- 1 $'[2, "3"]' $'[4]' $'[6, 8, 6, 4, 6]' $'[6, 8, 6, 4, 6]' $'[7, 8]' 9 1 $'[4]'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 5 -7 0 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'[]' $'[]' $'[4]' $'{}' $'{"a": 1, "b": 2, "2": -85}' $'[4]' $'[5, 6, "7"]' $'[4]'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 0 2 3 6 -- 0 2 3 $'"foneour"' $'5.5' 6 $'"seven"' $'10.26739187055086' $'"8"' $'9.0'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 1 8 9 9 1 -- $'[true, true, false, false]' 1 $'[]' 8 $'[5]' $'[7, 8]' 9 9 $'["", false]' $'[7, 8]' 1 $'[]'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 -- $'[6, 5]'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 5 -7 0 -7 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'"bb"' $'[5, 6, "7"]' -7
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 1 9 -- 1 $'[2, "3"]' $'[5, 6]' $'[7, 8]' 9 $'[2, "3"]'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 91 9 1 -- $'[2, "3"]' $'[8, 5, 8, 7, 6, 6]' $'[4, 4]' $'[8, 5, 8, 7, 6, 6]' 91 $'[8, 5, 8, 7, 6, 6]' $'[7, 8]' 9 1 $'[8, 5, 8, 7, 6, 6]'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 1 -8 4 31 0 -- 1 -8 4 $'[7, "8r"]' $'[]' $'[7, "8r"]' $'{}' 31 0 $'"9"' $'[7, "8r"]'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 10 9 9 9 -- 10 $'[]' $'[["gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"], false, true, 9.0, false, ["gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"]]' $'[]' $'[9]' 9 9 $'[]' $'[9]' $'[["gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"], false, true, 9.0, false, ["gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"]]' 9 $'[9]'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 8 8 -- $'[]' 8 8
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 2 1 5 -- 2 1 $'"one"' $'[1, 2, 3]' $'{"six": 6}' 5 $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 1 -- 1 $'{"three": 3}' $'[4, 5, 5]' $'[1, 31, 2, 3, 1]' $'[1, 31, 2, 3, 1]' $'[4, 5, 5]' $'{}' $'{}'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 8 -- $'[4]' $'[5]' $'[7, 8]' 8
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 1 8 8 9 9 -- 1 $'[]' $'[]' 8 8 $'[5]' 9 9 $'["", false]' $'[7, 8]' $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 1 4 4 1 -- 1 $'[2, 3]' 4 $'[]' $'[false, false, false, false, false, false, false, true]' 4 $'[7, "8"]' $'""' $'{}' 1
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 6 1 7 7 -- 6 1 $'[]' $'[]' $'[7, 8, 6, 8]' $'[7, 8, 6, 8]' 7 $'[]' 7
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 1 8 8 49 9 -- 1 $'[]' $'[]' 8 8 49 9 $'["", false]' $'[7, 8]' $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 5 -7 0 -46 -- $'false' $'false' $'null' $'1.3' 5 -7 0 $'null' $'"a"' $'"b"' $'[]' $'[]' $'{}' -46 $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 1 9 1 9 -- 1 $'[2, "3"]' $'[4, 4]' $'[5, 6, 6]' 9 1 9
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 10 10 -- 10 $'[]' $'[5]' $'[1, 9]' $'[true, false, false, 2.160209422392441, "OCEUXUKZO", false, 49, true]' $'[1, 9]' $'[false, false, false, true, true, true, false]' 10 $'[1, 9]' $'[1, 9]'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 1 2 10 4 6 -- 1 2 10 4 $'5.5' 6 $'"b"' $'9.0'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 1 8 9 9 -- 1 $'[]' $'[]' 8 $'[5]' $'[7, 8]' 9 9 $'["", false]'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 5 -34 1 -- $'true' $'false' $'null' $'1.3' 5 -34 1 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]' $'false'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 5 -7 0 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'"bb"' $'[5, 6, "7"]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 1 9 -- $'[]' 1 $'[3, 8, 4]' $'[3, 8, 4]' $'[]' $'[3, 8, 4]' $'[7, 8]' 9 $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 5 -7 0 6 -- $'true' $'false' $'null' $'1.3' 5 $'null' -7 0 6 $'"a"' $'"b"' $'[]' $'[78.78537654009631]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4, 4]' $'[5, 6, "7"]' $'null' $'[3, 4, 4]' $'[78.78537654009631]' $'false' $'"a"'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 2 1 5 -- 2 1 $'"one"' $'[1, 2, 3]' $'{"six": 6}' 5 $'{"six": 6}' $'[1, 2, 3]'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 1 9 1 1 9 -- 1 $'[2, "3"]' $'[4, 4]' $'[7, 5, 6, 6]' $'[7, 5, 6, 6]' $'[7, 8]' 9 1 1 9 $'[7, 5, 6, 6]'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 9 -- $'[2, "8", "3"]' $'[8]' $'[5, 6]' $'[7, 8]' 9 $'[2, "8", "3"]' $'[2, "8", "3"]'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 1 4 -- 1 4 $'[5, 6]' $'[]' $'[7, "8"]' $'{}' $'"9"' $'[5, 6]' $'[]'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 9 -- $'[33, 4, 4]' $'[8, 5, 33, 8, 7, 6, 6]' $'[8, 5, 33, 8, 7, 6, 6]' $'[8, 5, 33, 8, 7, 6, 6]' $'[7, 8]' 9 $'[33, 4, 4]' $'[8, 5, 33, 8, 7, 6, 6]'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 1 9 1 -- 1 $'[2, "3"]' $'[5]' $'[5, 8, 6, 6]' $'[7, 8]' 9 1
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 -- $'[2, "3", 2]'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 4 4 -- 4 $'[2, 3]' 4 $'[5]' $'[]' $'[7, "8"]' $'{}' $'"9"' $'[]'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 2 2 3 3 6 -- $'"8seven"' 2 $'false' 2 3 $'"four"' 3 $'5.5' 6 $'"seven"' $'"8"' $'5.6' $'"8"'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 5 -7 1 -- $'true' $'false' $'null' $'1.3' 5 -7 1 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'[3, 4]' $'null' $'[5, 6, "7"]' $'[]'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 88 9 9 -- $'[]' 88 $'[]' $'[5]' $'[true, true, true, true, false, true, true, true, true]' $'[8, 8]' 9 9 $'[5]' $'[8, 8]' $'[8, 8]' $'[5]' $'[]'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 2 2 3 3 6 -- 2 $'false' 2 3 $'"four"' $'"sevefour"' 3 $'5.5' 6 $'false' $'"seven"' $'"8"' $'9.0' $'"8"'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 1 9 -- 1 $'[4]' $'[5, 5]' $'[7, 8]' 9 $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 10 9 9 9 9 -- 10 $'[]' $'[["gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"], false, true, 9.0, false, ["gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"]]' $'[5]' $'[9]' 9 9 $'[]' $'[9]' 9 $'[9]' 9
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 1 9 -6 1 1 9 -- 1 $'[2, "3"]' $'[4, 4]' $'[5, 6, 6]' $'[7, 8]' 9 -6 1 1 9
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 9 -- $'[]' $'[]' $'[5]' $'[true, true, true, true, false, true, true, true, true]' $'[7, 7, 8]' 9 $'[5]' $'[7, 7, 8]' $'[5]'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 5 8 -- $'[4]' 5 8 $'[4]'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 1 8 9 9 -- 1 $'[]' $'[]' 8 $'[5]' $'[7, 8]' 9 9 $'["", false]' $'[7, 8]' $'[7, 8]' $'[]'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 1 8 9 1 9 9 -- 1 $'[]' $'[]' 8 $'[5]' $'[8, 8, 8]' 9 1 9 $'[]' $'[8, 8, 8]' 9
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 9 1 -- $'[2, "3"]' $'[5]' $'[5, 8, 6, 6]' $'[7, 8]' 9 1 $'[2, "3"]' $'[5, 8, 6, 6]'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 2 2 3 3 6 -- $'"8seven"' 2 $'false' 2 3 $'"four"' 3 $'5.5' 6 $'"seve"' $'"8"' $'5.6' $'"8"'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 1 2 4 1 -- 1 2 $'"3"' 4 $'4.38335732992138' $'[]' $'{}' 1 $'4.38335732992138'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 5 -7 0 5 -- $'false' $'false' $'false' $'null' $'1.3' 5 $'[5, "7"]' -7 0 $'"a"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, "7"]' $'[5, "7"]' 5
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 2 1 5 -- 2 1 $'"one"' $'[1, 2, 3]' $'{"six": 6}' 5 $'{"six": 6}' $'"one"'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 1 2 10 4 -- 1 2 10 4 $'"b"' $'9.0'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 1 2 3 6 2 -- 1 2 3 $'"four"' $'5.5' 6 $'"seven"' $'"8"' $'9.0' $'"8"' 2
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 7 -- $'["5", "5"]' $'["5", "5"]' $'["5", "5"]' 7 $'[2, "3"]'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 -85 -- -85 $'{"three": 3}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 1 10 9 -- 1 10 $'[2, "33", "3"]' $'[-82, 4]' $'[5, 6]' $'[7, 2]' $'[7, 2]' 9
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 9 -- $'[]' $'[]' $'[5]' $'[-14.291974746911734, 78.78537654009631, -64.85350532834121, 9.0, 2.1936660852041427, 4.38335732992138, 10.26739187055086, 46.39190795333232, -64.85350532834121]' $'[true, true, true, true, false, true, true, true, true]' $'[3, -82, 4, -7, -85]' $'[7, 8]' 9 $'[5]' $'[5]' $'[5]' $'[]'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 -- $'[1]' $'["abc", "def"]' $'[1]'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 1 10 9 -- 1 $'[5, 5]' 10 9 $'[5, 5]'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 1 0 8 -- 1 $'[4]' 0 $'[5]' $'[7, 8, 7]' $'[7, 8, 7]' 8
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 -- $'[1, "2"]' $'["3", "33", 4]' $'[5]' $'[]' $'["seven", "8"]' $'[5]'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 6 -- $'[2, "gxqoouhnE3"]' 6 $'[2, "gxqoouhnE3"]'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 5 -7 1 -- $'true' $'null' $'1.3' 5 -7 1 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 9 -- $'[]' $'[]' $'[5, 5]' $'[-14.291974746911734, 78.78537654009631, -64.85350532834121, 9.0, 2.1936660852041427, 4.38335732992138, 10.26739187055086, 46.39190795333232, -64.85350532834121]' $'[true, true, true, true, false, true, true, true, true]' $'[3, -82, 4, -7, -85]' $'[7, 8]' 9 $'[5, 5]' $'[5, 5]' $'[5, 5]' $'[]' $'[3, -82, 4, -7, -85]'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 5 -7 1 -- $'true' $'false' $'true' $'null' $'1.3' 5 -7 1 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]' $'false'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 1 1 1 5 5 -- 1 $'[2, "3"]' $'[4, 4]' $'[5, 6, 6]' $'[7, 8]' 1 1 5 5
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 2 6 -- 2 $'"foneour"' $'5.5' 6 $'"seven"' $'"8"' $'9.0'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 10 9 9 9 -- 10 $'[]' $'[5]' $'[9]' 9 9 $'[]' $'[9]' 9 $'[9]' $'[]'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 2 2 -- 2 $'"one"' $'[1, 2, 3]' $'{"six": 6}' 2 $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 1 8 9 9 -- 1 $'[]' 8 $'[5]' $'[8]' 9 9 $'[8]'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 9 -- $'[]' $'[]' $'[5]' $'[true, true, true, true, false, true, true, true, true]' $'[3, -82, 4, -7, -85]' $'[7, 8]' 9 $'[5]' $'[5]' $'[5]' $'[]' $'[]'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 1 5 -- 1 $'"one"' $'[1, 2, 3]' $'{"six": 6}' 5 $'{"six": 6}' $'"one"' $'[1, 2, 3]'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 1 2 4 6 -- 1 2 4 $'"four"' $'5.5' 6 $'"seven"' $'5.47111118517439' $'"8"' $'9.0' $'9.0'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 9 9 -- $'[]' $'[]' $'[5]' $'[true, true, true, true, false, true, true, true, true]' $'[7, 8]' 9 9 $'[5]' $'[5]' $'[true, true, true, true, false, true, true, true, true]'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 1 4 1 4 4 4 4 4 -- 1 $'"33"' 4 $'5.6' $'[]' $'{}' 1 4 4 4 4 4
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 1 -- $'[8]' 1 $'[2, "3"]' $'[4]' $'[5, 6]' $'[8]'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 5 0 5 -- $'false' $'false' $'null' $'1.3' 5 $'[5, "7"]' 0 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, "7"]' $'[5, "7"]' 5
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 1 -- 1 $'{"three": 3}' $'[5, 4, 5, 5]' $'[32, 1, 31, 2, 3, 1]' $'[5, 4, 5, 5]' $'[32, 1, 31, 2, 3, 1]' $'[5, 4, 5, 5]' $'{}'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 1 -- 1 $'[2, "3", 2]' $'[88, 89]' $'[5, 7, 6]' $'[7, 88, 8]' $'[88, 89]' $'[88, 89]' $'[5, 7, 6]' $'[2, "3", 2]'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 1 2 4 0 1 -- 1 2 $'"3"' 4 0 $'[]' $'{}' 1
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 1 4 1 4 -- 1 $'[2, 3]' 4 $'[5]' $'[]' $'[7, "8"]' $'"9"' $'{}' 1 4
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 -- $'[1, "2"]' $'["3", [4, "5"]]' $'[]' $'[1, "2"]'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 5 -7 0 -- $'false' $'false' $'null' $'1.3' 5 $'[5, "7"]' -7 0 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 2, "b": 2, "aa": 3}' $'[3, 4]' $'[5, "7"]'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 10 8 9 9 51 9 9 -- 10 $'[]' $'[["gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"], false, true, 9.0, false]' 8 $'[-12.150421779464011, 26.154702412083537, 5.6]' $'[5]' $'[9]' 9 9 51 $'[]' $'[9]' 9 $'[9]' 9
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 1 4 7 1 -- 1 $'[2, 4, 3]' 4 $'[5]' $'[]' $'[7, "8", 7]' $'"9"' 7 $'"9"' $'{}' 1
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 1 4 1 -- 1 4 $'[5, 6]' $'[]' $'[7, "8"]' $'"9"' 1
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 1 2 3 6 3 -- 1 2 3 $'"four"' $'5.5' 6 $'"seven"' $'"8"' $'9.0' $'"four"' $'9.0' 3
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 9 -- $'[]' $'[]' $'[6]' $'[true, true, true, true, false, true, true, true, true]' $'[3, -82, 4, -7, -85]' $'[7, 8]' $'[6]' 9 $'[6]' $'[6]' $'[6]' $'[]'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 5 -7 0 -- $'true' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'"bb"' $'[5, 6, "7"]' $'[5, 6, "7"]' $'[]'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 1 4 1 -- 1 $'[2, 4, 3]' 4 $'[5]' $'[]' $'[7, "8"]' $'"9"' $'"9"' $'{"5.992347830691955": "cLcCOaRd"}' 1
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 2 -1 1 -- $'[5, 8, 1, 6, 8]' 2 -1 $'[2, "3"]' $'[4]' $'[5, 8, 1, 6, 8]' $'[5, 8, 1, 6, 8]' $'[7, 8]' 1 $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 -- $'["3", "33", 4]' $'[5, "six"]' $'["8", "seven", "8"]' $'["8", "seven", "8"]'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 1 -- 1 $'[4]' $'[5]'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 1 2 4 1 4 -- 1 2 4 $'5.6' $'[]' $'{"64": true, "-39": false, "-34": false, "7": true, "-75": false, "10": true, "-46": true}' 1 4
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 1 10 9 -- 1 $'[2]' 10 $'[2, "3"]' $'[-82, 6]' $'[-82, 6]' $'[2]' $'[2]' 9
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 9 -- $'[]' $'[]' $'[5, 5]' $'[-14.291974746911734, 78.78537654009631, -64.85350532834121, 9.0, 2.1936660852041427, 4.38335732992138, 10.26739187055086, 46.39190795333232, -64.85350532834121]' $'[true, true, true, true, false, true, true, true, true]' $'[3, -82, 4, -7, -85]' $'[7, 8]' 9 $'[5, 5]' $'[5, 5]' $'[5, 5]' $'[]' $'[3, -82, 4, -7, -85]' $'[5, 5]'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 1 4 -82 1 -- 1 4 $'[5, 6]' $'[]' $'[7, "8"]' $'"9"' -82 1
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 1 10 9 9 -- 1 $'[5, 5]' 10 9 $'[5, 5]' 9
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 1 9 -- $'[5, 6]' 1 $'[2, "3"]' $'[4]' $'[5, 6]' $'[7, 8]' 9 $'[5, 6]' $'[5, 6]' $'[5, 6]' $'[5, 6]'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 -- $'[1, "2"]' $'[]' $'["seven", "8"]'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 1 4 1 -- 1 $'[2, 3]' 4 $'[5]' 1 $'[7, "8"]' $'{}' $'"9rHiG"' $'"9"' $'[5]'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 1 9 1 -- 1 $'[2, "cLcCOaRd"]' $'[8, 5, -82, 6, 6]' $'[4]' $'[8, 5, -82, 6, 6]' $'[8, 5, -82, 6, 6]' $'[7, 8]' 9 $'[2, "cLcCOaRd"]' 1
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 1 9 1 -- 1 $'[2, "3"]' $'[4]' $'[5, 6]' $'[7, 8]' 9 $'[5, 6]' $'[5, 6]' $'[5, 6]' 1
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 10 9 9 -- 10 $'[]' $'[5]' $'[9, 9]' 9 $'[]' $'[9, 9]' $'[false, false, false, true, true, true, false]' 9 $'[9, 9]'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 10 10 9 10 -- 10 $'[2, "33sixx", "3"]' 10 $'[2, "33sixx", "3"]' $'[-82, 4]' $'[5, 6]' $'[7, 2]' $'[7, 2]' 9 10
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 7 7 -- $'["5"]' $'["5"]' 7 $'[2, "3"]' 7
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 9 -- $'[]' $'[]' $'[true, true, true, true, false, true, true, true, true, true]' $'[6]' $'[true, true, true, true, false, true, true, true, true, true]' $'[7, 8]' 9 $'[6]' $'[true, true, true, true, false, true, true, true, true, true]'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 1 -- 1 $'[5, 5, 5]' $'{"three": 3}' $'[5, 5, 5]' $'{"-87.67350452877344": false, "26.154702412083537": true, "10.26739187055086": false}' $'[32, 1, 31, 2, 3, 1]' $'[5, 5, 5]' $'[32, 1, 31, 2, 3, 1]' $'[5, 5, 5]' $'{}'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 1 8 9 9 1 -- $'[true, true, false, false]' 1 $'[]' 8 $'[5]' $'[7, 8]' 9 9 $'["", false]' $'[7, 8]' 1
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 1 1 4 1 -- 1 1 $'"3"' 4 $'4.38335732992138' $'[]' $'{}' 1 $'4.38335732992138'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 1 9 -- $'[7, 8, 7, 8]' 1 $'[2, "3"]' $'[4]' $'[7, 8, 7, 8]' 9 $'[7, 8, 7, 8]' $'[5, 6]' $'[2, "3"]'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 5 -7 0 -- $'false' $'false' $'null' $'1.3' 5 $'[5, "7"]' -7 0 $'"a"' $'"b"' $'[]' $'[]' $'{"82": "JEXjp", "89": "33sixx", "52": "rHiG", "37": "seven", "81": "a", "-17": "yPnTiQSee", "9": "EM", "46": "gxqoouhnE", "-8": "AFlfnbQj", "58": ""}' $'{}' $'{"a": 2, "b": 2, "aa": 3}' $'[3, 4]' $'[5, "7"]'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 1 7 7 -- 1 $'[2, "3"]' $'"44"' $'["5", 6]' 7 7
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 -- $'["3", 4]' $'["sixx", 5, "six"]' $'[]' $'["sixx", 5, "six"]' $'["seven", "8"]'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 2 1 -- $'"oe"' 2 1 $'"one"' $'[1, 3]' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 1 10 -- 1 $'[2, "3"]' $'[4]' $'[5, 6]' $'[7, 8]' 10 $'[5, 6]'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 1 -- 1 $'[2, "3"]' $'[46]' $'[5, 6, 5]' $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 0 2 3 6 -- 0 2 3 $'"four"' $'-56.438301600649005' $'5.5' 6 $'"8"' $'9.0'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 5 -7 1 -- $'true' $'false' $'null' $'1.3' 5 -7 $'false' 1 $'"33"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 9 -- $'[4]' $'[5, 5]' $'[7, 8]' 9 $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 9 1 -- $'[2, "3"]' $'[4]' $'[5, 8, 6, 5, 6]' $'[5, 8, 6, 5, 6]' $'[7, 8]' 9 1 $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 1 9 -- 1 $'[2, "3", 2]' $'[88, -46]' $'[5, 6]' $'[7, 8]' $'[88, -46]' $'[88, -46]' 9 $'[2, "3", 2]'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 1 4 1 -- 1 $'[2, 4, 3, 3]' 4 $'[5]' $'[]' $'[7, "8"]' $'"9"' $'"9"' $'{"5.992347830691955": "cLcCOaRd", "-12.150421779464011": "cLRcCOaRd"}' 1 $'[]'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 10 8 9 9 6 9 9 -- 10 $'[]' $'[["gKLFhi", "3", "rHiG", "three", "7", "KGNzr", "four"], false, true, 9.0, false]' 8 $'[-12.150421779464011, 26.154702412083537, 5.6]' $'[5]' $'[9]' 9 9 6 $'[]' $'[9]' 9 $'[9]' 9 $'[-12.150421779464011, 26.154702412083537, 5.6]'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 -7 0 6 -- $'true' $'false' $'null' $'1.3' $'null' -7 0 6 $'"a"' $'"b"' $'[]' $'[78.78537654009631]' $'["AfNJ", "N", "VAsp", "XpdkWQlEq", "yPnTiQSeeb", "T", "voJZE", "a", "yPnTiQSeeb", "chs"]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4, 4]' $'[5, 6, "7"]' $'null' $'[78.78537654009631]' $'false' $'"a"'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 9 -- $'[]' $'[]' $'[5]' $'[true, true, true, true, false, true, true, true, true]' $'[7, 7, 8]' 9 $'[5]' $'[7, 7, 8]' $'[5]' $'[5]'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 -75 0 0 1 1 -- $'[5, 8, 1, 6]' -75 0 $'[2, "3"]' $'[4]' $'[5, 8, 1, 6]' $'[5, 8, 1, 6]' $'[7, 8]' 0 1 1 $'[5, 8, 1, 6]'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 5 -7 0 5 -7 -- $'false' $'false' $'false' $'null' $'1.3' 5 $'[5, "7"]' -7 0 $'"a"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, "7"]' $'[5, "7"]' 5 -7
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 -- $'["3", "33", 4]' $'[5]' $'[]' $'["seven", "8"]'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 -- $'["2"]' $'["abc", "def"]' $'["2"]'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 7 7 -- $'[2, "3"]' 7 $'[2, "3"]' 7
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 2 3 6 -- 2 3 $'5.5' 6 $'"seven"' $'9.0' $'"four"'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 1 4 -17 -- 1 $'[2, 3]' 4 $'[8, -34]' $'[5]' $'[]' -17 $'[7, "8"]' $'{}' $'"9rHiG"' $'"9"'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 -- $'true' $'false' $'true' $'true' $'true' $'false' $'false'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 7 -- $'["5", "5"]' $'["5", "5"]' $'["5", "5"]' 7 $'[2, "3", "3"]'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 -- $'["3", 4]' $'["XpdkWQlEq", 5, "six"]' $'[]' $'["XpdkWQlEq", 5, "six"]' $'["XpdkWQlEq", 5, "six"]' $'["seven", "8"]'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 1 1 -- 1 $'["33", 2, "3"]' $'"4"' $'["33", 2, "3"]' $'"five"' $'["5", 6]' $'["33", 2, "3"]' 1
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 1 8 9 9 -- 1 $'[]' $'[]' 8 $'[5, 5]' $'[8]' 9 9 $'[]' $'[8]'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 4 8 4 -- $'"33"' 4 $'5.6' $'[]' $'{}' $'"yPnTiQSee"' 8 4
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 3 0 2 3 6 3 6 -- 3 0 2 3 $'"four"' $'5.5' 6 $'"seven"' $'"four"' 3 6
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 2 1 4 1 -- 2 1 $'[2, 3]' 4 $'[-17, 5]' 1 $'[7, "8"]' $'{}' $'"9rHiG"' $'"9"' $'[-17, 5]'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 1 1 9 -- 1 $'[2, "3"]' $'[4, 4]' $'[5, 6, 6]' 1 9
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 1 -6 1 88 9 -- 1 $'[4, 4]' $'[5, 6, 6]' $'[7, 8]' -6 1 88 9
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 -- $'["2"]' $'["3", [4, "5"]]' $'[]' $'["2"]' $'["eightabc", "def"]'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 9 9 -- $'[]' $'[]' $'[5, 5]' $'[true, true, true, true, false, true, true, true, true]' $'[7, 8]' 9 9 $'[5, 5]' $'[5, 5]' $'[5, 5]'
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 1 64 7 -- 1 $'[2, "3"]' $'"4"' $'["5", 6]' 64 $'[2, "3"]' 7
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 -85 1 7 -- -85 $'[7, 8, 8]' 1 $'[]' $'[]' $'[7, 8, 8]' 7 $'[]'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 1 4 1 4 4 4 4 4 -- 1 $'"33"' 4 $'5.6' $'[]' $'{}' 1 4 4 4 4 4 $'[]'
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 8 9 10 -- $'[]' 8 $'[]' $'[7, 8]' 9 10 $'[]' $'[]' $'[]'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 1 9 -- 1 $'[]' $'[4]' $'[7, 5, 6]' $'[]' $'[7, 8]' 9 $'[7, 5, 6]' $'[7, 5, 6]'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 1 -34 -- 1 $'["3"]' $'[4]' $'[7, 5, 6]' $'[7, 8]' -34 $'[7, 5, 6]' $'[7, 5, 6]'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 6 -- $'"foneour"' $'5.5' 6 $'"seven"' $'"8"' $'9.0' $'9.0'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 -- $'[]' $'["abc", "def"]' $'[]'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 9 -- $'[4]' $'[5]' 9 $'[4]' $'[4]' $'[7, 8]' $'[5]'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 1 9 -- $'[7, 8, 7, 8]' 1 $'[2, "3"]' $'[4]' $'[7, 8, 7, 8]' 9 $'[7, 8, 7, 8]' $'[5, 6]' $'[2, "3"]' $'[7, 8, 7, 8]'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 1 9 9 9 -- 1 $'[4]' 9 $'[]' 9 $'[]' 9
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 1 2 9 -- 1 $'[2, "3"]' $'[8]' 2 $'[5, 6]' $'[7, 8]' 9
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 2 0 1 -- $'[5, 8, 1, 6]' 2 0 $'[2, "3"]' $'[4]' $'[5, 8, 1, 6]' $'[5, 8, 1, 6]' $'[7, 8]' 1 $'[7, 8]' $'[2, "3"]'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 1 1 4 0 1 -- 1 1 $'[2, 3]' 4 $'[5]' 0 $'[]' 1 $'[7, "8"]' $'{}' $'"9rHiG"' $'"9"'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 1 3 3 -- 1 3 3 $'"8"' $'5.5' $'"seven"' $'"8"' $'9.0' $'5.5' $'9.0'
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 -75 0 0 1 1 1 -- $'[5, 8, 1, 6]' -75 0 $'[2, "3"]' $'[4]' $'[5, 8, 1, 6]' $'[5, 8, 1, 6]' $'[7, 8]' 0 1 1 1 $'[5, 8, 1, 6]'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 9 -- $'[4, 4]' $'[5]' $'[7, 8]' 9 $'[4, 4]' $'[4, 4]' $'[7, 8]' $'[4, 4]' $'[5]'
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 1 -- 1 $'[4]' $'[5]' $'[7, 8, 8]' $'[5]'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 1 2 4 1 -- 1 2 $'"3"' 4 $'5.6' $'[]' $'{"-70.36440522028158": "4", "5.5": "JGIGeY"}' 1
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 1 9 1 -- 1 $'[2, "3"]' $'[6, 8, 6, 5, 6, 5]' $'[6, 8, 6, 5, 6, 5]' $'[6, 8, 6, 5, 6, 5]' $'[7, 8]' 9 1
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 88 9 9 9 -- $'[]' 88 $'[]' $'[5]' $'[true, true, true, true, false, true, true, true, true]' $'[8, 8]' 9 9 $'[5]' $'[8, 8]' $'[8, 8]' $'[5]' $'[]' 9
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 1 9 1 -- 1 $'[2, "3"]' $'[8, 5, 8, 6, 6]' $'[4]' $'[8, 5, 8, 6, 6]' $'[8, 5, 8, 6, 6]' $'[7, 8]' 9 1 $'[2, "3"]'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 1 2 4 0 1 -- 1 2 $'"88KGNzr"' 4 0 $'[]' $'{}' 1
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 -- $'["2"]' $'["3", [4, "5"]]' $'["2"]' $'["abc", "de", "def"]'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 1 10 9 1 10 -- $'[4, 4]' 1 $'[4, 4]' $'[5]' 10 9 1 $'[5]' 10
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 9 -- $'[]' $'[]' $'[false, true, true, true, false, true, true, true, true]' $'[7, 8]' $'[false, true, true, true, false, true, true, true, true]' 9 $'[6]' $'[false, true, true, true, false, true, true, true, true]'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 1 8 1 -- 1 $'[4]' $'[7, 8, 8]' 8 1
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 1 -8 4 31 0 -- 1 -8 $'[7, 88, "8r"]' 4 $'[7, 88, "8r"]' $'[]' $'[7, 88, "8r"]' $'{}' 31 0 $'"9"'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 98 2 1 -- $'[5, 8, 1, 6, 5]' 98 2 $'[4]' $'[2, "3"]' $'[4]' $'[5, 8, 1, 6, 5]' $'[5, 8, 1, 6, 5]' $'[7, 8]' 1 $'[5, 8, 1, 6, 5]'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 -- $'[4, "six", 5, "six"]' $'[1, "2"]' $'[4, "six", 5, "six"]' $'[]' $'["3", 4]' $'[4, "six", 5, "six"]' $'[]' $'["seven", "8"]' $'[4, "six", 5, "six"]'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 1 8 1 -- 1 $'[4]' $'[7, 8, 8]' 8 1 $'[4]' $'[4]'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 1 2 3 6 1 -- 1 2 3 $'5.5' 6 $'"seven"' $'"8"' $'9.0' 1
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 1 -1 -- 1 $'[4]' $'[5, 5]' $'[7, 8]' -1 $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 1 4 -17 -- 1 $'[2, 3]' 4 $'[7, "ilLfRiWjv8", "8"]' $'[8, -34]' $'[5]' $'[]' -17 $'[7, "ilLfRiWjv8", "8"]' $'{}' $'"9rHiG"' $'"9"'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 5 -7 0 51 5 -7 -- $'false' $'false' $'false' $'null' $'1.3' 5 $'[5, "7"]' -7 0 $'"a"' 51 $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'{"twPZYf": 78, "oe": -17, "VAsp": 43, "bb": 54, "BuNS": 0, "PjdhPI": -34, "p": -91, "Zineqra": 7}' $'[5, "7"]' $'[5, "7"]' 5 -7
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 1 9 -- 1 $'[2, "3", 2]' $'[88, 89]' $'[5, 6]' $'[7, 8]' $'[88, 89]' $'[88, 89]' 9 $'[2, "3", 2]' $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 -- $'["2"]' $'["2"]' $'["3", [4, "5"]]' $'[]' $'["abc", "def"]' $'["2"]'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 1 4 1 -- 1 $'[2, 4, 3, 3]' 4 $'[5]' $'[]' $'[7, "8"]' $'"9"' $'{"5.992347830691955": "cLcCOaRd", "-12.150421779464011": "cLRcCOaRd"}' 1 $'[]' $'[2, 4, 3, 3]'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 1 -8 37 4 0 -- 1 -8 $'[2, 3]' 37 4 $'[5]' $'[7, "8r"]' $'[]' $'[7, "8r"]' $'{}' 0 $'"9"'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 1 -- 1 $'"2"' $'{"six": -1}' $'{"78.78537654009631": false, "56.1614380073037": false, "-56.438301600649005": false}' $'[1, 2, 3]' $'"rjpWKmrF"' $'[4, 5, 4]' $'{"six": -1}' $'{"six": -1}'
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 1 8 8 49 9 -- 1 $'[]' $'[]' 8 8 49 9 $'["", false]' $'[8]' $'[8]' $'[8]'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 -46 2 1 -- -46 2 1 $'"one"' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 1 -- 1 $'{"three": 3}' $'[4, 5, 5]' $'[1, 31, 2, 3]' $'[4, 5, 5]' $'{}'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 5 -7 0 -8 5 -- $'false' $'false' $'null' $'1.3' 5 $'[5, "7"]' -7 0 $'"a"' $'"b"' $'[-77.73982610929997, 38.97150492748381, 5.5, -60.70727279859112]' $'2.160209422392441' $'[]' $'{}' $'{"a": 1, "b": 3}' -8 $'[3, 4]' $'[5, "7"]' 5
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 2 -1 1 -- $'[8, 1, 6]' 2 -1 $'[2, "3"]' $'[4]' $'[8, 1, 6]' $'[8, 1, 6]' $'[7, 8]' 1 $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 0 2 3 6 -- 0 2 3 $'5.5' 6 $'"seven"' $'"sveven"' $'"88"' $'"four"'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 8 1 -- $'[4]' $'[7, 8, 8]' 8 1
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 8 -- $'[5, 6, 5, 5, 5]' 8 $'[5, 6, 5, 5, 5]' $'[5, 6, 5, 5, 5]' $'[5, 6, 5, 5, 5]'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 5 0 5 -- $'false' $'false' $'null' $'1.3' $'{"-8": -33, "31": 2, "2": -85}' 5 $'[5, "7"]' 0 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, "7"]' $'[5, "7"]' 5
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 8 8 -- $'[4]' $'[5]' $'[7, 8]' 8 8
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 1 8 9 9 10 -- 1 $'[]' 8 $'[]' $'[7, 8]' 9 9 $'[]' $'[]' $'[7, 8]' 10 $'[]'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 9 -- $'[]' $'[]' $'[4]' $'[-14.291974746911734, 78.78537654009631, -64.85350532834121, 9.0, 2.1936660852041427, 4.38335732992138, 10.26739187055086, 46.39190795333232, -64.85350532834121]' $'[true, true, true, true, false, true, true, true, true]' $'[3, -82, 4, -7, -85]' $'[7, 8]' 9 $'[4]' $'[4]' $'[4]' $'[]' $'[]'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 1 -8 4 0 -- 1 -8 $'[2, 3]' 4 $'[5]' $'[7, "8r"]' $'{}' 0 $'"9"'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 1 8 9 9 -- 1 $'[]' $'[]' 8 $'[5]' $'[8]' 9 9 $'[]' $'[8]' $'[8]'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 1 9 -- $'[]' 1 $'[3, 8, 4]' $'[3, 8, 4]' $'[]' $'[3, 8, 4]' $'[7]' 9 $'[7]'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 5 -7 0 -- $'false' $'false' $'null' $'1.3' 5 $'[5, "7"]' -7 0 $'true' $'"a"' $'"b"' $'[]' $'[]' $'{"82": "JEXjp", "89": "33sixx", "52": "rHiG", "37": "seven", "81": "a", "-17": "yPnTiQSee", "9": "EM", "46": "gxqoouhnE", "-8": "AFlfnbQj", "58": ""}' $'{}' $'{"a": 2, "b": 2, "aa": 3}' $'[3, 4]' $'[5, "7"]'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 1 9 1 -- 1 $'[2, "3"]' $'[4]' $'[5, 6, 6]' $'[7, 8]' 9 1 $'[4]' $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 -- $'[1, "2"]' $'["3", "JGIGeY3", "33", 4]' $'[5, "six"]' $'[]' $'["seven", "8"]'
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 1 9 -- $'[]' 1 $'[3, 8, 4]' $'[]' $'[7, 8]' 9 $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 1 -8 4 31 0 4 -- 1 -8 4 $'[7]' $'[7]' $'[]' $'[7]' 31 0 $'"9"' $'[7]' 4
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 5 -7 1 -- $'true' $'false' $'null' $'1.3' 5 -7 1 $'"a"' $'"b"' $'[10, {}, false, 6, -86, 2.1936660852041427, true, "six", "gRH"]' $'[]' $'{}' $'[3, 4]' $'null' $'[5, 6, "7"]' $'[]' $'[]'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 6 2 1 -- 6 2 $'[33, 1, 3]' 1 $'"one"' $'[33, 1, 3]' $'{"six": 6}' $'"one"'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 1 4 4 1 -- 1 $'[2, 3]' 4 $'[5]' $'[]' 4 $'[7, "8"]' $'"two"' $'{}' 1
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 1 2 4 7 -- 1 2 4 $'"four"' $'5.5' 7 $'"8"' $'9.0'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 1 -- $'[8]' 1 $'[2, "3"]' $'[4]' $'[8]' $'[8]'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 1 -8 4 31 0 4 -- 1 -8 4 $'[7]' $'[[-96, -56.012823445328074, "kWifGJ", [true, false, false, true]], "ZAzrtCG", 10.705168450500778]' $'[7]' $'[]' $'[7]' 31 0 $'"9"' $'[7]' 4
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 2 9 -- 2 $'[2, "3", 2]' $'[4]' $'[5, 6]' $'[7, 8]' 9
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 1 8 9 9 -- 1 $'[]' 8 $'[5]' $'[7, 8]' 9 9 $'["", false]' $'[7, 8]' $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 0 89 2 3 6 2 2 -- 0 89 2 3 $'"four"' $'5.5' 6 $'"seven"' $'"8"' $'9.0' 2 2
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 1 2 3 6 3 2 -- 1 2 3 $'"four"' $'5.5' 6 $'"seven"' $'"8"' $'9.0' $'"four"' $'9.0' 3 2
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 1 7 1 -- 1 $'[2, 2, "3"]' $'["5", 6]' 7 $'[2, 2, "3"]' 1
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 -6 5 -7 0 51 5 -7 -- $'false' $'false' -6 $'false' $'null' $'1.3' 5 $'[5, "7"]' -7 0 $'"a"' 51 $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'{"twPZYf": 78, "oe": -17, "VAsp": 43, "bb": 54, "BuNS": 0, "PjdhPI": -34, "p": -91, "Zineqra": 7}' $'[5, "7"]' $'[5, "7"]' 5 -7
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 1 -- $'true' $'false' 1 $'1.0' $'"1"' $'[1]' $'{"1": 1}' $'null'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 -- $'null'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 1 2 3 -- 1 2 3 $'true' $'false'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 0 -- 0 $'0.0' $'"0"' $'false'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 3 3 3 3 3 3 3 3 3 3 -- 3 3 3 3 3 3 3 3 3 3
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 1 2 3 4 5 6 -- 1 2 3 $'null' 4 5 $'null' 6
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 -- $'{}' $'[]' $'""'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 -- $'null' $'true' $'false' $'""' $'{}' $'[]' $'""' $'[]'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 18 15 83 -- $'1.23' $'"1"' 18 15 83
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 601 5 -7 0 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"five": 5, "six": "6"}' $'{"seven": "7", "eight": 8}'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 -- $'[1, "2"]' $'["3", 4]' $'[5, "six"]' $'[]' $'["seven", "8"]' $'[]'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 1 2 4 -- 1 2 $'"3"' 4 $'5.6' $'[]' $'{}' $'true' $'false' $'[]'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 1 -- 1 $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 -- $'{"one": 1, "two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"five": 5, "six": "6"}' $'{"seven": "7", "eight": 8, "ieight": 3}'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 1 9 -- 1 $'[2, "3"]' $'[9, 4]' $'[9, 4]' $'[5, 6]' $'[7, 8]' 9
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 1 -- 1 $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5]'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 2 3 5 -- 2 3 $'"four"' $'5.5' 5 $'"seven"' $'"8"' $'9.0' $'9.0'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 2 3 5 -- 2 3 $'"four"' $'5.5' 5 $'"seven"' $'"8"' $'9.0' $'9.0' $'"four"'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 1 -- 1 $'"2"' $'{}' $'{}' $'[1, 2, 3]' $'[4, 5]'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 0 2 4 -- 0 2 $'"3"' 4 $'5.6' $'[]' $'{}' $'true' $'false'
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 -- $'{"one": 1, "two": "2"}' $'{"three": [3], "9": [3]}' $'{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}' $'{"five": 5, "six": "6"}' $'{"seven": "7", "eight": 8, "ieight": 3}'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 1 -- 1 $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}' $'{}'
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 -- $'{"three": [3, "four"]}' $'{}' $'{"five": 5, "six": "6", "e": 4}' $'{"seven": "7", "eight": 8, "ieight": 3}'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 -- $'{"one": 1, "two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"five": 5, "six": "6"}' $'{"seven": "7", "eight": 8}' $'{}'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 61 7 -- 61 $'[1, "3"]' $'"4"' $'["5", 6]' 7
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 -- $'{"one": 1, "two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"five": 5, "six": "6"}' $'{"five": 5, "six": "6"}'
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 0 2 4 -- 0 2 $'"3"' 4 $'5.6' $'[]' $'{}' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false'
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 5 -7 0 -- $'true' $'false' $'null' $'0.7145384384689315' 5 -7 0 $'"a"' $'"b"' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"seven": "7", "eight": 8}'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 61 7 -- 61 $'["3"]' $'["3"]' $'"4"' $'[6]' 7
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 15 4 -- 15 $'[2, 3]' 4 $'[5, 6]' $'[]' $'[7, "8"]' $'{}' $'"9"'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 -- $'{"one": 1, "two": "2"}' $'{}' $'{"five": 5, "six": "6"}' $'{"seven": "7", "eight": 8}' $'{}'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 5 -7 0 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"bdef"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 -- $'true' $'false' $'true' $'true' $'false' $'true' $'true' $'false' $'true' $'false'
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 1 2 3 6 -- 1 2 3 $'"four"' $'5.5' 6 $'"seven"' $'9.0'
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 1 -- 1 $'{}' $'{"": 8, "HGqT": 8, "vbiLqOQgc": 3, "cusZwMFvpu": 1, "four": 29, "M": 88}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}' $'{}'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 -- $'{"one": 1, "two": "2", "2": 6}' $'{"three": [3, "four"]}' $'{}' $'{"five": 6, "six": "6"}' $'{"seven": "7", "eight": 8}'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 0 2 4 -- 0 2 $'"3"' 4 $'5.6' $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' $'{}' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 5 -7 0 -- $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 1 -- 1 $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}' $'{}' $'"2"'
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 -- $'true' $'false' $'true' $'true' $'true' $'false' $'true' $'true' $'false' $'true' $'false'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 -- $'{"one": 1, "two": "2"}' $'{"seven": "7", "eight": 8}' $'{"three": [3, 1, "ffour"], "5": [3, 1, "ffour"]}' $'{}' $'{"five": 5, "six": "6"}' $'{"seven": "7", "eight": 8}'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 0 -- 0 $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5]'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 -- $'{"three": [3, "four"]}' $'{}' $'{"seven": "7", "eight": 8}' $'{"five": 5, "six": "6"}' $'{"seven": "7", "eight": 8}' $'{"seven": "7", "eight": 8}'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 0 2 4 -- 0 2 $'"3"' 4 $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' $'{}' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"two": "2"}' $'{"five": 5, "six": "6"}' $'{}'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 -- $'{"one": 1, "two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"five": 5}' $'{"five": 5}' $'{"seven": "7", "eight": 8, "ieight": 3}'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 0 2 4 -- 0 2 $'"3"' 4 $'5.6' $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' $'{}' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false' $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 -- $'{"one": 1, "two": "2"}' $'{"seven": "7", "eight": 8}' $'{}' $'{"five": 5, "six": "6"}' $'{"seven": "7", "eight": 8}'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 1 -- 1 $'{"2": "def", "32": "e", "9": "ZFWxOITt", "-77": "KrbucqKYo", "3": "4", "-7": "cwhDbmHbxo", "88": "3", "-39": "b"}' $'[2, 3]' $'[4, 5]' $'{"six": 6}' $'{}'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 -- $'[1, 3]' $'"2"' $'{}' $'[4, 5]'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 0 2 4 -- 0 2 $'"3"' 4 $'5.6' $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' $'{}' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 5 -7 0 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"bdef"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 1 2 4 -- 1 2 $'"3"' 4 $'5.6' $'[]' $'{}' $'true' $'false' $'5.6'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 1 9 -- 1 $'[2, "3"]' $'[5, 6]' $'[7, 8]' 9
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 5 -7 0 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"bdef"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]' $'false'
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 -- $'{"one": 1, "two": "2"}' $'{"three": [3], "9": [3]}' $'{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}' $'{"five": 5, "six": "6", "9": -7}' $'{"seven": "7", "eight": 8, "ieight": 3}'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
  check 650 1 9 -- 1 $'[2, "3"]' $'[9, 4]' $'[9, 4]' $'[5]' $'[5]' $'[7, 8]' 9
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 651 0 -- 0 $'"2"' $'{}' $'[1, 2, 3]' $'[4, -77]'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 0 2 4 61 -- 0 2 $'"3"' 4 $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' 61 $'{}' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 1 2 4 -- 1 2 $'"3"' 4 $'5.6' $'[]' $'{}' $'true' $'true' $'[]'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 5 -7 0 -- $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]' $'{"5.6": 37.306238284726476, "35.50077440707028": 0.7145384384689315, "9.0": 77.33841772040307}' $'null'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 -- $'true' $'false' $'true' $'true' $'false' $'true' $'true' $'false' $'true' $'false' $'false'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 -- $'true' $'true' $'false' $'true' $'true' $'false' $'true' $'true' $'false' $'true' $'false'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 5 -7 0 -- $'true' $'false' $'null' $'0.7145384384689315' 5 -7 0 $'"a"' $'"b"' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[6, "7"]' $'[6, "7"]'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 -- $'{"three": [3]}' $'{}' $'{"seven": "7", "eight": 8}' $'{"five": 5, "six": "6"}' $'{"seven": "7", "eight": 8}' $'{"seven": "7", "eight": 8}'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 2 3 5 -- 2 3 $'"four"' $'5.5' $'8.103551238465293' 5 $'"seven"' $'"8"' $'9.0' $'9.0' $'"four"'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 0 2 4 -- 0 2 $'"3"' 4 $'5.6' $'[]' $'{}' $'true' $'false' $'{}'
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 -- $'{"one": 1, "two": "2"}' $'{"seven": "7", "eight": 8}' $'{"three": [3, 1, "ffour"], "5": [3, 1, "ffour"]}' $'{}' $'{"five": 5, "six": "6"}' $'{"seven": "7", "eight": 8}' $'{"seven": "7", "eight": 8}' $'{"five": 5, "six": "6"}'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 1 7 -- $'["3"]' 1 $'["3"]' $'"cusZwMFvpu"' $'["5", 6]' 7
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 -- $'{"EWGKODI": true, "3": false, "fd": false, "cwhDbmHbxo": false, "pZrsjm": false, "bdef": true}' $'{"one": 1, "two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"five": 5, "six": "6"}' $'{"five": 5, "six": "6"}'
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 2 3 5 5 -- 2 3 $'"four"' $'5.5' 5 $'"seven"' $'"8"' $'9.0' $'9.0' $'"four"' 5
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 -- $'{"one": 1, "two": "2"}' $'{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}' $'{"five": 5, "six": "6", "9": -7}' $'{"seven": "7", "eight": 8, "ieight": 3}'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 2 3 3 -- 2 3 $'"four"' $'5.5' 3 $'"seven"' $'"8"' $'9.0' $'9.0'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 1 -- 1 $'{}' $'{"": 8, "HGqT": 8, "vbiLqOQgc": 3, "cusZwMFvpu": 1, "four": 29, "M": 88}' $'[1, 2, 3]' $'[5]' $'{"six": 6}' $'[5]' $'{}'
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 1 -- 1 $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}' $'{"-43": 81, "20": 9, "2": -45, "-87": true}' $'"2"'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 5 -7 0 -- $'false' $'null' $'1.3' 5 -7 0 $'1.050449309718769' $'"a"' $'"b"' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 0 2 4 61 -- 0 2 $'"3"' 4 $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' 61 $'{"-58": "three"}' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false'
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 -- $'{}' $'{}' $'{"three": [3, "four"]}' $'{"75.06494853429405": true, "5.5": false, "9.0": false, "-8.01599287644595": true, "47.41964484826693": false, "77.33841772040307": true}' $'{}' $'{}' $'{"five": 5, "six": "6"}'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 1 2 3 -- 1 2 3 $'"four"' $'5.5' $'"seven"' $'9.0' $'"four"'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 1 -- 1 $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}' $'[1, 2, 3]'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{"seven": "7"}' $'{}' $'{"five": 5, "six": "6"}' $'{"seven": "7"}'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 0 2 4 61 -- 0 2 $'"3"' 4 $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' 61 $'{"-58": "three"}' $'true' $'false' $'{"-58": "three"}'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{"seven": "7"}' $'{}' $'{"five": 5, "six": "62"}' $'{"seven": "7"}'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{}' $'{}' $'{"five": 5, "six": "62"}' $'{}'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 0 -- 0 $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5, 4]' $'[4, 5, 4]'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 -- $'{"one": 1, "two": "2"}' $'{"seven": "7", "eight": 8, "eighEWGKODIt": 7}' $'{}' $'{"five": 5, "six": "6"}' $'{"seven": "7", "eight": 8, "eighEWGKODIt": 7}' $'{"seven": "7", "eight": 8, "eighEWGKODIt": 7}'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 -- $'{"one": 1, "two": "2"}' $'{}' $'{"five": 5, "six": "7"}' $'{}'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 1 2 4 -77 -- 1 2 $'"3"' 4 $'5.6' -77 $'[]' $'{}' $'true' $'false' $'5.6'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 2 3 5 2 -- 2 3 $'"four"' $'5.5' $'8.103551238465293' 5 $'"seven"' $'"8"' $'9.0' $'9.0' $'"four"' 2
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 -- $'{"one": 1, "two": "2"}' $'{"seven": "7", "eight": 8}' $'{}' $'{"five": "66", "six": "6"}' $'{"seven": "7", "eight": 8}'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 1 -- 1 $'"2"' $'{"35.50077440707028": false, "-15.842422215662566": true, "35.28128866609691": false, "48.26663824348839": false, "37.306238284726476": false, "8.103551238465293": false, "71.56718429097134": false, "5.6": false}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}' $'[1, 2, 3]'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 1 -- 1 $'{}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6, "sthree": 6}' $'{"six": 6, "sthree": 6}' $'{"-43": 81, "20": 9, "2": -45, "-87": true}' $'"2"'
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 1 29 -- 1 $'"2"' 29 $'{"three": 3}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 0 -- 0 $'"2"' $'{}' $'{"5": false}' $'[1, 2, 3]' $'[4, 5]'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 -- $'{"three": [3, "four"]}' $'{}' $'{"seven": "7", "eight": 8}' $'{"five": 5, "six": "6"}' $'{"seven": "7", "eight": 8}' $'{"seven": "7", "eight": 8}' $'{"seven": "7", "eight": 8}'
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 -- $'true' $'false' $'true' $'true' $'false' $'true' $'true' $'false' $'true' $'false' $'true'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 -- $'{"one": 1}' $'{"three": [3], "9": [3]}' $'{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}' $'{"five": 5, "six": "6", "9": -7}' $'{"seven": "7", "ieight": 3}'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 0 -- 0 $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5, 4]' $'[4, 5, 4]' $'"2"'
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 2 3 5 5 5 -- 2 3 $'"four"' $'5.5' 5 $'"seven"' $'9.0' $'9.0' $'"four"' 5 $'5.5' 5
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 -- $'[1, "2"]' $'["3", 4]' $'[5, "six"]' $'[]' $'["seven", "8"]' $'[-84, 49, 4]' $'[]'
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 -- $'{"one": 1, "two": "22"}' $'{"three": [3, "four"]}' $'{}' $'{"five": 5}' $'{"five": 5}' $'{"seven": "7", "eight": 8, "ieight": 3}'
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 -- $'[1, "2"]' $'["3", 4]' $'[5, "six"]' $'[-77, 73, 9, 29]' $'[-84, 49, 4]' $'[]'
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 15 4 -- 15 $'[2, 3]' 4 $'[5, 6]' $'[]' $'[7, "8"]' $'"9"' $'[]' $'[]'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 1 29 -- 1 $'"2"' 29 $'{"three": 3}' $'[4, 5]'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 61 6 -- 61 $'[1, "3"]' $'"4"' $'["5", 6]' 6
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{"seven": "2", "9": "ZFWxOITt"}' $'{}' $'{"five": 5, "six": "6"}' $'{"seven": "2", "9": "ZFWxOITt"}'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
  check 700 1 9 9 -- 1 $'[2, "3"]' $'[9, 4]' $'[9, 4]' $'[5]' $'[5]' $'[7, 8]' 9 9 $'[9, 4]'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 701 -- $'{"one": 1, "two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"five": 5, "six": ""}' $'{"five": 5, "six": ""}' $'{"five": 5, "six": ""}' $'{"one": 1, "two": "2"}'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 0 -- $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5]' $'"wsYK"' 0
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 -- $'{"one": 1, "two": "2"}' $'{"three": [3], "9": [3]}' $'{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}' $'{"five": 5, "six": "6", "9": -7}' $'{"one": 1, "two": "2"}'
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 61 62 7 -- 61 62 $'["3"]' $'["3"]' $'"4"' $'[6]' 7
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 1 29 -- 1 $'"2"' 29 $'{"three": 3}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}' $'[1, 2, 3]'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 -- $'{"one": 1, "two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"five": 5, "six": ""}' $'{"five": 5, "six": ""}' $'{"five": 5, "six": ""}' $'{"one": 1, "two": "2"}' $'{"three": [3, "four"]}'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 0 -- 0 $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5, 4]' $'[4, 5, 4]' $'[1, 2, 3]'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 15 4 -- 15 $'[2, 3]' 4 $'[5, 6]' $'[]' $'[7, "8"]' $'"9"' $'[]' $'[]' $'[]'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 2 3 5 2 -- 2 3 $'"four"' $'8.103551238465293' 5 $'"seven"' $'"8"' $'9.0' $'9.0' $'"four"' 2
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 -- $'{"one": 1, "two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"five": 5, "six": "6"}'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 1 -- 1 $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}' $'{}' $'"2"' $'"2"' $'[1, 2, 3]'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 5 -7 0 0 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"bdef"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "77"]' 0
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 -- $'true' $'false' $'true' $'true' $'true' $'false' $'true' $'false' $'true' $'true'
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 0 2 4 61 29 -- 0 2 $'"3"' 4 $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' 61 $'{}' 29 $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false'
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 1 2 3 88 6 -- 1 2 3 88 $'"four"' $'5.5' 6 $'"seven"' $'"8"' $'9.0'
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 0 2 4 -- 0 2 $'"3"' 4 $'5.6' $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 5.6, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' $'{"cgvOtL": 94, "NK": 38, "": 93, "gRqSI": 4}' $'{}' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false'
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 7 7 -- $'[2, "3"]' 7 $'"KrbucqKYo"' $'["5", 6]' 7
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{"seven": "7"}' $'{}' $'{"five": 5, "six": "6"}'
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 7 7 7 -- $'[2, "3"]' 7 $'"KrbucqKYo"' $'["5", 6]' 7 7
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 15 4 -- 15 $'[2, 3]' 4 $'[5, 6]' $'[]' $'["8"]' $'"9"' $'[]' $'[-52, 39, -77, -85, -31, -73, -27]' $'[]'
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 -- $'[1, "2"]' $'["3", 4]' $'[5, "six"]' $'[]' $'["seven", "8"]' $'[-84, 49, 4]' $'[]' $'[1, "2"]'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 20 1 9 9 -- 20 1 $'[2, "3"]' $'[9, 4]' $'[9, 4]' $'[]' $'[]' $'[7, 8]' 9 9 $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 -- $'true' $'false' $'true' $'true' $'false' $'true' $'false' $'true' $'false' $'false' $'true'
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 0 2 4 61 -- 0 2 $'"3"' 4 $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' 61 $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false'
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 -- $'true' $'false' $'true' $'true' $'true' $'false' $'true' $'false' $'true' $'false' $'true'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{"seven": "7"}' $'{}' $'{"five": 5, "six": "6"}' $'{}'
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 0 4 61 -- 0 $'false' $'"3"' 4 $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' 61 $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 -- $'[1, "2"]' $'["3", 4]' $'[5, "six"]' $'[]'
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 0 -- 0 $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5, 4]' $'[4, 5, 4]' $'[1, 2, 3]' $'[4, 5, 4]'
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"two": "2"}' $'{"five": 5}' $'{}' $'{"five": 5}'
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 -- $'{"one": 1, "two": "2"}' $'{"three": [3], "9": [3]}' $'{"61": "b", "9": "eight", "4": "Vf", "-58": "5", "3": "VcusZwMFvpuf"}' $'{"five": 5, "six": "6"}' $'{"seven": "7", "eight": 8, "ieight": 3}' $'{"five": 5, "six": "6"}'
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 -- $'{"one": 1, "two": "2"}' $'{"seven": "7", "eight": 8, "eighEWGKODIt": 7}' $'{}' $'{"five": 5, "six": "6"}'
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 5 -7 0 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"bdef"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[15, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 5 -6 0 -- $'false' $'null' 5 -6 0 $'"a"' $'"b"' $'{}' $'{"b": 2}' $'[3, 4]' $'[5, 6, "7"]' $'{"5.6": 37.306238284726476, "35.50077440707028": 0.7145384384689315, "9.0": 77.33841772040307}' $'null'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 1 -- 1 $'[5, 6]' $'[]' $'{}' $'"9"'
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 -- $'{"one": 1, "two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"five": 5}' $'{"seven": "7", "eight": 8}' $'{"five": 5}' $'{"seven": "7", "eight": 8}'
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 -- $'[1, "2"]' $'[5, "six"]' $'[-77, 73, 9, 29]' $'[-84, 49, 4]' $'[]'
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 61 7 -- 61 $'[1, "3"]' $'"4"' $'["5", 6]' 7 $'["5", 6]'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{"seven": "7"}' $'{}' $'{"five": 5, "six": "6"}' $'{}' $'{"seven": "7"}'
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 -- $'"2"' $'{}' $'[1, 2, 3, 2]' $'[4, 5]' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 1 9 -- 1 $'[2, "3"]' $'[5, 6]' $'[7, 8]' 9 $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 -- $'{}' $'{"five": 5, "six": "7"}' $'{}'
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 5 -7 0 -- $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'{}' $'{"a": 1, "b": 2}' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 5 -7 0 -- $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'{}' $'{"a": 1, "b": 2}' $'[3, 32, 4]' $'[3, 32, 4]' $'[5, 6, "7"]' $'{"5.6": 37.306238284726476, "35.50077440707028": 0.7145384384689315, "9.0": 77.33841772040307}' $'null'
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 2 3 5 2 -- 2 3 $'"four"' $'5.5' $'8.103551238465293' 5 $'"seven"' $'"8"' $'9.0' $'9.0' $'"four"' 2 $'"four"'
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 -- $'{"one": 1, "two": "2"}' $'{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}' $'{"five": 5, "six": "6"}' $'{"seven": "7", "eight": 8, "ieight": 3}'
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 5 -7 0 -- $'true' $'false' $'null' 5 -7 0 $'"bdef"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"two": "2"}' $'{"five": 5}' $'{}'
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 5 -7 0 0 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"bdef"' $'[]' $'[]' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "77"]' 0
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
  check 750 7 7 -- $'[2, "3"]' 7 $'"cgvOtL"' $'["5", 6]' 7
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 751 1 -- $'{}' 1 $'{}' $'{"": 8, "HGqT": 8, "vbiLqOQgc": 3, "cusZwMFvpu": 1, "four": 29, "M": 88}' $'[1, 2, 3]' $'[4, 5]' $'{}' $'{}'
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 5 -7 0 -- $'false' $'false' $'null' $'0.7145384384689315' 5 -7 0 $'"a"' $'"b"' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[6, "7"]' $'[6, "7"]'
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 5 -7 0 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"bdef"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[64, 31, -57, 6, 20]' $'[15, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 1 2 -- 1 $'[5.6, -91.64995486742458, 36.87380586293398, -39.73466216049497, -97.4543891854423, -34.863898336778206, 77.9888126831583, 1.3]' 2 $'"3"' $'5.6' $'[]' $'{}' $'true' $'true' $'[-63.32672563437423, "one"]' $'[]' $'[]'
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 -- $'{"9": [3]}' $'{"one": 1}' $'{"9": [3]}' $'{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}' $'{"five": 5, "six": "6", "9": -7}' $'{"seven": "7", "ieight": 3}'
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 -- $'[1, "2"]' $'["3", 4]' $'[5, "six"]' $'["seven", "8"]'
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 -1 -- -1 $'"2"' $'{}' $'{"a": 20}' $'[1, 2, 3]' $'[4, 5]'
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 5 -6 0 -- $'false' $'null' 5 -6 0 $'"a"' $'"b"' $'{"59.31892072989703": "vbiLqOQgc", "0.7145384384689315": "cDHYdLb", "18.49102083179814": "VcusZwMFvpuf", "-63.32672563437423": "9"}' $'{"b": 2}' $'[3, 4]' $'[5, 6, "7"]' $'{"5.6": 37.306238284726476, "35.50077440707028": 0.7145384384689315, "9.0": 77.33841772040307}' $'null'
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 -- $'true' $'false' $'true' $'true' $'false' $'true' $'true' $'false' $'true' $'false' $'true' $'true'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 1 2 3 6 3 -- 1 2 3 $'"four"' $'5.5' 6 $'"seven"' $'"8"' $'9.0' 3
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 1 1 -- 1 $'"2"' $'{}' $'{}' $'[1, 2, 3]' $'[4, 5]' 1
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"two": "2"}' $'{"five": 5, "six": "6"}' $'{}' $'{}'
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 -- $'true' $'true' $'true' $'false' $'true' $'true' $'false' $'true' $'false' $'true' $'true'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 -- $'{"one": 1, "two": "2"}' $'{"five": 5, "six": "6", "9": -7, "2": -31}' $'{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}' $'{"five": 5, "six": "6", "9": -7, "2": -31}' $'{"seven": "7", "eight": 8, "ieight": 3}' $'{"five": 5, "six": "6", "9": -7, "2": -31}'
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 1 -- 1 $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5]' $'{}' $'"2"'
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 1 -- 1 $'{"2": "def", "32": "e", "9": "ZFWxOITt", "-77": "KrbucqKYo", "3": "4", "-7": "cwhDbmHbxo", "88": "3", "-39": "b"}' $'[2, 3]' $'{"six": 1}' $'{"six": 1}' $'{}'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 -- $'{"three": [3]}' $'{}' $'{"five": 5, "six": "6", "ffoursix": false}' $'{"five": 5, "six": "6", "ffoursix": false}' $'{"seven": "7", "eight": 8}' $'{"seven": "7", "eight": 8}'
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 -- $'[1, "2"]' $'["3", 4, 4]' $'[5, "six"]' $'["seven", "8"]'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{}' $'{"five": 5, "six": "6"}' $'{}' $'{}' $'{}' $'{}'
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 1 4 -- 1 $'"3"' 4 $'5.6' $'[]' $'{}' $'true' $'false' $'5.6'
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 2 3 4 -- 2 3 $'"four"' $'5.5' $'8.103551238465293' 4 $'"seven"' $'"8"' $'9.0' $'"four"'
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 -1 -57 -- -1 $'"2"' $'{}' $'{"a": 20}' -57 $'[1, 2, 3]' $'[4, 5]'
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 0 -- 0 $'"2"' $'{}' $'[1, 2, 3]' $'[4, -77, -77]' $'[4, -77, -77]'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 -- $'[1, "2"]' $'["3", 4]' $'[5, "six"]' $'[-77, 73, 9, 29]' $'[-84, 49, 4]' $'[]' $'[5, "six"]'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 -- $'[1, "2"]' $'["3", 4]' $'[5, "six"]' $'[]' $'["seven", "8"]' $'["3", 4]' $'[5, "six"]'
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 2 4 29 -- 2 $'"3"' 4 $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' $'{}' 29 $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false' $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' $'false'
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 1 -- 1 $'"five"' $'{}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}' $'{"-43": 81, "20": 9, "2": -45, "-87": true}' $'"2"'
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 -- $'{"one": 1, "two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"five": 5, "six": ""}' $'{"five": 5, "six": ""}' $'{"one": 1, "two": "2"}'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 0 -- 0 $'"2"' $'"22"' $'{}' $'[1, 2, 3]' $'[4, -77, -77]' $'[4, -77, -77]'
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 -- $'[1, 3]' $'"M2"' $'{}' $'[4, 5]'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 15 4 -- 15 4 $'[]' $'[7, "8"]' $'{}' $'"9"'
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 1 2 4 -77 4 -- 1 2 $'"3"' 4 $'5.6' -77 $'[]' $'{}' $'true' $'false' $'5.6' 4
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 0 2 4 -- 0 2 $'"3"' 4 $'5.6' $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' $'{}' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false' $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' $'false'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 -- $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5]' $'"wsYK"'
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 1 -- 1 $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5, 4]' $'[4, 5, 4]'
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"seven": "7", "eight": 8}' $'{}'
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 -- $'{"one": 1, "two": "2"}' $'{"five": 5, "six": "6", "9": -7, "2": -31}' $'{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}' $'{"five": 5, "six": "6", "9": -7, "2": -31}' $'{"seven": "7", "eight": 8, "ieight": 3}' $'{"five": 5, "six": "6", "9": -7, "2": -31}' $'{"one": 1, "two": "2"}'
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{}' $'{}' $'{"five": 5, "six": "62"}' $'{"83.22791903415117": -63.32672563437423, "86.22528389061216": [-26.363205548902727], "18.49102083179814": [], "-51.84107482467499": false, "12.372679952362972": 49}'
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 1 7 -- $'["3"]' 1 $'"cusZwMFvpu"' $'["5", 6]' 7 $'["5", 6]'
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 -- $'true' $'false' $'true' $'true' $'false' $'true' $'false' $'true' $'false' $'false' $'true' $'false'
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 1 -- 1 $'"2"' $'{}' $'{"six": 6}' $'{}' $'"2"'
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 -- $'{"three": [3, "four"]}' $'{}' $'{"seven": "7", "eight": 8, "ieight": 3}'
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 1 7 -- $'["3"]' 1 $'"cusZwMFvpu"' $'["5", 6, "5"]' $'["5", 6, "5"]' 7 $'["5", 6, "5"]'
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 -- $'{"three": [3, "four"]}' $'{}' $'{"seven": "77", "eight": 8}' $'{"five": 5, "six": "6"}' $'{"seven": "77", "eight": 8}' $'{"seven": "77", "eight": 8}'
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 -- $'["3", 4]' $'[5, "six"]' $'[]' $'[-84, -31, 49, 4]' $'[]' $'[1, "2"]'
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 1 -- 1 $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5]' $'"KrbucqKYo2"' $'{}' $'"2"'
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 1 2 -- 1 $'[5.6, -91.64995486742458, 36.87380586293398, -39.73466216049497, -97.4543891854423, -34.863898336778206, 77.9888126831583, 1.3]' 2 $'"3"' $'5.6' $'[]' $'{}' $'true' $'true' $'[-63.32672563437423, "one"]' $'[]'
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 -- $'{"three": [3, "four"]}' $'{}' $'{"five": 5, "six": ""}' $'{"five": 5, "six": ""}' $'{"five": 5, "six": ""}' $'{"one": 1, "two": "2"}'
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 -- $'{"one": 1, "two": "2"}' $'{"three": [2, "four"], "thrree": [2, "four"]}' $'{}' $'{"five": 5, "six": "6"}' $'{"three": [2, "four"], "thrree": [2, "four"]}' $'{"seven": "7", "eight": 8}' $'{}'
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
  check 800 -- $'{"one": 1, "two": "2"}' $'{"seven": "7", "eight": 8}' $'{"three": [3, 1, "ffour"], "5": [3, 1, "ffour"]}' $'{"eighEWGKODIt": 62, "UgeMtOIu": 84, "H": 2, "yuCTQ": -52, "KXZN": 62, "vbiLqOQgc": 6, "SIPe": 73, "a": 21, "7": 17}' $'{}' $'{"five": 5, "six": "6"}' $'{"seven": "7", "eight": 8}'
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 801 -- $'{"three": [3, "four"]}' $'{}' $'{"seven": "77", "eight": -27}' $'{"five": 5, "six": "6"}' $'{"seven": "77", "eight": -27}' $'{"seven": "77", "eight": -27}'
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 2 3 5 5 5 -- 2 3 $'"four"' $'5.5' 5 $'"seven"' $'9.0' $'"four"' 5 $'5.5' 5
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 -- $'{"one": 1, "two": "2"}' $'{"seven": "7", "eight": 7}' $'{}' $'{"five": "66", "six": "6"}' $'{"seven": "7", "eight": 7}' $'{"seven": "7", "eight": 7}' $'{"seven": "7", "eight": 7}'
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 1 2 -- 1 $'"2"' $'{"abc": -27.569606066450092}' $'{"six": 6}' 2 $'"2"'
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 1 2 3 88 6 -- 1 2 3 88 $'"four"' $'5.5' 6 $'"seven"' $'"8"' $'9.0' $'"seven"'
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 -- $'false' $'true' $'false' $'true' $'true' $'false' $'true' $'true' $'false' $'true' $'false' $'true'
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 -- $'{"one": 1, "two": "2"}' $'{"five": 5, "six": "6", "9": -7, "2": -31}' $'{"61": "b", "9": "eight", "4": "Vf", "-58": "5"}' $'{"five": 5, "six": "6", "9": -7, "2": -31}' $'{"seven": "7", "eight": 8, "ieight": 3}' $'{"five": 5, "six": "6", "9": -7, "2": -31}' $'{"one": 1, "two": "2"}' $'{"one": 1, "two": "2"}'
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 2 3 5 -- 2 3 $'"four"' $'9.88644526278784' 5 $'"seven"' $'"8"' $'9.0' $'9.0' $'"four"'
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 -- $'true' $'true' $'true' $'false' $'true' $'true' $'false' $'true' $'false' $'true' $'true' $'true'
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 2 3 5 5 3 -- $'5.6' 2 3 $'"four"' $'5.5' 5 $'"seven"' $'"8"' $'9.0' $'9.0' $'"four"' 5 3
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 -- $'{"one": 1, "two": "2"}' $'{"seven": "7", "eight": 8, "eighEWGKODIt": 7}' $'{}' $'{"five": 5, "six": "6"}' $'{"seven": "7", "eight": 8, "eighEWGKODIt": 7}' $'{"seven": "7", "eight": 8, "eighEWGKODIt": 7}' $'{"five": 5, "six": "6"}'
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 -- $'"2"' $'{}' $'[4, 5, 4]' $'[1, 2, 3, 2]' $'[4, 5, 4]' $'{"six": 6}' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 1 29 1 -- 1 $'"2"' 29 $'{"three": 3}' $'[1, 2, 3]' $'[4, 5]' $'"22"' $'{"six": 6}' 1
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 1 1 -- 1 $'[2, 3]' $'"2"' $'{}' $'{}' $'[2, 3]' $'[4, 5]' 1
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 -- $'"a"' $'{}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}' $'{"-43": 81, "20": 9, "2": -45, "-87": true}' $'"2"' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 -- $'{"one": 1}' $'{"one": 1}' $'{"three": [3, "four"]}' $'{}' $'{"five": 5, "six": "6"}' $'{"five": 5, "six": "6"}'
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 -- $'{}' $'{}' $'{"three": [3, "four"]}' $'{}' $'{}' $'{"five": 5, "six": "62"}' $'{}'
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 0 -- 0 $'"2"' $'"22"' $'{}' $'[1, 2, 2, 3]' $'[1, 2, 2, 3]' $'[4, -77, -77]' $'[4, -77, -77]'
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 -- $'[1, "2"]' $'["3", 4]' $'[5, "six"]' $'[-84, -84, 49, 4]' $'[-77, 73, 9, 29]' $'[-84, -84, 49, 4]' $'[]'
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 1 9 -- 1 $'[2, "3"]' $'[5, 6]' 9 $'[7, 8]'
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 -- $'{}' $'{}' $'{"three": [3, "four"]}' $'{"75.06494853429405": true, "5.5": false, "9.0": false, "-8.01599287644595": true, "47.41964484826693": false, "77.33841772040307": true}' $'{}' $'{}'
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{}' $'{"five": 5, "six": "6"}' $'{}' $'{}' $'{}' $'{}' $'{"three": [3, "four"]}'
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 -- $'[1, "2"]' $'["3", 4]' $'[5, "six"]' $'[]' $'["seven", "8"]' $'[15, 81, false]'
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 -- $'[1, 3]' $'"three"' $'{}' $'[4, 5]'
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 5 -7 0 -- $'true' $'false' $'null' $'0.7145384384689315' 5 -7 0 $'"a"' $'"b"' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[6, "7"]'
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 -- $'[false, "3", 9, 6, true, true, -15.842422215662566, 79]' $'[1, "2"]' $'["3", 4]' $'[5, "six"]' $'[-84, -84, 49, 4]' $'[-77, 73, 9, 29]' $'[-84, -84, 49, 4]' $'[]'
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 -1 -57 -- -1 $'"2"' $'{}' $'{"a": 20}' -57 $'[1, 2, 3]' $'[4, 5]' $'{"a": 20}'
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 -- $'{"one": 1, "two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"five": 5, "six": "6"}' $'{"five": 5, "six": "6"}' $'{"three": [3, "four"]}'
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 20 1 9 9 -- 20 1 $'[2, "3"]' $'[9, 3]' $'[9, 3]' $'[9, 3]' $'[]' $'[]' $'[7, 8, 7]' 9 9 $'[7, 8, 7]'
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 -- $'75.4577532294401'
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 1 1 -- 1 $'[2, "3"]' $'[5, 6]' 1
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 5 -7 0 -- $'false' $'null' $'1.3' 5 -7 0 $'"b"' $'{}' $'{"a": 1, "b": 2}' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 0 2 4 -- 0 2 $'"3"' 4 $'5.6' $'[]' $'{}' $'true' $'false' $'{}' $'[]'
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 1 29 -- 1 $'"2"' 29 $'{"three": 3}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}' $'[1, 2, 3]' $'{"three": 3}'
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 -- $'[1, "2"]' $'["3", 4]' $'[5, "six"]' $'[]' $'["seven", "8"]' $'[1, "2"]'
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 5 -7 0 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"b"' $'[]' $'{}' $'{"a": 1}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 2 3 5 5 -- 2 $'"eighEWGKODIt"' 3 $'"four"' $'5.5' 5 $'35.50077440707028' $'"seven"' $'"8"' $'9.0' $'9.0' $'"four"' 5
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 0 4 61 -- 0 $'"3"' 4 $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' 61 $'{"-58": "three"}' $'true' $'false' $'{"-58": "three"}'
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 1 -- 1 $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5]' $'{}' $'"2"' $'{}' $'"2"' $'[4, 5]'
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 -- $'{"one": 1, "two": "2"}' $'{}' $'{"five": 5, "six": "7"}' $'{"anNy": false, "L": true, "GNjA": false, "six": true, "one": false, "bBHMqFdc": true}' $'{"one": 1, "two": "2"}'
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 1 -- 1 $'[2, 3]' $'{}' $'{}' $'{}'
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 61 7 -- 61 $'[1, "3"]' $'"4"' $'["5", 6, "5"]' 7 $'["5", 6, "5"]'
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 5 -7 0 -7 -- $'true' $'false' $'null' $'0.7145384384689315' 5 $'0.643208239507049' -7 0 $'"a"' $'"b"' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[6, "7"]' $'[6, "7"]' -7
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 0 2 4 -- 0 2 $'"3"' 4 $'5.6' $'{"cgvOtL": 94, "NK": 38, "": 93, "gRqSI": 4}' $'{}' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false'
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 0 -- 0 $'"2"' $'"22"' $'{}' $'[4, -77, -77]' $'[4, -77, -77]'
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 2 3 5 2 -- 2 3 $'"four"' $'5.5' 5 $'"seven"' $'"8"' $'9.0' $'9.0' 2
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 1 7 -- $'["3"]' 1 $'"cusZwMFvpu"' $'["5", 6]' 7 $'["5", 6]' $'["3"]'
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 1 -- 1 $'{"-97.4543891854423": false, "-49.66051645096719": true, "-63.32672563437423": false, "13.184526524844827": true, "90.21171391091707": true, "-21.76423177612179": true}' $'{}' $'{"": 8, "HGqT": 8, "vbiLqOQgc": 3, "cusZwMFvpu": 1, "four": 29, "M": 88}' $'{"six": -6}' $'[1, 2, 3]' $'[5, 4, 5]' $'{"six": -6}' $'[5, 4, 5]' $'{}'
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 2 3 2 -- 2 3 $'"four"' $'8.103551238465293' $'"seven"' $'"8"' $'9.0' $'9.0' $'"four"' 2
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
  check 850 0 2 4 -- 0 2 $'"3"' 4 $'5.6' $'[]' $'4.857451407639946' $'{}' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false'
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 851 -- $'{"one": 1}' $'{"one": 1}' $'{"three": [3, "four"]}' $'{}' $'{"five": 6, "six": ""}' $'{"five": 6, "six": ""}' $'{"five": 6, "six": ""}' $'{"five": 6, "six": ""}' $'{"one": 1}'
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 0 4 61 -- 0 $'false' $'"3"' 4 $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' 61 $'true' $'""' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false'
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 1 2 3 88 6 -- 1 2 3 88 $'5.5' 6 $'"seven"' $'"8"' $'9.0' $'"seven"'
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 5 -7 0 -- $'true' $'false' $'1.3' 5 -7 0 $'"a"' $'"b"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 0 2 4 -- 0 2 $'"3"' 4 $'5.6' $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 5.6, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' $'{"cgvOtL": 94, "NK": 38, "": 93, "gRqSI": 4}' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false'
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 1 1 -- 1 $'"2"' $'{}' $'{}' $'[1, 2, 3]' 1
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 1 2 -- 1 $'[5.6, -91.64995486742458, 36.87380586293398, -39.73466216049497, -97.4543891854423, -34.863898336778206, 77.9888126831583, 1.3]' 2 $'"3"' $'5.6' $'[]' $'{}' $'true' $'true' $'[-63.32672563437423, "one", -63.32672563437423]' $'[]' $'true'
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 7 7 -- $'[2, "3"]' 7 $'"cgvOtL"' $'["5", 6]' 7 $'[2, "3"]'
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 -- $'[1, "2"]' $'["3", 4, 4]' $'[5, "six"]'
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 15 4 -- $'"9ieight"' 15 $'[2, 3]' 4 $'[5, 6]' $'[7, "8", 7]' $'[]' $'[7, "8", 7]' $'{}' $'"9"'
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 1 5 -- 1 $'"2"' 5 $'{"three": 3}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}' $'[1, 2, 3]' $'{"three": 3}'
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 5 -7 0 5 -- $'true' $'false' $'null' $'1.3' 5 -7 0 $'"a"' $'"bdef"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]' 5
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 5 -7 0 -- $'true' $'false' $'null' $'0.7145384384689315' 5 -7 0 $'"a"' $'"b"' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[6, "7"]' $'[]'
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 1 2 -- 1 $'[5.6, -91.64995486742458, 36.87380586293398, -39.73466216049497, -97.4543891854423, -34.863898336778206, 77.9888126831583, 1.3]' 2 $'"3"' $'5.6' $'[]' $'{}' $'true' $'true' $'[-63.32672563437423, "one"]' $'[]' $'[]' $'true'
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 2 3 5 2 -- 2 3 $'"four"' $'8.103551238465293' 5 $'"seven"' $'"8"' $'9.0' $'9.0' $'"four"' 2 $'"four"'
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 1 -- 1 $'"2"' $'{}' $'{"six": 5}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 5}' $'{}' $'"2"'
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 -- $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5]' $'{}' $'"2"' $'"2"'
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 -58 0 2 4 4 -- -58 0 2 $'"3"' 4 $'5.6' $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' $'{}' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'true' 4
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 61 7 -- 61 $'[1, "3"]' $'"4"' $'["5", "piG", 6]' 7
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 4 -7 0 5 -- $'true' $'false' $'null' $'1.3' 4 -7 $'null' 0 $'"a"' $'"bdef"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]' 5
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 -- $'{"61": "b", "9": "ei", "4": "Vf", "-58": "5"}' $'{"three": [3], "9": [3]}' $'{"61": "b", "9": "ei", "4": "Vf", "-58": "5"}' $'{"five": 5, "six": "6", "9": -7}' $'{"seven": "7", "eight": 8, "ieight": 3}'
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 5 -6 0 -- $'false' $'null' 5 -6 0 $'"a"' $'"b"' $'{}' $'"bbdef"' $'{"b": 2}' $'[3, 4]' $'[5, 6, "7"]' $'{"5.6": 37.306238284726476, "35.50077440707028": 0.7145384384689315, "9.0": 77.33841772040307}' $'null'
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 -- $'{"one": 1, "two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"five": 5, "six": "6"}' $'{"three": [3, "four"]}'
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 -- $'[1, "2"]' $'["3", 4]' $'[-27, 5, "six"]' $'[-27, 5, "six"]' $'[]' $'["88", "seven", "8"]' $'[15, 81, false]'
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 -- $'{"one": 1, "two": "2"}' $'{}' $'{"five": 5, "six": "7"}' $'{"anNy": false, "L": true, "GNjA": false, "six": true, "one": false, "bBHMqFdc": true}' $'{"one": 1, "two": "2"}' $'{"one": 1, "two": "2"}'
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 -- $'"2"' $'{}' $'[4, 5, 4]' $'[1, 2, 3, 2]' $'[4, 5, 4]' $'{"six": 6}' $'{"six": 6}' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 1 2 3 6 2 2 -- 1 2 3 $'"four"' $'5.5' 6 $'"seven"' $'"8"' $'9.0' 2 $'5.5' 2
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 5 -7 0 -- $'true' $'false' $'null' 5 -7 0 $'"a"' $'"b"' $'[]' $'{}' $'{"a": 1}' $'[3, 4]' $'[5, 6, "7"]'
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 1 7 -- 1 $'[2, "3"]' $'"ZFWxOITt"' $'["5", 6]' 7
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 1 7 -- $'["3"]' 1 $'"cusZwMFvpu"' $'["5", "5"]' $'["5", "5"]' 7 $'["5", "5"]'
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 1 29 -- 1 29 $'{"three": 3}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}' $'[1, 2, 3]' $'{"three": 3}'
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 1 -- 1 $'"2"' $'{"three": 3}' $'[4, 5]'
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 -- $'"2"' $'{}' $'[4, 5, 4]' $'[1, 2, 3, 2]' $'[1, 2, 3, 2]' $'[4, 5, 4]' $'{"six": 6}' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 0 4 61 -- 0 $'false' $'"3"' 4 $'[79.39385924319336, 49.594049472095335, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' 61 $'[79.39385924319336, 49.594049472095335, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false'
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{}' $'{"-48.36360896397747": 37.306238284726476, "9.0": 0.7145384384689315, "43.68781663560574": 75.06494853429405, "-27.569606066450092": 37.306238284726476}' $'{"five": 5, "six": "6"}' $'{}' $'{}' $'{}' $'{}'
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 0 2 4 61 29 -- 0 2 $'"3"' 4 $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' 61 $'{}' 29 $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true}' $'false'
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 2 3 4 1 -- 2 3 $'"four"' $'5.5' $'8.103551238465293' 4 $'"seven"' 1 $'"8"' $'9.0' $'"four"'
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 2 5 2 -- 2 $'"four"' $'5.5' 5 $'"seven"' $'"8"' $'9.0' $'9.0' 2
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 -- $'[1, "2"]' $'["3", 4, "3"]' $'[5, "six"]' $'[]'
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 -- $'{}' $'{}' $'{"three": [3, "four"]}' $'{"75.06494853429405": true, "5.5": false, "9.0": false, "-8.01599287644595": true, "47.41964484826693": false, "77.33841772040307": true}' $'{}' $'{}' $'{"five": 5, "six": "6"}' $'{"five": 5, "six": "6"}'
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 1 -- 1 $'"2"' $'{}' $'{"-49.66051645096719": -73, "13.184526524844827": -31, "-97.4543891854423": 15, "78.9818831196215": false, "-39.73466216049497": -35, "75.06494853429405": -33, "-13.880147275038041": 53, "97.93873630636239": -36}' $'[4, 5]' $'{}' $'"2"' $'{}'
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 0 -- 0 $'"2"' $'[1, 2, 3]' $'[4, 5]' $'[4, 5]'
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 1 2 2 6 -- 1 2 2 $'"four"' $'5.5' 6 $'"seven"' $'9.0'
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 -- $'{"one": 1, "def": -36}' $'{"one": 1, "def": -36}' $'{"three": [3, "four"]}' $'{}' $'{"one": 1, "def": -36}' $'{"five": 6, "six": ""}' $'{"five": 6, "six": ""}' $'{"five": 6, "six": ""}' $'{"one": 1, "def": -36}'
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 1 29 -- 1 $'"2"' 29 $'{"three": 3}' $'[1, 2, 3]' $'[4, 5]' $'"22"' $'{"six": 39}' $'{"six": 39}'
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 15 4 -- $'"9ieight"' 15 $'[2, 3]' 4 $'[5, 6]' $'[7, "8", 7]' $'[]' $'[7, "8", 7]' $'{}' $'{}'
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 0 2 4 -- 0 2 $'"3"' 4 $'5.6' $'[]' $'true' $'false' $'{}' $'[]'
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 -- $'{"Euq": -51.268307787490144, "gn": 43.68781663560574, "gRqSI": -13.324245400181894, "XgKdCCzUpb": -90.43508845946826, "kZqixRtNtY": -81.52388939145081, "SLGdJC": 5.6, "EnBsDBhyo": -69.12207297923977, "R": -34.863898336778206, "daOoxXE": 18.49102083179814}' $'{"two": "2"}' $'{"three": [3, "four"]}' $'{"seven": "7"}' $'{}' $'{"five": 5, "six": "6"}' $'{"seven": "7"}'
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 0 4 61 -- 0 $'false' 4 $'[79.39385924319336, 49.594049472095335, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' 61 $'[79.39385924319336, 49.594049472095335, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false'
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
  check 900 2 4 -- 2 $'"3"' 4 $'5.6' $'{}' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false'
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 901 0 0 -- 0 $'"2"' $'{}' $'[1, 2, 3]' $'[4, 5, 4]' $'[4, 5, 4]' $'[1, 2, 3]' $'[4, 5, 4]' 0
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 -- $'true' $'true' $'true' $'false' $'true' $'true' $'false' $'true' $'false' $'true' $'true' $'true' $'false'
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 -- $'"2"' $'{}' $'[4, 5, 4]' $'[1, 2, 3, 2]' $'[4, 5, 4]' $'{"six": 6}' $'{"six": 6}' $'{"six": 6}' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 1 -- 1 $'{"2": "def", "32": "e", "9": "ZFWxOITt", "-77": "KrbucqKYo", "3": "4", "-7": "cwhDbmHbxo", "88": "3", "-39": "b"}' $'[2]' $'{"six": 1}' $'[2]' $'{"six": 1}' $'{}'
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 -- $'{"one": 1, "two": "2", "2": 6}' $'{"three": [3, "four"]}' $'{}' $'{"six": "6"}' $'{"six": "6"}' $'{"seven": "7", "eight": 8}' $'{"one": 1, "two": "2", "2": 6}'
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 1 -- 1 $'"2"' $'{}' $'[1, 93, 3]' $'[4, 5]' $'{"six": 6}' $'[1, 93, 3]'
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 -- $'[1, "2"]' $'[5, "six"]' $'[-77, 73, 9, 29]' $'[-84, 49, 4]' $'[]' $'[]'
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 1 2 4 -- 1 2 $'"3"' 4 $'5.6' $'[]' $'{}' $'true' $'false' $'[]' $'[]'
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 1 7 7 -- $'["3"]' 1 $'"cusZwMFvpu"' $'["5", 6, "5"]' $'["5", 6, "5"]' 7 $'["5", 6, "5"]' 7
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 -- $'"2"' $'{}' $'[3, 4, 5, 4, 4]' $'[3, 4, 5, 4, 4]' $'[1, 2, 3, 2]' $'[3, 4, 5, 4, 4]' $'[3, 4, 5, 4, 4]' $'{"six": 6}' $'{"six": 6}' $'{"six": 6}' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 1 2 4 38 4 -- 1 2 $'"3"' 4 $'5.6' 38 $'[]' $'{}' $'true' $'false' $'5.6' 4
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 -- $'{"one": 1}' $'{"one": 1}' $'{"three": [3, "four"]}' $'{}' $'{"five": 6, "six": ""}' $'{"five": 6, "six": ""}' $'{"five": 6, "six": ""}' $'{"five": 6, "six": ""}' $'{"one": 1}' $'{"five": 6, "six": ""}'
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 -- $'{"one": 1, "two": "2"}' $'{"qbgoCBzBK": 99.70129825332367, "": 96.49878140613427, "d": 1.050449309718769, "gtM": 9.435039861338495}' $'{"three": [3, "four"]}' $'{}' $'{}' $'{"seven": "7", "eight": 81}' $'{}' $'{"seven": "7", "eight": 81}'
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 2 4 -- 2 $'"3"' 4 $'5.6' $'[]' $'{}' $'true' $'false' $'[]'
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 1 7 7 -- $'["3"]' 1 $'"cusZwMFvpu"' $'["5", "5"]' 7 $'["5", "5"]' 7
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 -- $'{"three": [3, "four"]}' $'{}' $'{"seven": "77", "eight": 8}' $'{"five": 5}' $'{"seven": "77", "eight": 8}' $'{"seven": "77", "eight": 8}'
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 -- $'{}' $'{}' $'{"three": [3, "four"]}' $'{"75.06494853429405": true, "5.5": true, "9.0": false, "47.41964484826693": false, "77.33841772040307": true}' $'{}' $'{}' $'{"five": 5, "six": "6"}' $'{"75.06494853429405": true, "5.5": true, "9.0": false, "47.41964484826693": false, "77.33841772040307": true}' $'{"five": 5, "six": "6"}'
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 -- $'{"one": 1, "two": "2"}' $'{"three": [2, "four"], "thrree": [2, "four"]}' $'{}' $'{"seven": "ffour7", "eight": 8}' $'{"five": 5, "six": "6"}' $'{"three": [2, "four"], "thrree": [2, "four"]}' $'{"seven": "ffour7", "eight": 8}' $'{}' $'{"three": [2, "four"], "thrree": [2, "four"]}'
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 1 -- 1 $'"2"' $'{}' $'[1, 93, 3]' $'[4, 5]' $'{"six": 6}' $'[1, 93, 3]' $'{"six": 6}'
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 0 2 4 -- 0 2 $'"3"' 4 $'5.6' $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' $'{}' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false' $'true' $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]'
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 -- $'{"-97.4543891854423": false, "-49.66051645096719": true, "-63.32672563437423": false, "13.184526524844827": true, "90.21171391091707": true, "-21.76423177612179": true}' $'{}' $'{"": 8, "HGqT": 8, "vbiLqOQgc": 3, "cusZwMFvpu": 1, "four": 29, "M": 88}' $'{"six": -6}' $'[1, 2, 3]' $'[5, 4, 5, 4]' $'[5, 4, 5, 4]' $'[5, 4, 5, 4]' $'{}'
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 1 5 -- 1 $'"2"' 5 $'{"three": 3}' $'[1, -57, 3]' $'[4, 5]' $'{"six": 6}' $'[1, -57, 3]' $'{"three": 3}'
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 0 -- 0 $'"four"' $'"22"' $'{}' $'[1, 2, 2, 3]' $'[1, 2, 2, 3]' $'[4, -77, -77]' $'[4, -77, -77]'
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 1 7 -- $'["3"]' 1 $'["5", 6]' 7 $'["5", 6]' $'["3"]'
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 -- $'{"EWGKODI": true, "3": false, "fd": false, "cwhDbmHbxo": false, "pZrsjm": false, "bdef": true}' $'{"one": 1, "two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"five": 5, "six": "6"}' $'{"five": 5, "six": "6"}' $'{"five": 5, "six": "6"}'
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 1 2 4 0 -- 1 2 $'"3"' 4 $'5.6' $'[]' $'{}' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false' 0 $'true'
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 -- $'true' $'false' $'true' $'true' $'false' $'true' $'true' $'true' $'true' $'false' $'true'
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 0 2 4 -- $'6.235719294932776' 0 2 $'"3"' 4 $'5.6' $'[]' $'{}' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}'
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 0 2 5 4 2 -- 0 2 5 $'"3"' 4 $'7.9826049819970235' $'[]' $'{}' $'true' $'true' 2
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 1 1 -- 1 $'"2"' $'{}' $'{"six": 5}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 5}' $'{}' $'"2"' 1
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 1 7 -- $'["3", "3"]' $'["3", "3"]' 1 $'[6]' 7 $'[6]'
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 -- $'{"one": 1, "two": "2"}' $'{"seven": "7"}' $'{}' $'{"five": "66", "six": "6"}' $'{"seven": "7"}' $'{"seven": "7"}' $'{"seven": "7"}' $'{"seven": "7"}'
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 -- $'"2"' $'{}' $'[4, 5, 4]' $'[1, 2, 3, 2]' $'[4, 5, 4]' $'{"six": 6}' $'{"six": 6}' $'[1, 2, 3, 2]'
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 4 -7 0 5 5 -- $'true' $'false' $'null' $'1.3' 4 -7 $'null' 0 $'"a"' $'"bdef"' $'[]' $'[]' $'{}' $'{"a": -87, "b": 2}' $'{"a": -87, "b": 2}' $'[3, 4]' $'[5, 6, "7"]' 5 5
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 1 2 3 6 2 2 -- 1 2 3 $'"four"' $'"foufr"' $'5.5' 6 $'"seven"' $'"8"' $'9.0' 2 $'5.5' 2
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 -- $'{"two": "2"}' $'{"seven": "2", "9": "ZFWxOITt", "seveen": "gn"}' $'{"three": [3, "four"]}' $'{"seven": "2", "9": "ZFWxOITt", "seveen": "gn"}' $'{}' $'{"five": 5, "six": "6"}' $'{"seven": "2", "9": "ZFWxOITt", "seveen": "gn"}'
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 -- $'{"one": 1, "two": "2"}' $'{"seven": "7", "eight": 8}' $'{}' $'{"five": "66", "six": "6"}' $'{"seven": "7", "eight": 8}' $'{"five": "66", "six": "6"}'
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 -57 2 4 61 -- -57 2 $'"3"' 4 $'[79.39385924319336, 75.06494853429405, 35.50077440707028, 37.306238284726476, 77.9888126831583, -22.544858750883094, 43.68781663560574]' 61 $'{}' $'true' $'{"9.0": "", "77.9888126831583": "zFA", "96.49878140613427": 15, "1.3": "b", "43.68781663560574": 4, "37.306238284726476": true, "5.6": null}' $'false'
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 0 -- $'"2"' $'{}' $'[1, 2, 3]' $'[3, 5, 4]' $'[3, 5, 4]' $'[1, 2, 3]' $'[3, 5, 4]' 0
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{"five": 5, "six": "62", "NNK": "eight2"}' $'{"seven": "7"}' $'{}' $'{"five": 5, "six": "62", "NNK": "eight2"}' $'{"seven": "7"}'
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 -- $'{"one": 1, "two": "2"}' $'{"seven": "7", "eight": 8, "eighEWGKODIt": 7}' $'{}' $'{"six": "6"}'
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 -- $'{}' $'{"three": [3, "four"]}' $'{}' $'{}' $'{"-15.842422215662566": false, "9.435039861338495": true, "6.733087772135377": true, "-69.12207297923977": false, "-84.39276411726209": false, "-16.267889483115": false, "-99.6018588630581": true, "18.79725092012319": true, "16.32275391068592": true, "-10.758925193989825": false}' $'{"five": 5}' $'{}' $'{"five": 5}'
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 -- $'{"one": 1, "two": "2"}' $'{"three": [3, "four"]}' $'{}' $'{"five": 5, "six": "", "fi": "6666"}' $'{"five": 5, "six": "", "fi": "6666"}' $'{"five": 5, "six": "", "fi": "6666"}' $'{"one": 1, "two": "2"}' $'{"three": [3, "four"]}'
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 -- $'["NKsix", 5, "six"]' $'[1, "2"]' $'["3", 4, 4]' $'["NKsix", 5, "six"]'
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 -- $'{"one": 1, "two": "2"}' $'{"three": [3], "9": [3]}' $'{"61": "b", "9": "eight", "4": "Vf", "-58": "5", "3": "VcusZwMFvpuf"}' $'{"five": -35, "sEWGKODIix": 4}' $'{"seven": "7", "eight": 8, "ieight": 3}' $'{"five": -35, "sEWGKODIix": 4}' $'{"five": -35, "sEWGKODIix": 4}' $'{"five": -35, "sEWGKODIix": 4}'
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 -- $'{"two": "2"}' $'{"three": [3, "four"]}' $'{"seven": "7"}' $'{}' $'{"five": 5, "six": "6"}' $'{"three": [3, "four"]}'
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 -- $'[1, "2"]' $'["3", 4]' $'[5, "six"]' $'[]' $'["seven", "8"]' $'[-84, 49, 4]' $'[]' $'[1, "2"]' $'["seven", "8"]'
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 1 -- 1 $'[1, 2, 0, 3]' $'{}' $'{"": 8, "vbiLqOQgc": 3, "cusZwMFvpu": 1, "four": 29, "M": 88, "cwhDbmHbxo": -36}' $'[1, 2, 0, 3]' $'[4, 5]' $'{"six": 6}' $'{}'
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 1 1 -- 1 $'[2, 3, 3]' $'"2"' $'{}' $'{}' $'[2, 3, 3]' $'[4, 5]' 1
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
  check 950 61 7 -- 61 $'[1, "3"]' $'"4"' $'["NK", 6]' 7 $'["NK", 6]'
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 951 -7 0 5 -- $'true' $'false' $'null' $'1.3' -7 $'null' 0 $'"a"' $'"bdef"' $'[]' $'[]' $'{}' $'{"a": 1, "b": 2}' $'[3, 4]' $'[5, 6, "7"]' 5
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 1 94 -- 1 $'"2"' 94 $'{"three": 3}' $'[1, 2, 3]' $'[4, 5]' $'{"six": 6}' $'[1, 2, 3]' $'{"three": 3}'
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 -- $'{"three": [3, "four"]}' $'{"VvUwelV": true, "Eb": true, "five": false, "R": false, "Quo": false, "SIPe": true, "jCDAG": false, "7": false, "ffour7": false}' $'{"five": 6, "six": "6"}' $'{"seven": "7", "eight": 8}'
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 1 -84 -- 1 $'"2"' -84 $'{}' $'[1, 2, 3]' $'[4, 5]' $'"KrbucqKYo2"' $'{}' $'"2"'
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 -- $'{}' $'{}' $'{"three": [3, "four"]}' $'{"RXB": "three"}' $'{"75.06494853429405": true, "5.5": false, "9.0": false, "-8.01599287644595": true, "47.41964484826693": false, "77.33841772040307": true, "41.03430562738179": false}' $'{}' $'{}'
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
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
echo OK
