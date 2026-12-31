let check (c: int) (n: int64) (expected: int64) : unit =
    let result = fizzBuzz n
    if result <> expected then
        failwithf "case %d: fizzBuzz %d returned %d, expected %d" c n result expected
