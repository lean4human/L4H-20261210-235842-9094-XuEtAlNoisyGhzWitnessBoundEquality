# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the optimized GHZ witness bound attain the geometric measure?

## Original statement

    Define the optimized witness estimate from the real expectation $w_{n,d}(p)=\operatorname{Re}\operatorname{Tr}(\rho_{n,d}(p)W_{n,d})$ by
    $$
    \epsilon_o^{n,d}(p)=\sup_{r\in\mathbb R}\bigl\{r\,w_{n,d}(p)-\widehat E_G(rW_{n,d})\bigr\},
    \qquad
    \widehat E_G(rW_{n,d})=
    \sup_{\|\psi\|=1,\ \phi\in\mathcal B_{n,d}}
    \bigl\{\langle\psi,(rW_{n,d}+|\phi\rangle\langle\phi|)\psi\rangle-1\bigr\}.
    $$
    Does the equality
    $$
    \epsilon_o^{n,d}(p)=E_G(\rho_{n,d}(p))
    $$
    hold for every pair of integers $n,d\ge 3$ and every real $p\in[0,1]$?

## Source or original work

    Xu et al., A generic framework for genuine multipartite entanglement detection, arXiv:2211.05563v1 (10 November 2022), Section 4.2, last paragraph on page 12.

## Definitions and assumptions

    Work in $H_{n,d}=(\mathbb C^d)^{\otimes n}$ with its standard computational basis. Set
    $$
    |G_{n,d}\rangle=\frac{1}{\sqrt d}\sum_{j=0}^{d-1}|j\rangle^{\otimes n},
    \qquad
    \rho_{n,d}(p)=\frac{p}{d^n}I+(1-p)|G_{n,d}\rangle\langle G_{n,d}|.
    $$
    Let $P_{n,d}$ be the orthogonal projector onto the span of the computational basis words that use at most two distinct symbols, including the words with a single symbol. Set $W_{n,d}=P_{n,d}/d-|G_{n,d}\rangle\langle G_{n,d}|$.
    
    Let $\mathcal B_{n,d}$ be the set of unit vectors in $H_{n,d}$ that are tensor products across some bipartition with both parts nonempty. For a unit vector $\psi$, set
    $$
    E_G(\psi)=1-\sup_{\phi\in\mathcal B_{n,d}}|\langle\phi,\psi\rangle|^2.
    $$
    For a density matrix $\rho$, define its geometric measure of genuine multipartite entanglement by the convex roof
    $$
    E_G(\rho)=\inf\left\{\sum_{i=1}^k a_i E_G(\psi_i)\ \middle|\
    \begin{array}{l}
    k\ge 1,\quad a_i\ge 0,\quad \sum_{i=1}^k a_i=1,\\
    \psi_i\in H_{n,d},\quad \|\psi_i\|=1,\quad
    \rho=\sum_{i=1}^k a_i|\psi_i\rangle\langle\psi_i|
    \end{array}\right\}.
    $$
    The infimum allows every finite ensemble satisfying these conditions.
