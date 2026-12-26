# MinExpEntStair

- **원문 URL**: https://psychtoolbox.org/docs/MinExpEntStair
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (최소 기대 엔트로피 계단 절차 원리, 기본 변별 과제 vs `n-AFC` 탐지 과제 `guessrate` 설정, 무작위 반응 부분집합 전략 및 수렴 진동 방지, 사전 분포(`loadprior`)·첫 프로브 지정(`set_first_value`), `lapse rate` 권장값 및 `1e-10` 하한 보정, 경계 고착 시 기울기 부호 점검, 지원 심리측정 함수·반응 코딩(`0`/`1` 및 `1`/`-1`), 오프라인 적합 권장 도구 및 참고문헌, 공식 소스 경로). 단, 개별 메서드(`init`, `process_resp`, `get_fit`, `get_PSE_DL` 등)의 상세 호출 시그니처와 인자 목록은 이 공식 문서 페이지에 미기재(`미확인`).

## 개요

`MinExpEntStair`는 다음 시행에서 정보 이득(information gain)이 최대가 되도록 기대 엔트로피를 최소화(minimum expected entropy)하는 프로브(probe) 값을 선택하는 베이지안 적응형 계단 절차(adaptive staircase)입니다. (공식 경로: `Psychtoolbox/PsychStairCase/MinExpEntStair.m`)

- 초기화 시 지정한 후보 프로브 값 집합과 탐색할 PSE(주관적 동등점, location/mean) 및 기울기(slope/dispersion) 매개변수 공간 위에서, 다음 확률 분포를 가장 덜 모호하게(최소 엔트로피) 만드는 프로브를 제안합니다.
- 구체적인 사용 예시와 메서드별 호출 방법은 데모 `MinExpEntStairDemo` 및 소스 파일 내 각 메서드 주석을 참고하도록 안내합니다.

## 과제 패러다임과 `guessrate` 설정

- **기본 설정 (변별 과제, discrimination)**: 심리측정 함수 범위는 `0%–100%`이며, 자극 범위 중앙에 기준(standard) 자극이 놓이는 변별 실험에 적합합니다.
- **`n-AFC` / `2IFC` 탐지 과제**: 계단 절차 초기화 시 `guessrate`를 `1/num_alternatives`(예: 2IFC 탐지 과제는 `0.5`)로 설정합니다.
- 원문은 `guessrate`가 참가자가 과제를 무시하고 찍는 비율(`lapse rate`)이 아니라, **실험 설계에 의해 정해지는 최소 정답률(하한)**임을 명확히 구분합니다.

## 강건성(Robustness) 확보 전략

### 1. 무작위 반응 부분집합 사용 (`toggle_use_resp_subset`, `toggle_use_resp_subset_prop`)
- 다음 최적 프로브를 고를 때 전체 이력이 아니라 **무작위로 뽑은 반응 부분집합(random subset)**만 사용하도록 설정하는 것이 권장됩니다.
- **오류 내성 및 진동 방지**: 추정치가 수렴에 가까워지면 프로브가 `25%`와 `75%` 지점 부근에 몰리게 되어 `25%`에서 `1` 응답 후 다음엔 `75%`로, 다시 `25%`로 번갈아 `0, 1, 0, 1`로 진동하는 문제가 생길 수 있습니다. 무작위 부분집합을 쓰면 거의 동일한 두 엔트로피 최솟값 사이에서 자연스럽게 무작위 선택이 이루어져 진동이 사라집니다.
- 프로브 선택은 최종 PSE/DL 추정만큼 극도로 정밀한 우도 추정이 필요하지 않으므로, 일부 시행을 제외해도 계단 절차의 효율은 크게 떨어지지 않으면서 강건성이 높아집니다.

### 2. 비균일 사전 분포(`loadprior`)와 첫 프로브 고정(`set_first_value`)
- `loadprior`로 `(mu, sigma)`(누적 가우시안 기준 PSE와 기울기) 공간에 비균일 사전 분포(non-uniform prior)를 불러오면 초기 시행의 오반응에도 샘플링이 안정적으로 유지되지만, 초기 오반응의 영향이 계속 남기 때문에 무작위 부분집합만큼 강건하지는 않습니다.
- 사전 분포가 없으면 첫 프로브는 후보 집합에서 무작위로 선택되며, 최소 기대 엔트로피 계산이 실패할 때도 무작위 샘플링으로 폴백합니다. 사전 분포를 불러오면 첫 시행부터 최적 프로브를 계산할 수 있습니다.
- `set_first_value`를 사용하면 첫 번째 시행에 한해 위 두 전략을 덮어쓰고 지정한 쉬운 프로브로 시작할 수 있습니다.

### 3. `lapse rate` 설정 및 하한 제한
- `lapse rate`가 `0`이면 단 한 번의 실수로도 실제 `(PSE, slope)` 조합의 확률이 0으로 떨어져 회복이 어려워집니다. 과제 난이도에 따라 **5%(`0.05`) 이상의 작은 `lapse rate`**를 설정하는 것이 항상 권장됩니다.
  - 기본 변별 설정(`guessrate = 0`): 하단과 상단에서 `lapse rate`의 절반씩 차감합니다(예: `lapse rate = 0.05`이면 범위 `0.025–0.975`).
  - `n-AFC` 탐지 설정(`guessrate > 0`): 하한은 `guessrate`(`1/num_alternatives`)로 두고 상단에서만 `lapse rate`를 차감합니다(예: `guessrate = 0.5`, `lapse rate = 0.05`이면 상한 `0.95`).
