# 沿整数幂单点取样判定二步核整段强稳定

令 $J_t(z)=\mathbf1_{|z|_1=1}+t\mathbf1_{|z|_1=2}$，各取精确临界点的零场无限自由态。在同一模型中令
$$
 U_x=\tfrac12\sum_{|v|_1=1}\sigma_x\sigma_{x+v},\qquad
 V_x=\tfrac12\sum_{|v|_1=2}\sigma_x\sigma_{x+v},\qquad
 C_{FH}=\operatorname{Cov}_t(F_0,H_{Re_1}),\qquad
 S_R(t)=C_{VV}-C_{UV}^2/C_{UU}.
$$
取 $L$ 为发散的偶整数。**每个 $L$ 只用一枚变体核 $t=L^{-2}$**，对固定的正整数 $j$ 置
$$
     b_j(L)=L^{3j}\sqrt{S_{L^j}(L^{-2})},\qquad
     z_j=\liminf_{L\to\infty}\frac{\log b_j(L)}{\log L}.
$$
约定 $\log 0=-\infty$。$S_R$ 非负由站镜正性。极限顺序始终是先固定 $j$。

## 判据与三种可能

采用[首次偏离 (1)–(12)](onset-scale.md)、[温度余项 (4)–(6)](terminal-series.md)、[真实轨道与强稳定叶 (1)–(6)](departure.md)和[单距导数 (1)–(2)](minor-derivative.md)列明的同一图表及研究稿前件。特别是观测变换、球面读出及插入展开的输入强于最近邻极限存在。下面不设第二能量下界，不排除能量三或磁对不可见态。

**定理。** 充分小的固定二步正扰动在精确临界点整段命中最近邻强稳定叶，当且仅当
$$
            \boxed{\qquad
               \text{所有 }j\ge1\text{ 有 }z_j\le0,
                  \qquad \liminf_{j\to\infty} z_j=-\infty .\qquad}          \tag{1}
$$
等价的单行写法是
$$
       \boxed{\quad \exists\delta>0,\quad
         \forall j\ge1,\quad
         \liminf_{L\to\infty,\ L\ {\rm even}}
                 L^{(6+\delta)j} S_{L^j}(L^{-2})=0 .\quad}          \tag{2}
$$
不同 $j$ 的小值子列不必相同。判据成立就有一个 $a_*>0$，对每个固定 $0\le t\le a_*$，归一磁场在共同坐标下一致趋于最近邻全律，全部 Schwartz 混合矩收敛，临界逆温在零点实解析延拓。这里的充要性针对强稳定，不对任意慢的同律收敛主张必要性。

