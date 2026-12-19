# 不同临界核的随机场符号相关

## 结论

* 式 (2)–(3) 给出任意两核在不同强度和相关噪声下的符号比较。式 (14)–(15) 给出不同固定核在共用噪声下的分歧下界。
* 式 (18)、(29)、(33)–(36) 描述磁化空间增量、近邻符号差和格内噪声重抽。式 (35) 保留粗噪声上的条件均值，误差有显式正幂。
* 式 (37)–(39) 量化强度选择。最近邻端在 Goel 的输入下有确定的正速度。最后一节证明有限程的强度两侧界及场的指数截断 (47)，采用其中列出的接线、分歧簇与偶预测输入。
* 对两枚无量纲耦合不同的固定临界核，尚未证明最优匹配强度下的分歧趋于零。以下新增推导有待复核。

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

以下先在单层证明，在所有内区高斯坐标给定时，大尺度符号的条件均值有带幂余量的线性近似。再把小尺度符号写成不同截断半径的差。可和性用到 (1) 中 $\eta>1/2$，局部平方行和用到 $\gamma<3/4$。关于独立随机外场的交叉尺度和远区衰减，可参见 [Goel 的定理 1.3](https://hexagonmath.org/pdf/2612.03684v1)。式 (2)–(3) 不采用随机外场下的指数衰减。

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
这里 (18) 的相对误差为 $O(a^{2\eta-1/2})$，(28) 的相对尾界为 $O(a^{(2\eta-1/2)/2})$，可取 $\delta=(2\eta-1/2)/2>0$。两项符号不同的概率至多 $C D_{xy}a^{\delta/2}+C_p a^{p\delta/2}$，由 $m_y/g(S)$ 的有界密度和 Markov 不等式。取足够大的 $p$ 可吸收后一项。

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

## 只重抽格内噪声

空间估计 (18) 还可转移到噪声变量。设 $B$ 为任意边长至多 $C_0 S$ 的格盒。定义
$$
         R_{xy}=m_x-m_y-k\langle L_H,W\rangle .
$$
则对 $r=|x-y|_\infty\le S$，有
$$
         \left\|\|\nabla_{W_B} R_{xy}\|_{\ell^2(B)}\right\|_p
                  \le C_{p,C_0}g(S)r/S .
 \tag{31}
$$
证明采用在 $B$ 内再作一次高斯观测。这样可避免对 (18) 的小误差直接取导数。

**局部增量。** 固定 $W$，以当前的加场 Gibbs 态为先验，另取 $V=s\sigma_B+N$，$N$ 为独立标准高斯表，$s=\epsilon k$。给定 $V$ 后增加的场是 $sV$。观测关于标准高斯 $\gamma_B$ 的密度为
$$
       P_W(v)=\langle e^{s\langle v,\sigma_B\rangle-s^2|B|/2}\rangle .
$$
取 $\epsilon$ 充分小，有
$$
            E_W\int P_W(v)^2\,d\gamma_B(v)\le C_{C_0}.
 \tag{32}
$$
确实令 $u=\log P_W$，其 Hessian 是 $s^2$ 倍的有场协方差，Hilbert–Schmidt 范数至多 $a=C_{C_0}\epsilon^2$，由 $4\gamma<3$。对标准高斯 $v$，及 $0\le t\le1$，置 $A(t)=\|s\,m^{(t)}_B\|_{L^2_v(\ell^2)}$，其中 $m^{(t)}$ 指给 $s\sqrt t\,v$ 后的单站均值向量。向量高斯 Poincaré 给居中部分的二次范数至多 $a$。均值对 $t$ 的导数为 $-s^2 E_v[C^{(t)}_B(s\,m^{(t)}_B)]$，故
$$
          A(t)\le a+s\|m_B\|_{\ell^2}+a\int_0^t A(l)\,dl.
$$
因此 $A(1)\le C(a+s\|m_B\|_{\ell^2})$。它也是 $\nabla u$ 的二次范数，且 $E_v u\le0$。由高斯 Poincaré，在概率至少一半的集合上，$u$ 和 $\|\nabla u\|$ 均至多 $3A(1)$。离此集合距离为 $d$ 时，$u\le3 A(1)(1+d)+ad^2/2$。高斯距离尾界给 $\int P_W^2\,d\gamma_B\le C\exp(C s^2\|m_B\|_{\ell^2}^2)$。最后 (19) 的证明还给 $E_W e^{c m_z^2/g(S)^2}\le C$，因为截断到半径 $S$ 后有确定的 Lipschitz 上盖。用 Jensen 在 $B$ 内平均，因 $s^2|B|g(S)^2\le C_{C_0}\epsilon^2$，即得 (32)。

**取协方差。** 记 $R'$ 为增添 $sV$ 后的两点磁化差，再减原线性项及 $s\langle L_H,V\rangle_B$。在独立的标准 $W,V$ 下，所用各站剂量不超过 $2k$，故 (18) 的证明给 $\|R'\|_{2p}\le C_p g(S)r/S$，只需在 (19)–(27) 使用确定掩码。由 (32)，在观测联合律下也有
$$
                         \|R'\|_p\le C_p g(S)r/S .
$$
令 $C_B$ 为增加观测前的加场协方差矩阵。给定 $W$，对任意单位向量 $v$，先按 $\sigma$ 再按 $V$ 条件化，有
$$
 \partial_v R_{xy}
            =\frac{k}{s}\operatorname{Cov}(R',\langle v,V\rangle\mid W)
                           + ks^2\langle L_H,C_Bv\rangle_B .
$$
右边第一项的绝对值至多 $C(E[(R')^2\mid W])^{1/2}$，因为 $\operatorname{Cov}(V\mid W)=I+s^2 C_B$ 算子范数有界。由 (28) 前的逐点估计和二点平方行和，
$$
       \sum_{z\in B}|L_H(z)|\le C r S^2g(S)^2,\qquad
       \sup_{z\in B}\|(C_B)_{z,\cdot}\|_2\le C S^{3/2}g(S)^2.
$$
若 $B$ 离两标记远于 $S$ 的大固定倍数，首式直接用远区点态界，其余情形按二幂壳求和。故第二项至多 $C g(S)r/S$。先取单位向量上确界，再取 $p$ 次范数，即证 (31)。

### 高频噪声的条件线性化

取 $2\le l\le S$，在距原点 $C_0 S$ 以内选任意一批互不相交的边长 $l$ 整格立方。令 $\Pi$ 保留每枚立方内的均值，未覆盖站取恒等，$Q=I-\Pi$。则
$$
 \boxed{\displaystyle
    \|m_0-E[m_0\mid\Pi W]-k\langle Q G,W\rangle\|_2
                              \le C_{C_0}g(S)l/S .}
 \tag{33}
$$
条件高斯 Poincaré 将左端平方上盖于
$$
 \frac{k^2}{2 l^3}
   \sum_{\text{立方 }D}\ \sum_{u,v\in D}
           E|C_{0u}-C_{0v}-G(u)+G(v)|^2 .
$$
固定 $d=v-u$ 后，用平移不变性和协方差的对称性，和式中的差与 $C_{0,-u}-C_{d,-u}-G(-u)+G(d+u)$ 同分布。每个 $u$ 至多出现一次，故该组连同 $k^2$ 的总和由 (31) 上盖于 $C g(S)^2 |d|_\infty^2/S^2$。对 $d$ 求和即得 (33)。

在同一张表上，两核取相同的 $S$ 和同一 $\Pi$，记 $X_j=m_j(0)/g_j(S)$，$c_j=k_j/g_j(S)$。直接相减得到
$$
 \left\|(X_1-X_2)- E[X_1-X_2\mid\Pi W]\right\|_2
          \le \|Q(c_1G_1-c_2G_2)\|_2+C l/S .
 \tag{34}
$$
因而只要裸二点的相应部分匹配，两响应差在重抽该批格内噪声时至多变化一阶。进一步，令 $\overline X_j=E[X_j\mid\Pi W]$，取独立于 $\Pi W$ 的二维中心正态向量 $Z$，协方差为
$$
                E Z_i Z_j=c_i c_j \langle QG_i,QG_j\rangle .
$$
则
$$
 \left|\Pr\{X_1X_2<0\}-
   \Pr\{(\overline X_1+Z_1)(\overline X_2+Z_2)<0\}\right|
                         \le C(l/S)^{2/3} .
 \tag{35}
$$
在原表取 $Z_i=c_i\langle QG_i,W\rangle$，(33) 的余项超过 $(l/S)^{2/3}$ 的概率为同阶。原始磁化的小值概率由 (8) 控制。这个上界保留了粗噪声上的条件均值，未假设它们可相互替换。

### 一层重抽的系数

令 $W'=\Pi W+Q\widetilde W$，$\widetilde W$ 是独立标准高斯表。若所选立方之一包含原点，则对充分大的 $l$ 和 $l\ll S$，置 $\tau=k\|QG\|_2/g(S)$，有
$$
 \begin{split}
     \tau&\asymp(l/S)^{3/2}g(l)^2/g(S)^2,\\
 \Pr\{m_0(W)m_0(W')<0\}
       &=\frac{2}{\sqrt\pi}\,p_S(0)\tau+o(\tau)
                       \qquad(l/S\longrightarrow0).
 \end{split}                                                      \tag{36}
$$
第一行上界在距原点 $Cl$ 内用二点平方行和，在其外的半径 $D$ 处用 (28) 前的梯度界 $C(l/D)g(D)^2$，按二幂壳求和。下界在包含原点的一格内，在距原点小于 $\epsilon l$ 与大于 $l/4$ 的两组站间取差，取固定小 $\epsilon$ 用 (1)，对格内两组站的比例都有固定正下界。

为证第二行，记 $X=m_0(W)/g(S)$，$\overline X=E[X\mid\Pi W]$。按 (33)，两份磁化符号用 $\overline X+\tau Z,\overline X+\tau Z'$ 代替，$Z,Z'$ 为独立标准高斯，且均独立于 $\overline X$。异号概率的误差至多 $C(l/S)^{2/3}=o(\tau)$，因为 $3/2-2\eta<1/2$。对每一列可再取 $p_S(0)\to p_*>0$。置 $\mu_\tau=\tau^{-1}\operatorname{Law}(\overline X/\tau)$，$\varphi,\Phi$ 为标准正态密度和分布函数。每一固定有界区间 $I$ 满足
$$
              (\mu_\tau*\varphi)(I)\longrightarrow p_* |I|.
$$
确实 (33) 与 $X$ 的有界密度给 $\Pr(\overline X+\tau Z\in\tau I)=\Pr(X\in\tau I)+O((l/S)^{2/3})$，后者的主项由密度的一致 Lipschitz 性给出。同一论证给卷积测度任意单位区间质量的一致上界，故 $\mu_\tau$ 在任意单位区间的质量也一致有界。沿模糊收敛子列可用此界处理高斯尾。任一极限 $\mu$ 满足 $\mu*\varphi=p_*\,dx$，故 $\mu=p_*\,dx$，由 Fourier 变换在每个紧频区除去严格正的高斯因子即可。于是异号概率除以 $\tau$ 的极限为
$$
       p_*\int_{\mathbb R} 2\Phi(t)(1-\Phi(t))\,dt
                   =p_* E|Z-Z'|=2p_*/\sqrt\pi .
$$
这证明 (36)。式 (33)–(36) 描述重抽的高频代价，不控制 (35) 的两枚粗条件均值是否同号。

## 最近邻端的强度选择

记 $F_h$ 为最近邻临界态在全格外场 $hW$ 下原点的磁化符号，所有强度共用一份噪声。写 $d(A,B)=\Pr(A\ne B)$。这一节采用 [Goel，定理 1.3、1.5 与式 (25)](https://hexagonmath.org/pdf/2612.03684v1) 在高斯噪声下的结论、[最近邻临界输入](https://hexagonmath.org/pdf/2612.02399v2)、(16) 和[全格符号检验](../output/stationary.md)中使强度自动匹配的论证。在 (22) 中只用单自旋版本，故这一节不需要 (17)。

**命题。** 有常数 $0<v_*<\infty$，使 $h\downarrow0$、$0<|a|\le1$ 时
$$
 \frac{d(F_h,F_{he^a})}{|a|}
               =v_*+o_{h\downarrow0}(1)+O(|a|^{1/6}) .
 \tag{37}
$$
因而对所有充分小的 $h>0$ 和所有 $k>0$，
$$
         c\min(1,|\log(k/h)|)\le d(F_h,F_k)
                          \le C\min(1,|\log(k/h)|).
 \tag{38}
$$
特别地，令 $A$ 为另一核在同一张表上的任意一枚磁化符号，$d(F_h,A)$、$d(F_k,A)$ 之和充分小时，
$$
             |\log(k/h)|\le C\big(d(F_h,A)+d(F_k,A)\big).
 \tag{39}
$$
若有一组与 $A$ 相近的最近邻强度，则所有这样的强度在对数坐标中聚到同一点，误差至多是分歧概率的常数倍。这是对跨核下确界中强度的控制，尚未证明存在使分歧趋零的强度。

### 随机场的对数导数

取交叉尺度 $S$ 使 $h\asymp S^{-3/2}/g(S)$，并固定单位 $u=g(S)$。可用 Goel 的 $h=b_S S^{-3/2}$，允许实数半径和取整。对 $|t|\le2$ 写
$$
       X(t,W)=u^{-1}m_0(he^t,W),\qquad N(t,W)=\partial_t X(t,W).
$$
取 $\epsilon>0$ 足够小，$l=\lfloor\epsilon S\rfloor\ge1$，令
$$
 b=\frac h u\sum_{z\in\mathrm B_l}G(z),\qquad
 v=\frac{\mathbf1_{\mathrm B_l}}{b},\qquad d=3/2-2\eta .
$$
则 $\|v\|_2\le C\epsilon^{-d}$，并且
$$
           h^2\langle v,Gv\rangle\le C\epsilon^{2\eta}.
 \tag{40}
$$
第二式用 (1) 和二点行和。以下记 $X(t,z)=X(t,W+zv)$，$N(t,z)=\partial_t X(t,z)$。每个固定 $B<\infty$ 上，$|z|\le B$ 时，有任意固定阶导数的界
$$
 \|\partial_t^i\partial_z^j X(t,z)\|_p
                   \le C_{p,i,j,B}\epsilon^{-(i+j)d}.
 \tag{41}
$$
$t$ 在零移位处的导数可以固定 $\epsilon$，故与小盒尺寸无关。这些导数可取共同连续版本。

**有限外场盒。** 先只在 $\mathrm B_{KS}$ 加场，$K$ 为充分大的整数，自旋模型仍取全格。有限盒版本记 $X_K$，设 $a_t=he^t$、$n=|\mathrm B_{KS}|$，令
$$
 L=\log\left\langle
          \exp\left(a_t\sum_{\mathrm B_{KS}}(W_i+zv_i)\sigma_i
                                        -\tfrac12 n a_t^2\right)
        \right\rangle_0 .
$$
以下 $D$ 是盒内标准高斯导数，$\mathcal L=\Delta_W-W\cdot D$。由每站平方为一，
$$
 \partial_t L=(-\mathcal L+zD_v)L-\|DL\|^2,\qquad
 \partial_t X_K=(-\mathcal L+zD_v)X_K-2\langle DL,DX_K\rangle .
 \tag{42}
$$
确实 $\Delta_W L=n a_t^2-\|D L\|^2$，对单站磁化的 Laplace 算子则给 $-2\langle D L,DX_K\rangle$。其余是沿场的链式法则。

对每个固定 $j\ge1$，$\|D^jL\|_{\rm HS}$ 及 $\|D^j X_K\|_{\rm HS}$ 的任意固定阶均值范数至多为 $C(1+K)^C$，不含小盒损失。给出细节。在 (19) 中保留 $zv$ 的代价至多 $C_B u$，因为在任一站可由 DSS 及盒内二点行和估计。因此 (21) 保持成立。$D^jL$ 的分量为 $a_t^j$ 乘相应自旋累积量，$D^jX_K$ 还须添一枚原点自旋，再除 $u$。由 (21) 展开累积量，每一项的上界都是全部标记的最近距离因子之积乘固定常数。单点因子取 $g(S)$，在小组中取的最近距离不小于全组中的相应距离。

平方求和时除去每个标记的 $g(S)^2$，剩余各因子可用常数及指向另一个标记的权
$$
      w(y)=\max\{1,(S/(1\vee|y|_\infty))^{2\gamma}\}
$$
之和上盖。每个顶点至多发一条边。每个弱连通分量是树或带一个环的图，二重边算一个环。树叶向根求和，每个自由顶点至多支付 $C(KS)^3$。有环时先去枝，再选一枚自由环顶点用 $\sum w^2\le C(KS)^3$ 和 Cauchy 去掉它，两边为同一邻点时也成立。若固定顶点在枝上，保留到根的路径，先去掉环上不在该路径的顶点。每个自由顶点最终只支付一次。因 $a_t^2 S^3g(S)^2\le C$，得到所需多项式界。

为说明 (42) 的反复使用不引入盒体积因子，任意有限维 Hilbert 值函数 $Y$ 及正整数 $m$ 满足
$$
         \|\mathcal L Y\|_{2m}\le C_m
                        \sum_{j=1}^{2m+1}\|\|D^jY\|_{\rm HS}\|_{2m}.
$$
用 $-\mathcal L Y=\delta(DY)$，其中 $\delta$ 为高斯分部积分的散度。在 $2m$ 个散度的乘积中一次转走一个散度，使导数落到其余因子。用 $D\delta T=T+\delta DT$，每次至少少一个散度。最后每个求和指标恰在两个不同因子间收缩，逐指标 Cauchy 给各 Hilbert–Schmidt 范数乘积，再对高斯积分用 Hölder。此证明常数不依维数。配合 $D\mathcal L Y=\mathcal L D Y-DY$，(42) 和 $\partial_z=D_v$，归纳得到 (41) 的有限盒版本，右侧另乘 $C(1+K)^C$。归纳中 $L$ 只需带至少一次高斯导数，初始的 $X_K$ 本身用 (19)。

**外部截断。** Goel 的定理 1.3 给未位移时半径 $KS$ 两种极端边界的原点磁化差 $\mathcal D(0)$ 满足 $E\mathcal D(0)\le C u e^{-cK}$。这对上述 $t$ 一致，因相应交叉半径由正则变化在 $S$ 的固定正倍数内。DSS 还给任意实场下的确定上界 $C g(KS)$。为在 $z$ 位移下保留指数尾，对 $\mathcal D(z)$ 重复 (4) 的证明。两副本各取一种边界，插入 $\sigma_0-\sigma'_0$，在异号域的第一份自旋有非负场，因为两种边界有序。故乘以两配分函数后的 $\mathcal D(z)$ 是正 Laplace 变换。用 (40) 得
$$
            \mathcal D(z)\le
                  \sqrt{C g(KS)\mathcal D(0)}\, e^{C_B\epsilon^{2\eta}}.
$$
于是 $\|X_{K+1}-X_K\|_p\le C_p e^{-c_pK}$，对 $t,z$ 一致。上述比较可在盒边内退固定层进行。

用有限盒导数界插值。对 $n_0=i+j$ 阶导数取步长 $\epsilon^d e^{-c_pK/(2n_0+2)}$ 的混合差商，主项和用 $n_0+1$ 阶导数控制的误差均至多 $C_p(1+K)^C e^{-c'_p K}\epsilon^{-n_0d}$。参数范围可先稍扩大。不仅 (41) 得证，对每个固定 $\epsilon$，多取两阶并对参数作积分还得到各阶导数在紧区间上的一致收敛，取连续版本即可。零阶极限由有序边界比较确定为原磁化。

### 小盒平移与切向

沿 $v$ 的导数满足
$$
   0\le\partial_z X(t,z)=e^t
      \frac{\sum_{w\in\mathrm B_l}G(w)q_w(t,z)}
           {\sum_{w\in\mathrm B_l}G(w)}\le e^t .
$$
这里 $q_w(t,z)$ 是相应场下的截断二点比值。由 (22) 单自旋版及 (19)，有 $\|1-q_w(t,0)\|_p\le C_p\epsilon^{2\eta}$。此界对 $|z|\le B$ 保持成立，因为 (4)、(40) 给
$$
  1-q_w(t,z)\le C(1-q_w(t,0))+C_B\epsilon^{2\eta}.
$$
若初值至少 $1/2$，用平方根对数界，余下情形直接用一。积分得
$$
   \|X(t,z)-X(t,0)-e^t z\|_p\le C_{p,B}\epsilon^{2\eta}.
$$
在 $t=0$ 用步长 $\epsilon^{\eta+d}$ 的差商和 (41)，得到
$$
    \|N(0,z)-N(0,0)-z\|_p\le C_{p,B}\epsilon^{\eta-d}.
$$
这里 $\eta-d=3\eta-3/2>0$。这两式左侧的绝对值在 $|z|\le B$ 取上确界后，仍依概率趋零，指先取大 $S$ 再取小 $\epsilon$。对第一式用余项关于 $z$ 非增，检查两端即可。第二式取间距 $\epsilon^2$ 的网格。网格上的代价至多 $C_{p,B}\epsilon^{\eta-d-2/p}$，网格间积分 $\partial_z N$ 的代价由 (41) 至多 $C_{p,B}\epsilon^{2(1-1/p)-2d}$。取充分大的 $p$ 即得。

### 小强度差不能被消去

若有 $h_i\downarrow0$、$a_i\to0$、$a_i\ne0$ 而
$$
                   d(F_{h_i},F_{h_i e^{a_i}})=o(|a_i|),
 \tag{43}
$$
则在这条序列上必有
$$
                   \|N(0,0)-X(0,0)\|_2\longrightarrow0 .
 \tag{44}
$$
假如不然，由一致高阶矩，可选 $B$ 大、$\delta>0$ 小，使 $|X(0,0)|\le B/2$ 且 $|N(0,0)-X(0,0)|>4\delta$ 的概率沿子列有正下界。先固定小 $\epsilon$，用上一节两式保留上确界误差均小于 $\delta/4$ 的部分。对固定 $\epsilon$，(41) 及其后的紧区间估计保证
$$
 \sup_{|z|\le B}\left|
          (X(a_i,z)-X(0,z))/a_i-N(0,z)\right|\longrightarrow0
                          \quad\text{依概率}.
$$
再限制 $|\langle W,v\rangle|\le C_\epsilon$，仍可保留固定正概率。此时 $X(0,z)$ 在 $|z|<3B/4$ 有零点 $z_*$，满足 $|z_*+X(0,0)|<\delta/4$。故 $|X(a_i,z_*)|\ge 2\delta|a_i|$。两枚磁化在 $z$ 方向严格递增，斜率至多 $e$，因而 $[-B,B]$ 内有长度至少 $c\delta |a_i|$ 的异号区间。可是对每个 $|z|\le B$，在保留的 $\langle W,v\rangle$ 范围内，位移后的高斯密度相对未位移密度有统一上界，依赖已固定的 $B,\epsilon$。由 (43) 对 $z$ 积分即得矛盾。于是 (44) 成立。

令 $q(h)=E m_0(h,W)^2$。由 Goel 定理 1.5 和 $b_S$ 的正则变化，
$$
     \frac{E X(t,0)^2}{E X(0,0)^2}
          =\frac{q(h e^t)}{q(h)}
          \longrightarrow e^{2\beta t},\qquad
                  \beta=\Delta/(3/2-\Delta)<1 .
 \tag{45}
$$
这里 $b_S$ 的指数为 $\Delta$，故 $h=b_S S^{-3/2}$ 时，$h e^t$ 的交叉半径除以 $S$ 趋于 $e^{-t/(3/2-\Delta)}$。原点二阶矩按 $b_S^{-2}$ 变化。分母 $E X(0,0)^2$ 在固定正紧段内，由 (41) 允许在 $t=0$ 取导数极限，先用差商再令步长趋零即可。由 (44) 左侧导数趋二，与 (45) 矛盾。此即小 $|a|$ 所需的一致线性下界。

### 速度存在

对给定 $h$ 定义 $v_h(t,s)$ 为 $X(t,0)$ 在位置 $s$ 按 $|N(t,0)|$ 加权的密度。下面只在 $|t|\le1$ 上使用。取 (7) 用到的一个固定内方向，改用 $\mathrm B_l$ 全盒的归一指示作 $e$ 也可，因为饱和估计对完整小盒都成立。此时 $e=v/\|v\|$，$\epsilon$ 固定充分小。用 (8) 取 $H=|N|$，得
$$
          v_h(t,s)= E[\mathbf1_{\{X(t,0)\ge s\}}\mathcal I |N(t,0)|].
$$
其中 $\mathcal I$ 用当前的 $X(t,0)$ 计算。绝对值可用光滑逼近。由 (7)、(41)，右端乘子在二次均值下有一致上界，所以 $v_h$ 关于 $s$ 一致 $1/2$ 次 Hölder，且一致有界。关于 $t$，在 $s$ 上用宽度 $\delta$ 的平滑核，误差 $O(\sqrt\delta)$。平滑后的变化由 (41) 至多 $C |t-t'|\delta^{-2}$。取 $\delta=|t-t'|^{1/3}$ 即得一致的 $1/6$ 次模。

把符号换成 $2\Psi-1$，其中 $\Psi$ 的导数是宽度 $a^2$ 的光滑概率核 $\psi$，仅支在 $[-a^2,a^2]$。由有界密度，端点代价是 $O(a^2)$。对平滑符号之差沿 $t$ 积分，取绝对值得
$$
 \left|d(F_h,F_{he^a})-
           \int_{0\wedge a}^{0\vee a} E[\psi(X(t,0)) |N(t,0)|]\,dt\right|
                          \le C |a|^{3/2}.
$$
确实绝对值在内给上界。下界用 $\operatorname{sgn} N(0,0)$ 乘正向积分。被积函数的损失至多 $2E[\psi(X(t,0))|N(t,0)-N(0,0)|]$。由 (41) 和密度上界，Hölder 取 $4$ 与 $4/3$ 给 $C |a|(a^2)^{-1/4}=C|a|^{1/2}$。于是
$$
             d(F_h,F_{he^a})/|a|=v_h(0,0)+O(|a|^{1/6}).
 \tag{46}
$$

最后固定 $a$，$d(F_h,F_{he^a})$ 在 $h\downarrow0$ 有极限。可按 [Goel，定理 5.5 的证明](https://hexagonmath.org/pdf/2612.03684v1) 先在固定倍交叉盒中计算两份含原点自旋的分子和配分分母。该处的每个固定阶张量在同一个高斯空间取值，第二剂量只将极限第 $j$ 阶乘 $e^{ja}$。逐层联合收敛用有限阶的同一简单函数逼近，再用各自的二次尾上界。两分母极限严格正，撤去远部由正臂给小误差，(8) 排除零原子。由 (46) 先令 $h\to0$ 再取小 $|a|$，得 $v_h(0,0)$ 收敛，极限由 (43) 不可能成立而严格为正。此即 (37)。

当 $|\log(k/h)|$ 离零有固定正距时，若分歧可趋零，[全格强度自动匹配](../output/stationary.md#强度自动匹配到同一尺度)和该稿末节在同一核下给 $h/k\to1$，矛盾。结合小 $|a|$ 的结论得 (38)，三角不等式给 (39)。

## 有限程端的强度比较

本节给出 (38)–(39) 的有限程版本。这里不要求单层有唯一极限、磁化单位正则变化或局部重叠有极限。采用 (1) 和单层输入，再加以下三项原格估计。

* [完整盒接线与条件赔率](finite.md)及[局部接线](bootstrap.md#从局部二点到正臂)给有固定倍缓冲的小盒对远部的相对密度估计。具体地，两组站的任意两对图样在给定其余任意一些站及加任意共同实场后，对数交叉比的绝对值至多 $C g(L)/g(a)$，其中一组装在半径 $a$ 的盒，间距至少 $L$，$a\le cL$。若另一组半径为 $d\le cL$，则有 $C g(L)^2/(g(a)g(d))$。固定有界直径间距比也有常数上界。允许在远处接线收为自由根。这里双端界可先接线两端，再分别预测到半径为小固定倍 $L$ 的厚壳，单端界相乘。有限图的实场与任意钉扎版本由极端对数交叉比、删点后恢复零场图及 DSS 得到。
* [有号分歧簇体积下界](bootstrap.md#从局部二点到正臂)引理三。在固定大倍缓冲完整无场的小盒 $\mathrm B_d$ 内，外部一枚分歧根的实簇命中该盒的概率，至多为该簇在盒中期望体积乘 $C/(d^3g(d))$。外部允许任意共同实场。
* [有限程的偶预测](finite-thermal.md#记号与结论) (1)–(2)，即 (16) 的右边还可乘 $(a/D)^{\xi_0}$，某 $\xi_0>0$。本节仍只用 (22) 的单自旋情形。

在上述估计适用的核上，(38)–(39) 成立。特别可对 $J_t=\mathbf1_{\{|z|_1=1\}}+t\mathbf1_{\{|z|_1=2\}}$，$0\le t\le1$，逐核采用这些前件。证明分两步。第一步将 [Goel，第 2 节](https://hexagonmath.org/pdf/2612.03684v1) 的壳揭示和场恢复用于外端条件的对数赔率差，代替该文的强倾斜近似。第二步用短距离偶预测排除 (44)。

### 外端对数赔率

给定强度 $h\asymp S^{-3/2}/g(S)$ 的独立高斯场，写 $m^\pm$ 为半径 $D$ 的厚外壁钉正负后的原点磁化。则
$$
         E(m^+-m^-)\le C g(S)e^{-cD/S}\qquad(D\ge C S).
 \tag{47}
$$
同一证明给 $|x|_\infty=D\ge C S$ 时 $E C_{0x}\le Cg(S)^2 e^{-cD/S}$。

在有限图上把远外壁收为一枚根 $T$，或只取远处一站为 $T$。固定噪声，写 $Z_\pm$ 为 $T=\pm1$ 的配分函数，$\mu^\pm$ 为相应的条件律。设
$$
 \Lambda(V)=
     \operatorname{osc}_{\eta}
         \log\frac{\mu^+(\sigma_V=\eta)}{\mu^-(\sigma_V=\eta)},
 \qquad
          b_i=\mu^+(\sigma_i)-\mu^-(\sigma_i)\ge0 .
$$
$\Lambda(V)$ 对 $V$ 内的场及 $T$ 上的场均不变，因为相同图样的权重因子抵消，归一化项又不影响振幅。由 FKG，极值在全正、全负取得。它随 $V$ 增大而非减。若 $V$ 是与 $T$ 有固定相对间距的内区，则 $\Lambda(V)\le C$。

**空缓冲。** 当 $B=\mathrm B_d(z)$ 的某固定大倍放大无场且完整，$T$ 在其外时，有
$$
          \Lambda(B)\le
                  \frac{C}{d^3g(d)}\sum_{i\in 3B} b_i.
 \tag{48}
$$
以下只需 $d$ 充分大，$cB$ 表示半径放大 $c$ 倍。取包围 $B$ 且位于 $3B$ 内、半径约 $2d$ 的分隔厚壳。在给定壳图样时，任一事件 $\{\sigma_B=\eta\}$ 的概率与 $\mu^-(\sigma_B=\eta)$ 之比有固定上下界，由相对赔率估计。这些条件概率不依赖 $T$。把 $T=+1,-1$ 两份独立条件样本的异号域作双倍耦合的 FK 展开。含 $T$ 的分歧簇以外，其余分歧簇颜色公平。以正端样本为第一份，翻动其中 $T$ 所在分歧簇的符号得到负端样本，边际正确，因为其它分歧簇的公平颜色可以同时翻号。于是两种壳图样不同的概率至多为该簇命中 $3B$ 的概率。由上述条件概率比较，任一 $\eta$ 的对数比绝对值至多是该命中率的常数倍。该簇命中 $i$ 的概率恰是 $b_i/2$，有号分歧簇的体积下界给 (48)。

**恢复随机场。** 取充分大的固定 $H$，设 $T$ 远离 $H B$，令 $D_*=\Lambda(H B)$。只在 $(H/2)B$ 内暂时去掉外场，记空缓冲量下标为零。条件于其余场，$D_*$ 是确定量。取
$$
       Z=\frac{1}{d^3 g(d)}\sum_{i\in 3B}\sigma_i .
$$
对无钉、有 $B$ 上任一恒定钉号的情形，均允许附加 $sZ$，$|s|\le1$。令 $\psi(s)=\log(Z_+(s)/Z_-(s))$，其中两边取相同附加条件。则
$$
   |E\psi(s)-\psi_0(s)|\le C h^2 d^3 g(d)^2D_* ,
             \qquad |\psi''(s)|\le C D_*.
 \tag{49}
$$
第一式对配分比中的外部公共常数采用同一定义。说明两项。$H B$ 内记录在 $\mu^+,\mu^-$ 下的相对密度之对数振幅始终至多 $D_*$，因为共同改权、钉号后限制记录的范围不会增加该振幅。故总变差至多 $C D_*$。对 $i$ 在 $(H/2)B$ 内，给定 $H B$ 内侧的一层分隔壳，条件均值振幅至多 $C g(d)$，由同场比较及删点恢复，即使 $B$ 有钉号也成立。故在恢复中 $|m_i^+-m_i^-|\le Cg(d)D_*$。

让待恢复的场为 $\sqrt v\,W$，$0\le v\le h^2$，固定的倾斜与钉号保持。$E\psi(s)$ 对 $v$ 的导数恰为
$$
       -\tfrac12\sum_{i\text{ 自由且待恢复}}
                        E\big[(m_i^+)^2-(m_i^-)^2\big].
$$
两端的 $\sum_i E|m_i^\pm|\le Cd^3g(d)$。如 (6) 的边部估计，先去掉倾斜，代价每站至多 $Cg(d)$。在每站只保留距离钉号和未恢复区边缘较小值一半的局部噪声，误差由正臂上界，保留部分用高斯 Poincaré。取该距离与 $d$ 的较小值 $l$，费用至多 $Cg(1\vee l)$，每个 $l<d$ 至多出现 $Cd^2$ 次。由 (1) 得总和界。这里取 $d\le cS$。积分即得 (49) 第一式。第二式是两端 $Z$ 的方差差。相对密度在 $e^{\pm D_*}$ 间，两方差均有常数上界。在方差的最小二乘表示中分别代入另一端的中心即可。

两种钉号下 $\psi(0)$ 的差即 $\Lambda(B)$。无钉时的 $\psi'(0)$ 是 (48) 右端不计常数的和。用 (49) 及步长 $h d^{3/2}g(d)$ 的差商，得
$$
 E\Lambda(B)
       \le \frac{C}{d^3 g(d)}\sum_{i\in3B} E b_i
           + C (d/S)^{3/2-\gamma}\, E\Lambda(H B).
 \tag{50}
$$
先在上述条件下比较，再对余下噪声取平均。取 $d/S$ 充分小以使差商步长不超过一。

### 按壳求和

以下把原点移到一次估计的中心。设 $T$ 在半径 $40L$ 的完整盒以外，$a\le L$，$V\subset\mathrm B_a$。在半径从 $3L$ 到 $4L$ 的整数中均匀取 $v$，把半径 $v$ 的分隔厚壳切成 $O((L/d)^2)$ 片，取每片的包围盒 $B$，半径 $d\ll L$。用规则网格，壳厚取固定作用程。则逐场有
$$
       \Lambda(V)\le C\frac{g(L)^2}{g(a)g(d)}
                        E_v\sum_{B}\Lambda(B).
 \tag{51}
$$
证明时可为此固定场另选 $T$ 的单点场使两端等概。$\Lambda$ 不受影响，$\Lambda(V)$ 与两种 $V$ 钉号下 $T$ 的均值差可比，因为两极端后验赔率受固定上界控制。写 $W_\pm=\mathbf1_{\{\sigma_V\equiv\pm1\}}/\Pr(\sigma_V\equiv\pm1)$。两种均值差是 $T$ 与 $W_+-W_-$ 的协方差。逐片揭示壳自旋，用分隔将协方差写为各次条件均值增量的乘积期望之和。对 $W_\pm$，揭示中的条件均值一致有界，且每次的倍率对数由双端赔率上界控制，包括已有的钉号。对 $T$，每次的绝对增量不超过在早先钉号下本片的两种极端值差。再平均早先的钉号，此上界不超过无钉时本片的极端值差。确实给本片全正后，早先图样的条件分布随机增大，故全正端的条件均值按早先图样的原分布平均不超过无钉全正端，负端相反。最后才把片放大成 $B$，费用至多 $C\Lambda(B)$。这证明 (51)。同一证明用宏观片将半径 $24L$ 的厚壳分成固定枚数，有
$$
      \Lambda(\mathrm B_{8L})\le C_0\sum_{j=1}^{m_0}
                      \Lambda(\mathrm B_L(z_j)),\qquad |z_j|_\infty\le25L .
 \tag{52}
$$

令 $P=\mathrm B_{5L}\setminus\mathrm B_{2L}$。高斯分部积分还给
$$
       E\sum_{i\in P}b_i
                    \le C h^{-1}L^{3/2} E\Lambda(\mathrm B_{8L}).
 \tag{53}
$$
确实 $b_i$ 是 $\log(Z_+/Z_-)$ 对该站实场的导数。在与 $\sum_{i\in P}W_i$ 配对前，从对数中减去将 $\mathrm B_{8L}$ 钉成全正时的对数比。后者与这组场无关，差的绝对值至多 $\Lambda(\mathrm B_{8L})$，这个上盖也与这组场独立。

取固定正整数 $j_*$，把 (50) 迭代 $j_*$ 次。设 $d_i=H^i d$，$H^{j_*}d\ll S\le L$。对第 $i$ 项，一个站只在至多 $Cd_i/L$ 比例的半径出现，每次至多出现在 $C(d_i/d)^2$ 枚扩大盒内，各盒均在 $P$ 中。故 (51) 结合 (53) 后前 $j_*$ 项总计至多
$$
       C_{j_*}\frac{g(L)^2}{g(a)g(d)}
                         \frac{h^{-1} L^{1/2}}{d^2g(d)}
                                  E\Lambda(\mathrm B_{8L}).
$$
末项用包含关系，得到
$$
 E\Lambda(V)\le
 \frac{g(L)}{g(a)} E\Lambda(\mathrm B_{8L})\, C_{j_*}
  \left[
    \frac{g(L)L^{1/2}}{h d^2g(d)^2}
     +(L/d)^2(d/S)^{j_*(3/2-\gamma)}
  \right].
 \tag{54}
$$
取 $L=\lceil K S\rceil$，$d=\lfloor S K^{-\theta}\rfloor$，$\theta>0$ 固定足够小。第一项至多 $C K^{1/2-\eta+\theta(2-2\eta)}$，指数可取负。第二项由先取足够大的 $j_*$ 也有负幂。最后固定充分大的 $K$，使中括号连常数小于 $1/(2C_0m_0)$。所有固定的取整及缓冲条件在充分大 $S$ 下满足。

从 $V=\{0\}$、$a=1$ 开始，此后每次取 $a=L$。用 (52) 后移动中心，每次最多走 $25L$，每一步的期望损失至多一半。若 $D\gg L$，可在距 $T$ 至少 $D/2$ 处走 $cD/L$ 步，末端由固定相对间距的赔率界控制。第一步保留 $Cg(L)$ 的系数。根为远处一站时，末端双端赔率界再给一个 $Cg(L)$。原点的均值差至多为 $\Lambda(\{0\})$ 的常数倍，即得 (47) 和点对版。$D$ 与 $S$ 比值有界的部分用原正臂和 DSS。对固定图的结论可用共同外场下的边界上界传给无限体积。

### 用短距偶预测代替重叠幂律

在本节前件下，存在 $\kappa>0$，使 (22) 的单自旋版可加强为
$$
 \|\langle\sigma_0\sigma_z\rangle-G(z)\|_p
           \le C_p g(S)^2(L/S)^\kappa,\qquad L=1\vee|z|_\infty\le S .
 \tag{55}
$$
在 (22) 的证明中，对 $D\gg L$ 的每一次偶预测，$B$ 的上盖可多乘 $(L/D)^{\xi_0}$。因此初值及远处的 (25) 求和都可多取 $(L/S)^\kappa$，其中 $0<\kappa<\min(3/2-2\gamma,\xi_0)$。最后一枚 $C_0L$ 盒的费用由原式已含 $(L/S)^{3/2-2\gamma}$。这就证明 (55)。

有了 (47)，(40)–(44) 及 (46) 对此核均成立。在 (41) 的截断证明中只使用强度在正固定倍率内时的指数界，(54) 的常数也对这一范围一致。以下不使用 (45)。反设 (44) 成立，固定小 $\epsilon$，用 $l=\lfloor\epsilon S\rfloor$，$n_l=|\mathrm B_l|$，$Z_l=n_l^{-1/2}\sum_{\mathrm B_l}W_z$。令
$$
       A_l(t)=\frac1{u^2 n_l}\sum_{z\in\mathrm B_l} E C_{0z}(t)
             =\frac{E[Z_l X(t,0)]}{h e^t u\sqrt{n_l}} .
$$
末式由高斯分部积分得到。固定 $\epsilon$ 时，$A_l'(0)\to0$ 由 (44) 立即成立。另一方面写 $X_z(t)=m_z(he^t,W)/u$，令 $\overline X_l(t)$ 为 $\mathrm B_l$ 上这些变量的均值。由 (55)，
$$
      A_l(t)
       = \frac1{u^2 n_l}\sum_{z\in\mathrm B_l}G(z)
                         - E[X(t,0)\overline X_l(t)]+O(\epsilon^\kappa)
                    \qquad(|t|\le1).
 \tag{56}
$$
由 (41) 及平移不变性，(56) 余项任一固定 $n$ 阶导数至多 $C_n\epsilon^{-3/2}$。取步长 $\epsilon^{\kappa/2}$ 的 $n$ 点差商估计一阶导数，误差为 $O_n(\epsilon^{(n-1)\kappa/2-3/2})$，差商本身至多 $C_n\epsilon^{\kappa/2}$。选 $n$ 充分大。固定 $\epsilon$ 时，由 (44) 与平移不变性有
$$
      \left.\frac d{dt}E[X(t,0)\overline X_l(t)]\right|_{t=0}
                      = 2 E[X(0,0)\overline X_l(0)]+o(1).
$$
先送 $S\to\infty$ 再送 $\epsilon\to0$，即得右侧趋零。

但 $E[X(0,0) X_z(0)]\ge c>0$ 在 $|z|_\infty\le c_1 S$ 一致成立。这只需 (5)。确实在 $0,z$ 两站的共同内区取至少 $c_2 S^3$ 个位置 $w$，它们与两站的距离均在 $[2c_1S,5c_1S]$。$c_1$ 固定足够小，则
$$
       E[W_w X(0,0)],\quad E[W_w X_z(0)]\ \ge c_3 S^{-3/2}
$$
由高斯分部积分和饱和估计成立。两种一次系数在所有位置均非负，在一组相关为 $\rho>0$ 的两张表上，两磁化的相关至少是 $\rho c_2c_3^2-C\rho^3$，用一致二阶矩上盖高阶项即可。取小固定 $\rho$，再由逐坐标单调性增至一，得所需下界。这与 (56) 的导数结论矛盾。故在这一类有限程核中 (38)–(39) 成立。以上证明不用 (17)。只凭本节输入，对一般核不宣称 (46) 的系数有全尺度极限。
