check(C, Numbers, Expected) ->
    Result = solution:get_positive(Numbers),
    case same(Result, Expected) of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~w, expected ~w", [C, Result, Expected]))})
    end.

same([R | Rs], [E | Es]) ->
    same(R, E) andalso same(Rs, Es);
same(R, E) when is_number(R), is_float(E) ->
    abs(R - E) =< 1.0e-6 + 1.0e-7 * abs(E);
same(R, E) ->
    R =:= E.
