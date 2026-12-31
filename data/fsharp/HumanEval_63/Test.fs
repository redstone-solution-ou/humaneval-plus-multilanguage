module Test

open System
open Solution

let check (c: int) (n: int64) (expected: bigint) : unit =
    let result = fibfib n
    if result <> expected then
        failwithf "case %d: fibfib %d returned %s, expected %s" c n (string result) (string expected)

let chunk0000 () =
    check 0 (2L) (1I)
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 (1L) (0I)
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 (5L) (4I)
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 (8L) (24I)
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 (10L) (81I)
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 (12L) (274I)
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 (14L) (927I)
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 (20L) (35890I)
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 (0L) (0I)
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 (15L) (1705I)
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 (23L) (223317I)
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 (21L) (66012I)
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 (25L) (755476I)
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 (13L) (504I)
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 (19L) (19513I)
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 (57L) (222332455004452I)
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 (22L) (121415I)
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 (24L) (410744I)
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 (56L) (120879712950776I)
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 (18L) (10609I)
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 (0L) (0I)
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 (1L) (0I)
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 (58L) (408933139743937I)
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 (11L) (149I)
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 (26L) (1389537I)
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 (60L) (1383410902447554I)
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 (4L) (2I)
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 (59L) (752145307699165I)
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 (16L) (3136I)
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 (27L) (2555757I)
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 (28L) (4700770I)
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 (3L) (1I)
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 (17L) (5768I)
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 (61L) (2544489349890656I)
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 (62L) (4680045560037375I)
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 (29L) (8646064I)
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 (30L) (15902591I)
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 (31L) (29249425I)
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 (32L) (53798080I)
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 (48L) (922906855808I)
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 (47L) (501774317241I)
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 (46L) (272809183135I)
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 (55L) (65720971788709I)
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 (49L) (1697490356184I)
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 (50L) (3122171529233I)
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 (51L) (5742568741225I)
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 (52L) (10562230626642I)
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 (53L) (19426970897100I)
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 (54L) (35731770264967I)
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 (33L) (98950096I)
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 (73L) (3814116544533214284I)
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 (34L) (181997601I)
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 (63L) (8607945812375585I)
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 (45L) (148323355432I)
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 (72L) (2073693258389777176I)
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 (98L) (15762679542071167858843489I)
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 (100L) (53324762928098149064722658I)
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 (97L) (8569995677610263592944752I)
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 (71L) (1127444240280152749I)
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 (43L) (43844049029I)
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 (9L) (44I)
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 (35L) (334745777I)
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 (44L) (80641778674I)
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 (99L) (28992087708416717612934417I)
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 (102L) (180396380815100901214157639I)
    printfn "ok 64 HEP_OK_TOKEN"
    ()

[<EntryPoint>]
let main _ =
    chunk0000 ()
    chunk0001 ()
    printfn "OK"
    0
