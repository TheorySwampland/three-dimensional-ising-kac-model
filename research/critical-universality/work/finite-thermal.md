# 有限程的双臂与偶预测

考虑 $\mathbb Z^3$ 上一族零场有限程铁磁二体 Ising 模型，取各自临界无限体积自由态。作用跨度至多 $m$，有效耦合 $K(z)=\beta_c(J)J(z)$ 有共同上界，最近邻有效耦合有共同正下界。设核在坐标置换和独立变号下不变，且对各过格点的坐标反射 $\theta$ 满足 $K(x-y)\ge K(x-\theta y)$，其中 $x,y$ 在同一开半空间且互异。以下在明确给出的二点与接线臂估计下，证明双臂准乘、偶预测及能量二点比较。结论有一个局部的周期边界版本。证明以最近邻的[分离][sep]、[两端乘积][prod]及[无根双臂与偶图样][even]为基础，标明了有界跳距、可趋于零的远邻耦合及仅站镜序所需的改动。

## 记号与结论

记 $Q_s=Q_s(0)$，全篇距离取最大范数。下标 $t$ 表所用核 $J_t$，无混淆时省去。令 $G=G_t$ 是二点，$q_s=G(0,\lfloor s\rfloor e_1)$，$g_s=\sqrt{q_s}$，$v_s=s^3g_s$。取独立同律的 $\sigma,\tau$，令
$$
 S=(\sigma-\tau)/2,\quad T=(\sigma+\tau)/2,\qquad
 D=\{S\ne0\},\quad E=\{T\ne0\}.
$$
条件于分区，两域各为双倍耦合的独立零场 Ising 模型。用相应 Edwards–Sokal 实开键，给定两份自旋后只可在两端同域同号的边开键，概率 $1-e^{-4K_e}$。人工认同不算实路径。对 $a\ne c$，
$$
 \pi_{a,c}(s)=\Pr\left(a\stackrel{D}{\longleftrightarrow} Q_s(a)^c,\
                         c\stackrel{E}{\longleftrightarrow} Q_s(a)^c\right).
$$
只读首次离盒前后，故 $Q_{s+m}(a)$ 足够。对整数 $1\le r\le R$ 定义
$$
 P_t(r,R)=
 \begin{cases}
   \pi_{0,r e_1}(R)/q_r,& R\ge2r,\\
   1,& r\le R<2r,
 \end{cases}
 \qquad p_t(s)=P_t(1,s).
$$
实尺度向下取整，最小值取一。常数可依赖 $m,c,C$ 及指定的固定几何比例。以下 $o$ 表原点，$\varepsilon_z=\sigma_z\sigma_{z+e_1}$。

* **准乘与滑动幂。** 对 $1\le r\le s\le R$，
  $$
   \begin{aligned}
    P_t(r,R)&\asymp P_t(r,s)P_t(s,R)\asymp p_t(R)/p_t(r),\\
    c_1(r/R)\,q_R/q_r&\le P_t(r,R)
                     \le C_1(r/R)^\xi\,q_R/q_r,\qquad \xi>0 .
   \end{aligned}                                                     \tag{1}
  $$
  当 $|a-c|=r$，$\pi_{a,c}(R)\asymp q_rP_t(r,R)$。下界只用一个方向的望远镜，不需要格点凸性。严格上界只另用坐标站镜序。下文 (18) 再由随机孔改进至 $P_t(r,R)\gtrsim\chi_r/\chi_R\gtrsim(r/R)^{3-2\alpha}$，$3-2\alpha<2$。
* **偶预测。** 若 $f,h$ 分别只读 $Q_r$、$Q_R^c$，二者至少一项翻号偶，且 $R/r$ 充分大，则
  $$
    |\operatorname{Cov}(f,h)|\le C P_t(r,R)\,\mathbb E|f|\,\mathbb E|h| .
                                                                        \tag{2}
  $$
  特别对偶 $f$ 得到按 $C P_t(r,R)\mathbb E|f|$ 控制的居中外部预测上确界，允许稀有外部图样。
* **能量和磁点。** 对 $|x|,|y|,|x-y|\asymp R$ 的两个远点，
  $$
   \operatorname{Cov}(\varepsilon_o,\sigma_x\sigma_y)\asymp p_t(R)q_R,
   \qquad \operatorname{Cov}(\varepsilon_o,\varepsilon_x)\asymp p_t(R)^2 .
                                                                        \tag{3}
  $$
  这里 $R$ 足够大。两条短键可独立换成任意有界跨度、两端不同的自旋积。特别地，这些量的单位可以只从**单层能量二点**读出。
* 由 (1) 与 下文假定的 $\gamma<3/4$，
  $$
      \sum_{s\le R,\ s\text{ 二幂}}s^3p_t(s)\asymp R^3p_t(R),
      \qquad
      s^3p_t(s)/(R^3p_t(R))\lesssim(s/R)^{2-2\gamma}.                 \tag{4}
  $$
  因此涉及这个和的窗口没有来自 $s$ 有界处的额外 $R^{3/2}$ 因子。

## 局部输入与有限程改动

以下先在含所用完整区的有限自由宿主中操作，区域外可带任意铁磁外图。无号记录指分区和两域的实际开边，不含簇色。所有不依赖外图的常数只用

$$
 G(x,y)\asymp q_{1\vee|x-y|},\quad
 c(r/s)^\gamma\le g_s/g_r\le C(r/s)^\alpha,\quad
 1/2<\alpha<\gamma<3/4,\quad a_s^+\lesssim g_s.
$$

这里 $a_s^+$ 表示半径 $s$ 盒的全正外边界中心磁化。作为局部输入，假设内盒 $Q_r$ 和 $Q_s^c$ 分别接线后两端二点至多 $C g_s/g_r$（$s\ge C_0r$），并有如下完整盒 Harnack 和单端去接线估计。在 $Q_{L_0s}(z)$ 内完整，外图只接到厚外圈时，以 $Q$ 表此图的二点，$x$ 在盒外，$W=Q_s(z)$，取 $L_0$ 足够大有
$$
 Q(x,i)\asymp Q(x,z)\ (i\in W),\qquad
 m_W(x)\le C Q(x,z)/g_s ,\qquad
 Q(i,j)\lesssim q_{1\vee |i-j|}\ (i,j\in W).                        \tag{5}
$$
$m_W$ 指 $W$ 钉正。(5) 中的外图允许在外面另接一层。用全正厚外圈和 GHS，内部二点上界为自由内盒二点加 $C q_{L_0s/2}$，下界为自由内盒二点。与完整原格比较，两者只差 $O(q_{L_0s/2})$。内盒足够小时这就给 Harnack 证明所用的双向界。单端比较中先取足够远的中间厚壳，再放大 $L_0$，使外圈单独造成的 $O(g_{L_0 s/2})$ 磁化可吸收。本页以下直接采用 (5)。相关完整缓冲估计见[选壳与 Harnack 比较 (4)–(5)][ann]、[单端接线 (6)][bubble]及[外图中的短腿误差][stress]。

约定所有离盒均到首次落入补集，所有入盒均到首次落入本盒。穿越界面改读厚 $m$ 层，半径为 $s$ 时内圈为 $Q_s\setminus Q_{s-m}$、外圈为 $Q_{s+m}\setminus Q_s$。一个穿越事件作为必要条件留给下一步时，在它与后续重抽区间留出空隙，足以包括这 $m$ 层。下文相隔固定比例的几何构造均先定比例，再令所用最小尺度大于相应的 $C m$。有界尺度的下盖只强制指定的最近邻路径及有限个站的类型、颜色，其他边只需保留或关掉。最近邻键强有共同正下界，全部边强和有共同上界，故成本统一。特别不能要求每条存在的长边都有统一正的开键率。

### 两组记录的有限图比较

在有限零场铁磁图上，令 $d$ 表示两组站 $I,O$ 各自收为一端后的二点。设两组自旋的联合表为 $p(u,v)$。铁磁格条件在边际化后保持，可由依次消去单站验证。故 $p(u,v)p(-,-)/(p(u,-)p(-,v))$ 在 $1$ 和 $\big((1+d)/(1-d)\big)^2$ 之间，$-$ 表整组负号。把分母中的两个单变量因子归一化，再换到真实边际，知 $d\le1/2$ 时联合表相对边际乘积的对数密度为 $O(d)$。用于两副本时二次应用，再局部独立取实边。分隔端接线后，分隔外的任意无场铁磁外图都只贡献与端号无关的因子。

