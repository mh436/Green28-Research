# R29 initial gap check

Parent verified locally at 785b5799163651bb6348f06ff269d82d19a8f996. The audit note single-plus16.md was read against R27 Repeat27, SingleSupport27, Contacts27 and Twenty27.

| Input | Available result | Gap for q+16 |
| --- | --- | --- |
| R27 counted_size | Km+c disjoint positions | Need both full end translates when D>2d |
| R27 extra_position | At least q+1 fractional positions | With K=3 and m=2 this gives only q+13 after the two translates |
| R27 two_positions | K=2 gives the first two rows and u<1/2 | Need zero propagation and repeated weights to order three or four |
| R27 trinomial_repeats | K=2 gives at least q+2 fractional positions | Need an excess of twelve in the sum of repetitions and starts of d-chains |
| R27 single_at_least_twenty | Arbitrary leading zeros, max(20,q+10) | The proof of this stronger R27 bound uses Contacts27 and Twenty27, both outside the R28 dependency closure. Bind their original R27 digests separately if used. |

For K≥3 and D≤2d, the fractional set and its d-translate meet in at most one position. This gives Km+2q+1. For D>2d, the generic count gives q+(K+1)m+2K−1. Only (K,m)=(3,2) remains at K≥3. The intended first formal inputs are the disjoint translates and explicit convolution rows. No external exclusion of a three-term factor is assumed.
