check(C, N, Expected) ->
    case solution:get_max_triples(N) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: get_max_triples(~p) returned ~p, expected ~p",
                [C, N, Result, Expected]))})
    end.
