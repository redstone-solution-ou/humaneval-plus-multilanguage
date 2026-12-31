module Test

open System
open Solution

let check (c: int) (text: string) (substring: string) (expected: int64) : unit =
    let result = howManyTimes text substring
    if result <> expected then
        failwithf "case %d: howManyTimes %A %A returned %d, expected %d" c text substring result expected

let chunk0000 () =
    check 0 "" "x" 0L
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 "xyxyxyx" "x" 4L
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 "cacacacac" "cac" 4L
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 "john doe" "john" 1L
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 "ababa" "aba" 2L
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 "abcdefg" "efg" 1L
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 "abababab" "aba" 3L
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 "hello world" "o" 2L
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 "aaaabbbbcccc" "bb" 3L
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 "12211221122" "122" 3L
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 "racecar" "car" 1L
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 "mississippi" "ss" 2L
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 "thequickbrownfox" "fox" 1L
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 "fizzbuzz" "zz" 2L
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 "aaaabbbbccccc" "bb" 3L
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 "bbb" "bb" 2L
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 "zz" "bbb" 0L
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 "122" "zz" 0L
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 "bb" "bb" 1L
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 "misracecarsissippi" "ss" 1L
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 "abababab" "fox" 0L
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 "e" "e" 1L
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 "thequickbrownfox" "thequickbrownfox" 1L
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 "bb" "thequickbrownfox" 0L
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 "fizzbuzz" "fizzbuzz" 1L
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 "122" "12mississippi2" 0L
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 "aaacarabbbbcccc" "efg" 0L
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 "hello world" "fox" 0L
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 "ababa" "ababa" 1L
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 "fizzbuzz" "fizzzbuzz" 0L
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 "12mississippi2" "efg" 0L
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 "hello worrld" "ababao" 0L
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 "thebquickbrownfox" "thequickbrownfox" 0L
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 "aaacarabbbbcccc" "aaacabrabbbbcccc" 0L
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 "zz" "ababao" 0L
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 "thequickbrrownfox" "thequickbrrownfox" 1L
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 "hello woorrld" "abaabaaoo" 0L
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 "aaaabbbbcccc" "thequickbrownfox" 0L
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 "abababab" "hello woorrld" 0L
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 "zz" "efhello worrldssg" 0L
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 "fiuzzbuzz" "efg" 0L
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 "aaaabbbcbcccc" "hello woorrld" 0L
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 "bb" "bssb" 0L
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 "zz" "zz" 1L
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 "12hello woorrld" "zz" 0L
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 "bbaaaabbbcbcccc" "bssb" 0L
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 "sss" "sefhello worrldssgs" 0L
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 "fiuzzbuzz" "aaaabbbbccccc" 0L
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 "efg" "hello woorrld" 0L
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 "ababathequickbrownfox" "abaaba" 0L
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 "efgg" "12mtheqabaabaaoouickbrrownfoxississippi2" 0L
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 "bb" "mississippababao" 0L
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 "fizzbuzz" "fizzzbbbzz" 0L
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 "sss" "sfizzzbbbzzss" 0L
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 "ccar" "rccar" 0L
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 "efg" "abaabaabcdefg" 0L
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 "bbaaaabbbcbccc" "bbb" 1L
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 "hello world" "oo" 0L
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 "fizzbuz" "zzz" 0L
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 "aaaabbbcbcccc" "aaaaabbbcbcccc" 0L
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 "hello lwoorrld" "hello lwoorr" 1L
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 "eg" "egccarfiuzzbuzz" 0L
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 "12211221122" "1222" 0L
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 "efg" "efg" 1L
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 "ss" "ssfizzzbbbzzsss" 0L
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 "zz" "zzz" 0L
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 "s1222bssbs" "s1222bssbbs" 0L
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 "12hello woo1rrcarld" "zz" 0L
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 "hello worrlod" "ababao" 0L
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 "sfizabaabazbbbzzss" "sfizabaabazbbbzzsabcdefg" 0L
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 "ezzbuzz" "essfizzzbbbzzssszzbuzz" 0L
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 "zz" "zmississippababaoz" 0L
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 "mississiezzbuzzpi" "ss" 2L
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 "eg" "eg" 1L
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 "abababab" "ab" 4L
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 "12hello woorrld" "zzz" 0L
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 "efgbbaaaabbbcbcccc" "efgbbaaababbbcbcccc" 0L
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 "hello woorrld" "hello worldaaacarabbbbcccc" 0L
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 "aba" "aba" 1L
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 "ef12mtheqabaabaaoouickbrrownfoxississippi2g" "effg" 0L
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 "ezzbuzz" "efg" 0L
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 "cgareg" "careg122" 0L
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 "122bbaaaabbbcbcccc11221122" "1221122112aaaabbbcbcccc2" 0L
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 "sefhello worrldssgs" "aaaaabbbcbcccc" 0L
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 "fiuababathequickbrownfoxzzbuzz" "fiuizzbuzz" 0L
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 "zzz" "z" 3L
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 "fizzbuzz" "effg" 0L
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 "caregsfizabaabazbbbzzss122" "cggareg" 0L
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 "fiuzzbuzz" "egfg" 0L
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 "hellol lwoorr" "hellol lw" 1L
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 "12mtheqabaabaaoouickbrrownfoxississippi2" "efgg" 0L
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 "12hello whello lwoorroorrld" "zabababab" 0L
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 "zz" "zzzz" 0L
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 "hello lwoorr" "zz" 0L
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 "efg" "effizzbuzzfg" 0L
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 "efg" "egfg" 0L
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 "zef12mtheqabaabaaoouickbrrownfoxississippi2gz" "zz" 0L
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 "hello woorrld" "whello woorrld" 0L
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 "thequickbrownfox" "thequickbrownracecarfox" 0L
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 "bb" "thequickbrownracecarfoxbbb" 0L
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 "fiessfizzzbbbzzssszzbuzzuababathequickbrownfoxzzbuzz" "fiuizzbuzz" 0L
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 "bbaaaabbbcb12hello whello lwoorroorrldcccc" "bssb" 0L
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 "therbquickbrownfox" "thequickbrownfox" 0L
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 "bbaaaabbbcbccc" "oo" 0L
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 "aaaaabbbbaaaa" "aaa" 5L
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 "abcdefghijklmnopqrstuvwxyzabc" "abc" 2L
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 "Lorem ipsum dolor sit amet, consectetur adipiscing elit." "ipsum" 1L
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 "The quick brown fox jumps over the lazy dog." "the" 1L
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 "aaaaaaaabaaaaaaa" "ba" 1L
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 "banana" "ana" 2L
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 "cacccccac" "cac" 2L
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 "fofofofofofofof" "of" 7L
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 "racecarapenapapayapineapple" "ap" 5L
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB" "AAAAAAA" 44L
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 "dog." "ap" 0L
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 "aaabrownaaaa" "aaaaabbbbaaaa" 0L
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 "The quicfoxk brown fox jumps over the lazy dog." "the" 1L
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 "The quick brown fox jumps over the lazy dog." "foipsumx" 0L
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 ".dogfox." "dogfox." 1L
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 "Lorem ipsum dolor sit amet, consetctetur adipiscing elit." "ipsum" 1L
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 "ba" "aaaaadogfox.aa" 0L
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 "quickraceacarapenapapayapineapple" "quickracecarapenapapayapineapple" 0L
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 "AAAAAAA" "ap" 0L
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 "The quick brown fox jumps over the lazy dog." "aaaaofabbbbtheaaaa" 0L
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 "the" "the" 1L
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 "The quick brown fox jumps over the lazy dog." "aaaaofabbbbtheaelit.aaa" 0L
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 "aaaaaaaabaaaabrownaaaaaaaaaa" "ba" 1L
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 "abc" "abc" 1L
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 "quicfox" "ba" 0L
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 "sit" "sit" 1L
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 "The quick brown fox jumps over the lazy dog." "The quick brown fox jumps over the lazy dog." 1L
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 "gg." "dog." 0L
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 "cac" "cac" 1L
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 "quickraceacarapenapapayapineapple" "quickraceacarapenapapayapineapple" 1L
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 "amlazyet," "ba" 0L
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 "cacccccac" "cacc" 1L
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 ".dogfox." "quickcfoxk" 0L
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" 1L
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 "quicfoxcacccccac" "quicfoxcacccccac" 1L
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 "aaabrownaaaa" "over" 0L
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 "The quicfoxk brown fox jumps over the lazy dog." "cacccccac" 0L
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 "cacccccac" "The quick brown fox jumps over the lazy dog." 0L
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 "cacccccaac" "cac" 1L
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" "quickraceacarapenapapayapineapple" 0L
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 "the" "The quick brown fox jumps over the lazy dog." 0L
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 "The quicfoxk brown fox jumps over the lazy dog." "The quick brown fox jumps over the  lazy dog." 0L
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 "AAAAAAA" "foipsuconsecteturmx" 0L
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 "AAAAA" "abc" 0L
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" "tAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" 0L
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 "ataaaaaaaabaaaabrownaaaaaaaaaa" "thequickracecarapenapapayapineapple" 0L
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 "AAAAA" "elit." 0L
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 "taaaaofabbbbtheaelit.aaahe" "The quick brown fox jumps over the lazy dog." 0L
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 "The quick brown fox jumps over the  lazy dog." "brown" 1L
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 "baccac" "cacccccac" 0L
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 "ccccacc" "cacc" 1L
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 "cacccccaac" "quickraecarapenapapayapineapple" 0L
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 "taaaaofabbe" "ccccacc" 0L
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 "amet," "cac" 0L
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 "consectetur" "ataaaaaaaabaaaabrownaaaaaaaaaa" 0L
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 "taaaaofabbbbtheaelitaaaaofabbbbtheaaaa.abrownaahe" "taaaaofabbbbtheaelit.abrownaahe" 0L
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 "ap" "of" 0L
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 "quicaccfox" "ba" 0L
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 "The quicfoxk brown fox jumps over the lazy dog." "cacccccacipsum" 0L
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 "quickraceacarapenapapayapineapple" "eapple" 1L
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 "Lorem ipsum dolor sit amet, consetctetur adipiscing elit." "ielit.psum" 0L
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 "aaabrownaaaa" "aaabrownaaaa" 1L
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 "aaaaadogfox.aa" "ccccacc" 0L
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 "consectetur" "consectetur" 1L
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 "over" "over" 1L
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 ".dogfox" "dogfdox." 0L
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 "abcdefghijklmnopqrstuvwxyzabc" "quickraceacarapenapapayapineapple" 0L
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 "foipsumx" "foipsumx" 1L
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 "aaaaaaaabaaaabrownaaaaaaaaaa" "aaaaaaaabaaaabrownaaaaaaaaaa" 1L
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 "ipsum" "ipsum" 1L
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 "consectetur" "consecur" 0L
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 "foipsumx" "cacccccaac" 0L
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 "aaaaathequickracecarapenapapayapineapplerownaaaaaaaaaa" "ba" 0L
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 "b" "b" 1L
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 "sit" "foipsuconsecteturmx" 0L
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 "aaAAAAAaaaaaabaaaabrownaaaaaaaaaa" "ba" 1L
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 "foipsuconsecteturmx" "foipsuconsecteturmx" 1L
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 "aaAAAAAaaaaaabaaLorem ipsum dolor sit amet, consectetur adipiscing elit.aaaaaaaa" "ba" 1L
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 "eapple" "ap" 1L
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" "AAAAAAA" 44L
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 "bThe quick brown fox jumps over the lazycacccccacipsum dog.a" "bThe quick brown fox jumps over the lazy dog.a" 0L
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 "c" "cac" 0L
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 "amlazyet," "amlazyet," 1L
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 "bThe quick brown fox jumps over the lazy dog.a" "banana" 0L
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 "consectetur" "quickraceacarapenapapayapineapple" 0L
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 "cacccccac" "cacbaaaaofabbbbtheaelit.aaaa" 0L
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 "aaaaaaaabaaaaaaa" "jumps" 0L
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 "ccccacc" "ccccacc" 1L
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 "Lorem ipsum dolor sit amt, consectetur adipiscing elit." "ipsum" 1L
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 "quicfoxcaccccccac" "quicfoxcacccccac" 0L
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 "abcdefghijklmnopqrstuvwxsityzabc" "abc" 2L
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 "bb" "bba" 0L
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" "cac" 0L
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 "AAAAA" "AAAAAAAA" 0L
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 "banana" ".dogfox." 0L
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 "quicaccfox" "quicaccfox" 1L
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 "abcdefghijklmnopqrstuvwxsvityzabct" "abcdefghijklmnopqrstuvwxsityzabct" 0L
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 "foipsumx" "abcdefghijklmnopqrstuvwxyzabc" 0L
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 "AAA" "ipsum" 0L
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 "cacccccac" "caac" 0L
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 "bbb" "bbbb" 0L
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 "Lorem ipsum dolor sit amt, consectetur adipiscing elit." "cacccccaac" 0L
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 "taaaaofabcacccccacipsumbbbtheaelit.aaahe" "The quick brown fox jumps over the lazy dog." 0L
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 "Lorem ipsum dolor sit amet, consetctetur adipiscing elit." "The quick brown fox jumps over the lazy dog." 0L
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB" "quickraceacarapenapapayapineapple" 0L
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB" "abcdefghijklmnopqrstuvwxsvityzabct" 0L
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 "aaabbaaabbbbaaaa" "aaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa" 0L
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 "laz" "lazy" 0L
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 "caac" "cacccccac" 0L
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 "foipsuconsequickcfoxkurmx" "AAAAAAA" 0L
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 "bana" "thequickracecarapenapapayapineapple" 0L
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 "ipoversum" "aaaaadogfox.aa" 0L
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 "foipsuconsequickcfoxkurmx" "foipsuconsecteturmx" 0L
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" "amt," 0L
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 "aaaaadogfLoremox.aa" "ccccacc" 0L
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 "quicfoxcacccccacc" "quicfoxcacccccacc" 1L
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 "The quicfoxk brown fox jumps over the lazy dog." "quicaccfox" 0L
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 "thequickracecarapenapapayapineapple" "aaaaabbbbaaaa" 0L
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 "over" "aaaaabbbbaaaa" 0L
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 "b" "cac" 0L
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 "eapple" ".dogfox." 0L
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 "consecur" "aaAAAAAaaaaaabaaaabrownaaaaaaaAaaa" 0L
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 "quickraceacarapenapapayapineapple" "eaAAApple" 0L
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 "bba" "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" 0L
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 "aaaaathequickracecarapenapapayapineapplerownaaaaaaaaaa" "bbaba" 0L
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 "aap" "ap" 1L
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 "abcdefghijklmnopqrstuvwxsityzabc" "The" 0L
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 "amlazyet," "amlazyety," 0L
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 "ccccacc" "cacac" 0L
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 "banaipsum" "thequickracecarapenapapayapineapple" 0L
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 "ccaccccccac" "caccccccac" 1L
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 "bana" "cquicfoxkacc" 0L
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 "ovlazycacccccacipsumer" "over" 0L
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 "bLorem ipsum dolor sit amet, consetctetur adipiscing elit.a" "ba" 0L
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 "cacccccac" "aaaaabbbbaaaa" 0L
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 "bb" "cac" 0L
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 "aaaaadogfox.aa" "aaaaadogfox.aa" 1L
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 "foipsumx" "abcdefghijklmnopqovlazycacccccacipsumerrstuvwxyzabc" 0L
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 "bbaccac" "cacccccac" 0L
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 "ataaaaaaaabaaaabrownaaaaaaaaaa" "aaabrownaaaa" 1L
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 "cacbaaaaofabbbbtheaelit.aaaa" "cacccccacipsum" 0L
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 "fofofofofofofofaaabrownaaaa" "oof" 0L
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 "amlazyety," "amlazyety," 1L
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 "taaaaofabbbbtheaelit.aaahbThee" "taaaaofabbbbtheaelit.aaahe" 0L
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 "amet," "AAAAA" 0L
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 "over" "dog." 0L
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 "aaAAAAAaaaaaabaaLorem" "quicfox" 0L
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 "oveamt," "dog." 0L
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 "tAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" "cacccccac" 0L
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 "tAAAAAAAAAAAbanaAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" "quickraceacarapenapapayapineapple" 0L
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 "ovlazycacccccacipsumer" "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB" 0L
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 "cacbaaaaofabbbbtheaelit.aaaa" "aap" 0L
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 "The quick brown fox jumps over the lazy dog." "sit" 0L
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 "consectetur" "bLorem ipsum dolor sit amet, consetctetur adipiscing elit.aconsecur" 0L
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 "dog." "dog." 1L
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 "aaaamt," "amt," 1L
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 "cacbaaaaofabbbbtheaelit.aaaa" "cacbaaaaofabbbbtheaelit.aaaa" 1L
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 "AAAAAAA" "AAAAAAA" 1L
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 "bb" "sit" 0L
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 "tAAAAAAAAAAAAAAAAAAAAAAAAAAadipiscingAAAAAAAAAAAAAAAAAAAAAAAABhe" "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" 0L
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 "qLoremuicaccfox" "ba" 0L
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 "taaaaofabbe" "celit.acccacc" 0L
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 "baccac" "ccacccccac" 0L
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 "aaaamt," "cacccccacamt," 0L
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 "cacccccac" "cacccccac" 1L
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 "caac" "caac" 1L
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 "ap" "quick" 0L
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 "quicaccfox" "aa" 0L
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 "Lorem ipsum dolor sit amet, consetctetur adipiscilng elit." "Lorem ipsum dolor sit amet, consetctetur adipiscilng elit." 1L
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 "thequickracecarapenapapayaquicfoxcacccccaccpineapple" "thequickracecaraaaapenapapayaquicfoxcacccccaccpineapple" 0L
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 "dogovlazycacccccacipstAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABheumer." "over" 0L
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 "abcdefghijklmnopqrstuvwxyzabc" "oever" 0L
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 ".dogfox." "quicfoxcacccccacc" 0L
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 "AAAAA" "ba" 0L
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 "banana" "bbaba" 0L
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 "fofofofofofofofaaabroaaAAAAAaaaaaabaaaabrownaaaaaaaaaaaaaa" "oof" 0L
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 "consectetur" "The" 0L
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 "AAA" "cac" 0L
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 "dog.a" "epjs" 0L
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 "ipoccccaccversum" "aaaaadogfox.aa" 0L
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 "aap" "cacbaaaaofabbbbtheaelibLoremaaaa" 0L
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 "ataaaaaaaabaaaabrownaaaaaaaaaa" "The quicfoxk brown fox jumps over the lazy dog." 0L
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 "amt," "sit" 0L
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 ".dogfox" "dogfox." 0L
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 "Lorem ipsum dolor sit amet, consetctetur adipiscing eliot." "ipsum" 1L
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 "cac" "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" 0L
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 "taaaaofabbbbtheaelit.aaahbThee" "quickraceacarapenapapayapineapple" 0L
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 "AAAAAAA" "AAAAAA" 2L
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 "elit.a" "foipsuconsequickcfoxquicfoxcaccccccackurmx" 0L
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 "consecteur" "ataaLorem ipsum dolor sit amet, consetctetur adipiscing elit.aaaaaabaaaabrownaaaaaaaaaa" 0L
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 "cquicfoxkacc" "quick" 0L
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 "AAAAAA" "AAAAAAAA" 0L
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 "AAA" "bbelit.a" 0L
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 "Lorem ipsum dolor sit amet, consetctetur aditamet,piscing elit." "quicaccfoxsit amet, consetctetur adiamet,piscing elit." 0L
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 "The quicfoxk brown fobbaccacx jumps over the lazy dog." "The quick brown fox jumps over the  lazy dog." 0L
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 "aaaaabbbbaaaa" "aaaaabbbbaaaa" 1L
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 "fofoothequickracecarapenapapayapineapplefoofof" "of" 3L
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 "The quicfoxamlazyet,k brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumups over the lazy dog." "The quicfoxk brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumps over azy dog." 0L
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 "foipsuconsecteturmx" "foataaLorem ipsum dolor sit amet, consetctetur adipiscing elit.aaaaaabaaaabrownaaaaaaaaaaipsuconsecteturmx" 0L
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 "quicfoxcacccccac" "cacccccac" 1L
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 "cac" "cafoipsuconsecteturmxc" 0L
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 "foipsumx" "abcdefghijklmnopqrstuvwxsvityzabct" 0L
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 "the" "AAAAAA" 0L
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 "tAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" "aaaaabbbbaaaa" 0L
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 "ba" "ba" 1L
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 "cacccccacamt," "Lorem ipsum dolor sit amet, consetctetur adipiscing elit." 0L
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 "quicfoxcacccccacc" "quicfThe quicfoxk brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumps over azy dog.oxcacccccacc" 0L
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 "cacccccaac" "cacc" 1L
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 "quicaccfox" "elit.a" 0L
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 "bba" "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" 0L
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 "consectetur" "consuecur" 0L
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 "ccccacc" "fofofofofofofof" 0L
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 "dogovlazycacccccacipstAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABheumer." "fofofofofofofofaaabroaaAAAAAaaaaaabaaaabrownaaaaaaaaaaaaaa" 0L
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 "etaaaaofabbe" "taaaaofabbe" 1L
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 "anab" "ana" 1L
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 "boverb" "sit" 0L
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 "ovlazycacccccer" "over" 0L
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 "fobccacx" "aaAAAAAaaaaaabaaaabrownaaaaaaaAaaa" 0L
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 "gg." "dodg." 0L
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 "aquicaccfoxsit amet, consetctetur adiamet,piscing elit.et," "amet," 2L
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 "quickcfoxk" "qLoremuicaccfox" 0L
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 "taaaaobfabbbbtheaelit.aaahe" "TThe quick brown fox jumps over the lazy dog.he quick brown fox jumps over the lazy dog." 0L
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 "Lorem ipsum odolor sit amet, consetctetur adipiscing elit." "Lorem ipsum dolor sit amet, consetctetur adipiscing elit." 0L
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 "Thconsecteture" "The" 0L
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 "bba" "aaaaathequickracecarapenapapayapineapplerownaaaaaaaaaa" 0L
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 "AAA" "ap" 0L
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 "Lorem ipsum dolor sit amet, consectetur adipiscing elit." "ipsu" 1L
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 "quicfoxacccccac" "quicfoxcacccccac" 0L
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 "aaabrownaaaaa" "over" 0L
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 "aaAAAAAaaaaaabaaaabrownaaaaaaaaaa" "foataaLorem" 0L
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 "cccacc" "cccquicfoxcacccccaccacc" 0L
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 "aaabbThe quicfoxamlazyet,k brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumups over the lazy dog.aabbbbaaaa" "ccacccccac" 0L
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 "caccccc" "cacc" 1L
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 "AAAAAAA" "aap" 0L
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 "cafkoipsuconsequickcfoxkurmxcac" "cafoipsuconsequickcfoxkurmxcac" 0L
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 "quickcfoxk" "quickcfoxk" 1L
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 "aaaamt," "aaaamt," 1L
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 "dodg." "abc" 0L
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 "AA" "Lorem ipsum dolor sit amet, consetctetur adipiscilng elit." 0L
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 "abc" "ab" 1L
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 "aaaaababbbaaaa" "aaa" 5L
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 "abcdefghijklmnopqrstuvwxsityzabc" "abcdefghijklmnopqrstuvwxsityzabc" 1L
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 "aaabrownaaaaa" "aaabrownaaaa" 1L
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 "fofofofofofofof" "AAAAAAAthequickracecaraaaapenapapayaquicfoxcacccccaccpineappleAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB" 0L
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 "eliot." "ap" 0L
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 "cccacc" "ccaccccccac" 0L
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 "Lorem ipsum dolor sit amet, consetctetur adipiscilang elit." "dolor" 1L
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 "aaaabrownaaaa" "aaabrownaaaa" 1L
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 "quuicaccfox" "elit.a" 0L
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 "quickraceacarapenapapayapineapplee" "quickraceacarapenapapayapineapple" 1L
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 "cac" "cacccccaac" 0L
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 "brothequickraAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABcarapenapapayaquicfoxcacccccaccpineapplewwn" "brothequickracecarapenapapayaquicfoxcacccccaccpineapplewwn" 0L
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 "gg" "brownfoipsuconsequickcfoxquicfoxcaccccccackurmx" 0L
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 "amet," "aemet," 0L
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 "caacc" "caac" 1L
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 "Lorem ipsum dolor sit amet, consectetur adipiscing elit." "AAA" 0L
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 "brothequickraAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAelit.aaaaaabaaaabrownaaaaaaaaaaipsuconsecteturmxAAAAAAAAAAAAAAAABcarapenapapayaquicfoxcacccccaccpineapplewwn" "brothequickraAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABcarapenapapayaquicfoxcacccccaccpineapplewwn" 0L
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 "o.dogffox" "aaaaofabbbbtheaaaa" 0L
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 "foipsuconsecteturmx" "faaaaaaaabaaaaaaaoiconsecteturmx" 0L
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 "foipsumx" "eaAAApple" 0L
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 "dog.he" "consuecur" 0L
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 "racecarapenapapayapineapple" "quickcfoxk" 0L
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 "dodg." "b" 0L
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 "bbc" "cacccccac" 0L
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 "elit.aconsecur" "bbbbquicfoxcacccccacap" 0L
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 "brown" "brown" 1L
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAAAABhe" "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" 0L
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 "foipsuconsecteturmx" "faaaaaaaabaaaaoiconsecteturmx" 0L
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 "thequickracecaraaaapenapapayaquicfoxcacccccaccpineapple" "quickracecarapenapapayapineapple" 0L
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAhAAAAAAAAAAAAAABhe" 0L
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 "The qfoxuick brown fox jumps over the lazy dog." "The quick brown fox jumps over the lazy dog." 0L
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 "of" "brown" 0L
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 "fmoipsumx" "foipsumx" 0L
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 "elit.aconsecur" "ab" 0L
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 "amlazyetquicfThe quicfoxk brownfoipsuconsequickcfoxquicfoxcaccThconsectetureccccackurmx fox jumps over azy dog.oxcacccccacc" "amlazyetquicfThe quicfoxk brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumps over azy dog.oxcacccccacc" 0L
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 "ovver" "oveThe quicfoxk brown fobbaccacx jumps over the lazy dog.r" 0L
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 "cacccc" "caac" 0L
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 "amt," "aaabrownaaaa" 0L
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 "Lorem ipsum dolor sit amet, consetctetur adipiscing elit." "Lorem ipsum dolor sit amet, consetctetur adipiscing elit." 1L
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 "tAAAAAAAAAAdolorAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" 0L
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 "The quick brownn fox jumps over the lazy dog." "the" 1L
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 "tAAAAAAAAAAAAAAAAAAAAAAAAAAadipiscingAAAAAAAAAAAAAAAAAAAAAAAABhe" "tAAAAAAAAAAAAAAAAAAAAAAAAAAadipiscingAAAAAAAAAAAAAAAAAAAAAAAABhe" 1L
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 "quickraceacarapeabcnapapayapineapple" "eapple" 1L
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABhe" "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABhe" 1L
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 "cacccccacccac" "cacc" 2L
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 "baditamet,piscinga" "quicaccfox" 0L
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 "etaaaaofabbe" "etaaaaofaeapplee" 0L
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 "ipsu" "cacc" 0L
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 "elit.aconsecur" "elit.aconsecur" 1L
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 "foipsumx" "cfofoothequickracecarapenapapayapineapplefoofofacccccaac" 0L
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 "ccaccccccac" "ccaccccccac" 1L
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 "foipsuconsecamlazyety,teturmx" "foipsuconsecteturmx" 0L
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 "aaaabrownaaaa" "brown" 1L
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 "elit.aaaaaaaa" "quicfox" 0L
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 "etaaaaofaeapplee" "The quick brown fox jumps over the lazy dog." 0L
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 "oveamt," "aemet," 0L
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 "foipsuconsecteturtmx" "foipsuconsecteturtmx" 1L
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 ".cafoipsuconsecteturmxcdogfox." ".dogfox." 0L
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 "aaaaabbbbaaaa" "aaaaabbbbaaaaa" 0L
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 "gg." "Thconsecteture" 0L
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 "aaAAAAAaaaaaabaaaabrownaaaaaaaAaaa" "cacccccac" 0L
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 "taaaaofabbbbtheaelitaaaaofabbbbtheaaaa.abrownaahe" "taaaaofabbbcfofoothequickracecaracaaccpenapapayapineapbbaccacplefoofofacccccaacbtheaelit.abrownaahe" 0L
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 "bannana" "banana" 0L
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 "cacccccc" "cacc" 1L
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 "dog.r" "cquicfoxkacc" 0L
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 "ba" "abcdefghijklmnopqrstuvwxyzabc" 0L
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 "cacccccacipsum" "cacccccacipsum" 1L
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 "sist" "sist" 1L
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 "cafoipsuconsequickcfoxkurmxcac" "cafoipsuconsequickcfoxkurmxcac" 1L
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 "bLorem ipsum dolor sit amet, consetctetur adipiscing elit.a" "bThe quick brown fox jumps over the lazycacccccacipsum dog.a" 0L
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 "laz" "cacccccacipsum" 0L
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 "caccccccaac" "cacccccaac" 0L
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 "ovvr" "ovver" 0L
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 "foipsucAAAAAx" "foipsuconsecteturtmx" 0L
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 "foipsuconsecteturmx" "aquicaccfoxsit" 0L
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 "quicfoxcacccccocac" "quicfoxcaccccThe quicfoxk brown fox jumps over the lazy dog.cac" 0L
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 "bbbbquicfoxcacccccacap" "bbbbquicfoxcacccccacap" 1L
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 "bbb" "oever" 0L
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 "taaabbaaabbbbaaaahe" "the" 0L
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 "browwn" "brown" 0L
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 "Lorem" "banana" 0L
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 "foipsuconsecteturmx" "fquickcfoxkaaaaaaaabaaaaoiconsecTThe quick brown fox jumps over the lazy dog.he quick brown fox jumps over the lazy dog.teturmx" 0L
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 "eappleThe qfoxuick brown fox jumps over the lazy dog." "The qfoxuick brown fox jumps over the lazy dog." 1L
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 "quicaccfoxsit amet, consetctetur adiamet,piscing elit." "quicaccfoxsit amet, consetctetur adiamet,piscing telit." 0L
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 "acaac" "caac" 1L
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 "ataaaaaaaabaaaabrownaaaaaaaaaa" "thequickracelcarapenapapayapineappl" 0L
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 "quicfoxdolor" "The" 0L
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 "ccaccccccac" "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" 0L
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 "ipsu" "sit" 0L
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 "caac" "ba" 0L
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 "baccac" "baccac" 1L
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 "caaaabrownaaaaac" "ccccacc" 0L
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 "Lorem ipsum dolor sit amet, consectetur adip.iscing elit." "Lorem ipsum dolor sit amet, consectetur adipiscing elit." 0L
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 "faaaaaaaabasecteturmx" "faaaaaaaabasecteturmx" 1L
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 "dog.aaaaaofabbbbtheaaaa" "epjs" 0L
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 "browwn" "browwn" 1L
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" "thequickracecaraaaapenapapayaquicfoxcacccccaccpineapple" 0L
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 "racecarapenapapayapineapple" "racecarapenapapaeyapineapple" 0L
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 "oof" "bThe quick brown fox jumps over the lazy dog.a" 0L
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 "Lorem ipmet, consectetur adip.iscing elit." "Lorem ipsum dol adipiscing elit." 0L
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 "amet," "aemaditamet,piscing" 0L
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 "aquicaccfoxsit amet, consetctetur adiamet,pistcing elit.et," "amlazyet," 0L
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 "caccccccacac" "cacccccacac" 0L
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 "quickcfoxk" "quic" 1L
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 "aaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa" "ana" 0L
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 "ccabbbccccccac" "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" 0L
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 "brothequirckracecarapenapapayaquicconsetcteturfoxcacccccaccpineapplewwn" "brothequickracecarapenapapayaquicfoxcacccaaaaofabbbbtheaelit.aaaccaccpineapplewwn" 0L
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 "AAAAAA" "sist" 0L
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 "dol" "a" 0L
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 "aaaamt," "racecarapenapapayapineapple" 0L
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 "fofoothequickracecarapenapapayapineapplefoofof" "abcdefghijklmnopqrstuvwxsvityzabct" 0L
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 "dog.a" "cacc" 0L
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 "taaaaofoipsumxfabbbbtheaelit.aaahe" "The quick brown fox jumps over the lazy dog." 0L
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 "aaAAAAAaaaaaabaaaabrownaaaaaaaaaaa" "quicfoxamlazyet,k" 0L
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 "cacccccacccac" "banana" 0L
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 "quicfThe quicfoxk brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumps over azy dog.oxcacccccacc" "cacccccacccac" 0L
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 "foipsruconsecteturmquicfoxcaccccccacx" "foipsuconsecteturmquicfoxcaccccccacx" 0L
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 "elit.aaaaaaa" "consectetur" 0L
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 "dogfdox." "quickraceacarapenapapayapineapple" 0L
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 "dog." "gdog." 0L
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 "qLoremuicaccfox" "of" 0L
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 "Lor" "Lorem" 0L
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 "aaabrowanaaaa" "aaabrowanaaaa" 1L
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 "caccccaaataaLoremc" "caccccaaataaLoremc" 1L
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 "ccafkoipsuconsequickcfoxkurmxcac" "ccafkoipsuconsequickcfoxkurmxcac" 1L
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 "banana" "g.dogfox." 0L
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 "AquicfoxAAAAA" "cafkoipsuconsequickcfoxkurmxcac" 0L
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 "cacccccc" "aaaaofabbbbtheaelit.aaa" 0L
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 "faaaaaaaabaaaaoiconsecteturmx" "foipsucoonsecteturmx" 0L
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 "adipiscingcor" "taaaaofabbbbtheaelitaaaaofabbbbtheaaaa.abrownaahe" 0L
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 "quiickraecarapenapapayapineapple" "quickraecarapenapapayapineapple" 0L
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 "LLorem ipsum dolobanar sit amt, consectetur adipiscing elit.or" "LLorem ipsum dolobanar sit amt, consectetur adipiscing elit.or" 1L
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 "cccquicfoxcacccccaccacc" "b" 0L
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 "banna" "anna" 1L
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 "cactAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAhAAAAAAAAAAAAAABheccc" "cactAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAhAAAAAAAAAAAAAABheccc" 1L
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 "ieliLorem ipsum dol adipiscing elit.t.psum" "ielit.psum" 0L
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 "bananna" "bThe quick brown fox jumps over the lazy dog.a" 0L
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 "vvr" "vvr" 1L
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 "The quick brown fox jumps over the lazy dog." "The quick brown fox jumps ovefr the lazy dog." 0L
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 "taaaaofabbbbtheaelit.aaahbThee" "tAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" 0L
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 "aaabrowanaaaa" "aaaabrowanaaaa" 0L
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 "ovver" "sit" 0L
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 "aqeuicaccfoxsit amet, consetctetur adiamet,pistcing elit.et," "aquicaccfoxsit amet, consetctetur adiamet,pistcing elit.et," 0L
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 "aaaaabbbbaaaaa" "aaaaabbbbaaaa" 1L
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 "thequickracelcarapenapapayapineappl" "the" 1L
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 "" "adipiscilang" 0L
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 "tAAAAAAAAAAAAAAapAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" "c" 0L
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 "Lorem ipsum dol adipiscing elit." "Lorem ipsum dol adipiscing elit." 1L
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 "LLorem ipsum dolobanar sit amt, consectetur adipiscing elit.or" "Lorem ipsum dol adipiscing adip.iscingit." 0L
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 "fofoothequickracecarapenapapayapineapplefoofof" "abcdeuvwxsvityzabct" 0L
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 "Lorem ipsum dolor sit amet, consetctetur adipiscilng eolit." "Lorem ipsum dolor sit amet, consetctetur adipiscilng elit." 0L
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 "aquicaccfoxsit amet, consetctetur adiamet,piscing elit.et," "bba" 0L
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 "consecttetur" "The" 0L
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 "fofoothequickracecarapenapapayapineapplefoofof" "oabcdefghijklmnopqrstuvwxsvityzabctf" 0L
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 "b" "bbbb" 0L
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 "amet," "aemaditametn,piscing" 0L
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 "aemet," "aemet," 1L
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 "dooveamt,dg." "dodg." 0L
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 "Lorem ipsum dolor sit amet, consetcteadipiscilangtur adipiscing elit." "Lorem ipsum dolor sit amet, consetctetur adipiscing elit." 0L
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 "etaaaaaofabbe" "etaaaaofabbe" 0L
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 "abcc" "abcc" 1L
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 "bananna" "bananna" 1L
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 "faaaaaaaabasecteturmx" "aaabrowanaaaa" 0L
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 "quickraceacarapenapapayapineapple" "quickraceacarapenapapayapineappple" 0L
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 "dolor" "Lorem ipsum dol adipiscing elit." 0L
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 "Lorem ipmet, consectetur adip.iscing elit." "Lorem ipmet, consectetur adip.iscing elit." 1L
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 "taaaaofabbbbtheaelitaaaaofabbbbtheaaaa.abrownaahe" "taaaaofabbbbtheaelitaaaaofabbbbtheaaaa.abrownaahe" 1L
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 "aaaaoaaabbThefabbbbtheaelit.aaa" "cacccccc" 0L
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 "aaabbaaabbbbaaaa" "browwn" 0L
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 "ipsum" "quicbbbbquicfoxcacccccacapk" 0L
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB" "quickraceacarapenapapayapineapelit.t.psumple" 0L
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 "aaaaabbbbaaaa" "aacaccccccacacaaabbbbaaaaa" 0L
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 "quuicaccfox" "faaaaaaaabasecteturmx" 0L
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 "abcdefghijklmnopqrstuvwxyzabc" "quicfoxcacccccacc" 0L
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 "abcc" "elit.aconsecur" 0L
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 "browwn" "etaaaaaofabbe" 0L
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 "foipsucaaabbaaabbbbaaaaonsecteturmx" "foataaLorem ipsum dolor sit amet, consetctetur adipiscing elit.aaaaaabaaaabrownaaaaaaaaaaipsuconsecteturmx" 0L
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 "dogetaaaaofaeapplee.cac" "dog.cac" 0L
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 "dolor" "ana" 0L
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 "laz" "laz" 1L
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 "banaipsum" "acaadog.rc" 0L
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 "thte" "the" 0L
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 "bThe quick brown fox jumps over the lazycaccoveamt,cccacipsum dog.a" "bThe quick brown fox jumps over the lazycaccoveamt,cccacipsum dog.a" 1L
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 "LLorem ipsum dolobanar sit amt, consectetur adipiscing elit.or" "aemaditametn,piscing" 0L
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 "caacc" "abcdefghijklmnopqovlazycacccccacipsumerrstuvwxyzabc" 0L
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 "AA" "AA" 1L
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 "caaaabrownaaaaac" "aaaaathequickracecarapenapapayapineapplerownaaaaaaaaaa" 0L
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 "cquicfoxkacc" "dog.r" 0L
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 "banaana" "banaacaccccccacacaaabbbbaaaaaana" 0L
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 "quicfThe quicfoxk brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumps over azy dog.oxcacccccacc" "bThe quick brown fox jumps over the lazycacccccacipsum dog.a" 0L
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 "AAA" "bThe quick brown fox jumps over the lazycaccoveamt,cccacipsum dog.a" 0L
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 "caaaabrownaaaaaac" "aaaaathequickracecarapenapapayapineapplerownaaaaaaaaaa" 0L
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 "LLorem ipsum dolobanar sit amt, consectetur adipiscing elit.or" "taaaaofoipsumxfabbbbtheaelit.aaahe" 0L
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 "fobccacx" "taaaaobfabbbbtheaelit.aaahe" 0L
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 "cacbaaaaofabbbbtheaelibLoremaaaa" "Lorem ipsum dolor sit amet, consetctetur aditpiacaacscilang elit." 0L
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 "caccccc" "AA" 0L
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 "The quicfoxk brown fox jumpxs over the lazy dog." "quicaccfoxsit" 0L
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 "acaagdog.rc" "acaadog.quickraceacarapeabcnapapayapineapplerc" 0L
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 "bbbb" "bbbb" 1L
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 "dog.aaaaaofabbbbtheaaaa" "ovvr" 0L
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 "adiamet,piscing" "bannana" 0L
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 "ccaac" "caac" 1L
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 "cacccccac" "cacccccacipsum" 0L
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 "eielit.psumfabbe" "etaaaaofaeapplee" 0L
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 "aquicaccfoxsit amet, consetctetur adiamet,piscing elit.et," "bThe quick brown fox jumps over the lazycacccccacipsum dog.a" 0L
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 "racecarapernapapayapineapple" "racecarapernapapayapineapple" 1L
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 "tAAAAAAquicfoxAAAAAeAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe" "aaaaabbbbaaaa" 0L
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 "a" "AAAAAA" 0L
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 "bbelit.a" "acaadog.rc" 0L
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 "bThse quick brown fox jumps over the lazycaccoveamt,cccacipsum dog.a" "bThse quick brown fox jumps over the lazycaccoveamt,cccacipsum dog.a" 1L
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 "bba" "quicfox" 0L
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 ".cafoipsuconfobbaccacxsecteturmxcdogfox." ".cafoipsuconsecteturmxcdogfox." 0L
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 "ccabcdefghijklmnopqovlazycacccccacipsumerrstuvwxyzabcccacc" "fofofofofofofof" 0L
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 "browbwn" "browwn" 0L
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 "aaaaamt," "bbc" 0L
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 "banaana" "aaa" 0L
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 "bbbbb" "bbbb" 2L
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 "banaipsum" "banaipsum" 1L
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 "dogovlazycaccccAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABheumer." "dogovlazycacccccacipstAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABheumer." 0L
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 "abcc" "aabcc" 0L
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 "anab" "adiamet,pistcing" 0L
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 "cacccccaac" "cacccccaac" 1L
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 "caacccccac" "caacccccac" 1L
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 "aap" "aaabbThe quicfoxamlazyet,k brownfoipsucolnsequickcfoxquicfoxcaccccccackurmx fox jumups over the lazy dog.aabbbbaaaaaap" 0L
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABcacccccaac" "caac" 1L
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 "quicfoxcacccccac" "racecarapenapapaeyapineapple" 0L
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 "aaAAAAAaaaaaabaaaabrownaaaaaaaaaa" "quickcfoxk" 0L
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 "foipsumx" "dodg." 0L
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 "fofofofofofofofaaabroaaAAAAAaaaaaabaaaabrownaaaaaaaaaaaaaa" "fofofofofofofofaaabroaaAAAAAaaaaaabaaaabrownaaaaaaaaaaaaaa" 1L
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 "abcdefghijklmnopqrstuvwxsityzabc" "ThLorem ipsum dolor sit amet, consetctetur adipiscilang elit.e" 0L
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 "aaAAAAAaaaaaabaaLorem" "daog.a" 0L
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 "vvr" "ba" 0L
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 "faaaaaaaabaaaaoaaabbThe quicfoxamlazyet,k brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumups over the lazy dog.aabbbbaaaaiconsecteturmx" "faaaaaaaabaaaaoaaabbThe quicfoxamlazyet,k brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumups over the lazy dog.aabbbbaaaaiconsecteturmx" 1L
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 "celit.aaaaaaacabcdefghijklmnopqovlazycacccccacipsumerrshtuvwxyzabcccacc" "dgog.cac" 0L
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 "The quicfoxk brown fox jumps over the lazy dog." "cacccccabThe quick brown fox jumps over the lazy dog.ac" 0L
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 "laz" "cccaacacccccacipsum" 0L
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 "Lorem ipsccccaccum dolor sit amet, consetctetg elit." "Lorem ipsum dooveamt,or sit ametfaaaaaaaabaaaaaaaoiconsecteturmx, consetctetur adipiscing elit." 0L
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 "The quicfoxk brown foxbrothequickracecarapenapapayaquicfoxcacccaaaaofabbbbtheaelit.aaaccaccpineapplewwn jumps over the lazy dog." "The quicfoxk brown fox jumps over the lazy dog." 0L
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 "elit." "Lor" 0L
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 "gg." "dogg.dg." 0L
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 "bbaba" "bbaba" 1L
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 "aaabrquicbbbbquicfoxcacccccacapkaquicaccfoxsitowanaaaa" "aaabrowanaaaa" 0L
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 "quicfoxcacccccacc" "taaabbaaabbbbaaaahe" 0L
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 "The quicfoxkthe brown fox jumps over the lazy dog." "The quicfoxk brown fox jumps over the lazy dog." 0L
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 "cacccccabThe" "ab" 1L
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 "The quick brown fps over the lazy dog." "The quick brown fps over the lazy dog." 1L
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 "aaaaabbaaAAAAfoipsuconsequickcfoxkurmxAaaaaaabaaaabrownaaccccaccaaabbaaaa" "aaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa" 0L
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 "abcdefghijklmnopqovlazycacccccacipsumerrstuvwxyzabc" "abcdefghijklmnopqovlazycacccccacipsumerrstuvwxyzabc" 1L
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 "abcdefghijklmnopqovlazycacccccacipsumerrstuvkwxyzabc" "abcdefghijklmnopqovlazycacccccacipsumerrstuvwxyzabc" 0L
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 "quicacthequickracecarapenapapayapineapplecfox" "quicaccaaaaaaaabaaaabrownaaaaaaaaaafox" 0L
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 "cccaacacccccacipsum" "etaaaaofaeapplee" 0L
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 "fofofbLorem ipsum dolor sit amet, consetctetur adipiscing elit.aofofofofof" "fofofofofofofof" 0L
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 "consuecurAquicfoxAAAAA" "consuecur" 1L
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 "aaaaaaelit.aaaaaaaaabaaaabrownaaaaaaaaaa" "aaaaaaaabaaaabrownaaaaaaaaaa" 1L
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 "of" "ccaac" 0L
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 "elit.aconsbbbbecu" "elit.aconsecu" 0L
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 "g.dogfox." "aaaabofabbbbtheaaaa" 0L
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 "quicaccfoxsit amet, consetctetur adiamet,piscing elit." "quicaccfoxsit amet, consetctetur adiamet,piscing elit." 1L
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABheaaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa" "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABhe" 1L
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABheaaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa" "acaagdog.rc" 0L
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 "ab" "ba" 0L
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 "cafoipsuconsequickcfoxkurmxcac" "consuecur" 0L
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 "quiaaaaoaaabbThefabbbbtheaelit.aaacfoxcacccccac" "cacccccaquicfThe quicfoxk brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumps over azy dofoxcaccc" 0L
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABheaaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa" "taaaaofabbbbtheaelitaaaaofabbbbtheaaaa.abrownaahe" 0L
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapcaaabbaaaa" "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABheaaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa" 0L
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 "celit.aaaaaaacabcdefghijklmnopqovlazycacccccacipsumerrshtuvwxyzabcccacc" "dgog.cacc" 0L
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 "Lorem ipsum dolor sit amt, consectetur adipiscing elit." "cac" 0L
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 "abaccac" "ccacccccac" 0L
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 "theequickracecarapenapapayaquicfoxcacccccaccpineapple" "theequickracecarapenapapayaquicfoxcacccccaccpineapple" 1L
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 "Lorem ipsum dolor sit amet, consetctetur aditpiacaacscilang elit." "Lorem ipsum dolor sit amet, consetctetur aditpiacaacscilang elit." 1L
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 "" "xyz" 0L
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 "hello" "hello world" 0L
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 "apple" "pineapple" 0L
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 "12$34$56" "$" 2L
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 "x" "x" 1L
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 "x" "y" 0L
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 " " " " 1L
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 "hellohello" "hello" 2L
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 "aaaaaa" "aa" 5L
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 "abcabcabc" "abcabc" 2L
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 "racecarapenapapayapineapple" "ana" 0L
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 "The quick brown foxamet, jumps over the lazy dog." "the" 1L
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 "anaap" "ana" 1L
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 "racecarapenapapayapineapple" "The quick brown foxamet, jumps over the lazy dog." 0L
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 "elit." "abcdefghijklmnopqrstuvwxyzabc" 0L
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 "racecarrapenapapayapineapple" "ana" 0L
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 "aAAAAAAAna" "racecaracecarrapenapapayapineapplerrapenapapayapineapple" 0L
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 "aaaaaaaabaaaaaaa" "jumpsba" 0L
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 "ipsum" "the" 0L
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 "racecarapenapapayapineapple" "appp" 0L
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 "AAAAaaaaaaaabaaaaaaaAAA" "AAAAAAA" 0L
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 "anabanana" "ana" 3L
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 "anracecarapenapapayapineapplea" "ana" 0L
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 "of" "fofofofofofofof" 0L
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 "racecarapenaapapayapineapple" "ap" 5L
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 "ipsum" "sit" 0L
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB" "racecarapenapapayapineapple" 0L
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB" "AAAAAAAA" 43L
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 "ba" "basit" 0L
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 "ap" "ap" 1L
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 "consectetur" "racecaracecarrapenapapayapineapplerrapenapapayapineapple" 0L
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 "of" "of" 1L
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 "ana" "anaap" 0L
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 "anaba" "anabanana" 0L
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 "consecteturr" "consectetur" 1L
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 "foxamet," "foxamet," 1L
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 "anracecarapenapapayapineapplea" "an" 1L
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 "AAAAAAAA" "racecarapenapapayapineapple" 0L
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 "racecarrapenapapayapineapple" "racecarrapenapapayapineapple" 1L
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 "aaaa" "aaa" 2L
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 "aaaaaaaabaaaaaaa" "jfoxumpsba" 0L
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 "racecaAAAAAAArapenapapayapineapple" "ana" 0L
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 "Lorem" "aAAAAaaaaaaaabaaaaaaaAAAaaaabbbbaaaa" 0L
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 "fofofofofofofof" "Th e quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog." 0L
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 "oof" "of" 1L
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 "anracecarapenapapayapineapplea" "lazzy" 0L
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 "fofofofofofofof" "lazy" 0L
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 "Lorem ipsum dolor sit amet, consectetur adipiscing elit." "sit" 1L
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 "foxaet," "quick" 0L
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 "foxamconsecteturet," "foxamet," 0L
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 "abcdefghijklmnopqrstuvwxyzabc" "abcdefghijklmnopqrstuvwxyzabc" 1L
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 "anaap" "aaaaaaaabaaaaaaaana" 0L
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 "racecarapenapapayapineapple" "na" 1L
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 "racecarapenanpapayapineapple" "foxaet," 0L
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 "AAAAAAA" "consecteturr" 0L
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 "aaaaabbbbaaaa" "of" 0L
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 "anaap" "anaap" 1L
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 "Lorem" "ipsum" 0L
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 "consecrteturr" "consecteturr" 0L
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 "ba" "of" 0L
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 "racecarapenaapapayapineapple" "The quick brown foLoremxamet, jumps over the lazy dog." 0L
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 "The" "ap" 0L
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 "ajumpsaaa" "jumps" 1L
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 "abcdefghijklmnopqrstuvwxyzabcipsum" "ipsum" 1L
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 "aaaaaaaabaaaaaaa" "ana" 0L
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 "na" "racecaracecarrapenapapayapineapapapayapineapple" 0L
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 "ba" "an" 0L
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 "abasitna" "ana" 0L
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 "abasitna" "racecaraquAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABrpenapapayapineapple" 0L
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 "obrownf" "anabanana" 0L
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 "ajumpsaaa" "racecaracecarrapenapapayapineapapapayapineapple" 0L
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 "racecarapenanpapayapineapeple" "foxfaet," 0L
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 "fofofofofofofof" "dog." 0L
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 "abcdefghijklmnopqrstuvwxyzabcipsum" "consectetur" 0L
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 "Thazy dog." "the" 0L
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 "racepcaAAAAAAArapenapapayapineapplee" "ana" 0L
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 "The" "dog." 0L
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 "racecarapenapapayapineapple" "ba" 0L
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 "appp" "apppp" 0L
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 "racecarapenaapapayapineapple" "racecarapenaapapayapineapple" 1L
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 "abasitna" "ba" 1L
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 "of" "aaaaabbbbaaaa" 0L
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 "appp" "appp" 1L
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 "cacccccac" "appp" 0L
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 "AAAAaaaaaaaabaaaaaaaAAA" "racepcaAAAAAAArapenapapayapineapplee" 0L
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 "racepcaAAAAAAArapenapaadipiscingpayapineapplee" "aaaaaaaabaaaaaaaaana" 0L
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 "cacc" "cacc" 1L
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 "elit." "abcdefghijklmnopqrappppstuvwxyzabc" 0L
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 "the" "lazy" 0L
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 "ajumpsaaa" "anaba" 0L
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 "AAAAaaaafoxamconsecteturet,aaaabaaaaaaaAAA" "Aelit.AAAAAA" 0L
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 "foxamconsecteturet," "p" 0L
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 "na" "sit" 0L
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 "appppconsAelit.AAAAAAectetur" "consecteturr" 0L
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 "consecteturr" "consecteturr" 1L
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 "na" "anaba" 0L
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 "aaaaabbbbaaaa" "consectedturThe quick brown foxamet, jumps over the lazy dog." 0L
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 "The quick brown fox jumps over the lazy dotheg." "racecarapenaapapayapineapple" 0L
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 "racecarapenanpapayapineapple" "foxfaet," 0L
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 "ba" "babcdefghijklmnopqrstuvwxyzabcsit" 0L
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 "fofofofofofofof" "dolorof" 0L
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 "oof" "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB" 0L
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 "appp" "app" 1L
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 "cacccccac" "foxaet," 0L
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 "The quick brown fox jumps over the lazy dotheg." "racecarapenaapapayapineappale" 0L
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 "foxfaect,consecteturr" "appppconsAelit.AAAAAAectetur" 0L
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 "appppconsAelit.AAAAAAectetur" "conse ctedturThe quick brown foxamet, jumps over the lazy dog." 0L
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 "aAAAAAAAna" "aAAAAAAAnaracecarapenaapapayapineappale" 0L
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 "foxamconsecteturet," "Th e quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog." 0L
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 "oof" "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB" 0L
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 "foxamconsecteturet," "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog." 0L
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 "Aelit.AAAAAAA" "Aelit.AAAAAA" 1L
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 "AAAAAAAA" "AAAAAAA" 2L
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 "aaaaabbbbaaaa" "e" 0L
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 "conse ctedturThe quick brown foxamet, jumps over the lazy dog." "abcdefghijklmnopqrappppstuvwxyzabc" 0L
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 "abcdefghijklmnopqrstuvwxyzaaAAAAAAAnabcipsum" "consectetur" 0L
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 "foxamconsecteturet," "pp" 0L
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 "aaaaabbbbafofofofofofofofaaa" "aaaaabbbbafofofofofofofofaaa" 1L
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 "aaaaaaaabaaaaaaa" "appp" 0L
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 "conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog." "conse ctedturThedotheg. quick brown foxamet, jumps over the lazy dog." 0L
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 "jumpsba" "AAAAAAA" 0L
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 "aaaaabbba" "aaa" 3L
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 "elit." "jumpsba" 0L
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 "racecarapenaapapayapineappale" "racecarapenaapapayapineappale" 1L
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 "consecteturr" "racecarapenaapapayapineapple" 0L
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 "foxaomconsecteturet," "foxamconsecteturet," 0L
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 "conse ctedturThedotheg. quick brown foxamet, jumps over the lazy dog." "aaa" 0L
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 "pcacp" "AAAAAAAA" 0L
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 "fofofofofofofof" "racecaAAAAAAArapenapapayapineapple" 0L
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 "aaaaracecarapenanpapayapineapeplea" "aaaaa" 0L
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 "Lorem" "cac" 0L
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 "The quick brown foLoremxamet, jumps over the lazy dog." "an" 0L
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 "aanaap" "aaaaaaaabaaaaaaaana" 0L
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 "conse ctedturThsit over the lazy dog." "conse ctedturThe quick brown foxamet, jumps over the lazy dog." 0L
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 "AAAAAAAanaba" "AAAAAAAanaba" 1L
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 "racecarapenaapapayapineapple" "The quick brown fox jumps over the lazy dotheg." 0L
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 "dog." "foxamconsecteturet," 0L
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 "quAAAAAAAAA" "quAAAAAAAAA" 1L
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 "elit." "basit" 0L
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 "consectetuabcdefghijklmnopqrappppstuvwxyzabcrr" "consectetur" 0L
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB" "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB" 0L
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 "babcdefghijklmnopqrstuvwxyzabcsit" "consecuteturr" 0L
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB" "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB" 1L
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 "racecarapenapapayeapineapple" "ba" 0L
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 "foxaet," "foxaet," 1L
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 "cacccccac" "consecteturr" 0L
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 "baa" "ba" 1L
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 "anaaa" "anaaa" 1L
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 "racecarapenaapapayapineappale" "an" 0L
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 "anaap" "apfoox" 0L
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 "app" "apppp" 0L
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 "quick" "quicik" 0L
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 "conse" "The quick brown foxamet, jumps over the lazy doTg." 0L
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 "sbasit" "an" 0L
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog." "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog." 1L
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 "nna" "racecaraquAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABrpenapapayapineapple" 0L
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 "anaaaLorem" "anaaa" 1L
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 "conse" "coonse" 0L
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 "Lorem ipsum dolor sit amet, consectetur adipiscing elit." "consectetur" 1L
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 "racecarapenaapapayapineappale" "racecarapenapapayapineapple" 0L
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 "foxamet," "fxoxamet," 0L
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 "apppp" "appp" 1L
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 "basit" "apppp" 0L
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 "oxaet," "foxaet," 0L
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 "Th e quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog." "abc" 0L
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 "racepcaAAAAAAAranpenapapayapineapplee" "racepcaAAAAAAArapenapapayapinThazy dog.eapplee" 0L
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 "e" "conse" 0L
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 "AAAAAAAA" "quicik" 0L
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB" "ana" 0L
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 "sbasit" "anaap" 0L
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 "Lorem ipsum dolor sit amet, consectetur adipiscing elit." "Lorem ipsum dolor sit amet, consectetur adipiscing elit." 1L
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 "AAAAAAAA" "AAAAAAAA" 1L
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 "fooff" "foof" 1L
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 "basit" "basit" 1L
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 "aaaaabbbbafofofofofofofofaaa" "Thazy dog." 0L
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 "na" "anaana" 0L
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 "sit" "na" 0L
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 "racecarapenaapapayapineappapfooxale" "racecarapenaapapayapineappale" 0L
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 "Aelit.AAAAAA" "racecaracecarrapenapapayapineapplerrapenapapayapineapple" 0L
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 "racecarapenaapapayapineappapfooxale" "ana" 0L
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 "quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr" "aaa" 0L
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 "The" "ddog." 0L
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 "foxamconsecteturetp," "foxaomconsecteturet,p" 0L
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 "anaba" "anaba" 1L
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 "over" "racecarapenaapapayapineappale" 0L
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 "conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog." "bc" 0L
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 "aThazynaap" "anaap" 0L
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 "The" "TAAAAaaaaaaaabaaaaaaaAAAhe" 0L
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 "e" "laazy" 0L
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 "coonsecteturr" "consecteturr" 0L
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 "conse ctedturThsit over the lazy dog." "aThazynaap" 0L
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 "thhe" "the" 0L
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 "basit" "bassit" 0L
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 "foLoremxamet," "quicik" 0L
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 "anaba" "abcdefghijklmnopqrappppstguvwxyzabc" 0L
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 "annnaaba" "anaba" 0L
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 "sit" "bassit" 0L
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 "racecaracecarrapenapapayapineapplerrapenapapayapineapple" "racecaracecarrapenapapayapineapplerrapenapapayapineapple" 1L
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 "fofofofofofofof" "Th e quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog." 0L
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog." "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog." 0L
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 "racepcaAAAAAAArapenapapayapineapplee" "racecaAAAAAAArapenapapayapifoxaet,neapple" 0L
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 "sbasist" "anaap" 0L
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 "sitfox" "bassit" 0L
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 "bAAAAaaaafoxamconsecteturet,aaaabaaaaaaaAAAa" "ba" 1L
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog." "oxaet," 0L
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 "fofofofofofofof" "racecarapenapapayapineapple" 0L
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr" "jracecarapenanpapayapineappleumps" 0L
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 "sit" "ncaca" 0L
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 "jumpsba" "consectedturThe quick brown foxamet, jumps over the lazy dog." 0L
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 "abcdefghijklmnopqrstuvwxyzaaAAAAAAAnaabcipsum" "consectetur" 0L
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 "AAAAAAA" "cac" 0L
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 "laazy" "aapfoox" 0L
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 "racecarapenracecaAAAAAAArapenapapayapineapple" "racecarapenaapapayapineapple" 0L
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 "jumpsba" "AA" 0L
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 "consectedturThe" "conse" 1L
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB" "AAAAaaaaaaaabaaaaaaaAAA" 0L
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog." "dolor" 0L
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 "jracecarapenanpapayapineappleumps" "consectetur" 0L
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 "conse ctedturacepcaAAAAAAArapenapapayapinThazy dog.eappleerThsit over the lazy dog." "aThazynddog.aap" 0L
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 "racepcaAAAAAAArapenapapayapinThazy" "racecarapenaapapayapineappapfooxale" 0L
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 "tbassithe" "the" 1L
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog." "Lorem ipsum dolor sit amet, consectetur adipiscing elit." 0L
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 "racecarapenanpapayapineapeple" "an" 1L
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 "Lor" "ipsum" 0L
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog." "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog." 1L
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 "foxamconsectetret," "Th e quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog." 0L
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 "Lconse ctedturThsit over the lazy dog.orem ipsum dolor sit amet, consectetur adipiscing elit." "sit" 2L
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 "foxamconsecteturet," "foxamconsecteturetp," 0L
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 "aaaaaaaabaaaaaaa" "racecarapenaapapayapineappale" 0L
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 "consectedtAelit.AAAAAAick brown foxamet, jumps over the lazy dog." "dconsectedturThe quick brown foxamet, jumps over the lazy dog.og." 0L
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 "aAAAAAAAnaracecarapenaapapayapineappale" "foxfaect,consecteturr" 0L
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 "jraaaaaaaabaaaaaaaaanaaceacarapenanpapayapineappleumps" "consectetur" 0L
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 "foxaomconseet," "foxamconsecteturet," 0L
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 "jracecarapenanpapayapiracepcaAAAAAAArapenapapayapineappleeneappleumps" "jracecarapenanpapayapiracepcaAAAAAAArapenapapayapineappleeneappleumps" 1L
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 "Th" "doTg." 0L
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 "foxamconsecteturet," "foxamconsecteturet," 1L
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 "doTg." "oof" 0L
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 "consectedtAelit.AAAAAAick brown foxamet, jumps over the lazy dog." "foxaomconsecteturet,p" 0L
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 "babcdefghianaaajklmnopqrstuvwxyzabcsit" "babcdefghijklmnopqrstuvwxyzabcsit" 0L
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 "aaaaabbbbaaaa" "racecaAAAAAAArapenapapayapifoxaet,neapplee" 0L
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 "racecarapenanpapayapineapple" "racecarapenanpapayapineapple" 1L
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 "aAAAAAAAna" "racecaracecarrapenapapayapineracecaracecarrapenapapayapineapapapayapineappleapplerrapenarpapayapineapple" 0L
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 "aapfoox" "laazy" 0L
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 "abasitna" "racecarapenanpapayapineapeple" 0L
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 "aaaaabbbracecarapenaapapayapineappapfooxalebaaaa" "consectedturThe quick brown foxamet, jumps over the lazy dog." 0L
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 "thlaazyeana" "the" 0L
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 "oxt," "oxaet," 0L
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 "an" "an" 1L
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 "AAAAAAA" "apfoo" 0L
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 "racepcaAAAAAAArapenapapayapineapplee" "racepcaAAAAAAAraracecaracecarrapenapapayapineracecaracecarrapenapapayapineapapapayapineappleapplerrapenarpapayapineapplepenapapayapineapplee" 0L
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 "foLoremxamet," "qk" 0L
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 "conse" "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog." 0L
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 "rpapayeapineapple" "anaap" 0L
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 "ajumpsaaa" "racecaracecarrapenapapayanpineapapapayapineapple" 0L
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 "appppconsAelit.AAAAAAectetur" "bc" 0L
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 "AAAAAAThe quick brown foLoremxamet, jumps over the lazy dog.A" "AAAAAAThe quick brown foLoremxamet, jumps over the lazy dog.A" 1L
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 "baa" "Aelit.AAAAAA" 0L
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 "quAAAAAAAAA" "Aelit.AAAAAAAaaa" 0L
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 "aana" "ana" 1L
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 "racecarrapenapapayapineapple" "aaa" 0L
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 "abcdefghijklmnopqrappppstguvwxyzabc" "racecarapenaapapayapineappapfooxale" 0L
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 "consectedtAelit.AAAAAAick brown foxamet, jumps over the lazy dog." "racecaraquAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABrpenapapayapineapple" 0L
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 "racecfoxfaect,consecteturrarapenaapapayapineappapfooxale" "racecarapenaapapayapineappale" 0L
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 "foxfaect,consecteturr" "anaaa" 0L
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 "aac" "abcappppbc" 0L
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 "anaaaLorem" "abcdefghijklmnopqrappppstguvwxyzabc" 0L
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 "Th e quAAAAAAAAA AAAAaazy dog." "dconsectedturThe" 0L
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 "coonsecteturr" "consencteturr" 0L
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 "aaaa" "aaaa" 1L
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 "qobrownffuick" "abcdefghijklmnopqrstuvwxbc" 0L
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 "aapfoox" "aapfoox" 1L
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 "racecarapenanpapayapineappl" "racecarapenanpapayapineapple" 0L
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 "abcdefghijklmnopqrstuvwxyzabc" "racecarapenaapapayapineappale" 0L
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 "AAAsitAAAA" "apfoo" 0L
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 "na" "aanaana" 0L
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 "anracecarapenapapayapineapplea" "nan" 0L
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 "consectedturThe quick brown foxamet, jumps over the lazy dog.consecrteturr" "consecrteturr" 1L
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 "racecaAAAAAAArapenapapayapifoxaet,neapple" "jfoxumpsba" 0L
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 "ffoxamconsecteturet," "ffoxamconsecteturet," 1L
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 "racecarapenapapayapineapple" "The quick brown foxamet,racecarapenanpapayapineapple jumconsecteturps over the lazy dog." 0L
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 "conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog." "conse ctedturThedotheg. quick brown foxamet, juAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABmps over the lazy dog." 0L
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 "racecarapenanpapayapineapepl" "racecarapenanpapayapineapeple" 0L
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 "oof" "babcdefghianaaajklmnopqrstuvwxyzabcsit" 0L
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 "consectetur" "AAAAAAA" 0L
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 "racecarapenaapapayapineappapfooxale" "of" 0L
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 "TAAAAaaaaaaaadog.AbaaaaaaaAAAhe" "TAAAAaaaaaaaabaaaaaaaAAAhe" 0L
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 "aanaap" "aaaaconsecteturaaaabaaaaaaaana" 0L
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 "confoLoremxamet,e" "conse" 0L
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 "AAAdotheg.AAA" "AAAAAAA" 0L
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 "The" "aap" 0L
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 "racecarapenapineppale" "racecarapenapapayapineapple" 0L
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 "aanaap" "rpapayeapineapple" 0L
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 "conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog." "ee" 0L
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 "anabba" "anaba" 0L
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB" "conscectetur" 0L
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 "AAAAAAAA" "abcdefghijklmnopqrstuvwxyzaaAAAAAAAnabcipsum" 0L
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 "AAAAAAAanaba" "aaaaabbbbafofofofofofofofaaa" 0L
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 "consectedturThe" "dog.eapplee" 0L
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 "racecarapenaapapThe quick brown foLoremxamet, jumps over the lazy dog.ayapineapple" "racecarapenaapapayapineapple" 0L
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 "aaconsannnaabae ctedturacepcaAAAAAAArapenapapayapinThazy dog.eappleerThsit over the lazy dog.aa" "aaaa" 0L
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 "quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr" "aThazynddog.aapquAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr" 0L
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 "deTg." "conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog." 0L
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 "laaaaabbbbaaaaazy" "The quick brown foxamet, jumps over the lazy dog." 0L
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 "fofofofofofofof" ".dog." 0L
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 "dog.eapplee" "oof" 0L
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 "caccccacac" "cacccccac" 0L
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 "pappp" "appp" 1L
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 "Lorem" "Lorappem" 0L
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 "dog.A" "aaconsannnaabae ctedturacepcaAAAAAAArapenapapayapinThazy dog.eappleerThsit over the lazy dog.aa" 0L
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 "dog.eapplee" "quAAAAAAAAA" 0L
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 "conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog." "racecaAAAAAAArapenapapayapineapple" 0L
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 "app" "app" 1L
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 "dog.eappleerT" "TAAAAaaaaaaaabaaaaaaaAAAhe" 0L
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 "iracecarapenracecaAAAAAAArapenapapayapineapplesum" "ipsum" 0L
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 "oof" "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAjracecarapenanpapayapineappleuctedturThempsAAAAAAAAAAAAAAAAAB" 0L
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 "aaaaabbba" "AAAdotheg.AAA" 0L
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 "Lor" "anaba" 0L
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 "jus" "aaaaaaaabaaaaaaaana" 0L
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 "TAAAAaaaaaaaabaaaaaaaAAAhe" "The" 0L
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 "consectedturThe quick brown foxamet, jumps over the lazThazy dog.y dog." "consectedturThe quick brown foxamet, jumps over the lazy dog." 0L
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 "racepcaAAAAAAArapenapapayapineapplee" "racecaAAAAAAArapenapapAelit.AAAAAAayapifoxaet,neapple" 0L
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 "conse ctedturacepcaAAAAAAArapenapapayapinThazy dog.eappleerThsit over the lazy dog." "conse ctedturacepcaAAAAAAArapenapapayapinThazy dog.eappleerThsit over the lazy dog." 1L
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 "babcdefghijklmnopqrstuvwxyzabcsit" "babcdefghijklmnopqrstuvwxyzabcsit" 1L
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 "oof" "ofracepcaAAAAAAArapenapaadipiscingpayapineapplee" 0L
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 "Tjfoxumpsbahe" "TAAAAaaaaaaaabaaaaaaaAAAhe" 0L
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 "nana" "ana" 1L
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 "aanaanasit" "na" 2L
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 "apgciRKR" "dPgciRKR" 0L
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 "an" "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog." 0L
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 "sitoof" "na" 0L
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 "aaaaabbbbafofofofofofofofaaa" "aaaaabbbbafofofofofofaa" 0L
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 "aAAAAAAAnaconsecteturracecarapenaapapayapineappale" "foxfaect,consecteturr" 0L
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 "an" "AAAdotheg.AAA" 0L
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 "ajumpsaaa" "ajumpsaaa" 1L
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 "laaznay" "laazy" 0L
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 "AAAAAAAAAAAAAAAAAAAAAAAAAAAAB" "AAAAAAAAAAAAAAAAAAAAAAAAAAAB" 1L
    printfn "ok 949 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 950 "Lorem" "racepcaAAAAAAAraracecaracecarrapenapapayapineracecaracecarrapenapapayapineapapapayapineappleapplerrapenarpapayapineapplepenapapayapineapplee" 0L
    printfn "ok 950 HEP_OK_TOKEN"
    check 951 "na" "na" 1L
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 "foxamconsecteracecarapenanpapayapineapplre," "foxamconsecteracecarapenanpapayapineapplret," 0L
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 "laazy" "alaazy" 0L
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 "abcdefghijklmnopqrstuvwxyzabc" "c" 2L
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 "o" "of" 0L
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 "p" "p" 1L
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 "conaaaaracecarapenanpapayapineapepleasectetur" "AAAAAAA" 0L
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 "ssit" "ncaca" 0L
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 "coonsecteturr" "aana" 0L
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 "foxamconsecteturet," "racecfoxfaect,consecteturrarapenaapapayapineappapfooxale" 0L
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 "anaaaLelit.or" "anaaaLelit.or" 1L
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 "daog.aa" "daog.aa" 1L
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 "foxamconsectetuAAAdotheg.AAAret," "foxamconsecteturet," 0L
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 "racecarapenapineppale" "racecarapenapineppale" 1L
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 "foxaomconsecteturet,p" "foxaomconsecteturet,p" 1L
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 "brown" "e" 0L
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 "anabanana" "anabanana" 1L
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 "TAAAAaaaaaaaadog.AbaaaaaaaAAAhe" "TAAAAaaaaaaaadog.AbaaaaaaaAAAhe" 1L
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 "jumpsba" "jumpsba" 1L
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 "aaaaaa" "aaaaa" 2L
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 "abcdefghijklmnopqrstuvconsectedturThe quick brown foxamet, jumps over the lazy dog.wxyzabc" "abcdefghijklmnopqrstuvwxyzabc" 0L
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 "consectedtAelit.AAAAAAick brown foxamr theconse ctedturThe quick brown foxamet, jumps over the lazy dog.g." "consectedtAelit.AAAAAAick brown foxamr the lazy dog." 0L
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 "cc" "cc" 1L
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB" "racecarapenaaanabapapayapineapple" 0L
    printfn "ok 974 HEP_OK_TOKEN"
    check 975 "apppp" "apppp" 1L
    printfn "ok 975 HEP_OK_TOKEN"
    check 976 "nana" "racecarapenanpapayapineapple" 0L
    printfn "ok 976 HEP_OK_TOKEN"
    check 977 "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAjracecarapenanpapayapineappleuctedturThempsAAAAAAAAAAAAAAAAAB" "quAAAAAAAAA" 0L
    printfn "ok 977 HEP_OK_TOKEN"
    check 978 "racecarapenapapayapineapple" "The quick brown foxamet,racecarapenanpapayapineapple jumconsecrps over the lazy dog." 0L
    printfn "ok 978 HEP_OK_TOKEN"
    check 979 "dog.y" "dconsectedturThe quick brown foxamet, jumps over the lazy dog.og." 0L
    printfn "ok 979 HEP_OK_TOKEN"
    check 980 "conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog." "conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog." 1L
    printfn "ok 980 HEP_OK_TOKEN"
    check 981 "iupsum" "the" 0L
    printfn "ok 981 HEP_OK_TOKEN"
    check 982 "ansbasit" "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog." 0L
    printfn "ok 982 HEP_OK_TOKEN"
    check 983 "ccac" "cac" 1L
    printfn "ok 983 HEP_OK_TOKEN"
    check 984 "sitoof" "consectetur" 0L
    printfn "ok 984 HEP_OK_TOKEN"
    check 985 "aana" "anaap" 0L
    printfn "ok 985 HEP_OK_TOKEN"
    check 986 "aAAAAAAAAAAAAAAAAAAAAAAAAAAAABna" "ana" 0L
    printfn "ok 986 HEP_OK_TOKEN"
    check 987 "foxaet," "cquick" 0L
    printfn "ok 987 HEP_OK_TOKEN"
    check 988 "racecarapenaapapayapbAAAAaaaafoxamconsecteturet,aaaabaaaaaaaAAAapple" "The quick brown foLoremxamet, jumps over the lazy dog." 0L
    printfn "ok 988 HEP_OK_TOKEN"
    check 989 "anaaaLorem" "anaaaLorem" 1L
    printfn "ok 989 HEP_OK_TOKEN"
    check 990 "anabanana" "anansbasitabanana" 0L
    printfn "ok 990 HEP_OK_TOKEN"
    check 991 "oxaet," "foxaeet," 0L
    printfn "ok 991 HEP_OK_TOKEN"
    check 992 "conse ctedturacepcaAcAAAAAArapenapapayapinThazy dog.eappleerThsit over the lazy dog." "aThazynddog.aap" 0L
    printfn "ok 992 HEP_OK_TOKEN"
    check 993 "abcdefghijklmnopqrappppstguvwxyzabc" "abcdefghijklmnopqrappppstguvwxyzabc" 1L
    printfn "ok 993 HEP_OK_TOKEN"
    check 994 "anabanana" "annabanana" 0L
    printfn "ok 994 HEP_OK_TOKEN"
    check 995 "TAAAAaaaaaaaaaaaaaadog.AbaaaaaaaAAAhe" "TAAAAaaaaaaaadog.AbaaaaaaaAAAhe" 0L
    printfn "ok 995 HEP_OK_TOKEN"
    check 996 "broown" "e" 0L
    printfn "ok 996 HEP_OK_TOKEN"
    check 997 "Th" "Th" 1L
    printfn "ok 997 HEP_OK_TOKEN"
    check 998 "aadipiscing" "aadipiscing" 1L
    printfn "ok 998 HEP_OK_TOKEN"
    check 999 "aAAAAAAAAabcdefghijklmnopqrstuvwxyzaaAAAAAaaaaaAAnabcipsumna" "aAAAAAAAAabcdefghijklmnopqrstuvwxyzaaAAAAAaaaaaAAnabcipsumna" 1L
    printfn "ok 999 HEP_OK_TOKEN"
    ()

