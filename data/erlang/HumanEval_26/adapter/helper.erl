check(C, Numbers, Expected) ->
    case solution:remove_duplicates(Numbers) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: got ~w, expected ~w", [C, Result, Expected]))})
    end.
