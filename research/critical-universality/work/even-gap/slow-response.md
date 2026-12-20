# 磁化的低耗散逼近与单向保序矩阵的线性像障碍

把临界磁化拆成两个递增函数。其中一个承载几乎全部磁化涨落，但逐站离散梯度的期望都趋零。另一个的二次范数小，却在典型构形上承载几乎全部单站梯度。两项误差都有严格幂次。这个分裂给出两条结论。

* 单站热浴的磁化积分相关时间比静态磁化率至少多一个正幂。
* 即使只要求一个方向保序，允许矩阵有负项，只要它的像是第一层自旋的线性组合，按磁单位从大到小定向时，同址收益必按负幂趋零。此事在两核完全相同时也发生。因而[热浴响应](heat-response.md)给出的正幂改善仍无法单靠优化该类算子达到[跨核比较](../../output/derivation.md#回到原格的有号表)所需的常数收益。

这里沿用[原格定量分离](../../output/grid-sum.md)的递归分裂。原分裂对照两枚不同律的磁场。本篇只读一枚磁场，对照无穷远磁点和单站直接翻动。后者可由一个局部偶函数的空间平均追踪。全程只用原格估计。

## 结论

设 $\nu$ 为固定核 $Y$ 的临界零场无限体积自由态，写 $\tau$ 为其自旋。取 $Q_L=[-L,L]^3\cap\mathbb Z^3$，$n_L=|Q_L|$，
$$
 G_Y(z)=E_\nu \tau_0\tau_z,\qquad
 g(s)=g_Y(s)=\sqrt{G_Y(se_1)},\qquad
 \chi_Y(s)=s^3g(s)^2,\qquad M_L=\sum_{i\in Q_L}\tau_i .
$$
正尺度取整数。对局部函数 $Z$ 定义
$$
 D_iZ=\tfrac12\{Z(\tau^{i,+})-Z(\tau^{i,-})\},\qquad
 DZ=\sum_iD_iZ,
$$
其中 $\tau^{i,\pm}$ 只在 $i$ 站强制定号。采用下节列明的输入，可取最近邻及满足这些原格输入的固定有限程核，例如 $J_u(z)=\mathbf1_{\{|z|_1=1\}}+u\mathbf1_{\{|z|_1=2\}}$，$0\le u\le1$。

**定理。** 存在 $c>0,C<\infty$ 及只读 $Q_L$ 的翻号奇函数 $U_L$ 满足
$$
 \boxed{\quad
  0\le D_iU_L\le 1,\qquad
  \max_i E_\nu D_iU_L\le C L^{-c},\qquad
  \|M_L-U_L\|_2\le C L^{-c}n_Lg(L).
 \quad}                                                           \tag{1}
$$
第一项对所有构形成立。常数可依赖核和下列原格估计的常数。

对每站速率一的热浴，固定 $Q_L$ 外自旋，并按原律平均边界。用[响应文](heat-response.md)的记号 $\mathcal A_{Q_L}$ 为正生成元，$t_Y(L)$ 为扣除条件均值后磁化的积分相关时间，$d_L(t)$ 为平均时长 $t$ 的指数时钟内损失的磁化协方差除以体积。则
$$
 \frac{d_L(t)}{\chi_Y(L)}\le C\left(L^{-2c}+
                    \frac{t}{\chi_Y(L)}L^{-c}\right),\qquad
 \boxed{\,t_Y(L)\ge C^{-1}L^c\chi_Y(L)\,}.                           \tag{2}
$$
若有另一核 $X$，令 $\mu,\sigma,g_X$ 为相应的自由态、自旋、磁单位。记 $e_L^{\rm lin}$ 为从 $L^2(\nu|_{Q_L})$ 到 $L^2(\mu|_{Q_L})$ 的单向保序实收缩 $T$ 在
$T1=T^*1=0$、$\operatorname{im}T\subset\operatorname{span}\{\sigma_j:j\in Q_L\}$ 下的最大平均收益
$n_L^{-1}\sum_i E_\mu[\sigma_i T\tau_i]$。存在 $c'>0$ 使
$$
 \boxed{\quad e_L^{\rm lin}(\mu,\nu)\le
       C\big(1+g_Y(L)/g_X(L)\big)L^{-c'} .\quad}                     \tag{3}
$$
对 $X$ 只用有限能量、下述两点比较及幂界。常数可依赖两核。

## 由原格行列式取磁系数

省略 $Y$ 下标。用[尺度输入及差分](../trace.md#尺度输入与原格差分)、[接线与双臂](../finite-thermal.md#记号与结论)和[奇预测行列式 (27)](../trace.md#奇预测行列式与反常维数)。具体地，距离为最大范数，有 $G(z)\asymp g(1\vee|z|)^2$，
$$
 c_1(r/s)^\gamma\le g(s)/g(r)\le C_1(r/s)^\alpha,\qquad
 0<\alpha\le\gamma<3/4,\qquad 1\le r\le s .
$$
对固定 $x$，$G(y-x)/G(y)\to1$ 当 $|y|\to\infty$，由两点的一阶差分即得。写 $P_s$ 为给定 $Q_s$ 外的预测，$\|P_s\tau_0\|_\infty\le Cg(s)$。对 $Q_r$ 内任一居中 $Z$，
$$
       \|P_s Z\|_\infty\le C\frac{g(s)}{g(r)}E|Z|,\qquad s\ge C_0r . \tag{4}
$$
这是接线赔率保留臂比的普通预测。对 $Q_r$ 内翻号奇的 $A,B$ 及 $Q_s$ 外的 $F,H$，有
$$
 |E[AF]E[BH]-E[AH]E[BF]|
 \le C(r/s)^\xi\frac{g(s)^2}{g(r)^2}
      E|A|\,E|B|\,E|F|\,E|H|,\qquad \xi>0 .                         \tag{5}
$$
即将双臂 (1) 代入行列式 (27)，外端可先取奇部。还用有限程的条件独立、FKG 和磁窗的 Wick 上界。

给定 $Q_r$ 内的奇函数 $Z$，令
$$
             a_y(Z)=E[Z\tau_y]/G(y),\qquad N=|y|\ge C_2 r .
$$
把 $\tau_y$ 换成给定 $y+Q_{\lfloor N/8\rfloor}$ 外的预测 $H$。它只读该盒外紧邻的一层，且 $\|H\|_\infty\le Cg(N)$。由 (4)，$|a_y(Z)|\le C E|Z|/g(r)$。再把 $\tau_0$ 换成 $B=P_r\tau_0$，有 $\|B\|_\infty\le Cg(r)$。在 (5) 用 $A=Z$ 及任意 $Q_{\lfloor N/3\rfloor}$ 外的 $F$，内半径放大固定倍数以容纳 $B$。因 $E[BH]=G(y)$，得到
$$
  \big\|P_{\lfloor N/3\rfloor}(Z-a_y(Z)\tau_0)\big\|_\infty
       \le C(r/N)^\xi\frac{g(N)}{g(r)}E|Z| .                        \tag{6}
$$
用另一枚距离 $N$ 至 $2N$ 的磁点与 (6) 配对，先同样换成其自身附近的预测。于是 $|a_y(Z)-a_{y'}(Z)|\le C(r/N)^\xi E|Z|/g(r)$。按二进尺度求和得到极限 $a(Z)$。由 (6) 与中心磁点预测界，
$$
 \begin{split}
  a(Z)&=\lim_{|y|\to\infty}\frac{E[Z\tau_y]}{G(y)},\qquad
  |a(Z)|\le C_* E|Z|/g(r),\\
  \|P_s(Z-a(Z)\tau_0)\|_\infty
   &\le C(r/s)^\xi\frac{g(s)}{g(r)}E|Z|,\qquad s\ge C_3r .
 \end{split}                                                       \tag{7}
$$
这个线性泛函由两点平移比而平移不变，$a(\tau_i)=1$。由 FKG，递增奇函数的 $a$ 非负。另一个平移不变的线性泛函
$$
                         b(Z)=E[DZ]
$$
也满足这两条性质。它们对线性磁平均完全相等。

## 单一探针区分两个系数

选定非负光滑概率窗，支在单位立方内，离散化到 $Q_s$ 后重新按总质量归一，记概率权为 $\psi_s$。写 $S_s=\sum_z\psi_s(z)\tau_z$，$V_s=S_s/g(s)$。两点上界与 Wick 给出 $\sup_s E e^{u|V_s|}<\infty$ 对每个固定 $u$ 成立。

存在有界光滑奇函数 $F$，前两阶导数有界，使所有充分大的 $s$ 都有
$$
                    E F'(V_s)-g(s)a(F(V_s))\ge1 .                   \tag{8}
$$
取 $K>C_*+2$，先令 $F_0(v)=\sinh(Kv)$。由 (7) 的一阶矩界，
$$
 E F_0'(V_s)-g(s)a(F_0(V_s))
 \ge (K-C_*)E\cosh(KV_s)\ge 2 .
$$
乘以光滑偶截断，在 $[-N,N]$ 为一，$[-2N,2N]$ 外为零，导数至多 $C/N$。由指数矩，函数值及导数的一阶误差都一致趋零。再用 (7) 即得 (8)。这一步只需单层的原格界。只用 $a$ 的二次范数上界会使指数探针的代价随 $K$ 快速增大。

## 两种平均

设 $Z$ 递增、翻号奇、只读 $Q_r$，$a=a(Z)>0,b=b(Z)>0$，对某个 $A\ge1$ 有
$$
                 \|Z\|_2\le A a g(r),\qquad \|DZ\|_2\le A b .       \tag{9}
$$
写 $Z_z$ 为平移 $z$ 后的同一读数，令 $J=\sum_z\psi_s(z) Z_z$，$s\ge 4r$。有 $a(J)=a,b(J)=b$，并存在固定 $\kappa>0$ 使
$$
 \|J-a S_s\|_2\le C A a g(s)(r/s)^\kappa,\qquad
 \|DJ-b\|_2\le C A b(r/s)^\kappa .                                  \tag{10}
$$

第一式是[原格分离 (7)](../../output/grid-sum.md#粗格读取与分裂)的单层情形。简述求和。对 $W=Z-a S_r$ 有 $a(W)=0$ 且二次范数至多 $C A a g(r)$，相距 $h\ge C_4 r$ 的两份平移在各自半径 $\lfloor h/4\rfloor$ 的盒内，给定两盒共同外部后独立。各自预测由 (7) 控制，所以配对绝对值至多 $C A^2 a^2g(h)^2(r/h)^{2\xi}$。近区直接用范数平方。因 $\|\psi_s\|_\infty\le C s^{-3}$，按距离求和，在 $0<\kappa<\min(1,\xi,\alpha)$ 及 $2\gamma+2\kappa<3$ 时给出所需平方上界。撤去尺度 $r$ 的额外平滑，权的逐点误差至多 $C s^{-3}r/s$，两点行和给二次代价 $C a g(s)r/s$。第二式对 $DZ-b$ 作同样计算，远区由 (4) 得到配对绝对值至多 $C A^2 b^2(r/h)^{2\alpha}$，近区至多 $A^2 b^2$，故得 (10)。

## 递归分裂

从 $Z=S_{r_0}$ 出发，$a=b=1$。固定大整数 $B$，在每步取 $s=Br$，新支撑半径为 $2s$。设 $p=a g(s)$，取固定 $\epsilon>0$ 使 $\epsilon\|F'\|_\infty\le1/4$，定义
$$
                     Z_\pm=\tfrac12J\pm\epsilon p F(J/p).
$$
两者的逐站梯度介于 $D_iJ/4$ 和 $3D_iJ/4$，和为 $J$。由正性和相加性，两项的 $a_\pm/a$ 都介于 $1/4$ 和 $3/4$ 且相加为一，$b_\pm/b$ 同理。由 (10)，
$$
 \|Z_\pm\|_2\le C(1+A B^{-\kappa})a g(s),\qquad
 \|DZ_\pm\|_2\le C(1+A B^{-\kappa})b .
$$
先取 $A$ 充分大，再取 $B$ 充分大，由 $g(s)\asymp g(2s)$ 得到两项都满足新半径的 (9)，且初始 (9) 也成立。

令 $u=a_+/a$，$v=b_+/b$。因 $J/p$ 与 $V_s$ 的二次距离至多 $C A B^{-\kappa}$，由 (7) 在半径 $2s$ 使用，
$$
     |u-\tfrac12-\epsilon g(s)a(F(V_s))|\le C A B^{-\kappa}.         \tag{11}
$$
为比较 $v$，注意同一深度所有读数之和为一枚线性概率平均，权是起始窗和历次粗格窗的卷积。所有梯度非负，故每个父读数作新平均后，$D_i J$ 不超过相应卷积权，特别至多 $C s^{-3}$。逐站用微积分基本定理，
$$
       |D[p F(J/p)]-F'(J/p)DJ|
            \le C p^{-1}\sum_i (D_iJ)^2
            \le C s^{-3} p^{-1} DJ .
$$
再由 (10) 将 $DJ$ 换成 $b$，将 $J/p$ 换成 $V_s$，得
$$
  |v-\tfrac12-\epsilon E F'(V_s)|
          \le C(A B^{-\kappa}+s^{-3}/p).                            \tag{12}
$$
深度 $j$ 的父读数有 $a\ge4^{-j}$，而 $s=B(2B)^j r_0$，故 $s^{-3}/p\le C4^j s^{-3+\gamma}$。增大 $B$ 再取 $r_0$ 足够大，由 (8)、(11)、(12) 得到所有深度均有 $v-u\ge\epsilon/2$。

由紧性和严格的 Cauchy 不等式，
$$
   \sqrt{uv}+\sqrt{(1-u)(1-v)}\le q<1 .
$$
因此在深度 $m$，
$$
   \sum_Z a(Z)=\sum_Z b(Z)=1,\qquad
                 \sum_Z\sqrt{a(Z)b(Z)}\le q^m .                    \tag{13}
$$
取 $a(Z)\ge b(Z)$ 的全部项之和 $W$。于是
$$
      1-a(W)\le q^m,\qquad b(W)\le q^m,\qquad
      \|W\|_2\le A g(r_m),\qquad r_m=(2B)^m r_0 .
$$
最后一项来自 (9) 与三角不等式。

选 $m$ 最大使 $r_m\le\sqrt L$，小 $L$ 另增常数。取
$$
                     U_L=\sum_{z\in Q_{L-r_m}} W_z .
$$
$D_iW$ 在所有构形上不超过全树总和的卷积权，故 $0\le D_i U_L\le1$。把平移扩至全格，由非负性及平移不变，
$$
              E D_i U_L\le\sum_z E D_iW_z=b(W)\le q^m .
$$
记深度 $m$ 未入选项之和为 $W'$，由 (9) 知 $\|W'\|_2\le A q^m g(r_m)$。用 (4) 在距离 $h\ge C_4r_m$ 的两处向各自小盒外预测，可得
$$
        |E[W'_z W'_{z'}]|\le C A^2 q^{2m} g(h)^2 .
$$
近区由范数平方得到同一上界，取 $h=1\vee|z-z'|$。故把 $W'$ 的所有内盒平移项加回只花费二次范数 $C A q^m n_L g(L)$。加回后为线性磁平均之和，和 $M_L$ 的系数只在宽 $2r_m$ 的边界层有差，差至多一。由行和 $C\chi_Y(L)$，边界代价至多
$C n_L g(L)(r_m/L)^{1/2}$。这就证明了 (1)，可取
$$
              c=\min\{1/4,-\log q/(2\log(2B))\}>0 .
$$

## 热浴的积分相关时间

写 $\mathcal A=\mathcal A_{Q_L}=\sum_{i\in Q_L}(I-K_i)$，$K_i$ 为给定其余全部自旋的条件平均。由 (1)，
$$
 \langle U_L,\mathcal A U_L\rangle
 =\sum_{i\in Q_L}E[\operatorname{Var}_i(\tau_i)(D_iU_L)^2]
                  \le C n_L L^{-c} .
$$
在全格自由态内积下，由谱定理或逐个特征值配方，
$$
 \begin{split}
 n_L d_L(t)
    &=\langle M_L,\mathcal A(\mathcal A+t^{-1} I)^{-1}M_L\rangle\\
    &=\inf_Z\{\|M_L-Z\|_2^2+t\langle Z,\mathcal A Z\rangle\}.
 \end{split}
$$
取 $Z=U_L$ 给出 (2) 第一式。写 $M^\circ=M_L-E[M_L\mid\tau_{Q_L^c}]$，则由[响应文 (8)](heat-response.md#磁化率与有限时间)有
$\|M^\circ\|_2^2\asymp n_L\chi_Y(L)$。对 $M^\circ$ 的单位谱测度，$t_Y(L)$ 等于 $1/\lambda$ 的期望，其中 $\lambda>0$ 是谱参数。由 Jensen，
$$
   \frac{n_L d_L(t)}{\|M^\circ\|_2^2}
       \ge \frac{1}{1+t_Y(L)/t}.
$$
取 $t=\chi_Y(L)$ 即给 (2) 第二式。以上是按真实临界边界平均的结论，未对每个固定边界断言同一下界。

## 任意线性像的上盖

设 $T$ 为 (3) 中任意许可的算子。唯一写成
$$
             TF=\sum_{j\in Q_L}\sigma_j\,\ell_j(F),\qquad
             \ell_j(F)=E_\nu[h_j F] .
$$
逐站递增性给出 $\ell_j(F)\ge0$ 对所有递增 $F$ 成立，且 $\ell_j(1)=0$。由 $X$ 的有限能量，
$$
             \|F\|_2^2\ge\|TF\|_2^2
                    \ge E_\mu[\operatorname{Var}_j(\sigma_j)]
                                 \ell_j(F)^2 ,
$$
故 $\|h_j\|_2\le C$。另对递增 $F$，因所有系数非负，两点下盖给
$$
               \sum_j\ell_j(F)\le C\|F\|_2/g_X(L).                  \tag{14}
$$

令 $H=M_L-U_L$，它逐站递增。对每个 $i,j$ 有
$$
              0\le\ell_j(\tau_i)
                  \le\ell_j(H)+C L^{-c/2}.                         \tag{15}
$$
为证此式，把有号测度 $h_j\nu$ 的负部、正部依次作有序耦合 $\pi_j(dy^-,dy^+)$，其总质量是两部的共同质量。该耦合存在，因为 $\ell_j$ 在所有递增指示函数上非负。具体地，对任意负端集合，其正端邻集为向上闭包，正部在此闭包上的质量至少是负部在原集合上的质量，有限网络流定理即给耦合。若 $y^-\le y^+$ 且 $i$ 站从负变正，先翻此站再翻其余站，由 $H$ 递增有
$$
       H(y^+)-H(y^-)\ge 2-2D_iU_L(y^-) .
$$
若 $i$ 站不变，左侧非负。因此
$$
  \ell_j(\tau_i)-\ell_j(H)\le 2E_\nu[(h_j)_-D_iU_L]
       \le 2\|h_j\|_2\sqrt{E_\nu D_iU_L}.
$$
这证明 (15)，其中不要求 $\ell_j$ 只改变第 $j$ 站。

最后收益含有全部跨站项，
$$
   n_L^{-1}\sum_{i,j\in Q_L}G_X(i-j)\ell_j(\tau_i).
$$
对 $|i-j|\le k$ 用 $G_X\le1$ 及 (15)，再在 (14) 取 $F=H$。对其余项用 $G_X(i-j)\le C k^{-2\alpha_X}$，在 (14) 取 $F=M_L$。于是收益至多
$$
 C k^3\left(L^{-c}\frac{g_Y(L)}{g_X(L)}+L^{-c/2}\right)
   +C k^{-2\alpha_X}\frac{g_Y(L)}{g_X(L)} .
$$
取 $k=\lceil L^{c/12}\rceil$，得 (3)，可用 $c'=\min(c/4,\alpha_X c/6)$。$\square$

相同两核的无限制收益可取一，由 $TF=F-EF$ 实现。由此可见 (3) 和两枚极限是否同律无关。若沿单向有号表继续推进普适性，在第一层必须允许能读到非线性自旋信息的像。这里尚未控制这种算子的最优收益。
