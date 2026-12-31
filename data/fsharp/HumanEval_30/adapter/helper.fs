let close (result: float) (expected: float) : bool =
    result = expected || abs (result - expected) <= 1e-06 + 1e-7 * abs expected

let check (c: int) (numbers: float list) (expected: float list) : unit =
    let result = getPositive numbers
    if List.length result <> List.length expected || not (List.forall2 close result expected) then
        failwithf "case %d: getPositive returned %A, expected %A" c result expected
