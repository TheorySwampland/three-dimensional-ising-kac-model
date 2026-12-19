# 联合反射正性迫使临界两层相同或独立

这个判据不预设两层有共同的标度维数、共形协变、传递谱或场单位。**未解的是构造保持两份临界边际、又能在连续尺度保留非平凡相关的联合反射正耦合。** 下面先把这件事和整场比较接起来。所引单层手稿保留其候选证明的状态。

## 命题

取满足[核的镜像序][model]的两枚固定核，例如最近邻和 $0<\|z\|_1\le 2$ 等权核。用同一个非负非零 Schwartz 窗 $p$ 规范。取两边的任意实际磁切线 $X,Y$，允许它们来自不同格距列。记

$$
  \mathcal N=\{e_i\}\cup
    \{(e_i\pm e_j)/\sqrt2:1\le i<j\le3\}.
$$

**假设**有保持两边际的联合概率律 $\pi$，对每一 $n\in\mathcal N$、每一 $b\in\mathbb R$ 及所有只读 $n\cdot x>b$ 中两层的复有界柱函数 $F$，满足

$$
 E_\pi[\overline{F\circ\theta_{n,b}}F]\ \ge 0.                 \tag{1}
$$

反射同时作用于两层，保持层标签。结论如下。

* 若有任一对同面磁窗 $E_\pi X_H(f)Y_H(g)\ne0$，$H=\{x_3=0\}$，则两层场律相同。
* 采用单层的[最高投影][frame]及[扇区分类][sector]后，非零磁窗可弱化为 **$\pi$ 不是独立积**。若两边际不同，唯一满足 (1) 的耦合为独立积。若边际相同，满足 (1) 的耦合恰为独立积、$(X,X)$、$(X,-X)$ 三者的凸组合。

因此对每一实际有限程切线与一份归一化后的最近邻极限，找出一个不独立的 (1) 耦合即够。反过来，边际相同时恒等耦合满足 (1)。这给出一个没有指定联合场微观实现的充要判据。

### 单层输入

* [场与分离估计][field]给任意切线的欧氏不变性、Wick 上盖、离碰撞实解析及两侧滑动幂。写 $g_X(r)^2=K_X(r e_1)$ 为体二点核，$g_X(s)/g_X(r)$ 对 $0<r\le s$ 夹在 $c(r/s)^\gamma$ 和 $C(r/s)^\alpha$ 之间，可取 $1/2<\alpha<\gamma<3/4$，两层统一减小余量即可。
* [面迹][plane]给平面与立方表面的 Markov 分隔，面迹可从两侧分别读出。面上紧支测试的所有有限阶矩有界，平移在每个有限 $L^q$ 中连续。分离点二点核的连续性及 $|z|^{-2\gamma}$ 的平面积分上盖先给均方连续，Wick 上盖再给高阶。体窗为各平行面迹窗的 Riemann 和极限。
* [薄盒重建][single]的两项条件比较与[片迹][subplane]第一节允许在给定一张平面上任意有限矩形组合后，对相互分离的两组面或体读数比较条件联合律和边际积。正距时有双向有界密度，直径 $s$ 对距离 $d\gg s$ 时对数界为 $C(s/d)^\alpha$。另用[奇磁方向的行列式][rank] (2)、[开壳分隔][markov]。这些均为各单层自身的输入。

以下论证 (1) 如何强制共同局部性。核心在于**远处插入可以沿有限组方向绕开小立方**，所以不会只得到半空间或凸片的局部性。两层联合的欧氏旋转和联合的分离实解析均不用假定。

## 一维解析延拓

各层只读一个开半空间的两层 $L^2$ 函数可由有界柱函数逼近。复极化给反射形式的 Hermitian 性。取一边为常数，并取两边一般乘积，得到联合律在该镜下不变。两侧体读数生成全空间，因为在每层中去掉零厚平面不改读数。因此 (1) 也延到闭半空间中可从开侧逼近的迹读数。两平行反射的积给平移不变。

沿任一允许法向取时间。以反射形式商掉零范数再完备，正时平移给强连续正自伴压缩半群 $S_t$。具体地，平移在形式上对称，而

$$
 \|S_t F\|_{\rm OS}^2
    =\langle F,S_{2t}F\rangle_{\rm OS}
    \le\|F\|_{\rm OS}\|S_{2t}F\|_{\rm OS}.
$$

