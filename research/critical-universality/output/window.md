# 只用最近邻预测的跨核窗口

取 $R=a^{-1}$，$Q_s(x)=x+[-s,s]^3\cap\mathbb Z^3$（即先取格立方再平移），$A(z)=\mathbf1_{\{|z|_1=1\}}$，$K_0=\beta_c(A)A$，$\nu$ 是其临界无限自由态。记 $g_s=\sqrt{\nu(\sigma_0\sigma_{\lfloor s\rfloor e_1})}$，半径小于一时按一计。$S_R$ 是 $p$ 窗在 $\nu$ 下的标准差。

**结果。** 设 $K_R$ 是零场耦合，跨度有共同上界 $m$，$\delta_R=\sup_x\sum_y|K_R(x,y)-K_0(x,y)|$。对任意 $K_R$ 的无限体积 Gibbs 态 $\mu_R$，下述条件足以使 $Q_{MR}$ 内**整张自旋表**的分布与 $\nu$ 的总变差趋零，对每个固定 $M<\infty$ 成立。磁化场除以 $S_R$ 或自身在 $p$ 窗的标准差均有题设极限，全部 Schwartz 混合矩共同收敛。扰动可以非平移不变，下面的比较只要求参考模型是最近邻。

令 $\mathcal E_{s,x}$ 为 $Q_s(x)$ 外的自旋，令 $\rho(s)$ 是下式在 $|z|_\infty\le m$、$z\ne0$ 上的最大值
$$
 \left\| E_\nu(\sigma_0\sigma_z\mid\mathcal E_{s,0})
                  -\nu(\sigma_0\sigma_z)\right\|_\infty .
$$
在固定的 $s\le 64(m+1)$ 取上盖 $2$。令半径和均取 $1,2,4,\ldots$。充分条件是
$$
 \boxed{\quad \delta_R W(R)\longrightarrow0,\qquad
 W(R)=R^{3/2}\sum_{s\le R}s^{3/2}\rho(s).\quad}                         \tag{1}
$$

* 只用最近邻的偶观测混合界 $\rho(s)\lesssim g_s^2$，得到 $W(R)\lesssim \chi_R=\sum_{Q_R}G_0$。因而 $\delta_R\chi_R\to0$ 足够。
* 采用下述最近邻热谱输入，记 $E$ 为非真空最低翻号偶能级，$\Delta$ 为自旋维数。对每个 $\epsilon>0$ 有 $W(R)\lesssim_\epsilon R^{\max(3/2,3-E)+\epsilon}$。因 $E>2\Delta$ 且 $2\Delta<3/2$，这比 $\chi_R=R^{3-2\Delta+o(1)}$ 给出严格幂的改进。此处采用近期预印本中的数学论证，未作独立全链复核。
* 对 $J_t=A+tB$，$B\ge0$ 固定有限程、对称，$B(0)=0$，取 $K_R=\beta_c(J_{t_R})J_{t_R}$。由[临界曲线夹逼](../work/interpolation.md)式 (1)–(2)，$\delta_R\le C_B t_R$。因而 (1) 给出使用**各自精确临界点**的比较，包括 $B=\mathbf1_{\{|z|_1=2\}}$。这还要求 $t_R\to0$，不能代入固定的 $t=1$。

## 参考模型的输入

需要以下两种不同的外部估计。

