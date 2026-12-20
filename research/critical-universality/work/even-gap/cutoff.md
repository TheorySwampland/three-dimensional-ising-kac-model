# 固定二步正核比较中可整段删除的低频作用量

取 $A(z)=\mathbf1_{\{|z|_1=1\}}$，$B(z)=\mathbf1_{\{|z|_1=2\}}$，$J_t=A+tB$，$0\le t\le1$，$K_t=\beta_c(J_t)J_t$。下文直接比较各自临界点，允许固定 $t=1$。结论是磁场比较中两项外形不同的作用量都可删除整段低频，且删除后的误差在**整张周期图的自旋律**上幂次趋零。比较所用的磁窗还可以完全支在被删除的频率内。余下的问题是高频功率的联合倾斜如何改变低频磁窗的归一化分布。

## 周期图上的能量界

在边长 $L$ 的三维离散环面 $\Lambda_L$ 上记 $\mu_{t,L}$ 为 $K_t$ 的零场周期 Gibbs 律，频率 $k\in (2\pi/L)\mathbb Z^3\bmod 2\pi$ 取最短代表，写
$$
   Z(k)=L^{-3/2}\sum_{x\in\Lambda_L}\sigma_x e^{-ik\cdot x},
   \qquad D_K(k)=\sum_z K(z)(1-\cos(k\cdot z)).
