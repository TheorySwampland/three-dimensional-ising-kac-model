# 有限表的公平硬币判据与逐点条件方差

## 实验

取 $J_0$ 为三维最近邻核，$J_1$ 为[入口](../../ENTRY.md)中的固定核。对每个充分大的整数 $R$，沿用[两层空边试验](half.md)的两次同种校准。

1. 对第 $i$ 种核，在 $Q_{R^8}$ 外固定全正，调逆温 $t_i$ 使原点磁化等于 $R^{-4}$。令 $\nu_i$ 为该逆温下 $Q_{R^2}$ 内的自由律。取 $a_i\in(0,1)$ 为唯一根
   $$
     E_{\nu_i\otimes\nu_i}\prod_{x\in Q_R}(1+a_i^2\sigma_x\tau_x)=2 .
   $$
2. 在 $Q_{R^2}\setminus\{0\}$ 上独立抛公平硬币得 $Y_x=\pm1$。第 $i$ 张自由图加无量纲实场 $Y_x\operatorname{arctanh}(a_i)$，原点空着。读原点磁化 $m_i(Y)$。两图用同一张表。

**定理。** 采用下列单层输入，按共同非零非负 Schwartz 窗定标，有
$$
 \boxed{\quad X_{J_1,b}\Longrightarrow X_{\rm nn}\quad (b\downarrow0)
   \quad\Longleftrightarrow\quad
    R^3 E_{\rm fair}\big(a_0m_0(Y)-a_1m_1(Y)\big)^2\longrightarrow0 .\quad} \tag{1}
$$
左侧是在各自精确临界点、无限体积自由态、共同坐标下的 $\mathcal S'$ 收敛，并有全部 Schwartz 混合矩收敛。右侧是有限和，其左边的非负数一致有界。也可用概率收敛 $\sqrt{R^3}(a_0m_0-a_1m_1)\to0$。若改用如下有信号的硬币，仍有同一判据。先取 $\sigma\sim\nu_0$，给定自旋后各站独立，$\Pr(Y_x=\sigma_x\mid\sigma)=(1+a_0)/2$。在该版本下，若连原点也掷一枚但留作验证，则期望中的平方差可换成
$$
          (Y_0-a_1m_1(Y))^2-(Y_0-a_0m_0(Y))^2 .
$$
确实 $a_0m_0$ 恰是给定其它硬币的条件均值。

[全格高斯符号判据](../../output/stationary.md)已给出一种单站试验。这里所有随机数都是有限个比特。证明另给出在任意固定物理盒、任意外部报告以及任意部分揭示下的一致条件方差界 (8)，以及公平表与有信号表的局部双向换测度。没有要求第二枚核事先有全极限。尚未证明具体不同的核满足 (1) 右侧。

## 输入与截断

