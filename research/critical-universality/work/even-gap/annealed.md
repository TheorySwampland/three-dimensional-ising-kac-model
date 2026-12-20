# 小有号偶势的 Griffiths 不等式与温度比较

本稿在原格上证明一个稳定性结果。它能用于[全平移多体构造](many-body.md)，无需该构造所用的重整化输入。自旋 FKG 本身不能给出自旋单项式之间的正相关，特别是热扰动对磁化的方向。

## 定理

在三维充分大的周期立方格上，记 $Z_e=\sigma_i\sigma_j$，$e=ij$ 为最近邻边，$N=\sum_e Z_e$。考虑权
$$
 \exp\left\{\sum_e K_e Z_e +\sum_x V_x+\sum_i h_i\sigma_i\right\},
 \qquad 0<k_-\le K_e\le k_+,\qquad 0\le h_i\le h_* .
$$
$V_x$ 只读 $x+Q_M$，翻号偶，去常数后 $\sup_x\|V_x\|_\infty\le\epsilon$，不要求各点平移相同。存在只依赖 $k_-,k_+,h_*,M$ 的 $\epsilon_0>0,C<\infty$，使对 $\epsilon\le\epsilon_0$ 和任意站集 $A,B$，
$$
 \langle\sigma_A\rangle\ge0,\qquad
 \operatorname{Cov}(\sigma_A,\sigma_B)\ge0,\qquad
 \sigma_A=\prod_{i\in A}\sigma_i .                                      \tag{1}
$$
再对同样范围的任意偶多项式 $W_x$，令 $w=\sup_x\|W_x\|_\infty$，则
$$
 \left|\operatorname{Cov}\left(\sigma_A,\sum_x W_x\right)\right|
 \le Cw\,\operatorname{Cov}(\sigma_A,N).                              \tag{2}
$$
常数不依赖 $A,B$ 的直径和基数。这里不要求 $V_x$ 的展开系数同号，甚至不要求原自旋满足 FKG 格条件。

## 随机最近邻键的精确表示

在 $Q_M$ 内取一棵最近邻生成树 $T$，用 $T_x=x+T$。设 $M\ge1$。每个 $V_x$ 可看作 $T_x$ 上边号 $z_e=Z_e$ 的函数，因为给定树上边号恰剩整体反号。作有限 Walsh 展开
$$
 e^{V_x}=\sum_{L\subset T_x}c_{x,L}\, z_L.
$$
每个 $(x,e)$、$e\in T_x$ 引入一个号 $s_{x,e}$，所有号先按独立公平律平均。令 $a>0$ 足够小，使 $a|T|<k_-/2$，$|T|$ 表边数。写
$$
 p_x(s_x)=\sum_{L\subset T_x} c_{x,L}(\tanh a)^{-|L|}s_{x,L}.
$$
则 $\|p_x-1\|_\infty\le C_1\epsilon$，因为 $|c_{x,L}-\mathbf1_{L=\varnothing}|\le e^\epsilon-1$。固定 $a$ 后取 $\epsilon$ 足够小，$p_x\ge1/2$。逐号求和给
$$
 \mathbb E_{s_x}\left[p_x(s_x)
       \prod_{e\in T_x}\frac{e^{a s_{x,e} Z_e}}{\cosh a}\right]
 =e^{V_x}.
$$
因此给定 $s$ 为正的最近邻模型，其耦合为
$$
 J_e=K_e+a\sum_{x:e\in T_x}s_{x,e}\in[k_-/2,k_++k_-/2].
$$
记该模型的配分函数为 $Z(J,h)$。积分自旋后号的联合律为
$$
                 \rho(s)\ \propto\ Z(J,h)\prod_x p_x(s_x).           \tag{3}
$$
这里的配分函数不能丢掉。

## 有界距离的严格余量

对上述紧区间内任意近邻强度，存在 $c>0$，使同在一棵 $T_x$ 中的任意两边 $e,f$ 满足
$$
 \partial_{J_e}\partial_{J_f}\log Z(J,h)
     =\operatorname{Cov}_{J,h}(Z_e,Z_f)\ge c .                       \tag{4}
$$
同边时由单站条件概率一致远离零和一即得。不同边时，取一条同时经过两边的简单回路。确实，稍大的有限立方格盒删去任一顶点仍连通，在两边上各细分出一点后仍如此，故两新点间存在两条内部不交路。原格盒可取为固定的 $Q_{M+1}$ 平移，回路长由 $M$ 控制。

取独立同律的 $\sigma,\tau$，令 $S_i=(\sigma_i+\tau_i)/2$，$D_i=(\sigma_i-\tau_i)/2$。给定 $D$ 非零的站集，$D,S$ 在各自非零集上是相互独立的铁磁体，强度 $2J$，场分别为零与 $2h$。有
$$
 \operatorname{Cov}_{J,h}(Z_e,Z_f)=\tfrac12
 \mathbb E[(Z_e(\sigma)-Z_e(\tau))(Z_f(\sigma)-Z_f(\tau))],
 \qquad Z_{ij}(\sigma)-Z_{ij}(\tau)=2(S_iD_j+D_iS_j).