- 내부적으로 로그 확률(log-probability)을 계산하므로 `0`의 로그를 피하기 위해 `0` lapse rate를 지원하지 않으며, `init` 호출 시 `1e-10` 미만의 `lapse rate`는 자동으로 `1e-10`으로 보정됩니다.

## 경계 고착 문제 해결과 기울기 부호

- 계단 절차가 프로브 집합의 양 끝 경계에 고착(stuck)된다면 **기울기(slope) 공간의 부호가 반응 코딩 방향과 일치하는지** 점검해야 합니다.
- 예: 2IFC 속도 변별에서 "더 빠른 구간"을 고를 때 낮은 프로브(느림) -> `0`, 높은 프로브(빠름) -> `1`이라면 양(+)의 기울기 공간이 맞지만, "더 느린 구간"을 보고하도록 지시하면 낮은 프로브 -> `1`, 높은 프로브 -> `0`이 되어 음(-)의 기울기 공간이 필요합니다.

## 심리측정 함수, 반응 입력, 오프라인 적합

- **심리측정 함수**: 현재 누적 가우시안(cumulative Gaussian, 기본값)과 로지스틱(logistic) 함수를 지원합니다(`set_psychometric_func`). 2-매개변수 함수라면 파일 하단의 비공개 메서드 `fit_a_point`만 수정해 쉽게 추가할 수 있습니다.
- **반응 입력(`process_resp`)**: 개념적으로 `0` 또는 `1`을 가정하지만, 실제로는 `0`보다 크면 `1`, `0` 이하(`0` 포함)는 모두 `0`으로 처리하므로 `{1, -1}` 반응 코딩 스크립트와도 별도 변환 없이 연동됩니다.
- **오프라인 최종 분석 권장**: 계단 절차의 `get_fit`이나 `get_PSE_DL` 반환값을 최종 결과로 쓰기보다, 실제 오프라인 데이터 적합에는 Palamedes(Prins & Kingdom, 2009) 같은 전용 도구 상자를 사용하는 것이 권장됩니다. 이때 온라인 계단 절차는 작은 `lapse rate`를 가정하는 편이 강건하지만, 오프라인 적합에서는 `lapse rate`를 제외하거나 자유 매개변수(피험자별 변동, 피험자 내 조건 공통 등)로 추정하는 경우가 일반적입니다.

## 주요 참고문헌

- **기반 방법**: Saunders, J. A., & Backus, B. T. (2006). *Perception of surface slant from oriented textures.* *Journal of Vision*, 6(9), article 3.
- **개념적으로 유사한 적응형 방법**:
  - Kontsevich, L. L., & Tyler, C. W. (1999). *Bayesian adaptive estimation of psychometric slope and threshold.* *Vision Res*, 39(16), 2729–2737.
  - Lesmes, L. A., Lu, Z. L., Baek, J., & Albright, T. D. (2010). *Bayesian adaptive estimation of the contrast sensitivity function: The quick CSF method.* *Journal of Vision*, 10(3), article 17.

## 원문 미확인 사항

- 클래스/객체 생성 구문 및 개별 메서드(`init`, `toggle_use_resp_subset`, `toggle_use_resp_subset_prop`, `loadprior`, `set_first_value`, `set_psychometric_func`, `process_resp`, `get_fit`, `get_PSE_DL`)의 정확한 매개변수 순서·반환 형식: `미확인`

[역주]
1. 원문 `lapse rate` 설명 중 2AFC 예시에서 `lapse rate`가 `pase rate`로 오기되어 있으며, `guess_rate = .5`, `lapse rate = .05`일 때 심리측정 함수 범위를 `0.5 to 0.95` 대신 `0.05 to 0.95`로 오기했습니다. 또한 `optional probe value`(`optimal` 오타), `possibily`(`possibly` 오타), `thats`, `it the minimum`, `to for final`, `chose`/`chosen` 문법 오류 및 괄호 미닫힘(`(which do not necessarily... here.`)이 원문에 포함되어 있습니다.
2. 공식 색인 페이지 `https://psychtoolbox.org/docs/PsychStairCase`(`2026-12-26` 라이브 확인)에는 보조 함수 `FitCumGauss_MES`가 `<a href="FitCumGauss">FitCumGauss</a>_MES` 형태로 링크되어 있어 링크 대상 URL `https://psychtoolbox.org/docs/FitCumGauss`는 **HTTP 404**를 반환합니다. 실제 보조 함수 공식 문서는 `https://psychtoolbox.org/docs/FitCumGauss_MES`(HTTP 200, `Psychtoolbox/PsychStairCase/FitCumGauss_MES.m`)에 존재하며, 함께 안내된 `MinExpEntStairDemo`는 이미 저장소의 `docs/PsychDemos/MinExpEntStairDemo.md`에 수록되어 있습니다.

## 관련 함수

- `PsychStairCase`, `MinExpEntStairDemo`, `FitCumGauss_MES`
