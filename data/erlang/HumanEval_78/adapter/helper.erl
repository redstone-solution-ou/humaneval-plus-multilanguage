check(C, Num, Expected) ->
    case solution:hex_key(Num) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: hex_key(~p) returned ~p, expected ~p",
                [C, Num, Result, Expected]))})
    end.
