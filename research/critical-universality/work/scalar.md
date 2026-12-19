# 用单个倍率的有理概率表检验第二个偶标量

## 问题与输入

令 $P$ 为最近邻三维临界零场磁化场的极限，$\mathcal G_1$ 为单位球面任意开邻域的磁场资料之交（球面 germ）。取 $L^2(\mathcal G_1)$ 中去常数、翻号偶、立方对称的子空间 $\mathcal H$。将径向能量算子 $D$ 在其中的能级按重数从小到大列作 $E_1,E_2,\ldots$。我们考察下列谱条件

$$
\dim \mathbf 1_{(0,3]}(D)\mathcal H\le1. \tag{G}
$$

按 [Huang v2][H]（下称 H）§40.3，以上范围内的向量都是空间反射偶的标量初级态。以下将 (G) 化成两张固定倍率格球壳的一条有理数极限不等式。只需在同一倍率上取某个**固定**的整数矩阶。无需预先知道 $\beta_c$、热指数、重数或任一三点系数。判据保留与全部双磁点配对为零的层。这里没有证明所需的不等式在三维模型成立。

使用 H 的中间估计，包括 Corollary 14.10、Lemma 15.4、Corollary 15.8、§35 与 Lemma 44.2。这些中间估计是本推导的前提。仅有同核全极限的量词不保证壳面算子的范数收敛。环带传递的有限压缩也见 [Goel v1][Goel] §3.2。以下直接取全微观壳面，给出有理化到临界格的误差、所有迹矩的收敛和单一倍率的严格判别。

## 两张格球壳

记 $Q_N=[-N,N]^3\cap\mathbb Z^3$。取整数 $n$，$N=n^2$，使用 H (44.2) 的有理数

$$
 v_N=\max_{0\le j<N^2,\ j\in\mathbb Z}
 \frac j{N^2}\left(1-p_N(j/N^2)^2\right),
$$

其中 $p_N(v)$ 是 $Q_N$ 边界固定全正时的中心磁化，最近邻边权 $1+v\sigma_x\sigma_y$。下面在同一 $Q_N$ 改取自由边界、$v=v_N$，读两张壳

$$
 \Sigma_s=\{x\in\mathbb Z^3:s\le |x|_2<s+2\},\qquad s=n,\ 2n .
$$

对每张壳的完整自旋表分别按坐标有符号置换和全表翻号取轨道。记两端轨道联合概率为 $p_{ab}$，边际为 $p_a,q_b$，所有表项正。设

$$
 C_{ab}=\frac{p_{ab}}{\sqrt{p_a q_b}},\qquad
 u_m(n)=\operatorname{Tr}((CC^\top)^m)-1\quad (m=1,2,\ldots).
$$

去掉的 $1$ 对应常数。只需正有理数运算及末尾减一，

$$
 1+u_m(n)=
 \sum_{a_1,\ldots,a_m,b_1,\ldots,b_m}
 \prod_{i=1}^m\frac{p_{a_i b_i}p_{a_{i+1} b_i}}{p_{a_i}q_{b_i}},
 \qquad a_{m+1}=a_1 . \tag{1}
$$

**结论。** 对每个固定 $m$，

$$
 u_m:=\lim_{n\to\infty}u_m(n)=\sum_{i\ge1} 2^{-2mE_i} . \tag{2}
$$

记 $w_m=2^{-6m}$。条件 (G) 等价于存在整数 $m\ge1$ 使

$$
 \limsup_{n\to\infty}
 \left[(u_m(n)-w_m)^2+w_m^2-u_{2m}(n)\right]<0 . \tag{3}
$$

严格不等式不能改成非严格。这里没有把 $n$ 取极限的步骤化为单个有限体积的认证。

### 为何只需一个矩阶

先取 $x_i=2^{-2E_i}$。在本文中 $x_1>2^{-6}$。可直接用 [Goel v1][Goel] Proposition 3.1 中四点的交叉估计。二点为 $|x-y|^{-p}$，$p=2\Delta\in(1,3/2)$。对直线四点比 $f(z)=z^p\langle X(0)X(z)X(1)X(\infty)\rangle$，切换给 $f(1/2)\ge 2-2^{-p}$，交叉给 $f'(1/2)=2pf(1/2)$。以 $z=4\rho/(1+\rho)^2$ 作径向展开，$f-1$ 的系数是平方范数，故最低可见能量不大于 $p(2-2^{-p})/(\sqrt2(1-2^{-p}))<2.71$。对应自旋对的投影与任一转动或反射的内积非负，这是对两对的 Griffiths 协方差取首项。与自身的内积为正，故投到有限立方群不变部仍非零。

若 $x_2\ge 2^{-6}$，令 $y_i=x_i^m$、$u=u_m$、$w=w_m$，则

$$
 \frac{u^2-u_{2m}}2=\sum_{i<j}y_i y_j
 \ \ge\ y_2(u-y_2)\ \ge\ w(u-w)
$$

因 $w\le y_2\le u/2$。这正排除 (3)，包括 $E_2=3$ 及 $E_2=E_1$。反之若 $x_2<2^{-6}$，则 $s_m=\sum_{i\ge2}x_i^m=o(w_m)$，由 $\sum x_i<\infty$ 即知。上式左边至多 $u_m s_m$，而 $w_m=o(u_m)$，于是所有充分大的固定 $m$ 均给 (3)。

另有定量夹逼。令 $h_m=(u_m^2-u_{2m})/2$，若 $h_m>0$，则

$$
 \frac{h_{m+1}}{h_m u_m^{1/m}}\le x_2
 \le \left(u_m-\frac{u_{2m}}{u_m}\right)^{1/m}. \tag{4}
$$

左式用 $h_{m+1}/h_m\le x_1x_2$，右式用 $u_{2m}\le x_1^m u_m$。右式括号至多 $2s_m$，左式中的矩比趋于 $x_1x_2$，故两界都趋于 $x_2$。若 $h_m=0$ 则已经只有一个方向。

## 从有理自由体积到临界自由态

这一节给出将 $u_m(n)$ 换成最近邻临界无限格同壳读数的绝对误差 $O_m(n^{-\eta})$，某个 $\eta>0$。仅有磁化场的弱收敛不能直接传递全表。

写 $A_L$ 为 H 的二点尺度。用 H (44.3)–(44.4) 中的 $p_->1$ 记 $\alpha=p_-$，有 $G(x)\le C(1+|x|)^{-\alpha}$ 及 $0<\beta_c-\operatorname{arctanh}v_N\le CN^{-\alpha}$。取 $M=\lfloor n^{1+\delta}\rfloor$，$0<\delta<1$。在两个端点温度，先分别把宿主缩为 $Q_M$ 的自由态。每次对两张壳的联合分布所付 $\ell^1$ 距离至多

$$
 C\sqrt{A_M/A_{3n}}\le C n^{-\delta\alpha/2}.
$$

确实，给出 $Q_M$ 的内边界后两宿主的内部条件律相同。H (14.21) 对自由子图及减弱的边也成立，故壳面事件给定任一边界图样的概率相对其无条件概率都在 $e^{\pm C\sqrt{A_M/A_{3n}}}$ 内。再平均另一种边界分布即可。

在较小自由盒上令 $H_M$ 为全部最近邻边自旋积之和。由 Lebowitz 四点上界、GKS 与 $2\alpha<3$，整个温度段均有

$$
 \operatorname{Var}(H_M)
 \le C M^3\sum_{|x|_\infty\le 3M}G(x)^2
 \le C M^{6-2\alpha}.
$$

