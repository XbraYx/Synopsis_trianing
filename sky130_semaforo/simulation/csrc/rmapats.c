// file = 0; split type = patterns; threshold = 100000; total count = 0.
#include <stdio.h>
#include <stdlib.h>
#include <strings.h>
#include "rmapats.h"

void  schedNewEvent (struct dummyq_struct * I1487, EBLK  * I1482, U  I621);
void  schedNewEvent (struct dummyq_struct * I1487, EBLK  * I1482, U  I621)
{
    U  I1776;
    U  I1777;
    U  I1778;
    struct futq * I1779;
    struct dummyq_struct * pQ = I1487;
    I1776 = ((U )vcs_clocks) + I621;
    I1778 = I1776 & ((1 << fHashTableSize) - 1);
    I1482->I667 = (EBLK  *)(-1);
    I1482->I668 = I1776;
    if (0 && rmaProfEvtProp) {
        vcs_simpSetEBlkEvtID(I1482);
    }
    if (I1776 < (U )vcs_clocks) {
        I1777 = ((U  *)&vcs_clocks)[1];
        sched_millenium(pQ, I1482, I1777 + 1, I1776);
    }
    else if ((peblkFutQ1Head != ((void *)0)) && (I621 == 1)) {
        I1482->I670 = (struct eblk *)peblkFutQ1Tail;
        peblkFutQ1Tail->I667 = I1482;
        peblkFutQ1Tail = I1482;
    }
    else if ((I1779 = pQ->I1384[I1778].I690)) {
        I1482->I670 = (struct eblk *)I1779->I688;
        I1779->I688->I667 = (RP )I1482;
        I1779->I688 = (RmaEblk  *)I1482;
    }
    else {
        sched_hsopt(pQ, I1482, I1776);
    }
}
#ifdef __cplusplus
extern "C" {
#endif
void SinitHsimPats(void);
#ifdef __cplusplus
}
#endif
