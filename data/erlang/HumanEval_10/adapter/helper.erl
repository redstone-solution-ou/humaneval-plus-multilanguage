check(C, String, Expected) ->
    Actual = solution:make_palindrome(String),
    case Actual =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~tp, expected ~tp",
                              [C, Actual, Expected]))})
    end.
