let check (c: int) (s: string) (chars: string) (expected: string * bool) : unit =
    let result = reverseDelete s chars
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
