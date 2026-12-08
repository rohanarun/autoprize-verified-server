namespace Autoprize

def encodeChunks : List (List Nat) → List Nat
  | [] => [0]
  | c :: cs => c.length :: (c ++ encodeChunks cs)

def decodeChunks : Nat → List Nat → Option (List Nat)
  | 0, _ => none
  | _ + 1, [] => none
  | fuel + 1, len :: rest =>
    if len = 0 then
      if rest.isEmpty then some [] else none
    else if rest.length < len then
      none
    else
      match decodeChunks fuel (rest.drop len) with
      | none => none
      | some tail => some (rest.take len ++ tail)

def Statement : Prop :=
  ∀ (chunks : List (List Nat)),
    (∀ c, c ∈ chunks → c ≠ []) →
    decodeChunks (chunks.length + 1) (encodeChunks chunks) = some chunks.flatten

end Autoprize
