# 同址耦合下的一次后验重抽

## 一个单站不等式

下文先用高斯观测证明判据。式 (12)–(18) 再把它化为只读稀疏自旋符号的单方向检验，见[稀疏三值观测](#稀疏三值观测)。

设 $i,j$ 是 $\mathbb Z^3$ 上两个平移不变、立方对称的有限程铁磁 Ising 模型，水平键各自在临界点，正键位移各自生成全格。取[双层压强判据](coupling.md#单层假设)中的三项单层假设。简记其尺度函数为 $g_l$，指数为 $1/2<\alpha_l<\gamma_l<3/4$，$l=i,j$。对固定非零非负 Schwartz 函数 $p$，记
$$
 s_l(R)^2=E_l\Big(\sum_xp(x/R)\sigma_x\Big)^2\asymp R^6g_l(R)^2,
 \qquad X_{l,1/R}(f)=s_l(R)^{-1}\sum_x f(x/R)\sigma_x.
$$
$E_l$ 表该单层零场无限体积自由态的期望。

固定任意 $\lambda>0$，在两层间加齐次同址竖键
$$
            t=\frac{\lambda R^3}{s_i(R)s_j(R)}.
$$
取所得双层模型的零场无限体积自由态 $(\sigma,\tau)$。该态允许有自发有序，两层边缘均可改变。给定 $a,b>0$、$ab=t^2$，在每个格点独立加标准高斯噪声 $N_x$，观测
$$
                W_x=N_x+\sqrt a\,\sigma_x+\sqrt b\,\tau_x .
$$
条件于全部 $W$ 后重新独立抽取一次 $(\sigma',\tau')$。以下期望均包含原样本、噪声及重抽。设
$$
 A=E\sigma_0\sigma'_0,\qquad B=E\tau_0\tau'_0,\qquad
 C=E\sigma_0\tau_0.
$$
对每个 $R$，有唯一的信号分配 $a,b$ 使
$$
                     ab=t^2,\qquad a A=b B .                        \tag{1}
$$
以此分配，$a\asymp R^3/s_i(R)^2$、$b\asymp R^3/s_j(R)^2$、$C\asymp g_i(R)g_j(R)$，且 $a A\ge t C$。

**定理。** 在任意给定的实半径列 $R\to\infty$ 上，下列命题等价。

* 这列的任意共同子列上的两份归一场极限必同律。
* 以下仅含一项重抽的一侧比较在整列成立，
  $$
         \boxed{\quad\limsup_{R\to\infty}
                  \frac{a\,E\sigma_0\sigma'_0}
                       {t\,E\sigma_0\tau_0}\le1 .\quad}             \tag{2}
  $$

当 $j$ 是已有全极限的最近邻模型时，对全体大半径证明 (2) 即给出 $X_{i,1/R}\Rightarrow X_{\mathrm{nn}}$ 及全部混合矩收敛。由[逆压强定理及其单列加强](coupling.md#一次物理尺度的压强误差)，(2) 也等价于 $q_{ij}(R^{-3})^2/[q_{ii}(R^{-3})q_{jj}(R^{-3})]\to1$，其中 $q$ 为双层压强增量的逆函数。

(2) 的每个相关都可以用两枚符号相同的概率表示。交叉项 $C$ 也等于原双层 FK 图同址两点的连通率。此定理把反向压强比较改成一个真实混合模型的单站比较。**尚未证明 (2) 的上界。**

## 条件独立与精确平衡

在给定观测 $W$ 的似然中，同址交叉项为 $-\sqrt{ab}\,\sigma_x\tau_x$，恰消原竖键。故条件后两层独立，分别是外场 $\sqrt a W,\sqrt b W$ 下的原单层 Gibbs 律。无限图上可先对任意有限内区条件于其外自旋写出此规格。由 [Ding–Song–Sun 定理 1.1][DSS]，在任意共同外场下，一个内点的正负边界磁化差不超过零场全正磁化的两倍，即至多 $C g_l(d)$，$d$ 为该点到外界距离。单调耦合排除任何多态，上述解耦的条件律因而唯一。写
$$
 m_i(x)=E[\sigma_x\mid W],\qquad m_j(x)=E[\tau_x\mid W].
$$
则
$$
 A=E m_i(0)^2,\quad B=E m_j(0)^2,\quad C=E m_i(0)m_j(0),\qquad
 J(a,b)=E(\sqrt a m_i(0)-\sqrt b m_j(0))^2=aA+bB-2tC .              \tag{3}
$$
$C\ge\tanh t>0$ 由 GKS 得到。(1) 下 $aA\ge tC$ 也直接成立。

沿 $ab=t^2$ 增大 $a$，$A$ 非减、$B$ 非增。为核对这一点，先在有限盒取自由双层，按上式观测全盒。令 $Z=(\sigma,\tau)$，$M=(\sqrt a I,\sqrt b I)$，点号表示对 $a$ 沿指定曲线求导。对任意 $f(Z)$ 写 $F(w)=E[f\mid W=w]$，$r$ 为 $W$ 对 Lebesgue 测度的密度。直接微分平移的高斯核给出
$$
 \dot r=-\operatorname{div}(rE[\dot M Z\mid W]),\qquad
 \partial_a(rF)=-\operatorname{div}(rE[f\dot M Z\mid W]).
$$
对 $E F(W)^2$ 用分部积分和 $\nabla F=\operatorname{Cov}(f,MZ\mid W)$，得到
$$
       \partial_a E F(W)^2
       = 2E\big[\operatorname{Cov}(f,MZ\mid W)\cdot
                        \operatorname{Cov}(f,\dot M Z\mid W)\big].
$$
取 $f=\sigma_0$，条件独立性令右端恰为
$\sum_x E\operatorname{Cov}(\sigma_0,\sigma_x\mid W)^2$。取 $f=\tau_0$，则为对应第二层平方和乘 $db/da<0$。这里始终固定原双层竖键 $t$。

外场稳定性使 $m_l(0)$ 可由半径 $L$ 内的噪声观测逼近，误差对任意观测取值至多 $C g_l(L)$。固定该盒后，有限体积自由耗尽与高斯积分传递单调性，随后 $L\to\infty$。同样得 $A,B$ 关于 $a$ 连续。$C^2\le AB$ 且 $A,B\le1$，故 $aA$ 严格递增，$bB$ 严格递减，且两端极限保证恰有一个交点。

## 有限多层的局部界

需要一个对任意固定层数 $k$ 的版本。每层 $l$ 有原水平键，允许重复。任意两层间的同址竖键逐点任取，满足
$$
       0\le t_{lm}(x)\le C_0/[R^3g_l(R)g_m(R)],\qquad l\ne m .
$$
在距边界至少 $cR$ 的位置 $x$，两层的相关绝对值至多 $C g_l(R)g_m(R)$。不加其它外场，允许任意外部自旋条件。

这个结论由[双层估计 (2a)–(2b)](coupling.md#双层小盒的一致估计)逐项推广。简述如下。在边长 $L=\lfloor\epsilon R\rfloor$ 的小盒内，$H$ 表竖键的非负对称矩阵，$G$ 表各自由单层二点的块对角矩阵，$D$ 在各层乘以 $g_l(L)$。写
$$
            \theta=\max_{l\ne m,x}L^3g_l(L)g_m(L)t_{lm}(x).
$$
则 $\theta\le C\epsilon^{3-2\max\gamma_l}$。沿 $sH$ 从零到一，Lebowitz 和 GHS 分别把自由二点和正边界磁化上盖于 $(1-H_* )^{-1}G$ 和 $(1-H_* )^{-1}m_0$，$H_*=GH$。由单层二点行和及平方行和，
$$
   \|D^{-1}H_*D\|_{\infty\to\infty}\le C_k\theta,
   \qquad \max_{x,y}|(D^{-1}H_*GD^{-1})_{xy}|\le C_k\theta.
$$
$\|D^{-1}H_*m_0\|_\infty\le C_k\theta$ 由逐面分层求和，使用 $2\gamma_l<2$ 和 $\gamma_m<1$。取 $\epsilon$ 足够小后对级数求和，再用全正磁化和 [Ding–Song–Sun 推论 1.3][DSS] 夹住任意外部下的截断二点，得到所述结论。

以 $c_R=t C$ 表原双层的竖键强度乘其相关。由上述上界及[压强的量级](coupling.md#压强的量级)，
$$
                   c R^{-3}\le c_R\le C_1 R^{-3}.                    \tag{4}
$$
下界可先在大自由盒用 $t$ 倍导数不小于压强增量。各点竖键相关都被无限图的 $C$ 上盖，取热力学极限即可，无需压强可微。

称一组信号强度符合尺度，若 $a s_i(R)^2/R^3$ 和 $b s_j(R)^2/R^3$ 在固定正紧段。对任意这样的分配，在边长 $KR$ 的盒 $D$，实际 $W_D$ 相对独立标准高斯 $\gamma_D$ 的密度 $r_D$ 满足
$$
                   \int r_D^2\,d\gamma_D\le\exp(C K^3).             \tag{5}
$$
事实上令 $U=\sqrt a\,\sigma+\sqrt b\,\tau$。取两份独立的原双层，高斯积分给出左侧为 $E\exp(\sum_{x\in D}U_x U'_x)$。这是四层中增加四类同址竖键的配分比。逐键从零插入，用刚证的相关上盖，费用至多 $C |D|/R^3$。在有限图上先做，再自由耗尽。

取参考分配
$$
              a_0=\lambda R^3/s_i(R)^2,\qquad
              b_0=\lambda R^3/s_j(R)^2 .
$$
此时 $A\le Cg_i(R)^2$、$B\le Cg_j(R)^2$。以第一层为例，先用边长 $R$ 的居中盒，只对本层施加该盒内外场 $\sqrt{a_0}\, W$，取中心的磁化。该函数与完整 $m_i(0)$ 的误差至多 $C g_i(R)$。它是噪声的奇函数，关于所有坐标的欧氏 Lipschitz 常数至多
$$
       \sqrt{a_0}\left(\sum_{x\in D} G_i(x)^2\right)^{1/2}
                        \le C g_i(R)
$$
这里使用了任意场下的截断二点受相应零场二点控制。标准高斯下的四次范数至多 $C g_i(R)$，用 (5) 和 Cauchy 转回实际观测即得。于是 $a_0 A,b_0 B\lesssim R^{-3}$，由 (3)–(4) 两项也都有此量级的下界。沿 $a$ 的单调性说明 (1) 的解符合尺度，且
$$
    aA=bB=\inf_{a'b'=t^2}\max(a'A(a'),b'B(a')).                       \tag{6}
$$

## 同律给出上界

在参考分配下，令 $D$ 为边长 $KR$ 的盒，对原单层定义高斯似然
$$
 p_i(w)=E_i\exp\left(\sqrt{a_0}\sum_{x\in D}w_x\sigma_x
                                      -a_0|D|/2\right)
$$
及对应的 $p_j$。若两份归一场在共同极限上同律，则对任意固定 $K$，
$$
   \|p_i-p_j\|_{L^2(\gamma_D)}\longrightarrow0,\qquad
   \|\nabla p_i-\nabla p_j\|_{L^2(\gamma_D)}\longrightarrow0 .       \tag{7}
$$
第一式的平方是 $Z_D^{ii}(a_0)+Z_D^{jj}(b_0)-2Z_D^{ij}(t)$。它趋零由[有限窗内积的投影逼近](coupling.md#热力学极限的一致近似)给出。证明对 $2a_0,2b_0$ 也成立。第二式用 Hermite 展开，在第 $n$ 阶上，取梯度使平方范数乘 $n$，两强度加倍则乘 $2^n$。

令 $L_l=\log p_l$。由任意场下截断二点上界，
$$
    \sup_w\|\nabla^2 L_l(w)\|_{\mathrm{HS}}^2
       \le t_l^2\sum_{x,y\in D}G_l(x-y)^2\le C_K,
       \qquad (t_i,t_j)=(a_0,b_0).                                  \tag{8}
$$
$\nabla L_l$ 为奇函数。高斯 Poincaré 不等式逐坐标给 $E_{\gamma_D}|\nabla L_l|^2\le C_K$，欧氏范数的 Lipschitz 界给所有固定阶矩上界。同样有 $\operatorname{Var}_{\gamma_D} L_l\le C_K$。由 $E_{\gamma_D}p_l=1$ 和配分的二次范数上界，$\Pr_{\gamma_D}(p_l\ge1/2)\ge c_K$，故 $E_{\gamma_D}L_l$ 不趋于负无穷。于是 $1/p_l$ 在概率上一致有界。利用 (7) 的两式及 (8)，$\nabla L_i-\nabla L_j$ 在高斯概率下按欧氏范数趋零，进而由统一高阶矩在四次范数下趋零。再用 (5)，在实际观测下有
$$
                   E|\nabla L_i(W_D)-\nabla L_j(W_D)|^2=o(1).
$$
在居中边长 $R$ 的内盒，这两个梯度的每个坐标分别等于 $\sqrt{a_0}m_i(x),\sqrt{b_0}m_j(x)$，误差至多 $C R^{-3/2}K^{-\alpha}$，$\alpha=\min_l\alpha_l$，由任意外场稳定性得到。利用平移不变，先送 $R\to\infty$，再送 $K\to\infty$，得 $R^3J(a_0,b_0)\to0$。

(3) 给出 $|\sqrt{a_0A(a_0)}-\sqrt{b_0B(a_0)}|^2\le J(a_0,b_0)$。因而参考分配的两项都等于 $c_R+o(R^{-3})$。由 (4)、(6) 即得平衡分配上的 (2)。

## 任意外场下的似然比较

下面的有限盒引理用于反推。固定 $K$ 与符合尺度的 $a,b$，盒 $D$ 边长 $KR$。允许两份单层在 $D$ 外各有任意不同的实场 $h_i,h_j$，甚至在整格有界或无界，只要求逐点有限。按前述正负边界夹逼，这些场下均有唯一的单层 Gibbs 态。似然 $p_l$ 如 (7) 前定义，但换成这两个加场后的单层律，$t_i=a,t_j=b$。记
$$
   d\rho=\frac{p_i p_j}{\int p_i p_j\,d\gamma_D}\,d\gamma_D,
   \qquad u_l=p_l/\|p_l\|_{L^2(\gamma_D)} .
$$
对任意这样的序列，即使外场和盒维数都改变，也有
$$
         E_\rho|\nabla\log p_i-\nabla\log p_j|^2\longrightarrow0
          \quad\Longrightarrow\quad
          \|u_i-u_j\|_{L^2(\gamma_D)}\longrightarrow0 .              \tag{9}
$$
原似然的二次范数可随外部钉点变大，故需要一个统一的中心化估计。

### 梯度的增长

写 $L_l=\log p_l$，有外场时 (8) 仍成立。此外，对任意 $w,v$，
$$
  |\nabla L_l(w+v)-\nabla L_l(w)|
            \le C_K (1+|v|^{\kappa_l}),\qquad
              \kappa_l=\frac{\gamma_l}{3-\gamma_l}<1.               \tag{10}
$$
这里所有向量用欧氏范数。在每个 $x\in D$ 先只改变 $x$ 的半径 $L\le R$ 邻域内的信号，磁化变化通过截断二点的积分，乘 $\sqrt{t_l}$ 后逐点至多
$$
              t_l\sum_{|y-x|\le L}G_l(x-y)|v_y|.
$$
其余站的变化任意，由正负边界稳定性在每个坐标上至多再付 $C\sqrt{t_l} g_l(L)$。对上式用卷积不等式，得梯度差的欧氏范数至多
$$
         C_K \big[(L/R)^{3-2\gamma_l}|v|+(R/L)^{\gamma_l}\big].
$$
取 $L$ 接近 $R(1+|v|)^{-1/(3-\gamma_l)}$。该数若小于一，直接用 $2\sqrt{t_l|D|}\le C_K R^{\gamma_l}$，得到同一结论。

### 移动高斯中心

取 $z$ 解
$$
        z=E_{v\sim\gamma_D}\,[\nabla L_i(z+v)+\nabla L_j(z+v)] .
$$
有限盒中右端为连续有界映射，Brouwer 定理给解。令
$$
    d_l=E\nabla L_l(z+v),\quad
    H_l(v)=L_l(z+v)-E L_l(z+v)-d_l\cdot v,\quad
    d=(d_i-d_j)/2 .
$$
$H_l$ 与 $\nabla H_l$ 的高斯均值为零。由 (8) 与高斯 Poincaré 不等式，
$E|H_l|^2+E|\nabla H_l|^2\le C_K$。更强地，对每个固定 $p>0$，
$$
              E\exp(p|H_l|+p|\nabla H_l|^2)\le C_{K,p}.             \tag{11}
$$
事实上有高斯概率至少一半的集合使 $|H_l|+|\nabla H_l|\le C_K$。距该集为 $r$ 的一点，沿直线积分 (10)，得到
$|H_l|\le C_K(1+r^{1+\kappa_l})$ 和
$|\nabla H_l|^2\le C_K(1+r^{2\kappa_l})$。到该集的距离是单位 Lipschitz 函数，中位数为零，故有与维数无关的高斯尾。两个幂都严格小于二，这证明 (11)。

### 从梯度到密度

作 $w=z+v$ 后，$\rho$ 相对标准高斯的密度为
$$
                 r(v)=\frac{e^{H_i+H_j}}{E e^{H_i+H_j}}.
$$
因为 $d_i+d_j=z$，线性项恰消。由 (11)，$r,r^{-1}$ 的每个固定阶高斯矩一致有界。令 $\psi=H_i-H_j+2d\cdot v$，则 (9) 的左侧是 $E r |\nabla\psi|^2$。因此
$$
       |2d|=|E\nabla\psi|\le (E r^{-1})^{1/2}(E r |\nabla\psi|^2)^{1/2}
                \longrightarrow0 .
$$
由同一不等式 $E|\nabla\psi|\to0$，结合 (11) 的四阶界得 $E|\nabla\psi|^2\to0$。再用高斯 Poincaré，$E|\psi|^2\to0$。

将 $L^2(\gamma_D)$ 的两个单位向量同时变换为
$u_l(z+v)\exp(-z\cdot v/2-|z|^2/4)$，该变换等距。变换结果依次是 $e^{H_i+d\cdot v}$ 与 $e^{H_j-d\cdot v}$ 的二次范数归一。两指数之差为 $\psi$，(11) 和 $d\to0$ 给这两个正函数的一致四阶界，二次范数都至少为一。于是归一后的距离趋零，完成 (9)。

## 由一次重抽恢复整场

设 (2) 成立。由 (3)–(4)，$R^3J(a,b)\to0$。取边长 $KR$ 的格盒 $D$，给定其外全部 $W$。盒内观测条件密度恰为 (9) 的 $\rho$，其中 $h_i=\sqrt a W$、$h_j=\sqrt b W$ 仅施于盒外。这可以从全观测后验直接核对。给定盒外观测、再给定盒内 $w$ 后，两层为各自加场的独立 Gibbs 态。把 $w$ 换成 $w'$，其相对权重只需乘两份单层的有限支撑指数倾斜，故观测的条件密度相对 $\gamma_D$ 正比于 $p_i p_j$。也可先在有限盒对全部观测做这个计算，再由单层外场下的一致边界稳定性取极限。

$\nabla L_i,\nabla L_j$ 的坐标是完整观测下的 $\sqrt a m_i(x),\sqrt b m_j(x)$。条件梯度差平方积分再平均恰为 $|D|J(a,b)$，故每个固定 $K$ 存在一列外部观测使 (9) 左侧趋零。由 (9) 右侧与[盒内去掉一层的投影估计](coupling.md#盒内只保留一层信号)，对任意固定实紧支光滑 $f$、充分大的固定 $K$，
$$
  \limsup_R |\phi_{i,R}(\sqrt{\lambda_i}f)-\phi_{j,R}(\sqrt{\lambda_j}f)|
          \le C_f K^{-\alpha},\qquad
  \lambda_i= a s_i(R)^2/R^3,\quad \lambda_j=b s_j(R)^2/R^3,
$$
其中 $\phi_{l,R}(f)=E_l e^{\mathrm i X_{l,1/R}(f)}$。简述投影步骤。将 $u_i$ 投影到只读外半圈高斯变量的子空间，范数平方是撤去居中半盒竖键后的自双层配分比，由双层局部界至少为 $e^{-C K^3}$。取该投影的单位化作为两份 $u_l$ 的共同非负乘子。内盒观测在这两个新密度下都只剩一份原单层加标准噪声。乘子可任意改变外围权重，中心磁窗的均值误差仍由全正臂夹在 $O_f(K^{-\alpha})$ 内。两个新密度的归一差在 $K$ 固定时趋零，除去共同噪声的特征函数即可。

让 $K$ 趋于无穷大。沿任一共同极限子列再抽取 $\lambda_i,\lambda_j$ 的正极限，两份极限场乘相应幅度后同律。测试 $p$ 的标准差均为一，故两正极限相同。由 $\lambda_i\lambda_j=\lambda^2$，两者都等于 $\lambda$。这还证明了在 (2) 成立时，平衡分配满足 $a/a_0\to1$、$b/b_0\to1$。同律判据至此得证。

## 稀疏三值观测

最后把 (2) 改为仅用自旋、开边和一次条件重抽的检验。直接给定任意小的正竖键 $t$，写 $\theta=\tanh t$。取 $r\in[\theta,\theta^{-1}]$。当 $r\le1$ 时，在给定原混合双层 $(\sigma,\tau)$ 后，各站独立地以概率
$$
        \frac{\theta}{r}\,
              \frac{1+r\sigma_x\tau_x}{1+\theta\sigma_x\tau_x}        \tag{12}
$$
记录第一层的真实自旋 $\sigma_x$，否则记录零。$r\ge1$ 时交换两层，将 $r$ 换成 $1/r$。$r=1$ 时，只有同号处可非零，记录概率为 $1-e^{-2t}$，即 Edwards–Sokal 竖边的开放概率。

给定整份记录 $Y$ 后，独立重抽两层 $(\widetilde\sigma,\widetilde\tau)$。在 $r\le1$ 时，非零读数所在站第一层被钉为该号，第二层施加 $Y_x\operatorname{artanh}r$ 的外场，$r=1$ 理解为两层钉同一号。其余站没有新场，层间不再有键。$r\ge1$ 时反向。记
$$
 A_r=E\sigma_0\widetilde\sigma_0,\qquad B_r=E\tau_0\widetilde\tau_0.
$$

**离散单站判据。** 有唯一 $r=r(t)$ 满足
$$
                        A_r/r = r B_r .                              \tag{13}
$$
其共同值总是不小于 $C=E\sigma_0\tau_0$。在本文单层假设下，任意共同格距的两场子列极限相同，当且仅当
$$
            \boxed{\quad
             \limsup_{t\downarrow0}\frac{E\sigma_0\widetilde\sigma_0}
                                     {r(t) E\sigma_0\tau_0}\le1 .
                    \quad}                                           \tag{14}
$$
这项检验的定义中没有格距、磁场单位、临界指数或高斯观测。$C$ 是同一个原混合双层的竖向二点，不能替换成开边率。对 $r\le1$，另可先随机选出被记录的站集 $S$，再由这些站上的第一层自旋给定标签。给定 $S$ 而未给定符号时，两层仅在 $S$ 上有强度为 $\operatorname{artanh}r$ 的正竖键。$S$ 的先验 Bernoulli 因子须乘两层配分权，不是独立抽点。

### 单站精确代数

用一对数 $z_i,z_j\in[-1,1]$ 作每站辅助变量，其基准概率律 $\pi$ 同时翻号不变，且 $E_\pi z_i z_j=\theta$。条件于原两枚自旋，辅助变量的密度为
$$
                  \frac{(1+z_i\sigma)(1+z_j\tau)}
                       {1+\theta\sigma\tau}\quad\text{相对 }\pi .
$$
积分为一，且分母吸收了原竖键。对 $r\le1$，取 $\pi$ 在 $(1,r),(-1,-r)$ 各放质量 $\theta/(2r)$，其余放在 $(0,0)$，正好得到 (12)。高斯观测也有这种表示，在实轴上取
$$
 d\pi(w)=
  \frac{e^{-(a+b)/2}}{\cosh t}\cosh(\sqrt a w)\cosh(\sqrt b w)
                                 \,d\gamma_1(w),\qquad
 (z_i,z_j)=(\tanh(\sqrt a w),\tanh(\sqrt b w)).
$$
$ab=t^2$ 直接给出归一性和指定的混合矩。允许逐站使用不同的基准概率律，辅助变量仍在原两层给定后逐站独立。

除一站 $x$ 之外先给定全部观测。先从条件图中去掉 $x$ 的竖键，留下两份独立的单层后验。写
$$
   m=E_i\sigma_x,\qquad n=E_j\tau_x,\qquad
   u=E_i\sigma_0,\qquad L=\operatorname{Cov}_i(\sigma_0,\sigma_x).
$$
这里的均值和协方差均指去键后的后验。$x$ 处没有直接外场，故 $|m|,|n|\le c_*<1$，由两套有限总水平键即可选定常数，允许其它站硬钉。恢复该站观测，$(z_i,z_j)$ 的条件密度为 $(1+z_i m)(1+z_j n)/(1+\theta mn)$，新的第一层原点预测为
$u+z_i L/(1+z_i m)$。平方后取均值，得到
$$
       u^2+\frac{2u L\theta n+L^2 T_i(\pi;m,n)}{1+\theta mn},
       \qquad
       T_i=E_\pi\frac{z_i^2(1+z_j n)}{1+z_i m}.                     \tag{15}
$$
$T_j$ 交换两个指标。因所有其它观测的边缘律不受 $\pi$ 在 $x$ 处取法影响，改变该站观测时只要比较 $T_i,T_j$。这些公式在有限盒为直接消元，在无限图上也可由原双层 DLR 规格及去键后的任意场唯一性取得。硬钉可删点并保留相应外场。

当 $\theta\le r\le1$，
$$
        T_i=\frac{\theta/r-\theta mn}{1-m^2},\qquad
        T_j=\frac{\theta r(1-rmn)}{1-r^2 n^2}.
$$
前者随 $r$ 递减，后者导数的符号由
$1-2rmn+r^2 n^2=(rn-m)^2+1-m^2>0$ 决定。另一段交换指标并换 $1/r$，两个式子在一处连续接合。因此逐站替换使 $A_r$ 非增、$B_r$ 非减。任意远的未替换站可由全正边界上界控制，固定有限站的替换在极限中也给出连续性。更具体地，若两套观测在原点邻域内逐站相同，条件于相同的原两层即可使这些内区观测完全一致。两套预测在原点至多相差 $C g_l(L)$，$L$ 为邻域半径。故有限替换极限对 $r$ 一致。$r=\theta$ 时必定记录整个第一层，$r=\theta^{-1}$ 时必定记录整个第二层。又 $A_r B_r\ge C^2>0$ 由条件独立和 Cauchy 得到，故 (13) 有唯一解，且共同值为
$$
                    \min_r\max(A_r/r,rB_r).                         \tag{16}
$$

### 高斯与稀疏观测的误差

固定 $\lambda$ 与相应的 $t=t(R)$。若高斯分配 $a=t/r,b=tr$ 符合尺度，则
$$
       |A_r-A(a)|=o(g_i(R)^2),\qquad
       |B_r-B(a)|=o(g_j(R)^2).                                      \tag{17}
$$
不要求 $r$ 远离零或无穷大，只需两层的物理强度在正紧段。此时 $a,b\to0$，故 $\theta<r<\theta^{-1}$ 对大 $R$ 成立。

为证明 (17)，在盒内依次替换单站观测。两类基准律都满足
$$
    E_\pi z_i^2=a(1+o(1)),\qquad E_\pi z_j^2=b(1+o(1)).
$$
离散情形等于 $\theta/r,\theta r$，高斯情形用单变量 Taylor 展开及高斯尾，两项误差分别为 $O(a(a+b)),O(b(a+b))$。利用同时翻号对称，
$$
        T_i= E_\pi\frac{z_i^2(1-z_i z_j mn)}{1-z_i^2m^2},
        \qquad
        |T_i-E_\pi z_i^2|\le C E_\pi z_i^2(m^2+n^2).
$$
该界在出现硬钉时也一致。

在上述任意混合替换表中，(15) 所需的 $E(m^2+n^2)=o(1)$，对 $x$ 及已替换站集一致。证明时先取 $x$ 附近固定半径 $L$ 的盒。盒外的场和钉点任意，其对中心均值的影响至多 $C[g_i(L)+g_j(L)]$。盒内离散非零观测的逐点概率至多 $C\max(a,b)$，由 (12) 直接可见。高斯外场的强度也逐点依概率趋零，因 $W$ 是标准高斯加有界偏移。固定盒内所有场都在概率上趋零，删去中心的竖键后单层没有其它相互作用改变，故由有限图连续性及有界性，再送 $L\to\infty$，得所述估计。

任意场下 $0\le L\le G_i(x)$，这里 $L$ 指 (15) 的协方差。把 (15) 在 $|x|_\infty\le KR$ 的各步误差相加，第一层总误差至多
$$
              o(1)a\sum_{|x|_\infty\le KR}G_i(x)^2
                          =o_K(g_i(R)^2).
$$
第二层同理。在该盒外同时替换剩余所有站，耦合相同内区观测，原点预测之差至多 $C g_l(KR)$。故**二次范数**之差除以 $g_l(R)$ 后上极限至多 $C K^{-\alpha_l}$。令 $K\to\infty$，由高斯预测的二次范数上界 $C g_l(R)$ 得 (17)。

在 $r_0=t/a_0$ 处，$A_{r_0}/r_0$、$r_0 B_{r_0}$ 都与 $C$ 可比。用两项的单调性可知 (13) 的解与 $r_0$ 相差至多固定倍数，因而 (17) 也适用于这一解。由 (6)、(16) 分别用另一种观测的最优分配作比较，两项最小值在同一单位下满足
$$
     \left|\min_r\max(A_r/r,r B_r)
         -\frac1t\inf_{a'b'=t^2}\max(a'A(a'),b'B(a'))\right|
                   =o(C).                                          \tag{18}
$$
由 (2) 即得 (14)。最后 $R\mapsto t(R)$ 为连续、严格正且趋零的函数，在任意充分大的半径尾段上都取到全部充分小的正值。严格正只需 $R$ 已大到参考窗截到某个正值。故可把沿 $R\to\infty$ 的判据等价换成沿 $t\downarrow0$ 的判据。

[DSS]: https://arxiv.org/pdf/2107.09243#page=2
