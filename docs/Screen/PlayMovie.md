# Screen('PlayMovie')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-PlayMovie
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('PlayMovie')` 문서 전체 요약·재구성 (재생 속도 `rate`, 반복 재생 전략 `loop`, 오디오 음량 `soundvolume`, 정지 시 `droppedframes` 반환). 단, `loop`·`soundvolume` 생략 시 기본값과 `rate` 허용 범위는 원문 미기재(`미확인`).

## 개요

`Screen('PlayMovie')`는 `moviePtr`로 지정한 동영상 객체의 재생을 시작하거나 중지하고, 정지 시 드롭된 프레임 수(`droppedframes`)를 반환합니다.

```matlab
[droppedframes] = Screen('PlayMovie', moviePtr, rate, [loop], [soundvolume]);
```

- 원문 그대로: `"movieobject 'moviePtr'"`의 재생을 시작하며, 일부 반복 전략 설명에 `[GStreamer](GStreamer)`가 그대로 표기되어 있습니다.
- **[역주]** (1) 원문에 `"movieobject"`(`movie object` 띄어쓰기 누락)가 있습니다. (2) 공식 웹사이트 HTML에 `[GStreamer](GStreamer)` 마크다운 링크 구문이 그대로 노출되어 있습니다.

## 주요 인자

### 1. `rate` (재생 속도)

- **`0`**: 재생 중지
- **`1`**: 정방향 정상 속도 재생
- **`-1`**: 역방향 정상 속도 재생
- 그 외 속도 값도 전달할 수 있으나, 모든 동영상 파일이 역방향 재생이나 정상 속도 이외의 배속 재생을 지원하지는 않습니다.

### 2. `loop` (선택, 반복 재생 및 전략)

`0`보다 큰 값을 지정하면 반복 재생이 활성화됩니다. 파일 형식·인코딩·GStreamer 버전에 따른 호환성 차이를 다루기 위해 여러 반복 전략을 선택할 수 있습니다.

| `loop` 값 | 동작 |
|---|---|
| `1` | 기본 반복 전략 또는 `Screen('OpenMovie')`의 `specialFlags1`에서 선택한 전략으로 반복 재생 |
| `2` | 처음으로 되감는 대신 끊김 없는(gapless) 재로딩 방식으로 반복 재생 |
| `1+4` | 되감기에 세그먼트 시크(segment seek) 전략 사용 |
| `+8` 추가 (예: `1+8`, `1+4+8`) | 되감기 동안 비디오 파이프라인 플러시(flush) 요청 |

- 대부분 기본 설정으로 충분합니다. 단, 탐색 불가능한 스트림(non-seekable streams: 일부 동영상 파일이나 네트워크 비디오 스트림)은 자동 반복이 불가능합니다.

### 3. `soundvolume` (선택, 오디오 음량)

- **`0`**: 오디오 출력 음소거(Mute)
- **`0.01` ~ `1.0`**: 출력 음량 크기(원문 그대로: `"0.01 - 1.0 Volume in percent"`)
  - **[역주]** 원문에는 `"Volume in percent"`(백분율)라고 표현되어 있으나, 실제 제시된 수치 범위는 `0.01`~`1.0`(즉 `1%`~`100%`에 대응하는 비율 값)입니다.
- **재생 중 실시간 음량 변경**: 재생을 시작할 때 전달한 다른 모든 인자(`moviePtr`, `rate`, `loop`)를 그대로 유지하고 `soundvolume`만 바꿔 다시 호출하면 낮은 오버헤드로 재생 중 음량을 조절할 수 있습니다.

## 반환값 (`droppedframes`)

- **재생 중지 호출(`rate = 0`)**: 실시간 재생 및 오디오 동기화를 유지하기 위해 드롭해야 했던 비디오 프레임 수를 반환합니다.
- **그 외 호출**: `0`을 반환합니다.

## 원문 미확인 사항

- `loop` 및 `soundvolume` 생략 시 기본값: `미확인`
- `rate`의 허용 최솟값·최댓값 및 소수 배속 세부 지원 조건: `미확인`
- `soundvolume`에 `0`과 `0.01` 사이의 값 또는 `1.0` 초과 값을 전달했을 때의 동작: `미확인`

## 관련 함수

- `CloseMovie`, `PlayMovie`, `GetMovieImage`, `GetMovieTimeIndex`, `SetMovieTimeIndex`
  - **[역주]** 공식 원문 `See also` 목록에 자기 자신인 `PlayMovie`가 함께 기재되어 있습니다.
