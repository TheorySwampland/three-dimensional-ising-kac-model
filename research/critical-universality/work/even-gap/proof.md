# 无序双簇的端点估计与第二偶能级

## 问题和进度

设 $\mathcal S(r,R)$ 为下节式 (2) 左侧在两端原自旋律 $L^2$ 单位球、翻号偶且立方不变条件下的上确界。问题是能否取 $\eta>0$ 使 $\mathcal S(r,R)\le C(r/R)^{3+\eta}$。记 $\Delta$ 为磁维数，$e,E_2$ 为径向空间去真空偶立方不变部分按重数排列的前两项。以下采用本研究单元列出的最近邻输入，各节注明具体出处。**尚未证明 $E_2>3$。**

最直接的归约在 [norm.md](norm.md) 和 [coin.md](coin.md)。对整个单位球，任意 $\epsilon>0$ 有
$$
 c_\epsilon(r/R)^{E_2+\epsilon}
 \le\mathcal S(r,R)\le C_\epsilon(r/R)^{E_2-\epsilon}.
$$
取 $R=\lfloor Lr\rfloor$ 先令 $r\to\infty$，上下极限均与 $L^{-E_2}$ 同阶。指数没有数值假设。原无序标记律上，每端各抽一个公平符号，采用一次固定的通用窗和本端独立赋色。[式 (3)](norm.md#结论) 将整个单位球的上确界与 $k(2\Pr(I=J)-1)$ 双向比较，允许加上 $O(L^{-3-\zeta})$。这个实验不用预先知道任何谱值。若 $E_2\le3$，比较量的首系数严格正，包含磁对看不见的态。剩下要证明的是，该概率偏差乘 $k$ 后沿某列倍率为 $o(L^{-3})$，极限次序见该式。

以下各项可以独立使用。

* 本文式 (1) 给出端点同阶矩及混合矩。式 (10) 另把问题化为一个只按簇对计数的事件混合估计。
* [arm.md](arm.md) 证明两域贯穿且其中一域另有一枚分量的原格上界 $\sqrt{(r/R)^3 P(r,R)}$ 乘常数。[mixing.md](mixing.md) 由分尺度截断得到两端**完整限制划分**连同无序标记的全变差幂衰减。可取任意 $0<\delta<\min(\omega,(3-e)/2)$，$\omega$ 是已知双副本秩一收缩的余幂。此处一般达不到所需的 $3-e$。
* [translation.md](translation.md) 对任意阶立方平均平移差证明原格一致的 $L^1$ 双线性界，指数可取任意 $3<q<2+2\Delta$。二次平移差提高到任意 $3<q<e+2$。[shape.md](shape.md) 证明后一个上确界最优。并在原标记律下从每枚簇每端抽一站，扣除内端的距离信息后，立方平均联合密度的相关部分变差范数恰为 $c_*L^{-2}+o(L^{-2})$，$c_*>0$。乘回 $k$ 严格跨三。
* [overlap.md](overlap.md) 在原标记律中使用类型场。一个二阶球谐的奇读数乘回 $k$ 后严格跨三，两个这种读数的同端乘积足以检出全部低态。[bit.md](bit.md) 则在每端增加一枚辅助自旋，读另一枚簇的二选一占据结果，得到一直到 $E_2>3$ 时也精确的指数。后者不依赖三分量余项。

各节的式号只在本节文件内使用。依赖的旧稿均位于上一级目录，可按 [主线基准](https://github.com/TheorySwampland/three-dimensional-ising-kac-model/tree/8b204c8cd8f4fd6c353e1dad9d0dfba9c0ac627a/research/critical-universality/work) 对照。

## 结论

在三维最近邻、单位正耦合、零外场、临界无限体积自由态中，取
$Q_s=[-s,s]^3\cap\mathbb Z^3$，$g_s^2=\langle\sigma_0\sigma_{\lfloor s\rfloor e_1}\rangle$，$v_s=s^3g_s$。用半径 $r,R$，其中 $r\ge r_*$，$R\ge L_*r$，常数只依赖下列格点输入与固定的几何比例。设
$$
 A=Q_{4r}\setminus Q_{2r},\qquad B=Q_{R/2}\setminus Q_{R/4},
 \qquad f_0=(\textstyle\sum_A\sigma_i/v_r)^2,\quad
 h_0=(\textstyle\sum_B\sigma_j/v_R)^2 .
$$
写 $K(f,h)=\operatorname{Cov}(f,h)$，$k=K(f_0,h_0)$。内外两端 $f,h$ 各只读 $Q_r,Q_R^c$。范数不带下标测度时一律用原单份自旋律。

**定理 1（原格，无损端点）。** 对下文的标记概率 $\nu$，任意 $1\le p,q<\infty$ 有
$$
 \begin{split}
 \|\Psi_f\|_{L^p(\nu)}&\le C_p\|f\|_p,\qquad
 \|\Psi_h\|_{L^q(\nu)}\le C_q\|h\|_q,\\
 \mathbb E_\nu\big[|\Psi_f|^p|\Psi_h|^q\big]
      &\le C_{p,q}\|f\|_p^p\|h\|_q^q .
 \end{split}                                                     \tag{1}
$$
特别地 $p=q=2$ 允许任意两端二次可积测试。常数还可依赖所示的矩阶。第一行另有只用局部臂界的证明。第二行处理两端**分别**作簇色平均后相乘的问题。两行都不要求翻号或空间对称，也不要求同域三分量的严格幂。

**定理 2（原格，充分条件）。** 若同域三分量界的指数为 $3+\zeta$，则对翻号偶且立方不变的两端，
$$
 \left|K(f,h)-K(f,h_0)K(f_0,h)/k\right|
 \le C\{ k\rho_\nu+(r/R)^{3+\zeta}\}\|f\|_2\|h\|_2 .             \tag{2}
$$
$\rho_\nu$ 是两端各自无号划分及无序标记的立方不变资料的极大相关系数。还可在留出固定比例缓冲后用一个只数簇对的概率 $\mu$，以普通事件的混合系数 $\alpha_\mu$ 代替 $\rho_\nu$，同时将右侧范数降到 $\|f\|_1\|h\|_1$。精确定义见下。

这些结论补上了归一化的端点，并将问题转为概率混合估计。尚未得到使 (2) 的**第一项**严格跨过三的统一衰减。

## 标记与使用的输入

取独立的 $\sigma,\tau$，置 $d_i=\sigma_i\tau_i$。若边上 $d$ 相等且 $\sigma$ 相等，则以概率 $1-e^{-4\beta_c}$ 独立开边。保留全部类型、实开边，称为无号记录。$\Pi$ 为实簇划分，含孤立点。给定无号记录，各簇上的 $\sigma$ 号 $\xi_C$ 独立公平，$\tau$ 号为 $d_C\xi_C$。这是因为开边强制同号，闭边同域权为 $e^{-2\beta_c}$，异域权为一。先在有限自由图求和，原格每个指定站的簇几乎必有限，由下述单臂界可知，故同一结论成立。

对不同簇的无序对 $I=\{C,D\}$ 写
$$
 a_f(I)=\mathbb E_\xi[f(\sigma)\xi_C\xi_D],\qquad
 F_0(I)=2|C\cap A||D\cap A|/v_r^2,\qquad
 H_0(I)=2|C\cap B||D\cap B|/v_R^2 .
$$
对 $j=0$ 的参考量有 $a_{f_0}=F_0,\ a_{h_0}=H_0$。原无号记录律乘簇对计数，再乘
$2\mathbf1_{\{d_C\ne d_D\}}F_0H_0/k$，即为 $\nu$。取 $\Psi_f=a_f/F_0,\ \Psi_h=a_h/H_0$，只在正权上使用。归一性由
$K(f_0,h_0)=\frac12\mathbb E[(f_0(\sigma)-f_0(\tau))(h_0(\sigma)-h_0(\tau))]$
及公平符号正交得出。一般端点的 $a_f$ 要平均其余全部局部簇的符号。

格点输入采用固定稿 [finite-thermal.md](../finite-thermal.md) 的 (1)、(6)、(8)、(15)、(60)–(66)，[finite-rank.md](../finite-rank.md) 的 (28)、(31)，以及 [invisible.md](../invisible.md#输入与约定) 所列最近邻分离密度界。前三份的参照版本为 [e205f49](https://github.com/TheorySwampland/three-dimensional-ising-kac-model/tree/e205f49c97a1305cd7a5e48533671fbad425cc7b/research/critical-universality/work)。具体使用如下。

1. $g_t/g_s$ 在 $t\ge s\ge1$ 时介于 $c(s/t)^\gamma$ 与 $C(s/t)^\alpha$ 之间，$1/2<\alpha<\gamma<3/4$。任意一域从指定站至距离 $s$ 的实臂概率至多 $Cg_s$，在固定外部无号记录并留足缓冲时也成立。
2. 在 $Q_{3s}(z)$ 的诱导开图中，若存在碰 $Q_s(z)$ 并离开 $Q_{2s}(z)$，质量小于 $u v_s$ 的分量，则其概率至多 $C\exp(-c u^{-a})$，某 $a>0$，$0<u<1$。
3. 取大固定 $L$，令 $M=Q_{\lfloor R/L\rfloor}\setminus Q_{\lceil Lr\rceil-1}$。$Z$ 表示在 $M$ 的诱导开图内两域各至少有一个分量连接两圈。以 $P(r,R)$ 表示上述稿件中的相对双臂率，则 $\mathbb P(Z)\le C_L P(r,R)$，$k\asymp P(r,R)>0$。改变两端各固定倍率仍可用这个上界。
4. 分离固定比例的内外自旋表的联合密度相对于边际乘积有常数上界。局部小盒与离它足够远的全部自旋亦如此。两份独立副本及两区域各自的独立开边随机数保持此性质。于是任一侧给定另一侧任意有限图样时，非负测试的条件期望至多为原期望的常数倍。小盒与别的区域分离时，别的区域允许不连通。
5. 定理 1 第二行另用 (28) 的逐簇计数，上界对已指定分量的个数一致。定理 2 用 (31) 及由之得到的 (64) 的 $O((r/R)^{3+\zeta})$ 余项。这些上游命题按研究输入使用。

## 把质量损失放到测试支撑之外

在半径 $3r$ 的一层上，以有限个 $Q_s(z)$ 覆盖，$s=\lfloor c_0r\rfloor$，$c_0$ 足够小且固定，使 $Q_{3s}(z)\subset A$。对每盒定义
$$
 T_z=\max\left(1,\ \max_J v_r/|J|\right),\qquad T_A=\max_z T_z ,
$$
$J$ 只遍历输入 2 中的局部分量，空集时取一。$T_A$ 只读 $A$ 内的自旋和开边随机数。$v_s\asymp v_r$，故
$$
 \mathbb P(T_A>t)\le C e^{-ct^a},\qquad t\ge1 .                     \tag{3}
$$
一枚从 $Q_r$ 到 $B$ 的簇沿路必有一段给某盒这样的 $J$，所以若 $a_f(I)H_0(I)\ne0$，
$$
                  F_0(I)^{-1}\le T_A^2/2.                          \tag{4}
$$
在 $B$ 取半径 $3R/8$ 的一层与半径 $\lfloor c_0R\rfloor$ 的小盒，同样得到 $T_B$，对 $a_h(I)F_0(I)\ne0$ 有 $H_0^{-1}\le T_B^2/2$。半径非整数时以整数层代替。这里关键是用**局部**分量定义 $T$，用整图上的簇质量定义通常不具有所需的可测性。

给 $B$ 中每个站 $x$ 置 $I_x$ 为从 $x$ 沿实边到距离 $b=\lfloor c_0R\rfloor$ 的事件指标，任一域均可，只看首次到达。令 $U_B=v_R^{-1}\sum_{x\in B}I_x$。则
$$
 \mathbb E U_B^2\le C,\qquad
 \sum_{I:\,a_f(I)H_0(I)\ne0} H_0(I)\le U_B^2 .                    \tag{5}
$$
第二式因每个入选簇都碰 $Q_r$，故在 $B$ 的每个站均有该臂。对第一式，$x\ne y$ 时取
$u=1\vee\lfloor\min(b,|x-y|_\infty)/10\rfloor$，两处均须有长 $u$ 的臂。由输入 1 和分离密度比较，联合率至多 $C g_u^2$，有界距离时调常数。对角用一。因 $2\gamma<3$，每个 $x$ 的求和至多
$C R^3 g_R^2$，这就证明第一式。同理定义 $U_A$。

现在 $|a_f(I)|^p\le\mathbb E_\xi|f|^p$，用 (4)–(5) 得
$$
 \begin{aligned}
 k\mathbb E_\nu|\Psi_f|^p
 &\le C_p\,\mathbb E[\mathbf1_Z T_A^{2p-2} U_B^2\,\mathbb E_\xi|f|^p]\\
 &= C_p\,\mathbb E[\mathbf1_Z T_A^{2p-2} U_B^2\,|f(\sigma)|^p]\\
 &\le C'_p\,\mathbb P(Z)\,\mathbb E|f|^p .
 \end{aligned}                                                     \tag{6}
$$
等号用权只读无号记录。末步先把 $T_A^{2p-2}$ 上盖为各小盒相应幂之和，每盒可单独与其余三个因子分离，再把 $U_B^2$ 与 $Z,f$ 分离，最后分离 $Z,f$。$p=1$ 时省去 $T_A$。外端按相反次序分离 $T_B,U_A,Z,h$。除以 $k$ 即得第一行。特别是 (6) 没有用 Hölder 把原测试升到更高矩。

## 两次独立赋色的混合矩

令 $N_-,N_+$ 为 $M$ 内两域各自的贯穿分量数，$N=N_-+N_+$。先记录对任一固定 $b_0>1$，
$$
              \mathbb E[\mathbf1_Z(1+N)^2 b_0^N]\le C_{b_0} k .     \tag{7}
$$
将 $M$ 从内向外取两段，相互留足分离余量。第一段为充分大但固定的倍率，第二段直到原外圈。每个完整贯穿给第一段一个贯穿，不同者给不同分量。第一段任一域的个数 $n$ 满足
$$
 \mathbb E\binom nj\mathbf1_{\{n>j\}}\le\theta\mathbb E\binom nj
 \quad(j\ge1),\qquad \theta\le1/2
$$
即 [finite-rank.md (28)](../finite-rank.md#分割集计数)，这里左端表示对整个乘积取期望。故 $\mathbb E\binom nj\le 2\mathbb P(n=j)$，且
$(j+1)\mathbb P(n\ge j+1)\le2\mathbb P(n=j)$，于是有任意固定指数矩。两域用 Cauchy 不等式。$Z$ 又蕴涵第二段的双贯穿。把第一段计数与第二段事件按分离密度上界分开即得 (7)。只需第一段的倍率选定一次。

给定 $M$ 的无号记录 $m$，暂把每个贯穿分量复制成分别只接内、外的两个端。与两圈各自相接的非贯穿分量原样保留。两边分别以真实的单侧边权、每个无号簇权二完成，取两边独立的参考律。令 $\pi_1,\pi_2$ 为两侧在 $N$ 个端上分别诱导的分划。在恢复端的认同时，只有碰到端的簇数发生变化，所以真实条件律相对于独立参考律的密度正比于
$$
              2^{|\pi_1\vee\pi_2|-|\pi_1|-|\pi_2|}.
$$
归一后密度至多 $2^{2N}$。这一步亦见 [最新主线的高次簇色核范数](https://github.com/TheorySwampland/three-dimensional-ising-kac-model/blob/8d7ff3ee369f6135303b8f0423e28527fa511dd8/research/critical-universality/work/finite-rank.md#高次簇色项的核范数)。原格上可在中带给定实际自旋后分别使用内、外规格，再对带中相容的有限个簇号求和。等价地先作自由耗尽，固定带上各分量的外部认同可由有限范围逼近，误差受带上某站向无穷远伸臂的概率控制。

固定两侧无号完成。写 $A_1=\mathbb E_{\xi,1}|f|^p$，$A_2=\mathbb E_{\xi,2}|h|^q$，其中公平赋色只使用本侧的认同。真实全图赋色限于任一侧，相当于再要求至多 $N$ 次独立公平符号相等，该条件概率至少 $2^{-N}$。于是
$$
       (\mathbb E_\xi|f|^p)(\mathbb E_\xi|h|^q)\le 2^{2N}A_1 A_2 .
$$
此处不能把左边改成只赋一次色的 $\mathbb E_\xi[|f|^p|h|^q]$。

有贡献的簇对数不超过 $N^2$，且两边都有 (4) 的下界。对 (1) 第二行左端乘 $k$，条件于 $m$ 后的贡献至多
$$
 C_{p,q}\mathbf1_Z N^2 2^{4N}
     \mathbb E_1[T_A^{2p-2} A_1]\,
     \mathbb E_2[T_B^{2q-2} A_2] .                                \tag{8}
$$
$\mathbb E_i$ 为对应侧参考律的期望。在第一项中恢复真实的本侧簇色，再给定中带本侧所有接触分量的颜色。固定这些颜色后，内侧自旋服从两份各有固定边界的原单层规格，内部取边规则不变。理由是所有对中带的认同已在边界值中兑现，跨圈边求和后恢复原双层 Boltzmann 权。固定边界可用输入 4 控制 $A\cup Q_r$ 处的边际，因 $L$ 大而固定。再逐小盒分离，得到
$$
 \mathbb E_1[T_A^{2p-2} A_1]\le C_p\mathbb E|f|^p,\qquad
 \mathbb E_2[T_B^{2q-2} A_2]\le C_q\mathbb E|h|^q .
$$
外侧同理，常数对中带记录一致。对 (8) 用 (7) 得所求。无限外端先取柱函数，以 (1) 第一行得相应系数在 $L^q(\nu)$ 收敛，取几乎处处收敛子列并用 Fatou。该极限等于原条件系数，由逐对条件期望的连续性和可数枚举可知。

## 两个概率混合系数

在 $\nu$ 下，内端记录为 $\Pi|_{Q_{4r}}$ 与两枚标记在其中的无序限制，外端为 $\Pi$ 在 $B\cup Q_R^c$ 上的限制与两个无序标记。这里允许限制为空，等价关系按**全图**连通取。两份资料各取立方群不变部分。$\rho_\nu$ 为两边实平方可积、正方差读数的相关系数绝对值上确界，空族取零。两端 $\Psi$ 均可由各自记录计算。按 [双簇公式 (61)](../finite-thermal.md#双簇上的概率)，所求差等于
$$
       k\operatorname{Cov}_\nu(\Psi_f,\Psi_h)
                   +O((r/R)^{3+\zeta})\|f\|_2\|h\|_2 .
$$
用 (1) 的 $p=q=2$ 得到 (2)。

还有一个只需有界测试的版本。固定大整数 $D$，取两层
$\Sigma_a=\partial Q_a,\ \Sigma_b=\partial Q_b$，$a=\lceil Dr\rceil$，$b=\lfloor R/D\rfloor$，$L_*$ 相应增大。对异域且两簇都碰这两层的无序对，每对按原律计权二，除此无权，归一为 $\mu$，总质量记 $m_*$。缩小中带使其在两层之间且有充分缓冲，(7) 给出 $m_*\le Ck$。

写 $f_1=f,h_1=h$，取 $F_i=\mathbb E[f_i\mid\Sigma_a]$，$H_j=\mathbb E[h_j\mid\Sigma_b]$，$i,j\in\{0,1\}$。最近邻分隔和分离密度给出
$$
 K(f_i,h_j)=K(F_i,H_j),\qquad
 \|F_i\|_\infty\le C\|f_i\|_1,\quad \|H_j\|_\infty\le C\|h_j\|_1 .
$$
$\|f_0\|_1,\|h_0\|_1\le C$ 由二点求和。应用双簇展开 (63) 及三分量余项 (64)，此时每个非零共同二簇系数都已被计数，故
$$
 K(f_i,h_j)
  =m_*\,\mathbb E_\mu[a_{F_i}a_{H_j}]
    +O((r/R)^{3+\zeta})\|f_i\|_1\|h_j\|_1 .                        \tag{9}
$$
未归一时该式也有意义。由 $k\gtrsim (r/R)g_R^2/g_r^2\gtrsim(r/R)^{1+2\gamma}$，取 $i=j=0$ 得 $m_*\ge ck$。

取两层各自的全图限制划分及无序双标记的立方不变事件 $U,V$，记
$$
 \alpha_\mu=\sup_{U,V}|\mu(U\cap V)-\mu(U)\mu(V)|.
$$
每个 $a_{F_i}$ 的绝对值至多 $\|F_i\|_\infty$，$a_{H_j}$ 同理。对正负部逐层积分，把 (9) 的期望替换为各自均值之积，误差再多 $Ck\alpha_\mu\|f_i\|_1\|h_j\|_1$。替换后的二阶矩阵为秩至多一的外积。原矩阵与外积的各项都至多 $Ck\|f_i\|_1\|h_j\|_1$，故行列式作差，除以 $k$，得
$$
 \boxed{\quad
 \left|K(f,h)-K(f,h_0)K(f_0,h)/k\right|
 \le C\{k\alpha_\mu+(r/R)^{3+\zeta}\}\|f\|_1\|h\|_1 .
 \quad}                                                           \tag{10}
$$
还可把 $\alpha_\mu$ 换成更小的
$\sup_{U',V'}|\operatorname{Cov}_\mu(a_{\mathbf1_{U'}},a_{\mathbf1_{V'}})|$，其中 $U',V'$ 是两层**自旋**的翻号偶、立方不变事件。直接对 $F_i,H_j$ 的正负部作层积分即可。以上只给充分条件。未标记簇在各端局部划分中的信息仍保留，未用定向行列式代替其全变差。
