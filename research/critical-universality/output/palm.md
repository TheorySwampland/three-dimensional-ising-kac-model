# 两枚无限簇的平移不变测度与临界热泛函

取最近邻临界格点模型。[两无限簇](../work/even-gap/infinite.md)给出了在最近邻键 $a$ 扎根的概率 $\mu_a$，[接触键](../work/even-gap/contact.md)式 (4) 证明了两个最近邻根的相容性。这里将根扩充为**任意一对不同格点**，并给出无根的 $\sigma$ 有限测度 $\mathfrak n$。它在每个有界盒被两簇同时碰到的事件上有限，恢复全部局部热泛函。给两枚无限簇指定各自的号以后，测度仍按原来未改温、未加场的局部 Gibbs 规则取样。还可得接触键数的下尾、无根测度的平移遍历性。

用 $\mathbb P$ 表两份独立自旋 $\sigma,\tau$ 连同[实开边](../work/finite-thermal.md#记号与结论)的原律，$\mathcal G$ 表只读类型 $d_x=\sigma_x\tau_x$ 和开闭边的记录。负域和正域分别为 $D,E$，各自的实簇独立取公平号 $\xi$，$\sigma_x=\xi_{C(x)}$。沿用[双臂](../work/finite-thermal.md)、[主热方向](../work/finite-rank.md#结论)、[无限簇](../work/even-gap/infinite.md)及[接触键](../work/even-gap/contact.md)的输入和结论。写 $p(R)=P(1,R)$，$\mathcal L$ 为在任意最近邻自旋积上取一的热泛函，$m(f)$ 为单份原律期望。这些格点推导不假设 $E_2>3$。

## 任意两站作为根

无根图上恰有两枚单端无限实簇 $C_-,C_+$，类型各异。令
$$
 A_a=\{\text{站对 }a=\{x,y\}\text{ 两端分别在 } C_-,C_+\},
 \qquad H_V=\{C_-\cap V\ne\varnothing,\ C_+\cap V\ne\varnothing\}.
$$
有唯一平移及立方群不变的测度 $\mathfrak n$，其在每个 $A_a$ 上的限制均有下列指定值。置 $a_0=\{0,e_1\}$，$c$ 为一条趋向无穷远的最近邻键，$J_{a,c}$ 指无配对指定的两个异域实簇同时包含 $a,c$ 各自的两端。对任意有界局部无号读数 $Y$，
$$
 \boxed{\quad
 \mathfrak n(\mathbf1_{A_a}Y)=
          \lim_{c\to\infty}\frac{\mathbb P(\mathbf1_{J_{a,c}}Y)}
                                  {\mathbb P(J_{a_0,c})},\qquad
 \mathfrak n(A_a)=\mathcal L(\sigma_x\sigma_y).
 \quad}                                                            \tag{1}
$$
特别地，当 $a$ 为最近邻键，$\mathfrak n|_{A_a}=\mu_a$。而对 $R\ge2$，
$$
                    \mathfrak n(H_{Q_R})\asymp 1/p(R).              \tag{2}
$$

**分母及局部极限。** 写 $\varepsilon_c$ 为键自旋积，$N$ 为远键距离。对任意固定局部函数 $f$，
$$
       \frac{\operatorname{Cov}(f,\varepsilon_c)}
              {\operatorname{Cov}(\varepsilon_{a_0},\varepsilon_c)}
                  \longrightarrow \mathcal L(f).                    \tag{3}
$$
将 $\varepsilon_c-m(\varepsilon_c)$ 预测到其自身半径 $N/8$ 的盒外，范数为 $O(p(N))$。用[秩一估计 (2)](../work/finite-rank.md#结论)比较两项，误差是 $O_f(p(N)^2 N^{-\omega})$，分母与 $p(N)^2$ 可比。又 $2\mathbb P(J_{a,c})=\operatorname{Cov}(\sigma_x\sigma_y,\varepsilon_c)$。对每个固定位移该比值极限严格正，由[两条短键的下盖](../work/finite-thermal.md#记号与结论)。故 (1) 的质量成立。

固定 $a$ 后，[无限簇条件律 (1)–(4)](../work/even-gap/infinite.md) 的证明适用于 $\mathbb P(\cdot\mid J_{a,c})$。只需在近端使用 $(\sigma_x\sigma_y-\tau_x\tau_y)/\sqrt2$，盒半径从 $C(1+|x|+|y|)$ 开始，双根离盒上盖为 $C_a p(r)$。这一步的常数允许依赖 $a$。两枚根均有实路离开任意固定盒，第三条贯穿的条件概率在固定内半径、外半径 $T\to\infty$ 时趋零。得到两枚单端无限簇。将该概率极限乘 (3) 的质量，记作 $\nu_a$。

**粘合。** 对任意另一站对 $b$，有 $\nu_a|_{A_b}=\nu_b|_{A_a}$。这是[重根恒等式](../work/even-gap/contact.md#重根的测度恒等式)的同分母形式。在有限远键时使用 $J_{a,c}\cap J_{b,c}$，先在固定盒内判断 $a,b$ 之间是否接通。若真实接通而盒内判断失败，一域有两枚互不连通的局部分量出盒，另一域也出盒。由刚才的条件三贯穿界，先送 $c$ 后送盒界即可。该论证同时给出有限多个 $A_b$ 及其补集的交与局部读数的收敛。所有站对可数，按首次成立的 $A_a$ 分段使用 $\nu_a$ 即得 (1) 和唯一性。对称性由各段相容及 (3) 的规范得到。

**击中质量。** $H_V=\bigcup_{a\subset V} A_a$。对有限 $V$，(1) 的分子可换成 $\bigcup_{a\subset V} J_{a,c}$。在 $V=Q_R$ 时，必有从 $2R$ 到 $N/K$ 的两域贯穿及远键在自身盒上走出 $N/K$ 的双臂。两处留固定比例缓冲，故在 $N\gg R$ 时分子至多 $C P(R,N)p(N)$。除以分母得 (2) 上盖。下盖见后文。特别地，**上盖常数与盒中所选站对的间距无关**。

## 局部 Gibbs 规则

在 $\mathfrak n$ 下给全部有限簇取独立公平号。两枚无限簇也可独立取公平号，或任意指定其各自的号。记所得带号测度为 $\overline{\mathfrak n}$。给定任意有限盒 $\Lambda$ 的盒外自旋和两端都在盒外的边，盒内的两份自旋分别按原来的 Ising 条件律独立取样，再按原给定自旋的开边规则取所有涉及盒内的边。这是一个 $\sigma$ 有限测度的条件等式。没有将 $\overline{\mathfrak n}$ 归一为全格的 Gibbs 概率。

为证，先固定一对盒外站 $a$，令 $U_a$ 表其两端类型相反且分别有完全在盒外的实路通向无穷远。$U_a\subset A_a$，由单端性和无限性，这种 $U_a$ 的可数并覆盖全质量。尤其外部边际是 $\sigma$ 有限的。

在 $\mathbb P$ 中取 $\mathbf1_{J_{a,c}}/\mathbb P(J_{a_0,c})$ 为权。若要指定无限簇的号，再乘以四倍近端两号为指定值的指标，按类型指定。该号因子仅读盒外且在给定无号图时均值为一。对固定有限集，带号局部极限就是 $\nu_a$ 上上述赋号。确实在大盒内判断这个有限集连同 $a$ 的限制划分时，若有两个局部分量在盒外才接通，它们同域且都离开大盒。另一域的根亦离盒，故同样由三贯穿上盖得到局部判定误差趋零。

取 $U_a(T)$ 为两根类型相反、均沿盒外实路走出 $Q_T$。先令 $N\gg T$。在 $U_a(T)$ 上把 $J_{a,c}$ 换成只许在 $\Lambda$ 外接通的 $J^{\rm out}_{a,c}$，后者给定盒外就确定。替换的归一质量误差随 $T\to\infty$ 趋零。事实上在差事件上，有一域从 $a$ 外走到 $Q_T$ 的路径不能在盒外接到远键。该域又有一条从 $\Lambda$ 最后离开后到远键的路径。两条在固定内盒与 $Q_T$ 间不能相连，并有另一域的贯穿。故又用同一个三贯穿上盖。取固定内盒包含 $\Lambda,a$ 和其邻圈。

以 $U_a(T),J^{\rm out}_{a,c}$ 及指定号因子为权时，任一有界局部函数与按原规则重抽盒内后的期望相等。两边先换回 $J_{a,c}$，令 $N\to\infty$，再令 $T\to\infty$，即在 $U_a$ 这片有限质量上得到等式。允许任意附加的局部外部因子，由单调类定理扩至所有可测外部因子。按第一个成立的 $U_a$ 拼接即得结论。

## 热泛函的两簇表达式

此处也给无限簇取独立公平号，用 $E_\xi$ 表给定无号图的号平均。对任意单份局部函数 $f,g$，有
$$
 \boxed{\quad
 \int E_\xi[\xi_{C_-}\xi_{C_+} f(\sigma)g(\tau)]\,d\mathfrak n
       =\mathcal L(f)m(g)-m(f)\mathcal L(g).
 \quad}                                                            \tag{4}
$$
须**先取号平均**，此后被积函数支撑在两无限簇均碰到 $f,g$ 的联合支撑的事件上，因 (2) 可积。一般不可把原来的有号函数直接在无限测度上积分。

证明时在原律中计算
$$
 \frac{\mathbb E[f(\sigma)g(\tau)(\varepsilon_c(\sigma)
                                  -\varepsilon_c(\tau))]}
      {2\mathbb P(J_{a_0,c})}.
$$
独立性和 (3) 使其趋于 (4) 右端。另一方面键差只在远键两端类型相反时非零，等于两簇号之积的两倍。先取号平均，要求这两枚簇都碰到联合支撑 $V$。按 $V$ 上第一个与远键双接通的站对分段，局部限制划分仍可按前节的三贯穿估计取极限，得到左端。

特别地，$\mathcal L(\sigma_S)$ 是无根图上如下事件的质量。两枚无限簇各含 $S$ 的奇数个点，每枚有限簇含偶数个点。对任意有限 $B$ 和站对 $a$，还有
$$
   \mathfrak n(\mathbf1_{A_a}d_B)
      =\mathcal L(\sigma_{a\triangle B})m(\sigma_B)
                         -m(\sigma_{a\triangle B})\mathcal L(\sigma_B).
                                                                     \tag{5}
$$
这是 (4) 取 $f(\sigma)g(\tau)=\sigma_a d_B$。因此只读类型时，根律由单模型的普通矩和热泛函完全指定。

## 接触数的倒数与各方向的出现

固定方向 $e$，$a=\{0,e\}$，记 $B_x=A_{a+x}$，$M_R=\sum_{x\in Q_R}\mathbf1_{B_x}$，$m_R=R^3p(R)$。这一节只计这个方向，不依赖不同方向平均。

首先 $\mathfrak n(M_R)=|Q_R|$，而
$$
 \mathfrak n(M_R^2)
   =\sum_{x,y\in Q_R}\mu_a(B_{y-x})
                \le C R^3 m_R
$$
由[接触键 (1)](../work/even-gap/contact.md#定义与结论)和双臂滑动幂。Cauchy 不等式即给 $\mathfrak n(H_{Q_{R+1}})\ge c/p(R)$，完成 (2)。同一论证给 $\mathfrak n(M_R>0)\asymp1/p(R)$。因 $p(R)\to0$，无根测度的总质量无限。

若 $x\in Q_r$，则 $x+Q_{2r}\supset Q_r$。平移求和，约定 $M_r=0$ 时商为零，得
$$
 \begin{split}
 |Q_r| E_{\mu_a}(1/M_{2r})
   &=\int\sum_{x\in Q_r}\frac{\mathbf1_{B_x}}
                         {\sum_{y\in x+Q_{2r}}\mathbf1_{B_y}}
                                            \,d\mathfrak n\\
   &\le\mathfrak n(M_r>0)\le C/p(r).
 \end{split}
$$
合并[指数矩上盖](../work/even-gap/contact.md#定义与结论)，对 $R\ge2$ 得
$$
 \boxed{\quad
   E_{\mu_a}\frac{m_R}{M_R}\le C,\qquad
   \mu_a(M_R\le t m_R)\le C t,\qquad
   \|M_R\|_{L^k(\mu_a)}\asymp_k m_R\quad(k\ge1).
 \quad}                                                            \tag{6}
$$
$M_R$ 在 $\mu_a$ 下至少为一。取最近邻热指数输入 $p(R)=R^{-E+o(1)}$，沿二幂半径使用 (6) 及单调性，几乎必然有 $\log M_R/\log R\to 3-E$。即使只用格点输入，$m_R\to\infty$ 也给出无限多接触。

进一步，$\mathfrak n$ 几乎处处，在**每个**最近邻方向都有无限多个接触。由 (6) 和可数平移，某方向有非零有限个接触是零测事件。若某方向完全没有接触的事件有正质量，取充分大固定盒使其在下述外部条件上仍有正质量。盒外两无限分量各自邻接一枚不同的盒内站，且在盒外图上没有该方向的无限簇接触。这样的盒存在，因为原图两无限簇从盒内各有一条单射无穷路，取最后一次离盒的内端。单端性保证删盒后各域恰有一枚无限分量。

在盒内指定一条目标方向的键。由立方格盒删一站后连通及两路的顶点版 Menger 定理，可用两条顶点不交路径将两枚入口内站分别接到目标键两端，不指定匹配，重合处容许零步。可取边长至少五，目标键远离盒界。令路径上的号和类型沿各自入口不变，开两条入口边和路径，关闭所有其余涉及盒内的边。此事件由局部 Gibbs 规则有正条件概率。盒外没有有限分量被接入无限簇，故得到非零有限个该方向接触，矛盾。于是任一定向最近邻根的全体平移已覆盖无根测度。特别地，(6) 所给的几乎必然体积指数也可在 $\mathfrak n$ 下同时取三个方向。

## 从远处接触读回根律

记 $\vartheta_x$ 为把 $x$ 移到原点的平移。若 $F$ 是任一固定有界局部无号读数，则有某个 $\eta>0$ 使
$$
    \boxed{\quad
       \frac{1}{M_R}\sum_{x\in Q_R}\mathbf1_{B_x}F(\vartheta_x\mathcal G)
          =\mu_a(F)+O_{\mathcal G,F}(R^{-\eta})
                   \quad\mathfrak n\text{ 几乎处处}.
    \quad}                                                         \tag{7}
$$
这允许读取 $x$ 周围所有的类型和局部开边，根的方向固定。特别地 $\mathfrak n$ 对平移遍历。这里的速度只要求某个严格正幂，尚非第二偶能量问题中所需的速度。

### 以一枚远接触的概率为单位

先设 $|F|\le1$，$\mu_a(F)=0$。置 $F_x=F\circ\vartheta_x$，$D_x=\mathbf1_{B_x} F_x$。有
$$
        |\mathfrak n(D_0D_x)|
               \le C_F p(d)d^{-\zeta},\qquad
                 d=1\vee|x|_\infty,\quad\zeta>0 .                  \tag{8}
$$
只需处理 $d$ 很大。取 $s=\lfloor\sqrt d\rfloor$。在 $\mu_a$ 下考察 $B_x$，先改成 $B_x^{\rm out}$，要求两端类型相反且在 $Q_s^c$ 的诱导图中均有无限实路。替换误差为
$$
     \mu_a(B_x\setminus B_x^{\rm out})
                \le C p(d)\,\frac{p_{21}(2s,d/K)}{P(2s,d/K)}
                \le C p(d)(s/d)^{\zeta_1},\qquad \zeta_1>0.       \tag{9}
$$
确实，若一端不能在盒外走向无穷远，取其无限单射路，进入 $Q_s$ 前及最后离开后两段在 $[2s,d/K]$ 给同域不同贯穿，另有根的异域贯穿。$x$ 处还须两根走出自身半径 $d/K$。在有限远键条件下先估计这些局部必要条件，照[条件律的贯穿数](../work/even-gap/infinite.md#条件律的贯穿数)所用四段，取较大固定 $K$，另留 $x$ 处的独立缓冲盒。具体用原律的上盖为
$$
       C p(s)\,p_{21}(2s,d/K)\,p(d)\, P(Kd,N/K)\,p(N),
$$
除以 $p(N)^2$ 再取极限即得 (9)。各段之间只用固定倍分离的密度上盖。

对 $G=F_x\mathbf1_{B_x^{\rm out}}$，有
$$
       |\operatorname{Cov}_{\mu_a}(F,G)|
                  \le C_F s^{-\zeta_2}p(d),\qquad \zeta_2>0.      \tag{10}
$$
说明 $p(d)$ 因子。先把 $G$ 限为要求在 $Q_s^c$ 中走到 $Q_M$ 外，$M>2d$，随后让 $N\to\infty$ 再让 $M\to\infty$。按[两端向量 (4)](../work/even-gap/infinite.md#留在原律的两端向量)和[有限远键的行列式](../work/even-gap/radial.md#有限远键下的上盖)，内端两行取 $1,F$，外端两列取 $1,G$。这里不平均任何对称性，使用[原双副本的秩一界 (12)](../work/finite-rank.md#从双副本正锥到统一秩一)。以 $r_0$ 为包含 $F$ 支撑及近根的固定大半径。内端向量二次范数至多 $C p(r_0)$，外端常数列至多 $C p(N)P(s,N)$，而 $G$ 列至多
$$
                    C p(d)p(N)P(s,N).
$$
这是因为远根到内侧预测壁有贡献时，远根须在自身处走出 $N/K$，并在 $[Ks,d/K]$、$[Kd,N/K]$ 各有两域贯穿。与此分开的 $x$ 盒内，$G$ 另要求从 $a+x$ 的双根走出 $d/K$。这些条件全与半径 $s/K$ 的壁分离，故对任意壁测试有同一概率上盖乘测试的一次范数。这正给所述列范数。将两行两列的界乘上 $C P(r_0,s)^2(r_0/s)^{\zeta_2}$，再除以配对分母的平方 $\asymp p(N)^4$，得到 (10)。结合 (9) 与 $\mu_a F=0$ 即得 (8)。

### 盒平均与平移遍历

记 $S_R=\sum_{x\in Q_R}D_x$。取 $P(u,v)\gtrsim(u/v)^\gamma$，$\gamma<2$，减小 $\zeta$ 使 $\gamma+\zeta<3$。由 (8) 对一端作二幂求和，有
$$
                   \mathfrak n(S_R^2)\le C_F R^3 m_R R^{-\zeta}.
                                                                     \tag{11}
$$
取 $l=\lfloor R^{1-\delta}\rfloor$，$0<\delta<\zeta/(2\gamma)$，且 $\delta<1/2$。平移 (1)，把 $Q_l$ 中每个接触依次当作根。用 $\partial_l Q_R=Q_{R+l}\setminus Q_{R-l}$ 及 $M(A)=\sum_{x\in A}\mathbf1_{B_x}$，得
$$
 |Q_l| E_{\mu_a}|S_R|
   \le \mathfrak n(M_l |S_R|)+\mathfrak n(M_l M(\partial_l Q_R)).
$$
第一项用 Cauchy、(11) 及 $\mathfrak n(M_l^2)\le C l^3m_l$。第二项每对距离与 $R$ 可比，故上盖为 $C l^3 R^2 l p(R)$。两项合并，
$$
        E_{\mu_a}|S_R|/m_R\le C_F\left(
                 R^{-\zeta/2}\sqrt{p(l)/p(R)}+l/R\right)
                       \le C_F R^{-\zeta_3},\qquad \zeta_3>0 .     \tag{12}
$$

给出从二幂填满整个半径的细节。对 $R\le t\le 2R$、$1\le h\le R$，写 $U=Q_{t+h}\setminus Q_t$，则
$$
                   E_{\mu_a}M(U)^k\le C_k ((h/R)m_R)^k .           \tag{13}
$$
按[有序接触键估计](../work/even-gap/contact.md#定义与结论) (1)，从最后一枚键向前求和。给定此前至多 $k$ 个位置，$U$ 中到它们或原点距离不超过 $u$ 的站数至多 $C_k h u^2$，因为只需取六面厚带。按二幂距离求和，每步上盖 $C_k hR^2p(R)$，这里用到 $\gamma<2$。

选 $0<b<\min(\zeta_3/4,1/4)$。对二幂 $R$，用 $O(R^{2b})$ 个宽至多 $2R^{1-2b}$ 的整数小段分割 $[R,2R]$。由 (12) 和 Markov 不等式，在网格点 $t$ 的 $|S_t|$ 超过 $R^{-b}m_R$ 的并概率至多 $C_F R^{3b-\zeta_3}$。由 (13) 取 $k=4$，任一小段接触数超出同一门限的并概率至多 $C R^{-2b}$。由 (6)，$M_R<R^{-b/2}m_R$ 的概率至多 $C R^{-b/2}$。三者在二幂上可和，得到 (7) 在 $\mu_a$ 下成立，$\eta=b/2$。对每个固定平移，比较盒差只需在同一小段界中将两端各添一段。故该结论在 $\mu_{a+y}$ 下对每个固定 $y$ 成立，按前文的覆盖即可传给 $\mathfrak n$。同时考虑可数个有限图样便给出局部经验律的收敛。

最后若 $V$ 为平移不变事件，以 $[0,1]$ 值局部函数 $F$ 在 $L^2(\mu_a)$ 中逼近 $\mathbf1_V$，误差至多 $\epsilon$。用 (1) 和 $Q_R=-Q_R$ 得
$$
 E_{\mu_a}\sum_{x\in Q_R}\mathbf1_{B_x}
                   |F_x-\mathbf1_V|
        = E_{\mu_a}\big[M_R|F-\mathbf1_V|\big]\le C m_R\epsilon .
$$
由 (6)，先限制 $M_R\ge\sqrt\epsilon m_R$，可知左端和除以 $M_R$ 以后的期望至多 $C\sqrt\epsilon$。令 $R\to\infty$ 用 (7)，再令 $\epsilon\to0$，得 $\mathbf1_V=\mu_a(V)$ 在 $\mu_a$ 下几乎处处成立。用平移覆盖即得 $\mathfrak n$ 遍历性。

这里恢复的是在一枚图的很多接触点读局部记录时所得的根概率。对某个固定接触点，把读数预测到很远的外部，仍需控制[两小球的混合](../work/even-gap/radial.md)或[反演变分式](../work/even-gap/reflection.md)。式 (8) 用现有热秩一只能给某个正的 $\zeta$，没有达到所需的 $3-E$。
