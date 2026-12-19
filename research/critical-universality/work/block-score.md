# 局部独立标记与物理强度下的磁窗预测

[保持两层边际的预测](../output/predict.md)在误差下盖 (4) 中允许输入层携带独立的逐站标记。利用这一点，可以给每枚待预测的磁窗放一枚局部高斯标记。耦合中只增加一项任意小相对强度的磁窗配对，就可在自然的物理强度下获得全盒预测。两层各自的自旋及标记边际保持不变，新增熵代价可小于体积耦合的熵上盖。

这里改变了耦合。结论不涉及原耦合的条件协方差逆矩阵，也不证明预测具有局部性。

## 实验

设两种自旋律 $\mu,\nu$ 都支在有限格点集 $D$ 上。用任意两张有限磁窗表 $A_i(\sigma),B_j(\tau)$，均已中心化，二次范数至多 $C$。第一层另取独立标准正态表 $\xi=(\xi_j)$，第二层另取独立标准正态表 $\zeta=(\zeta_i)$。给定一项有限自旋代价 $S(\sigma,\tau)$，以及正数 $t_i,u_j$，记
$$
   H=S(\sigma,\tau)+\sum_i t_i\zeta_i A_i(\sigma)
                              +\sum_j u_j\xi_j B_j(\tau).
$$
在固定两边际 $\mu\otimes\gamma_\xi,\nu\otimes\gamma_\zeta$ 的全部耦合 $p$ 中最大化 $\mathbb E_p H-I_p$，其中 $I_p$ 为两组变量的互信息，$\gamma$ 表示相应的标准正态律。可令任一表为空。

**结论。** 唯一极大点满足
$$
 \begin{aligned}
  \mathbb E_p\operatorname{Var}_p(B_j\mid\sigma,\xi)
                 &=u_j^{-1}\mathbb E_p[\xi_j B_j]\le C/u_j,\\
  \mathbb E_p\operatorname{Var}_p(A_i\mid\tau,\zeta)
                 &=t_i^{-1}\mathbb E_p[\zeta_i A_i]\le C/t_i .
 \end{aligned}                                                        \tag{1}
$$
对任意有限读数 $F(\tau)$，也有
$$
     \mathbb E_p[\xi_j F]
         =u_j\mathbb E_p\operatorname{Cov}_p(F,B_j\mid\sigma,\xi).
                                                                        \tag{2}
$$
这两式不需要正关联。

## 证明

先固定自旋联合表 $q(\sigma,\tau)$ 及两张三元表 $p(\sigma,\tau,\xi),p(\sigma,\tau,\zeta)$。给定双层自旋后让 $\xi,\zeta$ 条件独立，保持代价与边际，且使总互信息最小。事实上总互信息分解为
$$
 I(\sigma;\tau)+I(\xi;\tau\mid\sigma)+I(\zeta;\sigma\mid\tau)
                         +I(\xi;\zeta\mid\sigma,\tau).
$$
极大点存在。两边际固定给紧性，熵下半连续，目标的线性部分在此集合上弱连续，因为正态尾对所有耦合一致可积。独立表给有限目标，严格凹性给唯一性。

固定极大点的 $q$。给定 $\sigma$，只就条件律 $p(\xi,\tau\mid\sigma)$ 优化。它要有边际 $\gamma_\xi$ 及 $q(\tau\mid\sigma)$，代价项为 $\sum_j u_j\xi_j B_j(\tau)$。在后者有限支撑 $T$ 上存在正数 $b_\tau$，使
$$
 p(\tau\mid\sigma,\xi)=
 \frac{b_\tau\exp(\sum_j u_j\xi_j B_j(\tau))}
      {\sum_{v\in T}b_v\exp(\sum_j u_j\xi_j B_j(v))}.
                                                                        \tag{3}
$$
确实以 $c_v=\log b_v$ 为变量，将分母的对数取正态期望，再减 $\sum_v q(v\mid\sigma)c_v$。固定 $\max c_v=0$，第一项下盖零，第二项带负号后在 $\min c_v\to-\infty$ 时趋于正无穷，故可取极小。函数沿常数平移不变，对各个 $c_v$ 求导为零就给出要求的边际。由相对熵非负，(3) 在此边际下最优。另一方向同理。

