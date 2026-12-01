# CARLA에서 GIST 맵 사용하기

## 요구 사항

- 도로망만 확인할 때는 CARLA 0.9.15 서버와 호환되는 Python API가 필요하다.
- FBX를 가져오거나 후문 맵의 Unreal 파일을 설치할 때는 CARLA 0.9.15 소스 프로젝트, Unreal Engine 4.26, Windows PowerShell을 사용한다.

## GIST 전체 맵

### 제공되는 두 가지 OpenDRIVE

1. `export/roadrunner_snapshot_20260407/GIST_MAP.xodr`
   - RoadRunner 경량 export와 함께 생성된 파일
2. `carla/opendrive_snapshot/GIST_MAP.xodr`
   - 예전 CARLA 프로젝트에서 사용했던 별도 snapshot

두 파일은 SHA256이 다르며 동일 revision이 아니다. 재현 목적에 맞는 파일을 명시적으로 선택해야 한다.

### 방법 A — OpenDRIVE만 동적으로 확인

시각 mesh가 필요하지 않고 도로 연결과 waypoint만 확인하려면 CARLA Python API의 `generate_opendrive_world()`를 사용할 수 있다.

이 방법은 FBX의 건물, 수목, 재질 및 RoadRunner 장면 외형을 재현하지 않는다.

CARLA 서버를 실행하고, 이 저장소의 루트에서 서버와 호환되는 `carla` Python 패키지를 설치한 환경의 Python을 연다. 아래 코드는 로컬의 기본 RPC 포트인 2000에 연결해 기존 CARLA 월드를 GIST 도로망으로 교체한다.

```python
from pathlib import Path

import carla

xodr_path = Path("maps/GIST_MAP/carla/opendrive_snapshot/GIST_MAP.xodr")
client = carla.Client("127.0.0.1", 2000)
client.set_timeout(60.0)
world = client.generate_opendrive_world(xodr_path.read_text(encoding="utf-8-sig"))
print("로드된 맵:", world.get_map().name)
print("생성된 웨이포인트 수:", len(world.get_map().generate_waypoints(2.0)))
```

### 방법 B — FBX/XODR를 CARLA 소스 프로젝트로 가져오기

저장소 루트에서 다음 명령으로 import package를 CARLA의 `Import/GIST_MAP` 폴더에 준비한다.

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\prepare_carla_import.ps1 `
  -CarlaRoot "C:\path\to\carla"
```

준비된 파일을 확인한 뒤 CARLA 루트에서 import를 실행한다.

```powershell
cd C:\path\to\carla
python Util\BuildTools\Import.py --package GIST_MAP --no-carla-materials
```

성공하면 일반적으로 다음과 같은 asset 구조가 생성된다.

```text
Unreal/CarlaUE4/Content/GIST_MAP/
├── Config/
├── Maps/GIST_MAP/
└── Static/
```

### Unreal Editor에서 확인

1. `Unreal/CarlaUE4/CarlaUE4.uproject`를 UE4.26으로 연다.
2. Content Browser에서 `GIST_MAP` package를 찾는다.
3. 생성된 `.umap`을 연다.
4. 도로 mesh와 OpenDRIVE 정렬 상태를 확인한다.
5. spawn point, waypoint 및 차량 collision을 확인한다.

### 알려진 문제

- 건물과 수목을 포함한 전체 장면은 매우 크며 import 도중 오류 또는 불완전한 결과가 발생했다.
- 대형 asset을 제거한 단순화 버전은 CARLA에서 제한적으로 열렸지만 RoadRunner 원본과 시각적으로 달랐다.
- 현재 저장소에는 CARLA에서 바로 실행 가능한 완성 `GIST_MAP.umap`이 포함되어 있지 않다.
- 제공 FBX snapshot과 최신 RoadRunner 장면은 동일 revision이 아니다.
- 이 맵은 학습 데이터 생성에 사용되지 않았다.

### 검증 항목

import 후 최소한 다음을 확인한다.

- 맵이 Unreal Editor에서 열리는가
- XODR와 mesh 좌표가 정렬되는가
- CARLA Python client가 맵에 연결되는가
- driving waypoint가 생성되는가
- 필요한 구간에 spawn point를 둘 수 있는가
- 도로 재질과 collision이 정상인가

## GIST 후문 맵 설치

GIST 후문 맵은 CARLA 0.9.15 source project와 UE4.26에서 생성한 Unreal asset을 함께 제공한다. 저장소의 외부 이름은 `GIST_REAR_GATE`이지만 내부 CARLA package 이름은 호환성을 위해 `Failure_case_03`을 유지한다.

자동 설치 준비 스크립트:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install_gist_rear_gate_carla.ps1 `
  -CarlaRoot "C:\path\to\carla"
```

대상 폴더가 이미 있으면 스크립트가 중단된다. 기존 폴더에 병합하려는 경우에만 `-Force`를 추가한다.

수동으로 설치하려면 다음 폴더를 복사한다.

```text
저장소:
maps/GIST_REAR_GATE/carla/Content/Failure_case_03

CARLA project:
Unreal/CarlaUE4/Content/Failure_case_03
```

Unreal Editor에서 열 맵 경로:

```text
/Game/Failure_case_03/Maps/Failure_case_03/Failure_case_03
```

포함된 주요 asset:

- `Failure_case_03.umap`
- OpenDRIVE `Failure_case_03.xodr`
- Traffic Manager `.bin`
- 도로, 차선, 보도 및 curb static mesh
- 도로·보도 material과 texture
- package 설정 JSON

내부 폴더와 `.umap/.uasset` 파일명을 직접 바꾸지 않는다. Unreal asset 참조가 깨질 수 있다.

평가 경로는 다음 파일에 있다.

```text
maps/GIST_REAR_GATE/route/GIST_REAR_GATE_checkpoint_route.json
```

이 경로는 총 17개 체크포인트로 구성된다.

