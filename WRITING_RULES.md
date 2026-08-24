# 결과 해석 및 논문 섹션별 작성 규칙

이 문서는 `chaek-union/how-to-write-paper` 전체 가이드의 workflow를 기반으로, 분석 결과를 해석하고 논문의 각 부분을 작성하는 규칙을 정리한 문서입니다.

기반 원칙:

- 논문은 Introduction부터 쓰지 않는다.
- Main Figure 2개 이상이 준비되면 Results를 쓰기 시작한다.
- Figure 1개당 Results subsection 1개를 기본 단위로 삼는다.
- Methods는 분석과 병렬로 기록한다.
- Introduction과 Discussion은 서로 연결되므로 Results logic이 정리된 뒤 함께 작성한다.

원문 참고: https://github.com/chaek-union/how-to-write-paper

## 0. Guide-derived writing discipline

`how-to-write-paper`의 전체 장을 이 템플릿에서는 다음 규칙으로 적용한다.

- Figure는 논문의 설계도다. 완성된 결과만 기다리지 말고 skeleton figure와 panel message를 먼저 잡는다.
- Results는 `무엇을 발견했는가`만 쓴다. 분석 수행 과정, tool 사용법, parameter는 Methods로 보낸다.
- Results subsection 제목은 분석명이 아니라 발견을 담는다.
- 핵심 용어는 초반에 정의하고 manuscript, figure legend, supplementary material에서 같은 용어를 유지한다.
- 각 paragraph는 하나의 message만 갖고, 첫 문장은 가능하면 topic sentence가 되게 한다.
- AI가 만든 문장은 과장, 모호한 수사, 불필요한 `notably`, `surprisingly`, `collectively`류 요약문을 제거한 뒤 쓴다.
- Introduction은 broad context -> gap -> objective로 좁히고, Introduction에서 던진 질문은 Results와 Discussion에서 반드시 회수한다.
- Discussion은 Results 반복이 아니라 main finding의 의미, literature와의 관계, limitation, future direction을 정리한다.
- Limitation은 반성문처럼 나열하지 않고, 어떤 결론에 영향을 줄 수 있는지와 어떤 검증/보완이 가능한지를 같이 쓴다.
- Reference 조사는 프로젝트 단위로 관리하고, high-quality review로 큰 흐름을 잡은 뒤 primary research article로 핵심 근거를 채운다.

## 1. 전체 작성 순서

논문 작성은 다음 순서를 기본으로 한다.

```text
Project setup
  -> Table S1 시작
  -> Main Figure 2개 이상 준비
  -> Figure별 Results 작성
  -> 전체 Main Figure 완성
  -> Methods 병렬 정리
  -> Introduction + Discussion 작성
  -> Abstract, Title, Figure legends 정리
  -> Supplementary Information 정리
```

중요한 기준은 Figure입니다. Figure가 먼저 있어야 Results를 쓸 수 있고, Results가 명확해야 Discussion을 논리적으로 쓸 수 있습니다.

## 2. 결과 해석의 기본 단위

결과 해석은 figure 단위로 한다.

각 Figure마다 다음 질문에 답해야 한다.

```text
Figure:
Main message:
Biological/analytical question:
Input data:
Method:
Primary observation:
Statistical support:
Control or validation:
Limitation:
Conclusion sentence:
Next figure로 이어지는 문장:
```

해석할 때는 다음 순서를 따른다.

1. 이 Figure가 답하려는 질문을 한 문장으로 쓴다.
2. Figure에서 실제로 보이는 observation을 쓴다.
3. 통계, QC, validation이 그 observation을 얼마나 지지하는지 확인한다.
4. 과도한 해석이나 causal claim이 들어갔는지 확인한다.
5. 이 Figure가 논문 전체 story에서 맡는 역할을 정한다.
6. 다음 Figure 또는 다음 Results subsection으로 이어지는 연결 문장을 만든다.

## 3. Figure별 해석 규칙

### Main Figure

Main Figure는 논문의 core story를 전달해야 한다.

