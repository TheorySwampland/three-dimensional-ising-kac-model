# 固定有限程临界磁化场的跨核比较

[题目](../ENTRY.md) · [已有证明的入口](../input/README.md)

**研究中。** 目标是固定 $J$，在 $a\downarrow0$ 的所有正格距上以同一 $p$ 做方差归一，比较全部 Schwartz 磁窗的联合律。本页区分实格结论、附加输入下的推论和未证命题。第一批结果尚未解决任何固定非零远邻扰动与最近邻同律的问题。

## 最近邻端

查阅本机与题给版本一致的 [UniqueCFT 定理](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Comparator/Unique.lean#L13)、[方差单位推论](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Model/Tangent.lean#L74) 与 [全格距化](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Limit/Equivalence.lean#L36)。每次固定同一个最近邻临界自由态 $\nu$。其 [NormalizationTest](https://github.com/TheoryLandscape/three-dimensional-ising-model/blob/0ba07c4ef6e8796826458b18cc4a89f8ba87ed48/QFTModel/Ising3D/Definition.lean#L127) 恰允许题设非零非负 Schwartz 窗。$\nu$ 的这个单位下有非零的唯一全极限 $X_{\rm nn}$。不同耦合的极限不能直接代入同一 $\nu$ 的分类。本单元未重新编译上游 Lean，也未将新增数学稿形式化。

## 现有比较

* [临界插值](../work/interpolation.md)式 (1)–(4) 给出任意有限程正键与近邻路的全阶比较、临界逆温的 Lipschitz 夹逼，以及只用最近邻输入的扰动窗口。式 (5) 以后的热切向结论另有前提。
* [条件能量集中](window.md)给一条更强的整盒分布结论，只要求最近邻模型的预测估计。用公开热谱预印本的临界输入时，比较尺度增加一个严格幂。两侧都能取自己的精确临界点，远邻强度仍须依赖格距。
* [有限程近核比较](../work/finite.md)从旧有限程手稿进入，得到以任一端局部磁化率计的整盒估计。有限程手稿保留其候选状态。

## 待闭合

对 $J_t=\mathbf1_{\{|x|_1=1\}}+t\mathbf1_{\{|x|_1=2\}}$，任一固定 $t>0$ 都已超出上面的扰动窗口。当前重点在辨别去掉热方向后，剩余局部能量在外推到半径 $r$ 时能否支付三维体积 $r^3$。单核射影唯一与跨核比较之间的差别正出现在此处。其他跨核途径另行归档。

## 固定核的检验

* [两色簇接触](../work/current.md)在有限图上把联合磁窗的变化写成异色簇接触和单簇定标项。包含原强度为零的长键。逐项估计不能替代有号积分。
* [齐次双层压强](../work/coupling.md)的主判据不需磁场振幅。设 $F_{ij}(t)$ 是两个独立临界层增加同址正竖键 $t$ 后每站对数配分的增量，$q_{ij}=F_{ij}^{-1}$。在列出的单层输入下，所求等价于 $q_{12}(u)^2/[q_{11}(u)q_{22}(u)]\to1$。已得到下界一与常数上界。
* [方块配分比较](../work/plane.md)在列间加入正键，以一列预定方块的三份配分函数检验同律。可选平行截面版，避免调用旧单面重建。与齐次双层版均适用于旧稿覆盖的 24 键核，仍欠反向估计。
* [联合反射正性](../work/surgery.md)给耦合判据。[共同铁磁扩张](../work/equivalence.md)讨论保持精确原格边际时的障碍。条件为正键图的共同边缘或其弱极限，未排除其他耦合。
