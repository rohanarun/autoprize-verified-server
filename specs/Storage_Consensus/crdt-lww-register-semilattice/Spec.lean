namespace Autoprize

structure LWWReg where
  val : Nat
  ts : Nat
  rid : Nat
  deriving DecidableEq

def lwwLt (a b : LWWReg) : Bool :=
  (a.ts < b.ts) || (a.ts == b.ts && a.rid < b.rid)

def mergeLWW (a b : LWWReg) : LWWReg :=
  if lwwLt a b then b else a

def ConsistentVal (a b : LWWReg) : Prop :=
  a.ts = b.ts → a.rid = b.rid → a.val = b.val

def Statement : Prop :=
  (∀ a, mergeLWW a a = a) ∧
  (∀ a b, ConsistentVal a b → mergeLWW a b = mergeLWW b a) ∧
  (∀ a b c,
    ConsistentVal a b → ConsistentVal b c → ConsistentVal a c →
    mergeLWW (mergeLWW a b) c = mergeLWW a (mergeLWW b c))

end Autoprize