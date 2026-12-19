# 从坐标站镜到体积平均的二点比较

设 $K$ 是三维整数格上的零场铁磁二体耦合。假定它平移不变，在坐标置换和独立变号下不变，跨度至多 $m$，$K(e_i)\ge c>0$。只要求每张过格点的坐标镜 $\theta$ 上有
$$
      K(x-y)\ge K(x-\theta y)
                \quad(x,y\text{ 在同一开侧且不同}).                  \tag{1}
$$
记无限体积自由态的二点为 $G(z)$，$q(r)=G(r e_1)$，$Q_r=[-r,r]^3$，$\chi_r=\sum_{z\in Q_r}G(z)$，$A_r=\chi_r/r^3$。本节证明对所有整数 $r\ge1$，
$$
       \boxed{\quad q(4r)\le C G(r,r,0),\qquad
                      q(16r)\le C G(r,r,r).\quad}                   \tag{2}
$$
常数只依赖 $m,c$，不需要面对角站镜或键中镜。特别地，
$$
             c' q(16r)\le G(z)\le C q(r)\le C' A_r
                         \qquad (|z|_\infty=r).                    \tag{3}
$$
对亚临界参数也成立，只要有效最近邻强度有上述下界。关键是把一张预测面上的非负权搬到两端之间的一组中介点，使电流二访的分母既保留原面内的能量又补足目标两腿。

## 两个有限图不等式

对零场铁磁 Ising 图，写 $G(x,y)$ 表示二点。若 $S$ 分隔 $a,b$，设
$$
      p_S(a)=\sup_{\lambda\ge0,\ \lambda\ne0}
       \frac{\sum_{v\in S}\lambda_v G(a,v)}
            {(\sum_{v,w\in S}\lambda_v\lambda_w G(v,w))^{1/2}} .
