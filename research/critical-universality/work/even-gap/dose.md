# 正场下的逆协方差增量与一次剂量平均

考虑任意两枚固定有限程铁磁核，各取自身临界点、零场无限体积自由态。这里从[旧 Ising 结果索引][old]的候选条目 `ferromagnetic-matrix-field-order`、`tree-precision-monotonicity`、`exterior-affine-prediction` 出发。用到的是前两条的有限图部分。第三条中对**全部外自旋**作最佳仿射预测的无限格结论无需移植。下面只在一张有限站表上求逆，给出可由有限站表检验的单边比较及其精确的磁场含义。尚未在两枚给定的临界核上证明所需的单边界。

## 一个标量和一个矩阵

取任意非零非负光滑紧支窗 $f$，$f_x=f(x/R)$。在 $I=\{x:f_x>0\}$ 上，按每个模型自己的
$V=\|\sum_x f_x\sigma_x\|_2$ 置 $X_x=\sigma_x/V$，$F=\sum_x f_xX_x$。取充分大的 $R$ 使 $I$ 非空。写

$$
 P(t)=\log E e^{tF},\qquad S(t)=P'(t),\qquad
 \rho(dt)=\frac{e^{-P(t)}dt}{\int_0^\infty e^{-P(u)}du},\quad t>0 .
$$

第一个量只需在一种随机正剂量下读归一化磁和的方差，

$$
              b(f)=\int P''(t)\,\rho(dt).
\tag{1}
$$

