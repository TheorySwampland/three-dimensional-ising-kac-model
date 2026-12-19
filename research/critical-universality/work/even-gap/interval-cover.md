# 多段穿越的乘积幂与两源局部检出

## 结论

取 [distant-deletion.md](distant-deletion.md) 的
$$
       d=2\Delta,\qquad b=3+\theta-e,\qquad
                   q_1=\min\{b,d+\delta\}.
$$
这里 $3\delta<d$，并取同一个 $\delta$ 使 [vacuum.md (2)](vacuum.md#结论) 也成立。沿用 [current-mixing.md](current-mixing.md#结果) 的两源无序站集记录、变差 $D_K$、有界协方差 $A_K$、$Y=\mathcal S/k$ 和 $p=E_2-e$。则对任意 $0<q<q_1$，
$$
         D_K(u,v)\le C_q\{Y(u,v)+(u/v)^q\}.
                                                                    \tag{1}
$$
若 $p<q_1$，有 $D_K(u,v)\le C Y(u,v)$，并存在固定 $D_0>8$ 使
$$
        \boxed{\quad A_K(D_0r,R/D_0)\asymp D_K(D_0r,R/D_0)
                               \asymp Y(r,R).\quad}                \tag{2}
$$
特别地，对固定的子环带增益 $\delta$，在上述范围内，局部检出不再损失其中任何固定比例。乘回 $k$ 后的余项幂可取任意小于 $\min\{3+\theta,e+2\Delta+\delta\}$ 的值。后一项仍未证明大于三。

## 任意多段的同时要求

用二进对数半径测长度。两根带之间给出 $n$ 个内部不交的区间，总长为 $L$。每段要求下面两种事件中的指定一种。

* 一枚完整无源正整数分量碰两端，称为无源段。
* 诱导实图中某一域有至少三枚不同贯穿，称为实图段。

不同段可用同一枚分量，亦可指定不同域。允许舍弃各段首尾固定长度和短段。取 $0<\lambda<q_1$，则有
$$
         \mathbb P_\bullet(\text{全部要求})\le C_\lambda^{n+1}
                                            2^{-\lambda L}.       \tag{3}
$$
常数与各段长度及相互间隙无关。首尾过于靠近根带时先削除固定长度。若两侧各有 [distant-deletion.md (5)](distant-deletion.md#从改动侧向内逐段查找) 形式的非负局部量 $F,G$，其所在块都通过，所有指定段在两块的中间且留固定缓冲，仍有
$$
  \mathbb E_\bullet[F G\mathbf1_{\text{全部要求且两块通过}}]
      \le C_\lambda^{n+1}2^{-\lambda L}
                            \mathbb E_\bullet F\,\mathbb E_\bullet G.
                                                                    \tag{4}
$$
只取一侧亦可。这里必须有两个通过块各自的后段无源检查，才会保证标记删集留在局部量之外。

证明采用 [distant-deletion.md 的区间表](distant-deletion.md#同时给所有失败段计费)。每个区间削去固定长后取整数长度，删去间隙拼接为 $L'$ 格。对每一无源段指定见证，要求段长至少某个固定大常数。删去被包含的投影区间后，留下 $m\le n$ 枚互异完整无源分量，其首末格严格同时递增。记投影并长 $V$，按此次序第 $j$ 枚新覆盖 $h_j$ 格。给定标记分量后，未覆盖的实图段按该稿 (4) 的逐段移除论证得
$$
                   C^{n+1}2^{-b'(L'-V)},\qquad b'<b.
$$
两端局部量如存在，先用该稿 (3) 各提出一次。具体地，两个局部量都可先经奇偶消去，再把远端实记录和删键条件合并为非负权。所有选中的标记见证必不碰这两块的局部量及其护环，因它们要在两块之间贯穿而两块的后段通过。保留这个对标记位置的限制，删去其它通过条件即可。

这里改变标记数的估计。第 $j$ 步给定前面各枚**完整无源分量**，不预先给真源。剩余两源律删去这些分量，且所有删除都在新覆盖尾段近侧。取尾段首末格之间的实际环带，内端再向外让出固定长度，这样删集与该环带有充分的固定倍率缓冲。由 [distant-deletion.md (1)](distant-deletion.md#结论) 的内端删键版本，结合给定真源后的双真空接线平方及几何尾，下一枚符合条件的分量数的条件期望至多
$$
                           C 2^{-a'h_j},\qquad a'<d+\delta .
$$
当新增长度太短时仍要求此枚分量穿过它的整个首末格之间，那里至少含一个原来长度足够的无源段，直接用补图的几何尾。此时无需对该整段使用远端删键估计。逐次按计数测度求和，整张表的上盖遂为 $C^{n+1} 2^{-a'V-b'(L'-V)}$，另有 (4) 所示局部均值因子。注意这是阶乘矩的逐步求和，不是按最早满足某条件的分量作条件化。

选 $\lambda<\min(a',b')$。对任意 $0<t<1$，区间表数至多
$$
          \sum_{m=0}^{n}\binom{L'}m^2
                         \le t^{-2n}(1+t)^{2L'} .
$$
取 $t$ 小使 $2\log_2(1+t)<\min(a',b')-\lambda$。首尾取整只损 $O(n)$ 个格，故得 (3)–(4)。

## 接线重量不再与分档概率作插值

在上述 $n$ 段以前和以后，各另取一段，长度为 $i,j$，各段依次从近根朝外、从远根朝内编号。令 $Z,Z'$ 为这两段的 $Z_D$，见 [distant-deletion.md (2)](distant-deletion.md#三种工具)。则
$$
   \boxed{\quad
      \mathbb E_\bullet [Z Z'\mathbf1_{\text{全部要求}}]
            \le C_\lambda^{n+1}2^{-\lambda L-\delta(i+j)} .
          \quad}                                                    \tag{5}
$$
单侧亦可。为证明 (5)，分别从两段靠中央的一侧按 [distant-deletion.md 的三段检查](distant-deletion.md#从改动侧向内逐段查找) 退回查找。固定大 $H$ 及块间缓冲 $c_0$。若两端合计 $k$ 块失败，每块指定一处失败，便在原有 $n$ 个要求上增加 $k$ 个长 $H$ 的要求，选择数至多 $3^k$。通过块贡献 (4) 两端局部量，期望乘积至多
$$
              C 2^{-\delta(i+j)+(3H+c_0)\delta(k+2)+O(1)}.
$$
没有通过块的一端改用 $Z\le C$，上式仍然成立。取 $3\delta<\lambda'<q_1$，$\lambda'\ge\lambda$，用 (4) 的 $\lambda'$ 次幂计算。先选定 $\lambda'$ 再选 $H$ 充分大，所有额外档的级数被
$$
            C_H\sum_{k\ge0}(k+1)
               \left(3 C_{\lambda'}2^{-(\lambda'-3\delta)H+c_0\delta}
                         \right)^k
$$
控制，证得 (5)。两端所测接线段缩短各自固定对数长度无碍。若待估区域只含固定个相接段，(5) 没有任何随尺度增长的常数。这里没有令两段的真源记录或接线变量独立。

## 对局部站集的应用

先证 (1)。按 [current-mixing.md (3)–(7)](current-mixing.md#与实图联络的两种误差) 的记号，改用 [parity-guard.md](parity-guard.md#固定护环的精确消去) 每域一至两枚贯穿的成功条件。在分档预算中，从两端起算，取无源错认的距离为 $s,t$，再等候到护环成功的总距离为 $l,m$。所需的四个必要条件只占四个相邻段。

1. 内端的 $I_s$ 要求无源分量走过 $s-O(1)$。
2. 内端在第 $l$ 层以前未成功，要求其后一域三枚实贯穿走过 $l-s-O(1)$。这是取最后一处尚未成功的整个诱导环带。
3. 外端反向给出长度 $t-O(1)$ 与 $m-t-O(1)$ 的另两段。

只要 $l+m\le M-O(1)$，其中 $M=\lfloor\log_2(v/u)\rfloor$，由 (3) 得 $C_\lambda 2^{-\lambda(l+m)}$，适用于每个 $\lambda<q_1$。单端同理。若等候段相撞，缩短两段至总长 $M-O(1)$ 后仍有相同的必要条件。若无源段本身相撞，将它们缩短到总长 $M-O(1)$ 即可，允许两端的见证是同一枚。因此余项、未成功及相撞各档都付 $C_\lambda 2^{-\lambda M}$。边际积使用单端上盖再相乘。在互隔且成功的档，奇偶替换及 [uniform.md (2)](uniform.md#四组权) 给出与原稿 (7) 相同的
$$
                     C Y(2^l u,2^{-m}v)2^{-\lambda(l+m)}.
$$
按 [current-mixing.md (8)](current-mixing.md#与谱幂比较) 求和。取 $q<\lambda<q_1$ 便得 (1)，若 $p<q_1$ 则另取 $p<\lambda<q_1$ 得无余项的 $C Y(u,v)$。

再用 [weighted-source.md](weighted-source.md#错认时仍有的余图重量) 的 $A_i,B_j,a_i,b_j$。对读数增量，从 $u_i=2^i C_0r$ 和 $v_j=2^{-j}R/C_0$ 起做上段的分档，$M=\lfloor\log_2(v_j/u_i)\rfloor$。对任一候选记录的增量绝对值都有 $C a_i Z,C b_j Z'$ 的上盖，其中 $Z,Z'$ 正是本篇 (5) 的真源接线重量，段长为 $i-O(1),j-O(1)$，前面有限项取一。若 $M$ 足够大，在原来的 (6)–(7) 处直接用 (5)。对于互隔且成功的档，只要分别对两端的单端均值使用 (5)，因为奇偶替换后相对协方差由单端均值的乘积控制。对于相撞及余项，使用联合式 (5)。这样得到
$$
 \begin{aligned}
  |\operatorname{Cov}_\bullet(A_i,B_j)|
    &\le C a_i b_j 2^{-\delta(i+j)}
       \left[(M+1)^4 2^{-\lambda M}\right.\\
    &\hspace{27mm}\left.+
       \sum_{l+m\le M-c_1}(l+1)(m+1)
          2^{-\lambda(l+m)}Y(u_{i+l},v_{j+m})\right] .             \tag{6}
 \end{aligned}
$$
若 $M$ 不足，直接把两端接线段削至互隔，退化的单端用常数上盖，总长度仍有 $\min(i+j,N)-O(1)$，其中 $N=\lfloor\log_2(v_0/u_0)\rfloor$。用 [distant-deletion.md (2)](distant-deletion.md#三种工具) 的子段比较和 (5) 空要求的情形，得
$$
 |\operatorname{Cov}_\bullet(A_i,B_j)|
       \le C a_i b_j 2^{-\delta\min(i+j,N)} .
$$
边际积甚至可保留全长。

当 $p<q_1$，取 $p<\lambda<q_1$，再按 [current-mixing.md (8)](current-mixing.md#与谱幂比较) 求和。在 (6) 中用 $a_i b_j\le C_\epsilon2^{-(d-\epsilon)(i+j)}$，对 $Y$ 留 $p+\epsilon$，足够小的 $\epsilon$ 后仍有 $\lambda-p-\epsilon>0$、$d+\delta-p-2\epsilon>0$。对 $i+j\ge N-O(1)$，另有 $d-\epsilon>0$ 控制超过 $N$ 的部分。由 $Y(r,R)\gtrsim_\epsilon 2^{-(p+\epsilon)N}$，统一得到
$$
      |\operatorname{Cov}_\bullet(A_i,B_j)|
                    \le C Y(r,R) 2^{-c(i+j)},\qquad c>0 .
$$
最后按 [weighted-source.md 末节](weighted-source.md#只留固定端区)，用固定 [probe.md](probe.md) 前缀，末壁截断及无源积分误差为 $O((g_R/g_r)^2(r/R)^\delta)=o(Y(r,R))$。只保留两端固定数目的增量即得 (2)。整个证明没有对磁对可见性或第二层重数作附加假设。
