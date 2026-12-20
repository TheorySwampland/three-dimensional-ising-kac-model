# 固定的稀疏正远键可保持最近邻临界磁场全律

这里证明一个非平移不变版本。仍是一格一枚二值自旋、固定有限程、零场、正二体键、精确临界点。远键可以在无限多个站出现，系数固定，不随格距趋零，位置可以保持立方群不变。限制是远键的单位盒数量增长指数要小于磁二点衰减指数。该类模型不满足[原题](../../ENTRY.md)的全平移要求。

## 定理

设原模型为最近邻临界 Ising，逆温 $\beta_0$。也可取有相同输入的任一固定平移不变模型。采用[滑动幂与接线](../finite.md#所需的格点输入)、全正壁上盖及逐核磁场全极限。所需具体输入为
$$
 G(x,y)\le C q(1\vee|x-y|),\qquad
 c(r/R)^{2\gamma}\le q(R)/q(r)\le C(r/R)^{2\alpha}
       \quad(1\le r\le R),\qquad \tfrac12<\alpha<\gamma<\tfrac34 ,
$$
$q(r)=G(0,\lfloor r\rfloor e_1)$，$G(x,y)\asymp q(1\vee|x-y|)$，且原模型全正壁磁化在距壁趋无穷时趋零。记 $v_R=R^3\sqrt{q(R)}$。

在原模型 $J$ 上加入一张无限的确定性正二体键表 $W=(W_{xy})$，作用距离不超过固定 $m$。令 $S$ 为有改动的端点集。设
$$
  0\le W_{xy}\le\epsilon,\qquad
   \#(S\cap Q_r(x))\le K r^\delta \quad(x\in\mathbb Z^3,\ r\ge1),
                  \qquad 0\le\delta<2\alpha .                       \tag{1}
$$
取 $\epsilon$ 足够小，只依赖上述数据。则 $J+W$ 的全正磁化临界逆温恰为 $\beta_0$，临界 Gibbs 态唯一。若 $E_0,E_W$ 分别为两者在该温度的零场无限体积自由态，在共同单位中记
$$
              Z_R(f)=v_R^{-1}\sum_x f(x/R)\sigma_x .
$$
对每一固定有限个实 Schwartz 窗都有
$$
 \boxed{\qquad
   \left|E_W\prod_{i=1}^k Z_R(f_i)-E_0\prod_{i=1}^k Z_R(f_i)\right|
                \le C_{k,\mathbf f}\epsilon R^\delta q(R)
                =O_{k,\mathbf f}(\epsilon R^{\delta-2\alpha}) .
 \qquad}                                                          \tag{2}
$$
故按各自同一非负非零 Schwartz 窗 $p$ 的标准差归一后，磁场在 $\mathcal S'$ 中与原模型同极限，所有固定混合磁矩也有 (2) 的比较速度。

例如令 $1<\delta<2\alpha$，取底数 $L$、每位 $M$ 个选择使 $1<2\log M/\log L<\delta$，在一张坐标平面内取两坐标均为有限 $L$ 进整数且各位仅用 $0,\ldots,M-1$ 的站。将其取立方群轨道并，在每个选中站加沿轴的全部二步键，重复键只取一次。所得 $W$ 可让每条新增键有同样的固定小强度。每张平面内，固定高于第 $j$ 位的数字得到直径 $O(L^j)$ 的块，半径 $r\in[L^j,L^{j+1})$ 的盒只碰 $O_L(1)$ 个块，每块 $M^{2j}$ 站，故有 (1)。

## 二点上盖和临界点

记 $Q(x)=q(1\vee|x|)$。由二幂分档，
$$
               A=\sup_x\sum_{y\in S}Q(x-y)<\infty .                 \tag{3}
$$
在任意有限自由盒中将 $\beta_0 W$ 乘以 $u\in[0,1]$。对插值二点 $G_u$ 用 Lebowitz 四点界积分及 GKS 得
$$
 G_u(x,y)\le C Q(x-y)+\beta_0\epsilon\!
 \sum_{\{a,b\}:W_{ab}>0}
        [G_u(x,a)G_u(y,b)+G_u(x,b)G_u(y,a)].
$$
令 $N(u)=\max_{x,y}G_u(x,y)/Q(x-y)$。每一个乘积中至少有一腿长为 $|x-y|$ 的固定比例，除非两点距有界。该腿的 $Q$ 由 $C_m Q(x-y)$ 控制，另一腿用 (3) 求和，度数由 $m$ 控制。有界距离时直接用 $G_u\le1$。因此 $N(u)\le C_0+C_1\epsilon A N(u)^2$。选 $\epsilon$ 小使 $N$ 由连续性不可能首次达到 $2C_0$。此界一致于自由盒、改动子集和 $u$。

令 $\Lambda$ 为有限盒，$m^+_\Lambda(x)$ 为改后全正边界磁化。盒外正壁相当于非负外场，故 GHS 给
$$
 \partial_{K_{ab}}m_x\le C_h(x,a)m_b+C_h(x,b)m_a,\qquad
 C_h(x,a)\le G_{u,\Lambda}(x,a)
$$
对内部键成立，$K$ 表实际耦合，$C_h$ 为截断二点。对穿壁键 $\{a,b\}$ 仅有内部站 $a$ 时导数为 $C_h(x,a)$。沿插值积分，用磁化单调性及上述二点上盖，得
$$
 m^+_\Lambda(x)\le m_{\Lambda,0}^+(x)
             + C\epsilon\sum_{b\in S}Q(x-b)\widetilde m_\Lambda^+(b).
$$
此处 $\widetilde m_\Lambda^+$ 在盒外定义为一，使用了 $Q$ 在有界位移下的比较。固定 $x$ 后由 (3) 支配收敛，送 $\Lambda$ 耗尽得
$\sup_x m^+(x)\le C\epsilon A \sup_x m^+(x)$。
取 $\epsilon$ 足够小，故处处无自发磁化，正负态按单调耦合相同，推出 Gibbs 态唯一。$\beta>\beta_0$ 时由逐边序支配原模型，正态处处有正磁化。这证明了临界点结论。

## 磁矩的统一比较

仍在有限自由盒上。记 $X$ 为含 $k$ 个指标的站表，$k$ 为正偶数。由两流换源，
$$
 0\le\operatorname{Cov}(\sigma_a\sigma_b,\sigma_X)
        \le\sum_{i=1}^k G(a,x_i)
                   E[\sigma_b\sigma_{X\setminus i}].                \tag{4}
$$
所有量均在当前插值模型中计算。确实以总源 $X\triangle\{a,b\}$ 与空源的两流计数，协方差只留下 $a,b$ 不连通的图。此时 $a$ 所在分量中有奇数枚 $X$ 的指标，选其中一枚再换源给右边。重复点按出现次数计，与 $a$ 重合时用长度零的连接即可。再将余下的偶磁矩用 Wick 配对上盖。

取一个共同非负快速衰减上盖 $f$ 支配所有 $|f_i|$。置
$$
    U_R(a)=v_R^{-1}\sum_x f(x/R)Q(a-x).
$$
有
$$
        U_R(a)\le C_f\sqrt{q(R)}(1+|a|/R)^{-2\alpha},\qquad
       v_R^{-1}\sum_x f(x/R)U_R(x)\le C_f .                         \tag{5}
$$
当 $|a|\le2R$，在距 $a$ 小于 $R$ 处用 $2\gamma<3$ 对二幂壳求和，其余用 $Q\lesssim q(R)$。若 $|a|>2R$，距 $a$ 至少 $|a|/2$ 的部分用 $Q\lesssim q(R)(R/|a|)^{2\alpha}$，余下用 $f(x/R)\le C_N(R/|a|)^N$ 和 $\sum_{|z|<|a|/2}Q(z)\le C |a|^3 q(|a|)$。这给第一式，第二式随即得到。

在 (4) 中选择和 $b$ 配对的另一腿，其余全部配对逐对用 (5) 第二式。按所有 $x_i$ 求和并用系数的绝对值上盖，得
$$
      \left|\frac{d}{du}E_u\prod_{i=1}^k Z_R(f_i)\right|
        \le C_{k,f}\epsilon\sum_{\{a,b\}:W_{ab}>0}U_R(a)U_R(b)
        \le C'_{k,f}\epsilon R^\delta q(R).
$$
末步用 (1)、(5) 第一式并对半径不小于 $R$ 的二幂壳求和，因 $\delta<4\alpha$ 级数收敛。积分再耗尽即 (2)，奇数阶由对称性为零。

对 $p$ 的方差，由原模型二点下盖及 GKS 在共同单位中有严格正下界，(5) 给共同上界。因此换回各自 $p$ 单位仍有 (2)。Wick 和 (5) 给每个有限窗表共同次高斯尾，故逐阶矩比较传给有限维分布。二次矩的界只用固定 Schwartz 半范数，给特征泛函在零点的一致连续性，故收敛也在 $\mathcal S'$ 成立。$\square$

## 维数阈值

若采用两点正规变化 $q(R)=R^{-2\Delta+o(1)}$ 及相应 Potter 滑动幂，可将上述 $\delta$ 取为任意固定小于 $2\Delta$ 的值。还可把 (3) 改成带强度权的可和性。具体令 $w_x=\sum_y W_{xy}$，要求 $\sup_a\sum_x Q(a-x)w_x$ 充分小，并且
$$
       q(R)\sum_x w_x(1+|x|/R)^{-4\alpha}=o(1).
$$
前一条件分别替换两次吸收，后一条件替换 (2) 最后的趋零上界，证明不变。例如 $w_x\le C(1+|x|)^{-b}$ 的全格弱非均匀改动在 $b>3-2\alpha$、$C$ 充分小时也成立。这里所有改动都是在送格距趋零之前一次固定的。正密度且固定正强度的改动不满足 (3)，本证明尚不能覆盖全平移的正二步核。
