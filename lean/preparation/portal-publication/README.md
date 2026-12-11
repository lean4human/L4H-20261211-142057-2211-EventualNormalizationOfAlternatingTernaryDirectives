# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Eventual Normalization of Alternating Ternary Directives

## Original statement

    Let $A=\{0,1,2\}$, let $R$ be reversal on $A^*$, and let $E_i$ reverse the word and exchange the two letters of $A\setminus\{i\}$ while fixing $i$. Let $G=\{R,E_0,E_1,E_2\}$.
    
    Take any letters $a,b\in A$ and any $\vartheta\in\{E_0,E_1,E_2\}$ with $\vartheta(a)=b$, allowing $a=b$. Take any finite directive prefixes $v$ over $A$ and $\sigma$ over $G$ with $|v|=|\sigma|$. Use the directive bi-sequence from Corollary Nine in the form
    $$
    (\Delta,\Theta)=\bigl(v(ab)^\omega,\ \sigma(R\vartheta)^\omega\bigr).
    $$
    Write $u$ for its generated word and $(w_n)_{n\geq 0}$ for its closure stages. Is this same directive eventually normalized? That is, does there exist a stage $N\geq 0$ such that for every finite prefix $p$ of $u$, if $|p|>|w_N|$ and $\eta(p)=p$ for some $\eta\in G$, then $p=w_n$ for some $n>N$?

## Source or original work

    Josef Florian and Ľubomíra Dvořáková, On periodicity of generalized pseudostandard words. First arXiv version, August 2015. Electronic Journal of Combinatorics, volume 23, issue 1, article P1.2, 2016. DOI 10.37236/4771. First arXiv version, Section Three, subsection Three, printed page Eight, the paragraph between Corollary Nine and Lemma Ten.

## Definitions and assumptions

    Write $\Delta=\delta_1\delta_2\cdots$ and $\Theta=\vartheta_1\vartheta_2\cdots$, where the superscript $\omega$ in the directive denotes infinite repetition. The closure $x^\eta$ is the shortest finite word fixed by $\eta$ and having $x$ as a prefix. The construction sets $w_0=\varepsilon$ and $w_{n+1}=(w_n\delta_{n+1})^{\vartheta_{n+1}}$ for $n\geq 0$. Each $w_n$ is a prefix of $u$, and their lengths grow without bound. The quantifier over fixed prefixes uses all four involutory antimorphisms of the ternary alphabet. The question allows generated words that use fewer than three letters.
