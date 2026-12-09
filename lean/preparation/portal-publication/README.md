# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hiai’s α-z-Rényi divergence monotonicity question on positive-slope affine lines with support inclusion

## Original statement

    Let $\rho$ and $\sigma$ be positive semidefinite complex matrices of the same size, with $\rho\ne 0$ and $\ker\sigma\subseteq\ker\rho$. For $\alpha>0$ and $z>0$, use Hiai’s finite α-z-Rényi divergence given by
    
    $$
    \begin{aligned}
    X_{\alpha,z}&=\rho^{\alpha/(2z)}\sigma^{(1-\alpha)/(2z)},\\
    Q_{\alpha,z}(\rho\Vert\sigma)&=\operatorname{Tr}\!\left[(X_{\alpha,z}^*X_{\alpha,z})^z\right],\\
    D_{\alpha,z}(\rho\Vert\sigma)&=\frac{\log\!\bigl(Q_{\alpha,z}(\rho\Vert\sigma)/\operatorname{Tr}\rho\bigr)}{\alpha-1}
    \qquad(\alpha\ne 1),\\
    D_{1,z}(\rho\Vert\sigma)&=\frac{\operatorname{Tr}\bigl(\rho(\log\rho-\log\sigma)\bigr)}{\operatorname{Tr}\rho}.
    \end{aligned}
    $$
    
    For every such pair in every finite dimension, every $\kappa>0$ and $z_0\ge 0$, and every $0<\alpha\le\beta$, does the following inequality hold along $z(t)=\kappa t+z_0$?
    
    $$
    D_{\alpha,z(\alpha)}(\rho\Vert\sigma)\le D_{\beta,z(\beta)}(\rho\Vert\sigma)
    $$

## Source or original work

    Fumio Hiai, Log-majorization and matrix norm inequalities with application to quantum information, arXiv:2402.16067v3 (16 May 2024), DOI 10.1007/s44146-024-00142-w. §3, Remark 3.2, pp. 6–7. The affine-line question starts on p. 7. Definitions on p. 5 and fixed-z monotonicity in Theorem 3.1(ii) on p. 6.

## Definitions and assumptions

    Support inclusion $s(\rho)\le s(\sigma)$ is equivalent to $\ker\sigma\subseteq\ker\rho$. Negative matrix powers invert on the support and vanish on the kernel. In the Umegaki formula, each logarithm is evaluated on the positive spectrum and extended by zero on the kernel. The line is positive at every order $t>0$. The comparison includes $1$ and pairs that lie on opposite sides of $1$.
