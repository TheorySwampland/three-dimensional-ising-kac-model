# 固定格位移后的形状变差与全图重联

## 适用范围

沿用 [proof.md](proof.md) 的原始双副本模型、$A,B,k,\nu$。给定标记对后，从它在 $A$ 内的两枚簇各均匀抽一站，独立、公平地决定次序，得 $X=(i,j)$。同样在 $B$ 抽 $a,b$，为方便可按负域、正域排列。两端条件独立。所有附加抽样均包含在概率中。设
$$
 (\mathcal P t)(i,j)=
   \frac{\sum_{u,\,u+j-i\in A}t(u,u+j-i)}
        {\#\{u\in A:u+j-i\in A\}},\qquad
 Q_X=(1-\mathcal P)\mathscr C ,
$$
其中 $\mathscr C$ 对两站同时作立方群平均，含各坐标变号。$\mathcal P$ 对 $A^2$ 上的均匀计数条件于**有向格位移**。两算子交换并在计数内积中自伴。对测度按对偶作用，变差质量取绝对值至多一的联合测试的上确界。这里没有把相同欧氏长度的不同格位移视为等价。

令 $\Lambda=Q_{R/4}^c$。对整数 $s$，取 $O_s=Q_{s-1}^c$，只用两端都在 $O_s$ 的边判定连通。在 $\Lambda$ 上记下这样得到的限制划分、类型、内部实开边、站 $a,b$ 及含它们的两块标记，记为 $V_s$。$V_*$ 使用**全图**连通。读数可忘去任何部分。整数半径的壁均取 $\partial Q_s=Q_s\setminus Q_{s-1}$，$A,B,\Lambda$ 中的非整数半径按 $Q_x=Q_{\lfloor x\rfloor}$。取充分大固定整数 $M$，$s_0=\lfloor R/M\rfloor$。

**定理一。** $e$ 为最低正偶能量。任取 $3<q<e+2$，有
$$
 \boxed{\quad
 k\left\|Q_X\left(\mathcal L_\nu(X,V_{s_0})-
           \mathcal L_\nu(X)\otimes\mathcal L_\nu(V_{s_0})\right)\right\|_{\rm var}
       \le C_q (r/R)^q .\quad}                                      \tag{1}
$$
特别地，两端只读抽样站点时可用 (1)，没有任何截断误差。外端还可以读 $O_{s_0}$ 上全部类型与内部实开边。常数及所需的 $r,R/r$ 下界只依赖 $q,M$、固定几何和下面列出的最近邻输入，独立于端点分箱的精细程度。定理一不用三分量估计。

**定理二。** 以 $V_*$ 代替 $V_{s_0}$ 时，可将全部额外代价定位到同域二元合并。下文式 (9) 给出任意有界读数的定量估计，式 (10) 仅留下两域贯穿数为 $(2,1),(1,2),(2,2)$ 时的加性缺陷。若仅前两种缺陷消失，则乘 $k$ 后得三次幂。三种都消失时得任意 $3<q<\min(e+2,3+\zeta)$ 的严格幂。$\zeta>0$ 来自 [finite-rank.md (31)](../finite-rank.md#严格超过三)。这些结论只估计 $Q_X$ 投影，仍保留了未被控制的格位移分布。

## 从有界联合测试到单端预测

先对外端作任意有限分箱，记分箱指标的坐标向量为 $\Phi$。更一般地，允许外端为任意实向量读数 $\Phi$，在每份输入记录上 $\|\Phi\|_{\ell^1}\le1$。允许 $\Phi$ 利用两枚外站。若只给出实际记录上的定义，则有界地延拓到下文按分划合并所得的所有记录。对每个坐标 $\lambda$ 取 $|t_\lambda(i,j)|\le1$，令 $w_\lambda=Q_X t_\lambda$，再对交换 $i,j$ 作平均。因公平排序，这不改变配对。置
$$
   F_\lambda(\sigma)=v_r^{-2}\sum_{i,j\in A}
                              w_\lambda(i,j)\sigma_i\sigma_j .
$$
有 $|w_\lambda|\le2$，每个格位移上的系数之和均为零，故 $\mathbb E F_\lambda=0$。由四点 Wick 上界和二点行和，
$$
   \mathbb E F_\lambda^2
       \le 12v_r^{-4}\left(\sum_{i,j\in A}G(i,j)\right)^2\le C .
$$
由 [translation.md 的二次平移差结论](translation.md#二次测试的最优指数上确界) 及其中式 (3)，对 $3<q<e+2$ 有
$$
      \left\|\mathbb E[F_\lambda(\sigma)\mid \sigma|_{O_s}]\right\|_\infty
             \le C_q(r/s)^q,\qquad s\ge D r .                        \tag{2}
$$
$D$ 取充分大。这里用 $Q_{4r}$ 包住 $A$。将
$F_\lambda(\sigma)-F_\lambda(\tau)$ 条件于两份外自旋及外端独立取边随机数，每一项仍满足 (2)。因此对所有只读这些外资料的 $Y_\lambda$，
$$
 \left|\sum_\lambda\mathbb E[
       (F_\lambda(\sigma)-F_\lambda(\tau))Y_\lambda]\right|
   \le 2 C_q(r/s)^q\mathbb E\sum_\lambda|Y_\lambda| .                 \tag{3}
$$
这一步允许 $t_\lambda$ 随外端分箱任意改变。

在 $O_s$ 中称同时碰到 $\Lambda$ 和 $\partial Q_s$ 的局部分量为活跃分量。$s\le s_0$ 时每枚都碰到 $B$，因为最近邻实路从壁到 $\Lambda$ 必经 $Q_{R/2}\setminus Q_{R/4}$。记 $m_C=|C\cap B|/v_R$。从 $B$ 各站计长 $\lfloor c_0 R\rfloor$ 的局部实臂得 $U_B$，取 $c_0$ 充分小，由 [proof.md (5)](proof.md#把质量损失放到测试支撑之外)
$$
           \sum_{C\ {\rm 活跃}}m_C\le U_B,\qquad
           \mathbb E U_B^2\le C.                                    \tag{4}
$$
每枚活跃分量在 $B$ 的每个站都能沿分量走到壁，故第一式逐记录成立。

对负域活跃分量 $\alpha$ 与正域活跃分量 $\beta$，定义向量
$$
     b_{\rm id}(\alpha,\beta)=
         \frac{2}{v_R^2}
           \sum_{a\in\alpha\cap B,\ b\in\beta\cap B}
                            \Phi(V_s(a,b)).
$$
即按 $O_s$ 判断外端划分，以站 $a,b$ 定位标记。令
$$
        Y=\sum_{\alpha,\beta} b_{\rm id}(\alpha,\beta)
                             \sigma_\alpha\sigma_\beta .
$$
$\sigma_\alpha$ 为 $\alpha$ 上任一站的自旋。由 (4)，$\|Y\|_{\ell^1}\le 2U_B^2$。有精确等式
$$
  k\sum_\lambda\mathbb E_\nu[w_\lambda(X)\Phi_\lambda(V_s)]
    =\sum_\lambda\mathbb E[(F_\lambda(\sigma)-F_\lambda(\tau))Y_\lambda].
                                                                    \tag{5}
$$
事实上，给定全图无号记录，$\alpha,\beta$ 分属异域全簇 $C,D'$。公平赋色使右侧每对的色平均系数为 $2\widehat F_{\lambda,\Pi}(C,D')$。而 $\widehat F_{\lambda,\Pi}/F_0$ 恰是给定该标记对时 $w_\lambda(X)$ 的平均。只要有贡献，两枚全簇都碰 $A$，对应的任一外站必在可达 $\partial Q_s$ 的局部分量上。故活跃限制无损。把 $2/v_R^2$ 的站对求和还原为 $H_0$ 和条件抽样平均，得到 (5)。这里没有假设两枚不同的同域局部分量在全图中仍然分离。

将 (3) 用于 $s=s_0$ 得所求联合项。边际积项可将 $\Phi$ 换为常向量 $\mathbb E_\nu\Phi$ 再用一次 (5)，因为其 $\ell^1$ 范数至多一。任意有限分箱取上确界即证 (1)。无限区可先在有限站柱分箱上操作，按坐标穷尽。两份有限测度之和下柱集代数稠密，$X$ 本身取有限个值，故变差上界保持。这里 $V_s$ 不读取实际簇色。


## 沿尺度逐次合并

对完整 $V_*$，读数 $\Phi$ 可以依赖 $\Lambda$ 上的类型、内部开边、全图限制划分、标记与抽样站，也可另外依赖 $O_{s_0}$ 上的类型及内部实边。先取有限站柱读数。取
$$
       s_j=\lfloor s_0/2^j\rfloor,\qquad j=0,\ldots,N ,
$$
$N$ 为满足 $s_N\ge Dr$ 的最大下标，故 $Dr\le s_N\le 2Dr+1$。增大 $R/r$ 下界保证存在。再令 $s_{N+1}=*$ 表示全图。

固定旧半径 $s=s_j$，记 $n_-,n_+$ 为 $O_s$ 两域的活跃分量数。任意取一个仅在各自域内合并这些分量的分划 $P$。以合并后负域块 $H$ 和正域块 $K$ 为标记，定义
$$
 b_P(H,K)=\frac{2}{v_R^2}
    \sum_{a\in H\cap B,\ b\in K\cap B}\Phi(V_s^P(a,b)).
$$
$V_s^P$ 只改变限制划分和标记，站点、类型及已经读到的实边都不变。允许 $P$ 内的一些合并完全不涉及所选 $H,K$，因 $\Phi$ 可能读取未标记簇。令
$$
 \begin{split}
 d_P(H,K)&= b_P(H,K)
       -\sum_{\alpha\subset H,\ \beta\subset K}b_{\rm id}(\alpha,\beta),\\
 \Delta_s&=\max_P\sum_{H,K}\|d_P(H,K)\|_{\ell^1}.
 \end{split}                                                       \tag{6}
$$
只遍历旧活跃分量及它们的合并块。$\Delta_s$ 完全由 $O_s$ 内记录决定，且 $\Delta_s\le4U_B^2$。缺一域或两域均只有一枚时 $\Delta_s=0$。有界延拓不同可使 $\Delta_s$ 不同，任何一份这样的上界都可使用。

对 $s'=s_{j+1}\ne *$，从 $O_s$ 扩到 $O_{s'}$ 实际发生某个分划 $P$，还可能有原活跃分量不再到达新壁。原先碰 $\Lambda$ 而不碰旧壁的分量不受任何改变。凡新活跃分量在 $\Lambda$ 上的旧片段必全部来自旧活跃分量。确实从任何一个这样的片段通往新壁必须先触旧壁。因此新活跃分量在 $\Lambda$ 的限制恰为 $P$ 中部分块的限制。定义
$$
        Y^{(j)}=\sum_{H,K\ {\rm 新活跃}}d_P(H,K)\,\sigma_H\sigma_K .
$$
此向量只读 $O_{s'}$ 的双自旋和开边随机数，逐记录有 $\|Y^{(j)}\|_{\ell^1}\le\Delta_s$。给定全图作与 (5) 一样的赋色平均得
$$
 \begin{aligned}
  k\sum_\lambda\mathbb E_\nu[
       w_\lambda(X)(\Phi_\lambda(V_{s'})-\Phi_\lambda(V_s))]
     =\sum_\lambda\mathbb E[(F_\lambda(\sigma)-F_\lambda(\tau))
                                       Y^{(j)}_\lambda].
 \end{aligned}                                                     \tag{7}
$$
这里第二项按新活跃块的原像分组，旧片段中未到新壁者不可能接到内站。应用 (3)，(7) 绝对值至多 $C_q(r/s)^q\mathbb E\Delta_s$。

末步扩到全图时，不用内外分离的有号预测。给定全图，先按最终合并块 $H,K$ 归组。对碰 $A$ 的两个全簇，
$$
        |\widehat F_{\lambda,\Pi}(H,K)|
           \le 4|H\cap A||K\cap A|/v_r^2\le 4 U_A^2 ,
$$
这里 $H,K$ 表示这些合并块所在的全簇，它们还碰到 $B$。$U_A$ 同 (4)，用 $A$ 内各站长 $\lfloor c_0r\rfloor$ 的局部臂。每个在 $B$ 的片段都来自旧活跃分量。因此末步增量绝对值至多
$$
              8\mathbb E[U_A^2\Delta_{s_N}]
                   \le C\mathbb E\Delta_{s_N}.                     \tag{8}
$$
因 $\Delta_{s_N}$ 在旧壁外可测，最后一步用 [proof.md 的分离密度输入](proof.md#标记与使用的输入) 及 $\mathbb E U_A^2\le C$。$s_N/r$ 有固定上界，故也能写成与 (7) 相同的形式，常数允许依赖 $D$。

记
$$
 {\cal B}(\Phi)= k\sup_{|t_\lambda|\le1}
          \left|\sum_\lambda\operatorname{Cov}_\nu
                       ((Q_Xt_\lambda)(X),\Phi_\lambda(V_*))\right| .
$$
(5)、(7)、(8) 与边际积界给出
$$
 \boxed{\quad
 {\cal B}(\Phi)\le C_q\left[(r/R)^q+
       \sum_{j=0}^N(r/s_j)^q\mathbb E\Delta_{s_j}\right].\quad}      \tag{9}
$$
各级分划及权均按实际旧记录计算，未条件于之后将发生的合并。证明对任意有限站柱读数有效。对全局可测有界读数，(5)–(8) 的赋色等式也直接成立，因为所需活跃分量最多只有有限个，且每个连通事件由有限路径的可数并给出。另一种做法是把所有旧半径、所有可能的假设合并、每对外抽样站所诱导的端点记录律相加成有限控制测度，在此测度下作有界柱逼近。固定 $r,R$ 后旧壁站数和分划总数有确定有限上界，故 (6) 的最大值和积分可以随之一同传递。分箱指标向量取上确界得到对应的变差估计。


## 只剩两类缺陷

定义 $P(s,R)$ 同 [arm.md](arm.md)。与分划 $P$ 的区别由自变量表示。令
$$
 \begin{aligned}
 a_{21}(s)&=\frac{\mathbb E[\Delta_s\mathbf1_{\{(n_-,n_+)\in
                               \{(2,1),(1,2)\}\}}]}
                         {\sqrt{(s/R)^3 P(s,R)}},\\
 a_{22}(s)&=\frac{\mathbb E[\Delta_s\mathbf1_{\{(n_-,n_+)=(2,2)\}}]}
                         {(s/R)^3}.
 \end{aligned}
$$
二者均有与 $s,r,R,\Phi$ 无关的常数上界。确实多个不同活跃分量截到 $Q_{\lfloor R/K\rfloor}\setminus Q_{2s-1}$ 仍给出相同数目、彼此不同的贯穿分量。固定大 $K$，先将 $M$ 取得远大于 $K$，该带与 $U_B$ 留有充足分隔。用 $\Delta_s\le4U_B^2$ 并把局部臂质量与必要贯穿事件分开，对 $(2,1),(1,2)$ 用 [arm.md (1)](arm.md#定理)，对 $(2,2)$ 用 [orientation.md (11)](../orientation.md#两域各有两枚贯穿分量)。同样由 [finite-rank.md (31)](../finite-rank.md#严格超过三)，
$$
 \mathbb E[\Delta_s\mathbf1_{\{\max(n_-,n_+)\ge3\}}]
                \le C(s/R)^{3+\zeta}.
$$
取 $3<q<\min(e+2,3+\zeta)$，这部分在 (9) 的贡献由几何级数至多为 $C_q(r/R)^q$，故
$$
 \boxed{\begin{aligned}
 {\cal B}(\Phi)\le C_q\bigg[ (r/R)^q
  +\sum_{j=0}^N (r/s_j)^q \bigg(
        a_{21}(s_j)\sqrt{(s_j/R)^3P(s_j,R)}
             + a_{22}(s_j)(s_j/R)^3 \bigg)\bigg].
 \end{aligned}}                                                     \tag{10}
$$

在 $(2,1)$ 时，令两枚负域块为 $\alpha,\beta$，正域块为 $\gamma$。此处缺陷恰为
$$
   \big\|b_{\rm merge}(\alpha\cup\beta,\gamma)
             -b_{\rm id}(\alpha,\gamma)-b_{\rm id}(\beta,\gamma)\big\|_{\ell^1}.
                                                                    \tag{11}
$$
$(1,2)$ 同理。$(2,2)$ 时，若对每次同域二元合并有 (11) 的加法关系，即对另一域每个选定块均成立，且对已经合并一域后再合并另一域也成立，则按顺序相加得 $\Delta_s=0$。这里在第一步检验 (11) 时要保留另一域内其余未标记块。

于是 $a_{21}\equiv0$ 时，剩余的几何级数给 $O((r/R)^3)$。若再有 $a_{22}(s)=o(1)$ 对 $R/s\to\infty$ 一致成立，则分割 $s/R$ 小于固定小数与其余两段，先取 $R/r\to\infty$ 再让小数趋零，即得 $o((r/R)^3)$。若两者均为零，得到 $O_q((r/R)^q)$。更一般地，若 $\mathbb E[\Delta_s\mathbf1_{\{1\le n_-,n_+\le2\}}]\le C(s/R)^{3+\theta}$ 对某个 $\theta>0$ 成立，则只需再将 $q$ 限于 $q<3+\theta$ 即可。对任意全图分箱，上述加性条件并非自动成立，直接代入有界的 $a_{21},a_{22}$ 不足以跨三。

## 一类读取未标记划分的例子

在 $B$ 上取任意 $|\phi|\le1$ 的实站权，可以是 $O_{s_0}$ 上类型与实边的函数。设 $u_T=v_R^{-1}\sum_{z\in T\cap B}\phi(z)$。给定外端划分和标记 $C,D'$，取
$$
 \Phi=-\frac{\sin u_C\,\sin u_{D'}}{2m_Cm_{D'}}
            \prod_{T\ne C,D'}\cos u_T .
$$
只在 $m_Cm_{D'}>0$ 时用。绝对值至多 $1/2$。分量均按本次给出的划分取，权 $\phi$ 不随假设合并改变。此时 $b_{\rm id}=2m_Cm_{D'}\Phi$。同域两枚合并时，若新块为标记，则
$\sin(u_\alpha+u_\beta)=\sin u_\alpha\cos u_\beta+\cos u_\alpha\sin u_\beta$
正是 (11) 所需的关系。两域均两枚时逐一使用，故 (10) 的两类缺陷都消失。这个读数保留所有未标记块的余弦乘积。

本例还可省去三分量估计。给定无号记录，$\Phi$ 乘 $2m_Cm_{D'}$ 是
$Y=\cos(v_R^{-1}\sum_{z\in B}\phi(z)\sigma_z)$
的双簇 Walsh 系数。$F_\lambda(\sigma)-F_\lambda(\tau)$ 只有异域二簇项，故 (5) 对全图直接以 $Y$ 代替局部标记求和也成立。于是由 (3) 得任何 $q<e+2$ 的指标（先取 $3<q<e+2$，更小指标随之成立）。相同证明允许把 $Y$ 换成只读 $O_{s_0}$ 双自旋和独立取边数的任意有界函数，条件是其公平簇色系数在 $2m_Cm_{D'}$ 归一后仍定义所考察的有界读数，并且所有与内端相配的非零系数都碰 $B$。此例没有消去内端格位移本身可能传递的标量信息。


## 截断外端的最优幂与首项秩一

对定理一还有一个更强的双极限结论。固定 $M$，$R=\lfloor Lr\rfloor$。写
$$
   \Gamma_{r,L}=k Q_X\big(\mathcal L_\nu(X,V_{s_0})
                    -\mathcal L_\nu(X)\otimes\mathcal L_\nu(V_{s_0})\big).
$$
则存在 $c,C>0$，使全部充分大 $L$ 满足
$$
 cL^{-e-2}\le \liminf_{r\to\infty}\|\Gamma_{r,L}\|_{\rm var}
      \le\limsup_{r\to\infty}\|\Gamma_{r,L}\|_{\rm var}
      \le C L^{-e-2}.                                               \tag{12}
$$
首项在两端变量间秩一，内端因子完全已知。这个意义下，加入外端任意精细的截断划分信息并未改变只抽两站时的最优幂。

采用 [shape.md (5)](shape.md#低能部分的完整展开) 的记号，$\Delta$ 为磁维数，$W$ 为单位归一的热态二阶迹后裔。令
$$
 \begin{split}
 p(x,y)&=\frac{e(2e-1)(|x|^2+|y|^2)-e^2|x-y|^2}
                           {\sqrt{24e(e-1/2)}},\\
 a(x,y)&=c_\varepsilon |x-y|^{e-2\Delta},\qquad a_W=a\,p,\\
 D_r(t)&=r^{-6}\sum_{i,j\in A}(Q_Xt)(i,j)\,a_W(i/r,j/r),\qquad
           t_0(i,j)=p(i/r,j/r).
 \end{split}
$$
$D_r$ 是内站对上的有号测度。因 $e>2\Delta$，$a_W$ 在对角可连续取零。$D_r$ 的变差质量有界，且 $D_r(t_0)\ge c_1>0$ 于充分大 $r$。事实上 $p$ 立方不变，$a$ 只读格位移，故该配对是按位移加权的 $p$ 的条件方差之和，再乘 $r^{-6}$。在 $A_*=\{2<|x|_\infty<4\}$ 中选模长不同的两点及其充分小邻球。对所有满足 $\epsilon<|j-i|/r<2\epsilon$ 的位移，$\epsilon$ 足够小且固定，每个邻球含至少 $cr^3$ 个允许的内站 $i$，两球上的 $p(i/r,j/r)$ 相隔固定正量。这些位移至少有 $cr^3$ 个，且 $a$ 有正下界，遂得该断言。

令 $b$ 为去真空、翻号偶且立方不变空间中严格高于 $e+2$ 的下一能量。若无此层，任取 $b>e+2$。定义外端有号测度
$$
       Z_{r,L}(dv)=\frac{\int t_0(X)\,\Gamma_{r,L}(dX,dv)}
                            {D_r(t_0)} .
$$
则
$$
 \limsup_{r\to\infty}
       \|\Gamma_{r,L}-D_r\otimes Z_{r,L}\|_{\rm var}\le C_b L^{-b}.
                                                                    \tag{13}
$$
不要求外端限制划分自身的连续极限存在。

### 变动格核的内端弱极限

固定 $L$，任取随 $r$ 改变的有界测试 $t$，令 $w$ 为 $Q_Xt$ 再作交换平均。对应 $F_w$ 为前文的二次函数。将 $w$ 在各格点对的边长 $1/r$ 格胞上常值延拓，区域外置零。任意子列有进一步子列在弱星拓扑收敛到 $A_*^2$ 上的有界函数 $w_\infty$。对任意连续函数 $\psi$，
$$
      \int w_\infty(x,y)\psi(y-x)\,dx\,dy=0 .                       \tag{14}
$$
因为相应格和逐位移严格为零，格胞内变动由连续模控制。$w_\infty$ 仍立方不变且交换对称。

把 $F_w$ 预测到半径 $8r$ 的离散欧氏球面。其任一弱极限是连续二次磁列表
$$
         \int w_\infty(x,y)\sigma(x)\sigma(y)\,dx\,dy
$$
在相应半径八球面上的预测。这里连续磁列表积分可由有界简单核的逼近定义，列间的二次范数用四点 Wick 包络控制。为核对弱极限，先与固定的球外磁窗多项式配对。所有磁点的格胞矩核在固定紧区上有 $L^1$ 收敛。确实分离点构形上逐点收敛，Wick 和 $g_u/g_r\le C(r/u)^\gamma$ 给出各匹配的可积包络 $\prod |x_i-x_j|^{-2\gamma}$ 乘常数。离散对角也由该包络控制。对除头两点外的变量积分后，所得 $L^1$ 核可同有界的弱星收敛列配对。球外磁窗多项式在球外二次空间稠密，由磁窗的指数矩及柱函数稠密性。对格上配对也可先用 Taylor 多项式逼近固定磁窗特征函数，Wick 界使二次误差一致趋零。最近邻分隔保持这些球外配对。最后用 [格球面弱极限与球面芽逼近](../overlap.md#从格球面到球面芽)，弱极限向量属于球面芽，芽可由开球外读数逼近，故配对已唯一确定它。

由 [shape.md 的低能分类](shape.md#低能部分的完整展开)，立方平均后，能量至多 $e+2$ 的磁对系数除 $a_W$ 外，或者为零，或者只依赖两点距离。由 (14) 全部后一类消失。$W$ 分量在半径八的归一坐标中为
$$
       8^{-e-2}\int w_\infty(x,y)a_W(x,y)\,dx\,dy
          =8^{-e-2}\lim_{r\to\infty}D_r(t)
$$
（取上述子列）。若格上 $D_r(t)=0$，则此分量也消失，任何与 $W$ 简并的标量初级早已由 (14) 消去。

### 向任意外端分箱传递

固定一列 $Y$ 支在 $O_{s_0}$ 的双自旋与内部取边数上，$\|Y\|_1\le1$。则
$$
 \mathbb E[(F_w(\sigma)-F_w(\tau))Y]
    =\mathbb E[F_w(\sigma)\,\widetilde Y(\sigma)],\qquad
 \widetilde Y(z)=\mathbb E[Y\mid\sigma=z]-\mathbb E[Y\mid\tau=z] .
$$
右端为单份配对，$\widetilde Y$ 只读单份外自旋，$\|\widetilde Y\|_1\le2$。向半径 $s_0/C_0$ 的格球面预测，固定 $C_0$ 充分大，分离相对密度使其二次范数一致有界。只保留居中偶立方分量。对 $L$ 充分大，两预测球面间隔为固定倍率，于每个固定 $L$ 用球面弱极限与分离配对定理。由上一段给出的内端谱下界，
$$
 \limsup_r\sup_{\|t\|_\infty\le C_2,\ \|Y\|_1\le1}
      \left|\mathbb E[(F_w(\sigma)-F_w(\tau))Y]\right|
     \le C_3 L^{-e-2}.                                             \tag{15}
$$
附加条件 $D_r(t)=0$ 时右侧改为 $C_3 L^{-b}$。常数可依赖 $M,C_0,C_2$ 及相应截止能量，与 $L$ 无关。这里上确界先于取极限。若不成立，取趋于上极限的变动格读数，依上段抽取子列，极限配对通过倍率 $L/(8MC_0)$ 的径向传递，立即矛盾。

用 (5) 对每个外端分箱应用 (15)，把 $Y_\lambda$ 除以自身一阶范数，零范数项略去。因 $\sum_\lambda\|Y_\lambda\|_1\le C$ 且 (15) 先取上确界，求和后仍保留该界。边际积亦同。这就证明 (12) 的上界。对 (13) 只需把有限分箱上每个 $t_\lambda$ 换成
$$
          t_\lambda-\frac{D_r(t_\lambda)}{D_r(t_0)}t_0 .
$$
所得核一致有界且 $D_r$ 配对为零，故得所称余幂。

### 严格非零的首项

外端可读两站，取 $h(a,b)=p(\iota(a/R),\iota(b/R))$，$\iota x=x/|x|^2$。此处 $b$ 在 $h$ 的自变量中表示外站。函数有界且交换对称。以内端 $t_0$ 配对。设 $b_0(Y)$ 为 [shape.md](shape.md#非零的首项) 的正外端热系数，$Y$ 为外端连续坐标对，$\bar h$ 为 $h$ 的连续版本在密度 $b_0/\int b_0$ 下的平均。则
$$
    \Gamma_{r,L}(t_0\otimes h)
       = L^{-e-2}D_r(t_0)\int b_0(Y)(h(Y)-\bar h)^2\,dY
                      +o(L^{-e-2})+o_r(1) .                         \tag{16}
$$
这里先固定 $L$ 取 $r\to\infty$。具体地，按 [shape.md (3)–(4)](shape.md#抽样密度) 写出未归一化抽样密度 $D_L$ 和外端边际。外端排序不影响对称测试。取上段的任一弱星子列，内端以 $w_\infty$ 与 $D_L$ 配对，同时将 $h$ 减去它在真实外端边际下的平均。所有仅依距离的内系数由 (14) 消失，$W$ 项为
$L^{-e-2}a_W(X)b_0(Y)h(Y)$，更高谱尾在 $L^1$ 中为 $O(L^{-b})$。真实外边际均值趋于 $\bar h$。各误差对有界 $w_\infty$ 一致，故 (16) 表示两项相减的绝对值在取 $\limsup_r$ 后为 $o(L^{-e-2})$，不依赖子列。反演后的外端区域有内点，$p$ 在其上非常数，故积分严格正。由 $D_r(t_0)\ge c_1$ 及两测试的一致有界性，得到 (12) 的下界。
