# Screen('SetMovieTimeIndex')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-SetMovieTimeIndex
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('SetMovieTimeIndex')` 문서 전체 요약·재구성 (초 단위·프레임 인덱스 단위 시간 위치 설정, `0` 시작 프레임 인덱스, 속도 차이, 이전 위치 `oldtimeindex` 반환). 단, 범위 밖 `timeindex` 처리, 재생 중/정지 상태 탐색 차이, 키프레임 간격에 따른 탐색 정확도는 원문 미기재(`미확인`).

## 개요

`Screen('SetMovieTimeIndex')`는 핸들 `moviePtr`로 지정한 동영상 객체의 현재 시간 인덱스(재생 위치)를 변경하고, 선택적으로 변경 전 위치(`oldtimeindex`)를 초 단위로 반환합니다.

```matlab
[oldtimeindex] = Screen('SetMovieTimeIndex', moviePtr, timeindex [, indexIsFrames=0]);
```

## 인자 및 반환값

| 항목 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `moviePtr` | 입력(필수) | — | 시간 위치를 변경할 동영상 객체 핸들 |
| `timeindex` | 입력(필수) | — | 새로 설정할 시간 위치(기본 초 단위, `indexIsFrames=1`이면 프레임 인덱스) |
| `indexIsFrames` | 입력(선택) | `0` | `0`(기본): `timeindex`를 동영상 시작 기준 **초(seconds)** 단위로 해석. `1`: 동영상 시작 기준 **프레임 인덱스**로 해석(첫 번째 프레임이 `0`번) |
| `oldtimeindex` | 출력(선택) | — | 위치 변경 이전의 동영상 시간 위치(초 단위) |

- 원문 그대로: `indexIsFrames`가 `1`일 때 `'timeindex'`는 동영상 시작부터의 `"frameindex"`로 해석되며, 동영상의 첫 번째 프레임은 `0`번 프레임입니다.
- **[역주]** (1) 원문 본문에서 `"frameindex"`와 `"timeindex"`를 공백 없이 붙여 쓰고 있습니다(`frame index`, `time index`의 원문 식별자식 표기). (2) 공식 문서의 `See also` 목록에 자기 자신(`SetMovieTimeIndex`)이 포함되어 있습니다.

## 성능 참고사항

- 새 `timeindex`를 **초(seconds) 단위**로 지정하는 것이 **프레임 단위**로 지정하는 것보다 일반적으로 더 빠릅니다.

## 원문 미확인 사항

- `timeindex`에 음수 또는 동영상 전체 길이·총 프레임 수를 초과하는 값을 전달했을 때의 동작(경계 클램핑 vs 오류): `미확인`
- 동영상이 재생 중인 상태와 정지된 상태에서 호출할 때의 탐색 지연 및 오디오-비디오 동기화 차이: `미확인`
- `indexIsFrames=1`로 호출했을 때도 `oldtimeindex`가 항상 초 단위로 반환되는지 여부 및 비선형/키프레임 압축 코덱에서의 프레임 정확도: `미확인`

## 관련 함수

- `CloseMovie`, `PlayMovie`, `GetMovieImage`, `GetMovieTimeIndex`, `SetMovieTimeIndex`
