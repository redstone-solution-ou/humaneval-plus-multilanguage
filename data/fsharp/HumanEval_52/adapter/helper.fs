let check (c: int) (numbers: float list) (threshold: float) (expected: bool) : unit =
    let result = belowThreshold numbers threshold
    if result <> expected then
        failwithf "case %d: belowThreshold returned %b, expected %b" c result expected