依据[有限图偶图样式 (4)][fkeven]，若有一边只读模整体翻号的图样，对数误差改为 $O(d^2)$。由于全局翻号对称，可同时模掉两组翻号。用 $p[\alpha,\beta]$ 表这张表，$+$ 表全同号。考察
$
 \frac{p[\alpha,\beta]p[+,+]}{p[\alpha,+]p[+,\beta]} .
$
在分子与分母中分别按顺序取两副本 $\sigma,\tau$，给定重叠 $\sigma\tau$ 在两组上的值。两边允许的重叠均为 $[\alpha],[\beta]$。固定全图重叠后，以 $\tau$ 为代表色，每域在两组内各收成一端，域内用双倍键。若缺一个端补独立公平符号，所有站数和计数修正只依赖两组已固定的重叠。记两域的端间二点为 $u,v$。分子要求两域在两组内端号分别相等，分母在第二组内要求相反。故固定两组重叠后的商为 $(1+\mathbb E uv)/(1-\mathbb E uv)$，期望按两域零场接线配分乘积加权。该分区律有以下证明的正关联，$u,v$ 反向单调，所以 $\mathbb E uv\le\mathbb E u\,\mathbb E v$。把所有端点都移到第一域，通过添第一域外键、删第二域外键只使 $\mathbb E u$ 增大。所得值为 $2d/(1+d^2)$，因为这是原两端分别接线后取两份独立自旋、条件于两端都在第一域的二点。$\mathbb E v$ 同界。逐重叠求和后仍有商在 $1$ 和 $1+O(d^2)$ 之间，归一化即证。此估计只在下文的 (11) 用于单盒收缩，尚未使用 (2)。

### 电流的一访与二访

在有限零场铁磁图 $H$，取一份源 $ij$、一份无源的独立随机电流。记 $K_{ij}$ 为并图中带两指定点的分量，$Q=G_H$。用 $Q(i,j)$ 乘其分布，约定缺点或分母为零时该质量为零。用总整数中的可辨单位重分两色，若要求换色的标记在每个分量中个数为偶，换色前后分法数相同。故
$
 \begin{split}
 Q(i,j)\Pr(z\in K_{ij})&=Q(i,z)Q(z,j),\\
 Q(i,j)\Pr(z,w\in K_{ij})&\le Q(i,z)Q(z,w)Q(w,j)+Q(i,w)Q(w,z)Q(z,j).
 \end{split}
