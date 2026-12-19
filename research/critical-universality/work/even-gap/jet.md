# 任意阶平移差的原格端点与合法位置的二次项

## 结论

设 $x=r/R$，$P(r,R)\asymp k$ 为[原题](proof.md)的双臂量，$e$ 为单份热能量。写 $\mathscr C$ 为含独立变号的立方群平均，$\tau_z$ 为平移。对整数 $j\ge1$，记 $\mathcal T_j$ 为常数和下列局部函数的实线性张成
$$
       \mathscr C\prod_{a=1}^j(\tau_{z_a}-1)F ,
       \qquad z_a\in\mathbb Z^3,\quad F\text{ 翻号偶}.
$$
只要求最后的组合支于题设内盒，不限制生成元的支撑、个数和系数。令 $d=2\lceil j/2\rceil$。有
$$
 \boxed{\displaystyle
 \sup_{f\in\mathcal T_j,\ \|f\|_2,\|h\|_2\le1}
 \left|K(f,h)-K(f,h_0)K(f_0,h)/k\right|
                \asymp_j x^d P(r,R) .}                         \tag{1}
$$
$f,h$ 仍满足原题的支撑和对称性限制。上界对 $L^1$ 单位球也成立，且未扣参考时同样成立。这里保留原格 $P$，不假定它与 $x^e$ 只差有界倍数。特别地，任意阶自旋多项式的单次平移差都达到 $x^2P$ 上盖，允许取每个 $q<e+2$ 的纯幂。还有一项有限秩改进。对 $j=1$，存在一条实线性条件，满足时上界为 $C x^{2+\delta}P$，$\delta>0$ 不依赖测试。下文给出该条件。

