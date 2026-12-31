check(C, Numbers, Expected) ->
    Result = solution:incr_list(Numbers),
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
    matches_number(R, E) andalso matches(Rs, Es);
matches(_, _) ->
    false.

matches_number(R, E) when is_float(R), is_float(E) ->
    abs(R - E) =< 1.0e-6 + 1.0e-7 * abs(E);
matches_number(R, E) ->
    R =:= E.
