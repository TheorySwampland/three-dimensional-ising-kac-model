# 双电流交点、临界形变与 Lee–Yang 热迹

这里处理 [Aizenman–Duminil-Copin 式 (3.14)、(4.3)][ADC] 里的两枚独立源簇。每枚都由一份两源电流加一份独立无源电流构成。允许两枚簇来自不同的临界核，分别在自己的临界点抽样。

在下述单核假设下，两簇宏观靠近却完全不交的概率受严格幂控制。若相交，交点总数介于一和自然规模的一小部分之间的概率也有严格幂上界。关键是外部禁集可以是另一枚簇给定后留下的任意集合，要求避开它的概率可以任意小。条件估计必须保留这个小因子。

* (1)–(3) 给独立双流的近遇、少交点及一次交点估计。证明只用 (4) 和全正边界中心磁化的上界，接线依据在 (18)–(24)。
* (25)–(28) 给两对根相距较远时的跨核估计。同核时，用独立双流替代原来两份单流的共同并图会多出一个对数因子。
* 在额外的逐坐标单调性下，(29)–(40) 从任意一组联合极限上的两份占据测度恢复交点测度及支撑，允许异核。没有假定单个模型已选出唯一的簇律。
* (41)–(52) 研究原来两份单流在共同并图中分离的记录，给出共同割边、局部旋转和真实相接的判据。这里尚缺分离权下的配分密度一致可积性。也没有从独立交点的估计推出不同核的磁场同律。
* (53)–(56) 处理未除以交点尺度的近接计数，给独立避交记录上的指数矩和零和位移比较。
* (57)–(63) 只用有限图的双流删簇，推出非负场下的 Bernstein 型符号和二次卷积键方向的显式比较。
* (64)–(71) 给逐键有序图的 Lee–Yang 热迹单调性，以及跨核磁场全律的单向热迹判据。判据允许各窗自行定标，检验区域只需一只固定开盒。尚需在临界核之间证明 (70)。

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

关键是 (7) 右边即使按访问事件倾斜，仍以高概率保留中心的完整缓冲。若 $S\subset Q_s(o)^c$，$Q_{\ell}(o)$ 在 $H$ 内完整，$s\ge L'\ell$，设 $\mathcal B$ 表删除的分量碰到 $Q_\ell(o)$。对 (7) 右边加 $\mathbf1_{\mathcal B}$，所得值至多为

$$
 C\,\frac{q(s)}{q(\ell)}\,
     G_H(a,b)\Pr_H^{ab,\varnothing}
              (K\cap S=\varnothing,F).
 \tag{9}
$$

证明时回到同一份带源双流，在避开 $S$ 且满足 $F$ 的记录中，先揭整枚 $K$。其余仍为 $H-K$ 的双无源。此时 $\mathcal B$ 要求这份余图双无源连接 $S$ 与 $Q_\ell(o)\setminus K$。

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

* 取有限个固定格偏移的并，允许把 $K_2$ 平移后再判交。每个偏移的根距仍可比 $R$，对少交点或小直径事件用并集上盖。若两簇以至多 $r$ 的距离靠近，(1) 还控制了全部精确交点都消失的概率。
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

## 同一并图中两枚分离簇的贴近

本节两电流同核。有限图 $H$ 以 $J_e\ge0$ 表已含逆温的无向键强度，$Z_H$ 用公平独立自旋先验归一。令 $\mathcal S_{xy;uv}$ 表源为 $xy,uv$ 的两份电流之并图中，$x,y$ 在分量 $C$，$u,v$ 在另一分量 $D$ 的未归一测度。分母为 $Z_H^2$，故总质量为 $G_H(x,y)G_H(u,v)(1-p_{\rm con})$。同点源对仍指定根。给定非负窗 $f$，以 $\mathcal S_f$ 表对四个根用 $\prod_{i\in\{x,y,u,v\}} f_i$ 求和所得测度，乘积按四枚带编号标签计重数。写 $X=\sum_i f_i\sigma_i$，$V=E X^2$。由换源，

$$
 \mathcal S_f(1)=\frac{E X^4-V^2}{2}.
$$

### 配分密度的大值

以 (28) 表示同一并图中的分离权。式 (1) 的直接推论是对宏观分离的四根，任意 $0\le t<1$ 有
$$
 E_{\rm ind}\big[
   \mathbf1_{\{K\cap L=\varnothing,\ \operatorname{dist}(K,L)\le r\}}
        e^{2t D_H(K,L)}\big]
 \le C (r/R)^{\delta(1-t)} .
 \tag{41}
$$
这里及下文用全格期望时，$D_H$ 对固定有限 $K,L$ 取自由耗尽极限，由各有限删点配分比得到。式 (28) 沿耗尽对固定四根仍成立，因分离权的两枚簇边际分别由普通源簇律乘 $G_H(x,y)G_H(u,v)$ 上盖，而普通源簇对固定根紧。式 (41) 正是 (1) 与 (28) 的 Hölder 插值。

对互不相交的站集 $A,B$，令 $U(A)$ 为双真空中所有碰 $A$ 的分量之并。还有
$$
 \Pr_H^{\varnothing,\varnothing}(A\not\leftrightarrow B)
   = E_{H-B}^{\varnothing,\varnothing} e^{-2D_H(U(A),B)}
   \le e^{-2D_H(A,B)} .
 \tag{42}
$$
逐份揭 $U(A)$ 并对照两宿主外配分即得等式。$D_H$ 对每个集合的包含非减，由先删较小集合再在余图删增量，利用 (28) 前的非负性即得。于是 (41) 在 $t=1$ 若仍有不趋零的贴近权，该部分必由很强的相互作用提供。具体说，对 $0<\beta<\delta/2$，同一并图的分离权除以 $G_H(x,y)G_H(u,v)$ 后，满足
$$
 \Pr_{\rm sep}^{\rm sub}\!\left\{
 \operatorname{dist}(C,D)\le r,\
 \Pr_H^{\varnothing,\varnothing}(C\not\leftrightarrow D)
                       \ge (r/R)^{2\beta}\right\}
 \le C(r/R)^{\delta-2\beta}.
 \tag{43}
$$
内层为给定 $C,D$ 后的全新双真空。证明由 (42) 得 $e^{2D_H}\le (R/r)^{2\beta}$，代入 (28) 的密度式后用 (1)。这里 $\Pr_{\rm sep}^{\rm sub}$ 为包含分离条件的次概率，未再除以分离概率。对 $t=1$ 的完整贴近事件尚未得到同样的消失结论。

### 一条共同割边

