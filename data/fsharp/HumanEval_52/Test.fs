module Test

open System
open Solution

let check (c: int) (numbers: float list) (threshold: float) (expected: bool) : unit =
    let result = belowThreshold numbers threshold
    if result <> expected then
        failwithf "case %d: belowThreshold returned %b, expected %b" c result expected

let chunk0000 () =
    check 0 ([1.0; 2.0; 4.0; 10.0]) (100.0) true
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 ([1.0; 20.0; 4.0; 10.0]) (5.0) false
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 ([1.0; 20.0; 4.0; 10.0]) (21.0) true
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 ([1.0; 20.0; 4.0; 10.0]) (22.0) true
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 ([1.0; 8.0; 4.0; 10.0]) (11.0) true
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 ([1.0; 8.0; 4.0; 10.0]) (10.0) false
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 ([0.0; 0.0; 0.0; 0.0]) (1.0) true
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 ([1.0; 3.0; 5.0; 7.0]) (10.0) true
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 ([(-1.0); (-2.0); (-3.0); (-4.0)]) (0.0) true
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 ([2.0; 4.0; 6.0; 8.0]) (7.0) false
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 ([]) (5.0) true
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 ([1.0; 2.0; 3.0; 4.0]) (4.0) false
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 ([(-4.0); (-3.0); (-2.0); (-1.0)]) ((-5.0)) false
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 ([1.0; 2.0; 4.0; 10.0]) (0.0) false
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 ([1.0; 4.0; 7.0; 10.0]) (6.0) false
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 ([3.5; 2.2; 1.1]) (5.0) true
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 ([1.0; 3.0; 4.0]) (4.0) false
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 ([1.0; 4.0; 7.0; 10.0]) ((-2.0)) false
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 ([1.0; 4.0; (-4.0); 7.0; 10.0]) (6.0) false
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 ([1.0; 2.0; 3.0; (-1.0); 4.0]) (4.0) false
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 ([1.0; 3.0; 5.0; 7.0; 5.0]) (10.0) true
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 ([4.0; (-4.0); 7.0; 10.0]) (6.0) false
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 ([(-4.0); (-3.0); (-2.0); (-1.0)]) ((-1.0)) false
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 ([1.0; 4.0; 7.0; 10.0; 7.0]) (6.0) false
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 ([(-4.0); (-3.0); (-2.0); 4.0; (-4.0)]) ((-1.0)) false
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 ([1.0; 2.0; 3.0; (-1.0); 4.0]) (5.0) true
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 ([1.0; 3.0; 5.0; 7.0]) (11.0) true
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 ([0.0; (-1.0); 0.0; 0.0; 0.0]) (0.0) false
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 ([1.0; 4.0; 7.0; 9.0]) (10.0) true
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 ([1.0; 2.0; (-4.0); 4.0]) (4.0) false
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 ([1.0; 0.0]) (5.0) true
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 ([(-1.0); (-2.0); (-4.0)]) (0.0) true
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 ([1.0; 0.0]) (4.0) true
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 ([1.0; 3.0; 7.0; 5.0]) (10.0) true
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 ([1.0; 2.0; 3.0; (-1.0); 4.0; 4.0]) (4.0) false
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 ([1.0; 3.0; 10.0; 4.0]) (5.0) false
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 ([3.0; 1.0; 4.0; 7.0; 10.0; 7.0]) (6.0) false
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 ([1.1; 3.5; 2.2; 1.1]) (5.0) true
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 ([(-4.0); (-3.0); 4.0; (-4.0)]) ((-1.0)) false
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 ([1.0; 4.0; 7.0; 9.0; 1.0]) (10.0) true
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 ([1.0; 4.0; 7.0; 10.0; 7.0]) (5.0) false
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 ([3.5; 2.6445924145352944; 2.2; 1.1]) (3.0) false
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 ([0.0; (-1.0); (-2.0); (-4.0)]) (0.0) false
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 ([1.0; 3.0; 7.0; 5.0]) ((-3.0)) false
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 ([0.0; 0.0; 2.0; 0.0; 0.0]) (1.0) false
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 ([(-1.0); (-2.0); (-4.0)]) ((-4.0)) false
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 ([1.0; 0.0; 0.0]) (3.0) true
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 ([1.0; 3.0; 7.0; 5.0]) ((-1.0)) false
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 ([4.0; (-4.0); 7.0; 10.0]) ((-2.0)) false
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 ([1.0; 4.0; 7.0; 9.0]) (6.0) false
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 ([7.0; (-2.0); (-3.0); (-3.0); (-4.0)]) (0.0) false
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 ([1.0; 0.0; 0.0]) ((-4.0)) false
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 ([3.5; 2.2; 1.1]) ((-4.0)) false
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 ([(-4.0); (-3.0); (-2.0); 4.0]) ((-1.0)) false
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 ([1.0; 2.0; 3.0; 4.0]) (1.0) false
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 ([4.0; (-4.0); 7.0; 10.0]) (7.0) false
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 ([0.0; (-1.0); 0.0; 0.0; 0.0]) (8.0) true
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 ([1.0; 2.0; 5.0; 3.0; 4.0]) (4.0) false
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 ([(-1.0); 8.0; (-2.0); (-4.0); 8.0]) ((-2.0)) false
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 ([1.0; 3.0; 7.0; 5.0]) (8.0) true
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 ([(-1.0); (-2.0); (-4.0)]) ((-5.0)) false
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 ([2.0; 4.0; 6.0; 8.0]) (6.0) false
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 ([(-3.0); (-2.0); 4.0]) ((-1.0)) false
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 ([1.0; 4.0; 7.0; 9.0; 1.0]) (11.0) true
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 ([1.0; 4.0; 7.0; 9.0; 9.0]) (10.0) true
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 ([(-2.0); (-4.0)]) ((-4.0)) false
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 ([1.0; 5.0; 7.0]) (10.0) true
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 ([4.0; (-4.0); 7.0; 10.0; (-4.0)]) (7.0) false
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 ([1.0; 3.0; 4.0]) (2.0) false
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 ([1.0; (-3.0); 2.0; 3.0; 4.0]) (1.0) false
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 ([6.0; 4.0; (-4.0); 7.0; 10.0]) (7.0) false
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 ([3.5; 2.2; 3.5]) (5.0) true
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 ([1.0; 2.0; (-5.0); (-4.0); 4.0]) (4.0) false
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 ([1.0; 3.0; 7.0; 5.0]) (9.0) true
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 ([(-2.0); (-4.0)]) ((-5.0)) false
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 ([1.0; 4.0; 7.0; 10.0; 7.0]) (4.0) false
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 ([1.0; 0.0; 0.0]) (5.0) true
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 ([1.0; 3.0; 7.0; 11.0]) ((-3.0)) false
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 ([(-1.0); 8.0; (-2.0); 8.0]) ((-2.0)) false
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 ([1.0; 0.0; 2.0; 0.0; 0.0]) (2.0) false
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 ([(-3.0); (-3.0); (-2.0); 4.0]) ((-1.0)) false
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 ([3.5; 3.5; 2.2; 3.5; 3.5]) (5.0) true
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 ([4.0; (-4.0); (-2.0); 7.0; 10.0]) (6.0) false
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 ([1.0; 0.0; 2.0; 0.0; 0.0]) (3.0) true
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 ([1.0; 2.0; 3.0; (-1.0); 4.0; 4.0]) (5.0) true
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 ([1.0; 3.0; 7.0; 5.0; 3.0]) (9.0) true
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 ([1.0; 8.0; 7.0; 5.0]) ((-3.0)) false
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 ([(-2.0); (-3.0); (-3.0); (-4.0)]) (0.0) true
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 ([(-3.0); (-2.0); 4.0; 4.0; (-2.0)]) (0.0) false
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 ([(-1.0); 1.0; 2.0; 3.0; (-1.0); 4.0; 4.0]) (4.0) false
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 ([3.0; 5.0; 7.0]) (11.0) true
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 ([(-4.0); (-3.0); (-2.0); 4.0]) (0.0) false
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 ([(-3.0); (-2.0); 4.0]) (8.0) true
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 ([0.0; 1.0; 0.0]) (4.0) true
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 ([1.0; 2.0; (-5.0); (-4.0); 4.0]) (11.0) true
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 ([(-4.0); (-3.0); (-2.0); 4.0; (-2.0)]) (1.0) false
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 ([3.0; 1.0; 1.0; 4.0; 7.0; 10.0; 7.0]) (6.0) false
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 ([1.0; 1.0; 1.0]) (4.0) true
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 ([5.5; 6.2; 7.9; 8.1]) (9.0) true
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 ([10.0; 20.0; (-30.0); 40.0; (-50.0)]) (15.0) false
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 ([100.0; (-200.0); 300.0; (-400.0); 500.0; (-600.0)]) (100.0) false
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 ([1000.0; 500.0; 250.0; 125.0; 62.5; 31.25]) (2000.0) true
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 ([10000000.0; 9000000.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0]) (10000001.0) true
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 ([100.0; 200.0; 300.0; 0.1; 0.2; 0.3]) (0.0) false
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 ([]) (0.0) true
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 ([10000000.0; 9000000.0; 10.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0]) (10000001.0) true
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 ([2000000.0; 10000000.0; 9000000.0; 10.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0]) (10000001.0) true
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 ([]) ((-1.0)) true
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 ([10000000.0; 9000000.0; 8000001.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0]) (10000001.0) true
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 ([]) (1.0) true
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 ([10.0; 20.0; (-30.0); 40.0; (-50.0)]) (20.0) false
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 ([1000.0; 500.0; 250.0; 125.0; 62.5; 31.25]) (125.0) false
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 ([100.0; (-200.0); 300.0; (-400.0); 500.0; (-600.0)]) (1.0) false
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 ([5.5; 6.2; 7.9; 8.1]) (500.0) true
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 ([100.0; 2000000.0; 300.0; (-400.0); 500.0; (-600.0)]) (100.0) false
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 ([10000000.0; 9000000.0; 8000000.0; 7000000.0; 6000000.0; (-200.0); 10000000.0]) (10000001.0) true
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 ([10.0; 20.0; (-30.0); 40.0; (-50.0)]) (14.0) false
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 ([100.0; (-200.0); (-400.0); 500.0; (-600.0)]) (8000001.0) true
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 ([5.5; 6.2; 7.9; 8.1]) (501.0) true
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 ([2000000.0; 10000000.0; 9000000.0; 10.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0; 7000000.0]) (10000001.0) true
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 ([5.5; 6.2; 7.9; 8.1]) (10.0) true
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 ([2000000.0; 10000000.0; 9000000.0; 10.0; 8000000.0; 6000000.0; 2000000.0; 8000000.0]) (10000001.0) true
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 ([]) (7000000.0) true
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 ([5.5; 6.2; 7.9; 8.1; 6.2]) (10.0) true
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 ([10000000.0; 9000000.0; 10000001.0; 10.0; 8000000.0; 6000000.0; 2000000.0]) (10000001.0) false
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 ([5.5; 6.2; 7.9; 8.1; 6.2; 6.2]) (10.0) true
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 ([62.5; 16.953176162073675; 2.9851560365316985]) (1.0) false
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 ([2000000.0; 8000001.0; 10000000.0; 9000000.0; 10.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0]) (10000001.0) true
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 ([100.0; 2000000.0; 300.0; (-400.0); 500.0; (-600.0)]) ((-1.0)) false
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 ([10000000.0; 9000000.0; 8000000.0; 7000000.0; 6000000.0; (-200.0); 10000000.0]) (10000002.0) true
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 ([0.1; 5.5; 6.2; 7.9; 8.1]) (500.0) true
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 ([5.5; 6.2; 7.9; 8.1]) (100.0) true
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 ([10000000.0; 9000000.0; 10.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0]) (10000002.0) true
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 ([10000000.0; 9000000.0; 8000001.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0; 7000000.0]) (125.0) false
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 ([2000000.0; 10000000.0; 9000000.0; 10.0; 8000000.0; 6000000.0; 2000000.0; 8000000.0]) (10000002.0) true
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 ([100.0; (-200.0); (-400.0); 500.0; (-600.0)]) (8000002.0) true
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 ([5.5; 6.2; 7.9; 8.565673083320917]) (10.0) true
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 ([10.0; 20.0; (-30.0); 40.0; (-50.0)]) (499.0) true
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 ([10.0; 20.0; 21.0; (-30.0); 40.0; (-50.0)]) (15.0) false
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 ([100.0; 2000000.0; 300.0; 500.0; (-600.0)]) (8000000.0) true
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 ([2000000.0; 10000000.0; 9000000.0; 10.0; 200.0; 7000000.0; 6000000.0; 2000000.0]) (10000000.0) false
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 ([1000.0; 500.0; 250.0; 125.0; 62.5; 31.25]) (1999.0) true
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 ([5.5; 6.2; 8.565673083320917]) (10.0) true
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 ([10000000.0; 9000000.0; 10000001.0; 10.0; 8000000.0; 6000000.0; 2000000.0]) (10.0) false
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 ([100.0; 250.0; 2000000.0; 300.0; (-400.0); 500.0; (-600.0)]) (100.0) false
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 ([5.5; 6.2; 7.9; 8.1; 5.6573184258702085; 6.2]) (10.0) true
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 ([5.5; 6.2; 7.9; 6.287047990560678; 8.1]) (10000000.0) true
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 ([62.5; 16.953176162073675; 2.9851560365316985; 16.953176162073675]) (1.0) false
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 ([2000000.0; 10000000.0; 9000000.0; 10.0; 8000000.0; 6000000.0; 2000000.0; 8000000.0]) (10000003.0) true
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 ([2000000.0; 10000000.0; 9000000.0; 8000000.0; 6000000.0; 2000000.0; 8000000.0]) (10000001.0) true
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 ([10.0; 20.0; 1.0; 40.0; (-50.0)]) (15.0) false
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 ([2000000.0; 8000001.0; 10000000.0; 9000000.0; 10.0; 8000000.0; 7000000.0; 2000000.0; 6000000.0; 2000000.0]) (10000001.0) true
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 ([2000000.0; 8000001.0; 10000000.0; 9000000.0; 10.0; 8000000.0; 7000000.0; 2000000.0; 6000000.0; 2000000.0; 2000000.0]) (10000001.0) true
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 ([]) (1000.0) true
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 ([2000000.0; 8000001.0; 1000.0; 10000000.0; 9000000.0; 10.0; 8000000.0; 2000000.0; 6000000.0; 2000000.0; 2000000.0]) (499.0) false
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 ([10.0; 20.0; (-30.0); 40.0; 499.0]) (14.0) false
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 ([5.5; 7.9; 8.1]) (9.0) true
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 ([]) ((-2.0)) true
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 ([10.0; 20.0; (-30.0); 40.0; (-50.0)]) (19.0) false
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 ([100.0; 250.0; 2000000.0; 300.0; (-400.0); 500.0; (-600.0)]) (1999.0) false
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 ([1000.0; 500.0; 126.0; 250.0; 125.0; 62.5; 31.25; 31.25; 500.0]) (2000.0) true
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 ([7.468707181862638; 5.5; 6.2; 7.9; 8.565673083320917]) (10.0) true
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 ([2000000.0; 10000000.0; 9000000.0; 8000000.0; 6000000.0; 2000000.0; 8000000.0]) ((-50.0)) false
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 ([10000000.0; 9000000.0; 10000001.0; 10.0; 8000000.0; 6000000.0; 2000000.0; 10000001.0]) (10.0) false
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 ([10.0; 20.0; (-30.0); 40.0; (-50.0)]) (13.0) false
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 ([100.0; (-200.0); 300.0; (-400.0); 500.0]) (1.0) false
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 ([5.5; 6.2; 8.565673083320917; 6.2]) (10.0) true
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 ([]) (1001.0) true
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 ([10000000.0; 9000000.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0]) (8000002.0) false
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 ([10.0; 20.0; 21.0; (-30.0); 40.0; (-50.0)]) (14.0) false
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 ([100.0; 200.0; 300.0; 0.1; 0.2]) (0.0) false
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 ([10000000.0; 9000000.0; 10000001.0; 10.0; 8000000.0; 6000000.0; 2000000.0; 10000001.0]) (0.0) false
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 ([100.0; 200.0; 300.0; 0.1; 0.2]) (9000000.0) true
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 ([(-200.0); 10.0; 20.0; (-30.0); 40.0; (-50.0)]) (8000000.0) true
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 ([10000000.0; 9000000.0; 10.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0]) (100.0) false
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 ([5.5; 6.2; 7.9]) (11.0) true
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 ([16.953176162073675; 2.9851560365316985]) (1.0) false
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 ([100.0; (-200.0); 300.0; (-400.0); 500.0; 300.0]) (1.0) false
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 ([(-200.0); 300.0; (-400.0); 500.0; (-600.0)]) (100.0) false
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 ([10.0; 20.0; (-30.0); 40.0; (-50.0); 20.0]) (499.0) true
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 ([10.0; 20.0; (-30.0); 40.0; 20.0; (-50.0)]) (19.0) false
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 ([5.5; 2.8; 6.2; 8.1]) (9.0) true
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 ([0.1; 5.5; 7.9; 8.1]) (500.0) true
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 ([100.0; (-200.0); 300.0; (-400.0); 500.0; 499.0; (-600.0)]) (1.0) false
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 ([10.0; 20.0; 1.0; 40.0; 9.0; (-50.0); (-50.0)]) (499.0) true
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 ([100.0; (-200.0); 300.0; 0.0; 500.0; 300.0]) (9.0) false
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 ([2000000.0; 9000000.0; 8000000.0; 6000000.0; 2000000.0; 8000000.0]) ((-51.0)) false
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 ([(-200.0); 300.0; (-400.0); (-600.0); 300.0]) (100.0) false
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 ([5.5; 6.2; 7.9; 8.1; 6.2; 6.2]) (8000001.0) true
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 ([10000000.0; 9000000.0; 10000001.0; 10.0; 8000000.0; 6000000.0; 2000000.0; 10000001.0]) (8000001.0) false
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 ([5.5; 2.8; 6.2; 8.1]) (7000001.0) true
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 ([(-200.0); 300.0; 8000000.0; (-400.0); (-600.0); 300.0]) (100.0) false
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 ([5.5; 6.2; 7.9]) (13.0) true
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 ([1000.0; 500.0; 250.0; 125.0; 6.635714530100879; 62.5; 31.25]) (2000000.0) true
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 ([100.0; 250.0; 2000000.0; 300.0; (-400.0); 500.0; (-600.0)]) (1998.0) false
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 ([10000000.0; 9000000.0; 1998.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0]) (100.0) false
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 ([100.0; 2000000.0; 300.0; (-400.0); 500.0; (-600.0)]) ((-2.0)) false
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 ([5.5; 6.2; 7.9; 8.1; 5.6573184258702085; 6.2; 7.9]) (10.0) true
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 ([1.5; 1000.0; 500.0; 250.0; 125.0; 6.635714530100879; 62.5; 31.25]) (2000000.0) true
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 ([2000000.0; 10000000.0; 9000000.0; 10.0; 8000000.0; 7000000.0; 6000000.0; 1001.0; 2000000.0; 7000000.0]) (10000000.0) false
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 ([10000000.0; 8000002.0; 9000000.0; 8000001.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0; 7000000.0]) (125.0) false
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 ([10.0; 20.0; 1.0; 40.0; 9.0; (-50.0); (-50.0)]) (500.0) true
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 ([2000000.0; 10000000.0; 9000000.0; 10.0; 8000000.0; 6000000.0; 2000.0; 8000000.0]) ((-199.0)) false
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 ([(-200.0); 300.0; 8000000.0; (-400.0); (-600.0); 300.0]) (1001.0) false
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 ([2000000.0; 10000000.0; 9000000.0; 8000000.0; 6000000.0; 2000000.0; 8000000.0; 8000000.0]) (10000001.0) true
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 ([2000000.0; 10000000.0; 9000000.0; 8000000.0; 6000000.0; 2000000.0; 8000000.0]) (200.0) false
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 ([100.0; (-200.0); 300.0; (-400.0); 500.0; 499.0; (-600.0)]) (10000001.0) true
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 ([10.0; 20.0; 21.0; 300.0; (-30.0); 40.0; (-50.0); 10.0]) (10.0) false
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 ([100.0; (-200.0); (-400.0); 500.0; (-600.0)]) (10.0) false
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 ([9.263975784000001; 5.5; 6.2; 8.565673083320917; 6.2]) (10.0) true
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 ([5.5; 2.8; 6.2; 8.1]) (10000001.0) true
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 ([2000000.0; 10000000.0; 9000000.0; 8000000.0; 6000000.0; 2000000.0; 8000000.0]) (9999999.0) false
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 ([2000000.0; 10000000.0; 9000000.0; 10.0; 8000000.0; 6000000.0; 2000000.0; 8000000.0; 2000000.0]) (10000001.0) true
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 ([100.0; 200.0; 300.0; 0.1; 0.2; 0.3; 0.2]) ((-1.0)) false
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 ([5.5; 6.2; 3.18463343128131; 7.9; 8.1; 5.6573184258702085; 6.2]) (10.0) true
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 ([100.0; (-400.0); 499.0; (-600.0)]) (8000001.0) true
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 ([8000001.0; 10000000.0; 9000000.0; 10.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0]) (10000001.0) true
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 ([2000000.0; 10000000.0; 9000000.0; 10.0; 8000000.0; 6000000.0; 2000.0; 8000000.0]) (7000001.0) false
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 ([10.0; (-400.0); 20.0; (-30.0); 40.0; 499.0]) (40.0) false
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 ([8000001.0; 9999998.0; 10000000.0; 9000000.0; 10.0; 9999999.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0]) (10000001.0) true
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 ([5.5; 2.1549458848411773; 6.2; 7.9]) (10.0) true
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 ([5.5; 2.1549458848411773; 6.2; 7.9]) (9.0) true
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 ([10000000.0; 9000000.0; 8000000.0; 6000000.0; (-200.0); 10000000.0]) (10000001.0) true
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 ([10.0; 20.0; (-30.0); 40.0; (-50.0)]) (12.0) false
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 ([10000000.0; 9000000.0; 8000001.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0]) ((-200.0)) false
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 ([10000000.0; 9000000.0; 1998.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0; 6000000.0]) (100.0) false
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 ([100.0; 300.0; 0.1; 0.2]) (9000000.0) true
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 ([5.5; 6.2; 7.9; 5.5]) (11.0) true
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 ([1000.0; 500.0; 250.0; 125.0; 6.635714530100879; 62.5; 31.25]) (2000001.0) true
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 ([9.0; 20.0; 2000.0; 40.0; (-50.0)]) (499.0) false
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 ([10.0; 20.0; 21.0; (-30.0); 40.0; (-50.0)]) (7000001.0) true
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 ([(-200.0); 10.0; 20.0; (-30.0); 40.0; 8000000.0; (-50.0)]) (8000000.0) false
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 ([2000000.0; 8000001.0; 10000000.0; 9000000.0; 10.0; 8000000.0; 7000000.0; 2000000.0; 6000000.0; 2000000.0; 2000000.0]) (10000002.0) true
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 ([100.0; (-200.0); 0.0; 500.0; 300.0]) (9.0) false
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 ([100.0; (-200.0); 300.0; (-400.0); 500.0; (-600.0); 500.0]) (19.0) false
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 ([100.0; 2000000.0; 10000002.0; 500.0; 8000002.0]) (8000000.0) false
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 ([2000000.0; 10000000.0; 9000000.0; 10.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0; 7000000.0]) (10000000.0) false
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 ([5.5; 2.8; 8.1]) (7000001.0) true
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 ([]) (999.0) true
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 ([(-200.0); 300.0; 8000000.0; (-400.0); (-600.0); 300.0; 300.0]) (125.0) false
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 ([5.5; 6.2; 8.462009039856612; 8.565673083320917]) (10.0) true
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 ([2000000.0; 8000001.0; 1000.0; 10000000.0; 8000001.0; 10.0; 8000000.0; 2000000.0; 6000000.0; 2000000.0; 2000000.0]) (9999998.0) false
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 ([5.5; 6.2; 7.9; 8.1; 8.855464118192813; 5.6573184258702085; 6.2]) (10.0) true
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 ([2000000.0; 10000000.0; 9000000.0; 8000000.0; 6000000.0; 2000000.0; 8000000.0]) (10000000.0) false
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 ([8000001.0; 9999998.0; 10000000.0; 9000000.0; 10.0; 9999999.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0; 9999998.0]) (20.0) false
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 ([10000000.0; 9000000.0; 8000001.0; 8000000.0; 7000000.0; 6000001.0; 2000000.0; 7000000.0]) (125.0) false
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 ([10.0; 20.0; 1000.0; (-30.0); 40.0; (-50.0)]) (15.0) false
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 ([10.0; 20.0; (-30.0); 0.0; 40.0; (-50.0)]) (13.0) false
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 ([2000000.0; 10000000.0; 9000000.0; 8000000.0; 6000001.0; 2000000.0; 8000000.0]) ((-50.0)) false
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 ([2000000.0; 10000000.0; 10.0; 200.0; 7000000.0; 6000000.0; 2000000.0]) (10000000.0) false
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 ([100.0; (-200.0); 300.0; 9999998.0; (-400.0); 500.0; 499.0; (-600.0)]) (10000002.0) true
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 ([2000000.0; 10000000.0; 9000000.0; (-30.0); 10.0; 8000000.0; 6000000.0; 2000000.0; 8000000.0]) ((-2.0)) false
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 ([100.0; (-200.0); (-400.0); 500.0]) (6000000.0) true
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 ([2000000.0; 8000001.0; 10000000.0; 9000000.0; 10.0; 8000000.0; 7000000.0; 2000000.0; 6000000.0; 10.0; 2000000.0; 2000000.0]) (10000001.0) true
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 ([100.0; (-200.0); (-400.0); 500.0; (-600.0)]) (40.0) false
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 ([5.5; 6.2; 7.9; 6.287047990560678; 7.938381848412779; 8.1; 7.9]) (10000000.0) true
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 ([10.0; 6000001.0; (-30.0); 40.0; (-50.0)]) (13.0) false
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 ([5.5; 6.2; 7.9; 8.1]) (9999999.0) true
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 ([10.0; 20.0; (-30.0); 40.0; (-50.0); 20.0]) (126.0) true
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 ([10000000.0; 9000000.0; 8000001.0; 8000000.0; 7000000.0; 6000000.0; 2000001.0]) (10000001.0) true
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 ([5.5; 6.2; 7.9; 8.1; 8.855464118192813; 5.6573184258702085; 11.869088428731756; 6.2]) (10000001.0) true
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 ([100.0; 9999999.0; (-400.0); 19.0]) (8000001.0) false
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 ([8000001.0; 1000.0; 9999998.0; 10000000.0; 9000000.0; 10.0; 9999999.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0; 9999998.0]) (20.0) false
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 ([]) (2000.0) true
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 ([2000000.0; 10000000.0; 9000000.0; 8000000.0; 6000000.0; 2000000.0; 7999999.0]) (125.0) false
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 ([(-200.0); 10.0; 20.0; (-30.0); 40.0; (-50.0)]) (9000000.0) true
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 ([(-200.0); 10.0; (-200.0); 11.0; (-30.0); 40.0; (-50.0)]) (8000000.0) true
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 ([5.5; 2.1549458848411773; 6.2; 7.9]) (9999999.0) true
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 ([10.0; 20.0; (-30.0); 40.0; 500.0; 20.0]) (126.0) false
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 ([10000000.0; 9000000.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0; 6000000.0]) (99.0) false
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 ([2.194922883433771; 6.2; 7.9; 8.1]) (9999999.0) true
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 ([1.0; 0.0; 1.0; 0.0; 0.0; 0.0; 1.0; 0.0; 1.0; 0.0]) ((-1.0)) false
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 ([1000.0; 500.0; 250.0; 125.0; 6.635714530100879; 62.5; 31.25; 31.25]) (499.0) false
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 ([2000000.0; 501.0; 10000000.0; 9000000.0; 8000000.0; 6000000.0; 2000000.0; 8000000.0; 8000000.0]) (10000001.0) true
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 ([10.0; 20.0; 14.0; 40.0; (-50.0)]) (12.0) false
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 ([10.0; 20.0; (-30.0); 40.0; (-50.0); (-50.0)]) (12.0) false
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 ([10000000.0; 9000000.0; 10000001.0; 10.0; 8000000.0; 6000000.0; 2000000.0; 10000001.0]) (8000002.0) false
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 ([5.5; 6.2; 7.9; 8.1; 6.2; 6.2]) (1.0) false
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 ([2000000.0; 10000000.0; 9000000.0; 8000000.0; 6000000.0; 2000000.0; 7999999.0]) (200.0) false
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 ([100.0; (-200.0); 300.0; (-400.0); 500.0]) (12.0) false
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 ([0.1]) (1001.0) true
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 ([100.0; (-200.0); 300.0; (-400.0); 500.0; 499.0; (-600.0)]) (9000000.0) true
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 ([1000.0; 500.0; 250.0; 125.0; 6.635714530100879; 62.5; 31.25; 31.25; 100.0]) (499.0) false
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 ([2000000.0; 10000001.0; 9000000.0; 8000000.0; 6000000.0; 2000000.0; 8000000.0]) (10000001.0) false
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 ([2000000.0; 10000002.0; 8000002.0]) (2000.0) false
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 ([5.5; 6.2; 7.934953681964755; 8.1; 5.6573184258702085; 6.2]) (10.0) true
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 ([10.0; 20.0; (-30.0); 40.0; (-50.0); (-50.0)]) ((-61.0)) false
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 ([2000000.0; 10000000.0; 9000000.0; 8000000.0; 6000000.0; 8000000.0]) (9999999.0) false
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 ([100.0; 2000000.0; 300.0; (-400.0); 500.0]) ((-1.0)) false
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 ([10.0; 20.0; (-30.0); 40.0; 499.0; (-30.0)]) (14.0) false
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 ([5.5; 2.8; 6.2; 8.1]) (2000001.0) true
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 ([100.0; 2000.0; (-200.0); 0.0; 500.0; 300.0]) (13.0) false
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 ([2000000.0; 9000000.0; 8000000.0; 6000000.0; 2000001.0; 8000000.0]) ((-51.0)) false
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 ([100.0; 9999999.0; (-400.0)]) (8000001.0) false
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 ([8000001.0; 9999998.0; 9000000.0; 10.0; 9999999.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0]) (10000001.0) true
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 ([100.0; (-200.0); 300.0; (-400.0); 500.0; (-600.0); 300.0]) (1.0) false
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 ([2000000.0; 9000000.0; 8000000.0; 6000000.0; 2000001.0; 8000000.0]) ((-52.0)) false
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 ([2000000.0; 10000000.0; 200.0; 7000000.0; (-30.0); 6000000.0; 2000000.0]) (10000000.0) false
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 ([5.5; 6.2; 7.9; 8.565673083320917]) (13.0) true
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 ([6.2; 7.9; 8.1; 6.2; 6.2]) (8000001.0) true
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 ([10000000.0; 9000000.0; 10000001.0; 10.0; 8000000.0; 6000000.0; 2000000.0; 10000001.0; 10000000.0]) (10.0) false
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 ([2000000.0; 10000000.0; 9000000.0; 8000000.0; 6000000.0; 2000000.0; 7999999.0; 2000000.0]) (200.0) false
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 ([10000000.0; 9000000.0; 10000001.0; 9.0; 8000000.0; 6000000.0; 10000001.0]) ((-400.0)) false
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 ([10.0; 20.0; 21.0; 300.0; (-30.0); 40.0; 11.0; 10.0]) (10.0) false
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 ([10.0; 20.0; (-30.0); (-50.0); 40.0]) (13.0) false
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 ([5.5; 2.1549458848411773; 6.2; 7.9]) ((-30.0)) false
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 ([(-200.0); 300.0; 8000000.0; (-400.0); (-600.0); 300.0; (-200.0)]) (100.0) false
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 ([10000000.0; 9000000.0; 10000001.0; 2000001.0; 10.0; 8000000.0; 6000000.0; 2000000.0]) (10.0) false
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 ([5.5; 6.2; 7.9]) ((-1.0)) false
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 ([9.0; 20.0; 40.0; (-50.0)]) (499.0) true
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 ([(-200.0); 300.0; 8000000.0; (-600.0); 300.0]) (100.0) false
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 ([100.0; 9999999.0; (-400.0); 19.0]) (8000000.0) false
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 ([2.194922883433771; 6.2; 7.9; 8.1]) (9999998.0) true
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 ([5.5; 2.194922883433771; 6.2; 8.1]) (125.0) true
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 ([100.0; 1999999.0; 2000000.0; 300.0; 500.0; (-600.0)]) (8000000.0) true
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 ([10.0; 20.0; (-30.0); 40.0; (-50.0)]) (16.0) false
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 ([5.0]) (5.0) false
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 ([10.0]) (5.0) false
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 ([4.0]) (5.0) true
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 ([5.0; 5.0; 5.0]) (5.0) false
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 ([1.0; 2.0; 3.0; 4.0]) (5.0) true
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 ([10.0; 20.0; 30.0]) (5.0) false
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 ([(-5.0); 10.0; (-3.0); 1.0]) (0.0) false
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 ([0.0; 0.0; 0.0; 0.0]) (5.0) true
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 ([(-5.0); (-4.0); (-3.0)]) ((-6.0)) false
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 ([10000000.0; 9000000.0; 8000000.0; 7000000.0; 6000000.0; 2000000.0]) (2000.0) false
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 ([10.0; 20.0; (-30.0); 40.0; (-50.0)]) (6000000.0) true
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 ([100.0; 200.0; 300.0; 0.1; 0.2; 0.3]) (6000000.0) true
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 ([10.0; 20.0; (-30.0); 40.0; (-50.0); 20.0]) (6000000.0) true
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 ([10000000.0; 9000000.0; 8000000.0; 2000.0; 6000000.0; 2000000.0]) (2000.0) false
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 ([5.5; 6.2; 7.9; 8.1]) (300.0) true
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 ([6.2; 7.9; 8.1]) (300.0) true
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 ([100.0; 200.0; 300.0; 0.1; 0.2; 0.3]) (40.0) false
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 ([5.5; 6.2; 7.9]) ((-200.0)) false
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 ([5.5; 6.2; 7.9]) (8000000.0) true
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 ([5.5; 6.2; 7.9]) (300.0) true
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 ([100.0; 200.0; 300.0; 0.1; 0.2; 0.3; 0.2]) (0.0) false
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 ([5.5; 6.2; 7.9; 7.9]) (300.0) true
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 ([6.2; 7.9; 7.9]) (300.0) true
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 ([10000000.0; 9000000.0; 8000000.0; 2000.0; 6000000.0; 2000000.0]) (10000001.0) true
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 ([100.0; 200.0; 300.0; 0.1; 0.2; 0.3; 0.2; 100.0]) (0.0) false
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 ([100.0; (-200.0); 300.0; (-400.0); 500.0; (-600.0)]) (2000.0) true
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 ([6.2; 7.9]) ((-201.0)) false
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 ([1000.0; 500.0; 250.0; 125.0; 62.5; 30.807804019985152]) (2000.0) true
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 ([1000.0; 0.7; 500.0; 250.0; 125.0; 62.5; 31.25]) (2000.0) true
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 ([6.4133956835438735; 7.9]) ((-200.0)) false
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 ([10.0; 20.0; 15.0; 40.0; (-50.0); 20.0]) (6000000.0) true
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 ([7.9; 7.9; 7.9]) (1000.0) true
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 ([10.0; 20.0; (-30.0); 40.0; (-50.0); 20.0]) (9.0) false
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 ([100.0; 200.0; 300.0; 0.06967522411157957; 0.2; 0.3; 0.2; 100.0]) (0.0) false
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 ([1000.0; 500.0; 250.0; 125.0; 62.5; 30.807804019985152]) (8000000.0) true
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 ([10.0; 20.0; (-30.0); (-51.0); 40.0; (-50.0); 20.0]) (6000000.0) true
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 ([5.766499924540022; 7.9; 7.9]) (300.0) true
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 ([5.5; 6.2; 7.9; 6.2]) (300.0) true
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 ([10.0; 20.0; (-51.0); 40.0; (-50.0); 20.0]) (6000000.0) true
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 ([5.5; 6.2; 7.9; 6.2]) (301.0) true
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 ([100.0; 200.0; 300.0; 0.1; 0.2; 0.3; 0.2]) (40.0) false
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 ([10000000.0; 9000000.0; 8000000.0; 2000.0; 6000000.0; 500.0; 2000000.0]) (2000.0) false
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 ([10.0; 20.0; (-51.0); 40.0; (-50.0); 200.0; 20.0]) (6000000.0) true
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 ([5.5; 6.2212876393256; 6.2; 7.9; 6.2]) (302.0) true
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 ([1000.0; 500.0; 250.0; 125.0; 62.5; 30.807804019985152; 500.0]) (2001.0) true
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 ([1000.0; 500.0; 250.0; 62.5; 30.807804019985152]) (2000.0) true
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 ([5.5; 5.50048632089892; 7.9; 7.9]) (300.0) true
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 ([1000.0; 500.0; 250.0; 62.5; 30.807804019985152; 62.5]) (2000.0) true
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 ([5.5; 6.2; 8.8519061638015]) (300.0) true
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 ([5.5; 5.50048632089892; 7.9]) (300.0) true
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 ([5.5; 7.9]) ((-200.0)) false
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 ([10000000.0; 9000000.0; 8000000.0; 2000.0; 6000000.0; 100.0; 8000000.0]) (2000.0) false
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 ([5.5; 7.9]) ((-199.0)) false
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 ([100.0; 200.0; 300.0; 0.1; 0.2; 0.3; 0.2; 100.0]) (9.0) false
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 ([1000.0; 500.0; 250.0; 62.5; 30.807804019985152]) ((-200.0)) false
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 ([500.0; 250.0; 62.5; 30.807804019985152]) (2000.0) true
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 ([6.576799211228067; 5.5; 5.50048632089892; 6.2212876393256; 7.9; 7.9]) (300.0) true
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 ([100.0; 200.0; 300.0; 0.1; 0.2; 0.3]) (302.0) true
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 ([6.2; 7.9]) (250.0) true
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 ([6.576799211228067; 5.5; 5.50048632089892; 6.2212876393256; 7.9]) (300.0) true
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 ([10.0; 20.0; (-30.0); 39.0; 40.0; (-50.0)]) (6000000.0) true
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 ([5.5; 7.9]) (2001.0) true
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 ([5.871122108907659; 6.2; 7.9; 6.2]) (301.0) true
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 ([5.5; 6.2212876393256; 6.2; 7.9; 6.2]) ((-200.0)) false
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 ([10.0; 20.0; (-30.0); 39.0; 40.0; (-50.0)]) (302.0) true
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 ([1000.0; 500.0; 250.0; 6000000.0; 62.5; 31.25]) (2000.0) false
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 ([10000000.0; 9000000.0; 8000000.0; 2000.0; 6000000.0; 2000000.0]) (10000000.0) false
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 ([5.5; 5.50048632089892; 0.5; 7.9; 7.9]) (300.0) true
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 ([6.2; 7.9]) (299.0) true
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 ([1000.0; 500.0; 250.0; 125.0; 30.807804019985152; 500.0]) (2001.0) true
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 ([10.0; 20.0; (-30.0); (-51.0); 40.0; (-50.0); 20.0]) ((-399.0)) false
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 ([10000000.0; 9000000.0; 8000000.0; 2000.0; 6000000.0; 500.0; 2000000.0]) (15.0) false
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 ([5.5; 6.6284378542197375; 5.50048632089892; 7.9; 7.9]) (300.0) true
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 ([6.990844960737688; 5.5; 6.2; 7.9; 8.1]) (300.0) true
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 ([6.2]) ((-201.0)) false
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 ([100.0; 200.0; 0.1; 0.2; 0.3; 0.2]) (0.0) false
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 ([5.5; 6.38359489632532; 8.8519061638015]) (300.0) true
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 ([6.2; 7.9; 7.9]) (299.0) true
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 ([1.430414675639685; 6.2; 7.9; 0.32055210364227493]) (300.0) true
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 ([100.0; 200.0; 300.0; 0.2; 0.3]) (1.0) false
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 ([7.9; 7.9; 7.9; 7.9]) (1000.0) true
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 ([5.5; 6.878384299672373; 7.9]) (15.0) true
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 ([30.0; 97.0; 90.0; (-200.0); 59.0]) (0.0) false
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 ([30.0; 97.0; 90.0; 59.0]) (0.0) false
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 ([5.5; 6.6284378542197375; 5.50048632089892; 7.9; 7.9]) (299.0) true
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 ([1000.0; 500.0; 250.0; 125.0; 62.5; 30.807804019985152]) (7999999.0) true
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 ([6.2; 7.9; 6.2]) ((-201.0)) false
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 ([1000.0; 500.0; 250.0; 62.5; 62.534685136963134; 30.807804019985152; 62.5]) (2000.0) true
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 ([10000000.0; 9000000.0; 8000000.0; 2000.0; 6000000.0; 100.0; 8000000.0]) ((-50.0)) false
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 ([6.110733640513043; 5.5; 6.2]) (8000000.0) true
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 ([10.0; 20.0; (-51.0); 40.0; (-50.0); 20.0; 40.0]) (6000000.0) true
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 ([10.0; 20.0; (-51.0); 40.0; (-50.0); 20.0; (-51.0)]) (6000001.0) true
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 ([100.0; 200.0; 300.0; 0.1; 0.2; 0.3; 0.2; 100.0]) (8.0) false
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 ([2.5; 7.9; 7.9; 7.9]) (1000.0) true
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 ([1000.0; 500.0; 250.0; 62.5; 30.807804019985152; 62.5]) (200.0) false
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 ([(-400.0); 100.0; (-200.0); 300.0; (-400.0); 500.0; (-600.0); (-600.0)]) (302.0) false
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 ([100.0; 200.0; 300.0; 0.06967522411157957; 0.2; 0.3; 0.2; 100.0; 0.2]) (0.0) false
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 ([10000000.0; 9000000.0; 8000000.0; 2000.0; 6000000.0; 100.0; 8000000.0]) (10000001.0) true
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 ([5.871122108907659; 6.2; 7.9]) (301.0) true
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 ([7.9; 7.9; 7.9; 7.9; 7.9]) (1000.0) true
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 ([6.576799211228067; 5.5; 1.5311576847949309; 5.50048632089892; 6.2212876393256; 7.9; 7.9]) ((-199.0)) false
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 ([3.284373826304595; 1000.0; 500.0; 250.0; 62.5; 30.807804019985152; 500.0]) (2000.0) true
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 ([7.9; 7.9; 7.9; 7.9; (-0.28791951724548404); (-0.28791951724548404)]) (1000.0) true
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 ([0.2; 62.5; (-63.579573934400166); 0.5; 98.82739614126038; (-0.28791951724548404); (-50.78504214587984); 58.062454697705476; 55.110190228263775; 10.520189946545017]) (0.0) false
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 ([10.0; 20.0; (-30.0); 40.0; (-50.0)]) (59.0) true
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 ([1000.0; 500.0; 250.0; 62.5; 30.807804019985152; (-50.78504214587984); 62.5]) (2000.0) true
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 ([10000001.0; (-200.0); 300.0; (-400.0); 500.0; (-600.0)]) (1999.0) false
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 ([5.5; 6.2]) (300.0) true
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 ([10000000.0; 9000000.0; 7999999.0; 2000.0; 6000000.0; 2000000.0]) (10000001.0) true
    printfn "ok 424 HEP_OK_TOKEN"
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
    printfn "OK"
    0
