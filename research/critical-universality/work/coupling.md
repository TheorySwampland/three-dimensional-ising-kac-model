# 由双层压强的逆函数检验跨核全律

## 结论与边界

两层分别取任意固定的核 $i,j$，各自的临界逆温已经吸收入水平键。取独立的零场无限体积自由态 $\sigma,\tau$，对立方格盒 $V$ 定义
$$
 Z^{ij}_V(t)=E\exp\Big(t\sum_{x\in V}\sigma_x\tau_x\Big),\qquad
 F_{ij}(t)=\lim_{V\uparrow\mathbb Z^3}\frac{\log Z^{ij}_V(t)}{|V|},
 \qquad q_{ij}=\left(F_{ij}|_{[0,\infty)}\right)^{-1}.
$$
相同核也取两份独立样本。这里改变的只有同址竖键 $t$，不调水平温度，也不需要找到双层自己的临界线。$F$ 是加键前后的压强差，每站按一层的体积计。

**判据。** 在下节的单层输入下，设 $j$ 为最近邻，$R=1/a$，每层用题定 $p$ 的实际标准差归一。则
$$
 \boxed{\quad X_{i,1/R}\Rightarrow X_{\mathrm{nn}}
 \quad\Longleftrightarrow\quad
 \lim_{u\downarrow0}\frac{q_{ij}(u)^2}{q_{ii}(u)q_{jj}(u)}=1 .\quad}       \tag{1}
$$
此处收敛为全格距 $\mathcal S'$ 场律收敛，同时有全部混合矩收敛。右侧没有 $p$，没有磁指数或振幅，也没有要求先知道另一层存在唯一极限。两层都用一般核时，左侧可改成任意共同格距子列的两个场极限相同。

比值总是至少一，且对充分小 $u$ 有与 $u$ 无关的上界。**尚缺上极限不大于一**。即使 $F_{ii}$ 和 $F_{jj}$ 各自是同指数的渐近纯幂，异核 $F_{ij}$ 的首项仍须控制。下面还证明，若某组共同子列极限首次在 $n$ 阶不同，则其在固定小竖键下的单位物理体积压强亏损至少为 $c\lambda^n$，见 (14)。

已有的[同核双层压强稿][old-pressure]给出同核弱耦合量级。[单窗配分判据][old-window]将全阶矩写为有限窗配分的 Gram 矩阵。[对角配分差稿][old-sinkhorn]研究保持边缘的核缩放和白噪声观测。这里直接用**齐次、无外场、无边缘修正**的热力学压强，关键是 (7) 的面积误差和 (10) 的双层任意边界估计。由此把 [Ding–Song–Sun 推论 1.3][DSS] 和一个可读出原场的白噪声实验接到三条实变量状态方程。末节另给小强度保边缘耦合的反射障碍。

## 单层输入

每层 $i$ 记二点为 $G_i$，尺度函数为 $g_i(r)$，在 $r\le1$ 固定为一。所需前提逐层列出。

* 在 $1\le r\le R$ 上，有 $1/2<\alpha_i<\gamma_i<3/4$ 使
  $$
    c(r/R)^{\gamma_i}\le g_i(R)/g_i(r)\le C(r/R)^{\alpha_i},\qquad
    G_i(x)\asymp g_i(1+|x|)^2.
  $$

* 将一盒外全部钉正时，距外部 $r$ 的单点磁化至多 $C g_i(r)$。把半径 $r$ 盒与半径 $C_0r$ 盒的外部分别收缩为两个自由点，所得二点至多 $1/2$，$C_0$ 固定充分大。前项和后项可以分别用[全尺度泡与正臂][bubble]及[相对混合的接线输入][mix]。允许子集、自由删点及减键，由零场 GKS 上盖回完整图。
* 场律紧，混合矩随子列收敛，各阶矩核无对角接触质量。按格胞常值延拓的二点核，在任意固定有界域的平方上随子列强 $L^2$ 收敛。这部分用[有限程场稿][field]和[奇观测稿][vector]的“先让微观带退出”。后者的分离点等度连续和 $4\gamma_i<3$ 即可给出二点强收敛，无须在这里输入高阶核强收敛。

按上述旧稿的适用范围，这组候选输入覆盖坐标站镜、面对角站镜、坐标键中镜均满足同侧差耦合非负的核，包括格边距离至多二等权核，见[模型范围][model]。这些有限程输入保留旧稿待核状态。最近邻一侧只额外用[最近邻全格距唯一极限][nn]。本稿的压强论证本身不要求尺度协变、共形或面迹 Markov 性。末节反射障碍另注明所需输入。

