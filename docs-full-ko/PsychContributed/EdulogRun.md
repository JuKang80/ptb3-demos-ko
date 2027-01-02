# EdulogRun — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/EdulogRun
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [EdulogRun — Edulogger 실행과 데이터 반환](../../docs/PsychContributed/EdulogRun.md)

---

##### > Psychtoolbox > PsychContributed > Eduloggers

지정된 시간 해상도로 지정된 시간 동안 지정된 Edulogger들을 실행합니다.

- `"port"`: Edulogger가 연결된 포트이며 Neulog API 창에 표시됩니다.
- `"dur"`: 박수 테스트(측정)의 지속 시간(초)입니다. 반응이 나타나려면 최소 15초 이상이어야 합니다.
- `"sps"`: Edulogger가 초당 수집할 샘플 수이며 최대 5입니다.
- `"loggers"`: 1차원 셀 배열로, 각 문자열은 Neulog API 문서에 명시된 개별 Edulogger 이름을 지정합니다:
  https://neulog.com/wp-content/uploads/2014/06/NeuLog-API-version-7.pdf

- `"output"`: Edulogger 실험 실행으로 생성되는 구조체로, 다음 필드로 구성됩니다.
  - `Time`: 실험 시작 이후 각 샘플의 시각(초) (`double`).
  - `Concern`: 각 샘플을 가져오는 데 지정된 샘플 주기의 두 배를 초과하는 시간이 걸렸는지 여부 (`logical`).
  - 사용한 각 Edulogger 종류별 추가 필드: `data.Time`의 각 시점에서 수집된 측정값을 담습니다. 필드 이름은 `"loggers"`에 지정한 이름과 일치해야 합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychContributed/Eduloggers/EdulogRun.m`
