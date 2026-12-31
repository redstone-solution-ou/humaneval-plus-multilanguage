check(C, N, Expected) ->
    Result = solution:solve(N),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: solve(~p) returned ~p, expected ~p",
                [C, N, Result, Expected]))})
    end.
