# SoundTrigger — PsychSound 녹음·캡처 기본 테스트·데모 (PsychObsolete)

- 원문: https://psychtoolbox.org/docs/SoundTrigger
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

새 PsychSound() 함수의 소리 녹음·캡처 기능을 보여 주는 기본 테스트이자 데모예요. 소속 폴더는 PsychObsolete예요. 호출 구문 전체는 원문에 없어 미확인이에요.

인자 duration은 소리 캡처 버퍼의 녹음 용량(초)이에요. 녹음이 시작되면 PsychSound는 녹음이 다시 멈출 때까지 duration초 용량의 내부 링 버퍼에 계속 녹음해요. 소리 녹음은 Matlab/Psychtoolbox 실행과 독립된 자동 배경 과정으로 비동기 수행돼요. 그래서 PsychSound가 배경에서 녹음하는 동안에도 Matlab 스크립트 실행(소리 출력, 응답 수집, 시각 출력 등)을 계속할 수 있어요. 버퍼에 새로 녹음된 소리 자료가 얼마나 있는지 조회하고, 녹음 중이나 녹음 뒤 언제든 그 자료를 버퍼에서 Matlab 행렬로 가져올 수 있어요. 버퍼 용량이 다 차면 새 자료를 저장하려고 오래된 소리 자료를 버리므로, 가장 최근 duration초 분량만 남아요.

선택지는 두 가지예요. 첫째, 캡처 시작부터 끝까지 전체 녹음 길이를 담을 만큼 큰 버퍼를 요청하고, 녹음이 끝난 뒤 녹음 자료를 Matlab 행렬로 읽어 내는 방법이에요. 구현이 가장 쉽고 시작-멈춤-가져오기의 선형 제어 흐름이 깔끔하지만, 최대 길이를 미리 알아야 하고 메모리를 많이 쓸 수 있어요. 둘째, 시행 반복 한 번의 길이만큼은 담을 수 있는 버퍼를 요청하고, 반복마다 녹음 일부를 폴링해 Matlab 행렬로 가져오는 방법이에요. 프로그래밍은 더 복잡하지만 메모리 사용은 적어요.

둘째 방법으로는 파일에 무한히 캡처하는 오디오 녹음기도 구현할 수 있어요. 원문은 while(1) 안에서 잠깐 기다리고, PsychSound에서 소리 자료 한 조각을 폴링해 가져와 행렬에 넣고, 행렬 내용을 파일에 덧붙이는 흐름을 적어요. 또 음성 트리거나 녹음한 소리를 소리 출력으로 되먹이는 것처럼 실시간 캡처·조작·분석도 할 수 있어요.

파일 위치는 `Psychtoolbox/PsychObsolete/SoundTrigger.m`이에요.

[역주] 원문의 Recordingcapacity와 Soundrecording은 띄어쓰기가 붙어 있고, Matlabs/Psychtoolboxs 표기는 소유격 형태가 어색해요. 또 during of after는 during or after로 보여요. Waitabit 표기도 원문 그대로 옮겼어요.
