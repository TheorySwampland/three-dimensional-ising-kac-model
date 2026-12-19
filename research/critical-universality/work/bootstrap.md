# 从最近邻的一条径向谱条件到局部跨核比较

本页给出候选的条件定理。需要的新增谱条件只落在最近邻场。尤其不在未知核上假设共形性、唯一极限、临界曲线可微、温度指数或横向吸引性。**没有证明谱条件。** 证明使用下述最近邻输入及有限图引理，尚待复核。正文将热量方向和磁化方向分别锚在实际键和实际自旋上，两处均需使用带重数的第二奇异值。

## 命题与范围

令 $J_0$ 是每条最近邻边强度为一的核，$D$ 是任意固定非负、有限程、立方对称的无自环核。写 $g_s^2=G_{\rm nn}(\lfloor s\rfloor e_1)$，$s\ge1$。对最近邻临界场取以下输入。

* **N**　有 $1/2<\Delta<3/4$，$g_s$ 正则变化指数为 $-\Delta$。在分离点上，$\sigma_{\lfloor s x\rfloor}/g_s$ 的各阶联合矩局部一致收敛到单位二点振幅的最近邻场。其球面 germ 的 $L^2$ 在尺度 $1\to B$ 上有自伴预测 $B^{-H}$，开放内外区域给定 germ 后条件独立。$H$ 的谱离散、有限重、无有限聚点，奇扇区的最低层是单重的 $\Delta$。
* **E**　$H$ 的去真空、翻号偶、立方群不变子空间内，存在 $E<3$ 的最低能级，且其一个实单位向量 $v$ 与球内的自旋对有非零配对。
* **G**　这个子空间内 $H$ 在 $(0,3]$ 的谱投影秩至多一。特别包括端点 $3$。

则有 $\kappa_0(D)>0$，使 $0\le\kappa<\kappa_0(D)$ 时，核 $J_0+\kappa D$ 在其自身精确临界点的自由场，以题设的 $p$ 方差定标，全格距弱收敛到 $X_{\rm nn}$，所有 Schwartz 混合矩也收敛。允许 $D$ 只取 $\ell^1$ 距离二的全部边。常数不定量，**不含** $\kappa=1$ 的保证。

