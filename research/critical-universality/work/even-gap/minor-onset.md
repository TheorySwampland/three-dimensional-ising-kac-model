# 三项协方差的临界窗口与精确偏离指数

取 $J_t=\mathbf1_{\{|z|_1=1\}}+t\mathbf1_{\{|z|_1=2\}}$，$0\le t\le1$，各取精确临界逆温 $\beta_t$ 的零场自由态。记
$$
 U_x=\tfrac12\sum_{|z|_1=1}\sigma_x\sigma_{x+z},\quad
 V_x=\tfrac12\sum_{|z|_1=2}\sigma_x\sigma_{x+z},\quad
 C_{FH}=\operatorname{Cov}_t(F_0,H_{Re_1}),\quad
 S_R(t)=C_{VV}-C_{UV}^2/C_{UU}.
$$
只取充分大的偶数 $R$，故 $S_R\ge0$，见[站镜 (4)](single-plane.md#偶距离上的单调性)。

## 结论

令 $c$ 为[首次偏离指数 (1)–(5)](onset-scale.md)，只用最近邻处的 Taylor 系数定义，$0\le c\le\max(0,3-E_2)$。采用该文同图、冷热侧和磁场读出前件，[有限段插入 (1)](finite-insertion.md)的输入，以及下界所用的[空边阈值 (2)](half-onset.md)、[单镜比较 (2)](single-plane.md)和[竖边速度 (7)–(8)](vertical-speed.md#积分与窗口)的输入。

**原格上界。** 每个 $a>c$、$\epsilon>0$ 有
$$
    \boxed{\quad\sup_{0\le t\le R^{-a}} S_R(t)
                \le C_{a,\epsilon} R^{-6+2c+\epsilon}.\quad}       \tag{1}
$$
常数还依赖共同图表和格点输入。特别当 $c=0$ 时，在每个多项式缩小的窗口内同时有 $S_R\le R^{-6+o(1)}$。

**由三项协方差取回 $c$。** 置
$$
 H_R(u)=u R^6\int_0^u S_R(t)\,dt,\qquad
 u_R=\inf\left(\{0<u\le1:H_R(u)\ge1\}\cup\{1\}\right).
$$
则
$$
   \boxed{\quad \lim_{R\to\infty}\frac{\log(1/u_R)}{\log R}=c .\quad} \tag{2}
$$
更精确地，对每个 $a>0$，
$$
 \begin{aligned}
    a>c&\quad\Longrightarrow\quad H_R(R^{-a})\le R^{-2(a-c)+o(1)},\\
    a<c&\quad\Longrightarrow\quad H_R(R^{-a})\ge R^{c-a-o(1)} .
 \end{aligned}                                                     \tag{3}
$$
要排除全部有限阶的严格相关偏离，只须对趋零的一列 $a>0$ 验证 $\liminf_R H_R(R^{-a})<\infty$。无能量恰为三时就推出充分小的固定正二步核整段同律。允许能量三时只由 $c=0$ 得到任意多项式窗口，仍需排除更慢的偏离。

三式均可在[有限盒选温](bond-minor.md#只用有限盒的三项协方差)后用 $[S_R^{\rm box}]_+$，因为余项误差 $O(R^{-7})$ 在 $H_R(u)$ 中至多贡献 $O(R^{-1}u^2)$。

## 在真实临界点消去末层的一行

写 $r_i=r_0 B^i$。选 $n$ 使 $r_n\le R/8<B r_n$。只要有一枚方向在第零至 $n$ 层均受控，且其 $V$ 系数不小，就可用[有限段插入](finite-insertion.md)控制 $S_R$。方向不必是临界曲线的导数，因为
$$
       u^2 S_R(t)\le C_{FF},\qquad F=u V+v U                       \tag{4}
$$
是配平方恒等式。下面让方向依赖末层。

取 $c<z_0<z<a$ 使 $2(z_0-c)<\epsilon$。按[首次偏离展开 (6)–(9)](onset-scale.md#把有限阶展开用于未知的真实温度)，选已算出的阶数 $J$ 使 $(J+1)z_0>y_2=\max(0,3-E_2)$，取
$$
 y_2<y<\min(y_{\rm th},(J+1)z_0),\qquad
 y_{\rm th}=3-d,\quad \mu=B^y ,
$$
$d$ 为热能量。若 $y_2=0$ 可取 $J=0$。记 $b(t)=b^{(J)}(t)$ 为多项式温度，$q(b,t)$ 为耦合 $bJ_t$ 的初始定标条件。记 $\mathscr T$ 为共同定标变换，$P_i=\mathscr T^i q(\beta_t,t)$，$Q_i=\mathscr T^i q(\beta_0,0)$。本节 $P_i$ 是轨道点。写
$$
 m=\left\lfloor\frac{\log_B(1/t)}z\right\rfloor,\qquad
 Z_i=Q_i+\sum_{k=1}^J t^k F_{k,i},
$$
$F_{k,i}$ 为 $\mathscr T^i q(b(t),t)$ 的第 $k$ 阶系数。$t=0$ 按 $m=\infty$ 理解。由 $t\le R^{-a}$ 得 $m-n\to\infty$，已有估计为
$$
 |\beta_t-b(t)|\le C\mu^{-m},\quad
 \|P_i-Z_i\|\le C\mu^{i-m},\quad
 \|Z_i-Q_i\|\le C t B^{z_0 i}\quad (i\le n).                      \tag{5}
$$
故所有发散晚步的条件趋于参考驻点。实际场趋于最近邻场由首次偏离稿 (2) 用 $1/a<1/c$ 得到，特别是有限段插入的收敛前提成立。

令 $D_i=\partial_t Z_i$。各个 $F_{k,i}$ 的范数至多 $C B^{kz_0i}$，且变换在共同小球解析，故
$$
 \|D_i\|\le C B^{z_0 i},\qquad
 \|D_{i+1}-D\mathscr T(Z_i)D_i\|
                 \le C t^J B^{(J+1)z_0 i}.                        \tag{6}
$$
第二条在 $i<n$ 使用。确实在变量 $t B^{z_0 i}$ 的固定小圆盘上，$\mathscr T(Z_i)-Z_{i+1}$ 有共同上界且前 $J$ 阶系数全消失，对解析余项求导即得 (6)。没有对 (5) 的不等式求导。

取实数 $\xi$，在点 $(\beta_t,t)$ 把初始条件沿 $(b'(t)+\xi,1)$ 微分，所得向量为 $G_0$，再用 $G_{i+1}=D\mathscr T(P_i)G_i$。这是在真实临界点计算的导数。写
$$
 Y_i=G_i-D_i,\qquad A_i=D\mathscr T(Q_i),\qquad u_0=\partial_b q(\beta_0,0).
$$
由解析性和 (5)–(6)，
$$
 \begin{aligned}
  Y_0&=\xi u_0+O(t|\xi|+t^J+\mu^{-m}),\\
  Y_{i+1}&=(A_i+o(1))Y_i+f_i,\\
  \|f_i\|&\le C\big(t^J B^{(J+1)z_0 i}+\mu^{i-m} B^{z_0 i}\big).
 \end{aligned}                                                     \tag{7}
$$
$J=0$ 时约定 $t^0=1$。算子误差在 $i\le n$ 一致趋零。第一行是把固定初层导数从 $b(t)$ 换到 $\beta_t$ 后再扣去截断导数。最后一行的第二项只用 $P_i-Z_i$，若改用 $P_i-Q_i$ 就可能损失高阶消去。

用驻点左热向量 $\ell$，要求 $\ell Y_n=0$。这行对 $\xi$ 的系数不为零。事实上[两端估计 (8)](onset-scale.md#把有限阶展开用于未知的真实温度)给
$$
 \sup_{i\le n}\mu^{-i}\|Y_i\|+|\xi|
 \le C\left(t^J+\mu^{-m}+\mu^{-n}|\ell Y_n|
                         +\sup_{i<n}\mu^{-i}\|f_i\|\right).          \tag{8}
$$
初值的 $O(t|\xi|)$ 与算子小误差均已吸收。若末层系数为零，把同一估计用于两解之差，初值与强迫中的非齐次误差全部消失，会得两种 $\xi$ 相等。因此可且只可选一枚 $\xi$ 消去该行。

由 $y<(J+1)z_0$、$m\ge n$ 和 $tB^{z_0 n}\le1$，(8) 此时给
$$
 |\xi|+\sup_{i\le n}\mu^{-i}\|Y_i\|\le C\mu^{-n} B^{z_0 n}.
$$
故 $\max_{i\le n}\|G_i\|\le C B^{z_0 n}$。对应于 (4) 的方向为
$$
              v=b'(t)+\xi,\qquad u=\beta_t+t v .
$$
即使 $J=0$ 且 $y<z_0$，仍有 $|v|\le C B^{z_0 n}$，故 $t v\to0$、$u\to\beta_0>0$。有限段插入 (1) 对 $F$ 齐次，得到
$$
    \|\mathbb E_t[F^\circ\mid Q_{r_n}^c]\|_\infty
           \le C(1+n)r_n^{-3} B^{z_0 n}.
$$
两端盒分离，在共同外部条件下独立。把最后一式平方再用 (4)，即证 (1)。

## 每个大半径的反向估计

(3) 第一行直接由 (1) 积分。设 $c>0$，固定 $0<a<c$，任取小的 $\delta>0$ 及
$$
        c<a'<(1+\delta)c,\qquad w=R^{-a'},\quad
                       L=\lfloor R^{1+\delta}\rfloor .
$$
在半径 $L$ 上，由[空边阈值 (2)](half-onset.md)有
$$
           \liminf_{R\to\infty}\sup_{0\le t\le w}
                       \big(P_L(0,t)-1/2\big)>0 .                 \tag{9}
$$
只须在 $a'/(1+\delta)$ 与 $c$ 之间取固定指数。反向使用[竖边速度 (7)–(8)](vertical-speed.md#积分与窗口)，先取固定大 $M$ 使周期边界误差小于 (9) 平方根下界的四分之一。令 $B$ 也满足[单镜 (2)](single-plane.md)的要求，记 $r=B^l$，
$$
      E(r,w)=r^3\int_0^w\sqrt{S_r(t)}\,dt.
$$
对某个 $C_M$ 和 $b>0$，每个充分大的 $R$ 都有一枚
$$
               r\le C_M L,\qquad E(r,w)\ge b .                    \tag{10}
$$
确实，速度估计给 (9) 中上确界的平方根至多为
$$
  C(L^{-2\alpha}+M^{-e})+
      C_M\left(w+\max_{B^l\le C_M L}\int_0^w d_l(t)\,dt\right),
$$
其中 $d_l$ 为单镜文的体积加权切向预测，有限初段按常数处理。近端几何权可和，远端只有依赖 $M$ 的有限档。由单镜 (2) 用收缩率 $1/2$ 迭代，最大值至多 $Cw+C\max E(B^l,w)$，后一个最大只在充分大的档上取。这就给出 (10)。

(10) 的 $r$ 必须大于 $R$。否则 $w\le r^{-a'}$，在 $r\to\infty$ 的子列上由 (1) 得 $E(r,w)\le C r^{c-a'+\epsilon/2}\to0$，只须 $\epsilon<2(a'-c)$。在有界子列上积分也趋零。用[偶距离单调性](single-plane.md#偶距离上的单调性)退回指定距离，得
$$
 R^3\int_0^w\sqrt{S_R(t)}\,dt\ge b(R/r)^3\ge b' R^{-3\delta}.
$$
因为 $w<R^{-a}$，Cauchy 不等式给
$$
          R^6\int_0^{R^{-a}} S_R(t)\,dt
              \ge (b')^2 R^{a'-6\delta}.
$$
令 $\delta\downarrow0$ 即证 (3) 第二行。固定 $R$ 时 $H_R$ 非减，比较 $a$ 在 $c$ 上下两侧的结果就给 (2)。$c=0$ 时只需要第一行及 $u_R\le1$。

因此，若 $c>0$，任意固定小区间的六次加权积分都至少按 $R^{c-o(1)}$ 发散。这条反面结论不要求在 $t=0$ 单点的一阶方向能检出偏离。若 $c=0$，上界 (1) 也没有给出固定宽度窗口中的积分上界。