Main Figure에 들어갈 수 있는 결과:

- 논문의 핵심 질문에 직접 답하는 결과
- 독자가 반드시 봐야 논문을 이해할 수 있는 결과
- Results 흐름을 전개하는 데 필요한 결과
- Discussion에서 주요 해석으로 다시 등장할 결과

Main Figure에 넣지 않는 결과:

- 단순 QC만 보여주는 결과
- main claim을 보조하지만 독립적인 message가 약한 결과
- alternative method 또는 sensitivity analysis
- 너무 세부적인 technical validation

### Supplementary Figure

Supplementary Figure는 main claim을 보강한다.

Supplementary Figure에 들어갈 수 있는 결과:

- QC plot
- validation result
- alternative analysis result
- sensitivity analysis
- method detail
- main figure를 뒷받침하는 추가 evidence

Supplementary라고 해서 완성도를 낮추지 않는다. Reviewer는 Supplementary Figure도 main figure처럼 확인한다.

### Supplementary Table

Supplementary Table은 세부 data를 정리한다.

기본 규칙:

- `TableS1`은 sample metadata로 초반부터 만든다.
- Table은 가능하면 script로 자동 생성한다.
- Main manuscript에는 핵심 message를 figure 중심으로 쓰고, 세부 수치는 Supplementary Table로 넘긴다.
- Table legend에는 각 sheet의 의미와 column definition을 명확히 적는다.

## 4. Results 작성 규칙

Results는 Figure를 설명하는 섹션이 아니라, Figure를 근거로 발견한 내용을 논리적으로 전개하는 섹션이다.

기본 구조:

```text
Subsection title
  1. 질문 또는 분석 목적
  2. 사용한 data와 접근법
  3. 핵심 observation
  4. 정량적/statistical support
  5. control, validation, supplementary support
  6. 이 결과가 의미하는 좁은 결론
  7. 다음 결과로 넘어가는 연결
```

Figure 1개당 Results subsection 1개를 기본으로 한다.

예시 구조:

```text
Figure 1 -> Results subsection 1
Figure 2 -> Results subsection 2
Figure 3 -> Results subsection 3
Figure S1 -> 해당 main subsection 안에서 support로 언급
Table S1 -> sample/data description에서 언급
```

### Results에서 해야 할 것

- 실제로 관찰한 결과를 먼저 쓴다.
- 수치, 효과 크기, 방향성, p-value, confidence interval 등을 필요한 만큼 제시한다.
- Figure panel을 순서대로 따라가되, 단순 panel 설명으로 끝내지 않는다.
- Supplementary Figure/Table은 main claim을 지지하는 위치에서 호출한다.
- 각 subsection 마지막에 좁은 결론을 쓴다.
- 결과 claim은 대응하는 Figure/Table, summary statistic, script 또는 Methods note로 추적 가능해야 한다.

### Results에서 피할 것

- Introduction처럼 배경 설명을 길게 쓰는 것.
- Discussion처럼 의미를 과도하게 확장하는 것.
- Figure에 없는 내용을 주장하는 것.
- 통계적으로 약한 결과를 확정적으로 표현하는 것.
- 모든 panel을 기계적으로 나열하는 것.
- `Heatmap analysis revealed`, `DESeq2 showed`, `GO analysis demonstrated`처럼 tool이나 분석명을 주어로 쓰는 것.
- `To identify A, we performed analysis B and found A`처럼 순환 구조로 쓰는 것.
- `notably`, `surprisingly`, `collectively`, `altogether` 같은 수사를 습관적으로 붙이는 것.

## 5. Methods 작성 규칙

Methods는 분석과 동시에 작성한다.

Methods에 들어갈 내용:

- sample source와 inclusion/exclusion 기준
- raw data 처리 방법
- QC 기준
- alignment, quantification, variant calling 등 핵심 pipeline
- software, package, database version
- statistical model
- multiple testing correction
- visualization 방법
- 재현에 필요한 parameter
- input dataset, candidate set, run date, code commit 또는 script version
- random seed, sample order, rerun condition처럼 결과 재현에 영향을 줄 수 있는 조건