对任意有限概率空间的 Gibbs 权，沿温度的概率向量导数的 $\ell^1$ 范数为 $\mathbf E|H_M-\mathbf E H_M|$。故小盒换温的总损失至多 $C n^{-2\alpha} M^{3-\alpha}$。取

$$
 \delta=\frac{3(\alpha-1)}{3-\alpha/2}\in(0,1)
$$

平衡两项，得到联合轨道表的 $\ell^1$ 误差 $O(n^{-\delta\alpha/2})$。

要从联合概率传到 $C$，先用 H Corollary 14.10 的固定比例版本得 $p_{ab}\le K p_a q_b$，常数与 $n$ 无关，临界表同样成立。对两张表的一格记 $u=p_{ab}$、$v=p'_{ab}$、$d=p_aq_b$、$e=p'_a q'_b$。若 $d\ge e$，则

$$
 \left|\frac{u}{\sqrt d}-\frac v{\sqrt e}\right|^2
 \le 2\frac{(u-v)^2}{d}
      + 2\frac{v^2}{e}(1-\sqrt{e/d})^2
 \le 2K|u-v|+2K^2|d-e|.
$$

另一顺序互换。边际乘积表的 $\ell^1$ 误差最多为联合表误差的两倍，故标准化矩阵的 Hilbert–Schmidt 距离是 $O(n^{-\eta})$，$\eta=\delta\alpha/4$。二者算子范数均为一，Hilbert–Schmidt 范数至多 $\sqrt K$。先比较 $CC^\top$ 的迹范数，再望远镜比较 $m$ 次幂，就得到上述误差，无须控制最小轨道概率。

## 从临界格球壳到径向算子

以下概率全取临界无限格。用 $T_n$ 表两张格壳之间的条件期望，限制在居中、翻号偶、立方不变的部分。它的奇异值是相应标准化表扣去常数后的奇异值。下面证明对每个固定 $j$，

$$
 s_j(T_n)\longrightarrow 2^{-E_j}. \tag{5}
$$

缺少的第 $j$ 个能级给右端零。球壳厚度二保证最近邻路径不能越过，在固定比例的分离区域间可以精确插入条件期望。

**下界。** 按 H Lemma 35.2，用两个球面的 germ 作为同一概率 Hilbert 空间。取其前 $j$ 个本征向量，在半径一的内侧和半径二的外侧分别以有界 Lipschitz 的光滑磁窗柱函数作 $L^2$ 逼近。可按对称群平均并居中，支撑仍与相应球面有固定正距。格上用临界定标的同一批函数。有限个 Gram 矩阵和交叉矩阵由联合收敛逼近连续的矩阵，后者依次接近两个单位阵和对角阵 $\operatorname{diag}(2^{-E_i})_{i\le j}$。两侧分别投到格壳，Gram 矩阵按二次型只减小，交叉矩阵由 Markov 性保持。奇异值的乘积上界遂给 $\liminf s_j(T_n)\ge 2^{-E_j}$。

**上界。** 取 $0<\epsilon<1/8$，在 $(1,1+\epsilon)$、$(2-\epsilon,2)$ 两个径向区间内各放一个固定开领。给定任意 $\xi>0$，用 H Corollary 15.8 (15.24) 中两个有限带噪读数，将两端的单位 $L^2$ 球各自映到相应开领上的函数。每个映射先给定读数取条件均值，再平均噪声，最后作群平均，故为压缩且保留居中。先替换内端，后替换外端。每次另一端仍在该开领的另一侧并对称，故每次双线性误差至多 $\xi$。取布置时让内领的外侧测试范围包括外领，外领的内侧测试范围包括内领。

为说明这给出算子范数意义的上界，对 $T_n$ 的前 $j$ 对左右奇异向量应用上述压缩。任一单位向量的输出是有限个箱事件在给定磁信号下的条件概率之线性组合，再作群平均。系数由固定间隔的密度比一致有界，也可由各箱极限概率为正及 Cauchy–Schwarz 得到。抽子列使所有这些系数收敛。箱函数经非退化高斯平滑后有界连续，取有限个平均盒及其群像的联合极限即可传递 Gram 矩阵和交叉矩阵，见 H Lemma 15.4。极限两族各自的 Gram 矩阵至多为单位阵，交叉矩阵距原奇异值对角阵的子列极限在算子范数下至多 $2\xi$，因为替换误差对所有单位线性组合同时成立。

连续端经半径 $1+\epsilon$ 和 $2-\epsilon$ 的两个球面 germ 分解，故交叉矩阵的第 $j$ 个奇异值至多 $((1+\epsilon)/(2-\epsilon))^{E_j}$。让 $\xi,\epsilon$ 依次趋零，得 (5) 的上界。这个步骤让壳上任意依赖 $n$ 的稀有图样也在上界内。

**从单个奇异值到迹。** 在两壳中间再取半径 $3n/2$ 的同厚度格壳，$T_n$ 是两次同类条件期望的乘积。固定比例密度比使每个因子的 Hilbert–Schmidt 范数一致有界，故 $\sum_j s_j(T_n)\le C$。于是 $s_j(T_n)^{2m}\le(C/j)^{2m}$ 对 $m\ge1$ 可和。将 (5) 带回 (1) 即得 (2)，连 $m=1$ 也无需另加尾部假设。

## 一条有理数列直接给出第二能量

有一种计算可以同时放大盒子与矩阶。设

$$
 R_{ac}=\sum_b\frac{p_{ab}p_{cb}}{p_a q_b},\qquad
 D^{(k)}_{ac}=(R^k)_{ac}-p_c .
$$

$R$ 是由内壳记录预测外壳、再从外壳重抽内壳所得的可逆 Markov 矩阵，平稳分布为 $(p_a)$。给两端轨道任意排序，以平方和记

$$
 W_k(n)=\sum_{a,c}\frac{p_a}{p_c}\big(D^{(k)}_{ac}\big)^2,\qquad
 Z_k(n)=\sum_{a<a',\ c<c'}\frac{p_a p_{a'}}{p_c p_{c'}}
  \left(\det D^{(k)}_{(a,a'),(c,c')}\right)^2.
$$

定义 $b_k(n)=2Z_k(n)/W_k(n)$，分母为零时取零。每个量只用有理数。对**任意**正整数列 $k(n)\to\infty$ 都有

$$
 \lim_{n\to\infty} b_{k(n)}(n)^{1/(4k(n))}=2^{-E_2}. \tag{6}
$$

特别，可取 $k(n)=n$。于是 (G) 等价于存在有理数 $0<r<1/8$，使 $b_n(n)\le r^{4n}$ 在某个无穷子列成立。这里的高次幂只涉及一张壳转移矩阵的反复相乘，真实的两个观察半径始终为 $n,2n$。

**证明。** 设 $x_{j,n}$ 是有理自由立方体的标准化表去掉常数后的奇异值平方。由上述 Hilbert–Schmidt 比较与 (5)，$x_{j,n}\to x_j$，且 $\sum_j x_{j,n}\le K$ 一致。以 $\operatorname{diag}(\sqrt{p_a})$ 共轭 $D^{(k)}$，得到 $(CC^\top)^k$ 去掉常数投影后的矩阵。因此 $W_k=u_{2k}(n)$，二阶外幂的 Hilbert–Schmidt 范数平方为 $Z_k=\sum_{i<j}(x_{i,n}x_{j,n})^{2k}$。用 (4) 右式证明中的代数界，

$$
 x_{2,n}^{2k} \ \le\ b_k(n)
   =u_{2k}(n)-\frac{u_{4k}(n)}{u_{2k}(n)}
 \ \le\ 2\sum_{j\ge2}x_{j,n}^{2k}
 \ \le\ 2K x_{2,n}^{2k-1}.
