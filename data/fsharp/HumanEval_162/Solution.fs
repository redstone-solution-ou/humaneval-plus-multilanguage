module Solution

/// <summary>
/// Returns the MD5 hash of the UTF-8 bytes of <c>text</c>, as a string of
/// 32 lowercase hexadecimal digits.
/// Returns <c>None</c> if <c>text</c> is the empty string.
/// </summary>
/// <example>
/// <code>
/// stringToMd5 "Hello world" = Some "3e25960a79dbc69b674cd4ec67a72c62"
/// </code>
/// </example>
let stringToMd5 (text: string) : string option =
    if text = "" then
        None
    else
        let bytes: byte[] = System.Text.Encoding.UTF8.GetBytes(text)
        let hash: byte[] = System.Security.Cryptography.MD5.HashData(bytes)
        hash |> Array.map (fun b -> b.ToString("x2")) |> String.concat "" |> Some
