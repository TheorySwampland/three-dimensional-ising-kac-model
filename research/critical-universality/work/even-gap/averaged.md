# 固定两核在同一翻簇实验中的逐站平均和整体有序耦合

采用[全尺度共同创新](simultaneous.md)的前提、耦合及[删簇实验](outside.md)的记号。下文只用原格输入，无须分离重构及第二偶能量条件。任一方向均可使用。$D=Q_R$，$D_*=Q_{4R}$，$Z=10Re_1+Q_R$。

## 逐站下盖

用 $\mathcal M_R$ 表标记簇 $C$ 及外部第一副本 $a$ 的有限测度。用 $\nu_{C,a}^\pm$ 表删簇实验式 (1) 的输出概率。则存在与 $R$ 无关的模型常数 $c>0$，使

$$
 \boxed{\quad
      \int(\nu_{C,a}^+Y_y-\nu_{C,a}^-Y_y)\,d\mathcal M_R
                       \ \ge c g_\nu(R)\qquad(y\in D_*) .\quad}    \tag{1}
$$

这与[簇内收益](simultaneous.md#回到固定核的一枚实簇)的差别是，左端**计入了 $y$ 在簇外时的所有反向变化**。在 $D$ 上相加后所得净量与 $V_\nu$ 可比。上界由端点二次密度和单层磁窗二阶矩取得。簇内收益只计算 $y\in C$ 时的变化，其总量则与 $V_\mu$ 可比。若 $V_\mu$ 远大于 $V_\nu$，这两个正量的量纲之差已经说明簇外有显著抵消。

为证，取独立的 $A\sim\mu$，连同实开边均匀数，定义关于 $B$ 的递增读数
$$
             F(B)=\frac1{V_\mu}\sum_{z\in Z}
                        \Pr(E_{zD_*}^+\mid B) ,
$$
即 $z$ 所属正分歧簇碰到 $D_*$ 的条件概率之和。由[端点密度 (5)](one-way.md#真实分歧簇所携带的端点密度)，$\|F\|_2\le C$。用公平簇号及共同翻号有两个精确等式

$$
 \begin{split}
 \int(\nu_{C,a}^+Y_y-\nu_{C,a}^-Y_y)\,d\mathcal M_R
                      &=4E[F(B)Y_y],\\
 E[F(B)B_z]&=\frac1{4V_\mu}\sum_{v\in Z}G_\mu(v,z)
                         \asymp g_\mu(R)\qquad (z\in D_*).
 \end{split}                                                       \tag{2}
$$

第一式对取正、取负的贡献分别乘二再相减。第二式在第一式的簇号计算中改为直接输出 $B$，翻簇使 $B_z$ 增加 $2\mathbf1_{\{z\in C\}}$。由于 $z\in D_*$，若它与 $v$ 同簇就自动计权，而同簇概率为 $G_\mu(v,z)/2$。两式的系数由此确定。

## 保留共同时间的一段

先截断 $F$，要求所有实路留在一个很大的有限盒内。截断读数仍递增且介于零和 $F$ 之间。固定 $R$ 后取盒足够大，第二个等式中的下界对 $D_*$ 全部站仍成立，常数至多损失一半。以下暂用 $F$ 表该截断。取包含它的有限报告表，最终依[全尺度构造](simultaneous.md#交叉二点不损失磁幂)的次序先取平移平均和弱极限，再撤去截断。所有用于下盖的常数均与两个盒大小无关。

写 $g=g_\mu(R)$，$h=g_\nu(R)$。对 $y\in D_*$ 取 $J\subset D_*$ 含至少 $c'R^3$ 个站，均距 $y$ 在 $[R,10R]$，例如取去掉 $Q_R(y)$ 后的余部。在公共时间 $u$ 记
$$
 a_z=\operatorname{Cov}_{\mu,H_\mu(u)}(F,B_z),\qquad
 e_z=C_\nu(u;y,z),\qquad e_z^0=G_\nu(y,z).
$$
两者非负。对任意固定的足够小 $\eta>0$，可选取一段 $I_k$ 使 $2^k\asymp_\eta R$，在其上
$$
 E m_{\mu,z}^2\le\eta^2 g^2,\qquad E m_{\nu,z}^2\le\eta^2 h^2 .
 \tag{3}
$$
确实在[预测上盖 (8)](simultaneous.md#交叉二点不损失磁幂)中先取预测半径 $A R$，使首项足够小，再取 $2^k$ 在 $B R$ 至 $2B R$ 之间，$B\gg A$ 足够大。由 $3-2\gamma>0$，两时钟在该段的精度相对于半径 $A R$ 的精度单位均可任意小。这里仅在已定时钟上选段，未改变耦合。

由全协方差公式、$\|F\|_2\le C$、(2)–(3)，取小 $\eta$ 后 $E a_z\ge c g$ 于 $J$，且 $E(e_z^0-e_z)\le\eta^2h^2$。现在须控制 $a_z$ 与后一误差的相关性。置 $b_z=e_z^0-e_z$，则 $0\le b_z\le C h^2$。在共同历史给定后，$b$ 是确定非负权。后验 Cauchy 不等式及任意实场二点上盖给

$$
 \begin{aligned}
 E\sum_{z\in J} a_z b_z
  &\le \|F\|_2\left(E\sum_{z,z'\in J}
                  b_z G_\mu(z,z') b_{z'}\right)^{1/2}\\
  &\le C\eta R^3 g h^2 .
 \end{aligned}                                                      \tag{4}
$$

这里用第一层报告下 $F$ 的后验方差均值至多 $\|F\|_2^2$。末步只对一个 $b$ 取确定上盖，另一个用均值，再用二点行和。故
$$
             E\sum_{z\in J}a_z e_z\ge c R^3 g h^2 ,
$$
取 $\eta$ 还可再小。由[共同鞅协变式 (5)](simultaneous.md#单层估计与报告时钟)，其余站及其余时间均给非负贡献。该段的协变时间 $\sqrt{d_{\mu,k}d_{\nu,k}}\asymp_\eta(R^3 g h)^{-1}$，故 $E[F(B)Y_y]\ge c h$。取极限及 (2) 即证 (1)。

## 保留第一副本两端的有序实现

还有一种办法可以完全消除反向变化，但会改变输出和簇之间的配对。以下精确说明会保留什么。

仍取 $\mathcal M_R$。由 $(C,a)$ 分别补入簇上恒负与恒正，得到 $A^-,A^+$，所以 $A^+-A^-=2\mathbf1_C$。记其两个边际为 $\alpha^-,\alpha^+$。把 $(A^-,Y^+)$ 及 $(A^+,Y^-)$ 的两个端点律分别在第一坐标上分解，记条件输出为 $\kappa_+(A^-),\kappa_-(A^+)$。这里可只取 $Q_{4R}$ 上的输出。则

$$
                \kappa_+(a^-)\succeq \nu\succeq\kappa_-(a^+)
                         \quad\mathcal M_R\text{ 几乎处处}.         \tag{5}
$$

事实上，固定完整 $A=a^-$，令
$$
          h_+(a^-,B)=\frac1{V_\mu}\sum_{z\in Z}
                \Pr(E_{zD_*}^+\mid A=a^-,B).
$$
它关于 $B$ 递增。对 $\mu$ 中每个这样的 $a^-$，端点在该第一坐标上的密度为 $2E_B h_+(a^-,B)$，条件输出为将 $(B,Y)$ 的联合律按 $h_+$ 归一化偏置后取第二边际。对任一递增 $\Phi(Y)$ 用两层之间的正关联即可。路径允许无界时先取盒内路径再放大。另一个端点的 $h_-$ 递减，得相反的不等式。零分母处对应边际质量为零。

由此先抽 $(A^-,A^+)$ 和独立的 $Y^0\sim\nu$，再按 (5) 的两枚有序耦合分别给定 $Y^0$ 补出 $\widetilde Y^+,\widetilde Y^-$，得到

$$
       \widetilde Y^+\ge Y^0\ge\widetilde Y^-,\qquad
                         A^+\ge A^- .                              \tag{6}
$$

每个条件有序耦合只需有限概率表，可按固定的基顺序选取最优解。这样两个端点的 $(A,Y)$ 联合律各自严格不变，$A$ 的两端联合律也严格不变。故 (1) 仍成立。不同于[簇外重抽](outside.md#隐藏层的重抽公式)，这里给定**两个** $A$ 以后，$\widetilde Y^+$ 的边际只依赖 $A^-$，$\widetilde Y^-$ 的边际只依赖 $A^+$，通常与原来给定两个 $A$ 后的边际不同。

## 同时改动的精确量

以下另采用[原格分离 (2)](../../output/grid-sum.md#结论)。写
$$
 \begin{array}{ll}
 p_x^-(A^-)=\Pr(x\in C\mid A^-),&
 b_x^-(A^-)=\displaystyle\int Y_x\,d\kappa_+(A^-),\\
 p_x^+(A^+)=\Pr(x\in C\mid A^+),&
 b_x^+(A^+)=-\displaystyle\int Y_x\,d\kappa_-(A^+).
 \end{array}
$$
四个量都非负。第一个条件概率按有限测度分解，归一化为概率后结果相同。定义
$$
       J_R=\sum_{\epsilon\in\{-,+\}}\sum_{x\in D}
                  \int p_x^\epsilon b_x^\epsilon\,d\alpha^\epsilon .
$$
则有

$$
 \begin{split}
  \sum_{x\in D}\int p_x^\pm\,d\alpha^\pm&\asymp V_\mu,\\
  \sum_{\epsilon\in\{-,+\}}\sum_{x\in D}
               \int b_x^\epsilon\,d\alpha^\epsilon&\asymp V_\nu,\\
  X_\mu\not\stackrel{\rm law}= X_\nu
    \quad&\Longrightarrow\quad
           J_R\le C\max(V_\mu,V_\nu) R^{-c}.                       \tag{7}
 \end{split}
$$

第一行由 $\int\mathbf1_{\{x\in C\}}d\mathcal M_R=\sum_{v\in Z}G_\mu(v,x)/(2V_\mu)$，第二行由 (1) 和端点二次密度。对第三行，将每个端点中的 $Y$ 反号，使两个改变量同向。由 (6) 的条件边际，

$$
     J_R=\int E\!\left[\sum_{x\in C\cap D}
             (\widetilde Y_x^+-\widetilde Y_x^-)\mid A^-,A^+\right]
                                               d\mathcal M_R .
$$

每一站两份改变量均为零或二。所以按各层原磁单位计算的共同改变量恰为 $J_R/\max(V_\mu,V_\nu)$。两端相对独立积有一致二次密度界，整体归一的质量因子在应用分离式后乘回而消失。取一站网格，得 (7)。

上两行在指定的固定核上直接成立。它们各自的下盖仍不足以给乘积积分 $J_R$ 同阶的下盖。具体的差别是，[簇内正响应](simultaneous.md#回到固定核的一枚实簇)在给定两个 $A$ 时保留原来的簇内选择，(6) 则把这种选择平均到只给定单端 $A$。证明 $J_R/\max(V_\mu,V_\nu)$ 沿一列慢于任意负幂，或者找到代替 (6) 而在簇中保留更多共同变化的有序耦合，都足以推出两核归一磁场同律。
