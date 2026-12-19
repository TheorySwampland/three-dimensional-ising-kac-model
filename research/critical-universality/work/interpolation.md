# 临界插值、切向热荷与磁场律

本文给出四种结果，均在原格坐标下比较。记 $R=a^{-1}$，$A(z)=\mathbf1_{\{|z|_1=1\}}$，$B$ 是对称、非负、有限支撑核，$B(0)=0$，$J_t=A+tB$，$0\le t\le1$。特别可取 $B=\mathbf1_{\{|z|_1=2\}}$。写 $\beta(t)=\beta_c(J_t)$，$K_t=\beta(t)J_t$。无向键在 Boltzmann 指数中计一次。

* **只用最近邻端与经典不等式。** 对 $t_R\chi_R^{\rm nn}\to0$，两端在各自精确临界点的磁场有相同极限律。$\chi_R^{\rm nn}=\sum_{|x|_\infty\le R}G_{\rm nn}(x)$。允许 $t_R=R^{-2+\epsilon}$，其中 $\epsilon>0$ 取充分小。另有固定任意 $t$ 的全阶原格单调夹逼，夹逼中的最近邻温度一般偏离临界。
* **单端热首项与正锥的条件推论。** (22)–(31) 在最近邻端识别临界面方向并给严格幂余项，(32)–(38) 用这一余项和多尺度累积量克服普通调温窗口。两步都不要求其它核已有临界幂。[最低偶层的应用](thermal-projection.md) 给出只用最近邻公开预印本前件的推导，并以重叠代替正锥严格配对。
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

