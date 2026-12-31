check(C, Numbers, Expected) ->
    case solution:prod_signs(Numbers) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: got ~p, expected ~p", [C, Result, Expected]))})
    end.
