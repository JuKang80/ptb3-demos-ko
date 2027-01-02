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

**참고(Note):** 이 명령을 호출하려면 먼저 다음 명령을 호출하여 Psychtoolbox GPU 컴퓨팅 지원을 초기화해야 합니다.

```matlab
PsychImaging('AddTask', 'General', 'UseGPGPUCompute', 'GPUmat');
```

### 지원되는 `cmd` 명령 (Supported 'cmd' commands)

- `cmd == 0`: 핸들 `inObj`가 참조하는 `glObjType` 유형의 OpenGL 객체를 GPU 객체로 변환하여 `outObj`로 반환합니다. 선택 입력 인자 `outObj`가 주어지면 재활용을 시도하여, 그 내용을 OpenGL 객체의 내용으로 채우기만 합니다. 그렇지 않으면 내용에 맞는 형식의 새 `outObj`를 생성합니다. `keepmapped`를 `1`로 설정하면 OpenGL 객체가 GPU 컴퓨팅 API에 매핑된 상태를 유지하고, 그렇지 않으면 변환 직후 즉시 언매핑(unmapped)됩니다. 객체를 매핑 상태로 유지하는 편이 더 효율적이지만, 오작동을 방지하기 위해 객체를 더 주의 깊게 관리해야 합니다.
- `cmd == 1`: GPU 객체 `inObj`를 `glObjType` 유형의 OpenGL 객체로 변환하여 `outObj`로 반환합니다. 전달된 `outObj`가 있으면 가능할 경우 재활용을 시도하고, 그렇지 않으면 새로 생성합니다. `keepmapped`는 `cmd`가 `0`일 때의 설명을 참조하십시오.
- `cmd == 2`: OpenGL 객체의 매핑을 해제(unmap)합니다. 이전 복사 작업 중 선택 플래그 `keepmapped`를 `1`로 설정했고, 이제 그 복사의 원본이나 대상이었던 객체를 OpenGL이나 `Screen()`(즉, Psychtoolbox 그리기 또는 이미지 처리 함수)에서 다시 사용하려면 반드시 이 명령을 호출해야 합니다. 올바른 OpenGL 동작을 위해 언매핑이 필요하지만, Linux처럼 잘 동작하는 운영체제에서도 밀리초 미만의 오버헤드가 발생합니다. `keepmapped` 플래그와 이 수동 언매핑 메서드를 영리하게 활용하면 중복된 언매핑 호출을 줄일 수 있습니다.
- `cmd == 3`: GPU 컴퓨팅 툴킷에서 사용 중인 OpenGL 객체를 제거합니다. 이 작업은 OpenGL 객체를 파괴/삭제하기 전에(예: 윈도우나 텍스처 핸들 `x`에 대해 `Screen('Close', x);`를 호출하기 전에) 반드시 수행해야 합니다. 이 연산은 수 밀리초 수준으로 비용이 매우 클 수 있으므로 꼭 필요할 때만 사용하십시오.
- `cmd == 4`: 모든 OpenGL 객체를 제거합니다. 보통 `Screen('CloseAll')`이나 `sca` 등을 통해 (모든) 온스크린 윈도우를 닫기 전에 사용합니다. 이 캐시 플러시(cache flush)는 비용이 매우 큽니다!
- `cmd == 5`: `glObjType` 유형의 지정된 OpenGL 객체 `inObj`를 매핑하고, 외부 MEX 파일이 매핑된 리소스에 직접 접근할 수 있도록 CUDA 메모리 포인터를 반환합니다. 객체는 읽기 전용(read-only)으로 매핑됩니다.
- `cmd == 6`: `cmd == 5`와 동일한 동작을 수행하지만, 객체가 쓰기 전용(write-only)으로 매핑됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGPGPU/GPUTypeFromToGL.m`
