# 用彼此远离的两源站集局部化几何协方差

采用 [vacuum.md](vacuum.md) 的 $X,Z,K=\{K_1,K_2\},D,a=g_R/g_r,\ x=r/R$。$K$ 是整数总流的两枚完整源分量的无序站集，已忘记源位置与连接顺序。写
$$
 K_{\le u}=\{K_1\cap Q_u,K_2\cap Q_u\},\qquad
 K_{\ge v}=\{K_1\cap Q_v^c,K_2\cap Q_v^c\}.
$$
两侧不共享次序。这些是全图站集的局部限制，**不要求能在局部整数图中认出全图归属**。

## 一端截断

取任意有界的类型偶函数 $f(d_X),h(d_Z)$，上确界至多一。设 $f_*,h_*$ 为 [vacuum.md (2)](vacuum.md#结论) 中给定两源站集后的均值。定义 $F_u$ 为只删 $K$ 在 $Q_u$ 内的部分、将其余位置全部还原为原格时，按同一方式计算的均值。在已删的两枚站集上分别置 $d=+1,-1$，其它各站用剩余图上两份独立自由自旋的乘积。$H_v$ 同理只删 $K$ 在 $Q_v^c$ 的部分。$F_u,H_v$ 分别是 $K_{\le u},K_{\ge v}$ 的函数。对某个 $\delta>0$，
$$
 \begin{aligned}
     |F_u-f_*|&\le C (g_u/g_r)^2,&
   \mathbb E_\bullet |F_u-f_*|&\le C(g_u/g_r)^2 (r/u)^\delta,\\
     |H_v-h_*|&\le C (g_R/g_v)^2,&
   \mathbb E_\bullet |H_v-h_*|&\le C(g_R/g_v)^2 (v/R)^\delta
 \end{aligned}                                                     \tag{1}
$$
分别在 $C_0r\le u\le R,\ r\le v\le R/C_0$ 上成立。若格点取整导致支撑接触截面，将截面外推一格。

证明第一行。实际余图中先把被删站补为独立公平自旋。要从它得到 $F_u$ 所需的图，只改变 $Q_{u-2}^c$ 上的键。在单份中，此重权为翻号偶，故在 $X$ 上的相对密度改变量至多 $C d_D(X,Q_{u-2}^c)^2$，由[有限图偶赔率](../finite-thermal.md#两组记录的有限图比较)。接线时孤点不影响二点。两份独立重权分别用此界，已固定的类型不变，故同一上盖适用于这次均值之差。无须把恢复键的总强度取小。由 GKS 补图给第一项。由 [subinterval.md (1)](subinterval.md#命题) 取平均给第二项。倍率不足时直接用有界性。外端完全同理。

## 严格分离的展开

取 $N=\lfloor\log_2(R/r)\rfloor$，$u_i=2^i C_0 r,\ v_j=2^{-j}R/C_0$。取最大 $n$ 使 $u_n\le R$ 且 $v_n\ge r$，故 $n=N+O(1)$。定义局部增量
$$
 \begin{array}{ll}
 A_0=F_{u_0},\quad A_i=F_{u_i}-F_{u_{i-1}},&
                         \alpha_i=(g_{u_i}/g_r)^2,\\
 B_0=H_{v_0},\quad B_j=H_{v_j}-H_{v_{j-1}},&
                         \beta_j=(g_R/g_{v_j})^2 .
 \end{array}
$$
对某个固定 $0<\omega<1$ 和 $\delta_1>0$ 有
$$
 \boxed{\quad
 k\operatorname{Cov}_\nu(f,h)=
    k\!\sum_{i+j\le (1-\omega)N}\operatorname{Cov}_\bullet(A_i,B_j)
                       +O(k a^2 x^{\delta_1}).\quad}                \tag{2}
$$
每一项都在两端真实局部限制上计算，读数的空间支撑比 $v_j/u_i\ge c x^{-\omega}$。系数满足
$$
  \|A_i\|_\infty\le C\alpha_i,\qquad
  \mathbb E_\bullet |A_i|\le C\alpha_i 2^{-\delta i},               \tag{3}
$$
$B_j$ 同理用 $\beta_j$。若原测试已作立方平均，增量分别保持这一不变性。

事实上 (3) 直接来自 (1)。先在 [vacuum.md (2)](vacuum.md#结论) 中以 $F_{u_n},H_{v_n}$ 替换 $f_*,h_*$，费用至多 $Ck a^2 x^\delta$，必要时减小 $\delta$。望远镜展开。每项的绝对协方差由 (3) 至多
$$
                 C\alpha_i\beta_j\,2^{-\delta\max(i,j)} .
$$
由 $a(s,t)=g_t/g_s$ 的滑动幂，
$$
         \alpha_i\beta_j=a^2(g_{u_i}/g_{v_j})^2
           \le C a^2\, 2^{2\gamma(N-i-j)_+}.
$$
因此所有 $i+j>(1-\omega)N$ 的项合计至多
$C(N+1)^2 a^2 2^{2\gamma\omega N-\delta(1-\omega)N/2}$。先取小 $\omega$ 再吸收多项式即证 (2)。

## 对第二能量的含义

令 $T_{\rm loc}$ 为 (2) 右侧有限和连同 $k$ 的绝对值，在 [probe.md (1)–(2)](probe.md#读数与结论) 保证的固定前缀上取最大，$C_0$ 取到能容纳该前缀。则
$$
  c\mathcal S-C k a^2 x^{\delta_1}
           \le T_{\rm loc}\le C\mathcal S+C k a^2 x^{\delta_1}.       \tag{4}
$$
若 $E_2<e+2\Delta+\delta_1$，由 [norm.md (1)](norm.md#结论) 及磁、热幂，误差就是 $o(\mathcal S)$。故此范围的第二层若存在，必在两枚无序源站集的**相隔越来越远的局部限制**上留有信号，包含磁对不可见层。

更具体地，以 $\alpha_K(u,v)$ 表 $K_{\le u},K_{\ge v}$ 上所有分别立方不变且上确界不超过一的读数间绝对协方差上确界，概率仍是最初 $r,R$ 的 $\mathbb P_\bullet$。如果在 (2) 所有尺度对上有
$$
                         \alpha_K(u_i,v_j)\le C(u_i/v_j)^p,
$$
其中 $p>0$，则
$$
        E_2\ge e+\min\{2\Delta+\delta_1,\ P_*(p)\},
 \quad  P_*(p)=
 \begin{cases}
       p,&p\le2\Delta,\\
       2\Delta+(p-2\Delta)\max\{\omega,\delta/(2p+\delta)\},
                          &p>2\Delta .
 \end{cases}                                                       \tag{5}
$$
这是一个条件推论。确实令 $z=(i+j)/N$。由磁二点正则变化，$\alpha_i\beta_j\le C_\epsilon 2^{-(2\Delta-\epsilon)Nz}$。除这一因子以外，每个协方差还可在 $C2^{-p(1-z)N}$ 与 $C2^{-\delta zN/2}$ 中取小者，分别用假设及 (3)。故在 $0\le z\le1-\omega$ 上求
$$
           \min_z\left(2\Delta z+
                     \max\{p(1-z),\delta z/2\}\right)
$$
即得 $P_*(p)$。因为 $p>2\Delta$ 时极小点为 $\min(1-\omega,2p/(2p+\delta))$，其余情形可取零。多项式项数只损任意小幂，结合 (4) 和 [norm.md](norm.md) 令 $\epsilon\downarrow0$ 得证。

本篇没有给出 $\alpha_K$ 的所需幂上盖。定位误差的额外幂为严格正数，但未证明 $e+2\Delta+\delta_1>3$。
