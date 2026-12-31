check(C, Nums, Expected) ->
    Result = solution:order_by_points(Nums),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~w, expected ~w",
                              [C, Result, Expected]))})
    end.
