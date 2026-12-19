# 小尺度一直靠近最近邻时，应力迹能否消失

本文给出一条有条件的局部普适性证明。新输入只问最近邻场的一个谱秩。旧稿的有限程场估计、应力和两场割线仍按候选数学稿采用，文末列出依赖，本文未形式化。主要新步骤是用**一个远磁对**控制近处的整个偶响应，得到对变核一致的单侧收缩式 (11)。另在原格补出了全尺度的一阶差分 (3)。

## 命题

取 [finite.md](finite.md) 的 $\mathcal J_{m,c,C}$，另要求对坐标键中镜亦有同侧不同点的差耦合非负。可令 $c\le1\le C$，$m\ge2$，核集记为 $\mathcal J$。本页的所有估计都在该类内各自的临界自由态，常数允许依赖 $m,c,C$。记 $\mu_{J,R}$ 为入口的 $X_{J,1/R}$ 的律，$X$ 为按同一 $p$ 规范的最近邻极限。只要求 $R$ 充分大使方差为正。度量 $d$ 在这些律的紧闭包上给出弱收敛，可用可数 Schwartz 测试的特征函数。

在 $X$ 上令 $\mathcal G_1$ 为单位球面任意薄开邻域的场资料之交，$D$ 为[径向传递][sphere]的能量算子。限制到 $L^2(\mathcal G_1)$ 中去均值、全场翻号偶且立方群不变的实子空间 $\mathcal H$。考虑

$$
     \tag{G}
     \dim \mathbf 1_{(0,3]}(D)\mathcal H\le1 .
$$

这包括端点 $3$ 并计重数。[最近邻全极限][nn]及[方差规范][nnp]只接收一个最近邻临界态。[球面源码][nnspace]在环境 $L^2$ 中取球内、球外闭子空间之交。由球壳 Markov 性及伸缩强连续性，这恰为上述开壳交空间。[低能源码][scalar]的 $\texttt{symmetricLevel}$ 取翻号偶和立方不变，$\texttt{symmetric\_primary}$、$\texttt{symmetric\_scalar}$ 在 $d\le3$ 给初级性和标量性。逐层有限维没有给出 (G)。本页**未证明 (G)**。

**条件结论。** 采用下述旧稿输入。若 (G) 成立，存在 $\epsilon>0$ 与 $R_0<\infty$，使

$$
     \tag{1}
     J\in\mathcal J,\quad
     R_1\ge R_0,\quad d(\mu_{J,R_1},X)<\epsilon
       \quad\Longrightarrow\quad
     \mu_{J,R}\longrightarrow X \quad(R\to\infty).
$$

同一 $R_1$ 的这些核还一致收敛，随之有全部 Schwartz 混合矩收敛。于是存在 $\delta>0$，对 $\|J-J_{\rm nn}\|_\infty<\delta$ 的全体 $J\in\mathcal J$，归一场同律。这包含对所有足够小而**固定**的 $t>0$ 取

$$
     J_t(z)=\mathbf1_{\{|z|_1=1\}}+t\mathbf1_{\{|z|_1=2\}} .
$$

半径阈值和邻域大小未定量化，不能据此取 $t=1$。条件 (1) 也可用于非微扰的核。满足全律同一的核在 $\mathcal J$ 中是相对开的，当前论证不保证相对闭。

证明在首次离开的极限上使用应力迹。若该极限在所有较小尺度靠近 $X$，则它的迹消失，故本身有尺度律。第二步用两份尺度协变场的割线排除不同的邻近固定场。这一步是必需的，单凭给定 $\epsilon$ 下的首次离开比较，即使能证明 $J\to J_{\rm nn},R\to\infty$ 的联合极限，也可能容许固定 $J$ 的极限随 $J$ 连续变化。

## 原格的精细镜像差分

写 $q_s=G(\lfloor s\rfloor e_1)$，$g_s=\sqrt{q_s}$，小于一时取一。采用 [Kac 场稿][field]、[镜像稿][vector]的格上输入及 [finite.md](finite.md) 的统一性，包括

$$
    \tag{2}
    c_1(r/s)^\gamma\le g_s/g_r\le C_1(r/s)^\alpha,\qquad
    \tfrac12<\alpha<\gamma<\tfrac34,\qquad 1\le r\le s .
$$

本节将镜像稿 (1)、(2) 中原先只对固定物理比例给出的精细上界推到**全部格距**。对坐标镜 $\theta$，点 $x$ 距镜高度为 $h>0$，镜上中点为 $o$。外端读最大范数距 $o$ 至少 $D_0$ 的自旋。对镜像奇的局部 $F$ 及外端任意 $H$，若 $F$ 还翻号偶取 $j=1$，一般取 $j=0$。则

$$
 \begin{aligned}
 \tag{3}
    \|\mathbf E[\sigma_x-\sigma_{\theta x}\mid\text{外端}]\|_\infty
       &\le Cg_{D_0} h/D_0,\\
    |\mathbf E[FH]|
       &\le C (g_{D_0}/g_r)^{1+j}(r/D_0)\mathbf E|F|\,\mathbf E|H| .
 \end{aligned}
$$

第二行中 $F$ 只读以镜上点为中心的 $r$ 盒。这里 $1/2\le h\le c_0D_0$，$1\le r\le c_0 D_0$，$c_0$ 为固定充分小常数。第一行允许外端按任何实场改权。

**证明。** 令 $L(D_0)$ 为第一行左端除 $g_{D_0}h/D_0$ 后在上述范围内的上确界。先把 $D_0$ 限于有界区间，则由正最近邻路和有限能量，它有统一有限上界。沿用镜像稿 (3)–(7)，以二幂 $B$ 分外片的距镜高度 $b$，单位带含半格。每带至多 $C D_0/B$ 片，单点内端无接线损失。令

