# 有限程的热泛函与严格双向幂

本页在[格点估计 (3)–(4)](finite.md) 和[异域双臂估计 (1)–(7)](finite-thermal.md) 对核族一致的条件下，将 [双副本正锥][cone]、[严格配对][strict]、[秩一][rank]、[行列式][wedge] 移到有限程全格。双臂估计 (1) 只需其中的准乘和固定倍径比较，两端的严格幂均在下文推导。所用输入包括正边界臂、完整缓冲内的 Harnack 及单端去接线、不同域的局部实路径移动与接合。以下没有假设原格反射正性、轴向二点凸性、连续极限唯一性或热临界指数。

## 傅里叶序的磁化比较

这一节独立于下文的临界估计。对平移不变、对称的有限程核 $K$，令
$$
 D_K(k)=\widehat K(0)-\widehat K(k)
       =\sum_z K(z)(1-\cos(k\cdot z)).
$$
若两枚铁磁核 $K_0,K_1$ 在整个频率环面满足 $D_{K_1}\ge D_{K_0}$，则在任意有限周期盒上，任意非负**常**外场的磁化和零场易感率均按同方向有序。无限格每个正齐次外场的磁化及零场全正自发磁化也有此序。因此
$$
 D_{J_1}\ge D_{J_0}\ \Longrightarrow\
                      \beta_c(J_1)\le\beta_c(J_0).                  \tag{F1}
$$
这些断言不要求逐键有序，也不要求镜像条件。

**有限图不等式。** 对铁磁模型及任意非负场 $h$，写 $m_h$ 为磁化向量，$C_h$ 为截断二点矩阵。对非负权 $f$ 和任意实权 $v$，令 $F=f\cdot\sigma$，$V=v\cdot\sigma$。[Ding–Song–Sun 定理 1.1][dss] 取共同实场 $s v$ 与非负增量 $h$，再用全局翻号，得到
$$
                  E_{h+sv} F+E_{h-sv}F\le 2 E_h F.
$$
在 $s=0$ 求二阶导数，立即有
$$
 \kappa_h(F,V,V)\le0,\qquad
 \operatorname{Cov}_h(F,V^2)\le
                  2(v^\mathsf T m_h)(v^\mathsf T C_h f).            \tag{F2}
$$
特别地，沿非负场的任意逐点非减路径，$C_h$ 按半正定序非增。这里 $v$ 可取有号，是后面比较的关键。

在有限周期盒对 $K_t=(1-t)K_0+tK_1$ 插值。令 $A$ 为 Fourier 乘子 $D_{K_1}-D_{K_0}$ 的实对称矩阵。由假设 $A=\sum_i v_i v_i^\mathsf T$，$A\mathbf1=0$。在一致的无向边计数下，对数未归一权对 $t$ 的导数除常数为 $-\sigma^\mathsf T A\sigma/2$。若核在周期商有自环，自环仅增加常数。由 (F2) 有
$$
 \frac{d}{dt}E_{t,h} F
       \ge -m_{t,h}^\mathsf T A C_{t,h} f,\qquad
 \frac{d}{dt}\log E_{t,0}e^{h\cdot\sigma}
       \ge -\tfrac12 m_{t,h}^\mathsf T A m_{t,h}.                    \tag{F3}
$$
第二式用 $\operatorname{Tr}(A(C_{t,0}-C_{t,h}))\ge0$。齐次场下右边均为零。对齐次磁化在零处取右导数即得周期盒零场易感率的序。热力学极限也可直接取压强。周期和自由盒对数配分除体积之差随边界体积比趋零，齐次正场下由 Lee–Yang 解析性和凸性得到导数极限。正场再下降至零即得全正自发磁化的比较，证明 (F1)。

对立方对称核写 $A_1(z)=\mathbf1_{\{|z|_1=1\}}$，$a(J)=\frac16\sum_z J(z)|z|_2^2$。在每个独立变号轨道平均并使用
$$
 1-\prod_{i=1}^3\cos(z_i k_i)
     \le\sum_i(1-\cos(z_i k_i))
     \le\sum_i z_i^2 (1-\cos k_i)
$$
得 $D_J\le a(J)D_{A_1}$。故
$$
                       a(J)\beta_c(J)\ge\beta_c(A_1).               \tag{F4}
$$
对 $B(z)=\mathbf1_{\{|z|_1=2\}}$，$a(B)=8$，所以 $(1+8t)\beta_c(A_1+tB)$ 在 $t\ge0$ 非减。确实 $(D_{A_1}+tD_B)/(1+8t)$ 随 $t$ 非增。

**非齐次磁窗。** 在边长 $L$ 的周期盒，令 $\chi$ 为 $K_1$ 的零场易感率，$\nabla_i$ 为一格坐标差分。取 $h,f\ge0$，满足
$$
 \sqrt\chi(\|h\|_2+\|f\|_2)\le M,\qquad
 \sqrt\chi\sum_i(\|\nabla_i h\|_2+\|\nabla_i f\|_2)\le M/R .
$$
对核族共同有限的跨度和强度上界，有
$$
 \begin{aligned}
 E_{1,h}F-E_{0,h}F &\ge -C_M\|K_1-K_0\|_\infty\,\chi/R^2,\\
 \log E_{1,0}e^{h\cdot\sigma}-\log E_{0,0}e^{h\cdot\sigma}
       &\ge -C_M\|K_1-K_0\|_\infty\,\chi/R^2.                       \tag{F5}
 \end{aligned}
$$
事实上 $0\preceq C_{t,h}\preceq C_{t,0}\preceq\chi I$，最后一步由零场行和及刚证的齐次比较。平移不变性和均值定理给 $\|\nabla_i m_{t,h}\|_2\le\chi\|\nabla_i h\|_2$。对 $C_{t,h} f$ 求差，平移 $f$ 的项至多 $\chi\|\nabla_i f\|_2$，余项是沿 $h$ 与其平移之间的第三累积量积分。该段上任何 $a$ 都满足 $\sqrt\chi\|a\|_2\le M$，且对任意实权 $u$ 有
$$
       \|(u\cdot\sigma)^\circ\|_{L^4(E_{t,a})}
                         \le C_M\sqrt\chi\|u\|_2 .
$$
这是基于零场 Wick 上盖的 Cauchy 估计，分子中的倾斜有 $E_{t,0}e^{2a\cdot\sigma}\le e^{2M^2}$，分母至少一。有号权先逐项取绝对值。因此对任意二阶单位向量 $v$，用 $2,4,4$ 次 Hölder 得
$$
 |\kappa_{t,a}(v\cdot\sigma,f\cdot\sigma,\nabla_i h\cdot\sigma)|
                   \le C_M\chi^{3/2}\|f\|_2\|\nabla_i h\|_2 .
$$
于是 $\sum_i\|\nabla_i(C_{t,h}f)\|_2\le C_M\sqrt\chi/R$。在 (F3) 用 $0\preceq A\preceq C\|K_1-K_0\|_\infty\sum_i\nabla_i^*\nabla_i$，积分即得 (F5)。

在 $L\asymp R$ 且强端满足下文临界估计时，$\chi\lesssim L^3 q_L$。确实对周期盒上间距 $s$ 的两点可给定各自半径小固定倍 $s$ 的盒外自旋，正臂给二点上盖 $Cq_s$，再求和即可。对共同 $R^3g_R$ 单位的固定光滑磁窗，(F5) 的误差因而为 $O(Rq_R)=o(1)$。这里要有**有效耦合**的傅里叶序；在两个不同核各自的临界点，它通常不成立。

## 含正最近邻时的严格比较

本节继续只用有限图。设 $B$ 是立方对称的有限程铁磁核，在最近邻以外有正键，$J_t=A_1+tB$，$0\le t\le1$。存在
$$
                      0<a_-<a_+<a(B)
$$
使 $(1+a_-t)\beta_c(J_t)$ 非增、$(1+a_+t)\beta_c(J_t)$ 非减。尤其对 $s<t$，
$$
 \boxed{\qquad
 \frac{1+a_+s}{1+a_+t}\le
          \frac{\beta_c(J_t)}{\beta_c(J_s)}
                      \le \frac{1+a_-s}{1+a_-t}.\qquad}             \tag{F6}
$$
因此 (F4) 对所有含正最近邻和更远正键的立方核严格，且 $(1+a(B)t)\beta_c(J_t)$ 有统一正的下斜率。下证更强的齐次场比较，常数可依赖于 $B$。

**磁化响应。** 设 $K$ 是三维立方周期盒上的平移及立方对称铁磁核，跨度及强度有固定上界，最近邻耦合至少为 $\kappa>0$。周期足够大即可。对齐次外场 $0<h\le H$，令
$$
 M=\sum_x\sigma_x,\qquad U(F)=\operatorname{Cov}_h(M,F),\qquad
 U_1=U(\sigma_0\sigma_{e_1}),\qquad
 d_h(z)=U(\sigma_0\sigma_z)/U_1.
$$
下证 $U_1>0$，且对每个固定的跨度上界，存在一致的 $c>0$，使
$$
 \begin{aligned}
 c&\le d_h(z) &&(z\ne0),\\
 d_h(z)&\le |z|_2^2-c &&(|z|_1\ge2)
 \end{aligned}                                                       \tag{F7}
$$
对该跨度内的一切位移成立。常数允许依赖 $H$。

先证局部估计。对边 $a=\{0,e_1\}$ 写 $\sigma_a=\sigma_0\sigma_{e_1}$，$b$ 为与 $a$ 不交的固定最近邻边。则
$$
                     U(\sigma_a\sigma_b)\ge cU_1.                   \tag{F8}
$$
令 $Z$ 为配分函数，仅对单键 $K_b$ 变动，在对称核处有
$$
 Z^{-2}\partial_{K_b}(Z^2U_1)
 =U(\sigma_a\sigma_b)+\langle\sigma_b\rangle U_1
                         -\langle\sigma_a\rangle U(\sigma_b)
 =U(\sigma_a\sigma_b).
$$
对两份独立副本 $\sigma,\tau$ 写 $S=(\sigma-\tau)/2$，$T=(\sigma+\tau)/2$。按 $\sigma\tau$ 为负、正分成两域 $D,E$，给定分域后 $S,T$ 分别在 $D,E$ 服从双倍耦合、外场为 $0,2h$ 的 Ising 模型。在域内开 FK 实边，对每个簇求和其符号。于是
$$
 U_1=2\,E\big[\mathbf1_{\{a\text{ 两端异域}\}}\,
                       |C_D|\tanh(2h|C_E|)\big] .                  \tag{F9}
$$
这里 $C_D,C_E$ 是包含 $a$ 相应端点的两簇。确实，两副本之差相乘再除以二给 $2(\sum S)(S_0 T_{e_1}+T_0 S_{e_1})$。有限能量和 $h>0$ 保证 (F9) 严格正。

固定分域，若 $b$ 两端异域，其对 $Z^2U_1$ 的贡献与 $K_b$ 无关。若两端同域，贡献为 $u\cosh(2K_b)+v\sinh(2K_b)$，其中 $u,v\ge0$。这是将该边指数因子拆开后在删边的两域中对自旋乘积用 Griffiths 第一不等式。因此导数至少是后一类总贡献的 $2\tanh(2\kappa)$ 倍。

现在证 (F9) 中 $b$ 两端同域的部分占固定正比例。取固定大立方 $Q$，使 $a,b$ 离边界都大于跨度加二。给定 (F9) 的任意正贡献记录，即分域和开边集合。在 $Q$ 外诱导的开边图中，对每个根簇保留其所含的最大外部连通分支，并保留一条通向该分支的原开跨界边，记其内端为端口。每簇所含这类分支数至多为固定的跨界边数。无外部顶点的簇只需在边界指定一个虚端口，保证两端口不同。

在 $Q$ 删除 $b$ 两端后的最近邻图中，有两条顶点不交的路把 $a$ 两端连到两端口，无需指定配对。事实上再删除任意一个顶点后该图仍连通。每个剩余内点有六条除起点外不交的直线到表面，最多三条受阻，而立方表面删至多一点仍连通。由 Menger 定理得两路。给两路赋原端口所对应的域，虚端口使用缺少的域。强制两路开通，保留选定跨界边和全部外部记录，其余内部与跨界边闭合，未定内部顶点统一赋同一域。于是 $a$ 两端仍异域，$b$ 两端同域。各域新根簇大小至少为旧大小的固定比例，因为旧大小至多是 $|Q|$ 加上固定倍的最大分支大小。由 $\tanh$ 的凹性，(F9) 的权也至少保留固定比例。

无符号记录的未归一权由如下因子相乘。异域边因子一，同域闭边为 $e^{-2K_e}$，开边为 $e^{2K_e}-e^{-2K_e}$，$D$ 簇因子二，$E$ 簇因子 $2\cosh(2h|C|)$。改动的边与点数有界，新增开边仅用正下界，故边因子的比有正下界。合并、分裂两个 $E$ 簇时，利用 $1\le\cosh(u+v)/(\cosh u\cosh v)\le2$ 对 $u,v\ge0$ 成立，簇因子的比也有统一正下界。域改变的点仅在 $Q$ 内，拆成单点后改域的花费受 $H$ 控制。固定任意确定的选择规则，原像数有界，求和即证所需比例，从而得 (F8)。同一构造改用 $\{0,z\}$ 作新根，无需删除 $b$ 的两端，证明 (F7) 下界。

**反射奇扰动。** 若 $Y$ 是在某个立方反射下变号的线性自旋和，Ding–Song–Sun 比较与反射对称给出
$$
                  U(e^{sY})\le0 \qquad(s\in\mathbb R).              \tag{F10}
$$
确实，对 $h\pm sY$ 两种倾斜的 $M$ 期望相同，平均至多是未倾斜期望。展开指数为各点 $\cosh$ 因子乘以多重线性式时，按点数为奇数的各项之和由同一反射消去。以 $e=e_1$，先取
$$
           Y=\sigma_0-\sigma_e-\sigma_{e_2}+\sigma_{e+e_2}.
$$
对 $x_1\mapsto1-x_1$ 它为奇。除去 $\cosh$ 因子并令 $s\to\infty$，(F10) 给
$$
              -4+2d_h(e+e_2)+U(\sigma_a\sigma_{a+e_2})/U_1\le0.
$$
由 (F8)，$d_h(e+e_2)\le2-c$。

另一方面，(F2) 取 $F=M$、$\sum_x v_x=0$ 得 $\sum_{x,y}v_xv_y d_h(x-y)\le0$。因 $d_h(0)=0$，有限傅里叶展开有
$$
              d_h(z)=\sum_{k\ne0}w_k(1-\cos(k\cdot z)),\qquad w_k\ge0.
$$
从而 $\sqrt{d_h}$ 满足三角不等式，因为它是向量 $(\sqrt{w_k/2}(e^{ik\cdot z}-1))_k$ 的范数。特别地 $d_h(3e)\le9$。在 (F10) 中改取
$$
        Y=\sigma_0-3\sigma_e+3\sigma_{2e}-\sigma_{3e},\qquad
        u=\tanh s,\quad v=\tanh(3s)/u=(3+u^2)/(1+3u^2).
$$
该扰动对 $x_1\mapsto3-x_1$ 为奇。除去 $\cosh$ 因子及 $u^2 U_1$，由 (F8) 得
$$
 \begin{aligned}
 0&\ge -2v+2v d_h(2e)-d_h(3e)-v^2
                  +u^2v^2 U(\sigma_a\sigma_{a+2e})/U_1\\
  &\ge -(3-v)^2-2v(4-d_h(2e))+c u^2v^2 .
 \end{aligned}
$$
取足够小的固定 $u>0$，因 $3-v=O(u^2)$，即得 $d_h(2e)\le4-c'$。

