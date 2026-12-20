# 用两处固定剂量的偶极场检验临界退相关

取 $J_t(v)=\mathbf1_{|v|_1=1}+t\mathbf1_{|v|_1=2}$，$0\le t\le1$，各取自身精确临界点的零场无限自由态。只在计算下述试验时，增强两条短键并在它们的端点加相反的实场。两次试验的差能保留短键协方差的临界六次幂，场强可以预先固定，也可用硬约束。比较的是每次固定两条键时原自旋的截断二点，先截断再对键求平均。

## 定义和结论

记 $D_i=\{v:|v|_1=i\}$，$i=1,2$，$z=Re_1$，$R$ 取充分大偶数。用[三项协方差](bond-minor.md)的 $U,V$，即 $E_i(x)=\tfrac12\sum_{v\in D_i}\sigma_x\sigma_{x+v}$，$U=E_1,V=E_2$，$C_{ij}=\operatorname{Cov}(E_i(0),E_j(z))$。写 $G(y)=\langle\sigma_0\sigma_y\rangle$，$q=G(z)$，$S_R=C_{22}-C_{12}^2/C_{11}$。

取 $0<s<1/2$，置
$$
             h=\tfrac12\operatorname{artanh}(2s),\qquad
             b=\tfrac12\log\cosh(2h).
$$
选择 $v\in D_i,w\in D_j$。在无量纲对数权中加上
$$
 b(\sigma_0\sigma_v+\sigma_z\sigma_{z+w})+
 h(\sigma_v-\sigma_0)\ \pm\ h(\sigma_{z+w}-\sigma_z).
$$
两条键都只增强，原来没有该键也允许。记两种场下的 $\operatorname{Cov}(\sigma_0,\sigma_z)$ 为 $\Gamma_\pm(v,w)$。也可取 $s=1/2$，此时以原律乘
$$
             (1+(\sigma_v-\sigma_0)/2)(1\pm(\sigma_{z+w}-\sigma_z)/2)
$$
后归一化，每端排除一类定向不一致，并给相反不一致以二倍权重。

定义对称矩阵及其余量
$$
 D_{ij}(s)=\frac1{8s^2}\sum_{v\in D_i,w\in D_j}
              \big(\Gamma_+(v,w)-\Gamma_-(v,w)\big),\qquad
 L_R(s)= D_{22}(s)-D_{12}(s)^2/D_{11}(s).
$$
矩阵记号 $D_{ij}(s)$ 与位移集 $D_i$ 区分。

**定理。** 采用[自旋差四阶累积量稿](cumulant-sign.md)的单层输入，特别是磁差分、严格滑动幂、热首项及原格站镜正性。对所有 $0<s\le1/2$ 有
$$
  D_{ij}(s)= C_{ij}+O(R^{-4}q^2),\qquad
       |S_R-L_R(s)|\le C R^{-4}q^2 .                              \tag{1}
$$
这些试验中的每一对固定短键都满足 $\Gamma_+(v,w)>\Gamma_-(v,w)$。进一步，存在 $s_*>0$ 使
$$
            cR^{-4}q^2\le S_R-L_R(s)\le CR^{-4}q^2
                          \qquad(0<s\le s_*).                      \tag{2}
$$
所有常数及充分大半径的门槛均对 $t,s$ 一致。由此对任意可测区间 $I_R\subset[0,1]$，
$$
 \left|R^3\int_{I_R}\sqrt{[L_R(s)]_+}\,dt-
                    R^3\int_{I_R}\sqrt{S_R}\,dt\right|
                \le C|I_R| R^{1-2\alpha}=o(1),\quad\alpha>1/2.    \tag{3}
$$
特别在[单镜稿](single-plane.md)列明的其余输入下，取任一固定剂量或硬约束。若对某个 $0<a\le1$，每个充分大二幂 $R$ 有
$$
                   \int_0^a L_R(s)\,dt\le0,                       \tag{4}
$$
则整个 $[0,a]$ 的归一磁场与最近邻同律收敛，包括全部 Schwartz 混合矩。事实上 (1) 给 $\int_0^a S_R\,dt\le C R^{-6-(4\alpha-2)}$，再用 Cauchy。若只问充分小的固定正区间，在[稀疏稿](minor-sparse.md)的输入下只需把 $a$ 换成 $1/\log R$，并在任意无穷列偶距上有 (4)。

## 每端一次真实改键

写 $X=\sigma_v-\sigma_0,Y=\sigma_{z+w}-\sigma_z$。由 $X=0,\pm2$ 的三个值直接可见
$$
            e^{b(\sigma_0\sigma_v-1)+hX}=1+sX .
