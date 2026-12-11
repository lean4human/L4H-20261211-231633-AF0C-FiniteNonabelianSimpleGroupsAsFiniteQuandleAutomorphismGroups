import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (G : Type) [Group G] [Finite G],
    (∃ a b : G, a * b ≠ b * a) →
    (∀ N : Subgroup G, N.Normal → N = ⊥ ∨ N = ⊤) →
    ∃ (X : Type) (q : Quandle X), Finite X ∧
      (let op (x y : X) := @Shelf.act X q.toRack.toShelf y x
       let automorphisms : Subgroup (Equiv.Perm X) :=
         { carrier := { f | ∀ x y, f (op x y) = op (f x) (f y) }
           one_mem' := fun _ _ => rfl
           mul_mem' {f g} hf hg := fun x y => by
             change f (g (op x y)) = op (f (g x)) (f (g y))
             rw [show g (op x y) = op (g x) (g y) from hg x y,
               show f (op (g x) (g y)) = _ from hf (g x) (g y)]
           inv_mem' {f} hf := fun x y => f.injective <| by
             change f (f.symm (op x y)) = f (op (f.symm x) (f.symm y))
             rw [show f (op (f.symm x) (f.symm y)) = _ from hf (f.symm x) (f.symm y),
               f.apply_symm_apply, f.apply_symm_apply, f.apply_symm_apply] }
       Nonempty (G ≃* automorphisms))