对 $n\ge2$，三角不等式给 $\sqrt{d_h(ne)}\le n-2+\sqrt{4-c'}$。再把傅里叶表示按独立变号平均。对任意两组不重叠坐标上的向量 $x,y$，由 $1-ab\le(1-a)+(1-b)$ 对 $a,b\in[-1,1]$ 成立，得 $d_h(x+y)\le d_h(x)+d_h(y)$。只要有一个坐标绝对值至少二，使用轴向严格上界即可。若非零坐标全为单位长且至少两个，将其中两个分为一组使用面对角严格上界。得到 (F7)。

**插值。** 取 $\lambda$ 在紧正区间
$[\beta_c(A_1+B),(1+a(B))\beta_c(A_1)]$，$a\in[0,a(B)]$，$K_t=\lambda J_t/(1+at)$。这一族满足刚才的一致性条件。以 $h\in(0,H]$ 固定，在体积 $V$ 上有
$$
 \frac{d}{dt}\frac{E_{K_t,h}M}{V}
    =\frac{3\lambda U_1}{(1+at)^2}
                 \left(\frac16\sum_z B(z)d_h(z)-a\right).
$$
由 (F7) 可一致选取 $0<a_-<a_+<a(B)$，使括号中的加权和严格介于两者之间。因而 $a=a_-$ 时磁化递增，$a=a_+$ 时递减。令 $h\downarrow0$ 前先除以 $h$ 得到有限盒零场易感率的比较。若先取热力学极限再令 $h\downarrow0$，则得自发磁化的比较。由 Griffiths 不等式和 $\beta_c(J_t)$ 的单调性，所有 $(1+at)\beta_c(J_t)$ 均落在所选区间内。比较这两个 $a$ 对应的磁化转变位置即得 (F6)。

## 严格比较的光滑磁窗版本

设周期盒边长 $L\asymp R$ 为偶数。除上一节的假设外，设 $J_t$ 对每个半整数坐标镜面满足同侧差耦合非负。这只需对互不相同的同侧点 $u,v$ 有 $J_t(u-v)\ge J_t(u-\theta v)$，其中 $\theta$ 为该镜像，周期盒上取两个镜面之间的半盒为一侧。该条件对 $\ell^1$ 距离二的例子成立。可把 (F6) 的 $a_-$ 取小一些、$a_+$ 取大一些，仍满足 $0<a_-<a_+<a(B)$，使下述断言成立。

取 $a=a_-$ 或 $a_+$，$K_t=\lambda J_t/(1+at)$，$\lambda$ 仍在上一节指定区间内。比较 $s<t$，前一种情形以 $K_t$ 为强端，后一种以 $K_s$ 为强端，另一端称弱端。记 $\chi$ 为强端的零场周期盒易感率。取满足 (F5) 前光滑性假设的 $f,h\ge0$，并设 $\|h\|_\infty\le H$。对每个 $\epsilon>0$，
$$
 \begin{aligned}
 E_{\rm 强,h} F-E_{\rm 弱,h}F
      &\ge -C_{M,\epsilon}(t-s)(R^{-1}+\chi R^{-2+\epsilon}),\\
 \log E_{\rm 强,0}e^{h\cdot\sigma}-\log E_{\rm 弱,0}e^{h\cdot\sigma}
      &\ge -C_{M,\epsilon}(t-s)(R^{-1}+\chi R^{-2+\epsilon}).        \tag{F11}
 \end{aligned}
$$
参数 $a_\pm$ 可依赖 $B,H$，不依赖 $M,\epsilon$。当强端临界且满足本页下文的严格幂，选 $\epsilon<2\alpha-1$ 即得消失误差。第二式只需在场 $uh$ 和权 $f=h$ 上将第一式从 $u=0$ 积到一。

**平移求和。** 固定路径上的一个核，用 $U(Y)=\operatorname{Cov}_h(F,Y)$，$F=f\cdot\sigma$。令 $\mathfrak C$ 为立方群，写
$$
       P_z=\frac1{|\mathfrak C|}\sum_{\rho\in\mathfrak C}
                     \sum_x U(\sigma_x\sigma_{x+\rho z}),\qquad
       P_1=P_{e_1},\qquad \Delta=R^{-1}+\chi R^{-2+\epsilon}.
$$
这些量非负由 Griffiths 不等式得。将证明对固定跨度内的非零位移
$$
 \begin{aligned}
 P_z&\ge cP_1-C_M\Delta,\\
 P_z&\le (|z|_2^2-c)P_1+C_{M,\epsilon}\Delta
                                      &&(|z|_1\ge2).                \tag{F12}
 \end{aligned}
$$
这里 $c>0$ 与 $M,\epsilon$ 无关。将这两式代入
$$
 \partial_t E_{K_t,h}F
      =\frac{3\lambda}{(1+at)^2}
                 \left(\frac16\sum_z B(z) P_z-aP_1\right),
$$
与 (F6) 同时选取 $a_\pm$，便得第一式。沿途零场易感率至多为 $\chi$ 只用前节的齐次场比较。

令 $W=C_h f$。由 (F2)，矩阵 $R_{xy}=-\kappa_h(F,\sigma_x,\sigma_y)$ 半正定。故
$$
 \widetilde P_z
 =\frac1{|\mathfrak C|}\sum_\rho\sum_x (R_{xx}-R_{x,x+\rho z})
 =P_z+\frac1{|\mathfrak C|}\sum_\rho
            \langle \nabla_{\rho z}m_h,\nabla_{\rho z} W\rangle
$$
条件负定，$\nabla_v$ 表平移 $v$ 格之差。由 (F5) 证明中的导数上盖，$\widetilde P_z=P_z+O_M(\chi/R^2)$。因此 (F7) 用到的三角不等式及分组次可加性都可对 $\widetilde P$ 使用。

**带权的局部改动。** (F9) 中两因子改为
$$
       F_D=\sum_{u\in C_D} f_u,\qquad
       T_E=\tanh\left(2\sum_{u\in C_E}h_u\right).
$$
固定分域求导的正性依旧成立。将 $a,b$ 两键交换再平均，$Z^{-2}\partial_{K_b}(Z^2 U(\sigma_a))$ 与 $Z^{-2}\partial_{K_a}(Z^2 U(\sigma_b))$ 的平均恰是 $U(\sigma_a\sigma_b)$，无须平移不变的外场。沿用 (F8) 的改动，在每个外部根簇按 $f,h$ 的相应总量选最大分支。令 $\operatorname{osc}_Q f$ 为 $Q$ 上的极差，因新根必在 $Q$ 内，改后两因子分别至少为
$$
         c F_D-C\operatorname{osc}_Q f,\qquad
         c T_E-C\operatorname{osc}_Q h .
$$
例如改前 $F_D$ 至多为固定倍的最大分支权加 $|Q|\max_Q f$，而新根至少给出 $\min_Q f$。另一因子再用 $\tanh$ 的凹性及 Lipschitz 性。记录权之比仍有统一正下界。故从下方估计乘积，损失至多为 $C(T_E\operatorname{osc}_Q f+F_D\operatorname{osc}_Q h)$。异域指示下 $T_E,F_D$ 的期望分别由两个原根处的 $m_h,W$ 之和控制。确实 $E T_x=m_h(x)$，$W_x=2E[S_x\sum f_y S_y]$，在域内求和符号即得。对全部平移求和，Cauchy 不等式给损失至多
$$
       C\sum_i(\|\nabla_i f\|_2\|m_h\|_2+
               \|\nabla_i h\|_2\|W\|_2)\le C_M/R .
$$
这也适用于把新根从 $a$ 的两端移到指定相对位移的情形，证明了 (F12) 第一式。对矩形和共线四点，所得 $\sigma_a\sigma_b$ 响应按平移求和再按立方群平均后至少为 $cP_1-C_M/R$。

**镜像奇函数的估计。** 为证明 (F10) 的近似版，取支撑于固定小盒、关于上述半整数镜面 $\theta$ 变号的有界局部函数 $Y$。记 $Y_x$ 为将整个图样平移 $x$ 的函数。则对任意 $\delta>0$，
$$
 \left(\sum_x |E_h Y_x|^2\right)^{1/2}
       +\left(\sum_x |U(Y_x)|^2\right)^{1/2}
          \le C_{M,\delta,Y}\sqrt{\chi} R^{-1+4\delta}.             \tag{F13}
$$
固定一次平移，暂将其并入记号。零场下把镜像对折为 $S_u=(\sigma_u-\sigma_{\theta u})/2$ 和 $T_u=(\sigma_u+\sigma_{\theta u})/2$，$u$ 在开半盒 $\mathcal H$。给定各对类型 $\eta$，两组活跃符号独立，分别有两倍差耦合和两倍和耦合，均铁磁。写 $Q^\eta(u,z)=E_0[S_u S_z\mid\eta]$，记 $G$ 为原周期盒零场二点，则
$$
 0\le Q^\eta\le1,\qquad
 Q(u,z):=E_0 Q^\eta(u,z)=\tfrac12(G(u-z)-G(u-\theta z)).
$$
令
$$
 A_z=|h_z-h_{\theta z}|+|f_z-f_{\theta z}|,\qquad
 B_z=h_z+h_{\theta z}+f_z+f_{\theta z},\qquad
 \Phi_\eta=E_0[e^{A\cdot S+B\cdot T}\mid\eta].
$$
对 $|\zeta|\le1$ 的复数 $\zeta$ 有
$$
 \left|E_0[Y e^{(h+\zeta f)\cdot\sigma}\mid\eta]\right|
      \le C_Y\Phi_\eta\sum_{u\in I,\ z\in\mathcal H}
                                     A_z Q^\eta(u,z),
$$
其中 $I$ 是支撑折到正半盒的固定有限集。展开 $Y$ 为多重线性式，反射奇性使每项含奇数个 $S$。再展开指数取绝对值，零场 Griffiths 第一不等式把各场系数替成非负 $A,B$。在 $S$ 部分，奇单项式的期望由其各站磁化之和控制，这是对外场 $A,-A$ 的单调耦合。每点磁化由 [Ding–Song–Sun][dss] 的二点比较沿场积分，上盖为 $\sum_z A_z Q^\eta(u,z)$，$T$ 部分只用单项式不超过一。

由于 $A\cdot S+B\cdot T$ 等于原格上二范数至多 $C M/\sqrt\chi$ 的场，Jensen 与零场 Wick 上盖给 $\|\Phi_\eta\|_{L^p}\le C_{M,p}$ 对每个固定 $p<\infty$。故对 $0<\delta<1$，用 Hölder 和 $0\le Q^\eta\le1$，换回原格后右边由
$$
                C_{M,\delta,Y}\sum_{u\in I,\ z\in\mathcal H}
                                    A_z Q(u,z)^{1-\delta}
$$
控制。同一界控制 $\zeta=0$ 处导数，因而也控制 $|E_h Y|+|U(Y)|$，这里使用 $E_0e^{h\cdot\sigma}\ge1$ 及 $|E_hF|\le C_M$。

令 $d(z)$ 为至最近镜面的格距，取正侧为正、负侧为负的有号距离。它是 1-Lipschitz 且镜像奇。对 $u\in I$ 有
$$
 0\le 2\sum_{z\in\mathcal H}d(z)Q(u,z)
     =\sum_z d(z)G(u-z)\le C_Y\chi.
$$
最后一步将中心 $u$ 镜像一次再作差，$u,\theta u$ 相距有界。又 $\sum_{\mathcal H}d(z)\lesssim R^4$，故
$\sum_{\mathcal H}d(z)Q(u,z)^{1-\delta}\lesssim\chi R^{4\delta}$。
恢复每个平移 $x$，$A_{x+z}$ 在平移变量的二范数至多为
$C d(z)\sum_i(\|\nabla_i h\|_2+\|\nabla_i f\|_2)$。代入并用 Minkowski 不等式得 (F13)。

**完成比较。** 逐一使用 (F10) 中的矩形、共线线性和 $Y$，将 $e^{\pm sY}$ 除去各点的 $\cosh$ 因子，得局部函数 $B_\pm$。写 $L_\pm=E_h B_\pm$，$N_\pm=U(B_\pm)$。Ding–Song–Sun 给 $N_+/L_++N_-/L_-\le0$，故
$$
    N_++N_-\le
      (N_+-N_-)(L_+-L_-)/(L_++L_-).
$$
对固定 $s$，分母有正下界。$B_+-B_-$ 是反射奇函数，故右边绝对值对所有平移求和后由 (F13) 及 Cauchy 控制到 $C_{M,\epsilon,s}\chi R^{-2+\epsilon}$，取 $8\delta\le\epsilon$。左边恰好留下偶数点各项。对矩形用任一固定非零 $s$，对共线图样用足够小的固定 $s$。按立方群平均，四点下界、$\widetilde P_{3e}\le9\widetilde P_e$ 及 (F7) 的代数给
$$
 P_{e_1+e_2}\le(2-c)P_1+C_{M,\epsilon}\Delta,\qquad
 P_{2e_1}\le(4-c)P_1+C_{M,\epsilon}\Delta.
$$
再对 $\widetilde P$ 使用三角不等式和变号平均。轴向长度 $n\ge2$ 时，可直接用
$\widetilde P_{ne}\le(n/2)\widetilde P_{2e}+n(n-2)\widetilde P_e$
来避免对误差开方。这证明了 (F12) 及 (F11)。

## 结论

用 [有限程族](finite.md) 的 $\mathcal J_{m,c,C}$，即固定跨度、耦合有共同上盖、最近邻有共同正下界、立方对称、坐标及面对角站镜的同侧差耦合非负。各核都取自身临界点、零场无限体积自由态。特别包含全段
$$
 J_t(z)=\mathbf1_{\{|z|_1=1\}}+t\mathbf1_{\{|z|_1=2\}},\qquad 0\le t\le1 .
$$
下文隐常数对本族统一。记 $G(x)=\langle\sigma_0\sigma_x\rangle$，$q_s=G(\lfloor s\rfloor e_1)$，$g_s=\sqrt{q_s}$，$Q_s(z)$ 为最大范数立方。沿用 $1/2<\alpha<\gamma<3/4$ 使
$$
 c(r/R)^\gamma\le g_R/g_r\le C(r/R)^\alpha,\qquad 1\le r\le R .
$$
取两份独立副本，$D,E$ 分别为分歧、一致域，各域使用双倍耦合的 FK 实边。$P(r,R)$ 为 $0,re_1$ 在不同指定域各自沿实路走到半径 $R$ 的概率除以 $q_r$，$R<2r$ 时设为一。整数半径的固定倍取整、出壳或碰到相应厚内壳都只改变固定常数，详见[双臂稿](finite-thermal.md)。写 $\varepsilon_z=\sigma_z\sigma_{z+e_1}$。

存在统一的 $\omega>0$ 使
$$
 \boxed{\quad c\,\frac{q_R}{q_r}(r/R)^{1-\omega}
          \le P(r,R)\le C\,\frac{q_R}{q_r}(r/R)^\omega.\quad}       \tag{1}
$$
每个模型有一个平移、立方群不变的局部函数线性泛函 $\mathcal L$，消去常数与翻号奇函数，对每一条最近邻键的两端自旋积取一。若 $f$ 读 $Q_r(o)$，$h$ 读 $Q_{R-1}(o)^c$，至少一个翻号偶，$R\ge C_* r$，则
$$
 \begin{aligned}
 |\operatorname{Cov}(f,h)-\mathcal L(f)\operatorname{Cov}(\varepsilon_o,h)|
 &\le C P(r,R)(r/R)^\omega\,E|f|\,E|h|,\\
 |\mathcal L(f)|&\le C E|f|/P(1,r).
 \end{aligned}                                                     \tag{2}
$$
对于任意固定 $0<|d|_\infty\le m$，$\mathcal L(\sigma_0\sigma_d)$ 一致介于两个正常数间，并随核连续。特别地，(2) 对边界图样的相对误差保留热因子。若 $w=f-\mathcal L(f)\varepsilon_o$ 为偶函数，给出任意厚度至少 $m$ 的外壳全部自旋，
$$
 \|E[w-Ew\mid Q_{R-1}(o)^c]\|_\infty
       \le C E|f|\,P(r,R)(r/R)^\omega.                              \tag{3}
$$
这里的 $Ew$ 是全格自由值。条件期望实际只用首条厚壳，每个图样均有正概率，故原格上成立的统一上盖也适用于任意保持内区 Gibbs 规格的外部条件。若把中心化常数改成该模型新边际的期望，上盖至多加倍。

## 从站镜到全格二点连续模

[内点连续模][modulus]及其稀疏壳下尾原用最近邻二点梯度。本节给出替代证明。只用坐标站镜即有
$$
 G(z+2e_i)\le G(z)\quad(z_i\ge0).
$$
在关于 $x_i=z_i+1$ 的对称有限自由盒中，固定每对镜像自旋的类型及同号域符号，异号域为差耦合非负的零场铁磁模型。两站同侧的镜像差相关非负，耗尽得上式，参见[厚板反射][reflection]。逐坐标、按奇偶分别望远镜，对 $h\in(2\mathbb Z)^3$、$|h|_\infty\le s/8$ 有
$$
 \sum_{s\le |z|_\infty\le2s}|G(z+h)-G(z)|
        \le C |h|_\infty s^2 q_s .                                  \tag{4}
$$
确实在每条坐标线上分开正、负段，跨零部分至多 $O(|h|_\infty)$ 站，各比较项都在距原点可比于 $s$ 的环带上。下面先只在求和后使用这个估计。

取任意有限自由删图 $T$，$Q_H(o)$ 内保留完整原格，$b$ 在其外，写 $Q=G_T$，$f(z)=Q(z,b)$。以下在非零情形使用
$$
 \sup_{a,c\in Q_r(o)}
   |f(a)/f(c)-1|\longrightarrow0
            \qquad (H/r\to\infty),                                  \tag{5}
$$
这里将证明对这些图统一的 (5)。约定分母为零时不比较，邻近可达性由完整最近邻路保证。已有输入是内点 Harnack、$|Q(u,v)-G(u-v)|\le Cq_H$ 于半盒、正臂上盖和单端接线，见 [Kac 厚板 (5)][fold]、[选壳 (4)–(5)][annulus]、[全尺度泡 (6)][bubble]。Harnack 一节的原选壳假设在此只用于确保 $q_{cH}$ 比 $q_H$ 充分大，现由滑动幂保证。

取大整数 $B$ 和一列半径 $s_1>\cdots>s_k$，相邻倍率至少 $B$，$H/B\ge s_1$，$s_k\ge B(1+r)$。每壳在 $s\le |v-o|_\infty\le2s$ 中取概率 $\nu_s(v)\le C_0 s^{-3}$，只用 $v\equiv c\pmod{2\mathbb Z^3}$ 的点；固定一个足够大的 $C_0$。取 $h_v=G(v-c)$。在 $ab$ 源加真空的双电流中，以 $K$ 表包含两端的完整分量，记
$$
 X_s=\sum_v\nu_s(v)\mathbf1_{\{v\in K\}}/h_v,\quad
 A_s=\sum_v\nu_s(v)G(v-a)/h_v,\quad
 F_s=\sum_v\nu_s(v)f(v)/f(a).
$$
这些量的均值、$A_s,F_s$ 一致有正下界和有限上界。对 $s<t<u$ 有
$$
 \begin{aligned}
 E X_s&=\sum_v\nu_s(v)\frac{G(v-a)}{h_v}\frac{f(v)}{f(a)}
                  +O(B^{-1}),& E X_s^2&\le C,\\
 E X_sX_t&= A_s F_t+O(B^{-1}),&
 E X_sX_tX_u&\le A_s F_u+O(B^{-1}).                                 \tag{6}
 \end{aligned}
$$
说明与[内点连续模 (4)–(5)][modulus]的差异。对内一壳点 $i$ 和较外一壳点 $j$，$i-c$ 为偶位移。由 (4)、$Q$ 与全格的误差及 $q_H/q_t\lesssim (t/H)^{2\alpha}$，
$$
 \sum_j\nu_t(j)\,\left|Q(i,j)/h_j-1\right|\le C/B .
$$
一访是 $Q(a,i) f(i)/f(a)$。二访未归一质量介于 $Q(a,i)Q(i,j)f(j)$ 与此项加反序项之间，后者的增量除以 $h_i h_j f(a)$ 为 $O(q_t/q_s)$。下界由删去 $j$ 的双真空分量后两条腿的下降量展开得到，见[同稿][modulus]。三访上界由换源给出两个四点函数 $\langle\sigma_a\sigma_i\sigma_j\sigma_l\rangle_T\langle\sigma_i\sigma_j\sigma_l\sigma_b\rangle_T/f(a)$，$l$ 在 $u$ 壳。Wick 的主要配对为 $Q(a,i)Q(j,l)Q(i,j)f(l)/f(a)$，其余项归一后为 $O(B^{-1})$。以刚才的求和界代入即得 (6)，没有要求 $a$ 与 $i$ 同奇偶。重壳二矩由二访上盖和行和给出。

还需下尾。存在 $c_0,c_1>0$ 使任意上述壳列有
$$
                \Pr\!\left(\sum_s X_s<c_0 k\right)\le e^{-c_1 k}.
                                                                    \tag{7}
$$
依[内点连续模 (6)–(10)][modulus]，在普通双真空图中由外至内逐壳布 Poisson 标点，均值 $t\nu_s(v)/h_v$，删触标分量。记 $g_j$ 为第 $j$ 次删除后的 $ab$ 二点，$p_j=E g_j/f(a)$。则 $p_j$ 是前 $j$ 壳 $X_s$ 之和在 $t$ 的 Laplace 变换。若第 $j$ 壳尚有固定大倍 $M s_j$ 完整缓冲，余图一访二访与 Harnack 给 $E X_{s_j}\in[c,C]$、$E X_{s_j}^2\le C$；此处 $h_v$ 仍取原格。前一壳 $s_i$ 的任一标点分量碰此缓冲的条件概率至多 $C_M q_{s_i}^2/q_{s_j}$，由[普通双真空接线平方][hit]及补图后的单端接线。故坏余图的 $g_{j-1}/f(a)$ 加权质量至多
$$
 C_M t\sum_{i<j} p_{i-1} B^{-(j-i)} .
$$
用 $g_{j-1}\le g_{i-1}$ 即保留了各 $p_{i-1}$。取固定 $\lambda=e^{-C}/2$，增大 $B$，归纳该坏质量至多 $\eta t p_{j-1}$ 并由好图上的 Jensen 推出 $p_j\ge\lambda p_{j-1}$。再在好图用 $e^{-tX}\le1-tX+t^2X^2/2$，小固定 $t$ 给 $p_j\le(1-c't)p_{j-1}$，从而有 (7)。任取子列仍可用。

先令 $a\equiv c$。由 (4)，(6) 中 $A_s=1+O(B^{-1})$、$E X_s=F_s+O(B^{-1})$。于是给定 $\delta>0$，所有充分大的 $B$ 下，$|F_s-1|\ge\delta$ 的壳数一致有界。具体地，若 $3n$ 个 $F_s$ 都在长 $\tau$ 的小区间内，将其分三组各 $n$ 个，取各组 $X_s$ 的均值 $Y_i$，记 $F$ 为这些 $F_s$ 中任一值，$\xi=\tau+1/n+1/B$。由 (6)，
$$
 E Y_i=F+O(\xi),\qquad E Y_iY_j=F+O(\xi),\qquad
 E Y_1Y_2Y_3\le F+C\xi .
$$
故 $Y=\min_iY_i$ 满足 $E[Y(1-Y)^2]\le C\sqrt{\xi}$，而 (7) 给 $E(1-Y)^2\le C\sqrt{\xi}/c_0+3e^{-c_1n}$。先定 $\tau$ 小，$B,n$ 大，$F$ 必距一小于 $\delta$。有限分割即得断言。把源 $a$ 换成 $c$，对同一批 $\nu_s$ 亦有此结论。足够多壳有一枚共同好壳，故 $f(a)/f(c)\to1$ 对同奇偶端点统一成立。

再取不同奇偶的 $a,c$。所有选中的 $v$ 满足 $f(v)=(1+o_B(1))f(c)$，这是刚证的同奇偶情形。故 (6) 中一访、异壳二访的主项和异壳三访的上界统一变为
$$
               A_s f(c)/f(a) + o_B(1)
$$
其中 $s$ 是最小半径。对这些数再用同一有限分割及 (7)，除有界多枚壳外它们均可任意接近一。现在只在 $4s/3\le|v-o|_\infty\le5s/3$ 取原来的 $\nu_s$，以整批平移 $c-a$ 的概率作为交换 $a,c$ 后的新探针。新点 $v'=v+c-a$ 正好与 $a$ 同奇偶，$G(v'-c)=G(v-a)$，$G(v'-a)=G(v-c+2(c-a))$。由 (4)，新 $A'_s=A_s+O(B^{-1})$。在共同好壳上 $A_s f(c)/f(a)$ 和 $A'_s f(a)/f(c)$ 都任意接近一。正下界及 Harnack 遂给 (5)。这一步消除了未由站镜直接控制的奇步差。取自由耗尽还得到全格二点在固定相对距离外的统一相对连续模。

## 双臂的严格上幂

用 [Huang，命题 2.2 及定理 7.1][huang] 的共同站不等式与壳平均。命题 2.2 明确适用于任意有限零场铁磁图及其自由极限。这里以 (5) 替代梯度，再以双臂准乘得到严格幂。取 $a=0,c=re_1,b=Re_1,d=-Re_1$，$M=G(a-b)G(c-d)$，$U=-\kappa_4(\sigma_a,\sigma_b,\sigma_c,\sigma_d)/2$。在 $r\ll R$ 时将 $N$ 枚壳 $W_s=\{s\le|z|_\infty<2s\}$ 排在其中，固定 $N$ 后令包括两端在内的各相邻倍率都趋于无穷。取
$$
 w_s(u)=\frac{\mathbf1_{\{u\in W_s\}}}{\sum_{z\in W_s}G(z)^2},\qquad
 w=\frac1N\sum_s w_s,\qquad H_{ij}(u,v)=G(i-u)G(j-v)+G(i-v)G(j-u).
$$
共同站不等式是
$$
 \left(\sum_u w(u)\prod_{i\in\{a,b,c,d\}}G(i-u)\right)^2
       \le U\sum_{u,v}w(u)w(v)G(u-v)^2
                         [H_{ab}H_{cd}+H_{ac}H_{bd}](u,v).
$$
左侧为 $(1+o(1))M^2$，由 (5)。同壳的右侧双和以 $w_s$ 取权时至多 $CM$，因括号不超过 $C q_s^2 M$，且每行平方和至多 $C s^3 q_s^2$。$u\in W_s,v\in W_t,s<t$ 时，第一项括号为 $(1+o(1))M G(u)^2$，第二项是 $O(M q_s q_t)$，而 $G(u-v)=(1+o(1))G(v)$。于是异壳双和用 $w_s,w_t$ 取权为 $(1+o(1))M$。先令半径比增大，再令 $N$ 增大，得到 $(M-U)/M\to0$。交换 $b,d$ 亦然。全部误差对核族统一。

两种分离质量之和等于 $\operatorname{Cov}(\sigma_a\sigma_c,\sigma_b\sigma_d)$，由[双臂比较](finite-thermal.md)与 $q_r q_R P(r,R)$ 可比，而 $M\asymp q_R^2$。所以
$$
                 \sup_{R/r\ge L} P(r,R)\,q_r/q_R\longrightarrow0 .
                                                                    \tag{8}
$$
取 $L$ 大使上确界小于准乘上界常数倒数的一半，按 $L$ 倍逐段迭代，余下有界倍率用常数，即得 (1) 右侧。此论证只需要两磁端的比较和准乘。

## 开壳的有限磁测试

为把[正锥稿][cone]中的有限检出移过来，需要以下事实。给两张相距固定正比例的同心厚壳，中间留一条与两端分开的开壳。给定任意 $\epsilon>0$，可在开壳中取有限组光滑体窗的磁读数，按 $R^3 g_R$ 除并加独立高斯噪声，使两端全部微观自旋给定读数后的联合律相对于两条件边际乘积的总变差，平均小于 $\epsilon$。$R$ 为外尺度。窗、噪声和开始有效的尺度可对核族统一。

先在开壳放 $N$ 个相邻立方带 $U_j$，每带宽度 $d\asymp R/N$ 取偶数，最边上的余量不使用。取 $N$ 固定后使 $R$ 充分大。逐站报告为
$$
 Y_x=\sqrt{t/(R^3q_R)}\,\sigma_x+Z_x,\qquad t\ge N^2 ,
$$
$Z_x$ 为独立标准高斯。在两端分别接成 $S,T$ 的先验下进行试验，记已经报告前 $j-1$ 带的记录为 $\mathcal H_{j-1}$，$M_j=\sum_{x\in U_j}\sigma_x$，$a_j=\operatorname{Cov}(S,M_j\mid\mathcal H_{j-1})$，$c_j=\operatorname{Cov}(S,T\mid\mathcal H_{j-1})$。由[后验稿 (3)–(7)][posterior]、[本单元局部接线和有号分歧簇引理二至三](bootstrap.md)，
$$
              c_j\le C \frac{g_R}{g_d}\frac{a_j}{d^3g_d}.          \tag{9}
$$
这里用的是固定核下的正臂与内点接线，未用最近邻的连续极限。简述适配。先将每个端及报告区的完整记录相对其它区按固定倍缓冲逐块比较。极端赔率由 [Ding–Song–Sun][dss] 去掉共同实场，再用零场接线，所以报告下四种端号后验概率都至少为常数。给定历史，取 $S=\pm$ 的两个独立后验样本，翻动 $S$ 所在分歧实簇得到两端号的单调耦合。该簇在当前带的平均体积乘 $4p(1-p)$ 即 $a_j$，$p=\Pr(S=+\mid\mathcal H_{j-1})$。用直径 $c_* d$ 的盒覆盖当前带中央厚度 $m$ 的分隔面，完整缓冲均在尚未加场的带内。命中一盒的概率至多为对应体积期望除以 $c d^3g_d$，由有号分歧簇引理；每盒图样变动对 $T$ 预测的影响至多 $C g_R/g_d$。逐块变动便得 (9)。该引理允许过去的任意同场，依赖[分区估计][sector]及其[有号版本][signed]，宽度 $m$ 只要求每个局部缓冲多留 $m$ 格。接线试验的 $\mathbb E c_{N+1}$ 控制原图所求平均总变差，因两端极端对数交叉比由此后验协方差控制，且报告律在两先验下的密度比一致有界。

**相邻带方差。** 记 $L_j$ 为报告总和换回原磁化单位。则
$$
           \mathbb E(L_j-L_{j-1})^2\le C R^2d^4q_d.               \tag{10}
$$
噪声方差 $\lesssim R^2 d R^3 q_R/t$ 满足此界，因 $q_R/q_d\lesssim d/R$。原自旋项按报告区密度比较转回全格零场。相邻带各面取互为法向平移 $d$ 的长方主体，余下为有限根横截面积 $O(d^2)$、长度 $O(R)$ 的棱柱。棱柱每站行和由 $C(d^3q_d+\sum_{s\gtrsim d}d^2 s q_s)\lesssim d^3q_d$ 控制，此处与下文的距离求和均取二幂。主体在距离 $O(d)$ 也有同一行和界。

对远处一组切向距离 $s\gg d$ 的项，法向差 $l$ 满足 $|l|\le d$。展开平移差只需控制
$$
 \sum_{s\le |z|_\infty\le2s}
     |G(|l|,z)-G(|l\pm d|,z)|\le C d s q_s,\qquad z\in\mathbb Z^2 .
$$
置 $a=\min(|l|,|l\pm d|)$、$h=||l|-|l\pm d||$，$h$ 为偶数。令切向绝对值最大的坐标 $z_i$ 取正，面对角站镜的同侧二点序及坐标站镜给
$$
        G(a,z)\ge G(a+h,z)\ge G(a,z+h e_i).
$$
第二个反射的平面为切向坐标减法向坐标等于 $z_i-a$。逐 $z_i$ 望远镜求和，再计另一切向坐标的 $O(s)$ 个取值即得。每站再对 $O(d)$ 个 $l$ 求和给 $C d^2s q_s$，可和到 $C d^3q_d$。乘主体站数 $O(R^2 d)$ 得 (10)。没有先验调用奇格步梯度。

按逐带预测增量 $\Delta_j=E[S\mid\mathcal H_j]-E[S\mid\mathcal H_{j-1}]$，有 $E a_j=E[\Delta_j(L_j-L_{j-1})]$ 于 $j\ge2$。总平方增量至多一，且 $E c_j$ 随揭示非增（两个后验均值对新增单站报告均递增）。故 (9)–(10) 给
$$
                  E c_{N+1}\lesssim \sqrt{N}\,g_R/g_d
                                    \lesssim N^{1/2-\alpha}.
$$

**有限维逼近。** 将格胞上的 $\Phi_R=\sigma_x/g_R$ 限于所选带，其余置零。加入白噪声，逐格指标坐标即上述报告。二点核在 $L^2$ 预紧，由 (5) 和离对角有界性，以及 $|u-v|^{-2\gamma}$ 的可积平方包络。对独立两份全格自旋，任意固定 $t$ 有
$$
                  \sup_{R\gg1} E e^{2t\langle\Phi_R,\Phi'_R\rangle}
                           <\infty .                                \tag{11}
$$
事实上把带区分成边长 $l$ 可比于 $bR$ 的小盒，有限着色使同色小盒有足够大的固定相对间距。先固定颜色数，再选小 $b>0$。在一枚盒 $J$ 上，重叠 $H_J$ 的 $k$ 阶范数由 Wick 及 Cauchy 至多 $C k l^3 q_l/(R^3 q_R)$。具体对 $k=2n$ 展开两副本，把单层 Wick 配对和平方用配对数乘各项平方和上盖，空间求和给 $[(2n-1)!!]^2(\sum_{x,y\in J}G(x-y)^2)^n/(R^3q_R)^{2n}$，其余阶用相邻偶阶。因 $l^3 q_l/(R^3 q_R)\lesssim b^{3-2\gamma}$，取 $b$ 足够小使单盒在 $2t$ 乘颜色数时也有统一指数矩界。同色联合边际相对于独立乘积的密度比至多为固定常数的盒数次幂，逐盒用内外相对混合。跨色用 Hölder 即得 (11)，此处盒数只依赖 $b$。

由[开壳有限观测 (2)–(4)][markov]，对任意递增至恒等的有限秩光滑正交投影 $\Pi$，原报告与只给投影报告的后验逼近误差一致趋零。具体在固定两端图样后，报告律对白噪声的密度在 $L^2$ 中的差方等于两份条件独立信号的
$$
 E\left[e^{t\langle\Phi_R,\Phi'_R\rangle}
                   - e^{t\langle\Pi\Phi_R,\Pi\Phi'_R\rangle}\right].
$$
取绝对值再按有界密度换回全格。投影指数矩也由 (11) 上盖，因为投影后的重叠各阶矩是投影矩张量的平方范数。两个内积之差的二矩是二点核左右乘 $I-\Pi$ 后的 Hilbert–Schmidt 范数平方，按预紧性一致趋零。故有平均总变差断言。此证明只调用开壳内的噪声读数，不要求已有单张平面的线性磁迹 Markov 性。

## 从双副本正锥到统一秩一

取固定大公比 $D_0$，用厚壳 $\Sigma_i=Q_{r_i}\setminus Q_{r_i-m}$，$r_i=D_0^i$。固定壳内边归给内端，其它边按所在区域归组。厚度保证严格内外之间无边。条件于两副本的厚壳记录后，内外独立。以 $T_{ij}$ 表双副本内壳函数投影到外壳，$T_{jk}T_{ij}=T_{ik}$。

对壳上类型 $\xi=\sigma\tau$ 和符号 $s=\sigma$，考虑交换副本、交换后全翻号两种操作下都变号的函数空间 $\mathcal H_i$。记内外配分因子为 $u_i,v_i$，外因子可从有限自由耗尽后由壳边际除以 $u_i$ 得到。正锥分别要求 $u_i h$ 或 $v_i h$ 对固定 $\xi$ 的符号 Fourier 系数非负。因每个域内只剩双倍铁磁键，两个锥为对偶，$T$ 与其伴随分别保锥，见[正锥稿][cone]。用 $P_{ij}=P(r_i,r_j)$，有
$$
       \|T_{ij}\|_{1\to\infty}+\|T_{ij}^*\|_{1\to\infty}
                     \le C P_{ij}\qquad(i<j).
$$
两端先各隔固定倍率平滑，所得上确界由原一阶范数控制。对有界函数，若有一域没有实簇贯通两端，翻动该域碰到内端的簇就消去配对。无根双臂上盖使用[双臂稿](finite-thermal.md)，固定倍率的误差由准乘吸收。

令 $\mathcal I f=(f(\sigma)-f(\tau))/\sqrt2$，对居中偶函数为保持投影的等距嵌入。取内外标准消息 $a_i,b_i$，分别为两枚分开内体窗及两枚分开外体窗的非负自旋和之积，除以 $(r_i^3g_{r_i})^2$ 后作 $\mathcal I$ 并投影到壳。可对立方群平均外窗。由 $S=(\sigma-\tau)/2,V=(\sigma+\tau)/2$ 及 $\sigma_x\sigma_y-\tau_x\tau_y=2(S_xV_y+V_xS_y)$，二者分别在正、反向锥。固定体窗相对宽度及缓冲后，其范数一致有界，且
$$
              \langle T_{ij}a_i,b_j\rangle\asymp P_{ij}
                    \quad(i\le j).
$$
用分离磁对比较逐站求和即可，$P_{ii}=1$。

其余使用[正锥有限检出][cone]、[正消息电流][message]、[长块严格配对][strict]及[抽象收缩][contraction]。以下说明需要的有限程适配和输入顺序。

* 上一节的观测同时用于两个独立副本。对任一精度，单位二阶范数球经一步 $T$ 后都可在此精度内写成两枚范数受控正向锥消息之差。对上确界至多一、一步二阶范数至少 $\eta>0$ 的正消息 $h$，有固定数目、正相对分离的标记满足 $E[h\prod_{a=1}^k Z_a]\ge c_\eta g_{r_i}^k$，其中 $Z_a$ 是该站的 $S$ 或 $V$，两类数目都为奇数。反向亦然。确实先截断、再给开壳有限报告，平均条件总变差使预测在 $L^2$ 逼近。把噪声积分掉后只余有限个体窗的一致有界 Lipschitz 函数，按 Wick 指数矩及序列紧性用有界次数和系数的多项式逼近。剔除同项中落在同一或相邻细胞的标记时，用 $|u-v|^{-2\gamma}$ 的 Wick 乘积包络付误差。保留的每个单项式向两侧投影分别在相应锥内，故正消息检出可落到指定格点。以上各次只要求固定精度。
* 正消息电流的换色和补边逐键使用实际 $K_e$。给定类型后，每枚同域边为 $2K_e$ 单电流，壳上权为 $u_i h$ 的非负 Fourier 系数。由[正消息电流 (2)–(6)][message]，距标记及壳至少 $c r_i$ 的半径 $s$ 小盒被指定分量碰到的总质量至多
  $$
      C g_{r_i}^k(q_{r_i}/q_s)(1+\log(r_i/s)).
  $$
  核心是将盒沿最近邻生成树接线，未碰权只降。接线及删去局部双真空分量引起的远端密度变化只读宽 $m$ 的外隔壳，所用偶比较由 [有限图偶图样][even] 与内外接线给出，删去半径 $u$ 内点时将改键范围放大为 $u+m$。普通双真空分量走到 $u$ 的概率上盖 $C q_u/q_s$，与密度误差 $C q_{r_i}/q_u$ 相乘逐二幂求和即得。各标记仍有分开的固定比例盒，磁预测各给 $C g_{r_i}$，局部删点后用 GKS 恢复盒。近标记处另以异域单臂反向关联给 $C g_{r_i}^k g_{r_i}/g_s$。因此可避开有限条宽 $\delta r_i$ 的异域移动管，远段代价相对上盖 $C\delta^{2\alpha-1}(1+|\log\delta|)$，先固定几何再取小 $\delta$。两端奇标签及标记电流截断到固定倍率内的费用由额外单臂上盖。管宽与缓冲均为严格正相对宽度，取起始尺度大后方向相反的两管之间留多于 $2m$ 格。
* [严格配对 (2)–(5)][strict] 读紧邻端壳的一条带，把能继续接出的实簇各保留一个奇偶标签。近端与远端都用宽 $m$ 的层，跨界只从厚层向外，其余内边不重复计入。可继续接出的分量数有统一紧尾。一个直接论证是在带中部以固定多小盒 $J$ 覆盖，半宽为带宽的小比例。对仅在带内读路径的同域分量，令 $N_J$ 计碰 $J$ 且走出其同心大倍盒的分量数。给每个这样的分量在 $J$ 的各站赋权 $1/|C\cap J|$。对每个站先揭其带内分量，若它被计入，条件下有另一枚计入分量的概率至多 $1/2$，由[删簇单臂上盖][sector]，取大倍盒仍严格在带中。故 $E[N_J\mathbf1_{\{N_J\ge2\}}]\le E N_J/2$，从而 $E N_J\le2$。此论证也适用于接合时限制路径后需拆开的外接线数量，见[受限接合][join]。取紧尾截断 $N_0$，标签系数除以公平符号下的原配分常项，因 $|u_i h|\le u_i$ 得到 $[0,1]$ 权。逐标记用单臂上盖撤去 $g_{r_i}^k$，留下一份加权概率有正下界的有限标签配对及命中事件。
* 分开的两端事件由相对混合同时保留。把未配标签沿各自管引到中间的两枚分开接合盒。局部重抽时只拆本域不在允许区内的外接线，丢掉尾后条件律双向代价是固定的二次幂常数；其它同域事件在拆线律下仍递增，另一域的路径及两端的权都只读这次重抽外部。用[局部接合][join]和[受限移动][domain]的点命中比较，乘回权并用 Jensen，固定次移动和接合仍保留统一正下界。小尺度补路只强开统一正强度的最近邻路径，保留本来已开且需保留的同域边，不能要求弱远邻边全部打开。每域余下的标签数在每端都奇，接通后两端标签逐簇总数为偶。在两端配分中额外识别至多 $2N_0$ 个公平符号，放大至多 $2^{2N_0}$。由非负 Fourier 系数恢复配对后即有[长块严格配对 (1)][strict]的统一正下界。

这给出了[抽象收缩 (1)][contraction]所需的全部输入。该步是 Hilbert 锥对偶与固定长度块的迭代，不含格点几何。于是有 $c_*>0$、$i_0$ 使 $i_0\le i<j\le N$，
$$
 \left\|T_{ij}x-\ell_i^N(x)T_{ij}a_i\right\|_2
       \le C P_{ij} e^{-c_*(j-i)}\|x\|_2,\qquad
 \ell_i^N(x)=
      \frac{\langle T_{iN}x,b_N\rangle}{\langle T_{iN}a_i,b_N\rangle}.
                                                                    \tag{12}
$$


## 热泛函的构造

固定中心 $o=0$，取 $f$ 偶，令 $i\ge i_0$ 是 $r_i\ge K r$ 的首个尺度，$K$ 为充分大的固定数。记 $B_N$ 为 $b_N$ 所用的单副本外窗积，$x_i=E[\mathcal I f\mid\Sigma_i]$、$w_i=E[\mathcal I\varepsilon_0\mid\Sigma_i]$。这里对两份记录条件化。先有
$$
 \|x_i\|_\infty\le C E|f|,\qquad \|w_i\|_\infty\le C P(1,r_i),
 \qquad \operatorname{Cov}(\varepsilon_0,B_N)\asymp P(1,r_N).
$$
前两式由相对混合及[偶图样上盖](finite-thermal.md)，最后一式对组成外窗的各对外点用分离目标比较再求和。取
$$
 L_N(f)=\frac{\operatorname{Cov}(f,B_N)}
                {\operatorname{Cov}(\varepsilon_0,B_N)}
       =\frac{\ell_i^N(x_i)}{\ell_i^N(w_i)} .
$$
由于 $\ell_i^N(w_i)\asymp P(1,r_i)$，有 $|L_N(f)|\le C E|f|/P(1,r)$。对 $x_i-L_N(f)w_i$ 用 (12)，当 $i<j\le N$ 时，
$$
 \|T_{ij}(x_i-L_N(f)w_i)\|_2
             \le C P_{ij} e^{-c_*(j-i)}E|f| .
$$
与 $b_j$ 配对给
$$
 |L_j(f)-L_N(f)|\le C e^{-c_*(j-i)}E|f|/P(1,r_i).
$$
故极限 $\mathcal L^{(0)}(f)$ 存在。取 $j$ 为 $r_j\le R/K$ 的最后一壳，与外部 $\mathcal I h$ 投影到该壳的预测配对，其二阶范数至多 $C E|h|$。厚壳条件独立将配对还原成 (2)。若 $h$ 或 $f$ 只有一项为偶，另一项取偶部即可。固定初始半径或倍率留下的有界区间，由偶比较及准乘调常数。

每个中心 $o$ 同样构造 $\mathcal L^{(o)}$。外窗取立方群平均，所有过 $o$ 的最近邻边积在 $\mathcal L^{(o)}$ 下都为一。对相邻中心 $o,o'$，把共同边积作为 $f$、以 $o'$ 为中心的外窗 $B_N'$ 作为 $h$，(2) 给
$$
 \operatorname{Cov}(\varepsilon_o,B_N')/
 \operatorname{Cov}(\varepsilon_{o'},B_N')\longrightarrow1 .
$$
这里误差除以 $P(1,r_N)$ 后仍趋零，因 $E|B_N'|$ 一致有界。再对任意固定局部 $f$ 使用同一外窗即得 $\mathcal L^{(o)}=\mathcal L^{(o')}$，故得到共同的平移和立方群不变泛函。用任意外部事件指标除以其概率得 (3)。若 $0<|d|_\infty\le m$，分离目标比较给 $\operatorname{Cov}(\sigma_0\sigma_d,B_N)\asymp P(1,r_N)$，常数可在有限个 $d$ 上统一，故相应 $\mathcal L$ 值有共同正常数上下界。

## 热双臂下幂

设内端有两枚奇函数 $f_1,f_2$、外端两枚奇函数 $h_1,h_2$，支撑满足 (2) 的几何分离条件。令
$$
 Y_f=\frac{f_1(\sigma)f_2(\tau)-f_2(\sigma)f_1(\tau)}{\sqrt2},
 \qquad
 Y_h=\frac{h_1(\sigma)h_2(\tau)-h_2(\sigma)h_1(\tau)}{\sqrt2}.
$$
它们在交换副本及交换后全翻号时均变号，且单独翻转一份副本时也变号。后者保证与标准外窗 $b_N$ 正交。先各隔固定缓冲投影到两壳以控制二阶范数，再用 (12) 及 $E[Y_fY_h]=\det E[f_i h_j]$，得
$$
            |\det E[f_i h_j]|
                 \le C P(r,R)(r/R)^{\omega_0}
                                \prod_{i=1}^2 E|f_i|E|h_i| .         \tag{13}
$$
这里 $\omega_0>0$ 可减小，见[二阶外幂][wedge]。以下不用轴向二点凸性。

固定 $K$ 充分大使所有 $s\ge KR$ 都有 $q_s\le q_R/2$。从整数 $R$ 起以步长 $2r$ 走到首个不小于 $KR$ 的点，由望远镜求和，某一步的中点 $s\asymp R$ 满足
$$
                     q_{s-r}-q_{s+r}\ge c(r/R)q_R .
$$
取内点 $0,re_1$ 及外点 $se_1,-se_1$。把前两点的自旋分别投影到同一半径 $2r+2m$ 的厚壳，把后两点投影到半径 $\lfloor R/2\rfloor$ 的厚壳。各跨区配对不变，前两投影范数至多 $C g_r$，后两投影范数至多 $C g_R$，因为各点都可先用相应半径固定正比例的正边界臂上盖。用 (13)，
$$
         c(r/R)q_R^2
              \le q_s(q_{s-r}-q_{s+r})
              \le C P(r,R)(r/R)^{\omega_0}q_r q_R.
$$
先取足够大倍率，再由固定倍径比较补齐所有尺度。联合 (8) 和 (2)，缩小共同指数 $\omega>0$，得到 (1)–(3)。

## 对核的连续性

以 $R$ 为大整数，$H_R=\sigma_{Re_1}\sigma_{-Re_1}$。对任一固定局部偶函数 $f$，由 (2) 有
$$
 \mathcal L(f)=
    \frac{\operatorname{Cov}(f,H_R)}
         {\operatorname{Cov}(\varepsilon_0,H_R)}
             +O_f(R^{-\omega}).
                                                                    \tag{14}
$$
为在误差中保留必要的 $q_R$，先把两枚外自旋各自投影到半径 $R/8$ 的不交厚壳，两投影的积由 $C q_R$ 一致上盖，且与 $f$ 或 $\varepsilon_0$ 的配对保持。分母由双臂比较至少为 $c q_R P(1,R)\gtrsim R^{-1+\omega-4\gamma}$。由[整盒比较 (1)](finite.md)，令 $\delta$ 为两临界有效耦合的最大逐边差，两个比值的分子和分母各自改变至多 $C_f\delta^\zeta R^{3\zeta}$。两核下比值都一致有界，故
$$
 |\mathcal L_{J}(f)-\mathcal L_{J'}(f)|
 \le C_f\left(R^{-\omega}+\delta^\zeta R^{3\zeta+1-\omega+4\gamma}\right)
 \le C'_f\delta^\kappa,\qquad
       \kappa=\frac{\zeta\omega}{3\zeta+1+4\gamma}>0
$$
最后一步取 $R\asymp\delta^{-\zeta/(3\zeta+1+4\gamma)}$ 适用于小正 $\delta$。这证明一致 Hölder 连续性。若不引用定量整盒比较，临界有效耦合连续且 Gibbs 态唯一也足够使 (14) 的固定 $R$ 比值连续，统一逼近即给定性结论。

(2) 中的严格幂仅为相对于热首项的额外增益。该估计自身没有使消去热首项后的体积和可和，也没有给出两个不同固定核的磁化场同律。

## 热系数的条件负定性

定义 $d(z)=\mathcal L(\sigma_0\sigma_z)$，$p(r)=P(1,r)$。则 $d(0)=0$，$d(e_1)=1$，而且有
$$
 d(z)\asymp q_r/p(r),\quad r=|z|_\infty\ge1,\qquad
 \boxed{\quad\sum_{i,j}v_i v_j d(i-j)\le0\quad
             \text{若 }v\text{ 有限支撑且 }\sum_i v_i=0.\quad}    \tag{15}
$$
第一式的常数对 $z$ 一致。确实，先固定 $z$，以半径 $R\gg r$ 的两枚分离外点作测试。由[双臂比较](finite-thermal.md)，内对的协方差与 $q_Rq_r P(r,R)$ 可比，最近邻内对相应量与 $q_R p(R)$ 可比。由 (14) 及准乘，令 $R\to\infty$ 即得。

取两个固定非负光滑窗 $a,b$，归一化为积分一，支撑在离原点正距且互相分开的两小盒中。令 $U_R=R^{-3}\sum_x a(x/R)\sigma_x$，$V_R$ 对 $b$ 同样定义，$Y=\sum v_i\sigma_i$。[Ding–Song–Sun 推论 1.3][dss] 给出任意实外场下 $\operatorname{Cov}(U_R,V_R)$ 在零场取最大值。沿 $s v$ 求二阶导数并在零处展开，得
$$
        \operatorname{Cov}(Y^2,U_R V_R)
                            \le 2 E[Y U_R] E[Y V_R] .
$$
这在有限图求导后取自由耗尽即可。因 $\sum v_i=0$，把每一位移转移到光滑窗上，右端绝对值为 $O_v(q_R^2/R^2)$。左端除以 $\operatorname{Cov}(\varepsilon_0,U_R V_R)\asymp p(R)q_R$ 后趋于 $\mathcal L(Y^2)$，此处用 (2) 及 $E|U_R V_R|\lesssim q_R$。由 (1)，右端除以后趋零，故 (15) 成立。

**谱表示。** 存在频率环面上的立方对称概率 $\rho$，在原点无原子，使
$$
 d(z)=3\int_{\mathbb T^3}
         \frac{1-\cos(k\cdot z)}{\Lambda(k)}\,d\rho(k),
 \qquad \Lambda(k)=\sum_{j=1}^3(1-\cos k_j).
                                                                    \tag{16}
$$
证明取零和实系数列上的半内积 $[u,v]=-\frac12\sum_{x,y}u_x v_y d(x-y)$，除以零空间并完备化。平移诱导正交算子 $T_x$，$b(x)=[\delta_x-\delta_0]$ 满足
$$
 \|b(x)\|^2=d(x),\qquad b(x+y)=b(x)+T_x b(y).
$$
复化后取三个坐标平移的共同谱分解 $E(dk)$。由 $d(n e_i)\lesssim n^{1-\omega}$，各 $b(e_i)$ 在零频率的投影为零。对任意 $x$，有 $(T_{e_j}-I)b(x)=(T_x-I)b(e_j)$，故
$$
 \Lambda(k)\,d\langle E b(x),b(x)\rangle
       =(1-\cos(k\cdot x))\sum_j d\langle E b(e_j),b(e_j)\rangle .
$$
取右侧测度和的三分之一作 $\rho$ 即得 (16)，亦可在立方群下平均。

该测度在靠近零频率的固定倍率环带上有定量双边界。存在固定 $0<b<1<B$，对充分大 $r$，
$$
 \rho(\{b/r\le |k|_2\le B/r\})
           \asymp \rho(\{|k|_2\le B/r\})\asymp d(r e_1)/r^2 .       \tag{17}
$$
令 $D(r)=d(\lfloor r\rfloor e_1)$。由 (1)、(15) 及准乘，
$$
       c (s/r)^\omega\le D(s)/D(r)\le C (s/r)^{1-\omega}
                                                 \qquad(s\ge r\ge1).
$$
(16) 对三条坐标轴求和，在 $|k|_2\le1/r$ 上给 $c r^2$ 的被积下界，从而 $\rho(|k|_2\le1/r)\le C D(r)/r^2$。频率低于 $b/r$ 的贡献至多为 $C b^2 D(r/b)\lesssim b^{1+\omega}D(r)$。对高于 $B/r$ 的频率，按半径 $s/r$ 的二幂环带用被积上盖 $C r^2/s^2$ 及刚才的测度界，每档至多付 $C D(r/s)$，到常数频率为止。剩余频率只付常数。故总高频贡献为 $O(B^{-\omega}D(r)+1)$。固定足够小的 $b$ 与足够大的 $B$，留下至少一半，得到 (17)。

**斜率的约束。** 在上述 Hilbert 空间，
$$
 4-d(2e_1)=\|b(2e_1)-2b(e_1)\|^2,\qquad
 4-2d(e_1+e_2)=\|b(e_1+e_2)-b(e_1)-b(e_2)\|^2.
$$
首式若为零，$T_{e_1}b(e_1)=b(e_1)$，故 $d(ne_1)=n^2$，与 (1) 矛盾。由紧性与连续性，存在统一 $\delta_*>0$ 使
$$
        0<d(2e_1)+2d(e_1+e_2)\le8-\delta_* .
$$
对核路径 $J_t=A_1+t B$，若临界切向满足
$\sum_z (\beta_c(J_t)J_t(z))' d_t(z)=0$ 几乎处处，则令 $b_t=d_t(2e_1)+2d_t(e_1+e_2)$，有
$$
 \frac{d}{dt}\log\beta_c(J_t)=-\frac{b_t}{1+t b_t},\qquad
 \frac{d}{dt}\log[(1+8t)\beta_c(J_t)]
               =\frac{8-b_t}{(1+8t)(1+t b_t)}>0 .                  \tag{18}
$$
因为临界逆温 Lipschitz 且 $b_t$ 连续，这些等式随即在整段成立，端点取单侧导数。特别地，带有真正距离二作用时 (F4) 严格。一般地，若实对称有限程权 $W$ 的 $D_W$ 非负，则 $\sum_z W(z)d(z)=3\int D_W/\Lambda\,d\rho\ge0$。若 $D_W$ 在穿孔原点邻域严格正，(17) 使之严格正。这排除了用严格单向的傅里叶序实现消热切向。

## 热谱的角分布与严格负定性

这里再用[原格镜像差上盖 (3)](trace.md)。只需点对高度为一，即差分步长为二的情形。该证明在整数坐标镜面单独进行，折叠后的法向高度均为整数，切向比较只调用面对角站镜。因此本节不需额外假设半整数镜面的差耦合非负。

设 $\widetilde\rho=(\Lambda(2k)/\Lambda(k))\rho$。对 $\mathcal J_{m,c,C}$ 一致地有
$$
 |\widehat{\widetilde\rho}(z)|\lesssim D(r)/r^2,\qquad
 r=1\vee|z|_\infty .                                               \tag{20}
$$
事实上 $\mathcal L$ 保持任意有限区域内的 Gibbs 条件平均，因为构造它的外窗终于在该区域之外。两枚支撑分开的自旋二格差分，各自投到半径 $r/10$ 的盒外，乘积在 $\mathcal L$ 下的值不变。两项预测上盖各为 $C g_r/r$，由 (2) 的泛函界，乘积的 $\mathcal L$ 值至多 $C q_r/(r^2p(r))$。小半径直接调常数。由平移不变性和 (16)，
$$
 \sum_{j=1}^3\big(d(z+2e_j)+d(z-2e_j)-2d(z)\big)
                           =6\,\widehat{\widetilde\rho}(z)
$$
而左边是上述三项同向差分乘积的 $\mathcal L$ 值之负和，得 (20)。若还具有半整数镜面条件，则可直接用一格差分，(20) 对 $\rho$ 也成立。

取光滑紧支非负函数 $\varphi$，在 (17) 给出的 $b\le |\xi|\le B$ 上等于一，支撑在 $b/2\le|\xi|\le 2B$。充分大 $s$ 时，令 $\nu_s$ 为
$$
         \frac{s^2}{D(s)}\varphi(sk)\,d\widetilde\rho(k)
$$
经 $k\mapsto sk$ 推前到 $\mathbb R^3$ 的测度。取频率环面在原点附近的标准坐标。则
$$
 \nu_s(\mathbb R^3)\asymp1,\qquad
 |\widehat\nu_s(\xi)|\le C(1+|\xi|)^{-1-\omega},\qquad
 \sup_s\iint \frac{d\nu_s(u)\,d\nu_s(v)}{|u-v|^\eta}<\infty
                   \quad(0<\eta<\min(3,2+2\omega)).                \tag{21}
$$
总质量使用 (17) 及原点附近 $\Lambda(2k)/\Lambda(k)\asymp1$。第二式将 $\varphi(sk)e^{i s\xi\cdot k}$ 作周期 Fourier 展开，取绝对值后由 (20) 得
$$
 |\widehat\nu_s(\xi)|\lesssim_N
 s^{-3}\sum_{z\in\mathbb Z^3}(1+|\xi-z/s|)^{-N}
 \begin{cases}
 ((1+|z|)/s)^{-2+\omega},& |z|\le s,\\
 (|z|/s)^{-1-\omega},& |z|> s .
 \end{cases}
$$
取 $N\ge8$，第一部分的权在单位球内可积，第二部分按 $|z/s-\xi|\le|\xi|/2$ 与其余项分组即得所需衰减。最后一式由 Riesz 能量的 Fourier 表示得，常数倍的积分是
$\int_{\mathbb R^3}|\widehat\nu_s(\xi)|^2|\xi|^{\eta-3}\,d\xi$。也可把 $|u-v|^{-\eta}$ 写成 $e^{-t|u-v|^2}$ 对 $t^{\eta/2-1}\,dt$ 的积分，再用高斯函数的 Fourier 展开直接证明。

特别地，每个 $\nu_s$ 和它们的任意弱极限都不荷任何非零实解析函数的零集，这里函数定义在整个 $\mathbb R^3$ 上。确实取 $2<\eta<\min(3,2+2\omega)$，能量上界在弱极限下保留。势函数有限处按势不超过整数分层，每层上以该点为心的半径 $h$ 球质量至多为该整数乘 $h^\eta$。故测度不荷光滑曲面。解析函数的任一零点属于某个偏导数的正则零集，只须取该点首个非零阶的前一阶导数。可数覆盖完成证明。

**对全部有限程乘子的严格性。** 因此固定跨度 $m_0$，对称实权 $W(0)=0$ 在该跨度内且 $D_W\ge0$ 时有
$$
            c_{m_0}\|W\|_\infty\le
                  \sum_z W(z)d(z)\le C_{m_0}\|W\|_\infty .          \tag{22}
$$
确实非零 $W$ 对应非零三角多项式 $D_W$。在任一充分大固定 $s$ 上用 $\nu_s$，$D_W(u/s)$ 几乎处处正。故 (16) 给严格正性，紧性及 (14) 给统一下界。特别地，若实对称非零有限程切向 $W$ 消去热投影，则 $D_W$ 必同时取严格正、负值。固定跨度且 $\|W\|_\infty=1$ 时，两侧极值的绝对值皆有统一正下界。

**分开磁点的下界。** 取互异的 $z_1,\ldots,z_N\in\mathbb Z^3$，最小欧氏间距至少为 $r\ge1$。对任意实系数 $\sum v_j=0$ 有
$$
 -\mathcal L\left(\left(\sum_j v_j\sigma_{z_j}\right)^2\right)
            \ge c_N D(r)\sum_j v_j^2.                             \tag{23}
$$
没有最大间距的限制。由 (16) 左边为
$3\int|\sum_j v_j e^{ik\cdot z_j}|^2\,d\rho(k)/\Lambda(k)$。
取 $s=\max(r,s_0)$，$s_0$ 为 (21) 的固定起始尺度，故该积分至少为固定常数乘
$$
                 D(r)\int\left|\sum_j v_j e^{iu\cdot z_j/s}\right|^2
                            d\nu_s(u).
$$
若后一个积分在 $\sum v_j^2=1$ 的某列上趋零，可取子列使测度与系数各自收敛，每对 $z_i/s,z_j/s$ 的差或收敛、或长度趋于无穷。有限距离的指标各成一组，由 (21) 不同组的交叉项趋零。同组内减去共同平移后得到互异的极限频率。至少一组对应非零系数，指数和的模平方是非零实解析函数，按上面的零集结论其极限积分严格正，矛盾。

对共线的 $z_j$，若 $r$ 充分大，(23) 的常数可取与 $N$ 无关。取 $s=r/K$，$K$ 为充分大的固定常数。按直线次序排列，(21) 给积分矩阵每行的非对角项绝对和至多
$2C\sum_{j\ge1}(1+K j)^{-1-\omega}$，可小于对角下界的一半。用 $D(r/K)\asymp_K D(r)$ 即得结论。

## 同一域三枚不同分量的穿越

本节在 (1)–(3) 所用的局部格点假设下证明另一条几何界。仍看双副本的无号实边图。取任一域 $D$，在 $Q_R\setminus Q_{r-1}$ 诱导的实边图中，记 $N(r,R)$ 为同时碰到内外两个厚 $m$ 边圈的不同 $D$ 分量数，$p_j(r,R)=\Pr(N(r,R)\ge j)$。在该环带之外有连接时也只计带内连通。则
$$
 \boxed{\quad p_3(r,R)\lesssim(r/R)^3,\qquad
      p_j(r,R)\lesssim_j(r/R)^3(g_R/g_r)^{j-3}\quad(j\ge4).\quad}    \tag{24}
$$
同一论证对单份普通临界 FK 图成立。以下写双副本的证明。这里的三枚分量必须属于同一域。该估计不声称一域三枚、另一域一枚时两种代价可以相乘。

### 三端接合

在完整 $Q_{L s}(o)$ 外给定全部无号记录，$L$ 是充分大的固定常数，$s$ 充分大。取三个外侧 $D$ 端 $a,b,c$。以 $K_i$ 为相应的全图 $D$ 簇，概率均条件于这些外部记录。则
$$
 \Pr(K_i\cap Q_s(o)\ne\varnothing\text{ 对所有 }i=a,b,c)
       \le C\Pr(a,b,c\text{ 同一 }D\text{ 簇}).                     \tag{25}
$$
两端版本用[局部接合 (1)][join]，有限程适配见[双臂稿](finite-thermal.md)。必要时在任意有限自由宿主上给外端实际接线，以下比较一致。

先揭出接到外部 $E$ 端的所有 $E$ 簇之并 $V$。左侧事件对 $D$ 递增，$V$ 碰 $Q_{L_1s}$ 的事件对 $D$ 递减。先定充分大的 $L_1$，再取 $L$ 更大，由反向关联与[双臂稿 (6)](finite-thermal.md) 可在左边只保留 $V$ 不碰 $Q_{L_1s}$ 的部分，花费至多二倍。

固定这样的 $V$ 并删去它，令第二层自旋改成 $-\tau$，于是 $D$ 表示两层同号。剩下的是一张零场铁磁双层图。每条穿删边给余端一枚竖向正键，因为余端在 $E$ 时权为 $e^{-2K_e}$，在 $D$ 时为一。外部 $D$ 端的两层合成一个站，同簇外端按给定接线认同。两份 $Q_{L_1s-m}$ 内都没有竖边。以下概率先条件于 $V$，$\mathsf G$ 记这张双层图的二点。对端 $i$ 和任意内点第一层 $u$，
$$
 \mathsf G(i,u)=\Pr(i\leftrightarrow_D u),\qquad
                 l_i=\mathsf G(i,o)/g_s.
$$
这是因为异号域的簇色仍公平。任两外端已认同时 (25) 用两端接合即可，以下取三端不同。

**在小盒外保留分离的代价。** 对 $w$ 在固定小倍 $s$ 与固定大倍 $s$ 之间，记 $E_w$ 为三端在删掉两层 $Q_w$ 后的 $D$ 图中分居不同分量，且各分量碰到 $Q_{2w}$。有
$$
                    \Pr(E_w)\le C\prod_{i=a,b,c}
                                   \frac{\mathsf G(i,o)}{g_w}.      \tag{26}
$$
只要 $2w$ 留有完整大倍缓冲，$C$ 不依赖于 $w/s$。逐个揭出删掉 $Q_w$ 后的端簇。若下一端已在已揭簇中，则分离失败。否则下一端沿剩余区域到 $Q_{2w}$ 的概率，至多是在原双层图中把 $Q_{2w}$ 的两层都钉正后的该端磁化。用[单端去接线 (5)](finite-thermal.md) 及 GHS 将两层钉正的代价分开，即得 (26)。

为核实刚才的条件上界，只给出已揭簇的站集及其内部实边，不给出其颜色；到尚未揭出的盒外余点的边已知闭合。先将 $Q_w$ 全部设为 $D$ 且接为一端，这对下一端的 $D$ 命中事件给上界。确实，既给信息仅固定了部分类型、开闭边。闭边在两端同域时权 $e^{-2K_e}$，其中一端已定为 $D$，对余端只是单站权。给定类型后用 FK 单调性，类型之间仍有正关联。接线可由新增强正键和竖向正键实现，或直接将该域的簇符号认同。此时已揭各簇只可能通过该端有未揭边通向余图，求和其颜色只给与端号无关的常数。将余图中 $Q_{2w}$ 的其余未揭站也改成 $D$ 并并入该端。所有要求命中的剩余站都被并入，故只需求到该端的连接率。

对于删去的 $D$ 簇，穿删边的单站权为 $e^{-2K_e}$ 于 $D$、一于 $E$。若此处两层符号为 $\xi,\xi'$，则该权恰为
$$
        \tfrac12 e^{-2K_e}
           \left(e^{u(\xi-\xi')}+e^{-u(\xi-\xi')}\right),
                         \qquad \cosh(2u)=e^{2K_e}.
$$
因此可按配分函数权重混合两层相反的实场。每个场下，互换两层再翻号保持模型，故已认同两层的两端磁化为零。场只读异号域，两端协方差就是同号域的连接率。由 [Ding–Song–Sun 推论 1.3][dss] 去掉这些场，再以 GKS 补回删站、竖边和所有原始边，并把 $Q_{2w}$ 的全部站并入，即得所用上界。这个论证保留了其余外端与 $V$ 形成的竖边，无须把一个外端的磁化换成所有外端接线后的量。

**强制接合的四点比较。** 取 $z$ 为 $o$ 的第一层站，$C_3$ 表三端连通，$C_4$ 表三端还与 $z$ 连通。在双层图中
$$
       \Pr(C_4)\ge -\tfrac12\kappa_4(a,b,c,z)
                               \ge c\,g_s\,l_a l_b l_c .           \tag{27}
$$
首式将四自旋期望按 $D$ 簇的公平符号展开。只有 $z$ 在 $D$ 时有贡献，四点矩为三种成对连通概率之和减两倍全连通概率。每种成对连通由正关联下盖到两项二点之积。次式用 [Huang 命题 2.2 式 (2.13)][huang]，权取第一层中 $s\le |u-o|_\infty\le2s$ 上的均匀概率。具体地，写 $L_*=l_al_bl_c$。每个标记 $u$ 到前三端的二点各与 $g_s l_i$ 可比，到 $z$ 的二点与 $g_s^2$ 可比，前者用完整缓冲 Harnack，后者用自由内盒和全正厚外圈夹逼。于是该式左侧的平方至少为 $c L_*^2g_s^{10}$。右侧除去 $-\kappa_4/2$ 的量至多为
$$
           C L_*g_s^5\ s^{-6}\sum_{u,v}\mathsf G(u,v)^2
                            \le C' L_*g_s^9
$$
因为 $4\gamma<3$。若某个 $l_i=0$，(27) 本就成立。三个 $l_i$ 非零时约去公共因子即得所需下界。

取 $w=\lfloor\delta s\rfloor$，$\delta>0$ 足够小且固定。在 $C_4$ 中，若三端在 $Q_w$ 外仍分离，则 (26) 适用，另有 $z$ 向外的臂。前一试验可只读 $Q_w$ 外的记录，后一臂由条件上盖至多 $C g_w$，故这部分至多
$$
               C g_w (g_s/g_w)^3 L_*
                     \le C \delta^{2\alpha}g_s L_* .
$$
若已有一对在 $Q_w$ 外相连，则三端还都要碰 $Q_{w/B}$，$B$ 取两端接合所需的充分大常数。三端的首次命中和外部已连接可在 $Q_{w/(2B)}$ 外判定，再乘 $z$ 向外的条件臂上盖 $C_B g_w$。在给定 $Q_w$ 外记录下，已连的一对看成单端，对它与第三端用两端接合，得这一部分至多 $C_B g_w\Pr(C_3)$。用 (27)，取 $\delta$ 小到吸收分离部分，便有
$$
                           L_*\le C\Pr(C_3).
$$
若三端都碰 $Q_s$ 且在 $Q_{B s}$ 外分离，直接用 (26) 及此式。若已有一对在 $Q_{B s}$ 外相连，给定该盒外记录后直接用两端接合。这里 $L_1$ 已取大到容纳所有这些盒的缓冲。平均 $V$ 便得 (25)。

### 分割集计数

首先，由逐簇揭示和删簇单臂界，对 $j\ge1$、$R/r$ 足够大有
$$
 E\left[\binom{N(r,R)}j\mathbf1_{\{N(r,R)>j\}}\right]
         \le C(g_R/g_r) E\binom{N(r,R)}j .                         \tag{28}
$$
对每组 $j$ 枚实际穿越分量求和。每枚可用其最小站唯一标记。给定这组分量在诱导环带内的全部站集与实边，另一枚还须在余图穿过 $2r$ 至 $R/2$ 的环带。此处可先给出环带之外的实际自旋，再按[删簇上盖][signed]将穿删边权写为两份原副本的共同实场混合，应用[双臂稿 (6)](finite-thermal.md) 的条件上盖。若给出外部自旋，已揭分量在外圈的接触只改变它们自身的颜色权，无须揭出余图颜色。该计算与删去一簇相同。取倍率充分大使系数小于一半，则 $E\binom Nj\le2p_j$，特别地 $p_{j+1}\le C(g_R/g_r)p_j$。所以只需证 (24) 的三分量部分。

固定充分大 $A$ 满足 (25) 的倍率，取另一个大数 $H$。设 $R\gg H A s$，$s$ 足够大。在全格取共同工作盒 $Q_R$，在半径 $R/M$ 至 $R/2$ 的固定外环带取所有穿越 $D$ 分量作终端，$M$ 是使 (28) 可用的固定大数。各分量取其最小站为代表。由 (28) 三元终端组总数的期望有统一上盖。取 $\asymp_M(R/(HA s))^3$ 个中心 $x$ 在 $Q_{R/(4M)}$ 内，使 $U_x=Q_{HA s}(x)$ 互不相交且都在终端环带内侧。记 $I_x=Q_{A s}(x)$，$W_x=U_x\setminus I_x$。

从以 $x$ 为心、半径 $s$ 至 $2R$ 的三分量事件出发。每条路径截到公共外环带的第一次穿越，可选到三个终端，在 $Q_R\setminus I_x$ 内仍互不连通。$W_x$ 内至少有三枚不同的穿越分量。若达到四枚，另还需要半径 $2HA s$ 至 $2R$ 的三分量事件，由相对密度上盖，此坏情形的概率至多
$$
                 C p_4(As+1,HA s)\ p_3(2HA s,2R).                 \tag{29}
$$
这里 $H$ 充分大，常数与 $H$ 无关。必要时在两圈分别内缩有界格数以读厚 $m$ 边圈。分离记录的比较只用有限两副本自旋表再独立取边。

其余情形 $W_x$ 内恰有三枚穿越分量，各自属于不同终端的外部连通分量。固定 $I_x$ 外全部无号记录。它们给内区的 $D$ 接线可能绕过 $U_x$。将这些接线改为只按 $W_x$ 内实连通认同，保留 $E$ 的外部接线。被拆分的认同只涉及刚才三枚分量，因为每个碰 $I_x$ 且能绕出 $U_x$ 的外部 $D$ 分量必在 $W_x$ 中穿越。新旧条件律的双向密度比至多为固定常数，由簇色数相差至多三次因子二即得。改后每枚 $D$ 连接都能在 $U_x$ 中真实读出。原事件要求这三枚穿越分量均沿 $U_x$ 实路命中 $Q_{2s}(x)$，可取各路径从 $U_x$ 外最后进入至首次内达的路段。故由 (25)，原事件的条件概率至多为这三枚穿越分量在 $U_x$ 内已经连成一簇的条件概率的固定倍，再换回原外接线。此处 $A$ 预留了内目标半径的因子二。

在后一事件中，令 $C_x$ 为该簇在 $U_x$ 内的连通分量。它在 $Q_R$ 中连接三个终端，且删去 $C_x$ 后三个终端两两分离。事实上它们在 $Q_R\setminus I_x$ 已分离，任何从这些终端进入 $I_x$ 的路都须经过三枚穿越分量之一。对相同的终端组，至多一个中心能有这样的事件。否则有两个不交连通集 $C_x,C_y$，各自删去后均使三端分离。在删去 $C_x$ 后，$C_y$ 所在分量至多含一端，交换 $x,y$ 亦然。取第三端不属于这两个分量，则该端既有路到二集之并，又不能首先到达任一集，矛盾。

对中心求和，再用终端三元组的期望上盖，得
$$
 p_3(s,2R)\le C_{A,M}(HA s/R)^3+
          C p_4(As+1,HA s)\ p_3(2HA s,2R).                         \tag{30}
$$
对给定 $E\ge0$，若已知 $p_3(u,v)\le C_E(u/v)^E$，则由 (28)，第二项中 $p_4\lesssim_E H^{-E-\alpha}$。任选 $E'\le3$ 且 $E'<E+\alpha$，先固定足够大 $H$，使第二项系数乘 $(2HA)^{E'}$ 小于一半。迭代 (30) 即得指数 $E'$，最末有界倍率用一，固定小起始尺度可将内圈换成充分大的固定圈。由 $E=0$ 出发有限次后取 $E'=3$，证明 (24)。

对单份 FK，把上述 $D$ 改成普通开簇。三端接合中无需先揭 $V$，另一层、竖边及反对称场全部省去，删除开簇后直接由 GKS 补图。两端接合用同一单端去接线与二访不等式，计数不变。

**只用两端接合的证明。** (24) 也可独立于 (25) 及 Huang 的四点命题得到。预先把 $A$ 取到可用[受限双端接合 (9)](finite-thermal.md)，目标为 $Q_{2s}(x)$，允许域为 $U_x$。给定 $I_x$ 外全部记录，在 $W_x$ 恰三分量时，对原输入条件概率小于 $\lambda$ 的外记录，直接付 $\lambda p_3(As+1,2R)$，因为条件概率非零就要求外部三分量。在其余外记录上，任两枚穿越分量同时命中的条件概率都至少为 $\lambda$，在 (9) 中把外部事件及必要条件都取为所给记录，除以其概率，取误差 $\lambda/2$。各对在 $U_x$ 内连通的条件概率至少为 $c_\lambda>0$。选两对，由条件正关联同时连通的概率至少为 $c_\lambda^2$。从而 (30) 的第一项多乘一个仅依赖 $\lambda$ 的常数，右边另加 $\lambda p_3(As+1,2R)$。先取 $H$ 使原第二项系数乘 $(2HA)^{E'}$ 不超过四分之一，再取 $\lambda(2A)^{E'}\le1/4$。对 $s$ 从大到小归纳，仍得到指数 $E'$。下节采用这一路线。

### 严格超过三

实际上存在 $\zeta>0$，使对每个固定 $j\ge3$，
$$
 \boxed{\qquad
    p_j(r,R)\le C_j(r/R)^{3+\zeta}(g_R/g_r)^{j-3} .
 \qquad}                                                          \tag{31}
$$
以下继续用 (24) 的记号。证明只需 (24) 给出的非严格三次幂、四分量的额外因子和受限双端接合。特别地，两域各有奇数枚穿越分量时，除去各一枚的情形，总概率已受 $C(r/R)^{3+\zeta}$ 控制。

**目标。** 对任意 $\epsilon>0$，存在常数 $D_\epsilon,s_\epsilon,C_\epsilon$，使 $s$ 遍历任意一段满足 $s_\epsilon\le s\le R/D_\epsilon$ 的二幂尺度，若有 $n$ 个尺度，则
$$
                \sum_s (R/s)^3 p_3(s,2R)\le C_\epsilon+\epsilon n .
                                                                    \tag{32}
$$
采用与 (30) 相同的公共工作盒和外部终端。先取固定的 $A$ 足够大，使半径 $2s$ 目标所用的[受限接合 (9)](finite-thermal.md) 的完整大倍缓冲都在 $Q_{As/4}(x)$ 内。再定 $H$ 充分大，以 (24)、(29) 将坏情形的概率上盖到
$C_A H^{-\alpha}(s/R)^3\le(\epsilon/3)(s/R)^3$。以下三个端是 $W_x$ 中恰有的三枚穿越分量所对应的外部终端。若同一个分量通过 $Q_R\setminus I_x$ 连到多个终端，按固定顺序选一个。所需的三个终端在 $Q_R\setminus I_x$ 内必须分离。这些信息仅用 $I_x$ 外的记录。记 $T_1,T_2,T_3$ 为选出的三枚终端代表站，$a_1,a_2,a_3$ 为三枚 $W_x$ 穿越分量的代表站。

**排除同一小盒切断两条不同路径的情形。** 取 $0<\eta<1/100$，用 $O_{A,H}(\eta^{-3})$ 个半径 $2\eta s$ 的小盒 $B$ 覆盖 $U_x$，使得任意直径至多 $\eta s/2$、碰到 $U_x$ 的集合都包含在某一个 $B$ 中。设 $y$ 为小盒中心。若 $|y-x|_\infty\ge A s/2$，在原三分量事件上考察三端到 $Q_{2s}(x)$ 的路径。它们可取在公共工作盒内、$Q_s(x)$ 之外，且三个端的分量在这一穿孔图中互不连通。确实，它们原来在以 $x$ 为心的整个大环带中分离；在外部另选同一外分量的终端也不影响这一点。

若无法选到一对终端各自有这种路径避开 $B$，则至少两端的所有这种路径都经过 $B$。从每条路径的两头分别截到首次进入 $B$ 之前，在以 $y$ 为中心、内半径 $\lfloor2\eta s\rfloor+1$、外半径 $s$ 的环带里便有四枚不同的穿越分量。各自的两段若在该环带相连，就绕开了 $B$；来自不同端的两段相连，则破坏原来的分离。这里小盒与两头都有距离，整个局部环带在 $Q_R\setminus Q_s(x)$ 内，所有端圈均用厚 $m$ 的版本。取 $s_\epsilon$ 足够大容纳 $\eta s\gg m$。

所以可丢掉存在这种四分量的小盒。还需独立于小盒位置的必要条件，即以 $x$ 为心的半径 $4HA s$ 至 $2R$ 的三分量事件。由分离记录相对密度上盖与 (24)，所有小盒的总代价至多为
$$
         C_{A,H}\eta^{-3}\eta^{3+\alpha}(s/R)^3 .
$$
若相对密度比较要求更大倍率，可把 $4HA$ 换成相应固定倍数。选定足够小的 $\eta$ 可将此项降到 $(\epsilon/3)(s/R)^3$。对 $|y-x|_\infty<A s/2$ 的小盒无需此步。

**在固定的外部记录下接合。** 将上述剔除后剩余的原事件记为 $F_x$。给定 $I_x$ 外无号记录，记其条件概率为 $b_x$。有 $b_x>0$ 本身要求 $I_x$ 外从半径 $As+1$ 至 $2R$ 的三分量事件，由 (24) 其概率至多为 $C_A(s/R)^3$。选 $a>0$ 使 $C_A a\le\epsilon/3$，则可把 $F_x$ 限制在 $b_x\ge a$ 的外记录上，再花 $(\epsilon/3)(s/R)^3$。常数 $a$ 不依赖于 $H,\eta$，下文需要时还可减小 $\eta$ 后重新定义 $F_x$。

在每份这样的外记录下，下列各项递增事件的条件概率都有一致正下界，常数可依赖 $\epsilon$ 及已定参数。

* 三枚 $a_i$ 在 $U_x$ 中连成一簇。确实，$F_x$ 蕴涵各 $a_i$ 都沿 $U_x$ 实路命中 $Q_{2s}(x)$。对两对根分别用受限接合，路径范围 $U_x$，再用条件正关联。
* 对每个 $|y-x|_\infty\ge As/2$ 的小盒，至少一对 $T_i$ 在 $Q_R\setminus B$ 中相连。确实，被保留的输入中总有一对沿此允许图各自命中 $Q_{2s}(x)$，故可取某一对的条件概率至少为 $a/3$。再用受限接合。
* 对每个 $|y-x|_\infty<As/2$ 的小盒，也有同样结论。在整个 $Q_R$ 中先用受限接合得到一对 $T_i$ 连通的条件概率至少为 $c_a>0$，这一步未用小盒。该对的任一条路若碰 $B$，则 $B$ 有向外走到半径 $As/4$ 的 $D$ 臂。给定 $I_x$ 外的条件下其概率至多 $C\eta^\alpha$。选 $\eta$ 使此项小于 $c_a/2$ 即可。

这里受限接合只用于从条件概率至少 $a/3$ 推出一个正下界。具体地，在[双臂稿 (9)](finite-thermal.md) 中令外部事件及必要条件都为所给的外记录，除以它的概率，再取加法误差小于 $a/6$。因允许域在接合点附近有完整缓冲，适用于上述三个范围，终端和允许域在给定外部记录后已固定。各项都只要求 $D$ 的开路，因此由条件正关联，全部小盒的要求可同时实现，条件概率至少为一个固定 $b_\epsilon>0$。只需正下界，允许它随 $\epsilon$ 很快减小。

**跨尺度计数。** 称实现上述要求且外记录满足 $b_x\ge a$ 的情形为成功。成功时仍有 (30) 证明中的连通分割集 $C_x\subset U_x$，但现在任何直径至多 $\eta s/2$、碰到 $U_x$ 的集合都不能分开相同的三个终端。这是因为它包含在一个小盒中，而删掉整个小盒仍有一对相连。

固定一个输出和一个三元终端组。同一尺度至多一个中心成功。不同尺度的成功分割集两两相交，否则同样由第三端不能首先到达任一集得矛盾。若两尺度 $s'<s$ 且 $2HA s'\le\eta s/2$，小尺度分割集便是刚才排除的集合。因此每组三个终端总共只能产生 $O_{A,H,\eta}(1)$ 次成功。对三个终端组计数取期望，用 (28) 得
$$
                         \sum_s\sum_x\Pr(\text{成功})\le C_\epsilon .
$$
每个中心均有
$$
         p_3(s,2R)\le b_\epsilon^{-1}\Pr(\text{成功})
                                    +\epsilon(s/R)^3 .
$$
这是先按三种损失保留 $F_x$，再在其允许外记录上应用成功的条件概率下界。逐尺度按中心数平均，利用中心数与 $(R/(HAs))^3$ 可比，即得 (32)。

**从平均到严格幂。** 取足够大的固定 $K$。由相对密度上盖和 (24)，
$$
   p_3(r,2R)\le C p_3(r,\lfloor s/K\rfloor)p_3(s,2R)
                  \le C_K(r/s)^3p_3(s,2R),\qquad s\ge2Kr .
$$
对 (32) 中 $s\ge2Kr$ 的各尺度取平均。先固定 $\epsilon$ 令 $R/r\to\infty$，再令 $\epsilon\downarrow0$，得到 $p_3(r,2R)=o((r/R)^3)$，对所有起始尺度及核一致。再固定大整数 $B$，使
$C p_3(r,Br)\le\frac12(KB)^{-3}$ 对所有 $r$ 成立。反复分到 $Br$ 和 $KBr$ 两端，所得指数至少为 $3+\log 2/\log(KB)$，端点取整及末个有界倍率只改常数。配合 (28) 得 (31)。

## 普通 FK 簇色的一次项

对单份零场 Ising 模型，取 Edwards–Sokal 联合律。先按 FK 实边 $\omega$ 分簇，再给各簇独立公平符号 $\xi_C$。在给定 $\omega$ 的 Walsh 展开中，记 $\Pi_1$ 为只保留单枚簇符号的一次正交投影。令 $\iota$ 为把自旋函数看成联合函数的等距嵌入，
$$
                      B_1=\iota^*\Pi_1\iota .
$$
则 $0\preceq B_1\preceq I$，$B_1\sigma_x=\sigma_x$。若 $F$ 是只读 $Q_r$ 的翻号奇有界函数，$G$ 只读 $Q_R^c$，则
$$
  |\langle F,(I-B_1)G\rangle|
       \le C(r/R)^{3+\zeta}\|F\|_\infty\|G\|_\infty .              \tag{33}
$$
确实，给定实边，在两函数之间能配对的每枚簇都要横跨中间环带。除去一次项后，至少需要三枚互异的全图簇，故在诱导环带中也至少有三枚穿越分量。用条件 Cauchy 不等式和 (31) 即得。有限图与临界全格自由态皆可这样处理。后者由正臂趋零没有无穷簇，外读数可先作有限坐标逼近。

该估计中的压缩先读全图实边。对 $\sigma_i$ 的线性张成空间，$B_1$ 为恒等；对于一般局部奇函数，$B_1 F$ 可依赖很远的自旋。下面的反例说明不能仅凭普通反射正性，就分别给压缩和余项使用反射正谱表示。

### 一个反射型不定的有限图

镜面上有四点 $z,x_1,x_2,x_3$。对每个 $i$，正侧一点 $y_i$ 分别连 $z,x_i$，负侧一点 $y'_i$ 是它的镜像，连同样两点。无其余边，所有键强 $K$ 满足 $e^{-2K}=1/2$。令 $\theta$ 为交换两侧的反射，
$$
 c=\tfrac12\tanh(2K)=\tfrac3{10},\qquad
 F_i=(\sigma_{y_i}-c(\sigma_{x_i}+\sigma_z))\sigma_{x_j}\sigma_{x_k},
 \qquad \{i,j,k\}=\{1,2,3\}.
$$
给定面自旋后两侧独立，且 $F_i$ 的条件均值为零。故 $\langle F_i,\theta F_j\rangle=0$。另一方面
$$
 \boxed{\quad
  \big(\langle F_i,(I-B_1)\theta F_j\rangle\big)_{ij}
    =q^2 d^2\big(I_3+(2p-1)\mathbf1\mathbf1^\mathsf T\big),
 \quad p=9/41,\quad q=1-p,\quad d=-1/20.\quad}                     \tag{34}
$$
两个相反号的特征值因子是 $1$ 与 $6p-2$。一次压缩的反射矩阵是其负，也不定。

为验算，三组双桥只在 $z$ 相交，所以它们的 FK 实边记录独立。每组的两端 $z,x_i$ 通过至少一座桥相通的事件记为 $A_i$，其概率是两条串联等效键并联得到的二点
$$
     p=\tanh(\log\cosh(2K))=9/41 .
$$
若 $A_i$ 不发生，各桥条件独立，$y_i$ 仅接到 $x_i$ 的条件概率与仅接到 $z$ 的条件概率均为 $(1-e^{-2K})/2=1/4$。所以 $F_i$ 括号内与两个端点簇色分别相配的系数，条件均值都为 $d=1/4-c$。孤立的桥中点只出现于一侧，在任何配对中都消失。若 $A_i$ 发生，括号内与唯一端点簇色相配的系数记为 $u$，反侧为 $u'$。则
$$
                p E[u\mid A_i]=-qd,\qquad
                p E[uu'\mid A_i]=-2q d^2 .
$$
前者将括号与 $\sigma_z$ 配对，后者将括号与反侧同一括号配对，未条件化时两者都为零。

在 $\cap_i A_i^c$ 上，三次簇色配对的条件对角项是 $2d^2$，非对角项是 $d^2$。恰有 $A_i$ 发生时，剩下三枚面簇，只有三者之积可作三次配对。第 $i$ 行、列系数为 $u,u'$，其余系数各有条件均值 $d$，来自不同组或同组的两座未接通桥，彼此独立。至少两个 $A_i$ 发生时没有三枚面簇，故无三次配对。于是对角项为
$2q^3d^2+p q^2(E[uu'\mid A_i]+2d^2)=2p q^2d^2$；
非对角项为
$q^3d^2+p q^2(2d E[u\mid A_i]+d^2)=(2p-1)q^2d^2$，
即 (34)。

若只允许严格开侧的读数，可给每个面点在两侧各添一片强度 $b>0$ 的叶边，把正侧函数中的面自旋换为正侧叶自旋除以 $\tanh b$。在两侧配对中，每条出现的叶边都必须开通，因孤立叶簇不可能跨面。叶边独立开通率为 $\tanh b$，故上述各矩阵完全不变。

### 最近邻子图中的实现

不添叶边也可在三维格点的有限最近邻子图上实现严格开侧反例，要求所有保留边有同一强度，但不要求图是完整的立方盒。面取第三坐标为零。令 $z_i=(0,i,0)$，$x_i=(2,i,0)$。保留两条面边把三个 $z_i$ 连成链。在正侧用一条折线从 $z_i$ 直上 $n-1$ 步、沿第一坐标走两步、再直下 $n-1$ 步到 $x_i$，负侧用其镜像，$y_i=(1,i,n-1)$。除这些路径外不保留其它边。所有键强 $K_n$ 满足 $(\tanh K_n)^n=1/3$。

保留各段端点的连通划分时，串联消元在 FK 下也给等效强度 $\operatorname{arctanh}(1/3)=K$。这可逐个消去度二中点，按两边都开与其余记录分组，比较两端外部已通、未通时的两种权得到。因 $K_n\to\infty$，两条面边同时开通的概率趋于一，端点连通表趋于刚才的三组双桥。将 $F_i$ 中的 $\sigma_z$ 先换成 $\sigma_{z_i}$，再把所有面站向正侧沿其柱移一步，所得读数严格在开侧。移位前后的自旋不相同的概率趋零，因为任一保留边开通率至少为 $\tanh K_n$。由压缩的范数至多一，反射矩阵仍趋于 (34) 及其负，故大 $n$ 时都不定。这排除了在所有最近邻反射图上逐图使用该分解的反射正性；它不能直接判定特定临界模型连续极限上的反射型。

## 高次簇色项的核范数

(33) 及[双域簇色分解 (63)–(64)](finite-thermal.md) 都可加强。取内端 $Q_r$ 和外端 $Q_R^c$，令 $\mathcal E$ 表下述两种余项之一。

* 普通 FK 中，两个翻号奇函数之间扣去簇色一次项，余下至少三枚不同簇的配对。
* 双副本中，两个翻号偶函数的协方差扣去每域一枚簇的配对，余下的项在一个域至少使用三枚簇。这里用[双域簇色分解 (63)](finite-thermal.md)，同时给定域标和实边，只对公平簇色作展开。

对内外端函数各取实际自旋边际为参考测度。只要 $R/r$ 大于固定常数，就有
$$
 \boxed{\quad
 |\mathcal E(F,H)|\le C(r/R)^{3+\zeta}\|F\|_1\|H\|_1,\qquad
 \|\mathcal E\|_{\mathfrak S_1(L^2_{\rm 外},L^2_{\rm 内})}
                            \le C(r/R)^{3+\zeta}.
 \quad}                                                           \tag{35}
$$
右式为全部奇异值之和。下证预留固定倍缓冲后既不损失指数，也不需对函数截断。

**贯穿数的阶乘尾。** 取 $L$ 为充分大的固定常数，给定中间环带 $Q_b\setminus Q_{a-1}$ 内所有无号记录，$a=\lceil Lr\rceil$，$b=\lfloor R/L\rfloor$。若为双副本，记录包括分域。记两域的贯穿分量数为 $N_D,N_E$，普通情形只有 $N_D$。令 $n=\max(N_D,N_E)$，$N=N_D+N_E$。在 (28) 中增大 $b/a$ 可令下一枚 $D$ 贯穿的条件概率上盖 $\theta=Cg_b/g_a$ 任意小。条件是已经指定任意若干枚不同的带内完整 $D$ 分量。此时剩余的贯穿数 $N'$ 满足
$$
        E N'\le \theta+\theta E N',
$$
因为 $N'=1$ 的概率至多为 $\theta$，而在 $\{N'\ge2\}$ 对每枚新贯穿逐一记账，再指定该分量后还要有另一枚。于是
$$
 E\binom{N_D}{j+1}\le\frac{\theta}{(j+1)(1-\theta)}
                                      E\binom{N_D}j .
$$
由 (28)、(31)，$E\binom{N_D}3\lesssim(a/b)^{3+\zeta}$。对 $E$ 同样。故对任意固定 $C_0<\infty$，取 $b/a$ 充分大，有
$$
             E[\mathbf1_{\{n\ge3\}} C_0^n n!]
                      \lesssim_{C_0} (r/R)^{3+\zeta}.              \tag{36}
$$

**固定中间记录。** 称每个同时接触两圈的分量为一枚标记。内外尚未给定的边分别只在本侧和中间记录上接线。将每个标记拆为内外两个副本，保留本侧的全部接线。内外图于是独立，标记仍各带原有的域标。由原来实边计数与无号配分，真实的条件律相对于这个独立参考律的密度，是下式对两边参考律归一化的结果
$$
             2^{|\pi\vee\pi'|-|\pi|-|\pi'|}.
$$
这里 $\pi,\pi'$ 分别为两边在标记上诱导的分划，竖线记块数，$\pi\vee\pi'$ 表两划分共同生成的等价关系。确实，各边权及所有未碰标记的簇色数都不变，唯有碰标记的两边分量重新合并。中间不贯穿的分量至多接触一侧，不影响该计算。若某枚贯穿分量实际没有与内侧或外侧相接的边，仍可保留其副本。归一后密度上盖为 $2^{2N}$。

在一侧给定其余无号记录后，令 $f(\xi)$ 为对全部未碰标记的本侧簇色求平均后的 $F$。它只读 $N$ 个标记色，规定在与本侧分划不相容的取值上为零。另一侧同理得 $h(\xi)$。真实的色配对只需在 $\pi\vee\pi'$ 各块带独立公平号时求 $f,h$ 的 Walsh 系数，再选取相应的次数。双副本中还乘至多二的域标因子。其余未碰标记的簇都不可能同时出现在两端，所以这是精确公式。特别地 $n<3$ 时余项恒为零。

每个入选系数的绝对值至多为该端在拆分参考律中、固定本侧无号记录后 $|F|$ 或 $|H|$ 的条件均值乘 $2^N$，因为只是要求标记颜色服从至多 $N$ 项相等关系。项数至多 $2^N$。两侧分别积分，拆分参考律中的 $E|F|,E|H|$ 又至多是原一阶范数的常数倍。确实给定环带各簇符号后，本侧只受固定边界自旋作用；两份副本时分别是固定边界的原单层规格。厚缓冲下任意固定边界给出的内端、外端边际，都由相对密度上盖与原边际比较。故固定中间记录的余项 $\mathcal E_{\rm 中}$ 满足
$$
 |\mathcal E_{\rm 中}(F,H)|\le C^{N+1}
                \mathbf1_{\{n\ge3\}}\|F\|_1\|H\|_1 .
$$
其积分核本质上确界及 Hilbert–Schmidt 范数也有相同上界。

另一方面，同一条件核只通过一端按本侧分划分类、再按标记符号取值所得到的有限个线性读数分解。确实，把所有产生同一 $\pi$ 的本侧记录上 $f(\xi)$ 逐一平均，密度修正及其余求和系数仅依赖 $\pi,\pi'$ 和给定的中间记录。若 $\mathfrak B_j$ 为 $j$ 元集的划分数，秩至多为
$$
             2^N\mathfrak B_{N_D}\mathfrak B_{N_E}.
$$
各划分的块按升序写成循环，给出到置换的单射，所以 $\mathfrak B_j\le j!$。由秩的平方根乘 Hilbert–Schmidt 范数上盖核范数，得
$$
             \|\mathcal E_{\rm 中}\|_{\mathfrak S_1}
                        \le C^{N+1} n!\,\mathbf1_{\{n\ge3\}} .
$$
最后 $N\le2n$，按 (36) 对中间记录求平均即得 (35)。无穷外端可先对有限柱函数证明，再以任意有限维压缩的核范数上确界刻画迹类。

## 部分揭边与奇扇区的回归

本节只用普通 FK。设 $D=Q_s$，$E(D)$ 是两端均在 $D$ 的相互作用边。令 $S=(\sigma_i)_{i\in D}$ 为列向量。给定已揭边记录的 $\sigma$ 代数 $\mathscr F$，以 $\mathcal P_{\mathscr F}$ 记向
$$
          \{\, b(\mathscr F)^\mathsf T S:
                               b \text{ 为可测系数向量}\,\}
$$
的二次正交投影，闭包按联合律取。起始投影 $\mathcal P_0$ 是向 $D$ 内所有单自旋的线性回归，终端投影 $\mathcal P_1$ 允许系数使用 $E(D)$ 的全部 FK 开闭状态。这里的终端仍未揭示 $D$ 外的实边。若 $h$ 只读外部，任一投影作用于 $h$ 与作用于 $Y=E[h\mid \sigma_D]$ 完全一致，因为内部开边只用内部自旋及独立随机数。按目前的记录取条件期望 $E_*$，置
$$
 G=E_*[SS^\mathsf T],\qquad
 R_*(F,H)=E_*[FH]-E_*[F S^\mathsf T]G^\dagger E_*[S H].
$$
$\dagger$ 为 Moore–Penrose 逆，允许若干站点已经合并。对向量读数按分量使用 $R_*$。在已揭图上每枚开边将两端认同，每枚闭边删去，其它边不变。因而所有下述矩阵及条件回归都可以用铁磁 Ising 模型的矩计算。

### 一条边的精确增量

令 $e=\{i,j\}$ 是下一枚边，$w_e=1-e^{-2K_e}$，$B_e$ 为其开边指示。定义
$$
 T_e=\sigma_i\sigma_j S,\qquad M_e=E_*[(1+\sigma_i\sigma_j)SS^\mathsf T],
 \qquad
 V_e=\frac{w_e}{2} M_e,\qquad
 \Sigma_e=V_e-V_eG^\dagger V_e .
$$
投影的条件配对增量为
$$
 \boxed{\quad
 E_*\big[F(\mathcal P_{\mathscr F\vee\sigma(B_e)}
                          -\mathcal P_{\mathscr F})H\big]
       =\frac{w_e^2}4 R_*(F,T_e^\mathsf T)
                        \Sigma_e^\dagger R_*(T_e,H).
 \quad}                                                           \tag{37}
$$
这里 $F,H$ 是自旋读数。新空间在旧空间上只添了 $B_eS$，其去旧回归后的 Gram 矩阵是 $\Sigma_e$，因为 $B_e^2=B_e$ 且 $E_*[B_e\mid\sigma]=w_e(1+\sigma_i\sigma_j)/2$。与 $F$ 的剩余配对恰为 $w_e R_*(F,T_e^\mathsf T)/2$，证明 (37)。其中 $T_e$ 在 $i,j$ 的分量只是交换的两个单自旋，故这两项的余配对严格为零。

给内部边按任何次序逐一揭示。对 $H=F$，(37) 非负；对任意 $F,H$，所有增量绝对值的期望之和至多为 $\|F\|_2\|H\|_2$，由每一步条件 Cauchy 和正交增量即得。和本身是 $\langle F,(\mathcal P_1-\mathcal P_0)H\rangle$。若两个读数正交于 $D$ 内全部一次量，下式给这种和的奇扇区意义。

### 只剩前段的三自旋响应

令 $u\ll v\le s$，$F$ 为 $Q_u$ 内的翻号奇函数。令 $Y$ 只读 $D$ 的厚 $m$ 内圈。若 $\mathscr F$ 至少已揭完 $E(Q_v)$ 而至多揭完 $E(D)$，则
$$
         |\langle F,(I-\mathcal P_{\mathscr F})Y\rangle|
            \le C(u/v)^{3+\zeta}\|F\|_2\|Y\|_2 .                   \tag{38}
$$
而且在任意后续揭示次序中，有
$$
 \sum_{e\ {\rm 后续}} E\left|
    \frac{w_e^2}4 R_{e-}(F,T_e^\mathsf T)
                         \Sigma_{e-}^\dagger R_{e-}(T_e,Y)
                      \right|
            \le C(u/v)^{3+\zeta}\|F\|_2\|Y\|_2 .                   \tag{39}
$$
$e-$ 指揭示 $e$ 之前的记录，上式是对每一步分别取绝对值。已揭顺序可以依赖先前的记录。

证明在 $E(Q_v)$ 揭完时，先平均掉 $Q_v$ 内所有未碰其厚内圈的封闭簇色，记所得函数为 $\bar F$。这些簇色独立公平，不再影响其它实边。它们与 $Y$ 及此后的未封闭站符号线性空间正交。故在 (38)、(39) 的配对中可把 $F$ 换成 $\bar F$。这里不能在 $F$ 自身的二次增量中作同一替换，因为封闭簇色与其它符号的乘积仍可有二次质量。

$\bar F$ 只读触及 $Q_u$ 且碰 $Q_v$ 厚内圈的各簇符号，是这些符号的奇函数。若至多两个这样的簇，则它恰为它们的线性组合，已在投影空间内。否则中间带 $Q_{\lfloor v/L\rfloor}\setminus Q_{\lceil Lu\rceil}$ 必有三不同穿越分量，记此事件为 $J$，$L$ 取固定大数。于是两式左边都至多为
$$
          \left(E[\mathbf1_J F^2]\ E[\mathbf1_J Y^2]\right)^{1/2}.
$$
对 (39) 先给定 $E(Q_v)$ 的记录按正交增量求和，再对初始记录用 Cauchy。最后以中间带的 (31) 和任一端的相对密度上盖即得结论。若缓冲不够，则直接用正交投影的平凡界。

### 连续揭示

在给定自旋后，对每个同号内部边取速率 $2K_e$ 的独立 Poisson 过程，异号边没有事件。揭示到时间 $t\in[0,1]$。一条边出现首个点后认同两端，未出现的边剩余耦合为 $(1-t)K_e$，因为无点的似然为 $e^{-K_e t(1+\sigma_i\sigma_j)}$。由此时的过滤定义 $\mathcal P_t$，在 $t=1$ 与上面的终端投影对自旋读数相同。则
$$
 \frac{d}{dt}\langle F,\mathcal P_t H\rangle
     =\sum_{e\in E(D)}K_e
       E\left[R_t(F,T_e^\mathsf T)M_{e,t}^\dagger R_t(T_e,H)\right].
                                                                    \tag{40}
$$
已认同的端点对右端贡献为零。确实，时间 $dt$ 内该边揭示一枚 Bernoulli 记录，(37) 中 $w_e=2K_e dt+O(dt^2)$，$V_e=K_e dt M_{e,t}+O(dt^2)$。在 $M_{e,t}$ 的像上求逆即可，$R_t(T_e,H)$ 属于该像，因为 $E_t[(1+\sigma_i\sigma_j)S(H-\mathcal P_tH)]=R_t(T_e,H)$。有限图上各可能的认同图只有有限种，固定认同下正的自旋图样概率连续且不消失，故求导可逐记录进行。对全格，条件于内部记录后只改变有限枚边，固定区域的有限图样表和相同计算仍成立。

### 低阶有号 DLR 泛函上的必要条件

设 $\ell$ 为翻号奇的有号局部泛函，保持任意有限区域的 Gibbs 条件平均，且 $\ell(\sigma_x)=0$ 对所有 $x$ 成立。在 $Q_s$ 边际上写 $Y_s$ 为它对临界态的密度，假设
$$
                 A_s=\|Y_s\|_2\lesssim s^d,\qquad d<3+\zeta .
$$
由条件平均性质，$Y_s$ 只读厚 $m$ 内圈。令
$$
 \mathcal J_s=\int_0^1\sum_{e\in E(Q_s)} K_e\,
           E\left[R_t(Y_s,T_e^\mathsf T) M_{e,t}^\dagger
                                      R_t(T_e,Y_s)\right]\,dt .
$$
由 (40)，$\mathcal J_s=\|\mathcal P_1Y_s\|_2^2$，因为起始回归为零。若 $\ell\ne0$，则
$$
              \limsup_{s\to\infty}\frac{\mathcal J_s}{A_s^2}>0 .
                                                                    \tag{41}
$$
确实，由 (38) 对所有内读数取对偶，$B$ 为固定大整数时有
$$
        A_u\le\sqrt{\mathcal J_{Bu}}+C B^{-3-\zeta} A_{Bu}.
$$
取 $d<d'<3+\zeta$ 及充分大的 $B$ 使 $C B^{d'-3-\zeta}\le1/2$。沿 $u=B^k$ 必有无穷多个 $k$ 满足 $0<A_{Bu}\le B^{d'}A_u$，否则与增长上盖矛盾。代入得 (41)。同一结论可把 $\mathcal J_s$ 换为任一揭边次序的离散增量之和。

(41) 的三自旋响应发生在随机收缩的图上。它要求任何未被单自旋检出的低阶泛函在这些图上留下正比例的解释方差。只知道原图全部单自旋响应为零，尚不能排除该条件。

### 一枚正磁窗和没有标记的揭边

(41) 还可去掉矩阵求逆和标记。继续假设 $\ell$ 保持局部 Gibbs 规格、翻号奇，在所有单自旋上消失，$A_s\lesssim s^d$，$d<3+\zeta$，并**假设平移不变**。取任何固定非零的 $f\ge0$，光滑紧支撑。写
$$
    M_l(f)=(l^3 g_l)^{-1}\sum_x f(x/l)\sigma_x .
$$
若 $\ell\ne0$，存在固定 $b>0$，使 $M_{bs}(f)$ 支撑于 $Q_{s/2}$ 且
$$
 \boxed{\quad
 \limsup_{s\to\infty}
 \frac{1}{A_s^2}\ E\left[\left| E[M_{bs}(f)Y_s
                 \mid \omega_{E(Q_s)}]\right|^2\right]>0 .
 \quad}                                                            \tag{42}
$$
这里 $\omega_{E(Q_s)}$ 只是单份 FK 模型在盒内的实际开闭边。若不假设平移不变，允许取有限个窗并取其上确界，窗中心可按 $s$ 缩放和取整。分子至多为 $C_f A_s^2$，由两端支撑分离、Wick 二阶上盖和条件 Jensen 即得。

**一枚点的读数。** 对 $i\in Q_s$ 令
$$
                Z_i=E[\sigma_iY_s\mid\omega_{E(Q_s)}].
$$
同一个内部簇 $C$ 上 $Z_i$ 相同，记为 $Z_C$。不碰厚内圈的簇有 $Z_C=0$，因为其符号独立公平而 $Y_s$ 只读厚内圈。以下称碰厚内圈的簇为活跃簇。取固定大 $L$，$A_u\le C\|Y_{Lu}\|_1$ 且 $\|Y_s\|_\infty\le C A_{Ls}$，都是由于密度随盒的条件平均关系及相对图样上盖。

取 $s=B u$，$B$ 为比 $L$ 大得多的固定整数。对 $|F|\le1$、只读 $Q_{Lu}$ 的奇函数，给定内部实边，按人工独立公平的簇号展开 $F$。平均封闭簇后的一次项与 $Y_s$ 的配对绝对值，至多为碰到 $Q_{Lu}$ 的活跃簇的 $|Z_C|$ 之和。余项仅在有至少三枚这样的簇时可能非零，上盖为一加其数目。虽然活跃簇的实际符号可在盒外被认同，多重线性恒等式仍成立。于是 (31)、(36) 及上段的平滑给
$$
            A_u\le C E\sum_{C\ {\rm 活跃},\ C\cap Q_{Lu}\ne\varnothing}
                 |Z_C| + C B^{-3-\zeta} A_{Ls}.                    \tag{43}
$$

**从点到固定有限网格。** 记 $v_s=s^3 g_s$。对任意 $\epsilon>0$，先选 $\lambda>0$ 充分小，(43) 的求和中可只留下 $|C\cap Q_{s/3}|\ge\lambda v_s$ 者，误差不超过 $\epsilon A_{Ls}$。用的是[薄簇估计][thin-fk]的普通 FK 版本及贯穿数的二次矩。为说明输入，普通 FK 在给出外部接线后，根 $x$ 命中完整小盒 $Q_t$ 的概率至多为 $C G(x,z)/g_t$，$z$ 为小盒中心，直接对 $Q_t$ 接线并用[单端去接线 (5)](finite-thermal.md)。Harnack 给小盒各点的命中下盖，两个目标点的上界由各自走出点距小倍的臂得到，因而与[双臂稿 (7)](finite-thermal.md) 同样有命中后的固定概率质量下界。揭出一簇后删去它，余下簇的臂上盖只需 GKS 补图。这正是[薄簇稿 (3)–(8)][thin-fk] 层试验所需的两项输入，按[双臂稿 (8)](finite-thermal.md) 的厚圈约定进行即可。沿半径 $s/5$ 覆盖固定数个小盒及其三倍缓冲，每个被计簇必给一枚局部穿越。故有小质量者的概率为 $O(\exp(-c\lambda^{-a}))$，Cauchy 及 $\|Y_s\|_\infty\le C A_{Ls}$ 给所述误差。

取互不相交的格盒 $J$，边长 $2\lfloor\delta s\rfloor+1$，覆盖 $Q_{s/3}$ 且包含于 $Q_{s/2}$，$\delta>0$ 小而固定。网格中一个活跃站 $i$ 若其所属盒还碰到另一枚活跃簇，称其为歧义站。则
$$
                    E[\#\{\text{歧义站}\}]\le C\delta^\alpha v_s .
$$
事实上，$i$ 活跃的概率至多为 $C g_s$。揭出其内部簇后，另一枚还须从 $Q_{4\delta s}(i)$ 走出 $Q_{s/4}(i)$，删簇臂上盖为 $C g_s/g_{\delta s}\le C'\delta^\alpha$。逐站相加便得。于是令 $M_J=v_s^{-1}\sum_{i\in J}\sigma_i$，有
$$
 \begin{aligned}
  E\sum_{\substack{C\ {\rm 活跃}\\|C\cap Q_{s/3}|\ge\lambda v_s}} |Z_C|
  &\le \frac1{\lambda v_s}\,E\sum_J\sum_{i\in J}|Z_i|\\
  &\le \frac1\lambda\sum_J
        \big\|E[M_JY_s\mid \omega_{E(Q_s)}]\big\|_2
                + C\lambda^{-1}\delta^\alpha A_{Ls}.
 \end{aligned}                                                      \tag{44}
$$
第二式在每个只碰一枚活跃簇的盒上没有三角损失，其余只用歧义站数和单站上盖。

固定 $d<d'<3+\zeta$，选 $B$ 足够大使 (43) 最后项系数乘 $(LB)^{d'}$ 小于 $1/4$。依次选 $\epsilon,\lambda,\delta$ 使其它两份误差也各自满足同一要求。对无穷多 $u$，$A_{Ls}\le (LB)^{d'}A_u$，其中 $s=Bu$。因此在这些尺度上至少一枚格盒的条件均值二次范数为 $A_{Ls}$ 的固定正比例。

**窗形状及中心。** 在 $\mathbb R^3$ 的宏观坐标中，可用固定小尺度的 $f$ 的有限个平移及非负线性组合，在二次范数中以任意精度逼近格盒的指示函数。先按积分归一 $f$，用其伸缩作卷积逼近，再将卷积作有限求和，所有支撑可保持在 $Q_{3/4}$ 对应的宏观内盒。格点取整误差在该二次范数的离散版本中趋零。磁窗的二次范数由归一化的权二次范数控制，因行和为 $O(s^3q_s)$。因此乘 $Y_s$ 再作条件平均的误差至多为 $C A_{Ls}$ 乘给定的逼近精度。取精度充分高，得到某枚同形平移窗的条件均值二次范数至少为 $c A_{Ls}$。固定倍率的规范化只改变固定常数。无平移不变时到此即得有限窗版本。

若 $\ell$ 平移不变，可把每枚窗移回原点，并把已揭盒扩大为 $Q_{Ls}$。严格地说，对任何有限内部开边记录 $\omega$、位于当前盒内的自旋读数 $M$，有
$$
 E[MY_s\mathbf1_{\{\omega\}}]=
          \ell\big(M\Pr(\omega\mid\sigma)\big) .
$$
故平移同时保持两边读数的配对，扩大盒更换 $Y$ 也不影响旧记录上的条件均值。增加揭示只增投影二次范数。以 $Ls$ 重命名尺度即得 (42)，预先取 $L$ 大可使窗支撑满足要求。

**逐边积分。** (42) 的分子也等于
$$
       \int_0^1\sum_{e\in E(Q_s)} K_e\,
            E\left[\frac{\operatorname{Cov}_t
                  (M_{bs}(f)Y_s,\sigma_i\sigma_j)^2}
                              {1+E_t[\sigma_i\sigma_j]}\right]\,dt ,
                           \qquad e=\{i,j\}.                       \tag{45}
$$
这是 Poisson 揭示下标量条件均值的平方增量。初始均值为零，出现一枚新事件的速率为 $K_e(1+E_t[\sigma_i\sigma_j])$，相应的条件均值增量是协方差除以同一分母。有限图逐步计算并取极限即得。因而 (41) 的矩阵逆可完全改成 (45) 的纯边协方差平方。若要借此排除隐藏的奇泛函，尚需证明对相应的密度 (45) 是 $o(A_s^2)$。

### 同一尺度列上从单点到宏观窗

平移不变时 (42) 可加强为下述同时估计。取
$$
    M_u=(u^3g_u)^{-1}\sum_{i\in Q_u}\sigma_i,\qquad
    Z_{u,S}=E[M_uY_S\mid\omega_{E(Q_S)}].
$$
若 $\ell\ne0$，存在共同的 $S\to\infty$ 序列和 $c>0$，在此序列上对所有整数 $1\le u\le cS$ 同时有
$$
 \begin{aligned}
 \Pr\{Z_{u,S}\ge c A_S\},\quad \Pr\{Z_{u,S}\le-c A_S\}
          &\ \gtrsim\ g_S/g_u,\qquad
            \Pr\{Z_{u,S}\ne0\}\lesssim g_S/g_u,\\
 E|Z_{u,S}|^p&\asymp_p (g_S/g_u)A_S^p\quad(1\le p<\infty).
 \end{aligned}                                                       \tag{46}
$$
还可取 $M_1=\sigma_0$ 或将 $M_u$ 换成前述任意固定的 $M_u(f)$，后者要求 $u\ge u_0(f)$，并允许把 $c$ 减小。特别是 (45) 可只用固定的 $\sigma_0$ 替代磁窗，积分量的尺度为 $g_S A_S^2$。

**共同的尺度。** 在 (43) 中保持 $s=B u'$，将该式的 $u$ 改记为 $u'$。取固定 $d<d'<3+\zeta$，令 $B$ 足够大。在无穷多个 $u'$ 上
$$
                     A_{L^2s}\le (L^2B)^{d'} A_{u'} .
$$
选择 $B$、薄簇阈值 $\lambda$ 和最大网格比例 $\delta$ 时，把前文所有误差相对于这个更大的固定系数取小即可。令 $S=Ls$，则 $A_{LS}\le C A_S$，故 $\|Y_S\|_\infty\lesssim A_S$。

对任何 $1\le u\le\delta s$，(44) 可改用半径 $u$ 的格盒，数目至多 $C(s/u)^3$，歧义站总量的期望至多 $C(u/s)^\alpha v_s$。取单点网格时没有歧义。保留第一范数而不用 Cauchy，于是至少一枚中心在 $Q_{s/2}$ 的格盒满足
$$
 \big\|E[M_u(\text{平移}) Y_s\mid\omega_{E(Q_s)}]\big\|_1
               \ge c (u/s)^3 (v_s/v_u) A_S
               =c(g_s/g_u) A_S .
$$
这里用了 $A_{u'}\gtrsim A_S$。对一般 $f$，在 $f$ 为正且有正下界的球内取格点网格，使 $Q_{s/3}$ 上每站均被有限个平移窗覆盖且其总权有统一正下界，支撑落在 $Q_{s/2}$ 内。每窗直径 $O_f(u)$，总重叠数 $O_f(1)$。只要 $u\ge u_0(f)$ 就可选到这样的整数平移。按是否有另一活跃簇碰到同一支撑分开，仍是同一歧义误差。再按 (42) 的平移与扩大揭示论证，第一范数只增，得到 (46) 的一阶下界。

**矩和符号。** $Z_{u,S}$ 非零要求从 $O_f(u)$ 到 $S$ 的一枚实臂。取保留固定缓冲的中间环带，记 $N$ 为穿越数，$J=\{N\ge1\}$。由 (28)、(36) 的逐簇计数及单臂上盖，
$E N^p\lesssim_p g_S/g_u$。单点或立方窗同样。设 $m_C$ 为该窗在每枚活跃内部簇 $C$ 上的非负权重之和，已除以 $v_u$。则
$$
   |Z_{u,S}|\le C A_S \sqrt N \left(\sum_C m_C^2\right)^{1/2},
 \qquad
   \sum_C m_C^2\le E[M_u^2\mid\omega_{E(Q_S)}].
$$
后者由给定内部开闭边后各簇符号的非负二点得到，允许以后在盒外再连通。对 $p\ge2$，用 Cauchy、条件 Jensen 和分离图样上盖，
$$
    E|Z_{u,S}|^p
       \lesssim_p A_S^p(E N^p)^{1/2}
                     (E[\mathbf1_J |M_u|^{2p}])^{1/2}
       \lesssim_p A_S^p g_S/g_u .
$$
这里用了固定磁矩的 Wick 上盖。低阶上盖由支撑概率和二阶上盖插值得。又 $E Z_{u,S}=\ell(M_u)=0$，正负部各有总绝对一阶矩的一半。扣去 $|Z_{u,S}|<c A_S$ 的部分时，可按支撑概率上盖令损失小于一半。剩下的两侧分别由二阶矩与 Cauchy 给出 (46) 的概率下界，从而也有全部固定阶矩下界。

### 固定原点的奇传递判据

最后给出有限尺度版本，既不用预先找 $\ell$，也不要求平移不变的外端读数。记 $\mathscr H_R$ 为满足以下条件的翻号奇实函数 $h$，
$$
       h\text{ 只读 }Q_R^c,\qquad |h|\le1,\qquad
               E[h\sigma_i]=0\quad(i\in Q_{\lfloor R/2\rfloor}).
$$
取
$$
 \begin{aligned}
 U(u,R)&=\sup_{h\in\mathscr H_R}\|E[h\mid\sigma_{Q_u}]\|_1,\\
 D_p(s,R)&=g_s^{-1/p}\sup_{h\in\mathscr H_R}
      \|E[\sigma_0 h\mid\omega_{E(Q_s)}]\|_p,\qquad 1\le p<\infty .
 \end{aligned}
$$
任取固定 $p$，以下两项等价，估计可以对指定核族统一。
$$
 \begin{split}
 &\exists\,\delta>0,\qquad U(u,R)\lesssim (u/R)^{3+\delta},\\
 &\liminf_{L\to\infty} L^3\sup_{s\ge s_0} D_p(s,Ls)=0 .             \tag{47}
 \end{split}
$$
其中 $s_0$ 可取任意充分大的固定整数。第一项也可将第一范数换成上确界范数。第二项的 $p=2$ 只需 (45) 的纯边响应平方积分，用 $\sigma_0 h$ 代替 $M_{bs}(f)Y_s$。这里投掉的是半个外半径内全部单自旋，未将其替换成有限数目的磁方向。

证明与[双标记判据 (35)–(45)](finite.md) 有共同的分尺度步骤。用固定大整数 $C_0$，在 $2 C_0 s\le R$ 时，
$$
 \sup_{h\in\mathscr H_R}\|E[h\mid\sigma_{Q_s}]\|_\infty
                    \le C U(C_0s,R),\qquad
 D_1(s,R)\lesssim D_p(s,R)\lesssim_p U(C_0s,R).
$$
首式是 Markov 性与相对密度平滑。次式因根不活跃时条件均值为零，根活跃概率至多 $C g_s$，而其绝对值由首式上盖。由此只需证明 $p=1$ 的第二项推出第一项。

令 $s=B u$，$B$ 为大固定整数。对任一 $h\in\mathscr H_R$ 以 $Z_i(h)=E[\sigma_i h\mid\omega_{E(Q_s)}]$ 代入 (43) 的逐簇证明。对 $Q_u$ 中有界奇测试求对偶，用 (44) 前的薄簇界和上述平滑，得
$$
 \|E[h\mid\sigma_{Q_u}]\|_1\le
   \frac{C}{\lambda v_s}\sum_{i\in Q_{s/3}} E|Z_i(h)|
    +C(B^{-3-\zeta}+\epsilon_\lambda) U(C_0 s,R),
                   \qquad \epsilon_\lambda\longrightarrow0          \tag{48}
$$
当 $\lambda\downarrow0$。此处直接用每点绝对值，无需同格歧义估计。平移 $i$ 回原点并把揭示域扩到 $Q_{2s}$ 只增第一范数。平移后的读数不必保持立方群不变，这正是这里允许全部奇读数的原因。

取固定大整数 $L$ 且 $R\ge 8C_0 Ls$，先把 (48) 第一项中的 $h$ 换成给定 $Q_{4Ls}$ 的条件均值。该操作不改变 $Z_i(h)$。所得读数只看该盒厚内圈，上确界至多为 $C U(4 C_0 Ls,R)$。平移原点后，归一化即属于 $\mathscr H_{2Ls}$，因为要求正交的单自旋在平移前仍在 $Q_{R/2}$ 中。于是
$$
 U(u,R)\le C_\lambda D_1(2s,2Ls)\, U(4 C_0 Ls,R)
                  +C(B^{-3-\zeta}+\epsilon_\lambda)U(C_0s,R).
$$
先取 $B$ 大，再取 $\lambda$ 小，使最后一项系数乘 $(C_0 B)^3$ 后小于 $1/4$，最后按 (47) 取一个固定 $L$，使首项系数乘 $(4C_0 LB)^3$ 后也小于 $1/4$。因这些倍率已固定，两处指数同时略增仍可吸收。故按 $R/u$ 归纳得到第一项。若 (47) 使用实倍率，向上取整只会缩小外端可读区域并扩大正交要求。小的固定起始半径用外推到固定半径即可。

## 一次回归的反射型

和 (34) 中的簇色投影不同，向**所有单自旋线性空间**的回归，其正交补的配对有反射正性。这里先取任一有限反射对称且反射正的零场模型，自旋向量仍记作 $S$，$G=E[SS^\mathsf T]$ 可逆，$D=G^{-1}$，$J$ 是自旋站点上的镜像置换矩阵。用 $P$ 记向全部单自旋的正交投影，$\beta(F)=D E[SF]$。任取只读闭正侧的实函数 $F$，以及只支撑于严格负侧的实向量 $a$，有
$$
 \boxed{\quad
   r(F):=\langle(I-P)F,\theta(I-P)F\rangle\ge0,\qquad
     |a^\mathsf T\beta(F)|^2\le
               (-a^\mathsf T D J a)\, r(F).
 \quad}                                                            \tag{48}
$$
其中 $-D J$ 限制在严格负侧上半正定。$\beta(F)$ 一般并不支撑在正侧，故无法直接对 $(I-P)F$ 使用原反射正性。

**证明。** 先看任意一组两边镜像配对的实读数，连同镜面上同时可读的变量组成的正定 Gram 矩阵。取逆后，逆矩阵的负侧对正侧块，作镜像认同后是负半定的。确实，先从两边读数中扣除对镜面变量的正交投影，这仍是各自闭侧的读数。所得 Gram 矩阵为
$\left(\begin{smallmatrix}C&A\\ A&C\end{smallmatrix}\right)$
且 $A\succeq0$。其逆的交叉块是
$\tfrac12[(C+A)^{-1}-(C-A)^{-1}]\preceq0$，由 Schur 补也正是原逆矩阵的相应块。取读数为单自旋，就得 $-DJ$ 的断言。

再将 $F,\theta F$ 加入读数。为保证可逆，给这两项各加独立同分布的中心噪声，方差为 $\epsilon>0$。这保持反射正性，且只给下面 $v$ 增加 $\epsilon$。按先自旋、再两枚新增读数的次序，设
$$
 B=(\beta(F), J\beta(F)),\qquad
 T=\begin{pmatrix}v&r\\r&v\end{pmatrix},\qquad
 v=\|(I-P)F\|_2^2+\epsilon,\qquad r=r(F).
$$
增广 Gram 矩阵的逆为
$$
       \begin{pmatrix}
          D+B T^{-1}B^\mathsf T & -BT^{-1}\\
          -T^{-1}B^\mathsf T & T^{-1}
       \end{pmatrix}.
$$
在负侧取向量 $(a,0,t)$，利用上段的逆交叉块符号，写 $x=a^\mathsf T\beta(F)$，$y=a^\mathsf T J\beta(F)-t$，得
$$
             a^\mathsf T D J a+
                 \frac{-r x^2+2vxy-r y^2}{v^2-r^2}\le0
                    \quad\text{对所有 }y\in\mathbb R .
$$
取 $a=0$ 得 $r\ge0$。若 $r=0$，则 $x=0$。若 $r>0$，取 $y=vx/r$ 得 (48)。

在无限格上，取逐步耗尽所有站的有限对称自旋组即可。若单站条件方差有共同正下界，取出每一个自旋系数的线性泛函在一次空间上连续。其 Riesz 代表的有限投影按二次范数收敛，故对应的逆矩阵元有极限。对固定 $F$，有限组回归也收敛，(48) 保留。这里需要**原格**反射正性，适用于最近邻。它也适用于保持反射正性的成对镜像局部改温。由此只能控制一枚原图或镜像改温图里的相对量；若只对镜面一侧局部改温，不能预设同一估计，且镜像改温图自身的 $D_{i,\theta i}$ 也未必有未改图的远距上界。特别地，(48) 尚不能代替[奇能隙判据](odd.md)中对非对称改温所需的回归符号。

## 最近邻奇谱的一张条件概率表

本节再假定[最近邻奇谱判据 (65)–(74)](odd.md) 所列的最近邻输入及该处的条件传递与回归论证，不假设二点逆矩阵的逐点符号。记磁维数为 $\Delta$。令 $\eta$ 为 $Q_R$ 的第一层外边界自旋图样，$\omega$ 为 $Q_s$ 内普通 FK 实边记录，$s\ll R$。在 $\eta$ 的边际上定义
$$
 \begin{aligned}
 k_\omega(y)&=
 \frac{\Pr(\eta=y,\sigma_0=+\mid\omega)-
       \Pr(\eta=y,\sigma_0=-\mid\omega)}{\Pr(\eta=y)},\\
 V_R&=\operatorname{span}\{E[\sigma_i\mid\eta]:\
                                      i\in Q_{\lfloor R/2\rfloor}\},\\
 \mathfrak T(s,R)&=\frac1{g_s}
                   E_\omega\|(I-P_{V_R}) k_\omega\|_{L^2(\eta)}^2 .
 \end{aligned}
$$
$P_{V_R}$ 为正交投影。右边只涉及一张有限联合概率表，是固定原点的回归余项的归一化 Hilbert–Schmidt 范数平方。则
$$
 \boxed{\quad
 \begin{gathered}
 \text{能量严格小于 }3-\Delta\text{ 的奇空间全由一次磁读数制备}\\
 \Updownarrow\\
 \text{每个 }0<q<3-\Delta\text{ 都有 }
       \liminf_{L\to\infty} L^{2q}\sup_{s\ge s_0}\mathfrak T(s,Ls)=0 .
 \end{gathered}\quad}                                               \tag{49}
$$

先假定奇谱结论。对任一 $h(\eta)\perp V_R$，可先取翻号奇部。投至半径小于 $R/2$ 的格球壳后，所得读数仍与球内全部一次自旋正交。按[奇谱稿 (74) 的逆向](odd.md) 中的球壳传递估计，这个正交补从半径 $2v$ 到 $v$ 的算子范数上极限至多为 $2^{-(3-\Delta)}$。逐次收缩，再以固定倍分隔的密度上盖把内端换成 $Q_s$ 并升为上确界范数，得
$$
           \|E[h\mid\sigma_{Q_s}]\|_\infty
                \le C_{q'}(s/R)^{q'}\|h\|_2,\qquad q'<3-\Delta .
$$
它也上盖 $|\langle k_\omega,h\rangle|$。并且当原点未连到内盒厚内圈时，该读数为零。逐行取二次对偶，按单臂概率求和后得到
$\mathfrak T(s,R)\le C_{q'}(s/R)^{2q'}$。取 $q<q'<3-\Delta$ 即得所需方向。

反向，(47) 中的 $h$ 可先取给定 $\eta$ 的条件均值，仍有相同的正交条件，且不改变固定原点的读数。因此 $D_2(s,R)^2\le\mathfrak T(s,R)$。对任意 $q<3-\Delta$，(48) 前的 (47) 证明中将归纳目标指数三换为 $q$ 即可，因为误差指数仍为 $3+\zeta$。故 $U(u,R)\lesssim_q(u/R)^q$。

若奇谱结论失败，则由[奇谱稿 (51)–(74)](odd.md) 的极大半径论证，存在非零、保持局部 Gibbs 规格、奇且消去全部单自旋的 $\ell$，其球内密度二次范数为 $O(s^{q_0})$，某个 $q_0<3-\Delta$。这里使用的是得到格上非零 $\ell$ 为止的部分。具体地，选低于阈值的最低非磁层，取一个在该层有投影的固定阶奇磁窗多项式，选择稍高于该层的非谱指数 $q_0$。若 (51) 在这一读数上成立，则与传入场后的非零投影矛盾。故出现超出该指数的极大半径，而球面传递的等号条件排除极大半径趋于无穷，余下有界半径给出 $\ell$。此步不使用该稿的符号假设 (66) 或 (74)。

改用立方盒后同样有 $A_R\lesssim R^{q_0}$，固定倍平滑给 $\|Y_{2R}\|_\infty\lesssim R^{q_0}$。故取 $q_0<q<3-\Delta$ 和任一固定 $u$，以 $Y_{2R}$ 归一化作 $\mathscr H_R$ 中的测试，有
$$
                \|Y_u\|_1\le C R^{q_0} U(u,R)\longrightarrow0 .
$$
这与 $\ell\ne0$ 矛盾，得 (49)。此判据不要求在各个 $s$ 上确定同一个外测试，也未给出表中余项所需的衰减。

## 三自旋回归的单边障碍

考虑[三次残差的符号问题](equivalence.md)，此处 $P$ 仍为向全部单自旋的线性回归。若 $A,B$ 都是三点集，$F=\sigma_A,H=\sigma_B$，则 (37) 在整图上给出
$$
 \langle (I-P)F,(I-P)H\rangle
   =\Pr\{\text{三枚不同 FK 簇各含 }A,B\text{ 的一站}\}
          +\sum_e E[\text{该步的 (37) 右边}] .                       \tag{50}
$$
第一项是给定全部开边后留下的三次簇色配对。下例说明，哪怕 $A,B$ 各自内部没有边且彼此不交，求和中的第一项也可以严格为负。

取四环 $0,3,1,4,0$，另挂两片叶子 $2$ 连 $3$，$5$ 连 $0$。取 $A=\{0,1,2\}$，$B=\{3,4,5\}$。所有边强相同，$t=\tanh K\in(0,1)$。则原残差内积及首步只揭 $e=\{1,4\}$ 的增量分别为
$$
               R=\frac{t^3(1-t^2)^3}{1-t^8},\qquad
       \boxed{\quad
            E[\text{首步增量}]=-R\frac{t^3(1-t)}{1-t^3}<0 .
       \quad}                                                       \tag{51}
$$

**计算。** 可先分别消去这两片叶，每端的余配对付 $t$。确实叶自旋减去 $t$ 倍其父自旋是条件均值零的噪声，另一端读数及其在非叶站上的线性预测都不读该叶子。故两个三次读数改成四环上各自漏去 $4,1$ 的三次读数，整体乘 $t^2$，给定 $e$ 开闭时同样。

为求四环的回归，有限 $n$ 站图上记所有奇自旋单项式的 Gram 矩阵为 $H_K$，未归一配分为 $Z_K$。则
$$
                  H_K^{-1}=\frac{Z_K Z_{-K}}{2^{2n}}H_{-K}.
$$
这里 $-K$ 表所有边强反号。事实上在模整体翻号的自旋表上，选每个翻号轨道的一个代表，奇单项式给出正交的符号矩阵，其行模方是 $2^{n-1}$。两种点权的乘积恒为 $4/(Z_K Z_{-K})$，故有上式。取 $n=4$，以 Schur 补得到所有三次读数的残差矩阵为
$2^8 G_{-K}^{-1}/(Z_K Z_{-K})$，三次读数以漏去的站编号。四环是二部图，所以 $Z_K=Z_{-K}=2^4\cosh^4 K(1+t^4)$，$G_{-K}^{-1}$ 在相邻处为 $-G_K^{-1}$ 的对应元。由 $G_K$ 的相邻元 $(t+t^3)/(1+t^4)$、对角线两端元 $2t^2/(1+t^4)$ 直接相乘核实，相邻处
$$
                 (G_K^{-1})_{1,4}
                  =-\frac{t(1+t^4)}{(1-t^2)(1-t^4)} .
$$
代入得 (51) 的 $R$。

若 $e$ 闭合，四环变为链，漏去的两个顶点不再相邻，逆二点在这两点间为零。若 $e$ 开通，两端认同而得到三角形，两种三次读数相同。上面奇 Gram 恒等式在三角形给出唯一三次余量的平方范数
$2^6/(Z_K Z_{-K})=(1-t^2)^3/(1-t^6)$。又 $e$ 的开通率为 $t(1+t^3)/(1+t^4)$。故一步后的平均剩余内积为 $R(1-t^4)/(1-t^3)$，从原值减去即得 (51)。这只排除了对任意揭示次序逐项判正的办法，原图的三次余量本身严格为正。

## 两域各两枚分量的递归查询

沿用[两域同时接合及开关表示 (8)–(15)](orientation.md) 的假设。记 $p_{22}(s,R)$ 为双副本无号图在半径 $s,R$ 的诱导环带中，两域都至少有两枚不同实穿越分量的概率。已知 $p_{22}(s,R)\lesssim(s/R)^3$。这里证明一个严格增益的充分条件。条件涉及一张局部二值边图，可能有大量已经确定的开边。与[混合三贯穿](even-gap/arm.md) 不同，这里对每个域都保留两端之间的分离要求。后面的[无条件严格幂 (61)](#两域总次数至少四的核范数)另用夹层接合绕过了这一条件。

### 局部条件图

先把[两域接合的证明](orientation.md#各两枚分量的三次幂) 中的固定参数选好。具体地，取公共终端的外环倍率 $M_0$，内部半径 $As$，外部半径 $HAs$，$H$ 充分大，局部条件概率阈值 $\lambda$ 充分小。可取所有几何倍率为整数。保留其证明中的吸收余量，即后面 (57) 的后两项系数各乘相应放大倍率的三次方后均小于 $1/4$。起始尺度 $s_0$ 也按这几个固定参数取大。

在格点 $T_s\mathbb Z^3$ 上放中心，其中 $T_s=32HAs$。每个中心 $x$ 取 $I_x=Q_{As}(x)$，$U_x=Q_{HAs}(x)$，$W_x=U_x\setminus I_x$。下面的局部试验可在全格上执行。称一盒入选，若 $W_x$ 内两域各恰有两枚穿越分量，且满足 [orientation.md 的 (12)](orientation.md#分隔盒的两枚开关)。入选盒在每域各留一枚二值开关，取值表示本域这两个分量是否在 $U_x$ 内接通。非入选盒的无号记录全部保留。

在一枚入选盒，两域开关的本地权 $b_x(i,j)$ 按总和一归一。由接合输入，有三项 $b_x(1,0), b_x(0,1), b_x(1,1)$ 均不小于固定正数。按[条件分离](orientation.md#条件分离与平方和)，把 $b_x$ 分为小固定权重 $\rho$ 的类型 $D$，同样权重的类型 $E$，及余下的四种确定值类型。在类型 $D$，$E$ 值固定为一，$D$ 值在本地权中为公平号；类型 $E$ 对称。给定全部**实际**开关值，可以用各类型对该值的权重比例逐盒独立抽取类型。随后忘掉未确定的开关值与入选盒的内部。记保留的信息为 $\mathcal M$。这一取样顺序表明，任意区域内的 $\mathcal M$ 只需读该区域外加 $O(T_s)$ 缓冲的原无号记录和独立随机数。

给定 $\mathcal M$，在每域构造一张图。保留所有未删的实际开边，入选盒删去 $I_x$ 和接触它的边，把本域两枚穿越分量中各一代表站以相应的开关边连接。开关固定时按给出的值取舍。这里暂不把已连通的站收为一点，保留空间位置。所有边长均至多 $d_s=T_s/8$。对任意一组有限盒，在完整有限宿主中给定上述信息后，两张图独立；每张图上未定开关按参数二的 FK 律，边的开闭先验权相同。这是因为总权正比于
$$
                  2^{k_D+k_E}\prod_x b_x(y_x^D,y_x^E)
$$
乘以不读未定值的因子，$k_D,k_E$ 是加开关后两图的分量数。两域各在工作盒 $Q_R$ 的连通仍由图在 $Q_R$ 内的实际路径判断，用来算权的外部接线不算工作盒内的路径。构造全格的局部试验时只用局部抽取 $\mathcal M$ 的规则和下面有限区域内的最坏接线，没有条件无限图唯一性的要求。

### 一个固定形状的试验

固定充分大的整数 $b$，使相邻试验带的缓冲后仍有相对密度比较。对任意充分大的整数 $K>100 b$ 和 $j\ge1$，令 $L_j=K^j T_s$，取
$$
              \mathcal A_j(x)=
       Q_{\lfloor L_j/8\rfloor}(x)\setminus Q_{b L_j/K-1}(x).
$$
在 $\mathcal M$ 给出的第 $D$ 张图上，仅给两端均在 $\mathcal A_j(x)$ 的未定开关赋值，仍用 $q=2$ 的 FK 律，允许在距任一边圈至多 $d_s$ 的全部站上给出任意外部认同。令 $b_D(j,x)$ 为所有这些认同中，**带内实际穿越分量少于两枚**的最小概率。穿越指碰到两个厚 $d_s$ 端圈，分量只按两端均在带内的实边判定。认同只用于赋权。$b_E$ 同样定义，允许分别选择不同的认同。使用最小概率，是因两枚不同穿越的事件没有所需单调性。写
$$
 p(K,a,j_0)=
   \sup_{s\ge s_0,\,j\ge j_0}
       \Pr\{\max(b_D(j,0),b_E(j,0))<a\} .
$$
这里 $s$ 取整数，概率只对全格的局部记录及辅助抽签。存在常数 $c_*>0$，与 $K,a,j_0$ 无关，使
$$
 \boxed{\quad
 \exists\,K,a>0,j_0,\quad p(K,a,j_0)<c_* K^{-3}
 \quad\Longrightarrow\quad
       \exists\,\eta>0,\quad p_{22}(s,R)\lesssim(s/R)^{3+\eta}.
 \quad}                                                            \tag{52}
$$
$K$ 须满足上面的整数和大小要求。特别地，若没有严格幂，则对任一充分大固定倍率，任意小的失败率阈值和任意起始层，某些更远的局部试验以至少 $c_*K^{-3}/2$ 的概率在两域都能选到接线，使各自两枚不同分量的穿越概率超过一减该阈值。不能由单域一臂的退火上界直接排除此情形。

### 递归算法

给定 $\mathcal M$，先在有限宿主工作。取 $Q_{R/(4M_0)}$ 中的全部网格中心作为可能入选盒，估计中心仅用 $Q_{R/(8M_0)}$ 中的子集。仍用 $F_D$ 表示公共外环各个不同 $D$ 终端对中，在 $Q_R$ 里相连的对数。外环的全部站与实边都已知。取 $n$ 最大使 $L_n\le R/(100M_0)$，$n$ 足够大。算法要确定 $F_D$，可用独立于开关的随机数。

用均匀的格点偏置把空间分为边长 $L_n$ 的半开立方，递归等分，每次各轴分 $K$ 份，最小边长 $T_s$。在工作盒边缘及包含公共终端的一级盒可以直接全查，一级盒间的跨盒边也先查。对其余一级盒，只要求返回本盒厚 $d_s$ 内圈的站在盒内的连通关系。一般的递归步如下。

1. 先查本盒内跨子盒的未定边，再按独立均匀次序处理子盒。一般子盒只需返回自己厚边圈的内部连通。最底层若要处理，则全查。
2. 当最后一枚子盒严格在本盒内，与本盒内圈相离时，先利用已查的跨盒边和其它子盒返回的关系，计算删去此子盒后，既碰本盒内圈又接触该子盒跨界边的不同连通分量数。若至多一枚，则不必查询最后子盒，因为它无法改变本盒所需的连通关系。这里可以只算接触**已开通**跨界边的分量。

每次跳过都保持对所有未查值正确。对所估计的中心 $x$，令 $\delta_x^D$ 表其开关被查的条件概率，包括算法随机数，要求该开关未定。给定一次完整图的实现，若某层 $j$ 的父盒含 $x$ 且满足以下条件，就有跳过机会。

* $x$ 在父盒中所在的子盒位于中间一半的各坐标范围，$x$ 在该子盒内也处于中间一半。
* 该子盒最后处理。

整数端点可稍许收缩。这保证开关两端均在子盒内，$\mathcal A_j(x)$ 在父盒内、子盒外，且与两条边界均有厚度余量。若需继续查此子盒，则有两枚不同的外部分量分别从父盒内圈走到子盒的邻接范围。截取路径，在 $\mathcal A_j(x)$ 中仍见至少两枚不同带内分量。因此，若层 $j$ 不到两枚穿越，上面两条一旦满足，$x$ 就不可能被查询，即使算法在更早一步已跳过其某个祖先盒。

对固定 $x$，在随机偏置的 $K$ 进地址中各位独立，第一条只需要连续两位地址均居中。在最低层也可直接用模 $T_s$ 的余数。第二条可预先在所有父盒独立指定，概率 $K^{-3}$。因而对同奇偶的层，这两条同时发生的事件独立，概率至少为 $c_K>0$。给定完整图后，在少于两枚穿越的层中选取较多的奇偶类，得
$$
 \Pr_{\rm 算法}\{x\text{ 被查}\}
      \le (1-c_K)^{\#\{j_0\le j\le n:\ N_{D,j}<2\}/2},
$$
其中 $N_{D,j}$ 指本次开关实现后的带内穿越数。各试验带使用不同的未定边。逐带给定其余未定边，条件 FK 接线属于定义 $b_D$ 时允许的接线，故
$$
       \delta_x^D\le \Delta_x^D:=
               \prod_{j=j_0}^n (1-c'_K b_D(j,x)),
               \qquad c'_K=1-\sqrt{1-c_K}.                         \tag{53}
$$
不需要不同层的条件 FK 实现独立。$\Delta_x^D$ 与本盒的辅助类型选择无关。$E$ 域有同样估计。

### 加权平方和

记 $B_x^D$ 为将 $x$ 的 $D$ 开关从关变开可使 $F_D$ 增加的事件，不读本开关值，$q_x^D=\Pr(B_x^D\mid\mathcal M)$；$E$ 域同理。对候选中心集的入选盒有
$$
      \sum_x E[(q_x^D)^2/\Delta_x^D]\le C,\qquad
      \sum_x E[(q_x^E)^2/\Delta_x^E]\le C .                          \tag{54}
$$
非入选时以零计。先给定 $\mathcal M$，在 $D$ 开关未定的各盒上令 $Z_x$ 为开关减去给定其余开关后的平均。后者是 $1/3$ 或 $1/2$，因此
$E[F_D Z_x\mid\mathcal M]\ge(2/9)q_x^D$。对任意非负数 $a_x$，
$$
  \frac29\sum_x a_x q_x^D\le
       \|F_D\|_{2\mid\mathcal M}
                    \left(\sum_x a_x^2\delta_x^D\right)^{1/2}.
$$
确实，可在每个 $Z_x$ 前加入被查指示。未查时 $F_D$ 已不依赖该变量，按其余开关条件平均即消失。平方展开中，若先查 $x$ 后查 $y$，这一次序事件在给定算法随机数后由 $y$ 以外的开关确定。$Z_x$ 随 $y$ 递减而 $Z_y$ 条件均值为零，故交叉项非正。取 $a_x=q_x^D/\Delta_x^D$，由 (53) 得到只在 $D$ 类型上的 (54)。给定其它类型后，$x$ 为 $D$ 类型的概率至少为 $\rho/4$，各类型下其它开关律双向密度比有统一界，因为只改变每张图的一条边。$B_x^D$ 不读本盒值，$\Delta_x^D$ 不读本盒类型，所以按 [orientation.md 的 (14)–(15)](orientation.md#条件分离与平方和) 可换到所有入选盒。最后用公共终端数四阶矩得 (54)。

### 坏层的概率

取 $m=n-j_0+1$，记第 $j$ 层两种 $b$ 的最大值小于 $a$ 时为坏层。每个这样的事件只用试验带外加 $O(T_s)$ 缓冲的原记录及独立抽签。按选择 $b$ 时预留的分离倍率，对任意指定 $k$ 个层，全部为坏层的概率至多为
$$
                             C_0^k p(K,a,j_0)^k .                  \tag{55}
$$
这是逐层用两份独立自旋的相对图样密度上盖，实边和抽签只增加分隔的独立随机数。外侧的若干层可合成一个事件。$C_0$ 不依赖于 $K$。各中心均在网格上，相关的局部记录律相同。有限宿主中的平方和先在固定 $R,s$ 下使用，再取自由耗尽，(55) 只涉及固定有限带的记录。

令 $\epsilon_K=(\log 2)/(4\log K)$。若少于 $\epsilon_K m$ 个好层，由 (55) 和至多 $2^m$ 种选择，其概率至多
$$
         2^m (C_0c_*K^{-3})^{(1-\epsilon_K)m}
                           \le (K^{-3}/2)^m
$$
只需预先取 $c_*$ 足够小。否则 (53) 给
$\Delta_x^D\Delta_x^E\le (1-c'_K a)^{\epsilon_K m}$。
由 $K^m\asymp_{K,j_0} R/s$ 以及 (54)，对 $N$ 个所估计的中心有
$$
 \begin{aligned}
 \frac1N\sum_x E[q_x^D q_x^E]
       &\le (K^{-3}/2)^m+
          C N^{-1}(1-c'_K a)^{\epsilon_K m/2}\\
       &\le C_{K,a,j_0}(s/R)^{3+\delta}
 \end{aligned}                                                       \tag{56}
$$
对某个 $\delta>0$ 成立。这里 $N\asymp_{A,H,M_0}(R/s)^3$；用到 $\mathcal M$ 下两图独立，将左边还原成两域同时有实际影响的概率。

### 回到穿越事件

沿用[两域开关证明](orientation.md#各两枚分量的三次幂) 的分解。若 $W_x$ 出现第三枚同域穿越，用 (31) 和更外侧必要的 $22$ 事件。若单盒外记录下的原事件条件概率小于 $\lambda$，直接用外段必要的 $22$ 事件。剩下的事件在两域都使一对不同终端接到本地开关两端，且移除该开关后仍分离，故受 (56) 控制。于是
$$
 p_{22}(s,2R)\le C(s/R)^{3+\delta}
       + C H^{-3-\zeta} p_{22}(2HAs,2R)
       + \lambda p_{22}(As+1,2R).                                  \tag{57}
$$
这里把所有网格盒都纳入开关图，求平均时只留离网格边缘有固定比例距离的中心，对 (57) 的首项常数仅有固定倍影响。按前面预留的吸收余量，取 $0<\eta\le\delta$ 充分小并自外向内归纳，得 (52)。小起始尺度同样可扩大内圈。此推论仍须检验 (52) 左侧；已有退火的 $p_{22}$ 上界没有排除局部条件图上的近确定穿越。

### 用真实外围记录代替最坏接线

(52) 的条件可以进一步减弱。对每个 $\mathcal A_j(x)$，在内侧和外侧各留一个大固定倍率 $B$ 的保护带。设 $a_j=b L_j/K$、$r_j=L_j/8$，取总试验带
$$
                 a_j/B\le |z-x|_\infty\le B r_j ,
$$
两端取整。先固定 $B$ 充分大，再把 $b$ 取到远大于 $B^2$，从而相邻总试验带之间仍有大倍率分隔。$K>100b$。取总试验带及 $O(T_s)$ 缓冲中的 $\mathcal M$，另外揭示总试验带内不属于核心 $\mathcal A_j(x)$ 内部的所有开关实值，包含跨核心边。称这些局部记录为 $\mathcal L_j$。写
$$
      h_j=\Pr\big(N_{D,j}\ge2,\ N_{E,j}\ge2\mid\mathcal L_j\big)
$$
为**真实**条件概率，两枚计数都用上面的局部开关图。在全格只需用这个有界区域的表计算，不作额外边界选择。存在 $c_1>0$ 与 $K,a,j_0$ 无关，使
$$
 \boxed{
 \begin{gathered}
 \text{若对任何 }\eta>0\text{ 都没有 }
                  p_{22}(s,R)\lesssim(s/R)^{3+\eta},\\
 \text{则对每个充分大 }K,\ 0<a<1,\ j_0\ge1,\quad
     \sup_{s\ge s_0,\,j\ge j_0}
                       \Pr(h_j>1-a)\ge c_1 K^{-3}.
 \end{gathered}}                                                   \tag{58}
$$
这要求真实的局部信息对同时两域分离给出任意接近一的预测概率，发生率仍达到三次幂。

**保护带计数。** 在两个保护带的中间各取一个留有缓冲的大固定倍率子带。两域在这两带的四个实际穿越分量数之和记为 $J_j$，只读 $\mathcal L_j$。有一致的紧尾。这里和下一段用到，开关图中一条穿越路径可在原实图中逐盒补回，全路径留在原范围外加 $O(T_s)$ 内。反向对起点、终点不在任何 $U_x$ 中的原实路，也可逐盒等价替换。故开关图的若干不同穿越分量，在原实图略微内缩的环带中仍给出同样数目的不同穿越。具体地，在每条路径的两端先向中间移动 $O(T_s)$，选两枚不在任一 $U_x$ 内的站作端点，它们的存在由盒间距和 $U_x$ 直径得到。新实路截到再内缩 $O(T_s)$ 的环带，若两个路段在该带内实连通，接回刚选的端点再换回开关，即与原来分离矛盾。取 $b,B$ 足够大可为全部计数保留所需余量。故紧尾由 (28) 得到；同理，对核心带有
$$
           \Pr(\max(N_{D,j},N_{E,j})\ge3)
                      \le C_{b,B} K^{-3-\zeta}.                   \tag{59}
$$

给定核心以外的全部开关及 $\mathcal M$，每域在核心中的条件律，只通过由外围给出的端圈认同而改变。先只按保护带可见的实际路径认同，再恢复由总试验带以外带来的联系。凡可能被进一步认同的类都须连向总试验带以外，因此至多 $J_j$ 个。两图条件权中分量数的改变量总计至多 $J_j$，故归一化后的双向密度比至多为 $2^{2J_j}$，相对于任意两种外围补全也有此界。平均补全，亦得到相对于给定 $\mathcal L_j$ 的同一比较。特别地，在
$$
                    J_j\le N_0,\qquad h_j\le1-a
$$
时，对全部外围补全，至少有一域不到两枚的条件概率之和不小于 $2^{-2N_0}a$。等价地，两域同时成功的条件概率至多为 $1-2^{-2N_0}a$。此论证可先在有限宿主使用有限表。固定 $s,R$ 后自由耗尽，有限局部记录的条件概率在每份有正极限概率的记录上收敛；需要时把阈值 $a$ 缩小一半处理等号。

**对算法的应用。** 在给定 $\mathcal M$ 后，分别抽取 $D,E$ 的开关实现和两个独立的查询算法。由条件独立性，两个查询率的积就是联合查询率。在 (53) 之前的固定图上界先对两张图相乘，再给定所有保护带实值，逐个核心带条件求和，得到
$$
 \delta_x^D\delta_x^E
       \le E\left[(1-c'_K 2^{-2N_0}a)^{N_{\rm 良}}
                                             \mid\mathcal M\right],
$$
其中良层指同时满足上述两个条件者。对没有未定开关的类型，可将查询率一律定义成相应的虚拟上界，即固定其它开关后让算法在判定是否需要该开关时仍把它当作未知。更精确地，为用于 (54)，对每个域取固定图上界按该域开关律的平均；该上界只读各试验带，不读本盒实际值。再对每个域分别取本盒类型上的最大值。两域各次换类型使其它开关的条件律只变固定倍，故所得两个上界 $\widetilde\Delta_x^D,\widetilde\Delta_x^E$ 可用于 (54)，且
$$
 \widetilde\Delta_x^D\widetilde\Delta_x^E
         \le C_\rho E\left[(1-c'_K 2^{-2N_0}a)^{N_{\rm 良}}
                                             \mid\mathcal M\right].
$$
注意保护带的实际值只在估计这个积时才揭示；没有在估计平方和之前冻结所有层的边。

若 (58) 的概率上盖小于 $c_1K^{-3}$，取 $N_0=N_0(K)$ 足够大使 $\Pr(J_j>N_0)\le c_1K^{-3}$。按 (55) 对局部记录计算，取 $c_1$ 足够小有
$\Pr(N_{\rm 良}<\epsilon_K m)\le (K^{-3}/2)^m$。故除去 $\mathcal M$ 中概率至多 $K^{-3m}2^{-m/2}$ 的部分，上述少良层事件在给定 $\mathcal M$ 后的概率至多 $2^{-m/2}$。其余部分的 $\widetilde\Delta_x^D\widetilde\Delta_x^E$ 随 $m$ 指数衰减。用 (54) 再作 (56)–(57) 的求和与吸收，得到严格幂，证明 (58)。

再由 (59) 和 Markov 不等式，若无严格幂，则每个充分大的固定 $K$，任意 $j_0$，均有 $s\ge s_0,j\ge j_0$ 使
$$
 \Pr\!\left\{\Pr\big(N_{D,j}=N_{E,j}=2\mid\mathcal L_j\big)
                    \ge 1-C_{b,B}K^{-\zeta/2}\right\}
                         \ge c_2 K^{-3}.                            \tag{60}
$$
这里取 (58) 中 $a=K^{-\zeta/2}$，再排除条件下第三枚分量的概率大于 $K^{-\zeta/2}$ 者即可。与 (58) 区别在于，(60) 对恰两枚的误差随倍率消失，没有声称固定倍率时它任意接近零。

## 两域总次数至少四的核范数

[夹层接合](even-gap/route.md)与[后序门的平方和](even-gap/wall.md)给出了最近邻的无条件严格幂。以下说明它们也适用于 (1) 的有限程族，并给出 (35) 在整个双副本空间的推论。这里不需要验证 (52) 的充分条件。

取双副本，给定两域和实边后，用独立公平簇号作 Walsh 展开。以 $\mathcal W_{\ge4}(F,H)$ 表只对**两域合计至少四枚**不同簇的公共 Walsh 系数作乘积求和，再对无号记录取期望。$F,H$ 可分别读 $Q_r,Q_R^c$ 中的两份自旋，不限翻号奇偶。两端范数用各自真实的双份边际。存在统一 $\theta>0$，对 $R/r$ 足够大有
$$
 \begin{aligned}
 p_{22}(r,R)&\lesssim (r/R)^{3+\theta},\\
 |\mathcal W_{\ge4}(F,H)|
    &\lesssim (r/R)^{3+\theta}\|F\|_1\|H\|_1,\\
 \|\mathcal W_{\ge4}\|_{\mathfrak S_1(L^2_{\rm 外},L^2_{\rm 内})}
    &\lesssim (r/R)^{3+\theta}.
 \end{aligned}                                                       \tag{61}
$$
同样适用于只选取其中某些双次数 $(j_D,j_E)$ 的形式。例如两个函数在两域各自全翻下均不变时，各自先减去对 $D$ 簇号的平均，再减去对 $E$ 簇号的平均，保留部分的配对就有 (61) 的后两界。

**有限程的夹层接合。** 在[夹层稿 (1)](even-gap/route.md#接线比较)中，两侧厚圈均取宽 $m$，夹层包含两圈之间的站与至少一端在其中的边。取 $u\gg m$ 使两侧没有直接边。对四枚 $E$ 端插入簇号时，同域每条边以 $2K_e$ 展开，异域权为一，零流同域边以 $1-e^{-2K_e}$ 补开。给定实边后，插入的正测度仍是原无号律限制到各簇所含端数为偶的部分。固定四源的完整正流分量之后，所有穿删边的零流项均为一，删图上仍是双份无源律。补开触及删去分量的边只能增加 $E$ 的连接，因而保留指定 $E$ 配对与各项 $D$ 命中仍同向单调。

原稿 (4) 所用局部质量和反向关联分别用[有限程双臂稿 (8)、(6)](finite-thermal.md)。取夹层中部的固定正比例厚壳，要求各端路径从一侧厚圈走到另一侧厚圈，故每条路都含小盒到二倍盒外的局部穿越。所有小盒的尺度在固定参数后均远大于 $m$。原稿 (5) 是[避管估计 (10)](orientation.md#条件记录下的避管)去掉四枚内标的情形。所需边圈权只读两端的厚 $m$ 圈，接线和删点的偶图样比较保持不变。覆盖固定折线的管时将半径增加 $2m$，仍只需 $O_{\delta,L}(\vartheta^{-1})$ 枚半径 $O(\vartheta u)$ 的盒，损失至多
$C_{\delta,L}\vartheta^{2\alpha-1}(1+|\log\vartheta|)$。先选 $\delta,\vartheta$，再增大 $u$ 的下限即可。其余[受限移动及接合 (9)](finite-thermal.md#受限移动与接合)只在完整缓冲内使用。因而对于固定 $\lambda,L$，两域通过划分 $(d_0,e_0)$ 的条件概率至少 $\lambda$ 即给 $(\mathsf1_D,e_0)$ 的统一正下界。

[后序门稿 (2)–(14)](even-gap/wall.md)中，门的非退化表及非严格三次幂直接用[有限程开关比较 (8)、(11)](orientation.md#两域同时接合)。给定两侧后，对外可见的分量仍须横贯其所在一侧的整段环带，因为每条进入夹层的边都在厚圈内着陆。故每域仍只需四个端的划分。局部配分因子、每次改变接线的簇数损失及条件独立性不变。各代环带、门和宏观终端的几何空隙都取大于 $2m$，前序门不读夹层内任何站或触边，中心地址计数与残差交叉项的符号原样成立。坏层概率只用 (31)、两域非严格界、固定缓冲的分离比较及刚证的夹层接合。于是同一小量迭代给出第一式，幂可与 (31) 中的 $\zeta$ 取小。

**核范数。** 固定 (35) 证明中的中间环带记录。每枚能在两端同时出现的全簇至少占用一枚穿越分量，不同全簇占用的分量不同。因此 $\mathcal W_{\ge4}$ 的条件核只可能在
$$
         \{\max(N_D,N_E)\ge3\}\ \cup\ \{N_D=N_E=2\}
$$
上非零。第一项沿用 (36) 及其后的秩上界，第二项的秩至多 $2^4\mathfrak B_2^2$，核的上确界也由绝对常数控制。对后一事件乘 (61) 第一式，再对全部记录平均即得后两式。这里未将簇色投影看作自旋空间上的局部投影。总次数至多三的余项中仍有无号记录及每域一枚时的形状依赖。

## 两处消热的微分增益

以下只在 Lipschitz 临界路径上使用。记 $K_t=\beta_c(J_t)J_t$，$p_t(u)=P_t(1,u)$。假设几乎处处的导数密度
$$
 W_z(t)=\tfrac12\sum_{a}K'_t(a)\,\sigma_z\sigma_{z+a}
$$
满足 $\mathcal L_t(W_z)=0$。取有界固定局部偶函数 $F$，支撑在原点固定邻域，$\lambda(t)=\mathcal L_t(F)$。令边长为 $L$ 的周期盒中 $r=\lfloor c_* L\rfloor$，$c_*>0$ 是充分小的固定数，$B_r=\varepsilon_{re_1}$。以 $\operatorname{Cov}_{t,L}$ 表该周期盒的协方差，设
$$
 \lambda_L(t)=
    \frac{\operatorname{Cov}_{t,L}(F,B_r)}
         {\operatorname{Cov}_{t,L}(\varepsilon_0,B_r)} .
$$
写 $c(u/R)^{d_*}\le p_t(R)/p_t(u)\le C(u/R)^{e_*}$，其中可取 $d_*=1+2\gamma-\omega<5/2$、$e_*=2\alpha+\omega$。则对 $0<\eta\le\omega$，
$$
 \boxed{\quad
 |\lambda_L(t)-\lambda(t)|\le C_F L^{-\omega},\qquad
 |\lambda'_L(t)|\le C_F \sum_{u\le L,\ u\ {\rm 二幂}}
                       u^{3-2\eta} p_t(u)\quad\text{几乎处处}.
       \quad}                                                      \tag{19}
$$
常数可依赖路径的 Lipschitz 上界。第一步将 (3) 传给周期盒，仅需使用给定相同厚层图样时相同的内盒规格。记 $p=p_t$。两枚分离的能量点在周期盒有协方差 $\asymp p(r)^2$，见[周期盒比较](finite.md)。为见近似误差，取 $F-\lambda(t)\varepsilon_0$，将其居中后投影到半径小固定倍 $r$ 的盒外，上盖 $C_F p(r)r^{-\omega}$。同样在 $B_r$ 端付 $C p(r)$，两盒内部条件独立，除以分母即得第一式。于是 $X=F-\lambda_L(t)\varepsilon_0$ 和 $W_z$ 各在任一 $1\le u\le c_* L$ 的外部预测上只付 $C_F p(u)u^{-\eta}$，这里及下文均按周期盒居中，预测半径可改固定倍。

对有限盒的比值求导，
$$
 \lambda'_L(t)\operatorname{Cov}_{t,L}(\varepsilon_0,B_r)
       =\sum_z E_{t,L}\left[X^\circ B_r^\circ W_z^\circ\right],
$$
上标表示减去当前期望。右侧按 $z$ 到最近端的距离加一分二幂层 $u$。

* 若 $u$ 与 $L$ 可比，三个端分别以半径小固定倍 $L$ 条件化，得每项至多 $C_F p(L)^3 L^{-2\eta}$。
* 若 $u\ll r$ 且最近的是原点，将 $X^\circ,W_z^\circ$ 分别投到 $u$ 级的分开小盒外。乘积是局部偶函数，范数至多 $C_F p(u)^2 u^{-2\eta}$。可先消去均值，再按偶预测投到 $r$ 级，付 $C p(r)/p(u)$。另一端 $B_r^\circ$ 另付 $C p(r)$，得到 $C_F p(r)^2 p(u)u^{-2\eta}$。
* 若 $u\ll r$ 且最近的是 $B_r$，合并 $W_z^\circ,B_r^\circ$ 时只省 $u^{-\eta}$，另一端 $X^\circ$ 再省 $r^{-\eta}\le u^{-\eta}$，故得同一上界。两种合并在 $u$ 有界时可直接用原局部乘积。

各层至多 $C u^3$ 个点，除以分母得到 (19)。特别地，取 $0<\eta<\min(\omega,(3-d_*)/2)$ 后，
$$
 |\lambda_L'(t)|\le C_F L^{3-2\eta}p_t(L).
$$
故当 $|t-s|L^{3-\eta}p_s(L)$ 小于某个固定常数时，$|\lambda(t)-\lambda(s)|\lesssim_F L^{-\eta}$。这里使用[周期盒微分 (12)–(14)](finite.md) 控制整个短区间上 $p_t(L)/p_s(L)$，不直接对无限格双臂概率求导。亦可只在 (19) 中使用 $p_t(u)\lesssim u^{-e_*}$，优化 $L$ 即给
$$
            |\lambda(t)-\lambda(s)|
               \lesssim_F |t-s|^{\eta/(3-e_*-\eta)}.
$$
这是消热路径条件下的增益。体积求和中仍有 $3-2\eta$，不能由此推出固定端点的全律一致。

[huang]: https://hexagonmath.org/pdf/2612.02399v2#page=18
[thin-fk]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/box/thin.md

[dss]: https://arxiv.org/abs/2107.09243
[cone]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/cone.md
[strict]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/strict.md
[rank]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/rank.md
[wedge]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/wedge.md
[modulus]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/harnack/modulus.md
[hit]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/core/hit.md
[posterior]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/box/posterior.md
[sector]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/box/sector.md
[signed]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/fk/sector.md
[markov]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/box/markov.md
[message]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/message.md
[even]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/fk/even.md
[join]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/join.md
[domain]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/domain.md
[contraction]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/contraction.md
[reflection]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/reflection.md
[fold]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/fold.md
[annulus]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/annulus.md
[bubble]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/bubble.md
