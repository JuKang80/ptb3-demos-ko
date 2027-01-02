# EdulogPlot — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/EdulogPlot
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [EdulogPlot — Edulog 데이터 그래프 그리기](../../docs/PsychContributed/EdulogPlot.md)

---

##### > Psychtoolbox > PsychContributed > Eduloggers

Edulog 데이터로부터 그래프를 생성합니다.

- `"data"`: Edulogger 실험 실행으로 생성되는 구조체로, 다음 필드로 구성됩니다.
  - `Time`: 실험 시작 이후 각 샘플의 시각(초) (`double`).
  - `Concern`: 각 샘플을 가져오는 데 지정된 샘플 주기의 두 배를 초과하는 시간이 걸렸는지 여부 (`logical`).
  - `Event` (선택): 해당 시점에 이벤트가 발생했는지 여부 (`logical`).
  - 사용한 각 Edulogger 종류별 추가 필드: `data.Time`의 각 시점에서 수집된 측정값을 담습니다. 필드 이름은 `"loggers"`에 지정한 이름과 일치해야 합니다.
- `"loggers"`: 1차원 셀 배열로, 각 문자열은 Neulog API 문서에 명시된 개별 Edulogger 이름을 지정합니다:
  https://neulog.com/wp-content/uploads/2014/06/NeuLog-API-version-7.pdf
- `"fig"`: 생성된 그래프를 담고 있는 Graphics Object입니다. 이 객체를 편집해 그래프 속성을 변경할 수 있습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychContributed/Eduloggers/EdulogPlot.m`
