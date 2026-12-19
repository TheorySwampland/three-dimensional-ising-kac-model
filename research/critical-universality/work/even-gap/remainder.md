# 无标记几何的三次界与只留一个余图自旋副本

## 固定近端，不限制远窗强度

取 [odd-pair.md](odd-pair.md#主结论) 的未归一分离双流测度 $\rho_a$，$a$ 为 $Q_m$ 中固定互异两站，远根按 $v_R^{-2}$ 在题设 $B$ 中求和。也可在充分大而后固定的 $r$ 上取原参考权之和 $\rho=k\mathbb P_\bullet$，此时 $4r\le m$。以下统一写 $\rho$，归一化记 $\mathbb P_\bullet$，总质量记 $k$。两枚完整源分量的无序站集记 $K$，删去它们的自由图记 $D$。余图双真空正整数分量各赋独立公平类型，源分量给相反类型。沿用 [current.md (1)–(2)](current.md#有限图上的精确表示)，给定 $K$ 后余图的类型场等于两份独立余图自旋的乘积。$\nu$ 表所得的类型边际。原参考权下即题中的类型边际。

近端 $f$ 只读 $Q_m$ 的类型，$\|f\|_\infty\le1$。远端取
$$
  h=\cos\left(\sum_{y\in Z} w_y d_y/L_R\right),\qquad
  L_R=R^3 q_R,\qquad q_R=G(0,\lfloor R\rfloor e_1),\qquad
  Z\subset Q_{C_0R}\setminus Q_{c_0R},\quad |w_y|\le W .
$$
这里 $0<c_0<1/4,\ C_0>c_0,\ W<\infty$ 任意固定。$f$ 为类型偶。第一组结论对给定 $K$ 后任选的上述测试也成立。有限线性组合、立方平均及加常数由线性处理。令 $a_f^0$ 为在完整总流分划上只把无源分量的公平类型平均所得的空系数，$f_*=\mathbb E_\bullet[a_f^0\mid K]$，$h$ 同理。

**无标记部分。** 有
$$
 \boxed{\quad
   \int|\operatorname{Cov}(f,h\mid K)|\,d\rho+
   \int|\operatorname{Cov}(a_f^0,a_h^0\mid K)|\,d\rho
                                 \le C R^{-3}.\quad}             \tag{1}
$$
第一个条件协方差含全部余图类型，第二个只按余图无号几何计算。特别
$$
        k\operatorname{Cov}_\nu(f,h)
             =k\operatorname{Cov}_\bullet(f_*,h_*)+O(R^{-3})        \tag{2}
$$
对不随 $K$ 改变的原测试成立。常数只依赖 $m,c_0,C_0,W$ 和格点输入。这把 [vacuum.md (2)–(3)](vacuum.md#结论) 在上述测试类的余项推到三，**没有严格跨三**。

**保留一份余图自旋。** 固定源分量定向，$\mu_D$ 为余图单份自由律。把测试写作 $f_K(\sigma,\tau)$，其中 $\sigma,\tau$ 是 $D$ 的两份自旋，源上已填指定类型。置
$$
        \bar f_K(\sigma)=\int f_K(\sigma,\tau)\,d\mu_D(\tau)
$$
并类似定义 $\bar h_K$。两者都是翻号偶函数。对原测试，有模型常数 $\epsilon>0$ 使
$$
 \boxed{\begin{split}
    k\operatorname{Cov}_\nu(f,h)
       &=k\operatorname{Cov}_\bullet(f_*,h_*)\\
       &\quad+2\int\operatorname{Cov}_{\mu_D}(\bar f_K,\bar h_K)\,d\rho
                                      +O(R^{-3-\epsilon}).
 \end{split}}                                                      \tag{3}
$$
换定向只需再把已积分的一份自旋翻号，故公式没有定向依赖。第二行所保留的积分绝对值上盖也是 $C R^{-3}$。它与第一行可能抵消，未分别给出严格上盖。证明中最重要的估计是删图二点的平方和在**带源的原质量**下可积到三次。

## 两个统计量

以下把 $Z$ 限制在余图存活站上，约定二点 $G_D$ 对缺站为零。令 $X=Q_m\cap D$，
$$
   B_D=L_R^{-1}\sum_{u\in X,\,y\in Z}G_D(u,y)^2,\qquad
   M_n=L_R^{-n}\sum_{y_1,\ldots,y_n\in Z}
                         \mu_D(\sigma_{y_1}\cdots\sigma_{y_n})^2 ,
       \qquad M_0=1 .
$$
有
$$
       B_D\le C_m q_R,\qquad
       \int B_D\,d\rho\le C_m R^{-3},\qquad
       \int B_D^2\,d\rho\le C_m q_R R^{-3}.                       \tag{4}
$$
这里及以下 $C_m$ 也允许依赖固定几何。第一式用 GKS 补图和距离下界。第二式逐个 $u$、两种近远配对用 [articulation.md (1)、(4)](articulation.md#两源真空项)。具体地，展开根后每项为三个互异分量分别容纳近远两对源及 $(u,y)$ 的质量。两远根的系数 $v_R^{-2}$ 乘 $L_R^{-1}$ 正好等于 $(R^9q_R^2)^{-1}$。第三式由前两式相乘。这里没有用带源归一概率下的平凡二点上盖代替积分。

对任意固定 $b>0$，
$$
                  \sup_{R,D,Z}\sum_{n\ge0}\frac{b^n M_n}{n!}<\infty .
                                                                    \tag{5}
$$
给出细节以允许任意大的固定 $W$。$M_n$ 是 $L_R^{-1}\sum_{y\in Z}\sigma_y\tau_y$ 的第 $n$ 矩，奇数项零。由自由铁磁自旋矩非负和 GKS，删图及任意子集的各项都被全格大盒的对应项上盖。先在边长 $l$ 的小盒中以 $l^3q_l$ 归一。对 $2j$ 次单份矩用 Wick 上盖，再对平方用配对数乘各配对平方和。每对的二点平方和至多 $C(l^3q_l)^2$，由 [single.md](single.md#命题) 的滑动幂 $1/2<\alpha<\Delta<\gamma<3/4$ 及 $4\gamma<3$ 作壳求和。于是归一后
$$
             M_{2j}^{\rm box}\le C^j((2j-1)!!)^2\le C^j(2j)! .
$$
故存在固定正的指数矩半径。将大盒分成边长 $l=\lfloor R/H\rfloor$ 的小盒，边界可向外补齐。按各坐标的盒编号奇偶分八组，用 Hölder 将指数矩改为各组强度 $8b$ 的指数矩。每组小盒两两相隔至少 $l$。按 [finite.md 的分离密度界](../finite.md#有外场时的分隔与薄层)，逐盒相对于其余小盒并集分离，两份自旋的联合律相对各盒独立边际积至多 $C^{O_{C_0}(H^3)}$。每盒强度 $8b\,l^3q_l/L_R\le C b H^{-3+2\gamma}$，取 $H$ 足够大就落在上述固定半径的一半以内。余下有界的 $R$ 单独用有界性。这就证明 (5)。

## 从两个不同分量各切一条磁腿

对 $A\subset X$、有序远站表 $Y=(y_1,\ldots,y_n)$，写 $\sigma_Y=\prod_i\sigma_{y_i}$，$g_Y=\mu_D(\sigma_Y)$，$A$ 同理。定义
$$
                c(A,Y)=\mu_D(\sigma_A\sigma_Y)-g_A g_Y .
$$
站重复时按奇偶约掉，表中删去指定位置用 $Y\setminus i$ 等表示。若 $|A|,n$ 均偶且 $n\ge2$，有
$$
 0\le c(A,Y)\le
  \sum_{\substack{u\ne u'\in A\\ i\ne j}}
        G_D(u,y_i)G_D(u',y_j)
                \,\mu_D(\sigma_{A\setminus\{u,u'\}}
                              \sigma_{Y\setminus\{i,j\}}).         \tag{6}
$$
若二者均奇，$g_A=g_Y=0$，只需一条腿，
$$
      0\le c(A,Y)\le\sum_{u\in A,i}
             G_D(u,y_i)\mu_D(\sigma_{A\setminus\{u\}}
                                     \sigma_{Y\setminus i}).       \tag{7}
$$
奇偶不同时 $c=0$。

为证 (6)，在删图上用第一流源 $A\triangle Y$、第二流无源，双真空配分归一。由切换，$c(A,Y)$ 是总支撑中存在分量含奇数个 $A$ 站的质量。每枚这样的分量也有奇数个 $Y$ 站，且至少有两枚。各挑一对 $(u,y_i),(u',y_j)$，对选择取并和上盖。固定这两对，要求它们分别接通且在不同分量，切换到第二流源为这四站，第一流源剩余。切换保留总支撑。在第二流单独的支撑里，每一对也必相连，因为每个第二流分量含偶数个第二流源，另两根不可能进入。舍去其余条件，第一流给出 (6) 末因子。第二流两对分离的质量至多 $G_D(u,y_i)G_D(u',y_j)$，先揭第一对的整枚分量，剩余自由图上第二对二点由 GKS 补图。比较时第一对分量所带的余图无源配分恰是普通两源展开的权。由此得 (6)。奇数情形至少有一枚跨端分量，同样切换一次即为 (7)。重复站只挑约掉后留下的位置，再扩至全部位置均为非负上盖。可先用有限自由删图后耗尽。

## 余图协方差的次数分解

对数组 $a(Y)$ 记 $\|a\|_{(n)}^2=L_R^{-n}\sum_Y|a(Y)|^2$。每个固定 $A'$ 和偶数 $j$ 有
$$
 \|\mu_D(\sigma_{A'}\sigma_{Y'})\|_{(j)}^2
        =\mathbb E_D\left[d_{A'}
                   \left(L_R^{-1}\sum_{y\in Z}d_y\right)^j\right]\le M_j .
$$
这里只用 $|d_{A'}|=1$ 及幂次为偶数。因 (6) 中两条腿与剩余数组使用不同位置，对数组的二次范数用三角不等式，再按各位置分别求和，得
$$
 \begin{array}{ll}
 \|c(A,\cdot)\|_{(n)}\le C_m n(n-1) B_D\sqrt{M_{n-2}},
                                       &|A|,n\text{ 均偶},\ n\ge2,\\
 \|c(A,\cdot)\|_{(n)}\le C_m n\sqrt{B_D M_{n-1}},
                                       &|A|,n\text{ 均奇}.
 \end{array}                                                       \tag{8}
$$
每条腿的二次范数至多 $\sqrt{B_D}$，与其它位置落在同一个站也已经包括。$n=0$ 的协方差为零。

将 $f_K$ 展成 $d_A$ 的有限多线性组合，系数模至多一，项数至多 $2^{|Q_m|}$。远窗在源上的部分给定后是固定相位，余下按余弦展开，每个有序表的系数模至多 $W^n/(n! L_R^n)$，不要求源上相位小。每项精确满足
$$
  \operatorname{Cov}_D(d_A,d_Y)
      =2g_Ag_Y c(A,Y)+c(A,Y)^2 .                                 \tag{9}
$$
这里左侧按两份独立自旋的乘积场计算。第一项求和恰为 $2\operatorname{Cov}_{\mu_D}(\bar f_K,\bar h_K)$。它只用均偶的表，因为单份平均杀去奇数。由 Cauchy 及 (8)，第一项按 $L_R^{-n}$ 求绝对和至多
$$
                 2 C_m n(n-1) B_D \sqrt{M_n M_{n-2}} .
$$
均偶的第二项同样求和至多 $C_m^2 n^2(n-1)^2 B_D^2 M_{n-2}$，均奇的第二项至多 $C_m^2 n^2 B_D M_{n-1}$。补上 $W^n/n!$ 后各系数一致可和，按 (5) 取 $b>2W+1$ 并用两倍几何平均不超过和。故总协方差的模及单份协方差的模均为 $O(B_D)$，均偶的二次余项为 $O(B_D^2)$。应用 (4) 得 (1) 第一项、(2)，并将均偶二次余项积分压至 $O(q_R R^{-3})$。

## 分开空系数与奇次项

仍在固定 $K$ 下，将余图所有类型共同翻号。把 $f_K,h_K$ 按这个操作各分为偶部和奇部，记为 $f^\pm,h^\pm$。注意此处**不**翻转源分量。按余图总流分量的公平类型展开，$+$ 部只用偶数枚无源分量，$-$ 部只用奇数枚，且两部互相正交。因此
$$
 \begin{aligned}
   \operatorname{Cov}(a_f^0,a_h^0\mid K)
      &=\operatorname{Cov}(f^+,h^+\mid K)
         -\mathbb E\left[\sum_{\substack{|S|\ge2\\ |S|\ {\rm 偶}}}
                               a_f(S)a_h(S)\,\middle|\,K\right],\\
   \operatorname{Cov}(f^-,h^-\mid K)
      &=\mathbb E\left[\sum_{|S|\ {\rm 奇}}
                               a_f(S)a_h(S)\,\middle|\,K\right].
 \end{aligned}                                                     \tag{10}
$$
第一行最末项取绝对值再对 $\rho$ 积分，为 $O_{m,c_0}(R^{-3-2\alpha})$。确实至少两枚无源分量碰两端才有贡献，逐图用 Parseval 及两个测试的上确界。按 [fixed-vacuum.md (1)](fixed-vacuum.md) 标出一枚的未归一代价至多 $C_mR^{-3}$，标记后剩余自由删图再走一枚的概率至多 $C_m R^{-2\alpha}$，见 [odd-pair.md (6) 后](odd-pair.md#先标出一枚无源分量再用有号估计)。此步对依赖 $K$ 的测试仍成立。

对第一行的偶部只需 (9) 的均偶情形。因此实际有更精确的绝对界
$$
 \boxed{\quad
  \int\left|\operatorname{Cov}(a_f^0,a_h^0\mid K)
        -2\operatorname{Cov}_{\mu_D}(\bar f_K,\bar h_K)\right|\,d\rho
                     \le C R^{-3-2\alpha}.
   \quad}                                                         \tag{11}
$$
用了 $q_R\le C R^{-2\alpha}$。这也给出 (1) 第二项。对原测试，[odd-pair.md (1)](odd-pair.md#主结论) 已将所有非空项的**有号积分**压到 $O(R^{-3-\epsilon})$。与 (11) 和全协方差公式相加得 (3)。这里不把奇次有号上盖用于对 $K$ 的绝对积分。

## 仍缺的两项

取 [probe.md (1)–(2)](probe.md#读数与结论) 的任一充分长固定前缀，$r$ 充分大后固定。分别把两端测试代入 (3)，第一行右端与第二行积分项组成两张固定大小矩阵 $A_R,B_R$。由该文的整个自旋单位球比较及 [induction.md (14)](induction.md#固定起始半径与阈值)，
$$
  c\mathcal S(r,R)-C_r R^{-3-\epsilon}
       \le \|A_R+B_R\|\le C\mathcal S(r,R)+C_r R^{-3-\epsilon},
           \qquad \|B_R\|\le C_rR^{-3}.
$$
若 $E_2<3$，则 $\|A_R\|\asymp_r\mathcal S(r,R)$，没有 $E_2-e$ 的额外上限。即仅两枚完整无序源站集上的删图均值已检出全部低于三的第二能量可能性。该断言没有把每个删图均值局部化到本端。若 $E_2=3$，目前必须把 $B_R$ 也保留，此时上式仍检出合量。严格谱隙等价于合量各项逐项严格跨三。没有把 $O(R^{-3})$ 当成 $o(R^{-3})$，也没有从固定近盒常数直接推出统一上盖。
