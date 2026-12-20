# 一次带噪观测后只比较原点的后验磁化

取两枚**固定**有限程、零场、立方对称的临界铁磁 Ising 模型，使用无限体积自由态 $\mu_i$，$i=1,2$。第一枚可取最近邻，第二枚可取 $0<|z|_1\le2$ 等权。下文假定第一枚归一磁场有全极限。采用[入口](../../ENTRY.md)的共同非零非负 Schwartz 窗 $p$。写
$$
 v_{i,R}^2=\operatorname{Var}_{\mu_i}\left(\sum_z p(z/R)\sigma_z\right),
 \qquad a_{i,R}=R^{3/2}/v_{i,R},\qquad
           g_i(r)=\sqrt{G_i(0,\lfloor r\rfloor e_1)} .
$$

## 判据

只从第一枚核抽一次自旋表 $\sigma\sim\mu_1$，加独立的标准高斯表 $Z$，
$$
                  Y_z=Z_z+a_{1,R}\sigma_z .
$$
两枚核都读**同一张** $Y$。第 $i$ 枚核在自身精确临界点上加无量纲实外场 $h_z=a_{i,R}Y_z$，记此时原点磁化为 $m_{i,R}(Y)$。该读数处处有定义，可以先只在 $Q_M$ 加场，再令 $M\to\infty$。令 $\mathsf P_{i,R}$ 为 $\sigma$ 改从 $\mu_i$ 抽取、系数也用 $a_{i,R}$ 时的观测律。

**定理。** 在下列单层输入下，以下三件事等价。

1. 按各自 $v_{i,R}$ 定标，两个临界磁化场同趋一个全极限于 $\mathcal S'(\mathbb R^3)$，含全部 Schwartz 混合矩。
2. 只作一个剂量、一个位置的比较，
   $$
    \boxed{\quad J_R=
       \mathbb E_{\mathsf P_{1,R}}\left|
                \frac{R^3}{v_{1,R}}m_{1,R}(Y)
                  -\frac{R^3}{v_{2,R}}m_{2,R}(Y)\right|^2
                         \longrightarrow0 .\quad}                 \tag{1}
   $$
3. 带噪律的每站相对熵满足
   $$
    \boxed{\quad R^3 h_R\longrightarrow0,\qquad
    h_R=\lim_{M\to\infty}
       \frac{D((\mathsf P_{1,R})_{Q_M}\Vert(\mathsf P_{2,R})_{Q_M})}
            {|Q_M|} .\quad}                                       \tag{2}
   $$
   这里 $D(P\Vert Q)=\int\log(dP/dQ)\,dP$，极限存在。

两量 $J_R,R^3 h_R$ 一致有界。两方向可以对调。若两枚核各自有全极限，则任一条件中的趋零可以换成下极限零。条件 (1) 可将磁化的外场截到 $Q_{\lceil R^2\rceil}$，增加 $o(1)$ 误差。这里的噪声含有第一枚核的自旋信号，与[共同独立随机场的比较](../disagreement.md)有区别。证明不要求变体有全极限或任一谱隙。尚未证明指定两种不同相互作用满足 (1)。

