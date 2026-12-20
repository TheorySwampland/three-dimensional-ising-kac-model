# 小有号偶势的临界锐性与同步调温

考虑[全平移多体构造](many-body.md)中固定的一枚势
$$
       \Phi_t=b_c\sum_e Z_e+\sum_x V_{x,t},\qquad
       Z_{ij}=\sigma_i\sigma_j,\qquad
       \|V_{x,t}\|_\infty\le Ct,
$$
其中 $e$ 为最近邻无向边。各 $V_{x,t}$ 是同一翻号偶函数的平移，支撑在 $x+Q_M$，$Q_r=[-r,r]^3\cap\mathbb Z^3$。同步调温即采用指数 $\beta\Phi_t$。本稿证明，对充分小的固定 $t>0$，
$$
     \boxed{\quad \beta_c(t)=1,\qquad
       \langle\sigma_0\rangle^+_{\beta\Phi_t}\ge c(\beta-1)
                              \quad(1<\beta\le2).\quad}             \tag{1}
$$
$0\le\beta<1$ 时 Gibbs 态唯一、零场二点指数衰减。这里 $c>0$ 可在小 $t$ 上统一，衰减常数可依赖 $\beta,t$。实际用到的多体模型输入只有自旋 FKG 格条件、$\beta=1$ 时唯一态与无穷磁化率，以及远离一的小逆温区间的[双层比较 (14) 及其证明](many-body.md#同步改变温度的双向界)。构造点的磁场同律结论沿用该文列出的研究输入。这就把其中的固定变体放到自身精确临界点，仍允许有号的多体项。

论证采用 [Duminil-Copin、Raoufi、Tassion 的判定树方法](https://arxiv.org/abs/1705.03104)和 [Panagiotis、Veitch 在随机连接率下先读环境的思路](https://arxiv.org/abs/2605.31344)。此处的环境在一个盒内可以带有符号任意的弱相互作用。关键是读一条边以前先读完一圈环境，使每个尚有两位未读的环境盒都保有一条完整的局部回路。下面直接证明所需的不等式，不假设退火后的边律满足 FKG 格条件。

## 环面上的联合律

用边长 $L$ 的充分大周期格，零场，$\beta\in[1/2,2]$。按[随机最近邻键表示 (3) 及严格余量 (4)](annealed.md#随机最近邻键的精确表示)，对 $K_e=\beta b_c$、局部势 $\beta V_{x,t}$ 用固定 $a>0$ 及树 $T_x\subset x+Q_M$。每个 $i=(x,e)$、$e\in T_x$ 给一位 $s_i\in\{-1,1\}$。记
$$
 J_e=\beta b_c+a\sum_{x:e\in T_x}s_{x,e},\qquad
 \rho(s)\propto Z(J,0)\prod_x p_x(s_x).
$$
$Z(J,0)$ 为这组最近邻强度的 Ising 配分函数。$J_e$ 在固定正紧段内，$\|p_x-1\|_\infty+\|\partial_\beta\log p_x\|_\infty\le Ct$。后者直接对有限 Walsh 变换求导。$\rho$ 满足 FKG 格条件。

给定 $s$ 取相应的 FK 边 $\omega_e\in\{0,1\}$，开边参数 $q_e=1-e^{-2J_e}$，簇数权为 $2$ 的簇数次方。记联合律为 $\mu$。在取回自旋时，各开簇独立配公平号。确实，
$$
   e^{J_e Z_e}=e^{-J_e}+(e^{J_e}-e^{-J_e})
                       \mathbf1_{\{\sigma_i=\sigma_j\}},\qquad e=ij .
$$
选第一项为闭、第二项为开。对所有边展开，给定 $s$ 的 FK 律即得，按 $\rho$ 混合后自旋边缘是原多体周期律。固定 $s$ 的边律正关联，且随各 $J_e$ 递增。前一事实由簇数的超模性与 FKG 得到，后一事实可对任一递增事件求导，导数为边协方差乘正系数。故 $\mu$ 对全部位和边联合正关联，由全协方差公式先在给定 $s$ 下比较，再对 $\rho$ 比较即可。

## 哪些已读集合可以使用

把环境位也改写成零一坐标 $\xi_i=(1+s_i)/2$，和 $\xi_e=\omega_e$ 一起组成坐标表 $I$。每次只读一个坐标，规定

> 读边 $e$ 以前，凡 $x+Q_{M+1}$ 含 $e$ 的至少一个端点，先读完 $s_x$ 的全部位。

一个坐标集合 $A$ 满足此包含规则即称容许。规则对具体读数没有限制。我们证明对容许 $A$ 和任一递增 $f$，
$$
              \eta\longmapsto \mathbb E_\mu[f\mid \xi_A=\eta]
                       \quad\text{递增}.                           \tag{2}
$$

只需证明固定 $A$ 或固定 $A$ 删去一个坐标后的任意读数，剩下的联合律均正关联。后者对被删坐标与 $f$ 取协方差，就给出 (2) 的每个单坐标差。记实际固定的集合为 $D$。在图上删掉已读闭边，收缩已读开边，保留其余边，包括可能的自环及重边，记所得图为 $G_D$。将环境已读位固定后，其余环境权正比于
$$
    \prod_x p_x(s_x)\,
    Z_{G_D}(J,0)\,
    \prod_{e\ \text{已读闭}}e^{-J_e}
    \prod_{e\ \text{已读开}}(e^{J_e}-e^{-J_e}).                   \tag{3}
$$
自环在配分函数中贡献 $e^{J_e}$。已读边所涉及的环境位若有尚未固定的，最多只有从 $A$ 删掉的那一位。因此最后两个乘积的对数没有任何两位混合差。

配分函数项的每个两位对数混合差均非负，由 Griffiths 第二不等式积分即得，已消失的边按零计算。唯一需压过有号误差的是同属一个 $x$ 的两枚未固定的位。若 $x+Q_{M+1}$ 内有已读边端点，按 $A$ 的容许性，该盒至多剩一位。因此有两位时，整个 $x+Q_{M+1}$ 未参与删边或缩点。[局部严格余量的边界版本](annealed.md#有界距离的严格余量)给出配分函数对这两位的对数混合差至少 $4a^2c_0>0$，足以压过 $\log p_x$ 的 $O(t)$ 误差。故 (3) 满足 FKG 格条件。给定环境的未读边仍为 $G_D$ 上通常的 FK 律，正关联且随未固定位递增。再用全协方差公式即证所需的联合正关联，从而得 (2)。

## 容许顺序的判定树不等式

设递增零一函数 $f$ 由一棵自适应判定树计算，其每段已读集合都容许，$\delta_i$ 为停止前含停止步查询 $i$ 的概率。则
$$
        \operatorname{Var}_\mu(f)
             \le\sum_{i\in I}\delta_i\operatorname{Cov}_\mu(f,\xi_i).
                                                                    \tag{4}
$$
树的额外随机性可事先固定，最后平均。停止后按先环境再边的方式补全未读坐标，仍保持每段容许。用两个独立均匀变量列 $U_j,\widetilde U_j$。原树用 $U_j$ 按已读条件概率逐位生成原样本 $X$，均匀变量越大越倾向取一。记此过程中选出的顺序为 $i_1,\ldots,i_{|I|}$，停止时刻为 $\tau$。

令 $X^{(j)}$ 沿**同一原顺序**，用 $\widetilde U_1,\ldots,\widetilde U_j,U_{j+1},\ldots$ 重新生成，每步条件概率取自这份新样本自己的前缀。$X^{(0)}=X$。给定原树的停止历史，$X^{(\tau)}$ 仍有律 $\mu$，而 $f(X)$ 已确定。故
$$
  2\operatorname{Var}_\mu(f)
      \le\sum_j\mathbb E\left[
             \mathbf1_{\{\tau\ge j\}}
             |f(X^{(j)})-f(X^{(j-1)})|\right].                     \tag{5}
$$

给定原树第 $j$ 步以前的历史，$\{\tau\ge j\}$、原前缀坐标集 $A$ 及本步坐标 $i$ 都已确定。两份新样本共同的重抽前缀 $Y$ 服从 $\mu_A$。给定 $Y$ 后，本步两值独立同律，取一概率 $p=\mu(\xi_i=1\mid Y)$。从此后两份样本使用同一顺序与相同均匀数。若本步两值不同，由 (2) 逐步比较，取一的样本逐坐标大于等于取零的样本。

这里不能先固定原树的整个未来顺序再宣称未来均匀数独立。正确的边缘结论是，给定上述原历史、$Y$ 和本步两值后，各份样本的后缀分别有给定自己前缀的条件律。事实上每个未来坐标都由已消耗的随机数选定，下一均匀数独立于它们。对任意末端测试 $g$，在某份样本当前前缀上计算 $\mu$ 的条件期望，沿每一步取下一均匀数的平均后回到当前值，不论选择哪个未读坐标。迭代至所有坐标读完即得边缘结论。这也说明为什么只需 (2) 对各容许集合成立，无需更换为任意排列。

故给定原历史和 $Y$ 的绝对差期望为
$$
 2p(1-p)\big(\mathbb E_\mu[f\mid Y,\xi_i=1]
                 -\mathbb E_\mu[f\mid Y,\xi_i=0]\big)
     =2\operatorname{Cov}_\mu(f,\xi_i\mid Y).
$$
对 $Y$ 平均至多 $2\operatorname{Cov}_\mu(f,\xi_i)$，因两项条件均值由 (2) 随 $Y$ 递增，$\mu_A$ 正关联。代回 (5) 即证 (4)。

## 同步逆温导数支付全部坐标

对固定递增边事件 $f$，写 $F(s)=\mathbb E[f\mid s]$，$g_e(s)=\langle Z_e\rangle_{J,0}$，$P_e(s)=\mathbb E[\omega_e\mid s]=q_e(1+g_e)/2$。由 FK 开闭赔率及环境权，
$$
 \begin{aligned}
 \frac d{d\beta}\mu(f)
  &=\mathbb E_\rho\sum_e\frac{2b_c}{q_e}
                      \operatorname{Cov}(f,\omega_e\mid s)
                   +\operatorname{Cov}_\rho(F,H),\\
 H&=b_c\sum_e g_e+\sum_x\partial_\beta\log p_x(s_x).
 \end{aligned}                                                      \tag{6}
$$
有固定 $c_1>0$ 使
$$
         H-c_1\sum_e P_e-c_1\sum_{i\ \text{环境位}}\xi_i
                        \quad\text{递增}.
$$
确实，翻正 $i=(x,e)$，以 $\nabla_i$ 记全差，则 $\nabla_i g_f\ge0$，$\nabla_i g_e\ge 2ac_0$，由同边的方差下界得到。只有 $q_e$ 改变，因此 $\sum_f\nabla_i P_f\le 1+\sum_f\nabla_i g_f$，环境权导数误差至多 $Ct$。先取 $c_1$ 小，再取 $t$ 小即得。由 $\rho$ 正关联和 $F$ 递增，(6) 两项合起来给
$$
            \frac d{d\beta}\mu(f)
                 \ge c_2\sum_{i\in I}\operatorname{Cov}_\mu(f,\xi_i).
                                                                    \tag{7}
$$
此处用到每条边的全协方差恰是条件协方差均值加 $\operatorname{Cov}_\rho(F,P_e)$。常数独立于 $f,L$ 和所取温度。

## 一臂事件和加边界

取 $n\ge1$，$L>8(n+M+2)$。记
$$
       f_n=\mathbf1_{\{0\leftrightarrow\partial Q_n\}},\qquad
       \theta_{n,L}=\mu(f_n),\qquad
       S_{n,L}=\sum_{j=0}^{n-1}\theta_{j,L},\qquad \theta_{0,L}=1,
$$
其中 $\partial Q_n$ 指 $\ell^\infty$ 半径恰为 $n$ 的球面。由第一出点只需看 $Q_n$ 内边。均匀取 $k\in\{1,\ldots,n\}$，在此盒内探索碰到 $\partial Q_k$ 的全部开簇。每次有待检边，先按容许规则补读所需的环境位。任一从原点到外球面的路必经该球面，故树能计算 $f_n$。

读到边 $ij$ 要求至少一端 $z$ 在盒内连到 $\partial Q_k$。其概率至多 $\theta_{||z|_\infty-k|,L}$，由平移和最短距离得出。对 $k$ 求和至多 $4S_{n,L}$，因每个差值至多出现两次，且 $\theta_{n,L}\le1$。任一环境位只能由其加大盒附近有界多条边触发，故所有坐标的查询概率至多 $CS_{n,L}/n$。由 (4)、(7) 及原点全部入射边同时闭合的统一正概率下界，
$$
           \frac d{d\beta}\theta_{n,L}
                  \ge c_3\,\frac{n}{S_{n,L}}\,\theta_{n,L}.         \tag{8}
$$
最后所用下界可在给定环境的 FK 律中逐边以 $1-q_e$ 下估闭边条件概率。

特别有
$$
           \theta_{n,L}(\beta)\le
                m_n^+(\beta):=\langle\sigma_0\rangle^+_{Q_{n-1},\beta\Phi_t}.
                                                                    \tag{9}
$$
为证此式，在联合律中取回自旋，令 $D$ 为 $Q_{n-1}$ 的整个周期格补集。给定开边，$D$ 全正的概率是 $2^{-k_D}$，$k_D$ 为碰到 $D$ 的簇数，因此 $2^{-k_D}$ 随开边递增。条件于 $D$ 全正后，原点的条件均值正是所在簇碰到 $D$ 的指示量。于是
$$
             m_n^+(\beta)=\frac{\mu(f_n 2^{-k_D})}{\mu(2^{-k_D})}
                          \ge\theta_{n,L}(\beta)
$$
由联合正关联得证。有限程及 $L$ 的选取保证上式左端恰是无限格加边界盒，不需要对无限 FK 簇的数目作任何假设。

## 跨过同步逆温一

下文所有极限先用足够大的环面，避免对无限体积概率求导。设 $1/2\le b<b'\le2$。由 (8) 的单调性及积分，
$$
        \theta_{n,L}(b)\le
             \exp\big\{-c_3(b'-b)n/S_{n,L}(b')\big\}.              \tag{10}
$$
再记 $T_{n,L}=\sum_{j=1}^n\theta_{j,L}/j$，有
$$
 \begin{aligned}
 T'_{n,L}
    &\ge c_3\sum_{j=1}^n\frac{\theta_{j,L}}{S_{j,L}}
      \ge c_3\log S_{n+1,L},\\
 T_{n,L}(b')&\ge c_3(b'-b)\log S_{n+1,L}(b).
 \end{aligned}                                                      \tag{11}
$$
第二个不等号用 $\log(1+u)\le u$，末行再用单调性。

先取 $1<b<\beta\le2$。选环面子列使对每个 $n$，$S_{n,L}(b)$ 有极限 $S_n(b)$。则
$$
                    \limsup_n\frac{\log S_n(b)}{\log n}=1 .
$$
否则有 $\alpha>0$ 使充分大 $n$ 时 $S_n(b)\le n^{1-\alpha}$。对每个 $|z|_\infty=n$，周期格在逆温一的 $\langle\sigma_0\sigma_z\rangle$ 等于连通概率，至多 $\theta_{n,L}(1)$。由逆温一的唯一性及 (10)，先送 $L\to\infty$ 得无限格两点上界 $\exp(-c_3(b-1)n^\alpha)$。这与无穷磁化率矛盾。现在对 (11) 在 $b'=\beta$ 用 (9)，先沿环面子列取极限，再除以 $\log n$ 取上极限，得到
$$
      \langle\sigma_0\rangle_{\beta\Phi_t}^+
         =\lim_n\frac1{\log n}\sum_{j=1}^n\frac{m_j^+(\beta)}j
         \ge c_3(\beta-b).
$$
加边界极限存在由自旋 FKG 得出。令 $b\downarrow1$，给出 (1) 的有序侧。

对 $b\in[1/2,1)$，先说明加态磁化为零。在周期格加统一场 $0<h\le1$，由[温度比较 (1)–(2)](annealed.md#定理)对有限体积磁化求同步逆温导数，得
$$
 \frac d{d\beta}\langle\sigma_0\rangle_{\beta,h}
   =\operatorname{Cov}_{\beta,h}(\sigma_0,\Phi_t)
   \ge(b_c-Ct)\operatorname{Cov}_{\beta,h}
           \left(\sigma_0,\sum_e Z_e\right)\ge0 .
$$
故对每站压强 $P_\beta(h)$ 有 $P_b(h)-P_b(0)\le P_1(h)-P_1(0)$，先在环面积分再取极限即可。有限程有界势的压强极限可由分盒相加、分割面附近每站代价有界得出，且周期与加边界的每站差趋零。

为明确零场方向，对任意 $\beta$ 用加边界盒内磁化平均夹住压强差商。下端用场零的平均，至少为零场无限体积加态磁化。上端用场 $h$ 的平均，对离外边界至少 $r$ 的点至多为该点居中的半径 $r$ 加边界磁化。先送大盒趋于无穷，再送 $h\downarrow0$，最后送 $r\to\infty$，即知压强右导数等于零场加态磁化。由于逆温一的右导数为零，逆温 $b$ 亦然。翻号及 FKG 单调耦合给 Gibbs 态唯一。

最后取 $1/2\le\beta<b<b'<1$。(9) 及 $m_j^+(1)\to0$ 给 $T_{n,L}(1)=o(\log n)$，一致于上述环面。用 (11) 在 $b'$ 与一之间得 $\log S_{n+1,L}(b')=o(\log n)$。用 (10) 在 $b,b'$ 之间得 $\theta_{n,L}(b)\le e^{-c\sqrt n}$ 对所有充分大 $n$ 成立，故 $S_{n,L}(b)$ 一致有界。再用 (10) 在 $\beta,b$ 之间得到 $\theta_{n,L}(\beta)\le e^{-c' n}$。由唯一性传给无限格二点。$0\le\beta<1/2$ 已由[双层比较](many-body.md#同步改变温度的双向界)涵盖。因而定义为加态磁化严格为正的逆温下确界的 $\beta_c(t)$ 恰等于一。

本稿的锐性论证只用到构造点的唯一性和无穷磁化率作为临界定位数据。在这个意义上，严格局部回路余量把小有号多体势纳入了同步调温的比较。原来的高阶作用仍然存在，删去它们之后还没有相同磁场极限的结论。
