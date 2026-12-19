# 临界温度在交叉幂上的展开

## 结论

采用[临界交叉极限](crossover.md)在两种乘法独立倍率下的输入，特别是
$$
                 E<E_2<3,\qquad y=3-E_2,\qquad
                 \alpha=\frac{3-E}{3-E_2}>1 .
$$
令 $D$ 为固定的允许方向，$\beta(t)=\beta_c(A+tD)$，$t\downarrow0$。存在实多项式 $P_D$，其次数严格小于 $\alpha$，以及常数 $c_D,k_D$，使
$$
 \boxed{\displaystyle
      \beta(t)=P_D(t)+t^\alpha(c_D+k_D\log t+o(1)),\qquad
      k_D=0\quad(\alpha\notin\mathbb N).}                             \tag{1}
$$
$P_D$ 的第 $i$ 阶系数是 $D$ 的 $i$ 次齐次多项式，常数项为最近邻临界温度。在 $\alpha$ 不是整数时，$c_D$ 只由[交叉极限 (11)](crossover.md#跨核向量)的 $V(D)$ 决定。在 $\alpha$ 为整数时，$k_D$ 是 $V(D)$ 的 $\alpha$ 次齐次多项式，$c_D$ 去掉一个关于 $D$ 的同次齐次多项式后也只由 $V(D)$ 决定。没有断言 $c_D$ 或 $k_D$ 非零。

此前[次大增长率](../work/unique.md#临界温度在最近邻点的展开)能取任意严格小于 $\alpha$ 的非整数为余项幂。这里加入参考轨道指数趋近、高温输入及第二个底数，使用交叉极限的唯一性来取得端点幂。证明不假设临界温度在非零参数处有高阶导数。

## 沿参考轨道的消去

先用一套倍率 $B$，保留[交叉极限](crossover.md)的记号 $r_j=rB^j$、$\mu=B^y$、$\lambda=\mu^\alpha$、$H(\beta,u)$、$L=DT(s_*)$、$x$ 及 $P_1,P_2$。写 $s_j^0$ 为最近邻参考轨道，$L_j=DT(s_j^0)$，$L_{i,j}=L_{j-1}\cdots L_i$。首轴取单位向量 $e$，$P_1=e x$。记
$$
         \ell_i=\lim_{l\to\infty}\lambda^{i-l}x L_{i,l}.
$$
$\ell_i=x+O(q^i)$，$0<q<1$，$\ell_{i+1}L_i=\lambda\ell_i$。确实将各步除以 $\lambda$，所有区间乘积由 $\prod_j(1+Cq^j)$ 控制，首轴增量求和即可。允许增大 $q$ 但保持它严格小于一。记 $\ell_0\partial_\beta H=\tau>0$，导数仍在 $(\beta_0,0)$ 取。

令 $m=\lceil\alpha\rceil$。对 $1\le l<m$ 依次选 $a_l$，将
$$
  \widehat\beta(t)=\beta_0+\sum_{1\le l<m}a_l t^l,\qquad
  z_{j,l}=[t^l]\ T^j H(\widehat\beta(t),tD)
$$
先解释成每个固定 $j$ 处的有限阶 Taylor 系数。无需把这条多项式曲线真正在图表内迭代任意久。目标是
$$
          z_{j,l}=\mu^{lj}(Z_l+O(q_l^j)),\quad 0<q_l<1 .            \tag{2}
$$

由复合求导，
$$
 z_{j+1,l}=L_j z_{j,l}+F_{j,l},\qquad
 F_{j,l}=[t^l]\,T\Big(s_j^0+\sum_{1\le i<l}z_{j,i}t^i\Big).
$$
其中 $F_{j,1}=0$，且 $\mu^{-lj}F_{j,l}\to F_l$ 几何快，由前级 (2) 及解析性成立。$F_l$ 仅依赖 $Z_i$，$i<l$，在 $s_*$ 处用同一系数公式计算。将 $z_{0,l}$ 写成 $a_l\partial_\beta H+J_l$，选择唯一的 $a_l$ 使
$$
               \tau a_l+\ell_0 J_l+
                    \sum_{j\ge0}\lambda^{-j-1}\ell_{j+1}F_{j,l}=0 .   \tag{3}
$$
因 $\mu^l<\lambda$，级数绝对收敛。所有系数都是方向的齐次多项式。沿递推向回求和，有
$$
     \mu^{-li}\ell_i z_{i,l}
        =-\mu^{-li}\sum_{j\ge i}\lambda^{i-j-1}\ell_{j+1}F_{j,l}
        =\frac{xF_l}{\mu^l-\lambda}+O(q_l^i).
$$

说明补空间的估计。用 $\ell_i=x+O(q^i)$，在足够大的 $i$，归一化首分量的上界是 $C+Cq^i\|\mu^{-li}(1-P_1)z_{i,l}\|$。因此在补空间上的一步递推有主部 $\mu^{-l} L|_{1-P_1}$，误差至多是 $Cq^i$ 乘当前补分量范数再加 $O(q_l^i)$，另有常数强迫 $\mu^{-l}(1-P_1) F_l$。当 $l>1$ 时主部严格收缩，先得一致有界，再得几何收敛。当 $l=1$ 时强迫为零，主部范数至多一，扰动可和。第二轴增量几何可和，更低模分量严格收缩。这证明了 (2)，且
$$
        Z_1=r^y V(D),\qquad
        Z_l=(\mu^l-L)^{-1}F_l\quad(1<l<m).                          \tag{4}
$$
故尾端形状只读 $V(D)$。以下同样定义 $F_{j,m},F_m$，无需解第 $m$ 级方程。

## 一条具有首尾条件的余项递推

取 $t=t_n$ 满足 $t_n\mu^n\to b$，$0<b<b_0$，$b_0$ 足够小。置
$$
 w_j=s_j(K(tD))-s_j^0-\sum_{1\le l<m}z_{j,l} t^l,\qquad
 h=\beta(t)-\widehat\beta(t),\qquad
 \delta=\mathbf1_{\{\mu^m=\lambda\}} .
$$
依[交叉极限 (7)](crossover.md#保留精确的次增长因子)与 (2)，对 $0\le j\le n$，$\|w_j\|\le C t\mu^j$。由真实临界轨道的解析一步，
$$
 \begin{aligned}
   w_{j+1}&=L_j w_j+t^m F_{j,m}+e_j,\\
   \|e_j\|&\le C\left[(t\mu^j)^{m+1}
                              +t\mu^j\|w_j\|\right].               \tag{5}
 \end{aligned}
$$
在任一固定 $j$，还有 $w_j=h \partial_\beta s_j^0+O_j(t^m+t|h|)$，因 $h=O(t)$。所需的精细上盖为
$$
                   \|w_j\|\le C [1+\delta(n-j)]\lambda^{j-n}
                        \qquad(0\le j\le n).                       \tag{6}
$$

取大的固定 $j_0$。由[交叉极限 (2)](crossover.md#输入)的温度横截性，$\lambda^{-j_0}\partial_\beta s_{j_0}^0$ 趋于 $\tau e$。所以 $j_0$ 够大后有
$$
          \|w_{j_0}\|\le 2|x(w_{j_0})|+C_{j_0}t^m.
$$
以 $A_j=[1+\delta(n-j)]\lambda^{j-n}$ 为权，记 $W=\max_{j_0\le j\le n}\|w_j\|/A_j$。将 (5) 的主部改为 $L$，除 $t^m F_{j,m}$ 外的误差上界为
$$
       C(t\mu^j)^{m+1}+C(q^j+t\mu^j) A_j W .
$$
首坐标从末端逆推。终值有界，第 $m$ 次项在加权范数下至多
$$
          \frac{C}{1+\delta(n-j)}
                 \sum_{i=j}^{n-1}(\lambda/\mu^m)^{n-i}\le C'.
$$
高一次项有严格几何衰减。含 $W$ 部分至多 $C W\sum_{i\ge j_0}^{n-1}(q^i+t\mu^i)\le C'(q^{j_0}+b_0)W$，因逆推时 $A_i\lambda^{j-i}/A_j\le1$。补空间从 $j_0$ 正推，初值由首坐标和 $C_{j_0}t^m$ 控制，且对 $i\le j$，
$$
        \mu^{j-i} A_i/A_j\le(1+j-i)(\mu/\lambda)^{j-i}.
$$
所以补空间也有 $C_{j_0}+C(q^{j_0}+b_0)W$ 的上盖，第二个常数不依赖于 $j_0$。先增大 $j_0$ 再缩小 $b_0$，将末项吸收。固定 $j_0$ 处的温度展开还给 $|h|\le C(1+\delta n)\lambda^{-n}$，再传回最初有限步即可得 (6)。

## 端点幂和对数

将 (5) 用精确热协向量求和，
$$
 \lambda^n\ell_0 w_0
     =\ell_n w_n-\sum_{j<n}\lambda^{n-j-1}
                       \ell_{j+1}(t^mF_{j,m}+e_j).                 \tag{7}
$$
每个固定 $k\ge0$，$s_{n-k}(K(tD))$ 的极限由交叉极限 (12) 后的唯一性给出。这里 $b_0$ 够小，保证可从 $k=0$ 开始用反向引理。由 (2)、(4)，$w_{n-k}$ 也有极限，并且只依赖 $bV(D)$。由 (5)，$e_{n-k}$ 对 $k\ge1$ 也是如此。用 (6) 可得
$$
   \lambda^{k-1}\|e_{n-k}\|
          \le C\big[(\lambda/\mu^{m+1})^k+(1+k)\mu^{-k}\big].
$$
所以这部分和有极限，无须假设有限阶余项在 $t$ 上可微。

若 $\mu^m>\lambda$，$F_{j,m}$ 部分也以 $C(\lambda/\mu^m)^k$ 可和。$w_0=h\partial_\beta H+O(t^m+t|h|)$，因此
$$
           \lambda^n h\longrightarrow G(bV(D)).                      \tag{8}
$$
若 $\mu^m=\lambda$，则
$$
 \begin{split}
  \sum_{j<n}\lambda^{n-j-1}t^m\ell_{j+1}F_{j,m}
      &=(t\mu^n)^m [n L_D+H_D+o(1)],\\
  L_D&=\lambda^{-1}x F_m,\\
  H_D&=\sum_{j\ge0}
       \left[\lambda^{-j-1}\ell_{j+1}F_{j,m}-L_D\right].
 \end{split}
$$
由 (2) 的几何误差，$H_D$ 绝对收敛。令 $J_m=[t^m]H(\widehat\beta(t),tD)$，则 $\lambda^n\ell_0 w_0=\lambda^n\tau h+(t\mu^n)^m\ell_0 J_m+o(1)$。故
$$
     \lambda^n h+(t\mu^n)^m
          \frac{n L_D+H_D+\ell_0 J_m}{\tau}
                         \longrightarrow G(bV(D)).                 \tag{9}
$$
(8)、(9) 中 $G$ 的定义分别为相应右侧的有限极限，并已在 (7) 的推导中证明它们只读放大的向量。$L_D$ 仅由 $V(D)$ 给出，$H_D$ 和 $J_m$ 可依赖整个 $D$。三者在共振时都是其次序 $m$ 的齐次多项式。要保留 (9) 的**实际** $t\mu^n$，不能把乘着 $n$ 的项直接换成 $b^m$。

## 两种倍率

对 $t r_n^y\to s>0$ 充分小，$t\mu^n\to b=s/r^y$。将 (8) 或 (9) 除以 $(t\mu^n)^\alpha$，并用 $n=(\log(t\mu^n)-\log t)/\log\mu$，得到
$$
    t^{-\alpha}(\beta(t)-\widehat\beta(t))-k_D\log t
          \longrightarrow G(bV(D))b^{-\alpha}
              -\delta\left[k_D\log b+(H_D+\ell_0 J_m)/\tau\right],
 \qquad k_D=\mathbf1_{\{\mu^m=\lambda\}}L_D/(\tau\log\mu).                          \tag{10}
$$
非共振时方括号整项取零，无须定义 $L_D,H_D,J_m$。按[两组尺度的拼接](../work/radix.md#物理温度的对数项)，对同一物理射线选两列半径使比趋于一，低阶多项式和对数系数必一致。再使比趋于任意正数，(10) 的右侧与 $s$ 无关。每个趋零的 $t$ 均能在第一组倍率下取到 $s$ 落在小的固定正紧段内，故 (1) 成立，$P_D=\widehat\beta$。两方向若有同一 $V(D)$，可对二者取同一充分小的 $b$ 来读 (10)。这也给出开头所述的系数依赖关系。

这项结论把次偶方向与临界温度的可能非解析项联系起来。在没有 $G$ 非零或相应符号结论时，单凭温度的高阶正则性仍不能判定两核同律。
