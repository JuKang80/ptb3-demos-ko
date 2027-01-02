# CMUBox('GetEvent') — 반응 박스 큐에서 다음 이벤트 가져오기

시리얼 반응 박스의 내부 큐에 쌓인 다음 버튼·TTL 이벤트를 구조체 `evt`로 꺼내 오는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
evt = CMUBox('GetEvent', boxHandle);     % 비차단 조회(새 이벤트 없으면 [])
evt = CMUBox('GetEvent', boxHandle, 1);  % 유효한 이벤트가 올 때까지 대기
if ~isempty(evt) && evt.trouble == 0
    reactionTime = evt.time - stimOnset;
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `CMUBox('Open')`이 반환한 반응 박스 핸들 | 필수 |
| `waitForEvent` | `1`이면 새 이벤트가 생길 때까지 대기, `0`이면 즉시 반환(없으면 `[]`) | `0` |

## 주의할 점

- 반환된 `evt` 구조체는 `evt.state`(버튼/TTL 상태 바이트; Bitwhacker는 버튼 번호 `0`~`9`), `evt.time`(`GetSecs` 타임스탬프), `evt.trouble`(`0`이면 정상) 필드를 포함합니다.
- `evt.trouble ~= 0`이면 해당 타임스탬프를 신뢰할 수 없습니다. 특히 CMU/PST 박스와 fORP 모드 1에서는 이후 이벤트 타임스탬프까지 모두 무효화될 수 있으나, Bitwhacker와 fORP 모드 `0·2·4·6`은 해당 이벤트만 무효이고 이후 회복됩니다.
- 타임스탬프 지연은 네이티브 시리얼 포트에서 약 1~2 ms, USB-시리얼 변환기에서는 최상 조건 기준 약 2~3 ms입니다.

---
<sub>출처: [psychtoolbox.org/docs/CMUBox](https://psychtoolbox.org/docs/CMUBox) · 확인: 2026-12-25 · 관련: [CMUBox](CMUBox.md), [CMUBox('Open')](CMUBox-Open.md), [CMUBox('Close')](CMUBox-Close.md), [CMUBox('Status')](CMUBox-Status.md)</sub>
