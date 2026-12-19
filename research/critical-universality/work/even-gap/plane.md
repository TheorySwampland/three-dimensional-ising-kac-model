# 一步格平面条件方差的精确系数

## 固定盒与一层

采用 [ratio.md](ratio.md#无条件极限) 的最近邻输入。取一枚充分大而后固定的盒 $Q_m$，$\lambda$ 为立方不变站对概率，给盒内每条近邻键正权。取盒内两枚局部块无序站集模立方群的全部轨道指标，组成一张有限表 $\mathcal I$。再加 $f_0=1$。对 $f\in\mathcal I\cup\{f_0\}$ 用该稿的双份自旋函数
$$
   X_f=\mathbb E\!\left[\sum_a\lambda(a)W_a
                       f(\{C(a_1),C(a_2)\})\mid\sigma,\tau\right],
   \qquad W_a=(\sigma_{a_1}\sigma_{a_2}-\tau_{a_1}\tau_{a_2})/\sqrt2 .
$$
$C$ 在本盒内判连，同块项置零。这里的条件期望只平均内部取边数，$X_f$ 是固定的有限自旋函数。

现在**只使用这一端**。把 $x_1=n$ 的整张格平面的两份自旋记为 $\mathcal P_n$，$n>m$。定义
$$
 \begin{split}
   z_n&=\mathbb E[X_{f_0}\mid\mathcal P_n],\qquad
           u_{n,f}=\mathbb E[X_f\mid\mathcal P_n],\\
   a_{n,f}&=\frac{\langle z_n,u_{n,f}\rangle}{\|z_n\|_2^2},
                \qquad y_{n,f}=u_{n,f}-a_{n,f}z_n,\\
   D_n&=\sum_{f\in\mathcal I}\|y_{n,f}\|_2^2 .
 \end{split}
$$
内积与范数均在未倾斜的自旋律下取。则有
$$
 \boxed{\displaystyle
   \lim_{n\to\infty}
       n\,\frac{\sum_{f\in\mathcal I}
             \mathbb E[\operatorname{Var}(y_{n,f}\mid\mathcal P_{n+1})]}
                 {D_n}
                  =2 E_2 .}                                       \tag{1}
$$
特别地，原题只须对某个充分大的固定盒证明 (1) 左侧的上极限严格大于六。若 $E_2=3$，极限恰为六。对于热向量 $z_n$，相同的一步方差比乘 $n$ 趋于 $2e$。这里取的是已有 $y_{n,f}$ 的条件方差，没有在下一平面重新选择最小二乘系数。公式不要求第二层为初级或磁对可见，也不要求单重。下面还把分子写成逐站非负和。

## 两个可作差分的正量

平面过程是平稳可逆的 Markov 链。最近邻分隔可先在有限自由盒中使用。在无限格，对固定局部读数，给出平面有限区域后远处绕行的影响可借原律边界影响趋零去掉，或直接用平面条件律。具体地，给出整平面后的两侧规格没有跨边。对给定平面实钉值，每侧有限盒内其余外边界任意改变时，固定有限域内的单站磁化差由 [bootstrap.md 引理二的实场比较](../bootstrap.md) 中的零场正负边界影响上盖，随盒增大趋于零。用铁磁单调耦合和有限并得每侧唯一，且两侧联合也是唯一的乘积。这给出条件分隔。平移和反射给平稳及可逆性。

将各平面平移回同一坐标，记一步条件期望为 $P$。它是自伴收缩。于是 $z_{n+1}=Pz_n,\ u_{n+1,f}=Pu_{n,f}$。置
$$
          B_n=\|z_n\|^2,\qquad
          A_n=\sum_{f\in\mathcal I}\|z_n\wedge u_{n,f}\|^2=B_n D_n .
$$
外幂用 Gram 行列式范数。取 $N=2n$，按镜面条件独立，$B_n=b_{2n}$，而 $A_n$ 恰为 [ratio.md (4)](ratio.md#一张有限矩阵) 中相应二阶主子式的和。该稿 (13)–(14) 给
$$
         \frac{B_{\lfloor cn\rfloor}}{B_n}\longrightarrow c^{-2e},
   \qquad\frac{A_{\lfloor cn\rfloor}}{A_n}
                                \longrightarrow c^{-2(e+E_2)}
                                 \quad(c>0).                      \tag{2}
$$
第二式用到主子式和与全部含零号行列的子式绝对值和可比，因 Schur 余块半正定且表长固定。故 (14) 的矩阵小量相对该和仍为小量；所用倍数可有有界取整误差。两分母在充分大 $n$ 均严格正。

从固定的 $n_0>m$ 起，$B_n$ 是 $P$ 的幂作用在固定向量上的模平方，$A_n$ 是 $\wedge^2 P$ 的幂作用在固定有限列上的模平方和。两者都能写成
$$
               C_n=\int_{[0,1]} t^{n-n_0}\,d\mu(t),
$$
分别取自伴收缩的平方的谱测度或其有限和。尤其 $C_n-C_{n+1}$ 非负且递减。若 $C_{\lfloor cn\rfloor}/C_n\to c^{-\gamma}$，则
$$
               n(C_n-C_{n+1})/C_n\longrightarrow\gamma .
$$
事实上以 $\lfloor(1+h)n\rfloor$ 和 $\lfloor(1-h)n\rfloor$ 为端点取前后差商，夹得下、上极限分别不小于 $(1-(1+h)^{-\gamma})/h$ 和不大于 $((1-h)^{-\gamma}-1)/h$，再令 $h\downarrow0$。不能对任一慢变等价式直接逐项求差。这里是两张可逆传递的谱测度给出单调性。

应用到 (2)，并由 $D_n=A_n/B_n$ 相除，
$$
       1-B_{n+1}/B_n=2e/n+o(1/n),\qquad
       1-D_{n+1}/D_n=2E_2/n+o(1/n).                              \tag{3}
$$

## 一步里重新拟合的代价

写 $\mathcal E(v)=\|v\|^2-\|Pv\|^2$，即该步条件方差的期望。将 $Py_{n,f}$ 在 $Pz_n$ 方向正交化就得到 $y_{n+1,f}$。所以精确有
$$
      D_n-D_{n+1}
         =\sum_f\mathcal E(y_{n,f})
                  +\sum_f\frac{|\langle Py_{n,f},Pz_n\rangle|^2}{B_{n+1}} .
$$
因 $y_{n,f}\perp z_n$ 且 $1-P^2\ge0$，
$$
    |\langle Py_{n,f},Pz_n\rangle|^2
         =|\langle y_{n,f},(1-P^2)z_n\rangle|^2
         \le\mathcal E(y_{n,f})(B_n-B_{n+1}).
$$
于是
$$
     \sum_f\mathcal E(y_{n,f})
                \le D_n-D_{n+1}
                \le (B_n/B_{n+1})\sum_f\mathcal E(y_{n,f}).
$$
用 (3) 即得 (1)。重新拟合项至多 $O(D_n/n^2)$。

## 逐站形式

固定 $n$，把 $\mathcal P_n$ 上的自旋（两份分别算）按任意确定次序列作 $s_1,s_2,\ldots$。置
$\mathcal F_0=\mathcal P_{n+1}$，
$\mathcal F_j=\mathcal F_0\vee\sigma(s_1,\ldots,s_j)$。有
$$
 \mathbb E\operatorname{Var}(y_{n,f}\mid\mathcal P_{n+1})
    =\sum_{j\ge1}\mathbb E
       \frac{\operatorname{Cov}(X_f-a_{n,f}X_{f_0},s_j\mid\mathcal F_{j-1})^2}
            {1-\mathbb E[s_j\mid\mathcal F_{j-1}]^2}.             \tag{4}
$$
事实上，$X_f-a_{n,f}X_{f_0}$ 在 $\mathcal P_n\vee\mathcal P_{n+1}$ 上的条件期望正是 $y_{n,f}$。逐项揭示一个二值变量的条件期望增量是其居中值乘条件回归系数。以鞅差正交相加，再用二次鞅收敛得到 (4)。最近邻有限能量使分母在 $\operatorname{sech}^2(6\beta_c)$ 与一之间。这个精确展开的每项都非负，换揭示顺序不变总和。要跨过三，仍缺对这张逐站和的严格下界，常数必须在除以 $D_n/n$ 后超过六。
