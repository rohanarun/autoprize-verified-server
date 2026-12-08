namespace Autoprize

def encodeFrame (f : Nat × List Nat) : List Nat :=
  f.1 :: f.2.length :: f.2

def encodeFrames (fs : List (Nat × List Nat)) : List Nat :=
  (fs.map encodeFrame).flatten

def decodeFrames : List Nat -> Option (List (Nat × List Nat))
  | [] => some []
  | [_] => none
  | ftype :: len :: rest =>
      if rest.length < len then none
      else
        match decodeFrames (rest.drop len) with
        | none => none
        | some tail => some ((ftype, rest.take len) :: tail)
termination_by bs => bs.length
decreasing_by
  simp_wf
  omega

def Statement : Prop :=
  ∀ fs : List (Nat × List Nat),
    decodeFrames (encodeFrames fs) = some fs

end Autoprize
