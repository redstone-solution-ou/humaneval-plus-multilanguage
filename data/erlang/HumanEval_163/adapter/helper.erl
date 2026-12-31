check(C, A, B, Expected) ->
    case solution:generate_integers(A, B) of
        Expected ->
            ok;
        Actual ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: generate_integers(~w, ~w) returned ~w, expected ~w",
                [C, A, B, Actual, Expected]))})
    end.
