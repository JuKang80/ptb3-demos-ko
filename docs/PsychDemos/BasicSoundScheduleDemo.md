# BasicSoundScheduleDemo — 소리 스케줄·버퍼 기본 데모

- 원문: https://psychtoolbox.org/docs/BasicSoundScheduleDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`BasicSoundScheduleDemo([wavfilenames][, device])`

PsychDemos 소속 데모로 두 가지를 보여 줘요. 첫째, `PsychPortAudio`의 오디오 스케줄로 재생할 소리 시퀀스를 미리 프로그래밍하고 재생 중에도 새 소리를 동적으로 추가하는 법이에요. 일반 오디오 플레이어의 재생목록과 비슷해요. 둘째, 세션 시작 전에 미리 채운 오디오 버퍼를 많이 만들어 쓰는 법이에요. 실험 시작 전에 필요한 소리를 빠른 재생과 적은 메모리 사용에 맞춘 형식으로 메모리에 미리 올려 둘 수 있고, 이는 시각 자극에서 텍스처나 오프스크린 창에 해당하는 개념이라고 원문은 설명해요.

- `wavfilenames`: 불러와 재생할 .wav 파일 이름이나, 여러 파일 이름의 셀 배열이에요. 생략하면 Psychtoolbox가 제공하는 기본 소리 파일을 불러와요.
- `device`: 쓸 사운드카드의 장치 인덱스예요.

데모는 먼저 모든 소리 파일을 불러와 가능하면 같은 샘플링 레이트로 리샘플링한 뒤, 각 파일의 첫 1초를 재생해요. 그다음 대화식 모드로 들어가 F1~F10 키나 문자 키로 재생할 파일을 고르고, 다른 키를 누르면 대화식 루프를 빠져나와요. 루프가 끝나면 소리 파일 일부를 다른 방법으로 약 2회 반복 재생한 뒤 종료해요.

파일 위치는 `Psychtoolbox/PsychDemos/BasicSoundScheduleDemo.m`이에요.

[역주] 원문의 "samplingrate"는 띄어쓰기가 빠져 있어요.