使用[空边稿的单层输入](half.md#单层输入)、最近邻全极限、Wick 上盖及[实场比较](https://arxiv.org/abs/2107.09243)定理 1.1 和推论 1.3。写 $\mu_i$ 为临界无限自由态，$G_i(x)=\mu_i(\sigma_0\sigma_x)$，$g_i(r)=\sqrt{G_i(\lfloor r\rfloor e_1)}$。有 $G_i(x)\asymp g_i(1\vee |x|_\infty)^2$ 及
$$
 c(r/s)^\gamma\le g_i(s)/g_i(r)\le C(r/s)^\alpha,\qquad
 1\le r\le s,\qquad 1/2<\alpha<\gamma<3/4 .
$$
在两份实场相同的半径 $s$ 盒中心，改变任意外部条件所致的磁化差至多 $C g_i(s)$。这是把 FKG 极端边界差用实场比较放回零场，再用全正壁上界。在任意实场下，临界截断二点非负且至多 $G_i$。无限外场由局部截断及上述边界差取得，对每张表都有定义。另用零场内外偶相对协方差，及同律方向的二点核局部强 $L^2$ 收敛，具体见下文。常数可依赖这些输入、固定核及指定的固定物理窗与矩阶。

[空边稿 (4)–(6)](half.md#有限盒选温)给出
$$
 |t_i-\beta_c(J_i)|\le C R^{-8},\qquad
 a_i\asymp R^{-3/2}g_i(R)^{-1},\qquad R^3a_i^4=o(1).              \tag{2}
$$
对每个固定 $K\ge2$，$\nu_i$ 在 $Q_{\lceil KR\rceil}$ 内相对 $\mu_i$ 的密度一致为 $1+O_K(R^{-2\alpha})$，只需将该稿分隔壳的内盒放大固定倍数。

令 $P_i$ 是上述有信号的表在全格、先验换成 $\mu_i$、偏置为 $a_i$ 时的分布，$\pi$ 是全格公平表。对站集 $B$ 和 $z\in B$，写
$$
 b_{i,z,B}(Y)=a_i\langle\sigma_z\rangle_{i,h},\qquad
 h_w=\mathbf1_{\{w\in B\setminus\{z\}\}}Y_w\operatorname{arctanh}(a_i).
$$
期望取临界态加场。由逐站贝叶斯公式，这是给定 $B\setminus\{z\}$ 报告后 $Y_z$ 的条件期望。全格版记为 $b_{i,z}$。由中心边界差，
$$
 R^{3/2}|b_{i,z,B}-b_{i,z}|\le CK^{-\alpha}
       \quad (Q_{\lfloor KR\rfloor}(z)\subset B).                   \tag{3}
$$
同理，$R^{3/2}|a_i m_i-b_{i,0}|\le C(R^{-\alpha}+R^{-2+\gamma})$，逐表成立。先在 $Q_{R^2}$ 保留实场，把逆温调回临界。似然比的对数一致为 $O(R^{-2})$，与实场无关。再用临界中心边界差。

## 两种表的局部比较

固定 $K\ge2$，令 $B=Q_{\lceil KR\rceil}$。$P_i$ 在 $B$ 的边际对公平表的密度为
$$
   h_i(Y)=E_{\mu_i}\prod_{z\in B}(1+a_iY_z\sigma_z).
$$
这里及下文 $h_i$ 仅指密度。其平方积分为两副本重叠母函数，满足
$$
 E_\pi h_i^2=E_{\mu_i\otimes\mu_i}\prod_{z\in B}(1+a_i^2\sigma_z\tau_z)
   \le E_{\mu_i\otimes\mu_i}\exp\left(a_i^2\sum_{z\in B}\sigma_z\tau_z\right)
   \le C_K .                                                       \tag{4}
$$
最后一步用[空边稿 (9) 的指数矩证明](half.md#从全律到一半)，把 $Q_R$ 换成 $B$ 后仍只需有限个颜色和依赖 $K$ 的固定个小盒。此上界不需要场律收敛。

改变一枚公平号 $Y_w$，$b_{i,z,B}$ 的振幅至多为 $Ca_i^2G_i(z-w)$，由实场导数和截断二点上盖得到。因此振幅的平方和至多为
$$
 C a_i^4\sum_{w\in B}G_i(z-w)^2
          \le C_K a_i^4 R^3 g_i(R)^4\le C_K R^{-3}.
$$
这里用 $4\gamma<3$。公平表下该读数是奇函数，故由有界差分及 (4)，对每个固定 $q<\infty$，
$$
 \sup_{z\in B}\|R^{3/2} b_{i,z,B}\|_{L^q(\pi)}
    +\sup_{z\in B}\|R^{3/2} b_{i,z,B}\|_{L^q(P_j)}\le C_{q,K}.
                                                                    \tag{5}
$$
这也给全格版的固定阶矩，只需在以 $z$ 为心、$K=2$ 的盒上使用 (3)。

反方向，$\log h_i$ 对第 $z$ 枚号的两值差等于 $2\operatorname{arctanh}(b_{i,z,B})$。公平积测度的方差张量化及 (5) 给 $\operatorname{Var}_\pi\log h_i\le C_K$。由 $E_\pi h_i=1$ 和 (4)，事件 $h_i\ge1/2$ 的公平概率有正下界。所以 $E_\pi\log h_i$ 一致有下界，也由 Jensen 不大于零。这证明
$$
  E_\pi|\log h_i|^2\le C_K,\qquad
  \pi(A)\le C_K L^{-2}+e^L P_i(A),\qquad
  P_i(A)\le C_K\pi(A)^{1/2}                                       \tag{6}
$$
对每个 $L>0$ 及 $B$ 内事件成立。中式按 $h_i<e^{-L}$ 划分。

由此对
$$
                   U_R=R^{3/2}(b_{0,0}-b_{1,0})
$$
在 $\pi$ 和 $P_0$ 下的依概率趋零等价。给定阈值 $\epsilon>0$，固定 $K$ 使 (3) 截断两项总误差小于 $\epsilon/4$。若一边趋零，截断后超过 $\epsilon/2$ 的事件在该边概率趋零，用 (6) 传给另一边，再恢复外部。对有限有信号版本也相同，因为固定盒上的先验相对误差 $O_K(R^{-2\alpha})$ 经相同报告核后保留。由 (5)、(3) 及有限盒比较，三种表均有一致的第四矩上界。连同 (3) 后的有限读数误差，所需比较均等价于 $E_{P_0}U_R^2\to0$。

## 同律推出公平表比较

记 $s_i(R)$ 为共同参考窗在尺度 $R$ 的磁和标准差。若两场同律收敛，则由[空边稿末段](half.md#从全律到一半)，$a_i s_i(R)/R^{3/2}$ 趋于同一正数。对任一固定 $K$ 以及上述 $B$，下式对三种 $(i,j)$ 组合趋于同一有限值，
$$
 \sum_{S\subset B}2^{|S|}\widehat h_i(S)\widehat h_j(S)
   =E_{\mu_i\otimes\mu_j}\prod_{z\in B}(1+2a_i a_j\sigma_z\tau_z).
$$
左边用公平表的 Walsh 系数 $\widehat h_i(S)=a_i^{|S|}\mu_i(\sigma_S)$。右边的对数乘积与 $2a_i a_j\sum_{z\in B}\sigma_z\tau_z$ 之差一致为 $O_K(R^3a_i^2a_j^2)=o(1)$。指数矩收敛用空边稿 (9)，同样把指示窗换成固定物理盒，格胞二点核的 $L^2$ 尾和小盒分色估计照用。

设 $D_z$ 为固定其余号时正负两值之差的一半，$A_z$ 为两值平均。用 $1+|S|\le2^{|S|}$ 作 Parseval 求和，得
$$
 \|h_0-h_1\|_{L^2(\pi)}^2+
       \sum_{z\in B}\|D_z(h_0-h_1)\|_{L^2(\pi)}^2\longrightarrow0 .
                                                                    \tag{7}
$$
又 $D_zh_i=b_{i,z,B}A_zh_i$ 且 $h_i=(1+Y_z b_{i,z,B})A_zh_i$，$|b_{i,z,B}|\le a_i=o(1)$。由 (6)–(7)，在公平表下 $\max_{z\in B}(A_zh_0)^{-1}$ 依概率有界，$\max_{z\in B}|A_zh_1/A_zh_0-1|$ 依概率趋零。于是
$$
 b_{0,z,B}-b_{1,z,B}
    =\frac{D_z(h_0-h_1)}{A_zh_0}
       + b_{1,z,B}\left(\frac{A_zh_1}{A_zh_0}-1\right)
$$
的平方和依概率趋零，第二项用 (5)。平方和的二次矩也由 (5) 一致有界，故期望趋零。只保留 $z\in Q_R$，由 (3) 换回全格读数。平移不变性给 $\limsup_R E_\pi U_R^2\le C(K-1)^{-2\alpha}$，令 $K\to\infty$。

## 逐点条件方差

对 $P_i$ 的报告，固定任意 $B$ 外表和任意部分 $B$ 内表。余下的点集记为 $S$，其条件律记为 $Q$。条件核均用实场极限定义，故下式对每张外表成立。对任意实函数 $F(Y_S)$，
$$
 \boxed{\quad
 \operatorname{Var}_Q F\le C_K\sum_{z\in S}
      E_Q\operatorname{Var}_Q(F\mid Y_{S\setminus\{z\}}).
          \quad}                                                  \tag{8}
$$
常数不依赖 $R$、固定的站集及号表。

证明时记 $N=|B|$，$k=|S|$。余下报告各自的方差至少为 $1-a_i^2$，两枚不同报告的协方差等于 $a_i^2$ 乘当前后验自旋的截断二点。因此把各 $Y_z$ 中心化并除以其标准差，所得 Gram 矩阵的最大特征值至多为 $1+\eta_k$，其中
$$
 \eta_k=C_K(k/N)^{1-2\gamma/3}.
$$
确实非对角绝对行和至多 $Ca_i^2 k g_i(k^{1/3})^2$，将距该站不超过 $k^{1/3}$ 的点分壳求和，其余至多 $k$ 个点用二点上界即可。再用 (2) 和幂界。

每个非退化二值变量的中心化读数空间是一维，所以上述 Gram 上界给出
$$
        \sum_{z\in S}\operatorname{Var}_Q E_Q(F\mid Y_z)
                 \le(1+\eta_k)\operatorname{Var}_Q F .
$$
令 $C_k$ 是固定 $R,K$ 下所有剩余 $k$ 站情形的最佳共同方差常数，$C_1=1$。在每个 $Y_z$ 上分解总方差，并在给定该号时使用 $C_{k-1}$，得到
$$
 (k-1-\eta_k)\operatorname{Var}_Q F
 \le\sum_z E_Q\operatorname{Var}_Q(F\mid Y_z)
 \le(k-1)C_{k-1}\sum_w E_Q\operatorname{Var}_Q(F\mid Y_{S\setminus\{w\}}).
$$
因 $\rho=1-2\gamma/3\in(0,1)$，$\max_{2\le k\le N}\eta_k/(k-1)=O_K(N^{-\rho})$，且其和为 $O_K(1)$。对充分大的 $R$，递推所得乘积 $\prod_{k=2}^N(1-\eta_k/(k-1))^{-1}$ 一致有界，证得 (8)。

## 从逐站预测恢复全律

固定 $K$ 充分大，对共同的 $B$ 外表 $\omega$，用 $P,Q$ 表示 $P_0,P_1$ 各自给定 $\omega$ 后的 $B$ 内条件律。取 $F=\sqrt{dP/dQ}$。由 Cauchy 不等式拆开平方差，
$$
 d_{\rm TV}(P,Q)^2\le1-(E_Q F)^2=\operatorname{Var}_Q F .
$$
给定除 $z$ 外的号，写 $\bar P,\bar Q$ 为余号的边际，$p,q$ 为 $z$ 站条件概率向量。单站条件方差为
$$
 \frac{d\bar P}{d\bar Q}
    \left(1-\Big(\sum_{y=\pm1}\sqrt{p_yq_y}\Big)^2\right)
 \le C\frac{d\bar P}{d\bar Q}\,(b_{0,z}-b_{1,z})^2 .
$$
这是因为括号至多为 $\sum_y(\sqrt{p_y}-\sqrt{q_y})^2$，而两份条件概率均在 $[1/4,3/4]$ 内。此处预测使用共同外表和盒内其余所有报告，正是全格读数。代入 (8)，再按 $P_0$ 外表平均，由平移不变性得
$$
   E_{P_0(d\omega)}d_{\rm TV}(P,Q)^2
        \le C_K\sum_{z\in B}E_{P_0}(b_{0,z}-b_{1,z})^2
        \le C'_K E_{P_0} U_R^2.                                    \tag{9}
$$

在 $Q_R$ 上比较两份**无条件**边际，只需考虑翻号偶、绝对值至多一的测试，因为无条件表翻号对称。对任意这种测试，第 1 号模型在给定 $\omega$ 后的期望与原期望的差至多 $C K^{-2\alpha}$。确实先只给定有限个外号，积分内号后得到自旋的偶测试，外号的似然与其翻号的平均是非负偶外部函数。对两函数用[空边稿的内外偶相对协方差](half.md#单层输入)，除以外部函数的期望即可。最后由实场局部极限取遍整个外部。因而
$$
 d_{\rm TV}\big((P_0)_{Q_R},(P_1)_{Q_R}\big)
      \le C K^{-2\alpha}+C_K (E_{P_0}U_R^2)^{1/2}.
$$
先让 $R\to\infty$，再令 $K\to\infty$，左侧趋零。

最后用有限先验 $\nu_i$ 替换两层自旋，令 $H_i$ 是相应的 $Q_R$ 报告密度。由 (2) 后的相对比较，$\|H_0-H_1\|_1\to0$。对任意公平表函数 $H$，
$$
       \|H\|_4^2\le\sum_{S}3^{|S|}\widehat H(S)^2 .
$$
写 $H=A+Y_z D$，则 $\|H\|_4^4=E(A^4+6A^2D^2+D^4)\le(\|A\|_4^2+3\|D\|_4^2)^2$，逐站归纳即得。对 $H_i$，右端是偏置乘积换为 $3a_i^2$ 的同种重叠母函数，按 (4) 及有限先验相对比较一致有界。所以 $\|H_0-H_1\|_2\to0$。由校准 $\|H_i\|_2^2=2$，故
$$
 \frac1{p_R}=\langle H_0,H_1\rangle
      =2-\tfrac12\|H_0-H_1\|_2^2\longrightarrow2 .
$$
这里 $p_R$ 正是[空边稿 (1)](half.md#判据)的异种空边概率。该稿 (7)–(8) 及其后的换窗论证给出全律和全部混合矩，证毕。