设
$$
 s_i(R)^2=E\Big(\sum_x p(x/R)\sigma_x\Big)^2,\quad
 Q_{ij}(R)=R^3g_i(R)g_j(R),\quad
 t_{ij,R}(\lambda)=\frac{\lambda R^3}{s_i(R)s_j(R)} .
$$
则 $s_i(R)\asymp R^3g_i(R)$，$t_{ij,R}(\lambda)\asymp\lambda/Q_{ij}(R)$。上界用二点包络和 Schwartz 尾，下界在 $p$ 严格正的一对分离小盒上求和。以下主证明先用整数 $R$。任意实 $R$ 换成整数部分时，两次测试的 Schwartz 差趋零，二点半范数上界及标准差下界给出均方误差趋零。

## 压强的量级

$\log Z_V$ 对不交并超可加，因为竖键的强度非负，指数展开用 GKS。立方平铺和 $0\le\log Z_V(t)\le t|V|$ 给出热力学极限等于所有立方盒每站值的上确界。切开两层水平边界的代价为 $O(|\partial V|)$，故它也等于两层有限自由盒所得的热力学压强增量。由保留所有同址偶次项，$F_{ij}(t)\ge\log\cosh t$。凸性、偶性和 $F(0)=0$ 给出连续严格递增的正支，逆函数存在。

以下为 $t\ge0$。记 $T_B=\sum_{x\in B}\sigma_x\tau_x$，$B$ 边长 $L$。两个独立场的偶矩各用 Wick 上界，两组配对再作 Cauchy，给出
$$
 E T_B^{2m}\le [(2m-1)!!]^2 [C Q_{ij}(L)]^{2m}.
$$
确实单层每个配对平方和分解成 $m$ 份 $\sum_{x,y\in B}G_i(x-y)^2\le C L^6 g_i(L)^4$，依赖 $4\gamma_i<3$。奇矩为零。因 $[(2m-1)!!]^2/(2m)!\le1$，当 $tQ_{ij}(L)\le c$ 时，
$$
             E e^{tT_B}\le1+C(tQ_{ij}(L))^2 .                       \tag{2}
$$
同样适用于自由删边子图。

边长 $R$ 盒的二阶项由宏观分离的点对给出 $E T_B^2\ge c Q_{ij}(R)^2$。上界把全部空间铺成边长 $L$ 的盒，用固定数 $b$ 种颜色保证同色盒距至少 $3C_0 L$。Hölder 后每色竖键变成 $bt$。对同色的盒逐个积分，每一层在给定其它同色盒后，本盒的图样概率至多为原来的常数倍，见下一节的 (5) 或[相对混合][mix]。用 (2) 得 $F_{ij}(t)\le C L^{-3}$，只要 $btQ_{ij}(L)\le c$。固定 $A>0$，取 $L=\lfloor R/m\rfloor$，$m=m(A)$ 足够大，因为
$$
 Q_{ij}(L)/Q_{ij}(R)\le C (L/R)^{3-\gamma_i-\gamma_j}.
$$
故对 $0\le\lambda\le A$、所有充分大 $R$，
$$
 \log(1+c\lambda^2)\le R^3 F_{ij}(t_{ij,R}(\lambda))\le C_A.        \tag{3}
$$
据此
$$
               q_{ij}(R^{-3})\asymp Q_{ij}(R)^{-1}.                 \tag{4}
$$
下界用凸性把 (3) 中一次固定上界压到一以下，上界在二阶下盖中取大常数。上文取同色盒的步骤也可在任意 $\lambda\ge1$ 下给出 $R^3F_{ij}(t_{ij,R}(\lambda))\le C\lambda^{3/(3-\gamma_i-\gamma_j)}$，取 $m\asymp\lambda^{1/(3-\gamma_i-\gamma_j)}$。若 $m>R/2$，直接用 $F(t)\le t$ 和 $g_i(R)^{-1}\le CR^{\gamma_i}$ 即可。

## 薄缓冲的整盒密度比

