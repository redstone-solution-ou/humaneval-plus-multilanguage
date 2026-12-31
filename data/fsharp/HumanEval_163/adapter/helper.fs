let check (c: int) (a: int64) (b: int64) (expected: int64 list) : unit =
    let result = generateIntegers a b
    if result <> expected then
        failwithf "case %d: generateIntegers %d %d returned %A, expected %A" c a b result expected
