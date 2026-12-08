namespace Autoprize

inductive HpackItem where
  | sizeUpdate (sz : Nat)
  | headerField
  deriving DecidableEq, Repr

def validBlockAux (maxAllowed : Nat) : Bool → List HpackItem → Bool
  | _, [] => true
  | false, HpackItem.sizeUpdate sz :: rest =>
    decide (sz <= maxAllowed) && validBlockAux maxAllowed false rest
  | false, HpackItem.headerField :: rest =>
    validBlockAux maxAllowed true rest
  | true, HpackItem.sizeUpdate _ :: _ => false
  | true, HpackItem.headerField :: rest =>
    validBlockAux maxAllowed true rest

def validHpackBlock (maxAllowed : Nat) (items : List HpackItem) : Bool :=
  validBlockAux maxAllowed false items

def Statement : Prop :=
  (∀ (m sz : Nat) (pre suf : List HpackItem),
    validHpackBlock m (pre ++ HpackItem.headerField :: HpackItem.sizeUpdate sz :: suf) = false) ∧
  (∀ (m sz : Nat) (items : List HpackItem),
    validHpackBlock m items = true → HpackItem.sizeUpdate sz ∈ items → sz <= m)

end Autoprize
