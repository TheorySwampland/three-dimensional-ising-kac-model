# 薄层预测的四阶矩与径向生成元的链式法则

## 结论

在三维临界零场最近邻 Ising 无限体积自由态下，令 $\mathcal P_j$ 为高度不超过 $j$ 的全部自旋资料，$s\ge100$。$F$ 为支在以 $s e_3$ 为中心、半径 $s/4$ 的球中的实读数。则对整数 $1\le h\le s/100$，
$$
 \boxed{\quad
 \mathbb E\left|\mathbb E(F\mid\mathcal P_h)
                -\mathbb E(F\mid\mathcal P_0)\right|^4
                \le C (h/s)^2\|F\|_2^4 .
 \quad}                                                            \tag{1}
$$
只用原自旋二次范数。将新增资料换成高度 $1,\ldots,h$ 内任意确定站集，结论相同。常数只依赖下列最近邻输入和固定几何。

设归一磁场极限的单位球面芽为 $\xi$，在半径 $e^{-t}$ 上取同一单位坐标的芽 $\xi_t$，$H$ 为非负径向生成元。对任一有限谱和 $u$，
$$
       \mathbb E|u(\xi_t)-u(\xi)|^4\le C_u t^2\qquad(0<t\le1).
                                                                    \tag{2}
$$
若 $Hu=a u$、$\|u\|_2=1$、$a>0$，左边也至少为 $4(1-e^{-at})^2$。上述上界对同一有限能量截止下的单位球一致。

对有限谱和 $u_i$，有 $u_i u_j\in\operatorname{Dom} H$，并有二次可积的正半定随机矩阵
$$
       \Gamma_{ij}=\tfrac12(u_i H u_j+u_j H u_i-H(u_i u_j)).
                                                                    \tag{3}
$$
对包含各变量值域的闭盒邻域上的实 $C^2$ 函数 $\varphi$，
$$
 \boxed{\quad
 \varphi(u)\in\operatorname{Dom}H,\qquad
 H\varphi(u)=\sum_i\varphi_i(u)H u_i-
                        \sum_{ij}\varphi_{ij}(u)\Gamma_{ij}.
 \quad}                                                            \tag{4}
$$
这是针对任意有限谱和的算子域结论，不要求它们由磁对生成。特别地，若 $H u_i=a_i u_i$，则每枚能态 $Hv=bv$ 都满足
$$
      2\langle v,\Gamma_{ij}\rangle
                       =(a_i+a_j-b)\langle v,u_i u_j\rangle .
                                                                    \tag{5}