$$

分母为零时三个界仍成立。取 $4k$ 次根即得 (6)，包括 $x_2=0$ 的情况。比较高阶迹时直接对奇异值夹逼，避免将固定阶的有理化误差乘上随 $n$ 增大的因子。

## 只读任意慢增长的磁窗表

取任意趋于无穷的正整数列 $L_n$。可以把每端的全壳轨道换成至多 $L_n$ 个符号，保留 (2)–(6)。尤其可以取 $L_n$ 只按对数的对数增长。这缩小了联合概率表，计算精确表项仍要处理原有的自旋配分。

在物理坐标中取内外开环带 $1/2<|x|<1$ 与 $2<|x|<3$。两侧各自枚举闭包落在开环带内的全部有理开方盒。每端取前 $j$ 个盒子和全部立方群像，对每个盒 $A$ 取

$$
 U_{n,A}=\frac{1}{d_n^-}\sum_{z/n\in A}\sigma_z,\qquad
 d_n^-=\left\lceil\left\|\sum_{z\in Q_{n^2}}
 (1+|z/n|^2/n)^{-n}\sigma_z\right\|_2\right\rceil,
$$

二次范数用上述有理自由体积，按 H (44.5) 只需平方的有理比较。按符号及截断到 $j$、向零舍入到 $1/j$ 整数倍量化，零值不保留符号。在量化向量上分别取立方群及整体翻号的轨道。取 $j=j(n)\le n$ 尽量大，使 $(2j^2+1)^{48j}\le L_n$，并且已取盒的闭包与相应球面距离至少 $4/n$。空选择读一个符号。显然 $j(n)\to\infty$。

设两端的量化表转移为 $T_n^{\rm obs}$，仍去掉常数。由于所取内外区域经原来两张球壳分隔，

$$
 s_i(T_n^{\rm obs})\le s_i(T_n^{\rm box}),
$$

右侧为同一有理自由盒中的全壳转移。确实两端经条件期望各有一压缩到相应壳的因子，群不变函数投影后仍群不变。逆向取 (5) 下界所用的任意有限组有界 Lipschitz 磁窗柱函数。两个 germ 分别在这两条开环带的场资料中，因可从内外微移球面后取二次极限。光滑磁窗可在二次范数下用有限个盒的线性组合逼近。连续二点核 $|x-y|^{-2\Delta}$ 局部可积，故在固定紧支撑上这一逼近只须权函数在 $L^2$ 中稠密。

对每组固定盒，未量化的读数联合收敛，见 H (44.8)、§15.2 和 Theorem 44.3。具体地，盒指示函数用光滑上下包络逼近，对其差的二次矩由非负二点和连续极限控制。量化误差在每个固定坐标上随 $j(n)\to\infty$ 依概率消失，因为未量化读数紧。上述有限组测试经群平均后均可从轨道读出，逼近的 Gram 矩阵与交叉矩阵仍可传极限。因此第 $i$ 个奇异值的下极限至少为 $2^{-E_i}$。全壳比较再给一致可和尾部，故 (2)–(6) 均成立。求和时可删除概率为零的符号。

### 样本误差

若给出 $M$ 个独立的双端观测样本，不必假设最小符号概率有下界。取等大字母表 $a\le L_n$，缺项补零。对真实表及经验表均在两端独立施加

$$
 Q_\epsilon=(1-\epsilon)I+\epsilon\,\mathbf 1\mathbf 1^\top/a
$$

作平滑，$0<\epsilon<1$。它对应以概率 $\epsilon$ 重抽均匀符号。所有边际至少 $\epsilon/a$。若 $\epsilon\to0$，前述压缩比较仍成立，固定有界测试的误差只多 $O(\epsilon)$。记平滑后的真实、经验标准化表为 $C,\widehat C$，对每个 $i$，

$$
 \left|s_i(\widehat C)-s_i(C)\right|
 \le\|\widehat C-C\|_{\rm op}
 =O_{\mathbb P}\left(\frac{a}{\epsilon\sqrt M}\right)
 \quad\text{当}\quad \frac{a}{\epsilon\sqrt M}\to0 . \tag{7}
$$

联合频率表的 Frobenius 平方误差期望至多 $1/M$，两个边际的欧氏平方误差同样成立，左右乘 $Q_\epsilon$ 不增大这些误差。先用经验边际做共同的标准化，联合表差至多放大 $a/\epsilon$ 倍。再把真实表的两个边际因子换回去，各对角乘子离单位的算子范数至多是边际最大误差乘 $a/\epsilon$，且 $\|C\|_{\rm op}=1$，得 (7)。

因此取任意 $M(n)\to\infty$，$L_n\le M(n)^{1/4}$ 仍趋于无穷，$\epsilon=1/\max(2,\lfloor M(n)^{1/8}\rfloor)$，量化经验表**保留常数时的第三奇异值**依概率趋于 $2^{-E_2}$。这项表述假定能够获得相应自旋样本和定标数。它给出统计一致性，未控制临界抽样的混合时间或连续极限的系统误差。

## 低于三的一枚可见标量及其定量余量

这一节给 (3) 中 $x_1>2^{-6}$ 的独立加强。用二点 $|x-y|^{-p}$ 定标，$d=\Delta$，$p=2d$，$1/2<d<3/4$。对 $\mathcal H$ 中能量 $h_v<3$ 的单位正交本征基 $v$，定义

$$
 \langle v(\infty) X(x)X(y)\rangle=c_v|x-y|^{h_v-p}.
$$

除 H 的共形性、径向结构和格点四点收敛外，只再使用 [Ding、Song、Sun 的有号外场上界][DSS]。下证

$$
 \boxed{\displaystyle
 \sum_{h_v<p+47/48}|c_v|^2>10^{-7}p,\qquad
 \sum_{p+47/48\le h_v<3}|c_v|^2<\frac45p .} \tag{8}
$$

特别 $E_1<p+47/48<5/2$。两式只限制投影长度，均未断言该投影张成整个低能谱。

### 直线上两个配对之差

取单位向量 $e$ 与 $0<s<1$，记

$$
 C(s)=\operatorname{Cov}(X(se)X(-se),X(e)X(-e)).
$$

点式只表示分离配置的相关密度。四标负累积量的一半不大于任一配对乘积，见 H (2.5)，故

$$
 4ps\le (1-s)^{-2p}-(1+s)^{-2p}
 \le C(s)\le (1-s)^{-2p}+(1+s)^{-2p}. \tag{9}
$$

首项由二项展开。对两个径向对称的自旋对反演，H (35.1)–(35.3) 给 $C(s)$ 以正系数乘 $s^{h-p}$ 的展开。确实，把四点等比移到 $\pm\sqrt{s}e,\pm e/\sqrt{s}$，伸缩所得的 $s^{-p}$ 正好是反演外侧两点所需的权，故 $C(s)$ 就是内侧两点向量去掉真空后的模方。大于等于三的部分可由任何固定 $s_0\in(s,1)$ 处的总值控制。

说明 $h<3$ 范围中为何只剩标量。反足点对不变于绕 $e$ 旋转、把 $e$ 送到 $-e$ 的正旋转和空间反演。每个自旋 $\ell$ 的轴对称分量在第二种变换下乘 $(-1)^\ell$，因为其球谐是 Legendre 多项式。由 H §35.4 的旋转权界，$h<3$ 只需考虑 $\ell=0,2$。对空间反演偶的这两类，特殊共形生成元 $K_i$ 降能一并翻转空间反演奇偶，H Lemma 35.4 使其在这里为零。自旋二的初级态必须 $h\ge3$。具体地，取对称无迹基列 $Q_{ij}$，由 $P_i^*=K_i$、$[K_k,P_i]=2\delta_{ki}D-2J_{ki}$ 及 $\sum_i J_{ki}Q_{ij}=3Q_{kj}$，

