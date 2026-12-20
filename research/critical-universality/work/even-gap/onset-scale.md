# 纯二步核首次偏离的精确幂及逐阶判别

记 $N,P_2$ 为全部无向最近邻和二步边的自旋积之和，$J_t=N+tP_2$，$K_t=\beta_t J_t$，其中 $\beta_t$ 始终是**未加任何修正的纯核**的精确临界逆温。下文给一个只依赖最近邻的逐阶构造。若它检出一次正增长，就在有限阶停下，给出实际临界轨道首次偏离的精确对数斜率。即使第一次非零偏差只在高能层，低阶和高阶的增长速度也可以不同，必须同时比较阶数和能量。

采用[真实轨道稿](departure.md)所列的同图输入，特别是[真实临界窗口 (27)–(29)、(32)–(34)](../unique.md#临界曲线和次大增长率)以及[驻点处的谱识别](../literature.md#单点变换的非收缩谱)。首次偏离的磁场解释另用[命题 10 后的读出](../literature.md#离开图表一定会被磁场识别)。不假设无回返，也不要求其它低能态对磁对可见。以上沿用研究稿前件，以下为新推导。

## 结论

在固定足够晚的初层 $r_0$ 上，记
$$
 Q_i=\mathscr T^i q(b_cN),\qquad P_i=\mathscr T^i q(K_t),\qquad
 b_c=\beta_0,\quad r_i=r_0 B^i .
$$
这里 $q$ 是定标初始条件，$\mathscr T$ 为观测变换。$Q_i\to q_*$。$A=D\mathscr T(q_*)$ 的最高增长指数是 $y_{\rm th}=3-d>0$，$d$ 为最低非真空偶立方能量。其次取 $y_2=\max(3-E_2,0)<y_{\rm th}$。指数按 $\log_B$ 计。对充分小的固定 $\epsilon_*>0$ 记
$$
       m_*(t)=\inf\{i\ge0:\|P_i-Q_i\|\ge\epsilon_*\},
       \qquad r_\infty=\infty .
$$
取图有充分余量，故在此之前及此步均可计算真实条件。

**定理。** 下述构造给出一个数
$$
    c\in \{0\}\ \cup\
       \left\{\frac{3-\nu}{k}:\ d<\nu<3\text{ 为偶立方能量},
                              \ k\in\mathbb N_{>0}\right\}.
$$
则
$$
 \boxed{\quad
      \lim_{t\downarrow0}\frac{\log r_{m_*(t)}}{\log(1/t)}
            =\frac1c
       \quad}                                                      \tag{1}
$$
其中 $1/0=+\infty$。对于每个 $a<1/c$、$a>0$，若 $R\to\infty,\ t\downarrow0,\ R\le t^{-a}$，则按同一 Schwartz 窗 $p$ 的标准差归一后
$$
     X_{J_t,1/R}\Rightarrow X_{\rm nn}\quad\text{于 }\mathcal S',
     \qquad
     \|M_{J_t,1/R}(p)\|_2/\|M_{N,1/R}(p)\|_2\longrightarrow1          \tag{2}
$$
且所有 Schwartz 混合磁矩收敛。若 $c>0$，在 $R=r_{m_*(t)}$ 这列临界磁场不能有趋于最近邻场的子列。

特别地，若完全没有恰为三的能层，则 $c=0$ 当且仅当**整个充分小的纯二步正核区间命中强稳定叶**，此时每个固定核均有入口要求的全律及混合矩。容许能量三时，$c=0$ 仍给任意多项式窗口，但不单凭它断言固定核同律。$c>0$ 时讨论的是首次偏离，不能借此排除回返。

## 只在最近邻点计算系数

设 $A_i=D\mathscr T(Q_i)$。沿用所引 (27) 的热协向量 $l_i$、倍率 $\Lambda_i$，取 $\Lambda_0=1$，有
$$
   l_{i+1}A_i=(\Lambda_{i+1}/\Lambda_i)l_i,\qquad
   u=Dq_{b_c N}N,\qquad l_0 u\ne0 .
$$
协向量一致有界。对任意 $1<\lambda_-<B^{y_{\rm th}}$，$\Lambda_j/\Lambda_i\ge C_-^{-1}\lambda_-^{j-i}$，且 $\Lambda_i=B^{(y_{\rm th}+o(1))i}$。这些都是最近邻端的性质。

从 $c_0=0$ 开始。若 $y_2=0$，可直接置 $c=0$。否则在已处理到 $j-1$ 且 $jc_{j-1}<y_2$ 时，求
$b^{(j)}(t)=b_c+\sum_{a=1}^j b_a t^a$ 中的 $b_j$。记 $F_{j,i}$ 为
$\mathscr T^i q(b^{(j)}(t)J_t)$ 在零点的 $t^j$ 系数，每次只求**有限步**的 Taylor 系数。链式法则给
$$
 F_{j,0}=v_j+b_j u,\qquad F_{j,i+1}=A_i F_{j,i}+g_{j,i},           \tag{3}
$$
$v_j$ 取 $b_j=0$ 计算，$g_{j,i}$ 只含前面各阶，具体为
$$
  \sum_{a=2}^j\ \frac1{a!}
     \sum_{\substack{k_1+\cdots+k_a=j\\k_l\ge1}}
     D^a\mathscr T(Q_i)[F_{k_1,i},\ldots,F_{k_a,i}].
$$

规定
$$
 b_j=-\frac{l_0 v_j+\sum_{i\ge0} l_{i+1}g_{j,i}/\Lambda_{i+1}}
                 {l_0u},\qquad
 \alpha_j=\limsup_{i\to\infty}\frac{\log_B(1+\|F_{j,i}\|)}{i},
 \qquad c_j=\max(c_{j-1},\alpha_j/j).                              \tag{4}
$$
若 $(j+1)c_j\ge y_2$ 就停下，置 $c=c_j$。若始终没有停下，置 $c=0$。只要出现一次 $c_j>0$，至多再做有限步就停。式 (4) 是数学上的逐阶判别，求某阶是否精确为零仍可能需要无穷尺度资料。

### 为什么新纪录一定来自一个能级

归纳知 $g_{j,i}=O_\delta(B^{(jc_{j-1}+\delta)i})$ 对任意 $\delta>0$ 成立，因各阶导数一致有界，乘积的次数和为 $j$。这证明 (4) 绝对收敛，且
$$
  l_i F_{j,i}=-\Lambda_i\sum_{p\ge i}
                    l_{p+1} g_{j,p}/\Lambda_{p+1}.
$$
其增长上指数至多 $jc_{j-1}$。对 (3) 的全向量作如下论证。写 $\sigma=jc_{j-1}$。若 $\alpha_j>\sigma$，在 $(\sigma,\alpha_j)$ 内任取不等于谱指数的 $b$。按 $A$ 的谱分为快块 $x$ 和余块 $w$，快块指数 $>b$。用等价最大范数，快块最小伸长率 $>B^b$，余块范数 $<B^b$。后一项用谱半径公式，前一项用有限维谱分解。若快块为空，由 (3) 立即有 $\alpha_j\le b$，矛盾。

从任意充分晚的步开始，$A_i$ 与 $A$ 之差可任意小，强迫除以 $B^{bi}$ 趋零。必有任意晚的一步满足
$\|x_i\|\ge\|w_i\|$ 且 $\|x_i\|\ge B^{bi}$。否则只要 $\|F_{j,i}\|\ge B^{bi}$，最大块就在余块，余块下一步至多为 $\lambda\|F_{j,i}\|$，$\lambda<B^b$。若当前小于该门槛，下一步也至多为 $C B^{b(i+1)}$。结合下一步超过门槛时最大块仍为余块，归纳即与 $\alpha_j>b$ 矛盾。

一旦进入该锥，$x_i$ 的伸长率可取为任意严格小于快块最小特征值而大于 $B^b$ 的常数，只须从足够晚开始并取适配范数。锥保持，且 $\|w_i\|/\|x_i\|\to0$，因其下一步上界为严格收缩倍数乘当前比值加 $o(1)$。于是快块最小谱指数不大于 $\alpha_j$。令 $b\uparrow\alpha_j$，由正增长谱有限性，$\alpha_j$ 必是正增长谱指数，且
$$
       \|F_{j,i}\|= B^{(\alpha_j+o(1))i}.                           \tag{5}
$$
取 $b$ 在紧邻的下隙，还知向量与指数至少 $\alpha_j$ 的快子空间的相对距离趋零。若 $\alpha_j=y_{\rm th}$，快子空间是热直线，$l_i$ 规范后收敛到驻点左热向量且规范因子有双侧界，与上面热分量的增长上界矛盾。因此新纪录满足 $\alpha_j\le y_2$，并且每次继续计算时 $jc_{j-1}<y_2$ 保证前件。由此得定理所列 $c$ 的可能值。

## 把有限阶展开用于未知的真实温度

任取 $z>c$。总能选已经算出的有限阶 $J\ge0$ 和 $c<z_0<z$，使
$$
                        (J+1)z_0>y_2.                            \tag{6}
$$
已停时取最后一阶，$y_2=0$ 时可取零阶；一直没停时取足够大阶。设
$$
   Z_i=Q_i+\sum_{j=1}^J t^j F_{j,i},\quad
   \delta=\beta_t-b^{(J)}(t),\quad
   m=\left\lfloor\frac{\log_B(1/t)}{z}\right\rfloor,\quad
   a_i=tB^{z_0i}.
$$
则在 $i\le m$ 上
$$
 \|Z_i-Q_i\|\le C a_i,\quad
 \|\mathscr T(Z_i)-Z_{i+1}\|\le C a_i^{J+1},\quad
 P_0-Z_0=\delta u+O(t|\delta|+t^{J+1}).                           \tag{7}
$$
第二式只需 $i<m$。前两式由每一阶系数上界、共同解析半径和 (3) 得到，第三式用 $\delta=O(t)$ 及固定初层解析性。尤其 $\sum_{i\le m}a_i\to0$。$Z$ 只是近似轨道。

取
$$
            y_2<y<\min(y_{\rm th},(J+1)z_0),\qquad \mu=B^y .
$$
以下各估计在一个可依赖 $y$ 的小邻域内用。先写出需要的两端估计。若
$$
    Y_{i+1}=A_iY_i+f_i,\qquad Y_0=\delta u+e_0,\qquad
    H=\sup_{0\le i\le l}\mu^{-i}\|Y_i\| ,
$$
则
$$
 H+|\delta|\le C_y\left(\|e_0\|+\mu^{-l}|\ell Y_l|
                    +\sup_{i<l}\mu^{-i}\|f_i\|\right).             \tag{8}
$$
这里 $\ell$ 是驻点左热向量。先由[两端估计 (7)](departure.md#终点热匹配容许一个衰减项)得相同右端加 $C|\delta|$ 控制 $H$。若 $y$ 非常接近 $y_2$，可从一个依赖 $y$ 的固定晚步才用该估计，前缀正传并入常数，不改变初层。再用 (27) 望远镜求和，
$$
 |\delta|\,|l_0u|
 \le C\|e_0\|+C\mu^l\Lambda_l^{-1} H
          +C\sum_{i<l}\Lambda_{i+1}^{-1}\|f_i\| .
$$
因 $\mu^l/\Lambda_l\to0$，足够大 $l$ 时可吸收，得到 (8)。本处和下文只对趋于无穷的 $l$ 使用。若 $f_i$ 还含一致充分小的算子乘 $Y_i$，或 $e_0$ 含 $o(1)|\delta|$，也可吸收。

### 临界轨道能走到第 $m$ 步

若在 $l\le m$ 首次有 $\|P_l-Q_l\|\ge\epsilon_0$，其中 $\epsilon_0$ 取充分小，可沿反例列令 $t\downarrow0$，必有 $l\to\infty$。如[终点匹配](departure.md#终点热匹配容许一个衰减项)，选最近邻温差 $h$ 使
$$
 U_i=\mathscr T^i q((b_c+h)N)-Q_i,\quad
 \ell U_l=\ell(P_l-Z_l),\quad
 |h|\Lambda_l\le C\epsilon_0,\quad \|U_i\|\le C|h|\Lambda_i .
$$
对 $Y_i=P_i-Z_i-U_i$ 用 (8)。初始误差至多 $C(t|\delta|+t^{J+1}+|h|)$。强迫除去可吸收的小算子乘 $Y_i$，至多为
$$
                   C(a_i^{J+1}+a_i|h|\Lambda_i).
$$
确实第一项为 (7)，第二项为在 $Q_i$ 加上 $Z_i-Q_i$ 和 $U_i$ 的混合二阶差。小算子的范数至多 $C(\epsilon_0+a_m)$，可按 $y$ 先选 $\epsilon_0$。

终端热项为零，故由 (6) 和 $\Lambda_i/\Lambda_l\le C\lambda_-^{i-l}$，$\lambda_->\mu$，有
$$
     \sum_{i\le l}\|Y_i\|\le C\mu^l H
       \le C_y(a_l^{J+1}+\mu^l |h|+a_l|h|\Lambda_l)=o(1).
$$
因此 $\sum_{i\le l}\|P_i-Q_i-U_i\|\to0$，且 $|h|\Lambda_l$ 必有正下界。与[真实轨道稿 (8) 后](departure.md#终点热匹配容许一个衰减项)完全相同，两条实际轨道在末层磁单位及归一奇读数上相合，末图唯一。正温差由有序侧磁化下界排除，负温差由热侧磁化率上界与临界盒磁二阶矩增长排除。故不存在这样的首次偏离。

对 $l=m$ 取 $U_i=0$ 重用 (8)，此时末项仅需有界。得到
$$
 \boxed{\quad |\delta|\le C_y\mu^{-m},\qquad
       \|P_i-Z_i\|\le C_y\mu^{i-m}\qquad (0\le i\le m).\quad}      \tag{9}
$$
特别对每个 $z'>z$，直到 $\lfloor\log_B(1/t)/z'\rfloor$ 步为止，真实轨道与 $Q_i$ 的误差之和趋零。由[真实轨道稿 (3) 的读出](departure.md#反推实际温度)得 (2)。取任意 $z>c$，上面可以把 $\epsilon_0$ 取小于固定的 $\epsilon_*$，已证明 (1) 的下极限，且 $c=0$ 时即得 (1)。

## 正纪录迫使首次离开

设 $c>0$，取第一次达到最终纪录的阶 $k$。则 $\alpha_k=kc>0$，$c_{k-1}<c$。记 $\omega=kc$。把驻点空间按增长指数至少 $\omega$ 和严格低于 $\omega$ 分为两块。由 (5) 及其证明，$F_{k,i}$ 渐近进入前块。固定一枚窄锥，例如在适配最大范数下余块不超过快块的一半。对所有充分晚、且 $\|P_i-Q_i\|\le\epsilon_*$ 的步，该锥对精确差保持且差至少按 $B^{\omega/2}$ 伸长。确实精确差用线段平均导数传递，快块最小特征值 $B^\omega$ 严格超过余块谱半径，取足够小的固定 $\epsilon_*$ 即可。这次的 $\epsilon_*$ 不随下文精度变动。

置 $L=\log_B(1/t)$。取小的 $\epsilon>0$，令 $i=\lfloor L/(c+\epsilon)\rfloor$。在 (9) 中可取固定的 $z>c$ 充分接近 $c$、$z_0$ 介于两者之间，使
$$
                   y\,((c+\epsilon)/z-1)> k\epsilon .              \tag{10}
$$
理由是 $y_2\ge kc$。若 $y_2>kc$，取 $z\downarrow c$ 即可。若 $y_2=kc$，因 $(J+1)c>kc$，可把 $y$ 固定在严格大于 $kc$ 的可用区间，再取 $z\downarrow c$。两种情形都有 $i<m$。

现有
$$
       P_i-Q_i=t^k F_{k,i}
                    +o\left(t^k\|F_{k,i}\|\right),\qquad
       t^k\|F_{k,i}\|=B^{(-k\epsilon+o(1))i}.                     \tag{11}
$$
逐项说明。$j<k$ 的项增长上指数至多 $jc_{k-1}$，取 $\epsilon$ 充分小使 $j(c+\epsilon-c_{k-1})>k\epsilon$ 对全部这些 $j$ 成立。$j>k$ 的项增长上指数至多 $jc$，故乘上 $t^j$ 后至多 $B^{(-j\epsilon+o(1))i}$。剩余的 (9) 项用 (10)。主项本身用 (5)。这一步没有把不同 Taylor 阶可能出现的共振项当成常数，允许任意次多项式乃至次指数损失。

由 (11) 精确差已经在上述锥内，故至多再经 $(2k\epsilon/\omega+o(1))i+O(1)$ 步就达到 $\epsilon_*$。这给
$$
      \limsup_{t\downarrow0}\frac{m_*(t)}{L}
           \le \frac{1+2k\epsilon/\omega}{c+\epsilon}.
$$
送 $\epsilon\downarrow0$ 完成 (1)。在首次偏离层，若有磁场趋于最近邻的子列，则依所引首次偏离读出，紧性所得末图只能是最近邻驻点的定标条件，而 $Q_{m_*}\to q_*$，与固定下界矛盾。这给 (2) 后的磁场解释。

## 用原格商读出首项

若[真实轨道稿 (1)](departure.md#结论)的 $D(t)$ 恒零，整段在叶上，必有 $c=0$。否则写 $D(t)=t^n v+O(t^{n+1})$，取 $h=\min\{s:\pi_s v\ne0\}$。有
$$
               \frac{3-h}{n}\le c\le\frac{y_2}{n}.                 \tag{12}
$$
上界由该稿 (2) 和 (1) 立即得到。证明下界时只须处理 $h<3$。

用[固定网格的精确消去 (2)](minimum.md#在固定网格先作精确消去)，固定局部提升 $Z$ 满足 $[Z(v)]=v$。将 $K_t$ 加上 $Z(w_t)$，其轨道 $S_i(t)$ 在叶上，$\|S_i(t)-Q_i\|\le Ct\theta^i$。在每个**固定**的 $i$ 上有
$$
           t^{-n}(P_i-S_i(t))\ \longrightarrow\
                 L_{0,i}Dq_{b_cN}Z(v)=:H_i .
$$
由[每胞插入恒等式 (9)](positive-existence.md#每胞一次变分的精确列)，将其取到截止 $h$，
$$
        r_i^3\|\pi_h v\|\le C_\eta r_i^{h+\eta}\|H_i\|.
$$
较低截止的费用由同稿 (6) 的证明用原格商 (22) 核算，指数局部尾可吸收支撑倍数的固定幂。于是该线性解增长下指数至少为 $3-h$。应用上文 (5) 的齐次锥论证，$H_i$ 在充分晚的固定步进入指数至少 $3-h$ 的快块锥内部。具体地，可在紧邻 $3-h$ 的下谱隙取 $b$，齐次方程的强迫为零。这也保证对任意小的 $\eta>0$，从充分晚的固定步起，一直在充分小邻域中时，$P_i-S_i(t)$ 至少按 $B^{3-h-\eta}$ 增长，初量至少为常数乘 $t^n$。所以必在 $\log_B(1/t)$ 的 $n/(3-h-\eta)+o(1)$ 倍步数内离开这枚小邻域。由于 $S_i(t)-Q_i=O(t)$，对足够小的固定偏离门槛同样成立。用 (1) 对每个小门槛有相同极限，再送 $\eta\downarrow0$ 得 (12)。

特别，若 $h=E_2<3$，首次偏离半径精确为
$$
                        t^{-n/(3-E_2)+o(1)}.
$$
若没有能量三且 $D$ 不恒零，则 $h<3$，故 $c>0$。这证明无边际态时的等价结论。$\square$

**未决。** 这里没有算出实际二步核的 $c$。若能证明全部递推都不产生正纪录，则无条件于第二能层的位置取得全部多项式窗口。有能量三时还须控制更慢的漂移。若出现正纪录，从首次有限尺度分离推到固定核最终异律，还需要例如[局部分岔稿](../bifurcation.md#极限势排除回返)另列的全尺度输入。
