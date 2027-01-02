# CMUBox('Open') — 시리얼 반응 박스 연결 열기

지정한 모델(`boxtype`)과 시리얼 포트(`portName`)의 반응 박스를 열어 초기화하고 이후 제어에 사용할 `handle`을 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
boxHandle = CMUBox('Open', 'pst', 'COM3', 'ftdi');            % FTDI USB-시리얼로 PST 박스 열기
boxHandle = CMUBox('Open', 'forpserial-2', '/dev/ttyUSB0');   % fORP 모드 2(누름·뗌 보고) 열기
boxHandle = CMUBox('Open', 'bitwhacker', '/dev/ttyACM0', 'norelease', 0.030);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `boxtype` | 장치 종류 (`'bitwhacker'`, `'cmu'`, `'pst'`, `'forpserial-0/1/2/4/6'`, `'rtbox'`, `'lumina'`) | 필수 |
| `portName` | 연결된 시리얼 포트 이름(예: `'COM3'`, `'/dev/ttyUSB0'`) | 처음 감지된 시리얼 포트 |
| `options` | 동작 옵션 문자열 (`'ftdi'`=FTDI 타이밍 최적화, `'norelease'`=뗌·TTL 하강 무시) | 없음 |
| `debounceSecs` | Bitwhacker용 버튼 디바운스 간격(초) | `0.030` |
| `isInverted` | Bitwhacker 9개 입력 라인의 논리 반전 벡터 (`1`=low가 누름, `0`=high가 누름) | `[1 1 1 1 1 1 1 1 1]` |

## 주의할 점

- 시리얼 장치가 여러 개 연결된 시스템에서 `portName`을 생략하면 다른 포트에 붙어 멈출 수 있으므로 포트 이름을 명시하는 편이 안전합니다.
- `pst` 모드는 `19200 Baud / 8N1 / 800 samples/s`(E-Prime 표준) 설정을 전제하므로 박스 DIP 스위치가 다르면 연결이 실패하거나 정지합니다.
- fORP(FIU-005)는 스트리밍 방식의 `'forpserial-1'`보다 상태 변화 시에만 1바이트를 보내는 `'forpserial-0'`, `'-2'`, `'-4'`, `'-6'` 모드가 효율적이고 권장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/CMUBox](https://psychtoolbox.org/docs/CMUBox) · 확인: 2026-12-25 · 관련: [CMUBox](CMUBox.md), [CMUBox('GetEvent')](CMUBox-GetEvent.md), [CMUBox('Close')](CMUBox-Close.md), [CMUBox('Status')](CMUBox-Status.md)</sub>
