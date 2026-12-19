# 偶标量在各球谐阶的权重上界

## 结论

固定最近邻端的[归一共形极限][nn]，在本文内部改成二点核 $|x-y|^{-2d}$，$\frac12<d<\frac34$。将非真空、翻号偶、立方不变的球面本征态中能量至多三者取一组实正交归一基 $v$，能量记 $E_v$。它们是[标量初级态][scalar]。令 $c_v$ 由

$$
   \langle v(\infty)X(x)X(y)\rangle=c_v|x-y|^{E_v-2d}
$$

定义。以下得出

$$
 \sum_v E_v\,|c_v|^2
 < 6\,\frac{2^{-2d}}{1-d}\frac{d}{2-d}.
 \tag{1}
$$

再采用单位平移荷应力的球面代表和[二、三点规范][ward]，可得

$$
 \sum_v\frac{E_v(E_v+2)^2}{60(E_v+1)}\,|c_v|^2
 +\frac{3d^2}{160\pi^2 C_T}
 <\frac{2^{-2d}}{1-d}\frac{d(d+1)}{(2-d)(3-d)} .
 \tag{2}
$$

式 (2) 可直接去掉应力项，无须 Ising III 的输入。两式都是下面多参数不等式的弱化。利用不同的球谐阶、径向频率、同一标量的全部平移后裔可以进一步压低上界。结论同样适用于有下述球面结构的其它铁磁 Ising 共形切线。**没有假定所有有限程模型均已取得这样的切线。**

问题中的局部稳定性路线希望上面的基只有一元。旧[热秩一][rank]与[热臂][thermal]等候选输入给最低层单重且能量 $2d<h<2$，同时给出严格但大小未定的后续间隙。式 (1)–(2) 在不用热秩一的情形也成立。它们限制的是配对权重，单凭该上界不排除 $c_v$ 很小或为零的第二层。

## 球面与有号场

记球面均匀概率为 $dn$，$Y$ 为任意实球谐，次数为 $\ell$，归一到 $\int Y^2\,dn=1$。用单位球面的磁迹与磁点在球面的预测定义

$$
 M_Y=\int X(n)Y(n)\,dn,\qquad S=[X(0)],\qquad
 V_Y=SM_Y-\mathbf E[SM_Y].
$$

采用的球面结构见 [Markov 性][sphere]、[紧性与有界化][compact]、[低谱][spectrum]、[初级态二点公式][primary]与[旧径向稿][radial]。只用分离的磁相关、球面内外条件独立和自伴径向传递 $T_t=e^{-tD}$。原点磁点以同心小球上的光滑概率窗逼近，球面投影的内积由另一端球反演后的磁二点给出，故强收敛到能量 $d$ 的单位向量 $S$，以正时间有界化知 $S$ 有界。磁迹用径向趋于单位球面的薄层逼近。二点的角奇性 $|n-n'|^{-2d}$ 可积，故有二次极限，各固定阶的 Wick 上盖也能传递。特别 $V_Y$ 二次可积。记 $\Pi_\lambda$ 为能量 $\lambda$ 的正交投影。由[偶间隙][gap]，$V_Y$ 的能量至少 $2d$。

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

末式也可在 (4) 先置 $r=1$，用 Rodrigues 分部积分和 Beta 积分直接算出。$\ell=0$ 的级数与[旧逆核稿][inverse]一致。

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

这一节另采用应力的径向初级态和分离点规范。用三维对称无迹矩阵 $A$ 表极化，$\langle T_A,T_B\rangle=C_T A:B$，令 $c_T=-3d/(8\pi)$。对应局部 Lean 的规范位于
$QFTModel/\mathrm{Ising3D}/\mathrm{QuantumFieldTheory}/\mathrm{StressEnergyTensor}/\mathrm{Definition}/\mathrm{Normalization.lean}$ 的 HasMagneticThreePoint 和 HasStressTwoPoint。取 $\ell=2$，$A:A=1$，$Y(n)=\sqrt{15/2}\,A:nn^\top$，球面四次积分给 $\|Y\|_2=1$。三点公式给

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

[nn]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Model/UniqueLimit.lean#L29
[scalar]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Conformal/Radial/ScalarLevel.lean#L72
[spectrum]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Conformal/Radial/Spectrum.lean
[compact]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Conformal/Radial/Compact.lean
[gap]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Conformal/Radial/EvenGap.lean
[primary]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Conformal/Radial/PrimaryTwo.lean
[sphere]: https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Conformal/Radial/BallMarkov.lean
[radial]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/radial/space.md
[ward]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-conformal-locality/radial/coefficient.md
[rank]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-tangent-uniqueness/thermal/rank.md
[thermal]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261213-single-source-dynamics/work/thermal.md
[inverse]: https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-c4-08-even-spectrum/selection/inverse.md
[dss]: https://arxiv.org/pdf/2107.09243#page=2