更精确地，$c$ 为首次偏离指数，$D(t)$ 为[解析偏差](departure.md#结论)，有以下三种互斥结果。

1. $c>0$ 时，至少一个 $z_j>0$。可取 $j=\lceil 2/c\rceil-1$。故只要每个固定 $j$ 都有 $z_j\le0$，便排除全部多项式偏离。
2. $c=0$，$D$ 的首个非零阶为 $k$ 时，所有 $z_j\le0$，且对每个充分大的固定 $j$，
   $$
                      b_j(L)=L^{-2(k-1)+o(1)}.                     \tag{3}
   $$
   此种情形需要有能量恰为三。特别是 $k>1$ 时单用 $b_j(L)\to0$ 未必能认出强稳定。
3. $D$ 恒零时，有 $\delta_0>0$ 使每个 $z_j\le-\delta_0 j$。

上述结果也允许把 $S_R$ 换为[有限盒选温](bond-minor.md#只用有限盒的三项协方差)的余量正部。$b_j$ 的误差 $O(L^{-j/2})$ 不改变第 1 项的正增长、第 2 项充分大 $j$ 的指数和第 3 项存在严格斜率的结论。

下面证明这些断言。重点在第 1 项。若只用很稀的参数取样，可能恰好在偏离之后才测量。这里利用所有增长率小于二，使整数层中必有一个在首次偏离以前、又能看见增长的位置。

## 有限阶展开如何变成单个参数的导数

在更一般的 $t=R^{-a}$ 上先取 $a>c$。选 $n$ 使 $r_n=r_0B^n\le R/8<B r_n$。记
$$
 y=3-d,\quad y_2=\max(0,3-E_2)<y,\quad
 Y_i(b,t)=T^i q(bJ_t),\quad Q_i=Y_i(\beta_0,0),\quad
 P_i=Y_i(\beta_t,t).
$$
$d>1$ 是热能量，$\beta_t=\beta_c(J_t)$。由首次偏离稿的 (2)、(9)，直到 $n$ 的发散晚步均趋于参考场和参考驻点。故可以用单距导数定理。以下 $\ell$ 为驻点左热行，热线为 $\mathbb R e$，$\ell e=1$。

在 $c>0$ 时，令 $J$ 为严格小于 $y/c$ 的最大整数。温度余项稿给
$$
 b(t)=\beta_0+\sum_{h=1}^{J}\beta_h t^h,\qquad
                |\beta_t-b(t)|\le C_p t^p\quad(J<p<y/c).
$$
在 $c=0$ 时可任取 $J$，取 $J<p<J+1$。写
$$
 F_{h,i}=[t^h]Y_i(b(t),t),\qquad
 Z_i=Q_i+\sum_{h=1}^{J}t^h F_{h,i},\qquad
 A_i=\partial_t Z_i .
$$
取 $\epsilon>0$ 足够小，$z=c+\epsilon<a$。温度余项稿 (6) 给 $\|F_{h,i}\|\le C_\epsilon B^{hzi}$。由截断迭代的共同解析性，
$$
 \begin{split}
  \|Z_{i+1}-T(Z_i)\|&\le C t^{J+1}B^{(J+1)zi},\\
  \|A_{i+1}-DT(Z_i)A_i\|&\le C t^J B^{(J+1)zi},\qquad
  \|A_i\|\le C B^{zi}.
 \end{split}                                                       \tag{4}
$$
这是在变量 $tB^{zi}$ 的共同小圆盘内使用 Taylor 余项。定义
$$
     G_i=(\partial_t+b'(t)\partial_b)Y_i(\beta_t,t),
$$
偏导先做再代入，$b'(t)$ 只微分多项式。固定初层有 $\|P_0-Z_0\|\le C t^p,\ \|G_0-A_0\|\le C t^J$，因为 $p\le J+1$。对足够晚的步，$DT$ 的范数可在等价范数下取为至多 $B^{y+\epsilon}$，固定前缀只需常数。用 (4) 正传，得
$$
 \begin{split}
 \|P_i-Z_i\|&\le C(1+i)
     \big(t^p B^{(y+\epsilon)i}+t^{J+1} B^{(J+1)zi}\big),\\
 \|G_n-A_n\|&\le C(1+n)^2
   \big(t^J B^{\max(y+\epsilon,(J+1)z)n}
                +t^p B^{(y+\epsilon+z)n}\big).                      \tag{5}
 \end{split}
$$
确实第二次正传多出 $C\|P_i-Z_i\|B^{zi}$，其中 $t^{J+1} B^{(J+2)zi}$ 可用 $t^J B^{(J+1)zi}$ 上盖，因为 $tB^{zi}\le1$。没有微分临界温度的余项。

以下用到一个两侧估计，令 $H_n=\partial_bY_n(\beta_t,t)$，则
$$
 \begin{split}
    R^3\sqrt{S_R(t)}&\le C(\|G_n\|+\theta^n),\\
    R^3\sqrt{S_R(t)}+\theta^n
       &\ge C^{-1}\operatorname{dist}(G_n,\mathbb R H_n).
 \end{split}                                                       \tag{6}
$$
上式用 $F=b'(t)U+(\beta_t+t b'(t))V$，其系数有界且第二项系数趋于 $\beta_0>0$。以此 $F$ 用[单距导数 (1)](minor-derivative.md)控制单盒预测，再用两个分离盒的条件独立及配平方
$(\beta_t+t b'(t))^2 S_R\le C_{FF}$ 即得。下式因为 $\partial_t P_n$ 与 $G_n$ 仅差 $H_n$ 的倍数，直接用该文 (2)。

$\mathbb R H_n$ 趋于热线。由[温度导数 (1)](terminal-series.md)在基点任一充分晚的固定步可进入窄热锥，邻近参数由有限步连续性仍在锥内。往后系数趋于驻点微分，热根严格领先，锥内其余分量相对热分量至多按某固定比率收缩再加趋零项。故上述直线收敛不需要求 $\beta_t'$ 的速度。

## 正增长时的精确斜率

设 $c>0$，$k$ 为第一个达到 $\alpha_k/k=c$ 的阶，$\alpha_h$ 如[首次偏离 (4)](onset-scale.md)并按上节延长。则 $kc\le y_2<y<2$，$k\le J$。对 $a>c$ 定义
$$
        m(a)=\max_{1\le h\le J}\{\alpha_h-(h-1)a\}\ge0 .
$$
有
$$
 \boxed{\quad
       \lim_{R\to\infty}\frac{\log(1+R^3\sqrt{S_R(R^{-a})})}{\log R}
             =m(a).\quad}                                          \tag{7}
$$
$R$ 始终沿偶数。先看 (5) 的第二行。让 $\epsilon\downarrow0,\ p\uparrow y/c$，两项相对 $R$ 的增长指数上界分别趋于
$$
        c-J(a-c),\qquad c-(y/c)(a-c).
$$
第一项用 $(J+1)c\ge y$。两者都严格小于 $c-(k-1)(a-c)\le m(a)$。因此可以固定参数使误差为 $O(R^{m(a)-\eta})$，某个 $\eta>0$。又 $\|A_n\|\le R^{m(a)+o(1)}$，这给上界并处理了 $m(a)=0$。

设 $m(a)>0$。每个取到最大值的 $h$ 必定是严格新纪录。若 $i<h$ 且 $\alpha_i/i\ge\alpha_h/h$，则
$$
     (\alpha_i-(i-1)a)-(\alpha_h-(h-1)a)
             \ge(h-i)(a-\alpha_h/h)>0,
$$
矛盾。所以这些项都在原来的停止阶以内，$\alpha_h\le y_2$。由[首次偏离 (3)–(5)](onset-scale.md)得到
$$
  \|F_{h,n}\|=R^{\alpha_h+o(1)},\qquad
  \operatorname{dist}\left(F_{h,n}/\|F_{h,n}\|,\mathcal E_{\alpha_h}\right)\to0,
                                                                    \tag{8}
$$
其中 $\mathcal E_b$ 是驻点增长指数恰为 $b$ 的谱空间。补充第二句的细节。递推强迫的指数严格小于 $\alpha_h$，除以 $\|F_{h,i}\|$ 后趋零。原文的锥论证在紧靠 $\alpha_h$ 的下侧切开，已排除较慢块。再按严格快于 $\alpha_h$ 的块 $x$ 和其余 $w$ 切开。若快块非空，取适配范数使它的最小伸长率 $\lambda$ 严格大于余块上界 $\mu>B^{\alpha_h}$。对任意固定小 $\delta>0$，迟到的 $\|x_i\|\ge\delta\|w_i\|$ 会一直保持，且快块每步至少放大 $(\mu+\lambda)/2$。这是因为误差为 $o(\|F_{h,i}\|)$，在锥内即 $o_\delta(\|x_i\|)$。与第一句矛盾。让 $\delta$ 任意小即得 (8)。

两个不同最大阶 $h,l$ 满足 $\alpha_l-\alpha_h=(l-h)a\ne0$。于是它们的谱空间和热线成直和，允许各空间内部有重数。将 $A_n$ 除以最大项的范数，非最大阶都趋零。若到 $\mathbb R H_n$ 的距离也在这个单位下趋零，取子列使各最大项都收敛，由 (8) 和有限维性可行。至少一个极限项范数为一，它们的和却在热线内，矛盾。由此
$$
          \operatorname{dist}(A_n,\mathbb R H_n)
                      =R^{m(a)+o(1)} .
$$
结合 (5)、(6) 证明 (7)。

现在取 $j=\lceil 2/c\rceil-1$。由 $kc<2$ 得 $j\ge k$，且 $a=2/j>c$。由于 $jc\ge2-c$，
$$
           j m(a)\ge jc-(k-1)(2-jc)\ge2-kc>0 .
$$
代入 $R=L^j$，得到 $z_j=j m(a)>0$，甚至无需选子列。这里整数取样的间距只用到热能量严格大于一。

还有一个不需要积分的恢复公式，
$$
 c=\sup_{a\in\mathbb Q_{>0}}\min\left\{a,\
     \liminf_{R\to\infty}\frac{\log(1+R^3\sqrt{S_R(R^{-a})})}{\log R}\right\}.
                                                                    \tag{9}
$$
$a\le c$ 时第一项已经给出上界。$a>c$ 时用 $c-(k-1)(a-c)\le m(a)\le c$ 并让 $a\downarrow c$。若 $c=0$，由[窗口上界 (1)](minor-onset.md)可直接得到 (9) 和所有 $z_j\le0$。

## 检出边际首项

以下设 $c=0$。若解析偏差不恒零，记 $D(t)=t^k v+O(t^{k+1})$，$v\ne0$。由[真实温度与消热温度之差 (2)](departure.md)和温度余项稿 (5)，$b(t)$ 与 $\widehat\beta(t)$ 到第 $k$ 阶相同，取 $J\ge k$。

采用[固定网格精确消去](minimum.md#在固定网格先作精确消去)的有限维线性提升 $\mathcal Z$，满足 $[\mathcal Z(v)]=v$。将其隐函数用于 $\widehat\beta(t)J_t$，得到解析的叶上初值
$$
          q\big(\widehat\beta(t)J_t+\mathcal Z(-t^k v+O(t^{k+1}))\big).
$$
由[移动强稳定叶](../literature.md#移动参考轨道的图)的解析图构造，该初值的第 $i$ 次像与 $Q_i$ 之差在共同复小圆盘内为 $O(\rho_0^i)$，某个 $0<\rho_0<1$。这里用的是在指数加权轨道空间内解图方程。由 Cauchy 界，逐项比较未修正与修正初值的像得
$$
 \begin{aligned}
     F_{h,i}&=O_h(\rho_0^i) &&(1\le h<k),\\
     F_{k,i}&=W_i+O_k(\rho_0^i),&
     W_i&=D T^i(Q_0)Dq_{\beta_0J_0}\mathcal Z(v).
 \end{aligned}                                                     \tag{10}
$$
初值之差到第 $k$ 阶只贡献一次微分。由[每胞插入 (6)–(9)](positive-existence.md#每胞一次变分的精确列)，对任意 $\delta>0$，
$$
           r_i^3\|v\|\le C_\delta r_i^{3+\delta}\|W_i\|.
$$
结合 (10) 和 $\alpha_k=0$ 得 $\|W_i\|=r_i^{o(1)}$。其单位方向趋于增长指数零的块。事实上，按非收缩和收缩两块分解，取适配范数使前块最小伸长率大于后块范数，后者严格小于一。若充分晚后始终由收缩块控制，则该块自身指数衰减，违反上述下界。一旦非收缩块较大，其锥保持，收缩块比例趋零。严格增长块再用 (8) 的上侧锥论证排除。这也证明边际块必须存在。

固定充分大的 $j$，令 $a=2/j$，使
$$
           (k-1)a<\min\{-\log_B\rho_0,-\log_B\theta\}.
$$
取 $J\ge k$ 充分大使 $(J-k+1)a>y$，再取 $J<p<J+1$。此时 (5) 第二行在 $\epsilon\downarrow0$ 时的指数上界为 $y-Ja<-(k-1)a$。选足够小的正 $\epsilon$ 固定。$A_n$ 中低于 $k$ 阶的各项由 (10) 严格更小，高于 $k$ 阶的各项由 $\alpha_h=0$ 也严格更小。第 $k$ 项的方向渐近在边际块，故
$$
       \|A_n\|\asymp\operatorname{dist}(A_n,\mathbb R H_n)
                       =R^{-(k-1)a+o(1)} .
$$
用 (5)、(6) 即得 (3)。

最后，若 $D$ 恒零，则由真实轨道稿 $\beta_t=\widehat\beta(t)$，小区间的临界初值解析地落在强稳定叶上。缩小区间，由同一个加权 Cauchy 界有 $\|\partial_t P_n\|\le C\rho_0^n$。单距导数 (2) 给 $b_j(L)\le C L^{-\delta_0 j}$，$\delta_0>0$。反之，整段命中必由消热隐函数唯一性使 $D$ 恒零。于是三种情形穷尽，后者推出 (1)、(2)，而前两种分别由某个正 $z_j$ 或最终恒定的有限 $z_j$ 排除 (1)、(2)。磁场结论沿用真实轨道稿的读出。以上没有判定实际 $J_t$ 属于哪一种。
