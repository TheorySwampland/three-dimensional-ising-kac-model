# 偶标量的能量、权重与球面谱秩

## 结论

* 式 (9)–(10) 给出各角阶、各径向频率可见标量的配对平方上界，计入每个标量的全部后裔及应力的最高自旋后裔。
* 式 (12) 把 $(0,3]$ 内非真空偶立方不变谱的单重性问题化成一对固定倍率格球面的概率表检验。判据尚未验证，不要求低层都能被一对磁点检出。
* 式 (16) 和 (21) 从临界四点推出可见标量的上界。再用自发磁化指数，式 (22) 给出最低非真空偶能量严格小于 $19/10$。七阶交叉对称的证书 (23)–(26) 将上界压到 $37/20$。十一阶证书 (27)–(29) 给出可见权下界，并将最低偶能量上界压到 $9/5$。式 (30) 给出应力二点系数超过单自由实标量的九成。

取三维临界最近邻零场 Ising 模型的共形极限。本文以[《Construction of the three-dimensional Ising conformal field theory》第二版][nn]的连续场性质为前提，改用二点核 $|x-y|^{-2d}$，$\frac12<d<\frac34$。将非真空、翻号偶、立方不变的球面本征态中能量至多三者取一组实正交归一基 $v$，能量记 $E_v$。它们是标量初级态。令 $c_v$ 由

$$
   \langle v(\infty)X(x)X(y)\rangle=c_v|x-y|^{E_v-2d}
$$

定义。以下得出

$$
 \sum_v E_v\,|c_v|^2
 < 6\,\frac{2^{-2d}}{1-d}\frac{d}{2-d}.
 \tag{1}
$$

再采用单位平移荷应力的球面代表和下述二、三点规范，可得

$$
 \sum_v\frac{E_v(E_v+2)^2}{60(E_v+1)}\,|c_v|^2
 +\frac{3d^2}{160\pi^2 C_T}
 <\frac{2^{-2d}}{1-d}\frac{d(d+1)}{(2-d)(3-d)} .
 \tag{2}
$$

式 (2) 可直接去掉应力项，无须应力构造。两式都是下面多参数不等式的弱化。利用不同的球谐阶、径向频率、同一标量的全部平移后裔可以进一步压低上界。结论同样适用于有下述球面结构的其它铁磁 Ising 共形切线。**没有假定所有有限程模型均已取得这样的切线。**

需要判定的是上述基是否只有一元。式 (1)–(2) 限制的是配对权重，单凭该上界不排除 $c_v$ 很小或为零的第二层。

## 球面与有号场

记球面均匀概率为 $dn$，$Y$ 为任意实球谐，次数为 $\ell$，归一到 $\int Y^2\,dn=1$。用单位球面的磁迹与磁点在球面的预测定义

$$
 M_Y=\int X(n)Y(n)\,dn,\qquad S=[X(0)],\qquad
 V_Y=SM_Y-\mathbf E[SM_Y].
$$

采用[共形场构造][nn]第 35、36 节的球面结构。具体假设为分离的磁相关、球面内外条件独立和自伴径向传递 $T_t=e^{-tD}$。任意正时间的传递为紧算子，且从二次空间有界地映到上确界范数空间。原点磁点以同心小球上的光滑概率窗逼近，球面投影的内积由另一端球反演后的磁二点给出，故强收敛到能量 $d$ 的单位向量 $S$，以正时间有界化知 $S$ 有界。磁迹用径向趋于单位球面的薄层逼近。二点的角奇性 $|n-n'|^{-2d}$ 可积，故有二次极限，各固定阶的 Wick 上盖也能传递。特别 $V_Y$ 二次可积。记 $\Pi_\lambda$ 为能量 $\lambda$ 的正交投影。由引理 35.3，$V_Y$ 的能量至少 $2d$。

核对上述低层的初级性。特殊共形生成元将这样的态降到能量不超过二的翻号偶、中心反演奇空间。由引理 35.4 和 $1+2d>2$，此空间为零，故为初级态。由第 35.4 节，旋转最高权不超过能量。一次至三次球谐中都无立方群不变向量，因而仅余旋转标量。再用中心反演偶性即得正交群标量。

有限铁磁图上的实外场方向 $f$ 可任意有号。[Ding、Song、Sun 推论 1.3][dss] 给出 $\operatorname{Cov}_{sf}(\sigma_a,\sigma_b)$ 在 $s=0$ 取最大。对此实函数求二阶导，得到

$$
 -\kappa_4(\sigma_a,\sigma_b,M(f),M(f))\ge0 .
$$

先取有限支撑，作自由耗尽。前两枚标可各取非负磁窗。沿磁场极限传递后，在零点和反演坐标零点取这两个窗的点极限。后两枚窗取任意有限个径向位置、同一球谐的迹的线性组合，各迹按本身半径乘以磁单位 $r^d$。先使径向位置落在固定正紧区间，点标与所有测试分离。薄层极限由上述角奇性控制，前两标的点极限可在球面预测中取，或用分离核收敛及 Wick 上盖。由此所得四阶负累积量是对数半径上的连续平移不变正定核。

具体地，取 $t\ge0$，$r=e^{-t}$，令

$$
 \begin{aligned}
 g_\ell(t)&=\langle M_Y,T_t M_Y\rangle,\\
 H_\ell(t)&=g_\ell(t)+\mathbf1_{\ell=0} e^{-dt}
           -e^{dt}\langle V_Y,T_t V_Y\rangle .
 \end{aligned}
 \tag{3}
$$

$H_\ell(|t|)$ 就是该正定核。未截断四点中，零和无穷远的两标条件到两面后，得到 $r^{-d}\langle SM_Y,T_t(SM_Y)\rangle$。真空项 $r^{-d}\mathbf1_{\ell=0}$ 被一种配对正好抵消，另两种配对依次给 $g_\ell(t)$ 和 $r^d\mathbf1_{\ell=0}$。此处用到 $\mathbf E[SM_Y]=\int Y\,dn$。这也说明不能把有号 $Y$ 的四阶负累积量逐 $t$ 判为非负。取等时核值或整个实轴的 Fourier 变换才有确定符号。

## 磁点和标量后裔

令 $(a)_k=\prod_{j=0}^{k-1}(a+j)$，约定 $(a)_0=1$，并置

$$
 b_{\ell,n}(u)=
 \frac{(u)_{\ell+n}(u-\frac12)_n}{(3/2)_{\ell+n}\,n!},
 \qquad
 B_{\ell,n}(E)=\frac{b_{\ell,n}(E/2)^2}{b_{\ell,n}(E)} .
$$

对 $0\le r<1$，Legendre 多项式 $P_\ell$ 满足

$$
 \frac12\int_{-1}^1 P_\ell(z)(1-2rz+r^2)^{-u}dz
   =\sum_{n\ge0} b_{\ell,n}(u)\,r^{\ell+2n}.
 \tag{4}
$$

一种直接核算是对 Rodrigues 公式分部积分 $\ell$ 次，提出 $(u)_\ell r^\ell/(3/2)_\ell$。余下是权 $(1-z^2)^\ell$ 的概率平均，指数换为 $u+\ell$，奇矩为零，偶矩为 $(1/2)_j/(\ell+3/2)_j$。在零点展开后，$r^{2n}$ 系数为

$$
 \frac{(-1)^n(u+\ell)_n}{n!}
 \sum_{j=0}^n\frac{(-n)_j(u+\ell+n)_j}{(\ell+3/2)_j j!}
 =
 \frac{(u+\ell)_n(u-1/2)_n}{(\ell+3/2)_n n!}.
$$

末式为有限二项卷积。函数在 $|r|<1$ 解析，故展开在整个区间成立。由球谐加法式，

$$
 g_\ell(t)=\sum_{n\ge0} b_{\ell,n}(d)e^{-(d+\ell+2n)t},\qquad
 g_\ell(0)=\frac{2^{-2d}}{1-d}\frac{(d)_\ell}{(2-d)_\ell}.
 \tag{5}
