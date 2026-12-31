check(C, Numbers, Delimiter, Expected) ->
    case solution:intersperse(Numbers, Delimiter) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: got ~w, expected ~w", [C, Result, Expected]))})
    end.
