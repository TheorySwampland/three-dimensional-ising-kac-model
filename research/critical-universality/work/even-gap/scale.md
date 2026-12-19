# 固定格盒的统一去热与无序占据的原格下盖

## 结论

在 [occupancy.md](occupancy.md#结论) 的未倾斜联合律 $\pi$ 上，每端保留两枚标记簇的各一枚局部块的无序站集 $U,V$，分别模去本端立方群。抽站用原参考带足迹的均匀分布，局部块在本带整个诱导实开图中取得。写
$$
 \rho_2=\sup_{\|F\|_{L^2(\pi_U)},\|G\|_{L^2(\pi_V)}\le1}
                   |\operatorname{Cov}_\pi(F(U),G(V))|.
$$
以 $p(s)=P(1,s)$ 表异域双臂率，取充分大的固定格盒半径 $m$，固定偶整数 $l_0\gg m$。令
$$
  u_s=\mathcal S(m,s),\quad
  \mathcal L_s=\{8^j l_0:j\ge0,\ 8^j l_0\le s\},\quad
  \Lambda(s)^2=\sum_{l\in\mathcal L_s}
                        (l/s)^3P(l,s)u_l^2 .
$$
这里 $\mathcal S$ 是题设单份自旋律二次单位球上的扣热范数。使用 [ordinary.md](ordinary.md#固定盒的列)、[reach.md](reach.md#结果)、[orthogonal.md](orthogonal.md#结果) 的固定盒与格网估计及其中所列最近邻输入，对充分大的 $r,R/r$ 有
$$
    \boxed{\qquad
       c\frac{u_R^2}{\Lambda(r)\Lambda(R)}
              \le k\rho_2\le C\mathcal S(r,R).
          \qquad}                                                  \tag{1}
$$
常数可依赖模型输入、固定格盒与分隔几何。未假定前两层有纯幂振幅或第二层单重。下盖仅用固定有限张读数表，每端读数只依赖本端尺度与模型。上盖由 [occupancy.md (1)](occupancy.md#结论) 及 Cauchy 不等式即得。

记 $a=E_2,\ b=(3+e)/2$。在 $a>b$ 时下盖简化为
$$
          k\rho_2\ge c\frac{(rR)^{3/2} u_R^2}{\sqrt{p(r)p(R)}}.
                                                                    \tag{2}
$$
在 $a=b$ 时，设 $H(s)=s^3 u_s^2/p(s)$，则 (1) 的左端可写成 (2) 的右端再除以
$$
             \sqrt{\sum_{l\in\mathcal L_r}H(l)\,
                         \sum_{l\in\mathcal L_R}H(l)} .
$$
这保留全部原格慢变因子。$a<b$ 时 $\Lambda(s)\asymp u_s$，另有 [capacity.md (1)](capacity.md#结论) 的有界测试无损估计。仍未由这些下盖推出 $a>3$。

## 在所有半径同时去热

取 [ordinary.md (3)](ordinary.md#固定盒的列) 的固定表 $X_i$，其中 $X_0$ 对应常数一，站对先验在 $Q_m$ 的不同无序站对上均匀。$L_t$ 表列在以盒心为心、半径 $t$ 的格球面上的双份条件预测。该表满足
$$
   \|L_t\|\le C p(t),\qquad
   \|L_t e_0\|\ge c p(t),\qquad
   \|\wedge^2 L_t\|\asymp p(t)u_t .                               \tag{3}
$$
其中 $e_i$ 是表的坐标基。中间下盖可将 $X_0$ 与 $100t$ 尺度的外参考平方差配对，见 [forest.md (10) 的分母估计](forest.md#同一组列的中间预测)。其它两式用 [transfer.md (1)、(5)](transfer.md#与原问题的比较) 及所引固定表外幂估计。

对尺度 $M$ 定义
$$
       \alpha_i(M)=\frac{\mathbb E[X_i O_M]}{\mathbb E[X_0 O_M]},
                \qquad O_M=Ih_{0,100M},\qquad
            If=(f(\sigma)-f(\tau))/\sqrt2 .
$$
这里 $h_{0,100M}$ 为以格盒中心为原点的外参考平方。分母与 $p(M)$ 可比，分子模至多 $C p(M)$。对 $t\le M$，预测到格球面后写 $x=L_t(e_i-\alpha_i(M)e_0), y=L_te_0$，$v$ 为 $O_M$ 的预测。由分隔 $\langle x,v\rangle=0$，$|\langle y,v\rangle|\ge c p(M)$，且 $\|v\|_2\le C P(t,M)$。用 $v$ 收缩 $x\wedge y$，得
$$
       \|x\|_2\le C\|x\wedge y\| P(t,M)/p(M)\le C u_t .
$$
最后一步用 (3) 和双臂准乘。比较 $M,M'\ge t$ 得 $|\alpha_i(M)-\alpha_i(M')|\le C u_t/p(t)\to0$，因 $a>e$。从而存在固定的 $\alpha_i$，在所有 $t$ 同时有
$$
     \|L_t(e_i-\alpha_i e_0)\|_2\le C u_t,\qquad
     |\alpha_i(t)-\alpha_i|\le C u_t/p(t).                         \tag{4}
$$
保留 $X_0$，其它列写 $X_i^\circ=X_i-\alpha_i X_0$。该换基及其逆的范数有固定上盖。

## 平方和的归一

两端各取 [ordinary.md (5)](ordinary.md#允许两球心各在一批位置上变化) 允许的一枚小根盒及其立方像。在尺度 $s=r,R$ 时，根边长为 $S=8^J l_0\asymp s$，预留 [reach.md](reach.md#结果) 的分隔领，再作完整的八进分割。把表中每一列在所有叶心等权放置，作 [ordinary.md (6)](ordinary.md#用原记录重抽小盒) 的内部重抽，最后立方平均。所得站集函数为 $F_{s,0},F_{s,i}^\circ$。

在边长 $l$ 的分割盒内，每个后代叶心距放大盒壁至少为 $l$ 的固定正比例。先在叶心周围半径为 $l$ 的小固定比例的球面预测，再用分离密度上盖将二次范数换为给定放大盒壁后的上确界上盖。取边随机数可以先平均，因为小格盒都在放大盒严格内部。故由 (3)–(4)、双臂固定倍率比较和 [transfer.md (1)](transfer.md#单份传递)，热列、去热列在 [orthogonal.md (1)](orthogonal.md#结果) 中的 $D'_l$ 分别至多为 $C p(l), C u_l$。叶层的原始读数有固定上盖，因 $l_0$ 固定可并入常数。

对 $z_l=p(l)$ 或 $u_l$，有
$$
  \sum_{l\in\mathcal L_s}(l/s)^3P(l,s)z_l^2
       \asymp \frac{p(s)}{s^3}\sum_{l\in\mathcal L_s}
                                       \frac{l^3 z_l^2}{p(l)} .
                                                                    \tag{5}
$$
根项被 $l=S$ 吸收，$S$ 换为 $s$ 只改固定常数。对热列，右端和中最后一项控制整个和，因为 $p(s)/p(l)\ge c(l/s)^\gamma$，某个 $\gamma<3$。于是平方和上盖给
$$
     \|F_{s,0}\|_{L^2(\pi)}\le C p(s),\qquad
     \|F_{s,i}^\circ\|_{L^2(\pi)}\le C\Lambda(s),\qquad
     \Lambda(s)\le C p(s).                                         \tag{6}
$$
最后一式只用 $u_l\le C p(l)$。

为核实开头三种化简，把 $p(s)$ 改用与其一致可比的 $w_1(m/10,s)$，$u_s$ 也可改用与之可比的 $w_2(m/10,s)/w_1(m/10,s)$。**只对替换后的量取比值极限。** 确实 [ratio.md (9)](ratio.md#各列和长传递的两阶外幂) 的末端集中及 [transfer.md (3)](transfer.md#单步分块) 给 $w_j(m/10,8s)/w_j(m/10,s)\to8^{-h_j}$，其中 $h_1=e,h_2=e+a$。故 (5) 在 $z_l=u_l$ 时求和项替换后的相邻比趋于 $8^{3+e-2a}$。严格大于一时末项控制，严格小于一时和有常数量级，等于一时保留整和。未对第二层长乘积的最小伸长作比较。

## 两端只各留一列用热尺度

记 $M$ 为两端上述读数的联合矩阵乘 $k$，保留第零列和所有去热列。令 $t\asymp R$ 为 [ordinary.md (5)](ordinary.md#允许两球心各在一批位置上变化) 的局部预测半径。该式的极限配对型下盖是逐对位置一致的，所以换成现在的完整格网平均仍然成立。由该稿 (3)–(5) 的外幂证明及固定换基，
$$
                 \|\wedge^2 M\|\ge c p(R)^2 u_R^2 .
$$
这里先把两端位置平均合到同一张配对型，再取外幂，并未逐个行列式取绝对值。

置 $D_s=\operatorname{diag}(p(s)^{-1},\Lambda(s)^{-1},\ldots,\Lambda(s)^{-1})$。由 (6)，第二外幂 $\wedge^2 D_s$ 的最小伸长至少为 $c/(p(s)\Lambda(s))$，同时 $M_*=D_rMD_R$ 满足 $\|M_*\|\le C k$。所以
$$
   s_2(M_*)\ge
       c\frac{p(R)^2 u_R^2}
          {k p(r)\Lambda(r)p(R)\Lambda(R)}
       \ge c'\frac{u_R^2}{\Lambda(r)\Lambda(R)} .
$$
最后用 $k\asymp p(R)/p(r)$。减去两边际的乘积乘 $k$ 至多扣去秩一，矩阵余项范数至少为 $s_2(M_*)$。表长固定且各归一列的二次范数一致有界，故得到 (1)。
