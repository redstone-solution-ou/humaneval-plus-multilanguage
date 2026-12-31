let check (c: int) (lst: string list) (expected: string list) : unit =
    let result = oddCount lst
    if result <> expected then
        failwithf "case %d: oddCount returned %A, expected %A" c result expected
