check(C, Arr, Expected) ->
    case solution:can_arrange(Arr) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: can_arrange(~w) returned ~w, expected ~w",
                [C, Arr, Result, Expected]))})
    end.
