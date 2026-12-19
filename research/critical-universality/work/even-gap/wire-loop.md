# 沿一条回路作全硬接线时的单侧比较

## 结果

设 $\mu$ 为三维最近邻临界零场自由态。取一条长度 $n$ 的有限简单最近邻回路 $E$，边 $i$ 上自旋积记作 $Z_i$。对 $A\subset E$，记 $\mu_A$ 为给定 $A$ 中边的端点均同号后的律。设 $H$ 为任意可积自旋读数。令
$$
  \begin{split}
   g_i(A)&=\operatorname{Cov}_{\mu_A}(Z_i,H),\\
   C_{ij}(A)&=\mu_A[(Z_i-\mu_A Z_i)(Z_j-\mu_A Z_j)(H-\mu_A H)],\\
   M&=\min_{\pm}\max_{A\subset E,\ i\ne j\in E\setminus A}
                                 (\pm C_{ij}(A))_+,\qquad
   \delta=\max_{i\in E}|g_i(\varnothing)| .
  \end{split}
$$
只测未改动的**两条不同的物理键**。当只剩两条未接线边时，这两个不同的键积在条件律下相同，也须纳入试验。全部改动只有硬接线。无需调动正有限耦合、删键、减弱键或沿外壳封闭。

**定理。** 有 $C=C(n,\beta_c)$ 使
$$
 \boxed{\quad
  \max_{A,i\ne j}|C_{ij}(A)|+
  \max_{A,i}|g_i(A)|+
  \sup_{\substack{f\ {\rm 回路站上的翻号偶函数}\\\|f\|_{L^2(\mu)}\le1}}
                     |\operatorname{Cov}_\mu(f,H)|
                         \le C(M+\delta) .
   \quad}                                                         \tag{1}
$$
同一常数可用于包含该回路的任意有限自由盒。特别是当 $H$ 消去各单键，三阶累积的一个符号即可控制全部偶读数，且没有渐近误差。$H$ 的位置、对称性和符号均无要求。对任意实局部有号泛函 $\ell$ 满足 $\ell(1)=0$，也可将式中的 $H$ 理解为在回路站上的 $\ell$ 相对于自旋律的密度。这只涉及有限维限制。

## 两种相反方向的归纳

换 $H$ 的符号，可设全部 $C_{ij}(A)\ge-M$。给定 $A$，令
$$
 m_i=\mu_A Z_i,\quad d_i=(1+m_i)^{-1},\quad
 c_{ij}=\operatorname{Cov}_{\mu_A}(Z_i,Z_j),\quad
 \chi_{ij}=d_i d_j c_{ij},\qquad u_i(A)=d_i g_i(A).
$$
于是 $u_i(A)=\mu_{A\cup\{i\}}H-\mu_A H$。由 GKS 保留一条键及硬接线的极限，$m_i\ge\tau=\tanh\beta_c>0$，$c_{ij}\ge0$。对两个二值变量，$Z_i Z_j\le1$，因此
$$
       0\le\chi_{ij}\le\frac{1-\tau^2}{(1+\tau)^2}
                                  =:\rho<1 .                      \tag{2}
$$
把 $\mu_{A\cup\{j\}}=(1+Z_j)\mu_A/(1+m_j)$ 代入协方差，得
$$
 \begin{split}
  g_i(A\cup\{j\})&= g_i(A)+d_j C_{ij}(A)-d_j^2 c_{ij} g_j(A),\\
  (1+\chi_{ij})u_i(A\cup\{j\})
             &=u_i(A)-\chi_{ij}u_j(A)+d_i d_j C_{ij}(A).
 \end{split}                                                       \tag{3}
$$
第二式还用到 $\mu_{A\cup\{j\}}Z_i=m_i+d_j c_{ij}$。

**先逆推上界。** 只剩一条未接线边时它已强制同号，$u_i=0$。只剩两条 $i,j$ 时，由 $\prod_{l\in E}Z_l=1$，必有 $Z_i=Z_j$，所以
$$
             C_{ij}(A)=-2m_i g_i(A),\qquad u_i(A)\le M/(2\tau).
$$
设剩余 $l-1$ 条时各 $u_i\le D_{l-1}M$，$D_{l-1}\ge0$。剩余 $l\ge3$ 条时取当前 $u_i(A)$ 最大的一条 $i$，再任取另一条 $j$。由 (3)
$$
    (1-\chi_{ij})u_i(A)
         \le u_i(A)-\chi_{ij}u_j(A)
         \le(1+\chi_{ij})D_{l-1}M+M .
