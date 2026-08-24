# Start Checklist

새 프로젝트를 이 템플릿으로 시작할 때마다 이 checklist를 사용합니다.

## Project Identity

- [ ] Project name을 정했다.
- [ ] Project type을 선택했다: `paper` 또는 `review`.
- [ ] `Project_Template`에서 새 repository를 만들었다.
- [ ] `bash scripts/init_project.sh PROJECT_NAME`을 실행했다.
- [ ] README를 프로젝트에 맞게 수정했다.

## Folder Setup

- [ ] `working/`은 분석 작업과 raw/intermediate file 전용으로 둔다.
- [ ] `paper_PROJECT_NAME/` 또는 `review_PROJECT_NAME/` folder가 존재한다.
- [ ] `Figures/old/`, `Supplementary_Figures/old/`, `Supplementary_Tables/old/`, top-level `old/`가 존재한다.
- [ ] Raw data 위치를 기록했다.
- [ ] Summary data 위치를 기록했다.

## Early Manuscript Assets

- [ ] `TableS1_v1.xlsx`를 시작했거나 작성 계획을 세웠다.
- [ ] `Scripts/TableS1.R`을 시작했거나 작성 계획을 세웠다.
- [ ] Main Figure 1의 질문 또는 message가 명확하다.
- [ ] Main Figure 2의 질문 또는 message가 명확하다.
- [ ] `docs/figure_plan.md`를 업데이트했다.

## Writing Setup

- [ ] `docs/manuscript_plan.md`에 working title과 outline을 적었다.
- [ ] 분석을 진행하면서 Methods note를 기록하고 있다.
- [ ] 분석 input, metric, run condition, code/script version 기록 방식을 정했다.
- [ ] Target journal 또는 journal tier를 논의했다.
- [ ] Author와 collaborator role을 `docs/authorship.md`에 기록했다.

## Literature Setup

- [ ] `docs/literature_plan.md`에 핵심 review 3-5편을 기록했다.
- [ ] `docs/literature_plan.md`에 core primary article 10-15편을 기록했다.
- [ ] Target journal 최근 논문 5편의 Introduction/Results/Discussion 스타일을 확인했다.
- [ ] Reference manager 또는 bibliography file 관리 방식을 정했다.

## Reproducibility

- [ ] 모든 paper figure는 대응하는 script를 가지고 있거나 만들 계획이 있다.
- [ ] 모든 supplementary table은 대응하는 script를 가지고 있거나 만들 계획이 있다.
- [ ] `paper_PROJECT_NAME/Data/`에는 가벼운 summary data만 둔다.
- [ ] Large raw data는 Git에서 제외한다.
- [ ] Results claim마다 대응 figure/table/script를 연결할 수 있다.

## Collaboration

- [ ] 필요하다면 shared storage 위치를 정했다.
- [ ] Collaborator에게 공식 version naming 규칙을 설명했다.
- [ ] Collaborator에게 Track Changes 규칙을 설명했다.
- [ ] Reviewer file에는 initials를 붙인다.
