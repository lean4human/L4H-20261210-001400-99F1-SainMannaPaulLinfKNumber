# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Koldobsky sets of extreme points and the K-number of real sup-norm spaces (Sain–Manna–Paul)

## Original statement

    For each integer $n\ge 2$, show that a subset $A$ of the extreme points of the closed unit ball of $\ell_\infty^n$ is a K-set if and only if $\operatorname{span}_{\mathbb{R}} A=\mathbb{R}^n$. In particular, the inclusion-minimal K-sets consisting of extreme points are exactly the bases consisting of such points. Determine the K-number by proving that $\kappa(\ell_\infty^n)=n$. Show that an $n$-element K-set exists and that every finite K-set has at least $n$ elements.

## Source or original work

    Debmalya Sain, Jayanta Manna and Kallol Paul, On local preservation of orthogonality and its application to isometries, arXiv:2407.08900v1, 12 July 2024. §2, Section-II, p. 17, closing Open Question. This target takes the K-number subquestion and the extreme-point case of the classification subquestion in real dimensions n ≥ 2.

## Definitions and assumptions

    Let $X=\ell_\infty^n=(\mathbb{R}^n,\|\cdot\|_\infty)$, where $\|x\|_\infty=\max_{1\le i\le n}|x_i|$, and let $S_X$ be its unit sphere. Write $x\perp_B y$ if $\|x\|_\infty\le\|x+t y\|_\infty$ for all $t\in\mathbb{R}$. A Koldobsky set, or K-set, is a subset $A\subseteq S_X$ such that every linear $T:X\to X$ satisfying $x\perp_B y\Rightarrow Tx\perp_B Ty$ for all $x\in A$ and $y\in X$ is a scalar multiple of an isometry. For each such $T$, being a scalar multiple of an isometry is equivalent to having a real $c\ge 0$ with $\|Ty\|_\infty=c\|y\|_\infty$ for all $y\in X$. A minimal K-set is minimal under inclusion. The K-number is the least cardinality of a K-set when a finite one exists.