$$
 \Delta(h,b,z)=G(|h-b|,z)-G(h+b,z)
    =\tfrac12\mathbf E[(\sigma_x-\sigma_{\theta x})
                          (\sigma_y-\sigma_{\theta y})],
$$

其中 $y$ 为外片相应点，$z$ 是切向位移。第一行左端的上盖是各带

$$
     Cg_{D_0}(D_0/B)^{1-\alpha}
                   \operatorname{Av}\Delta(h,b,z)/q_{D_0}
$$

之和。此处平均、中心移动、壳厚均取该稿 (5)–(6) 的口径。给定小常数 $\eta>0$，对 $B\ge\eta D_0$ 由该稿 (6) 的一次望远镜，合计至多 $C_\eta g_{D_0} h/D_0$。

其余带有 $|z|_\infty\ge c_2D_0$。取足够小的固定 $\lambda>0$，围绕两个镜上中点作半径 $\lambda D_0$ 的盒，二者相隔大于键程。若 $h>c_0\lambda D_0$，直接用正臂上盖得 $L$ 的常数界，故只须看 $h\le c_0\lambda D_0$。取 $\eta$ 足够小使 $b\le c_0\lambda D_0$。给定两盒外部，盒内独立，内端用 $L(\lambda D_0)$，外端仅用镜像稿 (2) 的原粗界。全盒外条件上盖也适用于两盒并之外的条件，由塔式性质即得。于是逐项有

$$
      |\Delta(h,b,z)|\le C q_{D_0}
           L(\lambda D_0)(h/D_0)(B/D_0)^\alpha .
$$

故

$$
     L(D_0)\le C_\eta+
         C L(\lambda D_0)
               \sum_{B<\eta D_0}(B/D_0)^{2\alpha-1}
        \le C_\eta+C'\eta^{2\alpha-1} L(\lambda D_0).
$$

$C'$ 不依赖 $\eta$。选最后系数小于 $1/2$，向小半径迭代即得第一行。在一般内外两片的高度 $a\asymp A,b\asymp B$ 上，两者都远小于 $D_0$ 时，对上面两个盒同时用精细界，故 $\Delta\le C q_{D_0} AB/D_0^2$。若 $B\gtrsim D_0$，原平均界已足够。把此界送回镜像稿 (7)，余和为

$$
       C\sum_{A\lesssim r,\ B\lesssim D_0}
         (r/A)^{1-\alpha}(D_0/B)^{1-\alpha}AB/D_0^2
         \le C' r/D_0 .
$$

再乘翻号偶时的一份普通臂即得第二行。$\square$

这项加强可单独使用。下面的应力迹证明在极限场上只需镜像稿的固定比例版本。

## 远磁对测出的方向

$Q_u$ 是最大范数盒，$\mathcal E_u$ 则记欧氏半径 $\ge u$ 的全部原格自旋资料，$P_u$ 为向 $\mathcal E_u$ 的条件期望。球面层 $\Sigma_u$ 取 $u\le |x|<u+2\sqrt3 m$，足以分隔。下面所有变量按真实零场态取内积。令

$$
       n=\lfloor s/8\rfloor,\qquad
       A_s=\frac{\sigma_0\sigma_{ne_1}-q_n}{q_n},\qquad
       V_s=P_s\operatorname{Av}_{\rm cube} A_s .
$$

$V_s$ 只读 $\Sigma_s$，中心化、翻号偶且立方不变，$\|V_s\|_\infty\le C$。确实对两站先各用半径 $n/4$ 的小盒向外预测，条件独立与全正臂给每条腿 $C g_s$ 的界。对整数 $R\gg s$ 置 $b=R e_1,\ d=-R e_1$，

$$
     B_R=\operatorname{Av}_{\rm cube}
            \frac{\sigma_b\sigma_d-G(b,d)}{q_R}.
$$

可把两磁腿分别在各自半径 $R/10$ 盒外取条件均值后相乘，中心化并作同样的归一化、平均，得到 $\widehat B_R$。它只读半径 $R/2$ 以外，$\|\widehat B_R\|_\infty\le C$，对半径 $R/2$ 内的任何测试配对不变。

令 $\beta_*=1+2\gamma<3$。有常数 $C_0,C_1,K$，使对 $s$ 充分大、任一 $U\gg s$，能选 $R\in[8U,C_0U]$ 满足

$$
 \begin{aligned}
 \tag{4}
    \langle V_s,B_R\rangle &\ge c(s/U)^{\beta_*},\\
    |\langle H,B_R\rangle|
       &\le C_1 k^{\beta_*}\|H\|_2\,\langle V_s,B_R\rangle
                   \qquad (K\le k\le U/(K s)).
 \end{aligned}
$$

第二行允许 $H$ 是任意支撑于 $Q_{2ks}$ 的翻号偶读数。下盖不需要微观转移谱。上盖的双臂拼接在下一节说明。

**行列式。** 对任意四端点，令两份独立自旋为 $\sigma,\tau$，在同异号域分别用双倍耦合 FK 实键，如[双域稿][sector]。记 $D'$ 为异号域，$E'$ 为同号域，避免与能量算子混淆。若 $S=(\sigma-\tau)/2,T=(\sigma+\tau)/2$，则

$$
 \begin{aligned}
    F(a,c;b,d)
      &=4\mathbf E[S_a T_c S_b T_d]\\
      &=4\Pr(a\leftrightarrow_{D'} b,\ c\leftrightarrow_{E'}d)
       =G(a,b)G(c,d)+\tfrac12\kappa_4(a,c,b,d).
 \end{aligned}
$$

