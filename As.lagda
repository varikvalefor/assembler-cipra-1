\begin{code}
open import Function
  using (
    _∘′_;
    _$_
  )
open import Data.Nat
  using (
    ℕ
  )
open import Data.List
  using (
    List
  )

Lerpinsle : Set
Lerpinsle = List ℕ

record Midju₁ {a} (A : Set a) : Set a where
  field
    tcita : Lerpinsle
    ins : A

Bin : Set
Bin = {!!}

tmj₁ : List Lerpinsle → List (Midju₁ Lerpinsle)
tmj₁ = {!!}

as : List Lerpinsle → Bin
as = {!!} ∘′ tmj₁
\end{code}