$$

末式也可在 (4) 先置 $r=1$，用 Rodrigues 分部积分和 Beta 积分直接算出。

对一枚单位初级态 $v$，记 $[v(x)]$ 为球内点 $x$ 的球面投影。共形反演及两点、三点的规范给

$$
 \begin{aligned}
 \langle [v(x)],[v(y)]\rangle&=(1-2x\cdot y+|x|^2|y|^2)^{-E_v},\\
 \langle [v(x)],SX(n)\rangle&=
     c_v(1-2x\cdot n+|x|^2)^{-E_v/2}.
 \end{aligned}
 \tag{6}
$$

第二行按角积分读。确实把第一槽反演到外侧，另一端保留 $X(0),X(n)$，三点中 $|0-n|=1$。两枚正交标量初级态间的核恒零，异能时由初级性和伸缩协变给出，同能时由初级二点公式给出。因而它们的后裔也正交。对 $0<\rho<1$ 记

$$
 V_v(\rho)=\int Y(m)[v(\rho m)]\,dm .
$$

由 (4)、(6)，两半径 $\rho,\rho'$ 的内积为 $\sum_n b_{\ell,n}(E_v)(\rho\rho')^{\ell+2n}$。所以

$$
 V_v(\rho)=\sum_{n\ge0}\rho^{\ell+2n} w_{v,n},\qquad
 \|w_{v,n}\|^2=b_{\ell,n}(E_v).
$$

这一步不需先对局域场逐次求导。将 $V_v(\rho)$ 等距映到分量为 $\sqrt{b_{\ell,n}(E_v)}\,\rho^{\ell+2n}$ 的序列，它们在 $\ell^2$ 中张成稠密，由幂级数唯一性可知。把坐标轴映回给出正交向量。径向缩放 $T_s V_v(\rho)=e^{-E_v s}V_v(e^{-s}\rho)$ 说明 $w_{v,n}$ 能量为 $E_v+\ell+2n$。与 (6) 第二行比较系数得

$$
 \left|\left\langle\frac{w_{v,n}}{\|w_{v,n}\|},V_Y\right\rangle\right|^2
    =|c_v|^2 B_{\ell,n}(E_v).
 \tag{7}
$$

$E_v\ge 2d>1$ 保证每个 $B_{\ell,n}(E_v)$ 都严格为正。

## 应力项

这一节采用[共形场构造][nn]引理 36.3 和推论 36.4 中的应力初级态和 Ward 恒等式。用三维对称无迹矩阵 $A$ 表极化，$\langle T_A,T_B\rangle=C_T A:B$，令 $c_T=-3d/(8\pi)$。具体地，置一枚磁点在无穷远、另一枚在 $n$，以 $c_T A:(x-n)(x-n)^\top/|x-n|^5$ 作为 $T_A(x)$ 的混合三点函数。此形状由平移、旋转、伸缩和无迹性固定。取包住 $n$ 的球，用以 $n$ 为心的伸缩场测通量，(36.10) 给出 $-4\pi (2/3)c_T=d$，确定了上述常数。取 $\ell=2$，$A:A=1$，$Y(n)=\sqrt{15/2}\,A:nn^\top$，球面四次积分给 $\|Y\|_2=1$。三点公式给

$$
  |\langle T_A/\sqrt{C_T},V_Y\rangle|^2
  =\frac{2c_T^2}{15C_T}=\frac{3d^2}{160\pi^2 C_T}.
$$

更一般地，对每个 $\ell\ge2$，只取应力的最高自旋后裔就能在能量 $\ell+1$ 保留

$$
    W_\ell=\frac{c_T^2}{C_T}
    \frac{\ell!}{4(3/2)_\ell}
    \frac{(5/2)_{\ell-2}^2}{(5)_{\ell-2}(\ell-2)!}
 \tag{8}
$$

的正权。其推导如下。选择复零向量 $u\cdot u=0$，把球面态 $[T_{uu}(zu)]$ 在 $z=0$ 的第 $k$ 个 Taylor 系数记为 $U_k(u)$，其中 $T_{uu}$ 为矩阵 $uu^\top$ 极化。只取有限次 Taylor 系数，复变量可按实偏导的复线性组合解释。内积作复双线性延拓，计算范数时第二向量取共轭。径向二点公式与磁三点公式给

$$
 \begin{aligned}
 \langle [T_{uu}(zu)],[T_{vv}(wv)]\rangle
  &=C_T(u\cdot v)^2(1-2zw\,u\cdot v)^{-5},\\
 \langle [T_{uu}(zu)],SX(n)\rangle
  &=c_T(u\cdot n)^2(1-2z\,u\cdot n)^{-5/2}.
 \end{aligned}
$$

第一行可先把 $x$ 槽反演到外侧。令 $R_a=I-2aa^\top/|a|^2$，$Q=1-2x\cdot y+|x|^2|y|^2$，则极化因子是 $(u\cdot R_x R_{x/|x|^2-y}v)^2$。将两反射的乘积通分消掉 $|x|^2$ 后代入 $x=zu,y=wv$，括号为 $(u\cdot v)/Q$，另有二点的 $Q^{-3}$。第二行也可由把 $X(0)$ 送到无穷远，剩下 $(u\cdot (n-x))^2/|n-x|^5$ 得出。

取 $k=\ell-2$，就有 $\langle U_k(u),U_k(v)\rangle=C_T 2^k(5)_k(u\cdot v)^\ell/k!$，而和 $SX(n)$ 配对是 $c_T 2^k(5/2)_k(u\cdot n)^\ell/k!$。由

$$
 \int(u\cdot n)^\ell(v\cdot n)^\ell dn
   = \frac{\ell!}{2^\ell(3/2)_\ell}(u\cdot v)^\ell
$$

得到 (8)。例如先取 $Y$ 为归一到复二次范数一的 $(u\cdot n)^\ell$，再用旋转不变性和球谐不可约性移到任一实单位球谐。应力初级态与标量族正交，故它们的权能相加。下文在 $\ell<2$ 或不用应力输入时约定 $W_\ell=0$。

## 每个径向频率的比较

令 $L_\xi(x)=x/(x^2+\xi^2)$，$x>0$。则对每个 $\ell\ge0$ 和 $\xi\in\mathbb R$，

$$
 \begin{aligned}
 &\sum_v|c_v|^2\sum_{n\ge0} B_{\ell,n}(E_v)
       L_\xi(E_v+\ell+2n-d)+W_\ell L_\xi(\ell+1-d)\\
 &\hspace{10mm}\le
   \mathbf1_{\ell=0} L_\xi(d)
   +\sum_{n\ge0} b_{\ell,n}(d)L_\xi(d+\ell+2n).
 \end{aligned}
 \tag{9}
$$

事实上 (3) 的末项是正权的指数和，衰减率至少 $d$，总权为 $\|V_Y\|^2$。由 $H_\ell(|t|)$ 正定且可积，Fourier 变换非负。指数 $e^{-\lambda|t|}$ 的变换为 $2L_\xi(\lambda)$，取 (7)–(8) 的正权下界就给 (9)。同理由 $H_\ell(0)\ge0$ 得到

$$
 \sum_v |c_v|^2\sum_{n\ge0} B_{\ell,n}(E_v)+W_\ell
   \le \mathbf1_{\ell=0}+\frac{2^{-2d}}{1-d}
                   \frac{(d)_\ell}{(2-d)_\ell}.
 \tag{10}
$$

留 $\ell=1,2$ 的第零项即可得 (1)–(2)。只要至少有一个 $c_v\ne0$，被省略的第一后裔径向项严格为正。如果全部 $c_v=0$，(1) 显然严格。此时 (2) 若取等，须 $H_2(0)=0$，进而由正定性 $H_2\equiv0$，而 (3) 中实际的应力衰减率 $3-d<2+d$ 比 $g_2$ 的首率更慢，矛盾。无需应力时两式显然严格。

## 应用边界

