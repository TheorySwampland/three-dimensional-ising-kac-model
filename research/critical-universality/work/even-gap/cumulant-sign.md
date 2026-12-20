# 两种自旋差的四阶累积量符号

设 $J_t(z)=\mathbf1_{|z|_1=1}+t\mathbf1_{|z|_1=2}$，$0\le t\le1$，取各自精确临界点的零外场无限体积自由态。写 $D_m=\{v:|v|_1=m\}$，$m=1,2$，$z=Re_1$，$R$ 是充分大偶数。取
$$
 X_v=\sigma_0-\sigma_v,\quad Y_w=\sigma_z-\sigma_{z+w},\qquad
 K_{mn}=\tfrac1{16}\sum_{v\in D_m,w\in D_n}
                      \kappa_4(X_v,X_v,Y_w,Y_w).
$$
$\kappa_4(X,X,Y,Y)=E[X^2Y^2]-E[X^2]E[Y^2]-2E[XY]^2$。矩阵 $K$ 对称，$K_{11}>0$。记
$$
        T_R=K_{22}-K_{12}^2/K_{11},\qquad
        S_R=C_{VV}-C_{UV}^2/C_{UU},\qquad
        g_R^2=G_t(0,z),
$$
其中 $U,V,C$ 是[两种短键和三项协方差](bond-minor.md)。

**结论。** 在下文列明的单层输入下，有与 $t,R$ 无关的正常数 $c,C$ 使
$$
   \boxed{\qquad c R^{-4}g_R^4\le S_R-T_R\le C R^{-4}g_R^4 .\qquad}  \tag{1}
$$
所以可直接检验一个符号。固定 $0<a\le1$，只要每个充分大的二幂 $R$ 满足
$$
         \boxed{\qquad
                   \int_0^a \frac{\det K(t,R)}{K_{11}(t,R)}\,dt\le0 ,
                \qquad}                                             \tag{2}
$$
就有 $\int_0^a S_R(t)\,dt\le C R^{-6-(4\alpha-2)}$，其中 $\alpha>1/2$。故在[单镜定理](single-plane.md)所用的其余输入下，整个 $[0,a]$ 归一临界磁场同趋最近邻全律，全部 Schwartz 混合矩收敛。逐个 $t$ 有 $\det K\le0$ 当然也够。**未证明 (2)，也未从全律相同反推 (2)。**

在无速率积分判据和存在某个正幂的积分判据中，$\sqrt{S_R}$ 可双向换成 $\sqrt{[T_R]_+}$。具体对任意可测区间 $I_R\subset[0,1]$，
$$
   0\le R^3\int_{I_R}(\sqrt{S_R}-\sqrt{[T_R]_+})\,dt
                  \le C |I_R| R^{1-2\alpha}.                         \tag{3}
$$
特别适用于[局部判据 (1)–(2)](minor-local.md)中的固定小区间及 $[0,1/\log R]$，换算时正指数可减小。单侧符号要求较强。逐点 $T_R\le0$ 给 $S_R=O(R^{-4}g_R^4)$，反之若 $S_R=o(R^{-4}g_R^4)$ 则 $T_R<0$。在有纯幂 $g_R\asymp R^{-\Delta}$ 的核上，对应的平方根衰减尺度为 $R^{-2-2\Delta}$。

## Wick 项的主矩阵

