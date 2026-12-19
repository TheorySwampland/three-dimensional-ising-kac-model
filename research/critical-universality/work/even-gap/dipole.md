# 由重叠场的一次球谐给第二偶能量定量下界

## 结论

设 $e,E_2$ 是最近邻极限中去真空、翻号偶、立方不变部分的头两个能量，计重数。磁二点归一成 $|x-y|^{-p}$，记

$$
 p=2\Delta,\qquad s=p+1,\qquad q=s-e,\qquad
 g=\min(e-p,1-\Delta).
$$

用下文定义的固定倍率观测常数 $0<\kappa\le1$，得到

$$
 \boxed{\quad E_2-e\ \ge\
 c\,\frac{\kappa^{\,2+2q/g}}
             {(1+\log(1/\kappa))^{1+2p/3}} .\quad}                 \tag{1}
$$

式 (12) 给出保留常数的版本。$\kappa$ 用单份偶单位球在固定时长的平滑范数和一族短带读数定义。它不含第二能级、热投影或任意长带的衰减指数。常数 $c$ 只用 $\Delta,e$、固定几何、双副本两面的固定倍率密度上界和一个固定重叠窗的矩上界。式 (1) 也给出反向的限制，若存在两枚能量非常接近 $e$ 的态，必有一个在短带全部指定读数上都很小的方向。这里允许该方向只在高阶磁矩上出现。

这个下界量化了单重性，数值上没有证明超过三。具体地，按[原格范数估计](norm.md)，若 (1) 右边是 $b$，则每个 $\alpha<e+b$ 都给题中扣参考协方差的原格一致 $O_\alpha((r/R)^\alpha)$ 上界，常数还依赖该稿的原格输入和 $\alpha$。

## 空间与输入

用圆柱时间 $t=\log|x|$，单份生成元为 $H$，双副本生成元为 $D=H\otimes1+1\otimes H$，双份传递为 $T_t=\exp(-tD)$。真空记作 $1$，$A\wedge B=(A\otimes B-B\otimes A)/\sqrt2$，记 $\mathcal I A=A\wedge1$。以下 $\mathcal X$ 是分别翻号偶、交换反对称、同时立方不变的实双副本空间。它允许两份都不是真空。设

$$
 N(X)^2=\langle X,(D-e)X\rangle,\qquad X\in\mathcal X ,
$$

按非负闭型解释。用以下最近邻输入。

* 由[双副本比较](../overlap.md)和[单簇估计](single.md)，$1<p<3/2$，$p<e<2$。正偶首态 $\varepsilon$ 单重，为标量且 $C_{\varepsilon\sigma\sigma}\ne0$。磁首态 $\sigma$ 单重，次奇能量 $d_2>e-\Delta$。因而 $g>0$ 且 $q>0$。用同稿的球面分隔、紧传递、共形展开和三点式。低于二的偶立方不变正能态都是标量原初态。
* 用[同面双锥](../mask.md)的 (1)–(7)，以及该稿 (24) 后的三维矩估计。用[重叠循环性](null.md)的主命题，正负号两份相减的热插入与一个开区中的有界重叠读数联合起来能分离交换反对称、同时翻号不变的态。
* 球面分离时两面的联合密度相对边际积有界。记 $B_3$ 为双副本相距三单位时间的该密度上界的平方根。

这里及下文，两份重叠在欧氏坐标记为 $Q(x)=\sigma_1(x)\sigma_2(x)$，圆柱上为 $Q_c(t,n)=\exp(pt)Q(\exp(t)n)$。所有点记号都先在分离配对中使用，作为随机变量时取三维窗。

## 一个短带上的常数

固定两个闭包互离的小开球 $D_1,D_2$ 在 $4<\log|x|<5$ 中。各取任意非负光滑紧支窗 $w_i$，积分为一。令 $w=(w_1,w_2)$，

$$
 W_w=\frac{\sigma_1(w_1)\sigma_1(w_2)-
                 \sigma_2(w_1)\sigma_2(w_2)}{\sqrt2}.
$$