固定 $(\ell,n)$，$B_{\ell,n}(E)$ 随 $E>1$ 严格增加，唯 $\ell=n=0$ 时为常数。把各因子写成 $(E/2+j)^2/(E+j)$ 或 $(E/2-\frac12+j)^2/(E-\frac12+j)$ 即得。若采用最低热层及其三点系数，则 (10) 左端可先扣掉该层的全部和及应力，再以所有其它层允许的最低能量代入系数，直接给出其总配对平方的上盖。式 (9) 允许选径向频率继续缩小此上界。任何截断只舍去非负项。

要从权重推得单重性，还需要能量与三点系数间的新下界或能看到零系数层的检验。特别在重数大于一的同一能级上，所有双磁点只读一个线性泛函。不能把它对各基向量的总平方当作该层的维数。

[dss]: https://arxiv.org/pdf/2107.09243#page=2

## 不要求任何三点非零的球面检验

下面是独立于 (1)–(10) 的一个充要判据。它判定翻号偶、立方不变的非真空能量在 $(0,3]$ 内是否至多一重。在最近邻模型上取半径为 $s$ 的格外球内边界 $\Sigma_s$，即 $|x|\ge s$ 且有最近邻在 $|y|<s$ 的站集。真实临界自由态在这张面上的图样表记 $p_s$，两张面联合表记 $p_{s,t}$。不把面内外改成自由边界。翻号与立方群生成的有限群记为 $G$。取 $t=Bs$，$B>1$ 固定。定义

$$
 \begin{aligned}
 K_{s,t}(a,b)
 &=\frac1{|G|^2}\sum_{g,h\in G}
             \frac{p_{s,t}(g a,h b)}{p_s(a)p_t(b)}-1,\\
 A_s(B)&=\mathbf E_{\otimes}\,K_{s,t}(a,b)^2,\\
 C_s(B)&=\mathbf E_{\otimes}\,
     K_{s,t}(a,b)K_{s,t}(a',b)K_{s,t}(a',b')K_{s,t}(a,b').
 \end{aligned}
 \tag{11}
$$

下标 $\otimes$ 表四次独立抽取，$a,a'$ 服从 $p_s$，$b,b'$ 服从 $p_t$。$A_s$ 是先将两面图样各自独立随机作群变换后，联合表相对边际乘积的 $\chi^2$ 散度。$C_s$ 使用的也是相同一张表。置

$$
 R_s(B)=A_s(B)-\frac{C_s(B)}{A_s(B)}
$$

并在 $A_s=0$ 时置零。在最近邻谱中，把中心化、翻号偶、立方不变的所有能量按重数递增记为 $E_1,E_2,\dots$，不足的位置补 $+\infty$。采用[共形场构造][nn]定理 1.1、推论 14.10、引理 15.7 和第 35 节。则

$$
 \begin{aligned}
 A(B)&=\lim_{s\to\infty}A_s(B)=\sum_j B^{-2E_j},\\
 \lim_{s\to\infty}C_s(B)&=A(B^2),\\
 \boxed{\quad
 \dim {\bf1}_{(0,3]}(D)\mathcal H_c\le1
 \quad\Longleftrightarrow\quad
 \exists B>1,\quad
 B^6\liminf_{s\to\infty} R_s(B)<1 .
 \quad}
 \end{aligned}
 \tag{12}
$$

其中 $\mathcal H_c$ 是上述对称扇区。右边允许只试整数 $B$ 或二的幂，若成立则对充分大的 $B$ 全成立。可以把 $C_s(B)$ 换成 $A_s(B^2)$，不过单表形式在有限 $s$ 已有下文的单侧界。这个检验无需选择短键、投影方向、磁场多项式或谐波。另一项好处是**严格阈值只需在一个固定倍率达到**，无需预先估计临界幂和多重度。

**有限表恒等式。** 对称平均及减一使 $K_{s,t}$ 为中心化对称扇区内从 $\Sigma_s$ 到 $\Sigma_t$ 的条件期望算子 $T_{s,t}$ 关于真实面边际的核。记奇异值为 $\tau_j$，按降序带重排列。令 $x_j=\tau_j^2$。直接展开即有 $A_s=\sum x_j$，$C_s=\sum x_j^2$ 和

$$
 \begin{aligned}
 A_s^2-C_s
   &=\frac12\mathbf E_\otimes
       \big(K(a,b)K(a',b')-K(a,b')K(a',b)\big)^2,\\
 x_2&\le R_s(B)
      =\frac{\sum_{i\ne j}x_i x_j}{\sum_i x_i}
           \le 2\sum_{j\ge2}x_j .
 \end{aligned}
 \tag{13}
$$

下界可在 $\sum_j x_j(\sum_{i\ne j}x_i)$ 中逐项用 $\sum_{i\ne j}x_i\ge x_2$。上界把除 $x_1$ 以外的和记为 $b$，用 $2x_1b+b^2\le2b(x_1+b)$ 即得。

**控制高秩尾项。** 对足够大的 $s$，在中间插入 $\Sigma_{\sqrt B\,s}$。最近邻的壳分隔给精确分解

$$
 T_{s,Bs}=T_{\sqrt B s,Bs}\,T_{s,\sqrt B s}.
$$

条件期望与群作用等变，故无须在中间额外保留未平均的成分。按推论 14.10 中对固定比例分离集合的相对密度界，两项各自的 Hilbert–Schmidt 范数至多共同常数 $L_B$，与 $s$ 无关。两个 Hilbert–Schmidt 算子的乘积有迹范数至多 $L_B^2$，于是

$$
 \tau_j\le L_B^2/j,\qquad \sum_{j>m}\tau_j^2\le L_B^4/m .
 \tag{14}
$$

同样插入 $k$ 段可把 $\tau_j$ 上界改为 $C_{B,k} j^{-k/2}$，只需各固定倍率的密度界。逐个 $k$ 用奇异值乘积不等式 $\tau_{k(j-1)+1}(T_k\cdots T_1)\le\prod_{i=1}^k\tau_j(T_i)$ 即得。式 (14) 一项已足以通过迹极限。

**固定秩的上极限。** 固定 $m$ 与 $0<4\delta<B-1$，在两张面之间分别选一个位于 $1<|x|<1+\delta$ 的分隔带和一个位于 $B-\delta<|x|<B$ 的分隔带，带与相邻面都留正距，半径用 $s$ 换单位。把[引理 15.7][nn]用于第一张面与第二条带及其以外。任给 $\eta>0$，可固定一个加噪后取有限分箱的读数 $W$，使足够大 $s$ 时，

$$
 \left|\mathbf E FG-\mathbf E[(P_W F)G]\right|
    \le \eta\|F\|_2\|G\|_2,\qquad
 P_W F=\mathbf E[\mathbf E[F\mid W]\mid\text{全部自旋}].
$$

这是对 (15.21) 先平均得到的结论。$P_W F$ 只读第一条带。第二条带取同样的读数 $W'$，用于第二张面与第一条带及其以内。若需要，对 $P_W,P_{W'}$ 各自取群共轭的平均，记为 $P,P'$，误差不变。分箱可取有限个盒积分的区间，噪声非退化。不同读数的噪声独立。于是对两面任一对测试，

