check(C, String, Expected) ->
    case solution:prime_length(String) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: prime_length(~tp) returned ~tp, expected ~tp",
                [C, String, Result, Expected]))})
    end.
