# 单向保序的秩一算子之和仍有严格幂损失

[磁化的低耗散逼近](slow-response.md)排除了所有像在线性自旋空间中的单向保序收缩。这里把像中的线性自旋换成**任意递增函数**，每项乘的系数允许由第二层上的有号表给出，项数任意。只要求逐项保序、整体二次收缩。同样的幂次障碍仍然成立。证明还给出一般保序收缩要取得常数收益时，各单站有序输运相对于总磁化输运的必要集中程度。

## 结论和范围

两枚原格临界零场无限体积自由态分别记为 $\mu,\nu$，自旋 $\sigma,\tau$。在 $Q_L=[-L,L]^3\cap\mathbb Z^3$ 上用它们的真实边际。沿用[低耗散逼近](slow-response.md#结论)的 $g_X,g_Y,\chi_X,\chi_Y$、$n_L=|Q_L|$ 和该文原格输入。两层幂界共同取 $1/2<\alpha\le\gamma<3/4$。写 $M_X=\sum_{i\in Q_L}\sigma_i$，$M_Y=\sum_{i\in Q_L}\tau_i$。

设 $T:L^2(\nu|_{Q_L})\to L^2(\mu|_{Q_L})$ 是保递增锥的实线性算子，$T1=T^*1=0$，$\|T\|\le 1$。令
$$
             e(T)=\frac1{n_L}\sum_{i\in Q_L} E_\mu[\sigma_i T\tau_i].
$$

**定理。** 假设 $T$ 有分解
$$
             TF=\sum_a B_a(\sigma)\,\lambda_a(F),                    \tag{1}
$$
其中每个 $B_a$ 递增，每个线性泛函 $\lambda_a$ 在递增函数上非负。则
$$
        \boxed{\quad
          e(T)\le C(1+g_Y(L)/g_X(L))L^{-\delta},\qquad \delta>0 .
        \quad}                                                      \tag{2}
$$
常数和幂只依赖两枚核及所列格点输入。允许任意有限项数，结果经极限也适用于这些分解的闭包。每一项本身的算子范数没有上界。$\lambda_a$ 自动杀常数，作为有号测度可在全构形空间取值，不要求其密度递增。$B_a$ 的支撑、形状、阶数全不受限。

这是对[单向有号矩阵判据](../../output/derivation.md#回到原格的有号表)中一种构造法的限制。若按 $g_X(L)\ge g_Y(L)$ 定向，即使两核相同，在 (1) 下也无法得到常数收益。允许只在相加后保序的算子则同核可取 $TF=F-EF$，有 $e(T)=1$。

## 有序输运中的必要条件

把第二层构形立方的每条边定向为在一个站 $j$ 从负翻正，写 $e=(x^-,x^+)$，$j(e)=j$，$\nabla_e F=F(x^+)-F(x^-)$。令
$$
    \ell_i(F)=E_\mu[\sigma_i TF],\qquad
    \ell(F)=\sum_{i\in Q_L}\ell_i(F)=E_\mu[M_X TF].
$$
由第一层 FKG，二者在递增函数上非负。这样的泛函都可表示为非负边流，
$$
        \ell_i(F)=\sum_e p_i(e)\nabla_e F,\qquad
        \ell(F)=\sum_e p(e)\nabla_e F .                               \tag{3}
$$
确实，代表它的有号测度杀常数，负部到正部有有序输运。任一负端集合的向上闭包在正部下的质量至少是原集合的负部质量，有限网络流定理给出输运。把每个有序对沿逐站向上路径连接，便得 (3)。

定义 $D(T)$ 为使 (3) 有共同选择、满足下式的最小 $D\ge0$，
$$
            p_i(e)\le \frac{D}{\chi_X(L)}p(e)
                  \qquad\text{对每个 }i\text{ 与 }j(e)=i\text{ 的边}.   \tag{4}
$$
不要求 $p=\sum_i p_i$。取此和总给出 $D\le\chi_X(L)$ 的选择。每个流的总质量由把原泛函作用到 $M_Y/2$ 决定，故最小值达到。对**任意**上述单向保序收缩，有
$$
              e(T)\le C L^{-\delta}
                 \big(1+D(T)g_Y(L)/g_X(L)\big).                     \tag{5}
$$

先说明 (5) 如何推出 (2)。令 $v_{ai}=E_\mu[\sigma_i B_a]$，$\beta_a=\sum_j v_{aj}$。由正关联及给定单站 $\sigma_i$ 后的条件正关联，
$$
       v_{aj}\ge G_X(i-j)v_{ai}\ge0,\qquad
                  \beta_a\ge c\chi_X(L)v_{ai}.
$$
第一式是给定 $\sigma_i$ 后的协方差非负，再用 $\sigma_i$ 的两态回归。第二式用盒中任意站的两点行和下盖。将 $\lambda_a$ 表为非负流 $f_a$，则
$$
               p_i=\sum_a v_{ai}f_a,\qquad p=\sum_a\beta_a f_a
$$
满足 (3) 和 (4)，且 $D\le C$。事实上，对一般 $T$ 也总有 $\ell(F)\ge c\chi_X(L)\ell_i(F)$ 对递增 $F$ 成立，直接取 $B=TF$ 即得。关键区别在于 (4) 对所有 $i$ 使用**同一份**总流 $p$。

## 在整个有序区间控制离散梯度

沿用[低耗散逼近的构造](slow-response.md#递归分裂)。写 $D_iU$ 为站 $i$ 的半差分。这里把起始窗半径改为
$$
    r_0=\lceil L^{1/3}\rceil,\qquad r_j=(2B)^j r_0,\qquad
    m=\max\{j:r_j\le L^{1/3+\theta}\}.
$$
$B$ 为该构造选定的固定大整数，$\theta>0$ 足够小，取 $L$ 足够大。前文的所有分裂界对任意足够大的起始半径一致成立，尤其 $q<1$ 固定，$q^m$ 仍按负幂衰减，边界误差至多 $C(r_m/L)^{1/2}$。故有递增奇函数 $U$ 和 $H=M_Y-U$ 满足
$$
       0\le D_iU\le1,\qquad
       E_\nu D_iU\le C L^{-b},\qquad
       \|H\|_2\le C L^{-b} n_L g_Y(L)                                \tag{6}
$$
对某个 $b>0$ 成立。

还需对任何两个构形 $x,y$ 有
$$
   |D_iU(x)-D_iU(y)|
     \le C4^m r_0^{-3+\gamma}
       \sum_{k\in Q_L\cap (i+Q_{2r_m})}\mathbf1_{\{x_k\ne y_k\}}.      \tag{7}
$$
以下证明此式。回忆每次在深度 $j$ 的父读数 $Z$ 上作
$$
   J=\sum_z\psi_s(z) Z_z,\quad s=Br_j,\quad
   p_Z=a(Z)g_Y(s),\qquad Z_\pm=J/2\pm\epsilon p_Z F(J/p_Z).
$$
此处 $F$ 是固定二阶导数有界的探针，$\psi_s$ 为光滑概率窗权。$a(Z)\ge4^{-j}$，$0\le D_iJ\le C s^{-3}$，且所有父读数在同一点的平均读数 $J$ 相加为线性概率平均。由积分形式的差商，
$$
 D_iZ_\pm(x)=w_\pm(x) D_iJ(x),\quad
 w_\pm(x)=\tfrac12\pm\epsilon\int_0^1 F'\left(
   \frac{(1-t)J(x^{i,-})+t J(x^{i,+})}{p_Z}\right)dt .
$$
$w_\pm$ 非负且相加为一。设 $N$ 为全格上两构形不同的站数，先只考虑有限 $N$。单站梯度界给
$$
  |w_\pm(x)-w_\pm(y)|\le C 4^j s^{-3+\gamma}N .
$$
因而对每个父读数、每枚平移，
$$
 \sum_\pm |D_iZ_\pm(x)-D_iZ_\pm(y)|
  \le |D_iJ(x)-D_iJ(y)|+
            C 4^j s^{-3+\gamma}N D_iJ(y).
$$
在所有父读数及所有平移上相加。第一项由平均的非负归一性，上盖为上一层所有读数和平移的梯度差绝对值之和。第二项中所有 $D_iJ(y)$ 之和恰为一。起始窗为线性，梯度差为零。迭代并用 $\sum_{j<m}4^j s^{-3+\gamma}\le C 4^m r_0^{-3+\gamma}$，得到 (7) 以 $N$ 为右端计数的版本，因为 $U$ 只选取最末层的部分读数和平移。最后 $D_iU$ 只读距 $i$ 至多 $2r_m$ 的盒内站，先在其余位置把两构形改为一致，便得到 (7)。

## 沿路径付费

取 (3)–(4) 的流，同时分解 $\tau_i$ 在本方向边上的增量
$$
  n_L e(T)=\sum_i\sum_{e:j(e)=i}p_i(e)\big(\nabla_e H+\nabla_e U\big).
$$
因 $H$ 递增，每条边只在自己的方向计一次，第一部分由 (4) 和收缩性上盖为
$$
 \frac{D(T)}{\chi_X(L)}\ell(H)
 \le C \frac{D(T)}{\chi_X(L)}n_L^2 g_X(L) g_Y(L)L^{-b}
 \le C n_L D(T)\frac{g_Y(L)}{g_X(L)}L^{-b}.                         \tag{8}
$$

第二部分不能把路径中间构形当作原律的样本。对每个 $i$，把已选定的 $p_i$ 分解成带权向上路径，起点测度为 $(T^*\sigma_i)_-\nu$，终点测度为 $(T^*\sigma_i)_+\nu$。这是有限无环图上按源汇分解非负流，将所有负散度点与共同源连接，所有正散度点与共同汇连接，再逐条扣去源汇路径即可。这里散度的符号约定为流入减流出。

每条路径最多在 $i$ 站翻一次。若其起点为 $x$、终点为 $y$，由 (7)，该次增量至多
$$
     2D_iU(x)+C4^m r_0^{-3+\gamma}
             \big(M_{D_i^*}(y)-M_{D_i^*}(x)\big),
$$
其中 $D_i^*=Q_L\cap(i+Q_{2r_m})$，$M_D=\sum_{k\in D}\tau_k$。因为向上路径的中途改动站必在终点也已改动，这一界同时覆盖未翻 $i$ 的情况。按路径权积分，由 $\|T^*\sigma_i\|_2\le1$ 与 (6)，
$$
   \sum_{e:j(e)=i}p_i(e)\nabla_e U
   \le C L^{-b/2}+ C4^m r_0^{-3+\gamma}\ell_i(M_{D_i^*}).            \tag{9}
$$

为控制末项，把 $Q_L$ 切成边长 $r_m$ 的盒 $A$，边部可截短。令 $A^*$ 为各盒扩宽 $2r_m$ 后与 $Q_L$ 的交。因 $\ell_i(\tau_j)\ge0$，由收缩性与两点行和，
$$
   \sum_{i\in A}\ell_i(M_{D_i^*})
   \le E_\mu\left[\left(\sum_{i\in A}\sigma_i\right)T M_{A^*}\right]
   \le C r_m^6 g_X(r_m)g_Y(r_m).
$$
总盒数至多 $C n_L/r_m^3$，故 (9) 对 $i$ 平均的第二项至多
$$
  C4^m r_0^{-3+\gamma}r_m^{3-2\alpha}
  \le C L^{-(2\alpha-\gamma)/3+
              \theta(3-2\alpha+\log 4/\log(2B))}.
$$
因 $2\alpha>\gamma$，可先取固定 $0<\theta<1/3$，使右端幂次至多 $-(2\alpha-\gamma)/6$，再取 (6) 相应的 $b$。结合 (8) 得 (5)，可取 $\delta=\min(b/2,(2\alpha-\gamma)/6)$。定理得证。$\square$

因此沿 $g_X(L)\ge g_Y(L)$ 的方向，若要让单向收缩的收益沿子列保持严格正下界，必有 $D(T)\ge c L^\delta g_X(L)/g_Y(L)$。这一必要条件在同核的中心化恒等算子上也成立。尚缺在不同核之间构造有此集中性且收益足够大的单向保序算子。
