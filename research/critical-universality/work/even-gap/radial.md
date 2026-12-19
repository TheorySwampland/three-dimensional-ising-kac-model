# 在同一张含两枚无限簇的图上测出第二能量

## 定理

采用 [infinite.md](infinite.md) 构造的条件概率。令
$$
           \mu=\tfrac16\sum_{|u|_1=1}\mu_{\{0,u\}} .
$$
这是一张与 $r,R$ 无关的图的概率律。每站保留类型 $d_x=\sigma_x\tau_x$，每条最近邻边保留实开闭状态，不赋簇号。几乎必有两枚无限簇。内端读 $Q_r$，外端读 $Q_R^c$，各只用本域内边。各端独立地作均匀立方变换和公平的类型整体变号，再记所得记录为 $U,V$。亦即在各端只认类型的相同或不同关系。置
$$
 T_\infty(r,R)=\|\mathcal L_\mu(U,V)
        -\mathcal L_\mu(U)\otimes\mathcal L_\mu(V)\|_{\rm var}.
$$
这里用变差质量，不要求先知道哪些站属于无限簇。取任意两枚开球 $O_i\Subset\{0<|x|<1\}$ 与 $O_o\Subset\{|x|_\infty>1\}$。$T_{\rm ball}$ 只保留内、外端分别缩放为自身长度单位后在各开球全部立方像上的类型记录，不看开边。

令 $\mathcal S$ 为 [norm.md](norm.md) 的原题算子范数，$k$ 为原题参考协方差。则在该稿、[probe.md](probe.md) 的最近邻输入下，
$$
     \boxed{\quad
       \mathcal S(r,R)\asymp k\,T_\infty(r,R)
                         \asymp k\,T_{\rm ball}(r,R).
          \quad}                                                   \tag{1}
$$
只要求 $r,R/r$ 充分大，常数与下限可依赖固定几何和所引模型输入。无须三分量正幂，也无须假定 $E_2$ 与三的大小关系。可把 $T_{\rm ball}$ 换成下文 (6) 有限组有界读数间的最大绝对协方差。因此严格谱隙等价于
$$
          \liminf_{L\to\infty}L^{3-e}
             \liminf_{r\to\infty}T_{\rm ball}(r,\lfloor Lr\rfloor)=0 .
                                                                    \tag{2}