先在有限铁磁图上取不交站集 $A,B$，两组自旋图样的正联合表为 $P(a,b)$。允许任意外场。令 $d$ 表先去场，再把 $A,B$ 各自收缩为一个自由站所得的二点。则
$$
 0\le\log\frac{P(+,+)P(-,-)}{P(+,-)P(-,+)}
      \le 4\operatorname{artanh}d.                                   \tag{5}
$$
全同号四项就是收缩图两站边际的四个权。边际可写为常数乘 $\exp(Kxy+h x+k y)$。铁磁性给出 $K\ge0$。对收缩图两站再分别加 $-h,-k$ 抵消线性项，截断二点恰为 $\tanh K$，由 [Ding–Song–Sun 推论 1.3][DSS] 至多是零场 $d$。原对数比为 $4K$。

铁磁表的边际仍对数超模，可由两站条件协方差非负逐个二元子表检查。令 $W(a,b)=P(a,b)P(-,-)/[P(a,-)P(-,b)]$，对数超模给 $1\le W\le W(+,+)$。按边缘求和后，$P/(P_A P_B)$ 介于 $W(+,+)^{-2}$ 与 $W(+,+)^2$。同样的常数可用于两个任意非负函数的乘积期望。

在一层临界自由态中取边长 $K R$ 的格盒，$K$ 为正整数。令 $A$ 为其固定相互作用宽度的内侧边界，$B$ 为距该盒至少 $R$ 的任意有限站集。将 $A$ 切为 $N\le C K^2$ 片，每片直径不大于 $R/(4C_0)$。在 (5) 左侧中，把 $A$ 的全负图样逐片改为全正。每步固定其余片，等价于删去它们并施加外场。这一步的交叉差由 (5) 上盖，去场后的接线二点至多 $1/2$，因为可还原删点、用完整小盒和全部远处站集分别接线来上盖。相加后 $\log W(+,+)\le C K^2$。用内侧边界分隔盒内其余站点并取自由耗尽，得到整盒与外部的双向密度比界
$$
           e^{-C K^2}\le \frac{dP_{\mathrm{box},B}}
                  {d(P_{\mathrm{box}}\otimes P_B)}\le e^{C K^2}.     \tag{6}
$$
$C$ 与 $R,K$ 无关，$R$ 只需超过固定微观阈值。两份独立层照样成立。

## 压强的面积误差

令 $B$ 为边长 $K R$ 的盒。在 $0\le\lambda\le A$、$t=t_{ij,R}(\lambda)$ 时有
$$
 0\le R^3 F_{ij}(t)-K^{-3}\log Z^{ij}_B(t)\le C_A/K.                \tag{7}
$$
左侧来自平铺超可加性。右侧以周期 $(K+1)R$ 放置边长 $KR$ 的盒，在盒外不开竖键。每个站被所有整数平移的平均覆盖率为 $\theta=(K/(K+1))^3$。竖键表的对数配分是凸函数，均匀 $t$ 是这些平移表在盒内使用 $t/\theta$ 的平均。在大有限体积先用 Jensen，再把残缺的边盒补齐，GKS 只使上界变大。同一平移内所有盒用 (6) 逐次分离，取大体积极限得
$$
     R^3 F_{ij}(t)\le (K+1)^{-3}
           \big[\log Z^{ij}_B(t/\theta)+ C K^2\big].
$$
$1/\theta\le8$ 且 $1/\theta-1=O(1/K)$，由凸性和 $\log Z^{ij}_B(8t)\le |B|F_{ij}(8t)\le C_A K^3$，把 $t/\theta$ 换回 $t$ 的误差是 $O_A(K^2)$。这证明 (7)。若直接按原格切断水平键，花费会多 $R^2$，不能给这个结论。

**同律方向。** 定义格胞常值场 $\Xi_i(x)=R^3\sigma_{\lfloor Rx\rfloor}/s_i(R)$，两层独立。在 $D=[0,K)^3$ 上，
$$
       Z^{ij}_B(t_{ij,R}(\lambda))
             = E\exp\left(\lambda\int_D\Xi_i\Xi_j\right).
$$
当两层各沿同一格距列有场律极限时，右侧收敛到仅由这两个限制场律决定的数。为证此事，令 $C_i$ 为 $\Xi_i$ 在 $D$ 上的协方差算子，$P_m$ 为 $L^2(D)$ 中由光滑紧支测试组成的一组正交基的前 $m$ 维投影。独立性给出
$$
  E|\langle\Xi_i,\Xi_j\rangle-\langle P_m\Xi_i,P_m\Xi_j\rangle|^2
     \le\|(1-P_m)C_i\|_{\mathrm{HS}}\|(1-P_m)C_j\|_{\mathrm{HS}} .
