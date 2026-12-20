# 真实临界斜率的展开与任意局部热荷的导数

考虑 $J_t(z)=\mathbf1_{\{|z|_1=1\}}+t\mathbf1_{\{|z|_1=2\}}$ 在各自临界逆温 $\beta(t)$ 的零场无限自由态。记 $U,V$ 为一步、二步键的局部密度，$p_t(r)$ 为热双臂，$\mathcal L_t$ 为对最近邻键取一的热泛函，
$$
 \lambda_t=\mathcal L_t(V_0)/3,\qquad A_t=V-\lambda_t U,\qquad
      x=t\beta(t),\qquad b(x)=\beta(t).
$$
由[临界切向识别](vertical-speed.md#输入和记号)和[连续性](../finite-rank.md#结论)，$x'(t)=\beta(t)/(1+t\lambda_t)\asymp1$，$b'(x)=-\lambda_t$，故 $x$ 双 Lipschitz。为简化，以下用下标 $x$ 表示此点对应的核。$P_r$ 表给定 $Q_r^c$ 的条件预测，$\rho_x(r)=\|P_r A_{x,0}^\circ\|_\infty$，圆圈表示在当前核居中。

## 结论

**一、实际斜率。** 在[末层展开](terminal-series.md)、[原格窗口](minor-onset.md)和[有限段插入](finite-insertion.md)的研究前件下，设 $c$ 为最近邻处的首次偏离指数，$y=3-d$ 为热增长指数，$c=0$ 时 $y/c=\infty$。对任意非整数 $1<p<y/c$，用末层展开稿的逆温系数 $\beta_j$，有
$$
 \boxed{\quad\beta'(t)=
          \sum_{1\le j<p} j\beta_j t^{j-1}+O_p(t^{p-1})
                 \qquad(t\downarrow0).\quad}                       \tag{1}
$$
此外，只用[可数例外稿](minor-exception.md)的逐核前件，在该文所有非例外中心参数处，**实际斜率**也有任意有限阶 Peano 展开。这里没有对逆温的渐近余项形式求导。

**二、热荷的逐点导数。** 对固定局部偶函数 $F$，记
$$
 B_{x,F}= F-\tfrac13\mathcal L_x(F)U_0 .
$$
用[临界路径格点输入](vertical-speed.md#输入和记号)、[环面比较](../finite.md#环面上的一阶微分)、[热秩一](../finite-rank.md#结论)及可数例外稿的 (1)。则在每个非例外中心点 $x$，有
$$
 \boxed{\quad
 \begin{aligned}
 \frac{d}{dx}E_x F
     &=\sum_{z\in\mathbb Z^3}\operatorname{Cov}_x(F,A_{x,z}),\\
 \frac{d}{dx}\mathcal L_x(F)
     &=\sum_{z\in\mathbb Z^3}\mathcal L_x(B_{x,F}^\circ A_{x,z}^\circ).
 \end{aligned}
 \quad}                                                            \tag{2}
$$
两和均绝对收敛，特别
$$
              b''(x)=-\tfrac13\sum_z
                        \mathcal L_x(A_{x,0}^\circ A_{x,z}^\circ).   \tag{3}
$$
在最近邻处采用原格窗口的输入，若 $c<\omega$，(2) 成立，$\omega>0$ 是秩一余项指数，可取小于一。只求 (3) 时，$2c<y$ 已够。不要求该点某个固定参数邻域内一致满足[平方和 (32)](../mixed-arm.md#同一平方和控制临界曲率和两倍扰动尺度)。

**三、区间版本。** 取充分大固定二幂 $B$，在固定参数段 $I$ 定义
$$
     M_j=\int_I B^{3j}\sqrt{S_{B^j}(x)}\,dx ,
$$
$S_R=C_{VV}-C_{UV}^2/C_{UU}$ 为[两种短键](bond-minor.md)的原格协方差余量，按 $t$ 积分也等价。若 $\sum_{j\ge j_0} B^{-\omega j}M_j<\infty$，则 (2) 的两个函数在 $I$ 上绝对连续，(2) 几乎处处成立，右侧先逐项取绝对值再求和仍可积。特别是 $b'$ 绝对连续。这里只用单层格点及[单镜 (2)](single-plane.md)输入，不用逐核共形极限。

## 在真实参数上估末层温度差

先证 (1)。令 $J=\lfloor p\rfloor$，$\widehat b(t)=\beta(0)+\sum_{1\le j\le J}\beta_j t^j$。取
$$
   \max(c,y/(J+1))<z<a<y/p,\qquad
   p a<y_-<y<y_+,\qquad y_- -z-(y_+-y)>a(p-1).
$$
可先定 $z,a$，再令 $y_\pm$ 充分接近 $y$，并使 $B^{y_-}$ 处于最高特征值以下的谱隙。网格为 $r_i=r_0 B^i$，$n=\lfloor\log_B(1/t)/a\rfloor$。用[末层展开 (6)](terminal-series.md#延长热补偿到热指数以下)的 $F_{j,i}$，令 $T$ 为观测变换，$P_i,Q_i$ 为当前与最近邻轨道，
$$
         H_i=Q_i+\sum_{j=1}^J t^j F_{j,i},\qquad D_i=\partial_t H_i .
$$
沿 $0\le i\le n$，$P_i-Q_i$ 一致趋零，任意发散步的磁场趋于最近邻场，由[首次偏离 (2)、(9)](onset-scale.md)并取 $c$ 与 $a$ 之间的中间指数即可。按 $t B^{zi}$ 的共同复小圆盘估余项，有
$$
 \|D_i\|\le C B^{zi},\qquad
 \|T(H_i)-H_{i+1}\|\le C(tB^{zi})^{J+1},\qquad
 \|DT(H_i)D_i-D_{i+1}\|\le Ct^J B^{(J+1)zi}.
$$
后两式取 $i<n$。因 $(J+1)z>y_-$，[两端估计 (8)](onset-scale.md#把有限阶展开用于未知的真实温度)用于 $P_i-H_i$，末差只需有界，得
$$
 |\beta(t)-\widehat b(t)|\le C B^{-y_- n},\qquad
        \|P_i-H_i\|\le C B^{y_-(i-n)}.
$$
初值误差为 $O(t^{J+1})+O(t|\beta-\widehat b|)$，递推强迫的带权范数至多 $C B^{-y_-n}(tB^{zn})^{J+1}$，线性小误差可吸收。

在真实点 $(\beta(t),t)$ 沿 $(\widehat b'(t),1)$ 微分条件，得 $G_i$。由解析性、上述三条余项界，$G_i-D_i$ 的初值为 $O(t^J+B^{-y_-n})$，其经 $DT(P_i)$ 正传后的额外强迫为
$$
 O\big(t^J B^{(J+1)zi}+B^{y_-(i-n)+zi}\big)
        =O\big(B^{y_-(i-n)+zn}\big).
$$
初值也满足右式在 $i=0$ 的界。取等价范数使晚步 $\|DT(P_i)\|\le B^{y_+}$，正传几何求和，得 $\max_{i\le n}\|G_i\|\le C B^{(y_+-y_-+z)n}$。对应的原格方向为
$$
              W=\widehat b'(t)(U+tV)+\beta(t)V .
$$
用[有限段插入 (1)](finite-insertion.md)及热泛函与条件平均相容，得
$$
 3(1+t\lambda_t)|\widehat b'(t)-\beta'(t)|
    =|\mathcal L_t(W_0)|\le
          C(1+n)B^{(y_+-y_-+z)n}/(r_n^3 p_t(r_n)).
$$
此式中热泛函和双臂仍用原参数 $t$ 标记。由[原格窗口 (1)](minor-onset.md)、单镜 (2) 和预测单调性，$0\le s\le t,\ 1\le l\le r_n$ 上有 $\rho_s(l)\le C_\epsilon l^{-3+c+\epsilon}$，可先在 $c$ 与 $a$ 之间取一指数吸收固定倍率。故周期边长 $r_n$ 时两远能量协方差的对数导数至多 $C_\epsilon r_n^{c+\epsilon}$，见[环面微分 (12)–(13)](../finite.md#环面上的一阶微分)用实际切向代替逐档上盖。沿段积分后 $p_t(r_n)\asymp p_0(r_n)=r_n^{-d+o(1)}$，其中最近邻指数用[热倍率 (27)](../unique.md#适用前件)。代入上式及选定指数即得 (1)。

在非例外中心 $x_0$，直接用[可数例外稿 (10) 后](minor-exception.md#只要各层的路径积分还小)的末层方向。任意 $a,\tau>0$，$|x-x_0|\le C_0 r_n^{-a}$ 时，所构造的形式多项式 $b^{(J)}(x-x_0)$ 满足
$$
      |b'(x)-(b^{(J)})'(x-x_0)|
                       \le C r_n^{-3+\tau}/p_x(r_n).
$$
给定 $k$，取 $J\ge k+1$，取 $a,\tau$ 充分小，由 $p_x(r_n)\gtrsim r_n^{-d_*}$、$d_*<2$ 使 $3-\tau-d_*>ka$。再取 $r_n\asymp |x-x_0|^{-1/a}$，得 $b'$ 的 $k$ 阶展开。$t=x/b(x)$ 的反演及 $\beta'=b'(x)x'(t)$ 只需有限阶代数，因 $x'(t)$ 有正常数上下界，且 $x'(t)=\beta(t)/(1-t b'(x))$。

## 任意局部热荷的消热微分

以下一律用 $x$ 坐标。设 $F$ 固定，$B_{x,F}$ 的外预测上盖为
$$
       \rho_{x,F}(r)=\|P_r B_{x,F}^\circ\|_\infty
               \le C_F p_x(r)r^{-\omega}.                          \tag{4}
$$
这由[热秩一 (2)](../finite-rank.md#结论)对两个读数相减得到。若 $F=V_0$ 则保留实际值 $\rho_{x,F}=\rho_x$。由分隔盒 DLR 及热泛函界，
$$
 \begin{aligned}
 |\operatorname{Cov}_x(F,A_{x,z})|
       &\le C_F p_x(r)\rho_x(\eta r),\\
 |\mathcal L_x(B_{x,F}^\circ A_{x,z}^\circ)|
       &\le C_F\rho_{x,F}(\eta r)\rho_x(\eta r)/p_x(r),
                       \qquad |z|\asymp r .                        \tag{5}
 \end{aligned}
$$
$\eta>0$ 取充分小固定数，小尺度读数用常数上盖。

取周期边长 $L$，用 $E_{x,L}$ 表其期望，$H$ 为距原点 $\lfloor c_* L\rfloor$ 的一条最近邻能量，取 $c_*$ 固定充分小。记
$$
 D_L=\operatorname{Cov}_{x,L}(U_0,H)\asymp p_x(L)^2,\qquad
       a_L(F)=\operatorname{Cov}_{x,L}(F,H)/D_L .
$$
同一 DLR 投影给
$$
 |E_{x,L}F-E_xF|\le C_F p_x(L),\qquad
 |a_L(F)-\mathcal L_x(F)/3|
             \le C_F\rho_{x,F}(\eta L)/p_x(L)=:\delta_{F,L}.       \tag{6}
$$
中心化改在环面进行只付二倍。精确微分得
$$
 \begin{aligned}
 \partial_x E_{x,L}F
   &=\sum_z \operatorname{Cov}_{x,L}(F,A_{x,z}),\\
 \partial_x a_L(F)
   &=D_L^{-1}\sum_z E_{x,L}\left[
                 (F-a_L(F)U_0)^\circ A_{x,z}^\circ H^\circ\right].
 \end{aligned}                                                     \tag{7}
$$
此处与[原曲率证明 (37)](../mixed-arm.md#曲率)的区别是，首端可为任意局部函数，且只需要控制逐渐缩短的参数段。

第一式用 (5) 的相同上盖，按环面距离。第二式把首项换为 $B_{x,F}$。在 $z$ 距原点 $r\ll L$ 时，先将这两个近标预测至各自分离小盒外，乘积减去周期盒均值后再向外预测至 $L$ 级，付 $C p_x(L)/p_x(r)$，远端单付 $C p_x(L)$。该档除以 $D_L$ 后的绝对和至多
$$
              C_F r^3\rho_{x,F}(\eta r)\rho_x(\eta r)/p_x(r).     \tag{8}
$$
在 $z$ 近 $H$ 时近两标为 $A,H$，同样合并，首端另付 $\rho_{x,F}(\eta L)$，故每项至多 $C_F\delta_{F,L}\rho_x(\eta r)$。三标互离时分别预测，给后式的 $r\asymp L$ 版本。首端替换误差的局部读数是 $U$ 乘以至多 $\delta_{F,L}$ 的系数，两类近端及三标互离均给同一上盖。因此除 (8) 外的全部误差至多
$$
                    C_F\delta_{F,L}\sum_{r\le L} r^3\rho_x(\eta r). \tag{9}
$$
这里及以下的尺度和只取二幂。

沿 $L\to\infty,\ x\to x_0$，第一式每个固定项直接收敛。第二式首端换成 $B_{x,F}$ 后，对每个固定 $z$，应用 (6) 中配对商论证到二标乘积。此时乘积支撑有界，减去热投影后用 (4)。周期盒与无限格的中心化常数之差趋零，且所有固定支撑函数构成有限维空间，故除以 $D_L$ 后的极限为
$$
                  \mathcal L_{x_0}(B_{x_0,F}^\circ A_{x_0,z}^\circ)/3 .
$$
此处也用了固定支撑热泛函的连续性。

对非例外中心取 $c=0$，对最近邻中心沿用首次偏离指数。任意 $a>c$，在 $|x-x_0|\le C_0 L^{-a}$ 上有
$$
     \rho_x(r)\le C_\epsilon r^{-3+c+\epsilon}
                    \qquad(1\le r\le L).                          \tag{10}
$$
前者用可数例外稿，后者用 (1) 的证明。取 $c<a<\omega<1$。则第一式各壳由 $C_\epsilon r^{c-e+\epsilon}$ 控制，其中 $p_x(r)\lesssim r^{-e},\ e>1$。第二式 (8) 上界为 $C_{F,\epsilon} r^{c-\omega+\epsilon}$，(9) 至多 $C_{F,\epsilon}L^{c-\omega+\epsilon}$。所以 (7) 两式在这些缩小段内一致趋于相应的基点级数，后一式带因子 $1/3$。给定小 $h$，取 $L=\lfloor |h|^{-1/a}\rfloor$，把 (7) 从 $x_0$ 积到 $x_0+h$，由 (6) 两端误差皆为 $o(|h|)$，即证 (2)。这一过程未将逐点极限与无限体积微分直接交换。

若 $F=V_0$ 且 $2c<y$，另取 $c<a<y-c$。此时在上述段内由两能量对数导数估计，对每个 $r\le L$ 都有 $p_x(r)\asymp p_0(r)=r^{-d+o(1)}$，只须把环面边长逐个取为 $r$。于是用实际 $\rho_x$，(8) 至多 $C_\epsilon r^{2c-y+\epsilon}$，(9) 至多 $C_\epsilon L^{2c-y+\epsilon}$，(6) 的第二误差至多 $C_\epsilon L^{c-y+\epsilon}=o(|h|)$。同样得到 (3)。

## 绝对连续版本

以 $d_j(x)=B^{3j}\rho_x(B^j)$ 表体积加权预测。由[单镜稿 (2)](single-plane.md)，充分晚时
$$
       d_j(x)\le \tfrac12 d_{j-1}(x)+C B^{3j}\sqrt{S_{B^j}(x)} .
$$
故第三项前提给 $\sum_j B^{-\omega j}\int_I d_j(x)\,dx<\infty$。取稍早一档上盖各个二幂档，便有
$$
       \sum_r \int_I r^{3-\omega}\rho_x(\eta r)\,dx<\infty .
$$
这同时支配 (5) 的两份绝对壳和与环面的 (8)。由 (4)，(9) 的 $L^1(I)$ 范数至多是上式各项乘 $(r/L)^\omega\mathbf1_{r\le L}$ 后的和，故趋零。因而 (7) 的两导数在 $L^1(I)$ 收敛，(6) 的两个函数一致收敛。对每个固定子段积分便给绝对连续性与 (2)，并由 $F=V_0$ 得 $b'$ 的结论。这里可以有 $M_j$ 随 $j$ 增长，因而不能单由此断言磁场同律。
