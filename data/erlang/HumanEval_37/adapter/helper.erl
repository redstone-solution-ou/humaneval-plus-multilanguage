check(C, L, Expected) ->
    Result = solution:sort_even(L),
    case matches(Result, Expected) of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~w, expected ~w", [C, Result, Expected]))})
    end.

matches([], []) ->
    true;
matches([R | Rs], [E | Es]) ->
    matches_item(R, E) andalso matches(Rs, Es);
matches(_, _) ->
    false.

matches_item(R, E) when is_float(E) ->
    is_number(R) andalso abs(R - E) =< 1.0e-6 + 1.0e-7 * abs(E);
matches_item(R, E) ->
    R =:= E.
