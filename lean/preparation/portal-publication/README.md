# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Xu–Imai–Gühne’s simultaneous unboundedness question for tripartite negativity

## Original statement

    Fix $N$, the tripartite negativity in Eq. (4). Can the unavoidable entanglement loss under classicalization and the extra loss from discarding the measurement record both be arbitrarily large when the measured system $C$ is a single qubit?
    
    More precisely, for every real $M$, must there exist finite-dimensional systems $A,B$ and a single density matrix $\rho_{ABC}$ on $A\otimes B\otimes\mathbb C^2$ such that
    $$
    \Delta_N(\rho_{ABC})>M
    \qquad\text{and}\qquad
    \widetilde{\Delta}_N(\rho_{ABC})-\Delta_N(\rho_{ABC})>M\,?
    $$
    The local dimensions of $A$ and $B$ may depend on $M$. An affirmative answer for this fixed $N$ answers the authors' existential question over entanglement measures.

## Source or original work

    Zhen-Peng Xu, Satoya Imai, and Otfried Gühne, Fate of multiparticle entanglement when one particle becomes classical, arXiv:2206.12834v2 (2023), Phys. Rev. A 107, L040401, DOI 10.1103/PhysRevA.107.L040401. arXiv:2206.12834v2, p. 5, §V.B, final paragraph beginning “Inspired by those two examples”. The operations and the two losses are defined in Eqs. (1), (2) and (9), with tripartite negativity in Eq. (4).

## Definitions and assumptions

    A density matrix is positive semidefinite and has trace one. For any tripartite density matrix $\omega$ on $A,B,X$, define
    $$
    N(\omega)=\sum_{Y\in\{A,B,X\}}\frac{\|\omega^{T_Y}\|_1-1}{2},
    $$
    where $T_Y$ is partial transpose on $Y$ and $\|H\|_1=\operatorname{tr}\sqrt{H^\dagger H}$. This takes the standard positive sign of negativity used by the paper's examples.
    
    A classicalization consists of a finite POVM $(m_i)$ on $C$ and a density matrix $\tau_i$ for each outcome on a common finite-dimensional register $R$. Thus $m_i\succeq0$ and $\sum_i m_i=I_C$. The output is
    $$
    \Phi_C(\rho_{ABC})=\sum_i\operatorname{tr}_C\!\bigl(\rho_{ABC}(I_{AB}\otimes m_i)\bigr)\otimes\tau_i.
    $$
    Use the unnormalized branches, including outcomes of probability zero. Define
    $$
    \begin{aligned}
    \Delta_N(\rho_{ABC})&=\inf_{\Phi_C}\bigl(N(\rho_{ABC})-N(\Phi_C(\rho_{ABC}))\bigr),\\
    \widetilde{\Delta}_N(\rho_{ABC})&=N(\rho_{ABC})-N(\rho_{AB}\otimes|0\rangle\langle0|),
    \qquad \rho_{AB}=\operatorname{tr}_C(\rho_{ABC}).
    \end{aligned}
    $$
    The infimum ranges over every finite outcome count and every finite register dimension. The fixed replacement $|0\rangle\langle0|$ is a qubit state. The infimum is attained on the family in the cited resolution, agreeing there with the minimum in Eq. (2).
