function result = anti_shuffle(s)
%ANTI_SHUFFLE Return an ordered version of a string.
%   RESULT = ANTI_SHUFFLE(S) takes a char row vector S and returns its
%   ordered version: a char row vector where every word (words are separated
%   by spaces) is replaced by a new word whose characters are arranged in
%   ascending order based on ASCII value.
%
%   Note: You should keep the order of words and blank spaces in the sentence.
%
%   S holds UTF-8 text. A character outside ASCII takes several consecutive
%   elements of S: keep them together, and order such characters by their
%   Unicode code point.
%
%   Examples:
%       anti_shuffle('Hi')              % returns 'Hi'
%       anti_shuffle('hello')           % returns 'ehllo'
%       anti_shuffle('Hello World!!!')  % returns 'Hello !!!Wdlor'

    error('not implemented');
end
