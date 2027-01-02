# PsychRTBox('BoxInfo') — RTBox 상태·파라미터 구조체 조회·설정

열린 RTBox 장치의 내부 상태와 설정 파라미터를 담은 구조체 `devinfo`를 반환하거나, 수정한 구조체를 드라이버에 적용하는 명령입니다.

## 자주 쓰는 예시

```matlab
devinfo = PsychRTBox('BoxInfo', boxHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `PsychRTBox('Open')`으로 연 RTBox 핸들 | 열린 단일 박스 사용 |
| `newdevinfo` | 업데이트된 파라미터를 담은 새 `devinfo` 구조체 | 현재 정보만 조회 |

## 주의할 점

- 주로 드라이버 자체의 디버깅과 벤치마크를 위해 제공되며, 일반 실험 스크립트에서는 대부분 필드를 직접 수정할 필요가 없습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-24 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('Open')](PsychRTBox-Open.md), [PsychRTBox('Verbosity')](PsychRTBox-Verbosity.md)</sub>
