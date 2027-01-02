# ResolutionTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ResolutionTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ResolutionTest — 화면 해상도 보고 테스트](../../docs/PsychTests/ResolutionTest.md)

---

##### > Psychtoolbox > PsychTests

`ResolutionTest`는 `Screen 'Resolution'` 및 `'Resolutions'`가 보고하는 화면 해상도를 출력합니다.

### 사용법

```matlab
ResolutionTest([screenNumbers=all]);
```

Linux에서 하나의 Psychtoolbox 화면(= X-Screen)에 여러 비디오 출력이 연결되어 있는 경우, 이 함수는 각 출력별 설정·모드와 함께 연결된 모든 출력으로 구성된 가상 해상도 및 설정으로 이루어진 화면의 통합 해상도를 모두 보고합니다. Linux에서 출력별 설정은 `Screen('ConfigureDisplay', 'Scanout', screenNumber, outputNumber, ...);`를 통해 지정할 수 있습니다. `Screen('Resolution', screenNumber, ...);`는 개별 출력이 아니라 전체 X-Screen의 통합 "가상 해상도"에만 영향을 미치거나 이를 보고합니다.

관련 항목: `SetResolution`, `NearestResolution`, `Screen Resolution`, `Screen Resolutions`

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/ResolutionTest.m`
