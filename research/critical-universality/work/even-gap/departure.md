# 用纯核的解析偏差控制真实临界轨道

令 $N,P_2$ 分别为无向最近邻、全部二步键积之和，$J_t=N+tP_2$，$t\ge0$。记 $\beta_t$ 为其精确临界逆温，$b_c=\beta_0$。这里先研究**没有附加势的核**。所用输入为[真实临界窗口 (27)–(29)](../unique.md#临界曲线和次大增长率)及其磁场读出、[局部观测变换与移动强稳定叶](../literature.md#移动参考轨道的图)、[插入列 (7)](positive-existence.md#每胞一次变分的精确列)，要求如这些稿件所述适配在同一张尾图。凡涉及这些研究输入的结论均以它们为前件。

## 结论

以 $\mathscr T$ 表解析观测变换，$B$ 为倍率，$q(K)$ 为足够晚的固定初始网格上势 $K$ 的定标条件，$Q_i=\mathscr T^i q(b_cN)$。取通过 $Q_0$ 的解析强稳定叶的局部定义方程 $G$。其值域由插入列恒等式规范到去真空、偶立方、截止三的原格商 $\mathcal Q$，使
$$
   G(q(b_cN))=0,\qquad
   D(G\circ q)_{b_cN}P=[P]
$$
对任意固定的全平移局部偶立方势 $P$ 成立，按每站计。记 $T$ 为最低热泛函，取每条最近邻边为一，故 $T[N]=3$。定义实解析函数
$$
 T G(q(\widehat\beta(t)J_t))=0,\qquad \widehat\beta(0)=b_c,\qquad
 D(t)=G(q(\widehat\beta(t)J_t)),\qquad e(t)=\|D(t)\| .           \tag{1}
$$
存在性由温度横截和隐函数定理给出。它们只用最近邻出发的局部图，不需要知道 $\beta_t$。

设 $d,E_2$ 是最近邻非真空偶立方扇区计重的首、次能量，$y_{\rm th}=3-d$，$y_2=\max(3-E_2,0)<y_{\rm th}$。取任意 $y_2<y<y_{\rm th}$。存在 $\rho>0,\ 0<\theta<1$ 及常数 $c,C>0$，使充分小的 $t$ 满足
$$
 \begin{split}
 |\beta_t-\widehat\beta(t)|
   &\le C e(t)(t+e(t)^\rho),\\
 \|P_i-Q_i\| &\le C(t\theta^i+ e(t) B^{yi}),
 \qquad P_i=\mathscr T^i q(\beta_t J_t),
 \qquad e(t)B^{yi}\le c.                                      \tag{2}
 \end{split}
$$
后一式包括各步有定义。于是有以下二择。

* 若 $D$ 恒零，则对所有充分小的固定 $t$，$\widehat\beta(t)=\beta_t$，纯核就有入口要求的磁场全律和全部混合矩。
* 否则有有限 $n\ge1$ 与 $0\ne v\in\ker T$，$D(t)=t^n v+O(t^{n+1})$。真实温度与 (1) 之差为 $O(t^{n+\rho'})$，某个 $\rho'>0$。在**各自精确临界点**，只须 $t_R\to0,\ t_R^n R^y\to0$ 即有
$$
    X_{J_{t_R},1/R}\Rightarrow X_{\rm nn}\quad\text{于 }\mathcal S',
 \qquad
    \frac{\|M_{J_{t_R},1/R}(p)\|_2}{\|M_{N,1/R}(p)\|_2}\longrightarrow1          \tag{3}
$$
及全部混合矩收敛。此时不在强稳定叶不能排除最终同律。

一般的一阶窗口相当于只用 $e(t)\le Ct$。例如若
$$
                [P_2]=\tfrac13 T[P_2]\,[N],                       \tag{4}
$$
则可用 $t_R^2 R^y\to0$。这只检验一枚二体形状的线性等式。它允许其它观测量看到额外低能列。本文没有假设或证明 (4) 对实际二步核成立。

## 从一枚相邻的叶上点出发

沿用[真实临界窗口 (27)](../unique.md#适用前件)的协向量 $l_i$、倍率 $\Lambda_i$ 及导数 $L_{i,j}$，$\Lambda_0=1$。特别 $\Lambda_{i+1}/\Lambda_i$ 有上界，对任意固定 $B^y<\lambda_-<B^{y_{\rm th}}$ 有 $\Lambda_j/\Lambda_i\ge c_-\lambda_-^{j-i}$。实际温度导数满足 $l_0 Dq_{b_cN}N\ne0$。有
$$
                  l_0=c_0 T DG(Q_0),\qquad c_0\ne0 .             \tag{5}
$$
说明这一识别。$l_0$ 在叶切空间上为零，由沿叶指数收缩和 (27) 得到。另取任意固定局部势的插入导数 $z=Dq_{b_cN}P$，若 $l_0 z=0$，则 $\|L_{0,i}z\|\le C\vartheta^i\Lambda_i\|z\|$，$\vartheta<1$。用[插入恒等式 (6)–(9)](positive-existence.md#每胞一次变分的精确列)，格胞边长 $r_i=r_0B^i$，有
$$
 r_i^3 |T[P]|\le C_\epsilon r_i^{d+\epsilon}\|L_{0,i}z\|.
$$
由 $\Lambda_i=B^{(3-d+o(1))i}$，取小 $\epsilon$ 即得 $T[P]=0$。插入张满整个值域，再用 $N$ 定比例，得 (5)。

写 $\delta=\beta_t-\widehat\beta(t)$，$a=e(t)+|\delta|$。临界温度的 Lipschitz 比较给 $a=O(t)$。在 $P_0$ 附近以固定补空间投到 $G=0$，得 $Z_0$，$Z_i=\mathscr T^i Z_0$。满秩、解析性和沿叶收缩给
$$
 \|P_0-Z_0\|\le C a,\qquad
 \|Z_i-Q_i\|\le C t\theta^i,\qquad
 l_0(P_0-Z_0)=3c_0\delta+O(ta).                                \tag{6}
$$
末式用 (5) 将 $DG(Q_0)(P_0-Z_0)$ 换成 $G(P_0)$，误差为 $O(ta)$，再按 (1) 在 $\widehat\beta(t)$ 展开。这里不需要 $Z_i$ 自身有对应的临界格点模型。

## 终点热匹配容许一个衰减项

取 $\mu=B^y$，在驻点热方向及其余补空间分别写坐标 $x,w$，$x$ 用驻点左热向量 $\ell$ 读出。取等价范数使补块范数小于 $\mu_0$，其中 $1\le B^{y_2}<\mu_0<\mu$。充分迟开始，在充分小的共同邻域，若
$$
      Y_{i+1}=A_iY_i+f_i,\qquad
      \|A_i-D\mathscr T(q_*)\|\le\epsilon,\qquad 0\le i<m ,
$$
则
$$
 \sup_{0\le i\le m}\mu^{-i}\|Y_i\|
 \le C\left(\|Y_0\|+\mu^{-m}|\ell Y_m|+
                      \sup_{i<m}\mu^{-i}\|f_i\|\right).            \tag{7}
$$
确实用常矩阵迭代，$w$ 从左端正传，$x$ 从右端反传。按 $\mu^i$ 除后两个几何比分别为 $\mu_0/\mu$ 与 $\mu/B^{y_{\rm th}}$。把变动项归入强迫，连同 $f_i$ 求和后吸收左侧的 $C\epsilon$ 倍。这也适用于沿线段平均的导数。

以 $m$ 为 $\|P_i-Q_i\|$ 首次达到一枚充分小固定常数 $\epsilon_0$ 的时刻。若有 $t\downarrow0$ 使 $a\mu^m\to0$，则 $m\to\infty$，终差至多 $C\epsilon_0$，所有点仍在共同邻域内。取
$$
   U_i(h)=\mathscr T^i q((b_c+h)N)-Q_i .
$$
由[变温估计 (32)](../unique.md#锥估计与终点匹配)及温度横截，可选 $h$ 使
$$
  \ell U_m(h)=\ell(P_m-Z_m),\qquad
  |h|\Lambda_m\asymp|\ell(P_m-Z_m)|,\qquad
  \|U_i(h)\|\le C |h|\Lambda_i .
$$
右边为零时取零。令 $Y_i=P_i-Z_i-U_i(h)$。在 (7) 取 $A_i$ 为从 $Z_i+U_i(h)$ 到 $P_i$ 的平均导数，强迫恰为
$$
 \mathscr T(Z_i+U_i)-\mathscr T(Z_i)
       -\mathscr T(Q_i+U_i)+\mathscr T(Q_i).
$$
由共同二阶界，其范数至多 $C t\theta^i |h|\Lambda_i$。因 $\lambda_->\mu$，有
$\sup_{i\le m}\mu^{-i}\Lambda_i\le C\mu^{-m}\Lambda_m$。故
$$
    \sum_{i=0}^m\|Y_i\|
       \le C\{\mu^m(a+|h|)+t|h|\Lambda_m\}=o(1).                 \tag{8}
$$
末项利用 $|h|\Lambda_m\le C\epsilon_0$，不要求 $t\mu^m$ 小。这正是引入 $Z$ 的作用。

于是 $\sum_{i\le m}\|P_i-Q_i-U_i(h)\|\to0$，且 $|h|\Lambda_m$ 远离零，否则终差也趋零。这里可以原样应用[实际磁化传递 (33)–(34)](../unique.md#实际磁化在不同轨道间的传递)后的矛盾。为说明所需量词，匹配的是实际临界核和实际变温最近邻。两条轨道的初始势差趋零，累计图差趋零，所以归一整胞奇读数在末步之差趋零，两条磁单位比趋一，且各可比于最近邻 $g_{r_m}$，后一点由 $\sum_i\|U_i\|\le C\epsilon_0$ 得出。抽取共同末图后，临界核的图样混合 (29) 使末图 Gibbs 律唯一。若 $h>0$，变温最近邻正相按 (28) 的整胞磁化除磁单位有正下界，但共同末律翻号对称。若 $h<0$，变温侧由 (28) 的磁化率上界，$M^3$ 个相邻胞的条件预测平均除磁单位后二阶矩至多 $C M^{-3}$。临界侧有相同极限二阶矩，而真实平均与预测平均的归一均方根差至多 $C M^{-3/2}$，与 (29) 的 $\omega(M)M^{-3}$ 下界矛盾。这里先固定大奇整数 $M$ 再取末图极限。由此首次离开必须满足 $a\mu^m\ge c_1>0$。

## 反推实际温度

设 $a>0$，取最大整数 $j$ 使 $a\mu^j\le c_1/2$，则直到 $j$ 都在共同图内。对 $V_i=P_i-Z_i$ 直接用 (7)，强迫为零，末项 $\mu^{-j}|\ell V_j|=O(a)$。故
$$
                  \|V_i\|\le C a\mu^i\qquad(0\le i\le j).
$$
沿 $Q_i$ 线性化有
$$
 \|V_{i+1}-L_{i,i+1}V_i\|
        \le C(t\theta^i+a\mu^i)a\mu^i .
$$
将 $l_i V_i/\Lambda_i$ 望远镜求和，得
$$
 |l_0 V_0|\le C\left(\lambda_-^{-j}
      +ta\sum_{i<j}(\mu/\lambda_-)^i
      +a^2\sum_{i<j}(\mu^2/\lambda_-)^i\right)
 \le C_\rho(ta+a^{1+\rho}),
$$
其中任取 $0<\rho<\min(1,\log_\mu\lambda_- -1)$。代回 (6)，小 $t$ 时吸收 $|\delta|$ 的小倍数，得 $a\le2e(t)$ 及 (2)。若 $a=0$ 则 $P_0$ 已在叶上，结论直接成立。尤其 $e(t)=0$ 不容许 $a>0$。

若 $D$ 恒零，真实轨道在同一强稳定叶，故由[强稳定叶读出](../positive-ray.md#同一强稳定叶的读出)有固定核的结论。否则 (1) 为单变量解析函数，故有文首的有限阶展开。直接求导有 $D'(0)=b_c([P_2]-T[P_2][N]/3)$，给出 (4) 的推论。对变核窗口，在 $R=r_m L'$、$L\le L'<BL$ 时，固定 $L$，(2) 给
$$
               \sum_{i\le m}\|P_i-Q_i\|\le C(t_R+e(t_R)R^y)=o(1).
$$
故[变核窗口](../unique.md#变核窗口)的 (34)、末层唯一性与整胞误差估计逐项适用。磁单位比趋一，整胞替窗在最近邻单位下的余量至多 $C L^{\Delta-1}$，送 $L\to\infty$ 即得 (3)。同处的二点上盖、Wick 矩界和 Schwartz 尾控制给出混合矩收敛。$\square$

**量词。** 若对于一串趋零的正 $t$，能以任意温度趋近 $b_c$ 命中这张强稳定叶，(1) 的隐函数唯一性和解析性就强制整段成立。若只知一串核在各自温度上的最终磁场相同，尚不能作这个推论。
