# 从坐标站镜到体积平均的二点比较

设 $K$ 是三维整数格上的零场铁磁二体耦合。假定它平移不变，在坐标置换和独立变号下不变，跨度至多 $m$，$K(e_i)\ge c>0$。只要求每张过格点的坐标镜 $\theta$ 上有
$$
      K(x-y)\ge K(x-\theta y)
                \quad(x,y\text{ 在同一开侧且不同}).                  \tag{1}
$$
记无限体积自由态的二点为 $G(z)$，$q(r)=G(r e_1)$，$Q_r=[-r,r]^3$，$\chi_r=\sum_{z\in Q_r}G(z)$，$A_r=\chi_r/r^3$。本节证明对所有整数 $r\ge1$，
$$
       \boxed{\quad q(4r)\le C G(r,r,0),\qquad
                      q(16r)\le C G(r,r,r).\quad}                   \tag{2}
$$
常数只依赖 $m,c$，不需要面对角站镜或键中镜。特别地，
$$
             c' q(16r)\le G(z)\le C q(r)\le C' A_r
                         \qquad (|z|_\infty=r).                    \tag{3}
$$
对亚临界参数也成立，只要有效最近邻强度有上述下界。关键是把一张预测面上的非负权搬到两端之间的一组中介点，使电流二访的分母既保留原面内的能量又补足目标两腿。

## 两个有限图不等式

对零场铁磁 Ising 图，写 $G(x,y)$ 表示二点。若 $S$ 分隔 $a,b$，设
$$
      p_S(a)=\sup_{\lambda\ge0,\ \lambda\ne0}
       \frac{\sum_{v\in S}\lambda_v G(a,v)}
            {(\sum_{v,w\in S}\lambda_v\lambda_w G(v,w))^{1/2}} .
$$
由 [Huang，Theorem 3.1](https://hexagonmath.org/2612.02399v2) 的正预测不等式，
$$
             2G(a,b)\le(p_S(a)+p_S(b))^2,\qquad
             p_S(a)^2\le\sum_i p_{S_i}(a)^2                        \tag{4}
$$
对任一覆盖 $S=\bigcup_i S_i$ 成立。后一项由正权的交叉能量非负和 Cauchy 得到。前一项也可用[分隔的补偿式](bootstrap.md) (A2) 的二阶形式。对固定有限分隔集，可先在含有它的有限自由盒上计算，再作自由耗尽。固定 $S$ 时，正权可限制到总和为一，分母平方至少为 $1/|S|$。

另一个不等式允许任意有限组中介点 $z_v$。对图上两站 $o,X$ 及非负权 $b_v$ 有
$$
 \left(\sum_v b_v G(o,z_v)G(z_v,X)\right)^2
    \le 2G(o,X)\sum_{v,w} b_v b_w
                             G(o,z_v)G(z_v,z_w)G(z_w,X).           \tag{5}
$$
在 $oX$ 源加一份真空的双电流中，对包含两端的分量的加权访问量作 Cauchy，应用[一访与二访](finite-thermal.md#电流的一访与二访)的换源公式即可。二访有顺反两个次序，求和后相等。允许中介点重复，先将重合站的权相加即可。

因此对某片 $S_i$，若有一组中介点使对 $v,w\in S_i$，
$$
 G(o,z_v)\ge c_1 G(a,v),\qquad G(z_v,X)\ge c_1 G(a,v),\qquad
 G(z_v,z_w)\le C_1 G(v,w),
$$
就有
$$
                   p_{S_i}(a)^2\le 2 C_1 c_1^{-2}G(o,X).            \tag{6}
$$
确实令 $b_v=\lambda_v G(a,v)/(G(o,z_v)G(z_v,X))$ 代入 (5)。左侧为原预测分子的平方，右侧每一项的两个未消去的分母分别由一条腿的下界吸收。为 $b$ 作同样比较时，中介点可以另选。

## 两次搬移

由 (1)，对于 $z_i\ge0$ 有 $G(z+2e_i)\le G(z)$，见[镜像序的有限图证明](finite.md#镜像序和连续极限)。由 GKS 沿最近邻增添或删去一个有界位移改变 $G$ 至多固定倍。所以逐坐标有
$$
         |u_i|\le |v_i|+C_0\ (1\le i\le3)
                       \quad\Longrightarrow\quad G(v)\le C G(u).
                                                                    \tag{7}
$$
每坐标只补一次有界位移，常数与其余步数无关。

### 从轴到平面对角

以 $o=0$，$b=4r e_1$，先取 $r\gg m$，分隔集为 $Q_{r+m}\setminus Q_r$。它可分成固定数目的面片。每片用一固定的坐标置换与变号写成 $v=(r+l,s,t)$，$1\le l\le m$ 固定，$s,t$ 的绝对值至多 $r+m$。由 (7)，
$$
                G(o,v),\ G(b,v)\ \le C G(r,s,t).
$$
第二项中，若 $e_1$ 是切向，原来的该坐标绝对值最多 $r+m$，减去 $4r$ 后绝对值只会更大，若是法向也满足同样比较。再按 $s$ 的符号分片。

目标为 $X=(r,r,0)$，对每片取
$$
                         z_v=(r-|s|,\,|s|,\,t).
$$
两腿 $G(z_v)$ 和 $G(X-z_v)$ 按对称性相同，且由 (7) 均至少 $c'G(r,s,t)$。在同片内，
$$
       G(z_v-z_{v'})=G(s-s',s-s',t-t')
                                      \le C G(0,s-s',t-t').
$$
后者即原片二点的常数倍。由 (6)、(4) 得 (2) 第一式。

### 从轴到体对角

仍用上一分隔，取 $r=4a$。把 $s,t$ 各按正负及绝对值所在长度为 $2a$ 的整数区间再分片。减去区间的非负左端点，得到 $s',t'\in[0,2a]$，分别不大于 $|s|,|t|$。同片内每个坐标差的绝对值保持不变。改取目标和中介点为
$$
                      X=(a,a,r),\qquad z_v=(a-s',\,a-t',\,0).
$$
此时
$$
 \begin{aligned}
       G(z_v)&\ge c'G(a,a,0)\ge c'' q(r)\ge c'''G(r,s,t),\\
       G(X-z_v)&=G(s',t',r)\ge c'G(r,s,t),\\
       G(z_v-z_w)&=G(v-w).
 \end{aligned}
$$
第二个不等号正用刚得的平面对角比较。两腿无须相等，(6) 的选择使原预测权仍然适用。于是 $q(4r)\le C G(a,a,r)\le C'G(a,a,a)$。这就是 (2) 的第二式。所有有界小半径均可沿有限条最近邻键用 GKS 的统一下盖补齐。

最后由 (7) 得 $G(z)\ge c'G(r,r,r)$ 于 $Q_r$，以及 $G(z)\le C q(r)$ 于其表面。对 $r\ge16$ 取 $a=\lfloor r/16\rfloor$，则 $q(r)\le C q(16a)\le C'G(a,a,a)$，而 $\chi_r\ge c' a^3 G(a,a,a)$，即得 (3)。
