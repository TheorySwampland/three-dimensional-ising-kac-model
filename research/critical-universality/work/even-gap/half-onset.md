# 从空边概率读出首次偏离指数

沿用[整段判据](half-interval.md)的两种纯核和有限图概率 $p_R(t)$。固定半径，向上扫描二步键强度。用自然对数，置
$$
  \tau_R=\inf\left(\{\,0<t\le1:
       p_R(t)\ge\tfrac12+1/\log R\,\}\cup\{1\}\right).
$$
不要求 $p_R(t)$ 关于 $t$ 单调。在充分大 $R$，有限图各根唯一且连续依赖参数，$p_R(0)=1/2$，故 $\tau_R>0$。

**定理。** 使用[整段判据的输入](half-interval.md#使用的输入与证明结构)，并使用[首次偏离定理 (1)、(7)–(11)](onset-scale.md)及其同图前件。设 $c$ 为该文由最近邻 Taylor 系数定义的偏离指数。则
$$
             \boxed{\quad
                 \lim_{R\to\infty}\frac{\log(1/\tau_R)}{\log R}=c .
                     \quad}                                        \tag{1}
$$
更强地，置 $U_R(a)=\sup_{0\le t\le R^{-a}}(p_R(t)-1/2)$。有
$$
 \begin{array}{ll}
   a>c   &\Longrightarrow\quad U_R(a)=O_a(R^{-\eta(a)}),
                                      \qquad \eta(a)>0,\\[2mm]
   0<a<c &\Longrightarrow\quad \displaystyle\liminf_{R\to\infty} U_R(a)>0 .
 \end{array}                                                       \tag{2}
$$
特别是当 $c>0$ 时，对**每个**充分大的盒子都能找到留下固定概率偏差的扰动。允许扰动依赖盒子，结论不需要排除首次离开之后的回返。阈值 $1/\log R$ 可换成任意趋零且慢于每个负幂的正数。

## 小扰动端的幂次上界

写 $s_i^0$ 和 $s_i(t)$ 为 $r_i=r_0B^i$ 上的参考及真实临界条件。对 $a>c$ 固定 $c<z<a$，按[首次偏离定理 (6)–(9)](onset-scale.md)选 $c<z_0<z$、适用的展开阶及 $y>0$。对小 $t>0$ 和 $i\le m=\lfloor\log_B(1/t)/z\rfloor$，有
$$
       \|s_i(t)-s_i^0\|
             \le C(t B^{z_0 i}+B^{y(i-m)}).
$$
这是该文 (7) 及 (9) 的三角不等式。对 $t\le R^{-a}$，$r_i\le R$，有 $i\le m$，并且右侧至多
$$
           C R^{-b},\qquad b=\min\{a-z_0,y(a/z-1)\}>0.
$$
$t=0$ 直接成立。取 $0<v<\min(1,b/6)$，选 $r_i\asymp R^{1-v}$，在[带噪重叠 (2)](noisy-overlap.md#单尺度命题)中令 $N=R/r_i$，$M=\lceil N^2\rceil$。由该式得 (2) 第一行，可取
$$
   \eta(a)=\min\{v(3-4\gamma)/4,\ (b-6v)/2,\ v\alpha/2\}.
$$
这里得到的是对每个 $t$ 的整个高温图展开之和的控制，不用交换固定阶极限与无穷求和。

## 把首次偏离放在指定的层

以下设 $c>0$。在[正纪录的快块锥](onset-scale.md#正纪录迫使首次离开)所用的等价范数中取球。记驻点为 $s_*$，$x_i(t)=\|s_i(t)-s_*\|$，$d_i(t)=\|s_i(t)-s_i^0\|$。选充分小的固定 $\varepsilon>0$，使 $2\varepsilon$ 仍在该文的快块锥估计允许的范围内，且满足[中层试验 (10)](middle.md#粗检只用前一层的主磁块)的首次离开检出条件。可从固定晚步开始，保证 $x_i(0)<\varepsilon/4$ 并使检测表上的参考与驻点差都足够小。丢掉固定前缀不影响任何对数斜率。

令 $l(t)$ 为 $x_i(t)$ 首次达到或超过 $\varepsilon$ 的层。由
$|x_i(t)-d_i(t)|\le x_i(0)$，
用 $d_i$ 的 $\varepsilon/2$ 与 $2\varepsilon$ 两个首次到达层夹逼，得到
$$
           \lim_{t\downarrow0}l(t)/\log_B(1/t)=1/c .                \tag{3}
$$
还需一个严格越过的性质。对所有充分小的 $t>0$，若 $x_{l(t)}(t)=\varepsilon$，则
$$
                       x_{l(t)+1}(t)>\varepsilon .                 \tag{4}
$$
事实上[该文 (11)](onset-scale.md#正纪录迫使首次离开)说明，在
$i=\lfloor\log_B(1/t)/(c+\epsilon)\rfloor$
处，精确差已经进入保持锥，$\epsilon>0$ 为充分小的固定数。由 (3)，$i<l(t)$。直到 $l(t)$ 都有 $d_j(t)\le2\varepsilon$，所以该锥给
$d_{l(t)+1}(t)\ge B^{\omega/2}d_{l(t)}(t)$，其中 $\omega>0$ 是取得纪录的增长指数。由 $x_{l(t)}(0)+x_{l(t)+1}(0)=o(1)$ 得 (4)。

给定 $0<a<c$，取 $a<a'<c$。固定足够大的目标层 $j$。在 $0\le t\le B^{-a' j}$ 内，取从零开始使 $x_i(t)<\varepsilon$ 对全部 $i\le j$ 成立的连通区间。零点有此性质，右端 $B^{-a'j}$ 由 (3) 在第 $j$ 层之前即已越界。记这段连通区间的右端点为 $t_j$。逐步连续性给出
$$
          0<t_j\le B^{-a'j},\qquad
          x_i(t_j)\le\varepsilon\ (i\le j),\qquad
          \max_{i\le j}x_i(t_j)=\varepsilon .
$$
这里初值连续性用临界逆温的 Lipschitz 界，后继只在闭小球内使用解析变换，故并不要求越界后的条件仍可计算。由 (4) 第一次等号只能在 $j$，即 $l(t_j)=j$。

## 由前一层主磁块检出

由[中层试验 (10)](middle.md#粗检只用前一层的主磁块)，存在固定的有限余弦表和 $b_*>0$，使在 $r_{j-1}$ 的主磁块上，候选 $t_j$ 和参考的至少一项标准化余弦期望相差不小于 $b_*$。这里已用参考趋于驻点。预先选固定 $A$ 足以容纳全表的支撑及一胞余量。对任意大 $R$，取 $j$ 满足
$$
                A r_{j-1}\le R< A B r_{j-1}.
$$
则 $t_j\le B^{-a'j}\le R^{-a}$。断言这些 $R$ 上 $p_R(t_j)-1/2$ 有统一正下界。

否则沿子列 $p_R(t_j)\to1/2$。按[奇异窗估计 (3)–(4)](half-interval.md#空边概率如何控制奇异窗的固定矩)，其证明中 $R/r$ 的上界从 $2A$ 增到 $AB$ 只改常数。此次先按固定比例 $h=\lfloor\delta r_{j-1}\rfloor$ 做卷积。每个固定次数 $k$ 的卷积矩误差至多
$$
       C_k\delta^{-3k/2}
          \sqrt{p_R(t_j)-1/2+R^{-(3-4\gamma)}}+C_k R^{-2\alpha}.
$$
先送 $R\to\infty$，再用 $C_k\delta^{1-\gamma}$ 去卷积并令 $\delta\downarrow0$。对参考方差也这样做，得全部固定标准化矩差趋零。由 Wick 的余弦逼近，固定表每一项差都趋零，矛盾。这证明了 (2) 第二行。

对 $a>c$，由第一行得 $\tau_R\ge R^{-a}$。当 $c>0$ 时，对 $0<a<c$，第二行给 $\tau_R\le R^{-a}$。当 $c=0$ 时直接用 $\tau_R\le1$。这证明 (1)。

因此在没有能量恰为三的偶立方态时，可依[首次偏离定理 (12)](onset-scale.md#用原格商读出首项)把整段强稳定判据写为 $\log(1/\tau_R)=o(\log R)$。若允许该能层，(1) 仍准确给出所有多项式窗口的分界，不能据 $c=0$ 略去[整段试验](half-interval.md#最终判据)对更慢偏离的检验。
