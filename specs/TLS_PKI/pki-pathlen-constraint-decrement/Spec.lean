namespace Autoprize

structure IntermCA where
  selfIssued : Bool
  pathLen : Option Nat
  deriving DecidableEq, Repr

def stepBudget (b : Nat) (ca : IntermCA) : Option Nat :=
  let afterDec :=
    if ca.selfIssued then some b
    else if b = 0 then none
    else some (b - 1)
  match afterDec with
  | none => none
  | some b' =>
    match ca.pathLen with
    | none => some b'
    | some k => some (Nat.min b' k)

def validateInterms : Nat → List IntermCA → Option Nat
  | b, [] => some b
  | b, ca :: rest =>
    match stepBudget b ca with
    | none => none
    | some b' => validateInterms b' rest

def nonSelfIssuedCount : List IntermCA → Nat
  | [] => 0
  | ca :: rest => (if ca.selfIssued then 0 else 1) + nonSelfIssuedCount rest

def Statement : Prop :=
  (∀ (b : Nat) (cas : List IntermCA) (rem : Nat),
    validateInterms b cas = some rem → nonSelfIssuedCount cas + rem <= b) ∧
  (∀ (b1 b2 : Nat) (cas : List IntermCA) (r1 : Nat),
    b1 <= b2 → validateInterms b1 cas = some r1 →
    ∃ r2, validateInterms b2 cas = some r2 ∧ r1 <= r2)

end Autoprize
