# 同时改动稀疏镜边与热谱的逐频率下界

本文在[热谱 (16)–(23)](../finite-rank.md#热系数的条件负定性)及[单边传播 (40)–(44)](../switching.md#对称改键与热谱的严格性)基础上处理两个困难。单边下界可以给出 Lebesgue 测度对热谱绝对连续，但容许谱密度有孤立零点。对任意 $N$ 枚相隔距离 $r$ 的点，该已知下界的常数也随 $N$ 衰减。下面用**维数严格大于一的稀疏镜边集**同时传播，排除每个非零频率处的退化。再用单核二、四点极限补上低频率，从而去掉分开点下界里的 $N$ 依赖。

## 输入和结论

取三维临界零场无限体积自由态。核类采用[有限程热泛函](../finite-rank.md#结论)中的平移不变、立方对称、有限程、最近邻正、坐标及面对角站镜同侧差耦合非负的铁磁核。包括 $J_t=\mathbf1_{\{|z|_1=1\}}+t\mathbf1_{\{|z|_1=2\}}$，$0\le t\le1$，各自取精确临界逆温度。距离可以用最大范数。写
$$
   q_s=G(0,\lfloor s\rfloor e_1),\quad g_s=\sqrt{q_s},\quad
   p_s=P(1,s),\qquad
   d(z)=\mathcal L(\sigma_0\sigma_z),\qquad
   D(s)=d(\lfloor s\rfloor e_1),\qquad s\ge1 .
$$
$\mathcal L$ 为平移不变的热泛函，消常数，对每枚最近邻键的自旋积取一。采用以下研究稿输入。

* [热双臂 (1)–(3)](../finite-thermal.md#记号与结论)及[热泛函 (1)–(3)、(15)–(16)](../finite-rank.md#结论)。$G(z)\asymp q_{1\vee|z|}$，$q_s/q_r\le C(r/s)^{2\alpha}$，$1/2<\alpha<3/4$，且有固定倍径比较。$d(z)\asymp D(|z|)\asymp q_{|z|}/p_{|z|}$ 对 $z\ne0$ 成立，$c(s/r)^\omega\le D(s)/D(r)\le C(s/r)^{1-\omega}$，$s\ge r\ge1$。若 $H$ 为半径 $r$ 盒内的偶读数，则 $|\mathcal L(H)|\le C E|H|/p_r$。其居中外部预测在半径 $s\ge C_*r$ 的一致范数至多 $C(p_s/p_r)E|H|$。固定 $H$ 将其投到任何包含支撑的有限区域的外部，$\mathcal L$ 不变，这是因为它是与远磁对协方差的比值极限，且条件预测只读有限厚壁。若 $B_0$ 为固定最近邻自旋积，$A$ 是两站间距及到内区距离皆为 $R$ 量级的远磁对，则 $\operatorname{Cov}(B_0,A)\asymp p_R q_R$。
* 采用[接线赔率 (4)–(5)](../finite.md#所需的格点输入)及临界全正壁磁化上盖 $C g_s$。在零场环境中，内端与外端分别接成一站后的相关即为接线二点。若内端是固定最近邻对，外端在距离 $s$ 以外，组间留有下文指定的未改动缓冲且至中间壁的接线二点至多 $C g_s$，则偶内端读数给定外端的条件均值在不同外部图样间的振荡为 $O(q_s)$。对下文非均匀图，只需这个振荡版本，下面直接证明。
* 从谱密度一节开始采用[全阶磁差分 (33)](../plane-record.md#高阶差分与整面反射)，即 $l$ 阶单位步混合差分 $D^l\sigma_0$ 给定半径 $r$ 盒外的预测至多 $C_l g_r r^{-l}$。最后的低频定标另用每枚固定核的分离二、四点在轴二点单位下有唯一旋转不变的全极限，在分离紧集上一致。无需假定两核场相同。

环面取归一化 Haar 测度 $dk$，$\Lambda(k)=\sum_{j=1}^3(1-\cos k_j)$。写 $d(z)=3\int(1-\cos k\cdot z)\,d\rho(k)/\Lambda(k)$，$\rho$ 在原点无原子。本文证明 $3d\rho/\Lambda$ 在穿孔环面有光滑密度 $T$，且
$$
       T(k)>0\quad(k\ne0),\qquad
       T(k)\asymp s^3D(s),\quad s=1\vee |k|_2^{-1}.                  \tag{1}
$$
严格正性无需最后的单核全极限。对任意 $N\ge2$，任意两两欧氏距离至少 $r\ge1$ 的 $z_1,\ldots,z_N$，$\sum_i v_i=0$，有
$$
 \boxed{\quad
   -\mathcal L\left(\left(\sum_i v_i\sigma_{z_i}\right)^2\right)
                     \ge c D(r)\sum_i v_i^2 .
 \quad}                                                            \tag{2}
$$
常数可依赖固定核，不依赖 $N$、最大间距和方向。特别，对任意有限程、对称且 $W(0)=0$ 的实权，$D_W(k)=\sum_z W(z)(1-\cos k\cdot z)\ge0$ 时，有**与 $W$ 的跨度无关**的
$$
        \sum_z W(z)d(z)=\int D_W(k) T(k)\,dk
             \ge c\int D_W(k)\,dk\ge c\|W\|_\infty .                \tag{3}
$$
最后一步取非零 Fourier 系数。这定量约束临界调温的切向，仍未证明正二步核的归一磁场全律与最近邻相同。

## 比一维稍大的稀疏改键

取反射 $\theta(x_1,x_2,x_3)=(1-x_1,x_2,x_3)$。用 $a=(0,y)$ 代表镜边，边自旋积为 $B_a=\sigma_a\sigma_{\theta a}$。固定很大的整数 $L$ 与 $M$，使
$$
             1<\delta=\frac{2\log M}{\log L}<2\alpha,\qquad
             L/M\gg C_* .
$$
可先取目标 $\delta_0\in(1,2\alpha)$ 再取 $M=\lfloor L^{\delta_0/2}\rfloor$。取足够大整数 $H$，$s_j=HL^{j-1}$，令
$$
      S_n=\left\{(0,\sum_{j=1}^n s_j u_j):
                      u_j\in\{0,\ldots,M-1\}^2\right\}.
$$
$|S_n|=M^{2n}$，直径至多 $2M s_n$。任一半径 $r\ge1$ 的盒含至多 $C r^\delta$ 条此类边。事实上取 $s_j\le r<s_{j+1}$，固定高于 $j$ 的所有位数后得到直径 $\le2M s_j$ 的块，各块中心至少相距 $s_{j+1}/2$，故只碰到常数个块。$r<H$ 或 $r\ge s_n$ 同理。以上常数对 $n$ 一致。特别地，两端站集 $S'_n=S_n\cup\theta S_n$ 满足
$$
       \sup_x\sum_{z\in S'_n}q_{1\vee |x-z|}\le C                 \tag{4}
$$
由 $\delta<2\alpha$ 对二幂壳求和。

**稀疏扰动引理。** 固定 $a\in S_n$，在 $S_n\setminus\{a\}$ 的任意子集上，把实际耦合改动至多 $\eta$，允许正负。取 $\eta$ 统一充分小，所有键仍铁磁。撇号表示改后模型，$A_R$ 为任一关于 $\theta$ 对称的远磁对，两站间距及至原点距离均为 $R$ 量级。则
$$
   \lim_{R\to\infty}
    \frac{\operatorname{Cov}'(B_a,A_R)}
         {\operatorname{Cov}(B_a,A_R)}
                         =1+O(\eta),                               \tag{5}
$$
右边常数不依赖 $a,n$ 和改动子集。先固定有限改动再令远端趋无穷。

**局部改动的振荡。** 先看只改某一盒中间部分的情形，所有改键距盒壁至少 $c s$，盒外记录任意。沿线性插值，在改键端点全正壁磁化至多 $C g_s$。验证如下。可用 GKS 将改动全换成加键。零场无壁二点在加键后至多 $C' q_{1\vee|x-y|}$，因为 Lebowitz 四点界给
$$
  G'(x,y)\le G(x,y)+\eta\sum_{b\in S_n}
   [G'(x,b)G'(\theta b,y)+G'(x,\theta b)G'(b,y)] .
$$
每对乘积至少一腿长为 $|x-y|$ 的固定比例（有界距离直接调常数）。用 (4) 控制另一腿，有限图中以 $q$ 单位取上确界 $N$ 得 $N\le C_0+C\eta N^2$。从零改动开始用连续性，取 $\eta$ 小使 $N$ 不能首次达到 $2C_0$，再作自由耗尽。这也上盖盒内自由二点。全正壁等价于非负外场，在此场中由 GHS 和非负场下的协方差上盖，
$$
 \partial_{K_{uv}} m_x^+\le
      G'_{\rm free}(x,u)m_v^+ + G'_{\rm free}(x,v)m_u^+ .
$$
对改键端点取最大值，用 (4) 积分吸收 $C\eta$ 倍自身，未改时全正壁给 $C g_s$，证毕。

在任一这种插值模型中，固定一条改键 $uv$，把盒的外壁接线，再把 $u,v$ 接为一站，接线相关至多 $C g_s$。确实后一接线等同于条件 $\sigma_u=\sigma_v$，全正壁下 $(m_u^++m_v^+)/(1+\langle\sigma_u\sigma_v\rangle^+)\le Cg_s$。进一步要求改动都在盒的充分小固定倍数的中心区，则
$$
 \operatorname{osc}_{\rm wall} E[\sigma_u\sigma_v\mid\text{壁}]
                              \le C q_s .                         \tag{6}
$$
这里可直接用[偶读数比较 (5)](../finite.md#所需的格点输入)的两域论证，说明其在改图中的用法。取零场两独立副本，按同号、异号分域，域内抽双倍强度 FK 边。偶端协方差只收两域都连通内外的项，否则在未贯通域交换两副本即可。两域贯通概率的乘积上界来自域权的 FKG 和相反单调性。对任一域，指定符号的贯通概率由 FKG 上盖到两端钉住对应符号后的概率。该概率为 $1-((1-d_*)/(1+d_*))^2\le4d_*$，其中 $d_*$ 是内外两端分别接线后的相关，利用翻转外端删去贯通图样即可。为处理任意稀有壁图样，可先把内读数及外图样指标分别投到隔开的两道壁，见同文 (5)。此处更直接，内端大小为二，无需投影内端。把外图样指标投到距改键 $c s/2$ 处的中间壁，需对此壁到外壁有固定相对密度上盖。若改键簇整体支在远小于 $s$ 的内盒，则可在改键簇外选中间壁，使之与外壁间留足固定倍率的**未改动**环带。接线两壁后内侧改动完全消去，故由原模型接线赔率得该上盖。中间壁到内端接线相关仍为 $O(g_s)$，由刚证的全正壁界用较小盒即可。对壁图样指标除以其概率即得 (6)。下面只在有这种未改动缓冲的盒上使用此说法。

**分层消去改键。** 以 $a$ 的数字为参照，按最高不同位 $j$ 分组。第 $j$ 组是至多 $M^2-1$ 个兄弟块，其中每块的低于 $j$ 位自由变化，各块直径至多 $2M s_j/L$。以各块某个代表点为心取半径 $s_j/10$ 的盒。取 $L/M$、$H$ 充分大，所有这些盒相互隔开超过作用跨度，改动只在远小于盒半径的中心区，满足 (6) 的缓冲要求，$a$ 不落在任何盒中。第 $j$ 组的全部盒壁都在以 $a$ 为心、半径 $s_j/2$ 与 $4M s_j$ 之间。

给定盒外，逐盒积分掉全部改动。对于每一盒的条件配分函数比，取对数后沿插值的导数是改动系数乘当前键期望的和。由 (6)，各盒的这个对数随外部的振荡至多为 $C\eta q_{s_j}$ 乘本盒改键条数。给定盒外的条件权因盒间分离而相乘。故去掉与外部无关的正因子，改后模型在这些盒外由原模型乘
$$
  N_n=\prod_{j=1}^n(1+h_j),\qquad
  \|h_j\|_\infty\le e_j=C\eta s_j^{\delta}q_{s_j},\qquad
               \sum_j e_j\le C'\eta                              \tag{7}
$$
再归一得到。$h_j$ 为偶函数，仅读第 $j$ 组盒壁。$\prod_{i\le j}(1+h_i)=N_j$ 处处介于 $e^{\pm C\eta}$。尽管未压缩的改动总量可随 $n$ 增长，此处的振荡之和一致小。

为保留远端协方差的相对精度，记
$$
 m_j=\frac{E B_a N_j}{E N_j},\qquad X_j=(B_a-m_j)N_j,\qquad N_0=1 .
$$
令 $\mathcal E_j$ 为给定 $Q_{s_j/3}(a)$ 外的条件期望。断言 $\|\mathcal E_j X_{j-1}\|_\infty\le C_1 p_{s_j}$。在更新
$$
 X_j-X_{j-1}=X_{j-1}h_j-(m_j-m_{j-1})N_j,\qquad
 m_j-m_{j-1}=\frac{E X_{j-1}h_j}{E N_j}
$$
中，第一项的 $X_{j-1}$ 可在传向第 $j$ 层及以外时换成 $\mathcal E_j X_{j-1}$。即置
$$
 Y_j=(\mathcal E_j X_{j-1})h_j-(m_j-m_{j-1})N_j .
$$
$Y_j$ 居中，支在 $Q_{5M s_j}(a)$，并满足 $\|Y_j\|_\infty\le C e_j\|\mathcal E_j X_{j-1}\|_\infty$。$X_j-X_{j-1}$ 与 $Y_j$ 对以后各道条件期望和热泛函的值相同，由塔式法则及远磁对定义即得。故由原模型的偶预测界
$$
 \|\mathcal E_j X_{j-1}\|_\infty
 \le C p_{s_j}+ C_M\sum_{i<j}\frac{p_{s_j}}{p_{s_i}}\,
                          e_i\|\mathcal E_i X_{i-1}\|_\infty .
$$
这给断言。热泛函上界进一步给
$$
     |\mathcal L(X_n)-1|
        \le\sum_{j\le n}|\mathcal L(Y_j)|\le C_M'\sum_j e_j\le C\eta .
$$
对充分远的 $A_R$，$\operatorname{Cov}'(B_a,A_R)=\operatorname{Cov}(X_n,A_R)/E N_n$。取远磁对极限，并用 $E N_n=1+O(\eta)$，这就证明 (5)。

## 同时传播的平方和

设 $F=\sum_x v_x\sigma_x$ 为实有限零和，$Y=(F-F\circ\theta)/2$。有
$$
 \boxed{\quad
       -\mathcal L(F^2)\ge
        c\sum_{a\in S_n}|E[F(\sigma_a-\sigma_{\theta a})]|^2 .
 \quad}                                                            \tag{8}
$$
同样适用于 $S_n$ 沿镜面的平移。右边常数不依赖 $n$ 和 $F$。此处偶、奇针对空间镜像，与整体翻号分开。

确实，逐条处理 $S_n$ 中的边。设当前律为 $\nu$，$B=B_a$ 为下一条，$b=\nu B$，取固定小 $\tau>0$，使 $\operatorname{arctanh}\tau\le\eta$。以概率 $(1\pm \tau b)/2$ 选择新律
$$
        d\nu_\pm=\frac{1\pm\tau B}{1\pm\tau b}\,d\nu .
$$
条件平均仍为 $\nu$。各律都保持 $\theta$ 反射及铁磁性。直接按两点条件方差分解，
$$
 -\operatorname{Cov}_\nu(Y^2,A_R)
   =\mathbb E_\pm[-\operatorname{Cov}_{\nu_\pm}(Y^2,A_R)]
    +\frac{\tau^2\operatorname{Cov}_\nu(B,A_R)}
                  {1-\tau^2 b^2}[-\operatorname{Cov}_\nu(Y^2,B)] .
$$
由[单边传播 (40)](../switching.md#有限图上的传播)中的 Ding–Song–Sun 二阶导数，$-\operatorname{Cov}_\nu(Y^2,B)\ge2(\nu[Y\sigma_a])^2$，同一结论适用于 $A_R$。这在各次有限改动后仍可先取反射对称有限自由盒再耗尽。取 $A_R$ 关于 $\theta$ 对称，且两站与原点及彼此距离均为 $R$ 量级。迭代上式，舍掉非负末项，除以原律的 $\operatorname{Cov}(B_0,A_R)$，取 $R\to\infty$。每一步先前的改动均不含当前边，(5) 给协方差比一致正下界，其中 $\operatorname{Cov}(B_a,A_R)/\operatorname{Cov}(B_0,A_R)\to1$ 由平移不变热泛函得到。迭代次数固定，故可逐分支取极限。对 $\nu[Y\sigma_a]$ 先平方再平均至少是原律下 $E[Y\sigma_a]$ 的平方，即 $|E[F(\sigma_a-\sigma_{\theta a})]|^2/4$。最后由镜像不变性及热条件负定性 $-\mathcal L(F^2)\ge-\mathcal L(Y^2)$。这给 (8)。

## 热谱密度在穿孔环面处处严格正

由全阶磁差分，取距离 $s=|z|$ 的两枚磁点，将 $D^l\sigma_z$ 和 $\sigma_0$ 分别投到各自半径 $s/5$ 的外部，乘积在 $\mathcal L$ 下不变。两投影的模分别至多 $C_l g_s s^{-l},C g_s$，故
$$
                 |D^l d(z)|\le C_l D(s)s^{-l}.                     \tag{9}
$$
固定小距离可改常数。磁二点相同估计将 $D(s)$ 换成 $q_s$ 即可。$D^l$ 此处表示任意单位步混合差分，不是 $D(s)$ 的幂。

以 $d(z)$ 为系数作分布 Fourier 级数，负号后的分布在穿孔环面恰是 $3d\rho/\Lambda$。确实对支撑避开原点的光滑测试用谱表示，常数项消失，交换无穷和由 $1-\cos(k\cdot z)\le C |z|^2\Lambda(k)$ 和测试的快速衰减保证。取光滑二幂分割，在 $|z|\asymp s$ 的每段，用 (9) 作 $l$ 次分部求和，其 Fourier 变换的 $b$ 阶导数至多
$$
                C_{b,l}\,s^{3+b} D(s)(1+s|k|_2)^{-l} .            \tag{10}
$$
取 $k\in[-\pi,\pi]^3$，沿最大坐标分部求和，每次差分花费 $O(s^{-1})$，包括差到截断和导数产生的多项式。得出光滑非负密度 $T(k)$。同理磁谱在穿孔环面有光滑密度 $\widehat G(k)$，且 $\widehat G(k)\ge c>0$，后者由[热谱支配 (42) 后](../switching.md#热谱支配)的有限能量下界即得。

反设 $T(k_0)=0$，$k_0\ne0$，换轴使第一坐标非零模 $2\pi$。在附近 $T(k)\le C|k-k_0|_2^2$。取紧支光滑函数 $\varphi$，在单位球内等于一。令 $R$ 为 $M s_n$ 的充分大固定倍数，$u_x=e^{ik_0\cdot x}\varphi(x/R)$，$v_x=u_x-u_{x-e_1}$。将 (8) 分别用于实虚部后相加。用 $\widehat v(k)=\sum v_x e^{-ik\cdot x}$，左边为
$$
                    \int |\widehat v(k)|^2T(k)\,dk=O(R).
$$
事实上
$|\widehat u(k)|\le C_l R^3(1+R\,{\rm dist}(k,k_0))^{-l}$。
邻域内积分用二次零点上界。邻域外用 $|1-e^{-ik_1}|^2 T(k)$ 可积和任意大的 $l$。另一方面，一致于 $a\in S_n$，有
$$
 \sum_x v_x\big(G(x-a)-G(x-\theta a)\big)
   =e^{ik_0\cdot a}|1-e^{-ik_{0,1}}|^2\widehat G(k_0)+O(R^{-1}).
$$
这是对磁谱用乘子 $|1-e^{-ik_1}|^2$ 后的波包计算。邻域中将乘子与密度的积换成中心值，误差由 $|\widehat u(k)|\,{\rm dist}(k,k_0)$ 的积分控制。邻域外用磁谱总质量一，主项用 Fourier 逆变换及 $\varphi(a/R)=1$。故 (8) 右端至少为 $c M^{2n}\asymp R^\delta$，与 $\delta>1$ 矛盾。

## 低频率及任意多分开点

现在只在固定核上使用二、四点全极限。首先有某个 $\omega\le\lambda\le1-\omega$ 使
$$
          \frac{d(\lfloor R z\rfloor)}{D(R)}
                    \longrightarrow |z|_2^\lambda                 \tag{11}
$$
在穿孔紧集上一致。证明如下。固定大数 $b$，取远磁对 $A=\sigma_{\lfloor bR u\rfloor}\sigma_{\lfloor bR v\rfloor}$，$u,v$ 为预先选定的互异单位向量。$X_z=\sigma_0\sigma_{\lfloor Rz\rfloor}$。在离零的固定紧集上，各内磁点、外磁点分别预测到自身半径 $c R$、$c bR$ 的盒外，其中 $c$ 取足够小。分离使四点及相应二点配对不变，所得内外乘积的一次矩至多 $Cq_R,Cq_{bR}$，内乘积热荷仍为 $d(\lfloor Rz\rfloor)$。由[热秩一 (2)](../finite-rank.md#结论)，
$$
 \operatorname{Cov}(X_z,A)
  =d(\lfloor Rz\rfloor)\operatorname{Cov}(B_0,A)
      +O\left(b^{-\omega}\frac{p_{bR}}{p_R}q_R q_{bR}\right).
$$
主项与误差中去掉 $b^{-\omega}$ 后的尺度可比。故将上式除以 $z=e_1$ 的相应协方差，恰得 (11) 左边加 $O(b^{-\omega})$。固定 $b$ 后两个协方差在 $q_R^2$ 单位下均收敛，分母有依赖 $b$ 的正下界。再令 $b\to\infty$，得左边极限唯一且连续。记极限为 $h(z)$。用任一旋转 $O$ 同时转动 $z,e_1,u,v$，同一估计及四点极限的旋转不变性给 $h(Oz)/h(Oe_1)=h(z)$。故 $O\mapsto h(Oe_1)$ 是紧群到正乘法群的连续同态，只能恒为一。于是 $h(z)$ 只依赖 $|z|_2$。沿一条轴换尺度，径向极限满足 $h(st)=h(s)h(t)$，整数取整误差由 (9) 消去。连续正乘法函数及两侧滑动幂给 (11)。

由 (10)–(11) 得
$$
          \frac{T(k/R)}{R^3 D(R)}
              \longrightarrow c_\lambda |k|_2^{-3-\lambda},
          \qquad c_\lambda>0                                      \tag{12}
$$
在 $\mathbb R^3$ 穿孔紧集上一致。事实上将空间和截到 $\epsilon R<|z|_2<KR$ 并光滑过渡，(11) 给 Riemann 极限。小端按两侧滑动幂费用至多 $C\epsilon^{3+\omega}$，大端按 (10) 费用至多 $C_l K^{4-\omega-l}$。故极限是 $-|x|_2^\lambda$ 的 Fourier 变换在穿孔处的密度。用
$$
       -|x|_2^\lambda=C_\lambda\int_0^\infty
                     (e^{-t|x|_2^2}-1)t^{-1-\lambda/2}\,dt,\quad C_\lambda>0
$$
与高斯 Fourier 公式即可得到 (12) 的正系数。恒等式可先在积分两端截断再对穿孔测试取极限，常数项不贡献。结合穿孔严格正性得 (1)。

最后写 $P(k)=\sum_i v_i e^{ik\cdot z_i}$。取非负非零光滑 $\zeta$ 支在 $1<|k|_2<2$。$r$ 充分大时令 $s=r/K$，$K$ 为充分大的固定数。由 (1)
$$
 \int|P(k)|^2 T(k)\,dk
          \ge c D(s)\int |P(k)|^2s^3\zeta(sk)\,dk.
$$
右侧积分矩阵的对角为固定正数，非对角每行绝对和至多
$C_l\sum_{j\ge1}(j+1)^3(1+K j)^{-l}$，按距离 $[jr,(j+1)r)$ 分组及球堆积即得。取 $l>5$、再取 $K$ 大，行和小于对角的一半，且 $D(s)\asymp_K D(r)$。有界的 $r$ 直接用 (1) 和 Parseval。由谱表示得到 (2)。

## 与固定核任务的关系

(5) 是真实稀疏扰动下的相对上、下界。穿过这类边的热响应即使同时改变任意多个稀疏镜边也只付统一的 $O(\eta)$ 相对误差。(3) 则表明热荷为零的切向在 Fourier 正锥内没有可利用的退化频率，且严格性不随增大有限跨度而消失。例如若某一有限程实对称权 $W$ 满足 $\sum W d=0$，而 $D_W+\epsilon D_{J_{\rm nn}}\ge0$，则应用 (3) 于 $W+\epsilon J_{\rm nn}$ 得 $\|W\|_\infty\le C\epsilon$。目前没有把 (5) 的稀疏扰动扩大到每站都改动的立方对称临界核，也没有控制有号消热方向对远端观测的总体积和。
