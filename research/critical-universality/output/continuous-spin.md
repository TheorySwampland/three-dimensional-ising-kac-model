# 一族连续自旋模型在自身临界点的 Ising 磁场全律

下面给出能直接从单站分布和相互作用判定的例子。每个立方格点有六个实分量，定义中没有二值自旋。先验固定，温度只乘一个固定的、全平移不变的最近邻二体 Hamiltonian。取磁化时测量所有实分量。结论用[最近邻全极限](../input/README.md)，无需另一模型的共形极限或第二偶能量假设。

这里利用的是可精确消元的结构。两端求和的经典方法见 [Fisher, Transformations of Ising Models](https://doi.org/10.1103/PhysRev.113.969)，三维装饰格例子见 [Oitmaa 与 Zheng 的混合自旋研究](https://arxiv.org/abs/cond-mat/0305095)。下文给出本模型的判据及所有分量共同取极限的证明。这是改变单站状态空间的一族模型，没有解决[单站二值的固定远邻核](../ENTRY.md)问题。

## 一个具体的模型

记 $\mathcal E=\{\pm e_1,\pm e_2,\pm e_3\}$。在 $x\in\mathbb Z^3$ 放一枚连续自旋 $u_x\in[-1,1]^{\mathcal E}$，六个分量按立方体的面标号。相对于六份独立的 $[-1,1]$ 均匀概率，单站先验密度为
$$
        w(u)=\tfrac12\prod_{e\in\mathcal E}(1+u_e)
                       +\tfrac12\prod_{e\in\mathcal E}(1-u_e).
$$
取
$$
   H(u)=-\sum_x\sum_{j=1}^3 u_{x,e_j}u_{x+e_j,-e_j},
          \qquad m_x=\frac16\sum_{e\in\mathcal E}u_{x,e}.          \tag{1}
$$
Boltzmann 权为 $e^{-\beta H}$。每条边只耦合相对的两个面。各站的指标和空间方向同时作立方变换，保持模型不变。这里没有内部 $O(6)$ 对称性的要求。

令 $K_c$ 为单位最近邻三维 Ising 的临界无量纲耦合。取两个独立均匀变量 $U,V\in[-1,1]$。本模型的临界逆温是唯一正根
$$
           \frac{d}{d\beta}\log E e^{\beta UV}=\tanh K_c .        \tag{2}
$$
它严格大于 $K_c$。在这个点取零场自由态，则对题设同一非负非零 Schwartz 窗 $p$，
$$
   \boxed{\quad
     f\longmapsto
       \frac{\sum_x f(ax)m_x}
            {\operatorname{sd}\big(\sum_x p(ax)m_x\big)}
       \quad\Longrightarrow\quad X_{\rm nn}
           \quad\text{于 }\mathcal S'(\mathbb R^3).
       \quad}                                                       \tag{3}
$$
所有固定阶 Schwartz 窗混合矩也收敛。甚至把六个分量各自按相同的分母取场，它们的**联合**极限是同一枚 $X_{\rm nn}$ 重复六次。

## 允许变化的微观数据

令 $\rho$ 是 $[-1,1]$ 上任意对称概率，$1$ 属于其支撑。令 $h:[-1,1]\to[-1,1]$ 连续、奇且非减，取 $J>0$。以 $\rho^{\otimes6}$ 作基准，单站密度换为
$$
        w_h(u)=\tfrac12\prod_e(1+h(u_e))
                         +\tfrac12\prod_e(1-h(u_e)).
$$
各因子可取零。把 (1) 的 Hamiltonian 乘 $J$，先验在改变 $\beta$ 时保持不变。出现有限临界逆温的充要条件为
$$
                              h(1)^2>\tanh K_c .                   \tag{4}
$$
该条件成立时有 (3) 及其全部附加结论。特别是 $h(u)=u$ 时任意这样的 $\rho$ 都适用。可取任意正偶连续密度，或有不同大小和零值的离散自旋。单站密度满足 FKG 格条件。确实保留下面的辅助号时，$1+s h(u)$ 在 $(s,u)$ 上的二阶有序行列式非负，求和掉该号后仍成立，也可直接展开两项的乘积检验。跨站因子 $e^{\beta Juv}$ 同样具有该性质。

## 确定临界点

给每站添一个先验公平号 $\sigma_x$，给定号后该站各分量独立，单分量的先验为
$$
                      \rho_s(du)=(1+s h(u))\rho(du).
$$
这正好分解 $w_h$。加上相互作用以后，给定全部号，每条边上两个相对分量的联合律为
$$
        Q_{s,t}(du,dv)=
          \frac{e^{buv}\rho_s(du)\rho_t(dv)}{Z_{s,t}(b)},
                        \qquad b=\beta J .                         \tag{5}
$$
不同边仍相互独立，每个分量恰好只用一次。在有限自由盒内，出界而未配对的分量积分为一。这是自由边界对应自由边界的精确恒等式。

以下 $U,V$ 独立服从 $\rho$。由同时翻号对称，
$$
 \begin{split}
       Z_{s,t}(b)&=A(b)(1+st\,T(b)),\qquad A(b)=E e^{bUV},\\
       T(b)&=\frac{E[h(U)h(V)e^{bUV}]}{A(b)},\qquad
       K(\beta)=\operatorname{arctanh}T(\beta J).
 \end{split}                                                       \tag{6}
$$
因此辅助号恰好服从最近邻 Ising，耦合为 $K(\beta)$。对每个有限 $b$，四个 $Z_{s,t}$ 严格为正。无限格上同样有 Gibbs 态的对应。由实际自旋补号时，各站按上述两项的相对权独立抽号。在增广空间中，固定所有号后，不同边的分量按 (5) 独立。反过来，在任意有限站集内重抽号并同时积分接触该集的所有边分量，所剩条件权恰是这些边上 $Z_{s,t}$ 的乘积，故号的边际满足最近邻 DLR。由任一最近邻 Gibbs 态按 (5) 补出各边分量，检查同一组有限条件核便知得到原模型的 Gibbs 态。两次补全互逆。若有 $w_h=0$ 的局部构形，它们在任何 Gibbs 态下均为零测，可任定其补号核。

现证明 $T$ 从零严格增至 $h(1)^2$，这里假定 $h(1)>0$。在 $r=|U|,s=|V|$ 的独立原律上按 $\cosh(brs)$ 归一改权，记所得概率为 $\lambda_b$。则
$$
                T(b)=E_{\lambda_b}[h(r)h(s)\tanh(brs)] .
$$
$\lambda_b$ 正关联，因为 $\log\cosh(brs)$ 的混合偏导为
$b\tanh(brs)+b^2rs\,\mathrm{sech}^2(brs)\ge0$。微分后出现的协方差是上述被积函数与 $rs\tanh(brs)$ 的协方差，非负。直接微分被积函数的一项为
$E_{\lambda_b}[h(r)h(s)rs\,\mathrm{sech}^2(brs)]>0$。
又 $\lambda_b$ 在 $b\to\infty$ 时集中到 $(1,1)$，因为任何 $rs\le1-\epsilon$ 的质量与 $rs>1-\epsilon/2$ 相比指数小。故有 (4) 的判定，$h(1)=0$ 时直接为独立的边。若 $h(u)=u$，$T=A'/A$。均匀例子还满足 $T(b)<\tanh b$ 对 $b>0$ 成立，因 $rs<1$ 几乎处处。这就给 (2) 的严格温度差。

## 实际磁化检测同一条相界

固定 $b$。由 (5) 的共同翻号对称，实分量的条件均值是两个号的线性组合
$$
             E[u_{x,e}\mid\sigma]
                  =c_0\sigma_x+c_1\sigma_{x+e},
             \qquad c=c_0+c_1=E_{Q_{+,+}}U>0 .                   \tag{7}
$$
任何在 $(s,t)\mapsto(-s,-t)$ 下变号的二元函数都只有这两个 Walsh 系数。为证严格正性，在分子 $E[Ue^{bUV}(1+h(U))(1+h(V))]$ 中消去同时翻号为奇的项。按两个绝对值 $r,s$ 积分，余下为
$$
                      r h(r)\cosh(brs)+r h(s)\sinh(brs).
$$
第一项积分严格正，第二项非负。这里使用了 (4)。

因此任一平移不变 Gibbs 态中的 $E m_x$ 恰为辅助号磁化的 $c$ 倍。若 $K(\beta)>K_c$，最近邻的正相给出严格正的实际磁化，若 $K(\beta)\le K_c$ 则最近邻唯一态及上面的对应给出唯一态，磁化为零。临界点的消磁使用 [Aizenman、Duminil-Copin 与 Sidoravicius](https://arxiv.org/abs/1311.1937)。这同时识别了 Gibbs 唯一性与自发磁化的阈值。若用最大边界条件定义磁化，可在先验支撑上固定各分量为一，由 (4) 与 $1\in\operatorname{supp}\rho$ 知该点在支撑中，FKG 比较给最大态。由此 (6) 的唯一交点确是沿固定 (1) 温度射线的临界逆温。

## 测量所有连续分量时的误差

写 $\Sigma_a(f)=\sum_x f(ax)\sigma_x$，$V_a=\|\Sigma_a(p)\|_2$，以下均在临界点计算。只需最近邻的两项简单估计
$$
       \frac{a^{-3}}{V_a^2}\longrightarrow0,\qquad
       \|\Sigma_a(f)\|_q\le C_{p,q} V_a
                    \sup_y (1+|y|)^5 |f(y)|,\qquad 1\le q<\infty . \tag{8}
$$
第一项由临界磁化率无穷得到。具体地，取 $p$ 有严格正下盖的一枚小立方，在其内半立方的每站到任一固定格距 $L$ 内的站求和，用二点非负得到
$V_a^2\ge c a^{-3}\sum_{|x|\le L}\langle\sigma_0\sigma_x\rangle$
对一切充分小 $a$ 成立，最后令 $L\to\infty$。临界磁化率无穷也可由[有限集判据](https://arxiv.org/abs/1502.03050)直接看出。若临界二点可和，则在充分大格盒上，由有限盒自由二点不超过全格二点，从原点到内边界的二点和乘最大度已小于一。该有限集判据对稍大的逆温仍严格成立，违反临界性。第二项先在 $q=2$ 用同一小立方的格平移覆盖、二点非负和三角不等式，再用最近邻零场 Wick 上界，实窗取绝对值上包络。

记 $U_{a,e}(f)=\sum_x f(ax)u_{x,e}$。给定号后，去掉 (7) 的各边余量以无向边为单位独立、中心化且一致有界。因此对任一固定 $q\ge1$，
$$
 \begin{split}
      U_{a,e}(f)&=c\,\Sigma_a(f)+
           c_1\Sigma_a(f(\,\cdot-ae)-f)+N_{a,e}(f),\\
      \|N_{a,e}(f)\|_q&\le C_q\left(\sum_x|f(ax)|^2\right)^{1/2}.
 \end{split}                                                        \tag{9}
$$
第二式可由有界中心化变量的条件指数矩相乘得到，先取有限和再作二次极限。第二项在 (8) 的半范数下多出因子 $O_f(a)$。故
$$
      \frac{\|U_{a,e}(f)-c\Sigma_a(f)\|_q}{V_a}
                 \le C_{p,q,f}\left(a+\frac{a^{-3/2}}{V_a}\right)
                 \longrightarrow0 .                               \tag{10}
$$
对六分量平均仍成立，特别原模型的 $p$ 窗标准差与 $cV_a$ 之比趋一。该误差也作为随机温和分布趋于零。事实上右端的 $f$ 依赖由一个固定 Schwartz 半范数控制，故特征泛函在原点等度连续，且逐测试趋向常数一。用核空间上的连续性定理即可。也可对 Hermite 基将 (10) 的平方乘足够快的多项式衰减后求和，得到一枚负阶 Hilbert 范数下的均方趋零。

用[最近邻的方差单位推论](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Model/Tangent.lean#L74)及[全格距推论](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Limit/Equivalence.lean#L36)于 $\Sigma_a$ 得 (3)。由 (8)–(10) 的各次界得联合矩收敛。按[共同磁场的重构](reconstruction.md)，该场生成的连续理论也相同。若另需识别其它格上算子，仍要检验它们的归一化与插入极限。

## 二值装饰的对照

还可把单位立方格的每条边分成两段，原格点放 $\sigma_x=\pm1$，边中点放 $\tau_{xy}=\pm1$，两段的强度均为 $J>0$。此时
$$
 \begin{split}
   \sum_{\tau=\pm1}e^{\beta J\tau(s+t)}
        &=2\cosh(\beta J(s+t))
          =2e^{K(\beta)}e^{K(\beta)st},\\
          K(\beta)&=\tfrac12\log\cosh(2\beta J),\qquad
          \beta_c=\frac{\operatorname{arcosh}(e^{2K_c})}{2J},\\
   E[\tau_{xy}\mid\sigma]&=
           \tfrac12\tanh(2\beta J)(\sigma_x+\sigma_y) .
 \end{split}                                                       \tag{11}
$$
对原格顶点和中点都以其实际空间位置计磁化，按 (8)–(10) 处理测试的半格平移与独立余量，未归一和相对于 $\Sigma_a$ 的主系数恰为 $1+3\tanh(2\beta_c J)$。用全体站自己的 $p$ 标准差归一后仍是 (3)。

两个例子都依靠给定端点记录后边内的精确条件独立。特别是 (4) 对单站律有实质自由度，但仍限制在所给密度形式中。若在 (1) 中交叉耦合其它面，或改回单个二值自旋同时连接近邻和二步邻点，则 (5) 不再直接成立。
