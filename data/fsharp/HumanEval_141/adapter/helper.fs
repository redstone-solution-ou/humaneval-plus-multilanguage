let check (c: int) (fileName: string) (expected: string) : unit =
    let result = fileNameCheck fileName
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
