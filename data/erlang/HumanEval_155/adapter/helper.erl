check(C, Num, Expected) ->
    case solution:even_odd_count(Num) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: even_odd_count(~p) returned ~p, expected ~p",
                [C, Num, Result, Expected]))})
    end.