$$
按无向边计数，删掉常数后 Gibbs 对数权为 $-\frac12\sum_k D_K(k)|Z(k)|^2$，因 $\sum_k|Z(k)|^2=L^3$。用[有限程的格点输入 (3)–(4)](../finite.md#所需的格点输入)及[全正壁磁上界](../finite-thermal.md#局部输入与有限程改动)，$q_s=G_t(0,\lfloor s\rfloor e_1)$，共同的 $1/2<\alpha<\gamma<3/4$ 满足
$$
 c(r/s)^{2\gamma}\le q_s/q_r\le C(r/s)^{2\alpha},\qquad 1\le r\le s.
$$
环面上两站相关至多 $C q_{1\vee d}$，$d$ 为环面最大范数距离。给定两站各自半径 $d/5$ 盒外，内部独立，单站条件均值由全正壁上盖 $C\sqrt{q_d}$，有界距离调常数。

取固定正整数 $j$，$1\ll\ell\le L/10$。则任意 $p\ge1$ 有
$$
 \boxed{\quad
 \left\|\sum_{|k|_2\le1/\ell}|k|_2^{2j}|Z(k)|^2\right\|_{L^p(\mu_{t,L})}
       \le C_j p L^3 q_\ell \ell^{-2j}.
 \quad}                                                            \tag{1}
$$
固定光滑非负函数 $\varphi$，支在半径 $1/4$ 的开球，积分非零。令 $v_x$ 为 $\varphi(x/\ell)$ 除以其格点和，$F_x=\sum_y v_y\sigma_{x+y}$。则 $|\widehat v(k)|\ge1/2$ 在指定频率成立，$\widehat v$ 是未归一化的 Fourier 和。由 Plancherel 及 $|k|_2^{2j}\lesssim_j\sum_i|1-e^{ik_i}|^{2j}$，左方随机量逐样本上盖于
$$
                    C_j \sum_{x,i}|\nabla_i^j F_x|^2 .
$$
这里 $\nabla_i$ 是坐标单位步差分。移到系数后每项至多 $C_j\ell^{-3-j}$，支撑半径不超过 $\ell$。先将系数逐项取绝对值，再由零场 GKS 和 Wick 配对上盖，整数 $p\ge1$ 时得
$$
 E|\nabla_i^j F_x|^{2p}
    \le (2p-1)!!\left(
        C_j\ell^{-6-2j}\sum_{a,b\in Q_\ell}
                         q_{1\vee |a-b|_\infty}\right)^p
    \le (C_j p q_\ell \ell^{-2j})^p.
$$
最后一步用 $2\gamma<3$。三角不等式及向上取整即证 (1)。

设 $Y$ 是任意实随机量，逐样本满足
$$
 |Y|\le \sum_j c_j\sum_{|k|_2\le1/\ell_j}|k|_2^{2j}|Z(k)|^2,
 \qquad
 \delta=\sum_j c_j L^3 q_{\ell_j}\ell_j^{-2j},
$$
其中有限多个固定 $j$，$c_j\ge0$。若 $\delta$ 充分小，则
$$
 \left\|\frac{e^Y}{E_{\mu_{t,L}}e^Y}-1\right\|_{L^2(\mu_{t,L})}
                                  \le C\delta .                    \tag{2}
$$
事实上第 $n\ge1$ 阶指数级数项的二范数至多 $(C n\delta)^n/n!\le(C'\delta)^n$。故 $e^Y-1$ 的二范数为 $O(\delta)$，分母为 $1+O(\delta)$。特别 (2) 是非线性换律控制，符号任意，可在远大于微扰窗口的固定参数差上使用。

## 真实端点的分频

记 $C(k)=8D_A-D_B$。逐项展开得
$$
 C(k)=4\left(\sum_i(1-\cos k_i)^2+
                     \sum_{i<j}(1-\cos k_i)(1-\cos k_j)\right)
           \asymp |k|_2^4 .
$$
因此精确有
$$
 D_{K_t}-D_{K_0}=a_tD_A-b_t C,\quad
 a_t=(1+8t)\beta_c(J_t)-\beta_c(J_0),\quad b_t=t\beta_c(J_t).
$$
这里 $b_t$ 只是曲率项的端点系数。两系数都有界，在 $t>0$ 时均正，$a_t$ 的严格性见[严格比较 (F6)](../finite-rank.md#含正最近邻时的严格比较)。选择
$$
 \frac3{2+2\alpha}<u_1<1,\qquad
 \frac3{4+2\alpha}<u_2<u_1,\qquad \ell_i=\lfloor L^{u_i}\rfloor .
$$
只保留下列两项功率，
$$
  P_1=\sum_{|k|_2>1/\ell_1}D_A(k)|Z(k)|^2,\qquad
  P_2=\sum_{|k|_2>1/\ell_2} C(k)|Z(k)|^2 .
$$
从**最近邻图**定义
$$
 \frac{d\nu_{t,L}}{d\mu_{0,L}}
    =\frac{\exp((-a_t P_1+b_tP_2)/2)}
           {E_{\mu_{0,L}}\exp((-a_t P_1+b_tP_2)/2)}.
$$
由精确对数权，$\nu_{t,L}$ 相对 $\mu_{t,L}$ 的密度为 (2) 形式，$Y$ 为略去的两段低频差取反。故
$$
 \boxed{\quad
 \left\|\frac{d\nu_{t,L}}{d\mu_{t,L}}-1\right\|_{L^2(\mu_{t,L})}
    \le C L^{-\delta_*},\qquad
 \delta_*=\min\{(2+2\alpha)u_1-3,(4+2\alpha)u_2-3\}>0 .
 \quad}                                                            \tag{3}
$$
在给定一致格点输入时，常数对 $0\le t\le1$ 一致。特别地，对总变差也有同阶上界。第二项曲率能量能删至更高的频率。这个结论并未在 $\mu_{0,L}$ 下直接用绝对值估计两项庞大的指数权。小量只出现在换到真实端点后的低频差。

## 归一磁场的充要比较

选小的 $\theta>0$ 使 $(1+\theta)u_1<1$，对任意实 $R\to\infty$ 置 $L=\lceil R^{1+\theta}\rceil$。对实 Schwartz 函数 $f$，把系数 $f(x/R)$ 在周期图上周期化，记作 $f_R$。取 $\ell_0=\lfloor\sqrt{R\ell_1}\rfloor$，以 $f_R^{<}$ 表示仅保留 $|k|_2\le1/\ell_0$ 的 Fourier 截断，令
$$
       M_f=\sum_{x\in\Lambda_L} f_R^<(x)\sigma_x,\qquad
       s_{\pi}^2=E_{\pi} M_p^2,\qquad
       \Psi_{\pi}(f)=E_\pi\exp(iM_f/s_\pi)
$$
其中 $p$ 是研究入口中固定的非负非零函数，$\pi$ 取 $\mu_{t,L}$ 或 $\nu_{t,L}$。这里所取的 $M_f$ 与 $P_1,P_2$ 在 Fourier 支撑上完全分开。记无限体积的目标特征泛函为
$\Psi^\infty_{t,R}(f)=E\exp(i X_{J_t,1/R}(f))$。则有 $\eta>0$ 使
$$
       |\Psi^\infty_{t,R}(f)-\Psi_{\nu_{t,L}}(f)|\le C_{f,p} R^{-\eta}.
                                                                        \tag{4}
$$
同一误差也适用于任意固定阶、固定有限组函数的归一化混合矩，常数可另依赖阶数和测试函数。

**截断。** 取 $m=\lfloor R^{1+\theta/2}\rfloor$。在 $\mathbb Z^3$ 上直接截到 $Q_m$ 的系数，和在周期图上先周期化再截到 $Q_m$ 的系数，对应的区别及尾项的一范数为 $O_N(R^{-N})$，对任意 $N$ 成立。另有
$$
 \left|\sum_x f_R(x)e^{-ik\cdot x}\right|
       \le C_n R^3(1+R|k|_2)^{-n}
$$
因为 $n$ 阶单位差分后的一范数为 $O_n(R^{3-n})$。沿频率最大坐标分部求和即可。故 $\|f_R-f_R^<\|_1\le C_n L^3 R^3(\ell_0/R)^n$ 同样为任意幂小。自旋模长为一，以上均是逐样本比较。

**周期化。** 仅在 $Q_m$ 上，$\mu_{t,L}$ 相对无限格律的密度与一相差至多 $C(m/L)^{2\alpha}$。事实上，将两种律分别对 $Q_{\lfloor L/5\rfloor}$ 外的固定厚壁条件化，壁内采用同一个 DLR 规格。在无限格用[偶混合 (5)](../finite.md#所需的格点输入)，内端为任一图样指标，外端为给定壁图样或其全翻图样的并。对应的条件概率与无条件概率相差相对量至多 $Cq_{\lfloor L/5\rfloor}/q_m$。所有有限壁图样均有正概率。利用周期律的翻号对称性按壁图样对混合就得结论。

**矩和分母。** 设 $S_t=R^3\sqrt{q_R}$。在无限体积，原磁窗 $M_{J_t,1/R}(p)$ 的二范数与 $S_t$ 可比。下界在 $p$ 有正下界的一枚小盒中选两片分开的子盒即可。一般 Schwartz 窗先将系数逐项取绝对值，二阶和上盖于 $C_fS_t^2$，因为对每个 $x$，
$$
 \sum_y |f(y/R)|G_t(x,y)\le C_f R^3 q_R .
$$
近项按半径 $R$ 内的二点求和，远项用 $G_t(x,y)\le C q_R$。再由 Wick 上盖，各固定阶矩都有相应的界。结合截断和周期化，这些界在周期端点也成立，且 $s_{\mu_{t,L}}$ 相对真实分母只差 $O(R^{-\alpha\theta})$。用 (3) 和 Cauchy，换为 $\nu_{t,L}$ 的各固定阶矩以 $S_t$ 为单位只改动 $O(L^{-\delta_*})$。分母对调及 $|e^{iu}-e^{iv}|\le |u-v|$ 证明 (4)，取 $\eta=\min(\alpha\theta,(1+\theta)\delta_*)$ 即可。归一化混合矩同理。

结论是固定 $t$ 时研究入口所要的全律同一等价于对每个实 Schwartz 函数 $f$，
$$
 \boxed{\quad
 \Psi_{\nu_{t,L}}(f)-\Psi_{\mu_{0,L}}(f)\longrightarrow0 .
 \quad}                                                             \tag{5}
$$
必要性由 (4) 及 $\nu_{0,L}=\mu_{0,L}$ 直接得到。充分性用最近邻全极限和核空间 $\mathcal S$ 上特征泛函的连续性定理。这是最近邻一个基准律上关于两项高频功率的比较，频带之间留有幂次间隔，因为 $\ell_0/\ell_1$ 按幂增长。

## 沿真实临界路径的形式

不必在最近邻权下估计大的指数。令 $\xi_f=M_f/s_{\mu_{t,L}}$，$E_t$ 指 $\mu_{t,L}$，置
$$
     T_{f,t}=e^{i\xi_f}-
          \tfrac i2 E_t[\xi_f e^{i\xi_f}]\,\xi_p^2 .
$$
由[临界耦合的 Lipschitz 界](../finite.md) 两系数 $a_t,b_t$ 绝对连续且导数有界。有限图上微分归一化分母，得几乎处处
$$
 \frac{d}{dt}\Psi_{\mu_{t,L}}(f)
        =\tfrac12\operatorname{Cov}_t(T_{f,t},-a_t' P_1+b_t' P_2)
               +O_f(L^{-\delta_*}).
$$
确实，若用全部频率，式子无误差，$\frac{d}{dt}\log s_{\mu_{t,L}}$ 正好给 $T_{f,t}$ 的第二项。由上面矩界，$\|T_{f,t}\|_2$ 有一致上盖，故 (1) 和 Cauchy 支付截频误差。取原周期图对应的 (4) 并积分就得
$$
 \Psi^\infty_{t,R}(f)-\Psi^\infty_{0,R}(f)
     =\tfrac12\int_0^t \operatorname{Cov}_v
        (T_{f,v},-a_v'P_1+b_v'P_2)\,dv+O_f(R^{-\eta}).              \tag{6}
$$
以上只用磁二点、全正壁和接线输入，不依赖热谱。式 (1) 对一级差分可严格跨过体积三的代价，其来源为 $2+2\alpha>3$。这只消掉了**低频部分**。虽然 (5)、(6) 的两端仅读不相交的 Fourier 模，自旋长度约束和临界关联都可使它们依赖。仍缺 (6) 中积分趋零的证明。
