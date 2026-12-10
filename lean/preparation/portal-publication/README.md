# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bernáth’s conjecture on the consecutive-term ratio of OEIS A400645

## Original statement

    Does the recurrence below define at least one sequence, with every such sequence eventually positive and its consecutive-term ratio converging to
    $$
    \alpha=\sqrt{\frac{1+\sqrt{13}+\sqrt{2\sqrt{13}-2}}{4}}\,?
    $$
    The conjecture identifies $\alpha$ as the largest real root of $x^8-x^6-x^4-x^2+1=0$. In the convergence claim, for each real $\varepsilon>0$ there must be an integer $N\ge 4$ such that $a_n>0$ and $\left|a_{n+1}/a_n-\alpha\right|<\varepsilon$ for every integer $n\ge N$.

## Source or original work

    Bence Bernáth, The On-Line Encyclopedia of Integer Sequences, A400645 (2026). A400645, revision 21, the COMMENTS paragraph beginning “Numerical evidence suggests”. NAME gives the recurrence, OFFSET gives the initial index, and MATHEMATICA gives the four initial terms. CROSSREFS identifies the square of the proposed limit with A289917.

## Definitions and assumptions

    Take nonnegative integer terms with $a_1=a_2=a_3=0$ and $a_4=1$. For every integer $n\ge 4$, require
    $$
    s_n=a_n^2+a_{n-1}^2+a_{n-2}^2-a_{n-3}^2\ge 0,
    \qquad a_{n+1}=\operatorname{round}\bigl(\sqrt{s_n}\bigr).
    $$
    Compute $s_n$ in the integers and round the real square root to the nearest integer. The square root of a nonnegative integer cannot be a half-integer, so this specifies the rounding uniquely. The recurrence uses only positive indices.
