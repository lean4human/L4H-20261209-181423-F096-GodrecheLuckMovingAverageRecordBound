# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Godrèche–Luck upper bound for two-term moving-average record probabilities

## Original statement

    Let $Y_j=X_{j-1}+X_j$ for $j\ge 2$. The probability of a strict record at time $n\ge 3$ is
    $$
    Q_n=\Pr\bigl(Y_n>\max\{Y_2,\ldots,Y_{n-1}\}\bigr).
    $$
    Is it true that for every common law in the assumptions and every integer $n\ge 3$,
    $$
    Q_n\le \frac{3}{2n}\,?
    $$

## Source or original work

    Claude Godrèche and Jean-Marc Luck, “Records for the moving average of a time series”, arXiv:1907.07598v2 (6 November 2019), J. Stat. Mech. (2020) 023201, DOI 10.1088/1742-5468/ab5d08. arXiv:1907.07598v2, §6.6, p. 31, final paragraph after Eq. (6.33), “Finally, the data shown in figure 1 suggest that (6.33) provides an absolute upper bound for Qn.” The strict record event and n ≥ 3 appear on p. 30.

## Definitions and assumptions

    The $X_i$ are independent and identically distributed with a real probability law $\mu$ satisfying $\mu(({-\infty},0])=0$. The law has a nonnegative measurable Lebesgue density $f$. Thus $(X_1,\ldots,X_n)$ has law $\mu^{\otimes n}$. Records start at the first complete sum $Y_2$. Dividing each $Y_j$ by $2$ to form the moving average does not change the record event.
