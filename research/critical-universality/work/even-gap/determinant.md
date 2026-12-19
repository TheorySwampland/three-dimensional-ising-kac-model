# 一个固定倍率上的行列式平方与第二能量的双侧区间

## 两个数给出的严格下界

只使用[两面密度与能量序号](levels.md)的输入。固定任意 $B>1$，取 $t=\log B$。在半径 $r,Br$ 的两张格球面上，取该稿的核 $k=k_{r,t}$，即联合密度相对边际积，先作翻号和立方平均，再减一。以下抽样直接从两张面各自的原边际**独立**进行，所有抽样相互独立。置

$$
 \begin{aligned}
 M&=\lim_{r\to\infty}\mathbf E\, k(X,Y)^2,\\
 P&=\tfrac14\lim_{r\to\infty}\mathbf E
     \big[k(X_1,Y_1)k(X_2,Y_2)-k(X_1,Y_2)k(X_2,Y_1)\big]^2 .
 \end{aligned}
$$

则有不含热能量的严格下界

$$
 \boxed{\quad E_2>-\frac{\log b}{2\log B},\qquad
 b=\begin{cases}
 2P/(M+\sqrt{M^2-4P}),&4P\le M^2,\\
 M/2,&4P>M^2 .
 \end{cases}\quad}                                                 \tag{1}
$$

特别地，记 $a=B^{-6}$，只要 $M\le2a$，或 $M>2a$ 且 $P\le a(M-a)$，即有 $E_2>3$。等号也足够。这是单一倍率的充分条件，本文没有证得这些数满足它。

增加行列式的阶数可在**同一个倍率**将第二能量双侧包围，区间宽度至多 $\exp[-c_B n(\log n)^{3/2}]$，其中 $n$ 是所用截断阶数。式 (7) 给出用有限项本身计算的严格误差，不需要知道 $c_B$、谱间距、重数或任何检出振幅。这一精度说的是格距极限以后的矩阶截断，未定量控制由有限 $r$ 代替极限的误差。

## 非负数据

采用 $K_1=k$ 以及成对图样上的核
$$
 K_2\big((x_1,x_2),(y_1,y_2)\big)
    =\tfrac12\det\!\big[k(x_i,y_j)\big]_{1\le i,j\le2}.
$$

对 $\ell=1,2$ 令 $\mathbf X_i,\mathbf Y_i$ 各含 $\ell$ 份独立图样，按上面同样的独立规则抽样。取 $p_{\ell,0}=1$，并取
$$
 p_{\ell,j}=\frac1{(j!)^2}
    \lim_{r\to\infty}
      \mathbf E\,\det\!\big[K_\ell(\mathbf X_i,\mathbf Y_l)\big]_{i,l=1}^j{}^2 .
                                                                    \tag{2}
$$

记 $x_i=B^{-2E_i}$，降序计重。令 $w_{\ell,i}$ 表示下列两张降序表，

$$
     w_1=(x_i)_{i\ge1},\qquad
     w_2=(x_i x_j)_{i<j}\quad\text{再按降序排列}.
$$

