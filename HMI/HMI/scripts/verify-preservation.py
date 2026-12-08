from pathlib import Path
import hashlib,json,sys
solution=Path(__file__).resolve().parents[1]
plc_root=solution.parents[1]
manifest=json.loads((solution/'docs/source-preservation.json').read_text())
changed=[]
for relative,expected in manifest['files'].items():
    if relative=='HMI/HMI/HMI.sln' or Path(relative).name=='.DS_Store': continue
    path=plc_root/relative
    if not path.is_file() or hashlib.sha256(path.read_bytes()).hexdigest()!=expected: changed.append(relative)
print(json.dumps({'checked':sum(r!='HMI/HMI/HMI.sln' and Path(r).name!='.DS_Store' for r in manifest['files']),'changed':changed},ensure_ascii=False,indent=2))
sys.exit(bool(changed))