$$
右侧由二点强收敛可以一致趋零。有限维投影的联合律有极限，故内积的律也有极限。取两倍固定强度，用 (3) 控制指数尾，结论亦允许 $\lambda$ 在紧集内收敛。

据 (7)，沿同一子列 $R^3F_{ij}(t_{ij,R}(\lambda))$ 有极限，它对 $\lambda$ 是非负凸函数，零点为零，正半轴严格递增，由 (3) 下界知其无界。若子列上两场同律，则 $ii,ij,jj$ 三者是同一函数。令 $u=R^{-3}$。由 (4)，
$$
           \lambda_{ij}=q_{ij}(u)s_i(R)s_j(R)/R^3
$$
落在正紧段内，三个 $\lambda$ 的聚点都要使上述函数取值一，故三者之比趋一。代回得到 (1) 右侧。对任意实 $u\downarrow0$，取相邻两整数的负三次幂来夹，逆函数递增、凹且过零，比例误差趋零。

## 压强亏损就是一个白噪声实验的区分率

对任意正 $t_i,t_j$，记
$$
 D(t_i,t_j)=\tfrac12 F_{ii}(t_i)+\tfrac12 F_{jj}(t_j)
                  -F_{ij}(\sqrt{t_it_j}).
$$
取有限盒 $V$，$\gamma_V$ 为各格点独立标准高斯律。设
$$
 p_i(w)=E_{\sigma}\exp\left(\sqrt{t_i}\sum_{x\in V}w_x\sigma_x-
                                      \tfrac12t_i|V|\right),\qquad
 d\rho_i=\frac{p_i^2}{Z^{ii}_V(t_i)}d\gamma_V .
$$
高斯积分给
$$
 \int \sqrt{d\rho_i d\rho_j}
      =\frac{Z^{ij}_V(\sqrt{t_it_j})}
                   {\sqrt{Z^{ii}_V(t_i) Z^{jj}_V(t_j)}},\qquad
 D(t_i,t_j)=\lim_{V\uparrow\mathbb Z^3}\frac{-1}{|V|}
                             \log\int\sqrt{d\rho_i d\rho_j}.         \tag{8}
$$
特别地，$D\ge0$。取 $t_i=q_{ii}(u)$，$t_j=q_{jj}(u)$ 即得 (1) 的比值至少一，上界由 (4) 得到。

