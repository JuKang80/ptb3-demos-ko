# Eyelink('Command') — 링크 명령 보내기

- 원문: https://psychtoolbox.org/docs/Eyelink-Command
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
[status =] Eyelink('Command', 'formatstring', [...])
```

링크 명령의 서식을 지정해요. `printf()`와 같은 방식으로 쓰며, 인자에는 문자(chars)와 정수(ints)만 허용돼요. 명령 결과를 반환하고, 명령이 끝나는 데 500 msec까지 허용해요.

[역주] 원문은 `status` 반환값의 의미(성공 시 값 등)를 밝히지 않아 미확인으로 남겨요.
