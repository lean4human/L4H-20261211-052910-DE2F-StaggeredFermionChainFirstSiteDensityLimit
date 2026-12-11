# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    First-site density limit in the open staggered fermion chain

## Original statement

    For the open staggered fermion chain with staggering II defined below, fix any real coupling $y\ne 0$ and put $x=|y|$. Prove that the normalized ground-state occupation probability at the first site tends to the following value as the positive integer $n$ tends to infinity through chain lengths $N=3n$.
    
    $$
    \lim_{n\to\infty}\rho_n^{(1)}(y)=
    \begin{cases}
    \dfrac{1+12x^2+24x^4-(1+8x^2)^{3/2}}{32x^2}, & 0<x<1,\\[6pt]
    \dfrac{1-4x^2+8x^4-8x(x^2-1)^{3/2}}{16x^2}, & x\ge 1.
    \end{cases}
    $$
    
    At $x=1$ the value is $5/16$. The dependence on $|y|$ follows from a diagonal unitary in the occupation basis. Multiply each basis vector by $(-1)^m$, where $m$ counts its occupied sites of the forms $3p-2$ and $3p-1$. This conjugates $Q(y)$ to $Q(-y)$, preserves particle number, and commutes with the first-site occupation operator. At the exactly solvable point $y=0$, the polarized configuration described in the paper gives first-site density zero for every $n\ge 1$.

## Source or original work

    Matteo Beccaria and Christian Hagendorf, A staggered fermion chain with supersymmetry on open intervals, Journal of Physics A, volume 45, article 365201 (2012), DOI 10.1088/1751-8113/45/36/365201. Second arXiv version, 22 August 2012. Section Three, subsection Two, part Three, on printed and PDF page thirteen, Equation Seven and the unnumbered strong-coupling formula in the same subsection. The model and staggering are defined in Section Two, subsection One, on page three, especially Equation Two. The ground-state occupation density is defined in Section Three, subsection One, part Three, on page nine.

## Definitions and assumptions

    For each positive integer $n$, take an open chain with $N=3n$ sites labeled $1,\ldots,N$. Its complex Hilbert space has an orthonormal occupation basis indexed by binary configurations $s=(s_1,\ldots,s_N)$ with $s_j s_{j+1}=0$ for $1\le j<N$. Sites $0$ and $N+1$ are fixed empty. On a basis vector with site $j$ occupied, the annihilator $c_j$ deletes that particle with sign $(-1)^{\sum_{i<j}s_i}$. It gives zero when site $j$ is empty. The number operator $n_j=c_j^\dagger c_j$ acts diagonally by $s_j$. Set $P_j=1-n_j$ and $P_0=P_{N+1}=1$.
    
    Use the staggered couplings $(\lambda_{3p-2},\lambda_{3p-1},\lambda_{3p})=(y,y,1)$ for $1\le p\le n$. With $d_j=P_{j-1}c_jP_{j+1}$, the supercharge and Hamiltonian are
    $$
    Q(y)=\sum_{j=1}^N\lambda_j d_j,\qquad H(y)=Q(y)Q(y)^\dagger+Q(y)^\dagger Q(y),
    $$
    where the dagger denotes the Hilbert-space adjoint. For each $n\ge 1$ and $y\ne 0$, take any nonzero vector $\Psi_n(y)$ in the $n$-particle sector with $H(y)\Psi_n(y)=0$. The paper recalls that this ground-state space is one-dimensional. Define
    $$
    \rho_n^{(1)}(y)=
    \frac{\langle\Psi_n(y),n_1\Psi_n(y)\rangle}{\|\Psi_n(y)\|^2}.
    $$