let chunk0020 () =
    check 1000 "foxaet," "quickanansbasitabanana" 0L
    printfn "ok 1000 HEP_OK_TOKEN"
    check 1001 "appppconsAelit.AAAAAAectretur" "bc" 0L
    printfn "ok 1001 HEP_OK_TOKEN"
    check 1002 "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAjracecarapenanpapayapineappleuctedturThempsAAAAAAAAAAAAAAAAAB" "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAjracecarapenanpapayapineappleuctedturThempsAAAAAAAAAAAAAAAAAB" 1L
    printfn "ok 1002 HEP_OK_TOKEN"
    check 1003 "consecrteturr" "consecrteturr" 1L
    printfn "ok 1003 HEP_OK_TOKEN"
    ()

[<EntryPoint>]
let main _ =
    chunk0000 ()
    chunk0001 ()
    chunk0002 ()
    chunk0003 ()
    chunk0004 ()
    chunk0005 ()
    chunk0006 ()
    chunk0007 ()
    chunk0008 ()
    chunk0009 ()
    chunk0010 ()
    chunk0011 ()
    chunk0012 ()
    chunk0013 ()
    chunk0014 ()
    chunk0015 ()
    chunk0016 ()
    chunk0017 ()
    chunk0018 ()
    chunk0019 ()
    chunk0020 ()
    printfn "OK"
    0
