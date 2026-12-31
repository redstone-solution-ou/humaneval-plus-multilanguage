module Test

open System
open Solution

let check (c: int) (n: int64) (expected: int64) : unit =
    let result = carRaceCollision n
    if result <> expected then
        failwithf "case %d: carRaceCollision returned %d, expected %d" c result expected

let chunk0000 () =
    check 0 (2L) (4L)
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 (3L) (9L)
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 (4L) (16L)
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 (8L) (64L)
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 (10L) (100L)
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 (5L) (25L)
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 (6L) (36L)
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 (12L) (144L)
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 (15L) (225L)
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 (20L) (400L)
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 (1L) (1L)
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 (25L) (625L)
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 (7L) (49L)
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 (100L) (10000L)
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 (500L) (250000L)
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 (24L) (576L)
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 (101L) (10201L)
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 (14L) (196L)
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 (99L) (9801L)
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 (23L) (529L)
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 (19L) (361L)
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 (47L) (2209L)
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 (48L) (2304L)
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 (46L) (2116L)
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 (26L) (676L)
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 (499L) (249001L)
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 (27L) (729L)
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 (98L) (9604L)
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 (28L) (784L)
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 (18L) (324L)
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 (45L) (2025L)
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 (498L) (248004L)
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 (13L) (169L)
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 (102L) (10404L)
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 (11L) (121L)
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 (17L) (289L)
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 (501L) (251001L)
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 (68L) (4624L)
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 (21L) (441L)
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 (30L) (900L)
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 (10000L) (100000000L)
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 (987654L) (975460423716L)
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 (1000L) (1000000L)
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 (1002L) (1004004L)
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 (97L) (9409L)
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 (9999L) (99980001L)
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 (987653L) (975458448409L)
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 (22L) (484L)
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 (29L) (841L)
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 (10001L) (100020001L)
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 (16L) (256L)
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 (31L) (961L)
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 (9998L) (99960004L)
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 (89L) (7921L)
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 (44L) (1936L)
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 (9997L) (99940009L)
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 (1003L) (1006009L)
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 (83L) (6889L)
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 (43L) (1849L)
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 (84L) (7056L)
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 (100000L) (10000000000L)
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 (1000000000L) (1000000000000000000L)
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 (59L) (3481L)
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 (58L) (3364L)
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 (999L) (998001L)
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 (987652L) (975456473104L)
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 (998L) (996004L)
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 (57L) (3249L)
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 (997L) (994009L)
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 (996L) (992016L)
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 (56L) (3136L)
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 (9L) (81L)
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 (55L) (3025L)
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 (92L) (8464L)
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 (50L) (2500L)
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 (42L) (1764L)
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 (54L) (2916L)
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 (53L) (2809L)
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 (87L) (7569L)
    printfn "ok 78 HEP_OK_TOKEN"
    ()

[<EntryPoint>]
let main _ =
    chunk0000 ()
    chunk0001 ()
    printfn "OK"
    0
