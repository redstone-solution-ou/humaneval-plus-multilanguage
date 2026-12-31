check(C, N, Expected) ->
    Result = solution:fibfib(N),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: fibfib(~p) returned ~p, expected ~p",
                              [C, N, Result, Expected]))})
    end.
