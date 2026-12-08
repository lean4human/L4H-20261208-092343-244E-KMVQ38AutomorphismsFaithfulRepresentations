# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kaygorodov–Martín González–Viruel Question 38 (second part) on automorphisms and faithful associative commutative representations

## Original statement

    For every field $K$ and every finite-dimensional perfect evolution $K$-algebra $A$, is $\operatorname{Aut}_K(A)=\{1\}$ equivalent to the nonexistence of a faithful associative commutative representation of $A$?
    
    Here $\operatorname{Aut}_K(A)$ is the group of all $K$-linear multiplicative bijections $A\to A$. A faithful associative commutative representation consists of a commutative associative $K$-algebra $B$ with a $K$-linear multiplicative involution $b\mapsto b^*$, a tuple $\lambda=(\lambda_0,\lambda_1,\lambda_2,\lambda_3)\in K^4$, and an injective $K$-linear map $\rho\colon A\to B$ satisfying
    
    $$
    \rho(xy)=p_\lambda\bigl(\rho(x),\rho(y)\bigr)\qquad\text{for all ordered pairs }(x,y)\in A\times A,
    $$
    
    The product in the representation law is
    
    $$
    p_\lambda(u,v)=\lambda_0 uv+\lambda_1 uv^*+\lambda_2 u^*v+\lambda_3 u^*v^*.
    $$
    
    The coefficients may be chosen independently. Nonexistence excludes an injective representation for every $B$, every involution and every coefficient tuple.

## Source or original work

    Ivan Kaygorodov, Cándido Martín González, Antonio Viruel, Evolution algebras: a survey of results and a list of open problems, arXiv:2610.22248v1 (2026), §2.2.5, Question 38 (Hopf algebras and representations), p. 25, second interrogative. The authors cite [8] for dimension two. The finite-dimensional convention and ordinary automorphism group are in §1.1.

## Definitions and assumptions

    The field $K$ has arbitrary characteristic. The product on $A$ is bilinear and commutative. An evolution algebra admits a natural basis $(e_i)$ with $e_i e_j=0$ when $i\ne j$. Perfection means $A^2=\operatorname{span}_K\{xy\mid x,y\in A\}=A$. The source dimension is finite and can be arbitrary.
    
    The target $B$ can be nonunital, nonreduced or infinite-dimensional. Its involution satisfies $(b^*)^*=b$ and $(uv)^*=u^*v^*$ and can be the identity. The law applies in both orders even when $\lambda_1\ne\lambda_2$. The Lean target uses $\mathrm{Type}\,0$ for the field, the source and representation targets, as in the cited formal statement.
