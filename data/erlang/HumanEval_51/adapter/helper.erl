check(C, Text, Expected) ->
    case solution:remove_vowels(Text) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: remove_vowels(~tp) returned ~tp, expected ~tp",
                [C, Text, Result, Expected]))})
    end.
