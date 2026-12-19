# 独立双电流源簇的交点下尾

这里处理 [Aizenman–Duminil-Copin 式 (3.14)、(4.3)][ADC] 里的两枚独立源簇。每枚都由一份两源电流加一份独立无源电流构成。允许两枚簇来自不同的临界核，分别在自己的临界点抽样。

在下述单核假设下，两簇宏观靠近却完全不交的概率受严格幂控制。若相交，交点总数介于一和自然规模的一小部分之间的概率也有严格幂上界。关键是外部禁集可以是另一枚簇给定后留下的任意集合，要求避开它的概率可以任意小。条件估计必须保留这个小因子。

## 陈述

在 $\mathbb Z^3$ 用最大范数，$Q_s(o)=\{w:|w-o|\le s\}$。核 $i=1,2$ 各为有限程连通的零场临界铁磁核，记无限体积自由二点为 $G_i$，$q_i(s)=G_i(0,\lfloor s\rfloor e_1)$。单核假设见下一节。带源 $xy,\varnothing$ 的完整源簇记 $K_1$，带源 $uv,\varnothing$ 的记 $K_2$。当一对根重合时，取双无源中该指定根所在的完整分量。两簇独立。写

$$
 R=\min_{a\in\{x,y\},\,b\in\{u,v\}}|a-b|,\qquad
 I=K_1\cap K_2,\qquad B_s=s^3 q_1(s)q_2(s).
$$

只考虑 $R\ge1$，不限制各对根内部的距离。对 $I$ 独立以概率 $p\in(0,1]$ 逐站保留，得 $I_p$。非空集 $A$ 记 $d(A)=1\vee\operatorname{diam}A$，空集记零。存在只依赖两核的 $C,\delta,\delta'>0$，对 $1\le r\le R$ 有

