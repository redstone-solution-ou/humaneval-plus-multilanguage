let check (c: int) (s: string) (n: int64) (expected: string list) : unit =
    let result = selectWords s n
    if result <> expected then
        failwithf "case %d: selectWords %A %d returned %A, expected %A" c s n result expected
