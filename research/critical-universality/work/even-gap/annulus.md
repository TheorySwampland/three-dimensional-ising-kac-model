# 原标记律的两个参考带足以精确还原自旋配对

## 结论

直接取原题的 $A,B,\nu,k$，写 $x=r/R$、$e$ 为最低正偶能量，已知 $1<2\Delta<e<2$。在 $\nu$ 下，两端独立地从每枚标记簇的本端参考带足迹各均匀抽一站。在 $A$ 的诱导实开图中记录内端两站的局部块组成的无序站集对 $U$，外端对 $B$ 同样得 $V$。只保留两块占据，不保留抽样站、两块次序、类型、开边或其它划分。下文可按需要保留实际坐标，或把每端分别模去立方群。

本稿给出两种结论。

* **原格一致的双向比较。** 对任意非空连通 $C\subset A,\ D\subset B$，写 $F_C$ 为单份自旋在 $C$ 常号的指标除以本身概率，$F_D$ 同理，$\mathscr C$ 为立方平均。记
  $$
   \begin{split}
       S(f,h)&=K(f,h)-K(f,h_0)K(f_0,h)/k,\\
       M_{\rm c}&=\sup_{C,D}|S(\mathscr C F_C,\mathscr C F_D)|.
   \end{split}
  $$
  构造只读 $U,V$ 的非负立方不变读数 $\phi_C,\psi_D$，分别有 $\mathbb E_\nu\phi_C,\mathbb E_\nu\psi_D\le C_*$。令 $D_{\rm c}=k\sup_{C,D}|\operatorname{Cov}_\nu(\phi_C,\psi_D)|$。则每个 $3<q<e+2$ 都有
  $$
      \boxed{\quad |D_{\rm c}-M_{\rm c}|
                  \le C_* k M_{\rm c}+C_q x^q .\quad}               \tag{1}
  $$
  常数和充分大的 $r,R/r$ 下限与两模板大小、稀有程度及下文所选增站次序无关。故严格跨三对这两族测试等价。读数有统一一次矩，未要求二次矩有界。
* **全部自旋测试的有限还原。** 若保留两端实际坐标，给定 $k$、上述占据联合律及单端自旋律，就能在任意固定的充分分离尺度上精确恢复原题每个 $S(f,h)$，从而恢复整个 $\mathcal S(r,R)$。需要的联合资料只有两个参考带的占据记录。用外壁容斥直接给出的范数代价至多 $\exp(C(r^2+R^2))$，因此此项还原没有把 (1) 的一致比较推广到原题的整个单位球。

## 每次加一站

记 $U_C^{\rm cst}$ 为常号指标，$d_C$ 为其概率，$F_C=U_C^{\rm cst}/d_C$。$\kappa_C$ 为在 $C$ 的诱导图上独立 Bernoulli 开边时连通的概率，参数为 $1-e^{-4\beta_c}$。给定 $C\subset H$，记 $b(C\mid H)$ 为同参数独立开边下，条件于 $H$ 连通时 $C$ 的诱导图也连通的概率。$C\not\subset H$ 时置零。双份实开图中 $C$ 的诱导图连通的无条件概率为 $\kappa_C d_C^2$，所以 $d_C$ 也可以单端连通率标定。

