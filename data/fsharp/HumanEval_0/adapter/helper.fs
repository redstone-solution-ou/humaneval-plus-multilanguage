let check (c: int) (numbers: float list) (threshold: float) (expected: bool) : unit =
    let result = hasCloseElements numbers threshold
    if result <> expected then
        failwithf "case %d: got %b, expected %b" c result expected