**单层输入。** 取[空边稿](half.md#单层输入)的二点可比、严格幂、全正壁单臂、零场偶相对协方差、沿场律收敛列的二点核强 $L^2$ 收敛，以及 Wick 上盖。特别
$$
 c(r/s)^\gamma\le g_i(s)/g_i(r)\le C(r/s)^\alpha,\qquad
 1/2<\alpha<\gamma<3/4,\qquad v_{i,R}\asymp R^3g_i(R).
$$
另用[任意共同实场的 Ding–Song–Sun 比较](https://arxiv.org/abs/2107.09243)的定理 1.1 与推论 1.3。在任意共同实场下，有限盒两端取全正与全负壁的内点磁化之差至多为零场下的差，且截断二点逐项不超过对应零场二点。也用实场下的 FKG。下文的 Gaussian 估计直接证明。

## 后验与截断

记剂量为 $u\in[0,1]$，临时把 $a_{i,R}$ 简记为 $a_i$，并令 $\mathsf P_i^u$ 对应 $\sqrt u\,a_i$ 代替 $a_i$。对有限站集 $B$，$\mathsf P_i^u$ 的边际相对于标准独立高斯测度 $\gamma_B$ 的密度为
$$
 h_{i,B}^u(y)=E_{\mu_i}\exp\left(
        \sqrt u\,a_i\sum_{z\in B}y_z\sigma_z-\tfrac12 u a_i^2|B|\right).
$$
故 $\partial_{y_z}\log h_{i,B}^u=\sqrt u\,a_i\,m_{i,z,B}^u$，其中 $m$ 是加场 $\sqrt u\,a_i y$ 仅在 $B$ 内时的磁化。实场比较及全正壁上界给
$$
  \big|m_{i,z,B}^u(y)-m_{i,z,B'}^u(y)\big|\le C g_i(l)
     \quad\text{若 } Q_l(z)\subset B\cap B'.                        \tag{3}
$$
只要两实场在 $Q_l(z)$ 上相同就成立。由 DLR，外部条件改变只可在两极端壁之间变动。故全格极限 $m_{i,z}^u(y)$ 对所有观测表存在，(3) 同样适用，且在 $u=1,z=0$ 就是 (1) 的 $m_{i,R}$。这一点在第二枚模型读到第一枚观测表时尤其必要，不能任取只对自己边际几乎处处有定义的条件期望版本。

## 由同律到单站及每站比较

先在 $B=Q_{\lceil KR\rceil}$ 上取固定 $K\ge2$。对两份独立自旋 $\sigma\sim\mu_i,\tau\sim\mu_j$ 写
$$
                T_{ij}=a_i a_j\sum_{z\in B}\sigma_z\tau_z .
$$
直接作高斯积分，
$$
 \begin{aligned}
 \langle h_{i,B}^u,h_{j,B}^u\rangle_{\gamma_B}
    &=\mathbb E\exp(u T_{ij}),\\
 \langle\nabla h_{i,B}^u,\nabla h_{j,B}^u\rangle_{\gamma_B}
    &=u\,\mathbb E[T_{ij}\exp(u T_{ij})].
 \end{aligned}                                                     \tag{4}
$$
由[空边稿 (9)](half.md#从全律到一半)，每个固定 $K$ 和固定 $A<\infty$ 有 $\sup_{i,j,R}\mathbb E\exp(A|T_{ij}|)<\infty$，若两场同律收敛，三种 $T_{ij}$ 亦同律收敛。具体是将该处格胞常值场的支撑从单位盒换为 $Q_K$，每个切去的高频内积的二阶矩由两份二点强 $L^2$ 的尾控制，固定维投影只用磁窗收敛。指数矩证明仍将大盒分成边长 $\delta R$ 的小盒分色，$\delta$ 先取充分小，盒数依赖 $K,A$。因此同律时对于每个固定 $u$，
$$
       \|h_{1,B}^u-h_{2,B}^u\|_2+
              \|\nabla h_{1,B}^u-\nabla h_{2,B}^u\|_2\to0 .         \tag{5}
$$

还须能除以密度。实场磁化关于 $y$ 的欧氏梯度满足
$$
 \|\nabla m_{i,z,B}^u\|^2
       \le a_i^2\sum_{w\in B} G_i(z,w)^2
       \le C_K a_i^2 R^3g_i(R)^4\le C'_K g_i(R)^2 .
$$
第一项由截断二点比较，第二项用 $4\gamma<3$。作为高斯表的函数，磁化是奇的，故对每个固定阶其高斯矩范数至多 $C_{K,p} g_i(R)$。也可只用高斯 Poincaré 对该函数再对其二次、四次幂迭代。由 (4) 的密度二次界及 Cauchy，
$$
    \mathbb E_{\mathsf P_1^u}\|
           (a_i m_{i,z,B}^u)_{z\in B}\|_{\ell^2}^4\le C_K           \tag{6}
$$
一致于 $u$。确实每个坐标的四次矩至多 $C_K a_i^4g_i(R)^4\le C'_K R^{-6}$。

固定 $u>0$，简写 $h_i=h_{i,B}^u$。在 $\delta\le h_1\le M$、$|h_2/h_1-1|\le\delta$ 上，
$$
  \|\nabla\log h_1-\nabla\log h_2\|
      \le \|\nabla h_1-\nabla h_2\|/h_1+\delta\|\nabla\log h_2\| .
$$
在 $\mathsf P_1^u$ 下右侧第一项在该事件的平方积分至多 $\delta^{-1}\|\nabla h_1-\nabla h_2\|_2^2$，第二项用 (6)。事件的补集在 $\mathsf P_1^u$ 下概率至多 $\delta+C_K/M+\delta^{-1}\|h_1-h_2\|_1$，可再用 (6)。送 $R\to\infty$ 再调 $M,\delta$，得到
$$
    \mathbb E_{\mathsf P_1^u}\sum_{z\in B}
        |a_1m_{1,z,B}^u-a_2m_{2,z,B}^u|^2\longrightarrow0 .
$$
只在 $Q_R$ 上将两磁化换成全格值，(3) 给误差向量的平方范数至多 $C K^{-2\alpha}$，常数与 $K$ 无关。由平移不变性并送 $K\to\infty$，有
$$
   J_R(u):=R^3\mathbb E_{\mathsf P_1^u}
       |a_1m_{1,0}^u-a_2m_{2,0}^u|^2\to0 .
$$
这给 (1)。无论是否同律，取 $K=2$ 用 (3)、(6)，都有 $\sup_{R,u}J_R(u)<\infty$。取 $l=\lceil R^2\rceil$ 时，(3) 加 Cauchy 给 (1) 截断的误差 $O(R^{-\alpha})$。

## 两个高斯恒等式

在有限维欧氏空间中，令两份信号 $S_i$ 具有任意有限支撑概率律。以标准布朗增量在时刻 $u$ 的密度为 $\gamma_u$，只用 $\partial_u\gamma_u=\tfrac12\Delta\gamma_u$。考虑
$$
 H_i(u,y)=\mathbb E e^{y\cdot S_i-u|S_i|^2/2},\quad
 q_i=H_i\gamma_u,\quad b_i=\nabla\log H_i.
$$
$q_i$ 是 $u S_i+\sqrt u\,Z$ 的密度，故 $u>0$ 时可同时缩放回 $Z+\sqrt u\,S_i$。有
$$
   \partial_uH_i=-\tfrac12\Delta H_i,\qquad
   \partial_u q_i=\tfrac12\Delta q_i-\nabla\cdot(q_i b_i).
$$
由此对 $\int q_1\log(q_1/q_2)$ 微分，分部积分，写 $r=q_1/q_2$，得
$$
  \frac{d}{du} D(q_1\Vert q_2)
    =\int q_1\left((b_1-b_2)\cdot\nabla\log r
                      -\tfrac12|\nabla\log r|^2\right)
    =\tfrac12\int q_1|b_1-b_2|^2 .                                \tag{7}
$$
第一步的扩散部分来自 $-\nabla q_1\cdot\nabla\log r+\nabla q_2\cdot\nabla r=-q_1|\nabla\log r|^2$。在固定维数下所有分部积分都由高斯尾保证，缩放回标准噪声可见起点相对熵为零。

在 $Q_M$ 取 $S_i=a_i\sigma$，$b_i$ 就是各后验磁化乘 $a_i$。在 (7) 积分并除以体积。先固定 $R$，内点与边界间距趋于无穷时，(3) 使每项与全格版本的差一致趋零。边界固定厚层占比趋零，磁化有界。由平移不变性，
$$
                        R^3h_R=\tfrac12\int_0^1 J_R(u)\,du .        \tag{8}
$$
这证明极限存在及一致上界。同律时由上一节及支配收敛得到 (2)。

下一条估计只用一个信号，略去下标。若 $\nabla b(u,y)\le L I$ 对所有 $0\le u\le1,y$ 成立，则
$$
             \operatorname{Var}_{q(1)} f
                        \le e^{2L}\int |\nabla f|^2 q(1).          \tag{9}
$$
这里 $L\ge0$。先取光滑紧支 $f$，用高斯卷积 $P_s$，写
$$
 f_u=P_{1-u}(H(1,\cdot)f)/H(u,\cdot).
$$
则 $\partial_u f_u=-\tfrac12\Delta f_u-b\cdot\nabla f_u$。与 $q$ 的方程配对即得
$$
 \frac{d}{du}\int f_u^2 q=\int |\nabla f_u|^2 q,\qquad
 \frac{d}{du}\int |\nabla f_u|^2 q
    =\int \left(\|\nabla^2 f_u\|_{\mathrm F}^2
           -2\langle\nabla f_u,(\nabla b)\nabla f_u\rangle\right)q .
$$
后式下界为当前梯度积分的 $-2L$ 倍。从 $u=1$ 回推，代入第一式，起点 $f_0(0)=\int f q(1)$，得到 (9)。光滑截断可扩充到函数和梯度均平方可积的光滑函数。

## 单剂量为何足够

设 (1) 成立。固定 $M>0$，要比较 $C=Q_{\lceil MR\rceil}$ 上的两观测律。先取固定 $K>2M+4$，在 $B=Q_{\lceil KR\rceil}$ 之外给定任意相同观测 $y_{\rm out}$。两条件观测律分别是 $Z_B+a_i\sigma_B$，混合自旋律来自只在外部加场 $a_i y_{\rm out}$ 后的临界 Gibbs 态。这是对所有外表都可使用的版本。事实上有限外表的公式由 Bayes 直接得到，取递增外表极限，任意有限内区自旋律收敛且边界无关，由 (3) 及 FKG 单调耦合对每个固定有限站集求并即知。故取极限也给正确的条件版本。特别可以在第一份观测的外表上计算第二份条件。

在 (9) 用第二份条件信号 $S=a_2\sigma_B$。此时
$$
 \nabla b(u,y)=\operatorname{Cov}(S\mid u S+\sqrt u Z=y)
         \preceq C_K I .
$$
确实 $|S|^2$ 固定，倾斜只增加盒内实场。每个矩阵元非负且至多 $a_2^2 G_2(z,w)$，最大行和至多 $C_K a_2^2 R^3 g_2(R)^2\le C'_K$。在 $u=0$ 直接按 $H$ 的定义取值。这里常数独立于 $R$ 及外表。

以 $P,Q$ 表两份盒内条件观测律，取 $f=\sqrt{dP/dQ}$，该函数光滑且梯度平方可积。由 $E_Q f^2=1$、Cauchy 及 (9)，
$$
 \begin{aligned}
 d_{\mathrm{TV}}(P,Q)^2
 &\le 1-(E_Q f)^2
 \le C_K E_Q|\nabla f|^2\\
 &=\tfrac14 C_K E_P\sum_{z\in B}
              |a_1m_{1,z}^1-a_2m_{2,z}^1|^2.
 \end{aligned}                                                     \tag{10}
$$
最后一步用含给定外表的完整后验，未丢掉边界项。按第一份外表平均，右端至多 $C'_K J_R$。

对只读 $C$、模长至多一且关于整体翻号为偶的函数 $F$，给定 $B^c$ 观测后，第二份条件期望与其无条件期望之差至多为 $C_0(M/K)^{2\alpha}$，取 $K$ 足够大。先给定有限外表。积分掉内噪声后是一个偶自旋函数，用非负外表似然作另一端，零场偶相对协方差界除以似然均值即可。极限适用于任意外表。于是
$$
 \big|\mathsf P_{1,R}(F)-\mathsf P_{2,R}(F)\big|
       \le C_K\sqrt{J_R}+C_0(M/K)^{2\alpha}.                        \tag{11}
$$
先令 $R\to\infty$ 再令 $K\to\infty$。两边均关于翻号对称，故可对任意有界函数先取偶部，得到每个固定宏观盒上两观测边际的总变差趋零。

若从 (2) 出发，同一总变差结论也成立。否则某个固定 $M$ 的盒上沿一列距离至少为 $\delta>0$，可取偶事件见证。以间距 $\lceil L R\rceil$ 在大盒内排这些小盒，取 $L$ 固定充分大。顺次读小盒时，按上述相对协方差论证，在任意相同历史下两边对当前事件的条件概率差仍至少为 $\delta/2$。由数据处理、相对熵链式法则与 Pinsker 不等式，按大盒体积取极限有 $R^3 h_R\ge c_{\delta,L}>0$，矛盾。

最后在任一实光滑紧支窗 $f$ 上，观测表给出
$$
      R^{-3/2}\sum_z f(z/R)Y_z
      = X_{i,1/R}(f)+R^{-3/2}\sum_z f(z/R)Z_z .
$$
噪声项独立，特征函数趋于严格正的高斯因子。由固定宏观盒总变差趋零，对任意有限窗表作线性组合并除以此因子，得到真实磁场特征函数相合。按[磁窗尾及矩恢复](half.md#从一半到全律)扩充至 Schwartz 窗、全律及混合矩。整个论证沿任意给定的发散子列也适用，故在两枚核各自全收敛时下极限零即够。
