module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> String -> Bool -> IO ()
check c text expected = do
  let result = isPalindrome text
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 "" True
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 "aba" True
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 "aaaaa" True
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 "zbcd" False
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 "xywyx" True
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 "xywyz" False
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 "xywzx" False
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 "a" True
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 "ab" False
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 "abc" False
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 "abca" False
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 "racecar" True
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 "never odd or even" False
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 "step on no pets" True
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 "Was it a car or a cat I saw?" False
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 "radar" True
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 "refer" True
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 "bab" True
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 "aabc" False
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 "Was it a car or a cat I saw?refer" False
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 "Was it a car or a sacat I saw?" False
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 "aabca" False
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 "Was it a car ostep on no petsr a ca t I saw?" False
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 "Was ait a car or a sacat I saw?" False
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 "Was it a car orWas it a car or a cat I saw?refer a sacat I saw?" False
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 "reacecar" False
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 "aWas ait a car or a sacat I saw?b" False
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 "reWas it a car or a cat I saw?fer" False
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 "frefer" False
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 "aaWas it a car or a cat I saw?bWas it a car ostep on no petsr a ca t I saw?ca" False
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 "abbcc" False
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 "aaWas it a car or a cat I rbWas it a car ostep on no petsr a ca t I saw?ca" False
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 "abbc" False
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 "aaWas it a car or a cat I rbWas it a car ostep on no petsr a cafrefer t I saw?ca" False
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 "abcaabca" False
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 "areferaWas it a car or a cat I rbWas it a car ostep on no petsr a ca t I saw?ca" False
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 "rar" True
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 "Was it a car or I rbWas it a car ostep on no petsr a ca t I saw?cat I saw?refer" False
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 "babb" False
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 "never odd or  even" False
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 "abbbc" False
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 "never odd or e ven" False
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 "aa" True
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 "nXHRf" False
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 "Was it a car or a cat I saw?rr" False
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 "ranever oddWas it a car or a sacat I saw? venr" False
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 "babbabcca" False
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 "baabbcbbabcca" False
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 "aaWas it a car or a cat I saw?bWas it a car osteaabcp on no petsrr a ca t I saw?ca" False
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 "rereWas it a car or a cat I saw?feracecar" False
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 "aaacaracecar" False
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 "aWas ait never odd or evena car or a sacat I saw?b" False
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 "Waas it a car or a cat I saw?abc" False
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 "areferaWas it a car or a cat I rbWas it aa car ostep on no petsr a ca t I saw?ca" False
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 "rr" True
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 "baabbcbbbcca" False
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 "Was it a car orWas it a car or a cat I saw?r a sacat I saw?" False
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 "abbbWas it a car or I rbWas it a car ostep on no petsr a ca t I saw?cat I saw?referc" False
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 "bWas it a car ostep on no petsr a ca t I saw?abbabcca" False
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 "reWas it a car or a catw Ir saw?fer" False
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 "abb" False
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 "Was it a car or a cat I saw?referranever oddWas it a car or a sacat I saw? venr" False
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 "abbccc" False
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 "aaaabca" False
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 "Waas it a car Was it a car or a cat I saw?or a cat I saw?abc" False
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 "reWas it a car or a ccat I saw?fer" False
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 "reefer" False
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 "bWas it ?aa car ostw?abbabcca" False
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 "reWas it a car rereWas it a car or a cat I saw?feracecaror a ccat I saw?fer" False
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 "ba" False
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 "aaacar" False
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 "babbccaabbcbbabcca" False
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 "aaWas it a car or na cat I saw?bWas it a car ostep on no petsr a ca t I saw?ca" False
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 "reefrer" False
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 "areferaWas it a car or a cat I rbWas it a car ostep onareferaWas it a car or a cat I rbWas it a car ostep on no petsr a ca t I saw?ca no petsr a ca t I saw?ca" False
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 "racecrar" False
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 "racecreWas it a car or a ccat I saw?fer" False
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 "breWaes it a car rereWas it a car or a cat I saw?feracecaror a ccat I sawreefrer?fera" False
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 "Was it a car orWas it a car aor  a cat I saw?r a sacat I saw?" False
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 "abbbWas it a car oaaaabcar I rbWas it a car ostep on no petsr a ca t I saw?cat I saw?referc" False
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 "abbbWas it a car oaaaabcar I rbWas it a car ostep on no petsr a ca t I saw?cat aI saw?referc" False
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 "abbbbc" False
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 "raneaver oddWas itrefer a car or a sacat I saw? venr" False
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 "reWas it a car or a catw Ir sraw?fer" False
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 "baabbcbbabcbabbabccaca" False
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 "baabbcbbabcbabbcabccaca" False
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 "babbbbc" False
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 "Was it a cara orWas it a car aor  a cat I saw?r a sacat I saw?" False
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 "abcaabcbreWaes it a car rereWas it a car or a cat I saw?feracecaror a ccat I sawreefrer?feraa" False
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 "bWas it a car ostep on no a t I saw?abbabcca" False
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 "raaefer" False
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 "Was it aWas it a car orWas it a car or a cat I saw?r a sacat I saw? car or a cat I saw?" False
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 "abbbWas it a car oaaaabcar I rbWas it a car ostep on no petsr a ca t I saw?caI saw?referc" False
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 "raneveer oddWas it a car or a swacat I saw? venr" False
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 "reWas it a car or a catw Ir saw?ffer" False
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 "aaWas it a car or na cat I saw?bWas it a car ostep on no peabbbWas it a car oaaaabcar I rbWas it a car ostep on no petsr a ca t I saw?cat I saw?referca ca t I saw?ca" False
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 "rWas it a car ostep on no petsr a ca t I saw?eefer" False
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 "babcabccaca" False
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 "Was it a caraaWas it a car or a cat I rbWas it a car ostep on no petsr a ca t I saw?ca orWas it a car or a cat I saw?r a sacat I saw?" False
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 "baracecrarbbccaabbcbbabcca" False
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 "abbWaas it a car oabbbWasradar it a car oaaaabcar I rbWas it a car ostep on no petsr a ca t I saw?caI saw?refercbccc" False
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 "abaWas ait a car or a sacat I saw?bbcc" False
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 "abaaWas it a car or na cat I saw?bWas it a car ostep on no peabbbWas it a car oaaaabcar I rbWas it a car ostep on no petsr a ca t I saw?cat I saw?referca ca t I saw?cac" False
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 "racecWa ca t I saw?cat I saw?referrar" False
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 "raneveer oddWas step on no petsit a car or a swacat I sWas ait a car or a sacat I saw?aw? venr" False
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 "reaaefer" False
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 "12zZ2@@@@!3j  d3!@@@2Zz21" False
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 "A man, a plan, a canal: Panama" False
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 "Do geese see God?" False
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 "A man, a plan, a canal, Panama." False
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 "Able was I ere I saw Elba." False
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 "Taco cat" False
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 "Rats live on no evil star" False
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 "Step on no pets" False
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 "Evil is a name of a foeman, as I live." False
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 "A man, a plan, a canal,  Panama." False
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 "foeman," False
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 "Taco cEvil is a name of a foeman, as I live.at" False
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 "Panama" False
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 "EvTaco cEvil is a name of a foeman, as I live.atil is a name of a foeman, as I live." False
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 "Taco" False
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 "Evil" False
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 "A man, a plan, geesea canal: Panama" False
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 "or" False
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 "is" False
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 "Taco not" False
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 "f12zZ2@@@@!3j  d3!@@@2Zz21oeman," False
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 "Step osawn no pets" False
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 "A man,  plan, a canal: PanamTacoa" False
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 "Was it a c ar or a cat I saw?" False
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 "Taco cEvil is a name of a foeman, as I live.a" False
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 "Step" False
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 "12zZ2@@@@!3Taco notj  d3!@@@2Zz21" False
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 "12zZ2@@@@!@3Taco notj  d3!@@@2Zz21" False
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 "canal:" False
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 "12zZ2@@@@!3j  d3!@@@2name1" False
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 "A 12zZ2@@@@!3Tacoman, a plan, geesea canal: PanamaTaco not" False
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 "12zZ2@@@@!@3Taco notj  d3!@@@2DoZz21" False
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 "12zZ2@@@@!@3Taco" False
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 "notj" False
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 "A man, a plan, a erecaisnral,  Panama." False
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 "A 12zZaTaco not" False
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 "Was it a car o r a cat I petssaw?" False
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 "Taco cEvil ies a name of a foeman, as I live.a" False
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 "lilve.at" False
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 "see" False
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 "God?" False
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 "li.lve.a.t" False
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 "d3!@@@2name1" False
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 "Tacogeese cEvil is a name of a foeman, as I live.a" False
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 "Able" False
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 "Evistarl" False
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 "A man,Taco cEvil is a name of a foeman, as I live.at a plan, geesea canal: Panama" False
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 "Able was I ere I wsaw Elba." False
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 "ord3!@@@2Zz21oeman," False
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 "StepElba. on no pets" False
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 "d3!@@@2Zz21oeman," False
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 "12zZ2 @@@@!33j  d3!@@@2Zz21" False
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 "Stetp osawn no pets" False
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 "ere" True
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 "A 12zZ2@@@@!3Tacoman, a plan, geeseaa canal: PanamaTaconot" False
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 "Was it ap car o r a cat I petssaw?" False
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 "lEvil" False
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 "Was it a car or a ca?t I saw?" False
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 "geesea" False
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 "o not" False
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 "parssaw?" False
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 "o cEvilnot" False
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 "A man, a plan, a erecaisnral,  Pa12zZ2@@@@!@3Taco notj  d3!@@@2Zz21nama." False
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 "al:" False
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 "f12zZ2@@@@!3j  d3!@@@2Zeman," False
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 "eere" False
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 "cEvilnot" False
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 "12zZ2" False
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 "Was it a car or a cat Ia saw?" False
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 "geeseaea" False
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 "nWA man, a plan, a erecaisnral,  Panama.sLmxhink" False
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 "satar" False
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 "A 12zZaTaco notfoeman," False
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 "on" False
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 "Evisttarl" False
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 "f12zZ2@@@@!3j  d3!@@@2eZeman," False
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 "man,Taco" False
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 "12zZWas it a car or a cat Ia saw?" False
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 "oo not" False
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 "nWA man, a pmlan, a erecaisnral,  Panama.sLmxhink" False
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 "A man, a plan, a canali.lve.a.tl, Panama." False
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 "A 12zZ2geeseaea@@@@!3Tacoman, a plan, geesea canal: PanamaTaco not" False
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 "Stetp awn no pets" False
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 "A 1zZaTaco notfoeman," False
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 "Tacco" False
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 "Was it sawa car o r a cat I petssaw?" False
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 "vil" False
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 "f12zZ2@@@@!3j  d3!@@@2Zzeman," False
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 " Able wliveas I ere I saw Elba." False
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 "man,A man,  plan, a canal: PanamTacoaTaco" False
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 "lWas it ap car o r a cat I petssaw?i.lve.a.t" False
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 "TTacco" False
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 "12zZ2 @@@@!33j  d3!@@@z21" False
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 "PanamaTaco" False
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 "f12zZ2@@@@!3j  d3!@@@@2Zz21oeman," False
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 "d3!@@@2Zz21nama." False
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 "f12zZ2@@@@!3" False
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 "pssawd3!@@@@2Zz21oeman,?" False
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 "no" False
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 "Tlive.Tacco" False
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 "A man, a plan, a erecaisnral,  Panama.." False
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 "lWas" False
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 "f,12zZ2@@@@!3j  d3!@@@2eZeman," False
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 "d3!@@@2 Able wliveas I ere I saw Elba.name1" False
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 "sawa" False
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 "A man, a plan, a erecaisnral,  Pa12zZ2@@@@!@3Taco notj  d3!@@@2Z.z21nama." False
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 "oooA 1zZaTaco notefoeman, not" False
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 "A man,Taco cEvil is a name of a foeman, as Ii live.at a plan, geesea canal: Panama" False
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 "TTPanamTacoaTacoacco" False
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 "f12zZ2@@@@!3j  d3of!@@@2Zzeman," False
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 "Taco nott" False
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 "12zZ2@@@@!3Taco noca?ttj  d3!parssaw?@@@2Zz21" False
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 "12zZaTaco" False
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 "geese" False
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 "Panama." False
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 "A a12zZ2geeseaea@@@@!3Tacoman, a plan, geesea canal: PanamaTaco not" False
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 "PanamTacoaTac" False
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 "Was it a car or  a cat I saw?" False
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 "d3!@@@2 ord3!@@@2Zz21oeman,Able wliveas I ere I saw Elba.name1" False
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 "@@@@!33j" False
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 "f12zZ2@@@man,A man,  plan, a canal: PanamTacoaTaco@!3" False
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 "d3!@@@@2Zz21oeman," False
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 "Rats live on no evil starvil" False
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 "12zZaTcaco" False
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 "dd3!@@@2DoZz213!@@@2Zz21nama." False
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 "Taocco" False
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 "12zZ2@@@@!@3Taco notj  d3!@@@2DoZz212Zz21oeman," False
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 "Taco cEvil is a name of a foeman, as I elive.at" False
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 "geeseaa" False
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 "gese" False
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 "nottj" False
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 "A man, a plan, a cananWA man, a plan, a erecaisnral,  Panama.sLmxhinkma" False
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 "12zZWas" False
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 "Tac" False
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 "1oeman," False
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 "d3!@@@2Zz21" False
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 "12zZ2 @@@@!33j  d3!@@@zz21" False
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 "A a12zZ2geeseaea@@@@!3Tacoman,a plan, geesea canal: PanamaTaco not" False
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 "S" True
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 "SS" True
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 "nWA man, a plan, a erStep osawn no petsecaisnral,  Panama.sLmxahink" False
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 "ee" True
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 "SS12zZ2@@@@!@3Taco" False
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 "not" False
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 " canal:Able wliveas I ere I saw Elba." False
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 "A man, a plaWas it sawa car o r a cat I petssaw?n, a erecaisnral,  Panama." False
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 "of" False
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 "SSS" True
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 "seeoo not" False
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 "Was" False
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 "A man,Taco cEvil i12zZ2@@@@!@3Tacos a name of a foeman, as I live.at a plan, geesea canal: Panama" False
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 "on12zZ2@@@@!3j  d3!@@@2Zz21" False
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 "sis" True
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 "f,12zZ2@@@@!3j  d3!@@e@2eZeman," False
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 "A man, a plaWas it sawa car o r a cat I petssaw?n, a erecaisnral,  Panama.Panama" False
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 "EvTaco cEvil is a name of a foeman, as I live.atil is a name ofoeman, as I live." False
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 "m1oeman," False
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 "sYvzbv" False
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 "geesd3!@@@@2Zz21oeman,aa" False
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 "saw?" False
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 "d3!@@@z21" False
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 "lW" False
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 "live.at" False
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 "12zZ2 @@@@!33j  d3!@ @@zz21" False
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 "A man,Taco cEvil i12zZ2@@@@!@3Tacos a name of a foeman, as I live.at a plannWA man, a pmlan, a erecaisnral,  Panama.sLmxhink, geesea canal: Panama" False
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 "Panaama" False
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 "f12zZ2@@@man,A" False
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 "Taococo" False
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 "A man,Taco cEvil is a ooname of a foeman, as I live.at a plan, geesea canal: Panama" False
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 "A man,Taco cEvil i12zZ2@@@@!@3Tacos a name of a foeman, as I live.at a plaStep on no pets, geesea canal: Panama" False
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 "cEvilcnot" False
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 "12zZ2co" False
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 "canal:Able" False
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 "12zZ2 @@@@!33jPanama..@@@z21" False
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 "12zZ2@@@@!3j" False
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 "EvElba.name1il" False
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 "EvisttcananWAarl" False
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 "12zZ2@@@@!@3Taco notj Z d3!@@@2Zz21" False
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 "Was it sawa car o r a cat I petssaStep on no petsw?" False
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 "nootj" False
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 "Elba." False
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 "Wasc it a car or  a cat I saw?" False
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 "PanamTacoaTaco" False
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 "@@@@!3j" False
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 "m112zZWasoeman," False
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 "A man, a plan, a cananWA man, a plan, a erecaisnral,  Panama.sLmxhinkmaor" False
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 "wsaw" False
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 "d3!@@@2me1" False
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 "Tacogeese cEvil is a namf12zZ2@@@man,Ae of a foeman, as I live.a" False
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 "12zZ2@@@@!@3Taco notj  d3!@@@2DoZz2112zZ2@@@@!@3Taco notj  d3!@@@2DoZz212Zz21oeman," False
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 "eenWA man, a plan, a erStep osawn no petsecaisnral,  Panama.sLmxahink" False
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 "d3!@@@2Zzeman," False
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 "1Ws" False
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 "live.a" False
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 "nWA man, a plan, a erecaisnral,  Panama.shink" False
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 "Was it at I petssaw?" False
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 "Panama.Was it a car or  a cat I saw?" False
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 "Taco cEvil is a name of a foeman, as IcananWA live.at" False
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 "f12zZ2@" False
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 "live" False
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 "d3!@@@@2Zz213oeman," False
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 "12zZ2@@@@A man, a plan, a erecaisnral,  Pa12zZ2@@@@!@3Taco notj  d3!@@@2Zz21nama.!@3Taco 2notj  d3!@@@2DoZz21" False
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 "A man, a pl@@@@!33jan, geesea canala: Panama" False
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 "livee.a" False
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 "12zZ2@@@@!@3TacoTacogeese cEvil is a namf12zZ2@@@man,Ae of a foeman, as I live.a no@tj Z d3!@@@2Zz21" False
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 "1zZaTaco" False
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 "Dd3!@@@2DoZz21o" False
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 "PanamTaacoaTaco" False
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 "Tacogeesea cEvil is a namf12zZ2@@@man,Ae of a foemplaWasan, as I live.a" False
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 "l.a" False
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 "erecaisnral,Dd3!@@@2DoZz21o" False
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 "A 12zZ2@@@@!3Tacoman, a plan, geesea canal: PanamaTac@o" False
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 "d3!@@@2Was it sawa car o r a cat I petssaStep on no petsw?DoZz21" False
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 "n12zZ2@@@@!3Taco notj  d3!@@@2Zz21o" False
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 "ooA man, a plan, a canali.lve.a.tl, Panama." False
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 "cEviilnot" False
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 "d3!@@@2Zeman," False
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 "12zZ2@@@@!3orTaco noca?ttj  d3!parssaw?@@@2Zz21" False
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 "Wassatar it at I petssawAble was I ere I saw Elba.?" False
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 "12zZ2 @@@@!33j!@@@z21" False
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 "EvTaco cEvil is a name of a foeman, aPanamaTacos I live.atil is a name ofoeman, as I live." False
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 "ord3!@@@2Zz21oeman,Able" False
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 "A man,  plan, a canal: Panaawn,moa" False
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 "Tacooo" False
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 "A man, a plan, a ereacaisnral,  Panama." False
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 "manf12zZ2@@@man,A,Taco" False
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 "d3!@@@Taco cEvil is a name of a foeman, as I live.aZz21oeman," False
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 "d3!@@@@2Zz213dd3!@@@2DoZz213!@@@2Zz21nama.oeman," False
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 "1WeenWA man, a plan, a erStep osawn no petsecaisnral,  Panama.sLmxahinks" False
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 "Tacot ct" False
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 "A man, a plan, geesea canal: Panamaco" False
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 "plan," False
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 "A man, a plaA a12zZ2geeseaea@@@@!3Tacoman,a plan, geesea canal: PanamaTaco notWas it sawa car o r a cat I petssaw?n, a erecaisnral,  Panama." False
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 "f12zZ2@@@@!3j  d3," False
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 "A a12acoman, a splasn, geesea canal: PanamaTaco not" False
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 "A man, a plan, a cananWA mn, a plan, a erecaisnral,  Panama.sLmxhinkmaor" False
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 "c" True
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 "d3!@@@Taco cEvil is a name of a foemord3!@@@2Zz21oeman,Ablean, as I live.aZz21oeman," False
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 "Tca?taco cEvil is a name of a foeman, as I live.at" False
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 "cl:" False
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 "1WeenWPanama..A man, a plan, a erStep osawn no petsecaisnral,  Panam a.sLmxahinks" False
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 "12zZf12zZ2@@@man,A2@@@@!3Taco noca?ttj  d3!parssaw?@@@2Zz21" False
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 "Tacaot" False
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 "Ia" False
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 "Panama.sLmxhinkamaor" False
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 "a12zZ2g@eeseaea@@@@!31Tacoman," False
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 "Ta co noat" False
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 "A man, a plaWas it sawa car o r a cgeeseaeaat I petssaw?n, a erecaisnral,  Panama.Taco cEvil ies a name of a foeman, as I live.aPanama" False
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 "ges" False
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 "on12zZ2@@@@!3j Z d3!@@@2Zz21" False
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 "o cEvilnlEvilot" False
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 "Able was I  ere I wsaw Elba." False
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 "12zZ2@@@@A man, a   d3!@@@2DoZz21" False
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 "manf12zZ2@@@manTaco cEvil is a name of a foeman, as IcananWA live.at" False
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 "12zZ2 @@@@!33j  d3!@@@SSzz21" False
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 "pmlan,," False
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 "notefoeman," False
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 "noc" False
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 "EvTaco cEvil is a name of a foeman, as I live.atil is a name ofoeman,as I live." False
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 "StetA man,  plan, a canal: PanamTacoap osawn no pets" False
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 "live.aZz21oeman," False
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 "SSSoo notS" False
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 "geseeseaea" False
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 "12zZ2geeseaea@@@@!3Tacoman," False
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 "Elba.?" False
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 "erecainWAsnral,Dd3!@@@2DoZz21o" False
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 "d3!@@@nWA man, a plan, a erStep osawn no petsecaisnral,  Panama.sLmxahink2Zeman," False
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 "Panama.sLmf12zZ2@@@@!3j  d3!@@@2Zzeman,or" False
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 "12zZ2@@@@!3Taco" False
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 "12zZ2@@@@A man, a plan, a erecaisnral,  Pa12zZ2@@@@!@3Taco notj  d3!@@@2Zz21nama.!@3Tacoman,Taco d3!@@@2DoZz21" False
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 "Was  a c ar or a cat I saw?" False
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 "wliveas" False
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 "ll.a" False
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 " Able wliveas  I ere I saw Elba." False
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 "eenWA man, a plan, a erStep osawn no pets12zZWas it a car or a cat Ia saw?ecaisnral,  Panama.sLmxahink" False
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 "12zZ2@@@@!@3TacPanamTacoaTacan," False
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 "pets,f12zZ2@@@man,A man,  plan, a canal: PanamT!3" False
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 "iis" False
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 "oTaococo" False
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 "f12zZ2@@@@!3j  d3!@@an," False
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 "12zZ2@@@@!@3TacZz2112zZ2@@@@!@3Taco notj  d3!@@@2DoZz212Zz21oeman," False
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 "Taco cEvil is a name of a foeman, as I live12zZ2@@@@!3orTaco.a" False
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 "erecaisn@ral,Dd3!@@@2DoZ,z21o" False
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 "geese12zZ2@@@@!3j  d3!@@@2Zz21a" False
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 "Tacogeese cEvil is a name od3!@@@zz21f a foeman, ass I live.a" False
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 "man,ATacogeesea cEvil is a namf12zZ2@@@man,Ae of a foemplaWasan, as I live.a man,  plan, a canal: PanamTacoaTaco" False
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 "ll.aGod?" False
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 "A man, a plaWas it sawa car o r a cat I petssaw?n, a erecaisnral,  Panama" False
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 "was" False
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 "Tacog live.a" False
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 "f12zZ!3" False
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 "d3!@@@@2Zz21oemnamean," False
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 "Stetp awnA man, a plan, a erecaisnral,  Pa12zZ2@@@@!@3Taco notj  d3!@@@2Zz21nama. no pets" False
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 "foemplaWasan," False
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 "Evil SSis a name of a foeman, as I live." False
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 "122zZ2" False
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 "petssaw?n," False
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 "12ozZ2@@@@A man, a plan, a erecaisnral,  Pa12zZ2@@@@!@3Taco notj  d3!@@@2Zz21nama.!@3Taco 2notj  d3!@@@2DoZz21" False
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 "d3!@@@TTacco2 Able wliv I ere I saw Elba.name1" False
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 "f12zZf12zZ2@@@man,A2@@@@!3Taco noca?ttj  d3!parssaw?@@@2Zz21" False
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 "Panama.d3!@@@2Zz21nama.a!@3Taco" False
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 "man,A man,  plan, a d3!@@@2Was it sawa car o r a cat I petssaStep on no petsw?DoZz21amTacoaTaco" False
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 "1WeenWPanama..A" False
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 "saw?petsecaisnral," False
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 "Tacogeese cEvA a12acoman, a splasn, geesea canal: PanamaTaco notil is a name od3!@@@zz21f a foeman, ass I live.a" False
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 "1WeeenWA man, a plans, a erStep osawn no hpetsecaisnral,  Panama.sLmxahinks" False
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 "awa" True
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 "Aea seecanal: Panama" False
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 "orTTacco" False
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 "cEcvilcnot" False
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 "EvisttcananWAaarl" False
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 "plannWA" False
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 "Panama.." False
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 "Panama.sLmxhinkmaor" False
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 "si" False
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 "Dd3!1o" False
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 "12zZ2@@@@!@3Taco notj  d3!@@@2Zzparssaw?21" False
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 "canacEvilnlEvilotl:Able" False
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 "saw?petseA man, a plan, a ereacaisnral,  Panama.caisnral," False
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 "A 12zZaTaco noTacoooman," False
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 "A man, a plan, a cananWA man, a plan, a erecaisnral,  Panamar.sLmxhinkmaor" False
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 "12zZ2@@@@!@3Taco notj  d3!@@@2DoZz2" False
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 "Evil is a name of a foeman, as I d3!@@@SSzz21live." False
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 "A man,  plan, aTacot ct canal: Panaawn,moa" False
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 "n" True
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 "orrTaTacco" False
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 "eEvisttcananWAarlere" False
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 "Dd3!@@@212ozZ2@@@@A man, a plan, a erecaisnral,  Pa12zZ2@@@@!@3Taco notj  d3!@@@2Zz21nama.!@3Taco 2notj  d3!@@@2DoZz21DoZz21o" False
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 "Panama.d3!@@@z21" False
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 "Was it sawa car o r a cat I petssaStep on no pets w?" False
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 "nnn" True
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 "12zZ2@@@@!@3Taco notj  d3!@@@@2Zz21" False
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 "d3!@@@@2Zz213oemaan," False
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 "Tacoged3!@@@@2Zz213oemaan,ese cEvil is a name of a foeman, as I live.a" False
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 "manf12zZ2@@@amanTaco" False
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 "A man, a plan, a canaanWA mn, a plan, a erecaisnral,  Panamar.sLmxhinkmaor" False
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 "man,ATacogeesea" False
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 "Tacogeeseman,A cEvil is a namf12zZ2@@@man,Ae of a foeman, as I live.a" False
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 "Panama.sLmxhinkma" False
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 "Tace od3!@@@zz21f a foeman, ass I live.a" False
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 "Tacogeese cEvil is ca namf12zZ2@@@man,Ae of a foeman, as I live.a" False
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 "A man,  plan,, a canal: PanamTacoa" False
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 "A man, a plan,, geesea canal: Panama" False
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 "llW" False
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 "A man, a plan, a erec2notjaisnral,  Pa12zZ2@@@@!@3Taco notj  d3!@@@2Zz21nama." False
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 "man,A man,  plan, a canalA a12zZ2geeseaea@@@@!3Tacoman,a plan, geesea canal: PanamaTaco not: PanamTacoaTaco" False
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 "EvTaco cEvil is a name of a foeman, as I live.atil is a nam12zZ2@@@@!3Taco noca?ttj  d3!parssaw?@@@2Zz21e ofoeman, as I live." False
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 "A man, a plaWas it sawa car o r a d3!@@@Tacocat I petssaw?n, a erecaisnral,  Panama.Panama" False
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 "geesd3!@@@noc@2Zz21oeman,aa" False
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 "TTca?taco cEvil is a name of a foeman, as I live.ata" False
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 "a12zZ2geeTaco cEvil is a name of a foeman, as IcananWA live.atn,a" False
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 "Evil is a name of Was it ap car o r a cat I petssaw?1l." False
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 "Ta tco noat" False
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 "A 12zZ2geeseaea@@@@!3Tacoman,a a plan, geesea canal: PanamaTaco not" False
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 "Rats live on no rvil" False
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 "A man,nWA man, a plan, a erecaisnral,  Panama.shink  plan, a canal: Panaawn,moa" False
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 "1WeAanama..A" False
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 "it" False
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 "Was it sawa car o r a cat I petrssaSStep on no petsw?" False
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 "no@tj" False
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 "12zZaA man,Taco cEvil i12zZ2@@@@!@3Tacos a name of a foeman, as I live.at a plannWA man, a pmlan, a erecaisnral,  Panama.sLmxhink, geesea canal: PanamaTcaco" False
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 "livea" False
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 "Panama.sLmxahink2Zeman," False
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 "1zZczaTaco" False
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 "Was it a car or a cat " False
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 "geesd3!@@@noc@2Zz21oea" False
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 "A mf12zZ2@@@@!3j  d3!@@@2Zeman,an, a plan, a cananWA man, a plan, a d3!@@e@2eZeman,erecaisnral,  Panamar.sLmxhinkmaor" False
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 "lWas it ap car ol r a cat I petssaw?i.lve.a.t" False
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 "geesd3!@@@noc@2Zz21oemaaa" False
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 "man,ATacoeesea" False
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 "eEvisattcanarlere" False
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 "12zZ2@d3!@@@Tacocat@@@A man, a   d3!@d3!@@@2DoZz2112zZ2@@@@!@3Taco1" False
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 "EvTaco cEvil is a name of a foeman, aPanamaTacos I live.atil is a namofoeman, as I live." False
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 "pml,an,," False
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 "A man, a plan, a erec2notjaisnral,  Pa12zZ2@@@@!a@3Evil is a name of a foeman, as I d3!@@@SSzz21live.Taco notj  d3!@@@2Zz21nama." False
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 "canalA" False
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 "pannWA" False
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 "Panama.sLmxad3!@@@Tacocathink2Zeman," False
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 "erecainA man, a plan, a erecaisnral,  Pa12zZ2@@@@!@3Taco notj  d3!@@@2Z.z21nama.WAsnral,Dd3!@@@2DoZz21o" False
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 "A man,nWA man, a plan, a erecaisnral,  Panama.shink  plan, a canal: Panaawwn,moa" False
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 "ofoeman,as" False
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 "Panama.sLmxhink," False
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 "EvTaco cA man, a plan, a canaanWA mn, a plan, a erecaisnral,  Panamar.sLmxhinkmaorEvil is a name of a foeman, as I li ve.atil is a name ofoeman, as I live." False
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 "A man, a plaA a12zZ2geeseaea@@@@z!3Tacoman,a plan, geesea canal: PanamaTaco notWas it sawa car o r a caat I petssaw?n, a erecaisnral,  Panama." False
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 "cEviiA man, a plaWas it sawa car o r a d3!@@@Tacocat I petssaw?n, a erecaisnral,  Panama.Panamalnot" False
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 "f12zZ2@@@man,A man,  plan, a canal: PcoaTaco@!3" False
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 "I" True
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 "A man,  plan, a cl: PanamTacoa" False
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 "A man, a plan,. a canal, Panama." False
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 "12zZZ2@@@@!@3Taco notj  d3!@@@@2Zz21" False
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 "on12zZ2@@@@!3j  d3!@@@ooname2Zz21" False
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 "Panama.Was" False
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 "man,ATacogeesea cEvil is a namf12zZ2@A man, a plaWas it sawa car o r a cat I petssaw?n, a erecaisnral,  Panama@@man,Ae of a foemplaWasan, as I live.a man,  plan, a canal: PanamTacoaTaco" False
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 "iStepis" False
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 "Panama.asLmxhinkma" False
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 "wssaw" False
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 "LWzOuT" False
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 "1ereacaisnral,zZczaTaco" False
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 "planl," False
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 "TacaotA man,nWA man, a plan, a erecaisnral,  Panama.shink  plan, a canal: Panaawn,moa" False
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 "A 12zZ2geeseaea@@@@!f12zZ2@@@@!3j  d3!@@@2eZeman,3Tacoman, a plan, geesea canal: PanamaTaco not" False
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 "Panaaama" False
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 "ggese" False
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 "Tacogeesea" False
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 "12zZaTacco" False
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 "petsesaw?n," False
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 "Panaf12zZ2@@@@!3j  d3!@@@2Zzeman,ma.Panamalnot" False
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 "PanPama" False
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 "d3!@@@Taco cEvvil is a name of a foeman, as I live.aZz21oeman," False
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 "nnWA man, a plan, a erecaisanral,  Panama.sLmxhink" False
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 "EvisWas it sawa car o r a cat I petssaw?nWAarl" False
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 "d3!@@@2@DoZz2" False
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 "erre" True
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 "Panama.sLmxhhink," False
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 "live.ata" False
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 "A man, a p12zZ2@d3!@@@Tacocat@@@A man, a   d3!@d3!@@@2DoZz2112zZ2@@@@!@3Taco1lan, a canal,  Panama." False
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 "parssawa?" False
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 "sapw?petsecaisnral," False
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 "@@@@EvTaco!33j" False
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 "Evivl" False
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 "lvEvil" False
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 "petrssaSStep" False
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 "lofoeman,W" False
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 "dd3!@@@2DoZz213!@@@2Zz21naPanama.sLmxhinkma." False
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 "ld3!@@@2Zz21nama.l.a" False
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 "live.atil" False
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 "d3!@@@Taco cEvvil is a name of aPanama.sLmf12zZ2@@@@!3j  d3!@@@2Zzeman,or foeman, as I live.aZz21oeman," False
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 "12zZZ2 @@@@!@33j  d3!@@@zz21" False
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 "no1WeeenWA man, a plans, a erStep 1zZczaTacoosawn no hpetsecaisnral,  Panama.orrTaTaccoks" False
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 "cEivil" False
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 "Able was I Iiere I saw Elba." False
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 "gaQLMzyB" False
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 "p12zZ2@d3!@@@Tacocat@@@@A" False
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 "Iiere" False
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 "Dd3!@@@212ozZ2@@@@A man, a plZan, a erecaisnral,  Pa12zZ2@@@@!@3Taco notj  d3!@@@2Zz21nama.!@3Taco 12zZ2@@@@!@3Taco2notj  d3!@@@2DoZz21DoZz21o" False
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 "leivee.a" False
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 "Taco cEvil ies a namman,ATacogeesea cEvil is a namf12zZ2@@@man,Ae of a foemplaWasan, as I live.a man,  plan, a canal: PanamTacoaTacoe of a foeman, as I live.a" False
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 "live.atn,a" False
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 "d3!@@@2Z.z21nama.WAsnral,Dd3!f12zZ2@@@@!3j  d3!@@@2Zz21oeman,@@@2DoZz21o" False
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 "man,nWA" False
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 "on12zZ2@@@@!3j Z d3!@@@@2Zz21" False
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 "r" True
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 "Panama.caisnral," False
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 "SSS starviloo notS" False
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 "A man,Taco cEvil is a name of a foeman, as I live.at a plan, geesea canal: Panamalive.at" False
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 "12zZf12zZ2@@@man,A2@@@@!3Taco noca?ttj  d3!paA man,Taco cEvil i12zZ2@@@@!@3Tacos a name of a foeman, as I live.at a plannWA man, a pmlan, a erecaisnral,  Panama.sLmxhink, geesea canal: Panamarssaw?@@@2Zz21" False
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 "EvisWas" False
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 "12zZZ2" False
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 "cEcvilccnot" False
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 "e.a" False
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 "A man, a plan, geesea canal:a Panamaco" False
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 "EDBeGUgzCE" False
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 "PanamaTaconotS" False
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 "erPanama.Panamalnotre" False
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 "12zZ12" False
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 "hpetsecaisnral,122zZ2" False
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 "Dere" False
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 "WRiQwNNUK" False
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 "man,ATacoge12zZ2geeseaea@@@@!3Tacoman,efoemord3!@@@2Zz21oeman,AAblean,sea" False
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 "12zZaTaccliveo" False
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 "Panama.d3!@@@2Zzeman,ma.PanamalnotsLmxhink," False
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 "Able was I ere I saws Elba." False
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 "d3!@@@Ta" False
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 "A 12zZs2geeseaea@@@@!f12zZ2@@@@!3j, geescanal: PanamaTaco not" False
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 "12zZ2@@@@!@3TacoTacogeese cEvil is a na12zZ2@@@man,Ae of a foeman, as I live.a no@tj Z d3!@@@2Zz21" False
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 "Step osawn no pePanPamats" False
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 "A man,  plan, a canal: PanamTacA man,Taco cEvil i12zZ2@@@@!@3Tacos a name of a foeman, as I live.at a plan, geesea canal: Panamaa" False
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 "awaa" False
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 "2notjWassattar" False
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 "n12zZ2@@@@!3Tacto notj  d3!@@@2Zz12zZ2@d3!@@@Tacocat@@@A man, a   d3!@d3!@@@2DoZz2112zZ2@@@@!@3Taco121o" False
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 "pets,f12zZ2@@@man,A" False
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 "a12zZ2geeseaea@@@@!3Tacoman," False
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 "lofWoeman,W" False
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 "ma12zZ2geeseaea@@@@!3Tacoman," False
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 "12zZ2@@@@!@3TacZz2112zZ2@@@@!@3Taco" False
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 "d3!@@@2 ord3!a@@@2Zz21oeman,Able wliveas I ere I saw Elba.name1" False
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 "Tacogeeseman,A cEvil is a namf12zZ2@@@man,Ae of a foeman, asa I live.a" False
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 "Tacno@tjo" False
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 "canalpetssawAbleA" False
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 "star" False
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 "A 12zZ2geeseaea@@@@!3Tacoman,d3!@@@2name1a a plan, geesea canal: PanamaDoTaco not" False
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 "TlivA man, a plan, geesea canal:a Panamacoe.Tacco" False
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 "1212zZ2@@@@!@3Taco notj  d3!@@@2DoZz21zZ2@@@@!3Taco" False
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 "ca?t" False
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 "a12zZ2geeseaea@@@@z!3Tacoman,aLL" False
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 "ca" False
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 "man,ATacogeesea cEvil is a namf12zZ2@@@man,Ae of a foemplaWasan, as I live.a man,  plan, a canal: PanamTacoageesd3!@@@noc@2Zz21oeaToaco" False
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 "12zZ2@@@@!@3TacZz2112zZ2@@@@!@3Taco notj  d3!@@@2DoZzo212Zz21oeman," False
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 "f,12zZ2@d3!@@@2eZeman," False
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 "d3!@@@2DoZz2112zZ2@@@@!@3Taco" False
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 "d3!parssaw?@@@2Zz21e" False
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 "cEcvilcd3!@@@2 ord3!a@@@2Zz21oeman,Able wliveas I ere I saw Elba.name1" False
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 "f12zZ2@@@@!live12zZ2@@@@!3orTaco.a3j  d3!@@@2eZeman," False
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 "seeoo ntot" False
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 "ld3!Z@@@2Zz21nama.l.a" False
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 "a12zZ2geStepElba.eTaco cEvil is a name 1WeenWPanama..A man, a plan, a erStep osawn no petsecaisnral,  Panam a.sLmxahinksf a foeman, as IcananWA live.atn,a" False
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 "taco" False
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 "Stetp osawn no peerStepts" False
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 "1zZczaTa1WeenWPanama..A man, a plan, a erStep osawn no petsecaisnral,  Panam a.sLmxahinksco" False
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 "md3!@@@2Zeman,Tacoe2notjWassattaresea" False
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 "lEvilf12zZ2@@@man,A" False
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 "manf12zZ2@@@manTaco" False
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 "leiv12zZaTaccoee.a" False
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 "EvTaco cEvil is a name of a foeman, as I live.atil is a nam12zZ2@@@@!3Taco noca?ttj  d3!parssaw?@@@2Zz21e ofoeman, as I live.Tacat" False
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 "saw?p,etsecaisnriisal," False
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 " " True
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 "!" True
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 "  " True
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 "\t" True
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 "\n" True
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 "\13" True
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 "   " True
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 "z" True
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 "Able was I erel I saw Elba." False
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 "Taco catgeese" False
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 "12zZ2@@@@!j3j" False
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 "A man, a plan, Pa canal, Panama." False
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 "12zZ2@@3@@!j3j" False
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 "12zZ2@@3@@!jfoeman,3j" False
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 "12zZ2@@@@!3j  12zZ2@@@@!j3jd3!@@@2Zz21" False
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 "A" True
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 "A man, a plan, Pa canal, Pana.ma." False
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 "12zZ2@@@evilj" False
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 "Do geese see Go" False
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 "cat" False
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 "12@zZ2@@@@!3j  12zZ2Panama21" False
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 "live." False
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 "Rats" False
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 "lieve." False
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 "Evil is a name of a fIoeman, as I live." False
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 "A man, a plan, a canal: ,Panama" False
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 "foem,an," False
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 "Panama.Was it a car or a cat I saw?" False
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 "12zZ2pets@@@@!3j  12zZ2@@@@!j3jd3!@@@2Zz21" False
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 "A man, a plan, PA  man, a plan, Pa canal, Panamano canal, Pana.ma." False
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 "Aorcatgees,Panamae" False
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 "A man, a pl,an, a canal: ,Panama" False
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 "wsaww" False
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 "Step12zZ2pets@@@@!3j  12zZ2@@@@!j3jd3!@@@2Zz21" False
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 "lieveA man, a plan, Pa canal, Pana.ma.." False
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 "erel" False
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 "12zZ2@@@@!3j  12zZ21" False
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 "12zZerel" False
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 "lieveA man, a plan, PaA man, a plan, a canal: Panama canal, Pana.ma.." False
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 "foeman,Step on no pets" False
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 "foemaIn,Step" False
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 "s?aw?" False
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 "AeNO" False
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 "A man,A a plan, a canal: ,Panama" False
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 "Evil is a name of a fIoeman,s as I live." False
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 "foem,acatn," False
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 "12zZ2@@@@!3j  12zZ2@@j@@!j3jd3!@@@2Zz21" False
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 "Evil isor a name of a fIoeman, as I live." False
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 "A man., a plan, Pa canal, Pana.ma." False
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 "saw?12@zZ2@@@@!3j  12zZ2Panama21" False
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 "12zZ2@@3@@!j33Able was I erel I saw Elba.j" False
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 "wsawww" False
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 "foeem,an," False
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 "A man, a plan, Pa canal, Panasee.ma." False
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 "T12zZ2Panama21aco cat" False
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 "foeem,noan," False
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 "wswawww" False
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 "Step12zZ2pets@@@@!3j  12zZ2it@@2A man., a plan, Pa canal, Pana.ma.Zz21" False
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 "foeem,,an," False
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 "as" False
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 "12zZ@@@!j3" False
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 "PaaPanama" False
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 "Rtats" False
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 "12@zZ12zZ2@@@@!3j  12zZ2@@j@@!j3jd3!@@@2Zz212@@@@!3j  12zZ2Panama21" False
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 "saw?12@zZ2@@@@!3j" False
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 "Pana.ma.." False
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 "aas" False
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 "saw?12@zZ2@@@@!3j  nama21" False
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 "TaTco catgeese" False
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 "12zPaaPanamaZ2@@@evilj" False
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 "12@zZ12zZ2@@@@!3j  12zZ2@@j@@!j3jd3!@@@2Zz212@@@@!3j  12zZ2a21" False
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 "12@zZ12zZ2@@@@!23j  12zZ2@@j@@!j3jd3!@@@2Zz212@@@@!3j  12zZ2Panama21" False
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 "A maPa canal, Pana,mano canal, Pana.ma." False
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 "saw??" False
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 "lieveA man, a plan, Pa cacnal, Pana.ma.." False
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 "Doe see 12zZ2@@j@@!j3jd3!@@@2Zz21Go" False
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 "A man, anama." False
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 "car" False
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 "Step12zZ2pets@@@@!3j  12zZ2it@@2A man., a plan, Pa  Pana.ma.Zz21" False
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 "12zZ2@@@@!2j3jd3!@@@2Zz21" False
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 "A man, a plan, Pa canal, Panasee.ma.ts" False
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 "Do" False
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 "12zZ21" False
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 "lieveA man, a plan,Elba. Pa cacnal, Pana.ma.." False
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 "AeNA man, a plan, Pa ncanal, Panasee.mma." False
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 "Do ge12zZ2@@j@@!j3jd3!@@@2Z1Goese see Go" False
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 "1@2zZ2@@@evilj" False
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 "Panam.a." False
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 "ncanal," False
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 "PA" False
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 "HijEVmHx" False
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 "Able was I ere Iba." False
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 "joOnfO" False
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 "RtatRs" False
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 "Step12zZ2pets@@@@!3j  12zZ2it@@2A man., a plan, Pa caA man,A a plan, a canal: ,Panamanal, Pana.ma.Zz21" False
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 "ncanalfoem,an,," False
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 "A man, a pnl,an, a canal: ,aPanama" False
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 "12@zZ2@@@@!3j  12zZ2lieveA man, a plan, PaA man, a plan, a canal: Panama canal, Pana.ma..Panama21" False
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 "12zZ2it@@2A" False
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 "Panamano" False
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 "maPa" False
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 "12@zZ2@@@@!3j ! 12zZ2Panama21" False
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 "Step12zZ2petssaw@@@@!3j  12zZ2@@@@!Able was I ere I saw Elba.j3jd3!@@@2Zz21" False
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 "T12zZ2Panama21acoDoe see 12zZ2@@j@@!j3jd3!@@@2Zz21Go" False
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 "saw?12@zZ2@@@@!3j  nama321" False
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 "PanPana,manoamano" False
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 "Panama.Was it a car or a cat I 12zZ2@@@@!3j  d3!@@@2Zz21saw?" False
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 "122zPaaPanamael" False
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 "12zZ2a21" False
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 "T12zZ2Panama21acoDoe see 12zZ2@@j@@!j3jd3!@z@@2Zz2lieveA man, a plan,Elba. Pa cacnal, Pana.ma..1Go" False
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 "Iba." False
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 "egeese" False
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 "joOngeesefO" False
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 "Evil is a name of a foeman,  live." False
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 "foemaIn,SPanasee.ma.p" False
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 "foeIem,noan," False
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 "Ablba." False
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 "Step1etssaw@@@@!3j  12zZ2@@@@!Able was I ere I saw Elba.j3jd3!@@@2Zz21" False
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 "Panasee.ma." False
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 "12zsaw?12@zZ2@@@@!3j  nama21" False
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 "Evil isor a name of a fIoeman,I as I live." False
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 "Evil isor a name of a fIoemalieveAn, as I live." False
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 "staTaco" False
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 "wwas" False
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 "Evil is a name of a fIoeman, s as I live." False
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 "Pana.ma..." False
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 "Steman,p12zZ2pets@@@@!3j  12zZ2it@@2A man., a plan, Pa  Pana.ma.Zz21" False
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 "Aorcatgees,Steep on no petsPanamae" False
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 "Ky" False
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 "T12zZ2Panama21acoDoe seWas it a car or a cat I saw?e 12zZ2@@j@@!j3jd3!@@@2Zz21Go" False
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 "Pana.ma..PaA." False
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 "Step12zZ2pets@@@@!3j  12zZ2it@@2A man., a plan12@zZ12zZ2@@@@!3j  12zZ2@@j@@!j3jd3!@@@2Zz212@@@@!3j  12zZ2Panama21, Pa  Pana.ma.Zz21" False
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 "lieveA man, a plan, Pa cacnal,i Pana.ma.." False
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 "wswawwA man, a plan, Pa canal, Panasee.ma.w" False
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 "12zZ2@@j@@!j3jd3!@@@2Zz212@@@@lieveA man, a plan, Pa cacnal, Pana.ma..!3j" False
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 "Step12zZ2petssaw@@@@!3j" False
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 "A maPa canal, Pana,mano canal12zZ2@@Aorcatgees,Panamae@@!2j3jd3!@@@2Zz21, Pana.ma." False
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 "T12zZ2PanamaPana.ma.21aco cat" False
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 "A maPa canal, Pana,mano canal12zZ2@@Aorcatgees,PanPana.ma..1Goamae@@!2j3jd3!@@@2Zz21, Pana.ma." False
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 "KyDo geese see Go" False
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 "Evil is a name of a fIoeman,l as I live." False
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 "Pana,mano" False
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 "Pana.ma." False
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 "f,oe!em,noaan," False
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 "Step12zZ2petssaw@@@@!3j  Zz21" False
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 "Was12zZ2@@@@!j3j" False
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 "A man, a pnl,an, a canal: ,aPanA man, a plan, Pa canal, Pana.ma.a" False
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 "wsaAeNA" False
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 "12zZ2@@j@@!j3jd3!@@@2Zz21" False
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 "T12zZ2Panama21aco" False
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 "A maPa canal, Pana,mano canal12zZ2@@Aorcatgees,Panplan,Elba.amae@@!2j3jd3!@@@2Zz21, Pana.ma." False
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 "A maPa canal, Pana,mano @canal12zZ2@@Aorcatgees,Panplan,Elba.amae@@!2j3jd3!@@@2Zz21, Pana.ma." False
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 "foeman,Step" False
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 "ncanalfoem,an,a," False
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 "Steman,p12zZ2pets@@@@@!3j" False
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 "foemaaIn,SPanasee.ma.p" False
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 "12zZ2@@@@!@3j  d3!@@@2Zz21" False
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 "PanPana,Pao" False
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 "s?a" False
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 "Ablba.PA" False
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 "joOngeesecacnal,ifO" False
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 "Step12zZ2pets@@@@!3j  12zZ2it@@2A man., wsaAeNAa plan, Pa  Pana.ma.Zz21" False
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 "12zZ2@it@@@!3j  12zZ2@@@@!j3jd3!@@@2Zz21" False
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 "12zZ2a21erel" False
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 "fofoemaIn,StepeIaem,noan," False
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 "staTaTco" False
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 "lieveA maa.ma.." False
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 "Step12zZ2pets@@@@!3j  12zZ2it@@2A man., Step12zZ2pets@@@@!3j  12zZ2it@@2A man., a plan, Pa  Pana.ma.Zz21wsaAeNAa plan, Pa  Pana.ma.Zz21" False
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 "A maPa canal, Pana,mano @canal12zZ2@@Aorcatgees,PanplanfofoemaIn,StepeIaem,noan,,Elba.amae@@!2j3jd3!@@@2Zz21, Pana.ma." False
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 "12zZ2@@@@!Able" False
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 "lieeve." False
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 "foeem,nor" False
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 "foeman,Smtep" False
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 "lieveA man, a plan,Elba. Pa cacnal,A man., a plan, Pa canal, Pana.ma. Pana.ma.." False
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 "Go" False
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 "Evil isor a name of a fIA maPa canal, Pana,mano @canal12zZ2@@Aorcatgees,PanplanfofoemaIn,StepeIaem,noan,,Elba.amae@@!2j3jd3!@@@2Zz21, Pana.ma.oeman, as I live." False
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 "Aorcatgees,wsaAeNAaSteep on no petsPanamae" False
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 "A maPa canal, Pana,mano canal12zZ2@@Aorcatgees,Panplan,Elba.ama12zZ2it@@2Az21, Pana.ma." False
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 "ncanoalfoem,an,," False
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 "KyDo geeGse see Go" False
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 "Pa.na.ma.." False
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 "T12zZ2Panama21acoDoe" False
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 "12zZ2Panama21" False
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 "sa??" False
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 "Twwasaco catgeese" False
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 "A man, a plan, a canal: ,PanaPanasee.ma.tsma" False
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 "lieeve12@zZ12zZ2@@@@!3j  12zZ2@@j@@!j3jd3!@@@2Zz212@@@@!3j  12zZ2a21." False
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 "Pana.ma.oeman," False
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 "sa???" False
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 "A maPa canal, aPana,mano canal12zZ2@@Aorcatgees,Panplan,Elbaa.ama12zZ2it@@2Az21, Pana.ma." False
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 "Pana.ma.a" False
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 "liaa.ma.." False
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 "A man, a pnl,an, a canal: ,aPanA Aorcatgees,Panamaeman, a plan, Pa canal, Pana.ma.a" False
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 ",PanaPanasee.ma.tsma" False
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 "egeeese" False
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 "o" True
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 "lieveA ma.n, a plan,Elba. Pa cacnal,A man., a plan, Pa canal, Pana.ma. Pana.ma.." False
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 "Evil is a name of a fvIoeman,s as I live." False
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 "12zZas2@@j@@!j3jd3!@@@2Zz21" False
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 "12zZ2a21ereel" False
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 "R" True
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 "Evil is a name of a fI oeman,l as I live." False
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 "stTco" False
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 "fofoeSmaIn,StepeIaem,noan," False
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 "12zZ2@@j@@!j3jd3!@z@@2Zz2lieveA" False
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 "Step12zZ2pets@@@@!3j  12zZ2it@@2A man., Step12zZ2pets@@@@!3j  12zZ2it@@2A man., a plan, Pa  Pana.ma.Zz21wsaAeNAa plan, Pa  Pana.ma.ZEvil is a name of a fvIoeman,s as I live.z21" False
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 "Step12zZ2psaw?12@zZ2@@@@!3j  nama21ets@@@@!3j  12zZ2it@@2A man., wsaAeNAa plan, Pa  Pana.ma.Zz21" False
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 "12zZ@2@@3@@!j3j" False
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 "eNO" False
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 "12a3" False
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 "PanamanPaAo" False
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 "manm.," False
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 "12zZ2@@@@!@3j" False
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 "ssa???" False
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 "nm.," False
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 "A man., a plan, Pa canal, aPana.ma." False
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 "Step1etssaw@@@@!3j  12zZ2@@@@!AblT12zZ2Panama21aco cate was I ere I saw Elba.j3jd3!@@@2Zz21" False
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 "hLSbYVmk" False
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 "Evil iDo geese see God?s a name of a foeman, as I live." False
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 "Kyy" False
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 "122zPaaaPana2mael" False
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 "wswaww" False
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 "fIoem,an,I" False
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 "A man, a plan, PA  man, a plan, T12zZ2PanamaPana.ma.21aco catPa canal, Panamano canal, Pana.ma." False
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 "A man., a plan, Pa canal, Pana.ma.canal12zZ2@@Aorcatgees,Panplan,Elba.amae@@!2j3jd3!@@@2Zz21," False
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 "Ablbba." False
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 "KyDo" False
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 "Aorcatgees,Step12zZ2pets@@@@!3j  12zZ2@@@@!j3jd3!@@@2Zz21Steep on no petsPa12zZ2a21erelnamae" False
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 "12zZas2@@j@@!j3jd3z21" False
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 "A maPa canal, aPana,mZ2@@Aorcatgees,Panplan,Elbaa.ama12zZ2it@@2Az21, Pana.ma." False
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 "foeem,saw?12@zZ2@@@@!3j  nama321,an," False
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 "geeeGse" False
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 "Evil isor a name of a fIA maPa canal, Pana,mano @canal12zZ2@@Aorcatgees,PanplanfofoemaIn,StepeIaem,noan,,Elba.amae@@!2j3jd3!@@@2Zz2Step12zZ2pets@@@@!3j  12zZ2it@@2A man., a plan12@zZ12zZ2@@@@!3j  12zZ2@@j@@!j3jd3!@@@2Zz212@@@@!3j  12zZ2Panama21, Pa  Pana.ma.Zz211, Pana.ma.oeman, as I live." False
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 "scatPaa???" False
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 "Pana.mPa." False
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 "12zsaw?12@zZ2@@@@!3j  na21" False
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 "12zzZ2@@j@@!j3jd3!@@@2Zz21" False
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 "aPana,mZ2@@Aorcatgees,Panplan,Elbaa.ama12zZ2it@@2Az21," False
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 "PAno" False
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 "A man,fvIoeman,s a plan, Pa canal, Panama." False
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 "T12zZ2Panama2T12zZ2Panama21acoDoe see 12zZ2@@j@@!j3jd3!@@@2Zz21Go1aco" False
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 "A man,ma." False
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 "canal12zZ2@" False
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 "T12zZ2PanamaPana.co cat" False
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 "T12zZ2Panama21aco ccat" False
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 "Able zw12zzZ2@@j@@!j3jd3!@@@2Zz21re Iba." False
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 "manm.,wwas" False
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 "pnl,an," False
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 "Pana.maa.a" False
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 "Step12zZ2pets@@@@!3j  12zZ2@@@@3jd3!@@@2Zz21" False
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 "canal12zZ2@@Aor2catgees,Panplan,Elbaa.ama12zZ2it@@2Az21,Kyy" False
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 "lieveA man, a plan,Elba. Pa cacn12zZ2@@j@@!j3jd3!@@@2Zz212@@@@lieveAal, Pana.ma.." False
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 "foem,anm," False
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 "12zZ2@@3@@!j33Able wras I erel I saw Elba.j" False
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 "A maPa canalo, Pana,mano @canal12zZ2@@Aorcatgees,PanplanfofoemaIn,StepeIaem,noan,,Elba.amae@@!2j3jd3!@@@2Zz21, Pana.ma." False
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 "Step12zZ2pets@@@@!3j  12zZ2it@@2A man., Step12zZ2pets@@@@!3j  12zZ2it@@2A man., a plan, Pa  Pana.ma.Zz21wsaAeNAa plan, Pa  Pana.ma.ZEvil is a A maPa canalo, Pana,mano @canal12zZ2@@Aorcatgees,PanplanfofoemaIn,StepeIaem,noan,,Elba.amae@@!2j3jd3!@@@2Zz21, Pana.ma.name of a fvIoeman,s as I live.z21" False
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 "lieveA" False
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 "12zZ12@zZ2@@@@!3j  12zZ2Panama212@@@@!@3j" False
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 "d3d!@@@2Zz2!1" False
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 "S2tep12zZ2pets@@@@!3j  12zZ2it@@2A man., a plan12@zZ12zZ2@@@@!3j  12zZ2@@j@@!j3jd3!@@@2Zz212@@@@!3j  12zZ2Panama21, Pa  Pana.ma.Zz21" False
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 ",aPanA" False
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 "Panaanama.ma." False
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 "canal," False
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 "Able was I ere I sncanalfoem,an,,aw Elba." False
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 "Step12zZ2psaw?12@zZ2@@@@!3j  nama21ets@@@@!3j  12zZ2it@@2A man., wsaAeNT12zZ2Panama2T12zZ2Panama21acoDoe see 12zZ2@@j@@!j3jd3!@@@2Zz21Go1acoAa plan, Pa  Pana.ma.Zz21" False
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 "A mand3!@@@2Zz21saw?,aPanA man, a plan, Pa canal, Pana.ma.a" False
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 "nama21ets@@@@!3j" False
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 "T1w2zZ2Panama21acoDoe seWas it a car or a cat I saw?e 12zZ2@@j@@!j3jd3!@@@2Zz21Go" False
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 "Elbaa.j" False
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 "Step12zZ2psaw?12@zZ2@@@@!3j  nama21ets@@@@!3j  12zZ2it@@2A manZ., wsaAeNAa plan, Pa  Pana.ma.Zz21" False
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 "foemaIn,SjoOngeesefOPanasee.ma.p" False
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 "manmcacnal,i.,wwas" False
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 "Do geese see sGo" False
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 "A." False
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 "12zZ2a211" False
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 "Step12zZ2pets@@@@!3j  12zZ2it@@2A man., Step12zZ2pets@@@@!3j  12zZ2it@@2A mAorcatgees,Steep on no petsPanamaean., a plan, Pa  Pana.ma.Zz21wsaAeNAa plan, Pa  Pana.ma.ZEvil is a A maPa canalo, Pana,mano @canal12zZ2@@Aorcatgees,PanplanfofoemaIn,StepeIaem,noan,,Elba.amae@@!2j3jd3!@@@2Zz21, Pana.ma.name of a fvIoeman,s as I live.z21" False
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 "saw?1on2@zZ2@@@@!3jj" False
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 "Step12zZ2pets@@@@!3j  12zZ2@@@@3jd3!@@@22Zz21" False
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 "Aogrcatgees,Panamae" False
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 "Evil isor a name of a fIoeman,Step12zZ2pets@@@@!3jI live." False
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 "Evil isor a namof a fIoemalieveAn, as I live." False
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 "man," False
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 "pets" False
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 "ws12zZ2@@j@@!j3jd3!@@@2Zz21waww" False
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 "KyDo12zZ2@@@@!2j3jd3!@@@2Zz21" False
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 "foemaPanPana,manoamanon," False
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 "Evil iss a name of a foeman,  live." False
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 "S2tep12z12zPaaPanamaZ2@@@2eviljZ3j" False
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 "Do geese see Geod?" False
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 "Aorcatgees,PafoemaIn,SjoOngeesefOPanasee.ma.pnamae" False
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 "12@zZ12zZ2@@@@!23j" False
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 "wswawwere" False
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 "saw?e" False
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 "A man, a pnl,an, a canal:a ,aPanama" False
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 "12zZas2@@j@@!j3jd3!@@@2fIoem,an,I" False
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 "sa????" False
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 "f,oe122zPaaPanamael!em,naoaan," False
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 "Step12zZ2pets@@@@!3j  12zZ2it@@2A man., Step12zZ2pets@@@@!3j  12zZ2iseWasAeNAa plan, Pa  Pana.ma.ZEvil is a name of a fvIoeman,s as I live.z21" False
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 "HijEVmHHx" False
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 "A maPa canal, Pana,mano canal12zZ2@@Aorcatgees,PanPana.ma..1Goamae@@!2j3jd3!A@@@2Zz21, Pana.ma." False
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 "fem,an," False
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 "12zZ12@zZ2@@@@!3j  12zZ2Pa" False
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 "foetm,acaton," False
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 "12zZ12@@zZ2@@@@!3j  12zZ2Panama212@@@@!@3j" False
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 "fIoemalieveAn," False
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 "EYk" False
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 "PanamaA man, a plan, Pa canal, Panasee.ma.ts" False
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 "12zZ2@@j@@!j312zZas2@@j@@!j3jd3!@@@2Zz21jd3!@z@@2Zz2lieveA" False
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 "122zPaaaPannwswawwAa2mael" False
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 "fofoeSmaIn,SteIaem,noan," False
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 "RR" True
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 "Pana.mao.oeman," False
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 "12zPaa12zZ2@@@@!3j  12zZ2@@@@!j3jd3!@@@2Zz21PanamaZ2@@@evilj" False
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 "12zZ2Panama212@@@@!@3j" False
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 "12zZ2Pzanama212@@@@!@3j" False
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 "Step12zZ2pets@@@@!3j  12zZ2it@@2A man., S@tep12zZ2pets@@@@!3j  12zZ2it@@2A man., a plan, Pa  Pana.ma.Zz21wsaAeNAa plan, Pa  Pana.ma.Zz21" False
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 ",PanaPanasee.ma.ts" False
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 "A man, a panama" False
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 "wsawwww" False
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 "HjiEjEHVmHHx" False
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 "Evil isor a name of a fIA maPa canal, Pana,mano @canal12zZ2@@Aorcatgees,PanplanfofoemaIn,StepeIaem,noan,,Elba.amae@@!2Pana.mao.oeman,j3jd3!@@@2Zz21, Pana.ma.oeman, as I live." False
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 "egrykPqA" False
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 "Pana.ma.on," False
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 "fIoeman,s" False
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 "w?e12zZ2@@j@@!j3jd3!@@@2Zz21Go1aco" False
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 "Steman,p12zZ2pets@@@@!3jAble zw12zzZ2@@j@@!j3jd3!@@@2Zz21re Iba.  12zZ2it@@2A man., a plan, Pa  Pana.ma.Zz21" False
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 "Elba.j" False
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 "pnnl,an," False
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 "A man, a pnl,an, a canal: ,Step1etssaw@@@@!3j  12zZ2@@@@!Able was I ere I saw Elba.j3jd3!@@@2Zz21aPanama" False
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 "Step12zZ2pets@@@@!3j  12zZ2@@@@3jd3!@3@@22Zz21" False
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 "wswawwerecar" False
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 "KyDoDoe" False
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 "aas12zZ2@@3@@!jfoeman,3j" False
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 "Panasee.ma.ts" False
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 "12zZ2@@3@@!j33Able" False
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 "T12zZ2Panama21aco cccat" False
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 "wsaAeNT12zZ2Panama2T12zZ2Panama21acoDoe" False
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 "PanPan,Pao" False
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 "foaem,an," False
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 "wwswaww" False
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 "scatPaa??" False
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 "Tacot cat" False
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 "liaa.ma..fIoeman,2Step12zZ2pjets@@@@!3jI" False
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 "O" True
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 "foeIemwsaAeNA,noan," False
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 "OQdpFdbUIt" False
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 "f,oe!em," False
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 "catPa" False
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 "foeIemwsaAmanm.,wwaseNA,fIoeman,I" False
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 "A man, aa plan, Pa canal, Panasee.ma.ts" False
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 "Evil isor a namZ2pets@@@@!3jI live." False
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 "wsaAeNAa" False
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 "Tacot c at" False
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 "12zZ2@@3@@!j3312zZ2@@j@@!j3jd3!@@@2Zz212@@@@lieveAAble" False
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 "Step12zZ2petssaw@@@@!3j  12zZ2@@@@!Able was I ereman,A I saw Elba.j3jd3!@@@2Zz21" False
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 "cccat" False
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 ",aPa,nA" False
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 "lliKyyeveA" False
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 "Panaccat.ma.." False
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 "lieveATaco catgeese man, a plan, Pa cacnal,i Pana.ma.." False
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 "AeNA man,e a plan, Pa ncanal, Panasee.mma." False
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 "T12zZ2PaDoe" False
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 "canal12zZ2@@Aorcatgees,PanPana.ma..1Goamae@@!2j3jd3!A@@@2Zz21," False
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 "namZ2pets@@@@!3jI" False
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 "A man, a pnl,an, a can plan, Pa ca.a" False
  putStrLn "ok 975 HEP_OK_TOKEN"
  check 976 "KyD" False
  putStrLn "ok 976 HEP_OK_TOKEN"
  check 977 "foeIemwsaStep12zZ2petssaw@@@@!3j  12zZ2@@@@!Able was I ere I saw Elba.j3jd3!@@@2Zz21AeNA,noan," False
  putStrLn "ok 977 HEP_OK_TOKEN"
  check 978 "petsPanamaean.," False
  putStrLn "ok 978 HEP_OK_TOKEN"
  check 979 "A man., a plan, Pa canal, Pana.ma.canal12zZ2@@Aorcatgees,PanplaPn,Elba.amae@@!2j3jds?aw?3!@@@2Zz21," False
  putStrLn "ok 979 HEP_OK_TOKEN"
  check 980 "A maPag canal, Pana,mano canal12zZ2@@Aorcatgees,PanPana.ma..1Goamae@@!2j3jd3!A@@@2Zz21, Pana.ma." False
  putStrLn "ok 980 HEP_OK_TOKEN"
  check 981 "feofoeSmaIn,StepeIaem,noan," False
  putStrLn "ok 981 HEP_OK_TOKEN"
  check 982 "S2tep12@zZ12zZ2@@@@!23j12z12zPaaPanamaZ2@@@2eviljZ3j" False
  putStrLn "ok 982 HEP_OK_TOKEN"
  check 983 "?sa???" False
  putStrLn "ok 983 HEP_OK_TOKEN"
  check 984 "12zZ2@@3@@!j33Able wrasOQdpFdbUIt I erel I saw Elba.j" False
  putStrLn "ok 984 HEP_OK_TOKEN"
  check 985 "Aorcatgees,wsaAeNAaStpeep on no petsPanamae" False
  putStrLn "ok 985 HEP_OK_TOKEN"
  check 986 "g" True
  putStrLn "ok 986 HEP_OK_TOKEN"
  check 987 "12zPaaPanamaZ2@P@@evilj" False
  putStrLn "ok 987 HEP_OK_TOKEN"
  check 988 "12zsaw?12@zZ@@@@!3j  na21" False
  putStrLn "ok 988 HEP_OK_TOKEN"
  check 989 "12zsaw?12@zZ2@j@@@!3j  na21" False
  putStrLn "ok 989 HEP_OK_TOKEN"
  check 990 ",Pannasee.ma.tsma" False
  putStrLn "ok 990 HEP_OK_TOKEN"
  check 991 "Evil isor a name of a fIA maPa canal, Pana,mano @canal12zZ2@@Aorcatgees,PanplanfofoemaIn,StepeIaem,noan,,Elba.amae@@!2j3jd3!@@@2Zz2Step12zZ2pets@@@@!3j  12zZ2it@@2A man., a plan12@zZ12zZ2@@@@!3j  12zZ2@@j@@!j3jd3!@@@2Zz212@@@@!3j  12zZ2Panama21, Pa  Pana.ma.Zz211, Pana.ma.oeman, as I live.s?a" False
  putStrLn "ok 991 HEP_OK_TOKEN"
  check 992 "foemaIn,SPanaseme.ma.p" False
  putStrLn "ok 992 HEP_OK_TOKEN"
  check 993 "pnl,an,canal12zZ2@@Aorcatgees,PanPana.ma..1Goamae@@!2j3jd3!A@@@2Zz21," False
  putStrLn "ok 993 HEP_OK_TOKEN"
  check 994 "Aorcatgees,PafoemaIn,S12zZ@2@@3@@!j3jjoOngeesefOPanasee.ma.pnamae" False
  putStrLn "ok 994 HEP_OK_TOKEN"

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  chunk0000
  chunk0001
  chunk0002
  chunk0003
  chunk0004
  chunk0005
  chunk0006
  chunk0007
  chunk0008
  chunk0009
  chunk0010
  chunk0011
  chunk0012
  chunk0013
  chunk0014
  chunk0015
  chunk0016
  chunk0017
  chunk0018
  chunk0019
  putStrLn "OK"
