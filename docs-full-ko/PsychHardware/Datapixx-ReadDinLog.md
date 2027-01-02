# Datapixx('ReadDinLog') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-ReadDinLog
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('ReadDinLog') — 디지털 입력 전이 로그 읽기](../../docs/PsychHardware/Datapixx-ReadDinLog.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
[logData, logTimetags, underflow] = Datapixx('ReadDinLog' [, numFrames]);
```

Datapixx 내부 로그 버퍼(log buffer)에서 로컬 호스트로 디지털 입력 데이터를 업로드합니다.

- `numFrames`: 업로드할 프레임 수이며, `GetDinStatus`가 반환하는 `newLogFrames`를 초과하지 않아야 합니다. `numFrames` 인수를 생략하면 `ReadDinLog`는 남아 있는 모든 기록된 로그 데이터를 반환합니다.
- `logData`: 수집된 디지털 입력 값의 행 벡터입니다. 벡터의 각 열(column)은 전이(transition) 후 디지털 입력 0~15번의 새 상태를 담은 부호 없는 정수(unsigned integer)를 포함합니다.
- `logTimetags`: `logData`의 상태로 전이가 발생한 시점을 나타내는 수집 타임태그(timetag)의 행 벡터입니다. 타임태그는 Datapixx 전원이 켜진 이후의 배정밀도(double precision) 초 단위입니다. 자극 제시 시점(stimulus onset)에 `SetMarker()`를 호출한 뒤, 기록된 타임태그에서 `GetMarker()`를 빼면 반응 시간(response time)을 계산할 수 있습니다.
- `underflow`: `ReadDinLog` 호출이 너무 많은 프레임을 읽으면 `1`로 설정됩니다. `GetDinStatus`가 반환하는 `newLogFrames` 필드는 `ReadDinLog`가 읽을 수 있는 최대 프레임 수를 나타냅니다. 이 수보다 많은 프레임을 읽으면 언더플로(underflow)가 발생하며 로그 데이터에 오류가 생깁니다. `underflow` 플래그를 반환하는 것 외에도, `GetDinStatus`가 반환하는 `numLogUnderflows` 필드가 증가합니다.

예시는 `DatapixxSimonGame`, `DatapixxDin*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`SetDinLog`, `StartDinLog`, `StopDinLog`, `GetDinStatus`
