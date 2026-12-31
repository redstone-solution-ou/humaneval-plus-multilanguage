-module(solution).
-export([string_to_md5/1]).

-doc """
Returns the MD5 hash of the string `Text` as a string of 32 lowercase
hexadecimal digits. The hash is computed over the UTF-8 encoding of `Text`.

If `Text` is the empty string, returns `undefined`.

## Examples

```
1> solution:string_to_md5("Hello world").
"3e25960a79dbc69b674cd4ec67a72c62"
2> solution:string_to_md5("").
undefined
```
""".
-spec string_to_md5(Text :: string()) -> string() | undefined.
string_to_md5(Text) ->
    case Text of
        "" ->
            undefined;
        _ ->
            Digest = erlang:md5(unicode:characters_to_binary(Text)),
            binary_to_list(binary:encode_hex(Digest, lowercase))
    end.
