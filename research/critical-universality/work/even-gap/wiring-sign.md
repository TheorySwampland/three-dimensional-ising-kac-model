# 硬接线下的单侧比较

## 两种试验

在三维最近邻零场临界自由态 $\mu$ 中，固定一条 [bond-sign.md (4)](bond-sign.md#固定路径和键协方差) 的充分长有限路径，给其 $m$ 条键任取一个固定次序。记 $Z_i$ 为第 $i$ 条键的自旋积，$B=\sigma_0\sigma_{(0,0,1)}$ 为路径外的固定键积。以下试验只改路径上的耦合。取
$$
 W(u)=\prod_{i=1}^m(1+u_i Z_i),\quad
 D(u)=\mu W(u),\quad \mu_u=W(u)\mu/D(u),\qquad
 F(X,u)=\frac{W(u)}{D(u)}(X-\mu_u X).
$$
$u_i\in[-\tanh\beta_c,1]$。内点对应无量纲耦合 $\beta_c+\operatorname{arctanh}u_i$，左端是删键，右端是强制两站同号。记 $0<\lambda\le1$，加强取值 $b\lambda$，减弱取值 $-a\lambda$，$0<a\le\tanh\beta_c,\,0<b\le1$ 为固定常数。未点名的键均不动。定义两组有限试验表 $\mathcal T$，表项均记 $(X,u)$。

* **移动观测键。** 遍历 $S\subset[m]$，$|S|\ge2$。观测 $X=Z_{\min S}$，只改变 $S\setminus\{\min S\}$。取两个试验，先将所改各键全加强，再将其中排首位的一条改为减弱，其余依然加强。可取 $\lambda=b=1,\ a=\tanh\beta_c$，这时只用硬接线及至多一次删键。
* **固定观测键。** 要求 $a<\tanh\beta_c$。遍历非空 $S\subset[m]$。一直观测 $X=B$，只改 $S$，依次取其中最前 $j$ 条减弱，其余加强，$0\le j\le\min(2,|S|)$。此时仍可取 $\lambda=b=1$。

记 $\mathcal Q$ 为截止三含端点、去真空、翻号偶且立方不变的局部商，$\pi$ 为取相应对称部分、居中再取类的映射。固定商范数。对实对偶向量 $\ell$ 也用 $\ell$ 表示 $\ell\circ\pi$。使用以下两条已证输入。
$$
    \operatorname{span}\{\pi(Z_S):S\subset[m]\}=\mathcal Q,\qquad
    \pi(Z_i)=\pi(B)\ne0,\qquad Z_S=\prod_{i\in S}Z_i .            \tag{1}
$$
第一条由 [absolute.md](absolute.md) 的两线张成，路径每对站的自旋积是中间段各键积的乘积。第二条由 [bootstrap.md](../bootstrap.md#平移表示没有格点振荡) 截止三的平移与立方对称性。路径和 $m$ 与 $\lambda$ 及两端观测尺度无关。

令 $d=m-1$ 对应移动观测，$d=m+1$ 对应固定观测。若 $\ell(B)=0$，则**每个符号分别**有
$$
 \boxed{\quad\max_{(X,u)\in\mathcal T}\big(\pm\ell(F(X,u))\big)
 \ \ge c\sup_{(X,u)\in\mathcal U}|\ell(F(X,u))|
 \ \ge c'\lambda^{d}\|\ell\| .\quad}                             \tag{2}
$$
其中 $\mathcal U$ 放宽到每条路径键可以独立任取
$-\min(\lambda,\tanh\beta_c)\le u_i\le\lambda$，观测键仍然不动。移动时允许 $X$ 为路径上任一键积，固定时只取 $B$。常数仅依赖模型输入、路径、$a,b$ 和固定范数。因此用一次删键或两条减弱键试验中较小的那个符号，可以控制任意多条键同时减弱、加强时两个符号的响应。此结论在硬接线极限仍有统一常数。

## 移动观测的证明

置 $l_S=\ell(Z_S)$，则 $l_\varnothing=l_{\{i\}}=0$。全路径同号事件概率严格正，故在上述全参数区间 $D(u)$ 一致有正下界，也有常数上界。对 $X=Z_i,\,u_i=0$，直接展开
$$
  D(u)\ell(F(Z_i,u))
       =\sum_{T\subset[m]\setminus\{i\}}u_T
                  (l_{T\cup\{i\}}-(\mu_u Z_i)l_T),\qquad
     u_T=\prod_{j\in T}u_j .                                      \tag{3}
$$
令 $p=\max_{|S|\ge2}\lambda^{|S|-1}|l_S|$。由 (1) 得 $p\ge c\lambda^{m-1}\|\ell\|$。由 (3) 得 $\mathcal U$ 上的上盖 $Cp$。

反之，写 $M=\max_{\mathcal T}(-\ell(F(X,u)))_+$。对 $|S|$ 归纳证明 $\lambda^{|S|-1}|l_S|\le CM$。选 $i=\min S$，在两次试验中，(3) 除 $u_{S\setminus\{i\}}l_S$ 外，所有非零项由归纳均为 $O(M)$，起步 $|S|=2$ 时这些项全为零。剩余项依次为
$$
         b^{|S|-1}\lambda^{|S|-1}l_S,\qquad
       -a b^{|S|-2}\lambda^{|S|-1}l_S .
$$
两项各自至少为 $-CM$，故归纳成立。对 $-\ell$ 同理，得 (2)，包括 $\ell=0$ 时。此处没有用严格铁磁不等式，故可真正删去一条键。

## 固定观测的证明

记 $m(u)=\mu_u B$，$m_*=m(0)$。对 $S$ 的第 $j$ 个试验写 $m_j=m(u)$。有
$$
        |m(u)-m_*|\le C\lambda \quad ((B,u)\in\mathcal U),\qquad
                  m_j-m_{j+1}\ge c\lambda                         \tag{4}
$$
后式在相邻两个试验均有定义时成立。前式由有限乘积展开及 $D(u)$ 的正下界。后式中，记 $\rho$ 为将这两试验中发生变化的第 $i$ 条键恢复到原耦合所得的共同自旋律。则
$$
      m_j-m_{j+1}
        =\frac{(a+b)\lambda\,\operatorname{Cov}_{\rho}(B,Z_i)}
          {(1+b\lambda\rho Z_i)(1-a\lambda\rho Z_i)} .
$$
在 $\rho$ 中 $B,Z_i$ 两键均保持 $\beta_c$。路径上其余键耦合有固定正下界，允许加强至无穷。[bond-sign.md (5)](bond-sign.md#固定路径和键协方差) 中的简单回路同时包含全路径及 $B$。在普通 FK 表示中令回路上除两待测键外的其它键开、回路外碰到回路的键闭。这个有限条件的概率有统一正下界，因为所有可能硬接线的边都要求开，要求闭的边全是原耦合。如此两待测键收缩成平行边，相应条件开边协方差严格正且固定。其余图样的条件协方差非负，两条件开率对其余边单调，故由正关联得到无条件开边协方差的统一正下界。由 Edwards–Sokal 耦合再乘固定正因子即得自旋键积协方差下界。可在有限自由盒先证再耗尽，硬接线处也可对参数取连续极限。这就证明了 (4)。

置 $A_S=\ell((B-m_*)Z_S)$，$A_\varnothing=0$。展开得
$$
  D(u)\ell(F(B,u))=
            \sum_{T\subset[m]}u_T\big(A_T-(m(u)-m_*)l_T\big).     \tag{5}
$$
此时取 $p=\max_S\lambda^{|S|}(|A_S|+\lambda|l_S|)$，仍由 (1) 得 $p\ge c\lambda^{m+1}\|\ell\|$，由 (4)–(5) 得 $\mathcal U$ 上的上盖 $Cp$。

仍以 $M=\max_{\mathcal T}(-\ell(F(B,u)))_+$ 作归纳。单键时 $l_{\{i\}}=0$，两次试验给 $\lambda|A_{\{i\}}|\le CM$。对 $|S|\ge2$，由归纳假设及 (4)，(5) 中真子集的贡献均为 $O(M)$。将三次试验的剩余项分别除以 $a^j b^{|S|-j}$ 得
$$
       (-1)^j\lambda^{|S|}\big(A_S-(m_j-m_*)l_S\big)\ge-CM,
                 \qquad j=0,1,2 .
$$
相加相邻两式，先后得到 $\lambda^{|S|}(m_0-m_1)l_S\le CM$ 与
$\lambda^{|S|}(m_1-m_2)l_S\ge-CM$。由 (4) 得 $\lambda^{|S|+1}|l_S|\le CM$。代回头两式给 $\lambda^{|S|}|A_S|\le CM$。这证明了 $p\le CM$，再换号即为 (2)。控制固定观测时的归一化项只用相邻试验的严格单调差。

## 任意外端的原格比较

沿用 [proof.md](proof.md#问题和进度) 的 $r,R,K,f,h,f_0,h_0,k$ 和两侧全部对称性及支撑条件。设 $\|h\|_2\le1$，定义
$$
 h^*=h-\frac{K(B,h)}{K(B,h_0)}h_0,\qquad
 D_{X,u}(h)=\operatorname{Cov}_{\mu_u}(X,h^*),\qquad
 M_\lambda(h)=\min_{\pm}\max_{(X,u)\in\mathcal T}(\pm D_{X,u}(h))_+ .
$$
对上述两种试验，均有某个 $q>3$ 使
$$
 \boxed{\ \sup_{(X,u)\in\mathcal U}|D_{X,u}(h)|
                 \le C\big(M_\lambda(h)+R^{-q}\big) .\ }           \tag{6}
$$
而且 $0<\epsilon<q-3$ 时，
$$
 \sup_{\|f\|_2\le1}\left|K(f,h)-\frac{K(f,h_0)K(f_0,h)}{k}\right|
 \le C_\epsilon\left((r/R)^q+
         \lambda^{-d} r^{3+\epsilon}\big(M_\lambda(h)+R^{-q}\big)\right).
                                                                    \tag{7}
$$
这里 $r,R/r$ 充分大。常数除 (2) 所列依赖外可依赖 $q$，(7) 还可依赖 $\epsilon$。

确实，取 [bond-sign.md (9)–(11)](bond-sign.md#从固定基传至任意内测试) 的固定提升 $J$ 及 $q$，令 $\ell_R(w)=K(Jw,h^*)$。该稿已证 $\|h^*\|_2\le C$，且 $J\pi(B)$ 正是 $B$ 的立方平均居中，故 $\ell_R(\pi B)=0$。各 $F(X,u)$ 有固定支撑及一致上界，作立方平均后由该稿 (11) 一致得到
$$
 D_{X,u}(h)=\ell_R(\pi F(X,u))+O(R^{-q}).
$$
由 (2) 得 (6) 和 $\|\ell_R\|\le C\lambda^{-d}(M_\lambda(h)+R^{-q})$。再由该稿 (9)–(11) 及 $\|f_0\|_2+|K(f,h_0)|/k\le C$，以 $h^*$ 代 $h$ 估计原式，得到 (7)。

特别地，移动观测取 $\lambda=b=1,a=\tanh\beta_c$，只要全接线及至多删一键的指定试验中有一侧符号的上界为 $C_0 R^{-3-\delta}$，$\delta>0$，原题该 $h$ 对全部 $f$ 即有严格超过三的指数。取 $0<\epsilon<\min(q-3,\delta)$，可取 $\eta=\min(q-3,\delta)$。尚缺任意外测试的这个单侧上界。即使是硬接线，$h^*$ 的相减仍使它不能直接由 GKS 得到。
