module Test

open System
open Solution

let check (c: int) (numbers: float list) (threshold: float) (expected: bool) : unit =
    let result = hasCloseElements numbers threshold
    if result <> expected then
        failwithf "case %d: got %b, expected %b" c result expected

let chunk0000 () =
    check 0 [1.0; 2.0; 3.9; 4.0; 5.0; 2.2] (0.3) true
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 [1.0; 2.0; 3.9; 4.0; 5.0; 2.2] (0.05) false
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 [1.0; 2.0; 5.9; 4.0; 5.0] (0.95) true
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 [1.0; 2.0; 5.9; 4.0; 5.0] (0.8) false
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 [1.0; 2.0; 3.0; 4.0; 5.0; 2.0] (0.1) true
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 [1.1; 2.2; 3.1; 4.1; 5.1] (1.0) true
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 [1.1; 2.2; 3.1; 4.1; 5.1] (0.5) false
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 [1.0; 2.5; 3.0; 4.5; 5.0; 6.5] (0.4) false
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 [1.0; 2.0; 3.0; 2.9; 5.0; 6.0] (0.1) false
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 [0.5; 0.6; 0.7; 0.8; 0.9] (0.05) false
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 [10.5; 20.5; 30.5; 25.5; 40.5] (4.0) false
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 [1.1; 2.2; 3.3; 4.4; 5.5; 6.6; 7.7] (0.2) false
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 [0.1; 0.5; 1.0; 1.5; 2.0] (0.1) false
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 [1.2; 2.4; 3.6; 4.8] (0.8) false
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 [(-1.0); (-0.5); 0.0; 0.5; 1.0] (0.3) false
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 [(-2.0); 2.0; 3.0; 4.0] (1.5) true
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 [1.0; 2.0; 3.0; 4.0; 5.0] (0.5) false
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 [1.0; 2.0; 2.9; 5.0; 6.0] (4.4) true
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 [1.0; 2.0; 3.0; 4.0; 5.0] (1.0) false
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 [1.0; 2.0; 3.0; 4.0; 5.0; 4.0] (6.6) true
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 [1.0; 2.5; 3.0; 4.5; 5.0; 6.5] (0.5837785211547324) true
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 [1.0; 2.0; 3.0; 6.0] (1.4684959831900988) true
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 [1.0; 2.0; 3.0; 4.0; 5.0; 4.0] (1.5) true
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 [0.1; 0.5; 1.0; 1.5; 2.0] (5.0) true
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 [1.0; 2.0; 3.0; 6.0] (0.5) false
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 [1.0; 2.0; 3.0; 4.0; 5.0; 4.0; 3.1145064227603365] (1.5) true
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 [1.0; 2.0; 3.0; 2.9; 5.0; 6.0; 6.6] (0.1) false
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 [(-2.0); 2.0; 3.0; 4.0] (1.7909669082553559) true
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 [(-1.0); (-0.5); 0.0; 0.5; 1.0] (0.05) false
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 [0.1; 0.5; 1.5; 2.0] (0.1) false
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 [10.5; 20.5; 30.5; 25.5; 40.5; (-1.0)] (4.0) false
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 [1.0; 1.4684959831900988; 3.0; 4.0; 5.0; 4.0] (6.6) true
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 [1.0; 2.0; 3.0] (1.4684959831900988) true
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 [1.0; 2.0; 3.0; 2.9; 5.0; 3.1145064227603365; 6.6] (0.001597775988153055) false
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 [1.0; 2.0; 3.0; 4.0; 5.0; 4.0; 0.001597775988153055] (6.622770022559026) true
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 [0.5; 0.7; 0.8; 0.9] (0.05) false
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 [1.0; 2.0; 3.0; 4.0; 5.0] (1.4453152842907233) true
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 [1.0; 2.5; 3.0; 4.5; 5.0; 6.5] (0.3) false
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 [2.2; 3.3; 4.4; 5.5; 6.6; 7.7] (0.2) false
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 [1.0; 3.0; 4.0; 5.0] (0.5) false
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 [0.1; 0.5; 1.0; 1.5; 2.0; 0.5] (0.4) true
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 [1.0; 2.0; 3.0; 2.9; 5.0; 6.0; 2.0; 2.0] (0.4395081641974091) true
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 [1.0; 2.5; 3.0; 4.5; 6.5] (0.3) false
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 [1.0; 2.0; 3.0; 4.0; 5.0; 2.4442803957785837; 1.0] (0.5) true
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 [1.0; 3.0; 4.0; 5.0] (30.5) true
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 [1.0; 2.5; 3.0; 4.5; 5.0; 5.40171670636793; 5.40171670636793] (0.3) true
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 [0.5; 0.6; 0.7; 0.8] (3.1145064227603365) true
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 [1.0; 2.0; 6.0] (1.4684959831900988) true
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 [1.2; 2.4; 5.5; 4.8] (2.4) true
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 [2.2; 3.3; 4.4; 5.5; 6.6; 7.7; 5.5] (0.2) true
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 [1.0; 2.0; 3.0; 6.0] (0.4) false
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 [(-2.0); 3.0; 4.0] (1.7909669082553559) true
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 [0.1; 0.5; 1.0; 1.5; 2.0] (0.4) false
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 [0.1; 0.5; 1.0; 1.5; 2.0; 6.0] (4.029509770611085) true
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 [1.2; 2.4; 6.622770022559026; 4.8] (3.0791117034371744) true
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 [1.0; 2.5; 3.0; 4.5; 5.0; 6.5; 5.51097214523066] (0.5837785211547324) true
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 [0.1; 0.5; 1.0; 1.5; 2.0] (4.8) true
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 [1.0; 2.0; 3.0; 2.9; 5.0; 3.1145064227603365; 6.6] (25.5) true
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 [1.0; 2.0; 3.0; 2.9; 5.0; 6.0; 2.0; 2.0] (10.5) true
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 [1.0; 3.0] (4.28359856787508) true
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 [1.0; 2.0; 3.0; 2.9; 6.0] (0.1) false
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 [1.2; 2.4; 6.32960401348287; 4.8] (2.4) true
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 [(-2.0); 4.029509770611085; 3.0; 4.0] (1.5) true
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 [1.2; 2.4; 6.32960401348287; 4.8] (2.5) true
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 [1.0; 2.0; 3.0; 2.9; 5.0; 6.0; 2.0] (0.1) true
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 [1.2; 2.4; 6.32960401348287; 4.8] (0.1) false
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 [1.2; 2.4; 6.32960401348287; 4.220732489926661] (1.5434921314453987) true
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 [(-1.0); (-0.5); 0.0; 0.5; 1.0] (3.0791117034371744) true
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 [2.0; 3.0] (0.4) false
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 [0.1; 0.5; 1.0; 1.5; 2.0; 0.5] (0.5872031050795127) true
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 [10.5; 20.5; 30.5; 25.5; 40.5] (4.08640576656449) false
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 [0.5; 0.7; 0.8; 0.9] (0.5956038469909051) true
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 [1.0; 2.0; 3.0; 4.0; 5.0; 4.0; 3.1145064227603365; 3.7502832308571223] (1.5) true
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 [(-2.0); 2.0; 3.0; 4.0] (6.622770022559026) true
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 [10.5; 30.5; 25.5; 40.5] (4.08640576656449) false
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 [0.1; 0.5; 1.0; 1.5; 2.0] (0.5872031050795127) true
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 [1.0; 2.0; 3.0; 4.0; 5.0; 4.0; 0.001597775988153055; 4.08640576656449] (6.622770022559026) true
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 [1.0; 2.0; 3.0; 6.0; 2.0] (0.4) true
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 [1.2; 2.4; 6.32960401348287; 4.8; 2.4] (2.4) true
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 [1.2; 2.4; 6.622770022559026; 4.8] (9.342174793939517) true
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 [2.4; 6.32960401348287; 4.8] (2.4) true
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 [1.2; 2.4; 6.622770022559026; 4.8] (7.7) true
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 [1.0; 9.342174793939517; 4.0; 5.0] (30.5) true
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 [1.0; 2.0; 3.0; 4.0; 5.0] (6.622770022559026) true
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 [0.1; 0.5; 1.0; 1.5; 2.0; 2.7536386742063454] (0.5872031050795127) true
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 [0.5; 0.6; 0.7; 0.8; 0.5956038469909051] (7.7) true
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 [(-1.0); 1.0; 0.0; 0.5; 1.0] (0.3) true
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 [1.0; 2.0; 3.0; 2.9; 5.0; 6.0; 2.0; 2.0] (5.5) true
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 [1.0; 2.0; 3.0; 2.9; 5.0; 6.0; 2.0; 2.0] (0.46346457679116604) true
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 [1.0; 2.5; 3.0; 5.0; 6.5; 0.4395081641974091] (0.5837785211547324) true
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 [2.2; 3.3; 4.4; 5.5; 6.6; 7.7; 5.5] (3.3) true
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 [(-2.0); 2.0; 3.0; 4.0] (0.05) false
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 [2.2; 3.3; 4.4; 5.5; 6.6; 7.7; 5.5] (0.22976043999045262) true
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 [1.2; 2.4; 6.622770022559026; 4.8] (1.5434921314453987) true
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 [1.2; 2.4; 6.622770022559026; 4.8] (1.6376315868318712) true
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 [2.2; 3.3; 4.4; 5.5; 7.7; 5.5] (0.22976043999045262) true
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 [1.0; 0.0; 0.5; 1.0] (0.3) true
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 [1.2; 2.4; 6.32960401348287; 4.8] (0.22976043999045262) false
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 [1.2; 2.4; 6.32960401348287; 4.8; 2.4] (0.22976043999045262) true
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 [1.2; 2.4; 3.6; 4.8; 1.2] (0.8) true
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 [1.0; 2.0; 3.0; 2.9; 5.0; 6.0] (1.2) true
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 [1.0; 2.0; 3.0; 4.0; 5.0; 4.0; 3.1145064227603365; 3.7502832308571223; 4.814818917148268] (1.5) true
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 [1.2; 2.4; 6.32960401348287; 4.8] (1.8783433029023973) true
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 [1.2; 2.4; 6.32960401348287; 4.8; 4.8; 1.6616978677034633] (0.09078602525716209) true
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 [1.0; 2.5; 3.0; 3.907675941633249; 5.0; 6.5; 4.5] (0.6417930585021959) true
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 [1.0; 2.0; 3.0; 2.9; 5.0; 6.0; 2.518151204418766; 2.0] (2.0) true
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 [(-2.0); 4.029509770611085; 3.0; 4.0] (25.5) true
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (1.0) false
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005] (1e-05) false
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 [0.01; 0.02; 0.03; 0.04; 0.05] (0.001) false
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (0.1) false
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (1e-07) false
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (0.5) false
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 [0.5; 1.5; 2.5; 3.5; 4.5] (0.25) false
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 [2.0; 4.0; 6.0; 8.0; 10.0] (0.4) false
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 [0.01; 0.02; 0.03; 0.04; 0.05; 0.06] (0.001) false
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 [1.0; 2.0; 2.9; 3.0; 3.1; 4.0; 5.0; 6.0] (0.2) true
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 1.0] (1.0) true
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (0.0002) false
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (0.01) false
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 [2.0; 4.0; 6.0; 0.4; 10.0] (0.3534420658062394) false
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 [1.0; 0.02; 3.0; 4.0; 5.0; 6.0; 7.0; 0.02] (0.01) true
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 [0.5; 1.5; 2.5; 3.5; 4.5] (1e-05) false
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 [0.01; 2.9; 0.03; 0.04; 0.05; 0.06] (0.001) false
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (1.1411672170968274) true
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 [2.0; 4.0; 6.0; 8.0; 10.0] (0.02) false
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (0.0002) false
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 [0.5; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (0.7151289158513581) true
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 [2.0; 4.0; 6.0; 8.0; 10.0] (4.5) true
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 1.0] (0.5876482754436165) true
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 [0.01; 2.9; 0.03; 0.04; 0.05; 0.06; 0.01] (0.001) true
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 [0.01; 1e-07; 0.03; 0.04; 0.05; 0.06] (0.03) true
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (0.05) false
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 [0.01; 0.03; 0.04; 0.06] (0.001) false
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 [0.01; 0.02; 0.03; 0.04; 0.05] (0.0009536407568491921) false
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005] (3.0) true
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 [0.5; 1.5; 2.5; 3.5; 4.5] (10.0) true
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 3.0] (0.0002) true
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0] (1.1411672170968274) true
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 [0.01; 0.02; 0.03; 0.03791583967678999; 0.05; 0.06] (0.001) false
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (0.5815567161870863) true
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 [0.01; 2.9; 2.419821239840023; 0.03; 0.04; 0.05; 0.06] (0.001) false
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 [0.01; 0.02; 0.03; 0.03791583967678999; 0.06] (0.001) false
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005] (3.496608712535931) true
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 0.001; 7.0] (1e-07) false
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0] (0.01) false
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0001] (3.0) true
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 [0.0001; 0.0002; 0.0003; (-0.27533868871906764); 0.0004; 0.0005] (3.0) true
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 [5.0; 0.01; 0.02; 0.03; 0.03791583967678999; 0.05; 0.06] (0.001) false
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 [0.01; 0.02; 0.03; 2.419821239840023; 0.04; 0.05] (0.4) true
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 [1.0; 2.0; 2.9; 3.0; 3.1; 4.0; 5.0; 6.0] (0.7065364188537329) true
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 [5.0; 0.01; 0.02; 0.03; 0.05; 0.06] (0.001) false
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 [2.0; 4.0; 6.0; 5.4033516333681195; 0.4] (0.3534420658062394) false
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005] (0.03791583967678999) true
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 [1.0; 2.0; 2.9; 3.0; 3.1; 4.0; 5.0; 6.0] (0.23476792155713733) true
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 [0.01; 0.0005; 0.03; 0.04; 0.06] (0.001) false
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 [2.0; 4.0; 6.0; 10.0] (0.02) false
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 1.0] (1.4554927325266915) true
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (0.5387982733401486) false
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 [0.01; 0.02; 0.03; 0.03791583967678999; 0.06; 0.06] (0.001) true
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 [1.0; 2.4342970911810413; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0] (1.1411672170968274) true
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 [1.0; 0.01; 2.9; 3.0; 3.1; 4.0; 5.0; 6.0] (0.2) true
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (0.03) false
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 [1.0; 0.01; 2.9; 3.0; 5.582758456545748; 3.1; 4.0; 5.0; 6.0] (0.2) true
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 [0.01; 2.9; 2.419821239840023; 0.03; 0.04; 0.04634346891165053; 0.06] (0.001) false
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; (-1.0)] (5.582758456545748) true
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (27.0) true
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 [0.01; 0.0005; 0.03; 0.04; 0.06] (3.5) true
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 [2.0; 4.0; 6.0; 8.0; 5.403976711699473; 10.0] (0.02) false
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 [1.0; 2.419821239840023; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (1.1411672170968274) true
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 [1.0; 0.01; 3.0; 3.1; 0.23476792155713733; 4.0; 5.0; 6.0] (0.24986270391526247) true
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 [0.01; 0.02; 0.03; 2.419821239840023; 0.04; 0.05; 0.05] (5.0) true
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 [0.01; 0.03; 0.05; 0.06] (2.419821239840023) true
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 [0.01; 0.02; 0.03; 0.03791583967678999; 0.05; 0.06; 0.01] (0.001) true
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 [2.0; 4.0; 6.0; 8.0; 5.403976711699473; 10.0] (10.0) true
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 [2.0; 4.0; 6.0; 5.4033516333681195; 0.4] (0.0004) false
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 [0.01; 0.03; 0.04; 0.06; 0.01] (0.001) true
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 [1.0; 2.0; 3.0; 4.0; 0.0005; 6.0; 7.0] (1.1411672170968274) true
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0] (1e-07) false
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 [0.01; 0.0005; 0.03; 0.04; 0.06] (1.4554927325266915) true
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 [0.0001; 0.0002; 0.0003; (-0.006819962504528854); 0.0004; 0.0005] (5.0) true
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 [0.01; 0.02; 0.03; 0.03791583967678999; 0.05; 0.06; 0.01; 0.06] (0.001) true
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005] (4.922894421556738) true
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 3.0] (0.5) true
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 [0.01; 0.02; 0.03; 0.05; 0.06; 0.01] (0.8868666223424293) true
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0] (4.5) true
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0] (0.02) false
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 [2.0; 8.0; 6.0; 8.0; 10.0] (0.04634346891165053) true
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 [1.0; 0.02; 3.0; 5.0; 6.0; 7.0; 0.02] (0.01) true
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 [0.01; 0.0005; 0.03; 0.04; 0.06] (10.0) true
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 27.0] (0.5) true
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 [5.0; 0.01; 0.02; 0.03; 0.05; 0.06] (3.0) true
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 [0.0001; 0.0002; 0.0003; (-0.27533868871906764); 0.0009536407568491921; 0.0004; 0.0005] (3.0) true
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 [0.01; 0.02; (-0.27533868871906764); 0.04; 0.05] (0.0009536407568491921) false
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 [0.0001; 0.0002; 0.0003; (-0.006819962504528854); 0.0004; 0.0005] (7.2430807150773235) true
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; (-1.0)] (0.0002) true
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 [0.0001; 0.0003; (-0.006819962504528854); 0.0004; 0.0005] (7.2430807150773235) true
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 [1.0; 2.0; 3.0; 4.0; 5.201263047726941; 6.0; 2.0] (6.228903746346452) true
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 [5.0; 0.01; 0.02; 0.03; 0.03791583967678999; 0.05; 0.06] (0.0005) false
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 [1.0; 0.02; 3.0; 5.0; 6.0; 7.0; 0.02] (1e-07) true
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 [2.0; 4.0; 6.0; 5.403976711699473; 10.0] (0.02) false
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005] (4.054570532215202) true
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 [2.0; 4.0; 6.0; 8.0; 10.0; 4.0] (4.553455122105357) true
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (0.9542865797125952) true
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 [0.01; 0.02; 0.03; 0.05; 0.06; 0.01] (1.51437445552473) true
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 [1.0; 2.4342970911810413; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0] (27.0) true
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (26.282659737726185) true
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 [0.5; 1.5; 2.5; 3.5; 4.5] (1.0) false
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 [5.0; 0.01; 0.02; 0.03; 0.03791583967678999; 0.05; 0.7065364188537329] (0.04) true
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 [5.0; 0.01; 0.027867437909801628; 0.02; 0.03; 0.03791583967678999; 0.05; 0.7065364188537329] (0.0541052002900725) true
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 [1.0; 0.01; 2.9; 3.0; 3.1; 4.0; 5.0; 6.0; 3.0] (0.2) true
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 [1.0; 0.01; 2.9; 3.0; 3.1; 4.0; 5.0; 6.0] (27.0) true
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (4.553455122105357) true
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 [1.0; 0.06; 2.0; 3.0; 4.0; 5.0; 6.0] (4.5) true
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 [0.0001; (-0.22767713648120685); 0.0002; 0.0003; 0.0004; 0.0005] (4.304215741453683) true
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 [2.0; 4.0; 6.0; 8.0; 10.0] (1e-07) false
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0001] (4.213857109216827) true
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 [0.0002; 0.0003; (-0.27533868871906764); 0.0004; 0.0005; 0.0005] (3.0) true
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 [1.0; 2.0; 3.1860965862717294; 3.0; 4.0; 5.0; 6.0; 7.0] (1.0) true
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 [1.0; 2.0; 3.0; 4.0; 5.201263047726941; 6.0; 2.0] (0.0541052002900725) true
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 1.0] (0.2) true
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0004] (3.0) true
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 [2.0; 8.0; 6.0; 8.0; 10.0; 8.0] (0.04634346891165053) true
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 [5.0; 0.5; 0.01; 0.027867437909801628; 0.02; 0.03; 0.03791583967678999; 0.05; 0.7065364188537329] (0.0541052002900725) true
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 3.377369558845854; 27.0; (-3.5); 3.5] (0.9542865797125952) true
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0003] (0.03791583967678999) true
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 [1.0; 5.0733752090151265; 0.01; 2.9; 3.0; 3.1; 4.0; 5.0; 6.0] (4.213857109216827) true
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 [0.01; 0.02; 0.03; 0.05; 0.06; 0.01; 0.02] (0.8868666223424293) true
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 4.304215741453683; 3.5] (0.9542865797125952) true
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 [2.0; 4.0; 6.0; 5.4033516333681195; 0.4; 4.0] (27.0) true
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 [0.5; 2.5; 3.5; 4.5] (1.51437445552473) true
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 [0.01; 0.02; 0.03; 0.04; 0.05; 0.06] (0.0010156175400534142) false
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 [1.0; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0] (0.02) false
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 [0.0; (-1.0); 1.0; 2.0; 3.0; 2.0606451994556956; 27.0; (-3.5); 3.5] (0.0002) false
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0; 2.0] (1.1411672170968274) true
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (7.0) true
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 [1.0; 0.06; 2.0; 3.0; 4.0; 5.0; 6.0] (4.707106369313676) true
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 [0.01; 0.02; 0.03; 0.04; 0.05; 0.02] (0.9542865797125952) true
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 [2.0; 4.0; 6.0; 8.0; 5.403976711699473; 10.0; 8.0] (10.0) true
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 [0.0003; 0.0; (-1.0); 1.0; 2.0; 3.336555491090113; 4.0; 27.0; (-3.5); 3.5; 4.0] (7.0) true
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (0.789287426857672) true
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 [1.0; 2.601345997419306; 3.7751560509542523; 0.0003; 5.0; 3.849505997336694; 6.0; 7.0] (0.05) false
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 [0.01; 2.9; 0.03; 0.04; 0.05; 0.06; 1.4554927325266915] (0.001) false
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 1.0] (0.6094785215808805) true
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 [0.01; 0.02; 0.03; 0.04; 0.05; 0.01227074844619054] (0.9542865797125952) true
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 [0.01; 2.9; 0.03; 0.04; 0.05; 0.06; 1.4554927325266915; 0.03; 0.05] (0.001) true
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 [1.0; 2.4342970911810413; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0] (5.403976711699473) true
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 [5.0; 0.01; 0.001; 0.027867437909801628; 0.02; 0.03; 0.03791583967678999; 0.05; 0.7065364188537329] (0.0541052002900725) true
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 [1.0; (-0.681675841101453); 3.0; 5.0; 6.0; 7.0; 0.02; 1.0] (0.00997168438031408) true
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 [1.9946586793360759; 0.01; 2.9; 3.0; 3.1; 4.0; 6.0] (0.2) true
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 [2.0; 4.0; 6.0; 0.4; 10.0] (7.0) true
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 [5.0; 0.01; 0.001; 0.027867437909801628; 0.02; 0.03; 0.03791583967678999; 0.05; 0.7065364188537329] (4.054570532215202) true
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 0.8868666223424293; 7.0] (0.05) false
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 [0.01; 2.9; 0.03; 0.006716836510310619; 0.04; 0.05; 0.06] (0.0003) false
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005] (2.6773314921583236) true
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 [0.0002; 0.0003; 0.0004; 0.0005; 0.0003; 0.0003] (0.789287426857672) true
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 [5.0; 0.01; 0.02; 0.042389595586331735; 0.03791583967678999; 0.05; 0.06] (0.0006358241690821189) false
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 [1.0; 2.0; 3.0; 4.0; 5.201263047726941; 6.0; 2.0] (7.480123341777553) true
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 [2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0; 2.0; 7.0] (0.49458134691437805) true
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 [1.0; (-0.681675841101453); 3.0; 5.0; 6.0; 7.0; 0.02; 1.0] (0.009949556820244546) true
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 [0.0; (-1.0); 2.601345997419306; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (0.789287426857672) true
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0005] (2.6773314921583236) true
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 [0.01; 0.0005; 0.03; 0.05932438898119835; 0.04; 0.06] (10.0) true
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 [1.0; 0.02; 3.0; 5.0; 6.0; 4.304215741453683; 7.0; 0.02] (1e-07) true
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 [0.01; 2.9; 2.419821239840023; 0.03; 0.04; 0.05; 0.06] (2.9) true
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 [1.0; 3.0; 4.0; 0.0005; 6.0; 7.0] (1.1411672170968274) true
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0005; 0.0004] (3.538513332792748) true
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 [0.01; 0.04197400456083985; 0.02; 0.03; 0.04; 0.05; 0.01227074844619054] (3.1860965862717294) true
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 [2.0; 8.0; 10.0] (1e-07) false
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 [0.01; 0.02; 0.03; 0.04; 0.05; 0.02; 0.02] (0.9542865797125952) true
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 [(-0.7729905017969014); 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0; 2.0; 7.0] (0.49458134691437805) true
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 26.59683000784765; (-3.5); 3.5] (0.5815567161870863) true
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 [1.0; 0.02; 3.0; 5.0; 6.0; 0.0010156175400534142; 7.0; 0.4999502067248638; 0.02] (0.01) true
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 [1.0; 2.601345997419306; 3.7751560509542523; 0.0003; 5.0; 3.849505997336694; 6.0] (0.05) false
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 [0.5; 1.5; 4.707106369313676; 3.5; 4.5] (0.25) true
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 [0.0002; 0.0003; 0.0004; 0.0005; 0.0003; 0.0003] (0.594009877170475) true
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 [2.0; 4.0; 6.0; 8.0; 10.0; 4.0; 8.0] (4.553455122105357) true
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 [0.5; 1.5; 4.707106369313676; 3.5; 4.5] (0.24838213403805887) true
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 [0.01; 0.02; 0.03; 0.04; 0.05; 0.02; 0.04] (1.4178614302725) true
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 [0.0001; 0.8142288290952835; 0.0002; 0.0003; 0.0004; 0.0005] (0.006716836510310619) true
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0] (6.228903746346452) true
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 [1.0; 2.0; 0.01227074844619054; 3.0; 3.1; 4.0; 5.0; 6.0] (0.2) true
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 [1.0; 2.0; 3.0; 4.0; 0.0005; 6.0; 7.0] (3.7751560509542523) true
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 [0.0001; 0.0003; (-0.006819962504528854); 0.0004; 0.0005] (2.9) true
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 [1.0; 0.0003; (-0.006819962504528854); 0.0004; 0.0005] (0.0004) true
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0] (0.24838213403805887) false
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 [0.007380301819928131; 0.03; 0.04; 0.06] (0.001) false
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 [2.0; 4.0; 6.0; 3.336555491090113; 0.4; 4.0] (27.0) true
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 [0.01; 0.02; 0.03; 0.04; 0.05] (0.9542865797125952) true
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 [1.0; 2.4342970911810413; 3.0; 4.0; 5.0; 6.0; 7.0] (1.1411672170968274) true
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 [0.01; 0.02; 0.03; 0.03791583967678999; 0.893857238944507; 0.06; 0.01] (0.0005073629595648167) true
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 1.0] (0.2827959124952115) true
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 [0.01; 0.0005; 0.03; 0.04; 0.06; 0.0005] (0.03791583967678999) true
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 [0.01; 0.04197400456083985; 0.02; 0.03; 0.04; 0.05; 0.01227074844619054] (3.683063618088875) true
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 [0.01; 0.0005; 0.03; 0.04; 0.06] (2.1457170401182233) true
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (6.228903746346452) true
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 [1.0; 3.0; 4.0; 5.0; 6.0; 7.0] (0.5387982733401486) false
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 [2.0; 4.0; 6.0; 5.4033516333681195; 0.4; 4.0] (0.0001) true
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 0.001; 7.0] (2.4342970911810413) true
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 [1.0; 2.4342970911810413; 4.0; 0.05; 5.0; 6.0; 7.0] (27.0) true
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 [1.0; 0.01; 3.0; 3.1; 0.23476792155713733; 4.0; 5.0; 6.0; 3.1] (0.24986270391526247) true
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 [1.0; 2.0; 3.0; 4.0; 2.9127653829256737; 6.0; 7.0; 1.0] (1.4554927325266915) true
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 [1.0; 2.0; 4.0; 5.0; 6.0; 7.0; 1.0] (1.0) true
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 [1.0; 3.0; 4.0; 0.0005; 6.0; 7.0; 6.0] (1.9664900052081806) true
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 [0.01; 2.9; 0.03; 0.04; 0.05; 0.06; 1.4554927325266915; 0.03; 0.05] (0.9542865797125952) true
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 [3.1; 0.0002; 0.0003; (-0.006819962504528854); 0.0004; 0.0005] (8.017463880968485) true
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 [5.0; 0.01; 0.02; 0.03; 0.03791583967678999; 0.045686543793516186; 0.05; 0.7065364188537329] (0.04) true
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 [1.0; 0.02; 5.0; 6.0; 7.0; 0.02] (2.1457170401182233) true
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 [1.0; 2.0; 3.0; 3.977951750230848; 0.05; 5.0; 6.0; 7.0] (0.24838213403805887) false
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 0.001; 7.0] (6.590944440727386e-08) false
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 [1.0; 0.02; 5.0; 6.0; 7.0; 0.02] (2.08429105386396) true
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 [1.0; 0.0004; 2.0; 3.0; 4.0; 5.0; 6.0; 0.8868666223424293; 7.0] (0.05) false
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 [1.0; 3.0; 4.0; 5.0; 6.0; 7.0] (1.4554927325266915) true
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 [0.01; 0.02; 0.03; 0.04; 0.05] (0.8868666223424293) true
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 [0.01; 0.02; 0.03; 0.04; 0.05] (0.0009414791763702169) false
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 [1.0; 2.0; 3.0; 3.315607661618798; 0.05; 5.0; 6.0; 7.0; 2.0] (0.7065364188537329) true
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 [2.0; 4.0; 6.0; 0.4; 4.0] (27.47663087802621) true
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 [1.0; 2.0; 3.1860965862717294; 3.0; 4.0; 5.0; 6.0; 7.0] (1.708086464468263) true
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0] (3.387037059022768) true
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 [2.5634647535263566; 2.0; 8.0; 6.0; 1.9946586793360759; 8.0; 10.0; 8.0] (0.04634346891165053) true
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 [1.0; 2.4342970911810413; 4.0; 0.05; 5.0; 6.0; 7.0] (1.1577330360863296) true
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 [0.01; 2.9; 2.419821239840023; 0.03; 0.04; 0.04634346891165053; 0.06] (8.0) true
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 [0.01; 0.02; 0.03; 0.04; 0.05; 0.02; 0.02] (1.755200520787744) true
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 [1.0; 2.419821239840023; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (0.8508774465041627) true
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 [0.0001; 0.0002; 0.0003; 0.0004; 0.0001] (4.213857109216827) true
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 [0.5; 1.5111094718118094; 2.5; 3.5; 4.5] (1.0) true
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (2.08429105386396) true
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 [2.08429105386396; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (0.05) false
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 [2.0; 4.0; 6.0; 0.5625447923410594; 1.51437445552473; 8.0; 10.0; 4.0; 8.0] (4.553455122105357) true
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0004] (4.38462765702552) true
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 [0.0001; 0.0002; 0.0003; (-0.006819962504528854); 0.0004; 0.0005] (2.9127653829256737) true
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 [0.007380301819928131; 0.03; 0.04] (0.001) false
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (0.7229390243163002) false
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 [1.0; 2.4342970911810413; 4.0; 0.05; 5.0; 6.0; 7.0; 0.05] (27.0) true
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 2.419821239840023; 7.0] (0.24838213403805887) false
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 3.0] (4.553455122105357) true
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 [0.01; 0.02; 0.03; 0.03791583967678999; 4.054570532215202; 0.06; 0.01; 0.06; 0.06] (0.001) true
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 [0.01; 0.02; (-0.27533868871906764); 0.04; 0.05] (0.0011586532919994855) false
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 [0.01; 2.9; 2.419821239840023; 0.03; 0.04; 0.04634346891165053; 0.06; 0.03] (8.0) true
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 [0.0003; (-0.006819962504528854); 0.0004; 0.0005] (2.9) true
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 1.0] (0.0002) true
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 [0.01; 0.02; 0.03; 2.419821239840023; 0.04; 0.05; 0.05] (5.0733752090151265) true
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 [0.01; 0.02; 0.03; 0.04; 0.05; 0.01227074844619054] (1.6744630044015771) true
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 [0.0001; 0.0003; (-0.006819962504528854); 0.0004; 0.0005; 0.0005] (7.2430807150773235) true
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 [1.0; 0.01; 2.9; 3.0; 3.1; 4.0; 5.0; 6.0; 2.9] (27.0) true
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 [0.01; 0.02; 0.03; 0.059325791236410234; 0.05; 0.02; 0.02] (1.755200520787744) true
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 [5.0; 0.01; 0.02; 0.03; 0.05; 0.06] (0.2827959124952115) true
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 [0.01; 0.0005; 0.013650230553729176; (-0.06780664179497922); 0.06] (2.1457170401182233) true
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 [2.0; 4.0; 5.014828008723355; 0.4; 0.0003] (0.0001) false
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 [1.0; 0.02; 5.0; 6.0; 7.0; 0.02] (2.3274149956104866) true
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 [4.0; 5.014828008723355; 0.4; 0.0003] (0.0001) false
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 [0.01; 0.02; 0.03; 0.05; 0.06; 0.01; 0.02] (0.4669443330518358) true
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 [1.0; 2.4342970911810413; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0; 7.0] (1.1411672170968274) true
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 [1.0; 2.0; 3.0; 4.0; 5.0; 6.9402189819540485; 6.0; 5.014828008723355] (1e-07) false
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 [0.01; 0.02; 0.03; 0.04; 2.6773314921583236; 0.02] (0.9542865797125952) true
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 [0.0001; 0.0003; (-0.27533868871906764); 0.0009536407568491921; 0.0004; 0.0005] (3.0) true
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 [0.5; 1.5; 2.5; 3.5; 4.825003994623336] (10.0) true
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 [0.01; 0.03; 0.04; 0.05; 0.02; 0.02] (1.755200520787744) true
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 [2.0; 6.0; 8.0; 10.0] (0.04634346891165053) false
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 [2.0; 6.0; 0.4; 4.0] (5.3502494242670515) true
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (6.68643143495309) true
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 [1.0; 2.4342970911810413; 3.0; 0.05; 5.0; 6.0; 0.013650230553729176] (0.007380301819928131) false
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 0.8868666223424293; 7.0] (0.03791583967678999) false
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 [0.0; (-1.0); 1.0; 2.0; 3.829071338957891; 3.0; 4.0; 27.0; (-3.5); 3.5; 1.0] (0.2827959124952115) true
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 [0.5; 1.5; 2.5; 4.5] (1.0) false
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 4.304215741453683; 3.5] (3.7751560509542523) true
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 [2.0; 4.0; 6.0; 0.4; 10.0; 4.0] (0.3534420658062394) true
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 [2.0; 4.0; 6.0; 0.4; 10.0] (6.7444627022613926) true
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 [3.1; 0.0002; 0.0003; (-0.006819962504528854); 0.0004; 0.0005] (10.642878332731314) true
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 [2.5634647535263566; 2.0; 8.0; 6.0; 1.9946586793360759; 8.0; 10.0; 8.0] (0.0010156175400534142) true
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 [4.825003994623336; 0.0003; 0.0004; 0.0005; 0.0003; 0.0003] (0.594009877170475) true
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (0.600290365588201) false
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 [0.01; (-0.8949378651725157); 0.03; 0.06; 0.0005] (0.03791583967678999) true
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0] (3.683063618088875) true
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 [5.0; 0.01; 0.02; 0.042389595586331735; 0.05; 0.06] (0.0006358241690821189) false
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 [1.0; 2.0; 3.0; 4.0; 5.0; 7.399847577172071] (0.8868666223424293) false
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 [0.0; (-1.0); 1.0; 2.0; 3.829071338957891; 3.0; 4.0; 27.0; (-3.5); 3.5; 1.0] (10.0) true
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 [1.0; 2.0; 3.0; 4.0; 5.0; 7.0] (10.642878332731314) true
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 [1.0; 2.0; 3.0; 4.0; 5.0; 6.9402189819540485; 7.399847577172071; 5.014828008723355] (1e-07) false
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 [0.0001; 0.0002; 0.0003; 0.0004] (1e-05) false
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 [1.0; 3.0; 4.0; 0.0002; 6.0; 7.0] (0.6470225461664522) false
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 [0.01; 2.9; 2.419821239840023; 0.03; 0.05; 0.06] (0.0008004009304922934) false
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 [1.0; 0.01; 2.9; 3.0; 3.1; 4.0; 5.0; 6.0; 2.9] (5.201263047726941) true
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 [3.1; 0.0003; (-0.006819962504528854); 0.0004; 0.0005] (7.399847577172071) true
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 [2.5634647535263566; 2.0; 8.0; 6.0; 1.9946586793360759; 10.0; 8.0] (0.0010156175400534142) true
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 [1.0; 2.0; 2.9; 3.0; 3.1; 4.0; 5.0; 6.0; 5.0] (0.25) true
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0; 2.0] (3.683063618088875) true
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 [0.9444541835001738; 0.01; 0.03; 0.05; 0.06] (2.419821239840023) true
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 [1.0; 2.4342970911810413; 3.0; 4.0; 1e-05; 5.0; 6.0; 7.0] (27.0) true
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 [0.0; 0.4999502067248638; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (27.0) true
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 [0.5; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 27.0] (0.7151289158513581) true
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 [0.01; 2.9; 0.03; 0.04; 0.05; 0.06; 1.4554927325266915; 0.03; 0.05; 0.01] (1.0360154563405675) true
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 [0.5; 1.5; 2.5; 0.04; 2.5] (1.0) true
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 [0.9444541835001738; 0.01; 0.03; 0.05; 0.06] (2.3395504526237794) true
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 [1.0; 2.0; 0.05; 4.0; 5.0; 6.0; 7.0] (0.8868666223424293) false
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 [1.0; 2.0; 2.9; 3.0; 3.1; 4.0; 5.0; 6.0] (0.007380301819928131) false
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 2.0; 2.0] (3.683063618088875) true
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 [1.0; 0.01; 2.9; 3.0; 3.1; 5.0; 6.0; 2.9] (27.0) true
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0002; 0.0005] (2.6773314921583236) true
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (7.225039884550139) true
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 [0.5; (-1.0); 4.269982226498507; 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 27.0] (0.5711414757852395) true
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 [1.0; 0.01; 3.0; 3.1; 0.23476792155713733; 4.0; 5.0; 6.0] (1.0360154563405675) true
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 [1.0; 2.0; 4.0; 5.0; 6.0; 7.0; 1.0] (0.3890763430948263) true
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 [1.0; 2.0; 3.0; 2.0606451994556956; 4.0; 0.05; 5.0; 6.0; 7.0; 2.0] (1.102977098003074) true
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 [0.01; 0.02; 0.03791583967678999; 0.05; 0.06; 0.01] (0.001) true
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 [2.0; 4.0; 6.0; 5.4033516333681195; 2.3395504526237794; 0.4] (0.3534420658062394) true
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 [0.01; 0.02; 0.03; 0.059325791236410234; 0.05; 0.02; 0.02] (0.027867437909801628) true
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 4.304215741453683; 3.5; 3.5] (3.131534811796164) true
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (0.0502891524344419) false
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 [1.0; 2.0; 3.0; 2.0606451994556956; 8.37882881008273; 4.0; 0.05; 5.0; 6.0; 7.0; 2.0] (1.102977098003074) true
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 [1.0; 0.9871331053114625; 0.02; 5.0; 6.0; 7.0; 0.02; 0.02] (2.08429105386396) true
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 [0.01; 0.0005; 0.03; 0.05932438898119835; (-0.7326221293497102); 0.04; 0.06] (6.183363942162173) true
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 [1.0; 0.9871331053114625; 0.02; 1.0; 5.0; 6.0; 7.0; 0.02; 0.02] (2.08429105386396) true
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 [1.0; 2.0; 3.0; 4.0; 5.0; 7.0] (10.185523116280718) true
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 [1.0; 2.0; 3.0; 0.0009414791763702169; 5.0; 6.0; 7.0] (27.193721294621852) true
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0004] (3.2821767032590996) true
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0; 2.0; 7.0] (3.683063618088875) true
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005] (2.9402582316081283) true
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 [1.0; 2.0; 3.0; 5.0; 6.0; 7.0] (26.282659737726185) true
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 [2.0; 4.0; 6.0; 8.0; 5.403976711699473; 10.0] (0.0009414791763702169) false
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 [0.0002; 0.0003; 0.0004; 0.0005; 0.0003; 5.014828008723355; 0.0003] (0.789287426857672) true
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 [0.5; (-1.0); 4.269982226498507; 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 27.0] (0.0003) true
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 [1.0; 0.02; 3.0; 5.0; 6.0; 7.0; 0.02] (0.042389595586331735) true
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0; 2.0] (0.3534420658062394) true
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 2.0] (0.01) true
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 [0.01; 0.02; 0.03; 0.03791583967678999; 0.05; 0.06; 0.01; 0.06] (4.304215741453683) true
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 [1.0; 0.02; 3.0; 6.0; 7.0; 0.02] (0.042389595586331735) true
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 [0.02; 0.03; 0.04; 1.0360154563405675; 0.05; 0.01227074844619054] (0.0003) false
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 [0.0; (-1.0); 1.0; 0.04197400456083985; 2.0; 3.829071338957891; 3.0; 4.0; 27.0; (-3.5); 3.5; 1.0] (0.2827959124952115) true
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 [0.01; 0.02; 0.03; 0.04; 2.6773314921583236; 0.02] (0.005887799165131287) true
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 [0.01; 0.02; 0.03; 0.059325791236410234; 0.05; 0.02; 0.02] (1.4993923432941396) true
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0] (3.7839809460634433) true
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 [2.0; 4.0; 6.0; 8.0; 10.0; 4.0; 8.0] (5.131388046991181) true
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 [(-0.7729905017969014); 2.9; 2.419821239840023; 0.03; 0.04; 0.04634346891165053; 0.06] (8.0) true
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 [0.0001; 0.01227074844619054; 0.0002; 0.0003; 0.0004; 0.0005] (0.03791583967678999) true
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 [0.5; 4.707106369313676; 3.5; 4.5] (0.9398359014750373) true
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0] (0.9558014097399574) true
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 [0.01; 2.9; 2.419821239840023; 0.03; 0.04; 0.05; 0.06; 2.419821239840023] (0.001) true
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 [0.01; 2.9; 2.419821239840023; 0.03; 0.04; 0.04634346891165053; 0.06] (3.336555491090113) true
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 [5.0; 0.01; 0.02; 0.03; 0.03791583967678999; 0.05; 0.06] (3.1860965862717294) true
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 [1.0; 0.02; 5.0; 6.0; 7.0; 0.5263830228573201; 0.02] (2.1457170401182233) true
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 [0.01; 2.9; 0.03; 0.04; 0.05; 0.06] (0.0006673677650111161) false
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 7.0; 2.0] (0.3534420658062394) true
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 [0.01; 2.9; 0.03; 0.04; 8.37882881008273; 0.05; 0.06; 1.4554927325266915; 0.03; 0.05] (0.0008725863467467227) true
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 0.001; 7.0] (7.0) true
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 [2.0; 2.75293271310049; 4.0; 6.0; 8.0; 10.0; 4.0; 8.0] (0.013650230553729176) true
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 [1.0; 2.0; 3.0; 2.0606451994556956; 8.37882881008273; 4.0; 0.05; 5.0; 6.0; 7.0; 2.0] (1.618801007880505) true
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0] (0.5387982733401486) false
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 [0.0001; 0.0002; 0.0003; (-0.006819962504528854); 0.0004; 0.0005] (0.24838213403805887) true
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 2.419821239840023; 7.0; 2.419821239840023] (0.24838213403805887) true
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 [1.0; 0.01; (-0.06815452088182485); 2.9; 3.0; 3.1; 4.0; 5.0; 6.0] (27.0) true
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 [5.0; 0.01; 0.02; 0.042389595586331735; 0.05; 0.06] (1.0847366056573635) true
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 [0.0002; 0.0003; 0.0004; 0.0005; 0.0003; 1.708086464468263; 0.0003] (2.75293271310049) true
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 [0.0; (-1.0); 1.0; 2.0; 5.014828008723355; 3.0; 4.0; 26.59683000784765; (-3.5); 3.5] (0.5815567161870863) true
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 [0.0001; 0.0003; (-0.030250000422550983); (-0.006819962504528854); 0.0004; 0.0005] (2.9) true
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 [0.0001; 0.0002; 0.0003; (-0.006819962504528854); 0.0004; 0.0005; (-0.006819962504528854)] (5.0) true
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 [0.7096432995314886; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 2.0; 2.0] (3.683063618088875) true
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; 1.100738298890903; (-3.5); 4.304215741453683; 3.5] (0.9542865797125952) true
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 [0.0; (-1.0); 1.0; 2.0; 5.014828008723355; 3.0; 4.0; 26.59683000784765; (-3.5); 3.5] (0.9050379093359746) true
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 [0.01; 0.02; 0.03; 0.01; 4.054570532215202; 0.06; 0.01; 0.06; 0.06] (0.006716836510310619) true
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 0.05; 2.0; 7.0] (3.683063618088875) true
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 [1.4993923432941396; 3.1860965862717294; 4.0; 6.0; 8.0; 10.0] (0.4) false
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 [2.0; 4.0; 6.0; 5.4033516333681195; 0.4] (0.0004122425760694817) false
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 [0.5; 1.5; 2.5; (-0.27533868871906764); 3.5; 4.5] (1e-05) false
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 [0.0003; (-0.006819962504528854); 0.0004; 0.0005] (7.399847577172071) true
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 [0.01; 0.02; 0.03; 0.05; 0.01; 0.02; 0.02] (0.8868666223424293) true
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (3.683063618088875) true
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 [1.0; 2.0; 3.0; 4.0; 5.0; 7.399847577172071] (0.0005073629595648167) false
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 [0.01; 0.02; 0.04; 0.05] (0.9542865797125952) true
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 [0.5; 1.102977098003074; 4.707106369313676; 3.5; 4.5; 4.5] (0.9398359014750373) true
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 [0.01; 0.021833973753664755; 0.03; 0.03791583967678999; 0.06; 0.06] (0.001) true
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 [0.0002; 0.0003; 0.0004; 0.0005; 0.0003; 5.014828008723355; 0.0003] (1.3212198385239968) true
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 [0.0; (-1.0); 1.0; (-0.16326763997955143); 2.0; 3.829071338957891; 3.0; 4.0; 27.0; (-3.5); 3.5; 1.0] (8.061836554982653) true
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 [0.0003; (-0.006819962504528854); 0.0004; 0.0005] (4.269616913125106) true
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 [0.0001; (-0.27533868871906764); 0.0009536407568491921; 0.0004; 0.0005] (3.0) true
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 [2.0; 8.0; 6.0; 8.0; 10.0; 8.0] (6.228903746346452) true
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 [4.825003994623336; 0.0003; 0.0004; 0.0005; 0.0003; 0.0003] (5.403976711699473) true
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 [5.0; 0.01; 0.02; 0.042389595586331735; 0.05; 3.2821767032590996; 0.06] (0.0006358241690821189) false
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 [2.9; 2.419821239840023; 0.03; 0.04; 0.04634346891165053; 0.06; 0.03] (8.0) true
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 [0.0001; 0.0002; (-0.27533868871906764); 0.0004; 0.0005; 0.0005] (2.6773314921583236) true
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 [0.01; 0.02; 0.03; 0.04; 0.05; 0.06] (0.7725607080713995) true
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (7.70121119631152) true
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 3.0] (0.4331831907404256) true
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 [4.207007693261625; 1.0; 2.4342970911810413; 3.0; 4.0; 5.0; 6.0; 7.0] (1.0106005504771685) true
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 [2.0; 4.0; 6.0; 8.0; 10.0; 4.0] (5.131388046991181) true
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 [1.0; 0.02; 3.0; 5.0; 1.618801007880505; 6.0; 4.304215741453683; 7.0; 0.02] (1e-07) true
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 [1.0; 2.0; 3.1860965862717294; 3.0; 4.0; 5.0; 6.0; 7.0] (2.0) true
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 7.0; 0.05] (3.683063618088875) true
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 [1.0; 0.01; 3.0; 3.1; 0.23476792155713733; 4.0; 5.0; 6.0] (0.2772899676429811) true
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 8.37882881008273; 1.0] (0.2) true
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 [1.0; 0.02; 5.0; 6.0; 7.0; 0.02] (1.9860730410164709) true
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 [2.0; 4.0; 6.0; 5.4033516333681195; 0.4; 4.0] (3.315607661618798) true
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 [1.0; 0.02; 3.0; 5.0; 6.0; 7.0; 0.02] (0.01227074844619054) true
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 [2.3400273371960676; 4.0; 6.0; 5.4033516333681195; 4.0; 5.4033516333681195] (0.0001) true
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.580482925816506); (-3.5); 3.5; 27.0] (0.5) true
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 [1.0; 0.06; 2.0; 3.0; 4.118042003638617; 5.0; 6.0] (4.5) true
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 [0.0001; 0.0002; 0.0003; (-0.006819962504528854); 0.9398359014750373; 0.0004; 0.0005] (7.2430807150773235) true
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 [2.0; 6.0; 9.216677069885835; 8.0; 10.0] (0.04634346891165053) false
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 [0.0001; (-0.22767713648120685); 0.0002; 0.0003; 0.0004; 0.0005] (5.211766856970217) true
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 2.56619380468057; 2.419821239840023; 7.0] (0.24838213403805887) true
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 [4.825003994623336; 0.5; 1.5; 2.5; 3.5; 4.5] (0.25) false
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 [1.0; 2.0; 3.0; 3.977951750230848; 0.05; 5.0; 6.0; 7.0] (6.632548653669971) true
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 [1.0; 2.0; 3.0; 4.0; (-0.9072789910697825); 0.05; 5.0; 6.0; 7.0] (0.02) false
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 [0.01; 0.0005; 0.03; 0.04; 6.9402189819540485] (0.893857238944507) true
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (27.47663087802621) true
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 3.377369558845854; 27.0; (-3.5); 3.5] (0.0004) false
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 [1.0; 0.02; 3.0; 5.0; 6.0; 7.0; 0.02; 5.0] (0.01) true
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 [0.6655714742375217; 1.0; 2.4342970911810413; 3.0; 0.021833973753664755; 0.05; 5.0; 6.0; 0.013650230553729176] (0.007380301819928131) false
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 [0.01; 2.9; 2.419821239840023; 0.03; 0.04; 0.04634346891165053; 0.06; 0.04634346891165053] (2.679379582047326) true
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 [4.825003994623336; 0.0003; 0.0004; 0.0005; 0.0003; 0.0003] (5.411626898204074) true
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 [0.0001; 0.0003; (-0.006819962504528854); 0.0005] (7.2430807150773235) true
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 2.0; 7.0] (0.5711414757852395) true
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 6.0; 2.0] (0.022759404545522027) true
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 [0.01; 0.02; 0.03; 0.04; 0.05; 0.02] (1.755200520787744) true
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 [1.0; 0.01; 2.9; 3.1; 4.0; 5.0; 6.0; 2.9] (27.0) true
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 [0.02; 0.059325791236410234; 0.05; 0.02; 0.02] (1.4993923432941396) true
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 [0.0003; (-0.006819962504528854); 0.0004; 0.0005] (4.340828290832549) true
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 [2.0; 4.0; 6.0; 8.0; 5.403976711699473; 10.0; 8.0; 6.0] (10.0) true
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 [0.0001; 0.0003; (-0.27533868871906764); 0.0009536407568491921; 0.0004; 0.0005] (0.7414707820047213) true
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0] (0.44762851805972015) false
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 [0.01; 2.9; 1.0360154563405675; 0.04; 0.05; 0.06; 1.4554927325266915; 0.03; 0.05; 0.01; 0.03] (1.0360154563405675) true
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 [1.0; 2.4342970911810413; 4.0; 0.05; 5.0; 6.0; 7.0] (0.802637240504182) false
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 [2.0; 6.0; 8.0; 10.0] (1e-07) false
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 [0.0002; 0.0003; 0.0004; 0.0005; 0.0003; 0.0003] (0.6489175574170188) true
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 3.5] (6.228903746346452) true
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; (-3.5)] (0.9542865797125952) true
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 [0.01; 0.0005; 0.03; 0.05932438898119835; 0.04; 0.06] (10.790844489872772) true
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5)] (7.0) true
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 7.0; 2.0; 0.05; 3.0] (0.3534420658062394) true
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 [2.0; 4.0; 6.0; 0.4; 10.0] (0.9558014097399574) false
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 [1.0; 2.4342970911810413; 4.0; 0.05; 0.04; 6.0; 7.0] (27.0) true
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 [0.0; 2.659980261058331; (-1.0); 1.0; 2.0; 0.021833973753664755; 4.0; 27.0; (-3.5); 3.5; 3.5] (6.228903746346452) true
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 [4.255813280022656; 6.0; 8.0; 5.403976711699473; 10.0] (0.7956675398145175) true
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 [0.01; 0.24838213403805887; 0.02; 0.03; 0.04; 2.6773314921583236; 0.02] (0.005887799165131287) true
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 [0.0002; 0.0003; 0.0004; 0.0004485548180518373; 0.0003; 0.0003] (0.594009877170475) true
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 [0.0001; 0.0002; 0.0003; 3.336555491090113; 0.0004; 0.0005] (3.1) true
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 6.0] (4.5) true
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 [1.0; 3.0; 4.0; 5.0; 6.0; 7.0] (0.4532228429190308) false
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 [1.0; 2.9; 3.0; 3.1; 4.0; 6.3735257878253915; 6.0; 2.9] (27.0) true
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 [0.01; 0.03; 0.04; 0.05; 0.02; 0.02] (0.0008004009304922934) true
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 [0.01; 1e-07; 0.03; 0.04; 0.05; 0.06; 0.06] (1.7911713583873752) true
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 [1.0; 2.0; 3.922035319334845; 8.37882881008273; 4.0; 0.05; 5.0; 6.0; 7.0; 2.0] (1.102977098003074) true
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 [0.01; 0.03; 0.03791583967678999; 0.893857238944507; 0.06; 0.01] (0.0005073629595648167) true
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 [0.0; (-1.0); 2.5; 2.0; 3.0; 4.0; 27.0; (-3.5); 4.304215741453683; 3.5] (3.7751560509542523) true
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 [1.0; 0.02; 5.0; 6.0; 7.0; 0.02; 5.0] (2.3274149956104866) true
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 [1.0; 2.601345997419306; 3.7751560509542523; 0.0003; 5.0; 3.849505997336694; 6.0; 7.0] (0.021833973753664755) false
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 [(-4.3252207937307645); 0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; (-3.580482925816506); (-3.5); 3.5; 27.0] (0.5) true
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 [0.01; 0.02; 0.03; 0.04; 0.05; 0.04] (0.0009414791763702169) true
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 [0.0; 1.0; 2.0; 3.0; 4.0; 27.0; 3.5; (-1.0)] (5.582758456545748) true
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 [1.0; 2.0; 6.7444627022613926; 3.0; 4.0; (-0.9072789910697825); 0.05; 5.0; 6.0; 7.0] (0.02) false
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 [1.0; 2.0; 3.0; 4.0; 0.05; 5.0; 7.0; 2.0] (0.6470225461664522) true
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 [0.0; (-1.0); 2.0; 5.014828008723355; 3.0; 4.0; 26.59683000784765; (-3.5); 3.5] (0.9050379093359746) true
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 [1.9946586793360759; 0.01; 0.0005; 2.9; 3.0; 3.1; 4.0; 6.0] (0.2) true
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 [0.01; 2.9; 0.03; 0.04; 0.05; 0.06; 1.4554927325266915] (0.0012719939355331437) false
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 [1.0; 3.0; 4.0; 0.0005; 6.0; 7.0] (1.7911713583873752) true
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 [2.0; 4.0; 6.0; 0.4; 0.3447084736360619; 10.0] (7.0) true
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0005; 0.0004; 0.0001] (3.538513332792748) true
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; (-3.5140033340302423); 27.0; (-3.5); 3.5] (0.0002) false
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 [1.0; 2.9620795172535885; 3.0; 4.0; 0.0005; 6.0; 7.0] (1.7911713583873752) true
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005] (0.6489175574170188) true
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 [0.0005; 0.03; 0.06; 0.01] (2.1457170401182233) true
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 [0.5; 1.5; 2.5; 3.5; 4.825003994623336] (9.90308269933195) true
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 27.0] (0.600290365588201) false
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0001] (2.9402582316081283) true
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (0.9444541835001738) false
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 [2.0; 4.218733523206513; 6.0; 5.4033516333681195; 3.5285735945225642; 0.4] (0.00023229691767854852) false
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 [0.5; 1.5; 4.707106369313676; 3.342595209123399; 4.5] (0.24838213403805887) true
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 [0.0001; 0.0002; 0.0003; 0.8896291569375017; (-0.006819962504528854); 0.9398359014750373; 0.0004; 0.0005] (7.2430807150773235) true
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 [2.5634647535263566; 2.0; 8.0; 6.0; 1.9946586793360759; 8.0; 10.0; 8.0] (0.059957016595901566) true
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 [5.0; 0.01; 0.02; 0.03; 0.05; 0.06] (1.9664900052081806) true
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 [0.5; 4.707106369313676; 3.5; 4.5; 4.5] (0.9398359014750373) true
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 [1.0; 0.01; 3.0; 3.1; 0.23476792155713733; 5.0; 6.0; 6.0] (1.0360154563405675) true
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 [0.01; 0.03; 0.04; 0.05; 0.02; 0.02] (1.6364588638792592) true
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 [1.0; 2.0; 6.7444627022613926; 3.0; 4.0; (-0.9072789910697825); 0.05; 5.0; 4.426265028179823; 7.0] (0.02) false
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 [0.5; (-1.0); 4.269982226498507; 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 27.0] (0.17240258123693275) true
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 [2.0; 4.0; 8.0; 10.0] (0.02) false
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 [0.0001; 0.0002; 0.0003; (-0.006819962504528854); 0.9398359014750373; 0.0004; 0.0005] (0.893857238944507) true
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 [0.01; 2.9; 2.419821239840023; 0.03; 0.04; 0.04634346891165053; 0.06; 0.03; 0.03] (8.0) true
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 [0.01; 0.02; 0.03; 3.336555491090113; 0.04; 2.6773314921583236; 0.02] (0.005887799165131287) true
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 [4.825003994623336; 0.0003; 0.0004; 5.904014104282201; 0.0005; 0.0003; 0.0003; 0.0005] (5.403976711699473) true
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 [0.0001; 0.0002; 0.0003; 0.0004] (3.0) true
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 [0.802637240504182; 0.01; 0.02; 0.03; 0.04; 0.05; 0.02; 0.02] (0.9542865797125952) true
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 [0.01; 0.02; 0.03; 0.059325791236410234; 0.05; 0.02; 0.02] (1.144602497157043) true
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 [0.8142288290952835; 0.0002; 0.0003; 0.0004; 0.0005; 0.0003; 0.0003] (0.006716836510310619) true
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 [6.7444627022613926; 2.0; 4.0; 6.0; 8.0; 10.0] (0.4) false
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 [1.0; 0.02; 3.0; 5.0; 6.0; 7.0; 0.02] (0.021833973753664755) true
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 [0.01; 0.03; 0.05; 0.06892408290740569] (2.419821239840023) true
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 [1.0; 3.0; 5.0; 6.0; 7.0] (26.282659737726185) true
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 [1.0; 2.4342970911810413; 3.0; 4.0; 0.033961556329515134; 5.0; 6.0; 7.0] (27.0) true
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 [1.0; 2.0; 3.0; 7.038704429028608; 0.009949556820244546; 2.9127653829256737; 6.0; 7.0; 1.0] (1.4554927325266915) true
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 [0.0; (-1.0); 1.0; 2.0; 3.829071338957891; 3.0; 4.0; 27.0; (-3.5); 3.5; 1.0] (0.8548480106066842) true
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 [2.0; 4.0; 6.0; 0.5625447923410594; 1.51437445552473; 8.0; 10.0; 4.0; 8.0] (1.100738298890903) true
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 1.0] (0.05807174308470063) true
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 [5.0; 0.01; 0.02; 0.03; 0.05; 0.06] (0.000867131833869878) false
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 [0.01; 2.9; 2.419821239840023; 0.03; 0.04634346891165053; 0.06] (3.849505997336694) true
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 [1.0; 2.0; 3.0; 5.0; 6.0; 0.001; 7.0; 7.0] (3.7751560509542523) true
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 [0.01; 0.0005; 0.03; 0.05932438898119835; 0.04; 0.06; 0.01] (10.0) true
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 [0.01; 2.9; 0.03; 0.04; 8.37882881008273; 0.05; 0.06; 1.4554927325266915; 0.05] (1.144602497157043) true
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 [1.0; 0.02; 3.0; 5.0; 6.0; 7.0; 4.207007693261625; 0.02] (0.042389595586331735) true
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 [0.01; 0.02; 0.03; 0.059325791236410234; 0.05; 0.02; 0.02; 0.02] (1.144602497157043) true
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-2.8177684712300657); 3.5] (0.789287426857672) true
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 [0.01; 0.02; 0.03; 0.04; 0.05; 0.029170043001495866] (0.9542865797125952) true
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 [0.02; 0.03; 0.04; 0.009949556820244546; 0.05; 0.01227074844619054] (0.0003) false
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 [0.0001; 0.0002; (-0.27533868871906764); 0.0004; 0.0005] (2.6773314921583236) true
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 [0.01; 0.03; 0.04; 0.05; 0.06; 1.4554927325266915; 0.03; 0.05] (0.001) true
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 [1.0; 2.4342970911810413; 4.0; 0.05; 5.325152364221977; 6.0; 7.0] (27.0) true
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 [0.5; 4.707106369313676; 3.5; 4.5] (1.3488978560690985) true
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 [0.7725607080713995; 0.01; 0.0005; 0.013650230553729176; (-0.06780664179497922); 0.06] (2.1457170401182233) true
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 [0.01; 0.03; 0.05; 0.06] (3.1860965862717294) true
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 [0.0; (-1.0); 1.0; 2.0; 3.829071338957891; 3.0; 4.0; 27.0; (-3.5); 3.5; 1.0] (2.601345997419306) true
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 [1.0; 2.0; 3.0; 4.0; 0.0005; 6.0; 7.0] (4.437496596436557) true
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 [0.01; 0.02; (-0.27533868871906764); 0.04; 0.05] (26.59683000784765) true
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 [0.0; 1.0; 2.0; 3.0; 4.0; 27.0; 3.5; (-1.0)] (5.000839689569684) true
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 [1.0; 2.0; 3.0; 4.0; 0.0005; 6.0; 7.0; 4.0] (1.1411672170968274) true
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 [0.0; (-1.0); 1.0; 2.0; 3.829071338957891; 3.0; 4.0; 27.423951036085555; (-3.5); 3.5; 1.0] (0.8548480106066842) true
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 [0.01; 0.02; 0.03; 0.04; 0.05] (1.755200520787744) true
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 [0.007380301819928131; 0.03; 0.04; 0.06] (4.255813280022656) true
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 [] (0.5) false
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0] (0.5) false
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 [1.0; 1.5; 2.0; 2.5; 3.0] (0.25) false
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 [1.0; 2.0; 3.0] (1.5) true
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 [1.0; 1.0; 1.0] (0.01) true
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 [] (0.1) false
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 [1.0] (0.5) false
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 [2.0; 2.0; 2.0; 2.0] (0.1) true
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 [1.0; 1.0; 1.0] (0.5) true
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 [1.0; 1.0; 1.0; 1.0] (0.1) true
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 [0.5; 1.5; 2.5; 3.5; 4.5] (0.05) false
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (0.7083071514757247) true
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 [0.01; 0.02; 0.03; 0.04; 0.05; 0.06] (0.06) true
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 [0.01; 0.02; 0.04; 0.05; 0.06] (5.0) true
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 [0.01; 0.02; 0.03; 0.04; 0.05; 0.06] (0.5) true
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 [0.01; 0.02; 0.03; 0.04; 0.05] (0.0008183165574820457) false
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (2.0) true
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 [0.01; 0.02; 0.03; 0.04; 0.05; 0.06] (0.0005) false
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 [0.0001; 0.0003; 0.0004; 0.0005] (1e-05) false
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 [0.01; 0.02; 0.04; 0.05; 0.06; 0.06] (6.0) true
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 [2.7988043965985527; 1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (1e-07) false
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0005] (1e-05) true
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 4.0] (4.0) true
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 [0.0001; 0.0002; 0.0004] (1e-05) false
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 [2.7988043965985527; 1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (6.188660714217425e-08) false
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0005] (0.25) true
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (4.0) true
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 2.0] (1.058764554720106) true
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 [0.01; 0.02; 0.03; 0.04; 0.05] (0.0007771726708529467) false
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 2.0] (10.0) true
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 [0.01; 0.02; 3.1; 0.04; 0.05] (0.0008183165574820457) false
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; 0.02] (0.0008183165574820457) true
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 2.5] (0.0007771726708529467) true
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 [0.0; (-1.0); 1.0; 0.25; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 2.0] (10.360620825036374) true
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005] (0.0007771726708529467) true
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 [0.01; 0.02; 0.03; 0.04; 0.05; 0.06] (0.03651838361176652) true
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 [0.01; 0.02; 0.03; 0.04; 0.05; 0.06] (0.9236125030833611) true
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 [0.01; 0.02; 0.03; 0.04; 0.05; 0.06] (0.9737832702287503) true
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 2.0] (3.4789370733342704) true
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 2.5] (1e-07) false
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 [0.01; 0.02; 0.8648911287584085; 0.04; 0.05; 0.06] (0.9737832702287503) true
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 [2.7988043965985527; 2.0; 3.0; 4.0; 5.0; 5.932113294381724; 7.0; 5.932113294381724] (1e-07) true
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 [8.295393364433108e-05; 0.0001; 0.0002; 0.0003; 0.0004849742100830799; 0.0005] (0.0007771726708529467) true
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (0.7083071514757247) false
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 4.0; 3.0] (3.4789370733342704) true
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (0.03651838361176652) false
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; 0.02] (0.000548796898517503) true
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.369218129512683; 27.0; (-3.5); 3.5; 2.9779710358778804] (1.058764554720106) true
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; 0.02] (3.0) true
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; 0.02] (0.5) true
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 4.0; 3.0; 3.0] (3.4789370733342704) true
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 4.0; 5.0] (4.0) true
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (4.193063041333624) true
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0005] (0.46351556489778956) true
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 [0.01; 0.02; 0.03; 0.7320067664244609; 0.05; 0.06] (0.9236125030833611) true
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 2.5] (1.4543394246565962) true
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (27.0) true
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 [0.5; 1.5; 2.5; 3.5; 4.5] (0.8425562127638513) false
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 [2.7988043965985527; 2.0; 3.0; 5.0; 5.932113294381724; 7.0; 5.932113294381724] (2.9) true
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 2.5; 0.0005] (1e-07) true
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 [1.0; 2.0; 3.0; 4.0; 4.369218129512683; 6.0; 7.0; 4.0; 3.0; 3.0] (3.4789370733342704) true
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 [0.0001; 0.0002; 0.0004] (9.79457777984249e-06) false
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 [0.0001; 0.0002; 0.0004; 0.0005; 0.0005] (1e-05) true
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 [1.0; 2.0; 0.5976080106510826; 3.0; 4.0; 5.0; 2.3835494666772767; 6.0; 7.0; 4.0] (4.0) true
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 [0.01; 0.02; 0.0129477300365736; 0.8648911287584085; 8.295393364433108e-05; 0.05; 0.06; 0.05] (0.6516471400282701) true
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 [1.0; 0.5976080106510826; 3.0; 4.0; 0.0003; 5.0; 2.3835494666772767; 6.0; 7.0; 4.0] (10.0) true
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 0.0] (0.03651838361176652) true
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 [2.7988043965985527; 1.0; 2.0; 3.0; 5.0; 6.0; 7.0] (6.188660714217425e-08) false
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 [1.0; 3.4789370733342704; 2.0; 3.0; 4.0; 5.0; 3.1; 6.0; 7.0] (1.0) true
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0005] (0.34173466739005054) true
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 [0.9737832702287503; 0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; 0.05] (0.0008183165574820457) true
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 [2.546056560331472; 0.5; 1.5; 2.5; 3.5; 4.5] (0.8425562127638513) true
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 [(-0.5687577928549921); 0.02; 0.03; 0.7830519816499151; 0.05] (2.448487275020626) true
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 [1.0; 0.7320067664244609; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (1.0) true
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 [0.01; 0.02; 0.026252400299697134; 0.04; 0.05; 0.06] (0.06) true
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 [0.0001; 0.0002; 0.0004] (0.06) true
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 [1.0; 2.0; 3.0; 5.0; 6.0; 7.0] (0.01) false
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 [0.0001; 0.0003; 0.0004; 0.0005; 0.0005] (0.34173466739005054) true
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 [1.0; 2.0; 3.0; 4.0; 5.0; 7.0; 1.0] (0.1) true
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 [0.01; 0.02; 0.03; 0.7320067664244609; 0.05; 0.06] (1.8768547940848141) true
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 [6.0; 1.0; 2.0; 3.0; 5.0; 6.0; 6.628754599790156] (6.188660714217425e-08) true
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 [0.01; 0.02; 0.03; 0.04; 0.05; 0.2; 0.06] (0.0005) false
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 [0.01; 0.02; 0.03; 0.04; 0.05; 0.06; 0.05] (0.24915745094654063) true
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 [0.01; 0.02; 0.03; 0.04; 0.05; 0.06; 0.05] (0.25) true
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 [1.0; 2.0; 3.0036344781111617; 5.0; 6.0; 7.0] (0.01) false
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 [0.0001; 0.0003; 0.0004; 0.0005; 0.0005] (0.5) true
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 [0.0001; 0.0002; 0.0003; (-0.18624228324769193); 0.0005; 0.0005] (0.34173466739005054) true
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 [0.0001; 0.0003; 0.0003; 0.0004; 0.0005; 0.0005] (1e-05) true
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; 0.02] (0.0007771726708529467) true
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 [0.0001; 0.0002; 0.0003; 10.360620825036374; 0.0004; 0.0005; 2.5] (0.0007771726708529467) true
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0005] (0.24915745094654063) true
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 2.0] (12.782206302056885) true
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0005] (6.0) true
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 [2.7988043965985527; 2.0; 3.0; 4.0; 5.0; 5.932113294381724; 7.0; 5.932113294381724] (1.1599131633343557e-07) true
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 4.0; 5.0] (4.535382522457198) true
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 2.0; (-1.0)] (12.782206302056885) true
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 [0.39978460419272444; 0.0001; 0.0002; 0.0003069198215320421] (0.06) true
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 [1.0; 0.06; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (2.3835494666772767) true
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; 0.02; 0.04; 0.19855506282254765] (0.038336138077083304) true
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 [0.01; 0.02; 0.04; 0.05] (0.0008183165574820457) false
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 [0.01; 0.02; 0.03; 0.7320067664244609; 0.05; 0.06] (3.1) true
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 [1.0; 2.0; 3.0; 4.0; 4.369218129512683; 6.0; 7.0; 4.0; 3.0; 3.0] (0.0002) true
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 [0.0; (-1.0); 1.0; 2.0; 3.0; 0.038336138077083304; 27.0; (-3.5); 1.0; 2.0] (3.4789370733342704) true
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 [0.01; 5.0; 0.02; 0.8648911287584085; 0.04; 0.05; 0.06] (0.9737832702287503) true
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 [0.0; (-1.0); 1.0; 0.25; 2.0; 3.0; 4.0; 26.131925753714437; 3.5; 2.0] (10.360620825036374) true
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 2.0; (-1.0)] (6.551485608067754) true
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 0.0] (0.027058224311019348) true
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 [0.01; 0.02; 3.1; 0.04; (-0.6675338170546472)] (0.0008183165574820457) false
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 [0.0001; 0.0003; 0.24915745094654063; 0.0004; 0.0005] (2.3835494666772767) true
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 [1.0; 0.7320067664244609; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (4.369218129512683) true
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 [0.0; (-1.0); 1.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (4.0) true
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 [0.01; 0.02; 0.03; 0.04; 3.0036344781111617; 0.05; 0.06] (0.9413670070035324) true
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 [0.0001; 0.0002; 0.0003; 10.360620825036374; 0.0004; 0.0005; 2.5; 0.0003; 10.360620825036374] (0.0007771726708529467) true
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 [0.01; 0.02; 0.04; 0.05; 0.06; 0.06] (1.0) true
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 [0.01; 0.02; 0.04; (-0.5226764317934198); 0.06] (5.0) true
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 8.963196087815385; 4.0; 5.0] (5.0) true
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 [5.6316080215521163e-05; 0.0002; 0.0003; 10.360620825036374; 0.0004; 0.0005; 2.5; 0.0003; 10.360620825036374] (0.0007771726708529467) true
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 [0.01; 0.02; 0.03; 0.05; (-0.5687577928549921)] (0.9737832702287503) true
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; 0.02; 0.04; 0.19855506282254765] (0.001) true
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 [0.0001; 0.0002; (-0.49573144003113767); 0.0003; 0.0004; 0.0005] (1e-05) false
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 3.5] (0.5) true
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 [0.0; (-1.0); 1.0; 2.0; 3.0; 0.038336138077083304; 27.0; (-3.5); 1.0; 2.0] (4.508041211533442) true
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 [1.0; 2.0; 0.001; 4.0; 5.0; 6.0; 7.0; 4.0; 3.0] (4.895244991168478) true
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 [1.0; 0.06; 3.0; 4.0; 5.0; 6.0; 7.0] (4.193063041333624) true
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; (-0.16633421178266497)] (2.9) true
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 [0.01; 0.02; 0.03; 0.04; 0.05; 0.06; 0.06] (0.03) true
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 [1.0; 2.0; 3.0; 4.0; 4.369218129512683; 6.0; 7.0; 4.0; 3.0; 3.0] (0.0001) true
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 [0.0; (-1.0); 0.03; 0.25; 2.0; 3.0; 4.0; 26.131925753714437; 3.5] (10.196572439827747) true
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; (-0.15838574353129323); 0.02; 0.04; 0.19855506282254765] (0.8688009538391689) true
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 [2.0; 4.0; 6.0; 8.0; 10.0] (0.03) false
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 [0.30040935056104573; 1.5; 3.5; 4.5] (0.9404814236833526) false
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 [0.01; 0.02; 0.8648911287584085; 0.04; 0.05; 0.06] (1e-05) false
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; 0.02; 0.04; 0.19855506282254765; 0.19855506282254765] (0.038336138077083304) true
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 [0.01; 0.03; 0.04; 0.05; 0.06] (0.03651838361176652) true
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 [0.0001; 0.0002; 0.0003; 0.0005; 2.5] (1.3415761364417404e-07) false
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (0.6516471400282701) true
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 [0.01; 0.02; 0.03; 0.04; 0.05; 0.05] (0.0007771726708529467) true
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 4.0; 3.0; 3.0] (3.3079084352327763) true
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 [0.0; (-1.0); 1.0; 4.508041211533442; 3.0; 4.0; 27.0; (-3.5); 3.5] (4.0) true
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 [0.0001; (-1.0); 0.0003; (-0.18624228324769193); 0.0005; 0.0005] (0.34173466739005054) true
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 [0.01; 0.02; 0.03; 0.04; 0.05; 0.06; 0.05] (0.3601068642901701) true
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 [0.01; 0.02; 0.03; 0.04; 0.05] (0.7083071514757247) true
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 [2.0; 5.297027774100714; 4.0; 6.0; 8.0; 10.0; 2.0] (0.4) true
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 [0.01; 0.02; 0.03; 0.04; 0.03; 0.06] (0.3646604168795644) true
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 [0.01; 0.02; 0.03; 0.04; 0.05; 0.2; 0.0001; 0.06] (0.0005) false
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 [0.01; 0.02; 0.03; 0.04; 3.0036344781111617; 0.05; 0.06] (12.782206302056885) true
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 8.963196087815385; 4.0; 5.0] (0.9404814236833526) true
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 26.894236797260636; (-3.5); 3.5] (2.0) true
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 [2.0; 3.0; 5.0; 5.932113294381724; 7.0; 5.932113294381724] (0.9737832702287503) true
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 [0.027058224311019348; 0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0005] (0.05) true
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 [1.0; 2.0; 3.0; 4.0; 4.369218129512683; 6.0; 7.0; 4.0; 3.0; 3.2337339304353026] (0.0001) true
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 [0.0001; 0.0003; 0.24915745094654063; 0.0004; 0.0005] (2.1338227658168414) true
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 [1.0; 2.0; 3.0; 5.0; 6.0; 7.0; 4.0; 3.0] (0.6516471400282701) true
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 [0.0; (-1.1790457336152256); 1.0; 3.0; 4.0; 27.0; (-3.5); 3.5; (-1.0)] (4.0) true
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 [1.0; 2.0; 3.0; 4.0; 5.0; 7.0; 4.0; 3.0; 3.0; 3.0] (4.35968221414135) true
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 [0.0001; 0.0004; 0.7830519816499151; 0.0005; 0.0005] (0.5) true
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 [0.01; 0.02; 0.04; 0.05; (-3.5); 0.06; 0.06] (6.0) true
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 [2.0; 3.0; 5.0; 5.932113294381724; 7.0; 5.932113294381724] (7.0) true
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; (-0.15838574353129323); 0.02; 0.04; 0.19855506282254765] (1.3659999377482905) true
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 [0.0001; 0.0004; 0.7830519816499151; 0.0005; 0.0005; 0.0005; 0.0004] (1.058764554720106) true
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 4.0; 5.0; 4.0; 4.0] (3.75736209595818) true
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 [0.01; 0.02; 0.03; 0.7830519816499151; 0.04; 0.05; 0.06] (6.628754599790156) true
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 [0.01; 0.3646604168795644; 0.02; 0.04; 0.05; 0.06] (5.0) true
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; 0.02; 0.05] (0.6596019358748902) true
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 [2.278701849044938; 2.0; 3.0; 5.0; 5.932113294381724; 7.0; 5.932113294381724] (0.9737832702287503) true
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 [2.7988043965985527; 2.0; 3.0; 4.0; 5.0; 5.932113294381724; 7.0; 5.932113294381724] (0.4721319649371413) true
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 [0.01; 0.02; 0.03; 0.05; (-0.5687577928549921); 0.01] (0.9737832702287503) true
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 [0.01; 0.02; 0.03; 0.05; (-0.1725130799260981); 0.01] (0.6998622328872788) true
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 [0.01; 0.02; 3.1; 0.04; (-0.6675338170546472)] (0.5) true
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 [0.01; 0.02; 0.03; 0.04; 0.05; 0.06; 0.01] (0.9236125030833611) true
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 [0.0; (-1.0); 1.0; 2.0; 0.5; 3.0; 4.0; 27.0; (-3.5); 3.5] (0.7083071514757247) true
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 [0.0001; 0.0002; 0.0003; 10.360620825036374; 0.0004; 0.0005; 2.5; 0.0003; 10.360620825036374] (0.8425562127638513) true
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 4.0; 3.0] (27.0) true
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 [0.0001; 0.0002; (-0.49573144003113767); 0.0003; 0.0004; 0.0005] (0.4721319649371413) true
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 [2.0; 3.0; 5.0; 5.932113294381724; 7.0; 7.480929430338095; 5.932113294381724] (0.9737832702287503) true
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 [1.0; 4.320267231190421; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 8.963196087815385; 4.0; 5.0] (5.0) true
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 [0.01; 0.02; 0.0; 3.1; 0.04; (-0.6675338170546472)] (0.4489610242046808) true
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 [1.0; 2.0; 2.9779710358778804; 5.0; 6.0; 7.0; 4.0; 3.0] (0.15194559879904446) true
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 [0.5; 1.5; (-0.6675338170546472); 3.5; 6.188660714217425e-08] (0.05) false
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 [0.01; 0.02; 0.03; 0.04; 3.0036344781111617; 0.05; 0.06] (6.188660714217425e-08) false
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 [0.01; 0.02; 0.0005; 3.1; 0.04; (-0.6675338170546472)] (0.5) true
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 [0.0001; 0.0002; (-0.27655008252474683); 0.0003; 0.0004; 0.0005] (0.4721319649371413) true
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 [0.0001; 0.0004; 0.7830519816499151; 0.0005; 1.5; 0.0005; 0.0005; 0.0004; 0.0005] (1.058764554720106) true
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0] (1.4543394246565962) true
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 [0.01; 0.02; 0.04; 0.05; 0.06] (1e-05) false
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 [0.01; 0.9236125030833611; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; 0.02] (0.00046679034231423134) true
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 [2.0; 3.0; 5.0; 5.932113294381724; 7.0; 5.932113294381724] (4.35968221414135) true
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 [0.01; 0.03; 0.04; 0.06] (0.9236125030833611) true
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; 0.02; 0.04; 0.19855506282254765] (0.8688009538391689) true
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 [1.0; 2.0; 3.0; 4.0; 5.0; (-0.15838574353129323); 6.0; 7.0] (1.6347671280320832) true
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 [0.01; 0.02; 0.03; 0.04; 0.19855506282254765; 0.02; 0.02] (0.0007771726708529467) true
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 [2.0; 4.0; 6.60147586581634; 8.0; 10.0] (1.058764554720106) false
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 [2.546056560331472; 1.5; 2.5; 3.5; 4.5] (0.8425562127638513) true
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 [0.01; 0.02; 0.03; 0.04; 0.05; 0.04] (0.0007771726708529467) true
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; 0.02] (2.2853262845343103) true
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 0.0003069198215320421; (-3.5); 3.5] (0.03651838361176652) true
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 [0.01; 0.0004849742100830799; 0.04; 0.05; 0.06] (1e-05) false
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; 0.02; 0.04; 0.19855506282254765] (0.0006401492478098946) true
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 [0.5; 0.7830519816499151; 1.5; 2.5; 3.5; 4.5] (2.546056560331472) true
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 1.0] (4.0) true
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 [2.9; 0.0002; 0.0004] (0.06) true
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 [0.0001; 1.5; 0.0004; 0.0005] (1e-05) false
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 2.0] (17.62685224168221) true
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; (-0.16633421178266497)] (26.894236797260636) true
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 [0.0001; 0.0002; (-0.49573144003113767); 0.0003; 0.0004] (0.0008183165574820457) true
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 [6.0; 1.0; 2.0; 3.0; 5.0; 6.0; 6.628754599790156] (6.60147586581634) true
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 [0.5; 1.5; 2.5; 3.5; 4.5] (2.1338227658168414) true
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 [1.0; 2.0; 0.001; 4.0; 5.0; 6.0; 7.0; 4.0; 3.0; 4.0] (4.895244991168478) true
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 [2.0; 3.0; 5.0; 5.932113294381724; 7.0; 5.932113294381724; 5.932113294381724] (7.0) true
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 [0.0; (-1.0); 1.0; 0.25; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (4.320267231190421) true
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 2.5] (10.196572439827747) true
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 [1.0; 2.0; 2.9; 3.0; 3.1; 4.0; 5.0; 6.0; 4.0] (0.2) true
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 [1.0; 0.06; 3.0; 4.0; 6.0; 7.0; 1.0] (4.0) true
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 [0.01; (-0.2596313061937332); 0.03; 0.7320067664244609; 0.05; 0.06] (0.01) true
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 [0.01; 0.02; 0.0129477300365736; 0.8648911287584085; 0.028469429733457938; 8.295393364433108e-05; 0.05; 0.06; 0.07357941163309117] (2.448487275020626) true
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 [0.0; (-1.0); 2.293054850153645; 1.0; 2.0; 6.551485608067754; 0.5; 3.0; 4.0; 27.0; (-3.5); 3.5] (0.5067916393688855) true
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 [0.01; 0.02; 0.03; 0.04; 0.05; 0.05] (0.0129477300365736) true
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 [0.01; 0.03; 0.04] (0.001355158686300474) false
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; 0.01; (-3.5); 3.5; 2.0; (-1.0)] (12.782206302056885) true
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 [2.7988043965985527; 1.0; 2.0; 3.0; 4.0; 6.0; 7.0] (6.188660714217425e-08) false
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 [0.01; 0.02; 0.03; 0.04; 0.05] (0.0007523447834387034) false
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 [5.6316080215521163e-05; 0.0002; 0.0003; 0.000217866811863406; 10.360620825036374; 0.0004; 0.0005; 2.5; 0.0003; 10.360620825036374] (0.0007771726708529467) true
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 8.963196087815385; 2.5; 0.0001] (0.0007771726708529467) true
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 [1.0; 2.0; 3.0; 4.0; 5.0; (-0.15838574353129323); 6.0; 7.0] (1.5873257099119467) true
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 [1.0; 0.5976080106510826; 3.0; 4.0; 0.0003; 5.0; 2.3835494666772767; 6.0; 7.0; 4.0] (10.576387435085449) true
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 [0.01; 0.03; 0.04; 0.05; 0.06] (0.24915745094654063) true
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 [2.7988043965985527; 2.0; 3.0; 4.0; 5.0; 5.932113294381724; 7.0; 5.932113294381724] (2.9) true
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0005] (5.217263160604513e-06) true
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 [0.0001; 0.0002; 0.0003; 0.8319124631222921; 0.0004; 0.0005; 8.963196087815385; 2.5; 0.0001] (0.0007771726708529467) true
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 [0.01; 0.03; 0.04; 0.06; 0.01] (0.9236125030833611) true
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 [1.0; 4.5; 2.0; 3.0; 4.0; 10.0; 6.0; 7.0; 8.963196087815385; 4.0; 5.0] (0.9404814236833526) true
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 [2.546056560331472; 0.5; 1.5; 2.5; 3.5; 4.5] (0.8670068029182352) true
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 [0.0; 4.862049768627548; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 3.5; 4.862049768627548] (0.5) true
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 [0.01; 0.02; 0.03; 0.04; 0.05; 0.06; 0.05] (0.6700689435351999) true
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 [1.0; 2.0; 0.001; 4.0; 5.0; 6.0; 7.0; 4.0; 3.0] (4.19635402796494) true
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 [1.0; 2.0; 2.9779710358778804; 5.0; 6.0; 7.0; 4.0] (0.15194559879904446) false
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 [0.0001; 0.0002; 0.0003; 0.8319124631222921; 0.0004; 2.293054850153645; 0.0005; 2.5; 0.0001] (0.0007771726708529467) true
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 [0.01; 0.02; 0.03; 0.04; 0.05; 0.05] (0.0007523447834387034) true
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 [0.0; (-1.0); 2.293054850153645; 1.0; 2.0; 6.551485608067754; 0.5; 3.0; 4.0; 27.0; (-3.5); 3.5] (0.15962354277733998) false
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 [2.0; 3.0; 5.0; 5.932113294381724; 7.0; 5.932113294381724] (2.9) true
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 [1.0; 2.0; 3.0; 4.0; 4.369218129512683; 6.0; 7.0; 4.0; 3.0; 3.0] (0.1) true
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 [0.01; 0.02; 0.03; 0.04; 3.0036344781111617; 0.05; (-0.15838574353129323); 0.06] (4.235601995851823e-08) false
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0005] (0.1884230532937705) true
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 [0.0001; 0.0003; 0.0003; 0.0004; 0.0005; 0.0005; 0.0001] (1e-05) true
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0005] (4.19635402796494) true
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 8.963196087815385; 4.0; 5.0; 5.0] (0.9404814236833526) true
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 [0.6509268804873074; 0.01; 0.02; 0.03; 0.7320067664244609; 0.05; 0.06] (0.9236125030833611) true
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 [1.0; 0.06; 3.0; 4.0; 5.0; 6.0; 0.4; 7.0; 4.0] (4.193063041333624) true
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; 0.029259605557749088] (2.2853262845343103) true
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 [0.027058224311019348; 0.0001; 0.0002; 0.0003; 0.0006401492478098946; 0.0005; 0.0005] (0.05) true
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 [0.6700689435351999; 1.0; 2.0; 3.0; 4.0; 5.0; 5.2880862432816444; 7.0; 8.963196087815385; 4.0; 5.0; 5.0] (0.9404814236833526) true
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 [0.0; 4.862049768627548; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 3.5] (0.5) true
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 [0.48528650783474536; 0.0001394108335292097; 0.0004; 0.7830519816499151; 0.0005; 0.0005] (0.5) true
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 [2.546056560331472; 0.5; 1.5; 2.5; 3.5; 4.5; 2.546056560331472] (0.8670068029182352) true
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 [0.01; 0.02; 0.03; 0.04; 0.05] (3.0036344781111617) true
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 [0.01; 0.02; 0.04; 0.05] (0.6596019358748902) true
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 [12.782206302056885; 3.0; 5.0; 5.932113294381724; 7.0; 5.932113294381724] (6.197009991875982) true
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 [1.0; 2.0; 3.0; 4.0; 4.369218129512683; 6.0; 7.0; 4.0; 3.0; 3.2337339304353026; 6.0] (0.0001) true
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 [0.00021046356442728928; 0.0001; 0.0002; (-0.49573144003113767); 0.0003; 0.0004] (0.0008183165574820457) true
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 [1.0; 2.0; 2.016188570538227; 3.0; 5.0; 6.0; 7.0] (0.008289598692317044) false
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 [2.0; 4.0; 6.0; 8.0; 6.188660714217425e-08] (0.4) false
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 [0.0001; 0.0002; 0.0003; 0.15962354277733998; 0.0005] (0.15194559879904446) true
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 [2.7988043965985527; 2.0; 3.0; 4.0; 5.0; 5.932113294381724; 4.554151651658612; 7.0; 5.932113294381724] (0.27170830572348736) true
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 3.5; 0.0] (0.5) true
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 [0.01; 0.02; 0.03; 0.05; (-0.5687577928549921); 0.01] (1.025567025768271) true
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 [0.01; 0.02; 0.03; 0.04; 0.19855506282254765; 0.02] (0.000548796898517503) true
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 2.0; 2.0] (10.0) true
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (0.5377076279022561) true
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 [1.0; 2.0; 4.0; 5.0; 6.0; 7.0; 4.0; 3.0; 3.0] (3.4789370733342704) true
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 [1.0; 2.0; 0.5976080106510826; 3.0; 4.0; 5.0; 2.3835494666772767; 6.0; 7.0; 4.0] (4.605516620713152) true
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005] (0.17466430323995194) true
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 [1.0; 4.5; 2.0; 3.0; 4.0; 10.0; 6.0; 7.0; 8.963196087815385; 4.0; 5.0; 6.0] (0.00021046356442728928) true
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 2.0; (-1.0)] (10.375423940437729) true
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 [0.0001; 0.0002; 0.0004; 0.0005; 0.0005] (1.258526307128289e-05) true
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 [2.0; 3.0; 5.0; 5.932113294381724; 7.0; 5.932113294381724; 5.932113294381724; 5.932113294381724] (7.0) true
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 [0.01; 4.862049768627548; 0.03; 0.04; 0.05; 0.19855506282254765; 0.02; 0.04; 0.19855506282254765] (0.7690733466089933) true
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 [0.01; 0.02; 0.03; 0.04; 0.05; 0.03] (0.0007523447834387034) true
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; (-1.0)] (0.5377076279022561) true
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 [2.7988043965985527; 2.0; 3.0; 4.0; 5.0; 5.932113294381724; 7.0; 5.932113294381724; 7.0] (1e-07) true
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 [0.0001; 0.0003; 0.0003; 0.0004; 0.0005; 0.0005; 0.0001; 0.0003] (1e-05) true
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 [0.01; 0.02; 0.025810774039815212; 0.04; 0.05; 0.06] (3.3079084352327763) true
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 [0.0; (-1.0); 1.0; 2.0; 3.426546370607161; 3.0; 4.0; 27.0; (-3.5); 3.5; 3.5] (0.5) true
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 4.0; 5.0; 4.0; 4.0; 7.0] (5.361067326145201) true
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 [0.01; 0.02; 0.04; 0.05; 0.06] (0.24915745094654063) true
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0005] (17.62685224168221) true
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 [4.709144679909934e-05; 0.0002; 0.0003; 0.000217866811863406; 10.360620825036374; 0.0004; 2.5; 0.0003; 10.360620825036374] (0.0007771726708529467) true
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 [5.6316080215521163e-05; 0.0002; 0.0003; 0.000217866811863406; 10.360620825036374; 0.0004; 0.0005; 2.5; 0.0003; 0.0007771726708529467; 10.360620825036374] (0.0007771726708529467) true
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 [4.554151651658612; 0.02; 0.03; 0.04; 0.05] (3.0036344781111617) true
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 [0.027058224311019348; 0.0001; 0.0002; 0.0003; 0.0006401492478098946; 0.0005; 0.0005; 0.0005] (0.05) true
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 [0.01; 0.8688009538391689; 0.04; 0.05; 0.06; 0.06] (1.0) true
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005] (5.932113294381724) true
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; 0.02; 0.04; 0.19855506282254765; 0.01] (0.8688009538391689) true
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 [0.0001; 0.0002; 0.0004; 0.0005; 0.0007771726708529467; 0.0005] (0.0129477300365736) true
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 [5.361067326145201; 0.0002; 0.0003; 10.360620825036374; 0.0004; 0.0005; 2.5] (1.3415761364417404e-07) false
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; 0.02] (4.193063041333624) true
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 [0.9737832702287503; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 2.0; (-1.0)] (10.375423940437729) true
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 [0.0; (-1.0); (-0.09112009829948176); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 2.0] (3.4789370733342704) true
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 [0.0; (-1.0); 0.03; 0.25; 2.0; 3.0; 4.0; 26.131925753714437; 3.5] (0.8648911287584085) true
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 0.0004; 27.0; 0.01; (-3.5); 3.5; 2.0; (-1.0); (-1.0)] (12.782206302056885) true
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 8.963196087815385; 2.5] (0.0007771726708529467) true
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 [0.0001; 0.0003; 0.0003; 0.0004; 0.0005; 0.0005; 0.0001; 0.0003] (1.4084871604544225e-05) true
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 [0.01; 0.02; 0.03; 0.04; 0.03; 0.055920116891141534; 0.06] (0.00046679034231423134) true
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (4.605516620713152) true
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 [2.546056560331472; 0.5; 1.5; 2.5; 0.07357941163309117; 3.5; 4.5; 2.546056560331472] (0.8670068029182352) true
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 [0.01; 0.02; 0.04; 0.05; 0.06; 0.06; 0.06] (1.0) true
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 [0.5; 1.5; (-0.6675338170546472); 3.5; 6.188660714217425e-08; 3.5] (0.05) true
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 [0.9429851565684986; 0.02; 0.05; 0.06] (5.0) true
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 [2.0; 3.0; 5.0; 5.932113294381724; 7.0; 5.932113294381724] (1.5) true
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 [1.0; 0.5976080106510826; 3.0; 4.0; 0.0003; 5.0; 2.3835494666772767; 6.0; 7.0; 4.0] (2.016188570538227) true
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 [0.01; 0.02; 0.03; 0.04; 0.05; 0.06] (1.1237222218893332) true
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 [2.0; 5.297027774100714; 4.0; 6.0; 10.0] (0.4) false
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 [2.7988043965985527; 2.0; 3.0; 5.932113294381724; 7.0; 5.932113294381724; 2.7988043965985527] (2.9) true
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 [2.7988043965985527; 2.0; 3.0; 4.0; 5.0; 5.932113294381724; 7.0; 5.932113294381724] (0.03) true
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 [0.01; 0.02; 0.03; 0.04; 0.05; 0.19855506282254765; 0.02; 0.04; 0.19855506282254765] (1.3659999377482905) true
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 0.0004; 27.0; 0.01; (-3.5); 2.0; (-1.0); (-1.0)] (12.782206302056885) true
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 [0.027058224311019348; 0.0001; 0.0002; 0.0003; 0.0004; 0.0005; 0.0005; 0.0005] (0.05) true
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 [0.01; 0.02; 0.03; 0.04; 0.05; 0.2; 0.0001; 0.06] (0.0006477611300912572) false
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 [1.0; 2.0; 4.0; 5.0; 6.0; 7.0; 4.0; 3.0] (2.9704822295205475) true
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 [1.0; 2.0; 4.0; 5.0; 6.0; 7.0; 4.0; 3.0; 3.0] (3.4247215250962464) true
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 8.963196087815385; 4.0; 5.0; 5.0; 8.963196087815385] (0.9404814236833526) true
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 [0.01; 0.02; 0.8648911287584085; 0.04; 0.9109419404486887; 0.05; 0.06] (1.6936908783494355) true
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; (-3.5); 3.5] (2.188339151118696) true
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 [2.546056560331472; 0.5; 1.5; 2.5; 3.5; 4.5; 2.546056560331472] (0.6099166929571569) true
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 [6.628754599790156; 0.02; 0.03; 0.04; 0.05] (0.0008183165574820457) false
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 [0.0; (-1.0); 1.0; 2.0; 4.0; 26.894236797260636; (-3.5); 3.5] (2.0) true
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 [2.0; 3.0; 5.0; 5.932113294381724; 7.0; 5.932113294381724] (0.8648911287584085) true
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 0.0003069198215320421; (-3.5); 3.5] (0.8425562127638513) true
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 [0.01; 0.02; 0.03; 0.04; 0.05; 0.2; 0.06] (0.0003117156621997555) false
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 [0.01; 3.5; 0.02; 0.03; 0.022911737757520884; 0.05] (4.859769869019803) true
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 [0.01; 0.02; 0.03; 0.04] (0.0007771726708529467) false
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 [0.01; (-0.6791689619001537); 0.02; 0.03; 0.04; 0.05; 0.06] (0.06) true
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 [0.0001; 0.0003; 0.0004; 0.0005; 0.0005] (4.5) true
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 [0.0001; 0.0002; 0.0003; 10.360620825036374; 0.0004; 0.0005; 2.5; 0.0003; 10.360620825036374] (0.4) true
    printfn "ok 949 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 950 [0.01; 0.02; 0.03; 0.7830519816499151; 0.04; 0.05; 0.06; 0.05; 0.01] (6.628754599790156) true
    printfn "ok 950 HEP_OK_TOKEN"
    check 951 [0.01; 0.02; 0.03; 0.04; 0.05; 0.7851321679403163; 0.05] (0.0007771726708529467) true
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 [0.01; 0.02; 0.03; 0.04; 0.05; 0.05061822472212914; 0.06; 0.01] (0.9236125030833611) true
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 [0.01; 0.03; 0.04] (2.293054850153645) true
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 [1.0; 2.0; 3.0; 4.0; 5.0; 6.0; 7.0; 4.0; 3.0; 3.0; 7.0] (3.4789370733342704) true
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 [1.0; 2.0; 3.0; 4.0; 5.0; 3.1; 6.0; 7.0] (1.0) true
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 [1.0; 2.0; 3.0; 4.0; 5.0; 3.1; 6.0; 7.0] (1.0784243887241944) true
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 [0.01; 0.02; 0.03; 0.04; 0.05; 0.06] (5.2880862432816444) true
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 [0.01; 0.02; 3.1; 0.04; 0.05] (0.055920116891141534) true
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 [5.8932460669743824e-05; 0.0002; 0.0003; 0.0004; 0.0005; 0.0005] (0.1884230532937705) true
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 [0.01; 0.02; 0.03; 0.04; 2.121475900327617; 0.05; 0.06] (12.782206302056885) true
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 [7.327698262552655e-05; 0.24915745094654063; (-0.49573144003113767); 0.0003; 0.0004] (0.0008183165574820457) true
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 [1.0; 0.06; 3.0; 4.0; 5.0; 7.0] (4.193063041333624) true
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 [0.01; 0.02; 0.8648911287584085; 0.04; 0.05; 0.7851321679403163; 0.06; 0.8648911287584085] (0.9737832702287503) true
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 [1.0; 3.4789370733342704; 2.0; 3.0; 4.0; 5.0; 3.1; 6.0; 7.0] (0.0129477300365736) false
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 [0.01; 0.02; 0.03; 0.04; 0.05; 0.04] (0.0005172209537761298) true
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005] (0.10215110330888037) true
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (3.80230126436164) true
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 [2.0; 5.297027774100714; 4.0; 6.0; 8.0; 10.0; 2.0] (0.4194505759272462) true
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 [0.8688009538391689; 0.0003; 0.24915745094654063; 0.0004; 0.0005] (2.1338227658168414) true
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 [0.0001; 0.0003; 0.0003; 0.0004; 0.0005; 0.0005; 0.0001; 0.0003; 0.0003] (1.4084871604544225e-05) true
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (0.3993502229658934) false
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 [1.0; 2.0; 3.0; 4.0; 4.369218129512683; 3.610794371373272; 6.0; 7.0; 0.8688009538391689; 3.0; 3.2337339304353026; 6.0] (4.554151651658612) true
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 [1.0; 2.0; 3.0; 4.0; 4.369218129512683; 6.0; 7.0; 4.0; 3.0; 3.0; 4.0] (3.4789370733342704) true
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 [0.0; (-1.0); 1.0; 2.0; 0.5; 3.0; 4.0; 27.0; (-3.5); 3.5] (0.9164049075273353) true
    printfn "ok 974 HEP_OK_TOKEN"
    check 975 [0.01; 0.02; 0.0; 3.1; 0.04; 4.320267231190421] (0.4489610242046808) true
    printfn "ok 975 HEP_OK_TOKEN"
    check 976 [2.9; 0.0002; 0.0004] (0.06551718965331986) true
    printfn "ok 976 HEP_OK_TOKEN"
    check 977 [0.0001; 0.0002; 0.0003; 0.0004; 3.0; 0.0003] (5.932113294381724) true
    printfn "ok 977 HEP_OK_TOKEN"
    check 978 [0.027058224311019348; 0.0001; 0.0002; 0.0003; 4.320267231190421; 0.0004; 0.0005; 0.0005; 0.0004] (0.05) true
    printfn "ok 978 HEP_OK_TOKEN"
    check 979 [0.0001; 0.0002; 0.0003; 0.0004; 0.9236125030833611; 0.0005; 0.0005] (0.34173466739005054) true
    printfn "ok 979 HEP_OK_TOKEN"
    check 980 [0.01; 0.03; 0.04; 0.05; 0.06] (1.9255680498201777) true
    printfn "ok 980 HEP_OK_TOKEN"
    check 981 [1.0; 2.0; 3.0; 4.0; 5.0; 3.1; 6.0; 7.0] (0.7923707008984809) true
    printfn "ok 981 HEP_OK_TOKEN"
    check 982 [0.01; 0.03; 0.04; 0.05; 0.06; 0.04; 0.01] (0.24915745094654063) true
    printfn "ok 982 HEP_OK_TOKEN"
    check 983 [1.0; 2.0; 3.0; 4.0; 5.0; 7.0; 4.831203365732389; 1.0] (0.1) true
    printfn "ok 983 HEP_OK_TOKEN"
    check 984 [0.01; 0.03; 0.04; 0.05] (0.7083071514757247) true
    printfn "ok 984 HEP_OK_TOKEN"
    check 985 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (0.6732530490080072) true
    printfn "ok 985 HEP_OK_TOKEN"
    check 986 [5.6316080215521163e-05; 0.0002; 0.0003; 10.360620825036374; 0.0004; 0.0005; 2.5; 0.0003; 10.360620825036374] (0.000864368171540714) true
    printfn "ok 986 HEP_OK_TOKEN"
    check 987 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5; 4.0] (3.80230126436164) true
    printfn "ok 987 HEP_OK_TOKEN"
    check 988 [0.0001; 0.0002; 0.0003; 0.0004; 0.0005] (0.2366548975305903) true
    printfn "ok 988 HEP_OK_TOKEN"
    check 989 [0.01; 0.02; 0.03; 0.04; 0.05; 0.06] (3.80230126436164) true
    printfn "ok 989 HEP_OK_TOKEN"
    check 990 [2.546056560331472; 1.5; 2.5; 3.5; 4.5] (0.9748345950231323) true
    printfn "ok 990 HEP_OK_TOKEN"
    check 991 [0.0001; 4.0; 0.0004; 0.0005; 0.0005] (1.258526307128289e-05) true
    printfn "ok 991 HEP_OK_TOKEN"
    check 992 [0.5; 1.5; 0.0004849742100830799; 2.5; 3.5; 4.5] (0.05766460375946958) false
    printfn "ok 992 HEP_OK_TOKEN"
    check 993 [1.0; 2.0; 3.0; 4.0; 4.369218129512683; 6.0; 7.0; 4.0; 0.7690733466089933; 3.0] (10.360620825036374) true
    printfn "ok 993 HEP_OK_TOKEN"
    check 994 [1.0; 3.4789370733342704; 2.0; 3.0; 4.0; 5.0; 3.1; 6.0; 7.0] (0.4721319649371413) true
    printfn "ok 994 HEP_OK_TOKEN"
    check 995 [4.554151651658612; 0.02; 0.03; 0.04; 0.05] (3.307663458004549) true
    printfn "ok 995 HEP_OK_TOKEN"
    check 996 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (0.5803213720025598) true
    printfn "ok 996 HEP_OK_TOKEN"
    check 997 [0.0; (-1.0); 1.0; 2.0; 3.0; 4.0; 27.0; (-3.5); 3.5] (3.75736209595818) true
    printfn "ok 997 HEP_OK_TOKEN"
    check 998 [0.5; 0.7830519816499151; 1.5; 2.5; 3.5; 4.5] (2.9252594886571455) true
    printfn "ok 998 HEP_OK_TOKEN"
    check 999 [1.0; 2.0; 3.0; 4.0; 5.0; 7.0; 4.0; 3.0; 3.0; 3.0; 4.0] (4.35968221414135) true
    printfn "ok 999 HEP_OK_TOKEN"
    ()

let chunk0020 () =
    check 1000 [2.0; 3.0; 0.2366548975305903; 5.932113294381724; 7.0; 5.932113294381724] (3.6353279062810095) true
    printfn "ok 1000 HEP_OK_TOKEN"
    check 1001 [0.0001; 0.0003; 0.0004; 0.0005; 0.0005; 0.0001; 0.0003; 0.0003; 0.0003] (1.4084871604544225e-05) true
    printfn "ok 1001 HEP_OK_TOKEN"
    check 1002 [0.0001; 0.0002; (-0.49573144003113767); 0.0003; 0.0004] (0.008289598692317044) true
    printfn "ok 1002 HEP_OK_TOKEN"
    check 1003 [0.01; 0.02; 0.03; 0.04; 3.0036344781111617; 0.05; (-0.15838574353129323); 0.06] (2.8139825387707576e-08) false
    printfn "ok 1003 HEP_OK_TOKEN"
    check 1004 [6.0; 1.0; 2.0; 3.0; 5.0; 6.0] (8.427615438201482) true
    printfn "ok 1004 HEP_OK_TOKEN"
    check 1005 [0.0001; 0.0002; 0.0003; 0.9236125030833611; 0.0005] (0.10215110330888037) true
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
