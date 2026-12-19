# 不同临界核的随机场符号相关

## 比较界

设两枚有限程零场铁磁核满足[单站符号的尺度输入](../output/sign.md#输入及证明思路)。以下仅使用正臂、二点、同场边界比较与任意实场截断二点上界。具体地，记 $\mathrm B_L=\{x:|x|_\infty\le L\}$，两核的零场二点为 $G_j(x)\asymp g_j(1\vee|x|_\infty)^2$，正边界臂至 $L$ 的上界为 $Cg_j(L)$。对 $1\le r\le L$ 有
$$
 c(r/L)^\gamma\le g_j(L)/g_j(r)\le C(r/L)^\eta,\qquad
                   1/2<\eta\le\gamma<3/4.
 \tag{1}
$$
取 $1\ll R\le S$，在全格加场 $hU_x$ 和 $kV_x$，其中
$$
 h\asymp R^{-3/2}/g_1(R),\qquad k\asymp S^{-3/2}/g_2(S).
$$
各站的 $(U_x,V_x)$ 独立同分布，是各自标准、互相关为 $\rho\in[0,1]$ 的高斯对。记两层原点的磁化符号为 $f(U),b(V)$，记
$$
 a_x=E[U_x f(U)],\qquad d_x=E[V_x b(V)],\qquad
 Q= (R/S)^{3/2}\frac{g_2(R)^2}{g_2(S)^2}.
$$

**命题。** 有 $\xi>0$ 和常数 $c,C>0$，使得
$$
 \begin{aligned}
 cQ&\le \sum_x a_x d_x\le CQ,\\
 \left| E[f(U)b(V)]-\rho\sum_x a_x d_x\right|
           &\le C\rho^3 Q(R/S)^\xi,\\
 c\rho Q&\le E[f(U)b(V)]\le C\rho Q .
 \end{aligned}                                                     \tag{2}
$$
这些常数允许依赖两核和强度比较常数。特别在共用一张全格噪声表时，
$$
          \tfrac12-CQ\ \le\ \Pr\{f\ne b\}\ \le\ \tfrac12-cQ .
 \tag{3}
$$
当 $R/S\to0$ 时，线性项给出整个符号相关，误差相对它小一个正幂。两尺度相当时得到与零分开的同号优势，但未得[全格检验](../output/stationary.md#定理)所需的分歧趋零。结果也适用于同一模型在两种强度下的符号。

以下先在单层证明，在所有内区高斯坐标给定时，大尺度符号的条件均值有带幂余量的线性近似。再把小尺度符号写成不同截断半径的差。可和性用到 (1) 中 $\eta>1/2$，局部平方行和用到 $\gamma<3/4$。关于独立随机外场的交叉尺度和远区衰减，可参见 [Goel 的定理 1.3](https://hexagonmath.org/pdf/2612.03684v1)。这里没有采用随机外场下的指数衰减。

## 截断二点对外场的正则性

对任意实背景场，写 $C_{xy}$ 为截断二点。由 [Ding、Song、Sun](https://arxiv.org/abs/2107.09243) 及 FKG，
$$
                       0\le C_{xy}\le G(x-y).
$$
用 $aF$ 再倾斜，$F=\sum_i v_i\sigma_i$ 有限支撑。取 $V_F=\sum_{ij}|v_i v_j|G(i-j)$。令 $q(a)=C_{xy}(a)/G(x-y)$。同样可取任意固定的 $q$ 的凸组合。则
$$
 \left|\sqrt{-\log q(a)}-\sqrt{-\log q(a')}\right|
       \le\sqrt{V_F}\,|a-a'|,\qquad
 |q^{(j)}(a)|\le C_j V_F^{j/2}\quad (j\ge1).
 \tag{4}
$$
且 $|q'(a)|\le 2\sqrt{V_F}\sqrt{1-q(a)}$。

**证明。** 在任一给定背景下令 $Z(a)=\langle e^{aF}\rangle$。$Z(a)^2C_{xy}(a)$ 是正测度的 Laplace 变换。取两独立副本，在权中插入 $(\sigma_x-\sigma'_x)(\sigma_y-\sigma'_y)/2$。给定同号集及其自旋，异号集上第一份自旋是零场铁磁态，因两副本中跨界项相消。倾斜只作用于同号集，所以插入的条件均值非负，且与 $a$ 无关。先在有限体积取此恒等式。固定 $F$ 时只涉及有限支撑的有限种取值，故正性传到无限体积。有限场和正键连通保证 $C_{xy}>0$，也可只要求两点间有一条正键路径，在路径外条件化再用 FKG。

由对数凸性及 $(\log Z)''\le V_F$ 知 $(\log q)''\ge-2V_F$。在任一点取切线并减 $V_F$ 倍距离平方，其上确界不超过零，给出
$$
          |(\log q)'|\le 2\sqrt{V_F}\sqrt{-\log q}.
$$
积分给 (4) 第一式，在零处可先把平方根内加正数后再取极限。再用 $-q^2\log q\le1-q$ 得最后一项。对于高阶导数可重新选背景，使 $a=0$，同时将 $F$ 居中。此时 $1\le Z(t)\le e^{V_Ft^2/2}$。在 $t=\pm V_F^{-1/2}$ 处，$Z(t)^2 q(t)\le e$，故其正测度的 $j$ 阶绝对矩至多 $C_j V_F^{j/2}$。对 $Z$ 同理，取商得证。$V_F=0$ 时显然。

## 内区导数的饱和

单层尺度记为 $S$，$k\asymp S^{-3/2}/g(S)$，场为 $kW$。记 $m_x$ 为磁化，$X=m_0/g(S)$，并设
$$
 q_z=\frac{C_{0z}}{G(z)},\qquad
 D_z=\frac{kG(z)}{g(S)},\qquad
 \partial_{W_z}X=D_z q_z,\qquad
 \chi(L)=\sum_{z\in\mathrm B_L}G(z)\asymp L^3g(L)^2 .
$$
取 $r=1\vee|z|_\infty$。当 $1\le r\le L/8$、$L\le S$ 时，允许 $\mathrm B_L$ 外的场任意固定，在内取独立标准高斯。有
$$
 E(1-q_z)\le C\left[(r/L)^\eta+(L/S)^{3-2\gamma}\right].
 \tag{5}
$$
这里及下文提及条件估计时，期望只对尚未固定的高斯变量取。特别地，$r\le \epsilon S$ 时，可选 $L\asymp\sqrt{rS}$ 得 $E(1-q_z)\le C(r/S)^\zeta$，例如 $\zeta=\eta/2$。

**先去掉内场。** 与全零场比较，截断二点改变至多 $Cg(r)g(L)$。若 $r$ 大，在 $0,z$ 各留半径 $\lfloor r/4\rfloor$ 的盒，给定两盒外自旋。两条件均值 $F_1,F_2$ 都是递增函数，振幅至多 $Cg(r)$，且因相距超过作用程而有 $C_{0z}=\operatorname{Cov}(F_1,F_2)$。各函数扣掉下确界后非负。把 $\mathrm B_L$ 外部作全正、全负夹逼，两个函数的期望各改变至多 $Cg(L)$，由单调耦合可见乘积的期望改变至多 $Cg(r)g(L)$。这也控制两边均值乘积的差。若 $r$ 有界，直接对两个自旋作有序耦合得到 $Cg(L)$。上述夹逼对固定任意内部实场也成立。

**恢复内场。** 对 $v\in[0,k^2]$ 取盒内场 $\sqrt v W$，下标 $v$ 从略。单站平方恒为一，故高斯分部积分给
$$
 \frac{d}{dv}E C_{0z}
       =-\sum_{w\in\mathrm B_L} E[C_{0w}C_{zw}+m_w\kappa_{0zw}],
 \tag{6}
$$
其中 $\kappa$ 是三阶累积量。这也可从 $\partial_{h_w}^2\log Z=1-m_w^2$ 对 $h_0,h_z$ 微分得到。在内部 $\mathrm B_{L/2}$，$E|m_w|\le Cg(L)$。事实上先去掉盒外场，误差由正臂控制，余下均值为零且标准差至多 $C k L^{3/2}g(L)^2\le Cg(L)$，用高斯 Poincaré 与 $\sum_{|x|\le 2L}G(x)^2\le C L^3g(L)^4$。在靠外部分用同一论证，在每点只保留半径等于至外界距离一半的噪声，得到 $E|m_w|\le Cg(1\vee(L-|w|_\infty))$，从而 $\sum_{w\in\mathrm B_L}E|m_w|\le C L^3g(L)$。

令三点中每点到另两点的最近距离（最小取一）分别为 $r_0,r_z,r_w$。则确定地
$$
             |\kappa_{0zw}|\le Cg(r_0)g(r_z)g(r_w).
$$
确实，在每个与其它点充分分离的点处留半径为其最近距离四分之一的小盒，其余点直接给定。各小盒间没有边，故三项中心化自旋乘积在给定外部后的均值是各中心化条件均值的乘积。小盒内的因子由同场边界比较控制，未留盒的因子用常数，包括重合点。于是
$$
 \sum_{w\in\mathrm B_L} E|m_w\kappa_{0zw}|
       \le C L^3g(L)^2 g(r)^2 .
$$
在 $|w|_\infty\ge 2r$ 时用 $Cg(r)^2g(1\vee|w|_\infty)$ 的三阶上界，外半部用上一段的总和，内半部用 $E|m_w|\le Cg(L)$。在 $|w|_\infty<2r$ 时按到 $0,z$ 的较小距离 $d\vee1$ 用 $Cg(r)g(d\vee1)^2$，总和至多 $C g(L)r^3g(r)^3$，由 (1) 足够。式 (6) 的二点乘积和至多 $C L^3g(L)^4$。积分并除以 $G(z)$ 即得 (5)。

## 条件密度与一阶系数

取很小的固定 $\epsilon>0$，令 $T=\lfloor\epsilon S\rfloor$，$e$ 为 $\mathrm B_T\setminus \mathrm B_{T/2}$ 指示的二次单位化。设
$$
 A=\partial_e X,\quad A_*=\sum e_z D_z\asymp
      (T/S)^{3/2}g(T)^2/g(S)^2,\qquad Z=\langle e,W\rangle.
$$
$A/A_*$ 是 $q_z$ 的固定凸组合。对任一指定 $p<\infty$，可以先选 $\epsilon$ 充分小使
$$
                 E A^{-p}\le C_{p,\epsilon}
 \tag{7}
$$
在固定 $\mathrm B_{L_0}$ 外任意实场时成立，其中 $L_0=\lfloor\sqrt\epsilon S\rfloor$。事实上由 (5)，$E(1-A/A_*)\le C\epsilon^\zeta$。由 (4)，$\sqrt{-\log(A/A_*)}$ 关于 $\mathrm B_{L_0}$ 内标准高斯变量的欧氏 Lipschitz 常数至多
$$
 Ck\sqrt{\chi(L_0)}\le C\epsilon^{(3/2-\gamma)/2}.
$$
这里用二点矩阵的行和界。该函数的中位数有界，故高斯浓缩给其平方的任意指定阶指数矩，取小 $\epsilon$ 即可。(1) 给固定 $\epsilon$ 时 $A_*$ 的正下界。沿 $e$ 的各固定阶导数 $\partial_e^j A,\partial_e^j q_z$ 一致有界，由 (4) 及 $V_F\le C k^2\chi(T)$ 得到。

由此 $X$ 在固定 $\mathrm B_{L_0}$ 外任意实场时有统一有界的密度。具体地，若 $\psi$ 为非负光滑概率密度，$\Psi$ 为其分布函数，则
$$
 E[\psi(X)H\mid\mathcal F]=
 E\left[\Psi(X)\,\mathcal I H\mid\mathcal F\right],\qquad
 \mathcal I H=\frac{ZH}{A}-\partial_e(H/A),
 \tag{8}
$$
其中 $\mathcal F$ 只读与 $Z$ 正交的高斯方向。公式在 $H=1$、$\mathcal F$ 读全部外场时给所述密度界。此处和下文可先将分部积分沿 $Z$ 用光滑紧截断，(7) 保证边界误差消失。得到的有界密度也适用于删去 $\mathrm B_{L_0}$ 外任意一部分噪声。

在全格独立噪声下还有
$$
                       E\psi(X)\ge c_\epsilon
                  \quad\text{若 }\operatorname{supp}\psi\subset[-1,1].
 \tag{9}
$$
先由正臂截到 $\mathrm B_S$，再用盒内高斯 Poincaré，得 $E|X|^2\le C$。故对固定大 $M$，$|X|,|Z|\le M$ 且 $A\ge A_*/2$ 的事件概率至少 $1/2$。沿 $e$ 从这类点走距离 $10(M+1)/A_*$，由 (4) 及
$$
       k\sqrt{\chi(T)}/A_*\le C g(S)/g(T)\le C\epsilon^\eta
$$
可使全程 $A\ge A_*/4$。因此在这些直线上，$X$ 覆盖 $[-1,1]$ 时只用到有界的 $Z$，且导数至多 $A_*$。用一维换元，再对这些直线积分即得 (9)。

将 $b(W)=\operatorname{sgn}X$ 光滑化为 $b_\psi=2\Psi(X)-1$，取 $\psi$ 偶对称、支于 $[-1,1]$ 并最终收缩到零。高斯分部积分给
$$
 E[W_z b_\psi]=2D_z E[\psi(X)q_z]\le CD_z .
$$
若 $r\le\epsilon S$，由 (8) 取 $H=1-q_z$，结合 (4) 中 $|\partial_e q_z|\le C\sqrt{1-q_z}$ 及 (5)、(7)，有 $E[\psi(X)(1-q_z)]\le C(r/S)^{\zeta/2}$。此处先固定保证 (7) 的环带，再让 $r/S$ 充分小。由 (9) 得到某固定 $c_0>0$ 使
$$
       0\le d_z=E[W_z b]\le C D_z,\qquad
       d_z\ge c D_z\quad (1\vee |z|_\infty\le c_0 S).
 \tag{10}
$$

## 内区高斯预测的余项

记 $\mathcal F_L=\sigma(W_z:z\in\mathrm B_L)$，$P_1$ 为投影到高斯一次线性空间，并令
$$
 B_L=E[b\mid\mathcal F_L],\qquad
 Q_L=(L/S)^{3/2}g(L)^2/g(S)^2 .
$$
对于每个固定 $2\le p<\infty$ 有 $\xi_p,c_p>0$，使 $1\le L\le c_p S$ 时
$$
       \|B_L-P_1B_L\|_p\le C_p Q_L(L/S)^{\xi_p},\qquad
       \|B_L\|_p\le C_p Q_L .
 \tag{11}
$$
以下固定 (7) 中足够高的矩，例如 $16p$，并令 $c_p S\le T/4$。所有分部积分可用 $\mathcal F=\mathcal F_L$。由 (8) 和条件期望的收缩性，
$$
 \begin{aligned}
 \|E[\psi(X)(1-q_z)\mid\mathcal F_L]\|_p
      &\le C_p(L/S)^{\zeta/(2p)}\quad(z\in\mathrm B_L),\\
 \|E[\psi'(X)q_z\mid\mathcal F_L]\|_p
      &\le\|\mathcal I(\mathcal I q_z)\|_p\le C_p .
 \end{aligned}                                                       \tag{12}
$$
第一式利用 $0\le1-q_z\le1$ 及 $E(1-q_z)\le C(L/S)^\zeta$，对含 $\partial_e q_z$ 的项用 (4) 后再取 Hölder。第二式沿 $e$ 两次分部，右端只有 $Z$ 的二次以下幂，$A^{-1}$ 至多四次幂及 $A,q_z$ 的二阶以下导数。

置 $D=E[\psi(X)\mid\mathcal F_L]$。对 $z\in\mathrm B_L$，有 $\partial_{W_z}D=D_z E[\psi'(X)q_z\mid\mathcal F_L]$。用高斯 $L^p$ Poincaré 不等式和 (12)，得
$$
             \|D-E D\|_p\le C_p\left(\sum_{z\in\mathrm B_L}D_z^2\right)^{1/2}
                           \le C_p Q_L .
$$
同样，$E[b_\psi\mid\mathcal F_L]$ 对 $W_z$ 的导数是 $2D_z E[\psi(X)q_z\mid\mathcal F_L]$，故它与 $2D_z E\psi(X)$ 的 $L^p$ 差至多 $C_p D_z[Q_L+(L/S)^{\zeta/(2p)}]$。再次用 Poincaré，得该条件预测与 $2(E\psi(X))\sum_{z\in\mathrm B_L} D_z W_z$ 的差满足 (11) 第一式右端，取 $\xi_p=\min(3/2-2\gamma,\zeta/(2p))$。两项均为奇函数。一次投影从 $L^2$ 到 $L^p$ 有界，故可把线性近似换为一次投影。令 $\psi$ 收缩到零，得 (11)。这里高斯 $L^p$ Poincaré 也可直接取独立副本，沿两个高斯向量的四分之一圆弧积分导数，速度与位置独立。

## 跨核求和

回到两层。把第一层噪声只保留在 $\mathrm B_L$，记所得原点磁化符号为 $f_L$。由正臂及 (8) 后的密度上界，对 $L\ge R$ 有
$$
        \Pr\{f_L\ne f\}\le Cg_1(L)/g_1(R)\le C(R/L)^\eta .
$$
取 $L=R,2R,4R,\dots$，令 $\Delta_R=f_R$，$\Delta_L=f_L-f_{L/2}$ 于其余层。则 $f=\sum_L\Delta_L$ 于任意有限阶均值，且
$$
               \|\Delta_L\|_{p/(p-1)}\le C_p(R/L)^{\eta(1-1/p)}.
 \tag{13}
$$
对每个 $\Delta_L$，第二层只需读 $\mathcal F_L$ 上的 $B_L$。在共用第一张标准表的表示中，还要施加高斯算子
$$
       T_\rho H(U)=E_{U'} H(\rho U+\sqrt{1-\rho^2}U')
$$
其中 $U'$ 为独立副本。它在一次空间乘 $\rho$，在去掉一次投影的奇函数上有
$$
                      \|T_\rho H\|_p\le C_p\rho^3\|H\|_p.
$$
确实在二次范数下由 Hermite 展开得到 $\rho^3$。当 $\rho\le(p-1)^{-1/2}$ 时用高斯超收缩把其中固定一段从二次范数送入 $p$ 次范数，其余 $\rho$ 用 $L^p$ 收缩。

记 $d=3/2-2\eta$。由 $\eta>1/2$ 可取有限 $p$ 使 $a=\eta(1-1/p)>d$。对 $L\in[R,S]$ 有 $Q_L\le C Q(L/R)^d$，且 $Q\ge c(R/S)^d$。用 (11)、(13) 得
$$
 \begin{aligned}
 \left|\sum_L E[\Delta_L\, T_\rho(B_L-P_1 B_L)]\right|
  &\le C_p \rho^3\left[
    Q\sum_{R\le L\le c_p S}(L/R)^{d-a}(L/S)^{\xi_p}
      + \sum_{L> c_p S}(R/L)^a\right]\\
  &\le C_p \rho^3 Q (R/S)^\xi
 \end{aligned}
$$
其中 $0<\xi<\min(\xi_p,a-d)$。第二段只需 $\|B_L-P_1B_L\|_p\le C_p$。一次部分的和恰为 $\rho\sum_x a_xd_x$，用 $\|P_1 B_L\|_p\le C_p\min(1,Q_L)$ 于小 $L$、其余用常数，同样得上界 $C_p\rho Q$。由 (10) 同时用于两层，在 $c_0R/2\le|x|_\infty\le c_0 R$ 的壳上求和，得
$$
 \sum_x a_x d_x
      \ge c R^3 \frac{h g_1(R)^2}{g_1(R)}
                  \frac{k g_2(R)^2}{g_2(S)}\ge c'Q.
$$
这证明 (2) 前两行。故对充分小的固定 $\rho_*>0$ 和 $0\le\rho\le\rho_*$，相关至少为 $c\rho Q$。符号函数均逐坐标递增，因此相关关于 $\rho$ 非减。可在有限噪声盒对光滑符号使用高斯协方差微分公式，导数为各坐标导数乘积期望之和，然后撤去光滑化和截断。用 $\rho_*$ 处的下界得 (2) 末行，取 $\rho=1$ 即 (3)。

## 不同固定核的分歧下界

设 $p_1,p_2$ 是 $m_1(0)/g_1(R),m_2(0)/g_2(S)$ 关于全格噪声的密度。由 (7)–(9)，两者在 $[-1,1]$ 上介于固定正数之间，且可取一致 Lipschitz 的版本。后一点对任意平滑概率核的导数在 (8) 中两次分部即得。设
$$
 c_1=\frac{h}{g_1(R)},\qquad c_2=\frac{k}{g_2(S)},\qquad
 Q_{1,L}=(L/R)^{3/2}g_1(L)^2/g_1(R)^2,\qquad Q_{2,L}=Q_L .
$$
在共用同一张噪声表时，对任意 $1\le L\le cR$，有
$$
 \Pr\{f\ne b\}\ge
 \sqrt{\frac2\pi}\,\|p_1(0)c_1G_1-p_2(0)c_2G_2\|_{\ell^2(\mathrm B_L)}
             -C(Q_{1,L}+Q_{2,L})(L/R)^\xi .
 \tag{14}
$$
确实由 (11) 证明末段，第一层内区条件均值和 $2p_1(0)c_1\sum_{x\in\mathrm B_L}G_1(x)W_x$ 的差在一次均值下至多 $C Q_{1,L}(L/R)^\xi$，第二层同理。条件化使符号差的一次范数非增，正态绝对值的一次矩即给 (14)。

若真实无量纲耦合不同，则固定一个有限 $L$ 即可让限制后的两向量线性无关。因此对两枚不同固定核有
$$
       \Pr\{f\ne b\}\ge c\max(c_1,c_2)
                       \qquad (R,S\ \text{充分大}).                 \tag{15}
$$
说明线性无关性。令 $K_j=\beta_c(J_j)J_j$。因为 $G_1(0)=G_2(0)=1$，只须证明在非零键的并上二点不同。若全部相同，把两临界自由态分别记为 $\mu_j$。在大立方 $\Lambda$ 上，两边缘的对数密度比是内部相互作用差加常数，另有一致的 $O(|\partial\Lambda|)$ 误差，直接用 DLR 对所有外部条件夹逼。故两方向相对熵之和为 $O(|\partial\Lambda|)$。但在 $\Lambda$ 深处取固定足够稀疏的子格，给定其余全部盒内自旋，子格站各自独立，单站条件概率由 $K_j$ 在相邻处的线性式决定。若 $K_1\ne K_2$，存在固定邻居图样使两个条件概率不同，且该图样出现的概率有固定正下界。条件相对熵的链式法则给体积阶下界，矛盾。此论证同时表明 (14) 中可取覆盖全部正键的固定 $L$。由于 $c_i$ 本身趋零，(15) 仍允许归一场极限同律。

## 随机场磁化的空间增量

再采用[原格镜像差上盖](trace.md#尺度输入与原格差分) (3) 第一行和[有限程双臂与偶预测](finite-thermal.md#记号与结论) (1)–(2) 的以下后果。在零场中，盒半径为 $a$，局部有界翻号偶函数 $F$ 在距盒心 $D\gg a$ 的外界给定时满足
$$
  \|\langle F\mid\text{外界}\rangle-\langle F\rangle\|_\infty
          \le C\|F\|_\infty(g(D)/g(a))^2 .
 \tag{16}
$$
对翻号奇函数只要一次幂的外界估计，来自相对密度上盖。镜像差输入是，$x,y$ 关于坐标镜反射，$r=|x-y|_\infty\ll D$，则
$$
    \|\langle\sigma_x-\sigma_y\mid\text{距中点至少 }D
                          \text{ 的外界}\rangle\|_\infty
           \le C(r/D)g(D).
 \tag{17}
$$
以下取一层，仍记 $S,k,W$。在这些额外输入下，任一固定 $1\le p<\infty$，有
$$
 \boxed{\displaystyle
 \left\|m_x-m_y-
        k\sum_{z\in\mathbb Z^3}\big(G(x-z)-G(y-z)\big)W_z\right\|_p
           \le C_p g(S)\frac rS,\qquad 1\le r=|x-y|_\infty\le S .}
 \tag{18}
$$
高斯和按二次均值取极限，$G$ 本身通常不平方可和。这里的常数不需知道磁维数。下文只对一个方向的格差证明 (18)，一般向量顺次走三个坐标方向，再用三角不等式。

### 恢复一组实场

允许部分噪声缺席，写场为 $t_z W_z$，$0\le t_z\le k$ 是确定数。以下出现 $\langle\cdot\rangle$ 时均指给定这份场后的 Gibbs 平均，空场基准用下标 $0$。在任意这种场下，
$$
                   \|m_z\|_p\le C_p g(S)                              \tag{19}
$$
由截到半径 $S$、正臂与高斯矩界得到。设一个盒或壳 $B$ 上暂未加场，恢复该组噪声，令 $F$ 为局部读数，$C(F,z)=\operatorname{Cov} (F,\sigma_z)$。若在恢复中任一比例的剂量以及两倍所需矩阶上有 $\|C(F,z)\|_{2p}\le D_z$，则前后两均值之差满足
$$
 \|\Delta\langle F\rangle\|_p
     \le C_p\left[k\left(\sum_{z\in B} D_z^2\right)^{1/2}
                           +k^2g(S)\sum_{z\in B}D_z\right].
 \tag{20}
$$
先给定其余噪声。相对条件均值的波动由高斯 $L^p$ Poincaré 和 Minkowski 控制。条件均值的变化令场为 $\sqrt v t_z W_z$，$0\le v\le1$，对 $v$ 的导数为 $-\sum t_z^2 E_B[m_z C(F,z)]$，由 (19) 给第二项。这里及后面只需证 $p\ge2$。若先减掉 $\sum t_z b_z W_z$，第一项的 $D_z$ 可以换成对最终 $\|C(F,z)-b_z\|_{2p}$ 的上盖，第二项不变。

各点的条件均值与 (19) 的组合反复用到。给定一个固定长度的点列，每点的最近其它点距离取下限一、上限 $S$，记为 $s_i$。则
$$
             \left\|\left\langle\prod_i\sigma_{x_i}\right\rangle\right\|_p
                        \le C_p\prod_i g(s_i).
 \tag{21}
$$
确实对 $s_i$ 充分大的点各留半径 $s_i/8$ 的小盒，给定其余自旋，各盒独立。相应条件均值的模至多 $|m_{x_i}|+Cg(s_i)$。小距离或重复点的因子直接用一。对固定数目的因子用 (19) 和 Hölder 即可。若一枚标记为 $H=\sigma_x-\sigma_y$，$r=|x-y|_\infty\ll L$，并且距其余标记至少 $cL$，在中点的固定比例 $L$ 盒内不加场，则相应因子可用 $C(r/L)g(L)$，由 (17) 直接得出。

### 三点与偶预测

对后面所需的两种读数，统一写 $H=\sigma_x$、$\theta=1$，或 $H=\sigma_x-\sigma_y$、$\theta=r/L$。在第二种情形始终要求 $r$ 小于 $L$ 的足够小固定倍数，$H$ 的中点邻近一枚半径 $cL$ 的盒无场，其余标记离该中点至少 $cL$。令 $z$ 距 $x$ 为 $L$ 量级。对单自旋情形，$L=1\vee|z-x|_\infty$，允许 $z=x$。设 $L\le C S$。先证
$$
       \|\langle H\sigma_z\rangle-\langle H\sigma_z\rangle_0\|_p
                      \le C_p\theta g(S)^2.
 \tag{22}
$$

记 $F=H\sigma_z$。若半径 $D\gg L$ 的中心盒尚未加场，则给定该盒外自旋后，$F$ 的预测与零场均值之差至多 $C\theta g(D)^2$。先在半径为 $C_0L$ 的盒外作预测，只需一条厚度为作用程的壳。由两个分开小盒上的条件独立和 (17)，这次预测的上确界至多 $C\theta g(L)^2$。单自旋且 $L$ 有界时用常数。再用 (16) 传到 $D$。以上预测都是零场局部条件式，给外部任意实权也成立。

恢复外层噪声时还需两个奇乘积估计。

* 设 $D\gg L$，$w$ 距 $x$ 为 $D$ 量级，$D\le C S$，在 $x$ 的某固定比例 $D$ 盒内无场。令 $B$ 是 $F-\langle F\rangle_0$ 在半径为小固定倍 $D$ 的外界上的预测，仅依赖该处的厚壳。则
  $$
       \|\langle B\sigma_w\rangle\|_p
                   \le C_p\|B\|_\infty g(S).
       \tag{23}
  $$
  预测壳半径选得比无场盒半径和 $|w-x|_\infty$ 都小一个固定大倍数。
* 令 $w$ 在半径 $C_0 L$ 的盒内，差自旋情形还要求 $w$ 来自有场位置。以 $d$ 表 $x,z,w$ 中两两最小距离与一的较大者。则
  $$
          \|\langle H\sigma_z\sigma_w\rangle\|_p
                         \le C_p\theta g(d)^2g(S).
       \tag{24}
  $$

给出两个估计的逐壳证明。令 $D_*$ 分别是 $D,L$，令 $A_*$ 分别是 $\|B\|_\infty,\theta g(d)^2$。对相应的奇乘积 $U$，在距 $x$ 至少 $s\gg D_*$ 的外界上作零场预测，绝对值至多 $C A_* g(s)$。确实先在 $C_1D_*$ 作预测。第一种只需在 $w$ 周围单独留盒，得 $C A_* g(D_*)$。第二种用分离小盒。三个标记中总有一个到其余两枚的距离均至少为 $D_*$ 的固定倍数，另两点用 $g(d)$，有差自旋时该标记自己即离另两点足够远，再用 (17)。继以奇预测的一次幂增益即可。

若 $D_*$ 为 $S$ 的固定正比例或更大，(23)–(24) 直接由 (21) 的证明得到。否则从只留距 $x$ 大于 $S$ 的场开始，上述预测给 $C A_*g(S)$。从外向内按二幂壳 $s$ 恢复，先处理 $s\gg D_*$。恢复中仍可在 $s$ 的小固定倍数处预测 $U$，并在壳中一站 $v$ 处单独留盒。给定余部两者条件独立，前一条件均值至多 $C A_*g(s)$，后一振幅至多 $C g(s)$，故 $|C(U,v)|\le C A_*g(s)^2$。式 (20) 给总费用
$$
        C_p A_* \sum_{D_*\ll s\lesssim S}
                  \big(k s^{3/2}g(s)^2+k^2s^3g(s)^2g(S)\big)
                        \le C_p A_*g(S) .
 \tag{25}
$$
以下所有尺度和均按二幂分组，(25) 用到 $3/2-2\gamma>0$。

最后一次恢复距 $x$ 至多 $C_2D_*$ 的全部剩余场。需证
$$
      \left(\sum_v \|C(U,v)\|_{2p}^2\right)^{1/2}
                  \le C_p A_*D_*^{3/2}g(D_*)^2,
 \tag{26}
$$
求和只含该次恢复的站。一次和再用 Cauchy，代入 (20) 即可。对于 (23)，$v,w$ 与 $B$ 的支撑有正比例间隙，给定两枚小盒外的自旋，用 (21) 的证明得 $\|C(U,v)\|_{2p}\le C_p A_*g(1\vee|v-w|_\infty)^2$，平方求和即得。对于 (24) 的单自旋情形，设 $l$ 为 $v$ 至三标记的最小距离并取下限一。由 (21) 得
$$
             \|C(U,v)\|_{2p}\le C_p g(d)^2g(l)^2 .
$$
若 $l<d/3$，至多两点用 $g(l)$，另两点用 $g(d)$。若 $l\ge d/3$，前三点中有一枚到另两枚的距离均至少是 $L$ 的固定倍，加入 $v$ 后它与 $v$ 均可用 $Cg(l)$，另两点用 $Cg(d)$。乘积 $\langle U\rangle m_v$ 的费用不增。对于差自旋的情形，$v,z,w$ 都距第一标记至少 $cL$。第一标记用 $C\theta g(L)$，另外三枚中最小间距可用 $c\min(l,d)$，总有一枚到另两枚的距离都至少 $c\max(l,d)$，故仍得 $C_p\theta g(d)^2g(l)^2$。由 $4\gamma<3$ 得 (26)，从而证明 (23)–(24)。

现在恢复 $F$ 的场，从只保留 $S$ 外场开始。若 $S\gg L$，初始误差至多 $C\theta g(S)^2$。在半径 $D\gg L$ 的壳上恢复时，代入上面的 $B$，有
$$
    \|C(F,w)\|_p=\|C(B,w)\|_p
             \le C_p\theta g(D)^2g(S).
$$
这里用 (23)、(19) 和 $B$ 的上确界。由 (20)、(25)，这些壳共花费至多 $C_p\theta g(S)^2$。在最后一枚半径 $C_0 L$ 的盒上一并恢复，由 (24)、(19) 及 (21)，有 $\|C(F,w)\|_p\le C_p\theta g(d)^2g(S)$。此处 $d$ 与 $w$ 至 $x,z$ 的较小距离取下限一可比。平方行和及 (20) 给
$$
   C_p\theta g(S)\big(kL^{3/2}g(L)^2+k^2L^3g(L)^2g(S)\big)
                 \le C_p\theta g(S)^2.
$$
若 $S$ 与 $L$ 可比，(22) 直接用 (21)。这就证明 (22)。对于差自旋，在其无场盒内给定外部后预测，直接有 $|\langle H\rangle|\le C\theta g(L)$。需要将此界加强到
$$
                        \|\langle H\rangle\|_p\le C_p\theta g(S)
 \tag{27}
$$
以便从 (22) 得到协方差版。在无场中心盒半径 $cL$ 外，按 (25) 的同一证明恢复噪声，$H$ 在半径 $s\ge cL$ 外界的预测由 (17) 至多 $C(r/s)g(s)\le C\theta g(s)$。故 (27) 成立。结合 (19)，(22) 对 $C(H,z)-\langle H\sigma_z\rangle_0$ 也成立。

### 线性项与余项

取 $H=\sigma_x-\sigma_y$，并记 $L_H(z)=G(x-z)-G(y-z)$。对 $|z-x|_\infty\asymp L\gg r$，在 $H$ 和 $z$ 附近分别留小盒，用 (17) 得 $|L_H(z)|\le C(r/L)g(L)^2$。近处用两个 $G$ 本身。因此
$$
 \|L_H\|_{\ell^2}\asymp r^{3/2}g(r)^2,\qquad
 \|\mathbf1_{\{|z-x|_\infty>D\}}L_H\|_{\ell^2}
             \le C (r/D)D^{3/2}g(D)^2\quad(D\gg r).
 \tag{28}
$$
后式用 $1/2-2\eta<0$。首式下界取 $x$ 附近足够小固定倍 $r$ 的盒，使第一项压过第二项，有限距离用 $G(0)>G(y-x)$。一般位移由三个轴向差相加得上界，同一下界仍成立。

若 $r$ 与 $S$ 可比，(18) 由 (19)、(28) 得到。否则只保留半径 $S$ 以外的场，由 (17)、(28)，磁化差和线性项的各自代价均至多 $C_p(r/S)g(S)$。逐壳由外向内恢复半径 $L\gg r$ 的噪声，在 (20) 中扣掉 $k\sum_{\mathrm{壳}} L_H(z) W_z$。在每个这样的壳，用 (22) 的协方差版，余项费用至多
$$
     C_p(r/L)\left[k L^{3/2}g(S)^2
                         + k^2 L^3 g(L)^2g(S)\right].
$$
这里第二项只用两个小盒的条件振幅，在任意恢复比例下有 $|C(H,z)|\le C(r/L)g(L)^2$。最后一枚半径 $C r$ 的盒内可分别对 $x,y$ 采用 (22) 的单自旋版，第一项同样成立，第二项以二点行和代替逐站常数。总和由 $1/2>0$ 和 $2-2\gamma>0$ 受最大尺度控制。这证明 (18)。

## 同表符号的短距离变化

记 $p_S$ 为这枚核的 $X=m_x/g(S)$ 的密度。令 $D_{xy}=k\|L_H\|_2/g(S)$，其中 $L_H$ 如 (28)，$r=|x-y|_\infty$。则对某 $\xi>0$，在 $1\le r\ll S$ 一致有
$$
 \Pr\{m_xm_y<0\}=
       \sqrt{\frac2\pi}\,p_S(0)D_{xy}
                   +O\big(D_{xy}(r/S)^\xi\big).
 \tag{29}
$$
尤其同表符号的局部变化率由零场二点差的二次范数给出，所有方向和短距离共用同一个系数 $p_S(0)$。

**证明。** 先注意对 $L\le c S$ 和任意实数 $t$，$\mathcal F_L$ 为距 $x$ 至多 $L$ 的噪声时，(8)、(12) 给
$$
  \left\|p_{X\mid\mathcal F_L}(t)-p_S(t)\right\|_2
                   \le C (L/S)^{3/2}g(L)^2/g(S)^2 .
 \tag{30}
$$
事实上在 (12) 第二行及其后的 $D$ 估计中，可取任一以 $t$ 为心的光滑概率核。沿未给定的环带方向作一维换元，得到条件密度。在 (8) 中取趋于 $\mathbf1_{\{X\ge t\}}$ 的原函数，并用 (7)，可取连续的条件密度版本。这样在二次均值下通过极限即得 (30)。

取 $L=\lfloor\sqrt{rS}\rfloor$，令
$$
 T=\frac1{\|L_H\|_2}
        \sum_{z\in x+\mathrm B_L} L_H(z)W_z,\qquad a=r/S .
$$
由 (28)，$D_{xy}\asymp a^{3/2}g(r)^2/g(S)^2$，且 $T$ 是标准差 $1+O(a^\delta)$ 的中心高斯，其中可取 $\delta>0$。由 (18)、(28)，在每个固定 $p$ 下有
$$
       \|m_y/g(S)-(X-D_{xy} T)\|_p\le C_p D_{xy} a^\delta .
$$
这里可以取 $\delta=\min(2\eta-1/2,(2\eta-1/2)/2)>0$，分别对应 (18) 的相对误差及 (28) 的尾。两项符号不同的概率至多 $C D_{xy}a^{\delta/2}+C_p a^{p\delta/2}$，由 $m_y/g(S)$ 的有界密度和 Markov 不等式。取足够大的 $p$ 可吸收后一项。

给定 $\mathcal F_L$，$X$ 和 $X-D_{xy} T$ 异号恰表示 $X$ 落在 $0$ 与 $D_{xy}T$ 之间。积分时把条件密度换成 $p_S$，用 (30) 和 Cauchy，误差至多
$$
 C Q_L\int_{\mathbb R}\Pr\{|D_{xy}T|\ge |t|\}^{1/2}\,dt
                \le C' Q_L D_{xy}.
$$
再用 $p_S$ 的一致 Lipschitz 界，换为 $p_S(0)$ 付 $O(D_{xy}^2)$。由 $3/2-2\gamma>0$，两项都提供正幂余量。剩下 $p_S(0)D_{xy} E|T|$，即得 (29)。

作为跨核应用，若某个共同尺度上两层的
$$
 \frac{k_j}{g_j(S)}
    \left[G_j(x-\cdot)-G_j(y-\cdot)\right]\quad(j=1,2)
$$
在 $\ell^2$ 中接近，(18) 直接把这份误差加上 $C_p r/S$ 传给归一随机场磁化的空间增量。在两层裸二点相同的尺度极限上，余下的磁化差具有一阶的 $L^p$ 空间模。这个结论尚不能控制该差本身在单位尺度上的大小。
