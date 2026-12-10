# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s recurrence conjecture for six-column trace-avoiding arrays (OEIS A185765)

## Original statement

    For $n\ge1$, let $a(n)$ be the number of $(n+1)\times6$ binary arrays in which every pair of horizontally or vertically adjacent contiguous $2\times2$ blocks has unequal traces. Prove that, with the counts viewed as integers, the following holds for every natural number $n>12$.
    
    $$
    \begin{aligned}
    a(n)={}&a(n-1)+30a(n-2)+24a(n-3)-95a(n-4)-15a(n-5)\\
           &+64a(n-6)-116a(n-7)+16a(n-8)+16a(n-9).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A185765 (2011). OEIS A185765, revision 9, sole FORMULA field beginning “Empirical: a(n)=a(n-1)+30*a(n-2)”. The NAME and OFFSET fields specify the count and its indexing.

## Definitions and assumptions

    The entries are in $\{0,1\}$. Rows and columns are labeled and distinct arrays are counted separately. Only contiguous $2\times2$ blocks inside the rectangle are used. Two such blocks are neighbors if their origins differ by one row or one column, with the other coordinate fixed. Each trace is the sum of the upper-left and lower-right entries as natural numbers.
