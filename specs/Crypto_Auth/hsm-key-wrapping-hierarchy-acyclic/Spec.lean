namespace Autoprize

inductive KeyTier where
  | dek
  | kek
  | root
deriving DecidableEq

def tierRank : KeyTier → Nat
  | .dek => 1
  | .kek => 2
  | .root => 3

def canWrap (k1 k2 : KeyTier) : Prop :=
  tierRank k2 < tierRank k1

inductive WrapTrans : KeyTier → KeyTier → Prop where
  | single {a b} : canWrap a b → WrapTrans a b
  | trans {a b c} : canWrap a b → WrapTrans b c → WrapTrans a c

def Statement : Prop :=
  ∀ a b : KeyTier,
    ¬ WrapTrans a a ∧
    (WrapTrans a b → ¬ WrapTrans b a)

end Autoprize