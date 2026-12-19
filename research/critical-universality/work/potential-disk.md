# 圆盘端值的连续表示与两份真空的相对熵

这里的 $c(Q)$ 取文献 [1] 式 (3.17)–(3.21) 中势的平稳窗端值。以下从一枚端点的闭环估计出发，给出它在这枚场的完成平面网上的绝对读法。再给一个共形几何的单侧界，及两枚不同端点的比较式。更换临界核时尚缺比较式右端的符号。

## 结论与输入

设 $Q$ 是从临界格子的一列平稳窗取得的共形场。按同一长度和磁化单位作比较。其平面网记为 $\mathcal A_Q$。对正距离的两片用真空互信息 $I_Q$。对有条件片 $B$ 的读数，用
$$
  I_Q(A:C\mid B)
    =\sup_{F\subset\mathcal A_Q(A)}
      \{I_Q(F:\mathcal A_Q(B)\vee\mathcal A_Q(C))
                  - I_Q(F:\mathcal A_Q(B))\},
$$
其中 $F$ 遍历有限矩阵因子。每一差都有限。采用 [1] 的真空、紧内矩阵逼近、缝可去、外对偶及条件互信息链式前提。下述全是单个端点的输入，不要求两个不同的极限磁律已可比较。

* 在此平稳窗列上有 [1] 的两次四弧修补及物理试验的换元，确切调用 $\mathrm{AngularProbe.rebase}$、$\mathrm{LocalLimit.realize}$、$\mathrm{LoopTrace.error}$。还要有闭环上两项正距读数及九项条件读数的传递与一致可积性，即 $\mathrm{contact\_limit\_of\_subsequence}$ 所用的 $\mathrm{contactCuts}$ 及 $\mathrm{contactBound}$。
* 要有同一列的 $\mathrm{FixedArmLimit}$、$\mathrm{RetainedLimit}$ 和横越单位圆盘的 $\mathrm{UnitAcross}$，以及下文列出的内弧估计。这些在 [1] 的最近邻论证中由 $\mathrm{fixed\_arms}$、$\mathrm{physical\_collar}$、$\mathrm{front\_limit}$、$\mathrm{linear\_limit}$、$\mathrm{integral\_order}$、$\mathrm{integral\_shrink}$ 及相应几何计算给出。应用到一族有限程模型时，应以该族实际平稳窗上的同名估计为前提。仅有一张面的分布弱收敛并不足够。

在这些前提下，存在仅由该平面网计算的 $\mathcal J_Q$ 及 $\mathcal P_Q$，使
$$
                \boxed{\quad 2c(Q)=\mathcal J_Q-\mathcal P_Q,\qquad
                        0\le\mathcal P_Q<\infty .\quad}               \tag{1}
$$
$\mathcal J_Q$ 是有界角下的真空互信息和条件互信息的有号和。$\mathcal P_Q$ 由具有正角间隔的短臂条件互信息的一阶商给出。这样就可在给定一枚极限场后计算 (1)，不用指定一对同场的实现来解释差值。结论也给出在上述输入下单一平稳窗列上端值的存在性。

### 几何和常数

取 [1] 的 $\mathrm{Centered}$ 试验，取支于零附近的光滑概率密度 $\varphi$，用同一 $\varphi$ 取独立的两个对数半径偏移，中心分别为 $\log3,0$。设外、内半径为 $b,a$，密度及几何量为
$$
 p(b,a)=\frac{\varphi(\log b-\log 3)\varphi(\log a)}{ba},
 \qquad r=(b-a)/2,\quad D=(b+a)/2,\quad d=D/r,\quad W=16D p(b,a).