$
首式将 $z,j$ 移入第二色。次式从首式减去双无源中删掉 $w$ 的完整分量后对应的两腿积期望。确实根不碰 $w$ 时可先独立揭示该分量，剩余正是删图上的源对加真空，配分比相同。两腿积的损失由每腿损失乘另一条原腿之和控制。每条腿的平均损失正是它的根命中 $w$ 的质量，再用首式。相关有限图换源见 [Aizenman–Duminil-Copin，引理 3.3 及附录 A](https://arxiv.org/abs/1912.07973)。

### 域的关联与厚度

按[分区与无号边界][sector]，给定完整盒外的无号记录，各域外簇各自收缩。盒内以 $D$ 增、$E$ 减为序，分区权正比于两域双倍铁磁配分的乘积，各因子对占据集对数超模。此由 GKS 对激活键积分得到。给定分区的两种 FK 键也按此序正关联且条件律单调，故相反域递增事件反向关联。由单调性，把外端全设为目标域且收为一点，只增目标域的臂率。再把内盒设为该域全同号会继续增大连接率。若单层两组接线二点为 $d$，两端均限定同一域后的连接率为 $2d/(1+d^2)$。因此，无号外记录下有
$$
 \Pr(Q_s\stackrel{D}{\longleftrightarrow}Q_R^c)\lesssim g_R/g_s,
 \qquad
 \Pr(0\stackrel{D}{\longleftrightarrow}Q_R^c)\lesssim g_R
 \qquad(R\gg s).                                                     \tag{6}
$$
$E$ 同样。还可对开环带同时给定内外两块的无号记录。把两个边界各改作目标域并分别收缩后，若有通过外图的额外认同，可直接把两端给定同号。此条件在分别收缩后有常数概率，实际贯穿仍只用环带内的边。先收缩再取同号的比较可由两份单层中两端一份全正、另一份全负的概率至少 $1/16$ 得到。揭出一个区域内某根沿该区域的完整 $D$ 簇（只读该簇及其内部实边）后，删去此簇，余端每遇一条删边在 $D$ 型的代价为 $e^{-2K_e}$，在 $E$ 型的代价为一。去掉这个惩罚，补回删除站，仍给出 (6) 的上盖，估计盒须在该区域内且有完整缓冲。

取 $J=Q_s(z)$。给出 $Q_{Ls}(z)$ 外全部无号记录，$C_x$ 为外端 $x$ 的全图 $D$ 簇。在给定的条件律中，
$$
 \Pr(i\in C_x)\ge c g_s\Pr(C_x\cap J\ne\varnothing)\quad (i\in J),
 \qquad
 \Pr(|C_x\cap J|\ge c v_s)\ge c\Pr(C_x\cap J\ne\varnothing).           \tag{7}
$$
先揭全部连到外部 $E$ 端的 $E$ 簇。由 (6) 和反向关联，在 $C_x$ 命中的试验中至少可留一半权重要求这些 $E$ 簇不进 $Q_{2L_0 s}(z)$。删去已揭部分，将 $\tau$ 翻号，每条穿删边在余端的因子变成 $e^{-K_e}e^{K_e\sigma_i(-\tau_i)}$。故余图是铁磁双层，外 $D$ 端是两层合为一站，内窗两层各有完整缓冲。$x$ 至 $i$ 的 $D$ 连接率为双层中 $x$ 到第一层 $i$ 的二点。把 $J$ 在两层均钉正，用 GHS 分为各层单独钉正的和，再用 (5) 即得首式。令 $b=\min_{i\in J}\Pr(i\in C_x)$，则 $N=|C_x\cap J|$ 满足 $\mathbb E N\gtrsim s^3 b$。两点同被碰到须先命中 $4J$，再在两点周围各走出点距小固定倍的一条臂。故 $\mathbb E N^2\lesssim s^6 q_s\Pr(C_x\cap4J\ne\varnothing)\lesssim s^6 g_s b$。用首式扣掉 $N<c v_s$ 的贡献，Cauchy 即得次式。

### 从指定根到无根穿越

采用[指定根与无根薄簇估计][thin]中的多层试验，在给定外部无号记录后有
$$
 \Pr\left(\begin{array}{c}
  \text{存在仅沿 }Q_{3s}\text{ 取边的分量，碰 }Q_s\text{ 并离开 }Q_{2s},\\
  \text{此 }Q_{3s}\text{ 内的分量质量小于 }\epsilon v_s
 \end{array}\right)\le C e^{-c\epsilon^{-a}}                             \tag{8}
$$
其中 $a>0$。证明先控制指定根，再对根的选择求和。

* 指定根 $x$ 时，在 $Q_R(x)$ 内考察其局部簇。设 $n=\lfloor\epsilon^{-1/4}\rfloor$，$\ell=\lfloor R/n\rfloor$，$h=\log(2+n)$。若有质量 $\le\epsilon v_R$ 的臂出到内厚圈，则 $c_m R\le\epsilon R^3$，故 $\ell$ 可取远大于 $m$，且 $c v_\ell>\epsilon v_R$，余下有界情形调常数。在半径 $R/3$ 至 $2R/3$ 之间作至少 $c n/h^{10}$ 次向外试验，每次只给定旧盒内记录及 $Q_R(x)$ 外记录，允许路径扩至新盒 $A$，厚度取 $C_* h^{10}\ell$。若本次局部根簇 $K$ 到 $A$ 的内厚圈概率低于 $1/2$，则失败且穿越的概率至多 $1/2$。
* 否则在新带中部，以 $x+\ell\mathbb Z^3$ 的 $J_z=Q_\ell(z)$ 作目标，按中心半径分 $O(h)$ 层，每层宽 $b\ell$，$b\gg L$。目标与新旧边界的间隔至少 $h^{10}\ell$。每层中心数 $O_b(n^2)$。令 $H_j$ 为本层被 $K$ 碰到的目标数。穿越时每层均被碰到，且有一个中间层满足 $H_{j-1}+H_{j+1}\le4H_j$，否则从中间向翻倍邻层走会超过中心总数。对本层各 $z$，设 $U_z=Q_{L\ell}(z)$，以 $W_z$ 记从根沿 $A\setminus U_z$ 抵达 $U_z$ 外厚圈的指标，除以一加这一路径范围内所达三层目标总数。它只读 $U_z$ 外，又由 $K$ 的站与内部实键决定。所选层有 $\sum_z W_z\mathbf1_{\{K\cap J_z\ne\varnothing\}}\ge1/6$。各层 $\sum_zW_z\lesssim h$，因为按连通前缀扫描 $K$，第 $k$ 个首次遇到的外厚圈之前，前缀未进它的内盒，已碰到至少 $c_L k$ 个三层目标（每个目标只覆盖有界个厚圈的首次遇点）。同一站同时遇到的厚圈数也有界。这里用外厚圈代替单层使跳面边不漏计。
* 用 (7) 时须先允许全图根簇。如果全图在 $J_z$ 内有 $c v_\ell$ 质量、而 $|K|<c v_\ell$，删去 $K$ 后必有另一 $D$ 臂从 $J_z$ 走出半径 $h^{10}\ell/2$。按 (6) 代价至多 $C h^{-5}$。乘 $W_z$ 后求和，得 $c\Pr(K\text{ 到内厚圈})\le C h^2\Pr(|K|\ge c v_\ell)+C h^{-3}$。依次揭示各次试验，先以 $C g_R$ 控制抵达首层的概率，再乘 $(1-c h^{-2})^{c n/h^{10}}$，得指定根的上盖 $C g_R e^{-c\epsilon^{-a}}$。
* 无根时用递减盒 $Q_{t_j}$，$t_j=\lfloor(2+2^{-j-1})s\rfloor$，$\epsilon_j=\epsilon^{2^j}$。一枚候选簇在某 $Q_{t_j}$ 内至多有 $\epsilon_jv_s$ 个站、在 $Q_{t_{j+1}}$ 内有多于 $\epsilon_{j+1}v_s$ 个站。对后者每一站，直径迫使它在半径 $d_j=\lfloor 2^{-j-4}s\rfloor$ 盒上有臂，局部质量至多 $\epsilon_jv_s$。可能的 $j$ 都有 $2^j\log(1/\epsilon)\le3\log s$，充分大时 $d_j\gg m$。应用指定根估计再除以 $\epsilon_{j+1}v_s$，第 $j$ 项至多 $C2^j\epsilon_j^{-2}\exp[-c(2^{-3j}/\epsilon_j)^a]$，求和得 (8)。

### 受限移动与接合

依照[受限移动][domain]，在给定的允许区域 $\Omega$ 内从根 $a$ 出发，$\mathcal C$ 记只沿 $\Omega$ 取边的 $D$ 簇。移动区 $M\subset\Omega\setminus\{a\}$ 完整，$F$ 只读 $M$ 外分区和外外实键。沿宽度 $\lambda R$、长度至多 $C R$ 的粗管，可把 $\Pr(F,\mathcal C\text{ 碰窗})$ 中的目标在管内移动，两个窗口有与 $R$ 可比的宽度及缓冲时只损失固定倍数。把最后一窗换成中心站，概率还要乘 $g_R$，双向均成立。这里允许 $F$ 指定另一种路径。

具体地，令 $d(x)=\operatorname{dist}(x,M^c)$，$s(x)=\lfloor\delta d(x)\rfloor$，$h(x)=\Pr(F,\mathcal C\cap Q_{s(x)}(x)\ne\varnothing)$。当相邻中心满足 $0<|x-y|\le1+\max(s(x),s(y))$，在两半径都为零时仅取最近邻，记图距为 $n$。若 $s=s(x)\ge C m$，在 $U=Q_{Ls}(x)$ 外保留从根沿 $\Omega\setminus U$ 到 $U$ 外厚圈的必要条件。应用 (7) 和 (6) 对全图根簇把目标从 $x$ 移到 $y$。若恢复路径限制时丢失命中，删掉 $\mathcal C$ 后必有另一枚 $D$ 臂从 $Q_{s(y)}(y)$ 走出 $Q_{\lfloor d(x)/2\rfloor}(x)$，代价至多 $C\delta^\alpha$。必要条件只读 $\mathcal C$ 的站和实键，且蕴涵 $\mathcal C$ 命中 $Q_{Ls+m}(x)$。后者可由有界多个 $n$ 距离有界的窗口覆盖。故
$$
 h(x)\le C_0 h(y)+C_1\delta^\alpha\max_{n(x,z)\le C_2}h(z).
$$
常数可在取定小 $\delta$ 前固定。小半径用最近邻有限改动。沿当前命中站至 $y$ 的短路，若新站已为 $D$，只补所需最近邻边，保留原有 $D$ 边。若新站为 $E$，删除此次失效的邻接实边，改为 $D$ 并补所需最近邻边。其余站和非关联实键不动，旧 $D$ 路保留，$F$ 不变。无号记录权的局部比有共同下盖，因为只强开最近邻，删掉弱边的原开键只给原权上盖，关边权有统一正下界，改变簇数及每份输出的原像数均有界。这一做法允许远邻边强趋于零。固定 $y_0$，在 $M$ 的相应分量上最大化 $A^{-n(x,y_0)}h(x)$，先取 $A>2C_0$ 再取 $\delta$ 使 $C_1\delta^\alpha A^{C_2}<1/2$，最大点只能在 $y_0$ 或最大值为零。故沿管移动可行。把终窗换成一点时 (7) 的主项多出 $g_s$，删簇误差用单点臂也多出 $g_s$，同一最大值界吸收误差，得所述点估计。

接着比较两条同域臂的[接合概率][join]。在 $B=Q_{Ls}$ 外给定无号记录，$a,b$ 是外部两根，它们各自命中 $Q_s$ 的概率（指两命中同时成立）至多为全图 $D$ 连接率的常数倍。按 (7) 前揭外接 $E$ 簇及转双层的步骤，余下问题是把两层的 $Q_s$ 全收缩后的 $ab$ 二点 $Q'(a,b)$ 与原双层图二点 $Q(a,b)$ 比较。以 $z$ 为第一层的中心，GHS 和 (5) 给
$$
 Q'(a,b)\le Q(a,b)+C Q(a,z)Q(b,z)/q_s .
$$
再在第一层 $Q_s$ 用上述电流一访、二访式及 Cauchy，左边的单点平均积下盖 $c Q(a,z)Q(b,z)$，二访平均上盖 $Cq_s Q(a,z)Q(b,z)$，所以 $Q(a,z)Q(b,z)\le Cq_s Q(a,b)$，即得全图接合。

若两根在 $8B$ 外、$\Omega\supset8B$，$A$ 是两根各沿 $\Omega$ 内 $D$ 路命中 $Q_s$，$B'$ 是沿 $\Omega$ 互通。令 $F$ 只读 $B$ 外无号记录，$H$ 只读 $8B$ 外且 $A\cap F\subset H$。则对任意 $\eta>0$，
$$
       \Pr(A,F)\le C_\eta\Pr(B',F)+\eta\Pr(H).                      \tag{9}
$$
给定 $B$ 外记录，把与 $B$ 邻接的所有厚外圈 $D$ 端及两根改按 $\Omega\setminus B$ 中实连通认同，保留 $E$ 外部认同。拆去的认同涉及至多 $N+2$ 个类，$N$ 是厚外圈触及且在 $\Omega\setminus B$ 到达半径 $4Ls$ 的不同 $D$ 分量数。故归一化新旧条件律的双向密度比至多 $2^{2(N+2)}$。在新律下直接用全图接合，实路径即对应原允许路径。为限制 $N$，覆盖半径 $2Ls$ 的厚壳为固定数个半径 $\ell\asymp Ls/20$ 的小盒。给定 $8B$ 外记录，各被计分量必贡献某个小盒中的局部穿越簇，不同分量选到的局部簇不同。由 (8) 除去概率小于 $\eta/2$ 后，各此类簇质量至少 $c_\eta v_\ell$。由 (6) 单站臂，它们的总质量条件均值至多 $C v_\ell$。故取 $M=M(\eta)$ 有 $\Pr(N>M\mid 8B\text{ 外})\le\eta$，得 (9)。

## 分离根的目标选择

本节以[分离根命中小盒][hit]与[双臂分离][sep]为基础，在原格无号记录上证明两个事实。若 $|a-c|=r$ 且 $s\ge2r$，则 $\pi_{a,c}(2s)\asymp\pi_{a,c}(s)$，$\pi_{a,c}(2r)\asymp q_r$。若两远点 $|x-a|,|y-a|,|x-y|\asymp s$，$s/r$ 足够大，则
$$
 F(a,c;x,y):=4\Pr(a\stackrel{D}{\longleftrightarrow} x,\ c\stackrel{E}{\longleftrightarrow} y)
           \asymp q_s\pi_{a,c}(s).                                  \tag{10}
$$
这里及下文在无穷格的实连接率可先有限宿主后耗尽。固定点的实臂出任意大盒的概率由 (6) 趋零，有限区域内路径由自旋和独立局部取边确定。

### 选择两条管所需的命中估计

写 $U=-\kappa_4/2$，由双副本展开和随机电流换源，
$$
 F(a,c;x,y)=G(a,x)G(c,y)-U(a,c,x,y)
$$
是四源加一份真空的总电流按 $ax\mid cy$ 分成两个源分量的质量（除以无源配分平方）。反向配对加上本式恰为 $\operatorname{Cov}(\sigma_a\sigma_c,\sigma_x\sigma_y)$。对两枚完整总电流根 $K_1,K_2$，可以赋域标再补边为上述 $D,E$ 实路径，保留原路径，质量乘 $1/4$。具体地，给每个总分量独立公平域标，要求 $a,x$ 属 $D$，$c,y$ 属 $E$，恰选出分离记录的四分之一。赋号消去总整数可辨单位分配数中的 $2^{\text{分量数}}$，各域得到耦合 $2K_e$ 的带源单电流。在零整数边上以 $1-e^{-2K_e}$ 独立补开，非零边全开。合并后每条开边的奇偶两种总权都为 $\sinh(2K_e)$，对各开簇分配奇偶，权相对于无源 FK 恰为源在每簇上成偶的指标。所保留的是原路径，补边后的整簇可另有远路。

假定 $a,c$ 两根还需在远离所测区域处完成一对首次离盒的必要条件，记其概率为 $p_*$，也可换成两根从外面首次进入一枚大盒。必要条件在其起始侧的厚圈及更远处可读。设 $x,y$ 与必要条件区域彼此远隔距离 $\ge c_0 s$。令 $J=Q_h(z)$，$h\ll s$，且 $z$ 与前述三组也有此分离。则分离记录的质量 $W$ 满足
$$
 \begin{aligned}
 W((K_1\cup K_2)\cap J\ne\varnothing)&\le C p_* q_s q_s/q_h,\\
 W(K_2\cap Q_h(x)\ne\varnothing)&\le C p_* q_s g_s/g_h.
 \end{aligned}                                                       \tag{11}
$$
第二行直接补边，在 $x$ 周围同时需要 $D$ 单站臂和 $E$ 小盒臂，用 (6) 与反向关联，在 $y$ 周围再用一次单站臂。证明第一行时，先比较收缩前后的总质量。将 $J$ 收为一点 $j$，记新图为 $H'$。对 $z$ 周围半径 $c_0s/4$ 盒子以外的记录，重权相当于在单层钉 $J$ 内全同号，相对误差 $O(q_s/q_h)$，由上述偶图样有限图式与接线界。该密度只读厚分隔层。两副本的密度积减一，乘 $4 S_aT_c S_xT_y$。若根没有完成所留的首次穿越，或 $x,y$ 周围各自缺单站臂，给定无号记录后可以翻一个未触分隔层的孤立标记簇，均值为零。故 $|F_{H'}-F_H|\le C p_* q_s q_s/q_h$。此处必要条件必须取每个指定根各自走出其所在区域的实臂，不能任取一个只为四点路径所必需的全局事件。

在 $H'$ 上先揭 $cy$ 完整根，一访公式把 $ax$ 根过 $j$ 的余图质量写成 $Q_{\rm rem}(a,j)Q_{\rm rem}(j,x)$。后一项补图并将两个完整缓冲外部收为公共点得 $\le Cq_s/g_h$。恢复 $cy$ 根，前一项给 $F_{H'}(a,c;j,y)\le C p_* q_s/g_h$，用 $j$ 的小盒臂、$y$ 的单站臂和重权前后必要条件的密度比较。交换两根得收缩图总命中上盖。两根均不碰 $J$ 的旧质量随收缩非增，因为固定两根记录后余因子为 $(Z_{H-K_1-K_2}/Z_H)^2$，在 $J$ 内加键由 GKS 非增。用总质量之差加收缩图命中上盖即证 (11)。尤其半径 $\delta s$ 的细管沿长 $O(s)$ 的折线只花 $C p_* q_s\delta^{2\alpha-1}$，这里用了 $\alpha>1/2$。

