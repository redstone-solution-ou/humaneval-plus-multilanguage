check(C, N, Expected) ->
    Result = solution:prime_fib(N),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: prime_fib(~p) returned ~p, expected ~p",
                [C, N, Result, Expected]))})
    end.
