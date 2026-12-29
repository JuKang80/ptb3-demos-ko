# Screen('SetMovieTimeIndex') — 동영상 재생 위치(시간·프레임) 이동

> 📘 원문 번역본: [Screen('SetMovieTimeIndex') — 원문 충실 번역](../../docs-full-ko/Screen/SetMovieTimeIndex.md)

동영상 객체 `moviePtr`의 현재 재생 위치를 초 또는 프레임 단위로 변경하고, 변경 전 위치 `oldtimeindex`를 초 단위로 반환합니다.

## 자주 쓰는 예시

```matlab
oldTimeIndex = Screen('SetMovieTimeIndex', moviePtr, 0);     % 동영상 시작 위치(0초)로 이동
Screen('SetMovieTimeIndex', moviePtr, 10.5);                 % 10.5초 위치로 이동
Screen('SetMovieTimeIndex', moviePtr, 30, 1);                % 30번 프레임(0부터 시작)으로 이동
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `moviePtr` | 재생 위치를 바꿀 동영상 객체 핸들 | 생략 불가 |
| `timeindex` | 새로 설정할 시간 위치 (기본 초 단위, `indexIsFrames = 1`이면 프레임 인덱스) | 생략 불가 |
| `indexIsFrames` | `0`: 동영상 시작 기준 초(seconds) 단위, `1`: 동영상 시작 기준 프레임 인덱스 (첫 프레임 `0`) | `0` (초 단위) |

## 주의할 점

- 일반적으로 프레임 단위(`indexIsFrames = 1`)보다 초 단위(`indexIsFrames = 0`)로 이동하는 편이 더 빠릅니다.
- `indexIsFrames = 1`로 프레임 인덱스를 지정할 때 첫 번째 프레임은 `1`이 아니라 `0`번부터 시작합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-SetMovieTimeIndex](https://psychtoolbox.org/docs/Screen-SetMovieTimeIndex) · 확인: 2026-12-24 · 관련: [CloseMovie](CloseMovie.md), [PlayMovie](PlayMovie.md), [GetMovieImage](GetMovieImage.md), [GetMovieTimeIndex](GetMovieTimeIndex.md)</sub>
