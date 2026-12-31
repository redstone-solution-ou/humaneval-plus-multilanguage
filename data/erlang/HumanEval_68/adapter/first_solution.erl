-module(solution).
-export([pluck/1]).

-doc """
Plucks a node from a branch of a tree.

`Nodes` is a list of non-negative integers that represents the branch. The
plucked node is the node with the smallest even value. If several nodes have
the same smallest even value, the one with the smallest index is plucked.

Returns the plucked node as a list `[SmallestValue, Index]`, where `Index` is
the zero-based position of the node in `Nodes`. Returns `[]` if there are no
even values or if `Nodes` is empty.

Examples:

```
1> solution:pluck([4, 2, 3]).
[2,1]
```

2 is the smallest even value, and its smallest index is 1.

```
2> solution:pluck([1, 2, 3]).
[2,1]
```

2 is the smallest even value, and its smallest index is 1.

```
3> solution:pluck([]).
[]
4> solution:pluck([5, 0, 3, 0, 4, 2]).
[0,1]
```

0 is the smallest even value. There are two zeros, so the first one is
chosen, because it has the smallest index.

Constraints:

- `Nodes` has at most 10000 elements.
- Each value is greater than or equal to 0.
""".
-spec pluck(Nodes :: [non_neg_integer()]) -> [non_neg_integer()].
pluck(Nodes) ->
    case [{V, I} || {I, V} <- lists:enumerate(0, Nodes), V rem 2 =:= 0] of
        [] ->
            [];
        Evens ->
            {Value, Index} = lists:min(Evens),
            [Value, Index]
    end.