$$
记 $\Lambda=[23/8,25/8]\times[7/8,9/8]$，取 $\varphi$ 足够集中使 $p$ 支于 $\Lambda$ 内且可用两次修补。故 $3/2\le d\le3$。定义 $\sigma=\pi/8$，用 $T_{\theta,\theta'}$ 表圆心沿半径 $D$ 圆周从 $\theta$ 到 $\theta'$ 扫过的半径 $r$ 开盘之并，角度可跨越 $2\pi$。取
$$
 U=T_{0,4\sigma},\quad V=T_{8\sigma,12\sigma},\quad
 L_1=T_{0,12\sigma},\quad L_2=T_{8\sigma,20\sigma}.
$$
两短管正距分离，长管之交为两短管之并，忽略可去的缝。外盘和内盘中心均在原点，记为 $D_b,D_a$。令
$$
\begin{aligned}
 \Gamma_Q(E,F)&=I_Q(E\setminus\bar F:F\setminus\bar E\mid E\cap F),\\
 J_Q(b,a)&= I_Q(U:V)+I_Q(\mathcal A_Q(D_a):\mathcal A_Q(D_b)')
      -\Gamma_Q(L_1,L_2)\\
     &\hspace{7mm} -2\sum_{j=4}^{11}(12-j)
                  \Gamma_Q(T_{0,j\sigma},T_{\sigma,(j+1)\sigma}),\\
 \mathcal J_Q&=\int_\Lambda J_Q(b,a)\,p(b,a)\,db\,da .
                                                                    \tag{2}
\end{aligned}
$$
环的外侧在此取大盘代数的整个交换子。角系数来自记 $S_j$ 为长 $j\sigma$ 扫管的格熵后作的恒等式
$$
 2(S_{12}-S_4)=16(S_4-S_3)
            -2\sum_{j=4}^{11}(12-j)(2S_j-S_{j-1}-S_{j+1}).
$$
再用长管的交、并及纯性，即是 $\mathrm{LoopEntropy.disk\_sum}$。以同一平面真空计算 (2) 的极限时，角度和半径的例外集通过先固定长宽比、再用 Lebesgue 密度平均排除。

以下把活动盘化为复平面的单位开盘 $B$，用 $B(z,r')$ 表小盘。设
$$
\begin{aligned}
 z_d(\theta)&=-d\sin\theta+i d(1-\cos\theta),\qquad
       g_x(z)=(z+x)/(1+xz),\\
 E_{d,\psi}&=\bigcup_{0\le\theta\le\psi}B(z_d(\theta),1)\setminus\bar B,\\
 A_{d,k,l}&=\bigcup_{0\le s\le l} B(z_d(-s/d),1+ks)\setminus\bar B,\\
 F_Q(x,k,h)&=\int_\Lambda\int_{3\sigma}^{4\sigma}
     I_Q(A_{d,k,h W/r}:g_{-x}E_{d,\psi}\mid B)\,d\psi\,db\,da .
                                                                    \tag{3}
\end{aligned}
$$
所有扫管均先取并再去掉 $\bar B$。$x>0$ 是很小的固定量，$k\ge0$，$k+2h\sup W\le x/2$。此处半径积分是 Lebesgue 积分，密度已进入前臂长度，不能再乘一次。平稳窗试验还含独立的一份公用对数尺度偏移。共形端点有尺度协变，积分掉此变量给一。

有以下绝对公式，
$$
 \boxed{\quad
 \mathcal P_Q
   =\lim_{x\downarrow0}\liminf_{h\downarrow0}\frac{F_Q(x,0,h)}h
   =\lim_{x\downarrow0}\limsup_{h\downarrow0}\frac{F_Q(x,0,h)}h .
 \quad}                                                            \tag{4}
$$
无需预设每个固定 $x$ 处右导数存在。

### 证明

记 $P_n(\beta)$ 为第 $n$ 个格子上固定端角 $\beta$ 以外的内弧费用，归一同 (3)。具体地，在每次扫管的活动端，把以完整活动盘为条件的边界站熵减去以整条已扫管为条件的边界站熵，乘该处法向速度，积分前缘角 $\beta/2<\theta<\pi-\beta/2$ 和扫管相位 $3\sigma<\psi<4\sigma$，再作上述物理试验的平均。这是 $\mathrm{LoopColumn.interior}$。它非负且随 $\beta$ 下降而增加。记 $C_n$ 为 (2) 的格读数，$M_n$ 为平稳窗中心的动角势。由上述修补、换元和 $\mathrm{LoopColumn.Sample.bounds}$，存在 $P_{i,n}^*$ 满足
$$
 P_n(\theta_i/3)\le P_{i,n}^*\le P_n(\theta_i/4),\qquad
   2M_n-C_n+P_{i,n}^*\longrightarrow0,\qquad
   C_n\longrightarrow\mathcal J_Q .                                 \tag{5}
$$
中间一项是先固定 $i$ 送 $n\to\infty$，再送 $\theta_i\downarrow0$ 的迭代误差，意为其绝对值的内层上极限趋零。$M_n$ 本身不依赖 $i$。这一步要求动角与局部半径试验匹配。平稳窗内标量振荡小这一条单独不能替代匹配估计。

将所用内弧估计写出。$L$ 为 $W$ 的 Lipschitz 常数。

1. $\mathrm{physical\_collar}$ 给 $e(\beta)\to0$，使对所有充分小的 $\beta>0$、每个固定 $0<\delta\le\beta$，
   $$
      \limsup_n[P_n(\delta)-P_n(\beta)]\le e(\beta).
   $$
2. 由 $\mathrm{roll\_payment}$、$\mathrm{linear\_limit}$、$\mathrm{integral\_order}$，对固定 $0<\beta<\pi$、$0<\kappa<\sin(\beta/2)$、$0<x\le\kappa/2048$ 和 $\epsilon>0$，所有充分小的 $h>0$ 满足
   $$
      \frac{1-\kappa/\sin(\beta/2)}{1+hL}\limsup_nP_n(\beta)
                \le h^{-1}F_Q(x,0,h)+\epsilon .                     \tag{6}
   $$
3. 取 $0<x\le1/32$、$0<k<x/2$。$\mathrm{Centered.receiving}$ 及 $\mathrm{front\_limit}$ 给所有充分小的 $h>0$、任意 $0<u\le1$ 和 $0<\delta\le ku$，
   $$
      F_Q(x,0,h)\le F_Q(x,k,uh)+
                      \frac{h}{1-hL}\liminf_nP_n(\delta).
                                                                    \tag{7}
   $$
   由 $\mathrm{integral\_shrink}$，固定 $x,k,h$ 后第一项随 $u\downarrow0$ 趋零。

置 $P^+=\lim_{\beta\downarrow0}\limsup_nP_n(\beta)$，$P^-$ 以内层下极限定义。固定一个小 $\beta$，在 (6) 取合法的固定参数即得该角度的有限上界。第一项估计遂给 $P^+<\infty$。(7) 中送 $u\downarrow0$ 给
$$
       (1-hL)F_Q(x,0,h)/h\le P^- .                                  \tag{8}
$$
在 (6) 中先送 $h\downarrow0$，再令 $x\downarrow0,\ \kappa=2048x$，再让 $\epsilon,\beta$ 趋零，得到 (4) 两个表达式的下界 $P^+$。结合 (8) 即有 $P^+=P^-=:\mathcal P_Q$ 及 (4)。最后用 (5) 夹逼，得 $M_n$ 收敛和 (1)。特别是 (8) 提供一个只用固定正距读数的 $c(Q)$ 上界。

## 以直臂下盖内弧费用

令 $q_Q(u,v)$ 为单位盘两侧水平直扫 $u,v$ 的条件互信息，条件片是完整单位盘。取
$$
 a_Q(u)=\sup_v q_Q(u,v),\qquad
 s_Q=i_Q(1)/2,\qquad
 \lambda_Q(v)=s_Q-a'_{Q,-}(v)\quad(v>0).
$$
这里 $i_Q(1)$ 为宽度一的条带互信息率。由 $\mathrm{ArmLaw}$、盘上取等和尺度律，
$$
 q_Q(u,v)=a_Q(u)+a_Q(v)-a_Q(u+v),\quad
 a_Q(0)=0,\quad a'_{Q,+}(0)=s_Q .
$$
$a_Q$ 非降凹，$a'_{Q,-}(\infty)=0$。最后一点由 $q_Q(u,v)\uparrow a_Q(u)$ 即得。因此 $\lambda_Q$ 从零向 $s_Q$ 单调增加。

定义 $e_d=\sqrt{1-d^{-2}}$ 和
$$
 v(d,\psi)=\frac{d(1+e_d)\sin\psi}{e_d+\cos\psi}\ge d\psi .
$$
下式只用闭环接触和普通直臂，
$$
 \boxed{\quad
     2c(Q)\le\mathcal J_Q-
        16\int_\Lambda d\,p(b,a)
         \int_{3\sigma}^{4\sigma}\lambda_Q(v(d,\psi))\,d\psi\,db\,da .
 \quad}                                                            \tag{9}
$$
说明额外前提。除上述端点输入外，使用平面网对无极点的局部 Möbius 变换协变，和 $\mathrm{thin\_remote}$ 中离根固定距离的薄壳费用趋零。前者对由面记录生成的网可由磁场共形性得到。因面磁迹的测试可沿法向在均方意义逼近，平面保持的 Möbius 变换在迹上按对应权重作用。极点的任意小邻域可由二点可积性删去。由此取得面记录概率空间间的同构，保局部乘子。修正重采样中的两个条件核及平方根密度在同构下同时换元。若最初只用方片定义重采样，则像算子与像窗口外的乘子和重采样均对易。对两个不交窗口，给定两核心外部后，用核心联合密度平方根将空间变规到各自小窗条件核的张量积，两个重采样恰为各自变量的投影。这给出对易性。带正余量的外对偶和从内穷尽遂给像代数包含，逆变换给反向包含。

### 收缩直臂

记 $Y_v$ 为向左长 $v$ 的普通直臂，$X_{\kappa,l}$ 为用中心 $s$、半径 $1-\kappa s$ 的圆盘向右扫 $0\le s\le l$ 后在 $\bar B$ 外的新片。对 $0<v<10$ 有
$$
 \liminf_{\kappa\downarrow0}\liminf_{l\downarrow0}
     \frac{I_Q(X_{\kappa,l}:Y_v\mid B)}{l}\ge\lambda_Q(v).            \tag{10}
$$
这里不能从 $X_{\kappa,l}\uparrow X_{0,l}$ 的定长收敛直接交换两个极限。

证明所用的格输入在此明确写出。以 $R$ 为格上半径，记 $H_R(v,\theta)\ge0$ 为活动盘边界站在加入相对长度 $v$ 的过去直臂时的条件熵下降，已作平移和转角平均。角度从上端量起，水平速度为 $\sin\theta$。记
$$
 A_R^\delta(v)=R^2\int_{\delta}^{\pi-\delta}
                 \sin\theta\,H_R(v,\theta)d\theta,\quad
 U_R(u)=S_R(uR)-S_R(0)-uR\,p_{\rm strip}(2R).
$$
$S_R(l)$ 为平面上圆盘扫长 $l$ 后的格熵，$p_{\rm strip}$ 是格条带熵率。此处 $R$ 只在格上使用。$H_R(\infty,\theta)$ 由单调极限定义。由直扫的一站变分或 $\mathrm{armLimit\_deriv\_profile}$，
$$
     0\le A_R^\delta(\infty)-A_R^\delta(v)
              \le U_R'(v)
              \le [U_R(v)-U_R(v-\epsilon)]/\epsilon
                    \qquad (0<\epsilon<v).                          \tag{11}
$$
在列 $R=N_n e^z$ 上以任一固定紧支有界概率密度平均 $z$，$\mathrm{Restored.excess}$ 给 $U_R(v)\to a_Q(v)$ 的 $L^1$ 收敛。由 $\mathrm{RetainedLimit}$，
$$
      \lim_{\delta\downarrow0}\liminf_n E_z A_{N_ne^z}^\delta(\infty)
                 \ge s_Q .                                          \tag{12}
$$
为见这一点，先用软权 $w_\eta(\theta)$，即 [1] 的 $\mathrm{retainedCut}$，把两尖角折到 $(0,\pi/2)$。它夹在 $\tfrac12\min(1,(\theta/\eta)^p)$ 与 $\min(1,(\theta/\eta)^p)$ 之间。固定两份可用角度 $\delta\le\eta$，有
$$
       \mathbf1_{\{\theta\ge\delta\}}
             \ \ge\ w_\eta(\theta)-2(\delta/\eta)^p w_\delta(\theta).
$$
先取格极限，再取 $\delta$ 沿可用角度趋零、随后取 $\eta$ 趋零。软权的平均误差按照 $\mathrm{slopeError}$ 在此顺序下趋零，条带项由固定宽度的传递及尺度律趋于 $s_Q$。任意紧支有界密度由正的指数时间权控制，角度之间用单调性得到 (12)。因此 (11)–(12) 的左端换成有限过去 $v$ 后，至少保留 $\lambda_Q(v)$。上述下界对 $z$ 的密度作一个有界的小平移也同时成立，所用 $L^1$ 误差由同一指数权控制。

给定固定的 $\delta>0$ 及 $0<\kappa<\sin\delta/2$。以初始格半径 $R$ 作尺度，扫至 $s$ 时中心为 $sR$，半径为 $R_s=R(1-\kappa s)$。将前臂各站按首次进入排序。标准变分的面积元为
$ R R_s(\sin\theta-\kappa)_+\,ds\,d\theta $。
记 $\mathcal H_s$ 为这时的已扫区域。加入 $Y_v$ 后，$\mathcal H_s\cup RY_v$ 包含以当前盘为右端盘的长 $vR_s$ 的普通圆头条。事实上此前扫过的每一枚圆盘半径都至少为 $R_s$，而原来的过去臂有足够长度。另一方面，对 $\delta\le\theta\le\pi-\delta$，$\mathcal H_s$ 在当前盘以外的部分只读相对厚度 $4l$ 的外壳，且与当前根站相距至少 $c_\delta R_s$。若旧圆心落后距离为 $aR_s$，旧盘上一点相对当前圆心的坐标 $u$ 以 $R_s$ 为单位，$|u|\ge1$ 及 $|u+a|<1+\kappa a$ 蕴含 $\Re u<\kappa$。故可取 $c_\delta=\sin\delta/2$。

记 $E_R(y,c)$ 为给定盘后，在圆周根站加入相对厚度 $y$、距根至少 $cR$ 的外壳所降的条件熵。使用 $\mathrm{thin\_remote}$ 的准确形式，即对任意紧的对数半径段、固定 $c>0$，
$$
   \lim_{y\downarrow0}\limsup_n
         \int_{\rm 段}(N_ne^z)^2 E_{N_ne^z}(y,c)\,dz=0 .
$$
于是由条件熵单调性，格条件互信息下界为
$$
 \int_0^l \frac R{R_s}
    \big[(1-\kappa/\sin\delta)A_{R_s}^\delta(v)
                              -\pi R_s^2 E_{R_s}(4l,c_\delta)\big]ds .
                                                                    \tag{13}
$$
这正是收缩直扫的一站比较，过去臂取普通直臂时无需另付其形变费用。

固定小 $l>0$ 时，可对左端用单位盘横越传递。说明几何前提。$X_{\kappa,l}$ 的每一点都满足 $\Re z>\kappa$，$Y_v$ 满足 $\Re z<0$，两片在单位圆外且包含在半径 $12$ 内。用 $t=\kappa/8,\ u=\sqrt{1-t^2}$，坐标 $t|\Im z|-u\Re z$ 在后片一致正、前片一致负，故满足 $\mathrm{AcrossDisk}$。盘及各翼填缝后的四个并都是有界开凸区域，因为整个扫管的半径函数 $1-\kappa\max(s,0)$ 在 $[-v,l]$ 凹。它们的内缩给 $\mathrm{ExactUnions}$。最后两翼的边界为有限圆弧和直段。对数半径的平均也可传递，因为格读数至多为普通两臂接触 $q_R(l,v)$，后者按 $\mathrm{Restored.contact}$ 在该段 $L^1$ 收敛。只须在抽出的好半径上作传递，尺度律使极限与该半径无关。先送 $n\to\infty$，再除以 $l$ 并送 $l\downarrow0$，用 (11)–(13) 后先后送 $\kappa,\delta$ 趋零即得 (10)。

### 正交圆反演

为将 (10) 接到 (3)，取 $m=\sqrt{d^2-1}$，反演中心 $\omega=i(d+m)$。它位于与整族活动盘正交、圆心为 $id$ 的半径 $m$ 的圆上。取
$$
 \Phi(z)=\omega+\big((d+m)^2-1\big)\frac{z-\omega}{|z-\omega|^2}.
$$
$\Phi$ 保单位盘。直接用圆的反演公式，$B(z_d(\theta),1)$ 被送成实轴上圆心 $-v(d,\theta)$、半径
$$
                    \frac{1+e_d}{e_d+\cos\theta}
$$
的圆盘。对于 $|\theta|\le\pi/2$ 分母一致为正。圆心横坐标随 $\theta$ 的导数绝对值为
$d(1+e_d)(1+e_d\cos\theta)/(e_d+\cos\theta)^2\ge d$，且半径至少为一。特别
$$
  \Phi(E_{d,\psi})\supset Y_{v(d,\psi)},\qquad 0<v(d,\psi)<10.
$$
若前后两臂都未移位，反演使弯臂条件互信息至少为相同弧长的直臂条件互信息。该推论仅用同一中盘及两侧的包含单调性。

对 (3) 用 $\Phi\circ g_x$，后臂仍得到 $\Phi(E_{d,\psi})$。前臂用 $s$ 参数，则每个像盘的圆心 $c_x(s)$、半径 $\rho_x(s)$ 满足
$$
          |c_x(s)-s|+|\rho_x(s)-1|\le C(x+s)s .
$$
事实上 $s=0$ 时恒为 $(0,1)$，$x=0$ 时从显式公式得 $s=0$ 的速度为 $(1,0)$，圆的像公式在这里二阶导数一致有界。取 $\kappa=\sqrt x$，再取 $h$ 足够小，前臂的像包含 $X_{\kappa,hW/r}$。故 (3) 的被积函数下盖 (10) 的直臂读数。先对 $h$ 再对 $x$ 用非负函数的 Fatou 引理，由 (4)、(10) 得 (9)。这一比较只用了直扫熵的保留角度极限，不把接头处未加权的点压力假定为有限。

### 与圆盘常数的关系

设 $\mathcal I_Q(q)$ 是内外半径 $1-q,1+q$ 的环互信息，$\mathcal V_Q(q)$ 是同尺度下两短管的互信息，$q=r/D$。若按 [2] 的对称圆框规定用互信息定义常数，则考察
$$
     \lim_{q\downarrow0}\frac12
                  [\mathcal I_Q(q)-\pi i_Q(1)/q] .                  \tag{14}
$$
减项是中圈周长乘以宽 $2q$ 的条带率。文献中通常把圆盘熵的常数项记作 $-F$。在一般连续网中，(14) 本身的存在、与球面自由能的等同均需另证。由 (1)–(4) 有精确有限宽度等式
$$
 \int_\Lambda p(b,a)[\mathcal I_Q(q)-\pi i_Q(1)/q]\,db\,da
       -2c(Q)
 =\mathcal P_Q-\int_\Lambda p(b,a)\pi i_Q(1)/q\,db\,da
       +\int_\Lambda p(b,a)\,[\mathcal G_Q(q)-\mathcal V_Q(q)]\,db\,da ,
                                                                    \tag{15}
$$
$\mathcal G_Q$ 是 (2) 中带正系数的九项条件互信息之和。由 (9)，第一处差的下界为
$$
      -16\int_\Lambda d\,p(b,a)\int_{3\sigma}^{4\sigma}
                                  a'_{Q,-}(v(d,\psi))\,d\psi\,db\,da .
$$
这里 $16(4\sigma-3\sigma)s_Q= \pi i_Q(1)$。现有局部半径试验在 $q$ 接近 $1/2$ 处。它没有覆盖 $q\downarrow0$。即使把几何推广到小 $q$，也要控制 $d\,a'_{Q,-}(d\psi)$，仅有 $a'_{Q,-}(\infty)=0$ 不够。故 (1) 的直接含义是一个无裸熵的闭环公式，不能据此宣称 $c(Q)=-F_Q$。

## 两端的条件模能与正余项

令 $\rho,\tau$ 为同一三分片矩阵代数 $A B C$ 上的忠实态，记 $\Delta_\rho^\tau X=\operatorname{Tr}[(\rho-\tau)X]$，定义
$$
  K_\rho(B)=-\log\rho_B,\qquad
  K_\rho(A\mid B)=K_\rho(AB)-K_\rho(B),\qquad
  d_\rho=I_\rho(A:C\mid B).
$$
张量恒等算子省略。写 $D_{\rm rel}$ 为 Umegaki 相对熵。有
$$
\begin{aligned}
 d_\rho-d_\tau+\mathcal L(\rho,\tau)
     &=\Delta_\rho^\tau\big[K_\tau(A\mid B)-K_\rho(A\mid BC)\big]
               =:\mathcal W(\rho,\tau),\\
 \mathcal L(\rho,\tau)
     &= D_{\rm rel}(\tau_{ABC}\Vert\rho_{ABC})
                       -D_{\rm rel}(\tau_{BC}\Vert\rho_{BC})\\
     &\quad+D_{\rm rel}(\rho_{AB}\Vert\tau_{AB})
                       -D_{\rm rel}(\rho_B\Vert\tau_B)\ge0 .
                                                                    \tag{16}
\end{aligned}
$$
两对差各自非负。证明只需将 $d$ 写成 $S(A\mid B)-S(A\mid BC)$。第一项差在 $\tau$ 处取条件熵切平面，第二项差在 $\rho$ 处取，再把两处相对熵误差保留。$B$ 平凡时即为互信息公式。无需预先匹配任一边际。只要其中一侧的相对熵损失能从下方估计，就可保留该项收紧上界。

对 (1) 的两个不同端值 $Q_1,Q_0$ 使用下列程序。

1. 用同一 $\varphi$、同一 $x$ 与同一 $h$。对 (2) 的正项按 $\rho=Q_1,\tau=Q_0$ 配对。对 (2) 的负项及 (3) 反过来按 $\rho=Q_0,\tau=Q_1$ 配对。保留系数绝对值，(3) 再除以 $h$。
2. 每一项均可先取有限矩阵试验。条件互信息先在 $A$ 上取使定义中上确界接近的矩阵因子，再用 $B,C$ 上的矩阵逼近。固定 $A$ 后，与 $B\vee C$、$B$ 的互信息各自有限，矩阵读数都由内逼近收敛，因单调上盖与相对熵的变分下盖。外盘交换子若用外侧开集代数逼近，须有该盘对偶。也可直接取其有限试验。若两个模型的矩阵大小不同，可在各片独立补张量无关的辅助态使大小相同，不改变任何信息值。各片的配对可任意选择。对非忠实态先加任意小的完全混合态，在每个有限试验上选到熵误差足够小为止。
3. 固定 $x,h$ 后，上述有限积分只需有限组采样点和正权重。事实上将两列所有被积读数组成一个有限维可积向量，其积分平均在值域的闭凸包中。这样可用共同的真实样点同时逼近两列值，再在各个样点分别取上述矩阵。这避免了给不同的极限网选择联合可测的基。由 (4) 可选 $x_n\downarrow0$ 及充分小的 $h_n\downarrow0$，使两个 $F/h$ 同时收敛到各自 $\mathcal P$。在第 $n$ 步把乘完 $1/h_n$ 和所有权重后的总近似误差压到 $1/n$ 以下。

用 $\mathcal W_n,\mathcal L_n$ 表依这些非负权重求和的 (16) 两项，得严格的渐近关系
$$
 \boxed{\quad 2[c(Q_1)-c(Q_0)]+\mathcal L_n
                         =\mathcal W_n+o(1),\qquad \mathcal L_n\ge0.\quad}
                                                                    \tag{17}
$$
它给一个单侧比较判据。只须一种配对满足 $\liminf_n\mathcal W_n\le0$，便有 $c(Q_1)\le c(Q_0)$。若另有相反次序的同类判据，则两端值相等。在一条已知沿尺度正向势不减的轨道上，只要对终点减起点的次序取得这个模能界即可排除严格增长。若沿一条轨道另知 $c(Q_1)-c(Q_0)\ge\int g\,dt$，任何上述有限试验都有
$$
           \liminf_n\mathcal W_n
                       \ge 2\int g\,dt+\liminf_n\mathcal L_n .
$$
这里的正量是有限因子的条件相对熵损失。

### 何时可用完整模生成元

对一张纯态 $\omega$ 的双侧表示，记 $\widehat K_\omega(D)=K_\omega(D)-K_\omega(D^c)$，归一为 $-\log\Delta_{\rm mod}$。对四分片 $A,B,C,E$ 有
$$
\begin{aligned}
 K_\omega(A\mid B)+K_\omega(A\mid CE)
     &=\widehat K_\omega(AB)-\widehat K_\omega(B),\\
 K_\omega(A\mid B)+K_\omega(A\mid E)
     &=\widehat K_\omega(AB)-\widehat K_\omega(B)
          +K_\omega(A\mid E)-K_\omega(A\mid CE).
                                                                    \tag{18}
\end{aligned}
$$
第二行右端最后两项的真空期望是 $I_\omega(A:C\mid E)$。把单侧模能差直接换成完整模生成元时，会漏掉这项。即使对两个纯态都测得完整生成元在对方的期望为零，盘熵仍可不同。例如二分片中的两态分别为 $\sqrt p\,|00\rangle+\sqrt{1-p}\,|11\rangle$ 和换成参数 $q$ 的同类向量。两份完整生成元都消灭 $\operatorname{span}\{|00\rangle,|11\rangle\}$，一侧熵则可为不同的二元熵。这个例子仅说明期望比较的限制。

有一条允许使用完整模能的附加条件。在 $\tau$ 的纯化空间里，有仅作用于 $B$ 的保迹信道，把 $AB$ 边际送到 $\rho_{AB}$。在 $\rho$ 的纯化空间里，有仅作用于 $BC$ 的保迹信道，把 $ABC$ 边际送到 $\tau_{ABC}$。输出态依次记为 $\widetilde\tau,\widetilde\rho$。则
$$
   \mathcal W(\rho,\tau)=
      \widetilde\tau\,[\widehat K_\tau(AB)-\widehat K_\tau(B)]
      +\widetilde\rho\,[\widehat K_\rho(ABC)-\widehat K_\rho(BC)] .
                                                                    \tag{19}
$$
因为每个信道都使相应两个补区的边际保持不变，且完整生成元在本身真空的期望为零。若纯化在补区仅有一个支撑，(19) 中的补区项取在原支撑上，所用期望从未离开这个支撑。各信道也可只要求匹配两个指定的一侧对数算子的期望，误差在 (17) 的加权和内趋零即可。单独的局部信道可行性没有给出这两个量小的结论。

对具有几何模群的共形网，可以明确看出 (19) 的好处与限制。写 $H$ 为能量，$K^{\rm sp}$ 为时间方向的特殊共形生成元，$L_j$ 为向第 $j$ 空间方向的推进。中心在空间点 $a$、半径 $R$ 的圆盘有
$$
 \frac{\widehat K(D_R(a))}{2\pi}
   = \frac{R^2-|a|^2}{2R}H+\frac1R\sum_j a_jL_j
                                      -\frac1{2R}K^{\rm sp}.
$$
这正是《从盘上取等到磁场尺度律》(23)–(27) 的几何归一，等式在相应局部光滑向量的共同定义域上使用。等半径位移相减会消去 $K^{\rm sp}$。但两枚不同的等半径盘互不包含，而 (19) 的每一差均为嵌套区域，且较大者常为扫管。即使把一差写成经交集的两个嵌套差之差，抵消还要求两次测试有相同的交集模能。只匹配两真空的 Poincaré 表示未给这些输出态，也未给一侧对数的匹配。

## 直接共用磁迹的代价

以下说明为何不能把任意两份真空先在同一局部磁迹坐标下识别，再假设模能差有限。设两场都满足固定比例内外相对混合。具体地，直径 $l$ 内任意磁迹事件，条件到距它至少 $Ll$ 的整个外部后，概率与原概率之差至多 $C L^{-\alpha}$，$\alpha>0$。该式可由格上的磁读数分离比较传下。固定原始的磁化归一化。若两份整面磁迹律不同，则在任意固定开盘内可以安排尺度 $\epsilon$ 的二元测试，记两个输出表的律为 $P_\epsilon,Q_\epsilon$，满足
$$
 \begin{aligned}
    D_{\rm rel}(P_\epsilon\Vert Q_\epsilon),
    D_{\rm rel}(Q_\epsilon\Vert P_\epsilon)&\ge c\epsilon^{-2},\\
      \sum_w\sqrt{P_\epsilon(w)Q_\epsilon(w)}
                              &\le e^{-c\epsilon^{-2}} .            \tag{20}
 \end{aligned}
$$
若磁维数相同，先取一组有界支撑的迹窗和其联合 Borel 事件，使两概率相差 $\delta>0$。缩小至尺度 $\epsilon$，按共同磁维数补偿其尺度，概率不变。若磁维数为 $\Delta_1>\Delta_0$，取一枚非退化迹窗。用质量一的几何缩放读出磁迹，测试绝对值是否超过 $\epsilon^{-(\Delta_0+\Delta_1)/2}$。一边概率趋零，另一边有正下极限。两种情形都获得相同窗口内的统一正差。

在盘内以间距 $L\epsilon$ 重复 $N\ge c_L\epsilon^{-2}$ 次，取 $L$ 足够大。逐个读出，给任意已有的公共正概率历史，每一步两个条件 Bernoulli 概率仍相差至少 $\delta/2$。相对熵链式和 Pinsker 给第一式。单步平方根亲和度至多 $\sqrt{1-\delta^2/4}$，从最后一站反向求和给第二式。以任意几何递减 $\epsilon$ 列作似然比检验，两侧错误概率之和可求和，所以两场在每个开盘中的共同磁迹坐标律互相奇异。若量子比较真能保留这些相同的乘法测试，数据处理也给出相同的下界。

这个障碍在不同共形维数时尤其直接。它不依赖任何 CFT 的绝对熵定义。文献 [3] 的相对熵法比较共同紫外理论及其相关形变，依赖态的识别和 Cauchy 面的选择。对两枚未经识别的临界端点，(20) 排除简单的同坐标有限相对熵论证。式 (17) 允许每个观测各自选择有限表示，所以不要求这个已知会产生体积代价的操作。

## 内弧比较可由平移能量控制

这里给出 (3) 的一个单独比较方法。它避免在格上矩阵逼近中交换两个未截断的模对数。只把待测端 $A$ 换成有限矩阵因子，条件区用真正的连续网。

### 局部信道的互信息损失

设 $F$ 为与 $M$ 对易的有限矩阵因子，$N=M\vee F$，$\Omega$ 对 $M,N$ 均循环分离。$\omega$ 表真空态。取 $V_i\in M$，$1\le i\le m$，$\sum_i V_i^*V_i=1$，令 $\eta(X)=\sum_i\omega(V_i^*XV_i)$。假设 $\eta_N$ 忠实且 $D_{\rm rel}(\eta_N\Vert\omega_N)<\infty$，$V_i\Omega$ 对两个模对数均有有限绝对一阶矩。则
$$
\begin{aligned}
 &I_\omega(F:M)-I_\eta(F:M)
       +D_{\rm rel}(\eta_N\Vert\omega_N)
       -D_{\rm rel}(\eta_M\Vert\omega_M)\\
 &\hspace{18mm}=\sum_i
  \langle V_i\Omega,(\widehat K_\omega(N)-\widehat K_\omega(M))
                                                V_i\Omega\rangle .
                                                                    \tag{21}
\end{aligned}
$$
左边前后两对差各自非负。

为证此式，写 $\nu=\omega_M\otimes\omega_F$，这是 $N$ 上的正规乘积态。有限矩阵因子使 $I_\eta(F:M)$ 有限，且 $\eta_F=\omega_F$。相对熵链式给
$$
 D_{\rm rel}(\eta_N\Vert\nu)
       =I_\eta(F:M)+D_{\rm rel}(\eta_M\Vert\omega_M).
$$
记 $U_t=(D\nu:D\omega_N)_t$ 为 Connes 余循环。由相对模定义及余循环链式，对 $\chi=\omega_N,\eta_N$，
$$
 \chi(U_t)=1+it\,[D_{\rm rel}(\chi\Vert\omega_N)
                         -D_{\rm rel}(\chi\Vert\nu)]+o(t).
$$
确实分别对 $(D\nu:D\chi)_t$ 和 $(D\omega_N:D\chi)_t$ 用相对熵导数公式 [4]，相乘时两个差在 $\chi$ 的向量上范数均为 $o(\sqrt{|t|})$，由实部展开即得。由于 $\sigma^\nu_t|_M=\sigma_t^{\omega_M}$，有
$$
 \sum_i \langle V_i\Omega,(\Delta_M^{it}-\Delta_N^{it})V_i\Omega\rangle
      =\sum_i\omega\big(V_i^*
          [U_t\sigma_t^{\omega_N}(V_i)U_t^*-\sigma_t^{\omega_N}(V_i)]\big).
$$
右边等于 $\eta(U_t-1)+\omega(U_t^*-1)+o(t)$。具体地，先展开成 $(U_t-1)\sigma_t^{\omega_N}(V_i)$ 和 $U_t\sigma_t^{\omega_N}(V_i)(U_t^*-1)$。第一项用 $(\Delta_N^{it}-1)V_i\Omega=o(\sqrt{|t|})$ 及 $\sum_i\|(U_t^*-1)V_i\Omega\|^2=o(|t|)$。第二项把左边的 $U_t$ 换成一后，利用
$$
 \sigma_t^{\omega_N}(V_i)^*V_i\Omega
     =\Delta_N^{it} V_i^*\Delta_N^{-it} V_i\Omega
$$
和 $\sum_i V_i^*V_i=1$，求和后只余 $o(\sqrt{|t|})$ 的向量误差与 $(U_t^*-1)\Omega$ 配对。除以 $it$ 即证 (21)。绝对一阶矩假设保证这里的谱增量估计，不要求局部因子的矩阵近似保持模能。

### 相切圆的夹逼

若平面上有相切于 $p$ 的两盘 $D_s=B(p+sn,s)$，$D_S=B(p+Sn,S)$，其中 $0<s<S$，$|n|=1$，且
$$
       \mathcal A_Q(D_s)\subset M\subset N\subset\mathcal A_Q(D_S),
$$
则在四个模对数都具有有限绝对一阶矩的向量 $v$ 上，
$$
  0\le\langle v,(\widehat K(N)-\widehat K(M))v\rangle
       \le\pi(1/s-1/S)\,\|H^{1/2}U_p v\|^2 .                        \tag{22}
$$
$U_p$ 是平面反演 $z\mapsto (z-p)/|z-p|^2$ 的真空实施，$H$ 是时间平移能量，并要求右端有限。包含序给 Tomita 图包含，故 $(1+t\Delta)^{-1}$ 随代数增大而增大。用 $-\log$ 的预解积分得完整模生成元的二次型单调性。相切盘同时送到平行半面 $y\cdot n>1/(2s),1/(2S)$。由楔的模群归一，两个完整模生成元之差恰为 $\pi(1/s-1/S)H$。可先在平移及推进的共同光滑向量上计算。对一般向量若要避免共同核心问题，也可直接用两模酉的差商。两楔的模酉有相同的推进部分，余下一个平移的时分量是一阶、空分量是二阶。与原向量配对后，正能谱和有限的 $H$ 一阶矩给平移部分减一作用于向量的范数为 $o(\sqrt{|t|})$。单楔模酉的增量同阶，故两者乘积的交叉误差为 $o(t)$。按 $-\log\Delta$ 的归一得到 (22)。

在 (3) 取 $A=A_{d,0,l}$、$C=g_{-x}E_{d,\psi}$、$l=hW/r$，$0<l\le1/8$。有
$$
      B\cup A\subset B(2l,1+2l),\qquad
      B\cup A\cup C\subset B(id,d+1).                                \tag{23}
$$
第一式中 $c=z_d(-s/d)$ 满足 $|c|\le s$ 及 $\Re c\ge s/2$，于是 $|c-2l|\le2l$。第二式对未变形的整条扫管成立。对过去盘的圆心 $c=z_d(\theta)$，写
$$
  w=1-x^2-2x\Re c+x^2|c|^2,\quad
  c'=\frac{(1+x^2)\Re c-x|c|^2+i(1-x^2)\Im c}{w},\quad
  r'=(1-x^2)/w .
$$
$g_{-x}$ 的像盘即 $B(c',r')$。由 $\Re c\le0$ 及 $|c|^2=2d\Im c$，
$$
       r'\le1,\qquad
       |c'-id|^2=d^2+(1-r')^2\le (d+1-r')^2.
$$
两只外盘分别与 $B$ 共切于 $-1$ 和 $-i$。

现在以 $\rho,\tau$ 表两个独立网的真空。在每个网选各自的 $F\subset\mathcal A(A)$，使 $I(F:BC)-I(F:B)$ 距目标条件互信息至多 $\epsilon$。记两份矩阵为 $F_\rho,F_\tau$。令 $\widetilde\tau$ 是在 $\tau$ 的 $B$ 上的信道输出，$\widetilde\rho$ 是在 $\rho$ 的 $BC$ 上的信道输出，均满足 (21)–(22) 的条件。令
$$
 \begin{aligned}
 E_\tau&=\sum_i\|H_\tau^{1/2}U^\tau_{-1}V_i^\tau\Omega_\tau\|^2,
 &E_\rho&=\sum_i\|H_\rho^{1/2}U^\rho_{-i}V_i^\rho\Omega_\rho\|^2,\\
 e_B&=I_{\widetilde\tau}(F_\tau:B)-I_\rho(F_\rho:B),
 & e_{BC}&=I_{\widetilde\rho}(F_\rho:BC)-I_\tau(F_\tau:BC).
 \end{aligned}
$$
$B,BC$ 表各自网内的对应代数，$BC$ 取并生成。直接加减两个输出的互信息，用 (21)–(23) 得
$$
 \boxed{\quad d_\rho-d_\tau\le
   2\epsilon+e_B+e_{BC}
       +2\pi l E_\tau+\frac{\pi d}{1+d}E_\rho .\quad}                 \tag{24}
$$
这里 $d$ 无下标时是几何比值。第一只信道的能量系数实际为 $2\pi l/(1+2l)$。每一项还能扣除 (21) 的相对熵增量。公式不要求两模型的希尔伯特空间相同，不要求匹配两枚 CFT 的特殊共形表示，也不要求某一边际被完整复制。

例如，要证明 $\mathcal P_\rho\le\mathcal P_\tau$，可在 (4) 中两者共同收敛的序列上，对 (3) 的有限采样逐项实现 (24)。若 $\epsilon$ 与 $(e_B+e_{BC})_+$ 的加权和均为 $o(h)$，$l E_\tau$ 和 $E_\rho$ 的加权和也均为 $o(h)$，就得到该侧比较。另一种可用条件是这些误差与能量合计可由保留的相对熵增量吸收。要得 $c(\tau)\le c(\rho)$，还要付 (2) 中的有号接触差。上述结果把内弧一项压到普通平移能量，但尚未构造有这些性质的局部信道。仅有两份 Poincaré 表示的谱相同，并不选出满足这些互信息及能量界的算子。

## 范围与参考文献

在列明的单端点输入下，(1)–(4) 及 (9) 给出闭环端值与普通直臂的联系。(17) 是可以逐测试选择表示的跨核比较式。(21)–(24) 将内弧部分进一步压到两种切点反演后的平移能量。一般情况下还没有证明对正向尺度轨道两端有 $\liminf\mathcal W_n\le0$，也没有得到所有允许核的 $c$ 相等。即使两个孤立端点有相同的 $c$，若无穿越正损失或其它识别原理，仍不能由单个实数恢复全部场律。

[1] C.-M. Chang, R. Liu, W.-J. Ma, F. Xu, [*From the 3D Lattice Ising Model to the Ising CFT II. A Unique Conformal Field Theory*](https://hexagonmath.org/2612.03251v1)，§3.3–3.4，式 (3.11)–(3.21) 及其配套形式证明。本文保留相应的命题名以区分格上输入和连续推论。

[2] H. Casini, M. Huerta, R. C. Myers, A. Yale, [*Mutual information and the F-theorem*](https://arxiv.org/abs/1506.06195)，§2.2、§4，式 (4.6)–(4.8)。

[3] H. Casini, E. Testé, G. Torroba, [*Relative entropy and the RG flow*](https://arxiv.org/abs/1611.00016)，§2–3。

[4] S. Hollands, [*Relative entropy for coherent states in chiral CFT*](https://arxiv.org/abs/1903.07508)，§3，式 (3.21) 及紧随的矩阵情形。本文以矩阵式 $U_t=\nu^{it}\omega_N^{-it}$ 确定余循环的参数次序。
