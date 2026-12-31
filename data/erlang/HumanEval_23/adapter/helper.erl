check(C, String, Expected) ->
    case solution:strlen(String) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: strlen(~tp) returned ~tp, expected ~tp",
                              [C, String, Result, Expected]))})
    end.
