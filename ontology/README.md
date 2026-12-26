# PTB-3 한국어 온톨로지 (`ontology/`)

`JuKang80/ptb3-demos-ko`의 한국어 공식 문서(`docs/**/*.md`), 번역 데모(`PsychDemos/**/*.m`), 그리고 입문자 큐레이션(`curated_layers.json`)을 결합해 생성하는 **PTB-3 지식 그래프 데이터 아티팩트**입니다. (Refs #2)

## 1. 파일 구성

| 파일 | 역할 | 용도 |
|---|---|---|
| `curated_layers.json` | 수작업 큐레이션 원본 (순수 PTB-3 전용) | Goal 6개, Concept 13개, Pitfall 11개, 핵심 입문 함수 60개 및 의미 엣지 정의 |
| `ontology-core.json` | 경량 코어 서브셋 (`tier: "core"`) | 정적 웹 초기 로딩·입문자 탐색 그래프용 (90개 노드 + 핵심 엣지) |
| `ontology.json` | 전체 아카이브 그래프 (`core` + `archive`) | 전체 `docs/` 1,495개 문서 + `see_also` + `PsychDemos` 동시 출현 그래프 |

## 2. 4-Node / Typed-Edge 스키마

### 노드 타입 (4종)

- **`goal`** (`goal:<slug>`): 실험 목적 단위 진입점 (예: `goal:precise-timing` — 밀리초 정밀 타이밍과 VBL 동기화)
- **`concept`** (`concept:<slug>`): 인지·행동 실험 핵심 개념 (예: `concept:double-buffering`, `concept:kb-polling-vs-queue`)
- **`pitfall`** (`pitfall:<slug>`): 초심자가 자주 겪는 환경·타이밍 함정 (예: `pitfall:sync-failure`, `pitfall:flip-deadline-miss`)
- **`function`** (`fn:<name>`, `fn:Screen:<Subcmd>`, `fn:PsychPortAudio:<Subcmd>`): `docs/**/*.md`에서 자동 파싱된 PTB-3 함수·데모·테스트·가이드 노드
  - `tier`: 입문자 핵심 60개 함수는 `"core"`, 나머지는 `"archive"`
  - 공통 필드: `id`, `type`, `tier`, `title`, `category`, `subdir`, `doc_kind`, `summary`, `doc_path`, `official_url`, `demo_count` (`core` 함수는 `beginner_role` 포함)

### 엣지 타입 (8종)

| 엣지 `type` | 출처 (`origin`) | 방향 및 의미 |
|---|---|---|
| `belongs_to_goal` | `curated` | `function -> goal` (해당 실험 목적에 속하는 핵심 함수) |
| `illustrates_concept` | `curated` | `function -> concept` (해당 개념을 구현·설명하는 함수) |
| `requires` | `curated` | `function -> function` (선행 호출·초기화 의존성) |
| `paired_with` | `curated` | `function -> function` (함께 열고 닫거나 짝으로 쓰는 패턴) |
| `alternative_to` | `curated` | `function -> function` (구식/단순 API의 권장 대안 관계) |
| `causes_pitfall` | `curated` | `function -> pitfall` (오용·누락 시 유발되는 대표 함정) |
| `see_also` | `docs` | `function -> function` (`docs/**/*.md`의 `관련 함수`/`같이 보기`/`See also` 파싱) |
| `co_occurs_in_demos` | `psychdemos` | `function <-> function` (`PsychDemos/**/*.m` 160개 파일 실제 동시 호출 통계: `count`, `weight`(Jaccard), `sample_demos`) |

## 3. `ontology-core.json` vs `ontology.json`

- **`ontology-core.json`**: `goal`(6) + `concept`(13) + `pitfall`(11) + 핵심 `function`(60) = **90개 노드**와 이 노드들 사이의 엣지만 담은 경량 파일입니다. 정적 웹(GitHub Pages 등)에서 첫 화면을 즉시 렌더링하고 "실험 목적 → 개념 → 함수 → 함정" 흐름을 탐색할 때 사용합니다.
- **`ontology.json`**: `docs/**/*.md` 전체 1,495개 문서와 큐레이션 30개 노드를 합친 **1,525개 노드** 전체 그래프입니다. 전체 API 검색, `see_also` 탐색, `PsychDemos` 전체 동시 출현 네트워크 분석에 사용합니다.

## 4. 1-커맨드 재생성 및 검증

외부 패키지 없이 Python 3 표준 라이브러리만으로 결정적(deterministic)으로 재생성됩니다.

```bash
# 1) ontology/ontology.json 및 ontology/ontology-core.json 재생성
python3 scripts/build_ontology.py

# 2) 기존 산출물이 결정적 재빌드 결과와 100% 일치하는지 검증 (CI/로컬 체크)
python3 scripts/build_ontology.py --check
```
