check(C, Planet1, Planet2, Expected) ->
    Result = solution:bf(Planet1, Planet2),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~tp, expected ~tp",
                              [C, Result, Expected]))})
    end.