$$
条件展开每项由第一 Griffiths 不等式非负。回路去掉 $e,f$ 后留下两条不交路，允许一条只含一个点。指定一条路全属于 $D$，另一条全属于 $S$。由两副本的有限能量，该事件的概率有一致正下界。其上有一项是两条路的端点关联之积乘正常数。第二 Griffiths 不等式允许只保留各自路径的零场耦合，故该积至少为 $(\tanh k_-)^{|\text{回路}|}$。这证明 (4)。不在同一棵树的边只用通常的非负性。

上述局部下界有一个边界版本。允许在 $x+Q_{M+1}$ 外删边、缩点，只要该盒的顶点都未参与缩点或删边，且外部剩余键为正、场非负。有限能量只用回路上各点的入射强度上界，故常数不变。

## 环境的正相关与响应

用 $\nabla_i$ 表一枚辅助号从负翻正的全差。两枚不同号 $i,j$ 引起的 $\nabla_i\nabla_j\log Z$ 是在边强度上积分两次，积分边长都是 $2a$。即使两枚号作用在同一条边，该式仍成立，积分的是同一个变量的二阶导数。若同属一个 $x$，由 (4) 得下界 $4a^2c$，压过 $\nabla_i\nabla_j\log p_x=O(\epsilon)$。不同 $x$ 时无此误差。故 (3) 满足 FKG 格条件。给定号时，任意单项式期望 $F_A(s)$ 由 Griffiths 不等式非负且随号递增。将总协方差分解为条件协方差均值与 $\operatorname{Cov}_\rho(F_A,F_B)$ 就得 (1)。

为证 (2)，沿方向 $CwN\pm\sum_x W_x$ 对总期望求导。在固定号下导数为 $Cw\operatorname{Cov}_{J,h}(\sigma_A,N)\ge0$。号权的对数导数去常数为
$$
     H(s)=Cw\sum_f\langle Z_f\rangle_{J,h}+
                        \sum_x\dot p_x(s_x)/p_x(s_x).
$$
由 $e^{V_x}$ 的有限 Walsh 变换对 $\pm W_x$ 求导，$\|\dot p_x/p_x\|_\infty\le C_2w$。每个 $i=(x,e)$ 的第一项差分至少 $2ac Cw$，只须保留 $f=e$。取 $C$ 充分大即 $H$ 递增。故号律贡献 $\operatorname{Cov}_\rho(F_A,H)$ 亦非负。两种符号给 (2)。这里是有限体积恒等式的微分，不需要扰动后的自旋 FKG。

## 同步调温

取全格平移的 $H=b_cN+\sum_x U_x$，$b_c$ 是最近邻临界强度，$\sup_x\|U_x\|_\infty=u$ 足够小。在 $1/2\le\beta\le2$，$0\le h_i\le1$，由 (2) 有
$$
 (b_c-Cu)\operatorname{Cov}_{\beta H,h}(\sigma_A,N)
 \le\partial_\beta\langle\sigma_A\rangle_{\beta H,h}
 \le(b_c+Cu)\operatorname{Cov}_{\beta H,h}(\sigma_A,N).             \tag{5}
$$
沿线段将 $\beta H$ 分别与 $(\beta b_c\pm C\beta u)N$ 比较，得到每个单项式期望夹在两个最近邻模型之间。常数统一取在包含全部线段的固定紧区间上。

若 $H$ 还有自旋 FKG 格条件，则加态自发磁化也满足此夹逼及随 $\beta$ 不减的结论。事实上对两模型取共同常正场 $h$。在两者压强都可微的 $h$，周期磁化由压强凸收敛趋于导数。沿此类 $h\downarrow0$，导数趋于零场右导数，后者等于加态磁化。最后一个等号也可直接由加边界有限盒压强证得。其零场斜率是加边界磁化的空间平均，按内盒夹逼趋于加态值，给出右导数的下界。正场可微处同理得到加态磁化等于导数，而正场加态在降场至零时由单调性及 DLR 收敛到零场加态，给出反向界。

结合[多体稿 (14) 下方的低逆温比较](many-body.md#同步改变温度的双向界)排除 $\beta<1/2$ 的有序点，得到
$$
  \frac{b_c}{b_c+Cu}\le \inf\{\beta:\langle\sigma_0\rangle^+_{\beta H}>0\}
             \le\frac{b_c}{b_c-Cu}.                                 \tag{6}
$$
对该稿 (11) 有 $u=O_M(t)$。若另知 $\beta=1$ 无自发磁化，(5) 便将左端改进到一。单凭 (5) 还须排除继续增大逆温时出现磁化为零而磁化率发散的区间。
