# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Refutation of Ostrovskii–Shcherbakov Conjecture 6.2

## Original statement

    For all integers $0 \le k < n \le t$ and every self-conjugate grid $z_{1:n} \in \mathbb{D}^n$, prove that $|Q_{t,n,k}(z_{1:n}+1_n)| \le 1$. If additionally $\operatorname{Re}(z_{1:n}) \in \mathbb{R}^n_+$, prove $|s_{(t-n\mid n-k-1)}(z_{1:n})| \le \binom{t}{n}|e_{n-k}(z_{1:n})|$.

## Source or original work

    Dmitrii M. Ostrovskii and Pavel S. Shcherbakov, “Amplitude maximization in stable systems, Schur positivity, and some conjectures on polynomial interpolation,” arXiv:2508.13554v2 [math.CV], 20 August 2025, Conjecture 6.2.

## Definitions and assumptions

    A grid is self-conjugate when every nonreal entry has its conjugate among the entries and every real value has even multiplicity. The grid lies in the closed unit polydisc $\mathbb{D}^n$. Here $Q_{t,n,k}$ is the alternating Schur-hook ratio in Corollary 6.1, $s_{(a\mid b)}$ is the Schur polynomial of hook shape $(a+1,1^b)$, and $e_d$ is the elementary symmetric polynomial. The second inequality has the additional coordinatewise premise $\operatorname{Re}(z_{1:n}) \in \mathbb{R}^n_+$. The Lean target follows the fixed declaration and uses Mathlib’s total complex division for Q, including when its denominator is zero.
