# 共同创新下任意有界标签的可恢复性与短时误差

旧仓[结果索引](https://github.com/TheorySwampland/three-dimensional-ising/blob/3f2cb77cdeaa359502033f71b79ad61c5bbac577/result/README.md)的尺度信息单元已有[同一噪声上的强实现](https://github.com/TheorySwampland/research-atlas-cache/blob/2bceb8c3a7ba4f7025a568ffc56bd3a5f53a5043/problem/0013-three-dimensional-ising-limit/attempt/20261211-scale-information/intertwine/realize.md)、[换桥实验](https://github.com/TheorySwampland/research-atlas-cache/blob/2bceb8c3a7ba4f7025a568ffc56bd3a5f53a5043/problem/0013-three-dimensional-ising-limit/attempt/20261211-scale-information/affine/FIFTH.md)及[一个固定门槛](https://github.com/TheorySwampland/research-atlas-cache/blob/2bceb8c3a7ba4f7025a568ffc56bd3a5f53a5043/problem/0013-three-dimensional-ising-limit/attempt/20261211-scale-information/affine/threshold.md)。原实验比较同一最近邻模型的两种格距或切线，保留另一层的后续驱动，观察非负磁窗的阈值。这里把同精度实验用于不同的固定核，改看**当时的条件预测**，用一个有限阶论证处理没有单调性的有界标签并给出随时间一致的格上幂下界。此前[逐点比较](posterior.md)所用的共同驱动与旧稿[配时比较](https://github.com/TheorySwampland/research-atlas-cache/blob/2bceb8c3a7ba4f7025a568ffc56bd3a5f53a5043/problem/0013-three-dimensional-ising-limit/attempt/20261211-scale-information/intertwine/clock.md)也有关。下文不要求旧稿中的路径梯度结论。

## 结论

采用[共同创新实验](coupled-order.md#实验)的两枚固定核、同一参考窗 $p$、整数边界的整数边界的有界开立方 $D$ 及单层前提。包括各自精确临界点的归一磁场全极限，实场下的截断二点上界，Wick 界及重叠指数矩。另用第二层的[局部平方消失](../../output/linear.md#单层输入)。以下不假定两枚磁维数相等，也不预设跨层单调性或第二偶能量条件。

将 $R^{-1}$ 格距下两枚归一场限制到 $D$，按格胞常值密度记为 $X_R,Y_R$。具体地，第 $i$ 层在 $z/R+[0,1/R)^3$ 取 $R^3\sigma^i_z/V_i(R)$，其中 $V_i(R)$ 为按 $p(\cdot/R)$ 加权的全格自旋和在该核下的标准差。在 $H=L^2(D,dx)$ 的格胞子空间 $H_R$ 上作同精度的共同创新（每方向取 $R$ 倍边长个格胞，左端点入格，右端点不入格）。记 $\ell=X,Y$，以 $\mathbf E_\ell$ 表各自原边际，设
$$
 M_{\ell,R}(u)=\mathbf E_\ell e^{(u,\ell_R)},\qquad
 m_{\ell,R}(u)=\nabla\log M_{\ell,R}(u),\qquad
 C_{\ell,R}(u)=D m_{\ell,R}(u).
$$
$(\, ,\, )$ 为 $H$ 的实内积，测试默认为格胞平均投影。原边际是全格自由态的限制。按同一 $H_R$ 标准 Brown 运动 $I$ 解
$$
 dU_s=dI_s+m_{X,R}(U_s)\,ds,\qquad
 dZ_s=dI_s+m_{Y,R}(Z_s)\,ds,\qquad U_0=Z_0=0 .                     \tag{1}
$$
按[两边际证明](coupled-order.md#两边际和有序移动)，$X_R,Y_R$ 可取为 $U_s/s,Z_s/s$ 的长时极限。单层上 $U_s=s X_R+W_s$，$W$ 是独立于 $X_R$ 的标准 Brown 运动，第二层亦然。两侧的报告过滤分别等于共同创新过滤。各自当前报告是本层的充分统计量。

第二层取任意 $|G_R(Y_R)|\le1$。沿所考察序列，设有 $\sigma(Y|_D)$ 可测的 $|G|\le1$ 使
$$
        \mathbf E[G_R\,\Phi(Y_R)]\ \longrightarrow
                     \mathbf E[G\,\Phi(Y)]                         \tag{2}
$$
对每个有界连续光滑窗柱函数成立，$Y$ 表第二层极限。特别允许固定柱读数，或一枚任意选出的指标，只要其极限在磁场上留有非恒定条件均值。置
$$
 \Gamma_R(u)=\frac{\mathbf E_Y[G_R e^{(u,Y_R)}]}{M_{Y,R}(u)},\quad
 L_R(s)=\mathbf E\operatorname{Var}(\Gamma_R(Z_s)\mid U_s),\quad
 D_R=\mathbf E\operatorname{Var}(G_R\mid X_R).
$$
$L_R$ 测量保留第一层终点但忘掉路径以后，对第二层后验读数损失的均方精度。可在给定 $U_s$ 后用两份独立 Brown 桥补出第一层报告路径，各算一次 $\Gamma_R(Z_s)$，差的均方除二即为 $L_R(s)$。

**定理。** 若两枚归一极限异律且 $G$ 非恒定，则有 $c,s_0>0$ 与 $R_0$，使沿 (2) 的序列
$$
 \boxed{\qquad
       D_R\ \ge\ L_R(t)\ \ge\ L_R(s)\ \ge\ c s^{n+m+4},
       \qquad R\ge R_0,\quad 0<s\le s_0,\quad t\ge s .
                       \qquad}                                     \tag{3}
$$
$n\ge2$ 是两场在 $D$ 中首次有差别的磁累积量阶数，$m\ge1$ 是 $G$ 与若干第二层磁窗的联合累积量首次非零时的磁窗数。两数均有限。常数可依赖两场、$D,p$ 及 (2) 的极限读数，格距截止还可依赖该列的收敛。若 $G=\tanh Y(f)$，$f$ 为任一非零非负光滑紧支窗，幂可改成 $n+3$。

由此得到两个直接后果。

* 对 (1) 末端场的**每个联合弱极限**，若两场异律，则 $\sigma(X|_D)\cap\sigma(Y|_D)$ 在完备化后平凡。任意一个两边都能读出的非平凡事件，就足以认同两场全律。这里不限制共同事件的次数、形状或支撑，只要求在 $D$ 内可测。
* 取一枚第二层磁窗在无原子阈值处的非平凡分箱 $G_R=\mathbf1_{\{Y_R(f)>a\}}$。对任意一个固定 $s>0$，
  $$
       \liminf_{R\to\infty} L_R(s)=0
                  \quad\Longleftrightarrow\quad
       \liminf_{R\to\infty} D_R=0
                  \quad\Longleftrightarrow\quad
       X\stackrel{\rm law}=Y .                                     \tag{4}
  $$
  对 (3) 的双桥测量，无须取报告精度到无穷。

主要步骤是对同一个终点插入两条不同的短报告路径。它们的二层预测差在时间的一阶给出两份实场磁化差与第二层预测梯度的内积。局部平方消失使任一非恒定读数的这些梯度在有限阶内就能检出所有非零方向。该论证对每个固定真远邻核与最近邻核在上述单层输入下适用。还没有在这对核上验证 (4) 左边。

## 保留路径的误差

记共同过滤为 $\mathcal F_s$。$\Gamma_R(Z_s)=\mathbf E[G_R\mid\mathcal F_s]$。若以任意 $A(X_R)$ 逼近 $G_R$，则 $\mathbf E[A\mid\mathcal F_s]$ 只读 $U_s$，由条件期望压缩得 $D_R\ge L_R(s)$。同样先以任意 $B(U_t)$ 逼近 $\Gamma_R(Z_t)$ 再向 $\mathcal F_s$ 投影。第一层方程的 Markov 性表明 $\mathbf E[B(U_t)\mid\mathcal F_s]$ 只读 $U_s$，故 $L_R(t)\ge L_R(s)$。给定 $U_s$ 后 $U_q-(q/s)U_s$ 是独立于第一层样本和终点的标准桥，这也证明上面的双桥说法。

## 非恒定读数的梯度

以下用连续场记
$$
 M_\ell(u)=\mathbf E e^{\ell(u)},\qquad
 m_\ell(u)=\nabla\log M_\ell(u),\qquad
 \Gamma(u)=\mathbf E[G e^{Y(u)}]/M_Y(u),\qquad
 v(u)=\nabla\Gamma(u),\qquad C(u)=D m_Y(u).
$$
在 $H$ 上这些实函数和向量函数局部解析。确实由二点核和 Wick 界，$\|\ell(u)\|_k\le C\sqrt k\|u\|_H$，可在有界复球内展开绝对收敛的矩母函数，实点分母严格正。以下用下标 $j$ 表在零处的 $j$ 次齐次 Taylor 项，例如 $v_{m-1}$。若所有 $m$ 对应的累积量为零，$\Gamma$ 在原点邻域恒定，由任意有限组磁窗的矩母函数唯一性，$G$ 恒定。因此 $m$ 有限且 $v_{m-1}$ 是其首个非零项。类似地，若所有磁矩在 $D$ 中都相同，则二点先给相同磁维数，由平移伸缩把任意紧支测试搬到 $D$，Wick 界给全律相同。故异律时 $n$ 有限。

**引理。** 若 $g\in H$ 非零，则
$$
               (v_j(u),g)\ne0\quad\text{对某个 }u\in H,\quad
                                     j\le m+3 .                     \tag{5}
$$
若 $v(0)$ 几乎处处不为零，只需 $j\le2$。

写 $\mathbf E_u$ 为按 $e^{Y(u)}$ 归一倾斜的期望，$\kappa_u$ 为联合累积量。设 $B(u)=(v(u),g)=\kappa_u(G,Y(g))$ 在零处至 $m+3$ 阶全为零。对于 $P=Y(\psi)$，将 $\mathbf E_u P^2=\operatorname{Var}_u P+(\mathbf E_u P)^2$ 沿加入外源 $aG+bY(g)$ 的两个参数各微分一次，得到
$$
 \kappa_u(G,Y(g),P^2)
    =D_\psi^2 B(u)+2\mathbf E_u P\,D_\psi B(u)
                          +2(v(u),\psi)(C(u)g,\psi).                \tag{6}
$$
这里 $D_\psi$ 是沿磁源 $\psi$ 的微分。取 $\psi=\psi_{z,r}$ 为在 $z$ 附近半径 $r$ 的同一光滑非负概率窗，对 $z$ 乘 $w\in C_c^\infty(D)$ 积分。先在零处取 $u$ 的任意至 $m+1$ 阶系数，再送 $r\downarrow0$。左边趋零，因可把 $\int w(z)P^2 dz$ 减去零场均值后放入联合累积量，由[局部平方消失 (3)](../../output/linear.md#单层输入)得二次趋零，其它有限个因子乘积有二次界。右边前两项的所取系数为零。最后一项中的向量各 Taylor 系数属于 $H$，平滑后在局部二次空间收敛，故在 $L^1(D)$ 中
$$
          [\,v(u)(C(u)g)\,]_j=0\qquad (0\le j\le m+1) .           \tag{7}
$$
这里括号内是逐位置相乘。若 $v(0)$ 几乎处处非零，只需假定 $B$ 至二阶为零，在 (7) 取零阶就得 $C(0)g=0$，与二点核的严格正定性矛盾。严格正定由二点 Fourier 密度 $c|\xi|^{2d_Y-3}>0$ 得到，将 $g$ 延拓为盒外零即可。

一般情形选 $u_0$ 使 $v_{m-1}(u_0)$ 在正测度集 $A$ 上非零。由 (7) 的第 $m-1$ 阶，$C(0)g$ 在 $A$ 为零。由翻号对称 $C_1=0$，所以第 $m+1$ 阶给
$$
                   v_{m-1}(u)\, C_2(u)g=0\quad\text{在 }A .
$$
对固定 $h$ 取 $u=u_0+t h$。逐位置的两个多项式乘积为零，可先取有理 $t$ 去掉共同零测集。第一个多项式在零处非零，故第二个的最高次系数 $C_2(h)g$ 在 $A$ 为零。于是对每个 $h$
$$
         \kappa_0(Y(\mathbf1_A),Y(g),Y(h),Y(h))=0 .
$$
再用一次 (6)，把 $G$ 换成 $Y(\mathbf1_A)$，在 $u=0$ 取同一局部平方极限，前两项分别由刚得的四阶零式和翻号对称消去，得到
$$
                   (C(0)\mathbf1_A)(C(0)g)=0 .
$$
第一个函数由点态严格正二点几乎处处为正，故又有 $g=0$ 的矛盾。证得 (5)。

对 $G=\tanh Y(f)$，$v(0)>0$ 几乎处处。事实上对任意正测度 $A\subset D$，$Y(\mathbf1_A)$ 与 $\mathbf1_{\{Y(f)>a\}}$ 的协方差在几乎所有阈值非负，由单层 FKG 及逼近得到。其对 $a$ 的积分为严格正的磁二点配对，再乘严格正的 $\tanh'(a)$ 积分仍严格正，正是 $(v(0),\mathbf1_A)$。指示窗可用非负光滑窗二次逼近。

## 实场磁化差的可见方向

令 $b(h)=m_Y(h)-m_X(h)$。由 $n$ 的定义及对称多线性极化，某个 $h$ 有 $g=b_{n-1}(h)\ne0$。取 (5) 的 $u,j$。二元函数
$$
                     (v(\alpha u), b(\beta h))
$$
的 $\alpha^j\beta^{n-1}$ 系数非零。令 $k=j+n-1\le n+m+2$。其总阶 $k$ 的齐次项不恒为零，可把 $u,h$ 各乘一个实数，使改成单参数 $\alpha=\beta=\lambda$ 后 $\lambda^k$ 的系数仍非零。

取分段线性路径 $p_0,p_1:[0,1]\to H$，起点零，终点同为 $u$。在一个占绝大部分时间的中段，$p_1$ 恒为 $h$，$p_0$ 恒为零。在首尾两段线性接到指定端点。因 $b(0)=0$，缩短首尾段并固定一次，可使
$$
 A(\lambda)=\left(v(\lambda u),\int_0^1
            [b(\lambda p_1(a))-b(\lambda p_0(a))]\,da\right),
                 \qquad A^{(k)}(0)\ne0.                            \tag{8}
$$
这只用固定有限阶连续多项式。可先将 $u,h$ 换成充分接近的光滑紧支窗，仍保留结论。

## 短路径比较

给定第一层实际路径 $U$ 和 $0<s\le1$，将其在 $[0,s]$ 上换成
$$
          U^i_q=U_q+\lambda p_i(q/s),\qquad i=0,1 .
$$
用同一个路径变换重建第二层，
$$
 Z^i_q=U^i_q+\int_0^q
             [m_{Y,R}(Z^i_l)-m_{X,R}(U^i_l)]\,dl .
$$
本节 $p_i$ 已投到 $H_R$。令
$$
           A_{R,s}(\lambda)=
             s^{-1}\mathbf E[\Gamma_R(Z^1_s)-\Gamma_R(Z^0_s)] .
$$
两条输入的终点相同。记 $P_R(U_s)=\mathbf E[\Gamma_R(Z_s)\mid U_s]$，可从两项中减去同一个 $P_R(U_s+\lambda u)$。由于 $U_q=qX_R+W_q$，保持 $X_R$ 不动而平移独立 Brown 运动，密度二次范数至多
$\exp(\lambda^2\int_0^1\|\dot p_i\|^2 da/(2s))$。分段线性时只需对各段独立增量作正态密度比，段内桥分布不变。由 Cauchy 不等式
$$
           |A_{R,s}(\lambda)|
                \le 2s^{-1}\exp(C\lambda^2/s)\sqrt{L_R(s)} .       \tag{9}
$$
输入路径的平移只用于比较，不假设移位后 (1) 的创新仍是 Brown 运动。

下面证明
$$
 \begin{split}
     &\sup_{R,\ 0<s\le1,\ |\lambda|\le1}
                          |A_{R,s}^{(k+1)}(\lambda)|<\infty,\\
     & A_{R,s}^{(k)}(0)\longrightarrow A^{(k)}(0)
                            \qquad (R\to\infty,\ s\downarrow0).
 \end{split}                                                       \tag{10}
$$
第二行是两参数共同极限。它允许时间随格距任意变小。

### 一致微分界

由[任意实场下的截断二点上界](coupled-order.md#同律时的连续性)，$C_{\ell,R}$ 的矩阵核在零和零场二点之间。零场核按物理坐标有上盖 $C|x-y|^{-2\gamma}$，$\gamma<3/4$，由[单层输入](../../output/grid-sum.md#单层前提)及格胞定标得到。故
$$
        \|C_{\ell,R}(a)\|_{\mathrm{HS}}\le C_0
                  \qquad(a\in H_R) .                              \tag{11}
$$
沿任意实方向再积分二次导数界，得到任意实场下中心化线性磁窗的次高斯界，尺度为 $C\|h\|$。所以 $m_{\ell,R}$ 的任意固定正阶导数、$\Gamma_R$ 的任意固定阶导数在实轴上有一致多线性算子范数界。确实它们与测试的配对是磁窗及至多一枚有界读数的联合累积量，各磁窗可先中心化，再按矩与累积量的有限和估计。特别 $v_R=\nabla\Gamma_R$ 也有这些界。

对 $U^i_q,Z^i_q$ 作 $\lambda$ 的正阶微分。$U^i$ 只有一阶非零。$Z^i$ 每次最高阶微分在积分中只乘 $C_{Y,R}$，其余由低阶微分和上述一致界控制。归纳和 Gronwall 不等式给每固定正阶的一致界。由于 $U^1_s=U^0_s$，
$$
  B_{R,s}(\lambda)=\frac{Z^1_s-Z^0_s}{s}
    =\int_0^1\!\!\big[
       m_{Y,R}(Z^1_{sa})-m_{Y,R}(Z^0_{sa})
       -m_{X,R}(U^1_{sa})+m_{X,R}(U^0_{sa})\big]\,da
$$
连同各阶导数均有逐样本一致界。零阶用两路径相减及 Lipschitz 界，$|\lambda|\le1$。写成
$$
 A_{R,s}(\lambda)=\int_0^1\mathbf E\left(
       v_R(Z^0_s+t(Z^1_s-Z^0_s)), B_{R,s}(\lambda)
                                        \right)\,dt                 \tag{12}
$$
就得 (10) 第一行，同一证明给每个固定阶。

### 退到确定的实场

对任意固定有界范数的 $a\in H_R$，以及 $0\le q\le s$，有
$$
 \begin{split}
  \mathbf E\|m_{X,R}(U_q+a)-m_{X,R}(a)\|&\le C\sqrt{s},\\
  \mathbf E\|m_{Y,R}(Z_q+a)-m_{Y,R}(a)\|
        +\mathbf E\|v_R(Z_q+a)-v_R(a)\|&\le C\sqrt{s}.
 \end{split}                                                       \tag{13}
$$
证明只在各自边际作。先换到以 $a$ 为确定外场的先验，报告仍为同精度独立噪声。以后者的创新为驱动，后验均值 $m$ 的鞅微分系数是 $C$，读数后验均值 $\Gamma_R$ 的系数是 $v_R$，均按实场 $a+$ 报告求值。这由自旋平方和确定及有限表的后验公式得到。由 Itô 等距及 (11)，$m$ 的二次均值位移为 $O(\sqrt s)$。

为核实向量 $v_R$ 的估计，记当前后验下 $\widetilde Y=Y_R-m$、$\widetilde G=G_R-\Gamma_R$。对 $v_R=\mathbf E_{\rm post}(G_R Y_R)-\Gamma_R m$ 用乘积公式，
$$
      dv_R=J\,dI'-C v_R\,dq,\qquad
      J=\mathbf E_{\rm post}[\widetilde G\,\widetilde Y\otimes
                                                      \widetilde Y] ,
$$
$I'$ 是这次报告的创新。由 $|\widetilde G|\le2$ 有 $-2C\le J\le2C$ 为二次型序。于是 $\|J\|_{\mathrm{HS}}\le2\|C\|_{\mathrm{HS}}$，可在 $C$ 的支撑上写 $J=C^{1/2}K C^{1/2}$，$\|K\|\le2$，再用 Schatten 不等式。漂移一致有界，故同样有二次均值位移 $O(\sqrt s)$。换回原先验时，原联合律相对倾斜联合律的密度为 $M_{\ell,R}(a)e^{-(a,\ell_R)}$，二次范数由 $M_{\ell,R}(a)M_{\ell,R}(-a)$ 的平方根控制。由零场次高斯界即得 (13)。

从两条 $Z$ 方程相减和一致 Lipschitz 界，逐样本有
$$
           \|Z^i_q-Z_q-\lambda p_i(q/s)\|\le C s\qquad(q\le s).
$$
将此式与 (13) 用于 (12)，对 $|\lambda|\le1$ 得
$$
 A_{R,s}(\lambda)=\left(v_R(\lambda u),\int_0^1
       [b_R(\lambda p_1(a))-b_R(\lambda p_0(a))]\,da\right)+O(\sqrt s),
                \qquad b_R=m_{Y,R}-m_{X,R}.                       \tag{14}
$$
这里保留了两路径共同的未平移随机场，未使用白噪声的空间二次范数趋零。

### 收敛及微分

对每个固定实场 $a\in H$，格上使用其正交投影。则 $m_{\ell,R}(a)\to m_\ell(a)$ 及 $v_R(a)\to v(a)$ 在 $H$ 中强收敛。先与任一固定测试配对，由 (2)、磁窗收敛及次高斯界得到弱收敛。一般 $H$ 测试可先用光滑窗逼近，任意固定阶均值误差由相应 $H$ 误差控制。为证强收敛，两个向量都形如
$$
                 z_R=\mathbf E_\ell[\ell_R A_R],\qquad
                                   \|A_R\|_2\le C_a .
$$
这里 $A_R$ 可取正归一指数密度，或该密度乘 $G_R-\Gamma_R(a)$。记格胞外延零的零场协方差算子为 $K_R$。由离对角二点收敛和 (11) 前的可积平方上盖，$K_R$ 在 Hilbert–Schmidt 范数中趋向紧算子 $K$。若 $P$ 为有限秩正交投影，则
$$
             \|(1-P)z_R\|^2\le C_a^2\|(1-P)K_R(1-P)\|_{\rm op} .
$$
取 $K$ 的前若干谱方向，尾部一致小，得强收敛。故 (14) 对每个 $\lambda$ 在联合极限下趋向 (8)。各固定阶一致界允许以固定步长差分逼近零点的 $k$ 阶导数，误差为步长的常数倍。先取联合极限再送步长到零，证得 (10)。

## 从路径差到严格幂

取 $s$ 充分小使 $k\sqrt{s}\le1$。对 $A_{R,s}$ 在零处取步长为 $\sqrt{s}$ 的 $k$ 阶向前差分，不除以步长。由 (8)、(10)，当 $R$ 充分大、$s$ 充分小时，差分的绝对值至少为 $c s^{k/2}$。确实 Taylor 主项为 $s^{k/2}A_{R,s}^{(k)}(0)$，余项为 $O(s^{(k+1)/2})$。另一方面在 (9) 的各项 $\lambda=i\sqrt s$，密度费用至多 $e^{C k^2}$，故
$$
                  c s^{k/2}\le C_k s^{-1}\sqrt{L_R(s)} .
$$
于是 $L_R(s)\ge c' s^{k+2}$，其中 $k+2\le n+m+4$。若 $v(0)$ 几乎处处非零则 $k+2\le n+3$。这证明了 (3)。使用固定长度的路径平移再按其概率支付费用只会给出指数小的下盖，取差分使路径位移与报告的噪声尺度相同。

## 同律时及共同事件

最后核实 (4) 中同律的方向。若两场同律，[同律时的连续性](coupled-order.md#同律时的连续性)给出每个固定 $T$ 下
$$
                    \mathbf E\|Z_T-U_T\|^2\longrightarrow0 .
$$
此处只用该稿 (14)–(15) 及其后的同律估计。在 (1) 中第一层报告的格胞归一及噪声规范与该处一致，投影测试和格胞取样的差由二点界控制。用 $(f,Z_T/T)$、$(f,U_T/T)$ 估计两个真实终端读数，误差在二次均值中均为 $\|f_R\|/\sqrt T$，$f_R$ 为格胞投影。先送 $R\to\infty$，再送 $T\to\infty$，得到 $\mathbf E|Y_R(f)-X_R(f)|^2\to0$。对极限无原子阈值，分箱差遂在二次均值趋零，以第一层分箱作预测即证 $D_R\to0$。结合 (3) 及 $L_R(s)\le D_R$ 得 (4)。

若有 (1) 的末端联合弱极限使两边在 $D$ 内有同一非平凡事件，记它的指示为 $F(X)=G(Y)$。取两列 $[0,1]$ 值有界连续光滑窗柱函数在各自二次均值下逼近。沿联合弱收敛子列作对角选取，使对应格表上的 $F_R,G_R$ 满足
$$
               \mathbf E|F_R(X_R)-G_R(Y_R)|^2\to0
$$
且 (2) 成立。具体地，在每个固定逼近层次上先要求上述差的二次矩及与前若干个测试的配对逼近相应极限。可取可数稠密光滑窗的有理频率字符，最后用单层二点界、边际紧性和有限维特征函数唯一性得到 (2)。于是 $D_R\to0$，若两场异律，与 (3) 矛盾。

同一论证给出更强的格点表述。两场异律时，若任意一列 $|G_R|\le1$ 满足 $D_R\to0$，则对所有固定有界连续磁窗柱读数 $\Phi$，
$$
              \operatorname{Cov}(G_R,\Phi(Y_R))\to0 .
$$
否则取 $(G_R,Y_R)$ 的联合弱极限，令 $G$ 为第一坐标给定第二坐标的条件均值，就有 (2) 且 $G$ 非恒定。因而可能被准确传递的微观标签必须在全部固定磁窗上失去可检测的均值偏差。

这里的结论限于有界区域上 (1) 的同精度共同创新。它不把任意联合场的一个共同事件认作全律相同，也未把[全格变时钟的正关联](simultaneous.md)直接提升为可恢复性。还须在实际两核之间证明某个留有磁偏差的标签可由第一层恢复，或证明固定短时的一次双桥误差消失。
