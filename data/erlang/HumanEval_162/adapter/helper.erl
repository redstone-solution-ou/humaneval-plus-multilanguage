check(C, Text, Expected) ->
    case solution:string_to_md5(Text) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format("case ~p: got ~tp, expected ~tp", [C, Result, Expected]))})
    end.
