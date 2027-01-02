# DeinterlacerTest — 내장 GLSL 실시간 디인터레이스 셰이더 테스트

> 📘 원문 번역본: [DeinterlacerTest — 원문 충실 번역](../../docs-full-ko/PsychTests/DeinterlacerTest.md)

`Screen('MakeTexture')`로 생성한 비디오 Texture를 실시간 디인터레이싱하는 Psychtoolbox 내장 OpenGL GLSL 프래그먼트 셰이더의 동작을 테스트하고 시연하는 함수입니다.

## 자주 쓰는 예시

```matlab
DeinterlacerTest;                      % 합성 패턴으로 기본(줄 교체) 디인터레이싱 테스트
DeinterlacerTest(2);                   % 이미지를 2배 확대해 테스트
DeinterlacerTest(1, 'sample.png', 2);  % 외부 이미지에 줄 평균(method=2) 적용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sf` | 화면에 표시할 이미지 확대 배율 | `1` |
| `imgname` | 테스트 입력으로 불러올 이미지 파일 경로 | `[]` (MATLAB에서 빨강·초록 인터레이스 합성 패턴 생성) |
| `method` | 디인터레이스 방식 (`0`: 없음, `1`: 줄 교체, `2`: 줄 평균) | `1` |

## 주의할 점

- 외부 이미지 없이 실행하면 짝수 행은 빨강, 홀수 행은 초록 그라데이션인 인터레이스 패턴이 먼저 표시됩니다. 키를 누르고 뗄 때마다 전체 빨강 이미지와 전체 초록 이미지(짝수·홀수 반필드)가 번갈아 나타나야 정상이며, `ESC` 키를 두 번 누르면 종료됩니다.
- 예상과 다른 화면이나 검은 화면만 나오거나 오류가 발생하면 그래픽 하드웨어가 디인터레이스 셰이더를 지원하지 않을 가능성이 높습니다.
- 각 방식의 정확한 연산 정의는 `Psychtoolbox/PsychOpenGL/PsychGLSLShaders` 폴더의 셰이더 소스를 참고합니다. 파일 위치는 `Psychtoolbox/PsychTests/DeinterlacerTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DeinterlacerTest](https://psychtoolbox.org/docs/DeinterlacerTest) · 확인: 2026-12-25 · 관련: [MakeTexture](../Screen/MakeTexture.md), [DrawTexture](../Screen/DrawTexture.md), [OpenWindow](../Screen/OpenWindow.md)</sub>