$\rho_i$ 下可先从两份 $i$ 场加盒内竖键 $t_i$ 的联合律抽取 $\sigma,\sigma'$，再读
$$
             W_x=N_x+\sqrt{t_i}(\sigma_x+\sigma'_x),
$$
其中 $N$ 是独立标准白噪声。这一抽样律随 $i$ 改变，不视作任何保持原边缘的耦合。以下说明在小竖键下仍可从中辨别出原场。

## 小竖键下任意边界的内区比较

本节为同核双层，略去 $i$，写 $Q(L)=L^3g(L)^2$。取边长 $L$ 的立方盒，两层内部各用原临界水平键，同址竖键由零增到 $t$。对所有 $tQ(L)\le c_0$，若 $z$ 位于居中半盒，全正外部下有
$$
                  m_t(z)\le C g(L).                                 \tag{9}
$$
给出有限图证明。用双层站点作索引，令 $P$ 为两层交换的置换矩阵，$A$ 为两份盒内自由单层二点的块对角矩阵。$G_s$ 表竖键 $s$ 下双层自由零场二点矩阵，$m_s$ 表全正外部的双层磁化列向量。Lebowitz 四点界和 GHS 分别给出逐项微分不等式
$$
           G'_s\le G_s P G_s,\qquad
           m'_s\le G_s P m_s .
$$
第一式来自对一条竖键微分后保留两种交叉配对。第二式用 $\partial_{J_{uv}}m_z\le m_u\operatorname{Cov}(\sigma_z,\sigma_v)+m_v\operatorname{Cov}(\sigma_z,\sigma_u)$，再以零场自由协方差上盖。全正外部在内图上只产生非负场。非负矩阵的微分比较给
$$
       G_s\le (1-sAP)^{-1}A,\qquad
       m_s\le (1-sAP)^{-1}m_0.
$$
右侧恰解相应的等式，$\|AP\|_{\infty\to\infty}\le C Q(L)$，取 $c_0$ 足够小即可在全段比较。

令 $d_y$ 为点 $y$ 距盒外的距离。由全正臂上盖 $m_0(y)\le C g(d_y)$，故
$$
             \|APm_0\|_\infty\le C Q(L)g(L).
$$
事实上求和项至多为
$C g(L)^3 (L/(1+|z-y|))^{2\gamma}(L/d_y)^\gamma$。按最近的面与 $d_y$ 分层，每层的切向和对 $z$ 一致为 $O(L^2)$，因 $2\gamma<2$，余下 $\sum_{d\le L}(L/d)^\gamma=O(L)$。对一阶以后的 Neumann 级数求和，结合内区 $m_0(z)\le C g(L)$ 即证 (9)。此处不积外壁磁化的平方，$2\gamma>1$ 时后者在壁附近会损失幂次。

令 $L=KR$，$f$ 为支撑落在居中半盒的固定光滑紧支物理测试，以盒内某一格点为原点，写
$$
 U(f)=s_i(R)^{-1}\sum_x f(x/R)(\sigma_x+\sigma'_x),\qquad
 \lambda_i=t_i s_i(R)^2/R^3,\qquad
 \phi_{i,R}(f)=E e^{\mathrm i X_{i,1/R}(f)} .
$$
任意外部图样 $\eta$、$|r|\le1$ 及 $t_iQ_{ii}(L)\le c_0$ 时，
$$
 \left|E_{t_i}^{\eta}e^{\mathrm i r U(f)}-\phi_{i,R}(rf)^2\right|
    \le C_f\big(K^{-\alpha_i}+t_iQ_{ii}(L)\big).                    \tag{10}
$$
先不动竖键，比较任意外场边界与双层自由盒。两者均被全正与全负外部按 FKG 夹住，通过各自与全正的单调耦合，各点自旋的平均绝对差至多 $4m_{t_i}(z)$。因此磁窗一次均值误差至多 $C_f g_i(L)/g_i(R)$。再在自由盒中撤去竖键，由 (2) 用双倍强度，密度与一的二次距离至多 $C t_i Q_{ii}(L)$，可直接控制特征函数。最后用零竖键时同样的边界比较从自由盒回到无限体积。

还可将 (10) 左侧的特征函数同时换成任意固定有限个此类磁窗的乘积，右侧换为 $C(K^{-\alpha_i/3}+t_iQ_{ii}(L))$。各窗口在任意固定外部下有一致各阶矩界，因为 [Ding–Song–Sun][DSS] 在任意实场中把截断二点逐项上盖于 $G_{t_i}$。对 $G_{t_i}$ 在 $R$ 大小测试上，零阶项 $A$ 用原二点估计，高阶项核逐点至多
$$
        C t_i\,\max_z\sum_y A(z,y)^2\le C t_i L^3g_i(L)^4
                           \le C g_i(L)^2 .
$$
这里用 $AP$ 的行和及 $A,P$ 对易来求和。由此对任意线性源积分二次导数得到统一中心次高斯界，均值由 (9) 控制。单调耦合后，各窗的一次误差与四阶界插值给二次范数误差 $O(K^{-\alpha_i/3})$，再望远镜并用 Hölder。撤键一步直接用密度的二次距离与乘积二次范数。

## 区分率的下界与逆向证明

在大盒 $V$ 内放置彼此相距至少两个作用半径、边长 $KR$ 的小盒，数目 $N\ge c|V|/(KR)^3$。对两种 $\rho$ 的各自抽样实验，给定这些小盒之外的全部两层自旋，盒内读数彼此独立。若有一个落在 $[-1,1]$ 内的固定局部读数，在 $i$ 的每种边界下比在 $j$ 的每种边界下的均值都大至少 $b>0$，则两类读数的样本平均可以取一个与边界无关的阈值。两类错误概率各至多 $2\exp(-c b^2 N)$，先给定外部作有界变量集中，再积分即可。在该判别事件及其补集分别用 Cauchy，(8) 给出
$$
                    R^3 D(t_i,t_j)\ge c b^2/K^3 .                    \tag{11}
$$
先令 $V$ 趋于全空间。这一步未假定双层热力学态唯一。

现在假定 (1) 右侧，沿任意共同场极限子列令 $R\to\infty$。固定大整数 $H$，取
$$
      u=(HR)^{-3},\qquad t_i=q_{ii}(u),\quad t_j=q_{jj}(u),\quad
      v=\sqrt{t_it_j},\quad w=q_{ij}(u).
$$
由假设 $v/w\to1$。用 $w\ge v$、凸性和 (3)–(4)，得到
$$
 0\le D(t_i,t_j)=F_{ij}(w)-F_{ij}(v)
          \le (1-v/w)[F_{ij}(2w)-F_{ij}(w)]=o(u).                   \tag{12}
$$
记 $\lambda_i=t_i s_i(R)^2/R^3$，$\lambda_j$ 同理。滑动幂给出
$$
      cH^{-3+2\alpha_i}\le\lambda_i\le C H^{-3+2\gamma_i}.
$$
设 $\lambda_*=\max(\lambda_i,\lambda_j)$，$r_i=(\lambda_i/\lambda_*)^{1/2}$，$r_j$ 同理。取任意实 $f\in C_c^\infty$，固定 $K$ 足够大使支撑在居中半盒。小盒内检验
$$
     \cos\left(\frac{1}{R^{3/2}\sqrt{\lambda_*}}
                             \sum_x f(x/R) W_x\right).
$$
由独立高斯噪声，在 $i$ 层给定外部后的均值是共同衰减因子
$\exp(-\sum_x f(x/R)^2/(2R^3\lambda_*))$
乘 $E^{\eta}_{t_i}\cos(r_i U(f))$。该因子在 $H,f$ 固定时有严格正的共同下界。对 $j$ 层同理。由 (10)–(12)，只要 $H$ 相对 $K$ 足够大，
$$
 \limsup_R |\phi_{i,R}(r_i f)^2-\phi_{j,R}(r_j f)^2|
   \le C_f\sum_{l=i,j}\big(K^{-\alpha_l}
                           +C K^{3-2\alpha_l}H^{-3+2\gamma_l}\big). \tag{13}
$$
否则在进一步子列上，两组条件均值有一致正间隔，(11) 与 (12) 矛盾。临界零场令 $\phi$ 为实值，故取余弦不丢失该平方。

对每个 $H$ 先抽 $R$ 的子列使两个 $r$ 收敛，再令 $H\to\infty$ 抽收敛子列得 $r_i^*,r_j^*$，最大值为一。$K$ 未参与两个比率的定义，可以最后趋于无穷大。由 (13)，两极限场乘相应系数后对每个测试的特征函数平方相同。在每条实测试直线上，特征函数在原点附近为正，且由次高斯上界为整函数，因此它们相同。连续性允许把紧支光滑测试延至 Schwartz 测试。$p$ 窗的两份方差均为一，故 $r_i^*=r_j^*=1$。由此得到相同的场律，完成 (1)。常数 $H$ 很大时噪声衰减因子可很小，先固定 $H$ 再取格距极限是必要的。

**固定小强度的定量版。** 沿同一场极限子列，若两个场第一次在 $n$ 阶矩不同，则 $n$ 为偶数，存在 $c,\lambda_0>0$ 使每个 $0<\lambda\le\lambda_0$ 满足
$$
 \liminf_R R^3 D\big(t_{ii,R}(\lambda),t_{jj,R}(\lambda)\big)
                      \ge c\lambda^n .                             \tag{14}
$$
由无接触质量，可以选 $n$ 枚支撑彼此分离的实光滑紧支测试 $f_a$，使相应混合矩差为非零的 $\delta$。取每个模型内两份独立样本的和场，则差为 $2\delta$，因为所有含两个非空真子组的项都匹配。先固定 $K$ 充分大，再选 $\lambda_0$ 充分小，(10) 的乘积版保证对每个大 $R$ 和任意外部，两层各自小盒和场的这一混合矩仍有至少 $|\delta|$ 的定向差。

取有界读数 $\prod_a \sin(R^{-3/2}\sum_x f_a(x/R)W_x)$。各噪声投影独立，积分后得到共同的严格正因子 $\exp(-\sum_{a,x} f_a(x/R)^2/(2R^3))$ 乘 $E\prod_a\sin(\sqrt\lambda U(f_a))$。后一个量等于 $\lambda^{n/2}E\prod_a U(f_a)+O(\lambda^{n/2+1})$，余项对任意外部一致，由 (10) 后的矩界。再减小 $\lambda_0$，(11) 即给 (14)。$c$ 可以依赖所选的两条切线。这个下界不要求知道 $n$ 或 $\delta$ 的先验界。

## 保边缘的反射障碍

以上压强论证绕开了构造联合反射正概率测度的问题。这里额外采用[平面磁迹和面 Markov 性][plane]，给出一种貌似直接的构造为什么失效。取两个独立极限 $X,Y$，$\theta$ 关于 $x_3=0$ 反射，$\mathcal G_0$ 为 $X$ 的平面磁迹。令 $h$ 非负、平滑、紧支、关于 $\theta$ 对称，仅在离平面正距的两个互为反射的小球上非零。取
$$
                     B=\int h(z)X(z)Y(z)\,dz.
$$
这按两份独立场的均方极限定义。二点乘积局部可积，前面 Gram 投影及 (3) 给出任意固定强度的指数矩，也可先在有限格胞上处理。

若一族保边缘耦合相对原独立律的密度满足
$$
       L_\lambda=1+\lambda B+o_{L^2}(\lambda),\qquad\lambda\downarrow0,    \tag{15}
$$
并关于同步反射不变，则所有充分小的正 $\lambda$ 都**不满足**联合反射正性，连两层可加测试 $F(X)+G(Y)$ 也不行。为此取非零非负 $g$ 在负半空间，令
$$
       f(z)=\mathbf1_{z_3>0}h(z)\int E[Y(z)Y(u)]g(u)\,du,\qquad
       F=X(f)-E[X(f)\mid\mathcal G_0].
$$
$F$ 是正半空间的二次可积读数，面迹可从这一侧逼近。由 $X$ 的面 Markov 性，$E[F\theta F]=0$；保边缘使这个零值不变。可加反射正性与反射不变会强迫 $E_{L_\lambda}[F Y(g)]=0$。可是
$$
      E_{L_\lambda}[F Y(g)]=
                   \lambda E[F X(f)]+o(\lambda)
                   =\lambda E F^2+o(\lambda).
$$
这里 $E[F X(z)]=0$ 在负半空间以分布意义成立，故恰得到上述 $f$。选正侧小球半径 $r$ 足够小、球心到面距离固定，二点下盖使 $\|X(f)\|_2\gtrsim r^{-\alpha_i}\|f\|_1$，而给定平面磁迹的预测二次范数至多 $C\|f\|_1$。后者可在原格用全正臂夹住给定远处厚板的单点条件均值，再以有界迹柱函数检验和取极限。于是 $E F^2>0$，出现矛盾。

例如设 $L_\lambda=U(X)V(Y)e^{\lambda B}$，其中 $U,V$ 分别翻号偶、总积分相同为 $m$，并保持两份原边缘。这涵盖[正核缩放][old-sinkhorn]。由 $1/U=E_Y[V\cosh(\lambda B)]$ 及对应反向式，得 $U,V\le m^{-1}$，$m\le1$。Hölder 用 $E U^{3/2},E V^{3/2}\le m^{1/2}$ 给 $1\le m^{2/3}(E e^{3\lambda B})^{1/3}$，故 $m=1+O(\lambda^2)$。对任意固定有限 $s\ge1$，
$$
   \|1/U-m\|_s\le m^{-1}\|\cosh(\lambda B)-1\|_s=O_s(\lambda^2).
$$
所以 $\|U-1\|_s+\|V-1\|_s=O_s(\lambda^2)$，(15) 成立。此障碍在两个核相同时仍成立；它不排除强耦合的奇异极限。

## 未决的标量问题

取 $u\downarrow0$，同时把两个同核双层的压强调到同一增量 $u$。须证明在竖键为这两种竖键的几何平均时，异核双层达到 $u-o(u)$。由 (3)–(4) 可得到 $cu\le F_{ij}(\sqrt{q_{ii}(u)q_{jj}(u)})\le u$，其中 $c>0$ 依赖两枚核。(12) 和凸性表明首项系数达到一等价于 (1)。上述论证没有从单层幂律或各自唯一性推出这个系数。

[old-pressure]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/core/bilayer.md
[old-window]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/core/selection.md
[old-sinkhorn]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/transport/diagonal.md
[bubble]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/bubble.md
[mix]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/fk/mixing.md
[field]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/field.md
[vector]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/vector.md
[model]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/model.md
[plane]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/plane.md
[nn]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Comparator/Unique.lean#L13
[DSS]: https://arxiv.org/pdf/2107.09243#page=2