$U$ 遍历 $1<t<2$ 内有限个光滑紧支重叠窗的 $[0,1]$ 值 Lipschitz 函数。记 $F\in\mathcal H_c$ 表示单份去真空偶立方不变态。定义

$$
 \kappa=\min\left\{1,\
 \inf_{\|F\|\le1,\ \|\exp(-H)F\|\ge\exp(-2)}
        \ \sup_{w,U}\left|\mathbf E[(\mathcal I F)(0)U W_w]\right|
          \right\}.                                               \tag{2}
$$

此数严格为正。事实上约束集弱紧，因为 $\exp(-H)$ 紧。每一枚测试是弱连续泛函。若下确界为零，则有同一个 $F$ 令所有测试为零。固定 $U$，把 $F$ 和 $U$ 一起预测到时刻三，余下两枚磁点在球外互异处的配对实解析。在 $D_1\times D_2$ 为零，故在整个球外互异构形上为零。把一对有非零热投影的窗往外共同伸缩，按首项归一送至无穷远，得到 $\mathcal I F$ 与 $\mathcal I\varepsilon$ 之间插入 $U$ 仍为零。重叠循环性给 $F=0$，矛盾。

还可只用有限组短带数据给 (2) 的正下界。把各测试的单份 Riesz 代表记为 $u_j$。上段的零式论证并未用范数约束，故这些代表张成稠密。取有限个和任意 $v_j\in\mathcal H_c$，使

$$
 \left\|\exp(-H)-\sum_j v_j\langle u_j,\cdot\rangle\right\|
                    \le \exp(-2)/2 .
$$

这可由紧性和稠密性做到。便可用 $\min(1,\exp(-2)/(2\sum_j\|v_j\|))$ 代替 $\kappa$。检验上式还可用 Hilbert–Schmidt 范数，其平方只需固定时间传递的平方迹和有限个内积。这里没有给出这些量的数值界。

## 由一次角矩读取磁对振幅

取非负光滑 $\varphi$ 紧支在 $(1,2)$ 内，积分为一。球面使用均匀概率测度 $d\omega$，置

$$
 Y=\int\varphi(t)n_1 Q_c(t,n)\,dt\,d\omega(n),\qquad
 \langle Z X,V\rangle=\mathbf E[X(0)Y V(3)] .
$$

由 Cauchy 不等式和两面密度，$\|Z\|\le B:=B_3\|Y\|_2$。将 $Y$ 截至 $[-M,M]$ 得 $Y_M,Z_M$，也有 $\|Z_M\|\le B$ 和 $\|Z-Z_M\|\le B_3\|Y-Y_M\|_2$。二者均把 $\mathcal X$ 送到两份分别为奇、交换反对称、第一坐标镜反号、第二第三坐标镜不变的部分。

在这个输出空间中，能量 $s$ 的首态是

$$
        \phi=\sigma\wedge(P_1\sigma/\sqrt p).
$$

其余能量至少 $s+g$。事实上两份都是旋转标量时张量仍是旋转标量，不能在前两面反射的乘积下反号。单份非标量奇态的能量至少 $\Delta+1$，首层只有磁梯度，其余至少 $\Delta+1+g$。这是因为非标量原初态能量至少二，别的标量原初态的非标量后裔至少 $d_2+1$，磁场二阶以上后裔至少 $\Delta+2$。配回另一份，再用 $d_2-\Delta>e-p$ 和三张镜子即得。定义

$$
 L(X)=\langle\phi,Z X\rangle,\qquad
 P_w(X)=\mathbf E[X(0)W_w].
$$

若 $A$ 是能量 $\lambda\in[e,2)$ 的单位偶立方不变原初态，写 $C_A=C_{A\sigma\sigma}$，则

$$
 \begin{split}
 L(\mathcal I A)&=h(\lambda)C_A,\qquad
 h(\lambda)=\frac{\lambda}{3\sqrt p}
       \int\varphi(t)\exp[-t\lambda-(3-t)s]\,dt,\\
 P_w(\mathcal I A)&=b_w(\lambda)C_A,\qquad
 b_w(\lambda)=\int w_1(x)w_2(y)|x-y|^{-p}
       \left(\frac{|x-y|}{|x||y|}\right)^\lambda dx\,dy .
 \end{split}                                                       \tag{3}
