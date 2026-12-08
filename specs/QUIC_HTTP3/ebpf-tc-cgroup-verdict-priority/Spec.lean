namespace Autoprize

inductive Verdict where
  | pass
  | redirect
  | drop
  deriving DecidableEq, Repr

def combineVerdict (a b : Verdict) : Verdict :=
  match a, b with
  | .drop, _ => .drop
  | _, .drop => .drop
  | .redirect, _ => .redirect
  | _, .redirect => .redirect
  | .pass, .pass => .pass

def evalChain : List Verdict → Verdict
  | [] => .pass
  | v :: vs => combineVerdict v (evalChain vs)

def Statement : Prop :=
  (∀ a b c : Verdict, combineVerdict (combineVerdict a b) c = combineVerdict a (combineVerdict b c)) ∧
  (∀ a : Verdict, combineVerdict a a = a) ∧
  (∀ vs : List Verdict, evalChain vs = .drop ↔ .drop ∈ vs)

end Autoprize