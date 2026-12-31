check(C, Strings, Prefix, Expected) ->
    case solution:filter_by_prefix(Strings, Prefix) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~tp, expected ~tp",
                              [C, Result, Expected]))})
    end.
