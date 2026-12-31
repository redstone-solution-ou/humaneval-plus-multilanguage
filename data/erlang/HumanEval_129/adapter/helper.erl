check(C, Grid, K, Expected) ->
    Result = solution:min_path(Grid, K),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: min_path(~w, ~w) returned ~w, expected ~w",
                              [C, Grid, K, Result, Expected]))})
    end.
