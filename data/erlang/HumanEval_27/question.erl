-module(solution).
-export([flip_case/1]).

-doc """
For a given string, flip lowercase characters to uppercase and uppercase
characters to lowercase. All other characters stay unchanged.

The string is a list of Unicode code points and may hold non-ASCII text: a
character is one code point, not a byte or a UTF-16 unit. The full Unicode case
mappings apply, so one character can become several (`ß` becomes `SS`).
Titlecase characters, such as `ǅ`, stay unchanged. A capital sigma `Σ` at the
end of a word becomes the final form `ς`, and `σ` elsewhere.

```erlang
1> solution:flip_case("Hello").
"hELLO"
```
""".
-spec flip_case(String :: string()) -> string().
flip_case(_String) ->
    erlang:error(not_implemented).
