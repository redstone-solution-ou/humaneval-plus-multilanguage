check(C, Lst1, Lst2, Expected) ->
    case solution:exchange(Lst1, Lst2) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: exchange(~w, ~w) returned ~0p, expected ~0p",
                [C, Lst1, Lst2, Result, Expected]))})
    end.
