module Test

open System
open Solution

let check (c: int) (text: string) (expected: int64) : unit =
    let actual = countDistinctCharacters text
    if actual <> expected then
        failwithf "case %d: got %d, expected %d" c actual expected

let chunk0000 () =
    check 0 "" 0L
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 "abcde" 5L
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 "abcdecadeCADE" 5L
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 "aaaaAAAAaaaa" 1L
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 "Jerry jERRY JeRRRY" 5L
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 "AbCdEfG" 7L
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 "banana" 3L
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 "1234567890" 10L
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 "hello123" 7L
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 "The quick brown fox jumps over the lazy dog" 27L
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 "THISISALONGSTRINGWITHNOSPACES" 14L
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 "aaaabbbbccccddddeeeeffffgggghhhhiiii" 9L
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 "AaBbCcDdEeFfGgHhIi" 9L
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 "hello world" 8L
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 "1,2,3... go!" 9L
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 "The quick brown fox jumps over the lazy doAbCdEfGg" 27L
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 "hellold" 5L
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 "1,2,3... gog!" 9L
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 "lhello wworld" 8L
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 "1,2,3... go123hello12345The quick brown fox jumps ovTHISISALONGSTRINGWITHNOSPACESer the lazy doAbCdEfGg67890g!" 40L
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 "AaBbCcThe quick brown fox jumps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIi" 27L
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 "AaBbCcThe quichelloldk brown fox jumps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIi" 27L
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 "1,2,3.hellold.. gog!" 13L
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 "hello wThe quick brown fox jumps over the lazy doAbCdEfGgorld" 27L
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 "hell1,2,3... go!o world" 15L
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 "AbCdE" 5L
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 "hellAbCdE world" 11L
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 "1,2,3.AaBbCcThe quick brown fox jumps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIi.. go!" 33L
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 "hello wThe quick brown fox jumps over e lazy doAbCdEfGgorld" 27L
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 "1,2,3... go123hello12345The quick bbrown fox jumps ovTHISISALONGSTRINGWITHNOSPACESer the lazy doAbCdEfSGg67890g!" 40L
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 "THISISALONGSTSRINGWITHNOSPPACES" 14L
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 "1,2,3hellold.hel,lold.. 2gog!" 13L
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 "AEbCdE" 5L
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 "The quick brcown fox jumps over the lazy doAbCdEfGg" 27L
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 "CdE" 3L
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 "1,2,3hellhelhelloldloldold.hel,lold.. 2gog!" 13L
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 "1,2,3... go123hello12345The quick bbrown foxhellAbCdE world jumps ovTHISISALONGSTRINGWITHNOSPACESer the lazy doAbCdEfSGg67890g!" 40L
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 "The oquick brown fox jumps overg" 22L
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 "AaBbCcThe qldGgHhIi" 12L
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 "The quick brown fox jumps over t1,2,3... go123hello12345The quick bbrown foxhellAbCdE world jumps ovTHISISALONGSTRINGWITHNOSPACESer the lazy doAbCdEfSGg67890g!he lazy doAbCdEfGg" 40L
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 "hello wThe quick brrown fox jumps over e lazy doAbCdEfGgorld" 27L
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 "Cd1,2,3hellhelhellol.dloldold.hel,lold.. 2gog!E" 14L
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 "helllold" 5L
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 "hellr1,2,3... go!o world" 15L
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 "THISISALONNGSTRINGWITHNOSPACES" 14L
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 "AahelloldBbCcThe quick brown fox jumps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIi" 27L
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 "bananCd1,2,3ellhelhellol.dloldold.hel,lold.. 2gog!E" 17L
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 "1,2,3..Cd1,2,3hellhelhellol.dloldold.hel,lold.. 2gog!E. go!" 14L
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 "lhello wTHISISALONGSTRINGWITHNOSPACES" 15L
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 "hello wo1,2,3... gog!rld" 15L
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 "The quick brrown fox jumps over tehe lazy dog" 27L
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 "hello wo1,2,3 gog!rld" 14L
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 "The quick brcown cfox jumps over the lazy doAbCdEfGg" 27L
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 "AaBbCcThe quichelloldk brown fox jumhelloldps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIi" 27L
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 "hellAbCdE worhld" 11L
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 "AaBbCcThe quichelloldk brown fox jumhelloldps over thello wThe quick brown fox jumps over e lazy doAbCdEfGgorldhe lazy doAbCdEfGgDdEeFfhello worldGgHhIi" 27L
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 "THISISALONGSTRINGWITHNOSPACESThe quick brown fox jumps over the lazy doAbCdEfGg" 27L
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 "1,2,3hellhelhelloldloldol1234567890d.hel,lold.. 2gog!" 20L
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 "AaBbCcThe quichelloldk brown fox jumpsAaBbCcDdEeFfGgHhIiver the lazy doAbCdEfGgDdEeFfhello worldGgHhIi" 27L
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 "123456789aaaabbbbccccddddeeeeffffgggghhhhiiii0" 19L
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 "1,2,3.AaBbCcThe quick brown fox jumps over thhello worlde lazy doAbCdEfGgDdEeFfhello worldGgHhIi.. go!" 33L
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 "The quick brcowen fox jumps over the lazy doAbCdEfGg" 27L
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 "123456078980" 10L
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 "12The quick brown fox jumps over t1,2,3... go123hello12345The quick bbrown foxhellAbCdE world jumps ovTHISISALONGSTRINGWITHNOSPACESer the lazy doAbCdEfSGg67890g!he lazy doAbCdEfGg3456789aaaabbbbccccddddeeeeffffgggghhhhiiii0" 40L
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 "THISISALONGSTSRIGWITHNOSPPACES" 14L
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 "1,2,3.hellohello wo1,2,3 gog!rldld.. gog!" 15L
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 "1,2,3hellhelhelloldloldol12345671,2,3... go123hello12345The quick bbrown foxhellAbCdE world jumps ovTHISISALONGSTRINGWITHNOSPACESer the lazy doAbCdEfSGg67890g!890d.hel,lold.. 2gog!" 40L
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 "1,2,3hellhelhelloldloldTHISISALONNGSTRINGWITHNOSPACESol1234567890d.hel,lold.. 2gog!" 29L
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 "ACbCdEfG" 7L
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 "The quick brown fox bCdEfGg" 18L
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 "aaaabbbbccccddddeeeeffffggggAbCdEfGhhhhiiii" 9L
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 "AahelloldBbCcThe quick brown fox jumps over the lazy doAbCdEfGgDdEeFfhello worldAGgHhIi" 27L
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 "aaaabbbbccccddddeeeeffffggCdEgghhhhiiii" 9L
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 "1,2,3.AaBbCcThe quick brown  fox jumps over thhello worlde lazy dofAbCdEfGgDdEeFfhello worldGgHhIi.. go!" 33L
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 "AbCdEAahelloldBbCcThe quick brown fox jumps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIifG" 27L
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 "AbCdEAahelloldBbCcThe quick browAaBbCcThe quichelloldk brown fox jumps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIin fox jumps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIifG" 27L
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 "1,2,3hellhelhelloldloldol12345671,2,3... go123hello12345The quick bbrown foxhellAbCdE world jumpsl ovTHISISALONGSTRINGWITHNOSPACESer the liazy doAbCdEfSGg67890g!890d.hel,lold.. 2gog!" 40L
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 "THISISALONGSTAaBbCcThe qldGgHhIiSRINGWITHNOSPPACES" 18L
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 "THISISALONNGSTRINIGWITHNOSPACES" 14L
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 "helAahelloldBbCcThe quick brown fox jumps over the lazy doAbCdEfGgDdEeFfhello worldAGgHhIilo123" 30L
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 "AbCAaBbCcThe quichelloldk brown fox jumhelloldps over thello wThe quick brown fox jumps over e lazy doAbCdEfGgorldhe lazy doAbCdEfGgDdEeFfhello worldGgHhIidEfG" 27L
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 "BKktjaBaaaabbbbccccddddeeeeffffgggghhhhiiiiKkh" 12L
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 "The quick broTHISISALONGSTAaBbCcThe qldGgHhIiSRINGWITHNOSPPACESwn fox jumps over the lazy dog" 27L
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 "1,2,3.hellold.. ghello wo1,2,3 gog!rldog!" 15L
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 "The oquick brown fox jumps ove rg" 22L
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 "The quick brown fox jumps over t1,2,3... go123hello12345The quick bbrown foxhellAbCdE world jumps ovTHISSISALONGSTRINGWITHNOSPACESer the lazy doAbCdEfSGg67890g!he lazy doAbCdEfGg" 40L
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 "CTHISISALONGSTSRIGWITHNOSPPACESdE" 15L
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 "AbCdEAahelloldBbCcThe qCTHISISALONGSTSRIGWITHNOSPPACESdEuick brown fox jumps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIifG" 27L
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 "1,2,3hellhelhelloldloldol12345671,2,3... go123hello12345The quick bbrown foxhellAbCdE world jumpsl ovTHISISALONGSTRINGWITHNOSPACESer the liazy doAbCdEfSGg67890g!890d.hel,lold.. 2gWog!" 40L
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 "hellAbCdE wor1,2,3.hellohello wo1,2,l3 gog!rldld.. gog!hld" 18L
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 "AbCdEAahelloldBbCcThe quick brown fox jumps over the lazy doAbCdEfGgDdEe Ffhello worldGgHhIifG" 27L
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 "CTHISISALONGSTSRIGWITHNOSPPAdE" 15L
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 "AbCdEAahelloldBbCcThe qCTHISISALONGSTSRIGWITHNOSPPACESdEuick brown fox jumps over tThe oquick brown fox jumps overghe lazy doAbCdEfGgDdEeFfhello worldGgHhIifG" 27L
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 "AbCdEAahelloldBbCcThe quick browAaBbCcThe quichelloldk brown fox jumps over othe lazy doAbCdEfGgDdEeFfhello worldGgHhIin fox jumps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIifG" 27L
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 "BKktjaBaaaabbbbccccddddeeeeffffAaBbCcDdEeFfGgHhIigggghhhhiiiiKkh" 12L
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 "The quick brown fox jumpsg over tThe quick brown foxl jumps over the lazy doAbCdEfGgazy doAbCdEfGg" 27L
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 "The quick brown fox jumpsg over tThe quick brown foxl jumps over the lazy doAbCdEfGdEfGg" 27L
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 "hello wThe quick brown fox jump1,2,3... go123hello12345The quick brown fox jumps ovTHISISALONGSTRINGWITHNOSPACESer the lazy doAbCdEfGg67890g!s over the lazy doAbCdEfGgorld" 40L
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 "The quick brown fox jumpsg over tThe quick brown foxl jumps oCver the lazy doAbCdEfGdEfGg" 27L
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 "1,2,3.hellold.. The quick broTHISISALONGSTAaBbCcThe qldGgHhIiSRINGWITHNOSPPACESwn fox jumps over the lazy doggog!" 33L
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 "1,2,3.hellohello wo1,2,3 go g!rldld.. gog!" 15L
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 "AaBbCcThe quichelloldk brown fox jumps over the lazy doAbCdEfGgDdEeFfhello HworldGgHhIi" 27L
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 "1,2,3... go123hello12345The quick bbrPown fox jumps oTRINGWITHNOSPACESer the lazy doAbCdEfSGg67890g!" 39L
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 "1,2,3... g,o123hello12345The quick brown fox jumps ovTHISISALONGSTRINGWITHNOSPACESer the lazy doAbCdEfGg67890g!" 40L
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 "THISISALONNGSTRINGITHNOSPACES" 13L
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 "pneumonoultramicroscopicsilicovolcanoconiosis" 14L
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 "\"I am a complex sentence, with lots of punctuation!\" said the fox." 22L
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 "1234$%?!@" 9L
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 "The quick brown fox jumps over the lazy dog. 1234567890" 38L
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 "!\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`" 30L
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 "This is a sentence with repeating characters, such as \"s\", \"e\", and \"n\"." 18L
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 "This is another sentence with repeating characters, such as \"t\", \"h\", and \"i\". The two sentences combined should return 26 distinct characters." 24L
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 "This sentence contains a mix of uppercase and lowercase letters, but all characters should be treated as distinct." 22L
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the lazy dog." 30L
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 "22" 1L
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 "distinct." 7L
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 "\"I am a complThe quick brown fox jumps over the lazy dogex sentence, with lots of punctuation!\" said the fox." 31L
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 "Then quick bro1234$%?!@wn fox jumps over the lazy dog" 36L
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 "\"h\"," 3L
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 "am" 2L
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 "222" 1L
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 "complex" 7L
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 "The quick brown fox jumptreateds ovebro1234$%?!@wn the lazy dog. 1234567890" 43L
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 "such" 4L
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 "return" 5L
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 "\"n\"." 3L
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 "This is another sentenlazycters." 15L
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 "repeating" 8L
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 "fox.lowercase" 11L
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 "repcombinedeating" 13L
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 "This is anoth\"i\"." 10L
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 "vD22ZtLSjt" 8L
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 "fox" 3L
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 "repeaing" 7L
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 "ureturn" 5L
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 "repcombinedeaticontainsng" 14L
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 "\"i\"." 3L
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 "repting" 7L
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 "of" 2L
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 "aam" 2L
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 "26of" 4L
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 "fsox.Thenlowercase" 14L
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 "distinThe quick brown fox jumps over the lazy dog. 1234567890ct." 38L
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 "ovebro1234$%?!@wn" 16L
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 "treated" 5L
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 "\"i\"i." 3L
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown foxasg." 24L
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 "vD22ZtLsenatencedistinTheSjt" 14L
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 "quick" 5L
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 "lazy" 4L
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 "This sentence has repeating chasentenceracters such as \"t\", \"h\", and \"s\". The quick brown foxasg." 24L
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 "a" 1L
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 "\"e\"," 3L
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 "commplex" 7L
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 "This is a sentence with repeating characters, such arepeatings \"s\", \"e\", and \"n\"." 18L
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 "\"s\"," 3L
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 "comcomplexplex" 7L
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 "reepeating" 8L
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 "\"e\"e," 3L
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 "This sentence has repea ting characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the lazy dog." 30L
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 "The quick brown fox jumps ovy dog" 24L
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 "dogex222" 6L
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 "comcomplanoth\"i\".explex" 14L
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 "The quick brown fox jumptreateds ovebro1anotherg. 1234567890" 35L
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 "lletters," 6L
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 "bro1234$%?!@wn" 14L
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 "laazy" 4L
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 "lots" 4L
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 "distinct" 6L
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 "repting222" 8L
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 "as" 2L
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 "characters," 8L
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 "ofis" 4L
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 "characterrs," 8L
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 "commpplex" 7L
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 "re\"h\",pting222" 11L
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 "fox." 4L
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 "The quick brown fox jumps orepcombinedeaticontainsngazy dog. 1234567890" 36L
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 "comcomplanotx" 9L
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 "bro123$4$%?@!@wn" 14L
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 "123?4$\"e\",%?!@" 12L
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 "quic" 4L
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 "uch" 3L
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 "This is  a sentence with repeating characters, such as \"s\", \"e\", and \"n\"." 18L
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 "commbrownpplex" 11L
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 "uuch" 3L
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 "This sentence has repea ting characters such as \"t\", \"h\", and \"s\". The quick bruown fox jumps over the lazy dog.fox.lowercase" 30L
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 "ovebro1234$%?!@@wn" 16L
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 "comtwombrownpplex" 12L
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 "222distinct" 7L
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 "bro1234$%?!123?4$\"e\",%?!@@wn" 17L
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 "dWesgo" 6L
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 "uppercase" 7L
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 "dogex" 5L
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 "x" 1L
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 "pting" 5L
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 "colex" 5L
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 "combined" 8L
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 "edog.fox.lowerdogcase26of" 15L
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 "all" 2L
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 "dogegx" 5L
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 "comcomplcommplexanotx" 10L
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 "uchh" 3L
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 "comtworownpplex" 11L
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 "This is  a sentence with repeating cdWesgosuch as \"s\", \"e\", and \"n\"." 19L
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 "comcomplanoth\"i\"explex" 13L
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 "chasentenceracters" 8L
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 "\"t\"," 3L
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 "comtwo1234$%?!@mbrownpplex" 21L
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 "ofpneumonoultramicroscopicsilicovolcanoconiosis" 15L
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 "chsalowercaseracters," 11L
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 "uThis is  a sentence with repeating cdWesgosuch as \"s\", \"e\", and \"n\".ch" 19L
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 "This is another senthenlazycters." 15L
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 "sentence" 5L
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 "\"," 2L
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 "llettuppercaseers," 10L
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 "comcomplcommpl\"I am a complex sentence, with lots of punctuation!\" said the fox.exanotx" 22L
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 "re\"h\",pting2\"22" 11L
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 "fo\"e\"e,x" 6L
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 "rQXXxau" 5L
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 "bruown" 6L
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 "comcompmlcommplexanotx" 10L
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 "bro1n234$%?!!@wn" 14L
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 "This is another sentence with repeating characters, such as \"t\", \"h\", combinedand \"i\". The two sentences combined should return 26 distinct characters." 24L
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 "charas," 6L
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 "26oof" 4L
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 "comcomplexplexting" 11L
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 "\"I am a complex sentence, with lots of punctuation!\" said  the fox." 22L
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 "characterrcs," 8L
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 "comtwo1234$%?!@mbrownre\"h\",pting222pplex" 26L
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 "characters." 8L
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 "ovcomtwo1234$%?!@mbrownre\"h\",pting222pplexebro1234$%?!@@@wn" 27L
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 "uquic" 4L
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 "disitinct" 6L
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 "This is a sentence with repeating characters, such as \"s\", foxasg.\"e\", and \"n\"." 21L
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 "\"I" 2L
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 "22re\"h\",pting2222" 11L
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 "combinedand" 9L
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 "comcomplcexplexting" 11L
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 "\"i\"i1234567890." 13L
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 "bro1234$%?This sentence contains a mix of uppercase and lowercase letters, but all characters should be treated as distinct.!@wn" 31L
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 "combineThedand" 11L
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 "This is  a sentence with repeating cdWesgosuch as \"s\", \"ee\", and \"n\"." 19L
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 "dogo." 4L
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 "Thith repeabro1234$%?This sentence contains a mix of uppercase and lowercase letters, but all characters should be treated as distinct.!@wnting charactarepea, such as \"s\", \"e\", and \"n\"." 33L
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 "lowercase" 8L
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 "ubro1234$%?!123?4$\"e\",%?!@@wnuch" 20L
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 "Then quick bro1234$%?z?!@wn fox jumps over the lazy dog" 36L
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 "quiqc" 4L
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 "repeainbeg" 8L
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 "and" 3L
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 "This sentence has repea ting characters such as \"t\", \"h\", and \"s\". The quick bruozy dog.fox.lowercase" 27L
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 "fox.lowercasThith repeabro1234$%?This sentence contains a mix of uppercase and lowercase letters, but all characters should be treated as distinct.!@wnting charactarepea, such as \"s\", \"e\", and \"n\".e" 33L
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 "This sentence has repea ting characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the ldazy dog." 30L
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 "uppercasee" 7L
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 "Thisall" 6L
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 "aall" 2L
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 "do2gex222" 6L
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 "ofpunctuation!\"" 11L
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 "!\"\u00a3$charas,%^&*()_+-={}[]|\\:;\"<>,.?/~`" 35L
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 "distinct.!@wnting" 11L
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 "Thisallchasentenceracters" 10L
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 "!\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/^~`" 30L
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown uuchfoxasg." 24L
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 "comcomplcommpl\"I am a complex senh lots of punctuation!\" said the fox.exanotx" 20L
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 "vAhhv" 3L
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 "\"I am a complThe quick brown fox jumps over the lazy dogex sentence, with lots of pion!\" said the fox." 31L
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 "repeabroThis is another sentenlazycters.s" 17L
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 "ubro1234$%?!123commpplex?4$\"e\",%?!bro1234$%?!123?4$\"e\",%?!@@wn@@wnuch" 24L
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 "amm" 2L
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 "qCrF" 4L
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 "brruown" 6L
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 "The quick brown fox jumorepcombinedeaticontainsngazyptreateds ovebro1anotherg. 1234567890" 37L
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 "This" 4L
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 "Thith" 3L
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 "\"I am a complThex quick brown fox jumps over the lazy dogex sentence, with lots of punctuation!\" said the fox." 31L
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 "\"Iubro1234$%?!123commpplex?4$\"e\",%?!bro1234$%?!123?4$\"e\",%?!@@wn@@wnuch" 25L
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 "ubro1234$%?!123commpplex?4$\"e\",%?!bro123@wn@@wnuch" 24L
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 "brrun" 4L
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 "ZaojBy" 6L
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 "chsalowercaseracters" 10L
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 "dogegThis sentence has repea ting characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the lazy dog." 30L
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 "repeeainbeg" 8L
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 "characterrcsr," 8L
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 "222distidnsct" 7L
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 "comcomplcexple\"i\"i.xting" 13L
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 "2t" 2L
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 "combineThecomtworownpplex" 14L
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 "fox.lowercasThith repeabro1234$%?This sentence contains a mix of uppercase and lowercase letters, but all characters should be treated as anoth\"i\".distinct.!@wnting charactarepea, such as \"s\", \"e\", and \"n\".e" 33L
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 "chaxsentenceracters" 9L
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 "This is a sentence wtheith repeating characters, suchcomcomplcexplexting\"." 21L
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 "brno1234$%?!@wn" 14L
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 "is" 2L
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 "said" 4L
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 "jumptreateds" 10L
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 "pion!\"" 6L
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 "The quick brown fox jumps over the lazy dog. 123456789" 37L
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 "\"I am a comcharacterrs,plex sentence, with lots of punctuation!\" said the fox." 23L
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 "iss" 2L
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 "\"I am a complThex quick brown fox jumps over the lazy dogex sentence, with lots nof punctuatiotn!\" said the fox." 31L
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 "comtworowncomcompmlcommplexanotxlex" 12L
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 "fox.exanotx" 8L
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 "\"h\"vD22ZtLsenatencedistinTheSjt," 16L
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 "comcomplcommplexanotxofis" 13L
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 "26o" 3L
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 "pirepeainbegon!\"" 11L
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 "\"IdogegThis" 9L
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 "This sentences has repeating characters such as \"t\", \"h\", and \"s\". The quick brown uuchfoxasg." 24L
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 "ddogex222" 6L
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 "JdmjOJcRx" 7L
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 "\"s\"\"," 3L
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 "repeabroshould1234$%?This" 20L
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 "chasentenceeracters" 8L
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 "ofpunbrrunctuuation!\"" 13L
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 "\"I am a complThe quick brown fox jumps over the lazy dogex sentence, with lots of pion!\" said the foxh." 31L
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 "2tt" 2L
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 "combibned" 8L
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 "kEjzTF" 6L
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 "22re\"hsenh\",pting2222" 12L
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 "aallsescomcharacterrs,plexhouldntenlazycters." 19L
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 "suchcomcomplcexplexting\"." 16L
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 "uppercae" 6L
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 "comcompl1234567890explex" 17L
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 "bro1234$%?z?!@wn" 15L
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 "repeabroThis" 10L
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 "comcompmlcoThis is anoth\"i\".mmplexanotx" 16L
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 "cdWesgosuch" 9L
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown uuchfoxrepeainbegasg." 24L
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 "jumps" 5L
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 "@mbrownpplex" 11L
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 "\"Iubro1234$%?!123commpplex?w4$\"e\",%?!bro1234$%?!123?4$\"e\",%?!@@wn@@wnuch" 25L
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 "ammchasentenceracters" 9L
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 "\"comcomplexplexi\"." 10L
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 "\"I am a complex sentence, with lots of punct26ofuation!\" said the fox." 24L
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 "characterrss," 8L
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 "\"I am a complThe quick brown fox jumps over the lazy dogex sentence, wdistinThe quick brown fox jumps over the lazy dog. 1234567890ct.ith 26." 40L
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 "containins" 7L
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 "rQXXQxau" 5L
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 "26anoth\"i\".mmplexanotxf" 16L
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 "jumpps" 5L
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 "fox.lowercasThith" 14L
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 "fsox.Thennlowercase" 14L
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 "tureturn" 5L
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 "Thitcharacters,h" 9L
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 "This sentence has repeating chasentencer acters suc\"s\".and \"s\". The quick brown foxasg." 23L
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 "Then quick bro1234$%?!@wn fox jumps over the dog.lazy dog" 37L
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 "laaazy" 4L
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 "\"i\"i.fox" 6L
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 "This sentence has repea ting characters such as \"et\", \"h\", and \"s\". The quick brown fox jumps over the ldazy dog." 30L
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 "This is a a sentence with repeating characters, such as \"s\", \"e\", and \"n\"." 18L
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 "comccharacterrcs,omplcexple\"i\"i.xting" 18L
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 "cmplex" 6L
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 "ereepeating" 8L
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 "ng\"." 4L
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 "repea" 4L
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 "repeabro1234$%?This" 17L
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 "cormtworownppubro1234$%?!123commpplex?4$\"e\",%?!bro123@wn@@wnuchlex" 25L
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 "OTAcPh" 6L
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 "bro1234$%?!123?4$\"e\"i\"i1234567890.\",%?!@@wn" 25L
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 "dog" 3L
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 "camharacterrcs," 9L
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 "jumpsdWesgo" 10L
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 "This sentences has repeating charhacters such as \"t\", \"h\", and \"s\". The quick brown uuchfoxasg." 24L
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 "1234567890ct.ith" 15L
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 ".\"i\".." 3L
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 "chsaloweraamcaseracters," 12L
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 "\"Iubro1234$%?!123commpplex?4$\"e\",%?!bro1234$%?!123?4$bro1234$%?Thisn@@wnuch" 27L
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 "comtworownpplereepeatingex" 14L
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 "The quick brown fox jumps orepcombinedeaticonta2insngazy dog. 1234567890" 36L
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 "lSJrRmZld" 7L
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 "characters" 7L
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 "aallsescomcharacter,rs,plexhouldntenlazycters." 19L
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 "osuchcomcomplcexplexting\".vebro1234$%?!@@wn" 29L
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 "characterrcstreated," 9L
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 "t enlazycters." 12L
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 "123456789" 9L
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 "foxh." 5L
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 "gureptingquic" 10L
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 "\"hThe quick brown fox jumptreateds ovebro1234$%?!@wn the lazy dog. 1234567890\"," 45L
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 "chraracterrss," 8L
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 "iissss" 2L
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 "aaam" 2L
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 "This sentence has repea ting characters such as \"tam\", \"h\", and \"s\". The quick bruozy dog.faamox.lowercase" 28L
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 "Thitchareacters,h" 9L
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 "iis" 2L
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 "1234567890ct." 13L
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 "ovebro1234$%?!@@!wn" 16L
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 "dog.lazy" 8L
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 "comabineThedlowercaseand" 15L
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 "distinct.!@wn" 10L
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 "Thitcharactersh,h" 9L
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 "ddoge22" 5L
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 "anoth\"i\"." 8L
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 "JdmjOJcRdx" 7L
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 "comcomplanoth\"i\".aexplex" 14L
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 "sentence\"h\"," 8L
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 "er@mbrownpplexeepeating" 15L
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 "iidog.lazyssss" 10L
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 "comcomplelxplexting" 11L
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 "r\"ee\",eepeating" 10L
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 "comtmbrownpplex" 12L
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 "characcterrcs," 8L
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 "This sentence has rcepeating characters such as \"t\", \"h\", and \"s\". The quick brown foxasg." 24L
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 "\"hThe quick brown fox jumptreateds ovebro1234$%?!@wn t\"Ihe lazy dog. 123456780\"," 44L
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 "!.\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/^~`" 30L
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 "distincnt." 7L
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 "comcomplanoth\"i\".expex" 14L
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 "cowmtworownpplex" 11L
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 "ovy" 3L
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 "dcharaccterrcs,o2gex222" 13L
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 "Then quick bro1234$%?!@wn fox jumps over the dog.lazy bro1n234$%?!!@wndog" 37L
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 "fsox.Thenlowercasxe" 14L
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 "comcompletreatedlxplelxting" 14L
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 "bro1234$%kEjzTF?!123?4$\"e\",%?!@@wn" 22L
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 "fsox.Thennedog.fox.lowerdogcase26ofowercase" 18L
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 "ddog.oglletters,o." 10L
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 "dogeuchhx" 8L
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 "osuchcomcomplcexplexting\".vebrThisallchasentenceracters%?!@@wn" 25L
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 "distinct.!commbrownpplex@wnting" 19L
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 "comtwo1234$%?!@mb?rownre\"1234567890ct.h\",pting222pplex" 33L
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 "\",,h\",," 3L
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 "osuchcomcodogegThis sentence has repea ting characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the lazy dog.mplcexplexting\".vebro1234$%?!@@wn" 39L
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 "fox.lowerandcasThith" 16L
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 "ovcomtwo1234$%?!@mcomtwo1234$%?!@mbrownre\"h\",pting222pplexbrownre\"h\",pting222pplexebro1234$%?!@@@wn" 27L
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 "rereepeatingea" 8L
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 "o4veb34$%?!@wn" 13L
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 "This is a sentence with repeating characters, such arepeatings \"s\" \"n\"." 17L
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 "ovebro1comcompletreatedlxplelxting234$%?!@wn" 26L
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 "Then" 4L
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 "sbro1234$%kEjzTF?!123?4$\"ew\",%foxasg.?!@@wn" 27L
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 "comcomplexpcharacters,lextin" 15L
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 "comccharacterrcs,omplcexple\"i\"ixting" 17L
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 "suc" 3L
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 "comcomplanoth\"i\"" 11L
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 "disitinict" 6L
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 ",\"," 2L
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 "This sentence has rcepeating characters such acommplexs \"t\", \"h\", and \"s\". The quick brown foxasg." 26L
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 "anoth\"i\".distinct.!@wnticngTsentence\"h\"," 17L
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 "ng\"\"." 4L
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 "ano\"nh\"," 6L
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 "\"t\",combineThedand" 13L
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 "comcompmlcommplexanotxcomtwo1234$%?!@mbrownre\"h\",pting222pplex" 27L
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 "aaldisitinct" 8L
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 "\"i\"i1234567890.This sentence has repea ting characters such as \"et\", \"h\", and \"s\". The quick brown fox jumps over the ldazy dog." 40L
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 "2characcterrcs,6o" 11L
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 "This is another senthenlazycters.gureptingquic" 19L
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 "complThex" 9L
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 "!.\"\u00a3$%^rQXXQxau&*()_+-={}[1234567890\",]|\\:;\"<>,.?/^~`" 45L
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 "ofpunbrruncjuemptreatedswithtuuation!\"" 20L
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 "rRrToH" 4L
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 "nX" 2L
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 "asbro1234$%kEjzTF?!123?4$\"ew\",%foxasg.?!@@w2nm" 28L
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 "reepeeating" 8L
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 "rQXXaQxau" 5L
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 "Thitcharacte,h" 8L
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 "\"hThe quick brown fox jumptreateds ovebro1234$%?!@wn t\"Ihe lazy dog. \"123456780\"," 44L
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 "rQXaaamXQxau" 6L
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 "fox.lowaercasThith" 14L
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 "This is  a sentence with repea ting characters, such as \"s\", \"e\", and \"n\"." 18L
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 "o222repcombinedeaticontainsngazy" 17L
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 "focomplThexxh." 11L
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 "This is  a sentenece with repeating characters, such as \"s\", \"e\", and \"n\"." 18L
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 "JdmjOJcfoxasg.Rdx" 12L
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 "ovebofpunbrruncjuemptreatedswithtuuation!\"ro1234$%?!@@!wn" 29L
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 "acomcomplanotx" 9L
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 "This is a sentence with repeatieng characters, such asrepeatings \"s\", \"e\", and \"n\"." 18L
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 "comcharacterrs,plex" 13L
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 "The quick brown fox lazy dog. 1234567890" 33L
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 "enlazyrs." 9L
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 "\"\"." 2L
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 "pirepeainbegoncomtwo1234$%?!@mbrownre\"h\",pting222pplex\"" 27L
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 "comcomplanooth\"i\".expex" 14L
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 "foxasg." 7L
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 "\"Iubro1234$%?!123commppchasentencerlex?4$\"e\",%?!bro1234$%?!123?4$bro1234$%?Thisn@@wnuch" 28L
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 "123456789This is anoth\"i\".0ct.ith" 21L
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 "\"comcomplexplexei\"." 10L
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 "uccommbrownpplex" 12L
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 "bronwn" 5L
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 "ani\"." 5L
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 "nof" 3L
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 "renbeg" 5L
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 "ibruowns" 8L
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 "This is a sentence with repeatieng characters, such asrepThis is a sentence wtheith repeating characters, suchcomcomplcexplexting\".eatings \"s\", \"e\", and \"n\"." 22L
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 "\"i\"i1234567890.This sentencefoxh. has repea ting characters such ast \"et\", \"h\", and \"s\". The quick brown fox jumps over the ldazy dog." 40L
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 "reptingereepeating" 8L
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 "bro1234$%?4This" 14L
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 "22re\"hsenh\",pting2JdThe quick brown fox lazy dog. 1234567890mjOJcfoxasg.Rdx222" 39L
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 "comcomplanorepeabroThistx" 15L
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 "asbro11234$%kEjzTF?!123?4$\"ew\",%foxasg.?!@@w2nm" 28L
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 "ovebro1anotherg." 12L
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 "fox.lower@mbrownpplexandcasThith" 20L
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 "anoth\"i\".distinct.!@wnticngT\"," 16L
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 "re\"h\",pti222" 9L
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 "This is a sentence with repeatieng characters, such asrepThis is a sencexplexting\".eatings \"s\", \"e\", and \"n\"." 20L
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 "\"Iubro1234$%?!123commibruownspplex?4$\"e\",%?!bro1234$%?!123?4$\"e\",%?!@@wn@@wnuch" 26L
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 "@mbrolex" 8L
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 ",222distidnsct\"," 9L
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 "combineTcharacterrcstreated,hecomtworownpplexdogo." 20L
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 "comabiaseand" 10L
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 "ng\"\".umps" 8L
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 "ofpunbmptreatedswithtuuation!\"" 18L
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 "ldazy" 5L
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 "g\"f punctuation!\" said the fox.ureptingquic" 21L
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 "\"s\"\",," 3L
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 "JdmjOfoxasg.Rdx" 11L
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 "col" 3L
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 "\"s\"" 2L
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 "ovebofpunbrruncj$%?!@@!wn" 17L
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 "uThis is  a sentence withs repeating cdWesgosuch as \"s\", \"e\", and \"n\".chrQXXQxau" 21L
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 "uuchfoxrepeainbegasg." 16L
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 "PZactersF" 9L
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 "ting" 4L
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 "fox.repeabro1234$%?Thisxot" 20L
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 "Thitchabro123$4$%?@!@wnracters,h" 22L
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 "fox.ureptingquic" 14L
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 "nfox.lowercasThith repeabro1234$%?This sentence contains a mix of uppercase and lowercase letters, but all characters should be treated as anoth\"i\".distinct.!@wnting charactarepea, such as \"s\", \"e\", and \"n\".eg\"\".umps" 33L
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 "uuchThis is another tsentence with repeating characters, such as \"t\", \"h\", combinedand \"i\". The two sentences combined should return 26 distinct characters." 24L
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 "The quick brown fox \"Iubro1234$%?!123commpplex?w4$\"e\",%?!bro1234$%?!123?4$\"e\",%?!@@wn@@wnuchjumps ovy dog" 36L
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 "retturn" 5L
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 "jcomtwo1234$%?!@mbrownpplexumptreateds" 26L
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 "rQXXxu" 4L
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 "anoth\"i\".distinct.!@wani\".nting" 15L
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 "rejum\"i\"i.foxrepeatingpsdWesgonbeg" 20L
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 "commbrowcnpplex" 11L
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 "Thitcharactersh" 8L
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 "12345689" 8L
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 "fsox.Thbrrunenlowercase" 16L
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 "This is another sentenlazyctersThith." 15L
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 "The quick brown fox jumptreateds ovebro1234$%zy dog. 1234567890" 39L
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 "combineTcharacterrcstreated,hecomtworownpplexdogo\"hThe quick brown fox jumptreateds ovebro1234$%?!@wn t\"Ihe lazy dog. 123456780\",." 44L
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 "llettupper\"i\"i1234567890.Thisrs," 22L
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 "osuchcomcomplcexple2xting\".vebro1234$%?!@@wn" 29L
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 "acommplexs" 9L
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 "nfox.lowercasThith" 15L
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 "ovebro1234$%@wn" 14L
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 "This sentence has repeating characteras such as \"t\",comcomplcommpl\"I am a complex senh lots of punctuation!\" said the fox.exanotx \"h\", and \"s\". The quick brown foxasg." 27L
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 "JdmjjOJcRdx" 7L
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 "anoth\"i\".odistinct.!@wani\".nting" 15L
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 "another" 7L
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 "!.\"\u00a3$%^rQXXovebro1234$%?!@@!wnQxau&*()_+-={}[1234567890\",]|\\:;\"<>,.?/^~`" 52L
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 "comcompletreatedlmxplelxting" 14L
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 "dogegThis" 8L
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 "comcompletreatemdlxplelxting" 14L
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 "2chpion!\"araccterrcs,6o" 16L
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 "\"II" 2L
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 "\"t\"bro1234$%?!123?4$\"e\",%?!@@wn," 18L
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 "chsaloweraamcasefox.ureptingquicracters," 21L
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 "anno\"nh\"," 6L
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 "\"123bro1234$%?!123?4$\"e\",%?!@@wn\"," 17L
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 "ovebrdisitincto1234$%?!@wn" 21L
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 "g\"f" 3L
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 "acoOTAcPhmmplexs" 11L
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 "22ore\"hsenh\",pting2JdThe quick brown fox lazy dog. 12345678902x222" 38L
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 "\"e\"" 2L
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 "letters," 6L
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 "afBra" 4L
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 "The quick b9" 11L
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 "2ttt" 2L
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 "mix" 3L
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 "This is ancomtworownpplexothycters." 18L
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 "coxmmpplex" 7L
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 "distinThe" 7L
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 "\"Iubro1234$%?!123commpplex?w4$\"e\",%?!bro1234$%?!123?4$\"e\",%?!@@wn@@wnuchjumps" 27L
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 "cThis is ancomtworownpplexothycters.haras," 19L
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 "uThis" 5L
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 "This is a sentence wtheith repeating chahracters, suchcomcomplcexplexting\"." 21L
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 "mam" 2L
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 "txilaO" 6L
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 "ovebofpunebrruncjuemptreatedswithtuuation!\"ro1234$%?!@@!wn" 29L
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 "lletters" 5L
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 "contains" 7L
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 "22re\"hsing2JdThe" 12L
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 "fox.lowaercasThithubro1234$%?!123commpplex?4$\"e\",%?!bro123@wn@@wnuch" 30L
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 "\"n\".chrQXXQxau" 10L
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 "t enlsazycsters." 12L
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 "fsox.ThbThis senreepeatingtence has repea ting characters such as \"tam\", \"h\", and \"s\". The quick bruozy dog.faamox.lowercaserrunenlowercase" 28L
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 "This sentence contains a mix of uppercase and lowercharacter s should be treated as distinct." 21L
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 "uppecrcasee" 7L
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 "ovebro1comcompletreatedlxplelx!@wn" 18L
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 "\"comcomplexplex\"IIi\"." 10L
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 "b,\",%ro123$4$%?@!@wn" 16L
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 "disck brown fox jumps over the lazy dog. 1234567890ct." 37L
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 "iisss" 2L
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 "reepepeating" 8L
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 "ddogex222comtwombrownpplex" 15L
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 "anoth\"i\".dist\"comcomplexplex\"IIi\".t.!@wani\".ntin" 19L
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 "o222repcombinedeaticontainsngazzy" 17L
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 "omptreateddswithtuuation!\"ro1234$%?!@@!wn" 24L
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 "This is another sentenlazyct ersThith." 15L
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 "ddocomtmbrownpplexge22" 15L
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 "sentenciissseex" 7L
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 "dog.faamox.lowercaserrunenlowercase" 16L
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 "ThitTcharactersh,h" 9L
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 "docharadcterrss,go." 12L
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 "disitinuucht" 8L
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 "Then quick bro1234$%?!@wn fox jumps over the dog.lazydWesgo dog" 37L
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 "\"co,\",mcomplexplex\"IIi\"." 11L
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 "\"\"i\"i." 3L
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 "This is  a sentenece with repeating characters, such as \"srereepeatingea\", \"e\", and \"n\"." 18L
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 "suchcomcompexplexting\"." 16L
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 "@mx" 3L
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 "disictinuuchtcomcomplcommpl\"I" 13L
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 "\"Iubro1234$%?!123commpplex?4$\"e\",%?!bro1234$%?!123?4$\"e\",%?!chsaloweraamcaseracters,@@wn@@wnuch" 28L
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 "rQXXxuu" 4L
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 "accomtwombrownpplexomcomplanotx" 13L
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 "Then quick bro1234$%?!@wn afox jumps over the dog.lazydWesgo dog" 37L
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 "ovcomtwo1234$%?!@mcomtwo1234ownre\"h\",pting222pplexbrownre\"h\",pting222pplexebro1234$%?!@@@wn" 27L
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 "rQXxau" 5L
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 "ovebro1anotenlazycters.herg." 17L
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 "sencexplexting\".eatings" 13L
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 "This is anooverth\"i\"." 13L
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 "characomcomplexplextingcters," 16L
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 "1111" 1L
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 "$%^&*aA" 6L
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA" 1L
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 "\u0430\u0431\u0432\u0433\u0434\u0435\u0451\u0436\u0437\u0438\u0439\u043a\u043b\u043c\u043d\u043e\u043f\u0440\u0441\u0442\u0443\u0444\u0445\u0446\u0447\u0448\u0449\u044a\u044b\u044d\u044e\u044f" 32L
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 "aaaaa" 1L
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ" 26L
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 "\u0928\u092e\u0938\u094d\u0924\u0947" 6L
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 "\u3053\u3093\u306b\u3061\u306f" 5L
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 "The quick brown fox jucomplexmps over the lazy dog. 1234567890" 38L
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 "ocharactersvver" 9L
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 "\"I am a complex sentence, with lotsaid the fox." 20L
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 "sentence," 6L
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 "This is another sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The two sentences combined should return 26 distinct characters." 24L
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog." 30L
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 "returtn" 5L
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 "1This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@" 39L
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 "over" 4L
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 "1This sentence has repeating characters such as \"t\", \"hsentence\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@" 39L
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 "This sentence has repeating characters suchlots as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog." 30L
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 "jucomplexmps" 10L
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 "ocharactersvve" 9L
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over tehe rlazy dog." 30L
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 "pneocharactersvveumonoultramicroscopicsilicovolcanoconiosis" 15L
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 "The quick brown fs over the lazy dog. 1234567890" 34L
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 "This sentence has repeating characters such as \"t\", 26\"h\", and \"s\". The quick brown fox jumps over the lazy dog." 32L
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 "uuppercase" 7L
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 "The quick brown fox jucomplexmps over the  lazy d0" 27L
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 "\"I am a complex sentence, with lotsaid " 18L
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 "1This sentence has repeating characte ssuch as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@" 39L
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 "1This sentence has repeating characte ssuch \"Ias \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@" 39L
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 "suchlots" 7L
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 "This sentence has repeating characters suchuppercaselots as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog." 30L
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 "This is another sentence with repeating characteers, suc two sentences combined should return 26 distinct characters." 23L
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 "ocharactersr" 8L
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 "The quick brown fs over tocharactersrhe lazy dog. 1234567890" 34L
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 "teheas" 5L
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 "stetnce," 6L
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 "1234$%%?!@" 9L
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 "sttetnce," 6L
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 "1This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick \"I!@" 22L
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 "!\"\u00a3$%^&*()_+-={suchuppercaselots}[]|\\:;\"<>,.?/~`" 41L
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 "This sentence has repeating c\"Iasharacters suchlots as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog." 30L
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 "The qThis sentence has repeating characters such as \"t\", 26\"h\", and \"s\". The quick brown fox jumps over the lazy dog.uick brown fs over tocharactersrhe lazy dog. 1234567890" 40L
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 "pu!!\"" 4L
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 "jucompplexmpjs" 10L
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 "brown" 5L
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 "This is another sentence with repeating charactiers, such as 1234$%?!@\"t\", \"h\", and \"i\". The two sentences combined should return 26 distinct characters." 32L
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 "This is another se26\"h\",nt6ence with repeating characteers, suc two sentences combined should return 26 distinct characters." 24L
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 "This is a sentence with repeating characters, such as \"s.\", \"e\", and \"n\"." 18L
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 "This sentence has repeating characters suchlots as \"t\", \"h\", asaidnd \"s\". The quick brown fox jumps over the rlazy dog." 30L
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 "1This sentence has respeating characters such as \"t\", \"h\", and \"s\". The quick \"I!@" 22L
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 "ssuch" 4L
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 "1234$%%?!!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`@" 35L
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 "1234$%%?!3@" 9L
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 "lase" 4L
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy ." 30L
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 "This sentence has repeating characters such as \"t\", 26\"h\", and \"rs\". The quick brown fox jumps over the lazy dog." 32L
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 "fs" 2L
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 "pneumonoultramiicroscopicsilicovolcanoconiosis" 14L
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 "octeheasharactersvver" 9L
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 "This sentence contains a mix of uppercThis sentence has repeating characters suchuppercaselots as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.ase and lowercase letters, but all characters should be treated as distinct." 30L
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 "!\"\u00a3$%^&*()_+-={squickuchuppercaselots}[]|\\:;\"<>,.?/~`" 44L
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 "This is another sentence with repeating characteers, suc two sentences combined should return 26 distinct foxcharacters." 25L
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 "This is twoanother sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The two sentences bined should return 26 distinct characters." 23L
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 "octeheasharvver" 9L
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 "1This sentstetnce,ence has respeating characters such as \"t\", \"h\", and \"s\". The quick \"I!@" 22L
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 "t\"h\",eheas" 7L
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 "\"I am a complex sentence, with lots of punctuatsion!\" said the fox." 22L
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 "This sentence has repeating c\"Iasharacters suchlots as \"t\", \"h\", and \"s\". Th1This sentence has repeating characte ssuch as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@e quick brown fox jumps over the rlazy dog." 39L
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 "The quick brown fox jucomplexmps overThis sentence has repeating chcaracters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy . the  lazy d0" 31L
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 "sttocteheasharactersvveretnce," 11L
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 "punctuation!\"" 10L
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 "should" 6L
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 "lotsaid" 7L
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 "!\"\u00a3$%^&*()_+-={squickuchuppercaselots}[]|]\\:;\"<>,.?/~`" 44L
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 "tehheas" 5L
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 "The quick brown fox jucomplexmps ovocharactersvverer the  lazy d0" 27L
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 "\"I am a complex sentence, mwith lotsaid the fox." 20L
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 "This sentence has repeating c\"Iasharacters suchlots as \"t\", \"sttetnce,h\", and \"s\". Th1This sentence has repeating characte ssuch as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@e quick brown fox jumps over the rlazy dog." 39L
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 "las\"IIe" 6L
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 ",sttetnce," 6L
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 "\"\"I" 2L
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 "\"sttetnce,h\"," 8L
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 "oThis sentence has repeteheasg.cteheasharvver" 15L
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 "This is another sentence with repeating charactiers, such as 1234$%?!@\"t\", \"h\", and \"i\". The two sentences combined should return 26 distinct c haracters." 32L
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 "This is another sentence with repeating characters, such as \"te\", \"h\", and \"i\". The two sentences combined should return 26 distinct characters." 24L
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 "the" 3L
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quiclowercasever the rlazy dog." 24L
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 "This sentence contains a mix of uppercase and lowercase letters, but all characnters should be treated as distinct." 22L
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 "This sentence has repeatlowercaseumps over the lazy dog." 22L
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 "1234$%%?!$!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`@" 35L
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the \"t\",rlazy ." 30L
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 "Th1This" 5L
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 "lotd" 4L
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 "brownn" 5L
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 "repeatlowercaseumps" 12L
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 "The quick brown fox jumps over the lasttetnce,zy dog" 28L
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 "\"I am a complex Thissentence, with lotsaid " 18L
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 "suchuppercaselots" 11L
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 "lotrneturtnd" 8L
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 "laocharactersvvezy" 12L
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 "haracters.mix" 11L
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 "laoc\"IIharactersvvese26\"h\",nt6encezy" 18L
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 "charactThisersfs" 9L
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 "1234$%?!@\"t\"," 12L
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 "\"\"\"Ichcaracters" 9L
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 "This sentence has repeating c\"Iasharacters suchlots as \"t\", \"sttetnce,h\", and \"s\". Th1This sentence has repeating cha!@e quick brown fox jumps over the rlazy dog." 33L
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 "t\"h\",e\"\"\"Ichcaractersas" 10L
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 "This is another sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The two t\"h\",e\"\"\"Ichcaractersassentences combined should return 26 distinct characters." 24L
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 "punbrownnon!\"" 9L
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 "oc1This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick \"I!@haractersr" 23L
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 "1234$%%?!!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`\"I am a complex sentence, with lots of punctuatsion!\" said the fox." 52L
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the lazy dog.This is twoanoither sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The two sentences bined should return 26 distinct characters." 32L
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 "This sentence has repeating ci\"Iasharacters suchlots as \"t\", \"sttetnce,h\", and \"s\". Th1This sentence has repeating cha!@e quick brown fox jumps over the rlazy dog." 33L
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 "\"st\"tetnce,h\"," 8L
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 "ocharactcersr" 8L
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 "This sentence has repeating c\"Iasharacters suchlots as \"t\", \"h\", and \"s\". Th1This sentence has repeating characte ssuch as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@e quick brown fox jumps over thThis sentence has repeatlowercaseumps over the lazy dog.e rlazy dog." 39L
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 "laoc\"IIhmixaractersvvese26\"h\",nt6encezy" 20L
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 "\"I!@" 4L
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 "\"I am a complex senttuatsion!\" said the fox." 20L
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 "This is anothdistincter sentence with repeating charactiers, such as 1234$%?!@\"t\", \"h\", and \"i\". The two sentences combined should return 26 distinct characters." 32L
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 "!\"\u00a3$%^&*()_+oc1This-={squickuchuppercts}[]|\\:;\"<>,.?/~`" 43L
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 "\"I am a complex sentence, mwith lotsaid the ffox." 20L
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 "suchuppercaspelots" 11L
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 "This sentence has repeatinrg characters such as \"t\", 26\"h\", and \"s\". The quick brow lazy dog." 27L
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 "ssucsh" 4L
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 "oThis" 5L
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 "!\"\u00a3$%^&*()_+-={squiThis sentence has repeating c\"Iasharacters suchlots as \"t\", \"h\", and \"s\". Th1This sentence has repeating characte ssuch as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@e quick brown fox jumps over thThis sentence has repeatlowercaseumps over the lazy dog.e rlazy dog.ckuchuppercaselots}[]|]\\:;\"<>,.?/~`" 62L
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 "1234$%%?!!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`\"I" 35L
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 "ci\"Iasharacters" 9L
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 ",strespeatingetnce," 11L
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 "FDJcjR" 5L
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 "The quick brown fox jucothe lazy dog. 1234567890" 34L
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 "\"charactiers,I am a complex sentence, with lots of punctuation!\" said the fox." 23L
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 "\"sttetnceThis is another sentence with repeating characteers, suc two sentences combined should return 26 distinct foxcharacters.,h\"," 26L
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 "This sentence has repeating c\"Iasharacters suchlots as \"t\", \"h\", and \"s\". Th1This sentence has repeating characte is@e quick brown fox jumps over the rlazy dog." 32L
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 "suc\"!I!@hlots" 11L
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 "\"" 1L
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 "doge" 4L
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 "\"\"\"Ichc!\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`aracters" 38L
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 "\"I am a complex Thissentence,  with lotsaid " 18L
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 "lasesaid" 6L
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 "vQ" 2L
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 "toThis sentence has repeteheasg.cteheasharvver" 15L
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 "dasaidndog" 7L
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 "toThis sentence haThis sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the lazy dog.This is twoanoither sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The two sentences bined should return 26 distinct characters.s repeteheasg.cteheasharvver" 32L
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 "doge,sttetnce,," 9L
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 "This is another sentence with repeating characters, such as \"te\", \"h\", and \"i\". The two sttocteheasharactersvveretnce,sentences combined should return 26 distinct characters." 25L
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 "haThis" 5L
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 "The quick brown fox jumps over the lasttetnce,zy dogmix" 28L
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 "suchuppercasspelots" 11L
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 "las" 3L
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 "uupperucase" 7L
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 "brownThe quick brown fox jumps over the lasttetnce,zy dogn" 28L
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 "d0" 2L
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 "This sentence contaof uppercase and lowercase letters, but all characters should be trearted as dogedistinct." 21L
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 "This sentence has repeatinrg char1This sentence has repeating characte ssuch \"Ias \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@quick brow lazy dog." 39L
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 "haThisstetnce," 9L
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 "p\"u!!\"" 4L
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 "haracters." 8L
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 "This sentence contains a mix of uppercase and lowercase letters, but all characters  treated as distinct." 22L
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 "characters.s" 8L
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 "liasesaid" 6L
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 "p\"u\"!!\"" 4L
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 "1oThis234$%?!@\"t\"," 16L
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 "ssuch1234$%%?!$!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`@" 39L
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 "t\"h\",e\"\"\"IchcaractersassentencesThis" 11L
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 "jucompplexmps" 10L
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 "!\"\u00a3$%^&*()_+-={squickuchuppercaselohts}[]|]\\:;\"<>,.?/~`" 44L
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 "Thi\"Iass sentence has repeatlowercaseumps ovier the lazy dog." 23L
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 "0d0" 2L
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 "ocharactcersrrlazy" 11L
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 "This sentence has repeating characters sThis is another sentence with repeating charactiers, such as 1234$%?!@\"t\", \"h\", and \"i\". The two sentences combined should return 26 distinct c haracters.ch as \"t\", \"h\", and \"s\". The quick brown fox jumps over tehe rlazy dog." 40L
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 "\"s.\"," 4L
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 "Thee og. 1234567890" 17L
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 "\"s\".This is another sentence with repeating charactiers, such as 1234$%?!@\"t\", \"h\", and \"i\". The two sentences combined should return 26 distinct c haracters." 32L
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 "This is anothdistincter sentence with repeating charactiers, such as 1234$%?!@\"t\", \"h\", .and \"i\". The two sentences combined should return 26 distinct characters." 32L
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 "charactThiseThis is another sentence with repeating characters, such as \"te\", \"h\", and \"i\". The two sentences combined should return 26 distinct characters.rsfs" 25L
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 "\"Ias" 4L
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 "rlazyeturn" 9L
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 "\"s..\"," 4L
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 "This sentence has repeating characters such as \"t\", \"h\", \"and \"s\". The quick brown fox jumps over the lazy dog." 30L
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 "sentencesall" 7L
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 "\"charactiers,I am a uupperucaseon!\" said the fox." 21L
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 "respeating" 9L
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 "oThiTs" 5L
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 "The qu 1234567890" 16L
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 "octeheashrarvver" 9L
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 "This sentence has repeating c\"Iasharacters suchlots as \"t\", \"h\", and \"s\". Th1This sentence has repeating characte is@e quick brown fox j rlazy dog." 30L
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 "oc1This" 7L
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 "This sentence has repcontainseating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the \"t\",rlazy ." 30L
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 "ocharactce1oThis234$%?!@\"t\",rsrrlazy0d0" 25L
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 "dog.ckuchuppercaselots}[]|]\\:;\"<>,.?/~`" 30L
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 "anotheThis sentence has repeating characters suchlots as \"t\", \"h\", asaidnd \"s\". The quick brown fox jumps over the rlazy dog.r" 30L
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 "haracters.ch" 8L
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 "laocharactesvvezy" 12L
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 "\"Iaas" 4L
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 "The quick brown fox jucomplexmps overThis sentence havs repeating chcaracters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy . the  lazy d0" 31L
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 "The quick brown fs over the lazy dog. 1234567890This sentence has repeating characters suchlots as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog." 40L
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 "Thee og. 41234567890" 17L
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 "ocharaactersvve" 9L
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 "Th1Ths" 4L
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 "alll" 2L
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 "sttee," 4L
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 "stnetnce," 6L
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 "ffox." 4L
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 "t\"h\",e\"\"\"Ichcaractersassentences" 11L
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 "This sentence has repeating characters suchlots as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazyog." 30L
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 "!\"\u00a3$%^&*()_+-={squiThis sentence has repeating c\"Iasharacters suchlots as \"t\", \"h\", and \"s\". Th1This sentence has repeating characte ssuch as \"t\", \"h\", and \"s\". The quick brown foshouldx jumps over the rlazy dog.234$%?!@e quick brown fox jumps over thThis sentence has repeatlowercaseumps over the lazy dog.e rlazy dog.ckuchuppercaselots}[]|]\\:;\"<>,.?/~`" 62L
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 "rownn" 4L
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 "sttocte\"heasharactersvveretncet," 12L
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 "This is another se26\"h\",nt6ence with repeating characse26\"h\",nt6encetences combined should return 26 distinct characters." 24L
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 "ocharacersvver" 8L
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 "1234$%%%?!3@" 9L
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 "is@e" 4L
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 "ocactersr" 7L
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 "rlazyetuurn" 9L
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 "pu!p!foxcharacters.\"" 15L
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 "\"ee\"" 2L
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 "ocharactcersrrlaz1This sentstetnce,ence has respeating characters such as \"t\", \"h\", and \"s\". The quick \"I!@" 25L
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 "Th1Thi1s" 5L
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 "This is another se26\"h\",nt6ence with repeating characse26\"h\",nt6encetences combined should retusentencern 26 distinct characters." 24L
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 "1Thi1s" 5L
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 "\"I am a complex sentence, with lo tsaid " 18L
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 "\"s..,\"," 4L
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 "a1This sentstetnce,ence has respeating characters such as \"t\", \"h\", and \"s\". The quick \"I!@" 22L
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 "\"charactiers,I" 10L
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 "Thisci\"Iasharacters sentence has repeating c\"Iasharacters suchlots as \"t\", \"h\", and \"s\". Th1This sentence has repeating characte ssuch as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@e quick brown fox jumps over thThis sentence has repeatlowercaseumps over the lazy dog.e rlazy dog." 39L
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 "laochThis sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over tehe rlazy dog.aractersvvezy" 30L
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 "1This sentence has repeating charters such as \"t\", \"h\", and \"s\". The quick \"I!@" 22L
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 "octeheasharacThistersvver" 10L
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 "octeheasharacterchcaracterssvver" 9L
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 "1This" 5L
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy." 30L
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 "1234$%%?!!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,?/~`\"I" 34L
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 "1234$%%?!!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/This is another sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The two t\"h\",e\"\"\"Ichcaractersassentences combined should return 26 distinct characters.~`@" 55L
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 "This ies another sentence with repeating characteers, suc two sentences combined should return 26 distinct foxcharacters." 25L
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 "122394567890" 10L
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 "This is twoanother sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The twoThe quick brown fox jumps over the lasttetnce,zy dog sentences bined should return 26 distinct characters." 32L
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 "\"charactiaers,I am a uupperucaseon!\" said the fox." 21L
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 "laochThis senetence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over tehe rlazy dog.aractersvvezy" 30L
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 "\"This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the \"t\",rlazy .Iaas" 30L
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 "This sentence has repeating characters such as \"t\", \"h\", and \"s\". Th!\"\u00a3$%^&*()_+-={suchuppercaselots}[]|\\:;\"<>,.?/~`quick brown fox jumps over the rlazy." 57L
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 "This is another sentence with repeating characters, such as \"te\", \"h\", and \"i\". The two sttocteheasharactersvveretnce,sces combined should return 26 distinct characters." 25L
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 "The quick brown fox jumps over the lasttetnce,suchzy dogmix" 28L
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 "1234$charactThisersfs%%?!$!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`@" 44L
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 "\"This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox \"jumps over the \"t\",rlazy .Iaas" 30L
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 "26\"h\"," 5L
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 "p\"u!!\"laocharactesvvezy" 16L
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 "octeThis sentence contains a mix of uppercase and lowercase letters, but all characnters should be treated as distinct.heasharactersvver" 23L
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 "retrtn" 4L
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 "This is anothdistinctercharacters.rsfs sentence with repeating charactiers, such as 1234$%?!@\"t\", \"h\", .and \"i\". The two sentences combined should return 26 distinct characters." 33L
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 "\"In am a complex sentence, with lotsaid the fox." 20L
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 "ci\"Iasharaacters" 9L
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 "t\"h\",e\"\"\"Ichcaractersassentencesog.This" 14L
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 "dThis is another sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The two t\"h\",e\"\"\"Ichcaractersassentences combined should return 26 distinct characters.og" 24L
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 "!\"\u00a3$%^&*()_+-c={squickuchuppercaselots}[]|]\\:;\"<>,This ies another sentence with repeating characteers, suc two sentences combined should return 26 distinct foxcharacters..?/~`" 55L
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 "The brownnzy dog. 1234567890" 24L
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 "This is another sentence bined should return 26 distinct characters." 18L
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 "\"In am a complex sentence, waith lotsaid the fox." 20L
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 "1Thi1" 4L
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quiclowercever the rlazy dog." 24L
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 "The" 3L
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 "ste" 3L
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 "distinct.heasharactersvver" 12L
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 "p\"u!!\"laocharThis is anothdistincter sentence with repeating charactiers, such as 1234$%?!@\"t\", \"h\", .and \"i\". The two sentences combined should return 26 distinct characters.actesvvezy" 35L
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 "is@ee" 4L
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 "dogtrearted" 7L
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 "EQJmbBXT" 7L
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 "tehe" 3L
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 "\"t\",rlazy" 8L
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 ",sufoxcharacters.,h\",chuppercaspelots" 16L
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 "foshoulThis is another sentence with repeating characters, such as \"te\", \"h\", and \"i\". The two sttocteheasharactersvveretnce,sces combined should return 26 distinct characters.dxocharactcersr" 27L
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 "retetn" 4L
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 "punctuatsioncharacters.!\"" 15L
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 "dog.uick" 8L
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 "ssuchh" 4L
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 "aThee og. 1234567890llll" 19L
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 "characteers," 8L
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 "dotehheasg.ckuchuppercaselots}[]|]\\:;\"<>,.?/~`" 30L
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 "tocharacters.rsfss" 10L
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 "pneocharactersvveumonoultramicroscopicsilicovolcanocs" 15L
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 "lastztetnce,zy" 10L
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 ".\"s..,\"\"," 4L
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 "122394567be890" 12L
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 "The qu 1234567890." 17L
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 "uuupperucase" 7L
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 "t\"hracoters.og\",e\"\"\"Ichcaractersas" 13L
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 "retetnliasesaid" 9L
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 "\"s" 2L
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 "twoaThe quick brown fox jumps over the lasttetnce,suchzy dogmixnoither" 28L
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 "\"In am  a complex sentence, waith lotsaid the fox." 20L
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 "aThe1e og. 1234567890laochThis sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over tehe rlazy dog.aractersvvezyllll" 40L
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 "jucomplex!\"\u00a3$%^&*()_+-={squickuchuppercaselohts}This is another sentence with repeating characteers, suc two sentences combined should return 26 distinct foxcharacters.[]|]\\:;\"<>,.?/~`mps" 56L
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 "anotheThis sentence has repeating characters suchlots as \"t\", \"h\", asaidnd \"s\"anotheThis sentence has repeating characters suchlots as \"t\", \"h\", asaidnd \"s\". The quick brown fox jumps over the rlazy dog.r. The quick brown fox jumps over the rlazy dog.r" 30L
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 "p\"u!!\"haracters.chlaochara1234$%%?!!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/This is another sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The two t\"hnces combined should return 26 distinct characters.~`@zy" 57L
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 "!\"\u00a3$%^&*()_+-={}p\"u!!\"[]|\\:;\"<>,.?/~`" 32L
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 "The quick brown fox juco7890" 21L
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 "p\"u!!\"haracters.chlaochara121234$%%?!$!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`@\", \"h\", and \"i\". The two t\"hnces combined should return 26 distinct characters.~`@zy" 56L
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 "senntencesa" 6L
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 "repeteheasg.cteheasharvver" 11L
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 "doge,stotetnce,," 9L
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 "al1iThi1l" 6L
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 "octeheashrarvverdog.lastztetnce,zye" 17L
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 "charactThiseThis is another sentence with repeating characters, such as \"te\", \"h\", and \"i\". The two sentences combined should return 26 distinct characcters.rsfs" 25L
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 "lasttetnce,zy" 10L
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 "This is a sentence with repeating characters, such as \"s.\", \"e\", atnd \"n\"." 18L
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 "pneocharactersvveumonoultramicroscopicsilrepcontainseatingicovolcanocs" 16L
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 "122394567be8The quick brown fox juco789090" 27L
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 "122394trearted90" 11L
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 "!\"\u00a3$%^&*()_+oc1This-={squ1234$charactThisersfs%%?!$!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`@ickuchuppercts}[]|\\:;\"<>,.?/~`" 49L
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 "Thisdistinct. sentence has repeatlowercaseumps over the lazy dog." 22L
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 "This sentence has repeating characters suchlots as \"t\", \"h\", anhd \"s\". The quick brown fox jumps over the rlazy dog." 30L
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 "Thpis sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps ovechar1Thisr the rlazy ." 31L
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 "conjumpstaof" 11L
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 "Thpis sentence has repeating characters such as \"t\", \"h\", and \"s\". The t\"hracoters.og\",e\"\"\"Ichcaractersasechar1Thisr anothdistinctercharacters.rsfsthe rlazy ." 23L
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 "suchs" 4L
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 "\"\"\"This is anothdistinctercharacters.rsfs sentence with repeating charactiers, such as 1234$%?!@\"t\", \"h\", .and \"i\". The two sentences combined should return 26 distinct characters.Ichc!\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`aracters" 56L
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 "jucomplex!\"\u00a3$%^&*()_+-={squickuchuppercaselohts}This is another sentence with repeating characteers, suc two sentences combined should returnm 26 distinct foxchara\\:;\"<>,.?/~`mps" 53L
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 "chcaracters" 7L
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 "\"s\"\"." 3L
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 "laThis sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy.sesaid" 30L
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 "punctuatsionchara\"cta\"" 12L
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 "characters..s" 8L
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 "ocharactervQr" 9L
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 "dotrearted" 6L
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 "twoThe" 5L
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 ",sttetcnce," 6L
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 "charactTrhiserslofs" 11L
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 "anotheThis sentence has repeating characters suchlots as \"t\", \"h\", asaidnd \"s\". The quick brown fox jumps over the rlazy do.r" 30L
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 "ojucomplexmpsc1This" 14L
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 "This setwoaThech as \"t\", \"h\", \"and \"s\". The quick brown fox jumps overthe the lazy dog." 30L
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 "This is another sentence binequickturn .\"s..,\"\",26 distinct characters." 21L
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 "This sentence has repeating characters suchlots as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog" 30L
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 "jucompp" 6L
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 "1234$%%?!!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`\"I am a comt\"h\",e\"\"\"Ichcaractersassentences said the fox." 49L
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 "ihaThis" 5L
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 "rlazy." 6L
    printfn "ok 949 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 950 "1This sentenc\", and \"s\". The quick \"I!@" 19L
    printfn "ok 950 HEP_OK_TOKEN"
    check 951 "repet\"sttetnceThisasharvver" 12L
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 "!\"\u00a3$%^&*()_+-={squickuchuppercaselshouldots}[]|]\\:;\"<>,.?/~`" 45L
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 "26\"\"h\"," 5L
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 "punctuatscionchara\"cta\"" 12L
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 "!\"\u00a3$%^&*()_+-={squickuchuppercaselshouldots}[]|]\\:;\"</~`" 41L
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 "charactThiseThis is another sentence with repeatingpunctuatsioncharacters.!\"ters, such as \"te\", \"h\", and \"i\". The two sentences combined should return 26 distinct characcters.rsfs" 26L
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 "ovioevr" 5L
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 "oschararctersvver" 9L
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 "\"s\"." 3L
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 "1This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick \"aI!@" 22L
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 "se" 2L
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 "characteerse," 8L
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 "foxcharacters." 11L
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 "do.r" 4L
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 "\"I afoshouldxm a complex sentence, with lots of punctuatsison!\" said the fox." 22L
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 "\"\"s\"is\"\"." 4L
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 "r\"epeatingpunctuatsioncharacters.!\"ters," 17L
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 "doge,tsttetnce,," 9L
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 "twoanoither" 9L
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 "This is twoanother sentence with repeating characteers, such as \"t\", \"h\", aocharactervQrnd \"i\". The two sentences bined should return 26 dibutstinct characters." 25L
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 "\"sanother\"\"." 10L
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 "1234$%%?!!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`\"I am a comt\"h\",e\"\"\"Ichcaracterces said the x." 47L
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 "Thisdistinct." 8L
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 "The quick bro\"hsentence\",wn fox jumps over the lasttetnce,zy tdogmix" 29L
    printfn "ok 974 HEP_OK_TOKEN"
    check 975 "!\"\u00a3$%^&*()_+oc1This-={squ1234$charactThisersfs%%?!$!;\"\u00a3{$%^&*()_+-={}[]|\\:;\"<>,.?/~`@ickuchuppercts}[]|\\:;\"<>,.?/~`" 49L
    printfn "ok 975 HEP_OK_TOKEN"
    check 976 "sentstetnce,ence" 6L
    printfn "ok 976 HEP_OK_TOKEN"
    check 977 "!\"\u00a3$%^&*()_+-={squiThis sentence has repeating c\"Iasharacters suchlots as \"t\", \"h\", ande \"s\". Th1This sentence has repeating characte ssuch as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@e quick brown fox jumps over thThis sentence has repeatlowercaseumps over the lazy dog.e rlazy dog.ckuchuppercaselots}[]|]\\:;\"<>,.?/~`" 62L
    printfn "ok 977 HEP_OK_TOKEN"
    check 978 "Thisdistinct.oc1This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick \"I!@haractersr" 23L
    printfn "ok 978 HEP_OK_TOKEN"
    check 979 "binequickturn" 10L
    printfn "ok 979 HEP_OK_TOKEN"
    check 980 "sttocteheasharactersvveretnce,sces" 11L
    printfn "ok 980 HEP_OK_TOKEN"
    check 981 "This sentence has repeating characters such as \"t\", \"h\", aand \"s\". Th!\"\u00a3$%^&*()_\"aI!@+-={suchuppercaselots}[]|\\:;\"<>,.?/~`quick brown fox jumps over the rlazy." 58L
    printfn "ok 981 HEP_OK_TOKEN"
    check 982 "This is anothdistinctercharacters.rsfs sentence with renpeating charactiers, such as 1234$%?!@\"t\", \"h\", .and \"i\". The two sentences combined should return 26 distinct characters." 33L
    printfn "ok 982 HEP_OK_TOKEN"
    check 983 "dog.This" 8L
    printfn "ok 983 HEP_OK_TOKEN"
    check 984 "charters" 7L
    printfn "ok 984 HEP_OK_TOKEN"
    check 985 "This sentence has repeating c\"Iashcharactearacters suchlots as \"t\", \"h\", and \"s\". Th1This sentence has repeating characte is@e quick brown fox jumps over the rlazy dog." 32L
    printfn "ok 985 HEP_OK_TOKEN"
    check 986 "jucomThis sentence has repeating characters such as \"t\", 26\"h\", and \"s\". The quick brown fox jumps over the lazy dog.pplexmps" 32L
    printfn "ok 986 HEP_OK_TOKEN"
    check 987 "haracrenpeatingters.ch" 12L
    printfn "ok 987 HEP_OK_TOKEN"
    check 988 "esttee," 4L
    printfn "ok 988 HEP_OK_TOKEN"
    check 989 "This sentence has\"s repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy." 30L
    printfn "ok 989 HEP_OK_TOKEN"
    check 990 "\"\"s" 2L
    printfn "ok 990 HEP_OK_TOKEN"
    check 991 "two" 3L
    printfn "ok 991 HEP_OK_TOKEN"
    check 992 "hasucracters." 9L
    printfn "ok 992 HEP_OK_TOKEN"
    check 993 "sentsteisne" 5L
    printfn "ok 993 HEP_OK_TOKEN"
    check 994 "\"\"charactiers,I am a complex sentence, with lots of punctuation!\" said the fox.I" 23L
    printfn "ok 994 HEP_OK_TOKEN"
    check 995 "foshoulThis is another sentence with repeating characters, such as \"te\", \"h\", and \"i\".doge,tsttetnce,, The two sttocteheasharactersvveretnce,sces combined should return 26 distinct characters.dxocharactcersr" 27L
    printfn "ok 995 HEP_OK_TOKEN"
    check 996 "afoshouldxm" 10L
    printfn "ok 996 HEP_OK_TOKEN"
    check 997 "ocharactce1oThis234$%?!@\"t\",rsrr\"lazy0d0" 25L
    printfn "ok 997 HEP_OK_TOKEN"
    check 998 "\"e\"\"" 2L
    printfn "ok 998 HEP_OK_TOKEN"
    check 999 "This sThis sentence has repeatlowercaseumps over the lazy dog.entence has repeating characters suchlots as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog." 30L
    printfn "ok 999 HEP_OK_TOKEN"
    ()

let chunk0020 () =
    check 1000 "st1234$%%?!$!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`@netnce," 40L
    printfn "ok 1000 HEP_OK_TOKEN"
    check 1001 "\"In am  a compelex sente1This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick \"I!@nce, waith lotsaid the fox." 28L
    printfn "ok 1001 HEP_OK_TOKEN"
    check 1002 ".and" 4L
    printfn "ok 1002 HEP_OK_TOKEN"
    check 1003 "p\"u!!\"haracters.chlaochara1234$%%?!!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/This is another sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The two t\"hnces combined sharacters.chhould return 26 distinct characters.~`@zy" 57L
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
