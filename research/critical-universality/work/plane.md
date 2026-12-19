# 一列面方块和三份零场配分函数

## 结论与边界

固定两枚核 $A,B$ 及相同的非零非负 Schwartz 窗 $p$。每枚核各取自己的精确临界点、无限体积零场自由态。下文给一个**单一数列的充要判据**。它只使用每格两枚辅助自旋、两层彼此独立的临界样本、全为正的附加键。磁化场可有不同的滑动幂、慢变振幅乃至多个子列极限。无需先知道两端各自具有伸缩律。

按下文的固定布置，令 $Z_{KL}(R,N;\lambda)$ 是把 $K,L$ 两层同时接到同一列辅助自旋后的配分函数比，$K,L\in\{A,B\}$。设

$$
d_{R,N}(\lambda)
=\frac{\log Z_{AA}+\log Z_{BB}-2\log Z_{AB}}{2N}\ge0 .
\tag{1}
$$

* 对任意预定的 $\lambda>0$，沿任何同时给出场切线 $X,Y$ 的 $R\to\infty$ 子列，以及任何 $N\to\infty$，(1) 有仅取决于 $X,Y$ 的共同极限。该极限为零当且仅当 $X,Y$ 同律。该结论可用一张平面，也可用一列互相平行的方块。后者不需要单面重建。
* 取 $B=\mathrm{nn}$ 时，题设全律比较等价于 $d_{R,\lfloor R\rfloor}(1)\to0$。亦可先取 $N\to\infty$。有限长度到无限长度的误差一致为 $O(N^{1-2\alpha})$，$\alpha>1/2$ 来自两端的滑动幂。
* 若 $X,Y$ 不同，取它们首次有差异的偶数阶面矩 $k$，平行方块版取体矩。则在这条子列上，对某个 $c>0$、全部充分小的 $\lambda>0$ 和全部充分大的 $R,N$，有 $d_{R,N}(\lambda)\ge c\lambda^{2k}$。这里 $R,N$ 的下界无须随 $\lambda\downarrow0$ 增大。

这些是下面在明确输入下证明的比较和归约。尚未对题设的不同核证明 (1) 的上极限为零。特别是，Cauchy–Schwarz 只给所需比较的相反方向。

## 采用的输入

用 $R=a^{-1}$、$D_{K,R}^2=\operatorname{Var}_K M_{K,1/R}(p)$、$g_{K,R}^2=G_K(\lfloor R\rfloor e_1)$。下列有限程结论按[输入说明](../input/README.md)所列版本的候选手稿使用，不把它们标为 Lean 结论。

* 核非负、有限程、立方对称，正键生成全格。加用[站镜的差耦合序][reflection]和[键中镜补充条件][vector]，即相应同侧不同点 $u,v$ 满足 $J(u-v)\ge J(u-\theta v)$，镜面取坐标站镜、坐标键中镜及面对角站镜。[核的范围][model]给出的充分条件是立方对称范数的非增剖面，含 $0<\|x\|_1\le2$ 等权的 24 键核。
* [尺度 (4)][scale]、[场 (1)][field]给 $D_{K,R}\asymp R^3g_{K,R}$，$G_K(x)\asymp g_{K,|x|_\infty}^2$。可取两端公用的 $1/2<\alpha<\gamma<3/4$，使 $c(r/s)^\gamma\le g_{K,s}/g_{K,r}\le C(r/s)^\alpha$，$1\le r\le s$。取较小下指数和较大上指数即可。采用场律子列紧性、混合矩收敛、Wick 上盖和无接触项。
* [平面磁迹][trace]及[镜像奇稿][vector]给任意固定面矩形的迹收敛、从两侧用体窗逼近、各阶分离点矩连续。平面二点包络在近对角至多 $C|x-y|^{-2\gamma}$。它在二维上局部可积，故分离矩与 Wick 上盖确定所有面读数。面矩形的格边取整方式不影响结论。采用[厚板稿][reflection]的极限反射正性，**不要求有限程原格逐层反射正**。
* 一张平面版另采用[单面重建][single]。其前提包含长方体六面分隔、任意实场下的片迹分离比较、正侧和负侧均可恢复迹，以及 OS 谱条件。有限程原格的一层通常不能分开两侧。该稿在极限用薄盒有界插入实现局部投影，再由半侧模平移恢复法向群。若不采用这条候选长链，下文平行方块版仍给全律判据。
* 只在最后把 $B$ 专取为最近邻时用同核唯一性。[最近邻声明][unique]的 [ClassifiesNonzeroLimits][classify] 在固定 $\nu$ 下量化非零弱极限，倍数来自归一比。Wick 界给参考窗二次矩一致可积，各子列都满足 $E X(p)^2=1$，所以倍数固定。这个 Lean 结论没有量化另一枚核。

