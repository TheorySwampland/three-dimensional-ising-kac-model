# 两源局部检出跨过两倍磁维数

沿用 [parity-guard.md](parity-guard.md) 的 $D_K,A_K,Y,p,q_*$ 及 [local-source.md](local-source.md) 的两端余图增量 $A_i,B_j$。后者针对原来支撑在 $Q_{C_0r}$ 和 $Q_{R/C_0}^c$、上确界至多一、整体类型翻号偶、各自立方不变的读数。取 $\delta>0$ 对 [subinterval.md (1)](subinterval.md#命题) 与 [vacuum.md (2)](vacuum.md#结论) 同时成立，必要时减小它。设
$$
     d=2\Delta,\qquad
     q_0=\frac{q_*(d+\delta/2)}{q_*+\delta/2}>d.
$$
这里 $d$ 是数字，不指类型场。若 $p=E_2-e<q_0$，则存在 $c>0$，对每对可用指标，
$$
    |\operatorname{Cov}_\bullet(A_i,B_j)|
                   \le C\,Y(r,R)\,2^{-c(i+j)} .                  \tag{1}
$$
从而存在固定 $D_0>8$，
$$
 \boxed{\qquad
        A_K(D_0r,R/D_0)\asymp D_K(D_0r,R/D_0)\asymp Y(r,R).
       \qquad}                                                     \tag{2}
$$
特别是端点 $E_2=e+2\Delta$ 也包括在内。常数可依赖原固定几何、模型输入及 $q_0-p$。只用固定有限个 [probe.md](probe.md) 的窗，经两源局部删点、在余图对类型取均值，就够给出 (2) 的下盖。未证明 $e+q_0>3$。

## 错认时仍有的余图重量

令 $u_i=C_0r2^i$，$v_j=(R/C_0)2^{-j}$，增量按 [local-source.md](local-source.md#严格分离的展开) 定义。以下将 $A_i$ 视为两枚无序站集在 $Q_{u_i}$ 上的函数。第 $i$ 级及第 $i-1$ 级两次截断均取同一对站集的限制。若拿它去作用于局部近似记录，一定先做这种限制。定义
$$
    a_i=(g_{u_i}/g_r)^2,\qquad b_j=(g_R/g_{v_j})^2 .
$$

若两枚候选站集分别包含两枚真源的局部限制，则逐样本有
$$
     |A_i(\text{候选})|\le C a_i Z_i,\qquad
     0\le Z_i\le 1,\qquad \mathbb E_\bullet Z_i\le C2^{-\delta i},   \tag{3}
$$
其中 $Z_i$ 只用真源，所有这样的候选共用一个上盖。确实对 $i$ 大到留有固定缓冲，取
$$
   Z_i=\frac{d_D(Q_{C_0 r},Q_{u_i/4}^c)^2}{C a_i}
$$
并选足够大的模型常数 $C$。两次截断在这两组之间的键相同。按 [local-source.md 的偶密度比较](local-source.md#一端截断)，差额至多候选余图相应的接线二点平方乘常数。把所有删点补成独立公平号。第二组接线后，站集在该组内部的改动对接线二点没有影响。跨入该组的边仍在候选记录的范围内。因此候选删图的接线二点至多真源余图的值，由 GKS 补图即得。上确界由原格补图，均值由子环带增益。对前面固定有限个 $i$ 取 $Z_i=1$。外端同理用 $b_j Z'_j$。

## 把重量带进护环分档

先取
$$
          0<\gamma<1,\qquad 1<\lambda<q_*,\qquad
          p<\min\{d+\gamma\delta/2,\ (1-\gamma)\lambda\}.       \tag{4}
$$
取 $\gamma=(q_*-d)/(q_*+\delta/2)$ 后取 $\lambda$ 足够接近 $q_*$ 即可。记 $N=\lfloor\log_2(v_0/u_0)\rfloor,\ M=N-i-j$。若 $M$ 小于一个大固定常数，直接用 (3)，将两份 $Z$ 中较远一端取均值，得
$$
  |\operatorname{Cov}_\bullet(A_i,B_j)|
      \le C a_i b_j 2^{-\delta\max(i,j)} .
$$
结合 $a_i b_j\le C_\epsilon 2^{-(d-\epsilon)(i+j)}$ 与
$Y(r,R)\ge c_\epsilon2^{-(p+\epsilon)N}$ 即得 (1)。

下设 $M$ 充分大。从 $u=u_i, v=v_j$ 开始，完全按 [current-mixing.md (3)–(7)](current-mixing.md#与实图联络的两种误差) 和 [parity-guard.md](parity-guard.md#两种误差的乘积) 取局部近似记录的点质量增量 $L_s,M_t$，护环首次成功的指标分别写成 $l,m$。在点质量上分别积分 $A_i,B_j$。每个近似记录和真实记录都是 (3) 中的候选，因为真源到另一端有正整数路，且两枚真源分居异域。于是
$$
   |L_s(A_i)|\le C a_i Z_i\mathbf1_{I_s},\qquad
   |M_t(B_j)|\le C b_j Z'_j\mathbf1_{J_t} .                       \tag{5}
$$
末端补回真实记录的余项也一样，只把事件换为无源分量越过末壁。这里 $I_s,J_t$ 从当前 $u,v$ 起算。

说明分档证明仅需的两处改动。

1. 护环互隔且成功的项，先取单端的绝对质量。对内端所需事件 $E=I_s\cap B_s(l)$，有
$$
   \mathbb E_\bullet[Z_i\mathbf1_E]
   \le (\mathbb E_\bullet Z_i)^\gamma\Pr_\bullet(E)^{1-\gamma}
   \le C 2^{-\gamma\delta i-(1-\gamma)\lambda l}.
$$
外端同理。按整数奇偶替换及 [uniform.md (2)](uniform.md#四组权)，这一对分档的协方差绝对值至多
$$
   C a_i b_j\,2^{-\gamma\delta(i+j)-(1-\gamma)\lambda(l+m)}
         Y(u_{i+l},v_{j+m}).                                      \tag{6}
$$
这里先把**局部**标量 $L_s(A_i), M_t(B_j)$ 分正负部再作替换。$Z_i,Z'_j$ 仅作原概率下均值的上盖，不作为替换所用的局部权。
2. 余项、截面靠近、等待到头、护环重叠的档，在原分档证明中均有必要事件 $E$ 的概率上盖 $C2^{-\lambda M}$，或在边际积中有同一乘积概率上盖。对联合律和边际积均有
$$
   \mathbb E[Z_i Z'_j\mathbf1_E]
          \le C2^{-\gamma\delta(i+j)/2-(1-\gamma)\lambda M}.
$$
这里直接对 $Z_i Z'_j$ 使用同一插值，因其均值至多两个单端均值中的较小者。只需一端余项时，另一端的完整或末次近似标量仍有 (3)。总费用至多
$$
     C (M+1)^4 a_i b_j 2^{-\gamma\delta(i+j)/2-(1-\gamma)\lambda M}.
                                                                  \tag{7}
$$

由 [current-mixing.md (8)](current-mixing.md#与谱幂比较)，(6) 中的 $Y$ 至多
$C_\epsilon Y(r,R)2^{(p+\epsilon)(i+j+l+m)}$，起始固定倍变化只改常数。再用 (4)，先取 $\epsilon$ 充分小，对 $s\le l,t\le m,l,m$ 求和得到 (1) 的上盖。(7) 用 $Y(r,R)$ 的下盖及 $N=M+i+j$ 同样得到 (1)。多项式由 $M$ 上的严格幂隙吸收。

## 只留固定端区

采用 [probe.md (2)](probe.md#读数与结论) 的固定前缀。按 [vacuum.md (2)](vacuum.md#结论) 及 [local-source.md (1)](local-source.md#一端截断)，换成两源均值再截断到末壁的总协方差损失至多
$C (g_R/g_r)^2(r/R)^\delta=o(Y(r,R))$，因为 $p<d+\delta$。故前缀中有一对末次截断读数的绝对协方差至少 $c_1Y(r,R)$。由 (1) 取固定 $m_0$ 大到舍去 $i>m_0$ 或 $j>m_0$ 的项共损失不到一半。剩下的和仍是两次有界局部读数的协方差，取 $D_0=C_0 2^{m_0}$。这证明 (2) 下盖，上盖由 [parity-guard.md (1)](parity-guard.md#结论) 及 $p<q_*$ 直接给出。
