# 实开图中每端只留一枚局部块，抹掉两个根

## 两种只读外邻层的试验

取最近邻临界自由态及题设的实开边，$p_*=1-e^{-4\beta_c}$。令 $D=Q_m$，$S$ 为 $D$ 的外邻站集，$\Lambda=D\cup S$。用 $\Lambda$ **全部诱导边**。取沿第一轴相距偶数 $N$ 的两个镜像装置，镜射记 $\theta_N$。在两端各自独立均匀抽一对不同站，条件于两对站命中相同的两枚异域全图实簇，不指定配对。记条件律为 $\pi$，命中概率的两倍为 $b_N$。取两种记录之一，两端做法相同。

1. **从标记块中选择。** 在 $\Lambda$ 诱导图中，若包含抽样站的两枚局部块中有一枚含整个 $D$，就留下该块的外邻站集 $C\cap S$，否则输出失败符号。另一枚块完全抹去。
2. **从全图局部块中选择。** 只看原点的局部块 $C$，若 $D\subset C$，输出 $C\cap S$，否则输出失败符号。这次连原点所在块是否标记也不问。仍使用同一条件律。

远端先镜射回近端坐标。各端只保留输出在本端立方群下的轨道，记为 $U,V$。均不保留锚站、类型、边或其它分划。第一种可以从 [ratio.md](ratio.md) 的两枚无序站集作确定映射得到，采样区域由立方盒改成了 $\Lambda$。$m$ 大时若成功，所留块占 $\Lambda$ 严格过半。第二种的输出只读原实开图，标记只进入抽样律。两种试验都可由题中 $\nu$ 实现，按 [unrooted.md 首节](unrooted.md#两个相同的盒) 将两个装置平移到两参考带的内部，各簇各端均匀抽一站后条件于四站分别落入相应装置。四个足迹分母正好消去标记权的四个计数。

取 $m$ 充分大后固定，置
$$
   D_m(N)=b_N\max_z\operatorname{Cov}_\pi
                  (\mathbf1_{\{U=z\}},\mathbf1_{\{V=z\}}).
$$
最大值可只取成功输出。每个对角项非负，**两种试验各有**
$$
 \begin{split}
    b_N&\asymp_m P(1,N)^2,\qquad
    D_m(N)\asymp_m\mathcal S(m,N)^2=N^{-2E_2+o(1)},\\
    \boxed{\displaystyle
           \lim_{N\to\infty}\frac{D_m(2N)}{D_m(N)}
                            =2^{-2E_2}.}
 \end{split}                                                       \tag{1}
$$
$\mathcal S$ 为原自旋扣参考单位球上确界，$E_2$ 为去真空偶立方空间的计重第二能量。故小于 $1/64$ 等价于所求严格隙。单个输出图样可以随 $N$ 在固定表中选最大值，无须预知哪一个图样能检出第二层。没有证明该比小于 $1/64$。这里的条件化可极罕见，不给原参考带不加条件的变差下盖。

## 从一枚块得到正系数递推

暂不取立方商。对 $T=D\cup J$，$J\subsetneq S$，写
$$
     U_T=\mathbf1_{\{\sigma|_T\text{ 常号}\}},\qquad d_T=\mu(U_T),
              \qquad F_T=U_T/d_T .
$$
$T$ 必连通，因每个外邻站都有一个邻点在 $D$。记 $\kappa_T>0$ 为独立边概率 $p_*$ 下 $T$ 的诱导图连通概率。对包含 $T$ 的连通集 $C$，以 $b(T\mid C)$ 表在 $C$ 的诱导图连通条件下 $T$ 的诱导图连通的概率，仍用独立边概率 $p_*$。当记录失败或 $T\not\subset C$ 时以下读数均置零，成功时可从记录恢复 $C=D\cup(C\cap S)$。取
$$
       f_T(C)=
     \begin{cases}
           b(T\mid C)/|C| &\text{第一种},\\
           b(T\mid C)     &\text{第二种}.
     \end{cases}
$$
以 $I h=(h(\sigma)-h(\tau))/\sqrt2$，$W_{ij}=I(\sigma_i\sigma_j)$，$M=\binom{|\Lambda|}{2}$，令
$$
     X_f=\frac1M\sum_{a=\{i,j\}\subset\Lambda}
                    W_{ij}\mathbb E[f\mid \sigma,\tau,a].
$$
这里按两份原自旋给定后的独立试开律，尚未条件于命中。记 $\mathcal B_T$ 为 $T$ 的实开诱导图连通事件。给定两份自旋和局部分划，每块内部的边服从独立试开条件于连通，故 $b(T\mid C)$ 是 $\mathbf1_{\mathcal B_T}$ 的相应条件均值。可将它换成这个指标再平均。

在第一种试验，若 $\mathcal B_T$ 发生，含 $T$ 的块为 $C$。两站都在 $C$ 时 $W_{ij}=0$。恰有一站在 $C$ 时，固定外站 $j$，内站的 $|C|$ 种选法给出同一 $W_{oj}$，$o=0$。两站都不在 $C$ 则读数为零。因而除去 $|C|$ 后，恰好得到 $\sum_{j\in\Lambda}W_{oj}$。在第二种试验无需分组，直接保留全部站对。又 $\mathcal B_T$ 的条件概率为 $\kappa_T U_T(\sigma)U_T(\tau)$。故两种情况统一成
$$
    M X_{f_T}=\kappa_T U_T(\sigma)U_T(\tau)\,I Z,\qquad
   Z=
    \begin{cases}
       \sum_{j\in\Lambda}\sigma_o\sigma_j &\text{第一种},\\
       \sum_{\{i,j\}\subset\Lambda}\sigma_i\sigma_j &\text{第二种}.
    \end{cases}                                                    \tag{2}
$$
这一步无需第二块的大小，且没有用条件化以后局部边仍独立的假设。

给定 $U_T$，令 $x_j=\mathbf1_{\{\sigma_j=\sigma_o\}}$，$j\in\Lambda\setminus T$。此时 $Z$ 是常数加上至多二次的多线性多项式。第一种的各一次系数为二。第二种令 $s=|T|,\ t=|\Lambda\setminus T|$，由
$$
        Z=\tfrac12\big[(s-t+2\sum_j x_j)^2-|\Lambda|\big]
$$
得各一次系数为 $2(s-t+1)>0$，二次系数为四，用了 $|D|>|\Lambda|/2$。以 $c_{T,L}$ 记这些系数，未出现者为零。于是
$$
  \boxed{\quad
  M I^* X_{f_T}=\kappa_T d_T
       \sum_{\varnothing\ne L\subset\Lambda\setminus T,\ |L|\le2}
           c_{T,L}d_{T\cup L}(F_{T\cup L}-F_T).
             \quad}                                                \tag{3}
$$
确实两个副本独立，左侧为 $\kappa_T U_T(d_T Z-\mu(U_T Z))$，再用 $U_T\prod_{j\in L}x_j=U_{T\cup L}$。

## 不必分别挑选每个增站方向

把 (3) 右边各正系数归一化成一步严格增集的转移概率。从 $T$ 走至 $\Lambda$ 最多 $|S|$ 步。将 (3) 除以对应系数总和，沿此链取期望相加，望远镜相消，精确得到 $F_\Lambda-F_T$。因此这些差全部由 $I^*X_{f_T}$ 生成。只有 $m$ 固定时才使用这里的系数。

若只读 $D^c$ 的偶函数 $H$ 与所有这些差正交，则 $\mu(H\mid U_T)$ 对每个 $T$ 都是同一数。对 $S$ 上给定图样 $z$，用容斥展开
$$
   \mathbf1_{\{\sigma|_D\equiv\xi,\ \sigma|_S=\xi z
                                  \text{ 对某个 }\xi=\pm1\}}
     =\sum_{L\subset\{j:z_j=-1\}}(-1)^{|L|}
                      U_{D\cup\{j:z_j=1\}\cup L}.
$$
上述条件均值因此也适用于左侧事件。由最近邻分隔、翻号和严格正的有限图样概率，这就是 $\mu(H\mid\sigma_S=z)$。故预测为常数。由正交补，所有单份盒内居中偶读数向 $D^c$ 的预测，都能由 (3) 的预测线性生成。对立方不变读数作立方平均后，所用 $f_T$ 也可平均，故只需轨道指标。该结论对每个偶读数精确成立。

## 谱比较与倍增比

取常数一作零列，另取所有成功轨道指标。设 $M_N(f,h)=\mathbb E[X_f\,\theta_N X_h]$。给定无号图后对簇号平均，得
$$
      M_N(f,h)=b_N\mathbb E_\pi[f(U)h(V)],\qquad
      (\wedge^2 M_N)_{0f,0h}
         =b_N^2\operatorname{Cov}_\pi(f(U),h(V)).
$$
两端随机边分别积分，用反射面分隔，故矩阵为 Gram 矩阵，协方差块也半正定。首格 $b_N\asymp_m P(1,N)^2$ 由固定站对比较得出，亦可对上盖逐对求和、下盖只留一对短键。取 $l=\lfloor m/2\rfloor$，上节证明对任意单份居中偶立方不变球面列 $\Sigma_l$ 有 [ratio.md (7)](ratio.md#不平移任何锚的生成式) 的精确预测表示。其余输入为有限张固定支撑、分别翻号偶、交换反对称、立方不变的列，已经全部具备。

具体地，取 $t=N/8$，以 $w_j$ 表单份球面传递 $T(l,t)$ 的 $j$ 阶外幂范数。由 [fringe.md 末节](fringe.md#从边界基到两个无号试验) 的反射型证明，$\|\wedge^2 M_N\|\asymp_m w_2^2$。消元时所有系数绝对值至多一，故半正定余块的最大对角元 $D_m(N)\asymp_m (w_2/w_1)^2$。此外 [ratio.md 的长传递证明](ratio.md) 对满足上述精确预测表示的固定有限列表给出
$$
   b_{2N}=2^{-2e}b_N+o_m(w_1^2),\qquad
   \wedge^2 M_{2N}=2^{-2(e+E_2)}\wedge^2 M_N+o_m(w_2^2)
$$
于矩阵范数。该步比较末端再传一段倍率二，在最低外幂能层上是同一个标量，且镜射型在固定有限框架上收敛并严格正定。其证明只用列的上述性质，允许重数及非初级方向。取 $0f,0f$ 位置的最大值是有限维 Lipschitz 运算，所得量为 $b_N D_m(N)\asymp_m w_2^2$。除以首格即得 (1)。结合 [norm.md (1)–(2)](norm.md#结论) 即得严格阈值的等价性，等于三时倍增比恰为 $1/64$。