$$
 \sum_j\left\|\sum_i P_i Q_{ij}\right\|^2
       =2(h-3)\sum_{ij}\|Q_{ij}\|^2.
$$

因此低于三的全部可见项都是标量初级态。其系数由三点规范直接给出，对 $s<s_0$ 有

$$
 C(s)=\sum_{h_v<3}|c_v|^2(4s)^{h_v-p}+R(s),\qquad
 0\le R(s)\le (s/s_0)^{3-p} C(s_0). \tag{10}
$$

### 第一球谐的有号场检验

以下推导以免把 (8) 的常数归于未声明的谱假设。令 $Y(n)=\sqrt3\,n_1$，$dn$ 为球面概率测度，$M=\int Y(n)X(n)\,dn$，$S$ 为原点磁点在单位球面上的预测。$M$ 由薄层平均取二次极限，$p<2$ 使角奇性可积。$S$ 由 H Lemma 35.3 及其前面的点预测恒等式给出，是能量 $d$ 的有界态。$V=SM$ 自旋偶且均值零。

对有限格点 $a,b$ 和任意实场方向 $f$，Ding、Song、Sun Corollary 1.3 表明 $\operatorname{Cov}_{tf}(\sigma_a,\sigma_b)$ 在 $t=0$ 处取最大。取二阶导得 $-\kappa_4(\sigma_a,\sigma_b,M(f),M(f))\ge0$。前两标分别以非负窗磨光后传极限，再置于 $0,\infty$。其余两标取任意有限个球面磁迹的有号线性组合，每个半径 $r$ 的磁迹带 $r^d$ 因子并以 $Y$ 加权。有限组不同半径先固定，重复半径用薄层逼近，Wick 上盖中角积分有界。第二点送到无穷时乘以其位置模长的 $p$ 次幂，交叉配对也受同一积分上盖。所得负四阶累积量在对数半径上为平移不变的正定核。令 $T_t=e^{-tD}$，对 $t\ge0$ 其值为

$$
 H_1(t)=\langle M,T_t M\rangle-e^{dt}\langle V,T_t V\rangle. \tag{11}
$$

确实，取两半径 $e^{-t},1$，原点和无穷远分别投到两面，内侧预测多出 $e^{dt}$。原点或无穷远同单个球谐的配对都为零。正定性是 $H_1(|t|)$ 的核性质，不能逐个 $t$ 取正号。两项均按正指数衰减，第二项用 H Lemma 35.3 的非真空偶谱下盖 $2d$。

设
$$
 b_k(u)=\frac{(u)_{k+1}(u-\frac12)_k}{(3/2)_{k+1}k!},
 \qquad B_k(h)=\frac{b_k(h/2)^2}{b_k(h)},
 \qquad L(z)=\frac{z}{z^2+25},
$$
其中 $(u)_k$ 为升阶乘。球谐积分给

$$
 \frac12\int_{-1}^1 z(1-2rz+r^2)^{-u}\,dz
      =\sum_{k\ge0} b_k(u)r^{1+2k},\qquad |r|<1. \tag{12}
$$

例如用 $z=-\tfrac12\partial_z(1-z^2)$ 分部积分，再按 $r$ 展开。将权 $(1-z^2)dz$ 归一后偶矩为 $(1/2)_j/(5/2)_j$，有限二项卷积
$\sum_{j=0}^k(-k)_j(u+1+k)_j/((5/2)_j j!)=(-1)^k(u-1/2)_k/(5/2)_k$
给所示系数。球谐加法式将 (12) 左侧识别为两个 $Y$ 的球面积分。于是 $\langle M,T_t M\rangle=\sum_k b_k(d)e^{-(d+1+2k)t}$。

对标量 $v$ 令 $[v(x)]$ 为球内插入预测到单位球面的向量。二点与三点的反演公式为

$$
 \langle[v(x)],[v(y)]\rangle=(1-2x\cdot y+|x|^2|y|^2)^{-h_v},\qquad
 \langle[v(x)],SX(n)\rangle=c_v(1-2x\cdot n+|x|^2)^{-h_v/2}.
$$

第二式按角积分读，见 H §§35–36 的球面条件独立与初级态协变。投到 $Y$，比较两式中 $r^{1+2k}$ 的系数，得 $V$ 在能量 $h_v+1+2k$ 的相应平移后裔上的投影平方为 $|c_v|^2 B_k(h_v)$。详言之，向量 $\int Y(n)[v(rn)]\,dn$ 的不同次数系数两两正交，模方为 $b_k(h_v)$，这是对两半径的 Gram 核逐项用 (12) 的结果。与 $V$ 配对的相应系数是 $c_v b_k(h_v/2)$。不同正交初级态给出相互正交的向量族，因其二点为零。对 (11) 在频率 $5$ 取 Fourier 变换，$e^{-z|t|}$ 的变换值为 $2L(z)$，舍去未列的非负谱权，得

$$
 \sum_{h_v<3}|c_v|^2\sum_{k\ge0} B_k(h_v)L(h_v+1+2k-d)
      \le \sum_{k\ge0} b_k(d)L(d+1+2k). \tag{13}
$$

### 有理证书

对 $h>1$，$B_k(h)/h$ 非减。除首因子外各因子均形如 $(h/2+j)^2/(h+j)$ 或 $(h/2-1/2+j)^2/(h-1/2+j)$ 乘正常数。又 $h L(h+c)$ 对 $c>0$ 严格增。因此 (13) 左侧中 $h_v\ge p+47/48$ 的每个系数可用 $h=2d+47/48$ 的对应系数下盖。

将 $d\in[1/2,3/4]$ 平分为 48 段 $[a,b]$。右侧取 $b_k(b)$ 及 $L$ 在输入区间的最大值。由
$$
 R_k(u)=\frac{(u+1+k)(u-1/2+k)}{(5/2+k)(1+k)}
$$
有 $b_{k+1}(u)=b_k(u)R_k(u)$，且 $R_k(b)\le(k+1)/(k+2)$，后式代入 $b=3/4$ 通分即得。因此 $k\ge12$ 的右尾至多 $\frac{13}{24} b_{12}(b)$，用 $L(d+1+2k)\le1/(2k)$ 及望远镜和。左侧取 $h=2a+47/48$，$L$ 在相应区间取两端较小值，只留 $k<12$。下列代码全部使用有理数，逐段给出右侧上盖 $U$ 和左侧系数下盖 $V_0$，验证 $U<(4/5)(2a)V_0$，即 (8) 第二式。

```python
from fractions import Fraction as F

def ratio(x, k):
    return (x+1+k)*(x-F(1, 2)+k)/((F(5, 2)+k)*(1+k))

def L(x):
    return x/(x*x+25)

for i in range(48):
    a, b = F(96+i, 192), F(97+i, 192)
    h = 2*a + F(47, 48)
    g, B = 2*b/3, h/6
    U, V0 = F(0), F(0)
    for k in range(12):
        U += g*L(max(1+a+2*k, min(1+b+2*k, F(5))))
        V0 += B*min(L(h+1+2*k-b), L(h+1+2*k-a))
        B *= ratio(h/2, k)**2/ratio(h, k)
        g *= ratio(b, k)
    U += g*F(13, 24)
    assert 5*U < 8*a*V0

assert F(119, 100)**4 > 2
assert 2**12*F(1, 10**7) + F(4, 5)*F(119, 100) + (F(64, 27)+F(16, 25))/64 < 1
```

