check(C, Values, Expected) ->
    case solution:filter_integers(Values) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~w, expected ~w",
                              [C, Result, Expected]))})
    end.
