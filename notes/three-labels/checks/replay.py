"""Sequential, read-only checks of the three-label notes. Python 3.10+."""
import hashlib
from pathlib import Path
import subprocess
import sys

here = Path(__file__).resolve().parent
root = here.parent
if not __debug__:
    raise SystemExit('Enable Python assertions')
if sys.version_info < (3, 10):
    raise SystemExit('Use Python 3.10 or later')


def digest(data):
    return hashlib.sha256(data).hexdigest()


def verify():
    rows = (root / 'SHA256SUMS').read_text(encoding='utf8').splitlines()
    expected = {}
    for row in rows:
        check, entry = row.split('  ', 1)
        path = (root / entry).resolve()
        if not path.is_relative_to(root) or entry in expected:
            raise ValueError(entry)
        if digest(path.read_bytes()) != check:
            raise ValueError('Digest mismatch in ' + entry)
        expected[entry] = check
    print('Checked', len(expected), 'file digests')
    for name in [f'r{n}' for n in range(48, 55)] + ['ends', 'grid', 'switch']:
        reference = name + ('.json' if name.startswith('r') else '.txt')
        for entry in [name + '.py', reference]:
            if 'checks/' + entry not in expected:
                raise ValueError('Missing manifest entry ' + entry)
        proc = subprocess.run(
            [sys.executable, '-I', '-S', '-B', '-X', 'utf8', str(here / (name + '.py'))],
            cwd=here, check=True, stdout=subprocess.PIPE, text=True, encoding='utf8')
        result = (here / reference).read_bytes()
        if reference.endswith('.json'):
            # Each round compares its own byte string before printing a digest.
            if digest(result) not in proc.stdout:
                raise ValueError('No verified digest for ' + name)
        elif proc.stdout.rstrip() != result.decode('utf8').rstrip():
            raise ValueError('Replay mismatch for ' + name)
        print(name, 'OK', digest(result)[:16])


if __name__ == '__main__':
    verify()
