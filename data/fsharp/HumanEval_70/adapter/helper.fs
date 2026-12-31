let check (c: int) (lst: int64 list) (expected: int64 list) : unit =
    let result = strangeSortList lst
    if result <> expected then
        failwithf "case %d: strangeSortList %A returned %A, expected %A" c lst result expected
