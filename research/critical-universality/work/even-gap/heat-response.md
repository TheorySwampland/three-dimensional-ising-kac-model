# 用临界热浴的磁化响应构造单向保序收缩矩阵

[有号矩阵判据](../../output/derivation.md#原格结论)允许在两层之间放一个保序的二次收缩算子。以下在实际的两枚固定临界铁磁核上构造一族这样的算子，给出同址收益的严格正下界。新构造通过热浴生成元的预解式把输出改动分配到各站。单站残差间的负内积只可能发生在相邻站，用一次空间差分即可支付，因而比独立使用各站的条件残差多得一个严格正幂。

## 结论和输入

令 $\mu,\nu$ 为两枚固定有限程核在各自临界点的全格零场自由态，分别写为 $\sigma,\tau$。可取最近邻与 $J_u(z)=\mathbf1_{\{|z|_1=1\}}+u\mathbf1_{\{|z|_1=2\}}$，$0\le u\le1$，两种次序都可。写 $X,Y$ 指代这两层。用 $Q_L=[-L,L]^3\cap\mathbb Z^3$ 及
$$
  g_X(s)^2=E_\mu[\sigma_0\sigma_{se_1}],\quad
  \chi_X(s)=s^3g_X(s)^2
$$
和 $Y$ 侧同样的记号。$\chi$ 是截至半径 $s$ 的磁化率的等价量。以下尺度取正整数。

在真实 $Q_L$ 边际上令 $T:L^2(\nu)\to L^2(\mu)$ 是算子范数至多一的实线性映射，$T1=T^*1=0$。要求 $F$ 逐站递增时 $TF$ 也逐站递增。记
$$
   e_L^{\rm lin}(\mu,\nu)=
    \sup_T |Q_L|^{-1}\sum_{i\in Q_L} E_\mu[\sigma_i\,T\tau_i],
$$
此处另要求 $T$ 的像落在 $\{\sigma_i:i\in Q_L\}$ 的线性张成内。不对输出层函数 $F$ 作线性要求，也不要求伴随保序。放开像空间约束即[单向有号表](../../output/derivation.md)的 $e_L$。在两层有限表上，矩阵 $b(x,y)=\mu(x)(T\mathbf1_{\{y\}})(x)$ 自动有零行和、零列和。

用以下格点输入，常数可依赖固定核，不随尺度变动。

* 两点 $G_i(z)\asymp g_i(1\vee|z|_\infty)^2$，对 $1\le r\le s$ 有 $c(s/r)^\alpha\le g_i(r)/g_i(s)\le C(s/r)^\gamma$，$1/2<\alpha\le\gamma<3/4$。隔厚度 $s$ 的任意边界对中心自旋的条件磁化绝对值至多 $C g_i(s)$。采用[尺度输入](../trace.md#尺度输入与原格差分)及[有限程估计](../finite.md)。另用第一层的单位差分 $\nabla_e\sigma_i=\sigma_{i+e}-\sigma_i$ 满足
  $$
    |E_\mu[(\nabla_e\sigma_i)(\nabla_e\sigma_j)]|
       \le C g_X(r)^2 r^{-2},\qquad r=1\vee|i-j|_\infty .
  $$
  这是[分离点差分 (98)](../trace.md#分离点处的全部导数)的两根特例，只需其格点前件。
* 最后的幂次推论还用[正距赔率引理二](../bootstrap.md#接线与有号分歧簇)的第二层版本。一个边长 $s$ 的盒与距它至少 $c_* s$ 的另一集合的联合律，对边际积有正的统一密度下界，可依赖 $c_*>0$，允许任意共同钉扎。

在 $A=Q_s$ 中，定住 $\tau$ 的全格外部，每站以速率一按自身条件律更新。记 $K_i$ 为给定其它各站后的单站条件平均，令
$$
  \mathcal A_A=\sum_{i\in A}(I-K_i),\qquad M_A=\sum_{i\in A}\tau_i,
  \qquad M_A^\circ=M_A-E_\nu[M_A\mid\tau_{A^c}].
$$
内积 $\langle\cdot,\cdot\rangle$ 用全格 $\nu$，包括对边界的平均。有限程保证只用一层固定厚度的边界。$\mathcal A_A$ 正半定，逆只在给定边界均值为零的空间上使用。定义
$$
 t_Y(s)=\frac{\langle M_A^\circ,\mathcal A_A^{-1}M_A^\circ\rangle}
                    {\|M_A^\circ\|_2^2},\qquad
 d_s(t)=\frac1{|A|}\left\langle M_A,
          \mathcal A_A(\mathcal A_A+t^{-1}I)^{-1} M_A\right\rangle .
$$
$t_Y$ 是先平均平稳磁化自协方差、再按初值归一的积分时间，$d_s(t)$ 是均值 $t$ 的独立指数时刻损失的磁化自协方差除以站数。均由谱分解直接得到。

**定理。** 对所有 $L,s\ge1$ 有
$$
 \boxed{\quad e_L(\mu,\nu)\ \ge\ e_L^{\rm lin}(\mu,\nu)
       \ \ge\ c\sqrt{\frac{d_s(\chi_X(L))}{\chi_X(L)}}
       \ \ge\ c'\sqrt{\frac{\chi_Y(s)}{\chi_X(L)+t_Y(s)}} .\quad}    \tag{1}
$$
$A$ 是辅助盒，其大小没有必要等于或小于 $Q_L$。所得算子还满足 $T\tau_i=c_{L,s}\sigma_i$，$c_{L,s}$ 与 $i$ 无关。另有某个有限 $z>2$ 使 $t_Y(s)\le C s^z$，因而
$$
             e_L(\mu,\nu)\ge c\,\chi_X(L)^{-1/2+(3-2\gamma)/(2z)} .
                                                                    \tag{2}
$$
在 (1) 中只取 $s=1$ 就有单站量级 $\chi_X(L)^{-1/2}$。这里取得更大的下界，仍未得到判据所需的正常数。

## 一枚盒内的保序分解

固定 $t=\chi_X(L)$。置
$$
          g_A=(\mathcal A_A+t^{-1} I)^{-1}M_A,\qquad
          h_{A,i}=(I-K_i)g_A\quad (i\in A).
$$
$g_A$ 给定外部时递增。确实它是 $\int_0^\infty e^{-u/t} e^{-u\mathcal A_A} M_A\,du$，热浴的同钟同均匀数耦合保持序。因此对任意逐站递增的 $F$，
$$
      \langle h_{A,i},F\rangle
       = E_\nu[\operatorname{Cov}(g_A,F\mid\tau_{i^c})]\ge0,
      \qquad \langle h_{A,i},\tau_j\rangle=0\quad(j\ne i).
                                                                    \tag{3}
$$
这里 $\tau_{i^c}$ 代表除 $i$ 外的所有站。记 $n=|A|$，$H_A=\sum_i h_{A,i}$。由单站投影及预解式，
$$
 \begin{aligned}
   \sum_{i\in A}\langle h_{A,i},\tau_i\rangle
      &=\langle M_A,H_A\rangle=n d_s(t),\\
   \|H_A\|_2^2+t^{-1}\sum_{i\in A}\|h_{A,i}\|_2^2
      &= n d_s(t).                                                \tag{4}
 \end{aligned}
$$

关键是给定任意有限实权 $b_i$，能把 $H_A$ 的同向相加估计传给有号和。写 $G_{ij}=\langle h_{A,i},h_{A,j}\rangle$。若 $i,j$ 不同且没有直接键，它们在给定其余各站时独立，$K_i,K_j$ 对易，于是
$$
                   G_{ij}=\|(I-K_i)(I-K_j)g_A\|_2^2\ge0 .
$$
记 $m$ 为第二层键程。利用 $b_i b_j=(b_i^2+b_j^2-(b_i-b_j)^2)/2$ 得
$$
  \Big\|\sum_{i\in A} b_i h_{A,i}\Big\|_2^2
   \le \sum_{i\in A} b_i^2\langle h_{A,i},H_A\rangle
        +C\sum_{i\in A}\|h_{A,i}\|_2^2
                    \sum_{|v|_\infty\le m}(b_{i+v}-b_i)^2 .        \tag{5}
$$
确实第二项只须补回有直接键的负内积，对其绝对值用两枚范数平方的算术平均即可。$b$ 在 $A$ 外可任意给定，额外项非负。第一项中的各系数没有逐站取绝对值。

## 平移平均与空间差分费用

对所有平移盒 $A'=A+x$ 采用相同做法，令
$$
   h_i=\frac1n\sum_{A'\ni i}h_{A',i}.
$$
对于全格任意有限支撑实权 $b$，
$$
 \left\|\sum_i b_i h_i\right\|_2^2
   \le C d_s(t)\left\{\sum_i b_i^2+
                    t\sum_{i,\,|v|_\infty\le m}(b_{i+v}-b_i)^2\right\}.
                                                                    \tag{6}
$$
证明时将盒心按每个坐标模 $2s+m+1$ 染色，总共至多 $C_m n$ 种。同色的两盒距离超过 $m$，盒中任一 $h_{A',i}$ 与另一盒的全部残差正交，由前者给定除 $i$ 外的全部自旋时均值为零及后者不读 $i$ 即得。先在颜色间用 Cauchy 不等式，再在颜色内求平方和，左侧至多为
$$
               \frac Cn\sum_{A'}
                \left\|\sum_{i\in A'} b_i h_{A',i}\right\|_2^2 .
$$
将 (5) 代入，对固定站 $i$，包含它的 $n$ 枚盒把参考盒内每个相对位置恰好用一次。故第一项的系数相加为 $\|H_A\|_2^2$，第二项中的范数平方相加为 $\sum_{j\in A}\|h_{A,j}\|_2^2$。由 (4) 得到 (6)。

对 $F$ 只读 $\sigma|_{Q_L}$，令 $u_i=E_\mu[F\sigma_i]$，此式在全格定义。取截断 $\theta$ 在 $Q_L$ 为一，$Q_{2L}$ 外为零，值在 $[0,1]$，Lipschitz 常数 $C/L$，以 $b_i=\theta(i)u_i$ 用 (6)。有
$$
     \sum_i b_i^2\le C\chi_X(L)\|F\|_2^2,\qquad
     \sum_{i,\,|v|_\infty\le m}(b_{i+v}-b_i)^2\le C\|F\|_2^2 .       \tag{7}
$$
第一式是对 $Q_{2L}$ 上自旋 Gram 矩阵用二点行和，同样适用于 $Q_{2L+m}$ 上的 $u$。对第二式，单位差分的 Gram 矩阵绝对行和至多
$C\sum_{r\ge1}g_X(r)^2<\infty$，用了 $\alpha>1/2$。对任意有限站集用 Schur 界，再耗尽即得 $\sum_i |u_{i+e}-u_i|^2\le C\|F\|_2^2$。沿格路相加涵盖 $|v|_\infty\le m$，截断本身只多花费 $C L^{-2}\chi_X(L)\|F\|_2^2$。

现在定义
$$
    T_0 G=\sum_{i\in Q_L}\sigma_i\,E_\nu[h_i G],
                 \qquad G=G(\tau|_{Q_L}).
$$
由 (3) 知此算子双侧杀常数、保持递增锥。$\langle F,T_0G\rangle$ 恰为 $\langle\sum_i b_i h_i,G\rangle$，因为 $Q_L$ 外的 $h_i$ 与所有 $G$ 正交。因而 (6)–(7) 给 $\|T_0\|\le C\sqrt{t d_s(t)}$。先在全格延拓 $u_i$ 再截断保证了没有盒壁上的跳跃费用。算子本身只作用在两枚有限边际之间。

由 (3)–(4) 及平移平均，$T_0\tau_i=d_s(t)\sigma_i$。除以上述范数上界就得到 (1) 中第一个实质下界。这个证明也适用于 $s>L$，因为外部只用于定义有限边际上的系数。

## 磁化率与有限时间

先有
$$
                   \|M_A^\circ\|_2^2\asymp n\chi_Y(s).            \tag{8}
$$
上盖由二点行和。对深度至少 $s/2$ 的两站 $x,y$，
$$
  E_\nu\operatorname{Cov}(\tau_x,\tau_y\mid\tau_{A^c})
               \ge G_Y(x-y)-C g_Y(s)^2 .
$$
取足够小的固定 $\epsilon>0$，只取内盒中 $|x-y|_\infty\le\epsilon s$ 的各对，由两侧幂界，右边至少为其二点的一半。其它条件协方差都非负，求和得 (8)，小 $s$ 由有限能量处理。对 $M_A^\circ$ 的单位谱测度，记谱参数为 $\lambda>0$，则
$$
 \frac{n d_s(t)}{\|M_A^\circ\|_2^2}
     = E_{\rm sp}\frac{1}{1+1/(t\lambda)}
     \ge \frac{1}{1+t_Y(s)/t},
$$
由凸性得到。故 (1) 全部成立。

最后给条件热浴的统一多项式时间上界。对任意长方格盒，边长至多 $k$，固定任意外部，记控制方差的最佳常数的上确界为 $P(k)$，即
$$
             \operatorname{Var}(F)
                \le P(k)\sum_{i\ {\rm 在盒中}} E\operatorname{Var}_i F .
$$
$\operatorname{Var}_i$ 指给定除 $i$ 外的全部站时的条件方差。有限 $k$ 时常数有限，因边界只需固定宽度的有限层，单站热浴不可约。把每个长度大于 $3k/4$ 的方向切成两个重叠子区间，各占原长度的约 $2/3$。先作一次切分，设 $D_1,D_2$ 为仅由其中一个子盒覆盖的两个端部，二者距离至少 $c k$。共同外部给定后，这两组的联合律由正距赔率下盖至少是 $\epsilon_0>0$ 倍的边际乘积，故去均值子空间间最大相关至多 $1-\epsilon_0$。确实扣掉这份乘积后归一化，边际仍相同。

写 $P_i$ 为去均值空间上到端部 $D_i$ 的条件投影。直和空间到原空间的相加映射 $(h_1,h_2)\mapsto h_1+h_2$ 的范数平方至多 $2-\epsilon_0$，取伴随给 $\|P_1 F\|_2^2+\|P_2 F\|_2^2\le(2-\epsilon_0)\|F\|_2^2$。故方差至多为两次给定端部后的平均方差之和乘 $\epsilon_0^{-1}$。每个剩余域就是重叠切分的一枚子盒。三方向作完，最多八枚盒，各边长至多 $\lfloor4k/5\rfloor$（$k$ 足够大）。在各子盒施用方差界并平均，重叠至多八次，得到
$$
                 P(k)\le 8\epsilon_0^{-3} P(\lfloor4k/5\rfloor).
$$
迭代给某个有限 $z>2$ 的 $P(k)\le Ck^z$，从而 $t_Y(s)\le C s^z$。取 $s=\lceil\chi_X(L)^{1/z}\rceil$，用 $\chi_Y(s)\ge c s^{3-2\gamma}$ 得 (2)。$\square$

这里的保序是逐样本的算子性质，联合表允许有负项。下界没有通过给定整层后的概率核单调性。即使在 $s\asymp L$，也尚未从 (1) 得出[跨核判据 (18)](../../output/derivation.md#回到原格的有号表)的常数收益。
