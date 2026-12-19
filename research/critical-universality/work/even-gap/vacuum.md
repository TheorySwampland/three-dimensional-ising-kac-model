# 两枚源分量之外的全部几何与类型

## 结论

沿用 [current.md](current.md) 和 [deletion.md](deletion.md)。写 $x=r/R,\ a=g_R/g_r,\ q_s=g_s^2$。固定 $C_0>8$，取
$$
                 X=Q_{C_0r},\qquad Z=Q_{R/C_0}^{\,c}.
$$
在带源分离测度 $\rho$ 下，记 $K_1,K_2$ 为两枚完整总流源分量的站集，$D=\mathbb Z^3\setminus(K_1\cup K_2)$ 为自由余图。$\rho$ 的总质量为 $k$，其概率归一记为 $\mathbb P_\bullet$。本篇不要求知道两个站集的内部整数、边、四根位置或次序。我们证明，对某个 $\delta>0$，
$$
 0\le d_D\le C a,\qquad
 \boxed{\quad\mathbb E_\bullet d_D\le C a x^\delta,\qquad
        \mathbb E_\bullet d_D^2\le C a^2 x^\delta .\quad}          \tag{1}
$$
$d_D$ 指 $X\cap D,Z\cap D$ 分别接线为自由端后的单份二点。不接通时为零。无穷组可先取有限子集再递增。常数只用固定几何及 [deletion.md](deletion.md) 的输入。

取任意有界的类型偶函数 $f(d_X),h(d_Z)$，$d_i=\sigma_i\tau_i$。给无序对 $K=\{K_1,K_2\}$，任选一个次序，把两枚源分量上的 $d$ 分别固定为 $+1,-1$，在 $D$ 上取两份独立自由 Ising 的乘积。记
$$
                          f_*(K)=\mathbb E_D f,\qquad
                          h_*(K)=\mathbb E_D h .
$$
这两个量对交换次序不变。由 (1) 得
$$
 \boxed{\quad k\operatorname{Cov}_\nu(f,h)
       =k\operatorname{Cov}_\bullet(f_*,h_*)
        + O(k a^2 x^\delta)\|f\|_\infty\|h\|_\infty .\quad}        \tag{2}
