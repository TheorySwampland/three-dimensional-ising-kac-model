# 两枚无序站集的稳定反演和严格跨三的二次校正

## 结论

设 $x=r/R$。用 [mesh.md (1)](mesh.md#结果) 的几何与输入，以 $U,V$ 记两端各自从两枚标记簇均匀抽站后，在本参考带诱导图内所得两个块的无序站集。保留实际坐标的联合律写作 $\pi^*$，两端独立模去立方群后的联合律写作 $\pi$。均忘掉抽样站、类型、边及其它块。另给 $k$ 及两端单独的自旋律。记
$$
                S(f,h)=K(f,h)-K(f,h_0)K(f_0,h)/k.
$$
下文的 $f,h$ 只读题设 $Q_r,Q_R^c$，均翻号偶，按原律一次范数计。

* **有实际坐标时**，由 $\pi^*$ 可以精确反演 $S(f,h)$，不要求 $f,h$ 空间对称，也不使用共形谱。存在仅由单端标定的权 $D_A,D_B\ge1$，两者边际期望及乘积期望均有固定上界。在以 $D_A D_B$ 加权的变差下，反演的稳定常数至多为 $C k\|f\|_1\|h\|_1$，见 (11)。该结论消去 [annulus.md (7)](annulus.md#两张薄壁与所有自旋读数) 对整个支撑直接容斥时的指数代价。
* **模去两端立方群时**，设 $f,h$ 也立方不变。仅用 $\pi$ 的联合表作一次二次多项式计算，得到下面的 $\mathcal B_2(f,h)$，满足
  $$
     \boxed{\quad
        |S(f,h)-\mathcal B_2(f,h)|
              \le C_\epsilon\big(k^3+x^{4-\epsilon}\big)
                                    \|f\|_1\|h\|_1 .\quad}          \tag{1}
  $$
  迭代到收敛可去掉 $k^3$。这里另用最近邻单份偶空间中非立方不变部分的谱底至少二，以及格球面逼近。由 $k\le C_\delta x^{e-\delta}$、$e>2\Delta>1$，(1) 的**误差已严格跨三**。没有用关于 $E_2$ 的下界。未能证明的是 $\mathcal B_2$ 自身跨三。

实际坐标时也可用相同二次式，误差只需 $Ck^3$。下文所有常数适用于充分大 $r,R/r$，可依赖模型输入、固定几何和标明的小指数，不依赖测试、壁图样、路径长度和两端表长。

## 只需一次转向的路径

在内端取 [mesh.md](mesh.md#从壁到两站集) 的壁 $S_A$，外端同理取 $S_B$ 或 [shell.md](shell.md) 的方壁。每个有向壁图样 $s$ 和相应的容斥子集 $J$ 给出一条路径 $\gamma$。下面详列需用的性质。写 $\mu$ 为原单份自旋律，$X_a,Y_b$ 为 [occupancy.md (3)](occupancy.md#先给出上盖) 的带号列。单份读数的外积取
$$
                 u\wedge v=(u(\sigma)v(\tau)-v(\sigma)u(\tau))/\sqrt2 .
$$
一条内路径的顶点 $u_0,\ldots,u_m$ 是在 $A$ 内的概率归一偶指标，$u_0=1$。先沿连通增站链，从单站逐步走到删孔后站集 $T_J$ 的常号指标，每步均以自身概率归一。最后一步从这个常号指标走到这张站集的两色指定图样指标，也模整体翻号并归一。由 [annulus.md (2)–(3)](annulus.md#每次加一站) 和 [repair.md (3)–(4)](repair.md#删除任意例外站)，存在非负站集读数 $a_i$ 使
$$
      X_{a_i}=\epsilon_i u_i\wedge u_{i-1},\qquad
      \epsilon_i=1\ (i<m),\quad \epsilon_m=-1,\qquad
                        \sum_i\pi_U^*a_i\le C.                    \tag{2}
$$
先不作旋转平均。最后一步负号来自常号指标在外积的第一位。前面全部步长的均值之和由单份配对望远镜得到，最后一项的均值单独有界。外端路径 $\lambda$ 的记号用 $v_0,\ldots,v_n,b_j,\epsilon'_j$。

内端路径系数为
$$
     c_f(\gamma)=\mu(f\mathbf1_{\{\sigma_{S_A}=s\}})\,c_{s,J},
$$
其中 $c_{s,J}$ 为复原改号站的容斥系数。外端系数记为 $d_h(\lambda)$。由 [mesh.md (3)](mesh.md#例外站的所有指数矩) 及该稿末段，
$$
 \sum_\gamma |c_f(\gamma)|\le C\|f\|_1,\qquad
 \sum_\lambda |d_h(\lambda)|\le C\|h\|_1,\qquad
 S(f,h)=\sum_{\gamma,\lambda} c_f(\gamma)d_h(\lambda)S(u_m,v_n).
                                                                    \tag{3}
$$
最后一式用两壁分隔。将 $u_m$ 先按容斥求和就是复原后整个图样，预测到远侧只剩原壁图样，两个朝向合并给 $f$ 的预测。常数被 $S$ 消去。外端同理。若原测试立方不变，可在最后一式分别旋转两条路径后平均。

还有同时适用于所有 $f$ 的非负系数
$$
     c_*(\gamma)=\mu(\sigma_{S_A}=s)|c_{s,J}|,\qquad
     \sum_\gamma c_*(\gamma)\le C,\qquad
                     |c_f(\gamma)|\le C\|f\|_1 c_*(\gamma).       \tag{4}
$$
最后一个不等式用固定比例分离密度界，见 [bootstrap.md 引理二](../bootstrap.md)。外端亦然。因而可取
$$
        D_A=1+\sum_\gamma c_*(\gamma)\sum_i a_i,\qquad
        D_B=1+\sum_\lambda d_*(\lambda)\sum_j b_j .
$$
在立方商上分别先对 $a_i,b_j$ 平均。边际期望有界由 (2)–(4)，乘积期望有界由 [uniform.md (1)](uniform.md#四组权) 与常数读数比较。下面的反演在每对路径上进行，最后才用 (3) 求和。

## 两条路径上的方程

写 $Q_{ij}=\mu(u_i v_j)$，$Z=Q-1$。轴上 $Z=0$。取
$$
  \alpha_i=\epsilon_i\pi_U^*(a_i),\qquad
  \beta_j=\epsilon'_j\pi_V^*(b_j),\qquad
  T_{ij}= k\epsilon_i\epsilon'_j\pi^*(a_i b_j).
$$
以下的 $T$ 是路径上的二维数组。由 (2) 和两份独立，
$$
  T_{ij}=Q_{i-1,j-1}Q_{ij}-Q_{i-1,j}Q_{i,j-1},\qquad
  \begin{cases}
     K(u_i,h_0)=k\sum_{p\le i}\alpha_p,\\
     K(f_0,v_j)=k\sum_{q\le j}\beta_q .
  \end{cases}                                                       \tag{5}
$$
令 $\partial$ 是两方向各一次的向后混合差分，$\mathcal I$ 是从 $(1,1)$ 起的矩形前缀和，在轴上取零。令 $z=\partial Z$。对数组 $z,w$ 置 $Z=\mathcal I z,W=\mathcal I w$，定义
$$
  N(z,w)_{ij}
     =Z_{i-1,j-1} w_{ij}
          -\left(\sum_{q<j}z_{iq}\right)
           \left(\sum_{p<i}w_{pj}\right).
$$
于是
$$
    T=z+N(z,z),\qquad
    \|N(z,w)\|_{\ell^1}\le 2\|z\|_{\ell^1}\|w\|_{\ell^1}.          \tag{6}
$$
第一式展开邻格行列式即可。第二式对首项用 $|Z|\le\|z\|_{\ell^1}$，对次项将行前缀、列前缀分别放大为该行、该列的绝对和，再求和。每个乘积只付一次，与格子数无关。

参考表为 $z_0=k\alpha\otimes\beta$。它是秩一，$N(z_0,z_0)=0$，且
$$
             S(u_m,v_n)=\sum_{ij}(z-z_0)_{ij}.                    \tag{7}
$$
这里 $T-z_0$ 正是 $k$ 乘以两端有号增量的协方差表。

## 小解唯一且无表长损失

由正读数及 [uniform.md (1)](uniform.md#四组权)，
$$
     \|T\|_{\ell^1}
       \le C k\left(\sum_i\pi_U^* a_i\right)
                 \left(\sum_j\pi_V^* b_j\right)\le C_* k.
$$
$z_0$ 有同样上盖。取 $C_*$ 足够大。$k$ 充分小时，映射 $z\mapsto T-N(z,z)$ 在 $\ell^1$ 半径 $2C_* k$ 的闭球中是严格压缩，压缩系数至多 $8C_* k$。所得解给出的 $1+\mathcal I z$ 处处大于 $1/2$。它确实是原表，因为给定两轴为一，(5) 在每个新格用左上角作分母，按 $i+j$ 递增至多有一个各项均正的解。原表也严格正，有限自旋图样在两端同时发生有正概率。这一步避免预设原表的总混合变差很小。

于是对任意两张满足上述小量界的输入表，
$$
       \|z(T)-z(T')\|_{\ell^1}
                 \le (1-8C_*k)^{-1}\|T-T'\|_{\ell^1} .            \tag{8}
$$
取 $z^{[1]}=T$，第二次近似 $z^{[2]}=T-N(T,T)$，由 (6) 得
$$
                   \|z^{[2]}-z(T)\|_{\ell^1}\le C k^3 .           \tag{9}
$$
因此在实际坐标上，(7) 给出原格精确反演。以下式子即所称的二次计算
$$
       \mathcal B_2(f,h)=\sum_{\gamma,\lambda} c_f(\gamma)d_h(\lambda)
                 \sum_{ij}\big[T-N(T,T)-z_0\big]_{ij}.             \tag{10}
$$
$T$ 是联合表的线性函数，$z_0$ 用两个边际的乘积，故 (10) 的次数至多二。用 $z(T)$ 代替 $T-N(T,T)$ 记为 $\mathcal B_\infty$。

精确说明稳定性。固定上述单端标定和 $k$，把输入联合律换成 $\tilde\pi$，要求每对路径的表仍满足 $\|\tilde T\|_{\ell^1}\le C_*k$ 以及两端各自的 (2) 均值和界。令 $\delta=\pi^*-\tilde\pi$，则
$$
 \begin{split}
   |\mathcal B_\infty(\pi^*)-\mathcal B_\infty(\tilde\pi)|
      \le C k\|f\|_1\|h\|_1\bigg(&\int D_A D_B\,d|\delta|
           +\int D_A\,d|\delta_U|+\int D_B\,d|\delta_V|\bigg).
 \end{split}                                                       \tag{11}
$$
对 $T$ 项用 (8) 后对路径按 (4) 绝对求和，得到第一项。对两个边际乘积作一次望远镜分解，再用 (2) 得后两项。因 $D_A,D_B\ge1$，后两项亦由第一项控制。$\mathcal B_2$ 同理。特别可取 $\tilde\pi=\pi_U^*\otimes\pi_V^*$，对应的答案为零。权的均值上盖没有给出它对无权变差的稳定性。


## 忘掉立方朝向的误差为何已经跨三

现在两端独立作立方平均，用 $\bar a_i,\bar b_j$ 换掉 (5) 中读数，改用 $\pi$。此时的 $T$ 是两条路径各自独立作立方变换后得到的 $T^{g,g'}$ 的平均 $\bar T$，$z_0$ 不变。目标却是解 $z^{g,g'}$ 的平均 $\bar z$。需要估计解与平均交换的误差。

由 [relative.md (8)–(9)](relative.md#符号平均后的两次严格增益)，在两端之间固定比例球面上，$X_{a_i},Y_{b_j}$ 的预测二次范数至多 $C\pi_U^*a_i,C\pi_V^*b_j$。两列分别在两份自旋上翻号偶。去掉共同立方不变投影后，张量积中至少有一份处于单份立方不变空间的正交补。确实两份各自立方不变的张量积已在共同不变投影内，另外三个正交分块均由传递保持。在该单份补空间中，非零自旋及反演奇的下界给出谱底至少二，固定倍率逼近和合成给传递范数 $C_\xi x^{2-\xi}$。另一份只用收缩。共同不变投影与补空间的交叉项严格为零。因此
$$
 \begin{split}
     |T^{g,g'}_{ij}-\bar T_{ij}|
        &\le C_\xi x^{2-\xi}\,(\pi_U^*a_i)(\pi_V^*b_j),\\
     \|T^{g,g'}-\bar T\|_{\ell^1}
        &\le C_\xi x^{2-\xi}.
 \end{split}                                                       \tag{12}
$$
不能先逐格忽略小图样的概率再对所有格求和。正的路径增量使 (12) 可求和，最后的反向边只贡献一步。

由 (8)，$w^{g,g'}=z^{g,g'}-\bar z$ 满足 $\|w^{g,g'}\|_{\ell^1}\le C_\xi x^{2-\xi}$。对 (6) 求平均，交叉项因 $\overline{w}=0$ 消失，得
$$
    \bar T=\bar z+N(\bar z,\bar z)
                    +\overline{N(w^{g,g'},w^{g,g'})}.
$$
末项的 $\ell^1$ 范数至多 $C_\xi x^{4-2\xi}$。$\bar z$ 仍在上述小球内，故与 $z(\bar T)$ 相减并吸收压缩系数得
$$
                 \|\bar z-z(\bar T)\|_{\ell^1}
                             \le C_\epsilon x^{4-\epsilon}.        \tag{13}
$$
以 $\bar T$ 作 (10) 的输入，应用 (3)、(7)、(9)、(13)，即证 (1)。若用 $\mathcal B_\infty$，只剩 (13)。在立方商上 (11) 仍适用于两个算法的输出。以上完全不要求单份第二能量的可见性或单重性。

## 剩下哪一项

还可把 (10) 化为对一张有号表的检验。令 $C_{\gamma,\lambda}=\bar T-z_0$，即
$$
         (C_{\gamma,\lambda})_{ij}
           =k\epsilon_i\epsilon'_j
                     \operatorname{Cov}_\pi(\bar a_i,\bar b_j).
$$
二次式括号中的表为
$$
        C_{\gamma,\lambda}
        -N(z_0,C_{\gamma,\lambda})-N(C_{\gamma,\lambda},z_0)
        -N(C_{\gamma,\lambda},C_{\gamma,\lambda}).
$$
其中后二次型校正的三个项的范数和至多 $C k\|C_{\gamma,\lambda}\|_{\ell^1}$。这给出另一条直接充分条件。对两端随机取壁图样，按 (4) 作绝对容斥加权。只要能证
$$
      \sum_{\gamma,\lambda} c_*(\gamma)d_*(\lambda)
                   \|C_{\gamma,\lambda}\|_{\ell^1}
                       \le C x^{3+\eta}                           \tag{14}
$$
就能推出原题的严格幂。反过来，由 [uniform.md (2)](uniform.md#四组权) 的相对上盖，左侧至多 $C\mathcal S$。由 (1)、(4)、(6) 及 [norm.md (1)](norm.md#结论)，在 $E_2\le3$ 时它还至少是 $c\mathcal S$。所以在三次等号处，(14) 左侧无法靠误差项的消去变成小阶。当前缺口是路径增量间的**有号协方差**如何在忘掉朝向后继续衰减。算法控制了非线性反演的放大，未给出该上盖。
