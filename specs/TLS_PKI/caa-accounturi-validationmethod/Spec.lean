namespace Autoprize

structure CAA8657 where
  caId : Nat
  accountUri : Option Nat
  allowedMethods : Option (List Nat)
  deriving DecidableEq, Repr

def caa8657Allows (rec8657 : CAA8657) (ca acct method : Nat) : Bool :=
  (rec8657.caId == ca) &&
  (match rec8657.accountUri with | none => true | some u => u == acct) &&
  (match rec8657.allowedMethods with | none => true | some ms => ms.contains method)

def Statement : Prop :=
  (∀ (ca acct method u : Nat) (r : CAA8657),
    caa8657Allows { r with accountUri := some u } ca acct method = true →
    caa8657Allows { r with accountUri := none } ca acct method = true ∧ acct = u) ∧
  (∀ (ca acct method : Nat) (ms : List Nat) (r : CAA8657),
    caa8657Allows { r with allowedMethods := some ms } ca acct method = true →
    caa8657Allows { r with allowedMethods := none } ca acct method = true ∧ ms.contains method = true)

end Autoprize