设 $e=zw$ 且 $J_e>0$。在两份源改成 $xu,yv$ 的电流 $n_1,n_2$ 中取事件 $L_e$。要求 $n_1(e)=n_2(e)=1$，删掉该键后 $x,y,z$ 在同一分量，$u,v,w$ 在另一个分量。则
$$
 \boxed{\quad
 J_e^2\,\mathcal S_{xy;uv}(z\in C,\ w\in D)
      = G_H(x,u)G_H(y,v)\Pr_H^{xu,yv}(L_e).
 \quad}\tag{44}
$$
左边记录中该键原本空。在 $C$ 内换 $y,z$ 两源，在 $D$ 内换 $u,w$ 两源。第一色此时的源为 $x,z,u,w$，第二色为 $y,z,v,w$，重合时按奇偶抵消。向 $e$ 两色各放一单位恰产生右侧源。换源在有标号单位分配上可逆，添加两单位的权比为 $J_e^2$。反向先删去这两单位，按相同的并图规则还原。因而真实贴近的期望边数可等价写成另一配对中共同割边的期望计数。

还可用一份随机删图表达。令 $C$ 是源对 $xy$ 按 $f_x f_yG_H(x,y)/V$ 取样后、$xy,\varnothing$ 的完整分量，$T=H-C$。任意实边表 $a(z,w)$ 皆有
$$
 \mathcal S_f\left(\sum_{z\in C,w\in D} a(z,w)\right)
     = V E_C\sum_{z\in C,w} a(z,w)\,(G_T f)(w)^2 .
 \tag{45}
$$
由先揭 $C$，再以 (8) 作一次访问即得。若 $a$ 为相邻指示，这正计量孔邻位上的磁响应平方。两份独立 $T$ 自旋在各站加竖键 $t\sum_w b_w\sigma_w\tau_w$，交叉磁二点 $E_t[X(\sigma)X(\tau)]$ 在零处的导数等于 $\sum_w b_w(G_T f)(w)^2$，故 (45) 可看作取 $b_w=\sum_{z\in C}a(z,w)$ 的竖键导数。孔邻位缺乏 (31) 所需的完整缓冲。

### 一键中心化

令 $g=G_H(z,w)$，$g_0=G_{H-C-D}(z,w)$，后者缺点补零。写 $N_e$ 为两色总电流在标记分量 $C,D$ 内的 $e$ 上单位数，未在其中取零。记 $\mathrm{same}$ 为 $z,w$ 在同一枚标记分量内，$\mathrm{split}$ 为它们分别在两枚标记分量内，均包括两种次序。则
$$
 \mathcal S_f(\mathrm{split})
 = \frac12(\partial_{J_e} V)^2+
 \mathcal S_f\!\left[(g-g_0)^2+
       \mathbf1_{\mathrm{same}}-\frac{g}{J_e}N_e\right].
 \tag{46}
$$

取两份独立自旋 $\sigma,\tau$，令 $s=(\sigma+\tau)/\sqrt2$，$d=(\sigma-\tau)/\sqrt2$，$\xi_i=\sigma_i\tau_i$。设 $S=\sum_i f_i s_i,\ D_f=\sum_i f_i d_i$。公平先验下每点向量 $(s_i,d_i)$ 均匀取 $\pm\sqrt2 e_1,\pm\sqrt2 e_2$。展开 $\exp\sum_{ij}J_{ij}(s_i s_j+d_i d_j)$，每点的各条入边和标记须在同一轴，总度加标数为偶。故在插入 $F=S^2D_f^2$ 时，两种轴的标记必须分属两个不同分量，其余分量各自任选一轴。逐总电流的颜色计数恰与 $\mathcal S_f$ 相同。具体地，总单位数为 $j$、并图有 $c$ 个分量时，局部矩给 $2^{j+2-|H|}$，其余自由配色有 $2^{c-2}$ 种。两色整数电流按指定源分配标号单位数则为 $2^{j+c-|H|}$。因此
$$
 E F=\mathcal S_f(1),\quad
 E[F\xi_z\xi_w]
  =\mathcal S_f(\mathbf1_{\rm same}-\mathbf1_{\rm split}+g_0^2),\qquad
 \partial_{J_e} E F
  =\mathcal S_f(N_e/J_e+2g_0-2g).
$$
第二式外部自由分量的符号平均只保留 $z,w$ 在同一分量时的贡献，第三式用外配分和归一导数。另一方面
$$
 E[F(\sigma_z\sigma_w-g)(\tau_z\tau_w-g)]
                 =-\tfrac12(\partial_{J_e}V)^2
$$
由 $F=(X(\sigma)^2-X(\tau)^2)^2/4$ 和独立性得到。展开左边代入即得 (46)。

余项在单簇权下存在一次精确抵消。用 (45) 中的 $C,T$，令 $g_C=G_T(z,w)$，$N_e^C$ 只计 $C$，且
$$
 b(C)=(g-g_C)^2+\mathbf1_{\{z,w\in C\}}-gN_e^C/J_e .
$$
则 $E_C b(C)=0$。证明在上式改用 $F=S^2$，对两份独立自旋的中心化边积给零，展开只需一枚标记分量。给定 $C$，在 $T$ 中对 $D$ 使用同一单簇恒等式，得到
$$
 \mathcal S_f(\mathrm{split})-\tfrac12(\partial_{J_e}V)^2
     = V E_C\!\left[V_T b(C)-(g-g_C)\partial_{J_e}V_T\right],
 \quad V_T=f^{\mathsf T}G_T f .
 \tag{47}
$$
确实，展开 $(g-g_0)^2$ 后的交叉项合并 $D$ 的单位数，正给 $-(g-g_C)\partial_{J_e}V_T$。若 $e$ 缺失，余图导数为零。右侧后一项非正，前项带有 $V_T$ 权，不能只由 $E_C b(C)=0$ 消去。

## 局部旋转和四个标记

以下是另一个非负图计数。取 $z$ 满足 $f_z=0$，在两个副本的共同玻尔兹曼指数中只把 $z$ 处的二维向量旋转角度 $\theta$。以公平双自旋先验记该指数权的积分为 $W(\theta)$，归一期望为 $E_\theta$。不论用 $(\sigma,\tau)$ 还是 $(s,d)$ 坐标，至多将 $\theta$ 改成 $-\theta$，在零处的二阶导数相同。置
$$
 \mathcal P=\tfrac12(S^4-6S^2D_f^2+D_f^4),\qquad
 K=E_0\mathcal P=3V^2-E X^4.
$$

