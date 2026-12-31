check(C, Nums, Expected) ->
    Result = solution:special_filter(Nums),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: special_filter(~w) returned ~p, expected ~p",
                [C, Nums, Result, Expected]))})
    end.
