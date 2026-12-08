namespace Autoprize

structure CAState where
  nextSerial : Nat
  issued : List Nat
  deriving DecidableEq, Repr

def issueOne (st : CAState) (delta : Nat) : CAState :=
  { nextSerial := st.nextSerial + delta + 1
  , issued := st.nextSerial :: st.issued }

def issueAll (st : CAState) (deltas : List Nat) : CAState :=
  deltas.foldl issueOne st

def noDup : List Nat → Prop
  | [] => True
  | x :: xs => x ∉ xs ∧ noDup xs

def Statement : Prop :=
  ∀ (init : Nat) (deltas : List Nat),
    let st := issueAll { nextSerial := init, issued := [] } deltas
    (∀ s, s ∈ st.issued → s < st.nextSerial) ∧ noDup st.issued

end Autoprize
