let check (c: int) (game: int64 list) (guess: int64 list) (expected: int64 list) : unit =
    let result = compare game guess
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
