# BitsPlusDemos — BitsPlusToolbox 데모 폴더

`PsychHardware/BitsPlusToolbox` 아래에 포함된 CRS Bits++ 하드웨어용 데모 스크립트 폴더입니다. 직접 호출하는 함수가 아니라 `BitsPlusCSFDemo`, `BitsPlusMovieDemo` 같은 개별 예제가 모여 있는 디렉터리입니다.

## 자주 쓰는 예시

```matlab
% 로컬 Psychtoolbox 설치 경로의 BitsPlusDemos 폴더 확인
demoDir = fullfile(PsychtoolboxRoot, 'PsychHardware', 'BitsPlusToolbox', 'BitsPlusDemos');
dir(demoDir);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(함수 아님)* | Bits++ 관련 데모 스크립트를 모아 둔 하위 폴더 이름으로 직접 호출하는 함수가 아님 | — |

## 주의할 점

- 공식 단독 문서 페이지는 제공되지 않으며(404), 실제 데모 실행과 하드웨어 설정은 `BitsPlusCSFDemo`, `BitsPlusMovieDemo` 등 개별 데모 문서를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/BitsPlusCSFDemo](https://psychtoolbox.org/docs/BitsPlusCSFDemo) (BitsPlusDemos 단독 404·소속 경로 기준) · 확인: 2026-12-26 · 관련: [BitsPlusCSFDemo](../PsychHardware/BitsPlusCSFDemo.md), [BitsPlusMovieDemo](../PsychHardware/BitsPlusMovieDemo.md), [BitsPlusPlus](../PsychGLImageProcessing/BitsPlusPlus.md)</sub>