用[磁差分 (33)](../plane-record.md#高阶差分与整面反射)至三阶及严格滑动幂。对任意固定 $1\le l\le3$ 的单位步混合差分，$|D^lG(x)|\le C_l |x|^{-l}g_{|x|}^2$。用[热臂、秩一及临界切向的单层输入](vertical-speed.md#输入和记号)，特别是 $C_{UU}\asymp p_t(R)^2$，$p_t(R)\gtrsim R^{-d}$，$d<2$，及 $\lambda_t=\mathcal L_t(V)/3$。此处只计算临界态上的矩，没有向核参数微分。

由 $\sigma_0\sigma_v=1-X_v^2/2$，
$$
       C=K+W,\qquad
       W_{mn}=\tfrac18\sum_{v\in D_m,w\in D_n} E[X_vY_w]^2 .
$$
令 $H_{ij}=\nabla_i\nabla_j G(z)$，$\nabla_i G(x)=G(x+e_i)-G(x)$。将
$E[X_vY_w]=G(z)-G(z+w)-G(z-v)+G(z+w-v)$
沿两条至多两步的坐标路望远镜，两次差分的评价点距 $z$ 至多固定格数，三差分估计给
$$
            E[X_vY_w]=-v^\top H w+O(R^{-3}g_R^2).
$$
由于 $\sum_{v\in D_m} vv^\top=2a_m I$，$a_1=1,a_2=8$，得到
$$
             W=\tfrac12\|H\|_{\rm F}^2
                     \begin{pmatrix}1&8\\8&64\end{pmatrix}
                       +O(R^{-5}g_R^4).                              \tag{4}
$$
$\|\cdot\|_{\rm F}$ 为 Frobenius 范数。

轴向有 $\|H\|_{\rm F}\asymp R^{-2}g_R^2$。为证下界，写 $h_n=G(2ne_1)$。过坐标站镜时严格两侧之间只有垂直二步键，逐条展开 $1+\tanh(\beta_c(J_t)t)\sigma_x\sigma_{\theta x}$ 给反射正性。用站镜一侧距镜面 $n-1,n+1$ 的两枚自旋作反射 Cauchy，得 $h_n^2\le h_{n-1}h_{n+1}$。取固定大整数 $L$，使严格滑动幂给 $h_{Ln}\le h_n/2$。因相邻比非减，$(h_{n+1}/h_n)^{(L-1)n}\le1/2$。故
$$
        h_{n-1}-2h_n+h_{n+1}\ge
              (h_n-h_{n+1})^2/h_{n+1}\ge c h_n/n^2 .
$$
令 $R=2n$，左边等于 $4H_{11}+O(R^{-3}g_R^2)$，证得下界。

## 为何热比例严格小于八

由[热系数谱表示 (16) 和 (17) 前的低频界](../finite-rank.md#热系数的条件负定性)，设 $\Lambda(k)=\sum_i(1-\cos k_i)$，有立方不变概率测度 $\rho_t$ 使
$$
      \mathcal L_t(\sigma_0\sigma_v)
          =3\int\frac{1-\cos(k\cdot v)}{\Lambda(k)}\,d\rho_t(k),
      \qquad \rho_t(|k|_2\le1/r)\le C r^{-1-\omega}
$$
对某个 $\omega>0$ 一致成立。写 $s_i=1-\cos k_i$。轴向与面对角项相加给
$$
   \sum_{v\in D_2}(1-\cos(k\cdot v))
         =16\Lambda-4\left(\sum_i s_i^2+\sum_{i<j}s_i s_j\right).
$$
因而
$$
       8-\lambda_t
         =2\int\frac{\sum_i s_i^2+\sum_{i<j}s_i s_j}{\Lambda}
                       \,d\rho_t\ge \int\Lambda\,d\rho_t\ge c>0.       \tag{5}
$$
末步只需取固定大 $r$ 使至少一半质量在半径 $1/r$ 以外。

## 两次消元的误差

令 $\mu=C_{UV}/C_{UU}$。把 $U^\circ,(V-\lambda_t U)^\circ$ 分别预测到两端半径 $R/4$ 的盒外。由热秩一及两个盒中的条件独立，$|C_{UV}-\lambda_t C_{UU}|\le C p_t(R)^2 R^{-\omega'}$，某个 $\omega'>0$。因此 $8-\mu\ge c/2$，$\mu$ 一致有界。由 (4) 及 $C_{UU}\gtrsim R^{-2d}$，有 $K_{11}\asymp C_{UU}>0$。

记 $b=(-\mu,1)^\top$，$e=(1,0)^\top$。改第二个基向量为 $b$ 不改变两张矩阵对第一元的 Schur 补。因 $e^\top Cb=0$，
$$
                S_R-T_R=b^\top Wb+\frac{(e^\top Wb)^2}{K_{11}} .
$$
由 (4)–(5)，首项为 $\tfrac12\|H\|_{\rm F}^2(8-\mu)^2+O(R^{-5}g_R^4)$，第二项是 $o(R^{-4}g_R^4)$，故 (1) 成立。偶距的原格反射正性亦给 $S_R\ge0$。于是 $0\le S_R-[T_R]_+\le C R^{-4}g_R^4$，得 (3)。若有 (2)，对 (1) 积分，应用 Cauchy 即有 $R^3\int_0^a\sqrt{S_R}\le C R^{1-2\alpha}$。此时即使 $T_R$ 在某些参数处为正也无妨。

也可在[有限盒选温](bond-minor.md#只用有限盒的三项协方差)的两盒上计算 (2)，非对角元取两种次序的平均。每个四阶累积量及矩阵元的绝对误差为 $O(R^{-7})$。因首元远大于此误差，交叉元与首元之比有界，$T_R$ 的误差同阶。由 $\gamma<3/4$，$R^{-7}=o(R^{-4}g_R^4)$，不影响上述充分性。
