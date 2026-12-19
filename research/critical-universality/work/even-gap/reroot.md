# 固定两端站对后，两枚标记簇在盒内的重新定位

## 结论

沿用 [anchor.md](anchor.md) 的四站条件化。固定无序站对 $a=\{a_1,a_2\}\subset A$ 和 $b=\{b_1,b_2\}\subset B$，各自两站不同。先独立取均匀立方变换 $g,g'$，在原双副本无号图上条件于 $J_{ga,g'b}$，即两对站分别落在同一对异域实簇上。内端用 $g^{-1}$、外端用 $(g')^{-1}$ 把站对带回给定位置。两端的相对朝向不可读。这正是原 $\nu$ 下给定两个抽样站对的立方轨道后各自选择坐标的概率。以下称为 $\pi$。即使两对站都是短键，各式也有相同常数。记 $x=r/R$，$k$ 是未条件化的原始参考协方差。

在内端选固定大常数 $D$，令 $L=\lfloor Dr\rfloor$。在 $Q_r$ 上按任意概率 $p_z$ 独立选一个平移 $Z=z$。在 $z+Q_L$ 诱导实边图内，取分别含 $a_1,a_2$ 的两枚不同局部簇。把它们的全部站集平移 $-z$ 回 $Q_L$，丢弃次序，记为
$$
                         H=\{C,D'\}.
$$
因此 $Z,H$ 给出了真实内端锚 $a$ 相对两枚簇的位置，锚 $a$ 本身始终固定。允许在 $H$ 里再保留平移回来的整个诱导图的无号记录，包括全部未标记划分、实开边与类型之间的同异关系。不要在 $H$ 中另标哪两站是锚。外端 $V$ 可读 $Q_{R/D}^c$ 内的无号记录和其中 $b$ 所在的两个局部块。各端最简版本都**只读两枚局部标记簇的占据站集**。

定义合法平移及其抽样核
$$
 \begin{split}
 {\cal A}(H)&=\{u\in Q_r:a_1-u,\ a_2-u
                              \text{ 分别落在 }C,D'\text{ 上，允许互换}\},\\
   K_H(u)&=\frac{p_u\mathbf1_{{\cal A}(H)}(u)}
                         {\sum_{v\in{\cal A}(H)}p_v}.
 \end{split}
$$
分母几乎必正。取 $\Delta$ 为磁维数。对每个 $3<q<2+2\Delta$，
$$
 \boxed{\qquad
      k\,\|\mathcal L_\pi(Z,H,V)-K_H\,\mathcal L_\pi(H,V)\|_{\rm var}
                         \le C_q x^q .
 \qquad}                                                          \tag{1}
$$
右边第二份概率的含义是先保留实际的 $H,V$，再在合法位置重抽锚的相对位置。变差取总质量。常数与 $a,b,p$ 及读数精度无关，只依赖 $q$、固定几何和下面引用的最近邻输入。要求 $r,R/r$ 大于相应常数。特别地，换成真实条件分布 $K_H^{\rm true}=\mathcal L_\pi(Z\mid H)$，(1) 仍成立，右侧乘二。确实先对 (1) 忘掉 $V$，再按 $H$ 补上真实的外端条件律，用三角不等式即可。

这个自由度可以达到宏观大小。若 $p$ 在 $Q_r$ 上均匀，按 $K_H$ 条件独立重抽 $Z'$，则对 $1\le s\le r$ 有
$$
       \Pr_\pi(|Z-Z'|_\infty\le s)\le C(s/r)^\alpha,\qquad
          \Pr_\pi(\#{\cal A}(H)\le n)\le C n/(r^3 h_a),            \tag{2}
$$
其中 $\alpha>1/2$ 为 [proof.md](proof.md#标记与使用的输入) 的磁单臂上幂，
$h_a=g_{\delta}^2P(\delta,100r)$，$\delta=|a_1-a_2|_\infty$。有 $r^3h_a\gtrsim r^{2\alpha}$。故严格界并非只消去格步以内的移动。

(1) 还可直接作为作用在实际站集上的估计。把 $H$ 中两块平移 $Z$ 后，取它们在固定 $Q_{(D-2)r}$ 中的占据，与用 $Z'$ 平移后的占据相比较。两种记录各与 $V$ 配对的联合律之差乘 $k$ 仍有 (1) 的上盖。两次占据都使用原来的局部连通判定，限制到小盒后不重新拆块。在这两份图中 $a_1,a_2$ 均属于指定的两块。此项比较没有声明给定锚后，**除平移以外的整个形状**也已退相关。

## 双副本平移差的预报

记 $\mathscr C$ 为立方群平均，$\tau_z$ 为两份自旋的同时平移。用到 [bootstrap.md (21)–(26)](../bootstrap.md#最近邻的局部函数商)、[translation.md (3)](translation.md#证明) 及 [norm.md](norm.md) 的球面输入。先平均所有局部取边随机数。设 $X$ 属于
$$
   \operatorname{span}\{\mathscr C(\tau_z F-F):
               F\text{ 为两份自旋分别翻号偶的局部函数}\}.
$$
设 $X$ 支在两份自旋的同一个半径 $l$ 的离散球面上，或者是上述生成元之和支在球内再向球面作的预测。为避免球面形状的区别，下文所用球面为最近邻欧氏球外边界 $\Sigma_l$。对 $l'\gg l\gg1$，
$$
 \left\|\mathbb E[X\mid \Sigma_{l'}^{(1)},\Sigma_{l'}^{(2)}]\right\|_2
                    \le C_q(l/l')^q\|X\|_2 .                        \tag{3}
$$
这里右端只用球面上的实际范数，与球面预测前各项的系数及范数无关。

先把 $X$ 作真空分解。总均值为零，单份项为给定一份后对另一份求均值。求均值与平移、立方群及两份独立的球面预测交换。单份项因而是 [translation.md](translation.md) 的平移差或其球面预测。后者与预测前在所有充分远处的条件期望相同，所以在相应局部函数商中仍为零。由该稿 (3)，单份项给出所需幂。这里若 $q$ 落在谱上，可在 $q$ 与 $2+2\Delta$ 之间取非谱点再用更强的幂。

剩下的双份项在两份居中偶函数空间的张量积中。令 $e>2\Delta$ 为最低正偶能量，取非谱点
$$
             \max(e,q-e)<h<2,\qquad 0<\epsilon<h+e-q .
$$
存在这样的 $h$，因为 $e<2$ 且 $q<2+2\Delta$。在单份全偶去真空空间取截止 $h$ 的局部函数商，写 $J$ 为商映射。其格平移表示恒为恒等。确实按 [bootstrap.md (26)](../bootstrap.md#平移表示没有格点振荡)，这是矩阵多项式，次数至多 $\lfloor h-e\rfloor=0$。因此双份项经 $J\otimes J$ 后为零。对每个平移差在有限支撑上展开成简单张量即可验证，立方转动只把同时平移换为另一同时平移。预测到球面仍保持该结论，因为单份投影在这个商上不改类。

记 $H_l$ 为单份 $\Sigma_l$ 的居中偶函数空间，$K_l=\ker J|_{H_l}$。于是双份项正交分解在
$$
      (K_l\otimes H_l)\ \oplus\ (K_l^\perp\otimes K_l).
$$
这是因为 $J$ 在 $K_l^\perp$ 上单射，且格球面是有限集。向 $\Sigma_{l'}$ 的单份传递在 $K_l$ 上的范数至多 $C_h(l/l')^h$，由 [translation.md (3)](translation.md#证明) 的零类估计。其证明在任意非谱截止都适用，取低层的最后能量严格小于 $h$，图上最小伸长严格大于 $B^{-h}$，正交残差收缩至多 $B^{-h}$，从起始带向后求和即可。在整个 $H_l$ 上的范数至多 $C_\epsilon(l/l')^{e-\epsilon}$，由固定倍率单步上极限与合成。两份传递是张量积，故两项各有 $h+e-\epsilon>q$ 的上幂。这证明 (3)，没有假设两个非常数偶能量的和已超过三。


## 换锚产生逐记录的恒等式

用 [anchor.md (2)–(3)](anchor.md#逐对撤去小概率) 的
$$
  W_a=(\sigma_{a_1}\sigma_{a_2}-\tau_{a_1}\tau_{a_2})/\sqrt2,\qquad
  A=\mathscr C W_a/h_a,\quad B=\mathscr C W_b/h_b,\qquad
  m=\mathbb E[AB]\asymp P(r,R)\asymp k ,
$$
$h_b$ 用外端自身尺度定义。立方平均分别对两端作。外端取任意有限分箱指标 $v_\lambda$，内端对每一分箱取任意 $|t_\lambda(z,H)|\le1$。置
$$
       t_\lambda^\circ(z,H)=t_\lambda(z,H)
                          -\sum_u K_H(u)t_\lambda(u,H).
$$
对零分母的记录可置零。对于 $c=a-z$，用 $H_c$ 表示在未平移的 $Q_L$ 内以 $c$ 为锚取的盒记录。若 $c$ 的两站局部相连，置该项为零，因 $W_c=0$。定义
$$
    F_{z,\lambda}=h_a^{-1}W_{a-z} t_\lambda^\circ(z,H_{a-z}) .
$$
关键是对原始双副本及开边，逐记录有
$$
                          \sum_z p_z F_{z,\lambda}=0 .               \tag{4}
$$
按两站所属的无序局部块对分组。两块同域时各项均为零。两块异域时，无论哪两站被选，$W_{a-z}$ 总是同一对簇号的乘积乘 $\sqrt2$。这组中给出的 $H_{a-z}$ 也相同，组内允许的平移恰是 $\mathcal A(H)$。故加权和由 $t_\lambda^\circ$ 的定义严格消失。即使其它块或这两块的外部接线有变化，(4) 也不改变。若只读占据集而忘记其它块，这个证明同样成立。

取移回实际锚的有号读数
$$
 \begin{split}
      X_\lambda&=\mathscr C\sum_z p_z \tau_z F_{z,\lambda}
           =\mathscr C\sum_z p_z(\tau_z F_{z,\lambda}-F_{z,\lambda}),\\
      Y_\lambda&=\mathscr C(W_b v_\lambda)/h_b .
 \end{split}
$$
这里 $\tau_z$ 把读数内的每个站和每条边移到加 $z$ 的位置。各 $F_{z,\lambda}$ 对两份分别翻号都不变。先在给定自旋后平均独立取边随机数，保持 (4) 所给的平移差表示。内外区域相隔，分别平均不改乘积期望。由 [anchor.md (3)](anchor.md#逐对撤去小概率)，
$$
     m\sum_\lambda\mathbb E_\pi[
         t_\lambda^\circ(Z,H) v_\lambda(V)]
               =\sum_\lambda\mathbb E[X_\lambda Y_\lambda].        \tag{5}
$$

取固定 $D_1\gg D$，对两端向欧氏半径 $l=D_1r,l'=R/D_1$ 的双份格球面投影，记为 $\widetilde X_\lambda,\widetilde Y_\lambda$。有
$$
          \sup_\lambda\|\widetilde X_\lambda\|_2\le C,\qquad
                 \sum_\lambda\|\widetilde Y_\lambda\|_2\le C .      \tag{6}
$$
外端正是 [anchor.md 的分箱上盖](anchor.md#分箱上盖与热投影下盖)。内端详细说明归一化。将移回实际锚的各项与球面测试配对。给定全图类型及开边后，内端因子除 $W_a$ 外只读无号资料。两锚站都须沿异域实边接到预测球面才可能有贡献，否则自由翻转不到壁的那一枚簇号。取两根从第一站为心走出半径 $20r$ 为必要事件，按 [finite-thermal.md (1)](../finite-thermal.md#记号与结论) 概率至多 $C h_a$。由有界性 $|t_\lambda^\circ|\le2$ 和必要事件与球面的分离密度上盖，得到归一化后的投影上确界至多常数。对 $z$ 和立方群取平均仍成立。外端如要逐项核对，只须按 [infinite.md (4)](infinite.md#留在原律的两端向量) 保留外端分箱指标与外端臂事件一起分离，先取每个投影的上确界再求和。给定站对的概率可以任意小。

最近邻分隔保持 (5) 的配对。将 (3) 用于 $\widetilde X_\lambda$，再用 (6)，得 (5) 右边绝对值至多 $C_q x^q$。因 $m\asymp k$，对任意分箱和联合测试取上确界即为 (1)。无限外区先取有限柱分箱，按两份有限测度之和的柱集逼近取极限。


## 合法位置的数量及宏观分开

以下 $p$ 为均匀律。所有距离取最大范数。写 $N_r=\#Q_r$。在固定的 $Q_L$ 内，把既碰 $Q_{5r}$ 又碰壁的分量称为活跃。取 $D$ 充分大，由 [finite-rank.md (28)](../finite-rank.md#分割集计数)，活跃数有统一二阶矩。对每一对异域活跃分量 $C,D'$，仍写 $H$ 为相应记录，$n_H=\#\mathcal A(H)$。对任意非负有界 $F(z,H)$，
$$
 \mathbb E_\pi F(Z,H)\le
     \frac{C}{N_r h_a}\mathbb E\!
       \sum_{\{C,D'\}\ {\rm 异域活跃}}\ \sum_{z\in\mathcal A(H)} F(z,H).
                                                                    \tag{7}
$$
右侧是未条件化的原格期望。证明时固定 $z$，如 (6) 把内端 $W_aF/h_a$ 向 $D_1r$ 球面预测。必要事件改取两锚的分量均到达平移盒自身的壁。保留 $F$ 和该事件共同作分离，得到二次范数至多
$C h_a^{-1}\mathbb E[F\,\mathbf1_{\rm 两块活跃且异域}]$。外端常数读数的投影范数至多常数，壁间双份传递在交换变号、分别翻号偶、立方不变扇区的范数至多 $C P(r,R)$，见 [radial.md (5) 之前](radial.md#有限远键下的上盖)。除以 $m$ 即消去此因子。最后在右侧按原律平移回同一个 $Q_L$ 并求和，证得 (7)。这里直接对无号记录读数作估计，不先把局部各簇赋色改成条件独立。

以 $F=\mathbf1_{\{n_H\le n\}}$ 用 (7) 和活跃数二阶矩，得到 (2) 的第二式。由 [finite-thermal.md (18)](../finite-thermal.md#随机孔与全尺度的改进下界) 及 [proof.md](proof.md#标记与使用的输入)，
$$
       P(u,v)\gtrsim(u/v)^\beta,\quad \beta=3-2\alpha,\qquad
       h_a\gtrsim \delta^{-2\gamma}(\delta/r)^\beta
                  \gtrsim r^{-\beta}.
$$
这里 $\gamma<3/4$，$\beta>2\gamma$，且 $\delta\le8r$；固定倍率用常数比较。

为证 (2) 余下一式，先证
$$
 \mathbb E \sum_H \#\{z,z'\in\mathcal A(H):|z-z'|\le s\}
              \le C(N_r h_a)^2(s/r)^{2\alpha},                     \tag{8}
$$
求和仍只对异域活跃对。对给定 $z,z'$，$H$ 若存在必唯一。置 $u=|z-z'|\vee1$，位移向量 $v=a_2-a_1$。记 $E_{z,z'}$ 为同时合法且活跃的事件。所用上界皆由 [finite-thermal.md (1)、(6)、(15)](../finite-thermal.md) 的两根异域臂、无根双贯穿、单臂界及分离记录密度上盖给出。取大固定数 $K$，以下各处固定倍率扩大和缩小的代价均吸入常数。

* 若 $u\ge K\delta$，在两对根各自周围先走到 $u/10$，再在包住两对根的半径 $K_1u$ 以外要求异域双贯穿到 $r$ 量级。$K_1$ 是固定大数，最后一段无足够空间时省去。两根小盒和后段相互分离，必要事件的联合率至多
  $$
      C (g_\delta^2P(\delta,u))^2 P(u,100r)
          \le C h_a^2 (r/u)^\beta .
  $$
  分离时可将 $1/10$ 进一步减小并相应增大 $K$。这一步不要求两小盒内走出的四条路在盒外仍为四条不同的路。
* 若 $u\le\delta/K$，四根分为两个近对，每对间距 $u$（重合时取一）。各近对先付两个长 $c u$ 的单站臂，再从半径 $K_1u$ 的盒子付一次单臂到 $c\delta$。最后两近对之外仍需异域双贯穿。取 $c$ 充分小，$K$ 充分大，可留足分离倍率；有界的 $u$ 用常数调整，重合时只保留一次单站出臂。得到
  $$
       \Pr(E_{z,z'})\le C g_u^4(g_\delta/g_u)^2P(\delta,100r)
              \le C h_a^2(r/u)^\beta .
  $$
  末步用 $2\gamma<\beta$ 和 $P$ 下盖。
* 若 $\delta/K<u<K\delta$，吸收 $\delta$ 有界的情形。唯一可能很近的一对来自不同平移的交叉端点，因为 $\pm v$ 相距 $2\delta$。置
  $$
               w=1\vee\min(\delta, |z-z'-v|,|z-z'+v|).
  $$
  其余两站各付 $g_\delta$，近对付 $g_w^2(g_\delta/g_w)$，再付异域双贯穿。若 $w$ 与 $\delta$ 可比，直接用四个相隔固定距离比例的单站小盒。若 $w\ll\delta$，先给近对各站长 $c w$ 的臂，再从半径 $K_1 w$ 的盒子走到 $c\delta$，重合时只付 $C g_\delta$。都得到
  $$
       \Pr(E_{z,z'})\le C g_\delta^3g_w P(\delta,100r)
          \le C h_a^2(r/\delta)^\beta (\delta/w)^\gamma .
  $$
  固定 $z$，按到 $z\pm v$ 的距离分层，因 $\gamma<3$，这一档 $(\delta/w)^\gamma$ 对 $z'$ 的总和至多 $C_K\delta^3$。该档出现时 $\delta\le Ks$。

上述所有末段从远大于根组直径的盒子开始。若根组直径已是 $r$ 的固定比例，末段的上盖本身与一可比。对前两种情形固定 $z$ 后，按 $u\le s$ 的二幂层相加，得到 $C h_a^2r^\beta s^{3-\beta}$。第三种给同一上界。再对 $z$ 求和，$N_r\asymp r^3$，即 (8)。

现在取任意 $0<\lambda\le1$。在 $n_H\le\lambda N_r h_a$ 时直接付 $C\lambda$。其余记录上把 (7) 用于
$$
      F(z,H)=\mathbf1_{\{n_H>\lambda N_r h_a\}}
           \frac{\#\{z'\in\mathcal A(H):|z-z'|\le s\}}{n_H}.
$$
由 (8) 得 $C\lambda^{-1}(s/r)^{2\alpha}$。取 $\lambda=(s/r)^\alpha$ 即得 (2) 的第一式。特别地，某个固定的 $c_0>0$ 使重抽平移以至少一半概率移动不小于 $c_0r$。

## 仍缺的估计

(1) 消去的是在**同一形状的所有合法定位之间**的选择。它允许外端任意精细的读数，并且即使锚站对的间距只有一格也不损失幂。该式尚未控制不同形状 $H$ 之间的分布如何依赖外端。完整形状若保留类型记录，在固定锚下仍能传递第二能级，见 [anchor.md](anchor.md)。若只读两枚局部标记簇的站集，本节不给出该剩余相关的下界或严格跨三的上界。