最后取 $s=2^{-14}$、$s_0=1/4$，记 $A=\sum_{h_v<p+47/48}|c_v|^2$。用 (9)–(10) 除以 $4ps$，以及 $h_v\ge p$、$2-p>1/2$，得到

$$
 1\le 2^{12}\frac A p+\frac45\,2^{1/4}
     +\frac1{64}\left(\frac{64}{27}+\frac{16}{25}\right).
$$

有理证书最后两行遂给 $A>10^{-7}p$，即 (8) 第一式。这个界与 $p$ 的具体数值无关，也未使用数值共形自举的数据。

## 热维数的统一上界

同一方法在低 $p$ 时可配合交叉方程。仍取 $p=2d$。下证

$$
 1<p\le \frac{11}{10}
 \quad\Longrightarrow\quad
 \sum_{h_v<19/10}|c_v|^2>\frac1{3000}. \tag{14}
$$

若另取 [Goel 的临界指数预印本][WK] Remark 1.4 与 Proposition 3.29 证明中的 $E\le3-p$ 作输入，则对所有 $1<p<3/2$ 均有

$$
 \boxed{E_1<\frac{19}{10}.} \tag{15}
$$

确实，$E$ 为最低正的翻号偶能量，其标量可见性见 [Goel v1][Goel] Proposition 3.1，故 $E_1=E$。后一个比较只须在 $p>11/10$ 时使用。其来源是若有序侧磁化 $m(t)=t^{\nu p/2+o(1)}$，$\nu=1/(3-E)$，则均场下界 $m(t)\ge c\sqrt t$ 迫使 $\nu p\le1$。因此 (15) 也给 $\nu<10/11$，这项推论同样依赖以上温度公式。(14) 不用温度方向的任何资料。

**交叉方程。** 仍用直线上四点比 $f(z)$ 和 $z=4\rho/(1+\rho)^2$，于是 $f(z)-1=(4\rho)^p C(\rho)$。在 $z=1/2$ 置 $\rho_* =3-2\sqrt2$，$q_*=4\rho_*$，$u=p/\sqrt2$。由 $f'(1/2)=2p f(1/2)$ 与 $\partial_z\log\rho=2\sqrt2$，有 $\rho_*\partial_\rho f=uf$。故

$$
 \begin{aligned}
 \sum_{h_v<3}(3-h_v) q_*^{h_v}|c_v|^2
   &\ge 3(f-1)-\rho_*\partial_\rho f\\
   &\ge (3-u)(1-2^{-p})-u . \tag{16}
 \end{aligned}
$$

第一步由 (10) 的正谱展开，丢掉的能量 $h\ge3$ 均带非正因子 $3-h$。在 $\rho_*$ 的求导可由比较稍大 $\rho<1$ 的展开得到。第二步用 $f(1/2)\ge2-2^{-p}$。末式在 $p\in[1,11/10]$ 上递减，因为导数至多 $(3/2)(\log 2-1/\sqrt2)<0$。

**有理估计。** 令 $L_{13}(x)=x/(x^2+169)$。在 (13) 中改用频率 $13$，其证明不变。右侧各项在 $d\in[1/2,11/20]$ 递增，因为 $b_k(d)/d$ 非负非减而 $d L_{13}(d+c)$ 对 $c>0$ 递增。左侧 $h_v\ge19/10$ 的系数如下界证书所示，可先取 $h_v=19/10$，再在 $d$ 的两个端点取较小值。使用与 (13) 后相同的递推和尾估计，得到

$$
 \sum_{19/10\le h_v<3}|c_v|^2<756/1000. \tag{17}
$$

在 (16) 第一行，所有 $h_v\ge p>1$，故 $h_v<19/10$ 部分的单个权重 $(3-h_v)q_*^{h_v}$ 小于二，其余权重至多 $(11/10)q_*^{19/10}$。由 (16)–(17) 得 (14)。下面是整个有理比较，沿用上文的函数 $\mathrm{ratio}$ 与分数类型 $F$。

```python
def L13(x):
    return x/(x*x+169)

a,b,h=F(1,2),F(11,20),F(19,10)
g,B=2*b/3,h/6
U,V0=F(0),F(0)
for k in range(80):
    U+=g*L13(b+1+2*k)
    V0+=B*min(L13(h+1+2*k-b),L13(h+1+2*k-a))
    B*=ratio(h/2,k)**2/ratio(h,k)
    g*=ratio(b,k)
U+=g*F(81,160)
assert U<F(756,1000)*V0
z=F(141421,100000)
y=F(46652,100000)
q=F(4892,10000)
assert z*z<2 and y**10*2**11>1 and (12-8*z)**19<q**10
u=F(11,10)/z
assert (3-u)*(1-y)-u > 2*F(1,3000)+F(11,10)*q*F(756,1000)
```

## 三阶交叉泛函的改进

三阶交叉可进一步给出

$$
 1<p\le\frac98\quad\Longrightarrow\quad
           \boxed{\displaystyle\sum_{h_v<15/8}|c_v|^2>\frac1{1500}} .
 \tag{18}
$$

与上节相同，若另用 [Goel][WK] 的 $E\le3-p$ 处理 $p>9/8$，则整个范围内

$$
 E_1<15/8,\qquad \nu<8/9 . \tag{19}
$$

第二项还用 $\nu=1/(3-E_1)$。以下只证 (18)。

### 一套同时用于交叉与有号场的谱权

把 $f$ 扩成平面四点比
$f(z)=|z|^p\langle X(0)X(z)X(1)X(\infty)\rangle$。取 $z=r e^{i\theta}$，$0<r<1$。此处 $r=|z|$，与 (10) 的反足点参数不同。设 $Y$ 是角阶 $\ell$ 的实单位球谐，$M_Y=\int Y(n)X(n)\,dn$，$V_Y=SM_Y-\mathbf E[SM_Y]$。记
$w_{\lambda,\ell}=\|\mathbf1_{\{\lambda\}}(D)V_Y\|^2$，由转动不变性与同阶具体球谐无关。则

$$
 f(z)=1+\sum_{\lambda>0,\ell}(2\ell+1)w_{\lambda,\ell}
                       r^\lambda P_\ell(\cos\theta). \tag{20}
$$

事实上原点与无穷远分别预测到内、外球面，每端得到一个 $S$ 乘磁迹，内端的尺度由 $r^p$ 抵消。用径向传递和球谐加法公式即得 (20)。也可先从球内逼近磁迹。角谐级数在固定 $r<1$ 处绝对收敛，因为对齐时由两端作反射配对，所有平方项之和就是分离点四点密度减真空。由此和旋转权 $\ell\le\lambda$，在 $0<r<1$ 的紧子区间可逐项取任意固定阶导数。

令
$$
 b_{\ell,k}(x)=\frac{(x)_{\ell+k}(x-1/2)_k}{(3/2)_{\ell+k}k!},
 \qquad B_{\ell,k}(h)=\frac{b_{\ell,k}(h/2)^2}{b_{\ell,k}(h)},
 \qquad L_{10}(x)=\frac{x}{x^2+100}.
$$

把 (12) 的 $z$ 换成 $P_\ell(z)$，右侧对应为 $\sum_k b_{\ell,k}(u) r^{\ell+2k}$。由 Rodrigues 公式分部积分 $\ell$ 次，权 $(1-z^2)^\ell$ 的归一偶矩是 $(1/2)_j/(\ell+3/2)_j$，套用同一有限卷积即得。因此 (13) 的推导给两件事。

