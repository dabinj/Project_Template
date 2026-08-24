# Codex Project Instructions

이 repository에서 작업할 때는 `DIRECTORY_RULES.md`, `PROJECT_RULES.md`, `START_CHECKLIST.md`, `WRITING_RULES.md`를 따른다.

## Default Behavior

- 분석 작업은 `working/`에 둔다.
- Manuscript-ready output은 `paper_PROJECT_NAME/` 또는 `review_PROJECT_NAME/`에 둔다.
- Raw data, 큰 binary file, 탐색 분석 중 생긴 파일을 paper folder에 넣지 않는다.
- Filename에 `final` 또는 `최종`을 만들지 않는다.
- 수동으로만 만든 output보다 재현 가능한 script를 우선한다.
- 새 figure나 table을 추가할 때는 paper folder의 `Scripts/`에 대응 script를 추가하거나 업데이트한다.
- Results를 작성할 때는 Figure 1개당 Results subsection 1개를 기본 단위로 삼는다.
- Introduction과 Discussion은 Results logic이 정리된 뒤 서로 대응되게 작성한다.
- Results claim은 대응하는 figure/table, statistic, Methods note, script로 추적 가능해야 한다.
- Reference 조사는 `docs/literature_plan.md`에 프로젝트 단위로 기록한다.

## New Project Setup

새 paper project는 다음 명령으로 시작한다.

```bash
bash scripts/init_project.sh PROJECT_NAME
```

Review project는 다음 명령으로 시작한다.

```bash
bash scripts/init_project.sh PROJECT_NAME review
```

초기화 이후에는 모든 문서와 script에서 프로젝트별 folder name을 사용한다.

## Editing Discipline

- 요청받은 project setup 또는 analysis task 범위 안에서만 수정한다.
- 새 version을 만들기 위한 작업이 아니라면 old official version을 이동하지 않는다.
- User data나 생성된 analysis output을 명시적 확인 없이 삭제하지 않는다.
- Project setup decision이 바뀌면 checklist와 planning document를 업데이트한다.
- Directory 구조를 바꿀 때는 `DIRECTORY_RULES.md`를 먼저 또는 같은 commit에서 업데이트한다.
- Writing 규칙이 바뀌면 `WRITING_RULES.md`와 관련 `docs/` plan을 함께 업데이트한다.
