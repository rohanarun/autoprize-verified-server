namespace Autoprize

inductive Instr where
  | push (v : Nat)
  | add
  | dup
  | drop
  deriving DecidableEq

def verifyInstr (h : Nat) : Instr -> Option Nat
  | .push _ => some (h + 1)
  | .add    => if h ≥ 2 then some (h - 1) else none
  | .dup    => if h ≥ 1 then some (h + 1) else none
  | .drop   => if h ≥ 1 then some (h - 1) else none

def verifyProg (h : Nat) : List Instr -> Option Nat
  | [] => some h
  | i :: rest =>
      match verifyInstr h i with
      | none => none
      | some h' => verifyProg h' rest

def execInstr (st : List Nat) : Instr -> Option (List Nat)
  | .push v => some (v :: st)
  | .add    => match st with | a :: b :: rest => some ((a + b) :: rest) | _ => none
  | .dup    => match st with | a :: rest => some (a :: a :: rest) | _ => none
  | .drop   => match st with | _ :: rest => some rest | _ => none

def execProg (st : List Nat) : List Instr -> Option (List Nat)
  | [] => some st
  | i :: rest =>
      match execInstr st i with
      | none => none
      | some st' => execProg st' rest

def Statement : Prop :=
  ∀ (prog : List Instr) (st : List Nat) (hOut : Nat),
    verifyProg st.length prog = some hOut ->
    ∃ st', execProg st prog = some st' ∧ st'.length = hOut

end Autoprize
