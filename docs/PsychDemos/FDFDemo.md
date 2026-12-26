# FDFDemo — moglFDF로 만드는 "형태 없는 점 필드" 자극 데모

- 원문: https://psychtoolbox.org/docs/FDFDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

사용법: `FDFDemo(dotDensity, dotLifetime)`

`moglFDF` 함수로 형태 없는 점 필드(formless dot field)를 렌더링해 "움직임에서 오는 구조(structure from motion)" 지각을 만드는 단순한 무작위 점 움직임 자극을 생성해요. 자세한 내용은 "help moglFDF"를 보라고 해요. 데모는 무작위 점 자극으로 렌더링한 단순히 회전하는 3D 구를 보여 줘요.

선택 인자로 `dotDensity`와 `dotLifetime`을 줄 수 있어요. `dotDensity`는 배경과 전경 분포 모두에 쓸 점 수로 기본값은 10000이에요. `dotLifetime`은 프레임 단위 점 수명으로 기본값은 10프레임이에요.

조작 키는 이래요. ESCape 키는 데모를 끝내고, SPACE 키는 천천히 회전하는 구와 정지한 구를 전환해요. 'd'는 형태 없는 점 필드 자극과 디버그 시각화 표시를 전환하고, 't'는 그려진 물체의 텍스처 맵이 정한 색으로 전경 점을 그리는 것을 전환해요. 'r'은 분포를 빈 상태로 초기화한 뒤 점진적으로 다시 만들고, 'h'는 분포를 완전히 새로운 무작위 분포로 초기화해요. 왼쪽·오른쪽 화살표는 점 밀도인 `dotDensity` 인자를 5%씩 줄이거나 늘리고, 위·아래 화살표는 `dotLifetime`을 +/- 1 단계로 조절해요.

파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/FDFDemo.m`이에요.

[역주] 원문의 "paramter", "up-/down" 표기는 원문 표기로 보여요. 호출 구문에는 선택 인자 표시가 없지만 본문은 선택 인자라고 설명해요.
