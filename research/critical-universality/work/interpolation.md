# 临界插值、切向热荷与磁场律

本文给出三个不同强度的结果，均在原格坐标下比较。记 $R=a^{-1}$，$A(z)=\mathbf1_{\{|z|_1=1\}}$，$B$ 是对称、非负、有限支撑核，$B(0)=0$，$J_t=A+tB$，$0\le t\le1$。特别可取 $B=\mathbf1_{\{|z|_1=2\}}$。写 $\beta(t)=\beta_c(J_t)$，$K_t=\beta(t)J_t$。无向键在 Boltzmann 指数中计一次。

* **只用最近邻端与经典不等式。** 对 $t_R\chi_R^{\rm nn}\to0$，两端在各自精确临界点的磁场有相同极限律。$\chi_R^{\rm nn}=\sum_{|x|_\infty\le R}G_{\rm nn}(x)$。允许 $t_R=R^{-2+\epsilon}$，其中 $\epsilon>0$ 取充分小。另有固定任意 $t$ 的全阶原格单调夹逼，夹逼中的最近邻温度一般偏离临界。
* **路径上一致热首项的条件推论。** 只要求精确临界点的估计。普通热首项的余量多出任意严格幂，即能识别 $\beta'$，得到 $C^{1,\alpha}$ 正则性，以及比调温窗口 $T_R^{-1}$ 宽一个严格幂的跨核比较。识别使用环面上两个距离的二点比和一维变量代换。无需对无限体积临界能量求导，也无需假设比热发散。
* **固定两端的充分条件。** 对一枚具体的立方不变有号双键密度，若扣热后的外部条件期望有 $O(r^{-3-\epsilon})$ 界，加上奇通道首项，就推出全律。可将幂界放宽至共同的可和包络。下面给出消去接触项的证明，并允许环面上先走一条有限尺寸调温曲线。

后两项所列的路径一致输入尚未对 $0<t\le1$ 全部建立，尤其普通热首项的正幂余量不能直接支付三维体积。第一项为随 $R$ 改变核强度的结果，不能给固定 $t>0$ 的结论。

## 临界曲线与全阶夹逼

