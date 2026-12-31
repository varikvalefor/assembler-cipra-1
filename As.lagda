\begin{code}
open import Function
  using (
    _∘′_;
    _$_
  )
  renaming (
    _|>_ to _▹_
  )
open import Data.Nat
  using (
    ℕ
  )
open import Data.Fin
  using (
  )
  renaming (
    Fin to 𝔽
  )
open import Data.Sum
  as ⊎
  using (
    _⊎_
  )
open import Data.Bool
  using (
  )
  renaming (
    if_then_else_ to if
  )
open import Data.List
  as 𝕃
  using (
    List
  )
open import Data.Maybe
  using (
    Maybe
  )
open import Data.String
  using (
    String
  )
open import Data.Product
  using (
    Σ
  )
open import Category.Monad
  using (
    RawMonad
  )
open import Data.Sum.Categorical.Left
  as ⊎CL
  using (
  )
\end{code}

\begin{code}
inj₁s : ∀ {a b} → {A : Set a} → {B : Set b}
      → List $ A ⊎ B
      → List A
inj₁s 𝕃.[] = 𝕃.[]
inj₁s (⊎.inj₁ x 𝕃.∷ xs) = x 𝕃.∷ inj₁s xs
inj₁s (⊎.inj₂ x 𝕃.∷ xs) = inj₁s xs

inj₂s : ∀ {a b} → {A : Set a} → {B : Set b}
      → List $ A ⊎ B
      → List B
inj₂s 𝕃.[] = 𝕃.[]
inj₂s (⊎.inj₁ x 𝕃.∷ xs) = inj₂s xs
inj₂s (⊎.inj₂ x 𝕃.∷ xs) = x 𝕃.∷ inj₂s xs
\end{code}

\begin{code}
Lerpinsle : Set
Lerpinsle = List ℕ
\end{code}

\begin{code}
Err : Set
Err = List String
\end{code}

\begin{code}
Opcode : Set
Opcode = Σ ℕ 𝔽
\end{code}

\begin{code}
Bin : Set
Bin = {!!}
\end{code}

\begin{code}
record Arch : Set where
  field
    decode : Lerpinsle → Err ⊎ List Opcode
\end{code}

\begin{code}
record Midju₁ {a} (r : Arch) (A : Set a) : Set a where
  field
    tcita : Maybe Lerpinsle
    ins : A
    idx : ℕ
\end{code}

\begin{code}
tmj₁ : (r : Arch) → List Lerpinsle → Err ⊎ List (Midju₁ r Lerpinsle)
tmj₁ = {!!}
\end{code}

\begin{code}
module tmjLB (r : Arch) where
  summ : let X = Err ⊎ List (Midju₁ r Opcode) in
         List X → X
  summ x = if (𝕃.null $ inj₁s x) ops errs
    where
    ops = ⊎.inj₂ $ 𝕃.concat $ inj₂s x
    errs = ⊎.inj₁ $ 𝕃.concat $ inj₁s x

  decode : Midju₁ r Lerpinsle → Err ⊎ List (Midju₁ r Opcode)
  decode x = Arch.decode r (Midju₁.ins x) >>= ⊎.inj₂ ∘′ tcitygau
    where
    idx = Midju₁.idx x
    tcitygau : List Opcode → List $ Midju₁ r Opcode
    tcitygau 𝕃.[] = 𝕃.[]
    tcitygau (z 𝕃.∷ zs) = z' 𝕃.∷ 𝕃.map f zs
      where
      f = λ z → record {tcita = Maybe.nothing; ins = z; idx = idx}
      z' = record {tcita = tcita; ins = z; idx = idx}
        where
        tcita = Midju₁.tcita x
    open RawMonad (⊎CL.monad _ _)
    

  main : List (Midju₁ r Lerpinsle) → Err ⊎ List (Midju₁ r Opcode)
  main = summ ∘′ 𝕃.map decode
  -- ^ TODO: .i xu la'oi .map. banzuka fi tu'a la'o zoi. c.j .zoi.

tmjLB = tmjLB.main
\end{code}

\begin{code}
as : Arch → List Lerpinsle → Err ⊎ Bin
as r = {!!} ∘′ tmjLB r <=< tmj₁ r
  where
  open RawMonad (⊎CL.monad _ _)
\end{code}
