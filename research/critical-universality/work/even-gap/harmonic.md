# 用零次球谐消去低奇标量对一次球谐的贡献

## 改进

沿用[一次球谐下界](dipole.md)的空间、短带常数 $\kappa$ 和全部输入。对任意 $1/2<\Delta<3/4$，有

$$
 \boxed{\quad E_2-e\ge c\,
    \frac{\kappa^{\,2+2(1+2\Delta-e)/(1-\Delta)}}
              {(1+\log(1/\kappa))^{1+4\Delta/3}} .\quad}            \tag{1}
$$

即该稿 (1) 的 $g$ 可一律改为 $1-\Delta$。常数依赖仍如前稿，只把重叠矩上界用于下文有限个固定窗。特别是 $e-2\Delta$ 很小时，$\kappa$ 所付的幂次仍有统一上界十。这里不排除 $E_2\le3$。

对任一低奇标量初级 $U\ne\sigma$，一次角矩读到 $U\wedge P_1\sigma$ 和 $P_1U\wedge\sigma$，零次角矩读到 $U\wedge\sigma$。共同的三点系数允许用零次角矩同时消去前两项的主部。当 $U=\sigma$ 时零次角矩的对应态本身为零，恰好保留要测的磁梯度。

## 角时间窗

仍记 $p=2\Delta,\ s=p+1,\ q=s-e$，置 $\gamma=1-\Delta$。沿用前稿 $Y,Z$ 的定义，以 $Y_{j,w},Z_{j,w}$ 表示把角时间权 $\varphi(t)n_1$ 换成 $w(t)n_1^j$，$j=0,1$。使用以下时间权及 $\psi'$、$\varphi$，

$$
 \chi=-\varphi'+(e-\Delta-1)\varphi,\qquad
 \psi(t)=\exp(t-3)\varphi(t),\qquad \chi_0(t)=\exp(t-3)\chi(t).
$$

