let check (c: int) (lst: int64 list list) (x: int64) (expected: (int64 * int64) list) : unit =
    let result = getRow lst x
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
