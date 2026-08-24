# Project Rules

이 규칙은 `chaek-union/how-to-write-paper` workflow를 기반으로 정리한 논문/분석 프로젝트 시작 규칙입니다.

## 1. Folder 분리

프로젝트 시작부터 두 공간을 분리합니다.

- `working/`은 분석 작업 공간입니다. Raw data, intermediate file, 탐색 script, log, 실패한 시도, 임시 output을 둡니다.
- `paper_PROJECT_NAME/`은 manuscript-ready deliverable 전용 공간입니다.

Paper folder에는 writing, sharing, submission에 필요한 현재 버전의 자료만 둡니다.

## 2. Paper Folder 구조

```text
paper_PROJECT_NAME/
├── Figures/
│   └── old/
├── Supplementary_Figures/
│   └── old/
├── Supplementary_Tables/
│   └── old/
├── Scripts/
├── Data/
└── old/
```

Review manuscript라면 `paper_PROJECT_NAME/` 대신 `review_PROJECT_NAME/`을 사용합니다.

## 3. File naming

명확한 version number를 사용합니다.

- Main figure: `Figure1_v1.pdf`, `Figure2_v2.pdf`
- Supplementary figure: `FigureS1_v1.pdf`, `FigureS2_v2.pdf`
- Supplementary table: `TableS1_v1.xlsx`, `TableS2_v2.xlsx`
- Manuscript: `Manuscript_PROJECT_NAME_Main_v1.0.docx`
- Methods: `Manuscript_PROJECT_NAME_Methods_v1.0.docx`
- Supplementary information: `Supplementary_Information_v1.0.docx`

Filename에 `final`, `real_final`, `final2`, `최종`, `진짜최종` 같은 표현을 쓰지 않습니다.

## 4. Version 규칙

Figure와 table은 integer version을 사용합니다: `v1`, `v2`, `v3`.

Manuscript는 manuscript version을 사용합니다: `v1.0`, `v1.1`, `v2.0`.

- 일반적인 수정은 minor version을 올립니다.
- 구조가 크게 바뀌면 major version을 올립니다.
- 공동저자 검토 파일은 initials가 붙은 patch version을 사용합니다. 예: `v1.0.1_JYA`.

이전 공식 버전은 가장 가까운 `old/` folder로 이동합니다.

## 5. Reproducibility

Paper folder에 들어가는 모든 figure와 table은 `paper_PROJECT_NAME/Scripts/`에서 재현 가능해야 합니다.

예시:

- `Figures/Figure1_v1.pdf`는 `Scripts/Figure1.R`에서 생성합니다.
- `Supplementary_Figures/FigureS1_v1.pdf`는 `Scripts/FigureS1.R`에서 생성합니다.
- `Supplementary_Tables/TableS1_v1.xlsx`는 `Scripts/TableS1.R`에서 생성합니다.

Paper folder의 `Data/`에는 paper output 재생성에 필요한 가벼운 summary data만 둡니다. Raw data는 `working/rawdata/` 또는 별도 storage에 둡니다.

## 6. Writing 순서

기본 작성 순서:

1. Project와 paper folder를 만든다.
2. 불완전하더라도 `TableS1_v1.xlsx`를 초반부터 시작한다.
3. Main figure를 최소 2개 준비한다.
4. Figure를 기준으로 Results 작성을 시작한다.
5. 모든 main figure를 완성하고, figure 하나당 Results subsection 하나를 작성한다.
6. Methods는 분석 세부사항이 생길 때 병렬로 작성한다.
7. Results logic이 명확해진 뒤 Introduction과 Discussion을 함께 정리한다.

## 7. Collaboration

최소 2개의 main figure와 구체적인 Results draft가 생긴 뒤 collaborator에게 공유합니다.

Word manuscript review 시:

- Track Changes를 켭니다.
- 검토 파일명에는 reviewer initials를 붙입니다. 예: `Manuscript_PROJECT_NAME_Main_v1.0.1_HJL.docx`.
- 질문, 불확실한 부분, 대체 문장은 comment로 남깁니다.

Review 반영 시:

- 모든 tracked change를 의도적으로 accept 또는 reject합니다.
- 해결된 comment는 삭제합니다.
- Reviewer initials가 없는 새 공식 버전을 만듭니다. 예: `Manuscript_PROJECT_NAME_Main_v1.1.docx`.

공식 current version은 reviewer initials가 없는 파일입니다.

## 8. 피해야 할 실수

- Raw data와 manuscript-ready file을 섞는 것.
- 탐색 분석 output을 paper folder에 넣는 것.
- `final` 또는 `최종` 파일을 만드는 것.
- `TableS1` 작성을 뒤로 미루는 것.
- Main, Methods, Supplementary Information을 하나의 큰 파일에 모두 쓰는 것.
- Track Changes 없이 다른 사람의 manuscript를 수정하는 것.
- Version plan 없이 여러 collaborator가 같은 공식 파일을 동시에 수정하는 것.

## 9. Evidence rules

논문 claim과 evidence를 항상 연결합니다.

- Results claim은 figure/table, statistic, input data, script, Methods note가 있을 때만 씁니다.
- Workflow 또는 method claim은 실제 실행 가능한 script, documented command, parameter가 있을 때만 씁니다.
- 구현되지 않았거나 계획 단계인 분석은 Results claim으로 쓰지 않습니다.
- 같은 분석을 다시 실행했을 때 값이 변할 수 있으면 seed, version, input order, sample set, dependency version을 기록합니다.

Paper output을 paper folder로 승격하기 전 확인할 항목:

- `working/`에 exploratory source와 log가 남아 있다.
- `paper_PROJECT_NAME/Data/`에는 재생성에 필요한 가벼운 summary input만 있다.
- `paper_PROJECT_NAME/Scripts/`에서 figure/table을 다시 만들 수 있다.
- Figure/Table legend가 metric, n, group, statistical test 또는 analysis condition을 설명한다.

## 10. Structure change rule

이 템플릿을 기반으로 한 프로젝트의 디렉토리 구조는 진행 중 바뀔 수 있습니다. 다만 구조를 바꿀 때는 다음 순서를 지킵니다.

1. `DIRECTORY_RULES.md`에 새 구조와 file placement 기준을 먼저 기록한다.
2. 기존 official output과 old version을 삭제하지 않고 이동 경로를 남긴다.
3. `README.md`, `AGENTS.md`, `START_CHECKLIST.md`, 관련 `docs/` 문서를 함께 업데이트한다.
4. Raw/intermediate/exploratory 영역과 manuscript-ready 영역의 경계는 유지한다.

## 11. Literature and reference rule

Reference 조사는 프로젝트 단위로 관리합니다.

- High-quality review 3-5편으로 field map과 gap을 잡는다.
- Core primary research article 10-15편으로 방법, 비교 대상, 결과 해석 근거를 채운다.
- 최근 1-2년 논문은 투고 전 다시 업데이트한다.
- Reference note에는 각 논문이 Introduction, Methods, Results interpretation, Discussion 중 어디에 쓰일지 기록한다.
- Predatory 또는 심사 기준이 불명확한 자료는 핵심 근거로 쓰지 않는다.
