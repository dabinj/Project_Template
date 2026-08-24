# 프로젝트 디렉토리 구성 규칙

이 문서는 새 연구/분석/논문 프로젝트를 시작할 때 적용할 directory layout 규칙입니다. 목적은 raw data, 분석 작업, manuscript-ready output, 문서, script가 서로 섞이지 않게 하는 것입니다.

## 1. 최상위 구조

새 프로젝트 repository는 다음 구조를 기본으로 합니다.

```text
PROJECT_NAME/
├── AGENTS.md
├── DIRECTORY_RULES.md
├── PROJECT_RULES.md
├── START_CHECKLIST.md
├── docs/
├── paper_PROJECT_NAME/
├── scripts/
└── working/
```

Review manuscript 프로젝트라면 `paper_PROJECT_NAME/` 대신 `review_PROJECT_NAME/`을 사용합니다.

## 2. 최상위 파일의 역할

```text
AGENTS.md
```

Codex가 이 repository에서 작업할 때 따를 규칙입니다. Project setup, file placement, versioning, 삭제 금지 원칙을 적습니다.

```text
DIRECTORY_RULES.md
```

Directory 구조와 file placement 기준을 정의합니다. 새 folder를 만들기 전에 먼저 이 문서를 확인합니다.

```text
PROJECT_RULES.md
```

논문/분석 프로젝트 운영 규칙입니다. Versioning, collaboration, reproducibility, writing order를 포함합니다.

```text
START_CHECKLIST.md
```

새 프로젝트를 시작할 때 확인할 checklist입니다.

## 3. `working/` 규칙

`working/`은 분석 작업 공간입니다.

```text
working/
├── README.md
├── rawdata/
├── scripts/
├── results/
└── tmp/
```

### `working/rawdata/`

Raw data 또는 raw data 위치를 기록합니다.

여기에 둘 수 있는 것:

- FASTQ/BAM/VCF 등 원자료의 symlink 또는 placeholder
- 외부 storage path를 적은 text file
- raw data manifest

주의:

- 큰 raw data는 기본적으로 Git에 commit하지 않습니다.
- 실제 raw data가 외부 서버나 storage에 있다면 위치와 접근 방법만 기록합니다.

### `working/scripts/`

탐색 분석, preprocessing, QC, trial analysis script를 둡니다.

여기에 둘 수 있는 것:

- exploratory R/Python/shell script
- preprocessing script
- pipeline trial script
- QC check script

주의:

- Paper figure를 직접 생성하는 최종 script는 `paper_PROJECT_NAME/Scripts/`로 옮기거나 복사합니다.

### `working/results/`

분석 중간 결과와 탐색 결과를 둡니다.

여기에 둘 수 있는 것:

- intermediate table
- exploratory plot
- QC output
- pipeline output
- test result

주의:

- Manuscript-ready figure/table은 여기에 두지 않습니다.
- 논문에 들어갈 최종 output은 paper folder로 이동합니다.

### `working/tmp/`

임시 파일을 둡니다.

주의:

- 언제든 삭제될 수 있는 파일만 둡니다.
- 중요한 결과나 기록을 `tmp/`에만 남기지 않습니다.

## 4. `paper_PROJECT_NAME/` 규칙

`paper_PROJECT_NAME/`은 manuscript-ready output 전용 공간입니다.

```text
paper_PROJECT_NAME/
├── README.md
├── Data/
├── Figures/
│   └── old/
├── Scripts/
├── Supplementary_Figures/
│   └── old/
├── Supplementary_Tables/
│   └── old/
└── old/
```

### `paper_PROJECT_NAME/Data/`

Figure와 table을 재현하는 데 필요한 가벼운 summary data만 둡니다.

여기에 둘 수 있는 것:

- sample metadata
- processed count matrix
- plotting input table
- statistical summary table

여기에 두지 않는 것:

- raw FASTQ/BAM/VCF
- 대용량 intermediate output
- 재현에 필요 없는 탐색 분석 결과

### `paper_PROJECT_NAME/Figures/`

Main figure의 현재 공식 version을 둡니다.

Filename 예시:

```text
Figure1_v1.pdf
Figure2_v2.pdf
```

규칙:

- Current version만 상위 folder에 둡니다.
- 이전 version은 `Figures/old/`로 이동합니다.
- 각 figure는 `paper_PROJECT_NAME/Scripts/`의 script로 재현 가능해야 합니다.

### `paper_PROJECT_NAME/Figures/old/`

이전 main figure version을 둡니다.

여기에 둘 수 있는 것:

- `Figure1_v1.pdf`
- `Figure1_v2.pdf`
- 교체된 panel version

주의:

- 최종 삭제하지 말고 history를 남깁니다.
- 현재 공식 version과 혼동되지 않도록 old folder에만 둡니다.

### `paper_PROJECT_NAME/Supplementary_Figures/`

Supplementary figure의 현재 공식 version을 둡니다.

Filename 예시:

```text
FigureS1_v1.pdf
FigureS2_v2.pdf
```

이전 version은 `Supplementary_Figures/old/`로 이동합니다.