[临界温度的严格单调性与局部斜率界](https://www.statslab.cam.ac.uk/~grg1000/papers/jsp63-817.pdf)见 Aizenman–Grimmett（1991）。下面给出所需的单向版本，并直接保留任意自旋单项的导数比较。若 $V$ 是有限零场铁磁图，写 $\sigma_U=\prod_{x\in U}\sigma_x$，重复指标按奇偶消去。对于任意两点 $x,y$ 及连接它们的一条长 $m$ 的简单图路 $P$，若路上各键 $K_e\ge b>0$，则

$$
  0\le \operatorname{Cov}(\sigma_U,\sigma_x\sigma_y)
     \le (\tanh b)^{-m}
          \sum_{e\in P}\operatorname{Cov}(\sigma_U,\sigma_e).
  \tag{1}
$$

证明。以 $p_e=1-e^{-2K_e}$ 作 FK 表示。$F$ 表每个分量都含偶数个 $U$ 中点的事件，$I_P=\prod_{e\in P}\omega_e$，$\omega_e$ 是开边指示量。因 $F$ 与 $\sum_{e\in P}\omega_e-I_P$ 都递增，由 FKG 有

$$
 \phi(F\mid I_P=1)-\phi(F)
 \le \frac{\sum_{e\in P}\operatorname{Cov}_\phi(\mathbf1_F,\omega_e)}
           {\phi(I_P=1)}
 \le \frac{\sum_{e\in P}(p_e/2)\partial_{K_e}\langle\sigma_U\rangle}
           {(\tanh b)^m}.
$$

最后用有限能量下界及直接微分。条件于路全开等同于约束路上所有自旋一致，亦即让各路键趋于无穷。这比只约束 $x,y$ 一致多加若干铁磁约束，由 GKS 其对 $\langle\sigma_U\rangle$ 的增益至少为 $\operatorname{Cov}(\sigma_U,\sigma_x\sigma_y)/(1+\langle\sigma_x\sigma_y\rangle)$。这给出 (1)，允许 $K_{xy}=0$。

令 $D_X$ 对全部耦合作方向 $X$ 的导数。在自由盒内每条 $B$ 键取按坐标顺序的最短 $A$ 路，盒使整条路仍在其中。每一枚 $A$ 键被使用的加权次数一致有界。故只要近邻强度至少为 $b$，就对每个 $U$ 有

$$
             0\le D_B\langle\sigma_U\rangle
                  \le C_{B,b} D_A\langle\sigma_U\rangle .
  \tag{2}
$$

增加 $hB$ 夹在不改变和增加 $C_{B,b} h A$ 之间，沿直线积分即可。可在盒上接一枚鬼点表示同一非负外场，$U$ 中按需加入鬼点。因此正场磁化的同一比较也成立。取热力学极限再令正外场趋零，或直接用零场磁化率与锐性刻画临界点。由 $0<\beta(1)\le\beta(t)\le\beta(0)<\infty$，在临界逆温区间稍放宽的正紧区间内可取同一 $b$。从 $s$ 到 $t\ge s$，在逆温 $u$ 下有

$$
   \langle\sigma_U\rangle_{uJ_s}
   \le\langle\sigma_U\rangle_{uJ_t}
   \le\langle\sigma_U\rangle_{(u+C u(t-s))J_s}.
$$

因而 $\beta(s)/(1+C(t-s))\le\beta(t)\le\beta(s)$，尤其 $\beta$ 为 Lipschitz。上式取 $u=\beta(t)$ 是固定两核的全阶夹逼，调温量为 $O(t-s)$，一般不能由此将右侧逆温改成 $\beta(s)$。全程未用任何有限程核临界连续性。

## 只用最近邻输入的扰动窗口

这里还可放宽至非平移不变的铁磁耦合 $K^{(R)}$，作用半径有一个共同上界，零外场。若

$$
     \delta_R=\sup_x\sum_y
        |K^{(R)}_{xy}-\beta(0) A(x-y)|,\qquad
     \delta_R\chi_R^{\rm nn}\longrightarrow0 ,
  \tag{3}
$$

则任意无限体积 Gibbs 态，以最近邻临界标准差归一后的场、全部 Schwartz 混合矩均趋于最近邻极限。换成本身在 $p$ 上的标准差仍然成立，均值也按该单位趋零。这直接适用于 $K^{(R)}=K_{t_R}$。

### 最近邻端的依据

记 $g_s=\sqrt{G_{\rm nn}(\lfloor s\rfloor e_1)}$，$s\ge1$，下标小于一按一计。由最近邻原格现有证明，对某些 $1/2<a_0<b_0<3/4$ 有

$$
  c(r/s)^{b_0}\le g_s/g_r\le C(r/s)^{a_0}\quad(1\le r\le s),
  \qquad m_s^+\le Cg_s.
  \tag{4}
$$

$m_s^+$ 为距离 $s$ 处起全正边界的中心磁化。已对照本机 Lean 的 [严格滑动幂](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Lattice/BubbleFinal.lean#L34)、[根号幂定义](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Lattice/BubbleSliding.lean#L29) 与 [正臂估计](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Lattice/Wiring/Arm.lean#L67)。其中 $\nu$ 是最近邻临界态，范围为所有半径。在本机源码 `research/ising-i-lean/output/IsingI/Wired/Basic.lean` 的 `wiredArm (r+1)` 为半宽 $r$ 盒的正边界磁化。最近邻 MMS 与 (4) 给 $G_{\rm nn}(x)\asymp g_{1+|x|_\infty}^2$，故 $\chi_R^{\rm nn}\asymp R^3g_R^2\lesssim R^{3-2a_0}$。题设最近邻标准差 $s_R\asymp_p R^3g_R$，下盖取 $p$ 的一个正平台，上盖按单位物理盒分拆求和。于是 $0<\epsilon<2a_0-1$ 可用于上文的显式 $t_R$。

### 自由盒内的变化

固定大 $M$，取 $L=\lceil MR\rceil$，在 $Q_L$ 内将两种耦合沿线段 $K(u)$ 插值。令 $G_u$ 为自由盒零场二点矩阵，$H$ 为内键差的逐项绝对值矩阵。Lebowitz 四点上盖和 GKS 给逐项不等式

$$
          |\dot G_u|\le G_u H G_u.
$$

故最大行和 $S(u)$ 满足 $S(u)\le C\chi_L^{\rm nn}+\delta_R\int_0^u S(v)^2\,dv$。这里初值由自由态单调性与 (4) 得到。因 $M$ 固定，$\delta_R\chi_L^{\rm nn}=o(1)$，于是 $S(u)\lesssim\chi_L^{\rm nn}$ 一致成立。

对任意 $2n$ 枚自旋标签 $x_i$，有

$$
  0\le\operatorname{Cov}(\prod_i\sigma_{x_i},\sigma_y\sigma_z)
   \le\sum_i G_u(y,x_i)
          \left\langle\sigma_z\prod_{j\ne i}\sigma_{x_j}\right\rangle_u .
$$

确实在两流的并图上，协方差保留总源 $y,z,x_1,\ldots,x_{2n}$ 且 $y,z$ 不连通的权。含 $y$ 的分量必有一枚 $x_i$，逐项对 $y,x_i$ 换源即可。标签可重合。再对余下乘积用 Wick 上盖。若每个自旋位置乘固定有界窗并在盒内求和，每条导数中的两条腿和 $H$ 至多付 $|Q_L|\delta_R S(u)^2$，其余 $n-1$ 对至多各付 $|Q_L|S(u)$。所以除以 $s_R^{2n}$ 后，各阶混合矩变化至多 $C_{M,n,f}\delta_R\chi_L^{\rm nn}=o(1)$。奇矩为零。

### 任意边界的费用

令 $m(u)$ 为同盒全正边界的磁化向量，$d_x$ 为到盒外距离。外部键形成非负场，沿线段的场导数以 $b_x=\delta_R\mathbf1_{d_x\le m}$ 为上界，$m$ 是共同作用半径。由 GHS 三阶累积量非正及正背景的截断二点至多为零场二点，

$$
     \dot m(u)\le G_u\big(Hm(u)+b\big)
     \quad\text{逐项成立}.
$$

例如一条内键 $ij$ 的导数由 $m_i\operatorname{Cov}(\sigma_x,\sigma_j)+m_j\operatorname{Cov}(\sigma_x,\sigma_i)$ 控制，负向改键由 GKS 舍去。初值 $m_x(0)\le C g_{d_x}$，故 $\|m(0)\|_1\le C L^3g_L$，这里用 $b_0<1$。又 $\|b\|_1\le C_m\delta_R L^2$，$L^2\lesssim L^3 g_L$。因 $G_u$ 对称，对向量一次范数作 Grönwall 即得

$$
   \|m(u)\|_1\le C L^3g_L,\qquad
   \sum_x (m_x(1)-m_x(0))_+
                \le C\delta_R\chi_L^{\rm nn} L^3 g_L.
$$

在支撑落于 $Q_{L/2}$ 的固定物理紧窗上，任意 Gibbs 态和同耦合自由盒之间，可各自与全正边界作单调耦合。两者均夹在全正和全负边界之间。因此以 $s_R$ 归一的磁窗的一次距离至多

$$
          C_f g_{L/2}/g_R+C_{M,f}\delta_R\chi_L^{\rm nn}.
$$

先送 $R\to\infty$ 再送 $M\to\infty$ 即可。对有限组窗同时耦合也成立。高阶一致可积性可在每个半宽 $R$ 的小盒中直接取得。对非负有界权，正边界下沿该权加正场，二阶导数至多为自由盒零场方差，由上述行和界至多 $C s_R^2$。正边界初始均值至多 $C s_R$。于是上尾有统一高斯界，下尾用负边界对称，任意实窗可拆正负部。小盒中心任取，所有常数一致。利用单位物理盒上 Schwartz 上确界可和，Minkowski 给各阶尾截断，也给统一二阶 Schwartz 半范数。核空间的 Lévy 连续定理或 Hermite 负阶紧性遂给 $\mathcal S'$ 收敛。最近邻端的极限与规范见[最近邻证明入口](../input/README.md)。

## 只在精确临界处要求的输入

从这里起，$g_r=g_r(t)$ 是该核的磁单位，$h_r=h_r(t)$ 是热单位，$g_1,h_1\asymp1$。$h_r$ 不指外场。令 $T_r=r^3 h_r$。条件于半径 $s$ 盒外的算子记作 $P_s$，中心由上下文指定。记 $F^\circ=F-E F$，均值随所在宿主。一个对称键方向 $D$ 在站点 $z$ 的密度写作

$$
       D_z=\tfrac12\sum_u D(u)\sigma_z\sigma_{z+u}.
$$

取下列假设，常数与幂在 $t\in[0,1]$ 上一致。乘以常数的半径按最近整数取整，支撑范围以内的不等式可直接调常数。

1. **尺度。** $G_t(x)\asymp g_{1+|x|_\infty}^2$，且在 $1\le r\le s$ 有
   $$
         c(r/s)^{b}\le g_s/g_r\le C(r/s)^{a},\qquad
         c(r/s)^{d}\le h_s/h_r\le C(r/s)^{e},
         \qquad 0<a\le b<3/2,\quad 0<e\le d<3 .
         \tag{5}
   $$
2. **局部投影。** 若 $U$ 支在半径 $r$ 盒，$s\ge C_*r$，则
   $$
        \|P_s U^\circ\|_\infty\le C\|U\|_\infty
               \begin{cases}
                   g_s/g_r & U\text{ 翻号奇},\\
                   h_s/h_r & U\text{ 翻号偶}.
               \end{cases}
         \tag{6}
   $$
3. **热方向非退化。** 对任意大整数 $r$，取 $x=0,y=re_1$，有在 $Q_{3r}$ 内至少 $cr^3$ 个站 $z$ 与 $x,y$ 都相距 $\asymp r$，满足
   $$
      \operatorname{Cov}((J_t)_z,\sigma_x\sigma_y)\ge c h_r g_r^2 .
      \tag{7}
   $$
4. **只消去一个具体方向的热首项。** 存在有界实数 $\lambda(t)$，初始不要求连续，及 $\gamma_0>0$，使 $W=B-\lambda(t)J_t$ 满足
   $$
                  \|P_s W_0^\circ\|_\infty\le C h_s s^{-\gamma_0}.
       \tag{8}
   $$

全部 (5)–(8) 只在无限格临界自由态要求。若已有热线性泛函 $\ell_t$，则候选为 $\lambda(t)=\ell_t(B_0)/\ell_t((J_t)_0)$。最近邻旧稿的 [热首项 (1)](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/rank.md)、[热双臂分离 (1)](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/separation.md)、[奇首项 (2)](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/higher/signed.md) 及 [热协向量 (3)–(5)](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261213-single-source-dynamics/work/thermal.md) 给出对应候选机制。后者所用 $d<2$ 强于这里的 $d<3$。仅知道每个固定核各有一组常数还需交代一致性。

## 有限环面的热响应

记 $E_L$ 是边长 $L$ 的临界零场周期环面期望。环面距离取最短周期距离。对 $s\le L/8$，$P_s$ 的值只依赖厚为作用半径的外层。每种有限外层图样在无限格均有正概率，内部规格与环面完全相同。因此 (6)、(8) 在环面上也成立，换为环面均值只损失因子二。下文凡用互不相交盒的乘积投影，盒间均留出超过作用半径的空隔，故给定共同外部后各内部独立。尺度不足固定常数时直接保留相应变量。

取 $x_i$ 共 $n$ 枚，互距在 $[c_0 r,C_0 r]$ 中，$r\le c_1 L$，记 $S=\prod_i\sigma_{x_i}$。取各磁点的互隔小盒，半宽取 $r$ 的充分小固定倍，各自投影至盒外，所得因子范数 $O(g_r)$。再在包围整组的 $O(r)$ 盒上用 (6)，给出

$$
    |E_L S|\le C_n g_r^n,
    \qquad |E_L S-E S|\le C_n g_r^n (r/L)^e
                 \quad(n\ \text{偶}).
    \tag{9}
$$

第二式中构形在一个可提升到原格的 $O(r)$ 盒内。确实，乘积投影后的函数仍局部、翻号偶，条件到尺度 $L/8$ 后与原格均值的差受 (6) 控制。对 (7) 内的三组分开标签，还可先将 $(J_t)_z$ 减原格均值后投影，付 $O(h_r)$。其环面与原格均值差 $O(h_L)$。这给

$$
 \big|\operatorname{Cov}_L((J_t)_z,\sigma_x\sigma_y)
             -\operatorname{Cov}((J_t)_z,\sigma_x\sigma_y)\big|
      \le C h_r g_r^2 (r/L)^e .
    \tag{10}
$$

现在规定 $0<\gamma<\min(\gamma_0,3-d)$。令 $D$ 是任意有界、共同有限支撑的对称键方向，以 $b_s^D=h_s$ 作上盖。若 $D=W$ 则可用 $b_s^D=h_s s^{-\gamma}$。记 $\partial_D$ 为环面耦合的方向微分，方向在求导时冻结。于是

$$
 \frac{|\partial_D E_L S|}{g_r^n}
 \le C_n\left[
           \sum_{u\lesssim r} u^3 b^D_u+
           \sum_{r\lesssim u\lesssim L} u^3 b^D_u h_u/h_r\right].
    \tag{11}
$$

此后各尺度和只取二幂，有限倍重叠无碍。为证 (11) 按 $1+\min_i|z-x_i|_\infty\asymp u$ 分层处理 $E_L[D_z^\circ S]$。

* 若 $u\ll r$，先在 $z$ 与最近磁点各自的 $u$ 级小盒投影，范数积为 $O(b^D_u g_u)$。两者合成一枚翻号奇的 $O(u)$ 局部函数，再投到 $r$ 级小盒外，给 $O(b^D_u g_r)$。其余各磁点各付 $O(g_r)$。
* 若 $u\asymp r$，独立投影各标签即够。
* 若 $u\gg r$，$D_z^\circ$ 在 $u$ 级小盒付 $O(b^D_u)$。把 $S$ 减均值并按 (9) 先投各端再向外投整组，付 $O(g_r^n h_u/h_r)$。奇数 $n$ 的期望及导数恒为零。

每层站数 $O_n(u^3)$ 即证。特别，当 $r\asymp L$ 时右边至多 $C_n T_L$，方向 $W$ 时至多 $C_n T_L L^{-\gamma}$。对普通方向及 $r\le c_1 L$，右边还至多 $C_n T_L(r/L)^\zeta$，其中任意固定 $0<\zeta<\min(e,3-d)$ 即可。这是对 $T_u/T_L\lesssim(u/L)^{3-d}$ 乘 $h_u/h_r\lesssim(r/u)^e$ 求和。

### 两次微分

在 $r\asymp L$ 取两枚磁点 $x,y$。对有界普通方向 $D'$，有

$$
 |\partial_D\partial_{D'}G_L(x,y)|
   \le C g_L^2 T_L
       \begin{cases}
         T_L & D\text{ 普通},\\
         T_L L^{-\gamma} & D=W .
       \end{cases}
   \tag{12}
$$

下面给出含切向增益的证明，以免用未建立的近临界估计。令 $U=D_z^\circ$，$V=D_w'^\circ$，$s=1+|z-w|_\infty$，$d_z=1+\operatorname{dist}(z,\{x,y\})$，$d_w$ 同理，$l=\min(d_z,d_w)$。每项为 $E_L[(\sigma_x\sigma_y-G_L(x,y))UV]$。

* 若 $s\ll l$，先将 $U,V$ 各自投至 $s$ 级，合并后减均值。所得函数支在 $O(s)$ 盒，范数 $O(b_s^D h_s)$。再投至 $l$ 级，范数 $O(b_s^D h_l)$。这个偶函数若靠近一枚磁点，则在 $l$ 级与该点的小盒预测相乘，按 (11) 的奇投影传到 $r$ 级。若 $l\asymp r$，直接独立投影。总上盖为 $C g_L^2 b_s^D h_l$。这里减掉 $E_L UV$ 后可去掉 $G_L(x,y)$；所有投影均在不接触磁点的阶段保持原配对。
* 若 $s\gtrsim l$，则 $s\gtrsim\max(d_z,d_w)$，由距离函数的 Lipschitz 性可知。上盖为 $C g_L^2 b_{d_z}^D h_{d_w}$。具体地，若两插入都靠近同一磁点且 $d_z,d_w$ 可比，就在这一尺度的三个分离小盒分别投影，乘积再按奇性传到 $r$ 级。若 $d_z\ll d_w$ 且靠近同一端，先合并 $U$ 与该磁点传到 $d_w$ 级，付 $O(b_{d_z}^D g_{d_w})$，再与 $V$ 的预测合并传到 $r$ 级。反序同理。靠近两枚不同磁点时分开做。任何与磁点相距 $\asymp r$ 的插入可单独投影。上述分拆中阈值均可依赖固定的 $r/L$；若两枚插入均距两磁点为正比例，只需四个分离小盒。减去的乘积项用 $|E_L UV|\lesssim b_s^D h_s\lesssim b_{d_z}^D h_{d_w}$。

有界距离下把相碰的标签直接视作一个小盒即可。第一类先对 $w$ 在 $z$ 周围求和，用 $l\asymp d_z$；第二类两位置分别求和。两类均由 $C g_L^2 (\sum_{u\le L}u^3 b^D_u)(\sum_{u\le L}u^3 h_u)$ 控制。这给出 (12)。

## 识别临界切向

固定 $0<\theta'\ll\theta\ll1$，以 $r=\lfloor\theta L\rfloor$，$r'=\lfloor\theta' L\rfloor$ 记两次轴向距离，令

$$
    F_L(K)=\log G_{L,K}(0,r e_1)-\log G_{L,K}(0,r'e_1),
    \quad f_L(t)=F_L(K_t),\qquad
    a_L(t)=\partial_{J_t} F_L(K_t).
$$

在整个路径上一致成立

$$
   |f_L|\le C,\qquad c T_L\le a_L\le C T_L,
   \qquad |a_L'|\le C a_L^2\quad\text{几乎处处}.
   \tag{13}
$$

确实，(9) 使两个 $G_L$ 分别与 $g_r^2,g_{r'}^2$ 可比，(5) 给比值上、下盖。先由 (10)、(7) 取 $\theta$ 充分小，再用 GKS 舍去未指定的非负项，得到长距离的一阶对数热导数至少 $c T_r\ge c_\theta T_L$。最后以 (11) 取 $\theta'$ 充分小，使短距离的一阶导数至多 $c_\theta T_L/2$。其余由 (11)、(12)、$\beta$ 的 Lipschitz 性和 $a_L$ 中方向的导数 $B$ 得到。这里 $a_L$ 是绝对连续函数，且 $T_L\gtrsim L^{3-d}\to\infty$。

由 (11)，

$$
 \lambda_L(t):=\frac{\partial_B F_L(K_t)}{a_L(t)}
          =\lambda(t)+O(L^{-\gamma}),\qquad
 \frac{f_L'(t)}{a_L(t)}=\beta'(t)+\beta(t)\lambda(t)+O(L^{-\gamma}).
    \tag{14}
$$

第一式给 $\lambda$ 连续。第二式的左端可正可负，不能只凭 $a_L\to\infty$ 与 $f_L$ 有界断言右端为零。以下换元用足了 (13) 的第三项。

任取 $\delta(t)=\beta'(t)+\beta(t)\lambda(t)$ 的内点 Lebesgue 点 $t_0$。固定任意 $M>0$，置 $u=\int_{t_0}^t a_L(v)\,dv$，则 $0\le u\le M$ 对应的 $t$ 区间 $I_L$ 长度趋零。在此区间

$$
       \left|\frac{d\log a_L}{du}\right|\le C,\qquad
       \frac{\max_{I_L}a_L}{\min_{I_L}a_L}\le e^{CM}.
$$

因此 $M^{-1}\int_{I_L} |\delta(t)-\delta(t_0)|a_L(t)\,dt$ 至多为 $e^{CM}$ 乘该差在 $I_L$ 的普通平均，趋零。由 (14) 得 $f_L(\sup I_L)-f_L(t_0)\to M\delta(t_0)$。左边上盖与 $M$ 无关，故 $\delta(t_0)=0$。由绝对连续性及 $\lambda$ 连续，精确得到

$$
                 \boxed{\ \beta'(t)=-\beta(t)\lambda(t).\ }
    \tag{15}
$$

端点取单侧导数。又由 (11)–(13) 知 $|\lambda_L'|\lesssim T_L\lesssim L^{3-e}$。取 $L\asymp |s-t|^{-1/(3-e+\gamma)}$，由 (14) 第一式得 $\lambda\in C^{0,\alpha}$，$\alpha=\gamma/(3-e+\gamma)$，故 $\beta\in C^{1,\alpha}$。此处没有预设真正的热临界指数存在。

## 比热窗口更宽的跨核比较

由 (15)，$K'_t=\beta(t)W(t)$。于是再由 (12) 及 (11) 的对数微分，

$$
    |a_L'|\le C(T_L+T_L^2 L^{-\gamma}),\qquad
                  |(a_L^{-1})'|\le C L^{-\gamma}.
    \tag{16}
$$

取路径上的 $s_R,t_R$，允许都随尺度变动。若

$$
              |t_R-s_R|\, T_R(s_R) R^{-\gamma}\to0 ,
    \tag{17}
$$

则两枚临界核在同一 $p$ 规范下的全部 Schwartz 混合矩之差趋零，两列场沿任意共同收敛子列同律。特别 $s_R=0$ 时，$t_R$ 端有最近邻全极限。与仅由不扣热的导数上盖相比，(17) 多给严格正幂。

证明。固定大 $M$，取 $L=\lceil M R\rceil$。由 (16)、(13) 及固定倍率比较，沿 $s_R,t_R$ 之间整个区间 $T_L(t)\asymp_M T_R(s_R)$。用 $G_{L,t}(0,\lfloor R\rfloor e_1)^{1/2}$ 除每个自旋。对任何固定 $n$ 的分离构形，各距离在 $[cR,CR]$ 中，其归一乘积期望沿路导数由 (11) 至多 $C_{M,n,c,C} T_R(s_R)R^{-\gamma}$。积分给出相同极限读数。由 (9)，将两端的环面同时换回无限格，并用各自轴距 $R$ 的二点作归一，误差至多 $C_{n,c,C} M^{-e}$。送 $M\to\infty$ 后即得无限格分离磁矩之差趋零。下节末尾说明如何恢复场。

## 接触项与全律

本节可单独用在有限周期环面上的一族平移不变、翻号对称、共同有限程 DLR 律。允许路径依赖边长 $L$。写 $E$ 为当前环面期望，假设沿路径绝对连续且几乎处处

$$
        \frac{d}{dt} E F=\sum_z E[w_z F],
        \quad w_z=\tau_z w_0,\quad E w_z=0 .
    \tag{18}
$$

$w_0$ 是支撑直径与范数一致有界的偶密度。对 $R\le L/A_0$，$A_0$ 充分大，假设以同一个磁单位 $g_r$ 具有下列一致上盖及比较。只求固定倍径比较、$\|P_r\sigma_0\|_\infty\le Cg_r$、$G(0,\lfloor R\rfloor e_1)\asymp g_R^2$，并有

* **可和的有号插入。** $\|P_r w_0\|_\infty\le b_r$，其二幂包络满足 $\sum_{j\ge0}2^{3j} b_{2^j}<\infty$。$b_r$ 在固定倍径间可比。环面上只用 $r\le L/8$。幂例为 $b_r=C r^{-3-\epsilon}$。
* **奇预测。** 对 $Q_r$ 内任意有界奇函数 $U$，$C_*r\le l\le L/8$，可选一个标量 $c(U;r,l)$ 使
  $$
   |c(U;r,l)|\le C\|U\|_\infty/g_r,\qquad
   \|P_l(U-c(U;r,l)\sigma_0)\|_\infty
       \le C(r/l)^\eta (g_l/g_r)\|U\|_\infty .
    \tag{19}
  $$
  选法可平移，允许随终端半径及宿主变化，无需先取无穷远极限。

取 $n$ 个点，互距至少 $cR$、至多 $C_0R$，同时把基准对 $0,\lfloor R\rfloor e_1$ 也列入要比较的构形族。取所有这些构形共用的终端投影半径 $l=c_*R$，$c_*$ 是充分小正数。设 $S=\prod_{i=1}^n \sigma_{x_i}$，$G_*=G(0,\lfloor R\rfloor e_1)$。则对 $n$ 偶有

$$
 \left|\frac{d}{dt}\frac{E S}{G_*^{n/2}}\right|
   \le C_{n,c,C_0}\,\Psi(R),\quad
 \Psi(R)=\sum_{u\text{ 二幂}} u^3 b_u\min\{1,(u/R)^\eta\}\to0 .
    \tag{20}
$$

幂例中对任意 $\eta'<\min(\eta,\epsilon)$ 有 $\Psi(R)=O(R^{-\eta'})$。若只在 $u\le R$ 有统一幂界而 $L\asymp R$，且 $L$ 较大部分尺度可用 $P_r$ 收缩或固定倍径比较补齐，也有同一结论，常数可依赖 $L/R$。

### 逐端消去

取一个足够小的固定 $c_{**}$。若 $u\le c_{**}R$ 且 $1+|z-x_i|_\infty\in[u,2u)$，则 $x_i$ 是唯一近端。先在 $z,x_i$ 各自的 $u$ 级分开小盒投影 $w_z,\sigma_{x_i}$。在其共同外部，乘积的条件均值是两预测的乘积 $U$。它是读 $x_i$ 周围 $O(u)$ 内的奇函数，$\|U\|_\infty\le C b_u g_u$。若 $u$ 太小，直接取 $U=w_z\sigma_{x_i}$，放大有限常数。按 (19) 对 $U$ 取系数 $c_{z-x_i}$，有 $|c_{z-x_i}|\le C b_u$。其余所有端点在各自 $l$ 级小盒投影，给出

$$
   \left| E[w_z S]- c_{z-x_i} E S\right|
                    \le C_n g_R^n b_u (u/R)^\eta .
    \tag{21}
$$

这里基准项也是原来的完整 $E S$，因为将近端换成 $\sigma_{x_i}$ 后在同一批盒上条件化，不改变它与外端的配对。系数只读位移和共同的半径选择，故每个端及基准对用的是同一张表。将所有 $u\le c_{**}R$ 的系数加起来为 $c_R$，满足 $|c_R|\le C$。若 $z$ 到所有端点的最近距离 $\asymp u\gtrsim R$，各端用 $O(R)$ 小盒，$w_z$ 用 $O(u)$ 小盒，选取足够小的固定比例可使各盒分开，即 $|E[w_z S]|\le C_n b_u g_R^n$。由于半径 $u$ 层至多有 $C_n u^3$ 个站，(18) 成为

$$
        (E S)'=n c_R E S+O(g_R^n\Psi(R)),\qquad
        G_*'=2 c_R G_*+O(g_R^2\Psi(R)).
$$

结合 $|E S|\lesssim g_R^n$，得 (20)。切向能量与磁点接触可能产生有限的每端增益，上面只消去这一共同增益，不要求它为零。特别，任意两端的 $G_*$ 之比在长度有界的路径上有一致正上、下界。

对 (5)–(8) 的情形，若再有 (19) 的无限格版本，并且 $W_0$ 的 (8) 余项可加强至上述可和包络，就可令 $w_z=\beta(t)(W_z-E_L W_z)$。由 (15) 得 (18)，由 DLR 转移得到其余假设。在 $L=\lceil MR\rceil$ 上沿 $0\le t\le1$ 积分 (20)，再如 (17) 后的步骤撤去环面，得到两端全部归一分离矩之差趋零。一个更直接的版本是先固定 $R$，令 $L\to\infty$；若全尺度的可和包络一致，此时右侧与 $L$ 无关。

### 从分离矩恢复场

在无限格上设两个端点（允许随 $R$ 变动）满足公共 (5) 的磁部分。先用各自 $R^3\sqrt{G(0,\lfloor R\rfloor e_1)}$ 作单位。对固定个紧支实窗，混合矩展开时舍去任意两标签相距小于 $\varepsilon R$ 的项，其总代价一致为 $o_{\varepsilon\downarrow0}(1)$。具体用 Wick 将绝对值上盖到若干配对核的乘积。在任意固定物理盒中，单对离散归一核至多

$$
         C \big((1+|x-y|_\infty)/R\big)^{-2b}.
$$

取 $q>1$ 使 $2bq<3$，每个配对乘积在 $R^{-3n}$ 倍计数测度下的 $L^q$ 范数一致有界。删掉的集合测度为 $O(\varepsilon^3+R^{-3})$，故 Hölder 足够。保留项按分离比较逐项同一误差上盖。单位物理盒上的磁矩由同一 Wick 界控制，Schwartz 尾可用 Minkowski 去掉。各自 $p$ 方差在这个单位下一致正且有上界，故可同时换回题设单位。Wick 给指数矩确定性和统一二阶半范数，与 (3) 后的紧性论证相同，得到全部联合律及场律比较。

若只在有限环面上走 (18)，使用者仍需给出两端确实趋于各自无限格临界模型的输入。举例而言，在固定 $R$ 先沿 $L\to\infty$，两端耦合趋于所需临界耦合且临界 Gibbs 态唯一，就由局部 DLR 紧性传递全部固定构形。若 $L/R$ 固定、最后再令其趋无穷，需要另有 (9) 式的近似或相应窗口夹逼。仅有端点逆温随 $L$ 趋于临界，没有速率时不能直接将 $R$ 取成 $L$ 的固定比例。
