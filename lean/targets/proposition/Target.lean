import Mathlib

def wishpool_target_prop : Prop :=
  let omega := Ordinal.omega0.{0}
  let domain : Type := (Ordinal.omega (omega + 1)).ToType
  let imageBound := Cardinal.aleph omega
  let fullSize := Cardinal.aleph (omega + 1)
  (∀ i : Ordinal.{0},
    (2 : Cardinal.{0}) ^ Cardinal.aleph i = Cardinal.aleph (Order.succ i)) →
  ∀ f : domain → Set domain,
    (∀ a : domain, a ∉ f a) →
    (∀ a : domain, Cardinal.mk ↥(f a) ≤ imageBound) →
    (∀ a b : domain, a ≠ b → Cardinal.mk ↥(f a ∩ f b) < imageBound) →
    ∃ Y : Set domain, Cardinal.mk ↥Y = fullSize ∧
      ∀ a ∈ Y, ∀ b ∈ Y, a ≠ b → b ∉ f a
