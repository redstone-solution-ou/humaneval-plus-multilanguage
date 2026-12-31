-module(solution).
-export([bf/2]).

-doc """
There are eight planets in our solar system: the closest to the Sun is
Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn, Uranus,
Neptune.

Write a function that takes two planet names as strings, `Planet1` and
`Planet2`. The function should return a list containing all planets whose
orbits are located between the orbit of `Planet1` and the orbit of `Planet2`,
sorted by the proximity to the Sun.

The function should return an empty list if `Planet1` or `Planet2` is not a
correct planet name.

Examples:

```erlang
1> solution:bf("Jupiter", "Neptune").
["Saturn","Uranus"]
2> solution:bf("Earth", "Mercury").
["Venus"]
3> solution:bf("Mercury", "Uranus").
["Venus","Earth","Mars","Jupiter","Saturn"]
```
""".
-spec bf(Planet1 :: string(), Planet2 :: string()) -> [string()].
bf(Planet1, Planet2) ->
    erlang:error(not_implemented).
