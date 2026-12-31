check(C, Nodes, Expected) ->
    case solution:pluck(Nodes) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: pluck returned ~w, expected ~w",
                              [C, Result, Expected]))})
    end.
