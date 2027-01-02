# PsychOpenXR('Supported') — OpenXR 드라이버 동작 여부 확인

OpenXR 런타임 라이브러리가 정상 초기화되어 VR 서버 프로세스에 연결되었는지 확인해 `1`(지원) 또는 `0`(미지원)을 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
if ~PsychOpenXR('Supported')
    error('OpenXR 드라이버를 사용할 수 없습니다.');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 현재 환경에서 OpenXR 드라이버 사용 가능 여부를 `1` 또는 `0`으로 반환 | — |

## 주의할 점

- OpenXR 런타임 라이브러리가 설치되지 않았거나 VR 서버 프로세스가 실행 중이 아니면 `0`을 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychOpenXR('Open')](PsychOpenXR-Open.md)</sub>