* 每枚标量 $v$ 在 $w_{h_v+\ell+2k,\ell}$ 中贡献 $|c_v|^2 B_{\ell,k}(h_v)$。以下保留 $h_v<3$ 的所有这些项。其余正谱权来自与上述标量及其后裔正交的部分。
* 在有号场检验中对每个 $\ell$ 取频率 $10$，保留 (11) 的全部谱权，有
  $$
  \sum_{\lambda>0} w_{\lambda,\ell}L_{10}(\lambda-d)
   \le U_\ell(d):=\mathbf 1_{\ell=0}L_{10}(d)
         +\sum_{k\ge0}b_{\ell,k}(d)L_{10}(d+\ell+2k). \tag{21}
  $$
  $\ell=0$ 时，同零点、无穷远分别配对的两个项中，一个抵消真空，另一个为 $e^{-d|t|}$，故有右侧首项。

剩余正谱权的支撑满足

$$
 \lambda\ge3,\qquad \lambda\ge\ell+1,\qquad
                   \ell=1\ \Longrightarrow\ \lambda\ge4. \tag{22}
$$

为证，在每一能级中取所有 $K_i$ 的共同核，正交补由低一能级上各 $P_i$ 的像张成，如 H §35.4。反复下降即得初级态与其平移后裔分解。自旋 $j\ge1$ 的初级态能量至少 $j+1$。对称无迹极化 $T_{iI}$ 满足 $\sum_i J_{ki}T_{iI}=(j+1)T_{kI}$，因首指标贡献二，其余每个贡献一，取迹项消失。和 (10) 前相同的散度平方即给下盖。标量初级态的正偶能量至少 $p>1$。每次平移增能一，角阶最多加一，故 $\lambda\ge\ell+1$。奇自旋或空间反演奇的初级态不能与相同自旋场的两点配对，因将初级态置在无穷远后，两点只提供一条无向轴。三点函数恒零时全部后裔的配对也为零。剔除 $h_v<3$ 的标量族后，剩下可见初级态的能量至少为三，角阶一至少还要一次平移。由此得 (22)。

### 交叉多项式

取以下有理数

$$
 A=\frac{2407}{2400},\quad B=\frac{407}{400},\quad
 C=\frac{223}{75},\quad F=\frac{1593}{1600},\quad
 \delta=\frac{167}{20},\qquad
 k_0=\frac{111}5,\ k_2=\frac{181}{10},\ k_3=3
$$

且其余 $k_\ell=0$。写 $y=\lambda-p$，$L=\ell(\ell+1)$，定义

$$
 W_p(\lambda,\ell)=Ay^3-B(\lambda^2-p^2)+Cy-\delta-F(y-2)L .
$$

由交叉方程 $|1-z|^p f(z)=|z|^p f(1-z)$，

$$
 \delta f(1/2)+ W_p(0,0)
   +\sum_{\lambda>0,\ell} (2\ell+1) w_{\lambda,\ell}
           2^{-\lambda} W_p(\lambda,\ell)=0 . \tag{23}
$$

核对系数。写 $z=(1+t)/2$，则 $|1-t|^p f((1+t)/2)$ 在 $t\mapsto-t$ 下不变。对 $P_\ell(\cos\theta)$ 的有限 Fourier 展开，各频率 $m$ 的系数和为一，奇矩为零，二阶矩为 $L/2$，最后一式由 $P_\ell'(1)=L/2$ 得出。对一项去掉 $2^{-\lambda}$ 后只须取

$$
 (1-t)^{p/2}(1+t)^{(\lambda+m)/2}
 (1-\bar t)^{p/2}(1+\bar t)^{(\lambda-m)/2}.
$$

平均 $m$ 后，$t$、$t^2\bar t$、$t^3$ 的系数分别为

$$
 \frac y2,\qquad
 \frac{y^3-yL/2-2y(\lambda+p)+L}{16},\qquad
 \frac{y^3+3yL/2-6y(\lambda+p)-3L+8y}{48}.
$$

依次乘 $99/10,20,-593/50$ 相加正好为 $W_p+\delta$，故得 (23)。

置
$$
 R_p(\lambda,\ell)=2^{-\lambda}W_p(\lambda,\ell)
                    + k_\ell L_{10}(\lambda-d).
$$

由 (21)、(23) 与 $f(1/2)\ge2-2^{-p}$，

$$
 \sum_{\lambda>0,\ell}(2\ell+1)w_{\lambda,\ell}R_p(\lambda,\ell)
 \le -\left[W_p(0,0)+\delta(2-2^{-p})
          -\sum_\ell(2\ell+1)k_\ell U_\ell(d)\right]<-\frac1{200}. \tag{24}
$$

最右的不等式只需查 $p=9/8$。确实 $W_p(0,0)+\delta(2-2^{-p})$ 的导数为 $-3Ap^2+2Bp-C+\delta(\log 2)2^{-p}$，在 $p\ge1$ 为负。每个 $U_\ell(d)$ 在所需区间递增，因 $b_{\ell,k}(d)/d$ 在 $\ell+k>0$ 时非减，其余只须 $L_{10}(d)$ 递增。端点的有理估计见下。

### 谱权的符号

先证满足 (22) 的 $R_p$ 非负。在 $\lambda\ge3,\ L\le\lambda(\lambda-1)$ 上，
$$
 \partial_p W_p=-3Ay^2+2Bp-C+FL<0,\qquad
 \partial_\lambda W_p=3Ay^2-2B\lambda+C-FL>0 .
$$
代入 $p=9/8$、$L=\lambda(\lambda-1)$ 逐项看二次多项式在 $\lambda=3$ 的符号及其后的单调性即可。若 $\lambda=5+x\ge5$，$W_p$ 可从下方以同一代入估计，所得为

$$
 \frac{16899}{409600}
 +x\left(\frac7{960}x^2-\frac{2381}{12800}x
                   +\frac{38797}{30720}\right)>0 .
$$

括号内判别式为负。若 $3\le\lambda<5$，只须检查 $\ell=0,1,2,3$。在各角阶最小的允许 $\lambda$、最大 $p$ 处检查 $2^\lambda R_p$ 即可，因为此区间的 $L_{10}(\lambda-d)$ 随 $\lambda$ 增大并随 $p$ 减小。

对 $15/8\le h<3$ 的标量，需检查的量为

$$
 \sum_{\ell,k\ge0} (2\ell+1) B_{\ell,k}(h)\,
                 2^h R_p(h+\ell+2k,\ell). \tag{25}
$$

除 $(\ell,k)=(0,0),(1,0)$ 外均满足 (22)。保留 $\ell+2k\le16$ 足以得到正下界。说明何以只在 $h=15/8$ 处估计。对非负各项 $B_{\ell,k}(h)$ 随 $h$ 非减，$W_p$ 随 $\lambda$ 递增，且 $2^h L_{10}(h+c)$ 在这里递增，对每个固定 $h$ 只须在 $d=1/2,9/16$ 中取较小的 $L_{10}$。前两项的 $W_p$ 也随 $p$ 减小、随 $\lambda$ 增大，这由上述两个导数在 $\ell=0,\lambda\ge15/8$ 和 $\ell=1,\lambda\ge23/8$ 直接核算。第一项 $B_{0,0}=1$。第二项 $3B_{1,0}=h/2$，故还要检查 $h W_p(h+1,1)$ 的导数非负。以 $p=9/8$ 代入该导数得到下界，其值在 $h=15/8$ 已经为正，此后因 $W_p$ 的一阶和二阶 $\lambda$ 导数都为正而递增。