以下推导还用 [Ding–Song–Sun 推论 1.3][dss]。任意实场下的两点协方差介于零和零场二点之间。先对有限自由图使用，固定每次有限的附加图及 $R,N$ 后自由耗尽。

## 固定布置

在平行方块版枚举 $\mathbb Q^2\times\mathbb N_{\ge1}$，下标从 $0$ 开始。例如写最简分数，按分子绝对值、分母与正整数的总和递增，再字典排序。第 $i\ge1$ 项读下标 $v_2(i)$，即 $2$ 在 $i$ 中的指数，得到 $(y_i,z_i,k_i)$，置 $r_i=1/k_i$。取

$$
S_i=\{4i\}\times[y_i,y_i+r_i)\times[z_i,z_i+r_i).
$$

一张平面版用 $\mathbb Q\times\mathbb N_{\ge1}$ 的同样枚举，改取 $S_i=[4i,4i+r_i)\times[y_i,y_i+r_i)\times\{0\}$。以下只用枚举覆盖性与每个标号的周期重复。若使用[场稿][field]中分离矩实解析性，可在任一版把有理横向偏移全部限制到 $(0,1)$，使整列只占固定宽度。

在格上取 $R\ge2$。首坐标起点取 $4i\lfloor R\rfloor$，其余起点坐标乘 $R$ 后逐一向下取整，两条边各取 $\lfloor Rr_i\rfloor$ 站，记所得集合 $S_{i,R}$。首坐标约定使整段平移时相对位置精确不变。允许空方块。定义