则 $p_{\ell,j}$ 正好是表 $w_\ell$ 的第 $j$ 个基本对称多项式。事实上，有限格面上用奇异值分解，$K_2$ 的作用在反对称张量上是二阶外幂，在正交补上为零，因子 $1/2$ 来自反对称投影。同样地，$j$ 阶行列式除以 $j!$ 是 $j$ 阶外幂在整个乘积空间上的核，其 Hilbert–Schmidt 范数平方即所述对称多项式。由 [levels.md (2)](levels.md#原格两面的平方积分) 证明中的平方奇异值表 $\ell^1$ 收敛，任意固定张量次数的表也在 $\ell^1$ 收敛，故可取所列极限。

特别是 $M=p_{1,1}=\sum_i x_i$，$P=p_{1,2}=p_{2,1}=\sum_{i<j}x_ix_j$。因为有无穷多项，$x_2<M/2$，且
$$
                 P>x_2(M-x_2).
$$
用 $z(M-z)$ 在 $[0,M/2]$ 严格递增，立得 (1)。

## 不需简单根的误差

对每张表分别写 $w_i=w_{\ell,i}$、$a_\ell=w_1$（此处下标一指表内首项）、$p_j=p_{\ell,j}$、$m=p_1$。用
$$
 \theta_\ell=1-2p_2/m^2=\sum_i w_i^2/m^2>0,\qquad
             m\theta_\ell\le a_\ell\le m .                          \tag{3}
$$
取正奇数 $n$，令 $u_\ell$ 为
$$
          D_n(z)=\sum_{j=0}^{n}(-z)^j p_j                           \tag{4}
$$
的最小正根。置 $\epsilon_\ell=p_{n+1}u_\ell^{n+1}$。只要 $\epsilon_\ell<1$，便有
$$
       \frac{1-\epsilon_\ell^{\,\theta_\ell}}{u_\ell}
                   \le a_\ell\le\frac1{u_\ell}.                    \tag{5}
$$

为证，在 $0\le z\le1/a_\ell$ 上取一列独立事件，概率为 $z w_i$。无事发生的概率是 $D(z)=\prod_i(1-z w_i)$。因 $n$ 为奇数，容斥的两侧截断给
$$
               0\le D(z)-D_n(z)\le z^{n+1}p_{n+1}.
$$
有限列表上这是按发生次数作二项交错和，再将列表长度送至无穷即可。故 $D_n(0)=1$ 且 $D_n(1/a_\ell)\le0$，最小正根存在且 $u_\ell\le1/a_\ell$。另一方面，$\log(1-z w)$ 关于 $w$ 凹，在 $[0,a_\ell]$ 上不低于端点连线，因而
$$
      D(z)\ge(1-z a_\ell)^{m/a_\ell}.
$$
在右端点也按连续性成立。取 $z=u_\ell$，得 $1-u_\ell a_\ell\le\epsilon_\ell^{a_\ell/m}\le\epsilon_\ell^{\theta_\ell}$，即 (5)。这里从未除以特征值之差或行列式的导数。

## 区间

由 $a_1=x_1,\ a_2=x_1 x_2$，有
$$
        2(\log B) E_2=\log(a_1/a_2).                               \tag{6}
$$
用两张表各自的 (5)，若 $\epsilon_1,\epsilon_2<1$，则
$$
 \boxed{
 \begin{split}
 &\log(u_2/u_1)+\log(1-\epsilon_1^{\theta_1})\\
 &\qquad\le 2(\log B)E_2
     \le\log(u_2/u_1)-\log(1-\epsilon_2^{\theta_2}).
 \end{split}}                                                       \tag{7}
$$

两边都只用 (2) 中 $j\le n+1$ 的数据。为估计宽度，先由 [levels.md (1)](levels.md#定理) 得
$$
             w_{\ell,j}\le C_B\exp[-c_B(\log(j+1))^{3/2}].
$$
对第二张表，只需注意最大指标不超过 $k$ 的配对不多于 $k^2/2$，其余配对的值至多 $x_1 x_{k+1}$，可取 $k=\lfloor\sqrt j\rfloor$。因此 $S=\sum_i\sqrt{w_i}<\infty$。在基本对称式的每项中，将一半幂次用最大 $j$ 项上盖，另一半求和，得
$$
          p_j\le\left(\prod_{i=1}^j\sqrt{w_i}\right)
                    \frac{S^j}{j!}
               \le C_B'\exp[-c_B' j(\log(j+1))^{3/2}].
$$
由 $u_\ell\le1/a_\ell$ 和固定 $\theta_\ell>0$，两个 $\epsilon_\ell$ 最终均小于一，(7) 有所称宽度上界。该估计不会因不可见态或同层有多枚向量而失效。若 $E_2=3$，任何有效的闭区间都含三，不能把端点逐渐逼近三当作越过三。
