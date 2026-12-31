# Returns the number of uppercase letters minus the number of lowercase letters.
def extension_strength(name)
  name.scan(/[[:upper:]]/).size - name.scan(/[[:lower:]]/).size
end

# Finds the strongest extension of a class.
#
# You are given the name of a class (a string) and an array of extension
# names. The extensions are to be used to load additional classes to the
# class. The strength of an extension is defined as follows: let CAP be the
# number of uppercase letters in the extension's name, and let SM be the number
# of lowercase letters in the extension's name; the strength is the difference
# CAP - SM.
#
# Find the strongest extension and return a string in this format:
# ClassName.StrongestExtensionName.
#
# If two or more extensions have the same strength, choose the one that comes
# first in the array.
#
# For example, given "Slices" as the class and the extensions
# ["SErviNGSliCes", "Cheese", "StuFfed"], return "Slices.SErviNGSliCes", since
# "SErviNGSliCes" is the strongest extension (its strength is -1).
#
# @param class_name [String] the name of the class
# @param extensions [Array<String>] the names of the extensions
# @return [String] the class name and its strongest extension, joined by a dot
#
# @example
#   strongest_extension("my_class", ["AA", "Be", "CC"]) # => "my_class.AA"
def strongest_extension(class_name, extensions)
  best = extensions.map { |name| extension_strength(name) }.max
  strongest = extensions.find { |name| extension_strength(name) == best }
  "#{class_name}.#{strongest}"
end
