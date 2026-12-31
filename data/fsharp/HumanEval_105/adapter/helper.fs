let check (c: int) (arr: int64 list) (expected: string list) : unit =
    let actual = byLength arr
    if actual <> expected then
        failwithf "case %d: byLength returned %A, expected %A" c actual expected