### `paper_PROJECT_NAME/Supplementary_Tables/`

Supplementary table의 현재 공식 version을 둡니다.

Filename 예시:

```text
TableS1_v1.xlsx
TableS2_v2.xlsx
```

규칙:

- `TableS1`은 프로젝트 초반부터 시작합니다.
- 각 table은 가능하면 `paper_PROJECT_NAME/Scripts/`의 script로 재현합니다.
- 이전 version은 `Supplementary_Tables/old/`로 이동합니다.

### `paper_PROJECT_NAME/Scripts/`

Paper output을 재현하는 최종 script를 둡니다.

Filename 예시:

```text
Figure1.R
Figure2.R
FigureS1.R
TableS1.R
utils.R
```

규칙:

- `Figures/Figure1_v1.pdf`는 `Scripts/Figure1.R`에서 생성되어야 합니다.
- `Supplementary_Figures/FigureS1_v1.pdf`는 `Scripts/FigureS1.R`에서 생성되어야 합니다.
- `Supplementary_Tables/TableS1_v1.xlsx`는 `Scripts/TableS1.R`에서 생성되어야 합니다.
- Script가 필요로 하는 input은 `Data/`에 있거나 명확한 external path로 기록되어야 합니다.

### `paper_PROJECT_NAME/old/`

이전 manuscript, 이전 submission package, 구조가 크게 바뀐 과거 file을 둡니다.

주의:

- 현재 공식 manuscript file은 top-level paper folder에 둡니다.
- 이전 공식 version만 `old/`로 이동합니다.

## 5. `docs/` 규칙

`docs/`는 planning과 collaboration 문서를 둡니다.

```text
docs/
├── literature_plan.md
├── authorship.md
├── figure_plan.md
├── manuscript_plan.md
└── project_brief.md
```

### `docs/project_brief.md`

Project의 핵심 질문, hypothesis, data source, main output을 기록합니다.

### `docs/literature_plan.md`

Reference 조사, 핵심 리뷰/원저 논문, target journal style, Introduction gap 근거를 기록합니다.

### `docs/figure_plan.md`

Figure별 목적, 필요한 data, script, version, status를 관리합니다.

### `docs/manuscript_plan.md`

Working title, target journal, Results outline, Introduction/Discussion logic을 정리합니다.

### `docs/authorship.md`

Author role, initials, review rule, sharing timeline을 기록합니다.

## 6. `scripts/` 규칙

Repository 관리용 script를 둡니다.

```text
scripts/
└── init_project.sh
```

여기에는 project initialization, directory setup, template maintenance script를 둡니다.

주의:

- Paper figure/table 생성 script는 여기가 아니라 `paper_PROJECT_NAME/Scripts/`에 둡니다.
- Exploratory analysis script는 `working/scripts/`에 둡니다.

## 7. 새 folder를 만들 때 판단 기준

새 folder를 만들기 전에 다음 질문을 확인합니다.

1. 이 파일은 raw data인가?
   - 예: `working/rawdata/`

2. 이 파일은 분석 중간 결과인가?
   - 예: `working/results/`

3. 이 파일은 논문에 들어갈 현재 공식 output인가?
   - 예: `paper_PROJECT_NAME/Figures/`, `Supplementary_Figures/`, `Supplementary_Tables/`

4. 이 파일은 paper output을 재현하는 최종 script인가?
   - 예: `paper_PROJECT_NAME/Scripts/`

5. 이 파일은 탐색 분석 script인가?
   - 예: `working/scripts/`

6. 이 파일은 planning 또는 collaboration 문서인가?
   - 예: `docs/`

7. 이 파일은 이전 version인가?
   - 예: 가장 가까운 `old/` folder

위 질문에 답할 수 없다면 folder를 새로 만들기 전에 `PROJECT_RULES.md`와 이 문서를 먼저 업데이트합니다.

## 8. 구조 변경 절차

프로젝트 진행 중 구조를 바꿀 수 있지만, raw/intermediate/exploratory 영역과 manuscript-ready 영역의 경계는 유지합니다.

구조 변경 시:

1. 새 folder의 역할과 file placement 기준을 이 문서에 먼저 추가합니다.
2. 기존 official file은 삭제하지 않고 가장 가까운 `old/` folder 또는 명시된 archive 위치로 이동합니다.
3. `README.md`, `AGENTS.md`, `START_CHECKLIST.md`, 관련 `docs/` 문서의 경로 예시를 함께 수정합니다.
4. Paper output을 재현하는 script 경로가 깨졌는지 확인합니다.

## 9. 금지 규칙

- Raw data를 `paper_PROJECT_NAME/`에 넣지 않습니다.
- Manuscript-ready output을 `working/results/`에 방치하지 않습니다.
- `final`, `real_final`, `최종`, `진짜최종` filename을 만들지 않습니다.
- `tmp/`에 중요한 결과를 유일한 copy로 보관하지 않습니다.
- 같은 목적의 folder를 여러 이름으로 중복 생성하지 않습니다.
- Figure/table output과 생성 script를 분리된 상태로 방치하지 않습니다.
