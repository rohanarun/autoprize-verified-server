namespace Autoprize

def PTls13EmptyAppRec1Chunk (rem : Nat) : Nat := min rem 1024

def Statement : Prop :=
  ∀ rem : Nat, PTls13EmptyAppRec1Chunk rem + (rem - PTls13EmptyAppRec1Chunk rem) = rem

end Autoprize
