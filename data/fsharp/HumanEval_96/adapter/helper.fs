let check (c: int) (n: int64) (expected: int64 list) : unit =
    let result = countUpTo n
    if result <> expected then
        failwithf "case %d: countUpTo %d returned %A, expected %A" c n result expected
