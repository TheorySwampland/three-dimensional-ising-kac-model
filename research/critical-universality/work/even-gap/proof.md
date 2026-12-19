# 无序双簇的端点估计与第二偶能级

## 删图上的严格三次界与低偶态的方向约束

**仍未证明 $E_2>3$。** 以下是基于文内列明的最近邻研究稿输入的新推导，均待复核。$e,E_2$ 为去真空、翻号偶、立方不变的径向能量前两项，按重数计。[原题](#问题和进度)的扣热算子范数记作 $\mathcal S(r,R)$。下面先说明哪一项已经严格跨三，再说明一条不通过标记簇的直接谱约束。

### 无序源站集之外的误差

取充分大而后固定的 $r$ 和 $m\ge4r$。用题设参考带和原权，按 [current.md (1)](current.md#有限图上的精确表示) 在两电流正整数总流上保留两枚分离的源分量。未归一测度为 $\rho$，总质量 $k$。记这两枚完整分量的无序站集为 $K$，删它们以后为 $D$，其单份自由自旋律为 $\mu_D$。下式中取固定 $0<c_0<1/4$，两端分别只读 $Q_m$ 和 $Q_{c_0R}^c$ 中的余站。存在模型常数 $\delta>0$ 使
$$
 \boxed{\quad
 \int \sup_{\substack{u,v\ \text{翻号偶}\\
         \|u\|_{L^1(\mu_D)},\|v\|_{L^1(\mu_D)}\le1}}
       |\operatorname{Cov}_{\mu_D}(u,v)|\,d\rho
                 \le C_{m,c_0}R^{-3-\delta} .
 \quad}                                                            \tag{I}
$$
上确界在积分内，允许跟随删图改变测试。见 [perforated.md (1)–(21)](perforated.md#结论)。在许多保留通路的夹层，先用换域把二点行列式的误差降到相对小量。于是有限图四点不等式的加权壳和保留主系数一。再用接线下盖迭代相对损失，最后用三个终端的割点计数支付三次。此处不要求删图本身有全格二点下盖。

对任意绝对值至多一的两端**类型偶**函数 $f,h$，给两枚源分量相反类型，余站用两份独立 $\mu_D$ 自旋的乘积赋型，记所得均值为 $f_*(K),h_*(K)$。结合 [odd-pair.md](odd-pair.md) 的有号奇项，缩小 $\delta$ 后，
$$
 \boxed{\quad k\operatorname{Cov}_\nu(f,h)=
       k\operatorname{Cov}_{\rho/k}(f_*,h_*)+O_{m,c_0}(R^{-3-\delta}).
       \quad}                                                     \tag{II}
$$
这里不对有号奇项逐图取模。对 $r$ 充分大而后固定，取 [probe.md (1)–(2)](probe.md#读数与结论) 的一个充分长固定前缀，再使 $m,c_0$ 容纳它。以 $D_*(R)$ 记该表上 (II) 右侧主项绝对值的最大值。则
$$
 c\mathcal S(r,R)-C_rR^{-3-\delta}\le D_*(R)
                \le C\mathcal S(r,R)+C_rR^{-3-\delta}.
$$
故若有第二层 $E_2\le3$，由 [induction.md](induction.md) 的固定尺度幂，$D_*(R)\asymp_r\mathcal S(r,R)$，恰三亦然。所缺的是这项无序几何协方差的上盖。均值允许读到整张删图。(I) 的严格幂没有直接转给它。

另一项直接针对题设补开实边后的形状。[hull.md (1)–(4)](hull.md#结论) 在参考带内两枚局部块的站集上只保留边界接点、可达空区及其邻接差。消去的条件熵与整张站集的熵均为 $\Theta(v_s)$，而全部非零传递奇异值精确保留。这个实开图与 (I) 的正整数图须区分。

### 直接限制每个低偶态

已知整个高度零平面，额外给出高度 $1,\ldots,h$ 中任意确定站集。若 $F$ 支于 $B(se_3,s/4)$，$1\le h\le s/100$，以 $\delta F$ 表两次条件预测之差，则
$$
                 \mathbb E|\delta F|^4\le C(h/s)^2\|F\|_2^4 .
                                                                    \tag{III}
$$
[diffusion.md (1)–(13)](diffusion.md#结论) 用不同时刻的两份条件方差和三个分隔壳证明 (III)。两次内切把这个格点界传到径向过程，得到任意有限谱和 $u_i$ 的乘积在生成元算子域内，以及具有二次可积正半定系数 $\Gamma_{ij}$ 的链式法则。

对任一非真空偶立方单位本征态 $A$，能量 $a\le3$，用 [anisotropy.md (4)](anisotropy.md#由平面实验定义球面型) 逐站揭示一层。取其首个平移后裔 $P_i A/\sqrt{2a}$，将揭示方差按位置送到球面并除以总质量。密度为 $1+\beta_A(3n_i^2-1)$，基准为均匀概率。再采用 [strict.md](strict.md#从全部面磁矩到重层上的统一余量) 明列的平面磁迹分隔前件，得到同一个 $\epsilon_*>0$ 使
$$
       \boxed{\qquad \frac{11-2a}{4(a+2)}+\epsilon_*
                       \le\beta_A\le 1-\epsilon_* .\qquad}         \tag{IV}
$$
包括同能量的任意实线性组合和磁对不可见方向。证明分为三步。

1. [anisotropy.md (5)–(7)](anisotropy.md#零次和一次矩) 用每个位置的正型向两个正交标量方向投影，得非严格界。[fibre.md](fibre.md) 控制全部后裔的交叉项，[harmonic-kernel.md](harmonic-kernel.md) 解出恰三饱和时的有号核。
2. [weighted.md](weighted.md) 和 [individual.md (4)–(9)](individual.md#单独移动一枚磁点) 用 (III) 得到任意点数中的单个加权法向导数。给定球面后分离磁迹仍正关联，两个位移 $s,t$ 的条件协方差均值至多 $Cst$。因此单独平滑一枚磁迹便可保留其它全部迹。没有假定磁迹在能量型域内。
3. [exclusion.md (8)–(10)](exclusion.md#无迹二阶项迫使-c0) 与 [indicial.md (3)–(7)](indicial.md#无需整数维数的唯一性) 在下界取等时推出四磁点配对公式，其无迹二阶项与热碰撞矛盾。[strict.md](strict.md#定理) 将此结果用于任意多个磁迹并处理两侧等号。不采用额外的平面分隔前件时，仍得到取等强迫全部球面磁矩不可见。[recovery.md](recovery.md) 对恰三的下界等号另给只用低阶矩和调和方程的消元证明。

(IV) 说明 $E_2\le3$ 会迫使整个第二层都满足 $\beta_A>1/4$，包括 $E_2=3$。目前没有得到相反方向的 $\beta_A\le1/4$，也未从上述严格余量排除这整个区间。下列各节保留原有论证和较早的估计范围。

## 固定近端的严格三次余项与一枚局部块的检出

**主问题仍未闭合。** 取[原题](#问题和进度)的最近邻临界自由态，$\mathcal S(r,R)$ 是题中两个自旋 $L^2$ 单位球上的扣热范数，$k$ 是两个参考平方的协方差。采用下列各篇注明的最近邻研究稿输入，尤其是磁场共形极限、格球面逼近、分离配对与长传递。以 $e,E_2$ 记去真空偶立方径向能量的头两项，按重数排列。由 [norm.md (1)–(2)](norm.md#结论)，原格统一严格幂、先取格距极限的严格幂和 $E_2>3$ 等价。下面的局部试验不要求磁对看见全部低态，也不假定任何数值谱。

### 把全部非空类型项严格压过三次

先在题设实开簇的标记律 $\nu$ 上只读类型 $d_i=\sigma_i\tau_i$。用 [current.md (1)](current.md#有限图上的精确表示) 的等价抽样，按参考磁窗平方取近、远两对根，第一份电流以四根为源，第二份无源，按双真空配分归一。只留正整数总流支撑中两枚不同分量各含一个近根和一个远根的事件。把根权也计入，所得测度质量为 $k$，再除以 $k$ 记为 $\mathbb P_\bullet$。给两枚源分量相反类型，固定其中任一种定向。其余每个分量独立赋公平类型。注意正整数分量与补开零流边以后的实簇有别。

固定 $m$、$0<c_0<1/4$。$f,h$ 分别是只读 $Q_m,Q_{c_0 R}^c$ 的任意类型偶函数，绝对值至多一，不要求立方对称。写 $a_f(S),a_h(S)$ 为对无源分量类型的 Walsh 系数，$S$ 是分量子集，$a_f^0=a_f(\varnothing)$。两端系数的乘积及单端空系数不依赖上述定向。固定 $r$ 且 $4r\le m$。存在模型常数 $\epsilon>0$ 使
$$
 \boxed{\quad
    k\operatorname{Cov}_\nu(f,h)
       = k\operatorname{Cov}_\bullet(a_f^0,a_h^0)
                  +O_{m,c_0}(R^{-3-\epsilon}) .\quad}             \tag{A}
$$
这是 [odd-pair.md (1)–(6)](odd-pair.md#主结论)。对 $S\ne\varnothing$ 的配对和额外乘 $|S|$，或只留 $|S|=1$ 也有同一严格幂。**先对图积分再取模**，换成逐图绝对和已证的是三次。常数不对 $m\to\infty$ 一致。

证明的两个代价分别如下。

1. [articulation.md](articulation.md) 用三个远终端的唯一割点给光滑窗的三次上盖。[backbone.md](backbone.md) 给分离的近键加一单位流，再在输出的远根有源电流中抽奇边迹。新增桥必在迹上。一枚无源分量靠近此迹 $h$ 处的配分损失至少给出因子 $\exp(-c_m h)$，可吸收候选桥数。经 [cluster-kernel.md](cluster-kernel.md) 的首次命中正定核及 [fixed-vacuum.md](fixed-vacuum.md) 的局部换根，任意近根对、任意有界远端均有未归一的无源穿越数均值 $O_{m,c_0}(R^{-3})$。
2. 标出一枚无源分量，把两端关于它的半差放到删去该分量的图中。两半差均为类型奇函数。[puncture.md](puncture.md) 证明，除任意大幂的小质量外，删集在至少四分之三的试验中留有可通行的曲面。[reversal.md](reversal.md) 在这样的夹层将一侧两域整体反转，控制任意固定上限的奇端表。给定各护环模整体换域的记录，相邻方向乘积独立，其偏差相乘。这在实际删图质量上再赢一严格正幂。两枚以上无源分量的项已有额外的接线平方因子。

**原问题的精确剩余项。** 取 [probe.md (1)](probe.md#读数与结论) 的有限前缀 $U_i,V_j$，即分别在固定开壳中取光滑重叠窗，作余弦与立方平均再仿射缩放到 $[0,1]$。取足够长而后固定的前缀 $n$，再取充分大而后固定的 $r$，使 $m=C r$ 能容纳全部近窗及近根，$c_0$ 足够小。置
$$
       D_0(R)=k\max_{1\le i,j\le n}
               |\operatorname{Cov}_\bullet(a_{U_i}^0,a_{V_j}^0)|.
$$
由 (A) 和 [probe.md (2)](probe.md#读数与结论) 的双向比较，
$$
 c\mathcal S(r,R)-C_r R^{-3-\epsilon}
       \le D_0(R)\le C\mathcal S(r,R)+C_r R^{-3-\epsilon}.         \tag{B}
$$
这里常数可依赖固定窗表和几何。由 [induction.md (10)、(14)](induction.md#固定起始半径与阈值)，在同一个固定充分大的 $r$ 上 $\mathcal S(r,R)=R^{-E_2+o(1)}$。故若 $E_2\le3$，则 $D_0(R)\asymp\mathcal S(r,R)$，包含等号。反之 $E_2>3$ 时右端给出某个严格幂。因此只须逐项证明这个**有限空系数表**严格跨三，增益可因项而异。这里用的是有限张有界类型测试对原题整个自旋单位球的传递比较，没有把 $p<q$ 的矩估计取到端点。

空系数仍会读取未标记分量的**无号划分**。只给两枚完整源站集 $K$ 后把余图也平均，得到的是另一个量 $\mathbb E_\bullet[a_f^0\mid K]$。[vacuum.md (2)–(3)](vacuum.md#结论) 给出的这一步代价尚未严格跨三。因而 (A) 没有直接对无号几何给出所求上界。

### 无标记几何达到三次，严格余项外只剩一份删图自旋

在 (A) 中，远端进一步取 $h=\cos(\sum_y w_y d_y/(R^3 q_R))$ 及其固定有限线性组合，$q_R=G(0,\lfloor R\rfloor e_1)$，$w$ 支于 $Q_{C_0 R}\setminus Q_{c_0R}$，强度有任意固定上盖 $W$。仍容许近端任意模至多一的类型偶读数。给定 $K$ 后令 $D=\mathbb Z^3\setminus\bigcup K$，$\mu_D$ 为单份删图自由律，$f_K$ 表在两枚源上填入相反类型后，在 $D$ 上用 $d=\sigma\tau$ 计算 $f$。定义
$$
     \bar f_K(\sigma)=\int f_K(\sigma,\tau)\,d\mu_D(\tau),
                \qquad f_*=\mu_D(\bar f_K),
$$
远端同样。由 [remainder.md (1)、(3)、(11)](remainder.md#固定近端不限制远窗强度)，
$$
 \begin{aligned}
 k\mathbb E_\bullet|\operatorname{Cov}(a_f^0,a_h^0\mid K)|
                 &\le C_{m,c_0,C_0,W} R^{-3},\\
 k\operatorname{Cov}_\nu(f,h)
                 &=k\operatorname{Cov}_\bullet(f_*,h_*)
                  +2k\mathbb E_\bullet\operatorname{Cov}_{\mu_D}
                                           (\bar f_K,\bar h_K)
                     +O_{m,c_0,C_0,W}(R^{-3-\epsilon}).
 \end{aligned}                                                     \tag{C}
$$
第二项的绝对积分乘质量也至多 $C R^{-3}$。从偶单项协方差的两个不同正分量各切一条磁腿，远端有序站表作二次求和，所得删图二点平方和正适用三个终端的割集界。两份独立副本给出一个线性项和一个平方项，平方项多得 $q_R$。奇次有号项再用 (A) 的证明。故若 $E_2<3$，只取 (C) 右侧第一项的有限窗表，最大绝对值就与 $\mathcal S(r,R)$ 可比。恰为三时该删图协方差目前不能舍去。

### 换用纯站集读数，仍覆盖等于三

在原参考根权下，给定 $K$，两枚源分量内的带根连通电流和余图双真空彼此独立。把近端读数换成一枚源分量内部的正边事件，再**给定站集求均值**，只需逐枚计算有限连通配分比。另一端用 $H_j=(V_j)_*$。由于此时近端完全不读取余图，与远窗的联合矩也精确保持。取 [footprint.md (1)–(2)](footprint.md#试验与结论) 的有限张这样的 $F_J(K)$，仍在原 $\mathbb P_\bullet$ 上、不再条件化，则
$$
 \boxed{\quad E_2\le3\quad\Longrightarrow\quad
     k\max_{J,j}|\operatorname{Cov}_\bullet(F_J,H_j)|
                                     \asymp_{m,n,r}\mathcal S(r,R).
                   \quad}                                         \tag{D}
$$
上盖无条件成立。故原题等价于这个表逐项严格跨三，增益可逐项不同。证明在固定小盒用下一节的边界基，移到 $A$ 后用立方平均平移差消去严格高于三的误差。[one-source.md](one-source.md) 另证，若近根改成原点和均匀抽取的一枚外邻站，忘去所抽位置，近端只用过原点的**一枚**完整站集也有无条件双向比较。以上使用正整数总流的完整分量。其连通配分比及远窗删图均值可能读到远离各自端点的站，(D) 并不声称两端局部足迹的协方差有同样比较。

### 只看一枚块的外邻站集

另有一条不必先估计空系数的路线。固定大盒 $D=Q_m$，$S$ 为其外邻站集。两端装置相距偶数 $N$，第二端是第一端的镜像，每端各自模去立方群。

* 对题设实开图，在 $D\cup S$ 各端独立均匀抽一对不同站，条件于两对命中相同的两枚异域全簇。用整个装置的诱导图。两枚标记局部块中若有一枚含整个 $D$，只留这枚块在 $S$ 上的站集，否则记失败。不保留根或另一块。令 $b_N$ 为命中概率的两倍，$U,V$ 为输出。由 [majority.md (1)–(3)](majority.md#两种只读外邻层的试验)，
  $$
       D_m(N)=b_N\max_z\operatorname{Cov}(\mathbf1_{U=z},\mathbf1_{V=z})
          \asymp_m \mathcal S(m,N)^2,\qquad
       \lim_{N\to\infty}\frac{D_m(2N)}{D_m(N)}=2^{-2E_2}.
  $$
  只取成功输出即可。甚至可以改看原点的局部块，不问是否属于标记簇。给定占满一个增集 $T$ 后，对抹掉的根求和产生严格正的一次增站系数，从满集向下递推就能恢复全部外向预测。可用原 $\nu$ 在两端抽站再条件化实现，条件事件可能极小。
* 对正整数图，[support.md](support.md) 用两棵无公共边的生成树插值。[fringe.md (3)–(5)](fringe.md#一根即可逐阶恢复所有边界矩) 进一步只用一条固定外邻锚键，在所有碰 $D$ 的边上取盒内根的分量，若占满 $D$ 就读外邻站集 $J$。未选的外邻边全为零，故外部使用同一个删盒自由律。$|J|$ 奇时恢复含外锚的偶矩，$|J|$ 偶时恢复不含外锚的偶矩。各步主系数由铁磁正性严格非零，得到整个居中偶边界空间的一组基。盒内甚至可只用一棵预定树。两端均固定时协方差表乘质量与 $\mathcal S(m,N)^2$ 可比。远端换成 [support.md (1)](support.md) 的两枚完整源站集上的有界窗时与 $\mathcal S(m,R)$ 可比，后者远端可依赖整张删图。

两端固定时严格门槛为六次，实图倍增比门槛为 $1/64$。目前没有把这些无号事件压到严格门槛以内。

### 不作条件化的形状及其它定量结果

* 在 [bounded.md](bounded.md#定理) 的原参考带抽样中保留两块无序站集，记有界协方差范数为 $D_{\rm occ}$、变差为 $V_{\rm occ}$。设 $h$ 为同域两枚、异域一枚的实贯穿概率相对异域双臂概率的最优上界幂。[permutation.md](permutation.md)、[parity-bias.md](parity-bias.md)、[handedness.md](handedness.md) 通过交换同域两条分离穿越的终点，证明在 $E_2-e<\min(h,2\Delta)+\epsilon_*$ 时，$kD_{\rm occ}\asymp kV_{\rm occ}\asymp\mathcal S$，$\epsilon_*>0$。允许整层重数，尚不知范围是否覆盖三。对正整数源站集，[distant-deletion.md](distant-deletion.md) 与 [interval-cover.md](interval-cover.md) 将局部变差上盖乘 $k$ 的余项幂提高至任意小于 $\min(3+\theta,e+2\Delta+\delta)$ 的值，$\theta,\delta>0$ 见该文。
* [screen.md](screen.md) 证明已知平面再任意给出薄层内的确定站集后仍有条件信息三次界。[panel.md](panel.md) 控制逐站揭示次序对局部方差和的影响。[density.md](density.md) 证明若 $E_2\le3$，下节单层方差按该文归一后的空间测度弱收敛到 $4E_2\,d^2z/[\pi(1+|z|^2)^3]$。尚缺总质量严格大于六的估计。
* [levels.md](levels.md)、[pressure.md](pressure.md) 给出 $E_j\sim 2(\log j)^{3/2}/(3\sqrt{3A})$，其中 $A$ 是单位间距平行薄层二阶 Rényi 互信息面积密度的 $16\pi$ 倍。[determinant.md](determinant.md) 用同一固定倍率的行列式平方给出 $E_2$ 的严格双侧区间。其快速收缩指格距极限以后的阶数截断，尚缺有限格距误差。
* [bond-sign.md](bond-sign.md)、[wiring-sign.md](wiring-sign.md)、[sealed.md](sealed.md)、[wire-loop.md](wire-loop.md) 和 [port.md](port.md) 把低层有号响应转成局部改键试验。最后一篇只需硬接线后仍可独立赋值的两条未改键，测其与远端的三阶累积。控制一个符号再加原单键响应就能控制指定路径上的全部偶读数。没有证明该单侧量严格跨三。

## 第二能量的非负方差公式与实簇的形状估计

**仍未证明 $E_2>3$。** 以下为部分结果。采用[原题和记号](#问题和进度)及各分篇指明的最近邻研究稿输入，包括共形极限、分离球面逼近、离散谱、有限截止局部商和热层结论。所有对谱的比较都计入重数，未使用数值谱假设。写 $x=r/R$，$\mathcal S$ 为原题全部允许自旋测试的扣热范数，$e=E_1$ 为偶立方非真空首能量，$E_2$ 为第二能量。已有 $1<2\Delta<e<E_2\le e+2<4$。由 [norm.md (1)–(2)](norm.md#结论)，两种尺度顺序的严格幂都等价于 $E_2>3$。

### 有限格盒中逐站揭示的精确阈值

在自由盒 $Q_{n^2}$ 中，只用一条固定路径的前 $\lfloor\log(2+n)\rfloor$ 条边。路径把两条负半格线 $(-u,0,0),(-u,2,1)$ 在 $u=1$ 处以三条边连起，沿两线交替编号，见 [cycle.md (1)](cycle.md#只用三个配分比的判据)。取全部边子集的键乘积，乘以 $\prod_{i\in I}2^{-i/2}$ 再各自作立方平均，含常数，组成向量 $F$。先给出欧氏半径 $2n$ 以外的自旋，再以任意次序逐站揭示至半径 $n$。每步记条件预测向量为 $X_i$，$M_i=\mathbb E X_i X_i^{\mathsf T}$。以 $p_l$ 表特征值的 $l$ 次基本对称式，置
$$
       W_i=\int_0^1\nabla\log(p_3/p_2)((1-t)M_{i-1}+tM_i)\,dt .
$$
则 $W_i$ 半正定，且 [finite-box.md (1)–(3)](finite-box.md#结论) 给出
$$
  \boxed{\quad
      \mathcal J_2(n,n)=\sum_i\mathbb E
                  \|W_i^{1/2}(X_i-X_{i-1})\|^2
                        \ \longrightarrow\ 2E_2\log 2 .
          \quad}                                                   \tag{I}
$$
可换任意固定的远边界图样，甚至逐尺度改变。在 $Q_{\lfloor Ln\rfloor}$ 中边界引入的误差至多 $C g_{\lfloor Ln\rfloor}/g_n$ 加与边界无关的 $o(1)$。无限格只取一张平面时，[loss.md (1)–(3)](loss.md#一个无符号抵消的局部判据) 的逐站条件方差和满足 $\lim_s s\mathcal E_2(s)=2E_2$。两式的矩阵权都可由非负多项式比和正交投影计算。

证明中有三个独立步骤。

1. [sheet.md](sheet.md)、[mirror.md](mirror.md)、[rail.md](rail.md) 从一张站面减到两条格线。时间间隔逐一作解析延拓，再在横截面用三条边的奇偶性分开两个方向，由整数共轭生成所有局部矩阵。[absolute.md (1)](absolute.md#定理) 保留最后一个绝对时刻，将结论推广至**任意有限截止的全偶商**。任意稀疏间隔限制下仍可用 [pulse.md](pulse.md) 的单个有理差分窗的多时刻乘积。这一步不要求磁对看见全部低态。
2. 路径上任意偶数站的乘积都是键子集的乘积。将上述列投到镜面，以 $Z_l$ 表 [cycle.md (1)](cycle.md) 的 $l$ 副本正四自旋耦合配分比，置
   $$
        D_N=\frac{Z_1^3-3Z_1Z_2+2Z_3}{3(Z_1^2-Z_2)}.
   $$
   则对充分大固定 $s$ 有 $D_N\asymp_s\mathcal S(s,N)^2$，且 $D_{2N}/D_N\to2^{-2E_2}$。用各阶外幂的迹可逐一得到全部偶立方能量，允许同层最小伸长与最大伸长之比趋零。表长可任意慢地增大，未把一个未知大小的固定满秩表作为判据的参数。
3. 用特征值的基本对称式之比消去真空和热层。其对数梯度半正定。平面传递的相邻 Gram 矩阵差按半正定序递减，故能从固定倍率极限夹出单层方差的极限。有限球环则沿每次揭示的两张 Gram 矩阵之间积分，得到 (I)。远壁只改变积分所用的壁边际，密度比对整张矩阵给出相对控制。

故原题等价于 $\limsup_n\mathcal J_2(n,n)>6\log 2$，也等价于上述三个配分比组成的倍增比极限小于 $1/64$。**两条严格不等式都未证出**，恰三时均为等号。[dipole.md](dipole.md)、[harmonic.md](harmonic.md)、[filter.md](filter.md) 另给出 $E_2-e\ge c_\alpha\kappa_{\rm obs}^\alpha$，任意 $\alpha>2$。$\kappa_{\rm obs}$ 由短带磁对及重叠观测定义，常数依赖 $\alpha$ 和文中固定数据，尚不能把该下界推到 $3-e$ 以上。

### 忘掉次序后的形状

从题设 $\nu$ 在每端各从两枚标记簇足迹中独立均匀抽一站，只保留所抽两站在本带诱导开图中的两枚块的无序站集，再各自模去立方群。记两端记录为 $U,V$，律为 $\pi$，不再倾斜。记 $D_{\rm occ}$ 为两端绝对值至多一的函数的协方差绝对值上确界，$V_{\rm occ}$ 为联合律与边际积之差的变差总质量。

* **能严格跨三的非退化测试。** [relay.md](relay.md)、[scatter.md (1)–(5)](scatter.md#定理) 在命中表上自适应选取两处宏观分离的接触，分别作局部 Gibbs 中心化，再由两块站集作内部重抽。存在 $|F(V)|\le1$、$\pi|F|\ge c>0$ 的这类读数。对这一篇给定的整个测试类和任意可积 $G(U)$，
  $$
     k|\pi(GF)|+\frac{k^2}{\mathcal S}|\operatorname{Cov}_\pi(G,F)|
       \le C\pi|G|\,x^{3+2\kappa}r^{-(3+2\kappa-\gamma_*)},
     \qquad \kappa>0,\quad\gamma_*<2 .                            \tag{II}
  $$
  其中 $P(u,v)\gtrsim(u/v)^{\gamma_*}$。因此 $k|\operatorname{Cov}_\pi(G,F)|$ 也有严格幂。单处的消去在取绝对值之前由公平赋号完成。
* **密集局部图样。** [decoration.md](decoration.md) 在一张稀疏候选表中保留全部接触位置及两块之间的对应关系，独立替换局部足迹。扣去低于 $m$ 阶的联合项后，余项对内端的有号估计为 $C_m R^{-m\theta}$，$\theta>0$ 与 $m$ 无关。[empirical.md (1)–(2)](empirical.md#结论) 允许外带深处全部最近邻键，读半径 $R^\tau$、$0<\tau<1/3$ 的局部足迹。按各自的扎根两无限簇律中心化的任意单位有界函数，命中和除以 $R^3P(1,R)$ 后，在给定任意正概率 $U$ 原子时的每个固定 $L^q$ 范数都至多 $C_q R^{-\eta}$。半径缩至小常数倍 $(\log R)^{1/3}$ 可同时控制经验分布变差。仍然保留了命中表本身及低阶联合作用。
* **短站对权。** [exchange.md](exchange.md)、[cage.md](cage.md) 在给定分量大小及对端记录后，以保大小的局部交换下界整张系数表的条件方差。[attenuation.md (1)–(3)](attenuation.md) 证明，对固定格距上限的短站对表，只要求各位移合并后在截止 $b=(3+e)/2$ 的商上为零。以内端占据读数标准差及外端一次范数为单位，先取格距极限，$k$ 倍协方差为 $O(L^{-e-2})$。若 $E_2\le b$，这个消去条件可能多于一条。

### 无权检出范围和正整数源

[reach.md](reach.md)、[orthogonal.md](orthogonal.md)、[scale.md](scale.md)、[modes.md](modes.md) 给出逐方向保留慢变因子的平方和界和第二层的所有奇异值比较。[root-block.md](root-block.md)、[bounded.md (1)](bounded.md#定理) 进一步将下文 (B) 的无损范围扩展到
$$
 \boxed{\quad E_2<a_*=\min\{e+2\Delta,\ b+\kappa_{21},\ 3\}
       \quad\Longrightarrow\quad
     k D_{\rm occ}\asymp k V_{\rm occ}\asymp\mathcal S .\quad}     \tag{III}
$$
$\kappa_{21}>0$ 是混合三贯穿增益，$a_*>b$，包括 $E_2=b$。在此范围内有限张有界测试表能同时检出第二层所有重数。常数允许依赖所用严格间隙。没有由 (III) 断言 $E_2$ 落在此范围。

区分补边后的实块和补边前的正整数总流源分量。[vacuum.md](vacuum.md)、[subinterval.md](subinterval.md)、[local-source.md](local-source.md) 利用删去两枚源后的接线二点增益，积分无源分量的几何和类型。[current-mixing.md](current-mixing.md)、[parity-guard.md](parity-guard.md)、[weighted-source.md](weighted-source.md) 证明，对于**正整数源站集**在两端固定倍区域的限制，$E_2<e+q_0$ 时可用有界读数检出 $\mathcal S/k$，$q_0>2\Delta$ 见最后一篇，未证 $e+q_0>3$。

[excursion.md (1)](excursion.md#结果) 证明，$8r\le s<t\le R/10$ 时，$Q_s$ 中有站沿正整数路到 $Q_t$ 壁却在 $Q_t$ 的两实根块外的概率为 $O_q((s/t)^q)$，可取 $q>2\Delta$。在三贯穿环中先撤掉外侧续接要求，利用同向条件正关联把局部不接改为全图不接，再移动远根使额外的正流成为无源分量。若同域的两个贯穿分量都从内部接回根，外侧仍会选择哪一枚带奇流，故这一估计没有消除 (III) 的限制。

下文保留全支撑反演与较早的估计。原题仍需对**未作局部中心化**的无序形状传递给出足够强的上盖，或证明 (I) 的严格下界。局部消去、有限表的张成和谱值的精确表示各自都未排除第二个能量不超过三的态。

## 全支撑反演与无权形状变差

**谱隙仍未闭合。** 写 $x=r/R$，$S(f,h)$ 为[原题](#问题和进度)扣掉秩一项的协方差，$\mathcal S$ 为其二次单位球范数。$e,E_2$ 是去真空、翻号偶且立方不变扇区按重数的头两枚能量。沿用各篇列出的最近邻研究稿输入，包括 $1<2\Delta<e<E_2\le e+2<4$。不使用数值谱假设。以下比较均在充分大的 $r,R/r$ 上，常数只依赖所引模型输入、固定几何及各篇注明的测试参数。

从题设 $\nu$ 的两枚标记簇在本端参考带的足迹中各均匀抽一站，取这两站在**本带诱导开图**中的两枚局部块，记录两块的无序站集，模去本端立方群。两端各自独立操作，得 $U,V$，联合律记为 $\pi$。不保留抽样站、簇号、类型、边或其它块。局部块可能小于全图簇在带内的足迹。

### 所有偶测试的统一恢复

[mesh.md (1)–(2)](mesh.md#结果) 给出只按两端各自原律标定的线性映射 $f\mapsto A_f(U), h\mapsto B_h(V)$。它们覆盖题设**整个** $Q_r$ 和 $Q_R^c$ 上任意一次可积的翻号偶、立方不变测试。有
$$
 \begin{aligned}
   &\pi_U|A_f|\le C\|f\|_1,\qquad \pi_V|B_h|\le C\|h\|_1,\\
   &|S(f,h)-k\operatorname{Cov}_\pi(A_f,B_h)|
                       \le C k\mathcal S\,\|f\|_1\|h\|_1 .
 \end{aligned}
$$
更进一步，[inverse.md (1)、(10)](inverse.md#结论) 给出只用 $k$、单端标定和 $\pi$ 的二次多项式 $\mathcal B_2$，满足
$$
 \boxed{\qquad
   |S(f,h)-\mathcal B_2(f,h)|
          \le C_\epsilon (k^3+x^{4-\epsilon})\|f\|_1\|h\|_1 .
       \qquad}                                                     \tag{A}
$$
因 $e>1$，(A) 的误差严格跨三。反演迭代到极限只剩 $C_\epsilon x^{4-\epsilon}$。若保留两端站集的实际坐标，迭代则**精确**，不需要共形谱或立方对称。反演的稳定常数在[指定两端权的变差](inverse.md#小解唯一且无表长损失)下为 $O(k\|f\|_1\|h\|_1)$。权的边际期望及乘积期望一致有界，权本身允许放大稀有形状。

证明按以下顺序进行。

1. [repair.md](repair.md) 在小八面体的壁上只对少数例外站做容斥，再向下一层传递失败的质量。[mesh.md](mesh.md) 把八面体按网格拼成分隔整个题设支撑的一张壁，直接证明例外站数有任意固定阶指数矩。[shell.md](shell.md) 另给外端的平面构造，把单色游程逐行移到交替条纹。
2. 一路从单站长到删孔后的连通站集，再从全常号走到指定两色图样。每条路径只有最后一步反向。每一步对应一个正的无序站集读数，全部步长的期望和有一致上盖。单份投影望远镜相消，留下所需图样。对任意图样，最近邻分隔只需恢复壁上的自旋。
3. 两路径顶点的联合概率比表 $Q$ 的每个相邻二阶行列式恰是带符号的 $k$ 倍增量联合矩。把行列式表记作 $T$，把 $Q$ 的混合差分表记作 $z$，则 $T=z+N(z,z)$，且 $\|N(z,w)\|_{\ell^1}\le2\|z\|_{\ell^1}\|w\|_{\ell^1}$。由 $\|T\|_{\ell^1}\le Ck$，取 $T-N(T,T)$ 只有 $O(k^3)$ 总误差。独立立方平均时，非不变部分的一阶项全消，二阶项为 $O_\epsilon(x^{4-\epsilon})$。推导见 [inverse.md (5)–(13)](inverse.md#两条路径上的方程)。

因此仍须控制的是 $\mathcal B_2$ 自身。一个等价的严格幂问题是 [inverse.md (14)](inverse.md#剩下哪一项) 的增站协方差绝对和。该和在 $E_2\le3$ 时与 $\mathcal S$ 同阶。这里已经覆盖磁对不可见的方向、同能量重数和三次等号，尚未排除它们。

### 不倾斜的两个有界测试

令 $D_{\rm occ}=\sup_{|F|,|G|\le1}|\operatorname{Cov}_\pi(F(U),G(V))|$，$V_{\rm occ}=\|\pi-\pi_U\otimes\pi_V\|_{\rm var}$，变差取总质量。令 $b=(3+e)/2$。由 [forest-moment.md (3)](forest-moment.md#高阶界) 和 [capacity.md (1)](capacity.md#结论)，
$$
 \begin{aligned}
    c_\epsilon\mathcal S\,(rR)^{-(E_2-b)_+-\epsilon}
             &\le kD_{\rm occ}\le kV_{\rm occ}\le C\mathcal S ,\\
    E_2<b\quad &\Longrightarrow\quad
                  kD_{\rm occ}\asymp kV_{\rm occ}\asymp\mathcal S .
 \end{aligned}                                                     \tag{B}
$$
[ordinary.md](ordinary.md) 先在许多位置放同一张固定格盒表，用大块中的内部连通条件律重抽小块。[forest.md](forest.md) 向各层盒壁预测，在每层乘异域双贯穿的指标。两个不同盒的带号误差能同时留下时，各自都须成为对方穿越的枢轴，且另一域也须贯穿。于是 [chosen.md (1)](chosen.md#结论及前件) 的混合三臂严格增益足以求和。该增益也可用 [tunnel.md](tunnel.md) 的纯格证明。同时禁用任意数目的只出现一次的盒给出所有固定阶矩。再用局部函数商在每个中间半径控制同一组低能代表，得 (B) 第二行。第一行中的 $rR$ 损失在 $E_2\ge b$ 时仍会妨碍先取格距极限。

### 严格幂和剩余信号

* [jet.md](jet.md)、[curvature.md](curvature.md) 证明，内端取任意阶 $j\ge1$ 平移差的立方平均线性组合，原格扣热范数恰为 $\asymp_j k x^{2\lceil j/2\rceil}$。在文中固定锚实验中，给定平移回去的形状后，位置与外端的条件变差为 $\asymp x^2$，条件互信息为 $\asymp x^4$。[profile.md](profile.md) 在允许类型资料、扣掉两条热列后，由二次位置变分读出 $\asymp x^2\mathcal S/k$。
* [growth.md](growth.md) 对任意大小的连通模板，若增站前后两对形状分别全等，允许两次用不同刚体变换，则两正权之差与任意外端正无号测试的协方差，乘 $k$ 后至多为 $C k x^2$ 乘两端一次代价。此处的幂严格跨三。
* [triangle.md](triangle.md)、[face.md](face.md) 先用一位类型乘积，再去掉该位。在固定镜射两盒中，仅由三步、四步增站回路构成的正对角配对和，距离倍增比趋于 $2^{-2E_2}$，临界值为 $1/64$。[nested.md](nested.md)、[repair.md](repair.md#精确消去单真空项) 在原参考带上也能消去整条单份传递。对端只读抽站对时配对严格为零，两端都读校正形状差时，无须乘 $k$ 的最大协方差仍为 $\asymp\mathcal S$。
* [refill.md](refill.md)、[collar.md](collar.md)、[deletion.md (1)](deletion.md#结论) 对固定光滑重叠窗的有界偶读数，给出带源双电流表示中非空无源分量 Walsh 配对的绝对和上界 $C k(g_R/g_r)^2 x^\delta$，$\delta>0$。用补键路径上的双臂积分、源分量的多层稀疏性及三对源互离估计。额外幂严格为正，尚未证明总幂大于三，也未控制空项的几何协方差。

### 稀疏检验和反号

[filament.md](filament.md)、[budget.md](budget.md) 给出稀疏线段的双向磁响应以及自适应观察的预算界。一次、二次归一达到整层信号时的站数尺度分别为 $1/g_s$ 和 $1/g_s^2$。[diamond.md](diamond.md)、[corridor.md](corridor.md) 用两色细管把检出整个第二层所需的连通要求降到 $O(s)$ 站。[cone.md](cone.md) 证明任一能量至多三的非热首见核在热二次型零面上必反号。[pin.md](pin.md) 把它落实为稀疏钉值。若 $E_2\le3$，可取内端至多一枚软钉精确调零，外端只用全正钉值，联合概率比相对一的正、负偏差都达到 $\mathcal S$ 量级。现缺对负偏差的严格小阶下盖。

下文保留较早的归约和基础估计。关于无权变差的下盖和全支撑反演，以 (A)–(B) 为准。

## 两枚无序站集传递的信号

**仍未证明 $E_2>3$。** 本节给出只读两枚标记簇的结果、能严格跨三的测试及未完成的推论。记 $E_2$ 为题中去真空偶立方扇区按重数的第二能量，$e$ 为第一能量，$x=r/R$，$\mathcal S(r,R)$ 为[原题](#问题和进度)扣参考项后的整个 $L^2$ 单位球上确界。使用[所列格点输入](#标记与使用的输入)及各分篇列出的最近邻共形极限、球面逼近、离散谱与热层输入。所有结论为研究稿推导，未作形式核验。不使用数值谱假设。以下均以充分大的尺度与倍率为限。

### 原参考带上的一致比较

从 $\nu$ 的每枚标记簇在 $A$ 和 $B$ 内的足迹分别均匀独立抽一站。在 $A$ 的**整个诱导开图**中取含两站的两枚块，只记两块的站集组成的无序对 $U$。忘掉站对、类型、所有边和其它块，模去本端立方群。外端 $V$ 同样处理。以 $\pi$ 表联合律，令
$$
     \psi_{\rm occ}=
       \max_{\pi_U(u)\pi_V(v)>0}
          \left|\frac{\pi(u,v)}{\pi_U(u)\pi_V(v)}-1\right|.
$$
[occupancy.md (1)–(2)](occupancy.md#结论) 证明
$$
 \boxed{\qquad k\psi_{\rm occ}\ \asymp\
               \mathcal S(r,R)\ \asymp\
        k\,\|\rho-\rho_U\otimes\rho_V\|_{\rm var} .\qquad}
$$
其中 $\rho$ 是以[两端各一个指定权 (9)](occupancy.md#固定权与任意有界内插入) 乘积倾斜的 $\pi$，变差取总质量。权及其乘积均值一致有界，权的最大值不作统一限制。比较常数仅依赖最近邻输入和固定几何。这里未得未加权 $\pi$ 的一次变差下盖，亦未把局部块换成全图簇与带的交集。

证明的四步如下。

1. [full.md (2)](full.md#定根双臂延长) 在任意给定起点区域的无号记录下，将两根走出固定倍率的概率与命中更远两枚磁窗的归一化质量作双向比较。向回选层，用搜索首次遇管前的角元数倒数作权，再用正电流避开对方的管。[uniform.md](uniform.md) 将此下盖用于双份正锥，使任意稀有条件下的概率比都有统一上盖。对[两无限簇律的整盒与整个外部](full.md#结论) 也有 $k\psi\asymp\mathcal S$。[barrier.md](barrier.md) 则允许另给非分隔区域的任意正权再比较。
2. [octahedron.md](octahedron.md) 在两个参考带内各取一枚八面体。在边长量级 $n$ 的八面体内，用两种颜色的水平板与两根竖柱，使其壁上的自旋图样能由两枚连通站集延拓。修改预先选定的 $O_a(\log n)$ 个壁站后，失败概率至多 $C_a n^{-a}$，$a>0$ 任取。对远端单位球的误差为 $O_a(n^{-a}+g_n\log n)$。
3. 给定局部块的站集，内部边为独立 Bernoulli 边条件于连通。对两枚站集使用[内部连通概率](unrooted.md#盒内有序锚的内部随机性)，可同时消去内边与抽站位置。要求两颜色区域各自内部连通，乘站对差 $W$ 后恰好给出单份全正壁图样与所需壁图样的外积。用原壁概率混合，得到有界局部磁读数的预测，误差在两端各自的固定缓冲内趋零。
4. 在热态与整个第二层的外积空间使用[相对传递估计](transfer.md)。先保证两端低层的有限列仍满秩，再取第二奇异值，避免把端点误差乘第一奇异值。两份都去真空的额外传递至多 $C k\mathcal S+C_\epsilon x^{4-\epsilon}=o(\mathcal S)$。这也处理了磁对不可见态。若保留实际坐标，[annulus.md (7)–(8)](annulus.md#两张薄壁与所有自旋读数) 在任意固定格距还可由联合律与单端标定**精确反解**全部偶配对，直接容斥的代价可随壁面积指数增长。

### 严格跨三的部分

* [relative.md (3)](relative.md#形状差与估计) 给出一类只读 $U$ 的形状差 $F=F_1-F_2$。两模板在增加指定站前、后各自立方全等，两次变换允许不同。对外端任意非负有界无号记录 $G$，允许读 $Q_{R/5}^c$ 的全部类型、边和本区诱导分划及外锚，有
  $$
       k\,|\operatorname{Cov}_\nu(F,G)|
               \le C_\epsilon x^{4-\epsilon}
                               \mathbb E_\nu F_1\,\mathbb E_\nu G ,
           \qquad \mathbb E_\nu F_1=\mathbb E_\nu F_2 .
  $$
  常数与模板大小、图样概率无关。关键是两份各自独立作立方平均后两列相同，余下两因子各付至少二的谱底。该稿末节给出忘锚后确实不同的模板。[contrast.md](contrast.md) 另处理固定盒与允许平移的图样。
* [reroot.md](reroot.md) 及 [pointwise.md (1)–(2)](pointwise.md#结果) 处理固定两锚、各自平均方向后的相对定位。近盒先随机平移 $Z$，记平移回去的两块及可选的全部无号记录为 $H$。令 $K_H$ 为平移先验限于同一对块的合法位置后归一化。给出 $H$ 和外端完整无号记录 $V$ 后，几乎处处有
  $$
        k\max_{K_H(z)>0}
            \left|\frac{\Pr(Z=z\mid H,V)}{K_H(z)}-1\right|
                    \le C_q x^q,\qquad 3<q<2+2\Delta .
  $$
  以 $m\ge1$ 次多项式逼近该比值，误差乘 $k$ 至多 $C_{m,\epsilon}x^{e+m+1-\epsilon}$。这些估计只消去同一形状内部的定位自由度。
* [current.md (5)–(9)](current.md#绝对配对和) 从[带源电流表示](../finite-thermal.md#分离根的目标选择)出发，给两枚源分量相反的类型。在有限组归一化重叠窗的有界偶 $C^2$ 读数上，共用至少两枚其余电流分量号的绝对 Walsh 配对和乘 $k$ 至多 $Ck(g_R/g_r)^4=O(x^{3+\eta})$。仍有无号几何协方差和删去一枚完整无源分量后的奇配对。

### 固定盒的精确阈值

[ratio.md (2)](ratio.md#无条件极限) 取两座固定且充分大的相同盒，中心距偶数 $N$。各自独立抽站对，先验立方不变且每条近邻键质量正。条件于站对命中同一对异域全簇。用 $b_N$ 表条件化前的命中率乘二，$V_N$ 表两个无序局部站集记录模本端立方群后的联合律与边际积之变差。则
$$
        \lim_{N\to\infty}\frac{b_{2N}V_{2N}}{b_NV_N}
                             =2^{-2E_2}.
$$
两端都在固定盒中，故阈值为 $1/64$。[induction.md](induction.md) 用逐点扩充连通集和壁上容斥生成任意偶预测。[unrooted.md](unrooted.md) 去掉锚与全部内部开边。[multiplicity.md](multiplicity.md) 从主子式提取第二层重数，若保留两端坐标则可逐叶还原任意指定有限单份谱前缀，避开两份非真空能量和的混入。

[plane.md (1)、(4)](plane.md#固定盒与一层) 还给出一步格平面公式。对同一固定表的带号列，预测到距离 $n$ 的格平面 $\mathcal P_n$，投掉常数读数的带号列方向，记所得为 $y_{n,f}$。则
$$
        \lim_{n\to\infty} n\,
        \frac{\sum_f\mathbb E\operatorname{Var}(y_{n,f}\mid\mathcal P_{n+1})}
             {\sum_f\mathbb E[y_{n,f}^2]}=2E_2 .
$$
分子可逐站展开为非负和。当前缺口可具体取为证明这个极限严格大于六。等价地，需要固定盒的倍增比严格小于 $1/64$，或原参考带满足 $\liminf_{L\to\infty}L^3\liminf_r k\psi_{\rm occ}(r,\lfloor Lr\rfloor)=0$。只得有限常数上盖不能排除恰为三。

### 形状的局部质量和不可见层

* 在两无限簇律下，$N_R$ 计盒内两簇之间的接触键，$p(s)=P(1,s)$。[contact.md](contact.md)、[dense.md](dense.md)、[sparse.md](sparse.md) 证明
  $$
       \|N_R\|_n\asymp R^3p(R/n^{1/3})\quad(1\le n\le R^3),\qquad
       \sup_R\mathbb E[(R^3p(R)/N_R)^{1+\delta}]<\infty
  $$
  对某个 $\delta>0$。负矩用到下文的四贯穿严格幂、多道环带同时重抽和随机根顺序。[position.md](position.md) 推广到任意锚间距 $d$。均匀先验时重抽距离不超过 $t$ 的概率与 $M(t)/M(r)$ 同阶，$M(t)=t^3g_{t\wedge d}^2P(t\wedge d,t)$。
* [allarity.md](allarity.md) 以互异标签核代数及冻结积分引理排除所有首见点数的低能标量核有限分组表示。[isolate.md](isolate.md) 在任意小球用一组实磁窗乘积指定整个首见层投影并同时消去真子集上的有限多个读数。[window.md](window.md) 以单枚实窗的有界读数 $1-\exp[-t^2X(u-av)^2]$ 立方平均，逐格调一个正参数消去参考协方差，仍能检出三及以下的全部非热方向。
* [lattice-probe.md](lattice-probe.md) 给出有限样本逼近所需的幂次下界。[packet.md](packet.md) 和 [grouped.md](grouped.md) 在 $E_2\le3$ 时给出局部去热模板在各小尺度上的绝对和下界 $cL^{-E_2}\sum_{s=2}^J2^{(3-E_2)s}$。恰为三时仍有线性增长。尚未证明该和是 $o(J)$。首见核的分组限制也没有排除不可见态本身。

## 当前结论

**第二偶能量 $E_2>3$ 尚未证出。** 下文给出严格跨三的格点估计，并把剩余问题化为一张只有两枚无限簇的图上的精确相关不等式。各分篇为数学推导稿，按所引上游研究稿的具体输入使用。格点部分的假设见[标记与使用的输入](#标记与使用的输入)及各分篇，涉及谱的部分另用最近邻场的共形极限、球面逼近、离散谱及所列热层与应力输入。不使用第二偶能量的数值假设。

写 $x=r/R$，$g_s^2=G(0,\lfloor s\rfloor e_1)$，$e$ 是去真空偶扇区的最低热能量，$\mathcal S$ 是题中扣热后的整个偶立方 $L^2$ 单位球上确界。$P=P(r,R)\asymp k$ 是归一化异域双臂率。下列常数只依赖所引模型输入、固定几何及选定的严格内点指数。用到固定有限个窗时也可依赖这族窗。幂估计在充分大尺度和倍率上一致成立。

### 贯穿数和形状

以 $p_{ij}$ 表诱导环带中，分歧域至少 $i$ 枚且一致域至少 $j$ 枚不同分量贯穿的概率。$p_2$ 计单份 FK 或双份中指定一域的两枚贯穿。得到
$$
  \boxed{
    p_{22}\le Cx^{3+\kappa_{22}},\qquad
    \frac{p_{21}^2}{P}\le Cx^{3+2\kappa},\qquad
    \frac{p_2^2}{g_R/g_r}\le Cx^{3+2\kappa_2} }
$$
三个增益都严格为正。后两项是在写明的**平方量**上跨三。

* [route.md](route.md) 在一域插四个电流源，保留两对的分离接线，在夹层接合另一域。[wall.md](wall.md) 对小门递归排序，每个门的关键事件可用排在它之后的门重抽。由带权平方和得到第一式。该稿 (4) 中可先固定 $A$ 再取小 $\lambda$。[同时接合 (8)](../orientation.md#四端与四枚磁标) 的四层半径 $3s,5s,7s,9s$ 及粗缓冲均可先放好，[受限接合 (9)](../finite-thermal.md#受限移动与接合) 的放大倍数固定。其后依 $\lambda$ 缩细管、目标和相应缓冲，代价及起始尺度可依赖 $\lambda$，无需增大 $A$。
* [chosen.md](chosen.md)、[single.md](single.md) 对平行门的负交叉分距离求和。[tunnel.md](tunnel.md) 给出两篇的纯格接出证明，在删去源分量的余图上使另一枚完整实簇避开移动区。这条路线证明后两条臂界不用谱输入。[single.md](single.md) 另用共形输入给出 $2\Delta<e<(3+\Delta)/2$。
* 令 $\theta=\min(\kappa_{22},\zeta)$，$\zeta$ 来自[同域三分量 (31)](../finite-rank.md#严格超过三)。至少四枚贯穿的全部情形都有 $Cx^{3+\theta}$ 上盖。[color.md](color.md) 因此把共同使用至少四枚簇号的 Walsh 绝对配对和压到 $C x^{3+\theta}\|f\|_1\|h\|_1$。[maximum.md](maximum.md) 证明两端在全部中间分划及抽站选择上取最大后仍有同阶混合矩，尤其允许 $p=q=2$。

在原无序标记概率 $\nu$ 下，从两枚簇在各端参考带内各抽一站。每端逐次扩大判定连通的区域，在碰本端且接到当前壁的分量首次不超过三时停止。[stop.md](stop.md) 给出精确规则和未停时的约定。此后至多有一次二元合并，按两种可能来源抽站，恰能重得全图的归一化 Walsh 系数。令 $T_3$ 为两个停止记录的联合律与边际积之差的变差质量乘 $k$。可只保留参考带内完整限制划分及无序标记，两个端点各自作独立均匀立方变换。对 $0<\eta<\theta$ 有
$$
       c\mathcal S-C_\eta x^{3+\eta}\le T_3
                         \le C_\eta(\mathcal S+x^{3+\eta}).
$$
[local.md](local.md) 处理固定截断，[variation.md](variation.md) 处理全图判连的划分，后者确定了使归一化平方变差跨三所需扣除的最小秩。平方变差不能直接换成一次变差。

[merger.md](merger.md)、[conditional.md](conditional.md) 给出一个严格跨三的条件结果。内端只保留经公平排序和独立立方变换的站对 $X=(i,j)$，给定 $Z=j-i$。外端 $V$ 可读整个停止历史，包括类型和未标记块。则
$$
 k\,\mathbb E_Z\|
      \mathcal L_\nu(X,V\mid Z)-
      \mathcal L_\nu(X\mid Z)\otimes\mathcal L_\nu(V\mid Z)
      \|_{\rm var}
     \le C_q x^q,\qquad 3<q<\min(e+2,3+\theta).
$$
用的是真实条件律。若外端固定截断，双极限下最优阶为 $L^{-e-2}$。

### 给定站对以后还剩什么

[anchor.md](anchor.md) 证明，即使各端分别固定抽样站对的任意立方轨道，再各取一个与参考带分离的固定小球，只读小球及其立方像中站点的同域关系，两个记录的条件联合律与条件边际积的变差乘 $k$ 仍与 $\mathcal S$ 同阶。常数甚至与轨道的概率无关。故站对的剩余位置与站对周围的类型记录必须区分。此结论读了类型，不能把它说成仅对两枚标记簇占据集的下界。

还有一条不用参考带的路线。条件于原点一条短键和远处一条短键的端点分别落入同一对异域实簇，不指定配对。将远键移到无穷远。

1. [infinite.md](infinite.md) 在每个整盒上证明条件律按变差收敛，距离 $N$ 的远键给半径 $s$ 盒的误差至多 $C(s/N)^\omega$。几乎必然恰有两枚无限实簇，各自只有一个端。
2. [radial.md](radial.md) 对近键方向平均，得到与两个观察尺度无关的单一概率律 $\mu$。各端仅保留各自固定小球及立方像上的类型，分别忘掉类型整体符号并独立作立方变换。令 $T_{\rm ball}$ 为联合律与边际积的变差质量。则 $k T_{\rm ball}\asymp\mathcal S$，放宽到两端完整局部类型和开边记录仍然成立。
3. [reflection.md](reflection.md) 在这张图上把类型窗取标度极限。对任意固定小球内的立方平均重叠余弦的有限线性组合 $F$，取它和经球反演再伸缩 $b$ 倍的同一读数的协方差 $B_b(F,F)$。对任意 $b>1$，
   $$
     \sup_{B_1(F,F)>0}\frac{B_b(F,F)}{B_1(F,F)}
                               = b^{-(E_2-e)} .
   $$
   因而只剩证明该上确界严格小于 $b^{e-3}$，或该稿 (4) 的非负级数收敛。若 $E_2=3$，该级数通项趋向严格正常数。只证明每个固定有限维压缩有严格不等式还不够。

上述下盖用到 [transfer.md](transfer.md) 的相对奇异值估计、[null.md](null.md) 的两个独立复零方向及热态循环性、[probe.md](probe.md) 的满射与外幂。它们不需要假设任何低态能由一对磁点检出。关于 [bit.md](bit.md) 式 (8) 后的谱说明，应以 [probe.md (10)](probe.md#重数的剥离) 为准。前两个能量的识别成立。若没有另外排除 $e+E_2\le3$，不能将三及以下的整个双份反对称谱都认作真空与单份态的楔积，较高层须扣除两个非真空态的能量和。

关于不可见态，[slice.md](slice.md)、[signature.md](signature.md) 给出首见磁矩的切片秩及反射差正负指数限制。[moment.md](moment.md) 允许对磁窗施加任意有限组光滑线性约束。[partition.md](partition.md)、[many.md](many.md)、[eight.md](eight.md) 给出分组共振的必要条件，排除最低不可见层在首见点数四、六、八时的有限分组乘积表示。这些限制没有排除态本身。

### 仍缺的估计

原问题等价于 $\liminf_{L\to\infty}L^3\liminf_{r\to\infty} T_3(r,\lfloor Lr\rfloor)=0$，也等价于上述反演二次型的严格界。已经控制了额外贯穿、端点二次矩和站对给定位移后的部分。尚不能控制两域各只余一枚贯穿时的全部形状相关。以下保留原端点证明及早期归约，较新的指数及适用范围以上述各篇为准。

## 问题和进度

设 $\mathcal S(r,R)$ 为下节式 (2) 左侧在两端原自旋律 $L^2$ 单位球、翻号偶且立方不变条件下的上确界。问题是能否取 $\eta>0$ 使 $\mathcal S(r,R)\le C(r/R)^{3+\eta}$。记 $\Delta$ 为磁维数，$e,E_2$ 为径向空间去真空偶立方不变部分按重数排列的前两项。以下采用本研究单元列出的最近邻输入，各节注明具体出处。**尚未证明 $E_2>3$。**

最直接的归约在 [norm.md](norm.md) 和 [coin.md](coin.md)。对整个单位球，任意 $\epsilon>0$ 有
$$
 c_\epsilon(r/R)^{E_2+\epsilon}
 \le\mathcal S(r,R)\le C_\epsilon(r/R)^{E_2-\epsilon}.
$$
取 $R=\lfloor Lr\rfloor$ 先令 $r\to\infty$，上下极限均与 $L^{-E_2}$ 同阶。指数没有数值假设。原无序标记律上，每端各抽一个公平符号，采用一次固定的通用窗和本端独立赋色。[式 (3)](norm.md#结论) 将整个单位球的上确界与 $k(2\Pr(I=J)-1)$ 双向比较，允许加上 $O(L^{-3-\zeta})$。这个实验不用预先知道任何谱值。若 $E_2\le3$，比较量的首系数严格正，包含磁对看不见的态。剩下要证明的是，该概率偏差乘 $k$ 后沿某列倍率为 $o(L^{-3})$，极限次序见该式。

以下各项可以独立使用。

* 本文式 (1) 给出端点同阶矩及混合矩。式 (10) 另把问题化为一个只按簇对计数的事件混合估计。
* [arm.md](arm.md) 证明两域贯穿且其中一域另有一枚分量的原格上界 $\sqrt{(r/R)^3 P(r,R)}$ 乘常数。[mixing.md](mixing.md) 由分尺度截断得到两端**完整限制划分**连同无序标记的全变差幂衰减。可取任意 $0<\delta<\min(\omega,(3-e)/2)$，$\omega$ 是已知双副本秩一收缩的余幂。此处一般达不到所需的 $3-e$。
* [translation.md](translation.md) 对任意阶立方平均平移差证明原格一致的 $L^1$ 双线性界，指数可取任意 $3<q<2+2\Delta$。二次平移差提高到任意 $3<q<e+2$。[shape.md](shape.md) 证明后一个上确界最优。并在原标记律下从每枚簇每端抽一站，扣除内端的距离信息后，立方平均联合密度的相关部分变差范数恰为 $c_*L^{-2}+o(L^{-2})$，$c_*>0$。乘回 $k$ 严格跨三。
* [overlap.md](overlap.md) 在原标记律中使用类型场。一个二阶球谐的奇读数乘回 $k$ 后严格跨三，两个这种读数的同端乘积足以检出全部低态。[bit.md](bit.md) 则在每端增加一枚辅助自旋，读另一枚簇的二选一占据结果，得到一直到 $E_2>3$ 时也精确的指数。后者不依赖三分量余项。

各节的式号只在本节文件内使用。依赖的旧稿均位于上一级目录，可按 [主线基准](https://github.com/TheorySwampland/three-dimensional-ising-kac-model/tree/8b204c8cd8f4fd6c353e1dad9d0dfba9c0ac627a/research/critical-universality/work) 对照。

## 结论

在三维最近邻、单位正耦合、零外场、临界无限体积自由态中，取
$Q_s=[-s,s]^3\cap\mathbb Z^3$，$g_s^2=\langle\sigma_0\sigma_{\lfloor s\rfloor e_1}\rangle$，$v_s=s^3g_s$。用半径 $r,R$，其中 $r\ge r_*$，$R\ge L_*r$，常数只依赖下列格点输入与固定的几何比例。设
$$
 A=Q_{4r}\setminus Q_{2r},\qquad B=Q_{R/2}\setminus Q_{R/4},
 \qquad f_0=(\textstyle\sum_A\sigma_i/v_r)^2,\quad
 h_0=(\textstyle\sum_B\sigma_j/v_R)^2 .
$$
写 $K(f,h)=\operatorname{Cov}(f,h)$，$k=K(f_0,h_0)$。内外两端 $f,h$ 各只读 $Q_r,Q_R^c$。范数不带下标测度时一律用原单份自旋律。

**定理 1（原格，无损端点）。** 对下文的标记概率 $\nu$，任意 $1\le p,q<\infty$ 有
$$
 \begin{split}
 \|\Psi_f\|_{L^p(\nu)}&\le C_p\|f\|_p,\qquad
 \|\Psi_h\|_{L^q(\nu)}\le C_q\|h\|_q,\\
 \mathbb E_\nu\big[|\Psi_f|^p|\Psi_h|^q\big]
      &\le C_{p,q}\|f\|_p^p\|h\|_q^q .
 \end{split}                                                     \tag{1}
$$
特别地 $p=q=2$ 允许任意两端二次可积测试。常数还可依赖所示的矩阶。第一行另有只用局部臂界的证明。第二行处理两端**分别**作簇色平均后相乘的问题。两行都不要求翻号或空间对称，也不要求同域三分量的严格幂。

**定理 2（原格，充分条件）。** 若同域三分量界的指数为 $3+\zeta$，则对翻号偶且立方不变的两端，
$$
 \left|K(f,h)-K(f,h_0)K(f_0,h)/k\right|
 \le C\{ k\rho_\nu+(r/R)^{3+\zeta}\}\|f\|_2\|h\|_2 .             \tag{2}
$$
$\rho_\nu$ 是两端各自无号划分及无序标记的立方不变资料的极大相关系数。还可在留出固定比例缓冲后用一个只数簇对的概率 $\mu$，以普通事件的混合系数 $\alpha_\mu$ 代替 $\rho_\nu$，同时将右侧范数降到 $\|f\|_1\|h\|_1$。精确定义见下。

这些结论补上了归一化的端点，并将问题转为概率混合估计。尚未得到使 (2) 的**第一项**严格跨过三的统一衰减。

## 标记与使用的输入

取独立的 $\sigma,\tau$，置 $d_i=\sigma_i\tau_i$。若边上 $d$ 相等且 $\sigma$ 相等，则以概率 $1-e^{-4\beta_c}$ 独立开边。保留全部类型、实开边，称为无号记录。$\Pi$ 为实簇划分，含孤立点。给定无号记录，各簇上的 $\sigma$ 号 $\xi_C$ 独立公平，$\tau$ 号为 $d_C\xi_C$。这是因为开边强制同号，闭边同域权为 $e^{-2\beta_c}$，异域权为一。先在有限自由图求和，原格每个指定站的簇几乎必有限，由下述单臂界可知，故同一结论成立。

对不同簇的无序对 $I=\{C,D\}$ 写
$$
 a_f(I)=\mathbb E_\xi[f(\sigma)\xi_C\xi_D],\qquad
 F_0(I)=2|C\cap A||D\cap A|/v_r^2,\qquad
 H_0(I)=2|C\cap B||D\cap B|/v_R^2 .
$$
对 $j=0$ 的参考量有 $a_{f_0}=F_0,\ a_{h_0}=H_0$。原无号记录律乘簇对计数，再乘
$2\mathbf1_{\{d_C\ne d_D\}}F_0H_0/k$，即为 $\nu$。取 $\Psi_f=a_f/F_0,\ \Psi_h=a_h/H_0$，只在正权上使用。归一性由
$K(f_0,h_0)=\frac12\mathbb E[(f_0(\sigma)-f_0(\tau))(h_0(\sigma)-h_0(\tau))]$
及公平符号正交得出。一般端点的 $a_f$ 要平均其余全部局部簇的符号。

格点输入采用固定稿 [finite-thermal.md](../finite-thermal.md) 的 (1)、(6)、(8)、(15)、(60)–(66)，[finite-rank.md](../finite-rank.md) 的 (28)、(31)，以及 [invisible.md](../invisible.md#输入与约定) 所列最近邻分离密度界。前三份的参照版本为 [e205f49](https://github.com/TheorySwampland/three-dimensional-ising-kac-model/tree/e205f49c97a1305cd7a5e48533671fbad425cc7b/research/critical-universality/work)。具体使用如下。

1. $g_t/g_s$ 在 $t\ge s\ge1$ 时介于 $c(s/t)^\gamma$ 与 $C(s/t)^\alpha$ 之间，$1/2<\alpha<\gamma<3/4$。任意一域从指定站至距离 $s$ 的实臂概率至多 $Cg_s$，在固定外部无号记录并留足缓冲时也成立。
2. 在 $Q_{3s}(z)$ 的诱导开图中，若存在碰 $Q_s(z)$ 并离开 $Q_{2s}(z)$，质量小于 $u v_s$ 的分量，则其概率至多 $C\exp(-c u^{-a})$，某 $a>0$，$0<u<1$。
3. 取大固定 $L$，令 $M=Q_{\lfloor R/L\rfloor}\setminus Q_{\lceil Lr\rceil-1}$。$Z$ 表示在 $M$ 的诱导开图内两域各至少有一个分量连接两圈。以 $P(r,R)$ 表示上述稿件中的相对双臂率，则 $\mathbb P(Z)\le C_L P(r,R)$，$k\asymp P(r,R)>0$。改变两端各固定倍率仍可用这个上界。
4. 分离固定比例的内外自旋表的联合密度相对于边际乘积有常数上界。局部小盒与离它足够远的全部自旋亦如此。两份独立副本及两区域各自的独立开边随机数保持此性质。于是任一侧给定另一侧任意有限图样时，非负测试的条件期望至多为原期望的常数倍。小盒与别的区域分离时，别的区域允许不连通。
5. 定理 1 第二行另用 (28) 的逐簇计数，上界对已指定分量的个数一致。定理 2 用 (31) 及由之得到的 (64) 的 $O((r/R)^{3+\zeta})$ 余项。这些上游命题按研究输入使用。

## 把质量损失放到测试支撑之外

在半径 $3r$ 的一层上，以有限个 $Q_s(z)$ 覆盖，$s=\lfloor c_0r\rfloor$，$c_0$ 足够小且固定，使 $Q_{3s}(z)\subset A$。对每盒定义
$$
 T_z=\max\left(1,\ \max_J v_r/|J|\right),\qquad T_A=\max_z T_z ,
$$
$J$ 只遍历输入 2 中的局部分量，空集时取一。$T_A$ 只读 $A$ 内的自旋和开边随机数。$v_s\asymp v_r$，故
$$
 \mathbb P(T_A>t)\le C e^{-ct^a},\qquad t\ge1 .                     \tag{3}
$$
一枚从 $Q_r$ 到 $B$ 的簇沿路必有一段给某盒这样的 $J$，所以若 $a_f(I)H_0(I)\ne0$，
$$
                  F_0(I)^{-1}\le T_A^2/2.                          \tag{4}
$$
在 $B$ 取半径 $3R/8$ 的一层与半径 $\lfloor c_0R\rfloor$ 的小盒，同样得到 $T_B$，对 $a_h(I)F_0(I)\ne0$ 有 $H_0^{-1}\le T_B^2/2$。半径非整数时以整数层代替。这里关键是用**局部**分量定义 $T$，用整图上的簇质量定义通常不具有所需的可测性。

给 $B$ 中每个站 $x$ 置 $I_x$ 为从 $x$ 沿实边到距离 $b=\lfloor c_0R\rfloor$ 的事件指标，任一域均可，只看首次到达。令 $U_B=v_R^{-1}\sum_{x\in B}I_x$。则
$$
 \mathbb E U_B^2\le C,\qquad
 \sum_{I:\,a_f(I)H_0(I)\ne0} H_0(I)\le U_B^2 .                    \tag{5}
$$
第二式因每个入选簇都碰 $Q_r$，故在 $B$ 的每个站均有该臂。对第一式，$x\ne y$ 时取
$u=1\vee\lfloor\min(b,|x-y|_\infty)/10\rfloor$，两处均须有长 $u$ 的臂。由输入 1 和分离密度比较，联合率至多 $C g_u^2$，有界距离时调常数。对角用一。因 $2\gamma<3$，每个 $x$ 的求和至多
$C R^3 g_R^2$，这就证明第一式。同理定义 $U_A$。

现在 $|a_f(I)|^p\le\mathbb E_\xi|f|^p$，用 (4)–(5) 得
$$
 \begin{aligned}
 k\mathbb E_\nu|\Psi_f|^p
 &\le C_p\,\mathbb E[\mathbf1_Z T_A^{2p-2} U_B^2\,\mathbb E_\xi|f|^p]\\
 &= C_p\,\mathbb E[\mathbf1_Z T_A^{2p-2} U_B^2\,|f(\sigma)|^p]\\
 &\le C'_p\,\mathbb P(Z)\,\mathbb E|f|^p .
 \end{aligned}                                                     \tag{6}
$$
等号用权只读无号记录。末步先把 $T_A^{2p-2}$ 上盖为各小盒相应幂之和，每盒可单独与其余三个因子分离，再把 $U_B^2$ 与 $Z,f$ 分离，最后分离 $Z,f$。$p=1$ 时省去 $T_A$。外端按相反次序分离 $T_B,U_A,Z,h$。除以 $k$ 即得第一行。特别是 (6) 没有用 Hölder 把原测试升到更高矩。

## 两次独立赋色的混合矩

令 $N_-,N_+$ 为 $M$ 内两域各自的贯穿分量数，$N=N_-+N_+$。先记录对任一固定 $b_0>1$，
$$
              \mathbb E[\mathbf1_Z(1+N)^2 b_0^N]\le C_{b_0} k .     \tag{7}
$$
将 $M$ 从内向外取两段，相互留足分离余量。第一段为充分大但固定的倍率，第二段直到原外圈。每个完整贯穿给第一段一个贯穿，不同者给不同分量。第一段任一域的个数 $n$ 满足
$$
 \mathbb E\binom nj\mathbf1_{\{n>j\}}\le\theta\mathbb E\binom nj
 \quad(j\ge1),\qquad \theta\le1/2
$$
即 [finite-rank.md (28)](../finite-rank.md#分割集计数)，这里左端表示对整个乘积取期望。故 $\mathbb E\binom nj\le 2\mathbb P(n=j)$，且
$(j+1)\mathbb P(n\ge j+1)\le2\mathbb P(n=j)$，于是有任意固定指数矩。两域用 Cauchy 不等式。$Z$ 又蕴涵第二段的双贯穿。把第一段计数与第二段事件按分离密度上界分开即得 (7)。只需第一段的倍率选定一次。

给定 $M$ 的无号记录 $m$，暂把每个贯穿分量复制成分别只接内、外的两个端。与两圈各自相接的非贯穿分量原样保留。两边分别以真实的单侧边权、每个无号簇权二完成，取两边独立的参考律。令 $\pi_1,\pi_2$ 为两侧在 $N$ 个端上分别诱导的分划。在恢复端的认同时，只有碰到端的簇数发生变化，所以真实条件律相对于独立参考律的密度正比于
$$
              2^{|\pi_1\vee\pi_2|-|\pi_1|-|\pi_2|}.
$$
归一后密度至多 $2^{2N}$。这一步亦见 [最新主线的高次簇色核范数](https://github.com/TheorySwampland/three-dimensional-ising-kac-model/blob/8d7ff3ee369f6135303b8f0423e28527fa511dd8/research/critical-universality/work/finite-rank.md#高次簇色项的核范数)。原格上可在中带给定实际自旋后分别使用内、外规格，再对带中相容的有限个簇号求和。等价地先作自由耗尽，固定带上各分量的外部认同可由有限范围逼近，误差受带上某站向无穷远伸臂的概率控制。

固定两侧无号完成。写 $A_1=\mathbb E_{\xi,1}|f|^p$，$A_2=\mathbb E_{\xi,2}|h|^q$，其中公平赋色只使用本侧的认同。真实全图赋色限于任一侧，相当于再要求至多 $N$ 次独立公平符号相等，该条件概率至少 $2^{-N}$。于是
$$
       (\mathbb E_\xi|f|^p)(\mathbb E_\xi|h|^q)\le 2^{2N}A_1 A_2 .
$$
此处不能把左边改成只赋一次色的 $\mathbb E_\xi[|f|^p|h|^q]$。

有贡献的簇对数不超过 $N^2$，且两边都有 (4) 的下界。对 (1) 第二行左端乘 $k$，条件于 $m$ 后的贡献至多
$$
 C_{p,q}\mathbf1_Z N^2 2^{4N}
     \mathbb E_1[T_A^{2p-2} A_1]\,
     \mathbb E_2[T_B^{2q-2} A_2] .                                \tag{8}
$$
$\mathbb E_i$ 为对应侧参考律的期望。在第一项中恢复真实的本侧簇色，再给定中带本侧所有接触分量的颜色。固定这些颜色后，内侧自旋服从两份各有固定边界的原单层规格，内部取边规则不变。理由是所有对中带的认同已在边界值中兑现，跨圈边求和后恢复原双层 Boltzmann 权。固定边界可用输入 4 控制 $A\cup Q_r$ 处的边际，因 $L$ 大而固定。再逐小盒分离，得到
$$
 \mathbb E_1[T_A^{2p-2} A_1]\le C_p\mathbb E|f|^p,\qquad
 \mathbb E_2[T_B^{2q-2} A_2]\le C_q\mathbb E|h|^q .
$$
外侧同理，常数对中带记录一致。对 (8) 用 (7) 得所求。无限外端先取柱函数，以 (1) 第一行得相应系数在 $L^q(\nu)$ 收敛，取几乎处处收敛子列并用 Fatou。该极限等于原条件系数，由逐对条件期望的连续性和可数枚举可知。

## 两个概率混合系数

在 $\nu$ 下，内端记录为 $\Pi|_{Q_{4r}}$ 与两枚标记在其中的无序限制，外端为 $\Pi$ 在 $B\cup Q_R^c$ 上的限制与两个无序标记。这里允许限制为空，等价关系按**全图**连通取。两份资料各取立方群不变部分。$\rho_\nu$ 为两边实平方可积、正方差读数的相关系数绝对值上确界，空族取零。两端 $\Psi$ 均可由各自记录计算。按 [双簇公式 (61)](../finite-thermal.md#双簇上的概率)，所求差等于
$$
       k\operatorname{Cov}_\nu(\Psi_f,\Psi_h)
                   +O((r/R)^{3+\zeta})\|f\|_2\|h\|_2 .
$$
用 (1) 的 $p=q=2$ 得到 (2)。

还有一个只需有界测试的版本。固定大整数 $D$，取两层
$\Sigma_a=\partial Q_a,\ \Sigma_b=\partial Q_b$，$a=\lceil Dr\rceil$，$b=\lfloor R/D\rfloor$，$L_*$ 相应增大。对异域且两簇都碰这两层的无序对，每对按原律计权二，除此无权，归一为 $\mu$，总质量记 $m_*$。缩小中带使其在两层之间且有充分缓冲，(7) 给出 $m_*\le Ck$。

写 $f_1=f,h_1=h$，取 $F_i=\mathbb E[f_i\mid\Sigma_a]$，$H_j=\mathbb E[h_j\mid\Sigma_b]$，$i,j\in\{0,1\}$。最近邻分隔和分离密度给出
$$
 K(f_i,h_j)=K(F_i,H_j),\qquad
 \|F_i\|_\infty\le C\|f_i\|_1,\quad \|H_j\|_\infty\le C\|h_j\|_1 .
$$
$\|f_0\|_1,\|h_0\|_1\le C$ 由二点求和。应用双簇展开 (63) 及三分量余项 (64)，此时每个非零共同二簇系数都已被计数，故
$$
 K(f_i,h_j)
  =m_*\,\mathbb E_\mu[a_{F_i}a_{H_j}]
    +O((r/R)^{3+\zeta})\|f_i\|_1\|h_j\|_1 .                        \tag{9}
$$
未归一时该式也有意义。由 $k\gtrsim (r/R)g_R^2/g_r^2\gtrsim(r/R)^{1+2\gamma}$，取 $i=j=0$ 得 $m_*\ge ck$。

取两层各自的全图限制划分及无序双标记的立方不变事件 $U,V$，记
$$
 \alpha_\mu=\sup_{U,V}|\mu(U\cap V)-\mu(U)\mu(V)|.
$$
每个 $a_{F_i}$ 的绝对值至多 $\|F_i\|_\infty$，$a_{H_j}$ 同理。对正负部逐层积分，把 (9) 的期望替换为各自均值之积，误差再多 $Ck\alpha_\mu\|f_i\|_1\|h_j\|_1$。替换后的二阶矩阵为秩至多一的外积。原矩阵与外积的各项都至多 $Ck\|f_i\|_1\|h_j\|_1$，故行列式作差，除以 $k$，得
$$
 \boxed{\quad
 \left|K(f,h)-K(f,h_0)K(f_0,h)/k\right|
 \le C\{k\alpha_\mu+(r/R)^{3+\zeta}\}\|f\|_1\|h\|_1 .
 \quad}                                                           \tag{10}
$$
还可把 $\alpha_\mu$ 换成更小的
$\sup_{U',V'}|\operatorname{Cov}_\mu(a_{\mathbf1_{U'}},a_{\mathbf1_{V'}})|$，其中 $U',V'$ 是两层**自旋**的翻号偶、立方不变事件。直接对 $F_i,H_j$ 的正负部作层积分即可。以上只给充分条件。未标记簇在各端局部划分中的信息仍保留，未用定向行列式代替其全变差。
