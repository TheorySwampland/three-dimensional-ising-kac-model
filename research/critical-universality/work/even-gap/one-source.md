# 近端只用过原点的一枚完整源站集

## 不读另一根的位置

在 [fringe.md](fringe.md#固定一张截断图一个根和一条锚键) 的 $D=Q_m$ 和外邻层 $S$ 上，近根改为 $\{o,i\}$，$o=0$，$i$ 按 $S$ 上均匀先验抽取。远根仍按原参考带 $B$ 上的无序对求和，权 $v_R^{-2}$。用 [current.md (1)](current.md#有限图上的精确表示) 的两源分离正整数总流，记质量 $k_m\asymp_m P(1,R)$、完整无序源站集的归一律 $\pi$。这是改变近根先验的版本，原参考权结论见 [footprint.md](footprint.md)。不保留 $i$ 和远根。

只看两枚中含原点的那一枚站集 $C$。对 $J\subset S$，令 $E_J$ 为仅用所有碰 $D$ 的边时，原点所在正分量的站集恰为 $D\cup J$。用 [footprint.md (1)](footprint.md#试验与结论) 的连通配分定义
$$
   F_J(C)=\frac{\sum_{y\in C\cap B} Z_C(o,y;E_J)}
                       {\sum_{y\in C\cap B} Z_C(o,y;1)} .
$$
这只用 $C$，无需另一枚站集或任何根位置随机变量。对 $J$ 作立方轨道平均，记为 $\widetilde F_J$。外端仍取 [footprint.md](footprint.md) 两枚无序源站集上的删图均值 $H_j$。对充分大固定的 $m,n$，
$$
 \boxed{\quad k_m\max_{J\subset S,\ 1\le j\le n}
               |\operatorname{Cov}_{\pi}(\widetilde F_J,H_j)|
                       \asymp_{m,n}\mathcal S(m,R) .\quad}           \tag{1}
$$
不限制 $E_2$ 相对三的位置。这里也可将 $\widetilde F_J$ 换成原流上 $E_J$ 的轨道平均指标。确实给定无序站集，两枚内部连通配分之积中涉及 $i$ 的求和全部在另一枚，远根求和分别独立。故原点这枚上的事件概率恰为上式的 $F_J(C)$。余图与它条件独立，同 [footprint.md (4)](footprint.md#为何平均内部正边没有损失)。$F_J$ 未必是 $C$ 在固定盒内的足迹函数。

## 不同奇偶次数的消元

记 $X_J$ 为 $I(\sigma_o\sigma_i)$ 强制 $E_J$ 后的双份列，在 $i$ 上均匀平均，暂不作立方平均。沿用 [fringe.md (2)–(4)](fringe.md#固定外邻正边剥离内外相互作用) 的记号，$x$ 是内盒自旋，$P$ 是删盒自由律，$u$ 是该律的自旋，$L(x)$ 是内盒正连通展开。令
$$
    F^*_J(z)=\left\langle L(x)x_o
                      \prod_{j\in J}(c+b x_{p_j}z_j)\right\rangle_x,
            \qquad \chi_A(z)=\prod_{j\in A}z_j .
$$
每个奇阶系数都严格正，偶阶全零。关键是所有 $i$ 现在共用同一个 $x_o$，从而 $F^*_J$ 与 $i$ 无关。若 $i\in J$，两外份在该站必同号，锚差自动为零。

取任意只读外部的偶函数 $H$ 与所有 $I^*X_J$ 正交，记 $\phi=H-P(H)$。对 $T\subset S$ 定义
$$
    h_T=P(\phi\chi_T),\qquad
    l_T=\sum_{i\notin T} h_{T\cup\{i\}},
$$
其中 $i$ 在 $S$ 中取值。对 $J$ 上的图样 $z$ 置
$$
    P_J(z)=P(u_J=z),\qquad
    R_J(z)=P\left(\mathbf1_{\{u_J=z\}}\sum_{i\notin J}u_i\right).
$$
在 [fringe.md (4)](fringe.md#一根即可逐阶恢复所有边界矩) 中对 $i\notin J$ 求和，再展开两个含 $\phi$ 的图样指标，得到
$$
 0=\sum_z F^*_J(z)\sum_{T\subset J}\chi_T(z)
       \left[P_J(z)\left(l_T-\sum_{i\in J\setminus T}h_{T\cup\{i\}}\right)
                              -R_J(z)h_T\right].                  \tag{2}
$$
正的公因子已去掉。这里 $l_T$ 与实际求和的区别正是 $J\setminus T$ 中的各位置。

从 $h_\varnothing=0$ 开始。奇阶 $h_T$ 和偶阶 $l_T$ 因翻号自动为零。若至 $2s-2$ 阶的 $h$ 和至 $2s-3$ 阶的 $l$ 都为零，取 $|J|=2s-1$，(2) 中只剩
$$
                     l_J P(F^*_J(u_J)\chi_J(u))=0.
$$
乘数严格正，取最高 Walsh 项即可，其余项由 GKS 非负。故该阶 $l$ 全零。再取 $|J|=2s$，只剩
$$
  -h_J\left[\sum_{j\in J}P(F^*_J(u_J)\chi_{J\setminus\{j\}}(u))
    +P\left(F^*_J(u_J)\chi_J(u)\sum_{i\notin J}u_i\right)\right]=0.
$$
每个第一类期望有严格正的常数项，第二类期望非负。于是 $h_J=0$。当 $J=S$ 时实际锚全落在 $J$，原方程恒为零。此处也可直接用已得的 $l_{S\setminus\{j\}}=h_S=0$，没有从空试验另取信息。

归纳给出全部 $h_T=0$，故 $P(H\mid u_S)$ 为常数。恢复原外边际只乘 $S$ 上的正密度，最近邻分隔及正交补由此给出整个居中偶边界空间的外向预测张成。再作立方平均即可处理全部偶立方输入。

## 宏观远端

加上不要求 $E_J$ 的一列，外端加常函数，以 $\Sigma_l$ 的单份输入做上述表示，$l=\lfloor m/2\rfloor$。此时不需要任何移锚。所得有限列分别翻号偶、交换反对称，支在固定近盒中。由 [fringe.md 最后一节](fringe.md#从边界基到两个无号试验) 的传递证明，未消元联合矩阵的首奇异值与 $k_m$ 可比，二阶外幂范数与 $\|\wedge^2 T(l,c_0R)\|$ 可比。该证明的近端只用了精确预测张成、列的对称性及固定范数上盖，此处三项均成立，首格质量由 [anchor.md (2)](anchor.md#逐对撤去小概率) 给出。消元后得到 (1)。此表只需一枚完整分量制备近端，仍需把表中各项压至严格三次以上。