### 强事件与固定倍率

下面沿分离尺度归纳。以 $a=0$ 为心，取足够大的固定整数 $B,C_*$，$s_j=B^j C_*r$。记 $p_j=\pi_{0,c}(s_j)$。令 $h_j$ 为两根分别命中 $\pm s_j e_1$ 周围半径 $\lambda s_j$ 窗、各自避开相反锥的概率；$\lambda$ 足够小固定，外锥取 $\{\pm z_1>s_j/2,\ \max(|z_2|,|z_3|)<|z_1|/5\}$，不限制路径外半径。受限移动给 $h_{j+1}\ge c_0 h_j$。另有 $h_0\gtrsim q_r$，$p(2r):=\pi_{0,c}(2r)\lesssim q_r$。事实上各起点走出其半径 $\rho r$ 的臂有概率 $\asymp_\rho g_r$，下盖由与三倍距离的单站连接率及对端单站臂得到。取 $\rho$ 足够小，用两小盒密度比较同时取臂，出口各选一窗，再沿两条互不相交且避开对方起始盒的有缓冲管移动。固定小半径时改强制有限条最近邻路径。

固定 $\eta<c_0$。若 $p_j\ge\eta p_{j-1}$，令 $s=s_j$，则在半径 $s/4$ 到 $3s/4$ 之间，可选分离 $\rho_\eta s$ 的 $x,y$ 满足
$$
                F(0,c;x,y)\ge c_\eta p_{j-1} q_s .                 \tag{12}
$$
确实，在 $s/2$ 厚圈以有界个 $s/100$ 小盒覆盖。由 (8) 去掉至多 $\eta p_{j-1}/4$ 概率后，两枚完整根簇在该带内各有 $c_\eta v_s$ 质量，前一尺度必要条件留在外记录。故对所有 $x,y$ 求和的下盖为 $c_\eta p_{j-1}v_s^2$。逐项用两枚单站臂，在两站靠近时用反向关联，均得 $C p_{j-1}q_s$ 上盖。于是距小于 $\rho_\eta s$ 的项可舍。

在 (12) 中先保留两枚总电流根不出 $Q_{As}$，损失至多 $C_\eta p_{j-1} q_s g_{As}/g_s$，由补边、两端短臂与额外环带贯穿 (6)。取 $A$ 大，再取固定 $k\ge2$ 使 $s_{j+k}>10As$。从 $x,y$ 各引一条粗管到 $\pm s_{j+k}e_1$，避开 $Q_{s/8}$，且远端避开相反终锥。先在每个起点的 $\epsilon s$ 邻域用 (11) 第二行排除对方根，再在剩余两线用第一行排除对方根，先选小 $\epsilon$ 后选小管宽 $\delta s$，损失至多 (12) 下盖的一半。两管可在三维沿互不相交的有限折线取，缩放后起点组有固定最小间距，在紧集上以有限个正宽度构造覆盖。补边后保留各自避开对侧管及终锥的受限路径。将只到 $x,y$ 改为到各自的更小窗，先读两窗内厚圈及外部，若要再到中心需两枚单臂，故得到窗命中概率至少 $c'_\eta p_{j-1}$。两次受限移动给 $h_{j+k}\ge c''_\eta p_j$。