$$

第二式是三点式。第一式在单位球上把 $Q$ 作用写成 $\sigma(n)A\wedge\sigma(n)1$ 的矩阵元。与 $\sigma$ 配对的两项为 $C_A,1$，与 $P_1\sigma/\sqrt p$ 配对的两项分别为 $(p-\lambda)C_A n_1/\sqrt p,\sqrt p\,n_1$。这些系数直接由无穷远第三点的磁三点式、二点式作一次展开得到。行列式给 $\lambda C_A n_1/\sqrt p$，再用 $\int n_1^2d\omega=1/3$ 和两段传递即得。

存在与 $w$ 无关的 $C>0$ 和 $\xi_*>0$，使

$$
   \xi_w=h(e)/b_w(e)\ge\xi_*,
   \qquad |L(X)-\xi_w P_w(X)|\le C N(X).                          \tag{4}
$$

为见常数依赖，令 $b_*,b^*$ 为 (3) 中积分核在两闭球及 $[e,2]$ 上的最小、最大值，$\xi_*=h(e)/b^*$，$\xi^*=h(e)/b_*$。投影到时刻零的 $W_w$ 范数一致有界，记上界 $B_W$。其平方是与反演像的配对，四窗相互分离，磁四点的 Wick 上界给出仅用几何和 $p$ 的常数。$\mathcal X$ 中低于二的向量都是 $\mathcal I A$ 的线性组合，因为两份非真空的能量至少 $2e>2$。由 (3)，在这部分的任意正交单位能量基上 $\sum_A C_A^2\le B_W^2/b_*^2$。对低部使用均值定理和 Cauchy 不等式，对其余部分使用 $D-e\ge2-e$，所以 (4) 可取

$$
 C=\sqrt{2-e}\,(B_W/b_*)\sup_{w,\lambda\in[e,2]}
             |h'(\lambda)-\xi_w b_w'(\lambda)|
                 +(B+\xi^* B_W)/\sqrt{2-e}.
$$

## 正负部分都保留一次角矩