$$
W^K_i=\frac{R}{D_{K,R}}\sum_{x\in S_{i,R}}\sigma^K_x,
\qquad
b_i=\frac{\tau_i+\tau_i'}2,\qquad
Z_{KL}=E\exp\left\{\lambda\sum_{i=1}^N b_i(W^K_i+W^L_i)\right\}.
\tag{2}
$$

两层各自独立，即使 $K=L$ 也如此。全部 $\tau_i,\tau_i'$ 是独立公平自旋，与两层独立。每枚新增边从一枚辅助自旋连到相应方块中的一枚物理自旋，强度 $\lambda R/(2D_{K,R})$。同一层的新增边全等权。这是真正的零场铁磁配分函数比，有限图分母删去新增边并保留顶点。$R$ 因子把三维求和单位换为二维求和单位。

记 $\nu$ 为 $b$ 的积律，每项在 $-1,0,1$ 上质量为 $1/4,1/2,1/4$。写

$$
K_A(h)=\log E\exp\Big(\sum_i h_i W_i^A\Big),\qquad
F(b)=K_A(\lambda b)-K_B(\lambda b).
$$

$K_B$ 同样定义。由 $Z_{AB}=E_\nu e^{K_A(\lambda b)+K_B(\lambda b)}$，(1) 非负。令 $P_s$ 相对 $\nu$ 的密度正比于 $\exp((1+s)K_A(\lambda b)+(1-s)K_B(\lambda b))$，$-1\le s\le1$。有两种精确写法

$$
e^{-Nd_{R,N}}=\sum_b\sqrt{P_1(b)P_{-1}(b)},\qquad
d_{R,N}=\frac1{2N}\int_{-1}^1(1-|s|)\operatorname{Var}_{P_s} F\,ds.
\tag{3}
$$

前者直接取平方根。后者用对数配分函数对 $s$ 求两次导数，再积分。

## 统一可和与有限长度

令 $q=2\alpha>1$、$w_{ij}=(1+|i-j|)^{-q}$。两层各有

$$
0\le \partial_i\partial_j K_A(h)
   \le \Gamma^A_{ij}:=E W^A_i W^A_j\le C w_{ij}
\tag{4}
$$

于任意实 $h$。前两步用 FKG 和 [Ding–Song–Sun][dss]。不同方块在第一坐标的格距至少 $cR|i-j|$，总点数每块至多 $R^2$。同块用平面行和 $\sum_{|u|\le R,\,u_1=0}G_A(u)\lesssim R^2g_{A,R}^2$，由 $2\gamma<2$。因此常数独立于 $R,N$ 及所有标号。$B$ 同理。

对不交支撑的 $h,g$，双积分给出

$$
|K_A(h+g)-K_A(h)-K_A(g)|\le C\sum_{i,j}|h_i g_j|w_{ij}.
\tag{5}
$$

又 $\nabla K_A(0)=0$，$\|h\|_\infty\le\lambda$ 时每个梯度分量至多 $C\lambda$。故删去或替换一个方块对任一 $\log Z$ 的影响至多 $C\lambda^2$，先删再加即可。切下一段长 $m$ 的连续指标，(5) 给它与任意外部的配分函数乘法误差，在对数上至多

$$
C\lambda^2\sum_{i=1}^m\big(i^{1-q}+(m+1-i)^{1-q}\big)
\le C'\lambda^2m^{2-q}.
\tag{6}
$$

这里先固定 $b$ 算 (5)，然后按独立积律积分。

长 $2^j$ 的对齐指标段 $u2^j+1,\ldots,(u+1)2^j$，除最后一项外标号与前缀完全相同。由平移不变性，其 $\log Z$ 与前缀相差 $O(\lambda^2)$。故由 (6)，两个相邻二幂长度的单位长度对数配分函数相差 $O(\lambda^2 2^{j(1-q)})$。几何和给极限及误差。对任意 $N$，从左到右按二进制展开拆成递减的对齐段。加总 (6) 与各段前缀误差，因 $2-q>0$ 总量至多 $C\lambda^2 N^{2-q}$。从而对任意实 $R\ge2$ 有

$$
d_R(\lambda)=\lim_{N\to\infty}d_{R,N}(\lambda),\qquad
|d_R(\lambda)-d_{R,N}(\lambda)|\le C\lambda^2 N^{1-q}.
\tag{7}
$$

固定 $N$ 时，沿给出 $X,Y$ 的同一半径列，所有 $K_A(\lambda b), K_B(\lambda b)$ 收敛，由面迹收敛与 (4) 给的次高斯上盖。故 (7) 给任意 $R,N$ 共同发散的极限 $d_{X,Y}(\lambda)$，且两场同律时它为零。这里先在固定长度取场极限，再用一致误差，没有把越来越大的读区直接交给弱收敛。

## 正缺口

对固定有限指标集 $I$，记 $u_I$ 为这些指标取一、其余取零的向量。若有

$$
\lim_{R\to\infty}\big[K_A(\lambda u_I)-K_B(\lambda u_I)\big]\ne0 ,
\tag{8}
$$

则 $d_{X,Y}(\lambda)>0$。只在选定子列取极限。给 $I$ 的最小包络区间左右各加 $m$ 项空白缓冲，得区间 $D$。考虑 $D$ 上两个图样，分别是全零和恰在 $I$ 取一。给定 $D$ 外任意图样，记其源为 $g$。按 (5) 有

$$
\left|K_A(g+\lambda u_I)-K_A(g)-K_A(\lambda u_I)\right|
\le C\lambda^2|I|m^{1-q}.
$$

对 $B$ 同样成立。选足够大的固定 $m$，两种 $P_{\pm1}$ 对上述两个图样的条件概率比落在互隔的紧正区间，因为对数比分别是同一个先验对数比加两倍相应的 $K$ 增量。这个分隔在混合任意外部条件后仍成立，两个概率的比是相应条件比的加权平均。两图样各自的条件概率至少为 $4^{-|D|}e^{-C\lambda^2|D|}$，由 (4) 的梯度上盖。因此两种条件律在 $D$ 上的平方根亲和度至多 $1-c$，$c>0$ 与 $R,N$ 无关。

任取 $L$ 为足够大的二幂，大于 $|D|$ 且大于 $\max I$，则 $I+L\ell$ 上的标号完全相同。可在 $1,\ldots,N$ 中取至少 $N/L-O(1)$ 个互不交叠的重复区间，略掉可能越界的起首和末尾。逐个揭示这些区间。给定已揭示记录后下一份仍有上述亲和度缺口。把联合概率写成条件概率之积，从最后一段向前对平方根乘积求和，整表亲和度至多 $(1-c)^{N/L-O(1)}$。未揭示的指标只会使整表亲和度更小。(3) 遂给结论。

## 从固定剂量到全部磁矩

设 $d_{X,Y}(\lambda)=0$。上节推出每个有限正源子表都有相同指数矩。下面只通过**改变方块位置和边长**恢复全部磁矩，$\lambda$ 始终固定。

### 连续横向间隔

任取有序的 $l$ 个标号 $m_1,\ldots,m_l$，可重复。先选严格递增的正整数 $n_j$ 满足 $v_2(n_j)=m_j$。若 $L=2^{1+\max m_j}$，改取

$$
n'_j=n_j+L\sum_{a<j}h_a,\qquad h_a=0,1,2,\ldots ,
$$

仍有同一组标号。故对按这些标号指定的方块，指数乘积期望在相邻第一坐标间隔的等差数列笛卡尔积上相等。各步长都是 $4L$。

保持其余间隔不变，只平移某一切口右边的全部方块。两组支撑严格分离时，乘积期望向更大间隔平移 $t\ge0$ 得

$$
\langle f,e^{-tH}g\rangle,\qquad H\ge0 .
\tag{9}
$$

这里只要极限的反射正半群。具体地，在切口的反射内积下，左组反射给 $f$，右组给 $g$。正向平移在反射内积下对称，由反复使用 $\|T_tu\|_{\rm OS}^2\le\|u\|_{\rm OS}\|T_{2t}u\|_{\rm OS}$ 和 $\|T_su\|_{\rm OS}\le\|u\|_{L^2}$ 得压缩性。平移连续性和 $T_t=T_{t/2}^2$ 给自伴正压缩半群。面指数先以严格在相应开侧的体窗柱函数逼近，面迹均方逼近和统一指数矩给 $L^2$ 收敛。

从等差数列首项开始比较 (9)。谱测度经 $u=e^{-4LH}$ 推到 $[0,1]$ 后，两份有限复测度全部整数矩相等，故测度相同。对任意 $t>0$ 积分 $u^{t/(4L)}$ 即得全部更大间隔的等式。对更小但仍分离的间隔，以该处为新的平移起点，(9) 在正实平移处实解析，由已得开区间和零处连续性延伸。逐间隔重复即可。一张平面版需要间隔比左方块的第一坐标边长大，平行方块版只需间隔严格为正。

### 小方块

任取第一坐标严格递增、其余坐标有理的互异点表 $x_1,\ldots,x_l$，放置以各点为起角的边长 $r=1/k$ 方块。对所有充分小的 $r$，上述连续间隔论证适用于它们的每一个子表。记各面迹读数为 $U_j$。取子表的交错和，两场有相同的

$$
E\prod_{j=1}^l (e^{\lambda U_j}-1).
$$

除以 $(\lambda r^2)^l$，令 $r\downarrow0$，所得恰为分离点矩。以下给出误差说明。由二点上盖，每个同窗 Wick 配对至多 $C r^{4-2\gamma}$，异窗配对至多 $C_xr^4$。展开每个因子的指数级数，每个窗至少出现一次。只有每窗恰一次的项保留。若有 $b$ 个跨窗对和 $a$ 个同窗对，则 $2b+a\ge l$，所以

$$
4b+(4-2\gamma)a\ge 2l+(2-2\gamma)a .
$$

若 $a=0$ 但有某窗重复，则 $4b\ge2l+2$。故总余项是 $O_{x,l,\lambda}(r^{2l+2-2\gamma})$，把配对上盖中剩余的 $r$ 幂换成一后由有限维高斯指数级数求和。主项按分离点连续性给所述极限。

第一坐标互异、有理横移的点表稠密。由无接触项和 Wick 矩确定性，平行方块版得整个场律相同，一张平面版得整张迹律相同，再调[单面重建][single]。若横移限定在 $(0,1)$，先用互异点矩的实解析性延拓。三维或二维标号互异点构形空间均连通。这证明固定 $\lambda$ 的充要性。

## 第一次不同的矩给出幂次下界

若两律不同，取第一个不同的面矩阶数 $k$，平行方块版取体矩阶数。翻号使 $k$ 为偶数。存在 $k$ 个不同的固定指标 $I$ 使

$$
\left|\partial_I K_A(0)-\partial_I K_B(0)\right|\ge c_0>0,
\qquad \partial_I=\prod_{i\in I}\partial_i
\tag{10}
$$

对所选子列上的全部充分大 $R$ 成立。否则较低矩相同使每份 $k$ 阶混合矩也相同。对 (9) 改用迹读数的乘积，仍有平方可积性，连续间隔和小窗极限将给点矩相同，矛盾。每个 $I$ 的二幂周期重复均有同一下界、同一符号。

### 任意外围小场

对每个 $0<\lambda\le1$ 及 $\|h\|_\infty\le\lambda$，有

$$
\sup_{h}\left|\partial_I K_A(h)-\partial_I K_A(0)\right|
\longrightarrow0\qquad(\lambda\downarrow0)
\tag{11}
$$

一致于 $R,N$。考察 $I$ 上的实源 $v$，由 (4)

$$
|K_A(h+v)-K_A(h)-K_A(v)|\le C\lambda\|v\|_1.
$$

两份局部函数在固定实紧集上有各固定阶的统一导数界。事实上以 $h+v$ 倾斜时，所有 $W_i$ 的均值由 (4) 的梯度界控制，中心化后又由 (4) 积分得次高斯上盖。用矩与累积量关系即可。用步长 $\eta$ 的 $k$ 重前差分逼近混合导数，误差 $O_k(\eta)$，两份差分商之差 $O_k(\lambda\eta^{1-k})$。取 $\eta=\lambda^{1/k}$ 得 (11)。

定义 $\Delta_I F$ 为在 $I$ 中每个变量从零切到一的混合差分，其他变量不动。由 (10)–(11) 与微积分，存在统一的 $\lambda_0>0$，当 $0<\lambda\le\lambda_0$ 时

$$
|\Delta_I F(b_{I^c})|\ge \tfrac12 c_0\lambda^k
\tag{12}
$$

对每个外围图样以及每个周期重复均成立，符号相同。

### 直接读出混合差分

固定 $s\in[-1,1]$ 和 $P_s$。取 $K\ge c_I N$ 份互不交叠的周期重复 $I_a$。对每一份令

$$
T_a(b)=
 \frac{\prod_{i\in I_a}(\mathbf1_{\{b_i=1\}}-\mathbf1_{\{b_i=0\}})}
 {P_s(b_{I_a}\mid b_{I_a^c})}.
$$

条件于外部，$T_a$ 均值为零，且 $E_{P_s}[FT_a\mid b_{I_a^c}]=\Delta_{I_a}F$。分母由 (4) 和固定 $k$ 有统一正下界。若 $a\ne b'$，改变 $I_a$ 上的图样只使 $I_{b'}$ 上任一图样的对数条件概率改变至多

