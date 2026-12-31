module Solution

/// <summary>Checks whether the given string is a palindrome.</summary>
/// <example>
/// <code>
/// isPalindrome ""       // true
/// isPalindrome "aba"    // true
/// isPalindrome "aaaaa"  // true
/// isPalindrome "zbcd"   // false
/// </code>
/// </example>
let isPalindrome (text: string) : bool =
    let rec loop i j =
        i >= j || (text[i] = text[j] && loop (i + 1) (j - 1))

    loop 0 (text.Length - 1)
