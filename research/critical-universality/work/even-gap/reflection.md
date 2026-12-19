# 两无限簇条件律的反演二次型

## 固定一枚小球和一个倍率

采用 [radial.md](radial.md) 的单一格点概率 $\mu$，包括近键方向平均。令 $O$ 是任意一枚闭包在 $0<|x|<1$ 中的开球。内端只用 $O$ 及其立方像。写
$$
  Z_l(w)=\frac{1}{l^3 g_l^2}\sum_x w(x/l)d_x,\qquad
                  g_l^2=G(0,le_1).
$$
对任意有限组实光滑窗，支撑是穿孔空间中的紧集，这些读数在 $\mu$ 下有共同的有限维分布极限，写成 $Z(w)$，期望记作 $\mathbb E_\star$。令 $\mathscr C$ 表立方平均。在 $C_c^\infty(O)$ 中选一列实窗 $w_j$，包含有理线性组合，在各紧支子区上稠密。取
$$
     F_j=\mathscr C\cos Z(w_j),\qquad
     w^{[b]}(y)=b^{3-2\Delta}|y|^{4\Delta-6}w(by/|y|^2).
$$
$\Theta_b F_j$ 把各窗换为 $w^{[b]}$。它是球反演后再伸缩 $b$ 倍的读数，外端支在 $|y|>b$。对有限实线性组合定义
$$
       B_b(F,G)=\operatorname{Cov}_\star(F,\Theta_b G),
                              \qquad b\ge1 .                      \tag{1}
$$
所有这些数都是**同一概率律下的普通条件模型协方差的格距极限**。把每个 $Z$ 换成 $Z_l$ 并用 $\mu$，最后令 $l\to\infty$ 即可。

**定理。** $B_b$ 为半正定对称型。对任一固定 $b>1$ 有精确公式
$$
 \boxed{\qquad
     \sup_{B_1(F,F)>0}\frac{B_b(F,F)}{B_1(F,F)}
                         =b^{-(E_2-e)} .
       \qquad}                                                     \tag{2}
$$
因此原题等价于这个上确界严格小于 $b^{e-3}$，例如只取 $b=2$。在前 $n$ 个窗上模去 $B_1$ 的零空间，按降序取 $B_b$ 相对于 $B_1$ 的广义本征值。每个固定序号 $j$ 的值从出现后单调趋向
$$
                        b^{-(\lambda_{j+1}-e)},                     \tag{3}
