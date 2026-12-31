let check (c: int) (x: string) (n: string) (expected: bool) : unit =
    let result = simplify x n
    if result <> expected then
        failwithf "case %d: simplify %A %A returned %b, expected %b" c x n result expected
