function result = check_dict_case(dict)
%CHECK_DICT_CASE Check whether all keys of a map have the same letter case.
%   RESULT = CHECK_DICT_CASE(DICT) takes a containers.Map object DICT and
%   returns true if all its keys are char vectors in lower case, or if all
%   its keys are char vectors in upper case. Otherwise it returns false.
%   The function returns false if the given map is empty, or if its keys
%   are numeric.
%
%   A key is in lower (upper) case if it contains at least one letter and
%   all its letters are lower (upper) case. Other characters, such as
%   digits and underscores, are ignored.
%
%   The values of the map can be of any type.
%
%   Examples:
%     check_dict_case(containers.Map({'a', 'b'}, {'apple', 'banana'}))
%     returns true
%
%     check_dict_case(containers.Map({'a', 'A', 'B'}, {'apple', 'banana', 'banana'}))
%     returns false
%
%     check_dict_case(containers.Map({7, 8}, {'apple', 'banana'}))
%     returns false
%
%     check_dict_case(containers.Map({'Name', 'Age', 'City'}, {'John', '36', 'Houston'}))
%     returns false
%
%     check_dict_case(containers.Map({'STATE', 'ZIP'}, {'NC', '12345'}))
%     returns true

    names = keys(dict);
    if isempty(names) || ~iscellstr(names)
        result = false;
        return;
    end
    result = all(cellfun(@is_lower_case, names)) || ...
             all(cellfun(@is_upper_case, names));
end

function tf = is_lower_case(str)
    % At least one cased letter, and no upper case letter.
    tf = strcmp(str, lower(str)) && ~strcmp(str, upper(str));
end

function tf = is_upper_case(str)
    % At least one cased letter, and no lower case letter.
    tf = strcmp(str, upper(str)) && ~strcmp(str, lower(str));
end
