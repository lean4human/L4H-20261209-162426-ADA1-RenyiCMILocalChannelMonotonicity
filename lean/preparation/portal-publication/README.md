# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Seshadreesan–Berta–Wilde, Conjecture 1 on local-channel monotonicity of Rényi conditional quantum mutual information

## Original statement

    Let $\rho_{ABE}$ be a state of three finite-dimensional quantum systems and let $\mathcal M_{A\to A'}$ be any completely positive trace-preserving map. Set $\tau_{A'BE}=(\mathcal M_{A\to A'}\otimes \mathrm{id}_{BE})(\rho_{ABE})$.
    
    For $\alpha\in(0,1)\cup(1,2]$, use the Rényi conditional quantum mutual information from Eq. (3.18).
    $$
    I_\alpha(A;B\mid E)_\rho
    =\frac{\alpha}{\alpha-1}\log\operatorname{Tr}\!\left[
    \left(\rho_E^{(\alpha-1)/2}\,
    \operatorname{Tr}_A\!\left[\rho_{AE}^{(1-\alpha)/2}\rho_{ABE}^{\alpha}\rho_{AE}^{(1-\alpha)/2}\right]\,
    \rho_E^{(\alpha-1)/2}\right)^{1/\alpha}
    \right].
    $$
    Is it always true that
    $$
    I_\alpha(A';B\mid E)_\tau\le I_\alpha(A;B\mid E)_\rho\,?
    $$

## Source or original work

    Kaushik P. Seshadreesan, Mario Berta, and Mark M. Wilde, “Rényi squashed entanglement, discord, and relative entropy differences”, arXiv:1410.1443v3 (2015). J. Phys. A: Math. Theor. 48, 395303 (2015), DOI 10.1088/1751-8113/48/39/395303. §3, Conjecture 1, Eq. (3.21), printed and PDF p. 7. Eq. (3.18) defines the functional on the same page. Finite dimensions, states, support and channels are specified on pp. 4–5. The natural logarithm convention is on p. 6.

## Definitions and assumptions

    The input state $\rho_{ABE}$ is positive semidefinite with trace one. The systems $A$, $A'$, $B$, and $E$ have arbitrary finite dimensions. Write $\rho_{AE}=\operatorname{Tr}_B\rho_{ABE}$ and $\rho_E=\operatorname{Tr}_{AB}\rho_{ABE}$. Operators on proper subsystems are extended by the identity on the omitted factors. Use natural logarithms and take matrix powers spectrally on the support, assigning zero on the kernel. In particular, a negative power uses the generalized inverse on the support.
    
    In a finite Kraus representation, the channel is given by operators $K_j\colon\mathcal H_A\to\mathcal H_{A'}$ with $\sum_j K_j^\dagger K_j=I_A$. Its action on the joint state is
    $$
    \tau_{A'BE}=\sum_j(K_j\otimes I_B\otimes I_E)\,\rho_{ABE}\,(K_j\otimes I_B\otimes I_E)^\dagger.
    $$