两种 $b,d$ 顺序的 $F$ 之和是 $\operatorname{Cov}(\sigma_a\sigma_c,\sigma_b\sigma_d)$，差是两个跨端二点的行列式。因此

$$
 \tag{5}
   \operatorname{Cov}(\sigma_0\sigma_{ne_1},\sigma_b\sigma_d)
               \ge q_R |q_{R-n}-q_{R+n}|.
$$

对每个 $L\ge 8s$，用 (2) 选固定大 $C_2$ 使 $[C_2 L-n,C_2 L+n]$ 上的 $q$ 最大值不及 $[L-n,L+n]$ 上最小值之半。沿 $R$ 从 $\lceil L\rceil$ 求和至 $\lceil C_2 L\rceil$，望远镜给某个 $R$ 满足 $q_{R-n}-q_{R+n}\ge c(n/L) q_L$。结合 $q_L/q_n\ge c(n/L)^{2\gamma}$ 得 (4) 首行，取 $L=8U$ 即可。双端独立作立方平均时只保留平行项，其余由 GKS 非负，故至多损失固定因子。

## 双臂的使用范围

写

$$
 \begin{aligned}
   p_n(t)&=\Pr(0\xleftrightarrow{D'} Q_t^c,\ ne_1\xleftrightarrow{E'} Q_t^c),\\
   w_R(t)&=\Pr(b\xleftrightarrow{D'} Q_t,\ d\xleftrightarrow{E'} Q_t).
 \end{aligned}
$$

每臂止于首次跨过相应边界，固定格数的取整不影响后述比较。只需要 [两端稿][product] 第 (5) 式的**下半边**

$$
     \tag{6}
       F(0,ne_1;b,d)\ \ge\ c\,p_n(t)\,w_R(t)
                    \qquad (C_3 n\le t\le R/C_3),
$$

其中 $n,t,R$ 充分大。给出用法后说明此页所采用的有限程移植。无需全偶秩一、双臂极限比例或热临界指数。

首先对 $t\ge C_3n$ 另取 $R'$，在上节的望远镜中令 $L$ 为 $t$ 的充分大固定倍数。由 (5) 下盖，未归一的磁对协方差至少 $c q_t q_n(n/t)^{\beta_*}$。另一方面两种 $F$ 都要求内侧双臂事件，以及 $\pm R'e_1$ 各一枚走出该站半径 $R'/10$ 盒的实臂。先给出每枚小盒外的无号记录，用[双域稿 (2)][sector]的条件单臂上盖，得两项之和至多 $C p_n(t) q_t$。故

$$
     \tag{7}
                  p_n(t)\ge c q_n(n/t)^{\beta_*}.
$$

再令 $t=C_4ks$，$C_4$ 为大固定数。对 $H$ 先给定 $Q_{t/2}$ 外的记录，替换为厚边界上的条件预测，记为 $H'$。它仍翻号偶，$\|H'\|_\infty\le C\|H\|_2$，由[场稿 (2)][field]。对未平均的 $b,d$ 用