对每个 $C$ 任选一条从单站到 $C$ 的增站链 $C_0,\ldots,C_n=C$，每步 $C_i=C_{i-1}\cup\{z_i\}$，选邻站 $y_i\in C_{i-1}$。若 $U=\{H,H'\}$，写 $H(y)$ 为含 $y$ 的那一块，定义
$$
 \begin{aligned}
      a_i(U)&=\frac{\mathbf1_{\{y_i,z_i\ \text{分落两块}\}}}
                            {|H||H'|}\ b(C_{i-1}\mid H(y_i)),\\
      c_i&=\frac{4\kappa_{C_{i-1}}d_{C_{i-1}}d_{C_i}}{v_r^2},
               &\Phi_C&=\sum_{i=1}^n a_i/c_i,\qquad
                     \phi_C=\mathscr C\Phi_C .
 \end{aligned}                                                      \tag{2}
$$
无贡献项置零。$\mathscr C\Phi_C$ 指把所选整条链及邻站一起作立方变换后平均。外端记链 $D_0,\ldots,D_m=D$，相应的量为 $a'_j,c'_j,\Psi_D,\psi_D$，用 $v_R$ 归一。

写 $I f=(f(\sigma)-f(\tau))/\sqrt2$、$W_{\{u,v\}}=I(\sigma_u\sigma_v)$，以及 $f\wedge h=(f(\sigma)h(\tau)-f(\tau)h(\sigma))/\sqrt2$。内端读数 $a$ 的双份列为
$$
      X_a=\frac{2}{v_r^2}
           \mathbb E\!\left[\sum_{\{u,v\}\subset A}W_{\{u,v\}}
                 a(\{H(u),H(v)\})\ \middle|\ \sigma,\tau\right] ,
$$
$H(u),H(v)$ 为 $A$ 内局部块，同块的项置零。外端相应记 $Y_{a'}$。由 [relative.md (4)–(5)](relative.md#去掉抽站和开边随机数) 及 [contrast.md (5)](contrast.md#两层常号事件的外积)，
$$
 \begin{split}
       \mathbb E[X_aY_{a'}]&=k\,\mathbb E_\nu[aa'],\qquad
                     X_1=I f_0,\qquad Y_1=I h_0,\\
       X_{a_i}&=c_i F_{C_i}\wedge F_{C_{i-1}},\qquad
       Y_{a'_j}=c'_j F_{D_j}\wedge F_{D_{j-1}} .                    \tag{3}
 \end{split}
$$
简述归一。两端抽站抵消四个标记簇大小，给定无号记录，$W$ 之积的赋色均值是 $2\mathbf1_J$。再给定两份自旋和局部划分，固定两块间的 $W$ 恒定，求和消去 $|H||H'|$。给定划分后块内边服从 Bernoulli 律条件于连通，故 $b$ 恰给内部连通指标的条件均值。该连通事件迫使两份自旋都在 $C_{i-1}$ 上常号。用 $U_{C_{i-1}}^{\rm cst}\sigma_{y_i}\sigma_{z_i}=2U_{C_i}^{\rm cst}-U_{C_{i-1}}^{\rm cst}$ 即得 (3)。

令
$$
       u_i=K(F_{C_i},h_0),\qquad v_j'=K(f_0,F_{D_j}),\qquad
       Q_{ij}=\mathbb E[F_{C_i}F_{D_j}],\qquad
            Q_{ij}^0=1+u_i v_j'/k .
$$
对表 $Q$ 用邻格行列式
$$
        \mathscr D_{ij}Q=Q_{ij}Q_{i-1,j-1}-Q_{i-1,j}Q_{i,j-1}.
$$
展开 (3) 的两个外积并分别与常数列配对，得
$$
 \begin{aligned}
    u_i-u_{i-1}&=k\,\mathbb E_\nu[a_i/c_i],&
    v'_j-v'_{j-1}&=k\,\mathbb E_\nu[a'_j/c'_j],\\
    \mathscr D_{ij}Q&=k\,\mathbb E_\nu[a_i a'_j/(c_i c'_j)],&
    \mathscr D_{ij}Q^0&=(u_i-u_{i-1})(v'_j-v'_{j-1})/k .
 \end{aligned}                                                      \tag{4}
$$
初值 $u_0=v_0'=0$，两表在两条坐标轴都等于一。特别地
$$
      \mathbb E_\nu\Phi_C=u_n/k,\qquad
      \mathbb E_\nu\Psi_D=v'_m/k .
$$
由 [finite-thermal.md (1)–(2)](../finite-thermal.md#记号与结论) 及 $k\asymp P(r,R)$，有 $u_n,v'_m\le C_* k$，$Q_{nm}\le1+C_* k$。这里 $F_C,F_D$ 的一次范数恰为一，两个参考平方的一次范数有统一上盖。逐项旋转后仍成立，故有开头的一次矩界。

## 正性与两次离散分部求和

令 $S_{ij}=Q_{ij}-Q^0_{ij}=S(F_{C_i},F_{D_j})$，$M=\max_{i,j}|S_{ij}|$。以下先不作任何立方平均。记 $\Delta_1,\Delta_2$ 为两个方向向后差分，例如 $\Delta_1 Q_{ij}=Q_{ij}-Q_{i-1,j}$。由 (4) 两张表的所有邻格行列式都非负，表元严格正。因此 $\Delta_1\Delta_2\log Q\ge0$，且轴上 $\log Q=0$，故 $\Delta_1 Q,\Delta_2 Q\ge0$。再由
$$
   \mathscr D_{ij}Q=Q_{i-1,j-1}\Delta_1\Delta_2 Q_{ij}
                     -\Delta_1 Q_{i,j-1}\Delta_2 Q_{i-1,j}
$$
有 $\Delta_1\Delta_2 Q\ge0$。同理于 $Q^0$。所以两表的混合差分各自总和均至多 $C_* k$。

令 $\sum_{i,j}$ 遍历 $1\le i\le n,\ 1\le j\le m$。由 (4) 严格有
$$
 \begin{aligned}
   k\operatorname{Cov}_\nu(\Phi_C,\Psi_D)-S_{nm}
     &=\sum_{i,j}(\mathscr D_{ij}Q-\mathscr D_{ij}Q^0)
                            -\sum_{i,j}\Delta_1\Delta_2 S_{ij}\\
     &=\sum_{i,j}\big[
        (Q_{i-1,j-1}-1)\Delta_1\Delta_2 S_{ij}
            +S_{i-1,j-1}\Delta_1\Delta_2 Q^0_{ij}\\
     &\hspace{16mm}
            -\Delta_1 S_{i,j-1}\Delta_2 Q_{i-1,j}
            -\Delta_1 Q^0_{i,j-1}\Delta_2 S_{i-1,j}\big] .
 \end{aligned}                                                      \tag{5}
$$
每项和的绝对值都至多 $C_* k M$。对第一项写
$Q_{i-1,j-1}-1=\sum_{a<i,b<j}\Delta_1\Delta_2 Q_{ab}$，交换求和。每个混合差分所乘的 $S$ 的尾矩形差至多 $4M$。第二项直接用混合差分总和。对第三项写
$\Delta_2 Q_{i-1,j}=\sum_{a<i}\Delta_1\Delta_2 Q_{aj}$，每个混合差分所乘的尾和是 $S_{n,j-1}-S_{a,j-1}$，至多 $2M$。第四项同理。得到
$$
       \boxed{\quad
       |k\operatorname{Cov}_\nu(\Phi_C,\Psi_D)-S(F_C,F_D)|
                 \le C_* k\,\max_{i,j}|S(F_{C_i},F_{D_j})| .
       \quad}                                                       \tag{6}
$$
这一步不需要假设变差或相对概率比的衰减。系数 $1/c_i$ 可以任意大，未把各格误差按站数累加。

### 恢复立方对称

对任一对模板有
$$
    S(F_C,F_D)=S(\mathscr C F_C,\mathscr C F_D)
                 + K((1-\mathscr C)F_C,(1-\mathscr C)F_D).
$$
因为两参考平方立方不变，两个不同类型的交叉配对为零。对任意小 $\epsilon>0$，第二项模至多 $C_\epsilon x^{2-\epsilon}$，常数与模板无关。确实先向相隔固定比例的格球面 $\Sigma_{C_0 r},\Sigma_{R/C_0}$ 预测，$C_0$ 固定充分大。原函数一次范数至多二，由分离密度上盖，两列预测的二次范数有统一上盖。两者属于单份翻号偶空间中立方不变部分的正交补，由 [transfer.md 末节](transfer.md#双副本的任意端点读数) 所用的谱底至少二及单步合成即得。另一方面，$k\le C_\epsilon x^{e-\epsilon}$，由 [norm.md 的球面传递](norm.md#下界与球面传递) 对最低层的上盖，或 [transfer.md (5)](transfer.md#与原问题的比较) 附近的 $w_1\asymp k$ 及同一单步估计。

于是对两条链独立旋转，(6) 右端一致至多 $C_* k(M_{\rm c}+C_\epsilon x^{2-\epsilon})$。平均后为
$$
   \left|k\operatorname{Cov}_\nu(\phi_C,\psi_D)
                    -S(\mathscr C F_C,\mathscr C F_D)\right|
               \le C_* k M_{\rm c}+C_q x^q,\qquad 3<q<e+2 ,
$$
取 $e+2-2\epsilon>q$。再取上确界即 (1)。若只知道 (1) 右端中的 $D_{\rm c}$ 有严格超过三的幂，可取 $R/r$ 足够大使 $C_* k<1/2$ 后吸收。反向直接成立。这里跨三的是非立方误差。把 $M_{\rm c}$ 本身压到三次以上仍需另外的估计。

## 两张薄壁与所有自旋读数

在保留实际坐标的实验中，由 (4) 的单端边际先得所有 $u_i,v'_j$，并从两坐标轴起逐格算出
$$
            Q_{ij}=\frac{Q_{i-1,j}Q_{i,j-1}
                      +k\,\mathbb E_\nu[a_i a'_j/(c_i c'_j)]}
                       {Q_{i-1,j-1}} .                             \tag{7}
$$
分母至少一。遍历连通集和邻站，故已恢复 $A,B$ 内任意两连通模板的所有 $S(F_C,F_D)$。这是 [multiplicity.md (5)](multiplicity.md#从局部增量的行列式恢复单份配对) 在原归一及参考平方下的版本。还要说明为何原题的支撑在两个参考带以外也能处理。

取 $a=\lfloor3r\rfloor,\ b=\lfloor3R/8\rfloor$。定义内端两张壁
$$
       H_i=Q_a\setminus Q_{a-1},\qquad
       S_i=\{y\notin Q_a:\operatorname{dist}_1(y,Q_a)=1\},
$$
和外端两张壁
$$
       H_o=Q_b\setminus Q_{b-1},\qquad
       S_o=Q_{b-1}\setminus Q_{b-2}.
$$
它们分别位于 $A,B$ 内，$H_i,H_o$ 都连通，每个 $S$ 站都有一个对应 $H$ 中的邻站。这里 $S$ 作为集合的下标 $i,o$ 分别指内、外端。内端对给定 $Q_a^c$ 自旋取条件期望，外端对给定 $Q_{b-1}$ 自旋取条件期望。最近邻性给
$$
      \mathbb E[f\mid\sigma_{Q_a^c}]=g_i(\sigma_{S_i}),\qquad
      \mathbb E[h\mid\sigma_{Q_{b-1}}]=g_o(\sigma_{S_o}) .
$$
两者均为偶函数。外端若读无限区，可先以有限柱偶函数在二次范数中逼近，再利用条件期望的收缩取极限。关于无限补集的条件独立也可直接对有限内域用最近邻 Gibbs 条件律并按内壁分解。

对其中一端省略下标，取 $S$ 上一个符号表 $s$，令 $S_\pm=\{x:s_x=\pm1\}$。定义
$$
    Y_s=\mathbf1_{\{\sigma_H\equiv\xi,\ \sigma_S=\xi s
                                    \text{ 对某个 }\xi=\pm1\}}
        =\sum_{J\subset S_-}(-1)^{|J|}\,
                           U_{H\cup S_+\cup J}^{\rm cst}.           \tag{8}
$$
这是普通容斥。所用每个站集都连通，且完全在对应参考带中。令 $\mathcal E$ 表该端上述条件期望，$\rho_s=\Pr(\sigma_H\equiv+1\mid\sigma_S=s)$。由于 $S$ 已分隔 $H$ 与所有其余给定自旋，且原律翻号对称，
$$
               \mathcal E Y_s=\rho_s\mathbf1_{\{\sigma_S=\pm s\}},
                                \qquad \rho_s>0 .
$$
故将 $f$ 替换为 $\sum_{s/\pm}g_i(s)Y_s/\rho_s$，将 $h$ 替换为外端相应和，保持其各自条件期望。对 $K(f,h)$ 可以先后替换两端，对 $K(f,h_0)$ 只替换内端，对 $K(f_0,h)$ 只替换外端。因为 $h_0$ 在 $Q_a^c$ 内且 $f_0$ 在 $Q_{b-1}$ 内，所有配对不变。由 (8) 改写成 $F_C,F_D$ 的线性组合，即完成所称全部还原。若 $f,h$ 已立方不变，可在替换后分别立方平均，因两个条件算子都与群作用交换。

最后对单份 $\|f\|_2,\|h\|_2\le1$，最近邻有限能量给 $\Pr(\sigma_S=s)\ge c^{|S|}$，$\rho_s\ge c^{|H|}$，其中 $c>0$ 固定。由二次收缩，$|g(s)|\le c^{-|S|/2}$。每端至多 $2^{|S|}$ 个表，每表容斥项数至多 $2^{|S|}$，改写为归一常号函数只需乘 $d_C\le1$。这证明两端系数绝对和之积至多 $\exp(C(r^2+R^2))$。该上盖随壁面积增长，未得到对原题全体函数无损的严格幂。
