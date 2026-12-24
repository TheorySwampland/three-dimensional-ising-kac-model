# 三维临界 Ising 模型的线缺陷与体磁化场

[结果索引](README.md) · [题目](../ENTRY.md) · [最近邻输入的 Lean 检查](../work/IsingDefectInput.lean)

**可以把一整条无限格直线上的自旋全部断开，体磁化场仍收敛到原来的随机场。** 也可以把沿线每条纵向键增强一个足够小的固定量。修改与格距无关。两种情形都能用原模型的标准差归一，所有固定阶的混合磁矩也收敛。第一种情形中，线上自旋已成为独立的公平符号，说明体场同律与缺陷上的局部观测要分开。

这是固定非均匀耦合的比较。背景取最近邻临界强度，全文取零外场和自由盒耗尽得到的无限体积态。没有假设改键后已有标度极限，也没有给新模型另选临界温度。固定正密度的等强远邻键仍超出下述定理的范围。

## 1　直线上的结论

令 $K_{xy}=\beta_c\mathbf1_{\{|x-y|_1=1\}}$，其中 $\beta_c$ 是立方格最近邻临界逆温度。以下耦合均已含逆温度，每条无向边只计一次。记

$$
Q_R=[-R,R]^3\cap\mathbb Z^3,\qquad
H(x,y)=\mathbb E_K\sigma_x\sigma_y,\qquad
\chi_R=\sum_{x\in Q_R}H(0,x),\qquad
S=\sum_{n\in\mathbb Z}H(0,ne_1).
$$

固定任意非零、非负的实 Schwartz 函数 $p$。对耦合 $U$、实 Schwartz 函数 $f$ 和充分大的实数 $R=1/a$ 写

$$
M_R(f)=\sum_x f(x/R)\sigma_x,\qquad
s_{U,R}^2=\operatorname{Var}_U M_R(p),\qquad s_R=s_{K,R}.
$$

令 $h=\Delta_\sigma$ 为最近邻磁化维数，$1/2<h<3/4$。取 $1\le\alpha<2h$。从 $K$ 出发，允许在不同边上同时作以下两种修改，得到 $J$。

* 任意减弱或删除最近邻键，要求接触 $Q_R$ 的这类键有 $O(R^\alpha)$ 条。断开直线上所有自旋只需删除至少有一个端点在线上的键，可取 $\alpha=1$。
* 对任意多个 $e_n=\{ne_1,(n+1)e_1\}$，分别增加 $d_n\in[0,d]$，满足
    $$
    4\tanh(d)\,S<1. \tag{1}
    $$

下文证明 $S<\infty$，故 (1) 允许与格距无关的 $d>0$。这是充分条件，不能由此判断任意大的固定增强。

**结论。** 令 $X_{\rm nn}$ 表示最近邻模型在 $p$ 窗方差为一的极限场。在 $J$ 下，沿所有实 $R\to\infty$ 有

