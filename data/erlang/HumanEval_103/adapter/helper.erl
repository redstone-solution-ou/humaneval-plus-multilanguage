check(C, N, M, Expected) ->
    Result = solution:rounded_avg(N, M),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: rounded_avg(~p, ~p) returned ~0p, expected ~0p",
                [C, N, M, Result, Expected]))})
    end.
