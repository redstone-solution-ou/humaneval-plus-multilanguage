module Test

open System
open Solution

let check (c: int) (n: int64) (expected: int64 list) : unit =
    let result = factorize n
    if result <> expected then
        failwithf "case %d: factorize %d returned %A, expected %A" c n result expected

let chunk0000 () =
    check 0 (2L) [2L]
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 (4L) [2L; 2L]
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 (8L) [2L; 2L; 2L]
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 (57L) [3L; 19L]
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 (3249L) [3L; 3L; 19L; 19L]
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 (185193L) [3L; 3L; 3L; 19L; 19L; 19L]
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 (20577L) [3L; 19L; 19L; 19L]
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 (18L) [2L; 3L; 3L]
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 (10L) [2L; 5L]
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 (15L) [3L; 5L]
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 (28L) [2L; 2L; 7L]
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 (1024L) [2L; 2L; 2L; 2L; 2L; 2L; 2L; 2L; 2L; 2L]
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 (131L) [131L]
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 (33L) [3L; 11L]
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 (1000L) [2L; 2L; 2L; 5L; 5L; 5L]
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 (100L) [2L; 2L; 5L; 5L]
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 (123456789L) [3L; 3L; 3607L; 3803L]
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 (987654321L) [3L; 3L; 17L; 17L; 379721L]
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 (1025L) [5L; 5L; 41L]
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 (11L) [11L]
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 (1026L) [2L; 3L; 3L; 3L; 19L]
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 (29L) [29L]
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 (1027L) [13L; 79L]
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 (14L) [2L; 7L]
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 (34L) [2L; 17L]
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 (13L) [13L]
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 (99L) [3L; 3L; 11L]
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 (132L) [2L; 2L; 3L; 11L]
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 (123456790L) [2L; 5L; 37L; 333667L]
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 (1023L) [3L; 11L; 31L]
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 (123456788L) [2L; 2L; 7L; 13L; 17L; 71L; 281L]
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 (32L) [2L; 2L; 2L; 2L; 2L]
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 (31L) [31L]
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 (1022L) [2L; 7L; 73L]
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 (987654320L) [2L; 2L; 2L; 2L; 5L; 37L; 333667L]
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 (123456791L) [123456791L]
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 (1028L) [2L; 2L; 257L]
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 (123456787L) [31L; 31L; 128467L]
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 (123456792L) [2L; 2L; 2L; 3L; 59L; 87187L]
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 (27L) [3L; 3L; 3L]
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 (39L) [3L; 13L]
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 (12L) [2L; 2L; 3L]
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 (30L) [2L; 3L; 5L]
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 (2147483647L) [2147483647L]
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 (1207943L) [11L; 11L; 67L; 149L]
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 (112234369L) [13L; 8633413L]
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 (999983L) [999983L]
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 (1003001001L) [3L; 31L; 10784957L]
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 (43121192843L) [26731L; 1613153L]
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 (1073741789L) [1073741789L]
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 (9999999967L) [9999999967L]
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 (1003001000L) [2L; 2L; 2L; 5L; 5L; 5L; 1003001L]
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 (112234370L) [2L; 5L; 11223437L]
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 (56L) [2L; 2L; 2L; 7L]
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 (9999999966L) [2L; 3L; 11L; 457L; 331543L]
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 (2147483646L) [2L; 3L; 3L; 7L; 11L; 31L; 151L; 331L]
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 (1003000999L) [7L; 11L; 13L; 41L; 24439L]
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 (1207942L) [2L; 41L; 14731L]
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 (999984L) [2L; 2L; 2L; 2L; 3L; 83L; 251L]
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 (79L) [79L]
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 (80L) [2L; 2L; 2L; 2L; 5L]
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 (1003001002L) [2L; 181L; 631L; 4391L]
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 (78L) [2L; 3L; 13L]
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 (77L) [7L; 11L]
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 (112234368L) [2L; 2L; 2L; 2L; 2L; 2L; 2L; 3L; 19L; 15383L]
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 (9999999965L) [5L; 29L; 1327L; 51971L]
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 (83L) [83L]
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 (76L) [2L; 2L; 19L]
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 (75L) [3L; 5L; 5L]
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 (112234367L) [7L; 16033481L]
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 (52L) [2L; 2L; 13L]
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 (112234371L) [3L; 37411457L]
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 (2147483645L) [5L; 19L; 22605091L]
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 (53L) [53L]
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 (9999999964L) [2L; 2L; 17L; 17L; 31L; 173L; 1613L]
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 (112234372L) [2L; 2L; 28058593L]
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 (1003001004L) [2L; 2L; 3L; 3L; 27861139L]
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 (101L) [101L]
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 (6L) [2L; 3L]
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 (1003001005L) [5L; 200600201L]
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 (1073741788L) [2L; 2L; 7L; 2341L; 16381L]
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 (67L) [67L]
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 (123456786L) [2L; 3L; 20576131L]
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 (1003001003L) [17L; 59L; 101L; 9901L]
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 (47L) [47L]
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 (58L) [2L; 29L]
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 (26L) [2L; 13L]
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 (51L) [3L; 17L]
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 (55L) [5L; 11L]
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 (38L) [2L; 19L]
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 (37L) [37L]
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 (17L) [17L]
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 (125L) [5L; 5L; 5L]
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 (7919L) [7919L]
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 (987654322L) [2L; 701L; 704461L]
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 (43121192841L) [3L; 3L; 131L; 1237L; 29567L]
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 (43121192844L) [2L; 2L; 3L; 3593432737L]
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 (987654323L) [987654323L]
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 (43121192842L) [2L; 7L; 13L; 5717L; 41443L]
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 (123456785L) [5L; 24691357L]
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 (112234366L) [2L; 56117183L]
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 (999982L) [2L; 79L; 6329L]
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 (112234365L) [3L; 3L; 5L; 23L; 108439L]
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 (43121192845L) [5L; 8624238569L]
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 (2147483644L) [2L; 2L; 233L; 1103L; 2089L]
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 (1207944L) [2L; 2L; 2L; 3L; 3L; 19L; 883L]
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 (1073741790L) [2L; 3L; 5L; 11L; 47L; 107L; 647L]
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 (1073741791L) [29L; 97L; 381707L]
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 (9999999969L) [3L; 3333333323L]
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 (2147483643L) [3L; 715827881L]
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 (1207945L) [5L; 241589L]
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 (43121192840L) [2L; 2L; 2L; 5L; 11L; 98002711L]
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 (1207946L) [2L; 31L; 19483L]
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 (1003000998L) [2L; 3L; 167L; 1000999L]
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 (43121192839L) [239L; 180423401L]
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 (112234364L) [2L; 2L; 11L; 643L; 3967L]
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 (9999999968L) [2L; 2L; 2L; 2L; 2L; 7L; 7L; 6377551L]
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 (987654324L) [2L; 2L; 3L; 443L; 185789L]
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 (1207947L) [3L; 13L; 47L; 659L]
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 (999980L) [2L; 2L; 5L; 49999L]
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 (999979L) [999979L]
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 (999981L) [3L; 3L; 111109L]
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 (43121192838L) [2L; 3L; 7186865473L]
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 (987654319L) [987654319L]
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 (999985L) [5L; 7L; 28571L]
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 (2147483642L) [2L; 23L; 46684427L]
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 (2147483641L) [2699L; 795659L]
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 (46L) [2L; 23L]
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 (43121192837L) [769L; 2383L; 23531L]
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 (999987L) [3L; 257L; 1297L]
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 (987654325L) [5L; 5L; 7L; 337L; 16747L]
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 (1003000997L) [23L; 317L; 137567L]
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 (987654326L) [2L; 131L; 3769673L]
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 (1207948L) [2L; 2L; 7L; 7L; 6163L]
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 (999986L) [2L; 13L; 38461L]
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 (987654327L) [3L; 11L; 31L; 163L; 5923L]
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 (50L) [2L; 5L; 5L]
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 (999978L) [2L; 3L; 7L; 29L; 821L]
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 (999988L) [2L; 2L; 11L; 22727L]
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 (999977L) [11L; 90907L]
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 (999989L) [19L; 52631L]
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 (9999999963L) [3L; 3L; 3L; 370370369L]
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 (44L) [2L; 2L; 11L]
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 (43L) [43L]
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 (42L) [2L; 3L; 7L]
    printfn "ok 144 HEP_OK_TOKEN"
    ()

[<EntryPoint>]
let main _ =
    chunk0000 ()
    chunk0001 ()
    chunk0002 ()
    printfn "OK"
    0
