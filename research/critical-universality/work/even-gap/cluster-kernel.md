# 任意目标集的首次命中正定核

## 有限图命中

在任意零场有限铁磁图 $G$ 上，$Z$ 表单份无源电流配分。两份电流以 $w(n)w(m)/Z^2$ 计质量。用 $\mathcal W^{a,b}$ 记两份源分别为 $a,b$ 时的此质量，无源概率写作 $\mathbb P$。全部连通均在两电流相加的正边图中判定。$G(x,z)$ 同时表示自旋二点，站集合并为源时按模二计数。

固定任意站集 $Y$。对所有 $x,z\notin Y$，置
$$
      U_Y(x,z)=\mathcal W^{\{x,z\},\varnothing}
                            (x\longleftrightarrow Y)
$$
并约定重合时该源为空。因此 $U_Y(x,x)=\mathbb P(x\leftrightarrow Y)$。有
$$
 \boxed{\quad 0\preceq U_Y\preceq G,\qquad
  U_Y(x,z)\le \sqrt{\mathbb P(x\leftrightarrow Y)
                         \mathbb P(z\leftrightarrow Y)}.\quad}    \tag{1}
$$
矩阵序按二次型。$Y$ 增大时 $U_Y$ 也按此序增大。

给 $Y$ 任意排序。对每个 $y\in Y$，在双无源图中揭出所有碰到先前各站的完整分量，以 $D_y$ 记余图。删站的二点写零。则
$$
               U_Y(x,z)=\sum_{y\in Y}\mathbb E
                      [G_{D_y}(x,y)G_{D_y}(z,y)].                 \tag{2}
$$
事实上，带源分量同时含 $x,z$。按它碰到的第一个 $Y$ 站取和。在这一项中，较早各站所触的分量不含 $x,z,y$，故其质量可按双无源揭示，余图必须保留 $x,z,y$。余图中只需 $x,y$ 相连，切换将两份源变为 $zy,xy$。这两个二点的乘积即得，包括 $x=z$ 的情形。也可在揭示以前先作切换，事件只读总流。余下的未命中项同样先揭所有碰 $Y$ 的完整分量，得到
$$
                    G(x,z)-U_Y(x,z)=\mathbb E G_{D}(x,z),
                                                                    \tag{3}
$$
其中 $D$ 是最后余图。每个删图的二点矩阵半正定，删站对应行列补零。由 (2)–(3) 即得 (1)，将新增站排在最后也给出单调性。

## 接线和局部删除

记 $P_G(X,Y)=\mathbb P(X\leftrightarrow Y)$，两组互不相交。$G/X$ 指把 $X$ 全部接成一个自由站。若 $X\ne\varnothing$，则
$$
      P_G(X,Y)\le P_{G/X}(X,Y)
                     \le 4^{|X|-1}P_G(X,Y).                       \tag{4}
$$
第一步也适用于只把 $X$ 的某一部分接线。事实上按不相连时所有碰 $Y$ 的完整分量之并 $K$ 分项，$K$ 避开 $X$。在 $X$ 内添加边时该项的内部权不变，外部配分因子 $Z(G\setminus K)^2/Z(G)^2$ 由 GKS 非增。令所加耦合趋于无穷，有限图上等价于接线。也可从电流直接看出，新增边的两种奇偶权之比趋于一，该边正的概率趋于一。

反向一次合并 $x,z\in X$。接线后的双真空概率是原图两份源各任选 $\varnothing$ 或 $xz$ 的四种质量和，除以 $(1+G(x,z))^2$。合并本身不改变 $X$ 是否有路到 $Y$。记 $E=\{X\leftrightarrow Y\}$，$F=\{\{x,z\}\leftrightarrow Y\}$。对两份都带源的项，切换给 $\mathbb P(E,x\leftrightarrow z)\le\mathbb P(E)$。对单份带源的项，$F$ 部分为 $U_Y(x,z)$。在 $E\setminus F$ 上先揭所有碰 $Y$ 的完整分量，再用剩余二点至多一，得
$$
 \mathcal W^{xz,\varnothing}(E)
      \le U_Y(x,z)+\mathbb P(E\setminus F)
      \le \mathbb P(F)+\mathbb P(E\setminus F)
      = \mathbb P(E).
$$
最后一步用 (1)。每次合并至多付四，归纳得 (4)。还可保留各次的分母。若 $\sigma_X$ 全同号的单份概率为 $p_X$，分母的乘积正好为 $(2^{|X|-1}p_X)^2$，故上盖系数可改为 $p_X^{-2}$。

设 $T$ 为近端有限站集，$B$ 为它的外邻站，$Y$ 与 $T\cup B$ 不交。由两次接线比较，
$$
          P_G(T,Y)\le 4^{|B|}P_{G\setminus T}(B,Y).                \tag{5}
$$
确实先把起始组扩大为 $T\cup B$，再将其接线。此时 $T$ 内部及碰 $T$ 的边都可丢掉，余下与 $G\setminus T$ 中接线 $B$ 一致。最后按 (4) 还原即可。$B$ 为空时左边为零。

整个推导对任意有限图成立，常数不依赖 $Y$ 站数。无限图及无限 $Y$ 只要各相关电流分量有限，就可先作有限耗尽，再由有限目标递增。应用 (5) 可以把近端附近的无源见证移到局部改动盒以外。
