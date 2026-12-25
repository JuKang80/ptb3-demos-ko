# KbKeysAction — 눌린 키에 따라 값을 올리거나 내리기

- 원문: https://psychtoolbox.org/docs/KbKeysAction
- 확인 날짜: 2026-12-25
- 번역 범위: 전문 (단독 페이지 본문이 예시 조각뿐이라, PsychBasic 목록의 한 줄 설명과 함께 재구성. 인자·반환값의 세부 의미는 원문에 없어 미확인)

PsychBasic 목록은 이 함수를 "눌린 키에 따라 증가하거나 감소한 값을 반환한다"고 소개해요.

단독 페이지 본문은 설명 없이 예시 조각만 남아 있어요. 원문은 "now, with the help of mapKeys (3rd example could be improved)"라는 문장으로 시작해요.

```matlab
lum = KbKeysAction(keyCodes, 'a', 's', lum, -50, 50);
depth = KbKeysAction(keyCodes, 'z', 'x', depth, -50, 50);
quitTime = KbKeysAction(keyCodes, '', 'q', 0, 0, 1);
```

예시로 보면 키코드 배열과 두 키 이름, 현재 값, 하한·상한으로 보이는 두 숫자를 받아 조정된 값을 돌려주는 형태예요. 다만 각 인자의 정확한 의미와 증가·감소 폭은 원문에 적혀 있지 않아 미확인이에요.

파일 위치는 `Psychtoolbox/PsychBasic/KbKeysAction.m`예요.
