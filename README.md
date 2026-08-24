# PROJECT_NAME

분석 기반 논문 프로젝트를 시작하기 위한 연구 프로젝트 템플릿입니다.

이 템플릿의 목적은 프로젝트 첫날부터 **분석 작업 공간**과 **논문 제출용 공간**을 분리하는 것입니다. Raw data, 탐색 분석 결과, manuscript-ready figure, supplementary table, 재현 가능한 script가 서로 섞이지 않도록 위치를 고정합니다.

## 새 프로젝트 시작

이 템플릿으로 새 repository를 만든 뒤 실행합니다.

```bash
bash scripts/init_project.sh PROJECT_NAME
```

Review manuscript 프로젝트라면 다음처럼 실행합니다.

```bash
bash scripts/init_project.sh PROJECT_NAME review
```

이 명령은 placeholder paper folder를 프로젝트명에 맞는 `paper_*` 또는 `review_*` folder로 바꾸고, 문서 안의 template placeholder도 함께 수정합니다.

## Repository 구조

```text
.
├── AGENTS.md
├── DIRECTORY_RULES.md
├── PROJECT_RULES.md
├── START_CHECKLIST.md
├── WRITING_RULES.md
├── docs/
├── paper_PROJECT_NAME/
├── scripts/
└── working/
```

## 핵심 원칙

`working/`과 `paper_PROJECT_NAME/`을 분리합니다.

- `working/`: raw data, 탐색 분석, intermediate file, 실패한 시도, 임시 output.
- `paper_PROJECT_NAME/`: 현재 논문에 들어갈 figure, supplementary figure, supplementary table, summary data, 그리고 제출용 output을 재생성하는 script.

큰 raw data나 탐색 분석 중 생긴 파일을 paper folder에 넣지 않습니다.

논문 작성은 `how-to-write-paper` 가이드의 figure-first workflow를 따릅니다. Main Figure 2개 이상과 Table S1을 초반에 준비하고, Figure별 Results subsection, Methods note, Introduction-Discussion logic을 연결해 작성합니다.

Directory별 세부 배치 규칙은 `DIRECTORY_RULES.md`를 따릅니다.

결과 해석과 논문 섹션별 작성 규칙은 `WRITING_RULES.md`를 따릅니다.

문헌 조사와 target journal style note는 `docs/literature_plan.md`에 기록합니다.
