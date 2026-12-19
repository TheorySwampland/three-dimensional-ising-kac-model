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