$$
还可对任意固定 $b>0$ 估计 [current.md (4)](current.md#绝对配对和) 的 Walsh 项，
$$
 \int\sum_{S\ne\varnothing}e^{b|S|}|a_f(S)a_h(S)|\,d\rho
   +k\mathbb E_\bullet\left|
       \operatorname{Cov}(a_f(\varnothing),a_h(\varnothing)\mid K)
                            \right|
       \le C_b k a^2 x^\delta\|f\|_\infty\|h\|_\infty .            \tag{3}
$$
第二项按余图全部无源整数几何取条件协方差。这里充分大倍率可依赖 $b$。上盖允许两端读数在给出 $K$ 后以任意可测方式变化，只要保持同一上确界与类型偶性。(2) 对这种变化按带源电流律理解，普通 $\nu$ 读数只用不随 $K$ 变化的版本。

因此对 [probe.md 的固定前缀](probe.md#读数与结论) 已可把未标记分量全部积分，剩余协方差只读两枚完整源站集。单端的 $f_*,h_*$ 可依赖整张删图，尚未证明是各自局部站集的函数。指数 $e+2\Delta+\delta'$ 对某个 $\delta'>0$ 成立，尚未证明超过三。

## 一个定根碰盒估计

约定内层壁半径 $s=C_1 r$，外层壁半径 $t=R/C_1$，其中 $C_1$ 是相对于 $C_0$ 充分大的常数。对 $\ell=s,t$，距对应壁至多 $c\ell$ 的半径 $l\le c\ell$ 小盒 $J$ 满足
$$
 \mathbb P_\bullet((K_1\cup K_2)\cap J\ne\varnothing)
                           \le C q_\ell/q_l .                      \tag{4}
$$
常数允许 $C_1$，$c$ 可取固定小数。证明细节如下。先固定四根 $u_1,u_2\in A$ 和 $v_1,v_2\in B$，保留任一配对 $u_1v_1\mid u_2v_2$ 的未归一分离质量 $W$。以 $W'$ 表将 $J$ 收缩为一点 $z$ 后的同一质量。以下上盖仅用 $q_r q_R k$ 为单位，不除以单个 $W$。

按 [finite-thermal.md (11)](../finite-thermal.md#选择两条管所需的命中估计)，收缩只使两根都不碰盒的质量非增。于是旧命中质量至多 $|W-W'|$ 加收缩后的命中质量。有
$$
                  |W-W'|\le C(q_\ell/q_l)\,q_r q_R k.             \tag{5}
$$
事实上在距 $J$ 小固定倍 $\ell$ 处取分隔层，$J$ 内接线在层外两份自旋上只产生 $1+O(q_\ell/q_l)$ 的密度，且密度只读该层。把密度差乘双源的四个有号自旋，再按实簇号消去。每一域的两根或者相连，或者各自接到此层。因此总需要两端各自两根的单站臂，以及相隔的中段异域双臂。中段可选为半径 $C_2 r$ 至 $R/C_2$，$C_2$ 比 $C_1$ 大充分固定倍，使分隔层整个在中段某一侧。两端单站臂在根很近时同样由两域反向关联控制。按[实双臂 (15)](../finite-thermal.md#两个小端与中间尺度) 及分离记录的密度上盖，得 (5)。

在接线后的图中先揭 $u_2v_2$ 根。若 $u_1v_1$ 根过 $z$，余图一访给出两条磁腿的积。用 GKS 补图上盖与 $J$ 同侧的一腿。$\ell=s$ 时此腿至多 $Cq_r/g_l$，余下的分离质量是 $zv_1\mid u_2v_2$，至多 $C(g_r/g_l)g_r q_R k$。后一上盖仍保留中段双臂和各端必要条件，只把 $u_1$ 的一条单站臂换成接线点 $z$ 的出臂。该出臂离开小固定倍 $r$ 的邻域，按[条件接线臂 (6)](../finite-thermal.md#域的关联与厚度) 费用 $C g_r/g_l$。可以先在 $z$ 的固定倍缓冲内撤去此臂，余下条件在收缩前后密度比有界。$\ell=t$ 时移除 $zv_1$ 腿，付 $Cq_R/g_l$，余量至多 $C q_r g_R(g_R/g_l) k$。交换两根，合计至多 (5) 右侧常数倍。汇总四根及两种配对，按 [current.md (1)](current.md#有限图上的精确表示) 的归一除以 $k$ 即得 (4)。

## 两次去接线

对余图任意两组 $I,O$ 仍记 $d_D(I,O)$ 为分别接线二点。只取 $D$ 内存活的站，必要时在删点补独立公平号。若 $I,O$ 被一层壁 $Y$ 分离，用小盒 $B_j$ 覆盖 $Y$，则有以下估计。在 $I$ 与 $Y$ 充分分离使两组密度比有固定上盖，且 $I$ 与每个 $Y\cap B_j$ 的条件对数赔率上盖为 $0<\kappa_j\le1$ 时，
$$
             d_D(I,O)\le C\sum_j \kappa_j\,d_D(O,B_j).            \tag{6}
$$
这里条件赔率允许任意共同钉扎。关键是右边每一项在原余图中只接线 $O,B_j$，不保留 $I$ 的接线。

在有限图上记 $A_I$ 为 $I$ 全正，定义 $A_O$ 类似。设 $p=\Pr(A_I)$，$p_+,p_-$ 是给定 $O$ 全正、全负时的 $A_I$ 概率。按全局翻号，
$$
                    d_D(I,O)=(p_+-p_-)/(p_++p_-).
$$
在本文使用 (6) 的几何中 $I,O$ 也有分离密度的双向常数比较，故分母至少为 $c p$。事实上在 $Y$ 分隔时可直接使用 $I,Y$ 的双向比较。给定 $Y$ 上的图样，$A_I$ 的条件概率至多 $Cp$。若只在第 $j$ 块内改变图样，按[任意场及共同钉扎下的条件赔率](../finite.md#有外场时的分隔与薄层)，这个概率的绝对变化至多 $Cp\kappa_j$。把 $Y$ 划成不交的子块，每块落在一个 $B_j$ 中。

只把 $O$ 接线，在这张图的普通 FK 中翻转 $O$ 簇的号，耦合 $O$ 全正、全负两种条件。第 $j$ 块出现差异必须有 $O$ 簇碰到 $B_j$，概率至多 $d_D(O,B_j)$，因为把 $B_j$ 再接线只增加连通率。逐块估计 $A_I$ 的条件概率变化并平均，得 (6)。这一论证也适用于 $I$ 在外侧及 $O$ 只有一个站时。

对 $\beta=4\alpha-2>0$ 及两个小数 $\theta,\phi$，在 $s,t$ 两壁上分别用半径 $\lfloor\theta r\rfloor,\lfloor\phi R\rfloor$ 的小盒作固定网格覆盖，个数至多 $C\theta^{-2},C\phi^{-2}$。若半径小于固定格点下限，直接用单站覆盖，个数仍满足上界。内壁小盒的固定倍缓冲碰 $K_1\cup K_2$ 时称坏，倍数取到足够使用[单端去接线 (5)](../finite-thermal.md#局部输入与有限程改动)。单站覆盖时存活站一律算好，删站不计。外壁类似。记坏数为 $n,m$，则 (4) 给
$$
       \mathbb E_\bullet n\le C\theta^{-2+2\alpha},\qquad
       \mathbb E_\bullet m\le C\phi^{-2+2\alpha}.                 \tag{7}
$$

先以 $I=X,O=Z$ 用 (6)。非单站覆盖时，内壁小盒的 $\kappa_j$ 可取 $C\theta^\alpha$，且 $d_D(Z,B_j)\le C a\theta^\alpha$，均由接线臂界及 GKS 补图。只有坏项使用这两个小量。对所有好项，包括单站覆盖，只需 $\kappa_j\le C$。好盒的 $d_D(Z,B_j)$ 至多 $C G_{D^{Z}}(u_j,Z)/g_r$，$u_j$ 为中心，$D^Z$ 仅把 $Z$ 接线。这由完整缓冲上的单端去接线及 $g_{\theta r}\gtrsim g_r$，单站时直接成立。于是
$$
 d_D\le C a\theta^{2\alpha} n
         +\frac{C}{g_r}\sum_{j\ {\rm 好}} G_{D^Z}(u_j,Z).
$$
下一步对每个 $G_{D^Z}(u_j,Z)=d_D(Z,\{u_j\})$ 用 (6)，取外壁。对非单站外壁小盒 $B'_l$，此时 $\kappa_l\le C\phi^\alpha$，$d_D(\{u_j\},B'_l)\le C q_R/g_{\phi R}\le C g_R\phi^\alpha$。好项再去接线，得
$$
 G_{D^Z}(u_j,Z)\le C g_R\phi^{2\alpha}m
        +\frac{C}{g_R}\sum_{l\ {\rm 好}}G_D(u_j,v_l).
$$
单站版本仍只有好项。$v_l$ 是外壁盒中心。所有中心均由固定网格预定。

对任意这样的 $u_j,v_l$ 有
$$
                 \mathbb E_\bullet G_D(u_j,v_l)
                             \le C q_R x^{\delta_0}                \tag{8}
$$
其中 $\delta_0>0$ 来自 [deletion.md (2)](deletion.md#三对互离的源)。确实乘回 $k$ 后加入这条磁腿等于三对互离源的质量按参考根求和。该稿上盖 $C(g_rg_R)^3 k a x^{\delta_0}$ 乘以根数归一因子 $C/(q_r q_R)$ 恰为 $C k q_R x^{\delta_0}$。舍去好盒限制，按 (7) 取平均，
$$
                \mathbb E_\bullet d_D
     \le C a\big(\theta^\beta+\theta^{-2}\phi^\beta
                         +\theta^{-2}\phi^{-2}x^{\delta_0}\big).
$$
先取 $\phi=x^p$，$0<p<\delta_0/4$，再取 $\theta=x^q$，$0<q<\min(p\beta/4,\delta_0/8)$。括号三项都给严格正幂。又 $d_D\le C a$ 由接线补图，证得 (1)。

## 无源几何与符号的积分

由 [current.md (1)–(2)](current.md#删去源分量后的独立图)，给定两枚源分量，余图是双真空，其余类型场的律为两份独立余图自旋的乘积。两源的共同定向可固定，因为两端对类型反号都偶。固定每个 $K$ 后，将两端测试视为两份余图自旋的函数。它们在两层同时翻号下不变。单份两端的联合密度相对边际积为 $1+u$，其中 $|u|\le C d_D$，将任一端翻号后平均所得的偏差至多 $C d_D^2$，由[两组有限图赔率](../finite-thermal.md#两组记录的有限图比较)。两份的密度相乘后，线性项在同端两层同时翻号的平均下均为 $O(d_D^2)$，二次项直接有此界。因此
$$
             |\operatorname{Cov}_D(f,h)|
                  \le C d_D^2\|f\|_\infty\|h\|_\infty .
$$
取平均并使用全协方差公式即为 (2)。

最后，给定 $K$ 后令 $N$ 是余图双真空中同时碰到 $X,Z$ 的完整分量数。按固定次序揭示碰 $X$ 的各完整分量，在首次碰 $Z$ 时暂停。由 [collar.md (2) 证明中所用的双真空接线平方界](collar.md#一段内的误判率)，有 $\Pr(N\ge1\mid K)\le d_D^2$。暂停后未揭图仍为自由删图上的双真空，其两端接线二点至多 $d_D$。故
$$
                   \Pr(N\ge m\mid K)\le d_D^{2m}.
$$
在固定余图无号划分上，非空 Walsh 配对只会使用这些分量。Parseval 及 Cauchy 给出加权绝对和至多
$\mathbf 1_{\{N\ge1\}} e^{bN}\|f\|_\infty\|h\|_\infty$。因 $d_D\le C a$，倍率足够大时条件期望至多 $C_b d_D^2\|f\|_\infty\|h\|_\infty$。从条件总协方差减去非空 Walsh 配对，得到空系数在余图无源几何上的条件协方差，故 (3) 成立。所有无穷外端测试可先取柱函数再按有界收敛或条件期望逼近。
