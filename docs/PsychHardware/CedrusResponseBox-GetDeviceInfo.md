# CedrusResponseBox('GetDeviceInfo') — 반응 박스 모델·타이밍 정보 조회

연결된 Cedrus 반응 박스의 모델명, 펌웨어 버전, 포트 이름 및 왕복 지연 등 타이밍 진단 정보를 구조체로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
devInfo = CedrusResponseBox('GetDeviceInfo', boxHandle);
fprintf('모델: %s (포트: %s)\n', devInfo.modelId, devInfo.port);
fprintf('왕복 지연 중앙값: %.2f ms\n', devInfo.roundtriptime * 1000);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `CedrusResponseBox('Open')`이 반환한 반응 박스 핸들 | 필수 |

## 주의할 점

- 주요 필드는 `Name`, `VersionMajor`, `VersionMinor`, `productId`(`'Lumina'`, `'VoiceKey'`, `'RB response pad'` 등), `modelId`(`'RB-530'`~`'RB-834'` 등), `port`입니다.
- 타이밍 진단 필드(`roundtriptime`, `roundtripstddev`, `rttresetdelay`, 초 단위)가 `-1` 또는 `0`이면 정보를 사용할 수 없는 상태이며, `rttresetdelay`가 `3 ms`를 넘으면 타이머 측정 신뢰도가 떨어집니다.

---
<sub>출처: [psychtoolbox.org/docs/CedrusResponseBox](https://psychtoolbox.org/docs/CedrusResponseBox) · 확인: 2026-12-25 · 관련: [CedrusResponseBox](CedrusResponseBox.md), [CedrusResponseBox('Open')](CedrusResponseBox-Open.md), [CedrusResponseBox('RoundTripTest')](CedrusResponseBox-RoundTripTest.md)</sub>