$m_s^+$ 为距离 $s$ 处起全正边界的中心磁化。所用无限格输入见 [Huang，式 (3.9)、推论 5.5](https://hexagonmath.org/pdf/2612.02399v2#page=39) 与 [定理 14.8](https://hexagonmath.org/pdf/2612.02399v2#page=77)。最近邻 MMS 与 (4) 给 $G_{\rm nn}(x)\asymp g_{1+|x|_\infty}^2$，故 $\chi_R^{\rm nn}\asymp R^3g_R^2\lesssim R^{3-2a_0}$。题设最近邻标准差 $s_R\asymp_p R^3g_R$，下盖取 $p$ 的一个正平台，上盖按单位物理盒分拆求和。于是 $0<\epsilon<2a_0-1$ 可用于上文的显式 $t_R$。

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

先送 $R\to\infty$ 再送 $M\to\infty$ 即可。对有限组窗同时耦合也成立。高阶一致可积性可在每个半宽 $R$ 的小盒中直接取得。对非负有界权，正边界下沿该权加正场，二阶导数至多为自由盒零场方差，由上述行和界至多 $C s_R^2$。正边界初始均值至多 $C s_R$。于是上尾有统一高斯界，下尾用负边界对称，任意实窗可拆正负部。小盒中心任取，所有常数一致。利用单位物理盒上 Schwartz 上确界可和，Minkowski 给各阶尾截断，也给统一二阶 Schwartz 半范数。核空间的 Lévy 连续定理或 Hermite 负阶紧性遂给 $\mathcal S'$ 收敛。[Huang，定理 1.1](https://hexagonmath.org/2612.02399v2) 以高斯窗规范给出最近邻临界的全极限与全部混合矩。因任意非零非负 $p$ 在该极限下方差严格为正，方差换元得到这里所用的最近邻场。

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

全部 (5)–(8) 只在无限格临界自由态要求。若已有热线性泛函 $\ell_t$，则候选为 $\lambda(t)=\ell_t(B_0)/\ell_t((J_t)_0)$。本文将 (5)–(8) 视为明确的数学前件。即使最近邻的磁幂与极限已知，热投影尺度、正下盖和有号余量仍需论证。仅知道每个固定核各有一组常数还需交代一致性。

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

## 超出调温窗口的跨核比较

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

## 单端识别临界曲线的导数

还可以撤掉 (15) 在**其它核**上的全部输入。这里给出不同的证明，使用最近邻的双副本正锥。它得到右导数和带严格幂的局部线性化余项。在最近邻以外的基点，若有同样的正锥估计，改用固定厚度的分隔层即可。下文只陈述最近邻基点，以免把迁移当作已知。

记 $\beta_0=\beta(0)$。假设 (4) 及 (5)–(8) 在 $t=0$ 成立，写 $\lambda_0=\lambda(0)$，$W=B-\lambda_0 A$。增加下文列出的最近邻双副本正锥输入。则对某个 $\kappa>0$ 有

$$
  \left|(1+t\lambda_0)\beta(t)-(1+s\lambda_0)\beta(s)\right|
                \le C(t-s)t^\kappa\quad(0\le s\le t\ll1).
    \tag{22}
$$

特别 $\beta'(0+)=-\beta_0\lambda_0$，且 $K_t=K_0+\beta_0 t W+O(t^{1+\kappa})$。该结论只依赖基点的投影与正锥，**没有**在另一枚核预设热尺度、临界连续性或临界曲线可微性。正锥的严格配对在下文列作独立前件。

### 任意有限环面上的平移平均

在任意平移不变的铁磁环面上，零外场，边长 $L$，令

$$
  S=\sum_x\sigma_x,\qquad \chi=L^{-3}E S^2,\qquad
  N(F)=\operatorname{Cov}(F,S^2),\quad N_A=N(A_0)>0 .
$$

$N_A$ 正由 GKS 及单键方差得到。对全部位置有

$$
      0\le N(\sigma_x\sigma_y)\le C |x-y|_1^2 N_A .
      \tag{23}
$$

这是 [Goel 的热指数稿 §1，式 (1.10) 前](https://hexagonmath.org/pdf/2612.03280v1#page=4) 中距离观察的有限图版本。由 [Ding–Song–Sun 推论 1.3](https://arxiv.org/abs/2107.09243)，任意两站的截断二点沿任意有号外场方向在零处取最大。故 $(-\kappa_4(\sigma_x,\sigma_y,S,S))_{x,y}$ 为正半定矩阵，办法是对每对固定站沿有号外场求二阶导，再对这两站求和。其对角为 $2\chi^2$，非对角为 $2\chi^2-N(\sigma_x\sigma_y)$，所以 $\sqrt{2N(\sigma_x\sigma_y)}$ 是 Hilbert 距离。每个近邻步的平方距离至多 $2N_A$，沿最短路即得 (23)。不要求核中所有位移强度相同。

用独立副本 $\sigma,\tau$，$\mathcal I F=(F(\sigma)-F(\tau))/\sqrt2$，记 $S_O=\sum_{x\in O}\sigma_x$。对任意子集 $O$ 和读两份自旋在 $Q_M$ 的任意有界函数 $F$，有

$$
  \left| E^{\otimes2}\big[F\mathcal I(S_O^2)\big]\right|
              \le C M^8 N_A\|F\|_\infty\qquad(1\le M<L/4).
     \tag{24}
$$

确实，令 $D_x=(\sigma_x-\tau_x)/2, C_x=(\sigma_x+\tau_x)/2$，则 $\mathcal I(S_O^2)=2\sqrt2\sum_{a,b\in O}D_a C_b$。给定异号域、同号域并在各域作双倍耦合的 FK 展开，每个簇的符号独立公平。要有贡献，$a,b$ 必须分属异号、同号域且两簇都触及 $Q_M$。对触点 $i,j$ 求和，上盖为 $\|F\|_\infty$ 乘 $\sum_{a,b,i,j}E[D_a C_b D_i C_j]$ 及固定因子。后者各项非负，放宽 $a,b$ 到全图后按 $D_i C_j+C_iD_j$ 合成，至多 $C\sum_{i,j\in Q_M}N(\sigma_i\sigma_j)$，用 (23) 得证。

取 $O=Q_{2M}^c$，$U$ 是支撑在原点固定盒内的有界单副本函数。则

$$
                |N(U)-\operatorname{Cov}(U,S_O^2)|\le C_U M^3\chi.
      \tag{25}
$$

对任意 $a$，若 $b$ 的单副本 FK 簇未触及 $\operatorname{supp} U\cup\{a\}$，翻该簇使 $U\sigma_a\sigma_b$ 的贡献为零。故对 $b$ 求绝对值和至多 $C_U\chi$，减均值项同样。再对 $a\in Q_{2M}$ 求和计入两种顺序。

### 只把内盒换回最近邻

令原环面耦合为 $K$，$\delta=\sup_x\sum_y |K(x,y)-K_0(x,y)|$，作用半径固定。取 $M$ 大于键程的十倍，$L>16M$ 且 $\delta M^{11}\le1$。将所有至少一个端点在 $Q_M$ 的耦合改成 $K_0$，得到非齐次环面 $\widetilde\mu$。改动只读 $Q_{2M}$，双副本 Radon–Nikodym 密度与一的差一致至多 $C\delta M^3$。将密度差放进 (24)，可知在 $Q_{2M}$ 内，有号测度

$$
       Y(F)=\widetilde E^{\otimes2}[F\mathcal I(S_O^2)]/N_A
$$

与原环面相应读数的差至多 $C\delta M^{11}\|F\|_\infty$，且 $\|Y\|_{\rm TV}\le C M^8$。分母始终用原环面。由于 $\operatorname{Cov}(A_0,S_O^2)\le N_A$，

$$
       0\le Y(\mathcal I A_0)\le C,\qquad
       |Y(\mathcal I U)-N(U)/N_A|
             \le C_U(\delta M^{11}+M^3\chi/N_A).
      \tag{26}
$$

第一项非负也可直接用改后铁磁图的 GKS。换回来的区域内现在是精确的最近邻环带，外部 $S_O^2$ 不改动该区域的条件规格。

### 反向正锥与多项式增长的消去

以下说明所需的双副本条件。取大整数 $D$，$r_j=D^j$，$\Sigma_j=\partial Q_{r_j}$，用临界最近邻无限自由态的双副本面边际 $\pi_j$。在交换两份及交换后同时改号这两种操作下均为奇的空间记作 $\mathscr H_j$。$T_{ij}$ 表从内面 $i$ 到外面 $j$ 的条件期望，伴随 $T_{ij}^*$ 反向。在面上固定两副本重叠标记 $q=\sigma\tau$，内、外配分分别记 $u_j,v_j$，面内边归内侧，$\pi_j\propto u_j v_j$。对第一份自旋取 Fourier 系数。$u_j f$ 系数非负定义正向锥 $\mathscr C_j^+$，$v_j f$ 系数非负定义反向锥 $\mathscr C_j^-$。互为对偶，$T$ 与 $T^*$ 各保持对应的锥。要用的分析输入是

* $\|T_{j-1,j}^*\|_{1\to\infty}\le C$。相邻这里指半径比 $D$，由图样相对密度上盖足够。
* 对任意 $\eta>0$ 有固定 $m,c_\eta>0$，$i$ 足够大、$j=i+m$ 时，对于 $a\in\mathscr C_i^+,f\in\mathscr C_j^-$，若 $\|a\|_\infty,\|f\|_\infty\le1$，$\|T_{i,i+1}a\|_2,\|T_{j-1,j}^* f\|_2\ge\eta$，则 $\langle T_{ij}a,f\rangle\ge c_\eta$。

置 $a_j=E_{\rm nn}^{\otimes2}[\mathcal I A_0\mid\Sigma_j]/h_{r_j}$，$y_j$ 为 $Y$ 在 $\Sigma_j$ 的密度，相对于 $\pi_j$，只取 $r_j\le M/2$。则

$$
   a_j\in\mathscr C_j^+,\quad y_j\in\mathscr C_j^-,
   \quad T_{ij}a_i=(h_{r_j}/h_{r_i})a_j,\quad T_{ij}^* y_j=y_i,
   \quad \langle a_j,y_j\rangle=Y(\mathcal I A_0)/h_{r_j}.
   \tag{27}
$$

传递及末式只用相同的内侧最近邻条件规格。反向锥是此处换内盒的原因。将外部重叠逐一固定后，外部的双副本键权在各域上的 Fourier 系数非负，$\mathcal I(S_O^2)$ 也是非负系数的和。对外部符号求和只保留偶次项。因内配分恰为 $u_j$，除去 $\pi_j$ 后正是 $v_j y_j$ 具有非负系数；无须 $\widetilde\mu$ 的外部和最近邻相同。正向锥同理。

由 (6)，$\|a_j\|_\infty\le C$。由 (7) 和 (4)，$\|a_j\|_2\ge c$，从而 $\|T_{j,j+1}a_j\|_2\ge c'$。说明下盖的一个细节。取 $r$ 为 $r_j$ 足够大的固定倍，把 (7) 中各合格 $z$ 平移到原点，对相应 $\sigma_{-z}\sigma_{re_1-z}$ 求和并除以 $r^3g_r^2$，所得测试在外侧。其二次范数有界，因为 Wick 中同向与交叉配对都可由 $\sum_{Q_{Cr}} G^2\lesssim r^3 g_r^4$ 和 Cauchy 控制；这里用 $b_0<3/4$。与 $A_0$ 的协方差至少 $c h_r$，两个副本作 $\mathcal I$ 即得下盖。

对任意 $\varepsilon>0$，充分大 $j$ 上有

$$
     \|y_{j-2}\|_1\le\varepsilon \|y_j\|_1+C_\varepsilon/h_{r_j}.
     \tag{28}
$$

若第一项不够，令 $f=T_{j-1,j}^*y_j/\|y_j\|_1$，则 $\|f\|_\infty\le C$，$\|T_{j-2,j-1}^*f\|_2>\varepsilon$。与 $a_{j-1-m}$ 用上面的严格配对，常数除回后得到 $\langle a_j,y_j\rangle\ge c_\varepsilon\|y_j\|_1$，再用 (26)、(27) 及伴随的普通一次范数收缩。这里 $m$ 依赖 $\varepsilon$ 但不依赖半径。

从 $r_j\asymp M$ 逆推到 $r_i\asymp\sqrt M$，取同奇偶下标，选 $\varepsilon$ 使 $\varepsilon D^{2d}<1/2$ 且 $\varepsilon<D^{-40}$。初值 $C M^8$ 乘 $\varepsilon^{(j-i)/2}$ 趋零，非齐次项由 (5) 给出 $\|y_i\|_1\le C/h_{r_i}$。将 $\mathcal I W_0$ 先投到 $\Sigma_i$，由 (8) 及相同内规格，

$$
    |Y(\mathcal I W_0)|\le C M^{-\gamma_0/2}.
$$

所以 (26) 给出完全有限体积的比值式

$$
  \boxed{\quad
     |N(B_0)/N_A-\lambda_0|
        \le C\left(M^{-\gamma_0/2}
                  +\delta M^{11}+M^3\chi/N_A\right).
          \quad}
    \tag{29}
$$

在这一推导中，正锥的双向严格配对只对最近邻临界环带使用。若仅知道一个孤立的绝对余项 (8)，则上面的 $M^8$ 初值未必能靠它单独消掉。

### 按易感率水准积分

取 $H\to\infty$ 及充分大的 $L=L(H)\to\infty$ 满足 $L^3>H^2$。在周期环面上，对 $H\le m\le H^2$ 用 $\chi_{L,bJ_t}=m$ 定义 $b=b_{L,m}(t)$。函数自 $1$ 严格增至 $L^3$，正性来自 GKS 和近邻键的本身方差。故隐函数光滑，且

$$
       \partial_b\chi=N_A+tN(B_0),\qquad
       b_{L,m}'(t)=-b_{L,m}(t)\frac{u}{1+tu},\qquad
       u=N(B_0)/N_A\in[0,C_B].
    \tag{30}
$$

最后用 (23)。有 $b_{L,m}(t)\to\beta(t)$ 对 $m,t$ 一致。固定 $t$ 时，若 $b<\beta(t)$，由 [Duminil-Copin–Tassion 的有限集判据](https://arxiv.org/abs/1502.03050) 存在固定 $V\ni0$ 的 Simon 出界系数 $\phi_b(V)<1$。环面足够大时该集合的出界和不变，对 Simon 不等式求和得 $\chi\le |V|+\phi_b(V)\chi$。若 $b>\beta(t)$，无限格自由易感率无穷。否则足够大的盒有 $\phi_b(V)<1$，与临界阈值矛盾。为不要求临界附近的定量耗尽速率，选取 $L(H)$ 为如下对角序列。对有理 $t$ 及有理 $b>\beta(t)$ 列成可数表，逐项用固定自由盒使有限个要求的下盖超过 $H^2$，使每一固定要求最终都在表内。对另外一侧同理。由 $t\mapsto b_{L,m}(t)$ 单调和 $\beta$ 连续得到对全部 $m,t$ 的一致收敛。下文只取这样的对角序列。

固定 $t$，按概率 $dm/(m\log H)$ 平均。由 (30) 换元，

$$
    \frac1{\log H}\int_H^{H^2}\frac{\chi}{N_A}\frac{dm}m
     =\frac1{\log H}\int_{b_{L,H}(t)}^{b_{L,H^2}(t)}
                              (1+t u)\,db
     \le C/\log H .
    \tag{31}
$$

因而无需逐点下盖 $N_A/\chi$。对 $0\le s\le v\le t\ll1$，在 $b_{L,m}(v)J_v$ 上有 $\delta\lesssim t+o_H(1)$。令 $M=\lfloor t^{-1/22}\rfloor$，先固定 $t$ 送 $H\to\infty$。由 (29)、(31)，$|u-\lambda_0|$ 的水准平均至多 $C(t^{\gamma_0/44}+t^{1/2})+o_H(1)$。而

$$
    \frac{d}{dv}[(1+v\lambda_0)b_{L,m}(v)]
              = b_{L,m}(v)\frac{\lambda_0-u}{1+vu}.
$$

先在 $[s,t]$ 积分再作水准平均并取极限，给出 (22)，可取 $\kappa=\min(1/2,\gamma_0/44)$。若同一有限支撑内 $B$ 在有界集合中变化，(8) 可由有限多个键基向量线性合成，所有步骤的常数可统一。

## 只在最近邻端得到超出调温窗口的比较

以下使用 (22) 的全部最近邻输入，不需要 (5)–(8) 在 $t>0$ 成立。另有一个有限图输入，具体为从环面两点的局部双侧幂界推出同尺度全正边界磁化上界，见本节末尾。

取 $0<\rho<\gamma_0$ 充分小，使

$$
    \rho<\kappa(3-d-\rho),\qquad d+2\rho<3,
    \quad b_s^*=h_s s^{-\rho},\qquad T_s^*=s^3 b_s^* .
$$

令 $t_R\ge0$ 满足

$$
                    t_R T_R^*\longrightarrow0 .
    \tag{32}
$$

则 $K_{t_R}$ 的任意无限体积 Gibbs 态在最近邻临界标准差下趋于最近邻磁场，全部 Schwartz 混合矩也趋于相同极限。因此自身 $p$ 方差与最近邻方差之比趋一。这里 $T_R^*=T_R R^{-\rho}$，对调温窗口确实多出一个严格幂。证明的核心是把有号插入在分离区域的首项消去，延续到**任意阶**热扰动。接触的纯热低阶累积量允许大于 $T_R^*$ 对应的尺度。

### 单标签的上盖

固定任意大的常数 $M$，令 $L=\lceil MR\rceil$。在最近邻临界环面上，$t=t_R>0$ 时写

$$
    K_t-K_0=tD,\qquad D=\beta_0 W+O(t^\kappa),\quad
    U_z=D_z-E_L D_z,\qquad H=\sum_z U_z .
$$

因 $T_R^*\gtrsim R^{3-d-\rho}$，有 $t^\kappa=o(L^{-\rho})$。故 (6)、(8) 的环面版本给出

$$
                   \|P_s U_z\|_\infty\le C b_s^*
                     \quad(1\le s\le L/8).
    \tag{33}
$$

$\beta_0 W$ 在此为方向而非改变后的作用量。$t=0$ 时无须比较。以下只用 $D$ 的支撑、范数上界和 (33)。

### 树上权重

以下估计有两点需要说明。第一处是合并两枚以上热标后允许只剩普通热投影 (6)，不再假定 (33)。第二处是允许任意 $d<3$，相应增加扣除阶数。

选 $d+2\rho<q<3$，再取整数 $m\ge3$ 充分大，使

$$
     q(1+1/m)<3,\qquad 2(b_0+q/m)<3,\qquad 2b_0\le (m-1)q/m .
    \tag{34}
$$

起初可将 $q$ 选在 $\max(d+2\rho,2b_0)$ 和三之间。$b_0$ 取 (4) 的磁指数上界。取一组热标 $A'$ 和磁标 $I$，热标 $i$ 置于 $z_i$，磁标 $j$ 置于 $x_j$，允许重合，标号可区分。位置距离 $d_{ij}$ 用环面距离加一。定义

$$
   H_{A'}=\sum_{\mathcal P}
          \prod_{C\in\mathcal P}[-\kappa_C]
          \prod_{i\in A'\setminus\bigcup\mathcal P} U_{z_i},
      \qquad H_{A',I}=H_{A'}\prod_{j\in I}\sigma_{x_j}.
$$

$\mathcal P$ 遍历互不相交的热标块族，每块大小从二至 $m$，$\kappa_C$ 为该块的联合累积量。矩与累积量分拆给 $E_L H_{A'}=0$ 当 $1\le|A'|\le m$。在尺度 $l$ 的边权取 $(l/d_{ij})^q$。纯热组记 $\tau_l$ 为生成树的最大权积；有磁标时记为每棵树恰有一枚磁标的覆盖森林的最大权积。孤点树权一。$d_j^I$ 为该磁标到另一磁标最近的距离，单标取无穷。

给 $1\le |A'|+|I|\le m$，令 $s$ 为直径加一，$l$ 大于 $s$ 充分大的常数倍。设 $k=|A'|$，则

$$
 \begin{aligned}
   |\kappa_{A'}|&\le C (b_s^*)^k\tau_s
                                 &&(I=\varnothing),\\
   \|P_l H_{A'}\|_\infty&\le C (b_l^*)^k\tau_l
                                 &&(I=\varnothing),\\
   \|P_l H_{A',I}\|_\infty&\le C (b_l^*)^k\tau_l
               \prod_{j\in I} g_{\min(l,d_j^I)}
                                 &&(I\ne\varnothing).
 \end{aligned}
    \tag{35}
$$

投影要求该盒在局部坐标内。若只需当前尺度的界，盒外到标组距离为 $s$ 的固定正比例时，可在各标周围取分开的更小缓冲，同样以 $l\asymp s$ 计。

按总标数归纳。单热标用 (33)，单磁标用正臂或 (6)。取总标数至多 $m$ 的组，在逐次缩小的 $\binom m2+1$ 个固定比值间隔中选一个不含点距的间隔，按较小阈值的近邻图分组，使组间隔开 $c s$，组径比组距小充分多，各小组有互隔盒。先固定 $\mathcal P$ 中所有跨组块。它们有直径 $\asymp s$，各按归纳的第一式处理；正在证明第一式时先略去全组本身。小组的剩余标重新求和正是小组的 $H$，按各自 $cs$ 级的条件上盖相乘。若小组只余一枚磁标，其在组内和全组的截断磁距相差至多常数倍。把纯热树各添一条边接到带磁标的树，或在无磁标时将纯热树接成一棵树，这些新边在 $s$ 级的权至少为固定正常数。于是得到当前尺度的三项上盖。纯热第一项用 $E_L H_{A'}=0$ 解出略去的累积量。有限重合距离的起步由标签有界给出。

若 $l\gg s$，先投到 $s$ 级外壁，再向外传递。纯热 $k\ge2$ 时，(6) 只给普通热比值，但

$$
     (b_s^*)^k h_l/h_s
       \le C(b_l^*)^k(l/s)^{(k-1)d+k\rho}
       \le C(b_l^*)^k(l/s)^{(k-1)q}.
$$

右侧的幂正好由树中 $k-1$ 条边调整到 $l$ 级获得。纯热 $k=1$ 仍单独用 (33)。有磁标时森林有 $k$ 条边，可直接吸收 $(b_s^*/b_l^*)^k$，唯一磁标还要用 (6) 的奇预测给 $g_l/g_s$。这证 (35)。

### 任意阶与积分

现有 $n$ 个热标和 $k$ 个磁标，$N=n+k$。令 $R_i$ 为第 $i$ 个位置到含自己在内第 $m+1$ 近标的距离，截在 $L$，标不足则取 $L$。有

$$
 |E_L H_{A',I}|\le C^N(b_L^*)^n
   \sum_{\mathcal F}
       \prod_{ij\in\mathcal F}(L/d_{ij})^q
       \prod_{i\in\mathrm{热根}}(L/R_i)^q
       \prod_{j\in I}g_{\min(R_j,d_j^I)} .
    \tag{36}
$$

森林每棵有根树至多 $m$ 个点，所有磁标均为根。证明先按距小于 $c\min(R_i,R_j)$ 连点。因 $R_i$ 对位置距离为 Lipschitz，$c$ 充分小时每个连通簇至多 $m$ 个标。否则从一枚标开始的最初 $m+1$ 个相连标都比其 $R_i$ 更近。不同簇相距至少为各自 $R_i$ 的固定比例。簇内再用 (35) 的有限间隔选择以得到足够外缓冲。最后小簇的条件盒宽仍与其 $R_i$ 可比，$R_i$ 有界的可不作条件平均。

如同 (35)，固定跨最后小簇的热收缩块并在每个小簇内重新求和。跨块直径至少是该块中任意 $R_i$ 的固定比例。对纯热块或纯热小簇，以 $s$ 表其直径尺度或投影尺度，(35) 中 $(b_s^*)^j\tau_s$ 在换成 $L$ 级边权后只多出一个 $(L/s)^q$，因 $b_s^*/b_L^*\le C (L/s)^q$ 且树有 $j-1$ 条边。把这份代价给任一热根即可。有磁标的簇无此因子。固定选树规则，森林中跨小簇的树恢复跨块，其余树只在小簇内，不另付阶乘。这给 (36)。

给出积分细节。先取 $k=0$ 或 $k=2$ 且磁点固定，按磁标在先、每个父在子前的次序，设 $D_i$ 为到先前标签的最小距离，没有则为无穷。令 $u=L N^{-1/3}$。除去磁对的 $g_{d_{12}}^2$（无磁对取一），有

$$
 \prod_{i\in\mathrm{热根}} \max(1,u/R_i)^q
 \prod_{j\in I} \max(1,u/R_j)^{b_0}
 \le C^N
       \prod_{i\in\mathrm{热根}}\max(1,u/D_i)^q
       \prod_{i\in A'}\max(1,u/D_i)^{q/m}.
    \tag{37}
$$

在半径 $v\le u$ 计数。$R_i\le v$ 而 $D_i>3v$ 的热根有至少 $m$ 枚更晚热标在其 $v$ 内，互不重叠且均有 $D_j\le v$。其余热根由 $3v$ 处的先前距离支付。任一磁根若 $R_j\le v$，有至少 $m-1$ 个热标在其 $v$ 内，都靠近先前磁标，且不占用前述热根的后标。故两磁根合计的需求由 (34) 支付。对 $dv/v$ 积分，常数三只损失 $C^N$。$u<1$ 时左边为一。

若有 $m_0$ 个热根，把 (36) 中 $L/R_i$ 拆成 $N^{1/3}$ 乘 $u/R_i$ 并上截到至少一。按 $L^{-3}$ 倍计数测度，反次序逐一求和。热根权至多含 $\max(1,u/D_i)^{q+q/m}$，其积分一致有界，因为 $\{D_i\le uv\}$ 比例至多 $C v^3$，$0<v\le1$。非根另有一枚父边 $(L/d_{i,\mathrm{par}})^q$，任意 $C v^3 L^3$ 个点在此加权测度下质量至多 $C' v^{3-q}$，故额外 $q/m$ 次幂也可积。这样每个森林至多付 $C^N N^{(qm_0+b_0 k)/3}$。

任意固定 $k$ 的磁标若也积分，先把各自的 $g_{\min(R_j,d_j^I)}$ 上盖到 $C g_L[(L/R_j)^{b_0}+\max(1,L/d_j^I)^{b_0}]$ 并展开。选择第一项的根参与 (37) 的计数，此时最后的 $q/m$ 次幂给全部标号。每个与先前标分开的根可用 $m$ 个后标，付费为 $q$ 足够；靠近先前标的根用自己的先前距离，磁根至多付 $b_0$。每枚磁标在热标积分后，剩下的奇性因此至多 $\max(1,L/d_j^I)^{b_0+q/m}$。把最近磁标分为最近先前与最近后续两类，两类全乘积用 Cauchy 后分别按两种顺序积分，(34) 的第二项保证有界，常数允许依赖 $k$。

固定 $m_0$ 的森林数至多 $C^N N!/m_0!$，可排列标号再切成有序小组、各选一棵有根树，除掉各热树的重排。因 $n\le m(m_0+k)$ 且 $q<3$，有 $N^{(qm_0+b_0 k)/3}/m_0!\le C_k C^n$。于是 (36) 汇总如下。令 $P_m(z)=\sum_{j=1}^m \kappa_j(H) z^j/j!$。$\exp(zH-P_m(z))$ 的 $n$ 阶零点导数正是把 $H_{A'}$ 对全部热标求和。故对 $F=1$、$F=\sigma_x\sigma_y$ 或 $F$ 为 $k$ 个有界磁窗读数之积（每窗除以 $L^3g_L$），

$$
 \left|\left.\partial_z^n E_L[F\exp(zH-P_m(z))]\right|_{z=0}\right|
      \le C_{k,F} C_*^n n! (T_L^*)^n
        \begin{cases}
            g_{1+|x-y|_\infty}^2 & F=\sigma_x\sigma_y,\\
            1 & \text{其余}.
        \end{cases}
    \tag{38}
$$

二点的常数不依赖其位置。$F=1$ 的常数项为一，故在 $|z|T_L^*$ 充分小时分母离零，除回时 $P_m$ 整体消去。由 (32) 取 $z=t_R$，扰动后的环面二点与原环面之差是 $o(g_{1+|x-y|_\infty}^2)$，固定阶磁窗矩之差是 $o(1)$。允许在固定 $M$ 下将 $L^3g_L$ 换回 $R^3g_R$。

### 回到无限体积

由 (9) 与 (38)，每个足够大 $R$ 的扰动环面在 $1\le s\le cL$ 具有 $G_{L,K_t}(x,y)\asymp g_s^2$，$s=|x-y|_\infty$，只要 $c$ 为充分小的固定数。此处 $c$ 与 $M$ 无关。由下述有限图引理，同一耦合在深度 $c'L$ 及以下有全正边界单臂 $\le C g_s$，取固定 $c'>0$。这只需该引理的有限图磁化与分隔补偿两项，不需任何关于其它核临界极限的输入。

对固定紧支窗，取 $M$ 充分大使支撑包含在 $Q_{c'L/2}$。将任意无限格 Gibbs 态与环面律各自在 $Q_{c'L}$ 内条件化，两种外壁所生的读数可由全正、全负边界夹逼。以 $R^3g_R$ 归一后，一次距离至多 $C_f g_{c'L/2}/g_R\lesssim_f M^{-a_0}$。任意单位物理盒上的高阶一致可积性由正臂、GHS 及零场自由盒二点不超过环面二点给出，同 (3) 的边界段。先固定 $M$ 用 (38)，再送 $M\to\infty$，最后去 Schwartz 尾，便得到 (32) 后所述比较。

## 从有限环面二点到同尺度正臂

给出 (38) 后使用的有限图论证。设平移不变零场铁磁环面边长 $L$，键程至多固定 $m_0$，总入射强度有统一上界，且

$$
      G(x,y)\asymp g_{1+|x-y|_\infty}^2
            \quad(1+|x-y|_\infty\le c L),
$$

其中 $g$ 满足 (4) 的两侧幂。则对一些共同常数 $C,c'>0$，有

$$
       m_s^+\le C g_s\qquad(1\le s\le c'L).
    \tag{39}
$$

这里的 $m_s^+$ 是将半宽 $s-1$ 立方外全部自旋钉正所给中心磁化。以下不假设该环面耦合的无限体积极限临界。

### 有限源磁化

在任意有限零场铁磁图上，给非负权 $f,a$，令 $Y=f\cdot\sigma$，$F=Gf$。由 [Huang，命题 2.2](https://hexagonmath.org/pdf/2612.02399v2#page=18)，四个端点用 $\prod f$ 求和并作 Cauchy，公共站权取 $w_i=a_i/F_i^2$（$F_i=0$ 时取零），得

$$
        \left[\sum_i a_i F_i^2\right]^2
             \le 4[-\kappa_4(Y)]\sum_{ij}a_i a_j G(i,j)^2.
$$

常数四来自任取两种配对、每组的两种定向及 $J=-\kappa_4/2$。令 $M=E_{hf}Y$，$\Gamma_h$ 为场 $hf$ 下的截断二点，$h>0$。有

$$
       (M-hM')\sum_{ij}a_i a_jG(i,j)\Gamma_h(i,j)
          \ge \frac{h^3}{12}
                     \left[\sum_i a_i ((\Gamma_h f)_i)^2\right]^2.
    \tag{40}
$$

证明。用一枚自由鬼点和键 $h f_i$ 表示场。抽两份独立无源电流，将鬼边每个单位记作物理端上的一个标，删去鬼边后看并图的物理分量。每个分量各色标数均为偶数。记 $N_{2j}$ 为含 $2j$ 个标的分量数，$D$ 为删掉所有有标分量后的诱导图，删掉的站处各读数补零。则

$$
   E\sum jN_{2j}=hM,\qquad E G_D=\Gamma_h,
   \qquad E N_2=h^2 M',\qquad
   E N_4=\tfrac{h^4}6 E[-\kappa_{4,D}(Y)].
$$

首式对双配分求导。第二式按二点换源，只留不接鬼的项，揭出所有接鬼分量后余下给 $G_D$。为数 $N_{2j}$，先固定除指定分量以外的所有带标分量，未揭区域用两份无标无源配分作参照，此参照平均正好是 $D$ 的原分布。对 $2j$ 个有序标分别乘 $hf_i$，除以 $(2j)!$，只保留它们在同一物理分量的项。逐色偶数的 $2^{2j-1}$ 种分配可沿连通路径换色而等权。两标全连权为 $G_D$，四标全连权为 $-\kappa_{4,D}/2$，重复站也按标号计。这给后两式。故 $M-hM'\ge h^3 E[-\kappa_{4,D}(Y)]/3$。在 $D$ 上用前述四阶界，先开方再平均。由 Jensen、Cauchy 及 $0\le G_D\le G$ 得 (40)。

取直径至多 $cL-1$ 的方块 $D_0$，令 $a=f=\mathbf1_{D_0}$，$u(h)=M/|D_0|,\ X=u'(h)$。在 (40) 右边再用 Jensen。左边的和在距 $l$ 内以 $G^2$ 上盖，距外用 $C g_l^2\Gamma_h$，即

$$
          u\ge c_2 h^3 X^4/(l^3 g_l^4+g_l^2 X).
$$

固定 $r\le cL$，置 $Z=X/(r^3g_r^2)$，取 $l/r=\max(1,Z^{1/(3-2a_0)})$。若超过有效尺度，就只在有效尺度计内段。分母至多 $C r^3 g_r^4(1+Z^\omega)$，其中 $\omega=(3-4a_0)/(3-2a_0)<1$。写 $v(y)=u(y/(r^3g_r))/g_r$，则 $v'=Z$，故

$$
       v'\le C\left(v^{1/4}y^{-3/4}
                  + v^{1/(4-\omega)} y^{-3/(4-\omega)}\right).
$$

用终点值上盖右侧的 $v$ 后自零积分，得 $v(y)\le C(y^{1/3}+y^{(1-\omega)/(3-\omega)})$。对距 $D_0$ 在固定倍盒宽内的单点，放大方块足够的固定倍，原源和测试点同时平移至放大方块内一枚更小的同阶方块的各站，仍有原源包含于放大源。由平移不变及场单调性，单点磁化也受同一上界控制，要求放大方块仍在有效尺度。

### 分隔集上的磁压

在有限图上写 $P_J(H)=\log E_{J,0} e^{H\cdot\sigma}$。取支撑分开的非负源 $A',B'$，$H=A'+B'$，$F$ 是与两源不交的顶点分隔集。若 $F$ 可拆为 $N$ 个补丁，每块内零场二点至少 $q>0$，且 $m_*=\max_{i\in F} E_{J,H}\sigma_i\le c_*\sqrt q$，$c_*$ 为小绝对常数，则

$$
        0\le P_J(H)-P_J(A')-P_J(B')\le C N m_*^2/q.
     \tag{41}
$$

证明。对 $0\le K\le J$，极小化 $P_K(H-b)$，其中 $b\ge0$ 只支在 $F$。由全支撑及强制增长，极小点唯一且连续。记极小值 $V(K)$，$m$ 为相应场的磁化，满足 $m_i\le0$ 于 $F$ 且 $b_i m_i=0$。极值差商与 Ding–Song–Sun 给 $\partial_{K_{ij}} V\le m_i m_j$。在 $V(K)-\epsilon\sum K_{ij}$ 的极大点，每条仍有正强度的边两端满足 $m_i m_j\ge\epsilon$。于是任何碰 $F$ 且仍含边的分量磁化全负，由凸性其磁压至多 $\sum_i (H_i-b_i)m_i\le0$。孤立分隔点也给零。余下各分量只含一种源，故由 GKS 及 $\epsilon\downarrow0$ 有 $V(J)\le P_J(A')+P_J(B')$。此时交互磁压至多 $P_J(H)-V(J)\le\sum b_i m_*$。

当 $b_i>0$ 时，$E_{J,b-H}\sigma_i=0$。由 Ding–Song–Sun 的共同背景影响比较及单调性，$E_{J,b}\sigma_i\le2 E_{J,H}\sigma_i$。在一个补丁上限制 $b$ 为 $w$，总量 $s$。则 $P_J(w)\le2m_* s$，而 $P_J(w)\ge\log(1+q s^2/2)$。若 $s\sqrt q\ge1$，将 $w$ 缩至总量为 $1/\sqrt q$ 再以凸性放回，得下界 $s\sqrt q\log(3/2)$，矛盾。故 $s\le C m_*/q$。求和得 (41)。

### 立方壁

固定充分大整数 $H_0$，在二幂尺度归纳 $m_{H_0r}^+\le g_r$，只要求 $C_0 H_0r\le cL$，$C_0$ 为充分大的几何常数。外源为半径 $3H_0r/4$ 的厚 $m_0$ 正壁，内源为半宽 $H_0r/8$ 的立方场，强度 $y/(r^3g_r)$。由有限源上盖选 $y>0$ 小且固定，使该源单独在内部及中间分隔上的磁化至多 $g_r/4$。中间分隔取半径 $3H_0r/8$ 的厚 $m_0$ 壁。它距外壁至少 $H_0r/4$，故由归纳的 $r/4$ 层和 GHS，合场磁化至多 $C g_r$。初始 $r=1,2$ 用磁化至多一。分隔壁按直径 $\theta r$ 划补丁，先取小 $\theta$ 使 $g_{\theta r}$ 相对 $g_r$ 足够大，再用 (41)，交互磁压至多 $C H_0^2$。对 $r$ 低于固定阈值时直接删去分隔键，磁压变化至多 $C_{m_0,\theta}H_0^2$。硬钉由有限正场单调逼近。

若 $m_{H_0r}^+> g_r$，则内源每个站在仅有外壁时的磁化都大于 $g_r$，由正边界域单调性及外壁确实分开内部与其余环面。沿内源积分，交互磁压至少 $c_3 y H_0^3$，与上盖矛盾。取 $H_0$ 充分大完成归纳，再由固定倍径比较及正边界域单调性得到 (39)。
