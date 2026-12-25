# Eyelink('Message') — 링크 메시지 보내기

- 원문: https://psychtoolbox.org/docs/Eyelink-Message
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
[status =] Eyelink('Message', 'formatstring', [...])
```

링크 메시지의 서식을 지정해요. `printf()`와 같은 방식으로 쓰며, 인자에는 문자(chars)와 정수(ints)만 허용돼요. 전송 오류가 있으면 그 값을 반환해요.

[역주] 원문은 오류가 없을 때 `status`가 어떤 값인지 밝히지 않아 미확인으로 남겨요.
