# ResolutionTest — 화면 해상도 보고 테스트

> 📘 원문 번역본: [ResolutionTest — 원문 충실 번역](../../docs-full-ko/PsychTests/ResolutionTest.md)

`Screen('Resolution')`과 `Screen('Resolutions')`가 반환하는 디스플레이 해상도·주사율 정보를 콘솔에 출력해 확인하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
ResolutionTest;                  % 연결된 모든 화면의 해상도 정보 출력
screenNumber = max(Screen('Screens'));
ResolutionTest(screenNumber);    % 지정한 화면만 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenNumbers` | 해상도를 조회할 화면 번호 또는 번호 벡터 | 연결된 모든 화면 |

## 주의할 점

- Linux 환경에서 하나의 X-Screen에 여러 비디오 출력이 연결된 경우, 각 출력별 설정·모드와 전체 X-Screen의 통합 가상 해상도를 함께 보고합니다.
- Linux에서 개별 비디오 출력 설정은 `Screen('ConfigureDisplay', 'Scanout', screenNumber, outputNumber, ...)`로 제어하며, `Screen('Resolution', ...)`은 X-Screen 전체의 통합 가상 해상도에만 영향을 줍니다.
- 파일 위치는 `Psychtoolbox/PsychTests/ResolutionTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ResolutionTest](https://psychtoolbox.org/docs/ResolutionTest) · 확인: 2026-12-25 · 관련: [Screen('Resolution')](../Screen/Resolution.md), [Screen('Resolutions')](../Screen/Resolutions.md), [Screen('ConfigureDisplay')](../Screen/ConfigureDisplay.md)</sub>
