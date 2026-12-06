# Boundary checks and failed alternatives

All arithmetic in the replay is integral or rational. The main theorems quantify over real coefficients through Lean. Local masks and signed words in this file satisfy only the stated local constraints. [Replay source](../scripts/controls.py) · [Exact results](../evidence/controls.json)

| Check | Inputs and result |
|---|---|
| Integer quotient swap | 95 distinct rational probes \(0<u<1\) and candidate pairs from \([-2,3]^2\) for each \(E=-1,0,1\). The retained counts are 68, 48, 95 respectively. Their only pairs are \((0,1),(1,0),(1,0)\). |
| Signed norm flip | 2,976 integer row evaluations. The \(3t+a\) rows include 36 with \(3h=a\), 80 with \(2h=a\), and 112 with \(h=x\). The two norm words are built separately by polynomial multiplication with the same integer quotient. |
| Short prefix update | 15,050 coefficients agree with division by the mask through \(t+a\). A local example at \(a=1,t=3\) gives \(-3\) at \(t+a+1\); extending the truncated formula there gives \(-2\). |
| New cubic read | 1,260 independently generated local words at \(i=ma\), \(4\le m\le8\). The read \(i+a\) is below \(r\) in 700, equal in 140, and above in 420. The largest \(D_{i+a}\) is \(-8\). |
| Independent boundary enumeration | 2,720 assignments cover every mask bit in \((i,i+a]\), every mass bit in \((0,a)\), both values at the loss, and signed edge masses from \(-2\) to 1 for \(1\le a\le4,\ i=4a,5a\). The two tags always increase the catalogue size from eight to ten. The 1,360 cases with negative edge mass test a relaxation of the actual geometric constraints. |

At \(a=3,\ t=9,\ h=1,\ C=-2\), one signed test word gives the true reflected read 5. Removing the \(3s\) constant gives 7. This shows why deleting that slot invalidates the identity. The word is outside the binary hypotheses.

The sharper local example for \(D_{i+a}\) has \(a=1,i=4,r=5\), initial unit positions \(0,1,2,3\) and mass prefix \(1,0,0,0,0,1\). Integer division gives leading tags \((2,2)\) and \((3,8)\). This tests contact and equality in an inequality on truncated words. It provides no actual counterexample, no existence proof for a quartic factorization and no upper bound on the optimal value count.

The endpoint argument would fail with an uncontrolled \(J_v=2\); the real contact at \(t+j=t+(j-p)+p\) excludes that case. The quartic proof also cannot replace \(M_{i+a}\) by the early cofactor value across \(i+a\ge r\). It uses the separate one-sided bound \(M_{i+a}\le1\). A direct symbolic expansion of the fourth inverse read exceeded the Lean heartbeat allowance. Factoring out the polynomial remainder made the equality provable within the existing guard. Seven intermediate diagnostics, including a linter warning, are bound to their recorded inputs. [Diagnostic index](../logs/diagnostics-index.json)
