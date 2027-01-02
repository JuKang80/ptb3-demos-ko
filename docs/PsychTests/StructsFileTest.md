# StructsFileTest — 구조체 배열 텍스트 파일 입출력 테스트

> 📘 원문 번역본: [StructsFileTest — 원문 충실 번역](../../docs-full-ko/PsychTests/StructsFileTest.md)

숫자 필드를 포함한 MATLAB 구조체 배열을 텍스트 파일로 저장하고 다시 읽어 들이는 PTB 입출력 루틴이 정상 동작하는지 검증하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
StructsFileTest;  % 구조체 배열을 텍스트 파일로 내보낸 뒤 다시 읽어 일치 여부 검증
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- 실행 중 현재 작업 디렉터리에 테스트용 텍스트 파일을 쓰고 다시 읽으므로 쓰기 권한이 있는 폴더에서 실행합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/StructsFileTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/StructsFileTest](https://psychtoolbox.org/docs/StructsFileTest) · 확인: 2026-12-26 · 관련: [WavelengthSamplingTest](WavelengthSamplingTest.md)</sub>
