check(C, Xs, Expected) ->
    case solution:unique_digits(Xs) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~w, expected ~w", [C, Result, Expected]))})
    end.
