module Test

open System
open Solution

let check (c: int) (arr: int64 list) (expected: string list) : unit =
    let actual = byLength arr
    if actual <> expected then
        failwithf "case %d: byLength returned %A, expected %A" c actual expected

let chunk0000 () =
    check 0 [2L; 1L; 1L; 4L; 5L; 8L; 2L; 3L] ["Eight"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 [] []
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 [1L; (-1L); 55L] ["One"]
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 [1L; (-1L); 3L; 2L] ["Three"; "Two"; "One"]
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 [9L; 4L; 8L] ["Nine"; "Eight"; "Four"]
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 [9L; 8L; 7L; 6L; 5L; 4L; 3L; 2L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 [(-1L); 0L; 5L; 6L; 10L] ["Six"; "Five"]
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 [9L; 5L; 2L; 1L; 1L; 5L; 6L; 8L] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Two"; "One"; "One"]
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 [8L; 9L; 7L; 5L; 4L; 3L; 2L; 1L; 0L] ["Nine"; "Eight"; "Seven"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 [3L; 3L; 3L; 3L; 3L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 [9L; 9L; 9L; 8L; 8L; 8L; 7L; 7L; 7L; 1L; 1L; 1L] ["Nine"; "Nine"; "Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "One"; "One"; "One"]
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 [5L; 3L; 2L; 1L; 9L; 8L; 7L; 6L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Three"; "Two"; "One"]
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 [4L; 8L; 15L; 6L; 7L; 21L; 9L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"]
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 [6L; 3L; 3L; 3L; 3L] ["Six"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 [4L; 3L; 2L; 1L; 9L; 8L; 7L; 6L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 [1L; 2L; 3L; 5L; 6L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Three"; "Two"; "One"]
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 [8L; 9L; 7L; 5L; 4L; 3L; 2L; 1L; 5L] ["Nine"; "Eight"; "Seven"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 [9L; 5L; 2L; 1L; 1L; 5L; 6L; 0L; 8L] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Two"; "One"; "One"]
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 [9L; 5L; 2L; 1L; 1L; 8L; 5L; 6L; 0L; 8L] ["Nine"; "Eight"; "Eight"; "Six"; "Five"; "Five"; "Two"; "One"; "One"]
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 [9L; 8L; 7L; 6L; 5L; 5L; 4L; 3L; 2L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 [9L; 5L; 2L; 1L; 1L; 5L; 21L; 6L; 8L] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Two"; "One"; "One"]
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 [4L; 3L; 2L; 1L; 9L; 8L; 7L; 6L; 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 [9L; 5L; 2L; 0L; 1L; 1L; 5L; 6L; 0L; 8L] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Two"; "One"; "One"]
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 [9L; 5L; 2L; 1L; 1L; 5L; 6L; 0L; 8L; 5L] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Five"; "Two"; "One"; "One"]
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 [1L; 6L; 4L; 5L; 10L; 6L; 7L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Six"; "Five"; "Four"; "One"]
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 [1L; 2L; 3L; 4L; 6L; 21L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 [9L; 8L; 5L; 4L; 4L; 3L; 2L; 1L; 2L] ["Nine"; "Eight"; "Five"; "Four"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 [4L; 8L; 7L; 6L; 5L; 4L; 3L; 1L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "One"]
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 [1L; 22L; 2L; 3L; 4L; 6L; 21L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 [4L; 2L; 2L; 1L; 9L; 8L; 7L; 6L; 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Two"; "Two"; "Two"; "One"]
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 4L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 [4L; 2L; 1L; 9L; 8L; 7L; 6L; 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Two"; "Two"; "One"]
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 [1L; 2L; 3L; 4L; 6L; 21L; 7L; 8L; 9L; 10L; 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 [2L; 2L; 3L; 5L; 6L; 2L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Three"; "Two"; "Two"; "Two"]
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 [4L; 8L; 3L; 4L; 7L; 6L; 5L; 4L; 3L; 1L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 [4L; 3L; 1L; 9L; 8L; 7L; 6L; 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 [9L; 5L; 2L; 1L; 5L; 8L; 8L] ["Nine"; "Eight"; "Eight"; "Five"; "Five"; "Two"; "One"]
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 [1L; 2L; 3L; 6L; 21L; 7L; 8L; 9L; 10L; 10L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Three"; "Two"; "One"]
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 [1L; 2L; 3L; 6L; 21L; 7L; 8L; 9L; 10L; 10L; 8L; 2L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 4L; 4L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 [4L; 2L; 2L; 1L; 9L; 7L; 7L; 6L; 2L] ["Nine"; "Seven"; "Seven"; "Six"; "Four"; "Two"; "Two"; "Two"; "One"]
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 [9L; 9L; 9L; 8L; 8L; 8L; 9L; 7L; 9L; 7L; 1L; 1L; 1L] ["Nine"; "Nine"; "Nine"; "Nine"; "Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Seven"; "One"; "One"; "One"]
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 [4L; 3L; 3L; 2L; 1L; 9L; 8L; 7L; 6L; 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 [8L; 7L; 5L; 4L; 3L; 2L; 1L; 5L] ["Eight"; "Seven"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 [9L; 9L; 6L; 8L; 8L; 8L; 7L; 7L; 7L; 1L; 1L; 1L] ["Nine"; "Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "One"; "One"; "One"]
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 [8L; 7L; 5L; 4L; 3L; 2L; 1L; 5L; 4L] ["Eight"; "Seven"; "Five"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 [4L; 2L; 2L; 22L; 9L; 8L; 7L; 6L; 2L; 9L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Four"; "Two"; "Two"; "Two"]
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 [4L; 2L; 1L; 9L; 8L; 7L; 6L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 [4L; 3L; 1L; 9L; 8L; 7L; 6L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "One"]
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 [8L; 5L; 7L; 2L; 1L; 7L; 1L; 6L; 8L] ["Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Two"; "One"; "One"]
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 [9L; 5L; 2L; 1L; 5L; 6L; 8L] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Two"; "One"]
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 [9L; 8L; 7L; 3L; 6L; 5L; 5L; 4L; 3L; 2L; 1L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 [4L; 8L; 4L; 7L; 6L; 5L; 4L; 3L; 1L; 6L] ["Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Four"; "Four"; "Three"; "One"]
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 [9L; 9L; 9L; 3L; 8L; 8L; 7L; 7L; 7L; 1L; 1L; 1L] ["Nine"; "Nine"; "Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "Three"; "One"; "One"; "One"]
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 [4L; 8L; 4L; 4L; 7L; 6L; (-1L); 4L; 3L; 1L; 6L] ["Eight"; "Seven"; "Six"; "Six"; "Four"; "Four"; "Four"; "Four"; "Three"; "One"]
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 [4L; 8L; 15L; 6L; 7L; 21L; 9L; 4L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Four"]
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 [8L; 3L; 4L; 7L; 6L; 5L; 4L; 3L; 1L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 [1L; 0L; 22L; 2L; 3L; 4L; 6L; 21L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 [9L; 8L; 7L; 3L; 6L; 3L; 5L; 5L; 4L; 3L; 2L; 1L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Three"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 [9L; 5L; 2L; 1L; 5L; 21L; 8L] ["Nine"; "Eight"; "Five"; "Five"; "Two"; "One"]
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 [1L; 2L; 3L; 4L; 5L; 6L; 1L; 8L; 9L; 10L] ["Nine"; "Eight"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"; "One"]
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 [1L; 22L; 2L; 3L; 4L; 6L; 21L; 7L; 8L; 2L; 9L; 10L; 21L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 [9L; 8L; 4L; 4L; 4L; 3L; 1L; 2L] ["Nine"; "Eight"; "Four"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 [1L; 22L; 2L; 3L; 4L; 6L; 21L; 7L; 9L; 10L] ["Nine"; "Seven"; "Six"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 [4L; 2L; 1L; 9L; 8L; 7L; 6L; 2L; 4L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Four"; "Two"; "Two"; "One"]
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 [4L; 8L; 4L; 4L; 7L; 6L; (-1L); 4L; 10L; 3L; 1L; 6L] ["Eight"; "Seven"; "Six"; "Six"; "Four"; "Four"; "Four"; "Four"; "Three"; "One"]
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 [(-1L); 3L; 2L; 2L; 1L; 9L; 9L; 7L; 6L] ["Nine"; "Nine"; "Seven"; "Six"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 [4L; 8L; 3L; 4L; 7L; 5L; 4L; 3L; 1L] ["Eight"; "Seven"; "Five"; "Four"; "Four"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 [3L; 3L; 1L; 9L; 8L; 7L; 6L] ["Nine"; "Eight"; "Seven"; "Six"; "Three"; "Three"; "One"]
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 [8L; 7L; 5L; 5L; 4L; 3L; 2L; 1L; 5L] ["Eight"; "Seven"; "Five"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 [(-1L); 5L; 6L; 10L] ["Six"; "Five"]
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 [1L; 6L; 4L; 5L; 10L; 6L; 7L; 15L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Six"; "Five"; "Four"; "One"]
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 [3L; 9L; 8L; 7L; 3L; 6L; 3L; 5L; 5L; 4L; 3L; 2L; 1L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Three"; "Three"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 [1L; 6L; 4L; 10L; 6L; 7L; 15L; 2L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Six"; "Four"; "Two"; "One"]
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 [4L; 8L; 10L; 15L; 6L; 7L; 21L; 9L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"]
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 [9L; 9L; 6L; 8L; 8L; 8L; 7L; 7L; 7L; 10L; 1L; 1L; 1L; 7L] ["Nine"; "Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "Seven"; "Six"; "One"; "One"; "One"]
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 [4L; 8L; 3L; 4L; 7L; 5L; 4L; 3L; 1L; 7L] ["Eight"; "Seven"; "Seven"; "Five"; "Four"; "Four"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 [4L; 8L; 5L; 4L; 7L; 6L; 5L; 4L; 3L; 1L; 6L] ["Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Four"; "Three"; "One"]
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 [1L; 22L; 2L; (-1L); 3L; 4L; 6L; 21L; 7L; 9L; 10L] ["Nine"; "Seven"; "Six"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 [9L; 8L; 4L; 3L; 4L; 3L; 1L; 4L] ["Nine"; "Eight"; "Four"; "Four"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 [9L; 8L; 4L; 3L; 4L; 4L; 3L; 1L; 5L; 4L] ["Nine"; "Eight"; "Five"; "Four"; "Four"; "Four"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 [1L; 2L; 3L; 6L; 21L; 7L; 8L; 9L; 10L; 10L; 0L] ["Nine"; "Eight"; "Seven"; "Six"; "Three"; "Two"; "One"]
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 [4L; 3L; 1L; 9L; 9L; 8L; 7L; 5L] ["Nine"; "Nine"; "Eight"; "Seven"; "Five"; "Four"; "Three"; "One"]
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 [4L; 3L; 3L; 2L; 9L; 8L; 7L; 6L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Three"; "Three"; "Two"]
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 [3L; 9L; 8L; 7L; 3L; 6L; 3L; 5L; 5L; 4L; 3L; 2L; 1L; 3L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Three"; "Three"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 [9L; 5L; 2L; 1L; 1L; 5L; 6L; 0L; 8L; 5L; 8L] ["Nine"; "Eight"; "Eight"; "Six"; "Five"; "Five"; "Five"; "Two"; "One"; "One"]
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 [2L; 2L; 3L; 5L; 6L; 2L; 7L; 10L; 8L; 6L; 9L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Three"; "Two"; "Two"; "Two"]
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 [10L; 5L; 4L; 8L; 4L; 4L; 7L; 6L; (-1L); 4L; 3L; 2L; 6L] ["Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Four"; "Four"; "Four"; "Three"; "Two"]
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 [9L; 5L; 2L; 1L; 9L; 5L; 6L; 0L; 8L] ["Nine"; "Nine"; "Eight"; "Six"; "Five"; "Five"; "Two"; "One"]
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 [1L; 2L; 4L; 6L; 21L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Two"; "One"]
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 [8L; 4L; 7L; 5L; 5L; 4L; 3L; 2L; 1L; 5L] ["Eight"; "Seven"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 [9L; 8L; 7L; 6L; 5L; 5L; 4L; 3L; 2L; 1L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 [9L; 5L; 2L; 1L; 1L; 5L; (-1L); 6L; 0L; 8L; 5L] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Five"; "Two"; "One"; "One"]
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 [4L; 2L; 1L; 1L; 9L; 8L; 7L; 6L; 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Two"; "Two"; "One"; "One"]
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 [4L; 8L; 10L; 15L; 6L; 7L; 21L; 9L; 6L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Four"]
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 [9L; 8L; 7L; 3L; 6L; 3L; 5L; 5L; 4L; 1L; 3L; 2L; 1L; 3L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Three"; "Three"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 [1L; 2L; 3L; 6L; 21L; 7L; 8L; 9L; 10L; 10L; 10L; 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 [22L; 9L; 9L; 8L; 8L; 8L; 7L; 7L; 7L; 1L; 1L; 1L; 7L] ["Nine"; "Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "Seven"; "One"; "One"; "One"]
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 [4L; 8L; 15L; 6L; 4L; 10L; 4L] ["Eight"; "Six"; "Four"; "Four"; "Four"]
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 [9L; 8L; 7L; 6L; 5L; 4L; 2L; 1L; 4L; 6L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Four"; "Two"; "One"]
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 [9L; 6L; 5L; 2L; 1L; 9L; 5L; 6L; 0L; 8L] ["Nine"; "Nine"; "Eight"; "Six"; "Six"; "Five"; "Five"; "Two"; "One"]
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 [9L; 9L; 6L; 1L; 8L; 8L; 8L; 7L; 7L; 7L; 1L; 1L; 1L] ["Nine"; "Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "One"; "One"; "One"; "One"]
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L] []
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 8L; 9L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 [3L; 3L; 3L; 3L; 3L; 3L; 3L; 3L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 [(-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L)] []
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 [0L; 1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 11L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L)] []
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 [1L; 3L; 3L; 4L; 5L; 6L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 [9L; 8L; 7L; 2L; 6L; 5L; 4L; 3L; 2L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 8L; 9L; 1L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 [0L; 10L; 11L; 12L; 13L; 14L; 11L; 15L; 16L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 16L] []
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 [3L; 3L; 3L; 3L; 4L; 3L; 3L; 3L; 3L] ["Four"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 [100000L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 [9L; 8L; 7L; 2L; 6L; 3L; 5L; 4L; 3L; 2L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 [0L; 1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-4L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 [1L; 3L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 [1L; 3L; 3L; 5L; 6L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Three"; "Three"; "One"]
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 [1L; 3L; 3L; 4L; 5L; 25L; 6L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 [100000L; (-1000L); 4L; 2L; 8L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 30L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 100L; 300L] []
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 [10L; 8L; 7L; 6L; 5L; 7L; 4L; 3L; 2L; 1L] ["Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 18L; 19L; 20L; 18L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 25L; 200L; 300L] []
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 [0L; 1L; 8L; 2L; 3L; 7L; 4L; 5L; 6L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 [0L; 1L; 2L; 3L; (-1000L); 5L; 6L; 7L; 8L; 9L; (-4L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Three"; "Two"; "One"]
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 [1L; 2L; 3L; 4L; 5L; 6L; 8L; 9L] ["Nine"; "Eight"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 [8L; 1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 8L; 9L; 1L; 3L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 [1L; 3L; 3L; 4L; 6L; 7L; 8L; 9L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 7L; 5L; 5L; 6L; (-20L); (-30L); 7L; 8L; 9L; 1L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 4L; 3L; 7L; 5L; 6L; 0L; 11L; 13L; 13L; 14L; 15L; 16L; (-4L); 18L; 19L; 20L; 18L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 [1L; 3L; 3L; 4L; 5L; 25L; 6L; 7L; 8L; 9L; 4L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 [1L; 2L; 3L; 4L; 5L; 6L; 8L; 8L] ["Eight"; "Eight"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 [1L; 3L; 3L; 4L; 5L; 25L; 6L; 7L; (-20L); 9L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 7L; 5L; 5L; 6L; (-20L); (-30L); 7L; 8L; 8L; 1L] ["Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 [3L; 3L; 3L; 100L; 3L; 3L; 3L; 3L; 3L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 [1L; 3L; 3L; 4L; 5L; 25L; 6L; 7L; (-20L); 9L; 3L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 [0L; 1L; 2L; 3L; 5L; 4L; 5L; 6L; 7L; 8L; (-4L)] ["Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 [9L; 8L; 7L; 2L; 6L; 7L; 3L; 5L; 4L; 3L; 2L; 6L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "Two"]
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 [0L; 1L; 8L; 2L; 3L; 7L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; 7L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 [0L; 10L; 11L; 12L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 25L; 200L; 300L] []
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 [1L; 3L; 3L; 5L; 6L; 7L; 8L; 9L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 [1L; 300L; 3L; 3L; 5L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Five"; "Three"; "Three"; "One"]
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 [(-1L); (-2L); (-3L); (-4L); (-5L); (-20L); (-6L); (-7L); (-8L); (-9L)] []
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 4L; 3L; 7L; 5L; 6L; 0L; 11L; 13L; 14L; 15L; 16L; (-4L); 18L; 19L; 20L; 18L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 8L; 9L; 1L; 6L; (-10L)] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 [100000L; (-1000L); 4L; 2L; 8L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 17L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 [1L; 2L; 3L; 4L; 5L; 6L; 8L; 8L; 5L; 8L] ["Eight"; "Eight"; "Eight"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 [0L; 1L; 8L; 2L; 3L; 7L; 4L; 4L; 5L; 6L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 [100000L; (-1000L); 4L; 8L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"]
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 [(-1000L); 8L; 8L; 2L; 6L; 3L; 5L; 4L; 3L; 2L; 5L] ["Eight"; "Eight"; "Six"; "Five"; "Five"; "Four"; "Three"; "Three"; "Two"; "Two"]
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 [3L; 3L; 2L; 100L; 3L; 3L; 3L; 3L; 3L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Two"]
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 [1L; 1L; 2L; 2L; 3L; 2L; 4L; 4L; 7L; 5L; 5L; 6L; (-20L); (-30L); 7L; 8L; 8L; 1L] ["Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 [100000L; (-1000L); 2L; 8L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L] ["Eight"; "Seven"; "Six"; "Five"; "Two"]
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 6L; (-10L); (-30L); 7L; 8L; 9L; 1L; 6L; (-10L); (-10L)] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 [1L; 3L; 3L; 4L; 5L; 6L; 9L; 9L; 3L] ["Nine"; "Nine"; "Six"; "Five"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 [1L; 3L; 3L; 4L; 4L; 25L; 6L; 7L; (-20L); 9L; 3L; (-20L)] ["Nine"; "Seven"; "Six"; "Four"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 [1L; 2L; 3L; 4L; 5L; (-20L); 8L; 8L] ["Eight"; "Eight"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 [0L; 10L; 11L; 12L; 13L; 7L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 100L; 300L; 16L; 0L] ["Seven"]
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 31L; 8L; 30L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-20L); (-30L); 7L; 8L; 9L; 1L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 [0L; 10L; 11L; 12L; 13L; 14L; 11L; 15L; 16L; 0L; (-1L); (-9L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 16L; 0L] []
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 [9L; 8L; 7L; 2L; 8L; 4L; 3L; 2L; 1L; 8L; 2L] ["Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Four"; "Three"; "Two"; "Two"; "Two"; "One"]
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 [0L; 1L; 8L; 3L; 3L; 7L; 4L; 4L; 5L; 6L; 7L; 8L; 9L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 [(-1L); (-2L); (-3L); 0L; (-4L); (-5L); (-6L); (-7L); (-8L); (-9L)] []
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 [9L; 8L; 7L; 2L; 6L; 5L; 4L; 3L; 5L; 2L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 8L; 1L; 3L; 2L] ["Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 [0L; 10L; 11L; 12L; 13L; (-1000L); 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 100L; 300L] []
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 [1L; 300L; 3L; 3L; 3L; 5L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Five"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 7L; 5L; 5L; 6L; (-20L); (-29L); 7L; 8L; 9L; 1L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 [1L; 2L; 3L; 4L; 5L; (-7L); 7L; 8L; 30L] ["Eight"; "Seven"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 [100000L; (-1000L); (-29L); 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 1L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Two"; "One"; "One"]
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 [9L; 8L; 7L; 2L; 6L; 3L; 5L; 4L; 3L; 6L; 1L; 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 [0L; 1L; 8L; 3L; 3L; 7L; 4L; 4L; 5L; 6L; 7L; 8L; 9L; 3L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 [1L; 2L; 3L; 4L; 5L; 6L; 8L; 5L] ["Eight"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 4L; 3L; 7L; 5L; 6L; 0L; 11L; 13L; 14L; 15L; 16L; (-4L); 18L; 19L; 20L; 18L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 [3L; (-2L); 3L; 3L; 3L; 4L; 3L; 3L; (-3L); 3L] ["Four"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 [3L; 3L; 2L; 100L; 3L; 3L; 3L; 3L; 100L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Two"]
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 [10L; 8L; 7L; 6L; 5L; 4L; 3L; 1L; 1L; 2L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"; "One"]
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 [0L; 1L; 8L; 2L; 3L; 13L; 7L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; 7L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 [(-1L); 1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-20L); (-30L); 300L; 8L; 9L; 1L; 3L] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 [8L; 1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 8L; 9L; 1L; 3L; 4L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 [1L; 3L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 3L; 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 [1L; 3L; 3L; 4L; 5L; 6L; 8L; 9L] ["Nine"; "Eight"; "Six"; "Five"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 [1L; 18L; 1L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-20L); (-30L); 7L; 8L; 9L; 1L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 [1L; 18L; 1L; 2L; 3L; 3L; 4L; (-8L); 4L; 5L; 5L; 6L; (-20L); (-30L); 7L; 8L; 9L; 1L; 3L; 6L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 [1L; 2L; 4L; 5L; (-7L); 7L; 8L; 30L] ["Eight"; "Seven"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 13L] []
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 4L; 3L; 7L; 5L; 6L; 0L; 11L; 13L; 14L; 15L; 16L; (-4L); 18L; 19L; 20L; 18L; 8L; 16L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 [(-1L); 1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 10L; 10L] []
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 [0L; 10L; 11L; 12L; 13L; 7L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 100L; 300L; 16L; 0L; 30L; 16L] ["Seven"]
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 4L; 3L; 7L; 5L; 6L; 0L; 2L; 11L; 13L; 14L; 15L; 16L; (-4L); 18L; 19L; 20L; 18L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 [100000L; (-1000L); 4L; 2L; 8L; 1L; 4L; 3L; 7L; 5L; 6L; 0L; 11L; 13L; 14L; 15L; 16L; (-4L); 18L; 19L; 20L; 18L; 8L; 16L] ["Eight"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 [1L; 2L; 3L; 4L; 5L; 6L; 8L; 8L; 3L] ["Eight"; "Eight"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 [0L; 1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-4L); 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 18L; 3L; 7L; 5L; 6L; 0L; 11L; 13L; 14L; 15L; 16L; (-4L); 18L; 19L; 20L; 18L; 8L; 16L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 [(-1L); 1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-20L); (-30L); 300L; 8L; 9L; 1L; 3L; 5L; 3L; (-1L)] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 [0L; 10L; 11L; 12L; 13L; (-1000L); 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 100L; 300L; 16L] []
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 [100000L; 2L; 3L; 4L; 5L; 7L; 8L; 9L; 6L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 [(-8L); 0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 10L; 10L] []
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 14L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 100L; 300L; (-1L)] []
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 [8L; 1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 8L; 9L; 1L; 3L; 5L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 [1L; 2L; 3L; 4L; 5L; 6L; 8L; 4L; 5L] ["Eight"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 16L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 10L; 10L; 100L] []
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 [3L; 3L; 2L; 100L; 3L; 3L; 3L; 100L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Two"]
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 [1L; 8L; 2L; 3L; 7L; 4L; 5L; 6L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 [0L; 1L; 8L; 2L; 3L; 13L; 7L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; 7L; 5L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 [0L; 10L; 11L; 12L; 13L; 14L; 11L; (-10L); 16L; 0L; (-1L); (-9L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 16L; 0L; 100L; (-9L)] []
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 [3L; 3L; 2L; 100L; 3L; 3L; 3L; 100L; 3L; 2L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Two"; "Two"]
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 [1L; 2L; 4L; 5L; 8L; 5L; 6L; 8L; 5L] ["Eight"; "Eight"; "Six"; "Five"; "Five"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 [1L; 3L; 3L; 4L; 5L; 6L; 7L; 9L; 9L] ["Nine"; "Nine"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 [9L; 8L; 7L; 3L; 2L; 6L; 5L; 4L; 3L; 2L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 [1L; 3L; 3L; 4L; 4L; (-7L); 6L; 7L; (-20L); 9L; 3L; (-20L); 6L] ["Nine"; "Seven"; "Six"; "Six"; "Four"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 [0L; 10L; 11L; 13L; 14L; 15L; 16L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 10L; 10L; 100L] []
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 [1L; 2L; 17L; (-8L); (-7L); 7L; 8L; 30L] ["Eight"; "Seven"; "Two"; "One"]
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 [1L; 18L; 1L; 2L; 2L; 3L; 4L; (-8L); 4L; 5L; 5L; 6L; (-20L); (-30L); 7L; 8L; 9L; 1L; 3L; 6L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 [0L; 15L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 10L; 10L; 100L] []
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 [3L; 11L; 3L; 3L; 3L; 3L; 3L; 3L; 3L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 [0L; 10L; 11L; 12L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 12L; 30L; 25L; 200L; 300L] []
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 [0L; 1L; 8L; 2L; 3L; 13L; 7L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; 7L; 5L; 8L] ["Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 6L; (-10L); (-30L); 7L; 8L; 9L; 1L; 6L; (-10L); (-10L); 1L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"; "One"]
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 [1L; 18L; 1L; 2L; 2L; 3L; 4L; (-8L); 4L; 5L; 5L; 6L; (-20L); (-30L); 7L; 8L; 9L; 2L; 1L; 3L; 6L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 [1L; 2L; 4L; 4L; 5L; 7L; 8L; 9L; 5L] ["Nine"; "Eight"; "Seven"; "Five"; "Five"; "Four"; "Four"; "Two"; "One"]
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 [1L; 3L; 3L; 4L; 5L; 6L; 7L; 8L; 3L; 5L; 5L] ["Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 [100000L; (-1000L); 4L; 2L; 8L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 17L; 12L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 [1L; 2L; 3L; 4L; 5L; (-29L); 8L; 4L; (-4L)] ["Eight"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 [3L; 11L; 3L; 3L; 3L; 3L; 3L; 3L; 4L; 3L] ["Four"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 14L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 [(-1L); (-3L); (-1L); 0L; (-4L); (-5L); (-6L); (-7L); (-8L); (-9L)] []
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 [(-1L); 1L; 7L; 2L; 3L; 20L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; 10L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 [9L; 8L; 7L; 2L; 8L; 4L; 3L; 2L; 1L; 2L] ["Nine"; "Eight"; "Eight"; "Seven"; "Four"; "Three"; "Two"; "Two"; "Two"; "One"]
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 [1L; 3L; 4L; 5L; 6L; 14L; 7L; 8L; 9L; 4L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "One"]
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 [1L; 3L; 3L; 5L; 6L; 7L; 8L; 9L; 3L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 [1L; 2L; 2L; 4L; 5L; 6L; 7L; 8L; 9L; 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Two"; "Two"; "One"]
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 [(-1L); 1L; 1L; 2L; 2L; 3L; 2L; 4L; 4L; 5L; 5L; 6L; (-20L); (-30L); 300L; 8L; 9L; 1L; 3L] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 25L] []
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 [1L; 8L; 2L; 3L; 7L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; 3L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 [(-1L); 1L; 3L; 4L; 5L; 6L; 7L; 8L; 10L; 10L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "One"]
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 7L; 5L; 5L; 6L; (-20L); (-29L); 9L; 1L; 2L] ["Nine"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 [0L; 1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; (-4L); 6L; 8L] ["Eight"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 [9L; 8L; 7L; 8L; 4L; 3L; 2L; 1L; 2L] ["Nine"; "Eight"; "Eight"; "Seven"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 [9L; 8L; 7L; 3L; 2L; 6L; 5L; 4L; 3L; 2L; 1L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 [1L; 3L; 3L; 4L; 4L; 25L; 6L; 7L; (-20L); 9L; 3L] ["Nine"; "Seven"; "Six"; "Four"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 [3L; 3L; 100L; 3L; 3L; 3L; 3L; 3L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 [2L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 7L; 5L; 5L; 6L; (-20L); (-29L); 9L; 1L; 2L] ["Nine"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "Two"; "One"; "One"]
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 18L; 18L; 19L; 20L; 14L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 1L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 [1L; 3L; 3L; 5L; 6L; 7L; 8L; 9L; 3L; 7L; 9L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 [1L; 3L; 3L; 5L; 6L; (-3L); 12L; 8L; 9L] ["Nine"; "Eight"; "Six"; "Five"; "Three"; "Three"; "One"]
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 10L; 10L; 3L; 100L] ["Three"]
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 [1L; 3L; 3L; 4L; 5L; 6L; 7L; 8L; 3L; 5L; 5L; 1L] ["Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Three"; "Three"; "Three"; "One"; "One"]
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 [1L; 1L; 2L; 2L; 3L; 2L; 4L; 7L; 5L; 5L; 6L; (-20L); (-30L); 7L; 8L; 8L; 1L] ["Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 [1L; 3L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 3L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 [1L; 3L; 4L; 5L; 6L; 14L; 7L; 9L; 4L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "One"]
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 [0L; 10L; 11L; 30L; 12L; 13L; 14L; 15L; 16L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 10L; 10L; 3L; 100L] ["Three"]
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 [1L; 1L; 2L; 2L; 4L; 3L; 4L; 4L; 5L; 5L; 6L; (-20L); (-30L); 7L; 8L; 9L; 1L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 [(-3L); 8L; 2L; 3L; 7L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; 3L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"]
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-20L); (-30L); 7L; 9L; 9L; 1L; 3L] ["Nine"; "Nine"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 [1L; 1L; 2L; 2L; 1L; 4L; 3L; 4L; 4L; 5L; 5L; 6L; (-20L); (-30L); 7L; 8L; 9L; 1L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"; "One"]
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 6L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 6L; (-10L); (-30L); 7L; 8L; 9L; 1L; 6L; (-10L); 1L; 3L; 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"; "One"]
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 [1L; 2L; 17L; (-8L); (-7L); 7L; 8L; 30L; 30L] ["Eight"; "Seven"; "Two"; "One"]
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 1L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 [1L; 3L; 3L; 4L; 5L; 4L; 6L; 9L; 9L; 3L] ["Nine"; "Nine"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 [1L; 3L; 3L; 5L; 7L; (-3L); 12L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Five"; "Three"; "Three"; "One"]
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 4L; 3L; 9L; 7L; 5L; 6L; 0L; 11L; 13L; 13L; 14L; 15L; 16L; (-4L); 18L; 19L; 20L; 18L; (-4L)] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 [100000L; (-1000L); 4L; 2L; 8L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 17L; 16L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 [100000L; (-1000L); 4L; 2L; 8L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 17L; 12L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 [0L; 10L; 11L; 12L; 13L; 7L; 15L; 16L; (-1L); (-5L); 20L; 25L; 31L; 100L; 300L; 16L; 0L; 30L; 16L; 10L] ["Seven"]
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 [1L; 1L; 2L; 2L; 3L; 2L; 4L; 7L; 5L; 5L; 6L; (-30L); 7L; 8L; 8L; 1L] ["Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 [(-3L); (-1L); (-2L); (-3L); (-4L); (-5L); (-20L); (-7L); (-8L); (-9L); (-2L)] []
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; (-20L); (-30L); 7L; 8L; 9L; 1L; 3L] ["Nine"; "Eight"; "Seven"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 [10L; 8L; 7L; 6L; 7L; 100L; 3L; 1L; 6L] ["Eight"; "Seven"; "Seven"; "Six"; "Six"; "Three"; "One"]
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 [(-1000L); 8L; 8L; 2L; 6L; (-4L); 5L; 4L; 3L; 2L; 5L] ["Eight"; "Eight"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "Two"]
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 [1L; 300L; 3L; 3L; 5L; 7L; 8L; 9L; 1L] ["Nine"; "Eight"; "Seven"; "Five"; "Three"; "Three"; "One"; "One"]
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 [0L; 1L; 8L; 2L; 3L; 13L; 7L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; 7L; 13L; 7L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 [1L; 2L; 5L; 3L; 4L; 5L; 6L; 8L; 8L; 5L; 8L] ["Eight"; "Eight"; "Eight"; "Six"; "Five"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 [100000L; (-1000L); (-29L); 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 1L; 8L; 14L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Two"; "One"; "One"]
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 [1L; 3L; 3L; 4L; 6L; 9L; 9L; 3L] ["Nine"; "Nine"; "Six"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 [1L; 300L; 3L; 3L; 3L; 5L; 7L; 8L; 9L; 9L; 1L] ["Nine"; "Nine"; "Eight"; "Seven"; "Five"; "Three"; "Three"; "Three"; "One"; "One"]
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 [9L; 8L; 7L; 3L; 2L; 6L; 5L; 4L; 3L; 2L; 1L; (-9L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 [1L; 1L; 2L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; 8L; (-10L); (-20L); (-30L); 7L; 8L; 9L; 1L; 6L; (-10L); 2L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 4L; 3L; 7L; 5L; 6L; 0L; 11L; 13L; 14L; 15L; 16L; (-4L); 18L; 19L; 20L; 18L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 [9L; 1L; 8L; 7L; 2L; 8L; 4L; 3L; 2L; 1L; 8L; 2L] ["Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Four"; "Three"; "Two"; "Two"; "Two"; "One"; "One"]
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 [1L; 2L; 2L; 3L; (-29L); 3L; 4L; 4L; 5L; 6L; (-10L); (-30L); 7L; 8L; 9L; 1L; 6L; (-10L); (-10L)] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 [1L; 0L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 8L; 9L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 [100000L; (-1000L); 4L; 2L; 1L; 9L; 4L; 3L; 7L; 5L; 6L; 0L; 11L; 13L; 14L; 15L; 16L; (-4L); 18L; 19L; 20L; 18L; 3L; 13L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 [8L; 1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 7L; 5L; 5L; 6L; (-20L); (-29L); 7L; 8L; 9L; 1L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; (-9L); 16L; 17L; 18L; 20L; 18L; 16L; 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"; "Two"; "One"]
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 [1L; 6L; 3L; 3L; 4L; 5L; 6L; 7L; 8L; 3L; 5L; 5L; 1L] ["Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Five"; "Four"; "Three"; "Three"; "Three"; "One"; "One"]
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 [3L; 3L; 100L; 3L; 3L; 3L; 3L; 3L; 3L; 3L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 7L; 4L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 14L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Four"; "Two"; "One"]
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 [9L; 8L; 7L; 8L; 4L; 3L; 2L; 1L; 2L; 2L] ["Nine"; "Eight"; "Eight"; "Seven"; "Four"; "Three"; "Two"; "Two"; "Two"; "One"]
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 [0L; 10L; 11L; 12L; 13L; (-1000L); (-7L); 16L; (-1L); (-5L); 20L; 25L; 30L; 100L; 300L; 20L] []
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 [1L; 3L; 3L; 4L; 4L; (-7L); 5L; 7L; (-20L); 9L; 3L; (-20L); 6L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 [100000L; (-1000L); 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 11L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Three"; "Two"; "One"]
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 [(-1L); (-3L); 1L; (-1L); 0L; (-4L); (-5L); (-6L); (-7L); (-8L); 1L; (-9L); 0L] ["One"; "One"]
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; 0L; (-1L); (-5L); 20L; 25L; 30L; 200L; 300L; (-5L); 25L; (-5L)] []
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 7L; 4L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 20L; 14L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Four"; "Two"; "One"]
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 [0L; 1L; 2L; 3L; 5L; 5L; 6L; 300L; 7L; 8L; 9L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; (-4L); 25L; 200L; 300L; 13L] []
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 [30L; 0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 100L; 300L] []
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 [9L; 8L; 7L; 3L; 2L; 6L; 5L; 4L; 3L; 2L; 1L; 9L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 [1L; 1L; 2L; 2L; 3L; 2L; 4L; 7L; 5L; 5L; 6L; (-30L); 7L; (-4L); 8L; 8L; 1L] ["Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 [100000L; (-1000L); 2L; 8L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 8L] ["Eight"; "Eight"; "Seven"; "Six"; "Five"; "Two"]
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 [1L; 3L; 3L; 5L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Five"; "Three"; "Three"; "One"]
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 [1L; 3L; 3L; 4L; 4L; 25L; 6L; 7L; (-20L); 9L; 3L; (-20L); (-20L)] ["Nine"; "Seven"; "Six"; "Four"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 [100000L; (-1000L); 15L; 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 16L; 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Two"; "One"]
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 [100000L; (-1000L); (-29L); 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 16L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 1L; 8L; 1L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Two"; "One"; "One"; "One"]
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 4L; 3L; 7L; 5L; 6L; 0L; 17L; 11L; 13L; 14L; 15L; 16L; (-4L); 18L; 6L; 19L; 20L; 18L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 [8L; 1L; 2L; 2L; 2L; 3L; 3L; 4L; 4L; 7L; 5L; 5L; 6L; (-20L); (-29L); 7L; 8L; 9L; 1L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"]
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 7L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 18L; 18L; 19L; 20L; 14L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Two"; "One"]
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 [0L; 10L; 11L; 12L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 12L; 30L; (-2L); 200L; 300L] []
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 [1L; 3L; 3L; 4L; 5L; 25L; 6L; 7L; (-20L); 9L; (-20L)] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 [100000L; (-1000L); 4L; 0L; 8L; 1L; 9L; 4L; 3L; 7L; 5L; 6L; 0L; 11L; 13L; 14L; 15L; 16L; 18L; 19L; 20L; 18L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "One"]
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 [1L; 300L; 3L; 3L; 5L; 16L; 8L; 9L; 1L] ["Nine"; "Eight"; "Five"; "Three"; "Three"; "One"; "One"]
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 [(-8L); 0L; 10L; 11L; 12L; 13L; 14L; 15L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 10L; 10L; 25L] []
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 [1L; 8L; 2L; 200L; 7L; 4L; 5L; 6L; 7L; 8L; 10L; 3L] ["Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 [1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 8L; 9L; 1L; 6L; (-10L)] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 [100000L; (-1000L); 15L; 2L; 8L; 1L; 9L; 7L; 4L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 14L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Two"; "One"]
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 [8L; 1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 8L; 9L; 1L; 3L; 5L; (-30L)] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 [1L; 7L; 3L; 3L; 4L; 5L; 25L; 6L; 7L; 19L; 8L; 9L; 4L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 [1L; (-29L); 1L; 2L; 2L; 3L; 4L; 4L; 5L; 5L; 1L; 6L; (-10L); (-20L); (-30L); 7L; 8L; 9L; 1L; 3L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"; "One"]
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; (-8L); 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 11L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; (-6L); 100L; 300L] []
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 [1L; 3L; 3L; 5L; 6L; 7L; 8L; 9L; 6L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Three"; "Three"; "One"]
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 [1L; 20L; 3L; 3L; 4L; 5L; 25L; 5L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Five"; "Five"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 [1L; 6L; 3L; 3L; 4L; 5L; 6L; 7L; 8L; 3L; 5L; 5L; 1L; 6L] ["Eight"; "Seven"; "Six"; "Six"; "Six"; "Five"; "Five"; "Five"; "Four"; "Three"; "Three"; "Three"; "One"; "One"]
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 [1L; 6L; 3L; 6L; 3L; 4L; 5L; 6L; 7L; 8L; 3L; 5L; 5L; 1L] ["Eight"; "Seven"; "Six"; "Six"; "Six"; "Five"; "Five"; "Five"; "Four"; "Three"; "Three"; "Three"; "One"; "One"]
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 [1L; 3L; 3L; 4L; 4L; (-7L); 5L; 7L; (-20L); 9L; 3L; (-20L); 6L; (-20L)] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 [1L; 3L; 3L; 5L; 7L; (-3L); 12L; 8L; 9L; 12L] ["Nine"; "Eight"; "Seven"; "Five"; "Three"; "Three"; "One"]
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 [1L; 1L; 2L; 2L; 2L; 3L; 3L; 4L; (-10L); 4L; 5L; 5L; 6L; 8L; (-10L); (-20L); (-30L); 7L; 8L; 9L; 1L; 6L; (-10L); 2L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 [1L; 2L; 3L; 4L; 6L; 7L; 31L; 8L; 30L] ["Eight"; "Seven"; "Six"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 [1L; 300L; 3L; 3L; 3L; 5L; 7L; 8L; 9L; 9L; 1L; 1L] ["Nine"; "Nine"; "Eight"; "Seven"; "Five"; "Three"; "Three"; "Three"; "One"; "One"; "One"]
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 [3L; 3L; 100L; 2L; 100L; 3L; 3L; 3L; 3L; 3L; 2L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Two"; "Two"]
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 [2L; 3L; 4L; 5L; 6L; 8L; 3L; 5L] ["Eight"; "Six"; "Five"; "Five"; "Four"; "Three"; "Three"; "Two"]
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 [1L; 2L; 17L; (-8L); (-7L); 7L; 8L; 30L; 8L; 17L] ["Eight"; "Eight"; "Seven"; "Two"; "One"]
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 [9L; 8L; 7L; 3L; 2L; 6L; 5L; 4L; 3L; 2L; 1L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 [10L; 8L; 7L; 6L; 9L; 7L; 4L; 3L; 2L; 1L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 [0L; 10L; 11L; 12L; 13L; (-1000L); (-7L); 16L; (-1L); (-5L); 20L; 25L; 13L; 30L; 100L; 300L; 20L; (-7L)] []
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 [1L; 3L; 3L; 4L; 5L; 25L; 6L; 7L; (-20L); 9L; 3L; 4L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 [1L; 1L; 2L; 2L; 3L; 2L; 4L; 7L; 5L; 6L; (-20L); (-30L); 7L; 8L; 8L; 1L] ["Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 [1L; 18L; 1L; 2L; 3L; 3L; 4L; (-8L); 4L; 5L; 5L; 6L; (-20L); (-30L); 7L; 8L; 9L; 1L; 3L; 6L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 [0L; 10L; 11L; 12L; 13L; (-1000L); (-7L); (-1L); (-5L); 20L; 25L; 30L; 100L; 300L; 20L] []
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 [1L; 1L; 8L; 2L; 3L; 13L; 7L; 5L; 19L; 6L; 7L; 8L; 9L; 10L; 7L; 13L; 7L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Three"; "Two"; "One"; "One"]
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 [100000L; (-1000L); 2L; 8L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 20L] ["Eight"; "Seven"; "Six"; "Five"; "Two"]
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 [1L; 1L; 2L; 2L; 3L; 2L; 4L; 4L; 7L; 5L; 6L; (-20L); (-30L); 7L; 8L; 8L; 1L] ["Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 [1L; 1L; 8L; 2L; 3L; 8L; 13L; 7L; 5L; 19L; 6L; 7L; 8L; 9L; 10L; 7L; 7L; 13L; 7L] ["Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Three"; "Two"; "One"; "One"]
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 [2L; 3L; 5L; 6L; 7L; 8L; 9L; 10L; 6L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Three"; "Two"]
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 [100000L; (-1000L); 2L; 8L; 0L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 1L; 8L; 14L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Two"; "One"]
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 [100000L; (-1000L); (-29L); 2L; 8L; 1L; 9L; (-3L); 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 5L; 17L; 18L; 19L; 20L; 18L; 1L; (-2L); 14L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Two"; "One"; "One"]
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 [0L; 1L; 8L; 2L; 3L; 7L; 4L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; 2L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 [100000L; (-1000L); (-29L); 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 16L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 1L; 8L; 1L; 16L; 9L] ["Nine"; "Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Two"; "One"; "One"; "One"]
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 [1L; 2L; 3L; 4L; 5L; 6L; 8L; 8L; 6L] ["Eight"; "Eight"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 [100000L; (-1000L); 4L; 2L; 8L; 9L; 3L; 7L; 100000L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 17L; 12L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 [1L; 1L; 8L; 2L; 3L; 13L; 7L; 5L; 19L; 6L; 7L; 8L; 9L; 10L; 7L; 13L; 12L; 7L; 3L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 [9L; 8L; 8L; 8L; 4L; 3L; 2L; 1L; 2L; 2L] ["Nine"; "Eight"; "Eight"; "Eight"; "Four"; "Three"; "Two"; "Two"; "Two"; "One"]
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 [1L; 18L; 1L; 2L; 3L; 3L; 4L; 4L; 5L; 17L; 6L; (-20L); (-30L); 7L; 8L; 9L; 1L; 7L; 6L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 [10L; 0L; 10L; 11L; 12L; 13L; (-1000L); (-7L); 16L; (-1L); (-5L); 20L; 25L; 13L; 30L; 100L; 300L; 20L; (-7L)] []
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 6L; (-10L); (-30L); 7L; 8L; 9L; 1L; 6L; (-10L); 3L; 3L; 5L; 9L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 [0L; 1L; 2L; 20L; 5L; 5L; 6L; 300L; 8L; 9L; 3L] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Three"; "Two"; "One"]
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 12L; 5L; 6L; (-10L); (-30L); 7L; 8L; 9L; 1L; 6L; (-10L); (-10L)] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 [1L; 3L; 100000L; 5L; 25L; 6L; 7L; (-20L); 9L; 3L; 4L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 [1L; 8L; 2L; 3L; 200L; 7L; 4L; 5L; 6L; 7L; 8L; 10L; 3L] ["Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 [100000L; (-30L); (-1000L); 2L; 8L; 0L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 1L; 8L; 14L; 18L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Two"; "One"]
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 [1L; 3L; 3L; 4L; 5L; 6L; 9L; 9L; 3L; 3L] ["Nine"; "Nine"; "Six"; "Five"; "Four"; "Three"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 [0L; 15L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 10L; 10L; 100L; 12L] []
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 [1L; 6L; 8L; 2L; 3L; 7L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; 6L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 [9L; 7L; 7L; 2L; 6L; 7L; 3L; 5L; 4L; 3L; 2L; 6L; 5L] ["Nine"; "Seven"; "Seven"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Three"; "Three"; "Two"; "Two"]
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 [0L; 10L; 11L; 12L; 13L; (-1000L); (-1L); (-5L); 20L; 25L; 30L; 100L; 300L; 20L] []
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 [1L; 1L; 2L; 2L; 2L; 3L; 3L; 5L; 5L; 6L; 8L; (-10L); (-20L); (-30L); 7L; 8L; 9L; 1L; 6L; (-10L); 2L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Three"; "Three"; "Two"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 [10L; 8L; 7L; 3L; 2L; 6L; 5L; 4L; 3L; 2L; 1L; 1L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 [9L; 8L; 8L; 8L; 4L; 3L; 2L; 1L; 2L] ["Nine"; "Eight"; "Eight"; "Eight"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 [100000L; (-1000L); 2L; 8L; 7L; 5L; 6L; 0L; 11L; 31L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 8L] ["Eight"; "Eight"; "Seven"; "Six"; "Five"; "Two"]
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 [100000L; (-30L); (-1000L); (-5L); 18L; 8L; 0L; 9L; 7L; 5L; 6L; 0L; 6L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 1L; 8L; 14L; 18L; 20L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "One"]
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 [1L; 3L; 3L; 5L; 6L; 7L; 8L; 9L; 3L; 7L; 9L; 7L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 [0L; (-8L); 11L; 12L; 13L; (-1000L); (-7L); 16L; (-1L); (-5L); 20L; 25L; 30L; 100L; 300L; 20L] []
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 4L; 3L; 7L; 5L; 6L; 1L; 11L; 13L; 14L; 15L; 16L; (-4L); 18L; 19L; 20L; 18L; 8L; 16L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"; "One"]
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 7L; 4L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 5L; 19L; 20L; 14L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Two"; "One"]
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 4L; 3L; 7L; 5L; 6L; 0L; 11L; 13L; 14L; 15L; 16L; (-4L); 18L; 19L; 20L; 18L; 7L; 8L; 0L; 7L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 [1L; 18L; 1L; 2L; 2L; 3L; 4L; (-8L); 4L; 5L; 5L; 6L; (-20L); (-30L); 7L; 8L; 9L; 1L; 3L; 6L; 18L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 4L; 3L; 7L; 5L; 6L; 1L; 11L; 13L; 14L; 15L; 16L; (-4L); 19L; 20L; 18L; 8L; 16L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"; "One"]
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 [(-29L); (-1000L); (-29L); 15L; 2L; 8L; 1L; 9L; (-3L); 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 5L; 17L; 19L; 20L; 18L; 1L; (-2L); 14L; (-29L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Two"; "One"; "One"]
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 [10L; 8L; 13L; 6L; 7L; 100L; 3L; 1L; 6L; 1L] ["Eight"; "Seven"; "Six"; "Six"; "Three"; "One"; "One"]
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 [(-3L); (-1L); (-2L); (-3L); (-4L); (-5L); (-7L); (-8L); (-9L); (-2L)] []
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 [9L; 8L; 7L; 2L; 8L; 4L; 3L; 100L; 2L; 1L; 8L; 2L] ["Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Four"; "Three"; "Two"; "Two"; "Two"; "One"]
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 [100000L; 2L; (-11L); 3L; 4L; 5L; 7L; 8L; 9L; (-10L); 6L; 2L; 10L; 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "Two"; "Two"]
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 [1L; 3L; 3L; 5L; 7L; 8L; 9L; 3L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Five"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 [3L; (-2L); 3L; 3L; 3L; 4L; 3L; 3L; 4L; (-3L); 3L] ["Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 [1L; 20L; 3L; 100000L; 5L; 25L; 6L; 7L; (-20L); 9L; 3L; 4L; 3L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 [1L; 3L; 3L; 4L; 5L; 6L; 7L; (-30L); 8L; 9L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 [1L; 3L; 3L; 4L; 4L; (-7L); 5L; 7L; (-20L); 9L; 9L; 3L; (-20L); 6L; (-20L)] ["Nine"; "Nine"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 [1L; 18L; 1L; 2L; 3L; 3L; 4L; 4L; 5L; 17L; (-20L); (-30L); 8L; 9L; 1L; 7L; 6L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 [0L; 10L; 11L; 12L; 13L; 14L; 15L; (-4L); 16L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 10L; 10L; 100L; 14L] []
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 [(-3L); (-1L); 0L; (-4L); (-5L); (-6L); (-7L); (-11L); (-8L); (-9L); (-5L)] []
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 [10L; 0L; 10L; 11L; 12L; 13L; (-1000L); (-7L); 16L; (-1L); (-5L); 20L; 13L; 30L; 100L; 300L; 20L; (-7L)] []
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 [10L; 8L; 13L; 6L; 7L; 100L; 3L; 1L; (-10L); 1L] ["Eight"; "Seven"; "Six"; "Three"; "One"; "One"]
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 [(-8L); 0L; 10L; 11L; 12L; 13L; 14L; 15L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; 13L; (-5L); 10L; 10L; 25L; 13L; (-1L)] []
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 [100000L; (-1000L); 2L; 8L; 7L; 5L; 6L; 0L; 11L; 31L; 14L; 12L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 8L] ["Eight"; "Eight"; "Seven"; "Six"; "Five"; "Two"]
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 [1L; 5L; 3L; 3L; 4L; 4L; (-7L); 5L; 7L; (-20L); 9L; 3L; (-20L); 6L; (-20L); 6L] ["Nine"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 [1L; 6L; 8L; 2L; 3L; 7L; 4L; 5L; 14L; 7L; 8L; 9L; 10L; 6L; 6L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 18L; 6L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 [1L; 3L; 3L; 31L; 5L; 6L; 8L; 9L] ["Nine"; "Eight"; "Six"; "Five"; "Three"; "Three"; "One"]
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 [1L; 7L; 3L; 3L; 4L; 5L; 25L; 6L; (-4L); 7L; 19L; 8L; 9L; 4L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 [100000L; (-1000L); 15L; 2L; 8L; 1L; 9L; 7L; 4L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 31L; 20L; 14L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Four"; "Two"; "One"]
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 [1L; 20L; 3L; 3L; 4L; 16L; 25L; 5L; 9L; 8L; 9L] ["Nine"; "Nine"; "Eight"; "Five"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 [1L; 2L; 17L; (-8L); (-7L); 7L; (-29L); 8L; 30L] ["Eight"; "Seven"; "Two"; "One"]
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 [(-8L); 0L; 10L; 11L; 13L; 14L; 15L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 10L; 10L; 25L; 200L] []
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 [1L; 2L; 3L; 4L; 5L; 6L; 8L; 8L; 9L; 10L] ["Nine"; "Eight"; "Eight"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 [1L; 1L; 2L; 100L; 2L; 3L; 3L; 4L; 4L; 7L; 5L; 5L; 6L; (-20L); (-29L); 6L; 8L; 9L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 [1L; 2L; 17L; 7L; (-8L); (-7L); 7L; 8L; 30L; 30L] ["Eight"; "Seven"; "Seven"; "Two"; "One"]
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 10L; 10L; 100L; 13L] []
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 [1L; 3L; 3L; 4L; 5L; 4L; 6L; 9L; 5L; 10L; 9L; 3L] ["Nine"; "Nine"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 [100000L; (-1000L); (-1L); 2L; 8L; 1L; 9L; 4L; 7L; 5L; 6L; 0L; 11L; 13L; 14L; 15L; 16L; (-4L); 18L; 19L; 20L; 18L; 3L; 19L; 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 [100000L; (-1000L); 1L; 8L; 7L; 5L; 6L; 0L; 11L; 31L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 8L] ["Eight"; "Eight"; "Seven"; "Six"; "Five"; "One"]
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 [1L; 2L; 3L; 5L; 6L; 8L; 8L; 3L] ["Eight"; "Eight"; "Six"; "Five"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 [18L; 1L; 3L; 3L; 7L; 4L; 4L; 5L; 5L; (-20L); (-30L); 7L; 8L; 9L; 1L; 3L] ["Nine"; "Eight"; "Seven"; "Seven"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "One"; "One"]
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 [100000L; (-1000L); 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Two"; "One"; "One"]
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 [10L; 8L; 7L; (-8L); 31L; 7L; 100L; 3L; 1L; 6L] ["Eight"; "Seven"; "Seven"; "Six"; "Three"; "One"]
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 [100000L; (-1000L); (-29L); 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 1L; 18L; 19L; 20L; 18L; 1L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Two"; "One"; "One"; "One"]
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 [9L; 8L; 7L; 8L; 4L; 3L; 2L; 1L; 2L; 2L; 2L] ["Nine"; "Eight"; "Eight"; "Seven"; "Four"; "Three"; "Two"; "Two"; "Two"; "Two"; "One"]
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 [1L; 300L; 3L; 4L; 5L; 7L; 4L; 9L] ["Nine"; "Seven"; "Five"; "Four"; "Four"; "Three"; "One"]
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 4L; 3L; 7L; 5L; 6L; 0L; 11L; 13L; 14L; 15L; 16L; (-4L); 19L; 19L; 20L; 18L; 7L; 8L; 0L; 7L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 [100000L; (-1000L); (-29L); 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 16L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 1L; 8L; 1L; 16L; 9L; 18L; 9L] ["Nine"; "Nine"; "Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Two"; "One"; "One"; "One"]
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 [1L; 2L; 17L; (-8L); (-7L); (-1000L); 8L; 30L; 8L; 17L] ["Eight"; "Eight"; "Two"; "One"]
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 [1L; 3L; 3L; 4L; 4L; 25L; 6L; 7L; 8L; 9L; 4L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Four"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 [1L; 3L; 4L; 4L; 5L; 6L; 7L; 8L; 9L; 3L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "One"; "One"]
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 [1L; 3L; 3L; 4L; 5L; 4L; 6L; 6L; 9L; 9L; 3L] ["Nine"; "Nine"; "Six"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 [1L; 1L; 8L; 2L; 3L; 13L; 7L; 5L; 19L; 6L; 7L; 8L; 9L; 10L; 7L; 13L; 7L; 7L; 7L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Three"; "Two"; "One"; "One"]
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 [1L; 2L; (-3L); 5L; 8L; 5L; 6L; 8L; 5L; 6L] ["Eight"; "Eight"; "Six"; "Six"; "Five"; "Five"; "Five"; "Two"; "One"]
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 [2L; 3L; 4L; 5L; 6L; 8L; 3L; 5L; 5L] ["Eight"; "Six"; "Five"; "Five"; "Five"; "Four"; "Three"; "Three"; "Two"]
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 [9L; 8L; 8L; 8L; 4L; 8L; 3L; 2L; 1L; 2L] ["Nine"; "Eight"; "Eight"; "Eight"; "Eight"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 [(-1L); 1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 6L; (-20L); (-30L); 300L; 8L; 9L; 1L; 3L; 5L; 3L; (-1L)] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 [3L; 3L; 100L; 3L; 3L; 3L; 3L; 3L; 2L; 3L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Two"]
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 [100000L; (-1000L); 1L; 8L; 7L; 5L; 6L; 0L; 11L; 31L; 12L; 13L; 14L; 15L; 16L; 17L; 19L; 3L; 8L] ["Eight"; "Eight"; "Seven"; "Six"; "Five"; "Three"; "One"]
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 [0L; 0L; 2L; 3L; 5L; 5L; 6L; 300L; 7L; 8L; 9L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Three"; "Three"; "Two"]
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 [1L; 2L; 4L; 5L; (-7L); 7L; 8L] ["Eight"; "Seven"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 [0L; 10L; 11L; 12L; 13L; (-1000L); (-7L); (-1L); (-5L); 18L; 25L; 30L; 100L; 300L; 20L; (-7L)] []
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 [10L; 0L; 10L; 11L; 13L; (-1000L); (-7L); 16L; (-1L); (-5L); 20L; 25L; 13L; 30L; 100L; 300L; 20L; (-7L)] []
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 [10L; 8L; 13L; 6L; 7L; (-20L); 100L; 5L; 3L; 1L; (-1L); 1L; 7L] ["Eight"; "Seven"; "Seven"; "Six"; "Five"; "Three"; "One"; "One"]
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 [1L; 2L; 17L; 8L; (-8L); (-7L); 7L; 8L; 30L; 30L] ["Eight"; "Eight"; "Seven"; "Two"; "One"]
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 14L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 12L; 5L; 6L; (-10L); (-30L); 6L; 8L; 9L; 1L; 6L; (-10L); (-10L)] ["Nine"; "Eight"; "Six"; "Six"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 [1L; 6L; 3L; 6L; 3L; 4L; 5L; 20L; 7L; 8L; 3L; 5L; 5L; 1L] ["Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Five"; "Four"; "Three"; "Three"; "Three"; "One"; "One"]
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 [0L; 10L; 11L; 12L; 13L; 14L; 11L; (-10L); 100L; 0L; (-1L); (-9L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 16L; 0L; 100L; (-9L)] []
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 [(-1L); (-2L); (-3L); (-4L); (-5L); (-20L); (-6L); (-7L); (-8L); (-9L); (-9L)] []
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 [8L; 1L; 2L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 8L; 9L; 1L; 3L; 4L; 1L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 [0L; 1L; 8L; 2L; 3L; 7L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; 8L] ["Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 [100000L; (-1000L); 4L; 2L; 8L; 1L; 4L; 3L; 7L; 5L; 6L; 0L; 11L; 13L; 14L; 15L; 16L; (-4L); 18L; 19L; 20L; 18L; 8L] ["Eight"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 [1L; 20L; 3L; 100000L; (-20L); 25L; 6L; 7L; (-20L); 9L; 3L; 4L; 3L] ["Nine"; "Seven"; "Six"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 [9L; 8L; 7L; 8L; 4L; 19L; 2L; 1L; 2L] ["Nine"; "Eight"; "Eight"; "Seven"; "Four"; "Two"; "Two"; "One"]
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 [100000L; (-1000L); 4L; 2L; 9L; 1L; 9L; 4L; 3L; 7L; 5L; 6L; 0L; 13L; 14L; 15L; 16L; (-4L); 18L; (-11L); 20L; 18L; 8L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 [100000L; 31L; 4L; 2L; 1L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 14L; 18L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 5L; 6L; (-10L); (-30L); 7L; 8L; 9L; 1L; 6L; (-10L); 3L; 3L; 5L; 9L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Three"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 [1L; 8L; 2L; 200L; 7L; 4L; 5L; 6L; 7L; 10L; 3L; 2L] ["Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 [(-1L); 1L; 7L; 2L; 3L; 20L; 11L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; 10L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 [3L; 0L; 3L; 3L; 3L; 3L; 3L; 3L; 3L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 [1L; 3L; 3L; 4L; 6L; 9L; 9L; 3L; 3L] ["Nine"; "Nine"; "Six"; "Four"; "Three"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 [1L; 10L; 1L; 2L; 2L; 3L; 3L; 4L; 12L; 5L; 6L; (-10L); (-30L); 8L; 9L; 1L; 6L; (-10L); (-10L); 5L] ["Nine"; "Eight"; "Six"; "Six"; "Five"; "Five"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 [9L; 8L; 3L; 2L; 6L; 5L; 4L; 3L; 2L; 1L; 1L] ["Nine"; "Eight"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 [1L; 1L; 2L; 2L; 3L; 2L; 4L; 7L; 5L; 5L; 6L; (-30L); 7L; (-4L); 8L; 8L; 6L; 1L; 2L] ["Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 [1L; 3L; 2L; 4L; 5L; 25L; 6L; 7L; 8L; 9L; 4L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 [9L; 8L; 8L; 8L; 4L; 3L; 2L; 2L; 2L] ["Nine"; "Eight"; "Eight"; "Eight"; "Four"; "Three"; "Two"; "Two"; "Two"]
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 [1L; 3L; 4L; 5L; 8L; 7L; (-3L); 12L; 8L; 9L; (-3L)] ["Nine"; "Eight"; "Eight"; "Seven"; "Five"; "Four"; "Three"; "One"]
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 [1L; 17L; 30L; 7L; 1L; (-20L); (-7L); 7L; 8L; 30L; 30L] ["Eight"; "Seven"; "Seven"; "One"; "One"]
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 [100000L; (-30L); (-1000L); (-5L); 18L; 8L; 0L; 9L; 7L; 5L; 6L; 0L; 6L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 8L; 14L; 18L; 20L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Six"; "Five"]
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 [1L; 2L; 4L; 5L; 8L; 5L; 6L; (-6L); 5L] ["Eight"; "Six"; "Five"; "Five"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 [3L; (-2L); 3L; 3L; 3L; 4L; 3L; 3L; (-3L); 3L; (-2L)] ["Four"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 [1L; 3L; 3L; 4L; 5L; 25L; 6L; 7L; (-20L); 9L; 7L; 3L] ["Nine"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 [100000L; (-1000L); 4L; 2L; 8L; 1L; 4L; 3L; 7L; 5L; 6L; 0L; 11L; 13L; 14L; 15L; (-5L); (-4L); 18L; 19L; 20L; 18L; 8L] ["Eight"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 [0L; 0L; 2L; 3L; 5L; 300L; 7L; 8L; 9L; 3L] ["Nine"; "Eight"; "Seven"; "Five"; "Three"; "Three"; "Two"]
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 [1L; 3L; 3L; 4L; 7L; 8L; 9L; 3L] ["Nine"; "Eight"; "Seven"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 [0L; 8L; 2L; 3L; 7L; 4L; 5L; 15L; 6L; (-30L); 7L; 8L; 9L; 10L; 7L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 [3L; 3L; 3L; 100L; 3L; 3L; 3L; 3L; 3L; 3L; 3L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 [9L; 8L; 7L; (-29L); 4L; 3L; 2L; 1L; 2L] ["Nine"; "Eight"; "Seven"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 [1L; 2L; 6L; 3L; 4L; 5L; 6L; 8L; 8L; 5L; 8L; 8L] ["Eight"; "Eight"; "Eight"; "Eight"; "Six"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 12L; 5L; 6L; (-10L); (-30L); 7L; 8L; 9L; 1L; 6L; (-10L); (-10L); 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 [1L; 3L; 3L; 4L; 5L; 25L; 6L; 7L; (-20L); 9L; 3L; 4L; 3L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 [1L; 5L; 3L; 4L; 5L; 6L; 8L; 8L; 9L; 10L] ["Nine"; "Eight"; "Eight"; "Six"; "Five"; "Five"; "Four"; "Three"; "One"]
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 [0L; 10L; 11L; 12L; 13L; 14L; 11L; 15L; 16L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 16L; 0L; 16L] []
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 [1L; 8L; 2L; 7L; 4L; 5L; 6L; 3L; 10L; 3L; 2L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 [1L; 3L; 4L; 4L; 25L; 6L; 7L; 8L; 9L; 4L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Four"; "Four"; "Three"; "One"]
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 [1L; 3L; 3L; 5L; 4L; 6L; 7L; 8L; 9L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 [10L; 8L; 7L; 3L; 2L; 6L; 5L; 1L; 4L; 3L; 1L; 1L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 [100000L; (-1000L); 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 11L; 100000L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Three"; "Two"; "One"]
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 [1L; 3L; 3L; 4L; 5L; 6L; 7L; 9L; 9L; 3L; 7L; 5L; 7L] ["Nine"; "Nine"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 [1L; 3L; 100000L; 5L; 25L; 6L; 7L; (-20L); 9L; 4L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Three"; "One"]
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 [1L; 3L; 3L; (-30L); 4L; (-7L); 5L; 7L; (-20L); 9L; 3L; (-20L); 6L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 [1L; 3L; 3L; 4L; 6L; 9L; 9L; 3L; 3L; 3L] ["Nine"; "Nine"; "Six"; "Four"; "Three"; "Three"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 [0L; 1L; 8L; 2L; 3L; 7L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; 8L; 0L; 1L] ["Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"; "One"]
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 [(-8L); 0L; 11L; 12L; 13L; 14L; 15L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 10L; (-9L); 25L] []
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 [1L; 3L; 11L; 4L; 4L; 25L; (-21L); 6L; 7L; (-20L); 9L; 3L; (-20L)] ["Nine"; "Seven"; "Six"; "Four"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 [0L; 1L; 8L; 2L; 3L; 13L; 1L; 7L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; 7L; 3L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 [200L; 3L; 100000L; 5L; 25L; 6L; 7L; (-20L); 9L; 4L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Three"]
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 [100000L; (-1000L); (-29L); 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 1L; 18L; 19L; 20L; 18L; 1L; 8L; 1L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Two"; "One"; "One"; "One"; "One"]
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; 12L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 10L; 10L; 100L] []
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 [100000L; (-1000L); 2L; 8L; 1L; 9L; 7L; 5L; (-5L); 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 1L; 18L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Two"; "One"; "One"]
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 [3L; (-2L); 3L; 3L; 3L; 100000L; 4L; 3L; 3L; 4L; (-3L); 3L] ["Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 [1L; 3L; 100000L; 5L; 25L; 9L; 6L; 7L; (-20L); 9L; 100000L; 3L; 4L] ["Nine"; "Nine"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 [100000L; 2L; 4L; 4L; 5L; 8L; 9L; 6L; 10L] ["Nine"; "Eight"; "Six"; "Five"; "Four"; "Four"; "Two"]
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; (-9L); 16L; 17L; 18L; 20L; 18L; 16L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 [1L; 3L; 3L; 4L; 4L; (-7L); 5L; (-1000L); 7L; (-20L); 9L; 3L; (-20L); 6L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 [(-3L); 1L; (-1L); 0L; (-4L); (-5L); (-6L); (-7L); (-8L); 1L; (-9L); 0L] ["One"; "One"]
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 [1L; 18L; 1L; 2L; 3L; 4L; (-8L); 4L; 5L; 5L; 6L; (-20L); (-30L); 7L; 8L; 9L; 1L; 3L; 6L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 [0L; 1L; 2L; 3L; 5L; 4L; 5L; 6L; 7L; 8L; (-4L); 8L] ["Eight"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 [100000L; (-1000L); 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 4L; 17L; 18L; 19L; 20L; 11L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 [(-1000L); 8L; 8L; 6L; (-4L); 5L; 4L; 3L; 2L; 13L; 5L; 8L] ["Eight"; "Eight"; "Eight"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 [8L; 1L; 2L; 2L; 2L; 2L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 8L; 9L; 1L; 3L; 1L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 5L; 6L; (-10L); (-30L); 7L; 8L; 9L; (-21L); 6L; (-10L); 3L; 3L; 5L; 9L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Three"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 [1L; 3L; 5L; 6L; 14L; 7L; 9L; 4L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Three"; "One"]
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 [1L; 2L; 3L; 4L; (-10L); 6L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 [0L; 10L; 11L; 12L; 14L; 16L; (-1L); (-5L); 20L; 10L; 30L; 25L; 200L; 300L] []
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 [1L; 1L; 2L; 2L; 1L; 4L; 16L; 3L; 2L; 4L; 4L; 5L; 5L; 6L; (-20L); (-30L); 7L; 8L; 9L; 1L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"; "One"]
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 [0L; 10L; 11L; (-6L); 12L; 13L; 14L; 15L; 16L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L)] []
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 [3L; 3L; 3L; 3L; 3L; 3L; 3L; 4L] ["Four"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 [1L; 2L; 2L; 4L; 5L; 6L; 7L; 8L; 9L; (-30L); 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Two"; "Two"; "One"]
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 [1L; 3L; 5L; 6L; 14L; 7L; 9L; 4L; 14L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Three"; "One"]
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 [1L; 3L; 4L; 5L; 25L; 6L; 7L; 8L; 9L; 4L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "One"]
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 [100000L; 2L; (-11L); 3L; 4L; 5L; 7L; 8L; 9L; (-10L); 6L; 2L; 20L; 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "Two"; "Two"]
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 [1L; (-1L); 4L; 4L; 24L; 25L; 6L; 7L; 8L; 9L; 4L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Four"; "Four"; "One"]
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 [1L; 3L; 4L; 4L; 25L; 6L; 8L; 7L; 8L; 9L; 4L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Four"; "Four"; "Four"; "Three"; "One"]
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 [3L; 100000L; (-1000L); 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 4L; 17L; 18L; 19L; 20L; 11L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 [0L; 15L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; 0L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; (-5L); 10L; 10L; 100L; 12L; 25L] []
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 [1L; 3L; 4L; 5L; 6L; 14L; 7L; 8L; 9L; 4L; 14L; 9L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "One"]
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 [3L; 100000L; (-1000L); 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 4L; 17L; 18L; 19L; 20L; 11L; 9L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 [(-1L); 1L; 2L; 2L; 3L; (-29L); 3L; 4L; 4L; 5L; 6L; (-10L); (-30L); 7L; 8L; 9L; 1L; 18L; 6L; (-10L); (-10L)] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 7L; 5L; 6L; 0L; 11L; 20L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 18L; 14L; 15L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 [1L; 20L; 3L; 3L; 4L; 5L; 25L; 5L; (-21L); 0L; 9L] ["Nine"; "Five"; "Five"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 7L; 5L; 5L; 6L; (-20L); (-29L); 8L; (-1L); 9L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 [10L; 7L; 7L; 3L; 2L; 6L; 5L; 1L; 4L; 3L; 1L; 1L] ["Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 [1L; 3L; 3L; 5L; 19L; 6L; 7L; 8L; 9L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Three"; "Three"; "Three"; "One"]
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 [9L; 8L; 7L; 8L; 4L; (-5L); 9L; 1L; 2L] ["Nine"; "Nine"; "Eight"; "Eight"; "Seven"; "Four"; "Two"; "One"]
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 10L; 17L; 18L; 19L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 [2L; 71L; 1L; 64L; 90L; 24L; 41L] ["Two"; "One"]
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 [(-1L); (-2L); (-3L); (-4L); (-5L); (-20L); (-6L); (-10L); (-7L); (-8L); (-9L); (-9L); (-9L); (-5L)] []
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 [1L; 8L; 3L; 7L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; 3L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "One"]
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 [14L; 25L; 19L; 31L] []
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 [(-5L); 0L; 11L; 20L; 100L] []
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 [9L; 4L; 3L; 1L; 1L; 9L; 2L; 8L; 6L; 5L; 7L; 2L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 [7L] ["Seven"]
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 [100000L; 25L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 [9L; 8L; 7L; 6L; 5L; 4L; 3L; 2L; 9L; 1L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 [0L; 1L; 2L; 3L; 4L; (-3L); 6L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 [9L; 8L; 7L; 6L; 5L; 4L; 4L; 4L; 2L; 9L; 1L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Four"; "Two"; "One"]
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 6L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 [10L; 8L; 7L; 6L; 5L; 4L; 3L; 2L; 1L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 [3L; 3L; 3L; 3L; 3L; 3L; 3L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 [0L; 10L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L] []
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L; 13L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 [9L; 8L; 7L; 6L; 5L; 7L; 4L; 14L; 2L; 9L; 1L; 1L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 [9L; 8L; 7L; 6L; 5L; 7L; 4L; (-2L); 14L; 2L; 9L; 1L; 1L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 [9L; 8L; 7L; 5L; 7L; 4L; (-2L); 14L; 2L; 9L; (-1000L); 1L; 1L; 14L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 [1L; 1L; 2L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 100000L; 25L; 30L; 100L; 200L; 300L] []
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 [0L; 10L; 11L; 12L; 17L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L] []
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 [1L; 1L; 2L; 2L; 3L; 100L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 8L; 9L; 1L; (-30L); 5L] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 [1L; 2L; 2L; 3L; 100L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 8L; 9L; 1L; (-30L); 5L] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 [9L; 7L; 6L; 5L; 7L; 4L; (-2L); 14L; 2L; 9L; 1L; 1L] ["Nine"; "Nine"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 [1L; 2L; 100L; 4L; 5L; 6L; 101L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 [1L; 2L; 3L; 4L; 5L; 6L; (-2L); 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 [9L; 8L; 7L; 6L; 5L; 7L; 4L; 14L; 9L; 1L; 1L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "One"; "One"]
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 [9L; 8L; 7L; 6L; 5L; 7L; 14L; 4L; 14L; 2L; 9L; 1L; 1L; 14L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 [3L; 3L; 3L; 3L; 200L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 7L; 9L; 1L] ["Nine"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 100000L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 [3L; 1L; 1L; 2L; 18L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 [0L; 1L; 2L; 3L; 4L; (-3L); (-4L); 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); (-30L); 7L; 9L; 1L] ["Nine"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; 2L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; 2L; (-10L); 16L; (-30L); 7L; 8L; 9L; (-30L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"]
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 [3L; 3L; 3L; 3L; 200L; 3L; 200L] ["Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 [8L; 7L; 6L; 5L; 7L; 4L; 14L; 9L; 1L; 1L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "One"; "One"]
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 6L] ["Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 [0L; 1L; 2L; 3L; 4L; 5L; 6L; 3L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 [3L; 3L; 3L; (-1000L); 3L; 3L; 3L; 3L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 [1L; 1L; (-29L); 2L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L; 16L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 101L; 200L; 300L] []
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 [9L; 8L; 7L; 6L; 5L; 4L; 4L; 4L; 2L; 9L; 1L; 4L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Four"; "Four"; "Two"; "One"]
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 [200L; 8L; 7L; 6L; 5L; 4L; 3L; 2L; 0L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 [3L; 1L; 1L; 2L; 18L; 14L; 3L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 [200L; 8L; 7L; 6L; 5L; 4L; (-10L); 2L; 0L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"]
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-20L); (-30L); 7L; 7L; 9L; 1L] ["Nine"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 100000L; 25L; 30L; 200L; 300L] []
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 [10L; 8L; 7L; 6L; 5L; 4L; 3L; 2L; 1L; 1L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"; "One"]
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 [0L; 1L; 2L; 3L; 4L; (-3L); (-4L); 7L; (-4L); 8L; 9L; 10L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 [1L; 2L; 3L; 4L; 18L; 6L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 [3L; 1L; 1L; 2L; 18L; 14L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 [1L; 1L; 2L; 2L; 3L; 100L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); (-5L); 8L; 9L; 1L; (-30L); 5L] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-20L); (-30L); 7L; 9L; 1L] ["Nine"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 [0L; 10L; 11L; 12L; 14L; 15L; 16L; (-1L); (-5L); 21L; 20L; 25L; 30L; 100L; 200L; 300L] []
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 [0L; 21L; 2L; 3L; 4L; (-3L); (-4L); 7L; (-4L); 8L; 9L; 10L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Four"; "Three"; "Two"]
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 [3L; 1L; 2L; 18L; 14L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L; 9L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 [9L; 8L; 7L; 6L; 5L; 4L; 3L; 2L; 9L; 1L; 8L] ["Nine"; "Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 6L; 2L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 [1L; 2L; 100L; 4L; 5L; 6L; 1L; 101L; 7L; 8L; 9L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 [1L; 4L; 2L; 3L; (-1000L); 0L; 5L; 6L; 7L; 8L; 9L; 6L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 [3L; 1L; 2L; 18L; 14L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L; 9L; 1L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 [9L; 8L; 7L; 6L; 5L; 4L; 3L; (-9L); 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "One"]
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 [0L; 1L; 2L; 3L; 3L; (-3L); 6L; 7L; 8L; 9L; 10L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 [1L; 2L; 100L; 4L; 5L; 6L; 1L; 101L; 7L; 8L; (-1L); 9L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 4L; 6L] ["Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 [9L; 8L; 7L; 6L; 5L; 4L; 4L; 4L; 2L; 18L; 9L; 1L; 4L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Four"; "Four"; "Two"; "One"]
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 [(-1L); 9L; 8L; 7L; 5L; 7L; 4L; (-2L); 2L; 9L; (-1000L); 1L; 1L; 14L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 [100000L; 25L; (-1000L); 4L; 2L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 200L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 [9L; 8L; 7L; 5L; 7L; 4L; (-2L); 14L; 2L; 9L; (-1000L); 1L; 1L; 14L; 8L] ["Nine"; "Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 [(-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-5L); (-8L); (-9L)] []
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 [1L; 2L; 200L; 100L; 4L; 5L; 6L; 101L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 [1L; 1L; 2L; 2L; 3L; 3L; 4L; (-30L); 4L; 5L; 5L; 6L; 2L; (-10L); 16L; (-30L); 7L; 8L; 9L; (-30L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"]
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 [1L; 1L; 2L; 2L; 3L; 3L; 5L; 4L; 4L; 100L; 5L; 5L; 6L; 2L; (-10L); 16L; (-30L); 7L; 8L; 9L; (-30L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"]
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 [3L; 1L; 2L; 18L; 14L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 11L; 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 14L; 16L; 17L; 18L; 19L; 100000L; 20L; 17L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 [0L; 1L; 2L; 3L; 4L; 5L; (-3L); 6L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 [9L; 8L; 7L; 6L; 5L; 4L; 3L; 2L; 6L; 9L; 1L; 2L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 [9L; 8L; 7L; 6L; 5L; 4L; 3L; 2L; 1L; 4L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 [3L; 1L; 1L; 2L; 18L; 14L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 3L; 8L; 9L; 1L; (-30L); 12L; 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 [8L; 7L; 7L; 6L; 5L; 7L; 4L; 14L; 9L; 1L; 1L] ["Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "One"; "One"]
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 [3L; 1L; 2L; 18L; 14L; 3L; 4L; 4L; 5L; 6L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 11L; 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 [0L; 30L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L] []
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-19L); (-30L); 7L; 9L; 1L] ["Nine"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 [(-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-6L); (-7L); (-8L); (-9L)] []
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 [1L; 1L; 2L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L; 9L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 [(-1L); 9L; 8L; 7L; 5L; 17L; 4L; (-2L); 2L; 9L; (-1000L); 1L; 1L; 14L] ["Nine"; "Nine"; "Eight"; "Seven"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 [300L; 10L; 8L; 7L; 6L; 6L; 5L; 4L; 3L; 2L] ["Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 [9L; 8L; 3L; 7L; 6L; 5L; 4L; 4L; 4L; 2L; 9L; 1L; 4L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 [9L; 8L; 7L; 6L; 5L; 4L; 4L; 4L; 2L; 9L; 1L; 4L; 2L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Four"; "Four"; "Two"; "Two"; "One"]
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 [1L; 2L; 2L; 3L; 100L; 4L; 4L; 5L; 5L; 6L; (-10L); 17L; (-30L); 8L; 9L; 1L; (-30L); 5L; 0L] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 [3L; 1L; 1L; 2L; 18L; 14L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L; 16L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 [3L; 1L; 2L; 14L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L; 9L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 [2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 [1L; 2L; 3L; 4L; 12L; 5L; 6L; 7L; 8L; 9L; 6L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 [9L; 8L; 7L; 6L; 5L; 4L; 3L; (-9L); 1L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "One"]
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 [0L; 1L; 2L; 3L; 4L; 5L; 6L; 14L; 3L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 [2L; 10L; 8L; 7L; 6L; 6L; 5L; 4L; 3L; 2L] ["Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "Two"]
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 [2L; 3L; 4L; 5L; 6L; (-2L); 7L; 8L; 9L; (-3L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 [9L; 6L; 7L; 6L; (-19L); 7L; 4L; (-2L); 14L; 2L; 9L; 1L; 1L; (-2L)] ["Nine"; "Nine"; "Seven"; "Seven"; "Six"; "Six"; "Four"; "Two"; "One"; "One"]
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 [9L; 8L; 7L; 6L; 5L; 4L; 14L; 9L; 1L; 1L; 8L] ["Nine"; "Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "One"; "One"]
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 [(-9L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L)] []
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-20L); (-30L); (-30L); 7L; 9L; 1L] ["Nine"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 [3L; 3L; 3L; (-1000L); 3L; 2L; 3L; 3L; 3L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Two"]
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 [1L; 1L; 2L; 3L; 3L; 3L; 4L; 4L; 5L; 6L; 2L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 [12L; 8L; 7L; 6L; 5L; 6L; 4L; 14L; 2L; 9L; 1L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 [3L; 3L; 300L; 3L; 3L; 200L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 [1L; 1L; 3L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 5L; (-30L); 7L; 8L; 9L; 1L; (-30L); 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 [0L; 1L; 2L; (-9L); 4L; 5L; 6L; 14L; 3L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 10L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 [10L; 8L; 7L; 6L; 4L; 3L; 2L; 1L; 1L] ["Eight"; "Seven"; "Six"; "Four"; "Three"; "Two"; "One"; "One"]
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 [3L; 1L; 2L; 18L; 14L; 3L; 4L; 4L; 5L; 6L; (-1000L); 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 11L; 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-6L); (-5L); 20L; 25L; 30L; 101L; 200L; 300L] []
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 [8L; 7L; 6L; 5L; 7L; (-7L); 4L; 14L; 9L; 1L; 1L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "One"; "One"]
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 [8L; 7L; 6L; 4L; 7L; (-7L); 4L; 14L; 9L; 1L; 1L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Four"; "Four"; "One"; "One"]
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 [1L; 2L; 3L; 4L; (-3L); 6L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 [0L; 21L; 2L; (-4L); 3L; 4L; (-3L); (-4L); 7L; (-4L); 8L; 9L; 10L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Four"; "Three"; "Two"]
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 [9L; 6L; 7L; 6L; (-19L); 7L; 4L; (-2L); 14L; 2L; 9L; 1L; 1L; (-2L); 7L] ["Nine"; "Nine"; "Seven"; "Seven"; "Seven"; "Six"; "Six"; "Four"; "Two"; "One"; "One"]
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 [(-1L); 9L; 8L; 7L; 5L; 4L; (-2L); 2L; 9L; (-1000L); 1L; 1L; 14L] ["Nine"; "Nine"; "Eight"; "Seven"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 [1L; 4L; 5L; 2L; 3L; (-1000L); 0L; 5L; 6L; 7L; 8L; 6L] ["Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 [3L; 5L; 1L; 2L; 18L; 14L; 3L; 4L; 4L; 5L; 6L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; 11L; 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 [9L; 8L; 7L; 6L; 16L; 4L; 3L; 2L; 6L; 9L; 1L; 2L; 6L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Six"; "Six"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 [0L; 1L; 2L; 3L; 4L; 5L; 6L; 3L; 7L; 8L; 9L; 10L; 0L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 [3L; 3L; 3L; 300L; 3L; 3L; 200L; 100000L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 [2L; 3L; 4L; 5L; 6L; 7L; 8L; 10L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 [8L; 8L; 7L; 6L; 5L; 4L; 3L; 2L; 6L; 9L; 1L; 2L; 5L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 [9L; 8L; 7L; 6L; 5L; 4L; 3L; (-9L); (-1000L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"]
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 [0L; 2L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-6L); (-5L); 20L; 25L; 30L; 101L; 200L; 300L] ["Two"]
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 [100000L; 25L; (-1000L); 2L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 200L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 [9L; 7L; 6L; 5L; 4L; 3L; 2L; 1L; 4L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 [3L; 3L; 3L; (-1000L); 3L; 3L; 3L; 4L; 3L] ["Four"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 [0L; 30L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; 301L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; 12L] []
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 [9L; 8L; 7L; 5L; 7L; (-3L); 4L; 14L; 2L; 9L; 1L; 1L; 14L; 1L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Five"; "Four"; "Two"; "One"; "One"; "One"]
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 [8L; 7L; 7L; 6L; 5L; 7L; 4L; 14L; 9L; 1L; 0L] ["Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "One"]
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 [2L; 100L; 1L; 4L; 5L; 6L; 101L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 [(-1L); (-2L); (-3L); (-4L); (-6L); (-6L); (-7L); (-8L); (-9L); (-6L)] []
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 [0L; 1L; 2L; 3L; 3L; (-3L); 6L; 7L; 8L; 9L; 10L; 7L; 6L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Six"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 [100000L; 25L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 16L; 17L; 18L; 19L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 [0L; 1L; 2L; 3L; 4L; 7L; 5L; 6L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 [1L; 1L; 2L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L; 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 [1L; 1L; 2L; 2L; 3L; 3L; 4L; (-30L); 4L; 5L; 5L; 6L; 2L; (-10L); 16L; 0L; (-30L); 7L; 8L; 9L; (-30L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"]
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 [(-1L); (-2L); (-5L); (-6L); (-5L); (-1000L); (-8L); (-9L)] []
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 [3L; 1L; 1L; 2L; 18L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-30L); 7L; 8L; 9L; 1L; (-30L); 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 [9L; 8L; 7L; 5L; 7L; (-3L); 4L; 14L; 2L; 3L; 1L; 1L; 14L; 1L] ["Nine"; "Eight"; "Seven"; "Seven"; "Five"; "Four"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 [9L; 8L; 7L; 5L; 7L; 4L; (-2L); 14L; 2L; 9L; 10L; (-1000L); 100L; 1L; 14L; 1L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 [1L; 1L; 2L; 2L; 6L; 3L; 3L; 4L; (-30L); 4L; 5L; 5L; 6L; 2L; (-10L); 16L; (-30L); 7L; 8L; 9L; (-30L)] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"]
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 [0L; 21L; 2L; 3L; 4L; (-3L); (-4L); 7L; (-4L); 8L; 8L; 9L; 10L; 8L] ["Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Four"; "Three"; "Two"]
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; 2L; (-10L); 16L; 7L; 8L; 9L; 1L; (-30L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 [1L; 1L; 2L; 2L; 3L; 3L; 4L; (-30L); 4L; 5L; 5L; 6L; 2L; (-10L); 16L; 0L; (-30L); 301L; 7L; 8L; 9L; (-30L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"]
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 9L; 1L; 4L] ["Nine"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 [0L; 21L; 2L; (-4L); 3L; 4L; (-3L); (-4L); 7L; (-4L); 8L; 9L; 10L; 8L; 21L] ["Nine"; "Eight"; "Eight"; "Seven"; "Four"; "Three"; "Two"]
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 [1L; 1L; 2L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L; 9L; 8L] ["Nine"; "Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 [2L; 100L; 1L; 4L; 5L; 9L; 6L; 101L; 7L; 8L; 9L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 [9L; 8L; 8L; 6L; 5L; 4L; 3L; (-9L); (-1000L); 9L] ["Nine"; "Nine"; "Eight"; "Eight"; "Six"; "Five"; "Four"; "Three"]
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 [100000L; 25L; 15L; (-1000L); 2L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 200L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 [0L; 1L; 2L; 3L; 3L; 6L; 7L; 8L; 9L; 10L; 7L; 6L; 2L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Six"; "Three"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 [0L; 10L; (-30L); 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 100000L; 25L; 30L; 200L; 300L] []
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 [9L; 7L; 6L; 5L; 7L; 4L; 14L; 2L; 9L; 1L] ["Nine"; "Nine"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 [1L; 2L; 100L; 4L; 5L; 6L; 7L; 101L; 7L; 8L; 9L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 [0L; 12L; 10L; 11L; 12L; 17L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L] []
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 [3L; 1L; 2L; 18L; 14L; 3L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 [0L; 10L; 7L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 101L; 200L; 200L] ["Seven"]
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 [100000L; 25L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 16L; 17L; 18L; 19L; 20L; 100000L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 [(-8L); 1L; 2L; 18L; 14L; 3L; 4L; 4L; 5L; 5L; (-10L); 16L; (-30L); 7L; 8L; 9L; 3L; 1L; (-30L); 11L; 5L] ["Nine"; "Eight"; "Seven"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 [0L; 1L; (-9L); 2L; 3L; 4L; 5L; 6L; 3L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 [9L; 8L; 8L; 6L; 5L; 4L; (-9L); (-1000L); 9L] ["Nine"; "Nine"; "Eight"; "Eight"; "Six"; "Five"; "Four"]
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 [8L; 7L; 6L; 5L; 4L; 3L; 2L; 1L; 4L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 [1L; 1L; 3L; 2L; 0L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 5L; (-30L); 7L; 8L; (-30L); 3L] ["Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 [1L; 1L; 2L; 2L; 3L; 100L; 4L; 6L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); (-5L); 8L; 9L; 1L; (-30L); 5L] ["Nine"; "Eight"; "Six"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 [9L; 8L; 7L; 5L; 7L; 4L; (-2L); 14L; 2L; 9L; 10L; (-1000L); 100L; 1L; 13L; 1L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 [0L; 21L; 2L; 11L; 4L; (-3L); (-4L); 7L; (-4L); 8L; 9L; 10L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Four"; "Two"]
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 [9L; 10L; 8L; 7L; 6L; 5L; 4L; 3L; 10L; 2L; 1L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"; "One"]
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 [8L; 7L; 6L; 5L; 7L; 4L; 14L; 9L; 12L; 1L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "One"]
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 [5L; 9L; 8L; 7L; 6L; 16L; 4L; 3L; 2L; 6L; 9L; 1L; 2L; 6L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 [1L; 1L; 2L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 0L; 9L; 1L; (-30L); 5L; 9L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L; 300L; 14L] []
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 [0L; 1L; (-9L); 2L; 3L; 4L; 5L; 6L; 3L; 7L; 8L; 9L; 10L; (-9L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 [(-1L); (-2L); (-3L); (-5L); (-5L); (-6L); (-7L); (-8L)] []
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 [(-9L); 0L; (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L)] []
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 [1L; 1L; 2L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L; 9L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 [5L; 9L; 8L; 7L; 6L; 5L; 4L; 14L; 9L; 1L; 1L; 8L; 8L] ["Nine"; "Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "One"; "One"]
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 [200L; 8L; 7L; 6L; 5L; 7L; 4L; 3L; 2L; 0L] ["Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 [9L; 8L; 7L; 6L; 5L; 7L; 14L; 4L; 14L; 2L; 9L; 1L; 1L; 14L; 6L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 100000L; 25L; 200L; 300L] []
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 [2L; 3L; 4L; (-3L); 6L; 7L; 7L; 9L; 10L] ["Nine"; "Seven"; "Seven"; "Six"; "Four"; "Three"; "Two"]
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 [10L; 8L; 7L; 6L; 5L; 3L; 3L; 2L; 1L] ["Eight"; "Seven"; "Six"; "Five"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 [1L; 1L; 2L; 14L; 2L; 3L; 3L; 6L; 4L; 5L; 5L; (-5L); 6L; 5L; (-10L); 16L; (-29L); (-30L); 7L; 8L; 9L; 1L; (-30L); 5L; 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Five"; "Five"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 [100000L; 25L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 [100000L; 25L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; (-30L); 12L; 14L; 15L; 16L; 17L; 18L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 [1L; 2L; 4L; 18L; 6L; 7L; 9L] ["Nine"; "Seven"; "Six"; "Four"; "Two"; "One"]
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 [0L; 10L; 11L; 12L; 14L; 15L; 16L; (-1L); (-5L); 21L; 20L; 25L; 30L; 8L; 100L; 200L; 300L] ["Eight"]
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 [(-1L); (-2L); (-3L); (-4L); (-6L); (-7L); (-8L); (-9L); (-6L)] []
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 [1L; 1L; 2L; 2L; 3L; 4L; (-30L); 4L; 5L; 5L; 6L; 2L; (-10L); 16L; 0L; (-30L); 301L; 7L; 8L; 9L; (-30L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Two"; "Two"; "Two"; "One"; "One"]
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 [9L; 1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 6L; 8L] ["Nine"; "Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 [1L; 1L; 2L; 2L; 3L; 3L; (-7L); 4L; 4L; 5L; 6L; 2L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 [9L; 8L; 13L; 6L; 7L; (-3L); 4L; 14L; 2L; 9L; 1L; 1L; 14L; 1L; (-3L)] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Four"; "Two"; "One"; "One"; "One"]
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 [8L; 7L; 6L; 4L; 7L; (-7L); 4L; 9L; 9L; 1L; 1L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Four"; "Four"; "One"; "One"]
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 [9L; 8L; 7L; 6L; 5L; 7L; 14L; 4L; 14L; 2L; 9L; 1L; 9L; 14L] ["Nine"; "Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 [9L; 8L; 7L; 5L; 4L; 4L; 4L; 2L; 1L] ["Nine"; "Eight"; "Seven"; "Five"; "Four"; "Four"; "Four"; "Two"; "One"]
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 6L; 6L] ["Eight"; "Seven"; "Six"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 [11L; 3L; 4L; (-1000L); 3L; 3L; 3L; 3L; 3L; (-1000L)] ["Four"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 [0L; 10L; 11L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 29L; 100L; 200L; 300L; 25L] []
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 [1L; 2L; 100L; 4L; 5L; 6L; 101L; 7L; 8L; 9L; 101L; 101L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 [9L; 8L; 8L; 6L; 5L; 4L; 3L; 2L; 1L; 4L; 7L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 [1L; 2L; 3L; 3L; (-3L); 6L; 7L; 8L; 9L; 10L; 7L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 [8L; 7L; 6L; 5L; 7L; (-7L); (-1L); 4L; 0L; (-6L); 14L; 9L; 25L; 1L; 1L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "One"; "One"]
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 [2L; 100L; 1L; 4L; 5L; 6L; 101L; 7L; 8L; 9L; 4L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Two"; "One"]
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 [8L; 7L; 7L; 6L; 5L; 7L; 4L; 14L; 9L; 1L; 0L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "One"]
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 [100000L; 25L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 8L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 16L; 17L; 18L; 19L; 20L; 100000L; 9L] ["Nine"; "Nine"; "Eight"; "Eight"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 [1L; 2L; 3L; 4L; 18L; 7L; 7L; 8L; 9L] ["Nine"; "Eight"; "Seven"; "Seven"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 4L; (-30L); 5L; (-10L); 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"]
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 [12L; 1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 7L; 9L; 1L] ["Nine"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 [200L; 8L; 7L; 6L; 5L; 7L; 4L; 21L; 2L] ["Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"]
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 [1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 7L; 9L; 1L] ["Nine"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 [0L; 10L; 11L; 12L; 15L; 16L; (-1L); (-5L); 21L; 20L; 25L; 30L; 8L; 100L; 200L; 300L] ["Eight"]
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 [9L; 8L; 7L; 6L; 5L; 7L; (-2L); 14L; 9L; 1L; 1L; 5L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "One"; "One"]
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 [12L; 8L; 7L; 6L; 5L; 6L; 4L; 14L; 2L; 9L; 1L; 1L; 4L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Four"; "Two"; "One"; "One"]
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 [1L; 1L; 2L; 2L; 3L; 3L; (-7L); 4L; 4L; 5L; 6L; 2L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 [8L; 7L; 7L; 5L; 5L; 7L; 4L; 14L; 9L; 1L; 0L] ["Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Five"; "Five"; "Four"; "One"]
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 [9L; 8L; 7L; 5L; 7L; (-3L); 4L; 14L; 2L; 9L; 1L; 1L; 14L; 1L; 3L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Five"; "Four"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 [4L; 1L; 2L; 2L; 3L; 100L; 4L; 4L; 5L; 5L; 6L; (-10L); 17L; (-30L); 8L; 9L; 1L; (-30L); 5L; 0L] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Four"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 [(-1L); 9L; 8L; 7L; 5L; 17L; 4L; (-2L); 2L; 9L; (-1000L); 1L; 1L; 14L; 9L] ["Nine"; "Nine"; "Nine"; "Eight"; "Seven"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 [1L; 2L; 3L; 3L; (-3L); 4L; 6L; 7L; 8L; 9L; 10L; 7L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 [9L; 7L; 6L; 5L; 4L; 3L; 2L; 1L; 4L; 9L] ["Nine"; "Nine"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 [9L; 7L; 6L; 5L; 6L; 4L; 3L; 2L; 1L; 4L] ["Nine"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 [0L; 2L; 10L; 11L; 13L; 14L; 15L; 16L; (-1L); (-6L); (-5L); 20L; 25L; 30L; 101L; 200L; 300L] ["Two"]
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 [3L; 1L; 2L; 18L; 14L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 [8L; 7L; 6L; 4L; 7L; (-7L); 4L; 9L; 9L; 1L; 1L; 9L] ["Nine"; "Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Four"; "Four"; "One"; "One"]
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 [0L; 30L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 100L; 200L] []
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 [9L; 8L; 7L; 6L; 5L; 4L; 3L; 1L; 4L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "One"]
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 [9L; 8L; 7L; 6L; 5L; 7L; 14L; 4L; 14L; 2L; (-2L); 1L; 9L; 14L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 6L; 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 6L; 5L; 2L; 6L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 [8L; 7L; 5L; 4L; 4L; 4L; 2L; 1L] ["Eight"; "Seven"; "Five"; "Four"; "Four"; "Four"; "Two"; "One"]
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 [9L; 7L; 6L; 5L; 7L; 4L; (-2L); 14L; 2L; 9L; 1L; 2L] ["Nine"; "Nine"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "Two"; "One"]
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 [1L; 4L; 5L; 2L; 3L; (-1000L); 5L; 6L; 7L; 8L; (-19L); 6L] ["Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 [3L; 3L; 300L; 3L; 3L; 2L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Two"]
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 [1L; 1L; 2L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 13L; (-10L); 16L; 7L; 8L; 9L; 1L; (-30L); 5L; 9L; 16L] ["Nine"; "Nine"; "Eight"; "Seven"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 [3L; 3L; 3L; 300L; 3L; 3L; 200L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 [8L; 7L; 6L; 5L; 7L; (-7L); 4L; 14L; 9L; 1L; 0L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "One"]
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 [9L; 8L; 6L; 5L; 4L; 3L; 2L; 8L; 1L] ["Nine"; "Eight"; "Eight"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 [1L; 1L; (-6L); 2L; 14L; 2L; (-9L); 3L; 3L; 18L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 0L; 9L; 1L; (-30L); 5L; 9L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 [1L; 1L; 2L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-9L); 15L; 5L; 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 101L; 17L; 18L; 19L; 20L; 13L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); 20L; 25L; 13L; 30L; 101L; 200L; 300L] []
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 [10L; 8L; 7L; 6L; 5L; 3L; (-4L); 2L; 1L] ["Eight"; "Seven"; "Six"; "Five"; "Three"; "Two"; "One"]
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 [9L; 8L; 5L; 4L; 3L; 2L; 8L; 1L; 4L] ["Nine"; "Eight"; "Eight"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 [1L; 1L; 2L; 5L; 2L; 3L; 100L; 4L; 6L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); (-5L); 8L; 9L; 1L; (-30L); 5L] ["Nine"; "Eight"; "Six"; "Six"; "Five"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 [(-1L); (-2L); (-3L); 18L; (-4L); (-5L); (-6L); (-6L); (-7L); (-8L); (-9L)] []
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 [1L; 1L; 2L; 2L; 3L; 100L; 4L; 4L; 5L; 5L; 6L; (-10L); 1L; 16L; (-30L); (-5L); 8L; 9L; 1L; (-30L); 5L] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Two"; "Two"; "One"; "One"; "One"; "One"]
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 [1L; 4L; 5L; 2L; 3L; (-1000L); 5L; 6L; 7L; 8L; 6L] ["Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 [1L; 2L; 3L; 4L; 18L; 7L; 7L; 9L; 9L] ["Nine"; "Nine"; "Seven"; "Seven"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 [9L; 7L; 7L; 6L; 7L; 14L; 9L; 1L; 1L; 7L] ["Nine"; "Nine"; "Seven"; "Seven"; "Seven"; "Seven"; "Six"; "One"; "One"]
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); (-10L); 8L; 9L; 4L; (-30L); 5L; (-10L); 2L] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"]
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 [1L; 1L; 2L; 2L; 3L; 4L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 4L; (-30L); 5L; (-10L); 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"]
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 [9L; 10L; 8L; 7L; 6L; 5L; 4L; 3L; 10L; 2L; 1L; 1L; 4L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"; "One"]
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 [1L; 2L; 3L; 4L; 5L; 6L; 6L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-6L); (-5L); 20L; 25L; 30L; 200L; 300L] []
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 [3L; 1L; 2L; 18L; 14L; 3L; 4L; 4L; 5L; (-30L); 6L; (-1000L); 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 11L; 5L; 5L; (-30L)] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 [9L; 8L; 7L; 6L; 5L; 7L; 14L; 4L; 14L; 2L; 9L; (-2L); 1L; 9L; 14L] ["Nine"; "Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 [(-1L); 3L; 3L; (-1000L); 3L; 3L; 3L; 3L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 [3L; 3L; 3L; 3L; (-1000L); 200L; 3L; 3L] ["Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-20L); (-30L); 7L; 7L; (-20L); 9L; 1L] ["Nine"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 [1L; 1L; 2L; 3L; 3L; 3L; 4L; 4L; 5L; 6L; 2L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 [9L; 8L; 7L; 5L; 4L; 4L; 4L; 18L; 1L; 5L] ["Nine"; "Eight"; "Seven"; "Five"; "Five"; "Four"; "Four"; "Four"; "One"]
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 [1L; 2L; 100L; 4L; 5L; 6L; 1L; 101L; 7L; 8L; 9L; 25L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 [0L; 14L; 10L; 7L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 101L; 200L; 200L] ["Seven"]
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 [8L; 7L; 6L; 5L; 7L; (-7L); 4L; 14L; 9L; 1L; (-2L)] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "One"]
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 [12L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 7L; 9L; 1L] ["Nine"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 [0L; 10L; 11L; 13L; (-1L); 15L; 16L; (-1L); (-5L); 20L; 25L; 29L; 100L; 200L; 300L; 25L] []
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 [3L; 1L; 1L; 2L; 18L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-30L); 7L; 8L; 9L; 1L; (-30L); 5L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 [9L; 8L; 17L; 6L; 5L; 4L; 3L; 2L; 8L; 1L] ["Nine"; "Eight"; "Eight"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 [9L; 8L; 7L; 6L; 5L; 7L; 14L; 4L; 14L; 2L; 9L; (-2L); 1L; 9L; 14L; 9L] ["Nine"; "Nine"; "Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-6L); (-5L); 20L; 25L; 30L; 200L; 300L; (-5L)] []
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 [8L; 7L; 6L; 5L; 7L; (-7L); 4L; 14L; 4L; 9L; 1L; 1L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Four"; "One"; "One"]
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 [100L; 2L; 10L; 8L; 7L; 6L; 6L; 5L; 4L; 3L; 2L] ["Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "Two"]
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 [1L; 2L; 100L; 3L; 5L; 6L; 7L; 101L; 7L; 8L; 9L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Three"; "Two"; "One"]
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 [0L; 14L; 10L; 7L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 101L; 200L; 200L; 12L; (-5L)] ["Seven"]
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 [1L; 1L; 2L; 2L; 3L; 3L; 4L; (-30L); 4L; 5L; 5L; 6L; 2L; (-10L); 16L; 0L; (-30L); 1L; 7L; 8L; 9L; (-30L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 [100000L; 25L; (-1000L); 4L; 14L; 2L; 8L; (-1L); 1L; 9L; 3L; 7L; 5L; 6L; 0L; (-30L); 12L; 14L; 15L; 16L; 17L; 18L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 [1L; 1L; 2L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L; 9L; 8L; 5L] ["Nine"; "Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 [1L; 1L; 2L; 2L; 3L; 3L; (-7L); 4L; 4L; 5L; 6L; 2L; (-10L); 16L; (-30L); 7L; 8L; (-1000L); (-30L)] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"]
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 [9L; 8L; 7L; 6L; 5L; 4L; 4L; 4L; 2L; 9L; 1L; 4L; 5L; 1L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Four"; "Four"; "Two"; "One"; "One"]
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 [8L; 13L; 6L; 7L; (-3L); 4L; 14L; 2L; 9L; 1L; 1L; 14L; 1L; (-3L)] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Two"; "One"; "One"; "One"]
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 [9L; 8L; 7L; 6L; 5L; 7L; 4L; 14L; 2L; 8L; 1L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 [0L; 21L; 2L; (-4L); 3L; 4L; (-3L); (-4L); 7L; (-4L); 8L; 9L; 10L; 8L; 8L; (-4L)] ["Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Four"; "Three"; "Two"]
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 [0L; 10L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 100000L; 25L; 200L; 300L; 15L] []
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 [0L; 1L; 2L; 3L; 4L; (-3L); (-4L); 7L; (-4L); 8L; 9L; 10L; 8L; (-4L)] ["Nine"; "Eight"; "Eight"; "Seven"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 [1L; 2L; 100L; 4L; 5L; 6L; 7L; 101L; 7L; 8L; 9L; 7L; 2L] ["Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "Two"; "One"]
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 [1L; 4L; 6L; 2L; 3L; (-1000L); 5L; 6L; 6L; 8L; (-19L); 6L] ["Eight"; "Six"; "Six"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 [3L; 1L; 1L; 2L; 18L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-30L); 7L; (-30L); 8L; 9L; 1L; (-30L); 5L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 [(-1L); (-2L); (-5L); (-6L); (-5L); (-1000L); (-8L); (-9L); (-8L)] []
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 [8L; 7L; 7L; 6L; 5L; 18L; 4L; 14L; 9L; 1L; 0L; 14L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "One"]
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 [10L; 8L; 7L; 6L; 5L; 3L; 3L; 1L] ["Eight"; "Seven"; "Six"; "Five"; "Three"; "Three"; "One"]
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 [100000L; 25L; 4L; 2L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 200L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 [9L; 1L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 6L; 8L] ["Nine"; "Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "One"]
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 [0L; 10L; 11L; 13L; 14L; 16L; (-5L); 20L; 25L; 29L; 100L; 200L; 300L; 25L] []
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 [100000L; 25L; 15L; (-1000L); 2L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 200L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 [3L; 1L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L; 9L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 [1L; 1L; 2L; 14L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 [0L; 14L; 10L; 7L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 30L; 101L; 200L; 6L; 12L; (-5L); 200L] ["Seven"; "Six"]
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 [100000L; (-1000L); 4L; 2L; 9L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 8L; 16L; 17L; 18L; 19L; 100000L; 20L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 [0L; 10L; (-30L); 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 100000L; 25L; 30L; 200L; 300L; (-30L)] []
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 [3L; 1L; 1L; 2L; 18L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 6L; (-10L); (-30L); 7L; (-30L); 8L; 9L; 1L; (-30L); 5L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 [3L; 1L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 9L; 1L; (-30L); 5L; 9L] ["Nine"; "Nine"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 [8L; 13L; 6L; 17L; (-3L); 4L; 14L; 2L; 9L; 1L; 1L; 14L; 1L; (-3L)] ["Nine"; "Eight"; "Six"; "Four"; "Two"; "One"; "One"; "One"]
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 [3L; 5L; 1L; 2L; 18L; 14L; 3L; 4L; 4L; 5L; 6L; 6L; (-10L); 16L; (-30L); 7L; 8L; 25L; 1L; 11L; 5L] ["Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 [200L; 8L; 7L; 6L; 5L; 4L; 3L; 2L; 0L; 6L; 6L] ["Eight"; "Seven"; "Six"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 [0L; 21L; 2L; (-4L); 3L; 4L; (-3L); (-4L); 7L; (-4L); 8L; 9L; 10L; 8L; 8L; (-4L); 2L] ["Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Four"; "Three"; "Two"; "Two"]
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 [0L; 21L; 2L; 3L; 4L; (-3L); (-4L); 7L; (-4L); 8L; 8L; 9L; 9L; 10L; 8L; 0L] ["Nine"; "Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Four"; "Three"; "Two"]
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 [1L; 4L; 5L; 2L; 3L; (-1000L); 5L; 6L; 7L; 8L; (-20L); 20L; 6L] ["Eight"; "Seven"; "Six"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 [29L; 1L; 1L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 19L; 8L; 9L; 1L; (-30L); 5L] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 [8L; 7L; 6L; 4L; 7L; (-7L); 9L; 9L; 1L; 1L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Four"; "One"; "One"]
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 [1L; 1L; 2L; 2L; 3L; 3L; 4L; (-30L); 4L; 5L; 5L; 6L; 2L; (-10L); 16L; 0L; (-30L); 1L; 7L; 8L; 9L; (-30L); 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 [0L; 10L; 11L; 13L; 14L; 15L; 16L; 1L; (-1L); (-5L); 20L; 25L; 30L; 101L; 200L; 300L; 101L] ["One"]
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 [9L; 8L; 7L; 6L; 5L; 4L; 4L; 4L; 2L; 9L; 1L; 5L; 5L; 1L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Four"; "Two"; "One"; "One"]
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 [8L; 7L; 6L; 5L; 7L; (-7L); 4L; 14L; 4L; 9L; 1L; 1L; 7L; 5L] ["Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "One"; "One"]
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 [10L; 8L; 7L; 6L; 5L; 3L; 3L; 1L; 10L] ["Eight"; "Seven"; "Six"; "Five"; "Three"; "Three"; "One"]
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 [3L; 1L; 2L; 18L; 14L; 3L; 4L; 4L; 5L; 6L; (-1000L); 6L; (-10L); 16L; (-30L); 8L; 9L; 1L; (-30L); 11L; 5L] ["Nine"; "Eight"; "Six"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 [0L; 1L; 2L; 3L; 3L; 7L; 7L; 8L; 9L; 10L; 7L; 6L; 2L] ["Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Three"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 101L; 17L; 18L; 19L; 20L; 13L; 11L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 [9L; 8L; 7L; 6L; 5L; 4L; 4L; 4L; 1L; 9L; 9L; 1L] ["Nine"; "Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Four"; "One"; "One"]
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 [9L; 8L; 7L; 5L; 7L; 4L; (-2L); 14L; 2L; (-1001L); 1L; 1L; 14L; 8L; 2L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Five"; "Four"; "Two"; "Two"; "One"; "One"]
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 [1L; 1L; 2L; 2L; 3L; 3L; 100L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 9L; 1L; 4L] ["Nine"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 [9L; 8L; 7L; 6L; 4L; 3L; 2L; 9L; 1L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 [100000L; 25L; (-1000L); 4L; 2L; 300L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; (-6L); 13L; 14L; 16L; 17L; 18L; 19L; 20L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 [0L; 1L; 2L; (-9L); 4L; 5L; 6L; 3L; 7L; 9L; 10L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 [3L; 1L; 2L; 3L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 9L; 1L; (-30L); 5L; 9L; 3L] ["Nine"; "Nine"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 [0L; 2L; 3L; 3L; (-3L); 6L; 7L; 8L; 9L; 10L; 13L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Three"; "Three"; "Two"]
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 [3L; 3L; 3L; 3L; 200L] ["Three"; "Three"; "Three"; "Three"]
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 [0L; (-9L); 2L; 3L; 4L; 5L; 6L; 3L; 7L; 8L; 9L; 10L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"]
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 [0L; 21L; 2L; 3L; 4L; (-3L); (-4L); 7L; (-4L); 8L; 8L; 9L; 10L; 8L; 0L] ["Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Four"; "Three"; "Two"]
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 [100000L; 24L; (-1000L); 4L; 2L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 199L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 200L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 [(-1L); (-2L); (-3L); 25L; (-4L); (-6L); (-7L); (-8L); (-9L); (-6L)] []
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 [3L; 3L; 3L; 3L; 200L; (-1000L); 200L] ["Three"; "Three"; "Three"; "Three"]
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 [9L; 1L; 3L; 4L; 5L; 7L; 8L; 9L; 6L; 8L] ["Nine"; "Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "One"]
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 [100000L; 25L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 [1L; 1L; 2L; 2L; 3L; 3L; (-7L); 4L; 4L; 5L; 6L; 2L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 3L; (-10L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 [1L; 1L; 2L; 2L; 3L; 3L; (-7L); 4L; 4L; 12L; 5L; 6L; 2L; (-10L); 16L; (-30L); 7L; 7L; 9L; 1L; (-30L); 3L; (-10L)] ["Nine"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 6L; 5L; (-1L); 2L; 6L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 [9L; 8L; 7L; 1L; 6L; 5L; 4L; 3L; (-9L); 1L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "One"; "One"]
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 [10L; 9L; 7L; 6L; 5L; 3L; 3L; 1L; 11L; 24L; 10L] ["Nine"; "Seven"; "Six"; "Five"; "Three"; "Three"; "One"]
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 [1L; 1L; 2L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; (-3L); 9L; 1L; (-9L); 15L; 5L; 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 [3L; 1L; 1L; 2L; 18L; 14L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 3L; 8L; 9L; 1L; (-30L); 12L; 7L; 15L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 [0L; 1L; (-9L); 2L; 3L; 4L; 5L; 6L; 3L; 7L; 8L; 9L; 17L; 10L; (-9L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 [9L; 7L; 6L; 5L; 7L; (-2L); 14L; 9L; 1L; 1L; 5L; 14L] ["Nine"; "Nine"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "One"; "One"]
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-20L); (-30L); 7L; 9L; 1L; 1L] ["Nine"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"; "One"]
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 [1L; 2L; 3L; 4L; 18L; 6L; 7L; 8L; 9L; 18L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 [9L; (-7L); 8L; 7L; 5L; 7L; 4L; (-2L); 14L; 2L; 9L; 10L; (-1000L); 100L; 1L; 13L; 1L; 7L; (-2L)] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 [100000L; 25L; 4L; 2L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 200L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 [0L; 21L; 2L; 3L; (-3L); (-4L); 7L; (-4L); 8L; 9L; 10L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Three"; "Two"]
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 [9L; 7L; 6L; 5L; 7L; 4L; (-2L); 14L; 2L; 9L; 20L; 1L; 2L] ["Nine"; "Nine"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "Two"; "One"]
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 [0L; 10L; 11L; 0L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 25L; 100L; 200L; 300L; 14L] []
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 [3L; 1L; 1L; 2L; 18L; 24L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 [0L; 1L; 2L; 3L; 4L; (-4L); 7L; (-4L); 8L; 9L; 10L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 [1L; (-30L); 2L; 3L; 3L; (-10L); 6L; 7L; 8L; 2L; 9L; 10L; 7L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Three"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 [9L; 6L; 7L; 6L; (-19L); 8L; 4L; (-2L); 14L; 2L; 9L; 1L; 1L; (-2L); 7L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Six"; "Four"; "Two"; "One"; "One"]
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 [7L; 0L; 21L; 2L; (-4L); 3L; 4L; (-3L); (-4L); 7L; (-4L); 8L; 9L; 10L; 21L] ["Nine"; "Eight"; "Seven"; "Seven"; "Four"; "Three"; "Two"]
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 [(-1L); 9L; 8L; 13L; 7L; 5L; 7L; 4L; (-2L); 2L; 9L; (-1000L); 1L; 1L; 14L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 [(-10L); 8L; 7L; 5L; 4L; 4L; 4L; 2L; (-4L); 1L] ["Eight"; "Seven"; "Five"; "Four"; "Four"; "Four"; "Two"; "One"]
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 [0L; 21L; 2L; 3L; 7L; 4L; (-3L); (-4L); 7L; (-4L); 8L; 8L; 9L; 10L; 8L] ["Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Seven"; "Four"; "Three"; "Two"]
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 [0L; 2L; 3L; 3L; (-3L); 6L; 7L; 8L; 9L; 10L; 13L; 7L; 3L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Three"; "Three"; "Three"; "Two"]
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 [9L; 7L; 6L; 5L; 7L; 4L; (-2L); (-10L); 14L; 2L; 9L; 20L; 1L; 2L] ["Nine"; "Nine"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "Two"; "One"]
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 [0L; 2L; 100L; 4L; 5L; 6L; 1L; 101L; 7L; 8L; 9L; 25L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 [9L; 8L; 7L; 5L; 7L; 4L; (-2L); 14L; 2L; 9L; 10L; (-1000L); 100L; 1L; 13L; 1L; 7L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 [0L; 21L; 7L; 2L; (-4L); 3L; 4L; (-3L); (-4L); 7L; (-4L); 8L; 9L; 10L; 8L; 8L; (-4L)] ["Nine"; "Eight"; "Eight"; "Eight"; "Seven"; "Seven"; "Four"; "Three"; "Two"]
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 [(-1L); (-2L); (-3L); 18L; (-4L); (-5L); (-6L); (-6L); (-7L); (-6L); (-8L); (-9L)] []
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 [0L; 10L; 11L; 12L; 14L; 15L; 16L; (-1L); (-5L); 21L; 20L; 25L; 11L; 30L; 8L; 100L; 200L; 300L; 300L] ["Eight"]
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 [1L; 2L; 100L; 3L; 5L; 6L; 7L; 101L; 7L; 7L; 8L; 9L; 7L; 100L] ["Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Three"; "Two"; "One"]
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 [1L; 4L; 6L; 2L; 3L; (-1000L); 5L; 6L; 6L; 8L; 6L; (-19L); 6L] ["Eight"; "Six"; "Six"; "Six"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 [3L; 1L; 1L; 2L; 18L; 14L; 3L; 0L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 5L; 2L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"; "One"]
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 [10L; 9L; 15L; 6L; 5L; 3L; 3L; 1L; 11L; 24L; 10L] ["Nine"; "Six"; "Five"; "Three"; "Three"; "One"]
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 [0L; 10L; 11L; 13L; (-1L); 15L; 16L; (-1L); (-5L); 20L; 25L; 29L; 100L; 200L; 300L; 25L; 0L] []
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 [2L; 100L; 4L; 5L; 6L; 1L; 101L; 7L; 8L; (-1L); 9L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 6L; 4L] ["Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 [1L; 2L; 100L; 3L; 5L; 6L; 7L; 101L; 7L; 7L; 8L; 9L; 7L; 100L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Three"; "Two"; "One"]
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 [1L; 1L; 2L; 2L; 3L; 100L; 4L; 6L; 4L; 5L; 5L; 6L; (-10L); 5L; 16L; (-30L); (-5L); 8L; 9L; 1L; (-30L); 5L] ["Nine"; "Eight"; "Six"; "Six"; "Five"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 [1L; 1L; 2L; 2L; 3L; 100L; 4L; 6L; 4L; 5L; 5L; 6L; (-10L); 5L; 0L; 16L; (-30L); (-5L); 8L; 9L; 1L; (-30L); 5L] ["Nine"; "Eight"; "Six"; "Six"; "Five"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; 2L; (-10L); 16L; 0L; (-30L); 8L; 9L; (-30L)] ["Nine"; "Eight"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"]
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 [3L; 1L; 2L; 18L; 14L; 3L; 4L; 4L; 5L; (-30L); 6L; (-1000L); 6L; (-10L); 16L; (-30L); 10L; 8L; 9L; 1L; (-30L); 11L; 5L; 5L; (-30L)] ["Nine"; "Eight"; "Six"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "One"; "One"]
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 [3L; 3L; 3L; (-1000L); 3L; 3L; 4L; 3L; 3L] ["Four"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"]
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 [9L; 8L; 8L; 6L; 5L; 4L; 3L; 2L; 9L; 1L; 8L] ["Nine"; "Nine"; "Eight"; "Eight"; "Eight"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 [100000L; 25L; 15L; (-1000L); 2L; 2L; 8L; 1L; 6L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 3L; 16L; 17L; 18L; 19L; 200L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Three"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 [0L; 10L; 11L; 13L; 14L; 15L; 16L; 1L; (-1L); (-5L); 20L; 25L; 30L; 101L; 200L; 300L; 101L; 11L; (-5L)] ["One"]
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 [9L; 8L; 7L; 6L; 5L; 4L; 3L; 2L; 9L; 1L; 3L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 [9L; 8L; 7L; 6L; 5L; 4L; 4L; 4L; 1L; 9L; 9L; 1L; 5L] ["Nine"; "Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Four"; "One"; "One"]
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 [1L; 2L; 4L; 18L; 0L; 7L; 9L] ["Nine"; "Seven"; "Four"; "Two"; "One"]
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 [9L; 8L; 7L; 6L; 5L; 7L; 14L; 4L; 14L; 2L; (-2L); 1L; 9L; 14L; 14L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 [8L; 13L; 7L; 7L; (-3L); 4L; 14L; 2L; 9L; 1L; 1L; 14L; 1L; (-3L)] ["Nine"; "Eight"; "Seven"; "Seven"; "Four"; "Two"; "One"; "One"; "One"]
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 [1L; 1L; 2L; 2L; 3L; 3L; (-7L); 4L; 4L; 5L; 6L; 2L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-30L); 3L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 [100000L; 25L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 8L; 5L; 6L; 0L; 11L; 26L; 12L; 13L; 14L; 16L; 17L; 18L; 19L; 20L; 100000L; 9L] ["Nine"; "Nine"; "Eight"; "Eight"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 [1L; 1L; 2L; 14L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 9L; 1L; (-29L); 5L; 4L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Four"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 [100000L; 25L; 15L; (-1000L); 2L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 200L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 [0L; 2L; 10L; 11L; 13L; 14L; 15L; (-5L); 16L; (-1L); (-6L); (-5L); 20L; 25L; 30L; 101L; 200L; 300L] ["Two"]
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 [200L; 301L; 7L; 6L; 5L; 7L; 2L; 2L; 0L] ["Seven"; "Seven"; "Six"; "Five"; "Two"; "Two"]
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 [1L; 1L; 2L; 2L; 21L; 3L; 5L; 4L; 4L; 5L; 5L; (-20L); (-30L); 7L; 9L; 1L; 1L; 5L] ["Nine"; "Seven"; "Five"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Two"; "Two"; "One"; "One"; "One"; "One"]
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 [9L; 7L; 6L; 5L; 6L; 4L; 2L; 1L; 4L] ["Nine"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Four"; "Two"; "One"]
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 4L; 8L; 4L; 6L] ["Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 [9L; 8L; 7L; 5L; 26L; (-3L); 4L; 3L; 14L; 2L; 3L; 1L; 1L; 14L; 1L] ["Nine"; "Eight"; "Seven"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 949 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 950 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 0L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 7L; 9L; 1L; 4L] ["Nine"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 950 HEP_OK_TOKEN"
    check 951 [9L; 8L; 7L; 5L; 7L; 4L; (-2L); 14L; 2L; 9L; 10L; (-1000L); 100L; 1L; 14L; 1L; 8L] ["Nine"; "Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 [100000L; 25L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 9L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 [1L; (-30L); 2L; 3L; 3L; (-10L); 6L; 7L; 8L; 7L; 2L; 7L; 9L; 10L; 7L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Seven"; "Seven"; "Six"; "Three"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 [9L; 8L; 7L; 6L; 5L; 4L; (-2L); 4L; 2L; 18L; 9L; 1L; 5L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Two"; "One"]
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 [0L; 1L; 7L; 3L; 4L; (-3L); 17L; (-4L); 7L; (-4L); 8L; 9L; 10L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Seven"; "Four"; "Three"; "One"]
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 [100000L; 24L; (-1000L); 4L; 2L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 199L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 200L; 20L; 5L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 [100000L; 25L; (-1000L); (-10L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 10L; 4L] ["Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 [8L; 7L; 5L; 7L; (-3L); 4L; 14L; 2L; 3L; 1L; 1L; 14L; 1L] ["Eight"; "Seven"; "Seven"; "Five"; "Four"; "Three"; "Two"; "One"; "One"; "One"]
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 [1L; 1L; 2L; 2L; 3L; 3L; 4L; (-30L); 4L; 5L; 6L; 2L; (-10L); 16L; 0L; (-30L); 7L; 8L; 9L; (-30L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"]
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 [(-1L); 9L; 8L; 7L; (-6L); 17L; 4L; (-2L); 2L; 9L; (-1000L); 1L; 14L; 9L] ["Nine"; "Nine"; "Nine"; "Eight"; "Seven"; "Four"; "Two"; "One"]
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-20L); (-30L); 7L; (-20L); 9L; 1L] ["Nine"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 [1L; (-9L); 2L; 3L; 4L; 5L; 6L; 3L; 7L; 8L; 9L; 17L; 10L; (-9L)] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 [100000L; 25L; (-1000L); 4L; 2L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 29L; 200L; (-1L); 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 [100000L; (-1000L); 4L; 2L; 8L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 101L; 17L; 18L; 19L; 20L; 13L; 11L; 6L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 [1L; 2L; 3L; 4L; 6L; 5L; 6L; 7L; 8L; 10L] ["Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 [100000L; 25L; (-1000L); 4L; 2L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 29L; 200L; (-1L); 20L; 2L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "Two"; "Two"; "One"]
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 [8L; 7L; 6L; 5L; 7L; 4L; 3L; 2L; 0L] ["Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 [1L; 2L; 3L; 4L; 5L; 6L; 15L; 8L; 9L; 6L; 5L; 2L; 6L; 1L] ["Nine"; "Eight"; "Six"; "Six"; "Six"; "Five"; "Five"; "Four"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 [3L; 1L; 1L; 2L; 18L; 14L; 2L; 3L; 4L; 4L; 5L; 6L; (-10L); (-30L); 7L; (-30L); 8L; 9L; 1L; (-30L); 5L; 3L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; 2L; (-10L); 16L; 7L; 9L; 1L; (-30L)] ["Nine"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 [10L; 7L; 6L; 5L; 4L; 3L; 2L; 1L; 1L] ["Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"; "One"]
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 [9L; 8L; 7L; 6L; 5L; 7L; 4L; 7L; 14L; 9L; 1L; 1L; 9L] ["Nine"; "Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "One"; "One"]
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 [9L; 8L; 7L; 7L; 6L; 5L; 7L; 14L; 4L; 14L; 2L; (-2L); 1L; 9L; 14L; 14L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 974 HEP_OK_TOKEN"
    check 975 [100000L; 25L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 8L; 5L; 6L; 0L; 11L; 26L; 12L; 13L; 14L; 16L; 17L; 19L; 20L; 100000L; 9L] ["Nine"; "Nine"; "Eight"; "Eight"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 975 HEP_OK_TOKEN"
    check 976 [9L; 8L; 7L; 6L; 5L; 4L; 4L; 4L; 1L; 9L; 9L; 1L; 5L; 4L] ["Nine"; "Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Four"; "Four"; "One"; "One"]
    printfn "ok 976 HEP_OK_TOKEN"
    check 977 [200L; 9L; 7L; 6L; 5L; 4L; 3L; 2L; 0L] ["Nine"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"]
    printfn "ok 977 HEP_OK_TOKEN"
    check 978 [100000L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 15L; 16L; 101L; 17L; 18L; 19L; 20L; 13L; 11L; 8L] ["Nine"; "Eight"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 978 HEP_OK_TOKEN"
    check 979 [3L; 1L; 1L; 2L; 18L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-30L); 7L; 8L; 9L; 1L; (-30L); 5L; 1L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"; "One"]
    printfn "ok 979 HEP_OK_TOKEN"
    check 980 [1L; 3L; 4L; 12L; 5L; 6L; 7L; 8L; 9L; 6L] ["Nine"; "Eight"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Three"; "One"]
    printfn "ok 980 HEP_OK_TOKEN"
    check 981 [9L; 8L; 7L; 5L; 7L; 4L; (-2L); 14L; 2L; 9L; 10L; (-1000L); 100L; 1L; 13L; 1L; 7L; (-2L)] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Five"; "Four"; "Two"; "One"; "One"]
    printfn "ok 981 HEP_OK_TOKEN"
    check 982 [100000L; 24L; (-1000L); 4L; 2L; 2L; 8L; 1L; 9L; 3L; 7L; 5L; 6L; 0L; 11L; 12L; 199L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 200L; 20L; 5L; 3L; 18L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"]
    printfn "ok 982 HEP_OK_TOKEN"
    check 983 [1L; 1L; 2L; 2L; 3L; 3L; 4L; (-30L); 4L; 5L; 6L; 2L; (-10L); 16L; 0L; (-30L); 7L; 8L; 9L; (-30L); 9L] ["Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "Two"; "One"; "One"]
    printfn "ok 983 HEP_OK_TOKEN"
    check 984 [9L; 8L; 7L; 7L; 6L; 5L; 7L; 14L; 4L; 14L; 2L; (-2L); 1L; 9L; 14L; 14L; 14L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 984 HEP_OK_TOKEN"
    check 985 [3L; 3L; 3L; (-1000L); 3L; 3L; 4L; 2L; 3L; (-1000L); 3L] ["Four"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Three"; "Two"]
    printfn "ok 985 HEP_OK_TOKEN"
    check 986 [1L; 1L; 2L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); 16L; (-30L); 7L; 8L; 0L; 9L; 1L; (-30L); 5L; 9L; 9L] ["Nine"; "Nine"; "Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 986 HEP_OK_TOKEN"
    check 987 [8L; 7L; 6L; 5L; 7L; (-7L); 4L; 14L; 9L; 0L; 1L; (-7L)] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "One"]
    printfn "ok 987 HEP_OK_TOKEN"
    check 988 [(-1L); (-2L); (-4L); (-5L); (-6L); (-5L); (-8L); (-9L)] []
    printfn "ok 988 HEP_OK_TOKEN"
    check 989 [0L; 14L; 10L; 7L; 11L; 12L; 13L; 14L; 15L; 16L; (-1L); (-5L); 20L; 6L; 30L; 101L; 200L; 6L; 12L; (-5L); 200L; 14L; 200L] ["Seven"; "Six"; "Six"]
    printfn "ok 989 HEP_OK_TOKEN"
    check 990 [8L; 7L; 6L; 4L; 7L; (-7L); 9L; 1L; 9L; 1L; 1L] ["Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Four"; "One"; "One"; "One"]
    printfn "ok 990 HEP_OK_TOKEN"
    check 991 [1L; 2L; 100L; 4L; 5L; 6L; 7L; 101L; 7L; 8L; 6L; 9L; 7L] ["Nine"; "Eight"; "Seven"; "Seven"; "Seven"; "Six"; "Six"; "Five"; "Four"; "Two"; "One"]
    printfn "ok 991 HEP_OK_TOKEN"
    check 992 [0L; 10L; 11L; 13L; 14L; 16L; (-5L); 20L; 25L; 0L; 100L; 200L; 300L; 25L] []
    printfn "ok 992 HEP_OK_TOKEN"
    check 993 [100000L; 25L; (-1000L); 4L; 2L; 8L; 1L; 9L; 3L; 7L; 6L; 12L; 13L; 14L; 15L; 16L; 17L; 18L; 19L; 20L] ["Nine"; "Eight"; "Seven"; "Six"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 993 HEP_OK_TOKEN"
    check 994 [8L; 7L; 6L; 4L; 7L; (-7L); 4L; 9L; 9L; 1L; 1L; 9L; 9L] ["Nine"; "Nine"; "Nine"; "Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Four"; "Four"; "One"; "One"]
    printfn "ok 994 HEP_OK_TOKEN"
    check 995 [8L; 7L; 6L; 5L; 7L; (-7L); 29L; 4L; 14L; 9L; 0L; 1L; (-7L)] ["Nine"; "Eight"; "Seven"; "Seven"; "Six"; "Five"; "Four"; "One"]
    printfn "ok 995 HEP_OK_TOKEN"
    check 996 [1L; 4L; 6L; 2L; 3L; (-1000L); 5L; 6L; 6L; 8L; 6L; (-19L); 6L; 3L] ["Eight"; "Six"; "Six"; "Six"; "Six"; "Six"; "Five"; "Four"; "Three"; "Three"; "Two"; "One"]
    printfn "ok 996 HEP_OK_TOKEN"
    check 997 [100000L; 25L; (-1000L); 25L; 4L; 2L; 8L; 1L; 9L; 3L; 5L; 6L; 0L; 11L; 12L; 13L; 14L; 16L; 17L; 18L; 19L; 20L; 100000L; 8L; 4L] ["Nine"; "Eight"; "Eight"; "Six"; "Five"; "Four"; "Four"; "Three"; "Two"; "One"]
    printfn "ok 997 HEP_OK_TOKEN"
    check 998 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-20L); (-30L); (-29L); 7L; 9L; 1L] ["Nine"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 998 HEP_OK_TOKEN"
    check 999 [0L; 10L; (-30L); 12L; 13L; 14L; 15L; 16L; (-1L); 20L; 100000L; 25L; 30L; 200L; 300L] []
    printfn "ok 999 HEP_OK_TOKEN"
    ()

let chunk0020 () =
    check 1000 [9L; 6L; 7L; 6L; (-19L); 7L; 4L; (-3L); 14L; 2L; 9L; 1L; 1L; (-2L); 7L; 4L] ["Nine"; "Nine"; "Seven"; "Seven"; "Seven"; "Six"; "Six"; "Four"; "Four"; "Two"; "One"; "One"]
    printfn "ok 1000 HEP_OK_TOKEN"
    check 1001 [12L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L; 6L; (-10L); (-20L); (-30L); 7L; 7L; 9L; 1L; 7L] ["Nine"; "Seven"; "Seven"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"]
    printfn "ok 1001 HEP_OK_TOKEN"
    check 1002 [1L; 1L; 2L; 14L; 2L; 3L; 3L; 4L; 4L; 5L; 16L; 6L; (-10L); 16L; (-30L); 7L; 8L; 1L; (-30L); 5L; 9L] ["Nine"; "Eight"; "Seven"; "Six"; "Five"; "Five"; "Four"; "Four"; "Three"; "Three"; "Two"; "Two"; "One"; "One"; "One"]
    printfn "ok 1002 HEP_OK_TOKEN"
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
