(** [strength name] is the number of uppercase letters minus the number of
    lowercase letters in [name]. *)
let strength (name : string) : int =
  String.fold_left
    (fun acc ch ->
      match ch with
      | 'A' .. 'Z' -> acc + 1
      | 'a' .. 'z' -> acc - 1
      | _ -> acc)
    0 name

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
  match extensions with
  | [] -> invalid_arg "strongest_extension: empty list of extensions"
  | first :: rest ->
    let best, _ =
      List.fold_left
        (fun (best, best_strength) ext ->
          let s = strength ext in
          if s > best_strength then (ext, s) else (best, best_strength))
        (first, strength first)
        rest
    in
    class_name ^ "." ^ best
