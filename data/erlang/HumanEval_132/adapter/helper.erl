check(C, String, Expected) ->
    case solution:is_nested(String) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: is_nested(~p) returned ~p, expected ~p",
                              [C, String, Result, Expected]))})
    end.