迭代并用 $\|S_s F\|_{\rm OS}\le\|F\|_{L^2(\pi)}$ 得压缩。强连续先在连续有界柱函数上得到，正性用 $S_t=S_{t/2}^2$。谱演算给 $\Re t>0$ 的全纯延拓，范数至多一。零时面上有界函数 $M$ 的乘子范数至多 $\|M\|_\infty$，因为 $\sqrt{\|M\|_\infty^2-|M|^2}$ 仍是允许的零时乘子，在反射形式中用它的非负平方。

令 $A,C$ 分别为时间 $\le a$、$\ge d$ 的有界两层观测，$f$ 的时间支撑在 $[u,v]$，$Z$ 为其中一层，$\lambda$ 实。于是

$$
    t\longmapsto E_\pi[A e^{i\lambda Z(f(\cdot-tn))} C]
       \quad\text{在 }a<t+u\le t+v<d\text{ 的开区间实解析}.         \tag{2}
$$

确实把体窗按时间作 Riemann 和，指数成为有限个范数一的面乘子，依时间次序用半群连接。前后两段分别为 $S_{t+u-a}$、$S_{d-t-v}$，中间各乘子和间隔与 $t$ 无关。反射内积的左向量用 $A$ 的反射共轭，右向量用 $C$ 平移，二者范数之积至多 $\|A\|_2\|C\|_2$。因此这些矩阵元在相应复条带一致有界。实轴逐点收敛，正规族和解析唯一性给 (2)。若一侧没有别的读数，可在该侧任取一张更远的截面。

## 跨立方的条件消去

取以原点为心、外接球半径 $r$ 的闭立方 $B$。取 $Y$ 层内部的有界 $U$，写

$$
     W=U-E[U\mid Y_{\partial B}],\qquad
     E[W\mid Y_{B^{\rm ext}}]=0.                                  \tag{3}
$$

第二式用表面分隔和迹的两侧逼近。以下 $G$ 只读 $Y$ 的开外域。先证若 $F$ 只读某个允许半空间内的 $X$，且该半空间与 $B$ 被其边镜严格分开，则

$$
                       E_\pi[W G F]=0.                            \tag{4}
$$

沿边镜分割 $G$，只需考虑两侧外域观测 $G_-,G_+$ 的积，$B$ 在负侧。$W G_-$ 对 $Y$ 镜面迹的预测为零，因为两者相乘后仍对整个 $Y$ 外域条件均值为零。由单层面分隔与镜对称，$W G_-$ 的反射平方范数等于该预测的平方范数。联合反射形式的 Cauchy–Schwarz 即给 (4)。切分的边镜可略去，其余按有界逼近完成。

**断言。** 存在纯几何常数 $L$，使 (4) 对只读 $|x|>Lr$ 中全部 $X$ 的任意有界 $F$ 成立。这里所有 $Y$ 外部读数仍可离立方任意近。

先看法向集。存在 $c>0$，对任意单位向量 $u$，$\{n\in\mathcal N:|n\cdot u|\ge c\}$ 任删一个方向后仍张成三维。先取阈值 $>0$。若删除一个面对角方向，保留 $u_i\ne0$ 的各轴，$u_j=0$ 的轴可由 $e_i\pm e_j$ 至少一条补出。若删去 $e_i$，有别的 $u_j\ne0$ 时用 $e_j$ 和至少一条 $e_i\pm e_j$ 恢复 $e_i$，再补其余轴。仅 $u_i\ne0$ 时，两种符号同时保留。有限方向和单位球紧性给统一阈值。以下取 $L>2/c$。

先把 $F,G$ 分为有限组体窗指数的积。考虑 $X$ 的各标记中心 $x_i$ 均在 $|x_i|>Lr$，$Y$ 的各中心 $y_j$ 均在 $B^{\rm ext}$，所有中心在每一允许法向的投影两两不同。每枚测试的支撑暂取在对应中心的充分小邻域。保持 $Y$ 中心不动，将 $X$ 中心逐个移入 $x_3>2Lr$，终点可选为仍满足全部投影互异的点，最后一组由 (4) 得零。

对一个正在移动的中心 $x$，其余中心记为 $z$。在 $|x|>Lr$ 中，避开如下有限条直线，

