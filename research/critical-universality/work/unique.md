# 从最近邻的解析分块到邻近核的全场同律

## 结果与边界

本页给出一条局部路线。把有限程耦合坐标记为 $K=\beta J$，同时允许各个坐标经过零做实解析延拓。记 $J_0(z)=\mathbf1_{\{|z|_1=1\}}$，$K_0=\beta_0J_0$，$\beta_0=\beta_c(J_0)$。预先固定任意有限立方对称位移集，包含最近邻，不含零，以下“充分近”可以依赖这组位移。只对非负铁磁坐标作物理结论。

在下述最近邻前件下，有一张**实格参数到条件概率的解析映射** $K\mapsto q_0(K)$，一个不依赖 $K$ 的紧解析分块 $T$，和最近邻固定点 $q_*$。本页证明以下条件结论。

1. 若 $K$ 足够近 $K_0$，$q_j=T^j q_0(K)$ 全部留在指定小邻域内且 $q_j\to q_*$，则 $K$ 正在其临界面上。任意相同的非零非负 Schwartz 窗归一后，整场在全部正实格距上与最近邻同极限，任意有限组 Schwartz 读数的混合矩收敛。这里不需要扰动核已有尺度律、长距离奇磁首项、全尺度幂界或可微的临界温度。
2. 若 $DT(q_*)$ 在翻号偶、立方不变、相容条件比空间上只有一维非稳定子空间，且该方向膨胀，其余谱严格落入单位圆，则上项所需的命中可以实现。因而所有充分近 $J_0$ 的铁磁 $J$ 在各自临界点有同一归一场律。特别覆盖 $J_0+t\mathbf1_{\{|z|_1=2\}}$ 的某个 $0<t<t_0$。这个谱前件目前没有在最近邻模型上证明。$t_0$ 未定，不能推到 $t=1$。
3. 较高余维时给出一个有限维解析方程和保证有非负长键解的锥条件。没有把带负长键的解析延拓当作铁磁结果。
4. 在 (27)–(29) 的最近邻热分裂、冷热尺度和有限程临界混合前件下，(30)–(31) 把变核同律推进到次大非热增长率所给的窗口，同时在最近邻点给出临界温度的 Taylor 余项。这里允许其他膨胀方向存在。
5. 仅有一个严格膨胀方向时，[边际方向的判据](#容许边际方向的固定核结果)另给几种允许单位圆谱的固定核充分条件。特别是一维中心与最近邻非指数趋近的组合。

第一项的关键是逆向传递**原格胞平均的条件均值**。允许整套报告在扰动模型上中途偏离其理想磁窗。只从 $q_j$ 的收敛跳到磁化场收敛会漏掉这一问题。第二项的关键是把近邻键的真实变动送进同一张解析图，证明其导数不可能切于稳定流形。

## 最近邻输入及其来源

记 [NN 定理][nn] 的方差归一场为 $X$。选一枚光滑紧支、立方不变、非负非零的小窗 $p_0$ 作为内部单位。最终可以任取非零非负 Schwartz 测试 $p$。记 $s$ 为胞宽，$R$ 为以格距为单位的观测半径，
$$
 Y_R(f)=R^{-3}\sum_x f(x/R)\sigma_x,\qquad
 Z_R=\|Y_R(p_0)\|_{2,K_0},\qquad
 g_r^2=\langle\sigma_0\sigma_{\lfloor r\rfloor e_1}\rangle_{K_0}.
$$
采用最近邻磁幂及奇首项，即 $Z_s\asymp g_s$，$g_R/g_r$ 在 $c(r/R)^\gamma$ 和 $C(r/R)^a$ 之间，$1/2<a<\gamma<3/4$。$Y_R/Z_R\Rightarrow X$，含二阶矩收敛。由同一尺度换元和 $X$ 的尺度律，
$$
 Z_{us}/Z_s\longrightarrow u^{-\Delta},\qquad a\le\Delta\le\gamma,
 \tag{1}
$$
对正紧段一致，可用子列 $u_s\to u$ 和 Schwartz 连续性。这里只用 $\Delta<1$ 和 $\gamma<1$。不假设纯幂振幅。

本页对旧稿输入采用**候选数学证明**的口径。下面标明哪些数据要从同一份构造取出。

* [有限报告][letter]、[逐级复合][iteration]、[增益][gain]、[遗忘][memory]与[固定编码][fixed]在最近邻临界自由态上给一个实际尾轨道。固定大奇整数 $b$，始终用一张在 $X$ 附近有效的图和同一标量校准。胞取居中整数立方，宽 $s_j=sb^j$，也可按[立方版本][lift]取中心一致的半开立方。每一层给原格自旋后，字母 $D_i^j$ 是各胞内独立报告，报告概率一致正。各层由已定规则逐级复合。令 $H$ 是字母表上的奇标记，$|H|\le 1$。沿该轨道有 $g_{s_j} L_{\rm m}(H(D_0^j))\ge c>0$。条件对数比 $q_j$ 收敛到 $q_*$。这里 $L_{\rm m}$ 是[有号图样首项][signed]的磁泛函。额外独立随机性先取条件均值。
* [局部读数][local]的核心估计在下文重述，只用最近邻态。热向横截一节另用[热秩一][rank]、[双臂乘积][product]和[热下幂][wedge]。后者不进入第一项的证明。
* 图表采用[整胞递推][analytic]、[解析分块][map]及[逆向条件][posterior]的连接支撑范数。固定报告或增益变动时的条件比微分见[密度投影][project]。这条路线要在实际输入的开邻域中使用条件比计算，不能只取某个在最近邻轨道上相等的任意解析延拓。下节说明所需邻域与真实 Gibbs 律的关系。

### Lean 声明的量词

[主定理][nn] 的输入是一份 $\nu:\mathrm{CriticalState}$。[角表][angular]的 $\mathrm{Comparison}$ 与[端点归约][hereditary]都使用同一 $\mathrm{magneticOrbit}\ \nu\ p$。[局部端点][cubeher]仅对其聚点集的稳定子集作断言。即使拿到两个同核定理，也不能拼出两个模型之间的端值相等。

[轨道选择][trajectory]的 $\mathrm{calibrated\_trajectory}$ 和[图表邻域][neighborhood]的 $\mathrm{cube\_neighborhood}$ 同时选择协议、图表和物理轨道。[协议][protocol]中的 $\mathrm{Allowed}$ 包含相对于所选 $\nu$ 的无条件误差。[真实分块][block]的 $\mathrm{BlockMap.actual}$ 要求该协议的两份允许输入和一步跟随关系。[解析延拓][chart]的 $\mathrm{Fit.agree}$ 也要求真实径向输入属于 $\mathrm{B.domain}$。这些前件不能通过把有限程 Gibbs 态直接代替 $\nu$ 来满足。[隐藏胞][hidden]的 $\mathrm{density\_reference}$ 给相应整胞钉孔的参考估计，[逆后验][reverse]的 $\mathrm{reverse\_contracts}$ 针对实际放大步与线性增益上界。[中心单射][center]将中心送入相应的三级空间，并未证明中心为零或所有膨胀方向只有热向。

因此，下文沿纸面构造延伸**同一有限盒条件比公式**。未将不同范数下的谱自动等同，也未把下文的跨核定理称作 Lean 已证。

## 真实图表与起始扰动

令 $\mathcal D_t$ 表示字母整表上的标量局域读数。取所有有限连通 $P\ni0$，邻接为最大范数距离一。设
$$
 \|F\|_t=\inf_{F=\sum_P F_P}\sum_P e^{t|P|}\|F_P\|_\infty ,
$$
其中 $F_P$ 只读 $P$。有限支撑读数稠密，$t'>t$ 时 $\mathcal D_{t'}\hookrightarrow\mathcal D_t$ 紧。按支撑大小截断即得。条件比 $q$ 是在原点从基准字母换到给定字母时的条件对数概率增量，其他点用平移。取[解析分块][map]的相容、翻号偶、立方不变闭子空间 $\mathcal B_\alpha$。相容指沿有限路径的总增量只由两端决定。密度 $V$ 给出的比增量记作 $[V]$，即全格复制 $V$ 后所有平移项在原点改字母的改变量之和。

先取足够小的指数，再取足够大的 $b$。以下 $0<d<t$ 可比图表指数小。对 $q_*$ 附近的相容实输入，用单点条件比恢复有限盒权，再按同一个输出规则加上报告似然。记 $Tq$ 为粗报告条件比，$R_qF$ 为给定整张粗报告后的细读数条件均值。需要以下事实。

1. 任一满足 $q$ 的 Gibbs 律按此规则报告后满足 $Tq$。同一 $R_q$ 给每一份这些律的真实条件期望。
2. $T$ 在 $\mathcal B_\alpha$ 中局部紧且解析。对任意 $u$ 属于中心粗胞 $I_b$，$F\mapsto R_q(\tau_u F)$ 从 $\mathcal D_d$ 到 $\mathcal D_t$ 有界，依赖 $q$ 在算子范数下解析。$R_q$ 保奇偶。
3. 给定粗报告，细层两个局域读数的条件协方差在相隔很远时可和。具体有一致常数 $C,c>0$，对 $F\in\mathcal D_d$ 和细层平移 $i,k$，
   $$
    |\operatorname{Cov}(\tau_iF,\tau_kF\mid D^{j+1})|
       \le C e^{-c\sqrt{|i-k|}}\|F\|_d^2 .
    \tag{2}
   $$
   常数允许依赖固定的 $b$。

说明这些输入如何共用。取充分晚的最近邻实际参考一步。在一个粗胞内同时保留原自旋与细字母，固定粗报告，允许任意整胞钉孔。给定原自旋及本胞粗字母后，细字母的剩余条件分布只涉及本胞，因此[整胞递推 (1)][analytic]使用的核振荡由实际参考屏蔽控制。扰动相容比 $h$ 时，其字典序密度展开按平移复制，[解析分块 (4)–(6)][map]给出提升后的扰动费用 $C_\alpha b^3\|h\|_\alpha$。标量增益只添加一枚本胞对数似然差。由[整胞递推 (3)–(6)][analytic]与[解析分块 (3)][map]得到上述有界解析邻域，大小对固定 $b$ 及图表中的实际参考步一致。故可选一份足够晚的参考步，让邻域覆盖 $q_*$ 和所有更晚的参考步。给定细字母外表时，先在参考模型中再条件到外部原自旋，加入提升的扰动并按细字母外表混合。内部比值与观测的极限均与外部原自旋无关。由全支撑和连续性，可换到任意细字母外表。于是两个真实输入若落在同一邻域，计算输出只用相同细条件比和增益公式，适用于所有满足该比的 Gibbs 律。

