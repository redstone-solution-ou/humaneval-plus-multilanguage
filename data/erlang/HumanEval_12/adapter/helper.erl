check(C, Strings, Expected) ->
    case solution:longest(Strings) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~tp, expected ~tp",
                              [C, Result, Expected]))})
    end.
