-module(solution).
-export([encode/1]).

-doc """
Encodes a message: swaps the case of all letters, and replaces each vowel
in the message with the letter that appears 2 places ahead of that vowel
in the English alphabet.

Assume that the letters are English letters. Characters that are not
letters, such as spaces, stay unchanged.

Examples:

```
1> solution:encode("test").
"TGST"
2> solution:encode("This is a message").
"tHKS KS C MGSSCGG"
```
""".
-spec encode(Message :: string()) -> string().
encode(Message) ->
    erlang:error(not_implemented).
