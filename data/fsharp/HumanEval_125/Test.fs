module Test

open System
open Solution

let check (c: int) (txt: string) (expected: SplitResult) : unit =
    let actual = splitWords txt
    if actual <> expected then
        failwithf "case %d: got %A, expected %A" c actual expected

let chunk0000 () =
    check 0 "Hello world!" (Words ["Hello"; "world!"])
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 "Hello,world!" (Words ["Hello"; "world!"])
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 "Hello world,!" (Words ["Hello"; "world,!"])
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 "Hello,Hello,world !" (Words ["Hello,Hello,world"; "!"])
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 "abcdef" (Count 3L)
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 "aaabb" (Count 2L)
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 "aaaBb" (Count 1L)
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 "" (Count 0L)
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 "Hello?" (Count 2L)
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 "abc deg" (Words ["abc"; "deg"])
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 "aaa,bbb" (Words ["aaa"; "bbb"])
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 "Hello World!" (Words ["Hello"; "World!"])
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 "123,456" (Words ["123"; "456"])
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 "abc123" (Count 1L)
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 "Hello , world !" (Words ["Hello"; ","; "world"; "!"])
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 "apple, banana, orange, grapefruit" (Words ["apple,"; "banana,"; "orange,"; "grapefruit"])
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 "1234" (Count 0L)
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 "HELLO WORLD" (Words ["HELLO"; "WORLD"])
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 "aabc123" (Count 1L)
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 "Hellabc123o , world !" (Words ["Hellabc123o"; ","; "world"; "!"])
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 "HELLOHELLO WORLD WOORLD" (Words ["HELLOHELLO"; "WORLD"; "WOORLD"])
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 "g" (Count 0L)
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 "aaabc123" (Count 1L)
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 "Hello ,Hello? world !" (Words ["Hello"; ",Hello?"; "world"; "!"])
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 "Hello dWorlld!" (Words ["Hello"; "dWorlld!"])
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 "Hello WdWorlld!" (Words ["Hello"; "WdWorlld!"])
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 "abc de" (Words ["abc"; "de"])
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 "aabc123Hello World!" (Words ["aabc123Hello"; "World!"])
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 "abcd de" (Words ["abcd"; "de"])
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 "2aaabc123" (Count 1L)
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 "abcHELLOHELLO WOORLD WOORLD de" (Words ["abcHELLOHELLO"; "WOORLD"; "WOORLD"; "de"])
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 "abcHello World! deg" (Words ["abcHello"; "World!"; "deg"])
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 "NDcwhK" (Count 1L)
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 "abca123" (Count 1L)
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 "abcHELLOHELLO WRLD de" (Words ["abcHELLOHELLO"; "WRLD"; "de"])
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 "Helalabc123o , world !" (Words ["Helalabc123o"; ","; "world"; "!"])
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 "dabcd de" (Words ["dabcd"; "de"])
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 "ab cd deg" (Words ["ab"; "cd"; "deg"])
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 "abcHELLOHELLO WRabcHELLOHELLO WOORLD WOORLD deLD de" (Words ["abcHELLOHELLO"; "WRabcHELLOHELLO"; "WOORLD"; "WOORLD"; "deLD"; "de"])
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 "NDcwK" (Count 0L)
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 "Hello ,Hello? rld !" (Words ["Hello"; ",Hello?"; "rld"; "!"])
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 "Hello , world Hello , world !!" (Words ["Hello"; ","; "world"; "Hello"; ","; "world"; "!!"])
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 "Helalabc123o , bworld !" (Words ["Helalabc123o"; ","; "bworld"; "!"])
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 "HELLOHello , world !HELLO WORLD WOOLRLD" (Words ["HELLOHello"; ","; "world"; "!HELLO"; "WORLD"; "WOOLRLD"])
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 "abcabc a123" (Words ["abcabc"; "a123"])
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 "abcHello , deworabcd dded a123" (Words ["abcHello"; ","; "deworabcd"; "dded"; "a123"])
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 "Hello ,Helaabc123lo? rld  !" (Words ["Hello"; ",Helaabc123lo?"; "rld"; "!"])
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 "ababc123" (Count 2L)
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 "12344" (Count 0L)
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 "H!ello WdWorlld!" (Words ["H!ello"; "WdWorlld!"])
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 "Heab cd deglled 1234" (Words ["Heab"; "cd"; "deglled"; "1234"])
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 "aaabc123aabc123Hello World!" (Words ["aaabc123aabc123Hello"; "World!"])
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 "dabcd aaabc123aabc123Hello World!e" (Words ["dabcd"; "aaabc123aabc123Hello"; "World!e"])
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 "oHelldHelled !" (Words ["oHelldHelled"; "!"])
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 "abc g" (Words ["abc"; "g"])
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 "Hello ,Hello? rlaabc123c d !" (Words ["Hello"; ",Hello?"; "rlaabc123c"; "d"; "!"])
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 "abcHELLOHELLO WRLLD dee" (Words ["abcHELLOHELLO"; "WRLLD"; "dee"])
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 "abce deg" (Words ["abce"; "deg"])
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 "Hello , worHelled ld !" (Words ["Hello"; ","; "worHelled"; "ld"; "!"])
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 "aaa3bc123" (Count 1L)
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 "Helalabc123o , bworldNDcwhK!" (Words ["Helalabc123o"; ","; "bworldNDcwhK!"])
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 "aabc12abc1233" (Count 2L)
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 "ab cd degab cd deg" (Words ["ab"; "cd"; "degab"; "cd"; "deg"])
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 "Hello , world HellHello , eworabcd deHello2aaabc123 , world !d o , world !!" (Words ["Hello"; ","; "world"; "HellHello"; ","; "eworabcd"; "deHello2aaabc123"; ","; "world"; "!d"; "o"; ","; "world"; "!!"])
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 "ab cdg deg" (Words ["ab"; "cdg"; "deg"])
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 "aObcLHELLOHELLO WRLD de" (Words ["aObcLHELLOHELLO"; "WRLD"; "de"])
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 "aObcLHELLOHELLOHELLO WORLD WOORLDHELLO WRLD de" (Words ["aObcLHELLOHELLOHELLO"; "WORLD"; "WOORLDHELLO"; "WRLD"; "de"])
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 "HelloHello ,Helaabc123lo? rld  ! ,Hello? world Hello ,Hello? rlaabc123c d !!" (Words ["HelloHello"; ",Helaabc123lo?"; "rld"; "!"; ",Hello?"; "world"; "Hello"; ",Hello?"; "rlaabc123c"; "d"; "!!"])
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 "Heab cabcHello World! degd deglled 1234" (Words ["Heab"; "cabcHello"; "World!"; "degd"; "deglled"; "1234"])
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 "14" (Count 0L)
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 "zAMobwxrx" (Count 5L)
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 "HHelblo ,Helaabc123lo? rl" (Words ["HHelblo"; ",Helaabc123lo?"; "rl"])
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 "HELLOD" (Count 0L)
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 "ab cd cdeg" (Words ["ab"; "cd"; "cdeg"])
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 "abcHello Worlld! deg" (Words ["abcHello"; "Worlld!"; "deg"])
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 "abcHello , deworabcd dHello , worHelled ld !ded a123" (Words ["abcHello"; ","; "deworabcd"; "dHello"; ","; "worHelled"; "ld"; "!ded"; "a123"])
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 "ab cdg deg12344" (Words ["ab"; "cdg"; "deg12344"])
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 "gg" (Count 0L)
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 "aaa,bb" (Words ["aaa"; "bb"])
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 "Hello , woapple, banana, orange, grapefruitrld Hello , world !!" (Words ["Hello"; ","; "woapple,"; "banana,"; "orange,"; "grapefruitrld"; "Hello"; ","; "world"; "!!"])
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 "zAMorx" (Count 3L)
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 "Hello , world HellHello ,d !d o , world !!" (Words ["Hello"; ","; "world"; "HellHello"; ",d"; "!d"; "o"; ","; "world"; "!!"])
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 "HOHello , world !HELLO WORLD WOOLRLD" (Words ["HOHello"; ","; "world"; "!HELLO"; "WORLD"; "WOOLRLD"])
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 "NHello , world Hello , world !!DcwhK" (Words ["NHello"; ","; "world"; "Hello"; ","; "world"; "!!DcwhK"])
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 "Hello ,Hello? waaa,bborld !" (Words ["Hello"; ",Hello?"; "waaa,bborld"; "!"])
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 "HHelblo ,Helaabc123lo? rlabcHello Worlld! deg" (Words ["HHelblo"; ",Helaabc123lo?"; "rlabcHello"; "Worlld!"; "deg"])
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 "Hello , w orld Hello , world !!" (Words ["Hello"; ","; "w"; "orld"; "Hello"; ","; "world"; "!!"])
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 "aObcLOHELLO HELLOHELLO WORLD WOORLDHELLO WRLaabc123D de" (Words ["aObcLOHELLO"; "HELLOHELLO"; "WORLD"; "WOORLDHELLO"; "WRLaabc123D"; "de"])
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 "oHeHlldHelled !" (Words ["oHeHlldHelled"; "!"])
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 "dabcd aaabc123aabab cdg deg12344c123Hello World!e" (Words ["dabcd"; "aaabc123aabab"; "cdg"; "deg12344c123Hello"; "World!e"])
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 "aaab cdg deg12344a,bbb" (Words ["aaab"; "cdg"; "deg12344a,bbb"])
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 "NDcwhwK" (Count 1L)
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 "ab ecd degab cd deg" (Words ["ab"; "ecd"; "degab"; "cd"; "deg"])
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)] \n" (Words ["Python"; "3.9.7"; "(default,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 "Testing with spaces, commas and odd-order lowercase letters like a, bdf, hjklp" (Words ["Testing"; "with"; "spaces,"; "commas"; "and"; "odd-order"; "lowercase"; "letters"; "like"; "a,"; "bdf,"; "hjklp"])
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 "Testing error handling when None is passed as the input parameter" (Words ["Testing"; "error"; "handling"; "when"; "None"; "is"; "passed"; "as"; "the"; "input"; "parameter"])
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinaucinihilipilification,"; "supercalifragilisticexpialidocious"])
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 "A mix of spaces and commas like this,should split as,words,and numbers like 12345,67890" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "like"; "this,should"; "split"; "as,words,and"; "numbers"; "like"; "12345,67890"])
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 "This text contains no whitespaces but has commas,a period, and  odd-order lowercase letters such as bd, fhhj, and nprtvxz" (Words ["This"; "text"; "contains"; "no"; "whitespaces"; "but"; "has"; "commas,a"; "period,"; "and"; "odd-order"; "lowercase"; "letters"; "such"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 "This also has no whitespaces, but only has commas like, this, and, that, so we should split on commas" (Words ["This"; "also"; "has"; "no"; "whitespaces,"; "but"; "only"; "has"; "commas"; "like,"; "this,"; "and,"; "that,"; "so"; "we"; "should"; "split"; "on"; "commas"])
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 "A normal sentence with whitespaces and no commas" (Words ["A"; "normal"; "sentence"; "with"; "whitespaces"; "and"; "no"; "commas"])
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 "ABCDEFG" (Count 0L)
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 "k" (Count 0L)
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 "A normal sentence with whitespaces and noommas" (Words ["A"; "normal"; "sentence"; "with"; "whitespaces"; "and"; "noommas"])
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 "should" (Count 3L)
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilificateion, supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinaucinihilipilificateion,"; "supercalifragilisticexpialidocious"])
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 "eZWOsSCmTx" (Count 1L)
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 "so" (Count 0L)
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 "Testing erros the input parameter" (Words ["Testing"; "erros"; "the"; "input"; "parameter"])
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 "supercalifragilisticexpialidocious64" (Count 11L)
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 "kk" (Count 0L)
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 "wOWbbX" (Count 2L)
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 "normal" (Count 3L)
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 "v!mll!d" (Count 4L)
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinaucinihilipilificateion,p"; "supercalifragilisticexpialidocious"])
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 "handling" (Count 5L)
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 "only" (Count 2L)
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 "supercalifragilisticexpiali12345,67890cious" (Words ["supercalifragilisticexpiali12345"; "67890cious"])
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 "like" (Count 1L)
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 "errsos" (Count 2L)
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 "Testing with spacsupercalifragilisticexpiali12345,67890ciouses, commas and odd-order lowercase letters like a, bdf, hjklp" (Words ["Testing"; "with"; "spacsupercalifragilisticexpiali12345,67890ciouses,"; "commas"; "and"; "odd-order"; "lowercase"; "letters"; "like"; "a,"; "bdf,"; "hjklp"])
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 "A mix of spaces and commas like this,should split as,words,and numbersthhis, like 12345,678900" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "like"; "this,should"; "split"; "as,words,and"; "numbersthhis,"; "like"; "12345,678900"])
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 "A mix of antidisestatheblishmentarianism,0" (Words ["A"; "mix"; "of"; "antidisestatheblishmentarianism,0"])
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 "A mix of spaces and commas like this,should split as,word s,and numbers like 12345,67890" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "like"; "this,should"; "split"; "as,word"; "s,and"; "numbers"; "like"; "12345,67890"])
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 "A mix of spaces and commas like thids,should split as,word s,and numbers like 12345,67890" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "like"; "thids,should"; "split"; "as,word"; "s,and"; "numbers"; "like"; "12345,67890"])
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 "commas,a" (Words ["commas"; "a"])
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 "as,words,,a" (Words ["as"; "words"; "a"])
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 "trrf.vph" (Count 7L)
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 "this,should" (Words ["this"; "should"])
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 "sentence" (Count 3L)
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 "such" (Count 1L)
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 "None" (Count 1L)
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 "jp" (Count 2L)
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 "A nice luist of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccificateion, supercalifragilisticexpialidolcious" (Words ["A"; "nice"; "luist"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccificateion,"; "supercalifragilisticexpialidolcious"])
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 "jpnormal" (Count 5L)
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 "A mix of spacesk and commas like this,should split as,words,and numbers like 12345,67890" (Words ["A"; "mix"; "of"; "spacesk"; "and"; "commas"; "like"; "this,should"; "split"; "as,words,and"; "numbers"; "like"; "12345,67890"])
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconsiosis,"; "floccinaucinihilipilificateion,p"; "supercalifragilisticexpialidocious"])
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 "of" (Count 1L)
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 "A normal sentence with whitespacpes and noommas" (Words ["A"; "normal"; "sentence"; "with"; "whitespacpes"; "and"; "noommas"])
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 "onlyed!vhllxblxyqv" (Count 12L)
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 "dz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,k" (Words ["dz.olhjcymqpz"; "wnfx;lz.iwrohveybkgts.feaasfbyb"; "k"])
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsiilicovolcanoconiosis, floccinaucinihilipilificateion, supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsiilicovolcanoconiosis,"; "floccinaucinihilipilificateion,"; "supercalifragilisticexpialidocious"])
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 "Testing" (Count 2L)
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 "text" (Count 3L)
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 "supercalifragilisticexpiali12345,67890ciousA normal sentence with whitespaces and noommas" (Words ["supercalifragilisticexpiali12345,67890ciousA"; "normal"; "sentence"; "with"; "whitespaces"; "and"; "noommas"])
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 "A mix of spacesk and cohould split as,words,and numbers like 12345,67890" (Words ["A"; "mix"; "of"; "spacesk"; "and"; "cohould"; "split"; "as,words,and"; "numbers"; "like"; "12345,67890"])
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 "o" (Count 0L)
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 "seisntence" (Count 3L)
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 "commas" (Count 0L)
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 "A" (Count 0L)
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 "aUTtCDfe" (Count 2L)
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 "Tesrameter" (Count 3L)
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 "onlyedjp!vhllxblxyqv" (Count 14L)
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 "jwzfxwpfxyqkiaUTtCDfe" (Count 9L)
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 "normabitl" (Count 5L)
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 "pniceasssantidisestatheblishmentarianism,0ed" (Words ["pniceasssantidisestatheblishmentarianism"; "0ed"])
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 "A normal sentences with whitespaces and noommas" (Words ["A"; "normal"; "sentences"; "with"; "whitespaces"; "and"; "noommas"])
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 "Sep" (Count 1L)
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 "supercalifragilisticexpiali1esd;2345,67890cious" (Words ["supercalifragilisticexpiali1esd;2345"; "67890cious"])
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 "aUTtCaeDfe" (Count 2L)
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 "aalalsoso" (Count 2L)
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 "whitespacpes" (Count 4L)
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 "with" (Count 2L)
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 "ek!m,rkk" (Words ["ek!m"; "rkk"])
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 "onlyed!lowercasevhllxblxyqv" (Count 14L)
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 "A mix of spacesk and cohould split as,words,and numbers,67890" (Words ["A"; "mix"; "of"; "spacesk"; "and"; "cohould"; "split"; "as,words,and"; "numbers,67890"])
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 "A nice list of words lipneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "lipneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinaucinihilipilification,"; "supercalifragilisticexpialidocious"])
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 "spaces" (Count 1L)
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 "on" (Count 1L)
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 "llike" (Count 2L)
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 "supercalifragilistiicexpiali1esd;2345,67890cious" (Words ["supercalifragilistiicexpiali1esd;2345"; "67890cious"])
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 "passed" (Count 2L)
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 "sentences" (Count 3L)
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 "A nice list of words like antidisestablishmentaroianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentaroianism,"; "pneumonoultramicroscopicsilicovolcanoconsiosis,"; "floccinaucinihilipilificateion,p"; "supercalifragilisticexpialidocious"])
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 "A normal sentence w3.9.7ith whitespaces and noommas" (Words ["A"; "normal"; "sentence"; "w3.9.7ith"; "whitespaces"; "and"; "noommas"])
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 "hanhdlA normal sentence with whitespaces and no floccinaucinihilipilificateion,commasing" (Words ["hanhdlA"; "normal"; "sentence"; "with"; "whitespaces"; "and"; "no"; "floccinaucinihilipilificateion,commasing"])
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 "bA" (Count 1L)
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 "A niA normal sentence with whitespaces and noommasce list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious" (Words ["A"; "niA"; "normal"; "sentence"; "with"; "whitespaces"; "and"; "noommasce"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconsiosis,"; "floccinaucinihilipilificateion,p"; "supercalifragilisticexpialidocious"])
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 "noommas" (Count 1L)
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 "luiist" (Count 2L)
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 "hjklpzryebaproyqtmq." (Count 10L)
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 "sh(defaultas,words,and,oulsupercalifragilisticexpiali1esd;2345,67890ciousd" (Words ["sh(defaultas"; "words"; "and"; "oulsupercalifragilisticexpiali1esd;2345"; "67890ciousd"])
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 "hsUoS" (Count 1L)
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 "input" (Count 3L)
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 "A normal hsUoSsentence with whitespacpes and noommas" (Words ["A"; "normal"; "hsUoSsentence"; "with"; "whitespacpes"; "and"; "noommas"])
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 "noommasce" (Count 1L)
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 "A mix of spacesk and cohould split as,words,and numbers,67890th" (Words ["A"; "mix"; "of"; "spacesk"; "and"; "cohould"; "split"; "as,words,and"; "numbers,67890th"])
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 "sspaces" (Count 1L)
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 "Testing error handling when None is prassed as the input parameter" (Words ["Testing"; "error"; "handling"; "when"; "None"; "is"; "prassed"; "as"; "the"; "input"; "parameter"])
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 "also" (Count 1L)
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)]numbersthhis, \n" (Words ["Python"; "3.9.7"; "(default,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "bit"; "(AMD64)]numbersthhis,"])
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 "A normal sentence with whtitespaces and no commas" (Words ["A"; "normal"; "sentence"; "with"; "whtitespaces"; "and"; "no"; "commas"])
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 "mix" (Count 1L)
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 "A mix of spacesk and cohould split as,words,and numbers,u67890" (Words ["A"; "mix"; "of"; "spacesk"; "and"; "cohould"; "split"; "as,words,and"; "numbers,u67890"])
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 "iunput" (Count 3L)
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 "A mix of spacesk and cohould split as,hjklpwords,and numbers,67890" (Words ["A"; "mix"; "of"; "spacesk"; "and"; "cohould"; "split"; "as,hjklpwords,and"; "numbers,67890"])
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 "oweA" (Count 0L)
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 "A mix of spaces and commas like this,should split as,words,and numbers like 12345,67890text" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "like"; "this,should"; "split"; "as,words,and"; "numbers"; "like"; "12345,67890text"])
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.191v6 64 bit (AMD64)] \n" (Words ["Python"; "3.9.7"; "(default,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.191v6"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 "mplizuvx;pz" (Count 7L)
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 "supercalifragilisticexpialidolcious" (Count 12L)
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 "GSG" (Count 0L)
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 "es" (Count 0L)
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 "A nice list of words like antidisestabclishmentarianism, pneumonoultramicroscopicsiilicovolcanoconiosis, floccinaucinihilipilificateion, supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestabclishmentarianism,"; "pneumonoultramicroscopicsiilicovolcanoconiosis,"; "floccinaucinihilipilificateion,"; "supercalifragilisticexpialidocious"])
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 "A mix of spacesk and cohould split as,hjklpwords,and numbers,6A normal sentence with whtitespaces and no commas7890" (Words ["A"; "mix"; "of"; "spacesk"; "and"; "cohould"; "split"; "as,hjklpwords,and"; "numbers,6A"; "normal"; "sentence"; "with"; "whtitespaces"; "and"; "no"; "commas7890"])
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 "supercalifragilisticexpialidocus64" (Count 11L)
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 "Nonee!m,r" (Words ["Nonee!m"; "r"])
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 "supercalifragilisticexpiali1esd;2345,67890cioubits" (Words ["supercalifragilisticexpiali1esd;2345"; "67890cioubits"])
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 "antThis" (Count 3L)
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 "no" (Count 1L)
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 "A mix of spaces and commas like this,shoulld split as,words,and numbers like 12345,67890" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "like"; "this,shoulld"; "split"; "as,words,and"; "numbers"; "like"; "12345,67890"])
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 "(AMD64)supercalifragilisticexpiali1esd;2345,67890cioubits]" (Words ["(AMD64)supercalifragilisticexpiali1esd;2345"; "67890cioubits]"])
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 "sentencne" (Count 4L)
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 "aalso" (Count 1L)
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 "d" (Count 1L)
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 "onlyedjp!vspacesxblxyqv" (Count 12L)
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 "26" (Count 0L)
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 "As mix of antidisestatheblishmentarianism,0" (Words ["As"; "mix"; "of"; "antidisestatheblishmentarianism,0"])
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 "floccinaucinihilipilificateion,p" (Words ["floccinaucinihilipilificateion"; "p"])
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,phanhdlAidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconsiosis,"; "floccinaucinihilipilificateion,phanhdlAidocious"])
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 "wen" (Count 1L)
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 "This text contains no whitespaces but has commas,a period, and  odd-orspacesc,der lowercase letters such as bd, fhhj, and nprtvxz" (Words ["This"; "text"; "contains"; "no"; "whitespaces"; "but"; "has"; "commas,a"; "period,"; "and"; "odd-orspacesc,der"; "lowercase"; "letters"; "such"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 "antidisestatheblishmentarianism,0" (Words ["antidisestatheblishmentarianism"; "0"])
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 "lowercasek" (Count 2L)
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 "luist" (Count 2L)
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidthxdkazwhvui,ocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconsiosis,"; "floccinaucinihilipilificateion,p"; "supercalifragilisticexpialidthxdkazwhvui,ocious"])
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 "spacesc,supercalifragilisticexpialidocious" (Words ["spacesc"; "supercalifragilisticexpialidocious"])
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 "floccinaucinihiilion,p" (Words ["floccinaucinihiilion"; "p"])
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 "A mix of spaces and commas like this,shoulld split as,words,ers like 12345,67890" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "like"; "this,shoulld"; "split"; "as,words,ers"; "like"; "12345,67890"])
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 "A nice list of words like antidisestablishmentarianism, pneumonousltramicroscopicsilicovolcanoconsniosis, floccinaucinihilipilificateion,phanhdlAidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonousltramicroscopicsilicovolcanoconsniosis,"; "floccinaucinihilipilificateion,phanhdlAidocious"])
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 "A mix of spaces and commas like this,should split as,words,and n,umbersthhis, like 12345,678900" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "like"; "this,should"; "split"; "as,words,and"; "n,umbersthhis,"; "like"; "12345,678900"])
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 "noommamms" (Count 1L)
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 "eA" (Count 0L)
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 "niA" (Count 1L)
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 "jwzfxwpfxyqkiaUTtCkDfe" (Count 9L)
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 "A mix of spacesk and cohould split as,ds,and numbers,6A normal sentence with whtitespaces and no commas7890" (Words ["A"; "mix"; "of"; "spacesk"; "and"; "cohould"; "split"; "as,ds,and"; "numbers,6A"; "normal"; "sentence"; "with"; "whtitespaces"; "and"; "no"; "commas7890"])
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 "08:14:53)" (Count 0L)
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 "jgKFmqluVX" (Count 2L)
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 "anti" (Count 2L)
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 "jnormal" (Count 4L)
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 "ants" (Count 2L)
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 "comA normal hsUoSsentence with whitespacpes and noommasmas,a" (Words ["comA"; "normal"; "hsUoSsentence"; "with"; "whitespacpes"; "and"; "noommasmas,a"])
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 "As" (Count 0L)
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 "onlyed!vhllxblxycomA normal hsUoSsentence with whitespacpes and noommasmas,aqvv" (Words ["onlyed!vhllxblxycomA"; "normal"; "hsUoSsentence"; "with"; "whitespacpes"; "and"; "noommasmas,aqvv"])
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 "sentencnne" (Count 5L)
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 "Testing error handling when None is prasseed as the input parasentencnnemeter" (Words ["Testing"; "error"; "handling"; "when"; "None"; "is"; "prasseed"; "as"; "the"; "input"; "parasentencnnemeter"])
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 "hanhdlA normial sentence with whitespaces and no floccinaucinihilipilificateion,commasing" (Words ["hanhdlA"; "normial"; "sentence"; "with"; "whitespaces"; "and"; "no"; "floccinaucinihilipilificateion,commasing"])
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 "A nice list of words laucinihilipilificateion, supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "laucinihilipilificateion,"; "supercalifragilisticexpialidocious"])
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 "hanhdlA normilal sentence with whitespaces and no floccinaucinihilipilificateion,commasing" (Words ["hanhdlA"; "normilal"; "sentence"; "with"; "whitespaces"; "and"; "no"; "floccinaucinihilipilificateion,commasing"])
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 "we" (Count 0L)
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 "aUTtCDe" (Count 1L)
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 "fFQFb" (Count 2L)
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 "supercalifragilisticexpi ali12345,67890ciousA normal sentence with whitespaces and noommas" (Words ["supercalifragilisticexpi"; "ali12345,67890ciousA"; "normal"; "sentence"; "with"; "whitespaces"; "and"; "noommas"])
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 "commasA mix of spaces and commas like this,shoulld split as,words,ers like 12345,67890,a" (Words ["commasA"; "mix"; "of"; "spaces"; "and"; "commas"; "like"; "this,shoulld"; "split"; "as,words,ers"; "like"; "12345,67890,a"])
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 "tetxt" (Count 4L)
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 "wiiwth" (Count 2L)
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 "aajwzfxwpfxyqkiaUTtCDfelso" (Count 10L)
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 "andTesting with spacsupercalifragilisticexpiali12345,67890ciouses, commas and odd-order lowercase letters like a, bdf, hjklp" (Words ["andTesting"; "with"; "spacsupercalifragilisticexpiali12345,67890ciouses,"; "commas"; "and"; "odd-order"; "lowercase"; "letters"; "like"; "a,"; "bdf,"; "hjklp"])
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 "luiiust" (Count 2L)
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 "nlbormal" (Count 5L)
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 "parameter" (Count 4L)
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 "noommamsms" (Count 1L)
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 "antidianism,0" (Words ["antidianism"; "0"])
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 "words" (Count 2L)
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 "antidim,0" (Words ["antidim"; "0"])
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 "o3.9.7nTesrameterly" (Count 5L)
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 "[MSC" (Count 0L)
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 "08:1:53)" (Count 0L)
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 "this,ishouldno" (Words ["this"; "ishouldno"])
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 "normaaal" (Count 3L)
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 "hanhdlA normial sentence with whitespaces and no floccinaucinihilipilificateion,commasingf" (Words ["hanhdlA"; "normial"; "sentence"; "with"; "whitespaces"; "and"; "no"; "floccinaucinihilipilificateion,commasingf"])
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 "v!mll!md" (Count 4L)
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 "whtitespaces" (Count 4L)
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 "A nice list of words like antidisestablishmentarianism, pneumonoultr amicroscopicsilicovolcanoconsiosis, floificateion,phanhdlAidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultr"; "amicroscopicsilicovolcanoconsiosis,"; "floificateion,phanhdlAidocious"])
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 "hanhdlA normal sentence with whitespaces and no floccinaucinihilipilificateion,cosing" (Words ["hanhdlA"; "normal"; "sentence"; "with"; "whitespaces"; "and"; "no"; "floccinaucinihilipilificateion,cosing"])
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 "A nice list of words laucinihilipilificateion, supercalifragilisiticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "laucinihilipilificateion,"; "supercalifragilisiticexpialidocious"])
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 "sentencesas,words,and" (Words ["sentencesas"; "words"; "and"])
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 "(AMD64)supercalifragilisticexpiali1esd;2345,67x890cioubits]" (Words ["(AMD64)supercalifragilisticexpiali1esd;2345"; "67x890cioubits]"])
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 "supercalifragilisticexpiali12345,67890ciousA" (Words ["supercalifragilisticexpiali12345"; "67890ciousA"])
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 "ttetxt" (Count 5L)
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 "floccinaucinihilnipilificateion,commasing" (Words ["floccinaucinihilnipilificateion"; "commasing"])
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 "aUTtCaeDf12345,6antThis7890texte" (Words ["aUTtCaeDf12345"; "6antThis7890texte"])
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 "whtitespasaces" (Count 4L)
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 "nbormal" (Count 4L)
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 "cohould" (Count 3L)
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 "this,shoulld" (Words ["this"; "shoulld"])
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 "like,None" (Words ["like"; "None"])
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 "flo2021,ccinaucinihilipilificateion,p" (Words ["flo2021"; "ccinaucinihilipilificateion"; "p"])
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 "uflo2021,ccinaucinihilipilificateion,p" (Words ["uflo2021"; "ccinaucinihilipilificateion"; "p"])
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 "A normal sentencPython 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)]numbersthhis, \ne with whtitespaces and no commas" (Words ["A"; "normal"; "sentencPython"; "3.9.7"; "(default,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "bit"; "(AMD64)]numbersthhis,"; "e"; "with"; "whtitespaces"; "and"; "no"; "commas"])
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 "A normal hsUoSsentence with whitespacpletterses aantindisestablishmentarianoism,nd" (Words ["A"; "normal"; "hsUoSsentence"; "with"; "whitespacpletterses"; "aantindisestablishmentarianoism,nd"])
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 "jgKaantindisestablishmentarieanoism,ndFmqluVX" (Words ["jgKaantindisestablishmentarieanoism"; "ndFmqluVX"])
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 "llikbA normal sentence with whitespacpes and noommasdf,e" (Words ["llikbA"; "normal"; "sentence"; "with"; "whitespacpes"; "and"; "noommasdf,e"])
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 "parameeter" (Count 4L)
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 "pneumonoultr" (Count 6L)
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 "A nice list ofo words like antidisestablishmentaroianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "ofo"; "words"; "like"; "antidisestablishmentaroianism,"; "pneumonoultramicroscopicsilicovolcanoconsiosis,"; "floccinaucinihilipilificateion,p"; "supercalifragilisticexpialidocious"])
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 "A mix of spacesk and cohould split as,hjklpwords,and snumbers,6A normal sentence with whtitespaces and no cosmmas7890" (Words ["A"; "mix"; "of"; "spacesk"; "and"; "cohould"; "split"; "as,hjklpwords,and"; "snumbers,6A"; "normal"; "sentence"; "with"; "whtitespaces"; "and"; "no"; "cosmmas7890"])
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinauA mix of spacesk and cohould split as,hjklpwords,and numbers,67890cinihilipilification, supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinauA"; "mix"; "of"; "spacesk"; "and"; "cohould"; "split"; "as,hjklpwords,and"; "numbers,67890cinihilipilification,"; "supercalifragilisticexpialidocious"])
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 "floccinaucinihilipilificateion,commasingf" (Words ["floccinaucinihilipilificateion"; "commasingf"])
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 "hanhdlA" (Count 5L)
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 "supercalifragias,ds,andlisticexpialidolcious" (Words ["supercalifragias"; "ds"; "andlisticexpialidolcious"])
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 "Testing with spaceanA mix of spacesk and cohould split as,ds,and numbers,6A nbormal sentence with whtitespaces and no commas7890d,s, commas and odd-order lowercase letters like a, bdf, hjklp" (Words ["Testing"; "with"; "spaceanA"; "mix"; "of"; "spacesk"; "and"; "cohould"; "split"; "as,ds,and"; "numbers,6A"; "nbormal"; "sentence"; "with"; "whtitespaces"; "and"; "no"; "commas7890d,s,"; "commas"; "and"; "odd-order"; "lowercase"; "letters"; "like"; "a,"; "bdf,"; "hjklp"])
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 "noommaswOWbbXmas,a" (Words ["noommaswOWbbXmas"; "a"])
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 "cmomamas" (Count 0L)
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 "hanhdlA normal sentence with whitespaces and no floccinaucinihilipilificateion,cosinges" (Words ["hanhdlA"; "normal"; "sentence"; "with"; "whitespaces"; "and"; "no"; "floccinaucinihilipilificateion,cosinges"])
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)]numbgqersthhis, \n" (Words ["Python"; "3.9.7"; "(default,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "bit"; "(AMD64)]numbgqersthhis,"])
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 "whitespaces" (Count 3L)
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 "64" (Count 0L)
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 "Python" (Count 3L)
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 "A mix of spaceswithds,a90th" (Words ["A"; "mix"; "of"; "spaceswithds,a90th"])
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 "prasseed" (Count 3L)
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 "normabishouldtl" (Count 8L)
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 "Python 3.9.7 (defaultA nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious, Sep 26 2021, 08:14:53) [MSC v.191v6 64 bit (AMD64)] \n" (Words ["Python"; "3.9.7"; "(defaultA"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinaucinihilipilificateion,p"; "supercalifragilisticexpialidocious,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.191v6"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 "A nice list of words like antidisestabclishmentarianism, pneumonoultramicroscspaceskon, supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestabclishmentarianism,"; "pneumonoultramicroscspaceskon,"; "supercalifragilisticexpialidocious"])
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 "tluitst" (Count 4L)
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 "hjyklpzryebaproyqtmq." (Count 10L)
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)]numbA nice list of words like antidisestablishmentaroianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidociousersthhis, \n" (Words ["Python"; "3.9.7"; "(default,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "bit"; "(AMD64)]numbA"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentaroianism,"; "pneumonoultramicroscopicsilicovolcanoconsiosis,"; "floccinaucinihilipilificateion,p"; "supercalifragilisticexpialidociousersthhis,"])
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 "texxt" (Count 4L)
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 "A nice list of words like antidisestablishmentarianism, pneumonousltramicroscopicsilicovolcanoconsniosis, floccinaucinihilipilificateion,phanhdlAdocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonousltramicroscopicsilicovolcanoconsniosis,"; "floccinaucinihilipilificateion,phanhdlAdocious"])
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 "s,A mix of spaces and commas like this,should split as,words,and numbers like 12345,67890textnd" (Words ["s,A"; "mix"; "of"; "spaces"; "and"; "commas"; "like"; "this,should"; "split"; "as,words,and"; "numbers"; "like"; "12345,67890textnd"])
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 "and,only" (Words ["and"; "only"])
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 "A mix of spaceshanhdlA normal sentence with whitespaces and no floccinaucinihilipilificateion,cosing and commas like this,sho uld split as,words,and n,umbersthhis, like 12345,678900" (Words ["A"; "mix"; "of"; "spaceshanhdlA"; "normal"; "sentence"; "with"; "whitespaces"; "and"; "no"; "floccinaucinihilipilificateion,cosing"; "and"; "commas"; "like"; "this,sho"; "uld"; "split"; "as,words,and"; "n,umbersthhis,"; "like"; "12345,678900"])
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 "0s,A mix of spaces and commas like this,should split as,words,and numbers like 12345,67890textnd8:1:53)" (Words ["0s,A"; "mix"; "of"; "spaces"; "and"; "commas"; "like"; "this,should"; "split"; "as,words,and"; "numbers"; "like"; "12345,67890textnd8:1:53)"])
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 "jwzfxwpfxysupercalifragilistiicexpiali1esd;2345,67890ciousqkiaUTtCDfe" (Words ["jwzfxwpfxysupercalifragilistiicexpiali1esd;2345"; "67890ciousqkiaUTtCDfe"])
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 "A nice list of words like antidisestablishmentarianism, pneumonousltramicroscopicsilicovolcanoconsniosis, floccinaucinihilipilificateionospacesnthxdkazwhvui,antidisestNoneablishmentaroianism,,phanhdlAdocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonousltramicroscopicsilicovolcanoconsniosis,"; "floccinaucinihilipilificateionospacesnthxdkazwhvui,antidisestNoneablishmentaroianism,,phanhdlAdocious"])
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 "numbers" (Count 3L)
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 "sentencpneumonoultrnamicroscopicsilicovolcainoconsiosis,e" (Words ["sentencpneumonoultrnamicroscopicsilicovolcainoconsiosis"; "e"])
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 "spaceswithds,a90th" (Words ["spaceswithds"; "a90th"])
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 "uld" (Count 2L)
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 "A mix of spacesk and cohould split as,hjklpwords,and snumbers,6A normal sentencspacese with whtitespaces and no cosmmas7890" (Words ["A"; "mix"; "of"; "spacesk"; "and"; "cohould"; "split"; "as,hjklpwords,and"; "snumbers,6A"; "normal"; "sentencspacese"; "with"; "whtitespaces"; "and"; "no"; "cosmmas7890"])
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 "mnumbers" (Count 3L)
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 "hanhdlA normal sentence with whitespaces and no floccinaucinihilipilificateion,commasingos" (Words ["hanhdlA"; "normal"; "sentence"; "with"; "whitespaces"; "and"; "no"; "floccinaucinihilipilificateion,commasingos"])
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 "v.191v6" (Count 2L)
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 "sh(defaultas,words,and,oulsupercalifragilisticexpionlyed!lowercasevhllxblxyqvali1esd;2345,67890ciousd" (Words ["sh(defaultas"; "words"; "and"; "oulsupercalifragilisticexpionlyed!lowercasevhllxblxyqvali1esd;2345"; "67890ciousd"])
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 "owenweA" (Count 1L)
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 "aUUTtCDDfe" (Count 2L)
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 "supercalifragilistiicexpiali1esd;2345,67aUTtCDfeus" (Words ["supercalifragilistiicexpiali1esd;2345"; "67aUTtCDfeus"])
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 "cohoul" (Count 2L)
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 "hanmhdlA normial sentence with whitespaces and no floccinaucinihilipilificateion,commasingf" (Words ["hanmhdlA"; "normial"; "sentence"; "with"; "whitespaces"; "and"; "no"; "floccinaucinihilipilificateion,commasingf"])
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 "Pythnlbormalon" (Count 8L)
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 "cmomams" (Count 0L)
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 "s,and" (Words ["s"; "and"])
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 "eZWOhasSCSmTx" (Count 2L)
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 "noommasmas,aqvv" (Words ["noommasmas"; "aqvv"])
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 "whitejwzfxwpfxyqkiaUTtCkDfespaces" (Count 12L)
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 "A normal sentence with whitespacpes andamicroscopicsilicovolcanoconsiosis, noommas" (Words ["A"; "normal"; "sentence"; "with"; "whitespacpes"; "andamicroscopicsilicovolcanoconsiosis,"; "noommas"])
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 "supercalifragilisticexpi" (Count 9L)
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 "erros" (Count 2L)
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 "A nice luist of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, flocciantThisficateion, supercalifragilisticexpialidolcious" (Words ["A"; "nice"; "luist"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "flocciantThisficateion,"; "supercalifragilisticexpialidolcious"])
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 "odd-order" (Count 5L)
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 "08:14:53s,A)" (Words ["08:14:53s"; "A)"])
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 "supercalifragilisticexpiali1esd;2345,67890A nice list of words lipneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supercalifragilisticexpialidociouscioubits" (Words ["supercalifragilisticexpiali1esd;2345,67890A"; "nice"; "list"; "of"; "words"; "lipneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinaucinihilipilification,"; "supercalifragilisticexpialidociouscioubits"])
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 "hanhdlA normial sentence with whitespaces and no floccinaucinihilipilificateion,commasingfNone" (Words ["hanhdlA"; "normial"; "sentence"; "with"; "whitespaces"; "and"; "no"; "floccinaucinihilipilificateion,commasingfNone"])
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 "A nice list of words like antidisestaxpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestaxpialidocious"])
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 "hanhdlA normial sentence with whitespaAces and no floccinaucinihilipilificateion,commasing" (Words ["hanhdlA"; "normial"; "sentence"; "with"; "whitespaAces"; "and"; "no"; "floccinaucinihilipilificateion,commasing"])
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilificateion, supercalifragilisticexpialideocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinaucinihilipilificateion,"; "supercalifragilisticexpialideocious"])
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 "aUTtTCDfe" (Count 2L)
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 "ihandlingnput" (Count 8L)
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 "A mix of swepacesk and cohould split as,hjklpwords,and snumbers,6A normal sentencspacese with whtitespaces and no cosmmas7890" (Words ["A"; "mix"; "of"; "swepacesk"; "and"; "cohould"; "split"; "as,hjklpwords,and"; "snumbers,6A"; "normal"; "sentencspacese"; "with"; "whtitespaces"; "and"; "no"; "cosmmas7890"])
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 "onlyed!vhlllxbdlxyqv" (Count 14L)
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 "floccinaucinihilipilificateion,phanhdlAdocious" (Words ["floccinaucinihilipilificateion"; "phanhdlAdocious"])
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 "A nospaceswithds,a90thrmal seentence with whitespacpes and noommas" (Words ["A"; "nospaceswithds,a90thrmal"; "seentence"; "with"; "whitespacpes"; "and"; "noommas"])
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 "Tesrametercohould" (Count 6L)
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 "antidhanhdlAhmentarianism,0" (Words ["antidhanhdlAhmentarianism"; "0"])
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 "A nice list of words like antidisestablishmentaroianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidoci" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentaroianism,"; "pneumonoultramicroscopicsilicovolcanoconsiosis,"; "floccinaucinihilipilificateion,p"; "supercalifragilisticexpialidoci"])
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 "spaceshanhdslA" (Count 6L)
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 "A niA normal sentennce with whitespaces and noommasce list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious" (Words ["A"; "niA"; "normal"; "sentennce"; "with"; "whitespaces"; "and"; "noommasce"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconsiosis,"; "floccinaucinihilipilificateion,p"; "supercalifragilisticexpialidocious"])
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 "08:14:53s,A1)" (Words ["08:14:53s"; "A1)"])
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 "2onlyed!lowercasevhllxblxyqv6" (Count 14L)
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 "s,A" (Words ["s"; "A"])
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 "bdhsUoS" (Count 3L)
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 "A niA normal sentence with whitespaces and nfhhj,eion,p supercalifragilisticexpialidocious" (Words ["A"; "niA"; "normal"; "sentence"; "with"; "whitespaces"; "and"; "nfhhj,eion,p"; "supercalifragilisticexpialidocious"])
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilifiA mix of spaces and commas like this,should split as,word s,and numbers like 12345,67890cateion,phanhdlAidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconsiosis,"; "floccinaucinihilipilifiA"; "mix"; "of"; "spaces"; "and"; "commas"; "like"; "this,should"; "split"; "as,word"; "s,and"; "numbers"; "like"; "12345,67890cateion,phanhdlAidocious"])
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 "Testing with spacsupercalifragilisticexpiali12345,67890ciouses, commas and odd-porder lowercase letters like a, bdf, hjklp" (Words ["Testing"; "with"; "spacsupercalifragilisticexpiali12345,67890ciouses,"; "commas"; "and"; "odd-porder"; "lowercase"; "letters"; "like"; "a,"; "bdf,"; "hjklp"])
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 "hjkllp" (Count 5L)
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 "This text contains no whitespaces but has commas,a persupercalifragias,ds,andlisticexpialidolcious,iod, and  odd-orspacesc,der lowercase letters such as bd, fhhj, and nprtvxz" (Words ["This"; "text"; "contains"; "no"; "whitespaces"; "but"; "has"; "commas,a"; "persupercalifragias,ds,andlisticexpialidolcious,iod,"; "and"; "odd-orspacesc,der"; "lowercase"; "letters"; "such"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 "e" (Count 0L)
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 "antidisestaxpialidocious" (Count 8L)
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 "odd-ordkkrer" (Count 6L)
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 "A mix of spacesk a nd cohould split as,words,and numbers,67890" (Words ["A"; "mix"; "of"; "spacesk"; "a"; "nd"; "cohould"; "split"; "as,words,and"; "numbers,67890"])
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 "whitespaAces" (Count 3L)
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 "A mix of swepacesk a nd cohould split as,hjklpwords,and snumbers,6A normal sentencspacese with whtitespaces and no cosmmas7890" (Words ["A"; "mix"; "of"; "swepacesk"; "a"; "nd"; "cohould"; "split"; "as,hjklpwords,and"; "snumbers,6A"; "normal"; "sentencspacese"; "with"; "whtitespaces"; "and"; "no"; "cosmmas7890"])
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 "64hjkllp" (Count 5L)
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 "floccinaucinihilipspaces,ilificateion,p" (Words ["floccinaucinihilipspaces"; "ilificateion"; "p"])
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 "A mix of spacesk and coentence with whtitespaces and no commas7890" (Words ["A"; "mix"; "of"; "spacesk"; "and"; "coentence"; "with"; "whtitespaces"; "and"; "no"; "commas7890"])
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 "anantidisesttheblishmentarianism,tThis" (Words ["anantidisesttheblishmentarianism"; "tThis"])
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 "A nice luist of words like antidisestablishmensupercalifragilisticexpialidociousersthhis,tarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccificateion, supercalifragilisticexpialidolcious" (Words ["A"; "nice"; "luist"; "of"; "words"; "like"; "antidisestablishmensupercalifragilisticexpialidociousersthhis,tarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccificateion,"; "supercalifragilisticexpialidolcious"])
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 "commasA" (Count 0L)
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 "like,antidisestablishmentaroianism,None" (Words ["like"; "antidisestablishmentaroianism"; "None"])
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 "spaceswithdalidociousilicovolcanoconiosis,s,a90th" (Words ["spaceswithdalidociousilicovolcanoconiosis"; "s"; "a90th"])
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 "08:14:53)rma" (Count 1L)
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 "TesThis text contaA nice list of words like antidisestablishmentaroianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidociousins no whitespaces but has commas,a period, and  odd-order lowercase letters such as bd, fhhj, and nprtvxzting error handling when None is prasseed as the input parasentencnnemeter" (Words ["TesThis"; "text"; "contaA"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentaroianism,"; "pneumonoultramicroscopicsilicovolcanoconsiosis,"; "floccinaucinihilipilificateion,p"; "supercalifragilisticexpialidociousins"; "no"; "whitespaces"; "but"; "has"; "commas,a"; "period,"; "and"; "odd-order"; "lowercase"; "letters"; "such"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxzting"; "error"; "handling"; "when"; "None"; "is"; "prasseed"; "as"; "the"; "input"; "parasentencnnemeter"])
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 "oweneweA" (Count 1L)
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 "odd-orspacesc,der" (Words ["odd-orspacesc"; "der"])
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 "Pythdon 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)] \n" (Words ["Pythdon"; "3.9.7"; "(default,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 "fFbQ" (Count 2L)
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 "eYCWxHSAHY" (Count 1L)
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 "error" (Count 3L)
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 "ek!manA mix of spacesk and cohould split as,ds,and numbers,6A nbormal sentence witdh whtitespaces and no commas7890d,,rkk" (Words ["ek!manA"; "mix"; "of"; "spacesk"; "and"; "cohould"; "split"; "as,ds,and"; "numbers,6A"; "nbormal"; "sentence"; "witdh"; "whtitespaces"; "and"; "no"; "commas7890d,,rkk"])
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 "anA mix of spacesk and cohould split as,ds,and numbers,6A nbormal sentence with whtitespaces atluitstnd no commas7890d,teaxxt" (Words ["anA"; "mix"; "of"; "spacesk"; "and"; "cohould"; "split"; "as,ds,and"; "numbers,6A"; "nbormal"; "sentence"; "with"; "whtitespaces"; "atluitstnd"; "no"; "commas7890d,teaxxt"])
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinauA mix of spacesk and cohould split as,hjklpwords,and numbers,67890cinihilipilification, supercalifrspacesupercalifragilisticexpialidocious64,agilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinauA"; "mix"; "of"; "spacesk"; "and"; "cohould"; "split"; "as,hjklpwords,and"; "numbers,67890cinihilipilification,"; "supercalifrspacesupercalifragilisticexpialidocious64,agilisticexpialidocious"])
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 "A A mix of antidisestatheblishmentarianism,0nice list of words like antidisestabcolishmentarianism, pneumonoultramicroscspaceskon, supercalifragilisticexpialidocious" (Words ["A"; "A"; "mix"; "of"; "antidisestatheblishmentarianism,0nice"; "list"; "of"; "words"; "like"; "antidisestabcolishmentarianism,"; "pneumonoultramicroscspaceskon,"; "supercalifragilisticexpialidocious"])
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 "that,jgKFmqluVX" (Words ["that"; "jgKFmqluVX"])
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 "266" (Count 0L)
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 "eYCWxlaucinihilipilitficateion,SAHY" (Words ["eYCWxlaucinihilipilitficateion"; "SAHY"])
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccoinaucinihilipilificateion,p supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconsiosis,"; "floccoinaucinihilipilificateion,p"; "supercalifragilisticexpialidocious"])
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 "(defaultAanti" (Count 6L)
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 "parameterPython 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)] \n" (Words ["parameterPython"; "3.9.7"; "(default,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 "bu" (Count 1L)
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 "supercaagilisticexpi" (Count 6L)
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 "A nice list of words like anetidisestablishmentarianism, pneumonoultramicroscopicsiilicovolcanoconiosis, floccinaucinihilipilificateion, supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "anetidisestablishmentarianism,"; "pneumonoultramicroscopicsiilicovolcanoconiosis,"; "floccinaucinihilipilificateion,"; "supercalifragilisticexpialidocious"])
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 "A nice list ofo words like antidisestablishmentaroianism, pneumonoultramiTestingcroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "ofo"; "words"; "like"; "antidisestablishmentaroianism,"; "pneumonoultramiTestingcroscopicsilicovolcanoconsiosis,"; "floccinaucinihilipilificateion,p"; "supercalifragilisticexpialidocious"])
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 "A nice list of words like antidisestablistrrf.vphhmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,phanhdlAidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablistrrf.vphhmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconsiosis,"; "floccinaucinihilipilificateion,phanhdlAidocious"])
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 "aUTtCDnumbers,6Afe" (Words ["aUTtCDnumbers"; "6Afe"])
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 "wwitdhhitespaAces" (Count 6L)
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 "anantidisesttheblishmentarianism,tThimplizuvx;zs" (Words ["anantidisesttheblishmentarianism"; "tThimplizuvx;zs"])
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 "(defanti" (Count 4L)
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 "onalyedjp!vspacesxblxyqv" (Count 12L)
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 "as,words,a" (Words ["as"; "words"; "a"])
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 "A normal sentence with white spacpes and noommas" (Words ["A"; "normal"; "sentence"; "with"; "white"; "spacpes"; "and"; "noommas"])
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 "jpnormalA nospaceswithds,a90thrmal seentence with whitespacpes and noommas" (Words ["jpnormalA"; "nospaceswithds,a90thrmal"; "seentence"; "with"; "whitespacpes"; "and"; "noommas"])
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 "sentencpneumonoultramicroscopiccsilicovolcanoconsiosis,e" (Words ["sentencpneumonoultramicroscopiccsilicovolcanoconsiosis"; "e"])
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 "spacesk" (Count 1L)
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 "odd-rorder" (Count 6L)
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 "aUTtCDefe" (Count 2L)
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 "ce with whitespacpes and noommasmas,a" (Words ["ce"; "with"; "whitespacpes"; "and"; "noommasmas,a"])
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 "suchsupercalifragilistiicexpiali1esd;2345,67aUTtCsDfeus" (Words ["suchsupercalifragilistiicexpiali1esd;2345"; "67aUTtCsDfeus"])
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 "cohomplizuvx;pzuld" (Count 10L)
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 "A normal sentencPython 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidthxdkazwhvui,ocious bit (AMD64)]numbersthhis, \ne with whtitespaces and no commas" (Words ["A"; "normal"; "sentencPython"; "3.9.7"; "(default,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconsiosis,"; "floccinaucinihilipilificateion,p"; "supercalifragilisticexpialidthxdkazwhvui,ocious"; "bit"; "(AMD64)]numbersthhis,"; "e"; "with"; "whtitespaces"; "and"; "no"; "commas"])
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 "08andTesting:14:53)rma" (Count 5L)
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 "antidisestablishmentariA mix of spaces and commas like this,should split as,words,and numbers like 1234A nice list ofo words like antidisestablishmentaroianism, pneumonoultramiTestingcroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious5,67890anoism,eweA" (Words ["antidisestablishmentariA"; "mix"; "of"; "spaces"; "and"; "commas"; "like"; "this,should"; "split"; "as,words,and"; "numbers"; "like"; "1234A"; "nice"; "list"; "ofo"; "words"; "like"; "antidisestablishmentaroianism,"; "pneumonoultramiTestingcroscopicsilicovolcanoconsiosis,"; "floccinaucinihilipilificateion,p"; "supercalifragilisticexpialidocious5,67890anoism,eweA"])
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 "noommammsupercalifrspacesupercalifragilisticexpialidocious64,agilisticexpialidociouss" (Words ["noommammsupercalifrspacesupercalifragilisticexpialidocious64"; "agilisticexpialidociouss"])
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilificateion,pi supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinaucinihilipilificateion,pi"; "supercalifragilisticexpialidocious"])
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 "eJhmlrros" (Count 4L)
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 "xdkJhml" (Count 4L)
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 "eYCWxHSAHHY" (Count 1L)
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 "spaceanA" (Count 2L)
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 "split" (Count 3L)
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 "sswepacesk" (Count 1L)
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 "Python 3.9.7 (default, Sep 26 202Nonee!m,r1, 08:14:53) [MSC v.1916 64 bit (AMD64)] \n" (Words ["Python"; "3.9.7"; "(default,"; "Sep"; "26"; "202Nonee!m,r1,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcnoommasdf,anoconiosis, floccinaucinihilipilificateion,p fragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcnoommasdf,anoconiosis,"; "floccinaucinihilipilificateion,p"; "fragilisticexpialidocious"])
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 "SAHY" (Count 0L)
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 "atluitstnd" (Count 6L)
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 "this,shjgKaantindisestablishmentarieanoism,ndFmqluVXoulld" (Words ["this"; "shjgKaantindisestablishmentarieanoism"; "ndFmqluVXoulld"])
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 "12345,67890text" (Words ["12345"; "67890text"])
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 "2lipneumonoultramicroscopicsilicovolcanthperiod,his,6" (Words ["2lipneumonoultramicroscopicsilicovolcanthperiod"; "his"; "6"])
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 "spaceA nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidociouss" (Words ["spaceA"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconsiosis,"; "floccinaucinihilipilificateion,p"; "supercalifragilisticexpialidociouss"])
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 "A mix of spacesk apnd cohould split as,words,and numbers,67890th" (Words ["A"; "mix"; "of"; "spacesk"; "apnd"; "cohould"; "split"; "as,words,and"; "numbers,67890th"])
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 "A nice list of words like antidisest,ablishmentarianism, pneumonoultr amicrosclopicsilicovolcanoconsiosis, floificateion,phanhdlAidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisest,ablishmentarianism,"; "pneumonoultr"; "amicrosclopicsilicovolcanoconsiosis,"; "floificateion,phanhdlAidocious"])
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 "pneumonouoltr" (Count 6L)
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 "xdkazwhvui" (Count 5L)
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 "e!m,r" (Words ["e!m"; "r"])
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 "A mix of swepacesk a nd cohould split as,hjklpwords,and snumbers,6A normal sentencsepacese with whtitespaces and no cosmmas7890" (Words ["A"; "mix"; "of"; "swepacesk"; "a"; "nd"; "cohould"; "split"; "as,hjklpwords,and"; "snumbers,6A"; "normal"; "sentencsepacese"; "with"; "whtitespaces"; "and"; "no"; "cosmmas7890"])
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 "thisl,shoulld" (Words ["thisl"; "shoulld"])
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 "supercal3ifragilistiicexpiali1esd;2345,67aUTtCDfeus" (Words ["supercal3ifragilistiicexpiali1esd;2345"; "67aUTtCDfeus"])
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 "noormal" (Count 3L)
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 "xdkazwvui" (Count 4L)
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 "floccinaucinihilipilificateion,commasingos" (Words ["floccinaucinihilipilificateion"; "commasingos"])
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)]numbA nice list of words like antidisestablishmentaroianism, pneumonoultramicroscopicsileicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidociousersthhis, \n" (Words ["Python"; "3.9.7"; "(default,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "bit"; "(AMD64)]numbA"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentaroianism,"; "pneumonoultramicroscopicsileicovolcanoconsiosis,"; "floccinaucinihilipilificateion,p"; "supercalifragilisticexpialidociousersthhis,"])
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 "sent12345,67890encnne" (Words ["sent12345"; "67890encnne"])
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 "contaA" (Count 2L)
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 "Pytholipneumonoiultramicroscopicsilicovolcanoconiosis,n" (Words ["Pytholipneumonoiultramicroscopicsilicovolcanoconiosis"; "n"])
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 "as,ds,and" (Words ["as"; "ds"; "and"])
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 "A nice list of words laucinihilipilificateion, supercalifragilistaicexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "laucinihilipilificateion,"; "supercalifragilistaicexpialidocious"])
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 "aspaceanAntidisestaxpialinospaceswithds,a90thrmaldocious" (Words ["aspaceanAntidisestaxpialinospaceswithds"; "a90thrmaldocious"])
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 "supercalifragilisticexpiali12345,6sA" (Words ["supercalifragilisticexpiali12345"; "6sA"])
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 "aUUTtCA A mix of antidisestatheblishmentarianism,0nice list of words like antidisestabcolishmentarianism, pneumonoultramicroscspaceskon, supercalifragilisticexpialidociousDfe" (Words ["aUUTtCA"; "A"; "mix"; "of"; "antidisestatheblishmentarianism,0nice"; "list"; "of"; "words"; "like"; "antidisestabcolishmentarianism,"; "pneumonoultramicroscspaceskon,"; "supercalifragilisticexpialidociousDfe"])
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 "xdkazwhvanAui" (Count 6L)
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 "nsoommamms" (Count 1L)
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 "lsupercalifragias,ds,andlisticexpialidolcious" (Words ["lsupercalifragias"; "ds"; "andlisticexpialidolcious"])
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 "nd" (Count 2L)
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 "supercalifragilistiiPythdoncexpiali1esd;2345,67aUTtCDfeus" (Words ["supercalifragilistiiPythdoncexpiali1esd;2345"; "67aUTtCDfeus"])
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 "A mix of spacesk and cohould split as,words,sand numbers,67890" (Words ["A"; "mix"; "of"; "spacesk"; "and"; "cohould"; "split"; "as,words,sand"; "numbers,67890"])
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 "A nice luist of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, flocciantThisficateion, supercalifragilisticexpiialidolcious" (Words ["A"; "nice"; "luist"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "flocciantThisficateion,"; "supercalifragilisticexpiialidolcious"])
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 "white" (Count 2L)
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 "hhjklpzryoebaproyqtmq." (Count 11L)
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 "antidisestablishmentariA mix of spaces and commas like this,should split as,words,and numbers like 1234A nice list ofo words like antidisestablishmentaroianism, pneumonoultramiTestingcroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateexpialidocious5,67890anoism,eweA" (Words ["antidisestablishmentariA"; "mix"; "of"; "spaces"; "and"; "commas"; "like"; "this,should"; "split"; "as,words,and"; "numbers"; "like"; "1234A"; "nice"; "list"; "ofo"; "words"; "like"; "antidisestablishmentaroianism,"; "pneumonoultramiTestingcroscopicsilicovolcanoconsiosis,"; "floccinaucinihilipilificateexpialidocious5,67890anoism,eweA"])
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilificateion,p  supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinaucinihilipilificateion,p"; "supercalifragilisticexpialidocious"])
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 "This text contains no whitespaces but has commas,a period, and  odd-orspacesc,der loA mix of spaces and commas like this,should split as,words,and numbers like 12345,67890textwercase lett ers such as bd, fhhj, and nprtvxz" (Words ["This"; "text"; "contains"; "no"; "whitespaces"; "but"; "has"; "commas,a"; "period,"; "and"; "odd-orspacesc,der"; "loA"; "mix"; "of"; "spaces"; "and"; "commas"; "like"; "this,should"; "split"; "as,words,and"; "numbers"; "like"; "12345,67890textwercase"; "lett"; "ers"; "such"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 "A nice list of words like antidisestablishmentarianism, pneumonoultramicramicrosclopicsilicovolcanoconsiosis,oscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicramicrosclopicsilicovolcanoconsiosis,oscopicsilicovolcanoconsiosis,"; "floccinaucinihilipilificateion,p"; "supercalifragilisticexpialidocious"])
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 "A mix olipneumonoultramicroscopics,iliscovolcanoconiosis,f spaces and commas like this,shoulld split as,words,ers like 12345,67890" (Words ["A"; "mix"; "olipneumonoultramicroscopics,iliscovolcanoconiosis,f"; "spaces"; "and"; "commas"; "like"; "this,shoulld"; "split"; "as,words,ers"; "like"; "12345,67890"])
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 "dodd-order" (Count 6L)
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 "nfhnhj,eion,p" (Words ["nfhnhj"; "eion"; "p"])
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 "TA normal sentence with whitespacpes andamicroscopicsilicovolcanoconsiosis, noommashis" (Words ["TA"; "normal"; "sentence"; "with"; "whitespacpes"; "andamicroscopicsilicovolcanoconsiosis,"; "noommashis"])
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 "A maix of spaces and commascommasidisestatheblishmentarianism, like thids,should split as,word s,and numbers like 12345,67890" (Words ["A"; "maix"; "of"; "spaces"; "and"; "commascommasidisestatheblishmentarianism,"; "like"; "thids,should"; "split"; "as,word"; "s,and"; "numbers"; "like"; "12345,67890"])
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 "ABCDEF" (Count 0L)
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 "aaaBbccDd" (Count 2L)
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 "$%^&*()_+" (Count 0L)
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 "ABC" (Count 0L)
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 "Testing error handling when None is passedp as the input parameter" (Words ["Testing"; "error"; "handling"; "when"; "None"; "is"; "passedp"; "as"; "the"; "input"; "parameter"])
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 "Python 3.9.7 (dshouldefault, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)] \n" (Words ["Python"; "3.9.7"; "(dshouldefault,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 "llik" (Count 2L)
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 "A mix of spaces and commas a,like this,should split as,words,and numbers like 12345,67890" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "a,like"; "this,should"; "split"; "as,words,and"; "numbers"; "like"; "12345,67890"])
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 "Testing Jhmlerror handling when None is passed as the input parametter" (Words ["Testing"; "Jhmlerror"; "handling"; "when"; "None"; "is"; "passed"; "as"; "the"; "input"; "parametter"])
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 "A normal sentand,s" (Words ["A"; "normal"; "sentand,s"])
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 "lowercase" (Count 2L)
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 "Testing Jhmlerror handling when Nod as the input parametter" (Words ["Testing"; "Jhmlerror"; "handling"; "when"; "Nod"; "as"; "the"; "input"; "parametter"])
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC vparameter.1916 64 bit (AMD64)] \n" (Words ["Python"; "3.9.7"; "(default,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "vparameter.1916"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 "This text contains no whitespaces but has  commas,a period, and  odd-order lowercase letters such as bd, fhhj, and nprtvxz" (Words ["This"; "text"; "contains"; "no"; "whitespaces"; "but"; "has"; "commas,a"; "period,"; "and"; "odd-order"; "lowercase"; "letters"; "such"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 "ABCDEFJhmlerrorG" (Count 5L)
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 "Python 3.9.7 (dshouldefault, Sep 26 2021, 08:14:53) [MSC v.1916  64 bit (AMD64)] \n" (Words ["Python"; "3.9.7"; "(dshouldefault,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 "A norma,l se(default,ntand,s" (Words ["A"; "norma,l"; "se(default,ntand,s"])
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 "This alwso has no whitespaces, but only has commas like, this, and, that, so we should split on commas" (Words ["This"; "alwso"; "has"; "no"; "whitespaces,"; "but"; "only"; "has"; "commas"; "like,"; "this,"; "and,"; "that,"; "so"; "we"; "should"; "split"; "on"; "commas"])
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 "A nice list of words like anblxyqvlipilification, supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "anblxyqvlipilification,"; "supercalifragilisticexpialidocious"])
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 "A mix of spaces and commas a,like this,should split as,wo(default,rds,and numbers like 12345,67890" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "a,like"; "this,should"; "split"; "as,wo(default,rds,and"; "numbers"; "like"; "12345,67890"])
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinaucinihilipilification,"; "supertcalifragilisticexpialidocious"])
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 "spaccommases" (Count 1L)
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 "Testing with spaces, commas and d-order lowercase letters like a, bdf, hjklp" (Words ["Testing"; "with"; "spaces,"; "commas"; "and"; "d-order"; "lowercase"; "letters"; "like"; "a,"; "bdf,"; "hjklp"])
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 "norma,l" (Words ["norma"; "l"])
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 "A norma,l ase(default,ntand,s" (Words ["A"; "norma,l"; "ase(default,ntand,s"])
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 "spacmases" (Count 1L)
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 "A nice list of words like antidisestablishmentarianism, pneumono supertcalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumono"; "supertcalifragilisticexpialidocious"])
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 "This also has n26o whitespaces, but only has commas like, this, and, that, so we should split on commas" (Words ["This"; "also"; "has"; "n26o"; "whitespaces,"; "but"; "only"; "has"; "commas"; "like,"; "this,"; "and,"; "that,"; "so"; "we"; "should"; "split"; "on"; "commas"])
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 "Testing with spsos, commas and d-order lowercase letters like a, bdf, hjklp" (Words ["Testing"; "with"; "spsos,"; "commas"; "and"; "d-order"; "lowercase"; "letters"; "like"; "a,"; "bdf,"; "hjklp"])
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 "normsplita,l" (Words ["normsplita"; "l"])
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 "A nice list of words like antidisestablishmentarianism, pneumono supertcalifragilisticeA nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilisticexpialidociousxpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumono"; "supertcalifragilisticeA"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinaucinihilipilification,"; "supertcalifragilisticexpialidociousxpialidocious"])
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 "Testing with spaces, commas and odd-oerrorrder lowercase letters like a, bdf, hjklp" (Words ["Testing"; "with"; "spaces,"; "commas"; "and"; "odd-oerrorrder"; "lowercase"; "letters"; "like"; "a,"; "bdf,"; "hjklp"])
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 "A mix of spaces and commas a,like this,should sspa45,67890" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "a,like"; "this,should"; "sspa45,67890"])
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 "sspa45,67890" (Words ["sspa45"; "67890"])
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 "3.9.7" (Count 0L)
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 "Python 3.9.7 (defau 2021, 08:14:53) [MSC vparameter.1916 64 bit (AMD64)] \n" (Words ["Python"; "3.9.7"; "(defau"; "2021,"; "08:14:53)"; "[MSC"; "vparameter.1916"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 "has" (Count 1L)
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 "Testing Jhmlerror handling when None is psed as the input parametter" (Words ["Testing"; "Jhmlerror"; "handling"; "when"; "None"; "is"; "psed"; "as"; "the"; "input"; "parametter"])
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 "Nodtext" (Count 4L)
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 "contains" (Count 3L)
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 "Nodte2021,xt" (Words ["Nodte2021"; "xt"])
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 "nprtvxz" (Count 7L)
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 "xdkkazwhui" (Count 4L)
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 "Nodte22021,xt" (Words ["Nodte22021"; "xt"])
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 "n26o" (Count 1L)
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 "Testing with spaces, commas and odid-order lowercase letters like a, bdf, hjklp" (Words ["Testing"; "with"; "spaces,"; "commas"; "and"; "odid-order"; "lowercase"; "letters"; "like"; "a,"; "bdf,"; "hjklp"])
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 "odid-order" (Count 5L)
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 "Python 3.9.7 (dshouldefault, Sep 26 2021, 08:14:53) [MSC v.1916 64  (AMD64)] \n" (Words ["Python"; "3.9.7"; "(dshouldefault,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "(AMD64)]"])
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 "Testinaserror handling when None is passed as the input parametter" (Words ["Testinaserror"; "handling"; "when"; "None"; "is"; "passed"; "as"; "the"; "input"; "parametter"])
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 "Nodteand021,xt" (Words ["Nodteand021"; "xt"])
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 "odd-oerrorrder" (Count 8L)
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 "Testing with spsos, commas and d-order lowercase letters like a, bdfsupercalifragilisticexpialidocious, hjklp" (Words ["Testing"; "with"; "spsos,"; "commas"; "and"; "d-order"; "lowercase"; "letters"; "like"; "a,"; "bdfsupercalifragilisticexpialidocious,"; "hjklp"])
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 "Python 3.9.7 (defau 2021, 08:14:53) [MSC vparamete bit (AMD64)] \n" (Words ["Python"; "3.9.7"; "(defau"; "2021,"; "08:14:53)"; "[MSC"; "vparamete"; "bit"; "(AMD64)]"])
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 "A mix of spaces and commas a,like this,should sspa45,67spsos,890" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "a,like"; "this,should"; "sspa45,67spsos,890"])
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 "rerror" (Count 4L)
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 "vparamete" (Count 4L)
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 "3.99.7" (Count 0L)
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 "A mix of spaces and commas a,like this,should sspaA45,67spsos,890" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "a,like"; "this,should"; "sspaA45,67spsos,890"])
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 "Testing swith spaces, commas and d-orderbsdf, hjklp" (Words ["Testing"; "swith"; "spaces,"; "commas"; "and"; "d-orderbsdf,"; "hjklp"])
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 "A mix of spaces and commas a,likme this,should sspaA45,67spsos,890" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "a,likme"; "this,should"; "sspaA45,67spsos,890"])
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 "sentand,s" (Words ["sentand"; "s"])
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 "Python 3.9.7 (default, Sep 26 2:14:53) [MSC v.1916 64 bit (AMD64)] \n" (Words ["Python"; "3.9.7"; "(default,"; "Sep"; "26"; "2:14:53)"; "[MSC"; "v.1916"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 "ase(defwhitespaces,ault,ntand,s" (Words ["ase(defwhitespaces"; "ault"; "ntand"; "s"])
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 "xvparameter.1916dkazwhvui" (Count 10L)
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 "Python 3.9.7 (dshouldeffault, Sep 126 2021, 08:14:53) [MSC v.1916  64 bit (AMD64)] \n" (Words ["Python"; "3.9.7"; "(dshouldeffault,"; "Sep"; "126"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 "2021" (Count 0L)
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 "A mix of spaces and commas a,like this,should split as,wo(default,rds,a1nd numbers like 12345,67890" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "a,like"; "this,should"; "split"; "as,wo(default,rds,a1nd"; "numbers"; "like"; "12345,67890"])
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 "This text contains no whitespaces but has  commas,a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvxz" (Words ["This"; "text"; "contains"; "no"; "whitespaces"; "but"; "has"; "commas,a"; "period,"; "anad"; "odd-order"; "lowercase"; "letters"; "such"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 "vparae" (Count 3L)
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 "A mix Sepof spaces and commas,words,andas a,like tos,890" (Words ["A"; "mix"; "Sepof"; "spaces"; "and"; "commas,words,andas"; "a,like"; "tos,890"])
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 "oNodte22021,xt" (Words ["oNodte22021"; "xt"])
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 "6n26o" (Count 1L)
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 "Testing swith spaces,A mix of spaces and commas a,like this,should split as,wo(default,rds,a1nd numbers like 12345,67890 commas and d-orderbsdf, hjklp" (Words ["Testing"; "swith"; "spaces,A"; "mix"; "of"; "spaces"; "and"; "commas"; "a,like"; "this,should"; "split"; "as,wo(default,rds,a1nd"; "numbers"; "like"; "12345,67890"; "commas"; "and"; "d-orderbsdf,"; "hjklp"])
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 "rerrr" (Count 4L)
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 "sspsa45,67890" (Words ["sspsa45"; "67890"])
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMbdf,D64)] \n" (Words ["Python"; "3.9.7"; "(default,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "bit"; "(AMbdf,D64)]"])
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 "ovpNoneeten" (Count 5L)
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 "lTestinaserrorlik" (Count 7L)
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 "A norma,l se(defaultjwzfxwpfxyqpki,ntand,s" (Words ["A"; "norma,l"; "se(defaultjwzfxwpfxyqpki,ntand,s"])
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 "Python 3.9.7 (dshouldefault, Sep 26 2021, 08:14:53) [MSC v.1916  64jwzfxwpfxyqpki bit (AMD64)] \nhjklp" (Words ["Python"; "3.9.7"; "(dshouldefault,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64jwzfxwpfxyqpki"; "bit"; "(AMD64)]"; "hjklp"])
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 "NodTesting with spsos, commas and d-order lowercase letters like a, bdf, hjklpteand021,xt" (Words ["NodTesting"; "with"; "spsos,"; "commas"; "and"; "d-order"; "lowercase"; "letters"; "like"; "a,"; "bdf,"; "hjklpteand021,xt"])
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 "Testing withers like a, bdf, hjklp" (Words ["Testing"; "withers"; "like"; "a,"; "bdf,"; "hjklp"])
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 "psed" (Count 2L)
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis,"; "floccinaucinihilipilification,"; "supertcalifragilisticexpialidocious"])
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 "vparpae" (Count 4L)
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 "soo" (Count 0L)
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 "This text contains no whitespaces but has  commas,a period, and  odd-order lowercase letters esuch as bd, fhhj, and nprtvxz" (Words ["This"; "text"; "contains"; "no"; "whitespaces"; "but"; "has"; "commas,a"; "period,"; "and"; "odd-order"; "lowercase"; "letters"; "esuch"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 "Python 3.9.7 (dshouldeffault, Sep 126 2021, 08:14:53) [onMSC v.1916  64 bit (AMD64)] \n" (Words ["Python"; "3.9.7"; "(dshouldeffault,"; "Sep"; "126"; "2021,"; "08:14:53)"; "[onMSC"; "v.1916"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 "spaccocmmases" (Count 1L)
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 "[onMSC" (Count 1L)
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 "supertcalifragilisticexpialidocious" (Count 12L)
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 "v!m!d" (Count 2L)
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 "A normal sentence with wvparpaehitaespaces and no commas" (Words ["A"; "normal"; "sentence"; "with"; "wvparpaehitaespaces"; "and"; "no"; "commas"])
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 "nannd" (Count 4L)
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 "ase(default,ntand,s" (Words ["ase(default"; "ntand"; "s"])
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 "ase(defwhitespacexvparameter.1916dkazwhvuis,ault,ntand,s" (Words ["ase(defwhitespacexvparameter.1916dkazwhvuis"; "ault"; "ntand"; "s"])
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 "jwzfxwpfxyqki" (Count 7L)
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 "a,Python 3.9.7 (dshouldeffault, Sep 126 2021, 08:14:53) [onMSC v.1916  64 bit (AMD64)] \n" (Words ["a,Python"; "3.9.7"; "(dshouldeffault,"; "Sep"; "126"; "2021,"; "08:14:53)"; "[onMSC"; "v.1916"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 "supertcalifragilisticexpialidociousxpialidocious" (Count 16L)
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 "hjklp" (Count 4L)
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 "FGWpneumonowJFeiKU" (Count 3L)
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 "3.99." (Count 0L)
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 "A mix of spaces and commas a,like this,shouldm sspa45,67890" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "a,like"; "this,shouldm"; "sspa45,67890"])
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 "This also has n26o whitespaces, but only has commas liperiod,ke, thiantidisestablishmentarianism,s, and, that, so we should split on commas" (Words ["This"; "also"; "has"; "n26o"; "whitespaces,"; "but"; "only"; "has"; "commas"; "liperiod,ke,"; "thiantidisestablishmentarianism,s,"; "and,"; "that,"; "so"; "we"; "should"; "split"; "on"; "commas"])
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 "Jhml" (Count 2L)
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 "spaspsos,ces,Testinaserror" (Words ["spaspsos"; "ces"; "Testinaserror"])
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 "Python 3.niA4)] \n" (Words ["Python"; "3.niA4)]"])
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 "textt" (Count 4L)
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 "pse(default,d" (Words ["pse(default"; "d"])
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 "hjklpteand021,xt" (Words ["hjklpteand021"; "xt"])
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 "A mix of spacces and commas like this,should split as,words,and numbers like 12345,67890" (Words ["A"; "mix"; "of"; "spacces"; "and"; "commas"; "like"; "this,should"; "split"; "as,words,and"; "numbers"; "like"; "12345,67890"])
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 "commas,words,andas" (Words ["commas"; "words"; "andas"])
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 "Nod" (Count 1L)
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 "trhasrfh.vph" (Count 9L)
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 "lowrcaJhml ed!vhllxblxyqv esd; rb o jwzfxwpfxyqki gq  trhasrfh.vph xdkazwhvui  k v!mll!d e!m,r  d zryebaproyqtmq. mplizuvx;z dz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,se" (Words ["lowrcaJhml"; "ed!vhllxblxyqv"; "esd;"; "rb"; "o"; "jwzfxwpfxyqki"; "gq"; "trhasrfh.vph"; "xdkazwhvui"; "k"; "v!mll!d"; "e!m,r"; "d"; "zryebaproyqtmq."; "mplizuvx;z"; "dz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,se"])
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 "it" (Count 1L)
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 "pse(default,jwzfxwpfxyqkid" (Words ["pse(default"; "jwzfxwpfxyqkid"])
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 "containsjwzfxwpfxyqpki" (Count 11L)
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 "Testing Jhmlerror handling when None is psed as tspaspsos,ces,Testinaserrorhe input parametter" (Words ["Testing"; "Jhmlerror"; "handling"; "when"; "None"; "is"; "psed"; "as"; "tspaspsos,ces,Testinaserrorhe"; "input"; "parametter"])
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 "oNodte2split2021,xt" (Words ["oNodte2split2021"; "xt"])
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 "spaces,A" (Words ["spaces"; "A"])
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 "wxdkazwhvui" (Count 5L)
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 "P ython 3.niA4)] \n" (Words ["P"; "ython"; "3.niA4)]"])
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 "A nice list of words like antildisestablishmentarianism, pneumonoultramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antildisestablishmentarianism,"; "pneumonoultramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis,"; "floccinaucinihilipilification,"; "supertcalifragilisticexpialidocious"])
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 "nice3.niA4)]" (Count 2L)
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 "os2:14:53)h3ould" (Count 3L)
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 "nanndd" (Count 5L)
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 "supertcalifragilisticealsoxpialidocious" (Count 13L)
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 "Nood" (Count 1L)
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 "This text contains no whitespaces but has  commas,a period, and  odd-order lowercase bd, fhhj, and nprtvxz" (Words ["This"; "text"; "contains"; "no"; "whitespaces"; "but"; "has"; "commas,a"; "period,"; "and"; "odd-order"; "lowercase"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 "Nodtexxt" (Count 5L)
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 "JhPython 3.9.7 (defabd,u 2021, 08:14:53) [MSC vparameter.1916 64 bit (AMD64)] \nml" (Words ["JhPython"; "3.9.7"; "(defabd,u"; "2021,"; "08:14:53)"; "[MSC"; "vparameter.1916"; "64"; "bit"; "(AMD64)]"; "ml"])
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 "thisd,should" (Words ["thisd"; "should"])
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 "Testing with spaces, commas and odd-oerrorrder lowercase letters like a, bdf , hjklp" (Words ["Testing"; "with"; "spaces,"; "commas"; "and"; "odd-oerrorrder"; "lowercase"; "letters"; "like"; "a,"; "bdf"; ","; "hjklp"])
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 "thisd,s,hould" (Words ["thisd"; "s"; "hould"])
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 "vpaalsorametebThis also has n26o whitespaces, but only has commas liperiod,ke, thiantidisestablishmentarianism,s, and, that, so we should split on commas" (Words ["vpaalsorametebThis"; "also"; "has"; "n26o"; "whitespaces,"; "but"; "only"; "has"; "commas"; "liperiod,ke,"; "thiantidisestablishmentarianism,s,"; "and,"; "that,"; "so"; "we"; "should"; "split"; "on"; "commas"])
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 "Pysspsa45,67890thon 3.niA4)] \n" (Words ["Pysspsa45,67890thon"; "3.niA4)]"])
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 "Testing Jh when None is psed as tspaspsos,ces,Testinaserrorhe input parametter" (Words ["Testing"; "Jh"; "when"; "None"; "is"; "psed"; "as"; "tspaspsos,ces,Testinaserrorhe"; "input"; "parametter"])
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 "Sepof" (Count 2L)
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 "sesd;" (Count 1L)
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 "This text contains no whitespaces but has  ccommas,a period, anPython 3.9.7 (dshouldeffault, Sep 126 2021, 08:14:53) [MSC v.1916  64 bit (AMD64)] \nd  odd-order lowercasel letters esuch as bd, fhhj, and nprtvxz" (Words ["This"; "text"; "contains"; "no"; "whitespaces"; "but"; "has"; "ccommas,a"; "period,"; "anPython"; "3.9.7"; "(dshouldeffault,"; "Sep"; "126"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "bit"; "(AMD64)]"; "d"; "odd-order"; "lowercasel"; "letters"; "esuch"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 "A nice list of words like antildisestablishmentarianism, pneumonoultramic,roscopABCDEFJhmlerrorGicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antildisestablishmentarianism,"; "pneumonoultramic,roscopABCDEFJhmlerrorGicsilicovolcanoconiosis,"; "floccinaucinihilipilification,"; "supertcalifragilisticexpialidocious"])
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 "This text contains no whuitespaces but has  commas,a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvxz" (Words ["This"; "text"; "contains"; "no"; "whuitespaces"; "but"; "has"; "commas,a"; "period,"; "anad"; "odd-order"; "lowercase"; "letters"; "such"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 "A mix of spaces and commas a,likA mix of spacces and commas like this,should split as,words,and numbers like 12345,67890e this,should sspa45,67890" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "a,likA"; "mix"; "of"; "spacces"; "and"; "commas"; "like"; "this,should"; "split"; "as,words,and"; "numbers"; "like"; "12345,67890e"; "this,should"; "sspa45,67890"])
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 "A normal sentence with winputvparpaehJhml ed!vhllxblxyqv sesd; b o jwzfxwpfxyqki gq  trrfh.vph xdkaTesting with spsos, commas and d-order lowercase letters like a, bdf, hjklpzrwhvui  k v!mll!d eh!m,r  d zryebaproyqtmq. mplizuvx;z dz.olhjcymqpz,Testing with spsos, commas and d-order lowercase letters like a, bdf, hjklpwnfx;lz.iwrohveybkgts.feaasfbyb, no commas" (Words ["A"; "normal"; "sentence"; "with"; "winputvparpaehJhml"; "ed!vhllxblxyqv"; "sesd;"; "b"; "o"; "jwzfxwpfxyqki"; "gq"; "trrfh.vph"; "xdkaTesting"; "with"; "spsos,"; "commas"; "and"; "d-order"; "lowercase"; "letters"; "like"; "a,"; "bdf,"; "hjklpzrwhvui"; "k"; "v!mll!d"; "eh!m,r"; "d"; "zryebaproyqtmq."; "mplizuvx;z"; "dz.olhjcymqpz,Testing"; "with"; "spsos,"; "commas"; "and"; "d-order"; "lowercase"; "letters"; "like"; "a,"; "bdf,"; "hjklpwnfx;lz.iwrohveybkgts.feaasfbyb,"; "no"; "commas"])
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 "rerrism,r" (Words ["rerrism"; "r"])
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 "jwzfxwjpfxyqki" (Count 8L)
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 "sspsa45,467890" (Words ["sspsa45"; "467890"])
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 "A(AMbdf,D64)] nice list of words like antidisestablishmentarianism, pneumono supertcalifragilisticeA nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilisticexpialidociousxpialidocious" (Words ["A(AMbdf,D64)]"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumono"; "supertcalifragilisticeA"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinaucinihilipilification,"; "supertcalifragilisticexpialidociousxpialidocious"])
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 "a,Python" (Words ["a"; "Python"])
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 "odid-ordv!mslld!der" (Count 10L)
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 "seand,s" (Words ["seand"; "s"])
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 "(defau" (Count 2L)
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 "jwzfxwpfxos2:14:53x)h3ouldyqki" (Count 11L)
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 "llTesteinaserrorlik" (Count 8L)
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 "(deefau" (Count 2L)
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 "Testinaserror handlia,likAng when None is passed as theTesting withers like a, bdf, hjklp input parametter" (Words ["Testinaserror"; "handlia,likAng"; "when"; "None"; "is"; "passed"; "as"; "theTesting"; "withers"; "like"; "a,"; "bdf,"; "hjklp"; "input"; "parametter"])
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 "supertcalifragilisticeA" (Count 8L)
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 "supertcalifragilisticeawhensoxpialidocious" (Count 14L)
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 "trrfh.vph" (Count 8L)
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supercaandlifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinaucinihilipilification,"; "supercaandlifragilisticexpialidocious"])
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 "Python 3.9.7 (defau 2021,m 08:14:53) [MSC vparameter.1916 64 bit (AMD64)] \n" (Words ["Python"; "3.9.7"; "(defau"; "2021,m"; "08:14:53)"; "[MSC"; "vparameter.1916"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 "b" (Count 1L)
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 "ofA mix of spaces and commas a,like this,should sspaA45,67spsos,890" (Words ["ofA"; "mix"; "of"; "spaces"; "and"; "commas"; "a,like"; "this,should"; "sspaA45,67spsos,890"])
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 "This text contains nto whitespaces but has commas,a period, and  odd-order lowercase letters sucth as bd, fhhj, and nprtvxz" (Words ["This"; "text"; "contains"; "nto"; "whitespaces"; "but"; "has"; "commas,a"; "period,"; "and"; "odd-order"; "lowercase"; "letters"; "sucth"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 "lowercasel" (Count 3L)
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 "ssov!m!d" (Count 2L)
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 "aiC" (Count 0L)
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 "A mix of spaces and commas like this,should splite as,words,and numbers like 12345,67890" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "like"; "this,should"; "splite"; "as,words,and"; "numbers"; "like"; "12345,67890"])
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 "Testing swith spaces,A mix of spaces and commas a,like this,shounormalld split as,wo(default,rds,a1nd numbers like 12345,67890 commas and d-orderbsdf, hjklp" (Words ["Testing"; "swith"; "spaces,A"; "mix"; "of"; "spaces"; "and"; "commas"; "a,like"; "this,shounormalld"; "split"; "as,wo(default,rds,a1nd"; "numbers"; "like"; "12345,67890"; "commas"; "and"; "d-orderbsdf,"; "hjklp"])
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 "sentan,ssentand,s" (Words ["sentan"; "ssentand"; "s"])
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 "Python 3.9.7 (defau 2021,m 08:14:563) [MSC vparameter.1916 64 bit (AMD64)] \n" (Words ["Python"; "3.9.7"; "(defau"; "2021,m"; "08:14:563)"; "[MSC"; "vparameter.1916"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 "reTesting with spaces, commas and odd-order lowercase letters like bdf, hjklprrr" (Words ["reTesting"; "with"; "spaces,"; "commas"; "and"; "odd-order"; "lowercase"; "letters"; "like"; "bdf,"; "hjklprrr"])
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 "a,Pythhandlingon" (Words ["a"; "Pythhandlingon"])
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 "odiid-order" (Count 5L)
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 "pA nice list of words like antidisestablishmentarianism, pneumono supertcalifragilisticexpialidocioussed" (Words ["pA"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumono"; "supertcalifragilisticexpialidocioussed"])
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 "spaspseos,ces,Testinaserror" (Words ["spaspseos"; "ces"; "Testinaserror"])
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 "A nice list of words like antidisestablishmentarianism, pneumono supertcalifragiseand,sisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumono"; "supertcalifragiseand,sisticexpialidocious"])
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 "llilk" (Count 3L)
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 "A normal sentence with wvand no commas" (Words ["A"; "normal"; "sentence"; "with"; "wvand"; "no"; "commas"])
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 "No" (Count 0L)
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 "NonJhml" (Count 3L)
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 "i" (Count 0L)
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 "3Python 3.9.7 (defau 2021, 08:14:53) [MSC vparameter.1916 64 bit (AMD64)] \n" (Words ["3Python"; "3.9.7"; "(defau"; "2021,"; "08:14:53)"; "[MSC"; "vparameter.1916"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 "ase(defwhitespaces,eault,ntand,s" (Words ["ase(defwhitespaces"; "eault"; "ntand"; "s"])
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 "Testing Jh when None is psed as tspaspsos,ces,Testinaserrorhe input parameter" (Words ["Testing"; "Jh"; "when"; "None"; "is"; "psed"; "as"; "tspaspsos,ces,Testinaserrorhe"; "input"; "parameter"])
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 "sspsa45,4667890" (Words ["sspsa45"; "4667890"])
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 "lTesting swith spaces,A mix of spaces and commas a,like this,shounormalld split as,wo(default,rds,a1nd numbers like 12345,67890 commas and d-orderbsdf, hjklplilk" (Words ["lTesting"; "swith"; "spaces,A"; "mix"; "of"; "spaces"; "and"; "commas"; "a,like"; "this,shounormalld"; "split"; "as,wo(default,rds,a1nd"; "numbers"; "like"; "12345,67890"; "commas"; "and"; "d-orderbsdf,"; "hjklplilk"])
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 "A normal sentence wtith wvand no commas" (Words ["A"; "normal"; "sentence"; "wtith"; "wvand"; "no"; "commas"])
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 "dz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,se" (Words ["dz.olhjcymqpz"; "wnfx;lz.iwrohveybkgts.feaasfbyb"; "se"])
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 "Testing Jh when None is psed as tspaspsos,cevparameter.1916s,Testinaserrorhe input parameter" (Words ["Testing"; "Jh"; "when"; "None"; "is"; "psed"; "as"; "tspaspsos,cevparameter.1916s,Testinaserrorhe"; "input"; "parameter"])
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 "pseed" (Count 2L)
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 "ase(default,ntadnd,s" (Words ["ase(default"; "ntadnd"; "s"])
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 "sspsa45,,467890" (Words ["sspsa45"; "467890"])
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 "Asentan,sJhml ed!vhllxblxyqv esd; rb o jwzfxwpfxyqki gq  trhasrfh.vph xdkazwhvui  k v!mll!d e!m,r  d zryebaproyqtmq. mplizuvx;z dz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,sentancommasd,sBCDEFG" (Words ["Asentan,sJhml"; "ed!vhllxblxyqv"; "esd;"; "rb"; "o"; "jwzfxwpfxyqki"; "gq"; "trhasrfh.vph"; "xdkazwhvui"; "k"; "v!mll!d"; "e!m,r"; "d"; "zryebaproyqtmq."; "mplizuvx;z"; "dz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,sentancommasd,sBCDEFG"])
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 "Testing error handling whellikn None is passed as the input parameter" (Words ["Testing"; "error"; "handling"; "whellikn"; "None"; "is"; "passed"; "as"; "the"; "input"; "parameter"])
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 "[onMCSC" (Count 1L)
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 "Testing Jh  when None is psed as tspaspsos,cevparameter.1916s,Testinaserrorhe input parameter" (Words ["Testing"; "Jh"; "when"; "None"; "is"; "psed"; "as"; "tspaspsos,cevparameter.1916s,Testinaserrorhe"; "input"; "parameter"])
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 "This text contains no whuaPython 3.9.7 (dshouldefault, Sep 26 2021, 08:14:53) [MSC v.1916 64  (AMD464)] \n,itespaces but has  commas,a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvxz" (Words ["This"; "text"; "contains"; "no"; "whuaPython"; "3.9.7"; "(dshouldefault,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "(AMD464)]"; ",itespaces"; "but"; "has"; "commas,a"; "period,"; "anad"; "odd-order"; "lowercase"; "letters"; "such"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 "Python 3.9.7 (dshoiuldefault, Sep 26 2021, 08:14:53) [MSC v.1916  64 bit (AMD64)] \n" (Words ["Python"; "3.9.7"; "(dshoiuldefault,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 "A mix of spaces and commas a,likA mix of spacces and commas like1 thlettersis,should split as,words,and numbers like 12345,67890e this,should sspa45,67890" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "a,likA"; "mix"; "of"; "spacces"; "and"; "commas"; "like1"; "thlettersis,should"; "split"; "as,words,and"; "numbers"; "like"; "12345,67890e"; "this,should"; "sspa45,67890"])
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 "2021,pneumono" (Words ["2021"; "pneumono"])
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 "Testing error haas,wo(default,rds,a1ndndling when None is passed as the input parameter" (Words ["Testing"; "error"; "haas,wo(default,rds,a1ndndling"; "when"; "None"; "is"; "passed"; "as"; "the"; "input"; "parameter"])
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 "xdkkaism,zwhui" (Words ["xdkkaism"; "zwhui"])
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 "A normal sentence wtiwithth wvand no commas" (Words ["A"; "normal"; "sentence"; "wtiwithth"; "wvand"; "no"; "commas"])
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 "This alwso has no whitespaces, but only has commas like, this, and,dz.olhjd-orderbsdf,cymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb, that, so we should split on commas" (Words ["This"; "alwso"; "has"; "no"; "whitespaces,"; "but"; "only"; "has"; "commas"; "like,"; "this,"; "and,dz.olhjd-orderbsdf,cymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,"; "that,"; "so"; "we"; "should"; "split"; "on"; "commas"])
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 "Python 3.9.7 (defau 2021, 08:14:53) [MSC vparameter.1916 64 bit (AMD64)] 9\n" (Words ["Python"; "3.9.7"; "(defau"; "2021,"; "08:14:53)"; "[MSC"; "vparameter.1916"; "64"; "bit"; "(AMD64)]"; "9"])
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 "Testinaserror" (Count 5L)
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 "but" (Count 2L)
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 "This text contains no whitespaces but has  comcmas,a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvx" (Words ["This"; "text"; "contains"; "no"; "whitespaces"; "but"; "has"; "comcmas,a"; "period,"; "anad"; "odd-order"; "lowercase"; "letters"; "such"; "as"; "bd,"; "fhhj,"; "and"; "nprtvx"])
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 "ttPython 3.9.7 (defau 2021, 08:14:53) [MSC vparamete bit (AMD64)] \nexxt" (Words ["ttPython"; "3.9.7"; "(defau"; "2021,"; "08:14:53)"; "[MSC"; "vparamete"; "bit"; "(AMD64)]"; "exxt"])
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 "Noonee" (Count 1L)
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 "A mix of spaces and commas a,lik0e this,should split as,wo(default,rds,and numbers like 12345,67890" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "a,lik0e"; "this,should"; "split"; "as,wo(default,rds,and"; "numbers"; "like"; "12345,67890"])
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 "A nice list of words like antidisestablishmentarianirerrorsm, pneumono supertcalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianirerrorsm,"; "pneumono"; "supertcalifragilisticexpialidocious"])
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 "ws" (Count 0L)
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 "eA normal sentence wtith wvand no commas" (Words ["eA"; "normal"; "sentence"; "wtith"; "wvand"; "no"; "commas"])
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 "Testing error handn None is passed as the input parameter" (Words ["Testing"; "error"; "handn"; "None"; "is"; "passed"; "as"; "the"; "input"; "parameter"])
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 "sucth" (Count 2L)
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 "antidA mix of spaces and commas a,like this,should sspa45,67890isestablishmentarianism,A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supercaandlifragilisticexpialidocious" (Words ["antidA"; "mix"; "of"; "spaces"; "and"; "commas"; "a,like"; "this,should"; "sspa45,67890isestablishmentarianism,A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinaucinihilipilification,"; "supercaandlifragilisticexpialidocious"])
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 "A normaal sentantexttd,s" (Words ["A"; "normaal"; "sentantexttd,s"])
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 "Nodteaand021,xt" (Words ["Nodteaand021"; "xt"])
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 "whidz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,sentancommasd,sBCDEFGtespaces" (Words ["whidz.olhjcymqpz"; "wnfx;lz.iwrohveybkgts.feaasfbyb"; "sentancommasd"; "sBCDEFGtespaces"])
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 "xdkkaism,zsupercalifragilisticexpialidociouswhui" (Words ["xdkkaism"; "zsupercalifragilisticexpialidociouswhui"])
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 "A nice list of words like antidisestablishmentarianism, pneumas,words,andono supertcalifragilisticeA nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucisnihilipilification, supertcalifragilisticexpialidociousxpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumas,words,andono"; "supertcalifragilisticeA"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinaucisnihilipilification,"; "supertcalifragilisticexpialidociousxpialidocious"])
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 "a,likA" (Words ["a"; "likA"])
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 "sspathis,shounormalld45,67890" (Words ["sspathis"; "shounormalld45"; "67890"])
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 "hjkklpteand021,xt" (Words ["hjkklpteand021"; "xt"])
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 "A nice list of words like antidisestablishmentarian floccinaucinihilipilification, supertcalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarian"; "floccinaucinihilipilification,"; "supertcalifragilisticexpialidocious"])
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 "pneumonoultramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis,m,r" (Words ["pneumonoultramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis"; "m"; "r"])
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 "A nice list of wordlxyqvlipilification, supercalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "wordlxyqvlipilification,"; "supercalifragilisticexpialidocious"])
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 "[onMCSvparameter.1916C" (Count 6L)
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 "oNodtesplit2021,xt" (Words ["oNodtesplit2021"; "xt"])
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 "sspsa45,467s890" (Words ["sspsa45"; "467s890"])
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 "vpaalsorlso has n26o whitespaces, but only has commas liperiod,ke, thiantidisestablishmentarianism,s, and, that, so we should split on commas" (Words ["vpaalsorlso"; "has"; "n26o"; "whitespaces,"; "but"; "only"; "has"; "commas"; "liperiod,ke,"; "thiantidisestablishmentarianism,s,"; "and,"; "that,"; "so"; "we"; "should"; "split"; "on"; "commas"])
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 "This text contains no whitespaces but has  comcmas, a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvx" (Words ["This"; "text"; "contains"; "no"; "whitespaces"; "but"; "has"; "comcmas,"; "a"; "period,"; "anad"; "odd-order"; "lowercase"; "letters"; "such"; "as"; "bd,"; "fhhj,"; "and"; "nprtvx"])
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 "xdkkazodid-ordv!mslld!derwhui" (Count 14L)
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 "odid-orderABCDEFG" (Count 5L)
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 "lTesting switlTesatinaserrorlikh spaces,A mix of spaces and commas a,like this,shounormalld split as,wo(default,rds,a1nd numbers like 12345,67890 commas and id-orderbsdf, hjklplilk" (Words ["lTesting"; "switlTesatinaserrorlikh"; "spaces,A"; "mix"; "of"; "spaces"; "and"; "commas"; "a,like"; "this,shounormalld"; "split"; "as,wo(default,rds,a1nd"; "numbers"; "like"; "12345,67890"; "commas"; "and"; "id-orderbsdf,"; "hjklplilk"])
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 "vlike1!mll!d" (Count 5L)
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 "sspathis,shttPythonounormalld45,67890" (Words ["sspathis"; "shttPythonounormalld45"; "67890"])
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 "noarma,l" (Words ["noarma"; "l"])
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 "vpaalsorlso has n26o wohitespaces, but only has commas liperiod,ke, thiantidisestablishmentarianism,s, and, that, so wei should split on commas" (Words ["vpaalsorlso"; "has"; "n26o"; "wohitespaces,"; "but"; "only"; "has"; "commas"; "liperiod,ke,"; "thiantidisestablishmentarianism,s,"; "and,"; "that,"; "so"; "wei"; "should"; "split"; "on"; "commas"])
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 "supertcalifreagilisticexpialidociousxpialidocious" (Count 16L)
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 "jwzfx14miis,m,x:53x)h3ouldyqki" (Words ["jwzfx14miis"; "m"; "x:53x)h3ouldyqki"])
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 "ABCDEFJhmlFerrorG" (Count 5L)
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 "ase(efault,ntadnd,s" (Words ["ase(efault"; "ntadnd"; "s"])
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 "switlTesatinaserrorlikh" (Count 9L)
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 "Testing error haas,wo(default,rds,a1ndndling when None is passed as the inoNodte22021,xtput parameter" (Words ["Testing"; "error"; "haas,wo(default,rds,a1ndndling"; "when"; "None"; "is"; "passed"; "as"; "the"; "inoNodte22021,xtput"; "parameter"])
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 "Testing error handlipng whellikn None is passed as the input parameter" (Words ["Testing"; "error"; "handlipng"; "whellikn"; "None"; "is"; "passed"; "as"; "the"; "input"; "parameter"])
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 "vparameter.1916" (Count 5L)
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 "This text contains no whitespaces but has  commas,a period, and  odd-order lowccommas,aercase letters esuch as bd, fhhj, and nprtvxz" (Words ["This"; "text"; "contains"; "no"; "whitespaces"; "but"; "has"; "commas,a"; "period,"; "and"; "odd-order"; "lowccommas,aercase"; "letters"; "esuch"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 "thlettersis,should" (Words ["thlettersis"; "should"])
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 "hjklpteand021,xt1" (Words ["hjklpteand021"; "xt1"])
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 "(AMD464)]" (Count 0L)
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 "haas,wo(default,rds,a1ndndlingdz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,se" (Words ["haas"; "wo(default"; "rds"; "a1ndndlingdz.olhjcymqpz"; "wnfx;lz.iwrohveybkgts.feaasfbyb"; "se"])
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 "Asentan,sJhml" (Words ["Asentan"; "sJhml"])
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 "[oMnMSC" (Count 1L)
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 "2021wxdkaazwhvui" (Count 5L)
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 "ssucth" (Count 2L)
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 "Testing Jhmlerror handling when None is psed as the input  parametter" (Words ["Testing"; "Jhmlerror"; "handling"; "when"; "None"; "is"; "psed"; "as"; "the"; "input"; "parametter"])
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 "rerrrism,r" (Words ["rerrrism"; "r"])
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 "This text contains no whuitespaces but has  commas,aa period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvxz" (Words ["This"; "text"; "contains"; "no"; "whuitespaces"; "but"; "has"; "commas,aa"; "period,"; "anad"; "odd-order"; "lowercase"; "letters"; "such"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 "A nice list of words like antidisestablishmentarianism, pneumono supertcalifragilisticeA nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilistinice3.niA4)]cexpialidociousxpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumono"; "supertcalifragilisticeA"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinaucinihilipilification,"; "supertcalifragilistinice3.niA4)]cexpialidociousxpialidocious"])
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 "rnice3.niiA4)]errr" (Count 6L)
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 "Testing Jhmlerror handling whes the input parametter" (Words ["Testing"; "Jhmlerror"; "handling"; "whes"; "the"; "input"; "parametter"])
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 "ss4pa45,67890" (Words ["ss4pa45"; "67890"])
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 "A nice list of words like antridisestablishmens" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antridisestablishmens"])
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 "3.9ase(defwhitespaces,eault,ntand,s" (Words ["3.9ase(defwhitespaces"; "eault"; "ntand"; "s"])
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 "wvparpaehitaespaces" (Count 7L)
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 "This text contains no whuaPython 3.9.7 (dshouldefault, Sep 26 2021, 08:1reTesting4:53) [MSC v.1916 64  (AMD464)] \n,itespaces but has  commas,a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvxz" (Words ["This"; "text"; "contains"; "no"; "whuaPython"; "3.9.7"; "(dshouldefault,"; "Sep"; "26"; "2021,"; "08:1reTesting4:53)"; "[MSC"; "v.1916"; "64"; "(AMD464)]"; ",itespaces"; "but"; "has"; "commas,a"; "period,"; "anad"; "odd-order"; "lowercase"; "letters"; "such"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 "3.99.antidA mix of spaces and commas a,like this,should sspa45,67890isestablishmentarianism,A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supercaandlifragilisticexpialidocious7" (Words ["3.99.antidA"; "mix"; "of"; "spaces"; "and"; "commas"; "a,like"; "this,should"; "sspa45,67890isestablishmentarianism,A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumonoultramicroscopicsilicovolcanoconiosis,"; "floccinaucinihilipilification,"; "supercaandlifragilisticexpialidocious7"])
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 "lTesting switlTesatinaserrorlikh spaces,A mix of spaces and commas aspaspseos,ces,Testinaserrorrderbsdf, hjklplilk" (Words ["lTesting"; "switlTesatinaserrorlikh"; "spaces,A"; "mix"; "of"; "spaces"; "and"; "commas"; "aspaspseos,ces,Testinaserrorrderbsdf,"; "hjklplilk"])
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 "ssssucth4pa45,67890" (Words ["ssssucth4pa45"; "67890"])
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 "lTesting swith spaces,A mix of spaces and commas a,like this,shounormalld split as,wo(default,rds,a1pA nice list of words like antidisestablishmentarianism, pneumono supertcalifragilisticexpialidocioussednd numbers like 12345,67890 commas and d-orderbsdf, hjklplilk" (Words ["lTesting"; "swith"; "spaces,A"; "mix"; "of"; "spaces"; "and"; "commas"; "a,like"; "this,shounormalld"; "split"; "as,wo(default,rds,a1pA"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumono"; "supertcalifragilisticexpialidocioussednd"; "numbers"; "like"; "12345,67890"; "commas"; "and"; "d-orderbsdf,"; "hjklplilk"])
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 "Testig" (Count 1L)
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 "lowccommas,aercase" (Words ["lowccommas"; "aercase"])
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 "Testing error handling when None is passed asameter" (Words ["Testing"; "error"; "handling"; "when"; "None"; "is"; "passed"; "asameter"])
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 "lowrcaJhml ed!vhllxblxyqv esd; rb o jwzfxwpfxyqki gq  trhasrfh.vph xdkazwhvui  k v!mll!d e!m,r  d zryebaproyhveybkgts.feaasfbyb,se" (Words ["lowrcaJhml"; "ed!vhllxblxyqv"; "esd;"; "rb"; "o"; "jwzfxwpfxyqki"; "gq"; "trhasrfh.vph"; "xdkazwhvui"; "k"; "v!mll!d"; "e!m,r"; "d"; "zryebaproyhveybkgts.feaasfbyb,se"])
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 "Testing withers like a, bdf, hlp" (Words ["Testing"; "withers"; "like"; "a,"; "bdf,"; "hlp"])
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 "vparramete" (Count 5L)
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 "mx" (Count 1L)
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 "dThis text contains no whitespaces but has  commas,a period, and  odd-order lowercase letters such as bd, fhhj, and nprtvxz" (Words ["dThis"; "text"; "contains"; "no"; "whitespaces"; "but"; "has"; "commas,a"; "period,"; "and"; "odd-order"; "lowercase"; "letters"; "such"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 "ABCDEFJhmmlFerrorG" (Count 5L)
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 "(AMDtrrf.vph464)]" (Count 7L)
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 "2021,pnepneumonoultramicroscopicsilicovolcanoconiosis,uo" (Words ["2021"; "pnepneumonoultramicroscopicsilicovolcanoconiosis"; "uo"])
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 "This text contains no whuaPython 3.9.7 (dshouldefauspaccocmmaseslt, Sep 26 2021, 08:14:53) [MS C v.1916 64  (AMD464)] \n,itespaces but has  commas,a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvxz" (Words ["This"; "text"; "contains"; "no"; "whuaPython"; "3.9.7"; "(dshouldefauspaccocmmaseslt,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MS"; "C"; "v.1916"; "64"; "(AMD464)]"; ",itespaces"; "but"; "has"; "commas,a"; "period,"; "anad"; "odd-order"; "lowercase"; "letters"; "such"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 "supertcalifragiliusticexpialidocious" (Count 12L)
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 "itt" (Count 2L)
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 "Testing Jh when None is psed as tspaspsos,cevparameter.1916s,Testinaserrorhe input parameteir" (Words ["Testing"; "Jh"; "when"; "None"; "is"; "psed"; "as"; "tspaspsos,cevparameter.1916s,Testinaserrorhe"; "input"; "parameteir"])
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 "jwzfx14miis,yqki" (Words ["jwzfx14miis"; "yqki"])
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 "dThis text contains no whitespaces but has  commas,a period, and  odd-oretters such as bd, fhhj, and nprtvxz" (Words ["dThis"; "text"; "contains"; "no"; "whitespaces"; "but"; "has"; "commas,a"; "period,"; "and"; "odd-oretters"; "such"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 "vparpe" (Count 4L)
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 "wtiwithth" (Count 5L)
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 "Testing Jhmlerror handling when None is passed as the inpNodtexxtmetter" (Words ["Testing"; "Jhmlerror"; "handling"; "when"; "None"; "is"; "passed"; "as"; "the"; "inpNodtexxtmetter"])
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 "A nice list of words like antidisestablishmentairian floccinaucinihilipilification, supertcalifragilisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentairian"; "floccinaucinihilipilification,"; "supertcalifragilisticexpialidocious"])
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 "Testihlpng Jh when None is psed as tspaspsos,ces,Testinaserrorhe input parameter" (Words ["Testihlpng"; "Jh"; "when"; "None"; "is"; "psed"; "as"; "tspaspsos,ces,Testinaserrorhe"; "input"; "parameter"])
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 "3..99." (Count 0L)
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 "A nice list of words like antildisestablishmentarianism, pneumonoulNodteaand021,xttramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilsisticexpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antildisestablishmentarianism,"; "pneumonoulNodteaand021,xttramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis,"; "floccinaucinihilipilification,"; "supertcalifragilsisticexpialidocious"])
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 "ase(efault,ntadnA nice list of words like antidisestablishmentarian floccinaucinihilipilification, supertcalifragilisticexpialidociousd,s" (Words ["ase(efault,ntadnA"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarian"; "floccinaucinihilipilification,"; "supertcalifragilisticexpialidociousd,s"])
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 "A nice list of words like antidisestablishmentarianism, pneumas,words,andono supertcalifragilisticeA nice list of words li,ke antidisestablishmentarianism, pneumonoucltramicroflJhml ed!vhllxblxyqv sesd; b o jwzfxwpfxyqki gq  trrfh.vph xdkaTesting with spsos, commas and d-order lowercase letthandlingers like a, bdf, hjklpzrwhvui  k v!mll!d eh!m,r  d zryebaproyqtmq. mplizuvx;z dz.olhjcymqpz,Testing with spsos, commas and d-order lowercase letters like a, bdf, hjklpwnfx;lz.iwrohveybkgts.feaasfbyb,occinaucinihilipilification,scopicsilicovolcanoconiosis, floccinaucisnihilipilification, supertcalifragilisticexpialidociousxpialidocious" (Words ["A"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarianism,"; "pneumas,words,andono"; "supertcalifragilisticeA"; "nice"; "list"; "of"; "words"; "li,ke"; "antidisestablishmentarianism,"; "pneumonoucltramicroflJhml"; "ed!vhllxblxyqv"; "sesd;"; "b"; "o"; "jwzfxwpfxyqki"; "gq"; "trrfh.vph"; "xdkaTesting"; "with"; "spsos,"; "commas"; "and"; "d-order"; "lowercase"; "letthandlingers"; "like"; "a,"; "bdf,"; "hjklpzrwhvui"; "k"; "v!mll!d"; "eh!m,r"; "d"; "zryebaproyqtmq."; "mplizuvx;z"; "dz.olhjcymqpz,Testing"; "with"; "spsos,"; "commas"; "and"; "d-order"; "lowercase"; "letters"; "like"; "a,"; "bdf,"; "hjklpwnfx;lz.iwrohveybkgts.feaasfbyb,occinaucinihilipilification,scopicsilicovolcanoconiosis,"; "floccinaucisnihilipilification,"; "supertcalifragilisticexpialidociousxpialidocious"])
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 "ssspsa45,467s890upertcalifragiliusticexpialidocious" (Words ["ssspsa45"; "467s890upertcalifragiliusticexpialidocious"])
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 "this,shouTesting with spsos, commas and d-order lowercase letters like a, bdf, hjklpd" (Words ["this,shouTesting"; "with"; "spsos,"; "commas"; "and"; "d-order"; "lowercase"; "letters"; "like"; "a,"; "bdf,"; "hjklpd"])
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 "Testing switth spaces, commas and d-orderbsdf, hjklp" (Words ["Testing"; "switth"; "spaces,"; "commas"; "and"; "d-orderbsdf,"; "hjklp"])
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 "This text contains ,em,rno whitespaces but has  ccommas,a period, anPython 3.9.7 (dshouldeffault, Sep 126 2021, 08:14:53) [MSC v.1916  64 bit (AMD64)] \nd  odd-order lowercasel letters esuch as bd, fhhj, and nprtvxz" (Words ["This"; "text"; "contains"; ",em,rno"; "whitespaces"; "but"; "has"; "ccommas,a"; "period,"; "anPython"; "3.9.7"; "(dshouldeffault,"; "Sep"; "126"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "bit"; "(AMD64)]"; "d"; "odd-order"; "lowercasel"; "letters"; "esuch"; "as"; "bd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 "hjklplilk" (Count 6L)
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 "pneumonoultramicroswtiwiththcopABCDEFJhmlerrorGicsilicovolcanoconiosis,m,r" (Words ["pneumonoultramicroswtiwiththcopABCDEFJhmlerrorGicsilicovolcanoconiosis"; "m"; "r"])
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 "nantidA mix of spaces and commas a,like this,should sspa45,67890isestablishmentarianism,26o" (Words ["nantidA"; "mix"; "of"; "spaces"; "and"; "commas"; "a,like"; "this,should"; "sspa45,67890isestablishmentarianism,26o"])
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 "like1" (Count 1L)
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 "dThis text contains no whitespaces but has  commas,a period, and  odd-oretters such as Testing error handling when None is passed asameterbd, fhhj, and nprtvxz" (Words ["dThis"; "text"; "contains"; "no"; "whitespaces"; "but"; "has"; "commas,a"; "period,"; "and"; "odd-oretters"; "such"; "as"; "Testing"; "error"; "handling"; "when"; "None"; "is"; "passed"; "asameterbd,"; "fhhj,"; "and"; "nprtvxz"])
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 "psTesting swith spaces, commas and d-orderbsdf, hjklpeed" (Words ["psTesting"; "swith"; "spaces,"; "commas"; "and"; "d-orderbsdf,"; "hjklpeed"])
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 "ase(efault,ntadnA nice list of words like antidisestablishmentarian floccinaucinihilipilification, s(dshoiuldefault,upertcalifragilisticexpialidociousd,s" (Words ["ase(efault,ntadnA"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarian"; "floccinaucinihilipilification,"; "s(dshoiuldefault,upertcalifragilisticexpialidociousd,s"])
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 "odd-oretters" (Count 6L)
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 "odid-ordv!moslld!dr" (Count 10L)
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 "ase(defwhitespacexvparams,ault,ntand,s" (Words ["ase(defwhitespacexvparams"; "ault"; "ntand"; "s"])
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 "Python 3.9.7 (dshouldefault, Sep 262 2021, 08:14:53) [MSC v.1916  64 bit (AMD64)] \n" (Words ["Python"; "3.9.7"; "(dshouldefault,"; "Sep"; "262"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64"; "bit"; "(AMD64)]"])
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 "A mix of spaces and commas a,like this,should sTesting Jhmlerror handling when Nod as the input parametterspa45,67spsos,890" (Words ["A"; "mix"; "of"; "spaces"; "and"; "commas"; "a,like"; "this,should"; "sTesting"; "Jhmlerror"; "handling"; "when"; "Nod"; "as"; "the"; "input"; "parametterspa45,67spsos,890"])
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 "spaspseos,ces,Testinasthis,shouTesting with spsos, commas and d-order lowercase letters like a, bdf, hjklpderror" (Words ["spaspseos,ces,Testinasthis,shouTesting"; "with"; "spsos,"; "commas"; "and"; "d-order"; "lowercase"; "letters"; "like"; "a,"; "bdf,"; "hjklpderror"])
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 "Nodte2021,ase(defwhitespaces,eault,ntand,sxt" (Words ["Nodte2021"; "ase(defwhitespaces"; "eault"; "ntand"; "sxt"])
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 "rerrrr" (Count 5L)
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 "[onM.1916C" (Count 1L)
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 "a,lilkA" (Words ["a"; "lilkA"])
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 "ssspsa45,467s8and90upertcalifragiliusticexpialidocious" (Words ["ssspsa45"; "467s8and90upertcalifragiliusticexpialidocious"])
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 "Testing swith spaces,A mix of spaces and co mmas a,like this,should split as,wo(default,rds,a1nd numbers like 12345,67890 commas and d-orderbsdf, hjklp" (Words ["Testing"; "swith"; "spaces,A"; "mix"; "of"; "spaces"; "and"; "co"; "mmas"; "a,like"; "this,should"; "split"; "as,wo(default,rds,a1nd"; "numbers"; "like"; "12345,67890"; "commas"; "and"; "d-orderbsdf,"; "hjklp"])
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 "NPython 3.9.7 (dshouldefault, Sep 26 2021, 08:14:53) [MSC v.1916  64jwzfxwpfxyqpki bit (AMD64)] \nhjklpoonee" (Words ["NPython"; "3.9.7"; "(dshouldefault,"; "Sep"; "26"; "2021,"; "08:14:53)"; "[MSC"; "v.1916"; "64jwzfxwpfxyqpki"; "bit"; "(AMD64)]"; "hjklpoonee"])
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 "ase(efault,ntadnA nice list of words like antidisestablishmentarian floccinaucinihilipilification, supertcaliifragilisticexpialidociousd,s" (Words ["ase(efault,ntadnA"; "nice"; "list"; "of"; "words"; "like"; "antidisestablishmentarian"; "floccinaucinihilipilification,"; "supertcaliifragilisticexpialidociousd,s"])
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 "dThis text contains no whitespaces but has  commas,a period, and  odd-oretters such as Testing error handling when None is passed asameterbd, fhhjrtvxz" (Words ["dThis"; "text"; "contains"; "no"; "whitespaces"; "but"; "has"; "commas,a"; "period,"; "and"; "odd-oretters"; "such"; "as"; "Testing"; "error"; "handling"; "when"; "None"; "is"; "passed"; "asameterbd,"; "fhhjrtvxz"])
    printfn "ok 810 HEP_OK_TOKEN"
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
    printfn "OK"
    0