$$
右端为单位均值。第二端类似。因此该试验只需计算一个各端一次的改权，且在硬约束端仍能用相同公式。写
$$
 \begin{array}{lll}
  u_v=G(v)-1,& u_w=G(w)-1,& T=E[XY],\\
  a_v=G(z-v)-G(z),&a_w'=G(z+w)-G(z),&
  C_{vw}=\operatorname{Cov}(\sigma_0\sigma_v,\sigma_z\sigma_{z+w}) .
 \end{array}
$$
$D_{ij}$ 的两端交换对称性来自 $x\mapsto z-x$ 和全翻号。展开两种截断二点，得
$$
 \Gamma_\pm=
 \frac{q\pm s^2(C_{vw}+u_vu_w)}{1\pm s^2T}
    -\frac{s^2(u_v\pm a_w')(a_v\pm u_w)}{(1\pm s^2T)^2}.
$$
故有精确恒等式
$$
 \begin{aligned}
 B_{vw}&=\frac{\Gamma_+-\Gamma_-}{2s^2},\qquad d=s^2T,\\
 (1-d^2)B_{vw}
  &= C_{vw}-qT-a_v a_w' +
       \frac{2d(u_v a_v+u_w a_w')-2d^2(u_vu_w+a_v a_w')}{1-d^2}.
 \end{aligned}                                                      \tag{5}
$$
磁差分给 $|a_v|+|a_w'|\lesssim q/R$，$|T|\lesssim q/R^2$。由[能量比较 (3)](../finite-thermal.md#记号与结论)，每一对 $C_{vw}\asymp p_t(R)^2\gtrsim R^{-2d_0}$，$d_0<2$。故 $|B_{vw}-C_{vw}|\lesssim R^{-2}q^2=o(C_{vw})$，证明了逐对严格正性。逐对界还差两次格距幂。

## 对固定剂量仍有两次额外抵消

记
$$
 H_i=\tfrac12\sum_{v\in D_i}(\sigma_v-\sigma_0),\qquad
 H_j'=\tfrac12\sum_{w\in D_j}(\sigma_{z+w}-\sigma_z).
$$
则由 (5) 有
$$
       D_{ij}(s)= C_{ij}-W_{ij}+O(s^2R^{-4}q^2),\qquad
 W_{ij}=q E[H_i H_j']+E[H_i\sigma_z]E[H_j'\sigma_0].               \tag{6}
$$
事实上 $d^2=O(s^4 R^{-4}q^2)$，所有自旋读数有界，故涉及 $d^2$ 的项都能按余项处理。线性 $d$ 项逐个取绝对值只得 $Cs^2R^{-3}q^2$。固定 $v$ 后却有
$$
   \sum_{w\in D_j}T
      =\sum_{w\in D_j}
      \big(G(z+w-v)-G(z-v)-G(z+w)+G(z)\big)=O(q/R^3).
$$
这是因为 $w$ 与 $-w$ 配对给两次差分，另有沿 $v$ 的一次差分。乘 $u_v a_v$ 后即达余项。固定 $w$ 也一样。这证明 (6)。再在两端各用两次差分，就有 $|W_{ij}|\le C R^{-4}q^2$。由 $C_{ij}\asymp p_t(R)^2\gg R^{-4}q^2$，首项与交叉项之比有界，余量也只改变 $O(R^{-4}q^2)$，得到 (1)。

## 立方平均的二次差分没有退化

给定固定有限支撑的实立方不变系数 $c_v$，有 $\sum_v c_v=0$，并设
$$
      \sum_v c_v v v^\top=\rho I,\qquad |\rho|\ge\rho_0>0 .
$$
允许系数依赖 $R,t$，只需有共同上界。写 $H=\sum c_v\sigma_v$，$H'=\sum c_v\sigma_{z+v}$。断言在原格上一致有
$$
                      E[HH']\asymp R^{-4}q.                        \tag{7}
$$
常数可依赖支撑、系数上界及 $\rho_0$。上界仍由两端各两次磁差分给出。对于下界，设沿反例列 $E[HH']=o(R^{-4}q)$。由立方不变性 $H'$ 为 $H$ 关于 $x_1=R/2$ 的反射。对任意紧含于 $\{y_1>1/2\}$ 的集合，$x/R$ 落在该集合时，[原格反射 Cauchy](single-plane.md#偶距离上的单调性) 给
$$
       |E[H\sigma_x]|^2
         \le E[HH']\,G((2x_1-R)e_1)=o(R^{-4}q^2).
$$
用立方变换，结论在 $|x/R|_\infty>1/2$ 的任意紧集上一致成立。

取 $R^{-3}\sum_x G(x)\delta_{x/R}/q$ 在穿孔空间的局部弱极限 $u(y)\,dy$，同时令 $\rho$ 收敛到 $\rho_*\ne0$。所引二点可比及滑动幂保证这样的子列存在，因每个紧环带上 $G(x)/q$ 有正的统一上下界，体积网格测度趋于 Lebesgue 测度。特别
$$
                 c |y|^{-2\gamma}\le u(y)\le C |y|^{-2\alpha}
                           \quad(|y|\ge2)
$$
几乎处处成立。取光滑紧支函数 $\phi$ 支在开集 $|y|_\infty>1/2$。有
$$
 \begin{aligned}
 0&=\lim_R \frac{R^2}{R^3q}\sum_x E[H\sigma_x]\phi(x/R)\\
  &=\lim_R \frac{1}{R^3q}\sum_x G(x)\,
                          R^2\sum_v c_v\phi((x+v)/R)
    =\frac{\rho_*}{2}\int u(y)\Delta\phi(y)\,dy .
 \end{aligned}
$$
最后一步只将差分移到测试上。故 $u$ 在此开集是谐函数，取光滑代表后上述上下界逐点成立。其半径 $r>2$ 的球面平均必为 $a+b/r$。由 $2\alpha>1$，两系数皆为零，违反正下界。得证 (7)。不需要变核磁场有纯幂极限。

现在取 $\mu=C_{12}/C_{11}$，$a=(-\mu,1)^\top$。由[热比例 (5) 及其末节](cumulant-sign.md#为何热比例严格小于八)，$\mu$ 有界且 $8-\mu\ge c>0$。$H_2-\mu H_1$ 的系数满足 (7) 的前提，$\rho=8-\mu$。因此
$$
                    a^\top W a\asymp R^{-4}q^2 .
$$
确实 (6) 的第二项在此方向为平方。写 $M=C-D(s)$，$e=(1,0)^\top$，由 $e^\top C a=0$，配平方给
$$
          S_R-L_R(s)=a^\top M a+\frac{(e^\top M a)^2}{D_{11}(s)}.
$$
用 (6) 先取充分小的固定 $s_*>0$，则第一项仍有同阶正下界，第二项非负，(2) 成立。式 (3) 直接由 (1) 和 $S_R\ge0$ 得到。

## 直接抽键的同向与反向试验

还可完全去掉 (4) 中对响应矩阵的相除。固定一条有界正函数 $\lambda=\lambda(t)$。每端独立抽一枚位移 $v$，每枚一步位移权为 $\lambda$，每枚二步位移权为一，各自除以 $Z=6\lambda+18$。一步位移将该端的偶极场反向，二步位移按原方向。记两端按此约定所得的截断二点为 $\Gamma_{\rm 同}$，再把第二端偶极场方向翻转所得为 $\Gamma_{\rm 反}$，横线表示事后对抽键求平均。由同时翻号及定义，有
$$
 \frac{Z^2}{8s^2}
        \big(\overline{\Gamma_{\rm 同}}-\overline{\Gamma_{\rm 反}}\big)
     =(-\lambda,1) D(s)(-\lambda,1)^\top\ge L_R(s).                 \tag{8}
$$
因此在 (4) 中用左边代替 $L_R(s)$ 仍充分。一种只用实际临界曲线的抽法是取
$$
                  \lambda(t)=-\frac{\beta_c'(t)}
                                {\beta_c(t)+t\beta_c'(t)} ,
 \qquad \beta_c(t)=\beta_c(J_t).
$$
由[临界切向公式](vertical-speed.md#输入和记号)几乎处处等于热比例 $\lambda_t$。这时 (8) 左端与真实临界切向 $A_t=V-\lambda_t U$ 在两处的协方差只相差 $O(R^{-4}q^2)$。若取 $\lambda=\mu$，则直接与 $S_R$ 相差这个量。另一选择是 $\lambda=D_{12}(s)/D_{11}(s)$，用试验本身的响应选择抽样率，(8) 取等。

式 (8) 中每一次 $\Gamma$ 都是铁磁图的普通截断二点，即使硬约束也可由有限实场和正改键取极限。未证同向的平均截断二点不超过反向。逐对固定键的严格正差不能决定 (8) 的符号，因为恰有一端抽中一步键时比较方向会翻转。
