# 相隔两盒的全部零和磁窗平方同时严格正关联

固定任一 $J_t=\mathbf1_{\{|z|_1=1\}}+t\mathbf1_{\{|z|_1=2\}}$，$0\le t\le1$，精确临界点、零场无限体积自由态。本文把[热谱的逐频率正性](thermal-density.md)用于**全尺度的相对响应**。所得常数对磁窗的频率、符号变化、位置数、形状和线性相关程度都一致。通常的偶混合余项乘以磁窗的方差，比较热振幅小的高频测试时该项会损失尺度幂。这里在全部零和系数空间上以热二次型本身作单位。

## 结论及前提

采用[热谱稿](thermal-density.md#输入和结论)所列固定核输入及该稿 (1)。记 $\varepsilon_x=\sigma_x\sigma_{x+e_1}$，$q_s=G(0,\lfloor s\rfloor e_1)$，$g_s=\sqrt{q_s}$，$p_s=P(1,s)$，$d(z)=\mathcal L(\sigma_0\sigma_z)$，$D(s)=d(\lfloor s\rfloor e_1)$。对实有限零和系数 $v$ 令
$$
       V=\sum_x v_x\sigma_x,\qquad
       \mathcal Q(v)=-\mathcal L(V^2)
              =\int |\widehat v(k)|^2 T(k)\,dk,\qquad
       T(k)\asymp s_k^3D(s_k),\quad s_k=1\vee |k|_2^{-1} .
$$
环面取归一化 Haar 测度，$\widehat v=\sum_x v_x e^{-ik\cdot x}$。$\mathcal Q(v)>0$ 对 $v\ne0$ 成立。$D(s)\asymp q_s/p_s$，且 $c(t/s)^\omega\le D(t)/D(s)\le C(t/s)^{1-\omega}$，$t\ge s\ge1$。下文 $\omega>0$ 可取上述幂与[热秩一 (2)](../finite-rank.md#结论)余幂的较小者。

**定理。** 设 $v$ 支于 $Q_s$，$R\ge C_*s$，$H$ 为仅读 $Q_R^c$ 的任意可积函数。那么
$$
 \boxed{\quad
  |\operatorname{Cov}(V^2,H)+\mathcal Q(v)\operatorname{Cov}(\varepsilon_0,H)|
          \le C (s/R)^\omega p_R\,\mathcal Q(v)\, E|H| .
 \quad}                                                             \tag{1}
$$
因此若 $w$ 为另一实有限零和系数，支在 $Q_u(z)$，$|z|_\infty=R\ge C_*(s+u)$，$W=\sum w_x\sigma_x$，则
$$
 \boxed{\quad
  \frac{\operatorname{Cov}(V^2,W^2)}
        {\mathcal Q(v)\mathcal Q(w)\operatorname{Cov}(\varepsilon_0,\varepsilon_z)}
      =1+O\left((s/R)^\omega+(u/R)^\omega\right)
 \quad}                                                             \tag{2}
$$
对所有 $v,w\ne0$ 同时成立。特别地，当 $C_*$ 足够大时，左边为正且在两个正常数间。经典 GKS 不能逐项给这个方向，因为 $v,w$ 必须变号。两窗内的站数都可随尺度任意增长。也允许两侧各取任意数目的这类平方的非负和，热二次型对应求和。常数只依赖固定核及输入常数。这里没有对核路径的一致低频定标作假设。

## 减掉热首项后的全阶差分

取 $H$ 的翻号偶部即可。记 $\Phi_x=\operatorname{Cov}(\varepsilon_x,H)$。先说明
$$
       |\Phi_x-\Phi_0|\le C p_R (s/R)^\omega E|H|
                               \qquad (x\in Q_{5s}).                \tag{3}
$$
将 $\varepsilon_x$ 居中后预测到 $Q_{8s}$ 外。该预测支在固定厚壁上，热荷为一，一致范数至多 $Cp_s$，由[偶预测 (2)](../finite-thermal.md#记号与结论)。对它在原点用热秩一估计，余项为 $C(p_R/p_s)(s/R)^\omega p_s E|H|$。投影到固定厚壁不改热荷，因为 $\mathcal L$ 是和远磁对协方差之比的极限。

令
$$
       K(x,y)=\operatorname{Cov}(\sigma_x\sigma_y,H)-d(y-x)\Phi_0.
$$
对任意预定有限阶的单位步混合差分，$x,y\in Q_{4s}$，$r=1\vee |x-y|_\infty$，有
$$
  |D_x^a D_y^b K(x,y)|
     \le C_{a,b}(s/R)^\omega p_R E|H|\,D(r) r^{-a-b}.              \tag{4}
$$
对于所需阶数可预先增大 $C_*$。事实上 $r$ 大于固定常数时，将 $D_x^a\sigma_x,D_y^b\sigma_y$ 分别预测到自身半径 $r/5$ 以外。两盒不交，预测的乘积保持与 $H$ 的协方差及其热荷。由[高阶差分 (33)](../plane-record.md#高阶差分与整面反射)，乘积的模长至多 $C_{a,b}q_r r^{-a-b}$。于是以 $x$ 为中心应用热秩一估计，余项为
$$
      C_{a,b}(r/R)^\omega p_R D(r) r^{-a-b} E|H|.
$$
该热荷本身至多 $C_{a,b}D(r)r^{-a-b}$。借 (3) 将 $\Phi_x$ 换成 $\Phi_0$，得 (4)。关键在先对两枚磁点各自作差，$\Phi_0$ 始终与被差分的指标无关。小距离直接按有界支撑用同一秩一估计，扩大常数即可。

## 与热二次型匹配的算子估计

记 $A=(s/R)^\omega p_R E|H|$。用光滑截断 $\chi(x/s)\chi(y/s)$ 乘 $K$，其中 $\chi$ 在单位立方上为一，支于两倍立方。再按 $x-y$ 的尺度作光滑二幂分解
$$
 K_r(x,y)=\chi(x/s)\chi(y/s)\psi_r(x-y)K(x,y)
 \qquad (r=1,2,4,\ldots,\ r\le C s).
$$
例如取同一 $\chi$，$\psi_1=\chi$，$\psi_r(z)=\chi(z/r)-\chi(2z/r)$，在截断后取到覆盖 $Q_{4s}$ 即可。令 $L$ 为正的最近邻格点 Laplace 算子，乘子 $\lambda(k)=2\sum_{i=1}^3(1-\cos k_i)\asymp |k|_2^2$。把各块视作 $\ell^2(\mathbb Z^3)$ 上的矩阵，有
$$
 \left\|(1+r^2 L)^2 K_r (1+r^2 L)^2\right\|_{2\to2}
             \le C A\, r^3 D(r).                                  \tag{5}
$$
事实上，左右作用分别为两变量的差分。$L$ 的每项含两个一阶差分，利用差分乘法公式、(4) 及截断各阶导数界，做完差分的矩阵元至多 $CA D(r)$，每行每列至多 $Cr^3$ 项。所需混合阶数各侧至多四，有限平移在大尺度仍保留固定倍分离。若 $r$ 有界则不用差分增益，直接展开。若 $s$ 有界可先按有界盒在各个原矩阵元用 (4)，再展开各算子。行列和界给 (5)。

因此 Plancherel 给
$$
 |\langle v,K_r v\rangle|
   \le C A r^3D(r)\int\frac{|\widehat v(k)|^2}{(1+r^2|k|_2^2)^4}\,dk .
$$
对 $k\ne0$，$r\le s_k$ 部分按 $D$ 增长下界相加，$r>s_k$ 部分按增长上界相加，得到
$$
 \sum_{r\ {\rm 二幂}}\frac{r^3D(r)}{(1+r^2|k|_2^2)^4}
       \le C s_k^3 D(s_k)\le C'T(k).
$$
在 $v$ 的支撑上截断没有改动矩阵，故
$|\langle v,Kv\rangle|\le C A\,\mathcal Q(v)$。零和性使 $-\sum v_xv_y d(y-x)=\mathcal Q(v)$，证得 (1)。这里仅在最后一步启用热谱的逐频率下界。它保证每个频段的误差都可由同一个正型吸收。

## 两侧预测及有号矩阵

由 (1)、$\varepsilon_0$ 的偶预测上界和 $L^1$ 对偶性，
$$
 \|E[V^2-EV^2\mid Q_R^c]\|_\infty\le C p_R\mathcal Q(v).           \tag{6}
$$
将 $W^2-EW^2$ 预测到 $Q_{R/5}(z)$ 外，得到一致范数至多 $C p_R\mathcal Q(w)$ 的厚壁读数。在 (1) 用该读数，得
$$
 \operatorname{Cov}(V^2,W^2)
     =-\mathcal Q(v)\operatorname{Cov}(\varepsilon_0,W^2)
       +O\big((s/R)^\omega p_R^2\mathcal Q(v)\mathcal Q(w)\big).
$$
再将 $\varepsilon_0-E\varepsilon_0$ 预测到 $Q_{R/5}$ 外，一致范数至多 $C p_R$。对 $W$ 侧用 (1)，再借[能量二点 (3)](../finite-thermal.md#记号与结论)给出的 $\operatorname{Cov}(\varepsilon_0,\varepsilon_z)\asymp p_R^2$ 即得 (2)。各次预测都在相对于另一侧严格分离的盒中进行。

更一般地，$M$ 是 $Q_s$ 上的实对称矩阵，$M\mathbf1=0$，写
$$
 Y_M=\sum_{x,y}M_{xy}\sigma_x\sigma_y,\qquad
 B_M=T_s^{1/2} M T_s^{1/2},\qquad
 a_M=\operatorname{Tr}B_M,\quad n_M=\operatorname{Tr}|B_M|,
$$
其中 $T_s$ 是 $\mathbf1^\perp$ 上 $\mathcal Q$ 的正定 Gram 矩阵，所有矩阵运算限制在该子空间。将 $B_M=\sum_i\mu_i u_i u_i^\mathsf T$ 正交谱分解，回代得 $M=\sum_i\mu_i v_i v_i^\mathsf T$，$v_i=T_s^{-1/2}u_i$，$\mathcal Q(v_i)=1$。于是 (1) 的主系数、误差系数中的 $\mathcal Q(v)$ 可分别换成 $a_M,n_M$。两端的结论相应为
$$
 \left|\frac{\operatorname{Cov}(Y_M,Y_N)}
            {\operatorname{Cov}(\varepsilon_0,\varepsilon_z)}
                   -a_M a_N\right|
     \le C\big((s/R)^\omega+(u/R)^\omega\big)n_M n_N.               \tag{7}
$$
$M,N$ 正半定时 $n_M=a_M,n_N=a_N$。若 $a_M=0$，余项只收 $n_M$，没有按矩阵的项数或秩另付代价。

两个热荷都抵消时可以将两个小因子**相乘**。在原读数上作中心化，记 $\mathcal P$、$\mathcal P'$ 分别为投到 $Q_{R/5}^c$、$Q_{R/5}(z)^c$ 的预测。令
$$
 U_M=Y_M-EY_M+a_M(\varepsilon_0-E\varepsilon_0)
$$
并在 $z$ 处同样定义 $U_N$。由 (1) 的矩阵版及对偶性，
$\|\mathcal P U_M\|_\infty\le C p_R(s/R)^\omega n_M$，另一侧类似。两道预测均支在厚壁上，并先后保持乘积的均值，故
$$
       |\operatorname{Cov}(U_M,U_N)|
            \le C p_R^2 (su/R^2)^\omega n_M n_N .                  \tag{8}
$$

## 一端固定一个格点的核

对全平移二体耦合，若要同时估计每个起点处的局部读数，可以用更精细的频率权。设 $W$ 为任意实对称有限程权，$W(0)=0$，支撑在 $Q_s$。令
$$
 \begin{aligned}
  Y_W(x)&=\sum_z W(z)\sigma_x\sigma_{x+z},&
  D_W(k)&=\sum_z W(z)(1-\cos k\cdot z),\\
  a_W&=\int D_W T\,dk=\mathcal L(Y_W(0)),&
  m_W(R)&=\int |D_W(k)|\,T(k)
        \left(\frac{\min(s,s_k)}R\right)^\omega dk .
 \end{aligned}
$$
$R\ge C_*s$。任意外读数 $H$ 如 (1) 有
$$
 \boxed{\quad
  |\operatorname{Cov}(Y_W(0),H)-a_W\Phi_0|
                  \le C p_R E|H|\,m_W(R).
 \quad}                                                             \tag{9}
$$
若 $D_W\ge0$，则 $m_W(R)\le(s/R)^\omega a_W$。所以即使 $W$ 逐键变号，全部这类非零权和远正磁对都有严格正关联。此处无需 $D_W$ 可写成低次数三角多项式的平方和。

证明中固定 $x=0$ 后，(4) 不需要换中心的 (3)，故可把右边的 $(s/R)^\omega$ 换为 $(r/R)^\omega$。将 $K(0,y)$ 乘 $\chi(y/s)$，再按上节的 $\psi_r(y)$ 分解，记各块为 $B_r(y)$。对 $(1+r^2 L)^4 B_r$ 估计一范数，与 (5) 同理得
$$
 |\widehat B_r(k)|\le C p_R E|H|(r/R)^\omega
             r^3D(r)(1+r^2|k|_2^2)^{-4}.
$$
前面的求和再多一个 $r^\omega$ 仍可收敛，上界多 $\min(s,s_k)^\omega$ 倍即可。由于 $K(0,0)=0$，有
$$
 \sum_y W(y)K(0,y)=-\int D_W(k)\sum_r\widehat B_r(k)\,dk ,
$$
从而得 (9)。相同推导还给出 (8) 的改进。写
$U_W(x)=Y_W(x)-EY_W(x)-a_W(\varepsilon_x-E\varepsilon_x)$，则
$$
 |\operatorname{Cov}(U_W(0),U_{W'}(z))|
          \le C p_R^2 m_W(R)m_{W'}(R) ,\qquad |z|_\infty=R          \tag{10}
$$
只要 $R\ge C_*(s+s')$。这里两权可以不同。

若 $H=\sigma_x\sigma_y$ 且 $|x|_\infty,|y|_\infty,|x-y|_\infty\asymp R$，先在两站各自的固定小倍 $R$ 盒内预测，乘积的模长至多 $C q_R$。用 [远磁对 (3)](../finite-thermal.md#记号与结论) 的 $\Phi_0\asymp p_R q_R$，得
$$
 \frac{\operatorname{Cov}(Y_W(0),\sigma_x\sigma_y)}
      {\operatorname{Cov}(\varepsilon_0,\sigma_x\sigma_y)}
            = a_W+O(m_W(R)).                                      \tag{11}
$$
可对任意满足这些距离条件的一族起点逐项相加，热项及误差中的 $\Phi$ 都换成相应正和。常数可另依赖距离比较倍数。若远端改为 $\varepsilon_z$，同式也成立，用居中预测的 $C p_R$ 上界及能量二点即可。

## 精确调温二步核的两个相反响应

写 $A(z)=\mathbf1_{\{|z|_1=1\}}$，$B(z)=\mathbf1_{\{|z|_1=2\}}$。取
$$
 b=d(2e_1)+2d(e_1+e_2)\in(0,8),\qquad
 U=B-bA,\qquad D_U=D_B-bD_A,\qquad a_U=0 .
$$
若采用[临界切向 (15)](../interpolation.md#识别临界切向)的全路径输入，则由[斜率 (18)](../finite-rank.md#热系数的条件负定性)，$(\beta_c(J_t)J_t)'=\beta_c(J_t)U/(1+t b)$。下述固定核计算本身无需对路径求导。目标作用量中对所有平移求和，按无向键另有因子 $1/2$。

给实有限系数 $v$，无须零和。令 $U^v$ 为唯一在原点取零、实对称且
$$
             D_{U^v}(k)=D_U(k)|\widehat v(k)|^2
$$
的有限程权。确实右边是原点消失的偶三角多项式，除常数外的 Fourier 系数取负即可。同样定义 $A^v,B^v$。若 $v$ 支于 $Q_\ell$，三者支于 $Q_{2\ell+2}$。记
$$
 b(v)=a_{B^v}/a_{A^v}\qquad(v\ne0).
$$
则 $U^{\delta_0}=U,\ b(\delta_0)=b$。令 $t_i=1-\cos k_i$，直接按位移求和得
$$
 D_A=2\sum_i t_i,\qquad
 8 D_A-D_B=4\left(\sum_i t_i^2+\sum_{i<j}t_i t_j\right).
$$
所以 $0<b(v)<8$，且 $m_{U^v}(R)\le 8((2\ell+2)/R)^\omega a_{A^v}$。在 (11) 的几何下，
$$
 \frac{\operatorname{Cov}(Y_{U^v}(0),\sigma_x\sigma_y)}
      {\operatorname{Cov}(\varepsilon_0,\sigma_x\sigma_y)}
      =a_{A^v}\big[b(v)-b+O((\ell/R)^\omega)\big].                \tag{12}
$$
对于实际切向 $U$，可在**精确保留总和**的分拆中使两部分都在任意远正对上给有严格下界、符号相反的响应。取 $M>\|D_U\|_\infty$，在穿孔环面及原点以连续值定义两枚有限程权的符号
$$
        D_{U_\pm}=\tfrac12 D_U(1\pm D_U/M).
$$
$U_++U_-=U$，两者跨度至多四，且
$$
        a_{U_\pm}=\pm\frac{1}{2M}\int D_U^2 T\,dk .
$$
右侧积分有限且严格正，因为 $D_U$ 非零，在原点消失二阶。于是 (11) 给这两个部分的相反严格符号，大小都与 $p_R q_R$ 可比。根的位置在任意满足固定分离的集合内求和后仍成立。

还有一族支撑增长的分拆。固定非负光滑函数 $\varphi$ 支在开单位立方内，积分非零。对足够大的 $\ell$ 写
$$
 v_x=\varphi(x/\ell)\big/\sum_z\varphi(z/\ell),\qquad
 w_x=(-1)^{x_1+x_2+x_3}v_x .
$$
则有
$$
 \begin{array}{ll}
    a_{A^v}\asymp D(\ell)/\ell^2, &8-b(v)\asymp\ell^{-2},\\
    a_{A^w}\asymp\ell^{-3},        &b(w)\asymp\ell^{-2}.
 \end{array}                                                       \tag{13}
$$
确实 $\widehat v$ 在 $|k|_2\le c/\ell$ 上模长至少 $1/2$，且任意固定 $N$ 有 $|\widehat v|\le C_N(1+\ell |k|_2)^{-N}$，由逐格差分求和即得。对 $j=1,2$，
$\int |k|_2^{2j}|\widehat v|^2 T\,dk\asymp \ell^{-2j}D(\ell)$。下界取 $|k|_2\asymp c/\ell$，上界把 $|k|_2\le1/\ell$ 用 $D$ 增长上界求和，外面用快速衰减。借上述符号恒等式得第一行。对 $w$ 将频率平移到 $(\pi,\pi,\pi)$ 附近，$T,D_A$ 在那里与一可比，$D_B$ 与至该点距离的平方可比。离开该邻域后，$D_A T,D_B T$ 的可积性及快速衰减给任意幂小余项。得第二行。

所以 (12) 中 $v,w$ 两个滤过的切向在 $R\ge C_*\ell$ 时已给出统一相反的严格符号。在 $U=U^v+(U-U^v)$ 分拆里，前一项有正号，后一项由 (11) 有
$$
 \frac{\operatorname{Cov}(Y_{U-U^v}(0),\sigma_x\sigma_y)}
      {\operatorname{Cov}(\varepsilon_0,\sigma_x\sigma_y)}
       =-a_{U^v}+O\left(R^{-\omega}
                         +(\ell/R)^\omega a_{A^v}\right).
$$
故 $\ell\to\infty$ 且 $R^{-\omega}=o(D(\ell)/\ell^2)$ 时后一项严格负。这里 (13) 的 $v,w$ 只是选定频带的测试，不能把两者直接相加当作完整切向。

## 范围

(1)、(2)、(7)–(11) 控制全体所列二次测试，(12)–(13) 说明实际二步核的不同频率在远处响应上怎样抵消。回到完整固定切向，(11) 只能给 $O(p_R q_R R^{-\omega})$ 的逐点上界。按 $R^3$ 个位置相加、除以磁二点单位后，所得 $O(R^{3-\omega}p_R)$ 尚无趋零保证。(8)、(10) 利用两端消热各取得一次增益，仍未证明严格大于三的衰减或跨核同律。
