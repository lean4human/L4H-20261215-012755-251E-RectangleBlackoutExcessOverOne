# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can the rectangle blackout excess exceed one?

## Original statement

    Can the maximum size $B(n,m)$ of a valid blackout on an $n\times m$ point grid exceed $n+m-1$ by more than $1$ for any integers $n,m$ with $\min(n,m)\ge 4$? Equivalently, do there exist such $n,m$ and a valid set $S$ with $|S|>n+m$? The paper preregistered $B(5,8)=13$ and $B(6,7)=13$ as predictions for its next tests.

## Source or original work

    Arjun Pemmasani, Blackouts Preserving Rectangle Identifiability on Grid Points, preliminary note, fixed Git revision b9567e4dc1c7cf1e5034569571a9479b1b83dc57. Section 8, second question in the final paragraph, lines 281–282. Context at lines 269–283 and definitions in Section 2, lines 80–92.

## Definitions and assumptions

    The grid has $n$ rows and $m$ columns. Its points are $(i,j)$ with $1\le i\le m$ and $1\le j\le n$. Each rectangle is determined by its unordered set $C(R)$ of four grid corners. The rectangle class includes squares and tilted rectangles and excludes zero-area configurations. Choose a set $S$ of grid points to black out before a rectangle is chosen. It is valid when the map $R\mapsto C(R)\setminus S$ is injective on all rectangles. The empty set is an allowed value of this map. The maximum $B(n,m)$ ranges over all valid $S$ and exists because the grid is finite and the empty blackout is valid. The dimension range $\min(n,m)\ge4$ follows the paragraph immediately preceding the question and includes $4\times4$ and $4\times5$.
