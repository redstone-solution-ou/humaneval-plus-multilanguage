let check (c: int) (num: bigint) (expected: int64 * int64) : unit =
    let result = evenOddCount num

    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