$$
$\lambda_j$ 为 [probe.md (3)](probe.md#读数与结论) 的双份能量表。由该稿 (10) 逐层扣去能量和即得四以下的单份谱和重数。这里没有挑选能量相关的窗，不要求 $E_2$ 为磁对可见。

还有不含上确界的等价条件。令
$$
       c_m=\sum_{j\ge1}2^{-j} B_{2^m}(F_j,F_j).
$$
则
$$
   \boxed{\qquad E_2>3
      \quad\Longleftrightarrow\quad
          \sum_{m\ge0} 2^{m(3-e)}c_m<\infty .\qquad}                \tag{4}
$$
各项非负。若 $E_2=3$，被求和项趋向严格正常数，不能把每个固定有限矩阵都通过严格不等式当作 (2) 的严格上界。下文还给相同小球内的无穷小形式。

## 条件概率的标度极限

这里用 [infinite.md (1)、(3)、(4)](infinite.md) 的格上结论及 [radial.md (7)](radial.md#两道短键的预测都趋向热方向) 的球面预测，不假定条件模型本身有共形极限。令
$$
       Q(x)=\sigma_1(x)\sigma_2(x),\qquad
        \widehat\varepsilon=(\varepsilon_1-\varepsilon_2)/\sqrt2 ,
$$
右边场和单位态属于两份**独立的原磁场极限**。给定有限组窗和有界 Lipschitz 函数 $F$，取 $0<u<v$ 使窗支撑在 $u<|x|<v$ 的紧子集。把热单位向量放在半径 $u,v$ 的两张球面上，均以各自半径为单位。记双份原律中两球面间插入 $F(Q)$ 的配对为 $\langle\hat\varepsilon_v,F(Q)\hat\varepsilon_u\rangle$。则
$$
 \mathbb E_\star F(Z)=
   \frac{\langle\hat\varepsilon_v,F(Q)\hat\varepsilon_u\rangle}
                  {(u/v)^e}.                                      \tag{5}
$$
放宽两面不改此值，因无插入带只传递热向量。

证明时先以距离 $N$ 的远键条件律代替 $\mu$，使 $N/l\to\infty$。由整盒变差，改动为 $o(1)$。有限键条件期望恰为
$$
   \frac{\mathbb E[\bar W_a F(Z_l)\bar W_b]}
        {\mathbb E[\bar W_a\bar W_b]} .
$$
将两短键预测到半径 $ul,vl$ 的格球面。除以 $p(l)$ 和 $p(N)P(l,N)$ 后，两个预测分别为有界且模远离零的倍数乘热框架加二次小量。确切地，这是 [radial.md (7)](radial.md#两道短键的预测都趋向热方向) 的同一证明，内壁前取 $\sqrt l$，外壁后取 $\sqrt{lN}$。该证明给范数下盖时现在可直接用两壁间收缩，因为 (3) 的键配对除以这两个单位后与一可比。两壁倍率 $v/u$ 固定且大于一。用 [原律的分离配对及重叠收敛](../overlap.md#从格球面到球面芽)，分子分母有相同的两个标量因子，分母中的极限球面配对为 $(u/v)^e>0$，相除便得 (5)。

特别对有限组窗的特征函数，右侧在零点连续，由原律下重叠窗存在和两球面向量乘积可积。故给出概率分布的弱收敛与相容性。这里用的正性来自逐格的两簇条件概率，未假设热向量本身非负。只需圆柱概率，不必选择整张无号图的连续实现。

原律共形协变、热标量在零和无穷远的归一化及重叠的维数 $2\Delta$ 给出 (5) 对正伸缩、球反演、正交变换不变。具体地，伸缩 $b$ 时窗换成 $b^{2\Delta-3}w(\cdot/b)$，反演时窗换成 $|y|^{4\Delta-6} w(y/|y|^2)$，两次合成正是 $w^{[b]}$。这也可先对分离插入计算，再用重叠场的二次平滑逼近和有界 Lipschitz 连续性。热球面向量可先隔一层传递成有界代表。由于 $4\Delta<3$，重叠窗的平滑逼近和各阶矩按 [极限重叠](../overlap.md#极限重叠) 有效。

## 正型的完备化

取 $\mathcal D=H\otimes1+1\otimes H$，并限制在交换反对称、两份各自翻号不变、立方不变的空间 $\widehat V$。在半径 $u<1$ 的球面放入 $\widehat\varepsilon$，$u$ 比内窗离原点的距离小。插入 $F(Q)$ 后预测到单位球面，乘以 $u^{-e}$，记所得向量为 $v_F$。所有算子在有余量的球面之间使用，窗函数读数有界，故这是二次向量。改变 $u$ 无影响。$v_1=\widehat\varepsilon$，而 $F$ 为重叠的偶函数并已立方平均，故 $v_F\in\widehat V$。置
$$
       h_F=v_F-(\mathbb E_\star F)\widehat\varepsilon .
$$
由 (5) 得 $h_F\perp\widehat\varepsilon$。按球反演及最近邻极限球面的条件独立性，把两组插入分别预测到半径一和 $b$ 的球面，
$$
      B_b(F,G)=\langle h_G,b^{-(\mathcal D-e)}h_F\rangle .           \tag{6}
$$
归一化可由 $F=G=1$ 核对。两端传播已经计入 $v_F,v_G$，中间空带原有 $b^{-\mathcal D}$，除以真正在该带的热配对 $b^{-e}$ 后即得 (6)。当 $b=1$，两组窗仍隔开，球面配对是同一球面上的内积。亦可从 $b\downarrow1$ 及窗的二次连续性得到。特别
$$
            \|h_F\|^2=B_1(F,F)\le\operatorname{Var}_\star(F)
$$
由反演不变及 Cauchy 不等式。

$h_F$ 的线性张成稠密于 $\widehat V\ominus\mathbb R\widehat\varepsilon$。事实上，若该空间的向量 $y$ 与这些 $h_F$ 正交，则也与 $v_F$ 和 $v_1$ 正交。去掉立方平均，对全部实窗在零强度求任意偶阶导数并极化，得到 $\widehat\varepsilon(0)$ 与开球内任意互异重叠点乘积对 $y$ 的零配对。微分合法，因为可先在插入区内外各放一层球面，$y$ 和热向量预测成有界代表，所需原律矩有限。奇数项自动消失。反演后由 [null.md (1)](null.md#命题) 得 $y=0$。此处特别使用了该引理对任意二次向量的版本，而非只对某个分层的有限向量。

故将窗的线性张成按 $B_1$ 模零并完备化，恰得整个上述正交补。式 (6) 的算子紧、自伴且正，最大本征值为 $b^{-(E_2-e)}$，因为 [probe.md 的扇区分解](probe.md#移去第一行与第一列) 给 $\lambda_1=e,\lambda_2=E_2$。于是得 (2)。在递增有限维子空间上用极小极大原理得 (3)，下盖可把任意给定有限组最高本征向量同时逼近，因而不损简并重数。

## 同能量与临界求和

以 $P_\lambda$ 表 $\mathcal D$ 对该正交补的能层投影。由 (6) 和非负求和，
$$
         c_m=\sum_{\lambda>e} a_\lambda\,2^{-m(\lambda-e)},
      \qquad a_\lambda=\sum_j2^{-j}\|P_\lambda h_{F_j}\|^2 .
$$
有 $\sum a_\lambda\le1$。每个实际能层都有 $a_\lambda>0$，否则该层与稠密族正交。因此 $2^{m(E_2-e)}c_m\to a_{E_2}>0$。这证明 (4) 及等号的断言。即使第二层对磁对全不可见，也有同样的严格正系数。

最后写出微分式。令 $\mathcal R F=\partial_t|_{0}F^{(t)}$，其中 $F^{(t)}$ 是各内窗同时换成 $e^{(2\Delta-3)t}w(e^{-t}\cdot)$ 的版本。余弦窗的导数就是 $-\sin Z(w)$ 乘 $Z((2\Delta-3)w-x\cdot\nabla w)$，再作立方平均。按 (5) 及原律矩可在二次意义微分。外反演后伸缩等于内窗先反向伸缩再反演，故
$$
  -\partial_t|_{0}B_{\exp t}(F,F)
    =\operatorname{Cov}_\star(F,\Theta_1\mathcal R F)
    =\langle h_F,(\mathcal D-e)h_F\rangle .
$$
窗和单位球间有空隙，向量属能量型域。更精确地，取 $0<q<1$ 使 $O$ 在半径 $q$ 的球面内仍有余量。先在该球面按同样归一化作中心化预测，所得族仍稠密，由伸缩和同一循环性。传到单位球面即作用 $q^{\mathcal D-e}$。它从二次空间到能量型域连续，像包含全部有限能层向量，故单位面上的族在型范数也稠密。于是
$$
 \inf_{B_1(F,F)>0}
    \frac{\operatorname{Cov}_\star(F,\Theta_1\mathcal R F)}
         {\operatorname{Cov}_\star(F,\Theta_1 F)}=E_2-e .           \tag{7}
$$
(7) 把待证不等式写成同一小球和它的反演像上的局部窗伸缩不等式。要的是整个下确界严格大于 $3-e$。正性只保证非负，稠密性只保证不会漏态，两者均未给出这一数值下界。
