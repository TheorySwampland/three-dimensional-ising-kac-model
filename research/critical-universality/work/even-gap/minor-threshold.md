# 用单个距离上的固定门槛检验多项式偏离

沿 $J_t=\mathbf1_{|z|_1=1}+t\mathbf1_{|z|_1=2}$，$0\le t\le1$，各取精确临界点的零场自由态。以 $S_R=C_{VV}-C_{UV}^2/C_{UU}$ 为[两种短键](bond-minor.md)的三项协方差余量。对充分大偶数 $R$ 置
$$
           A(R,w)=R^3\int_0^w\sqrt{S_R(t)}\,dt,\qquad 0<w\le1 .
$$
只用一处距离，积分中没有其它尺度，也不需热比例。

**定理一。** 采用[稀疏检验](minor-sparse.md)列明的格点、球面、磁场恢复与中层试验输入。若最近邻去真空、翻号偶、立方不变径向空间**没有恰为三**的能量，则只要
$$
       \boxed{\qquad \liminf_{R\to\infty} A(R,1/\log R)=0,\qquad}    \tag{1}
$$
就存在 $a_*>0$，在 $[0,a_*]$ 上各固定模型的归一磁场一致趋于最近邻全律，含全部 Schwartz 混合矩。事实上只须下极限小于某个正门槛，且 $1/\log R$ 可换为任意 $w_R=R^{-o(1)}$。允许有多枚严格低于三的能级，无需其它核有全极限。在缩小窗口情形，结论还包括命中最近邻强稳定叶。

**定理二。** 允许能量三，另取[空边阈值 (2)](half-onset.md)和[原格上界 (1)](minor-onset.md)的前件。以 $c$ 为[最近邻处的首次偏离指数](onset-scale.md)。存在 $\kappa_*>0$，对每个 $0<\kappa<\kappa_*$，有
$$
 \boxed{\quad v_R=\inf\big(\{0<w\le1:A(R,w)\ge\kappa\}\cup\{1\}\big),
          \qquad \lim_{R\to\infty}\frac{\log(1/v_R)}{\log R}=c .\quad} \tag{2}
$$
特别地，若 $c>0$，则
$$
     \inf_{0<a<c}\liminf_{R\to\infty} A(R,R^{-a})>0.                 \tag{3}