[N 的最近邻全极限入口](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Model/UniqueLimit.lean#L29)只对同一个 CriticalState 断言分类。点态与球面表述可取 [Huang v2](https://hexagonmath.org/2612.02399v2) 的 Theorem 1.1、§7、Theorem 15.5、Lemma 35.2、Lemma 35.3 和 Theorem 35.5 作为输入。使用其球面实 Hilbert 空间，按球反射的矩配对定义，与以同一磁场分离矩构造的径向完成一致。若采用纯条件陈述，N 已包含所有这些连续极限要求。这里还用最近邻 $a_s^+\lesssim g_s$，也可由下文的有限图臂估计在自由体积耗尽后推出。

E 可由 N、有限图偶矩不等式和最近邻点矩得到，[Goel v1](https://hexagonmath.org/2612.03280v1) Proposition 3.1 正给出该推论。具体地设 $p_0=2\Delta$，把一条直线上 $(0,z,1,\infty)$ 的四点除以首尾两对，记为 $f(z)$。交叉得 $f'(1/2)=2p_0 f(1/2)$，切换得 $f(1/2)\ge2-2^{-p_0}$。径向反射给 $f=1+\sum_{\lambda>0}c_\lambda\rho^\lambda$，$c_\lambda\ge0$，$z=4\rho/(1+\rho)^2$。因此首个被自旋对看见的能量
$$
 e\le \frac{p_0}{\sqrt2}\frac{2-2^{-p_0}}{1-2^{-p_0}}<2.71.
$$
GKS 保证对偶自旋对的首层投影与其任一转动的内积非负，在恒等元附近严格正，故投到立方不变空间仍非零。在已假设 G 时，仅此即可推出 E，无须另行证明更低层都可见。可选取任意薄的单位球冠内环带中两枚非负平滑窗的乘积，再作立方平均与中心化，所得 $F$ 满足 $\langle v,F\rangle>0$。这是因为对径点的首层投影按精确幂缩放，单位球内先固定半径再磨光。

[ScalarLevel.lean](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Conformal/Radial/ScalarLevel.lean) 中 symmetricLevel 定义为偶且立方不变，symmetric_primary 与 symmetric_scalar 对 $d\le3$ 使其成为标量原初态。symmetric_finite 只给逐层有限维，不能推出 G。数值或带额外谱假设的 [Reehorst 证书](https://arxiv.org/abs/2610.20701) 也不能代替 G。以下重点是为何最近邻的这一条谱条件足以处理**确切的有限参数增量**。

## 有限环面与持续区间

取边长 $L=A S$ 的立方周期格，$A$ 充分大的固定整数，$S$ 取趋于无穷的整数。令 $m$ 为键程上界，$K=bJ_0+tD$ 为无量纲边强。取 $b$ 在 $b_c=\beta_c(J_0)$ 的固定小闭邻域内，$t\ge0$ 小，零场。定义
$$
 U_z=\frac12\sum_dJ_0(d)\sigma_z\sigma_{z+d},\qquad
 V_z=\frac12\sum_d D(d)\sigma_z\sigma_{z+d}.
$$
因此沿曲线 $b=b_L(t)$，对任意固定观测 $F$，
$$
 \frac{d}{dt}\langle F\rangle=\sum_z\langle F w_z\rangle,\qquad
 w_z=(V_z-\langle V_z\rangle)+b_L'(t)(U_z-\langle U_z\rangle).
 \tag{1}
$$
对 $s=1,\dots,S$ 的局部构形，先施加以下有限组开条件。

1. $c g_d^2<G(x,y)<C g_d^2$，$1\le d=|x-y|_\infty\le S$，$c,C$ 取含最近邻全尺度范围的宽松常数。
2. 对边长尺度 $s$、直径 $\le s$、最短点距 $\ge \delta s$、点数 $\le k$ 的分离自旋表，环面与最近邻无限格的同格点矩之差绝对值 $<\epsilon g_s^n$，$n$ 为点数。只要有限的 $k,\delta^{-1},\epsilon^{-1}$，它们将在下文选择。可允许任意平移，在环面局部坐标取点。

条件 1 给出粗幂；条件 2 只用来恢复一个固定倍率的传递。对常数 $1/2<\alpha<\Delta<\gamma<3/4$，
$$
 c (r/s)^\gamma\le g_s/g_r\le C(r/s)^\alpha,\qquad 1\le r\le s.
 \tag{2}
$$
在 $t=0,b=b_c$ 两条件均可带一半裕量成立。确实，以分离点为中心取互不相交的半径 $\asymp_\delta s$ 小盒（小半径可直接取站点）。给小盒外记录，乘积条件期望分解，每一项是递增函数且绝对值 $\lesssim_\delta g_s$。把远处 $\asymp L$ 外壁由任意记录变为全正，通过有序耦合和全正臂，每一项的平均增量 $\lesssim g_L$。逐因子比较两种边界，误差 $\lesssim_{n,\delta}g_s^{n-1} g_L$。原格与环面在共同内部的条件核相同。最后取 $A$ 大固定即可。此处和下文可缩小 $c$、增大 $C$，使第一组也有严格裕量。

对每对满足条件的参数，下面的估计只是关于有限图的，从不假定这个参数值已经临界。

## 从局部二点到正臂

**引理一。** 条件 1 蕴含 $a_d^+\le C_1 g_d$，$1\le d\le S$，这里 $a_d^+$ 为以原点为中心的立方盒深度 $d$ 的全正边界磁化，$C_1$ 独立于 $S,A$。因而任意厚度足够的分隔外记录所给的单站条件均值绝对值也有同一上界。

使用[有限图磁化引理](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/paper/magnetization.tex)的 magresponse 式及[分隔补偿](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/paper/barrier.tex)的有限图形式。前者是两份加鬼点无源流中四标记分量的计数配合有限图四阶不等式，后者在分隔面上优化非负补偿场；都允许周期边与有限程键。本处说明怎样避开齐次场、超出 $S$ 的远尾和使用临界唯一性。

对直径不超过 $S$ 的集合 $D_0$ 加强度 $h$ 的均匀正场，记该组平均磁化为 $u$，$X=u'(h)$。在 magresponse 取两组权均为 $\mathbf1_{D_0}$，左侧的 $G\Gamma_h$ 和在 $\ell\ge r$ 处分开。内段由 $G^2$ 行和与 (2) 上盖，外段由 $\Gamma_h$ 行和与条件 1 上盖，得
$$
 u\ \ge\ \frac{c h^3 X^4}{\ell^3 g_\ell^4+g_\ell^2 X},\quad r\le\ell\le S.
$$
令 $\chi_r=r^3g_r^2$，$Y=X/\chi_r$，取 $\ell/r$ 约为 $\max(1,Y^{1/(3-2\alpha)})$。若超过 $S/r$ 则只留内段，按 $S$ 处界，仍有分母
$$
 \le C r^3g_r^4(1+Y^\rho),\qquad \rho=(3-4\alpha)/(3-2\alpha)<1.
$$
对 $\mu(\tau)=u(\tau/(r^3g_r))/g_r$ 有 $\mu'=Y$，从而
$$
 \mu'\lesssim \mu^{1/4}\tau^{-3/4}+
              \mu^{1/(4-\rho)}\tau^{-3/(4-\rho)}.
$$
有限图 $\mu(0)=0$，两项在零处均可积，用终值上盖 $\mu$ 后积分得 $\mu(\tau)\lesssim \tau^{1/3}+\tau^{(1-\rho)/(3-\rho)}$。若需控制局部体源在邻近某个点的磁化，只需取放大的同心立方源。把原源与该点同时平移到每个新点，原源始终包含在放大源中，利用平移不变和单调性，单点上界由放大源的平均给出。放大因子固定，保证直径 $\le S$。

取大整数 $H_0$，对二幂 $r$ 归纳 $a_{H_0r}^+\le g_r$，只要求 $C_*H_0 r\le S$，$C_*$ 是够大的固定几何常数。令外壁为立方半径 $3H_0r/4$ 的 $m$ 层，固定正号；内源在 $Q_{\lfloor H_0r/8\rfloor}$，场强 $\tau/(r^3g_r)$，$\tau$ 足够小固定，使其单独在内源及中间分隔上的磁化至多 $g_r/4$。中间分隔取半径约 $3H_0r/8$ 的 $m$ 层。由 $r/4$ 的归纳结论、GHS 及 (2)，两源合场在分隔上磁化至多 $C g_r$，$C$ 与 $H_0$ 无关。将分隔分成直径 $\theta r$ 的补丁，$\theta$ 足够小，内部二点下界远大于 $C^2g_r^2$。分隔补偿给两源的交互磁压上盖 $C' H_0^2$。对固定的有限个小 $r$ 可直接切分隔键，常数独立于 $H_0$。

若 $a_{H_0r}^+>g_r$，每个内源站到此壁的最大距离小于 $H_0r$，故正壁磁化至少为 $a_{H_0r}^+$，由正边界域单调性。分隔处到壁深度仍大于 $H_0r/4$，上述上界不变。以原源磁化作初始斜率，凸性给交互磁压下界 $c \tau H_0^3$，矛盾。初始有限个 $r$ 由 $a_{H_0r/4}^+\le1\le Cg_r$ 运行同一比较。增大 $H_0$ 后得归纳。一般 $d$ 取不超过 $d/C_*$ 的最大相应二幂半径，小 $d$ 用常数，证毕。

## 接线与有号分歧簇

以下把[局部 Harnack](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/harnack/local.md)、[多壳预算](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/scale/shell.md)、[单端接线](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/core/hit.md) 和 [有号分歧簇](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/fk/sector.md) 适配到条件 1。特别须去掉对临界性、原格反射和最近邻性的依赖。记 $q_s=g_s^2$，允许 $s\le c_*S$，$c_*$ 可随下文固定的几何要求缩小，但始终是正常数。大半径 $R$ 用作远端时，若 $R$ 与 $S$ 可比，可将 $R$ 缩到 $c_*S$ 再用 (2)。

**引理二。** $Q_s$ 外距盒至少 $R$ 的任意集合与盒内任意集合，在任意共同实场下及固定任意别站后的联合密度相对边际乘积，其对数绝对值至多 $C g_R/g_s$，$R\ge C_0s$。若 $R\ge c s$，有依赖 $c$ 的常数上界。还有以下局部结论：对 $Q_{L_0s}(o)$ 内有完整原键、外面任意铁磁连接的零场图，记二点为 $Q$，外站 $x$ 对 $Q_s(o)$ 全正钉值的磁化满足
$$
 m_{Q_s}(x)\le C\, Q(x,z)/g_s\qquad (z\in Q_s(o)).
 \tag{3}
$$
$L_0$ 只需一个足够大的固定值。

先说明任意外图的完整内盒上，两点与 $q_d$ 可比。把外部与最外圈 $m$ 层收缩为一站只能增大二点，其收缩后数值等于钉正后截断二点加两磁化乘积。截断二点由 [Ding–Song–Sun 的协方差上界](https://arxiv.org/abs/2107.09243) 不超过删除外圈后的自由盒二点，磁化乘积由引理一至多 $Cq_{L_0s/2}$。自由盒二点同时下盖环面及任意该类图的二点。因而以相同自由盒作中介，两点差至多 $Cq_{L_0s/2}$。这也适用于被比较的外图有额外层、远边或收缩，只要不进入缓冲。由 (2) 增大 $L_0$ 可得内盒任意距 $d\le12s$ 的双向比较。

据此，局部 Harnack 稿的 (7)–(10) 在此图适用。为明确尺度，令 $f(z)=Q(x,z)$，在 $Q_{2s}$ 取 $d(z)^2 f(z)$ 极大点 $z$，$d$ 是到盒外距离，$M=f(z)$，$u\asymp\max(1,d(z)/4)$。取分隔 $F$ 为 $z$ 周围半径 $u$ 的 $m$ 层。对 $u$ 大于固定常数，用分隔补偿的二次型，在端点 $x,z$ 取权 $1,\lambda=\epsilon_0 M/q_u$。存在非负权 $a$ 支于 $F$ 满足
$$
 2\lambda M+Q(a,a)\le 2P+ C\epsilon_0 M\|a\|_1,\qquad
 P=\sum_i a_i f(i).
$$
因 $Q(a,a)\ge c q_u\|a\|_1^2$，取 $\epsilon_0$ 小可得 $P\gtrsim M^2/q_u$、$Q(a,a)\le4P$。对 $5s\le |y|_\infty\le6s$ 用二访不等式
$$
 \Big(\sum_i a_i f(i)Q(i,y)\Big)^2
 \le2f(y)\sum_{i,j}a_i a_j f(i)Q(i,j)Q(j,y).
$$
这里 $f\le C M$ 于 $F$，$Q(i,y)\asymp q_s$，故 $f(y)\gtrsim Mq_s/q_u\gtrsim\max_{Q_s} f$。$u$ 有界时改用 $f(y)\ge M Q(z,y)$。最后在同一二访式取 $a$ 为整段 $5s$ 至 $6s$ 的示性函数、$y\in Q_s$，用行和 $Cs^3q_s$ 得 $\min_{Q_s} f\gtrsim\max_{Q_s} f$。厚面不改计算，任意有界尺寸还可由统一正的最近邻路径补足。

再令 $W=Q_s$。在环面上 $m_W$ 为其单独钉正后的磁化。对 $u=2^j s$、$16s\le u\le c_*S$，以 $D_u=(u^3g_u)^{-1}\sum_{Q_u\setminus Q_{u/2}}m_W$ 记环带读数。对任意 $0\le t_u\le1$ 及源 $\sum_u t_u\mathbf1_{Q_u\setminus Q_{u/2}}/(u^3 g_u)$，半径 $3s$ 的分隔上两源总磁化由 GHS、条件 1、引理一和 $\sum_u g_u\lesssim g_s$ 控制在 $C g_s$，故交互磁压有常数上界。以 $m_W$ 的初始斜率下盖增量，对不含 $W$ 的源单独用高斯上界，得到
$$
 \sum_u t_uD_u\le C+C\sum_u t_u^2.
$$
同壳与邻壳的二次型用行和，远壳间的系数 $\lesssim g_{\max(u,v)}/g_{\min(u,v)}$ 可和。先单壳取一，再取 $t_u=c D_u$，得 $\sum_u D_u^2\lesssim1$。在含已收缩 $W$ 的图上，半径 $3u/4$ 的每个点周围半径 $c_0 u$ 的小盒有完整缓冲，$c_0$ 足够小固定。上述 Harnack 给该点的 $m_W$ 不超过小盒平均的常数倍。这样从平均到最大不需要任何镜面对称。故给定小常数 $\epsilon_1$，在 $16s$ 至 $C_{\epsilon_1}s$ 间有完整厚壳 $F$，半径 $u'\asymp u$，使 $\max_F m_W\le\epsilon_1 g_{u'}$。

在任意完整缓冲外图上，外圈钉正与 GHS 使这一上界只多 $C g_{L_0s/2}$，取 $L_0$ 足够大可吸收。收缩 $W$ 后记二点 $Q'$，则 $Q'(i,x)\le Q(i,x)+m_W(i)m_W(x)$。在 $F$ 上用分隔补偿的线性上界
$$
 Q'(a,x)\le \frac{2\max_{i\in F}Q'(a,i)\max_{i\in F}Q'(i,x)}
                       {\min_{i,j\in F}Q'(i,j)}
$$
其中 $a$ 是收缩的 $W$。代入后，右边含 $m_W(x)$ 的系数至多 $C\epsilon_1^2$，可吸收，余项由固定倍半径的 Harnack 给 (3)。选择常数顺序是先定 $\epsilon_1$，再定壳半径倍数，再放大完整缓冲。较小 $s$ 可直接用有限个 GKS 路径比较站点、GHS 相加。

将远端整体收为一个自由点 $x$，以 (3) 和引理一得二端接线相关 $\le Cg_R/g_s$。充分远时此数小于 $1/2$。固定其它站可先删去相应站并留下有号场，零场上盖由 GKS 恢复所有站。按 [posterior.md (3)](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/box/posterior.md)，任意实场的极端对数交叉比至多为该相关的四倍反双曲正切。证明是给远端另加一共同场居中对数赔率，再用 Ding–Song–Sun 的差比较。对一般表用 FKG 的对数超模性和单边归一化，密度比的对数绝对值至多为极端交叉比的两倍。固定相对间距分成有限个小块，逐块更改近端图样，其它近端站作固定站处理，即得引理二。

**引理三。** 在两份同场副本上，用 $D$ 表示分歧站、$C$ 表示一致站（本段的 $D$ 与核无关）。在每种类型内部保留双倍键的 FK 实边。当 $Q_{L_1s}(o)$ 完整且无场，外部任意同场，外部一指定分歧端 $x$ 所属的分歧簇 $\mathcal C_x$ 满足
$$
 \mathbb E|\mathcal C_x\cap Q_s(o)|
 \ge c s^3 g_s\,\Pr(\mathcal C_x\cap Q_s(o)\ne\varnothing).
 \tag{4}
$$
仍可预先给定外部类型、外外实边和全部外部一致簇的颜色；分歧簇颜色不读。只需要第一矩。

证明沿[分区稿](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/box/sector.md)及上引有号稿。先将外部一致端都钉正，分歧端保持各自接线。其类型与实边对分歧增、一致减的偏序正关联，因为两份双倍键配分对各自占据集均对数超模（GKS 积分），给定类型后两种 FK 各自正关联且随机单调。恢复实际一致颜色时，只需限制到没有一致实路把异号外端连接的事件，该事件在此偏序下递增。确实附着外端的每簇本来就只有一种颜色，未附着的仍有两种。

令 $V$ 为所有附着外部的一致簇。其进入 $Q_{2L_0 s}$ 的事件递减。参考律下把外层全改作一致并收为一端，再把目标盒改作一致且同号，只会提高这一命中率。前一步用 GKS 删另一类型的外键、添本类型外键，后一步的类型重权为盒完全占据的指示乘以同号概率，该概率由 GKS 对占据集递增。两端各固定类型且同号后，两副本的端点符号相同，连接率为 $2d/(1+d^2)$，$d$ 是单层两端接线相关。由引理二取 $L_1\gg L_0$ 可让其小于 $1/2$。反向关联应用于“实际颜色允许且 $\mathcal C_x$ 命中 $Q_s$”与“$V$ 进入 $Q_{2L_0s}$”，可保留至少一半命中率而要求 $V$ 不进入该盒。

揭出 $V$ 后将其删除，第二副本翻号。每条穿删域边在余端为原一致型时代价 $e^{-2K_e}$，另型代价一，恰给两层对应站加铁磁键 $K_e$，余下外分歧端两层合为一站。无场余图在 $Q_{L_0s}$ 内两层各自完整。$x$ 到 $z$ 的分歧连接率等于 $x$ 与第一层 $z$ 的二点，由两层交换对称和簇着色。把 $Q_s$ 在两层都收缩为一个分歧端只能增加对 $x$ 的连接率，所得磁化由 GHS 上盖为两次单层钉值之和。每项再用 (3) 上盖于 $C Q(x,z)/g_s$。逐 $z$ 平均并恢复被舍去的至多一半，得 (4)。共同外场只读一致颜色；若 $x$ 的分歧颜色预先固定，唯一一枚该类簇的定色因子恒为 $1/2$，无号记录不变。

## 从有限个矩条件恢复整个环带的传递

记 $\mathcal A_s=\{s e^{-a}<|z|_2<s e^a\}$，$a$ 小固定，$T_s$ 为从该带到 $\mathcal A_{Bs}$ 的条件期望，$B$ 为充分大固定整数。$s$ 远大于 $m/a$ 时，各带厚到足以分隔，连续传递的乘积准确等于较远两带之间的条件期望。以 $T_s^+$ 表其在居中翻号偶且立方不变部分的限制，$T_s^-$ 表在所有奇函数上的限制。记降序奇异值为 $s_i(T)$。

**引理四。** 固定 $B$，任给 $\xi>0$。对足够小的 $a$，再选有限的持续条件 2、起始半径 $s_0$，在 $s_0\le s$、$C_*' Bs\le S$ 时有
$$
 \begin{split}
 s_1(T_s^+)&\le B^{-E}+\xi,\qquad s_2(T_s^+)\le B^{-E_2}+\xi,\\
 s_1(T_s^-)&\le B^{-\Delta}+\xi,\qquad s_2(T_s^-)\le B^{-\Delta_2}+\xi .
 \end{split} \tag{5}
$$
这里 $E_2>3,\ \Delta_2>\Delta$ 可分别取两扇区的第二能量或其下界。在每个 $\mathcal A_s$ 上还可取一份同公式的归一化偶立方多项式 $e_s$，使
$$
 \langle T_s^+ e_s,e_{Bs}\rangle\ge B^{-E}-\xi .
 \tag{6}
$$
多项式由有限个按 $s^3g_s$ 归一的平滑自旋和组成，按实际律中心化并除以二阶范数。可同时保证 $\langle e_s,F_s\rangle\ge c_F>0$，$F_s$ 是前述非负系数二次磁窗经球反射移到外侧 $1.3s$ 至 $1.8s$ 内的格点版本，$\|F_s\|_2\le C_F$。由球面反射与幂律可先固定 $F$，配对与范数常数不依赖 $a$。

证明用顺序紧性。若有限组矩条件无论怎样加强都不够，取 $s\to\infty$、$k\to\infty,\delta,\epsilon\to0$ 的反例列。只在直径小于 $S$ 的固定倍窗口中使用。按 $g_s$ 定标的格胞矩核由 N 和条件 2 在分离点收敛，条件 1、(2) 与 Wick 上界给各固定阶矩核的强 $L^2$ 收敛。确实每个配对核由 $C|u-v|^{-2\gamma}$ 支配，$4\gamma<3$。联合磁窗矩和分布随之收敛。关键是保留所有微观环带函数的奇异值上界。下面展开[厚壳观测](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/box/posterior.md)在这里需要的版本。

### 固定精度先降后验相关

在两个端集之间取给定正相对厚度的球形开领，领与两端均有正距。以 $R$ 记本领的尺度，$R\asymp s$ 或 $Bs$。在内部固定较窄的一段放 $N_0$ 个相邻球带 $U_j$，厚 $d\asymp R/N_0$。先固定 $N_0$ 再送 $R\to\infty$。原模型在每个带的各格胞上读带独立高斯白噪声的归一化自旋，站精度 $t/(R^3g_R^2)$，$t\ge N_0^2$ 固定。对真实球带与整格胞边缘可采用格点入带的定义，边缘相对体积趋零。后验仍为加共同实场的铁磁模型，因为每个自旋的平方恒为一。

把内外端集各自收缩为一枚自旋 $P,Q$，先以此新先验产生报告。按引理二，四种端点的概率都一致正，领上的自旋联合律在每种端点条件下与原模型有界密度双向比较；乘同一报告核不改比较。故任意已读报告下的四项后验概率仍有统一正下界。其对数交叉比正是原图端集在同一报告下的极端交叉比。由 FKG，原图任意端点图样的对数密度误差至多该极端量的两倍，而后者至多 $C\operatorname{Cov}(P,Q\mid\text{报告})$。

按从内到外的次序逐带报告，$\mathcal H_j$ 为历史，$c_j=\operatorname{Cov}(P,Q\mid\mathcal H_{j-1})$，其平均非增，因为加入一个标量观测时两个后验均值均随报告递增。令 $M_j=\sum_{U_j}\sigma_i$，$a_j=\operatorname{Cov}(P,M_j\mid\mathcal H_{j-1})$。用 $P=\pm1$ 的两份条件独立样本和 (4) 的分歧簇 $\mathcal C_P$。翻转第一份里该簇的颜色即成两种边界的单调耦合，且
$$
 a_j=4p(1-p)\,\mathbb E[|\mathcal C_P\cap U_j|\mid\mathcal H_{j-1}],\qquad
 p=\Pr(P=+\mid\mathcal H_{j-1}).
$$
在 $U_j$ 中部取一张厚度超过 $2m$ 的球面分隔，按边长 $r\asymp d/L_1$、缓冲完整的小立方块覆盖，常数可再缩小，重叠有界。给分隔后，外端 $Q$ 的均值不再依赖 $P$。每改动一块，外端条件均值变化至多 $C g_R/g_r$，由引理二（可将外端先接到最邻近的完整外层，外层之外的图在其定色后仅给无关因子）。对耦合的两个图样望远镜，每块被改动的概率由 (4) 以该块簇体积期望除以 $c r^3g_r$ 上盖。于是
$$
 0\le c_j\le C\,\frac{g_R}{g_r}\frac{a_j}{r^3 g_r}.               \tag{7}
$$
此处所有场都在尚未读的当前带之外，(4) 只在无场缓冲内使用。无需对极薄簇另估计尾概率。

以 $L_j$ 为按磁化原单位换算的第 $j$ 带报告总和。对 $j\ge2$，
$$
 \limsup_{R\to\infty}\frac{\mathbb E(L_j-L_{j-1})^2}{N_0^2(r^3g_r)^2}\le C.  \tag{8}
$$
噪声项直接由 $t\ge N_0^2$ 及 (2) 控制。自旋项用上述密度界回到原模型，再用固定 $N_0$ 的二点核收敛。极限球带宽 $u\asymp N_0^{-1}$，在核 $|x-y|^{-2\Delta}$ 下两带示性函数之差的能量为 $O(u^{4-2\Delta})$。具体把一带沿径向平移 $u$，Jacobian 偏差 $O(u)$，单带能量 $O(u^2)$，故该误差自身能量 $O(u^4)$。固定等质量参量后，角距 $O(u)$ 用四份原核绝对积分，径向宽 $u$ 且近球积分 $O(u^{3-2\Delta})$；角距 $\ell\gg u$ 的二幂环上用双径向差给 $Cu^4\ell^{-2\Delta}$，可和。由正则变化，$N_0^2(r^3g_r)^2/(R^3g_R)^2\asymp N_0^{-4+2\Delta}$ 在固定 $N_0$ 后取极限成立，常数独立于 $N_0$。这避免了对变核离散二点梯度的假设。

设 $\Delta_j=\mathbb E[P\mid\mathcal H_j]-\mathbb E[P\mid\mathcal H_{j-1}]$。则 $\mathbb E a_j=\mathbb E[\Delta_j(L_j-L_{j-1})]$ 且 $\sum_j\mathbb E\Delta_j^2\le1$。由 (7)、(8)、Cauchy 和 $g_R/g_r\lesssim N_0^{-\alpha}$，
$$
 \limsup_{R\to\infty}\mathbb E c_{N_0+1}\le C N_0^{1/2-\alpha}.
$$
把报告概率比较转回原图。若 $f,h$ 是两端二阶范数至多一的任意微观函数，给定报告的各端边际相对原边际仍有常数密度上界，故对数密度误差界给
$$
 \limsup_{R\to\infty}\mathbb E|\operatorname{Cov}(f,h\mid Y)|
       \le C N_0^{1/2-\alpha}.
 \tag{9}
$$
这里不需预先对 $f,h$ 固定有界截断。

### 有限读数与奇异值

给定目标误差先选 $N_0,t$ 固定。报告可在统一误差内换成有限个格胞平均的有限分箱，按 [Huang §15.2](https://hexagonmath.org/2612.02399v2) 与 [Goel Lemma 2.6](https://hexagonmath.org/2612.03280v1) 的方法。具体记 $\phi_R$ 为按 $g_R$ 归一的带内格胞场，$F_{R,j}=\mathbb E\phi_R^{\otimes j}$。对相同带内的两份独立副本，
$$
 \|F_{R,j}\|_2^2=\mathbb E\Big(\int \phi_R\phi'_R\Big)^j,\qquad
 \|F_{R,j}\|_2^{1/j}\le C j^{2\gamma/6}.
$$
后一界的推导是把窗口分为边长 $\asymp j^{-1/3}$ 的 $O(j)$ 个小立方。每块中二点 $L^2$ 范数 $\le C j^{2\gamma/3-1}$，由 (2) 积分；Wick 及两副本恒等式使每个块的重叠积分的 $k$ 阶范数至多 $C k j^{2\gamma/3-1}$。以有限色分开各块，按引理二，同色联合律相对独立积至多 $e^{Cj}$，以指数矩再取 $j$ 次根，得总重叠的 $j$ 阶范数 $\le C j^{2\gamma/3}$。若 $j^{1/3}>R$ 可用确定性上界 $C/g_R^2$。奇阶矩核为零；对奇阶绝对值可上取相邻偶数。

令 $p_f$ 为加权报告律相对纯白噪声的密度。第 $j$ 层 Hermite 系数是 $t^{j/2}\mathbb E[f\phi_R^{\otimes j}]/j!$。由 Cauchy 对单位张量核作对偶，若 $D_j$ 为任一正交投影，则
$$
 \|D_j\mathbb E[f\phi_R^{\otimes j}]\|_2^2
       \le \|D_j F_{R,2j}D_j\|_{\rm HS}.
$$
因此 Hermite 平方范数尾部由可和数列 $(C t j^{2\gamma/3-1})^j$ 控制，固定阶则由矩核的强 $L^2$ 收敛有限维逼近。于是所有 $p_f$ 相对紧。用增大的有限高斯坐标分箱正交投影 $\Pi$，写 $m=\mathbb E[f\mid Y],\ m_0=\mathbb E[f\mid\Pi Y]$，$p=p_1$。由引理二二者一致有界，且
$$
 \mathbb E|m-m_0|\le\|p_f-\Pi p_f\|_1+C\|p-\Pi p\|_1 .
$$
有限分箱故使 (9) 只多任意小误差。选择分箱对立方群与翻号等变，保留正概率箱；使用独立噪声将边缘格胞补成固定白噪声空间，或只取公共紧子带上的有限坐标，均给相同逼近。

在两环带之间分别取靠近两侧的上述领，噪声条件独立。依次将单位二阶范数的端函数换为它们对各自有限报告的预测，再在固定自旋下平均噪声。第一次换后第一函数支于内领，仍与第二个领和外端正距，因而可再次用 (9)。由此 $T_s$ 在算子范数下任意接近两端压缩算子与中间有限预测矩阵的乘积。中间矩阵在归一指标基下为
$$
        \Pr(Y_1=i,Y_2=j)/\sqrt{\Pr(Y_1=i)\Pr(Y_2=j)} .
$$
其元素由场矩收敛和噪声磨光趋近最近邻连续场的对应元素。两边常向量、奇偶和立方群作用均可跟踪，故限制后各奇异值也收敛。在连续场中，该矩阵在两个领之间经半径 $e^{4a}, B e^{-4a}$ 的球面 germ 分解，外侧均为压缩（领取在两球外侧相应位置）。奇异值分别由 $(B e^{-8a})^{-E_i}$ 和 $(B e^{-8a})^{-\Delta_i}$ 上盖。取 $a$ 小和逼近误差小，得 (5)。

单位球面 $v$ 在任意开领内可测，由磁窗实多项式作 $L^2$ 逼近，投影到翻号偶、立方不变、居中部分。以同一多项式沿各尺度对场取值并按实际律居中、归一，其相邻配对趋近 $\langle v,B^{-H}v\rangle=B^{-E}$，故 (6) 与对 $F_s$ 的配对同时成立。后文对 $F_s$ 使用的是末端预测后再配对。

## 以实际热键为轴的外幂收缩

选 $3<q<E_2$，选大 $B$ 使 $16 B^{-E_2}\le B^{-q}$，并使下文奇通道收缩常数小于一。取 $\lambda=B^{-E}$、$\lambda_2=B^{-E_2}$（可用任一严格大于三的有限下界作 $E_2$）。先固定反射到外侧的 $F$，再取小 $\xi$，使 (5)–(6) 给下面的锥估计。设 $r_i=s_0 B^i$，$i=0,\ldots,n$，最后 $r_n$ 为不超过 $S/C_*'$ 的最大项。缩写 $T_i=T_{r_i}^+$，$e_i=e_{r_i}$。在各带按 $\mathbb R e_i\oplus e_i^\perp$ 分解，
$$
 T_i=\begin{pmatrix} a_i&b_i\\c_i&D_i\end{pmatrix},
 \quad |a_i-\lambda|\le \xi,\quad
 \|b_i\|+\|c_i\|\le4\sqrt{\lambda\xi},\quad \|D_i\|\le 2\lambda_2 .
 \tag{10}
$$
前两式由最大奇异值及 (6) 给出，末式通过去掉非对角块再用第二奇异值界；取 $\xi$ 足够小，使右下块严格小于 $a_i$。固定 $0<\kappa<1$ 满足 $\kappa C_F<c_F/2$。若 $\lambda_2/\lambda$ 足够小，锥 $\|y\|\le\kappa |x|$ 映入自身，首坐标保号且模长至少乘 $\lambda/2$；若输出不在锥内，则 $\|T_i(x,y)\|\le(\lambda/4)\|(x,y)\|$。末项需要的 $\lambda_2/\lambda$ 可在选择 $B$ 时实现，因为 $\kappa$ 仅依赖已经固定的 $F$。

设
$$
 A_i=\mathbb E[U_0-\langle U_0\rangle\mid\mathcal A_{r_i}],\qquad
 Z_i=\mathbb E[V_0-\langle V_0\rangle\mid\mathcal A_{r_i}].
$$
是偶立方不变向量且 $A_{i+1}=T_i A_i$、$Z_{i+1}=T_i Z_i$。需要排除 $A_0$ 恰在慢层的零空间。

**固定盒比较。** 取包含第零带的固定立方盒 $Q$，$e$ 为其中一枚经过原点的最近邻键。对任意支于该盒、绝对值至多 $M$ 的偶函数 $f$ 和盒外两站 $x,y$，
$$
 |\operatorname{Cov}(f,\sigma_x\sigma_y)|\le C_Q M\operatorname{Cov}(\sigma_e,\sigma_x\sigma_y).
 \tag{11}
$$
这是 [Goel Lemma 3.4](https://hexagonmath.org/2612.03280v1) 的有限程版本。说明为何常数在 $t=0$ 处一致。取两份独立副本，对协方差应用两副本差乘积公式。按一致、分歧类型和双倍键实边条件着色，只有 $x,y$ 类型相反且两条相应簇都进入 $Q$ 时可能贡献，因为未入盒的任一簇颜色可自由翻转。保持两条首次进入路径、两枚入口边及全部盒外记录，入口顶点不同。盒内最近邻网格删一顶点后仍连通，故可从两入口作两条互不相交的路径接到 $e$ 两端，允许无序匹配和长度零。指定沿途类型、开路径最近邻键、关闭其它遇盒边，保留入口键。以 $f=\sigma_e$ 时，指定事件在着色平均后给严格正常数，所有其它事件给非负贡献。权重比较只改有限多因子，开启的新键均为有统一正下界的最近邻键。可能很弱的入口边原样保留，其权重抵消；其余弱边若由开变闭，原权与新权之比有统一上界。簇数变化有界且盒内可能记录数有界，遂得 (11)。

由 (10) 从 $e_0$ 出发推到第 $i$ 带，再配对外侧 $F_{r_i}$，得到
$$
 \langle e_0,F_{r_i}\rangle\ge \tfrac12 c_F(\lambda/2)^i .
$$
这里 $e_0$ 已居中且由固定有限盒自旋给出，二阶范数一；固定盒每个原子有统一正下界，故无穷范数一致有界。对足够大的 $i$，$F_{r_i}$ 的两个窗都在 $Q$ 外。逐项用 (11)、非负系数和 GKS，再用 $U_0$ 含 $e$，得
$$
 c (\lambda/2)^i\le \operatorname{Cov}(U_0,F_{r_i})
   =\langle A_i,F_{r_i}\rangle\le C_F\|A_i\|_2.
 \tag{12}
$$
若 $A_i$ 一直不入锥，则与 (10) 的 $(\lambda/4)^i$ 矛盾。故存在统一的 $i_*$，在 $n\ge i_*$ 时，$i\ge i_*$ 都在锥内，$\|A_{i_*}\|_2\ge c_*>0$，且 $\|A_{i+1}\|_2/\|A_i\|_2\ge\lambda/3$。不需知道给定一枚键的能量振幅。

写 $Z_i=d_i A_i+R_i$，$R_i\perp A_i$，$i\ge i_*$。用二阶外幂的算子范数为前两个奇异值的乘积，
$$
 \begin{split}
 \|R_{i+1}\|_2&\le
   \frac{s_1(T_i)s_2(T_i)\|A_i\|_2}{\|A_{i+1}\|_2}\|R_i\|_2
          \le B^{-q}\|R_i\|_2,\\
 |d_{i+1}-d_i|&\le C\|R_i\|_2/\|A_i\|_2.
 \end{split} \tag{13}
$$
因为 $B^{-q}<\lambda/3$（增大 $B$），尾部几何可和。特别
$$
 |d_n|\le C,\qquad
 \|Z_i-d_n A_i\|_2\le C r_i^{-q}\quad (0\le i\le n).
 \tag{14}
$$
对前 $i_*$ 项只增大统一常数。未在不同尺度间直接等同 $L^2$ 变量，所有比较都在该步的真实条件期望空间里进行。

## 末层调温与奇投影

在每个环面解有限维常微分方程
$$
 b_L(0)=b_c,\qquad
 b_L'(t)=-d_n(b_L(t),t)
       =-\frac{\langle Z_n,A_n\rangle}{\|A_n\|_2^2}.
 \tag{15}
$$
在持续区间内分母由 (12) 正下盖（可依赖该环面），右端为有限配分和与正分母的实解析函数。每个 $L$ 有局部解，(14) 给统一斜率界。在此曲线上 (14) 即实际居中密度 $w_0$ 的各层二阶预测界。把预测再推到固定较远的外部，用引理二的密度界从 $L^2$ 推到 $L^\infty$，并在相邻倍率之间选可用内层（首若干尺度用有界性）。由平移得
$$
 \|\mathbb E[w_z\mid Q_u(z)^c]\|_\infty\le C u^{-q},
       \qquad 1\le u\le S.
 \tag{16}
$$
这里右侧常数可依赖起始尺度、倍率和 $C_*'$，绝不依赖 $n$。

奇通道不要求立方对称。令 $a_i^o=\mathbb E[\sigma_0\mid\mathcal A_{r_i}]$。上界 $\|a_i^o\|_\infty\le C g_{r_i}$ 由引理一。与在 $2r_i$ 至 $3r_i$ 间的归一磁窗配对，用条件 1 与塔式法则得 $\|a_i^o\|_2\ge c g_{r_i}$。对支于 $Q_u$、$u\ll R\le S$ 的任意奇函数 $W$，在首个完全包围该盒的适用环带开始，将其预测分解为沿 $a_i^o$ 与正交部分，记正交部分为 $R_i^o$。由 (5)、(13) 同一外幂式，
$$
 \frac{\|R_{i+1}^o\|_2}{\|a_{i+1}^o\|_2}
 \le s_1(T^-_{r_i})s_2(T^-_{r_i})
             \frac{\|a_i^o\|_2^2}{\|a_{i+1}^o\|_2^2}
             \frac{\|R_i^o\|_2}{\|a_i^o\|_2}
 \le \vartheta\,\frac{\|R_i^o\|_2}{\|a_i^o\|_2},
 \qquad \vartheta<1.
$$
最后一步先取 $B$ 大使 $C B^{\Delta-\Delta_2}<1/2$，然后取 $s_0$ 足够大使 $g_{Br_i}/g_{r_i}\ge B^{-\Delta}/2$，再令 (5) 误差足够小。这里 $C$ 只依赖粗幂常数、正臂界以及与固定外磁窗的配对，不依赖 $B,a$。令 $\ell_{u,R}(W)$ 为终端带的最小二乘系数，终端半径在 $R$ 的一个小固定倍数以下且与 $R$ 可比。由引理二得终端预测范数 $\le C(g_R/g_u)\|W\|_\infty$，从而 $|\ell_{u,R}(W)|\le C\|W\|_\infty/g_u$。再推到 $Q_R^c$ 得
$$
 \big\|\mathbb E[W-\ell_{u,R}(W)\sigma_0\mid Q_R^c]\big\|_\infty
   \le C (u/R)^\eta (g_R/g_u)\|W\|_\infty ,
 \qquad \eta>0.                                                     \tag{17}
$$
有界倍率下可取零系数，用统一常数。系数在同一尺度、同一局部函数的平移间相同，无须跨 $R$ 选为同一个数。

## 统一磁振幅、持续区间与精确临界点

实际上对各 $u\le c_*S$ 可用一枚与 $R$ 无关的 $\ell_{u,L}$ 使 (17) 同时成立。令 $\ell_{u,L}$ 直接用最后一带 $r_n$ 上的最小二乘系数。记在第 $i$ 带计算的中途系数为 $\ell_i$。与 (13) 一样
$$
 |\ell_{i+1}-\ell_i|
 \le s_1(T^-_{r_i})\,\|R_i^o\|_2/\|a_{i+1}^o\|_2
 \le C\,\|R_i^o\|_2/\|a_i^o\|_2 .
$$
右边从任一项向后几何下降，从而 $|\ell_{u,L}-\ell_{u,R}|\le C(u/R)^\eta\|W\|_\infty/g_u$。用引理一再乘 $\|\mathbb E[\sigma_0\mid Q_R^c]\|_\infty\lesssim g_R$ 即证。对不够容纳任何环带的局部尺度将系数取零，有界倍率时 (17) 仍成立。这里 $\eta$ 可缩小。

取任意 $k'$ 个自旋，最小间距 $\delta' R$，直径至多 $R\le S$，写 $M=\langle\prod_j\sigma_{x_j}\rangle$。给一个与所有这些构形都无关的环面系数 $\theta_L(t)$，有
$$
 |\theta_L(t)|\le C,\qquad
 |M'-k'\theta_L(t)M|\le C_{A,k',\delta'}g_R^{k'} R^{-\eta'},
 \quad 0<\eta'<\min(\eta,q-3).
 \tag{18}
$$
这是[接触项与全律](interpolation.md#接触项与全律)的统一尺度版本。详述系数以保留振幅结论。对每个位移 $z$，$1+|z|_\infty\asymp u$ 取二幂。若 $u\le c_* S$，在 $z$ 与 $0$ 周围取小于 $u/10$ 的分离盒，将 $w_z,\sigma_0$ 各自预测到盒外。两预测相乘为 $Q_{C u}$ 内的奇局部函数 $W_z$，由 (16) 和引理一有 $\|W_z\|_\infty\le C u^{-q}g_u$。有界 $u$ 改取原乘积，常数加大。定义
$$
 c_z=\ell_{Cu,L}(W_z),\qquad \theta_L=\sum_{1+|z|_\infty\le c_* S}c_z .
$$
在壳边界按完整二幂层约定，$c_*$ 足够小，上界 $|c_z|\le C u^{-q}$ 确保可和。对任一距某端 $x_j$ 在 $u\le c_{\delta'}R$ 的插入，给上述小盒外记录后用条件独立，把乘积替为 $W_{z-x_j}$ 的平移。在 $x_j$ 外侧 $\asymp_{\delta'}R$ 处用 (17)，而其它端各自在互不相交小盒先行条件化，代价各为 $C_{\delta'}g_R$。所得误差
$$
 \big|\langle w_z\textstyle\prod_j\sigma_{x_j}\rangle-c_{z-x_j} M\big|
    \le C_{k',\delta'} u^{-q}(u/R)^\eta g_R^{k'}.
$$
其余插入到最近端距离 $u\gtrsim_{\delta'}R$，在插入周围取小倍 $\min(u,S)$ 之盒，同时在各端取小倍 $R$ 之盒，条件独立使代价至多 $C_{k',\delta'}\min(u,S)^{-q}g_R^{k'}$。有 $O_{k'}(u^3)$ 站属于一层，$u>S$ 时直接用总数 $A^3S^3$。将近端系数补齐至 $\theta_L$ 只花 $O_{\delta'}(R^{3-q})$。这就给出 (18)，适用于先固定 $R$ 而 $S$ 任意大的情形。

现在关闭持续条件。参数选择的依赖次序为粗幂与第一组宽松常数、引理一至二的所有固定缓冲、$B$、小误差与环带、引理四所需的有限个矩条件和起始半径、$A$、充分大 $S$。对第一、二组中每个测试，(18) 给 $|M'|\le C g_R^{k'}$，这里用 Wick 与条件 1，且只取有限个阶数及固定最小相对间距。因为 (14) 也给出 $|b_L'|\le C$，可选独立于 $S$ 的 $t_0>0$，使得从初始参数到 $t_0$ 不可能先触及任何一个边界。若最大解在更短时间结束，有限环面上 (12) 在该轨迹末端仍给非零分母，常微分方程可续，矛盾。因而 (15) 对 $0\le t\le t_0$ 成立，期间所有控制一致。无须假定未知模型先验接近最近邻。

记 $B_L(t)=\exp(\int_0^t\theta_L(u)\,du)$，有 $0<c\le B_L\le C$。在此区间可取任意终点 $t_L$；由 (18)
$$
 \left|M_{L,t_L}-B_L(t_L)^{k'}M_{L,0}\right|
 \le C_{A,k',\delta'} g_R^{k'} R^{-\eta'} .
 \tag{19}
$$
给定 $\kappa<t_0/\sup b_L$，由介值定理可取 $t_L=\kappa b_L(t_L)$。取子列使 $b_L(t_L)\to b_*>0$、$B_L(t_L)\to B_*>0$ 及局部自旋律收敛。终点极限是 $b_*(J_0+\kappa D)$ 的 DLR 态。引理一对任一固定半径的正边界磁化通过有限配分和连续性传给终点，故其正边界磁化趋零，零场态唯一，$b_*\le\beta_c(J_0+\kappa D)$。另一方面条件 1 在每个固定点距传入无穷格，$\sum_x G(x)=\infty$，故由[亚临界锐性](https://arxiv.org/abs/1502.03050)有 $b_*\ge\beta_c(J_0+\kappa D)$。这就识别了精确临界点，且自由态正是该极限。

对 (19) 先固定全部格点后取上述子列极限，得到**全尺度振幅比较**
$$
 \left|\left\langle\prod_j\sigma_{x_j}\right\rangle_{J_0+\kappa D}
   -B_*^{k'}\left\langle\prod_j\sigma_{x_j}\right\rangle_{\rm nn}\right|
   \le C_{A,k',\delta'} g_R^{k'} R^{-\eta'} .
 \tag{20}
$$
任取轴向一对，先送 $L\to\infty$ 再令 $R\to\infty$，可见 $B_*^2$ 是两模型轴向二点之比的正常数极限，从而与子列无关。未主张任一核的二点在除以裸幂后有极限。所有固定阶分离点都使用同一个 $B_*$，空间坐标没有变换。

最后用 $R^3 g_R$ 作共同磁单位。固定紧集内每一 Wick 配对积在格胞上的 $L^2$ 范数由 (2) 和 $4\gamma<3$ 一致上盖，故任两坐标近重合部分的总贡献随相对距离阈值趋零。分离部分用 (20)；Schwartz 尾按单位物理盒用 Minkowski 求和。题设 $p$ 的极限方差严格正，方差比趋于 $B_*^2$，各阶混合矩随之归一化同一。Wick 上界给有限维矩确定性与共同连续的二阶 Schwartz 半范数，用核空间 Lévy 连续定理得 $\mathcal S'$ 弱收敛。至此条件定理结束。

## 尚缺的输入

本归约把强幂阈值集中在 (5) 的第一行。实际只要求对某个够大的固定 $B$ 有实现 (10) 的容差与 $s_2(T^+)$ 的严格体积收缩，或在两种指定局部键实际张成的二维面上有同样的外幂收缩。第一种可由 G 得到；第二种可能允许另有不被两键看见的标量。$E_2=3$ 本身只给临界阶的 $u^{-3}$，(18) 的三维和恰不再可和。奇隙只须严格为正。单一热指数的存在、离散谱、中心维数有限或同核共形唯一性，都没有给出 G。对于远邻与最近邻等权的目标，即使得到 G，本页的小参数论证也还须另证延拓。

