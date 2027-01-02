# PsychOpenHMDVRCore('Close') — OpenHMD 장치 저수준 연결 닫기

지정한 OpenHMD 장치 연결을 닫으며, 핸들을 생략하면 열린 모든 장치를 닫고 드라이버를 종료합니다.

## 자주 쓰는 예시

```matlab
PsychOpenHMDVRCore('Close', openhmdPtr);   % 특정 장치만 닫기
PsychOpenHMDVRCore('Close');               % 모든 장치 닫기 및 드라이버 종료
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openhmdPtr` | `PsychOpenHMDVRCore('Open')`으로 얻은 OpenHMD 장치 핸들 | 모든 장치 종료 및 드라이버 정리(`clear PsychOpenHMDVRCore`와 동일) |

## 주의할 점

- 지정한 핸들에 해당하는 열린 장치가 없으면 오류 없이 아무 동작도 하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVRCore-Close](https://psychtoolbox.org/docs/PsychOpenHMDVRCore-Close) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVRCore](PsychOpenHMDVRCore.md), [PsychOpenHMDVRCore('Open')](PsychOpenHMDVRCore-Open.md)</sub>
