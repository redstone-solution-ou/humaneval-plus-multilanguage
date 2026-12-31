let check (c: int) (lst: int64 list) (expected: bool) : unit =
    let result = isSorted lst
    if result <> expected then
        failwithf "case %d: isSorted %A returned %b, expected %b" c lst result expected
