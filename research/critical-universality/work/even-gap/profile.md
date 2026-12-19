# 消去热二次项后用合法位置恢复整体信号

## 只用二次变分的相对估计

沿用 [curvature.md](curvature.md#条件变差与互信息) 的固定锚、均匀平移 $Z$、合法位置集 $\mathcal A(H)$、均匀核 $K_H$ 及外资料 $V$。本篇 $H$ 除两枚无序局部块外，还读取平移回来的整个盒内的类型同异，下界使用这项资料。外端下界仅使用任一指定小开球及其立方像内的类型同异。记 $x=r/R$，$P=P(r,R)\asymp k$，$\mathcal S=\mathcal S(r,R)$ 为原题整个扣热上确界。

取 $|\varphi(H,z)|\le1$，对每个 $H$ 要求存在 $|u_H(w)|\le1$，使对任意次数至多四的三元实多项式 $p$ 有
$$
   \sum_z K_H(z)\varphi(H,z)p(z/r)
       =\sum_w K_H(w)u_H(w)(\Delta_{\rm Eucl}p)(w/r).               \tag{1}
$$
$\Delta_{\rm Eucl}$ 是欧氏 Laplace 算子，求和只在合法位置上。特别地，测试对常数、一次项和至四次的调和多项式均严格消去。

取 [jet.md (18)](jet.md#两端分离的二次项) 的固定单份居中偶立方读数 $G$，$\ell(G)=1$，$\ell$ 是热泛函。记 $I f=(f(\sigma)-f(\tau))/\sqrt2$。置
$$
     W'=\sum_{i=1}^3
        \left[\tau_{e_i}+\tau_{-e_i}-2-
             \tfrac1{12}(\tau_{e_i}+\tau_{-e_i}-2)^2\right]G.
$$
对实外测试 $|g(V)|\le1$ 要求
$$
             \mathbb E[(IG)Y(g)]=\mathbb E[(IW')Y(g)]=0 .        \tag{2}
$$
$Y(g)$ 是外锚站对差乘 $g$ 后，给定自旋平均取边数再作立方平均的列。约束只读原两份自旋律。

**定理。** 有原格双向比较
$$
 \boxed{\displaystyle
     \sup_{\varphi,g}
       \left|\mathbb E_\pi\!\left[
         \operatorname{Cov}_\pi(\varphi(H,Z),g(V)\mid H)\right]\right|
                           \asymp x^2\mathcal S/k .}                \tag{3}
$$
改取 $\sup_{\varphi,g}|\mathbb E_\pi[\varphi(H,Z)g(V)]|$ 也成立。常数依赖固定读数、几何和最近邻输入，对锚、格距与倍率一致。下界可在固定有限个有界外读数张成的空间取 $g$。这把 [curvature.md (1)](curvature.md#条件变差与互信息) 的二次幂再压低了 $\mathcal S/k$，反过来整个未知形状信号仍能从这一项恢复。允许 $E_2=e+2$ 及任意简并。

## 两个截止的比较

采用 [jet.md (4)–(11)](jet.md#商上的范数) 的记号和输入。除非另作说明，$J_a,\mathcal Q_a$ 取居中、翻号偶、立方不变商。平移对数 $L_i$ 先在全偶商上取。令 $\lambda=E_2$，$e<\lambda\le e+2<4$，$a=\lambda+2$。由 [transfer.md (1)、(5)](transfer.md#与原问题的比较) 对外积范数 $w_2$ 和 $w_1$ 取比，
$$
            \mathcal S(s,t/B)\le C B^\lambda\mathcal S(s,t)
                    \quad(B\ge2\ \text{固定}).                    \tag{4}
$$
$C$ 与 $B$ 无关，尺度下限可依赖 $B$。另有 $\mathcal S(s,t)\ge c_\epsilon(s/t)^{\lambda+\epsilon}$，用 [norm.md](norm.md#结论)。

记 $K=\ker(\mathcal Q_\lambda\to\mathcal Q_e)$。先证
$$
    \sup_{0\ne q\in K}\frac{|q|_{t,\lambda}}{|q|_{s,\lambda}}
                         \asymp\mathcal S(s,t).                    \tag{5}
$$
用 $T(s,t)$ 表从 $\Sigma_s$ 到 $\Sigma_t$ 的单份条件预测，$P_{d,t}$ 表到商密度空间 $V_d(t)$ 的正交投影。对 $\Sigma_s$ 上 $\ell(f)=0$ 的居中偶立方读数有
$$
 \|T(s,t)f\|_2\le C\mathcal S(s,t)\|f\|_2,\qquad
 \|(1-P_{\lambda,t})T(s,t)f\|_2
                         \le o(\mathcal S(s,t))\|f\|_2 .           \tag{6}
$$
$o$ 指起点和倍率均趋于无穷。第一式取内球面单位热密度与 $f$ 作外积。前者的像在 $V_e(t)$ 上的投影范数为 $M_s/M_t\asymp P(s,t)$，后者的像在该处为零。用 $\|\wedge^2 T(s,t)\|\asymp P(s,t)\mathcal S(s,t)$ 即得。第二式在 $t/B$ 分解，低投影向高层泄漏为 $o_B(1)$，见 [curvature.md (6)](curvature.md#固定二阶差分的方向)。高投影由商核界至多收缩 $C_q B^{-q}$，取 $\lambda<q<\lambda_+$。合并第一式和 (4)，除以 $\mathcal S(s,t)$，上极限至多 $C'_q B^{\lambda-q}$，再令 $B$ 增大。用最小代表代入 (6) 得 (5) 上界。因 $\ell=0$ 只是一条条件，该子空间传递范数至少第二奇异值，故至少 $c\mathcal S(s,t)$。取相应单位输入，其商范数至多一，终点投影由 (6) 保留至少 $c'\mathcal S(s,t)$，得到 (5) 下界。

定义 $D J_\lambda f=\sum_i L_i^2 J_a f$。它有良定义，因为 $J_\lambda f=0$ 时，在 [jet.md (9) 前的增长论证](jet.md#最高次平移的精确像) 中用 $\lambda$ 以上的严格隙，平移次数至多一。还有
$$
                      t^2 |Dq|_{t,a}\asymp |q|_{t,\lambda} .      \tag{7}
$$
取有限组紧支于半径 $1/4$ 球内的光滑磁窗多项式，其连续投影在截止 $\lambda$ 上组成一组基，先用小球磁点表稠密性再立方平均。确实与全部小球内表正交的有限层向量由互异点解析延拓即与球内所有分离点表正交。按 $t$ 离散化得 $f_{i,t}$，由 [jet.md (4) 后的 Gram 收敛](jet.md#商上的范数)，$J_\lambda f_{i,t}$ 是条件数一致有界的基。在全偶截止 $a$ 上 $J_a\tau_z f_{i,t}=\exp(z\cdot L)J_a f_{i,t}$ 次数至多四。取小球内有限个插值点 $z/t$，取整后趋于固定可逆点组。抽取二阶系数并作迹给 $t^2 D J_\lambda f_{i,t}$，各内积由同一 Gram 收敛得连续极限。连续端的相应多项式是 $\exp((z/t)\cdot P)$ 后截至 $a$，故极限是 $\sum_i P_i^2$ 作用在截止 $\lambda$ 的基上。

此映射单射。事实上截止 $\lambda\le e+2<4$ 的偶立方态只能是旋转标量，且除热态外只有 $\lambda$ 层。该层除可能有的 $\sum_iP_i^2\varepsilon$ 外均为初级。一级后裔来源只能是能量不高于 $e+1$ 的普通矢量，其最低层为热梯度且单重，见 [stress.md (36)](../stress.md#热梯度的单重性)。二级后裔只能来自热态。正交初级的后裔彼此正交，可由 $P_i^*=K_i$ 与共形交换关系逐次降阶。各标量的迹平移后裔均非零，按 [jet.md (10) 前的调和分解](jet.md#最高次平移的精确像)，对能量大于一的任意标量初级都成立，含反复取迹。由此得到 (7)。此外 $D K$ 在截止 $e+2$ 的商投影为零，因为最高次项只读 $\ell$。

设 $s\asymp r$，$t\asymp R$，$f$ 支在 $B_s$，$J_a f=r^2 D q$，$q\in K$，且 $\|T_s f\|_2+|q|_{s,\lambda}\le A$。则
$$
  \|T_t f\|_2\le C A x^2\mathcal S,\qquad
  \|(1-P_{a,t})T_t f\|_2\le o(x^2\mathcal S) A .                   \tag{8}
$$
由 (5) 和 (7)，在中间半径 $l$ 处有 $|J_a f|_{l,a}\le C A(s/l)^2\mathcal S(s,l)$。在 $l$ 处分低高，推至 $Bl$，由 [jet.md (5)](jet.md#商上的范数) 高项付 $C_q B^{-q}$，$a<q<a_+$。同该稿 (8) 的递推，用 (4) 和 $q>\lambda+2$ 即得第一式。起始段倍率不足所需固定常数时用收缩和相应固定倍率下界。再用 (6) 第二式的泄漏论证，把上极限控制为 $C B^{a-q}$，得到第二式。

## 两份同时非真空时

这里记录两份项的上盖。双份读数 $F$ 交换反号、每份分别翻号偶，两份都居中，支于内盒中。设有系数 $c_z$ 满足
$$
      \sum_z c_z p(z/r)=\sum_w d_w (\Delta_{\rm Eucl}p)(w/r)
                    \qquad(\deg p\le4).
$$
置 $Z=\mathscr C\sum_z c_z\tau_z F$，所有平移后仍在 $B_s$ 内。则对某个 $\delta>0$，
$$
       \|T_t^{\otimes2}Z\|_2\le C x^{\lambda+2+\delta}
                                          \|T_s^{\otimes2}Z\|_2 . \tag{9}
$$
无平移、只求 $\mathscr C F$ 的预测时有 $C_\delta x^{e+\lambda-\delta}$ 的传递上盖。后者由 [transfer.md 的双份分块](transfer.md#双副本的任意端点读数) 得到。两份均为立方不变部分，用外积 $w_2\lesssim P\mathcal S$。均在其正交补时，由 [stress.md (29)](../stress.md#单镜与热梯度)，各份最低能量至少 $e+1$，故能量和至少 $2e+2\ge e+\lambda$；混合部分被立方平均消去。

证明 (9) 时取两份全偶商，非谱截止 $h,h'$ 满足
$$
          h+h'\le\lambda+2+3\delta,\qquad
                   3\delta<\min(e,2e+1-\lambda).
$$
右端严格为正，因 $\lambda\le e+2$ 且 $e>1$。共同平移的商多项式次数至多 $\lfloor h+h'-2e\rfloor\le4$。故 $J_h\otimes J_{h'}$ 作用于 $Z$ 后，可按上式换成在各 $w$ 处的共同平移 Laplace 导数乘 $r^2$，再立方平均。

这里须保留导数后在 $w$ 处的平移，不能直接当成原点的迹。用以下加强论证。在**未作立方平均**的两份居中交换反号空间，其最低能量至少
$$
                e+\min(\lambda,e+1).
$$
确实全偶空间首层单重，非立方部分至少 $e+1$，故全空间第二奇异值由两部分较大者控制。由 (6) 与固定倍率合成，任意固定输入在此双份空间的预测有幂 $e+\min(\lambda,e+1)-\epsilon$。于是对固定 $F$ 在平移后中心用此界，再用 [bootstrap.md (22)](../bootstrap.md#最近邻的局部函数商) 的张量积版本，得
$$
 \|(J_h\otimes J_{h'})\tau_z F\|
       \le C_{F,\epsilon}(1+|z|)^{h+h'-e-\min(\lambda,e+1)+3\epsilon}.
$$
张量积版本只需先预测到共同大球面，再对两份的有限维商映射用各自的范数界，常数依赖固定商范数。因 $2e+1>\lambda$，充分小的 $\delta,\epsilon$ 使右边次数严格小于二。故二阶导数在任何 $w$ 处均为零，整个张量商消失。

最后用 [jet.md (16)](jet.md#两份居中项的代价) 的正交分块法。取从 $e$ 以上至 $\lambda+3$ 以上的有限个非谱截止，首个距 $e$ 小于 $\delta/4$，相邻间距小于 $\delta/4$，按嵌套商核的正交差分块。各块传递可取下端截止为幂，第一块用 $e-\delta/4$，最后剩余核用最后截止。两块上端和不超过 $\lambda+2+3\delta$ 的投影已消失，其余下端和至少 $\lambda+2+\delta$。对球面预测后的列直接分块，得到 (9)。

## 在一个图样上使用变分

为方便计数，以下在 [jet.md (15)](jet.md#两份居中项的代价) 的内外列中分别除以 [anchor.md (2)](anchor.md#逐对撤去小概率) 的 $h_a,h_b$，相应必要臂质量也除以同一单位。条件 (2) 不变。$F_H$ 是内盒中乘该图样指示的公共未平移带号列，$X_{H,z}=\mathscr C\tau_z F_H$，$f_H=I^* F_H$。令 $m_H$ 为该图样各合法位置的归一必要臂质量的最大值。记
$$
     p_H=|\mathcal A(H)|/|Q_r|,\qquad
     M=\mathbb E[X(1)Y(1)]\asymp P ,
$$
$X(1)$ 为未读图样的归一内锚列。由赋色及 [jet.md (15)–(17)](jet.md#两份居中项的代价)，对任意有界实测试 $l(H,z),g(V)$ 有
$$
 \begin{split}
    M\,\mathbb E_\pi[l(H,Z)g(V)]
       &=\sum_H p_H\sum_z K_H(z)l(H,z)
                             \mathbb E[X_{H,z}Y(g)],\\
    \pi(H)&\asymp p_H m_H,\qquad
     \|T_s^{\otimes2}X_{H,z}\|_2\le C m_H,\qquad
     \|\widetilde Y(g)\|_2\le C\|g\|_\infty .                     \tag{10}
 \end{split}
$$
$\widetilde Y$ 表外端向内预测到 $t$。第二行用不同合法位置的正配对一致可比，零质量行可略去。

给定 (1) 的一组 $u_H$。写
$$
  B_H=\sum_z K_H(z)\varphi(H,z) X_{H,z},\quad
  A_H=\sum_w K_H(w)u_H(w) I^* X_{H,w},\quad
  q_H=J_\lambda(A_H-\ell(A_H)G)\in K .
$$
由 (10)，$|q_H|_{s,\lambda}\le Cm_H$，因为 $|\ell(A_H)|\le C M_s m_H$ 且 $\|T_s G\|_2\le C/M_s$。对全偶商 $J_a$，平移次数至多四，(1) 给出精确等式
$$
                   J_a I^* B_H=r^2 D J_\lambda A_H .
$$
$\sum L_i^2$ 与立方平均交换，故右侧用已平均的 $A_H$。在截止 $a$ 中 $D J_\lambda G$ 恰等于 $J_a W'$，因为将 $W'$ 的定义按 $L_i$ 展到四次只剩下二次项，故截止 $e+2$ 时 $W'$ 的类是 [jet.md (14)](jet.md#奇数次差分为何也进下一层) 中 $6U_*$。由该稿 (11)，$\|T_s W'\|_2\le C/(s^2M_s)$。

因此 $I^* B_H-r^2\ell(A_H)W'$ 满足 (8)，取 $A=Cm_H$。两份项用 (9)。对 (2) 的 $g$，每行绝对配对至多 $C m_H x^2\mathcal S$，故得未中心化的上盖。另有
$$
     |\mathbb E_\pi[g(V)\mid H]|\le C\mathcal S/P .
$$
在 (10) 取内列 $X_{H,z}$，单份减去热泛函值乘 $G$ 后用 (6)，两份均居中用 (9) 下方的无平移上盖即可。由 (1) 对常数消去和 [jet.md (2)](jet.md#结论)，$|\mathbb E_\pi[\varphi\mid H]|\le C x^2$，得到中心化上盖。

## 同时命中低层与导数

最后证明下盖。若 $g$ 除 (2) 外还使 $\widetilde Y(g)$ 正交 $I V_\lambda(t)$，则上述条件均值估计由 (6) 第二式变为 $o(\mathcal S/P)$，中心化代价为 $o(x^2\mathcal S/P)$。以下保留 (2) 严格成立，把额外的低投影压至 $o(1)$，这同样足够。

取 (5) 中 $|q|_{s,\lambda}=1$ 且 $|q|_{t,\lambda}\ge c\mathcal S$ 的向量 $q\in K$。由 [anchor.md 的统一有限前缀](anchor.md#统一的有限个窗)，可在内锚带与 $s$ 球面间的小球内取范数一致有界的类型读数 $l$，使相应内锚列 $X(l)$ 满足
$$
                      J_\lambda I^* X(l)=q .                     \tag{11}
$$
这里把该稿有限低框架换成 $I V_\lambda(s)$ 即可，两种框架在相应连续子空间上的投影差趋零，见 [curvature.md (6)–(7)](curvature.md#外端系数必有波动)。内小球取在任意平移后仍留在读数盒内的位置。故 $l$ 可写作 $l(H,w)$，先按合法位置 $w$ 把图样平移回实际坐标。逐图求和得
$$
             X(l)=\sum_H p_H\sum_w K_H(w)l(H,w)X_{H,w}.
$$
确实每个固定平移位置下对全部对应图样分组，公共带号列正给原锚权，位置再均匀平均不改原列。

令 $v(y)$ 为次数至多四的单项式列。对任意固定小 $\eta>0$，可选固定 $\epsilon>0$，使除去 $\pi$ 概率至多 $\eta$ 的图样后
$$
                G_H=\sum_z K_H(z)v(z/r)v(z/r)^\top\ge\epsilon I .
$$
若最小本征值小于 $\epsilon$，则某个系数单位多项式在至少一半位置上模小于 $\sqrt{2\epsilon}$，用 [curvature.md (2)](curvature.md#依赖图样的多项式小值集) 即得。在保留的图样上先用 $u_H(w)=l(H,w)$，并取
$$
       \varphi(H,z)=v(z/r)^\top G_H^{-1}
                        \sum_w K_H(w)l(H,w)\Delta_{\rm Eucl} v(w/r).
$$
其它图样上二者取零。这样满足 (1)，范数上界仅依赖固定的 $\eta$ 与输入，最后再一起除以常数。由 (10)–(11)，
$$
          q'=\sum_H p_H q_H\in K,\qquad |q'-q|_{s,\lambda}\le C\eta .
$$
误差只按 $l$ 的界计算，常数与 $\epsilon$ 无关。选 $\eta$ 足够小，由 (5)、(7) 得 $r^2|Dq'|_{t,a}\ge c x^2\mathcal S$。

把 $r^2Dq'$ 在 $V_a(t)$ 内的最小代表记为 $v_*$。它正交 $V_{e+2}(t)$，因为在该截止的商投影为零。由 (8)–(10)，$M\,\mathbb E_\pi[\varphi g]$ 对 (2) 的外列等于
$$
             \langle I v_*,\widetilde Y(g)\rangle
                               +o(x^2\mathcal S)\|g\|_\infty .     \tag{12}
$$

选择外端时须注意，$T_tG$ 与 $T_tW'$ 仅在渐近意义下集中于 $V_{e+2}(t)$。为不引入几乎线性相关的约束，以下对前述正交条件作一个等效的渐近选择。将 $I V_{e+2}(t)$ 中的两个基方向换为 $I M_t T_tG$ 和 $I t^2 M_t T_tW'$，再将其余基补为原空间内正交于二者的单位向量。由 [curvature.md (6)](curvature.md#固定二阶差分的方向)，新子空间与原来的投影差趋于零，条件数一致有界。$W'$ 的证明相同，因它在 $e+2$ 截止的类是同一非零方向。再添单位向量 $I v_*/\|v_*\|$，由于原先正交，条件数仍有统一上界。

上述有限框架在 $I V_a(t)$ 外的残差为 $o(1)$。由 [anchor.md 的有限前缀证明](anchor.md#统一的有限个窗) 对截止 $a$ 取外端一张固定表，其在这组行上的投影有一致有界的右逆。此处只将 [curvature.md (7) 前的论证](curvature.md#外端系数必有波动) 的有限截止换成 $a$，所用 [null.md](null.md#命题) 对所有有限层成立。由此可取一致有界的 $g$，对新子空间严格正交，与所添单位方向配对为一。此时 (2) 精确成立，$\widetilde Y(g)$ 在 $I V_\lambda(t)$ 上的投影范数为 $o(1)$。后一个条件已足以由 (6) 得到开头所需的 $o(\mathcal S/P)$ 条件均值界。由 (12) 及 $M\asymp P$，归一后即得两种下盖。

式 (3) 的一项用途是精确比较在合法位置中寻找剩余信息的代价。它本身未把 $\mathcal S$ 的幂提高至三以上，仍须控制式 (3) 中消去了热项的二次变分。
