let check (c: int) (x: bigint) (shift: bigint) (expected: string) : unit =
    let result = circularShift x shift

    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
