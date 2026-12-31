(** [strongest_extension class_name extensions] is given the name of a class
    and a list of extensions. The extensions are to be used to load additional
    classes to the class.

    The strength of an extension is [cap - sm], where [cap] is the number of
    uppercase letters in the extension's name and [sm] is the number of
    lowercase letters in the extension's name.

    Find the strongest extension and return a string in this format:
    ["ClassName.StrongestExtensionName"].

    If two or more extensions have the same strength, choose the one that comes
    first in the list. You may assume that [extensions] is not empty.

    For example, given ["Slices"] as the class and the extensions
    [["SErviNGSliCes"; "Cheese"; "StuFfed"]], the result is
    ["Slices.SErviNGSliCes"], since ["SErviNGSliCes"] is the strongest
    extension (its strength is [-1]).

    Example:
    {[
      strongest_extension "my_class" ["AA"; "Be"; "CC"] = "my_class.AA"
    ]} *)
let strongest_extension (class_name : string) (extensions : string list) : string =
  failwith "not implemented"