对 $p\le h<15/8$ 的标量，仍只有上述前两项可能为负。$W_p(\lambda,0)\ge-\delta$ 对 $\lambda\ge p$ 成立，因为 $\partial_\lambda W_p(\lambda,0)\ge C-2Bp-B^2/(3A)>0$。且 $W_p(h+1,1)\ge W_p(h+1,0)$。故在 (24) 左侧每枚此类标量的全部贡献至少为
$$
 -\left(\frac12+\frac{h}{8}\right)\delta |c_v|^2
 \ge -\frac{3\delta}4 |c_v|^2 .
$$
合用 (24) 即得 (18)。

### 有理端点计算

下面先核对 (22) 中的四个低角阶和 (25) 的有限和，再核对 (24)。估算 $U_\ell$ 的尾部时对 $\ell=0,2,3$ 用
$$
 \frac{b_{\ell,n+1}(d)}{b_{\ell,n}(d)}
 =\frac{(d+\ell+n)(d-1/2+n)}{(3/2+\ell+n)(n+1)}
 \le \frac{n+1}{n+2}.
$$
把 $d=9/16$ 代入并通分即可验证。因此从 $n=48$ 起的尾部至多为 $\frac{49}{96} b_{\ell,48}(d)$。

```python
from fractions import Fraction as F
from math import prod, factorial

p = F(9, 8)
d = p/2
h = F(15, 8)
a, b, c, e = F(2407,2400), F(407,400), F(223,75), F(1593,1600)
delta = F(167,20)
k = {0:F(111,5), 2:F(181,10), 3:F(3)}

def W(t,l):
    return a*(t-p)**3-b*(t*t-p*p)+c*(t-p)-delta-e*(t-p-2)*l*(l+1)

def D(t,l):
    return 3*a*(t-p)**2-2*b*t+c-e*l*(l+1)

def L(t): return t/(t*t+100)
def poch(x,n):return prod(x+j for j in range(n))
def B(x,l,n):
    return poch(x,l+n)*poch(x-F(1,2),n)/(poch(F(3,2),l+n)*factorial(n))

for l in range(4):
    t=3+l%2
    assert D(t,l)>0 and W(t,l)/2**t+k.get(l,0)*L(t-d)>0
assert D(h,0)>0 and W(h+1,1)+h*D(h+1,1)>0
assert F(3667,1000)**8 < 2**15
v=F(0)
for j in range(17):
    for n in range(j//2+1):
        l=j-2*n
        coeff=B(h/2,l,n)**2/B(h,l,n)
        duty=W(h+j,l)/2**j + F(3667,1000)*k.get(l,0)*min(L(h+j-F(1,2)),L(h+j-d))
        v+=(2*l+1)*coeff*duty
assert v > 0
assert F(459,1000)**8*2**9 > 1
y = W(0,0) + delta*(2-F(459,1000))
for l in k:
    u = L(d) if l == 0 else F(0)
    g = B(d,l,0)
    for n in range(48):
        u += g*L(d+l+2*n)
        g *= (d+l+n)*(d-F(1,2)+n)/((F(3,2)+l+n)*(n+1))
    u += g*F(49,96)
    y -= (2*l+1)*k[l]*u
assert y > F(1,200)
```

## 磁维数的显式下界

还有一项不依赖温度公式的限制。它只使用 H Proposition 2.2、分离点极限与球面表示，以及普通的 Wick 和切换不等式。设 $p=2\Delta$，则

$$
                       \boxed{p-1>10^{-6}.} \tag{26}
$$

以下反设 $p=1+\varepsilon$，$0<\varepsilon\le10^{-6}$，仍用单位二点振幅。对四个分离点，记三个配对乘积为 $P_i$，定义

$$
 J=-\tfrac12\kappa_4,\qquad \psi=(P_1P_2+P_2P_3+P_3P_1)^{1/2}.
$$

比值 $J/\psi$ 是 Möbius 不变量。分母的选择使其在一对点趋近时具有介于普通配对和有界量之间的奇性。

### 规则四面体下界

先在单位三维球面 $\mathbb S^3\subset\mathbb R^4$ 上写二点为 $G(u,v)=|u-v|^{-p}$，用弦距和球面概率测度 $\omega$。这只是立体投影换坐标。取四个单位向量 $x_i$ 构成规则四面体，$x_i\cdot x_j=-1/3$（$i\ne j$）。对 $u,v$ 记 $a_i(u)=G(x_i,u)$，$H_{ij}(u,v)=a_i(u)a_j(v)+a_i(v)a_j(u)$。H (2.13) 给

$$
 \left(\int w(u)\prod_i a_i(u)\,d\omega(u)\right)^2
 \le J\sum_{ij|kl}
       \iint w(u)w(v) G(u,v)^2 H_{ij}(u,v)H_{kl}(u,v)\,d\omega(u)d\omega(v)
 \tag{27}
$$

其中求和取任意两个不同配对。说明传递。先在欧氏空间取远离四点的紧支连续权，把 H 的格点权取为该权的格胞质量。两侧的磁单位相同。四个根与权保持正距，剩下的平方二点核可用 H 的 $|u-v|^{-2p_+}$ 控制，$p_+<3/2$，故极限可取。立体投影时若二点多乘两端各自的 $\lambda$，则 $J$ 多乘四个根的因子之积，把测度 $w\,d\omega$ 吸收每个积分点的四次反权即可保持 (27)。故可将权选为 $w=1/\prod_i a_i$，先避开根及投影极点再单调穷尽。

此时左端是一，右端乘 $J$ 的因子由八项组成。每项为 $G(u,v)^2$ 乘 $|u-x_i|^p|u-x_j|^p|v-x_k|^p|v-x_l|^p$ 的积分，四个指标各用一次。设 $I_p=\iint G(u,v)^2\,d\omega(u)d\omega(v)$。以这个核归一化后的联合律的两边际均为 $\omega$。所以 Cauchy–Schwarz 给每项至多

$$
 I_p\,4^{2\varepsilon}
       \int |u-x_i|^2 |u-x_j|^2\,d\omega(u)
       =\frac{11}3 I_p\,4^{2\varepsilon}.
$$

末式用 $\int uu^\top\,d\omega=I_4/4$。弦距密度为 $(2/\pi)r^2\sqrt{1-r^2/4}$，故 $I_1=1$，而 $I_p-I_1\le(2/\pi)\int_0^1(r^{-2\varepsilon}-1)\,dr\le 3\varepsilon$。四面体上 $\psi=\sqrt3(8/3)^{-p}$，从而

$$
              m:=\sup\frac J\psi
 \ \ge\ \frac{3(8/3)^p}{88\sqrt3\,I_p\,4^{2\varepsilon}}
 \ >\ \frac{52}{1000}.                                      \tag{28}
$$

### 最大点处的曲率

经 Möbius 变换把三点固定为边长一的等边三角形 $y_1,y_2,y_3$，余点记作 $x$。这可先把一点送至无穷远，再用相似变换移动另两点，最后逆用同一操作。记 $r_i=|x-y_i|$，于是 $P_i=r_i^{-p}$。以三角形中心为心、半径 $1/\sqrt3$ 的球反演固定三个 $y_i$，故取上确界时可将 $x$ 限于此闭球。$0\le J\le\min_i P_i$ 使比值在三个碰撞点连续补零。最大值在一个分离构形取得，也是全空间的局部最大。这里记空间 Laplace 算子为 $\mathscr L$。在该点

