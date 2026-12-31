check(C, N, Expected) ->
    case solution:sum_to_n(N) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: sum_to_n(~p) returned ~p, expected ~p",
                [C, N, Result, Expected]))})
    end.
