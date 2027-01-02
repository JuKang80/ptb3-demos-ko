# MorphDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MorphDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MorphDemo — moglmorpher 3D 모양 모핑·렌더링 데모](../../docs/PsychDemos/MorphDemo.md)

---

##### > Psychtoolbox > PsychDemos > OpenGL4MatlabDemos > MorphDemo

```matlab
function MorphDemo([textureon][, dotson][, normalson][, stereomode])
```

`MorphDemo` — 3D 형상의 빠른 모핑(morphing)과 렌더링을 위해 `moglmorpher`를 사용하는 방법을 시연합니다. `moglmorpher`의 목적과 기능에 대한 정보는 `help moglmorpher`를 참조하십시오.

이 데모는 OBJ 파일에서 모핑 가능한 두 개의 형상을 불러온 뒤, 단순한 사인 함수(sine-function)로 모핑의 시간 경과를 정의하여 두 형상을 서로 연속적으로 모핑합니다.

이 데모는 일부 제한 사항과 함께 OpenGL-ES1과 호환됩니다. 즉, CPU 기반의 더 느린 모핑만 수행되며 `dotson` 플래그는 무시됩니다.

### 제어 키와 그 의미 (Control keys and their meaning)

- `'a'`: 객체를 관찰자로부터 멀리 이동시켜 축소(Zoom out)합니다.
- `'z'`: 객체를 관찰자에게 가까이 이동시켜 확대(Zoom in)합니다.
- `'k'` 및 `'l'`: 축을 중심으로 객체를 회전시킵니다.
- `'ESC'`: 데모를 종료합니다.

### 옵션 (Options)

- `textureon`: `1`로 설정하면 객체에 텍스처를 입히고, 그렇지 않으면 텍스처 없이 음영(shaded)만 적용합니다. 기본값은 `0`입니다.
- `dotson`: `0`(기본값)이면 표면만 표시합니다. `1`로 설정하면 기본 메시(underlying mesh)의 정점(vertices)을 시각화하기 위해 점들을 찍습니다. `2`로 설정하면 메시 자체를 형상 위에 겹쳐 표시합니다. `3` 또는 `4`로 설정하면 투영된 정점의 2D 좌표도 표준 MATLAB Figure 창에 함께 시각화합니다.
- `normalson`: `1`로 설정하면 표면 법선 벡터(surface normal vectors)를 표면 위의 작은 초록색 선으로 시각화합니다.
- `stereomode = n`: `n > 0`이면 입체 렌더링(stereoscopic rendering)을 활성화합니다. 약간 다른 두 시점에서 형상을 렌더링하고 Psychtoolbox의 내장 스테레오 디스플레이 알고리즘 중 하나를 사용하여 3D 자극을 제시합니다. 매우 초기 단계의 구현이므로 아직은 그다지 잘 동작하지 않습니다.

이 데모와 모핑 가능한 OBJ 형상들은 독일 튀빙겐(Tuebingen) 막스 플랑크 생물사이버네틱스 연구소(MPI for Biological Cybernetics)의 Dr. Quoc C. Vuong이 기여했습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/MorphDemo/MorphDemo.m`