构造 $H'$，把 $z$ 换为互不直接连接的两枚站 $z_+,z_-$，各自继承原有的全部入边和相同强度。两站上 $f$ 皆零。$\deg(z_-)$ 表示在并图中按重数计的总度。则
$$
 \boxed{\quad
 -\left.\frac{d^2}{d\theta^2}
       [W(\theta) E_\theta\mathcal P]\right|_{\theta=0}
 \ \ge\ 4 Z_{H'}^2\,
 \mathcal S_{H',f}(z_+\in C,\ z_-\in D,\ \deg(z_-)=2).
 \quad}\tag{48}
$$

**逐图证明。** 保留四个有编号的外标，在 $(s,d)$ 中用对称四阶张量收缩四个轴标签。张量全同色取 $1/2$，两两分色取 $-1/2$，其余取零。给定一张总电流图 $n$，总单位数 $j$，站数 $|H|$，记 $m$ 为 $z$ 的总度。除 $\prod_e J_e^{n_e}/n_e!$ 外，局部矩仍给因子 $2^{j+2-|H|}$。删去 $z$，记各外部分量悬在 $z$ 的半边数为 $\ell_i$，标数 $k_i$，则 $\ell_i+k_i$ 皆偶。每个外部分量选一轴，$z$ 也选一轴。与 $z$ 同轴的每条悬边贡献 $\cos\theta$，异轴者贡献 $\pm\sin\theta$，后一符号对固定的 $z$ 轴相同。

不带悬边而带两标的分量在求色和时消失，因为张量的任一对迹为零。若四标都在不带悬边的单个分量内，剩余带悬边分量的 $\ell_i$ 皆为正偶数。对每个这样的分量，求色和给 $\cos^{\ell_i}\theta+\sin^{\ell_i}\theta$，零处二阶导数非正，故本项满足所需符号。

余下情形四标全在带悬边的分量中。固定 $z$ 的轴。零处二阶只需计全部同轴和恰有两条悬边异轴的配置。前者给 $-m/2$。后者必须将若干完整外部分量翻为另一轴，所选 $\ell_i$ 总和为二。若所选标数为零或四，贡献 $+1$，若为二则贡献 $-1$。正项个数至多 $m/2$。确实单枚 $\ell_i=2$ 的正项各用两条独有悬边。两枚 $\ell_i=1$ 组成的正项需要 $k_i=1,3$ 各一次，这种配对至多一组，且与前类所用悬边不重合。因此负二阶导数至少为所选标数为二的配置数。

只计其中恰选后两枚标记的组。将翻轴分量的所有悬边接到 $z_-$，其余接到 $z_+$，得到 (48) 右侧的总电流图。反向将两站合并即可复原。由于两站分量互不连通，来自同一邻点的平行单位不会分接两站，边阶乘不变。若另有 $k$ 枚不带悬边的自由分量，左侧每个这样的选择至少贡献
$2^{j+2-|H|}\,2^{k+1}$
倍的边权，已计 $z$ 的两种轴。右侧乘四之前的配色数为
$2^{j+(k+2)-(|H|+1)}$。两者之比为四。有限图指数级数及其二阶导数绝对收敛，遂得 (48)。

### 归一化与真空项

在一份原自旋中令 $H_z=\sum_i J_{zi}\sigma_i$，$T_z=\sigma_z H_z$，
$B_z=H_z^2-(1+2E T_z)T_z$。对自旋多项式 $A$，用 $D_A$ 表玻尔兹曼指数加 $tA$ 后在零处的导数。直接微分有
$$
 \begin{aligned}
 -\partial_\theta^2 E_\theta\mathcal P|_0
   &=-D_{B_z}K+6(D_{T_z} V)^2,\\
 a_H:=-\partial_\theta^2\log W(\theta)|_0
   &=2[E T_z+(E T_z)^2-E H_z^2]\ \ge0.
 \end{aligned}\tag{49}
$$
确实，一阶指数导数可取 $\tau_z H_z(\sigma)-\sigma_z H_z(\tau)$，二阶指数导数为 $-T_z(\sigma)-T_z(\tau)$。对两份偶多项式 $F(\sigma),G(\tau)$，归一乘积期望的二阶导数是
$$
 D_{B_z}E F\cdot E G+E F\cdot D_{B_z}E G
   -2(D_{T_z}E F)(D_{T_z}E G).
$$
用 $\mathcal P=-(X(\sigma)^4-6X(\sigma)^2X(\tau)^2+X(\tau)^4)/2$ 即得。$a_H\ge0$ 亦由 (48) 证明中没有标记时的偶数悬边计数得到。

把 (48) 左侧除以 $W(0)=Z_H^2$，得到
$$
 -D_{B_z}K+6(D_{T_z}V)^2 +a_H K .
$$
还可只支付与标记分量有关的真空差。以 $\mathcal C_f$ 为零角度时对总图和四枚外标的非负测度，取四标全连通的权，分母 $Z_H^2$。张量求色使其总质量恰为 $K$。记四标分量为 $L$。当 $z\notin L$ 时，(48) 的负导数来自余图 $H-L$ 的真空，故
$$
 -D_{B_z}K+6(D_{T_z}V)^2
  +\mathcal C_f\!\left[a_H-\mathbf1_{\{z\notin L\}}a_{H-L}\right]
 \ \ge\
 4\,(Z_{H'}/Z_H)^2\,
 \mathcal S_{H',f}(z_+\in C,\ z_-\in D,\ \deg(z_-)=2).
 \tag{50}
$$
式 (50) 保留了对数配分项，不能从未归一逐图符号直接推断归一后的导数符号。式 (47) 的带权单簇项和 (50) 的真空差都是继续比较真实近接时需另外控制的量。

## 真实分离簇在极限中是否相接

现在保持同核，四根彼此距离在 $R$ 的两个固定正倍数之间。用 (43) 的真实分离次概率 $\mathfrak m_R$，两枚独立双流的概率记为 $\mathfrak q_R$，以后者上的 $C,D$ 也表示对应的两枚分量。令
$$
 L_R=\mathbf1_{\{C\cap D=\varnothing\}}e^{2D_H(C,D)},
 \qquad
 b_R(C,D)=\Pr_H^{\varnothing,\varnothing}(C\not\leftrightarrow D) .
$$
$L_R$ 在有交时直接定义为零。全格上按 (41) 后的说明取极限，则 $d\mathfrak m_R=L_R\,d\mathfrak q_R$。

### 固定正间距

若两组有限站集均在 $Q_{M R}$ 内，距离至少 $\varepsilon R$，则对充分大 $R$，
$$
 b_R(C,D)\ge c_{\varepsilon,M}>0,\qquad
 D_H(C,D)\le C_{\varepsilon,M}.
 \tag{51}
$$

证明只需上盖将两组分别接成自由点后的二点 $g(C,D)$，使其与一相隔固定正量。这样由双真空接线平方界和 (42) 即得 (51)。删去 $C,D$ 后的余图记为 $T$，两组钉正时对 $T$ 的诱导场分别为 $H_C,H_D$。由于没有直接跨边，
$$
 \operatorname{arctanh}g(C,D)
     =\tfrac12[\log Z_T(H_C+H_D)-\log Z_T(H_C-H_D)].
$$
把 $C$ 分成固定数目小片 $C_j$，每片在半径 $\theta\varepsilon R$ 的盒内。写 $H_C=\sum_j H_j$，$H_j$ 是该片诱导的正场。沿上述对数差逐片加入 $H_j$。每一步的增量等于两倍的有效耦合，后者定义如下。在 $T$ 上接两枚自由端 $a,b$，与 $T$ 的键分别为 $H_j/2,H_D$，在 $T$ 内另加共同场 $\sum_{i<j}H_i+H_j/2$。把所有其余自旋求和，两端边际的对数密度含一项 $J_{\rm eff}\sigma_a\sigma_b$，系数是四种端点条件配分的交叉对数比的四分之一，故增量确为 $2J_{\rm eff}$。

在 $a$ 另加一项场抵消其有效单站场。由 FKG，$J_{\rm eff}\ge0$，此时将 $b$ 的符号从负变正使 $a$ 的均值上升 $2\tanh J_{\rm eff}$。由 [DSS 定理 1.1][DSS]，该量至多是去掉全部背景场时的同一增量。再以 GKS 增域、放大两端键，得 $\tanh J_{\rm eff}\le g(C_j,D)$。内外接线界使后者至多 $1/2$，只须固定充分小的 $\theta$。于是
$$
 \operatorname{arctanh}g(C,D)\le
           2\sum_j\operatorname{arctanh} g(C_j,D)\le C_{\varepsilon,M},
$$
证毕。若另需相反方向的显式界，令 $E(C,D)$ 表直接跨键集，则
$D_H(C,D)\ge\sum_{e\in E(C,D)}\log\cosh J_e$。
这是因为在加回这些直接键时，只有 $Z_H$ 改变，每键使配分至少乘 $\cosh J_e$。

### 等价判据

下列条件等价。

* $\displaystyle\lim_{\varepsilon\downarrow0}\limsup_{R\to\infty}
    \mathfrak m_R\{\operatorname{dist}(C,D)\le\varepsilon R\}=0$。
* $D_H(C,D)$ 在 $\mathfrak m_R$ 下渐近紧。
* $L_R$ 在 $\mathfrak q_R$ 下渐近一致可积。
* $1/b_R(C,D)$ 在 $\mathfrak m_R$ 下渐近紧。

第二、三条由密度恒等式等价。第四条以 (42) 推第二条。若第一条成立，因两枚分量的次概率边际由未偏置的双流源簇律控制，缩放后外径渐近紧，故由 (51) 得第四条。最后，若第二条成立，在 $D_H\le A$ 上用 (1) 及有界密度 $e^{2A}$ 控制空交近遇，取 $R\to\infty$、$\varepsilon\downarrow0$ 后再令 $A\to\infty$，即得第一条。

更具体地，在 $\mathfrak m_R$ 下，给定分离记录另抽可数份独立的全格双真空。令 $J_k$ 表第 $k$ 份中有某枚分量同时碰到 $C$ 与 $D$ 的指示量。对任一共同弱极限
$$
 (C/R,D/R,b_R,(J_k)_{k\ge1})
       \Longrightarrow (\mathscr C,\mathscr D,b,(j_k)_{k\ge1})
$$
有几乎处处的等价
$$
 \mathscr C\cap\mathscr D\ne\varnothing
 \quad\Longleftrightarrow\quad b=0
 \quad\Longleftrightarrow\quad j_k=1\quad\text{对全部 }k .
 \tag{52}
$$
确实，正距离时 (51) 给 $b>0$，零距离时 (43) 排除 $b>0$。这两步可先对紧集大小及距离取可数截断，再用开集下极限。给定极限两簇与 $b$，指示量仍为成功率 $1-b$ 的条件独立 Bernoulli 变量，因为每个有限柱事件条件概率都是 $b$ 的连续多项式。此论证对有限次概率直接适用，或先加一个孤立墓地状态再取极限。

式 (52) 表明，排除真实相接所需的是新双真空**非连接**概率不在零处积累质量。独立源簇的 (1) 只能控制已经有某份真空不连接的记录，尚未排除所有新真空均连接的极限部分。

## 未归一的短距接触

这里给两项可以在取绝对值之前控制的原始计数。第一项允许完全避交及分数次配分密度，第二项允许直接利用有限程位移权的零和。

### 短路插入

仍用两份独立双流，允许异核。对固定有限位移集 $E$，记
$$
 N_h=\sum_z\mathbf1_{\{z\in K_1,\ z+h\in K_2\}},\qquad
 N_E=\sum_{h\in E}N_h .
$$
在 (1) 的根距条件下，存在 $a>0$ 使
$$
 \boxed{\quad
 E_{\rm ind}\big[\mathbf1_{\{I=\varnothing\}}(e^{a N_E}-1)\big]
       \le C B_R^{-\delta'} .
 \quad}\tag{53}
$$
特别地，所有固定阶近接计数矩在避交事件上的未归一权都趋于零。这里不除以 $B_R$。

只需处理单个非零 $h$，因为 $N_E$ 至多为最大项乘 $|E|$。选第一枚核的一条从 $0$ 到 $h$ 的固定简单正键路 $P$，长度 $l$，全路在半径 $D$ 内。存在这条路只用正键位移生成全格。在 $I=\varnothing$ 时，对每个计入 $N_h$ 的 $z$，沿 $z+P$ 取首次碰第二簇的位置，再向前回溯到此前最后一次碰第一簇的位置。此段从第一簇出发，除末点外不碰第二簇，除起点外不碰第一簇。确定性贪心选取互距都大于 $2D$ 的一批起始平移 $z$，其数 $m$ 满足 $m\ge c_D N_h$。

固定选出的 $k$ 条路段。在第一枚簇外的余图双真空中，要求这 $k$ 段除起点外的全部站都是孤点，条件概率至少 $e^{-Ck}$。这是因为删掉所涉边的配分比平方至少为其总键强的负二倍的指数，且这些站只依赖两枚已揭的完整源簇。向第一组中的第一色沿各段逐边添加两个单位，奇偶不变，权比至少 $e^{-C'k}$。每条段恰增加一个交点，故新交点集合大小恰为 $k$。从输出记录和每个新交点在固定路 $P$ 中的首尾两个索引可还原全部操作，原像数至多 $[(l+1)^2]^k$，无需再乘 $k!$。于是
$$
 E_{\rm ind}\!\left[\mathbf1_{\{I=\varnothing\}}\binom{m}{k}\right]
       \le A^k\Pr(|I|=k) \quad (k\ge1).
 \tag{54}
$$
可固定有限的簇对先在包含全部路段的自由盒中计算，先穷竭再扩大所计的簇对范围。等价地，在盒内只用离边界至少 $D$ 的候选平移，耗尽时用有限簇律的全变差收敛和截断，故无边界损失。乘以 $(2A)^{-k}$ 并求和，用 (2) 和 $\sum_{k\ge1}2^{-k}k^{\delta'}<\infty$，得 (53)。

回到同核，对 $0\le t<1$ 和任意固定整数 $j\ge1$，有
$$
 E_{\rm ind}\!\left[\mathbf1_{\{I=\varnothing\}}
          e^{2tD_H(K_1,K_2)} N_E^j\right]
   \le C_j (1-t)^{-j} B_R^{-\delta'(1-t)} .
 \tag{55}
$$
由 (28)、Hölder 和 (53) 得到，其中用到 $x^p\le(Cp)^p(e^{a x}-1)$ 对 $p\ge1$ 及非负整数 $x$ 成立。故即使 $t$ 随 $R$ 增大，只要
$\delta'(1-t)\log B_R-j\log(1/(1-t))\to+\infty$，
右侧仍趋零。没有将此结论延到 $t=1$。

### 零和位移权

对任意两枚满足 (4) 的核，第一簇的端点按
$f_1(x/R)g_1(y/R)G_1(x,y)$
归一抽取，第二簇按同样形式用 $f_2,g_2,G_2$，二者独立。四窗均为非零非负紧支光滑函数。记 $B_R=R^3q_1(R)q_2(R)$，此处 $R$ 为窗尺度。对有限支撑位移权 $b$，设 $\sum_h b(h)=0$。设有界泛函 $F_R(K_1,K_2)$ 满足 $\|F_R\|_\infty\le M_R$ 及
$$
 |F_R(K_1,K_2+h)-F_R(K_1,K_2)|
       \le L_R |h|/R,\qquad h\in\operatorname{supp}b .
$$
则
$$
 \left|E_{\rm ind}\!\left[F_R \sum_h b(h)N_h\right]\right|
       \le C_b(M_R+L_R)B_R/R .
 \tag{56}
$$
这里的 $L_R$ 只是平移常数，与前节的密度无关。若 $b$ 对称且泛函还有二阶中心差上界 $L'_R|h|^2/R^2$，则右侧可换为 $C_b(M_R+L_R+L'_R)B_R/R^2$。特别地，各常数有界时，仅一次差就给未归一接触量趋于零，因为 $\alpha>1$。

证明对每项同时平移第二簇及其两根，使 $N_h$ 变成 $N_0$。原来第二簇的两枚窗相应平移 $h/R$，分母和二点均不变。将泛函乘两枚窗后作差，未平移项因零和消失。各差绝对值由假设和窗的一阶导数上盖，支撑可统一放大到固定紧盒。对称情形配对 $h,-h$ 后用离散乘积差，交叉项只需两枚一阶差。为估计剩余计数，用 (8) 对每个窗对求和，除回其归一分母后有
$$
 \Pr_i(z\in K_i)\le C q_i(R)(1+|z|/R)^{-2\alpha}.
$$
对放大后的有界窗用原分母同样成立。两上盖相乘求和至多 $C B_R$，证明 (56)。若同时保留 $\mathbf1_{\{I=\varnothing\}}$ 这一不连续因子，则对任意有界泛函可改用 (53)，无须零和。具体地，四根跨组距离小于 $R^{1/2}$ 的概率至多 $C R^{-3/2}$，在其余构形按 (6) 代入 (53)，得到严格幂衰减。

## 非负源的平方场强与旋转产生的双键

对 (49) 的有号方向 $B_z$，零场二点和正场压强另有严格比较。本节全在有限零场铁磁图上，无须 (4)。写 $P_H(h)=\log E_H e^{\sum_i h_i\sigma_i}$。对每条键 $e=ab$（也可以原强度为零）和任意非负站权 $h$，
$$
 R_e(s)=\partial_{J_e}P_H(\sqrt s\, h)
   =\langle\sigma_a\sigma_b\rangle_{\sqrt s h}-G_H(a,b)
       \qquad (s\ge0).
$$
则 $R_e$ 是 Bernstein 函数，即 $R_e\ge0$，且
$$
 (-1)^{n-1}R_e^{(n)}(s)\ge0\qquad(n\ge1,\ s\ge0).
 \tag{57}
$$
类似地，$P_H(\sqrt s\,h)-P_{H-U}(\sqrt s\,h)$ 对任意删点集 $U$ 也是 Bernstein 函数。有场截断二点 $C_{\sqrt s h}(a,b)$、$m_a(\sqrt s h)/\sqrt s$ 均为 $s$ 的完全单调函数，即从零阶起交替符号。

### 删簇推导

写 $L_{H,U}(s)=P_H(\sqrt s\,h)-P_{H-U}(\sqrt s\,h)$，$w_H^{ix}(U)$ 为 $ix,\varnothing$ 源簇恰好是 $U$ 的概率乘 $G_H(i,x)$。由 [Camia–Jiang–Newman 勘误引理 1][CJN] 的同场双副本展开，有
$$
 C_{\sqrt s h}(i,x)=\sum_U w_H^{ix}(U)\, e^{-2 L_{H,U}(s)}.
 \tag{58}
$$
该引理用虚场写出，乘回配分平方后为整函数恒等式，故可用于这里的实场。相同展开也可由 (46) 前的轴变量推导，取两份自旋同加实场，差轴分量内场为零，外配分用余图有场配分平方。

令 $t=\sqrt s$。对 (58) 求磁导数，三阶累积量在三标之间对称，故
$$
 \partial_{h'_x}\langle\sigma_a\sigma_b\rangle_{h'}\big|_{h'=t h}
  =\sum_{(i,j)=(a,b),(b,a)}\sum_U
      w_H^{ix}(U)e^{-2L_{H,U}(s)}m_{H-U}(j;t h).
 \tag{59}
$$
具体地，对 $C(i,x)$ 求第 $j$ 场导数给 $-2\sum_U w_H^{ix}(U)e^{-2L_{H,U}}(m_H(j)-m_{H-U}(j))$。两种次序平均后，原图均值项与 $\partial_{h'_x}(m_a m_b)$ 抵消。再把余图磁化沿 $[0,t]$ 积分，得到
$$
 R'_e(s)=\frac12\sum_{(i,j)}\sum_{x,y,U,W}
  h_x h_y\,w_H^{ix}(U)w_{H-U}^{jy}(W)
   \int_0^1 e^{-2L_{H,U}(s)-2L_{H-U,W}(r^2s)}\,dr .
 \tag{60}
$$
均值在删点处补零。所有函数在零点取连续延拓，磁场的翻号对称性给出关于 $s$ 的实解析性。

(57) 对所有图同时按阶数归纳。零阶用 GKS。若 (57) 已到 $n$ 阶，则每个 $L_{H,U}$ 到 $n$ 阶也有同样的符号。事实上，先将 $U$ 内各站孤立，再逐键加回所有碰 $U$ 的键，得到
$$
 L_{H,U}(s)=\sum_{i\in U}\log\cosh(\sqrt{s}\,h_i)
        +\sum_{e\cap U\ne\varnothing}
              \int_0^{J_e} R_{e,\mathrm{current}}(s)\,dJ_e' .
$$
右侧各次积分在当时的图上计算。孤站项的符号由 $\cosh$ 的标准无穷乘积直接得出。若 $L$ 具有上述符号，则 $e^{-2L}$ 的导数从零阶起交替，直至同一阶数，这是由反复微分或乘积法则立即得到的。故 (60) 给 (57) 到 $n+1$ 阶，归纳完成。最后 (58) 及沿射线积分即给截断二点和磁化之比的完全单调性。

### 局部严格比较

固定一枚非孤立站 $z$，仍用 (49) 的 $H_z,T_z,B_z$，记
$$
 m_z=E T_z=\sum_i J_{zi}G_H(z,i),\qquad
 c_z=\min\!\left(1,\ 2\min_{i:J_{zi}>0}J_{zi}G_H(z,i)\right)>0 .
$$
则对任意两站 $a,b$，
$$
 \boxed{\quad
 0\le D_{H_z^2}G_H(a,b)
   \le (1+2m_z-c_z)D_{T_z}G_H(a,b).
 \quad}\tag{61}
$$
下界由 $H_z^2$ 除常数项外是非负双键组合。上界等价于 $-D_{B_z}G_H(a,b)\ge c_z D_{T_z}G_H(a,b)$。

令 $Q(t)$ 为同时将 $z$ 的所有出键乘 $t$ 后的原始二点。由 $T_z^2=H_z^2$，
$$
 D_{T_z}G_H(a,b)=Q'(1),\qquad
 D_{B_z}G_H(a,b)=Q''(1)-Q'(1).
$$
若 $a,b$ 均不同于 $z$，则给定 $\sigma_z=1$，在 $H-z$ 取场 $t h$，$h_i=J_{zi}$。于是 $Q(t)=Q(0)+R_{ab}(t^2)$，(57) 已给 $Q''(1)-Q'(1)\le0$。为得严格系数，把 $Q'(t)/t$ 用 (59) 写成正项之和。每项含 $h_x>0$、$x\in U$，因此
$$
 \left.\frac{d}{dt}L_{H-z,U}(t^2)\right|_{t=1}
   =\sum_i h_i(m_{H-z}(i;h)-m_{H-z-U}(i;h))
   \ge h_x G_H(z,x)
$$
由 GKS 与固定 $z$ 的条件律。剩余磁化除以 $t$ 非增，故每项的负导数至少为该项乘 $c_z$。若恰有一端为 $z$，则 $Q(t)$ 是同一删图上另一端的磁化，GHS 给 $Q''(1)\le0$，故也成立。两端相同则导数均为零。

在有限周期格上，设 $J_{ij}=J(i-j)$，$m=m_z,c=c_z$。对无向键指数的方向记 $D_J$ 为按 $J$ 同时改动所有键，$(J*J)(v)=\sum_w J(w)J(v-w)$，忽略原点常数。因 $\sum_z H_z^2$ 和 $\sum_z T_z$ 的非对角部分分别对应两倍的 $J*J,J$，求和有
$$
 0\le D_{J*J}G(a,b)\le (1+2m-c)D_J G(a,b).
 \tag{62}
$$
例如 $J=j\mathbf1_{|v|_1=1}$ 时，$J*J$ 在轴向两格上的权为 $j^2$，在面对角上的权为 $2j^2$。这给出有明确系数的二阶邻居比较。此处没有对无限体积的临界二点求导。

### 真空项和正源压强

式 (49) 的 $a_H$ 对每条铁磁键均非减。对于不碰 $z$ 的键 $e$，有
$$
 \tfrac12 \partial_{J_e} a_H
   = -D_{B_z}G_e\ \ge\ c_z\partial_{J_e}m_z .
$$
对 $e=zu$，把 $H_z,T_z$ 的显式键依赖一起求导，用 $Q(t)=G_t(z,u)$ 得
$$
 \tfrac12\partial_{J_e}a_H
     = G_e-Q'(1)-Q''(1)\ge0.
$$
确实 $Q'(1)=E H_z\sigma_u-m_z G_e$，而 $Q$ 为上述非负场磁化，$Q(0)=0$ 且凹。故 (50) 的真空差逐项非负，这仍不足以将它从不等式左边删去。

最后给任意非负源 $h$ 且 $h_z=0$，在 $H$ 上以自由鬼点连入 $h$。加入前后不改变 $T_z$ 的定义，$m_z$ 的增量恰为 $D_{T_z}P_H(h)$。沿加键路径 $c_z$ 不减，积分不触 $z$ 的导数界，展开 $a_H$ 得
$$
 \boxed{\quad
 D_{B_z} P_H(h)
   \le -c_z D_{T_z}P_H(h)+[D_{T_z}P_H(h)]^2 .
 \quad}\tag{63}
$$
左边的 $B_z$ 用加源前的 $m_z$。例如在 (4) 和正臂假设下，若 $h$ 距 $z$ 至少 $r\gg m$，则
$0\le D_{T_z}P_H(h)\le C_J q(r)$，
由 GKS 及 [DSS][DSS] 将各原始二点增量上盖于两端磁化之积即可。于是远处任意非负源仍保留 (61) 的严格系数，至多损失 $C_J q(r)$。这些比较沿一条单调方向给出界，没有识别临界切向的精确比例。

[CJN]: https://arxiv.org/pdf/2611.09151#page=2

## Lee–Yang 零点的热迹与全律判据

本节给出 (57) 的谱形式，以及跨核比较需要的一条单向不等式。为了区分有限图键序和跨核归一化，先令 $X=\sum_i f_i\sigma_i$ 为**不随键强调整单位**的固定非负窗。写 $M(z)=E e^{zX}$，以 $\alpha_j>0$ 计 $M(i\alpha_j)=0$ 的全部正根，计重数。定义
$$
 H_f(t)=\sum_j e^{-t\alpha_j^2},\qquad t>0.
$$

### 有序键的热迹

对任意有限图，若各键逐项由 $J$ 增至 $J'$，则
$$
 \boxed{\quad H_{J',f}(t)\ge H_{J,f}(t)\quad(t>0),\qquad
 \|H_{J',f}-H_{J,f}\|_{L^1(0,\infty)}
       =\tfrac12(V_{J'}(f)-V_J(f)).\quad}
 \tag{64}
$$
不同编号的零点不必逐个朝相同方向移动。例如两站同权窗的特征函数正比于 $\cos(2t)+e^{-2J}$，前两枚正根之和恒为 $\pi$，第一枚随 $J$ 增大而减小。背景可参看 [Hou–Jiang–Newman 关于 Lee–Yang 零点运动的研究][HJN]。

这里给出所需的乘积表示。每条边引入两枚半边变量，因子
$1+e^{-2J_e}(z+w)+zw$
在 $|z|,|w|<1$ 时非零，可固定 $z$ 直接解 $w$ 验算。先将不同半边因子相乘。要使同站的两枚变量状态一致，对多重仿射多项式作收缩
$A+Bz+Cw+Dzw\mapsto A+Dv$。
固定其余变量于开单位圆盘，原多项式在 $z=w$ 时无开圆盘零点，故 $A\ne0$，$|D|\le |A|$，收缩后也无零点。逐站重复，孤点另乘 $1+v$，得到相差正常数的 Ising 多元配分，$v_i$ 为正自旋的活度。取 $v_i=e^{2zf_i}$，由翻号对称及 Hurwitz 定理从严格正窗逼近非负窗，得 $M$ 的零点全在虚轴。$M$ 偶，故 $s\mapsto M(\sqrt s)$ 是阶至多 $1/2$ 的整函数。由 Hadamard 分解及 $M(0)=1$，
$$
 M(\sqrt s)=\prod_j(1+s/\alpha_j^2),\qquad
 \int_0^\infty H_f(t)\,dt=\sum_j\alpha_j^{-2}=\tfrac12 E X^2 .
 \tag{65}
$$
因此
$$
 \log M(\sqrt s)=\int_0^\infty (1-e^{-st})H_f(t)\,\frac{dt}{t}
 \qquad(s\ge0).
 \tag{66}
$$

沿增加每条键的路径积分 (57)，令 $D(s)=\log M_{J'}(\sqrt s)-\log M_J(\sqrt s)$，知 $D'$ 完全单调。由 (66)，$D'$ 是 $H_{J',f}-H_{J,f}$ 的 Laplace 变换，故后者非负。为直接说明，任取 $t_0>0$，以 $t^n e^{-nt/t_0}$ 乘热迹差后积分得 $(-1)^nD^{(n+1)}(n/t_0)\ge0$。将核归一为概率密度后，其均值趋于 $t_0$、方差趋零，且任意固定邻域外的一致上界趋零。热迹在正半轴连续且绝对可积，遂得 $t_0$ 处的比较。总质量公式给 (64) 余下结论。

特别地，所有实数 $p>1$ 的负幂和 $\sum_j\alpha_j^{-p}$ 对逐键增加非减，这是乘以 $t^{p/2-1}$ 后积分的结果，收敛由整函数的阶保证。还有一个概率解释。令 $Y_J$ 为参数分别为 $\alpha_j^2$ 的独立指数变量之和，其均值为 $V_J(f)/2$，Laplace 变换为 $1/M_J(\sqrt s)$。则
$$
 Y_{J'}\ \overset{\rm law}=\ Y_J+Z,
 \qquad Z\ \text{可取为独立的复合 Poisson 变量},
 \quad d\Lambda_Z(t)=(H_{J',f}(t)-H_{J,f}(t))\,\frac{dt}{t}.
 \tag{67}
$$
这是 (66) 的差。有限图上 $D(s)\le2\sum_e|J'_e-J_e|$，故由单调收敛知该跳跃测度有限。固定格距下对无限自由态的可和非负窗，随机变量仍有界，有限体积矩母函数局部一致收敛，故 (65)–(66) 也成立。热迹正时间的逐点传递见下节。对无限多条改动键不主张跳跃测度总质量有限。

### 极限热迹的质量

若一列零场磁窗读数 $X_n$ 统一有次高斯尾，弱收敛到 $X$，则矩母函数在复平面局部一致收敛。按 (65) 记其正零点及热迹，零点按 Hurwitz 在任意固定有界区间内收敛，区间边界避开极限零点。任意 $t>0$，有
$$
 \sum_{\alpha_{j,n}>L} e^{-t\alpha_{j,n}^2}
 \le \tfrac12 E X_n^2 \sup_{u>L}u^2e^{-tu^2}\ \longrightarrow\ 0
 \quad(L\to\infty)
$$
且对 $n$ 一致。故热迹逐点收敛至用极限正零点定义的热迹。这一推导允许极限有高斯因子。即便不排除该因子，(66) 也给
$$
 \log E e^{\sqrt{s} X}
   = c\,s+\int_0^\infty (1-e^{-st})H_X(t)\,\frac{dt}{t},\qquad
 c=\tfrac12 E X^2-\int_0^\infty H_X(t)\,dt\ge0 .
 \tag{68}
$$
确实，在对数乘积中减去 $s E X_n^2/2$，每个零点项变成 $\log(1+s/\alpha^2)-s/\alpha^2$，对 $\alpha>L$ 的总绝对值至多 $s^2 E X_n^2/(4L^2)$。于是可逐项传递，$c\ge0$ 由 Fatou 得到。

若满足 (4) 和正臂上界，用任一非零非负紧支光滑窗 $f$ 取
$X_R=M_{1/R}(f)/\sqrt{\operatorname{Var} M_{1/R}(f)}$，
则
$$
 \log E e^{u X_R}\le C_f u^{6/(6-\gamma)}
             \qquad(u\ge1).
 \tag{69}
$$
分母可比 $R^3\sqrt{q(R)}$。在自旋场 $u f(\cdot/R)/(R^3\sqrt{q(R)})$ 的固定倍数下，任一点磁化至多
$$
 C\sqrt{q(r)}+C_f u\,r^3q(r)/(R^3\sqrt{q(R)}).
$$
第一项由先去掉半径 $r$ 内的场并将外部钉正得到，第二项由 [DSS 推论 1.3][DSS] 逐站加回内场并用 (6) 得到。取 $r=\lfloor R u^{-2/(6-\gamma)}\rfloor$，若 $r\ge1$，用 (4) 及求和得 $X_R$ 的倾斜均值至多 $C_f u^{\gamma/(6-\gamma)}$。若 $r<1$，改用自旋绝对值一和 $q(R)\ge cR^{-\gamma}$ 即可。积分得 (69)。从而该模型任一极限在 (68) 中都有 $c=0$。下面只要求最近邻端没有高斯因子。

### 一张热迹的单向比较

固定含原点的有界开盒 $U$。对两枚核 $i\in\{J,\mathrm{nn}\}$，在各自临界零场无限自由态，记
$$
 Y_{i,R}(f)=
    \frac{M_{i,1/R}(f)}{\sqrt{\operatorname{Var} M_{i,1/R}(f)}} ,
 \qquad H_{i,R}^{f}(t)=\text{读数 }Y_{i,R}(f)\text{ 的正零点热迹}.
$$
以下每个窗均按**它自身**的方差定标。设最近邻端用共同参考窗 $p$ 有磁场全极限，全部非零非负紧支光滑窗的极限方差为正，按自身方差归一后满足 (68) 中 $c=0$。另假设有两枚支于 $U$ 的非负窗，其非负组合的标准化四阶累积量非常数。后一个条件例如由最近邻端的非高斯性、聚类及尺度协变给出，见下段。有限程端只需平移不变的零场铁磁自由态以及 Wick 上盖。

对任意稠密集 $\mathcal T\subset(0,\infty)$，下式是跨核磁场全律同一的充要条件，
$$
 \boxed{\quad
 \liminf_{R\to\infty}
    \big(H_{J,R}^{f}(t)-H_{\mathrm{nn},R}^{f}(t)\big)\ge0
 \quad (t\in\mathcal T,\quad 0\ne f\in C_c^\infty(U),\ f\ge0).
 \quad}\tag{70}
$$
等价地，也可以要求逐窗热迹差在 $L^1(0,\infty)$ 趋零。这里没有把 (64) 的逐键比较直接套到各自归一、各自临界的两张图上。**(70) 的跨核方向仍待证明。**

先说明标准化四阶条件。非高斯最近邻场必有一枚非负紧支窗 $f$ 的四阶累积量非零。否则由 (68) 在 $s=0$ 的四阶系数 $-12\sum_j\alpha_j^{-4}$，每一非负窗都高斯。对非负组合极化并利用次高斯尾，所有实窗联合高斯，与假设矛盾。取 $f$ 及足够远的平移 $g$，由聚类，$f+g$ 的标准化四阶累积量趋于 $f$ 的一半。选有限远的平移已得非常数，再用共同缩放和平移把两窗支撑放入 $U$。其协方差矩阵秩为二，因为线性相关会给常数的标准化四阶量。

**逐窗。** 最近邻热迹收敛到 $H_*^f$，总质量由 (68) 为 $1/2$。两端每个固定 $R$ 的总质量也都是 $1/2$。热迹随 $t$ 非增，极限在 $t>0$ 连续，故 (70) 给出所有正 $t$ 上的 $\liminf H_{J,R}^f(t)\ge H_*^f(t)$。对 $\min(H_{J,R}^f,H_*^f)$ 用支配收敛得
$\|H_{J,R}^f-H_*^f\|_1\to0$。最近邻端同理。由 (66)，对每个 $s>0$ 的对数矩母函数差至多为 $s$ 乘该 $L^1$ 差，故各窗的标准化律和矩收敛到同一值。反向，若两端在共同 $p$ 单位下场律极限相同，则次高斯界给方差收敛，热迹逐点传递即得 (70)。

**由标准化四阶恢复相对单位。** 取非零 $0\le q_0\in C_c^\infty(U)$ 作临时参考窗，先在 $q_0$ 单位下取有限程任一子列极限。紧性与全阶统一可积性由下段给出。选任意有限批非负窗，加入 $q_0$ 和上面的两枚非常数见证。用 $a$ 表示各窗的线性组合系数。两端极限的方差分别给出半正定二次多项式 $V_J(a),V_*(a)$，四阶累积量的相反数分别为四次多项式 $K_J(a),K_*(a)$。在所有系数严格正的开集上，两端方差都正，因为含 $q_0$ 且协方差逐项非负。逐窗结论给多项式恒等式
$$
 K_J V_*^2=K_* V_J^2 .
 \tag{71}
$$
$V_*$ 的秩至少为二，故在实系数多项式环中不可约。否则是两条线性形式的乘积，半正定会迫使两者成比例。若 $V_*$ 不整除 $V_J$，则 (71) 迫使 $V_*^2$ 整除 $K_*$，等次数又迫使标准化四阶量为常数，矛盾。故 $V_J$ 与 $V_*$ 成比例，由 $q_0$ 的方差一知两者相同。这给出任一批窗的全部相对单位。再用逐窗标准化律和非负系数极化，得到同一批窗的联合律及所有混合矩。实紧支光滑窗可分解为两枚非负紧支光滑窗之差。

**完整测试空间。** 用 $q_0$ 或 $p$ 的一个正平台铺小立方体。每块格点可整体平移进该平台，二点非负和平移不变给归一场对任意实 Schwartz 窗 $g$ 的二范数上盖
$C\sup_x(1+|x|)^5|g(x)|$。用 $|g|$ 和 Wick 上盖得共同次高斯尾。特征泛函在零点等度连续，由核空间的 Lévy 连续性定理得到紧性，且子列传递全部混合矩。以 $Z_R$ 表 $q_0$ 单位下的场，对任意紧支窗 $f$ 取充分大固定 $m$，使 $f_m(x)=f(mx)$ 及 $q_{0,m}(x)=q_0(mx)$ 均支于 $U$。有
$$
 Z_R(f)=\frac{Z_{mR}(f_m)}
                  {\sqrt{\operatorname{Var} Z_{mR}(q_{0,m})}}.
$$
分母的最近邻极限为正。因局部比较沿所有 $R$ 成立，该式传到所有紧支窗，共同二范数界再传至 Schwartz 空间。最后用 $p$ 的方差改回共同单位。这证明 (70) 的充分性和全部混合矩对应。

**可数化。** 甚至只需对一族可数非负窗检验 (70)。取 $C_c^\infty(U)$ 的非负锥中一族在 Schwartz 拓扑下稠密的窗，加入 $q_0$ 和两枚见证，取所有非零非负有理线性组合。上面 (71) 的多项式恒等式只需在正有理点上成立，矩的极化也只需有理系数。再由共同二范数界延拓即可。

[HJN]: https://arxiv.org/abs/2208.00917
