# 独立临界层的保序分解

在若干独立的临界层上，设总磁窗 $L$ 写成两个递增读数之和 $F+G$。正关联给 $\operatorname{Cov}(F,G)\ge0$。这里证明，**协方差接近零时，只能把每一层的磁化基本上完整地分给其中一个读数**。上盖是协方差乘一个对数因子，常数不随格距改变。两层以上不必同律。此处先做原格，不需要已有共形极限。

## 定量结论

取固定有限个独立零场层，层号 $i=1,\ldots,m$。空间单位为 $R$ 个格步。按[原格规范](grid-sum.md#结论)，令
$$
 W_i(x)=\frac{R^3}{V_i(R)}\sigma^i_x,\qquad
 \int a(x)\,dx=R^{-3}\sum_{x\in\mathbb Z^3}a(x),\qquad
 L_i=\int f_i(x) W_i(x)\,dx,\qquad L=\sum_i L_i.
$$
此处 $dx$ 为格上体积，涉及格点的距离明写格步或物理距离。各 $f_i$ 支在固定物理立方体 $D$ 内，$0\le f_i\le C$，$\int f_i\ge c>0$。允许逐格更换这些权。

各层采用[一般生成核估计](../work/plane-record.md#高阶差分与整面反射)中的二点可比、两侧幂、全正臂和 (33) 的一阶版本。具体地 $g_i(r)^2$ 为格距 $r$ 处轴向二点，任意方向的相应二点与之可比，$V_i(R)\asymp R^3g_i(R)$，$g_i(r)/g_i(R)\le C(R/r)^\gamma$，$1\le r\le R$，$\gamma<3/4$。距观测至少 $s$ 格步时，单站预测模长至多 $C g_i(s)$，一步差分的预测至多 $C g_i(s)/s$。另用零场 Wick 界、实场正关联与[任意实场下的协方差上盖](https://arxiv.org/abs/2107.09243)，后者只在各层**分别**加场时使用。

**定理。** 任取中心化读数 $F,G$，均对全部自旋递增，$F+G=L$。写 $\delta=\mathbf E FG$，有某个层子集 $I$ 满足
$$
 \boxed{\quad
     \left\|F-\sum_{i\in I} L_i\right\|_2^2
       =\left\|G-\sum_{i\notin I} L_i\right\|_2^2
             \le C\delta\big(1+\log^+(1/\delta)\big)^4 .
       \quad}                                                       \tag{1}
$$
右端在零取零。常数可依赖固定层表、单层估计、$D$ 和权的上下界。读数可以依赖格距，不要求是磁窗函数、具有固定光滑性或者翻号为奇。只需在自旋的有限乘积上使用递增性。两者自动不读所有权为零的坐标，因为在这样的坐标上两增量之和为零。

先让独立高斯报告只运行一小段时间，利用后验协方差仍然非负。其次在时间零附近用四份独立样本的矩恢复瞬时响应。最后才用原格空间中响应的连续模。

## 零时刻的响应

只在第 $i$ 层、$D$ 内报告，暂省略指标 $i$。令 $B_t$ 是格上实二次空间 $L^2(D,dx)$ 的标准 Brown 运动。给出 $t W+B_t$，噪声和所有层独立。记后验为 $\pi_t$，置
$$
 u_t(x)=\operatorname{Cov}_{\pi_t}(F,W(x)),\quad
 v_t(x)=\operatorname{Cov}_{\pi_t}(G,W(x)),\quad
 w_t=u_t+v_t .
$$
因为 $\int_D W^2$ 确定，似然只给该层加实场，独立性保持。故逐点有
$$
 0\le u_t,v_t\le w_t
   =\operatorname{Cov}_{\pi_t}(L_i,W(x))\le w_0(x)\le C,\qquad
                    w_0(x)\ge c>0.                                \tag{2}
$$
上盖来自实场比较及二点行积分，下盖来自零场二点下界和 $\int f_i\ge c$。这里在无限自由态的有限边际上操作。先在任意大自由盒上作实场比较再取极限即可。

写 $\mathbf E_{\rm obs}$ 为真实报告期望。后验均值 $\pi_t F,\pi_t G$ 的二次协变速率为 $u_t,v_t$ 的内积，因而
$$
 \int_0^T\mathbf E_{\rm obs}\int_D u_t v_t\,dx\,dt
             =\delta-\mathbf E_{\rm obs}\operatorname{Cov}_{\pi_T}(F,G)
             \le\delta .                                           \tag{3}
$$
确实对有限边际的似然分子和分母作 Itô 商法则，后验均值的随机微分为 $u_t$ 或 $v_t$ 与报告增量减去 $\pi_t W\,dt$ 的内积。后者在报告过滤下为标准 Brown 增量。式 (3) 用到了给定报告以后的再次正关联。

目标为
$$
          \int_D u_0 v_0\,dx\le C\delta(1+\log^+(1/\delta))^4.      \tag{4}
$$
直接取 (3) 的小时间平均时，需要控制以 $R$ 为单位的磁点。下面避免对高维条件配分函数取倒数矩。

### 四份样本与短时间

在参考律 $\mathbf P_0$ 下用标准 $B_t$ 作报告，令
$$
 A_t(U)=\mathbf E\!\left[U
       \exp\{\langle W,B_t\rangle-t\|W\|_2^2/2\}\right],
       \qquad Z_t=A_t(1).
$$
内层期望对原始样本，$Z_t$ 为真实报告相对参考报告的密度。对独立原始样本 $a,b$ 定义
$$
                     Q_{ab}=\int_D W^a W^b\,dx .
$$
对某个 $c_0>0$，$\mathbf E e^{c_0 |Q_{ab}|}\le C$，一致于 $R$。事实上 $\mathbf E Q_{ab}^2$ 是二点核在盒上的平方积分，因 $4\gamma<3$ 有界。偶数 $2k$ 阶矩中两层的 Wick 展开有 $((2k-1)!!)^2$ 对配对。每对配对所得积分按 Cauchy 不等式至多为 $(\mathbf E Q_{ab}^2)^k$。用 $((2k-1)!!)^2\le (2k)!$ 即得。另有 $\mathbf E e^{sF},\mathbf E e^{sG}\le\mathbf E e^{sL}\le e^{Cs^2}$。第一步因 $F,G$ 中心化且两个指数函数同向，第二步用 Wick。

令
$$
                 P(t)=\mathbf E_0\!\left[ Z_t^4
                                    \int_D u_t v_t\,dx\right].
$$
对每个 $x$，$Z_t^2 u_t(x)=Z_t A_t(FW(x))-A_t(F)A_t(W(x))$，亦即两份样本的加权平均，读数为 $(F^1-F^2)(W^1(x)-W^2(x))/2$。对 $v_t$ 用第三、四份，再积掉高斯报告，得到
$$
 P(t)=\tfrac14\mathbf E\!\left[
       (F^1-F^2)(G^3-G^4)
       (Q_{13}-Q_{14}-Q_{23}+Q_{24})
                         e^{t\sum_{1\le a<b\le4} Q_{ab}}\right].    \tag{5}
$$
由已有矩界，$P$ 在一枚固定复圆盘 $|t|\le t_*$ 上全纯且一致有界，实正轴上非负。

对任意整数 $q\ge2$，令 $T=c_1/q^2$，$c_1$ 固定充分小。$0\le t\le T$ 时
$$
 \mathbf E_{\rm obs} Z_t^{3q}=\mathbf E_0 Z_t^{3q+1}
     =\mathbf E \exp\left(t\sum_{1\le a<b\le3q+1} Q_{ab}\right)\le C .
$$
这里只需对所有成对项作等权 Jensen 不等式，并取 $t\binom{3q+1}{2}\le c_0$。由 $P(t)=\mathbf E_{\rm obs}[Z_t^3\int u_t v_t]$、(2)、(3) 及 Hölder，
$$
               T^{-1}\int_0^T P(t)\,dt
                           \le C(\delta/T)^{1-1/q}.                \tag{6}
$$

取 $T\le t_*/4$，在零截断 $P$ 的 Taylor 展开至 $n$ 次，统一误差至多 $C4^{-n}$。次数不超过 $n$ 的任意实多项式 $p$ 满足
$$
               |p(0)|\le(n+1)^2 T^{-1}\int_0^T |p(t)|\,dt .
$$
例如将 $[0,T]$ 搬到 $[-1,1]$，用 Legendre 多项式的再生核，利用各阶普通 Legendre 多项式在该区间的模长至多一即可。由真实 $P(t)$ 的非负性及 (6)，
$$
        P(0)\le C(n+1)^2\{(\delta/T)^{1-1/q}+4^{-n}\}.
$$
$0<\delta<1/2$ 时取 $q=n=\lceil 2+\log(1/\delta)\rceil$，得到 (4)。$\delta=0$ 时由 (3) 及连续性直接得到，大 $\delta$ 用 (2)。

## 每层只能选一次

给出 $u_0$ 与 $v_0$ 在 $D$ 上的统一连续模。设 $x,y$ 相距 $k$ 格步，$1\le k\ll R$。在第 $i$ 层给出以 $x$ 为中心、半径 $s$ 格步的盒外全部自旋，$4k\le s\le R$，其它各层完全给出。记此条件为 $\mathcal A$。则
$$
 u_0(x)=\mathbf E[F\,\mathbf E(W(x)\mid\mathcal A)]
                     +\mathbf E\operatorname{Cov}(F,W(x)\mid\mathcal A).
$$
末项由条件正关联在零与 $L_i$ 的相应项之间，后者由实场比较、删边及二点上界至多 $C(s/R)^{3-2\gamma}$。对 $y$ 也一样。第一项相减用一步预测差分沿格路相加，故
$$
        |u_0(x)-u_0(y)|\le
              C\left[\frac{k}{s}(R/s)^\gamma
                                      +(s/R)^{3-2\gamma}\right].    \tag{7}
$$
取 $s$ 约为 $\sqrt{kR}$ 即有正幂连续模。对 $v_0$ 同理。这里没有假设 $F,G$ 的支撑与 $x$ 相隔正距。

若有站点使 $u_0(x),v_0(x)$ 同时至少为 (2) 下界的四分之一，则由 (7) 在一枚固定小物理盒的格点上同时至少为该下界的八分之一，违反小 $\delta$ 时的 (4)。由 $w_0\ge c$、(7) 和立方体连通性，充分小 $\delta$ 时该层在整个 $D$ 上只可能处处 $u_0>v_0$ 或处处 $v_0>u_0$。上述论证先取 $R$ 充分大。对有界起始尺度，单站格体积有下界，且同层的相邻响应可比。后一点直接由给定一站后的条件正关联得到 $\operatorname{Cov}(F,\sigma_x)\ge G_i(x,y)\operatorname{Cov}(F,\sigma_y)$，其中 $G_i$ 是第 $i$ 层二点函数，正键生成性保证它在有界格步处有正下界。故可并入常数。

将前一种层归入 $I$。由 (2)、(4) 和 $f_i$ 上盖，
$$
 \mathbf E\left[F\sum_{i\notin I} L_i\right]
     +\mathbf E\left[G\sum_{i\in I} L_i\right]
                   \le C\sum_i\int_D u_{i,0}v_{i,0}\,dx .
$$
左边再减去 $\delta$ 正好是 (1) 左边，因为不同层独立。大 $\delta$ 情形各项有统一二阶上界。这证明定理。

一个不需要共形场识别的推论是，单层中只要两个递增部分各与原磁窗保持固定正协方差，它们之间的协方差就有统一严格正下盖。允许两者都是支在全部格点上的复杂函数。对独立多层，只有把两组层完全分开才能避开这一结论。
