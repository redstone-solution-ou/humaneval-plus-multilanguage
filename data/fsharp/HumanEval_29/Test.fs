module Test

open System
open Solution

let check (c: int) (strings: string list) (prefix: string) (expected: string list) : unit =
    let result = filterByPrefix strings prefix
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected

let chunk0000 () =
    check 0 ([]) "john" ([])
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 (["xxx"; "asd"; "xxy"; "john doe"; "xxxAAA"; "xxx"]) "xxx" (["xxx"; "xxxAAA"; "xxx"])
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 ([]) "" ([])
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 (["abc"; "abcd"; "abcde"]) "abc" (["abc"; "abcd"; "abcde"])
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 (["xyz"; "efg"; "hij"]) "a" ([])
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 (["cat"; "dog"; "bat"]) "elephant" ([])
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 (["apple"; "banana"; "orange"; "apricot"; "kiwi"]) "ap" (["apple"; "apricot"])
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 (["a"; "ab"; "abc"; "ba"; "bb"; "bc"]) "a" (["a"; "ab"; "abc"])
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 (["zzz"; "zzz"; "zzz"]) "z" (["zzz"; "zzz"; "zzz"])
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 (["hello"; "world"; "house"]) "h" (["hello"; "house"])
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 (["apple"; "orange"; "banana"]) "b" (["banana"])
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 (["python"; "java"; "javascript"; "c++"]) "java" (["java"; "javascript"])
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 (["hello"; "world"; "heworldlo"; "house"]) "h" (["hello"; "heworldlo"; "house"])
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 (["cat"; "dog"]) "apricot" ([])
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 (["hello"; "world"; "heworldlo"; "house"]) "hh" ([])
    printfn "ok 14 HEP_OK_TOKEN"
    check 16 (["world"; "heworldlo"; "house"]) "h" (["heworldlo"; "house"])
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 (["apple"; "banana"; "orange"; "apricot"; "kiwi"]) "a" (["apple"; "apricot"])
    printfn "ok 17 HEP_OK_TOKEN"
    check 22 (["hello"; "world"; "house"]) "" (["hello"; "world"; "house"])
    printfn "ok 22 HEP_OK_TOKEN"
    check 24 (["hello"; "world"]) "" (["hello"; "world"])
    printfn "ok 24 HEP_OK_TOKEN"
    check 27 (["hello"; "world"; "house"]) "hh" ([])
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 (["apple"; "orange"; "hello"]) "bananab" ([])
    printfn "ok 28 HEP_OK_TOKEN"
    check 32 (["xyz"; "efg"; "hij"; "hij"]) "aaaajavascript" ([])
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 (["apple"; "orange"; "banana"]) "heworldlo" ([])
    printfn "ok 33 HEP_OK_TOKEN"
    check 37 (["a"; "ab"; "abc"; "ba"; "bb"; "bc"]) "banana" ([])
    printfn "ok 37 HEP_OK_TOKEN"
    check 43 (["apple"; "orange"; "baanana"]) "z" ([])
    printfn "ok 43 HEP_OK_TOKEN"
    check 47 (["world"; "hello"; "world"; "house"]) "" (["world"; "hello"; "world"; "house"])
    printfn "ok 47 HEP_OK_TOKEN"
    check 49 (["world"; "hello"; "world"]) "" (["world"; "hello"; "world"])
    printfn "ok 49 HEP_OK_TOKEN"
    check 50 (["a"; "ab"; "abc"; "ba"; "bb"; "aa"; "bc"]) "banana" ([])
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 (["hello"; "heworldlo"; "house"]) "h" (["hello"; "heworldlo"; "house"])
    printfn "ok 51 HEP_OK_TOKEN"
    check 53 (["python"; "java"; "javascript"; "c++"]) "javakiwwi" ([])
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 (["world"; "house"]) "h" (["house"])
    printfn "ok 54 HEP_OK_TOKEN"
    check 58 (["hello"; "worlwd"; "worldwd"; "world"]) "orange" ([])
    printfn "ok 58 HEP_OK_TOKEN"
    check 63 (["boaprictotbb"; "a"; "ab"; "abc"; "ba"; "bb"; "aa"; "bc"]) "banana" ([])
    printfn "ok 63 HEP_OK_TOKEN"
    check 65 (["hello"; "world"]) "apriccot" ([])
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 (["hello"; "bc"; "world"]) "" (["hello"; "bc"; "world"])
    printfn "ok 66 HEP_OK_TOKEN"
    check 68 (["hello"; "aworlwdbcdworld"]) "apriccot" ([])
    printfn "ok 68 HEP_OK_TOKEN"
    check 70 (["apple"; "orange"; "aboapricot"; "banana"]) "" (["apple"; "orange"; "aboapricot"; "banana"])
    printfn "ok 70 HEP_OK_TOKEN"
    check 76 (["hello"; "wdorld"; "house"]) "" (["hello"; "wdorld"; "house"])
    printfn "ok 76 HEP_OK_TOKEN"
    check 92 (["hello"; "world"; "heworldlo"]) "h" (["hello"; "heworldlo"])
    printfn "ok 92 HEP_OK_TOKEN"
    check 100 (["amy"; "apple"; "pams"; "alligator"; "maple"; "mops"]) "a" (["amy"; "apple"; "alligator"])
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 (["batman"]) "superman" ([])
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 (["\u7535\u5f71"; "\u7535\u5b50"; "\u7535\u8bdd"; "\u90ae\u4ef6"]) "\u7535" (["\u7535\u5f71"; "\u7535\u5b50"; "\u7535\u8bdd"])
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 (["qwerty"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "ASDFGH"; "as fgh"; "ASD FGH"]) "qwe" (["qwerty"; "qwertyuiop"])
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 (["apple"; "application"; "airport"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampersand"; "amputee"; "ambulance"; "amiable"; "butter"; "budget"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "bulge"; "bulb"; "bulldog"; "burdock"]) "bu" (["butter"; "budget"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "bulge"; "bulb"; "bulldog"; "burdock"])
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 (["fgh"; "Kilometer"; "Gigabyte"; "Kiwi"; "jinx"; "jujitsu"; "Joyride"; "foothills"; "filter"; "fiduciary"; "fidelity"; "film"; "fault"; "fantasy"; "fanfare"; "favicon"; "fabric"; "facetious"; "facade"; "faceless"; "flabbergasted"; "foolish"; "forward"; "forgive"; "foliage"]) "fi" (["filter"; "fiduciary"; "fidelity"; "film"])
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 (["123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"]) "a" (["abc"; "ab1c"; "abc_"; "abc1"])
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 ([""; " "; "\n"; "\t"; "a"; "ab"; "abc"; "abcde"]) "" ([""; " "; "\n"; "\t"; "a"; "ab"; "abc"; "abcde"])
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 (["apple"; "banana"; "cherry"; "durian"; "elderberry"; "fig"; "grape"; "honeydew"; "jujube"; "kiwi"; "lemon"]) "e" (["elderberry"])
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 (["water"; "wine"; "coffee"; "tea"; "beer"; "cocoa"]) "c" (["coffee"; "cocoa"])
    printfn "ok 109 HEP_OK_TOKEN"
    check 112 (["apple"; "application"; "airport"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampersand"; "amputee"; "ambulance"; "amiable"; "butter"; "budget"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "bulge"; "bulb"; "bulldog"; "burdock"; "bulldog"]) "buu" ([])
    printfn "ok 112 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 113 (["water"; "wine"; "coffee"; "tea"; "beer"; "cocoa"]) "" (["water"; "wine"; "coffee"; "tea"; "beer"; "cocoa"])
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 (["123"; "abc"; "ABC"; "ab1c"; "_abc"; "alphabet"; "abc1"; "1abc"]) "a" (["abc"; "ab1c"; "alphabet"; "abc1"])
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 ([""; " "; "\n"; "\t"; "ab"; "abc"; "abcde"]) "" ([""; " "; "\n"; "\t"; "ab"; "abc"; "abcde"])
    printfn "ok 115 HEP_OK_TOKEN"
    check 117 (["apple"; "banana"; "cherry"; "durian"; "elderberry"; "fig"; "applpe"; "honeydew"; "jujube"; "kiwi"; "lemon"]) "e" (["elderberry"])
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 (["123"; "abc"; "ABC"; "ab1c"; "_a_bc"; "abc_"; "abc1"; "\u7535"]) "a" (["abc"; "ab1c"; "abc_"; "abc1"])
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 (["\u7535\u5f71"; "\u7535\u5b50"; "\u7535\u8bdd"; "\u90ae\u4ef6"; "\u7535\u5f71"]) "\u7535" (["\u7535\u5f71"; "\u7535\u5b50"; "\u7535\u8bdd"; "\u7535\u5f71"])
    printfn "ok 119 HEP_OK_TOKEN"
    check 121 (["water"; "wine"; "coffee"; "tea"; "beer"; "cocoa"]) "cfidelity" ([])
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 (["123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"; "abc_"]) "a" (["abc"; "ab1c"; "abc_"; "abc1"; "abc_"])
    printfn "ok 122 HEP_OK_TOKEN"
    check 124 (["\u7535\u5f71"; "\u7535\u5b50"; "\u7535\u8bdd"; "burdock"; "\u7535\u5f71"]) "" (["\u7535\u5f71"; "\u7535\u5b50"; "\u7535\u8bdd"; "burdock"; "\u7535\u5f71"])
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 (["123"; "abc"; "ABC"; "ab1c"; "_a_bc"; "abc_"; "abc1"; "tea"; "\u7535"]) "a" (["abc"; "ab1c"; "abc_"; "abc1"])
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 (["apple"; "banana"; "durian"; "elderberry"; "fig"; "applpe"; "honeydew"; "jujube"; "kiwi"; "lemon"; "durian"]) "e" (["elderberry"])
    printfn "ok 126 HEP_OK_TOKEN"
    check 128 (["apple"; "application"; "airport"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampersand"; "amputee"; "ambulance"; "amiable"; "butter"; "budget"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "faceless"; "bulge"; "bulb"; "bulldog"; "burdock"]) "bu" (["butter"; "budget"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "bulge"; "bulb"; "bulldog"; "burdock"])
    printfn "ok 128 HEP_OK_TOKEN"
    check 130 (["qwerty"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "ASDFGH"; "as fgh"; "ASD FGH"]) "ASDFGH" (["ASDFGH"])
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 (["apple"; "application"; "airport"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampABCersand"; "ampersand"; "amputee"; "ambulance"; "amiable"; "butter"; "budget"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "faceless"; "bulge"; "bulb"; "bulldog"; "burdock"]) "bu" (["butter"; "budget"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "bulge"; "bulb"; "bulldog"; "burdock"])
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 ([""; "\n"; "\t"; "a"; "ab"; "abc"; "abcde"]) "ampABCersand" ([])
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 (["apple"; "application"; "airport"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampersand"; "amputee"; "ambulance"; "amiable"; "butter"; "budget"; "buds"; "bureaucracy"; "fiburgher"; "business"; "burrow"; "build"; "bully"; "faceless"; "bulge"; "bulb"; "bulldog"; "burdock"; "butter"]) "bu" (["butter"; "budget"; "buds"; "bureaucracy"; "business"; "burrow"; "build"; "bully"; "bulge"; "bulb"; "bulldog"; "burdock"; "butter"])
    printfn "ok 133 HEP_OK_TOKEN"
    check 136 (["water"; "wine"; "coffee"; "tea"; "beer"; "cocoa"]) "apple" ([])
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 (["A SD FGH"; "qwerty"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "ASDFGH"; "as fgh"; "ASD FGH"; "ASDFGH"]) "faceless" ([])
    printfn "ok 137 HEP_OK_TOKEN"
    check 140 (["123"; "abc"; "ABC"; "ab1c"; "_a_bc"; "abc_"; "abc1"; "tea"; "\u7535"]) "aa" ([])
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 ([""; " "; "\nelderberry"; "\t\t"; "a"; "ab"; "abc"; "abcde"]) "" ([""; " "; "\nelderberry"; "\t\t"; "a"; "ab"; "abc"; "abcde"])
    printfn "ok 141 HEP_OK_TOKEN"
    check 144 (["apple"; "application"; "airport"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampersand"; "amputee"; "ambulance"; "amiable"; "butter"; "budget"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "bulge"; "bulb"; "bulldog"; "burdock"; "bulldog"; "burdock"]) "buu" ([])
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 (["qwerty"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "as fgh"; "ASD FGH"]) "qwe" (["qwerty"; "qwertyuiop"])
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 (["qwerty"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "ASDFGH"; "as fgh"; "ASD FGH"]) "ABC" ([])
    printfn "ok 146 HEP_OK_TOKEN"
    check 150 (["water"; "wine"; "coffee"; "tea"; "beer"; "cocoa"]) "cfacetious" ([])
    printfn "ok 150 HEP_OK_TOKEN"
    check 153 (["123"; "abc"; "ABC"; "ab1c"; "_a_bc"; "abc_"; "abc1"; "tea"; "\u7535"; "abc_"]) "aa" ([])
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 (["123"; "abc"; "ABC"; "application123"; "ab1c"; "_a_bc"; "abc_"; "abc1"; "tea"; "\u7535"]) "aa" ([])
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 (["apple"; "application"; "airport"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampersand"; "amputee"; "ambulance"; "amiable"; "butter"; "budget"; "buds"; "bureaucracy"; "fiburgher"; "business"; "burrow"; "build"; "bully"; "faceless"; "bulge"; "bulb"; "bulldog"; "burdock"; "butter"]) "cfidelity" ([])
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 (["amy"; "apple"; "pams"; "applQWERTYUIOPe"; "alligator"; "maple"; "mops"]) "a" (["amy"; "apple"; "applQWERTYUIOPe"; "alligator"])
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 (["abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"; "abc_"]) "a" (["abc"; "ab1c"; "abc_"; "abc1"; "abc_"])
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 ([""; " "; "\n"; "\t"; "ab"; "abc"; "abcde"; " "]) "" ([""; " "; "\n"; "\t"; "ab"; "abc"; "abcde"; " "])
    printfn "ok 158 HEP_OK_TOKEN"
    check 160 ([""; " "; "\n"; "\t"; "ab"; "abc"; "abcde"; " "; "\t"]) "" ([""; " "; "\n"; "\t"; "ab"; "abc"; "abcde"; " "; "\t"])
    printfn "ok 160 HEP_OK_TOKEN"
    check 168 (["123"; "abc"; "ABC"; "ab1c"; "_a_bc"; "abc_"; "abc1"; "tea"; "\u7535"; "budget"; "abc_"]) "facade" ([])
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 (["qwerty"; "QwertY"; "qwertyuiop"; "asdfgh"; "ASDFGH"; "as fgh"; "ASD FGH"]) "AASDFGH" ([])
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 ([""; "\n"; "\t"; "a"; "ab"; "abc"; "abcde"]) "buds" ([])
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 (["123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"; "abc"; "ab1c"]) "QWERTYUIOP" ([])
    printfn "ok 171 HEP_OK_TOKEN"
    check 173 (["123"; "aabc1"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"]) "a" (["aabc1"; "abc"; "ab1c"; "abc_"; "abc1"])
    printfn "ok 173 HEP_OK_TOKEN"
    check 175 (["123"; "abc"; "ABC"; "ab1c"; "_a_bc"; "abc_"; "abc1"; "teea"; "\u7535"]) "a" (["abc"; "ab1c"; "abc_"; "abc1"])
    printfn "ok 175 HEP_OK_TOKEN"
    check 179 (["abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"; "abc_"]) "aa" ([])
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 (["123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1cabc"; "abc"; "ab1c"]) "QWERTYUIOflabbergastedP" ([])
    printfn "ok 180 HEP_OK_TOKEN"
    check 182 (["qwerty"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "ASDFGH"; "as fgh"]) "ASDFGH" (["ASDFGH"])
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 ([""; "\n"; "\t"; "a"; "abbatman"; "ab"; "abc"; "abcde"]) "a\u7535\u7535\u8bddmpABCersand" ([])
    printfn "ok 183 HEP_OK_TOKEN"
    check 185 (["fgh"; "Kilometer"; "Gigabyte"; "Kiwi"; "jinx"; "jujitsu"; "Joyride"; "foothills"; "filter"; "fiduciary"; "fidelity"; "film"; "fault"; "fantasy"; "fanfare"; "favicon"; "fabric"; "facetious"; "facade"; "faceless"; "flabbergasted"; "foolish"; "forward"; "forgive"; "foliage"]) "f" (["fgh"; "foothills"; "filter"; "fiduciary"; "fidelity"; "film"; "fault"; "fantasy"; "fanfare"; "favicon"; "fabric"; "facetious"; "facade"; "faceless"; "flabbergasted"; "foolish"; "forward"; "forgive"; "foliage"])
    printfn "ok 185 HEP_OK_TOKEN"
    check 191 (["fgh"; "Kilometer"; "Gigabyte"; "Kiwi"; "jinx"; "jujitsu"; "Joyride"; "foothills"; "filter"; "fiduciary"; "fidelity"; "film"; "fault"; "fantasy"; "fanfare"; "favicon"; "fabric"; "facetious"; "facade"; "faceless"; "flabbergasted"; "foolish"; "forgive"; "foliage"; "foothills"]) "f" (["fgh"; "foothills"; "filter"; "fiduciary"; "fidelity"; "film"; "fault"; "fantasy"; "fanfare"; "favicon"; "fabric"; "facetious"; "facade"; "faceless"; "flabbergasted"; "foolish"; "forgive"; "foliage"; "foothills"])
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 (["amy"; "apple"; "pams"; "applQWERTYUIOPe"; "alligator"; "maple"; "mops"]) "" (["amy"; "apple"; "pams"; "applQWERTYUIOPe"; "alligator"; "maple"; "mops"])
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 (["qwerty"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "ASDFGH"; "as fgh"; "ASD FGH"]) "amy" ([])
    printfn "ok 193 HEP_OK_TOKEN"
    check 201 ([""; "\n"; "\t"; "a"; "abbatman"; "ab"; "abc"; "abcde"; "abbatman"]) "a\u7535\u7535\u8bddmpABCersand" ([])
    printfn "ok 201 HEP_OK_TOKEN"
    check 203 (["qwerty"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "ASDFGH"; "as fgh"; "ASD FGH"]) "qwefacetious" ([])
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 (["123"; "abc"; "ABC"; "application123"; "amaze"; "ab1c"; "_a_bc"; "abc_"; "abc1"; "tea"; "\u7535"]) "aa" ([])
    printfn "ok 204 HEP_OK_TOKEN"
    check 208 (["water"; "wine"; "coffee"; "tea"; "beer"; "wwine"; "cocoa"; "cocoa"]) "film" ([])
    printfn "ok 208 HEP_OK_TOKEN"
    check 211 (["123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1cabc"; "abc"; "ab1c"]) "QWERTYUIOflabberrgastedP" ([])
    printfn "ok 211 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 214 ([""; " "; "\nelderberry"; "a"; "ab"; "abc"; "abcde"]) "s fgh" ([])
    printfn "ok 214 HEP_OK_TOKEN"
    check 221 (["123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"; "ABC"]) "amazoamputeen" ([])
    printfn "ok 221 HEP_OK_TOKEN"
    check 225 (["apple"; "application"; "airport"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampersand"; "amputee"; "ambulance"; "amiable"; "butter"; "budget"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "faceless"; "bulge"; "bulb"; "bulldog"; "burdock"]) "b" (["butter"; "budget"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "bulge"; "bulb"; "bulldog"; "burdock"])
    printfn "ok 225 HEP_OK_TOKEN"
    check 227 (["123"; "abc"; "ABC"; "application123"; "amaze"; "ab1c"; "_amaple_bc"; "filmabc_"; "abc1"; "tea"]) "aabuu" ([])
    printfn "ok 227 HEP_OK_TOKEN"
    check 231 (["qwerty"; "QwertY"; "qwertyuiop"; "asdfgh"; "ASDFGH"; "as fgh"; "ASD FGH"; "qwerty"]) "AASDFGH" ([])
    printfn "ok 231 HEP_OK_TOKEN"
    check 236 ([""; " "; "\n"; "\t"; "ab"; "abc"; "abcde"]) "ampoule" ([])
    printfn "ok 236 HEP_OK_TOKEN"
    check 239 (["abc"; "ABC"; "ab1c"; "_abc"; "1cabc"; "abc_"; "abc1"; "1abc"; "abc_"]) "aa" ([])
    printfn "ok 239 HEP_OK_TOKEN"
    check 242 (["Joyride"; "batman"]) "superman" ([])
    printfn "ok 242 HEP_OK_TOKEN"
    check 246 (["water"; "wine"; "coffee"; "tea"; "beer"; "wwine"; "cocoa"; "cocoa"]) "fillm" ([])
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 (["qwerty"; "QwertY"; "QWERTYUIOP"; "asdfgh"; "ASDFGH"; "as fgh"; "ASD FGH"]) "qwe" (["qwerty"])
    printfn "ok 247 HEP_OK_TOKEN"
    check 249 (["123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"; "ABC"; "ABC"]) "aa" ([])
    printfn "ok 249 HEP_OK_TOKEN"
    check 258 (["123"; "abc"; "ABC"; "application123"; "ab1c"; "_a_bc"; "abc_"; "abc1"; "tea"; "\u7535"]) "aaa" ([])
    printfn "ok 258 HEP_OK_TOKEN"
    check 261 (["qwerty"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "as fgh"; "asdforwardfgh"; "ASD FGH"]) "qwe" (["qwerty"; "qwertyuiop"])
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 (["123"; "abc"; "ab1c"; "_a_bc"; "abc_"; "abc1"; "\u7535"]) "a" (["abc"; "ab1c"; "abc_"; "abc1"])
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 (["amy"; "apple"; "pams"; "alligator"; "foot\t\thiills"; "mops"]) "a" (["amy"; "apple"; "alligator"])
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 (["water"; "wine"; "coffee"; "tea"; "beer"; "cocoa"]) "jinx" ([])
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 (["fgh"; "Kilometer"; "Gigabyte"; "Kiwi"; "jinx"; "jujitsu"; "Joyride"; "foothills"; "filter"; "fiduciary"; "fidelity"; "film"; "fault"; "fantasy"; "fanfare"; "favicon"; "fabric"; "facetious"; "facade"; "faceless"; "flabbergasted"; "foolish"; "forward"; "forgive"; "foliage"; "faceless"]) "" (["fgh"; "Kilometer"; "Gigabyte"; "Kiwi"; "jinx"; "jujitsu"; "Joyride"; "foothills"; "filter"; "fiduciary"; "fidelity"; "film"; "fault"; "fantasy"; "fanfare"; "favicon"; "fabric"; "facetious"; "facade"; "faceless"; "flabbergasted"; "foolish"; "forward"; "forgive"; "foliage"; "faceless"])
    printfn "ok 265 HEP_OK_TOKEN"
    check 274 (["water"; "wine"; "coffee"; "tea"; "beer"; "cocoa"]) "burgcherryher" ([])
    printfn "ok 274 HEP_OK_TOKEN"
    check 278 (["water"; "tea"; "beer"; "wwine"; "cocoa"; "cocoa"; "wwine"]) "fillm" ([])
    printfn "ok 278 HEP_OK_TOKEN"
    check 280 ([""; "\n"; "\t"; "a"; "abbatman"; "ab"; "foolish"; "abc"; "abcde"]) "a\u7535\u7535\u8bddmprABCersand" ([])
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 (["water"; "wine"; "coffee"; "tea"; "ebeer"; "wwine"; "cocoa"; "cocoa"]) "fillm" ([])
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 (["apple"; "application"; "airport"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampersand"; "amputee"; "ambulance"; "amiable"; "butter"; "budget"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "bulge"; "bulb"; "bulldog"; "burdock"; "build"]) "bfootf\t\thiills" ([])
    printfn "ok 282 HEP_OK_TOKEN"
    check 286 (["abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"; "abc_"]) "foothills" ([])
    printfn "ok 286 HEP_OK_TOKEN"
    check 292 (["qwerty"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "ASDFGH"; "\n"; "ASD FGH"; "ASD FGH"]) "qwefacetious" ([])
    printfn "ok 292 HEP_OK_TOKEN"
    check 294 (["batman"; "batman"]) "superman" ([])
    printfn "ok 294 HEP_OK_TOKEN"
    check 297 (["123"; "abc"; "ABC"; "ab1c"; "_a_bc"; "abc_"; "fgh"; "tea"; "\u7535"; "abc_"]) "aa" ([])
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 (["apple"; "application"; "airport"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampABCersand"; "ampersand"; "amputee"; "ambulance"; "amiable"; "buttter"; "budget"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "faceless"; "bulge"; "bulb"; "bulldog"; "burdock"]) "buforgive" ([])
    printfn "ok 298 HEP_OK_TOKEN"
    check 300 (["123"; "abc"; "ABC"; "ab1c"; "_a_bc"; "abc_"; "fgh"; "tea"; "\u7535"; "1cabc"]) "aa" ([])
    printfn "ok 300 HEP_OK_TOKEN"
    check 302 (["qwerty"; "QwertY"; "QWERTYUIOP"; "ASDFGH"; "as fgh"; "ASD FGH"]) "qwwe" ([])
    printfn "ok 302 HEP_OK_TOKEN"
    check 304 (["amy"; "apple"; "pams"; "alligator"; "1bcabc"; "mops"]) "" (["amy"; "apple"; "pams"; "alligator"; "1bcabc"; "mops"])
    printfn "ok 304 HEP_OK_TOKEN"
    check 306 (["apple"; "application"; "airport"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampersand"; "amputee"; "ambulance"; "amiable"; "butter"; "budget"; "businsess"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "faceless"; "bulge"; "bulb"; "bulldog"; "burdock"]) "bu" (["butter"; "budget"; "businsess"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "bulge"; "bulb"; "bulldog"; "burdock"])
    printfn "ok 306 HEP_OK_TOKEN"
    check 325 (["water"; "wine"; "coffee"; "tea"; "beer"; "cocoa"; "coffee"]) "cfidelity" ([])
    printfn "ok 325 HEP_OK_TOKEN"
    check 329 (["123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "1cabc"; "abc"; "ab1c"]) "QWERTYUIOflabbergastedP" ([])
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 (["qwerty"; "QwertY"; "qwertyuiop"; "asdfgh"; "ASDFGH"; "as fgh"; "ASD FGH"; "qwerty"; "ASD FGH"]) "b" ([])
    printfn "ok 330 HEP_OK_TOKEN"
    check 334 (["qwerty"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "as fgh"; "asdforwardfgh"; "ASD FGH"]) "qwqe" ([])
    printfn "ok 334 HEP_OK_TOKEN"
    check 340 (["apple"; "application"; "airport"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampersand"; "amputee"; "ambulance"; "amiable"; "butter"; "budget"; "businsess"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "ffaceless"; "bulge"; "bulb"; "bulldog"; "burdock"]) "bu" (["butter"; "budget"; "businsess"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "bulge"; "bulb"; "bulldog"; "burdock"])
    printfn "ok 340 HEP_OK_TOKEN"
    check 346 (["amy"; "apple"; "pams"; "1bcabc"; "mops"]) "ccocoa" ([])
    printfn "ok 346 HEP_OK_TOKEN"
    check 349 (["A SD FGH"; "qwerty"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "ASDFGH"; "as fgh"; "ASD FGH"; "ASDFGH"]) "faceleamazess" ([])
    printfn "ok 349 HEP_OK_TOKEN"
    check 352 ([""; "\n"; "\t"; "a"; "abbatman"; "ab"; "abc"; "bur"; "_a_bca"; "abcde"; "a"]) "a\u7535\u7535\u8bddmpABCersand" ([])
    printfn "ok 352 HEP_OK_TOKEN"
    check 355 ([""; " "; "\nelderberry"; "a"; "ab"; "abc"; "abcde"; "a"]) "s fgh" ([])
    printfn "ok 355 HEP_OK_TOKEN"
    check 357 (["apple"; "application"; "airport"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampersand"; "amputee"; "ambulance"; "amiable"; "butter"; "budget"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "bulge"; "bulb"; "bulldog"; "burdock"; "bulldog"]) "amazoamputeen" ([])
    printfn "ok 357 HEP_OK_TOKEN"
    check 364 (["\u7535\u5f71"; "\u7535\u5b50"; "\u7535\u8bdd"; "burdock"; "\u7535\u5f71"]) "fabric" ([])
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 (["qwerty"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "ASDFGH"; "as fgh"; "ASD FGH"]) "ASDFGebeerH" ([])
    printfn "ok 365 HEP_OK_TOKEN"
    check 368 (["qwerty"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "ASDFGH"; "as fgh"; "ASD FGH"]) "qwe" (["qwerty"; "qwertyuiop"])
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 (["water"; "wine"; "coffee"; "tea"; "beer"; "cocoa"]) "facadee" ([])
    printfn "ok 369 HEP_OK_TOKEN"
    check 372 ([""; "\n"; "\t"; "a"; "ab"; "abc"; "abcde"; "\t"]) "ampABCersand" ([])
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 ([""; "\n"; "\t"; "a"; "abbatman"; "ab"; "abc"; "abcde"; ""]) "a\u7535\u7535\u8bddmpABCersand" ([])
    printfn "ok 373 HEP_OK_TOKEN"
    check 380 ([""; "\n"; "\t"; "a"; "ab"; "abc"; "abcde"; "\n"]) "ampABCersafaand" ([])
    printfn "ok 380 HEP_OK_TOKEN"
    check 392 (["qwerty"; "QwertY"; "qwertyuiop"; "asdfgh"; "ASDFGH"; "as fgh"; "ASD FGH"; "qwerty"; "ASD FGH"]) "bubu" ([])
    printfn "ok 392 HEP_OK_TOKEN"
    check 398 (["apple"; "application"; "airport"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampersand"; "amputee"; "ambulance"; "amiable"; "butter"; "budget"; "buds"; "bureaucracy"; "burgher"; "burrow"; "build"; "bully"; "bulge"; "bulb"; "bulldog"; "burdock"; "build"]) "bfootf\t\thiills" ([])
    printfn "ok 398 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 408 (["amy"; "apple"; "pams"; "applQWERTYUIOPe"; "alligator"; "maple"; "applQWERTUYUIOPe"; "mops"; "maple"]) "a" (["amy"; "apple"; "applQWERTYUIOPe"; "alligator"; "applQWERTUYUIOPe"])
    printfn "ok 408 HEP_OK_TOKEN"
    check 411 ([""; " "; "\n"; "\t"; "a"; "ab"; "abc"; "abcde"]) "fgrKilofmkwieterh" ([])
    printfn "ok 411 HEP_OK_TOKEN"
    check 415 (["abc"; "ABC"; "ab1c"; "_abc"; "1cabc"; "abc_"; "A"; "abc1"; "1abc"; "abc_"]) "aa" ([])
    printfn "ok 415 HEP_OK_TOKEN"
    check 420 (["water"; "wine"; "coffee"; "tea"; "ebeer"; "wwine"; "cocoa"; "cocoa"]) "qwwqe" ([])
    printfn "ok 420 HEP_OK_TOKEN"
    check 426 (["fgh"; "Kilometer"; "Gigabyte"; "Kiwi"; "jinx"; "jujitsu"; "Joyride"; "foothills"; "filter"; "fiduciary"; "fidelity"; "film"; "fault"; "fantasy"; "fanfare"; "cfacetiousfavicon"; "fabric"; "facetious"; "facade"; "faceless"; "flabbergasted"; "foolish"; "forward"; "forgive"; "foliage"; "faceless"]) "" (["fgh"; "Kilometer"; "Gigabyte"; "Kiwi"; "jinx"; "jujitsu"; "Joyride"; "foothills"; "filter"; "fiduciary"; "fidelity"; "film"; "fault"; "fantasy"; "fanfare"; "cfacetiousfavicon"; "fabric"; "facetious"; "facade"; "faceless"; "flabbergasted"; "foolish"; "forward"; "forgive"; "foliage"; "faceless"])
    printfn "ok 426 HEP_OK_TOKEN"
    check 442 (["water"; "wine"; "coffee"; "tea"; "beer"; "cocoa"; "cocoa"]) "coffee" (["coffee"])
    printfn "ok 442 HEP_OK_TOKEN"
    check 453 (["123"; "abc"; "ABC"; "ab1c"; "_a_bc"; "abc_"; "abc1"; "tea"; "\u7535"]) "" (["123"; "abc"; "ABC"; "ab1c"; "_a_bc"; "abc_"; "abc1"; "tea"; "\u7535"])
    printfn "ok 453 HEP_OK_TOKEN"
    check 455 (["qwerty"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "as fgh"; "asdforwardfgh"; "ASD FGH"]) "fiduciary" ([])
    printfn "ok 455 HEP_OK_TOKEN"
    check 457 (["123"; "abc"; "ABC"; "ab1c"; "_a_bc"; "abc_"; "abc1"; "tea"; "abc"]) "aa" ([])
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 (["123"; "abc"; "ABC"; "application123"; "ab1c"; "_a_bc"; "abcab"; "abc1"; "tea"; "\u7535"]) "aa" ([])
    printfn "ok 458 HEP_OK_TOKEN"
    check 463 (["123"; "abc"; "ABC"; "ab1c"; "_a_bc"; "abc_"; "fgh"; "m"; "\u7535"; "abc_"]) "akiwi" ([])
    printfn "ok 463 HEP_OK_TOKEN"
    check 468 (["water"; "wine"; "coffee"; "tea"; "beer"; "cocoa"; "coffee"]) "abcfidelityc1" ([])
    printfn "ok 468 HEP_OK_TOKEN"
    check 483 (["apple"; "banana"; "durian"; "elderberry"; "fig"; "applpe"; "honeydew"; "jujube"; "ABC"; "kiwi"; "lemon"; "durian"]) "fantajinxsy" ([])
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 (["fgh"; "Kilometer"; "Gigabyte"; "Kiwi"; "jinx"; "jujitsu"; "Joyride"; "foothills"; "filter"; "fiduciary"; "fidelity"; "film"; "fault"; "fantasy"; "fanfare"; "favicon"; "fabric"; "facetious"; "facade"; "faceless"; "flabbergasted"; "foolish"; "forgive"; "foliage"; "foothills"]) "ff" ([])
    printfn "ok 484 HEP_OK_TOKEN"
    check 487 (["123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc__"; "1cabc"; "abc"; "ab1c"; "abc"; "ABC"]) "QWERTYUIOflabbergastedP" ([])
    printfn "ok 487 HEP_OK_TOKEN"
    check 491 (["qforwardwwe"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "bbullby"; "1abc"; "abc_"; "abc_"]) "aa" ([])
    printfn "ok 491 HEP_OK_TOKEN"
    check 497 (["123"; "abc"; "ABC"; "ab1c"; "_a_bc"; "abc_"; "abc1"; "tea"; "\u7535"]) "ampAaBCersand" ([])
    printfn "ok 497 HEP_OK_TOKEN"
    check 508 (["qwerty"; "QwertY"; "qwertyuiop"; "asdfgh"; "as fgh"; "asdforwardfgh"; "ASD FGH"]) "qwe" (["qwerty"; "qwertyuiop"])
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 (["amy"; "pams"; "applQWERTYUIOPe"; "alligator"; "maple"; "applQWERTUYUIOPe"; "mops"; "maple"]) "a" (["amy"; "applQWERTYUIOPe"; "alligator"; "applQWERTUYUIOPe"])
    printfn "ok 509 HEP_OK_TOKEN"
    check 523 (["123"; "aabc1"; "abc"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"; "aabc1"]) "qeaabcab" ([])
    printfn "ok 523 HEP_OK_TOKEN"
    check 527 (["apple"; "application"; "airport"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampersand"; "amputee"; "ambulance"; "amiable"; "butter"; "budget"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "faceless"; "bulge"; "bulb"; "bulldog"; "burdock"]) "ffacelessb" ([])
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 (["apple"; "buforgivecherry"; "banana"; "cherry"; "durian"; "elderberry"; "fig"; "grape"; "honeydew"; "jujube"; "kiwi"; "lemon"]) "e" (["elderberry"])
    printfn "ok 528 HEP_OK_TOKEN"
    check 532 (["fgh"; "Kilometer"; "Gigabyte"; "Kiwi"; "jinx"; "jujitsu"; "Joyride"; "foothills"; "filter"; "fiduciary"; "fidelity"; "film"; "fault"; "fantasy"; "fanfare"; "favicon"; "fabric"; "facetious"; "facade"; "faceless"; "flabbergasted"; "foolish"; "forgive"; "foliage"; "foothills"]) "ABC" ([])
    printfn "ok 532 HEP_OK_TOKEN"
    check 536 ([""; "\n"; "\t"; "a"; "abbatman"; "ab"; "abc"; "bur"; "_a_bca"; "abcde"; "a"]) "ebeer" ([])
    printfn "ok 536 HEP_OK_TOKEN"
    check 547 (["apple"; "application"; "airport"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampersand"; "amputee"; "ambulance"; "amiable"; "butter"; "budget"; "businsess"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "faceless"; "bulge"; "bulb"; "bulldog"; "burdock"]) "b\nelderberry" ([])
    printfn "ok 547 HEP_OK_TOKEN"
    check 550 (["123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"; "abc_"]) "abuuu" ([])
    printfn "ok 550 HEP_OK_TOKEN"
    check 552 (["water"; "wine"; "coffee"; "tea"; "beer"]) "facadee" ([])
    printfn "ok 552 HEP_OK_TOKEN"
    check 567 (["water"; "wine"; "ccoffee"; "tea"; "beer"; "cocoa"]) "cfidelity" ([])
    printfn "ok 567 HEP_OK_TOKEN"
    check 586 (["water"; "wine"; "coffee"; "tea"; "beer"; "tea"]) "facadee" ([])
    printfn "ok 586 HEP_OK_TOKEN"
    check 593 (["A SD FGH"; "qwerty"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "ASDFGH"; "as fgh"; "ASD FGH"; "ASDFGH"; "ASDFGH"]) "fmazes" ([])
    printfn "ok 593 HEP_OK_TOKEN"
    check 599 ([""; " "; "\nelderberry"; "a"; "ab"; "abc"; "abcde"; ""]) "s fgh" ([])
    printfn "ok 599 HEP_OK_TOKEN"
    check 603 ([""]) "a" ([])
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 ([]) "xyz" ([])
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 (["a"; "ab"; "abc"]) "" (["a"; "ab"; "abc"])
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 ([""; ""; ""]) "" ([""; ""; ""])
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 (["asdf"; "b"; "04"; "as df"; "as-df"]) "-" ([])
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 ([""; "21"; "abc"; ""; ""; "asdf"]) " " ([])
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 ([]) "a" ([])
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 (["a"; "aa"; "ab"; "abc"; "aba"]) "a" (["a"; "aa"; "ab"; "abc"; "aba"])
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 (["bcdef"; "efgh"; "hijk"]) "a" ([])
    printfn "ok 611 HEP_OK_TOKEN"
    check 613 (["apple"; "banana"; "cherry"; "durian"; "elderberry"; "fig"; "honeydew"; "jujube"; "kiwi"; "lemon"]) "e" (["elderberry"])
    printfn "ok 613 HEP_OK_TOKEN"
    check 616 (["\u7535\u5f71"; "\u7535\u8bdd"; "\u90ae\u4ef6"]) "\u7535superman" ([])
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 (["123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"]) "" (["123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"])
    printfn "ok 617 HEP_OK_TOKEN"
    check 621 (["123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "ab1"; "1abc"]) "a" (["abc"; "ab1c"; "abc_"; "ab1"])
    printfn "ok 621 HEP_OK_TOKEN"
    check 634 (["apple"; "banana"; "cherry"; "durian"; "elderberry"; "fig"; "honeydew"; "jujube"; "kiwi"; "lemon"]) "" (["apple"; "banana"; "cherry"; "durian"; "elderberry"; "fig"; "honeydew"; "jujube"; "kiwi"; "lemon"])
    printfn "ok 634 HEP_OK_TOKEN"
    check 636 (["abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "ab1"; "1abc"]) "a" (["abc"; "ab1c"; "abc_"; "ab1"])
    printfn "ok 636 HEP_OK_TOKEN"
    check 641 (["\u7535\u5f71"; "\u7535\u5b50"; "\u7535\u8bdd"; "\u90ae\u4ef6"]) "forward" ([])
    printfn "ok 641 HEP_OK_TOKEN"
    check 649 (["123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"]) "fanfare" ([])
    printfn "ok 649 HEP_OK_TOKEN"
    check 651 (["\u7535\u5f71"; "\u7535\u5b50"; "\u90aekiwi\u4ef6"; "\u7535\u8bdd"; "\u90ae\u4ef6"]) "forward" ([])
    printfn "ok 651 HEP_OK_TOKEN"
    check 654 (["fii"; "123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"]) "" (["fii"; "123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"])
    printfn "ok 654 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 655 (["123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "ab1"; "1abc"]) "aa" ([])
    printfn "ok 655 HEP_OK_TOKEN"
    check 657 (["\u7535\u5f71"; "\u7535\u5b50"; "\u7535\u8bdd"; "\u7535\u7535\u5b50"; "\u90ae\u4ef6"]) "\u7535" (["\u7535\u5f71"; "\u7535\u5b50"; "\u7535\u8bdd"; "\u7535\u7535\u5b50"])
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 (["123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"]) "\u7535\u8bdda" ([])
    printfn "ok 658 HEP_OK_TOKEN"
    check 666 (["\u7535\u5f71"; "\u7535\u8bdd"]) "\u7535superman" ([])
    printfn "ok 666 HEP_OK_TOKEN"
    check 668 (["qwerty"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "ASDFGH"; "as fgh"; "ASD FGH"; "QwertY"]) "qwwe" ([])
    printfn "ok 668 HEP_OK_TOKEN"
    check 677 (["fii"; "123"; "abc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"]) "qwwe\u7535" ([])
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 (["123"; "abc"; "ab1c"; "_abc"; "abc_"; "ab1"; "1abc"]) "aqwecherry" ([])
    printfn "ok 678 HEP_OK_TOKEN"
    check 683 (["apple"; "banana"; "cherry"; "durian"; "honeydewburgher"; "elderberry"; "fig"; "grape"; "honeydew"; "jujube"; "kiwi"; "lemon"]) "e" (["elderberry"])
    printfn "ok 683 HEP_OK_TOKEN"
    check 689 (["apple"; "banana"; "cherry"; "durian"; "elderberry"; "fig"; "honeydew"; "jujube"; "kiwi"; "lemon"]) "honeydewburgher" ([])
    printfn "ok 689 HEP_OK_TOKEN"
    check 704 (["123"; "abc"; "ABC"; "ab1c"; "_abc"; "durian"; "abc_"; "1abc"]) "amorous" ([])
    printfn "ok 704 HEP_OK_TOKEN"
    check 712 (["\u7535\u5f71"; "\u7535\u5b50"; "\u7535\u8bdd"; "\u90ae\u4ef6"; "\u7535\u5b50"]) "hqwertyuioponeydew" ([])
    printfn "ok 712 HEP_OK_TOKEN"
    check 722 (["\n"]) "superman" ([])
    printfn "ok 722 HEP_OK_TOKEN"
    check 728 (["amy"; "apple"; "pams"; "amputee"; "maple"; "mops"; "apple"]) "a" (["amy"; "apple"; "amputee"; "apple"])
    printfn "ok 728 HEP_OK_TOKEN"
    check 742 (["123"; "abc"; "ABC"; "ab1c"; "abc_"; "abc1"; "1abc"]) "fanfare" ([])
    printfn "ok 742 HEP_OK_TOKEN"
    check 758 (["\u7535\u5f71"; "\u7535\u8bdd"]) "\u7535supesrman" ([])
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 (["\u7535\u5f71"; "\u7535\u5b50"; "\u90aekiwi\u4ef6"; "\u7535\u8bdd"]) "forward" ([])
    printfn "ok 759 HEP_OK_TOKEN"
    check 763 (["\u7535\u5f71"; "\u7535\u8bdd"; "\u90ae\u4ef6"]) "\u7535" (["\u7535\u5f71"; "\u7535\u8bdd"])
    printfn "ok 763 HEP_OK_TOKEN"
    check 773 (["qwerty"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "ASDFGH"; "as fgh"; "ASD FGH"; "ASDFGH"]) "qwe" (["qwerty"; "qwertyuiop"])
    printfn "ok 773 HEP_OK_TOKEN"
    check 780 (["bman"]) "superman" ([])
    printfn "ok 780 HEP_OK_TOKEN"
    check 782 (["apple"; "application"; "airport"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampersand"; "amputee"; "ambulance"; "amiable"; "butter"; "budget"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "bulge"; "bulb"; "bulldog"; "burdock"]) "bbu" ([])
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 (["bman"]) "suhowneydewpefhghrman" ([])
    printfn "ok 783 HEP_OK_TOKEN"
    check 790 (["apple"; "banana"; "cherry"; "durian"; "honeydewburgher"; "elderberry"; "fig"; "grape"; "honeydew"; "jujube"; "kiwi"; "lemon"]) "ambulance" ([])
    printfn "ok 790 HEP_OK_TOKEN"
    check 798 (["apple"; "banana"; "cherry"; "durian"; "elderberry"; "fig"; "kiapplicationwi"; "honeydew"; "jujube"; "kiwi"; "lemon"]) "honeydewburgher" ([])
    printfn "ok 798 HEP_OK_TOKEN"
    check 816 (["\u7535\u5f71"; "\u7535\u5b50"; "\u7535\u8bdd"; "\u90ae\u4ef6"; "\u7535\u5b50"]) "amperabeldberrberryand" ([])
    printfn "ok 816 HEP_OK_TOKEN"
    check 824 (["qwerty"; "asdfgh"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "ASDFGH"; "as fgh"; "ASD FGH"]) "qwe" (["qwerty"; "qwertyuiop"])
    printfn "ok 824 HEP_OK_TOKEN"
    check 828 (["123"; "ab"; "abc"; "ABC"; "ab1c"; "abc_"; "abc1"; "1abc"; "abc_"]) "lemon" ([])
    printfn "ok 828 HEP_OK_TOKEN"
    check 833 (["qwerty"; "asdfgh"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "ASDFGH"; "favicon"; "ASD FGH"]) "qbatmanwne" ([])
    printfn "ok 833 HEP_OK_TOKEN"
    check 842 (["\u7535\u5f71"; "\u7535\u5b50"; "\u7535\u8bdd"; "\u90ae\u4ef6"]) "\u7535\u7535" ([])
    printfn "ok 842 HEP_OK_TOKEN"
    check 844 (["appple"; "application"; "airport"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampersand"; "amputee"; "ambulance"; "amiable"; "butter"; "budget"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "bulge"; "bulb"; "bulldog"; "burdock"]) "bbu" ([])
    printfn "ok 844 HEP_OK_TOKEN"
    check 846 (["fii"; "123"; "abc"; "ABC"; "ab1c"; "bbulb"; "abc_"; "abc1"; "1abc"]) "qwwe\u7535" ([])
    printfn "ok 846 HEP_OK_TOKEN"
    check 876 (["\u7535coffee\u5f71"; "\u7535\u8bdd"]) "\u7535supesrman" ([])
    printfn "ok 876 HEP_OK_TOKEN"
    check 913 (["fii"; "123"; "aabc"; "ABC"; "ab1c"; "_abc"; "abc_"; "abc1"; "1abc"]) "qwwe\u7535" ([])
    printfn "ok 913 HEP_OK_TOKEN"
    check 917 (["\u7535\u5f71"; "\u7535\u5b50"; "\u90aekiwi\u4ef6"; "\u7535\u8bdd"]) "forwardburGigabytedocodkfgh" ([])
    printfn "ok 917 HEP_OK_TOKEN"
    check 921 (["appple"; "application"; "alligator"; "alphabet"; "ampoule"; "amazon"; "amorous"; "amaze"; "ampersand"; "amputee"; "ambulance"; "amiable"; "butter"; "budget"; "buds"; "bureaucracy"; "burgher"; "business"; "burrow"; "build"; "bully"; "bulge"; "bulb"; "bulldog"; "burdock"]) "bbu" ([])
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 (["maplp"]) "suhowneydewpefhghrman" ([])
    printfn "ok 922 HEP_OK_TOKEN"
    check 977 (["apple"; "banana"; "cherry"; "durian"; "honeydewburgher"; "elderberry"; "fig"; "grape"; "honeydew"; "jujube"; "kiwi"; "cocofghh"; "lemon"]) "ambulance" ([])
    printfn "ok 977 HEP_OK_TOKEN"
    check 987 (["qwerty"; "asdfgh"; "\u7535a\u8bdda"; "QwertY"; "qwertyuiop"; "QWERTYUIOP"; "asdfgh"; "ASDFGH"; "favicon"; "ASD FGH"]) "qbatmanwne" ([])
    printfn "ok 987 HEP_OK_TOKEN"
    check 997 (["123"; "fabric"; "ab1c"; "_abc"; "abc_"; "ab1"; "1abc"]) "aqwecherry" ([])
    printfn "ok 997 HEP_OK_TOKEN"
    ()

[<EntryPoint>]
let main _ =
    chunk0000 ()
    chunk0001 ()
    chunk0002 ()
    chunk0003 ()
    chunk0004 ()
    printfn "OK"
    0
