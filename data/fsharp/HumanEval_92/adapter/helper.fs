let check (c: int) (x: Number) (y: Number) (z: Number) (expected: bool) : unit =
    let result = anyInt x y z
    if result <> expected then
        failwithf "case %d: anyInt (%A) (%A) (%A) returned %b, expected %b" c x y z result expected
