check(C, List, Expected) ->
    Result = solution:unique(List),
    case same(Result, Expected) of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~tp, expected ~tp",
                              [C, Result, Expected]))})
    end.

same([R | Rs], [E | Es]) ->
    same(R, E) andalso same(Rs, Es);
same(R, E) when R =:= E ->
    true;
same(R, E) when is_float(R), is_float(E),
                abs(R - E) =< 1.0e-6 + 1.0e-7 * abs(E) ->
    true;
same(_, _) ->
    false.
