# PlayMoviesDemo — 소리·HDR·배경 마스킹 지원 동영상 재생 데모

> 📘 원문 번역본: [PlayMoviesDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/PlayMoviesDemo.md)

영상과 소리를 자동 비동기 방식으로 동기화해 반복 재생하는 대표 동영상 데모입니다. 와일드카드 패턴 재생뿐 아니라 HDR-10 출력, 특정 배경색 마스킹, 픽셀 포맷 최적화, 멀티스레드 디코딩 옵션을 지원합니다.

## 자주 쓰는 예시

```matlab
PlayMoviesDemo;                                % 기본 DualDiscs.mov 또는 인터넷 스트리밍 목록 선택
PlayMoviesDemo('*.mpg');                       % 현재 폴더의 모든 .mpg 파일 반복 재생
PlayMoviesDemo('clip.mov', 0, [0 0 0], 0.01);  % 검은 배경 픽셀(허용 오차 0.01) 마스킹하며 재생
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `moviename` | 재생할 파일 경로 또는 와일드카드 패턴(예: `'*.mpg'`). 생략 시 기본 데모 또는 스트리밍 목록 선택 프롬프트 표시 | `[]` (대화형 선택) |
| `hdr` | HDR-10 출력 모드 (`0`: 끔, `1`: 표준 HDR-10, `2`: GStreamer <1.18용 PQ EOTF 강제, `3`/`4`: Linux/X11 대안 HDR 방식, `4`는 `2`와 동일 보정) | `0` |
| `backgroundMaskOut` | 그리기에서 버릴 RGB 배경색 벡터(예: 흰색 `[1 1 1]`, 검정 `[0 0 0]`) | `[]` (마스킹 안 함) |
| `tolerance` | `backgroundMaskOut` 허용 오차(RGB 유클리드 거리 미만 픽셀 제거, 예: `0.01`) | `[]` |
| `pixelFormat` | 콘텐츠 최적화 재생 포맷 (`1`/`2`: 회색조, `7`/`8`: 최신 GPU GLSL 최적화 회색조, `3`~`6`: 컬러, `5`/`6`은 최신 GPU 고속 재생) | `4` |
| `maxThreads` | 멀티스레드 비디오 코덱의 최대 병렬 스레드 수 (`n`: n개, `0`: 자동 최적 선택, `-1`: 코덱 기본값) | `-1` |

## 주의할 점

- 조작 키는 위·아래 방향키(일시 정지·재개 및 속도 증감), 좌·우 방향키(1초 이동), `c`(마우스 커서 아래 픽셀 색 확인기 토글), `Space`(다음 동영상), `Esc`(종료)입니다.
- `hdr > 0`은 OS·GPU·드라이버·디스플레이가 모두 HDR-10을 지원하지 않으면 오류로 중단되며, 정상적인 HDR 메타데이터 처리를 위해 **GStreamer 1.18 이상**을 권장합니다(`hdr=3`/`4`는 Linux/X11 전용).
- `backgroundMaskOut` 배경색 마스킹은 프래그먼트 셰이더 지원 GPU가 없으면 실패합니다. 파일 위치는 `Psychtoolbox/PsychDemos/MovieDemos/PlayMoviesDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/PlayMoviesDemo](https://psychtoolbox.org/docs/PlayMoviesDemo) · 확인: 2026-12-26 · 관련: [MovieDemos](MovieDemos.md), [SimpleMovieDemo](SimpleMovieDemo.md), [PlayDualMoviesDemo](PlayDualMoviesDemo.md), [OpenMovie](../Screen/OpenMovie.md), [PlayMovie](../Screen/PlayMovie.md), [GetMovieImage](../Screen/GetMovieImage.md)</sub>
