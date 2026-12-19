# 任意短站对权在先取格距极限时的严格三次估计

## 只需对整张系数表作有限个抵消

在 [exchange.md](exchange.md) 的内端取任意实系数表 $\lambda$，固定最大格距 $m$ 和带内余量 $\gamma r$，要求整张表在立方群下不变。$\lambda$ 可随 $r,R$ 改变，不要求逐处消去热方向。若 $U=\{H,H'\}$ 是两枚无序局部站集，记
$$
 F_\lambda(U)=\frac{v_r^2}{2|H||H'|}\sum_{a}\lambda_a
                        \mathbf1_{\{a\text{ 分落 }H,H'\}},\qquad
 N_\lambda=\sqrt{\operatorname{Var}_{\pi_U} F_\lambda} .
$$
外端取任意可积的无序站集读数 $G(V)$，两端都模去本端立方群。记 $x=r/R$，$e$ 是去真空偶立方谱底，$1<e<2$。写
$$
   b=(3+e)/2,\qquad b\le d< e+2 .
$$
令 $J_d$ 为[局部商](../bootstrap.md#最近邻的局部函数商)，保留非真空偶立方能量 $\le d$ 的全部方向。以 $\mathcal C$ 表立方平均，$L_a=\sigma_i\sigma_j-G(i,j)$，$a=\{i,j\}$，这里 $G(i,j)$ 专指磁二点。定义**固定盒中的**函数
$$
      f_*=\sum_{a=\{i,j\}}\lambda_a\,\mathcal C L_{\{0,j-i\}}.
$$
下述唯一消去条件只依赖每种位移轨道的系数总和，
$$
                             J_d f_*=0.                            \tag{1}
$$
约束数至多为 $\operatorname{rank}\mathbf1_{(0,d]}(H|_{\mathcal H_c})$，与 $m,r,R$ 无关。这里并未给出这个数的数值上界。只就当前 $m$ 而言，实际用到的是有限多个位移代表在商中的张成维数。

设 $d_+$ 是此扇区严格高于 $d$ 的第一能级。对任意 $d<q<d_+$ 及 $0<\epsilon<q-b$，有
$$
 \boxed{\quad k|\operatorname{Cov}_\pi(F_\lambda,G)|
 \le C\left[k x^2+x^q r^{-(q-b-\epsilon)}\right]
               N_\lambda\,\pi_V|G| .\quad}                         \tag{2}
$$
常数可依赖 $m,\gamma,d,q,\epsilon$、模型输入和固定几何。一个无需估计 $E_2$ 的选择是 $d=b$。于是
$$
 \boxed{\quad
   \limsup_{r\to\infty}
     \sup_{\substack{(1),\,N_\lambda\le1\\ \pi_V|G|\le1}}
           k|\operatorname{Cov}_\pi(F_\lambda,G)|
                  \le C L^{-e-2},\qquad R=\lfloor Lr\rfloor .
       \quad}                                                      \tag{3}
$$
这是严格大于三的幂。若 $d=b$ 且 $b<E_2\le3$，(1) 仅一条热条件。若另有非热态在 $b$ 以下或恰在 $b$，(1) 将其在有限位移表上能见的分量一并扣去。取 $d=3$ 则 (2) 本身给原格统一严格幂。

## 先把位移收到原点

写 $I f=(f(\sigma)-f(\tau))/\sqrt2$，
$f_\lambda=\sum_a\lambda_a L_a$。按 [occupancy.md (3)](occupancy.md#先给出上盖)，将 $F_\lambda$ 变成双份自旋带号列，恰得
$$
 X_{F_\lambda}=I f_\lambda,\qquad
 k\pi(F_\lambda G)=\mathbb E[(I f_\lambda)Y_G].                    \tag{4}
$$
确实，按两块分组，每组抽样站对数抵消 $|H||H'|$，跨两块的带号自旋对差恒定。同块时该差为零。外端带号列是
$$
   Y_G=\frac{2}{v_R^2}\sum_{c\subset B}\mathbb E[I L_c\,G(V_c)
                                                   \mid\sigma,\tau]
$$
其中 $V_c$ 由 $c$ 标出外端局部块。无须 $Y_G$ 也是单份差。

记 $T_t$ 为预测到同心格球面，半径可有有界取整误差。由 [uniform.md (1)、(3)](uniform.md#一步后仍有统一下盖)，固定充分大 $D$，有
$$
   \|T_{Dr}f_\lambda\|_2\le C\pi_U|F_\lambda|,\qquad
   \|T_{R/D}Y_G\|_2\le C\pi_V|G|.                                  \tag{5}
$$
第一式用 $T_{Dr} I f_\lambda=I T_{Dr} f_\lambda$ 和居中等距性。具体地，对两边的正负部分分别用双臂延长，在该文的 $m_X,m_Y$ 标度下，常数读数一的标度与一可比，由参考带上分离站对计数和二点求和得到。将本端任一正读数与另端常数一配对，按 (4) 的一般带号公式及 $k\asymp P(r,R)$，其标度与自身边际期望可比，然后用该文 (3) 的上盖。球面半径若要再向中间移动固定倍数，只需一次收缩。

将 $f_\lambda=f_*+u$ 分开。由 (1) 和商的定义，对 $t\ge Dr$ 有
$$
   \|T_t f_*\|_2\le C_{m,q} t^{-q}\sum_a|\lambda_a|
               \le C t^{-q} r^{b+\epsilon} N_\lambda.             \tag{6}
$$
第一步可在固定 $Q_m$ 里取零类子空间的任一固定基，用等价范数逐项估计。第二步用 [exchange.md (2)](exchange.md#任意带号系数) 及 $p(r)\ge c_\epsilon r^{-e-2\epsilon}$。这一点同时适用于极大正负系数的抵消。

## 保留平移误差的完整二次幂

因整表立方不变，
$$
         u=\sum_{\{i,j\}}\lambda_{\{i,j\}}
                       \mathcal C(\tau_i-1)L_{\{0,j-i\}} .
$$
对这个完整平移差，使用 [jet.md (11)、(13)](jet.md#最高次平移的精确像) 给出
$$
   \|T_{R/D} u\|_2\le C k x^2 \|T_{Dr}u\|_2
       \le C k x^2(\pi_U|F_\lambda|+N_\lambda).                   \tag{7}
$$
确实 $T_{Dr}u$ 在截止 $e+2$ 的商中与 $u$ 相同，所以属于该文 (11) 所需的二次平移像。再用双臂固定倍比较及 (5)–(6)。直接逐站取平移差绝对值会丢失这里的范数控制。

令 $\delta=q-b-\epsilon>0$。由两端分隔，用 (4)–(7) 在半径 $R/D$ 的格球面配对，得
$$
   k|\pi(F_\lambda G)|
       \le C [ k x^2(\pi_U|F_\lambda|+N_\lambda)
                     +x^q r^{-\delta} N_\lambda ]\,\pi_V|G|.       \tag{8}
$$
先代入 $G=1$。因 $\pi_U|F_\lambda|\le N_\lambda+|\pi_U F_\lambda|$，且 $k\ge c x^{e+(q-e)/2}$，将 $C x^2|\pi_U F_\lambda|$ 吸到左边，得 $\pi_U|F_\lambda|\le C N_\lambda$。再用 (8) 估计两项即得 (2)。固定大倍率 $L$ 时 $r^{-\delta}$ 趋零，由 [jet.md (6)–(7)](jet.md#商上的范数) 有 $\limsup_r k\le C L^{-e}$，常数与 $L$ 无关。这证明 (3)。

## 适用边界

(3) 对内端每个位移轨道的系数和**分别为零**的情形并非最强版本，此时 $f_*=0$，直接由 (7)–(8) 得原格 $C kx^2$ 上盖。新放宽之处是位移轨道间的线性组合只须在 $b$ 截止商中为零，即使它对 $(b,3]$ 的方向不为零也允许。这个区间的信号在格距极限中会被方差归一压低。若固定表上有非热方向在 $b$ 以下可见，仍须控制它们。对于一般两枚站集的非线性读数，(6) 的固定范围分解没有建立。题设 $f_0$ 使用宏观分离的站对，(1) 也不能从题设的秩一扣除自动推出。