$$
只需用 [norm.md (2)](norm.md#结论) 及 $\lim_r k(r,\lfloor Lr\rfloor)\asymp L^{-e}$。若 $E_2=3$，(2) 左边有严格正的下界。此处把两枚标记接至无穷远，得到单一概率律。尚未证明 (2)。

## 有限远键下的上盖

用 [infinite.md (3)](infinite.md#留在原律的两端向量) 的 $W_a,W_b$。以 $\bar W_a,\bar W_b$ 表分别在近键、远键的所有立方像上取均值，立方作用中心都是原点。先各自独立随机选键，再条件于 $J_{a,b}$，记所得无号律为 $\mu_N$，$N=|z|_\infty$ 为远键一端到原点的距离。因为对任意近键方向，平均于远键轨道后的命中概率相同，近键的边际仍然均匀。由 [infinite.md (1)](infinite.md#结论)，$\mu_N$ 在每个有限盒内按变差收敛到 $\mu$。

写 $P=P(r,R)$、$p(h)=P(1,h)$，置
$$
          A=\bar W_a/p(r),\qquad
          B=\bar W_b/[p(N)P(R,N)],\qquad
          m=\mathbb E[AB]\asymp P .
$$
最后一个比较来自 $p(N)^2$ 的键协方差及准乘。取 $N\gg R$。对内、外任意有限分箱，设 $f_i,g_j$ 是给定原无号记录、平均掉本端随机化后的分箱概率，故为不变函数，分别和为一。另记 $f_0=g_0=1$。由实簇赋色，
$$
       M_{ij}=\mathbb E[A f_i B g_j]
             =m\,\mathbb E_{\mu_N}[f_i g_j] .                       \tag{3}
$$
独立随机化使两端记录的联合概率正是 (3) 除以 $m$。条件于两端各自的开边记录来计算时，这一步没有把两份簇号误当作独立。

取固定充分大的 $D$，$s=Dr,t=R/D$，在两张格上欧氏球面取预测 $X_i=\mathbb E[A f_i\mid\Sigma_s]$ 和 $Y_j=\mathbb E[B g_j\mid\Sigma_t]$。由 [infinite.md (4)](infinite.md#留在原律的两端向量)，
$$
        \sum_{i\ge0}\|X_i\|_2+\sum_{j\ge0}\|Y_j\|_2\le C .           \tag{4}
$$
此处首项单计。极少发生的分箱也包含在和内。因 $d$ 的整体变号已平均，两列都是分别翻号不变、交换反对称、立方不变的双份向量。由最近邻分隔，$M_{ij}=\langle\widehat T(s,t)X_i,Y_j\rangle$，其中 $\widehat T$ 是这个扇区的传递。按 [transfer.md](transfer.md#双副本的任意端点读数) 及 [probe.md](probe.md#移去第一行与第一列)，在此范围
$$
 s_1(\widehat T)\asymp P,\qquad
 s_2(\widehat T)\asymp\mathcal S(r,R).
$$
对 $i,j>0$ 用行列式控协方差，得到
$$
 \sum_{i,j>0}\left|\mathbb E_{\mu_N}[f_i g_j]
      -\mathbb E_{\mu_N}[f_i]\mathbb E_{\mu_N}[g_j]\right|
 \le \frac{\|\wedge^2\widehat T\|}{m^2}
    \|X_0\|_2\|Y_0\|_2\sum_{i>0}\|X_i\|_2\sum_{j>0}\|Y_j\|_2
 \le C\mathcal S/P .                                               \tag{5}
$$
先在有限盒分箱令 $N\to\infty$，再对外端柱集分箱取上确界即得 (1) 上盖。由于 $k\asymp P$，无需比较一个小概率事件和它的极限之比。

## 两道短键的预测都趋向热方向

在两枚开球分别取实光滑紧支窗的可数稠密列 $w_i,v_j$，包含有理线性组合。以 $\mathscr C$ 为立方平均，令
$$
 Q_l(w)=\frac{1}{l^3g_l^2}\sum_x w(x/l)d_x,\quad
 f_i=\tfrac12(1+\mathscr C\cos Q_r(w_i)),\quad
 g_j=\tfrac12(1+\mathscr C\cos Q_R(v_j)).                            \tag{6}
$$
仍取 $f_0=g_0=1$。对这些列 (3) 逐项成立。固定前缀的两端列预测范数一致有界。取 $\rho$ 足够小、$H$ 足够大，使半径 $\rho r$ 球面在所有内窗以内、$HR$ 球面在所有外窗以外，均有固定正间隔。置
$$
         a_r=\mathbb E[A\mid\Sigma_{\rho r}],\qquad
         b_{R,N}=\mathbb E[B\mid\Sigma_{HR}].
$$
由 (4) 所引的同一估计及固定倍率比较，二者范数有统一上盖。将 $A,B$ 换成这两个预测不改变 $m$，而中间传递范数至多 $CP$，故二者范数又都远离零。

在 $r\to\infty,\ R/r\to\infty,\ N/R\to\infty$ 的任意序列上，取 [probe.md (7)](probe.md#固定有限族与长传递) 的第一层强逼近框架向量 $\hat\varepsilon_l$，连续态为
$\hat\varepsilon=(\varepsilon_1-\varepsilon_2)/\sqrt2$。有
$$
          a_r=\alpha_r\hat\varepsilon_{\rho r}+o_2(1),\qquad
          b_{R,N}=\beta_{R,N}\hat\varepsilon_{HR}+o_2(1),            \tag{7}
$$
其中 $o_2(1)$ 是原律二次范数趋零，$|\alpha_r|,|\beta_{R,N}|$ 上下有正界。为证第一式，先把 $A$ 预测到半径 $u=\lfloor\sqrt r\rfloor$，其范数至多 $C p(u)/p(r)$，从 $u$ 到 $\rho r$ 的传递范数至多 $C P(u,\rho r)$。两者乘积有界，由所引 (7) 的 $j=1$ 情形，末端与热框架正交的部分是该乘积的 $o(1)$。第二式先将 $B$ 预测到半径 $v=\lfloor\sqrt{RN}\rfloor$，上盖为 $C P(v,N)/P(R,N)$，由 $HR$ 到 $v$ 的传递取伴随，再乘 $CP(HR,v)$，结论相同。这里用的都是固定倍分离后两根臂的预测，未把微观短键除以 $p$ 后当作二次有界。传递范数与 $P$ 的比较可由 [finite-rank.md (12) 前的预测上盖](../finite-rank.md#从双副本正锥到统一秩一) 及两端各插固定倍率的立方壁得到。

## 开球内的低层满射

把 $\hat\varepsilon$ 放在内窗以内的一张固定球面。在所有内窗之外的球面上，考察 $\hat\varepsilon f_i$ 的连续预测。它们投到双副本上述扇区任意有限组完整能层的直和 $W$ 后，线性张满 $W$。事实上若 $h\in W$ 与之全正交，可直接去掉立方平均。把热态传到开球内侧相当于在原点插入 $\hat\varepsilon(0)$ 乘非零常数。以零号读数消去常数，按 [probe.md (5)](probe.md#任何一个开壳足以探测所有有限低层) 的窗稠密、强度微分、极化与解析延拓步骤得到
$$
              \langle h\,\hat\varepsilon(0)
                         Q(x_1)\cdots Q(x_n)\rangle=0
$$
于开球内任意互异点。奇数项由分别翻号自动为零。$h$ 作为外面向量，反演后直接用 [null.md (1)](null.md#命题) 即得 $h=0$。这里热态已经在原点，因而无须再提取最高能量。外端先反演，热态仍是同一个向量，窗乘光滑正因子并反演坐标，稠密性不变。

取 $W$ 为至 $E_2$ 的全部能层，保留整个简并空间。固定足够大的前缀 $n$，两端到 $W$ 的矩阵皆满行秩。由 (7)，每列预测到 $s,t$ 的低框架坐标，等于该连续矩阵相应列乘 $\alpha_r$ 或 $\beta_{R,N}$ 再加 $o(1)$。确实，先在近键和窗之间插入 $\Sigma_{\rho r}$，在远键和窗之间插入 $\Sigma_{HR}$，用 Markov 性精确换成 (7)。每个读数有界，误差至多为 (7) 的二次误差，再用 [分离球面的重叠配对](../overlap.md#从格球面到球面芽) 即可。因此两个低投影的右逆范数有统一上界。

## 变差下盖

以这些列构成 $(n+1)$ 阶矩阵 $M$。由 [probe.md (7)–(9)](probe.md#固定有限族与长传递) 的外幂论证，
$$
                  s_1(M)\asymp P,\qquad
                  s_2(M)\asymp\mathcal S(r,R).
$$
具体地，对一阶、二阶外幂各把中间传递压到最低外幂框架。压缩损失可以小于原外幂范数的任意固定小倍数，由满行秩的有界右逆，压缩后的配对给出原范数的固定比例。换回去的误差由有限列范数控制，选得充分小即可。两阶之比给第二式。

用 $M_{00}=m$ 消元，系数均在 $[0,1]$，行列消元及其逆的范数只依赖 $n$。余块恰为
$m(\operatorname{Cov}_{\mu_N}(f_i,g_j))_{1\le i,j\le n}$。由于 $\mathcal S/P=o(1)$，第二奇异值与余块最大绝对元可比。故
$$
        P\max_{1\le i,j\le n}|\operatorname{Cov}_{\mu}(f_i,g_j)|
                       \asymp\mathcal S(r,R).                      \tag{8}
$$
由 $\mu_N$ 到 $\mu$ 只在有限个读数上取极限。若担心三个大参数的次序，可反设 (8) 下盖失败，取 $r,R/r$ 同时趋无穷的坏序列，再按 (1) 的整盒收敛（见 [infinite.md](infinite.md#结论)）逐对选 $N/R\to\infty$，使所有协方差改动为 $o(\mathcal S/P)$，即与上述一致下盖冲突。由 $T_\infty\ge T_{\rm ball}$ 且 $T_{\rm ball}$ 上盖每个绝对协方差，(1) 得证。

同样地，固定任意 $J$，取至第 $J$ 层的满射并用所有 $j\le J$ 的外幂，(8) 中协方差矩阵的第 $j-1$ 奇异值乘 $P$ 与 $s_j(\widehat T(r,R))$ 可比，$2\le j\le J$。按 [probe.md (10)](probe.md#重数的剥离) 可剥离能量和后读出四以下全部单份重数。这些陈述包含磁对不可见的有限能态。尚缺的是 $\mu$ 下这两小块的相关上盖达到 (2)，尤其是在两域始终各只留一枚无限簇的情况下。
