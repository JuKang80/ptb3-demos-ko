# Screen('PlayMovie') — 동영상 재생 시작·중지 및 음량 조절

> 📘 원문 번역본: [Screen('PlayMovie') — 원문 충실 번역](../../docs-full-ko/Screen/PlayMovie.md)

동영상 객체 `moviePtr`의 재생을 시작하거나 중지하고, 중지 시 드롭된 비디오 프레임 수 `droppedframes`를 반환합니다.

## 자주 쓰는 예시

```matlab
Screen('PlayMovie', moviePtr, 1);                      % 정방향 정상 속도로 재생 시작
Screen('PlayMovie', moviePtr, 1, 1, 0.5);              % 반복 재생 + 오디오 음량 50%
droppedFrames = Screen('PlayMovie', moviePtr, 0);      % 재생 중지 및 드롭된 프레임 수 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `moviePtr` | 재생을 제어할 동영상 핸들 (`Screen('OpenMovie')`로 생성) | 생략 불가 |
| `rate` | 재생 속도 (`0`: 중지, `1`: 정방향 정상 속도, `-1`: 역방향 정상 속도, 그 외 배속 값) | 생략 불가 |
| `loop` | 반복 재생 전략 (`0`: 반복 없음, `1`: 기본 반복, `2`: 끊김 없는 재로딩, `1+4`: 세그먼트 시크, `+8` 조합: 되감기 시 파이프라인 플러시) | 반복 안 함 |
| `soundvolume` | 오디오 출력 음량 (`0`: 음소거, `0.01`~`1.0`: `1%`~`100%` 비율) | 기본 음량 |

## 주의할 점

- 모든 동영상 파일이 역방향(`-1`)이나 배속 재생을 지원하지는 않으며, 네트워크 스트림 같은 탐색 불가(non-seekable) 스트림은 자동 반복(`loop`)이 동작하지 않습니다.
- 재생 중 음량만 바꾸려면 시작할 때 전달한 `moviePtr`, `rate`, `loop`를 그대로 두고 `soundvolume`만 바꿔 다시 호출하면 적은 부담으로 즉시 조절됩니다.
- 반환값 `droppedframes`는 재생을 중지할 때(`rate = 0`)만 실시간 동기화 유지를 위해 건너뛴 프레임 수를 돌려주며, 그 외 호출에서는 `0`을 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-PlayMovie](https://psychtoolbox.org/docs/Screen-PlayMovie) · 확인: 2026-12-24 · 관련: [OpenMovie](OpenMovie.md), [CloseMovie](CloseMovie.md), [GetMovieImage](GetMovieImage.md), [GetMovieTimeIndex](GetMovieTimeIndex.md), [SetMovieTimeIndex](SetMovieTimeIndex.md)</sub>
