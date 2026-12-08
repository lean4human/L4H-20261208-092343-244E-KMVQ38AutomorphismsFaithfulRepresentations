import Mathlib.Algebra.Algebra.Hom
import Mathlib.LinearAlgebra.Basis.Defs
import Mathlib.LinearAlgebra.FiniteDimensional.Defs

/-- A commutative bilinear product admitting a natural basis. -/
def KMVQuestion38.IsEvolutionAlgebra {K V : Type} [Field K] [AddCommGroup V] [Module K V]
    (mul : V →ₗ[K] V →ₗ[K] V) : Prop :=
  (∀ x y, mul x y = mul y x) ∧
    ∃ (ι : Type) (b : Module.Basis ι K V), ∀ i j, i ≠ j → mul (b i) (b j) = 0

/-- The span of all pairwise products. -/
def KMVQuestion38.square {K V : Type} [Field K] [AddCommGroup V] [Module K V]
    (mul : V →ₗ[K] V →ₗ[K] V) : Submodule K V :=
  Submodule.span K {z | ∃ x y, mul x y = z}

/-- The ordinary automorphism group over the base field is trivial. -/
def KMVQuestion38.TrivialAut {K V : Type} [Field K] [AddCommGroup V] [Module K V]
    (mul : V →ₗ[K] V →ₗ[K] V) : Prop :=
  ∀ g : V ≃ₗ[K] V, (∀ x y, g (mul x y) = mul (g x) (g y)) →
    g = LinearEquiv.refl K V

/-- The product used to evaluate the representation in an algebra with involution. -/
def KMVQuestion38.pProduct {K : Type} {B : Type*} [Field K] [NonUnitalCommRing B] [Module K B]
    (p : Fin 4 → K) (star : B →ₙₐ[K] B) (x y : B) : B :=
  p 0 • (x * y) + p 1 • (x * star y) + p 2 • (star x * y) + p 3 • (star x * star y)

/-- Every commutative associative target, coefficient tuple, and involution is quantified. -/
def KMVQuestion38.NoFaithfulRepresentation.{w} {K V : Type}
    [Field K] [AddCommGroup V] [Module K V] (mul : V →ₗ[K] V →ₗ[K] V) : Prop :=
  ∀ (B : Type w) [NonUnitalCommRing B] [Module K B]
    [IsScalarTower K B B] [SMulCommClass K B B]
    (p : Fin 4 → K) (star : B →ₙₐ[K] B), Function.Involutive star →
    ∀ ρ : V →ₗ[K] B, Function.Injective ρ →
      (∀ x y, ρ (mul x y) = KMVQuestion38.pProduct p star (ρ x) (ρ y)) → False

/-- Question 38, second interrogative, arXiv:2610.22248v1, §2.2.5, p. 25. -/
def wishpool_target_prop : Prop :=
  ∀ (K V : Type) [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    (mul : V →ₗ[K] V →ₗ[K] V),
    KMVQuestion38.IsEvolutionAlgebra mul → KMVQuestion38.square mul = ⊤ →
    (KMVQuestion38.TrivialAut mul ↔ KMVQuestion38.NoFaithfulRepresentation.{0} mul)