对 [pointwise.md](pointwise.md#结果) 的固定锚定位实验，$D_{H,V}(z)$ 是给定无号局部形状 $H$ 和全部外端无号资料 $V$ 后合法位置的概率与先验条件概率 $K_H(z)$ 之比。则几乎处处
$$
 \boxed{\displaystyle
 \inf_{\deg Q\le m}\max_{z\in A_H}
     |D_{H,V}(z)-Q(z/r)|\le C_m x^{2\lceil(m+1)/2\rceil},
                       \qquad m=0,1,\ldots .}                  \tag{2}
$$
特别是 $\max|D_{H,V}-1|\le C x^2$，二次近似误差为 $O(x^4)$。还存在一致有界的向量 $u(H)$ 和实数 $b(V)$，使
$$
 \boxed{\displaystyle
 D_{H,V}(z)=1+x^2 b(V)
   \left(|z/r+u(H)|^2-\sum_{w\in A_H}K_H(w)|w/r+u(H)|^2\right)
                 +O(x^{2+\delta}) .}                            \tag{3}
$$
两系数可依赖各自端点和尺度，$b(V)$ 可只依赖外端及其尺度。二次项的 Hessian 必为标量矩阵，且其系数与内端图样解耦。式 (2) 在二次逼近时允许一般二次式，式 (3) 只保留特殊形式的首项，二者的误差阶不同。常数依赖最近邻输入、固定缓冲几何及阶数。所有结论在尺度和倍率充分大时成立，(2)–(3) 的常数不依赖合法点数、先验、锚间距和图样概率。

## 商上的范数

这里采用 [bootstrap.md (21)–(26)](../bootstrap.md#最近邻的局部函数商) 的有限截止商、[该文 (58)–(60) 的密度空间论证](../bootstrap.md#有号泛函的最高层)、[分离球面逼近](../overlap.md#从格球面到球面芽)以及[单镜下界和热梯度单重性](../stress.md#热梯度的单重性)。只用已有最近邻输入。对全体居中翻号偶函数，记 $J_a$ 为保留至能量 $a$（含等号）的商映射，商为 $\mathcal Q_a$。$\Sigma_s$ 为欧氏格球外站边界，$B_s$ 包含边界，$T_s f=\mathbb E[f\mid\Sigma_s]$。把 $\mathcal Q_a^*$ 在 $B_s$ 内的密度空间记为 $V_a(s)$，置
$$
      |q|_{s,a}=\min\{\|f\|_2:J_a f=q,\ \operatorname{supp} f\subset B_s\}.
$$
$s$ 充分大时定义在全商上，因为可固定一组局部代表。$V_a(s)$ 的密度只读 $\Sigma_s$。事实上 $f-T_s f$ 在一切更大分隔球的预测为零。故对 $B_s$ 内的 $f$ 有
$$
     |J_a f|_{s,a}=\|\operatorname{proj}_{V_a(s)}T_s f\|_2.      \tag{4}
$$
若 $a<q<a_+$，$a_+$ 为高于 $a$ 的下一能量，则对 $J_a f=0$、$f$ 只读 $\Sigma_s$，
$$
              \|T_t f\|_2\le C_q(s/t)^q\|f\|_2\qquad(t\ge s).
                                                                    \tag{5}
$$
这是 [translation.md (3)](translation.md#证明) 中的图估计，首尾不足固定倍率时用收缩。它对全偶商适用。

说明下文用到的两个密度事实。记 $\ell$ 为非零热泛函，张成 $\mathcal Q_e^*$，$M_s$ 为其密度的二次范数。则 $M_s$ 递增，$M_{cs}/M_s\to c^e$，尤其
$$
              M_t/M_s\le C_\epsilon(t/s)^{e+\epsilon}\quad(t\ge s\gg1).
                                                                    \tag{6}
$$
其次，有限截止 $a$ 下，若 $f_s$ 来自有限组单位球内固定紧支光滑磁窗多项式，以格尺度 $s$ 离散化和居中，则 $|J_a f_s|_{s,a}$ 趋于其连续径向态在 $(0,a]$ 上的投影范数。有限组的 Gram 矩阵也收敛，允许窗位移除以 $s$ 后收敛。

为避免把三以下立方谱的假设带到较高截止，这里重述推广理由。商坐标的图估计 (25) 从球内固定比例处开始，给任意对偶元的密度在 $B_t$ 的范数至多为在 $B_s$ 的 $C_\epsilon(t/s)^{a+\epsilon}$ 倍，正如该稿 (60)，此步只用有限截止。取 $V_a(s)$ 的任意正交归一基，在所有 $2^i s$ 上用同一批泛函的密度，按球面逼近取弱极限 $w_i$。分隔球面的强预测给 $w_i=2^{-H}w_{i+1}$ 并保留各层范数和内积。增长界排除 $w_0$ 中高于 $a$ 的任何能量。维数等于连续截止重数，故极限基张满全部低层。与内端固定窗配对即得所需 Gram 极限。对 $a=e$ 用任意两张固定比例的球面，只有单重热层，由密度向内相接得范数比极限，固定倍率迭代得 (6)。

下面有一个便利的比较
$$
                     M_r/M_R\asymp P(r,R).                      \tag{7}
$$
先证一般的传递步骤。设 $f$ 在 $B_s$ 内且 $D_t=\|T_t f\|_2$，某个整数 $d\ge0$ 满足 $a=e+d$ 及
$$
  |J_a f|_{t,a}\le A(s/t)^d M_s/M_t\quad(t\ge s),\qquad D_s\le A.
$$
则
$$
                 D_t\le C_d A(s/t)^d M_s/M_t .                   \tag{8}
$$
把 $T_t f$ 在 (4) 中正交分解，正交余项属于零类。由 (5) 在固定大倍率 $B$ 得
$$
                D_{Bt}\le |J_a f|_{t,a}+C_q B^{-q} D_t .
$$
除以 $(s/(Bt))^d M_s/M_{Bt}$，用 (6) 及 $e+d+\epsilon<q$，取 $B$ 充分大，使递推系数小于 $1/2$ 即得。非整倍率由嵌套收缩及 (6) 处理。

$d=0$ 时 $|J_e f|_{t,e}=|\ell(f)|/M_t$，可用 $A=D_s$。把两枚参考平方分别居中，预测到半径固定倍 $r$ 和小固定倍 $R$ 的两球面，范数有界，故 $P(r,R)\asymp k\lesssim M_r/M_R$。反向取热密度除以 $M_R$ 作为外球面单位向量，它向内球面预测的范数恰为 $M_r/M_R$。其属于立方不变去真空偶空间，故由[该空间的第一奇异值比较](transfer.md#与原问题的比较)得 (7)。

## 最高次平移的精确像

在 $\mathcal Q_a$ 上设 $L_i=\log S_{e_i}$，$S_z J_a f=J_a\tau_z f$。这里的 $e_i$ 是格坐标向量。由幺幂性，对数为有限和，各截止相容，且
$$
          S_z=\exp(z\cdot L),\qquad \deg S_z\le\lfloor a-e\rfloor .
$$
取 $a=e+d$，$d\ge1$。若 $\ell(f)=0$，固定 $f$ 后 $\|T_s f\|_2=O_f(s^{-e-\gamma})$，$\gamma>0$ 可由首层间隙取得。在平移后中心用此界，再预测至原中心半径 $C(1+|z|)$，代入 [bootstrap.md (22)](../bootstrap.md#最近邻的局部函数商)，有 $\|S_z J_a f\|\le C_{f,\epsilon}(1+|z|)^{d-\gamma+\epsilon}$。故次数至多 $d-1$。因而存在与 $f$ 无关的向量 $U_\alpha\in\mathcal Q_{e+d}$，
$$
       L^\alpha J_{e+d} f=\ell(f)U_\alpha,\qquad |\alpha|=d .      \tag{9}
$$
断言这些向量独立，且对任意实系数 $c_\alpha$，
$$
       \left|\sum_{|\alpha|=d} c_\alpha U_\alpha\right|_{s,e+d}
                     \asymp_d \frac{\|c\|_2}{s^d M_s}.             \tag{10}
$$

取居中格读数 $A_s$ 为两枚小的非负非零光滑磁窗的乘积再作立方平均，按 $s$ 作磁单位归一。两窗分离，支在半径 $s/8$ 内。热三点系数严格正，故 (4) 的极限给 $|\ell(A_s)|\asymp M_s$。取 $l=\lfloor s/(8d)\rfloor$，令
$$
      B_{s,\alpha}=\prod_i(\tau_{l e_i}-1)^{\alpha_i} A_s.
$$
在商内次数最多 $d$，故 $J_{e+d}B_{s,\alpha}=l^d\ell(A_s)U_\alpha$，没有误差。另一方面在连续极限，平移对球内态的有限能量投影由 $\exp(z\cdot P)$ 作用，$P_i$ 为共形平移生成元。这也可直接将每个有限层配对按共同平移求导，降能算子 $K_i=P_i^*$ 的反复作用使 Taylor 级数截断。差分消除低于 $d$ 的次数，能量不超过 $e+d$ 的投影恰为
$$
             (8d)^{-d}\langle\varepsilon,A\rangle
                                      P^\alpha\varepsilon .
$$
$\varepsilon$ 是热单位向量，$A$ 是相应连续径向态。各 $P^\alpha\varepsilon$ 独立。事实上若齐次多项式 $p$ 满足 $p(P)\varepsilon=0$，则 $p(\partial)|y|^{-2e}$ 在 $y\ne0$ 处恒零。将 $p$ 写为 $\sum_b |z|^{2b}h_{d-2b}(z)$，$h_m$ 为调和齐次多项式。每次 Laplace 作用于 $|y|^{-u}$ 的系数是 $u(u-1)$，随后 $h_m(\partial)$ 给出系数 $(-1)^m u'(u'+2)\cdots(u'+2m-2)$ 乘 $h_m(y)|y|^{-u'-2m}$，其中 $u'=2e+2b$。各系数非零且球谐次数互异，故 $p=0$。由 Gram 收敛得 (10)。若有同能量的其它原初态，该论证仍有效。

令 $\mathcal U_d$ 是这些 $U_\alpha$ 的张成。它等同于次数 $d$ 的齐次多项式表示，记 $U(p)=\sum p_\alpha U_\alpha$。对任意 $J_{e+d} f\in\mathcal U_d$ 的局部偶读数，由 (10) 对两个半径相除、(4) 和 (8) 得
$$
          \|T_t f\|_2\le C_d(s/t)^d (M_s/M_t)\|T_s f\|_2 ,
               \qquad f\text{ 支在 }B_s,\quad t\ge s.             \tag{11}
$$
若 $J_{e+d} f=0$，(5) 和 (6) 将右侧进一步乘上 $C(s/t)^\delta$，取足够小的 $\delta>0$。

## 奇数次差分为何也进下一层

由 [stress.md (29)、(36)](../stress.md#热梯度的单重性)，空间点反演奇、翻号偶部分的最低层恰为 $P_i\varepsilon$ 三维。确实各坐标镜射可同时对角化，点反演奇至少有一张镜射反号。故 $J_{e+1}$ 的点反演奇部分恰由 (9) 的三个 $U_{e_i}$ 张成，记为 $U^{(1)}_i$。对任何居中翻号偶 $F$ 定义实向量 $p(F)$，
$$
         J_{e+1}F^-=\sum_i p_i(F) U^{(1)}_i,\qquad
         F^-=(F-\mathcal I F)/2 ,
$$
其中 $\mathcal I$ 是空间点反演。由 (10)，$|p(F)|\le C s M_s\|T_s F\|_2$。这个定义给出精确平移律 $p(\tau_z F)=p(F)+z\ell(F)$。

在 $\mathcal Q_{e+d}$ 上取 $d\ge2$，若 $F^-$ 还有 $p(F)=0$，则平移次数至多 $d-2$。证明与 (9) 前相同，改用 $e+1$ 以上的严格间隙。故对 $|\alpha|=d-1$，
$$
      L^\alpha J_{e+d}F^-=\sum_i p_i(F)U_{\alpha+e_i}.             \tag{12}
$$
具体地，选一枚固定 $G$ 满足 $\ell(G)=1$，用 $(\tau_{e_i}-\tau_{-e_i})G/2$ 的点反演奇部来代表 $U^{(1)}_i$，可先将 $G$ 作立方平均。减去这些代表后前述次数界适用，而 $L^\alpha$ 乘 $\sinh L_i$ 后只有 $L^{\alpha+e_i}$ 留下。

对 $\mathcal T_j$ 的任一生成元，在截止 $e+d$ 后只存次数至少 $j$ 的项。$j=d$ 时用 (9)。$j=d-1$ 时 $d-1$ 为奇，立方平均消去输入点反演偶部的 $d-1$ 次项，奇部适用 (12)。得到
$$
       J_{e+d}\mathcal T_j=\mathscr C\mathcal U_d .                \tag{13}
$$
反向包含由 $B_{s,\alpha}$ 给出。特别 $j=1$ 的像仅一维，取 $U_*=(U_{2e_1}+U_{2e_2}+U_{2e_3})/6$，则
$$
  J_{e+2}\mathscr C(\tau_z-1)F
       =\big(2z\cdot p(F)+|z|^2\ell(F)\big)U_* .                  \tag{14}
$$
对任一生成元表示，把括号按同一系数相加为零，就是开头的那条线性条件。由 $U_*\ne0$，它不依赖表示。

## 原题两端

由 (11)、(13)、(7)，先后在固定倍 $r$ 及小固定倍 $R$ 的球面用分离密度上盖作 $L^1$ 到 $L^2$ 预测，即得未扣参考的上界。在此及以下所有读数先居中，代价至多二。参考项用相同几何和 $|K(f_0,h)|\le CP(r,R)\|h\|_1$，得到 (1) 的上界。式 (14) 的系数为零时用 (11) 后的提高。

下界取 $s=\lfloor r\rfloor$，$f$ 为对应 $p(z)=|z|^d$ 的 $\sum_\alpha p_\alpha B_{s,\alpha}$ 作立方平均。它支在 $Q_r$，二次范数有统一上界。取 $t=2R$，设 $v,w$ 分别为 $T_t f,T_t f_0$ 到 $V_{e+d}(t)$ 的正交投影。由 (10) 和 (7)，$\|v\|_2\asymp x^dP(r,R)$；且 $v\perp V_e(t)$，因 $\ell(f)=0$。而
$$
          \|w\|_2\lesssim P(r,R),\qquad
          \|\operatorname{proj}_{V_e(t)}w\|_2
                         =|\ell(f_0)|/M_t\asymp P(r,R).
$$
前者用 (8) 的 $d=0$ 情形，后者用 $|\ell(f_0)|\asymp M_r$，将参考平方在半径 $10r$ 的球上用 (4) 的热极限即可。指示窗可用光滑窗逼近，误差由二点可积上盖与 Wick 四点界在二次范数控制。故 $v$ 在 $w^\perp$ 上的投影仍保留固定正比例范数。将该投影归一为 $h$，它只读 $\Sigma_t\subset Q_R^c$，满足两种对称性且 $K(f_0,h)=0$。这给 (1) 下界。

## 两份居中项的代价

沿用 [pointwise.md 的固定记录带号列](pointwise.md#固定记录的带号列)。内端未平移时用 $F$，$X_z=\mathscr C\tau_z F$，外端有限柱分箱用 $Y$。它们各自在两份分别翻号下不变、交换反号。写 $I g=(g(\sigma)-g(\tau))/\sqrt2$，$f=I^*F$，$F=If+F^{(2)}$，其中 $F^{(2)}$ 两份都去真空。半径 $s=C_0 r,\ t=R/C_0$ 取固定大缓冲，波浪表示在本端预测到相应的两份球面。令 $m_z,n$ 为 [uniform.md (1)](uniform.md#四组权) 中两端的必要臂质量，内端可在立方平均前算。为免混淆，内端 $m_z$ 使用固定倍 $r$ 的支撑盒，其外侧臂检测半径为该盒半径的三倍，外端类似。该比较及同稿 (3) 上界给
$$
   A_z=\mathbb E[X_zY]\asymp P(r,R)m_z n,\qquad
   \|\widetilde X_z\|_2\le C m_z,\quad
   \|\widetilde Y\|_2\le C n .                                    \tag{15}
$$
而且 $\|T_{s'}f\|_2\le C m_z$ 对稍大的固定倍 $s'$ 成立。的确，在平均前对 $\tau_z F$ 的预测也有该上界，因 [uniform.md](uniform.md) 的正权并无对称性要求。再平移回去并包入更大球，使用收缩及单份真空分解。下文固定相应缓冲，必要时将 $s$ 加大一次。这里 $m_z$ 始终按同一个未改变的支撑盒规格计算。

若 $\sum_z c_z z^\alpha=0$ 对 $|\alpha|<j$ 成立，置
$Z=\sum_z c_z X_z$，仍令 $d=2\lceil j/2\rceil$。有
$$
    \big\|T_t^{\otimes2} Z^{(2)}\big\|_2
              \le C_d x^{d+2e-2\epsilon}\|\widetilde Z^{(2)}\|_2,
                      \qquad 0<\epsilon<1/4 .                     \tag{16}
$$
这里 $T_t^{\otimes2}$ 指双份条件预测。取 $K_0$ 为 $\Sigma_s$ 上整个居中翻号偶空间，取 $K_i=\ker J_{e+i-\epsilon}$，$1\le i\le d$。令 $E_i=K_i\ominus K_{i+1}$ 对 $0\le i<d$，$E_d=K_d$。在 $E_i$ 上的传递范数至多 $C x^{e+i-\epsilon}$，由 (5) 及 $i=0$ 时的 (8) 得出。

对 $i+l<d$，将 $\widetilde Z^{(2)}$ 投到 $E_i\otimes E_l$ 结果为零。只需在原始 $Z^{(2)}$ 上验证 $J_{e+i+1-\epsilon}\otimes J_{e+l+1-\epsilon}$ 为零，因为球面预测不改商。把 $F^{(2)}$ 拆为有限个居中偶简单张量后，两份共同平移给次数最多 $i+l$ 的多项式。若次数小于 $j$，已由系数消去。唯一还要检查的是 $j=d-1=i+l$ 为奇数。两份输入各取点反演奇偶。若至少一份为奇，其平移次数由该扇区谱底 $e+1$ 降低至少一次，这是对固定输入在 (9) 前的增长论证。若都为偶，最高奇次项被立方平均消去。故只余 $i+l\ge d$ 的块，逐块估计得 (16)。

单份项在商内次数至少 $j$，同 (13) 的证明给 $J_{e+d} I^* Z\in\mathscr C\mathcal U_d$。由 (11)、(16) 和 (6) 得
$$
      |\mathbb E[ZY]|\le C_d x^d P(r,R)
                                   \|\widetilde Z\|_2\|\widetilde Y\|_2 .
                                                                    \tag{17}
$$
取两位置之差，(15) 给 $|A_z-A_w|\le Cx^2(A_z+A_w)$。有一项正时所有合法项均正且可比。按 $K_H$ 平均，记 $\bar A=\sum K_H(z) A_z$，则 $D(z)=A_z/\bar A$。再对 $j=m+1$ 的任意消矩系数使用 (17)，得 $|\sum c_z D(z)|\le C_m x^d\sum|c_z|$，有限表上的 $\ell^1$ 与 $\ell^\infty$ 对偶给 (2)。

## 两端分离的二次项

固定两枚与所有尺度无关的居中局部偶立方读数 $G,W$，使 $\ell(G)=1$，$J_{e+2}W=U_*$。后者可用 (14) 取 $W=\mathscr C(\tau_{e_1}-1)G$。设置
$$
       a_Y=\mathbb E[(IG)Y],\qquad c_Y=\mathbb E[(IW)Y].
$$
由 (8)、(11) 对固定起点半径有
$$
       |a_Y|\le Cn/M_R,\qquad |c_Y|\le Cn/(R^2 M_R).             \tag{18}
$$
取足够小的固定 $\delta>0$，下列误差同时成立
$$
 \begin{split}
     A_z&=\ell(f)a_Y+O(x^\delta P(r,R)m_z n),\\
     A_z-A_w
       &=\left(2(z-w)\cdot p(f)+(|z|^2-|w|^2)\ell(f)\right)c_Y\\
       &\hspace{18mm}{}+O\left(x^{2+\delta} P(r,R)(m_z+m_w)n\right).
 \end{split}                                                       \tag{19}
$$
第一式的单份差 $\mathscr C\tau_z f-\ell(f)G$ 是热零类，且 $\Sigma_s$ 预测范数至多 $Cm_z$。这里用 $|\ell(f)|\le C M_r m_z$ 及 (18) 证明中的 $G$ 预测上盖。由 (5) 在 $e$ 以上取一严格幂，再用 (6)–(7) 得误差。两份皆居中部分由 $d=0$ 的单份 (8) 各付一次 $CP$，其乘积也满足该误差。第二式对单份差减去括号乘 $W$，由 (14) 落在 $J_{e+2}$ 的核。其 $\Sigma_s$ 预测范数至多 $C(m_z+m_w)$，因为 $|p(f)|\le C r M_r m_z$，而 $\|T_s W\|_2\le C/(r^2M_r)$。再用 (5) 在 $e+2$ 以上取严格幂，两份皆居中部分用 (16) 的 $d=2$。这些严格余量可取共同的 $\delta>0$。

由第一式、(15) 和 (18)，对正概率图样有 $|\ell(f)|\asymp M_r m_z$ 和 $|a_Y|\asymp n/M_R$。因而
$$
                u(H)=\frac{p(f)}{r\ell(f)},\qquad
                b(V)=R^2\frac{c_Y}{a_Y}
$$
一致有界。$u$ 不依赖外端，因为 $F$ 正是给定平移回去的内端图样后，按任一合法锚得到的公共读数。将 (19) 第二式对 $w$ 用 $K_H$ 平均，再除以 $\bar A$，用第一式替换首项的分母，误差仍为 $O(x^{2+\delta})$，这就给出 (3)。

最后细化外端柱分箱。$a_Y,c_Y$ 是同一外端记录空间上的两个有限有号测度的分箱值，前者有固定符号。事实上可用 (19) 的第一式配一枚固定正臂质量的内端，或直接用 $G$ 选取热系数非零的正磁窗平方居中归一，此时由赋色保持同号。$|c_Y|\le C R^{-2}|a_Y|$ 对任意分箱成立，零臂质量时由 (18) 两项同为零。外端在定位实验中的律也由 $|a_Y|$ 支配，见 (15) 及 $|a_Y|\asymp n/M_R$，这里允许支配常数依赖固定的内端和尺度。故分箱比由条件期望鞅收敛至同一有界密度比，$D(z)$ 亦按条件概率收敛。内端表和合法位置集合有限，(2)–(3) 遂同时成立。

式 (3) 给出同一形状内各位置的差。与 $z$ 无关的整项在作差时消失。不同形状之间的剩余依赖没有被上述结果控制，故这里不推出第二偶能量严格大于三。
