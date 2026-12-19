# 有限程普适性研究入口

## 最近邻定理

[唯一共形极限](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Comparator/Unique.lean#L13)与[证明入口](https://github.com/TheoryLandscape/three-dimensional-ising-model-lean/blob/f339630163792719524599b8a05268244be3bf3a/UniqueCFT/Model/UniqueLimit.lean#L29)给出了最近邻端的目标场。按[非零极限的分类](https://github.com/TheoryLandscape/three-dimensional-ising-model/blob/0ba07c4ef6e8796826458b18cc4a89f8ba87ed48/QFTModel/Ising3D/QuantumFieldTheory/ScaleAndConformalCovariance/Definition.lean#L32)，同一自由态的不同非零弱极限只差一个正倍数。与另一枚核的比较仍是独立问题。

[lean-find](https://github.com/TheorySwampland/three-dimensional-ising--lean-index) 可按模块、名称和跨行声明检索。精确量词与依赖以对应版本的定义和证明为准。例如用 `lean-find unique_cft_limit` 定位主证明。

## 有限程候选

[旧稿总览](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/ATTEMPT.md#L92)与[核的范围](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/model.md)说明了有限程问题的设定。旧稿早于最近邻唯一性证明。以下是候选论证，采用时核对所需前提。

* [严格幂与四窗](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/power.md)处理非高斯子列。[非高斯 QFT](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/field.md)进一步使用镜像条件。
* [平面磁迹](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/plane.md)和[单面重建](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/single.md#L5)给出一种可能的归约。对适用的两枚核，若极限在一张平面上的全部线性磁迹联合律只差同一个正倍数，整场律也只差该倍数。跨核的面律比较尚缺。
* [共形提升](https://github.com/TheorySwampland/research-atlas-cache/blob/bacc75d7ef13f3b58ed085d159c893bee8aef3c1/problem/0013-three-dimensional-ising-limit/attempt/20261211-ising-kac-fold/conformal.md)需要尺度协变等前提。需区分特定子列、全格距收敛和跨模型同律。