$$
由 [Huang，Theorem 3.1](https://hexagonmath.org/2612.02399v2) 的正预测不等式，
$$
             2G(a,b)\le(p_S(a)+p_S(b))^2,\qquad
             p_S(a)^2\le\sum_i p_{S_i}(a)^2                        \tag{4}
$$
对任一覆盖 $S=\bigcup_i S_i$ 成立。后一项由正权的交叉能量非负和 Cauchy 得到。前一项也可用[分隔的补偿式](bootstrap.md) (A2) 的二阶形式。对固定有限分隔集，可先在含有它的有限自由盒上计算，再作自由耗尽。固定 $S$ 时，正权可限制到总和为一，分母平方至少为 $1/|S|$。

另一个不等式允许任意有限组中介点 $z_v$。对图上两站 $o,X$ 及非负权 $b_v$ 有
$$
 \left(\sum_v b_v G(o,z_v)G(z_v,X)\right)^2
    \le 2G(o,X)\sum_{v,w} b_v b_w
                             G(o,z_v)G(z_v,z_w)G(z_w,X).           \tag{5}
$$
在 $oX$ 源加一份真空的双电流中，对包含两端的分量的加权访问量作 Cauchy，应用[一访与二访](finite-thermal.md#电流的一访与二访)的换源公式即可。二访有顺反两个次序，求和后相等。允许中介点重复，先将重合站的权相加即可。

因此对某片 $S_i$，若有一组中介点使对 $v,w\in S_i$，
$$
 G(o,z_v)\ge c_1 G(a,v),\qquad G(z_v,X)\ge c_1 G(a,v),\qquad
 G(z_v,z_w)\le C_1 G(v,w),
$$
就有
$$
                   p_{S_i}(a)^2\le 2 C_1 c_1^{-2}G(o,X).            \tag{6}
$$
确实令 $b_v=\lambda_v G(a,v)/(G(o,z_v)G(z_v,X))$ 代入 (5)。左侧为原预测分子的平方，右侧每一项的两个未消去的分母分别由一条腿的下界吸收。为 $b$ 作同样比较时，中介点可以另选。

## 两次搬移

由 (1)，对于 $z_i\ge0$ 有 $G(z+2e_i)\le G(z)$，见[镜像序的有限图证明](finite.md#镜像序和连续极限)。由 GKS 沿最近邻增添或删去一个有界位移改变 $G$ 至多固定倍。所以逐坐标有
$$
         |u_i|\le |v_i|+C_0\ (1\le i\le3)
                       \quad\Longrightarrow\quad G(v)\le C G(u).
                                                                    \tag{7}
$$
每坐标只补一次有界位移，常数与其余步数无关。

### 从轴到平面对角

以 $o=0$，$b=4r e_1$，先取 $r\gg m$，分隔集为 $Q_{r+m}\setminus Q_r$。它可分成固定数目的面片。每片用一固定的坐标置换与变号写成 $v=(r+l,s,t)$，$1\le l\le m$ 固定，$s,t$ 的绝对值至多 $r+m$。由 (7)，
$$
                G(o,v),\ G(b,v)\ \le C G(r,s,t).
$$
第二项中，若 $e_1$ 是切向，原来的该坐标绝对值最多 $r+m$，减去 $4r$ 后绝对值只会更大，若是法向也满足同样比较。再按 $s$ 的符号分片。

目标为 $X=(r,r,0)$，对每片取
$$
                         z_v=(r-|s|,\,|s|,\,t).
$$
两腿 $G(z_v)$ 和 $G(X-z_v)$ 按对称性相同，且由 (7) 均至少 $c'G(r,s,t)$。在同片内，
$$
       G(z_v-z_{v'})=G(s-s',s-s',t-t')
                                      \le C G(0,s-s',t-t').
$$
后者即原片二点的常数倍。由 (6)、(4) 得 (2) 第一式。

### 从轴到体对角

仍用上一分隔，取 $r=4a$。把 $s,t$ 各按正负及绝对值所在长度为 $2a$ 的整数区间再分片。减去区间的非负左端点，得到 $s',t'\in[0,2a]$，分别不大于 $|s|,|t|$。同片内每个坐标差的绝对值保持不变。改取目标和中介点为
$$
                      X=(a,a,r),\qquad z_v=(a-s',\,a-t',\,0).
$$
此时
$$
 \begin{aligned}
       G(z_v)&\ge c'G(a,a,0)\ge c'' q(r)\ge c'''G(r,s,t),\\
       G(X-z_v)&=G(s',t',r)\ge c'G(r,s,t),\\
       G(z_v-z_w)&=G(v-w).
 \end{aligned}
$$
第二个不等号正用刚得的平面对角比较。两腿无须相等，(6) 的选择使原预测权仍然适用。于是 $q(4r)\le C G(a,a,r)\le C'G(a,a,a)$。这就是 (2) 的第二式。所有有界小半径均可沿有限条最近邻键用 GKS 的统一下盖补齐。

最后由 (7) 得 $G(z)\ge c'G(r,r,r)$ 于 $Q_r$，以及 $G(z)\le C q(r)$ 于其表面。对 $r\ge16$ 取 $a=\lfloor r/16\rfloor$，则 $q(r)\le C q(16a)\le C'G(a,a,a)$，而 $\chi_r\ge c' a^3 G(a,a,a)$，即得 (3)。

## 跨中层的高斯上界

在 (1) 下再假定取亚临界自由态，或其逐有限图样的临界左极限。对有限支撑横向实权 $a=(a_x)_{x\in\mathbb Z^2}$，写
$$
      M_j=\sum_{x\in\mathbb Z^2}a_x\sigma_{x,j},\qquad
      D(n)=\tfrac12\mathbf E(M_n-M_{-n})^2 .
$$
则
$$
                   \boxed{\quad D(n)\le C n\sum_x a_x^2\quad}
                              \qquad(n\in\mathbb N).                \tag{8}
$$
这里不要求有限格距的时间转移矩阵半正定。

### 一步支配

先在对称有限自由盒上沿时间零的站镜折叠。写 $S=(\sigma+\theta\sigma)/2$、$T=(\sigma-\theta\sigma)/2$。正侧两站的 $S,T$ 同类型键权分别是同侧与跨镜键权的和、差各乘二，故均非负。镜上只有 $S$。给定类型，各型内是零场铁磁模型。按 $T$ 站增加、$S$ 站减少计序，类型分布正关联。其权是两种诱导子图的配分乘积再乘正单站权，每个配分的对数对启用边递增且超模，由 GKS 即得。

删掉所有直接跨越零面的键，删去零面上的全部面内边以及零面到两侧的键，唯独保留每个零面站到其正、负一层正对站的两条法向最近邻。对任意两站，$T$ 的二点只增。确实在此过程中 $T$ 型键增、$S$ 型键减，镜面对径的自镜键减小时也只倾向 $T$ 型。类型分布的变化以递增函数重权，由 GKS 与类型正关联得到。给定类型的 $T$ 二点也因 $T$ 型占据集及键强增加而增。全部 $T$ 二点非负，故一般实权 $a$ 可先换成 $|a|$。

消去剩余的每个零面站，得到两个相同的独立半盒以一层正对耦合
$$
         \exp\left(\kappa\sum_x s_x t_x\right),\qquad
              \kappa=\tfrac12\log\cosh(2K(e_3))>0 ,
$$
重权，$s,t$ 是两个半盒各自首层的图样。记独立时共同边际为 $\nu$。对任何实向量 $u$，
$$
    \int e^{-\kappa|s-t-u|^2/2}\,d\nu(s)d\nu(t)
                \le\int e^{-\kappa|s-t|^2/2}\,d\nu(s)d\nu(t).
$$
这是高斯核的 Fourier 表示，变换后乘 $|\widehat\nu|^2$ 再用 $\cos(p\cdot u)\le1$。因自旋平方为一，对应的耦合律满足
$$
            \mathbf E e^{v\cdot(s-t)}\le e^{|v|^2/(2\kappa)}.
$$
取二阶导数，回到原图并自由耗尽，即得 $D(1)\le(2\kappa)^{-1}\sum_x a_x^2$。这里只在改图后使用高斯比较。

### 平移近似的累积

归一化 $\sum_x a_x^2=1$，仍可取 $a\ge0$。暂在亚临界上工作。令 $P_j$ 是给定时间 $\le j$ 的预测，取 $b>m$，$d>2b$ 为固定偶数，$\tau$ 表向负时间平移 $d$ 步。对 $n>b$，令
$$
           u_n=P_bM_n,\qquad p_n=\|M_n-u_n\|_2^2 .
$$
由有限程分隔，$u_n$ 是只读正时间厚层的递增函数，给定 $[-b,b]$ 的厚板，$M_n,M_{-n}$ 分别有预测 $u_n,\theta u_n$，且条件独立。因此
$$
                D(n)=p_n+\tfrac12\|u_n-\theta u_n\|_2^2 .          \tag{9}
$$
无限板的分隔与单调性可先截到有限盒，亚临界下远盒壁作用趋零，见[站镜平移比较](finite.md#镜像序和连续极限)。

由同一折叠，$u_n-\theta u_n$ 与 $\tau u_n$ 的配对非正。事实上给定镜对的和，前者在 $T$ 符号中为递增奇函数，后者递减。于是
$$
     \|u_n-\theta u_n\|_2
               \le 2\|u_n-\tau u_n\|_2
               \le 2\big(\sqrt{p_{n+d}-p_n}+\|M_n-M_{n-d}\|_2\big).
$$
后一式插入 $P_{b-d}M_n$，用嵌套投影的勾股式及平移不变性。由一步界反复相加，$\|M_n-M_{n-d}\|_2\le C$，因 $d$ 固定且为偶数。同样使用 $1-P_b$ 的收缩性得
$$
    \sqrt{p_{n+d}}\le\sqrt{p_n}+C,\qquad
        \|u_n-\theta u_n\|_2^2\le C(1+\sqrt{D(n)}).                 \tag{10}
$$
此处费用按已积累的**增量**开方，不涉及整个面磁量的范数。

把 $M_0-u_{2n}$ 与它的反射配对，得
$$
       2D(n)-D(2n)
          =\langle M_0-u_{2n},\,\theta(M_0-u_{2n})\rangle
          \ge-\tfrac12\|u_{2n}-\theta u_{2n}\|_2^2.
$$
由 (10)，$D(2n)\le2D(n)+C(1+\sqrt{D(2n)})$，故 $\sqrt{D(2n)}\le\sqrt{2D(n)}+C'$。有界小尺度由一步界处理，二幂上迭代得 $D(2^j)\le C 2^j$。一般 $n$ 可用 (1) 的同奇偶二点单调性上盖到下一个二幂，也可按二进展开用三角不等式。对每个固定 $n,a$ 令亚临界温度趋于临界，即得 (8)。

## 绝对二点上盖

由 (8)，
$$
                \chi_r\le C r^2,\qquad q(r)\le C/r .                \tag{11}
$$
确实在亚临界先以 $U_r$ 表 $\{2x:0\le x_i<r\}$ 上的平均自旋。沿任一坐标平移 $2r$，以各横截面平均及 (8) 得 $\|U_r-\tau_{2r e_i}U_r\|_2\le C/\sqrt r$。因为所用每层的权平方和为 $1/r^2$。分成八个子盒，$\|U_r-U_{2r}\|_2\le C'/\sqrt r$。亚临界的整格易感率有限，故固定 $r$ 下 $U_{2^j r}\to0$ 于二次范数，按二幂求和得 $\mathbf E U_r^2\le C''/r$。在这个二次矩的和式中，位移半径至多 $r$ 的每个偶格点至少有 $c r^3$ 次出现。补有界位移用 (7)，得 $\chi_r\le C r^2$。结合 (3) 并取左极限即得 (11)。这给绝对半径上的衰减，没有把分母替换为某一较小半径的易感率。

在临界点，再用[厚壳与基本下幂](finite.md#厚壳与基本下幂)的证明，其中面对角比较只用于把 $q$ 与体积及面行和比较。式 (2)–(3) 中的常数倍半径 $16$ 改变那个证明的固定分块数而已。得到某个 $\xi>0$ 使
$$
           \frac{\chi_r}{\chi_s}\le C (r/s)^{1+\xi},\qquad
           G(x)\asymp A_r\quad(|x|_\infty=r),\qquad 1\le r\le s .  \tag{12}
$$
说明面行和。将 $P_r=\sum_{u\le r}\chi_u/u$ 在二幂上求和，交换求和后 $P_r\le C\sum_{x\in Q_r}G(x)/(1+|x|_\infty)$。按绝对值最小的坐标分组，用 (7) 把该坐标折到零，求和给平面方片行和的常数倍。反向直接用 (3) 分壳。方片 Cauchy、厚壳正预测和对 $\chi_{4r}/(4r)$ 的递推均不再用其它方向的镜。递推后 $\chi_{B r}\ge2\chi_r$ 对某个固定 $B$ 成立，在 $16r$ 外增量用 $q(16r)$ 上盖，再用 (2) 即给整壳下界。

## 镜像奇的正预测与一般有号预测

下面给出两个无需场极限的有限图工具。设 $S$ 为待删除的整站集，$G$ 为原图协方差矩阵，$G_0$ 为删 $S$ 后的矩阵，删去站补零。

### 有号最小二乘

对**任意实系数**的线性自旋和 $U$，有
$$
       \mathbf E U^2-\mathbf E_0 U^2
           \le \|\operatorname{Proj}_{\operatorname{span}(\sigma_i:i\in S)}U\|_2^2.
                                                                    \tag{13}
$$
这并不要求左侧非负。将触及 $S$ 的边在零与原强度之间插值，取不加符号限制的最小残差 $V=\min_\lambda\mathbf E(U-\sum_{i\in S}\lambda_i\sigma_i)^2$。最优残差记为 $W$，令 $h_i=\mathbf E W\sigma_i$。对每条所变的边 $ij$，固定最优系数求偏导，由 [Ding–Song–Sun，Corollary 1.3](https://arxiv.org/abs/2107.09243) 在实场方向 $W$ 的二阶导数，
$$
        \partial_{K_{ij}} V
           =\kappa_4(W,W,\sigma_i,\sigma_j)+2h_i h_j
           \le 2h_i h_j=0 .
$$
确实至少一个端点的 $h$ 为零。有限能量给出 Gram 矩阵严格正定，最优系数连续，固定它求导即为最小值的导数。全部变边删去后最小残差是 $\mathbf E_0 U^2$，得 (13)。

### 镜像奇锥

有限图有镜射 $\theta$，边强镜像不变，满足 (1) 的同侧要求，$S$ 在镜下不变。正侧指标集为 $V^+$，写 $d_i=\sigma_i-\sigma_{\theta i}$。若 $U=\sum_{i\in V^+} u_i d_i$，$u_i\ge0$，则
$$
        \mathbf E U^2-\mathbf E_0 U^2
                \le \sup_{\lambda_i\ge0}
         \frac{\big(\mathbf E[U\sum_{i\in S\cap V^+}\lambda_i d_i]\big)^2}
              {\mathbf E(\sum_{i\in S\cap V^+}\lambda_i d_i)^2}.
                                                                    \tag{14}
$$
空集或零分母一项按零处理。

精确地，置 $p_S^{\rm odd}(U)^2$ 为 (14) 的右侧，则恒有
$$
         2\mathbf E U_1U_2
           \le p_S^{\rm odd}(U_1+U_2)^2
                   +\sum_{i=1,2}\big(\mathbf E_0 U_i^2-\mathbf E U_i^2\big)
       \quad\text{当 }S\text{ 分隔两组}.                            \tag{15}
$$
镜像奇源的方差在删边下未必非增，故不能无条件省掉最后一和。

证明 (14)。取 $V=\min_{\lambda\ge0}\mathbf E(U-\sum_{i\in S\cap V^+}\lambda_i d_i)^2$。在触及 $S$ 的边上保持镜像不变、同侧序和原强度上界，联合最大化 $V-\epsilon\sum K_{ij}$，$\epsilon>0$。最优残差仍记 $W$。此时 $h_{\theta i}=-h_i$，镜上 $h_i=0$，在 $S\cap V^+$ 有 $h_i\le0$、$\lambda_i h_i=0$。若某处 $\lambda_i>0$，则该对镜像站的所有正键均可同时乘同一个略小于一的数，保持全部约束。所涉及的每个偏导均至多零，故若有这样的正键，将严格增加目标值，矛盾。因此该对站孤立，残差中相应系数为零。于是 $W$ 仍是正侧系数非负的镜像奇源。由站镜折叠，每个正侧站 $h_i\ge0$，故 $S$ 上全部 $h_i=0$。再将所有所变的正键同比例缩小，得到同样的矛盾。最大点只能全部变边为零，令 $\epsilon\downarrow0$ 并沿射线优化即得 (14)。这个证明沿用 [Huang，Theorem 3.1](https://hexagonmath.org/2612.02399v2) 的最优预测法，但保持了镜像奇锥的系数约束。
