# 一条最近邻路径的正耦合配分比与全部偶立方能级

## 只用三个配分比的判据

记 $\mu$ 为临界零场最近邻自由态，$E_1=e,E_2,\ldots$ 是**去真空、翻号偶、立方不变**的径向能量，按重数排列。以下不输入任何能量的数值。不用事先选一个足够大的格盒或一张未知的满秩测试表。

取 [absolute.md](absolute.md) 的两条负半格线 $(-n,0,0),(-n,2,1)$，$n\ge1$。用时刻 $-1$ 横截面内的三条最近邻边沿 $(0,0),(1,0),(2,0),(2,1)$ 连接两线，得到一条无自交的双向无限路径。先按上述次序编号三条横边，此后从 $n=1$ 开始，每次先左后右编号两条从 $-n$ 到 $-n-1$ 的边，记为 $b_i$。取
$$
        t_i=2^{-i},\qquad
        m=m(N)=\lfloor\log(2+N)\rfloor,\qquad
        \theta_N(x_1,x_2,x_3)=(N-x_1,x_2,x_3).
$$
$N$ 为充分大偶数。也可换成任意趋于无穷且 $m(N)\le N/100$ 的正整数序列。记 $\sigma_b$ 为边的两站乘积，立方群为 $\mathcal G$，包括独立变号。对整数 $l\ge1$，取 $l$ 份独立自旋和 $2l$ 个独立均匀立方变换 $g_a,g'_a$，定义
$$
 Z_l(N)=\mathbb E\prod_{a=1}^l\prod_{i=1}^{m}
       \left(1+t_i\,\sigma^{(a)}_{g_a b_i}
                    \sigma^{(a+1)}_{\theta_N g'_a b_i}\right),
       \qquad \sigma^{(l+1)}=\sigma^{(1)}.                       \tag{1}
$$
每个因子等于 $\exp(J_i u)/\cosh J_i$，$u$ 为两键乘积，$J_i=\operatorname{arctanh}t_i>0$。故 $Z_l$ 是对有限种方位平均的**正四自旋耦合**配分比，归一已写入。各因子的乘积上下界在固定 $l$ 下一致。下式的相减须保留符号。

置
$$
   A_N= Z_1^2-Z_2,\qquad B_N=Z_1^3-3Z_1Z_2+2Z_3,\qquad
   D_N=\frac{B_N}{3 A_N}.
$$
二者 $A_N,B_N$ 对充分大 $N$ 严格正。有
$$
 \boxed{\quad D_N\asymp_{s}\mathcal S(s,N)^2,\qquad
       \lim_{N\to\infty}\frac{D_{2N}}{D_N}=2^{-2E_2}.\quad}         \tag{2}
$$
$\mathcal S$ 为原题完整扣热范数，$s$ 取任意充分大的固定整数。因而原题等价于
$$
    \liminf_{N\to\infty,\ N\ {\rm even}}
       \frac{B_{2N} A_N}{B_N A_{2N}}<\frac{1}{64}.                 \tag{3}
$$
恰为三时等号，慢变振幅不能改变这个边界。这里只用 [norm.md (1)–(2)](norm.md#结论) 的两种谱等价。各 $Z_l$ 都只测原自旋，既无簇条件也无热方向的标定。

更一般地，令 $P_0=1$，由同一条路径计算
$$
    jP_j(N)=\sum_{l=1}^{j}(-1)^{l-1}P_{j-l}(N)Z_l(N).
$$
对每个固定 $j\ge1$，有 $P_j(N)>0$ 对充分大 $N$ 成立，且 $N'$ 为最接近 $cN$ 的偶数，$c>0$ 时，
$$
     \lim_{N\to\infty}\frac{P_j(N')}{P_j(N)}
         =c^{-2h_j},\qquad h_j=\sum_{i=0}^{j-1}E_i,\quad E_0=0.    \tag{4}
$$
这里限于存在所列能量的 $j$。因此 $P_{j+1}/P_j$ 的倍增比逐一读出 $E_j$，包括重复能量。$D_N=P_3/P_2$。常数可依赖所用最近邻输入和固定的 $j,s$，并不要求知道第二能量是否由磁对检出。

## 镜射矩阵

对每个有限边号集 $I\Subset\mathbb N$，在单份原律上取
$$
 t_I=\prod_{i\in I}t_i,\qquad
 f_I=\sqrt{t_I}\ \mathcal C\prod_{i\in I}\sigma_{b_i},
 \qquad \mathcal C=\frac1{|\mathcal G|}\sum_{g\in\mathcal G}g.
$$
**保留常数列** $f_\varnothing=1$。$M_N(I,J)=\mu(f_I\theta_N f_J)$ 对 $I,J\subset[1,m]$ 定义，其余补零。给定镜面自旋后，左右两侧独立且互为镜像，所以 $M_N$ 半正定。展开 (1)，第 $a$ 个因子组选择一组边 $I_a$。第 $a$ 份自旋的两侧分别取 $I_a,I_{a-1}$，两方位独立。把每份 $t_{I_a}$ 等分给两侧，得
$$
       Z_l=\operatorname{Tr} M_N^l,\qquad
       P_j=\operatorname{Tr}(\wedge^j M_N)\ge0.                   \tag{5}
$$
后一式由 $\det(1+zM_N)$ 作对数导数并逐项比较得到。这也解释了 (3) 中为何用三个正耦合配分比。

这条路径上的任一有限偶站集，都可沿路径把相邻的第一、二站配对，第三、四站配对，依此类推，取配对之间各段的键乘积。内部自旋成平方，因此恰得指定自旋词。由 [absolute.md (1)](absolute.md#定理) 再取立方平均，全部 $f_I$ 在任何**有限**截止的偶立方商上都张满，包括加回的真空。每个截止只需其中一个固定有限子表。

## 让表长增长且保留相对误差

以下使用 [jet.md (4)–(5)](jet.md#商上的范数)、[transfer.md (3)–(4)](transfer.md#单步分块) 和 [ratio.md (9)、(12)](ratio.md#分离两球的镜射型严格正定) 的球面及局部商输入。说明如何处理任意固定 $j$ 及没有上界的表长。取球半径 $t=N/8$。$\Sigma_t$ 表欧氏格球外边界，$T(s,t)$ 为内球面到外球面的条件期望，这一篇包括常数但只取偶立方部分。记
$$
       L_t\mathbf e_I=\mu(f_I\mid\Sigma_t)\mathbf1_{\{I\subset[1,m(N)]\}},
       \qquad M_N=L_t^* C_N L_t,                                  \tag{6}
$$
列空间取全部有限子集上的 $\ell^2$，$C_N$ 为两个镜像球面的配对，范数至多一。第二式由支撑和最近邻分隔。所有列的平方范数之和至多 $\prod_{i\ge1}(1+t_i)<\infty$。

设 $a=E_{j-1}$，$W$ 为至 $a$ 含端点的整个连续偶立方空间，含真空。取 $s$ 充分大固定，$J_s$ 为 $W$ 在 $\Sigma_s$ 上的等距强逼近框架，真空列取一。记 $Q$ 为截止 $a$ 商坐标，另加均值。则 $QJ_s$ 可逆。确实按 [jet.md (4) 及其后密度空间的收敛](jet.md#商上的范数)，$Q$ 在球上的核的正交补维数等于 $\dim W$，它到 $J_s W$ 的投影最小伸长趋一。等价地，若有消失方向，取密度空间的正交基及向内投影极限，得到一枚正交于全 $W$ 的单位低能态，矛盾。

对全部列定义固定算子
$$
       A\mathbf e_I=(QJ_s)^{-1}Q f_I,\qquad U_t=T(s,t)J_s .
$$
它满射到 $W$，有固定有界右逆。记 $d_I=1+\max(I\cup\{0\})$。商的多项式增长界 [bootstrap.md (22)](../bootstrap.md#最近邻的局部函数商) 给
$$
  \|A\mathbf e_I\|\le C_s d_I^{a+1}\sqrt{t_I},
  \qquad \sum_{I:\max I=n}t_I\le C2^{-n}.                          \tag{7}
$$
特别 $A$ 是 Hilbert–Schmidt 算子。$f_I-J_s A\mathbf e_I$ 属于零商，可先取半径 $s+3d_I+10$ 的球面预测，仍是零商。在 $I\subset[1,m(N)]$ 时该半径小于 $t$，用 [jet.md (5)](jet.md#商上的范数) 的上方开隙给
$$
 L_t=U_t A_m+R_t,\qquad
   \|R_t\|_{\rm HS}\le C_s t^{-a-\delta},\qquad
   \|A_m-A\|_{\rm HS}=o(1),                                       \tag{8}
$$
某个 $\delta>0$，$A_m$ 把其余列置零。这里在每列上先付 $C_s d_I^{a+1}\sqrt{t_I}$，再付 $C((s+3d_I+10)/t)^{a+\delta}$，平方和由 (7) 收敛。因而无需截断尾比原题信号本身小。

## 外幂上的迹

记 $w_i(t)=\|\wedge^i T(s,t)\|$，$0\le i\le j$，$w_0=1$。以 $V_i\subset\wedge^i W$ 表总能量为 $h_i$ 的整层，$J_{t,i}$ 为其强逼近框架。需要
$$
 \begin{split}
   w_i(t)&=t^{-h_i+o(1)},\qquad
        \|\wedge^i U_t\|\ge c_s w_i(t),\\
   \|(1-J_{t,i}J_{t,i}^*)\wedge^i T(s,t)\|&=o(w_i(t)).
 \end{split}                                                       \tag{9}
$$
说明为什么所引外幂论证在此适用。单步比为 $b>1$ 时，将单份连续传递先截至任意大能量 $H_*$，格上框架的算子近似误差上极限至多 $b^{-H_*}$。取 $i$ 阶外幂误差至多乘 $i$，放开截止即得 [transfer.md (3)](transfer.md#单步分块) 在 $V_i$ 上的低块极限 $b^{-h_i}$ 倍恒等，高块由下一总能量上盖，交叉块趋零。常数列在传递下精确保留。取充分大固定倍率，末步在其到其平方之间。每步除以 $b^{-h_i}$ 后，低块距恒等、两交叉块及高块范数均小于 $\epsilon<1/20$。由 [transfer.md (4)](transfer.md#长乘积的两端) 的图递推，低到低压缩至少为全范数的三分之一，故得第二项。低输入像的图斜率满足
$$
      g_{n+1}\le(o(1)+\epsilon g_n)/(1-2\epsilon),
$$
趋零；离图残差相对全范数至多 $C(2\epsilon/(1-2\epsilon))^n$，得末项。末端步误差可任意小，低块沿图最小伸长为 $1-o(1)$，全步范数至多 $1+o(1)$，故沿足够长的后段取对数平均得首项。这里只用有限个 $i$。

把 (8) 取 $j$ 阶外幂，有
$$
       K_t:=\wedge^j L_t=(\wedge^j U_t)(\wedge^j A)+o_{\rm HS}(w_j(t)).
                                                                    \tag{10}
$$
确实含 $k\ge1$ 个 $R_t$ 的项其 Hilbert–Schmidt 范数至多
$C_{s,j}w_{j-k}(t)\|R_t\|_{\rm HS}^k$。把 $j$ 个输入反对称化后按两组分开，两组内部已反对称，故第一组用的是 $j-k$ 阶外幂，第二组用张量幂即可。由 $h_j-h_{j-k}\le ka$，这些项全为 $o(w_j)$。无余项的部分用 $\wedge^j A_m\to\wedge^j A$ 的 Hilbert–Schmidt 收敛，得 (10)。

令 $Y_t=J_{t,j}^*(\wedge^j U_t)(\wedge^j A)$。由 (9)、$A$ 的有界右逆和框架维数固定，
$$
    K_t=J_{t,j}Y_t+o_{\rm HS}(w_j(t)),\qquad
                \|Y_t\|_{\rm HS}\asymp_s w_j(t).                  \tag{11}
$$
按 [ratio.md (12)](ratio.md#分离两球的镜射型严格正定)，$J_{t,j}^*(\wedge^j C_N)J_{t,j}\to G_j$ 为严格正定型。该证明把两张镜像球送到同心互反球面，所得配对等距等价于严格正的径向传递，故适用于任何有限框架及其外幂，不限于初级态。按 (5)、(6)、(11)，
$$
         P_j(N)=\operatorname{Tr}(Y_t^*G_jY_t)+o(w_j(t)^2)
                       \asymp_s w_j(t)^2.                         \tag{12}
$$
迹误差用两 Hilbert–Schmidt 范数之积估计，无表长因子。

当 $c>1$ 时 $t'=N'/8$，有 $U_{t'}=T(t,t')U_t$。在 (9) 的末端接一次固定倍率传递，得
$$
     Y_{t'}=c^{-h_j}Y_t+o_{\rm HS}(w_j(t)).
$$
此处使用同一个 $A$，没有要求两次截断的路径长度相同。$w_j(t')\le w_j(t)$，故 (12) 相除得 (4)。$c<1$ 时对调两端即可，$c=1$ 时取 $N'=N$。

对 $j=2,3$ 同取充分大的 $s$。含真空传递的第三奇异值等于居中传递的第二奇异值，所以 $w_3/w_2\asymp_s\mathcal S(s,N)$，由 [transfer.md (5)](transfer.md#与原问题的比较) 吸收外半径的固定倍数。结合 (12) 得 (2)。

这个判据把磁对不可见态也计入三份原自旋的配分比。正耦合仅保证 (1) 的权为正，(5) 给出 $A_N,B_N$ 的非负性。尚缺的是控制两尺度相减后 (3) 的严格方向；逐个估计 $Z_l$ 到常数阶无法解决这一点。