对第二项，$P$ 的平移在粗格占用至多 $C_0(1+|P|/b)$ 个连通胞，包含中心胞。按[逆向条件 (2)][posterior]，其费用至多 $\exp((t+1/4)C_0(1+|P|/b))\|F_P\|_\infty$。这也适用于所有 $u\in I_b$。取 $b$ 使 $C_0(t+1/4)/b<d$。对第三项，[整胞递推末节][analytic]给单点隐藏状态对外部边界的 $O(e^{-c\sqrt L})$ 一致振荡，$L$ 为到边界的距离。给定共同的任何先前整胞后仍成立。逐点抽样耦合，给 $m$ 胞联合记录的全变差误差至多 $Cm e^{-c\sqrt L}$。两个有限块分别落在相距正比例的区域时，先给出第一块周围的大盒外隐藏记录，得到条件协方差上盖。其在细字母盒的版本由同一提升和外表无关性取得，再传至整表后验。一般 $F$ 仅留 $|P|\le|i-k|/10$，其余由指数尾支付。多项式因子吸入常数和较小指数，得 (2)。

### 初始图

固定最近邻轨道中充分晚的一个**有限**胞宽 $s$。从此冻结该层的整个有效报告核 $W_s$，包括此前所有校准与归一常数。对于耦合扰动 $k=K-K_0$，记
$$
 F_k(x)=\tfrac12\sum_z k(z)\sigma_x\sigma_{x+z}.
$$
使用 $\exp(\sum_x F_k(x))$ 所给的局部对数权增量。固定微观跨度 $m$，可预先取 $s>m$。每项只碰同一胞或最大范数相邻的两胞。固定整张 $W_s$ 报告后，把这些项作为[整胞递推 (2)][analytic]的扰动。其费用至多 $C s^3\sum_z|k(z)|$，因为每胞只计入至少一个端点在该胞的边。$\tfrac12$ 对两种朝向计重，在有限区界面上须保留两种朝向。

因固定 $s$，得到 $K_0$ 周围某个真开邻域和实解析的 $q_0(K)\in\mathcal B_\alpha$。计算方法是在一个有限盒固定原自旋外表和全体报告，用原点报告改字母的配分比，先取隐藏边界无关的极限再取对数。任一微观 Gibbs 态经 $W_s$ 报告均得到这个条件比。用同一递推可计算
$$
   U_0(K)=E_K[B_s\mid D^0],\qquad B_s=s^{-3}\sum_{x\in I_s}\sigma_x .
$$
这是 $\mathcal D_d$ 中的解析奇读数，与微观 Gibbs 态的选择无关。给定 $D^0$ 的胞平均也有 (2) 型估计。上述延拓从未对无条件的临界压强求导，亦无需 $\beta_c(J)$ 先验连续。

对 $K$ 在 $K_0$ 的方向 $k$ 求导，得到
$$
  Dq_0(K_0)k=
    \left[E_{K_0}\left(\sum_{x\in I_s}F_k(x)\ \middle|\ D^0\right)\right].
    \tag{3}
$$
事实上有限盒配分比的对数导数就是两张仅原点不同的报告下，各相互作用条件均值之差的和。距原点 $l$ 胞的差由带根的指数展开或边界振荡按可和上盖控制。有限盒截断误差趋零，导数与极限可交换还可直接用共同小复圆盘上的 Cauchy 公式。按胞归组得 (3)。扰动邻域可能随 $s$ 很快变小，以下始终在选定 $s$ 后才定扰动大小。


## 不动点处的一次磁化传递

用 $A_q$ 表示对胞平均的逆向条件算子，作用在 $\mathcal D_d$ 的翻号奇子空间，
$$
    A_q F=b^{-3}\sum_{u\in I_b} R_q(\tau_u F).
    \tag{4}
$$
它紧，且在算子范数下连续。下文证明 $A_*=A_{q_*}$ 在此空间上有唯一模最大的特征值
$$
                         \lambda=b^{-\Delta}.
    \tag{5}
$$
该值为正、代数单重。这个谱结论只涉及奇观测，和还待控制的偶相互作用谱不同。

### 字母不动点律

沿最近邻实际轨道，令 $\nu_j$ 为 $D^j$ 的字母律。由[固定编码 (3)][fixed]，有限字母记录在任意远外表下的条件概率有一致相对混合。粗略说，直径 $l$ 的记录条件到距离 $N\gg l$ 的外表后，其概率比的对数振荡至多 $C(l/N)^a$。这来自无外场原自旋的图样比较及独立报告。任一固定有限盒的条件概率由沿有限路径逐字母变化计算，故 $q_j\to q_*$ 时在外表上一致收敛。上述相对混合传给 $q_*$，令 $N\to\infty$ 即知 $q_*$ 有唯一 Gibbs 律 $\nu_*$。有限字母紧性和一致条件比收敛给 $\nu_j\Rightarrow\nu_*$。相同结论对任何 $q'_j\to q_*$ 及任一满足各 $q'_j$ 的 Gibbs 律都成立。$\nu_*$ 全支撑，因为各单字母条件概率有统一正下界。

### 最近邻读数的均方误差

本小节只在最近邻构造中工作。设 $F$ 是只读 $\ell$ 格半径内字母的奇函数。对在胞宽 $u=s_j$ 处的真实报告记
$$
   c_j(F)=Z_u L_{\rm m}(F(D^j)).
$$
由[奇首项 (1)–(2)][signed]有 $|c_j(F)|\le C(1+\ell)^\gamma\|F\|_\infty$。磁泛函以单格自旋为一，故 $L_{\rm m}(B_u)=1$。对整胞平均有
$$
 \left\|n^{-3}\sum_{i\in I_n}(\tau_iF)(D^j)
          -c_j(F)\,\frac{B_{nu}}{Z_u}\right\|_2
    \le C(1+\ell)^C \|F\|_\infty
                     \frac{Z_{nu}}{Z_u} n^{-\epsilon}.
 \tag{6}
$$
这里只用 $n=b^m$，胞划分一致。说明为何也适用于有硬边界的胞，且支撑代价只为多项式。令 $W=F(D^j)-c_j(F) B_u/Z_u$。对 $|i|_\infty=L\ge C(1+\ell)$ 的两份平移，各在其周围半径 $Lu/4$ 的分离盒上先给定盒外。$L_{\rm m}(W)=0$，故逐边界图样的投影上界为
$$
 C (1+\ell)^C \|F\|_\infty (g_{Lu}/g_u) L^{-\epsilon}.
$$
这里 $E|B_u|\lesssim g_u$，借用的辅助随机数先积分掉。两份条件独立，协方差受此上界的平方控制。近处按 Cauchy 和 $\|B_u\|_2\lesssim g_u$ 计价。于是把 $\epsilon>0$ 取得使 $2\gamma+2\epsilon<3$，按 $L$ 求和即得 (6)，可与[局部读数 (2)–(3)][local]比较。逐连通支撑求和将 (6) 推广到 $\mathcal D_d$，右边的 $(1+\ell)^C\|F\|_\infty$ 换成 $C_d\|F\|_d$。可先将每个分项投到奇部。由 $c_j(F)$ 的多项式界及指数尾通过局部截断定义整个泛函，若分解的和为零，可用截断后的一致范数和支撑半径的多项式界验证不依赖分解。

还需一个统一非零配对。存在一个固定整数 $D$ 和 $c>0$，使
$$
 E_{K_0}\left[\frac{B_u}{Z_u}\,H(D^j_{D e_1})\right]\ge c
 \qquad(j\ge0).
 \tag{7}
$$
取 $D$ 充分大，将 $B_u$ 换成其对中心半径 $Du/4$ 的外部条件均值 $G$。最近邻性使 $G$ 只读分隔边界，正边界单臂上盖给 $\|G\|_\infty\le Cg_{Du}$。此替换不改与远字母或远中心自旋的配对。以远字母为内端，(2) 型奇首项给出
$$
 E[H(D^j_{D e_1})G]
  = L_{\rm m}(H(D^j_0))E[\sigma_{Du e_1}B_u]
      +O((g_{Du}^2/g_u)D^{-\epsilon}).
$$
主项至少 $c' g_{Du}^2/g_u$，故固定 $D$ 后得 (7)。坐标原点若与胞中心相差有界格数，取最近的格站即可。先投影 $B_u$ 是为了在余项中保留两份 $g_{Du}$。

### 从弱范数到强空间的谱

沿最近邻轨道记
$$
 U_j(D^j)=E[B_{s_j}\mid D^j],\qquad
 A_{j,m}=A_{q_{j+m-1}}\cdots A_{q_j}.
$$
按报告的 Markov 链和条件期望塔式性质，$U_{j+1}=A_{q_j}U_j$。$A_{j,m}F$ 在 $D^{j+m}$ 处给出 (6) 中字母平均对全张 $D^{j+m}$ 的条件期望。后者由逐层粗平移共变直接归纳。因而
$$
 \left\|A_{j,m}F-c_j(F)U_{j+m}/Z_{s_j}\right\|_{L^2(\nu_{j+m})}
     \le C \|F\|_d (Z_{s_{j+m}}/Z_{s_j}) b^{-m\epsilon}.
 \tag{8}
$$
取一个 $j\to\infty$ 的子列使 $c_j\to c_*$ 于对偶范数。确实固定有限支撑上取对角子列，余项由前面的多项式代价控制。$c_*(H)>0$。固定 $m$，有 $A_{j,m}\to A_*^m$ 于算子范数。由 $\|U_{j+m}\|_2\le C Z_{s_{j+m}}$、(1) 和字母律收敛，
$$
   \|A_*^m F\|_{L^2(\nu_*)}
      \le C \lambda^m (|c_*(F)|+b^{-m\epsilon}\|F\|_d).
 \tag{9}