$$
 \boxed{\quad
 \Pr\{\operatorname{dist}(K_1,K_2)\le r,\ d(I_p)\le r\}
 \ \le\ C\left[(r/R)^\delta+(p B_R)^{-\delta'}\right]. \quad}
 \tag{1}
$$

$p=1$ 时右侧可只留 $C(r/R)^\delta$，容许减小 $\delta$。特别地，对任意 $n\ge1$ 有

$$
 \boxed{\quad
 \Pr\{0<|I|\le n\}\le C(n/B_R)^{\delta'}.\quad}
 \tag{2}
$$

当四个根彼此距离都在固定正倍 $R$ 之间时，$\Pr(I\ne\varnothing)\ge c>0$，故 (2) 也可作命中后的条件下尾。同核时 $B_R$ 是平方泡的量级。取 $n=1$，用换源把 $z\in I$ 的两份双流分别切到 $xz,yz$ 和 $uz,vz$ 源，得到

$$
 \sum_z G_1(x,z)G_1(y,z)G_2(u,z)G_2(v,z)
 \Pr^{xz,yz;\,uz,vz}\{K_1\cap K_2=\{z\}\}
 \ \le\ C B_R^{-\delta'} G_1(x,y)G_2(u,v).
 \tag{3}
$$

式 (3) 中每枚 $K_i$ 取相应一组双流中 $z$ 所在的完整分量。它们在换源后仍分别包含原来的两根。

### 单核输入

省略核标号。假设存在下述双向尺度界

$$
 G(a,b)\asymp q(1\vee|a-b|),\qquad
 c(r/s)^\gamma \le q(s)/q(r) \le C(r/s)^\alpha
 \qquad (1\le r\le s),
 \quad 1<\alpha\le\gamma<3/2 .
 \tag{4}
$$

另用全正边界的中心磁化界 $a_r^+\le C\sqrt{q(r)}$。这里 $a_r^+$ 指 $Q_r$ 外全正时中心的自旋均值。下文从这些假设推出下面两项。

* 在任意自由删图 $T$ 内，若 $Q_{Lr}(o)$ 完整，$a$ 在 $Q_{2Lr}(o)$ 外，则
  $$
   G_T(a,z)\asymp G_T(a,o)\quad (z\in Q_r(o)),\qquad
   G_{T,\mathrm{wire}}(a,Q_r(o))
       \le C G_T(a,o)/\sqrt{q(r)} .
   \tag{5}
  $$
  后者把 $Q_r(o)$ 接成单一自由点。常数零的情形理解为两边同时为零。这是磁二点的内点 Harnack 比较和单盒接线界，完整盒以外可有任意孔。
* 在原格中将 $Q_r(o)$、$Q_s(o)^c$ 分别接成两个点，对 $s\ge L' r$，这两个自由点之间的二点至多 $C\sqrt{q(s)/q(r)}$。该项也适用于接线集合缩小和原图删点的情形。

以两枚核共同适用的 $\alpha,\gamma$ 写 (4)。则

$$
 \begin{aligned}
 \sum_{|w|\le s}G_i(0,w)&\le C s^3q_i(s),\\
 \sum_{|w|\le s}G_1(0,w)G_2(0,w)&\le C B_s,\\
 c (s/R)^\lambda\le B_s/B_R&\le C(s/R)^\ell
 \quad (1\le s\le R),\qquad
 \lambda=3-2\alpha,\quad\ell=3-2\gamma>0.
 \end{aligned}\tag{6}
$$

前两式按二幂分壳即可。没有要求两枚核的二点衰减指数相同。

## 避开外部任意禁集时的局部律

先在任一单核做。下列恒等式均可先在包含所需完整盒的有限自由宿主 $H$ 中证明。电流采用整数权 $\prod_e K_e^{n_e}/n_e!$，$Z_H$ 表无源总权。给定有限站集 $S$，在两份无源流中删去所有碰 $S$ 的完整分量，余图记 $T$。对任意只看源簇 $K$ 的事件 $F$，

$$
 G_H(a,b)\Pr_H^{ab,\varnothing}(K\cap S=\varnothing,F)
 =E_H^{\varnothing,\varnothing}
   [G_T(a,b)\Pr_T^{ab,\varnothing}(F)] .
 \tag{7}
$$

右侧删根后取零。该式由先揭 $S$ 所在分量得到，带源根同点时保留根标记。特别地，在任一固定余图上有

$$
 \begin{aligned}
 G_T(a,b)\Pr_T^{ab,\varnothing}(z\in K)
    &=G_T(a,z)G_T(z,b),\\
 G_T(a,b)\Pr_T^{ab,\varnothing}(z,w\in K)
    &\le G_T(a,z)G_T(z,w)G_T(w,b)
        + G_T(a,w)G_T(w,z)G_T(z,b).
 \end{aligned}\tag{8}
$$

第一行沿访问路径换源。第二行由第一行减去先删 $w$ 分量后的乘积期望，再逐项用单因子损失上盖。单因子损失由第一行给出。

### 先揭源簇

关键是 (7) 右边即使按访问事件倾斜，仍以高概率保留中心的完整缓冲。若 $S\subset Q_s(o)^c$，$Q_{b}(o)$ 在 $H$ 内完整，$s\ge L'b$，设 $\mathcal B$ 表删除的分量碰到 $Q_b(o)$。对 (7) 右边加 $\mathbf1_{\mathcal B}$，所得值至多为

$$
 C\,\frac{q(s)}{q(b)}\,
     G_H(a,b_{\rm end})\Pr_H^{a b_{\rm end},\varnothing}
              (K\cap S=\varnothing,F).
 \tag{9}
$$

此式以 $b_{\rm end}$ 表示第二根，免与缓冲半径 $b$ 混淆。证明时回到同一份带源双流，在避开 $S$ 且满足 $F$ 的记录中，先揭整枚 $K$。其余仍为 $H-K$ 的双无源。此时 $\mathcal B$ 要求这份余图双无源连接 $S$ 与 $Q_b(o)\setminus K$。

任意删图中，双无源连接两集合的概率至多为分别接线后两点函数的平方。确实，先揭所有碰第一集合的完整分量之并 $V$，只保留避开第二集合的记录。增强第二集合内部的键时，外配分比 $(Z_{T-V}/Z_T)^2$ 由 GKS 非增。反过来操作也可增强第一集合内部的键。将两棵组内生成树的键送至无穷，给定奇偶后每条树键为空的概率趋零，再用双无源两点相连率等于二点平方。若有缺站，可在幸存点间加组内树键，空集直接取零。接线二点由 GKS 增域到完整原格及两处完整接线组，所列第二项输入即给 (9)。这没有要求普通双无源本身对增域有随机序。

### 命中盒后的访问率

取 $s$ 足够大，$r=\lfloor\epsilon s\rfloor$，$W=Q_r(o)$，$\epsilon>0$ 取足够小的固定数，$a,b$ 都在 $Q_s(o)$ 外。记 $H_W=\{K\cap W\ne\varnothing\}$。给定 $K$ 避开任意 $S\subset Q_s(o)^c$ 且命中 $W$，对 $z,w\in W$ 有

$$
 \boxed{\quad
 \Pr(z\in K\mid H_W,K\cap S=\varnothing)\asymp q(s),
 \qquad
 \Pr(z,w\in K\mid H_W,K\cap S=\varnothing)
      \le C q(s)G(z,w).
 \quad}\tag{10}
$$

只需对条件有正概率时读。证明在 (7) 中取缓冲 $Q_{Lr}(o)$，分别对 $F=H_W,\{z\in K\},\{z,w\in K\}$ 应用 (9)。由 (4)，选小 $\epsilon$ 后，每一个右边的好图部分均占自身至少一半。

在固定好图 $T$ 上写 $D=G_T(a,o)G_T(o,b)$。由 (5)、(8)，单点访问的未归一权可比 $D$，二访权至多 $C D G(z,w)$。盒命中权满足

$$
 G_T(a,b)\Pr_T^{ab,\varnothing}(H_W)\asymp D/q(r).
 \tag{11}
$$

下界用 $\#(K\cap W)$ 的一二矩及 (6)。上界将 $W$ 内树键增强至无穷。未命中权随这些键增强非增，因每份避盒源簇记录有外配分比 $(Z_{T-K}/Z_T)^2$。总权 $G_T(a,b)$ 非减，故命中权至多为接线后访问整盒自由点的权。后者由 (8) 第一行和 (5) 上盖。再在同一组好图上平均，以 (9) 保持相对常数，$q(r)\asymp q(s)$ 即得 (10)。

自由耗尽时，固定完整簇 $K$ 的未归一权为其内部双流权乘 $(Z_{H-K}/Z_H)^2$。配分比是自由态下取消有限条碰 $K$ 的键的指数矩，故极限存在。如 (11) 的接线论证，把 $Q_t(o)$ 外全部接成一枚点，若两根在 $Q_{t/2}(o)$ 中，则触外的未归一权至多为两根在外域钉正后的磁化之积，由正臂界至多 $Cq(t)$。所以在几乎必然有限的簇上有全变差收敛，无源指定根同样成立。因此 (10) 适用于全格及给定另一枚簇产生的禁集。亦可对一般禁集以递增的有限子集取极限。

## 局部交点出现的条件概率

回到两枚独立簇。以独立同分布的 Bernoulli$(p)$ 站表 $\xi$ 定义 $I_p=I\cap\{\xi=1\}$。固定 $o,s$，四根均在 $Q_s(o)$ 外，$\epsilon$ 对两核共同选取，仍用 $W=Q_{\lfloor\epsilon s\rfloor}(o)$。置

$$
 E_o=\{K_1\cap W\ne\varnothing,\ K_2\cap W\ne\varnothing,\
                   I_p\subset Q_s(o)\}.
$$

给定另一簇及 $Q_s(o)$ 外的保留表，$E_o$ 对当前簇仅要求命中 $W$，并避开另一簇在 $Q_s(o)$ 外的保留点。故可用 (10)。对两簇先后应用条件界，不使用给定 $E_o$ 后的独立性。对 $z,w\in W$ 有

$$
 \begin{aligned}
 \Pr(z\in I\mid E_o)&\asymp q_1(s)q_2(s),\\
 \Pr(z,w\in I\mid E_o)&\le
 C q_1(s)q_2(s)G_1(z,w)G_2(z,w).
 \end{aligned}\tag{12}
$$

例如先在给定第二簇下按第一簇的界提出第一枚因子，剩下 $\Pr(z,w\in K_2\mid E_o)$，再给定第一簇取第二枚因子。内部保留表仍独立。令 $N_W=|I_p\cap W|$，则由 (6)

$$
 \begin{aligned}
 E[N_W\mid E_o]&\ge c p B_s,\\
 E[N_W^2\mid E_o]&\le C[p B_s+(p B_s)^2],\\
 E\!\left[\sum_{z,w\in I_p\cap W,\ |z-w|\le d s}1\ \middle|\ E_o\right]
   &\le C[p B_s+d^\ell (p B_s)^2]\qquad(1/s\le d\le1).
 \end{aligned}\tag{13}
$$

先取小的固定 $d>0$，再取大的固定 $M$。若 $p B_s\ge M$，则总有序对数的条件均值至少 $(c pB_s)^2$，近对数只占该下界的一小部分。为得到概率下界，用前两行给出 $N_W\ge c p B_s/2$ 的条件概率至少 $c_1>0$，再用末行的 Markov 界使近对数达到 $(c pB_s/2)^2$ 的条件概率小于 $c_1/2$。因此

$$
 \Pr\big\{I_p\subset Q_s(o),\
     \operatorname{diam}(I_p\cap W)>d s\big\}\ \ge\ c_2\Pr(E_o).
 \tag{14}
$$

空交的直径取零。这里换用的是双簇同时进入一枚盒的条件，不对某个指定交点作大小偏置。

## 从盒到全格

对 $s$ 大于固定常数且 $s\le c_0R$，用格距 $\lfloor\epsilon s\rfloor$ 的中心覆盖全格。取固定 $c_3<\min(d,\epsilon/8)$。若

$$
 \operatorname{dist}(K_1,K_2)\le c_3s,\qquad
 d(I_p)\le c_3s ,
$$

则有一枚中心的 $W$ 同时碰到两簇，且 $I_p\subset Q_s(o)$。当 $I_p$ 非空，可用其任一点选中心，空时用最近的一对站选中心。若该中心离某根不超过 $s$，则另一簇命中此根周围的 $Q_{2s}$。例如此根为 $x$，由 (11) 的全格上界，

$$
 \Pr\{K_2\cap Q_{2s}(x)\ne\varnothing\}
 \le C\frac{G_2(u,x)G_2(x,v)}{G_2(u,v)q_2(2s)}
 \le C(s/R)^\alpha .
 \tag{15}
$$

这里 $c_0$ 选得足够小，两根中距 $x$ 较远的那条腿与 $G_2(u,v)$ 的比值有固定上界，因 $|u-v|\le2\max(|u-x|,|v-x|)$。其它三根同理。

对远离四根的中心求和用 (14)。任一满足其左侧事件的非空 $I_p$，只能在距其指定一点至多 $s$ 的中心被计数，重数有固定上界，且 $ds<d(I_p)\le2s$。故

$$
 \Pr\{\operatorname{dist}(K_1,K_2)\le c_3s,\ d(I_p)\le c_3s\}
 \le C\Pr\{c_3s<d(I_p)\le2s\}+C(s/R)^\alpha .
 \tag{16}
$$

置 $F(t)=\Pr(0<d(I_p)\le t)$。左边至少 $F(c_3s)$，故

$$
 F(c_3s)\le\theta F(2s)+C(s/R)^\alpha,\qquad
 \theta<1,\quad s\le c_0R,\quad p B_s\ge M .
 \tag{17}
$$

据 (6)，可对所有 $s\in[s_*,c_0R]$ 迭代，其中
$s_*=\max\{s_{\min},C_*R(p B_R)^{-1/\lambda}\}$，$s_{\min}$ 足够大。取 $\delta>0$ 小到 $\delta<\alpha$ 且 $\theta(2/c_3)^\delta<1$，几何求和得
$F(c_3s)\le C(s/R)^\delta$
在该区间成立。再代回 (16)，取 $s=\max\{r/c_3,s_*\}$ 即得 (1)，可取 $\delta'=\delta/\lambda$。若 $s>c_0R$，则相应右侧放大常数后已达一。$p=1$ 时由 (6) 可将 $s_*$ 直接取为足够大的固定数，因为 $B_s\ge c s^\ell$。

最后令 $p=1/(2n)$。给定两簇，当 $0<|I|\le n$ 时，$\Pr(I_p=\varnothing\mid K_1,K_2)\ge1/2$。用 (1) 中 $r=1$ 的结论，且 $B_R\le C R^\lambda$，即得 (2)。若四根均宏观分离且构形有界，可取一枚中心远离四根、半径为固定小倍 $R$ 的完整盒。每簇以固定正概率入盒，由 (11)、(4) 立即得到。以 $p=1$ 且不设外部禁集，在该盒用 (12)–(13) 得交点存在的正下界。

## 可用范围

* 取有限个固定格偏移的并，允许把 $K_2$ 平移后再判交。每个偏移的根距仍可比 $R$，对小数下尾或小直径事件用并集上盖。若两簇以至多 $r$ 的距离靠近，(1) 还排除了全部精确交点都消失的情形。
* 两对端点也可独立按非负窗分别乘 $G_1(x,y)$、$G_2(u,v)$ 抽取后应用。对固定非零非负紧支光滑窗，以 $L$ 为观测尺度，每对归一分母为 $\asymp L^6 q_i(L)$，每一端点边际至多 $C L^{-3}$，由 (4)、(6) 得到。故 $R<\varepsilon L$ 的概率至多 $C(\varepsilon+1/L)^3$。在其余构形用 (1)、(2)，先送 $L\to\infty$ 再送 $\varepsilon\downarrow0$。非负 Schwartz 窗可先截尾，分母下界由任一非零紧部给出，分子由二点分壳上盖。
* 这里比较的是独立双流源簇，未把 [ADC 的不等式 (3.13)][ADC] 改成等式。单份 $xy$ 源与单份 $uv$ 源叠加后的连通事件，仍然是不同对象。交点下尾也不直接识别两枚核的宏观簇律。

[ADC]: https://arxiv.org/pdf/1912.07973#page=12

## 从二点和正臂得到接线输入

本节证明 (5) 及其后的内外接线界。只用 (4)、正臂上界 $a_r^+\le C\sqrt{q(r)}$、有限程、标准铁磁不等式和 [Ding–Song–Sun 定理 1.1 及推论 1.3][DSS]。记作用跨度为 $m$。常数允许依赖核。为简化整数取整，以下先做 $r\ge 10m$。小半径可放大到 $10m$ 并扩大所需固定缓冲倍数，原来的盒被放大后的盒包含，外点的接线二点由 GKS 只会增大。

### 分隔估计

有限图耦合为 $J$，记 $P_J(h)=\log E_J e^{\sum h_i\sigma_i}$。非负站场 $A,B$ 的支撑由与两者不交的站集 $F$ 分隔。令 $H=A+B$，则

$$
 P_J(A)+P_J(B)\ \ge\
 \min_{b\ge0,\,\operatorname{supp} b\subset F}P_J(H-b).
 \tag{18}
$$

确实，在 $0\le K\le J$ 令右侧最小值为 $V(K)$，有限图全支撑给目标严格凸且一致强制，最小点 $b$ 唯一连续。记 $M_i$ 为 $K,H-b$ 下均值。最优性给 $M_i\le0$ 于 $F$，$b_i M_i=0$。用两端最优值夹逼差商及 [DSS 推论 1.3][DSS]，有 $\partial_{K_{ij}}V\le M_iM_j$。最大化 $V(K)-\varepsilon\sum_e K_e$，则每条正键满足 $M_iM_j\ge\varepsilon$。若含正键的分量碰到 $F$，则该分量全为负磁化，故其对数矩母函数在 $H-b$ 的值由严格凸性夹在零与 $\sum_i(H_i-b_i)M_i\le0$ 之间。严格凸性迫其场为零，与磁化严格负矛盾。孤立的 $F$ 点贡献零。其余每枚分量至多含一种源，GKS 给总值至多 $P_J(A)+P_J(B)$。以 $K=J$ 比较，送 $\varepsilon\downarrow0$ 即得 (18)。

令 $G=G_J$ 暂表该有限图二点。以 $tA,tB$ 代入 (18)，除以 $t^2$ 送 $t\downarrow0$，得
$$
 2 A^{\mathsf T}GB\le
 \sup_{b\ge0,\,\operatorname{supp}b\subset F}
  \{2 b^{\mathsf T}G(A+B)-b^{\mathsf T}Gb\}.
 \tag{19}
$$
这里最优 $b$ 为 $O(t)$，因目标值至多为 $P_J(tH)=O(t^2)$，而原点是严格唯一最小点且 Hessian 正定。若 $\min_{i,j\in F}G(i,j)\ge h>0$，取单点源并优化两正系数比，即得
$$
 G(a,b)\le \frac{2}{h}\max_{i\in F}G(a,i)\max_{i\in F}G(i,b).
 \tag{20}
$$

另设 $F$ 可分成 $N$ 小片，各片内的二点均至少为 $h$，$M=\max_{i\in F}m_i(H)$ 为非负场均值上界。若 $2M<\sqrt h\log(3/2)$，则
$$
 P_J(H)-P_J(A)-P_J(B)\le C N M^2/h .
 \tag{21}
$$
为此令 $b$ 为 (18) 的最小点。每个 $b_i>0$ 处有 $m_i(H-b)=0$，用 [DSS 定理 1.1][DSS] 比较共同背景 $-b$ 与两方向 $\pm H$，得 $m_i(H+b)\le 2m_i(H)$。取 $b$ 在任一小片上的限制 $v$ 及总量 $u$，GKS、凸性和零场二阶项给
$\log(1+h u^2/2)\le P_J(v)\le 2Mu$。
若 $u\sqrt h\ge1$，按比例缩小到总量 $1/\sqrt h$ 仍满足上述不等式，矛盾。故 $u\le C M/h$。将 (18) 右侧以 $H$ 处切平面下盖，逐片代入即得 (21)。

### 内点磁腿

自由删图 $T$ 保留完整 $Q_{Lr}(o)$。在 $Q_{6r}(o)$ 的任意两点间，
$G_T(i,j)\asymp q(1\vee|i-j|)$。
上界由 GKS。下界先仅取完整盒的自由态。把盒外接成一枚点，由 GKS，内点原始二点上升到至少全格二点。其截断部分由 [DSS 推论 1.3][DSS] 至多为盒内自由二点，均值乘积由正臂界至多 $Cq((L-6)r)$，用 (4) 选大 $L$ 即得。以下内点论证只需 $Q_{6r}$ 的二点比较及内外由厚度 $m$ 的格壳分隔。

写 $g=G_T$，$f(i)=g(a,i)$，$a$ 为盒外点。在 $Q_{2r}(o)$ 最大化 $d(i)^2f(i)$，其中 $d(i)=2r+1-|i-o|$，最大点记 $z$。取 $t=1\vee\lfloor d(z)/4\rfloor$，$M=f(z)$。有 $M\ge c(r/t)^2\max_{Q_r} f$。对 $u$ 在 $5r\le|u-o|\le6r$ 的区域 $D$ 中，将证
$$
 f(u)\ge c M q(r)/q(t) .
 \tag{22}
$$
$t\le2m$ 时由 GKS 的 $g(a,u)\ge g(a,z)g(z,u)$ 得到。否则取 $F=Q_t(z)\setminus Q_{t-m}(z)$。在 (19) 中用 $\delta_a,\lambda\delta_z$，$\lambda=\varepsilon M/q(t)$。$F$ 上 $f\le CM$，$g(z,i)\le Cq(t)$，片内二点至少 $c q(t)$。令 $b$ 是 (19) 极大权，$P=\sum_i b_i f(i),\ \mathcal E=b^{\mathsf T}gb$，得
$$
 2\varepsilon M^2/q(t)+\mathcal E
 \le 2P+C\varepsilon M\sum_i b_i
 \le 2P+\mathcal E/2+C'\varepsilon^2M^2/q(t).
$$
取足够小固定 $\varepsilon$，有 $P\ge c M^2/q(t),\ \mathcal E\le4P$。由 (8) 对 $\sum_{i\in K} b_i$ 的二矩法，
$$
 \left(\sum_i b_i g(a,i)g(i,u)\right)^2
 \le 2 f(u)\sum_{i,j}b_i b_j g(a,i)g(i,j)g(j,u).
 \tag{23}
$$
左边至少 $c q(r)^2P^2$，右边至多 $C f(u)M q(r)\mathcal E$，得 (22)。由 (4) 与 $\gamma<2$，$f(u)\ge c\max_{Q_r}f$ 于整个 $D$。再于 (23) 改用 $b=\mathbf1_D$ 和任意末端 $w\in Q_r(o)$，得
$q(r)^2(\sum_D f)^2\le C f(w)q(r)r^3q(r)\sum_D f$
并推出 (5) 第一式。

### 正钉小盒的磁化

记 $W=Q_r(o)$，$m_W$ 为全格钉正 $W$ 的磁化。给定任意小 $\eta>0$，存在 $16r\le t\le L_\eta r$，使
$$
 \max_{i\in Q_t(o)\setminus Q_{t-m}(o)}m_W(i)
          \le \eta\sqrt{q(t)} .
 \tag{24}
$$

取半径 $s_j=2^{j+5}r$，$j=1,\ldots,n$，壳 $D_j=Q_{s_j}\setminus Q_{s_j/2}$，外场
$h=\sum_j \lambda_j \mathbf1_{D_j}/(s_j^3\sqrt{q(s_j)})$，
其中 $\lambda_j\ge0,\sum_j\lambda_j^2\le1$。用 $Q_{3r}\setminus Q_{3r-m}$ 分隔 $W$ 上正钉和 $h$。分隔壳上的合场磁化至多 $C\sqrt{q(r)}$，因正钉部分用正臂，另加的部分由 [DSS 推论 1.3][DSS] 至多 $\sum_j C\lambda_j\sqrt{q(s_j)}$。将分隔壳划成固定数个直径 $\varepsilon r$ 的小片，取小 $\varepsilon$ 后，内点二点下界使 (21) 适用。这里可先取充分大自由宿主再穷竭，最后使 $W$ 上场趋于正无穷。有限多个小 $r$ 可先把 $W$ 扩大到一个固定半径，用 GKS 处理。故
$$
 \sum_i h_i m_W(i)\le \log E[e^{\sum_i h_i\sigma_i}\mid W+]
 \le C+P(h)\le C+\tfrac12 h^{\mathsf T}G h\le C' .
$$
最后两步由 [DSS][DSS] 沿 $h$ 积分及 (4)、(6)，壳间归一交叉项有 $C 2^{-\alpha|j-k|/2}$ 上盖。取非负向量的对偶范数，得 $D_j$ 上磁化平均除以 $\sqrt{q(s_j)}$ 后的平方和统一有界。

将小平均变为 (24)，在 $D_j$ 的中部以每个候选点为心取半径 $\lfloor c s_j\rfloor$ 的内盒，$c$ 足够小。将 $W$ 接成自由点，取该点为 (22) 的远端。内盒固定倍内的二点下界由 GKS 保留，二点上界由 [DSS][DSS] 与正臂至多为原二点加 $C q(s_j)$，故内点磁腿比较仍成立。于是中部每一点的磁化至多为整壳平均的固定倍数。取充分大而固定的 $n$，必有一壳满足 (24)，可取 $t=\lfloor3s_j/4\rfloor$。

### 接线吸收

在足够大固定完整缓冲的自由删图 $T$ 上，以 $m_W^T$ 表正钉 $W$ 后的磁化，$\widehat G$ 表接线后的二点。取 (24) 的厚壳 $F$，其内原图二点皆至少 $c q(t)$，$m_W^T(i)\le m_W(i)$。对远端 $a$，由 [DSS][DSS] 和 (20)
$$
 m_W^T(a)\le
 \frac{2\eta}{c\sqrt{q(t)}}
   \max_{i\in F} \widehat G(i,a)
 \le\frac{2\eta}{c\sqrt{q(t)}}\max_{i\in F}G_T(i,a)
       +\frac{2\eta^2}{c}m_W^T(a).
$$
选小 $\eta$ 吸收末项，内点磁腿比较和固定倍径比较给 (5) 第二式。

在完整原格中另将 $U=Q_s^c$ 接成一点，令 $g$ 是两处接线点间二点。取同一厚壳，令 $a_0=\max_F m_W$，$b_0=\max_F m_U\le C\sqrt{q(s)}$。同时接线后二点在 $F$ 到两点分别至多为 $a_0+g b_0$、$b_0+g a_0$。确实，固定 $W+$ 后对 $U+$ 和 $U-$ 两个条件均值，分别以 $(1+g)/2,(1-g)/2$ 混合，半和、半差由 [DSS 定理 1.1][DSS] 分别上盖于单独正钉 $W,U$ 的磁化。于是 (20) 给
$$
 g\le\frac{2(a_0+g b_0)(b_0+g a_0)}{c q(t)} .
$$
固定小 $\eta$，取 $s/r$ 大到 $b_0\le\eta\sqrt{q(t)}$，吸收所有含 $g$ 的项后得 $g\le C\sqrt{q(s)/q(r)}$。接线的各个极限均可先在有限自由盒中做，最后以外正边界单调上盖。

[DSS]: https://arxiv.org/pdf/2107.09243#page=2

## 两短对远离时独立交点的对数增益

本节说明 [Aizenman–Duminil-Copin 式 (3.13)][ADC] 对独立双流的放大不能直接去掉。设两组内部根距分别为 $r_1=|x-y|\ge1$、$r_2=|u-v|\ge1$，跨组最小根距 $R\ge C_0\max(r_1,r_2)$，$C_0$ 足够大且固定。为每组设 $\mathcal T_i=\{2^j r_i:j\ge0,\ 2^jr_i\le R\}$。有

$$
 \begin{aligned}
 q_1(r_1)q_2(r_2)\Pr(I\ne\varnothing)
 \ \asymp\,
 &q_1(R)q_2(R)
     +q_1(R)^2\sum_{t\in\mathcal T_2}\frac{q_2(t)}{q_1(t)}\\
 &\quad+q_2(R)^2\sum_{t\in\mathcal T_1}\frac{q_1(t)}{q_2(t)} .
 \end{aligned}\tag{25}
$$

**上界。** 记 $D_1=\max_{w\in K_1}|w-x|$，$D_2=\max_{w\in K_2}|w-u|$。耗尽段的外域接线给出 $\Pr(D_i\ge t)\le Cq_i(t)/q_i(r_i)$，先在 $t\ge 4r_i$ 使用，再以固定倍径比较补齐。当两枚 $D_i$ 都至少为 $cR$ 时，由独立性给第一项。若 $D_2<cR$，分到 $t\le D_2<2t$，则命中要求 $K_1$ 碰到 $Q_{2t}(u)$。取小的 $c$，(11) 把此概率上盖于 $Cq_1(R)^2/[q_1(r_1)q_1(t)]$，乘第二枚半径的尾界即得第二项。对调两簇得最后一项。

**下界。** 先处理第二项。对 $4r_2\le t\le cR$ 的二幂尺度，取 $o=u+t e_1$，$s=\lfloor t/2\rfloor$，$W=Q_{\lfloor\epsilon s\rfloor}(o)$，$\epsilon$ 如 (10)。每个根都在 $Q_s(o)$ 外。由 (11) 及 (4)，

$$
 \Pr(K_1\cap W\ne\varnothing)
      \asymp \frac{q_1(R)^2}{q_1(r_1)q_1(t)},\qquad
 \Pr(K_2\cap W\ne\varnothing)
      \asymp \frac{q_2(t)}{q_2(r_2)} .
$$

在两簇同时命中 $W$ 的条件下，(12)–(13) 的推导可取空禁集与 $p=1$，故以固定正概率在 $W$ 内相交。再要求 $D_2\le A t$。舍弃的概率至多为第一枚命中概率乘 $Cq_2(A t)/q_2(r_2)$，故 $A$ 足够大时保留固定正比例。每个保留事件都要求 $t/2\le D_2\le At$，每份记录只被固定数目的尺度计入。所用尺度下限可提高到任何固定常数以保证 (13) 的矩条件。被省去的首尾有限个尺度的求和由 (4) 控制，只要最初 $C_0$ 足够大。求和即得第二项的下界，该和末尺度也给出第一项。对调得到第三项。三个下界取最大值证明 (25)。

当两核相同且 $r_1=r_2=r$ 时，(25) 成为

$$
 \Pr(I\ne\varnothing)
   \asymp [1+\log(R/r)]\,[q(R)/q(r)]^2.
 \tag{26}
$$

反观两份单电流 $n_1^{xy},n_2^{uv}$ 的共同并图中四个根同分量的概率 $p_{\rm con}$。由 [ADC 式 (3.11)][ADC]，$2G(x,y)G(u,v)p_{\rm con}$ 正是四阶累积量的相反数。改用 $xu,yv$ 配对，连通概率至多为一，故
$$
 p_{\rm con}\le
  \frac{G(x,u)G(y,v)}{G(x,y)G(u,v)}
   \le C[q(R)/q(r)]^2 .
 \tag{27}
$$

取固定足够大的 $R/r$，即使送 $r\to\infty$，(26) 与 (27) 的差仍有固定正下界。若 $R/r\to\infty$，则 $p_{\rm con}/\Pr(I\ne\varnothing)\to0$。上述对数由可供一枚源簇向另一枚延伸的多档中间半径累积而来。辅助无源流会改变宏观概率，即使小直径交点的概率已经按幂趋零。

还有一个有限图恒等式精确描述放大。对同核同图的两个互不相交的源簇 $K,L$，定义
$$
 D_H(K,L)=\log\frac{Z_H Z_{H-K-L}}{Z_{H-K}Z_{H-L}}\ \ge0 .
$$
非负性由沿碰 $K$ 的键积分 GKS 得到。独立双流的两份簇内权分别乘 $(Z_{H-K}/Z_H)^2$ 和 $(Z_{H-L}/Z_H)^2$。两份单流在共同并图中按指定两对分离时，保留相同的两份簇内权，外部改乘 $(Z_{H-K-L}/Z_H)^2$。两者均除以 $G_H(x,y)G_H(u,v)$。从而
$$
 1-p_{\rm con}= E_{\rm ind}\big[\mathbf1_{K\cap L=\varnothing}e^{2D_H(K,L)}\big] .
 \tag{28}
$$
因此忽略删除两簇引起的配分相互作用便会遇到 (26)–(27) 的差距。式 (28) 在有限图中成立，不需要先认定此随机密度在任意标度极限中一致可积。

## 平移稳定与连续交点测度

本节另假设全格二点 $G_i(0,z)$ 在固定其余坐标时随每个 $|z_j|$ 非增。这个额外条件可由以下逐镜比较保证。对任意过格点或键中点的坐标反射 $\theta$，若正侧不同点 $u,v$ 满足 $J(u-v)\ge J(u-\theta v)$，则取对称自由盒，令 $s_u=(\sigma_u+\sigma_{\theta u})/2$，$d_u=(\sigma_u-\sigma_{\theta u})/2$。固定每点属于 $s$ 或 $d$ 的非零支撑后，$d$ 区域无场且铁磁，故 $G(u,v)-G(u,\theta v)=2 E d_ud_v\ge0$。由对称耗尽得结论。等权 $\ell^1$ 球核满足这个逐镜比较。

取四枚根均在 $O(R)$ 盒内，根距均可比 $R$，允许取整。写
$$
 \mu_i^R=\frac1{R^3q_i(R)}\sum_{z\in K_i}\delta_{z/R},
 \qquad
 \nu_h^R=\frac1{B_R}
    \sum_{z\in K_1,\,z+h\in K_2}\delta_{z/R},
 \quad h\in\mathbb Z^3.
$$
在同一份两簇样本上，存在 $\eta>0$，对所有有界实函数 $f$ 及 $1\le |h|\le R$，
$$
 \boxed{\quad
 E\big| \nu_h^R(f)-\nu_0^R(f)\big|^2
       \le C\|f\|_\infty^2 (|h|/R)^\eta,\qquad
 E|\nu_0^R(1)|^2\le C .
 \quad}\tag{29}
$$
常数只依赖单核比较与根构形的上下界。下文先证明 (29)，再给出连续极限。

### 自由删图的平移均方

令 $Q_s(o)$ 在自由删图 $T$ 中完整，$a$ 在盒外。取足够小固定 $\theta>0$。对支于 $Q_{2\theta s}(o)$ 的任意实向量 $v$，有
$$
 \left|\sum_j v_jG_T(a,j)\right|^2
       \le C\frac{G_T(a,o)^2}{q(s)}\,v^{\mathsf T}Gv ,
 \tag{30}
$$
右边用未删全格二点。为证此式，先给出局部相对密度比较。内组 $W=Q_{2\theta s}(o)$，外组为 $Q_s(o)$ 的补集，二者无直接键。在完整大自由盒内固定内外自旋，余下区域的配分只依赖两组诱导的场 $h,k$，其逐项绝对值至多为两组全正时的 $H,K$。函数
$\log Z(h+k)$ 在有序的 $h,k$ 上矩形混合差非负，由 FKG 逐站积分即可。任意两份内图样和两份外图样产生的绝对混合差至多为极端 $\pm H,\pm K$ 产生的混合差的四倍。确实将每一方向都与其下端 $-H$ 或 $-K$ 作差，展开为四个非负矩形差，各由最大矩形控制。

极端混合差为 $2\log((1+g)/(1-g))$，其中 $g$ 是两组分别接线后的二点。内外接线界给 $g\le1/2$，只需 $\theta$ 足够小。故给定任意两份外图样，内组每个图样条件概率的比有固定上界，归一化时可对另一内图样求和。对外图样取平均，或直接以自由外部的零场 $k=0$ 作比较，得 $T$ 的内组边际至多为全格边际的固定倍数。跨出完整盒的键若已减弱或缺失，仍给出介于 $\pm K$ 之间的外场。

在 $T$ 上给定 $W$ 内图样，$a$ 处的条件均值由 FKG 与翻号上盖于全正钉 $W$ 的磁化，绝对值至多 $C G_T(a,o)/\sqrt{q(s)}$，由 (5)。再用刚证的密度比较控制 $\sum v_j\sigma_j$ 的二矩，得到 (30)。

对任意 $|h|\le\theta s/2$，
$$
 \sum_{|z-o|\le\theta s}
 |G_T(a,z+h)-G_T(a,z)|^2
        \le C s^3 G_T(a,o)^2 |h|/s.
 \tag{31}
$$
事实上，原格二点的单坐标单调性和 (4) 给
$$
 \sum_{|j|\le 4s} |G(0,j+h)-G(0,j)|
 \le C |h|\,s^2 q(s).
$$
沿各坐标逐站望远镜，每条直线的变差至多为过零截面二点的两倍，该截面求和用 $\gamma<2$。在 (30) 取 $v$ 为内小盒中任意单位二范数向量的 $h$ 平移差。对应双差核的绝对行和由上式控制，二范数对偶即给 (31)。

### 二访的平移模

省略核标号，单对根写 $a,b$，$q_R=q(R)$。令
$$
 A(z,w)=q_R^{-2}\Pr^{ab,\varnothing}(z,w\in K).
$$
取 $p>2$ 使 $p\gamma<3$。以下 $\|\cdot\|_{p,M}$ 为 $|z|,|w|\le MR$ 上赋每对站质量 $R^{-6}$ 的 $L^p$ 范数，$M\ge2$。则
$$
 \|A\|_{p,M}\le C(1+M)^C.
 \tag{32}
$$
由 (8)，上盖是三条归一二点腿 $a,z,w,b$ 的乘积及另一种次序之和。每条腿至多 $C[1+(R/(1+|i-j|))^\gamma]$，且每项至少一条腿长为 $R$ 固定倍以上。余下两条的 $p$ 次幂对 $z,w$ 可逐个求和，故 (32) 成立。两变量独立作不超过 $R$ 的平移也成立。

对 $\rho=|h|/R\in[1/R,1]$ 有某个 $\eta_1>0$ 使
$$
 \|A(z+h,w)-A(z,w)\|_{1,M}\le C(1+M)^C \rho^{\eta_1}.
 \tag{33}
$$

取真空双流的 $w$ 分量 $C_w$，记 $\Delta(i,j)=G(i,j)-G_{\mathbb Z^3-C_w}(i,j)$，删根处二点补零。由先删 $w$ 分量的 (7)–(8)，有精确恒等式
$$
 \begin{aligned}
 q_R^2 G(a,b) A(z,w)
  ={}&G(a,z)G(z,w)G(w,b)+G(a,w)G(w,z)G(z,b)\\
   &-E[\Delta(a,z)\Delta(z,b)],\\
 E\Delta(i,j)={}&G(i,w)G(w,j).
 \end{aligned}\tag{34}
$$
对于固定 $w$，$C_w$ 几乎必然有限，故随机余图二点用固定删图的自由极限即可。有限宿主中先算 (34) 再用前述耗尽也给相同结论。

取 $0<\beta<1/(1+2\gamma)$，$s=\lfloor R\rho^\beta\rfloor$，$\tau=\rho^\xi$，$0<\xi<\beta$ 稍后选。只须做 $\rho$ 足够小的情形。丢掉 $a,b,z,w$ 任两站相距小于 $10\tau R$ 的部分，由 (32) 和 Hölder，其 $L^1$ 代价至多 $C(1+M)^C\tau^{3(1-1/p)}$。以下允许常数再乘固定幂 $\tau^{-C}$，但不依赖 $\xi$。在余下区域各原图长腿至多为 $C\tau^{-\gamma}q_R$。由 (31) 前的绝对差行和，(34) 首行两项的归一化 $L^1$ 平移差至多 $C(1+M)^C\tau^{-C}\rho$。对最后一项，按下列三种情形估计。

* 若 $C_w\subset Q_s(w)$，则
  $$
    \Delta(a,z)\le G(a,z)-G_{\mathbb Z^3-Q_s(w)}(a,z)
       \le C\tau^{-C}q_R^2/q(s).
  $$
  第二步由 (7) 和 (11)，因为指定盒的确定删除损失至多为删去碰盒的所有真空簇的平均损失。乘另一因子的均值 $E\Delta(z,b)\le C\tau^{-C}q_R^2$，再除以 (34) 左边的 $q_R^2G(a,b)$，得 $C\tau^{-C}q_R/q(s)$。平移后的项同样处理。
* 对其余大簇，固定 $w$，把 $z$ 区域按边长 $\lfloor\theta s\rfloor$ 的小方块分割。保留与上述良好区域相碰的方块，中心为 $o$。若 $C_w$ 碰到 $Q_s(o)$，此概率由普通双无源接线和 (5) 上盖于 $C\tau^{-C}q_R^2/q(s)$。两损失各用原图长腿上盖，归一化后仍为 $C\tau^{-C}q_R/q(s)$。
* 若大簇避开 $Q_s(o)$，在该方块对两损失的平移差用 (31)，适用于原图与删图。由 Cauchy，方块平均的乘积差至多为 $C\tau^{-C}q_R^2 \sqrt{|h|/s}$。而真空簇 $C_w$ 走出 $Q_s(w)$ 的概率至多 $Cq(s)$，由外域接线平方界。相乘后归一化，得 $C\tau^{-C}\sqrt{|h|/s}\,q(s)/q_R$。

上述方块估计使用整块上的平均来上盖良好区域中的绝对差总量，不按可能很小的良好子集大小再归一。合并后，除丢弃项外归一 $L^1$ 代价至多
$$
 C(1+M)^C\tau^{-C}
  \big[\rho+\rho^{\beta\alpha}
                +\rho^{(1-\beta)/2-\beta\gamma}\big].
$$
先固定 $\beta$ 再选充分小的 $\xi$，即得 (33)。

### 交点数及其极限

对 $f$ 支于 $[-M,M]^3$ 的情形，展开 (29) 左侧，
$$
 R^{-6}\sum_{z,w} f(z/R)f(w/R) A_1(z,w)
 \big[A_2(z+h,w+h)-A_2(z+h,w)-A_2(z,w+h)+A_2(z,w)\big].
$$
由 (32)–(33) 在 $L^1,L^p$ 之间插值得方括号的 $L^{p/(p-1)}$ 范数仍有严格幂上界，再用 Hölder 即得 (29)，暂带 $C(1+M)^C$ 因子。初始二阶矩只用 (32)。

对大于固定常数的 $M$，在 $MR\le |z|,|w|\le2MR$ 的区域，用 (8) 直接得到
$$
 E\left[\nu_h^R\big(\mathbf1_{M\le|\cdot|\le 2M}\big)^2\right]
 \le C M^6
   \left[\frac{q_1(MR)q_2(MR)}{q_1(R)q_2(R)}\right]^3
 \le C M^{6-6\alpha}.
 \tag{35}
$$
确实两端各有一条长腿，另有一条 $z,w$ 间的短腿，两核短腿乘积行和用 (6)。$\alpha>1$ 使二范数尾沿二幂尺度可和。令 $M=\rho^{-\varepsilon}$ 并取足够小固定 $\varepsilon>0$，得到不带 $M$ 的 (29)。

把 $K_i/R$ 视为随机非空紧集。由外域接线界，越出半径 $M$ 大盒的概率至多 $C M^{-\alpha}$。由一访式，$\mu_i^R$ 的局部质量期望有界，(29) 给 $\nu_0^R$ 的总质量二矩有界。因此上述紧集、两份占据测度与交点测度联合紧，测度可取弱拓扑。考虑任一共同极限 $(K_i^\infty,\mu_i,\nu)$，其中两组 $(K_i^\infty,\mu_i)$ 仍相互独立。任取非负紧支光滑函数 $\phi$ 且 $\int\phi=1$，记 $\phi_\varepsilon(v)=\varepsilon^{-3}\phi(v/\varepsilon)$。则对任意连续有界 $f$，
$$
 \boxed{\quad
 \nu(f)= L^2\!-\!\lim_{\varepsilon\downarrow0}
   \iint f(x)\phi_\varepsilon(y-x)\,d\mu_1(x)d\mu_2(y).
 \quad}\tag{36}
$$
在格上双积分正是 $R^{-3}\sum_h\phi_\varepsilon(h/R)\,\nu_h^R(f)$。先固定小 $\varepsilon$ 取大 $R$，由 (29) 与权总和趋一，该表达式和 $\nu_0^R(f)$ 的均方差上极限至多 $C_\phi\|f\|_\infty^2\varepsilon^\eta$。在联合极限中用非负连续函数截断及单调收敛，保留同一上界。故交点质量由两份占据测度确定，平滑核任选。

### 局部接触与支撑

在上述联合极限上，几乎必然
$$
 \boxed{\quad
 \operatorname{supp}\mu_i=K_i^\infty,\qquad
 \operatorname{supp}\nu=K_1^\infty\cap K_2^\infty .
 \quad}\tag{37}
$$

说明 (16) 的局部变体。固定全格区域 $D$，取 $U\subset D$ 与 $D^c$ 和全部端点的距离至少 $l$。只在 $D$ 内保留交点，记为 $J=I_p\cap D$。令
$F(t,U)=\Pr(J\cap U\ne\varnothing,\ d(J)\le t)$。
把 (14) 的禁集改为 $D\setminus Q_s(o)$ 中另一簇的保留点。对 $s\le c l$，用与 (16) 相同的盒覆盖，中心只需取使 $W$ 遇 $U$ 的那些。写 $U^{+a}=\{z:\operatorname{dist}(z,U)\le a\}$，则
$$
 \begin{aligned}
 F(c_3s,U)&\le C[F(2s,U^{+2s})-F(c_3s,U^{+2s})],\\
 \Pr(\operatorname{dist}(K_1\cap U,K_2\cap U)\le c_3s,\ J=\varnothing)
          &\le C F(2s,U^{+2s}) .
 \end{aligned}\tag{38}
$$
第一行取 $J\cap U$ 中一点选盒，第二行取相近的一对点选盒。反向仍按实际保留点定位，所有记录仅计固定次数。由于 $F(c_3s,U^{+2s})\ge F(c_3s,U)$，第一行仍给严格收缩。以公比 $2/c_3$ 迭代，全部扩大费用至多常数乘最后一档半径，所以可一直迭代到 $c' l$。沿用 (17) 的起始尺度选择及 (2) 的取法，得到对 $1\le r\le l,\ n\ge1$，
$$
 \Pr\{\operatorname{dist}(K_1\cap U,K_2\cap U)\le r,\ |I\cap D|\le n\}
 \le C[(r/l)^\delta+(n/B_l)^{\delta'}].
 \tag{39}
$$

单簇版本将「两簇均入盒」改成「单簇入盒」，在 (12) 中只保留对应的一份因子。其余推导完全相同，(6) 改用单核行和，$B_l$ 换为 $l^3q_i(l)$。得到
$$
 \Pr\{K_i\cap U\ne\varnothing,\ |K_i\cap D|\le n\}
         \le C[n/(l^3q_i(l))]^{\delta''}
 \tag{40}
$$
对某个 $\delta''>0$ 成立。

在极限中，支撑的正向包含由联合极限直接得到。为得反向，抽取根位置收敛的子列，并用可数对有理开盒 $U_0\Subset D_0$，其闭包远离各极限根。以 $U,D$ 为分别放大 $R$ 倍的内盒与稍小于 $D_0$ 的缓冲盒，$l$ 取固定小倍 $R$。可在共同几乎必然收敛的表示上使用 (39)。若极限两集在 $U_0$ 内相交而 $\nu(D_0)=0$，则两枚格簇在 $U$ 内的距离为 $o(R)$，且 $D$ 内交点数为 $o(B_R)$。先取 $r$ 为任意小固定倍 $R$、$n$ 为任意小固定倍 $B_R$，再送两个倍数到零，(39) 排除此事。每枚根附近的另一簇由 (15) 排除，故交点支撑相等。对单簇亦用 (40)。根本身可由闭包补入，因为有限程使紧集极限连通，且每枚簇含相距正距离的两根。这证明 (37)。

例如，$\Pr(I\ne\varnothing)$ 沿该共同子列收敛到 $\Pr(K_1^\infty\cap K_2^\infty\ne\varnothing)$。上极限由紧集的闭相交关系给出，下极限由 (37) 与 $\nu(1)>0$ 的开条件给出。

### 交集维数

离开各根的紧盒里，(12) 的无禁集版本或直接 (8) 给 $\nu$ 的 $t$ 阶 Riesz 能量有限，$0<t<3-2\gamma$。具体地，以连续截断核 $\min(N,|x-y|^{-t})$ 取极限，非对角项的期望上盖于固定常数乘
$\sum_{j\ge0}2^{-j(3-2\gamma-t)}$，
对角项的上盖为 $C N/B_R$，固定 $N$ 时趋零。送 $N\to\infty$ 即可。对一枚边长 $\varepsilon$ 的格化物理小盒，两簇均命中的概率由 (11) 上盖于 $C\varepsilon^{2\alpha}$。把小盒略扩成开盒后，用紧集收敛的开集下极限把同一上盖传入极限。以二幂盒覆盖，再用 (37) 及有限能量的维数下界，几乎必然在非空交集上有
$$
 3-2\gamma\le\dim_{\mathrm H}(K_1^\infty\cap K_2^\infty)
             \le3-2\alpha .
$$
分别保留两核的幂次时，上下界为 $3-\gamma_1-\gamma_2$ 与 $3-\alpha_1-\alpha_2$。若各自的二点在无穷远正则变化，指数为 $-p_i$ 且 $1<p_i<3/2$，可令两组幂逼近 $p_i$，得到精确维数 $3-p_1-p_2$。没有把正则变化作为 (29)–(37) 的输入。