$$
 \operatorname{Cov}(H',\sigma_b\sigma_d)
       =\tfrac12\mathbf E[(H'(\sigma)-H'(\tau))
                            (\sigma_b\sigma_d-\tau_b\tau_d)] .
$$

展开第二括号为 $2(S_bT_d+T_bS_d)$。若某一外根的相应实簇未碰 $Q_t$，翻该簇即消去。交换两域的概率相同，故绝对值至多 $C\|H\|_2 w_R(t)$。而 (6)、(7) 及立方平均给 $\langle V_s,B_R\rangle\ge c k^{-\beta_*} w_R(t)/q_R$。合用得 (4) 第二行。注意 $R'$ 只用于估计 $p_n(t)$，真正外侧用同一枚 $B_R$ 控制所有固定 $k$。

**(6) 的有限程接口。** 这一步沿用工作稿的候选拼接法。此处补足依赖于最近邻几何的位置。比较常数只涉及 (2)、统一全正臂、内外接线、完整区 Harnack、$m$ 和最近邻键强下界。可先在有限自由宿主做后取极限。两域赋号及电流补边见[命中稿 (4)][hit]。跨到无穷再返回的误差由单站臂上盖消失。

* [双域局部厚度][sector]、[薄簇估计][thin]在 [Kac 共形接口][conf] 的“观测核和不同信号”一节已改为厚层。各格点与盒的上盖可条件于缓冲外全部无号记录。一条外出路径必碰 $m$ 层边界，扫描时先碰外 $m$ 层，再读盒内。因此事件 $p_n(t)$ 可在 $Q_{t+m}$ 内读取，事件 $w_R(t)$ 可在 $Q_{t-m}^c$ 读取。这些半径改变都在贴边的固定宽度中，不先假定倍径比较。
* [受限路径][domain]中把 $U=B_{Ls}$ 的外邻层换成 $B_{Ls+m}\setminus B_{Ls}$，决定首次到达的前缀仍在 $U$ 外。删簇后未达到相应允许范围边界的部分，仍用该稿 (3) 中的 $C\delta^\alpha$ 上盖，余量取至少 $d(x)/3$。覆盖和 $A^{n(x,y)}$ 的最大值吸收都只在 $s\gg m$ 时使用，小半径沿完整区中的最近邻路逐站强制。对给定域标，额外长键可指定为闭，其条件概率有一致正下界，所强制的开边只取有统一下界的最近邻。应用时另一条要求保持的路径在移动区外，所用固定比例缓冲远大于 $m$。
* [命中稿 (2)、(3)][hit]的收缩和未碰分量比较均为有限铁磁图恒等式。密度比支撑在厚边界，相应臂止于厚层。将内侧必要条件换成 $w_R(t')$ 时，所有局部估计盒与 $Q_{t'-m}^c$ 分开，因而原文逐盒条件及翻色仍保留该概率。对固定比例长的曲线用半径 $\delta t$ 的盒覆盖，所费上界仍为 $C\delta^{2\alpha-1}$ 乘双臂与两目标单臂的代价。管先选成正宽度再取格距充分小，可把避让范围增大 $2m$ 个格距。在这一步避免另一条管的是补实键以前的电流根，补边后只保留原路径，未要求整个实簇仍避开。
* 据此对 [分离稿 (2)–(5)][separation] 及[两端稿 (3)–(4)][product] 的向外、向内两次归纳，使用相同固定公比。记沿行进方向的双臂率为 $a_i$，避开对方锥并分别碰固定两窗的率为 $b_i$。先用受限路径得到 $b_{i+1}\ge c_0 b_i$。当 $a_i\ge\eta a_{i-1}$，薄簇界在中层给两枚质量各 $\gtrsim_\eta t^3g_t$ 的标记簇，所丢概率至多 $\eta a_{i-1}/4$。排除两标记相距 $<\rho t$ 的总费用至多 $C\rho^3 a_{i-1}t^6 q_t$，来自相反域单站臂的反向关联。因此有两枚相距固定比例的端点，其 $F$ 至少 $c_\eta a_{i-1}q_t$。按上一项避开对方管，移到新窗，得某个固定 $l\ge2$ 使 $b_{i+l}\ge c_\eta a_i$。取 $\eta<c_0$，在其余步用 $a_i<\eta a_{i-1}$，即有 $a_i\le C b_{i+l}\le C a_{i+1}$。初值由两枚分离的短单臂及受限延长给出。这里只要内根初距 $\asymp s\to\infty$ 和中间半径 $t\gg s$，不用推向内归纳到一站。接近起始端时以固定倍缓冲取代有限多层即可。
* [接合稿 (1)–(3)][join]的二访界、GHS 及拆外接线计价不要求最近邻。$B_{Ls}$ 外端点集合换为厚度 $m$ 的环，若外接线经禁止区才识别两端，其允许分量必穿过 $2Ls$ 附近厚壳。因薄簇估计及单站臂，穿越分量的数目有一致紧尾。故限制为 $M$ 个分量时所付仍至多 $2^{2(M+2)}$。先取 $M$ 固定使所丢概率小于给定的 $\epsilon$ 乘必要条件的概率，再按[两端稿 (5)][product]连接。具体地，内强事件到 $t/K_1$ 量级并限制在 $Q_{t/K_0}$ 内，外强事件到 $K_1 t$ 量级并限制在 $Q_{K_0t}^c$，$K_1\gg K_0\gg1$ 固定。二者截断损失均由单臂支付，相对混合保留联合概率 $c p_n(t)w_R(t)$。两域各有独立的几何管通往两个相隔的接合盒，所有管宽、缓冲均为 $t$ 的固定正比例。先延长四臂，再对一域作受限接合，另一域作全图接合。必要条件仅要求内外各自到达先前的两张厚层，概率至多 $C p_n(t)w_R(t)$，故取上述 $\epsilon$ 充分小保留正下界。这给出 (6)。

所有比例和有限次数的选择均先于 $s\to\infty$，全程没有用新增长键的最小正强度。

## 从最近邻球面传递到单侧收缩

沿任何 $s_i\to\infty,\ J_i\in\mathcal J$ 而 $\mu_{J_i,s_i}\to X$ 的列。对 $\Sigma_{s_i}$ 上的中心化、翻号偶、立方不变格函数 $F_i$，若 $\|F_i\|_2\le C$，可取子列和 $f\in\mathcal H$ 满足

$$
    \tag{8}
    \|f\|_2\le\liminf_i\|F_i\|_2,\qquad
    \limsup_i\|P_{ks_i}F_i\|_2\le\|k^{-D}f\|_2
                           \quad(k>1).
$$

同一子列可先对有限组 $F_i$ 取联合弱极限，对其固定实线性组合使用同一线性规则 $F_i\mapsto f$。这是 [薄层传递 (2)–(3)][spectrum] 的上界部分。说明变核时的用法。取 $F_i$ 与格场的联合极限 $(F,X)$，令 $f=\mathbf E[F\mid\mathcal G_1]$。对上极限取子列，以 $P_{ks_i}F_i$ 的单位向量为另一端读数。其支撑在 $\Sigma_{ks_i}$，可再取联合极限。正分离的两层由[端表比较][posterior]相对密度有界，故两端乘积的二阶矩一致有界。对开球壳用[一致有限观测 (4)][markov]，内端及外端均可含额外格函数，先按有限连续集分类再取带独立噪声的有限观测极限。两层之间两道开壳分别压向两端，按[径向稿][sphere]，在 $X$ 的 $L^2$ 中所得投影分别趋于球面投影。于是两端配对极限为 $\langle k^{-D} f,g\rangle$，$\|g\|\le1$。这一论证只用开球壳报告的统一逼近和**极限 $X$** 的径向传递。球壳覆盖取厚度 $2\sqrt3 m$，报告小盒自然边长趋于无穷，按 [Kac 共形接口][conf] 对厚板的处理，分离资料的全微观端表仍可用。对当前列不需要逐个 $J_i$ 有伸缩协变切线。

先不加 (G)。让 $U_i/s_i\to\infty$，按 (4) 选 $R_i$，在近端定义

$$
     \tag{9}
     \ell_i(F)=\frac{\langle F,B_{R_i}\rangle}
                         {\langle V_{s_i},B_{R_i}\rangle}.
$$

对 $\Sigma_{s_i}$ 上的有界二次范数组，若 $\ell_i(F_i)\to b$，则在上述联合极限中，$V_{s_i}\mapsto v$，对所有充分大固定整数 $k$ 有

$$
    \tag{10}
          |b-a|\le C k^{\beta_*}\|k^{-D}(f-a v)\|_2
                          \qquad(a\in\mathbb R).
$$

事实上先将 $F_i-aV_{s_i}$ 投到 $ks_i$ 外，对 $B_{R_i}$ 的配对不变。投影只读 $\Sigma_{ks_i}$，用 (4) 第二行及 (8) 即得。$\ell_i(V_{s_i})=1$，取 $F_i=0,a=1$ 可见 $v$ 在能量 $\le\beta_*<3$ 的投影非零。最近邻自身由轴二点正则变化可在这一段将 $\beta_*$ 的数值换成任一略高于 $1+2\Delta$ 的指数。因此即使不假设 (G)，低能空间也非空，且被两自旋对测到。

现在加 (G)。低能部分恰有一个实方向，其余能量至少 $\lambda_*>3$，若没有其余空间任选 $\lambda_*>3$。若 $\ell_i(F_i)\to0$，选 $a$ 使 $f-a v$ 的低能投影为零，令 $k\to\infty$，得 $a=0$。即 $f$ 在整个低能部分正交。选 $2^{3-\lambda_*}<q<1$。存在 $X$ 的场律邻域 $\mathcal U$、$s_0,C_5,K_*$，使 $J\in\mathcal J,\ s\ge s_0,\ \mu_{J,s}\in\mathcal U$ 时，任意 $U\ge K_*s$ 和 $\Sigma_s$ 上中心化、翻号偶、立方不变的 $F$ 满足

$$
      \tag{11}
     \boxed{
      8\|P_{2s}F\|_2
          \le q\|F\|_2+C_5(U/s)^{\beta_*}\|P_U F\|_2 .
     }
$$

若不存在这样的 $\mathcal U,s_0,C_5,K_*$，取邻域收缩至 $X$，其余三个常数同时趋于无穷的反例，归一到 $\|F_i\|_2=1$。右端第二项及 $P_{2s_i}$ 压缩性给 $(U_i/s_i)^{\beta_*}\|P_{U_i}F_i\|_2\to0$。用 $\widehat B_{R_i}$ 的有界性与 (4) 首行即有 $\ell_i(F_i)\to0$。按上段与 (8)，$\limsup 8\|P_{2s_i}F_i\|_2\le 2^{3-\lambda_*}<q$，矛盾。$\square$

取 $F=P_s Z$ 即可用于 $|x|<s$ 内任意有相应对称性的中心化 $Z$。真正用到最近邻律邻近的尺度只有 $s$。大半径 $U$ 不需在 $\mathcal U$，甚至不需要在某个已知同核吸引域附近。

## 从单侧收缩到极限场的尺度律

称 $Y$ 为变核极限，若有 $J_i\in\mathcal J$、$a_i\downarrow0$ 使 $\mu_{J_i,1/a_i}\to Y$。令 $Y_{[s]}$ 为 $Y(s\,\cdot)$ 经同一 $p$ 重定方差后的律。对每个固定 $s>0$，相应的 $\mu_{J_i,s/a_i}\to Y_{[s]}$，在 $s$ 的正紧段上一致。验证只需测试换元、二阶半范数一致有界、归一方差下界和 Wick 一致可积。变核极限类紧且对该操作封闭。

**候选引理。** 若 $Y_{[s]}\in\mathcal U$ 对所有 $0<s\le1$ 成立，则 $Y$ 有尺度律。

采用 [Kac 应力稿][stress]、[局部平移][translation]、[点插入 (1)–(2)][point] 的结论。下文 $P_u^Y$ 表给定 $\{|x|>u\}$ 的全部磁场资料。原点应力迹有中心化、翻号偶、立方不变的外部代表 $Z_s$，满足

$$
 \tag{12}
 \|Z_s\|_\infty\le C s^{-3},\qquad
 P_u^Y Z_s= Z_u\quad(u>s),\qquad
 Z_s\in\bigcap_{\epsilon>0}L^2(\mathcal F_Y(s<|x|<s+\epsilon)).
$$

这里没有使用 $Y$ 的尺度律或反演。简述三个条件如何兼容。先对紧支光滑张量窗按[分离插入 (1)–(4)][separated]得到壳代表，支撑及缓冲按 $s$ 缩放后的代价至多 $C$ 倍单位窗的 $C^2$ 范数。对任意可积外函数的配对，用分离的同心速度环逐次作平移 Ward 微分，代价每个固定阶至多 $C_j s^{-j}$。在单位长度逐轴将点质量写成紧支 $C^2$ 函数的四阶导数加光滑余项，得到缩点时在外部 $L^1$ 对偶范数中的极限，点的体积归一另给 $s^{-3}$。开壳条件独立使任一平滑插入给定外部后的代表只读任意薄的外侧开壳，穿越球面的零厚集合不影响场资料。取极限和塔式性质即得 (12)。[Kac 应力稿][stress]原文只取固定核，但在当前列上用同样证明，固定倍缩放仍为变核极限，所有带噪分离估计的统一性见下节。

对 $0<s<1$，取 $s<s'<1$，选中心化且具有相应对称性的有界连续柱函数 $A$，支撑在 $s<|x|<s'$。以相同磁窗在实现列上取 $A_i$，按各自均值中心化。对 $L\ge K_*s'$ 充分大，向 (11) 代入

$$
        F=P_{s'/a_i} A_i,\qquad U=L/a_i .
$$

通过固定外侧有界连续柱函数测试，得到

$$
   \|P_{2s'}^Y A\|_2\le\liminf_i\|P_{2s'/a_i} A_i\|_2 .
$$

大半径项需要相反方向。取半径 $L/2$ 到 $3L/4$ 间的开球壳 $O$，对 $\|P_{L/a_i}A_i\|_2$ 的上极限，取条件预测的单位向量 $G_i$ 与场的联合极限 $G,Y$。由 (8) 所用的有限带噪逼近，给定 $\mathcal F_Y(O)$ 后 $A,G$ 条件独立。故

$$
     \limsup_i\|P_{L/a_i}A_i\|_2
       = \mathbf E[AG]\le\|\mathbf E[A\mid\mathcal F_Y(O)]\|_2
       \le\|P_{L/2}^Y A\|_2 .
$$

零预测的情形直接成立。这里 $G$ 可能携带额外随机性，所需的只有 $\|G\|_2\le1$ 与上面的条件独立。先在固定壳内以 $A$ 逼近 $Z_s$，利用 (12) 及 $P_{s'/a_i}$ 压缩性，得到

$$
     8\|Z_{2s'}\|_2\le q\|Z_s\|_2+
       C_5(L/s')^{\beta_*}\|Z_{L/2}\|_2 .
$$

先令 $L\to\infty$，由 $\beta_*<3$ 末项趋零。再令 $s'\downarrow s$，由开外域资料递增及 (12) 得

$$
      (2s)^3\|Z_{2s}\|_2\le q\,s^3\|Z_s\|_2 .
$$

从任意小的二幂半径向外迭代，$q<1$ 与 $s^3\|Z_s\|_2\le C$ 迫使 $Z_s=0$，对更大半径用塔式性质。由平移不变性每个位置的分离迹插入为零。[迹判据 (6)–(8)][criterion] 以小环带内的同一奇磁首项处理每条腿，再用二点固定该系数，推出所有分离磁矩有同一尺度律。Wick 上盖排除碰撞接触项，得到整场尺度律。$\square$

## 变核的固定场孤立

仅靠 (12) 的结论仍可能有别的固定场。这里采用 [两 CFT 割线 (2)][secant]，说明其跨核用法。对所有开壳、平移及噪声输入，使用同一 $\mathcal J$ 的参数。固定一对非零非负分离光滑磁窗 $f,g$，在两个场上分别将 $\mathbf E[X(f)X(g)]$ 定为一。假设存在不同的变核尺度协变场 $Y_i\to X$。此时二点纯幂及固定倍率比给 $\Delta_i\to\Delta$。由 [Kac 共形接口][conf] 两边都有所需共形性。令 $P_i,Q$ 为一只单位开立方上 $W+Y_i,W+X$ 的报告密度，取

$$
   h_i=|\Delta_i-\Delta|+\|P_i-Q\|_{L^1(\Gamma)},\qquad
   T_i=h_i^{-1/8}.
$$

$W$ 是白噪声，$\Gamma$ 是纯噪声律。$h_i>0$，否则去噪、平移和同一伸缩律给全空间同律。固定报告域上的核强收敛给 $h_i\to0$。在 $|w|\le T_i$ 内两边均用 $e^{w\Delta}$ 折算，单位偏差至多 $\exp(T_i h_i)-1\to0$，有共同比较窗口。依[割线证明][secant]，存在非零

$$
       \tag{13}
       v\in\ker(D-3)\cap\mathcal H .
$$

这与 (G) 及 (10) 已给出的严格低于三的方向矛盾。

**所采用的前件。** 这里用 [两 CFT 割线][secant] 的第一、二节，不用其末节的单探针单射或任何同一原格轨道连通性。其证明依次比较两种模型在同一份白噪坐标上的局部对数密度增量，在所有单元、位置和截尾下取加权范数 $d_i$，$d_i\ge h_i$。归一差在固定报告盒上强预紧，由[局部作用][action]的两尺度交换给应力型点插入，外部预测为 $O(s^{-3}(1+|\log s|)^{32})$。在共同极限 $X$ 的径向传递中向两端读数，恰余能量三。若该插入为零，[割线积分式][tangent]给全部归一分离磁矩差为零。[强预紧][compact]和二点倍率比较给 $h_i=o(d_i)$，[局部检出][detect]使实现固定份额的增量也为 $o(d_i)$，与定义矛盾。这个非零步骤不能由单场迹消失代替。

对变核使用时有以下转接。

* [Kac 场稿][field]、[Kac 共形接口][conf]、[Kac 应力稿][stress] 的有号磁首项及本页 (2)、(3) 给分离核的共同上盖及一阶差分。局部报告在有界域上的密度和联合插入密度相对纯噪声强收敛，来自 Wick 包络的平方局部可积 $4\gamma<3$、离碰撞点的一致收敛及任意固定强度的双层指数矩。后者可用[分块证明][base]，同色盒的缓冲加宽 $m$。条件密度的正负次矩由小盒证明和任意实场比较取得。局部观测以某一份报告为输入时，计算后验的那一边仍是一枚固定核的实场重权。
* [跨缝屏蔽][strip] 取完整分隔层厚度 $2\sqrt3m$。在其 (2) 中 $H$ 厚的带容纳 $\asymp H/r$ 张互隔 $30r+O(m)$ 的厚层，每层仍由 $O((R/r)^2)$ 枚 $r$ 盒覆盖。跨缝站带扩大 $O(m)$ 使近缝站数至多 $C R^2(h_*+m)$，$h_*=rN^\beta\gg m$，原 (3) 的负幂仍成立。全外场密度比、分歧簇局部质量与错配高斯分部积分采用 [Kac 共形接口][conf] 同样的厚层版本。先固定窗口、观测长度及外域，再使两边实现列的微观格距各自足够小，故上述预算不需在给定微观格距上同时通过无穷多观测精度。
* [观测几何][geometry]、[条件提升][lift] 的变长度输入只要求每边在各自原格上有这些估计。高低报告之间的 Mehler 核对两模型相同，后验在每个模型内部计算。固定有界域时先取联合报告密度极限，之后传条件核及其统一密度上界，再按屏蔽力扩大外域。割线两端都已是连续场，不涉及同一微观平移相位。[加强范数][extension]、[降精度][transfer]、[整盒观测][observe] 和[全空间响应][outer] 的余下操作在这些报告律上进行。每条 $Y_i$ 自身可由一列不同核实现，在 $i$ 固定时先送其实现列到极限。所用常数只依赖共同的输入界，误差可在除以 $d_i$ 前取极限，不需任何 $i$ 一致的格距收敛速率。

这给出 (G) 下的孤立邻域 $\mathcal V$，其中变核尺度协变场只有 $X$。

## 首次离开的量词

取闭球 $\overline B_d(X,2\eta)\subset\mathcal U\cap\mathcal V$。若存在 $R_i\to\infty$，$\mu_{J_i,R_i}\to X$，但某个更晚半径达距离 $\eta$，取首次达到它的 $S_i\ge R_i$。半径连续性由 Schwartz 测试、正方差及真实格上换元给出。由 $X$ 的尺度律及正紧倍率一致性有 $S_i/R_i\to\infty$。再取 $\mu_{J_i,S_i}\to Y$。任意固定 $0<s\le1$ 在充分晚时均满足 $R_i\le s S_i\le S_i$，所以 $d(Y_{[s]},X)\le\eta$。按 (12) 和孤立结论，$Y=X$，与 $d(Y,X)=\eta$ 矛盾。

由否定量词，存在 $\epsilon>0,\ R_0<\infty$，凡 $R_1\ge R_0,\ d(\mu_{J,R_1},X)<\epsilon$，所有 $R\ge R_1$ 均在 $\eta$ 球内。对此类核取任意 $R_i/R_{1,i}\to\infty$ 的列，任一弱极限的所有固定反向倍率仍在闭 $\eta$ 球内，因此仍为 $X$。这证明 (1)，甚至允许入口尺度变化，只要求末尺度与入口尺度之比发散。混合矩由各阶一致可积性得到。

现在固定满足同律的核 $J_*$，特别允许 $J_*=J_{\rm nn}$。取一枚固定的 $R_1\ge R_0$ 使 $d(\mu_{J_*,R_1},X)<\epsilon/2$。由 [finite.md](finite.md) 的改键估计和临界点连续性，$\mu_{J,R_1}\to\mu_{J_*,R_1}$ 当 $J\to J_*$，于是得到核空间内的相对开放性。这里没有在整个核段上假设统一进入这个小球，故还不能沿那条段连续推到等权核。

## 另一个推论

(11) 也控制原格局部偶响应。设从 $s$ 到 $T$ 的全部倍径落在 $\mathcal U$，$Z$ 是 $s$ 球内任意中心化、翻号偶且立方不变的函数。令 $D_Z(t)=t^3\|P_tZ\|_2$，取 $T=2^j s$ 和 $U\ge K_*T$。展开 (11) 的几何级数得

$$
      \tag{14}
      D_Z(T)\le q^j D_Z(s)+
             \frac{C_5}{1-q}(T/U)^{3-\beta_*}D_Z(U).
$$

若 $P_U Z=0$，第二项为零。还可将这一条件放宽成一枚标量读数为零。

事实上若要共用一枚远测试，可用等权平均替代选点，令 $\overline B_U$ 为 $R\in[8U,8C_2U]$ 上 $B_R$ 的算术平均。由 (5) 对该区间求和，分母 $q_R\asymp q_U$，得 (4) 第一行对全部 $s\le U/K_*$ 同时成立。第二行逐个 $R$ 的证明只用 (6)、(7) 及非负性，故对平均也成立。对 (11) 的反证，把最后一项改成 $C_5(s/U)^{-\beta_*}|\langle F,\overline B_U\rangle|$ 仍有效，常数可增大。于是得到更强形式

$$
 \tag{15}
     \|P_T Z\|_2\le
         (s/T)^{3+\tau}\|P_s Z\|_2
           +C(U/T)^{\beta_*}|\langle Z,\overline B_U\rangle|,
     \qquad \tau=-\log_2 q>0 .
$$

对于两枚半径 $s$ 内的对称偶观测，只要用一次远端平均磁对将它们配平，余项对任意半径 $T$ 外读数的联合响应就多于体积一次严格幂。这个结论独立于固定场孤立步骤，不要求构造磁场律的导数。若轨道一直留在 $\mathcal U$，可逐 $U$ 用 $\operatorname{Av}_{\rm cube}A_s$ 的响应配平 $Z$。由 (4) 第二行（取一枚固定 $k$）系数一致有界，并有聚点。任取一聚点就有对所有 $T=2^j s$ 的同一余项界，且聚点唯一。若有两个不同聚点，(15) 相减会给 $V_s$ 的预测 $O_s(T^{-3-\tau})$，违反 (4) 第一行与 $\widehat B_R$ 的有界性。这个核上的热系数因而是由当前磁化场格律本身确定的。

### 原格磁矩的收益

对 [原格得分][score] 的格上版本，第一阶条件差分由 (3) 获得。其全域平移消去使用两个不同标签的差分，先在不相交的小盒取条件均值，故不需要格上反射正性。标签最近距离只有 $O(m)$ 时用 $|\sigma|=1$ 支付，小盒互不相邻改成留 $2m$ 格缓冲。孤立对和三标记的分级估计只用奇偶混合与 (3)，高斯错配屏蔽用厚壳版。因此[原格投影][projection]也可传递，得到其中的中心迹 $Z=T_r^{[N^{1/8}]}(0;I)$，$N=R/r\gg1$，$N\le(\log r)^A$ 时

$$
          (t/r)^3\|P_t Z\|_2\le C_A
                     \qquad(rN^{1/4}\le t\le RN^2).
$$

这里依照该稿 $P_t$ 的单层 Markov 性全换为 $\Sigma_t$。平移连续性用 (8) 所用的统一开壳逼近，中心反演奇且翻号偶的一阶偏移费用由 (3) 给 $C(r/t)^{1+2\alpha}$，因而按尺度仍可和。取 $U=RN^2$，若 $[rN^{1/4},R]$ 的各格律都在 $\mathcal U$，从任一 $rN^{1/2}\le t\le R$ 向小端回溯整倍径，用 (14) 得

$$
         (t/r)^3\|P_t Z\|_2\le C_A N^{-\zeta},
           \qquad 0<\zeta<\min\{\tau/4,2(3-\beta_*)\}.
$$

按 [伸缩导数 (2)][velocity]，每个固定分离构形的两点归一平滑 $n$ 点比 $C_n(\log R,\rho)$ 满足 $|\partial_{\log R}C_n|+|\partial_{\log\rho}C_n|\le C_A N^{-c_n}$，其中 $\rho\asymp N^{-2b_n}$，$c_n,b_n>0$ 独立于 $A$。该稿小环带的唯一共同系数用 [Kac 应力稿][stress] 的有号奇首项，或其 (2) 的行列式，以一枚固定距离的正磁窗作分母。分母是原始两点平均，有正下盖。任何单腿的小环带中心移到同一格点模板，取整只付 $O((\rho R)^{-1})$，在二点归一时共同系数相消。

因此对于从一个**统一有界入口半径**开始留在 $\mathcal U$ 的核，原格分离磁矩估计还能给出任意固定的对数负幂速度。确实，令 $N\asymp(\log R)^A$，$\rho=(\log R)^{-2A b_n}$，积分上述导数从 $\log R$ 到无穷花 $O((\log R)^{1-Ac_n})$。由 (3) 去窗只花 $O(\rho+(\rho R)^{-1})$。先定目标幂次，再取 $A$，即得该速度。这个附带论证采用 [原格得分][score] 至 [伸缩导数][velocity] 的候选推导，(1) 不依赖它。

**纯幂振幅。** 在 (1) 的核及其统一有界入口条件下，若接受这一附带论证，设 $\Delta$ 为最近邻场的磁维数，则有 $a(J)\in(0,\infty)$ 使对每个 $M<\infty$

$$
    \tag{16}
       q_R = a(J) R^{-2\Delta}\big[1+O_M((\log R)^{-M})\big].
$$

用固定分离构形 $0,2e_1$ 和参考对 $0,e_1$ 得 $q_{2R}/q_R=2^{-2\Delta}+O_M((\log R)^{-M-2})$，因为 (1) 已将分离核比的极限识别为最近邻的值。对 $L(R)=\log(R^{2\Delta}q_R)$，从任意充分大实数 $R$ 开始望远镜，$\lim_j L(2^j R)$ 存在且与 $L(R)$ 的差一致为 $O_M((\log R)^{-M-1})$。此极限不依赖于 $R$，因为对每个固定的 $R,R'$，按 (1) 与分离核收敛，$q_{2^j R'}/q_{2^j R}\to (R'/R)^{-2\Delta}$。取指数得 (16)。固定入口上界时 $a(J)$ 一致有正常数上下界，且由固定尺度连续性和一致极限而连续。这个振幅可随核而变。

特别地，任一非零非负 Schwartz 参考窗 $p$ 还满足

$$
  R^{2\Delta-6}\operatorname{Var}M_{J,1/R}(p)
    \longrightarrow a(J)
       \iint p(x)p(y)|x-y|^{-2\Delta}\,d^3x\,d^3y .
$$

此处用分离二点核在单位轴距归一后的收敛和 (2) 的可积包络即可。对每个固定的分离点组，$R^{n\Delta}$ 乘原格 $n$ 点矩的极限等于 $a(J)^{n/2}$ 乘单位二点振幅的最近邻分离矩，误差也小于任意对数负幂。式 (16) 用了 (G) 及额外速度估计，单从归一全极限不能推出。

[nn]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Model/UniqueLimit.lean#L29
[nnp]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Model/Tangent.lean#L74
[nnspace]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Conformal/Radial/Space.lean#L28
[scalar]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Conformal/Radial/ScalarLevel.lean
[field]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/field.md
[vector]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/vector.md
[stress]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/stress.md
[conf]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/conformal.md
[sector]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/box/sector.md
[thin]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/box/thin.md
[domain]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/domain.md
[hit]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/hit.md
[product]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/product.md
[join]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/join.md
[separation]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/separation.md
[posterior]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/box/posterior.md
[markov]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/box/markov.md
[spectrum]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/shell/spectrum.md
[score]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/shell/score.md
[projection]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/shell/projection.md
[velocity]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/shell/velocity.md
[sphere]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/radial/space.md
[base]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/field/base.md
[point]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/local/point.md
[translation]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/local/translation.md
[separated]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/stress/separated.md
[criterion]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/stress/trace.md
[strip]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/choice/drift/strip.md
[secant]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/choice/drift/secant/curve.md
[action]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/choice/drift/secant/action.md
[tangent]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/choice/drift/secant/tangent.md
[compact]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/choice/drift/secant/compact.md
[detect]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/choice/drift/secant/detect.md
[geometry]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/choice/drift/secant/geometry.md
[lift]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/choice/drift/secant/lift.md
[extension]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/choice/drift/secant/extension.md
[transfer]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/choice/drift/secant/transfer.md
[observe]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/choice/drift/secant/observe.md
[outer]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/choice/drift/secant/outer.md
