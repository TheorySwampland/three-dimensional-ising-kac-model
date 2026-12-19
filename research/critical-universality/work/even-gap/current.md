# 带源双电流的两个分量和一枚无源分量

## 要估计的量

用 [proof.md](proof.md) 的原格记号，$x=r/R,\ q_s=g_s^2$，$\nu$ 是以参考磁窗平方标记无序异域实簇对的概率。下文把**类型读数**的协方差另作分解。新分解用整数电流的分量，和开边概率 $1-e^{-4\beta_c}$ 的实簇是不同的分划。以下臂估计只用于实簇。

在两端分别取固定数目的有界实窗 $w_i,z_j$，支在各自长度单位下的固定紧环带内。记
$$
    t_r(w)=\frac{1}{r^3q_r}\sum_u w(u/r)d_u,\qquad
    f=F((t_r(w_i))_i),\qquad h=H((t_R(z_j))_j).
$$
取 $F,H$ 为有界二阶连续可微的偶函数，前两阶导数有界。各端可分别作立方平均。窗的直径和离原点的距离有固定上、下尺度，$R/r$ 足够大使两组站距离至少 $cR$。常数可依赖窗的个数、支撑、上确界和函数的上述界，不依赖格尺度。特别允许 [probe.md (1)](probe.md#读数与结论) 的固定前缀。因此以下分解足以研究整个原题算子范数，包括磁对不可见的层。

本篇证明，给两枚源分量相反的类型，给其余电流分量独立公平类型。将 $f,h$ 按其余类型作 Walsh 展开，**凡双方共同用到至少两枚其余分量的项，全部取绝对值之和再乘 $k$，已经严格跨三**。恰好用到一枚的项可以换成在删去一枚无源分量的图上配对两个奇读数，误差同样严格跨三。式 (9) 给出完整公式。没有证明删图奇配对本身或无号几何项的充分衰减。

## 有限图上的精确表示

先在装下两端的有限自由盒 $G=(V,E)$ 上运算。暂用 $G_G(u,v)$ 表该图二点，$Z_G$ 表以站点公平概率为底的 Ising 配分函数。电流 $n$ 是各边非负整数，$\partial n$ 为奇度站集，$w(n)=\prod_e \beta_c^{n_e}/n_e!$。$\sum_{\partial n=\varnothing}w(n)=Z_G$。给无序站对 $a\subset A,b\subset B$，各有两个不同站，写
$$
  W_a=(\sigma_{a_1}\sigma_{a_2}-\tau_{a_1}\tau_{a_2})/\sqrt2,\quad
  \mathcal M_G^{a,b}(L)=\mathbb E_G[W_a W_b L(d)] .
$$
对任意类型函数这是正测度的积分，由 [infinite.md (3)](infinite.md#留在原律的两端向量) 的逐簇赋色，密度为 $2\mathbf1_{J_{a,b}}$ 对无号实边律。令
$$
   \mathcal M_G=\frac{4}{v_r^2v_R^2}\sum_{a,b}\mathcal M_G^{a,b},
             \qquad k_G=\mathcal M_G(1).
$$
$t_r,t_R,v_r,v_R$ 中始终用原无限格单位。用 $\mathcal M_G/k_G$ 计算类型读数，正是有限图的参考标记律在类型上的投影。也可用 (3) 中单独一对端点的未归一化正测度，下面的相对误差上盖不变。

置 $N=n_1+n_2$，取 $n_1$ 的源为 $a\cup b$、$n_2$ 无源，权为 $w(n_1)w(n_2)/Z_G^2$，**不除以四点函数**。只保留 $N$ 正边图中四根分属两枚分量、每枚各含一个近根和一个远根的情形。记两枚分量为 $K_1,K_2$，按近根任意编号。这个限制后的总流测度记作 $\rho_G^{a,b}$。给 $K_1,K_2$ 的类型分别为 $\eta,-\eta$，$\eta$ 公平。其余分量包括孤点，赋独立公平类型 $\epsilon_C$。则
$$
            \mathcal M_G^{a,b}(L)
               =\int \mathbb E_{\eta,\epsilon}[L]\,d\rho_G^{a,b}.
                                                                    \tag{1}
$$

为证 (1)，只须验 $L=\prod_{u\in S} d_u$。以 $Z_I=\sum_{\partial n=I}w(n)$、加号为对称差，左边为
$$
        (Z_{S+a+b}Z_S-Z_{S+a} Z_{S+b})/Z_G^2 .
$$
给定总流 $N$，每条边的电流单位加上编号。把它分给两层，第二层源要求为 $I$ 时，可行当且仅当 $I$ 在 $N$ 每个分量中为偶数。可行时各要求的分法数相同，因为给定一份改色方案后可按对称差把所有解互相双射。上述两项的第二层要求分别为 $S,S+b$。若 $b$ 两端同分量，则二者相消。若不同，则由总奇点是 $a\cup b$，每个含 $b$ 端点的分量恰再含一枚 $a$ 端点。两项之差的系数在 $S$ 于每个其余分量均为偶、两源分量也同为偶时为一，在前一条件成立且两源分量同为奇时为负一，其余为零。这正是右边赋号的矩。编号分法乘以 $\prod_e\beta_c^{N_e}/N_e!$ 恢复原权，得证。

## 删去源分量后的独立图

写 $\rho_G=4(v_r^2v_R^2)^{-1}\sum_{a,b}\rho_G^{a,b}$，可保留站对。用 $\mathbb P_\bullet=\rho_G/k_G$ 表其归一化。给定 $K_1,K_2$ 的完整站集及内部总流，余图
$$
                       D=G\setminus(K_1\cup K_2)
$$
按两份独立无源电流的和取样。事实上所有离开这两枚分量的边上整数为零，权为一；余图无源，两层求和恰给 $Z_D^2$。补上其余分量的公平类型后，$d|_D$ 具有 $D$ 上两份独立 Ising 自旋乘积的律。这个断言可对任意 $S\subset D$ 用同一改色证明，类型矩是 $(Z_{D,S}/Z_D)^2$。特别地，在给定两源分量后，
$$
      \Pr_D(u\leftrightarrow v)=G_D(u,v)^2\le G(u,v)^2 ,           \tag{2}
$$
连接按余图总流判断，缺站时取零。最后用单份 GKS 补回站和边。

给定 $u$ 的**整枚**余图分量后，剩余部分又是删图上的两份独立无源电流。因此对任意 $m$ 和站对 $(u_i,v_i)$，
$$
 \Pr_D\{u_i\leftrightarrow v_i\ (1\le i\le m),\
               C(u_1),\ldots,C(u_m)\text{ 互异}\}
          \le \prod_{i=1}^m G(u_i,v_i)^2 .                         \tag{3}
$$
按顺序揭示 $C(u_i)$，若以后的根已被删，目标失败，否则在新图用 (2)。这不是把相关的连通事件当作独立。下文只用 $m=1,2$。

## 绝对配对和

给定两源分量及全部无源分量的划分，固定 $\eta=+1$，令 $a_f(S),a_h(S)$ 为对其余公平号的 Walsh 系数，$S$ 是其余分量的子集。因 $f,h$ 是偶函数，改成 $\eta=-1$ 时系数各乘 $(-1)^{|S|}$，空系数和配对乘积均不变。由 (1)，
$$
  k_G\operatorname{Cov}_{\mathcal M_G/k_G}(f,h)
   = k_G\operatorname{Cov}_\bullet(a_f(\varnothing),a_h(\varnothing))
       +\int\sum_{S\ne\varnothing} a_f(S)a_h(S)\,d\rho_G .          \tag{4}
$$
空系数是把两源分量按相反类型固定、其余各簇类型独立平均的读数。它仍依赖未标记分划。

写
$$
  m_C=\frac{\sum_{u\in C}\sum_i|w_i(u/r)|}{r^3q_r},\qquad
  n_C=\frac{\sum_{v\in C}\sum_j|z_j(v/R)|}{R^3q_R}.
$$
对两枚不同的其余分量 $C,C'$，取半差 $\nabla_C f=(f|_{\epsilon_C=1}-f|_{\epsilon_C=-1})/2$。两次微积分基本定理给
$$
     |\nabla_C\nabla_{C'} f|\le
                   \max_{i,j}\|\partial_i\partial_j F\|_\infty\,m_C m_{C'} .
$$
用 Parseval 再用 Cauchy，
$$
 \sum_{S\supset\{C,C'\}} |a_f(S)a_h(S)|
        \le C_0\,m_C n_C m_{C'} n_{C'} .
$$
将两站和展开，(3) 控制不同分量上的两个跨端配对。由 $G(u,v)\le C q_R$ 及每侧的站数，
$$
 \begin{split}
 \mathbb E_\bullet\sum_{C\ne C'}m_C n_C m_{C'} n_{C'}
    &\le
       \left(
       \frac{C\sum_{u,v}\sum_i|w_i(u/r)|\sum_j|z_j(v/R)|G(u,v)^2}
             {r^3R^3 q_r q_R}\right)^2
      \le C'(q_R/q_r)^2 .
 \end{split}
$$
故
$$
   \boxed{\quad
     \int\sum_{|S|\ge2}\binom{|S|}{2}|a_f(S)a_h(S)|\,d\rho_G
              \le C k_G(q_R/q_r)^2 .
          \quad}                                                   \tag{5}
$$
相同的一次半差证明带 $|S|$ 的非空系数和至多 $C k_G q_R/q_r$。以上界在已给两源分量的条件律下也成立，去掉 $k_G$ 即可。由 [finite-thermal.md (1)](../finite-thermal.md#记号与结论) 的 $\xi>0,\alpha>1/2$，
$$
 k(q_R/q_r)^2\le C x^\xi(q_R/q_r)^3
                     \le C x^{3+\eta},\qquad \eta=\xi+6\alpha-3>0 . \tag{6}
$$
不必知道任何能量数值。这里先在有限盒证明相对界，再令盒趋于全格，$k_G\to k$。也可按 [norm.md](norm.md) 的谱输入使严格幂取任意小于 $e+4\Delta$ 的指数。

## 单分量项的删图公式

记 $\mathcal P_G$ 为两份无源电流之和的概率，$C$ 遍历其所有完整分量。令
$$
        L_C f(d)=\tfrac12\big(f(d|_{V\setminus C},+1_C)
                                  -f(d|_{V\setminus C},-1_C)\big).
$$
它是在 $G\setminus C$ 上的类型奇函数；$C$ 与窗相交的资料只是固定参数。定义 $\mathcal M_{G\setminus C}$ 时仍用原来的 $v_r,v_R$、站对求和及四根，任一根被删的项约定为零。则
$$
 \int\sum_{S\ne\varnothing}|S|a_f(S)a_h(S)\,d\rho_G
       = \mathbb E_{\mathcal P_G}\sum_C
             \mathcal M_{G\setminus C}((L_C f)(L_C h)).             \tag{7}
$$
事实上左侧先选 $S$ 中一枚 $C$，按 Walsh 正交即是两半差的配对。对每一站对，它必为其余分量。固定这枚完整分量，总配分权中它的内部为无源，跨界全零，外部是保留两枚分离源分量的权。因此可先在 $\mathcal P_G$ 中选择 $C$，把外部配分 $Z_{G\setminus C}^2$ 用 (1) 的归一带源测度替换。余图的源分量号可重新公平选择，因为两半差的乘积是偶的。于是得到 (7)。给定 $C$ 后不能把右侧当成完整格的奇量传递。

例如 $f=\cos t_r(w),h=\cos t_R(z)$ 时，置
$u_C=(r^3q_r)^{-1}\sum_{i\in C}w(i/r)$，$v_C$ 类似。则 (7) 的单项为
$$
   \sin u_C\sin v_C\,\mathcal M_{G\setminus C}
                   (\sin t_r(w)\,\sin t_R(z)),                     \tag{8}
$$
两个正弦只在未删站求和。由 $m-1\le\binom m2$ 对 $m\ge2$ 成立，得
$$
 \boxed{\begin{aligned}
 k_G\operatorname{Cov}_{\mathcal M_G/k_G}(f,h)
   ={}& k_G\operatorname{Cov}_\bullet(a_f(\varnothing),a_h(\varnothing))\\
      &+\mathbb E_{\mathcal P_G}\sum_C
             \mathcal M_{G\setminus C}((L_C f)(L_C h))
       +O(k_G(q_R/q_r)^2).
 \end{aligned}}                                                    \tag{9}
$$

所有式子可按如下方式用于原题。先作自由耗尽，左侧趋于 $k\operatorname{Cov}_\nu(f,h)$。右侧可直接对两主项之和取上极限或下极限，误差由 (6) 控制。若需分别取极限，可在固定 $r,R$ 上同时取收敛子列，因 (5) 后的一阶估计及空系数有界，两主项有界，不要求任意删图的红外极限唯一。对 [probe.md](probe.md#读数与结论) 的固定有限个余弦读数，(9) 的前两项之和的最大绝对值在任一这样的子列上与 $\mathcal S$ 双向可比，允许加 $Cx^{3+\eta}$。这里依赖该稿 (2) 的球面输入。所得真正的困难是无号条件均值的相关，以及一枚贯穿删集上带奇权的配对。一次半差绝对值上盖只给 $k q_R/q_r$，并未证明这两项之和严格跨三。
