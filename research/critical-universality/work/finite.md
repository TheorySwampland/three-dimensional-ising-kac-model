# 临界核邻域内的整盒比较

以下首先比较有限区域上的自旋分布，再比较归一化磁场及其与能量的连通累积量。记 $R=a^{-1}$，$K=\beta_c(J)J$，$K'=\beta_c(J')J'$。两端都在自身临界点。固定有限作用范围，记 $\delta=\lVert K-K'\rVert_\infty$，$\chi_R(K)=\sum_{z\in Q_R}G_K(z)$，$Q_R=[-R,R]^3\cap\mathbb Z^3$，$G_K(z)=\langle\sigma_0\sigma_z\rangle_K$，$q_K(R)=G_K(\lfloor R\rfloor e_1)$。用 $\mu_K$ 表示零外场的无限体积自由态。所有幂估计从 $R\ge1$ 开始。

**主要结论。** 在下述严格幂和接线臂输入下，存在 $1/2<\zeta<1$，使
$$
 d_{\mathrm{TV}}\big((\mu_K)_{Q_R},(\mu_{K'})_{Q_R}\big)
 \le C\min\{1,(\delta\chi_R(K))^\zeta\}.                         \tag{1}
$$
右边只需一端的易感率。若 $\delta\chi_R(K)\to0$，则两端任一共同非零非负 Schwartz 参考窗 $p$ 的原始方差之比趋于一，按各自 $p$ 归一后的全部 Schwartz 混合矩之差趋于零，场律在 $\mathcal S'$ 中具有相同的子列极限。下文给出实际尺度误差以及作用核族上常数的取法。

以下考虑的一个核族是
$$
 \mathcal J_{m,c,C}=\left\{
 \begin{array}{l}
 0\le J\le C,\quad J(0)=0,\quad J(z)=0\ (\lVert z\rVert_\infty>m),\quad J(e_1)\ge c>0,\\
 J\text{ 具立方对称性，满足坐标和面对角站镜的镜像序}
 \end{array}\right\}.
$$
例如 $J_t(z)=\mathbf 1_{\{|z|_1=1\}}+t\mathbf 1_{\{|z|_1=2\}}$，$0\le t\le1$。在本族中可把 $\delta$ 换为 $C'\lVert J-J'\rVert_\infty$。采用末节给出的 (3)–(4) 的统一推导，对 $t_R\chi_R(K_{\rm nn})\to0$，可用[最近邻全极限][huang]得到 $X_{J_{t_R},1/R}\Rightarrow X_{\rm nn}$。这没有覆盖固定 $t>0$。下文先独立列出各比较所需的格点条件，随后给出 (3)–(4) 在该族上的证明。

## 有限图中的长键剥离

临界温度关于有限程耦合的严格单调性和局部斜率界已有 [Aizenman–Grimmett 的论证](https://www.statslab.cam.ac.uk/~grg1000/papers/jsp63-817.pdf)。以下给出不依赖临界幂的代数版本。对有限零场铁磁图，$A,B$ 为站点集，记 $\sigma_A=\prod_{i\in A}\sigma_i$，
$$
 D_B=\operatorname{Cov}(\sigma_A,\sigma_B),\qquad
 N_B=Z^2D_B .
$$
取图中强度为 $v>0$ 的边 $b=\{i,j\}$。固定其余边强后有
$$
 N_B(v)=a+d\cosh(2v)+e\sinh(2v),\qquad a,d,e\ge0.
$$
事实上对两份自旋 $\sigma,\tau$，固定重叠 $\eta_i=\sigma_i\tau_i$。在 $2N_B$ 中的观测积变成 $(1-\eta_A)(1-\eta_B)\sigma_{A\triangle B}$，边权变成各重叠域内的双倍耦合，跨域边消失。若 $\eta_i\ne\eta_j$，该重叠对 $N_B$ 的贡献与 $v$ 无关。其余情况只展开 $\exp(2v\sigma_i\sigma_j)$，两项系数是其余铁磁键下的非负单项式和。于是 $0\le N_B'\le2\coth(2v)N_B$。由
$$
 N_B'/Z^2=D_{B\triangle b}-\langle\sigma_B\rangle D_b
                              +\langle\sigma_b\rangle D_B
$$
得到
$$
             D_{B\triangle b}\le 2\coth(2v)D_B+D_b .              \tag{2}
$$
逐条剥离一条长至多 $k$、各强度至少 $v_0>0$ 的路径 $P:x\to y$，得
$$
 D_{\{x,y\}}\le C(k,v_0)\sum_{b\in P}D_b .
$$
不要求 $A$ 与路径分离。允许 $x,y$ 之间原来没有键。整个引理也适用于加入鬼点后的零场图。

固定 $m,c,C$，临界逆温均在一个正紧区间内。下界可用高温路径和，上界由保留最近邻键。对每个远邻位移取一条坐标最短路，在立方自由盒中只要两端在盒内就可保持全路在盒内。每条最近邻键的重复次数有仅依赖 $m$ 的上界。在 $J_s=(1-s)J+sJ'$ 上，令 $\beta_s=\beta+Ls\lVert J-J'\rVert_\infty$。当 $\beta$ 在上述区间的固定稍宽邻域内且 $\lVert J-J'\rVert_\infty$ 足够小，可先取固定 $L$，使
$$
 \frac{d}{ds}\langle\sigma_A\rangle_{\beta_s J_s}
 =\sum_e (L\lVert J-J'\rVert_\infty J_s(e)+\beta_s(J'-J)(e))D_e
 \ge0
$$
对任一自由盒及任一 $A$ 成立。确实负项由 (2) 支付，最近邻键强始终有正下界。取自由极限、对二点求和，再用[尖锐性][sharpness]下易感率发散阈值等于 $\beta_c$，得 $\beta_c(J')\le\beta_c(J)+L\lVert J-J'\rVert_\infty$。交换两核，较大距离直接调常数。这也证明临界有效耦合 $K$ 的 Lipschitz 性。

## 所需的格点输入

设在两端均有一组共同常数 $1/2<\alpha<\gamma<3/4$，对 $1\le r\le s$ 有
$$
 \begin{aligned}
 G(z)&\asymp q(1\vee |z|_\infty),\qquad \chi_s\asymp s^3q(s),\qquad
 B_s:=\sum_{Q_s} G^2\lesssim s^3q(s)^2,\\
 c(r/s)^{2\gamma}&\le q(s)/q(r)\le C(r/s)^{2\alpha}.             \tag{3}
 \end{aligned}
$$
还用内外接线二点上界
$$
 d(Q_r,Q_s^c)\le C\sqrt{q(s)/q(r)}\qquad(s\ge C_0 r).            \tag{4}
$$
这里两组各接为一个自由站，可先只取有限外集。对任意有限删图或点态减弱耦合，(4) 的左边由补图及 GKS 控制，右边保持对应强端的 $q$。

增大 $C_0$ 后，对 $s\ge C_0r$ 在上述任意有限零场弱图上，若 $F$ 只读 $Q_r$，$H$ 只读 $Q_s^c$ 且翻号偶，则
$$
 |\operatorname{Cov}(F,H)|\le C\frac{q(s)}{q(r)}E|F| E|H| .       \tag{5}
$$
下面证明 (5)。先给任意两组 $U,V$ 以 $d=d(U,V)$ 表各组分别接线后的二点。两组自旋图样的联合表 $p(a,b)$ 对数超模，这是铁磁性的 FKG 格条件在边际下的封闭性。因此
$$
 1\le \frac{p(a,b)p(-,-)}{p(a,-)p(-,b)}
 \le\frac{p(+,+)p(-,-)}{p(+,-)p(-,+)}
      =\left(\frac{1+d}{1-d}\right)^2 .
$$
对两边分别求和归一可知，当 $d\le1/2$ 时，联合表相对于边际乘积的密度在两个绝对正常数之间。选固定充分大的 $B$，把 $F,H$ 分别投到半径 $Br,s/B$ 的厚分隔壳上，壳宽取作用跨度。由 (4) 和刚才的密度界，两投影的上确界至多分别为 $C E|F|,C E|H|$。由分隔性，这样替换不改变二者的协方差。可先将 $F$ 换成偶部，两投影均为偶。故只须对两张壳上的有界偶函数 $f,h$ 证明 $|\operatorname{Cov}(f,h)|\le C d^2\|f\|_\infty\|h\|_\infty$，此处 $d$ 是两壳分别接线的二点。倍径界把 $d^2$ 上盖到 $C q(s)/q(r)$。

取两份独立自旋 $\sigma,\tau$。按 $\sigma_i=\tau_i$ 或 $\sigma_i=-\tau_i$ 划为两域。给定划分，各域内是独立的双倍耦合零场铁磁模型，可分别取 Edwards–Sokal 键和独立公平簇符号。在
$$
 2\operatorname{Cov}(f,h)=E[(f(\sigma)-f(\tau))(h(\sigma)-h(\tau))]
$$
中，只有两域都存在连接两壳的开簇时才有贡献。否则在没有连接的一域翻转所有碰内壳的簇，内壳的两份自旋交换，至多再同时翻号，外壳不动。

两域同时连接的概率至多是各自概率的乘积。事实上划分权正比于两诱导子图的配分之积，对其中一个域的站集满足 FKG 格条件。为证，向一个域添站时，加入的双倍铁磁键在较大的域上只会更多，每条键的对数配分增量由 GKS 随其它键增加。另一域取补集仍保持对数超模。给定划分，两域的连接概率分别随该域扩大而增大，这是 FK 单调性。因此两个条件概率相反单调，所需结论由 FKG 得到。

在异号域内，正向开路率至多是将两壳上的 $\sigma,\tau$ 分别钉成全正、全负时的开路率。理由是给定两份自旋，在均呈 $(+,-)$ 的相邻站间独立以 $1-e^{-4K_e}$ 开边，事件随 $\sigma$ 增、$\tau$ 减。钉住两壳后翻转外壳两份符号，恰好删去有连接的记录，故无路率为
$$
 \frac{p(+,-)p(-,+)}{p(+,+)p(-,-)}
     =\left(\frac{1-d}{1+d}\right)^2 .
$$
从而正向概率至多 $4d$，反向同样。对另一域可把 $\tau$ 整体翻号。两域同时连接的概率至多 $64d^2$，证明 (5)。


## 分壳插值

令 $K_0=K\wedge K'$ 取逐键最小。先在同一任意大自由盒比较 $K$ 与 $K_0$，再交换 $K,K'$。写本端的 $q=q_K$，$\chi=\chi(K)$。对 $F$ 只读 $Q_R$，置
$$
 N_K(F)=\sup_{0\le H\le K}\big(E_H |F|^2\big)^{1/2}
$$
其中上确界可含全部容纳 $Q_R$ 的有限宿主，$H$ 可非平移不变。以下每一步都在零场自由图中。

把变动键按两端最大半径分组。近区取到 $C_* R$，其中 $C_*$ 足够大以容纳作用范围和分隔倍数。其余每壳为最大半径在 $(s,2s]$ 的键，$s=C_*R\,2^j$，$j\ge0$。逐组线性插值，每组的导数观测记为 $W_s=\sum_{e\text{ 在该组}}(K_e-(K_0)_e)\sigma_e$。对近区将下式中的 $s$ 读为 $R$。由零场 Lebowitz 四点上界和 GKS，
$$
 \operatorname{Var}(W_s)
 \le C \delta^2s^3 B_{C's}
 \le C \delta^2 s^6 q(s)^2 .                                      \tag{6}
$$
确实，两条边 $ij,kl$ 的协方差至多为 $G(i-k)G(j-l)+G(i-l)G(j-k)$，平方和或 Cauchy 再用每站有限多邻边即可。这里的 $G$ 可全部用本端的临界无限格上盖。

近区对导数直接用 Cauchy，费用至多 $C N_K(F)\delta\chi_R$。远壳取 $H=W_s-EW_s$，其支撑在 $Q_{s/2}^c$，(5)–(6) 给每壳费用
$$
 C N_K(F)\frac{q(s)}{q(R)}\delta\chi_s.
$$
同一远壳还有不含 $\delta\chi_s$ 的上盖。事实上改变该壳等于按只读壳的翻号偶正函数 $e^{\pm W_s}$ 对改变前的律重加权，再用 (5) 除以 $E e^{\pm W_s}$ 即可，完全不需要控制重加权的二矩。近区亦可直接用两端期望绝对值。于是令
$$
 D_R(K,\delta)=\min(1,\delta\chi_R)
     +\sum_{s=C_*R\,2^j,\ j\ge0}
                \frac{q(s)}{q(R)}\min(1,\delta\chi_s) ,
$$
便有
$$
 |E_K F-E_{K_0}F|\le C N_K(F) D_R(K,\delta).                      \tag{7}
$$
有限自由盒中没有的壳取零。取自由极限合法，$K_0$ 的自由态存在，无需辨识其临界点。

当 $0<\delta\chi_R<1$，取 $T\ge R$ 为 $2^kR$ 中满足 $\delta\chi_T\ge1$ 的首个半径。由倍程界，$\delta\chi_T\asymp1$。小于 $T$ 的壳用 $s^3q(s)^2/(T^3q(T)^2)\le C(s/T)^{3-4\gamma}$ 求和，大于 $T$ 的壳直接用 $q(s)/q(T)\lesssim(T/s)^{2\alpha}$，得
$$
 D_R(K,\delta)\lesssim q(T)/q(R)
         \lesssim (\delta\chi_R)^{\zeta},
 \qquad \zeta=\frac{2\alpha}{3-2\alpha}\in(1/2,1).                \tag{8}
$$
最后一步用 $1\le\delta\chi_T\le C\delta\chi_R (T/R)^{3-2\alpha}$。若 $\delta\chi_R\ge1$，则 $D_R\lesssim1$。$\delta=0$ 时差为零。实际尺度的界有时比末端幂界更强。

## 只检查一端

记 $V_R(K)=\operatorname{Var}_K\sum_{x\in Q_R}\sigma_x\asymp R^3\chi_R(K)$，后者对 $K_0$ 只需上界。取 $F=(\sum_{Q_R}\sigma_x)^2$。由 Wick 支配与 GKS，$N_K(F)\le\sqrt3 V_R(K)$。所以存在统一的 $\varepsilon>0$，使
$$
 \delta\chi_R(K)\le\varepsilon
 \quad\Longrightarrow\quad
 V_R(K_0)\ge\tfrac12 V_R(K).
$$
同样适用于 $K'$。若 $\delta\chi_R(K)$ 足够小而 $\delta\chi_R(K')>\varepsilon$，则在 $R/2^k\ge1$ 中往下取首个 $r$ 使 $\delta\chi_r(K')\le\varepsilon$。小半径的 $\chi$ 绝对有界，故它存在。由倍程界 $\delta\chi_r(K')\gtrsim\varepsilon$。但
$$
 r^3\chi_r(K)\gtrsim V_r(K)\ge V_r(K_0)\ge\tfrac12 V_r(K')
                                  \gtrsim r^3\chi_r(K'),
$$
与 $\delta\chi_R(K)$ 足够小矛盾。因此可在两侧同时用小量界，得到 $\chi_R(K')\asymp\chi_R(K)$。取 $F$ 遍历全盒事件，(7)–(8) 合成 (1)。当 $\delta\chi_R(K)$ 在固定正数以上时 (1) 直接由总变差至多一得出。

## 归一化及全部测试

沿 $\delta\chi_R(K)\to0$，取 $b_R=\sqrt{R^3\chi_R(K)}$。在两条从 $K_0$ 出发的比较中，$b_R$ 与各自临界端上 $M_R(p)$ 的标准差都可比。上界由按边长 $R$ 的格块分解和 Minkowski 给出，下界取 $p$ 有统一正下界的一个固定开立方并用 (3)。对任意阶数 $n$，在 (7) 取
$$
 F=\prod_{i=1}^n \frac{M_R(f_i)}{b_R}.
$$
当 $f_i$ 都支在单位盒时，(7)–(8) 和 Wick 给误差 $O_{f_1,\ldots,f_n}((\delta\chi_R(K))^\zeta)$。对一般 Schwartz 窗，先将全部窗同截到 $Q_{2^jR}$，取相邻截断乘积之差。至少一个因子支在新增的壳上。由格块分解、Wick、Hölder 和快速衰减，这个差在 (7) 中的 $N_K,N_{K'}$ 均为 $O_{f_i,L}(2^{-Lj})$，$L$ 任意。另一方面
$$
 \min\{1,(\delta\chi_{2^jR})^\zeta\}
       \lesssim 2^{2\alpha j}(\delta\chi_R)^\zeta .
$$
因而同一误差适用于全部 Schwartz 窗。先用 $n=2$ 和 $p,p$ 得到方差比为 $1+O_p((\delta\chi_R(K))^\zeta)$，再除以相应标准差，得到全部归一化混合矩的同阶误差。对有限组读数的有界 Lipschitz 函数，采用同一逐壳差及 $L^2$ 一致界也得到该误差。

为说明紧性不需要额外的 QFT 输入，固定 $M>3$。格块分解和相同的方差比较给
$$
 \sup_{J,R\gg1} E|X_{J,1/R}(f)|^2
       \le C_{M,p}\sup_x(1+|x|)^{2M}|f(x)|^2 .
$$
按三维 Hermite 基 $h_\nu$ 展开，右边用于 $h_\nu$ 时至多按 $(1+|\nu|)$ 的固定幂增长，由谐振子 Sobolev 嵌入或逐次使用升降算子及普通 Sobolev 嵌入即可。取 $k$ 足够大，$\sum_\nu (1+|\nu|)^{-2k}E|X(h_\nu)|^2$ 一致有界。所以场律在再低一阶的负 Hermite–Sobolev 空间中紧，连续嵌入强 $\mathcal S'$。Wick 支配给每个固定窗全部绝对矩的一致次高斯界，任一有限维子列极限均由全部混合矩确定。若一端沿给定序列收敛，另一端在该序列上遂有相同的场律极限。

## 镜像序和连续极限

对每个坐标、面对角过格点镜 $\theta$，要求同侧开半空间中任意不同 $x,y$ 有 $J(x-y)\ge J(x-\theta y)$。若各正超水平集补入原点后是立方对称凸集截格，则由同侧法距 $a,b>0$、$v=x-\theta y$ 及反射线性部 $S$，有 $x-y=(av+bSv)/(a+b)$，故此条件成立。它同时给坐标键中镜的同侧序。$J_t$ 在 $0\le t\le1$ 时属于该类，$t=1$ 有 24 个非零位移。

这里给出一个与 (1) 分开使用的结论。在这一族中取任意核列及不超过各自临界逆温的非负逆温参数，取任意趋零格距，以共同非负非零窗的实际标准差归一。各子列极限都在上述方向上有多项式反射正性。这个命题本身不要求 (3)–(4)。

用整数法坐标 $v\cdot x$，$v=e_i$ 或 $e_i\pm e_j$。若有界递增柱函数 $A,B$ 分别支在开正侧、开负侧，则
$$
                         E[(A-\theta A)B]\le0 .
$$
在对称有限自由图固定各镜像对的和及镜面自旋，异号对的差符号是零场铁磁模型，边强 $2\beta[J(x-y)-J(x-\theta y)]$。此时 $A-\theta A$ 是递增奇函数，$B$ 递减，故结论由 FKG 与翻号对称得到。取自由极限并用有限坐标条件期望的单调性可扩充到半空间递增有界函数。

先在亚临界自由态中计算。选 $b$ 大于最大法向跨度，$T$ 为将支撑向负侧平移整数高度 $d>2b$ 的格平移。令 $P_j$ 表示条件到 $v\cdot x\le j$ 的正交投影。对支在 $v\cdot x>b+d$ 的递增有界 $F$，令 $u=P_b F$，$w=u-\theta u$。有限程性使 $u$ 只读正侧厚板，且递增，给定整个 $|v\cdot x|\le b$ 两外侧条件独立。无限区域可先作有限图近似，任意给定的共同外场下远边界影响由 [Ding–Song–Sun][dss] 以完整零场的正负边界差控制，亚临界时趋零。由 $E[wTu]\le0$，
$$
 \begin{aligned}
 \|w\|_2&\le 2\|u-Tu\|_2,\\
 \|u-Tu\|_2&\le (2\|F\|_2\|F-TF\|_2)^{1/2}+\|F-TF\|_2 .
 \end{aligned}
$$
第二步用 $Tu=P_{b-d}TF$ 及 $P_{b-d}\le P_b$。若 $Z=\sum_i c_i F_i$，各 $F_i$ 都如上，则
$$
 E[\overline Z\theta Z]\ge
  -2\left(\sum_i |c_i|[(2\|F_i\|_2 a_i)^{1/2}+a_i]\right)^2,
 \qquad a_i=\|F_i-TF_i\|_2 .
$$
这是对两侧条件均值配对后用极化恒等式。此式只含有限读数，于每个固定格距按自由矩左连续性传到临界。

若 $F_i$ 是开正侧有限组非负紧支光滑磁窗的有界递增 Lipschitz 函数，则 $a_i=O(R^{-1})$ 一致。确实每个固定格数位移给测试函数的上确界差 $O(R^{-1})$，所用支撑可分为有界枚平移格块，参考窗在这样的一个小块有正下界。平移不变性和二点非负性足够作一致的方差比较。取极限，有限维上正交象限指标的线性组合在 $L^2$ 稠密，这些指标可由有界递增 Lipschitz 函数逼近。有号同侧测试可拆为两枚同侧非负测试之差，Wick 支配保证多项式可积。由此得到所述反射正性。

## 以能量二点定标的窗口

以下结论不再比较整个自旋表。它用热双臂输入去掉能量和中体积平方根量级的局部噪声，另给混合热插入的比较。基本版本不要求热秩一。有关异域双臂的输入见[有限程双臂的比较](finite-thermal.md)。对 $J_t=A+tB$、$A=\mathbf1_{\{|z|_1=1\}}$、$B=\mathbf1_{\{|z|_1=2\}}$、$0\le t\le1$，或前述镜像族中的任意 Lipschitz 路径，设 $K_t=\beta_c(J_t)J_t$，$g_t(r)=\sqrt{q_{K_t}(r)}$，$p_t(r)$ 可取为一份正函数。具体可取从最近邻对到尺度 $r$ 的异域双臂概率除以一格二点，小半径取固定可比单位。下标 $t$ 经常省略，$p_t(r)$ 与题设的 Schwartz 窗 $p$ 无关。记
$$
 \varepsilon_x=\sigma_x\sigma_{x+e_1},\quad
 H_t(r)=\operatorname{Cov}_{K_t}(\varepsilon_0,\varepsilon_{\lfloor r\rfloor e_1}),
 \qquad P_t(u,r)\asymp p_t(r)/p_t(u).
$$
所需输入如下，先在无限格临界态上列出。有限支撑的固定倍数和取整均可改常数。

* 有 $0<e\le d<3$ 使 $c(u/r)^d\le p_t(r)/p_t(u)\le C(u/r)^e$，$1\le u\le r$。其中下界若可用 $P_t(u,r)\gtrsim(u/r)q(r)/q(u)$，则取 $d=1+2\gamma<5/2$ 即足够。
* 轴向能量二点满足 $H_t(r)\asymp p_t(r)^2$，只需对充分大 $r$ 成立。
* 支在 $Q_u$ 的有界 $F$，记 $P_v F$ 为给定 $Q_v$ 外自旋的条件期望，$F^\circ=F-E F$。有
$$
 \|P_v F^\circ\|_\infty\le C\|F\|_\infty
 \begin{cases}
  g(v)/g(u),&F\text{ 奇},\\
  p_t(v)/p_t(u),&F\text{ 偶},
 \end{cases}
 \qquad v\ge C_*u .                                                \tag{9}
$$
奇界来自 (4) 与图样密度比较，偶界在此列为额外输入。均值和条件律总是使用当前模型。

**结论。** 设 $t_R,s_R$ 是路径上的两点。取 $\eta=0$。若另有增强的切向估计（参见[热荷的秩一比较](finite-rank.md)及[临界切向的识别](interpolation.md#识别临界切向)），即几乎处处的路径导数密度
$$
 W_z=\tfrac12\sum_x K'_t(x)\sigma_z\sigma_{z+x}
 \quad\text{满足}\quad
 \|P_u W_z^\circ\|_\infty\le C p_t(u)u^{-\eta_0}
$$
（盒心取在 $z$），则还可取任意 $0<\eta<\min(\eta_0,3-d)$。两种情形的充分窗口都是
$$
 \boxed{\qquad
 |t_R-s_R| R^{3-\eta}\sqrt{H_{s_R}(R)}\longrightarrow0 .
 \qquad}                                                            \tag{10}
$$
不含 $R^{3/2}$ 截断。沿 (10)，对任意固定倍数的分离构形，下述量在两核间的差为 $o(1)$，且对分离条件一致。
$$
 \frac{E[\prod_{j=1}^{n}\sigma_{x_j}\prod_{i=1}^{m}\varepsilon_{y_i}^\circ]}
 {g_{s_R}(R)^n p_{s_R}(R)^m}.                                        \tag{11}
$$
这里 $m$ 临时表示能量插入数，各位置两两距离在 $[c_0R,C_0R]$，$\varepsilon^\circ$ 在各自模型下减均值。两端 $q(R)$ 之比和 $H(R)$ 之比均趋于一。$g_{s_R}(R)$ 及 $p_{s_R}(R)$ 也可同时替成各自模型实测的 $\sqrt{q(R)}$ 和 $\sqrt{H(R)}$。若 $s_R=0$ 取最近邻，且其能量二点 $H_0(R)\le C_\xi R^{-2E+2\xi}$，则 $t_R R^{3-E-\eta+\xi}\to0$ 足够。只对磁场或分离的热读数用此窗口，没有主张全部自旋表相近。

### 环面上的一阶微分

取边长 $L$ 的周期环面，始终取 $K_t$，记 $E_L$ 为其零场期望。对于 $u\le L/8$，(9) 以及 $W$ 的上盖转入环面时至多多一个常数。确实每种厚外层图样在无限格中有正概率，给定它的内部分布一致。中心化时换成环面均值至多付二倍。给定相距足够远的若干盒的共同外部，内部条件独立。故分离构形可逐端投到半宽 $c_*r$ 的不同盒外，每个磁端上界为 $C g(r)$，每个中心化能量端为 $C p_t(r)$。再将全部投影的乘积条件到半径 $L/8$ 外，(9) 使其环面期望与无限格期望之差除以该乘积上界至多为 $C(r/L)^e$，这里仅需处理偶数枚磁端。换中心化均值时每次差至多 $C p_t(L)$，同样满足此界。因此两份轴向量
$$
 G_{t,L}(r)=E_L[\sigma_0\sigma_{re_1}],\qquad
 H_{t,L}(r)=\operatorname{Cov}_{L}(\varepsilon_0,\varepsilon_{re_1})
$$
在 $1\le r\le c_*' L$ 都分别与 $q(r),p_t(r)^2$ 可比，$c_*'>0$ 固定充分小。若不使用有界小半径的 $H$ 下界，可在某个固定 $r_0$ 以下统一把热刻度取一，并只对 $r\ge r_0$ 的 $H$ 取对数。

记 $M_{t,L}$ 为 (11) 的未归一化环面分子，距离尺度写作 $r\le c_*' L$。有
$$
 |\partial_t M_{t,L}|\le C_{n,m,c_0,C_0}
 g(r)^n p_t(r)^m\,\Xi_t(L),\qquad
 \Xi_t(L)=\sum_{1\le u\le L,\ u\text{ 二幂}}u^{3-\eta}p_t(u)
 \asymp L^{3-\eta}p_t(L).                                           \tag{12}
$$
末式因 $3-d-\eta>0$。等式均在路径可微点计算。记 $S=\prod_j\sigma_{x_j}$，$Y_i=\varepsilon_{y_i}^\circ$，$U=W_z^\circ$，单一插入 $z$ 的导数项为
$$
 E_L[US\textstyle\prod_iY_i]
  -\sum_i E_L[UY_i]\,
          E_L[S\textstyle\prod_{j\ne i}Y_j] .                       \tag{13}
$$
对磁点和能量点的最近距离加一按 $u$ 分层，令 $b_u=p_t(u)u^{-\eta}$。当 $\eta=0$ 时 $W$ 的界直接用 (9) 及 Lipschitz 常数。

* 若 $u\gtrsim r$，给 $U$ 一个半宽为 $u$ 的小固定倍的独立邻域，付 $C b_u$。其余端各按尺度 $r$ 投影即可。即使 $u\asymp L$，也只需取小于 $L/8$ 的盒。
* 若 $u\ll r$ 且最近端是磁点，先把 $U$ 和该磁点分别投到 $u$ 级小盒外。两份局部预测相乘后是奇函数，上界 $C b_u g(u)$，再用 (9) 将其投到 $r$ 级，得到 $C b_u g(r)$。其余端分开投影。减项中的 $E_L[UY_i]$ 至多为 $C b_r p_t(r)\lesssim b_u p_t(r)$。
* 若 $u\ll r$ 且最近端是能量点 $i$，必须保留 (13) 中对应的减项。把 $U,Y_i$ 分别投到 $u$ 级后相乘，得到 $O(u)$ 邻域内的偶函数 $V$，其范数至多 $C b_u p_t(u)$。其期望恰为 $E_L[UY_i]$，所以可以用 $V^\circ$ 配对其余端。按 (9) 支付 $C p_t(r)/p_t(u)$，得到 $C b_u p_t(r)$。其余减项和上一种情形一样。$u$ 有界时保留原局部乘积、直接减均值即可。

每层至多 $C_{n,m}u^3$ 个位置，合成 (12)。权 $R^{3/2}$ 若从能量总和的方差直接估计会留下，(13) 消去了与外部无关的局部乘积。

取 $r_L=\lfloor c_*'L\rfloor$，以
$$
 D_L(t)= L^{3-\eta}\sqrt{H_{t,L}(r_L)}
$$
作时间单位。由 (12) 用两枚能量点，
$$
 D_L(t)\asymp\Xi_t(L),\qquad
                |(D_L^{-1})'(t)|\le C .                            \tag{14}
$$
不需要对无限格的双臂概率求导。固定任意大 $N$，取 $L=\lceil N R\rceil$。由 (10) 和固定倍程比较，$|t_R-s_R|D_L(s_R)=o_N(1)$，所以 (14) 使整个短区间内 $D_L(t)\asymp D_L(s_R)$。再对 $G_{t,L}(r)$ 与 $H_{t,L}(r)$ 各用一次 (12)，其对数在区间内的振荡至多 $C|t_R-s_R|D_L(s_R)=o_N(1)$。故 (12) 的单位沿区间一致可比，积分 (12) 得 (11) 的环面差趋零。换回全格付 $O(N^{-e})$，再令 $N\to\infty$。这也给 $G,H$ 的实际比值趋一。若只要求不扣热的 (10)，整个证明不需要热首项单重性、热荷泛函或 $\beta_c$ 的连续可微性。

### 局部碰撞与连通累积量

对磁标记用 $O_i=\sigma_{x_i}$，能量标记用 $O_i=\varepsilon_{x_i}$，$N=n+m\ge2$。置 $h_i=g$ 或 $p_t$，分别对应两种标记。下述绝对估计对原格任意 $N$ 点成立，允许重合，常数可依赖 $N$。它只用 (9) 和有限程条件独立。

令根为全部标记。对任一非单点簇 $C$，设 $d_C=1\vee\operatorname{diam}_\infty\{x_i:i\in C\}$。若直径为正，按距离严格小于 $d_C/(2N)$ 的边取连通分量为子簇，必分为至少两簇。直径为零时直接分为单点。单点令 $d_C=1$。记 $C^+$ 为父簇，令 $h_C=g$ 若 $C$ 含磁点，否则 $h_C=p_t$。则
$$
 |\kappa(O_1,\ldots,O_N)|
    \le C_N \prod_{C\ne\mathrm{root}}
                  \frac{h_C(d_{C^+})}{h_C(d_C)} .                   \tag{15}
$$

证明取交换形式变量 $z_i$，满足 $z_i^2=0$。对每一非根簇 $C$，令 $U_C$ 是各 $x_i$（$i\in C$）周围半宽 $\lfloor d_{C^+}/(20N)\rfloor$ 的盒之并。$d_{C^+}$ 小于 $100 N$ 倍作用跨度时统一取空集。兄弟簇的非空区域不相接且无直接作用，子区包含于父区。令
$$
 B_C=\prod_{i\in C}(1+z_i O_i),\qquad
 Z_C=\frac{E[B_C\mid U_C^c]}{E B_C} .
$$
条件资料为所写区域的全部自旋。空集情形条件到全部原格，$Z_C=B_C/E B_C$。若 $D$ 遍历 $C$ 的孩子，由有限程分隔和塔式性质，
$$
 Z_C=\frac{E[\prod_D Z_D\mid U_C^c]}{E\prod_D Z_D}.
$$
确实各非空 $U_D$ 包含其标记的整份支撑，空集的同胞同时为空，所以可在每一层将孩子替成各自的条件均值。每个 $Z_D$ 的非空系数都只读 $C$ 内各标记周围 $O(d_C)$ 的自旋。

对 $\varnothing\ne A\subset C$ 将 $Z_C$ 的 $z_A$ 系数作归纳。它由 $C$ 子树中所有与 $A$ 相交的簇（含 $C$）对应的 (15) 因子之积上盖，乘仅依赖 $N$ 的常数。单点即 (9)。归纳时先把各孩子乘积的系数减均值，按 (9) 在 $U_C$ 上取得本簇因子。若 $d_{C^+}/d_C$ 足够大，$U_C$ 含一枚包围支撑的、半宽为 $d_{C^+}$ 小固定倍的完整盒，故塔式法则可用。否则该因子与一可比。若所选 $A$ 的奇偶性与 $C$ 中磁标记的出现不完全一致，则只在含磁簇将偶估计放宽为奇估计，使用 (5) 给偶函数的额外上界 $C q(v)/q(u)\lesssim g(v)/g(u)$。除以标量多项式 $E\prod_D Z_D$ 时，有限几何展开把 $A$ 分拆成不交子集；被重复使用的因子都有一致上界，故仍保留每个所需因子至少一次。最后全体变量在 $\log E B_{\rm root}$ 中的系数等于在 $\log E\prod_D Z_D$ 中的系数，因每个 $\log E B_D$ 都遗漏了其它孩子。展开对数后每个非根簇至少付一次，证 (15)。

将 (15) 除以 $\prod_i h_i(R)$，先在半径 $O(R)$ 的格盒中求和，并给每个点质量 $R^{-3}$。把树的各直径取相邻二幂上端点。记 $d_* =\max\{d,\gamma\}<3$，$d$ 是热幂、$\gamma$ 是 (3) 中的磁幂。对每个真子簇的尺度比 $d_{C^+}/d_C$，磁热单位逐叶望远镜，一枚磁标记（全热簇则一枚热标记）的换算因子恰由 (15) 约去。余下至多支付
$$
 C_N(d_{C^+}/d_C)^{d_*(|C|-1)} .
$$
根直径 $D$ 到 $R$ 则至多付 $C(R/D)^{n\gamma+md}$。固定树形及各二幂尺度，格点个数至多 $C R^3\prod_{C\text{ 内点}}d_C^{3(k_C-1)}$，其中 $k_C$ 是子簇数。可从每簇的一枚代表递归选择其它子簇的代表得到。于是归一计数质量至多
$$
 C (D/R)^{3(N-1)}
 \prod_{C\text{ 非根内点}}(d_C/d_{C^+})^{3(|C|-1)} .
$$
单点到父簇的比在两处均无剩余幂。有限树形下沿所有内点尺度比求和绝对收敛，只须
$$
                  n\gamma+md<3(n+m-1) .                            \tag{16}
$$
这是整个根簇一起碰撞时的条件。任一指定标记对的相对距离趋零时，其公共祖簇直径也趋零（相对 $R$），因拆成不同孩子时两点距至少为该祖簇直径的 $1/(2N)$，重合时该直径按一计。所以近碰部分一致趋零。对 Schwartz 权，先截在半径 $2^jR$，各次估计都至多损失固定的 $2^j$ 多项式，按最大半径所在环带用任意阶快速衰减即可。

因此令
$$
 \mathcal M_{t,R}(f)=\frac{\sum_x f(x/R)\sigma_x}{R^3g_t(R)},\qquad
 \mathcal H_{t,R}(f)=\frac{\sum_x f(x/R)\varepsilon_x^\circ}
                               {R^3\sqrt{H_t(R)}} .
$$
在 (10) 下，只要满足 (16)，任意固定 Schwartz 窗组中含 $n$ 个 $\mathcal M$、$m$ 个 $\mathcal H$ 的连通累积量在两端相差 $o(1)$。分离部分按 (11) 展开有限个乘积，碰撞及尾部用 (15)。特别地，$n\ge2$ 时任意 $m$ 都满足 (16)，$n$ 奇时直接为零。纯热项要求 $md<3(m-1)$，故仅取 $d<5/2$ 时至少覆盖 $m\ge6$。若 $d<3/2$，则全部二阶以上累积量和中心化混合矩都可比较。没有用磁场同律来断言未重整化热场也有极限。例如 $d\ge3/2$ 时，本估计并不控制纯热二阶的接触项。磁场部分可照前文换回题设 $p$ 规范。

## 镜像核族的统一严格幂

这里推导 (3)–(4) 在 $\mathcal J_{m,c,C}$ 中的统一版。所用文献包括 [Huang，*Construction of the three-dimensional Ising conformal field theory*，第 2 版][huang]，下记为 H，以及[固定有限程模型的尺度比较][scale]。这是对所引数学论证的推广，依赖相应预印本的正确性。H 中凡在任意有限零场铁磁图上证明的恒等式，直接按其有限图陈述使用。最近邻情形的单层分隔、格点传递算子和精确格点红外界在下面不作为有限程模型的前提。

### 厚壳与基本下幂

以下用 $A_s=\chi_s/s^3$。由镜像序一节的同侧不等式，二点在坐标轴上按相同奇偶性向外非增。逐坐标向内反射并用 GKS 补有界位移，或按面对角站镜把 $|z|_1e_1$ 逐次分成各坐标，得到
$$
 c q(|z|_1)\le G(z)\le Cq(|z|_\infty),\quad
 q(s)\le Cq(r)\ (s\ge r),\qquad q(r)\le C A_r .
$$
这些界对 $\beta$ 在正紧区间上统一，因最近邻路径的 GKS 代价有共同下界。由此 $\chi_{2r}\le C\chi_r$。在临界点有 $\chi_r\ge cr$。确实，[临界 Simon 通量准则][sharpness]使每个盒子的出界键内端二点按 $\tanh K$ 加权后的和至少为一。取半径间距大于 $m$ 的盒，厚壳两两不交，求和即可。

取二幂半径 $r$，置 $a_r=\chi_r/r$，$P_r=\sum_{u\le r}a_u$，其中和在二幂上。任一坐标面上半宽 $r$ 方块内由非负权 $\lambda$ 组成的自旋和，方差至少
$$
 c P_r r^{-2}\left(\sum_x\lambda_x\right)^2.
$$
为看这一点，面方块的中心行和与 $P_r$ 可比。上界用逐壳求和及 $q(u)\lesssim A_u$。反过来交换二幂求和，$P_r\lesssim\sum_{j\le r}(1+j)q(j)$，二维半径 $i$ 的方圈有 $\gtrsim 1+i$ 点且二点至少 $c q(2i)$，故比较成立。将给定权与加倍方块的单位权配对，用 Cauchy 即得。这是 H 定理 3.2 中单方块的估计。

厚壳 $F=Q_{r+m}\setminus Q_r$ 可按至多 $6m$ 个平面方块分片。非负权的交叉项非负，故上述下界仍成立，常数可依赖 $m$。对 $r\gg m$，用 H 定理 3.1 的正预测分隔 $\sigma_0+\sigma_{4re_1}$，得
$$
 q(4r)\lesssim r^2 q(r)^2/P_r,\qquad
 (\chi_{8r}-\chi_{4r})/\chi_{4r}\lesssim a_r/P_r .
$$
若 $D_{4r}=P_{4r}/a_{4r}$ 足够大，由 $D_{4r}\le4D_r+3$ 得 $\chi_{8r}\le(3/2)\chi_{4r}$，从而 $D_{8r}\ge(4/3)D_{4r}$。继续迭代将违反线性下界。因此 $D_r$ 一致有界，$P_{r/2}\le(1-c_1)P_r$。迭代并取足够大的固定倍数 $B$ 使 $\chi_{Br}\ge2\chi_r$，以 $q(r)$ 控制外壳，即得
$$
 \frac{\chi_r}{\chi_s}\le C(r/s)^{1+\xi},\qquad
 G(z)\asymp q(1\vee |z|_\infty),\qquad q(r)\asymp A_r ,
 \quad s\ge r\ge1 .                                                 \tag{17}
$$
这里 $0<\xi<1$ 可统一。亦见[厚壳递推][scale]。

### 从连续反射到径向协方差

以下先考虑任一非零连续场极限，其协方差位移测度有密度 $k$，且
$$
 |k(x)|\le C(|x|^{-p}+|x|^{-a}),\qquad 0<a\le p<2 .
$$
要求坐标及面对角站镜方向的连续反射正性和立方对称。先说明在没有格点解析插值时，仍可应用 H 命题 3.9 的复角论证。

取球对称、偶、紧支于半径 $h$、非负、积分一的磨光核 $\psi_h$，写 $k_h=k*\psi_h*\psi_h$。以单位坐标或面对角方向 $e$ 为时间，$y\perp e$。函数 $k_h(te+y)$ 在 $\operatorname{Re}t>2h$ 全纯延拓，并在 $\operatorname{Re}t>4h$ 满足
$$
 |k_h(te+y)|\le k_h((\operatorname{Re}t)e)
       \le C\big((\operatorname{Re}t)^{-p}+(\operatorname{Re}t)^{-a}\big).
$$
确实，正时间开半空间以线性场的反射内积取 Hilbert 商。向前平移对称且是半步的平方。对任一紧支线性组合 $F$，其全部平移的反射范数由平移不变的普通 $L^2$ 范数上盖。反复 Cauchy 到 $2^j$ 倍位移后开方给平移压缩性，连续性和谱定理给半群 $e^{-sH}$，$H\ge0$。取球心在时间 $t_0>h$ 的磨光读数，两端相隔的余量 $t-2t_0$ 用此半群，横移酉算子与半群交换。Cauchy 即给首个上界，令 $t_0\downarrow h$。

在每个穿孔小球内可从所用方向中选三根线性无关的轴，各自投影绝对值均有统一正下界。由一元 Cauchy 估计，$k_h$ 在该球内有统一的一阶导数界。所以 $h\downarrow0$ 时局部一致收敛到 $k$ 的连续代表，各条上述直线保留右半平面延拓和上界。这代替了 H 命题 3.9 中从格上传递矩阵取得的 (3.22)。按其对数半径高斯磨光，固定第三坐标及正半径，平面角的磨光函数全纯、周期 $\pi/2$，绝对值至多 $C e^{p|\operatorname{Im}z|}$。具体地，取相对角 $s$ 的实部离 $0,\pi/2$ 都有正距，令横向坐标为 $e^v$，时间为 $e^v\cot s$，磨光权换为 $\exp[-\lambda(v-\log(r\sin s))^2]$。位移 $v\mapsto v+\log(r|\sin s|)$ 后 $\operatorname{Re}(e^v\cot s)$ 至少为正倍数的 $r e^{v-|\operatorname{Im}z|}$，故有该界。各条带在实轴吻合。因 $p<4$，所有非零角频均为零。去磨光、逐坐标平面旋转，得 $k$ 径向，且其径向函数在 $t>0$ 实解析。

再由 H 引理 5.4 的横向高斯平均可知 $t k(t)$ 非增。具体对 $D\to\infty$，
$$
 B_D(t)=2\pi e^{t^2/D^2}\int_t^\infty u e^{-u^2/D^2}k(u)\,du .
$$
这是横向高斯自相关作用于两片的结果，法向取近似单位。反射正性给 $B_D$ 的中点凸性。因 $a>0$，固定 $t$ 有 $B_D(t)=o(D^2)$，故 $B_D'(t)\to-2\pi t k(t)$，结论成立。特别地，若 $k\ge0$ 且非零，$p<1$ 不可能。

### 一致的弱上幂

对任意 $0<\varepsilon<1$，有
$$
             \chi_s/\chi_r\le C_\varepsilon(s/r)^{2+\varepsilon}
                \qquad (1\le r\le s,\ 0\le\beta\le\beta_c(J)).     \tag{18}
$$
若失败，令 $p=1-\varepsilon$，可取变核及亚临界温度列使 $s^p A_s/(r^p A_r)$ 无界。临界点违反也可逐有限半径按左连续性转到亚临界。由高温路径和，所用逆温可假设有统一正下界。逐模型在二幂 $u\ge r$ 上最大化 $u^p A_u$，取最大点 $R$，存在性由亚临界整格易感率有限。倍程界给 $R/r\to\infty$。对任一固定正二幂倍率 $t$，最终有 $A_{tR}\le t^{-p}A_R$。

按 $R^3\sqrt{A_R}$ 归一，取场与矩的共同子列。这一单位可与任意固定正窗的标准差一致比较。下界用窗的正平台及固定倍易感率比较，上界用格块分解，紧性同前。位移测度 $\chi_R^{-1}\sum_z G(z)\delta_{z/R}$ 在单位盒质量为一，在半宽 $t$ 的盒中质量至多 $Ct^{3-p}$，在离零二幂环带上以 $q(tR)\lesssim A_{tR}$ 得密度上盖 $C|x|^{-p}$。所以极限无原子、非零，且与上节 $p=a<1$ 的不可能性矛盾。这一最大点选择也见[亚临界选择法][upper]。结合 (17)，临界点有 $q(s)/q(r)\lesssim_\varepsilon(r/s)^{1-\varepsilon}$。可固定 $0<\varepsilon<1/4$，此后所有常数统一。

### 有任意删键的厚板出盒估计

以下是把 H 引理 4.7 和定理 4.4 延伸到有限程的关键。设 $D$ 是有限图，边强逐项介于零和 $K$ 之间。$x,y$ 到某坐标盒外的最大范数距离均至少 $r$。在 $D$ 上取 $xy$ 源和独立无源两份整数流，记 $C_x$ 为并图中含 $x$ 的分量。允许 $x=y$，此时两份流均无源，仍标记 $x$。有
$$
 G_D(x,y)\Pr_D^{xy,0}(C_x\text{ 出盒})\le C A_r .                  \tag{19}
$$
配分为零时左边作零。只需 $r\gg m$。在盒的每侧取紧邻外面的固定厚度 $2b+1$ 的板 $P$，$b\ge m$，中面镜为 $\theta$。任何出盒路都碰六板之一。先限在一张板，用足够大的对称有限横截面和足够深的两半盒包含 $D$，保留其左部 $L_-$，两根均在左。右部 $L_+$ 是左部的几何镜像，两部间无直接边。以下所有内板站及其至镜像站的法向最近邻路径都在板内。

保持左部的内部键不动，将其它边补至 $K$，得 $D_1$。令 $D_0$ 只含左部内部键及其入板键，板内无边，右部孤立。原图加孤立站后介于这两步所允许的左内键固定、其余键可变的图族中。把并流分量不碰板的质量记为 $m_{ij}$，第一份有源流用 $D_i$，另一份无源流用 $D_j$，以两图无源配分之积归一。未碰板分量的内部权固定，给定其站集 $B$ 后其余因子为
$$
 \frac{Z_{D_i-B}}{Z_{D_i}}\frac{Z_{D_j-B}}{Z_{D_j}} .
$$
每个因子由 GKS 随补边非增。故原图碰板质量至多是 $D_1,D_1$ 的碰板质量。又 $m_{10}^2\le m_{00}m_{11}$，$m_{00}\le G_{D_1}(x,y)$，故只需估计 $D_1,D_0$ 的混合碰板质量再乘二。这是 H 引理 4.6 的论证。

把 $D_1$ 中右部内部键拆成左部内部键的镜像和额外平行键，入板键取左部入板键的镜像，正确的入板点是 $\theta p$ 而非 $p$。保留所有额外键计数。在左部连同入板边上，固定每条边的三色计数之和并逐单位编号。三色 $X,Y,Z$ 分别为 $D_0$ 无源流、$D_1$ 左部流、$D_1$ 右部镜回流。三色边强相同，固定总数后每份合法着色的权相同，另有尚未求和的 $D_1$ 板内配分。$X$ 在每点为偶，$Y$ 在板外的源为 $x\triangle y$。混合碰板事件正是 $x$ 在 $X\cup Y$ 中接到板。

对 H 引理 4.7 的注入作如下选择。以板上固定全序取从任一根最先可达到的板点 $p$，按能接到它的根分项，平手取 $x$。设此根为 $x$。沿 $X\cup Y$ 中只由并图确定的一条 $x$ 到 $p$ 路交换 $X,Y$。此时 $X$ 源为 $x,p$，$Y$ 板外仅余 $y$。冻结 $X$ 和所有接触下述集 $B$ 的颜色，其中 $B$ 是 $X\cup Y$ 中碰到严格早于 $p$ 的板点的全部分量。$B$ 不含根和 $p$，其出边必为 $Z$。在剩余非 $X$ 边上，$Y$ 子图板外仅余奇点 $y$，故在这些边的并图上存在一条 $y$ 到某板点 $q$ 的路，路内点均不在板上。选取只由剩余边集和 $y$ 决定的简单路，沿路交换 $Y,Z$。$X$ 仍由奇偶连接 $x,p$，早于 $p$ 的分量均未变。最后对新 $X\cup Y$ 用同一选路规则沿 $x$ 到 $p$ 的路交换 $X,Y$。从像中先按 $x$ 找回 $p$，逆做末步，已知 $X,B$ 后可找回中间那条路，因而能逆做中间及首步。这是逐项单射。$x=y$ 同理，只用一个分项。

整个注入对 $Y$ 的板上奇偶只改变 $q$，因为首末路径的端点相同。$Z$ 的板上奇偶也只改变 $q$。还原到实际板上，所需板内配分的源集只多对称差 $\{q\}\triangle\{\theta q\}$。沿这两点间长度至多 $2b$ 的法向最近邻路，在板内高温展开逐边切换奇偶，每条边支付至多 $1/\tanh K(e_1)$。故旧板内配分至多为新配分的统一常数倍。这个代价与可选板点数无关。若两点重合则没有代价。板外的两份源现在是 $x,\theta y$ 和真空。另一分项得到 $y,\theta x$。所以碰板总质量至多
$$
             C(G_{D_1}(x,\theta y)+G_{D_1}(y,\theta x))\lesssim A_r
$$
由补图、(17)–(18) 成立。逐板相加即得 (19)。

### 泡和球均值

置 $J_4=-\kappa_4/2$，$\pi_R$ 为 $Q_R$ 上的等概率，$M_R^*=R^3 A_R^2$，$d_R=J_4(\pi_R,\pi_R,\pi_R,\pi_R)/A_R^2$。以下逐条列出用 (19) 接入 H 第 4、5 章所需的估计。

* H 命题 2.2 的四行不等式在有限零场铁磁图上成立。把共同观察权取在一枚与各端距离 $\asymp R$ 的边长 $R/2$ 格块，距离常数允许依赖端点直径上限 $C_1R$。由 (17) 和 Cauchy，与 H 命题 5.2 的下界相同，得
  $$
       J_4(x_1,x_2,x_3,x_4)\ge c_{C_1}A_R^2 M_R^*/B_R .             \tag{20}
  $$
* 同一命题的上界为 $d_R\lesssim M_R^*/B_R$。其中 H (5.5)–(5.8) 只用有限图的正预测、换源与 H 引理 4.6，传到自由极限只需固定根的有源加无源分量紧。由 (19) 和 $A_r\to0$，此紧性对每个模型成立。所需的无限格剩余求和为
  $$
     \sum_v G(\pi_R,v)^4\le C R^3 A_R^4 .
  $$
  在 $Q_{2R}$ 内直接用行和。外部距离 $2^jR$ 的项用 (18) 得几何因子 $2^{j(3-4(1-\varepsilon))}$，所选 $\varepsilon<1/4$ 足够。H (5.5) 近距比较 $G(\pi_R,v)\asymp G(\pi_R,w)$、$|v-w|_\infty\le R$ 由 (17) 成立。
* 若沿变化核和 $R\to\infty$ 有 $B_R/M_R^*\to\infty$，上项给每个固定 $D\ge1$ 的 $d_{DR}\to0$，因 $B_{DR}\ge B_R$、$M_{DR}^*\le C_D M_R^*$。在 H 定理 4.1 的证法中，最小化所产生的图可在整层内任意删站，故需要 (19) 对任意删图而非只对完整格成立。H 引理 4.2、4.3 是一般有限图上的删一簇矩和四点单调性，未用几何。取预测量支撑离被删厚球壳外界 $s\asymp hR$，其中 $h>0$ 先固定。原定理 (4.4) 右边的尺度因子仍为 $C_D\chi_R(d_{(D+1)R}A_s/A_R)^{1/4}=o_h(\chi_R)$，因为 (19) 上盖越出事件。有限宿主在每个核和尺度内先自由耗尽。于是 H (4.2) 对线性预测给出 $o_h(R^3\chi_R)$ 余项，(4.3) 是 H 定理 3.1 的直接推论。

在上述反设列上取协方差位移测度极限，按 (17)–(18) 其密度 $k$ 满足上一节的界，$p=2-\xi$、$a=1-\varepsilon$，且在每个紧环带有正下界。连续反射和径向化给 $k(t)>0$、$t k(t)$ 非增。对径向非负光滑紧支 $f$，写 $P_f(t)=\int f(x)k(|x-te_1|)\,dx$，并记
$$
 B_r(t)=\frac{1}{2rt}\int_{|t-r|}^{t+r}u k(u)\,du,\qquad c_r=B_r(r).
$$
这就是半径 $r$ 上球面概率的势，因 $p<2$ 而连续。H 命题 4.8 将上一项的预测上下界应用于 $||x|/R-r|<h$ 的球壳。用支在半厚度内、积分一的径向光滑概率作预测，壳上势是 $c_r+O_r(h^{2-p})$。光滑测试的卷积沿位移测度收敛在紧集上一致，所以删除该壳的方差损失，除以 $R^3\chi_R$ 后，在先取格距极限再令 $h\downarrow0$ 时为 $P_f(r)^2/c_r$。只需 $hR$ 大于固定作用跨度即可切断内外两端。

对壳内外的两个径向测试作极化，再分别逼近原点单位质量和半径 $t>r$ 的球面概率，得到
$$
                    k(t)=k(r) B_r(t)/c_r .
$$
令 $a(t)=t k(t)$。它为正、非增，且由 (17) 的固定比下界有 $a(t)\ge c t^{-1+\xi}$，$t\ge1$。因此对每个 $r>0$ 存在 $t_j\to\infty$ 使 $a(t_j-r)/a(t_j+r)\to1$，否则逐段迭代会给指数衰减。于是 $B_r(t_j)/k(t_j)\to1$，故 $k(r)=c_r$。这一步不需要格点一阶导数。现在 $a(t)$ 在每枚居中区间上等于它的均值，因而是仿射函数。正性和单调性使它为常数。位移协方差正比于 $1/|x|$。

所以沿任意 $B_R/M_R^*\to\infty$ 的列都有 $\chi_{R/2}/\chi_R\to1/4$，即 $M_{R/2}^*/M_R^*\to1/2$。又 $B_R-B_{R/2}\lesssim M_R^*$，故全族存在统一 $C$ 使
$$
             B_R/M_R^*\le C+\tfrac34 B_{R/2}/M_{R/2}^* .
$$
向下迭代得 $B_R\asymp M_R^*$。因外壳平方和也至少为 $c M_R^*$，再迭代得 $A_R/A_r\gtrsim(r/R)^{3/2-\xi'}$，其中 $\xi'>0$。这给 (3) 的下幂。同时 (20) 给任意固定相对直径的四端严格下界，对每条切线的任意四个非零非负 Schwartz 窗都有严格负的混合四阶累积量。

### 严格上幂

若 $\limsup_{R\to\infty}\sup_J\chi_{2R}/\chi_R\ge4$，在半径 $2R$ 抽取反设列的归一场极限。由于 $t k(t)$ 非增，$\int_{Q_{1/2}} k\ge\tfrac14\int_{Q_1} k$，此处 $Q$ 表连续立方体。因边界无质量，必取等号。于是 $t k(t)$ 至少在 $(0,1)$ 为常数，由实解析性在整个正轴为常数。

下面只需协方差解析，无需四点核已连续。固定三个互异共线中心 $-e_1,0,e_1$，各用半径 $h$ 的非负光滑紧支概率磨光。以 $z$ 为余下一点，记真空连通四点对这三窗的配对为 $u_h(z)$。零场换源给 $-\kappa_4$ 受任一配对的二点乘积两倍控制，此不等式对非负测试传到极限。总能将 $z$ 与远离它的中心配对，故 $u_h$ 是绝对值至多 $C/(1+|z|)$ 的密度，$h<1/10$ 时常数统一。若一张坐标面分隔 $z$ 的邻域与三枚窗，则对任一支于该邻域的光滑测试 $f$，$X(\Delta f)$ 的反射范数为零，因为库仑核远离原点调和。由反射 Cauchy 与三场乘积配对即零，每个二点配对的对应项也为零。所以 $u_h$ 在三窗的坐标包围盒之外调和。

令 $h\downarrow0$，取局部弱星极限，即得全局有界、在有限线段外调和且无穷处趋零的函数。有限线段在三维对有界调和函数可去。例如在横向距离 $[\epsilon^2,\epsilon]$ 内用对数线性截断，截断梯度平方积分为 $O(1/|\log\epsilon|)$，沿线段外的固定两端再截断。测试截断平方乘函数给局部有限 Dirichlet 能量，再按 Cauchy 撤去截断得到弱调和。故极限恒零，与 (20) 在一个给定分离正测试上的负缺口矛盾。这个共线取窗法也可参照 [Wang，定理 A 的连续反射论证][wang]。从而全族大半径 $\chi_{2R}/\chi_R\le4-\delta_0$，$\delta_0>0$。迭代得 (3) 的严格上幂。

### 从幂到接线

下面只需[全尺度泡与接线臂][bubble]中由已知 $B_r\asymp r^3q(r)^2$ 到正臂及单盒接线的部分，不需要再作无记录区间反证。具体的量词和常数如下。

1. 由 $G(z)\to0$ 及 [Aizenman–Duminil-Copin–Sidoravicius，定理 1.2][ads]，每个模型临界自发磁化为零。有限盒全正边界的中心磁化 $a_r^+$ 随半径递减，其在有效耦合上的连续性、核族紧性和已证的 $\beta_c$ 连续性给 $\sup_J a_r^+\to0$。这是 Dini 定理。故所有壁深度估计在有限个起始半径上的常数一致。
2. 记 $g_r=\sqrt{q(r)}$，$b_r=1/(r^3g_r)$。由[正场四阶估计][mag]的有限图式和[有限程求和][bubble] (3)，齐次磁化 $m(h)$ 满足 $m(t b_r)\le C g_r(t^{1/3}+t^\tau)$，$0<t\le1$，其中 $\tau>0$ 统一。确实该式只用 $B_r/(r^3 A_r^2)\lesssim1$ 及 (18) 的固定 $\varepsilon$。超出 $r$ 的各壳按共同幂概括。可选固定小 $c$ 使 $m(c b_r)\le g_r/4$。
3. 在全正半空间外深度 $n$ 的磁化记为 $p(n)$，$D(A)=\min\{n:p(n)\le A\}$。取 $h=c b_r$，在离全正壁 $n+m$ 至 $D(g_r)-1$ 的带内加场 $h$，$n=D(g_{r/2})$。以 $m$ 层作分隔，按 [有限程壁估计][bubble] (4)，
   $$
     (D(g_r)-D(g_{r/2})-m)_+\, h g_r\le C r^{-2}.
   $$
   其上界只用[正补偿分隔不等式][barrier]，在分隔层有 $p(n)+m(h)\le Cg_r$，选直径 $\theta r$ 的补丁使内二点 $\gtrsim q(\theta r)$ 足够大，$\theta$ 可由共同幂一次选定。下界由对壁源与带源的交叉压强积分得到。有限环面先固定核、$r$、壁深度，再取大体积极限即可，不要求全族共同的体积速率。逐二幂相加得 $D(g_r)\le C r$，故由固定倍径和 GHS 的六面次可加性，$a_r^+\le C g_r$。
4. [单盒接线的壳预算和吸收][bubble] (6) 现在可取共同的 $K$。具体对 $Q_r$ 单独钉正后的磁化 $m_1$，在 $16r\le l\le C_\epsilon r$ 的一张厚壳 $F_l$ 上有 $\max m_1\le\epsilon g_l$。所需输入为[壳预算][shell]的正源分隔、(3) 下的几何级数和对厚壳的坐标镜像比较。后者在此由同侧序直接给出，镜面只要把钉正盒和被反射点分开即可。事实上沿一个坐标向钉正盒翻折时，固定镜像对的和，钉正自旋只在靠近盒的一侧，异号域在该侧的符号条件律具有非负场，故向内点的磁化较大。以其余坐标作同侧比较时可取面对角镜。或按上述 (6) 的三步反射将壳点送入固定比例体积的中间壳，所有 $O(m)$ 位移由正键路径支付。

   把外部另接为一组，单独钉正产生的磁化 $m_2$ 在该壳上至多 $C g_s$。两组分别接线后的二点记为 $d$。由 [Ding–Song–Sun][dss] 的共同场比较，接线图上两端至壳点的磁腿分别至多 $m_1+d m_2$、$m_2+d m_1$。例如先给第一端钉正，另一端等于两符号时的磁化之差至多 $2m_2$，二者的中点至多 $m_1$。中点界可直接对第二组的正负大场用 Ding–Song–Sun 定理 1.1，以第二组场为共同背景、第一组正场为增量，再用整体翻号。壳内最小二点至少 $c q(l)$。H (3.3) 对两个接线端按相反比例加权、优化比例后得
   $$
             d\le C (\epsilon+d g_s/g_l)(g_s/g_l+d\epsilon).
   $$
   先选充分小 $\epsilon$，再取 $s/r$ 充分大，使 $g_s/g_l$ 也充分小，可将含 $d$ 的项吸收到左侧。得 $d\lesssim g_s/g_l\lesssim_\epsilon g_s/g_r$，即 (4)。对有限外部组先在无限格计算，用有界支撑场取极限，再用 GKS 回到任意有限子图。这样不需要在非对称的有限宿主上使用镜像序。

## 与固定核问题的距离

取 $J_t$ 的固定端点 $0,1$。沿路径逐段用 (1) 的费用没有趋零，因为需要步长至少比 $1/\chi_R$ 更小而 $\zeta<1$。即使能把 $\zeta$ 提到一，直接累加仍会留下发散的尺度因子。对本题真正应比较的是归一化后的磁读数。两个不同有效耦合的临界态在微观上通常就能用局部能量分辨，整盒总变差只适合作为核随尺度接近时的工具。(10) 消去了一部分局部能量噪声，仍要求两参数接近。后续应在去掉局部能量和磁振幅以后寻找临界切向抵消，或直接比较连续切线。

[sharpness]: https://arxiv.org/abs/1502.03050
[dss]: https://arxiv.org/abs/2107.09243
[huang]: https://hexagonmath.org/2612.02399v2
[wang]: https://hexagonmath.org/2612.02303v2
[ads]: https://arxiv.org/abs/1311.1937
[scale]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/scale.md
[upper]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/upper.md
[bubble]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/bubble.md
[mag]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/paper/magnetization.tex
[barrier]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/paper/barrier.tex
[shell]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/paper/shell.tex
