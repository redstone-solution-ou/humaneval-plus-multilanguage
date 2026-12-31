function result = Strongest_Extension(class_name, extensions)
%STRONGEST_EXTENSION Find the strongest extension of a class.
%   result = Strongest_Extension(class_name, extensions) takes the name of a
%   class (a char row vector) and a list of extensions (a row cell array of
%   char row vectors). The extensions are to be used to load additional
%   classes to the class. The strength of an extension is as follows: let CAP
%   be the number of uppercase letters in the extension's name, and let SM be
%   the number of lowercase letters in the extension's name; the strength is
%   given by the difference CAP - SM.
%
%   Find the strongest extension and return a char row vector in this format:
%   ClassName.StrongestExtensionName
%
%   If two or more extensions have the same strength, choose the one that
%   comes first in the list.
%
%   For example, given 'Slices' as the class and the extensions
%   {'SErviNGSliCes', 'Cheese', 'StuFfed'}, return 'Slices.SErviNGSliCes',
%   since 'SErviNGSliCes' is the strongest extension (its strength is -1).
%
%   Example:
%       Strongest_Extension('my_class', {'AA', 'Be', 'CC'})
%       % returns 'my_class.AA'
    strengths = cellfun(@extension_strength, extensions);
    [~, best] = max(strengths);  % max returns the first index on ties
    result = [class_name, '.', extensions{best}];
end

function s = extension_strength(name)
    cap = sum(name >= 'A' & name <= 'Z');
    sm = sum(name >= 'a' & name <= 'z');
    s = cap - sm;
end