$$
用 $F=H$ 和 (7) 对 (8) 另得，对每个充分大的 $m$，
$$
 \left\langle A_*^m H,\tau_{D e_1}H\right\rangle_{\nu_*}
                 \ge c'\lambda^m .
 \tag{10}
$$
无需假定 $U_j/Z_{s_j}$ 的强极限存在。

在复化的奇空间上，$\|\cdot\|_{L^2(\nu_*)}$ 由全支撑分离所有连续读数。故 (9) 排除模大于 $\lambda$ 的特征值及模为 $\lambda$ 的非平凡 Jordan 链。(10) 排除谱半径严格小于 $\lambda$。紧性给出非零有限维的外圈特征空间；若其维数大于一，取其中一个非零向量被 $c_*$ 消去。该空间上的 $\lambda^{-m}A_*^m$ 及其逆一致有界，和 (9) 矛盾。实算子只有一个外围特征值时它是实的，(10) 的最终同号又排除 $-\lambda$，证得 (5)。因此可写
$$
   F=\varphi(F)h+F^\perp,\quad
   \varphi(h)=1,\quad A_*h=\lambda h,\quad
   \varphi A_*=\lambda\varphi .
$$
在补空间上取等价范数使 $\|A_*|_{\ker\varphi}\|\le\rho\lambda$，其中 $\rho<1$。例如取原范数下 $\sup_{m\ge0}(\rho\lambda)^{-m}\|A_*^m F^\perp\|$，$\rho\lambda$ 严格大于补空间的谱半径。以下用两项之和作等价范数。

### 最近邻轨道落入主方向的锥

取任意小的固定 $\delta>0$，令
$$
 \mathcal C=\{F\ne0:\ \|F^\perp\|\le\delta|\varphi(F)|\}.
$$
在 $q_*$ 足够小的邻域内，$A_q$ 把 $\mathcal C$ 送入其内部，主坐标不变号，且对某个 $\Delta<\eta<1$、$\lambda_+<1$ 有
$$
 b^{-\eta}\le \varphi(A_qF)/\varphi(F)\le\lambda_+
 \qquad(F\in\mathcal C).
 \tag{11}
