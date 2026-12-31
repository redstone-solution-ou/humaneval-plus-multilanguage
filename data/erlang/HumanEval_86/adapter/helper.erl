check(C, S, Expected) ->
    Result = solution:anti_shuffle(S),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: anti_shuffle(~0tp) returned ~0tp, expected ~0tp",
                [C, S, Result, Expected]))})
    end.
