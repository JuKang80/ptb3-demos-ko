# MorphTextureDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MorphTextureDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MorphTextureDemo — moglmorpher 3D 모양·텍스처 동시 모핑 데모](../../docs/PsychDemos/MorphTextureDemo.md)

---

##### > Psychtoolbox > PsychDemos > OpenGL4MatlabDemos > MorphDemo

```matlab
function MorphTextureDemo([dotson][, normalson][,stereomode][, usefastoffscreenwindows])
```

`MorphTextureDemo` — 3D 형상 **및** 텍스처의 빠른 모핑(morphing)과 렌더링을 위해 `"moglmorpher"`를 사용하는 방법을 시연합니다. `moglmorpher`의 목적과 기능에 대한 정보는 `help moglmorpher`를 참고하십시오.

이 데모는 OBJ 파일에서 모핑 가능한 두 개의 형상과 두 개의 텍스처를 불러온 뒤, 간단한 사인 함수(sine-function)로 모핑의 시간 경과를 정의하여 서로 연속적으로 모핑합니다.

조작 키와 의미(Control keys and their meaning):

- `'a'`: 물체를 관찰자로부터 멀리 이동시켜 축소(Zoom out)합니다.
- `'z'`: 물체를 관찰자에게 가까이 이동시켜 확대(Zoom in)합니다.
- `'k'` 및 `'l'`: 축을 기준으로 물체를 회전합니다.
- `'ESC'`: 데모를 종료합니다.

### 옵션 (Options)

- `dotson`: `0`(기본값)이면 표면만 표시합니다. `1`이면 기반 메시(mesh)의 정점(vertices)을 시각화하기 위해 점들을 표시합니다. `2`이면 메시 자체를 형상 위에 겹쳐 표시합니다. `3` 또는 `4`이면 투영된 정점의 2D 좌표도 표준 MATLAB figure 창에 함께 시각화됩니다.
- `normalson`: `1`로 설정하면 표면 법선 벡터(surface normal vectors)가 표면 위의 작은 초록색 선으로 시각화됩니다.
- `stereomode = n`: `n > 0`이면 입체(stereoscopic) 렌더링을 활성화합니다. 두 개의 약간 다른 시점에서 형상을 렌더링하며 Psychtoolbox 내장 스테레오 디스플레이 알고리즘 중 하나를 사용해 3D 자극을 제시합니다. 아직 매우 초기 구현이므로 완벽하게 동작하지는 않습니다.
- `usefastoffscreenwindows`: `0`(기본값)이면 어떤 그래픽 카드에서나 동작합니다. 최신 하드웨어를 사용한다면 `1`로 설정하십시오. 그러면 빠른 오프스크린 창(fast offscreen windows) 지원이 활성화되어 훨씬 더 빠르게 형상 모핑을 수행할 수 있습니다.

이 데모와 모핑 가능한 OBJ 형상은 독일 튀빙겐(Tuebingen) 막스플랑크 생물사이버네틱스 연구소(MPI for Biological Cybernetics)의 Dr. Quoc C. Vuong이 기여했습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/MorphDemo/MorphTextureDemo.m`
