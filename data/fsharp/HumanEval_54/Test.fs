module Test

open System
open Solution

let check (c: int) (s0: string) (s1: string) (expected: bool) : unit =
    let result = sameChars s0 s1
    if result <> expected then
        failwithf "case %d: sameChars %A %A returned %b, expected %b" c s0 s1 result expected

let chunk0000 () =
    check 0 "eabcdzzzz" "dddzzzzzzzddeddabc" true
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 "abcd" "dddddddabc" true
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 "dddddddabc" "abcd" true
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 "eabcd" "dddddddabc" false
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 "abcd" "dddddddabcf" false
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 "eabcdzzzz" "dddzzzzzzzddddabc" false
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 "aabb" "aaccc" false
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 "ab" "cd" false
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 "abcd" "cbad" true
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 "aaa" "aaa" true
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 "abc" "def" false
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 "aaabbbccc" "abbabcbc" true
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 "abcdefg" "gfedcba" true
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 "abbcccddddeeeee" "abcde" true
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 "12345" "54321" true
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 "hello" "world" false
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 "" "" true
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 "524321" "5432" false
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 "cdcd" "" false
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 "aaabbbccc" "abbbabcbc" true
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 "abbabcbc" "abc" true
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 "123445" "54321" true
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 "hoelldefo" "helldefo" true
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 "aaabbbccc" "world" false
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 "adbbcccddddeeeeehelldefo" "abcde" false
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 "abcde" "abcde" true
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 "abecde" "abecde" true
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 "5432cababecdead" "cababecdead" false
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 "5432cababecdead" "5432cababecdead" true
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 "5432caaaababecdead" "5432cababecdead" true
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 "ab54321fg" "gfedcba" false
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 "aaa1234a5bbbccc" "aaa1234a5bbbccc" true
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 "123445" "514321" true
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 "5432caaaabacababecdeadbecdead" "5432cababecdead" true
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 "ab" "cbad" false
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 "abcdegfedcba" "abcdegfedcba" true
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 "5432" "cdcd5432" false
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 "543543221" "abcdeadbbcccddddeeeeehelldefogfedcba" false
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 "5432caaaabacaabcd" "abcd" false
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 "abbcccddddeeeee" "" false
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 "123445" "5143241" true
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 "5432caaaabacaababbcccddddeeeeecd" "abcd" false
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 "llo" "helleo" false
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 "123445" "" false
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 "abcdcb5143241a514321de" "abcdcbadcbade" false
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 "abcd" "aabcdbcd" true
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 "abcdegfedcba" "aabcdegfedcba" true
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 "abcdeadbbcccddddeeeeehelldefogfedcba" "54321" false
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 "abcdeadbbcccddddeeeeehelabdcba" "54321" false
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 "cdcd" "ccd5143241cd" false
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 "aab" "cd" false
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 "aabcdefgb" "12345" false
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 "abbbabcbc" "1234545" false
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 "5432" "abcdegfedcba" false
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 "aabcdefgb" "aaa" false
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 "abcc" "def" false
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 "54342" "5432" true
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 "5432caaaabacababecdeadbecdead" "5432cababecdaabcdefgbead" false
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 "llohelldefo" "llo" false
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 "abcdcb5143241a514321db" "cd" false
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 "5432caaaabacaababbcccddddeeeeecd" "abcabcdcb5143241a514321db" false
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 "5432" "cababecdead" false
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 "abbhelleoc" "abbhelleoc" true
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 "cdcd" "cdcd" true
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 "aab" "123" false
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 "5432caaaabacaababbcccddddeeeeecd" "cabcd" false
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 "abcdcbadcbade" "aabcdefgb" false
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 "5432caaaababecdead" "aabcdbcd" false
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 "aaa" "aaaa" true
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 "abcdegfedcba" "5432" false
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 "5432caaaabacaababbcccddddeeeeecd" "abbabcbc" false
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 "abcdeadbbcccabcdeadbbcccddddeeeeehelabdcbaa" "abcdeadbbcccddddeeeeehelldefogfedcba" false
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 "aabcdcbadcbade" "aabcdefgb" false
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 "llaaa1234a5bbbccco" "llo" false
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 "aaabbbccc" "a5432caaaabacababecdeadbecdeadbabcbc" false
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 "abcdcb5143241a514321de" "abcdeadbbcccddddeeeeehelabdcbabecde" false
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 "abde" "abcde" false
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 "54321" "helldefo" false
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 "5432caaaababecdead" "5432c3ababecdead" true
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 "abcdcb5143241a514321de" "54321" false
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 "123454" "1234545" true
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 "cabbhelleoc" "ableoc" false
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 "aabcdefgbcdeadbbcccabcdeadbbcccddddee5432caaaabacaabcdehelabdcbaa" "abcdeadbbcccabcdeadbbcccddddeeeeehelabdcbaa" false
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 "abbbcabcbc" "1234545" false
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 "abc" "abc" true
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 "54321" "abcdeadbbcccddddeeeeehefogfedcba" false
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 "5432caaaabacaabcd" "cabcd" false
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 "cabeoc" "cabbhelldefeoc" false
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 "5432caaaabacaababbcccddddeeeeecd" "cabc" false
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 "abaabde" "a5432caaaabacababecdeadbecdeadbabcbc" false
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 "hlello" "hlello" true
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 "5432caaaabacababecdeaadbecdead" "5432cababecdead" true
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 "abbbabcbc54321" "abbbabcbc" false
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 "5432cabecdead" "5432cababecdead" true
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 "123abde45" "54321" false
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 "5c432cababecdea" "5c4aabcdcbadcbade32cababecdead" true
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 "abcabcdcb514324aaa1a514321db" "abcabcdcb5143241a514321db" true
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 "5432caaaabacaababhoelldefobcccddddeeeeecd" "abbaabbbabcbcbcbc" false
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 "544cbaaaa1234a5bbbcccd32" "544cbad32" false
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 "abcdcbadcbade" "abbc" false
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 "aaabbbccdcd5432cc" "abbabcbc" false
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 "aabcdbcd" "hlello" false
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 "cd" "abcd" false
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 "abbbabcbc" "1234123445545" false
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 "abcdeadbbcccddddeeeeehelldefogfedcba" "abbhelleoc" false
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 "babbabcbc" "5432" false
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 "abcdeadbbcccaebcdeadbbcccddddeeeeehelabdcbaaa" "aabcdefgbcdeadbbcccabcdeadbbcccddddee5432caaaabacaabcdehelabdcbaa" false
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 "aaaaaeeeiou" "iaueoaiueiiaaa" true
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 "abcdefghijklmnopqrstuvwxyz" "abcdefghijklmnopqrstuvwxyz" true
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa" true
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" "ezzzezezezezezezeeeezezezezezezezeeee" false
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 "Hello, World!" "lohedrWl!o ," false
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 "The quick brown fox jumps over the lazy dog" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" false
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 "1234567890" "0987654321" true
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 "tacocat" "cattaco" true
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 "may the force be with you" "The Force Is Strong With You" false
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 "abcdefghijklmnopqrstuvwxyz" "ZYXWVUTSRQPONMLKJIHGFEDCBA" false
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 "gazelle!" "The Force Is Strong With You" false
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 "beabcdefghijklmnopqrstuvwxyz" "abcdefghijklmnopqrstuvwxyz" true
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 "tacocspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat" "tacocspecterat" false
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 "gazelle!" "The Force Is Sthrong With You" false
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 "Amaze" "The hquick brown fox jumps over the lazy dog" false
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 "0987654321" "0987654321" true
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 "you" "cattaco" false
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 "1234567890" "abcdefghijklmnopqrstuvwxyz" false
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 "foStrongrce" "ZYXWVUTSRQPONMLKJIHGFEDCBA" false
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 "may" "0987654321" false
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 "The quick brown fox jumps over the lazy dog" "Tbrown fox jumps over the lazy dog" false
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 "gaz!elle!" "gazelle!" true
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 "may" "of" false
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 "Sthrong" "0987654321" false
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 "12345lohedrWl!o ,67890" "abcdefghijklmnopqrstuvwxyz" false
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 "0987654321" "foStrongrce" false
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" "abcdefghijklmnopqrstuvwxyz" false
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 "abcdefghijknopqrstuvwxyz" "ZYXWVUTSRQPONMLKJIHGFEDCBA" false
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 "tacocat" "cattlohedrWl!oco" false
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 "12345lohedrWl!o ,67890" "12345lohedrWl!o ,67890" true
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 "12345lohedrWl!o" "The Force Is Strong With You" false
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 "tacocspeGod!e" "tacocspeGod!e" true
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 "specter" "habcddogefghijklmnopqrstuvwxyz" false
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 "specterSthrong" "0987654The quick brown fox jumps over the lazy dog21" false
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 "The quick brown fox jumps over the lazy dog" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" false
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" "cattaco" false
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 "you" "abcdefghijklmnopqrstuvwxyz" false
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" false
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 "wSthrongith" "cat" false
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 "may the force be wiaueoaiueiiaaaith you" "The Force Is Strong With You" false
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 "gaze!" "gaze!" true
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 "The quick brown fox jumps over the lazy dog" "Tbrown fox jumps ovenr the lazy dog" false
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 "gaze!" "tacocspecteThe Force Is Sthrong With Yourat" false
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 "may the force be with" "The Force Is Strong With You" false
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 "caattacco" "caattaco" true
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 "mayy" "jumps" false
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 "1234567890" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" false
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 "tacocspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat" "tacocspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat" true
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 "mayy" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" false
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 "dazzling" "abcdefghijklmnopqrstuvwxyz" false
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 "0987654321" "ovenr098765432gazelle!" false
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 "Amaze" "Amaze" true
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 "with" "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa" false
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 "cattlohedrWl!gaze!oco" "cattlohedrWl!oco" false
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 "abcdefghijknopqrstuv0987654321wxyz" "abcgorgeous,defghijknopqrstuv0987654321wxyz" false
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 "abcdefghijklmnoprqrstuvwxyz" "abcdefghijklmnopqrstuvwxyz" true
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 "12345678gorgeous,90" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" false
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 "The Force Is Sttrong With You" "The Force Is Strong With You" true
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 "1234567890" "abcdefghijklmnopqrstuvyz" false
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 "1234567890" "1234567890" true
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 "ovenr098765432gazelle!" "ovenr098765432gazelle!" true
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 "09876543221" "0987654321" true
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "abcdefghijklmnopqrstuvwxyz" false
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 "tacocspecterat" "tacocspecterat" true
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeeZeZeZeZeZeZeZeZeZeZe" "cattaco" false
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 "force" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" false
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 "Amaze" "0987654The quick brown fox jumps over the lazy dog21" false
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 "m" "of" false
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 "foStrongrce" "you" false
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 "Tbrown fox jumps ovenr the lazy dog" "abcdefghijklmnopqrstuvwxyz" false
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 "cattlohedrWl!gaze!oco" "bbbbbbbbaaaaaaaaaaaaaaaaaaaaaa" false
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 "12345lohedrWl!o ,678090" "12345lohedrWl!o ,67890" true
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "abcdefghijklmnopqrrstuvwxyz" false
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 "Hello," "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" false
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 "abcdefghiGod! Amaze a sltunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "abcdefghiGod! Amaze a sltunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" true
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "gaze!" false
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 "The Force Is Sttrong With You" "The Force Is Sttrong With You" true
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 "mayy" "jpumps" false
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 "12345lohedr!Wl!o ,678090" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" false
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 "12345lohedrWl!o" "The Force Is Strongabcdefghijknopqrstuvwxyz With You" false
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" true
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" true
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 "sltunning," "sltunning," true
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 "ZYXWVUTSMRQPONMLKJIHGFEDCBA" "abcdefghijknopqrstuvwxyz" false
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 "with" "The Force Is Strongabcdefghijknopqrstuvwxyz With You" false
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 "sltunning," "sltnning," false
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 "abcdefghuijknopqrstuvwxyz" "ZYXWVUTSRQPONMLKJIHGFEDCBA" false
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 "aaaaaeeeiou" "aaaaaeeeiou" true
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 "taocat" "tacocat" true
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 "iaueoaiueiiaaa" "The quick brown fox jumps ove the lazy dog" false
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!" "God! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!" false
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 "122345678990" "12345678990" true
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 "bewitching," "0987654321" false
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 "Tbrown fox jumps ovenr the lazy dog" "dog21" false
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 "throng" "0987654321" false
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 "catttaco" "The Forceabcgorgeous,defghijknopqrstuv0987654321wxyz Is Strongabcdefghijknoxyz With You" false
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 "tacocat" "tacocat" true
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 "12345cat678990" "12345678990" false
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 "dog21" "dog21" true
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 "catttaco" "tacocspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat" false
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 "ZYXWVUTSMRQPONMLKJIGHGFEDCBA" "ZYXWVUTSMRQPONMLKJIGHGFEDCBA" true
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 "caattaco" "12345lostunning,hedrWl!o ,67890" false
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 "Tbrown fox jumps over the lazy dog" "Tbrown fox jumps over the lazy dog" true
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 "dog" "abcdefghijklmnopqrstuvwxyz" false
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 "" "the" false
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 "ZYXWVUTSMRQPONMLKJIHGFEDCBA" "ZYXWVUTSMRQPONMLKJIHGFStrongabcdefghijknopqrstuvwxyzCBA" false
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 "12o345lohedrWl!o" "The Force Is Strongabcdefghijknopqrstuvwxyz With You" false
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 "mayyy" "jumps" false
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 "ttolohedrWl!oco" "ttlohedrWl!oco" true
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 "taoocat" "tacocat" true
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 "m" "0987654The quick brown fox jumps over the lazy dog21" false
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 "abcdefghijklmnoprqrstuvwxyz" "tacocspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat" false
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 "Sttrong" "ZYXWVUTSMRQPONMLKJIGHGFEDCBA" false
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 "The quick brown fox jumps over the lazy dog" "Tbrown fox jumps over the lazyx dog" false
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 "sltnning," "sltunni" false
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 "foxdazzling" "abcdefghijklmnouvwxyz" false
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 "tacocspecterat" "tacocspeabcdefghiGod! Amaze a sltunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" false
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 "gazelle!" "gazellze!" true
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 "12345You678990" "122345678990" false
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 "ZYXWVUTSRQPONMLKJIHGFEDCBA" "ZYXWVUTSRQPONMLKJIHGFEDCBA" true
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 "cat" "ezzzezezezezezezeeeezezezezezezezeeee" false
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 "mayy" "God! Amaze a stunning, g orgeous, bewitching, and dazzling specter of my gtdear gazelle!" false
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 "Tbrown fox jumgps over the lazy dogcattlohedrWl!oco" "tacocat" false
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 "The hquick brown fox jumps over the lazy dog" "The hquick brown fox jumps over the lazy dog" true
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 "12345lohedrWl!o ,67890" "abcdefghijklmnuvwxyz" false
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 "forrce" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" false
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 "God!" "God!" true
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 "ZYXWVUTSMRQPONMLKJIHGFStrongabcdefghijknopqrstuvwxytacocatA" "ZYXWVUTSMRQPONMLKJIHGFStrongabcdefghijknopqrstuvwxyzCBA" false
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 "cattlohedrWl!gaze!oco" "Sttrong" false
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 "e quick brown fox jum0987654321azy dog" "The quick brown fox jumps over the lazy dog" false
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 "mayy" "mayy" true
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 "tacocspecterat" "The Force Is Strong With You" false
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 "The quick brown fox jumps ovve the lazy dog" "The quick brown fox jumps ove the lazy dog" true
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 "may the force hbe with you" "The Force Is Strong Wth You" false
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 "The Force Is Stronfoxg With You" "The Force Is Strong With You" false
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 "foStrongrce" "theyou" false
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 "of" "The" false
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 "thrtong" "abcdefghijklmnopqrrstuvwxyz" false
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 "dog121" "dog21" true
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 "cattlohedrWl!gaze!oco" "cattlohedrWl!oo" false
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 "abcdefghijknopqrstuv0987654321wxyz" "dog121" false
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 "foStrGod! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!ongrce" "theyou" false
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 "caattaco" "123o45lostunning9,hedrWl!o ,67890" false
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 "1234r5Hello,lohedrWl!o ,678090" "1234r5lohedrWl!o ,678090" false
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 "aaaaaeeeiou" "Sthrong" false
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 "may" "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!" false
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 "The quick brown fox jumps ovve the lazy dog" "The quick brown fox jumps ovve the lazy dog" true
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 "abcdefghiGod! Amaze a stunning, abcdefghijklmnoprqrstuvwxyzgorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" false
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 "tacocspecteratabcdefghijklmnoprqrstuvwxyz4321" "0987654321" false
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 "Ztacocspecteratabcdefghijklmnoprqrstuvwxyz4321YXWVUTSMRQPONMLKJIHGFStrongabcdefghijknopqrstuvwxyzCBA" "God!" false
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 "foStron1234r5Hello,lohedrW12345lohedr!Wl!o ,678090l!ogrce" "foStrongrce" false
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 "gorgeous,!" "oStrongre" false
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 "orgeous," "The quick brown fox jumps over the lazy dog" false
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" true
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 "09876543221" "tacocspecterat" false
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 "0987654The quick brown fox jumps over the lazy dog21" "of" false
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 "cat" "abcdefghijklmnopqrstuvwxyz" false
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 "gazelle!" "abcdefghijklmnopqrstuvwxyz" false
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 "God! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!" "abcdefghiGod! Amaze a sltunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" false
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 "mayyy" "12o345lohedrWl!o" false
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 "abcdfefghiGod!" "abcdfefghiGod!" true
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 "specter" "force" false
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 "The hqudazThebStrongabcdefghijknoxyzrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" false
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 "12345567890" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" false
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 "cattlohedrWl!oco" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" false
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 "The quick brown fox jumps ovve the lazy dog" "cat" false
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 "habcddogefghijklmnopqrstuvwxyz" "Hello, World!" false
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 "ZYXWVUTSMRQPONMLKjumpsCBA" "ZYXWVUTSMRQPONMLKJIGHGFEDCBA" false
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" false
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 "specterSthrong" "Strongabcdefghijknopqrstuvwxyz" false
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 "ovenr" "12345lohedrWl!o ,67890" false
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 "tacocspecteThe Force Is Sthrong With Yourat" "tacocspecteThe Force Is Sthrong With Yourat" true
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 "123645567890" "12345567890" true
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 "foxdazzling" "The Force Is Strong With Yuou" false
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" false
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 "taoocafoStron1234r5Hello,lohedrW12345lohedr!Wl!o ,678090l!ogrcet" "tacocat" false
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 "abofcdefghijklmnopqrstuvwxyz" "World!" false
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 "12345lohedr!Wl!forceo" "The Force Is Strong With You" false
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZe" false
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 "123456789" "1234567890" false
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 "Sthrobewitching,ng" "Sthrong" false
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 "God! Amaze a stunning, gorgeous, dbewitching, and dazzling ar gazelle!" "God! Amaze a stunning, gorgeous, bewitching, and dazzling ar gazelle!" true
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 "Sttrong" "Sttrong" true
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 "12345lohedrWl!o ,678090" "12345lohedrWl!o ,678090" true
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 "mm" "of" false
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 "habcddogecfghijklmnopqrstuvwxyz" "habcddogefghijklmnopqrstuvwxyz" true
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 "The hquick brown fox juer thelazy dog" "The hquick brown fox jumps over the lazy dog" false
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 "12o345lohedrWl!o" "The Force Is Strongabcdefvwxyz Wityh You" false
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 "ZYXWVUTSMRQPONMLKjumpsCStrongabcdefvwxyzBA" "ZYXWVUTSMRQPONMLKJIGHGFEDCBA" false
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 "abcdefghijklmnopqrstuvwxyz" "Sttrong" false
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 "12345lohedr3Wl!o" "12345lohedrWl!o" true
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 "12345You678990" "12345You678990" true
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "of" false
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 "The hquick bro" "The hquick brown foxdog" false
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 "may the force be wiaueoaiueiiaaaith you" "e" false
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 "caattaco" "caattaco" true
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 "Strongabcdefghijknoxyz" "tacocspeabcdefghiGod!" false
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 "The Force Iofs Sttrong forrceWith You" "The Force Is Sttrong With You" false
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 "you" "you" true
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 "The" "The Force Is Strong Wth You" false
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 "juer" "Sttro" false
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 "afbcdefghijfklmnopqrstuvwxyz" "dog" false
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 "the" "The quick brown fox jumps over the lazy dog" false
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" "The quick brown fox jumps over the lazy dog" false
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 "God! Amaze a stunning, gorgeous, dbewitching, and dazzling ar Strongabcdefghijknoxyzgazelle!" "God! Amaze a stunning, gorgeous, bewitching, and dazzling ar gazelle!" false
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 "09876543221" "09876543221" true
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 "gazel!le!" "gazellze!" true
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 "may the force be with you" "The Force Is Strong W ith You" false
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 "Yuou" "taco122345678990cspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat" false
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 "mayy" "God! Amaze a stunning, g orgeous, bewitchabcdefghijklmnopqrstuvyzing, and dazzling specter of myThe hquick brown fox jumps over the lazy dog gtdear gazelle!" false
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 "Tbrown fox jumgps over the lazy dogcattlohedrWl!oco" "The quick brown fox jumps overStrongabcdefghijknoxyzgazelle!he lazy dog" false
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 "12o345loheWthdrWl!o" "The Force Is Strongabcdefghijknopqrstsuvwxyz With You" false
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 "tacoforrceWithcspectet" "tacocspectet" false
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 "The Force Is Strongabcdefvwxyz Wityh You" "Tbrown fox jumps over the lazyx dog" false
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 "klmnopThe Force Is Sthrong With You" "abcdefghijklmnopThe Force Is Sthrong With You" false
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 "dog21" "mayy" false
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 "gazgcattaco" "gazcattaco" true
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 "gggaze!" "ggaze!" true
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 "gazelle!" "juer" false
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 "Hello," "tacocspecteThe Force Is Sthrong With Yourat" false
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 "The Forceabcgorgeous,defghijknopqrstuv0987654321wxyz Is Strongabcdefghijknoxyz With You" "The Forceabcgorgeous,defghijknopqrstuv0987654321wxyz Is Strongabcdefghijknoxyz With You" true
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 "The Force Is oStrong W ith You" "The Force Is oStrong W ith You" true
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do1" "098765423221" false
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 "Strongabcdefghijknoxyz" "tacocspecteThe Force Is Sthrong With Yourat" false
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 "madbewitching,y" "may" false
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 "Tbrown fox jumps over the lazy dog" "mm" false
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 "ZYXWVMLKJIHGFEDCBA" "abcdefghijknopqrstuvwxyz" false
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 "ZYXWVUTSMRQPONMLZYXWVMLKJIHGFEDCBA" "tacocspecteThe Force Is Sthrong With Yourat" false
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 "caatbewitchabcdefghijklmnopqrstuvyzing,taco" "123o45lostunning9,hedrWl!o ,67890" false
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 "speceter" "specter" true
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 "122345678990" "122345678990" true
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 "God! Amaze a stunning, gorgeous, bewi tching, and dazzling specter of my gdear gazelle!" "God! Amaze a stunning, gorgeous, bewitching, and dazStrongabcdefvwxyzer of my gdear gazelle!" false
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 "gazelle!" "gazellae!" true
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 "abcdefghijklmnThe Force Is Strong Wth Youopqrstuvwxyz" "abcdefghijklmnopqrstuvwxyz" false
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" "tacoforrceWithcspectet" false
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter ofr my gdear gazelle!own fox jumps over the lazy do1" "098765423221" false
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 "abcdefghijknopqrstuvwxyz" "tacocspectet" false
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 "Sttro" "Sttro" true
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 "aaaaiou" "Sthrong" false
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 "may theThe Force Is Strong Wth You force be with you" "Yourat" false
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 "foStron1234r5Hello,lohedrW12345lohedr!Wl!o ,678090l!ogrce" "0987654The quick brown fox jumps 12345lohedrWl!oover the lazy dog21" false
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 "foStrGod! Amaze agazellae! stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!ongrce" "theyou" false
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 "m" "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!" false
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 "gazbbbbbbbbaaaaaaaaaaaaaaaaaaaaaaelle!nopqrstuvwxyz" "abcdefghuijknopqrstuvwxyz" false
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZe" "klmnopThe Force Is Sthrong With You" false
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 "gazgcattaco" "The qugazelle!ownickZYXWVUTSMRQPONMLKjumpsCStrongabcdefvwxyzBA brown fox jumps over the lazy dog" false
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 "e quick brown fox jum0987654321azy dog" "abcdefghijklmnopqrstuvyz" false
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 "dog121" "dog121" true
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 "throng" "rthrong" true
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1" "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1" true
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 "0987654The quick brown fox jumps over the lazy dog21" "0987654The quick brown fox jumps over the lazy dog21" true
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling speZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZecter of my gdear gazelle!own fox jumps over the lazy do" "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" false
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 "0987654The quick brown fox jumps 182345lohedrWl!oover the lazy dog21" "0987654The quick brown fox jumps 182345lohedrWl!oover the lazy dog21" true
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 "gazelle!" "hqudazThebrGod!" false
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 "Sttorong" "Sttrong" true
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 "The hquick browwn fox jumps over the lazy dog" "The hquick brown fox jumps over the lazy dog" true
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 "abcdefghuijknopqrstuvwxyz" "The quick brown fox jumps ovve the lazy dog" false
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 "God! Amaze a stunning, gorgeous, bewitching, and dazzling spttolohedrWl!ocoecter of my gdear gazelle!" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" false
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 "lazyx" "juer" false
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 "tacoovenrcspecterat" "tacocspecterat" false
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 "of" "ZYXWVUTSRQPONMLKJIHGFEDCBA" false
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 "123456789" "123456790" false
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 "mayy" "hbe" false
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 "tacocspectera1234r5Hello,lohedrWl!ot" "gtdeThe Force Is Sthrong With Your" false
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 "of" "of" true
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 "God! Amaze a stunn,678090l!ogrce" "God! Amazar gazelle!" false
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 "tacocspecteroat" "tacocspecterat" true
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 "mmay" "madbewitching,y" false
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1" "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitchille!own fox jumps over the lazy do1" true
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 "mm" "God!" false
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 "gzgaze!" "Strongabcdefghijknoxyz" false
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 "StrongabcddeitThe  Force Is Strong Wth Youz" "StrongabcdeitThe  Force Is Strong Wth Youz" true
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 "taoocafoStron1234r5Hello,lohrW12345lohedr!Wl!o" "The quick brown fox jumps overStrongabcdefghijknoxyzgazelle!he lazy dog" false
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 "gmay" "0987654The quick brown fox jumps over the lazy dog21" false
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 "gazcattaco" "abcdefghuijknopqrstuvwxyz" false
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 "cattlohedrWl!gaze!oco" "cattlohedrWl!gaze!oco" true
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 "1The Force Is Sttrong With You2345You6789960" "122345678990" false
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 "Strongabcdefghijknopqrstuvwxyz" "0987654322The hqudazThebrGod! Amaze a stunning,678090l!ogrce, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1" false
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 "m" "m" true
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 "foStrongrce" "gazelle!own" false
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 "0987Yourat654321" "0987Yourat654321" true
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 "cattlohedrWl!oco" "gazelle!own" false
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 "The Force Is Strong With You" "The Force Is Sttrong With You" true
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 "Sttoong" "cat" false
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 "tacocspecteThe Fo With Yourat" "tacocspecteratabcdefghijklmnoprqrstuvwxyz4321" false
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 "Tbrown fox jumps over the lazy dog" "Tbrown fox abcdefghijklmnopThejumps over the lazy dog" false
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 "12o345lohmedrWl!o" "Thcaattaccoe Force Is Strongabcdefghijknopqrstuvwxyz With You" false
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 "The hquick brown fox jumps over the lazy dog" "The quick brown fox jumps ove the lazy dog" true
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 "The quick brown fox jumps over thle lazy dog" "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" false
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 "0987Yourat654321" "0912o345loheWthdrWl!o87Yourat654321" false
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 "gagazelle!cteratze!" "gaze!" false
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 "Strongabcdefg12345lohedrWl!o ,67890hijknopqrstuvwxyz" "forrceWith" false
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 "The quick brown fox jumps over the lazy dog" "ovenr" false
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 "dazzling" "tacocspectergtdeart" false
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 "The quick brown fox jumps over the lThe hquick brown fox jumps over the lazy dog dog" "Tbrown fox jumps ovenr the lazy dog" false
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 "orgoverStrongabcdefghijknoxyzgazelle!heeous," "The quick brown fox jumps over the lazy dog" false
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 "catmayy" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" false
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 "gazel!le!" "cattaco" false
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZe" "ZYXWVUTSRQPONMLKJIHGFEDCBA" false
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 "Sthrobewitching,ng" "Sthrobewitching,ng" true
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 "lazyx" "gazgcattaco" false
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 "The Force Is Strongabcdefvwxyz Wityh You" "The Force Is Strongabcdefvwxyz Wityh You" true
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 "God! Amaze a stunning, gorgeous, bewi tching, and dazzling specter of my gdear gazelle!" "gaze!" false
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 "may the force be with you" "may the force be with you" true
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 "Sthrobewitching,ng" "The Force Is Strong W ith You" false
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 "foStron1234r5Hello,lohedrW12345lohedr!Wl!o ,678090l!ogrce" "foStrongrcThe hquick brown fox jumps over the lazy doge" false
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 "Tbrown fox jumps over the lazyx dog" "Tbrown fox jumps over the lazyx dog" true
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 "beabcdefghijklmnopqrstuvwxyz" "1234567890" false
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 "tacoabcdefghijklmnoprqrstuvwxyzcat" "tacoabcdefghijklmnoprqrstuvwxyzcat" true
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" "God! Amaze a stunning, gorgeous, bewitching, and dazzlilng specter of my dear gazelle!" true
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 "Tbrown fox abcdefghijklmnopThejumps over the lazy dog" "Tbrown fox jumps over the lazy dog" false
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 "f" "f" true
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 "foxdog" "mayyy" false
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 "tacocspectera1234r5Hello,lohedrWl!ot" "tacocspecteThe Force Is Sthrong With Yourat" false
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 "habcddogefghijklmnopqrstuvwxyz" "morgeous,ayy" false
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 "gzgaze!" "12345You678990" false
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!" "The Force Is Strong Wth You" false
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 "Sttoong" "Sttoong" true
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 "StStro" "Sttro" true
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 "abcgorgeous,defghijknopqrstuv0987654321wxyz" "abcgorgeous,defghi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv0987654321wxyz" false
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 "ezzzezezezezezezeeeezezezezezezezeeee" "0987654321" false
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 "The quick brown fox jumps ovve the lazy dog" "The quick brown  fox jumps ovve the lazy dog" true
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 "mamyy" "mayy" true
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 "12345lohedr!Wl!o ,678090" "12345lohedr!Wl!o ,678090" true
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 "12345lohedrWl!o" "Hello, World!" false
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 "Hello, World!" "gggaze!" false
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 "09876543221" "Sthrong" false
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 "Iofs" "cattlohedrWl!oco" false
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 "iaueoaiueiiaaa" "iaueoaiueiiaaa" true
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 "y" "you" false
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 "Yuou" "Yuou" true
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" "tacocspectet" false
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 "habcddogefghijklmnopqrstuvwxyz" "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" false
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 "juer" "juer" true
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 "12345lohedrWl!o" "The Force IsYourat Strong With You" false
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 "theyou" "theyou" true
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 "ZYXWVUTSMRQPONMLKJIGHGFEDTbrown fox jumps over the lazy dogCBA" "ZYXWVUTSMRQPONMLKJIGHGFEDCBA" false
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 "0987654322The hqudazThebrGod! Amaze a stunning,678090l!ogrce, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1" "ZYXWVUTSRQPONMLKJIHGFEDCBA" false
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 "ZYXWVUTSMRQPONMLKjumpsCBA" "ZYXWVUTSMRQPONMLKJI12345lohedr!Wl!forceoGHGFEDCBA" false
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 "Stabcdefghijklmnopqrrstuvwxyz" "Sttro" false
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 "mmay" "of" false
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 "wtith" "habcddogecfghijklmnopqrstuvwxyz" false
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 "e quick brown fox jum0987654321azy dog" "The hquick brown fox jumps over the lazy dog" false
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 "Tbrown fox jumps over the lazyx ddazTheog" "Tbrown fox jumps over the laszyx dog" true
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 "ZYXWVVUTSRQPONMLKJIHGFEDCBA" "ZYXWVUTSRQPONMLKJIHGFEDCBA" true
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 "abcdefghijklmnuvwxyz" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" false
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 "yuou" "yuou" true
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 "gazelle!own" "Sthrobewitching,ng" false
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 "force" "force" true
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of ,678090l!ogrcemy gdear gazelle!" "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!" false
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 "SttrZYXWVVUTSRQPONMLKJIHGFEDCBAong" "Sttrong" false
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 "abcdefghijklabcdefghijklmnouvwxyzmnopqrstuvyz" "abcdefghijklmnopqrstuvyz" false
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 ",67890hijknopqrstuvwxyz" "gaze!" false
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 "tacocspectera1234r5Hello,lohedrWl!ot" "tacocspectera1234r5Hello,lohedrWl!ot" true
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "abcdghijklmnopqrstuvwxyz" false
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 "Tbrown fox jumps over the lastaoo" "Tbrown fox jumps over the lastaoo" true
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 "Sttro" "tacocspeGodof!e Amaze a stunning, gorgetacoabcdefghijklmnoprqrstuvwxyzcatous, bewitching, and dazzling specter of my dear gazelle!cterat" false
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 "madbewitching,,y" "madbewitching,y" true
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 "tacocspecteThe Force Is Sthrong With Yourat" "gggaze!" false
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 "The Force Is Strongabcdefghijknopqrstuvwxyz With You" "iwith" false
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 "iwforrceith" "juer" false
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 "God! Amaze a stunning, gorgeous, bewi tching, and dazzling specter of my gdear gazelle!" "God! Amaze a stunning, gorgeous, bewi tching, and dazzling specter of my gdear gazelle!" true
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gadear gazelle!own fox jumps over the lazy do" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" false
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 "Tbrown fox jumps over the lazyx dog" "may theThe Force Is Strong Wth You force be with you" false
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 "1234abcdefghijklmnopqrrstuvwxyz0" "12345lohedrWl!o,678090" false
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 "GoGd!" "God!" true
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 ",6708090l!ogrcemy" "forrce" false
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 "12345lohedrWl!o ,67890" "," false
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 "tacocspeGodof!e" "Sttrng" false
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 "gagazelle!cteratze!" "cattlohedrWl!oco" false
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling speZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZecter of my gdear gazelle!own fox jumps over the lazy do" "cattaco" false
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 "sgazelle!tunning," "mayy" false
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 "ZYXWVMLKJIHGFEDCBA" "the" false
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gadear gazelle!own fox jumps over the lazy do" "maay" false
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 "12345cat678990catacoovenrcspecteratttaco" "catacoovenrcspecteratttaco" false
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 "gazelle!" "gllae!" false
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 "The Force Is Strongabcdefghijknopqrstsuvwxyz With You" "12o345loheWthdrWl!o" false
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 "12345lostunning,hedrWl!o" "iaueoaiueiiaaa" false
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 "StttrSo" "Sttro" true
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 "f1The Force Is Sttrong With You2345You6789960" "force" false
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 "dog" "Tbrown fox abcdefghijklmnopThejumps over the lazy dog" false
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 "may the force be wiaueoaiueiiaaaith you" "The quick brown fox jumps over the lThe hquick brown fox jumps over the lazy dog dog" false
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 "mm" "bro" false
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 "ZYXWVUTSMRQPOsltunning,NMLKjumpsCBA" "ZYXWVUTSMRQPOsltunning,NMLKjumpsCBA" true
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 "1234567890" "f" false
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 "God! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!" "God! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!" true
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 "bro" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" false
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 "specter" "fforce" false
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 "StrongabcdefghijklohedrWl!onopqrstuvwxyz" "0987654322The hqudazThebrGod! Amaze a stunning,678090l!ogrce, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox ejumps over the lazy do1" false
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 "laszyx" "iwith" false
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 "tacoabcdefghijklmnoprqrstuvwxyzcat" "tacoabcdefghijklmn,67890oprqrstuvwxyzcat" false
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 "Tbrown fox jumps over the lazyx dog" "Tbrown foxgggaze! jumps over the lazyx dog" false
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 "caattacco" "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!" false
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 "taco122345678990cspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat" "lastaoo" false
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 "abcdefghiGod! Amaze a stunning, abcdefghijklmnoprqrstuvwxyzgorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "God! Amaze a stunning, gorgeous, bewitching, and dazzling ar gazelle!" false
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jtacocspecteTheumps over the lazy dog specter of my gdear gazelle!" "The Force Is Strong Wth You" false
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 "abcdefgbrohijknopqrstuv0987654321wxyz" "abcdefghijknopqrstuv0987654321wxyz" true
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 "e quick brownc fox jum0987654321azy dog" "abcdefghijklmnopqrstuvyz" false
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 "ith" "throng" false
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 "abcdefghijklmnuvwxyz" "The" false
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 ",67890hijknopqrstuvwxyz" "foStron1234r5Hello,lohedrW12345lohedr!Wl!o ,678090l!ogrce" false
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jtacocspecteTheumps over the lThe Force Is Strongabcdefghijknopqrstsuvwxyz With Youazy dog specter of my gdear gazelle!" "The Force Is Strong Wth You" false
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 ",678090" "12345lohedrWl!o ,67890" false
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 "foStrGod! Amaze agazellae! stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!ongrce" "Thcaattaccoe Force Is Strongabcdefghijknopqrstuvwxyz With You" false
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 "abcgorgeous,defghi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv09T87654321wxyz" "abcgorgeous,defghi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv0987654321wxyz" true
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 "theyou" "gzaze!" false
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "forrceWith" false
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 "gaaze!" "gaze!" true
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 "Strongabcdefghijknopqrstuvwxyz" "0987654322The hqudazThebrGod! Amaze a stunning,678090l!ogrce, gorgeoustunn,678090l!ogrces, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1" false
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 "maay" "tacocat" false
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 "gazel!le!" "12345You6" false
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" "0987654The quick brown fox jumps 12345lohedrWl!oover the lazy dog21" false
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 "12345lohedrWl!o ,67890" "iaueoaiueiiaaa" false
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 "tacoovenrcspecterat" "caatbewitchabcdefghijklmnopqrstuvyzing,taco" false
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 "theyou" "g182345lohedrWl!ooverzaze!" false
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1" "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1" true
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 "foStrGod! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!oengrce" "foStrGod! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!ongrce" true
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 "12345lohedr!Wl!forceo" "wSthrongith" false
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 "cattlohedrWl!oco" "God! Amaze a stunning, gorgeous, beabcdefghuijknopqrstuvwxyzwitching, and dazzling specter of my dear gazelle!" false
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 "ZYXWVUTSRQPONMLKJIHGFEDCBA" "12345lohedrWl!o,678090" false
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do" "1234r5Hello,lohedrWl!o" false
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 "098765423221" "The quick brown fox jumps ovve the lazy dog" false
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 "hbe" "mayy" false
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 "bbbbbbbbaaaaaaaaaaaaaabcdefghijklmnThe Force Is Strong Wth Youopqrstuvwxyzaaaaaaaa" "bbbbbbbbaaaaaaaaaaaaaabcdefghijklmnThe Force Is Strong Wth Youopqrstuvwxyzaaaaaaaa" true
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 "12345678gorgeous,90" "God! nAmaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" false
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 "The quick browlazyn fox jumr the lazy dog" "The quick brown fox jumr the lazy dog" true
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 "jtacocspecteTheumps" "The quick brown fox jumps over the lazy dog" false
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 "abcgorgeous,defguhi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv0987654321wxyz" "abcgorgeous,defghi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv0987654321wxyz" true
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 "12345cat678990catacoovenrcspecteratttaco" "12345cat678990catacoovenrcspecteratttaco" true
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 "gazcattaco" "gazcattaco" true
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 "lastaoto" "lastaoto" true
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 "StrongabcdeitThe  Force Is Strong Wth YfoStrGod! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!oengrceouz" "StrongabcdeitThe  Force Is Strong Wth Youz" false
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 "iwhith" "iwith" true
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 "abcdefghijklmnopqrrstuvwxyz" "abcdefghijklmnopqrrstuvwxyz" true
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 "gzaze!" "gzaze!" true
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 "Tbrown jumps ovenr the lazy dog" "Tbrown jumps ovenr the lazy dog" true
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 "of" "0987h654The quick brown fox jumps over the lazy dog21" false
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 "oSthrong" "Sthrong" true
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 "e quick brown Strongabcdefghijknoxyzgazelle!fox jum098765432y1azy dog" "abcdefghijklmnopqrstuvyz" false
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 "God! nAmaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" "orgeous," false
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 "over" "oIofsver" false
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 "The Force Is Strongabcdefghijknopqrstuvwxyz With You" "The Force Is Strongabcdefghijknopqrstuvwxyz With You" true
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 "The hquick brown foxdog" "0987654321" false
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 "The Force Is Strongabcdefghijknopqrstsuvwxyz With You" "The hquick brown fox jumps over the lazy dog" false
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 "God! Amaze a stunning, gorgeoyuouus,! bewitching, and dazThe hquick brown fox jumps over the lazy dog spoecter of my gdear gazelle!" "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!" true
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling s peZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZecter of my gdear gazelle!own fox jumps over the lazy do" "hquick" false
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 "lastaoto" "lastathrongo" false
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 "Yourat" "throng" false
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jtacocspecteTheumps over the lazy dog specter of my gdear gazelle!" "mayyy" false
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 "12345lostunning,hedrWl!o" "you" false
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 "Amaze" "The quick brown fox jumps over the lazy dog" false
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 "Strongabcdefghijknoxyz" "Yuou" false
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 "GGd!" "God!" false
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 "Tbrown fox jumps ovenr the lazy dog" "abcdefghijklmnopqrstuvwxmorgeous,ayyyz" false
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 "The quick brown fox jumps ovve the lazy dcattacoog" "cat" false
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 "foStron1234r5Hello,lohedrW12345lohedr!Wl!o" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" false
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 "specterSthrng" "StrongabcdeitThe" false
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 "dog2123o45lostunning9,hedrWl!o ,678901" "dog21" false
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 "ZYXWVUTSMRQPONMLKJIHGFStrongabcdefghijknopqrstuvwxyzCBA" "f1The" false
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 "foStrGod! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!ongrce" "tu" false
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 "tacocat" "tacoFocat" false
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 "Strongabcdefghijknoxyz" "Yu" false
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 "9,6708090l!ogrcemy" "forrce" false
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 "abcdefghiGod! Amaze a sltunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "12345lostunning,hedrWl!o" false
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" true
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 "ZYXWVUTSMRQPONMLKJIHGFStrongabcdefghijknopqrstuvwxyzCBA" "1234567890" false
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 "GGd!m" "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!" false
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 "tacoabcdefghijklmnoprqrstugazcattacovwxyzcat" "tacoabcdefghijklmnoprqrstuvwxyzcat" true
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 "ce" "force" false
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jtacocspecteTheumps over the lazy dog spectlohedrWl!oer of my gdear gazelle!" "God!o Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jtacocspecteTheumps over the lazy dog spectlohedrWl!oer of my gdear gazelle!" true
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 "cattlohedrWl!gaze!oco" "ZYXWVUTSMRQPONMLKJIGHGFEDCBA" false
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 "The Force Is Strongabcdefghijknopqrstsuvwxyz With You" "12o345lohWl!o" false
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 "abcgorgeous,defguhi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv0987654321wxyz" "abcgorgeous,defguhi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv0987654321wxyz" true
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 "ZYXWVUTSMRQPONMLKjumpsCStrongabcdefvwxyzBA" "ZYXWVUTSMRQPONMLKjumpsCStrmay the force be wiaueoaiueiiaaaith youongabcdefvwxyzBA" false
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 "With" "0987654The quick brown fox jumps over the lazy dog21" false
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 "overStrongaabcdfefghiGod!bcdefghijknoxyzgazelle!he" ",67890hijknopqrstuvwxyz" false
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 "gagazellel!cterate!" "gaze!" false
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 "aStttrSoaaaaeeeiou" "aaaaiou" false
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 "12345lohedr!Wl!o ,678090" "iwith" false
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 "gtdeThe" "Tbrown fox jumps over the laszyx dog" false
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 "lastathrongo" "lastatthrongso" true
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 "wtith" "SttrSong" false
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 "caattacco" "rthrong" false
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 "gaz!elle!" "12345lohedrWrl!o ,678090" false
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 "dog" "odog" true
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 "abcdefghaijknopqrstuvwxyz" "tacocspectet" false
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 "ezzzezezezezezezeeeezezezezezezezeeee" "tacoabcdefghijklmnoprqrstuvwxyzcat" false
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 "Forceabcgorgeous,defghijknopqrstuv0987654321wxyz" "Forceabcgorgeous,defghijknopqrstuv0987654321wxyz" true
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 "wittheTheh" "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa" false
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 "Amaze" "0987654The quick brown fox jumps over the lazy dog2o1" false
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 "Sttrong" "ZYXWVUTSMRQPONMLAmazarKJIGHGFEDCBA" false
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 "12345cat678990catacoovenrcspecteratttaco" "Tbrown fox jumps over the lazy dog" false
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 "bbbbbbbbaaaaaaaaaaaaaaaaaaaaaaa" "bbbbbbbbaaaaaaaaaaaaaaaaaaaaaaa" true
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!" "abcgorgeous,defghijknopqrstuv0987654321wxyz" false
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 "127890" "127890" true
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 "God! Amaze a stunning, gorgeous, bewitchTbrown fox jumps over the laszyx doging, and dazStrongabcdefvwxyzer of my gdear gazelle!" "God! Amaze a stunning, gorgeous, bewitching, and dazStrongabcdefvwxyzer of my gdear gazelle!" false
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 "foSgtdeThe Force Is Sthrong With Yourtrongrce" "foStrongrce" false
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 "abcdefghiGod! Amaze a stunning, abcdefghijklmnoprqrstuvwxyzgorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz" "taco122345678990cspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat" false
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 ",678090" ",678sltunning,90" false
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" "cattlohedrWl!oco" false
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 "mabcdefghijklmnopThe Force Is Sthrong With Youayy" "God! Amaze a stunning, g orgeous, bewitching, and dazzling specter of my gtdear gazelle!" false
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 "speceter" "speceter" true
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 "aaabbbbbbbbaaaaaaaaaaaaaabcdefghijklmnThe Force Is Strong Wth Youopqrstuvwxyzaaaaaaaaaaeeeiou" "aaaaaeeeiou" false
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 "gazgcattaco" "yuou" false
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 "abcdefghijklmnoprqrstuvwxyz" "may the force be with" false
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 "0987Yourat654321" "0912o345l1234r5lohedrWl!o ,678090urat654321" false
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 "12345locattlohedrWl!ocohedr3Wl!o" "12345lohedr3Wl!o" false
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 "oagazellae!venr" "oagazellae!venr" true
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 "12345cat678990catacoovenrtacocspeabcdefghiGod! Amaze a sltunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyzcspecteratttaco" "12345cat678990catacoovenrcspecteratttaco" false
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 "" "abcd" false
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 "abcd" "" false
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 " " " " true
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 "abcdefghijklmnopqrstuvwxyz" "" false
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 "" "abcdefghijklmnopqrstuvwxyz" false
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 "a" "a" true
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 "\n\t" "\n\t" true
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 "!$%^&*" "*&^%$!" true
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 "aaeaaaeeedogiou" "aaaaaeeedogiou" true
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 "abcdefghijklmnopqrstuvwxyz" "may" false
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 "12345607890" "0987654321" true
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 "aaeaaaeeedogiou" "may" false
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 "The quick brown fox jumps over the lazy dog" "The quick brown fox jumps over the lazy dog" true
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 "may" "09876541321" false
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 "aaaastunning,aaaaaaaaaaaaaaaaaaaaaaabbbb" "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa" false
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 "The quick brown fobrownx jumps over the lazy dog" "The quick brown fox jumps over the lazy dog" true
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 "my" "The quick brown fox jumps over the lazy dog" false
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 "force" "ZYXWVUTSRQPONMLKJIHGFEDCBA" false
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" true
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 "1234567890" "may" false
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 "brown" "brown" true
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 "abcdefghijklmnopqrstutvwxyz" "abcdefghijklmnopqrstuvwxyz" true
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 "dear" "abcdefghijklmnopqrstuvwxyz" false
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 "abcdefghijklmnopqrhstuvwxyz" "ZYXWVUTSRQPONMLKJIHGFEDCBA" false
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 "abcdefghijklmnopqrstmayuvwxyz" "abcdefghijklmnopqrstmayuvwxyz" true
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 "12034567890" "may" false
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 "a" "The quick brown fox jumps over the lazy dog" false
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 "The quicky brown fox jumps over the lazy dog" "gazelle!" false
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 "maay" "may the force be with you" false
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 "and" "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa" false
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 "may" "stunning," false
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 "JAut" "JAut" true
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 "aaaaa" "aaaaaeeeiou" false
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee" "ezzzezezezezezezeeeezezezezezezezeeee" false
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 "aaeaaaeeedogiou" "aaaaaeeedHello," false
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbbdogiou" "aaaaaeeedHello," false
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 "With" "lohedrWl!o ," false
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 "The quick brown fox jumps over the lazy dog" "God! Amaze a stunning, gorggeous, bewitching, and dazzling specter of my dear gazelle!" false
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 "you" "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" false
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 "may the forcfe be with you" "may the forcfe be with you" true
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 "JAuAt" "JAut" true
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 "ezzzezezemay the forcfe be with youzezezezeeeezezezezezezezeeee" "ezzzezezezezezezeeeezezezezezezezeeee" false
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 "lohedrWl!o ," "Hello, World!" false
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 "nbrown" "you" false
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 "may" "may" true
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 "abcdefghijklmnopqrstutvwxyz" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" false
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 "abcdefghijklmnopqrstutvwxyz" "aaaaa" false
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 "ZeZeZeZeZeZeZeZeZeZeZeZeStrongZeZeZeZeZeZeZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" false
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 "may the forcfe be with you" "ezzzezezezezezezeeeezezezezezezezeeee" false
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 "ezzmay the force be with youemay the foreee" "ezzzezezemay the foreee" false
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 "dear" "dear" true
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 "over" "quick" false
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 "maay" "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou" false
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 "The quick brown fobHello, World!rownx jumps over the lazy dog" "fobrownx" false
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 "youemay" "ZYXWVUTSRQPONMLKJIHGFEDCBA" false
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 "brown" "brandwn" false
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 "aaaastunning,aaaaaaaaaaaaaaaaaaaaaaaabbbb" "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa" false
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 "Hello, World!" "aaaaa" false
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 "nbrown" "my" false
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 "abcdefghijklmnopqrstutvwxyz" "oabcdefghijklmnopqrstutvwxyz" true
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "Amaze" false
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 "youzezezezeeeezezezezezezezeeee" "aaaaaeeedHello," false
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 "JATheuAt" "JAut" false
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 "fox" "abcdTheefghijklmnopqrstuvwxyz" false
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee" "The quick brown fobrownx jumps over the lazy dog" false
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 "quick" "aaaaaeeedogiou" false
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 "JAuAt" "JuAut" true
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 "dWorld!rownxog" "ZYXWVUTSRQPONMLKJIHGFEDCBA" false
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 "nbrown" "JAut" false
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 "aaeeaaaee" "aaeaaaeeedogiou" false
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 "aaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "aaaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" true
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 "may the force be with you" "e Is Strong With You" false
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 "may the forcfe be with you" "may the forcfe be wit" false
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze" "ezzzezezemay the foreee" false
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 "the" "aaaastunning,aaaaaaaaaaaaaa" false
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 "With" "abcdefghijklmnopqrstuvwxyz" false
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 "," "aaaaaeeedogiou" false
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze" "The Force Is Strong With" false
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 "ezzmay the force be with youemay the foreee" "aaaastunning,aaaaaaaaaaaaaa" false
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 "aaeaaaeeeGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!aaaaaaaaaaaaaaaaaabbbbdogiou" "aaeaaaeeeGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!aaaaaaaaaaaaaaaaaabbbbdogiou" true
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 "may the forcfe be with you" "may the forcfe be with yoThe quick brown fobrownx jumps over the lazy dogu" false
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 "abcdefghijklmnopqrtvwxyz" "oabcdefghijklmnopqrstutvwxyz" false
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 "aaaaaeeeiou" "iaueoaiquickyueiiaaa" false
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 "and" "bbbbbbbbaaaaaaaaafobHello,aaaaaa" false
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 "abcdefghijklmnopqrstuvwxWorld!rownxyz" "abcdefghijklmnopqrstuvwxyz" false
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 "yobewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "forcfe" false
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 "abcdefghijklmnopqrtvwxyz" "may the forcfe be with yoThe quick brown fobrownx jumps over the lazy dogu" false
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 "my" "may" false
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 "bewitching," "may the forcfe be wit," false
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 "bewitching,aaaaaaaaaaaaaaaaaaaaabbbb" "bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" true
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 "abcxdefghijklmnopqrtvwxyz" "abcdefghijklmnopqrtvwxyz" true
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 "maay" "aaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" false
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 "tacocat" "The quicky brown fox jumps over the lazy dog" false
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 "aaaastunning,aaaaaaaaaaaaaaaaaaaaaaaabbbb" "aaaastunning,aaaaaaaaaaaaaaaaaaaaaaaabbbb" true
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 "bewitching," "God!" false
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZ,eZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" false
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 "yoThe" "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze" false
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 "ezzzezezThe Force Is Strong may the force be with youWithezezezezeeeezezezezezezezeeee" "Strong" false
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 "The quicky brown fox jumps over  the lazy dog" "brandwn" false
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 "brandwn" "and" false
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 "ZeZeZeZeZeZeZeZeZeZeZeZeStrongZeZeZeZeZeZeZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZe" false
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 "the" "the" true
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 "aaaaaa" "aaaaa" true
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 "iaueoaiueiabcxdefghijklmnopqrtvwxyziaaa" "iaueoaiueiiaaa" false
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 "abcdefghijklmnopqrstutvwxyz" "oabcdefghijklmnoThe Force Is Strong Witphpqrstutvwxyz" false
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou" "abcdefghijklmnopqrtvwxyz" false
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 "gorgeous," "aaaaaeeedogiou" false
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaiaueoaiueiabcxdefghijklmnopqrtvwxyziaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee" "ezzzezezezezezezeeeezezezezezezezeeee" false
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 "ZYXWVUTSRQSPONMLKJIHGFEDCBA" "ZYXWVUTSRQSPONMLKJIHGFEDCBA" true
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZ,eZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" "my" false
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 "JJAut" "JJAut" true
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 "ezzzezezemay tehe foreoabcdefghijklWorld!rownxmnopqrstutvwxyze" "ezzzezezemay tehe foreoabcdefghijklWorld!rownxmnopqrstutvqwxyze" true
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 "abcdefghijklmnopqrstuvwxWorld!rownxyz" "abcdefghijklmnopqrstuvwxWorld!rownxyz" true
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 "nbn" "JAut" false
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 "The Force Is Strong With You" "abcdefghijklmnopqrstuvwxWorld!rownxyz" false
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 "bewitchcattacoing," "bewitchhing," false
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 "" "aaaquickaaeeedogiou" false
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 "JuAlohedrWl!out" "bewitching,aaaaaaaaaaaaiaueoaiueiabcxdefghijklmnopqrtvwxyziaaaaaaaaaaaaaaaaaabbbb" false
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 "aaeeiou" "aaaaaeeeiou" true
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou" "ezzzezezezezezezeeeezezezezezezezeeee" false
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 "abcdefghijklmnopqrstuvwxWoprld!rownxyz" "abcdefghijklmnopqrstuvwxWorld!rownxyz" true
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 "mygorgeous," "my" false
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 "ezzzezezezezezezeeeezezezezezezezeeee" "dWorld!rownxog" false
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 "ezzmay the force be withh youemay the foreeee" "aaaastuanning,aaaaaaaaaaaaaa" false
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 "aaaastunning,aaaaaaaaaaaaaa" "aaaastunning,aaaaaaaaaaaaaa" true
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 "brown" "1234567890" false
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZ,eZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" "foreetheee" false
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZemay the forcfe be with youZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe" false
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 "dear" "ayouemaybcdefghijklmnopqrstuvwxyz" false
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 "my" "ymay" false
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 "eIs" "e" false
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 "gorgeous," "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou" false
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 "aaeaaaee12345607890edogiou" "aaaaaeeedHello," false
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 "e Is Strong With You" "the" false
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze" "yoThe" false
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 "abcdefghijklmnopqrhstuvwxyz" "JAut" false
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 "abccdefghijklmnopqrstuvwxyz" "abcdpefghijklyourstuvwxyz" false
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 "bewitbewitchcattacoing,ching," "God!" false
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 "aaeeiou" "aeaaaaeeeiou" true
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 "abcd!rownxyz" "abcdefghijklmnopqrstuvwxyz" false
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 "youzezezezeeeezezezezezezezeeee" "abcdefghijklmnopqrtvwxyz" false
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 "JuAut" "JAut" true
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 "force" "ZYXWVUTSRQPOUNMLKJIHGFEDCBA" false
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 "nand" "bbbbbbbbaaaaaaaaafobHello,aaaaaa" false
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 "wiaaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbbh" "with" false
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 "ezzzezezezezezezeeeezezezezezezezeeeZYXWVUTSRQSPONMLKJIHGFEDCBAe" "may" false
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 "ezzzezezThe" "may" false
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 "yoThe" "yoThe" true
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 "ezzzezezemay the foreoabcdefgGod! Amaze a stunning, gorgeou s, bewitching, and dazzling specter of my dear gazelle!hijklmnopqrstutvwxyze" "ezzzezezemay the foreoabcdefgGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!hijklmnopqrstutvwxyze" true
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou" "abcdefghijklmnopqrtvwxyyz" false
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 "the" "aaaastuandnning,aaaaaaaaaaaaaa" false
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 "The quicky brown fox jumps over the lazy do" "The quicky brown fox jumps over the lazy do" true
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze" "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze" true
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 "abcdefghijklmnopqrstmayuvwxyz" "abcdefghijklmnopzqrstmayuvwxyz" true
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 "JAuAt" "brown" false
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 "ezzzezezemay the foreoabcdoefghijklmZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZenopqrstutvwxyze" "specter" false
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 "my" "y" false
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 "The quick brown fox jumps over the lazy dog" "Witphpqrstutvwxyz" false
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 "abcdefghijklmnopqrstuvwxWoprld!rownxyz" "dogu" false
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 "With" "you" false
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 "aaeaaaee12345607890edogiou" "ezzezezezezezezezeeeezezezezezezezeeee" false
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 "abcdefghijklmnopqrstuvwxWorld!rownxyznfox" "abcdefghijklmnopqrstuvwxWorld!rownxyzfox" true
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 "bewitchcattacoing," "iaueoaiueiiaaaaalohedrWl!oa" false
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 "youZeZeZeZe" "youZeZeZeZe" true
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 "ezzmayabcdefghijklmnopqrstuvwxWorld!rownxyzfox the force be with youemay the foreee" "ezzmay the force be with youemay the foreee" false
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 "Hello, Wodrld!" "aThe Force Is Strong Withaaaa" false
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 "The quick brown fox jumpps over the lazy dog" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" false
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 "ezzmay the force be withh youemay the foreeee" "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!" false
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 "ZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZemay the forcfe be with youZeZeZeZe" false
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 "ezzmay the forc e be with youemay the foreee" "ezzmay the force be with youemay the foreee" true
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 "abcxdefghijklmnopqrtvwxyz" "abcxdefghijklmnopqrtvwxyz" true
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 "tacocat" "brown" false
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 "withWithaaaa" "with" false
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 "ezzzezezemay tehe foreoabcdefghijklWorld!rownxmnopqrstutvqwxyze" "ezzzezezemay tehe foreoabcdefghijklWorld!rownxmnopqrstutvqwxyze" true
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 "aaeaaaee123ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bbewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee45607890edogiou" "aaeaaaee12345607890edogiou" false
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 "JuAut" "foreoabcdoefghijklmZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZenopqrstutvwxyze" false
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 "The Force Is Strong Withu" "you" false
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 "stunniabcd!rownxyzng," "stunning," false
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 "The Force Is Strong Withu" "gazelle!ou" false
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 "ZYXWVUTSRQPOUNMLKJIHGFEDCBA" "ZYXWVUTSRQPOUNMLKJIHGFEDCBA" true
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 "nbwithWithaaaan" "nbn" false
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 "the" "ZYXWVUTSRQSPONMLKJIHGFEDCBA" false
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 "JuAut" "ezzzezezemay the foreee" false
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 "bewitching," "may the fwit," false
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 "may the fwit," "12345678390" false
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 "may the fwit," "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" false
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 "nbrown" "aaeaaaeeoeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou" false
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 "dWorld!rownxog" "ZYJuAutXWVUTSRQPONMLKJIHGFEDCBA" false
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 "and" "and" true
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 "abcdefghijklmnopqrstuvwxyz" "abcdefghijklmnopstuvwxyz" false
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 "yobewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "yobewitching,aaaaaaaaaaaaaaaaabbbb" true
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 "aaaaa" "aaaaa" true
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 "stunning," "The quick brown fox jumps over the lazy dog" false
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 "ezzfwift,he foreeee" "ezzfwift,he foreeee" true
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 "ezzzezezemay tehe foreoabcdefghijklWorvwxyze" "ezzzezezemay tehe foreoabcdefghijklWorld!rownxmnopqrstutvqwxyze" false
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 "The quicky brown fox jumps over the lazy do" "JuAut" false
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 "JAuAt" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe" false
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 "abhijklmnopqrtvwxyz" "," false
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 "may the forcfe be with you" "may theZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZe forcfe be wit" false
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 "bewitchcattacwithhg," "bewitchhing," false
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeiaueoaiquickyueiiaaaZZeZeZeZeZeZemay the forcfe be with youZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe" false
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 "fox" "abcdTheefghijklmnopqrstuvwyxyz" false
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 "abchdTheefghijklmnopqrstuvwxyz" "abcdTheefghijklmnopqrstuvwxyz" true
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 "abcdefghijklmnopqrhstuvwxyz" "ZYXWVUTSRQPONMLwitKJIHGFEDCBA" false
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 "abcdTheefghijklmnopqrstuvwxyz" "ezzzezezezezezezeeeezezezezezezezeeee" false
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 "youzezezezeeeeezezezezezezezeeee" "abcdefghijklmnopqrtvwxyz" false
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 "aaaastuforeoabcdefgGod!a" "bewitchhing," false
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 "12345607890" "01" false
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 "aaaaaaeeeiou" "aaaaaeeeiou" true
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 "ZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZe" "ZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZe" true
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 "over" "ezzzezezezezezezeeeezezezezezezezeeee" false
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee" "aaaaaeeeedHello," false
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 "ayouemaybcdefghijklmnopqrsftuvwxyz" "ayouemaybcdefghijklmnopqrstuvwxyz" true
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 "Force" "ezzzezezemay the foreee" false
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 "aaaeaaaee12345607890edogiou" "aaeaaaee12345607890eThe quicky brown fox jumps over the lazy dodogiou" false
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 "aaeaaaee123ezzzezezezezezezeeGod!" "The Force Is Strong With" false
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 "angazelle!hijklmnopqrstutvwxyzed" "and" false
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 "ayouemaybwithWithaaaacdefghijklmnopqrstuvwxyz" "ayouemaybwithWithaaaacdefghijklmnopqrstuvwxyz" true
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 "aafobrownxaaaeeeiou" "aafobrownxaaaeeeiou" true
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 "aaaaaeeeedHello," "aaaaaeeedHello," true
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeiaueoaiquickyueiiaaaZZeZeZeZeZeZemay" "ZYXWVUTSRQPONMLKJIHGFEDCBA" false
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 "Hello, World!" "aaaastunning,aaaaaaaaaaaaaa" false
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 "wit," "wit," true
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 "bewitching,aaaaaaaaaaaaaaaaaaaaabbbb" "bewitching,aaaaaaaaaaaaaaaaaaaaabbbb" true
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 "stunniabncd!rownxyzng," "The Force Is Strong Withu" false
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 "maay" "maay" true
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 "iaueoaiueiaiaaa" "iaueoaiueiiaaa" true
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 "brandwn" "brandwn" true
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 "abcdefghijklmnopqrstmayuabcdefghijklmnopqrstuvwxWorld!rownxyznfoxvwxyz" "abcdefghijklmnopqrstmayuabcdefghijklmnopqrstuvwxWorld!rownxyznfoxvwxyz" true
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 "Jt" "JWithaaaaAut" false
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 "gorgeous," "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze" false
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 "gorgeous," "JAuA" false
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 "Amaze" "abcxdefghijklmnopqrtvwxyz" false
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "foreee" false
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 "ZYXWVUTSRQPONMLwitKJIHGFEDCBA" "0987654321" false
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 "may the forcfe be with yoThe quicvk brown fobrownx jumps over the lazy dogu" "abcdefghijkwithhlmnopqrtvwxyz" false
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "aaaaaaaaaaaaaaaaaaaaaabbbb" true
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 "ezzzezezezezezezeeeezezThe quick brown fox jumps over the lazy dogezezezezezeeee" "ezzzezezezezezezeeeezezezezezezezeeee" false
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 "ezzzezezezezezezeeeezezezezezezezeeeZYXWVUTSRQSPONMLKJIHGFEDCBAe" "mmay" false
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 "JuAut" "JuAut" true
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 "abcdefghijklmnopqrstutvwxyz" "ZeZeZeZeZeZeZeZeJAuAZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" false
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 "oabcdefghijklmnoThe" "ezzzezezemay the foreohabcdefghijklmnopqrstutvwxyze" false
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 "aaaaaaaaaaaaaaaaaaaaaaaaaaabb" "you" false
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 "abcdetuvwxWoprld!rownxyz" "abcdefghijklmnopqrstuvwxWorld!rownxyz" false
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 "ablcdefghijklmnopqrstuvwxWoprld!rownxyz" "dogoabcdefghijklmnoTheu" false
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 "Witphpqrstutvwxyz" "ZYXWVUTSRQSPONMLKJIHGFEDCBA" false
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 "nbwithWithaaan" "nbn" false
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 "aaaeaaaee12345607890edogiou" "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou" false
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 "gorggeous," "iaueoaiueiiaaa" false
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 "Jt" "wit," false
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 "ZYXWVUTSRQPONMLKJIHGFEDCBA" "mygorgeous," false
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 "aaaeaaaee12345607890edogiou" "oabcdefghijklmnopqrstutvwxyz" false
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 "eIs" "ezzmay the force be with youemay the foreee" false
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 "aThe" "1234567890" false
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 "Hello," "abcdefghijkwithhlmnGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!opqrtvwxyz" false
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 "lohedrWl!o ," "Amaze" false
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 "gazelle!eezezezezezezezeeee" "aafobrownxaaaeeeiou" false
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 "youaaeaaaee12345607890eThe" "annd" false
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 "iaiquickyueiiaaa" "iaueoaiquickyueiiaaa" false
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 "Hello," "Helolo," true
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee" "with" false
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 "abcdefghijklmnopqrtvwxyz" "abcdefghijklmnopqrtvwxyz" true
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 "ZYXWVUTSRQSPONMFEDCBA" "ZYXWVUTSRQSPONMFEDCBA" true
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 "tacocat" "iaueoaiueiabcxdefghijklmnopqrtvwxyziaaa" false
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 "over" "bewitching," false
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 "abcdefghijklmnopqrstmayuabcdefghijklmnopqrstuvwxWorld!rownxyzZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZenfoxvwxyz" "abcdefghijklmnopqrstmayuabcdefghijklmnopqrstuvwxWorld!rownnxyznfoxvwxyz" false
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe" true
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 "bewitching,aaaaaaaaaabewitching,aaaaaaaaaaabbbb" "bewitching,aaaaaaaaaaaaaaaaaaaaabbbb" true
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 "ZYXWVUTSRQPONMLKJIHGFEDCBA" "ZjumpsYXWVUTSRQPONMLKJIHGFEDCBA" false
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 "aaaee" "aaeeaaaee" true
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 "You" "abcdefghijklmnopqrstmayuvwxyz" false
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 "aaaaaeeeiou" "aaaaaeeieiou" true
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 "aaeaaaeeeGod! Amazmay the forcfe be with yoThe quick brown fobrownx jumps over the lazy dogue a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!aaaaaaaaaaaaabaaaaabbbbdogiou" "aaeaaaeeeGod! Amazmay the forcfe be with yoThe quick brown fobrownx jumps over the lazy dogue a stunning, gorgeous, bewitching, aand dazzling specter of my dear gazelle!aaaaaaaaaaaaabaaaaabbbbdogiou" true
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 "fox" "aaaaaaeeeiou" false
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 "uJAut" "JAut" true
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 "bewitching," "Godnand!" false
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 "may the force be with y" "The Force Is Strong With You" false
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 "a" "ado" false
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 "aaaquickaeeedogi" "aaaquickaaeeedogi" true
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 "quiaaaastuandnning,aaaaaaaaaaaaaack" "quick" false
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 "iaueoaiueiaiaaa" "abcdefghijklmnopqrstmayuabcdefghijklmnopqrstuvwxWorld!rownnxyznfoxvwxyz" false
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeforeohabcdefghijklmnopqrstutvwxyzeeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" false
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeStrongZeZeZeZeZeZeZeZeZeZe" false
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 "The quicky brown fox jumps over the lazy dog" "quicky" false
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 "gorgeous," "JJAuA" false
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 "ezzfwift,he fore" "ezzfwift,he foreeee" true
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 "gaaaaaaaaaaaaaaaaaaaaaaaaaaaabbzelle!eezezezezezezezeeee" "aafobrownxaaaeeeiou" false
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 "The quick brown fox jumps over the lazy dog" "bewitchcattacoing," false
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 "gazelle!" "abcdefghijklmnopqrstmayuabcdefghijklmnopqrstuvwxWorld!rownnxyznfoxvwxyz" false
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 "abccdefghijklmnopqrstuvwxyz" "abcd!rownxyz" false
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee" "aaaaaeeeedHell," false
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou" "aaaeaaaeea12345607890edogiou" false
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 "ZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZe" "nbn" false
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 "aaaastunning,aaaaaaaaaaaaaaaaaaaaaaabbbb" "oabcdefghijklmnopqrstutvwxyz" false
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 "The Force Is Strong Withu" "aaaaaeeeedHello," false
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 "JAuAt" "0987654321" false
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 "stunning," "aaaquickaeeedogi" false
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 "quiaaaasuaWorld!ndnning,aaaaaaaaaaaaaack" "quWithu,aaaaaaaaaaaaaack" false
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 "nbrownoabfcdefghijklmnoeIsThe" "The Force Is Strong With You" false
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 "lohedrWl!o ," "lohedrWl!o ," true
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 "gaaaaaaaaaaaaaaaaaaaaaaaaaaaabbzelle!eezezezezezezezymayeeee" "JuAut" false
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 "ZeZeZeZeZeZeZeZeJAuAZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZequicvkZeZeZeZeZeZeZeZeZeZeZeZe" "abcdefghijklmnopqrstutvwxyz" false
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 "ayouemaybcdefghijklmnopqrsftuvwxyz" "with" false
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 "ayouemaybwithWithaaaacdefghijklmnopqrstuvwxyz" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe" false
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 "aaaeaaaee12345607890edogiou" "JuAlohedrWl!out" false
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 "abcdetuvwxWoprld!rownxyz" "abcdetuovwxWoprld!rownxyz" true
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 "aaaastunning,aaaaaaaaaaaaaa" "the" false
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 "ZeZeZeZeZeZeZeZeZeZeZeZeZeZ,eZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZ,eZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" true
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 "tezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze" "the" false
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 "bewitbewforehcattacoing,ching," "God!" false
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 "Jt" "The Force Is Strong With You" false
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 "bewitching," "Amazmay" false
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 "ezzzezezemay the foreoabcdoefghijklmZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZenopqrstutvwxyze" "ezzzezezemay the foreoabcdoefghijklmZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZenopqrstutvwxyze" true
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 "aaaastunning,aaaaaaaaaaaaaaaaaaaaaaabbbb" "abcdetuvwxWoprld!rownxyz" false
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 "aaeaaaee12345607890edogiou" "aaeaaaee12345607890edogiou" true
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee" "aaaaaeeeiou" false
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 "ezzmayabcdefghijklmnopqrstuvwxWorld!rownxyzfox the force be with youemay the foreee" "ezzmay the force be with youemay tthe foreee" false
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 "World!you" "you" false
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 "Witphpqrstutvwxyz" "ZYXWVUTSRQSPONMLKJIHGFEDCBBA" false
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 "nbrown" "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou" false
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 "fore" "fore" true
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 "do" "abcdefghijkwithhlmnGod!" false
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 "ZYXWVUTSRQPONMLKJIHGFEDCBA" "ZeZeZeZeZeZeZeZeJAuAZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe" false
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 "stunniabcZYJuAutXWVUTSRQPONMLKJIHGFEDCBAd!rownxyzng," "stunniabcd!rownxyzng," false
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 "tacocat" "bewitbewitchcattacoing,ching," false
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 "brarndwn" "brandwn" true
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 "123456foreoabcdefgGod!890" "1234567890" false
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 "aaaeaaaee12345607890edogiou" "oabcdefghijeklmnopqrstutvwxyz" false
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 "fobrowyouZeZeZeZenx" "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa" false
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 "ZYXWVUTSRQPONMLKJIHGFEDCBA" "brown" false
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 "aaeaaaee12345607890edogiou" "aaeaaaee123ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bbewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee45607890edogiou" false
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 "fabcdefghijklmnopqrhstuvwxyzoreohabcdefghijklmnopqrstutvwxyze" "aaaaaeeedogiou" false
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 "ablcdefghijklmnopqrstuvwxWoprld!rownxyz" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZe" false
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 "ZYXWVUTSRQPONMLKJIHGFEDFCBA" "yobewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" false
    printfn "ok 949 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 950 "abcdetuovwxWoprld!rownxmyyz" "abcdetuovwxWoprld!rownxyz" false
    printfn "ok 950 HEP_OK_TOKEN"
    check 951 "ZYXWVUTSRQPOUForceNMLKJIHGFEDCBA" "brandw" false
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 "aaaastunning,aaaaaaaaaaaaaa" "aaaastuquicvknning,aaaaaaaaaaaaaa" false
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 "nbwithWithaaan" "nabcdefghijklmnopqrstmayuvwxyzbn" false
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 "specter" "specter" true
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 "witheZeZeZZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZeth" "witheZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZeth" true
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 "nbrownoabfcdefghijklmnoeIsThe" "yobewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" false
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 "foreetheee" "catctaco" false
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 "aaaastuforeoabcdefgGod!a" "my" false
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 "bewitchingwitheZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZeth," "bewitchezzfwift,heing," false
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 "mmay the fwit,ay" "stunning," false
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 "eIsZYXWVUTSRQSPONMFEDCBA" "ezzzezezemay tehe foreoabcdefghijklWorvwxyze" false
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 "withWThe quick brown fox jumps over the lazy dogithaa" "ezzmay" false
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 "abcdefghigazelle!eezezezezezezezeeeejklmnopqrtvwxyz" "abcdefghigazelle!eezezezezezezezeeeejklmnopqrtvwxyz" true
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 "aaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" "aaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbb" true
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 "ee12345607890edogiou" "aaaeaaaee12345" false
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 "The Force Is Strong Witrh" "The Force Is Strong With" true
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 "youzezezezeeeeezezezezezezezeeee0987654321" "God! Amaze a stunning, gorggeous, bewitching, and dazzling specter of my dear gazelle!" false
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 "ezzzezezemay the foreoabcdefgGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!hijklmnopqrstutvwxyze" "e Is Strong With You" false
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 "ZeZeZeZeZeZeZeZeJAuAZeZeZeZeZZeZe" "ZeZeZeZeZeZeZeZeJAuAZeZeZeZeZZeZe" true
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 "ZYXWVUTSRQSPONMLKJIHGFEDCBBA" "ZYXWVUTSRQSPONMLKJIHGFEDCBBA" true
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 "12345607890" "12345607890" true
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 "AmaJJAuAze" "aaeaaaee123ezzzezezezezezezeeGod!" false
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 "abcdefghijkwithhlmnopqrtvwxyz" "stunniabcd!rownxyzng," false
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 "youZeZeZeZe" "aaeaaaeeeGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!aaaaaaaaaaaaaaaaaabbbbdogiou" false
    printfn "ok 974 HEP_OK_TOKEN"
    check 975 "lohedrWl!o" "ezzzezezemay the foreoabcdefgGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!hijklmnopqrstutvwxyze" false
    printfn "ok 975 HEP_OK_TOKEN"
    check 976 "iaiquickyueiiaaa" "12345678390" false
    printfn "ok 976 HEP_OK_TOKEN"
    check 977 "bewitcZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZe" "lohedrWl!o ," false
    printfn "ok 977 HEP_OK_TOKEN"
    check 978 "dWorld!Forcerownxog" "dWorld!rownxog" false
    printfn "ok 978 HEP_OK_TOKEN"
    check 979 "stunniabcd!rownxyzng," "stunniabcd!rownxyzng," true
    printfn "ok 979 HEP_OK_TOKEN"
    check 980 "abcdefghijklmnopqrstuvwxWorld!rownxyz" "abcdefghijjklmnopqrstuvwxyz" false
    printfn "ok 980 HEP_OK_TOKEN"
    check 981 "ezzzezezemay the foreoabcdefgGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!hijklmnopqrstutvwxyze" "ezzzezezemay the foreoabcdefgGod! Amaze a stunning, gorgeou s, bewitching, and dazzling specter of my dear gazelle!hijklmnopqrstutvwxyze" true
    printfn "ok 981 HEP_OK_TOKEN"
    check 982 "bewidogezezezezezeeeehing," "Amazmay" false
    printfn "ok 982 HEP_OK_TOKEN"
    check 983 "foxran" "bran" false
    printfn "ok 983 HEP_OK_TOKEN"
    check 984 "e Is Strong With You" "e Is Strong With You" true
    printfn "ok 984 HEP_OK_TOKEN"
    check 985 "abcdefghijklmnopqrstutvwx" "aaaaa" false
    printfn "ok 985 HEP_OK_TOKEN"
    check 986 "ezzzezezezezezezeeeezeezezezezezezeeee" "ezzzeHello, Wodrld!zezezezezezeeewithhezezezezezezezeeee" false
    printfn "ok 986 HEP_OK_TOKEN"
    check 987 "abcdefghijkwithhlmnGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!opqrtvwxyz" "abcdefghijklmnotacocatpqrstmayuabcdefghijklmnopqrstuvwxWorld!rownxyznfoxvwxyz" false
    printfn "ok 987 HEP_OK_TOKEN"
    check 988 "ZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZemay the forcfe be with youZeZeZeZe" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe" false
    printfn "ok 988 HEP_OK_TOKEN"
    check 989 "aaaaa" "aaa" true
    printfn "ok 989 HEP_OK_TOKEN"
    check 990 "ezzzezezemay tehe foreorvwxyze" "ezzzezezemay tehe foreoabcdefghijklWorld!rownxmnopqrstutvqwxyze" false
    printfn "ok 990 HEP_OK_TOKEN"
    check 991 "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee" "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee" true
    printfn "ok 991 HEP_OK_TOKEN"
    check 992 "He!" "Hello, Wodrld!" false
    printfn "ok 992 HEP_OK_TOKEN"
    check 993 "abcdefghijklmnopqrstutvwbxyz" "abcdefghijklmnopqrstutvwbxyz" true
    printfn "ok 993 HEP_OK_TOKEN"
    check 994 "aaeaaaee123ezzzezezezezezezeeGod! Amaze a sGtunning, gorgeous, bbewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee45607890edogiou" "aaeaaaee123ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bbewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee45607890edogiou" true
    printfn "ok 994 HEP_OK_TOKEN"
    check 995 "dWorld!rownxog" "dWorld!rownxog" true
    printfn "ok 995 HEP_OK_TOKEN"
    check 996 "iaueoaiueiiaaaaalohedrWl!oa" "thhe" false
    printfn "ok 996 HEP_OK_TOKEN"
    check 997 "abcxdefghijkklmnopqrtvwxyz" "JJAuA" false
    printfn "ok 997 HEP_OK_TOKEN"
    check 998 "aaeaaaeeeGod! Amaze a stunning, gorgeous, bewitching, andaaaaaaaaaaaaaaabbbbdogiou" "aaeaaaeeeGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!aaaaaaaaaaaaaaaaaabbbbdogiou" false
    printfn "ok 998 HEP_OK_TOKEN"
    check 999 "quickghijklyourstuvwxyz" "abcdpefghijklyourstuvwxyz" false
    printfn "ok 999 HEP_OK_TOKEN"
    ()

let chunk0020 () =
    check 1000 "AmaabcdefghijklmnopqrstmayuabcdefgohijklmnopqrstuvwxWorld!rownnxyznfoxvwxyzze" "ezzezezezezezezezeeeezezezezezezezeeee" false
    printfn "ok 1000 HEP_OK_TOKEN"
    check 1001 "dear" "ayouremaybcdefghijklmnopqrstuvwxyz" false
    printfn "ok 1001 HEP_OK_TOKEN"
    check 1002 "Hello, World!" "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeforeohabcdefghijklmnopqrstutvwxyzeZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZe" false
    printfn "ok 1002 HEP_OK_TOKEN"
    check 1003 "09876541321" "aaaaaeeieJAuAtu" false
    printfn "ok 1003 HEP_OK_TOKEN"
    check 1004 "ezzmay the force be with youemay the foreee" "ezzzezezfemay the foreee" false
    printfn "ok 1004 HEP_OK_TOKEN"
    check 1005 "eaaeeiou" "may the forcfe bhe wit" false
    printfn "ok 1005 HEP_OK_TOKEN"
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