若 $p_j<\eta p_{j-1}$，由 $h_{j+k}\ge c_0 h_{j-1+k}$ 与 $\eta<c_0$ 归纳，连同前一分支及起点得到 $p_j\le C h_{j+k}\le C p_{j+1}$。所有因 $\delta s$ 太小无法使用厚圈的有界尺度都由初值及 $h_{j+1}\ge c_0 h_j$ 补齐。于是 $h_j\asymp p_j$，并得到任意固定倍率的 $\pi$ 比较。又可要求 $h_j$ 的路径全在 $Q_{A_0s_j}$ 内，损失至多 $C\pi_{0,c}(s_j/2)g_{A_0s_j}/g_{s_j}$，取 $A_0$ 大固定即可。

(10) 的上盖直接保留近端双臂和两远端单臂。下盖取 $s_j/s$ 足够小的固定量级，使上述截断盒避开两远端。自两枚窗先沿各自锥向外，再沿互不相交的管引到任意指定的两个远点，用受限点估计，每个远点付 $g_s$。$s/r$ 有界的情况直接从两起始小盒接出。这样下盖还可要求两条指定路径都在 $Q_{A_1s}$ 内，$A_1$ 只依赖固定几何。也可在原下盖后用额外贯穿将路径截断。


## 两个小端与中间尺度

先令 $r=|a-c|$，$\ell=|x-y|$，$R=|x-a|$，$1\le r,\ell\le R/20$。则
$$
 F(a,c;x,y)\asymp\pi_{a,c}(R)\pi_{x,y}(R).                          \tag{13}
$$
对于 $r,\ell\ll R$，两端各取 $u$ 为 $R$ 的充分小固定倍数，固定倍率的双臂概率可用各端 $R$ 处的值。上界保留两组走出半径 $u$ 小盒的双臂，用内外记录的双向密度界即可。下界在两处取上节各自的避锥双窗事件，路径截在各自 $Q_u$ 内，联合率至少为右端的固定倍数。两端的窗口尺度可以不同，各为 $R$ 的固定小比例。令 $H$ 是两端各有双臂走出相应窗尺度的一半。则 $\Pr(H)$ 至多为右端的固定倍数。

在两盒之间取互不相交且有固定比例缓冲的两枚接合盒，分别指定给 $D,E$，使 (9) 的放大盒仍远离两端与另一接合盒。每枚接合盒内取两个更小的目标窗。从四个起始窗沿四根互不相交的粗管，各自接向相应的一枚目标窗。管在起始盒内沿各自锥走，离盒后避开另一起始盒及对侧接合盒的放大区。同域的两管也有分离缓冲。给每条路径的允许区域只含其避开对侧锥的起始区域及自身的管，逐次移动时其余三个事件都只读移动区外。逐次受限移动后仍保留固定比例下盖。

把 $D$ 路的允许范围放大到排除 $E$ 接合缓冲，其余 $E$ 事件在 $D$ 接合区外已定。对 $D$ 用 (9)，以 $H$ 作必要条件，先令 $\eta\Pr(H)$ 小于已有下盖的一半，再支付 $C_\eta$。此后 $D$ 在允许域已通，给定它还可用全图接合接通 $E$，即得下盖。若一端长度已与 $R$ 可比，可把该端换成两枚分开小盒中的短单站臂，其共同概率与 $q_R$ 可比。小盒大小由最小端距选定，常数仍是固定比例。两端长度都大时同理。固定有界尺度上只涉及有限个四端位置，可在三维最近邻图中为两对选择互不相交的路径。比如将四点用四条不交路送出足够大的盒，再在盒外分两层绕行连接。前一步由顶点版 Menger 定理给出，去掉至多三点时任一剩下的起点都有六条坐标射线中至少一条畅通。对换 $x,y$ 后可用同样的比较，因为平移中心的代价由固定倍径控制。这也证明 (3) 的第二式在右端以 $\pi_{0,e_1}(R)^2$ 计时成立。

### 向内走的双臂

令 $b=R e_1,d=-R e_1$，对 $1\le s<R/10$ 写
$$
 w(s)=\Pr(b\stackrel{D}{\longleftrightarrow} Q_s,\ d\stackrel{E}{\longleftrightarrow} Q_s).
$$
只读两根首次进入，故区域外与内厚圈的记录足够。沿递减尺度 $u_j=\lfloor R/(C_*B^j)\rfloor$，以 $w(u_j)$ 代替上一节的 $p_j$，目标为 $\pm u_je_1$ 处的小窗，避开的内向锥改为
$$
 N_\pm(u)=\{z:0<\pm z_1<2u,\ \max(|z_2|,|z_3|)<|z_1|/5\}.
$$
在 $u_j$ 大于固定截止半径时，受限移动仍给 $h_{j+1}\ge c_0h_j$，初值 $h_0\gtrsim q_R$，$w(u_0)\lesssim q_R$。若 $w(u_j)\ge\eta w(u_{j-1})$，在半径 $2u_j$ 处覆盖厚圈，(8) 同前给出两枚分离标记 $x,y$ 位于 $3u_j/2$ 到 $5u_j/2$ 之间，且 $F(b,d;x,y)\ge c_\eta w(u_{j-1})q_{u_j}$。用 (11) 的首次进入版本，必要条件是 $b,d$ 走到 $Q_{u_{j-1}}$ 的两枚臂。先要求两枚电流根都不碰 $Q_{u_j/A}$，损失至多 $C_\eta w(u_{j-1})q_{u_j}g_{u_j}/g_{\lfloor u_j/A\rfloor}$，因为另需横穿该内环带。选大 $A$，再选固定 $k$ 使 $2u_{j+k}<u_j/(2A)$。在 $Q_{4u_j}$ 内从 $x,y$ 引两条管到终窗，(11) 先去掉对方起点附近的碰撞，再去掉剩余对侧管的命中。保留的根已经避开各自相反的终锥。补边、去掉两个单站代价和受限移动，与向外时相同，给 $h_{j+k}\gtrsim_\eta w(u_j)$。由两分支归纳得
$$
 w(s)\asymp w(2s)\quad(s<R/20),\qquad
 w(s)\asymp q_R\quad(s\asymp R,\ s<R/10).
$$
在固定截止以下，把最后一对窗口沿各自锥延到 $\pm e_1$。起始的两条避锥路径各不读对方锥内的站，最终在两个不交短路上沿最近邻补到目标，成本可依赖截止半径。故比较直到 $s=1$。在尺度 $u$ 上的避锥事件还可要求两条路都不入 $Q_{u/A_0}$，损失至多 $Cw(2u)g_u/g_{\lfloor u/A_0\rfloor}$，取 $A_0$ 大即可。

### 准乘

对 $r=|c|\ll s\ll R$，
$$
            F(0,c;b,d)\asymp\pi_{0,c}(s)w(s).                      \tag{14}
$$
上界保留内根走出 $Q_{s/K}$、外根抵达 $Q_{Ks}$ 两组必要条件，$K$ 大固定，应用相对密度界。下界从内根取向外避锥事件，目标窗尺度 $u\ll s/K$ 且路径截在 $Q_{s/K}$ 内。从外根取向内避锥事件，目标窗尺度 $v\gg Ks$ 且路径避开 $Q_{Ks}$。截断后下盖均为相应臂率的固定倍数。两组记录仍可用密度界。把四条管引到 $\pm s e_1$ 附近的两个接合盒，按 (13) 的顺序接合，必要条件取内根走到半径 $u/2$ 及外根入半径 $2v$，得 (14)。

