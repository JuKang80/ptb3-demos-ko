# PsychPowerMate('Open') — PowerMate 장치 열기

연결된 Griffin PowerMate USB 노브 장치를 열고 이후 제어 명령에 사용할 핸들을 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
handle = PsychPowerMate('Open');                 % 처음 찾은 PowerMate 열기
handle = PsychPowerMate('Open', deviceId, 20000); % 특정 장치·버퍼 크기로 열기 (Linux)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceId` | `PsychPowerMate('List')`로 조회한 특정 PowerMate 장치 ID | 처음 발견된 장치 |
| `historySize` | Linux 배경 기록(`StartHistory`/`GetHistory`) 최대 이벤트 버퍼 크기 | `10000` |

## 주의할 점

- Linux 기본 `historySize`인 `10000`은 버튼 누름+뗌 약 5,000회 또는 노브 약 104회전(1단위당 약 3.8도)에 해당하며, 버퍼가 가득 차면 새 기록이 중단됩니다.
- 사용이 끝나면 반드시 `PsychPowerMate('Close', handle)`로 장치를 닫아 줍니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPowerMate](https://psychtoolbox.org/docs/PsychPowerMate) · 확인: 2026-12-25 · 관련: [PsychPowerMate](PsychPowerMate.md), [PsychPowerMate('List')](PsychPowerMate-List.md), [PsychPowerMate('Close')](PsychPowerMate-Close.md), [PsychPowerMate('Get')](PsychPowerMate-Get.md)</sub>
