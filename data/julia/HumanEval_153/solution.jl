"""
    strongest_extension(class_name, extensions) -> String

Given the name of a class and a vector of extension names, find the strongest
extension and return a string in the format `"ClassName.StrongestExtensionName"`.

The extensions are to be used to load additional classes to the class. The
strength of an extension is `CAP - SM`, where `CAP` is the number of uppercase
letters in the extension's name and `SM` is the number of lowercase letters in
the extension's name.

If two or more extensions have the same strength, choose the one that comes
first in the vector. The vector `extensions` is not empty.

For example, given the class `"Slices"` and the extensions
`["SErviNGSliCes", "Cheese", "StuFfed"]`, the result is
`"Slices.SErviNGSliCes"`, since `"SErviNGSliCes"` is the strongest extension
(its strength is -1).

# Examples
```jldoctest
julia> strongest_extension("my_class", ["AA", "Be", "CC"])
"my_class.AA"
```
"""
function strongest_extension(class_name::AbstractString, extensions::AbstractVector{<:AbstractString})::String
    # argmax returns the first index among equal maxima.
    strengths = [extension_strength(name) for name in extensions]
    return string(class_name, ".", extensions[argmax(strengths)])
end

extension_strength(name::AbstractString) = count(isuppercase, name) - count(islowercase, name)
