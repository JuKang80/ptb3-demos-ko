# SpriteDemo — 마우스를 따라가는 스프라이트 데모

- 원문: https://psychtoolbox.org/docs/SpriteDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

`SpriteDemo`

스프라이트를 화면을 가로질러 애니메이션해요. 이미지는 거대한 커서처럼 마우스를 따라가요.

애니메이션을 만드는 방법은 많아요. 가장 간단한 방법은 MovieDemo처럼 모든 프레임을 미리 계산해 무비를 보여 주는 거예요. 비교적 작은 물체가 예측 불가능하게 움직이는 것을 보여 주고 싶을 때는 스프라이트가 더 나은 접근일 수 있어요. 여기서는 스프라이트 이미지를 담은 오프스크린 창 하나를 만들어 애니메이션 프레임마다 화면으로 복사하는데, 화면 위치는 `Screen('CopyWindow')`의 목적지 rect 인자로 지정해요. 같이 보기는 MovieDemo예요.

이력: tj <thomasjerde@hotmail.com>에게 감사해요. 웹 주소는 http://groups.yahoo.com/group/psychtoolbox/message/1101 이에요. 6/20/02 awi가 TargetDemo로 작성했고, 같은 날 dgp가 외관을 다듬어 SpriteDemo로 이름을 바꿨어요. 8/25/06 rhh가 스프라이트에 노이즈를 추가하고 주석을 확장했어요. 10/14/06 dhb가 변경된 prefs를 저장·복원하고 주석을 더 자세히 달았어요. 09/20/09 mk가 Peter April의 제안에 따라 screenNumber 선택을 개선했어요.

파일 위치는 `Psychtoolbox/PsychDemos/SpriteDemo.m`이에요.

[역주] 원문 호출 구문에 괄호가 없어요.