左边也与 $q_R\pi_{0,c}(R)$ 可比。把 $s$ 换成 $K' s$，$K'$ 为充分大固定常数，可比较所有 $|c|=s$ 的方向，得到
$$
                  q_R \pi_{0,c}(R)\asymp q_s w(s)\qquad (|c|=s).
$$
这就给出方向无关的双向比较，代回 (14) 即得 (1) 第一行。$s/r$ 或 $R/s$ 有界时利用 $w$ 或 $\pi$ 的固定倍径比较，$R/r$ 有界时用 $\pi_{0,c}(2r)\asymp q_r$。至此 (3) 直接由 (10)、(13) 以及 $q_1\asymp1$ 得出。度量 $p_t(R)$ 所需的单层实测量尤其可以取 $\operatorname{Cov}(\varepsilon_o,\varepsilon_{R e_1})^{1/2}$，无需估计热指数。

## 无根双臂和偶混合

以 $Z(r,R)$ 表至少一枚 $D$ 簇和一枚 $E$ 簇均连接 $Q_r$ 至 $Q_R^c$ 的概率。内外分别取最后离内盒与首次到外圈，事件只用有限环带。取 $B$ 为充分大固定整数，$R\ge B^3r$。在半径 $4r$ 和 $R/4$ 的厚圈，各以固定数量的小盒覆盖。被选的两枚跨越簇各在两圈有局部穿越。按 (8)，给定内处小盒外的记录时，$Z(Br,R)$ 对应的双臂是已知的必要条件，外处同理。故对任意 $\eta>0$，除去概率至多 $\eta[Z(Br,R)+Z(r,R/B)]$ 的记录后，每个跨越簇在两处小盒三倍并集 $I,O$ 内质量分别至少是 $c_\eta v_r,c_\eta v_R$。固定小 $r$ 时用一站下盖代替内处的质量。因此
$$
 Z(r,R)\le\eta[Z(Br,R)+Z(r,R/B)]
        +\frac{C_\eta}{v_r^2 v_R^2}
                    \sum_{i,j\in I;\ x,y\in O} F(i,j;x,y).
$$
$x,y$ 分离时由 (10) 上盖 $C q_R\pi_{i,j}(R)$，否则用 (13) 和 $\pi_{x,y}(R)\lesssim q_R$。后一估计来自同盒内两枚相反域单站臂的反向关联。若 $|i-j|\le r/2$，同理 $\pi_{i,j}(r)\lesssim q_r$，再用准乘，得到 $\pi_{i,j}(R)\lesssim q_rP_t(r,R)$。$|i-j|\asymp r$ 时直接用方向与固定倍径比较。重合端的项为零。故最后一项至多 $C'_\eta P_t(r,R)$。由准乘，$P_t(Br,R)+P_t(r,R/B)\le C_B P_t(r,R)$，取 $\eta C_B<1/2$，按尺度比归纳得
$$
                       Z(r,R)\lesssim P_t(r,R).                     \tag{15}
$$

若 $f,h$ 均为有界偶函数，在两副本协方差公式中，缺一条 $D$ 贯穿时翻转所有碰内盒的 $D$ 簇，交换内端两份图样且外端不变。缺一条 $E$ 贯穿时同理，另差一个同时翻号，偶性使该差消失。于是 $|\operatorname{Cov}(f,h)|\le2 Z(r,R)\|f\|_\infty\|h\|_\infty$。先在有限图翻转，实贯穿为局部事件，故可自由耗尽。将内函数投到半径 $Kr$ 的厚分隔面，外函数投到半径 $R/K$ 的厚分隔面，$K$ 为大固定倍数，原协方差因两次条件独立保持。两投影的上确界分别至多为 $C\mathbb E|f|,C\mathbb E|h|$，由接线界和两组记录的相对密度比较。厚度可吸收入半径的固定倍数，故 (15) 给出 (2)。只有一项为偶时先将另一项取偶部。无限外记录用有界柱函数逼近再截断。

反向，由 $I_1,I_2\subset Q_r$ 中两枚分离的 $r$ 尺度体窗及 $O_1,O_2\subset Q_R^c$ 中两枚分离的 $R$ 尺度体窗，取内外的正权自旋和乘积，分别除以 $v_r^2,v_R^2$。二点行和及 Cauchy 使这两份偶函数的一阶绝对矩有共同上界。(10) 逐项给其协方差下盖 $cP_t(r,R)$。先把窗口缩到 $Q_{r/K}$、移到 $Q_{KR}^c$，再向原两厚圈投影，给出 $Z(r,R)\gtrsim P_t(r,R)$。若 $r$ 有界，取 $Q_r$ 内两个固定点的自旋积、只投外端即可。故 (2) 中 $P_t$ 是两组偶观测间最优相对偏差的量级。

## 仅从轴向差得到滑动下界

由 $F$ 对两个远点互换时 $U$ 不变及 (10)，对于 $u\ge C r$，
$$
 q_u|q_{u-r}-q_{u+r}|
       \le\operatorname{Cov}(\sigma_0\sigma_{r e_1},\sigma_{u e_1}\sigma_{-u e_1})
       \lesssim q_u\pi_{0,r e_1}(u).
$$
取大固定 $D$，使 $v\ge D R$ 时 $q_v\le q_R/2$。从 $R$ 沿 $2r$ 步递增到首次超过 $D R$，至多 $C R/r$ 步。望远镜求和给某一步中点 $u$ 满足 $|q_{u-r}-q_{u+r}|\gtrsim (r/R)q_R$。固定倍率比较及有界尺度比情形立即给 (1) 的下界，进而得到 (4)。

## 局部路径转入周期图

在边长 $L$ 的周期立方上取相同零场耦合，记其律 $\mu_L$，下标 $t$ 仍表示给定的临界核。存在 $c_*>0$ 使 (2)、(3) 在 $R\le c_*L$ 时对 $\mu_L$ 成立，右边的 $p_t,q$ 始终用无限格。给定更小的内域支撑或平移可直接复用，外端允许读周期图上整个远部。还可把 (2) 中的外端取在 $Q_{R}^c$，$R$ 不超过基本胞半宽，此时先按 $R'=c_* R$ 使用，再由固定倍率比较恢复，前提仍是 $R/r$ 足够大。

首先，任何只读 $Q_u$ 的非负函数（包括独立地从两份自旋取局部实边的观测），在 $u\le c_0 L$ 时，其周期期望与无限格期望有统一双向比较。取 $\lfloor L/4\rfloor$ 的完整厚分隔层，给定这层图样，内部两种条件核相同。无限格中每个图样都有正概率。接线与两组记录的相对密度上界给出任意该图样下 $Q_u$ 对自由态的对数密度绝对值 $\lesssim g_L/g_u$，逐图样混合即可。若近端函数是偶的，(2) 给出更好的固定厚圈条件相对误差 $C P_t(u,\lfloor L/4\rfloor)$。这一步只比较正事件，不直接对有抵消的协方差作相对密度换元。

对 (2)，无根双臂在 (15) 中只读 $Q_{R+m}$，故同上转移。周期图中两次厚圈投影的 $L^1\to L^\infty$ 上界仍成立，因为把远端收为一个点后，中间厚圈可整体接线，(6) 所用的单层接线比较只取决于圈内完整图。于是用两副本翻号得 (2)。

对 (10)，上盖保留近端及两远点的三处首出事件，均为局部实路径。下盖先在无限格把两条指定连接限制到 $Q_{A R}(a)$。若任一完整根簇离开，除上述近端双臂和两枚远点单臂外，还须从一个包含全部短臂的 $Q_{C R}(a)$ 向外走到 $Q_{A R}(a)^c$。按 (6) 的环带条件版，损失至多
$$
                  C' \pi_{a,c}(R)\,q_R\,g_{A R}/g_R.
$$
独立于 $R$ 选 $A$ 大即可保留固定份额。对 (13) 同样截断，损失至多 $C'\pi_{a,c}(R)\pi_{x,y}(R)g_{AR}/g_R$。最后令 $c_*$ 小到 $A R+m\le c_0 L$，把正概率的受限路径转入环面，得 (3)。有限图四端实路径恒等式包括绕周期的全部连通，受限路径只用于下盖。相同推导也适用于有足够宽完整缓冲、外面任意有限零场铁磁连接的宿主。