$$
\frac{s_{J,R}}{s_R}\longrightarrow1,\qquad
\frac{M_R}{s_R}\ \Longrightarrow\ X_{\rm nn}
\quad\bigl(\mathcal S'(\mathbb R^3)\bigr). \tag{2}
$$

任意有限组 Schwartz 测试的全部固定阶混合矩一同收敛。改用 $s_{J,R}$ 也有相同的结论。更具体地，对每个固定的 $f$，

$$
\left|\frac{s_{J,R}^2}{s_R^2}-1\right|
+\left|\mathbb E_J e^{iM_R(f)/s_R}-\mathbb E_K e^{iM_R(f)/s_R}\right|
\ \lesssim_{J,p,f}\ R^\alpha\,\frac{\chi_R}{R^3}
=R^{\alpha-2h+o(1)}. \tag{3}
$$

只改一条线时，右端是 $O(\chi_R/R^2)$。这是两个模型在同一格距下的差。最近邻模型到连续极限的速度未作估计。

## 2　最近邻输入

采用 Chang、Liu、Ma、Xu 的 [Ising II，定理 2.1 和式 (3.3)](https://github.com/TheoryLandscape/three-dimensional-ising-model/blob/ef23ff3da5ab5e87084a3d694f97f04a5c5c75c0/publication/ising-ii-unique-cft-v1.pdf) 以及 [Ising I，式 (3.1)](https://github.com/TheoryLandscape/three-dimensional-ising-model/blob/ef23ff3da5ab5e87084a3d694f97f04a5c5c75c0/publication/ising-i-non-gaussian-qft-v1.pdf)。最近邻场在所有正格距上依分布和全部混合矩收敛。对同一格距下的 $p$ 和 $p(\cdot/2)$ 取标准差之比，公共归一化因子消去，由尺度协变性得 $s_{2R}/s_R\to2^{3-h}$。对高斯窗，标准差随 $R$ 单调，逐次翻倍再夹逼可得 $s_R=R^{3-h+o(1)}$。任意上述 $p$ 与高斯窗的标准差之比有有限正极限，故同一幂次成立。

下列格点上界用 $r=|x|_\infty\ge1$ 和 $1\le k\le r$，半径取整数，实半径的盒用向下取整解释。

$$
H(0,x)\le 27\,\frac{\chi_r}{r^3},\qquad
\frac{\chi_r}{r^2}\lesssim\frac{\chi_k}{k^2}. \tag{4}
$$

令 $b_R=\mathbf1_{Q_R}$，$(Hb_R)(u)=\sum_x H(u,x)b_R(x)$。当 $|u|_\infty\le 2R$，由 (4) 得 $(Hb_R)(u)\le\chi_{3R}\lesssim\chi_R$。当 $|u|_\infty>2R$，对每个 $x\in Q_R$ 取 $r=|u-x|_\infty$，由 (4) 得 $H(u,x)\lesssim \chi_R/(R^2|u|_\infty)$。因此

$$
(Hb_R)(u)\lesssim \frac{\chi_R}{1+|u|_\infty/R},\qquad
s_R^2\asymp R^3\chi_R. \tag{5}
$$

为证第二式，先取高斯窗。方差下界只保留 $x\in Q_R$ 和 $y-x\in Q_R$，两个权均有统一正下界。上界把点对按 $\max(|x|_\infty,|y|_\infty)$ 分入 $Q_R\times Q_R$ 及随后各二倍壳。第 $j$ 层去掉权后的和至多 $C(2^jR)^3\chi_{2^jR}\lesssim 2^{5j}R^3\chi_R$，高斯权使之可和。再用标准差比换回 $p$。

由 (4)–(5)，$\chi_R/R^3=R^{-2h+o(1)}$。特别地任取 $1<\nu<2h$，都有 $H(0,x)\lesssim_\nu(1+|x|_\infty)^{-\nu}$，从而 $S<\infty$。

## 3　一般的稀疏改键条件

允许 $J$ 为固定有限程、非负且依赖位置的二体耦合。令 $L=J\wedge K$，分别考虑 $L\to K$ 和 $L\to J$。每条有增量 $d_i>0$ 的边记一项，端点集为 $U_i$，权为 $t_i=\tanh d_i$。在 $L\to J$ 中也可把有限多条增强边并为一组，$U_i$ 取这组边的全部端点，组权取 $1$。组间不重复计边，端点可以重合，要求 $\sup_i |U_i|<\infty$。

**定理。** 若存在 $\alpha$ 使两路合计满足

$$
W(R)=\sum_i t_i |U_i\cap Q_R|\lesssim R^\alpha,\qquad 0\le\alpha<2h, \tag{6}
$$

且从 $L\to J$ 去掉固定有限多组后，余下的组集 $I$ 满足

$$
\sup_{i\in I}\ \sum_{\substack{j\in I\\j\ne i}}
t_j\sum_{u\in U_i,\,v\in U_j} H(u,v)\le q<1, \tag{7}
$$

则 (2)–(3) 及混合矩结论都成立。空集的行和取零。纯减键只需 (6)。两项条件只用改动清单和最近邻模型。

**直线情形。** 第 1 节中的增强边每条单列。固定 $e_i$ 的一个端点，再固定 $e_j$ 的左端或右端，随 $j$ 求和至多为 $S$。两端各有两种选择，总和至多 $4S$。乘 $\tanh d$ 后，(1) 即给 (7)。

**其它例子。**

* 在 $(\lfloor n\log(n+1)\rfloor,0,0)$ 周围固定半径的小盒中任意改键，保持非负和共同的有限作用程。可让各盒的增强量没有统一上界。略去有限多处后各盒分离，每盒增强边并为一组，(6) 可取 $\alpha=1$。对 $n,j\ge N$、$n\ne j$，盒间距离至少为 $c|n-j|\log N$。取 $1<\nu<2h$，(7) 左端至多为 $C(\log N)^{-\nu}\sum_{k\ge1} k^{-\nu}$。
* 可以改变每条边。若 $|J_{xy}-K_{xy}|\le C(1+|x|_\infty)^{-2}$，逐边计数有 $W(R)=O(R)$。取 $1<\nu<2h$，选共轭指数 $b,b'$ 使 $2b>3$、$\nu b'>3$。去掉接触 $Q_m$ 的有限多条增强边，端点总权的 $\ell^b$ 范数趋零，距离核 $(1+|\cdot|_\infty)^{-\nu}$ 的 $\ell^{b'}$ 范数有限。Hölder 不等式一致控制 (7) 中的每一行。

## 4　有限图上的两项比较

记 $G_U(x,y)=\mathbb E_U\sigma_x\sigma_y$，$V_U(b)=b^\top G_U b$。先在同一有限自由盒内工作。以下 $P\le Q$ 指每条边的耦合强度均有此顺序。

**有符号的测试。** 对 $P\le Q$ 和 $|f_x|\le b_x$，有

$$
\left|\mathbb E_Q e^{i\sum_x f_x\sigma_x}-\mathbb E_P e^{i\sum_x f_x\sigma_x}\right|
\le \tfrac12[V_Q(b)-V_P(b)]. \tag{8}
$$

将权 $e^{U_e\sigma_x\sigma_y}$ 写成 $e^{U_e}[(1-p_e)+p_e\mathbf1_{\{\sigma_x=\sigma_y\}}]$，其中 $p_e=1-e^{-2U_e}$。展开后，每个开边簇有独立公平符号。给定其它边，若两端已连通，该边以概率 $p_e$ 打开，否则以 $p_e/(2-p_e)$ 打开。用相同均匀变量逐边更新至平衡，可把两套开边耦合为包含关系。

给定簇分割后，特征函数为 $\prod_C\cos f(C)$，其中 $f(C)=\sum_{x\in C}f_x$，$b(C)$ 同理。强耦合的分割可由弱耦合的分割逐次合并。合并 $C,D$ 时，特征函数的改变量至多为 $|\sin f(C)\sin f(D)|\le b(C)b(D)$。同一步使条件二阶矩 $\sum_C b(C)^2$ 增加 $2b(C)b(D)$。求和再取期望即为 (8)。

同一个耦合给出自旋乘积期望的非负性与单调性。给定分割后，乘积的条件期望就是每个簇都含偶数个标记的指示函数，合并不会破坏这一性质。把小盒外的边从零增加到给定强度，可见每个固定自旋乘积的期望沿自由盒耗尽都有极限。展开有限图样的指示函数，就得到所用的无限体积自由态。

**一次增强。** 增强第 $i$ 组前后的二点分别记为 $G,G'$。有

$$
0\le G'(x,y)-G(x,y)\le t_i u_i(x)u_i(y),\qquad
u_i(x)=\sum_{a\in U_i}G(x,a). \tag{9}
$$

单边 $ab$ 的增量恰为 $\tanh(d_i)\operatorname{Cov}(\sigma_x\sigma_y,\sigma_a\sigma_b)/(1+\tanh(d_i)G(a,b))$。上界用[有限图配对不等式](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/556d5061f6ba8ddf87e684cc077620ae24f5ca06/support/NonzeroQFT/CurrentStep.lean#L113)。对非负键强度，把乘积中指定的一个自旋依次与其余标签配对，每项取这对的二点乘剩余乘积的期望，所得总和上盖原期望。标签可重复。这里先配 $x$，与 $y$ 配对的项由协方差扣除。

对整组增强，先在 $U_i$ 上补齐所有两两相连的键并令其强度趋于无穷。由单调性，所得二点给出上界。此时 $U_i$ 上所有自旋相同。由整体翻转对称性，二点等于原模型在 $U_i$ 全正时的条件二点。写 $D=\prod_{a\in U_i}(1+\sigma_a)$。展开 $\mathbb E[\sigma_x\sigma_yD]$ 并先配 $x$。与 $y$ 配的项至多为 $G(x,y)\mathbb E D$，其余至多为 $u_i(x)\mathbb E[\sigma_yD]$，因为删去所配端点后只出现子集和的一部分，所有期望非负。再配 $y$ 得 $\mathbb E[\sigma_yD]\le u_i(y)\mathbb E D$。除以 $\mathbb E D$ 即为组权 $1$ 的 (9)。

## 5　方差增量

固定 $R\ge1$，取 $b=b_R$。由 (5)–(6)、组大小有界和 $\alpha<2$，

$$
\begin{aligned}
B_R&=\sum_i t_i\left[\sum_{u\in U_i}(Hb)(u)\right]^2\\
&\lesssim \chi_R^2\sum_i t_i\sum_{u\in U_i}(1+|u|_\infty/R)^{-2}\\
&\lesssim R^\alpha\chi_R^2\sum_{k\ge0}2^{k(\alpha-2)}
\lesssim R^\alpha\chi_R^2.
\end{aligned}\tag{10}
$$

在 $L\to K$ 中，每一步的二点均由 $H$ 上盖，逐次应用 (9) 即得 $V_K(b)-V_L(b)\le B_R$。对 $L\to J$，先处理满足 (7) 的组。

任取有限批 $A\subset I$，定义

$$
z_i(x)=\sqrt{t_i}\sum_{u\in U_i}H(x,u),\qquad
P_{ij}=\mathbf1_{\{i\ne j\}}\sqrt{t_it_j}\sum_{u\in U_i,\,v\in U_j}H(u,v).
$$

将 $P$ 限制到 $A$。由 (7)，向量 $w_i=\sqrt{t_i}$ 满足 $P_Aw\le qw$。矩阵对称且逐项非负，按 $w$ 作对角相似变换后各行和至多 $q$，故 $\|P_A\|_{2\to2}\le q$。于是 $1-P_A$ 正定，$D_A=(1-P_A)^{-1}=\sum_{k\ge0}P_A^k$ 逐项非负，范数至多 $(1-q)^{-1}$。

记 $G_A$ 为在 $L$ 上只加 $A$ 后的二点。对批次大小归纳得

$$
0\le G_A(x,y)-G_L(x,y)\le z_A(x)^\top D_A z_A(y). \tag{11}
$$

空集显然。新增 $i\in I\setminus A$ 时，因 $G_L\le H$，归纳假设将 (9) 的 $\sqrt{t_i}u_i(x)$ 上盖为 $\ell_i(x)=z_i(x)+P_{iA}D_Az_A(x)$。分块求逆给出 (11) 右端的增量为

$$
\frac{\ell_i(x)\ell_i(y)}{1-P_{iA}D_A P_{Ai}}.
$$

分母由正定性严格为正，由逐项非负性至多为一，故 (9) 推出归纳步。取 $z_A(b)=\sum_x b_x z_A(x)$，则 $\|z_A(b)\|_2^2\le B_R$，这批增强所致的方差增量至多为 $B_R/(1-q)$。

最后恢复 (7) 略去的有限多组。对任意固定端点 $x$，在 (10) 中取足够大的固定盒即可得 $\sup_A\|z_A(x)\|_2<\infty$。由 (5)、(10)–(11)，

$$
(G_A b)(x)\le (Hb)(x)+(1-q)^{-1}\|z_A(x)\|_2\,\|z_A(b)\|_2
\lesssim_x R^{\alpha/2}\chi_R .
$$

每恢复一组，由 (9) 和 $G(x,a)\le1$，所有剩余固定端点仍满足该上界，只改变常数。每组所增的方差至多为 $O(R^\alpha\chi_R^2)$。例外组的数目与 $R$ 无关。

这些估计对有限自由盒一致。有限盒只保留内边，截断组时仍可用原端点集和原权作上界。二点函数随盒扩大单调收敛，故在无限体积下，对逐项非负的矩阵 $D=G_J+G_K-2G_L$ 有

$$
b_R^\top D b_R\lesssim R^\alpha\chi_R^2. \tag{12}
$$

## 6　从方差到随机场

对实 Schwartz 函数 $f$ 令 $b(x)=|f(x/R)|$。仍按两个位置的最大半径分壳。第 $k$ 层的 $b(x)b(y)$ 至多为 $C_{f,N}2^{-kN}$，而 (4)、(12) 在该层所在的整盒给出上界 $C2^{k(\alpha+4)}R^\alpha\chi_R^2$。取 $N>\alpha+4$ 得 $b^\top D b\lesssim_f R^\alpha\chi_R^2$。

将 (8) 分别用于 $L\le K,J$ 并除以相应的尺度，特征函数差至多为 $b^\top D b/(2s_R^2)$。有限支撑的限制可以去掉，因为每个固定 $R$ 的 Schwartz 格点和绝对收敛。取 $f=p$，方差差的绝对值至多为 $b^\top D b$。再用 (5) 得 (3)，右端因 $\alpha<2h$ 趋零。

最近邻的特征泛函极限因此也是 $J$ 的极限。由 [Biermé、Durieu、Wang 定理 2.3](https://arxiv.org/pdf/1706.09326#page=4)，这给出强对偶 $\mathcal S'$ 上的弱收敛。为核对混合矩，对 $b=|f(\cdot/R)|$ 采用第 2 节的分壳估计得 $V_K(b)\lesssim_f R^3\chi_R$，故 $V_J(b)\lesssim_f s_R^2$。迭代第 4 节的配对不等式有

$$
\mathbb E_J |M_R(f)|^{2m}\le(2m-1)!!\,V_J(b)^m .
$$

每个固定阶的归一化混合乘积均一致可积，故混合矩收敛。由 $s_{J,R}/s_R\to1$，改变归一化也不影响极限。

## 7　核验范围

[Lean 文件](../work/IsingDefectInput.lean) 核对同一最近邻自由态上的以下结论。

* [最近邻场定理](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/556d5061f6ba8ddf87e684cc077620ae24f5ca06/UniqueCFT/Comparator/Unique.lean#L13)、[换用任意方差窗](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/556d5061f6ba8ddf87e684cc077620ae24f5ca06/UniqueCFT/Limit/TestChange.lean#L47)、[严格维数界](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/556d5061f6ba8ddf87e684cc077620ae24f5ca06/UniqueCFT/Lattice/TwoPoint/Full.lean#L135) 和 [沿任意格距列的混合矩收敛](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/556d5061f6ba8ddf87e684cc077620ae24f5ca06/IsingI/Moments.lean#L230)。
* (4) 的[径向上界](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/556d5061f6ba8ddf87e684cc077620ae24f5ca06/support/NonzeroQFT/SelectionMMS.lean#L53)和[磁化率比较](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/556d5061f6ba8ddf87e684cc077620ae24f5ca06/support/NonGaussianQFT/Sliding/Actual.lean#L45)。
* 用[轴向二点的严格幂界](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/556d5061f6ba8ddf87e684cc077620ae24f5ca06/UniqueCFT/Lattice/BubbleFinal.lean#L30)证明 $S$ 有限，并对任意有限批直线键证明不带权的端点行和至多为 $4S$。

在已构建的 [Lean 证明仓库](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/tree/556d5061f6ba8ddf87e684cc077620ae24f5ca06) 上检查。下列命令从本研究单元根目录运行，环境变量 `ISING_LEAN` 指向该版本的证明仓库。

```sh
input="$PWD/work/IsingDefectInput.lean"
(cd "$ISING_LEAN" && lake env lean -j1 "$input")
```

上述检查通过，打印的公理依赖只有 `propext`、`Classical.choice` 和 `Quot.sound`。改键比较及其场律推论是数学证明稿，尚未形式化。
