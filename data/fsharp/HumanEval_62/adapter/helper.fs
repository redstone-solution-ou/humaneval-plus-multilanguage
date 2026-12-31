let closeTo (result: float) (expected: float) : bool =
    result = expected || abs (result - expected) <= 1e-06 + 1e-7 * abs expected

let check (c: int) (xs: float list) (expected: float list) : unit =
    let result = derivative xs
    if List.length result <> List.length expected || not (List.forall2 closeTo result expected) then
        failwithf "case %d: got %A, expected %A" c result expected
