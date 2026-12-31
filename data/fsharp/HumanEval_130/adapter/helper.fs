let isClose (result: float) (expected: float) : bool =
    abs (result - expected) <= 1e-06 + 1e-7 * abs expected

let check (c: int) (n: int64) (expected: float list) : unit =
    let result = tri n

    if not (List.length result = List.length expected && List.forall2 isClose result expected) then
        failwithf "case %d: tri %d returned %A, expected %A" c n result expected
