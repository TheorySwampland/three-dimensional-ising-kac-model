# 在多个时长上消去一次角矩的次层

## 结论

沿用[一次球谐下界](dipole.md)的全部记号和输入。对任意固定 $\rho>0$，

$$
 E_2-e\ge c_\rho
    \frac{\kappa^{\,2+2q/\rho}}{(1+\log(1/\kappa))^{1+2p/3}} .
                                                                    \tag{1}
$$

因而对每个 $\alpha>2$ 都有 $E_2-e\ge c_\alpha\kappa^\alpha$。常数只依赖所选参数和前稿各项固定数据。这里 $\rho$ 可任意大，代价是在常数中用到至多 $B_3^2\exp(6(s+\rho))$ 次的多项式，其系数界还依赖 $g=\min(e-p,1-\Delta)>0$。本估计不要求知道任何次层的数值。它改善小 $\kappa$ 时的幂次，未给出跨三的下界。

难点是各个时长所用的正负部分并不固定。保留对半径的平均，并使用两端相同的角窗，便能把半径变化的误差写成差的平方。

## 半径平均

设 $\delta=E_2-e$，只需处理 $\delta<c_0\kappa^2$，其中 $c_0>0$ 稍后固定且小于 $2-e$。取前稿 (5)–(6) 的 $f,a_t,b_t,r_t$，特别是 $L(f)=0$。用横线表示对 $t$ 在长度趋于无穷的区间上取平均后沿共同子列取极限，端点取正则时刻。这里只用有限多个时长和有限多个有界函数，非负能量函数的平均由前稿 (7) 证明中的能量界控制，也能一并取子列。对有界函数，平均不受固定平移影响。由同一能量界，

$$
 \overline{N(r_t)^2}\le\delta,\qquad
 \overline{N(a_t)^2+N(b_t)^2}\le\delta .
$$

由前稿 (6)，$\overline{L(r_t)}\ge\xi_*\kappa/2-C\sqrt{2\delta}$。取 $c_0$ 充分小，再如前稿 (9) 取 $M\ge1$ 使 $\|Z_M-Z\|\le\xi_*\kappa/16$，仍有 $M\le C'(1+\log(1/\kappa))^{p/3}$。写 $L_M(X)=\langle\phi,Z_M X\rangle$。由 Jensen 不等式及 $L(f)=0$，

$$
       \overline{L_M(r_t)^2}-L_M(f)^2\ge c_1\kappa^2 .               \tag{2}
$$

对 $d>0$，置 $P_d=\exp(ed)T_d$，在 $\mathcal X$ 上 $0\le P_d\le1$。令 $m_t=\langle a_t,T_d b_{t+d}\rangle\ge0$。展开两部分，平均后首尾平移差为零，得

$$
 \overline{1-\langle r_t,P_d r_{t+d}\rangle}
       +4\exp(ed)\overline{m_t}
      =1-\langle f,P_d f\rangle\le d\delta .                        \tag{3}
$$

又对任意单位 $x,y$ 有 $\|x-y\|^2\le4(1-\langle x,P_d y\rangle)$。事实上差的 $P_d$ 型加两端各自的 $1-P_d$ 型等于右边一半，而差的 $1-P_d$ 型至多为两端相应型之和的两倍。故

$$
               \overline{\|r_t-r_{t+d}\|^2}\le4d\delta .           \tag{4}
$$

## 同一个线性泛函

对称有界算子 $K$ 上置 $\mathcal A(K)=\overline{\langle r_t,K r_t\rangle}-\langle f,Kf\rangle$。由对称性，展开时两项涉及 $f$ 的交叉配对在平移平均下相消，得到

$$
 \mathcal A(K)=4\overline{\langle a_t,K b_{t+d}\rangle}
      +\tfrac12\overline{\langle r_t-r_{t+d},K(r_t-r_{t+d})\rangle}.
                                                                    \tag{5}
$$

对 $u\ge0$ 取 $K_u=\exp(su)Z_M^*T_u Z_M$，按二次型限制在 $\mathcal X$。一次角窗截断后保留镜面及翻号对称性，故 $\|K_u\|\le B^2$。在 (5) 取 $d=u+6$，利用前稿 (10) 的双遮罩正性和 (3)–(4)，得到

$$
 |\mathcal A(K_u)|\le
       \big(M^2\exp(qu-6e)+2B^2\big)(u+6)\delta .                   \tag{6}
$$

这一式的误差是一阶 $\delta$。若先分别选择各时长的一对正负端点，只凭 (4) 移动其中一个端点会损失成平方根。

## 多项式

在 $Z_M$ 所到的两份均奇、交换反对称、第一面反号而其余两面不变的空间，把 $D-s$ 的不同正能量中小于 $\rho$ 的记成 $\mu_1,\ldots,\mu_n$。前稿证明 $\mu_i\ge g$，零层单重且为 $\phi$。由两面密度和 Hilbert–Schmidt 范数，

$$
      n\le\exp(6(s+\rho))\operatorname{Tr}T_6
        =\exp(6(s+\rho))\|T_3\|_{\rm HS}^2
        \le \exp(6(s+\rho))B_3^2 .
$$

末步用密度平方积分至多为密度上确界乘其积分。置

$$
 P(z)=\prod_{i=1}^n\frac{z-\exp(-\mu_i)}{1-\exp(-\mu_i)}
       =\sum_{j=0}^n c_j z^j,\qquad
 \sum_j |c_j|\le
   \left(\frac{1+\exp(-g)}{1-\exp(-g)}\right)^n=:C_P .
$$

空积取一。按谱定理，$\sum_j c_j K_{T+j}$ 在算子范数下与 $L_M^* L_M$ 的距离至多 $B^2 C_P\exp(-\rho T)$。因为零层的系数是 $P(1)=1$，被列出的各层全为零，其余层使用 $D-s\ge\rho$。在 (2)–(6) 共同取这有限组时长的子列。由 $|\mathcal A(K)|\le2\|K\|$ 和 (2)，取

$$
     T=\rho^{-1}\log(1+4 B^2 C_P/(c_1\kappa^2))
$$

便有

$$
  c_1\kappa^2/2\le
  \left|\sum_j c_j\mathcal A(K_{T+j})\right|
      \le C_\rho M^2 (T+1)\exp(qT)\delta .
$$

末项可用 $n$ 和 $C_P$ 的已列上界，完全去掉对未知中间谱的依赖。代入 $M,T$ 得 (1)。最后取 $\rho>2q/(\alpha-2)$ 吸收对数即得所述任意幂。这个改进仍用前稿 (6) 把两部分的超额能量误差与 $\kappa$ 比较，因此不能从这里排除能量二至三的额外标量。
