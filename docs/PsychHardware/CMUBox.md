# CMUBox — CMU·PST·Bitwhacker·fORP 시리얼 반응 박스 통합 드라이버

> 📘 원문 번역본: [CMUBox — 원문 충실 번역](../../docs-full-ko/PsychHardware/CMUBox.md)

CMU, PST(E-Prime), Bitwhacker(UBW32/StickOS), Curdes fORP, RTBox 단순 모드, Cedrus Lumina 등 다양한 시리얼 포트 기반 반응 박스를 통합 인터페이스로 제어하는 함수입니다.

## 자주 쓰는 예시

```matlab
boxHandle = CMUBox('Open', 'pst', 'COM3', 'ftdi');  % 반응 박스 열기
evt = CMUBox('GetEvent', boxHandle, 1);             % 다음 버튼/TTL 이벤트 대기
if ~isempty(evt) && evt.trouble == 0
    reactionTime = evt.time;
end
CMUBox('Close', boxHandle);                         % 연결 닫기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `cmd` | 하위 명령 (`'Open'`, `'Close'`, `'GetEvent'`, `'Status'`) | 필수 |
| `handle` | `'Open'`이 반환한 박스 핸들(`'Open'`에서는 `boxtype` 문자열 전달) | 필수 |
| `varargin` | 각 하위 명령별 선택 인자(`portName`, `options`, `waitForEvent` 등) | 명령별 기본값 |

## 주의할 점

- Windows에서는 장치 관리자의 해당 COM 포트 고급 설정에서 FIFO 버퍼를 `1 Byte`로 낮추거나 비활성화한 뒤 재부팅해야 타임스탬프 정확도와 경고를 방지할 수 있습니다.
- USB-시리얼 변환기는 FTDI 칩셋 제품이 권장되며, `'Open'` 호출 시 `'ftdi'` 옵션을 넘기면 타이밍 최적화가 활성화됩니다.
- `evt.trouble`이 `0`이 아닌 이벤트는 타임스탬프가 손상된 상태이므로 분석에서 제외하고 포트·FIFO 설정을 점검합니다.

---
<sub>출처: [psychtoolbox.org/docs/CMUBox](https://psychtoolbox.org/docs/CMUBox) · 확인: 2026-12-23 · 관련: [CMUBox('Open')](CMUBox-Open.md), [CMUBox('GetEvent')](CMUBox-GetEvent.md), [CMUBox('Close')](CMUBox-Close.md), [CMUBox('Status')](CMUBox-Status.md), [Bitwhacker](Bitwhacker.md), [IOPort](IOPort.md)</sub>
