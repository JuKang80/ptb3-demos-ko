# ResolutionTest — 화면 해상도 보고 테스트

- 원문: https://psychtoolbox.org/docs/ResolutionTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
ResolutionTest([screenNumbers=all]);
```

Screen 'Resolution'과 'Resolutions'가 보고하는 화면 해상도를 출력해요.

Linux에서 Psychtoolbox 화면(X-Screen)에 비디오 출력이 여러 개 붙어 있으면, 출력별 설정·모드와 모든 출력을 합친 화면의 통합 해상도(가상 해상도와 설정으로 구성)를 둘 다 보고해요. Linux의 출력별 설정은 `Screen('ConfigureDisplay', 'Scanout', screenNumber, outputNumber, …)`로 할 수 있고, `Screen('Resolution', screenNumber, …)`은 개별 출력이 아니라 X-Screen 전체의 통합 "가상 해상도"에만 영향을 주거나 그것을 보고해요.

같이 보기는 SetResolution, NearestResolution, Screen Resolution·Resolutions예요.

원본 파일은 `Psychtoolbox/PsychTests/ResolutionTest.m`이에요.