$$
                       -\mathscr L J\ge m(-\mathscr L\psi).    \tag{29}
$$

重排令 $r_1\le r_2\le r_3$，写 $r=r_1$，$z=r_3$，$a=r_1/z$，$b=r_2/z$，$S_t=1+a^t+b^t$，$D_0=1+a^3+b^3-ab$。几何给出

$$
 0<a\le b\le1,\qquad 1/3\le b,\qquad
 1/\sqrt3\le z\le 2/\sqrt3,\qquad z^2 S_2\le2 .
$$

最后一个界由三点距离平方和为一加上三倍到中心的距离平方得出；$2r_2\ge1$ 给 $b$ 的下界。定义 $\theta_i=r_i^p/\sum_j r_j^p$，$\alpha_i=(1-\theta_i)/2$。直接微分，

$$
 \begin{aligned}
 r^p\psi^2&=\frac{S_p}{(b z)^p},\\[2mm]
 -r^2\frac{\mathscr L\psi}{\psi}
   &=-p(p-1)\sum_i\alpha_i\,\frac{r^2}{r_i^2}
       +\frac{p^2}{4 b^2 z^2 S_p}
        \left(S_{p+2}-(ab)^p\frac{S_{2-p}}{S_p}\right).
 \end{aligned}                                                  \tag{30}
$$

例如置 $u_i=(x-y_i)/r_i^2$，则 $\nabla\log\psi=-p\sum_i\alpha_i u_i$。二阶项中 $|u_i-u_j|^2=1/(r_i^2r_j^2)$ 的系数为 $p^2(\theta_k-\theta_i\theta_j)/4$，即得第二式。对任意 $0\le t\le1$ 和 $|q-1|\le10^{-6}$，$|t^q-t|\le10^{-6}$，由 $\sup_t t^q|\log t|=1/(e q)$。因此括号内至少 $D_0-6\cdot10^{-6}$，且 $D_0\ge 1+a^3-a>3/5$。用 $S_p\le S_1\le3$ 和 $z^2\le4/3$，得到

$$
 -r^2\frac{\mathscr L\psi}{\psi}\ge
       \frac{999}{1000}\frac{D_0}{4b^2 z^2 S_1},\qquad
 r^p\psi^2\ge\frac{999}{1000}\frac{S_1}{bz}.                       \tag{31}
$$

### 从二阶磁后裔估计 Laplace 算子

取 $l=3/4$，以 $x$ 为球心、$R=l r$ 为半径作径向内积。记 $S$ 为单位球面上的中心磁点，$P_\mu$ 为平移生成元。二点核的球面平均中 $s^2$ 次系数为 $b_{0,1}(d)=p(p-1)/6$。它是 $\frac16\sum_\mu P_\mu^2 S$ 的模方，因 $\int n_\mu n_\nu\,dn=\delta_{\mu\nu}/3$。所以

$$
               \left\|\sum_\mu P_\mu^2 S\right\|^2=6p(p-1).
$$

置
$Y=X(y_1)X(y_2)X(y_3)-\sum_i X(y_i)$。这里各项均作球外点列的径向向量，保留原坐标的场单位。等边条件使 $\langle X(x)Y\rangle=-2J$。求导时固定上述球，在中心附近移动内插入。由 Cauchy–Schwarz，

$$
 |\mathscr L J|\le\frac{\sqrt{6p(p-1)}}{2R^{2+d}}\,\|Y\| .            \tag{32}
$$

为控制 $\|Y\|$，将三个外点反演入球，写 $H_{ij}$ 为原第 $i$ 个外点与反演第 $j$ 个点的二点配对（含反演权）。此处 $H$ 只表示这一张矩阵，与 (27) 中的四行记号独立。由反演公式，

$$
 H_{ij}=\left[\frac R{\sqrt{(r_i^2-R^2)(r_j^2-R^2)+R^2|y_i-y_j|^2}}\right]^p.
$$

记 $\mathrm{per}\,H=\sum_{\pi\in S_3}\prod_i H_{i,\pi(i)}$。三点列自身的模方由六点 Wick 上盖为 $\mathrm{per}\,H+\sum_{ij}H_{ij}$，其中一条跨球配对时另两条边权各为一。三点列与第 $j$ 个单点的配对是 $\sum_i H_{ij}-2J_j$，这里 $J_j$ 是含反演权的四点负半累积量，故 $0\le J_j\le\min_i H_{ij}$。单点和的模方是 $\sum_{ij}H_{ij}$。展开抵消得

$$
 \|Y\|^2\le \mathrm{per}\,H+4\sum_j\min_i H_{ij}
                           \le \mathrm{per}\,H+12.                 \tag{33}
$$

第二步用非对角元 $H_{ij}\le1$。抵消的用处是 $r\to0$ 时可避免单独支付 $H_{11}$。

再设 $k=l/(1-l^2)=12/7$。对所有指标有 $H_{ij}\le(kr/(r_ir_j))^p$。恒等排列及交换二、三的排列每项至多 $(k^3a/(b^2z^3))^p$。交换一、二及交换一、三的两项分别至多 $(ka/z)^p,(ka/(b^2 z))^p$。另两个循环每项至多一。各底数小于 $1000$，故 $p$ 次幂至多为原数的 $1.001$ 倍。由此

$$
 \|Y\|^2\le 1.001\left[\frac{2k^3a}{b^2z^3}
                        +\frac{ka(1+b^{-2})}{z}+14\right].        \tag{34}
$$

### 二元有理比较

将 (28)–(34) 合用，注意 $R^{4+p}=l^{4+p} r^{4+p}$，$l^{p-1}>0.999$。设 $T=2/(1+a^2+b^2)$，则 $z^2\le T$ 且 $z<6/5$。代入得到

$$
 \varepsilon\ge
 \frac{4\,(52/1000)^2 l^5 (99/100) D_0^2}
 {96 S_1\left[2k^3a b^3 T+k a(b^3+b^5)T^2+(84/5)b^5 T^2\right]} .
 \tag{35}
$$

右侧在整个三角形 $0<a\le b\le1$ 严格大于 $10^{-6}$，矛盾。下列有理比较用 $32$ 等分区间，$a,b$ 在代码中为所在小格的上端，$u,v$ 为下端。取分子的下盖和分母的上盖即可。

```python
from fractions import Fraction as F
N=32
l=F(3,4)
k=F(12,7)
for i in range(1,N+1):
    for j in range(i,N+1):
        a, b = F(i,N), F(j,N)
        u, v = F(i-1,N), F(j-1,N)
        ds = 1+u**3+v**3-a*b
        sz = 1+a+b
        z2 = 2/(1+u**2+v**2)
        q = 2*k**3*a*z2*b**3+k*a*(b**3+b**5)*z2**2+F(84,5)*z2**2*b**5
        assert ds>0
        assert 4*F(52,1000)**2*l**5*F(99,100)*ds**2 > F(96,10**6)*sz*q
```

## 解释边界

证明 (3) 只需在所有充分大的 $n$ 上取得共同正裕量。也可只沿一条趋于无穷的 $n$ 子列证明同一严格裕量，因为 (2) 已给全极限。上面的 $O_m(n^{-\eta})$ 只负责有理化，未给 (5) 的有效速度。尚不能以一次有限盒计算声称 (G) 成立。

[H]: https://hexagonmath.org/pdf/2612.02399v2
[Goel]: https://hexagonmath.org/pdf/2612.03280v1
[DSS]: https://arxiv.org/pdf/2107.09243#page=2
[WK]: https://hexagonmath.org/pdf/2612.04100v1#page=28
