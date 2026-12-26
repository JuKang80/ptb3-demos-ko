# GPUTypeFromToGL — OpenGL 객체와 GPU 객체 사이 데이터 전송

- 원문: https://psychtoolbox.org/docs/GPUTypeFromToGL
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

사용법: `outObj = GPUTypeFromToGL(cmd, inObj [, glObjType][, outObj][, keepmapped][, mapflags])`

주의: 이 명령을 호출하려면 먼저 Psychtoolbox GPU 컴퓨팅 지원을 초기화하는 다음 명령을 호출해야 해요: `PsychImaging('AddTask', 'General', 'UseGPGPUCompute', 'GPUmat');`

지원하는 `cmd` 명령:
- cmd가 0이면, 핸들 inObj가 가리키는 glObjType형 OpenGL 객체를 GPU 객체로 변환해 outObj로 반환해요. 선택 인자 outObj를 입력으로 주면 재활용을 시도해 내용만 OpenGL 객체 내용으로 채워요. 그렇지 않으면 내용에 맞는 형식의 outObj를 새로 만들어요. `keepmapped`를 1로 설정하면 OpenGL 객체가 GPU 컴퓨팅 API에 매핑된 상태로 남고, 그렇지 않으면 변환 직후 매핑이 해제돼요. 매핑을 유지하면 더 효율적이지만 오작동을 막으려면 객체를 더 조심스럽게 관리해야 해요.
- cmd가 1이면, GPU 객체 inObj를 glObjType형 OpenGL 객체로 변환해 outObj로 반환해요. 넘겨받은 outObj가 있으면 가능하면 재활용하고, 그렇지 않으면 새로 만들어요. `keepmapped`는 cmd 0 설명을 보세요.
- cmd가 2이면, OpenGL 객체의 매핑을 해제해요. 복사 작업 중 선택 플래그 `keepmapped`를 1로 설정했고 이제 그 복사의 원본이나 대상이었던 객체를 OpenGL이나 Screen(), 즉 Psychtoolbox 그리기·이미지 처리 함수로 다시 쓰려면 반드시 해야 해요. 매핑 해제는 올바른 OpenGL 동작에 필요하지만, Linux처럼 잘 동작하는 운영체제에서는 1밀리초의 일부에 해당하는 오버헤드만 들어요. `keepmapped` 플래그와 이 수동 매핑 해제 방식을 잘 쓰면 때로 중복 매핑 해제 호출을 아낄 수 있어요.
- cmd가 3이면, GPU 컴퓨팅 툴킷 사용에서 OpenGL 객체를 제거해요. 창이나 텍스처 핸들 x에 대한 `Screen('Close', x);` 호출처럼 OpenGL 객체를 파괴·삭제하기 전에 반드시 해야 해요. 이 작업은 수 밀리초 수준으로 매우 비쌀 수 있으니 아껴 써야 해요.
- cmd가 4이면, 모든 OpenGL 객체가 제거돼요. 보통 `Screen('CloseAll')`이나 sca로 (모든) 온스크린 창을 닫기 전에 써요. 이 캐시 비우기는 매우 비싸요.
- cmd가 5이면, glObjType형 OpenGL 객체 inObj가 매핑되고 CUDA 메모리 포인터가 반환돼, 외부 mex 파일이 매핑된 자원에 직접 접근할 수 있어요. 객체는 읽기 전용으로 매핑돼요.
- cmd가 6이면, cmd 5와 같은 작업이 일어나지만 객체가 쓰기 전용으로 매핑돼요.

파일 위치는 `Psychtoolbox/PsychGPGPU/GPUTypeFromToGL.m`이에요.

[역주] 원문의 "neccessary" 오타와 소문자 "api" 표기는 원문 표기로 보여요. `mapflags` 인자의 의미는 원문에 설명이 없어 미확인이에요.
