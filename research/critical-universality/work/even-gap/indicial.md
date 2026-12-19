# 任意候选能量下首梯度等号的排除范围

沿用 [exclusion.md](exclusion.md) 的输入、$p=2\Delta$ 和各点记号。这里给出覆盖整个低能带的结论，并给出有限磁点配对对方向系数余量的下盖。

**定理。** 设 $A$ 为单位实标量初级，翻号和空间反演均偶，能量 $a>1$。则
$$
  \boxed{\quad
   \beta_A=\frac{11-2a}{4(a+2)}
       \quad\Longrightarrow\quad A\perp\mathcal S_4 .
  \quad}                                                           \tag{1}
$$
因而在 $e\le a\le3$ 的全部候选层上，包括重数，有同一个模型常数 $c_*>0$ 使
$$
         \boxed{\quad
         \beta_A\ \ge\ \frac{11-2a}{4(a+2)}
                         +c_*\|\operatorname{proj}_{\mathcal S_4}A\|^2 .
          \quad}                                                   \tag{2}
$$
$\mathcal S_4$ 是至多四个分离磁点的偶预测所张闭空间。特别，即使 $A$ 与所有磁对都正交，只要有四磁点振幅，仍有严格的方向性增益。本文不给出 $c_*$ 的数值。

## 从球心到半空间