$$
C\lambda^2\sum_{i\in I_a,j\in I_{b'}}w_{ij}.
$$

证明是把 $I_{b'}$ 两图样的对数比在 $I_a$ 两种边值间相减，按 (4) 对两组变量积分，再对条件表归一化。于是 $T_{b'}$ 在 $I_a$ 上的振幅也有上述上盖，常数可依赖 $k$。将 $T_{b'}$ 中 $I_a$ 的输入先换成固定值和 $T_a$ 配对，贡献为零，故 $|E_{P_s}T_aT_{b'}|$ 受同一上盖控制。由 $w$ 行可和及指标不交，

$$
\operatorname{Var}_{P_s}\sum_{a=1}^K T_a\le C_k K,\qquad
\left|\operatorname{Cov}_{P_s}\left(F,\sum_{a=1}^K T_a\right)\right|
\ge c_0 K\lambda^k/2 .
$$

Cauchy–Schwarz 给 $\operatorname{Var}_{P_s} F\ge c N\lambda^{2k}$，代 (3) 得声称的定量下界。此法不把一个随 $\lambda$ 减小而增宽的整段空白事件当作固定正概率事件。

## 可直接提取的二点差

令 $D_{ij}=\Gamma^A_{ij}-\Gamma^B_{ij}$，取 $\delta=2(q-1)/(q+1/2)>0$。对所有充分小的 $\lambda>0$ 一致于 $R,N$ 有

$$
\left|d_{R,N}(\lambda)-
 \frac{\lambda^4}{N}
 \left(\frac18\sum_{i<j}D_{ij}^2+
       \frac1{32}\sum_i D_{ii}^2\right)\right|
\le C\lambda^{4+\delta}.
\tag{13}
$$

### 有效条件律的比较

记 $\mathrm{osc}_i f$ 为只改变 $b_i$ 时 $f$ 的最大振幅。$P_s$ 的第 $i$ 个单点条件律对 $b_j$ 的全变差振幅，按 (4) 的两组积分至多 $C\lambda^2 w_{ij}$，$j\ne i$。取矩阵 $B_{ij}=C\lambda^2w_{ij}\mathbf1_{i\ne j}$，$\lambda$ 小到其行和至多 $1/2$。令 $E_i$ 表给定 $b_{i^c}$ 的条件期望，$T=N^{-1}\sum_i E_i$。逐坐标有

$$
\operatorname{osc}(Tf)\le [(1-1/N)\mathrm{Id}+B/N]\operatorname{osc}(f).
$$

这是因为 $E_i f$ 在 $i$ 上恒定，另一坐标改变时可先改函数值、再改单点条件律。迭代后 $T^n f$ 一致趋于均值。把 $f-E_{P_s} f$ 写成 $\sum_{n\ge0}(\mathrm{Id}-T)T^nf$，与 $g$ 配对。每项用单点条件协方差的振幅上盖并求和，得

$$
|\operatorname{Cov}_{P_s}(f,g)|
 \le \operatorname{osc}(g)^{\mathsf T}(\mathrm{Id}-B)^{-1}
                              \operatorname{osc}(f).
\tag{14}
$$

这个对称非负矩阵行和至多二，非对角行和 $O(\lambda^2)$。另由 (4)，任意固定不超过四项的联合律相对 $\nu$ 对应边际的对数密度绝对值为 $O(\lambda^2)$，先条件于其外部再平均即可。

### 局部线性响应

设 $Q=\tfrac12\sum_{ij}D_{ij} b_i b_j$。有

$$
\mathrm{osc}_i(F-\lambda^2 Q)\le C\lambda^{2+\delta}.
\tag{15}
$$

为证，固定 $i$，将 $b$ 截为 $|j-i|\le m$ 内的 $b^{(m)}$，允许 $b_i$ 沿实区间变化。(4) 给 $\lambda\partial_i K_A(\lambda b)$ 与截断版之差至多 $C\lambda^2m^{1-q}$，线性响应项同样。记 $H=\sum b_j^{(m)}W_j^A$。由 (4) 它是方差代理 $Cm$ 的中心次高斯变量，$W_i^A$ 为常数量级。当 $\lambda^2m\le1$ 时，翻号和三阶 Taylor 余项给

$$
\lambda\,\frac{E W_i^A e^{\lambda H}}{E e^{\lambda H}}
 =\lambda^2 E W_i^A H+O(\lambda^4m^{3/2}).
$$

具体地，分母在 $1$ 与 $1+C\lambda^2m$ 之间，$E W_i^A H$ 一致有界。分子余项由 $E|W_i^A||H|^3 e^{\lambda |H|}\le C m^{3/2}$ 控制。取 $m=\lceil\lambda^{-2/(q+1/2)}\rceil$，两层相减，再沿 $b_i$ 积分即得 (15)。

由 (14)–(15) 和 $\mathrm{osc}_i Q\le C$，

$$
\operatorname{Var}_{P_s}F
=\lambda^4\operatorname{Var}_{P_s}Q+O(N\lambda^{4+\delta}).
$$

再把 $\operatorname{Var}_{P_s}Q$ 与 $\operatorname{Var}_{\nu}Q$ 作比较。两项单项式支撑相交时，协方差差为 $O(\lambda^2)$，由最多四项的密度比较。其系数乘积绝对值之和至多 $CN$，由 $D$ 的绝对行和。支撑不交时积律协方差为零，(14) 只读非对角，用其 $O(\lambda^2)$ 行和再用两次 $D$ 的绝对行和，总费用至多 $CN\lambda^2$。最后 $E_\nu b_i^2=1/2$、$\operatorname{Var}_\nu b_i^2=1/4$，不同的非对角对及中心化对角项彼此正交。代入 (3) 即得 (13)。

## 缺口的强度

对 $B=\mathrm{nn}$，记 $d_*(\lambda)=\limsup_{R\to\infty}d_R(\lambda)$。上述结果把几种要求区分开来。

* $d_*(\lambda)=o(\lambda^4)$ 当 $\lambda\downarrow0$，当且仅当所有切线的二点核与最近邻相同。正向用 $k=2$ 的下界，反向对 (13) 的平方和先截断 $|i-j|$，尾由 $w^2$ 控制。固定距离内只需有限个标号，因下标 $v_2(i)\ge m$ 的比例至多 $2^{-m}$。其余二点沿格距列一致趋同。也可先由 (7) 在每个固定 $\lambda$ 取切线极限，再传 (13)。
* $d_*(\lambda)$ 在零处小于每个幂次，即对每个 $n$ 都有 $o(\lambda^n)$，当且仅当全律同一。正向用 (12) 后的下界。反向由 (7) 与固定段收敛，事实上每个固定 $\lambda$ 都有 $d_*(\lambda)=0$。
* 直接的缺失命题仅为一项下界，即对 $N=\lfloor R\rfloor$ 和 $\lambda=1$，证明 $Z_{AB}\ge e^{-o(N)}\sqrt{Z_{AA}Z_{BB}}$。三图有相同辅助自旋，不同之处在两侧原格和各自真实单位。两端的临界性、相同二点或分别唯一，均未在这里推出这项下界。

[model]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/model.md
[scale]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/scale.md
[field]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/field.md
[reflection]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/reflection.md
[vector]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/vector.md
[trace]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/plane.md
[single]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/single.md
[unique]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Comparator/Unique.lean#L13
[classify]: https://github.com/TheoryLandscape/three-dimensional-ising-model/blob/0ba07c4ef6e8796826458b18cc4a89f8ba87ed48/QFTModel/Ising3D/QuantumFieldTheory/ScaleAndConformalCovariance/Definition.lean#L32
[dss]: https://arxiv.org/pdf/2107.09243#page=2