$$
      |\mathbf E FG-\mathbf E[(P F)(P'G)]|
      \le 2\eta\|F\|_2\|G\|_2 .
$$

每个映射都保持均值、保持对称性而且二次范数不增。若把 $F,G$ 取为两面前 $m$ 对单位奇异向量，所得两组传递后读数的 Gram 阵各至多为单位阵。对任意趋于无穷的 $s$ 列，可同时取这 $2m$ 枚向量在有限分箱下的条件均值的收敛子列。确实分箱概率趋于正数，条件均值由其概率负二分之一次幂控制。盒积分的收敛由光滑逼近和二点行和界，分箱后的噪声平均是盒积分的有界连续函数。故两组读数的全部 Gram 阵、交叉配对阵都收敛到连续场两条带上的相应量。各端保持中心化和不变性。

连续场中，经半径 $1+\delta$ 和 $B-\delta$ 的球面条件化，传递即为 $\big((B-\delta)/(1+\delta)\big)^{-D}$ 的双侧压缩，见引理 35.2。两组向量由上面的 Gram 界各给一份从 $\mathbb R^m$ 出发的压缩。原始交叉配对阵与压缩后交叉阵的算子范数误差至多 $2\eta$，因为估计适用于任意单位线性组合。因此

$$
 \limsup_{s\to\infty} \tau_m
   \le \left(\frac{B-\delta}{1+\delta}\right)^{-E_m}+2\eta .
$$

先送 $\eta$，再送 $\delta$ 到零。不需要把立方体的强收敛定理直接用于欧氏球。

**固定秩的下极限。** $E_m<\infty$ 时，在内球的严格内部、外球的严格外部用有界连续磁柱同时逼近前 $m$ 个球面本征向量，见引理 35.2。两组均作中心化和群平均。把这些柱传回格上，再分别预测到两面，所有交叉配对不变而各自 Gram 阵只能减小，故由极小极大原理及任意逼近精度，$\liminf\tau_m\ge B^{-E_m}$。若 $E_m=\infty$ 只需上界。此论证用最近邻全极限。

**判据。** 逐个 $m$ 的收敛与 (14) 给 (12) 前两式。把 (13) 传到极限。若 $E_2\le3$，左边给 $B^6\lim R_s(B)\ge1$。若 $E_2>3$，右边乘 $B^6$ 后当 $B\to\infty$ 趋零，因任意一个固定 $B_0>1$ 的和已有限。$A(B)=0$ 时由 $0\le R_s\le A_s$ 直接处理。证明完毕。

还可把上述量用于**区分阈值上的重数**。设 $E_1$ 单重，$E_2<\infty$ 的重数为 $m$。直接从 (13) 得

$$
 \lim_{s\to\infty} R_s(B)
     \sim 2m B^{-2E_2} \qquad(B\to\infty).
 \tag{15}
$$

因而若有 $E_2=3$，即使所有第二层与双磁点三点系数都为零，(15) 的乘 $B^6$ 极限仍至少为二。若 $E_1=E_2$ 且其重数为 $m$，相应渐近常数为 $m-1$。没有证明最近邻表满足 (12) 的严格上界。

[nn]: https://hexagonmath.org/2612.02399v2

## 至少一个可见偶标量的严格能量上界

把 (9) 的零角阶与中点交叉对称合用，可以证明

$$
 \boxed{\quad \exists v,\quad c_v\ne0,\qquad 2d\le E_v<5/2 .\quad}
 \tag{16}
$$

这里 $v$ 在上文的标量初级态中取。证明不用任何应力输入。起点是 [Goel，命题 3.1][goel] 中用四点函数在交叉中点的值与一阶导数约束最低能量的论证。以下给出新的定量步骤。

设 $f(z)=z^{2d}\langle X(0)X(z)X(1)X(\infty)\rangle$，四点在一条直线上。令 $z=4r/(1+r)^2$，$a=3-2\sqrt2$，$L=\sqrt2\,d$。取内外互为反演的两对磁点 $\pm\sqrt r\,n,\pm n/\sqrt r$，分别除以各对的二点函数。径向反射、交叉对称和切换给

$$
 \begin{aligned}
 f(z)&=1+\sum_{\lambda>0}q_\lambda r^\lambda,\qquad q_\lambda\ge0,\\
 \sum_{\lambda>0}q_\lambda a^\lambda&\ge1-2^{-2d},\\
 \sum_{\lambda>0}(\lambda-L)q_\lambda a^\lambda&=L.
 \end{aligned}
 \tag{17}
$$

确实 $z=1/2$ 时 $r=a$，三种配对除以同一分母后为 $1,1,2^{-2d}$，负四阶累积量至多最小配对的两倍。$f(z)=(z/(1-z))^{2d} f(1-z)$ 给 $f'(1/2)=4d f(1/2)$。在任一严格小于一的较大半径比较正级数，可逐项求导。于是

$$
 \chi(d):=(3-L)(1-2^{-2d})-L
 \ \le\ \sum_{\lambda>0}(3-\lambda)q_\lambda a^\lambda .
 \tag{18}
$$

**三以下只须考虑标量。** 对径点对在中心反演下不变，故其能量小于三的非真空投影是初级态，沿用上文引理 35.4 的论证。对 $n$ 旋转时这是一份从无向轴的函数到能量空间的等变映射，故只出现偶次球谐。由最高权上界只有零次和二次可能。二次初级态能量至少三，直接使用[共形场构造][nn]的 (35.11) 即可。具体取一份自旋二表示的对称无迹分量 $u_{ij}$，用 $K_i u_{jk}=0$ 及 $\sum_j J_{ij}u_{jk}=3u_{ik}$ 得

$$
 \Big\|\sum_i P_i u_{ik}\Big\|^2
   =2(\lambda-3)\sum_i\|u_{ik}\|^2 .
$$

后一旋转式由 $J_{ij}$ 在每个张量指标上分别作用及无迹性得到。故 (18) 中所有正项都是上文 $v$ 的贡献，逐项为 $(3-E_v)(4a)^{E_v}|c_v|^2$。

**第二级后裔。** 将球内对 $\pm b n$ 的态除以其二点函数，$0<b<1$。与 $[v(x)]$ 配对，按 (6) 同一反演算式，得到

$$
 c_v (2b)^E
 \left[(1+b^2|x|^2)^2-4b^2(n\cdot x)^2\right]^{-E/2},
 \qquad E=E_v .
$$

中括号取幂后的二阶项为 $b^2|x|^2 E(4P_2(n\cdot\widehat x)-1)/3$。而 $[v(x)]$ 径向内积核中，二阶常数与二次球谐的系数分别为 $b_{0,1}(E)$ 和 $5 b_{2,0}(E)$，后一个使用 $P_2(1)=1$。因此，除去基态所付的平方系数及相应的半径幂，第二级必须再付

$$
 A_2(E)=\frac{E^2}{9b_{0,1}(E)}
       +\frac{(4E/3)^2}{5b_{2,0}(E)}
   =\frac{E}{6(E-1/2)}+\frac{4E}{3(E+1)} .
$$

各初级态的后裔互相正交，且 $E+2>3$。在 (18) 保留这些负项，舍去其余负项，即有

$$
 \chi(d)\ \le\
 \sum_{E_v<3}
   |c_v|^2(4a)^{E_v}
   \big[3-E_v-(E_v-1)A_2(E_v)a^2\big].
 \tag{19}
$$

**有理数核算。** 反设所有 $c_v\ne0$ 的低层均有 $E_v\ge5/2$。$\chi(d)$ 在 $1/2\le d\le3/4$ 单调下降，求导后正项至多 $3\log 2$，负项绝对值至少 $3\sqrt2/2$。在右端 $\chi(3/4)>193/1000$。式 (19) 中每个 $|c_v|^2$ 的乘数小于 $176/1000$，因为 $(E-1)A_2(E)$ 递增而 $4a<1$，故只须代 $E=5/2$。

再在 (9) 取 $\ell=0,\xi=6$，写 $L_6(x)=x/(36+x^2)$。右端随 $d$ 递增。$n=0$ 时由 $d<6$，$n>0$ 时用 $b_{0,n}(d)$ 的对数导数至少 $1/d$，而 $L_6(d+2n)$ 的对数导数大于 $-1/(d+2n)$。左端每个 $|c_v|^2$ 的乘数有逐项统一下界，因为 $B_{0,n}(E)$ 非减，且 $L_6$ 在闭区间上的最小值在端点。于是用以下两个有理界就够了，

$$
\begin{aligned}
 G_*&=L_6(3/4)+
   \sum_{n=0}^{31}b_{0,n}(3/4)L_6(3/4+2n)
   +\frac{141422/100000-\sum_{n=0}^{31}b_{0,n}(3/4)}
          {3/4+64}
 <\frac{64}{1000},\\
 J_*&=\sum_{n=0}^{31} B_{0,n}(5/2)
       \min\{L_6(7/4+2n),L_6(5/2+2n)\}
 >\frac{589}{10000}.
\end{aligned}
 \tag{20}
$$

第一式的尾项用 $\sum_n b_{0,n}(3/4)=\sqrt2$ 和 $L_6(x)\le 1/x$。以上数值只需 $141421/100000<\sqrt2<141422/100000$ 及分数运算。两和可按如下算法精确核算。

~~~python
from fractions import Fraction as F

def next_term(u, n):
    return (u + n) * (u - F(1, 2) + n) / ((F(3, 2) + n) * (1 + n))

def weight(x):
    return x / (36 + x*x)

d, e = F(3, 4), F(5, 2)
g, j = weight(d), F(0)
tail = F(141422, 100000)
b = y = F(1)
for n in range(32):
    tail -= b
    g += b * weight(d + 2*n)
    j += y * min(weight(e - d + 2*n), weight(F(5, 2) + 2*n))
    b *= next_term(d, n)
    y *= next_term(e/2, n)**2 / next_term(e, n)
g += tail / (d + 64)
assert g < F(64, 1000) and j > F(589, 10000)
~~~

合并 (9)、(19) 和 (20) 得

$$
 \frac{193}{1000}<\chi(d)
 \le \frac{176}{1000}\frac{G_*}{J_*}
 <\frac{193}{1000},
$$

矛盾。这证明 (16)。因而 (12) 中的谱秩至少为一。仍要排除第二元，包括首层重数大于一的情况。

[goel]: https://hexagonmath.org/2612.03280v1

## 最近邻模型的 $19/10$ 界

仅在零场临界点作上面的四点比较，就有

$$
 \frac12<d\le\frac{11}{20}
 \quad\Longrightarrow\quad
 \exists v,\qquad c_v\ne0,\quad E_v<19/10 .
 \tag{21}
$$

再采用[Goel 的自发磁化指数][mag]以及经典自发磁化下界，得到最近邻模型的最低非真空偶能量 $E_1^{+}$ 满足

$$
 \boxed{\qquad 2d\le E_1^{+}<19/10 .\qquad}
 \tag{22}
$$

具体地，按[相变两侧的指数关系，第 3.29 命题证明][both]，令 $t=\beta-\beta_c>0$，自发磁化为 $t^{d/(3-E_1^{+})+o(1)}$ 并且至少为 $c\sqrt t$。故 $E_1^{+}\le3-2d$。若 $d>11/20$ 即得 (22)，否则用 (21)。该最低层有标量与自旋对的配对非零，见 [Goel，命题 3.1][goel]。上面的额外输入来自预印本，(21) 本身没有用变温理论。

**证明 (21)。** 仍使用 (18)–(19)。设 $b=11/20$，$s=19/10$。若可见低层均有 $E_v\ge s$，则 $\chi(d)\ge\chi(b)>407/1000$，而 (19) 中每个 $|c_v|^2$ 的乘数小于 $525/1000$。用 $2^{-11/10}<46652/100000$，$(4a)^{19/10}<4891/10000$ 就够，均可取十次方核对。现取 (9) 的 $\ell=1,\xi=12$，其右端随 $d$ 增加。归一到 $b$ 后按 (5) 截尾，得到上盖

$$
 G_{**}=\sum_{n<16}b_{1,n}(b)L_{12}(b+1+2n)
       +\frac{(46652/100000)b/((1-b)(2-b))-\sum_{n<16} b_{1,n}(b)}
              {b+33}
       <\frac{468}{100000}.
$$

左端每个 $|c_v|^2$ 的乘数至少为

$$
 J_{**}=\sum_{n<16}B_{1,n}(s)
       \min\{L_{12}(s+1-b+2n),L_{12}(7/2+2n)\}
       >\frac{611}{100000}.
$$

两个分数界中，$b_{1,0}(b)=2b/3$，$B_{1,0}(s)=s/6$，逐次分别乘以 $R(b,n)$ 和 $R(s/2,n)^2/R(s,n)$ 即可精确相加，其中

$$
 R(x,n)=\frac{(x+1+n)(x-1/2+n)}{(5/2+n)(1+n)}.
$$

由 $(525/1000)(468/611)<407/1000$ 得矛盾。此界仍不能排除低层重数或另一枚相关标量。

[mag]: https://doi.org/10.5281/zenodo.25367927
[both]: https://hexagonmath.org/2612.04100v1

## 七阶交叉对称给出 $37/20$

把 (17) 的实直线限制放开，可以在有序相输入相同的条件下继续加强 (22)。本节的临界估计独立于外场比较 (9)，无须应力规范，也无须假定谱隙或算子重数。

$$
 \boxed{\quad
  \frac12<d\le\frac{23}{40}
   \quad\Longrightarrow\quad
  \exists v,\qquad c_v\ne0,\quad E_v<\frac{37}{20} .
 \quad}
 \tag{23}
$$

与 $E_1^{+}\le3-2d$ 合用，就在所有 $1/2<d<3/4$ 上给出 $E_1^{+}<37/20$。由 [Goel 的热指数定理][goel]，在同样输入下相关长度指数 $\nu=1/(3-E_1^{+})<20/23$。这里给出可在二次域中精确复算的一份证明。

### 角向级数

以四点交比 $z,\bar z$ 表示除以两对磁二点后的函数 $f$，$r(z)=z/(1+\sqrt{1-z})^2$，取 $z=1/2$ 附近的分支。径向展开为

$$
 f(z,\bar z)=1+\sum_{E,j} q_{E,j}\,
       |r|^E P_j(\cos\arg r),\qquad q_{E,j}\ge0 .
 \tag{24}
$$

这里 $E>0$，$j$ 为非负偶整数。具体取单位平面中相差角 $\arg r$ 的两根轴，在第一轴上取半径 $\sqrt{|r|}$ 的一对对径点，在另一轴上取半径 $1/\sqrt{|r|}$ 的对径点。按 (17) 的次序得到交比 $z=4r/(1+r)^2$ 或其共轭。按每个能级作球面投影，得到无向轴上的旋转不变正定核，故各 Legendre 系数非负。取轴重合得 (17) 中的 $q_E=\sum_j q_{E,j}$。

若 $j\ge2$，则出现的 $E$ 必有 $E\ge j+1$。对自旋 $j\ge1$ 的初级态，用对称无迹张量 $u_{iI}$ 记旋转分量，$I$ 是余下 $j-1$ 个指标。把 (18) 后的计算用于 $j$ 个指标，$\sum_k J_{ik}u_{kI}=(j+1)u_{iI}$，第一指标给二，其余各给一。于是

$$
 \Big\|\sum_iP_i u_{iI}\Big\|^2
   =2(E-j-1)\sum_i\|u_{iI}\|^2.
$$

对非初级态，在每个有限维能级上，所有 $K_i$ 公共核的正交补由低一能级的 $P_i$ 像张成。平移提高能量一，至多提高自旋一。非真空偶标量能量至少 $2d>1$，真空的平移为零。归纳即得所述界。该证明还给出 $j\le E$，故在中点逐项求任意固定阶导数都可由严格较大半径上的正级数控制。

### 一份交叉泛函

用实二维坐标 $t,\bar t$，令 $z=(1+\tanh t)/2$。交叉对称使

$$
 e^{-d(t+\bar t)} f(z,\bar z)
$$

在 $(t,\bar t)$ 同时变号下不变。因此所有奇总阶 Taylor 系数为零。两个复共轭变量的系数可先以实部、虚部的导数定义。令 $q=\sqrt2$，$a=3-2q$，并记

$$
 h(t)=\sqrt{1-\tanh t},\qquad
 p_m(x)=[t^m]\exp\!\left(x\int_0^t h(y)\,dy-dt\right).
$$

因为 $(\log r(z(t)))'=q\,h(t)$，将 (24) 每项除以 $a^E$ 后，$t^m\bar t^{n-m}$ 系数为

$$
 \mathbb E_k \left[p_m((E+k)/q)\,p_{n-m}((E-k)/q)\right] .
$$

这里 $k$ 是整数角频率，以 $P_j(\cosh u)=\mathbb E_k e^{ku}$ 定义权重。事实上 Legendre 生成函数的两因子 $(1-ze^u)^{-1/2}$ 与 $(1-ze^{-u})^{-1/2}$ 的展开给出对称概率。令 $Z=j(j+1)$，由 Legendre 方程或展开，

$$
 \mathbb E k^2=Z/2,\quad
 \mathbb E k^4=(3Z^2-2Z)/8,\quad
 \mathbb E k^6=(5Z^3-10Z^2+8Z)/16 .
$$

按 $n=1,3,5,7$，同一 $n$ 下按 $m=0,\dots,\lfloor n/2\rfloor$ 的次序，对上述系数依次乘

$$
 (-148868,-325335,1000000,112642,-180284,
        -426271,-201056,783230,519021,623716)
$$

并求和，所得多项式记为 $P(E,j,d)$。因此

$$
  P(0,0,d)+\sum_{E,j} a^E q_{E,j}P(E,j,d)=0 .
 \tag{25}
$$

### 符号

在 $1/2\le d\le23/40$ 有以下三个代数事实，核算在后。

1. $P(0,0,d)>0$。
2. $P(E,j,d)\ge0$，只要 $j=0$ 且 $E\ge3$，或 $j\ge2$ 为偶整数且 $E\ge j+1$。
3. 对 $37/20\le E\le3$，
    $$
      P(E,0,d)+a^2
      \left[\frac{E}{6(E-1/2)}P(E+2,0,d)
            +\frac{4E}{3(E+1)}P(E+2,2,d)\right]\ge0 .
      \tag{26}
    $$

若 (23) 不成立，则 (25) 里只有 $37/20\le E<3$ 的标量项可能为负。按照 (19) 之前的后裔计算，每一项都有 (26) 所列的两份后裔，分别为角阶零和二。将它们合在一起不负。其余项均不负，真空项严格正，与 (25) 矛盾。这一步没有把同能级上不可见方向的存在排除掉。

### 有限多项式证书

对一元多项式 $F$ 用

$$
 (1+u)^N F((a+b u)/(1+u)),\qquad u\ge0
$$

来检验区间 $[a,b]$ 上的符号，其中 $N$ 至少为次数。对应的全部系数非负就够。先对 $d$ 作变换。对 (26) 乘 $(E-1/2)(E+1)$ 再处理 $E$。对 $j=0,2,4,6$ 的半线先分段，八以后平移。最后对 $j\ge8$ 直接取 $j=8+u,E=9+u+v$。各区间端点和全部系数检验如下。代码仅作有理运算及 $A+B\sqrt2$ 的平方比较。

~~~python
import sympy as s
from math import comb
E,j,d,k,t,u,v=s.symbols('E j d k t u v')
R=s.Rational
q=s.sqrt(2)
h=s.sqrt(1-s.tanh(t)).series(t,0,7).removeO()
p=[1]
for n in range(7):
    p.append(s.expand(((E+k)/q*sum(h.coeff(t,i)*p[n-i]
                                      for i in range(n+1))-d*p[n])/(n+1)))
alpha=iter([-148868,-325335,1000000,112642,-180284,
            -426271,-201056,783230,519021,623716])
B=s.expand(sum(next(alpha)*p[m]*p[n-m].subs(k,-k)
               for n in (1,3,5,7) for m in range(n//2+1)))
z=j*(j+1)
moments=[1,z/2,(3*z**2-2*z)/8,(5*z**3-10*z**2+8*z)/16]
P=s.expand(sum(B.coeff(k,2*i)*moments[i] for i in range(4)))
def lift(f,x,a,b,N):
    return [s.expand(sum(c*comb(i,m)*comb(N-i,l-m)*a**(i-m)*b**m
        for (i,),c in s.Poly(f,x).terms()
        for m in range(max(0,l+i-N), min(i,l)+1))) for l in range(N+1)]
def pos(x):
    x=s.expand(x)
    a,b=x.coeff(q,0),x.coeff(q,1)
    assert a.is_Rational and b.is_Rational and s.expand(x-a-q*b)==0
    return (a>=0 and b>=0) or (a>0 and a*a>2*b*b) or (b>0 and 2*b*b>a*a)
S=R(37,20)
for f in lift(P,d,R(1,2),R(23,40),7):
    assert pos(f.subs({E:0,j:0})-1)
    g=(E-R(1,2))*(E+1)*f.subs(j,0)+(3-2*q)**2*E*(
        (E+1)*f.subs({E:E+2,j:0})/6+4*(E-R(1,2))*f.subs({E:E+2,j:2})/3)
    assert all(map(pos,lift(g,E,S,3,9)))
    for J,parts in [(0,[192,352,392,412,417,422,432,512]),
                    (2,[192,352,392,402,412,432,512]),
                    (4,[320,368,380,392,416,512]),(6,[448,512])]:
        g=f.subs(j,J)
        for x,y in zip(parts,parts[1:]):
            assert all(map(pos,lift(g,E,R(x,64),R(y,64),7)))
        assert all(map(pos,s.Poly(g.subs(E,u+8),u).all_coeffs()))
    assert all(map(pos,s.Poly(f.subs({E:9+u+v,j:8+u}),u,v).coeffs()))
~~~

## 十一阶交叉对称与低标量总权

再用 [Hogervorst、Rychkov，第 3 节][hr] 的径向 Casimir 递推，可以把上界压到 $9/5$，并给出临界可见权的下界。保留 (24) 的 $a=3-2\sqrt2$。对所有 $\frac12<d\le\frac35$，

$$
 \boxed{\quad
       \sum_{E_v<9/5}(4a)^{E_v}|c_v|^2
                  \ge \frac{1+170(3/5-d)}{53} .
 \quad}
 \tag{27}
$$

在整个 $1/2<d<3/4$ 上合用 $E_1^{+}\le 3-2d$，得到

$$
             E_1^{+}<9/5,\qquad \nu<5/6 .
 \tag{28}
$$

(27) 只用临界输入。(28) 的第二项和第一项在 $d>3/5$ 的部分仍采用上述温度输入。以下证明保留所有正谱尾部，无须以数值近似的共形块替代实际共形块。

### 按初级态分组

将 (24) 按初级态的正交平移族分组。低能级逐次分解为特殊共形生成元的共同核及平移像即可，异初级态的平移族由二点式及其导数正交。两枚相同磁点的三点只选中心反演偶的偶自旋，某个初级态的三点为零时，其全部平移导数也为零。对能量 $E$、自旋 $j$ 的可见初级态，用 $w>0$ 表示该族在 (24) 的首项权重。若 $j=0$，两对跖磁点的距离为 $2\sqrt{|r|}$，由三点规范有 $w=4^E|c_v|^2$。

记第 $n$ 层自旋 $k$ 的权重为 $w B_{n,k}$，$B_{0,k}=\mathbf1_{k=j}$，只须考虑偶数 $n,k$ 及 $\max(0,j-n)\le k\le j+n$。各权重均非负。为说明本次只用的几级递推，令 $Z_i=i(i+1)$。将乘以 $2z^2-1$ 和微分 $2z(1-z^2)\partial_z$ 在 Legendre 基中的矩阵分别记作 $A,B$，输入为行。令

$$
 Y(x)=xA-B,\qquad
 \begin{aligned}
 G_2(x)&=4Y(x)+2xI,\\
 G_4(x)&=8Y(x)A-2xI,\\
 G_6(x)&=2G_4(x)A-4Y(x)-4xA+2xI.
 \end{aligned}
$$

对 $n=2,4,6$ 有

$$
 B_{n,k}=
 \frac{\displaystyle\sum_{m=0,2,\ldots,n-2}
      \sum_i B_{m,i} G_{n-m}(E+m)_{ik}}
      {n(2E+n-3)+Z_k-Z_j} .
 \tag{29}
$$

这是 [径向递推][hr] (3.6)–(3.13) 在三维、外部四点标量相同的取值。具体地，共形二次 Casimir 在初级族上为 $E(E-3)+Z_j$，在径向单项 $|r|^x P_i(z)$ 上保留次数的部分为 $x(x-3)+Z_i$。升次部分取负号后按 $s=|r|^2$ 的矩阵为

$$
             4s\left[(Y(x)-xs I)(I-2s A+s^2 I)^{-1}
                            +\frac{x I}{2(1-s)}\right].
$$

前三项恰为上面的 $G_2,G_4,G_6$。所以只需对幂级数比较系数。递推的分母对这里所有族均严格为正。$j\ge n$ 时用 $Z_k\ge Z_{j-n}$ 得下界 $2n(E-j+n-2)>0$。$0<j<n$ 时用 $Z_k\ge0$、$E\ge j+1$ 得正。$j=0$ 时由 $E\ge2d>1$ 也得正。这一点包括 $E=j+1$ 的守恒态，未用长表示逼近短表示的连续性。

### 符号与求和

按 (25) 的规则取总阶 $n=1,3,\ldots,11$，每一阶依次取 $m=0,\ldots,\lfloor n/2\rfloor$，用下述代码中的整数列取线性组合。新多项式仍记为 $P(E,j,d)$。令

$$
    F_k(E,j)=\sum_{n=0,2,\ldots,k}\sum_i a^n B_{n,i}P(E+n,i,d).
$$

对整个闭区间 $1/2\le d\le3/5$，下列代数断言成立。

1. $P(0,0,d)>0$。
2. 对任意偶数 $j\ge0$，$E\ge\max(39/5,j+1)$ 时 $P(E,j,d)\ge0$。
3. 对 $j=0,2,4,6$，$\max(9/5,j+1)\le E\le39/5$ 时 $F_4(E,j)\ge0$。
4. 当 $1\le E\le9/5$ 时有
   $$
      (1+170(3/5-d)) F_6(E,0)+53 P(0,0,d)\ge0 .
   $$

第 2 项涵盖所有首能量至少 $39/5$ 的族。首能量介于 $9/5$ 与 $39/5$ 的族用第 3 项后，未分组的部分能量至少为 $9/5+6=39/5$。更低的族只能是标量，对它们用第 4 项，余部能量至少为 $1+8>39/5$。将所有族加到 (25) 的新版本，除以正真空项即得 (27)。

### 可复算证书

下文的首个多项式变量 $E,k$ 暂时代替 $E/\sqrt2,k/\sqrt2$，形成乘积后再补回分母。$M_i=\mathbb E_k k^{2i}$ 由 $\sinh(u)M''+\cosh(u)M'=Z\sinh(u)M$ 对 $M(u)=P_j(\cosh u)$ 递推。$E$ 的奇次项统一留一个 $\sqrt2$，故所有运算都可用成对有理数进行。函数 $\mathrm{at}$ 取 $d=(5+6u)/(10+10u)$、乘 $10^{11}(1+u)^{11}$ 后的第 $l$ 项。最后一个断言再乘 $(1+u)$ 清分母，对 $F_6$ 的乘子变成 $18+u$。函数 $\mathrm{large}$ 代入 $j=12+x,E=13+x+y$ 检查全部系数。函数 $\mathrm{test}$ 的端点以 $1/320$ 计，有限区间用前述正半轴变换并在需要时二分，无穷区间用平移。$\mathrm{terms}$ 乘入 (29) 的正分母乘积。

~~~python
import sympy as s
from math import comb as C, lcm
from collections import defaultdict
E,k,Z,d,t=s.symbols('E k Z d t')
R=s.Rational
alpha=iter([-2631321094,5935770668,11725791802,-1677807356,-61873292814,
    42716600112,-30403045945,105000000000,68037867104,-70490454143,
    40054499291,-105000000000,-3689443708,-78053888110,105000000000,
    -68981037628,105000000000,103135706921,56080742264,-471244019,-27328541690])
h=s.sqrt(1-s.tanh(t)).series(t,0,11).removeO()
p=[s.Poly(1,E,k,d)]
for n in range(11):
    p.append(((E+k)*sum(h.coeff(t,i)*p[n-i] for i in range(n+1))
              -d*p[n]).mul_ground(R(1,n+1)))
B=sum(next(alpha)*p[m]*s.Poly(p[n-m].as_expr().subs(k,-k),E,k,d)
      for n in range(1,12,2) for m in range(n//2+1))
M=[s.Integer(1)]
for i in range(1,6):
    M.append(s.expand(sum((Z*C(2*i-1,2*r)-(C(2*i,2*r-1) if r else 0))*M[r]
                          for r in range(i))/(2*i)))
P=s.Poly(sum(c*E**i*d**a*M[l//2]/2**((i+l+1)//2)
             for (i,l,a),c in B.terms() if l%2==0),E,Z,d)
P=P.clear_denoms(convert=True)[1]
def lift(i,n,l,a,b):
    return sum(C(i,u)*C(n-i,l-u)*a**(i-u)*b**u
               for u in range(max(0,i+l-n),min(i,l)+1))
def at(l):
    f=defaultdict(int)
    for (i,z,v),c in P.terms():
        f[i,z]+=int(c)*10**(11-v)*lift(v,11,l,5,6)
    return f
def pos(a,b):
    return a>=0 and b>=0 or a>0 and a*a>2*b*b or b>0 and 2*b*b>a*a
def large(f):
    z=defaultdict(int)
    for (i,m),x in f.items():
        for h in range(i+1):
            for p in range(m+1):
                for q in range(i-h+m+1):
                    z[h,p+q,i%2]+=x*C(i,h)*C(m,p)*12**(m-p)*C(i-h+m,q)*13**(i-h+m-q)
    for h in range(12):
        for p in range(12-h):
            assert pos(z[h,p,0],z[h,p,1]),(h,p)
def J(i):
    return i*(i+1)
def G(i,j,x,n=2):
    a=lambda i,j: ({i-2:2*i*(i-1)/R((2*i+1)*(2*i-1)),
                    i:1/R((2*i+3)*(2*i-1)),
                    i+2:2*(i+2)*(i+1)/R((2*i+3)*(2*i+1))}).get(j,0)
    b=lambda i,j:a(i,j)*{i-2:i+1,i:2*J(i),i+2:-i}.get(j,0)
    y=x*a(i,j)-b(i,j)
    if n==2:
        return 4*y+2*x*int(i==j)
    if n==6:
        return (2*sum(G(i,u,x,4)*a(u,j) for u in range(max(0,i-4),i+5,2))
                -4*y-4*x*a(i,j)+2*x*int(i==j))
    return 8*sum((x*a(i,u)-b(i,u))*a(u,j) for u in range(max(0,i-2),i+3,2))-2*x*int(i==j)
def terms(j,extra=False):
    K={n:range(max(0,j-n),j+n+1,2) for n in ((2,4,6) if extra else (2,4))}
    D=lambda n,i:n*(2*E+n-3)+J(i)-J(j)
    W=s.prod(D(n,i) for n in K for i in K[n])
    A={i:G(j,i,E)/D(2,i) for i in K[2]}
    B={i:(G(j,i,E,4)+sum(A[u]*G(u,i,E+2) for u in K[2]))/D(4,i)
       for i in K[4]}
    T=[(0,(1,0),{j:1}),(2,(17,-12),A),(4,(577,-408),B)]
    if extra:
        H={i:(G(j,i,E,6)+sum(A[u]*G(u,i,E+2,4) for u in K[2])+
              sum(B[u]*G(u,i,E+4) for u in K[4]))/D(6,i) for i in K[6]}
        T.append((6,(19601,-13860),H))
    return [(n,i,w,s.Poly(s.cancel(W*v),E)) for n,w,V in T for i,v in V.items()]
def combine(f,terms,shift=0,shift_q=0):
    a=terms[0][-1]*shift
    b=terms[0][-1]*shift_q
    for n,j,(u,v),w in terms:
        x,y=[s.Poly(sum(c*J(j)**m*(E+n)**i for (i,m),c in f.items() if i%2==r),E)
             for r in (0,1)]
        a+=(x*u+y*(2*v))*w
        b+=(x*v+y*u)*w
    L=lcm(a.clear_denoms()[0],b.clear_denoms()[0])
    return [(int(a.nth(i)*L),int(b.nth(i)*L)) for i in range(max(a.degree(),b.degree())+1)]
def test(p,A,B=None,depth=14,scale=320):
    m=len(p)-1
    for l in range(m+1):
        a=b=0
        for i,(x,y) in enumerate(p):
            k=(C(i,l)*scale**l*A**(i-l) if i>=l else 0) if B is None else lift(i,m,l,A,B)
            a+=x*k*scale**(m-i)
            b+=y*k*scale**(m-i)
        if not pos(a,b):
            assert depth and B is not None and B-A>1,(A,None if B is None else B,l)
            y=(A+B)//2
            test(p,A,y,depth-1,scale)
            test(p,y,B,depth-1,scale)
            return
T={j:terms(j) for j in (0,2,4,6)}
for l in range(12):
    f=at(l)
    assert f[0,0]>0
    large(f)
    for j in range(0,12,2):
        g=combine(f,[(0,j,(1,0),s.Poly(1,E))])
        test(g,max(2496,320*(j+1)),32*320)
        test(g,32*320)
        if j in T:
            test(combine(f,T[j]),max(576,320*(j+1)),2496)

U=terms(0,True)
for l in range(13):
    f,g=at(l),at(l-1)
    F={k:18*f[k]+g[k] for k in f}
    test(combine(F,U,53*(f[0,0]+g[0,0])),320,576)
~~~

[hr]: https://arxiv.org/pdf/1303.1111#page=13

## 应力二点系数的严格下界

在 (2) 的规范下，对整个 $1/2<d<3/4$，

$$
              \boxed{\quad C_T>\frac9{10}\frac{3}{32\pi^2}.\quad}
 \tag{30}
$$

这里 $3/(32\pi^2)$ 为三维一枚自由实标量的值。这一估计只用磁四点、$E\ge2d$、自旋幺正界、[径向递推][hr]和单位平移通量。约束应力系数的交叉方法见 [El-Showk 等，第 5.5 节](https://arxiv.org/pdf/1203.6064#page=21)。下面是对完整维数区间的有限代数证明，不设其余相关标量或自旋二的间隙。

在 (24) 里，物理应力族对 $q_{3,2}$ 的贡献是
$$
      w_T=4^3\,\frac{c_T^2}{C_T}\frac23
                         =\frac{6d^2}{\pi^2 C_T} .
$$
事实上把一个对径磁点对沿轴 $n$ 投影到单位应力方向，张量部分为 $nn^\top-I/3$。两个这种张量的收缩为 $\frac23P_2(n\cdot m)$，对径距离给出 $4^3$。可见 $w_T=64d^2(3/(32\pi^2))/C_T$。也可由自由场的 Wick 四点检查该单位。$d=1/2$ 时自由场的 (24) 是
$1+4|r|(|1+r|^{-2}+|1-r|^{-2})$，故 $q_{1,0}=8$、$q_{3,2}=64/3$。去掉能量一的标量族的二级自旋二后裔 $8\cdot(2/3)$，余权正好为 $16$。

下列代码按 $d$ 的区间给出五份十一阶泛函。每一行的前两个整数 $u,v$ 表区间 $[u/100,v/100]$。对本行的多项式 $P$ 和四级分组 $F_4$，有三项符号。

1. $P(E,j,d)\ge0$，当 $j\ge0$ 为偶数且 $E\ge\max(7,j+1)$。
2. $F_4(E,j)\ge0$，当 $j=0,2,4$ 且 $\max(2u/100,j+1)\le E\le7$。
3. $9 P(0,0,d)+640d^2a^3 F_4(3,2)>0$。

每份首能量小于七的非真空族，从第六级起能量至少七，故 (25) 的正权求和除真空外均非负。只留下应力族到第四级，得到
$$
                 P(0,0,d)+w_T a^3 F_4(3,2)\le0 .
$$
若 (30) 失败，则 $w_T\ge640d^2/9$，与第三项符号矛盾。

### 核算

接在 (29) 后的核算代码运行，复用其 $p,M$、谱递推与系数检验。此处区间端点单位改成 $1/1000$。第三项先除以 $a^3$，因 $a^{-3}=99+70\sqrt2$，故对真空项用这两个整数，按 $d$ 清分母的总次数改为十三。

~~~python
def verify(u,v,row):
    alpha=iter(row)
    B=sum(next(alpha)*p[m]*s.Poly(p[n-m].as_expr().subs(k,-k),E,k,d)
          for n in range(1,12,2) for m in range(n//2+1))
    P=s.Poly(sum(c*E**i*d**a*M[l//2]/2**((i+l+1)//2)
                 for (i,l,a),c in B.terms() if l%2==0),E,Z,d)
    P=P.clear_denoms(convert=True)[1]
    def at(l,n=11,r=0):
        f=defaultdict(int)
        for (i,z,j),c in P.terms():
            f[i,z]+=int(c)*100**(n-j-r)*lift(j+r,n,l,u,v)
        return f
    for l in range(12):
        f=at(l)
        large(f)
        for j in range(0,12,2):
            g=combine(f,[(0,j,(1,0),s.Poly(1,E))])
            test(g,max(7,j+1)*1000,32000,scale=1000)
            test(g,32000,scale=1000)
            if j<=4:
                test(combine(f,T[j]),(20*u if j==0 else (j+1)*1000),7000,scale=1000)
    for l in range(14):
        f={k:640*c for k,c in at(l,13,2).items()}
        c=9*at(l,13)[0,0]
        g=combine(f,T[2],99*c,70*c)
        a,b=[sum(p[i]*3**m for m,p in enumerate(g)) for i in (0,1)]
        assert pos(a-1,b)

Rows=[
    (50,55,[
        1418758935,2887281191,1758607438,-5872197396,2787607210,
        -3704430658,10000000000,-5938672336,5753401894,962877268,
        -10000000000,7781702358,-1229318965,-4937039894,1742645544,
        10000000000,6276365404,-8960838801,9345342808,1341414337,
        1214923792]),
    (55,58,[
        1121740005,3418120317,-916088392,-5851121127,-666536902,
        2195688362,3883463955,8686558395,4510718791,-4136978983,
        503261303,-9373840295,3736991157,-10000000000,8395171120,
        4987843688,10000000000,10000000000,1746572249,9864616754,
        -3839718957]),
    (58,62,[
        965231985,3577972832,-1614623483,-4369353387,-3474045279,
        4981841267,2305505058,10000000000,5283346275,-7130348321,
        1730896395,-10000000000,2139528496,-9258701964,10000000000,
        3479709675,10000000000,10000000000,2599564273,6496115241,
        -5473800300]),
    (62,67,[
        1509135684,5588498403,-2900984987,-4580240749,-6426109041,
        7633651671,2825163403,10000000000,9604292044,-10000000000,
        2254882643,-10000000000,915955163,-9584978056,10000000000,
        6236367685,10000000000,10000000000,4079423749,4607270976,
        -4248464900]),
    (67,75,[
        1633397492,6107542197,-3380381987,-3958066635,-7633466472,
        8615919174,2757429899,10000000000,7259310775,-10000000000,
        1818521374,-10000000000,510626161,-6946456198,10000000000,
        6659632342,10000000000,5441619563,3351664260,-1914182525,
        -497934915]),
]
for u,v,row in Rows:
    verify(u,v,row)
~~~