## 只用偶位移的严格上幂

给出 (1) 上幂的一种证明。它独立于任意删图的二点连续模。它把[分离率的壳平均][fusion]限制到同奇偶子格中的部分点，直接应用有限图上的四点不等式。这里不要求坐标键中镜序或逐点格差分。

### 在每个壳选择标点

由坐标站镜序，$G(0,z)$ 在正象限逐坐标按步长二非增。确实，对镜像站令差自旋为两自旋之差的一半，给定所有和自旋后，活跃差自旋构成零场 Ising，耦合为同侧与跨侧耦合之差的两倍。故同侧两个差自旋相关非负，给出同一奇偶坐标上向镜面近移的二点比较，见[站镜比较][mirror]。

在每个足够大的实尺度 $s$，取 $(2\mathbb Z)^3$ 与 $[s,3s/2]^3$ 的交集。存在其中至少 $c s^3$ 个点 $w$，使对所有偶向量 $h\in(2\mathbb Z)^3$、$|h|\le s/8$，
$$
             |G(0,w+h)-G(0,w)|\le C q_s(|h|/s)^{1/2}.               \tag{16}
$$
对步数为二幂的偶跨度 $k\le s/4$，上盖所有 $|h|\le k$ 的差于 $G(0,w-k\mathbf1)-G(0,w+k\mathbf1)$。逐坐标望远镜，总和至多 $C k s^2 q_s$。故超过 $A q_s(k/s)^{1/2}$ 的点数至多 $C A^{-1}s^3(k/s)^{1/2}$。先对 $k$ 求和再取 $A$ 大，得 (16)。反向象限同理。各壳以下只在这些点中均匀取标记，单点质量 $\lesssim s^{-3}$。

### 加权壳和

取 $a=0,c=r e_1$，$r$ 为正偶数，$b,d$ 分居正负象限，均为尺度 $R$ 的好点，$R/r$ 充分大。写 $M=G(a,b)G(c,d)$，则 $M\asymp q_R^2$。在 $r$ 与 $R$ 之间取公比 $32$ 的尺度 $s=32^jr$，要求 $s\ge s_*$、$j\ge1$、$32s\le R$，共 $N\asymp\log(R/r)$ 个。$s_*$ 使所有好点集都有前述密度。记 $I_s$ 为正象限好点集，取
$$
       w_s(u)=\frac{\mathbf1_{I_s}(u)}{\sum_{z\in I_s}G(0,z)^2},
       \qquad w=N^{-1}\sum_s w_s .
