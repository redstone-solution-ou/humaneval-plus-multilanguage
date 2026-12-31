let check (c: int) (text: string) (expected: bool) : unit =
    let result = isPalindrome text
    if result <> expected then
        failwithf "case %d: isPalindrome %A returned %b, expected %b" c text result expected
