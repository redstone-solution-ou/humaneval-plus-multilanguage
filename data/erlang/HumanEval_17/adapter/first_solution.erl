-module(solution).
-export([parse_music/1]).

-doc """
Parses a string of musical notes in a special ASCII format.

The notes in `MusicString` are separated by spaces. Returns the list of
integers that gives, for each note in order, how many beats it lasts.

Here is a legend:

- `o` - whole note, lasts four beats
- `o|` - half note, lasts two beats
- `.|` - quarter note, lasts one beat

## Examples

```
1> solution:parse_music("o o| .| o| o| .| .| .| .| o o").
[4,2,1,2,2,1,1,1,1,4,4]
```
""".
-spec parse_music(MusicString :: string()) -> [pos_integer()].
parse_music(MusicString) ->
    [beats(Note) || Note <- string:lexemes(MusicString, " ")].

beats("o") -> 4;
beats("o|") -> 2;
beats(".|") -> 1.
