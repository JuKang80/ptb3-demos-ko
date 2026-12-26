# KbQueue 계열 — 키 이벤트를 큐로 기록하기

- 원문: https://psychtoolbox.org/docs/KbQueueCreate , https://psychtoolbox.org/docs/KbQueueCheck
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성

## KbCheck 대신 쓰는 이유
KbQueueCreate·KbQueueStart·KbQueueStop·KbQueueCheck·KbQueueWait·KbQueueFlush·KbQueueRelease 조합은 KbCheck와 KbWait의 대체재예요. 장점은 세 가지예요.

1. KbCheck나 KbWait가 놓칠 짧은 키 입력을 reliably 감지해요.
2. 누른 시각을 더 정확히 기록해요.
3. 뗀 시각도 기록해요.

[역주] 원문에 영어 단어 "reliably"가 그대로 섞여 있는 문장이 있어요. 번역에서는 "놓치지 않고"로 옮겼어요.

## 한계
- KbQueueCheck를 부르기 전에 같은 키를 여러 번 누르면 처음과 마지막 누름·뗌 시각만 복원할 수 있어요. 다른 키에는 영향이 없어요.
- macOS에서 키를 아주 빠르게 연달아 누르면 이론상 큐가 차서 이벤트를 잃을 수 있어요. 큐는 최대 30개 이벤트를 담고 계속 비워지므로 실제 사용에서는 unlikely하다고 원문은 말해요.

## 기본 흐름
```matlab
KbQueueCreate;   % 큐 만들기 (장치·키 목록 지정 가능)
KbQueueStart;    % 이벤트 전달 시작. 이 전에는 아무것도 안 들어와요
% ... 자극 제시 ...
[pressed, firstPress, firstRelease, lastPress, lastRelease] = KbQueueCheck;
KbQueueStop;
KbQueueRelease;  % 자원 해제. 이후 다시 쓰려면 Create부터
```

## KbQueueCheck 반환값
직전 KbQueueCheck, KbQueueStart, KbQueueWait 이후의 키 입력 정보를 줘요. 채점된 이벤트는 지워지니 반환값을 바로 저장하세요.
- `pressed`: 키가 눌렸는지 여부
- `firstPress` / `firstRelease`: 키마다 처음 눌린/뗀 시각
- `lastPress` / `lastRelease`: 키마다 가장 최근에 눌린/뗀 시각
- 시각이 0이면 그 키의 이벤트가 없었다는 뜻이에요. 반응시간은 보통 `firstPress(키번호) - 자극 시작 시점`으로 계산해요.

## 인자 메모
- `keyList`는 256 길이의 double 벡터예요. 논리값(logical)이 아니에요. 값이 0인 키는 큐에 들어가지 않아요.
- `numSlots` 기본값은 10000이에요. 이벤트를 주기적으로 비우지 않으면 버퍼가 차서 새 이벤트 기록이 멈춰요.
- 마우스·조이스틱·게임패드 버튼도 키보드처럼 기록할 수 있어요.
