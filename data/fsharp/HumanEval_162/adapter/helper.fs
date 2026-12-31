let check (c: int) (text: string) (expected: string option) : unit =
    let result = stringToMd5 text
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
