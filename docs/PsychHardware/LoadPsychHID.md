# LoadPsychHID — MS-Windows에서 PsychHID 불러오기

> 📘 원문 번역본: [LoadPsychHID — 원문 충실 번역](../../docs-full-ko/PsychHardware/LoadPsychHID.md)

MS-Windows 환경에서 `PsychHID` 모듈을 강제로 링크하고 메모리에 불러오는 도우미 함수입니다.

## 자주 쓰는 예시

```matlab
LoadPsychHID;
devices = PsychHID('Devices');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 별도 인자 없이 호출해 Windows용 `PsychHID` 링크·로드를 시도 | — |

## 주의할 점

- MS-Windows 전용 도우미로, `PsychHID` 라이브러리 자동 로딩이 실패할 때 호출 전에 미리 실행합니다.

---
<sub>출처: [psychtoolbox.org/docs/LoadPsychHID](https://psychtoolbox.org/docs/LoadPsychHID) · 확인: 2026-12-25 · 관련: [PsychHID](PsychHID.md), [PsychHID('Devices')](PsychHID-Devices.md)</sub>
