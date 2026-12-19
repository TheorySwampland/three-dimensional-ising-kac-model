# 单张平面的逐站方差公式

## 一个无符号抵消的局部判据

[cycle.md](cycle.md#只用三个配分比的判据) 只用了三个正耦合配分比，但它们在求次层时有相减。这里将同一个阈值写成**一层内各站非负条件方差的和**。只用临界零场最近邻自由态 $\mu$。记 $E_j$ 为去真空偶立方能量，按重数排列。

取整数 $s\to\infty$，按 [cycle.md](cycle.md#镜射矩阵) 的固定路径和 $t_i=2^{-i}$ 取 $m=\lfloor\log(2+2s)\rfloor$。下式中的列向量包含全部 $I\subset[1,m]$，包括空集，
$$
       F=(\sqrt{t_I}\,\mathcal C\prod_{i\in I}\sigma_{b_i})_I,
 \qquad \mathcal P_u=\sigma(\sigma_x:x_1=u),\qquad
       X_u=\mu(F\mid\mathcal P_u),\qquad M_u=\mu(X_u X_u^{\mathsf T}).
$$
本篇对 $u$ 作差时始终用**同一个** $m=m(2s)$，其中 $m(N)$ 是前稿的路径长度函数。令 $p_j(M)$ 为特征值的 $j$ 次基本对称多项式，$p_0=1$。在 $M_s$ 的正交特征基中，记特征值为 $\lambda_i$，删掉第 $i$ 个特征值后的基本对称式记 $p_j^{(i)}$。下式不带上标的 $p_j$ 在 $M_s$ 上计算。给 $j\ge1$ 定义同一特征基下的矩阵 $W_{s,j}$，其对角为
$$
             w_i=\frac{(p_j^{(i)})^2-p_{j-1}^{(i)}p_{j+1}^{(i)}}
                                {p_{j+1}p_j}.                     \tag{1}
$$
当 $j=2$ 时，分子可直接用非负系数的多项式计算。具体说，删去 $\lambda_i$ 后的变量记为 $z$，则分子为
$$
 \sum_{a<b}z_a^2 z_b^2+
 \sum_a\ \sum_{\substack{b<c\\b,c\ne a}} z_a^2 z_b z_c+
               2\sum_{a<b<c<d}z_a z_b z_c z_d .
$$
故无需在相近的大量间相减。重特征空间上 (1) 为标量。

将 $x_1=s$ 平面的站按任意固定次序枚举为 $y_1,y_2,\ldots$。令 $\mathcal F_0=\mathcal P_{s+1}$，$\mathcal F_i$ 再揭示 $y_1,\ldots,y_i$ 的自旋，置
$$
 \begin{split}
    q_i&=\mu(\sigma_{y_i}=1\mid\mathcal F_{i-1}),\\
    d_i&=\mu(F\mid\mathcal F_{i-1},\sigma_{y_i}=1)
         -\mu(F\mid\mathcal F_{i-1},\sigma_{y_i}=-1),\\
    \mathcal E_j(s)&=\sum_{i\ge1}
         \mu\left[q_i(1-q_i)\|W_{s,j}^{1/2}d_i\|^2\right].
 \end{split}                                                       \tag{2}
$$
两种条件均有意义，由单站规范 $q_i,1-q_i\ge(1+e^{12\beta_c})^{-1}$。在前稿输入下，每个固定存在的 $E_j$ 均满足
$$
   \boxed{\quad
        W_{s,j}\succeq0,\qquad \mu\|W_{s,j}^{1/2} X_s\|^2=1,\qquad
           \lim_{s\to\infty}s\,\mathcal E_j(s)=2E_j .\quad}        \tag{3}
$$
这给出原题的另一等价条件
$$
               \limsup_{s\to\infty}s\,\mathcal E_2(s)>6.           \tag{4}
$$
在恰三情形极限为六。这里所用权由**同一张平面**的预测 Gram 矩阵给定，不用未知热能量、连续态或谱重数。与要求稀有形状上的绝对误差上界不同，(4) 要的是一个非负和的下界。

## 从两层到逐站

由最近邻分隔与镜射，
$$
   M_u(I,J)=\mu(f_I\theta_{2u} f_J),\qquad
   X_{u+1}=\mu(X_u\mid\mathcal P_{u+1}),\qquad
   H_u:=M_u-M_{u+1}\succeq0                                      \tag{5}
$$
对 $u$ 超过全部列支撑的时间坐标成立。用到无限平面的分隔时，也可先给定整张平面及一枚大盒边界，再以分离相对密度界去掉远壁。具体地，取有限左右测试，在给定平面后两半盒的条件积分只依赖各自半盒边壁。固定平面钉值产生共同外场，按 [bootstrap.md 引理二](../bootstrap.md) 中带共同钉值的比较，距测试趋于无穷的不同远壁给出的预测差一致趋零，传入全平面即可。

把平面空间按平移等同，从一层到下一层的条件期望是同一自伴收缩 $T$，自伴性由两相邻层之间的镜射给出。于是 $H_u-H_{u+1}$ 为 $X_u$ 各列对 $(1-T^2)^2$ 的 Gram 型，故
$$
                         H_u\succeq H_{u+1}\succeq0.              \tag{6}
$$
这里无需 $T$ 自身非负。

给定两张平面时 $F$ 的预测仍为 $X_s$。所以 $\mu(F\mid\mathcal F_i)$ 是从 $X_{s+1}$ 出发、二次收敛到 $X_s$ 的向量鞅。二值揭示的增量为 $(\mathbf1_{\{\sigma_{y_i}=1\}}-q_i)d_i$，正交性给出
$$
                 H_s=\sum_i\mu[q_i(1-q_i)d_i d_i^{\mathsf T}].
                                                                    \tag{7}
$$
从而 (2) 等于 $\operatorname{Tr}(W_{s,j}H_s)$，不依赖枚举次序。

## 从固定倍率到一层的斜率

以下微分以矩阵迹为内积。对半正定矩阵 $M$ 及半正定方向 $A,B$，
$$
     Dp_l(M)[A]\ge0,\qquad D^2p_l(M)[A,B]\ge0 .
$$
事实上每个主子式的行列式在 $M+xA+yB$ 上都是非负系数的多项式。把三个矩阵各自写成列的外积和，拼接乘 $\sqrt x,\sqrt y$ 的列后用 Cauchy–Binet，即得该断言。故导数对基点和方向均按半正定序递增。由 (6)，对 $0<n<s/2$，
$$
 \frac{p_l(M_s)-p_l(M_{s+n})}{n}
     \le Dp_l(M_s)[H_s]
     \le \frac{p_l(M_{s-n})-p_l(M_s)}{n}.                          \tag{8}
$$
左侧沿矩阵线段积分，基点至多 $M_s$，方向 $M_s-M_{s+n}\preceq nH_s$；右侧反向同理。

取 $n=\lfloor c s\rfloor$，$0<c<1/2$ 固定。由 [cycle.md (8)–(12)](cycle.md#外幂上的迹)，三处用相同长度的截断也有
$$
          \frac{p_l(M_{s\pm n})}{p_l(M_s)}\longrightarrow
                              (1\pm c)^{-2h_l}.
$$
确实这三组长度都随 $s$ 趋于无穷，至多为相应距离的百分之一，故 $\wedge^l A$ 的近似在三处用同一极限。将 (8) 乘 $s/p_l(M_s)$，先令 $s\to\infty$，再令 $c\downarrow0$，得到
$$
     s\operatorname{Tr}\left[(\nabla\log p_l)(M_s)H_s\right]
                                   \longrightarrow 2 h_l.         \tag{9}
$$
这个步骤避免了对没有收敛速度的倍增渐近式直接求差。

最后 $\nabla\log p_{j+1}-\nabla\log p_j$ 的第 $i$ 个对角元是
$p_j^{(i)}/p_{j+1}-p_{j-1}^{(i)}/p_j$，代入 $p_k=p_k^{(i)}+\lambda_i p_{k-1}^{(i)}$ 后恰为 (1)。由非负变量的 Newton 不等式，(1) 非负；也可按每个单项式中平方变量数 $d$ 分类，系数差为
$\binom{2j-2d}{j-d}-\binom{2j-2d}{j-1-d}\ge0$，负下标取零。由齐次性 $\operatorname{Tr}(W_{s,j} M_s)=j+1-j=1$。将 (9) 对 $j+1,j$ 相减并用 (7)，即得 (3)。

现有严格下盖只给 $\lim_s s\mathcal E_2(s)>2e$，其中 $e<2$。有限能量保证每一站的二值权为正，但条件差向量会随已揭示部分改变。尚未得到 (4)。
