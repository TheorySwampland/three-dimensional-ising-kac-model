# 在同一个随机删点域里比较两次磁化率损失

把[正磁矩判据 (1)–(3)](positive-moment.md)用于有坐标键中镜的固定有限程临界核。这里进一步选取其中的窗，使检验变成**两个始终为正、且都与总量同阶的磁化率损失的比较**。两枚被测窗平移全等。两次测量可以使用同一份随机环境和同一份铁磁 FK 划分。

## 模型和结论

采用[正磁矩稿](positive-moment.md)的输入。另要求垂直第一轴的键中镜 $\theta$ 满足
$$
               J(x-y)\ge J(x-\theta y)\qquad (x,y\text{ 严格同侧}).
                                                                    \tag{1}
$$
特别可取 $J_t=\mathbf1_{\{|z|_1=1\}}+t\mathbf1_{\{|z|_1=2\}}$，$0\le t\le1$，以及该稿前件下的有限个 $\ell^1$ 球指标的非负组合。以下 $t$ 仅在核名中表示核的参数。

在各核自身的精确临界点，取[正磁矩稿中的](positive-moment.md#结论) $A_R,B_R,W_R$。取正偶数 $R$，星号恰由一枚原格键中镜实现。确实，若连续反射为 $x_1\mapsto b-x_1$，$b$ 为整数，原格反射就是 $v_1\mapsto bR-1-v_1$。主测度关于胞中面对称且不给格缝质量。以下不作一格方差归一。对 $F=A,B$ 令
$$
 \chi_R=E_J[(F_R-F_R^*)^2],\qquad
 \chi_R^W(F)=\frac{E_J[(F_R-F_R^*)^2 W_R]}{E_J W_R},\qquad
 L_R(F)=\chi_R-\chi_R^W(F).                                       \tag{2}
$$
$\chi_R$ 与 $F$ 无关，因为两窗沿镜面平移全等。$\chi_R^W$ 称为背景下的磁化率，只按 (2) 定义。$W_R$ 是偶数个非负权磁窗的乘积，作为自旋函数未必非负。下文会在域变量上得到真正的概率改权。

**定理。** 对每个偶数 $R$ 有 $0\le L_R(F)\le\chi_R$。存在一种固定选窗和常数 $c>0$，使两个 $F$ 均有
$$
     c\le\lim_{R\to\infty}\frac{L_R(F)}{\chi_R}\le 1-c .
                                                                    \tag{3}
$$
有如下单侧比较和精确判定，
$$
 \boxed{\quad \lim_{R\to\infty}\frac{L_R(A)}{L_R(B)}\le1,\qquad
       \lim_{R\to\infty}\frac{L_R(A)}{L_R(B)}=1
                        \ \Longleftrightarrow\ X_J=X_{\rm nn}.\quad} \tag{4}
$$
常数依赖紧族、共同图和选定的有限实验，可不依赖具体核。格上达到相应常数所需的起始尺度允许依赖核。上式中的极限均沿偶数。若 $X_J\ne X_{\rm nn}$，两种损失之差与 $\chi_R$ 同阶，下界常数此时可以依赖核。

## 有限图中的同一随机环境

先在关于 $\theta$ 对称且包含全部测试的有限自由盒中做。取含 $A_R,B_R$ 的半盒 $H$。对 $x\in H$ 定义
$$
     S_x=(\sigma_x+\sigma_{\theta x})/2,\qquad
     D_x=(\sigma_x-\sigma_{\theta x})/2,\qquad
     \mathcal D=\{x:|D_x|=1\}.
$$
每处只有一项为 $\pm1$，另一项为零。给定 $\mathcal D$，$D$ 是 $\mathcal D$ 上的零场铁磁 Ising 自旋，$S$ 是 $H\setminus\mathcal D$ 上另一份独立零场铁磁自旋。以 $K=\beta_c(J)J$ 记实际耦合，两套耦合分别为
$$
 K^-_{xy}=2(K(x-y)-K(x-\theta y)),\qquad
 K^+_{xy}=2(K(x-y)+K(x-\theta y))\quad(x\ne y).
$$
这是将一对轨道间的四条边直接相加得到的。轨道内的边只给
$K(x-\theta x)(1-2\mathbf1_{\{x\in\mathcal D\}})$。故域分布为
$$
 \mu(D)\ \propto\
    e^{-2\sum_{x\in D}K(x-\theta x)}\, Z_-(D) Z_+(H\setminus D),       \tag{5}
$$
$Z_\pm$ 为诱导子图的配分函数。

这里 $\mu$ 满足 FKG 格条件。对任一非负耦合，把未占顶点也作为孤立点计入，在全顶点集上看 $\log Z$ 对逐边耦合的函数。GKS 给一阶导数和混合二阶导数均非负，故对边集单调且超模。两个诱导边集的交是顶点交集的诱导边集，而它们的并包含于顶点并集的诱导边集。因而对顶点集也超模，去掉孤立点的计数只差模函数。取补保持超模，(5) 得证。

设 $F_R=\sum_{x\in H} f_x\sigma_x$。把每枚对称背景窗写成 $\sum_{x\in H} b_{ix}S_x$，$b_{ix}\ge0$。定义
$$
 \begin{aligned}
  C_F(D)&=4\sum_{x,y\in D} f_x f_y\,\langle D_xD_y\rangle_{-,D},\\
  w(D)&=\left\langle\prod_i\sum_{x\notin D}b_{ix}S_x
                                  \right\rangle_{+,H\setminus D}.
 \end{aligned}
$$
$C_F$ 非负递增，$w$ 非负递减。逐单项式用 GKS 即可，增添站时旧单项式的相关不减，新单项式均非负。于是
$$
 \chi_R(F)=\mu C_F,\qquad \chi_R^W(F)=\frac{\mu(w C_F)}{\mu w},\qquad
          L_R(F)=-\frac{\operatorname{Cov}_\mu(C_F,w)}{\mu w}\ge0 . \tag{6}
$$
有限盒中先用各自的 $\chi_R(F)$。分母在大盒严格为正，因原模型连通且各窗非零。非负性还给出上界 $\chi_R(F)$。固定 $R$，自由耗尽后恢复沿镜面的平移不变性和 (2)。

实际可在相同环境下读出两项。给定 $D$，在负号标记的那套铁磁核 $K^-$ 上取自由 FK 划分，$C_F$ 等于 $4\sum_C(\sum_{x\in C} f_x)^2$ 的条件平均。独立地在 $K^+$ 侧抽划分，并按每行 $b_{ix}$ 的总质量归一，在整个 $H$ 独立抽一个站。要求所有抽中的站均在 $H\setminus D$，且每个正侧簇收到偶数个标记。这个事件的条件概率就是 $w(D)/\prod_i\sum_x b_{ix}$，由公平簇号逐簇平均得到。因此 $\chi_R^W$ 是该事件下同一枚负侧 FK 统计量的条件平均。事件与测量用的窗 $F$ 无关。

## 两种损失都不退化

需要保证 (4) 没有把两个趋零太快的量相除。以下在极限场以一格方差一计算。给[正磁矩稿的构造 (4)–(8)](positive-moment.md#选出平方和)作一个选择。该稿的系数小量这里改记作 $\delta>0$，与核参数无关。

保留所有单项式原有的槽，每项单独使用 $d$ 个槽，$d\ge2$ 为偶数。只补两个无用槽 $\bullet,o$，令它们的 $X_\bullet=X_o$ 同为一枚新的独立标准化镜像和 $Y_0$，代替原来取零的 $X_\bullet$。于是 $r=|I|-d$ 为正偶数。所有选中的 $D$ 都避开这两个槽，原稿 (7) 不变。事实上，计算差时，不含 $\bullet$ 的累积量块仍在 $a=\pm1$ 间抵消，而含 $\bullet$ 的块不能使用独立的 $X_\bullet$。其后的校正完全相同。

先在该稿的独立试验中记 $Z_X=E\prod_{i\in I}X_i$。有 $Z_X\ge c_0>0$，而且
$$
       E\prod_{i\notin\{\bullet,o\}}X_i=Z_X .
$$
这是因为每个原单项式中每组独立阵列出现偶数次，包括补次用的独立平方。每组中展开同号和，至少可将全部因子放在同一份场上，GKS 配对给固定正下界，其余项均非负。两个新槽独立给一。类似地，去掉任意两槽的积的均值都非负，可能为零。

令 $\mathcal A_F$ 是 $F$ 中出现的辅助变量号集，两组大小都是 $l$。沿用该稿记号 $\psi_j,\chi_j$ 及非负系数 $w_{ij}$，$j=(S,a)$。独立试验中
$$
  \chi_{\rm ind}=2l,\qquad E W=Z_X+O(\delta^2),
$$
并且由逐对交换
$$
 \begin{aligned}
 E[(F-F^*)^2 W]-2l\,E W
   &=2\sum_{j\in\mathcal A_F} E[(\psi_j^2-1)W]\\
   &=\delta^2\kappa_4(Z_0)
           \sum_{j\in\mathcal A_F}\sum_{i<i'} w_{ij} w_{i'j}
                       E\prod_{h\notin\{i,i'\}}X_h+O(\delta^3).     \tag{7}
 \end{aligned}
$$
的确零阶和一次项消失。两枚 $\chi$ 中有一枚不属第 $j$ 对时，独立性或居中给零。同属第 $j$ 对时
$E[(\psi_j^2-1)\chi_j^2]=\kappa_4(Z_0)/2$，可直接展开两份独立变量的四次积。所有误差由固定有限阶矩界控制，在校正参数 $|\lambda|\le1$ 上一致。

取 $j=(I_0,a)$，$a$ 为相应组号，取 $i,i'$ 为两个新槽。此时 $w_{oj}=1$，$w_{\bullet j}$ 一致严格正。于是 (7) 的双和有公共正下界。由[四阶累积量的统一负上界](positive-moment.md#只用一枚累积量)，独立试验中两项损失均在 $[c_1\delta^2,C_1\delta^2]$ 内。先取 $\delta$ 充分小。安排空间位置时，除该稿要求的误差外，再要求 $EW,\chi(F),E[(F-F^*)^2W]$ 的误差一致至多 $\delta^3$。有限个多项式在 $|\lambda|\le1$ 上逐系数安排即可，不影响随后用参数校正。这就证明 (3)，因为所有比值在原格恢复到主平均单位后有相同极限。

最后
$$
    L_R(B)-L_R(A)=
          \frac{E_J[((A_R-A_R^*)^2-(B_R-B_R^*)^2)W_R]}{E_J W_R}.
$$
除以 $\chi_R$ 后，右边极限的符号和零点由[正磁矩稿 (1)](positive-moment.md#结论)确定，结合 (3) 得 (4)。$\square$

## 剩余格点问题

(6) 的 FKG 比较在每个模型、每个尺度都成立。它控制两次损失各自的符号。现在需要在同一个受条件约束的随机域中证明
$$
            \limsup_{R\to\infty} L_R(A)/L_R(B)\ge1 .
$$
两个窗在未改权的域中全等，条件事件却未必在交换两窗时不变。对真远键核尚无这个反向比较。这里的目标已不涉及比较不同核的温度导数，也不需要在两枚模型之间构造耦合。