$\rho$ 正比于[无源电流不使用鬼边的概率](../curve.md#一次校准)。第二个量使用同一分布。写 $m(t)=E_t X$，$C_t=\operatorname{Cov}_t X$，$Q_t=C_t^{-1}$，下标表示按 $e^{tF}$ 改权。定义
$$
 D_t=C_0-C_t=\int_0^t C_s Q_s' C_s\,ds,\quad
 H_t=\operatorname{diag}(f_x/m_x(t)),\quad
 v_t=H_t^{-1/2} f/\sqrt{S(t)} .
$$
令 $e=f/\|f\|_{\ell^2}$。取正交矩阵 $U_t=2u_tu_t^\top-I_{\rm mat}$，其中 $u_t=(e+v_t)/\|e+v_t\|_{\ell^2}$，故 $U_t v_t=e$。记

$$
    T(f)=\int S(t) U_t H_t^{1/2}D_tH_t^{1/2} U_t^\top\,\rho(dt).
\tag{2}
$$

此量可由倾斜均值及截断二点算，不要求数值求逆。每一枚核独立制备自己的表。有限站表有全支撑，故逆存在。$t>0$ 时每个 $m_x(t)$ 严格正，$v_t$ 是单位向量。

**有限图结论。** 无论图大小，均有

$$
 Q_s'\succeq0,\qquad T(f)\succeq0,\qquad
 \boxed{\quad \operatorname{Tr}T(f)=b(f),\qquad
                 e^\top T(f)e=1-b(f).\quad}
\tag{3}
$$

因此 $1/2\le b(f)\le 1$。对两模型写 $\Delta T=T_1-T_2$。$A_\pm$ 表实对称矩阵的正负部，均取半正定。则有
$$
       |b_1-b_2|\le\min_\pm\operatorname{Tr}(\Delta T)_\pm,\qquad
       \|\Delta T\|_1\le3\min_\pm\operatorname{Tr}(\Delta T)_\pm .
\tag{4}
$$

**跨核结论。** 在下文列明的单层输入下，最近邻与固定核的归一磁场全律同一等价于对每个 $f$

$$
                       b_{1,R}(f)-b_{2,R}(f)\longrightarrow0.
\tag{5}
$$

加入第四节的短距平方输入后，也等价于

$$
          \boxed{\qquad
          \min_{\pm}\| (T_{1,R}(f)-T_{2,R}(f))_\pm\|_{\rm op}
                         \longrightarrow0 .\qquad}
\tag{6}
$$

一侧可随 $R,f$ 任意选取。异律时某个固定窗的两侧谱都无法收缩。与[固定外场的方差损失](../order-plane.md#一次加场后的方差损失)相比，这里每个测试都按自身方差定标，正剂量先平均再取谱，既不需逐剂量比较也不需预设各窗的相对单位。

## 有限图证明

给出[矩阵场序 (1)][mg] 及[精度增量 (1)][pr] 所需部分的证明。对任意实场 $x$ 与 $y\ge |x|$，未缩放的协方差满足 $C(x)\succeq C(y)$。按顶点数归纳。固定其余场，给定某站符号后任意实线性读数的条件一二阶矩与该站外场无关。其方差是该站均值的凹二次函数。故逐站取端点，只须考虑 $x_i=\pm y_i$。

再按 $y$ 的正坐标数归纳，全零时显然。取一站 $i$，整体翻号可令 $x_i=y_i=u>0$。固定其余场，记该站均值 $p=\tanh(u+a)$、$q=\tanh(u+b)$。在 $u=0$ 由内层归纳得 $|a|\le b$，其中 $b\ge0$ 由正场磁化非负。因此 $v=1-p^2\ge w=1-q^2$。给定该站，其余站条件均值为 $d_x+B_x\sigma_i$，条件协方差为 $A_x^0+A_x^1\sigma_i$，系数与 $u$ 无关，$y$ 侧同理。全协方差公式给
$$
 C(x)=0\oplus(A_x^0+p A_x^1)+v(1,B_x)^\top(1,B_x)
$$
（$B_x$ 写作行）。删去 $i$，对剩余图的条件场用外层归纳，得 $A_y^1\preceq0$ 与 $A_x^0+A_x^1\succeq A_y^0+A_y^1$。在 $v>w$ 时，差的 Schur 补为
$$
 A_x^0+pA_x^1-A_y^0-qA_y^1
       -\frac{vw}{v-w}(B_x-B_y)^\top(B_x-B_y).
$$
置 $\tau=\tanh(b-a)$，则 $q=(p+\tau)/(1+\tau p)$ 关于 $p$ 凹，而
$$
 \frac{vw}{v-w}
  =\frac{1-\tau^2}{\tau^2}\left(-1+
   \frac{1}{1+\tau p-\sqrt{1-\tau^2}}+
   \frac{1}{1+\tau p+\sqrt{1-\tau^2}}\right)
$$
关于 $p$ 凸，两分母为正。故整个补关于 $p$ 凹，$u=0$ 及 $u\to\infty$ 两端非负，给出中间结论。若 $u=0$ 有 $v=w$，初始半正定差第一行必为零，给出 $B_x=B_y$。此时只用前四项的凹性，外积之差非负。归纳完成。

沿正射线限制到 $I$ 再缩放，$C_s$ 递减，故 $Q_s'=-Q_s C_s' Q_s\succeq0$。有限支撑倾斜与弱极限可交换，故此处有限站表的结论也适用于无限自由态。注意先限制协方差再取逆。用 $\sigma_x^2=1$ 得 $(D_t)_{xx}=m_x(t)^2$。所以 (2) 被积矩阵的迹为 $S(t)^2$，在 $e$ 上的二次型为 $f^\top D_t f=1-P''(t)$。由 $0\le P''\le1$ 及
$P(t)\ge\log\cosh t$（对 $\cosh(t\sqrt z)$ 用 Jensen），端点 $S e^{-P}$ 均为零。分部积分给 $\int S^2d\rho=\int P''d\rho$，证明 (3)。若 $\operatorname{Tr}\Delta T\ge0$，由 $e$ 上的负方向读数，$\operatorname{Tr}(\Delta T)_-\ge\operatorname{Tr}\Delta T$。负迹时交换两侧，得 (4)。

## 每个窗只用一次平均

采用单层输入如下。两层归一磁场紧，沿取到的场极限有各阶混合矩收敛，非零非负窗的极限方差严格正，有 Wick 上盖。每一极限平移不变，任意两个固定紧支正窗拉开距离后二点趋零。最近邻的全极限存在，且至少一个正窗的四阶累积量非零。最后一条也可由最近邻非高斯性及 Lee–Yang 展开得到，见[标准化四阶](../singleton.md)。这些条件均未识别两核极限。无需给另一枚核预设伸缩律。

沿共同子列，正窗矩母函数和任意固定阶导数局部一致收敛，由次高斯上盖即可。$e^{-P}\le1/\cosh t$，$0\le P''\le1$，所以 (1) 也收敛。若场相同便有 (5)。

反过来，固定共同子列极限和 $f$。在极限中仍以 $P_i$ 表各自方差一的对数矩母函数。对任意固定正整数 $k$，在 (5) 应用的窗改为 $f$ 的 $k$ 份等权远平移之和。先取格距极限，再把平移间隔送无穷。各份在同一层内联合趋于独立。可直接对两组正窗的正整数幂用正关联，截断到有界区间使两函数 Lipschitz，用
$|\operatorname{Cov}(a(U),b(V))|\le\operatorname{Lip}(a)\operatorname{Lip}(b)\operatorname{Cov}(U,V)$，
此式由两变量的超水平指示协方差非负和积分得到。对多组用同样的正关联不等式，把一组有界光滑函数用各偏导上界乘各坐标之和加减，使两者均递增，逐组分离即可。统一次高斯尾撤去截断。

于是这批窗的 (1) 恰给两层相同的数
$$
          b_{i,k}=\frac{\int_0^\infty e^{-kP_i(t)}P_i''(t)\,dt}
                         {\int_0^\infty e^{-kP_i(t)}dt} ,
\tag{7}
$$
因为独立和的标准化对数矩母函数为 $kP_i(t/\sqrt k)$。若首个不同的累积量阶数为 $n\ge4$，记其差为 $c\ne0$。那么
$$
 b_{1,k}-b_{2,k}
 =\frac{c\,E|Z|^{n-2}}{(n-2)!}\, k^{1-n/2}
     +o(k^{1-n/2}),\qquad Z\sim N(0,1).
\tag{8}
$$
为证，将分子中的 $P_i''$ 同时减一，差不变。在固定小邻域有
$P_i\ge t^2/4$，$P_i''-1=O(t^2)$，
$|e^{-kP_1}-e^{-kP_2}|\le C k t^n e^{-kt^2/4}$。
邻域以外用 $P_i\ge\log\cosh t$ 得指数小尾。分母各与 $\sqrt{\pi/(2k)}$ 等价，相对差 $O(k^{1-n/2})$，仅换分母或仅换分子权带来的商误差为 $O(k^{-n/2})$。留下
$P_1''-P_2''=c t^{n-2}/(n-2)!+O(t^n)$，
代 $t=u/\sqrt k$ 并支配收敛即得 (8)。故各正窗标准化后的全部累积量相同。

为恢复不同窗间相对单位，重述[标准化四阶多项式论证](../singleton.md)。把一枚四阶非零的最近邻正窗与其充分远的固定平移加入任一有限非负窗表。该层标准化四阶量在正组合上非常数，因为两份之和的标准化量随距离趋向单份的一半。以线性组合系数为自变量，记两层方差为二次多项式 $V_i$，四阶累积量为 $K_i$。已证
$K_1 V_2^2=K_2 V_1^2$，先在正开集成立，故为多项式恒等式。最近邻侧 $V_1$ 秩至少二，实数域不可约。若它不整除 $V_2$，则其平方整除 $K_1$，违背非常数性。各批表都加入同一固定参考窗，便得统一比例。按原题 $p$ 的方差一消去比例，Schwartz 窗由截断逼近。全阶极化及矩决定性给出场律同一。

## 为何单侧只需算子范数

另用两层各自的下列输入，见[中心化平方 (39)](../current.md#白噪声检验中的迹)。在各自 $f$ 单位下，令 $Y_R$ 为密度在格胞 $x/R+[0,1/R)^3$ 上等于 $R^3 X_x$ 的场。把站表延至一个固定大立方体 $D$，按同一外场倾斜。零场密度二点在 $D^2$ 上有可积上盖 $C_D |x-y|^{-2\gamma}$，$\gamma<3/2$，并且在 $D^2$ 上有统一正下界。对每个极限场 $Y$，在 $D$ 上有
$$
    \sum_{B}\big[Y(b_B)^2-EY(b_B)^2\big]\to0
                       \quad\text{于 }L^2,\qquad b_B=\mathbf1_B/\sqrt{|B|}.
\tag{9}
$$
取边长递减的二幂等分。采用 (39) 的充分条件时需其较强的指数范围及反射假设。此处只要求 (9)。实际格距列上不需要与等分极限交换。

把 $\ell^2(I)$ 等距嵌入 $L^2(D)$，格点坐标对应格胞标准化指示，算子在正交补填零。沿任一共同场子列，固定 $t>0$，有
$$
    R^3 D_t\longrightarrow \mathcal D_t
       =\operatorname{Cov}_0 Y-\operatorname{Cov}_tY
                       \quad\text{于迹范数}.
\tag{10}
$$
此式先对完整 $D$ 的格胞作，盒缘以向内取整处理。弱算子收敛由混合矩及统一指数矩得到，光滑测试的格胞平均与取样之差在均方趋零，行和上盖推广到 $L^2(D)$。格上倾斜均值密度 $M_R(x)=R^3m_x(t)$ 在 $D$ 一致趋向连续函数 $M$。确实对正源，均值由二点行和乘源权上盖，亦由零场指数展开的一阶项除以配分函数给出一致正下盖。平移站点等价于反向平移外场，沿两张正源表连线用截断二点被零场二点上盖，得 $|M_R(x)-M_R(y)|\le C_{f,t}(|x-y|+1/R)$，用稍大固定盒的行和。弱极限均值唯一即得一致收敛。

格上迹为 $\int_D M_R^2$。极限正算子在 (9) 的分块子空间的迹为
$$
 \sum_B (\textstyle\int M b_B)^2
             - E_t \sum_B [Y(b_B)^2-EY(b_B)^2] .
$$
由 (9) 及倾斜密度平方可积性趋于 $\int_D M^2$，所以极限迹等于格上迹极限。正算子弱收敛且迹收敛推出迹范数收敛。具体取有限秩投影使极限尾迹任意小，则足够晚的格上尾迹也小，非对角块的迹范数至多为两块迹的几何平均，有限块直接收敛。这证明 (10)。

回到 (2)，先取 (10) 再两边乘 $\sqrt{f_x/M_R(x)}$，在 $f_x=0$ 处填零。乘子一致收敛，两个单位向量 $e,v_t$ 在 $L^2(D)$ 强收敛，后者极限为 $\sqrt{fM/S(t)}$。故被积矩阵在迹范数下收敛，极限仅依赖场律。所用投影的反射可以在整个 $L^2(D)$ 上作。其迹范数乘 $e^{-P}$ 至多为 $t^2/\cosh t$，对剂量积分即得 $T_R(f)$ 的迹范数收敛。

现在 (6) 意味着每个极限差都半正定或半负定。由 (3) 这种差的迹必须为零，故差为零，尤其有 (5)。反向，场律同一则两个极限算子完全一致。因而若任一共同子列有异律极限，就存在固定窗、两侧各一枚绝对值有正下界的特征值。新步骤是把全部剂量压缩成一张正矩阵，再用相隔副本把一次平均中的所有累积量逐阶读出。尚缺对固定较远邻键的 (5) 或 (6) 估计。旧稿的逐场精度单调性作用在同一张图上，临界调温会同时增减不同种键，不给出这一跨核比较。

[old]: https://github.com/TheorySwampland/three-dimensional-ising/blob/3f2cb77cdeaa359502033f71b79ad61c5bbac577/result/README.md
[mg]: https://github.com/TheorySwampland/research-atlas-cache/blob/8257b8b44e8e6bbdcd15146ca7a317cde5cf5a6d/problem/0013-three-dimensional-ising-limit/attempt/20261213-bridge-entropy/work/matrixghs.md
[pr]: https://github.com/TheorySwampland/research-atlas-cache/blob/8257b8b44e8e6bbdcd15146ca7a317cde5cf5a6d/problem/0013-three-dimensional-ising-limit/attempt/20261213-bridge-entropy/work/precision.md