Methods 작성 원칙:

- 나중에 기억해서 쓰려고 하지 않는다.
- 분석 script를 만들거나 수정할 때 Methods note도 함께 업데이트한다.
- Results에서 언급한 모든 분석은 Methods에서 재현 가능해야 한다.
- 독자가 같은 data와 code로 같은 결과를 만들 수 있을 정도로 구체적으로 쓴다.
- 수치가 조금이라도 달라질 수 있는 분석은 input, version, execution condition을 함께 고정한다.

Methods에 쓰지 않는 것:

- 결과 해석
- 결과의 중요성
- background review
- discussion claim

## 6. Introduction 작성 규칙

Introduction은 Results가 어느 정도 정리된 뒤 작성한다.

기본 구조:

```text
1. 큰 연구 주제와 중요성
2. 현재까지 알려진 사실
3. 아직 해결되지 않은 gap
4. 이 gap이 중요한 이유
5. 이 논문이 사용하는 접근법
6. 이 논문이 답하려는 구체적 질문
```

Introduction의 마지막 문단은 Results의 첫 번째 Figure로 자연스럽게 이어져야 한다.

좋은 Introduction은 다음 질문에 답한다.

- 왜 이 주제가 중요한가?
- 무엇이 이미 알려져 있는가?
- 무엇이 아직 불분명한가?
- 왜 지금 이 data/approach가 필요한가?
- 이 논문은 정확히 무엇을 밝히려 하는가?

피해야 할 것:

- 모든 배경 지식을 다 설명하려는 것.
- Results에 나오지 않는 문제를 크게 제기하는 것.
- Discussion에서 다룰 해석을 미리 길게 쓰는 것.
- 논문의 실제 결과보다 큰 claim을 약속하는 것.
- 이후 Results와 Discussion에서 회수하지 않을 개념을 크게 제시하는 것.

## 7. Discussion 작성 규칙

Discussion은 Introduction에서 제기한 문제에 답하는 섹션이다.

기본 구조:

```text
1. Main finding 요약
2. 각 main finding의 해석
3. 기존 literature와의 관계
4. biological/clinical/technical implication
5. strength
6. limitation
7. future direction
8. 결론
```

Discussion 작성 순서:

1. Results subsection별 좁은 결론을 모은다.
2. 그 결론들을 2-4개의 main finding으로 묶는다.
3. Introduction에서 제기한 gap에 어떤 답을 주는지 쓴다.
4. 기존 연구와 일치하는 점과 다른 점을 정리한다.
5. 과도한 claim을 limitation으로 조정한다.
6. 마지막 문단에서 논문의 핵심 contribution을 다시 정리한다.

Discussion에서 해야 할 것:

- Results에서 실제로 보여준 내용만 해석한다.
- 기존 문헌과 연결한다.
- limitation을 숨기지 않는다.
- future work는 구체적이고 현실적으로 쓴다.
- primary finding, secondary finding, negative finding의 위계를 구분한다.
- 연구의 강점과 trade-off를 함께 쓴다.

Discussion에서 피할 것:

- Results를 반복해서 설명하는 것.
- 결과에 없는 causal claim을 하는 것.
- limitation 없이 과장된 conclusion을 쓰는 것.
- 새로운 결과를 처음으로 소개하는 것.
- future direction을 저자의 구체적 계획서처럼 쓰는 것.

## 8. Abstract 작성 규칙

Abstract는 가장 마지막에 쓴다.

기본 구조:

```text
Background:
Gap:
Approach:
Key results:
Interpretation:
Conclusion:
```

Abstract에는 논문의 핵심 결과만 들어간다.

규칙:

- Introduction에서 제기한 문제를 한두 문장으로 줄인다.
- Methods는 접근법 수준으로만 요약한다.
- Results는 가장 중요한 finding 2-4개만 쓴다.
- Discussion의 최종 interpretation을 마지막 문장에 압축한다.
- Abstract에만 있고 본문에는 없는 결과를 넣지 않는다.