记 $A_j(w,v;X,X')=\langle Z_{j,w}X,T_T Z_{j,v}X'\rangle$，$T\ge0$ 是两段窗之间的空带长度。定义

$$
 \begin{split}
 \mathcal B_T(X,X')={}&A_1(\chi,\varphi;X,X')\\
 &-\exp(-T)\left[
       \frac p9 A_0(\chi_0,\psi;X,X')
         +\frac1{18}A_0(\psi',\psi';X,X')\right].
 \end{split}                                                       \tag{2}
$$

以下证明对 $\mathcal X$ 中范数至多一的 $X,X'$ 有

$$
 \left|\exp(sT)\mathcal B_T(X,X')-\Delta L(X)L(X')\right|
 \le C\big(N(X)+N(X')+\exp(-\gamma T)\big).                        \tag{3}
$$

由于一次角矩的输出能量至少 $s$，零次角矩的输出两份都为奇、能量至少 $p$，(2) 乘 $\exp(sT)$ 的算子范数一致有界。两端投影到 $D<2$ 的误差各至多 $(2-e)^{-1/2}N$ 乘固定常数，右边主项中的 $L$ 也一样。只须证明两端已投影的版本。这时每一端都是 $\mathcal I A$ 的线性组合，$A$ 为单份标量原初能量基向量，能量 $\lambda\in[e,2)$。

## 中间态

零次角矩只须保留能量 $<p+\gamma=1+\Delta$，一次角矩只须保留能量 $<s+\gamma=2+\Delta$。其余全部由算子范数付出 (3) 的指数误差。

在零次角矩的低部，两份各自能量小于一，都是标量原初态。在一次角矩的低部，必有一份非标量，否则绕第三轴转半周不能反号。这份能量小于二，只能是能量 $u<1$ 的奇标量初级 $U$ 的梯度，另一份能量小于一。这里用非标量初级的能量至少二。每个 $\mathcal I A$ 中有一份真空，磁点作用到真空只给磁场及其后裔。因此可有非零系数的中间方向只需以下各项，$U$ 遍历能量 $u<1$ 的奇标量原初标准正交基，排除 $\sigma$。若空间反演奇偶性不匹配，相关系数自动为零。

* 零次为 $U\wedge\sigma$。
* 一次为 $U\wedge(P_1\sigma/\sqrt p)$、$(P_1 U/\sqrt{2u})\wedge\sigma$，以及单独一项 $\phi=\sigma\wedge(P_1\sigma/\sqrt p)$。其它坐标分量由角积分为零。

设 $d_U=u+\Delta$，$c_{AU}=C_{A\sigma U}$，并写

$$
 F_w(\lambda,d)=\int w(t)\exp[-t\lambda-(3-t)d]\,dt .
$$

按前稿 (3) 所用的单位球三点展开，以上零次和前两个一次方向在 $Z_{j,w}\mathcal I A$ 中的系数依次为

$$
 \begin{array}{ll}
 c_{AU} F_w(\lambda,d_U), & j=0,\\[2pt]
 \dfrac{\sqrt p}{3} c_{AU} F_w(\lambda,d_U+1),&
 j=1,\\[4pt]
 \dfrac{d_U-\lambda}{3\sqrt{2u}}c_{AU}F_w(\lambda,d_U+1),&
 j=1 .
 \end{array}                                                       \tag{4}
$$

具体地，$\langle U,\sigma(n)A\rangle=c_{AU}$。将无穷远处的 $U$ 移到 $y$ 后，乘 $|y|^{2u}$，三点式给因子 $(1-2n\cdot y/|y|^2+|y|^{-2})^{-(d_U-\lambda)/2}$，故 $P_i U$ 的系数为 $(d_U-\lambda)n_i c_{AU}$。真空腿用 $p n_i$，再除梯度范数并取角积分。对 $U\ne\sigma$，真空腿在 $U$ 及其梯度上的系数为零，所以 (4) 中不再有交换项。

## 同时消元

置 $F=F_\varphi(\lambda,d_U+1)$。分部积分给出

$$
 \begin{split}
 F_\psi(\lambda,d_U)&=F,\qquad
 F_{\psi'}(\lambda,d_U)=-(d_U-\lambda)F,\\
 F_{\chi_0}(\lambda,d_U)&=F_\chi(\lambda,d_U+1)
                 =(u+e-\lambda)F .
 \end{split}                                                       \tag{5}
$$

于是 (2) 对 $U\wedge(P_1\sigma/\sqrt p)$ 的贡献精确相消，因零次额外乘的 $\exp(-T)$ 补上一级能量。对 $(P_1 U/\sqrt{2u})\wedge\sigma$ 的贡献只有第一端多出的 $(e-\lambda)/u$ 倍余项。具体地，记 $S_U(X)=\langle U\wedge\sigma,Z_{0,\psi'}X\rangle$。合计余项乘 $\exp(sT)$ 后正是

$$
 \sum_{U\ne\sigma,\ u<1}
     \frac{\exp[-(u-\Delta)T]}{18u}
      S_U((e-D)X) S_U(X').
$$

由正交性、$u\ge\Delta$ 和低部的 $\|(e-D)X\|\le\sqrt{2-e}N(X)$，绝对值至多 $C N(X)$，与这些能量之间的间距及重数无关。

最后，$\sigma\wedge\sigma=0$，所以 $\phi$ 的主项没有被减去。由 (5) 在 $u=\Delta$ 的公式以及前稿 (3)，$\langle\phi,Z_{1,\chi}X\rangle=\Delta L(X)+L((e-D)X)$，纯磁贡献和 $\Delta L(X)L(X')$ 之差也是 $O(N(X))$。这就证明 (3)。

## 回到正负部分

设 $\delta=E_2-e$。如 $\gamma\le e-p$，前稿结论已足。以下设 $e-p<\gamma$，于是 $q=1-(e-p)>\Delta>\gamma$。只需考虑 $\delta<c_0\kappa^4$，其余情形直接给 (1)，因为 $2+2q/\gamma>4$。取 $c_0$ 足够小，特别保证 $E_2<2$。

沿用前稿 (5)–(7)，对任意 $T$ 取 $d=T+6$ 得 $X=a_t,\ X'=b_{t+d}$，满足

$$
 L(X),L(X')\ge c_1\kappa,\qquad N(X)+N(X')\le\sqrt{12\delta},
 \qquad \langle X,T_d X'\rangle\le 6d\delta\exp(-ed).
$$

在 (3) 取 $T=\gamma^{-1}\log(C_2/\kappa^2)$，$C_2$ 充分大，$c_0$ 充分小，便有 $\exp(sT)\mathcal B_T(X,X')\ge\Delta c_1^2\kappa^2/2$。

对 (2) 中各个实变量 $Y_{j,w}$ 分别截至 $[-M,M]$。截断后零次仍在两份均奇的空间，一次仍在前稿的三个镜面指定空间，所以乘 $\exp(sT)$ 后的双线性型截断误差至多为各算子范数误差的固定倍数之和。由前稿 (9) 的证明，可取 $M\le C_3(1+\log(1/\kappa))^{p/3}$ 令该误差至多 $\Delta c_1^2\kappa^2/4$。每个截断乘积的绝对值不超过 $M^2$，在中间带上只读重叠。故由正负两端的遮罩正性，

$$
 \Delta c_1^2\kappa^2/4\le
 C_4\exp(sT)M^2\langle X,T_d X'\rangle
 \le C_5 M^2(T+6)\delta\exp(qT).
$$

代入 $T,M$ 即得 (1)。消去未知的低奇标量以后，尚有来自非标量奇初级和高标量层的误差。更根本的是，两端先限到 $D<2$ 的误差用的是超额能量平方根，不能由此推出整个 $(e,3]$ 为空。