设 (1) 的等号成立。定义 $F,G,W_i,D_i,G_{ij}$ 如 [exclusion.md](exclusion.md#四个法向导数)，以能量 $a$ 的 $A$ 代替能量三的场。用 [weighted.md (1)、(4)](weighted.md#结论) 和同时平移、特殊共形、伸缩，与该稿 (2)–(3) 一样，逐点得到
$$
     [\Delta_x-2(a+2)n_i\cdot\nabla_x+6(a+2)]W_i(0;n)=0,           \tag{3}
$$
即各导数在零点取值。这个识别只用四个球面点仿射独立时的可逆性，其它互异点由解析性得到。

置 $n_i=-e_3$，取 $\xi=(u,h)$、$o=e_3$，令
$$
   \gamma=2/|\xi+e_3|^2,\qquad
   \Psi(\xi)=-e_3+\gamma(\xi)(\xi+e_3),\qquad
   w(\xi)=\gamma(\xi)^a W_i(\Psi(\xi);n).
$$
在 $o$ 处，
$$
 \begin{split}
 \gamma^{-a}\Delta_\xi w
   &=\tfrac14\Delta_xW_i-(a-\tfrac12)n_i\cdot\nabla_x W_i
                        +\tfrac{a(2a-1)}2 W_i,\\
 \gamma^{-a}\partial_h w
   &=\tfrac12 n_i\cdot\nabla_x W_i-a W_i .
 \end{split}
$$
故 $\gamma^{-a}(\Delta_\xi w+(a-3)(\partial_h w-w))$ 正是 (3) 的四分之一。这里 $\partial_h\Psi(o)=n_i/2$，$\Delta\Psi(o)=n_i/2$。将水平平移和正伸缩经 $\Psi$ 共轭，再对变换后的标记应用 (3)。球面法向磁导数的变换律见 [exclusion.md (4)](exclusion.md#一个磁点送到无穷远)，源点的长度权改为 $a$。标记处全部权均与源位置无关，故在整个上半空间得到
$$
              h^2\Delta_\xi w+(a-3)(h\partial_h-1)w=0.
$$
由球反演 $W_i(x)=-|x|^{-2a}W_i(x/|x|^2)$，故 $w$ 关于底面反号，除另外三点的像外解析。于是
$$
      U=w/h,\qquad
      (\Delta_\xi+(a-1)h^{-1}\partial_h)U=0                         \tag{4}
$$
且 $U$ 偶解析延至底面上其余各点。

## 无需整数维数的唯一性

令 $c=C_{A\sigma\sigma}$，$d_{ij}=|n_i-n_j|$，
$$
   f_{ij}(x)=|x-n_i|^{-a}|x-n_j|^{-a},\qquad
   H_{ij}(x)=a\,\frac{1-|x|^2}{|x-n_i|^2}f_{ij}(x).
$$
当 $x=n_j+v$、$j\ne i$ 时，
$$
    W_i(x;n)=-\frac{2ac}{p}G_{ij}\frac{v\cdot n_j}{|v|^a}
                                    +o(|v|^{1-a}) .               \tag{5}
$$
在 $A(x)\sigma(n_j)$ 的展开中到能量 $\Delta+1$ 为止，非标量项只有磁场一次后裔，其相对系数 $a/p$ 由标量三点式的一阶项给出。标量的零阶项在 $D_i$ 后消失，因为球反演固定所有球面点，反转加权法向导数。空间反演奇的标量与两枚反演偶标量的三点式为零。这也说明 $\nabla_{y_j}D_iG|_{y=n}=n_j G_{ij}$。其余层有严格余幂。对余项求一次源点导数时损失至多一幂。具体地，在碰撞中心固定方向和单位尺度，将两枚内点的预测及一阶角导数放在两倍半径球面上，其范数在单位坐标有界。对半径求导带来的能量因子用余下固定倍率的传递吸收。因此 (5) 的误差求一次源导数后为 $o(|v|^{-a})$。

$H_{ij}$ 在 $n_j$ 处的主项为 $-2a d_{ij}^{-a-2}(v\cdot n_j)|v|^{-a}$。又
$$
        \gamma(\xi)^a H_{ij}(\Psi(\xi))/h
                    =c_{ij}\,|\xi-\Psi(n_j)|^{-a}
$$
其中 $c_{ij}>0$。这用 $1-|\Psi(\xi)|^2=2h\gamma(\xi)$ 及反演的距离公式。右边直接满足 (4)。令 $U_0$ 为将下式右边同样变换后除以 $h$ 的函数，
$$
             W_i(x;n)=\frac c p\sum_{j\ne i}
                                  d_{ij}^{a+2}G_{ij}H_{ij}(x).     \tag{6}
$$
则 $V=U-U_0$ 满足 (4)，在各 $z_j=\Psi(n_j)$ 附近有 $V=o(|\xi-z_j|^{-a})$。事实上距离为 $l$ 时，$h\ge l/2$ 可直接用 (5)，$h<l/2$ 则从底面沿竖线积分上述导数余项，沿途距离与 $l$ 可比。同理无穷远有 $V=O(|\xi|^{-a})$。这次在 $n_i$ 处用 $W_i=O(|x-n_i|^{-a-1})$、$\nabla W_i=O(|x-n_i|^{-a-2})$，来自奇最低能量 $\Delta$ 及碰撞点的一次法向导数。变换后 $w=O(|\xi|^{1-a})$，$\nabla w=O(|\xi|^{-a})$。

对任意 $\epsilon>0$，取大半球并挖去各 $z_j$ 处的小半球，使球面部分均有
$$
      \pm V\le\epsilon\left(1+\sum_{j\ne i}|\xi-z_j|^{-a}\right).
$$
此不等式在域内仍成立。两侧之差的方程是 $\operatorname{div}(h^{a-1}\nabla f)=0$。乘正部积分，平底无边界贡献，因为挖孔后在底面光滑，法向导数为 $O(h)$。可先截在 $h>\delta$ 再令 $\delta\downarrow0$，得到正部的带权梯度平方积分为零。球面边界值确定常数。先扩域，再令 $\epsilon\downarrow0$，即证 (6)。这个论证允许 (4) 中的实参数取非整数值。

## 磁四点的冲突与余量

对 (6) 求和，利用
$$
 H_{ij}+H_{ji}=2(a+x\cdot\nabla_x)f_{ij},\qquad
 \sum_i W_i=2(a+x\cdot\nabla_x)F ,
$$
由球心正则性得到
$$
          F(x;n)=\frac c p\sum_{i<j}d_{ij}^{a+2}G_{ij}f_{ij}(x).
                                                                    \tag{7}
$$
若 $c\ne0$，比较 $x\to n_1$ 的次数 $2-a$ 的无迹二阶项。磁场二阶无迹后裔的系数为 $ca(a+2)/(2p(p+2))$，由与一枚远磁点配对并取无迹 Hessian 确定。其它奇态到能量 $\Delta+2$ 为止没有自旋二分量，见 [exclusion.md (9)](exclusion.md#无迹二阶项迫使-c0)。在 (7) 右边取同阶时，$|x-n_j|^{-a}$ 的相应 Taylor 系数为 $a(a+2)/2$ 乘 $d_{1j}^{-a}$ 及 $s_j\otimes s_j$，其中 $s_j=(n_j-n_1)/d_{1j}^2$。不含第一点的项解析，其二阶角谐波为 $O(|x-n_1|^2)$。因此约去全部含 $a$ 的因子后，对任意无迹对称矩阵 $Q$ 恰得
$$
        Q:\nabla_1^2G=(p+2)\sum_{j=2}^4
                             d_{1j}^2G_{1j}\,Q(s_j,s_j).
$$
这就是 [exclusion.md (9)–(10)](exclusion.md#无迹二阶项迫使-c0) 已排除的等式。具体地，用该处 $Q_\tau$ 消掉第 3、4 点的法向项，令这两点碰撞，扣去真空后比较热项，要求 $(p-e)(p-e+2)=(p+2)(p-e)$，与 $e>p>0$ 矛盾。故 $c=0$。于是 (7) 为零。任意仿射独立四点可经相似变换落在单位球面，球反演互换球心与无穷远，再用解析性补齐，得 (1)。

为说明统一性，在每个固定能层上将 $\beta_A$ 乘 $\|A\|^2$ 齐次延拓。由 [anisotropy.md (7)](anisotropy.md#两个正交投影)，减去下界乘 $\|A\|^2$ 后是正半定二次型。其核按 (1) 包含于 $\mathcal S_4^\perp$。在核的正交补上取最小正特征值，若补空间为空则任取正常数。投向 $\mathcal S_4$ 的长度至多是投向这个补空间的长度。最后在截止三的有限多个能层上取最小值，即得 (2)。该论证没有给出 $\beta_A$ 在第二层的相反方向上盖，也没有断言 $\mathcal S_4$ 包含全部低态。