$$
由 [Huang，命题 2.2 式 (2.13)](https://hexagonmath.org/pdf/2612.02399v2#page=18)，对有限零场铁磁图及自由极限上的任意非负有限支撑站权，
$$
 \left(\sum_u w(u)\prod_{i=a,b,c,d}G(i,u)\right)^2
 \le U\sum_{u,v}w(u)w(v)G(u,v)^2
    (H_{ab}H_{cd}+H_{ac}H_{bd})(u,v),                                \tag{17}
$$
其中 $H_{ij}(u,v)=G(i,u)G(j,v)+G(i,v)G(j,u)$，$U=-\kappa_4(a,b,c,d)/2$。该式右边只选上述两种配对，常数恰为一。

对 $u\in I_s$，从 (16) 的三个中心 $u,b,d$ 分别用偶位移，得
$$
 \prod_{i=a,b,c,d}G(i,u)
 =M G(0,u)^2[1+O((r/s)^{1/2}+(s/R)^{1/2})] .
$$
所以左边括号为 $M(1+O(1/N))$。对 $s<t$ 和 $u\in I_s,v\in I_t$，令
$$
             e_{s,t}=(r/s)^{1/2}+(s/t)^{1/2}+(t/R)^{1/2}.
$$
在 $H_{ab}H_{cd}$ 中保留主项 $G(a,u)G(b,v)G(c,u)G(d,v)$，其余每项相对至少有一次 $O(q_t/q_s)$ 的衰减，$H_{ac}H_{bd}$ 同样。因此
$$
 G(u,v)^2(H_{ab}H_{cd}+H_{ac}H_{bd})
      =M G(0,u)^2G(0,v)^2[1+O(e_{s,t})],
$$
这里 $G(u,v)$ 用 (16) 的中心 $v$。非对角各尺度的相对误差总和为 $O(N)$。同尺度 $s$ 的括号至多 $CM q_s^2$，每行 $\sum_{v\in I_s}G(u,v)^2\lesssim s^3 q_s^2$ 由 $4\gamma<3$ 得到。用 $w_s$ 求双和后至多 $CM$。因此 (17) 右边至多 $UM(1+C/N)$，结合 $U\le M$ 即有
$$
             0\le \frac{F(a,c;b,d)}{M}\le \frac{C}{1+\log(R/r)} .
$$
这里对外点只断言所选好点满足此式。因 (10) 对任何固定分离目标成立，已经得到 $\pi_{0,r e_1}(R)/q_R\lesssim(1+\log(R/r))^{-1}$。对奇数 $r$ 先换成 $2r$，由准乘与固定倍率比较返回。对 $P_t(r,R)q_r/q_R$ 的准乘常数 $C_2$，取固定整数 $B$ 充分大使单次 $r\mapsto Br$ 的值 $\le1/(2C_2)$，再迭代并以固定倍径比较收尾，得到 (1) 的严格上幂。此证明只用部分点上的 (16)，独立于综合连续模的推导。

## 随机孔与全尺度的改进下界

这里把[盒边 Simon–Lieb 比较][boxsl]用于可跳面键，得到比轴向求和更强的界
$
 \boxed{\qquad
     P_t(r,R)\ge c\,\frac{\chi_r}{\chi_R}
        \ge c'(r/R)^{3-2\alpha},\qquad 1\le r\le R,
 \qquad}                                                            \tag{18}
$
其中 $\chi_s=\sum_{Q_s}G(0,z)\asymp s^3q_s$。由于 $2\alpha>1$，此处的指数严格小于二。证明使用上面已独立取得的粗下界与 (4)，不依赖严格上幂或热通道秩一。

### 两个删除估计

在有限零场铁磁图 $H$ 上取站集 $S$，内顶点边界 $I$ 包含 $S$ 中所有和 $H\setminus S$ 有正键的站。以 $W_j\subset S$ 覆盖 $I$，$x\in S\setminus I$，$z\notin I$，$x\ne z$。以 $m_B^T(x)$ 表在自由诱导图 $T$ 中把 $B\cap T$ 钉正后的磁化。则
$
 0\le G_H(x,z)-G_S(x,z)
     \le\sum_j m_{W_j}^{S}(x)\,m_{W_j}^{H}(z).                       \tag{19}
$
下界是 GKS。对上界，给定 $\sigma_z$ 为正或负时 $x$ 磁化的半差是 $G_H(x,z)$。在同一自由 FK 图上翻转 $z$ 簇的颜色，耦合这两种条件下的边界图样。给定 $I$ 的图样后 $x$ 只读内部条件核。若 $z\in S$，先在内部给定相同边界只改变 $z$ 值，半差由 [Ding–Song–Sun，定理 1.1](https://arxiv.org/abs/2107.09243) 至多为 $G_S(x,z)$。若 $z\notin S$ 这项为零。再把边界差异站分配到所碰到的若干 $W_j$ 中，一块一块改变。由同一不等式，每次半差至多是该块差异站在无共同背景下钉正的磁化，故不超过 $m_{W_j}^S(x)$。只有 $z$ 簇碰到该块内边界时才可能需要此项，概率上盖于接线后的 $m_{W_j}^H(z)$。平均即得 (19)。这一步只用顶点分隔，$I$ 可以有厚度和孔洞。

第二个估计对任意有限铁磁图 $T$、站集 $B$ 及 $u v$ 加真空的完整根 $K$ 成立，
$
      G_T(u,v)\Pr(K\cap B\ne\varnothing)
                  \le m_B^T(u)m_B^T(v).                              \tag{20}
$
沿 $B$ 的生成树加键，必要时增加辅助边。给定不碰 $B$ 的整个根记录，内权不变，剩余因子 $(Z_{T-K}/Z_T)^2$ 随这些键增强非增，故不碰质量非增。总质量非减，于是命中质量至多是收缩 $B$ 后通过新点的质量。收缩时可先在两色均加同一大树键，在给定原有边和树边奇偶后树边总数为零的概率趋零，余下总权按收缩图计算。等价地，用配置中 $B$ 全同号的概率比较每个不碰记录的配分比，并对总二点取极限。收缩图一访给 (20)，端点在 $B$ 中也成立。

### 靠近孔的响应

取相互距离在 $[R,2R]$ 的四点 $x,z,b,d$，例如边长 $R$ 的正方形四角。$H$ 为充分大自由盒。在 $bd$ 加真空电流中揭完整根 $K$，$D'=H\setminus K$。有
$
          \mathbb E[G_H(x,z)-G_{D'}(x,z)]
                       =U_H(x,z,b,d)/G_H(b,d)\ge c q_R .           \tag{21}
$
等式由分离根换源。下界可直接在 (17) 取距四端均为 $R$ 固定倍的 $R$ 尺度盒的示性权，用 $G\asymp q_R$、每行平方和 $O(R^3 q_R^2)$，先在无限格得 $U\gtrsim q_R^2$，再对每个固定 $R$ 取充分大的自由耗尽。

只保留 $K\subset Q_{M R}(b)$ 及 $\operatorname{dist}(K,\{x,z\})\ge\delta R$，仍可保留 (21) 一半下盖。确实 (20) 用于两小盒，(5) 给 $m_{Q_{\delta R}(x)}^H(b),m_{Q_{\delta R}(x)}^H(d)\lesssim q_R/g_{\delta R}$，另一小盒同样。用于半径 $M R$ 的整张厚圈时，全正臂给两项磁化均 $\lesssim g_{M R}$。总概率损失至多 $C(q_R/q_{\delta R}+q_{M R}/q_R)$，逐份二点下降至多 $Cq_R$。故先取 $\delta$ 小、$M$ 大，均与尺度无关。

取 $r\le c_*R$。在保留记录上从 $D'$ 再删 $K$ 的 $Lr$ 邻域得 $S$，$L$ 先取大到满足 (5) 且 $L>10m$，再取 $c_*$ 使 $Lr\ll\delta R$。边界 $I$ 相对于 $H$ 定义，距 $K$ 在 $Lr$ 至 $Lr+m$ 的带内。在 $I$ 上取极大 $r$ 分离中心，以其半径 $r$ 盒 $B_j$ 覆盖，(19) 使用 $W_j=B_j\cap S$。所有 $B_j$ 有界重叠，且在 $D'$ 仍有半径 $Lr/2$ 的完整缓冲。于是由 (5)
$
 m_{W_j}^S(x)\le m_{B_j}^{D'}(x)
             \le\frac{C}{r^3g_r}\sum_{y\in B_j}G_{D'}(x,y),
 \qquad m_{W_j}^H(z)\le Cq_R/g_r .
$
由 $G_S\le G_{D'}$ 和 (19)，对 (21) 的保留记录求和，最后丢掉保留条件，得到
$
 \chi_r\lesssim
 \sum_{\substack{y\in Q_{2M R}(b)\\|y-x|\ge\delta R/2}}
      \mathbb E\!\left[G_{D'}(x,y)
             \mathbf1_{\{K\cap Q_{C_*r}(y)\ne\varnothing\}}\right] .  \tag{22}
$
这里 $C_*$ 固定，包含所有厚度误差。

### 把近孔项换成两域贯穿

令 $B=Q_{C_*r}(y)$，$s=\min(|y-b|,|y-d|)$。将 (22) 的一项乘 $G_H(b,d)$，两分离根为 $xy$ 和 $bd$。改成先揭 $xy$ 加真空完整根 $K'$，在 $T=H\setminus K'$ 上用 (20)，得
$
 G_H(b,d)\,\mathbb E[G_{D'}(x,y)\mathbf1_{\{K\cap B\ne\varnothing\}}]
       \le G_H(x,y)\,\mathbb E_{K'}[m_B^T(b)m_B^T(d)] .             \tag{23}
$
当 $s\le C'r$ 直接以上界 $G_H(x,y)\lesssim q_R$ 处理 (22) 的一项。否则交换 $b,d$ 使 $b$ 较近，$|y-d|\gtrsim R$，$m_B^T(d)\le Cq_R/g_r$。此处无需 $T$ 完整，先补回删站再用 (5)。

对 $m_B^T(b)$，在 $T$ 上把 $B\cap T$ 接成一点，接线二点恰为该磁化。按双副本分区，接线图中 $b$ 与新点的 $E$ 域实连接率为此二点的一半。只保留从 $b$ 到 $Q_{C_1r}(y)$ 的首次进入，$C_1\gg C_*$、$C'\gg C_1$，则所用站和边均未触新接线。接线图的两份自旋是各给定 $B\cap T$ 全同号后的律，对所读记录的相对密度均有常数上盖，因为在删图中两端接线可补图至原格再用接线界。因此
$
          m_B^T(b)\le C\,\Pr_T(b\stackrel E{\longleftrightarrow}Q_{C_1r}(y)).
$
给 $xy$ 源分量 $K'$ 赋 $D$ 标，其余双无源分量公平赋标，再按 (10) 前后的补边计算补全实键。$T$ 上的未定分量恰按上式的无源分区律取样。补边保留已存在的 $E$ 路，故
$
 G_H(x,y)\mathbb E_{K'} m_B^T(b)
 \le C\Pr_H(x\stackrel D{\longleftrightarrow} y,\
            b\stackrel E{\longleftrightarrow}Q_{C_1r}(y)).           \tag{24}
$
两边的路径读法均是原图实际开边。$C$ 含给 $K'$ 赋指定域的因子二。

估计 (24) 的右边时只取有固定分离的局部必要事件。若 $s$ 是 $R$ 的小固定倍以下，依次需有

* $y$ 走出半径 $r$ 的 $D$ 单站臂，费用 $C g_r$。
* 围绕 $y$、从 $C_2 r$ 至 $\epsilon s$ 的两域贯穿，费用 $C P_t(r,s)$，由 (15)。这里 $C_2\gg C_1$，$\epsilon$ 小，最后才取 $C'$ 足够大。
* $b$ 走出半径为 $s$ 小固定倍的 $E$ 单站臂，费用 $C g_s$。
* 包住 $b,y$ 的半径 $C_3 s$ 盒至 $\epsilon' R$ 的 $D$ 臂，费用 $C g_R/g_s$。先取 $C_3$ 大，$\epsilon'$ 相对于 $\delta$ 小。
* $x$ 走出半径为 $R$ 小固定倍的 $D$ 单站臂，费用 $C g_R$。

这些区域间均可留固定倍率的空隙，含跳面误差，故用相对密度界逐组乘开即可。$s\asymp R$ 时省去第四项，调整其余缓冲为相对于 $\delta,M$ 的固定比例，结果仍为 $C g_r q_R P_t(r,s)$。有限自由盒中先取局部必要事件，再作耗尽即可使用 (15)。由此 (23) 在除去 $G_H(b,d)$ 后给 (22) 中一项的上界 $C q_R P_t(r,s)$。总和按二幂层计，
$
    \chi_r\lesssim q_R
      \left(r^3+\sum_{C'r<s\le C R,\ s\text{ 二幂}}s^3P_t(r,s)\right)
                \lesssim q_R R^3P_t(r,R).
$
最后一步用 (4) 与准乘，$r$ 与 $R$ 可比时直接用固定倍径比较，证得 (18)。所以现在 (4) 可把右端的幂 $2-2\gamma$ 提高到 $2\alpha>1$。

[boxsl]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/scale/boundary.md
[sep]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/separation.md
[prod]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/product.md
[even]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/even.md
[sector]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/box/sector.md
[thin]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/box/thin.md
[domain]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/domain.md
[join]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/join.md
[hit]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/hit.md
[fusion]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/higher/fusion.md
[fkeven]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/fk/even.md
[mirror]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/reflection.md
[ann]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/annulus.md
[bubble]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/bubble.md
[stress]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/stress.md