$$
[共同条件协方差](../invisible.md#共同条件协方差) 式 (15) 中的极限因而有同一个 $L^2$ 密度 $2\Gamma_{ij}$，允许任意 $L^2$ 权。这里的球面态乘法指同一张球面上随机变量的逐点乘法。

## 输入和一个条件方差界

采用 [screen.md (1)](screen.md#结论) 的已知平面加部分薄层三次信息上盖，及 [invisible.md 的共钉密度估计](../invisible.md#输入与约定)。以平面点 $z$ 为心，$B_u(z)$ 是半宽 $u$ 的上半盒，$S_u(z)$ 是其上侧半壳，即高度严格为正、最大范数距离等于 $u$ 的站，$D_v(z)$ 是上侧距离至少 $v$ 的区域。$P$ 为高度零的整平面并上高度 $1,\ldots,h$ 内任意确定站集。记 $j_P(X,Y)$ 为给定 $P$ 的取值后，$X,Y$ 的联合律相对条件边际积的 $\chi^2$ 散度。对于 $h\le u\le v/2$，
$$
 \begin{split}
 J_P(z;u,v)&=j_P(S_u(z),S_v(z))=j_P(B_u(z),D_v(z)),\\
 \mathbb E J_P(z;u,v)&\le C(u/v)^3,\qquad
                  J_P(z;u,v)\le C(u/v)^p,\qquad p>1 .             \tag{6}
 \end{split}
$$
等式用最近邻分隔。最后一项在任意共钉值下逐点成立，使用对数密度差 $C(u/v)^{p/2}$。固定相对间隔时，联合密度比还有一致正上下界。

按 [screen.md 的局部重权](screen.md#分隔壳和局部条件)，$J_P$ 可在常数倍内改用只给 $P$ 中距 $z$ 不超过 $3v$ 的条件，也可改用只给距离至少 $u/2$ 的条件。补回省掉的条件时联合分布只是按邻近的一张壳重权，权及倒数有界，条件方差取最优常数的公式给散度的比较。因而对于分别在互相分离区域中取条件的几项，即使原先所给的确定站集各不相同，仍可先换成局部量，在原自旋律下分离期望，再各自换回。这里只用固定三个区域，两个是小盒，一个是包住它们的大盒之外。

以下设 $\|F\|_2=1$。按底面边长 $h$ 的网格把要读的站分为块 $X_i$，其底面中心可取格点 $z_i$ 使 $X_i\subset B_h(z_i)$。按确定次序逐块揭示，$P_i$ 为整面及在 $X_i$ 之前已读的站。由于平面分隔，可一直加上整张下半空间。令
$$
 \delta_i=\mathbb E(F\mid P_i,X_i)-\mathbb E(F\mid P_i),\qquad
                 v_i=\mathbb E(\delta_i^2\mid P_i).
$$
写 $Y$ 为源球。给定 $P_i$，$F$ 的条件二次矩至多为常数，由密度比上盖。因此 $v_i\le C j_{P_i}(X_i,Y)$。在右侧插入一列分隔壳，可用各段 $j$ 的乘积上盖。事实上给定 $P_i$ 后，中心化条件期望算子沿分隔相乘，其 Hilbert–Schmidt 范数平方就是 $j$。无须保留的段使用算子范数至多一。

## 两个不同时刻的条件方差

分组到 $|z_i|_\infty<2s$ 和 $D\le|z_i|_\infty<2D$、$D=2s,4s,\ldots$，第一组记 $D=s$。组内各点离 $Y$ 至少 $D/2$。先只揭示一组，也允许在它之前已给出其它组中任意确定站集。组内有至多 $C(D/h)^2$ 块。由 (6) 和共钉估计，
$$
        \mathbb E v_i\le C(h/D)^3,\qquad
        |\delta_i|\le C(h/D)^{p/2},\qquad v_i\le C(h/D)^p .
                                                                    \tag{7}
$$
第二项是给定 $P_i$ 后，用 $X_i,Y$ 条件联合密度比与一之差的逐行上盖乘上 $F$ 的条件一次绝对矩。

对同组两块，令 $l=\max(h,|z_i-z_j|_\infty)$。关键估计为
$$
      \boxed{\quad
          \mathbb E[v_i v_j]\le C(h/l)^6(l/D)^{3+p}.
          \quad}                                                   \tag{8}
$$
$l<256h$ 时由 (7) 即可。若 $256h\le l<D/512$，以 $z_i,z_j$ 各作一枚半宽 $\lfloor l/32\rfloor$ 的分隔半壳。再以 $z_i$ 为心，在 $32l$ 和 $\lfloor D/2\rfloor$ 处取两枚大半壳。对 $\alpha=i,j$，用上节的算子乘积得
$$
  v_\alpha\le C A_\alpha B_\alpha,\quad
  A_\alpha=J_{P_\alpha}(z_\alpha;h,\lfloor l/32\rfloor),\quad
  B_\alpha=J_{P_\alpha}(z_i;32l,\lfloor D/2\rfloor).
$$
对 $B_j$ 直接用逐钉上盖 $C(l/D)^p$。对 $A_i,A_j$ 仅保留各自 $3l/32$ 内的条件，对 $B_i$ 仅保留 $16l$ 外的条件。三处资料在原律下的联合密度比有固定上盖。故
$$
       \mathbb E[A_i A_j B_i]\le
       C(\mathbb E A_i)(\mathbb E A_j)(\mathbb E B_i)
                 \le C(h/l)^6(l/D)^3 .
$$
没有把揭示前后两个预测误当成条件独立。若 $l\ge D/512$ 且 $l\ge256h$，两端各只取半宽 $\lfloor\min(l,D)/32\rfloor$ 的小半壳，仍可分离两个局部条件，得 $C(h/D)^6$。这里 $l\le4D$，故 (8) 全部成立。

## 可预测平方变差

记 $V=\sum_i v_i$，在本组内求和。距离为 $L$ 到 $2L$ 的有序块对至多 $C(D/h)^2(L/h)^2$，包括 $L=h$ 时的同块项。因而由 (8)，
$$
 \mathbb E V^2\le C(h/D)^2
       \sum_{L=2^k h,\ k\ge0,\ L\le4D}(L/D)^{p-1}
                \le C'(h/D)^2 .                                  \tag{9}
$$
此处严格 $p>1$ 消掉了对数。由 (7)，$\sum_i\mathbb E\delta_i^4\le C(h/D)^{1+p}$。

为清楚起见，记 $M_j=\sum_{i\le j}\delta_i$，$M$ 为组末值。由
$$
    M^2=2\sum_i M_{i-1}\delta_i +\sum_i(\delta_i^2-v_i)+V
$$
和两组鞅差各自的正交性，
$$
  \mathbb E M^4\le
  12\|\max_j |M_j|\|_4^2\|V\|_2+
             3\sum_i\mathbb E\delta_i^4+3\mathbb E V^2.
$$
Doob 不等式把首项的最大值范数换成 $\tfrac43\|M\|_4$，吸收后得 $\|M\|_4\le C(h/D)^{1/2}$。从内到外按组揭示，四次范数的三角不等式给收敛的几何级数，鞅极限即 (1)。

## 两次内切球变换

采用 [overlap.md 的最近邻输入](../overlap.md#最近邻输入) 中的归一场极限、有限观测逼近、球面芽分隔、共形协变及径向传递。对上方支在 $B(e_3,1/4)$ 内的二次可积源，(1) 在连续极限给出
$$
   \|P_b F-P_0 F\|_4\le C b^{1/2}\|F\|_2
                   \qquad(0<b<1/100),                            \tag{10}
$$
$P_b$ 为向高度小于 $b$ 的开半空间预测。这里及以下 $B(x,r)$ 用欧氏球。

说明极限步骤。先用严格支在源球内的有界连续磁窗柱函数及其格上对应，层高取 $\lfloor bs\rfloor$。由 [density.md (3)](density.md#从格面到开集)，每个预测的平方范数都收敛到对应开集预测的平方范数。这里可先把平面平移到零，源余量略作固定放宽不影响该证明。对严格支在对应半空间内的任一有界连续磁窗柱函数，格上与预测的配对可撤去预测，故配对也收敛。用这类柱函数在各自半空间内二次逼近两个极限预测，由范数及配对收敛，相同柱函数也逼近格预测，误差上极限任意小。故两个预测联合依分布收敛，四阶矩下半连续足够。最后以二次逼近及 (10) 延至一般源。平移、固定倍率缩放和反射均允许。

若 $B'$ 为单位球 $B$ 内一枚与它内切、半径 $1-q$ 的球，记 $P_{B^c}$ 为向开球外预测，$P_{(B')^c}$ 同理。只要 $F$ 支在球心充分小的固定邻域，
$$
           \|P_{(B')^c}F-P_{B^c}F\|_4
                      \le C\sqrt q\,\|F\|_2 .                     \tag{11}
$$
确实旋转到切点 $-e_3$，以变换
$$
                     x\longmapsto -e_3+2(x+e_3)/|x+e_3|^2
$$
将单位球变成上半空间，内切球变成高度大于 $q/(1-q)$ 的区域，球心移到 $e_3$。这是同一场律的共形变换，在变换后的资料上计算条件预测保持一切联合分布。开集中的磁窗按共形权换元即可，极点和无穷远可先避开，由二点局部可积及开集内紧支窗稠密恢复。取 $q$ 充分小，用 (10)。只要变换后源仍在上述源球内，(11) 的常数统一。

在同心半径 $1$ 和 $e^{-t}$ 中间插入球
$$
          B(qe_3,1-q),\qquad q=(1-e^{-t})/2.
$$
它分别和外球、内球在相反方向内切。第二次把中间球认回单位球，相对半径损失为 $q/(1-q)$。对原点附近同一枚源使用 (11) 两次，得
$$
      \|P_{B(0,e^{-t})^c}F-P_{B(0,1)^c}F\|_4
                        \le C\sqrt t\,\|F\|_2 .                   \tag{12}
$$
这一步只比较嵌套的真实条件预测。

取充分小的固定 $\rho>0$，在半径 $\rho$ 球面上放 $\rho^{-H}u$ 作 $F$。这是在略大源球内可读的二次可积变量。开球外包含球面芽的信息，在完备化和零测集意义下可由外侧逼近。由分隔和径向传递，(12) 中两项分别为 $(e^{tH}u)(\xi_t)$ 和 $u(\xi)$。有限谱向量有界，因为经过一段固定正时间的径向传递由二次空间到有界空间连续，而这一传递在固定有限谱上可逆。故 $\|(e^{tH}-1)u\|_\infty\le C_u t$。这证明 (2)，较大 $t$ 由有界性补齐。下盖用 $\mathbb E[u(\xi_t)u(\xi)]=e^{-at}$ 和 Jensen 不等式。

## 从四次矩到强生成元

略记 $T_t=e^{-tH}$，$\Delta_i=u_i(\xi_t)-u_i(\xi)$。由 (2)，
$$
       \left\|t^{-1}\mathbb E[\Delta_i\Delta_j\mid\xi]\right\|_2
                         \le C_{u_i,u_j}.
$$
另一方面，分子正是
$$
 T_t(u_i u_j)-u_i u_j-u_i(T_t-1)u_j-u_j(T_t-1)u_i .
$$
故 $\|(T_t-1)(u_i u_j)/t\|_2$ 有界。由谱定理，乘子 $(1-e^{-tb})/t$ 随 $t\downarrow0$ 增至 $b$，得 $u_i u_j\in\operatorname{Dom}H$。从而
$$
          t^{-1}\mathbb E[\Delta_i\Delta_j\mid\xi]
                        \longrightarrow 2\Gamma_{ij}
                        \quad\text{在 }L^2\text{ 中强收敛}.         \tag{13}
$$
条件二阶矩正半定，取共同子列即得 (3) 的正性。把左边改为给定 $\xi$ 的条件协方差除以 $t$ 也一样，因为两份条件一阶增量都是 $O(t)$ 于一致范数。

对 $\varphi(u+\Delta)-\varphi(u)$ 作二阶 Taylor 展开。余项至多 $\omega(|\Delta|)|\Delta|^2$，其中 $\omega$ 有界且在零处趋零。由 (2) 及 Cauchy 不等式，余项除以 $t$ 在一次范数中趋零。因而 $(T_t-1)\varphi(u)/t$ 在一次范数中收敛到 (4) 右端的相反数。这个极限在二次空间中。对任意有界的能量本征向量测试，利用自伴性可逐项读出 $\varphi(u)$ 的全部谱系数乘上负能量。由 Parseval 等式即得算子域和 (4)，并得到二次范数收敛。式 (5) 由 (3) 移项。

## 对第二能层的一个后果

取任意单位实本征态 $u$，能量 $a>0$。令 $G=\Gamma(u,u)$。则
$$
  G\ge0,\quad \mathbb E G=a,\qquad
  \mathbb E[G f'(u)]=a\mathbb E[u f(u)]
                                                                    \tag{14}
$$
对任意 $C^1$ 函数成立。用 $f$ 的原函数代入 (4) 后取期望即可。特别地，$\mathbb E[u^2 G]=a\mathbb E u^4/3$，故
$$
   \langle u^2,H u^2\rangle=\frac{4a}{3}\mathbb E u^4,\qquad
   \sum_b b^2\|P_b u^2\|_2^2
           =4\mathbb E(a u^2-G)^2<\infty ,                         \tag{15}
$$
$P_b$ 是完整能层投影。

例如令 $u$ 为单位首磁态，$a=d$，记 $m_4=\mathbb E u^4$、$c=\langle\varepsilon,u^2\rangle$，$\varepsilon$ 为单位热态、能量 $e$。$u^2$ 是偶立方不变的，故
$$
 \begin{aligned}
        m_4-1-c^2 &=\sum_{b\ge E_2}\|P_bu^2\|_2^2,\\
        \tfrac{4d}{3}m_4-e c^2 &=\sum_{b\ge E_2} b\|P_bu^2\|_2^2 .
 \end{aligned}                                                     \tag{16}
$$
更一般地，对任意实单位本征态 $u$ 和正数 $b$，$P_b G=(a-b/2)P_b(u^2)$。同能量的全部投影一次确定，能量恰为三不需作端点极限。式 (16) 的加权平均只给 $E_2$ 的上界，且可能漏掉与 $u^2$ 正交的方向。(1)–(5) 并没有证明 $E_2>3$。
