# 两向每站相对熵的精确指数与临界切向的二次响应

在 $J_t(z)=\mathbf1_{\{|z|_1=1\}}+t\mathbf1_{\{|z|_1=2\}}$ 的各自精确临界点比较无限自由态 $\mu_t$，$0\le t\le1$。这里求的是**原格自旋律的每站相对熵**，没有先作宏观平均。记
$$
 \mathfrak h(s\mid t)=\lim_{M\to\infty}|Q_M|^{-1}
              D\big((\mu_s)_{Q_M}\,\Vert\,(\mu_t)_{Q_M}\big),
 \qquad D(P\Vert Q)=\sum P\log(P/Q).
$$
$U_z,V_z$ 分别是从 $z$ 出发的一步、二步无向键的自旋积之和乘 $1/2$，其中步数按 $\ell^1$ 距离计。写 $b=\beta_c(J_t)$，$w=t b$，$K_t=bU+wV$ 表示每站的无量纲对数权。记 $\mathcal L_t$ 为热泛函，对每条最近邻自旋积取一，$\lambda_t=\mathcal L_t(V_0)/3$，$A_t=V-\lambda_t U$。

## 结论

设 $c$ 为[首次偏离指数](onset-scale.md)，$d$ 为最近邻的最低非真空偶立方能量，$y=3-d$。采用该文的首次偏离与磁场读出、[窗口 (1)](minor-onset.md)、[单镜 (2)](single-plane.md)、[真实临界切向与热预测](vertical-speed.md#输入和记号)及[周期边际与两能量比较](../finite.md#环面上的一阶微分)的研究前件。用 $p_t(r)$ 记热双臂，使用 $p_0(r)=r^{-d+o(1)}$，这也由[真实轨道 (27)](../unique.md#适用前件)的 $\Lambda_i\asymp r_i^3p_0(r_i)=B^{(y+o(1))i}$ 和固定倍径比较得到。有 $1<d<2$ 和 $0\le c<y$，不规定第二偶能量的位置。

**定理。** 约定 $3/0=+\infty$，则
$$
 \boxed{\quad
 \lim_{t\downarrow0}\frac{\log\mathfrak h(t\mid0)}{\log t}
 =\lim_{t\downarrow0}\frac{\log\mathfrak h(0\mid t)}{\log t}
 =\min(2,3/c).
 \quad}                                                          \tag{1}
$$
若 $c<3/2$，有更精确的两式
$$
 \begin{aligned}
 \mathfrak h(t\mid0)&=\tfrac12\beta_c(J_0)^2\,\mathcal I_0\, t^2+o(t^2),\\
 \mathfrak h(0\mid t)&=\tfrac12\beta_c(J_0)^2\,\mathcal I_0\, t^2+o(t^2),\\
 \mathcal I_0&=\sum_{z\in\mathbb Z^3}
               \operatorname{Cov}_{\mu_0}(A_{0,0},A_{0,z})\in(0,\infty).
 \end{aligned}                                                     \tag{2}
$$
这里第一下标是参数，第二下标是位置。级数绝对收敛。$c=3/2$ 时只断言 (1)。$c>3/2$ 时，(1) 从任一向的熵测出首次偏离指数，且 $3-c$ 必为一枚低于 $3/2$ 的非热能量，因为 $c=(3-\nu)/k$、$\nu>1$ 迫使 $k=1$。

在[可数例外稿](minor-exception.md)的逐核前件下，对该文每个非例外基点 $t_0$，比较 $t$ 与 $t_0$ 的两向相对熵还都有
$$
     \tfrac12 \left(\frac{\beta_c(J_{t_0})}{1+t_0\lambda_{t_0}}\right)^2
                     \mathcal I_{t_0}(t-t_0)^2+o((t-t_0)^2),      \tag{3}
$$
其中 $\mathcal I_{t_0}$ 用当前临界态和当前 $A$ 代入 (2)。这不要求一个固定邻域内都满足平方和上盖。

**局限。** 若 (2) 成立，即使磁场全律相同，原格相对熵仍有不可去的正二次项。因此上界 $\mathfrak h(t\mid0)=O(t^2)$ 至多由 (1) 给出 $c\le3/2$，不足以推出 $c=0$，更不能直接推出固定 $t>0$ 的磁场同律。

## 熵的两个下界

以 $\Pi_t$ 记每站压强，$E_t$ 表 $\mu_t$ 下期望。有限程 Gibbs 条件给
$$
             \mathfrak h(s\mid t)=\Pi_t-\Pi_s+E_s(K_s-K_t).        \tag{4}
$$
的确固定盒中任一外部条件与自由边的对数密度差一致至多为 $C|\partial Q_M|$，混合外部后仍然成立。在自由配分函数中直接取比，内边能量用平移不变性，边界误差除以体积消失，得到 (4) 及极限存在。

先有与两个参数一致的 $\mathfrak h(s\mid t)\ge c_*|s-t|^2$。在大盒的内部取间距六的子格站点，先读其余站，给定后各保留站条件独立。单站为均值 $\tanh(b\sum_{|v|_1=1}\sigma_{z+v}+w\sum_{|v|_1=2}\sigma_{z+v})$ 的二值律。两套参数在有界域内，条件相对熵下界为两局域场之差平方乘固定正常数。每个邻点图样有统一正概率，按公平图样平均两个邻点和的积为零，各自平方有正平均。因此条件相对熵求和再平均至少给常数乘保留点数乘 $(b_s-b_t)^2+(w_s-w_t)^2$。用链式法则并注意 $t=w_t/b_t$、$b_t$ 远离零即得。

第二个下界直接联系宏观磁场。对任意两参数及 $r\ge1$ 有
$$
   \mathfrak h(s\mid t)\ge C_\delta r^{-3}
   \quad\text{若}\quad
    d_{\mathrm{TV}}\big((\mu_s)_{Q_r},(\mu_t)_{Q_r}\big)\ge\delta>0 . \tag{5}
$$
在大盒内按间距 $Lr$ 放互不相交的 $Q_r$，按任意次序读出。给定此前读到的所有图样，当前盒的条件边际距其原边际至多为 $C L^{-\alpha}$。这由[格上内外比较](vertical-speed.md#输入和记号)的普通协方差界应用于一枚当前事件和一枚此前图样事件，除以后者概率得到。取 $L=L(\delta)$ 固定充分大，在**同一**历史下两条件边际的距离仍至少 $\delta/2$。丢掉未读点，用相对熵链式法则及 Pinsker 不等式，除以体积后即得 (5)。

若 $c>0$，取[首次偏离定理 (1)–(2)](onset-scale.md)的 $R(t)=t^{-1/c+o(1)}$，此时变核磁场不能有趋于最近邻场的子列。故存在 $M<\infty$ 和 $\delta>0$，在 $r=\lceil MR(t)\rceil$ 有 (5) 的假设。否则选 $t_i\to0$ 使 $Q_{iR(t_i)}$ 上两边总变差趋零。对每张固定紧支磁窗表用最大耦合，原始磁化向量在概率趋一的事件上一致。分母先取一枚非负非零紧支参考窗。Wick 上盖使两边各自标准化的四次矩有界，在相等事件上比较二次矩即得标准差之比趋一。于是标准化联合律相合。由[二点幂及 Schwartz 尾界](../finite.md#归一化及全部测试)恢复入口方差单位和全部场律，矛盾。这便证明两向熵都至少为 $t^{3/c+o(1)}$。即使偏离后发生回返，本下界也成立。

## 临界斜率在有限窗口内的振荡

现在同时处理最近邻基点 $t_0=0$ 和 (3) 的非例外基点。在后一情形下仅为统一记号取 $c=0$，$d$ 取该点自己的最低偶立方能量。此处 $p_{t_0}(r)=r^{-d+o(1)}$ 由[可数例外稿 (3)–(4)](minor-exception.md#第一增长率与一条两端估计)的同一上下界给出。以 $x=w-w_{t_0}$ 代替 $t$，临界切向公式给
$$
       w'(t)=b_t/(1+t\lambda_t)\asymp1,\qquad
       \partial_x K=V-\lambda U=A .
$$
先由 Lipschitz 性及几乎处处的公式得双 Lipschitz，再用 $\lambda$ 的连续性得处处有导数，端点取单侧。下文参数 $s,v,u,x$ 均用这一平移后的 $w$ 坐标，零点是所选基点，所有区间都限在合法参数内。

写 $P_r$ 为给定 $Q_r^c$ 的条件平均，圆圈表示当前无限态居中，$\rho_s(r)=\|P_r A_{s,0}^\circ\|_\infty$。固定 $a>c$，$L$ 充分大。对 $|s|\le L^{-a}$、$1\le r\le L$ 和任意小 $\epsilon>0$ 有
$$
 \rho_s(r)\le C_\epsilon r^{-3+c+\epsilon},\qquad
 C_\epsilon^{-1}r^{-d-\epsilon}\le p_s(r)
                           \le C_\epsilon r^{-d+\epsilon}.         \tag{6}
$$
第一式在 (3) 情形由该文 (1) 已给出。在最近邻情形，取 $a'\in(c,a)$，相应原参数至多 $r^{-a'}$，有限初段另放常数。由[原格上界 (1)](minor-onset.md)和[单镜 (2)](single-plane.md)沿大固定倍率迭代收缩率 $1/2$，再按预测单调夹逼得第一式。

解释第二式。取边长 $l$ 的周期盒，记 $H_l$ 为两条最近邻能量在轴向距离 $\lfloor c_*l\rfloor$ 的协方差，固定 $c_*>0$ 足够小。由[环面比较 (12)–(13)](../finite.md#环面上的一阶微分)及[实际切向版 (39) 前](../mixed-arm.md#临界曲线和切线的区别)，
$$
 H_l\asymp p_s(l)^2,\qquad
 |\partial_s\log H_l|\le C\sum_{r\le l}r^3\rho_s(\eta r)
                                  \le C_\epsilon l^{c+\epsilon}.    \tag{7}
$$
各和只取二幂档，$\eta$ 为固定小正常数，有界微观档直接付常数。此处只用单次微分的和式，没有用该文 (32) 的平方和假设。积分长度至多 $2L^{-a}$，取 $\epsilon<a-c$，对所有 $l\le L$ 得 $p_s(l)\asymp p_0(l)$，完成 (6)。

有下列斜率上盖，常数可依赖基点、$a,\epsilon$ 和所列输入，
$$
   \boxed{\quad\sup_{|s|,|v|\le L^{-a}}
        |\lambda_s-\lambda_v|\le C_\epsilon L^{-m+\epsilon},
               \qquad m=\min(c,y-c).\quad}                         \tag{8}
$$
当 $c=0$ 时这里保留常数上界就够。证明用边长 $L$ 的周期盒，$F$ 为轴向距离 $\lfloor c_*L\rfloor$ 的最近邻能量，
$$
  D_L=\operatorname{Cov}_{s,L}(U_0,F)\asymp p_s(L)^2,\qquad
  \lambda_L=\operatorname{Cov}_{s,L}(V_0,F)/D_L .
$$
下界可取一条同向近键，用 GKS 舍去其余项。分隔盒各自预测给
$$
    |\lambda_L-\lambda_s|\le C\rho_s(\eta L)/p_s(L)
                    =:\delta_L\le C_\epsilon L^{c-y+\epsilon}.
$$
现在圈改为周期盒居中。由配对商微分
$$
  \lambda_L'=
     D_L^{-1}\sum_z E_{s,L}
            [(V_0-\lambda_L U_0)^\circ A_{s,z}^\circ F^\circ].
$$
用[曲率估计 (36)–(37)](../mixed-arm.md#曲率)的逐壳证明，直接给
$$
 |\lambda_L'|\le C\left[
    \sum_{r\le L}\frac{r^3\rho_s(\eta r)^2}{p_s(r)}
       +\delta_L\sum_{r\le L}r^3\rho_s(\eta r)\right]
                \le C_\epsilon L^{(2c-y)_++\epsilon}.              \tag{9}
$$
确实 $z$ 距原点 $r\ll L$ 时，第一端先用 $A_{s,0}$，两个切向分别预测后相乘，减去均值再向远端传，付 $p_s(L)/p_s(r)$，最后乘远端的 $p_s(L)$ 并除以分母。$z$ 靠近 $F$ 时，原点处单独付 $\rho_s(\eta L)$，近两标付 $\rho_s(\eta r)p_s(r)$ 后作同样的偶预测。首端替换误差带系数 $\delta_L$，两种近端情形每项都至多 $C\delta_L\rho_s(\eta r)$。三点互离时各自投影。小的幂次损失可预先缩小以吸收对数及有限个乘积。对 (9) 积分，加回两端误差，因 $a>c$ 便得 (8)。

## 对一条固定的切向作双端比较

给定非零 $x$，令 $L=\lfloor |x|^{-1/a}\rfloor$。以下 $s,u,v$ 都在零与 $x$ 之间。估计
$$
                  (E_u-E_v)A_{s,0},
$$
即读数中的 $s$ 在整个积分中保持不变。先换到周期盒，因 $A_s=A_u+(\lambda_u-\lambda_s)U$，给定半径 $\eta L$ 厚壁时局部条件律相同，故
$$
   |(E_u-E_{u,L})A_{s,0}|\le C_\epsilon
           (L^{-3+c+\epsilon}+L^{-m-d+\epsilon}).                 \tag{10}
$$
在环面上精确微分，
$$
 \partial_v E_{v,L} A_{s,0}
     = \sum_z\operatorname{Cov}_{v,L}(A_{v,0},A_{v,z})
        +(\lambda_v-\lambda_s)
                     \sum_z\operatorname{Cov}_{v,L}(U_0,A_{v,z}).
                                                                    \tag{11}
$$
两和逐端预测后的每个二幂壳上绝对值之和依次至多
$$
                C_\epsilon r^{2c-3+\epsilon},\qquad
                C_\epsilon r^{c-d+\epsilon},\qquad 1\le r\le L .
$$
只需用 $v$ 时刻的预测。将未中心化读数投到分隔盒外，在环面重定均值至多损失二倍。

若 $c<3/2$，第一和的尾一致可和，每个固定位置的协方差由周期盒比较及临界态连续性收敛到基点值。第二项整体趋零。若 $c<d$，用绝对和有界与 $\lambda$ 连续性即可。若 $c\ge d$，则 $m>c-d$，因为 $2c<3$，用 (8) 即可。于是 (11) 一致趋向 (2) 在基点的 $\mathcal I$。又 $3-c>c$ 和 $m+d>c$，可取 $a>c$ 足够近使 (10) 为 $o(|x|)$。得到
$$
             (E_u-E_v) A_{s,0}=(u-v)\mathcal I+o(|x|).            \tag{12}
$$
$\mathcal I$ 严格为正。在基点的环面中 (11) 取 $v=s=0$ 的值等于 $\sum_z A_{0,z}$ 的方差除以体积。保留内部间距六的子格，给定其余自旋，条件方差是保留站上各单站条件方差乘该站切向局域场平方的和。单站条件方差有正下界，切向局域场里二步系数是一，故图样平均平方有严格正下界，证明断言。

若 $c\ge3/2$，则 $d<3-c\le c$，$m=3-d-c$。由 (10)–(11)，
$$
      |(E_u-E_v)A_{s,0}|
       \le C_{a,\epsilon}\big(
           L^{-3+c+\epsilon}+|x|L^{2c-3+\epsilon}\big).           \tag{13}
$$
这里的第二个指数用到 $c-d-m=2c-3$。若把 $A_s$ 内两种键分别取绝对值再求和，将丢掉这一改进。

最后，沿真实临界曲线 $\partial_s\Pi_s=E_s A_{s,0}$。可直接对有限盒压强微分再积分，热力学极限用临界 Gibbs 态唯一性、局部读数的体积平均收敛及一致有界性即可。由 (4) 得
$$
 \mathfrak h(x\mid0)=\int_0^x (E_x-E_s)A_{s,0}\,ds,\qquad
 \mathfrak h(0\mid x)=\int_0^x (E_s-E_0)A_{s,0}\,ds.
$$
这里用平移后的 $w$ 作下标。代入 (12) 得两向均为 $\mathcal I x^2/2+o(x^2)$。按 $w'(t)$ 返回原参数就给 (2)–(3)。在 (13) 情形，两向均至多为
$$
 C_{a,\epsilon}\left(
         |x|^{1+(3-c-\epsilon)/a}
            +|x|^{2-(2c-3+\epsilon)/a}\right).
$$
先取上盖再令 $\epsilon\downarrow0$、$a\downarrow c$，两项的指数都趋于 $3/c$。用前述两个下界即得 (1)。整个证明没有取真实临界曲线的二阶导数。
