# GPUTypeFromToGL — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GPUTypeFromToGL
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GPUTypeFromToGL — OpenGL 객체와 GPU 객체 간 데이터 전송](../../docs/PsychDemos/GPUTypeFromToGL.md)

---

##### > Psychtoolbox > PsychGPGPU

```matlab
outObj = GPUTypeFromToGL(cmd, inObj [, glObjType][, outObj][, keepmapped][, mapflags])
```

**참고(Note):** 이 명령을 호출하려면 먼저 다음 명령을 실행해 Psychtoolbox의 GPU 컴퓨팅 지원을 초기화해야 합니다.

```matlab
PsychImaging('AddTask', 'General', 'UseGPGPUCompute', 'GPUmat');
```

### 지원하는 `cmd` 명령 (Supported 'cmd' commands)

- `cmd == 0`: 핸들 `inObj`가 참조하는 `glObjType` 유형의 OpenGL 객체를 GPU 객체로 변환해 `outObj`로 반환합니다. 선택 입력 인자로 `outObj`를 전달하면 기존 객체를 재활용(recycle)해 OpenGL 객체의 내용만 채워 넣으려고 시도합니다. 그렇지 않으면 내용에 맞는 형식의 새 `outObj`를 생성합니다. `keepmapped`를 `1`로 설정하면 OpenGL 객체가 GPU 컴퓨팅 API에 매핑된 상태를 유지하며, 그렇지 않으면 변환 직후 즉시 매핑 해제(unmap)됩니다. 매핑 상태를 유지하면 더 효율적이지만 오작동을 막기 위해 객체를 더 신중하게 관리해야 합니다.
- `cmd == 1`: GPU 객체 `inObj`를 `glObjType` 유형의 OpenGL 객체로 변환해 `outObj`로 반환합니다. 가능하면 전달된 `outObj`를 재활용하고, 그렇지 않으면 새로 생성합니다. `keepmapped`의 의미는 `cmd == 0`과 같습니다.
- `cmd == 2`: OpenGL 객체의 매핑을 해제(unmap)합니다. 이전 복사 작업에서 선택 플래그 `keepmapped`를 `1`로 설정한 뒤, 해당 복사의 원본 또는 대상이었던 객체를 다시 OpenGL이나 `Screen()`(즉, Psychtoolbox 그리기 또는 영상 처리 함수)에서 사용하려면 반드시 이 명령을 호출해야 합니다. 매핑 해제는 올바른 OpenGL 동작을 위해 필수적이지만 Linux처럼 잘 동작하는 운영체제에서는 오버헤드가 1밀리초 미만입니다. `keepmapped` 플래그와 이 수동 매핑 해제 방식을 적절히 활용하면 불필요한 매핑 해제 호출을 줄일 수 있습니다.
- `cmd == 3`: GPU 컴퓨팅 툴킷에서 해당 OpenGL 객체의 사용을 제거합니다. 창이나 텍스처 핸들 `x`에 대해 `Screen('Close', x);`를 호출하는 등 OpenGL 객체를 파괴·삭제하기 전에 반드시 이 작업을 수행해야 합니다. 이 연산은 수 밀리초 수준으로 비용이 매우 크므로 꼭 필요한 경우에만 사용하십시오.
- `cmd == 4`: 모든 OpenGL 객체를 제거합니다. 보통 `Screen('CloseAll')`이나 `sca` 등으로 모든 화면 창(onscreen windows)을 닫기 전에 사용합니다. 이 캐시 플러시(cache flush)는 비용이 매우 큽니다.
- `cmd == 5`: `glObjType` 유형의 지정된 OpenGL 객체 `inObj`를 매핑하고 CUDA 메모리 포인터를 반환합니다. 외부 MEX 파일이 매핑된 리소스에 직접 접근할 수 있도록 하는 용도이며, 객체는 읽기 전용(read-only)으로 매핑됩니다.
- `cmd == 6`: `cmd == 5`와 동일한 동작을 수행하지만, 객체가 쓰기 전용(write-only)으로 매핑됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGPGPU/GPUTypeFromToGL.m`