设 $\delta=E_2-e>0$，先设 $E_2<2$。取任意单位次态 $V$，在 $\mathcal I\varepsilon,\mathcal I V$ 张成的平面取单位 $f=\mathcal I F$ 使 $L(f)=0$。总有 $N(f)^2\le\delta$，且 $F$ 满足 (2) 的约束。对 $f$ 用[同面分解](../mask.md#保留半径参数的正负部分)，得几乎处处的

$$
 a_t-b_t=f,\qquad r_t=a_t+b_t,\qquad
 \|r_t\|=1,\qquad a_t,b_t\in\mathcal X,\quad a_t\perp b_t .
$$

正负两部分都保持分别翻号和立方不变，这是格上两锥及其投影的对称性。对每个正则 $t$ 有

$$
 \left|\mathbf E[f(0) U W_w]\right|
                  \le P_w(a_t)+P_w(b_t).                          \tag{5}
$$

这里要用两个相反的方向。对 $a_t$，将窗与遮罩共同平移到从时刻 $t$ 向外的相同相对位置。磁对差的外端投影在负向锥中，配对非负且至多为去掉遮罩的配对。对 $b_t$ 则把整套窗与遮罩经时刻 $t$ 的球反演放在内侧。磁对差的内投影在正向锥，反演权为正。圆柱时间反射在中面上不动向量，所以两次所得都是 (5) 中相同的线性泛函。锥正性来自[双副本比较 (3)–(4)](../overlap.md)的正磁对制备，先用格上重叠的非负有界连续遮罩，再传到极限。此处没有在同一方向交换两个锥。

取 $w,U$ 使 (5) 左边至少 $\kappa/2$。由 (4) 和 $L(a_t)=L(b_t)$，

$$
 2L(a_t)=2L(b_t)
    \ \ge\ \xi_*\kappa/2-C\big(N(a_t)+N(b_t)\big).                 \tag{6}
$$

因此即使 $V$ 对磁对完全不可见，两个部分仍须同时产生同号的一次角矩，只要它们的超额能量够小。

## 选择两张球面

给定任意 $d>0$，记 $m_t=\langle a_t,T_d b_{t+d}\rangle\ge0$。存在两个相距 $d$ 的正则时刻，使

$$
 \sum_{u=t,t+d}\big(N(a_u)^2+N(b_u)^2\big)
             +\frac{\exp(ed)}d\,m_t\le6\delta .                   \tag{7}
$$

取长度 $J\ge1/\delta$ 的区间及其平移 $d$，四个端点都正则。对每个区间用[同面分解 (7)](../mask.md#能量与遮罩)，$\|r_u\|=1$ 给 $N(r_u)^2$ 的平均至多 $\delta+2/J$。平行四边形恒等式给每处 $N(a_u)^2+N(b_u)^2$ 的平均至多 $\delta+1/J$。再写

$$
 4m_t=\langle r_t,T_d r_{t+d}\rangle-\langle f,T_d f\rangle
                 +\langle f,T_d(r_{t+d}-r_t)\rangle .
$$

前两项之和至多 $\exp(-ed)d\delta$，最后一项在区间上平均后至多 $2d\exp(-ed)/J$，因为只剩端点段。故 (7) 左边的平均至多 $(4+3/4)\delta$，可取所需时刻。

置

$$
    \ell=\xi_*\kappa/8,\qquad
    T=g^{-1}\log(1+8B^2/\ell^2),\qquad d=T+6 .                    \tag{8}
$$

若 $\delta\le(\xi_*\kappa/(4\sqrt{12}C))^2$，则在 (7) 的时刻，(6) 给 $L(a_t),L(b_{t+d})\ge\ell$。取 $M\ge1$ 使 $B_3\|Y-Y_M\|_2\le\ell/2$。由三维矩估计 $\|Y\|_j\le C_Y j^{p/3}$，可选

$$
             M\le C'(1+\log(1/\kappa))^{p/3}.                     \tag{9}
$$

例如对 $j\ge4$ 取 $M\ge2 C_Y j^{p/3}$，则 $\|Y-Y_M\|_2\le C_Y j^{p/3}2^{-(j-2)/2}$，取 $j$ 为充分大常数乘 $1+\log(1/\kappa)$ 并上取整即可。

## 两枚有号遮罩

把 $Y_M$ 从第一面往外放一份，从第二面向内反射放一份，分别记作 $Y_M^l,Y_M^r$。在中间留长 $T$ 的空段。每枚都只读重叠，故由[同面分解 (2)](../mask.md)，

$$
 \begin{split}
 \left|\langle Z_M a_t,T_T Z_M b_{t+d}\rangle\right|
 &=\left|\mathbf E[a_t(t)Y_M^lY_M^r b_{t+d}(t+d)]\right|\\
 &\le M^2 m_t\le6M^2d\delta\exp(-ed).
 \end{split}                                                       \tag{10}
$$

第一等式只用球面分隔和反演。第二行对有号函数用的是非负配对测度的总质量。截断保留了三张镜子的奇偶性和两份分别翻号的奇偶性，所以首投影仍沿 $\phi$，两个投影系数都至少 $\ell/2$。由其余能量下界，

$$
 \langle Z_M a_t,T_T Z_M b_{t+d}\rangle
   \ge \exp(-sT)\big(\ell^2/4-B^2\exp(-gT)\big)
   \ge \exp(-sT)\ell^2/8 .                                        \tag{11}
$$

与 (10) 合并，连同先前分出的情形，得到

$$
 \boxed{\quad E_2-e\ \ge\
 \min\left\{2-e,\
      \left(\frac{\xi_*\kappa}{4\sqrt{12}C}\right)^2,\
      \frac{\ell^2\exp(6e-qT)}{48M^2(T+6)}
 \right\}.\quad}                                                   \tag{12}
$$

用 (8)–(9) 即得 (1)。这个论证同时允许第二层有重数、磁对不可见或维数恰为三。式 (12) 本身受 $2-e$ 限制，不能排除后一个情形。关键损失在 (6)–(7)，当超额能量已与一同阶时，尚不能保证两个正负部分都在首角向层留有足够的同号投影。