现在在 (3) 中对 $\xi_j$ 求导，条件均值的导数恰为 $u_j$ 乘条件协方差。给定 $\sigma$ 时 $\xi$ 的边际是标准正态，积分分部就给 (2)，再用 Cauchy 得 (1)。


## 格网和代价

在同一张边长 $n$ 的不交立方格网 $C_j$ 上，用[两层预测](../output/predict.md#不同律时每片格网的局部预测误差)的磁窗 $A_j=B_{1,j}, B_j=B_{2,j}$。记
$$
 S=\lambda\sum_{z\in D}\sigma_z\tau_z,\qquad
        T=\lambda n^3 g_1(n)g_2(n),\qquad
        t_j=u_j=\epsilon T .
$$
新增代价正好是把第一层输入的 $\sigma_z$ 在 $C_j$ 加上 $\epsilon g_1(n)\xi_j$ 后与第二层原自旋配对，再对相反方向加同样的交叉项。两枚标记之间不加入乘积。可将标记放在每个格胞中心。只要 $T\to\infty$，例如取 $\epsilon=T^{-1/2}$，则标记强度相对于该尺度磁单位趋零，而 (1) 仍给全部格胞同时有
$$
          \mathbb E_p\operatorname{Var}_p(B_{2,j}\mid\sigma,\xi)
                         \le C T^{-1/2} .                            \tag{4}
$$
反向相同。若 $T$ 是 $n$ 的一个正幂，这也是严格幂小的误差。在较小尺度嵌套加入有限多张窗表时，(1) 仍逐窗成立，每站可带一列独立标记。

记 $N$ 为格胞数。取独立耦合及零场自旋时目标为零，故极大点 $I_p\le\mathbb E_p H$。对 $2S$ 单独用熵变分上盖，又有
$$
               I_p\le \log\mathbb E_{\mu\otimes\nu}e^{2S}
                                   +4C N\epsilon T .                 \tag{5}
$$
在[双层小盒估计](coupling.md#双层小盒的一致估计)下，取最大二幂 $l$ 使 $\lambda l^3g_1(l)g_2(l)\le c_0$，$c_0>0$ 固定足够小。若 $\lambda\to0,\ T\to\infty$，则 $l\ll n$，该对数配分上盖为 $C|D|/l^3$。由 $g_i(n)\lesssim g_i(l)$ 及 $Nn^3\le |D|$，
$$
                      N\epsilon T\le C\epsilon |D|/l^3 .
$$
故新增项在这个上盖中可忽略。

另可单独比较两次实验的联合律。记 $p_0$ 为只用自旋代价 $S$ 的最优表，将它与两组独立标记作乘积，记为 $\widetilde p_0$。有
$$
 \begin{split}
      D_{\rm KL}(p\Vert\widetilde p_0)
         +D_{\rm KL}(\widetilde p_0\Vert p)
       &\le \mathbb E_p(H-S)\\
       &=(\epsilon T)^2\sum_j
          \left(
             \mathbb E_p\operatorname{Var}(B_j\mid\sigma,\xi)
            +\mathbb E_p\operatorname{Var}(A_j\mid\tau,\zeta)
          \right)\\
       &\le 2C N\epsilon T .
 \end{split}                                                        \tag{6}
$$
事实上对任一代价 $U$，记 $G_U(p)=\mathbb E_p U-I_p$。若 $p$ 最优且 $q$ 有相同边际，则 $G_U(p)-G_U(q)\ge D_{\rm KL}(q\Vert p)$。取 $r=(1-s)p+sq$，目标 $G_U(r)$ 比线性插值多
$(1-s)D_{\rm KL}(p\Vert r)+sD_{\rm KL}(q\Vert r)$，故用最优性再令 $s\downarrow0$ 即得。应用于两次实验并相加，因 $\mathbb E_{\widetilde p_0}(H-S)=0$ 得第一行。余下用 (1)。特别可将 $\epsilon T$ 选成任意慢发散的量而保持 (4) 的误差趋零，此时 (4) 右端相应改成 $C/(\epsilon T)$。

按照[格网局部下盖 (4)](../output/predict.md#不同律时每片格网的局部预测误差)，若两律不同，则在指定方向，尽管有 (4)，重抽格胞固定倍邻域以外的第一层自旋**和标记**仍须在每片足够大的格网中造成固定正比例的预测损失。(6) 允许每个格胞的相对熵增长，不能据此把标记删除。