$$
   n\cdot(x-z)=m\cdot(x-z')=0,
          \qquad n,m\in\mathcal N,\quad n\ne m .
$$

允许 $z=z'$。去掉这些直线后的开域路径连通，例如把避开闭球的折线轻微扰动即可。在路径每一点，至多一个法向因与别的插入时间重合而不可用，故可选三个线性无关的方向，沿每一方向该点的时间与整个 $B$ 及每一其余标记时间均严格分离。用这三个方向作坐标，在点附近取小开平行六面体，保留全部正余量。固定路径的紧性给出前后相交的有限个这样的邻域，所有测试支撑和其他中心的扰动都可统一取足够小。

在一个这样的邻域内，对正在移动的那枚测试作平移，用 (2) 分别沿三坐标作一维解析延拓。其余 $Y$ 插入和 $W$ 均在被移动窗时间区间的两侧分组。故期望在某个非空开子盒为零，就在整个邻域为零。沿路径反向传播，再按移动顺序反向归纳。每次传播在其他中心的小邻域内同时成立，所以得到初始构形一组开邻域上对任意实频率和测试的零值。这里的局部性只要求移动的标记和其余每一个读数在所用时间轴上分离，静止的读数之间不必分离。

还须消除有限投影重合的例外。对频率逐个求导，由两边各自的 Wick 界与 Hölder 可知
$E_\pi[W\prod_i X(f_i)\prod_j Y(g_j)]$
定义一个多变量分布，在上述开域内只可能支撑于有限张超平面 $n\cdot(z_i-z_j)=0$。若其支撑非空，选支撑中所落超平面数目最少的一点。取小乘积邻域避开不经过该点的其余超平面，则邻域内支撑落在任一经过该点的指定超平面上。沿该法向将这两枚窗各分为时间测试和面内测试的乘积。固定面内测试及其余所有窗后，二时间变量的分布有局部有界密度，其值正是把这两枚体窗换成相应面迹后的配对，由两层单独的高阶迹界和 Hölder 给出。支撑在两时间相等处必使其为零。乘积测试的稠密性与所选支撑点矛盾。由同样的指数矩控制回到任意有限体窗的指数，再用单调类，断言得证。

由 (3)–(4) 得到

$$
 F\in L^\infty(X_{\{|x|>Lr\}})
   \quad\Longrightarrow\quad
 E_\pi[F\mid Y]\in L^2(Y_{B^{\rm ext}}).                         \tag{5}
$$

确实，把 $F$ 换为其对 $Y$ 外域的条件均值后，与 $U G$ 配对的结果不变。这些乘积稠密，因为立方表面在三维体窗中可略去。(5) 也适用于平移后的任意立方和两层互换的情形。

## 从立方消去到双向局部

在 $H$ 上写

$$
         T F=E_\pi[F(X_H)\mid Y_H].
$$

先证 $TF=E_\pi[F(X_H)\mid Y]$。对 $Y$ 的负、正侧有界读数 $A,C$，用 $C-E[C\mid Y_H]$ 的反射范数为零，得

$$
  E_\pi[F(X_H)AC]
    =E_\pi[F(X_H) A E[C\mid Y_H]]
    =E_\pi[F(X_H)E[A\mid Y_H]E[C\mid Y_H]].
$$

第二次用反向反射，零时乘子可归到任一侧。按单层 $Y$ 的面分隔与稠密性即得结论。

令 $D\subset H$ 为有限个有界开矩形的并，$F$ 为 $X_D$ 上的有界函数。$h=TF$ 既读整张 $Y_H$，又对每一离 $D$ 足够远的小立方满足 (5)。取一枚闭方片 $K\subset H\setminus\overline D$，使其可严格装入一个以面上点为心、外接球放大 $L$ 倍仍不碰 $D$ 的立方 $B$。给定 $Y_{H\setminus K}$ 后，$Y_K$ 和 $Y_{B^{\rm ext}}$ 由[片迹条件比较][subplane]有与条件边际积等价的联合律。因此 $h$ 的两个版本给定 $Y_{H\setminus K}$ 后是常数，即 $h$ 可忽略 $K$。若若干此类方片彼此有正距，可同时忽略，因为给定余部后它们有与各自条件边际积等价的联合律。

为说明这足以处理全部空隙，固定大框半径 $M$ 和小数 $\delta>0$。在大框内距 $D$ 与框边均大于 $\delta$ 处，用宽度小于 $\delta/(10L)$ 的细方格覆盖可能去掉的区域，把每一格向内退 $\epsilon>0$ 后同时去掉。余部除 $D$ 外仅有大框外部、宽 $O(\delta)$ 的有限边线邻带与宽 $O(\epsilon)$ 的有限格网邻带。给定 $Y_D$，这些额外资料对任意紧支且离 $H$ 有正距的体场柱函数 $V$ 的条件互信息至多

$$
 C_{V,M,\delta}\epsilon^{2\alpha-1}
    +C_{V,M}\delta^{2\alpha-1}
    +C_V M^{-2\alpha}.
$$

这正是[片迹公式 (3)][subplane]的分片求和。给定 $Y_D$ 后 $h$ 对 $V$ 的附加信息不超过此量，依次送 $\epsilon\downarrow0$、$\delta\downarrow0$、$M\to\infty$。离面柱函数生成体场，故 $h$ 只读 $Y_D$。对有界函数作 $L^2$ 延拓，再用内矩形穷尽任意开片，得到

$$
       T L^2(X_D)\subset L^2(Y_D),\qquad
       T^* L^2(Y_D)\subset L^2(X_D).                               \tag{6}
$$

## 识别边际和联合律

(6) 恰为[双向局部算子][local] (1)。其单层秩一输入可由[有限程行列式][rank] (2) 提供。任意中心化内外读数先分别按整体翻号奇偶分开，奇偶交项为零，偶偶配对由[场稿][field] (2) 再省一个 $g(d)/g(h)$，足以吸入秩一误差。联合小片预测所需的[开壳][markov]可用彼此分离的立方薄壳，或直接用立方表面，外窗离各立方有正距。固定有限个片时，给定各表面后片内读数相互独立，并只读本片的表面条件律。Wick 行和、分离实解析性和三维二点核的旋转不变性均见[场稿][field]，正窗累积量的符号来自每枚有限铁磁格的 Lee–Yang。故沿[局部算子][local]与[多片联合预测][predict]可得下列推论。

1. 若跨层磁配对非零，用公共 $p$ 的方差定标，存在 $a\ne0$ 使 $T X_H(f)=aY_H(f)$ 且 $T^*Y_H(f)=aX_H(f)$。在这一步两层二点核已相同。
2. (6) 交织各小片组的最高联合预测投影，故单层的[预测公式 (1)][predict]给出所有分离面累积量的平方相同。用实解析性和正窗符号恢复原累积量，再用 Wick 和矩确定性恢复面律。
3. [单面重建][single]已明确允许两枚核不同，因而整场同律。亦可在下一段采用更强的扇区分类。

若再采用[最高投影][frame]和[扇区分类][sector]，其单层输入同上，(6) 在两边际不同的情况下迫使 $T F=E F$。边际相同时，$T$ 在常数上恒等，在奇、中心化偶两个扇区上分别乘固定实数 $a,b$。于是面联合律有下式，其中 $\mu$ 为共同面律，

$$
 \pi_H=(1-b)\mu\otimes\mu
       +\tfrac{b+a}{2}\,\mathcal L(X_H,X_H)
       +\tfrac{b-a}{2}\,\mathcal L(X_H,-X_H).                     \tag{7}
$$

面律无原子。否则一枚原子的平面平移轨道是 $L^2$ 中分离的原子指示函数族，又依平移强连续，故这枚原子平移不变。聚类使其质量为一，与非退化面窗矛盾。因此 (7) 的三项两两奇异，系数均非负。

最后证明整场联合律由上述面联合律确定。对所有 $X$ 插入都在 $H$ 正侧、所有 $Y$ 插入都在负侧的观测，由 (1) 与两个单层的零反射范数残差，有

$$
              E_\pi[A(X)C(Y)]
          =E_{\pi_H}\big[E[A\mid X_H]E[C\mid Y_H]\big].           \tag{8}
$$

独立积及同律时 (7) 三种耦合的对应整场混合都满足 (1)，且在 (8) 的构形上有同样的矩阵元。现在对差取 (2) 的逐点传播，不放立方与 $W$，把所有 $X$ 移到正侧、所有 $Y$ 移到负侧。可用方向和投影重合例外与 (4) 的证明完全一致。故全部混合体窗矩相同，再由两边际各自的指数矩控制得到整场联合律。这就证明了第二个结论。

## 一个格上可用的充分条件

允许有限体积、单层不同的定标和相同物理坐标下两套格距。对给出的任意有限程场收敛子列，在进一步子列上构造离散耦合，要求如下。

* 每边在所有光滑体窗上的联合极限保留单层目标，特别是各自的临界自由态切线。只在格点上有相同能量或温度并不足够。
* 对九种方向的有理截距镜子，严格在一侧有限个体窗构成的复指数的有限线性组合满足 (1) 的渐近版本，即实部下极限非负、虚部趋零。可向实际截距逼近，测试在物理坐标反射。由平移连续和有界稠密逼近，任一联合极限满足 (1)。
* 一对固定有界连续体窗读数的跨层协方差绝对值有正下极限。这里用第二个结论，不需要在离散层面处理面迹。

单层紧性给联合紧性，故足够推出每条切线等于最近邻极限。这里既无联合格点 GKS 假设，也无须逐格严格反射正。特别地，独立积总通过前两项，却永远过不了第三项。另由 (7)–(8)，若联合极限对独立积绝对连续，就不能用这条途径取得非平凡耦合。需要在细化时保留奇异成分。

[model]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/model.md
[field]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/field.md
[plane]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/plane.md
[single]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/single.md
[rank]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/stress.md
[subplane]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/fk/subplane.md
[markov]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/box/markov.md
[local]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/modular/local.md
[predict]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/modular/predict.md
[frame]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/modular/frame.md
[sector]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/modular/sector.md

## 条件正关联时只需一项通量消失

另有一个不借助 (1) 的充分条件。假设联合律平移不变、同时作带号坐标置换不变，且对坐标面 $V$ 或其中有限个矩形之并 $D$，给定 $Y_V$ 或 $Y_D$ 后，两层联合律对任意两枚有界非减柱函数有非负条件协方差。交换 $X,Y$ 后亦如此。非减是对两层所有非负磁测试读数取有限个、再作坐标非减函数，允许面迹。线性读数可按截断使用。

取 $V=\{x_1=0\}$，固定 $f,g\in\mathcal S$，$f$ 在 $x_1>0$ 处处严格正、在另一闭侧为零，$g$ 在 $x_1<0$ 处处严格正、在另一闭侧为零。只须一对同面磁窗非零和

$$
 E_\pi\operatorname{Cov}_\pi(X(f),Y(g)\mid Y_V)=0,\qquad
 E_\pi\operatorname{Cov}_\pi(Y(f),X(g)\mid X_V)=0.                \tag{9}
$$

若只假设平移与三个坐标反射，对每根轴各给一对式 (9) 即可。也可只对 $X(f)$ 与任意负侧 $Y$ 函数构成的二元反射矩阵要求半正定，及层互换的版本。的确，$Y(g)$ 减面预测是反射零范数，Cauchy–Schwarz 给 (9)。

证明如下。第一式与条件非负性先给几乎处处的零值。对正侧紧支非负 $f_i$、负侧紧支非负 $g_j$ 分别以 $C f$、$C g$ 占优，差仍是非负测试。故任意 $X(f_i),Y(g_j)$ 的相应条件协方差都为零。单层面分隔还给任意正侧 $Y(f_i)$ 和负侧 $Y(g_j)$ 的相同零值。于是正侧任意两层读数与负侧 $Y$ 给定 $Y_V$ 后独立。为见此点，对两个有限窗列表上分别取实有界 Lipschitz 函数 $A,B$，相应列表各项和记为 $P,Q$。$CP\pm A$ 与 $CQ\pm B$ 皆是非减函数。四个条件协方差非负，和为 $4C^2\operatorname{Cov}(P,Q\mid Y_V)=0$，故全部为零。取符号差分，再以稠密性完成。

这就推出正侧任一 $X$ 读数给定全部 $Y$ 后只读正侧 $Y$，允许边界按迹逼近。对 $H$ 上的 $F$ 同时用上下两侧与单层面分隔，得到 $E_\pi[F\mid Y]=TF$。若 $F=X_H(u)$ 支在面内的开矩形 $D$，则对任何与 $\overline D$ 有正距的足够小闭方片 $K$，可用一张坐标镜隔开 $D$ 和包含 $K$ 的小立方。因此 $TF$ 可忽略该立方，沿 (5) 之后的逐片消去得 $TF\in L^2(Y_D)$。

现在只需将这个**单窗**结论扩展到有限个矩形的并 $D$。对每一枚支在其中一个矩形的 $X$ 面窗 $P_i$，由塔式公式及上段结论，

$$
                 \operatorname{Cov}_\pi(P_i,Q(Y_H)\mid Y_D)=0
$$

对任意 $Q$ 成立。重复非减的正负 Lipschitz 比较，即得 $X_D$ 上任意柱函数给定 $Y_H$ 时只读 $Y_D$。层互换给伴随，恢复 (6) 和全律判据。因此在这条路线中不需联合反射正性或联合解析延拓。条件正关联指**跨层联合律在给定单层记录之后**，单层的 FKG 和两层在未给条件时的正关联均不足以代替。尚没有对两枚目标核构造同时满足这些条件的非平凡联合律。