$$
由 (2) 即可取 $D_l=((1+\rho)D_{l-1}+1)/(1-\rho)$。这就给了所有 $u_i$ 进而所有 $g_i$ 的单侧上界 $C M$。这一步没有使用 $\delta$。

**再正推下界。** 从 $g_i(\varnothing)\ge-\delta$ 起，用 (3) 第一式，因 $c_{ij}\ge0$ 且已知 $g_j(A)\le CM$，每步 $g_i$ 至多下降 $(1+C)M$。故 $|g_i(A)|\le C'(M+\delta)$。代回 (3) 第一式即得全部 $C_{ij}$ 的双侧界。

沿任意顺序累加 $u_i$，得到所有 $|\mu_A H-\mu H|\le C''(M+\delta)$。乘回接线事件的概率即可控制其指标与 $H$ 的原律协方差。所有这类指标是变量 $(1+Z_i)/2$ 的无平方单项式，张成回路键积的全部函数。它们包含全部回路站的翻号偶函数，因给定回路键积后只剩整体翻号。每个站图样由有限能量有仅依赖 $n,\beta_c$ 的概率下界。故可把系数绝对和控制在 $C(n,\beta_c)\|f\|_2$ 内，例如按每个完整键图样作容斥展开。得 (1)。

## 对原题的推论

采用 [bond-sign.md (4)](bond-sign.md#固定路径和键协方差) 的充分长固定路径，并用该稿的简单回路闭合它。所有试验都在这条固定回路上。由 [absolute.md](absolute.md) 的两线张成及 [bootstrap.md 的平移推论](../bootstrap.md#平移表示没有格点振荡)，截止三含端点、翻号偶且立方不变的去真空局部商 $\mathcal Q$ 满足
$$
 \operatorname{span}\{\pi f:f\text{ 为回路上偶函数}\}=\mathcal Q,
               \qquad \pi Z_i=\pi B,\quad i\in E .
$$
$\pi$ 表示取对称部分、居中再取类，$B$ 是所选回路上的一条原键。因此消去 $B$ 的商对偶泛函若上述全硬接线三阶累积均同号，则为零。此推论没有能量单重或磁对可见的假设。

沿用 [proof.md](proof.md#问题和进度) 的 $r,R,f,h,f_0,h_0,k$ 及两侧全部对称和支撑要求，$\|h\|_2\le1$。取
$$
        H=h-\frac{K_\mu(B,h)}{K_\mu(B,h_0)}h_0
$$
计算 $M=M(H)$。存在 $q>3$，对 $0<\epsilon<q-3$，$r,R/r$ 充分大时有
$$
  \sup_{\|f\|_2\le1}\left|K_\mu(f,h)-
       \frac{K_\mu(f,h_0)K_\mu(f_0,h)}{k}\right|
    \le C_\epsilon\left((r/R)^q+
           r^{3+\epsilon}(M(H)+R^{-q})\right).                    \tag{4}
$$
常数只依赖模型输入、固定回路及 $q,\epsilon$。确实，按 [bond-sign.md (9)–(11)](bond-sign.md#从固定基传至任意内测试)，有 $\|H\|_2\le C$，对固定提升 $J$ 和 $\ell_R(w)=K_\mu(Jw,H)$ 有
$$
    |K_\mu(f,H)-\ell_R(\pi f)|\le C (r/R)^q\|f\|_2,\qquad
    \|\pi f\|\le C_\epsilon r^{3+\epsilon}\|f\|_2 .
$$
对固定回路上的读数作立方平均可用固定半径替代 $r$。全部单键同类，故 $\delta=O(R^{-q})$。由 (1) 及固定回路张成得 $\|\ell_R\|\le C(M(H)+R^{-q})$。对 $f,f_0$ 代入上式，用 $\|f_0\|_2+|K_\mu(f,h_0)|/k\le C$，得 (4)。

特别地，若某类外测试有 $M(H)\le C_0R^{-3-\alpha}$，$\alpha>0$，则该类对**全部内端**可取指数 $3+\min(\alpha,q-3)$，取 $\epsilon<\min(\alpha,q-3)$ 即可。尚缺一般外端的单侧上盖。三阶累积没有普通二阶 GKS 符号，且热消去仍须保留。
