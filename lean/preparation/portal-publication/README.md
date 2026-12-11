# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Militaru’s Question Three on finite non-abelian simple groups as quandle automorphism groups

## Original statement

    For every finite non-abelian simple group $G$, does there exist a finite quandle $(X,\triangleleft)$ such that $\operatorname{Aut}(X,\triangleleft)\cong G$ as groups?

## Source or original work

    Gigel Militaru, Which groups are automorphism groups of racks? See Question Three in Section Four on page sixteen.

## Definitions and assumptions

    A group $G$ is non-abelian if $ab\ne ba$ for some $a,b\in G$. For such a group, simplicity means that every normal subgroup is either $\{1_G\}$ or $G$.
    
    A quandle is a set $X$ with a binary operation $\triangleleft$ for which $x\mapsto x\triangleleft y$ is bijective for every $y\in X$, and for all $x,y,z\in X$,
    $$
    (x\triangleleft y)\triangleleft z=(x\triangleleft z)\triangleleft(y\triangleleft z),
    \qquad x\triangleleft x=x.
    $$
    The group $\operatorname{Aut}(X,\triangleleft)$ consists of all bijections $f\colon X\to X$ satisfying $f(x\triangleleft y)=f(x)\triangleleft f(y)$ for every $x,y\in X$, with composition as the group operation.
