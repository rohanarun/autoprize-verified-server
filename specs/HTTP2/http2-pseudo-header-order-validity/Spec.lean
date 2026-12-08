namespace Autoprize

inductive H2Field where
  | pseudo  (tag : Nat)
  | regular (name : Nat)
  deriving DecidableEq

def isPseudo : H2Field -> Bool
  | .pseudo _ => true
  | .regular _ => false

def validBlockAux (seenReg : Bool) (seenPseudo : List Nat) : List H2Field -> Bool
  | [] => true
  | .pseudo t :: rest =>
      if seenReg || seenPseudo.contains t then false
      else validBlockAux false (t :: seenPseudo) rest
  | .regular _ :: rest =>
      validBlockAux true seenPseudo rest

def validH2Block (fs : List H2Field) : Bool :=
  validBlockAux false [] fs

def Statement : Prop :=
  ∀ fs, validH2Block fs = true ->
    ∃ (ps rs : List Nat),
      fs = ps.map H2Field.pseudo ++ rs.map H2Field.regular ∧
      ps.Nodup

end Autoprize
