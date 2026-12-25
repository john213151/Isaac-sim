#!/usr/bin/env bash
# Managed by repair_36_play.sh v1
set -Eeuo pipefail
if [[ "${BASH_SOURCE[0]}" != "$0" ]]; then echo "bash로 실행하세요." >&2; return 2; fi
if [[ "$EUID" -eq 0 ]]; then echo "sudo 없이 실행하세요." >&2; exit 2; fi
set +u
source /home/xyz0000/isaac/env_isaaclab/bin/activate
set -u
export PYTHONNOUSERSITE=1
cd /home/xyz0000/isaac/isaacsim_tutorials/36_g1_walking
/home/xyz0000/isaac/env_isaaclab/bin/python -c 'import hashlib,json,os,sys
from pathlib import Path
checks=json.loads(sys.argv[1])
for a in sys.argv[2:]:
    flag=a.split('"'"'='"'"',1)[0]
    if flag.startswith('"'"'--'"'"') and any(x.startswith(flag) for x in ('"'"'--random'"'"','"'"'--checkpoint'"'"','"'"'--motion_pkl'"'"')):
        raise SystemExit('"'"'이 실행 파일은 검증한 정책/모션 전용입니다. --random/--checkpoint/--motion_pkl 변경은 복구 도구에서 다시 지정하세요.'"'"')
if '"'"'--headless'"'"' not in sys.argv[2:] and not (os.environ.get('"'"'DISPLAY'"'"') or os.environ.get('"'"'WAYLAND_DISPLAY'"'"')):
    raise SystemExit('"'"'GUI 세션을 찾지 못했습니다. 로컬 데스크톱 터미널에서 실행하거나 --headless를 사용하세요.'"'"')
for filename,expected in checks.items():
    p=Path(filename)
    if not p.is_file(): raise SystemExit('"'"'필요한 파일이 없어 재생을 중단합니다: '"'"'+filename)
    h=hashlib.sha256()
    with p.open('"'"'rb'"'"') as f:
        for b in iter(lambda:f.read(1048576),b'"'"''"'"'): h.update(b)
    if h.hexdigest()!=expected:
        raise SystemExit('"'"'준비 이후 파일이 변경되었습니다. repair_36_play.sh를 다시 실행하세요: '"'"'+filename)
print('"'"'[확인] 모션과 학습 체크포인트 확인 완료. 지정한 학습 정책으로 재생합니다.'"'"',flush=True)
' '{"/home/xyz0000/isaac/isaacsim_tutorials/36_g1_walking/36_5_play_bruce_lee.py": "bf62f0695a55fb1660915341d02be6f2fc9ec7ecb6b912a0c587b1d2c4c59991", "/home/xyz0000/isaac/isaacsim_tutorials/36_g1_walking/g1_walking_env.py": "58c6196e85204ca6b1f69eb7e97eb64dfc66f0307cc09ee411f13ac37d6c32f9", "/home/xyz0000/isaac/isaacsim_tutorials/36_g1_walking/g1_brucelee_env.py": "85aaac487139d92d3cdde54e6fb98958e45e886b3d9cd0272b845a561e6d9084", "/home/xyz0000/isaac/isaacsim_tutorials/36_g1_walking/g1_retargeted_motions/kungfu_retargeted/Bruce_Lee_pose.pkl": "0a8552409c0d621424af13dc3dd3641a1c9bcde8b31c39b94115f0fe2e2fcc6a", "/home/xyz0000/isaac/isaacsim_tutorials/36_g1_walking/logs/rsl_rl/g1_brucelee_tutorial/model_2999.pt": "be8ac25b1ec14926ffc9b4be243cadf27493c86e56dbd14264c259cc25649dcd"}' "$@"
LOG_ROOT=/home/xyz0000/isaac_preflight_logs/36_play_20261015_150919_apzti_dc
PLAY_LOG="$(mktemp "$LOG_ROOT/play_bruce_XXXXXXXX.log")"
printf "[로그] %s\n" "$PLAY_LOG"
/home/xyz0000/isaac/env_isaaclab/bin/python 36_5_play_bruce_lee.py --checkpoint /home/xyz0000/isaac/isaacsim_tutorials/36_g1_walking/logs/rsl_rl/g1_brucelee_tutorial/model_2999.pt --motion_pkl /home/xyz0000/isaac/isaacsim_tutorials/36_g1_walking/g1_retargeted_motions/kungfu_retargeted/Bruce_Lee_pose.pkl --num_envs 1 "$@" 2>&1 | tee "$PLAY_LOG"
