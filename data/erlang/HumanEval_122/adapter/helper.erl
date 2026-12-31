check(C, Arr, K, Expected) ->
    case solution:add_elements(Arr, K) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: add_elements(~w, ~w) returned ~p, expected ~p",
                              [C, Arr, K, Result, Expected]))})
    end.
