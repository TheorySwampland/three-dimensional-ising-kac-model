# 临界核邻域内的整盒比较

本页证明一项局部的跨核估计。记 $R=a^{-1}$，$K=\beta_c(J)J$，$K'=\beta_c(J')J'$。两端都在自身临界点。固定有限作用范围，记 $\delta=\lVert K-K'\rVert_\infty$，$\chi_R(K)=\sum_{z\in Q_R}G_K(z)$，$Q_R=[-R,R]^3\cap\mathbb Z^3$，$G_K(z)=\langle\sigma_0\sigma_z\rangle_K$，$q_K(R)=G_K(\lfloor R\rfloor e_1)$。用 $\mu_K$ 表示零外场的无限体积自由态。所有幂估计从 $R\ge1$ 开始。

**主要结论。** 在下述严格幂和接线臂输入下，存在 $1/2<\zeta<1$，使
$$
 d_{\mathrm{TV}}\big((\mu_K)_{Q_R},(\mu_{K'})_{Q_R}\big)
 \le C\min\{1,(\delta\chi_R(K))^\zeta\}.                         \tag{1}
$$
右边只需一端的易感率。若 $\delta\chi_R(K)\to0$，则两端任一共同非零非负 Schwartz 参考窗 $p$ 的原始方差之比趋于一，按各自 $p$ 归一后的全部 Schwartz 混合矩之差趋于零，场律在 $\mathcal S'$ 中具有相同的子列极限。下文给出实际尺度误差以及作用核族上常数的取法。

采用 [Kac 旧稿][base] 的候选输入，可令 $J,J'$ 取遍
$$
 \mathcal J_{m,c,C}=\left\{
 \begin{array}{l}
 0\le J\le C,\quad J(0)=0,\quad J(z)=0\ (\lVert z\rVert_\infty>m),\quad J(e_1)\ge c>0,\\
 J\text{ 具立方对称性，满足坐标和面对角站镜的镜像序}
 \end{array}\right\}.
$$
例如 $J_t(z)=\mathbf 1_{\{|z|_1=1\}}+t\mathbf 1_{\{|z|_1=2\}}$，$0\le t\le1$。在本族中可把 $\delta$ 换为 $C'\lVert J-J'\rVert_\infty$。因而对 $t_R\chi_R(K_{\rm nn})\to0$，可用最近邻全极限得到 $X_{J_{t_R},1/R}\Rightarrow X_{\rm nn}$。这没有覆盖固定 $t>0$。本页的跨核推导以列出的实际格点输入为条件，有限程输入仍保留旧稿的核验状态。

## 有限图中的长键剥离

以下小引理不依赖临界幂。对有限零场铁磁图，$A,B$ 为站点集，记 $\sigma_A=\prod_{i\in A}\sigma_i$，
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
这里两组各接为一个自由站，可先只取有限外集。由 [Kac 场稿末节][field] 和[接线推导][wire]，(4) 用单盒接线吸收与全正臂上盖即可。对任意有限删图或点态减弱耦合，(4) 的左边由补图及 GKS 控制，右边保持对应强端的 $q$。

由[双副本偶图样比较 (4)][even]，在上述任意有限零场弱图上，若 $F$ 只读 $Q_r$，$H$ 只读 $Q_s^c$ 且翻号偶，则
$$
 |\operatorname{Cov}(F,H)|\le C\frac{q(s)}{q(r)}E|F| E|H| .       \tag{5}
$$
该比较也适用于对称化 $F$ 后的全部有号测试。具体地，取 $C_0$ 足够大使 (4) 右边至多 $1/2$。把内外两组图样分别模掉整体翻号后，两份联合概率表对边际乘积的相对误差由 $C d^2$ 控制。若原本只 $H$ 为偶，用全局翻号对称性将 $F$ 替换为其偶部即得。这个步骤只用有限图的两组接线量，无需假定沿耦合插值仍临界。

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

## 有限程输入的量词

这里标出把旧稿用于变化核列时要补的统一性。下文依赖所引各页的实质引理，未将其视为已形式化定理。

**镜像序。** 对每个坐标、面对角过格点镜 $\theta$，要求同侧开半空间中任意不同 $x,y$ 有 $J(x-y)\ge J(x-\theta y)$。若各正超水平集补入原点后是立方对称凸集截格，则由同侧法距 $a,b>0$、$v=x-\theta y$ 及反射线性部 $S$，有 $x-y=(av+bSv)/(a+b)$，故此条件成立，参见[模型说明][model]。它同时给坐标键中镜的同侧序。$J_t$ 在 $0\le t\le1$ 时属于该类，$t=1$ 有 24 个非零位移。旧稿中 [厚板预测][reflection]、[亚临界上幂][upper]、[全尺度泡][bubble]、[非高斯场][field] 仅需上述过格点镜或能推出相同反射正性输入的条件。键中镜条件另用于[镜像奇观测][vector]。这里始终只在连续极限使用反射正性。

**基本尺度。** 在 $\mathcal J_{m,c,C}$ 中，$\beta_c$ 一致远离零和无穷。任意有界位移的 GKS 补路都可用最近邻，成本一致。这足够统一[尺度 (1)–(5)][scale]中弱 MMS、临界通量下界、厚壳容量以及 $\chi_r/\chi_s\lesssim(r/s)^{1+\epsilon}$，其中正障碍用的是 [Ding–Song–Sun][dss]。尺度稿中的 $D_s$ 递推只需要共同的固定倍率常数与共同的线性下界。[厚板 (1)–(7)][fold]可以取统一厚度及最近邻入板路径，路径激活成本有共同正下界。对于各模型内部的有限图耗尽，先固定该模型和所用半径，不需要指定全族共同的有限体积误差率。

**上幂。** [厚板预测 (3)–(5)][reflection] 中的切口宽度和平移高度只依赖 $m$，对固定磁窗，固定格数平移的 $L^2$ 费用一致为 $O(R^{-1})$，由前述格块估计即可。故任意变核亚临界列的场极限保留坐标及面对角多项式反射正性。若[亚临界上幂 (1)][upper] 的统一版失败，直接允许该稿两次反证的第 $j$ 项使用核 $J_j$。所用正温下界来自高温路径和，因 $\beta$ 充分小时整格易感率全族一致有界。只需 $\beta\ge\beta_*>0$ 即有共同的弱 MMS 成本，无需先证明变化核列上的亚临界相关长度连续。每一项分别有 $\chi_\infty<\infty$，故各自选择最大点。倍程界、正归一窗方差及有限图反泡下界只用上述共同常数。所得[库仑端点及四点不相容][spectrum]完全在连续极限中。于是 $\chi_s/\chi_r\lesssim_\eta(s/r)^{2+\eta}$、$B_s/B_r\lesssim(s/r)^{1-\epsilon'}$ 对族一致，$\epsilon'>0$。前者给 $q(s)\to0$，后用 [Aizenman–Duminil-Copin–Sidoravicius][ads] 逐核得到临界全正臂趋零。

**壁深度的初值。** 由 (2) 后的逆温连续性，临界有效耦合构成紧集。有限盒全正边界的中心磁化是其连续函数，随半径单调降到零，故由 Dini 定理在核族上统一趋零。这样[全尺度泡 (4)][bubble] 求和时有限个起始深度有共同上盖。正场估计用固定 $\eta_0=1/4$，分隔补丁的相对直径由共同的 $q(s)/q(r)\lesssim(r/s)^{1-\eta_0}$ 选定。给固定 $\delta_0>0$，记录半径 $r$ 处采用 $\eta=\delta_0/4$ 后，$a_r^+\le K_{\delta_0}\sqrt{q(r)}$ 的常数可对族统一。

**全尺度泡。** 若 $B_s/(s^3q(s)^2)$ 在族上无界，固定 $\delta_0$ 后存在跨模型的任意长无记录区间，因有界记录间隔配合共同倍程界会给全族同一上界。在每个坏模型中按[记录半径][record]取 $r,R$。[选壳 (1)–(10)][annulus]中的 $q$ 高度、完整区 Harnack、长腿收缩及标点下尾只用前述尺度常数和固定深度区间。[全尺度泡 (6)–(9)][bubble]中只允许接线盒常数依赖 $K_{\delta_0}$，前两项的指数下尾常数不依赖记录参数。故仍可先令 $\delta_0\downarrow0$，再取足够长的无记录区间得到[稀薄附板集 (6)][power]。其[平面投影排除][projection]只用统一的尺度界、单个模型中的删簇公式以及沿序列的协方差弱收敛，无需相邻项来自同一模型。这给共同的 $B_s\asymp s^3q(s)^2$。外壳差 $B_s-B_{s/2}\asymp s^3q(s)^2$ 给反向严格滑动幂，和上面的泡上幂合成 (3)。壁深度和接线吸收于是给 $a_r^+\lesssim\sqrt{q(r)}$ 和 (4)，各常数可统一。这里也说明了[非高斯场稿][field]的严格负四窗结论对本族的每条发散实半径列取场极限后都有效。任意不满足镜像序的核，单独使用[严格幂与四窗][power]只能得到其指定的公共非高斯子列。

## 与固定核问题的距离

取 $J_t$ 的固定端点 $0,1$。沿路径逐段用 (1) 的费用没有趋零，因为需要步长至少比 $1/\chi_R$ 更小而 $\zeta<1$。即使能把 $\zeta$ 提到一，直接累加仍会留下发散的尺度因子。对本题真正应比较的是归一化后的磁读数。两个不同有效耦合的临界态在微观上通常就能用局部能量分辨，整盒总变差只适合作为核随尺度接近时的工具。后续应在去掉局部能量和磁振幅以后寻找临界切向抵消，或直接比较连续切线。

[base]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/ATTEMPT.md#L92
[model]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/model.md
[sharpness]: https://arxiv.org/abs/1502.03050
[dss]: https://arxiv.org/abs/2107.09243
[ads]: https://arxiv.org/abs/1311.1937
[even]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/fk/even.md
[wire]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/fk/mixing.md
[record]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/paper/record.tex
[scale]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/scale.md
[power]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/power.md
[field]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/field.md
[reflection]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/reflection.md
[upper]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/upper.md
[spectrum]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/spectrum.md
[bubble]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/bubble.md
[fold]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/fold.md
[annulus]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/annulus.md
[projection]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/projection.md
[vector]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/vector.md
