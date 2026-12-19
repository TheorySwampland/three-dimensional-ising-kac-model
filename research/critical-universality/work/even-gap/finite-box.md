# 任意远边界下有限环带的逐站方差和

## 结论

[loss.md](loss.md#一个无符号抵消的局部判据) 的单层公式用一张无限平面。以下只在**有限格盒**内作有限次条件积分，用厚度为半径固定比例的球环代替单层。边界自旋可随尺度任意指定。所求严格阈值仍是同一个数，且给出边界影响的相对上盖。

取大整数 $n$，$m=\lfloor\log(2+n)\rfloor$，取 [cycle.md](cycle.md#镜射矩阵) 的列向量 $F=(f_I)_{I\subset[1,m]}$，包括真空。取 $L\ge 20$，在 $Q_{\lfloor Ln\rfloor}$ 内取临界最近邻规范，边界可固定任意图样或自由，记为 $\mu_*$。设 $B_t^-$ 为格点欧氏开球 $\{|x|_2<t\}$。令 $\mathcal F_0$ 给出盒中 $B_{2n}^-$ 外的全部自旋，把 $B_{2n}^-\setminus B_n^-$ 中的站以任意次序 $y_1,\ldots,y_b$ 逐一揭示，得 $\mathcal F_i$。设
$$
    X_i=\mu_*(F\mid\mathcal F_i),\qquad M_i=\mu_*(X_i X_i^{\mathsf T}).
$$
记 $p_j$ 为特征值的基本对称多项式，$p_0=1$，
$W_j(M)=\nabla\log(p_{j+1}/p_j)(M)$，按 [loss.md (1)](loss.md#一个无符号抵消的局部判据) 计算。对第 $i$ 站取
$$
   W_{i,j}=\int_0^1 W_j((1-t)M_{i-1}+t M_i)\,dt .
$$
以 $q_i,d_i$ 表 [loss.md (2)](loss.md#一个无符号抵消的局部判据) 中按当前 $\mu_*,F,\mathcal F_{i-1},y_i$ 计算的条件正号概率和正负号下的预测差。置
$$
   \mathcal J_j(n,L)=\sum_{i=1}^b
      \mu_*\left[q_i(1-q_i)\|W_{i,j}^{1/2}d_i\|^2\right].
$$
在 [cycle.md](cycle.md) 的输入下，对每个固定存在的 $E_j$，$n$ 充分大时所有分母正，矩阵权半正定。有
$$
 \boxed{\quad
   |\mathcal J_j(n,L)-2E_j\log 2|
        \le C_j \frac{g_{\lfloor Ln\rfloor}}{g_n}+o_{n\to\infty}(1),
       \qquad g_s^2=G(0,\lfloor s\rfloor e_1).\quad}              \tag{1}
$$
$C_j$ 与余项不依赖外盒尺度、边界图样或揭示次序。特别可固定取自由盒 $Q_{n^2}$，则原题等价于
$$
                   \limsup_n\mathcal J_2(n,n)>6\log 2.            \tag{2}
$$
这里不要求另取无限体积极限。一次判定 (2) 仍涉及整列格盒，未给出以单个有限 $n$ 的结果外推到无限尺度的误差率。

## 证明

由二值条件方差及矩阵函数的微积分，
$$
 \begin{aligned}
      M_i-M_{i-1}&=\mu_*[q_i(1-q_i)d_i d_i^{\mathsf T}]\succeq0,\\
      \mathcal J_j(n,L)&=\log\frac{(p_{j+1}/p_j)(M_b)}
                                       {(p_{j+1}/p_j)(M_0)} .       \tag{3}
 \end{aligned}
$$
一旦 $p_{j+1}(M_0)>0$，沿所有线段分母均正，由 [loss.md (8) 之前的单调性](loss.md#从固定倍率到一层的斜率)；各权半正定由该文 (1) 得到。故只需考察两个端点。对 $t=n,2n$，记 $L_t$ 为在无限格把 $F$ 的各列预测至 $B_t^-$ 外站边界 $\Sigma_t$ 的列映射，令 $M(t)=L_t^*L_t$。与镜射配对不同，球面配对型现在恰为恒等。

先说明
$$
          \frac{p_l(M(2n))}{p_l(M(n))}
                          \longrightarrow 2^{-2h_l},
           \qquad h_l=\sum_{i=0}^{l-1}E_i,\quad E_0=0,             \tag{4}
$$
且分母最终为正。事实上 [cycle.md (8)–(11)](cycle.md#外幂上的迹) 只涉及向格球面的预测，两半径均用同一长度 $m$，仍有
$$
       p_l(M(t))=\|\wedge^l L_t\|_{\rm HS}^2
                    =\|Y_t\|_{\rm HS}^2+o(w_l(t)^2),\qquad
                    \|Y_t\|_{\rm HS}\asymp w_l(t).
$$
这里 $w_l(t)$ 是从固定充分大初始球面到 $t$ 的第 $l$ 外幂传递范数，$Y_t$ 是该文的最低总能量坐标。接一步倍率二，$Y_{2n}=2^{-h_l}Y_n+o_{\rm HS}(w_l(n))$，给出 (4)。格球使用同一外站边界约定即可。

对有限盒中两个端点，预测作为 $\Sigma_t$ 上图样的函数与无限格**逐点相同**，因为所有相邻站条件都已经给定。只须比较积分这些函数的壁边际。由 [bootstrap.md 引理二](../bootstrap.md) 固定或改变远壁的对数密度比界，
$$
  e^{-\epsilon_L} M(n)\preceq M_b\preceq e^{\epsilon_L} M(n),\qquad
  e^{-\epsilon_L} M(2n)\preceq M_0\preceq e^{\epsilon_L} M(2n),
   \qquad \epsilon_L=Cg_{\lfloor Ln\rfloor}/g_n.                  \tag{5}
$$
具体说，固定边界相当于固定盒外第一层，按无限律把这些条件边际混合即可比较。自由边界与固定边界的 Radon–Nikodym 因子只读盒内最外层，故也可按最外层的图样混合。两种情形在 $\Sigma_t$ 上比较非负函数，取任意线性组合的平方即得 (5)。有界倍率处用同引理的固定间距版本及磁二点固定倍比较。无需对最小特征值假设统一下界。

由单调性和齐次性，两对矩阵的 $\log p_l$ 之差各至多 $l\epsilon_L$。于是 (4) 给出分母正性，代入 (3) 得 (1)。当 $L=n$ 时由磁滑动上幂 $\epsilon_L=o(1)$，遂得 (2)。所有相减都已包含在矩阵权的非负表达中，(2) 依然缺少严格下盖。