$$
这是 (5) 和算子范数连续性的直接推论。若沿最近邻轨道永远不进锥，则在足够晚的各步，$\|U_{j+1}^\perp\|\le\rho'\lambda\|U_j^\perp\|$，$\rho<\rho'<1$，因为锥外主坐标至多为 $\delta^{-1}\|U_j^\perp\|$。这会给 $\|U_j\|\lesssim(\rho'\lambda)^j$，与 (7) 和 $Z_{s_{j+1}}/Z_{s_j}\to\lambda$ 矛盾。可将前文固定胞宽 $s$ 再向后移有限步，取 $U_0(K_0)$ 严格位于锥内，并约定 $\varphi(U_0(K_0))>0$。此时冻结的是新的实际报告核，并重新取相应初始解析邻域。因 $U_0(K)$ 连续，所有足够近的 $K$ 的首个读数也在同一正锥内。

## 任意命中轨道的原格读出

固定这样的 $K$，对每份微观 Gibbs 态使用同一初始报告和逐层输出。假设所有 $q_j$ 均在上述邻域内，$q_j\to q_*$。记 $\nu_j$ 为实际字母律，$U_j(D^j)=E_K[B_{s_j}\mid D^j]$。上一节的塔式关系仍成立，现在令 $\alpha_j=\varphi(U_j)>0$。由 (11)，
$$
  \alpha_{j+1}/\alpha_j\longrightarrow\lambda,\qquad
  U_j/\alpha_j\longrightarrow h\quad\text{于 }\mathcal D_d,\qquad
  \alpha_i/\alpha_j\le b^{\eta(j-i)}\quad(i\le j).
  \tag{12}
$$
确实补坐标与主坐标之比下一步至多是当前比乘某个固定 $\rho''<1$，再加 $C\|A_{q_j}-A_*\|\to0$。该论证不要求 $q_j$ 的收敛速率。

对 $R=s_m N$、$N\ge1$ 和实 Schwartz 窗 $f$，记
$$
   S_j(f)=\left(\frac{s_j}{R}\right)^3
        \sum_i f(s_j i/R)(\tau_i U_j)(D^j),\qquad
   V_N(f)=N^{-3}\sum_i f(i/N)\tau_i h .
$$
有如下均方界，其中 $C_f$ 可取为一个固定 Schwartz 半范数乘常数，
$$
     \|\alpha_m^{-1} Y_R(f)-\alpha_m^{-1}S_m(f)\|_2
                       \le C_f N^{-1} .
     \tag{13}
$$
证明时先把微观窗权换成初始胞中心权，误差至多 $C_f s/R$，因为自旋绝对值一。再给定 $D^0$，按初始后验的条件协方差可和性，去掉条件均值以外的涨落付 $C_f(s/R)^{3/2}$。在第 $j$ 步，从 $S_j$ 到 $S_{j+1}$，先把每个细权换为相应粗胞中心权，误差至多 $C_f\alpha_j s_j/R$，固定 $b$ 的因子吸收入常数。这里用 $\|U_j\|_\infty\lesssim\alpha_j$ 和一阶导数的加权一致界。给定 $D^{j+1}$ 后的条件均值恰为 $S_{j+1}$。由 (2)，条件方差至多
$$
 C\|U_j\|_d^2\sum_i |w_i|^2
       \le C_f^2\alpha_j^2(s_j/R)^3 ,
$$
其中 $w_i$ 为换过的细权，第一步用可和卷积的 $\ell^2$ 界。按 $L^2$ 三角不等式求和，$(s_j/R)^{3/2}\le s_j/R$，再用 (12) 的 $\eta<1$。初始两项也可按同样方法吸收，常数允许依赖 $\alpha_0$。这证明 (13)。

固定 $N$ 后令 $m\to\infty$，$\alpha_m^{-1} S_m$ 的有限窗联合律及二阶矩收敛到 $V_N$ 在 $\nu_*$ 下的律与二阶矩，因为 (12)、字母律收敛和绝对可和的窗尾。$N$ 也可沿收敛到某个固定正数的序列变化。这个极限只涉及最近邻图。

### 非退化及尺度换算

在最近邻轨道上同样有 (12)–(13)，用 $\alpha_m^0$ 表示对应主坐标。由 (7) 及 $\|U_m\|_\infty\lesssim\alpha_m^0$ 可知 $Z_{s_m}\lesssim\alpha_m^0$。另一方面 $U_m/\alpha_m^0\to h$，$\nu_m\to\nu_*$，且 $\|h\|_{L^2(\nu_*)}>0$，所以由 $\|U_m\|_2\lesssim Z_{s_m}$ 得 $\alpha_m^0\lesssim Z_{s_m}$。对任意给定的非零非负窗 $p$，最近邻方差比 $\|Y_{s_mN}(p)\|_2/Z_{s_m}$ 趋于 $N^{-\Delta}\|X(p)\|_2$，其中 $\|X(p)\|_2>0$。代入 (13)，对所有充分大实数 $N$ 有
$$
  c_p N^{-\Delta}\le \|V_N(p)\|_{L^2(\nu_*)}
         \le C_p N^{-\Delta},\qquad
  \|V_N(f)\|_{L^2(\nu_*)}\le C_f N^{-\Delta}.
  \tag{14}
$$
下界用到 $\Delta<1$，从而 $N^{-1}=o(N^{-\Delta})$。

对任意一列 $R\to\infty$，先固定充分大的 $L$，选 $m$ 使 $N=R/s_m\in[L,bL)$，再取子列 $N\to N_\infty$。将 (13) 及 (14) 用到扰动轨道和最近邻轨道，在两端各用自己的 $p$ 标准差归一。由反三角不等式，对每组固定窗，两端与同一
$$
   \left(V_{N_\infty}(f)/\|V_{N_\infty}(p)\|_2\right)_f
$$
的二阶 Wasserstein 距离上极限至多 $C_{f,p}L^{\Delta-1}$。这里比较的是有限维向量；固定 $N$ 时读数有共同界，故弱收敛也给二阶输运收敛。任意子列都可如此再取，令 $L\to\infty$ 即得全实半径的全部有限维同律。

### 临界点识别及温和分布

上述主坐标在任何微观 Gibbs 选择下相同。取正边界无限体积态，其自发磁化为 $E_K[B_{s_m}]=E_K[U_m]$，绝对值至多 $C\alpha_m\to0$，故排除 $\beta>\beta_c(J)$。对自由态，若 $\beta<\beta_c(J)$，[Duminil-Copin 与 Tassion 的有限程锐性][sharp]给有限磁化率，从而 $\|Y_R(p)\|_2\le C_p R^{-3/2}$。但取 $N$ 固定充分大时，(13)–(14) 给 $\|Y_{s_m N}(p)\|_2\gtrsim_N\alpha_m\gtrsim b^{-\eta m}$，矛盾。这里 $K=\beta J$ 取任意正倍数分解，$\beta$ 因而必为 $\beta_c(J)$。

固定大 $L$，对 $N\in[L,bL]$ 用上述子列论证即有 $\|Y_R(p)\|_2\gtrsim_L\alpha_m$，且 $\|Y_R(f)\|_2\lesssim_L\alpha_m\sup_x(1+|x|)^6(|f(x)|+|\nabla f(x)|)$。故特征泛函在 Schwartz 原点等度连续，结合有限维收敛和核空间的 Lévy 连续性定理得 $\mathcal S'$ 弱收敛。零场自由态的 Wick 上盖对正窗可用，实窗用 $|f|$ 的绝对权控制；该权同样被快速衰减光滑正包络控制。例如取固定足够高次的 $(1+|x|^2)^{-4}$，(13) 的上盖只用有限权一阶估计，对此包络仍成立。于是任意固定阶联合矩一致可积，给出全部混合矩收敛。


## 实际温度导数与靶面

本节只在 $K_0$ 的最近邻模型上计算导数。沿用[规范热协向量][thermal]第 1、2 节的前件和取值约定，写 $p_u=P(1,u)>0$ 为热双臂尺度，$L_{\rm e}$ 为热泛函，$\varepsilon_x=\sigma_x\sigma_{x+e_1}$。用到的量为
$$
 L_{\rm e}(\varepsilon_x)=1,\qquad
 L_{\rm e}(F)=\lim_{r\to\infty}
 \frac{\operatorname{Cov}(F,\varepsilon_{re_1})}
      {\operatorname{Cov}(\varepsilon_0,\varepsilon_{re_1})},
 \qquad |L_{\rm e}(F)|\le C E|F|/p_u
 \tag{15}
$$
对半径 $u$ 内的局部 $F$ 成立。热泛函平移及立方不变，常数上为零。只需 $p_v/p_u\ge c(u/v)^\xi$ 对 $v\ge u$ 成立，某个 $\xi<3$ 即足够。由[热下幂 (1)][wedge]和[双臂乘积 (2)][product]可取 $\xi=1+2\gamma<3$。这里没用到更强的 $\xi<2$。对固定非零位移 $z$，由[双臂乘积 (1)][product]与 (15)，
$$
                     L_{\rm e}(\sigma_0\sigma_z)>0.
 \tag{16}
$$
确实分子可比于 $p_r^2 g_{|z|}^2/p_{|z|}$，常数允许依赖固定的 $z$。

对真实参考层 $j$，定义
$$
                 l_j([V])=p_{s_j}L_{\rm e}(V(D^j)).
 \tag{17}
$$
这是条件比空间上范数一致有界的线性泛函。把字母辅助随机数先积分掉后，大小 $l$ 的连通支撑项由 (15) 只付 $C(1+l)^\xi$ 乘其上确界。若 $[V]=0$，把边长 $N$ 盒外全部换成基准字母，对所有平移的变化之和取 (17) 的右端。内项贡献为 $N^3$ 倍所求量，边界项总误差为 $O_V(N^2)$，因为大小 $l$ 的项仅有 $O((N+l)^2l)$ 枚受影响，指数展开可求和。故 (17) 与密度代表无关。任一相容增量都由[解析分块 (4)][map]的字典序展开给出受控代表。

再用两条实际关系。
* 对读固定个胞的有界量 $F$，$L_{\rm e}(E[F\mid D^j])=L_{\rm e}(F)$。用 (15) 配远处短键，给定整张报告后与该键的协方差比任意幂衰减快，远处键条件均值外的余项因此可舍。报告后验的指数展开允许将 (15) 逐项取限，见[规范热协向量 (8)][thermal]。
* 一步的输入密度微分为 $[E(\sum_{u\in I_b} \tau_u V\mid D^{j+1})]$，另加因增益变化产生的本胞报告对数似然导数的条件投影。后者在给定细表和原自旋后均值为零，热泛函为零。这是[密度投影 (4)–(6)][project]在原格上的一步公式。故 $l_{j+1}DT(q_j)=b^3(p_{s_{j+1}}/p_{s_j})l_j$。

从 (3) 得 $l_0 Dq_0(K_0)k=s^3 p_s L_{\rm e}(F_k(0))$。逐层相乘，得到对任意固定有限步数 $m$ 的精确式
$$
 \boxed{\quad
 l_m\,D(T^m\circ q_0)(K_0)k
       =s_m^3 p_{s_m} L_{\rm e}(F_k(0)).
 \quad}
 \tag{18}
$$
所有导数都在未扰动的参考点取。邻近模型能够在图内运行的步数不要求事先一致。$s_m^3 p_{s_m}$ 至少按 $s_m^{3-\xi}$ 增长，$L_{\rm e}(F_{J_0}(0))=3$，故温度导数的范数必然增长。更一般地，若导数沿给定方向有界，该方向的单点热泛函必为零。

### 有限余维的解析方程

先假设 $DT(q_*)$ 没有单位圆谱，膨胀子空间维数为 $r$。这是假设，不是最近邻唯一性定理的推论。紧性使 $r<\infty$，(18) 又排除 $r=0$。局部稳定流形是解析图，给出解析方程 $\Psi(q)=0$，取值 $\mathbb R^r$，$D\Psi$ 满秩，零集上的点有向 $q_*$ 指数收敛的前向轨道。

为明确所取流形，将固定点移至零，写 $T(x)=Ax+N(x)$，$N(0)=DN(0)=0$。取稳定和膨胀投影 $P_s,P_u$ 及等价范数，使 $\|A_s\|,\|A_u^{-1}\|\le a_0<1$。选 $a_0<\rho<1$，给定小稳定坐标 $v$，求解
$$
 x_n=A_s^n v
    +\sum_{i<n} A_s^{n-1-i}P_s N(x_i)
    -\sum_{i\ge n} A_u^{n-1-i}P_u N(x_i).
$$
在 $\sup_n\rho^{-n}\|x_n\|$ 的小球上右边为一致收缩，因两核的加权几何和有限且 $DN$ 任意小。取复小球，迭代给关于 $v$ 的解析解。相同论证取 $\rho=1$ 时覆盖所有始终留在更小球中的实际轨道，反向求膨胀分量时有界末项趋零，故这些轨道也落在上述解析图中。沿图的导数由解析解在加权序列范数下求导得到，特别是有界的。取 $\Psi$ 为膨胀分量减此图函数。必要时再把起始 $s$ 向后移，使最近邻整条参考尾都在这一小球中。

定义
$$
   G(K)=\Psi(q_0(K)),\qquad
   \mathscr T(k)=L_{\rm e}(F_k(0)).
$$
由 (18)，$\ker DG(K_0)\subseteq\ker\mathscr T$，因此 $\mathscr T$ 是 $DG(K_0)$ 的行线性组合。先作一个可逆线性坐标变换，取 $DG_1(K_0)=\mathscr T$。只要 $K$ 充分近且 $G(K)=0$，第一项的结论即适用。这里无需对离开图的小扰动定义无限步轨道。

若 $r=1$，令 $K=\beta J$，由 $\partial_\beta G(\beta_0J_0)=3$ 得实解析函数 $\beta_*(J)$。对所有近邻非负核，前文已证 $\beta_*(J)=\beta_c(J)$，而且在可行方向 $h_1$ 上
$$
        D\beta_*(J_0)h_1
          =-\frac{\beta_0}{3}L_{\rm e}(F_{h_1}(0)).
 \tag{19}
$$
特别地，任一非零、非负长键方向的首阶温度校正严格为负。这个微分公式依赖靶面结论，不能当作无条件的临界温度微分定理。

若 $r>1$，取互不重复的长键轨道指示函数 $J_i$，$J=J_0+\sum_i t_iJ_i$。先只解 $G_1(\beta J)=0$，仍得到 (19) 的温度选值。令 $\mathcal H(t)$ 为其余 $r-1$ 个分量，定义列向量
$$
 v_i=\beta_0\,D G_{2:r}(K_0)
       \left(J_i-\frac{\mathscr T(J_i)}3J_0\right).
 \tag{20}
$$
若能选一组长键使 $0$ 在这些 $v_i$ 于 $\mathbb R^{r-1}$ 中的凸包内部，则存在一条带真正正长键的解析曲线命中。事实上可取 $w_i>0$ 使 $\sum_i w_i v_i=0$。有限维满秩使隐函数定理给 $\mathcal H(t)=0$ 上一条 $t_i(\tau)=\tau w_i+O(\tau^2)$ 的解析曲线。$\tau>0$ 小时全体被选系数均正，未选的轨道可全程置零。等价地，凸包条件可按任意非零线性泛函在列上取得两种严格符号来检验。若只有秩满而无正锥条件，隐函数给出的核可能含负键。没有证据表明 (20) 自动满足凸包条件。

还可允许单位圆谱，但要另假设最近邻参考尾本身指数趋近固定点。将全部非稳定模纳入 $P_u$。若实际衰减率为 $\rho_0<1$，选 $\rho$ 严格大于 $\rho_0$ 与稳定谱半径且小于一，取范数使 $\rho\|A_u^{-1}\|<1$。同一加权方程给强稳定图，(18) 与 (20) 仍适用，不能再用未加权小球中的有界性代替实际指数趋近。



## 不经热秩一的横截

这里给第二项中横截部分的独立证明。沿最近邻尾轨道记
$$
                 v_j=D(T^j\circ q_0)(K_0)k .
$$
对每个非零、非负、立方对称、固定有限支撑的键扰动 $k$，有
$$
                \limsup_{j\to\infty}\|v_j\|_\alpha^{1/j}
                         \ \ge\ b^{2-2\Delta}>1 .
 \tag{21}
$$
这已经排除一维靶面中的温度切向，不用 (15)–(18) 的热首项。这里仍需前文同一最近邻图表的条件递推、磁幂及磁场极限。胞宽取奇数，几何中心取格站，立方变换同时作用在报告字母上。取实际核时可从足够大的奇宽启动，$b$ 亦取奇数。

### 宏观窗给出的下界

取 $k(z)>0$ 的位移 $z$，$e=z/|z|$。记 $f_\pm$ 为两枚非负光滑概率窗，分别支在 $\pm e$ 附近的小球内，$f_-(x)=f_+(-x)$。用
$$
 W_R=Y_R(f_+)Y_R(f_-)/Z_R^2,\qquad
 H_R^\pm(x)=E[\sigma_xY_R(f_\pm)]/Z_R^2.
$$
则 $E|W_R|\le C$，$\|W_R\|_\infty\le C Z_R^{-2}$。在原点邻域，$H_R^\pm(x)$ 是某个光滑函数在 $x/R$ 的取值，其函数和一阶导数局部一致趋于
$$
        H^\pm(t)=c_X\int |t-y|^{-2\Delta} f_\pm(y)\,dy,
        \qquad c_X>0 .
$$
事实上平移后只需把 $R^{-3}\sum_y G(y)\delta_{y/R}/Z_R^2$ 作用到 $f_\pm(t+\cdot)$。正测度在紧集上的质量一致有界，由最近邻二点上盖即可；也可用包含该紧集的两窗卷积下界。任一模糊极限由 $Y_R/Z_R$ 的二阶矩唯一识别。具体地，将两测试的离散卷积在共同紧集上一致换成连续卷积，再用一枚测试近似单位质量。对测试的全部一阶导数同理，紧参数族给一致性。

四点换源给
$$
  \operatorname{Cov}(\sigma_x\sigma_{x+z},\sigma_y\sigma_w)
       \ge |G(x-y)G(x+z-w)-G(x-w)G(x+z-y)|.
$$
因为两个交叉配对各减去同一四点相交质量后非负，两项之和即左端。对 $y,w$ 按两窗求和并用三角不等式，得到
$$
  \operatorname{Cov}(\sigma_x\sigma_{x+z},W_R)
  \ge Z_R^2 |H_R^+(x)H_R^-(x+z)-H_R^-(x)H_R^+(x+z)|.
$$
极限中 $H^+(0)=H^-(0)>0$，沿 $z$ 的两导数符号相反、非零。故在 $x/R$ 足够靠近零处，右边至少 $c Z_R^2/R$。取支在该邻域内的非负非零 $\psi\in C_c^\infty$。由其余边的 GKS 非负性，
$$
 S_R=\sum_x\psi(x/R)\operatorname{Cov}(F_k(x),W_R)
                 \ge c_k R^2 g_R^2 .
 \tag{22}
$$

### 局部读数的两种代价

下文 $r$ 是某一层的胞宽。每个局域读数以该层报告为变量，支撑大小 $l$ 的分项在原格上只读中心附近 $C lr$ 内的自旋和辅助随机数。与 $W_R$ 配对时可先把辅助随机数积分掉。对翻号偶的读数 $F$，在中心处于 $\psi$ 的支撑或其固定小邻域时，用[普通偶混合][even]有
$$
 \big|\operatorname{Cov}(F,W_R)\big|
       \le C\|F\|_d\,g_R^2/g_r^2 .
 \tag{23}
$$
若 $F$ 还对过中心的一枚坐标站镜为奇，则[镜像奇混合][mirror]给
$$
 \big|\operatorname{Cov}(F,W_R)\big|
       \le C\|F\|_d\,(r/R)\,g_R^2/g_r^2 .
 \tag{24}
$$
按源码，$\mathrm{exists\_even\_exterior}$ 与 $\mathrm{exists\_even\_odd\_exterior}$ 对任意格站中心、满足固定分离倍率的半径和任意有限内外读数成立。两者用的磁化率密度比由[比值定理][ratio]的 $\mathrm{exists\_density\_ratio\_axial}$ 上盖于轴向二点比的固定倍数。分项可按对称性预先平均，再以 $C lr$ 作内半径，付固定多项式 $(1+l)^C$，由指数费用吸收。$lr$ 太大时直接用 $E|W_R|\le C$ 和指数尾。$r=1$ 时也可直接对原格局部密度作此估计。

### 带权密度的代表

给一个翻号偶、立方不变、指数局域的每胞密度 $U$。字母表上以 $o$ 作参考。写 $a^{\le p}$ 为按字典序保留到第 $p$ 站、其余用 $o$ 重置的表，$a^{<p}$ 类似。对 $U_P$ 的逐站增量
$$
 D_{P,p}(a)=U_P(a^{\le p})-U_P(a^{<p})\qquad(p\in P)
$$
求和即得 $U_P$ 减一常数。所有平移按发生增量的站 $i$ 归组。设 $\tau_i$ 表把根读数平移到 $i$，则第 $i$ 站的增量和为 $\tau_i([U](a^{\le0}))$。这是一个由 $[U]$ 唯一确定的密度代表。再将该运算在所有立方对称和自旋翻号下共轭平均，得到线性代表 $V([U])$，有 $[V(v)]=v$ 及 $\|V(v)\|_\alpha\le C\|v\|_\alpha$。相容性给第一个等式，第二个由重置表不增加所读支撑直接得。群作用若移动了基准字母，取变换前后的对数增量差即可。有限支撑外表先验证相容性，再由连续性和指数截断推广。

乘 $w_i=\psi(ri/R)$ 后仍按同一站 $i$ 归组，但原来的权是 $w_{i-p}$。对权差作一阶 Taylor 展开，得到相对于 $\sum_i w_i\tau_i V([U])$ 的两类余项，常数项在协方差下省去。

* 一阶项为 $-(r/R)\sum_{i,l}(\partial_l\psi)(ri/R)\tau_i B_l$。其中 $B_l$ 由 $\sum_{P,p}p_l \tau_{-p}D_{P,p}$ 随同整个公式作群平均，位移 $p$ 也随群一起变换。因此 $B_l$ 翻号偶且对坐标 $l$ 的镜为奇。$\|B_l\|_{d'}\le C\|U\|_d$，可取任意较小的 $d'>0$。
* 高阶项对每枚分项的上盖为 $C (r/R)^2 |p|^2\|U_P\|_\infty$，分项先作翻号平均便为偶。按 $|P|$ 截断，有关站数至多 $C(R/r+|P|)^3$。远离支撑的项只可能来自大 $|P|$，其代价按指数尾计。

由 (24) 控制第一类，(23) 控制第二类，得到
$$
 \left|\sum_i w_i\operatorname{Cov}
        \big(\tau_i(U-V([U])),W_R\big)\right|
 \le C \|U\|_d (R/r)^3(r/R)^2\,g_R^2/g_r^2 .
 \tag{25}
$$
同一估计适用于把细胞权改成所属粗胞的中心权，右端 $r$ 取粗胞宽，常数可依赖固定 $b$。事实上对一个粗胞内的位置 $u\in I_b$，展开 $\psi((ri+ru/b)/R)-\psi(ri/R)$，一次项的读数是 $\sum_{u\in I_b}(u_l/b)\tau_u U$，仍为翻号偶、$l$ 镜奇。初始把微观权换到固定宽 $s$ 时也如此。

### 逐层传递与矛盾

令 $M_j=\|v_j\|_\alpha$，$V_j=V(v_j)$。按[密度微分][project]及实际后验，有
$$
 \widetilde V_{j+1}
       = E\left[\sum_{u\in I_b}\tau_u V_j(D^j)+J_j
                               \ \middle|\ D^{j+1}\right],
 \qquad [\widetilde V_{j+1}]=v_{j+1}.
 \tag{26}
$$
$J_j$ 为本胞输出对数似然在增益方向的导数，$\|J_j\|_\infty\le C M_j$。给定原格和细表后，其均值为零，故直接与 $W_R$ 的协方差为零。$\|\widetilde V_{j+1}\|_d\le C M_j$ 来自逆后验的有界性。各密度翻号偶且立方不变。第零步改用 (3) 的密度，初始费用允许依赖固定 $s$ 和 $k$。

对支撑留在中心小区的读数，在 (26) 取条件期望时，和 $W_R$ 配对的误差至多
$$
             C M_j Z_R^{-2} e^{-c\sqrt{R/s_{j+1}}}
$$
每胞。这里直接在最近邻真实原格上，给定全张 $D^{j+1}$ 后用整胞后验屏蔽。隐藏状态包括该胞所有原自旋和较细的辅助记录。只要先给本胞原自旋与本胞 $D^{j+1}$，较细记录的剩余分布不读胞外。于是对距 $R/s_{j+1}$ 个粗胞的外部自旋仍有 (2) 所用的边界无关性。对 $V_j$ 先截去直径大于间距一小部分的支撑，余部逐项累加，$Z_R^{-2}$ 只来自外读数的一致范数。初始步相同。这里没有假设给定少量远处报告后仍有指数混合。

反设 $M_j\le C s_j^\kappa$，某个 $0\le\kappa<2-2\Delta$。由 (1) 及 $Z_s\asymp g_s$，可选 $\epsilon>0$ 使 $g_{s_j}^{-2}\le C s_j^{2\Delta+\epsilon}$ 且 $d_0=\kappa+2\Delta+\epsilon<2$。取
$$
               1/(3-d_0)<\theta<1,\qquad s_m\asymp R^\theta.
$$
从 (22) 起逐层换成粗权、按 (26) 投影，再按 (25) 换成 $V_{j+1}$。全部后验误差小于任意负幂，因为 $R/s_m$ 至少按固定正幂增长。其余误差除以 $R^2 g_R^2$ 的总上盖为
$$
              \frac C R\left(1+\sum_{j=0}^m s_j^{d_0-1}\right)=o(1).
$$
最后一层尚留 $\sum_i\psi(s_m i/R)\operatorname{Cov}(\tau_i V_m,W_R)$。用 (23)，除以 $R^2 g_R^2$ 后至多 $C R s_m^{d_0-3}=o(1)$。这与 (22) 矛盾，证明 (21)。

因此在余维一情形，$DG(K_0)$ 在温度方向上不为零，在任一非零非负键方向上也不为零。由正锥凸性，可统一取为正。只用这一节便可得临界温度的局部解析选择和沿正长键的一阶严格下降。式 (19) 中用短键协方差极限**读出具体系数**仍采用 (15)–(18)。


## 临界曲线和次大增长率

这部分不要求其余特征值都在单位圆内。利用两侧的实际变温模型，能消去**跨核临界差的最大增长方向**。结论包括比热窗口宽的变核同律和临界参数在最近邻点的展开。此处额外输入多于 (21)。

### 适用前件

1. 在同一张最近邻实际尾图内采用[规范热协向量 (7)、(10)–(15)][thermal]。写 $Q_i=T^i q_0(K_0)$，$\mathcal T_r=r^3p_r$，$\Lambda_i=\mathcal T_{s_i}/\mathcal T_s$。所需形式是有 $c>0$、$0<\vartheta<1$ 和一致有界并远离零的实协向量 $l_i$ 使
   $$
   \begin{aligned}
   L_{i,j}&=DT^{j-i}(Q_i),&
   l_j L_{i,j}&=(\Lambda_j/\Lambda_i)l_i,\\
   \|L_{i,j}\|&\le C\Lambda_j/\Lambda_i,&
   \|L_{i,j}|_{\ker l_i}\|&\le C\vartheta^{j-i}\Lambda_j/\Lambda_i,
   \qquad \Lambda_j/\Lambda_i\ge c b^{c(j-i)}
   \quad (i\le j).
   \end{aligned}
   \tag{27}
   $$
   $l_i$ 取 (17) 的未规范化版本。按固定局部密度 $v_*$ 规范化后的 $l_i/l_i(v_*)$ 在对偶范数中收敛，$l_i(v_*)\asymp1$。在所选图表使用此输入的依据是该稿先在真实原格、固定步数对称条件比上证明收缩 (14) 和分段拆分 (15)，重复固定段后才传到极限。实际只需增益为相同规则、仪器微分在随后步骤受[遗忘][memory]控制。该稿采用的自治规则与本页单图选择须落实在同一套报告上。若不采用此适配，(27) 就是本节独立列出的条件。
2. 最近邻齐次模型在 $\beta_0\pm t/\mathcal T_R$ 时，对每个正紧区间内的 $t$ 一致有
   $$
    \chi(\beta_0-t/\mathcal T_R)\le C R^3 g_R^2,\qquad
    M^+(\beta_0+t/\mathcal T_R)\ge c g_R .
    \tag{28}
   $$
   两项分别取自[升温][hot]和[降温][cold]的候选证明，$\chi$ 是无限总磁化率。这里只用量级，不使用近临界极限场的唯一性。
3. 对考虑的近邻有限程核，在各自精确临界自由态，使用[整盒比较](finite.md)所列的尺度及相对混合输入。具体只需存在 $\omega(N)\to\infty$、$\delta(N)\to0$，使对所有充分大 $r,N$ 一致有
   $$
   \frac{\|B_{Nr}\|_{2,K}^2}{\|B_r\|_{2,K}^2}
         \ \ge\ \omega(N)N^{-3},\qquad
   \left|\log\frac{\Pr_K(EF)}{\Pr_K(E)\Pr_K(F)}\right|\le\delta(N).
   \tag{29}
   $$
   $N$ 可限大奇整数，$E$ 是半径 $r$ 盒记录，$F$ 是半径 $Nr$ 以外记录，均要求正概率。第一条从[易感率增长 (4)][kacscale]和 $\|B_r\|_2^2\asymp r^{-3}\chi_r$ 得出，第二条用[接线臂][kacarm]及[全图样 (4)][pattern]。可取近邻有统一正下界、跨度固定、立方对称并满足站镜序的族，如 $J_t=J_0+t\mathbf1_{\{|z|_1=2\}}$，沿用有限程旧稿及其常数一致性的候选状态。特别不需要有限程核的热首项或其可微热坐标。

在 (27) 中传极限可得 $A=DT(q_*)$ 的简单最高特征值 $\lambda_t>1$ 与对偶 $\ell$。具体地，令 $\widehat l_i=l_i/l_i(v_*)$。一步除以规范化常数并代入 $v_*$，可知正数
$$
         c_i=(\Lambda_{i+1}/\Lambda_i)l_i(v_*)/l_{i+1}(v_*)
$$
收敛到 $\lambda_t=\ell A v_*$，其中 $\ell=\lim\widehat l_i$。于是 $\ell A=\lambda_t\ell$，任意定长的 $c_i$ 乘积传极限得 $\lambda_t>1$。用 $w-\widehat l_i(w)v_*$ 逼近 $\ker\ell$ 中的 $w$，(27) 给 $\|A^m|_{\ker\ell}\|\le C(\vartheta\lambda_t)^m$。故存在唯一 $e_t$ 满足 $A e_t=\lambda_t e_t,\ \ell(e_t)=1$，沿 $\ker\ell$ 解线性方程即可。写
$$
 \rho_2=r_{\rm sp}(A|_{\ker\ell}),\qquad
 y_t=\log_b\lambda_t,\qquad y_2=\log_b\max(1,\rho_2).
$$
有 $0\le y_2<y_t$。真实乘数满足对任意 $\lambda_-<\lambda_t$ 有 $\Lambda_j/\Lambda_i\ge c_-\lambda_-^{j-i}$，因规范化比的乘积仅余端点因子。

### 结论

设 $J$ 在上述族中趋向 $J_0$，$t=\|J-J_0\|$，$K(J)=\beta_c(J)J$。在 (27)–(29) 下，对任意 $y>y_2$ 可取 $\varepsilon,C>0$ 使
$$
      \|T^j q_0(K(J))-Q_j\|\le C t b^{yj}
                 \quad\text{只要 }t b^{yj}\le\varepsilon.
 \tag{30}
$$
所写各步都真实可行，且留在公共图内。因而 $J=J_R$ 若满足 $t_R R^y\to0$，在各自的临界点上有
$$
 \frac{Y_R^{K(J_R)}}{Z_R}\ \Longrightarrow\ X
 \quad\text{于 }\mathcal S',\qquad
 \frac{\|Y_R(p)\|_{2,K(J_R)}}{\|Y_R(p)\|_{2,K_0}}\longrightarrow1
 \tag{31}
$$
及全部混合矩收敛。这允许**同一最近邻磁化单位**。此外对每个非整数 $1<p'<y_t/y_2$，临界温度在最近邻点有截至 $\lfloor p'\rfloor$ 阶的实多项式展开，余项 $O(t^{p'})$。$y_2=0$ 时上限解释为无穷。线性项仍由 (19) 给出。这里的展开沿可行锥，不先假设邻域内的微分存在。

### 锥估计与终点匹配

以下把 (5) 后定义的固定点特征读数改写为 $h_*$，以 $h$ 表示最近邻逆温增量。

只需证 $y_2<y<y_t$。固定
$$
         \max(1,\rho_2)<\mu_0<\mu=b^y<\lambda_-<\lambda_t.
$$
写 $x=\ell(v)$，$w=v-xe_t$，取 $\ker\ell$ 上等价范数使 $\|A|_{\ker\ell}\|\le\mu_0$。取足够小的凸邻域 $\mathcal U$，对两条轨道在邻域内的差，锥 $\|w\|\le|x|$ 前向保持且 $|x|$ 至少按 $\lambda_-$ 放大；锥外下一步的 $\|w'\|$ 至多为 $\mu\|w\|$。这是把差分写成 $A$ 加小算子后立即得到的。复化后的两条轨道也适用。若末步的 $x$ 相同，期间任一非零差不可能入锥，故整段差范数至多按 $\mu$ 乘幂放大。仍取 $s$ 充分晚，使 $Q_i$ 留有共同余量。

令 $Q_i(h)=T^i q_0((\beta_0+h)J_0)$。在 $|h|\Lambda_m\le u$ 时，$u$ 为充分小的固定常数，
$$
 \|Q_i(h)-Q_i\|\le C |h|\Lambda_i,\quad
 \|Q_i(h)-Q_i-h\dot Q_i\|\le C|h|^2\Lambda_i^2
           \quad(0\le i\le m).
 \tag{32}
$$
这里 $\dot Q_i=L_{0,i}Dq_0(K_0)J_0$。把二阶余项用变常数公式求和，上盖为 $C|h|^2\Lambda_i(1+\sum_{j<i}\Lambda_j)\lesssim|h|^2\Lambda_i^2$，按 (27) 和小 $u$ 可闭合第一式的归纳。由 (18)、(27) 和 $\widehat l_m\to\ell$，
$$
   \ell(\dot Q_m)=3\mathcal T_{s_m}/l_m(v_*)+o(\Lambda_m)
                     \asymp\Lambda_m \qquad(m\to\infty).
$$
因此对每个足够小的非零标量 $x_m$，可选实 $h$ 同号，使 $\ell(Q_m(h)-Q_m)=x_m$，且 $|h|\Lambda_m\asymp|x_m|$。用两侧区间值与 (32) 即可。这里先定首层 $s$，所有常数可依赖于它。

现在固定小 $\varepsilon_0>0$，令 $m$ 是真实临界轨道 $P_i=T^i q_0(K(J))$ 与 $Q_i$ 之差首次达到 $\varepsilon_0$ 的时刻。终差仍至多 $C\varepsilon_0$，两轨均还在 $\mathcal U$。由[临界温度的格点比较](interpolation.md)及初始图解析性，$\|P_0-Q_0\|\le Ct$。若可取一列这样的首次离开满足 $t\mu^m\to0$，则 $m\to\infty$。从未入锥将使终差也趋零，故终差在锥内，$|x_m|=|\ell(P_m-Q_m)|\asymp\varepsilon_0$。依前段匹配 $Q_m(h)$。匹配后比较 $P_i,Q_i(h)$，终点热坐标完全相等，故
$$
  \|P_i-Q_i(h)\|\le C\mu^i(t+|h|),\qquad
  \sum_{i=0}^m\|P_i-Q_i(h)\|=o(1),
  \qquad
  \sum_{i=0}^m\|Q_i(h)-Q_i\|\le C\varepsilon_0 .
 \tag{33}
$$
用到 $\mu^m/\Lambda_m\to0$。取子列使 $h$ 同号，$P_m,Q_m(h)$ 收敛到同一 $Q'$，紧性由 $T$ 的较强指数上盖给出。$|h|\mathcal T_{s_m}$ 落在固定的正紧段中。

### 实际磁化在不同轨道间的传递

对于任一在 $\mathcal U$ 中运行至 $m$ 的轨道，仍有 (11)，$\alpha_i=\varphi(U_i)>0$，记 $h_i=U_i/\alpha_i$。在正锥截面上 $F\mapsto A_qF/\varphi(A_qF)$ 在等价范数下严格收缩，因其在 $q_*$ 处对补坐标的线性部分为 $\lambda^{-1}A_*|_{\ker\varphi}$，缩小邻域即可。它对 $q$ 以及 $\log\varphi(A_q F)$ 对 $(q,F)$ 皆一致 Lipschitz。对两条轨道依次迭代该收缩并求和，得
$$
 \|h_m-h'_m\|_d+
       \big|\log(\alpha_m/\alpha'_m)\big|
 \le C\left(\|K-K'\|+\sum_{i<m}\|q_i-q'_i\|\right).
 \tag{34}
$$
因此 (33) 的前两轨 $P_i,Q_i(h)$ 有几乎相同的末层 $h_m$，主坐标比趋于一。两者的主坐标都可比于 $g_{s_m}$，由 (33) 最后一式、(34) 和最近邻原临界轨道的主坐标比较。可以再抽子列使两份 $h_m$ 在 $\mathcal D_d$ 强收敛到同一 $h'$，因为 (4) 有一致较强指数上盖，(11) 给分母离零。

对 $P_m$ 的真实字母律，由 (29) 的相对混合，$Q'$ 有唯一 Gibbs 律。确实每个末层字母只读一个 $s_m$ 胞的原自旋及独立辅助随机数。内外报告事件先条件到原自旋，使 (29) 对任意两组字母报告仍成立。按固定编码的有限盒论证传到条件比极限，给任意 Gibbs 选择的相同远外表振荡上盖。因而对 $Q_m(h)$ 的任何实际 Gibbs 选择，末层字母也趋于这个唯一律。该律翻号对称。这里没对所有近 $q_*$ 的条件比假设唯一性。

若 $h>0$，在变温最近邻侧取正相。$M^+(\beta_0+h)/\alpha_m=E h_m$，左端由 (28) 有固定正下界。右端趋于零，因为 $h'$ 仍是奇函数，矛盾。

若 $h<0$，取大奇整数 $N$，$r=s_m$。在两侧分别记
$$
       H_{m,N}=N^{-3}\sum_{i\in I_N} (\tau_i h_m)(D^m).
$$
于是 $\alpha_m H_{m,N}$ 恰为 $B_{rN}$ 对整张末层报告的条件期望。两侧 $H_{m,N}$ 对固定 $N$ 有相同的极限二阶矩。变温最近邻侧由 (28) 和投影不增二阶范数，
$$
          E H_{m,N}^2\le
        \frac{\chi(\beta_0+h)}{(rN)^3\alpha_m^2}\le C N^{-3}.
$$
在真实临界核侧，硬立方恰可分成整胞，所以 (13) 的证明中所有换窗误差都为零。只加条件方差项并用 (11)，得
$$
       \|B_{rN}/\alpha_m-H_{m,N}\|_2\le C N^{-3/2}.
$$
又有 $\|B_r\|_2\ge\alpha_m\|h_m(D^m)\|_2\ge c\alpha_m$。最后一个下界可先令正锥窄，使 $h_m$ 在一致范数下接近 (5) 后定义的固定点特征读数 $h_*$，再令 $\mathcal U$ 小，利用 $\nu_*$ 唯一性及 $\|h_*\|_{L^2(\nu_*)}>0$。于是按 (29)，
$$
       c\omega(N)N^{-3}\le
           \liminf_m E_K(B_{rN}/\alpha_m)^2\le C N^{-3},
$$
取 $N$ 足够大矛盾。两种温度方向均已排除。

### 变核窗口

因此任一首次离开时刻 $m$ 必有 $t\mu^m\ge c_0>0$，常数与所取近核无关。在此前若某时刻 $i$ 尚未入锥，差至多 $Ct\mu^i$。若已入锥，直至离开前热坐标按 $\lambda_-$ 膨胀，故差至多 $C\varepsilon_0\lambda_-^{i-m}\le C' t\mu^i$。若永不离开，则非零差不能入锥。这证明 (30)。

取 $t_R R^y\to0$，$R=s_m N$，$L\le N<bL$。对每个固定 $L$，(30) 的误差和趋零，由 (34) 可把两份 $\alpha_m$ 的比换成一。两份 $h_m$ 都趋于不动点读数，两份末层字母律都趋于 $\nu_*$。对 $N$ 取收敛子列后用 (13)，除以最近邻单位 $Z_R\asymp_L\alpha_m$，在 $\limsup$ 中两端共同的误差上盖为 $C L^{\Delta-1}$，由 (1) 和 $\alpha_m^0\asymp Z_{s_m}$。送 $L\to\infty$ 得 (31)，紧性与混合矩同前。


### 临界温度在最近邻点的展开

取非整数 $1<p'<y_t/y_2$，可将 $\mu$ 取近 $\max(1,\rho_2)$，再使 $\lambda_->\mu^{p'}$。令 $z=J-J_0$，$u=\beta-\beta_0$，允许复小参数。起始取 $K=(\beta_0+u)(J_0+z)$。为用热坐标消去 $u$，可先走固定有限步再置为第零步。事实上 $\dot Q_i$ 的热分量 $\asymp\Lambda_i$，补分量是 $o(\Lambda_i)$。后者由 $DT(Q_j)\to A$ 和 $\|\dot Q_j\|\lesssim\Lambda_j$ 得到：把补分量用固定 $B=A|_{\ker\ell}$ 推进，误差为 $o(\Lambda_j)$；用 $\|B\|\le\mu_0<\lambda_-$ 求和即得。这一步保留原有的初始参数映射，经复合再重编号，不另行冻结。取足够晚的起点后，以 $x_0=\ell(q_0(K)-Q_0)$ 和 $z$ 作局部解析坐标，写
$$
                w_0=P(x_0,z),\quad u=U(x_0,z),\qquad
                \|\partial_{x_0}P\|\le 1/4.
$$
把 $q_j(K)-Q_j$ 写作 $x_j e_t+w_j$。在共同复小球内，
$$
 x_{j+1}=\lambda_t x_j+f_j(x_j,w_j),\qquad
 w_{j+1}=B w_j+g_j(x_j,w_j).
$$
$f_j,g_j$ 在零为零，Lipschitz 常数可以共同任意小，因为 $Q_j$ 从足够晚的时刻起都任意近 $q_*$。

给定终端 $x_m=0$，求解
$$
 \begin{aligned}
   x_j&=-\sum_{i=j}^{m-1}\lambda_t^{j-1-i}f_i(x_i,w_i),\\
   w_j&=B^j P(x_0,z)+\sum_{i<j}B^{j-1-i}g_i(x_i,w_i).
 \end{aligned}
 \tag{35}
$$
用 $\max_{0\le j\le m}\mu^{-j}\max(|x_j|,\|w_j\|)$ 的范数，两个和式的 Lipschitz 常数分别至多是非线性常数乘 $(\lambda_t-\mu)^{-1}$ 与 $(\mu-\mu_0)^{-1}$，初始项另付 $1/4$。故在 $\|z\|\le c\mu^{-m}$ 时，半径 $C c\mu^{-m}$ 的加权球上收缩，先选 $C$ 大再选 $c$ 小。得到解析解 $u_m(z)$。取真实临界参数 $u_c(z)=\beta_c(J_0+z)-\beta_0$ 时，(30) 保证相同范围内的真实轨道都留在公共锥估计区，必要时缩小 $c$。

对同一 $z$，两枚不同的初始温度对应之差已经在热锥内，因 $\|\partial_{x_0}P\|\le1/4$。既然终差有界，初差至多 $C\lambda_-^{-m}$。因此
$$
 \begin{aligned}
 |u_{m+1}(z)-u_m(z)|&\le C\lambda_-^{-m}
                    &&(\|z\|\le c\mu^{-m-1},\ z\text{ 可复}),\\
 |u_c(z)-u_m(z)|&\le C\lambda_-^{-m}
                    &&(\|z\|\le c\mu^{-m},\ z\text{ 可行}).
 \end{aligned}
 \tag{36}
$$
令 $k=\lfloor p'\rfloor$，$a_m=u_{m+1}-u_m$。按 Cauchy 公式，$a_m$ 的 $j$ 阶齐次项在单位球的上盖为 $C_j\lambda_-^{-m}\mu^{jm}$，$j\le k$ 时可和。取 $m$ 使 $\|z\|\asymp\mu^{-m}$ 且 $\|z\|\le(c/2)\mu^{-m}$。在 $u_0$ 的 Taylor 多项式上加全部 $a_i$ 的 $k$ 阶以下及第 $k$ 阶齐次项，得到所求实多项式。$i\ge m$ 的项在该点的尾和是 $O(\lambda_-^{-m})$，$i<m$ 的高阶余项总和至多
$$
 C\sum_{i<m}\lambda_-^{-i}(\mu^i\|z\|)^{k+1}
                \le C'\|z\|^{p'}
$$
因为 $\lambda_->\mu^{p'}$。与 (36) 合用即证。

由 (35) 微分，沿 $u_m$ 曲面的终端条件比导数至多 $C\mu^m$。在原始未重编号的起点用 (18)，热泛函必须为 $O(\mu^m/\Lambda_m)$。令 $m\to\infty$ 得 (19)。这给的是临界曲线在最近邻基点的导数和 Taylor 余项，不声称所有邻近点都有同样阶数的局部展开。

### 与固定核目标的差距

若再用[非收缩谱识别][spectrum]的论文前件，$y_t$ 对应第一偶标量，$y_2$ 等于 $\max(0,3-d_2)$，$d_2$ 为第二枚按重数计的翻号偶、立方不变标量能量，若没有第二枚则取无穷。按[热幂上盖][thermal]中的 $p_R/p_r\lesssim (g_R/g_r)^2(r/R)^\delta$，$\delta>0$，有 $y_2<y_t<3-2\Delta$。因此 (31) 的确允许比朴素的 $t_R\chi_R^{\rm nn}\to0$ 更慢地收回长键。即使 $y_2=0$，(30) 也只允许每个固定 $y>0$，不会自动处理固定正 $t$。若要消去收缩到零的限制，仍须有非热方向的稳定性、(20) 的正锥命中，或另一种控制整个轨道的机制。


## 容许边际方向的固定核结果

本节回到 (21)，不采用 (27)–(29)。在翻号偶、立方不变、相容条件比空间上假设 $A=DT(q_*)$ 具有以下分解。

* 唯一严格膨胀方向组成一维空间 $E_u$。记其乘数为 $\Lambda$，$|\Lambda|>1$。
* 单位圆上只允许半单特征值 $1$，中心空间 $E$ 有限维。其余为稳定空间 $E_s$。

下面给出三个充分条件。每项都使所有足够近的铁磁核在自身临界点满足全实格距归一场同律。

1. 若 $\dim E=1$，最近邻实际条件比尾 $Q_j\to q_*$ 不按指数收敛，即不存在 $C<\infty,\rho<1$ 使 $\|Q_j-q_*\|\le C\rho^j$。
2. 令 $f$ 为下述解析中心漂移。若 $E$ 具有某个欧氏内积，且存在 $c>0$ 使每个充分小 $x\ne0$ 有 $f(x)\ne0$ 和 $\langle x,f(x)\rangle\le-c|x||f(x)|$。
3. 在 $E$ 的零点附近有 $C^2$ 函数 $W$，零点是严格局部极大值，$D^2 W(0)=0$，$f$ 的零点孤立，且 $\|\nabla W\|\le C\|f\|$、$\langle\nabla W,f\rangle\ge c\|f\|^2$。条件在原点附近成立即可。

若最近邻磁振幅 $R^\Delta Z_R$ 不趋于正有限常数，则第 1 项中非指数条件必成立，见本节末尾。在一维中心且严格膨胀方向仅有热向时，振幅的这种失效反而足以推出局部跨核同律。这里不预设最近邻模型的实际中心维数或振幅分支。

### 只对热向作局部选择

移固定点为零，令 $\Pi$ 为中心投影。取 $V=E_s\oplus E_u$。按隐函数定理，存在局部解析的 $\psi:E\to V$、$\psi(0)=D\psi(0)=0$ 使
$$
       (1-\Pi)(T-I)(x+\psi(x))=0,\qquad
       f(x)=\Pi(T-I)(x+\psi(x)).
 \tag{37}
$$
以下用坐标 $x+\psi(x)+v+w$，$v\in E_s,\ w\in E_u$。取等价范数使稳定块 $B$ 满足 $\|B\|<1$。对充分小的球和任给的小 $\epsilon>0$，坐标变换后满足
$$
 \begin{aligned}
    x' &= x+f(x)+r,\qquad |r|\le\epsilon(\|v\|+|w|),\\
    v' &= Bv+r_s,\qquad w'=\Lambda w+r_u,\\
    \|r_s\|+|r_u|&\le\epsilon(\|v\|+|w|+|f(x)|).
 \end{aligned}
 \tag{38}
$$
由 $D\psi(0)=0$ 和 $DT(0)$ 的分块得到，补坐标中要计入 $\psi(x)-\psi(x')$。

有一张局部 Lipschitz 图 $w=g(x,v)$，斜率至多 $C\epsilon$，包含所有充分小且始终留在该球的前向轨道。证明时对整个变换减去线性部分，把非线性部分在小球外按到闭球的径向截断延伸，得到全局 $C\epsilon$-Lipschitz 映射 $N$。写 $y=(x,v)$，$B_c=I_E\oplus B$。给定 $y_0$，在 $\sup_{n\ge0}a^{-n}(\|y_n\|+|w_n|)$ 有限的序列空间求
$$
 y_n=B_c^n y_0+\sum_{j<n}B_c^{n-1-j}N_c(y_j,w_j),\qquad
 w_n=-\sum_{j\ge n}\Lambda^{n-1-j}N_u(y_j,w_j),
 \quad 1<a<|\Lambda|.
$$
两和的 Lipschitz 常数总计至多 $C\epsilon((a-1)^{-1}+(|\Lambda|-a)^{-1})$，故为收缩。令 $g(y_0)=w_0$，第二式给斜率估计。移位后仍是同一延伸映射的解，所以图前向不变。任何始终在小球内的真实轨道有界，故反推膨胀分量时末项趋零，也满足该式。这里只用截断映射选图，以下要证明所选解始终位于截断不生效的区域。

初始温度参数可横截这张图。事实上选 $1<\mu<\min(|\Lambda|,b^{2-2\Delta})$，由 (21)，真实最近邻轨道的温度导数最终落入任意窄的膨胀锥。否则，在 $Q_j$ 足够靠近 $q_*$ 以后，锥外的中心稳定分量至多按 $\mu$ 放大，且膨胀锥向前保持；这同 (21) 矛盾。可先走固定有限步，在该步以后的参数映射 $(\beta,J)\mapsto(x,v,w)$ 仍是解析的。局部把 $\beta$ 换成 $w$ 作为参数，使 $(x,v)$ 对 $w$ 的 Lipschitz 常数小于一。于是
$$
                 w=g(x(w,J),v(w,J))
$$
在最近邻解附近有唯一连续解，由收缩定理即得。对每个充分近的 $J$，在该固定步选出的点都落在图上，且趋近同一步的最近邻点。

### 图上的漂移控制

在图上还有
$$
          |w|\le C\epsilon(\|v\|+|f(x)|).
 \tag{39}
$$
只需证 $v=0$ 的情形，再用图斜率。取 $(x,0,g(x,0))$ 作一步，由 (38) 及图不变性，
$$
  |(\Lambda-1)w|
     \le C\epsilon(|x'-x|+\|v'\|)+\epsilon(|w|+|f(x)|)
     \le C'\epsilon(|w|+|f(x)|),
$$
吸收即可。因而图上
$$
 \begin{aligned}
  x'&=x+f(x)+r,\quad |r|\le C\epsilon(\|v\|+|f(x)|),\\
  \|v'\|&\le \rho\|v\|+C\epsilon|f(x)|,\qquad \rho<1 .
 \end{aligned}
 \tag{40}
$$

第 2 项的条件给 $|x+f(x)|\le|x|-(c/2)|f(x)|$，因为 $f(x)=o(|x|)$。用 (40) 并取小 $\epsilon$，$|x|+\|v\|$ 每步下降至少 $c'(|f(x)|+\|v\|)$。充分近的图上初值因而始终留在小球且趋零。第 3 项则用 $W(x)-\|v\|^2$。Taylor 公式和 (40) 给每步增加至少 $c'(|f(x)|^2+\|v\|^2)$。在中心的任意固定小闭环带上，$W$ 与极大值相隔正数。取小水平邻域并利用 (40) 排除一步跨出该环带，便得到相同结论。两项均可在足够晚的固定步作温度选择。由 (11)–(14) 及临界点识别得到局部普适性。

当 $\dim E=1$ 时，若 $f$ 恒为零，(40) 使 $v$ 指数衰减，$x$ 收敛且尾差也指数小，和第 1 项假设矛盾。否则 $f$ 在零点两侧的充分小半区各有固定严格符号。区域 $\|v\|\le|x|$ 前向严格保持，除原点外 $x$ 不改号，因为 (40) 给 $|x'|\ge(1-C'\epsilon)|x|$、$\|v'\|\le(\rho+C'\epsilon)|x|$。若最近邻轨道永在其外，$\|v\|$ 就按严格几何比衰减，其余坐标同样指数小。若落在向外侧，即 $x f(x)>0$，则 $|x|-\|v\|$ 严格增加，不能趋零。故非指数收敛的最近邻轨道必在足够晚处落入向内侧 $xf(x)<0$ 的锥内部。此处 $|x|+\|v\|$ 同第 2 项一样严格下降，整个小锥是吸引区。固定这一时刻作热向选择，所有充分近的核仍落在同一吸引区。这证明第 1 项。

### 快轨道与纯幂

若 $\sum_j\|Q_j-q_*\|<\infty$，(12) 的补方向收缩递推给 $\sum_j\|U_j/\alpha_j-h\|_d<\infty$，所以 $\sum_j|\alpha_{j+1}/\alpha_j-\lambda|<\infty$。故 $\alpha_j/\lambda^j$ 趋于正有限常数。还需证明 $Z_{s_j}/\alpha_j$ 收敛。它已在正紧段内，由 (13)，对每个固定 $N$，
$$
  \limsup_{j\to\infty}
   \left| Z_{s_j N}/\alpha_j-\|V_N(p_0)\|_{L^2(\nu_*)}\right|
                                      \le C/N.
$$
由 (1)，$Z_{s_j}/\alpha_j$ 的上、下极限之差至多 $2C N^{\Delta-1}$，送 $N\to\infty$ 即得收敛。再用 (1) 对 $[1,b]$ 上的倍率换元，得到 $R^\Delta Z_R$ 的正有限全极限。特别指数趋近必有该性质。

若两边轨道都以可和误差趋于同一 $q_*$，则还可把 (13) 中两边主坐标之比换成同一个正有限极限。沿任意 $R=s_m N$、$L\le N<bL$，先固定 $L$ 取极限，再送 $L\to\infty$，得到两边纯幂振幅之比收敛到该常数。因而在前文双曲余维一的谱前件下，所有充分近的非负核都有纯幂定标，整体振幅允许依核改变。

[letter]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-c4-07-radial-comparison/channel/letter.md
[iteration]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-c4-07-radial-comparison/channel/iteration.md
[gain]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-c4-07-radial-comparison/flow/gain.md
[memory]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-c4-07-radial-comparison/flow/memory.md
[fixed]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-c4-07-radial-comparison/flow/fixed.md
[lift]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-c4-07-radial-comparison/spectrum/lift.md
[analytic]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-c4-07-radial-comparison/flow/analytic.md
[map]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-c4-07-radial-comparison/flow/map.md
[project]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-c4-07-radial-comparison/spectrum/project.md
[signed]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/higher/signed.md
[local]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/transport/local.md
[rank]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/rank.md
[product]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/product.md
[wedge]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/wedge.md
[posterior]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261215-unique-cft/work/rigidity-posterior.md
[thermal]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261213-single-source-dynamics/work/thermal.md
[nn]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Model/UniqueLimit.lean
[angular]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Model/AngularEndpoint.lean
[hereditary]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Model/HereditaryLimit.lean
[cubeher]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Model/Report/Spatial/Hereditary.lean
[trajectory]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Model/Report/Spatial/Trajectory.lean
[neighborhood]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Model/Report/Spatial/Neighborhood.lean
[protocol]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Lattice/Report/Protocol.lean
[block]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Lattice/Report/Radial/Map.lean
[chart]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Model/Report/PolymerChart.lean
[hidden]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Lattice/Report/Polymer/Physical.lean
[reverse]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Lattice/Report/ReverseContract.lean
[center]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Model/Report/LinearCenter.lean
[sharp]: https://arxiv.org/abs/1502.03050
[even]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Lattice/Mirror/Infinite.lean
[mirror]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Lattice/Mirror/Mixing.lean
[ratio]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Lattice/Mixing/Ratio.lean
[hot]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261212-ising-cft-independent/mass.md
[cold]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261212-ising-cft-independent/cold.md
[kacscale]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/scale.md
[kacarm]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/bubble.md
[pattern]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/fk/mixing.md
[spectrum]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-c4-07-radial-comparison/spectrum/value.md
