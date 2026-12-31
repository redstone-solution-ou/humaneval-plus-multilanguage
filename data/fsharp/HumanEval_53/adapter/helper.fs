let check (c: int) (x: bigint) (y: bigint) (expected: bigint) : unit =
    let result = add x y
    if result <> expected then
        failwithf "case %d: add (%A) (%A) returned %A, expected %A" c x y result expected
