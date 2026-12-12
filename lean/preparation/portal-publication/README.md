# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Equivalence of Haar moment and stochastic spectral gap bounds for beam splitter circuits

## Original statement

    Consider any family $(U_{0,n})_{n\ge 2}$ of connected ordered gate patterns. At each size $n$, the pattern on $n$ qubits consists entirely of $J_n$ RBS gates or entirely of $J_n$ FBS gates. Assume $J_n=O(n^a)$ for some $a\in\mathbb{N}$. Fix a positive integer Hamming weight $k$ independently of $n$ and work for $n>k$. The sector has dimension $d_{k,n}=\binom{n}{k}$. Let $U_j(\theta_j)$ be the sector matrix of gate $j$ and write $U_{0,n}(\theta)=U_{J_n}(\theta_{J_n})\cdots U_1(\theta_1)$. The angles are independent and uniform on $[0,2\pi]$.
    
    Let $A_n$ be the difference between the Haar and the circuit second-moment operators,
    $$
    A_n=\mathbb{E}_{V\sim\operatorname{Haar}(U(d_{k,n}))}
      [V^{\otimes 2}\otimes\overline V^{\otimes 2}]
    -\mathbb{E}_{\theta}[U_{0,n}(\theta)^{\otimes 2}\otimes\overline{U_{0,n}(\theta)}^{\otimes 2}].
    $$
    Here the bar denotes entrywise complex conjugation. Let $T_n=T_{J_n}\cdots T_1$, where $(T_j)_{s,t}=|(U_j(\pi/4))_{s,t}|^2$ in the computational basis. Put $\Delta_n=1-|\lambda_2(T_n)|$, where $\lambda_2$ is the eigenvalue with the second-largest modulus, counting algebraic multiplicity.
    
    For every such family and every fixed positive integer $k$, the following two conditions are equivalent.
    $$
    \log\!\left(\frac{1}{\|A_n\|_{\mathrm{op}}}\right)\in\Omega(1/\operatorname{poly}(n))
    \quad\Longleftrightarrow\quad
    \Delta_n\in\Omega(1/\operatorname{poly}(n)).
    $$
    Each condition has its own constants $c>0$, $b\in\mathbb{N}$ and $N\in\mathbb{N}$ giving a lower bound of $c/n^b$ for all $n\ge N$ with $n\ge 2$ and $n>k$. The moment condition includes $\|A_n\|_{\mathrm{op}}=0$ through its equivalent bound $\|A_n\|_{\mathrm{op}}\le \exp(-c/n^b)$.

## Source or original work

    Léo Monbroussou, Eliott Z. Mamon, Jonas Landman, Alex B. Grilo, Romain Kukla, Elham Kashefi. Trainability and Expressivity of Hamming-Weight Preserving Quantum Circuits for Machine Learning. Quantum 9, article 1745 (2025). Appendix F, subsection ten, pages 46 and 47, Equations F dot Ninety-three and F dot Ninety-four and the future-work passage at the top of page 47. Equations F dot Ninety and F dot Ninety-one define the moment bound and operator.

## Definitions and assumptions

    The computational basis is indexed by the $k$-element subsets of the qubits. Each gate acts on a pair of distinct qubits, and the undirected graph with one edge for each such pair is connected on all $n$ qubits. The first gate in the pattern acts first. A gate fixes configurations in which its endpoint bits agree. It rotates configurations with opposite endpoint bits in the ordered two-state basis $(|01\rangle,|10\rangle)$ by the block
    $$
    \begin{pmatrix}\cos\theta&\sin\theta\\-\sin\theta&\cos\theta\end{pmatrix}.
    $$
    For FBS, replace $\theta$ by $(-1)^f\theta$, where $f$ is the number of occupied qubits strictly between the two endpoints. The Haar measure is normalized on the complex unitary group, and $\|\cdot\|_{\mathrm{op}}$ is the largest singular value.

## Source attribution

Authors: Léo Monbroussou, Eliott Z. Mamon, Jonas Landman, Alex B. Grilo, Romain Kukla, Elham Kashefi

Location: Appendix F, subsection ten, pages 46 and 47, Equations F dot Ninety-three and F dot Ninety-four and the future-work passage at the top of page 47. Equations F dot Ninety and F dot Ninety-one define the moment bound and operator.

Monbroussou, Mamon, Landman, Grilo, Kukla and Kashefi posed the comparison in the future-work passage. Their spectral gap conjecture supplies the stochastic condition in that comparison.

Previous manuscript commit: `17bea450d062349ed88c036052025711f6f43a6d`

## 中文题面

取任意连通有序门模式族 $(U_{0,n})_{n\ge 2}$。在每个规模 $n$，相应模式作用于 $n$ 个量子比特，且全部 $J_n$ 个门均为 RBS 门或均为 FBS 门。假设对某个 $a\in\mathbb{N}$ 有 $J_n=O(n^a)$。固定与 $n$ 无关的正整数汉明重量 $k$，考虑 $n>k$ 的情形。该扇区的维数为 $d_{k,n}=\binom{n}{k}$。记第 $j$ 个门在该扇区的矩阵为 $U_j(\theta_j)$，并写作 $U_{0,n}(\theta)=U_{J_n}(\theta_{J_n})\cdots U_1(\theta_1)$。各角度独立且在 $[0,2\pi]$ 上均匀分布。

记 Haar 二阶矩算子与电路二阶矩算子之差为
$$
A_n=\mathbb{E}_{V\sim\operatorname{Haar}(U(d_{k,n}))}
  [V^{\otimes 2}\otimes\overline V^{\otimes 2}]
-\mathbb{E}_{\theta}[U_{0,n}(\theta)^{\otimes 2}\otimes\overline{U_{0,n}(\theta)}^{\otimes 2}].
$$
横线表示逐项复共轭。令 $T_n=T_{J_n}\cdots T_1$，其中计算基下的 $(T_j)_{s,t}=|(U_j(\pi/4))_{s,t}|^2$。令 $\Delta_n=1-|\lambda_2(T_n)|$，其中 $\lambda_2$ 是按代数重数计的模第二大的特征值。

对每个这样的模式族和每个固定的正整数 $k$，下列两个条件等价。
$$
\log\!\left(\frac{1}{\|A_n\|_{\mathrm{op}}}\right)\in\Omega(1/\operatorname{poly}(n))
\quad\Longleftrightarrow\quad
\Delta_n\in\Omega(1/\operatorname{poly}(n)).
$$
每个条件各自量化常数 $c>0$、$b\in\mathbb{N}$ 和 $N\in\mathbb{N}$，要求对所有满足 $n\ge N$、$n\ge 2$ 和 $n>k$ 的 $n$ 有下界 $c/n^b$。二阶矩条件采用等价的不等式 $\|A_n\|_{\mathrm{op}}\le \exp(-c/n^b)$，从而也涵盖 $\|A_n\|_{\mathrm{op}}=0$。