1. 零外场临界 $\nu$ 下的局部偶预测 $\rho$。对每个给定的格面图样，内部条件期望由最近邻条件核决定。由于有限图样都有正质量，上确界控制任意给定的边界。$\rho\lesssim g^2$ 见 [Huang v2 定理 14.12](https://hexagonmath.org/2612.02399v2)，取 $j=0$ 和任意外部图样。加强版用 [Goel 推论 3.3](https://hexagonmath.org/2612.03280v1) 在临界点所得二次范数 $C_\epsilon s^{-E+\epsilon}$。先把局部量投到半径 $s/4$ 的外部，所得量只读紧邻的一层。再投到 $s$ 外时，由固定比例内外密度上界，二次范数换成上确界只损失一个常数。$E>2\Delta$ 的论证见该稿 §3.1。这里不需它对非临界点的推广、热律或第一能级的单重性。
2. 任意外加钉扎下，支撑在半径 $u$ 的盒内的有界函数 $f$，改变距盒心 $r\gg u$ 以外的记录，期望振荡至多 $C(u/r)^\alpha\|f\|_\infty$。这里 $1/2<\alpha<1$。对固定比例也有常数上盖。此项来自 [Huang v2 推论 14.10](https://hexagonmath.org/2612.02399v2) 的条件赔率及 $g_r/g_u\lesssim (u/r)^\alpha$，允许先钉住其余任意位置。严格滑动幂还有 $g_r/g_u\gtrsim(u/r)^\gamma$，$\gamma<3/4$，可用 [Lean 原格定理](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Lattice/BubbleFinal.lean#L34)。

由第二项和最近邻性，固定边界下 $Q_L$ 内的临界分布投到 $Q_r$，$L\gg r$，相对于 $\nu$ 的密度在 $\exp(\pm C(r/L)^\alpha)$ 之间。最近邻两点比较及滑动幂还给 $S_R\asymp_p R^3g_R$，$\chi_R\asymp R^3g_R^2$。具体地，方差下界在 $p$ 的一个正平台上取两个小盒，上界按尺度 $R$ 的格盒分块后用两点行和与 Schwartz 衰减。以上符号的隐常数均与所取边界无关。

## 带任意边界的能量集中

在 $\Lambda=Q_L$ 任意钉扎边界 $\eta$ 下以 $P=\nu_\Lambda^\eta$ 表最近邻条件律，外面更远的点也按 $\eta$ 固定。设 $H=\sum_{x\in\Lambda}F_x$，其中 $F_x$ 是以 $x$ 为首端、跨度不超过 $m$ 的自旋积 $\sigma_x\sigma_y$ 的实线性组合，系数绝对值和至多一，另一端可在盒外。主估计为
$$
       \log E_P e^{t(H-E_P H)}\le C_m t^2 W(L)^2 ,\qquad t\in\mathbb R.    \tag{2}
$$
若使用非负的单调上盖代替 $\rho$，结论仍成立。特别地，给定跨度内的有限种有界局部偶密度也可同法处理，只需把 $\rho$ 换成这些密度的预测上盖。

令 $d_x=\operatorname{dist}_\infty(x,\Lambda^c)$。对二幂 $r$ 记
$$
 U_{r,x}=E_P(F_x\mid \sigma_{\Lambda\setminus Q_r(x)}).
$$
当 $r>m$ 时它只读 $Q_r(x)$ 紧外侧一层，盒外的钉扎是常数。把 $\rho(\max(1,\lfloor s/16\rfloor))$ 记为 $b(s)$。对 $d_x\asymp s$ 用下端点 $s\le d_x<2s$，有
$$
 \|U_{r,x}-E_P F_x\|_\infty\le
 \begin{cases}
 C b(r), & d_x\ge r,\\
 C b(s)(s/r)^\alpha,& s\le d_x<2s,\ d_x<r .
 \end{cases}                                                         \tag{3}
$$
第一行先在完全位于盒内的半径 $\lfloor r/16\rfloor$ 上预测并减去无限体积均值，再取条件期望。第二行先在 $\lfloor s/16\rfloor$ 上做同一件事，再用第二种外部估计。$s$ 有界时直接用 $F_x$，而 $r$ 小于固定倍支撑时将常数放大。这里在边界旁只使用一次无奇偶强化的倍率幂，未将零场偶估计套到有外场的盒子。

分解 $F_x-E_P F_x$ 为各相邻层 $U_{r,x}-U_{2r,x}$ 之和，并加上固定初层 $F_x-U_{r_0,x}$，$r_0>2m$ 是固定二幂。取末层大于 $2L$，此时 $U_{r,x}=E_P F_x$。每个差项给定 $Q_{2r}(x)$ 外的全部记录后均值为零，且只读 $Q_{2r+1}(x)$，其绝对值由 (3) 乘固定常数控制。初层同样成立，直接用常数。

把首端点分成边长 $r$ 的小格盒 $D$，依各坐标的盒编号模 $10$ 着色。固定一色，令 $D^+$ 为向外扩充 $2r+1$ 后与 $\Lambda$ 的交。各 $D^+$ 彼此相隔超过一条最近邻键，给定它们并集外的自旋后内部分别独立。每盒差项和的条件均值为零，因所给条件比每项消去时的条件还少。若 $a_D$ 是该盒各项上确界之和，条件 Hoeffding 不等式给同色之和的对数矩母函数上界 $C t^2\sum_D a_D^2$。固定种颜色按 Hölder 合并。跨尺度也用 Hölder，若各层对数矩母函数分别以 $C t^2 w_r^2$ 上盖，则总和以 $C t^2(\sum_r w_r)^2$ 上盖，无须层间独立。

对 $d_x\ge r$，每盒付 $C r^3 b(r)$，盒数至多 $C(L/r)^3$，故可取 $w_r^{\rm int}=C L^{3/2} r^{3/2} b(r)$。对 $d_x<r$，触及此带的盒数至多 $C(L/r)^2$，每个盒中第 $s$ 个二幂深度带的点数至多 $C r^2 s$，故另付
$$
           w_r^{\rm bd}=C L r^{1-\alpha}\sum_{s\le r}s^{1+\alpha}b(s).
$$
最后一两层 $r\asymp L$ 同式改常数。先对 $r$ 求和再对 $s$ 求和，因 $1/2<\alpha<1$，
$$
  \sum_{r\lesssim L}w_r^{\rm bd}\le C L^{2-\alpha}
     \sum_{s\lesssim L}s^{1+\alpha}b(s)
  \le C L^{3/2}\sum_{s\lesssim L}s^{3/2} b(s)\le C W(L).
$$
初层和内区有同一上界，证 (2)。固定倍地缩放 $W$ 只改常数，利用条件期望收缩使 $\rho$ 单调即可。

## 从局部似然到场律

在 $\mu_R$ 下条件于 $Q_L$ 外面，所得条件律为 $P$ 乘
$$
        D=\exp(\delta_R H)/E_P\exp(\delta_R H).
$$
每条改变的键选在盒内的一个首端，内部键只计一次，故能用 (2)。当 $\delta_R=0$ 时直接取 $D=1$。由 Jensen 及 (2)，
$$
 \|D-1\|_{L^2(P)}^2\le e^{C\delta_R^2W(L)^2}-1 .
$$
对 $Q_r$ 上任意 $L^2(\nu)$ 读数 $Y$，若 $L\gg r$、$\delta_R W(L)\le1$，由第一节的密度比较及 Cauchy–Schwarz 得
$$
 \boxed{\quad |E_{\mu_R}Y-E_\nu Y|
  \le C\{\delta_R W(L)+(r/L)^\alpha\}\|Y-E_\nu Y\|_{L^2(\nu)}.\quad} \tag{4}
$$
这里已对 $\eta$ 混合，未要求 $\mu_R$ 自身的边界影响估计。取 $r=MR$，先取 $L=Nr$ 固定大倍率并令 $R\to\infty$，再令 $N\to\infty$。指标函数给总变差，实际还得到内盒边际相对 $\nu$ 的密度在 $L^2$ 趋一。$\rho(s)\lesssim g_s^2$ 时，由 $3/2-2\gamma>0$ 求和即得 (1) 后第一条。采用热谱上盖直接求和得第二条。

对紧支测试，用零场 Wick 上盖，所有固定阶的 $S_R$ 单位磁化多项式在 $\nu$ 下的二次范数有界。(4) 于是给全部混合矩及有界特征函数比较。任一平移后的边长 $R$ 格盒也有同样的估计，常数独立于平移。对任意支于该盒、幅度不超过一的确定权，将 (4) 用于其磁化的偶次幂，得到 $\mu_R$ 下各固定阶 $L^k$ 范数也至多 $C_k S_R$。分割成边长 $R$ 的盒，按 Minkowski 求和就给 Schwartz 尾部一致消失，及由 $\sup_u(1+|u|)^5|f(u)|$ 控制的二阶半范数。核空间上的特征泛函连续性定理给强 $\mathcal S'$ 场律收敛。也可在 Hermite 基上用此半范数得到足够负阶 Hilbert 范数的统一二矩，再紧嵌入到更低一阶。最后 $p$ 窗在 $\mu_R$ 下的归一化均值趋零、二矩趋一，故可换成其自身标准差。

## 固定扰动的边界

(2) 中 $L^{3/2}$ 这一项来自局部噪声。即使某个方向的 $\rho$ 已可和到很高次幂，它仍在。事实上不同固定二体耦合的原格 Gibbs 条件核可以由正密度的局部频率读出，完整微观表的总变差不宜作为固定两端的目标。下一步须在给定粗观测以后消去这部分局部噪声，或直接比较规范化磁化场的响应。
