# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Daugherty et al., Counting and Constructing Latin Tableaux, Conjecture 6.3

## Original statement

    For every integer $k\ge 5$, let $\lambda$ have one row of each length from $k$ down to $4$, followed by two rows of length $3$. Thus $\lambda=(k,k-1,\ldots,4,3,3)$. Prove that 
    
    $$\operatorname{LT}(\lambda)=9\cdot 4^{k-3}.$$

## Source or original work

    Spencer Daugherty, Michaela Fahnestock, Shawn Huxtable, Michael Larson, Nourah Al Munayes, and Storey Peacock, Counting and Constructing Latin Tableaux, arXiv:2610.29291v1 (21 October 2026). §6, Conjecture 6.3, printed and PDF p. 12.

## Definitions and assumptions

    Write $\operatorname{LT}(\lambda)$ for the number of Latin tableaux of shape $\lambda$ and type $\lambda^\prime$. Such a tableau fills the fixed cells of the left-aligned Young diagram with integers. Each row and each column has distinct entries. For every positive integer $s$, the symbol $s$ occurs exactly $\lambda^\prime_s=\#\{i:\lambda_i\ge s\}$ times. The multiplicity is zero for every nonpositive integer. Equivalently, row $i$ contains exactly $1,\ldots,\lambda_i$ and each column has distinct entries. Fillings are distinguished by their entries at the fixed cell positions, including those in the two rows of length $3$.