## 9. Title 작성 규칙

Title은 마지막에 정한다.

좋은 title의 기준:

- main finding 또는 main question이 드러난다.
- 너무 넓은 claim을 하지 않는다.
- method만 나열하지 않는다.
- 검색 가능한 keyword가 포함된다.
- 논문의 실제 결과와 맞는다.

Title 후보를 만들 때는 다음 세 유형을 비교한다.

```text
Finding-focused title:
Question-focused title:
Method/data-focused title:
```

최종 title은 target journal의 style과 논문의 strength에 맞춰 선택한다.

## 10. Figure Legend 작성 규칙

Figure legend는 Figure를 독립적으로 이해할 수 있게 해야 한다.

기본 구조:

```text
Figure number and short title.
(A) Panel A 설명.
(B) Panel B 설명.
...
Data, n, group, statistical test, error bar, significance notation 설명.
```

규칙:

- 각 panel이 무엇을 보여주는지 명확히 쓴다.
- `n`, group definition, statistical test를 적는다.
- 색상, symbol, abbreviation을 설명한다.
- 결과 해석을 과도하게 쓰지 않는다.
- Legend만 읽어도 Figure의 data type과 비교 구조를 알 수 있어야 한다.

## 11. Supplementary Information 작성 규칙

Supplementary Information은 main manuscript를 보완하는 문서다.

포함할 수 있는 것:

- Supplementary Figure legends
- Supplementary Table legends
- 추가 Methods
- QC 또는 validation 설명
- extended result

규칙:

- Main text에서 언급한 Supplementary 자료와 번호가 일치해야 한다.
- Supplementary Figure/Table도 main 자료처럼 version 관리한다.
- Supplementary에 중요한 claim을 숨기지 않는다. 핵심 claim은 main text에 있어야 한다.

## 12. Section별 입력과 출력

각 섹션은 다음 입력을 받아 다음 출력을 만들어야 한다.

| Section | Input | Output |
|---|---|---|
| Results | Figure, Table, summary statistics | 관찰 결과와 좁은 결론 |
| Methods | Analysis script, parameter, QC rule | 재현 가능한 분석 설명 |
| Introduction | Research gap, target question | 왜 이 연구가 필요한지 |
| Discussion | Results의 좁은 결론, literature | 결과의 의미와 한계 |
| Abstract | 완성된 본문 | 전체 논문의 압축 요약 |
| Title | main finding, target journal | 논문의 핵심 신호 |
| Figure legend | final figure, stats, metadata | Figure 독립 해석 정보 |
| Supplementary Information | supplementary outputs | main text 보완 자료 |

## 13. 작성 전 점검표

Results를 쓰기 전:

- [ ] Main Figure 2개 이상이 있다.
- [ ] 각 Figure의 main message가 한 문장으로 정리되어 있다.
- [ ] Table S1이 시작되어 있다.
- [ ] Figure별 script가 있거나 만들 계획이 있다.

Methods를 쓰기 전:

- [ ] 사용한 software와 version을 기록했다.
- [ ] QC 기준을 기록했다.
- [ ] 주요 parameter를 기록했다.
- [ ] 통계 방법을 기록했다.
- [ ] input dataset, candidate set, run condition, script version을 기록했다.

Introduction/Discussion을 쓰기 전:

- [ ] Results subsection별 좁은 결론이 정리되어 있다.
- [ ] main finding 2-4개가 정리되어 있다.
- [ ] Introduction의 gap과 Discussion의 answer가 서로 대응한다.
- [ ] 과도한 claim과 실제 evidence 사이의 차이를 확인했다.

최종 점검:

- [ ] 모든 main claim은 Figure/Table로 뒷받침된다.
- [ ] 모든 Figure/Table은 script로 재현 가능하다.
- [ ] Supplementary 자료 번호와 본문 호출이 일치한다.
- [ ] Abstract에는 본문에 없는 결과가 없다.
- [ ] Title이 실제 결과보다 과장되어 있지 않다.