$$
所以即使有边际态，(1) 仍推出 $c=0$，即在任意多项式缩小的窗口内都趋于最近邻场。尚不能由此排除更慢的偏离。与[平方积分门槛](minor-onset.md)相比，(2) 在积分中使用平方根，防止极窄的高峰人为放大总量。若采用[有限盒选温](bond-minor.md#只用有限盒的三项协方差)，将平方根内换为有限盒余量的正部，$A$ 只变动 $O(R^{-1/2})$，两定理仍成立。

## 逐个参数的增长率不能向下穿过谱隙

取充分大且固定的二幂 $B$，令 $r_l=B^l$。沿用[三壳比较 (3)](minor-sparse.md#三个连续球壳上的比较)的 $d_l,q_l,Y_l(u)$。即 $d_l$ 为乘上 $r_l^3$ 的临界方向盒外预测一致范数，$q_l$ 是同一方向乘同样因子后在半径 $2r_l$ 球壳上的预测二次范数，$Y_l$ 是 $q_l$ 从零到 $u$ 的积分。初始 $Y_0$ 另加 $u$。有
$$
 q_l\le d_l\le C_B q_{l-1},\qquad
 d_l\le \delta d_{l-1}+C_{\delta,B} r_l^3\sqrt{S_{r_l}}
                                                                 \tag{4}
$$
对任意固定 $\delta>0$ 在充分晚步成立，后式用[单镜比较 (2)](single-plane.md)。

在最近邻径向空间写 $D=B^{3-H}$。取 $\lambda>0$ 不在 $D$ 的谱中。则有 $\lambda_-<\lambda<\lambda_+$，$\lambda_->0$，及 $\epsilon>0,l_0$ 使
$$
 \begin{gathered}
 l>l_0,\quad \max_{i\le l}Y_i(u)\le\epsilon,\quad t\in[0,u],\\
 q_l(t)\ge\lambda_- q_{l-1}(t)
                \quad\Longrightarrow\quad q_{l+1}(t)\ge\lambda_+q_l(t).
 \end{gathered}                                                     \tag{5}
$$

若否，令 $\epsilon\downarrow0$、$l\to\infty$、$\lambda_\pm\to\lambda$ 取反例。因壳传递，违反结论时 $q_{l-1}>0$。与所引三壳比较相同，由 (4) 与 $u\le Y_0(u)$，各先前层的 $d_i$ 积分一致趋零，固定多层未来也可用 $d_{i+1}\le B^3d_i$。故此时在尺度 $r_l$ 上 $t$ 模型的磁场趋于最近邻场。在前一壳用单位输入，跨一层及跨两层强传递给同一个 $\|v\|\le1$，使得沿子列
$$
       q_l/q_{l-1}\to\|Dv\|,\qquad
       q_{l+1}/q_{l-1}\to\|D^2v\| .
$$
因而
$$
        \lambda\le\|Dv\|,\qquad
        \|Dv\|^2=\langle v,D^2v\rangle
                    \le\|v\|\|D^2v\|\le\lambda\|Dv\|.
$$
全部取等强制 $\|v\|=1$ 且 $D^2v=\lambda^2v$。$D$ 为正，故 $\lambda$ 为本征值，矛盾。关键在于先对每个 $t$ 使用 (5)，不把积分之比当成球面范数之比。

## 只保留两端

设 $\max_{l\le n} Y_l(u)\le\epsilon$。对任意 $l_0+1\le l\le n$ 和 $t\le u$，若从 $l_0+1$ 到 $l$ 没有触发过 (5)，则 $q_l(t)\le C\lambda_-^l$。若曾触发，则其后一直触发，故 $q_l(t)\le\lambda_+^{l-n}q_n(t)$。积分得到
$$
             Y_l(u)\le C u\lambda_-^l+\lambda_+^{l-n}Y_n(u).
$$
固定初段增大常数即可。由 (4) 的末层
$$
           Y_n(u)\le \delta C_B Y_{n-2}(u)+C_{\delta,B} A(r_n,u),
$$
选 $\delta C_B\lambda_+^{-2}<1/2$ 即能吸收。因此
$$
         Y_l(u)\le C\big(u\lambda_-^l+\lambda_+^{l-n}A(r_n,u)\big)
                           \qquad (0\le l\le n).                   \tag{6}
$$
这里利用了 $\lambda_-^n\lambda_+^{l-n}\le\lambda_-^l$。

以下总取 $\lambda_+>1$。将任意大偶数 $R$ 上取整到 $r_n$，由[偶距单调性](single-plane.md#偶距离上的单调性)，$A(r_n,w)\le B^3 A(R,w)$。因此存在与 $n$ 无关的 $\kappa_0>0$，只要
$$
         w\max(1,\lambda_-^n)\le\kappa_0,\qquad A(R,w)\le\kappa_0, \tag{7}
$$
则 (6) 对 $u=w$ 成立。确实若从零增大 $u$ 首次在 $w$ 以前或在 $w$ 达到 $\epsilon$，(6) 在此时仍适用，右端至多 $C(1+B^3)\kappa_0<\epsilon$。这证明了 (7) 的推论。

## 固定区间与偏离指数

无能量三时取 $\lambda=1$，故 $\lambda_-<1$。若 $w=w_R=R^{-o(1)}$ 且下极限小于 $\kappa_0$，沿子列可将 $w$ 再缩至 $\min(w,1/n)$。由 (6)–(7)、(4)，有 $\xi>0$ 使
$$
             \int_0^w d_l(t)\,dt\le C B^{-\xi l}
                               \quad(0\le l\le\lfloor n/2\rfloor).
$$
可用 $\xi=\min(-\log_B\lambda_-,\log_B\lambda_+)$。因 $\log(1/w)=o(n)$，这正是[稀疏稿 (7) 到整段的证明](minor-sparse.md#从一段有限尺度到固定参数)的假设，取该处末指标为 $\lfloor n/2\rfloor$，得定理一。若改用充分小的固定 $w$ 且只求同律，则令 $n\to\infty$ 后直接由 (6) 得全部层的积分严格幂次衰减，竖边速度与全律恢复即够。

对于定理二，$a>c$ 时由[窗口上界 (1)](minor-onset.md)直接有 $A(R,R^{-a})\to0$。若 $c=0$ 已得 (2)。否则取 $\lambda=B^\sigma$，其中 $0<\sigma<c/2$ 且避开谱。可取 $1<\lambda_-<\lambda$。给定任意 $c/2<a<c$，令 $w=R^{-a}$，(7) 第一项自动满足。若有一列 $A(R,w)\le\kappa_0$，则在这列上对任意固定 $0<\rho<1$，
$$
             \max_{l\le\rho n}Y_l(w)
                  \le C\big(R^{-a+\sigma}+\lambda_+^{-(1-\rho)n}\big)
                  \longrightarrow0 .
$$
取 $a/c<\rho'<\rho<1$，在尺度 $L=\lfloor R^{\rho'}\rfloor$ 用 (4)、[竖边速度 (7)–(8)](vertical-speed.md#积分与窗口)，任意固定倍径的缓冲都在 $\rho n$ 层以前。先固定周期盒与 $L$ 的大比值再送其趋于无穷，得
$$
               \sup_{0\le t\le w}\big(P_L(0,t)-1/2\big)\to0 .
$$
然而 $w\ge L^{-a'}$ 对任意 $a/\rho'<a'<c$ 最终成立，与[空边下界 (2)](half-onset.md)矛盾。这里 $\kappa_0$ 一经固定便与 $a$ 无关。用积分上端单调性覆盖 $0<a\le c/2$，得到 (3)。比较任意固定 $a$ 在 $c$ 两侧的大小即得 (2)。

实际二步核仍缺 (1) 或其它足以给出固定区间的估计。上述正门槛由紧性给出，没有数值下界。
