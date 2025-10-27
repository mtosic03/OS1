
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	0000b117          	auipc	sp,0xb
    80000004:	5f013103          	ld	sp,1520(sp) # 8000b5f0 <_GLOBAL_OFFSET_TABLE_+0x8>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	21c060ef          	jal	ra,80006238 <start>

0000000080000020 <spin>:
    80000020:	0000006f          	j	80000020 <spin>
	...

0000000080001000 <_ZN3TCB13contextSwitchEPNS_7ContextES1_>:
.global _ZN3TCB13contextSwitchEPNS_7ContextES1_
.type _ZN3TCB13contextSwitchEPNS_7ContextES1_, @function
_ZN3TCB13contextSwitchEPNS_7ContextES1_:
    sd ra, 0 * 8(a0)
    80001000:	00153023          	sd	ra,0(a0) # 1000 <_entry-0x7ffff000>
    sd sp, 1 * 8(a0)
    80001004:	00253423          	sd	sp,8(a0)

    ld ra, 0 * 8(a1)
    80001008:	0005b083          	ld	ra,0(a1)
    ld sp, 1 * 8(a1)
    8000100c:	0085b103          	ld	sp,8(a1)

    80001010:	00008067          	ret

0000000080001014 <copy_and_swap>:
# a1 holds expected value
# a2 holds desired value
# a0 holds return value, 0 if successful, !0 otherwise
.global copy_and_swap
copy_and_swap:
    lr.w t0, (a0)          # Load original value.
    80001014:	100522af          	lr.w	t0,(a0)
    bne t0, a1, fail       # Doesn’t match, so fail.
    80001018:	00b29a63          	bne	t0,a1,8000102c <fail>
    sc.w t0, a2, (a0)      # Try to update.
    8000101c:	18c522af          	sc.w	t0,a2,(a0)
    bnez t0, copy_and_swap # Retry if store-conditional failed.
    80001020:	fe029ae3          	bnez	t0,80001014 <copy_and_swap>
    li a0, 0               # Set return to success.
    80001024:	00000513          	li	a0,0
    jr ra                  # Return.
    80001028:	00008067          	ret

000000008000102c <fail>:
    fail:
    li a0, 1               # Set return to failure.
    8000102c:	00100513          	li	a0,1
    80001030:	00008067          	ret
	...

0000000080001040 <_ZN5Riscv14supervisorTrapEv>:
.align 4
.global _ZN5Riscv14supervisorTrapEv
.type _ZN5Riscv14supervisorTrapEv, @function
_ZN5Riscv14supervisorTrapEv:
    # push all registers to stack
    addi sp, sp, -256
    80001040:	f0010113          	addi	sp,sp,-256
    .irp index, 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31 
    sd x\index, \index * 8(sp)
    .endr
    80001044:	00013023          	sd	zero,0(sp)
    80001048:	00113423          	sd	ra,8(sp)
    8000104c:	00213823          	sd	sp,16(sp)
    80001050:	00313c23          	sd	gp,24(sp)
    80001054:	02413023          	sd	tp,32(sp)
    80001058:	02513423          	sd	t0,40(sp)
    8000105c:	02613823          	sd	t1,48(sp)
    80001060:	02713c23          	sd	t2,56(sp)
    80001064:	04813023          	sd	s0,64(sp)
    80001068:	04913423          	sd	s1,72(sp)
    8000106c:	04a13823          	sd	a0,80(sp)
    80001070:	04b13c23          	sd	a1,88(sp)
    80001074:	06c13023          	sd	a2,96(sp)
    80001078:	06d13423          	sd	a3,104(sp)
    8000107c:	06e13823          	sd	a4,112(sp)
    80001080:	06f13c23          	sd	a5,120(sp)
    80001084:	09013023          	sd	a6,128(sp)
    80001088:	09113423          	sd	a7,136(sp)
    8000108c:	09213823          	sd	s2,144(sp)
    80001090:	09313c23          	sd	s3,152(sp)
    80001094:	0b413023          	sd	s4,160(sp)
    80001098:	0b513423          	sd	s5,168(sp)
    8000109c:	0b613823          	sd	s6,176(sp)
    800010a0:	0b713c23          	sd	s7,184(sp)
    800010a4:	0d813023          	sd	s8,192(sp)
    800010a8:	0d913423          	sd	s9,200(sp)
    800010ac:	0da13823          	sd	s10,208(sp)
    800010b0:	0db13c23          	sd	s11,216(sp)
    800010b4:	0fc13023          	sd	t3,224(sp)
    800010b8:	0fd13423          	sd	t4,232(sp)
    800010bc:	0fe13823          	sd	t5,240(sp)
    800010c0:	0ff13c23          	sd	t6,248(sp)

    call _ZN5Riscv20handleSupervisorTrapEv
    800010c4:	15c040ef          	jal	ra,80005220 <_ZN5Riscv20handleSupervisorTrapEv>

    # pop all registers from stack
    .irp index, 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31
    ld x\index, \index * 8(sp)
    .endr
    800010c8:	00013003          	ld	zero,0(sp)
    800010cc:	00813083          	ld	ra,8(sp)
    800010d0:	01013103          	ld	sp,16(sp)
    800010d4:	01813183          	ld	gp,24(sp)
    800010d8:	02013203          	ld	tp,32(sp)
    800010dc:	02813283          	ld	t0,40(sp)
    800010e0:	03013303          	ld	t1,48(sp)
    800010e4:	03813383          	ld	t2,56(sp)
    800010e8:	04013403          	ld	s0,64(sp)
    800010ec:	04813483          	ld	s1,72(sp)
    800010f0:	05013503          	ld	a0,80(sp)
    800010f4:	05813583          	ld	a1,88(sp)
    800010f8:	06013603          	ld	a2,96(sp)
    800010fc:	06813683          	ld	a3,104(sp)
    80001100:	07013703          	ld	a4,112(sp)
    80001104:	07813783          	ld	a5,120(sp)
    80001108:	08013803          	ld	a6,128(sp)
    8000110c:	08813883          	ld	a7,136(sp)
    80001110:	09013903          	ld	s2,144(sp)
    80001114:	09813983          	ld	s3,152(sp)
    80001118:	0a013a03          	ld	s4,160(sp)
    8000111c:	0a813a83          	ld	s5,168(sp)
    80001120:	0b013b03          	ld	s6,176(sp)
    80001124:	0b813b83          	ld	s7,184(sp)
    80001128:	0c013c03          	ld	s8,192(sp)
    8000112c:	0c813c83          	ld	s9,200(sp)
    80001130:	0d013d03          	ld	s10,208(sp)
    80001134:	0d813d83          	ld	s11,216(sp)
    80001138:	0e013e03          	ld	t3,224(sp)
    8000113c:	0e813e83          	ld	t4,232(sp)
    80001140:	0f013f03          	ld	t5,240(sp)
    80001144:	0f813f83          	ld	t6,248(sp)
    addi sp, sp, 256
    80001148:	10010113          	addi	sp,sp,256

    sret
    8000114c:	10200073          	sret

0000000080001150 <_ZN6BufferC1Ei>:
#include "buffer.hpp"

Buffer::Buffer(int _cap) : cap(_cap + 1), head(0), tail(0) {
    80001150:	fe010113          	addi	sp,sp,-32
    80001154:	00113c23          	sd	ra,24(sp)
    80001158:	00813823          	sd	s0,16(sp)
    8000115c:	00913423          	sd	s1,8(sp)
    80001160:	01213023          	sd	s2,0(sp)
    80001164:	02010413          	addi	s0,sp,32
    80001168:	00050493          	mv	s1,a0
    8000116c:	00058913          	mv	s2,a1
    80001170:	0015879b          	addiw	a5,a1,1
    80001174:	0007851b          	sext.w	a0,a5
    80001178:	00f4a023          	sw	a5,0(s1)
    8000117c:	0004a823          	sw	zero,16(s1)
    80001180:	0004aa23          	sw	zero,20(s1)
    buffer = (int *)mem_alloc(sizeof(int) * cap);
    80001184:	00251513          	slli	a0,a0,0x2
    80001188:	00004097          	auipc	ra,0x4
    8000118c:	7c4080e7          	jalr	1988(ra) # 8000594c <_Z9mem_allocm>
    80001190:	00a4b423          	sd	a0,8(s1)
    sem_open(&itemAvailable, 0);
    80001194:	00000593          	li	a1,0
    80001198:	02048513          	addi	a0,s1,32
    8000119c:	00005097          	auipc	ra,0x5
    800011a0:	94c080e7          	jalr	-1716(ra) # 80005ae8 <_Z8sem_openPP4_semj>
    sem_open(&spaceAvailable, _cap);
    800011a4:	00090593          	mv	a1,s2
    800011a8:	01848513          	addi	a0,s1,24
    800011ac:	00005097          	auipc	ra,0x5
    800011b0:	93c080e7          	jalr	-1732(ra) # 80005ae8 <_Z8sem_openPP4_semj>
    sem_open(&mutexHead, 1);
    800011b4:	00100593          	li	a1,1
    800011b8:	02848513          	addi	a0,s1,40
    800011bc:	00005097          	auipc	ra,0x5
    800011c0:	92c080e7          	jalr	-1748(ra) # 80005ae8 <_Z8sem_openPP4_semj>
    sem_open(&mutexTail, 1);
    800011c4:	00100593          	li	a1,1
    800011c8:	03048513          	addi	a0,s1,48
    800011cc:	00005097          	auipc	ra,0x5
    800011d0:	91c080e7          	jalr	-1764(ra) # 80005ae8 <_Z8sem_openPP4_semj>
}
    800011d4:	01813083          	ld	ra,24(sp)
    800011d8:	01013403          	ld	s0,16(sp)
    800011dc:	00813483          	ld	s1,8(sp)
    800011e0:	00013903          	ld	s2,0(sp)
    800011e4:	02010113          	addi	sp,sp,32
    800011e8:	00008067          	ret

00000000800011ec <_ZN6Buffer3putEi>:
    sem_close(spaceAvailable);
    sem_close(mutexTail);
    sem_close(mutexHead);
}

void Buffer::put(int val) {
    800011ec:	fe010113          	addi	sp,sp,-32
    800011f0:	00113c23          	sd	ra,24(sp)
    800011f4:	00813823          	sd	s0,16(sp)
    800011f8:	00913423          	sd	s1,8(sp)
    800011fc:	01213023          	sd	s2,0(sp)
    80001200:	02010413          	addi	s0,sp,32
    80001204:	00050493          	mv	s1,a0
    80001208:	00058913          	mv	s2,a1
    sem_wait(spaceAvailable);
    8000120c:	01853503          	ld	a0,24(a0)
    80001210:	00005097          	auipc	ra,0x5
    80001214:	93c080e7          	jalr	-1732(ra) # 80005b4c <_Z8sem_waitP4_sem>

    sem_wait(mutexTail);
    80001218:	0304b503          	ld	a0,48(s1)
    8000121c:	00005097          	auipc	ra,0x5
    80001220:	930080e7          	jalr	-1744(ra) # 80005b4c <_Z8sem_waitP4_sem>
    buffer[tail] = val;
    80001224:	0084b783          	ld	a5,8(s1)
    80001228:	0144a703          	lw	a4,20(s1)
    8000122c:	00271713          	slli	a4,a4,0x2
    80001230:	00e787b3          	add	a5,a5,a4
    80001234:	0127a023          	sw	s2,0(a5)
    tail = (tail + 1) % cap;
    80001238:	0144a783          	lw	a5,20(s1)
    8000123c:	0017879b          	addiw	a5,a5,1
    80001240:	0004a703          	lw	a4,0(s1)
    80001244:	02e7e7bb          	remw	a5,a5,a4
    80001248:	00f4aa23          	sw	a5,20(s1)
    sem_signal(mutexTail);
    8000124c:	0304b503          	ld	a0,48(s1)
    80001250:	00005097          	auipc	ra,0x5
    80001254:	92c080e7          	jalr	-1748(ra) # 80005b7c <_Z10sem_signalP4_sem>

    sem_signal(itemAvailable);
    80001258:	0204b503          	ld	a0,32(s1)
    8000125c:	00005097          	auipc	ra,0x5
    80001260:	920080e7          	jalr	-1760(ra) # 80005b7c <_Z10sem_signalP4_sem>

}
    80001264:	01813083          	ld	ra,24(sp)
    80001268:	01013403          	ld	s0,16(sp)
    8000126c:	00813483          	ld	s1,8(sp)
    80001270:	00013903          	ld	s2,0(sp)
    80001274:	02010113          	addi	sp,sp,32
    80001278:	00008067          	ret

000000008000127c <_ZN6Buffer3getEv>:

int Buffer::get() {
    8000127c:	fe010113          	addi	sp,sp,-32
    80001280:	00113c23          	sd	ra,24(sp)
    80001284:	00813823          	sd	s0,16(sp)
    80001288:	00913423          	sd	s1,8(sp)
    8000128c:	01213023          	sd	s2,0(sp)
    80001290:	02010413          	addi	s0,sp,32
    80001294:	00050493          	mv	s1,a0
    sem_wait(itemAvailable);
    80001298:	02053503          	ld	a0,32(a0)
    8000129c:	00005097          	auipc	ra,0x5
    800012a0:	8b0080e7          	jalr	-1872(ra) # 80005b4c <_Z8sem_waitP4_sem>

    sem_wait(mutexHead);
    800012a4:	0284b503          	ld	a0,40(s1)
    800012a8:	00005097          	auipc	ra,0x5
    800012ac:	8a4080e7          	jalr	-1884(ra) # 80005b4c <_Z8sem_waitP4_sem>

    int ret = buffer[head];
    800012b0:	0084b703          	ld	a4,8(s1)
    800012b4:	0104a783          	lw	a5,16(s1)
    800012b8:	00279693          	slli	a3,a5,0x2
    800012bc:	00d70733          	add	a4,a4,a3
    800012c0:	00072903          	lw	s2,0(a4)
    head = (head + 1) % cap;
    800012c4:	0017879b          	addiw	a5,a5,1
    800012c8:	0004a703          	lw	a4,0(s1)
    800012cc:	02e7e7bb          	remw	a5,a5,a4
    800012d0:	00f4a823          	sw	a5,16(s1)
    sem_signal(mutexHead);
    800012d4:	0284b503          	ld	a0,40(s1)
    800012d8:	00005097          	auipc	ra,0x5
    800012dc:	8a4080e7          	jalr	-1884(ra) # 80005b7c <_Z10sem_signalP4_sem>

    sem_signal(spaceAvailable);
    800012e0:	0184b503          	ld	a0,24(s1)
    800012e4:	00005097          	auipc	ra,0x5
    800012e8:	898080e7          	jalr	-1896(ra) # 80005b7c <_Z10sem_signalP4_sem>

    return ret;
}
    800012ec:	00090513          	mv	a0,s2
    800012f0:	01813083          	ld	ra,24(sp)
    800012f4:	01013403          	ld	s0,16(sp)
    800012f8:	00813483          	ld	s1,8(sp)
    800012fc:	00013903          	ld	s2,0(sp)
    80001300:	02010113          	addi	sp,sp,32
    80001304:	00008067          	ret

0000000080001308 <_ZN6Buffer6getCntEv>:

int Buffer::getCnt() {
    80001308:	fe010113          	addi	sp,sp,-32
    8000130c:	00113c23          	sd	ra,24(sp)
    80001310:	00813823          	sd	s0,16(sp)
    80001314:	00913423          	sd	s1,8(sp)
    80001318:	01213023          	sd	s2,0(sp)
    8000131c:	02010413          	addi	s0,sp,32
    80001320:	00050493          	mv	s1,a0
    int ret;

    sem_wait(mutexHead);
    80001324:	02853503          	ld	a0,40(a0)
    80001328:	00005097          	auipc	ra,0x5
    8000132c:	824080e7          	jalr	-2012(ra) # 80005b4c <_Z8sem_waitP4_sem>
    sem_wait(mutexTail);
    80001330:	0304b503          	ld	a0,48(s1)
    80001334:	00005097          	auipc	ra,0x5
    80001338:	818080e7          	jalr	-2024(ra) # 80005b4c <_Z8sem_waitP4_sem>

    if (tail >= head) {
    8000133c:	0144a783          	lw	a5,20(s1)
    80001340:	0104a903          	lw	s2,16(s1)
    80001344:	0327ce63          	blt	a5,s2,80001380 <_ZN6Buffer6getCntEv+0x78>
        ret = tail - head;
    80001348:	4127893b          	subw	s2,a5,s2
    } else {
        ret = cap - head + tail;
    }

    sem_signal(mutexTail);
    8000134c:	0304b503          	ld	a0,48(s1)
    80001350:	00005097          	auipc	ra,0x5
    80001354:	82c080e7          	jalr	-2004(ra) # 80005b7c <_Z10sem_signalP4_sem>
    sem_signal(mutexHead);
    80001358:	0284b503          	ld	a0,40(s1)
    8000135c:	00005097          	auipc	ra,0x5
    80001360:	820080e7          	jalr	-2016(ra) # 80005b7c <_Z10sem_signalP4_sem>

    return ret;
}
    80001364:	00090513          	mv	a0,s2
    80001368:	01813083          	ld	ra,24(sp)
    8000136c:	01013403          	ld	s0,16(sp)
    80001370:	00813483          	ld	s1,8(sp)
    80001374:	00013903          	ld	s2,0(sp)
    80001378:	02010113          	addi	sp,sp,32
    8000137c:	00008067          	ret
        ret = cap - head + tail;
    80001380:	0004a703          	lw	a4,0(s1)
    80001384:	4127093b          	subw	s2,a4,s2
    80001388:	00f9093b          	addw	s2,s2,a5
    8000138c:	fc1ff06f          	j	8000134c <_ZN6Buffer6getCntEv+0x44>

0000000080001390 <_ZN6BufferD1Ev>:
Buffer::~Buffer() {
    80001390:	fe010113          	addi	sp,sp,-32
    80001394:	00113c23          	sd	ra,24(sp)
    80001398:	00813823          	sd	s0,16(sp)
    8000139c:	00913423          	sd	s1,8(sp)
    800013a0:	02010413          	addi	s0,sp,32
    800013a4:	00050493          	mv	s1,a0
    putc('\n');
    800013a8:	00a00513          	li	a0,10
    800013ac:	00005097          	auipc	ra,0x5
    800013b0:	848080e7          	jalr	-1976(ra) # 80005bf4 <_Z4putcc>
    printString("Buffer deleted!\n");
    800013b4:	00008517          	auipc	a0,0x8
    800013b8:	c6c50513          	addi	a0,a0,-916 # 80009020 <CONSOLE_STATUS+0x10>
    800013bc:	00002097          	auipc	ra,0x2
    800013c0:	e40080e7          	jalr	-448(ra) # 800031fc <_Z11printStringPKc>
    800013c4:	0340006f          	j	800013f8 <_ZN6BufferD1Ev+0x68>
        char ch = buffer[head];
    800013c8:	0084b783          	ld	a5,8(s1)
    800013cc:	0104a703          	lw	a4,16(s1)
    800013d0:	00271713          	slli	a4,a4,0x2
    800013d4:	00e787b3          	add	a5,a5,a4
        putc(ch);
    800013d8:	0007c503          	lbu	a0,0(a5)
    800013dc:	00005097          	auipc	ra,0x5
    800013e0:	818080e7          	jalr	-2024(ra) # 80005bf4 <_Z4putcc>
        head = (head + 1) % cap;
    800013e4:	0104a783          	lw	a5,16(s1)
    800013e8:	0017879b          	addiw	a5,a5,1
    800013ec:	0004a703          	lw	a4,0(s1)
    800013f0:	02e7e7bb          	remw	a5,a5,a4
    800013f4:	00f4a823          	sw	a5,16(s1)
    while (getCnt() > 0) {
    800013f8:	00048513          	mv	a0,s1
    800013fc:	00000097          	auipc	ra,0x0
    80001400:	f0c080e7          	jalr	-244(ra) # 80001308 <_ZN6Buffer6getCntEv>
    80001404:	fca042e3          	bgtz	a0,800013c8 <_ZN6BufferD1Ev+0x38>
    putc('!');
    80001408:	02100513          	li	a0,33
    8000140c:	00004097          	auipc	ra,0x4
    80001410:	7e8080e7          	jalr	2024(ra) # 80005bf4 <_Z4putcc>
    putc('\n');
    80001414:	00a00513          	li	a0,10
    80001418:	00004097          	auipc	ra,0x4
    8000141c:	7dc080e7          	jalr	2012(ra) # 80005bf4 <_Z4putcc>
    mem_free(buffer);
    80001420:	0084b503          	ld	a0,8(s1)
    80001424:	00004097          	auipc	ra,0x4
    80001428:	568080e7          	jalr	1384(ra) # 8000598c <_Z8mem_freePv>
    sem_close(itemAvailable);
    8000142c:	0204b503          	ld	a0,32(s1)
    80001430:	00004097          	auipc	ra,0x4
    80001434:	6ec080e7          	jalr	1772(ra) # 80005b1c <_Z9sem_closeP4_sem>
    sem_close(spaceAvailable);
    80001438:	0184b503          	ld	a0,24(s1)
    8000143c:	00004097          	auipc	ra,0x4
    80001440:	6e0080e7          	jalr	1760(ra) # 80005b1c <_Z9sem_closeP4_sem>
    sem_close(mutexTail);
    80001444:	0304b503          	ld	a0,48(s1)
    80001448:	00004097          	auipc	ra,0x4
    8000144c:	6d4080e7          	jalr	1748(ra) # 80005b1c <_Z9sem_closeP4_sem>
    sem_close(mutexHead);
    80001450:	0284b503          	ld	a0,40(s1)
    80001454:	00004097          	auipc	ra,0x4
    80001458:	6c8080e7          	jalr	1736(ra) # 80005b1c <_Z9sem_closeP4_sem>
}
    8000145c:	01813083          	ld	ra,24(sp)
    80001460:	01013403          	ld	s0,16(sp)
    80001464:	00813483          	ld	s1,8(sp)
    80001468:	02010113          	addi	sp,sp,32
    8000146c:	00008067          	ret

0000000080001470 <_ZN9BufferCPPC1Ei>:
#include "buffer_CPP_API.hpp"

BufferCPP::BufferCPP(int _cap) : cap(_cap + 1), head(0), tail(0) {
    80001470:	fd010113          	addi	sp,sp,-48
    80001474:	02113423          	sd	ra,40(sp)
    80001478:	02813023          	sd	s0,32(sp)
    8000147c:	00913c23          	sd	s1,24(sp)
    80001480:	01213823          	sd	s2,16(sp)
    80001484:	01313423          	sd	s3,8(sp)
    80001488:	03010413          	addi	s0,sp,48
    8000148c:	00050493          	mv	s1,a0
    80001490:	00058913          	mv	s2,a1
    80001494:	0015879b          	addiw	a5,a1,1
    80001498:	0007851b          	sext.w	a0,a5
    8000149c:	00f4a023          	sw	a5,0(s1)
    800014a0:	0004a823          	sw	zero,16(s1)
    800014a4:	0004aa23          	sw	zero,20(s1)
    buffer = (int *)mem_alloc(sizeof(int) * cap);
    800014a8:	00251513          	slli	a0,a0,0x2
    800014ac:	00004097          	auipc	ra,0x4
    800014b0:	4a0080e7          	jalr	1184(ra) # 8000594c <_Z9mem_allocm>
    800014b4:	00a4b423          	sd	a0,8(s1)
    itemAvailable = new Semaphore(0);
    800014b8:	01000513          	li	a0,16
    800014bc:	00005097          	auipc	ra,0x5
    800014c0:	810080e7          	jalr	-2032(ra) # 80005ccc <_Znwm>
    800014c4:	00050993          	mv	s3,a0
    800014c8:	00000593          	li	a1,0
    800014cc:	00005097          	auipc	ra,0x5
    800014d0:	a2c080e7          	jalr	-1492(ra) # 80005ef8 <_ZN9SemaphoreC1Ei>
    800014d4:	0334b023          	sd	s3,32(s1)
    spaceAvailable = new Semaphore(_cap);
    800014d8:	01000513          	li	a0,16
    800014dc:	00004097          	auipc	ra,0x4
    800014e0:	7f0080e7          	jalr	2032(ra) # 80005ccc <_Znwm>
    800014e4:	00050993          	mv	s3,a0
    800014e8:	00090593          	mv	a1,s2
    800014ec:	00005097          	auipc	ra,0x5
    800014f0:	a0c080e7          	jalr	-1524(ra) # 80005ef8 <_ZN9SemaphoreC1Ei>
    800014f4:	0134bc23          	sd	s3,24(s1)
    mutexHead = new Semaphore(1);
    800014f8:	01000513          	li	a0,16
    800014fc:	00004097          	auipc	ra,0x4
    80001500:	7d0080e7          	jalr	2000(ra) # 80005ccc <_Znwm>
    80001504:	00050913          	mv	s2,a0
    80001508:	00100593          	li	a1,1
    8000150c:	00005097          	auipc	ra,0x5
    80001510:	9ec080e7          	jalr	-1556(ra) # 80005ef8 <_ZN9SemaphoreC1Ei>
    80001514:	0324b423          	sd	s2,40(s1)
    mutexTail = new Semaphore(1);
    80001518:	01000513          	li	a0,16
    8000151c:	00004097          	auipc	ra,0x4
    80001520:	7b0080e7          	jalr	1968(ra) # 80005ccc <_Znwm>
    80001524:	00050913          	mv	s2,a0
    80001528:	00100593          	li	a1,1
    8000152c:	00005097          	auipc	ra,0x5
    80001530:	9cc080e7          	jalr	-1588(ra) # 80005ef8 <_ZN9SemaphoreC1Ei>
    80001534:	0324b823          	sd	s2,48(s1)
}
    80001538:	02813083          	ld	ra,40(sp)
    8000153c:	02013403          	ld	s0,32(sp)
    80001540:	01813483          	ld	s1,24(sp)
    80001544:	01013903          	ld	s2,16(sp)
    80001548:	00813983          	ld	s3,8(sp)
    8000154c:	03010113          	addi	sp,sp,48
    80001550:	00008067          	ret
    itemAvailable = new Semaphore(0);
    80001554:	00050493          	mv	s1,a0
    80001558:	00098513          	mv	a0,s3
    8000155c:	00004097          	auipc	ra,0x4
    80001560:	7c0080e7          	jalr	1984(ra) # 80005d1c <_ZdlPv>
    80001564:	00048513          	mv	a0,s1
    80001568:	0000b097          	auipc	ra,0xb
    8000156c:	580080e7          	jalr	1408(ra) # 8000cae8 <_Unwind_Resume>
    spaceAvailable = new Semaphore(_cap);
    80001570:	00050493          	mv	s1,a0
    80001574:	00098513          	mv	a0,s3
    80001578:	00004097          	auipc	ra,0x4
    8000157c:	7a4080e7          	jalr	1956(ra) # 80005d1c <_ZdlPv>
    80001580:	00048513          	mv	a0,s1
    80001584:	0000b097          	auipc	ra,0xb
    80001588:	564080e7          	jalr	1380(ra) # 8000cae8 <_Unwind_Resume>
    mutexHead = new Semaphore(1);
    8000158c:	00050493          	mv	s1,a0
    80001590:	00090513          	mv	a0,s2
    80001594:	00004097          	auipc	ra,0x4
    80001598:	788080e7          	jalr	1928(ra) # 80005d1c <_ZdlPv>
    8000159c:	00048513          	mv	a0,s1
    800015a0:	0000b097          	auipc	ra,0xb
    800015a4:	548080e7          	jalr	1352(ra) # 8000cae8 <_Unwind_Resume>
    mutexTail = new Semaphore(1);
    800015a8:	00050493          	mv	s1,a0
    800015ac:	00090513          	mv	a0,s2
    800015b0:	00004097          	auipc	ra,0x4
    800015b4:	76c080e7          	jalr	1900(ra) # 80005d1c <_ZdlPv>
    800015b8:	00048513          	mv	a0,s1
    800015bc:	0000b097          	auipc	ra,0xb
    800015c0:	52c080e7          	jalr	1324(ra) # 8000cae8 <_Unwind_Resume>

00000000800015c4 <_ZN9BufferCPP3putEi>:
    delete mutexTail;
    delete mutexHead;

}

void BufferCPP::put(int val) {
    800015c4:	fe010113          	addi	sp,sp,-32
    800015c8:	00113c23          	sd	ra,24(sp)
    800015cc:	00813823          	sd	s0,16(sp)
    800015d0:	00913423          	sd	s1,8(sp)
    800015d4:	01213023          	sd	s2,0(sp)
    800015d8:	02010413          	addi	s0,sp,32
    800015dc:	00050493          	mv	s1,a0
    800015e0:	00058913          	mv	s2,a1
    spaceAvailable->wait();
    800015e4:	01853503          	ld	a0,24(a0)
    800015e8:	00005097          	auipc	ra,0x5
    800015ec:	948080e7          	jalr	-1720(ra) # 80005f30 <_ZN9Semaphore4waitEv>

    mutexTail->wait();
    800015f0:	0304b503          	ld	a0,48(s1)
    800015f4:	00005097          	auipc	ra,0x5
    800015f8:	93c080e7          	jalr	-1732(ra) # 80005f30 <_ZN9Semaphore4waitEv>
    buffer[tail] = val;
    800015fc:	0084b783          	ld	a5,8(s1)
    80001600:	0144a703          	lw	a4,20(s1)
    80001604:	00271713          	slli	a4,a4,0x2
    80001608:	00e787b3          	add	a5,a5,a4
    8000160c:	0127a023          	sw	s2,0(a5)
    tail = (tail + 1) % cap;
    80001610:	0144a783          	lw	a5,20(s1)
    80001614:	0017879b          	addiw	a5,a5,1
    80001618:	0004a703          	lw	a4,0(s1)
    8000161c:	02e7e7bb          	remw	a5,a5,a4
    80001620:	00f4aa23          	sw	a5,20(s1)
    mutexTail->signal();
    80001624:	0304b503          	ld	a0,48(s1)
    80001628:	00005097          	auipc	ra,0x5
    8000162c:	934080e7          	jalr	-1740(ra) # 80005f5c <_ZN9Semaphore6signalEv>

    itemAvailable->signal();
    80001630:	0204b503          	ld	a0,32(s1)
    80001634:	00005097          	auipc	ra,0x5
    80001638:	928080e7          	jalr	-1752(ra) # 80005f5c <_ZN9Semaphore6signalEv>

}
    8000163c:	01813083          	ld	ra,24(sp)
    80001640:	01013403          	ld	s0,16(sp)
    80001644:	00813483          	ld	s1,8(sp)
    80001648:	00013903          	ld	s2,0(sp)
    8000164c:	02010113          	addi	sp,sp,32
    80001650:	00008067          	ret

0000000080001654 <_ZN9BufferCPP3getEv>:

int BufferCPP::get() {
    80001654:	fe010113          	addi	sp,sp,-32
    80001658:	00113c23          	sd	ra,24(sp)
    8000165c:	00813823          	sd	s0,16(sp)
    80001660:	00913423          	sd	s1,8(sp)
    80001664:	01213023          	sd	s2,0(sp)
    80001668:	02010413          	addi	s0,sp,32
    8000166c:	00050493          	mv	s1,a0
    itemAvailable->wait();
    80001670:	02053503          	ld	a0,32(a0)
    80001674:	00005097          	auipc	ra,0x5
    80001678:	8bc080e7          	jalr	-1860(ra) # 80005f30 <_ZN9Semaphore4waitEv>

    mutexHead->wait();
    8000167c:	0284b503          	ld	a0,40(s1)
    80001680:	00005097          	auipc	ra,0x5
    80001684:	8b0080e7          	jalr	-1872(ra) # 80005f30 <_ZN9Semaphore4waitEv>

    int ret = buffer[head];
    80001688:	0084b703          	ld	a4,8(s1)
    8000168c:	0104a783          	lw	a5,16(s1)
    80001690:	00279693          	slli	a3,a5,0x2
    80001694:	00d70733          	add	a4,a4,a3
    80001698:	00072903          	lw	s2,0(a4)
    head = (head + 1) % cap;
    8000169c:	0017879b          	addiw	a5,a5,1
    800016a0:	0004a703          	lw	a4,0(s1)
    800016a4:	02e7e7bb          	remw	a5,a5,a4
    800016a8:	00f4a823          	sw	a5,16(s1)
    mutexHead->signal();
    800016ac:	0284b503          	ld	a0,40(s1)
    800016b0:	00005097          	auipc	ra,0x5
    800016b4:	8ac080e7          	jalr	-1876(ra) # 80005f5c <_ZN9Semaphore6signalEv>

    spaceAvailable->signal();
    800016b8:	0184b503          	ld	a0,24(s1)
    800016bc:	00005097          	auipc	ra,0x5
    800016c0:	8a0080e7          	jalr	-1888(ra) # 80005f5c <_ZN9Semaphore6signalEv>

    return ret;
}
    800016c4:	00090513          	mv	a0,s2
    800016c8:	01813083          	ld	ra,24(sp)
    800016cc:	01013403          	ld	s0,16(sp)
    800016d0:	00813483          	ld	s1,8(sp)
    800016d4:	00013903          	ld	s2,0(sp)
    800016d8:	02010113          	addi	sp,sp,32
    800016dc:	00008067          	ret

00000000800016e0 <_ZN9BufferCPP6getCntEv>:

int BufferCPP::getCnt() {
    800016e0:	fe010113          	addi	sp,sp,-32
    800016e4:	00113c23          	sd	ra,24(sp)
    800016e8:	00813823          	sd	s0,16(sp)
    800016ec:	00913423          	sd	s1,8(sp)
    800016f0:	01213023          	sd	s2,0(sp)
    800016f4:	02010413          	addi	s0,sp,32
    800016f8:	00050493          	mv	s1,a0
    int ret;

    mutexHead->wait();
    800016fc:	02853503          	ld	a0,40(a0)
    80001700:	00005097          	auipc	ra,0x5
    80001704:	830080e7          	jalr	-2000(ra) # 80005f30 <_ZN9Semaphore4waitEv>
    mutexTail->wait();
    80001708:	0304b503          	ld	a0,48(s1)
    8000170c:	00005097          	auipc	ra,0x5
    80001710:	824080e7          	jalr	-2012(ra) # 80005f30 <_ZN9Semaphore4waitEv>

    if (tail >= head) {
    80001714:	0144a783          	lw	a5,20(s1)
    80001718:	0104a903          	lw	s2,16(s1)
    8000171c:	0327ce63          	blt	a5,s2,80001758 <_ZN9BufferCPP6getCntEv+0x78>
        ret = tail - head;
    80001720:	4127893b          	subw	s2,a5,s2
    } else {
        ret = cap - head + tail;
    }

    mutexTail->signal();
    80001724:	0304b503          	ld	a0,48(s1)
    80001728:	00005097          	auipc	ra,0x5
    8000172c:	834080e7          	jalr	-1996(ra) # 80005f5c <_ZN9Semaphore6signalEv>
    mutexHead->signal();
    80001730:	0284b503          	ld	a0,40(s1)
    80001734:	00005097          	auipc	ra,0x5
    80001738:	828080e7          	jalr	-2008(ra) # 80005f5c <_ZN9Semaphore6signalEv>

    return ret;
}
    8000173c:	00090513          	mv	a0,s2
    80001740:	01813083          	ld	ra,24(sp)
    80001744:	01013403          	ld	s0,16(sp)
    80001748:	00813483          	ld	s1,8(sp)
    8000174c:	00013903          	ld	s2,0(sp)
    80001750:	02010113          	addi	sp,sp,32
    80001754:	00008067          	ret
        ret = cap - head + tail;
    80001758:	0004a703          	lw	a4,0(s1)
    8000175c:	4127093b          	subw	s2,a4,s2
    80001760:	00f9093b          	addw	s2,s2,a5
    80001764:	fc1ff06f          	j	80001724 <_ZN9BufferCPP6getCntEv+0x44>

0000000080001768 <_ZN9BufferCPPD1Ev>:
BufferCPP::~BufferCPP() {
    80001768:	fe010113          	addi	sp,sp,-32
    8000176c:	00113c23          	sd	ra,24(sp)
    80001770:	00813823          	sd	s0,16(sp)
    80001774:	00913423          	sd	s1,8(sp)
    80001778:	02010413          	addi	s0,sp,32
    8000177c:	00050493          	mv	s1,a0
    Console::putc('\n');
    80001780:	00a00513          	li	a0,10
    80001784:	00005097          	auipc	ra,0x5
    80001788:	82c080e7          	jalr	-2004(ra) # 80005fb0 <_ZN7Console4putcEc>
    printString("Buffer deleted!\n");
    8000178c:	00008517          	auipc	a0,0x8
    80001790:	89450513          	addi	a0,a0,-1900 # 80009020 <CONSOLE_STATUS+0x10>
    80001794:	00002097          	auipc	ra,0x2
    80001798:	a68080e7          	jalr	-1432(ra) # 800031fc <_Z11printStringPKc>
    8000179c:	0340006f          	j	800017d0 <_ZN9BufferCPPD1Ev+0x68>
        char ch = buffer[head];
    800017a0:	0084b783          	ld	a5,8(s1)
    800017a4:	0104a703          	lw	a4,16(s1)
    800017a8:	00271713          	slli	a4,a4,0x2
    800017ac:	00e787b3          	add	a5,a5,a4
        Console::putc(ch);
    800017b0:	0007c503          	lbu	a0,0(a5)
    800017b4:	00004097          	auipc	ra,0x4
    800017b8:	7fc080e7          	jalr	2044(ra) # 80005fb0 <_ZN7Console4putcEc>
        head = (head + 1) % cap;
    800017bc:	0104a783          	lw	a5,16(s1)
    800017c0:	0017879b          	addiw	a5,a5,1
    800017c4:	0004a703          	lw	a4,0(s1)
    800017c8:	02e7e7bb          	remw	a5,a5,a4
    800017cc:	00f4a823          	sw	a5,16(s1)
    while (getCnt()) {
    800017d0:	00048513          	mv	a0,s1
    800017d4:	00000097          	auipc	ra,0x0
    800017d8:	f0c080e7          	jalr	-244(ra) # 800016e0 <_ZN9BufferCPP6getCntEv>
    800017dc:	fc0512e3          	bnez	a0,800017a0 <_ZN9BufferCPPD1Ev+0x38>
    Console::putc('!');
    800017e0:	02100513          	li	a0,33
    800017e4:	00004097          	auipc	ra,0x4
    800017e8:	7cc080e7          	jalr	1996(ra) # 80005fb0 <_ZN7Console4putcEc>
    Console::putc('\n');
    800017ec:	00a00513          	li	a0,10
    800017f0:	00004097          	auipc	ra,0x4
    800017f4:	7c0080e7          	jalr	1984(ra) # 80005fb0 <_ZN7Console4putcEc>
    mem_free(buffer);
    800017f8:	0084b503          	ld	a0,8(s1)
    800017fc:	00004097          	auipc	ra,0x4
    80001800:	190080e7          	jalr	400(ra) # 8000598c <_Z8mem_freePv>
    delete itemAvailable;
    80001804:	0204b503          	ld	a0,32(s1)
    80001808:	00050863          	beqz	a0,80001818 <_ZN9BufferCPPD1Ev+0xb0>
    8000180c:	00053783          	ld	a5,0(a0)
    80001810:	0087b783          	ld	a5,8(a5)
    80001814:	000780e7          	jalr	a5
    delete spaceAvailable;
    80001818:	0184b503          	ld	a0,24(s1)
    8000181c:	00050863          	beqz	a0,8000182c <_ZN9BufferCPPD1Ev+0xc4>
    80001820:	00053783          	ld	a5,0(a0)
    80001824:	0087b783          	ld	a5,8(a5)
    80001828:	000780e7          	jalr	a5
    delete mutexTail;
    8000182c:	0304b503          	ld	a0,48(s1)
    80001830:	00050863          	beqz	a0,80001840 <_ZN9BufferCPPD1Ev+0xd8>
    80001834:	00053783          	ld	a5,0(a0)
    80001838:	0087b783          	ld	a5,8(a5)
    8000183c:	000780e7          	jalr	a5
    delete mutexHead;
    80001840:	0284b503          	ld	a0,40(s1)
    80001844:	00050863          	beqz	a0,80001854 <_ZN9BufferCPPD1Ev+0xec>
    80001848:	00053783          	ld	a5,0(a0)
    8000184c:	0087b783          	ld	a5,8(a5)
    80001850:	000780e7          	jalr	a5
}
    80001854:	01813083          	ld	ra,24(sp)
    80001858:	01013403          	ld	s0,16(sp)
    8000185c:	00813483          	ld	s1,8(sp)
    80001860:	02010113          	addi	sp,sp,32
    80001864:	00008067          	ret

0000000080001868 <_Z20testConsumerProducerv>:

        td->sem->signal();
    }
};

void testConsumerProducer() {
    80001868:	f8010113          	addi	sp,sp,-128
    8000186c:	06113c23          	sd	ra,120(sp)
    80001870:	06813823          	sd	s0,112(sp)
    80001874:	06913423          	sd	s1,104(sp)
    80001878:	07213023          	sd	s2,96(sp)
    8000187c:	05313c23          	sd	s3,88(sp)
    80001880:	05413823          	sd	s4,80(sp)
    80001884:	05513423          	sd	s5,72(sp)
    80001888:	05613023          	sd	s6,64(sp)
    8000188c:	03713c23          	sd	s7,56(sp)
    80001890:	03813823          	sd	s8,48(sp)
    80001894:	03913423          	sd	s9,40(sp)
    80001898:	08010413          	addi	s0,sp,128
    delete waitForAll;
    for (int i = 0; i < threadNum; i++) {
        delete producers[i];
    }
    delete consumer;
    delete buffer;
    8000189c:	00010c13          	mv	s8,sp
    printString("Unesite broj proizvodjaca?\n");
    800018a0:	00007517          	auipc	a0,0x7
    800018a4:	79850513          	addi	a0,a0,1944 # 80009038 <CONSOLE_STATUS+0x28>
    800018a8:	00002097          	auipc	ra,0x2
    800018ac:	954080e7          	jalr	-1708(ra) # 800031fc <_Z11printStringPKc>
    getString(input, 30);
    800018b0:	01e00593          	li	a1,30
    800018b4:	f8040513          	addi	a0,s0,-128
    800018b8:	00002097          	auipc	ra,0x2
    800018bc:	9cc080e7          	jalr	-1588(ra) # 80003284 <_Z9getStringPci>
    threadNum = stringToInt(input);
    800018c0:	f8040513          	addi	a0,s0,-128
    800018c4:	00002097          	auipc	ra,0x2
    800018c8:	a98080e7          	jalr	-1384(ra) # 8000335c <_Z11stringToIntPKc>
    800018cc:	00050993          	mv	s3,a0
    printString("Unesite velicinu bafera?\n");
    800018d0:	00007517          	auipc	a0,0x7
    800018d4:	78850513          	addi	a0,a0,1928 # 80009058 <CONSOLE_STATUS+0x48>
    800018d8:	00002097          	auipc	ra,0x2
    800018dc:	924080e7          	jalr	-1756(ra) # 800031fc <_Z11printStringPKc>
    getString(input, 30);
    800018e0:	01e00593          	li	a1,30
    800018e4:	f8040513          	addi	a0,s0,-128
    800018e8:	00002097          	auipc	ra,0x2
    800018ec:	99c080e7          	jalr	-1636(ra) # 80003284 <_Z9getStringPci>
    n = stringToInt(input);
    800018f0:	f8040513          	addi	a0,s0,-128
    800018f4:	00002097          	auipc	ra,0x2
    800018f8:	a68080e7          	jalr	-1432(ra) # 8000335c <_Z11stringToIntPKc>
    800018fc:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca ");
    80001900:	00007517          	auipc	a0,0x7
    80001904:	77850513          	addi	a0,a0,1912 # 80009078 <CONSOLE_STATUS+0x68>
    80001908:	00002097          	auipc	ra,0x2
    8000190c:	8f4080e7          	jalr	-1804(ra) # 800031fc <_Z11printStringPKc>
    printInt(threadNum);
    80001910:	00000613          	li	a2,0
    80001914:	00a00593          	li	a1,10
    80001918:	00098513          	mv	a0,s3
    8000191c:	00002097          	auipc	ra,0x2
    80001920:	a90080e7          	jalr	-1392(ra) # 800033ac <_Z8printIntiii>
    printString(" i velicina bafera ");
    80001924:	00007517          	auipc	a0,0x7
    80001928:	76c50513          	addi	a0,a0,1900 # 80009090 <CONSOLE_STATUS+0x80>
    8000192c:	00002097          	auipc	ra,0x2
    80001930:	8d0080e7          	jalr	-1840(ra) # 800031fc <_Z11printStringPKc>
    printInt(n);
    80001934:	00000613          	li	a2,0
    80001938:	00a00593          	li	a1,10
    8000193c:	00048513          	mv	a0,s1
    80001940:	00002097          	auipc	ra,0x2
    80001944:	a6c080e7          	jalr	-1428(ra) # 800033ac <_Z8printIntiii>
    printString(".\n");
    80001948:	00007517          	auipc	a0,0x7
    8000194c:	76050513          	addi	a0,a0,1888 # 800090a8 <CONSOLE_STATUS+0x98>
    80001950:	00002097          	auipc	ra,0x2
    80001954:	8ac080e7          	jalr	-1876(ra) # 800031fc <_Z11printStringPKc>
    if (threadNum > n) {
    80001958:	0334c463          	blt	s1,s3,80001980 <_Z20testConsumerProducerv+0x118>
    } else if (threadNum < 1) {
    8000195c:	03305c63          	blez	s3,80001994 <_Z20testConsumerProducerv+0x12c>
    BufferCPP *buffer = new BufferCPP(n);
    80001960:	03800513          	li	a0,56
    80001964:	00004097          	auipc	ra,0x4
    80001968:	368080e7          	jalr	872(ra) # 80005ccc <_Znwm>
    8000196c:	00050a93          	mv	s5,a0
    80001970:	00048593          	mv	a1,s1
    80001974:	00000097          	auipc	ra,0x0
    80001978:	afc080e7          	jalr	-1284(ra) # 80001470 <_ZN9BufferCPPC1Ei>
    8000197c:	0300006f          	j	800019ac <_Z20testConsumerProducerv+0x144>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80001980:	00007517          	auipc	a0,0x7
    80001984:	73050513          	addi	a0,a0,1840 # 800090b0 <CONSOLE_STATUS+0xa0>
    80001988:	00002097          	auipc	ra,0x2
    8000198c:	874080e7          	jalr	-1932(ra) # 800031fc <_Z11printStringPKc>
        return;
    80001990:	0140006f          	j	800019a4 <_Z20testConsumerProducerv+0x13c>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80001994:	00007517          	auipc	a0,0x7
    80001998:	75c50513          	addi	a0,a0,1884 # 800090f0 <CONSOLE_STATUS+0xe0>
    8000199c:	00002097          	auipc	ra,0x2
    800019a0:	860080e7          	jalr	-1952(ra) # 800031fc <_Z11printStringPKc>
        return;
    800019a4:	000c0113          	mv	sp,s8
    800019a8:	2140006f          	j	80001bbc <_Z20testConsumerProducerv+0x354>
    waitForAll = new Semaphore(0);
    800019ac:	01000513          	li	a0,16
    800019b0:	00004097          	auipc	ra,0x4
    800019b4:	31c080e7          	jalr	796(ra) # 80005ccc <_Znwm>
    800019b8:	00050913          	mv	s2,a0
    800019bc:	00000593          	li	a1,0
    800019c0:	00004097          	auipc	ra,0x4
    800019c4:	538080e7          	jalr	1336(ra) # 80005ef8 <_ZN9SemaphoreC1Ei>
    800019c8:	0000a797          	auipc	a5,0xa
    800019cc:	f927b023          	sd	s2,-128(a5) # 8000b948 <_ZL10waitForAll>
    Thread *producers[threadNum];
    800019d0:	00399793          	slli	a5,s3,0x3
    800019d4:	00f78793          	addi	a5,a5,15
    800019d8:	ff07f793          	andi	a5,a5,-16
    800019dc:	40f10133          	sub	sp,sp,a5
    800019e0:	00010a13          	mv	s4,sp
    thread_data threadData[threadNum + 1];
    800019e4:	0019871b          	addiw	a4,s3,1
    800019e8:	00171793          	slli	a5,a4,0x1
    800019ec:	00e787b3          	add	a5,a5,a4
    800019f0:	00379793          	slli	a5,a5,0x3
    800019f4:	00f78793          	addi	a5,a5,15
    800019f8:	ff07f793          	andi	a5,a5,-16
    800019fc:	40f10133          	sub	sp,sp,a5
    80001a00:	00010b13          	mv	s6,sp
    threadData[threadNum].id = threadNum;
    80001a04:	00199493          	slli	s1,s3,0x1
    80001a08:	013484b3          	add	s1,s1,s3
    80001a0c:	00349493          	slli	s1,s1,0x3
    80001a10:	009b04b3          	add	s1,s6,s1
    80001a14:	0134a023          	sw	s3,0(s1)
    threadData[threadNum].buffer = buffer;
    80001a18:	0154b423          	sd	s5,8(s1)
    threadData[threadNum].sem = waitForAll;
    80001a1c:	0124b823          	sd	s2,16(s1)
    Thread *consumer = new Consumer(&threadData[threadNum]);
    80001a20:	02800513          	li	a0,40
    80001a24:	00004097          	auipc	ra,0x4
    80001a28:	2a8080e7          	jalr	680(ra) # 80005ccc <_Znwm>
    80001a2c:	00050b93          	mv	s7,a0
    Consumer(thread_data *_td) : Thread(), td(_td) {}
    80001a30:	00004097          	auipc	ra,0x4
    80001a34:	3ec080e7          	jalr	1004(ra) # 80005e1c <_ZN6ThreadC1Ev>
    80001a38:	00007797          	auipc	a5,0x7
    80001a3c:	74878793          	addi	a5,a5,1864 # 80009180 <_ZTV8Consumer+0x10>
    80001a40:	00fbb023          	sd	a5,0(s7)
    80001a44:	029bb023          	sd	s1,32(s7)
    consumer->start();
    80001a48:	000b8513          	mv	a0,s7
    80001a4c:	00004097          	auipc	ra,0x4
    80001a50:	408080e7          	jalr	1032(ra) # 80005e54 <_ZN6Thread5startEv>
    threadData[0].id = 0;
    80001a54:	000b2023          	sw	zero,0(s6)
    threadData[0].buffer = buffer;
    80001a58:	015b3423          	sd	s5,8(s6)
    threadData[0].sem = waitForAll;
    80001a5c:	0000a797          	auipc	a5,0xa
    80001a60:	eec7b783          	ld	a5,-276(a5) # 8000b948 <_ZL10waitForAll>
    80001a64:	00fb3823          	sd	a5,16(s6)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80001a68:	02800513          	li	a0,40
    80001a6c:	00004097          	auipc	ra,0x4
    80001a70:	260080e7          	jalr	608(ra) # 80005ccc <_Znwm>
    80001a74:	00050493          	mv	s1,a0
    ProducerKeyborad(thread_data *_td) : Thread(), td(_td) {}
    80001a78:	00004097          	auipc	ra,0x4
    80001a7c:	3a4080e7          	jalr	932(ra) # 80005e1c <_ZN6ThreadC1Ev>
    80001a80:	00007797          	auipc	a5,0x7
    80001a84:	6b078793          	addi	a5,a5,1712 # 80009130 <_ZTV16ProducerKeyborad+0x10>
    80001a88:	00f4b023          	sd	a5,0(s1)
    80001a8c:	0364b023          	sd	s6,32(s1)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80001a90:	009a3023          	sd	s1,0(s4)
    producers[0]->start();
    80001a94:	00048513          	mv	a0,s1
    80001a98:	00004097          	auipc	ra,0x4
    80001a9c:	3bc080e7          	jalr	956(ra) # 80005e54 <_ZN6Thread5startEv>
    for (int i = 1; i < threadNum; i++) {
    80001aa0:	00100913          	li	s2,1
    80001aa4:	0300006f          	j	80001ad4 <_Z20testConsumerProducerv+0x26c>
    Producer(thread_data *_td) : Thread(), td(_td) {}
    80001aa8:	00007797          	auipc	a5,0x7
    80001aac:	6b078793          	addi	a5,a5,1712 # 80009158 <_ZTV8Producer+0x10>
    80001ab0:	00fcb023          	sd	a5,0(s9)
    80001ab4:	029cb023          	sd	s1,32(s9)
        producers[i] = new Producer(&threadData[i]);
    80001ab8:	00391793          	slli	a5,s2,0x3
    80001abc:	00fa07b3          	add	a5,s4,a5
    80001ac0:	0197b023          	sd	s9,0(a5)
        producers[i]->start();
    80001ac4:	000c8513          	mv	a0,s9
    80001ac8:	00004097          	auipc	ra,0x4
    80001acc:	38c080e7          	jalr	908(ra) # 80005e54 <_ZN6Thread5startEv>
    for (int i = 1; i < threadNum; i++) {
    80001ad0:	0019091b          	addiw	s2,s2,1
    80001ad4:	05395263          	bge	s2,s3,80001b18 <_Z20testConsumerProducerv+0x2b0>
        threadData[i].id = i;
    80001ad8:	00191493          	slli	s1,s2,0x1
    80001adc:	012484b3          	add	s1,s1,s2
    80001ae0:	00349493          	slli	s1,s1,0x3
    80001ae4:	009b04b3          	add	s1,s6,s1
    80001ae8:	0124a023          	sw	s2,0(s1)
        threadData[i].buffer = buffer;
    80001aec:	0154b423          	sd	s5,8(s1)
        threadData[i].sem = waitForAll;
    80001af0:	0000a797          	auipc	a5,0xa
    80001af4:	e587b783          	ld	a5,-424(a5) # 8000b948 <_ZL10waitForAll>
    80001af8:	00f4b823          	sd	a5,16(s1)
        producers[i] = new Producer(&threadData[i]);
    80001afc:	02800513          	li	a0,40
    80001b00:	00004097          	auipc	ra,0x4
    80001b04:	1cc080e7          	jalr	460(ra) # 80005ccc <_Znwm>
    80001b08:	00050c93          	mv	s9,a0
    Producer(thread_data *_td) : Thread(), td(_td) {}
    80001b0c:	00004097          	auipc	ra,0x4
    80001b10:	310080e7          	jalr	784(ra) # 80005e1c <_ZN6ThreadC1Ev>
    80001b14:	f95ff06f          	j	80001aa8 <_Z20testConsumerProducerv+0x240>
    Thread::dispatch();
    80001b18:	00004097          	auipc	ra,0x4
    80001b1c:	370080e7          	jalr	880(ra) # 80005e88 <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    80001b20:	00000493          	li	s1,0
    80001b24:	0180006f          	j	80001b3c <_Z20testConsumerProducerv+0x2d4>
        waitForAll->wait();
    80001b28:	0000a517          	auipc	a0,0xa
    80001b2c:	e2053503          	ld	a0,-480(a0) # 8000b948 <_ZL10waitForAll>
    80001b30:	00004097          	auipc	ra,0x4
    80001b34:	400080e7          	jalr	1024(ra) # 80005f30 <_ZN9Semaphore4waitEv>
    for (int i = 0; i <= threadNum; i++) {
    80001b38:	0014849b          	addiw	s1,s1,1
    80001b3c:	fe99d6e3          	bge	s3,s1,80001b28 <_Z20testConsumerProducerv+0x2c0>
    delete waitForAll;
    80001b40:	0000a517          	auipc	a0,0xa
    80001b44:	e0853503          	ld	a0,-504(a0) # 8000b948 <_ZL10waitForAll>
    80001b48:	00050863          	beqz	a0,80001b58 <_Z20testConsumerProducerv+0x2f0>
    80001b4c:	00053783          	ld	a5,0(a0)
    80001b50:	0087b783          	ld	a5,8(a5)
    80001b54:	000780e7          	jalr	a5
    for (int i = 0; i <= threadNum; i++) {
    80001b58:	00000493          	li	s1,0
    80001b5c:	0080006f          	j	80001b64 <_Z20testConsumerProducerv+0x2fc>
    for (int i = 0; i < threadNum; i++) {
    80001b60:	0014849b          	addiw	s1,s1,1
    80001b64:	0334d263          	bge	s1,s3,80001b88 <_Z20testConsumerProducerv+0x320>
        delete producers[i];
    80001b68:	00349793          	slli	a5,s1,0x3
    80001b6c:	00fa07b3          	add	a5,s4,a5
    80001b70:	0007b503          	ld	a0,0(a5)
    80001b74:	fe0506e3          	beqz	a0,80001b60 <_Z20testConsumerProducerv+0x2f8>
    80001b78:	00053783          	ld	a5,0(a0)
    80001b7c:	0107b783          	ld	a5,16(a5)
    80001b80:	000780e7          	jalr	a5
    80001b84:	fddff06f          	j	80001b60 <_Z20testConsumerProducerv+0x2f8>
    delete consumer;
    80001b88:	000b8a63          	beqz	s7,80001b9c <_Z20testConsumerProducerv+0x334>
    80001b8c:	000bb783          	ld	a5,0(s7)
    80001b90:	0107b783          	ld	a5,16(a5)
    80001b94:	000b8513          	mv	a0,s7
    80001b98:	000780e7          	jalr	a5
    delete buffer;
    80001b9c:	000a8e63          	beqz	s5,80001bb8 <_Z20testConsumerProducerv+0x350>
    80001ba0:	000a8513          	mv	a0,s5
    80001ba4:	00000097          	auipc	ra,0x0
    80001ba8:	bc4080e7          	jalr	-1084(ra) # 80001768 <_ZN9BufferCPPD1Ev>
    80001bac:	000a8513          	mv	a0,s5
    80001bb0:	00004097          	auipc	ra,0x4
    80001bb4:	16c080e7          	jalr	364(ra) # 80005d1c <_ZdlPv>
    80001bb8:	000c0113          	mv	sp,s8
}
    80001bbc:	f8040113          	addi	sp,s0,-128
    80001bc0:	07813083          	ld	ra,120(sp)
    80001bc4:	07013403          	ld	s0,112(sp)
    80001bc8:	06813483          	ld	s1,104(sp)
    80001bcc:	06013903          	ld	s2,96(sp)
    80001bd0:	05813983          	ld	s3,88(sp)
    80001bd4:	05013a03          	ld	s4,80(sp)
    80001bd8:	04813a83          	ld	s5,72(sp)
    80001bdc:	04013b03          	ld	s6,64(sp)
    80001be0:	03813b83          	ld	s7,56(sp)
    80001be4:	03013c03          	ld	s8,48(sp)
    80001be8:	02813c83          	ld	s9,40(sp)
    80001bec:	08010113          	addi	sp,sp,128
    80001bf0:	00008067          	ret
    BufferCPP *buffer = new BufferCPP(n);
    80001bf4:	00050493          	mv	s1,a0
    80001bf8:	000a8513          	mv	a0,s5
    80001bfc:	00004097          	auipc	ra,0x4
    80001c00:	120080e7          	jalr	288(ra) # 80005d1c <_ZdlPv>
    80001c04:	00048513          	mv	a0,s1
    80001c08:	0000b097          	auipc	ra,0xb
    80001c0c:	ee0080e7          	jalr	-288(ra) # 8000cae8 <_Unwind_Resume>
    waitForAll = new Semaphore(0);
    80001c10:	00050493          	mv	s1,a0
    80001c14:	00090513          	mv	a0,s2
    80001c18:	00004097          	auipc	ra,0x4
    80001c1c:	104080e7          	jalr	260(ra) # 80005d1c <_ZdlPv>
    80001c20:	00048513          	mv	a0,s1
    80001c24:	0000b097          	auipc	ra,0xb
    80001c28:	ec4080e7          	jalr	-316(ra) # 8000cae8 <_Unwind_Resume>
    Thread *consumer = new Consumer(&threadData[threadNum]);
    80001c2c:	00050493          	mv	s1,a0
    80001c30:	000b8513          	mv	a0,s7
    80001c34:	00004097          	auipc	ra,0x4
    80001c38:	0e8080e7          	jalr	232(ra) # 80005d1c <_ZdlPv>
    80001c3c:	00048513          	mv	a0,s1
    80001c40:	0000b097          	auipc	ra,0xb
    80001c44:	ea8080e7          	jalr	-344(ra) # 8000cae8 <_Unwind_Resume>
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80001c48:	00050913          	mv	s2,a0
    80001c4c:	00048513          	mv	a0,s1
    80001c50:	00004097          	auipc	ra,0x4
    80001c54:	0cc080e7          	jalr	204(ra) # 80005d1c <_ZdlPv>
    80001c58:	00090513          	mv	a0,s2
    80001c5c:	0000b097          	auipc	ra,0xb
    80001c60:	e8c080e7          	jalr	-372(ra) # 8000cae8 <_Unwind_Resume>
        producers[i] = new Producer(&threadData[i]);
    80001c64:	00050493          	mv	s1,a0
    80001c68:	000c8513          	mv	a0,s9
    80001c6c:	00004097          	auipc	ra,0x4
    80001c70:	0b0080e7          	jalr	176(ra) # 80005d1c <_ZdlPv>
    80001c74:	00048513          	mv	a0,s1
    80001c78:	0000b097          	auipc	ra,0xb
    80001c7c:	e70080e7          	jalr	-400(ra) # 8000cae8 <_Unwind_Resume>

0000000080001c80 <_ZN8ConsumerD1Ev>:
class Consumer : public Thread {
    80001c80:	ff010113          	addi	sp,sp,-16
    80001c84:	00113423          	sd	ra,8(sp)
    80001c88:	00813023          	sd	s0,0(sp)
    80001c8c:	01010413          	addi	s0,sp,16
    80001c90:	00007797          	auipc	a5,0x7
    80001c94:	4f078793          	addi	a5,a5,1264 # 80009180 <_ZTV8Consumer+0x10>
    80001c98:	00f53023          	sd	a5,0(a0)
    80001c9c:	00004097          	auipc	ra,0x4
    80001ca0:	fa8080e7          	jalr	-88(ra) # 80005c44 <_ZN6ThreadD1Ev>
    80001ca4:	00813083          	ld	ra,8(sp)
    80001ca8:	00013403          	ld	s0,0(sp)
    80001cac:	01010113          	addi	sp,sp,16
    80001cb0:	00008067          	ret

0000000080001cb4 <_ZN8ConsumerD0Ev>:
    80001cb4:	fe010113          	addi	sp,sp,-32
    80001cb8:	00113c23          	sd	ra,24(sp)
    80001cbc:	00813823          	sd	s0,16(sp)
    80001cc0:	00913423          	sd	s1,8(sp)
    80001cc4:	02010413          	addi	s0,sp,32
    80001cc8:	00050493          	mv	s1,a0
    80001ccc:	00007797          	auipc	a5,0x7
    80001cd0:	4b478793          	addi	a5,a5,1204 # 80009180 <_ZTV8Consumer+0x10>
    80001cd4:	00f53023          	sd	a5,0(a0)
    80001cd8:	00004097          	auipc	ra,0x4
    80001cdc:	f6c080e7          	jalr	-148(ra) # 80005c44 <_ZN6ThreadD1Ev>
    80001ce0:	00048513          	mv	a0,s1
    80001ce4:	00004097          	auipc	ra,0x4
    80001ce8:	038080e7          	jalr	56(ra) # 80005d1c <_ZdlPv>
    80001cec:	01813083          	ld	ra,24(sp)
    80001cf0:	01013403          	ld	s0,16(sp)
    80001cf4:	00813483          	ld	s1,8(sp)
    80001cf8:	02010113          	addi	sp,sp,32
    80001cfc:	00008067          	ret

0000000080001d00 <_ZN16ProducerKeyboradD1Ev>:
class ProducerKeyborad : public Thread {
    80001d00:	ff010113          	addi	sp,sp,-16
    80001d04:	00113423          	sd	ra,8(sp)
    80001d08:	00813023          	sd	s0,0(sp)
    80001d0c:	01010413          	addi	s0,sp,16
    80001d10:	00007797          	auipc	a5,0x7
    80001d14:	42078793          	addi	a5,a5,1056 # 80009130 <_ZTV16ProducerKeyborad+0x10>
    80001d18:	00f53023          	sd	a5,0(a0)
    80001d1c:	00004097          	auipc	ra,0x4
    80001d20:	f28080e7          	jalr	-216(ra) # 80005c44 <_ZN6ThreadD1Ev>
    80001d24:	00813083          	ld	ra,8(sp)
    80001d28:	00013403          	ld	s0,0(sp)
    80001d2c:	01010113          	addi	sp,sp,16
    80001d30:	00008067          	ret

0000000080001d34 <_ZN16ProducerKeyboradD0Ev>:
    80001d34:	fe010113          	addi	sp,sp,-32
    80001d38:	00113c23          	sd	ra,24(sp)
    80001d3c:	00813823          	sd	s0,16(sp)
    80001d40:	00913423          	sd	s1,8(sp)
    80001d44:	02010413          	addi	s0,sp,32
    80001d48:	00050493          	mv	s1,a0
    80001d4c:	00007797          	auipc	a5,0x7
    80001d50:	3e478793          	addi	a5,a5,996 # 80009130 <_ZTV16ProducerKeyborad+0x10>
    80001d54:	00f53023          	sd	a5,0(a0)
    80001d58:	00004097          	auipc	ra,0x4
    80001d5c:	eec080e7          	jalr	-276(ra) # 80005c44 <_ZN6ThreadD1Ev>
    80001d60:	00048513          	mv	a0,s1
    80001d64:	00004097          	auipc	ra,0x4
    80001d68:	fb8080e7          	jalr	-72(ra) # 80005d1c <_ZdlPv>
    80001d6c:	01813083          	ld	ra,24(sp)
    80001d70:	01013403          	ld	s0,16(sp)
    80001d74:	00813483          	ld	s1,8(sp)
    80001d78:	02010113          	addi	sp,sp,32
    80001d7c:	00008067          	ret

0000000080001d80 <_ZN8ProducerD1Ev>:
class Producer : public Thread {
    80001d80:	ff010113          	addi	sp,sp,-16
    80001d84:	00113423          	sd	ra,8(sp)
    80001d88:	00813023          	sd	s0,0(sp)
    80001d8c:	01010413          	addi	s0,sp,16
    80001d90:	00007797          	auipc	a5,0x7
    80001d94:	3c878793          	addi	a5,a5,968 # 80009158 <_ZTV8Producer+0x10>
    80001d98:	00f53023          	sd	a5,0(a0)
    80001d9c:	00004097          	auipc	ra,0x4
    80001da0:	ea8080e7          	jalr	-344(ra) # 80005c44 <_ZN6ThreadD1Ev>
    80001da4:	00813083          	ld	ra,8(sp)
    80001da8:	00013403          	ld	s0,0(sp)
    80001dac:	01010113          	addi	sp,sp,16
    80001db0:	00008067          	ret

0000000080001db4 <_ZN8ProducerD0Ev>:
    80001db4:	fe010113          	addi	sp,sp,-32
    80001db8:	00113c23          	sd	ra,24(sp)
    80001dbc:	00813823          	sd	s0,16(sp)
    80001dc0:	00913423          	sd	s1,8(sp)
    80001dc4:	02010413          	addi	s0,sp,32
    80001dc8:	00050493          	mv	s1,a0
    80001dcc:	00007797          	auipc	a5,0x7
    80001dd0:	38c78793          	addi	a5,a5,908 # 80009158 <_ZTV8Producer+0x10>
    80001dd4:	00f53023          	sd	a5,0(a0)
    80001dd8:	00004097          	auipc	ra,0x4
    80001ddc:	e6c080e7          	jalr	-404(ra) # 80005c44 <_ZN6ThreadD1Ev>
    80001de0:	00048513          	mv	a0,s1
    80001de4:	00004097          	auipc	ra,0x4
    80001de8:	f38080e7          	jalr	-200(ra) # 80005d1c <_ZdlPv>
    80001dec:	01813083          	ld	ra,24(sp)
    80001df0:	01013403          	ld	s0,16(sp)
    80001df4:	00813483          	ld	s1,8(sp)
    80001df8:	02010113          	addi	sp,sp,32
    80001dfc:	00008067          	ret

0000000080001e00 <_ZN8Consumer3runEv>:
    void run() override {
    80001e00:	fd010113          	addi	sp,sp,-48
    80001e04:	02113423          	sd	ra,40(sp)
    80001e08:	02813023          	sd	s0,32(sp)
    80001e0c:	00913c23          	sd	s1,24(sp)
    80001e10:	01213823          	sd	s2,16(sp)
    80001e14:	01313423          	sd	s3,8(sp)
    80001e18:	03010413          	addi	s0,sp,48
    80001e1c:	00050913          	mv	s2,a0
        int i = 0;
    80001e20:	00000993          	li	s3,0
        while (!threadEnd) {
    80001e24:	0000a797          	auipc	a5,0xa
    80001e28:	b1c7a783          	lw	a5,-1252(a5) # 8000b940 <_ZL9threadEnd>
    80001e2c:	06079063          	bnez	a5,80001e8c <_ZN8Consumer3runEv+0x8c>
            int key = td->buffer->get();
    80001e30:	02093783          	ld	a5,32(s2)
    80001e34:	0087b503          	ld	a0,8(a5)
    80001e38:	00000097          	auipc	ra,0x0
    80001e3c:	81c080e7          	jalr	-2020(ra) # 80001654 <_ZN9BufferCPP3getEv>
            i++;
    80001e40:	0019849b          	addiw	s1,s3,1
    80001e44:	0004899b          	sext.w	s3,s1
            Console::putc(key);
    80001e48:	0ff57513          	andi	a0,a0,255
    80001e4c:	00004097          	auipc	ra,0x4
    80001e50:	164080e7          	jalr	356(ra) # 80005fb0 <_ZN7Console4putcEc>
            if (i % 80 == 0) {
    80001e54:	05000793          	li	a5,80
    80001e58:	02f4e4bb          	remw	s1,s1,a5
    80001e5c:	fc0494e3          	bnez	s1,80001e24 <_ZN8Consumer3runEv+0x24>
                Console::putc('\n');
    80001e60:	00a00513          	li	a0,10
    80001e64:	00004097          	auipc	ra,0x4
    80001e68:	14c080e7          	jalr	332(ra) # 80005fb0 <_ZN7Console4putcEc>
    80001e6c:	fb9ff06f          	j	80001e24 <_ZN8Consumer3runEv+0x24>
            int key = td->buffer->get();
    80001e70:	02093783          	ld	a5,32(s2)
    80001e74:	0087b503          	ld	a0,8(a5)
    80001e78:	fffff097          	auipc	ra,0xfffff
    80001e7c:	7dc080e7          	jalr	2012(ra) # 80001654 <_ZN9BufferCPP3getEv>
            Console::putc(key);
    80001e80:	0ff57513          	andi	a0,a0,255
    80001e84:	00004097          	auipc	ra,0x4
    80001e88:	12c080e7          	jalr	300(ra) # 80005fb0 <_ZN7Console4putcEc>
        while (td->buffer->getCnt() > 0) {
    80001e8c:	02093783          	ld	a5,32(s2)
    80001e90:	0087b503          	ld	a0,8(a5)
    80001e94:	00000097          	auipc	ra,0x0
    80001e98:	84c080e7          	jalr	-1972(ra) # 800016e0 <_ZN9BufferCPP6getCntEv>
    80001e9c:	fca04ae3          	bgtz	a0,80001e70 <_ZN8Consumer3runEv+0x70>
        td->sem->signal();
    80001ea0:	02093783          	ld	a5,32(s2)
    80001ea4:	0107b503          	ld	a0,16(a5)
    80001ea8:	00004097          	auipc	ra,0x4
    80001eac:	0b4080e7          	jalr	180(ra) # 80005f5c <_ZN9Semaphore6signalEv>
    }
    80001eb0:	02813083          	ld	ra,40(sp)
    80001eb4:	02013403          	ld	s0,32(sp)
    80001eb8:	01813483          	ld	s1,24(sp)
    80001ebc:	01013903          	ld	s2,16(sp)
    80001ec0:	00813983          	ld	s3,8(sp)
    80001ec4:	03010113          	addi	sp,sp,48
    80001ec8:	00008067          	ret

0000000080001ecc <_ZN16ProducerKeyborad3runEv>:
    void run() override {
    80001ecc:	fe010113          	addi	sp,sp,-32
    80001ed0:	00113c23          	sd	ra,24(sp)
    80001ed4:	00813823          	sd	s0,16(sp)
    80001ed8:	00913423          	sd	s1,8(sp)
    80001edc:	02010413          	addi	s0,sp,32
    80001ee0:	00050493          	mv	s1,a0
        int i = 0;
    80001ee4:	0140006f          	j	80001ef8 <_ZN16ProducerKeyborad3runEv+0x2c>
            td->buffer->put(key);
    80001ee8:	0204b783          	ld	a5,32(s1)
    80001eec:	0087b503          	ld	a0,8(a5)
    80001ef0:	fffff097          	auipc	ra,0xfffff
    80001ef4:	6d4080e7          	jalr	1748(ra) # 800015c4 <_ZN9BufferCPP3putEi>
        while ((key = getc()) != 0x1b) {
    80001ef8:	00004097          	auipc	ra,0x4
    80001efc:	cd0080e7          	jalr	-816(ra) # 80005bc8 <_Z4getcv>
    80001f00:	0005059b          	sext.w	a1,a0
    80001f04:	01b00793          	li	a5,27
    80001f08:	fef590e3          	bne	a1,a5,80001ee8 <_ZN16ProducerKeyborad3runEv+0x1c>
        threadEnd = 1;
    80001f0c:	00100793          	li	a5,1
    80001f10:	0000a717          	auipc	a4,0xa
    80001f14:	a2f72823          	sw	a5,-1488(a4) # 8000b940 <_ZL9threadEnd>
        td->buffer->put('!');
    80001f18:	0204b783          	ld	a5,32(s1)
    80001f1c:	02100593          	li	a1,33
    80001f20:	0087b503          	ld	a0,8(a5)
    80001f24:	fffff097          	auipc	ra,0xfffff
    80001f28:	6a0080e7          	jalr	1696(ra) # 800015c4 <_ZN9BufferCPP3putEi>
        td->sem->signal();
    80001f2c:	0204b783          	ld	a5,32(s1)
    80001f30:	0107b503          	ld	a0,16(a5)
    80001f34:	00004097          	auipc	ra,0x4
    80001f38:	028080e7          	jalr	40(ra) # 80005f5c <_ZN9Semaphore6signalEv>
    }
    80001f3c:	01813083          	ld	ra,24(sp)
    80001f40:	01013403          	ld	s0,16(sp)
    80001f44:	00813483          	ld	s1,8(sp)
    80001f48:	02010113          	addi	sp,sp,32
    80001f4c:	00008067          	ret

0000000080001f50 <_ZN8Producer3runEv>:
    void run() override {
    80001f50:	fe010113          	addi	sp,sp,-32
    80001f54:	00113c23          	sd	ra,24(sp)
    80001f58:	00813823          	sd	s0,16(sp)
    80001f5c:	00913423          	sd	s1,8(sp)
    80001f60:	01213023          	sd	s2,0(sp)
    80001f64:	02010413          	addi	s0,sp,32
    80001f68:	00050493          	mv	s1,a0
        int i = 0;
    80001f6c:	00000913          	li	s2,0
    80001f70:	0400006f          	j	80001fb0 <_ZN8Producer3runEv+0x60>
            td->buffer->put(td->id + '0');
    80001f74:	0204b783          	ld	a5,32(s1)
    80001f78:	0007a583          	lw	a1,0(a5)
    80001f7c:	0305859b          	addiw	a1,a1,48
    80001f80:	0087b503          	ld	a0,8(a5)
    80001f84:	fffff097          	auipc	ra,0xfffff
    80001f88:	640080e7          	jalr	1600(ra) # 800015c4 <_ZN9BufferCPP3putEi>
            i++;
    80001f8c:	0019071b          	addiw	a4,s2,1
    80001f90:	0007091b          	sext.w	s2,a4
            Thread::sleep((i + td->id) % 5);
    80001f94:	0204b783          	ld	a5,32(s1)
    80001f98:	0007a783          	lw	a5,0(a5)
    80001f9c:	00e787bb          	addw	a5,a5,a4
    80001fa0:	00500513          	li	a0,5
    80001fa4:	02a7e53b          	remw	a0,a5,a0
    80001fa8:	00004097          	auipc	ra,0x4
    80001fac:	f08080e7          	jalr	-248(ra) # 80005eb0 <_ZN6Thread5sleepEm>
        while (!threadEnd) {
    80001fb0:	0000a797          	auipc	a5,0xa
    80001fb4:	9907a783          	lw	a5,-1648(a5) # 8000b940 <_ZL9threadEnd>
    80001fb8:	fa078ee3          	beqz	a5,80001f74 <_ZN8Producer3runEv+0x24>
        td->sem->signal();
    80001fbc:	0204b783          	ld	a5,32(s1)
    80001fc0:	0107b503          	ld	a0,16(a5)
    80001fc4:	00004097          	auipc	ra,0x4
    80001fc8:	f98080e7          	jalr	-104(ra) # 80005f5c <_ZN9Semaphore6signalEv>
    }
    80001fcc:	01813083          	ld	ra,24(sp)
    80001fd0:	01013403          	ld	s0,16(sp)
    80001fd4:	00813483          	ld	s1,8(sp)
    80001fd8:	00013903          	ld	s2,0(sp)
    80001fdc:	02010113          	addi	sp,sp,32
    80001fe0:	00008067          	ret

0000000080001fe4 <_ZN16ProducerKeyboard16producerKeyboardEPv>:
    void run() override {
        producerKeyboard(td);
    }
};

void ProducerKeyboard::producerKeyboard(void *arg) {
    80001fe4:	fd010113          	addi	sp,sp,-48
    80001fe8:	02113423          	sd	ra,40(sp)
    80001fec:	02813023          	sd	s0,32(sp)
    80001ff0:	00913c23          	sd	s1,24(sp)
    80001ff4:	01213823          	sd	s2,16(sp)
    80001ff8:	01313423          	sd	s3,8(sp)
    80001ffc:	03010413          	addi	s0,sp,48
    80002000:	00050993          	mv	s3,a0
    80002004:	00058493          	mv	s1,a1
    struct thread_data *data = (struct thread_data *) arg;

    int key;
    int i = 0;
    80002008:	00000913          	li	s2,0
    while ((key = getc()) != 0x1b) {
    8000200c:	00004097          	auipc	ra,0x4
    80002010:	bbc080e7          	jalr	-1092(ra) # 80005bc8 <_Z4getcv>
    80002014:	0005059b          	sext.w	a1,a0
    80002018:	01b00793          	li	a5,27
    8000201c:	02f58e63          	beq	a1,a5,80002058 <_ZN16ProducerKeyboard16producerKeyboardEPv+0x74>
        data->buffer->put(key);
    80002020:	0084b503          	ld	a0,8(s1)
    80002024:	fffff097          	auipc	ra,0xfffff
    80002028:	5a0080e7          	jalr	1440(ra) # 800015c4 <_ZN9BufferCPP3putEi>
        i++;
    8000202c:	0019071b          	addiw	a4,s2,1
    80002030:	0007091b          	sext.w	s2,a4

        if (i % (10 * data->id) == 0) {
    80002034:	0004a683          	lw	a3,0(s1)
    80002038:	0026979b          	slliw	a5,a3,0x2
    8000203c:	00d787bb          	addw	a5,a5,a3
    80002040:	0017979b          	slliw	a5,a5,0x1
    80002044:	02f767bb          	remw	a5,a4,a5
    80002048:	fc0792e3          	bnez	a5,8000200c <_ZN16ProducerKeyboard16producerKeyboardEPv+0x28>
            Thread::dispatch();
    8000204c:	00004097          	auipc	ra,0x4
    80002050:	e3c080e7          	jalr	-452(ra) # 80005e88 <_ZN6Thread8dispatchEv>
    80002054:	fb9ff06f          	j	8000200c <_ZN16ProducerKeyboard16producerKeyboardEPv+0x28>
        }
    }

    threadEnd = 1;
    80002058:	00100793          	li	a5,1
    8000205c:	0000a717          	auipc	a4,0xa
    80002060:	8ef72a23          	sw	a5,-1804(a4) # 8000b950 <_ZL9threadEnd>
    td->buffer->put('!');
    80002064:	0209b783          	ld	a5,32(s3)
    80002068:	02100593          	li	a1,33
    8000206c:	0087b503          	ld	a0,8(a5)
    80002070:	fffff097          	auipc	ra,0xfffff
    80002074:	554080e7          	jalr	1364(ra) # 800015c4 <_ZN9BufferCPP3putEi>

    data->wait->signal();
    80002078:	0104b503          	ld	a0,16(s1)
    8000207c:	00004097          	auipc	ra,0x4
    80002080:	ee0080e7          	jalr	-288(ra) # 80005f5c <_ZN9Semaphore6signalEv>
}
    80002084:	02813083          	ld	ra,40(sp)
    80002088:	02013403          	ld	s0,32(sp)
    8000208c:	01813483          	ld	s1,24(sp)
    80002090:	01013903          	ld	s2,16(sp)
    80002094:	00813983          	ld	s3,8(sp)
    80002098:	03010113          	addi	sp,sp,48
    8000209c:	00008067          	ret

00000000800020a0 <_ZN12ProducerSync8producerEPv>:
    void run() override {
        producer(td);
    }
};

void ProducerSync::producer(void *arg) {
    800020a0:	fe010113          	addi	sp,sp,-32
    800020a4:	00113c23          	sd	ra,24(sp)
    800020a8:	00813823          	sd	s0,16(sp)
    800020ac:	00913423          	sd	s1,8(sp)
    800020b0:	01213023          	sd	s2,0(sp)
    800020b4:	02010413          	addi	s0,sp,32
    800020b8:	00058493          	mv	s1,a1
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    800020bc:	00000913          	li	s2,0
    while (!threadEnd) {
    800020c0:	0000a797          	auipc	a5,0xa
    800020c4:	8907a783          	lw	a5,-1904(a5) # 8000b950 <_ZL9threadEnd>
    800020c8:	04079263          	bnez	a5,8000210c <_ZN12ProducerSync8producerEPv+0x6c>
        data->buffer->put(data->id + '0');
    800020cc:	0004a583          	lw	a1,0(s1)
    800020d0:	0305859b          	addiw	a1,a1,48
    800020d4:	0084b503          	ld	a0,8(s1)
    800020d8:	fffff097          	auipc	ra,0xfffff
    800020dc:	4ec080e7          	jalr	1260(ra) # 800015c4 <_ZN9BufferCPP3putEi>
        i++;
    800020e0:	0019071b          	addiw	a4,s2,1
    800020e4:	0007091b          	sext.w	s2,a4

        if (i % (10 * data->id) == 0) {
    800020e8:	0004a683          	lw	a3,0(s1)
    800020ec:	0026979b          	slliw	a5,a3,0x2
    800020f0:	00d787bb          	addw	a5,a5,a3
    800020f4:	0017979b          	slliw	a5,a5,0x1
    800020f8:	02f767bb          	remw	a5,a4,a5
    800020fc:	fc0792e3          	bnez	a5,800020c0 <_ZN12ProducerSync8producerEPv+0x20>
            Thread::dispatch();
    80002100:	00004097          	auipc	ra,0x4
    80002104:	d88080e7          	jalr	-632(ra) # 80005e88 <_ZN6Thread8dispatchEv>
    80002108:	fb9ff06f          	j	800020c0 <_ZN12ProducerSync8producerEPv+0x20>
        }
    }

    data->wait->signal();
    8000210c:	0104b503          	ld	a0,16(s1)
    80002110:	00004097          	auipc	ra,0x4
    80002114:	e4c080e7          	jalr	-436(ra) # 80005f5c <_ZN9Semaphore6signalEv>
}
    80002118:	01813083          	ld	ra,24(sp)
    8000211c:	01013403          	ld	s0,16(sp)
    80002120:	00813483          	ld	s1,8(sp)
    80002124:	00013903          	ld	s2,0(sp)
    80002128:	02010113          	addi	sp,sp,32
    8000212c:	00008067          	ret

0000000080002130 <_ZN12ConsumerSync8consumerEPv>:
    void run() override {
        consumer(td);
    }
};

void ConsumerSync::consumer(void *arg) {
    80002130:	fd010113          	addi	sp,sp,-48
    80002134:	02113423          	sd	ra,40(sp)
    80002138:	02813023          	sd	s0,32(sp)
    8000213c:	00913c23          	sd	s1,24(sp)
    80002140:	01213823          	sd	s2,16(sp)
    80002144:	01313423          	sd	s3,8(sp)
    80002148:	01413023          	sd	s4,0(sp)
    8000214c:	03010413          	addi	s0,sp,48
    80002150:	00050993          	mv	s3,a0
    80002154:	00058913          	mv	s2,a1
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    80002158:	00000a13          	li	s4,0
    while (!threadEnd) {
    8000215c:	00009797          	auipc	a5,0x9
    80002160:	7f47a783          	lw	a5,2036(a5) # 8000b950 <_ZL9threadEnd>
    80002164:	06079e63          	bnez	a5,800021e0 <_ZN12ConsumerSync8consumerEPv+0xb0>
        int key = data->buffer->get();
    80002168:	00893503          	ld	a0,8(s2)
    8000216c:	fffff097          	auipc	ra,0xfffff
    80002170:	4e8080e7          	jalr	1256(ra) # 80001654 <_ZN9BufferCPP3getEv>
        i++;
    80002174:	001a049b          	addiw	s1,s4,1
    80002178:	00048a1b          	sext.w	s4,s1

        putc(key);
    8000217c:	0ff57513          	andi	a0,a0,255
    80002180:	00004097          	auipc	ra,0x4
    80002184:	a74080e7          	jalr	-1420(ra) # 80005bf4 <_Z4putcc>

        if (i % (5 * data->id) == 0) {
    80002188:	00092703          	lw	a4,0(s2)
    8000218c:	0027179b          	slliw	a5,a4,0x2
    80002190:	00e787bb          	addw	a5,a5,a4
    80002194:	02f4e7bb          	remw	a5,s1,a5
    80002198:	02078063          	beqz	a5,800021b8 <_ZN12ConsumerSync8consumerEPv+0x88>
            Thread::dispatch();
        }

        if (i % 80 == 0) {
    8000219c:	05000793          	li	a5,80
    800021a0:	02f4e4bb          	remw	s1,s1,a5
    800021a4:	fa049ce3          	bnez	s1,8000215c <_ZN12ConsumerSync8consumerEPv+0x2c>
            putc('\n');
    800021a8:	00a00513          	li	a0,10
    800021ac:	00004097          	auipc	ra,0x4
    800021b0:	a48080e7          	jalr	-1464(ra) # 80005bf4 <_Z4putcc>
    800021b4:	fa9ff06f          	j	8000215c <_ZN12ConsumerSync8consumerEPv+0x2c>
            Thread::dispatch();
    800021b8:	00004097          	auipc	ra,0x4
    800021bc:	cd0080e7          	jalr	-816(ra) # 80005e88 <_ZN6Thread8dispatchEv>
    800021c0:	fddff06f          	j	8000219c <_ZN12ConsumerSync8consumerEPv+0x6c>
        }
    }


    while (td->buffer->getCnt() > 0) {
        int key = td->buffer->get();
    800021c4:	0209b783          	ld	a5,32(s3)
    800021c8:	0087b503          	ld	a0,8(a5)
    800021cc:	fffff097          	auipc	ra,0xfffff
    800021d0:	488080e7          	jalr	1160(ra) # 80001654 <_ZN9BufferCPP3getEv>
        Console::putc(key);
    800021d4:	0ff57513          	andi	a0,a0,255
    800021d8:	00004097          	auipc	ra,0x4
    800021dc:	dd8080e7          	jalr	-552(ra) # 80005fb0 <_ZN7Console4putcEc>
    while (td->buffer->getCnt() > 0) {
    800021e0:	0209b783          	ld	a5,32(s3)
    800021e4:	0087b503          	ld	a0,8(a5)
    800021e8:	fffff097          	auipc	ra,0xfffff
    800021ec:	4f8080e7          	jalr	1272(ra) # 800016e0 <_ZN9BufferCPP6getCntEv>
    800021f0:	fca04ae3          	bgtz	a0,800021c4 <_ZN12ConsumerSync8consumerEPv+0x94>
    }

    data->wait->signal();
    800021f4:	01093503          	ld	a0,16(s2)
    800021f8:	00004097          	auipc	ra,0x4
    800021fc:	d64080e7          	jalr	-668(ra) # 80005f5c <_ZN9Semaphore6signalEv>
}
    80002200:	02813083          	ld	ra,40(sp)
    80002204:	02013403          	ld	s0,32(sp)
    80002208:	01813483          	ld	s1,24(sp)
    8000220c:	01013903          	ld	s2,16(sp)
    80002210:	00813983          	ld	s3,8(sp)
    80002214:	00013a03          	ld	s4,0(sp)
    80002218:	03010113          	addi	sp,sp,48
    8000221c:	00008067          	ret

0000000080002220 <_Z29producerConsumer_CPP_Sync_APIv>:

void producerConsumer_CPP_Sync_API() {
    80002220:	f8010113          	addi	sp,sp,-128
    80002224:	06113c23          	sd	ra,120(sp)
    80002228:	06813823          	sd	s0,112(sp)
    8000222c:	06913423          	sd	s1,104(sp)
    80002230:	07213023          	sd	s2,96(sp)
    80002234:	05313c23          	sd	s3,88(sp)
    80002238:	05413823          	sd	s4,80(sp)
    8000223c:	05513423          	sd	s5,72(sp)
    80002240:	05613023          	sd	s6,64(sp)
    80002244:	03713c23          	sd	s7,56(sp)
    80002248:	03813823          	sd	s8,48(sp)
    8000224c:	03913423          	sd	s9,40(sp)
    80002250:	08010413          	addi	s0,sp,128
    for (int i = 0; i < threadNum; i++) {
        delete threads[i];
    }
    delete consumerThread;
    delete waitForAll;
    delete buffer;
    80002254:	00010b93          	mv	s7,sp
    printString("Unesite broj proizvodjaca?\n");
    80002258:	00007517          	auipc	a0,0x7
    8000225c:	de050513          	addi	a0,a0,-544 # 80009038 <CONSOLE_STATUS+0x28>
    80002260:	00001097          	auipc	ra,0x1
    80002264:	f9c080e7          	jalr	-100(ra) # 800031fc <_Z11printStringPKc>
    getString(input, 30);
    80002268:	01e00593          	li	a1,30
    8000226c:	f8040513          	addi	a0,s0,-128
    80002270:	00001097          	auipc	ra,0x1
    80002274:	014080e7          	jalr	20(ra) # 80003284 <_Z9getStringPci>
    threadNum = stringToInt(input);
    80002278:	f8040513          	addi	a0,s0,-128
    8000227c:	00001097          	auipc	ra,0x1
    80002280:	0e0080e7          	jalr	224(ra) # 8000335c <_Z11stringToIntPKc>
    80002284:	00050913          	mv	s2,a0
    printString("Unesite velicinu bafera?\n");
    80002288:	00007517          	auipc	a0,0x7
    8000228c:	dd050513          	addi	a0,a0,-560 # 80009058 <CONSOLE_STATUS+0x48>
    80002290:	00001097          	auipc	ra,0x1
    80002294:	f6c080e7          	jalr	-148(ra) # 800031fc <_Z11printStringPKc>
    getString(input, 30);
    80002298:	01e00593          	li	a1,30
    8000229c:	f8040513          	addi	a0,s0,-128
    800022a0:	00001097          	auipc	ra,0x1
    800022a4:	fe4080e7          	jalr	-28(ra) # 80003284 <_Z9getStringPci>
    n = stringToInt(input);
    800022a8:	f8040513          	addi	a0,s0,-128
    800022ac:	00001097          	auipc	ra,0x1
    800022b0:	0b0080e7          	jalr	176(ra) # 8000335c <_Z11stringToIntPKc>
    800022b4:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca "); printInt(threadNum);
    800022b8:	00007517          	auipc	a0,0x7
    800022bc:	dc050513          	addi	a0,a0,-576 # 80009078 <CONSOLE_STATUS+0x68>
    800022c0:	00001097          	auipc	ra,0x1
    800022c4:	f3c080e7          	jalr	-196(ra) # 800031fc <_Z11printStringPKc>
    800022c8:	00000613          	li	a2,0
    800022cc:	00a00593          	li	a1,10
    800022d0:	00090513          	mv	a0,s2
    800022d4:	00001097          	auipc	ra,0x1
    800022d8:	0d8080e7          	jalr	216(ra) # 800033ac <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    800022dc:	00007517          	auipc	a0,0x7
    800022e0:	db450513          	addi	a0,a0,-588 # 80009090 <CONSOLE_STATUS+0x80>
    800022e4:	00001097          	auipc	ra,0x1
    800022e8:	f18080e7          	jalr	-232(ra) # 800031fc <_Z11printStringPKc>
    800022ec:	00000613          	li	a2,0
    800022f0:	00a00593          	li	a1,10
    800022f4:	00048513          	mv	a0,s1
    800022f8:	00001097          	auipc	ra,0x1
    800022fc:	0b4080e7          	jalr	180(ra) # 800033ac <_Z8printIntiii>
    printString(".\n");
    80002300:	00007517          	auipc	a0,0x7
    80002304:	da850513          	addi	a0,a0,-600 # 800090a8 <CONSOLE_STATUS+0x98>
    80002308:	00001097          	auipc	ra,0x1
    8000230c:	ef4080e7          	jalr	-268(ra) # 800031fc <_Z11printStringPKc>
    if(threadNum > n) {
    80002310:	0324c463          	blt	s1,s2,80002338 <_Z29producerConsumer_CPP_Sync_APIv+0x118>
    } else if (threadNum < 1) {
    80002314:	03205c63          	blez	s2,8000234c <_Z29producerConsumer_CPP_Sync_APIv+0x12c>
    BufferCPP *buffer = new BufferCPP(n);
    80002318:	03800513          	li	a0,56
    8000231c:	00004097          	auipc	ra,0x4
    80002320:	9b0080e7          	jalr	-1616(ra) # 80005ccc <_Znwm>
    80002324:	00050a93          	mv	s5,a0
    80002328:	00048593          	mv	a1,s1
    8000232c:	fffff097          	auipc	ra,0xfffff
    80002330:	144080e7          	jalr	324(ra) # 80001470 <_ZN9BufferCPPC1Ei>
    80002334:	0300006f          	j	80002364 <_Z29producerConsumer_CPP_Sync_APIv+0x144>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80002338:	00007517          	auipc	a0,0x7
    8000233c:	d7850513          	addi	a0,a0,-648 # 800090b0 <CONSOLE_STATUS+0xa0>
    80002340:	00001097          	auipc	ra,0x1
    80002344:	ebc080e7          	jalr	-324(ra) # 800031fc <_Z11printStringPKc>
        return;
    80002348:	0140006f          	j	8000235c <_Z29producerConsumer_CPP_Sync_APIv+0x13c>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    8000234c:	00007517          	auipc	a0,0x7
    80002350:	da450513          	addi	a0,a0,-604 # 800090f0 <CONSOLE_STATUS+0xe0>
    80002354:	00001097          	auipc	ra,0x1
    80002358:	ea8080e7          	jalr	-344(ra) # 800031fc <_Z11printStringPKc>
        return;
    8000235c:	000b8113          	mv	sp,s7
    80002360:	2380006f          	j	80002598 <_Z29producerConsumer_CPP_Sync_APIv+0x378>
    waitForAll = new Semaphore(0);
    80002364:	01000513          	li	a0,16
    80002368:	00004097          	auipc	ra,0x4
    8000236c:	964080e7          	jalr	-1692(ra) # 80005ccc <_Znwm>
    80002370:	00050493          	mv	s1,a0
    80002374:	00000593          	li	a1,0
    80002378:	00004097          	auipc	ra,0x4
    8000237c:	b80080e7          	jalr	-1152(ra) # 80005ef8 <_ZN9SemaphoreC1Ei>
    80002380:	00009797          	auipc	a5,0x9
    80002384:	5c97bc23          	sd	s1,1496(a5) # 8000b958 <_ZL10waitForAll>
    Thread* threads[threadNum];
    80002388:	00391793          	slli	a5,s2,0x3
    8000238c:	00f78793          	addi	a5,a5,15
    80002390:	ff07f793          	andi	a5,a5,-16
    80002394:	40f10133          	sub	sp,sp,a5
    80002398:	00010993          	mv	s3,sp
    struct thread_data data[threadNum + 1];
    8000239c:	0019071b          	addiw	a4,s2,1
    800023a0:	00171793          	slli	a5,a4,0x1
    800023a4:	00e787b3          	add	a5,a5,a4
    800023a8:	00379793          	slli	a5,a5,0x3
    800023ac:	00f78793          	addi	a5,a5,15
    800023b0:	ff07f793          	andi	a5,a5,-16
    800023b4:	40f10133          	sub	sp,sp,a5
    800023b8:	00010a13          	mv	s4,sp
    data[threadNum].id = threadNum;
    800023bc:	00191c13          	slli	s8,s2,0x1
    800023c0:	012c07b3          	add	a5,s8,s2
    800023c4:	00379793          	slli	a5,a5,0x3
    800023c8:	00fa07b3          	add	a5,s4,a5
    800023cc:	0127a023          	sw	s2,0(a5)
    data[threadNum].buffer = buffer;
    800023d0:	0157b423          	sd	s5,8(a5)
    data[threadNum].wait = waitForAll;
    800023d4:	0097b823          	sd	s1,16(a5)
    consumerThread = new ConsumerSync(data+threadNum);
    800023d8:	02800513          	li	a0,40
    800023dc:	00004097          	auipc	ra,0x4
    800023e0:	8f0080e7          	jalr	-1808(ra) # 80005ccc <_Znwm>
    800023e4:	00050b13          	mv	s6,a0
    800023e8:	012c0c33          	add	s8,s8,s2
    800023ec:	003c1c13          	slli	s8,s8,0x3
    800023f0:	018a0c33          	add	s8,s4,s8
    ConsumerSync(thread_data* _td):Thread(), td(_td) {}
    800023f4:	00004097          	auipc	ra,0x4
    800023f8:	a28080e7          	jalr	-1496(ra) # 80005e1c <_ZN6ThreadC1Ev>
    800023fc:	00007797          	auipc	a5,0x7
    80002400:	dfc78793          	addi	a5,a5,-516 # 800091f8 <_ZTV12ConsumerSync+0x10>
    80002404:	00fb3023          	sd	a5,0(s6)
    80002408:	038b3023          	sd	s8,32(s6)
    consumerThread->start();
    8000240c:	000b0513          	mv	a0,s6
    80002410:	00004097          	auipc	ra,0x4
    80002414:	a44080e7          	jalr	-1468(ra) # 80005e54 <_ZN6Thread5startEv>
    for (int i = 0; i < threadNum; i++) {
    80002418:	00000493          	li	s1,0
    8000241c:	0380006f          	j	80002454 <_Z29producerConsumer_CPP_Sync_APIv+0x234>
    ProducerSync(thread_data* _td):Thread(), td(_td) {}
    80002420:	00007797          	auipc	a5,0x7
    80002424:	db078793          	addi	a5,a5,-592 # 800091d0 <_ZTV12ProducerSync+0x10>
    80002428:	00fcb023          	sd	a5,0(s9)
    8000242c:	038cb023          	sd	s8,32(s9)
            threads[i] = new ProducerSync(data+i);
    80002430:	00349793          	slli	a5,s1,0x3
    80002434:	00f987b3          	add	a5,s3,a5
    80002438:	0197b023          	sd	s9,0(a5)
        threads[i]->start();
    8000243c:	00349793          	slli	a5,s1,0x3
    80002440:	00f987b3          	add	a5,s3,a5
    80002444:	0007b503          	ld	a0,0(a5)
    80002448:	00004097          	auipc	ra,0x4
    8000244c:	a0c080e7          	jalr	-1524(ra) # 80005e54 <_ZN6Thread5startEv>
    for (int i = 0; i < threadNum; i++) {
    80002450:	0014849b          	addiw	s1,s1,1
    80002454:	0b24d063          	bge	s1,s2,800024f4 <_Z29producerConsumer_CPP_Sync_APIv+0x2d4>
        data[i].id = i;
    80002458:	00149793          	slli	a5,s1,0x1
    8000245c:	009787b3          	add	a5,a5,s1
    80002460:	00379793          	slli	a5,a5,0x3
    80002464:	00fa07b3          	add	a5,s4,a5
    80002468:	0097a023          	sw	s1,0(a5)
        data[i].buffer = buffer;
    8000246c:	0157b423          	sd	s5,8(a5)
        data[i].wait = waitForAll;
    80002470:	00009717          	auipc	a4,0x9
    80002474:	4e873703          	ld	a4,1256(a4) # 8000b958 <_ZL10waitForAll>
    80002478:	00e7b823          	sd	a4,16(a5)
        if(i>0) {
    8000247c:	02905863          	blez	s1,800024ac <_Z29producerConsumer_CPP_Sync_APIv+0x28c>
            threads[i] = new ProducerSync(data+i);
    80002480:	02800513          	li	a0,40
    80002484:	00004097          	auipc	ra,0x4
    80002488:	848080e7          	jalr	-1976(ra) # 80005ccc <_Znwm>
    8000248c:	00050c93          	mv	s9,a0
    80002490:	00149c13          	slli	s8,s1,0x1
    80002494:	009c0c33          	add	s8,s8,s1
    80002498:	003c1c13          	slli	s8,s8,0x3
    8000249c:	018a0c33          	add	s8,s4,s8
    ProducerSync(thread_data* _td):Thread(), td(_td) {}
    800024a0:	00004097          	auipc	ra,0x4
    800024a4:	97c080e7          	jalr	-1668(ra) # 80005e1c <_ZN6ThreadC1Ev>
    800024a8:	f79ff06f          	j	80002420 <_Z29producerConsumer_CPP_Sync_APIv+0x200>
            threads[i] = new ProducerKeyboard(data+i);
    800024ac:	02800513          	li	a0,40
    800024b0:	00004097          	auipc	ra,0x4
    800024b4:	81c080e7          	jalr	-2020(ra) # 80005ccc <_Znwm>
    800024b8:	00050c93          	mv	s9,a0
    800024bc:	00149c13          	slli	s8,s1,0x1
    800024c0:	009c0c33          	add	s8,s8,s1
    800024c4:	003c1c13          	slli	s8,s8,0x3
    800024c8:	018a0c33          	add	s8,s4,s8
    ProducerKeyboard(thread_data* _td):Thread(), td(_td) {}
    800024cc:	00004097          	auipc	ra,0x4
    800024d0:	950080e7          	jalr	-1712(ra) # 80005e1c <_ZN6ThreadC1Ev>
    800024d4:	00007797          	auipc	a5,0x7
    800024d8:	cd478793          	addi	a5,a5,-812 # 800091a8 <_ZTV16ProducerKeyboard+0x10>
    800024dc:	00fcb023          	sd	a5,0(s9)
    800024e0:	038cb023          	sd	s8,32(s9)
            threads[i] = new ProducerKeyboard(data+i);
    800024e4:	00349793          	slli	a5,s1,0x3
    800024e8:	00f987b3          	add	a5,s3,a5
    800024ec:	0197b023          	sd	s9,0(a5)
    800024f0:	f4dff06f          	j	8000243c <_Z29producerConsumer_CPP_Sync_APIv+0x21c>
    Thread::dispatch();
    800024f4:	00004097          	auipc	ra,0x4
    800024f8:	994080e7          	jalr	-1644(ra) # 80005e88 <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    800024fc:	00000493          	li	s1,0
    80002500:	0180006f          	j	80002518 <_Z29producerConsumer_CPP_Sync_APIv+0x2f8>
        waitForAll->wait();
    80002504:	00009517          	auipc	a0,0x9
    80002508:	45453503          	ld	a0,1108(a0) # 8000b958 <_ZL10waitForAll>
    8000250c:	00004097          	auipc	ra,0x4
    80002510:	a24080e7          	jalr	-1500(ra) # 80005f30 <_ZN9Semaphore4waitEv>
    for (int i = 0; i <= threadNum; i++) {
    80002514:	0014849b          	addiw	s1,s1,1
    80002518:	fe9956e3          	bge	s2,s1,80002504 <_Z29producerConsumer_CPP_Sync_APIv+0x2e4>
    for (int i = 0; i < threadNum; i++) {
    8000251c:	00000493          	li	s1,0
    80002520:	0140006f          	j	80002534 <_Z29producerConsumer_CPP_Sync_APIv+0x314>
        delete threads[i];
    80002524:	00053783          	ld	a5,0(a0)
    80002528:	0107b783          	ld	a5,16(a5)
    8000252c:	000780e7          	jalr	a5
    for (int i = 0; i < threadNum; i++) {
    80002530:	0014849b          	addiw	s1,s1,1
    80002534:	0124dc63          	bge	s1,s2,8000254c <_Z29producerConsumer_CPP_Sync_APIv+0x32c>
        delete threads[i];
    80002538:	00349793          	slli	a5,s1,0x3
    8000253c:	00f987b3          	add	a5,s3,a5
    80002540:	0007b503          	ld	a0,0(a5)
    80002544:	fe0510e3          	bnez	a0,80002524 <_Z29producerConsumer_CPP_Sync_APIv+0x304>
    80002548:	fe9ff06f          	j	80002530 <_Z29producerConsumer_CPP_Sync_APIv+0x310>
    delete consumerThread;
    8000254c:	000b0a63          	beqz	s6,80002560 <_Z29producerConsumer_CPP_Sync_APIv+0x340>
    80002550:	000b3783          	ld	a5,0(s6)
    80002554:	0107b783          	ld	a5,16(a5)
    80002558:	000b0513          	mv	a0,s6
    8000255c:	000780e7          	jalr	a5
    delete waitForAll;
    80002560:	00009517          	auipc	a0,0x9
    80002564:	3f853503          	ld	a0,1016(a0) # 8000b958 <_ZL10waitForAll>
    80002568:	00050863          	beqz	a0,80002578 <_Z29producerConsumer_CPP_Sync_APIv+0x358>
    8000256c:	00053783          	ld	a5,0(a0)
    80002570:	0087b783          	ld	a5,8(a5)
    80002574:	000780e7          	jalr	a5
    delete buffer;
    80002578:	000a8e63          	beqz	s5,80002594 <_Z29producerConsumer_CPP_Sync_APIv+0x374>
    8000257c:	000a8513          	mv	a0,s5
    80002580:	fffff097          	auipc	ra,0xfffff
    80002584:	1e8080e7          	jalr	488(ra) # 80001768 <_ZN9BufferCPPD1Ev>
    80002588:	000a8513          	mv	a0,s5
    8000258c:	00003097          	auipc	ra,0x3
    80002590:	790080e7          	jalr	1936(ra) # 80005d1c <_ZdlPv>
    80002594:	000b8113          	mv	sp,s7

}
    80002598:	f8040113          	addi	sp,s0,-128
    8000259c:	07813083          	ld	ra,120(sp)
    800025a0:	07013403          	ld	s0,112(sp)
    800025a4:	06813483          	ld	s1,104(sp)
    800025a8:	06013903          	ld	s2,96(sp)
    800025ac:	05813983          	ld	s3,88(sp)
    800025b0:	05013a03          	ld	s4,80(sp)
    800025b4:	04813a83          	ld	s5,72(sp)
    800025b8:	04013b03          	ld	s6,64(sp)
    800025bc:	03813b83          	ld	s7,56(sp)
    800025c0:	03013c03          	ld	s8,48(sp)
    800025c4:	02813c83          	ld	s9,40(sp)
    800025c8:	08010113          	addi	sp,sp,128
    800025cc:	00008067          	ret
    BufferCPP *buffer = new BufferCPP(n);
    800025d0:	00050493          	mv	s1,a0
    800025d4:	000a8513          	mv	a0,s5
    800025d8:	00003097          	auipc	ra,0x3
    800025dc:	744080e7          	jalr	1860(ra) # 80005d1c <_ZdlPv>
    800025e0:	00048513          	mv	a0,s1
    800025e4:	0000a097          	auipc	ra,0xa
    800025e8:	504080e7          	jalr	1284(ra) # 8000cae8 <_Unwind_Resume>
    waitForAll = new Semaphore(0);
    800025ec:	00050913          	mv	s2,a0
    800025f0:	00048513          	mv	a0,s1
    800025f4:	00003097          	auipc	ra,0x3
    800025f8:	728080e7          	jalr	1832(ra) # 80005d1c <_ZdlPv>
    800025fc:	00090513          	mv	a0,s2
    80002600:	0000a097          	auipc	ra,0xa
    80002604:	4e8080e7          	jalr	1256(ra) # 8000cae8 <_Unwind_Resume>
    consumerThread = new ConsumerSync(data+threadNum);
    80002608:	00050493          	mv	s1,a0
    8000260c:	000b0513          	mv	a0,s6
    80002610:	00003097          	auipc	ra,0x3
    80002614:	70c080e7          	jalr	1804(ra) # 80005d1c <_ZdlPv>
    80002618:	00048513          	mv	a0,s1
    8000261c:	0000a097          	auipc	ra,0xa
    80002620:	4cc080e7          	jalr	1228(ra) # 8000cae8 <_Unwind_Resume>
            threads[i] = new ProducerSync(data+i);
    80002624:	00050493          	mv	s1,a0
    80002628:	000c8513          	mv	a0,s9
    8000262c:	00003097          	auipc	ra,0x3
    80002630:	6f0080e7          	jalr	1776(ra) # 80005d1c <_ZdlPv>
    80002634:	00048513          	mv	a0,s1
    80002638:	0000a097          	auipc	ra,0xa
    8000263c:	4b0080e7          	jalr	1200(ra) # 8000cae8 <_Unwind_Resume>
            threads[i] = new ProducerKeyboard(data+i);
    80002640:	00050493          	mv	s1,a0
    80002644:	000c8513          	mv	a0,s9
    80002648:	00003097          	auipc	ra,0x3
    8000264c:	6d4080e7          	jalr	1748(ra) # 80005d1c <_ZdlPv>
    80002650:	00048513          	mv	a0,s1
    80002654:	0000a097          	auipc	ra,0xa
    80002658:	494080e7          	jalr	1172(ra) # 8000cae8 <_Unwind_Resume>

000000008000265c <_ZN12ConsumerSyncD1Ev>:
class ConsumerSync:public Thread {
    8000265c:	ff010113          	addi	sp,sp,-16
    80002660:	00113423          	sd	ra,8(sp)
    80002664:	00813023          	sd	s0,0(sp)
    80002668:	01010413          	addi	s0,sp,16
    8000266c:	00007797          	auipc	a5,0x7
    80002670:	b8c78793          	addi	a5,a5,-1140 # 800091f8 <_ZTV12ConsumerSync+0x10>
    80002674:	00f53023          	sd	a5,0(a0)
    80002678:	00003097          	auipc	ra,0x3
    8000267c:	5cc080e7          	jalr	1484(ra) # 80005c44 <_ZN6ThreadD1Ev>
    80002680:	00813083          	ld	ra,8(sp)
    80002684:	00013403          	ld	s0,0(sp)
    80002688:	01010113          	addi	sp,sp,16
    8000268c:	00008067          	ret

0000000080002690 <_ZN12ConsumerSyncD0Ev>:
    80002690:	fe010113          	addi	sp,sp,-32
    80002694:	00113c23          	sd	ra,24(sp)
    80002698:	00813823          	sd	s0,16(sp)
    8000269c:	00913423          	sd	s1,8(sp)
    800026a0:	02010413          	addi	s0,sp,32
    800026a4:	00050493          	mv	s1,a0
    800026a8:	00007797          	auipc	a5,0x7
    800026ac:	b5078793          	addi	a5,a5,-1200 # 800091f8 <_ZTV12ConsumerSync+0x10>
    800026b0:	00f53023          	sd	a5,0(a0)
    800026b4:	00003097          	auipc	ra,0x3
    800026b8:	590080e7          	jalr	1424(ra) # 80005c44 <_ZN6ThreadD1Ev>
    800026bc:	00048513          	mv	a0,s1
    800026c0:	00003097          	auipc	ra,0x3
    800026c4:	65c080e7          	jalr	1628(ra) # 80005d1c <_ZdlPv>
    800026c8:	01813083          	ld	ra,24(sp)
    800026cc:	01013403          	ld	s0,16(sp)
    800026d0:	00813483          	ld	s1,8(sp)
    800026d4:	02010113          	addi	sp,sp,32
    800026d8:	00008067          	ret

00000000800026dc <_ZN12ProducerSyncD1Ev>:
class ProducerSync:public Thread {
    800026dc:	ff010113          	addi	sp,sp,-16
    800026e0:	00113423          	sd	ra,8(sp)
    800026e4:	00813023          	sd	s0,0(sp)
    800026e8:	01010413          	addi	s0,sp,16
    800026ec:	00007797          	auipc	a5,0x7
    800026f0:	ae478793          	addi	a5,a5,-1308 # 800091d0 <_ZTV12ProducerSync+0x10>
    800026f4:	00f53023          	sd	a5,0(a0)
    800026f8:	00003097          	auipc	ra,0x3
    800026fc:	54c080e7          	jalr	1356(ra) # 80005c44 <_ZN6ThreadD1Ev>
    80002700:	00813083          	ld	ra,8(sp)
    80002704:	00013403          	ld	s0,0(sp)
    80002708:	01010113          	addi	sp,sp,16
    8000270c:	00008067          	ret

0000000080002710 <_ZN12ProducerSyncD0Ev>:
    80002710:	fe010113          	addi	sp,sp,-32
    80002714:	00113c23          	sd	ra,24(sp)
    80002718:	00813823          	sd	s0,16(sp)
    8000271c:	00913423          	sd	s1,8(sp)
    80002720:	02010413          	addi	s0,sp,32
    80002724:	00050493          	mv	s1,a0
    80002728:	00007797          	auipc	a5,0x7
    8000272c:	aa878793          	addi	a5,a5,-1368 # 800091d0 <_ZTV12ProducerSync+0x10>
    80002730:	00f53023          	sd	a5,0(a0)
    80002734:	00003097          	auipc	ra,0x3
    80002738:	510080e7          	jalr	1296(ra) # 80005c44 <_ZN6ThreadD1Ev>
    8000273c:	00048513          	mv	a0,s1
    80002740:	00003097          	auipc	ra,0x3
    80002744:	5dc080e7          	jalr	1500(ra) # 80005d1c <_ZdlPv>
    80002748:	01813083          	ld	ra,24(sp)
    8000274c:	01013403          	ld	s0,16(sp)
    80002750:	00813483          	ld	s1,8(sp)
    80002754:	02010113          	addi	sp,sp,32
    80002758:	00008067          	ret

000000008000275c <_ZN16ProducerKeyboardD1Ev>:
class ProducerKeyboard:public Thread {
    8000275c:	ff010113          	addi	sp,sp,-16
    80002760:	00113423          	sd	ra,8(sp)
    80002764:	00813023          	sd	s0,0(sp)
    80002768:	01010413          	addi	s0,sp,16
    8000276c:	00007797          	auipc	a5,0x7
    80002770:	a3c78793          	addi	a5,a5,-1476 # 800091a8 <_ZTV16ProducerKeyboard+0x10>
    80002774:	00f53023          	sd	a5,0(a0)
    80002778:	00003097          	auipc	ra,0x3
    8000277c:	4cc080e7          	jalr	1228(ra) # 80005c44 <_ZN6ThreadD1Ev>
    80002780:	00813083          	ld	ra,8(sp)
    80002784:	00013403          	ld	s0,0(sp)
    80002788:	01010113          	addi	sp,sp,16
    8000278c:	00008067          	ret

0000000080002790 <_ZN16ProducerKeyboardD0Ev>:
    80002790:	fe010113          	addi	sp,sp,-32
    80002794:	00113c23          	sd	ra,24(sp)
    80002798:	00813823          	sd	s0,16(sp)
    8000279c:	00913423          	sd	s1,8(sp)
    800027a0:	02010413          	addi	s0,sp,32
    800027a4:	00050493          	mv	s1,a0
    800027a8:	00007797          	auipc	a5,0x7
    800027ac:	a0078793          	addi	a5,a5,-1536 # 800091a8 <_ZTV16ProducerKeyboard+0x10>
    800027b0:	00f53023          	sd	a5,0(a0)
    800027b4:	00003097          	auipc	ra,0x3
    800027b8:	490080e7          	jalr	1168(ra) # 80005c44 <_ZN6ThreadD1Ev>
    800027bc:	00048513          	mv	a0,s1
    800027c0:	00003097          	auipc	ra,0x3
    800027c4:	55c080e7          	jalr	1372(ra) # 80005d1c <_ZdlPv>
    800027c8:	01813083          	ld	ra,24(sp)
    800027cc:	01013403          	ld	s0,16(sp)
    800027d0:	00813483          	ld	s1,8(sp)
    800027d4:	02010113          	addi	sp,sp,32
    800027d8:	00008067          	ret

00000000800027dc <_ZN16ProducerKeyboard3runEv>:
    void run() override {
    800027dc:	ff010113          	addi	sp,sp,-16
    800027e0:	00113423          	sd	ra,8(sp)
    800027e4:	00813023          	sd	s0,0(sp)
    800027e8:	01010413          	addi	s0,sp,16
        producerKeyboard(td);
    800027ec:	02053583          	ld	a1,32(a0)
    800027f0:	fffff097          	auipc	ra,0xfffff
    800027f4:	7f4080e7          	jalr	2036(ra) # 80001fe4 <_ZN16ProducerKeyboard16producerKeyboardEPv>
    }
    800027f8:	00813083          	ld	ra,8(sp)
    800027fc:	00013403          	ld	s0,0(sp)
    80002800:	01010113          	addi	sp,sp,16
    80002804:	00008067          	ret

0000000080002808 <_ZN12ProducerSync3runEv>:
    void run() override {
    80002808:	ff010113          	addi	sp,sp,-16
    8000280c:	00113423          	sd	ra,8(sp)
    80002810:	00813023          	sd	s0,0(sp)
    80002814:	01010413          	addi	s0,sp,16
        producer(td);
    80002818:	02053583          	ld	a1,32(a0)
    8000281c:	00000097          	auipc	ra,0x0
    80002820:	884080e7          	jalr	-1916(ra) # 800020a0 <_ZN12ProducerSync8producerEPv>
    }
    80002824:	00813083          	ld	ra,8(sp)
    80002828:	00013403          	ld	s0,0(sp)
    8000282c:	01010113          	addi	sp,sp,16
    80002830:	00008067          	ret

0000000080002834 <_ZN12ConsumerSync3runEv>:
    void run() override {
    80002834:	ff010113          	addi	sp,sp,-16
    80002838:	00113423          	sd	ra,8(sp)
    8000283c:	00813023          	sd	s0,0(sp)
    80002840:	01010413          	addi	s0,sp,16
        consumer(td);
    80002844:	02053583          	ld	a1,32(a0)
    80002848:	00000097          	auipc	ra,0x0
    8000284c:	8e8080e7          	jalr	-1816(ra) # 80002130 <_ZN12ConsumerSync8consumerEPv>
    }
    80002850:	00813083          	ld	ra,8(sp)
    80002854:	00013403          	ld	s0,0(sp)
    80002858:	01010113          	addi	sp,sp,16
    8000285c:	00008067          	ret

0000000080002860 <_ZL16producerKeyboardPv>:
    sem_t wait;
};

static volatile int threadEnd = 0;

static void producerKeyboard(void *arg) {
    80002860:	fe010113          	addi	sp,sp,-32
    80002864:	00113c23          	sd	ra,24(sp)
    80002868:	00813823          	sd	s0,16(sp)
    8000286c:	00913423          	sd	s1,8(sp)
    80002870:	01213023          	sd	s2,0(sp)
    80002874:	02010413          	addi	s0,sp,32
    80002878:	00050493          	mv	s1,a0
    struct thread_data *data = (struct thread_data *) arg;

    int key;
    int i = 0;
    8000287c:	00000913          	li	s2,0
    while ((key = getc()) != 0x1b) {
    80002880:	00003097          	auipc	ra,0x3
    80002884:	348080e7          	jalr	840(ra) # 80005bc8 <_Z4getcv>
    80002888:	0005059b          	sext.w	a1,a0
    8000288c:	01b00793          	li	a5,27
    80002890:	02f58e63          	beq	a1,a5,800028cc <_ZL16producerKeyboardPv+0x6c>
        data->buffer->put(key);
    80002894:	0084b503          	ld	a0,8(s1)
    80002898:	fffff097          	auipc	ra,0xfffff
    8000289c:	954080e7          	jalr	-1708(ra) # 800011ec <_ZN6Buffer3putEi>
        i++;
    800028a0:	0019071b          	addiw	a4,s2,1
    800028a4:	0007091b          	sext.w	s2,a4

        if (i % (10 * data->id) == 0) {
    800028a8:	0004a683          	lw	a3,0(s1)
    800028ac:	0026979b          	slliw	a5,a3,0x2
    800028b0:	00d787bb          	addw	a5,a5,a3
    800028b4:	0017979b          	slliw	a5,a5,0x1
    800028b8:	02f767bb          	remw	a5,a4,a5
    800028bc:	fc0792e3          	bnez	a5,80002880 <_ZL16producerKeyboardPv+0x20>
            thread_dispatch();
    800028c0:	00003097          	auipc	ra,0x3
    800028c4:	204080e7          	jalr	516(ra) # 80005ac4 <_Z15thread_dispatchv>
    800028c8:	fb9ff06f          	j	80002880 <_ZL16producerKeyboardPv+0x20>
        }
    }

    threadEnd = 1;
    800028cc:	00100793          	li	a5,1
    800028d0:	00009717          	auipc	a4,0x9
    800028d4:	08f72823          	sw	a5,144(a4) # 8000b960 <_ZL9threadEnd>
    data->buffer->put('!');
    800028d8:	02100593          	li	a1,33
    800028dc:	0084b503          	ld	a0,8(s1)
    800028e0:	fffff097          	auipc	ra,0xfffff
    800028e4:	90c080e7          	jalr	-1780(ra) # 800011ec <_ZN6Buffer3putEi>

    sem_signal(data->wait);
    800028e8:	0104b503          	ld	a0,16(s1)
    800028ec:	00003097          	auipc	ra,0x3
    800028f0:	290080e7          	jalr	656(ra) # 80005b7c <_Z10sem_signalP4_sem>
}
    800028f4:	01813083          	ld	ra,24(sp)
    800028f8:	01013403          	ld	s0,16(sp)
    800028fc:	00813483          	ld	s1,8(sp)
    80002900:	00013903          	ld	s2,0(sp)
    80002904:	02010113          	addi	sp,sp,32
    80002908:	00008067          	ret

000000008000290c <_ZL8producerPv>:

static void producer(void *arg) {
    8000290c:	fe010113          	addi	sp,sp,-32
    80002910:	00113c23          	sd	ra,24(sp)
    80002914:	00813823          	sd	s0,16(sp)
    80002918:	00913423          	sd	s1,8(sp)
    8000291c:	01213023          	sd	s2,0(sp)
    80002920:	02010413          	addi	s0,sp,32
    80002924:	00050493          	mv	s1,a0
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    80002928:	00000913          	li	s2,0
    while (!threadEnd) {
    8000292c:	00009797          	auipc	a5,0x9
    80002930:	0347a783          	lw	a5,52(a5) # 8000b960 <_ZL9threadEnd>
    80002934:	04079263          	bnez	a5,80002978 <_ZL8producerPv+0x6c>
        data->buffer->put(data->id + '0');
    80002938:	0004a583          	lw	a1,0(s1)
    8000293c:	0305859b          	addiw	a1,a1,48
    80002940:	0084b503          	ld	a0,8(s1)
    80002944:	fffff097          	auipc	ra,0xfffff
    80002948:	8a8080e7          	jalr	-1880(ra) # 800011ec <_ZN6Buffer3putEi>
        i++;
    8000294c:	0019071b          	addiw	a4,s2,1
    80002950:	0007091b          	sext.w	s2,a4

        if (i % (10 * data->id) == 0) {
    80002954:	0004a683          	lw	a3,0(s1)
    80002958:	0026979b          	slliw	a5,a3,0x2
    8000295c:	00d787bb          	addw	a5,a5,a3
    80002960:	0017979b          	slliw	a5,a5,0x1
    80002964:	02f767bb          	remw	a5,a4,a5
    80002968:	fc0792e3          	bnez	a5,8000292c <_ZL8producerPv+0x20>
            thread_dispatch();
    8000296c:	00003097          	auipc	ra,0x3
    80002970:	158080e7          	jalr	344(ra) # 80005ac4 <_Z15thread_dispatchv>
    80002974:	fb9ff06f          	j	8000292c <_ZL8producerPv+0x20>
        }
    }

    sem_signal(data->wait);
    80002978:	0104b503          	ld	a0,16(s1)
    8000297c:	00003097          	auipc	ra,0x3
    80002980:	200080e7          	jalr	512(ra) # 80005b7c <_Z10sem_signalP4_sem>
}
    80002984:	01813083          	ld	ra,24(sp)
    80002988:	01013403          	ld	s0,16(sp)
    8000298c:	00813483          	ld	s1,8(sp)
    80002990:	00013903          	ld	s2,0(sp)
    80002994:	02010113          	addi	sp,sp,32
    80002998:	00008067          	ret

000000008000299c <_ZL8consumerPv>:

static void consumer(void *arg) {
    8000299c:	fd010113          	addi	sp,sp,-48
    800029a0:	02113423          	sd	ra,40(sp)
    800029a4:	02813023          	sd	s0,32(sp)
    800029a8:	00913c23          	sd	s1,24(sp)
    800029ac:	01213823          	sd	s2,16(sp)
    800029b0:	01313423          	sd	s3,8(sp)
    800029b4:	03010413          	addi	s0,sp,48
    800029b8:	00050913          	mv	s2,a0
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    800029bc:	00000993          	li	s3,0
    while (!threadEnd) {
    800029c0:	00009797          	auipc	a5,0x9
    800029c4:	fa07a783          	lw	a5,-96(a5) # 8000b960 <_ZL9threadEnd>
    800029c8:	06079c63          	bnez	a5,80002a40 <_ZL8consumerPv+0xa4>
        int key = data->buffer->get();
    800029cc:	00893503          	ld	a0,8(s2)
    800029d0:	fffff097          	auipc	ra,0xfffff
    800029d4:	8ac080e7          	jalr	-1876(ra) # 8000127c <_ZN6Buffer3getEv>
        i++;
    800029d8:	0019849b          	addiw	s1,s3,1
    800029dc:	0004899b          	sext.w	s3,s1

        putc(key);
    800029e0:	0ff57513          	andi	a0,a0,255
    800029e4:	00003097          	auipc	ra,0x3
    800029e8:	210080e7          	jalr	528(ra) # 80005bf4 <_Z4putcc>

        if (i % (5 * data->id) == 0) {
    800029ec:	00092703          	lw	a4,0(s2)
    800029f0:	0027179b          	slliw	a5,a4,0x2
    800029f4:	00e787bb          	addw	a5,a5,a4
    800029f8:	02f4e7bb          	remw	a5,s1,a5
    800029fc:	02078063          	beqz	a5,80002a1c <_ZL8consumerPv+0x80>
            thread_dispatch();
        }

        if (i % 80 == 0) {
    80002a00:	05000793          	li	a5,80
    80002a04:	02f4e4bb          	remw	s1,s1,a5
    80002a08:	fa049ce3          	bnez	s1,800029c0 <_ZL8consumerPv+0x24>
            putc('\n');
    80002a0c:	00a00513          	li	a0,10
    80002a10:	00003097          	auipc	ra,0x3
    80002a14:	1e4080e7          	jalr	484(ra) # 80005bf4 <_Z4putcc>
    80002a18:	fa9ff06f          	j	800029c0 <_ZL8consumerPv+0x24>
            thread_dispatch();
    80002a1c:	00003097          	auipc	ra,0x3
    80002a20:	0a8080e7          	jalr	168(ra) # 80005ac4 <_Z15thread_dispatchv>
    80002a24:	fddff06f          	j	80002a00 <_ZL8consumerPv+0x64>
        }
    }

    while (data->buffer->getCnt() > 0) {
        int key = data->buffer->get();
    80002a28:	00893503          	ld	a0,8(s2)
    80002a2c:	fffff097          	auipc	ra,0xfffff
    80002a30:	850080e7          	jalr	-1968(ra) # 8000127c <_ZN6Buffer3getEv>
        putc(key);
    80002a34:	0ff57513          	andi	a0,a0,255
    80002a38:	00003097          	auipc	ra,0x3
    80002a3c:	1bc080e7          	jalr	444(ra) # 80005bf4 <_Z4putcc>
    while (data->buffer->getCnt() > 0) {
    80002a40:	00893503          	ld	a0,8(s2)
    80002a44:	fffff097          	auipc	ra,0xfffff
    80002a48:	8c4080e7          	jalr	-1852(ra) # 80001308 <_ZN6Buffer6getCntEv>
    80002a4c:	fca04ee3          	bgtz	a0,80002a28 <_ZL8consumerPv+0x8c>
    }

    sem_signal(data->wait);
    80002a50:	01093503          	ld	a0,16(s2)
    80002a54:	00003097          	auipc	ra,0x3
    80002a58:	128080e7          	jalr	296(ra) # 80005b7c <_Z10sem_signalP4_sem>
}
    80002a5c:	02813083          	ld	ra,40(sp)
    80002a60:	02013403          	ld	s0,32(sp)
    80002a64:	01813483          	ld	s1,24(sp)
    80002a68:	01013903          	ld	s2,16(sp)
    80002a6c:	00813983          	ld	s3,8(sp)
    80002a70:	03010113          	addi	sp,sp,48
    80002a74:	00008067          	ret

0000000080002a78 <_Z22producerConsumer_C_APIv>:

void producerConsumer_C_API() {
    80002a78:	f9010113          	addi	sp,sp,-112
    80002a7c:	06113423          	sd	ra,104(sp)
    80002a80:	06813023          	sd	s0,96(sp)
    80002a84:	04913c23          	sd	s1,88(sp)
    80002a88:	05213823          	sd	s2,80(sp)
    80002a8c:	05313423          	sd	s3,72(sp)
    80002a90:	05413023          	sd	s4,64(sp)
    80002a94:	03513c23          	sd	s5,56(sp)
    80002a98:	03613823          	sd	s6,48(sp)
    80002a9c:	07010413          	addi	s0,sp,112
        sem_wait(waitForAll);
    }

    sem_close(waitForAll);

    delete buffer;
    80002aa0:	00010b13          	mv	s6,sp
    printString("Unesite broj proizvodjaca?\n");
    80002aa4:	00006517          	auipc	a0,0x6
    80002aa8:	59450513          	addi	a0,a0,1428 # 80009038 <CONSOLE_STATUS+0x28>
    80002aac:	00000097          	auipc	ra,0x0
    80002ab0:	750080e7          	jalr	1872(ra) # 800031fc <_Z11printStringPKc>
    getString(input, 30);
    80002ab4:	01e00593          	li	a1,30
    80002ab8:	fa040513          	addi	a0,s0,-96
    80002abc:	00000097          	auipc	ra,0x0
    80002ac0:	7c8080e7          	jalr	1992(ra) # 80003284 <_Z9getStringPci>
    threadNum = stringToInt(input);
    80002ac4:	fa040513          	addi	a0,s0,-96
    80002ac8:	00001097          	auipc	ra,0x1
    80002acc:	894080e7          	jalr	-1900(ra) # 8000335c <_Z11stringToIntPKc>
    80002ad0:	00050913          	mv	s2,a0
    printString("Unesite velicinu bafera?\n");
    80002ad4:	00006517          	auipc	a0,0x6
    80002ad8:	58450513          	addi	a0,a0,1412 # 80009058 <CONSOLE_STATUS+0x48>
    80002adc:	00000097          	auipc	ra,0x0
    80002ae0:	720080e7          	jalr	1824(ra) # 800031fc <_Z11printStringPKc>
    getString(input, 30);
    80002ae4:	01e00593          	li	a1,30
    80002ae8:	fa040513          	addi	a0,s0,-96
    80002aec:	00000097          	auipc	ra,0x0
    80002af0:	798080e7          	jalr	1944(ra) # 80003284 <_Z9getStringPci>
    n = stringToInt(input);
    80002af4:	fa040513          	addi	a0,s0,-96
    80002af8:	00001097          	auipc	ra,0x1
    80002afc:	864080e7          	jalr	-1948(ra) # 8000335c <_Z11stringToIntPKc>
    80002b00:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca "); printInt(threadNum);
    80002b04:	00006517          	auipc	a0,0x6
    80002b08:	57450513          	addi	a0,a0,1396 # 80009078 <CONSOLE_STATUS+0x68>
    80002b0c:	00000097          	auipc	ra,0x0
    80002b10:	6f0080e7          	jalr	1776(ra) # 800031fc <_Z11printStringPKc>
    80002b14:	00000613          	li	a2,0
    80002b18:	00a00593          	li	a1,10
    80002b1c:	00090513          	mv	a0,s2
    80002b20:	00001097          	auipc	ra,0x1
    80002b24:	88c080e7          	jalr	-1908(ra) # 800033ac <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    80002b28:	00006517          	auipc	a0,0x6
    80002b2c:	56850513          	addi	a0,a0,1384 # 80009090 <CONSOLE_STATUS+0x80>
    80002b30:	00000097          	auipc	ra,0x0
    80002b34:	6cc080e7          	jalr	1740(ra) # 800031fc <_Z11printStringPKc>
    80002b38:	00000613          	li	a2,0
    80002b3c:	00a00593          	li	a1,10
    80002b40:	00048513          	mv	a0,s1
    80002b44:	00001097          	auipc	ra,0x1
    80002b48:	868080e7          	jalr	-1944(ra) # 800033ac <_Z8printIntiii>
    printString(".\n");
    80002b4c:	00006517          	auipc	a0,0x6
    80002b50:	55c50513          	addi	a0,a0,1372 # 800090a8 <CONSOLE_STATUS+0x98>
    80002b54:	00000097          	auipc	ra,0x0
    80002b58:	6a8080e7          	jalr	1704(ra) # 800031fc <_Z11printStringPKc>
    if(threadNum > n) {
    80002b5c:	0324c463          	blt	s1,s2,80002b84 <_Z22producerConsumer_C_APIv+0x10c>
    } else if (threadNum < 1) {
    80002b60:	03205c63          	blez	s2,80002b98 <_Z22producerConsumer_C_APIv+0x120>
    Buffer *buffer = new Buffer(n);
    80002b64:	03800513          	li	a0,56
    80002b68:	00003097          	auipc	ra,0x3
    80002b6c:	164080e7          	jalr	356(ra) # 80005ccc <_Znwm>
    80002b70:	00050a13          	mv	s4,a0
    80002b74:	00048593          	mv	a1,s1
    80002b78:	ffffe097          	auipc	ra,0xffffe
    80002b7c:	5d8080e7          	jalr	1496(ra) # 80001150 <_ZN6BufferC1Ei>
    80002b80:	0300006f          	j	80002bb0 <_Z22producerConsumer_C_APIv+0x138>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80002b84:	00006517          	auipc	a0,0x6
    80002b88:	52c50513          	addi	a0,a0,1324 # 800090b0 <CONSOLE_STATUS+0xa0>
    80002b8c:	00000097          	auipc	ra,0x0
    80002b90:	670080e7          	jalr	1648(ra) # 800031fc <_Z11printStringPKc>
        return;
    80002b94:	0140006f          	j	80002ba8 <_Z22producerConsumer_C_APIv+0x130>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80002b98:	00006517          	auipc	a0,0x6
    80002b9c:	55850513          	addi	a0,a0,1368 # 800090f0 <CONSOLE_STATUS+0xe0>
    80002ba0:	00000097          	auipc	ra,0x0
    80002ba4:	65c080e7          	jalr	1628(ra) # 800031fc <_Z11printStringPKc>
        return;
    80002ba8:	000b0113          	mv	sp,s6
    80002bac:	1500006f          	j	80002cfc <_Z22producerConsumer_C_APIv+0x284>
    sem_open(&waitForAll, 0);
    80002bb0:	00000593          	li	a1,0
    80002bb4:	00009517          	auipc	a0,0x9
    80002bb8:	db450513          	addi	a0,a0,-588 # 8000b968 <_ZL10waitForAll>
    80002bbc:	00003097          	auipc	ra,0x3
    80002bc0:	f2c080e7          	jalr	-212(ra) # 80005ae8 <_Z8sem_openPP4_semj>
    thread_t threads[threadNum];
    80002bc4:	00391793          	slli	a5,s2,0x3
    80002bc8:	00f78793          	addi	a5,a5,15
    80002bcc:	ff07f793          	andi	a5,a5,-16
    80002bd0:	40f10133          	sub	sp,sp,a5
    80002bd4:	00010a93          	mv	s5,sp
    struct thread_data data[threadNum + 1];
    80002bd8:	0019071b          	addiw	a4,s2,1
    80002bdc:	00171793          	slli	a5,a4,0x1
    80002be0:	00e787b3          	add	a5,a5,a4
    80002be4:	00379793          	slli	a5,a5,0x3
    80002be8:	00f78793          	addi	a5,a5,15
    80002bec:	ff07f793          	andi	a5,a5,-16
    80002bf0:	40f10133          	sub	sp,sp,a5
    80002bf4:	00010993          	mv	s3,sp
    data[threadNum].id = threadNum;
    80002bf8:	00191613          	slli	a2,s2,0x1
    80002bfc:	012607b3          	add	a5,a2,s2
    80002c00:	00379793          	slli	a5,a5,0x3
    80002c04:	00f987b3          	add	a5,s3,a5
    80002c08:	0127a023          	sw	s2,0(a5)
    data[threadNum].buffer = buffer;
    80002c0c:	0147b423          	sd	s4,8(a5)
    data[threadNum].wait = waitForAll;
    80002c10:	00009717          	auipc	a4,0x9
    80002c14:	d5873703          	ld	a4,-680(a4) # 8000b968 <_ZL10waitForAll>
    80002c18:	00e7b823          	sd	a4,16(a5)
    thread_create(&consumerThread, consumer, data + threadNum);
    80002c1c:	00078613          	mv	a2,a5
    80002c20:	00000597          	auipc	a1,0x0
    80002c24:	d7c58593          	addi	a1,a1,-644 # 8000299c <_ZL8consumerPv>
    80002c28:	f9840513          	addi	a0,s0,-104
    80002c2c:	00003097          	auipc	ra,0x3
    80002c30:	dec080e7          	jalr	-532(ra) # 80005a18 <_Z13thread_createPP7_threadPFvPvES2_>
    for (int i = 0; i < threadNum; i++) {
    80002c34:	00000493          	li	s1,0
    80002c38:	0280006f          	j	80002c60 <_Z22producerConsumer_C_APIv+0x1e8>
        thread_create(threads + i,
    80002c3c:	00000597          	auipc	a1,0x0
    80002c40:	c2458593          	addi	a1,a1,-988 # 80002860 <_ZL16producerKeyboardPv>
                      data + i);
    80002c44:	00179613          	slli	a2,a5,0x1
    80002c48:	00f60633          	add	a2,a2,a5
    80002c4c:	00361613          	slli	a2,a2,0x3
        thread_create(threads + i,
    80002c50:	00c98633          	add	a2,s3,a2
    80002c54:	00003097          	auipc	ra,0x3
    80002c58:	dc4080e7          	jalr	-572(ra) # 80005a18 <_Z13thread_createPP7_threadPFvPvES2_>
    for (int i = 0; i < threadNum; i++) {
    80002c5c:	0014849b          	addiw	s1,s1,1
    80002c60:	0524d263          	bge	s1,s2,80002ca4 <_Z22producerConsumer_C_APIv+0x22c>
        data[i].id = i;
    80002c64:	00149793          	slli	a5,s1,0x1
    80002c68:	009787b3          	add	a5,a5,s1
    80002c6c:	00379793          	slli	a5,a5,0x3
    80002c70:	00f987b3          	add	a5,s3,a5
    80002c74:	0097a023          	sw	s1,0(a5)
        data[i].buffer = buffer;
    80002c78:	0147b423          	sd	s4,8(a5)
        data[i].wait = waitForAll;
    80002c7c:	00009717          	auipc	a4,0x9
    80002c80:	cec73703          	ld	a4,-788(a4) # 8000b968 <_ZL10waitForAll>
    80002c84:	00e7b823          	sd	a4,16(a5)
        thread_create(threads + i,
    80002c88:	00048793          	mv	a5,s1
    80002c8c:	00349513          	slli	a0,s1,0x3
    80002c90:	00aa8533          	add	a0,s5,a0
    80002c94:	fa9054e3          	blez	s1,80002c3c <_Z22producerConsumer_C_APIv+0x1c4>
    80002c98:	00000597          	auipc	a1,0x0
    80002c9c:	c7458593          	addi	a1,a1,-908 # 8000290c <_ZL8producerPv>
    80002ca0:	fa5ff06f          	j	80002c44 <_Z22producerConsumer_C_APIv+0x1cc>
    thread_dispatch();
    80002ca4:	00003097          	auipc	ra,0x3
    80002ca8:	e20080e7          	jalr	-480(ra) # 80005ac4 <_Z15thread_dispatchv>
    for (int i = 0; i <= threadNum; i++) {
    80002cac:	00000493          	li	s1,0
    80002cb0:	0180006f          	j	80002cc8 <_Z22producerConsumer_C_APIv+0x250>
        sem_wait(waitForAll);
    80002cb4:	00009517          	auipc	a0,0x9
    80002cb8:	cb453503          	ld	a0,-844(a0) # 8000b968 <_ZL10waitForAll>
    80002cbc:	00003097          	auipc	ra,0x3
    80002cc0:	e90080e7          	jalr	-368(ra) # 80005b4c <_Z8sem_waitP4_sem>
    for (int i = 0; i <= threadNum; i++) {
    80002cc4:	0014849b          	addiw	s1,s1,1
    80002cc8:	fe9956e3          	bge	s2,s1,80002cb4 <_Z22producerConsumer_C_APIv+0x23c>
    sem_close(waitForAll);
    80002ccc:	00009517          	auipc	a0,0x9
    80002cd0:	c9c53503          	ld	a0,-868(a0) # 8000b968 <_ZL10waitForAll>
    80002cd4:	00003097          	auipc	ra,0x3
    80002cd8:	e48080e7          	jalr	-440(ra) # 80005b1c <_Z9sem_closeP4_sem>
    delete buffer;
    80002cdc:	000a0e63          	beqz	s4,80002cf8 <_Z22producerConsumer_C_APIv+0x280>
    80002ce0:	000a0513          	mv	a0,s4
    80002ce4:	ffffe097          	auipc	ra,0xffffe
    80002ce8:	6ac080e7          	jalr	1708(ra) # 80001390 <_ZN6BufferD1Ev>
    80002cec:	000a0513          	mv	a0,s4
    80002cf0:	00003097          	auipc	ra,0x3
    80002cf4:	02c080e7          	jalr	44(ra) # 80005d1c <_ZdlPv>
    80002cf8:	000b0113          	mv	sp,s6

}
    80002cfc:	f9040113          	addi	sp,s0,-112
    80002d00:	06813083          	ld	ra,104(sp)
    80002d04:	06013403          	ld	s0,96(sp)
    80002d08:	05813483          	ld	s1,88(sp)
    80002d0c:	05013903          	ld	s2,80(sp)
    80002d10:	04813983          	ld	s3,72(sp)
    80002d14:	04013a03          	ld	s4,64(sp)
    80002d18:	03813a83          	ld	s5,56(sp)
    80002d1c:	03013b03          	ld	s6,48(sp)
    80002d20:	07010113          	addi	sp,sp,112
    80002d24:	00008067          	ret
    Buffer *buffer = new Buffer(n);
    80002d28:	00050493          	mv	s1,a0
    80002d2c:	000a0513          	mv	a0,s4
    80002d30:	00003097          	auipc	ra,0x3
    80002d34:	fec080e7          	jalr	-20(ra) # 80005d1c <_ZdlPv>
    80002d38:	00048513          	mv	a0,s1
    80002d3c:	0000a097          	auipc	ra,0xa
    80002d40:	dac080e7          	jalr	-596(ra) # 8000cae8 <_Unwind_Resume>

0000000080002d44 <_Z16thread_join_testv>:
            }
            printString("Thread C ended!\n");
        }
};

void thread_join_test(){
    80002d44:	fe010113          	addi	sp,sp,-32
    80002d48:	00113c23          	sd	ra,24(sp)
    80002d4c:	00813823          	sd	s0,16(sp)
    80002d50:	00913423          	sd	s1,8(sp)
    80002d54:	01213023          	sd	s2,0(sp)
    80002d58:	02010413          	addi	s0,sp,32

    threads[0] = new A();
    80002d5c:	02000513          	li	a0,32
    80002d60:	00003097          	auipc	ra,0x3
    80002d64:	f6c080e7          	jalr	-148(ra) # 80005ccc <_Znwm>
    80002d68:	00050493          	mv	s1,a0
    80002d6c:	00053023          	sd	zero,0(a0)
    80002d70:	00053423          	sd	zero,8(a0)
    80002d74:	00053823          	sd	zero,16(a0)
    80002d78:	00053c23          	sd	zero,24(a0)
class A: public Thread {
    80002d7c:	00003097          	auipc	ra,0x3
    80002d80:	0a0080e7          	jalr	160(ra) # 80005e1c <_ZN6ThreadC1Ev>
    80002d84:	00006797          	auipc	a5,0x6
    80002d88:	55c78793          	addi	a5,a5,1372 # 800092e0 <_ZTV1A+0x10>
    80002d8c:	00f4b023          	sd	a5,0(s1)
    threads[0] = new A();
    80002d90:	00009797          	auipc	a5,0x9
    80002d94:	c697b023          	sd	s1,-928(a5) # 8000b9f0 <threads>
    threads[1] = new B();
    80002d98:	02000513          	li	a0,32
    80002d9c:	00003097          	auipc	ra,0x3
    80002da0:	f30080e7          	jalr	-208(ra) # 80005ccc <_Znwm>
    80002da4:	00050493          	mv	s1,a0
    80002da8:	00053023          	sd	zero,0(a0)
    80002dac:	00053423          	sd	zero,8(a0)
    80002db0:	00053823          	sd	zero,16(a0)
    80002db4:	00053c23          	sd	zero,24(a0)
class B: public Thread {
    80002db8:	00003097          	auipc	ra,0x3
    80002dbc:	064080e7          	jalr	100(ra) # 80005e1c <_ZN6ThreadC1Ev>
    80002dc0:	00006797          	auipc	a5,0x6
    80002dc4:	54878793          	addi	a5,a5,1352 # 80009308 <_ZTV1B+0x10>
    80002dc8:	00f4b023          	sd	a5,0(s1)
    threads[1] = new B();
    80002dcc:	00009797          	auipc	a5,0x9
    80002dd0:	c297b623          	sd	s1,-980(a5) # 8000b9f8 <threads+0x8>
    threads[2] = new C();
    80002dd4:	02000513          	li	a0,32
    80002dd8:	00003097          	auipc	ra,0x3
    80002ddc:	ef4080e7          	jalr	-268(ra) # 80005ccc <_Znwm>
    80002de0:	00050493          	mv	s1,a0
    80002de4:	00053023          	sd	zero,0(a0)
    80002de8:	00053423          	sd	zero,8(a0)
    80002dec:	00053823          	sd	zero,16(a0)
    80002df0:	00053c23          	sd	zero,24(a0)
class C: public Thread {
    80002df4:	00003097          	auipc	ra,0x3
    80002df8:	028080e7          	jalr	40(ra) # 80005e1c <_ZN6ThreadC1Ev>
    80002dfc:	00006797          	auipc	a5,0x6
    80002e00:	53478793          	addi	a5,a5,1332 # 80009330 <_ZTV1C+0x10>
    80002e04:	00f4b023          	sd	a5,0(s1)
    threads[2] = new C();
    80002e08:	00009797          	auipc	a5,0x9
    80002e0c:	be97bc23          	sd	s1,-1032(a5) # 8000ba00 <threads+0x10>

    for (int i = 0; i < 3; i++) threads[i]->start();
    80002e10:	00000493          	li	s1,0
    80002e14:	0240006f          	j	80002e38 <_Z16thread_join_testv+0xf4>
    80002e18:	00349713          	slli	a4,s1,0x3
    80002e1c:	00009797          	auipc	a5,0x9
    80002e20:	bd478793          	addi	a5,a5,-1068 # 8000b9f0 <threads>
    80002e24:	00e787b3          	add	a5,a5,a4
    80002e28:	0007b503          	ld	a0,0(a5)
    80002e2c:	00003097          	auipc	ra,0x3
    80002e30:	028080e7          	jalr	40(ra) # 80005e54 <_ZN6Thread5startEv>
    80002e34:	0014849b          	addiw	s1,s1,1
    80002e38:	00200793          	li	a5,2
    80002e3c:	fc97dee3          	bge	a5,s1,80002e18 <_Z16thread_join_testv+0xd4>

    // C se završava prva, A i B je čekaju.
    // Kad se A završi, znači i C i B su već gotove.
    threads[0]->join();
    80002e40:	00009517          	auipc	a0,0x9
    80002e44:	bb053503          	ld	a0,-1104(a0) # 8000b9f0 <threads>
    80002e48:	00003097          	auipc	ra,0x3
    80002e4c:	084080e7          	jalr	132(ra) # 80005ecc <_ZN6Thread4joinEv>

    printString("All threads finished!\n");
    80002e50:	00006517          	auipc	a0,0x6
    80002e54:	46850513          	addi	a0,a0,1128 # 800092b8 <_ZTV12ConsumerSync+0xd0>
    80002e58:	00000097          	auipc	ra,0x0
    80002e5c:	3a4080e7          	jalr	932(ra) # 800031fc <_Z11printStringPKc>
}
    80002e60:	01813083          	ld	ra,24(sp)
    80002e64:	01013403          	ld	s0,16(sp)
    80002e68:	00813483          	ld	s1,8(sp)
    80002e6c:	00013903          	ld	s2,0(sp)
    80002e70:	02010113          	addi	sp,sp,32
    80002e74:	00008067          	ret
    threads[0] = new A();
    80002e78:	00050913          	mv	s2,a0
    80002e7c:	00048513          	mv	a0,s1
    80002e80:	00003097          	auipc	ra,0x3
    80002e84:	e9c080e7          	jalr	-356(ra) # 80005d1c <_ZdlPv>
    80002e88:	00090513          	mv	a0,s2
    80002e8c:	0000a097          	auipc	ra,0xa
    80002e90:	c5c080e7          	jalr	-932(ra) # 8000cae8 <_Unwind_Resume>
    threads[1] = new B();
    80002e94:	00050913          	mv	s2,a0
    80002e98:	00048513          	mv	a0,s1
    80002e9c:	00003097          	auipc	ra,0x3
    80002ea0:	e80080e7          	jalr	-384(ra) # 80005d1c <_ZdlPv>
    80002ea4:	00090513          	mv	a0,s2
    80002ea8:	0000a097          	auipc	ra,0xa
    80002eac:	c40080e7          	jalr	-960(ra) # 8000cae8 <_Unwind_Resume>
    threads[2] = new C();
    80002eb0:	00050913          	mv	s2,a0
    80002eb4:	00048513          	mv	a0,s1
    80002eb8:	00003097          	auipc	ra,0x3
    80002ebc:	e64080e7          	jalr	-412(ra) # 80005d1c <_ZdlPv>
    80002ec0:	00090513          	mv	a0,s2
    80002ec4:	0000a097          	auipc	ra,0xa
    80002ec8:	c24080e7          	jalr	-988(ra) # 8000cae8 <_Unwind_Resume>

0000000080002ecc <_ZN1AD1Ev>:
class A: public Thread {
    80002ecc:	ff010113          	addi	sp,sp,-16
    80002ed0:	00113423          	sd	ra,8(sp)
    80002ed4:	00813023          	sd	s0,0(sp)
    80002ed8:	01010413          	addi	s0,sp,16
    80002edc:	00006797          	auipc	a5,0x6
    80002ee0:	40478793          	addi	a5,a5,1028 # 800092e0 <_ZTV1A+0x10>
    80002ee4:	00f53023          	sd	a5,0(a0)
    80002ee8:	00003097          	auipc	ra,0x3
    80002eec:	d5c080e7          	jalr	-676(ra) # 80005c44 <_ZN6ThreadD1Ev>
    80002ef0:	00813083          	ld	ra,8(sp)
    80002ef4:	00013403          	ld	s0,0(sp)
    80002ef8:	01010113          	addi	sp,sp,16
    80002efc:	00008067          	ret

0000000080002f00 <_ZN1AD0Ev>:
    80002f00:	fe010113          	addi	sp,sp,-32
    80002f04:	00113c23          	sd	ra,24(sp)
    80002f08:	00813823          	sd	s0,16(sp)
    80002f0c:	00913423          	sd	s1,8(sp)
    80002f10:	02010413          	addi	s0,sp,32
    80002f14:	00050493          	mv	s1,a0
    80002f18:	00006797          	auipc	a5,0x6
    80002f1c:	3c878793          	addi	a5,a5,968 # 800092e0 <_ZTV1A+0x10>
    80002f20:	00f53023          	sd	a5,0(a0)
    80002f24:	00003097          	auipc	ra,0x3
    80002f28:	d20080e7          	jalr	-736(ra) # 80005c44 <_ZN6ThreadD1Ev>
    80002f2c:	00048513          	mv	a0,s1
    80002f30:	00003097          	auipc	ra,0x3
    80002f34:	dec080e7          	jalr	-532(ra) # 80005d1c <_ZdlPv>
    80002f38:	01813083          	ld	ra,24(sp)
    80002f3c:	01013403          	ld	s0,16(sp)
    80002f40:	00813483          	ld	s1,8(sp)
    80002f44:	02010113          	addi	sp,sp,32
    80002f48:	00008067          	ret

0000000080002f4c <_ZN1BD1Ev>:
class B: public Thread {
    80002f4c:	ff010113          	addi	sp,sp,-16
    80002f50:	00113423          	sd	ra,8(sp)
    80002f54:	00813023          	sd	s0,0(sp)
    80002f58:	01010413          	addi	s0,sp,16
    80002f5c:	00006797          	auipc	a5,0x6
    80002f60:	3ac78793          	addi	a5,a5,940 # 80009308 <_ZTV1B+0x10>
    80002f64:	00f53023          	sd	a5,0(a0)
    80002f68:	00003097          	auipc	ra,0x3
    80002f6c:	cdc080e7          	jalr	-804(ra) # 80005c44 <_ZN6ThreadD1Ev>
    80002f70:	00813083          	ld	ra,8(sp)
    80002f74:	00013403          	ld	s0,0(sp)
    80002f78:	01010113          	addi	sp,sp,16
    80002f7c:	00008067          	ret

0000000080002f80 <_ZN1BD0Ev>:
    80002f80:	fe010113          	addi	sp,sp,-32
    80002f84:	00113c23          	sd	ra,24(sp)
    80002f88:	00813823          	sd	s0,16(sp)
    80002f8c:	00913423          	sd	s1,8(sp)
    80002f90:	02010413          	addi	s0,sp,32
    80002f94:	00050493          	mv	s1,a0
    80002f98:	00006797          	auipc	a5,0x6
    80002f9c:	37078793          	addi	a5,a5,880 # 80009308 <_ZTV1B+0x10>
    80002fa0:	00f53023          	sd	a5,0(a0)
    80002fa4:	00003097          	auipc	ra,0x3
    80002fa8:	ca0080e7          	jalr	-864(ra) # 80005c44 <_ZN6ThreadD1Ev>
    80002fac:	00048513          	mv	a0,s1
    80002fb0:	00003097          	auipc	ra,0x3
    80002fb4:	d6c080e7          	jalr	-660(ra) # 80005d1c <_ZdlPv>
    80002fb8:	01813083          	ld	ra,24(sp)
    80002fbc:	01013403          	ld	s0,16(sp)
    80002fc0:	00813483          	ld	s1,8(sp)
    80002fc4:	02010113          	addi	sp,sp,32
    80002fc8:	00008067          	ret

0000000080002fcc <_ZN1CD1Ev>:
class C: public Thread {
    80002fcc:	ff010113          	addi	sp,sp,-16
    80002fd0:	00113423          	sd	ra,8(sp)
    80002fd4:	00813023          	sd	s0,0(sp)
    80002fd8:	01010413          	addi	s0,sp,16
    80002fdc:	00006797          	auipc	a5,0x6
    80002fe0:	35478793          	addi	a5,a5,852 # 80009330 <_ZTV1C+0x10>
    80002fe4:	00f53023          	sd	a5,0(a0)
    80002fe8:	00003097          	auipc	ra,0x3
    80002fec:	c5c080e7          	jalr	-932(ra) # 80005c44 <_ZN6ThreadD1Ev>
    80002ff0:	00813083          	ld	ra,8(sp)
    80002ff4:	00013403          	ld	s0,0(sp)
    80002ff8:	01010113          	addi	sp,sp,16
    80002ffc:	00008067          	ret

0000000080003000 <_ZN1CD0Ev>:
    80003000:	fe010113          	addi	sp,sp,-32
    80003004:	00113c23          	sd	ra,24(sp)
    80003008:	00813823          	sd	s0,16(sp)
    8000300c:	00913423          	sd	s1,8(sp)
    80003010:	02010413          	addi	s0,sp,32
    80003014:	00050493          	mv	s1,a0
    80003018:	00006797          	auipc	a5,0x6
    8000301c:	31878793          	addi	a5,a5,792 # 80009330 <_ZTV1C+0x10>
    80003020:	00f53023          	sd	a5,0(a0)
    80003024:	00003097          	auipc	ra,0x3
    80003028:	c20080e7          	jalr	-992(ra) # 80005c44 <_ZN6ThreadD1Ev>
    8000302c:	00048513          	mv	a0,s1
    80003030:	00003097          	auipc	ra,0x3
    80003034:	cec080e7          	jalr	-788(ra) # 80005d1c <_ZdlPv>
    80003038:	01813083          	ld	ra,24(sp)
    8000303c:	01013403          	ld	s0,16(sp)
    80003040:	00813483          	ld	s1,8(sp)
    80003044:	02010113          	addi	sp,sp,32
    80003048:	00008067          	ret

000000008000304c <_ZN1A3runEv>:
        virtual void run () override {
    8000304c:	fe010113          	addi	sp,sp,-32
    80003050:	00113c23          	sd	ra,24(sp)
    80003054:	00813823          	sd	s0,16(sp)
    80003058:	00913423          	sd	s1,8(sp)
    8000305c:	02010413          	addi	s0,sp,32
            printString("Thread A started!\n");
    80003060:	00006517          	auipc	a0,0x6
    80003064:	1b050513          	addi	a0,a0,432 # 80009210 <_ZTV12ConsumerSync+0x28>
    80003068:	00000097          	auipc	ra,0x0
    8000306c:	194080e7          	jalr	404(ra) # 800031fc <_Z11printStringPKc>
            threads[2]->join();
    80003070:	00009517          	auipc	a0,0x9
    80003074:	99053503          	ld	a0,-1648(a0) # 8000ba00 <threads+0x10>
    80003078:	00003097          	auipc	ra,0x3
    8000307c:	e54080e7          	jalr	-428(ra) # 80005ecc <_ZN6Thread4joinEv>
            printString("Thread A continued!\n");
    80003080:	00006517          	auipc	a0,0x6
    80003084:	1a850513          	addi	a0,a0,424 # 80009228 <_ZTV12ConsumerSync+0x40>
    80003088:	00000097          	auipc	ra,0x0
    8000308c:	174080e7          	jalr	372(ra) # 800031fc <_Z11printStringPKc>
            for(int i = 0; i < 10000; i++){
    80003090:	00000493          	li	s1,0
    80003094:	0200006f          	j	800030b4 <_ZN1A3runEv+0x68>
                for(int j = 0; j < 30000; j++){
    80003098:	0017071b          	addiw	a4,a4,1
    8000309c:	000077b7          	lui	a5,0x7
    800030a0:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800030a4:	fee7dae3          	bge	a5,a4,80003098 <_ZN1A3runEv+0x4c>
                thread_dispatch();
    800030a8:	00003097          	auipc	ra,0x3
    800030ac:	a1c080e7          	jalr	-1508(ra) # 80005ac4 <_Z15thread_dispatchv>
            for(int i = 0; i < 10000; i++){
    800030b0:	0014849b          	addiw	s1,s1,1
    800030b4:	000027b7          	lui	a5,0x2
    800030b8:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800030bc:	0097c663          	blt	a5,s1,800030c8 <_ZN1A3runEv+0x7c>
                for(int j = 0; j < 30000; j++){
    800030c0:	00000713          	li	a4,0
    800030c4:	fd9ff06f          	j	8000309c <_ZN1A3runEv+0x50>
            printString("Thread A ended!\n");
    800030c8:	00006517          	auipc	a0,0x6
    800030cc:	17850513          	addi	a0,a0,376 # 80009240 <_ZTV12ConsumerSync+0x58>
    800030d0:	00000097          	auipc	ra,0x0
    800030d4:	12c080e7          	jalr	300(ra) # 800031fc <_Z11printStringPKc>
        }
    800030d8:	01813083          	ld	ra,24(sp)
    800030dc:	01013403          	ld	s0,16(sp)
    800030e0:	00813483          	ld	s1,8(sp)
    800030e4:	02010113          	addi	sp,sp,32
    800030e8:	00008067          	ret

00000000800030ec <_ZN1B3runEv>:
        virtual void run () override {
    800030ec:	fe010113          	addi	sp,sp,-32
    800030f0:	00113c23          	sd	ra,24(sp)
    800030f4:	00813823          	sd	s0,16(sp)
    800030f8:	00913423          	sd	s1,8(sp)
    800030fc:	02010413          	addi	s0,sp,32
            printString("Thread B started!\n");
    80003100:	00006517          	auipc	a0,0x6
    80003104:	15850513          	addi	a0,a0,344 # 80009258 <_ZTV12ConsumerSync+0x70>
    80003108:	00000097          	auipc	ra,0x0
    8000310c:	0f4080e7          	jalr	244(ra) # 800031fc <_Z11printStringPKc>
            threads[2]->join();
    80003110:	00009517          	auipc	a0,0x9
    80003114:	8f053503          	ld	a0,-1808(a0) # 8000ba00 <threads+0x10>
    80003118:	00003097          	auipc	ra,0x3
    8000311c:	db4080e7          	jalr	-588(ra) # 80005ecc <_ZN6Thread4joinEv>
            for(int i = 0; i < 10000; i++){
    80003120:	00000493          	li	s1,0
    80003124:	0200006f          	j	80003144 <_ZN1B3runEv+0x58>
                for(int j = 0; j < 30000; j++){
    80003128:	0017071b          	addiw	a4,a4,1
    8000312c:	000077b7          	lui	a5,0x7
    80003130:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80003134:	fee7dae3          	bge	a5,a4,80003128 <_ZN1B3runEv+0x3c>
                thread_dispatch();
    80003138:	00003097          	auipc	ra,0x3
    8000313c:	98c080e7          	jalr	-1652(ra) # 80005ac4 <_Z15thread_dispatchv>
            for(int i = 0; i < 10000; i++){
    80003140:	0014849b          	addiw	s1,s1,1
    80003144:	000027b7          	lui	a5,0x2
    80003148:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    8000314c:	0097c663          	blt	a5,s1,80003158 <_ZN1B3runEv+0x6c>
                for(int j = 0; j < 30000; j++){
    80003150:	00000713          	li	a4,0
    80003154:	fd9ff06f          	j	8000312c <_ZN1B3runEv+0x40>
            printString("Thread B ended!\n");
    80003158:	00006517          	auipc	a0,0x6
    8000315c:	11850513          	addi	a0,a0,280 # 80009270 <_ZTV12ConsumerSync+0x88>
    80003160:	00000097          	auipc	ra,0x0
    80003164:	09c080e7          	jalr	156(ra) # 800031fc <_Z11printStringPKc>
        }
    80003168:	01813083          	ld	ra,24(sp)
    8000316c:	01013403          	ld	s0,16(sp)
    80003170:	00813483          	ld	s1,8(sp)
    80003174:	02010113          	addi	sp,sp,32
    80003178:	00008067          	ret

000000008000317c <_ZN1C3runEv>:
        virtual void run () override {
    8000317c:	fe010113          	addi	sp,sp,-32
    80003180:	00113c23          	sd	ra,24(sp)
    80003184:	00813823          	sd	s0,16(sp)
    80003188:	00913423          	sd	s1,8(sp)
    8000318c:	02010413          	addi	s0,sp,32
            printString("Thread C started!\n");
    80003190:	00006517          	auipc	a0,0x6
    80003194:	0f850513          	addi	a0,a0,248 # 80009288 <_ZTV12ConsumerSync+0xa0>
    80003198:	00000097          	auipc	ra,0x0
    8000319c:	064080e7          	jalr	100(ra) # 800031fc <_Z11printStringPKc>
            for(int i = 0; i < 10000; i++){
    800031a0:	00000493          	li	s1,0
    800031a4:	0200006f          	j	800031c4 <_ZN1C3runEv+0x48>
                for(int j = 0; j < 30000; j++){
    800031a8:	0017071b          	addiw	a4,a4,1
    800031ac:	000077b7          	lui	a5,0x7
    800031b0:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800031b4:	fee7dae3          	bge	a5,a4,800031a8 <_ZN1C3runEv+0x2c>
                thread_dispatch();
    800031b8:	00003097          	auipc	ra,0x3
    800031bc:	90c080e7          	jalr	-1780(ra) # 80005ac4 <_Z15thread_dispatchv>
            for(int i = 0; i < 10000; i++){
    800031c0:	0014849b          	addiw	s1,s1,1
    800031c4:	000027b7          	lui	a5,0x2
    800031c8:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800031cc:	0097c663          	blt	a5,s1,800031d8 <_ZN1C3runEv+0x5c>
                for(int j = 0; j < 30000; j++){
    800031d0:	00000713          	li	a4,0
    800031d4:	fd9ff06f          	j	800031ac <_ZN1C3runEv+0x30>
            printString("Thread C ended!\n");
    800031d8:	00006517          	auipc	a0,0x6
    800031dc:	0c850513          	addi	a0,a0,200 # 800092a0 <_ZTV12ConsumerSync+0xb8>
    800031e0:	00000097          	auipc	ra,0x0
    800031e4:	01c080e7          	jalr	28(ra) # 800031fc <_Z11printStringPKc>
        }
    800031e8:	01813083          	ld	ra,24(sp)
    800031ec:	01013403          	ld	s0,16(sp)
    800031f0:	00813483          	ld	s1,8(sp)
    800031f4:	02010113          	addi	sp,sp,32
    800031f8:	00008067          	ret

00000000800031fc <_Z11printStringPKc>:

#define LOCK() while(copy_and_swap(lockPrint, 0, 1)) thread_dispatch()
#define UNLOCK() while(copy_and_swap(lockPrint, 1, 0))

void printString(char const *string)
{
    800031fc:	fe010113          	addi	sp,sp,-32
    80003200:	00113c23          	sd	ra,24(sp)
    80003204:	00813823          	sd	s0,16(sp)
    80003208:	00913423          	sd	s1,8(sp)
    8000320c:	02010413          	addi	s0,sp,32
    80003210:	00050493          	mv	s1,a0
    80003214:	00c0006f          	j	80003220 <_Z11printStringPKc+0x24>
    LOCK();
    80003218:	00003097          	auipc	ra,0x3
    8000321c:	8ac080e7          	jalr	-1876(ra) # 80005ac4 <_Z15thread_dispatchv>
    80003220:	00100613          	li	a2,1
    80003224:	00000593          	li	a1,0
    80003228:	00008517          	auipc	a0,0x8
    8000322c:	74850513          	addi	a0,a0,1864 # 8000b970 <lockPrint>
    80003230:	ffffe097          	auipc	ra,0xffffe
    80003234:	de4080e7          	jalr	-540(ra) # 80001014 <copy_and_swap>
    80003238:	fe0510e3          	bnez	a0,80003218 <_Z11printStringPKc+0x1c>
    8000323c:	0100006f          	j	8000324c <_Z11printStringPKc+0x50>
    while (*string != '\0')
    {
        putc(*string);
    80003240:	00003097          	auipc	ra,0x3
    80003244:	9b4080e7          	jalr	-1612(ra) # 80005bf4 <_Z4putcc>
        string++;
    80003248:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    8000324c:	0004c503          	lbu	a0,0(s1)
    80003250:	fe0518e3          	bnez	a0,80003240 <_Z11printStringPKc+0x44>
    }
    UNLOCK();
    80003254:	00000613          	li	a2,0
    80003258:	00100593          	li	a1,1
    8000325c:	00008517          	auipc	a0,0x8
    80003260:	71450513          	addi	a0,a0,1812 # 8000b970 <lockPrint>
    80003264:	ffffe097          	auipc	ra,0xffffe
    80003268:	db0080e7          	jalr	-592(ra) # 80001014 <copy_and_swap>
    8000326c:	fe0514e3          	bnez	a0,80003254 <_Z11printStringPKc+0x58>
}
    80003270:	01813083          	ld	ra,24(sp)
    80003274:	01013403          	ld	s0,16(sp)
    80003278:	00813483          	ld	s1,8(sp)
    8000327c:	02010113          	addi	sp,sp,32
    80003280:	00008067          	ret

0000000080003284 <_Z9getStringPci>:

char* getString(char *buf, int max) {
    80003284:	fd010113          	addi	sp,sp,-48
    80003288:	02113423          	sd	ra,40(sp)
    8000328c:	02813023          	sd	s0,32(sp)
    80003290:	00913c23          	sd	s1,24(sp)
    80003294:	01213823          	sd	s2,16(sp)
    80003298:	01313423          	sd	s3,8(sp)
    8000329c:	01413023          	sd	s4,0(sp)
    800032a0:	03010413          	addi	s0,sp,48
    800032a4:	00050993          	mv	s3,a0
    800032a8:	00058a13          	mv	s4,a1
    LOCK();
    800032ac:	00100613          	li	a2,1
    800032b0:	00000593          	li	a1,0
    800032b4:	00008517          	auipc	a0,0x8
    800032b8:	6bc50513          	addi	a0,a0,1724 # 8000b970 <lockPrint>
    800032bc:	ffffe097          	auipc	ra,0xffffe
    800032c0:	d58080e7          	jalr	-680(ra) # 80001014 <copy_and_swap>
    800032c4:	00050863          	beqz	a0,800032d4 <_Z9getStringPci+0x50>
    800032c8:	00002097          	auipc	ra,0x2
    800032cc:	7fc080e7          	jalr	2044(ra) # 80005ac4 <_Z15thread_dispatchv>
    800032d0:	fddff06f          	j	800032ac <_Z9getStringPci+0x28>
    int i, cc;
    char c;

    for(i=0; i+1 < max; ){
    800032d4:	00000913          	li	s2,0
    800032d8:	00090493          	mv	s1,s2
    800032dc:	0019091b          	addiw	s2,s2,1
    800032e0:	03495a63          	bge	s2,s4,80003314 <_Z9getStringPci+0x90>
        cc = getc();
    800032e4:	00003097          	auipc	ra,0x3
    800032e8:	8e4080e7          	jalr	-1820(ra) # 80005bc8 <_Z4getcv>
        if(cc < 1)
    800032ec:	02050463          	beqz	a0,80003314 <_Z9getStringPci+0x90>
            break;
        c = cc;
        buf[i++] = c;
    800032f0:	009984b3          	add	s1,s3,s1
    800032f4:	00a48023          	sb	a0,0(s1)
        if(c == '\n' || c == '\r')
    800032f8:	00a00793          	li	a5,10
    800032fc:	00f50a63          	beq	a0,a5,80003310 <_Z9getStringPci+0x8c>
    80003300:	00d00793          	li	a5,13
    80003304:	fcf51ae3          	bne	a0,a5,800032d8 <_Z9getStringPci+0x54>
        buf[i++] = c;
    80003308:	00090493          	mv	s1,s2
    8000330c:	0080006f          	j	80003314 <_Z9getStringPci+0x90>
    80003310:	00090493          	mv	s1,s2
            break;
    }
    buf[i] = '\0';
    80003314:	009984b3          	add	s1,s3,s1
    80003318:	00048023          	sb	zero,0(s1)

    UNLOCK();
    8000331c:	00000613          	li	a2,0
    80003320:	00100593          	li	a1,1
    80003324:	00008517          	auipc	a0,0x8
    80003328:	64c50513          	addi	a0,a0,1612 # 8000b970 <lockPrint>
    8000332c:	ffffe097          	auipc	ra,0xffffe
    80003330:	ce8080e7          	jalr	-792(ra) # 80001014 <copy_and_swap>
    80003334:	fe0514e3          	bnez	a0,8000331c <_Z9getStringPci+0x98>
    return buf;
}
    80003338:	00098513          	mv	a0,s3
    8000333c:	02813083          	ld	ra,40(sp)
    80003340:	02013403          	ld	s0,32(sp)
    80003344:	01813483          	ld	s1,24(sp)
    80003348:	01013903          	ld	s2,16(sp)
    8000334c:	00813983          	ld	s3,8(sp)
    80003350:	00013a03          	ld	s4,0(sp)
    80003354:	03010113          	addi	sp,sp,48
    80003358:	00008067          	ret

000000008000335c <_Z11stringToIntPKc>:

int stringToInt(const char *s) {
    8000335c:	ff010113          	addi	sp,sp,-16
    80003360:	00813423          	sd	s0,8(sp)
    80003364:	01010413          	addi	s0,sp,16
    80003368:	00050693          	mv	a3,a0
    int n;

    n = 0;
    8000336c:	00000513          	li	a0,0
    80003370:	01c0006f          	j	8000338c <_Z11stringToIntPKc+0x30>
    while ('0' <= *s && *s <= '9')
        n = n * 10 + *s++ - '0';
    80003374:	0025179b          	slliw	a5,a0,0x2
    80003378:	00a787bb          	addw	a5,a5,a0
    8000337c:	0017979b          	slliw	a5,a5,0x1
    80003380:	00168693          	addi	a3,a3,1
    80003384:	00c787bb          	addw	a5,a5,a2
    80003388:	fd07851b          	addiw	a0,a5,-48
    while ('0' <= *s && *s <= '9')
    8000338c:	0006c603          	lbu	a2,0(a3)
    80003390:	fd06071b          	addiw	a4,a2,-48
    80003394:	0ff77713          	andi	a4,a4,255
    80003398:	00900793          	li	a5,9
    8000339c:	fce7fce3          	bgeu	a5,a4,80003374 <_Z11stringToIntPKc+0x18>
    return n;
}
    800033a0:	00813403          	ld	s0,8(sp)
    800033a4:	01010113          	addi	sp,sp,16
    800033a8:	00008067          	ret

00000000800033ac <_Z8printIntiii>:

char digits[] = "0123456789ABCDEF";

void printInt(int xx, int base, int sgn)
{
    800033ac:	fc010113          	addi	sp,sp,-64
    800033b0:	02113c23          	sd	ra,56(sp)
    800033b4:	02813823          	sd	s0,48(sp)
    800033b8:	02913423          	sd	s1,40(sp)
    800033bc:	03213023          	sd	s2,32(sp)
    800033c0:	01313c23          	sd	s3,24(sp)
    800033c4:	04010413          	addi	s0,sp,64
    800033c8:	00050493          	mv	s1,a0
    800033cc:	00058913          	mv	s2,a1
    800033d0:	00060993          	mv	s3,a2
    800033d4:	00c0006f          	j	800033e0 <_Z8printIntiii+0x34>
    LOCK();
    800033d8:	00002097          	auipc	ra,0x2
    800033dc:	6ec080e7          	jalr	1772(ra) # 80005ac4 <_Z15thread_dispatchv>
    800033e0:	00100613          	li	a2,1
    800033e4:	00000593          	li	a1,0
    800033e8:	00008517          	auipc	a0,0x8
    800033ec:	58850513          	addi	a0,a0,1416 # 8000b970 <lockPrint>
    800033f0:	ffffe097          	auipc	ra,0xffffe
    800033f4:	c24080e7          	jalr	-988(ra) # 80001014 <copy_and_swap>
    800033f8:	fe0510e3          	bnez	a0,800033d8 <_Z8printIntiii+0x2c>
    char buf[16];
    int i, neg;
    uint x;

    neg = 0;
    if(sgn && xx < 0){
    800033fc:	00098463          	beqz	s3,80003404 <_Z8printIntiii+0x58>
    80003400:	0604c663          	bltz	s1,8000346c <_Z8printIntiii+0xc0>
        neg = 1;
        x = -xx;
    } else {
        x = xx;
    80003404:	0004851b          	sext.w	a0,s1
    neg = 0;
    80003408:	00000593          	li	a1,0
    }

    i = 0;
    8000340c:	00000493          	li	s1,0
    do{
        buf[i++] = digits[x % base];
    80003410:	0009079b          	sext.w	a5,s2
    80003414:	0325773b          	remuw	a4,a0,s2
    80003418:	00048613          	mv	a2,s1
    8000341c:	0014849b          	addiw	s1,s1,1
    80003420:	02071693          	slli	a3,a4,0x20
    80003424:	0206d693          	srli	a3,a3,0x20
    80003428:	00008717          	auipc	a4,0x8
    8000342c:	1a870713          	addi	a4,a4,424 # 8000b5d0 <digits>
    80003430:	00d70733          	add	a4,a4,a3
    80003434:	00074683          	lbu	a3,0(a4)
    80003438:	fd040713          	addi	a4,s0,-48
    8000343c:	00c70733          	add	a4,a4,a2
    80003440:	fed70823          	sb	a3,-16(a4)
    }while((x /= base) != 0);
    80003444:	0005071b          	sext.w	a4,a0
    80003448:	0325553b          	divuw	a0,a0,s2
    8000344c:	fcf772e3          	bgeu	a4,a5,80003410 <_Z8printIntiii+0x64>
    if(neg)
    80003450:	02058e63          	beqz	a1,8000348c <_Z8printIntiii+0xe0>
        buf[i++] = '-';
    80003454:	fd040793          	addi	a5,s0,-48
    80003458:	009784b3          	add	s1,a5,s1
    8000345c:	02d00793          	li	a5,45
    80003460:	fef48823          	sb	a5,-16(s1)
    80003464:	0026049b          	addiw	s1,a2,2
    80003468:	0240006f          	j	8000348c <_Z8printIntiii+0xe0>
        x = -xx;
    8000346c:	4090053b          	negw	a0,s1
        neg = 1;
    80003470:	00100593          	li	a1,1
        x = -xx;
    80003474:	f99ff06f          	j	8000340c <_Z8printIntiii+0x60>

    while(--i >= 0)
        putc(buf[i]);
    80003478:	fd040793          	addi	a5,s0,-48
    8000347c:	009787b3          	add	a5,a5,s1
    80003480:	ff07c503          	lbu	a0,-16(a5)
    80003484:	00002097          	auipc	ra,0x2
    80003488:	770080e7          	jalr	1904(ra) # 80005bf4 <_Z4putcc>
    while(--i >= 0)
    8000348c:	fff4849b          	addiw	s1,s1,-1
    80003490:	fe04d4e3          	bgez	s1,80003478 <_Z8printIntiii+0xcc>

    UNLOCK();
    80003494:	00000613          	li	a2,0
    80003498:	00100593          	li	a1,1
    8000349c:	00008517          	auipc	a0,0x8
    800034a0:	4d450513          	addi	a0,a0,1236 # 8000b970 <lockPrint>
    800034a4:	ffffe097          	auipc	ra,0xffffe
    800034a8:	b70080e7          	jalr	-1168(ra) # 80001014 <copy_and_swap>
    800034ac:	fe0514e3          	bnez	a0,80003494 <_Z8printIntiii+0xe8>
    800034b0:	03813083          	ld	ra,56(sp)
    800034b4:	03013403          	ld	s0,48(sp)
    800034b8:	02813483          	ld	s1,40(sp)
    800034bc:	02013903          	ld	s2,32(sp)
    800034c0:	01813983          	ld	s3,24(sp)
    800034c4:	04010113          	addi	sp,sp,64
    800034c8:	00008067          	ret

00000000800034cc <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    800034cc:	fe010113          	addi	sp,sp,-32
    800034d0:	00113c23          	sd	ra,24(sp)
    800034d4:	00813823          	sd	s0,16(sp)
    800034d8:	00913423          	sd	s1,8(sp)
    800034dc:	01213023          	sd	s2,0(sp)
    800034e0:	02010413          	addi	s0,sp,32
    800034e4:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    800034e8:	00100793          	li	a5,1
    800034ec:	02a7f863          	bgeu	a5,a0,8000351c <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    800034f0:	00a00793          	li	a5,10
    800034f4:	02f577b3          	remu	a5,a0,a5
    800034f8:	02078e63          	beqz	a5,80003534 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    800034fc:	fff48513          	addi	a0,s1,-1
    80003500:	00000097          	auipc	ra,0x0
    80003504:	fcc080e7          	jalr	-52(ra) # 800034cc <_ZL9fibonaccim>
    80003508:	00050913          	mv	s2,a0
    8000350c:	ffe48513          	addi	a0,s1,-2
    80003510:	00000097          	auipc	ra,0x0
    80003514:	fbc080e7          	jalr	-68(ra) # 800034cc <_ZL9fibonaccim>
    80003518:	00a90533          	add	a0,s2,a0
}
    8000351c:	01813083          	ld	ra,24(sp)
    80003520:	01013403          	ld	s0,16(sp)
    80003524:	00813483          	ld	s1,8(sp)
    80003528:	00013903          	ld	s2,0(sp)
    8000352c:	02010113          	addi	sp,sp,32
    80003530:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    80003534:	00002097          	auipc	ra,0x2
    80003538:	590080e7          	jalr	1424(ra) # 80005ac4 <_Z15thread_dispatchv>
    8000353c:	fc1ff06f          	j	800034fc <_ZL9fibonaccim+0x30>

0000000080003540 <_ZL11workerBodyDPv>:
    printString("A finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    80003540:	fe010113          	addi	sp,sp,-32
    80003544:	00113c23          	sd	ra,24(sp)
    80003548:	00813823          	sd	s0,16(sp)
    8000354c:	00913423          	sd	s1,8(sp)
    80003550:	01213023          	sd	s2,0(sp)
    80003554:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80003558:	00a00493          	li	s1,10
    8000355c:	0400006f          	j	8000359c <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003560:	00006517          	auipc	a0,0x6
    80003564:	de850513          	addi	a0,a0,-536 # 80009348 <_ZTV1C+0x28>
    80003568:	00000097          	auipc	ra,0x0
    8000356c:	c94080e7          	jalr	-876(ra) # 800031fc <_Z11printStringPKc>
    80003570:	00000613          	li	a2,0
    80003574:	00a00593          	li	a1,10
    80003578:	00048513          	mv	a0,s1
    8000357c:	00000097          	auipc	ra,0x0
    80003580:	e30080e7          	jalr	-464(ra) # 800033ac <_Z8printIntiii>
    80003584:	00006517          	auipc	a0,0x6
    80003588:	0ac50513          	addi	a0,a0,172 # 80009630 <_ZTV7WorkerD+0x168>
    8000358c:	00000097          	auipc	ra,0x0
    80003590:	c70080e7          	jalr	-912(ra) # 800031fc <_Z11printStringPKc>
    for (; i < 13; i++) {
    80003594:	0014849b          	addiw	s1,s1,1
    80003598:	0ff4f493          	andi	s1,s1,255
    8000359c:	00c00793          	li	a5,12
    800035a0:	fc97f0e3          	bgeu	a5,s1,80003560 <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    800035a4:	00006517          	auipc	a0,0x6
    800035a8:	dac50513          	addi	a0,a0,-596 # 80009350 <_ZTV1C+0x30>
    800035ac:	00000097          	auipc	ra,0x0
    800035b0:	c50080e7          	jalr	-944(ra) # 800031fc <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    800035b4:	00500313          	li	t1,5
    thread_dispatch();
    800035b8:	00002097          	auipc	ra,0x2
    800035bc:	50c080e7          	jalr	1292(ra) # 80005ac4 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    800035c0:	01000513          	li	a0,16
    800035c4:	00000097          	auipc	ra,0x0
    800035c8:	f08080e7          	jalr	-248(ra) # 800034cc <_ZL9fibonaccim>
    800035cc:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    800035d0:	00006517          	auipc	a0,0x6
    800035d4:	d9050513          	addi	a0,a0,-624 # 80009360 <_ZTV1C+0x40>
    800035d8:	00000097          	auipc	ra,0x0
    800035dc:	c24080e7          	jalr	-988(ra) # 800031fc <_Z11printStringPKc>
    800035e0:	00000613          	li	a2,0
    800035e4:	00a00593          	li	a1,10
    800035e8:	0009051b          	sext.w	a0,s2
    800035ec:	00000097          	auipc	ra,0x0
    800035f0:	dc0080e7          	jalr	-576(ra) # 800033ac <_Z8printIntiii>
    800035f4:	00006517          	auipc	a0,0x6
    800035f8:	03c50513          	addi	a0,a0,60 # 80009630 <_ZTV7WorkerD+0x168>
    800035fc:	00000097          	auipc	ra,0x0
    80003600:	c00080e7          	jalr	-1024(ra) # 800031fc <_Z11printStringPKc>
    80003604:	0400006f          	j	80003644 <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003608:	00006517          	auipc	a0,0x6
    8000360c:	d4050513          	addi	a0,a0,-704 # 80009348 <_ZTV1C+0x28>
    80003610:	00000097          	auipc	ra,0x0
    80003614:	bec080e7          	jalr	-1044(ra) # 800031fc <_Z11printStringPKc>
    80003618:	00000613          	li	a2,0
    8000361c:	00a00593          	li	a1,10
    80003620:	00048513          	mv	a0,s1
    80003624:	00000097          	auipc	ra,0x0
    80003628:	d88080e7          	jalr	-632(ra) # 800033ac <_Z8printIntiii>
    8000362c:	00006517          	auipc	a0,0x6
    80003630:	00450513          	addi	a0,a0,4 # 80009630 <_ZTV7WorkerD+0x168>
    80003634:	00000097          	auipc	ra,0x0
    80003638:	bc8080e7          	jalr	-1080(ra) # 800031fc <_Z11printStringPKc>
    for (; i < 16; i++) {
    8000363c:	0014849b          	addiw	s1,s1,1
    80003640:	0ff4f493          	andi	s1,s1,255
    80003644:	00f00793          	li	a5,15
    80003648:	fc97f0e3          	bgeu	a5,s1,80003608 <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    8000364c:	00006517          	auipc	a0,0x6
    80003650:	d2450513          	addi	a0,a0,-732 # 80009370 <_ZTV1C+0x50>
    80003654:	00000097          	auipc	ra,0x0
    80003658:	ba8080e7          	jalr	-1112(ra) # 800031fc <_Z11printStringPKc>
    finishedD = true;
    8000365c:	00100793          	li	a5,1
    80003660:	00008717          	auipc	a4,0x8
    80003664:	30f70c23          	sb	a5,792(a4) # 8000b978 <_ZL9finishedD>
    thread_dispatch();
    80003668:	00002097          	auipc	ra,0x2
    8000366c:	45c080e7          	jalr	1116(ra) # 80005ac4 <_Z15thread_dispatchv>
}
    80003670:	01813083          	ld	ra,24(sp)
    80003674:	01013403          	ld	s0,16(sp)
    80003678:	00813483          	ld	s1,8(sp)
    8000367c:	00013903          	ld	s2,0(sp)
    80003680:	02010113          	addi	sp,sp,32
    80003684:	00008067          	ret

0000000080003688 <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    80003688:	fe010113          	addi	sp,sp,-32
    8000368c:	00113c23          	sd	ra,24(sp)
    80003690:	00813823          	sd	s0,16(sp)
    80003694:	00913423          	sd	s1,8(sp)
    80003698:	01213023          	sd	s2,0(sp)
    8000369c:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    800036a0:	00000493          	li	s1,0
    800036a4:	0400006f          	j	800036e4 <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    800036a8:	00006517          	auipc	a0,0x6
    800036ac:	cd850513          	addi	a0,a0,-808 # 80009380 <_ZTV1C+0x60>
    800036b0:	00000097          	auipc	ra,0x0
    800036b4:	b4c080e7          	jalr	-1204(ra) # 800031fc <_Z11printStringPKc>
    800036b8:	00000613          	li	a2,0
    800036bc:	00a00593          	li	a1,10
    800036c0:	00048513          	mv	a0,s1
    800036c4:	00000097          	auipc	ra,0x0
    800036c8:	ce8080e7          	jalr	-792(ra) # 800033ac <_Z8printIntiii>
    800036cc:	00006517          	auipc	a0,0x6
    800036d0:	f6450513          	addi	a0,a0,-156 # 80009630 <_ZTV7WorkerD+0x168>
    800036d4:	00000097          	auipc	ra,0x0
    800036d8:	b28080e7          	jalr	-1240(ra) # 800031fc <_Z11printStringPKc>
    for (; i < 3; i++) {
    800036dc:	0014849b          	addiw	s1,s1,1
    800036e0:	0ff4f493          	andi	s1,s1,255
    800036e4:	00200793          	li	a5,2
    800036e8:	fc97f0e3          	bgeu	a5,s1,800036a8 <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    800036ec:	00006517          	auipc	a0,0x6
    800036f0:	c9c50513          	addi	a0,a0,-868 # 80009388 <_ZTV1C+0x68>
    800036f4:	00000097          	auipc	ra,0x0
    800036f8:	b08080e7          	jalr	-1272(ra) # 800031fc <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    800036fc:	00700313          	li	t1,7
    thread_dispatch();
    80003700:	00002097          	auipc	ra,0x2
    80003704:	3c4080e7          	jalr	964(ra) # 80005ac4 <_Z15thread_dispatchv>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80003708:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    8000370c:	00006517          	auipc	a0,0x6
    80003710:	c8c50513          	addi	a0,a0,-884 # 80009398 <_ZTV1C+0x78>
    80003714:	00000097          	auipc	ra,0x0
    80003718:	ae8080e7          	jalr	-1304(ra) # 800031fc <_Z11printStringPKc>
    8000371c:	00000613          	li	a2,0
    80003720:	00a00593          	li	a1,10
    80003724:	0009051b          	sext.w	a0,s2
    80003728:	00000097          	auipc	ra,0x0
    8000372c:	c84080e7          	jalr	-892(ra) # 800033ac <_Z8printIntiii>
    80003730:	00006517          	auipc	a0,0x6
    80003734:	f0050513          	addi	a0,a0,-256 # 80009630 <_ZTV7WorkerD+0x168>
    80003738:	00000097          	auipc	ra,0x0
    8000373c:	ac4080e7          	jalr	-1340(ra) # 800031fc <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    80003740:	00c00513          	li	a0,12
    80003744:	00000097          	auipc	ra,0x0
    80003748:	d88080e7          	jalr	-632(ra) # 800034cc <_ZL9fibonaccim>
    8000374c:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80003750:	00006517          	auipc	a0,0x6
    80003754:	c5050513          	addi	a0,a0,-944 # 800093a0 <_ZTV1C+0x80>
    80003758:	00000097          	auipc	ra,0x0
    8000375c:	aa4080e7          	jalr	-1372(ra) # 800031fc <_Z11printStringPKc>
    80003760:	00000613          	li	a2,0
    80003764:	00a00593          	li	a1,10
    80003768:	0009051b          	sext.w	a0,s2
    8000376c:	00000097          	auipc	ra,0x0
    80003770:	c40080e7          	jalr	-960(ra) # 800033ac <_Z8printIntiii>
    80003774:	00006517          	auipc	a0,0x6
    80003778:	ebc50513          	addi	a0,a0,-324 # 80009630 <_ZTV7WorkerD+0x168>
    8000377c:	00000097          	auipc	ra,0x0
    80003780:	a80080e7          	jalr	-1408(ra) # 800031fc <_Z11printStringPKc>
    80003784:	0400006f          	j	800037c4 <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    80003788:	00006517          	auipc	a0,0x6
    8000378c:	bf850513          	addi	a0,a0,-1032 # 80009380 <_ZTV1C+0x60>
    80003790:	00000097          	auipc	ra,0x0
    80003794:	a6c080e7          	jalr	-1428(ra) # 800031fc <_Z11printStringPKc>
    80003798:	00000613          	li	a2,0
    8000379c:	00a00593          	li	a1,10
    800037a0:	00048513          	mv	a0,s1
    800037a4:	00000097          	auipc	ra,0x0
    800037a8:	c08080e7          	jalr	-1016(ra) # 800033ac <_Z8printIntiii>
    800037ac:	00006517          	auipc	a0,0x6
    800037b0:	e8450513          	addi	a0,a0,-380 # 80009630 <_ZTV7WorkerD+0x168>
    800037b4:	00000097          	auipc	ra,0x0
    800037b8:	a48080e7          	jalr	-1464(ra) # 800031fc <_Z11printStringPKc>
    for (; i < 6; i++) {
    800037bc:	0014849b          	addiw	s1,s1,1
    800037c0:	0ff4f493          	andi	s1,s1,255
    800037c4:	00500793          	li	a5,5
    800037c8:	fc97f0e3          	bgeu	a5,s1,80003788 <_ZL11workerBodyCPv+0x100>
    printString("A finished!\n");
    800037cc:	00006517          	auipc	a0,0x6
    800037d0:	be450513          	addi	a0,a0,-1052 # 800093b0 <_ZTV1C+0x90>
    800037d4:	00000097          	auipc	ra,0x0
    800037d8:	a28080e7          	jalr	-1496(ra) # 800031fc <_Z11printStringPKc>
    finishedC = true;
    800037dc:	00100793          	li	a5,1
    800037e0:	00008717          	auipc	a4,0x8
    800037e4:	18f70ca3          	sb	a5,409(a4) # 8000b979 <_ZL9finishedC>
    thread_dispatch();
    800037e8:	00002097          	auipc	ra,0x2
    800037ec:	2dc080e7          	jalr	732(ra) # 80005ac4 <_Z15thread_dispatchv>
}
    800037f0:	01813083          	ld	ra,24(sp)
    800037f4:	01013403          	ld	s0,16(sp)
    800037f8:	00813483          	ld	s1,8(sp)
    800037fc:	00013903          	ld	s2,0(sp)
    80003800:	02010113          	addi	sp,sp,32
    80003804:	00008067          	ret

0000000080003808 <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    80003808:	fe010113          	addi	sp,sp,-32
    8000380c:	00113c23          	sd	ra,24(sp)
    80003810:	00813823          	sd	s0,16(sp)
    80003814:	00913423          	sd	s1,8(sp)
    80003818:	01213023          	sd	s2,0(sp)
    8000381c:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80003820:	00000913          	li	s2,0
    80003824:	0400006f          	j	80003864 <_ZL11workerBodyBPv+0x5c>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003828:	00170713          	addi	a4,a4,1
    8000382c:	000077b7          	lui	a5,0x7
    80003830:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80003834:	fee7fae3          	bgeu	a5,a4,80003828 <_ZL11workerBodyBPv+0x20>
            thread_dispatch();
    80003838:	00002097          	auipc	ra,0x2
    8000383c:	28c080e7          	jalr	652(ra) # 80005ac4 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80003840:	00148493          	addi	s1,s1,1
    80003844:	000027b7          	lui	a5,0x2
    80003848:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    8000384c:	0097e663          	bltu	a5,s1,80003858 <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003850:	00000713          	li	a4,0
    80003854:	fd9ff06f          	j	8000382c <_ZL11workerBodyBPv+0x24>
        if (i == 10) {
    80003858:	00a00793          	li	a5,10
    8000385c:	04f90663          	beq	s2,a5,800038a8 <_ZL11workerBodyBPv+0xa0>
    for (uint64 i = 0; i < 16; i++) {
    80003860:	00190913          	addi	s2,s2,1
    80003864:	00f00793          	li	a5,15
    80003868:	0527e463          	bltu	a5,s2,800038b0 <_ZL11workerBodyBPv+0xa8>
        printString("B: i="); printInt(i); printString("\n");
    8000386c:	00006517          	auipc	a0,0x6
    80003870:	b5450513          	addi	a0,a0,-1196 # 800093c0 <_ZTV1C+0xa0>
    80003874:	00000097          	auipc	ra,0x0
    80003878:	988080e7          	jalr	-1656(ra) # 800031fc <_Z11printStringPKc>
    8000387c:	00000613          	li	a2,0
    80003880:	00a00593          	li	a1,10
    80003884:	0009051b          	sext.w	a0,s2
    80003888:	00000097          	auipc	ra,0x0
    8000388c:	b24080e7          	jalr	-1244(ra) # 800033ac <_Z8printIntiii>
    80003890:	00006517          	auipc	a0,0x6
    80003894:	da050513          	addi	a0,a0,-608 # 80009630 <_ZTV7WorkerD+0x168>
    80003898:	00000097          	auipc	ra,0x0
    8000389c:	964080e7          	jalr	-1692(ra) # 800031fc <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    800038a0:	00000493          	li	s1,0
    800038a4:	fa1ff06f          	j	80003844 <_ZL11workerBodyBPv+0x3c>
            asm volatile("csrr t6, sepc");
    800038a8:	14102ff3          	csrr	t6,sepc
    800038ac:	fb5ff06f          	j	80003860 <_ZL11workerBodyBPv+0x58>
    printString("B finished!\n");
    800038b0:	00006517          	auipc	a0,0x6
    800038b4:	b1850513          	addi	a0,a0,-1256 # 800093c8 <_ZTV1C+0xa8>
    800038b8:	00000097          	auipc	ra,0x0
    800038bc:	944080e7          	jalr	-1724(ra) # 800031fc <_Z11printStringPKc>
    finishedB = true;
    800038c0:	00100793          	li	a5,1
    800038c4:	00008717          	auipc	a4,0x8
    800038c8:	0af70b23          	sb	a5,182(a4) # 8000b97a <_ZL9finishedB>
    thread_dispatch();
    800038cc:	00002097          	auipc	ra,0x2
    800038d0:	1f8080e7          	jalr	504(ra) # 80005ac4 <_Z15thread_dispatchv>
}
    800038d4:	01813083          	ld	ra,24(sp)
    800038d8:	01013403          	ld	s0,16(sp)
    800038dc:	00813483          	ld	s1,8(sp)
    800038e0:	00013903          	ld	s2,0(sp)
    800038e4:	02010113          	addi	sp,sp,32
    800038e8:	00008067          	ret

00000000800038ec <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    800038ec:	fe010113          	addi	sp,sp,-32
    800038f0:	00113c23          	sd	ra,24(sp)
    800038f4:	00813823          	sd	s0,16(sp)
    800038f8:	00913423          	sd	s1,8(sp)
    800038fc:	01213023          	sd	s2,0(sp)
    80003900:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80003904:	00000913          	li	s2,0
    80003908:	0380006f          	j	80003940 <_ZL11workerBodyAPv+0x54>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    8000390c:	00170713          	addi	a4,a4,1
    80003910:	000077b7          	lui	a5,0x7
    80003914:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80003918:	fee7fae3          	bgeu	a5,a4,8000390c <_ZL11workerBodyAPv+0x20>
            thread_dispatch();
    8000391c:	00002097          	auipc	ra,0x2
    80003920:	1a8080e7          	jalr	424(ra) # 80005ac4 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80003924:	00148493          	addi	s1,s1,1
    80003928:	000027b7          	lui	a5,0x2
    8000392c:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80003930:	0097e663          	bltu	a5,s1,8000393c <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003934:	00000713          	li	a4,0
    80003938:	fd9ff06f          	j	80003910 <_ZL11workerBodyAPv+0x24>
    for (uint64 i = 0; i < 10; i++) {
    8000393c:	00190913          	addi	s2,s2,1
    80003940:	00900793          	li	a5,9
    80003944:	0527e063          	bltu	a5,s2,80003984 <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80003948:	00006517          	auipc	a0,0x6
    8000394c:	a9050513          	addi	a0,a0,-1392 # 800093d8 <_ZTV1C+0xb8>
    80003950:	00000097          	auipc	ra,0x0
    80003954:	8ac080e7          	jalr	-1876(ra) # 800031fc <_Z11printStringPKc>
    80003958:	00000613          	li	a2,0
    8000395c:	00a00593          	li	a1,10
    80003960:	0009051b          	sext.w	a0,s2
    80003964:	00000097          	auipc	ra,0x0
    80003968:	a48080e7          	jalr	-1464(ra) # 800033ac <_Z8printIntiii>
    8000396c:	00006517          	auipc	a0,0x6
    80003970:	cc450513          	addi	a0,a0,-828 # 80009630 <_ZTV7WorkerD+0x168>
    80003974:	00000097          	auipc	ra,0x0
    80003978:	888080e7          	jalr	-1912(ra) # 800031fc <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    8000397c:	00000493          	li	s1,0
    80003980:	fa9ff06f          	j	80003928 <_ZL11workerBodyAPv+0x3c>
    printString("A finished!\n");
    80003984:	00006517          	auipc	a0,0x6
    80003988:	a2c50513          	addi	a0,a0,-1492 # 800093b0 <_ZTV1C+0x90>
    8000398c:	00000097          	auipc	ra,0x0
    80003990:	870080e7          	jalr	-1936(ra) # 800031fc <_Z11printStringPKc>
    finishedA = true;
    80003994:	00100793          	li	a5,1
    80003998:	00008717          	auipc	a4,0x8
    8000399c:	fef701a3          	sb	a5,-29(a4) # 8000b97b <_ZL9finishedA>
}
    800039a0:	01813083          	ld	ra,24(sp)
    800039a4:	01013403          	ld	s0,16(sp)
    800039a8:	00813483          	ld	s1,8(sp)
    800039ac:	00013903          	ld	s2,0(sp)
    800039b0:	02010113          	addi	sp,sp,32
    800039b4:	00008067          	ret

00000000800039b8 <_Z16System_Mode_testv>:


void System_Mode_test() {
    800039b8:	fd010113          	addi	sp,sp,-48
    800039bc:	02113423          	sd	ra,40(sp)
    800039c0:	02813023          	sd	s0,32(sp)
    800039c4:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    800039c8:	00000613          	li	a2,0
    800039cc:	00000597          	auipc	a1,0x0
    800039d0:	f2058593          	addi	a1,a1,-224 # 800038ec <_ZL11workerBodyAPv>
    800039d4:	fd040513          	addi	a0,s0,-48
    800039d8:	00002097          	auipc	ra,0x2
    800039dc:	040080e7          	jalr	64(ra) # 80005a18 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadA created\n");
    800039e0:	00006517          	auipc	a0,0x6
    800039e4:	a0050513          	addi	a0,a0,-1536 # 800093e0 <_ZTV1C+0xc0>
    800039e8:	00000097          	auipc	ra,0x0
    800039ec:	814080e7          	jalr	-2028(ra) # 800031fc <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    800039f0:	00000613          	li	a2,0
    800039f4:	00000597          	auipc	a1,0x0
    800039f8:	e1458593          	addi	a1,a1,-492 # 80003808 <_ZL11workerBodyBPv>
    800039fc:	fd840513          	addi	a0,s0,-40
    80003a00:	00002097          	auipc	ra,0x2
    80003a04:	018080e7          	jalr	24(ra) # 80005a18 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadB created\n");
    80003a08:	00006517          	auipc	a0,0x6
    80003a0c:	9f050513          	addi	a0,a0,-1552 # 800093f8 <_ZTV1C+0xd8>
    80003a10:	fffff097          	auipc	ra,0xfffff
    80003a14:	7ec080e7          	jalr	2028(ra) # 800031fc <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    80003a18:	00000613          	li	a2,0
    80003a1c:	00000597          	auipc	a1,0x0
    80003a20:	c6c58593          	addi	a1,a1,-916 # 80003688 <_ZL11workerBodyCPv>
    80003a24:	fe040513          	addi	a0,s0,-32
    80003a28:	00002097          	auipc	ra,0x2
    80003a2c:	ff0080e7          	jalr	-16(ra) # 80005a18 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadC created\n");
    80003a30:	00006517          	auipc	a0,0x6
    80003a34:	9e050513          	addi	a0,a0,-1568 # 80009410 <_ZTV1C+0xf0>
    80003a38:	fffff097          	auipc	ra,0xfffff
    80003a3c:	7c4080e7          	jalr	1988(ra) # 800031fc <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    80003a40:	00000613          	li	a2,0
    80003a44:	00000597          	auipc	a1,0x0
    80003a48:	afc58593          	addi	a1,a1,-1284 # 80003540 <_ZL11workerBodyDPv>
    80003a4c:	fe840513          	addi	a0,s0,-24
    80003a50:	00002097          	auipc	ra,0x2
    80003a54:	fc8080e7          	jalr	-56(ra) # 80005a18 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadD created\n");
    80003a58:	00006517          	auipc	a0,0x6
    80003a5c:	9d050513          	addi	a0,a0,-1584 # 80009428 <_ZTV1C+0x108>
    80003a60:	fffff097          	auipc	ra,0xfffff
    80003a64:	79c080e7          	jalr	1948(ra) # 800031fc <_Z11printStringPKc>
    80003a68:	00c0006f          	j	80003a74 <_Z16System_Mode_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    80003a6c:	00002097          	auipc	ra,0x2
    80003a70:	058080e7          	jalr	88(ra) # 80005ac4 <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80003a74:	00008797          	auipc	a5,0x8
    80003a78:	f077c783          	lbu	a5,-249(a5) # 8000b97b <_ZL9finishedA>
    80003a7c:	fe0788e3          	beqz	a5,80003a6c <_Z16System_Mode_testv+0xb4>
    80003a80:	00008797          	auipc	a5,0x8
    80003a84:	efa7c783          	lbu	a5,-262(a5) # 8000b97a <_ZL9finishedB>
    80003a88:	fe0782e3          	beqz	a5,80003a6c <_Z16System_Mode_testv+0xb4>
    80003a8c:	00008797          	auipc	a5,0x8
    80003a90:	eed7c783          	lbu	a5,-275(a5) # 8000b979 <_ZL9finishedC>
    80003a94:	fc078ce3          	beqz	a5,80003a6c <_Z16System_Mode_testv+0xb4>
    80003a98:	00008797          	auipc	a5,0x8
    80003a9c:	ee07c783          	lbu	a5,-288(a5) # 8000b978 <_ZL9finishedD>
    80003aa0:	fc0786e3          	beqz	a5,80003a6c <_Z16System_Mode_testv+0xb4>
    }

}
    80003aa4:	02813083          	ld	ra,40(sp)
    80003aa8:	02013403          	ld	s0,32(sp)
    80003aac:	03010113          	addi	sp,sp,48
    80003ab0:	00008067          	ret

0000000080003ab4 <_ZL9sleepyRunPv>:

#include "printing.hpp"

static volatile bool finished[2];

static void sleepyRun(void *arg) {
    80003ab4:	fe010113          	addi	sp,sp,-32
    80003ab8:	00113c23          	sd	ra,24(sp)
    80003abc:	00813823          	sd	s0,16(sp)
    80003ac0:	00913423          	sd	s1,8(sp)
    80003ac4:	01213023          	sd	s2,0(sp)
    80003ac8:	02010413          	addi	s0,sp,32
    time_t sleep_time = *((time_t *) arg);
    80003acc:	00053903          	ld	s2,0(a0)
    int i = 6;
    80003ad0:	00600493          	li	s1,6
    80003ad4:	0440006f          	j	80003b18 <_ZL9sleepyRunPv+0x64>
    while (--i > 0) {

        printString("Hello ");
    80003ad8:	00006517          	auipc	a0,0x6
    80003adc:	96850513          	addi	a0,a0,-1688 # 80009440 <_ZTV1C+0x120>
    80003ae0:	fffff097          	auipc	ra,0xfffff
    80003ae4:	71c080e7          	jalr	1820(ra) # 800031fc <_Z11printStringPKc>
        printInt(sleep_time);
    80003ae8:	00000613          	li	a2,0
    80003aec:	00a00593          	li	a1,10
    80003af0:	0009051b          	sext.w	a0,s2
    80003af4:	00000097          	auipc	ra,0x0
    80003af8:	8b8080e7          	jalr	-1864(ra) # 800033ac <_Z8printIntiii>
        printString(" !\n");
    80003afc:	00006517          	auipc	a0,0x6
    80003b00:	94c50513          	addi	a0,a0,-1716 # 80009448 <_ZTV1C+0x128>
    80003b04:	fffff097          	auipc	ra,0xfffff
    80003b08:	6f8080e7          	jalr	1784(ra) # 800031fc <_Z11printStringPKc>
        time_sleep(sleep_time);
    80003b0c:	00090513          	mv	a0,s2
    80003b10:	00002097          	auipc	ra,0x2
    80003b14:	09c080e7          	jalr	156(ra) # 80005bac <_Z10time_sleepm>
    while (--i > 0) {
    80003b18:	fff4849b          	addiw	s1,s1,-1
    80003b1c:	fa904ee3          	bgtz	s1,80003ad8 <_ZL9sleepyRunPv+0x24>
    }
    finished[sleep_time/10-1] = true;
    80003b20:	00a00793          	li	a5,10
    80003b24:	02f95933          	divu	s2,s2,a5
    80003b28:	fff90913          	addi	s2,s2,-1
    80003b2c:	00008797          	auipc	a5,0x8
    80003b30:	e5478793          	addi	a5,a5,-428 # 8000b980 <_ZL8finished>
    80003b34:	01278933          	add	s2,a5,s2
    80003b38:	00100793          	li	a5,1
    80003b3c:	00f90023          	sb	a5,0(s2)
}
    80003b40:	01813083          	ld	ra,24(sp)
    80003b44:	01013403          	ld	s0,16(sp)
    80003b48:	00813483          	ld	s1,8(sp)
    80003b4c:	00013903          	ld	s2,0(sp)
    80003b50:	02010113          	addi	sp,sp,32
    80003b54:	00008067          	ret

0000000080003b58 <_Z12testSleepingv>:

void testSleeping() {
    80003b58:	fc010113          	addi	sp,sp,-64
    80003b5c:	02113c23          	sd	ra,56(sp)
    80003b60:	02813823          	sd	s0,48(sp)
    80003b64:	02913423          	sd	s1,40(sp)
    80003b68:	04010413          	addi	s0,sp,64
    const int sleepy_thread_count = 2;
    time_t sleep_times[sleepy_thread_count] = {10, 20};
    80003b6c:	00a00793          	li	a5,10
    80003b70:	fcf43823          	sd	a5,-48(s0)
    80003b74:	01400793          	li	a5,20
    80003b78:	fcf43c23          	sd	a5,-40(s0)
    thread_t sleepyThread[sleepy_thread_count];

    for (int i = 0; i < sleepy_thread_count; i++) {
    80003b7c:	00000493          	li	s1,0
    80003b80:	00100793          	li	a5,1
    80003b84:	0297c863          	blt	a5,s1,80003bb4 <_Z12testSleepingv+0x5c>
        thread_create(&sleepyThread[i], sleepyRun, sleep_times + i);
    80003b88:	00349513          	slli	a0,s1,0x3
    80003b8c:	fd040793          	addi	a5,s0,-48
    80003b90:	00a78633          	add	a2,a5,a0
    80003b94:	00000597          	auipc	a1,0x0
    80003b98:	f2058593          	addi	a1,a1,-224 # 80003ab4 <_ZL9sleepyRunPv>
    80003b9c:	fc040793          	addi	a5,s0,-64
    80003ba0:	00a78533          	add	a0,a5,a0
    80003ba4:	00002097          	auipc	ra,0x2
    80003ba8:	e74080e7          	jalr	-396(ra) # 80005a18 <_Z13thread_createPP7_threadPFvPvES2_>
    for (int i = 0; i < sleepy_thread_count; i++) {
    80003bac:	0014849b          	addiw	s1,s1,1
    80003bb0:	fd1ff06f          	j	80003b80 <_Z12testSleepingv+0x28>
    }

    while (!(finished[0] && finished[1])) {}
    80003bb4:	00008797          	auipc	a5,0x8
    80003bb8:	dcc7c783          	lbu	a5,-564(a5) # 8000b980 <_ZL8finished>
    80003bbc:	fe078ce3          	beqz	a5,80003bb4 <_Z12testSleepingv+0x5c>
    80003bc0:	00008797          	auipc	a5,0x8
    80003bc4:	dc17c783          	lbu	a5,-575(a5) # 8000b981 <_ZL8finished+0x1>
    80003bc8:	fe0786e3          	beqz	a5,80003bb4 <_Z12testSleepingv+0x5c>
}
    80003bcc:	03813083          	ld	ra,56(sp)
    80003bd0:	03013403          	ld	s0,48(sp)
    80003bd4:	02813483          	ld	s1,40(sp)
    80003bd8:	04010113          	addi	sp,sp,64
    80003bdc:	00008067          	ret

0000000080003be0 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80003be0:	fe010113          	addi	sp,sp,-32
    80003be4:	00113c23          	sd	ra,24(sp)
    80003be8:	00813823          	sd	s0,16(sp)
    80003bec:	00913423          	sd	s1,8(sp)
    80003bf0:	01213023          	sd	s2,0(sp)
    80003bf4:	02010413          	addi	s0,sp,32
    80003bf8:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80003bfc:	00100793          	li	a5,1
    80003c00:	02a7f863          	bgeu	a5,a0,80003c30 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80003c04:	00a00793          	li	a5,10
    80003c08:	02f577b3          	remu	a5,a0,a5
    80003c0c:	02078e63          	beqz	a5,80003c48 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    80003c10:	fff48513          	addi	a0,s1,-1
    80003c14:	00000097          	auipc	ra,0x0
    80003c18:	fcc080e7          	jalr	-52(ra) # 80003be0 <_ZL9fibonaccim>
    80003c1c:	00050913          	mv	s2,a0
    80003c20:	ffe48513          	addi	a0,s1,-2
    80003c24:	00000097          	auipc	ra,0x0
    80003c28:	fbc080e7          	jalr	-68(ra) # 80003be0 <_ZL9fibonaccim>
    80003c2c:	00a90533          	add	a0,s2,a0
}
    80003c30:	01813083          	ld	ra,24(sp)
    80003c34:	01013403          	ld	s0,16(sp)
    80003c38:	00813483          	ld	s1,8(sp)
    80003c3c:	00013903          	ld	s2,0(sp)
    80003c40:	02010113          	addi	sp,sp,32
    80003c44:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    80003c48:	00002097          	auipc	ra,0x2
    80003c4c:	e7c080e7          	jalr	-388(ra) # 80005ac4 <_Z15thread_dispatchv>
    80003c50:	fc1ff06f          	j	80003c10 <_ZL9fibonaccim+0x30>

0000000080003c54 <_ZN7WorkerA11workerBodyAEPv>:
    void run() override {
        workerBodyD(nullptr);
    }
};

void WorkerA::workerBodyA(void *arg) {
    80003c54:	fe010113          	addi	sp,sp,-32
    80003c58:	00113c23          	sd	ra,24(sp)
    80003c5c:	00813823          	sd	s0,16(sp)
    80003c60:	00913423          	sd	s1,8(sp)
    80003c64:	01213023          	sd	s2,0(sp)
    80003c68:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80003c6c:	00000913          	li	s2,0
    80003c70:	0380006f          	j	80003ca8 <_ZN7WorkerA11workerBodyAEPv+0x54>
        printString("A: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003c74:	00170713          	addi	a4,a4,1
    80003c78:	000077b7          	lui	a5,0x7
    80003c7c:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80003c80:	fee7fae3          	bgeu	a5,a4,80003c74 <_ZN7WorkerA11workerBodyAEPv+0x20>
            thread_dispatch();
    80003c84:	00002097          	auipc	ra,0x2
    80003c88:	e40080e7          	jalr	-448(ra) # 80005ac4 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80003c8c:	00148493          	addi	s1,s1,1
    80003c90:	000027b7          	lui	a5,0x2
    80003c94:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80003c98:	0097e663          	bltu	a5,s1,80003ca4 <_ZN7WorkerA11workerBodyAEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003c9c:	00000713          	li	a4,0
    80003ca0:	fd9ff06f          	j	80003c78 <_ZN7WorkerA11workerBodyAEPv+0x24>
    for (uint64 i = 0; i < 10; i++) {
    80003ca4:	00190913          	addi	s2,s2,1
    80003ca8:	00900793          	li	a5,9
    80003cac:	0527e063          	bltu	a5,s2,80003cec <_ZN7WorkerA11workerBodyAEPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80003cb0:	00005517          	auipc	a0,0x5
    80003cb4:	72850513          	addi	a0,a0,1832 # 800093d8 <_ZTV1C+0xb8>
    80003cb8:	fffff097          	auipc	ra,0xfffff
    80003cbc:	544080e7          	jalr	1348(ra) # 800031fc <_Z11printStringPKc>
    80003cc0:	00000613          	li	a2,0
    80003cc4:	00a00593          	li	a1,10
    80003cc8:	0009051b          	sext.w	a0,s2
    80003ccc:	fffff097          	auipc	ra,0xfffff
    80003cd0:	6e0080e7          	jalr	1760(ra) # 800033ac <_Z8printIntiii>
    80003cd4:	00006517          	auipc	a0,0x6
    80003cd8:	95c50513          	addi	a0,a0,-1700 # 80009630 <_ZTV7WorkerD+0x168>
    80003cdc:	fffff097          	auipc	ra,0xfffff
    80003ce0:	520080e7          	jalr	1312(ra) # 800031fc <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80003ce4:	00000493          	li	s1,0
    80003ce8:	fa9ff06f          	j	80003c90 <_ZN7WorkerA11workerBodyAEPv+0x3c>
        }
    }
    printString("A finished!\n");
    80003cec:	00005517          	auipc	a0,0x5
    80003cf0:	6c450513          	addi	a0,a0,1732 # 800093b0 <_ZTV1C+0x90>
    80003cf4:	fffff097          	auipc	ra,0xfffff
    80003cf8:	508080e7          	jalr	1288(ra) # 800031fc <_Z11printStringPKc>
    finishedA = true;
    80003cfc:	00100793          	li	a5,1
    80003d00:	00008717          	auipc	a4,0x8
    80003d04:	c8f702a3          	sb	a5,-891(a4) # 8000b985 <_ZL9finishedA>
}
    80003d08:	01813083          	ld	ra,24(sp)
    80003d0c:	01013403          	ld	s0,16(sp)
    80003d10:	00813483          	ld	s1,8(sp)
    80003d14:	00013903          	ld	s2,0(sp)
    80003d18:	02010113          	addi	sp,sp,32
    80003d1c:	00008067          	ret

0000000080003d20 <_ZN7WorkerB11workerBodyBEPv>:

void WorkerB::workerBodyB(void *arg) {
    80003d20:	fe010113          	addi	sp,sp,-32
    80003d24:	00113c23          	sd	ra,24(sp)
    80003d28:	00813823          	sd	s0,16(sp)
    80003d2c:	00913423          	sd	s1,8(sp)
    80003d30:	01213023          	sd	s2,0(sp)
    80003d34:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80003d38:	00000913          	li	s2,0
    80003d3c:	0380006f          	j	80003d74 <_ZN7WorkerB11workerBodyBEPv+0x54>
        printString("B: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003d40:	00170713          	addi	a4,a4,1
    80003d44:	000077b7          	lui	a5,0x7
    80003d48:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80003d4c:	fee7fae3          	bgeu	a5,a4,80003d40 <_ZN7WorkerB11workerBodyBEPv+0x20>
            thread_dispatch();
    80003d50:	00002097          	auipc	ra,0x2
    80003d54:	d74080e7          	jalr	-652(ra) # 80005ac4 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80003d58:	00148493          	addi	s1,s1,1
    80003d5c:	000027b7          	lui	a5,0x2
    80003d60:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80003d64:	0097e663          	bltu	a5,s1,80003d70 <_ZN7WorkerB11workerBodyBEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003d68:	00000713          	li	a4,0
    80003d6c:	fd9ff06f          	j	80003d44 <_ZN7WorkerB11workerBodyBEPv+0x24>
    for (uint64 i = 0; i < 16; i++) {
    80003d70:	00190913          	addi	s2,s2,1
    80003d74:	00f00793          	li	a5,15
    80003d78:	0527e063          	bltu	a5,s2,80003db8 <_ZN7WorkerB11workerBodyBEPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    80003d7c:	00005517          	auipc	a0,0x5
    80003d80:	64450513          	addi	a0,a0,1604 # 800093c0 <_ZTV1C+0xa0>
    80003d84:	fffff097          	auipc	ra,0xfffff
    80003d88:	478080e7          	jalr	1144(ra) # 800031fc <_Z11printStringPKc>
    80003d8c:	00000613          	li	a2,0
    80003d90:	00a00593          	li	a1,10
    80003d94:	0009051b          	sext.w	a0,s2
    80003d98:	fffff097          	auipc	ra,0xfffff
    80003d9c:	614080e7          	jalr	1556(ra) # 800033ac <_Z8printIntiii>
    80003da0:	00006517          	auipc	a0,0x6
    80003da4:	89050513          	addi	a0,a0,-1904 # 80009630 <_ZTV7WorkerD+0x168>
    80003da8:	fffff097          	auipc	ra,0xfffff
    80003dac:	454080e7          	jalr	1108(ra) # 800031fc <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80003db0:	00000493          	li	s1,0
    80003db4:	fa9ff06f          	j	80003d5c <_ZN7WorkerB11workerBodyBEPv+0x3c>
        }
    }
    printString("B finished!\n");
    80003db8:	00005517          	auipc	a0,0x5
    80003dbc:	61050513          	addi	a0,a0,1552 # 800093c8 <_ZTV1C+0xa8>
    80003dc0:	fffff097          	auipc	ra,0xfffff
    80003dc4:	43c080e7          	jalr	1084(ra) # 800031fc <_Z11printStringPKc>
    finishedB = true;
    80003dc8:	00100793          	li	a5,1
    80003dcc:	00008717          	auipc	a4,0x8
    80003dd0:	baf70c23          	sb	a5,-1096(a4) # 8000b984 <_ZL9finishedB>
    thread_dispatch();
    80003dd4:	00002097          	auipc	ra,0x2
    80003dd8:	cf0080e7          	jalr	-784(ra) # 80005ac4 <_Z15thread_dispatchv>
}
    80003ddc:	01813083          	ld	ra,24(sp)
    80003de0:	01013403          	ld	s0,16(sp)
    80003de4:	00813483          	ld	s1,8(sp)
    80003de8:	00013903          	ld	s2,0(sp)
    80003dec:	02010113          	addi	sp,sp,32
    80003df0:	00008067          	ret

0000000080003df4 <_ZN7WorkerC11workerBodyCEPv>:

void WorkerC::workerBodyC(void *arg) {
    80003df4:	fe010113          	addi	sp,sp,-32
    80003df8:	00113c23          	sd	ra,24(sp)
    80003dfc:	00813823          	sd	s0,16(sp)
    80003e00:	00913423          	sd	s1,8(sp)
    80003e04:	01213023          	sd	s2,0(sp)
    80003e08:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80003e0c:	00000493          	li	s1,0
    80003e10:	0400006f          	j	80003e50 <_ZN7WorkerC11workerBodyCEPv+0x5c>
    for (; i < 3; i++) {
        printString("C: i="); printInt(i); printString("\n");
    80003e14:	00005517          	auipc	a0,0x5
    80003e18:	56c50513          	addi	a0,a0,1388 # 80009380 <_ZTV1C+0x60>
    80003e1c:	fffff097          	auipc	ra,0xfffff
    80003e20:	3e0080e7          	jalr	992(ra) # 800031fc <_Z11printStringPKc>
    80003e24:	00000613          	li	a2,0
    80003e28:	00a00593          	li	a1,10
    80003e2c:	00048513          	mv	a0,s1
    80003e30:	fffff097          	auipc	ra,0xfffff
    80003e34:	57c080e7          	jalr	1404(ra) # 800033ac <_Z8printIntiii>
    80003e38:	00005517          	auipc	a0,0x5
    80003e3c:	7f850513          	addi	a0,a0,2040 # 80009630 <_ZTV7WorkerD+0x168>
    80003e40:	fffff097          	auipc	ra,0xfffff
    80003e44:	3bc080e7          	jalr	956(ra) # 800031fc <_Z11printStringPKc>
    for (; i < 3; i++) {
    80003e48:	0014849b          	addiw	s1,s1,1
    80003e4c:	0ff4f493          	andi	s1,s1,255
    80003e50:	00200793          	li	a5,2
    80003e54:	fc97f0e3          	bgeu	a5,s1,80003e14 <_ZN7WorkerC11workerBodyCEPv+0x20>
    }

    printString("C: dispatch\n");
    80003e58:	00005517          	auipc	a0,0x5
    80003e5c:	53050513          	addi	a0,a0,1328 # 80009388 <_ZTV1C+0x68>
    80003e60:	fffff097          	auipc	ra,0xfffff
    80003e64:	39c080e7          	jalr	924(ra) # 800031fc <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80003e68:	00700313          	li	t1,7
    thread_dispatch();
    80003e6c:	00002097          	auipc	ra,0x2
    80003e70:	c58080e7          	jalr	-936(ra) # 80005ac4 <_Z15thread_dispatchv>

    uint64 t1 = 0;
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80003e74:	00030913          	mv	s2,t1

    printString("C: t1="); printInt(t1); printString("\n");
    80003e78:	00005517          	auipc	a0,0x5
    80003e7c:	52050513          	addi	a0,a0,1312 # 80009398 <_ZTV1C+0x78>
    80003e80:	fffff097          	auipc	ra,0xfffff
    80003e84:	37c080e7          	jalr	892(ra) # 800031fc <_Z11printStringPKc>
    80003e88:	00000613          	li	a2,0
    80003e8c:	00a00593          	li	a1,10
    80003e90:	0009051b          	sext.w	a0,s2
    80003e94:	fffff097          	auipc	ra,0xfffff
    80003e98:	518080e7          	jalr	1304(ra) # 800033ac <_Z8printIntiii>
    80003e9c:	00005517          	auipc	a0,0x5
    80003ea0:	79450513          	addi	a0,a0,1940 # 80009630 <_ZTV7WorkerD+0x168>
    80003ea4:	fffff097          	auipc	ra,0xfffff
    80003ea8:	358080e7          	jalr	856(ra) # 800031fc <_Z11printStringPKc>

    uint64 result = fibonacci(12);
    80003eac:	00c00513          	li	a0,12
    80003eb0:	00000097          	auipc	ra,0x0
    80003eb4:	d30080e7          	jalr	-720(ra) # 80003be0 <_ZL9fibonaccim>
    80003eb8:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80003ebc:	00005517          	auipc	a0,0x5
    80003ec0:	4e450513          	addi	a0,a0,1252 # 800093a0 <_ZTV1C+0x80>
    80003ec4:	fffff097          	auipc	ra,0xfffff
    80003ec8:	338080e7          	jalr	824(ra) # 800031fc <_Z11printStringPKc>
    80003ecc:	00000613          	li	a2,0
    80003ed0:	00a00593          	li	a1,10
    80003ed4:	0009051b          	sext.w	a0,s2
    80003ed8:	fffff097          	auipc	ra,0xfffff
    80003edc:	4d4080e7          	jalr	1236(ra) # 800033ac <_Z8printIntiii>
    80003ee0:	00005517          	auipc	a0,0x5
    80003ee4:	75050513          	addi	a0,a0,1872 # 80009630 <_ZTV7WorkerD+0x168>
    80003ee8:	fffff097          	auipc	ra,0xfffff
    80003eec:	314080e7          	jalr	788(ra) # 800031fc <_Z11printStringPKc>
    80003ef0:	0400006f          	j	80003f30 <_ZN7WorkerC11workerBodyCEPv+0x13c>

    for (; i < 6; i++) {
        printString("C: i="); printInt(i); printString("\n");
    80003ef4:	00005517          	auipc	a0,0x5
    80003ef8:	48c50513          	addi	a0,a0,1164 # 80009380 <_ZTV1C+0x60>
    80003efc:	fffff097          	auipc	ra,0xfffff
    80003f00:	300080e7          	jalr	768(ra) # 800031fc <_Z11printStringPKc>
    80003f04:	00000613          	li	a2,0
    80003f08:	00a00593          	li	a1,10
    80003f0c:	00048513          	mv	a0,s1
    80003f10:	fffff097          	auipc	ra,0xfffff
    80003f14:	49c080e7          	jalr	1180(ra) # 800033ac <_Z8printIntiii>
    80003f18:	00005517          	auipc	a0,0x5
    80003f1c:	71850513          	addi	a0,a0,1816 # 80009630 <_ZTV7WorkerD+0x168>
    80003f20:	fffff097          	auipc	ra,0xfffff
    80003f24:	2dc080e7          	jalr	732(ra) # 800031fc <_Z11printStringPKc>
    for (; i < 6; i++) {
    80003f28:	0014849b          	addiw	s1,s1,1
    80003f2c:	0ff4f493          	andi	s1,s1,255
    80003f30:	00500793          	li	a5,5
    80003f34:	fc97f0e3          	bgeu	a5,s1,80003ef4 <_ZN7WorkerC11workerBodyCEPv+0x100>
    }

    printString("A finished!\n");
    80003f38:	00005517          	auipc	a0,0x5
    80003f3c:	47850513          	addi	a0,a0,1144 # 800093b0 <_ZTV1C+0x90>
    80003f40:	fffff097          	auipc	ra,0xfffff
    80003f44:	2bc080e7          	jalr	700(ra) # 800031fc <_Z11printStringPKc>
    finishedC = true;
    80003f48:	00100793          	li	a5,1
    80003f4c:	00008717          	auipc	a4,0x8
    80003f50:	a2f70ba3          	sb	a5,-1481(a4) # 8000b983 <_ZL9finishedC>
    thread_dispatch();
    80003f54:	00002097          	auipc	ra,0x2
    80003f58:	b70080e7          	jalr	-1168(ra) # 80005ac4 <_Z15thread_dispatchv>
}
    80003f5c:	01813083          	ld	ra,24(sp)
    80003f60:	01013403          	ld	s0,16(sp)
    80003f64:	00813483          	ld	s1,8(sp)
    80003f68:	00013903          	ld	s2,0(sp)
    80003f6c:	02010113          	addi	sp,sp,32
    80003f70:	00008067          	ret

0000000080003f74 <_ZN7WorkerD11workerBodyDEPv>:

void WorkerD::workerBodyD(void* arg) {
    80003f74:	fe010113          	addi	sp,sp,-32
    80003f78:	00113c23          	sd	ra,24(sp)
    80003f7c:	00813823          	sd	s0,16(sp)
    80003f80:	00913423          	sd	s1,8(sp)
    80003f84:	01213023          	sd	s2,0(sp)
    80003f88:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80003f8c:	00a00493          	li	s1,10
    80003f90:	0400006f          	j	80003fd0 <_ZN7WorkerD11workerBodyDEPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003f94:	00005517          	auipc	a0,0x5
    80003f98:	3b450513          	addi	a0,a0,948 # 80009348 <_ZTV1C+0x28>
    80003f9c:	fffff097          	auipc	ra,0xfffff
    80003fa0:	260080e7          	jalr	608(ra) # 800031fc <_Z11printStringPKc>
    80003fa4:	00000613          	li	a2,0
    80003fa8:	00a00593          	li	a1,10
    80003fac:	00048513          	mv	a0,s1
    80003fb0:	fffff097          	auipc	ra,0xfffff
    80003fb4:	3fc080e7          	jalr	1020(ra) # 800033ac <_Z8printIntiii>
    80003fb8:	00005517          	auipc	a0,0x5
    80003fbc:	67850513          	addi	a0,a0,1656 # 80009630 <_ZTV7WorkerD+0x168>
    80003fc0:	fffff097          	auipc	ra,0xfffff
    80003fc4:	23c080e7          	jalr	572(ra) # 800031fc <_Z11printStringPKc>
    for (; i < 13; i++) {
    80003fc8:	0014849b          	addiw	s1,s1,1
    80003fcc:	0ff4f493          	andi	s1,s1,255
    80003fd0:	00c00793          	li	a5,12
    80003fd4:	fc97f0e3          	bgeu	a5,s1,80003f94 <_ZN7WorkerD11workerBodyDEPv+0x20>
    }

    printString("D: dispatch\n");
    80003fd8:	00005517          	auipc	a0,0x5
    80003fdc:	37850513          	addi	a0,a0,888 # 80009350 <_ZTV1C+0x30>
    80003fe0:	fffff097          	auipc	ra,0xfffff
    80003fe4:	21c080e7          	jalr	540(ra) # 800031fc <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80003fe8:	00500313          	li	t1,5
    thread_dispatch();
    80003fec:	00002097          	auipc	ra,0x2
    80003ff0:	ad8080e7          	jalr	-1320(ra) # 80005ac4 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    80003ff4:	01000513          	li	a0,16
    80003ff8:	00000097          	auipc	ra,0x0
    80003ffc:	be8080e7          	jalr	-1048(ra) # 80003be0 <_ZL9fibonaccim>
    80004000:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80004004:	00005517          	auipc	a0,0x5
    80004008:	35c50513          	addi	a0,a0,860 # 80009360 <_ZTV1C+0x40>
    8000400c:	fffff097          	auipc	ra,0xfffff
    80004010:	1f0080e7          	jalr	496(ra) # 800031fc <_Z11printStringPKc>
    80004014:	00000613          	li	a2,0
    80004018:	00a00593          	li	a1,10
    8000401c:	0009051b          	sext.w	a0,s2
    80004020:	fffff097          	auipc	ra,0xfffff
    80004024:	38c080e7          	jalr	908(ra) # 800033ac <_Z8printIntiii>
    80004028:	00005517          	auipc	a0,0x5
    8000402c:	60850513          	addi	a0,a0,1544 # 80009630 <_ZTV7WorkerD+0x168>
    80004030:	fffff097          	auipc	ra,0xfffff
    80004034:	1cc080e7          	jalr	460(ra) # 800031fc <_Z11printStringPKc>
    80004038:	0400006f          	j	80004078 <_ZN7WorkerD11workerBodyDEPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    8000403c:	00005517          	auipc	a0,0x5
    80004040:	30c50513          	addi	a0,a0,780 # 80009348 <_ZTV1C+0x28>
    80004044:	fffff097          	auipc	ra,0xfffff
    80004048:	1b8080e7          	jalr	440(ra) # 800031fc <_Z11printStringPKc>
    8000404c:	00000613          	li	a2,0
    80004050:	00a00593          	li	a1,10
    80004054:	00048513          	mv	a0,s1
    80004058:	fffff097          	auipc	ra,0xfffff
    8000405c:	354080e7          	jalr	852(ra) # 800033ac <_Z8printIntiii>
    80004060:	00005517          	auipc	a0,0x5
    80004064:	5d050513          	addi	a0,a0,1488 # 80009630 <_ZTV7WorkerD+0x168>
    80004068:	fffff097          	auipc	ra,0xfffff
    8000406c:	194080e7          	jalr	404(ra) # 800031fc <_Z11printStringPKc>
    for (; i < 16; i++) {
    80004070:	0014849b          	addiw	s1,s1,1
    80004074:	0ff4f493          	andi	s1,s1,255
    80004078:	00f00793          	li	a5,15
    8000407c:	fc97f0e3          	bgeu	a5,s1,8000403c <_ZN7WorkerD11workerBodyDEPv+0xc8>
    }

    printString("D finished!\n");
    80004080:	00005517          	auipc	a0,0x5
    80004084:	2f050513          	addi	a0,a0,752 # 80009370 <_ZTV1C+0x50>
    80004088:	fffff097          	auipc	ra,0xfffff
    8000408c:	174080e7          	jalr	372(ra) # 800031fc <_Z11printStringPKc>
    finishedD = true;
    80004090:	00100793          	li	a5,1
    80004094:	00008717          	auipc	a4,0x8
    80004098:	8ef70723          	sb	a5,-1810(a4) # 8000b982 <_ZL9finishedD>
    thread_dispatch();
    8000409c:	00002097          	auipc	ra,0x2
    800040a0:	a28080e7          	jalr	-1496(ra) # 80005ac4 <_Z15thread_dispatchv>
}
    800040a4:	01813083          	ld	ra,24(sp)
    800040a8:	01013403          	ld	s0,16(sp)
    800040ac:	00813483          	ld	s1,8(sp)
    800040b0:	00013903          	ld	s2,0(sp)
    800040b4:	02010113          	addi	sp,sp,32
    800040b8:	00008067          	ret

00000000800040bc <_Z20Threads_CPP_API_testv>:


void Threads_CPP_API_test() {
    800040bc:	fc010113          	addi	sp,sp,-64
    800040c0:	02113c23          	sd	ra,56(sp)
    800040c4:	02813823          	sd	s0,48(sp)
    800040c8:	02913423          	sd	s1,40(sp)
    800040cc:	03213023          	sd	s2,32(sp)
    800040d0:	04010413          	addi	s0,sp,64
    Thread* threads[4];

    threads[0] = new WorkerA();
    800040d4:	02000513          	li	a0,32
    800040d8:	00002097          	auipc	ra,0x2
    800040dc:	bf4080e7          	jalr	-1036(ra) # 80005ccc <_Znwm>
    800040e0:	00050493          	mv	s1,a0
    WorkerA():Thread() {}
    800040e4:	00002097          	auipc	ra,0x2
    800040e8:	d38080e7          	jalr	-712(ra) # 80005e1c <_ZN6ThreadC1Ev>
    800040ec:	00005797          	auipc	a5,0x5
    800040f0:	37478793          	addi	a5,a5,884 # 80009460 <_ZTV7WorkerA+0x10>
    800040f4:	00f4b023          	sd	a5,0(s1)
    threads[0] = new WorkerA();
    800040f8:	fc943023          	sd	s1,-64(s0)
    printString("ThreadA created\n");
    800040fc:	00005517          	auipc	a0,0x5
    80004100:	2e450513          	addi	a0,a0,740 # 800093e0 <_ZTV1C+0xc0>
    80004104:	fffff097          	auipc	ra,0xfffff
    80004108:	0f8080e7          	jalr	248(ra) # 800031fc <_Z11printStringPKc>

    threads[1] = new WorkerB();
    8000410c:	02000513          	li	a0,32
    80004110:	00002097          	auipc	ra,0x2
    80004114:	bbc080e7          	jalr	-1092(ra) # 80005ccc <_Znwm>
    80004118:	00050493          	mv	s1,a0
    WorkerB():Thread() {}
    8000411c:	00002097          	auipc	ra,0x2
    80004120:	d00080e7          	jalr	-768(ra) # 80005e1c <_ZN6ThreadC1Ev>
    80004124:	00005797          	auipc	a5,0x5
    80004128:	36478793          	addi	a5,a5,868 # 80009488 <_ZTV7WorkerB+0x10>
    8000412c:	00f4b023          	sd	a5,0(s1)
    threads[1] = new WorkerB();
    80004130:	fc943423          	sd	s1,-56(s0)
    printString("ThreadB created\n");
    80004134:	00005517          	auipc	a0,0x5
    80004138:	2c450513          	addi	a0,a0,708 # 800093f8 <_ZTV1C+0xd8>
    8000413c:	fffff097          	auipc	ra,0xfffff
    80004140:	0c0080e7          	jalr	192(ra) # 800031fc <_Z11printStringPKc>

    threads[2] = new WorkerC();
    80004144:	02000513          	li	a0,32
    80004148:	00002097          	auipc	ra,0x2
    8000414c:	b84080e7          	jalr	-1148(ra) # 80005ccc <_Znwm>
    80004150:	00050493          	mv	s1,a0
    WorkerC():Thread() {}
    80004154:	00002097          	auipc	ra,0x2
    80004158:	cc8080e7          	jalr	-824(ra) # 80005e1c <_ZN6ThreadC1Ev>
    8000415c:	00005797          	auipc	a5,0x5
    80004160:	35478793          	addi	a5,a5,852 # 800094b0 <_ZTV7WorkerC+0x10>
    80004164:	00f4b023          	sd	a5,0(s1)
    threads[2] = new WorkerC();
    80004168:	fc943823          	sd	s1,-48(s0)
    printString("ThreadC created\n");
    8000416c:	00005517          	auipc	a0,0x5
    80004170:	2a450513          	addi	a0,a0,676 # 80009410 <_ZTV1C+0xf0>
    80004174:	fffff097          	auipc	ra,0xfffff
    80004178:	088080e7          	jalr	136(ra) # 800031fc <_Z11printStringPKc>

    threads[3] = new WorkerD();
    8000417c:	02000513          	li	a0,32
    80004180:	00002097          	auipc	ra,0x2
    80004184:	b4c080e7          	jalr	-1204(ra) # 80005ccc <_Znwm>
    80004188:	00050493          	mv	s1,a0
    WorkerD():Thread() {}
    8000418c:	00002097          	auipc	ra,0x2
    80004190:	c90080e7          	jalr	-880(ra) # 80005e1c <_ZN6ThreadC1Ev>
    80004194:	00005797          	auipc	a5,0x5
    80004198:	34478793          	addi	a5,a5,836 # 800094d8 <_ZTV7WorkerD+0x10>
    8000419c:	00f4b023          	sd	a5,0(s1)
    threads[3] = new WorkerD();
    800041a0:	fc943c23          	sd	s1,-40(s0)
    printString("ThreadD created\n");
    800041a4:	00005517          	auipc	a0,0x5
    800041a8:	28450513          	addi	a0,a0,644 # 80009428 <_ZTV1C+0x108>
    800041ac:	fffff097          	auipc	ra,0xfffff
    800041b0:	050080e7          	jalr	80(ra) # 800031fc <_Z11printStringPKc>

    for(int i=0; i<4; i++) {
    800041b4:	00000493          	li	s1,0
    800041b8:	00300793          	li	a5,3
    800041bc:	0297c663          	blt	a5,s1,800041e8 <_Z20Threads_CPP_API_testv+0x12c>
        threads[i]->start();
    800041c0:	00349793          	slli	a5,s1,0x3
    800041c4:	fe040713          	addi	a4,s0,-32
    800041c8:	00f707b3          	add	a5,a4,a5
    800041cc:	fe07b503          	ld	a0,-32(a5)
    800041d0:	00002097          	auipc	ra,0x2
    800041d4:	c84080e7          	jalr	-892(ra) # 80005e54 <_ZN6Thread5startEv>
    for(int i=0; i<4; i++) {
    800041d8:	0014849b          	addiw	s1,s1,1
    800041dc:	fddff06f          	j	800041b8 <_Z20Threads_CPP_API_testv+0xfc>
    }

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        Thread::dispatch();
    800041e0:	00002097          	auipc	ra,0x2
    800041e4:	ca8080e7          	jalr	-856(ra) # 80005e88 <_ZN6Thread8dispatchEv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    800041e8:	00007797          	auipc	a5,0x7
    800041ec:	79d7c783          	lbu	a5,1949(a5) # 8000b985 <_ZL9finishedA>
    800041f0:	fe0788e3          	beqz	a5,800041e0 <_Z20Threads_CPP_API_testv+0x124>
    800041f4:	00007797          	auipc	a5,0x7
    800041f8:	7907c783          	lbu	a5,1936(a5) # 8000b984 <_ZL9finishedB>
    800041fc:	fe0782e3          	beqz	a5,800041e0 <_Z20Threads_CPP_API_testv+0x124>
    80004200:	00007797          	auipc	a5,0x7
    80004204:	7837c783          	lbu	a5,1923(a5) # 8000b983 <_ZL9finishedC>
    80004208:	fc078ce3          	beqz	a5,800041e0 <_Z20Threads_CPP_API_testv+0x124>
    8000420c:	00007797          	auipc	a5,0x7
    80004210:	7767c783          	lbu	a5,1910(a5) # 8000b982 <_ZL9finishedD>
    80004214:	fc0786e3          	beqz	a5,800041e0 <_Z20Threads_CPP_API_testv+0x124>
    80004218:	fc040493          	addi	s1,s0,-64
    8000421c:	0080006f          	j	80004224 <_Z20Threads_CPP_API_testv+0x168>
    }

    for (auto thread: threads) { delete thread; }
    80004220:	00848493          	addi	s1,s1,8
    80004224:	fe040793          	addi	a5,s0,-32
    80004228:	08f48663          	beq	s1,a5,800042b4 <_Z20Threads_CPP_API_testv+0x1f8>
    8000422c:	0004b503          	ld	a0,0(s1)
    80004230:	fe0508e3          	beqz	a0,80004220 <_Z20Threads_CPP_API_testv+0x164>
    80004234:	00053783          	ld	a5,0(a0)
    80004238:	0107b783          	ld	a5,16(a5)
    8000423c:	000780e7          	jalr	a5
    80004240:	fe1ff06f          	j	80004220 <_Z20Threads_CPP_API_testv+0x164>
    threads[0] = new WorkerA();
    80004244:	00050913          	mv	s2,a0
    80004248:	00048513          	mv	a0,s1
    8000424c:	00002097          	auipc	ra,0x2
    80004250:	ad0080e7          	jalr	-1328(ra) # 80005d1c <_ZdlPv>
    80004254:	00090513          	mv	a0,s2
    80004258:	00009097          	auipc	ra,0x9
    8000425c:	890080e7          	jalr	-1904(ra) # 8000cae8 <_Unwind_Resume>
    threads[1] = new WorkerB();
    80004260:	00050913          	mv	s2,a0
    80004264:	00048513          	mv	a0,s1
    80004268:	00002097          	auipc	ra,0x2
    8000426c:	ab4080e7          	jalr	-1356(ra) # 80005d1c <_ZdlPv>
    80004270:	00090513          	mv	a0,s2
    80004274:	00009097          	auipc	ra,0x9
    80004278:	874080e7          	jalr	-1932(ra) # 8000cae8 <_Unwind_Resume>
    threads[2] = new WorkerC();
    8000427c:	00050913          	mv	s2,a0
    80004280:	00048513          	mv	a0,s1
    80004284:	00002097          	auipc	ra,0x2
    80004288:	a98080e7          	jalr	-1384(ra) # 80005d1c <_ZdlPv>
    8000428c:	00090513          	mv	a0,s2
    80004290:	00009097          	auipc	ra,0x9
    80004294:	858080e7          	jalr	-1960(ra) # 8000cae8 <_Unwind_Resume>
    threads[3] = new WorkerD();
    80004298:	00050913          	mv	s2,a0
    8000429c:	00048513          	mv	a0,s1
    800042a0:	00002097          	auipc	ra,0x2
    800042a4:	a7c080e7          	jalr	-1412(ra) # 80005d1c <_ZdlPv>
    800042a8:	00090513          	mv	a0,s2
    800042ac:	00009097          	auipc	ra,0x9
    800042b0:	83c080e7          	jalr	-1988(ra) # 8000cae8 <_Unwind_Resume>
}
    800042b4:	03813083          	ld	ra,56(sp)
    800042b8:	03013403          	ld	s0,48(sp)
    800042bc:	02813483          	ld	s1,40(sp)
    800042c0:	02013903          	ld	s2,32(sp)
    800042c4:	04010113          	addi	sp,sp,64
    800042c8:	00008067          	ret

00000000800042cc <_ZN7WorkerAD1Ev>:
class WorkerA: public Thread {
    800042cc:	ff010113          	addi	sp,sp,-16
    800042d0:	00113423          	sd	ra,8(sp)
    800042d4:	00813023          	sd	s0,0(sp)
    800042d8:	01010413          	addi	s0,sp,16
    800042dc:	00005797          	auipc	a5,0x5
    800042e0:	18478793          	addi	a5,a5,388 # 80009460 <_ZTV7WorkerA+0x10>
    800042e4:	00f53023          	sd	a5,0(a0)
    800042e8:	00002097          	auipc	ra,0x2
    800042ec:	95c080e7          	jalr	-1700(ra) # 80005c44 <_ZN6ThreadD1Ev>
    800042f0:	00813083          	ld	ra,8(sp)
    800042f4:	00013403          	ld	s0,0(sp)
    800042f8:	01010113          	addi	sp,sp,16
    800042fc:	00008067          	ret

0000000080004300 <_ZN7WorkerAD0Ev>:
    80004300:	fe010113          	addi	sp,sp,-32
    80004304:	00113c23          	sd	ra,24(sp)
    80004308:	00813823          	sd	s0,16(sp)
    8000430c:	00913423          	sd	s1,8(sp)
    80004310:	02010413          	addi	s0,sp,32
    80004314:	00050493          	mv	s1,a0
    80004318:	00005797          	auipc	a5,0x5
    8000431c:	14878793          	addi	a5,a5,328 # 80009460 <_ZTV7WorkerA+0x10>
    80004320:	00f53023          	sd	a5,0(a0)
    80004324:	00002097          	auipc	ra,0x2
    80004328:	920080e7          	jalr	-1760(ra) # 80005c44 <_ZN6ThreadD1Ev>
    8000432c:	00048513          	mv	a0,s1
    80004330:	00002097          	auipc	ra,0x2
    80004334:	9ec080e7          	jalr	-1556(ra) # 80005d1c <_ZdlPv>
    80004338:	01813083          	ld	ra,24(sp)
    8000433c:	01013403          	ld	s0,16(sp)
    80004340:	00813483          	ld	s1,8(sp)
    80004344:	02010113          	addi	sp,sp,32
    80004348:	00008067          	ret

000000008000434c <_ZN7WorkerBD1Ev>:
class WorkerB: public Thread {
    8000434c:	ff010113          	addi	sp,sp,-16
    80004350:	00113423          	sd	ra,8(sp)
    80004354:	00813023          	sd	s0,0(sp)
    80004358:	01010413          	addi	s0,sp,16
    8000435c:	00005797          	auipc	a5,0x5
    80004360:	12c78793          	addi	a5,a5,300 # 80009488 <_ZTV7WorkerB+0x10>
    80004364:	00f53023          	sd	a5,0(a0)
    80004368:	00002097          	auipc	ra,0x2
    8000436c:	8dc080e7          	jalr	-1828(ra) # 80005c44 <_ZN6ThreadD1Ev>
    80004370:	00813083          	ld	ra,8(sp)
    80004374:	00013403          	ld	s0,0(sp)
    80004378:	01010113          	addi	sp,sp,16
    8000437c:	00008067          	ret

0000000080004380 <_ZN7WorkerBD0Ev>:
    80004380:	fe010113          	addi	sp,sp,-32
    80004384:	00113c23          	sd	ra,24(sp)
    80004388:	00813823          	sd	s0,16(sp)
    8000438c:	00913423          	sd	s1,8(sp)
    80004390:	02010413          	addi	s0,sp,32
    80004394:	00050493          	mv	s1,a0
    80004398:	00005797          	auipc	a5,0x5
    8000439c:	0f078793          	addi	a5,a5,240 # 80009488 <_ZTV7WorkerB+0x10>
    800043a0:	00f53023          	sd	a5,0(a0)
    800043a4:	00002097          	auipc	ra,0x2
    800043a8:	8a0080e7          	jalr	-1888(ra) # 80005c44 <_ZN6ThreadD1Ev>
    800043ac:	00048513          	mv	a0,s1
    800043b0:	00002097          	auipc	ra,0x2
    800043b4:	96c080e7          	jalr	-1684(ra) # 80005d1c <_ZdlPv>
    800043b8:	01813083          	ld	ra,24(sp)
    800043bc:	01013403          	ld	s0,16(sp)
    800043c0:	00813483          	ld	s1,8(sp)
    800043c4:	02010113          	addi	sp,sp,32
    800043c8:	00008067          	ret

00000000800043cc <_ZN7WorkerCD1Ev>:
class WorkerC: public Thread {
    800043cc:	ff010113          	addi	sp,sp,-16
    800043d0:	00113423          	sd	ra,8(sp)
    800043d4:	00813023          	sd	s0,0(sp)
    800043d8:	01010413          	addi	s0,sp,16
    800043dc:	00005797          	auipc	a5,0x5
    800043e0:	0d478793          	addi	a5,a5,212 # 800094b0 <_ZTV7WorkerC+0x10>
    800043e4:	00f53023          	sd	a5,0(a0)
    800043e8:	00002097          	auipc	ra,0x2
    800043ec:	85c080e7          	jalr	-1956(ra) # 80005c44 <_ZN6ThreadD1Ev>
    800043f0:	00813083          	ld	ra,8(sp)
    800043f4:	00013403          	ld	s0,0(sp)
    800043f8:	01010113          	addi	sp,sp,16
    800043fc:	00008067          	ret

0000000080004400 <_ZN7WorkerCD0Ev>:
    80004400:	fe010113          	addi	sp,sp,-32
    80004404:	00113c23          	sd	ra,24(sp)
    80004408:	00813823          	sd	s0,16(sp)
    8000440c:	00913423          	sd	s1,8(sp)
    80004410:	02010413          	addi	s0,sp,32
    80004414:	00050493          	mv	s1,a0
    80004418:	00005797          	auipc	a5,0x5
    8000441c:	09878793          	addi	a5,a5,152 # 800094b0 <_ZTV7WorkerC+0x10>
    80004420:	00f53023          	sd	a5,0(a0)
    80004424:	00002097          	auipc	ra,0x2
    80004428:	820080e7          	jalr	-2016(ra) # 80005c44 <_ZN6ThreadD1Ev>
    8000442c:	00048513          	mv	a0,s1
    80004430:	00002097          	auipc	ra,0x2
    80004434:	8ec080e7          	jalr	-1812(ra) # 80005d1c <_ZdlPv>
    80004438:	01813083          	ld	ra,24(sp)
    8000443c:	01013403          	ld	s0,16(sp)
    80004440:	00813483          	ld	s1,8(sp)
    80004444:	02010113          	addi	sp,sp,32
    80004448:	00008067          	ret

000000008000444c <_ZN7WorkerDD1Ev>:
class WorkerD: public Thread {
    8000444c:	ff010113          	addi	sp,sp,-16
    80004450:	00113423          	sd	ra,8(sp)
    80004454:	00813023          	sd	s0,0(sp)
    80004458:	01010413          	addi	s0,sp,16
    8000445c:	00005797          	auipc	a5,0x5
    80004460:	07c78793          	addi	a5,a5,124 # 800094d8 <_ZTV7WorkerD+0x10>
    80004464:	00f53023          	sd	a5,0(a0)
    80004468:	00001097          	auipc	ra,0x1
    8000446c:	7dc080e7          	jalr	2012(ra) # 80005c44 <_ZN6ThreadD1Ev>
    80004470:	00813083          	ld	ra,8(sp)
    80004474:	00013403          	ld	s0,0(sp)
    80004478:	01010113          	addi	sp,sp,16
    8000447c:	00008067          	ret

0000000080004480 <_ZN7WorkerDD0Ev>:
    80004480:	fe010113          	addi	sp,sp,-32
    80004484:	00113c23          	sd	ra,24(sp)
    80004488:	00813823          	sd	s0,16(sp)
    8000448c:	00913423          	sd	s1,8(sp)
    80004490:	02010413          	addi	s0,sp,32
    80004494:	00050493          	mv	s1,a0
    80004498:	00005797          	auipc	a5,0x5
    8000449c:	04078793          	addi	a5,a5,64 # 800094d8 <_ZTV7WorkerD+0x10>
    800044a0:	00f53023          	sd	a5,0(a0)
    800044a4:	00001097          	auipc	ra,0x1
    800044a8:	7a0080e7          	jalr	1952(ra) # 80005c44 <_ZN6ThreadD1Ev>
    800044ac:	00048513          	mv	a0,s1
    800044b0:	00002097          	auipc	ra,0x2
    800044b4:	86c080e7          	jalr	-1940(ra) # 80005d1c <_ZdlPv>
    800044b8:	01813083          	ld	ra,24(sp)
    800044bc:	01013403          	ld	s0,16(sp)
    800044c0:	00813483          	ld	s1,8(sp)
    800044c4:	02010113          	addi	sp,sp,32
    800044c8:	00008067          	ret

00000000800044cc <_ZN7WorkerA3runEv>:
    void run() override {
    800044cc:	ff010113          	addi	sp,sp,-16
    800044d0:	00113423          	sd	ra,8(sp)
    800044d4:	00813023          	sd	s0,0(sp)
    800044d8:	01010413          	addi	s0,sp,16
        workerBodyA(nullptr);
    800044dc:	00000593          	li	a1,0
    800044e0:	fffff097          	auipc	ra,0xfffff
    800044e4:	774080e7          	jalr	1908(ra) # 80003c54 <_ZN7WorkerA11workerBodyAEPv>
    }
    800044e8:	00813083          	ld	ra,8(sp)
    800044ec:	00013403          	ld	s0,0(sp)
    800044f0:	01010113          	addi	sp,sp,16
    800044f4:	00008067          	ret

00000000800044f8 <_ZN7WorkerB3runEv>:
    void run() override {
    800044f8:	ff010113          	addi	sp,sp,-16
    800044fc:	00113423          	sd	ra,8(sp)
    80004500:	00813023          	sd	s0,0(sp)
    80004504:	01010413          	addi	s0,sp,16
        workerBodyB(nullptr);
    80004508:	00000593          	li	a1,0
    8000450c:	00000097          	auipc	ra,0x0
    80004510:	814080e7          	jalr	-2028(ra) # 80003d20 <_ZN7WorkerB11workerBodyBEPv>
    }
    80004514:	00813083          	ld	ra,8(sp)
    80004518:	00013403          	ld	s0,0(sp)
    8000451c:	01010113          	addi	sp,sp,16
    80004520:	00008067          	ret

0000000080004524 <_ZN7WorkerC3runEv>:
    void run() override {
    80004524:	ff010113          	addi	sp,sp,-16
    80004528:	00113423          	sd	ra,8(sp)
    8000452c:	00813023          	sd	s0,0(sp)
    80004530:	01010413          	addi	s0,sp,16
        workerBodyC(nullptr);
    80004534:	00000593          	li	a1,0
    80004538:	00000097          	auipc	ra,0x0
    8000453c:	8bc080e7          	jalr	-1860(ra) # 80003df4 <_ZN7WorkerC11workerBodyCEPv>
    }
    80004540:	00813083          	ld	ra,8(sp)
    80004544:	00013403          	ld	s0,0(sp)
    80004548:	01010113          	addi	sp,sp,16
    8000454c:	00008067          	ret

0000000080004550 <_ZN7WorkerD3runEv>:
    void run() override {
    80004550:	ff010113          	addi	sp,sp,-16
    80004554:	00113423          	sd	ra,8(sp)
    80004558:	00813023          	sd	s0,0(sp)
    8000455c:	01010413          	addi	s0,sp,16
        workerBodyD(nullptr);
    80004560:	00000593          	li	a1,0
    80004564:	00000097          	auipc	ra,0x0
    80004568:	a10080e7          	jalr	-1520(ra) # 80003f74 <_ZN7WorkerD11workerBodyDEPv>
    }
    8000456c:	00813083          	ld	ra,8(sp)
    80004570:	00013403          	ld	s0,0(sp)
    80004574:	01010113          	addi	sp,sp,16
    80004578:	00008067          	ret

000000008000457c <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    8000457c:	fe010113          	addi	sp,sp,-32
    80004580:	00113c23          	sd	ra,24(sp)
    80004584:	00813823          	sd	s0,16(sp)
    80004588:	00913423          	sd	s1,8(sp)
    8000458c:	01213023          	sd	s2,0(sp)
    80004590:	02010413          	addi	s0,sp,32
    80004594:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80004598:	00100793          	li	a5,1
    8000459c:	02a7f863          	bgeu	a5,a0,800045cc <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    800045a0:	00a00793          	li	a5,10
    800045a4:	02f577b3          	remu	a5,a0,a5
    800045a8:	02078e63          	beqz	a5,800045e4 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    800045ac:	fff48513          	addi	a0,s1,-1
    800045b0:	00000097          	auipc	ra,0x0
    800045b4:	fcc080e7          	jalr	-52(ra) # 8000457c <_ZL9fibonaccim>
    800045b8:	00050913          	mv	s2,a0
    800045bc:	ffe48513          	addi	a0,s1,-2
    800045c0:	00000097          	auipc	ra,0x0
    800045c4:	fbc080e7          	jalr	-68(ra) # 8000457c <_ZL9fibonaccim>
    800045c8:	00a90533          	add	a0,s2,a0
}
    800045cc:	01813083          	ld	ra,24(sp)
    800045d0:	01013403          	ld	s0,16(sp)
    800045d4:	00813483          	ld	s1,8(sp)
    800045d8:	00013903          	ld	s2,0(sp)
    800045dc:	02010113          	addi	sp,sp,32
    800045e0:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    800045e4:	00001097          	auipc	ra,0x1
    800045e8:	4e0080e7          	jalr	1248(ra) # 80005ac4 <_Z15thread_dispatchv>
    800045ec:	fc1ff06f          	j	800045ac <_ZL9fibonaccim+0x30>

00000000800045f0 <_ZL11workerBodyDPv>:
    printString("A finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    800045f0:	fe010113          	addi	sp,sp,-32
    800045f4:	00113c23          	sd	ra,24(sp)
    800045f8:	00813823          	sd	s0,16(sp)
    800045fc:	00913423          	sd	s1,8(sp)
    80004600:	01213023          	sd	s2,0(sp)
    80004604:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80004608:	00a00493          	li	s1,10
    8000460c:	0400006f          	j	8000464c <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80004610:	00005517          	auipc	a0,0x5
    80004614:	d3850513          	addi	a0,a0,-712 # 80009348 <_ZTV1C+0x28>
    80004618:	fffff097          	auipc	ra,0xfffff
    8000461c:	be4080e7          	jalr	-1052(ra) # 800031fc <_Z11printStringPKc>
    80004620:	00000613          	li	a2,0
    80004624:	00a00593          	li	a1,10
    80004628:	00048513          	mv	a0,s1
    8000462c:	fffff097          	auipc	ra,0xfffff
    80004630:	d80080e7          	jalr	-640(ra) # 800033ac <_Z8printIntiii>
    80004634:	00005517          	auipc	a0,0x5
    80004638:	ffc50513          	addi	a0,a0,-4 # 80009630 <_ZTV7WorkerD+0x168>
    8000463c:	fffff097          	auipc	ra,0xfffff
    80004640:	bc0080e7          	jalr	-1088(ra) # 800031fc <_Z11printStringPKc>
    for (; i < 13; i++) {
    80004644:	0014849b          	addiw	s1,s1,1
    80004648:	0ff4f493          	andi	s1,s1,255
    8000464c:	00c00793          	li	a5,12
    80004650:	fc97f0e3          	bgeu	a5,s1,80004610 <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    80004654:	00005517          	auipc	a0,0x5
    80004658:	cfc50513          	addi	a0,a0,-772 # 80009350 <_ZTV1C+0x30>
    8000465c:	fffff097          	auipc	ra,0xfffff
    80004660:	ba0080e7          	jalr	-1120(ra) # 800031fc <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80004664:	00500313          	li	t1,5
    thread_dispatch();
    80004668:	00001097          	auipc	ra,0x1
    8000466c:	45c080e7          	jalr	1116(ra) # 80005ac4 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    80004670:	01000513          	li	a0,16
    80004674:	00000097          	auipc	ra,0x0
    80004678:	f08080e7          	jalr	-248(ra) # 8000457c <_ZL9fibonaccim>
    8000467c:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80004680:	00005517          	auipc	a0,0x5
    80004684:	ce050513          	addi	a0,a0,-800 # 80009360 <_ZTV1C+0x40>
    80004688:	fffff097          	auipc	ra,0xfffff
    8000468c:	b74080e7          	jalr	-1164(ra) # 800031fc <_Z11printStringPKc>
    80004690:	00000613          	li	a2,0
    80004694:	00a00593          	li	a1,10
    80004698:	0009051b          	sext.w	a0,s2
    8000469c:	fffff097          	auipc	ra,0xfffff
    800046a0:	d10080e7          	jalr	-752(ra) # 800033ac <_Z8printIntiii>
    800046a4:	00005517          	auipc	a0,0x5
    800046a8:	f8c50513          	addi	a0,a0,-116 # 80009630 <_ZTV7WorkerD+0x168>
    800046ac:	fffff097          	auipc	ra,0xfffff
    800046b0:	b50080e7          	jalr	-1200(ra) # 800031fc <_Z11printStringPKc>
    800046b4:	0400006f          	j	800046f4 <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    800046b8:	00005517          	auipc	a0,0x5
    800046bc:	c9050513          	addi	a0,a0,-880 # 80009348 <_ZTV1C+0x28>
    800046c0:	fffff097          	auipc	ra,0xfffff
    800046c4:	b3c080e7          	jalr	-1220(ra) # 800031fc <_Z11printStringPKc>
    800046c8:	00000613          	li	a2,0
    800046cc:	00a00593          	li	a1,10
    800046d0:	00048513          	mv	a0,s1
    800046d4:	fffff097          	auipc	ra,0xfffff
    800046d8:	cd8080e7          	jalr	-808(ra) # 800033ac <_Z8printIntiii>
    800046dc:	00005517          	auipc	a0,0x5
    800046e0:	f5450513          	addi	a0,a0,-172 # 80009630 <_ZTV7WorkerD+0x168>
    800046e4:	fffff097          	auipc	ra,0xfffff
    800046e8:	b18080e7          	jalr	-1256(ra) # 800031fc <_Z11printStringPKc>
    for (; i < 16; i++) {
    800046ec:	0014849b          	addiw	s1,s1,1
    800046f0:	0ff4f493          	andi	s1,s1,255
    800046f4:	00f00793          	li	a5,15
    800046f8:	fc97f0e3          	bgeu	a5,s1,800046b8 <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    800046fc:	00005517          	auipc	a0,0x5
    80004700:	c7450513          	addi	a0,a0,-908 # 80009370 <_ZTV1C+0x50>
    80004704:	fffff097          	auipc	ra,0xfffff
    80004708:	af8080e7          	jalr	-1288(ra) # 800031fc <_Z11printStringPKc>
    finishedD = true;
    8000470c:	00100793          	li	a5,1
    80004710:	00007717          	auipc	a4,0x7
    80004714:	26f70b23          	sb	a5,630(a4) # 8000b986 <_ZL9finishedD>
    thread_dispatch();
    80004718:	00001097          	auipc	ra,0x1
    8000471c:	3ac080e7          	jalr	940(ra) # 80005ac4 <_Z15thread_dispatchv>
}
    80004720:	01813083          	ld	ra,24(sp)
    80004724:	01013403          	ld	s0,16(sp)
    80004728:	00813483          	ld	s1,8(sp)
    8000472c:	00013903          	ld	s2,0(sp)
    80004730:	02010113          	addi	sp,sp,32
    80004734:	00008067          	ret

0000000080004738 <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    80004738:	fe010113          	addi	sp,sp,-32
    8000473c:	00113c23          	sd	ra,24(sp)
    80004740:	00813823          	sd	s0,16(sp)
    80004744:	00913423          	sd	s1,8(sp)
    80004748:	01213023          	sd	s2,0(sp)
    8000474c:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80004750:	00000493          	li	s1,0
    80004754:	0400006f          	j	80004794 <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    80004758:	00005517          	auipc	a0,0x5
    8000475c:	c2850513          	addi	a0,a0,-984 # 80009380 <_ZTV1C+0x60>
    80004760:	fffff097          	auipc	ra,0xfffff
    80004764:	a9c080e7          	jalr	-1380(ra) # 800031fc <_Z11printStringPKc>
    80004768:	00000613          	li	a2,0
    8000476c:	00a00593          	li	a1,10
    80004770:	00048513          	mv	a0,s1
    80004774:	fffff097          	auipc	ra,0xfffff
    80004778:	c38080e7          	jalr	-968(ra) # 800033ac <_Z8printIntiii>
    8000477c:	00005517          	auipc	a0,0x5
    80004780:	eb450513          	addi	a0,a0,-332 # 80009630 <_ZTV7WorkerD+0x168>
    80004784:	fffff097          	auipc	ra,0xfffff
    80004788:	a78080e7          	jalr	-1416(ra) # 800031fc <_Z11printStringPKc>
    for (; i < 3; i++) {
    8000478c:	0014849b          	addiw	s1,s1,1
    80004790:	0ff4f493          	andi	s1,s1,255
    80004794:	00200793          	li	a5,2
    80004798:	fc97f0e3          	bgeu	a5,s1,80004758 <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    8000479c:	00005517          	auipc	a0,0x5
    800047a0:	bec50513          	addi	a0,a0,-1044 # 80009388 <_ZTV1C+0x68>
    800047a4:	fffff097          	auipc	ra,0xfffff
    800047a8:	a58080e7          	jalr	-1448(ra) # 800031fc <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    800047ac:	00700313          	li	t1,7
    thread_dispatch();
    800047b0:	00001097          	auipc	ra,0x1
    800047b4:	314080e7          	jalr	788(ra) # 80005ac4 <_Z15thread_dispatchv>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    800047b8:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    800047bc:	00005517          	auipc	a0,0x5
    800047c0:	bdc50513          	addi	a0,a0,-1060 # 80009398 <_ZTV1C+0x78>
    800047c4:	fffff097          	auipc	ra,0xfffff
    800047c8:	a38080e7          	jalr	-1480(ra) # 800031fc <_Z11printStringPKc>
    800047cc:	00000613          	li	a2,0
    800047d0:	00a00593          	li	a1,10
    800047d4:	0009051b          	sext.w	a0,s2
    800047d8:	fffff097          	auipc	ra,0xfffff
    800047dc:	bd4080e7          	jalr	-1068(ra) # 800033ac <_Z8printIntiii>
    800047e0:	00005517          	auipc	a0,0x5
    800047e4:	e5050513          	addi	a0,a0,-432 # 80009630 <_ZTV7WorkerD+0x168>
    800047e8:	fffff097          	auipc	ra,0xfffff
    800047ec:	a14080e7          	jalr	-1516(ra) # 800031fc <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    800047f0:	00c00513          	li	a0,12
    800047f4:	00000097          	auipc	ra,0x0
    800047f8:	d88080e7          	jalr	-632(ra) # 8000457c <_ZL9fibonaccim>
    800047fc:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80004800:	00005517          	auipc	a0,0x5
    80004804:	ba050513          	addi	a0,a0,-1120 # 800093a0 <_ZTV1C+0x80>
    80004808:	fffff097          	auipc	ra,0xfffff
    8000480c:	9f4080e7          	jalr	-1548(ra) # 800031fc <_Z11printStringPKc>
    80004810:	00000613          	li	a2,0
    80004814:	00a00593          	li	a1,10
    80004818:	0009051b          	sext.w	a0,s2
    8000481c:	fffff097          	auipc	ra,0xfffff
    80004820:	b90080e7          	jalr	-1136(ra) # 800033ac <_Z8printIntiii>
    80004824:	00005517          	auipc	a0,0x5
    80004828:	e0c50513          	addi	a0,a0,-500 # 80009630 <_ZTV7WorkerD+0x168>
    8000482c:	fffff097          	auipc	ra,0xfffff
    80004830:	9d0080e7          	jalr	-1584(ra) # 800031fc <_Z11printStringPKc>
    80004834:	0400006f          	j	80004874 <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    80004838:	00005517          	auipc	a0,0x5
    8000483c:	b4850513          	addi	a0,a0,-1208 # 80009380 <_ZTV1C+0x60>
    80004840:	fffff097          	auipc	ra,0xfffff
    80004844:	9bc080e7          	jalr	-1604(ra) # 800031fc <_Z11printStringPKc>
    80004848:	00000613          	li	a2,0
    8000484c:	00a00593          	li	a1,10
    80004850:	00048513          	mv	a0,s1
    80004854:	fffff097          	auipc	ra,0xfffff
    80004858:	b58080e7          	jalr	-1192(ra) # 800033ac <_Z8printIntiii>
    8000485c:	00005517          	auipc	a0,0x5
    80004860:	dd450513          	addi	a0,a0,-556 # 80009630 <_ZTV7WorkerD+0x168>
    80004864:	fffff097          	auipc	ra,0xfffff
    80004868:	998080e7          	jalr	-1640(ra) # 800031fc <_Z11printStringPKc>
    for (; i < 6; i++) {
    8000486c:	0014849b          	addiw	s1,s1,1
    80004870:	0ff4f493          	andi	s1,s1,255
    80004874:	00500793          	li	a5,5
    80004878:	fc97f0e3          	bgeu	a5,s1,80004838 <_ZL11workerBodyCPv+0x100>
    printString("A finished!\n");
    8000487c:	00005517          	auipc	a0,0x5
    80004880:	b3450513          	addi	a0,a0,-1228 # 800093b0 <_ZTV1C+0x90>
    80004884:	fffff097          	auipc	ra,0xfffff
    80004888:	978080e7          	jalr	-1672(ra) # 800031fc <_Z11printStringPKc>
    finishedC = true;
    8000488c:	00100793          	li	a5,1
    80004890:	00007717          	auipc	a4,0x7
    80004894:	0ef70ba3          	sb	a5,247(a4) # 8000b987 <_ZL9finishedC>
    thread_dispatch();
    80004898:	00001097          	auipc	ra,0x1
    8000489c:	22c080e7          	jalr	556(ra) # 80005ac4 <_Z15thread_dispatchv>
}
    800048a0:	01813083          	ld	ra,24(sp)
    800048a4:	01013403          	ld	s0,16(sp)
    800048a8:	00813483          	ld	s1,8(sp)
    800048ac:	00013903          	ld	s2,0(sp)
    800048b0:	02010113          	addi	sp,sp,32
    800048b4:	00008067          	ret

00000000800048b8 <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    800048b8:	fe010113          	addi	sp,sp,-32
    800048bc:	00113c23          	sd	ra,24(sp)
    800048c0:	00813823          	sd	s0,16(sp)
    800048c4:	00913423          	sd	s1,8(sp)
    800048c8:	01213023          	sd	s2,0(sp)
    800048cc:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    800048d0:	00000913          	li	s2,0
    800048d4:	0380006f          	j	8000490c <_ZL11workerBodyBPv+0x54>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800048d8:	00170713          	addi	a4,a4,1
    800048dc:	000077b7          	lui	a5,0x7
    800048e0:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800048e4:	fee7fae3          	bgeu	a5,a4,800048d8 <_ZL11workerBodyBPv+0x20>
            thread_dispatch();
    800048e8:	00001097          	auipc	ra,0x1
    800048ec:	1dc080e7          	jalr	476(ra) # 80005ac4 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    800048f0:	00148493          	addi	s1,s1,1
    800048f4:	000027b7          	lui	a5,0x2
    800048f8:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800048fc:	0097e663          	bltu	a5,s1,80004908 <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004900:	00000713          	li	a4,0
    80004904:	fd9ff06f          	j	800048dc <_ZL11workerBodyBPv+0x24>
    for (uint64 i = 0; i < 16; i++) {
    80004908:	00190913          	addi	s2,s2,1
    8000490c:	00f00793          	li	a5,15
    80004910:	0527e063          	bltu	a5,s2,80004950 <_ZL11workerBodyBPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    80004914:	00005517          	auipc	a0,0x5
    80004918:	aac50513          	addi	a0,a0,-1364 # 800093c0 <_ZTV1C+0xa0>
    8000491c:	fffff097          	auipc	ra,0xfffff
    80004920:	8e0080e7          	jalr	-1824(ra) # 800031fc <_Z11printStringPKc>
    80004924:	00000613          	li	a2,0
    80004928:	00a00593          	li	a1,10
    8000492c:	0009051b          	sext.w	a0,s2
    80004930:	fffff097          	auipc	ra,0xfffff
    80004934:	a7c080e7          	jalr	-1412(ra) # 800033ac <_Z8printIntiii>
    80004938:	00005517          	auipc	a0,0x5
    8000493c:	cf850513          	addi	a0,a0,-776 # 80009630 <_ZTV7WorkerD+0x168>
    80004940:	fffff097          	auipc	ra,0xfffff
    80004944:	8bc080e7          	jalr	-1860(ra) # 800031fc <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80004948:	00000493          	li	s1,0
    8000494c:	fa9ff06f          	j	800048f4 <_ZL11workerBodyBPv+0x3c>
    printString("B finished!\n");
    80004950:	00005517          	auipc	a0,0x5
    80004954:	a7850513          	addi	a0,a0,-1416 # 800093c8 <_ZTV1C+0xa8>
    80004958:	fffff097          	auipc	ra,0xfffff
    8000495c:	8a4080e7          	jalr	-1884(ra) # 800031fc <_Z11printStringPKc>
    finishedB = true;
    80004960:	00100793          	li	a5,1
    80004964:	00007717          	auipc	a4,0x7
    80004968:	02f70223          	sb	a5,36(a4) # 8000b988 <_ZL9finishedB>
    thread_dispatch();
    8000496c:	00001097          	auipc	ra,0x1
    80004970:	158080e7          	jalr	344(ra) # 80005ac4 <_Z15thread_dispatchv>
}
    80004974:	01813083          	ld	ra,24(sp)
    80004978:	01013403          	ld	s0,16(sp)
    8000497c:	00813483          	ld	s1,8(sp)
    80004980:	00013903          	ld	s2,0(sp)
    80004984:	02010113          	addi	sp,sp,32
    80004988:	00008067          	ret

000000008000498c <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    8000498c:	fe010113          	addi	sp,sp,-32
    80004990:	00113c23          	sd	ra,24(sp)
    80004994:	00813823          	sd	s0,16(sp)
    80004998:	00913423          	sd	s1,8(sp)
    8000499c:	01213023          	sd	s2,0(sp)
    800049a0:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    800049a4:	00000913          	li	s2,0
    800049a8:	0380006f          	j	800049e0 <_ZL11workerBodyAPv+0x54>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800049ac:	00170713          	addi	a4,a4,1
    800049b0:	000077b7          	lui	a5,0x7
    800049b4:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800049b8:	fee7fae3          	bgeu	a5,a4,800049ac <_ZL11workerBodyAPv+0x20>
            thread_dispatch();
    800049bc:	00001097          	auipc	ra,0x1
    800049c0:	108080e7          	jalr	264(ra) # 80005ac4 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    800049c4:	00148493          	addi	s1,s1,1
    800049c8:	000027b7          	lui	a5,0x2
    800049cc:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800049d0:	0097e663          	bltu	a5,s1,800049dc <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800049d4:	00000713          	li	a4,0
    800049d8:	fd9ff06f          	j	800049b0 <_ZL11workerBodyAPv+0x24>
    for (uint64 i = 0; i < 10; i++) {
    800049dc:	00190913          	addi	s2,s2,1
    800049e0:	00900793          	li	a5,9
    800049e4:	0527e063          	bltu	a5,s2,80004a24 <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    800049e8:	00005517          	auipc	a0,0x5
    800049ec:	9f050513          	addi	a0,a0,-1552 # 800093d8 <_ZTV1C+0xb8>
    800049f0:	fffff097          	auipc	ra,0xfffff
    800049f4:	80c080e7          	jalr	-2036(ra) # 800031fc <_Z11printStringPKc>
    800049f8:	00000613          	li	a2,0
    800049fc:	00a00593          	li	a1,10
    80004a00:	0009051b          	sext.w	a0,s2
    80004a04:	fffff097          	auipc	ra,0xfffff
    80004a08:	9a8080e7          	jalr	-1624(ra) # 800033ac <_Z8printIntiii>
    80004a0c:	00005517          	auipc	a0,0x5
    80004a10:	c2450513          	addi	a0,a0,-988 # 80009630 <_ZTV7WorkerD+0x168>
    80004a14:	ffffe097          	auipc	ra,0xffffe
    80004a18:	7e8080e7          	jalr	2024(ra) # 800031fc <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80004a1c:	00000493          	li	s1,0
    80004a20:	fa9ff06f          	j	800049c8 <_ZL11workerBodyAPv+0x3c>
    printString("A finished!\n");
    80004a24:	00005517          	auipc	a0,0x5
    80004a28:	98c50513          	addi	a0,a0,-1652 # 800093b0 <_ZTV1C+0x90>
    80004a2c:	ffffe097          	auipc	ra,0xffffe
    80004a30:	7d0080e7          	jalr	2000(ra) # 800031fc <_Z11printStringPKc>
    finishedA = true;
    80004a34:	00100793          	li	a5,1
    80004a38:	00007717          	auipc	a4,0x7
    80004a3c:	f4f708a3          	sb	a5,-175(a4) # 8000b989 <_ZL9finishedA>
}
    80004a40:	01813083          	ld	ra,24(sp)
    80004a44:	01013403          	ld	s0,16(sp)
    80004a48:	00813483          	ld	s1,8(sp)
    80004a4c:	00013903          	ld	s2,0(sp)
    80004a50:	02010113          	addi	sp,sp,32
    80004a54:	00008067          	ret

0000000080004a58 <_Z18Threads_C_API_testv>:


void Threads_C_API_test() {
    80004a58:	fd010113          	addi	sp,sp,-48
    80004a5c:	02113423          	sd	ra,40(sp)
    80004a60:	02813023          	sd	s0,32(sp)
    80004a64:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    80004a68:	00000613          	li	a2,0
    80004a6c:	00000597          	auipc	a1,0x0
    80004a70:	f2058593          	addi	a1,a1,-224 # 8000498c <_ZL11workerBodyAPv>
    80004a74:	fd040513          	addi	a0,s0,-48
    80004a78:	00001097          	auipc	ra,0x1
    80004a7c:	fa0080e7          	jalr	-96(ra) # 80005a18 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadA created\n");
    80004a80:	00005517          	auipc	a0,0x5
    80004a84:	96050513          	addi	a0,a0,-1696 # 800093e0 <_ZTV1C+0xc0>
    80004a88:	ffffe097          	auipc	ra,0xffffe
    80004a8c:	774080e7          	jalr	1908(ra) # 800031fc <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    80004a90:	00000613          	li	a2,0
    80004a94:	00000597          	auipc	a1,0x0
    80004a98:	e2458593          	addi	a1,a1,-476 # 800048b8 <_ZL11workerBodyBPv>
    80004a9c:	fd840513          	addi	a0,s0,-40
    80004aa0:	00001097          	auipc	ra,0x1
    80004aa4:	f78080e7          	jalr	-136(ra) # 80005a18 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadB created\n");
    80004aa8:	00005517          	auipc	a0,0x5
    80004aac:	95050513          	addi	a0,a0,-1712 # 800093f8 <_ZTV1C+0xd8>
    80004ab0:	ffffe097          	auipc	ra,0xffffe
    80004ab4:	74c080e7          	jalr	1868(ra) # 800031fc <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    80004ab8:	00000613          	li	a2,0
    80004abc:	00000597          	auipc	a1,0x0
    80004ac0:	c7c58593          	addi	a1,a1,-900 # 80004738 <_ZL11workerBodyCPv>
    80004ac4:	fe040513          	addi	a0,s0,-32
    80004ac8:	00001097          	auipc	ra,0x1
    80004acc:	f50080e7          	jalr	-176(ra) # 80005a18 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadC created\n");
    80004ad0:	00005517          	auipc	a0,0x5
    80004ad4:	94050513          	addi	a0,a0,-1728 # 80009410 <_ZTV1C+0xf0>
    80004ad8:	ffffe097          	auipc	ra,0xffffe
    80004adc:	724080e7          	jalr	1828(ra) # 800031fc <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    80004ae0:	00000613          	li	a2,0
    80004ae4:	00000597          	auipc	a1,0x0
    80004ae8:	b0c58593          	addi	a1,a1,-1268 # 800045f0 <_ZL11workerBodyDPv>
    80004aec:	fe840513          	addi	a0,s0,-24
    80004af0:	00001097          	auipc	ra,0x1
    80004af4:	f28080e7          	jalr	-216(ra) # 80005a18 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadD created\n");
    80004af8:	00005517          	auipc	a0,0x5
    80004afc:	93050513          	addi	a0,a0,-1744 # 80009428 <_ZTV1C+0x108>
    80004b00:	ffffe097          	auipc	ra,0xffffe
    80004b04:	6fc080e7          	jalr	1788(ra) # 800031fc <_Z11printStringPKc>
    80004b08:	00c0006f          	j	80004b14 <_Z18Threads_C_API_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    80004b0c:	00001097          	auipc	ra,0x1
    80004b10:	fb8080e7          	jalr	-72(ra) # 80005ac4 <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80004b14:	00007797          	auipc	a5,0x7
    80004b18:	e757c783          	lbu	a5,-395(a5) # 8000b989 <_ZL9finishedA>
    80004b1c:	fe0788e3          	beqz	a5,80004b0c <_Z18Threads_C_API_testv+0xb4>
    80004b20:	00007797          	auipc	a5,0x7
    80004b24:	e687c783          	lbu	a5,-408(a5) # 8000b988 <_ZL9finishedB>
    80004b28:	fe0782e3          	beqz	a5,80004b0c <_Z18Threads_C_API_testv+0xb4>
    80004b2c:	00007797          	auipc	a5,0x7
    80004b30:	e5b7c783          	lbu	a5,-421(a5) # 8000b987 <_ZL9finishedC>
    80004b34:	fc078ce3          	beqz	a5,80004b0c <_Z18Threads_C_API_testv+0xb4>
    80004b38:	00007797          	auipc	a5,0x7
    80004b3c:	e4e7c783          	lbu	a5,-434(a5) # 8000b986 <_ZL9finishedD>
    80004b40:	fc0786e3          	beqz	a5,80004b0c <_Z18Threads_C_API_testv+0xb4>
    }

}
    80004b44:	02813083          	ld	ra,40(sp)
    80004b48:	02013403          	ld	s0,32(sp)
    80004b4c:	03010113          	addi	sp,sp,48
    80004b50:	00008067          	ret

0000000080004b54 <_Z8userMainv>:
#endif

#include "ThreadID_test.hpp"
#include "join_test.hpp"

void userMain() {
    80004b54:	fe010113          	addi	sp,sp,-32
    80004b58:	00113c23          	sd	ra,24(sp)
    80004b5c:	00813823          	sd	s0,16(sp)
    80004b60:	00913423          	sd	s1,8(sp)
    80004b64:	02010413          	addi	s0,sp,32


    printString("Unesite broj testa? [1-8]\n");
    80004b68:	00005517          	auipc	a0,0x5
    80004b6c:	98850513          	addi	a0,a0,-1656 # 800094f0 <_ZTV7WorkerD+0x28>
    80004b70:	ffffe097          	auipc	ra,0xffffe
    80004b74:	68c080e7          	jalr	1676(ra) # 800031fc <_Z11printStringPKc>
    int test = getc() - '0';
    80004b78:	00001097          	auipc	ra,0x1
    80004b7c:	050080e7          	jalr	80(ra) # 80005bc8 <_Z4getcv>
    80004b80:	fd05049b          	addiw	s1,a0,-48
    getc(); // Enter posle broja
    80004b84:	00001097          	auipc	ra,0x1
    80004b88:	044080e7          	jalr	68(ra) # 80005bc8 <_Z4getcv>
            printString("Nije navedeno da je zadatak 4 implementiran\n");
            return;
        }
    }

    switch (test) {
    80004b8c:	00800793          	li	a5,8
    80004b90:	1097e663          	bltu	a5,s1,80004c9c <_Z8userMainv+0x148>
    80004b94:	00249493          	slli	s1,s1,0x2
    80004b98:	00005717          	auipc	a4,0x5
    80004b9c:	bb070713          	addi	a4,a4,-1104 # 80009748 <_ZTV7WorkerD+0x280>
    80004ba0:	00e484b3          	add	s1,s1,a4
    80004ba4:	0004a783          	lw	a5,0(s1)
    80004ba8:	00e787b3          	add	a5,a5,a4
    80004bac:	00078067          	jr	a5
        case 1:
#if LEVEL_2_IMPLEMENTED == 1
            Threads_C_API_test();
    80004bb0:	00000097          	auipc	ra,0x0
    80004bb4:	ea8080e7          	jalr	-344(ra) # 80004a58 <_Z18Threads_C_API_testv>
            printString("TEST 1 (zadatak 2, niti C API i sinhrona promena konteksta)\n");
    80004bb8:	00005517          	auipc	a0,0x5
    80004bbc:	95850513          	addi	a0,a0,-1704 # 80009510 <_ZTV7WorkerD+0x48>
    80004bc0:	ffffe097          	auipc	ra,0xffffe
    80004bc4:	63c080e7          	jalr	1596(ra) # 800031fc <_Z11printStringPKc>
#endif
            break;
    80004bc8:	0c00006f          	j	80004c88 <_Z8userMainv+0x134>
        case 2:
#if LEVEL_2_IMPLEMENTED == 1
            Threads_CPP_API_test();
    80004bcc:	fffff097          	auipc	ra,0xfffff
    80004bd0:	4f0080e7          	jalr	1264(ra) # 800040bc <_Z20Threads_CPP_API_testv>
            printString("TEST 2 (zadatak 2., niti CPP API i sinhrona promena konteksta)\n");
    80004bd4:	00005517          	auipc	a0,0x5
    80004bd8:	97c50513          	addi	a0,a0,-1668 # 80009550 <_ZTV7WorkerD+0x88>
    80004bdc:	ffffe097          	auipc	ra,0xffffe
    80004be0:	620080e7          	jalr	1568(ra) # 800031fc <_Z11printStringPKc>
#endif
            break;
    80004be4:	0a40006f          	j	80004c88 <_Z8userMainv+0x134>
        case 3:
#if LEVEL_3_IMPLEMENTED == 1
            producerConsumer_C_API();
    80004be8:	ffffe097          	auipc	ra,0xffffe
    80004bec:	e90080e7          	jalr	-368(ra) # 80002a78 <_Z22producerConsumer_C_APIv>
            printString("TEST 3 (zadatak 3., kompletan C API sa semaforima, sinhrona promena konteksta)\n");
    80004bf0:	00005517          	auipc	a0,0x5
    80004bf4:	9a050513          	addi	a0,a0,-1632 # 80009590 <_ZTV7WorkerD+0xc8>
    80004bf8:	ffffe097          	auipc	ra,0xffffe
    80004bfc:	604080e7          	jalr	1540(ra) # 800031fc <_Z11printStringPKc>
#endif
            break;
    80004c00:	0880006f          	j	80004c88 <_Z8userMainv+0x134>
        case 4:
#if LEVEL_3_IMPLEMENTED == 1
            producerConsumer_CPP_Sync_API();
    80004c04:	ffffd097          	auipc	ra,0xffffd
    80004c08:	61c080e7          	jalr	1564(ra) # 80002220 <_Z29producerConsumer_CPP_Sync_APIv>
            printString("TEST 4 (zadatak 3., kompletan CPP API sa semaforima, sinhrona promena konteksta)\n");
    80004c0c:	00005517          	auipc	a0,0x5
    80004c10:	9d450513          	addi	a0,a0,-1580 # 800095e0 <_ZTV7WorkerD+0x118>
    80004c14:	ffffe097          	auipc	ra,0xffffe
    80004c18:	5e8080e7          	jalr	1512(ra) # 800031fc <_Z11printStringPKc>
#endif
            break;
    80004c1c:	06c0006f          	j	80004c88 <_Z8userMainv+0x134>
        case 5:
#if LEVEL_4_IMPLEMENTED == 1
            testSleeping();
    80004c20:	fffff097          	auipc	ra,0xfffff
    80004c24:	f38080e7          	jalr	-200(ra) # 80003b58 <_Z12testSleepingv>
            printString("TEST 5 (zadatak 4., thread_sleep test C API)\n");
    80004c28:	00005517          	auipc	a0,0x5
    80004c2c:	a1050513          	addi	a0,a0,-1520 # 80009638 <_ZTV7WorkerD+0x170>
    80004c30:	ffffe097          	auipc	ra,0xffffe
    80004c34:	5cc080e7          	jalr	1484(ra) # 800031fc <_Z11printStringPKc>
#endif
            break;
    80004c38:	0500006f          	j	80004c88 <_Z8userMainv+0x134>
        case 6:
#if LEVEL_4_IMPLEMENTED == 1
            testConsumerProducer();
    80004c3c:	ffffd097          	auipc	ra,0xffffd
    80004c40:	c2c080e7          	jalr	-980(ra) # 80001868 <_Z20testConsumerProducerv>
            printString("TEST 6 (zadatak 4. CPP API i asinhrona promena konteksta)\n");
    80004c44:	00005517          	auipc	a0,0x5
    80004c48:	a2450513          	addi	a0,a0,-1500 # 80009668 <_ZTV7WorkerD+0x1a0>
    80004c4c:	ffffe097          	auipc	ra,0xffffe
    80004c50:	5b0080e7          	jalr	1456(ra) # 800031fc <_Z11printStringPKc>
#endif
            break;
    80004c54:	0340006f          	j	80004c88 <_Z8userMainv+0x134>
        case 7:
#if LEVEL_2_IMPLEMENTED == 1
            System_Mode_test();
    80004c58:	fffff097          	auipc	ra,0xfffff
    80004c5c:	d60080e7          	jalr	-672(ra) # 800039b8 <_Z16System_Mode_testv>
            printString("Test se nije uspesno zavrsio\n");
    80004c60:	00005517          	auipc	a0,0x5
    80004c64:	a4850513          	addi	a0,a0,-1464 # 800096a8 <_ZTV7WorkerD+0x1e0>
    80004c68:	ffffe097          	auipc	ra,0xffffe
    80004c6c:	594080e7          	jalr	1428(ra) # 800031fc <_Z11printStringPKc>
            printString("TEST 7 (zadatak 2., testiranje da li se korisnicki kod izvrsava u korisnickom rezimu)\n");
    80004c70:	00005517          	auipc	a0,0x5
    80004c74:	a5850513          	addi	a0,a0,-1448 # 800096c8 <_ZTV7WorkerD+0x200>
    80004c78:	ffffe097          	auipc	ra,0xffffe
    80004c7c:	584080e7          	jalr	1412(ra) # 800031fc <_Z11printStringPKc>
#endif
        case 8:
#if LEVEL_4_IMPLEMENTED == 1
            thread_join_test();
    80004c80:	ffffe097          	auipc	ra,0xffffe
    80004c84:	0c4080e7          	jalr	196(ra) # 80002d44 <_Z16thread_join_testv>
        default:
            printString("Niste uneli odgovarajuci broj za test\n");
    }


}
    80004c88:	01813083          	ld	ra,24(sp)
    80004c8c:	01013403          	ld	s0,16(sp)
    80004c90:	00813483          	ld	s1,8(sp)
    80004c94:	02010113          	addi	sp,sp,32
    80004c98:	00008067          	ret
            printString("Niste uneli odgovarajuci broj za test\n");
    80004c9c:	00005517          	auipc	a0,0x5
    80004ca0:	a8450513          	addi	a0,a0,-1404 # 80009720 <_ZTV7WorkerD+0x258>
    80004ca4:	ffffe097          	auipc	ra,0xffffe
    80004ca8:	558080e7          	jalr	1368(ra) # 800031fc <_Z11printStringPKc>
    80004cac:	fddff06f          	j	80004c88 <_Z8userMainv+0x134>

0000000080004cb0 <_Z15userMainWrapperPv>:
#include "../h/MemoryAlloc.hpp"
#include "../h/print.hpp"

extern void userMain();

void userMainWrapper(void* sem){
    80004cb0:	fe010113          	addi	sp,sp,-32
    80004cb4:	00113c23          	sd	ra,24(sp)
    80004cb8:	00813823          	sd	s0,16(sp)
    80004cbc:	00913423          	sd	s1,8(sp)
    80004cc0:	02010413          	addi	s0,sp,32
    80004cc4:	00050493          	mv	s1,a0
    userMain();
    80004cc8:	00000097          	auipc	ra,0x0
    80004ccc:	e8c080e7          	jalr	-372(ra) # 80004b54 <_Z8userMainv>
    ((Semaphore*)sem)->signal();
    80004cd0:	00048513          	mv	a0,s1
    80004cd4:	00001097          	auipc	ra,0x1
    80004cd8:	288080e7          	jalr	648(ra) # 80005f5c <_ZN9Semaphore6signalEv>
}
    80004cdc:	01813083          	ld	ra,24(sp)
    80004ce0:	01013403          	ld	s0,16(sp)
    80004ce4:	00813483          	ld	s1,8(sp)
    80004ce8:	02010113          	addi	sp,sp,32
    80004cec:	00008067          	ret

0000000080004cf0 <main>:

int main()
{
    80004cf0:	fc010113          	addi	sp,sp,-64
    80004cf4:	02113c23          	sd	ra,56(sp)
    80004cf8:	02813823          	sd	s0,48(sp)
    80004cfc:	02913423          	sd	s1,40(sp)
    80004d00:	03213023          	sd	s2,32(sp)
    80004d04:	04010413          	addi	s0,sp,64
    Riscv::w_stvec((uint64)&Riscv::supervisorTrap);
    80004d08:	ffffc797          	auipc	a5,0xffffc
    80004d0c:	33878793          	addi	a5,a5,824 # 80001040 <_ZN5Riscv14supervisorTrapEv>
    return stvec;
}

inline void Riscv::w_stvec(uint64 stvec)
{
    asm volatile ("csrw stvec, %[stvec]" : : [stvec] "r"(stvec));
    80004d10:	10579073          	csrw	stvec,a5
    static size_t mem_get_largest_free_block();

    static void tryToJoin(Chunk *curr);

    static void initMem(){
        size_t memStart = ((size_t)HEAP_START_ADDR + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE * MEM_BLOCK_SIZE;
    80004d14:	00007797          	auipc	a5,0x7
    80004d18:	8ac7b783          	ld	a5,-1876(a5) # 8000b5c0 <HEAP_START_ADDR>
    80004d1c:	03f78793          	addi	a5,a5,63
    80004d20:	fc07f713          	andi	a4,a5,-64
        size_t memEnd = (size_t)HEAP_END_ADDR-((size_t)HEAP_END_ADDR % MEM_BLOCK_SIZE);
    80004d24:	00007797          	auipc	a5,0x7
    80004d28:	8947b783          	ld	a5,-1900(a5) # 8000b5b8 <HEAP_END_ADDR>
    80004d2c:	fc07f793          	andi	a5,a5,-64
        head = (Chunk*)memStart;
    80004d30:	00007697          	auipc	a3,0x7
    80004d34:	c8068693          	addi	a3,a3,-896 # 8000b9b0 <_ZN11MemoryAlloc4headE>
    80004d38:	00e6b023          	sd	a4,0(a3)
        head->next = nullptr;
    80004d3c:	00073023          	sd	zero,0(a4)
        head->size = ((char*)memEnd - (char*)memStart);
    80004d40:	0006b683          	ld	a3,0(a3)
    80004d44:	40e787b3          	sub	a5,a5,a4
    80004d48:	00f6b423          	sd	a5,8(a3)

        freeMemory = head->size;
    80004d4c:	00007717          	auipc	a4,0x7
    80004d50:	c4f73e23          	sd	a5,-932(a4) # 8000b9a8 <_ZN11MemoryAlloc10freeMemoryE>
        largestFreeBlock = head->size;
    80004d54:	00007717          	auipc	a4,0x7
    80004d58:	c4f73623          	sd	a5,-948(a4) # 8000b9a0 <_ZN11MemoryAlloc16largestFreeBlockE>
    MemoryAlloc::initMem();

    // prva nit ustvari sluzi da mi obmota kontrolni tok ovog main-a
    TCB* mainThread = TCB::createThread(nullptr, nullptr, nullptr);
    80004d5c:	00000613          	li	a2,0
    80004d60:	00000593          	li	a1,0
    80004d64:	00000513          	li	a0,0
    80004d68:	00001097          	auipc	ra,0x1
    80004d6c:	34c080e7          	jalr	844(ra) # 800060b4 <_ZN3TCB12createThreadEPFvPvES0_Pm>
    TCB::running = mainThread;
    80004d70:	00007797          	auipc	a5,0x7
    80004d74:	c4a7b823          	sd	a0,-944(a5) # 8000b9c0 <_ZN3TCB7runningE>

    // semafor kojim sinhronizujemo zavrsetak userMain-a
    Semaphore* userMainSem = new Semaphore(0);
    80004d78:	01000513          	li	a0,16
    80004d7c:	00001097          	auipc	ra,0x1
    80004d80:	f50080e7          	jalr	-176(ra) # 80005ccc <_Znwm>
    80004d84:	00050493          	mv	s1,a0
    80004d88:	00000593          	li	a1,0
    80004d8c:	00001097          	auipc	ra,0x1
    80004d90:	16c080e7          	jalr	364(ra) # 80005ef8 <_ZN9SemaphoreC1Ei>
    Thread userThread(userMainWrapper, userMainSem);
    80004d94:	00048613          	mv	a2,s1
    80004d98:	00000597          	auipc	a1,0x0
    80004d9c:	f1858593          	addi	a1,a1,-232 # 80004cb0 <_Z15userMainWrapperPv>
    80004da0:	fc040513          	addi	a0,s0,-64
    80004da4:	00001097          	auipc	ra,0x1
    80004da8:	048080e7          	jalr	72(ra) # 80005dec <_ZN6ThreadC1EPFvPvES0_>
    userThread.start();
    80004dac:	fc040513          	addi	a0,s0,-64
    80004db0:	00001097          	auipc	ra,0x1
    80004db4:	0a4080e7          	jalr	164(ra) # 80005e54 <_ZN6Thread5startEv>

    userMainSem->wait();
    80004db8:	00048513          	mv	a0,s1
    80004dbc:	00001097          	auipc	ra,0x1
    80004dc0:	174080e7          	jalr	372(ra) # 80005f30 <_ZN9Semaphore4waitEv>
    80004dc4:	03c0006f          	j	80004e00 <main+0x110>
    Semaphore* userMainSem = new Semaphore(0);
    80004dc8:	00050913          	mv	s2,a0
    80004dcc:	00048513          	mv	a0,s1
    80004dd0:	00001097          	auipc	ra,0x1
    80004dd4:	f4c080e7          	jalr	-180(ra) # 80005d1c <_ZdlPv>
    80004dd8:	00090513          	mv	a0,s2
    80004ddc:	00008097          	auipc	ra,0x8
    80004de0:	d0c080e7          	jalr	-756(ra) # 8000cae8 <_Unwind_Resume>
    Thread userThread(userMainWrapper, userMainSem);
    80004de4:	00050493          	mv	s1,a0
    80004de8:	fc040513          	addi	a0,s0,-64
    80004dec:	00001097          	auipc	ra,0x1
    80004df0:	e58080e7          	jalr	-424(ra) # 80005c44 <_ZN6ThreadD1Ev>
    80004df4:	00048513          	mv	a0,s1
    80004df8:	00008097          	auipc	ra,0x8
    80004dfc:	cf0080e7          	jalr	-784(ra) # 8000cae8 <_Unwind_Resume>
    80004e00:	fc040513          	addi	a0,s0,-64
    80004e04:	00001097          	auipc	ra,0x1
    80004e08:	e40080e7          	jalr	-448(ra) # 80005c44 <_ZN6ThreadD1Ev>

    return 0;
}
    80004e0c:	00000513          	li	a0,0
    80004e10:	03813083          	ld	ra,56(sp)
    80004e14:	03013403          	ld	s0,48(sp)
    80004e18:	02813483          	ld	s1,40(sp)
    80004e1c:	02013903          	ld	s2,32(sp)
    80004e20:	04010113          	addi	sp,sp,64
    80004e24:	00008067          	ret

0000000080004e28 <_ZN11MemoryAllocC1Ev>:

MemoryAlloc::Chunk *MemoryAlloc::head = nullptr;
size_t MemoryAlloc::freeMemory = 0;
size_t MemoryAlloc::largestFreeBlock = 0;

MemoryAlloc::MemoryAlloc() {}
    80004e28:	ff010113          	addi	sp,sp,-16
    80004e2c:	00813423          	sd	s0,8(sp)
    80004e30:	01010413          	addi	s0,sp,16
    80004e34:	00813403          	ld	s0,8(sp)
    80004e38:	01010113          	addi	sp,sp,16
    80004e3c:	00008067          	ret

0000000080004e40 <_ZN11MemoryAlloc11getInstanceEv>:

MemoryAlloc &MemoryAlloc::getInstance() {
    80004e40:	ff010113          	addi	sp,sp,-16
    80004e44:	00813423          	sd	s0,8(sp)
    80004e48:	01010413          	addi	s0,sp,16
    static MemoryAlloc instance;
    80004e4c:	00007797          	auipc	a5,0x7
    80004e50:	b447c783          	lbu	a5,-1212(a5) # 8000b990 <_ZGVZN11MemoryAlloc11getInstanceEvE8instance>
    80004e54:	00079863          	bnez	a5,80004e64 <_ZN11MemoryAlloc11getInstanceEv+0x24>
    80004e58:	00100793          	li	a5,1
    80004e5c:	00007717          	auipc	a4,0x7
    80004e60:	b2f70a23          	sb	a5,-1228(a4) # 8000b990 <_ZGVZN11MemoryAlloc11getInstanceEvE8instance>
    return instance;
}
    80004e64:	00007517          	auipc	a0,0x7
    80004e68:	b3450513          	addi	a0,a0,-1228 # 8000b998 <_ZZN11MemoryAlloc11getInstanceEvE8instance>
    80004e6c:	00813403          	ld	s0,8(sp)
    80004e70:	01010113          	addi	sp,sp,16
    80004e74:	00008067          	ret

0000000080004e78 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>:
    }
    freeMemory -= curr->size + MEM_BLOCK_SIZE;
    updateLargest();
    return (char*)curr + MEM_BLOCK_SIZE;
}
void MemoryAlloc::tryToJoin(Chunk *curr) {
    80004e78:	ff010113          	addi	sp,sp,-16
    80004e7c:	00813423          	sd	s0,8(sp)
    80004e80:	01010413          	addi	s0,sp,16
    80004e84:	01c0006f          	j	80004ea0 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x28>
    while (curr && curr->next &&
           (char*)curr + MEM_BLOCK_SIZE + curr->size == (char*)curr->next) {
        curr->size += MEM_BLOCK_SIZE + curr->next->size;
    80004e88:	00873683          	ld	a3,8(a4)
    80004e8c:	00d787b3          	add	a5,a5,a3
    80004e90:	04078793          	addi	a5,a5,64
    80004e94:	00f53423          	sd	a5,8(a0)
        curr->next = curr->next->next;
    80004e98:	00073783          	ld	a5,0(a4)
    80004e9c:	00f53023          	sd	a5,0(a0)
    while (curr && curr->next &&
    80004ea0:	00050e63          	beqz	a0,80004ebc <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x44>
    80004ea4:	00053703          	ld	a4,0(a0)
    80004ea8:	00070a63          	beqz	a4,80004ebc <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x44>
           (char*)curr + MEM_BLOCK_SIZE + curr->size == (char*)curr->next) {
    80004eac:	00853783          	ld	a5,8(a0)
    80004eb0:	04078693          	addi	a3,a5,64
    80004eb4:	00d506b3          	add	a3,a0,a3
    while (curr && curr->next &&
    80004eb8:	fcd708e3          	beq	a4,a3,80004e88 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x10>
    }
}
    80004ebc:	00813403          	ld	s0,8(sp)
    80004ec0:	01010113          	addi	sp,sp,16
    80004ec4:	00008067          	ret

0000000080004ec8 <_ZN11MemoryAlloc13updateLargestEv>:
        tryToJoin(curr);
    }
    updateLargest();
    return 0;
}
void MemoryAlloc::updateLargest() {
    80004ec8:	ff010113          	addi	sp,sp,-16
    80004ecc:	00813423          	sd	s0,8(sp)
    80004ed0:	01010413          	addi	s0,sp,16
    size_t largest = 0;
    for (Chunk *curr = head; curr != nullptr; curr = curr->next) {
    80004ed4:	00007797          	auipc	a5,0x7
    80004ed8:	adc7b783          	ld	a5,-1316(a5) # 8000b9b0 <_ZN11MemoryAlloc4headE>
    size_t largest = 0;
    80004edc:	00000693          	li	a3,0
    80004ee0:	0080006f          	j	80004ee8 <_ZN11MemoryAlloc13updateLargestEv+0x20>
    for (Chunk *curr = head; curr != nullptr; curr = curr->next) {
    80004ee4:	0007b783          	ld	a5,0(a5)
    80004ee8:	00078a63          	beqz	a5,80004efc <_ZN11MemoryAlloc13updateLargestEv+0x34>
        if (curr->size > largest)
    80004eec:	0087b703          	ld	a4,8(a5)
    80004ef0:	fee6fae3          	bgeu	a3,a4,80004ee4 <_ZN11MemoryAlloc13updateLargestEv+0x1c>
            largest = curr->size;
    80004ef4:	00070693          	mv	a3,a4
    80004ef8:	fedff06f          	j	80004ee4 <_ZN11MemoryAlloc13updateLargestEv+0x1c>
    }
    largestFreeBlock = largest;
    80004efc:	00007797          	auipc	a5,0x7
    80004f00:	aad7b223          	sd	a3,-1372(a5) # 8000b9a0 <_ZN11MemoryAlloc16largestFreeBlockE>
}
    80004f04:	00813403          	ld	s0,8(sp)
    80004f08:	01010113          	addi	sp,sp,16
    80004f0c:	00008067          	ret

0000000080004f10 <_ZN11MemoryAlloc9mem_allocEm>:
void* MemoryAlloc::mem_alloc(size_t size) {
    80004f10:	fe010113          	addi	sp,sp,-32
    80004f14:	00113c23          	sd	ra,24(sp)
    80004f18:	00813823          	sd	s0,16(sp)
    80004f1c:	00913423          	sd	s1,8(sp)
    80004f20:	02010413          	addi	s0,sp,32
    if (size == 0 || !head) return nullptr;
    80004f24:	0c058863          	beqz	a1,80004ff4 <_ZN11MemoryAlloc9mem_allocEm+0xe4>
    80004f28:	00007497          	auipc	s1,0x7
    80004f2c:	a884b483          	ld	s1,-1400(s1) # 8000b9b0 <_ZN11MemoryAlloc4headE>
    80004f30:	08048063          	beqz	s1,80004fb0 <_ZN11MemoryAlloc9mem_allocEm+0xa0>
    size = size * MEM_BLOCK_SIZE;
    80004f34:	00659593          	slli	a1,a1,0x6
    Chunk* prev = nullptr;
    80004f38:	00000713          	li	a4,0
    while (curr && curr->size < size) {
    80004f3c:	00048c63          	beqz	s1,80004f54 <_ZN11MemoryAlloc9mem_allocEm+0x44>
    80004f40:	0084b783          	ld	a5,8(s1)
    80004f44:	00b7f863          	bgeu	a5,a1,80004f54 <_ZN11MemoryAlloc9mem_allocEm+0x44>
        prev = curr;
    80004f48:	00048713          	mv	a4,s1
        curr = curr->next;
    80004f4c:	0004b483          	ld	s1,0(s1)
    while (curr && curr->size < size) {
    80004f50:	fedff06f          	j	80004f3c <_ZN11MemoryAlloc9mem_allocEm+0x2c>
    if (!curr) return nullptr; 
    80004f54:	04048e63          	beqz	s1,80004fb0 <_ZN11MemoryAlloc9mem_allocEm+0xa0>
    if (curr->size >= size + MEM_BLOCK_SIZE) {
    80004f58:	0084b783          	ld	a5,8(s1)
    80004f5c:	04058693          	addi	a3,a1,64
    80004f60:	06d7ea63          	bltu	a5,a3,80004fd4 <_ZN11MemoryAlloc9mem_allocEm+0xc4>
        Chunk* newChunk = (Chunk*)((char*)curr + MEM_BLOCK_SIZE + size);
    80004f64:	00d486b3          	add	a3,s1,a3
        newChunk->size = curr->size - size - MEM_BLOCK_SIZE;
    80004f68:	40b787b3          	sub	a5,a5,a1
    80004f6c:	fc078793          	addi	a5,a5,-64
    80004f70:	00f6b423          	sd	a5,8(a3)
        newChunk->next = curr->next;
    80004f74:	0004b783          	ld	a5,0(s1)
    80004f78:	00f6b023          	sd	a5,0(a3)
        curr->size = size;
    80004f7c:	00b4b423          	sd	a1,8(s1)
        if (prev) prev->next = newChunk;
    80004f80:	04070463          	beqz	a4,80004fc8 <_ZN11MemoryAlloc9mem_allocEm+0xb8>
    80004f84:	00d73023          	sd	a3,0(a4)
    freeMemory -= curr->size + MEM_BLOCK_SIZE;
    80004f88:	0084b683          	ld	a3,8(s1)
    80004f8c:	00007717          	auipc	a4,0x7
    80004f90:	a1c70713          	addi	a4,a4,-1508 # 8000b9a8 <_ZN11MemoryAlloc10freeMemoryE>
    80004f94:	00073783          	ld	a5,0(a4)
    80004f98:	40d787b3          	sub	a5,a5,a3
    80004f9c:	fc078793          	addi	a5,a5,-64
    80004fa0:	00f73023          	sd	a5,0(a4)
    updateLargest();
    80004fa4:	00000097          	auipc	ra,0x0
    80004fa8:	f24080e7          	jalr	-220(ra) # 80004ec8 <_ZN11MemoryAlloc13updateLargestEv>
    return (char*)curr + MEM_BLOCK_SIZE;
    80004fac:	04048493          	addi	s1,s1,64
}
    80004fb0:	00048513          	mv	a0,s1
    80004fb4:	01813083          	ld	ra,24(sp)
    80004fb8:	01013403          	ld	s0,16(sp)
    80004fbc:	00813483          	ld	s1,8(sp)
    80004fc0:	02010113          	addi	sp,sp,32
    80004fc4:	00008067          	ret
        else head = newChunk;
    80004fc8:	00007797          	auipc	a5,0x7
    80004fcc:	9ed7b423          	sd	a3,-1560(a5) # 8000b9b0 <_ZN11MemoryAlloc4headE>
    80004fd0:	fb9ff06f          	j	80004f88 <_ZN11MemoryAlloc9mem_allocEm+0x78>
        if (prev) prev->next = curr->next;
    80004fd4:	00070863          	beqz	a4,80004fe4 <_ZN11MemoryAlloc9mem_allocEm+0xd4>
    80004fd8:	0004b783          	ld	a5,0(s1)
    80004fdc:	00f73023          	sd	a5,0(a4)
    80004fe0:	fa9ff06f          	j	80004f88 <_ZN11MemoryAlloc9mem_allocEm+0x78>
        else head = curr->next;
    80004fe4:	0004b783          	ld	a5,0(s1)
    80004fe8:	00007717          	auipc	a4,0x7
    80004fec:	9cf73423          	sd	a5,-1592(a4) # 8000b9b0 <_ZN11MemoryAlloc4headE>
    80004ff0:	f99ff06f          	j	80004f88 <_ZN11MemoryAlloc9mem_allocEm+0x78>
    if (size == 0 || !head) return nullptr;
    80004ff4:	00000493          	li	s1,0
    80004ff8:	fb9ff06f          	j	80004fb0 <_ZN11MemoryAlloc9mem_allocEm+0xa0>

0000000080004ffc <_ZN11MemoryAlloc8mem_freeEPv>:
    if (mem == nullptr || (char*)mem < HEAP_START_ADDR || (char*)mem >= HEAP_END_ADDR)
    80004ffc:	0c050a63          	beqz	a0,800050d0 <_ZN11MemoryAlloc8mem_freeEPv+0xd4>
    80005000:	00006797          	auipc	a5,0x6
    80005004:	5c07b783          	ld	a5,1472(a5) # 8000b5c0 <HEAP_START_ADDR>
    80005008:	0cf56863          	bltu	a0,a5,800050d8 <_ZN11MemoryAlloc8mem_freeEPv+0xdc>
    8000500c:	00006797          	auipc	a5,0x6
    80005010:	5ac7b783          	ld	a5,1452(a5) # 8000b5b8 <HEAP_END_ADDR>
    80005014:	0cf57663          	bgeu	a0,a5,800050e0 <_ZN11MemoryAlloc8mem_freeEPv+0xe4>
int MemoryAlloc::mem_free(void *mem) {
    80005018:	fe010113          	addi	sp,sp,-32
    8000501c:	00113c23          	sd	ra,24(sp)
    80005020:	00813823          	sd	s0,16(sp)
    80005024:	00913423          	sd	s1,8(sp)
    80005028:	02010413          	addi	s0,sp,32
    Chunk *blk = (Chunk*)((char*)mem - MEM_BLOCK_SIZE);
    8000502c:	fc050493          	addi	s1,a0,-64
    if (!head || blk < head) {
    80005030:	00007797          	auipc	a5,0x7
    80005034:	9807b783          	ld	a5,-1664(a5) # 8000b9b0 <_ZN11MemoryAlloc4headE>
    80005038:	00078463          	beqz	a5,80005040 <_ZN11MemoryAlloc8mem_freeEPv+0x44>
    8000503c:	06f4fc63          	bgeu	s1,a5,800050b4 <_ZN11MemoryAlloc8mem_freeEPv+0xb8>
        blk->next = head;
    80005040:	fcf53023          	sd	a5,-64(a0)
        head = blk;
    80005044:	00007797          	auipc	a5,0x7
    80005048:	9697b623          	sd	s1,-1684(a5) # 8000b9b0 <_ZN11MemoryAlloc4headE>
    freeMemory += blk->size + MEM_BLOCK_SIZE;
    8000504c:	fc853783          	ld	a5,-56(a0)
    80005050:	00007717          	auipc	a4,0x7
    80005054:	95870713          	addi	a4,a4,-1704 # 8000b9a8 <_ZN11MemoryAlloc10freeMemoryE>
    80005058:	00073683          	ld	a3,0(a4)
    8000505c:	00d787b3          	add	a5,a5,a3
    80005060:	04078793          	addi	a5,a5,64
    80005064:	00f73023          	sd	a5,0(a4)
    tryToJoin(blk);
    80005068:	00048513          	mv	a0,s1
    8000506c:	00000097          	auipc	ra,0x0
    80005070:	e0c080e7          	jalr	-500(ra) # 80004e78 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>
    if (blk != head) {
    80005074:	00007797          	auipc	a5,0x7
    80005078:	93c7b783          	ld	a5,-1732(a5) # 8000b9b0 <_ZN11MemoryAlloc4headE>
    8000507c:	00978c63          	beq	a5,s1,80005094 <_ZN11MemoryAlloc8mem_freeEPv+0x98>
        while (curr->next != blk) curr = curr->next;
    80005080:	00078513          	mv	a0,a5
    80005084:	0007b783          	ld	a5,0(a5)
    80005088:	fe979ce3          	bne	a5,s1,80005080 <_ZN11MemoryAlloc8mem_freeEPv+0x84>
        tryToJoin(curr);
    8000508c:	00000097          	auipc	ra,0x0
    80005090:	dec080e7          	jalr	-532(ra) # 80004e78 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>
    updateLargest();
    80005094:	00000097          	auipc	ra,0x0
    80005098:	e34080e7          	jalr	-460(ra) # 80004ec8 <_ZN11MemoryAlloc13updateLargestEv>
    return 0;
    8000509c:	00000513          	li	a0,0
}
    800050a0:	01813083          	ld	ra,24(sp)
    800050a4:	01013403          	ld	s0,16(sp)
    800050a8:	00813483          	ld	s1,8(sp)
    800050ac:	02010113          	addi	sp,sp,32
    800050b0:	00008067          	ret
        while (curr->next && curr->next < blk) {
    800050b4:	00078713          	mv	a4,a5
    800050b8:	0007b783          	ld	a5,0(a5)
    800050bc:	00078463          	beqz	a5,800050c4 <_ZN11MemoryAlloc8mem_freeEPv+0xc8>
    800050c0:	fe97eae3          	bltu	a5,s1,800050b4 <_ZN11MemoryAlloc8mem_freeEPv+0xb8>
        blk->next = curr->next;
    800050c4:	fcf53023          	sd	a5,-64(a0)
        curr->next = blk;
    800050c8:	00973023          	sd	s1,0(a4)
    800050cc:	f81ff06f          	j	8000504c <_ZN11MemoryAlloc8mem_freeEPv+0x50>
        return -1;
    800050d0:	fff00513          	li	a0,-1
    800050d4:	00008067          	ret
    800050d8:	fff00513          	li	a0,-1
    800050dc:	00008067          	ret
    800050e0:	fff00513          	li	a0,-1
}
    800050e4:	00008067          	ret

00000000800050e8 <_ZN11MemoryAlloc18mem_get_free_spaceEv>:

size_t MemoryAlloc::mem_get_free_space() {
    800050e8:	ff010113          	addi	sp,sp,-16
    800050ec:	00813423          	sd	s0,8(sp)
    800050f0:	01010413          	addi	s0,sp,16
    return freeMemory;
}
    800050f4:	00007517          	auipc	a0,0x7
    800050f8:	8b453503          	ld	a0,-1868(a0) # 8000b9a8 <_ZN11MemoryAlloc10freeMemoryE>
    800050fc:	00813403          	ld	s0,8(sp)
    80005100:	01010113          	addi	sp,sp,16
    80005104:	00008067          	ret

0000000080005108 <_ZN11MemoryAlloc26mem_get_largest_free_blockEv>:

size_t MemoryAlloc::mem_get_largest_free_block() {
    80005108:	ff010113          	addi	sp,sp,-16
    8000510c:	00813423          	sd	s0,8(sp)
    80005110:	01010413          	addi	s0,sp,16
    return largestFreeBlock;
}
    80005114:	00007517          	auipc	a0,0x7
    80005118:	88c53503          	ld	a0,-1908(a0) # 8000b9a0 <_ZN11MemoryAlloc16largestFreeBlockE>
    8000511c:	00813403          	ld	s0,8(sp)
    80005120:	01010113          	addi	sp,sp,16
    80005124:	00008067          	ret

0000000080005128 <_Z12_printStringPKc>:
#include "../h/print.hpp"
#include "../h/riscv.hpp"
#include "../lib/console.h"

void _printString(char const *string)
{
    80005128:	fe010113          	addi	sp,sp,-32
    8000512c:	00113c23          	sd	ra,24(sp)
    80005130:	00813823          	sd	s0,16(sp)
    80005134:	00913423          	sd	s1,8(sp)
    80005138:	02010413          	addi	s0,sp,32
    8000513c:	00050493          	mv	s1,a0
    80005140:	0100006f          	j	80005150 <_Z12_printStringPKc+0x28>
    while (*string != '\0')
    {
        __putc(*string);
    80005144:	00003097          	auipc	ra,0x3
    80005148:	1b8080e7          	jalr	440(ra) # 800082fc <__putc>
        string++;
    8000514c:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    80005150:	0004c503          	lbu	a0,0(s1)
    80005154:	fe0518e3          	bnez	a0,80005144 <_Z12_printStringPKc+0x1c>
    }
}
    80005158:	01813083          	ld	ra,24(sp)
    8000515c:	01013403          	ld	s0,16(sp)
    80005160:	00813483          	ld	s1,8(sp)
    80005164:	02010113          	addi	sp,sp,32
    80005168:	00008067          	ret

000000008000516c <_Z13_printIntegermi>:

void _printInteger(uint64 integer, int base)
{
    8000516c:	fd010113          	addi	sp,sp,-48
    80005170:	02113423          	sd	ra,40(sp)
    80005174:	02813023          	sd	s0,32(sp)
    80005178:	00913c23          	sd	s1,24(sp)
    8000517c:	03010413          	addi	s0,sp,48
    {
        neg = 1;
        x = -integer;
    } else
    {
        x = integer;
    80005180:	0005051b          	sext.w	a0,a0
    }

    i = 0;
    80005184:	00000493          	li	s1,0
    do
    {
        buf[i++] = digits[x % base];
    80005188:	0005871b          	sext.w	a4,a1
    8000518c:	02b576bb          	remuw	a3,a0,a1
    80005190:	02069613          	slli	a2,a3,0x20
    80005194:	02065613          	srli	a2,a2,0x20
    80005198:	00004697          	auipc	a3,0x4
    8000519c:	5d868693          	addi	a3,a3,1496 # 80009770 <_ZZ13_printIntegermiE6digits>
    800051a0:	00c686b3          	add	a3,a3,a2
    800051a4:	0006c683          	lbu	a3,0(a3)
    800051a8:	fe040613          	addi	a2,s0,-32
    800051ac:	009607b3          	add	a5,a2,s1
    800051b0:	0014849b          	addiw	s1,s1,1
    800051b4:	fed78823          	sb	a3,-16(a5)
    } while ((x /= base) != 0);
    800051b8:	0005069b          	sext.w	a3,a0
    800051bc:	02b5553b          	divuw	a0,a0,a1
    800051c0:	fce6f4e3          	bgeu	a3,a4,80005188 <_Z13_printIntegermi+0x1c>
    800051c4:	0180006f          	j	800051dc <_Z13_printIntegermi+0x70>
    if (neg)
        buf[i++] = '-';

    while (--i >= 0) { __putc(buf[i]); }
    800051c8:	fe040793          	addi	a5,s0,-32
    800051cc:	009787b3          	add	a5,a5,s1
    800051d0:	ff07c503          	lbu	a0,-16(a5)
    800051d4:	00003097          	auipc	ra,0x3
    800051d8:	128080e7          	jalr	296(ra) # 800082fc <__putc>
    800051dc:	fff4849b          	addiw	s1,s1,-1
    800051e0:	fe04d4e3          	bgez	s1,800051c8 <_Z13_printIntegermi+0x5c>
    800051e4:	02813083          	ld	ra,40(sp)
    800051e8:	02013403          	ld	s0,32(sp)
    800051ec:	01813483          	ld	s1,24(sp)
    800051f0:	03010113          	addi	sp,sp,48
    800051f4:	00008067          	ret

00000000800051f8 <_ZN5Riscv10popSppSpieEv>:
#include "../h/MemoryAlloc.hpp"
#include "../h/print.hpp"
#include "../h/Semaphore.hpp"

void Riscv::popSppSpie()
{
    800051f8:	ff010113          	addi	sp,sp,-16
    800051fc:	00813423          	sd	s0,8(sp)
    80005200:	01010413          	addi	s0,sp,16
    asm volatile ("csrs sstatus, %[mask]" : : [mask] "r"(mask));
}

inline void Riscv::mc_sstatus(uint64 mask)
{
    asm volatile ("csrc sstatus, %[mask]" : : [mask] "r"(mask));
    80005204:	10000793          	li	a5,256
    80005208:	1007b073          	csrc	sstatus,a5
    mc_sstatus(SSTATUS_SPP);
    asm volatile("csrw sepc, ra");
    8000520c:	14109073          	csrw	sepc,ra
    asm volatile("sret");
    80005210:	10200073          	sret
}
    80005214:	00813403          	ld	s0,8(sp)
    80005218:	01010113          	addi	sp,sp,16
    8000521c:	00008067          	ret

0000000080005220 <_ZN5Riscv20handleSupervisorTrapEv>:

void Riscv::handleSupervisorTrap()
{
    80005220:	f4010113          	addi	sp,sp,-192
    80005224:	0a113c23          	sd	ra,184(sp)
    80005228:	0a813823          	sd	s0,176(sp)
    8000522c:	0a913423          	sd	s1,168(sp)
    80005230:	0c010413          	addi	s0,sp,192
    asm volatile ("csrr %[sepc], sepc" : [sepc] "=r"(sepc));
    80005234:	141027f3          	csrr	a5,sepc
    80005238:	f4f43c23          	sd	a5,-168(s0)
    return sepc;
    8000523c:	f5843783          	ld	a5,-168(s0)
    uint64 volatile sepc = r_sepc();
    80005240:	fcf43c23          	sd	a5,-40(s0)
}

inline uint64 Riscv::r_sstatus()
{
    uint64 volatile sstatus;
    asm volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    80005244:	100027f3          	csrr	a5,sstatus
    80005248:	f4f43823          	sd	a5,-176(s0)
    return sstatus;
    8000524c:	f5043783          	ld	a5,-176(s0)
    uint64 volatile sstatus = r_sstatus();
    80005250:	fcf43823          	sd	a5,-48(s0)
    asm volatile ("csrr %[scause], scause" : [scause] "=r"(scause));
    80005254:	142027f3          	csrr	a5,scause
    80005258:	f4f43423          	sd	a5,-184(s0)
    return scause;
    8000525c:	f4843483          	ld	s1,-184(s0)
    uint64 scause = r_scause();
    if (scause == 8 || scause == 9)
    80005260:	ff848713          	addi	a4,s1,-8
    80005264:	00100793          	li	a5,1
    80005268:	06e7fc63          	bgeu	a5,a4,800052e0 <_ZN5Riscv20handleSupervisorTrapEv+0xc0>
                __putc(r_stack_reg(A1));
                break;
            }
        }
    }
    else if (scause == 0x8000000000000001UL)
    8000526c:	fff00793          	li	a5,-1
    80005270:	03f79793          	slli	a5,a5,0x3f
    80005274:	00178793          	addi	a5,a5,1
    80005278:	28f48a63          	beq	s1,a5,8000550c <_ZN5Riscv20handleSupervisorTrapEv+0x2ec>
        // {
        //     TCB::timeSliceCounter = 0;
        //     TCB::dispatch();
        // }
    }
    else if (scause == 0x8000000000000009UL)
    8000527c:	fff00793          	li	a5,-1
    80005280:	03f79793          	slli	a5,a5,0x3f
    80005284:	00978793          	addi	a5,a5,9
    80005288:	2af48863          	beq	s1,a5,80005538 <_ZN5Riscv20handleSupervisorTrapEv+0x318>
        // interrupt: yes; cause code: supervisor external interrupt (PLIC; could be keyboard)
        console_handler();
    }
    else
    {
        _printString("Unhandled exception, SCAUSE: ");
    8000528c:	00004517          	auipc	a0,0x4
    80005290:	4fc50513          	addi	a0,a0,1276 # 80009788 <_ZZ13_printIntegermiE6digits+0x18>
    80005294:	00000097          	auipc	ra,0x0
    80005298:	e94080e7          	jalr	-364(ra) # 80005128 <_Z12_printStringPKc>
        _printInteger(scause, 16);
    8000529c:	01000593          	li	a1,16
    800052a0:	00048513          	mv	a0,s1
    800052a4:	00000097          	auipc	ra,0x0
    800052a8:	ec8080e7          	jalr	-312(ra) # 8000516c <_Z13_printIntegermi>
        _printString(", SEPC: ");
    800052ac:	00004517          	auipc	a0,0x4
    800052b0:	4fc50513          	addi	a0,a0,1276 # 800097a8 <_ZZ13_printIntegermiE6digits+0x38>
    800052b4:	00000097          	auipc	ra,0x0
    800052b8:	e74080e7          	jalr	-396(ra) # 80005128 <_Z12_printStringPKc>
        _printInteger(sepc, 16);
    800052bc:	fd843503          	ld	a0,-40(s0)
    800052c0:	01000593          	li	a1,16
    800052c4:	00000097          	auipc	ra,0x0
    800052c8:	ea8080e7          	jalr	-344(ra) # 8000516c <_Z13_printIntegermi>
        _printString("\n");
    800052cc:	00004517          	auipc	a0,0x4
    800052d0:	36450513          	addi	a0,a0,868 # 80009630 <_ZTV7WorkerD+0x168>
    800052d4:	00000097          	auipc	ra,0x0
    800052d8:	e54080e7          	jalr	-428(ra) # 80005128 <_Z12_printStringPKc>
        while(1);
    800052dc:	0000006f          	j	800052dc <_ZN5Riscv20handleSupervisorTrapEv+0xbc>
        sepc += 4;
    800052e0:	fd843783          	ld	a5,-40(s0)
    800052e4:	00478793          	addi	a5,a5,4
    800052e8:	fcf43c23          	sd	a5,-40(s0)
};

inline uint64 Riscv::r_stack_reg(uint64 reg)
{
    uint64 volatile regValue;
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800052ec:	05043783          	ld	a5,80(s0)
    800052f0:	f6f43023          	sd	a5,-160(s0)
    return regValue;
    800052f4:	f6043783          	ld	a5,-160(s0)
        switch (call)
    800052f8:	04200713          	li	a4,66
    800052fc:	20f76c63          	bltu	a4,a5,80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>
    80005300:	00279793          	slli	a5,a5,0x2
    80005304:	00004717          	auipc	a4,0x4
    80005308:	4b070713          	addi	a4,a4,1200 # 800097b4 <_ZZ13_printIntegermiE6digits+0x44>
    8000530c:	00e787b3          	add	a5,a5,a4
    80005310:	0007a783          	lw	a5,0(a5)
    80005314:	00e787b3          	add	a5,a5,a4
    80005318:	00078067          	jr	a5
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    8000531c:	05843783          	ld	a5,88(s0)
    80005320:	f6f43423          	sd	a5,-152(s0)
    return regValue;
    80005324:	f6843483          	ld	s1,-152(s0)
                void * ptr = MemoryAlloc::getInstance().mem_alloc(size);
    80005328:	00000097          	auipc	ra,0x0
    8000532c:	b18080e7          	jalr	-1256(ra) # 80004e40 <_ZN11MemoryAlloc11getInstanceEv>
    80005330:	00048593          	mv	a1,s1
    80005334:	00000097          	auipc	ra,0x0
    80005338:	bdc080e7          	jalr	-1060(ra) # 80004f10 <_ZN11MemoryAlloc9mem_allocEm>
}

inline void Riscv::w_stack_reg(uint64 reg, uint64 value)
{
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    8000533c:	04a43823          	sd	a0,80(s0)
}
    80005340:	1d40006f          	j	80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005344:	05843783          	ld	a5,88(s0)
    80005348:	f6f43823          	sd	a5,-144(s0)
    return regValue;
    8000534c:	f7043483          	ld	s1,-144(s0)
                int ret=MemoryAlloc::getInstance().mem_free(mem);
    80005350:	00000097          	auipc	ra,0x0
    80005354:	af0080e7          	jalr	-1296(ra) # 80004e40 <_ZN11MemoryAlloc11getInstanceEv>
    80005358:	00048513          	mv	a0,s1
    8000535c:	00000097          	auipc	ra,0x0
    80005360:	ca0080e7          	jalr	-864(ra) # 80004ffc <_ZN11MemoryAlloc8mem_freeEPv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005364:	04a43823          	sd	a0,80(s0)
}
    80005368:	1ac0006f          	j	80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>
                size_t freeSpace=MemoryAlloc::getInstance().mem_get_free_space();
    8000536c:	00000097          	auipc	ra,0x0
    80005370:	ad4080e7          	jalr	-1324(ra) # 80004e40 <_ZN11MemoryAlloc11getInstanceEv>
    80005374:	00000097          	auipc	ra,0x0
    80005378:	d74080e7          	jalr	-652(ra) # 800050e8 <_ZN11MemoryAlloc18mem_get_free_spaceEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    8000537c:	04a43823          	sd	a0,80(s0)
}
    80005380:	1940006f          	j	80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>
                size_t largestFreeBlock=MemoryAlloc::getInstance().mem_get_largest_free_block();
    80005384:	00000097          	auipc	ra,0x0
    80005388:	abc080e7          	jalr	-1348(ra) # 80004e40 <_ZN11MemoryAlloc11getInstanceEv>
    8000538c:	00000097          	auipc	ra,0x0
    80005390:	d7c080e7          	jalr	-644(ra) # 80005108 <_ZN11MemoryAlloc26mem_get_largest_free_blockEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005394:	04a43823          	sd	a0,80(s0)
}
    80005398:	17c0006f          	j	80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    8000539c:	05843783          	ld	a5,88(s0)
    800053a0:	f8f43823          	sd	a5,-112(s0)
    return regValue;
    800053a4:	f9043483          	ld	s1,-112(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800053a8:	06043783          	ld	a5,96(s0)
    800053ac:	f8f43423          	sd	a5,-120(s0)
    return regValue;
    800053b0:	f8843503          	ld	a0,-120(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800053b4:	06843783          	ld	a5,104(s0)
    800053b8:	f8f43023          	sd	a5,-128(s0)
    return regValue;
    800053bc:	f8043583          	ld	a1,-128(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800053c0:	07043783          	ld	a5,112(s0)
    800053c4:	f6f43c23          	sd	a5,-136(s0)
    return regValue;
    800053c8:	f7843603          	ld	a2,-136(s0)
                TCB* thread = TCB::createThread((TCB::Body)start_routine, arg, (uint64*)stack);
    800053cc:	00001097          	auipc	ra,0x1
    800053d0:	ce8080e7          	jalr	-792(ra) # 800060b4 <_ZN3TCB12createThreadEPFvPvES0_Pm>
                if (handle) *handle = (thread_t)thread;
    800053d4:	00048463          	beqz	s1,800053dc <_ZN5Riscv20handleSupervisorTrapEv+0x1bc>
    800053d8:	00a4b023          	sd	a0,0(s1)
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800053dc:	00000793          	li	a5,0
    800053e0:	04f43823          	sd	a5,80(s0)
}
    800053e4:	1300006f          	j	80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>
                TCB::exit();
    800053e8:	00001097          	auipc	ra,0x1
    800053ec:	dd0080e7          	jalr	-560(ra) # 800061b8 <_ZN3TCB4exitEv>
                break;
    800053f0:	1240006f          	j	80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>
                TCB::dispatch();
    800053f4:	00001097          	auipc	ra,0x1
    800053f8:	d54080e7          	jalr	-684(ra) # 80006148 <_ZN3TCB8dispatchEv>
                break;
    800053fc:	1180006f          	j	80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005400:	05843783          	ld	a5,88(s0)
    80005404:	f8f43c23          	sd	a5,-104(s0)
    return regValue;
    80005408:	f9843503          	ld	a0,-104(s0)
                TCB::join((TCB*)handle);
    8000540c:	00001097          	auipc	ra,0x1
    80005410:	dec080e7          	jalr	-532(ra) # 800061f8 <_ZN3TCB4joinEPS_>
                break;
    80005414:	1000006f          	j	80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005418:	05843783          	ld	a5,88(s0)
    8000541c:	faf43423          	sd	a5,-88(s0)
    return regValue;
    80005420:	fa843503          	ld	a0,-88(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005424:	06043783          	ld	a5,96(s0)
    80005428:	faf43023          	sd	a5,-96(s0)
    return regValue;
    8000542c:	fa043583          	ld	a1,-96(s0)
                int ret = _Semaphore::createHandleSemaphore(handle, init);
    80005430:	0005859b          	sext.w	a1,a1
    80005434:	00000097          	auipc	ra,0x0
    80005438:	4a8080e7          	jalr	1192(ra) # 800058dc <_ZN10_Semaphore21createHandleSemaphoreEPPS_j>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    8000543c:	04a43823          	sd	a0,80(s0)
}
    80005440:	0d40006f          	j	80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005444:	05843783          	ld	a5,88(s0)
    80005448:	faf43823          	sd	a5,-80(s0)
    return regValue;
    8000544c:	fb043483          	ld	s1,-80(s0)
                if (!sem) {
    80005450:	00049863          	bnez	s1,80005460 <_ZN5Riscv20handleSupervisorTrapEv+0x240>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005454:	fff00793          	li	a5,-1
    80005458:	04f43823          	sd	a5,80(s0)
}
    8000545c:	0b80006f          	j	80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>
                delete sem;
    80005460:	00048513          	mv	a0,s1
    80005464:	00000097          	auipc	ra,0x0
    80005468:	250080e7          	jalr	592(ra) # 800056b4 <_ZN10_SemaphoreD1Ev>
    8000546c:	00048513          	mv	a0,s1
    80005470:	00001097          	auipc	ra,0x1
    80005474:	8ac080e7          	jalr	-1876(ra) # 80005d1c <_ZdlPv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005478:	00000793          	li	a5,0
    8000547c:	04f43823          	sd	a5,80(s0)
}
    80005480:	0940006f          	j	80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005484:	05843783          	ld	a5,88(s0)
    80005488:	faf43c23          	sd	a5,-72(s0)
    return regValue;
    8000548c:	fb843503          	ld	a0,-72(s0)
                if (!sem) {
    80005490:	00051863          	bnez	a0,800054a0 <_ZN5Riscv20handleSupervisorTrapEv+0x280>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005494:	fff00793          	li	a5,-1
    80005498:	04f43823          	sd	a5,80(s0)
}
    8000549c:	0780006f          	j	80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>
                int ret = sem->wait();
    800054a0:	00000097          	auipc	ra,0x0
    800054a4:	32c080e7          	jalr	812(ra) # 800057cc <_ZN10_Semaphore4waitEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800054a8:	04a43823          	sd	a0,80(s0)
}
    800054ac:	0680006f          	j	80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800054b0:	05843783          	ld	a5,88(s0)
    800054b4:	fcf43023          	sd	a5,-64(s0)
    return regValue;
    800054b8:	fc043503          	ld	a0,-64(s0)
                if (!sem) {
    800054bc:	00051863          	bnez	a0,800054cc <_ZN5Riscv20handleSupervisorTrapEv+0x2ac>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800054c0:	fff00793          	li	a5,-1
    800054c4:	04f43823          	sd	a5,80(s0)
}
    800054c8:	04c0006f          	j	80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>
                sem->signal();
    800054cc:	00000097          	auipc	ra,0x0
    800054d0:	3c8080e7          	jalr	968(ra) # 80005894 <_ZN10_Semaphore6signalEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800054d4:	00000793          	li	a5,0
    800054d8:	04f43823          	sd	a5,80(s0)
}
    800054dc:	0380006f          	j	80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>
                char c = __getc();
    800054e0:	00003097          	auipc	ra,0x3
    800054e4:	e58080e7          	jalr	-424(ra) # 80008338 <__getc>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800054e8:	04a43823          	sd	a0,80(s0)
}
    800054ec:	0280006f          	j	80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800054f0:	05843783          	ld	a5,88(s0)
    800054f4:	fcf43423          	sd	a5,-56(s0)
    return regValue;
    800054f8:	fc843503          	ld	a0,-56(s0)
                __putc(r_stack_reg(A1));
    800054fc:	0ff57513          	andi	a0,a0,255
    80005500:	00003097          	auipc	ra,0x3
    80005504:	dfc080e7          	jalr	-516(ra) # 800082fc <__putc>
                break;
    80005508:	00c0006f          	j	80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>
    asm volatile ("csrc sip, %[mask]" : : [mask] "r"(mask));
    8000550c:	00200793          	li	a5,2
    80005510:	1447b073          	csrc	sip,a5
    }
    
    w_sstatus(sstatus);
    80005514:	fd043783          	ld	a5,-48(s0)
    asm volatile ("csrw sstatus, %[sstatus]" : : [sstatus] "r"(sstatus));
    80005518:	10079073          	csrw	sstatus,a5
    w_sepc(sepc);
    8000551c:	fd843783          	ld	a5,-40(s0)
    asm volatile ("csrw sepc, %[sepc]" : : [sepc] "r"(sepc));
    80005520:	14179073          	csrw	sepc,a5
    80005524:	0b813083          	ld	ra,184(sp)
    80005528:	0b013403          	ld	s0,176(sp)
    8000552c:	0a813483          	ld	s1,168(sp)
    80005530:	0c010113          	addi	sp,sp,192
    80005534:	00008067          	ret
        console_handler();
    80005538:	00003097          	auipc	ra,0x3
    8000553c:	e38080e7          	jalr	-456(ra) # 80008370 <console_handler>
    80005540:	fd5ff06f          	j	80005514 <_ZN5Riscv20handleSupervisorTrapEv+0x2f4>

0000000080005544 <_Z41__static_initialization_and_destruction_0ii>:
}

void Scheduler::put(TCB *tcb)
{
    readyThreadQueue.addLast(tcb);
    80005544:	ff010113          	addi	sp,sp,-16
    80005548:	00813423          	sd	s0,8(sp)
    8000554c:	01010413          	addi	s0,sp,16
    80005550:	00100793          	li	a5,1
    80005554:	00f50863          	beq	a0,a5,80005564 <_Z41__static_initialization_and_destruction_0ii+0x20>
    80005558:	00813403          	ld	s0,8(sp)
    8000555c:	01010113          	addi	sp,sp,16
    80005560:	00008067          	ret
    80005564:	000107b7          	lui	a5,0x10
    80005568:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    8000556c:	fef596e3          	bne	a1,a5,80005558 <_Z41__static_initialization_and_destruction_0ii+0x14>
        Elem *next;
        Elem(T* data,Elem *next):data(data),next(next){};
    };
    Elem *head,*tail;
public:
    List():head(0),tail(0){};
    80005570:	00006797          	auipc	a5,0x6
    80005574:	49878793          	addi	a5,a5,1176 # 8000ba08 <_ZN9Scheduler16readyThreadQueueE>
    80005578:	0007b023          	sd	zero,0(a5)
    8000557c:	0007b423          	sd	zero,8(a5)
    80005580:	fd9ff06f          	j	80005558 <_Z41__static_initialization_and_destruction_0ii+0x14>

0000000080005584 <_ZN9Scheduler3getEv>:
{
    80005584:	fe010113          	addi	sp,sp,-32
    80005588:	00113c23          	sd	ra,24(sp)
    8000558c:	00813823          	sd	s0,16(sp)
    80005590:	00913423          	sd	s1,8(sp)
    80005594:	02010413          	addi	s0,sp,32
            head=tail=elem;
        }
    }

    T* removeFirst(){
        if(!head){
    80005598:	00006517          	auipc	a0,0x6
    8000559c:	47053503          	ld	a0,1136(a0) # 8000ba08 <_ZN9Scheduler16readyThreadQueueE>
    800055a0:	04050263          	beqz	a0,800055e4 <_ZN9Scheduler3getEv+0x60>
            return 0;
        }
        else{
            Elem *elem=head;
            head=head->next;
    800055a4:	00853783          	ld	a5,8(a0)
    800055a8:	00006717          	auipc	a4,0x6
    800055ac:	46f73023          	sd	a5,1120(a4) # 8000ba08 <_ZN9Scheduler16readyThreadQueueE>
            if(!head){
    800055b0:	02078463          	beqz	a5,800055d8 <_ZN9Scheduler3getEv+0x54>
                tail=0;
            }
            T* ret=elem->data;
    800055b4:	00053483          	ld	s1,0(a0)
            delete elem;
    800055b8:	00000097          	auipc	ra,0x0
    800055bc:	764080e7          	jalr	1892(ra) # 80005d1c <_ZdlPv>
}
    800055c0:	00048513          	mv	a0,s1
    800055c4:	01813083          	ld	ra,24(sp)
    800055c8:	01013403          	ld	s0,16(sp)
    800055cc:	00813483          	ld	s1,8(sp)
    800055d0:	02010113          	addi	sp,sp,32
    800055d4:	00008067          	ret
                tail=0;
    800055d8:	00006797          	auipc	a5,0x6
    800055dc:	4207bc23          	sd	zero,1080(a5) # 8000ba10 <_ZN9Scheduler16readyThreadQueueE+0x8>
    800055e0:	fd5ff06f          	j	800055b4 <_ZN9Scheduler3getEv+0x30>
            return 0;
    800055e4:	00050493          	mv	s1,a0
    return readyThreadQueue.removeFirst();
    800055e8:	fd9ff06f          	j	800055c0 <_ZN9Scheduler3getEv+0x3c>

00000000800055ec <_ZN9Scheduler3putEP3TCB>:
{
    800055ec:	fe010113          	addi	sp,sp,-32
    800055f0:	00113c23          	sd	ra,24(sp)
    800055f4:	00813823          	sd	s0,16(sp)
    800055f8:	00913423          	sd	s1,8(sp)
    800055fc:	02010413          	addi	s0,sp,32
    80005600:	00050493          	mv	s1,a0
        Elem *elem=new Elem(data,0);
    80005604:	01000513          	li	a0,16
    80005608:	00000097          	auipc	ra,0x0
    8000560c:	6c4080e7          	jalr	1732(ra) # 80005ccc <_Znwm>
        Elem(T* data,Elem *next):data(data),next(next){};
    80005610:	00953023          	sd	s1,0(a0)
    80005614:	00053423          	sd	zero,8(a0)
        if(tail){
    80005618:	00006797          	auipc	a5,0x6
    8000561c:	3f87b783          	ld	a5,1016(a5) # 8000ba10 <_ZN9Scheduler16readyThreadQueueE+0x8>
    80005620:	02078263          	beqz	a5,80005644 <_ZN9Scheduler3putEP3TCB+0x58>
            tail->next=elem;
    80005624:	00a7b423          	sd	a0,8(a5)
            tail=elem;
    80005628:	00006797          	auipc	a5,0x6
    8000562c:	3ea7b423          	sd	a0,1000(a5) # 8000ba10 <_ZN9Scheduler16readyThreadQueueE+0x8>
    80005630:	01813083          	ld	ra,24(sp)
    80005634:	01013403          	ld	s0,16(sp)
    80005638:	00813483          	ld	s1,8(sp)
    8000563c:	02010113          	addi	sp,sp,32
    80005640:	00008067          	ret
            head=tail=elem;
    80005644:	00006797          	auipc	a5,0x6
    80005648:	3c478793          	addi	a5,a5,964 # 8000ba08 <_ZN9Scheduler16readyThreadQueueE>
    8000564c:	00a7b423          	sd	a0,8(a5)
    80005650:	00a7b023          	sd	a0,0(a5)
    80005654:	fddff06f          	j	80005630 <_ZN9Scheduler3putEP3TCB+0x44>

0000000080005658 <_GLOBAL__sub_I__ZN9Scheduler16readyThreadQueueE>:
    80005658:	ff010113          	addi	sp,sp,-16
    8000565c:	00113423          	sd	ra,8(sp)
    80005660:	00813023          	sd	s0,0(sp)
    80005664:	01010413          	addi	s0,sp,16
    80005668:	000105b7          	lui	a1,0x10
    8000566c:	fff58593          	addi	a1,a1,-1 # ffff <_entry-0x7fff0001>
    80005670:	00100513          	li	a0,1
    80005674:	00000097          	auipc	ra,0x0
    80005678:	ed0080e7          	jalr	-304(ra) # 80005544 <_Z41__static_initialization_and_destruction_0ii>
    8000567c:	00813083          	ld	ra,8(sp)
    80005680:	00013403          	ld	s0,0(sp)
    80005684:	01010113          	addi	sp,sp,16
    80005688:	00008067          	ret

000000008000568c <_ZN10_SemaphoreC1Ei>:
#include "../h/tcb.hpp"
#include "../h/scheduler.hpp"
#include "../h/MemoryAlloc.hpp"
#include "../h/syscall_cpp.hpp"

_Semaphore::_Semaphore(int init): value(init), closed(false), blockedQueue() {}
    8000568c:	ff010113          	addi	sp,sp,-16
    80005690:	00813423          	sd	s0,8(sp)
    80005694:	01010413          	addi	s0,sp,16
    80005698:	00b52023          	sw	a1,0(a0)
    8000569c:	00050223          	sb	zero,4(a0)
        Elem *next;
        Elem(T* data,Elem *next):data(data),next(next){};
    };
    Elem *head,*tail;
public:
    List():head(0),tail(0){};
    800056a0:	00053423          	sd	zero,8(a0)
    800056a4:	00053823          	sd	zero,16(a0)
    800056a8:	00813403          	ld	s0,8(sp)
    800056ac:	01010113          	addi	sp,sp,16
    800056b0:	00008067          	ret

00000000800056b4 <_ZN10_SemaphoreD1Ev>:


_Semaphore::~_Semaphore() {
    800056b4:	fe010113          	addi	sp,sp,-32
    800056b8:	00113c23          	sd	ra,24(sp)
    800056bc:	00813823          	sd	s0,16(sp)
    800056c0:	00913423          	sd	s1,8(sp)
    800056c4:	01213023          	sd	s2,0(sp)
    800056c8:	02010413          	addi	s0,sp,32
    800056cc:	00050913          	mv	s2,a0
    800056d0:	0240006f          	j	800056f4 <_ZN10_SemaphoreD1Ev+0x40>
            Elem *elem=head;
            head=head->next;
            if(!head){
                tail=0;
            }
            T* ret=elem->data;
    800056d4:	00053483          	ld	s1,0(a0)
            delete elem;
    800056d8:	00000097          	auipc	ra,0x0
    800056dc:	644080e7          	jalr	1604(ra) # 80005d1c <_ZdlPv>
    while (TCB* t = blockedQueue.removeFirst()) {
    800056e0:	02048c63          	beqz	s1,80005718 <_ZN10_SemaphoreD1Ev+0x64>
public:
    ~TCB() { delete stack; }

    bool isFinished() const { return finished; }

    void setFinished(bool value) { finished = value; }
    800056e4:	02048823          	sb	zero,48(s1)
        t->setFinished(false);
        Scheduler::put(t);
    800056e8:	00048513          	mv	a0,s1
    800056ec:	00000097          	auipc	ra,0x0
    800056f0:	f00080e7          	jalr	-256(ra) # 800055ec <_ZN9Scheduler3putEP3TCB>
        if(!head){
    800056f4:	00893503          	ld	a0,8(s2)
    800056f8:	00050c63          	beqz	a0,80005710 <_ZN10_SemaphoreD1Ev+0x5c>
            head=head->next;
    800056fc:	00853783          	ld	a5,8(a0)
    80005700:	00f93423          	sd	a5,8(s2)
            if(!head){
    80005704:	fc0798e3          	bnez	a5,800056d4 <_ZN10_SemaphoreD1Ev+0x20>
                tail=0;
    80005708:	00093823          	sd	zero,16(s2)
    8000570c:	fc9ff06f          	j	800056d4 <_ZN10_SemaphoreD1Ev+0x20>
            return 0;
    80005710:	00050493          	mv	s1,a0
    80005714:	fcdff06f          	j	800056e0 <_ZN10_SemaphoreD1Ev+0x2c>
    }
}
    80005718:	01813083          	ld	ra,24(sp)
    8000571c:	01013403          	ld	s0,16(sp)
    80005720:	00813483          	ld	s1,8(sp)
    80005724:	00013903          	ld	s2,0(sp)
    80005728:	02010113          	addi	sp,sp,32
    8000572c:	00008067          	ret

0000000080005730 <_ZN10_Semaphore5blockEv>:
    if(value <= 0){
        unblock();
    }
}

void _Semaphore::block() {
    80005730:	fd010113          	addi	sp,sp,-48
    80005734:	02113423          	sd	ra,40(sp)
    80005738:	02813023          	sd	s0,32(sp)
    8000573c:	00913c23          	sd	s1,24(sp)
    80005740:	01213823          	sd	s2,16(sp)
    80005744:	01313423          	sd	s3,8(sp)
    80005748:	03010413          	addi	s0,sp,48
    if(TCB::running->isFinished()) return;
    8000574c:	00006917          	auipc	s2,0x6
    80005750:	27493903          	ld	s2,628(s2) # 8000b9c0 <_ZN3TCB7runningE>
    bool isFinished() const { return finished; }
    80005754:	03094783          	lbu	a5,48(s2)
    80005758:	02078063          	beqz	a5,80005778 <_ZN10_Semaphore5blockEv+0x48>

    blockedQueue.addLast(TCB::running);
    TCB::running->setBlocked(true);
    TCB::dispatch();
}
    8000575c:	02813083          	ld	ra,40(sp)
    80005760:	02013403          	ld	s0,32(sp)
    80005764:	01813483          	ld	s1,24(sp)
    80005768:	01013903          	ld	s2,16(sp)
    8000576c:	00813983          	ld	s3,8(sp)
    80005770:	03010113          	addi	sp,sp,48
    80005774:	00008067          	ret
    80005778:	00050493          	mv	s1,a0
    blockedQueue.addLast(TCB::running);
    8000577c:	00850993          	addi	s3,a0,8
        Elem *elem=new Elem(data,0);
    80005780:	01000513          	li	a0,16
    80005784:	00000097          	auipc	ra,0x0
    80005788:	548080e7          	jalr	1352(ra) # 80005ccc <_Znwm>
        Elem(T* data,Elem *next):data(data),next(next){};
    8000578c:	01253023          	sd	s2,0(a0)
    80005790:	00053423          	sd	zero,8(a0)
        if(tail){
    80005794:	0089b783          	ld	a5,8(s3)
    80005798:	02078463          	beqz	a5,800057c0 <_ZN10_Semaphore5blockEv+0x90>
            tail->next=elem;
    8000579c:	00a7b423          	sd	a0,8(a5)
            tail=elem;
    800057a0:	00a9b423          	sd	a0,8(s3)

    
    bool isBlocked() const { return blocked; }

    void setBlocked(bool value) { blocked = value; }
    800057a4:	00006797          	auipc	a5,0x6
    800057a8:	21c7b783          	ld	a5,540(a5) # 8000b9c0 <_ZN3TCB7runningE>
    800057ac:	00100713          	li	a4,1
    800057b0:	02e788a3          	sb	a4,49(a5)
    TCB::dispatch();
    800057b4:	00001097          	auipc	ra,0x1
    800057b8:	994080e7          	jalr	-1644(ra) # 80006148 <_ZN3TCB8dispatchEv>
    800057bc:	fa1ff06f          	j	8000575c <_ZN10_Semaphore5blockEv+0x2c>
            head=tail=elem;
    800057c0:	00a9b423          	sd	a0,8(s3)
    800057c4:	00a4b423          	sd	a0,8(s1)
    800057c8:	fddff06f          	j	800057a4 <_ZN10_Semaphore5blockEv+0x74>

00000000800057cc <_ZN10_Semaphore4waitEv>:
    if(closed)return -1;
    800057cc:	00454783          	lbu	a5,4(a0)
    800057d0:	04079663          	bnez	a5,8000581c <_ZN10_Semaphore4waitEv+0x50>
    value--;
    800057d4:	00052783          	lw	a5,0(a0)
    800057d8:	fff7879b          	addiw	a5,a5,-1
    800057dc:	0007871b          	sext.w	a4,a5
    800057e0:	00f52023          	sw	a5,0(a0)
    if(value < 0){
    800057e4:	00074663          	bltz	a4,800057f0 <_ZN10_Semaphore4waitEv+0x24>
   return 0;
    800057e8:	00000513          	li	a0,0
}
    800057ec:	00008067          	ret
int _Semaphore::wait() {
    800057f0:	ff010113          	addi	sp,sp,-16
    800057f4:	00113423          	sd	ra,8(sp)
    800057f8:	00813023          	sd	s0,0(sp)
    800057fc:	01010413          	addi	s0,sp,16
        block();
    80005800:	00000097          	auipc	ra,0x0
    80005804:	f30080e7          	jalr	-208(ra) # 80005730 <_ZN10_Semaphore5blockEv>
   return 0;
    80005808:	00000513          	li	a0,0
}
    8000580c:	00813083          	ld	ra,8(sp)
    80005810:	00013403          	ld	s0,0(sp)
    80005814:	01010113          	addi	sp,sp,16
    80005818:	00008067          	ret
    if(closed)return -1;
    8000581c:	fff00513          	li	a0,-1
    80005820:	00008067          	ret

0000000080005824 <_ZN10_Semaphore7unblockEv>:

void _Semaphore::unblock() {
    80005824:	fe010113          	addi	sp,sp,-32
    80005828:	00113c23          	sd	ra,24(sp)
    8000582c:	00813823          	sd	s0,16(sp)
    80005830:	00913423          	sd	s1,8(sp)
    80005834:	02010413          	addi	s0,sp,32
    80005838:	00050793          	mv	a5,a0
        if(!head){
    8000583c:	00853503          	ld	a0,8(a0)
    80005840:	04050663          	beqz	a0,8000588c <_ZN10_Semaphore7unblockEv+0x68>
            head=head->next;
    80005844:	00853703          	ld	a4,8(a0)
    80005848:	00e7b423          	sd	a4,8(a5)
            if(!head){
    8000584c:	02070c63          	beqz	a4,80005884 <_ZN10_Semaphore7unblockEv+0x60>
            T* ret=elem->data;
    80005850:	00053483          	ld	s1,0(a0)
            delete elem;
    80005854:	00000097          	auipc	ra,0x0
    80005858:	4c8080e7          	jalr	1224(ra) # 80005d1c <_ZdlPv>
   TCB* t= blockedQueue.removeFirst();
   if(t){
    8000585c:	00048a63          	beqz	s1,80005870 <_ZN10_Semaphore7unblockEv+0x4c>
    80005860:	020488a3          	sb	zero,49(s1)
        t->setBlocked(false);
        Scheduler::put(t);
    80005864:	00048513          	mv	a0,s1
    80005868:	00000097          	auipc	ra,0x0
    8000586c:	d84080e7          	jalr	-636(ra) # 800055ec <_ZN9Scheduler3putEP3TCB>
   }
}
    80005870:	01813083          	ld	ra,24(sp)
    80005874:	01013403          	ld	s0,16(sp)
    80005878:	00813483          	ld	s1,8(sp)
    8000587c:	02010113          	addi	sp,sp,32
    80005880:	00008067          	ret
                tail=0;
    80005884:	0007b823          	sd	zero,16(a5)
    80005888:	fc9ff06f          	j	80005850 <_ZN10_Semaphore7unblockEv+0x2c>
            return 0;
    8000588c:	00050493          	mv	s1,a0
    80005890:	fcdff06f          	j	8000585c <_ZN10_Semaphore7unblockEv+0x38>

0000000080005894 <_ZN10_Semaphore6signalEv>:
    if(closed) return;
    80005894:	00454783          	lbu	a5,4(a0)
    80005898:	00079c63          	bnez	a5,800058b0 <_ZN10_Semaphore6signalEv+0x1c>
    value++;
    8000589c:	00052783          	lw	a5,0(a0)
    800058a0:	0017879b          	addiw	a5,a5,1
    800058a4:	0007871b          	sext.w	a4,a5
    800058a8:	00f52023          	sw	a5,0(a0)
    if(value <= 0){
    800058ac:	00e05463          	blez	a4,800058b4 <_ZN10_Semaphore6signalEv+0x20>
    800058b0:	00008067          	ret
void _Semaphore::signal() {
    800058b4:	ff010113          	addi	sp,sp,-16
    800058b8:	00113423          	sd	ra,8(sp)
    800058bc:	00813023          	sd	s0,0(sp)
    800058c0:	01010413          	addi	s0,sp,16
        unblock();
    800058c4:	00000097          	auipc	ra,0x0
    800058c8:	f60080e7          	jalr	-160(ra) # 80005824 <_ZN10_Semaphore7unblockEv>
}
    800058cc:	00813083          	ld	ra,8(sp)
    800058d0:	00013403          	ld	s0,0(sp)
    800058d4:	01010113          	addi	sp,sp,16
    800058d8:	00008067          	ret

00000000800058dc <_ZN10_Semaphore21createHandleSemaphoreEPPS_j>:
int _Semaphore::createHandleSemaphore(_Semaphore** handle, unsigned init) {
    if (!handle) return -1;
    800058dc:	06050463          	beqz	a0,80005944 <_ZN10_Semaphore21createHandleSemaphoreEPPS_j+0x68>
int _Semaphore::createHandleSemaphore(_Semaphore** handle, unsigned init) {
    800058e0:	fd010113          	addi	sp,sp,-48
    800058e4:	02113423          	sd	ra,40(sp)
    800058e8:	02813023          	sd	s0,32(sp)
    800058ec:	00913c23          	sd	s1,24(sp)
    800058f0:	01213823          	sd	s2,16(sp)
    800058f4:	01313423          	sd	s3,8(sp)
    800058f8:	03010413          	addi	s0,sp,48
    800058fc:	00050493          	mv	s1,a0
    80005900:	00058913          	mv	s2,a1

    *handle = new _Semaphore(init);
    80005904:	01800513          	li	a0,24
    80005908:	00000097          	auipc	ra,0x0
    8000590c:	3c4080e7          	jalr	964(ra) # 80005ccc <_Znwm>
    80005910:	00050993          	mv	s3,a0
    80005914:	00090593          	mv	a1,s2
    80005918:	00000097          	auipc	ra,0x0
    8000591c:	d74080e7          	jalr	-652(ra) # 8000568c <_ZN10_SemaphoreC1Ei>
    80005920:	0134b023          	sd	s3,0(s1)

    return 0;
    80005924:	00000513          	li	a0,0
    80005928:	02813083          	ld	ra,40(sp)
    8000592c:	02013403          	ld	s0,32(sp)
    80005930:	01813483          	ld	s1,24(sp)
    80005934:	01013903          	ld	s2,16(sp)
    80005938:	00813983          	ld	s3,8(sp)
    8000593c:	03010113          	addi	sp,sp,48
    80005940:	00008067          	ret
    if (!handle) return -1;
    80005944:	fff00513          	li	a0,-1
    80005948:	00008067          	ret

000000008000594c <_Z9mem_allocm>:
#include "../h/syscall_c.hpp"



void *mem_alloc(size_t size) {
    8000594c:	ff010113          	addi	sp,sp,-16
    80005950:	00813423          	sd	s0,8(sp)
    80005954:	01010413          	addi	s0,sp,16
    if(size==0) return nullptr;
    80005958:	02050663          	beqz	a0,80005984 <_Z9mem_allocm+0x38>
    size = (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;     
    8000595c:	03f50513          	addi	a0,a0,63
    80005960:	00655513          	srli	a0,a0,0x6
    asm volatile("mv a1, %[blocksize]" : :[blocksize] "r"(size));
    80005964:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(MEM_ALLOC));
    80005968:	00100793          	li	a5,1
    8000596c:	00078513          	mv	a0,a5

    asm volatile("ecall");
    80005970:	00000073          	ecall

    void *ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005974:	00050513          	mv	a0,a0
    return ret;
}
    80005978:	00813403          	ld	s0,8(sp)
    8000597c:	01010113          	addi	sp,sp,16
    80005980:	00008067          	ret
    if(size==0) return nullptr;
    80005984:	00000513          	li	a0,0
    80005988:	ff1ff06f          	j	80005978 <_Z9mem_allocm+0x2c>

000000008000598c <_Z8mem_freePv>:

int mem_free(void *mem) {
    8000598c:	ff010113          	addi	sp,sp,-16
    80005990:	00813423          	sd	s0,8(sp)
    80005994:	01010413          	addi	s0,sp,16
    if(mem==nullptr) return -1;
    80005998:	02050463          	beqz	a0,800059c0 <_Z8mem_freePv+0x34>
    asm volatile("mv a1, %[mem]" : :[mem] "r"(mem));
    8000599c:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(MEM_FREE));
    800059a0:	00200793          	li	a5,2
    800059a4:	00078513          	mv	a0,a5
    asm volatile("ecall");
    800059a8:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    800059ac:	00050513          	mv	a0,a0
    return ret;
    800059b0:	0005051b          	sext.w	a0,a0
}
    800059b4:	00813403          	ld	s0,8(sp)
    800059b8:	01010113          	addi	sp,sp,16
    800059bc:	00008067          	ret
    if(mem==nullptr) return -1;
    800059c0:	fff00513          	li	a0,-1
    800059c4:	ff1ff06f          	j	800059b4 <_Z8mem_freePv+0x28>

00000000800059c8 <_Z18mem_get_free_spacev>:

size_t mem_get_free_space() {
    800059c8:	ff010113          	addi	sp,sp,-16
    800059cc:	00813423          	sd	s0,8(sp)
    800059d0:	01010413          	addi	s0,sp,16
    asm volatile("mv a0,%0"::"r"(MEM_GET_FREE_SPACE));
    800059d4:	00300793          	li	a5,3
    800059d8:	00078513          	mv	a0,a5
    asm volatile("ecall");
    800059dc:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    800059e0:	00050513          	mv	a0,a0
    return ret;
}
    800059e4:	00813403          	ld	s0,8(sp)
    800059e8:	01010113          	addi	sp,sp,16
    800059ec:	00008067          	ret

00000000800059f0 <_Z26mem_get_largest_free_blockv>:

size_t mem_get_largest_free_block() {
    800059f0:	ff010113          	addi	sp,sp,-16
    800059f4:	00813423          	sd	s0,8(sp)
    800059f8:	01010413          	addi	s0,sp,16
    asm volatile("mv a0,%0"::"r"(MEM_GET_LARGEST_FREE_BLOCK));
    800059fc:	00400793          	li	a5,4
    80005a00:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005a04:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005a08:	00050513          	mv	a0,a0
    return ret;
}
    80005a0c:	00813403          	ld	s0,8(sp)
    80005a10:	01010113          	addi	sp,sp,16
    80005a14:	00008067          	ret

0000000080005a18 <_Z13thread_createPP7_threadPFvPvES2_>:

int thread_create(thread_t *handle, void(*start_routine)(void *), void *arg) {
    80005a18:	fd010113          	addi	sp,sp,-48
    80005a1c:	02113423          	sd	ra,40(sp)
    80005a20:	02813023          	sd	s0,32(sp)
    80005a24:	00913c23          	sd	s1,24(sp)
    80005a28:	01213823          	sd	s2,16(sp)
    80005a2c:	01313423          	sd	s3,8(sp)
    80005a30:	03010413          	addi	s0,sp,48
    80005a34:	00050913          	mv	s2,a0
    80005a38:	00058493          	mv	s1,a1
    80005a3c:	00060993          	mv	s3,a2
    void *stack_space = nullptr;
    if (start_routine) {
    80005a40:	04058863          	beqz	a1,80005a90 <_Z13thread_createPP7_threadPFvPvES2_+0x78>
        stack_space = mem_alloc(DEFAULT_STACK_SIZE);
    80005a44:	00001537          	lui	a0,0x1
    80005a48:	00000097          	auipc	ra,0x0
    80005a4c:	f04080e7          	jalr	-252(ra) # 8000594c <_Z9mem_allocm>
    }
    asm volatile("mv a4, %[stack]"         : : [stack] "r"(stack_space));
    80005a50:	00050713          	mv	a4,a0
    asm volatile("mv a3, %[arg]"           : : [arg] "r"(arg));
    80005a54:	00098693          	mv	a3,s3
    asm volatile("mv a2, %[start_routine]" : : [start_routine] "r"(start_routine));
    80005a58:	00048613          	mv	a2,s1
    asm volatile("mv a1, %[handle]"        : : [handle] "r"(handle));
    80005a5c:	00090593          	mv	a1,s2
    asm volatile("mv a0, %0"               : : "r"(THREAD_CREATE));
    80005a60:	01100793          	li	a5,17
    80005a64:	00078513          	mv	a0,a5

    asm volatile("ecall");
    80005a68:	00000073          	ecall

    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005a6c:	00050513          	mv	a0,a0
    return ret;
}
    80005a70:	0005051b          	sext.w	a0,a0
    80005a74:	02813083          	ld	ra,40(sp)
    80005a78:	02013403          	ld	s0,32(sp)
    80005a7c:	01813483          	ld	s1,24(sp)
    80005a80:	01013903          	ld	s2,16(sp)
    80005a84:	00813983          	ld	s3,8(sp)
    80005a88:	03010113          	addi	sp,sp,48
    80005a8c:	00008067          	ret
    void *stack_space = nullptr;
    80005a90:	00000513          	li	a0,0
    80005a94:	fbdff06f          	j	80005a50 <_Z13thread_createPP7_threadPFvPvES2_+0x38>

0000000080005a98 <_Z11thread_exitv>:

int thread_exit() {
    80005a98:	ff010113          	addi	sp,sp,-16
    80005a9c:	00813423          	sd	s0,8(sp)
    80005aa0:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(THREAD_EXIT));
    80005aa4:	01200793          	li	a5,18
    80005aa8:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005aac:	00000073          	ecall

    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005ab0:	00050513          	mv	a0,a0
    return ret;
}
    80005ab4:	0005051b          	sext.w	a0,a0
    80005ab8:	00813403          	ld	s0,8(sp)
    80005abc:	01010113          	addi	sp,sp,16
    80005ac0:	00008067          	ret

0000000080005ac4 <_Z15thread_dispatchv>:

void thread_dispatch() {
    80005ac4:	ff010113          	addi	sp,sp,-16
    80005ac8:	00813423          	sd	s0,8(sp)
    80005acc:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(THREAD_DISPATCH));
    80005ad0:	01300793          	li	a5,19
    80005ad4:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005ad8:	00000073          	ecall
}
    80005adc:	00813403          	ld	s0,8(sp)
    80005ae0:	01010113          	addi	sp,sp,16
    80005ae4:	00008067          	ret

0000000080005ae8 <_Z8sem_openPP4_semj>:

int sem_open(sem_t *handle, unsigned init) {
    80005ae8:	ff010113          	addi	sp,sp,-16
    80005aec:	00813423          	sd	s0,8(sp)
    80005af0:	01010413          	addi	s0,sp,16
    asm volatile("mv a2, %[init]"::[init] "r"(init));
    80005af4:	00058613          	mv	a2,a1
    asm volatile("mv a1, %[handle]"::[handle] "r"(handle));
    80005af8:	00050593          	mv	a1,a0
    asm volatile("mv a0, %0"::"r"(SEM_OPEN));
    80005afc:	02100793          	li	a5,33
    80005b00:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005b04:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005b08:	00050513          	mv	a0,a0
    return ret;
}
    80005b0c:	0005051b          	sext.w	a0,a0
    80005b10:	00813403          	ld	s0,8(sp)
    80005b14:	01010113          	addi	sp,sp,16
    80005b18:	00008067          	ret

0000000080005b1c <_Z9sem_closeP4_sem>:

int sem_close(sem_t handle) {
    80005b1c:	ff010113          	addi	sp,sp,-16
    80005b20:	00813423          	sd	s0,8(sp)
    80005b24:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    80005b28:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_CLOSE));
    80005b2c:	02200793          	li	a5,34
    80005b30:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005b34:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005b38:	00050513          	mv	a0,a0
    return ret;
}
    80005b3c:	0005051b          	sext.w	a0,a0
    80005b40:	00813403          	ld	s0,8(sp)
    80005b44:	01010113          	addi	sp,sp,16
    80005b48:	00008067          	ret

0000000080005b4c <_Z8sem_waitP4_sem>:

int sem_wait(sem_t handle) {
    80005b4c:	ff010113          	addi	sp,sp,-16
    80005b50:	00813423          	sd	s0,8(sp)
    80005b54:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    80005b58:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_WAIT));
    80005b5c:	02300793          	li	a5,35
    80005b60:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005b64:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005b68:	00050513          	mv	a0,a0
    return ret;
}
    80005b6c:	0005051b          	sext.w	a0,a0
    80005b70:	00813403          	ld	s0,8(sp)
    80005b74:	01010113          	addi	sp,sp,16
    80005b78:	00008067          	ret

0000000080005b7c <_Z10sem_signalP4_sem>:

int sem_signal(sem_t handle) {
    80005b7c:	ff010113          	addi	sp,sp,-16
    80005b80:	00813423          	sd	s0,8(sp)
    80005b84:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    80005b88:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_SIGNAL));
    80005b8c:	02400793          	li	a5,36
    80005b90:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005b94:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005b98:	00050513          	mv	a0,a0
    return ret;
}
    80005b9c:	0005051b          	sext.w	a0,a0
    80005ba0:	00813403          	ld	s0,8(sp)
    80005ba4:	01010113          	addi	sp,sp,16
    80005ba8:	00008067          	ret

0000000080005bac <_Z10time_sleepm>:

int time_sleep(time_t ms) {
    80005bac:	ff010113          	addi	sp,sp,-16
    80005bb0:	00813423          	sd	s0,8(sp)
    80005bb4:	01010413          	addi	s0,sp,16
    return 0;
}
    80005bb8:	00000513          	li	a0,0
    80005bbc:	00813403          	ld	s0,8(sp)
    80005bc0:	01010113          	addi	sp,sp,16
    80005bc4:	00008067          	ret

0000000080005bc8 <_Z4getcv>:

char getc() {
    80005bc8:	ff010113          	addi	sp,sp,-16
    80005bcc:	00813423          	sd	s0,8(sp)
    80005bd0:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(GETC));
    80005bd4:	04100793          	li	a5,65
    80005bd8:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005bdc:	00000073          	ecall
    char c;
    asm volatile("mv %[c], a0" : [c] "=r"(c));
    80005be0:	00050513          	mv	a0,a0
    return c;
}
    80005be4:	0ff57513          	andi	a0,a0,255
    80005be8:	00813403          	ld	s0,8(sp)
    80005bec:	01010113          	addi	sp,sp,16
    80005bf0:	00008067          	ret

0000000080005bf4 <_Z4putcc>:

void putc(char c) {
    80005bf4:	ff010113          	addi	sp,sp,-16
    80005bf8:	00813423          	sd	s0,8(sp)
    80005bfc:	01010413          	addi	s0,sp,16
    asm volatile("mv a1, %[ch]" : : [ch] "r"(c));
    80005c00:	00050593          	mv	a1,a0
    asm volatile("mv a0, %0" :: "r"(PUTC));
    80005c04:	04200793          	li	a5,66
    80005c08:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005c0c:	00000073          	ecall
}
    80005c10:	00813403          	ld	s0,8(sp)
    80005c14:	01010113          	addi	sp,sp,16
    80005c18:	00008067          	ret

0000000080005c1c <_Z11thread_joinP7_thread>:

void thread_join(thread_t handle){
    80005c1c:	ff010113          	addi	sp,sp,-16
    80005c20:	00813423          	sd	s0,8(sp)
    80005c24:	01010413          	addi	s0,sp,16
    asm volatile("mv a1, %[handle]" : : [handle] "r"(handle));
    80005c28:	00050593          	mv	a1,a0
    asm volatile("mv a0, %0" :: "r"(THREAD_JOIN));
    80005c2c:	01400793          	li	a5,20
    80005c30:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005c34:	00000073          	ecall
    80005c38:	00813403          	ld	s0,8(sp)
    80005c3c:	01010113          	addi	sp,sp,16
    80005c40:	00008067          	ret

0000000080005c44 <_ZN6ThreadD1Ev>:

Thread::Thread(void (*body)(void*), void* arg): handle(nullptr), body(body), arg(arg) {}

Thread::Thread(): handle(nullptr), body(wrapper), arg(this) {}

Thread::~Thread() {}
    80005c44:	ff010113          	addi	sp,sp,-16
    80005c48:	00813423          	sd	s0,8(sp)
    80005c4c:	01010413          	addi	s0,sp,16
    80005c50:	00004797          	auipc	a5,0x4
    80005c54:	c8078793          	addi	a5,a5,-896 # 800098d0 <_ZTV6Thread+0x10>
    80005c58:	00f53023          	sd	a5,0(a0) # 1000 <_entry-0x7ffff000>
    80005c5c:	00813403          	ld	s0,8(sp)
    80005c60:	01010113          	addi	sp,sp,16
    80005c64:	00008067          	ret

0000000080005c68 <_ZN6Thread7wrapperEPv>:

int Thread::start(){
    return thread_create(&handle, body, arg);
}

void Thread::wrapper(void* arg){
    80005c68:	ff010113          	addi	sp,sp,-16
    80005c6c:	00113423          	sd	ra,8(sp)
    80005c70:	00813023          	sd	s0,0(sp)
    80005c74:	01010413          	addi	s0,sp,16
    Thread* thread = (Thread*)arg;
    thread->run();
    80005c78:	00053783          	ld	a5,0(a0)
    80005c7c:	0007b783          	ld	a5,0(a5)
    80005c80:	000780e7          	jalr	a5
}
    80005c84:	00813083          	ld	ra,8(sp)
    80005c88:	00013403          	ld	s0,0(sp)
    80005c8c:	01010113          	addi	sp,sp,16
    80005c90:	00008067          	ret

0000000080005c94 <_ZN9SemaphoreD1Ev>:

Semaphore::Semaphore(int value){
    sem_open(&handle, value);
}

Semaphore::~Semaphore(){
    80005c94:	ff010113          	addi	sp,sp,-16
    80005c98:	00113423          	sd	ra,8(sp)
    80005c9c:	00813023          	sd	s0,0(sp)
    80005ca0:	01010413          	addi	s0,sp,16
    80005ca4:	00004797          	auipc	a5,0x4
    80005ca8:	c5478793          	addi	a5,a5,-940 # 800098f8 <_ZTV9Semaphore+0x10>
    80005cac:	00f53023          	sd	a5,0(a0)
    sem_close(handle);
    80005cb0:	00853503          	ld	a0,8(a0)
    80005cb4:	00000097          	auipc	ra,0x0
    80005cb8:	e68080e7          	jalr	-408(ra) # 80005b1c <_Z9sem_closeP4_sem>
}
    80005cbc:	00813083          	ld	ra,8(sp)
    80005cc0:	00013403          	ld	s0,0(sp)
    80005cc4:	01010113          	addi	sp,sp,16
    80005cc8:	00008067          	ret

0000000080005ccc <_Znwm>:
{
    80005ccc:	ff010113          	addi	sp,sp,-16
    80005cd0:	00113423          	sd	ra,8(sp)
    80005cd4:	00813023          	sd	s0,0(sp)
    80005cd8:	01010413          	addi	s0,sp,16
    return mem_alloc(size);
    80005cdc:	00000097          	auipc	ra,0x0
    80005ce0:	c70080e7          	jalr	-912(ra) # 8000594c <_Z9mem_allocm>
}
    80005ce4:	00813083          	ld	ra,8(sp)
    80005ce8:	00013403          	ld	s0,0(sp)
    80005cec:	01010113          	addi	sp,sp,16
    80005cf0:	00008067          	ret

0000000080005cf4 <_Znam>:
{
    80005cf4:	ff010113          	addi	sp,sp,-16
    80005cf8:	00113423          	sd	ra,8(sp)
    80005cfc:	00813023          	sd	s0,0(sp)
    80005d00:	01010413          	addi	s0,sp,16
    return mem_alloc(size);
    80005d04:	00000097          	auipc	ra,0x0
    80005d08:	c48080e7          	jalr	-952(ra) # 8000594c <_Z9mem_allocm>
}
    80005d0c:	00813083          	ld	ra,8(sp)
    80005d10:	00013403          	ld	s0,0(sp)
    80005d14:	01010113          	addi	sp,sp,16
    80005d18:	00008067          	ret

0000000080005d1c <_ZdlPv>:
{
    80005d1c:	ff010113          	addi	sp,sp,-16
    80005d20:	00113423          	sd	ra,8(sp)
    80005d24:	00813023          	sd	s0,0(sp)
    80005d28:	01010413          	addi	s0,sp,16
    mem_free(ptr);
    80005d2c:	00000097          	auipc	ra,0x0
    80005d30:	c60080e7          	jalr	-928(ra) # 8000598c <_Z8mem_freePv>
}
    80005d34:	00813083          	ld	ra,8(sp)
    80005d38:	00013403          	ld	s0,0(sp)
    80005d3c:	01010113          	addi	sp,sp,16
    80005d40:	00008067          	ret

0000000080005d44 <_ZN6ThreadD0Ev>:
Thread::~Thread() {}
    80005d44:	fe010113          	addi	sp,sp,-32
    80005d48:	00113c23          	sd	ra,24(sp)
    80005d4c:	00813823          	sd	s0,16(sp)
    80005d50:	00913423          	sd	s1,8(sp)
    80005d54:	02010413          	addi	s0,sp,32
    80005d58:	00050493          	mv	s1,a0
    80005d5c:	00000097          	auipc	ra,0x0
    80005d60:	ee8080e7          	jalr	-280(ra) # 80005c44 <_ZN6ThreadD1Ev>
    80005d64:	00048513          	mv	a0,s1
    80005d68:	00000097          	auipc	ra,0x0
    80005d6c:	fb4080e7          	jalr	-76(ra) # 80005d1c <_ZdlPv>
    80005d70:	01813083          	ld	ra,24(sp)
    80005d74:	01013403          	ld	s0,16(sp)
    80005d78:	00813483          	ld	s1,8(sp)
    80005d7c:	02010113          	addi	sp,sp,32
    80005d80:	00008067          	ret

0000000080005d84 <_ZN9SemaphoreD0Ev>:
Semaphore::~Semaphore(){
    80005d84:	fe010113          	addi	sp,sp,-32
    80005d88:	00113c23          	sd	ra,24(sp)
    80005d8c:	00813823          	sd	s0,16(sp)
    80005d90:	00913423          	sd	s1,8(sp)
    80005d94:	02010413          	addi	s0,sp,32
    80005d98:	00050493          	mv	s1,a0
}
    80005d9c:	00000097          	auipc	ra,0x0
    80005da0:	ef8080e7          	jalr	-264(ra) # 80005c94 <_ZN9SemaphoreD1Ev>
    80005da4:	00048513          	mv	a0,s1
    80005da8:	00000097          	auipc	ra,0x0
    80005dac:	f74080e7          	jalr	-140(ra) # 80005d1c <_ZdlPv>
    80005db0:	01813083          	ld	ra,24(sp)
    80005db4:	01013403          	ld	s0,16(sp)
    80005db8:	00813483          	ld	s1,8(sp)
    80005dbc:	02010113          	addi	sp,sp,32
    80005dc0:	00008067          	ret

0000000080005dc4 <_ZdaPv>:
void operator delete[](void* ptr){
    80005dc4:	ff010113          	addi	sp,sp,-16
    80005dc8:	00113423          	sd	ra,8(sp)
    80005dcc:	00813023          	sd	s0,0(sp)
    80005dd0:	01010413          	addi	s0,sp,16
    mem_free(ptr);
    80005dd4:	00000097          	auipc	ra,0x0
    80005dd8:	bb8080e7          	jalr	-1096(ra) # 8000598c <_Z8mem_freePv>
}
    80005ddc:	00813083          	ld	ra,8(sp)
    80005de0:	00013403          	ld	s0,0(sp)
    80005de4:	01010113          	addi	sp,sp,16
    80005de8:	00008067          	ret

0000000080005dec <_ZN6ThreadC1EPFvPvES0_>:
Thread::Thread(void (*body)(void*), void* arg): handle(nullptr), body(body), arg(arg) {}
    80005dec:	ff010113          	addi	sp,sp,-16
    80005df0:	00813423          	sd	s0,8(sp)
    80005df4:	01010413          	addi	s0,sp,16
    80005df8:	00004797          	auipc	a5,0x4
    80005dfc:	ad878793          	addi	a5,a5,-1320 # 800098d0 <_ZTV6Thread+0x10>
    80005e00:	00f53023          	sd	a5,0(a0)
    80005e04:	00053423          	sd	zero,8(a0)
    80005e08:	00b53823          	sd	a1,16(a0)
    80005e0c:	00c53c23          	sd	a2,24(a0)
    80005e10:	00813403          	ld	s0,8(sp)
    80005e14:	01010113          	addi	sp,sp,16
    80005e18:	00008067          	ret

0000000080005e1c <_ZN6ThreadC1Ev>:
Thread::Thread(): handle(nullptr), body(wrapper), arg(this) {}
    80005e1c:	ff010113          	addi	sp,sp,-16
    80005e20:	00813423          	sd	s0,8(sp)
    80005e24:	01010413          	addi	s0,sp,16
    80005e28:	00004797          	auipc	a5,0x4
    80005e2c:	aa878793          	addi	a5,a5,-1368 # 800098d0 <_ZTV6Thread+0x10>
    80005e30:	00f53023          	sd	a5,0(a0)
    80005e34:	00053423          	sd	zero,8(a0)
    80005e38:	00000797          	auipc	a5,0x0
    80005e3c:	e3078793          	addi	a5,a5,-464 # 80005c68 <_ZN6Thread7wrapperEPv>
    80005e40:	00f53823          	sd	a5,16(a0)
    80005e44:	00a53c23          	sd	a0,24(a0)
    80005e48:	00813403          	ld	s0,8(sp)
    80005e4c:	01010113          	addi	sp,sp,16
    80005e50:	00008067          	ret

0000000080005e54 <_ZN6Thread5startEv>:
int Thread::start(){
    80005e54:	ff010113          	addi	sp,sp,-16
    80005e58:	00113423          	sd	ra,8(sp)
    80005e5c:	00813023          	sd	s0,0(sp)
    80005e60:	01010413          	addi	s0,sp,16
    return thread_create(&handle, body, arg);
    80005e64:	01853603          	ld	a2,24(a0)
    80005e68:	01053583          	ld	a1,16(a0)
    80005e6c:	00850513          	addi	a0,a0,8
    80005e70:	00000097          	auipc	ra,0x0
    80005e74:	ba8080e7          	jalr	-1112(ra) # 80005a18 <_Z13thread_createPP7_threadPFvPvES2_>
}
    80005e78:	00813083          	ld	ra,8(sp)
    80005e7c:	00013403          	ld	s0,0(sp)
    80005e80:	01010113          	addi	sp,sp,16
    80005e84:	00008067          	ret

0000000080005e88 <_ZN6Thread8dispatchEv>:
void Thread::dispatch(){
    80005e88:	ff010113          	addi	sp,sp,-16
    80005e8c:	00113423          	sd	ra,8(sp)
    80005e90:	00813023          	sd	s0,0(sp)
    80005e94:	01010413          	addi	s0,sp,16
    thread_dispatch();
    80005e98:	00000097          	auipc	ra,0x0
    80005e9c:	c2c080e7          	jalr	-980(ra) # 80005ac4 <_Z15thread_dispatchv>
}
    80005ea0:	00813083          	ld	ra,8(sp)
    80005ea4:	00013403          	ld	s0,0(sp)
    80005ea8:	01010113          	addi	sp,sp,16
    80005eac:	00008067          	ret

0000000080005eb0 <_ZN6Thread5sleepEm>:
int Thread::sleep(time_t time){
    80005eb0:	ff010113          	addi	sp,sp,-16
    80005eb4:	00813423          	sd	s0,8(sp)
    80005eb8:	01010413          	addi	s0,sp,16
}
    80005ebc:	00000513          	li	a0,0
    80005ec0:	00813403          	ld	s0,8(sp)
    80005ec4:	01010113          	addi	sp,sp,16
    80005ec8:	00008067          	ret

0000000080005ecc <_ZN6Thread4joinEv>:
void Thread::join(){
    80005ecc:	ff010113          	addi	sp,sp,-16
    80005ed0:	00113423          	sd	ra,8(sp)
    80005ed4:	00813023          	sd	s0,0(sp)
    80005ed8:	01010413          	addi	s0,sp,16
    ::thread_join(handle);
    80005edc:	00853503          	ld	a0,8(a0)
    80005ee0:	00000097          	auipc	ra,0x0
    80005ee4:	d3c080e7          	jalr	-708(ra) # 80005c1c <_Z11thread_joinP7_thread>
}
    80005ee8:	00813083          	ld	ra,8(sp)
    80005eec:	00013403          	ld	s0,0(sp)
    80005ef0:	01010113          	addi	sp,sp,16
    80005ef4:	00008067          	ret

0000000080005ef8 <_ZN9SemaphoreC1Ei>:
Semaphore::Semaphore(int value){
    80005ef8:	ff010113          	addi	sp,sp,-16
    80005efc:	00113423          	sd	ra,8(sp)
    80005f00:	00813023          	sd	s0,0(sp)
    80005f04:	01010413          	addi	s0,sp,16
    80005f08:	00004797          	auipc	a5,0x4
    80005f0c:	9f078793          	addi	a5,a5,-1552 # 800098f8 <_ZTV9Semaphore+0x10>
    80005f10:	00f53023          	sd	a5,0(a0)
    sem_open(&handle, value);
    80005f14:	00850513          	addi	a0,a0,8
    80005f18:	00000097          	auipc	ra,0x0
    80005f1c:	bd0080e7          	jalr	-1072(ra) # 80005ae8 <_Z8sem_openPP4_semj>
}
    80005f20:	00813083          	ld	ra,8(sp)
    80005f24:	00013403          	ld	s0,0(sp)
    80005f28:	01010113          	addi	sp,sp,16
    80005f2c:	00008067          	ret

0000000080005f30 <_ZN9Semaphore4waitEv>:

int Semaphore::wait(){
    80005f30:	ff010113          	addi	sp,sp,-16
    80005f34:	00113423          	sd	ra,8(sp)
    80005f38:	00813023          	sd	s0,0(sp)
    80005f3c:	01010413          	addi	s0,sp,16
    return sem_wait(handle);
    80005f40:	00853503          	ld	a0,8(a0)
    80005f44:	00000097          	auipc	ra,0x0
    80005f48:	c08080e7          	jalr	-1016(ra) # 80005b4c <_Z8sem_waitP4_sem>
}
    80005f4c:	00813083          	ld	ra,8(sp)
    80005f50:	00013403          	ld	s0,0(sp)
    80005f54:	01010113          	addi	sp,sp,16
    80005f58:	00008067          	ret

0000000080005f5c <_ZN9Semaphore6signalEv>:

int Semaphore::signal(){
    80005f5c:	ff010113          	addi	sp,sp,-16
    80005f60:	00113423          	sd	ra,8(sp)
    80005f64:	00813023          	sd	s0,0(sp)
    80005f68:	01010413          	addi	s0,sp,16
    return sem_signal(handle);
    80005f6c:	00853503          	ld	a0,8(a0)
    80005f70:	00000097          	auipc	ra,0x0
    80005f74:	c0c080e7          	jalr	-1012(ra) # 80005b7c <_Z10sem_signalP4_sem>
}
    80005f78:	00813083          	ld	ra,8(sp)
    80005f7c:	00013403          	ld	s0,0(sp)
    80005f80:	01010113          	addi	sp,sp,16
    80005f84:	00008067          	ret

0000000080005f88 <_ZN7Console4getcEv>:

char Console::getc() {
    80005f88:	ff010113          	addi	sp,sp,-16
    80005f8c:	00113423          	sd	ra,8(sp)
    80005f90:	00813023          	sd	s0,0(sp)
    80005f94:	01010413          	addi	s0,sp,16
    return ::getc();  
    80005f98:	00000097          	auipc	ra,0x0
    80005f9c:	c30080e7          	jalr	-976(ra) # 80005bc8 <_Z4getcv>
}
    80005fa0:	00813083          	ld	ra,8(sp)
    80005fa4:	00013403          	ld	s0,0(sp)
    80005fa8:	01010113          	addi	sp,sp,16
    80005fac:	00008067          	ret

0000000080005fb0 <_ZN7Console4putcEc>:

void Console::putc(char c) {
    80005fb0:	ff010113          	addi	sp,sp,-16
    80005fb4:	00113423          	sd	ra,8(sp)
    80005fb8:	00813023          	sd	s0,0(sp)
    80005fbc:	01010413          	addi	s0,sp,16
    ::putc(c);        
    80005fc0:	00000097          	auipc	ra,0x0
    80005fc4:	c34080e7          	jalr	-972(ra) # 80005bf4 <_Z4putcc>
    80005fc8:	00813083          	ld	ra,8(sp)
    80005fcc:	00013403          	ld	s0,0(sp)
    80005fd0:	01010113          	addi	sp,sp,16
    80005fd4:	00008067          	ret

0000000080005fd8 <_ZN6Thread3runEv>:
        thread_t handle;
        void (*body)(void*);
        void* arg;
    protected:
        Thread();
        virtual void run(){};
    80005fd8:	ff010113          	addi	sp,sp,-16
    80005fdc:	00813423          	sd	s0,8(sp)
    80005fe0:	01010413          	addi	s0,sp,16
    80005fe4:	00813403          	ld	s0,8(sp)
    80005fe8:	01010113          	addi	sp,sp,16
    80005fec:	00008067          	ret

0000000080005ff0 <_ZN3TCB13threadWrapperEv>:

    TCB::contextSwitch(&old->context, &running->context);
}

void TCB::threadWrapper()
{
    80005ff0:	ff010113          	addi	sp,sp,-16
    80005ff4:	00113423          	sd	ra,8(sp)
    80005ff8:	00813023          	sd	s0,0(sp)
    80005ffc:	01010413          	addi	s0,sp,16
    Riscv::popSppSpie();
    80006000:	fffff097          	auipc	ra,0xfffff
    80006004:	1f8080e7          	jalr	504(ra) # 800051f8 <_ZN5Riscv10popSppSpieEv>
    running->body(running->arg);
    80006008:	00006797          	auipc	a5,0x6
    8000600c:	9b87b783          	ld	a5,-1608(a5) # 8000b9c0 <_ZN3TCB7runningE>
    80006010:	0007b703          	ld	a4,0(a5)
    80006014:	0087b503          	ld	a0,8(a5)
    80006018:	000700e7          	jalr	a4
    thread_exit();
    8000601c:	00000097          	auipc	ra,0x0
    80006020:	a7c080e7          	jalr	-1412(ra) # 80005a98 <_Z11thread_exitv>
}
    80006024:	00813083          	ld	ra,8(sp)
    80006028:	00013403          	ld	s0,0(sp)
    8000602c:	01010113          	addi	sp,sp,16
    80006030:	00008067          	ret

0000000080006034 <_ZN3TCBC1EPFvPvES0_Pm>:
            })
    80006034:	00b53023          	sd	a1,0(a0)
    80006038:	00c53423          	sd	a2,8(a0)
            stack(body != nullptr ? stack : nullptr),
    8000603c:	06058263          	beqz	a1,800060a0 <_ZN3TCBC1EPFvPvES0_Pm+0x6c>
    80006040:	00068793          	mv	a5,a3
            })
    80006044:	00f53823          	sd	a5,16(a0)
    80006048:	00000797          	auipc	a5,0x0
    8000604c:	fa878793          	addi	a5,a5,-88 # 80005ff0 <_ZN3TCB13threadWrapperEv>
    80006050:	00f53c23          	sd	a5,24(a0)
                stack != nullptr ? (uint64)((char*)stack + DEFAULT_STACK_SIZE) : 0
    80006054:	04068a63          	beqz	a3,800060a8 <_ZN3TCBC1EPFvPvES0_Pm+0x74>
    80006058:	000017b7          	lui	a5,0x1
    8000605c:	00f686b3          	add	a3,a3,a5
            })
    80006060:	02d53023          	sd	a3,32(a0)
    80006064:	00200793          	li	a5,2
    80006068:	02f53423          	sd	a5,40(a0)
    8000606c:	02050823          	sb	zero,48(a0)
    80006070:	020508a3          	sb	zero,49(a0)
        if (body != nullptr) { Scheduler::put(this); }
    80006074:	02058e63          	beqz	a1,800060b0 <_ZN3TCBC1EPFvPvES0_Pm+0x7c>
TCB::TCB(Body body, void* arg, uint64 *stack) :
    80006078:	ff010113          	addi	sp,sp,-16
    8000607c:	00113423          	sd	ra,8(sp)
    80006080:	00813023          	sd	s0,0(sp)
    80006084:	01010413          	addi	s0,sp,16
        if (body != nullptr) { Scheduler::put(this); }
    80006088:	fffff097          	auipc	ra,0xfffff
    8000608c:	564080e7          	jalr	1380(ra) # 800055ec <_ZN9Scheduler3putEP3TCB>
    }
    80006090:	00813083          	ld	ra,8(sp)
    80006094:	00013403          	ld	s0,0(sp)
    80006098:	01010113          	addi	sp,sp,16
    8000609c:	00008067          	ret
            stack(body != nullptr ? stack : nullptr),
    800060a0:	00000793          	li	a5,0
    800060a4:	fa1ff06f          	j	80006044 <_ZN3TCBC1EPFvPvES0_Pm+0x10>
                stack != nullptr ? (uint64)((char*)stack + DEFAULT_STACK_SIZE) : 0
    800060a8:	00000693          	li	a3,0
    800060ac:	fb5ff06f          	j	80006060 <_ZN3TCBC1EPFvPvES0_Pm+0x2c>
    800060b0:	00008067          	ret

00000000800060b4 <_ZN3TCB12createThreadEPFvPvES0_Pm>:
{
    800060b4:	fd010113          	addi	sp,sp,-48
    800060b8:	02113423          	sd	ra,40(sp)
    800060bc:	02813023          	sd	s0,32(sp)
    800060c0:	00913c23          	sd	s1,24(sp)
    800060c4:	01213823          	sd	s2,16(sp)
    800060c8:	01313423          	sd	s3,8(sp)
    800060cc:	01413023          	sd	s4,0(sp)
    800060d0:	03010413          	addi	s0,sp,48
    800060d4:	00050913          	mv	s2,a0
    800060d8:	00058993          	mv	s3,a1
    800060dc:	00060a13          	mv	s4,a2
    return new TCB(body, arg, stack);
    800060e0:	03800513          	li	a0,56
    800060e4:	00000097          	auipc	ra,0x0
    800060e8:	be8080e7          	jalr	-1048(ra) # 80005ccc <_Znwm>
    800060ec:	00050493          	mv	s1,a0
    800060f0:	000a0693          	mv	a3,s4
    800060f4:	00098613          	mv	a2,s3
    800060f8:	00090593          	mv	a1,s2
    800060fc:	00000097          	auipc	ra,0x0
    80006100:	f38080e7          	jalr	-200(ra) # 80006034 <_ZN3TCBC1EPFvPvES0_Pm>
    80006104:	0200006f          	j	80006124 <_ZN3TCB12createThreadEPFvPvES0_Pm+0x70>
    80006108:	00050913          	mv	s2,a0
    8000610c:	00048513          	mv	a0,s1
    80006110:	00000097          	auipc	ra,0x0
    80006114:	c0c080e7          	jalr	-1012(ra) # 80005d1c <_ZdlPv>
    80006118:	00090513          	mv	a0,s2
    8000611c:	00007097          	auipc	ra,0x7
    80006120:	9cc080e7          	jalr	-1588(ra) # 8000cae8 <_Unwind_Resume>
}
    80006124:	00048513          	mv	a0,s1
    80006128:	02813083          	ld	ra,40(sp)
    8000612c:	02013403          	ld	s0,32(sp)
    80006130:	01813483          	ld	s1,24(sp)
    80006134:	01013903          	ld	s2,16(sp)
    80006138:	00813983          	ld	s3,8(sp)
    8000613c:	00013a03          	ld	s4,0(sp)
    80006140:	03010113          	addi	sp,sp,48
    80006144:	00008067          	ret

0000000080006148 <_ZN3TCB8dispatchEv>:
{
    80006148:	fe010113          	addi	sp,sp,-32
    8000614c:	00113c23          	sd	ra,24(sp)
    80006150:	00813823          	sd	s0,16(sp)
    80006154:	00913423          	sd	s1,8(sp)
    80006158:	02010413          	addi	s0,sp,32
    TCB *old = running;
    8000615c:	00006497          	auipc	s1,0x6
    80006160:	8644b483          	ld	s1,-1948(s1) # 8000b9c0 <_ZN3TCB7runningE>
class TCB
{
public:
    ~TCB() { delete stack; }

    bool isFinished() const { return finished; }
    80006164:	0304c783          	lbu	a5,48(s1)
    if (!old->isFinished() && !old->isBlocked()) { Scheduler::put(old); }
    80006168:	00079663          	bnez	a5,80006174 <_ZN3TCB8dispatchEv+0x2c>

    void setFinished(bool value) { finished = value; }

    
    bool isBlocked() const { return blocked; }
    8000616c:	0314c783          	lbu	a5,49(s1)
    80006170:	02078c63          	beqz	a5,800061a8 <_ZN3TCB8dispatchEv+0x60>
    running = Scheduler::get();
    80006174:	fffff097          	auipc	ra,0xfffff
    80006178:	410080e7          	jalr	1040(ra) # 80005584 <_ZN9Scheduler3getEv>
    8000617c:	00006797          	auipc	a5,0x6
    80006180:	84a7b223          	sd	a0,-1980(a5) # 8000b9c0 <_ZN3TCB7runningE>
    TCB::contextSwitch(&old->context, &running->context);
    80006184:	01850593          	addi	a1,a0,24
    80006188:	01848513          	addi	a0,s1,24
    8000618c:	ffffb097          	auipc	ra,0xffffb
    80006190:	e74080e7          	jalr	-396(ra) # 80001000 <_ZN3TCB13contextSwitchEPNS_7ContextES1_>
}
    80006194:	01813083          	ld	ra,24(sp)
    80006198:	01013403          	ld	s0,16(sp)
    8000619c:	00813483          	ld	s1,8(sp)
    800061a0:	02010113          	addi	sp,sp,32
    800061a4:	00008067          	ret
    if (!old->isFinished() && !old->isBlocked()) { Scheduler::put(old); }
    800061a8:	00048513          	mv	a0,s1
    800061ac:	fffff097          	auipc	ra,0xfffff
    800061b0:	440080e7          	jalr	1088(ra) # 800055ec <_ZN9Scheduler3putEP3TCB>
    800061b4:	fc1ff06f          	j	80006174 <_ZN3TCB8dispatchEv+0x2c>

00000000800061b8 <_ZN3TCB4exitEv>:

void TCB::exit()
{
    800061b8:	ff010113          	addi	sp,sp,-16
    800061bc:	00113423          	sd	ra,8(sp)
    800061c0:	00813023          	sd	s0,0(sp)
    800061c4:	01010413          	addi	s0,sp,16
    if(running->body)
    800061c8:	00005797          	auipc	a5,0x5
    800061cc:	7f87b783          	ld	a5,2040(a5) # 8000b9c0 <_ZN3TCB7runningE>
    800061d0:	0007b703          	ld	a4,0(a5)
    800061d4:	00070663          	beqz	a4,800061e0 <_ZN3TCB4exitEv+0x28>
    void setFinished(bool value) { finished = value; }
    800061d8:	00100713          	li	a4,1
    800061dc:	02e78823          	sb	a4,48(a5)
        running->setFinished(true);
    dispatch();
    800061e0:	00000097          	auipc	ra,0x0
    800061e4:	f68080e7          	jalr	-152(ra) # 80006148 <_ZN3TCB8dispatchEv>
}
    800061e8:	00813083          	ld	ra,8(sp)
    800061ec:	00013403          	ld	s0,0(sp)
    800061f0:	01010113          	addi	sp,sp,16
    800061f4:	00008067          	ret

00000000800061f8 <_ZN3TCB4joinEPS_>:

void TCB::join(TCB* handle){
    800061f8:	fe010113          	addi	sp,sp,-32
    800061fc:	00113c23          	sd	ra,24(sp)
    80006200:	00813823          	sd	s0,16(sp)
    80006204:	00913423          	sd	s1,8(sp)
    80006208:	02010413          	addi	s0,sp,32
    8000620c:	00050493          	mv	s1,a0
    80006210:	00c0006f          	j	8000621c <_ZN3TCB4joinEPS_+0x24>
    while(!handle->isFinished()){
        dispatch();
    80006214:	00000097          	auipc	ra,0x0
    80006218:	f34080e7          	jalr	-204(ra) # 80006148 <_ZN3TCB8dispatchEv>
    bool isFinished() const { return finished; }
    8000621c:	0304c783          	lbu	a5,48(s1)
    while(!handle->isFinished()){
    80006220:	fe078ae3          	beqz	a5,80006214 <_ZN3TCB4joinEPS_+0x1c>
    }
    80006224:	01813083          	ld	ra,24(sp)
    80006228:	01013403          	ld	s0,16(sp)
    8000622c:	00813483          	ld	s1,8(sp)
    80006230:	02010113          	addi	sp,sp,32
    80006234:	00008067          	ret

0000000080006238 <start>:
    80006238:	ff010113          	addi	sp,sp,-16
    8000623c:	00813423          	sd	s0,8(sp)
    80006240:	01010413          	addi	s0,sp,16
    80006244:	300027f3          	csrr	a5,mstatus
    80006248:	ffffe737          	lui	a4,0xffffe
    8000624c:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff1b7f>
    80006250:	00e7f7b3          	and	a5,a5,a4
    80006254:	00001737          	lui	a4,0x1
    80006258:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    8000625c:	00e7e7b3          	or	a5,a5,a4
    80006260:	30079073          	csrw	mstatus,a5
    80006264:	00000797          	auipc	a5,0x0
    80006268:	16078793          	addi	a5,a5,352 # 800063c4 <system_main>
    8000626c:	34179073          	csrw	mepc,a5
    80006270:	00000793          	li	a5,0
    80006274:	18079073          	csrw	satp,a5
    80006278:	000107b7          	lui	a5,0x10
    8000627c:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80006280:	30279073          	csrw	medeleg,a5
    80006284:	30379073          	csrw	mideleg,a5
    80006288:	104027f3          	csrr	a5,sie
    8000628c:	2227e793          	ori	a5,a5,546
    80006290:	10479073          	csrw	sie,a5
    80006294:	fff00793          	li	a5,-1
    80006298:	00a7d793          	srli	a5,a5,0xa
    8000629c:	3b079073          	csrw	pmpaddr0,a5
    800062a0:	00f00793          	li	a5,15
    800062a4:	3a079073          	csrw	pmpcfg0,a5
    800062a8:	f14027f3          	csrr	a5,mhartid
    800062ac:	0200c737          	lui	a4,0x200c
    800062b0:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    800062b4:	0007869b          	sext.w	a3,a5
    800062b8:	00269713          	slli	a4,a3,0x2
    800062bc:	000f4637          	lui	a2,0xf4
    800062c0:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    800062c4:	00d70733          	add	a4,a4,a3
    800062c8:	0037979b          	slliw	a5,a5,0x3
    800062cc:	020046b7          	lui	a3,0x2004
    800062d0:	00d787b3          	add	a5,a5,a3
    800062d4:	00c585b3          	add	a1,a1,a2
    800062d8:	00371693          	slli	a3,a4,0x3
    800062dc:	00005717          	auipc	a4,0x5
    800062e0:	74470713          	addi	a4,a4,1860 # 8000ba20 <timer_scratch>
    800062e4:	00b7b023          	sd	a1,0(a5)
    800062e8:	00d70733          	add	a4,a4,a3
    800062ec:	00f73c23          	sd	a5,24(a4)
    800062f0:	02c73023          	sd	a2,32(a4)
    800062f4:	34071073          	csrw	mscratch,a4
    800062f8:	00000797          	auipc	a5,0x0
    800062fc:	6e878793          	addi	a5,a5,1768 # 800069e0 <timervec>
    80006300:	30579073          	csrw	mtvec,a5
    80006304:	300027f3          	csrr	a5,mstatus
    80006308:	0087e793          	ori	a5,a5,8
    8000630c:	30079073          	csrw	mstatus,a5
    80006310:	304027f3          	csrr	a5,mie
    80006314:	0807e793          	ori	a5,a5,128
    80006318:	30479073          	csrw	mie,a5
    8000631c:	f14027f3          	csrr	a5,mhartid
    80006320:	0007879b          	sext.w	a5,a5
    80006324:	00078213          	mv	tp,a5
    80006328:	30200073          	mret
    8000632c:	00813403          	ld	s0,8(sp)
    80006330:	01010113          	addi	sp,sp,16
    80006334:	00008067          	ret

0000000080006338 <timerinit>:
    80006338:	ff010113          	addi	sp,sp,-16
    8000633c:	00813423          	sd	s0,8(sp)
    80006340:	01010413          	addi	s0,sp,16
    80006344:	f14027f3          	csrr	a5,mhartid
    80006348:	0200c737          	lui	a4,0x200c
    8000634c:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80006350:	0007869b          	sext.w	a3,a5
    80006354:	00269713          	slli	a4,a3,0x2
    80006358:	000f4637          	lui	a2,0xf4
    8000635c:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80006360:	00d70733          	add	a4,a4,a3
    80006364:	0037979b          	slliw	a5,a5,0x3
    80006368:	020046b7          	lui	a3,0x2004
    8000636c:	00d787b3          	add	a5,a5,a3
    80006370:	00c585b3          	add	a1,a1,a2
    80006374:	00371693          	slli	a3,a4,0x3
    80006378:	00005717          	auipc	a4,0x5
    8000637c:	6a870713          	addi	a4,a4,1704 # 8000ba20 <timer_scratch>
    80006380:	00b7b023          	sd	a1,0(a5)
    80006384:	00d70733          	add	a4,a4,a3
    80006388:	00f73c23          	sd	a5,24(a4)
    8000638c:	02c73023          	sd	a2,32(a4)
    80006390:	34071073          	csrw	mscratch,a4
    80006394:	00000797          	auipc	a5,0x0
    80006398:	64c78793          	addi	a5,a5,1612 # 800069e0 <timervec>
    8000639c:	30579073          	csrw	mtvec,a5
    800063a0:	300027f3          	csrr	a5,mstatus
    800063a4:	0087e793          	ori	a5,a5,8
    800063a8:	30079073          	csrw	mstatus,a5
    800063ac:	304027f3          	csrr	a5,mie
    800063b0:	0807e793          	ori	a5,a5,128
    800063b4:	30479073          	csrw	mie,a5
    800063b8:	00813403          	ld	s0,8(sp)
    800063bc:	01010113          	addi	sp,sp,16
    800063c0:	00008067          	ret

00000000800063c4 <system_main>:
    800063c4:	fe010113          	addi	sp,sp,-32
    800063c8:	00813823          	sd	s0,16(sp)
    800063cc:	00913423          	sd	s1,8(sp)
    800063d0:	00113c23          	sd	ra,24(sp)
    800063d4:	02010413          	addi	s0,sp,32
    800063d8:	00000097          	auipc	ra,0x0
    800063dc:	0c4080e7          	jalr	196(ra) # 8000649c <cpuid>
    800063e0:	00005497          	auipc	s1,0x5
    800063e4:	5e848493          	addi	s1,s1,1512 # 8000b9c8 <started>
    800063e8:	02050263          	beqz	a0,8000640c <system_main+0x48>
    800063ec:	0004a783          	lw	a5,0(s1)
    800063f0:	0007879b          	sext.w	a5,a5
    800063f4:	fe078ce3          	beqz	a5,800063ec <system_main+0x28>
    800063f8:	0ff0000f          	fence
    800063fc:	00003517          	auipc	a0,0x3
    80006400:	53c50513          	addi	a0,a0,1340 # 80009938 <_ZTV9Semaphore+0x50>
    80006404:	00001097          	auipc	ra,0x1
    80006408:	a78080e7          	jalr	-1416(ra) # 80006e7c <panic>
    8000640c:	00001097          	auipc	ra,0x1
    80006410:	9cc080e7          	jalr	-1588(ra) # 80006dd8 <consoleinit>
    80006414:	00001097          	auipc	ra,0x1
    80006418:	158080e7          	jalr	344(ra) # 8000756c <printfinit>
    8000641c:	00003517          	auipc	a0,0x3
    80006420:	21450513          	addi	a0,a0,532 # 80009630 <_ZTV7WorkerD+0x168>
    80006424:	00001097          	auipc	ra,0x1
    80006428:	ab4080e7          	jalr	-1356(ra) # 80006ed8 <__printf>
    8000642c:	00003517          	auipc	a0,0x3
    80006430:	4dc50513          	addi	a0,a0,1244 # 80009908 <_ZTV9Semaphore+0x20>
    80006434:	00001097          	auipc	ra,0x1
    80006438:	aa4080e7          	jalr	-1372(ra) # 80006ed8 <__printf>
    8000643c:	00003517          	auipc	a0,0x3
    80006440:	1f450513          	addi	a0,a0,500 # 80009630 <_ZTV7WorkerD+0x168>
    80006444:	00001097          	auipc	ra,0x1
    80006448:	a94080e7          	jalr	-1388(ra) # 80006ed8 <__printf>
    8000644c:	00001097          	auipc	ra,0x1
    80006450:	4ac080e7          	jalr	1196(ra) # 800078f8 <kinit>
    80006454:	00000097          	auipc	ra,0x0
    80006458:	148080e7          	jalr	328(ra) # 8000659c <trapinit>
    8000645c:	00000097          	auipc	ra,0x0
    80006460:	16c080e7          	jalr	364(ra) # 800065c8 <trapinithart>
    80006464:	00000097          	auipc	ra,0x0
    80006468:	5bc080e7          	jalr	1468(ra) # 80006a20 <plicinit>
    8000646c:	00000097          	auipc	ra,0x0
    80006470:	5dc080e7          	jalr	1500(ra) # 80006a48 <plicinithart>
    80006474:	00000097          	auipc	ra,0x0
    80006478:	078080e7          	jalr	120(ra) # 800064ec <userinit>
    8000647c:	0ff0000f          	fence
    80006480:	00100793          	li	a5,1
    80006484:	00003517          	auipc	a0,0x3
    80006488:	49c50513          	addi	a0,a0,1180 # 80009920 <_ZTV9Semaphore+0x38>
    8000648c:	00f4a023          	sw	a5,0(s1)
    80006490:	00001097          	auipc	ra,0x1
    80006494:	a48080e7          	jalr	-1464(ra) # 80006ed8 <__printf>
    80006498:	0000006f          	j	80006498 <system_main+0xd4>

000000008000649c <cpuid>:
    8000649c:	ff010113          	addi	sp,sp,-16
    800064a0:	00813423          	sd	s0,8(sp)
    800064a4:	01010413          	addi	s0,sp,16
    800064a8:	00020513          	mv	a0,tp
    800064ac:	00813403          	ld	s0,8(sp)
    800064b0:	0005051b          	sext.w	a0,a0
    800064b4:	01010113          	addi	sp,sp,16
    800064b8:	00008067          	ret

00000000800064bc <mycpu>:
    800064bc:	ff010113          	addi	sp,sp,-16
    800064c0:	00813423          	sd	s0,8(sp)
    800064c4:	01010413          	addi	s0,sp,16
    800064c8:	00020793          	mv	a5,tp
    800064cc:	00813403          	ld	s0,8(sp)
    800064d0:	0007879b          	sext.w	a5,a5
    800064d4:	00779793          	slli	a5,a5,0x7
    800064d8:	00006517          	auipc	a0,0x6
    800064dc:	57850513          	addi	a0,a0,1400 # 8000ca50 <cpus>
    800064e0:	00f50533          	add	a0,a0,a5
    800064e4:	01010113          	addi	sp,sp,16
    800064e8:	00008067          	ret

00000000800064ec <userinit>:
    800064ec:	ff010113          	addi	sp,sp,-16
    800064f0:	00813423          	sd	s0,8(sp)
    800064f4:	01010413          	addi	s0,sp,16
    800064f8:	00813403          	ld	s0,8(sp)
    800064fc:	01010113          	addi	sp,sp,16
    80006500:	ffffe317          	auipc	t1,0xffffe
    80006504:	7f030067          	jr	2032(t1) # 80004cf0 <main>

0000000080006508 <either_copyout>:
    80006508:	ff010113          	addi	sp,sp,-16
    8000650c:	00813023          	sd	s0,0(sp)
    80006510:	00113423          	sd	ra,8(sp)
    80006514:	01010413          	addi	s0,sp,16
    80006518:	02051663          	bnez	a0,80006544 <either_copyout+0x3c>
    8000651c:	00058513          	mv	a0,a1
    80006520:	00060593          	mv	a1,a2
    80006524:	0006861b          	sext.w	a2,a3
    80006528:	00002097          	auipc	ra,0x2
    8000652c:	c5c080e7          	jalr	-932(ra) # 80008184 <__memmove>
    80006530:	00813083          	ld	ra,8(sp)
    80006534:	00013403          	ld	s0,0(sp)
    80006538:	00000513          	li	a0,0
    8000653c:	01010113          	addi	sp,sp,16
    80006540:	00008067          	ret
    80006544:	00003517          	auipc	a0,0x3
    80006548:	41c50513          	addi	a0,a0,1052 # 80009960 <_ZTV9Semaphore+0x78>
    8000654c:	00001097          	auipc	ra,0x1
    80006550:	930080e7          	jalr	-1744(ra) # 80006e7c <panic>

0000000080006554 <either_copyin>:
    80006554:	ff010113          	addi	sp,sp,-16
    80006558:	00813023          	sd	s0,0(sp)
    8000655c:	00113423          	sd	ra,8(sp)
    80006560:	01010413          	addi	s0,sp,16
    80006564:	02059463          	bnez	a1,8000658c <either_copyin+0x38>
    80006568:	00060593          	mv	a1,a2
    8000656c:	0006861b          	sext.w	a2,a3
    80006570:	00002097          	auipc	ra,0x2
    80006574:	c14080e7          	jalr	-1004(ra) # 80008184 <__memmove>
    80006578:	00813083          	ld	ra,8(sp)
    8000657c:	00013403          	ld	s0,0(sp)
    80006580:	00000513          	li	a0,0
    80006584:	01010113          	addi	sp,sp,16
    80006588:	00008067          	ret
    8000658c:	00003517          	auipc	a0,0x3
    80006590:	3fc50513          	addi	a0,a0,1020 # 80009988 <_ZTV9Semaphore+0xa0>
    80006594:	00001097          	auipc	ra,0x1
    80006598:	8e8080e7          	jalr	-1816(ra) # 80006e7c <panic>

000000008000659c <trapinit>:
    8000659c:	ff010113          	addi	sp,sp,-16
    800065a0:	00813423          	sd	s0,8(sp)
    800065a4:	01010413          	addi	s0,sp,16
    800065a8:	00813403          	ld	s0,8(sp)
    800065ac:	00003597          	auipc	a1,0x3
    800065b0:	40458593          	addi	a1,a1,1028 # 800099b0 <_ZTV9Semaphore+0xc8>
    800065b4:	00006517          	auipc	a0,0x6
    800065b8:	51c50513          	addi	a0,a0,1308 # 8000cad0 <tickslock>
    800065bc:	01010113          	addi	sp,sp,16
    800065c0:	00001317          	auipc	t1,0x1
    800065c4:	5c830067          	jr	1480(t1) # 80007b88 <initlock>

00000000800065c8 <trapinithart>:
    800065c8:	ff010113          	addi	sp,sp,-16
    800065cc:	00813423          	sd	s0,8(sp)
    800065d0:	01010413          	addi	s0,sp,16
    800065d4:	00000797          	auipc	a5,0x0
    800065d8:	2fc78793          	addi	a5,a5,764 # 800068d0 <kernelvec>
    800065dc:	10579073          	csrw	stvec,a5
    800065e0:	00813403          	ld	s0,8(sp)
    800065e4:	01010113          	addi	sp,sp,16
    800065e8:	00008067          	ret

00000000800065ec <usertrap>:
    800065ec:	ff010113          	addi	sp,sp,-16
    800065f0:	00813423          	sd	s0,8(sp)
    800065f4:	01010413          	addi	s0,sp,16
    800065f8:	00813403          	ld	s0,8(sp)
    800065fc:	01010113          	addi	sp,sp,16
    80006600:	00008067          	ret

0000000080006604 <usertrapret>:
    80006604:	ff010113          	addi	sp,sp,-16
    80006608:	00813423          	sd	s0,8(sp)
    8000660c:	01010413          	addi	s0,sp,16
    80006610:	00813403          	ld	s0,8(sp)
    80006614:	01010113          	addi	sp,sp,16
    80006618:	00008067          	ret

000000008000661c <kerneltrap>:
    8000661c:	fe010113          	addi	sp,sp,-32
    80006620:	00813823          	sd	s0,16(sp)
    80006624:	00113c23          	sd	ra,24(sp)
    80006628:	00913423          	sd	s1,8(sp)
    8000662c:	02010413          	addi	s0,sp,32
    80006630:	142025f3          	csrr	a1,scause
    80006634:	100027f3          	csrr	a5,sstatus
    80006638:	0027f793          	andi	a5,a5,2
    8000663c:	10079c63          	bnez	a5,80006754 <kerneltrap+0x138>
    80006640:	142027f3          	csrr	a5,scause
    80006644:	0207ce63          	bltz	a5,80006680 <kerneltrap+0x64>
    80006648:	00003517          	auipc	a0,0x3
    8000664c:	3b050513          	addi	a0,a0,944 # 800099f8 <_ZTV9Semaphore+0x110>
    80006650:	00001097          	auipc	ra,0x1
    80006654:	888080e7          	jalr	-1912(ra) # 80006ed8 <__printf>
    80006658:	141025f3          	csrr	a1,sepc
    8000665c:	14302673          	csrr	a2,stval
    80006660:	00003517          	auipc	a0,0x3
    80006664:	3a850513          	addi	a0,a0,936 # 80009a08 <_ZTV9Semaphore+0x120>
    80006668:	00001097          	auipc	ra,0x1
    8000666c:	870080e7          	jalr	-1936(ra) # 80006ed8 <__printf>
    80006670:	00003517          	auipc	a0,0x3
    80006674:	3b050513          	addi	a0,a0,944 # 80009a20 <_ZTV9Semaphore+0x138>
    80006678:	00001097          	auipc	ra,0x1
    8000667c:	804080e7          	jalr	-2044(ra) # 80006e7c <panic>
    80006680:	0ff7f713          	andi	a4,a5,255
    80006684:	00900693          	li	a3,9
    80006688:	04d70063          	beq	a4,a3,800066c8 <kerneltrap+0xac>
    8000668c:	fff00713          	li	a4,-1
    80006690:	03f71713          	slli	a4,a4,0x3f
    80006694:	00170713          	addi	a4,a4,1
    80006698:	fae798e3          	bne	a5,a4,80006648 <kerneltrap+0x2c>
    8000669c:	00000097          	auipc	ra,0x0
    800066a0:	e00080e7          	jalr	-512(ra) # 8000649c <cpuid>
    800066a4:	06050663          	beqz	a0,80006710 <kerneltrap+0xf4>
    800066a8:	144027f3          	csrr	a5,sip
    800066ac:	ffd7f793          	andi	a5,a5,-3
    800066b0:	14479073          	csrw	sip,a5
    800066b4:	01813083          	ld	ra,24(sp)
    800066b8:	01013403          	ld	s0,16(sp)
    800066bc:	00813483          	ld	s1,8(sp)
    800066c0:	02010113          	addi	sp,sp,32
    800066c4:	00008067          	ret
    800066c8:	00000097          	auipc	ra,0x0
    800066cc:	3cc080e7          	jalr	972(ra) # 80006a94 <plic_claim>
    800066d0:	00a00793          	li	a5,10
    800066d4:	00050493          	mv	s1,a0
    800066d8:	06f50863          	beq	a0,a5,80006748 <kerneltrap+0x12c>
    800066dc:	fc050ce3          	beqz	a0,800066b4 <kerneltrap+0x98>
    800066e0:	00050593          	mv	a1,a0
    800066e4:	00003517          	auipc	a0,0x3
    800066e8:	2f450513          	addi	a0,a0,756 # 800099d8 <_ZTV9Semaphore+0xf0>
    800066ec:	00000097          	auipc	ra,0x0
    800066f0:	7ec080e7          	jalr	2028(ra) # 80006ed8 <__printf>
    800066f4:	01013403          	ld	s0,16(sp)
    800066f8:	01813083          	ld	ra,24(sp)
    800066fc:	00048513          	mv	a0,s1
    80006700:	00813483          	ld	s1,8(sp)
    80006704:	02010113          	addi	sp,sp,32
    80006708:	00000317          	auipc	t1,0x0
    8000670c:	3c430067          	jr	964(t1) # 80006acc <plic_complete>
    80006710:	00006517          	auipc	a0,0x6
    80006714:	3c050513          	addi	a0,a0,960 # 8000cad0 <tickslock>
    80006718:	00001097          	auipc	ra,0x1
    8000671c:	494080e7          	jalr	1172(ra) # 80007bac <acquire>
    80006720:	00005717          	auipc	a4,0x5
    80006724:	2ac70713          	addi	a4,a4,684 # 8000b9cc <ticks>
    80006728:	00072783          	lw	a5,0(a4)
    8000672c:	00006517          	auipc	a0,0x6
    80006730:	3a450513          	addi	a0,a0,932 # 8000cad0 <tickslock>
    80006734:	0017879b          	addiw	a5,a5,1
    80006738:	00f72023          	sw	a5,0(a4)
    8000673c:	00001097          	auipc	ra,0x1
    80006740:	53c080e7          	jalr	1340(ra) # 80007c78 <release>
    80006744:	f65ff06f          	j	800066a8 <kerneltrap+0x8c>
    80006748:	00001097          	auipc	ra,0x1
    8000674c:	098080e7          	jalr	152(ra) # 800077e0 <uartintr>
    80006750:	fa5ff06f          	j	800066f4 <kerneltrap+0xd8>
    80006754:	00003517          	auipc	a0,0x3
    80006758:	26450513          	addi	a0,a0,612 # 800099b8 <_ZTV9Semaphore+0xd0>
    8000675c:	00000097          	auipc	ra,0x0
    80006760:	720080e7          	jalr	1824(ra) # 80006e7c <panic>

0000000080006764 <clockintr>:
    80006764:	fe010113          	addi	sp,sp,-32
    80006768:	00813823          	sd	s0,16(sp)
    8000676c:	00913423          	sd	s1,8(sp)
    80006770:	00113c23          	sd	ra,24(sp)
    80006774:	02010413          	addi	s0,sp,32
    80006778:	00006497          	auipc	s1,0x6
    8000677c:	35848493          	addi	s1,s1,856 # 8000cad0 <tickslock>
    80006780:	00048513          	mv	a0,s1
    80006784:	00001097          	auipc	ra,0x1
    80006788:	428080e7          	jalr	1064(ra) # 80007bac <acquire>
    8000678c:	00005717          	auipc	a4,0x5
    80006790:	24070713          	addi	a4,a4,576 # 8000b9cc <ticks>
    80006794:	00072783          	lw	a5,0(a4)
    80006798:	01013403          	ld	s0,16(sp)
    8000679c:	01813083          	ld	ra,24(sp)
    800067a0:	00048513          	mv	a0,s1
    800067a4:	0017879b          	addiw	a5,a5,1
    800067a8:	00813483          	ld	s1,8(sp)
    800067ac:	00f72023          	sw	a5,0(a4)
    800067b0:	02010113          	addi	sp,sp,32
    800067b4:	00001317          	auipc	t1,0x1
    800067b8:	4c430067          	jr	1220(t1) # 80007c78 <release>

00000000800067bc <devintr>:
    800067bc:	142027f3          	csrr	a5,scause
    800067c0:	00000513          	li	a0,0
    800067c4:	0007c463          	bltz	a5,800067cc <devintr+0x10>
    800067c8:	00008067          	ret
    800067cc:	fe010113          	addi	sp,sp,-32
    800067d0:	00813823          	sd	s0,16(sp)
    800067d4:	00113c23          	sd	ra,24(sp)
    800067d8:	00913423          	sd	s1,8(sp)
    800067dc:	02010413          	addi	s0,sp,32
    800067e0:	0ff7f713          	andi	a4,a5,255
    800067e4:	00900693          	li	a3,9
    800067e8:	04d70c63          	beq	a4,a3,80006840 <devintr+0x84>
    800067ec:	fff00713          	li	a4,-1
    800067f0:	03f71713          	slli	a4,a4,0x3f
    800067f4:	00170713          	addi	a4,a4,1
    800067f8:	00e78c63          	beq	a5,a4,80006810 <devintr+0x54>
    800067fc:	01813083          	ld	ra,24(sp)
    80006800:	01013403          	ld	s0,16(sp)
    80006804:	00813483          	ld	s1,8(sp)
    80006808:	02010113          	addi	sp,sp,32
    8000680c:	00008067          	ret
    80006810:	00000097          	auipc	ra,0x0
    80006814:	c8c080e7          	jalr	-884(ra) # 8000649c <cpuid>
    80006818:	06050663          	beqz	a0,80006884 <devintr+0xc8>
    8000681c:	144027f3          	csrr	a5,sip
    80006820:	ffd7f793          	andi	a5,a5,-3
    80006824:	14479073          	csrw	sip,a5
    80006828:	01813083          	ld	ra,24(sp)
    8000682c:	01013403          	ld	s0,16(sp)
    80006830:	00813483          	ld	s1,8(sp)
    80006834:	00200513          	li	a0,2
    80006838:	02010113          	addi	sp,sp,32
    8000683c:	00008067          	ret
    80006840:	00000097          	auipc	ra,0x0
    80006844:	254080e7          	jalr	596(ra) # 80006a94 <plic_claim>
    80006848:	00a00793          	li	a5,10
    8000684c:	00050493          	mv	s1,a0
    80006850:	06f50663          	beq	a0,a5,800068bc <devintr+0x100>
    80006854:	00100513          	li	a0,1
    80006858:	fa0482e3          	beqz	s1,800067fc <devintr+0x40>
    8000685c:	00048593          	mv	a1,s1
    80006860:	00003517          	auipc	a0,0x3
    80006864:	17850513          	addi	a0,a0,376 # 800099d8 <_ZTV9Semaphore+0xf0>
    80006868:	00000097          	auipc	ra,0x0
    8000686c:	670080e7          	jalr	1648(ra) # 80006ed8 <__printf>
    80006870:	00048513          	mv	a0,s1
    80006874:	00000097          	auipc	ra,0x0
    80006878:	258080e7          	jalr	600(ra) # 80006acc <plic_complete>
    8000687c:	00100513          	li	a0,1
    80006880:	f7dff06f          	j	800067fc <devintr+0x40>
    80006884:	00006517          	auipc	a0,0x6
    80006888:	24c50513          	addi	a0,a0,588 # 8000cad0 <tickslock>
    8000688c:	00001097          	auipc	ra,0x1
    80006890:	320080e7          	jalr	800(ra) # 80007bac <acquire>
    80006894:	00005717          	auipc	a4,0x5
    80006898:	13870713          	addi	a4,a4,312 # 8000b9cc <ticks>
    8000689c:	00072783          	lw	a5,0(a4)
    800068a0:	00006517          	auipc	a0,0x6
    800068a4:	23050513          	addi	a0,a0,560 # 8000cad0 <tickslock>
    800068a8:	0017879b          	addiw	a5,a5,1
    800068ac:	00f72023          	sw	a5,0(a4)
    800068b0:	00001097          	auipc	ra,0x1
    800068b4:	3c8080e7          	jalr	968(ra) # 80007c78 <release>
    800068b8:	f65ff06f          	j	8000681c <devintr+0x60>
    800068bc:	00001097          	auipc	ra,0x1
    800068c0:	f24080e7          	jalr	-220(ra) # 800077e0 <uartintr>
    800068c4:	fadff06f          	j	80006870 <devintr+0xb4>
	...

00000000800068d0 <kernelvec>:
    800068d0:	f0010113          	addi	sp,sp,-256
    800068d4:	00113023          	sd	ra,0(sp)
    800068d8:	00213423          	sd	sp,8(sp)
    800068dc:	00313823          	sd	gp,16(sp)
    800068e0:	00413c23          	sd	tp,24(sp)
    800068e4:	02513023          	sd	t0,32(sp)
    800068e8:	02613423          	sd	t1,40(sp)
    800068ec:	02713823          	sd	t2,48(sp)
    800068f0:	02813c23          	sd	s0,56(sp)
    800068f4:	04913023          	sd	s1,64(sp)
    800068f8:	04a13423          	sd	a0,72(sp)
    800068fc:	04b13823          	sd	a1,80(sp)
    80006900:	04c13c23          	sd	a2,88(sp)
    80006904:	06d13023          	sd	a3,96(sp)
    80006908:	06e13423          	sd	a4,104(sp)
    8000690c:	06f13823          	sd	a5,112(sp)
    80006910:	07013c23          	sd	a6,120(sp)
    80006914:	09113023          	sd	a7,128(sp)
    80006918:	09213423          	sd	s2,136(sp)
    8000691c:	09313823          	sd	s3,144(sp)
    80006920:	09413c23          	sd	s4,152(sp)
    80006924:	0b513023          	sd	s5,160(sp)
    80006928:	0b613423          	sd	s6,168(sp)
    8000692c:	0b713823          	sd	s7,176(sp)
    80006930:	0b813c23          	sd	s8,184(sp)
    80006934:	0d913023          	sd	s9,192(sp)
    80006938:	0da13423          	sd	s10,200(sp)
    8000693c:	0db13823          	sd	s11,208(sp)
    80006940:	0dc13c23          	sd	t3,216(sp)
    80006944:	0fd13023          	sd	t4,224(sp)
    80006948:	0fe13423          	sd	t5,232(sp)
    8000694c:	0ff13823          	sd	t6,240(sp)
    80006950:	ccdff0ef          	jal	ra,8000661c <kerneltrap>
    80006954:	00013083          	ld	ra,0(sp)
    80006958:	00813103          	ld	sp,8(sp)
    8000695c:	01013183          	ld	gp,16(sp)
    80006960:	02013283          	ld	t0,32(sp)
    80006964:	02813303          	ld	t1,40(sp)
    80006968:	03013383          	ld	t2,48(sp)
    8000696c:	03813403          	ld	s0,56(sp)
    80006970:	04013483          	ld	s1,64(sp)
    80006974:	04813503          	ld	a0,72(sp)
    80006978:	05013583          	ld	a1,80(sp)
    8000697c:	05813603          	ld	a2,88(sp)
    80006980:	06013683          	ld	a3,96(sp)
    80006984:	06813703          	ld	a4,104(sp)
    80006988:	07013783          	ld	a5,112(sp)
    8000698c:	07813803          	ld	a6,120(sp)
    80006990:	08013883          	ld	a7,128(sp)
    80006994:	08813903          	ld	s2,136(sp)
    80006998:	09013983          	ld	s3,144(sp)
    8000699c:	09813a03          	ld	s4,152(sp)
    800069a0:	0a013a83          	ld	s5,160(sp)
    800069a4:	0a813b03          	ld	s6,168(sp)
    800069a8:	0b013b83          	ld	s7,176(sp)
    800069ac:	0b813c03          	ld	s8,184(sp)
    800069b0:	0c013c83          	ld	s9,192(sp)
    800069b4:	0c813d03          	ld	s10,200(sp)
    800069b8:	0d013d83          	ld	s11,208(sp)
    800069bc:	0d813e03          	ld	t3,216(sp)
    800069c0:	0e013e83          	ld	t4,224(sp)
    800069c4:	0e813f03          	ld	t5,232(sp)
    800069c8:	0f013f83          	ld	t6,240(sp)
    800069cc:	10010113          	addi	sp,sp,256
    800069d0:	10200073          	sret
    800069d4:	00000013          	nop
    800069d8:	00000013          	nop
    800069dc:	00000013          	nop

00000000800069e0 <timervec>:
    800069e0:	34051573          	csrrw	a0,mscratch,a0
    800069e4:	00b53023          	sd	a1,0(a0)
    800069e8:	00c53423          	sd	a2,8(a0)
    800069ec:	00d53823          	sd	a3,16(a0)
    800069f0:	01853583          	ld	a1,24(a0)
    800069f4:	02053603          	ld	a2,32(a0)
    800069f8:	0005b683          	ld	a3,0(a1)
    800069fc:	00c686b3          	add	a3,a3,a2
    80006a00:	00d5b023          	sd	a3,0(a1)
    80006a04:	00200593          	li	a1,2
    80006a08:	14459073          	csrw	sip,a1
    80006a0c:	01053683          	ld	a3,16(a0)
    80006a10:	00853603          	ld	a2,8(a0)
    80006a14:	00053583          	ld	a1,0(a0)
    80006a18:	34051573          	csrrw	a0,mscratch,a0
    80006a1c:	30200073          	mret

0000000080006a20 <plicinit>:
    80006a20:	ff010113          	addi	sp,sp,-16
    80006a24:	00813423          	sd	s0,8(sp)
    80006a28:	01010413          	addi	s0,sp,16
    80006a2c:	00813403          	ld	s0,8(sp)
    80006a30:	0c0007b7          	lui	a5,0xc000
    80006a34:	00100713          	li	a4,1
    80006a38:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    80006a3c:	00e7a223          	sw	a4,4(a5)
    80006a40:	01010113          	addi	sp,sp,16
    80006a44:	00008067          	ret

0000000080006a48 <plicinithart>:
    80006a48:	ff010113          	addi	sp,sp,-16
    80006a4c:	00813023          	sd	s0,0(sp)
    80006a50:	00113423          	sd	ra,8(sp)
    80006a54:	01010413          	addi	s0,sp,16
    80006a58:	00000097          	auipc	ra,0x0
    80006a5c:	a44080e7          	jalr	-1468(ra) # 8000649c <cpuid>
    80006a60:	0085171b          	slliw	a4,a0,0x8
    80006a64:	0c0027b7          	lui	a5,0xc002
    80006a68:	00e787b3          	add	a5,a5,a4
    80006a6c:	40200713          	li	a4,1026
    80006a70:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80006a74:	00813083          	ld	ra,8(sp)
    80006a78:	00013403          	ld	s0,0(sp)
    80006a7c:	00d5151b          	slliw	a0,a0,0xd
    80006a80:	0c2017b7          	lui	a5,0xc201
    80006a84:	00a78533          	add	a0,a5,a0
    80006a88:	00052023          	sw	zero,0(a0)
    80006a8c:	01010113          	addi	sp,sp,16
    80006a90:	00008067          	ret

0000000080006a94 <plic_claim>:
    80006a94:	ff010113          	addi	sp,sp,-16
    80006a98:	00813023          	sd	s0,0(sp)
    80006a9c:	00113423          	sd	ra,8(sp)
    80006aa0:	01010413          	addi	s0,sp,16
    80006aa4:	00000097          	auipc	ra,0x0
    80006aa8:	9f8080e7          	jalr	-1544(ra) # 8000649c <cpuid>
    80006aac:	00813083          	ld	ra,8(sp)
    80006ab0:	00013403          	ld	s0,0(sp)
    80006ab4:	00d5151b          	slliw	a0,a0,0xd
    80006ab8:	0c2017b7          	lui	a5,0xc201
    80006abc:	00a78533          	add	a0,a5,a0
    80006ac0:	00452503          	lw	a0,4(a0)
    80006ac4:	01010113          	addi	sp,sp,16
    80006ac8:	00008067          	ret

0000000080006acc <plic_complete>:
    80006acc:	fe010113          	addi	sp,sp,-32
    80006ad0:	00813823          	sd	s0,16(sp)
    80006ad4:	00913423          	sd	s1,8(sp)
    80006ad8:	00113c23          	sd	ra,24(sp)
    80006adc:	02010413          	addi	s0,sp,32
    80006ae0:	00050493          	mv	s1,a0
    80006ae4:	00000097          	auipc	ra,0x0
    80006ae8:	9b8080e7          	jalr	-1608(ra) # 8000649c <cpuid>
    80006aec:	01813083          	ld	ra,24(sp)
    80006af0:	01013403          	ld	s0,16(sp)
    80006af4:	00d5179b          	slliw	a5,a0,0xd
    80006af8:	0c201737          	lui	a4,0xc201
    80006afc:	00f707b3          	add	a5,a4,a5
    80006b00:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80006b04:	00813483          	ld	s1,8(sp)
    80006b08:	02010113          	addi	sp,sp,32
    80006b0c:	00008067          	ret

0000000080006b10 <consolewrite>:
    80006b10:	fb010113          	addi	sp,sp,-80
    80006b14:	04813023          	sd	s0,64(sp)
    80006b18:	04113423          	sd	ra,72(sp)
    80006b1c:	02913c23          	sd	s1,56(sp)
    80006b20:	03213823          	sd	s2,48(sp)
    80006b24:	03313423          	sd	s3,40(sp)
    80006b28:	03413023          	sd	s4,32(sp)
    80006b2c:	01513c23          	sd	s5,24(sp)
    80006b30:	05010413          	addi	s0,sp,80
    80006b34:	06c05c63          	blez	a2,80006bac <consolewrite+0x9c>
    80006b38:	00060993          	mv	s3,a2
    80006b3c:	00050a13          	mv	s4,a0
    80006b40:	00058493          	mv	s1,a1
    80006b44:	00000913          	li	s2,0
    80006b48:	fff00a93          	li	s5,-1
    80006b4c:	01c0006f          	j	80006b68 <consolewrite+0x58>
    80006b50:	fbf44503          	lbu	a0,-65(s0)
    80006b54:	0019091b          	addiw	s2,s2,1
    80006b58:	00148493          	addi	s1,s1,1
    80006b5c:	00001097          	auipc	ra,0x1
    80006b60:	a9c080e7          	jalr	-1380(ra) # 800075f8 <uartputc>
    80006b64:	03298063          	beq	s3,s2,80006b84 <consolewrite+0x74>
    80006b68:	00048613          	mv	a2,s1
    80006b6c:	00100693          	li	a3,1
    80006b70:	000a0593          	mv	a1,s4
    80006b74:	fbf40513          	addi	a0,s0,-65
    80006b78:	00000097          	auipc	ra,0x0
    80006b7c:	9dc080e7          	jalr	-1572(ra) # 80006554 <either_copyin>
    80006b80:	fd5518e3          	bne	a0,s5,80006b50 <consolewrite+0x40>
    80006b84:	04813083          	ld	ra,72(sp)
    80006b88:	04013403          	ld	s0,64(sp)
    80006b8c:	03813483          	ld	s1,56(sp)
    80006b90:	02813983          	ld	s3,40(sp)
    80006b94:	02013a03          	ld	s4,32(sp)
    80006b98:	01813a83          	ld	s5,24(sp)
    80006b9c:	00090513          	mv	a0,s2
    80006ba0:	03013903          	ld	s2,48(sp)
    80006ba4:	05010113          	addi	sp,sp,80
    80006ba8:	00008067          	ret
    80006bac:	00000913          	li	s2,0
    80006bb0:	fd5ff06f          	j	80006b84 <consolewrite+0x74>

0000000080006bb4 <consoleread>:
    80006bb4:	f9010113          	addi	sp,sp,-112
    80006bb8:	06813023          	sd	s0,96(sp)
    80006bbc:	04913c23          	sd	s1,88(sp)
    80006bc0:	05213823          	sd	s2,80(sp)
    80006bc4:	05313423          	sd	s3,72(sp)
    80006bc8:	05413023          	sd	s4,64(sp)
    80006bcc:	03513c23          	sd	s5,56(sp)
    80006bd0:	03613823          	sd	s6,48(sp)
    80006bd4:	03713423          	sd	s7,40(sp)
    80006bd8:	03813023          	sd	s8,32(sp)
    80006bdc:	06113423          	sd	ra,104(sp)
    80006be0:	01913c23          	sd	s9,24(sp)
    80006be4:	07010413          	addi	s0,sp,112
    80006be8:	00060b93          	mv	s7,a2
    80006bec:	00050913          	mv	s2,a0
    80006bf0:	00058c13          	mv	s8,a1
    80006bf4:	00060b1b          	sext.w	s6,a2
    80006bf8:	00006497          	auipc	s1,0x6
    80006bfc:	f0048493          	addi	s1,s1,-256 # 8000caf8 <cons>
    80006c00:	00400993          	li	s3,4
    80006c04:	fff00a13          	li	s4,-1
    80006c08:	00a00a93          	li	s5,10
    80006c0c:	05705e63          	blez	s7,80006c68 <consoleread+0xb4>
    80006c10:	09c4a703          	lw	a4,156(s1)
    80006c14:	0984a783          	lw	a5,152(s1)
    80006c18:	0007071b          	sext.w	a4,a4
    80006c1c:	08e78463          	beq	a5,a4,80006ca4 <consoleread+0xf0>
    80006c20:	07f7f713          	andi	a4,a5,127
    80006c24:	00e48733          	add	a4,s1,a4
    80006c28:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    80006c2c:	0017869b          	addiw	a3,a5,1
    80006c30:	08d4ac23          	sw	a3,152(s1)
    80006c34:	00070c9b          	sext.w	s9,a4
    80006c38:	0b370663          	beq	a4,s3,80006ce4 <consoleread+0x130>
    80006c3c:	00100693          	li	a3,1
    80006c40:	f9f40613          	addi	a2,s0,-97
    80006c44:	000c0593          	mv	a1,s8
    80006c48:	00090513          	mv	a0,s2
    80006c4c:	f8e40fa3          	sb	a4,-97(s0)
    80006c50:	00000097          	auipc	ra,0x0
    80006c54:	8b8080e7          	jalr	-1864(ra) # 80006508 <either_copyout>
    80006c58:	01450863          	beq	a0,s4,80006c68 <consoleread+0xb4>
    80006c5c:	001c0c13          	addi	s8,s8,1
    80006c60:	fffb8b9b          	addiw	s7,s7,-1
    80006c64:	fb5c94e3          	bne	s9,s5,80006c0c <consoleread+0x58>
    80006c68:	000b851b          	sext.w	a0,s7
    80006c6c:	06813083          	ld	ra,104(sp)
    80006c70:	06013403          	ld	s0,96(sp)
    80006c74:	05813483          	ld	s1,88(sp)
    80006c78:	05013903          	ld	s2,80(sp)
    80006c7c:	04813983          	ld	s3,72(sp)
    80006c80:	04013a03          	ld	s4,64(sp)
    80006c84:	03813a83          	ld	s5,56(sp)
    80006c88:	02813b83          	ld	s7,40(sp)
    80006c8c:	02013c03          	ld	s8,32(sp)
    80006c90:	01813c83          	ld	s9,24(sp)
    80006c94:	40ab053b          	subw	a0,s6,a0
    80006c98:	03013b03          	ld	s6,48(sp)
    80006c9c:	07010113          	addi	sp,sp,112
    80006ca0:	00008067          	ret
    80006ca4:	00001097          	auipc	ra,0x1
    80006ca8:	1d8080e7          	jalr	472(ra) # 80007e7c <push_on>
    80006cac:	0984a703          	lw	a4,152(s1)
    80006cb0:	09c4a783          	lw	a5,156(s1)
    80006cb4:	0007879b          	sext.w	a5,a5
    80006cb8:	fef70ce3          	beq	a4,a5,80006cb0 <consoleread+0xfc>
    80006cbc:	00001097          	auipc	ra,0x1
    80006cc0:	234080e7          	jalr	564(ra) # 80007ef0 <pop_on>
    80006cc4:	0984a783          	lw	a5,152(s1)
    80006cc8:	07f7f713          	andi	a4,a5,127
    80006ccc:	00e48733          	add	a4,s1,a4
    80006cd0:	01874703          	lbu	a4,24(a4)
    80006cd4:	0017869b          	addiw	a3,a5,1
    80006cd8:	08d4ac23          	sw	a3,152(s1)
    80006cdc:	00070c9b          	sext.w	s9,a4
    80006ce0:	f5371ee3          	bne	a4,s3,80006c3c <consoleread+0x88>
    80006ce4:	000b851b          	sext.w	a0,s7
    80006ce8:	f96bf2e3          	bgeu	s7,s6,80006c6c <consoleread+0xb8>
    80006cec:	08f4ac23          	sw	a5,152(s1)
    80006cf0:	f7dff06f          	j	80006c6c <consoleread+0xb8>

0000000080006cf4 <consputc>:
    80006cf4:	10000793          	li	a5,256
    80006cf8:	00f50663          	beq	a0,a5,80006d04 <consputc+0x10>
    80006cfc:	00001317          	auipc	t1,0x1
    80006d00:	9f430067          	jr	-1548(t1) # 800076f0 <uartputc_sync>
    80006d04:	ff010113          	addi	sp,sp,-16
    80006d08:	00113423          	sd	ra,8(sp)
    80006d0c:	00813023          	sd	s0,0(sp)
    80006d10:	01010413          	addi	s0,sp,16
    80006d14:	00800513          	li	a0,8
    80006d18:	00001097          	auipc	ra,0x1
    80006d1c:	9d8080e7          	jalr	-1576(ra) # 800076f0 <uartputc_sync>
    80006d20:	02000513          	li	a0,32
    80006d24:	00001097          	auipc	ra,0x1
    80006d28:	9cc080e7          	jalr	-1588(ra) # 800076f0 <uartputc_sync>
    80006d2c:	00013403          	ld	s0,0(sp)
    80006d30:	00813083          	ld	ra,8(sp)
    80006d34:	00800513          	li	a0,8
    80006d38:	01010113          	addi	sp,sp,16
    80006d3c:	00001317          	auipc	t1,0x1
    80006d40:	9b430067          	jr	-1612(t1) # 800076f0 <uartputc_sync>

0000000080006d44 <consoleintr>:
    80006d44:	fe010113          	addi	sp,sp,-32
    80006d48:	00813823          	sd	s0,16(sp)
    80006d4c:	00913423          	sd	s1,8(sp)
    80006d50:	01213023          	sd	s2,0(sp)
    80006d54:	00113c23          	sd	ra,24(sp)
    80006d58:	02010413          	addi	s0,sp,32
    80006d5c:	00006917          	auipc	s2,0x6
    80006d60:	d9c90913          	addi	s2,s2,-612 # 8000caf8 <cons>
    80006d64:	00050493          	mv	s1,a0
    80006d68:	00090513          	mv	a0,s2
    80006d6c:	00001097          	auipc	ra,0x1
    80006d70:	e40080e7          	jalr	-448(ra) # 80007bac <acquire>
    80006d74:	02048c63          	beqz	s1,80006dac <consoleintr+0x68>
    80006d78:	0a092783          	lw	a5,160(s2)
    80006d7c:	09892703          	lw	a4,152(s2)
    80006d80:	07f00693          	li	a3,127
    80006d84:	40e7873b          	subw	a4,a5,a4
    80006d88:	02e6e263          	bltu	a3,a4,80006dac <consoleintr+0x68>
    80006d8c:	00d00713          	li	a4,13
    80006d90:	04e48063          	beq	s1,a4,80006dd0 <consoleintr+0x8c>
    80006d94:	07f7f713          	andi	a4,a5,127
    80006d98:	00e90733          	add	a4,s2,a4
    80006d9c:	0017879b          	addiw	a5,a5,1
    80006da0:	0af92023          	sw	a5,160(s2)
    80006da4:	00970c23          	sb	s1,24(a4)
    80006da8:	08f92e23          	sw	a5,156(s2)
    80006dac:	01013403          	ld	s0,16(sp)
    80006db0:	01813083          	ld	ra,24(sp)
    80006db4:	00813483          	ld	s1,8(sp)
    80006db8:	00013903          	ld	s2,0(sp)
    80006dbc:	00006517          	auipc	a0,0x6
    80006dc0:	d3c50513          	addi	a0,a0,-708 # 8000caf8 <cons>
    80006dc4:	02010113          	addi	sp,sp,32
    80006dc8:	00001317          	auipc	t1,0x1
    80006dcc:	eb030067          	jr	-336(t1) # 80007c78 <release>
    80006dd0:	00a00493          	li	s1,10
    80006dd4:	fc1ff06f          	j	80006d94 <consoleintr+0x50>

0000000080006dd8 <consoleinit>:
    80006dd8:	fe010113          	addi	sp,sp,-32
    80006ddc:	00113c23          	sd	ra,24(sp)
    80006de0:	00813823          	sd	s0,16(sp)
    80006de4:	00913423          	sd	s1,8(sp)
    80006de8:	02010413          	addi	s0,sp,32
    80006dec:	00006497          	auipc	s1,0x6
    80006df0:	d0c48493          	addi	s1,s1,-756 # 8000caf8 <cons>
    80006df4:	00048513          	mv	a0,s1
    80006df8:	00003597          	auipc	a1,0x3
    80006dfc:	c3858593          	addi	a1,a1,-968 # 80009a30 <_ZTV9Semaphore+0x148>
    80006e00:	00001097          	auipc	ra,0x1
    80006e04:	d88080e7          	jalr	-632(ra) # 80007b88 <initlock>
    80006e08:	00000097          	auipc	ra,0x0
    80006e0c:	7ac080e7          	jalr	1964(ra) # 800075b4 <uartinit>
    80006e10:	01813083          	ld	ra,24(sp)
    80006e14:	01013403          	ld	s0,16(sp)
    80006e18:	00000797          	auipc	a5,0x0
    80006e1c:	d9c78793          	addi	a5,a5,-612 # 80006bb4 <consoleread>
    80006e20:	0af4bc23          	sd	a5,184(s1)
    80006e24:	00000797          	auipc	a5,0x0
    80006e28:	cec78793          	addi	a5,a5,-788 # 80006b10 <consolewrite>
    80006e2c:	0cf4b023          	sd	a5,192(s1)
    80006e30:	00813483          	ld	s1,8(sp)
    80006e34:	02010113          	addi	sp,sp,32
    80006e38:	00008067          	ret

0000000080006e3c <console_read>:
    80006e3c:	ff010113          	addi	sp,sp,-16
    80006e40:	00813423          	sd	s0,8(sp)
    80006e44:	01010413          	addi	s0,sp,16
    80006e48:	00813403          	ld	s0,8(sp)
    80006e4c:	00006317          	auipc	t1,0x6
    80006e50:	d6433303          	ld	t1,-668(t1) # 8000cbb0 <devsw+0x10>
    80006e54:	01010113          	addi	sp,sp,16
    80006e58:	00030067          	jr	t1

0000000080006e5c <console_write>:
    80006e5c:	ff010113          	addi	sp,sp,-16
    80006e60:	00813423          	sd	s0,8(sp)
    80006e64:	01010413          	addi	s0,sp,16
    80006e68:	00813403          	ld	s0,8(sp)
    80006e6c:	00006317          	auipc	t1,0x6
    80006e70:	d4c33303          	ld	t1,-692(t1) # 8000cbb8 <devsw+0x18>
    80006e74:	01010113          	addi	sp,sp,16
    80006e78:	00030067          	jr	t1

0000000080006e7c <panic>:
    80006e7c:	fe010113          	addi	sp,sp,-32
    80006e80:	00113c23          	sd	ra,24(sp)
    80006e84:	00813823          	sd	s0,16(sp)
    80006e88:	00913423          	sd	s1,8(sp)
    80006e8c:	02010413          	addi	s0,sp,32
    80006e90:	00050493          	mv	s1,a0
    80006e94:	00003517          	auipc	a0,0x3
    80006e98:	ba450513          	addi	a0,a0,-1116 # 80009a38 <_ZTV9Semaphore+0x150>
    80006e9c:	00006797          	auipc	a5,0x6
    80006ea0:	da07ae23          	sw	zero,-580(a5) # 8000cc58 <pr+0x18>
    80006ea4:	00000097          	auipc	ra,0x0
    80006ea8:	034080e7          	jalr	52(ra) # 80006ed8 <__printf>
    80006eac:	00048513          	mv	a0,s1
    80006eb0:	00000097          	auipc	ra,0x0
    80006eb4:	028080e7          	jalr	40(ra) # 80006ed8 <__printf>
    80006eb8:	00002517          	auipc	a0,0x2
    80006ebc:	77850513          	addi	a0,a0,1912 # 80009630 <_ZTV7WorkerD+0x168>
    80006ec0:	00000097          	auipc	ra,0x0
    80006ec4:	018080e7          	jalr	24(ra) # 80006ed8 <__printf>
    80006ec8:	00100793          	li	a5,1
    80006ecc:	00005717          	auipc	a4,0x5
    80006ed0:	b0f72223          	sw	a5,-1276(a4) # 8000b9d0 <panicked>
    80006ed4:	0000006f          	j	80006ed4 <panic+0x58>

0000000080006ed8 <__printf>:
    80006ed8:	f3010113          	addi	sp,sp,-208
    80006edc:	08813023          	sd	s0,128(sp)
    80006ee0:	07313423          	sd	s3,104(sp)
    80006ee4:	09010413          	addi	s0,sp,144
    80006ee8:	05813023          	sd	s8,64(sp)
    80006eec:	08113423          	sd	ra,136(sp)
    80006ef0:	06913c23          	sd	s1,120(sp)
    80006ef4:	07213823          	sd	s2,112(sp)
    80006ef8:	07413023          	sd	s4,96(sp)
    80006efc:	05513c23          	sd	s5,88(sp)
    80006f00:	05613823          	sd	s6,80(sp)
    80006f04:	05713423          	sd	s7,72(sp)
    80006f08:	03913c23          	sd	s9,56(sp)
    80006f0c:	03a13823          	sd	s10,48(sp)
    80006f10:	03b13423          	sd	s11,40(sp)
    80006f14:	00006317          	auipc	t1,0x6
    80006f18:	d2c30313          	addi	t1,t1,-724 # 8000cc40 <pr>
    80006f1c:	01832c03          	lw	s8,24(t1)
    80006f20:	00b43423          	sd	a1,8(s0)
    80006f24:	00c43823          	sd	a2,16(s0)
    80006f28:	00d43c23          	sd	a3,24(s0)
    80006f2c:	02e43023          	sd	a4,32(s0)
    80006f30:	02f43423          	sd	a5,40(s0)
    80006f34:	03043823          	sd	a6,48(s0)
    80006f38:	03143c23          	sd	a7,56(s0)
    80006f3c:	00050993          	mv	s3,a0
    80006f40:	4a0c1663          	bnez	s8,800073ec <__printf+0x514>
    80006f44:	60098c63          	beqz	s3,8000755c <__printf+0x684>
    80006f48:	0009c503          	lbu	a0,0(s3)
    80006f4c:	00840793          	addi	a5,s0,8
    80006f50:	f6f43c23          	sd	a5,-136(s0)
    80006f54:	00000493          	li	s1,0
    80006f58:	22050063          	beqz	a0,80007178 <__printf+0x2a0>
    80006f5c:	00002a37          	lui	s4,0x2
    80006f60:	00018ab7          	lui	s5,0x18
    80006f64:	000f4b37          	lui	s6,0xf4
    80006f68:	00989bb7          	lui	s7,0x989
    80006f6c:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80006f70:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80006f74:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80006f78:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    80006f7c:	00148c9b          	addiw	s9,s1,1
    80006f80:	02500793          	li	a5,37
    80006f84:	01998933          	add	s2,s3,s9
    80006f88:	38f51263          	bne	a0,a5,8000730c <__printf+0x434>
    80006f8c:	00094783          	lbu	a5,0(s2)
    80006f90:	00078c9b          	sext.w	s9,a5
    80006f94:	1e078263          	beqz	a5,80007178 <__printf+0x2a0>
    80006f98:	0024849b          	addiw	s1,s1,2
    80006f9c:	07000713          	li	a4,112
    80006fa0:	00998933          	add	s2,s3,s1
    80006fa4:	38e78a63          	beq	a5,a4,80007338 <__printf+0x460>
    80006fa8:	20f76863          	bltu	a4,a5,800071b8 <__printf+0x2e0>
    80006fac:	42a78863          	beq	a5,a0,800073dc <__printf+0x504>
    80006fb0:	06400713          	li	a4,100
    80006fb4:	40e79663          	bne	a5,a4,800073c0 <__printf+0x4e8>
    80006fb8:	f7843783          	ld	a5,-136(s0)
    80006fbc:	0007a603          	lw	a2,0(a5)
    80006fc0:	00878793          	addi	a5,a5,8
    80006fc4:	f6f43c23          	sd	a5,-136(s0)
    80006fc8:	42064a63          	bltz	a2,800073fc <__printf+0x524>
    80006fcc:	00a00713          	li	a4,10
    80006fd0:	02e677bb          	remuw	a5,a2,a4
    80006fd4:	00003d97          	auipc	s11,0x3
    80006fd8:	a8cd8d93          	addi	s11,s11,-1396 # 80009a60 <digits>
    80006fdc:	00900593          	li	a1,9
    80006fe0:	0006051b          	sext.w	a0,a2
    80006fe4:	00000c93          	li	s9,0
    80006fe8:	02079793          	slli	a5,a5,0x20
    80006fec:	0207d793          	srli	a5,a5,0x20
    80006ff0:	00fd87b3          	add	a5,s11,a5
    80006ff4:	0007c783          	lbu	a5,0(a5)
    80006ff8:	02e656bb          	divuw	a3,a2,a4
    80006ffc:	f8f40023          	sb	a5,-128(s0)
    80007000:	14c5d863          	bge	a1,a2,80007150 <__printf+0x278>
    80007004:	06300593          	li	a1,99
    80007008:	00100c93          	li	s9,1
    8000700c:	02e6f7bb          	remuw	a5,a3,a4
    80007010:	02079793          	slli	a5,a5,0x20
    80007014:	0207d793          	srli	a5,a5,0x20
    80007018:	00fd87b3          	add	a5,s11,a5
    8000701c:	0007c783          	lbu	a5,0(a5)
    80007020:	02e6d73b          	divuw	a4,a3,a4
    80007024:	f8f400a3          	sb	a5,-127(s0)
    80007028:	12a5f463          	bgeu	a1,a0,80007150 <__printf+0x278>
    8000702c:	00a00693          	li	a3,10
    80007030:	00900593          	li	a1,9
    80007034:	02d777bb          	remuw	a5,a4,a3
    80007038:	02079793          	slli	a5,a5,0x20
    8000703c:	0207d793          	srli	a5,a5,0x20
    80007040:	00fd87b3          	add	a5,s11,a5
    80007044:	0007c503          	lbu	a0,0(a5)
    80007048:	02d757bb          	divuw	a5,a4,a3
    8000704c:	f8a40123          	sb	a0,-126(s0)
    80007050:	48e5f263          	bgeu	a1,a4,800074d4 <__printf+0x5fc>
    80007054:	06300513          	li	a0,99
    80007058:	02d7f5bb          	remuw	a1,a5,a3
    8000705c:	02059593          	slli	a1,a1,0x20
    80007060:	0205d593          	srli	a1,a1,0x20
    80007064:	00bd85b3          	add	a1,s11,a1
    80007068:	0005c583          	lbu	a1,0(a1)
    8000706c:	02d7d7bb          	divuw	a5,a5,a3
    80007070:	f8b401a3          	sb	a1,-125(s0)
    80007074:	48e57263          	bgeu	a0,a4,800074f8 <__printf+0x620>
    80007078:	3e700513          	li	a0,999
    8000707c:	02d7f5bb          	remuw	a1,a5,a3
    80007080:	02059593          	slli	a1,a1,0x20
    80007084:	0205d593          	srli	a1,a1,0x20
    80007088:	00bd85b3          	add	a1,s11,a1
    8000708c:	0005c583          	lbu	a1,0(a1)
    80007090:	02d7d7bb          	divuw	a5,a5,a3
    80007094:	f8b40223          	sb	a1,-124(s0)
    80007098:	46e57663          	bgeu	a0,a4,80007504 <__printf+0x62c>
    8000709c:	02d7f5bb          	remuw	a1,a5,a3
    800070a0:	02059593          	slli	a1,a1,0x20
    800070a4:	0205d593          	srli	a1,a1,0x20
    800070a8:	00bd85b3          	add	a1,s11,a1
    800070ac:	0005c583          	lbu	a1,0(a1)
    800070b0:	02d7d7bb          	divuw	a5,a5,a3
    800070b4:	f8b402a3          	sb	a1,-123(s0)
    800070b8:	46ea7863          	bgeu	s4,a4,80007528 <__printf+0x650>
    800070bc:	02d7f5bb          	remuw	a1,a5,a3
    800070c0:	02059593          	slli	a1,a1,0x20
    800070c4:	0205d593          	srli	a1,a1,0x20
    800070c8:	00bd85b3          	add	a1,s11,a1
    800070cc:	0005c583          	lbu	a1,0(a1)
    800070d0:	02d7d7bb          	divuw	a5,a5,a3
    800070d4:	f8b40323          	sb	a1,-122(s0)
    800070d8:	3eeaf863          	bgeu	s5,a4,800074c8 <__printf+0x5f0>
    800070dc:	02d7f5bb          	remuw	a1,a5,a3
    800070e0:	02059593          	slli	a1,a1,0x20
    800070e4:	0205d593          	srli	a1,a1,0x20
    800070e8:	00bd85b3          	add	a1,s11,a1
    800070ec:	0005c583          	lbu	a1,0(a1)
    800070f0:	02d7d7bb          	divuw	a5,a5,a3
    800070f4:	f8b403a3          	sb	a1,-121(s0)
    800070f8:	42eb7e63          	bgeu	s6,a4,80007534 <__printf+0x65c>
    800070fc:	02d7f5bb          	remuw	a1,a5,a3
    80007100:	02059593          	slli	a1,a1,0x20
    80007104:	0205d593          	srli	a1,a1,0x20
    80007108:	00bd85b3          	add	a1,s11,a1
    8000710c:	0005c583          	lbu	a1,0(a1)
    80007110:	02d7d7bb          	divuw	a5,a5,a3
    80007114:	f8b40423          	sb	a1,-120(s0)
    80007118:	42ebfc63          	bgeu	s7,a4,80007550 <__printf+0x678>
    8000711c:	02079793          	slli	a5,a5,0x20
    80007120:	0207d793          	srli	a5,a5,0x20
    80007124:	00fd8db3          	add	s11,s11,a5
    80007128:	000dc703          	lbu	a4,0(s11)
    8000712c:	00a00793          	li	a5,10
    80007130:	00900c93          	li	s9,9
    80007134:	f8e404a3          	sb	a4,-119(s0)
    80007138:	00065c63          	bgez	a2,80007150 <__printf+0x278>
    8000713c:	f9040713          	addi	a4,s0,-112
    80007140:	00f70733          	add	a4,a4,a5
    80007144:	02d00693          	li	a3,45
    80007148:	fed70823          	sb	a3,-16(a4)
    8000714c:	00078c93          	mv	s9,a5
    80007150:	f8040793          	addi	a5,s0,-128
    80007154:	01978cb3          	add	s9,a5,s9
    80007158:	f7f40d13          	addi	s10,s0,-129
    8000715c:	000cc503          	lbu	a0,0(s9)
    80007160:	fffc8c93          	addi	s9,s9,-1
    80007164:	00000097          	auipc	ra,0x0
    80007168:	b90080e7          	jalr	-1136(ra) # 80006cf4 <consputc>
    8000716c:	ffac98e3          	bne	s9,s10,8000715c <__printf+0x284>
    80007170:	00094503          	lbu	a0,0(s2)
    80007174:	e00514e3          	bnez	a0,80006f7c <__printf+0xa4>
    80007178:	1a0c1663          	bnez	s8,80007324 <__printf+0x44c>
    8000717c:	08813083          	ld	ra,136(sp)
    80007180:	08013403          	ld	s0,128(sp)
    80007184:	07813483          	ld	s1,120(sp)
    80007188:	07013903          	ld	s2,112(sp)
    8000718c:	06813983          	ld	s3,104(sp)
    80007190:	06013a03          	ld	s4,96(sp)
    80007194:	05813a83          	ld	s5,88(sp)
    80007198:	05013b03          	ld	s6,80(sp)
    8000719c:	04813b83          	ld	s7,72(sp)
    800071a0:	04013c03          	ld	s8,64(sp)
    800071a4:	03813c83          	ld	s9,56(sp)
    800071a8:	03013d03          	ld	s10,48(sp)
    800071ac:	02813d83          	ld	s11,40(sp)
    800071b0:	0d010113          	addi	sp,sp,208
    800071b4:	00008067          	ret
    800071b8:	07300713          	li	a4,115
    800071bc:	1ce78a63          	beq	a5,a4,80007390 <__printf+0x4b8>
    800071c0:	07800713          	li	a4,120
    800071c4:	1ee79e63          	bne	a5,a4,800073c0 <__printf+0x4e8>
    800071c8:	f7843783          	ld	a5,-136(s0)
    800071cc:	0007a703          	lw	a4,0(a5)
    800071d0:	00878793          	addi	a5,a5,8
    800071d4:	f6f43c23          	sd	a5,-136(s0)
    800071d8:	28074263          	bltz	a4,8000745c <__printf+0x584>
    800071dc:	00003d97          	auipc	s11,0x3
    800071e0:	884d8d93          	addi	s11,s11,-1916 # 80009a60 <digits>
    800071e4:	00f77793          	andi	a5,a4,15
    800071e8:	00fd87b3          	add	a5,s11,a5
    800071ec:	0007c683          	lbu	a3,0(a5)
    800071f0:	00f00613          	li	a2,15
    800071f4:	0007079b          	sext.w	a5,a4
    800071f8:	f8d40023          	sb	a3,-128(s0)
    800071fc:	0047559b          	srliw	a1,a4,0x4
    80007200:	0047569b          	srliw	a3,a4,0x4
    80007204:	00000c93          	li	s9,0
    80007208:	0ee65063          	bge	a2,a4,800072e8 <__printf+0x410>
    8000720c:	00f6f693          	andi	a3,a3,15
    80007210:	00dd86b3          	add	a3,s11,a3
    80007214:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    80007218:	0087d79b          	srliw	a5,a5,0x8
    8000721c:	00100c93          	li	s9,1
    80007220:	f8d400a3          	sb	a3,-127(s0)
    80007224:	0cb67263          	bgeu	a2,a1,800072e8 <__printf+0x410>
    80007228:	00f7f693          	andi	a3,a5,15
    8000722c:	00dd86b3          	add	a3,s11,a3
    80007230:	0006c583          	lbu	a1,0(a3)
    80007234:	00f00613          	li	a2,15
    80007238:	0047d69b          	srliw	a3,a5,0x4
    8000723c:	f8b40123          	sb	a1,-126(s0)
    80007240:	0047d593          	srli	a1,a5,0x4
    80007244:	28f67e63          	bgeu	a2,a5,800074e0 <__printf+0x608>
    80007248:	00f6f693          	andi	a3,a3,15
    8000724c:	00dd86b3          	add	a3,s11,a3
    80007250:	0006c503          	lbu	a0,0(a3)
    80007254:	0087d813          	srli	a6,a5,0x8
    80007258:	0087d69b          	srliw	a3,a5,0x8
    8000725c:	f8a401a3          	sb	a0,-125(s0)
    80007260:	28b67663          	bgeu	a2,a1,800074ec <__printf+0x614>
    80007264:	00f6f693          	andi	a3,a3,15
    80007268:	00dd86b3          	add	a3,s11,a3
    8000726c:	0006c583          	lbu	a1,0(a3)
    80007270:	00c7d513          	srli	a0,a5,0xc
    80007274:	00c7d69b          	srliw	a3,a5,0xc
    80007278:	f8b40223          	sb	a1,-124(s0)
    8000727c:	29067a63          	bgeu	a2,a6,80007510 <__printf+0x638>
    80007280:	00f6f693          	andi	a3,a3,15
    80007284:	00dd86b3          	add	a3,s11,a3
    80007288:	0006c583          	lbu	a1,0(a3)
    8000728c:	0107d813          	srli	a6,a5,0x10
    80007290:	0107d69b          	srliw	a3,a5,0x10
    80007294:	f8b402a3          	sb	a1,-123(s0)
    80007298:	28a67263          	bgeu	a2,a0,8000751c <__printf+0x644>
    8000729c:	00f6f693          	andi	a3,a3,15
    800072a0:	00dd86b3          	add	a3,s11,a3
    800072a4:	0006c683          	lbu	a3,0(a3)
    800072a8:	0147d79b          	srliw	a5,a5,0x14
    800072ac:	f8d40323          	sb	a3,-122(s0)
    800072b0:	21067663          	bgeu	a2,a6,800074bc <__printf+0x5e4>
    800072b4:	02079793          	slli	a5,a5,0x20
    800072b8:	0207d793          	srli	a5,a5,0x20
    800072bc:	00fd8db3          	add	s11,s11,a5
    800072c0:	000dc683          	lbu	a3,0(s11)
    800072c4:	00800793          	li	a5,8
    800072c8:	00700c93          	li	s9,7
    800072cc:	f8d403a3          	sb	a3,-121(s0)
    800072d0:	00075c63          	bgez	a4,800072e8 <__printf+0x410>
    800072d4:	f9040713          	addi	a4,s0,-112
    800072d8:	00f70733          	add	a4,a4,a5
    800072dc:	02d00693          	li	a3,45
    800072e0:	fed70823          	sb	a3,-16(a4)
    800072e4:	00078c93          	mv	s9,a5
    800072e8:	f8040793          	addi	a5,s0,-128
    800072ec:	01978cb3          	add	s9,a5,s9
    800072f0:	f7f40d13          	addi	s10,s0,-129
    800072f4:	000cc503          	lbu	a0,0(s9)
    800072f8:	fffc8c93          	addi	s9,s9,-1
    800072fc:	00000097          	auipc	ra,0x0
    80007300:	9f8080e7          	jalr	-1544(ra) # 80006cf4 <consputc>
    80007304:	ff9d18e3          	bne	s10,s9,800072f4 <__printf+0x41c>
    80007308:	0100006f          	j	80007318 <__printf+0x440>
    8000730c:	00000097          	auipc	ra,0x0
    80007310:	9e8080e7          	jalr	-1560(ra) # 80006cf4 <consputc>
    80007314:	000c8493          	mv	s1,s9
    80007318:	00094503          	lbu	a0,0(s2)
    8000731c:	c60510e3          	bnez	a0,80006f7c <__printf+0xa4>
    80007320:	e40c0ee3          	beqz	s8,8000717c <__printf+0x2a4>
    80007324:	00006517          	auipc	a0,0x6
    80007328:	91c50513          	addi	a0,a0,-1764 # 8000cc40 <pr>
    8000732c:	00001097          	auipc	ra,0x1
    80007330:	94c080e7          	jalr	-1716(ra) # 80007c78 <release>
    80007334:	e49ff06f          	j	8000717c <__printf+0x2a4>
    80007338:	f7843783          	ld	a5,-136(s0)
    8000733c:	03000513          	li	a0,48
    80007340:	01000d13          	li	s10,16
    80007344:	00878713          	addi	a4,a5,8
    80007348:	0007bc83          	ld	s9,0(a5)
    8000734c:	f6e43c23          	sd	a4,-136(s0)
    80007350:	00000097          	auipc	ra,0x0
    80007354:	9a4080e7          	jalr	-1628(ra) # 80006cf4 <consputc>
    80007358:	07800513          	li	a0,120
    8000735c:	00000097          	auipc	ra,0x0
    80007360:	998080e7          	jalr	-1640(ra) # 80006cf4 <consputc>
    80007364:	00002d97          	auipc	s11,0x2
    80007368:	6fcd8d93          	addi	s11,s11,1788 # 80009a60 <digits>
    8000736c:	03ccd793          	srli	a5,s9,0x3c
    80007370:	00fd87b3          	add	a5,s11,a5
    80007374:	0007c503          	lbu	a0,0(a5)
    80007378:	fffd0d1b          	addiw	s10,s10,-1
    8000737c:	004c9c93          	slli	s9,s9,0x4
    80007380:	00000097          	auipc	ra,0x0
    80007384:	974080e7          	jalr	-1676(ra) # 80006cf4 <consputc>
    80007388:	fe0d12e3          	bnez	s10,8000736c <__printf+0x494>
    8000738c:	f8dff06f          	j	80007318 <__printf+0x440>
    80007390:	f7843783          	ld	a5,-136(s0)
    80007394:	0007bc83          	ld	s9,0(a5)
    80007398:	00878793          	addi	a5,a5,8
    8000739c:	f6f43c23          	sd	a5,-136(s0)
    800073a0:	000c9a63          	bnez	s9,800073b4 <__printf+0x4dc>
    800073a4:	1080006f          	j	800074ac <__printf+0x5d4>
    800073a8:	001c8c93          	addi	s9,s9,1
    800073ac:	00000097          	auipc	ra,0x0
    800073b0:	948080e7          	jalr	-1720(ra) # 80006cf4 <consputc>
    800073b4:	000cc503          	lbu	a0,0(s9)
    800073b8:	fe0518e3          	bnez	a0,800073a8 <__printf+0x4d0>
    800073bc:	f5dff06f          	j	80007318 <__printf+0x440>
    800073c0:	02500513          	li	a0,37
    800073c4:	00000097          	auipc	ra,0x0
    800073c8:	930080e7          	jalr	-1744(ra) # 80006cf4 <consputc>
    800073cc:	000c8513          	mv	a0,s9
    800073d0:	00000097          	auipc	ra,0x0
    800073d4:	924080e7          	jalr	-1756(ra) # 80006cf4 <consputc>
    800073d8:	f41ff06f          	j	80007318 <__printf+0x440>
    800073dc:	02500513          	li	a0,37
    800073e0:	00000097          	auipc	ra,0x0
    800073e4:	914080e7          	jalr	-1772(ra) # 80006cf4 <consputc>
    800073e8:	f31ff06f          	j	80007318 <__printf+0x440>
    800073ec:	00030513          	mv	a0,t1
    800073f0:	00000097          	auipc	ra,0x0
    800073f4:	7bc080e7          	jalr	1980(ra) # 80007bac <acquire>
    800073f8:	b4dff06f          	j	80006f44 <__printf+0x6c>
    800073fc:	40c0053b          	negw	a0,a2
    80007400:	00a00713          	li	a4,10
    80007404:	02e576bb          	remuw	a3,a0,a4
    80007408:	00002d97          	auipc	s11,0x2
    8000740c:	658d8d93          	addi	s11,s11,1624 # 80009a60 <digits>
    80007410:	ff700593          	li	a1,-9
    80007414:	02069693          	slli	a3,a3,0x20
    80007418:	0206d693          	srli	a3,a3,0x20
    8000741c:	00dd86b3          	add	a3,s11,a3
    80007420:	0006c683          	lbu	a3,0(a3)
    80007424:	02e557bb          	divuw	a5,a0,a4
    80007428:	f8d40023          	sb	a3,-128(s0)
    8000742c:	10b65e63          	bge	a2,a1,80007548 <__printf+0x670>
    80007430:	06300593          	li	a1,99
    80007434:	02e7f6bb          	remuw	a3,a5,a4
    80007438:	02069693          	slli	a3,a3,0x20
    8000743c:	0206d693          	srli	a3,a3,0x20
    80007440:	00dd86b3          	add	a3,s11,a3
    80007444:	0006c683          	lbu	a3,0(a3)
    80007448:	02e7d73b          	divuw	a4,a5,a4
    8000744c:	00200793          	li	a5,2
    80007450:	f8d400a3          	sb	a3,-127(s0)
    80007454:	bca5ece3          	bltu	a1,a0,8000702c <__printf+0x154>
    80007458:	ce5ff06f          	j	8000713c <__printf+0x264>
    8000745c:	40e007bb          	negw	a5,a4
    80007460:	00002d97          	auipc	s11,0x2
    80007464:	600d8d93          	addi	s11,s11,1536 # 80009a60 <digits>
    80007468:	00f7f693          	andi	a3,a5,15
    8000746c:	00dd86b3          	add	a3,s11,a3
    80007470:	0006c583          	lbu	a1,0(a3)
    80007474:	ff100613          	li	a2,-15
    80007478:	0047d69b          	srliw	a3,a5,0x4
    8000747c:	f8b40023          	sb	a1,-128(s0)
    80007480:	0047d59b          	srliw	a1,a5,0x4
    80007484:	0ac75e63          	bge	a4,a2,80007540 <__printf+0x668>
    80007488:	00f6f693          	andi	a3,a3,15
    8000748c:	00dd86b3          	add	a3,s11,a3
    80007490:	0006c603          	lbu	a2,0(a3)
    80007494:	00f00693          	li	a3,15
    80007498:	0087d79b          	srliw	a5,a5,0x8
    8000749c:	f8c400a3          	sb	a2,-127(s0)
    800074a0:	d8b6e4e3          	bltu	a3,a1,80007228 <__printf+0x350>
    800074a4:	00200793          	li	a5,2
    800074a8:	e2dff06f          	j	800072d4 <__printf+0x3fc>
    800074ac:	00002c97          	auipc	s9,0x2
    800074b0:	594c8c93          	addi	s9,s9,1428 # 80009a40 <_ZTV9Semaphore+0x158>
    800074b4:	02800513          	li	a0,40
    800074b8:	ef1ff06f          	j	800073a8 <__printf+0x4d0>
    800074bc:	00700793          	li	a5,7
    800074c0:	00600c93          	li	s9,6
    800074c4:	e0dff06f          	j	800072d0 <__printf+0x3f8>
    800074c8:	00700793          	li	a5,7
    800074cc:	00600c93          	li	s9,6
    800074d0:	c69ff06f          	j	80007138 <__printf+0x260>
    800074d4:	00300793          	li	a5,3
    800074d8:	00200c93          	li	s9,2
    800074dc:	c5dff06f          	j	80007138 <__printf+0x260>
    800074e0:	00300793          	li	a5,3
    800074e4:	00200c93          	li	s9,2
    800074e8:	de9ff06f          	j	800072d0 <__printf+0x3f8>
    800074ec:	00400793          	li	a5,4
    800074f0:	00300c93          	li	s9,3
    800074f4:	dddff06f          	j	800072d0 <__printf+0x3f8>
    800074f8:	00400793          	li	a5,4
    800074fc:	00300c93          	li	s9,3
    80007500:	c39ff06f          	j	80007138 <__printf+0x260>
    80007504:	00500793          	li	a5,5
    80007508:	00400c93          	li	s9,4
    8000750c:	c2dff06f          	j	80007138 <__printf+0x260>
    80007510:	00500793          	li	a5,5
    80007514:	00400c93          	li	s9,4
    80007518:	db9ff06f          	j	800072d0 <__printf+0x3f8>
    8000751c:	00600793          	li	a5,6
    80007520:	00500c93          	li	s9,5
    80007524:	dadff06f          	j	800072d0 <__printf+0x3f8>
    80007528:	00600793          	li	a5,6
    8000752c:	00500c93          	li	s9,5
    80007530:	c09ff06f          	j	80007138 <__printf+0x260>
    80007534:	00800793          	li	a5,8
    80007538:	00700c93          	li	s9,7
    8000753c:	bfdff06f          	j	80007138 <__printf+0x260>
    80007540:	00100793          	li	a5,1
    80007544:	d91ff06f          	j	800072d4 <__printf+0x3fc>
    80007548:	00100793          	li	a5,1
    8000754c:	bf1ff06f          	j	8000713c <__printf+0x264>
    80007550:	00900793          	li	a5,9
    80007554:	00800c93          	li	s9,8
    80007558:	be1ff06f          	j	80007138 <__printf+0x260>
    8000755c:	00002517          	auipc	a0,0x2
    80007560:	4ec50513          	addi	a0,a0,1260 # 80009a48 <_ZTV9Semaphore+0x160>
    80007564:	00000097          	auipc	ra,0x0
    80007568:	918080e7          	jalr	-1768(ra) # 80006e7c <panic>

000000008000756c <printfinit>:
    8000756c:	fe010113          	addi	sp,sp,-32
    80007570:	00813823          	sd	s0,16(sp)
    80007574:	00913423          	sd	s1,8(sp)
    80007578:	00113c23          	sd	ra,24(sp)
    8000757c:	02010413          	addi	s0,sp,32
    80007580:	00005497          	auipc	s1,0x5
    80007584:	6c048493          	addi	s1,s1,1728 # 8000cc40 <pr>
    80007588:	00048513          	mv	a0,s1
    8000758c:	00002597          	auipc	a1,0x2
    80007590:	4cc58593          	addi	a1,a1,1228 # 80009a58 <_ZTV9Semaphore+0x170>
    80007594:	00000097          	auipc	ra,0x0
    80007598:	5f4080e7          	jalr	1524(ra) # 80007b88 <initlock>
    8000759c:	01813083          	ld	ra,24(sp)
    800075a0:	01013403          	ld	s0,16(sp)
    800075a4:	0004ac23          	sw	zero,24(s1)
    800075a8:	00813483          	ld	s1,8(sp)
    800075ac:	02010113          	addi	sp,sp,32
    800075b0:	00008067          	ret

00000000800075b4 <uartinit>:
    800075b4:	ff010113          	addi	sp,sp,-16
    800075b8:	00813423          	sd	s0,8(sp)
    800075bc:	01010413          	addi	s0,sp,16
    800075c0:	100007b7          	lui	a5,0x10000
    800075c4:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    800075c8:	f8000713          	li	a4,-128
    800075cc:	00e781a3          	sb	a4,3(a5)
    800075d0:	00300713          	li	a4,3
    800075d4:	00e78023          	sb	a4,0(a5)
    800075d8:	000780a3          	sb	zero,1(a5)
    800075dc:	00e781a3          	sb	a4,3(a5)
    800075e0:	00700693          	li	a3,7
    800075e4:	00d78123          	sb	a3,2(a5)
    800075e8:	00e780a3          	sb	a4,1(a5)
    800075ec:	00813403          	ld	s0,8(sp)
    800075f0:	01010113          	addi	sp,sp,16
    800075f4:	00008067          	ret

00000000800075f8 <uartputc>:
    800075f8:	00004797          	auipc	a5,0x4
    800075fc:	3d87a783          	lw	a5,984(a5) # 8000b9d0 <panicked>
    80007600:	00078463          	beqz	a5,80007608 <uartputc+0x10>
    80007604:	0000006f          	j	80007604 <uartputc+0xc>
    80007608:	fd010113          	addi	sp,sp,-48
    8000760c:	02813023          	sd	s0,32(sp)
    80007610:	00913c23          	sd	s1,24(sp)
    80007614:	01213823          	sd	s2,16(sp)
    80007618:	01313423          	sd	s3,8(sp)
    8000761c:	02113423          	sd	ra,40(sp)
    80007620:	03010413          	addi	s0,sp,48
    80007624:	00004917          	auipc	s2,0x4
    80007628:	3b490913          	addi	s2,s2,948 # 8000b9d8 <uart_tx_r>
    8000762c:	00093783          	ld	a5,0(s2)
    80007630:	00004497          	auipc	s1,0x4
    80007634:	3b048493          	addi	s1,s1,944 # 8000b9e0 <uart_tx_w>
    80007638:	0004b703          	ld	a4,0(s1)
    8000763c:	02078693          	addi	a3,a5,32
    80007640:	00050993          	mv	s3,a0
    80007644:	02e69c63          	bne	a3,a4,8000767c <uartputc+0x84>
    80007648:	00001097          	auipc	ra,0x1
    8000764c:	834080e7          	jalr	-1996(ra) # 80007e7c <push_on>
    80007650:	00093783          	ld	a5,0(s2)
    80007654:	0004b703          	ld	a4,0(s1)
    80007658:	02078793          	addi	a5,a5,32
    8000765c:	00e79463          	bne	a5,a4,80007664 <uartputc+0x6c>
    80007660:	0000006f          	j	80007660 <uartputc+0x68>
    80007664:	00001097          	auipc	ra,0x1
    80007668:	88c080e7          	jalr	-1908(ra) # 80007ef0 <pop_on>
    8000766c:	00093783          	ld	a5,0(s2)
    80007670:	0004b703          	ld	a4,0(s1)
    80007674:	02078693          	addi	a3,a5,32
    80007678:	fce688e3          	beq	a3,a4,80007648 <uartputc+0x50>
    8000767c:	01f77693          	andi	a3,a4,31
    80007680:	00005597          	auipc	a1,0x5
    80007684:	5e058593          	addi	a1,a1,1504 # 8000cc60 <uart_tx_buf>
    80007688:	00d586b3          	add	a3,a1,a3
    8000768c:	00170713          	addi	a4,a4,1
    80007690:	01368023          	sb	s3,0(a3)
    80007694:	00e4b023          	sd	a4,0(s1)
    80007698:	10000637          	lui	a2,0x10000
    8000769c:	02f71063          	bne	a4,a5,800076bc <uartputc+0xc4>
    800076a0:	0340006f          	j	800076d4 <uartputc+0xdc>
    800076a4:	00074703          	lbu	a4,0(a4)
    800076a8:	00f93023          	sd	a5,0(s2)
    800076ac:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    800076b0:	00093783          	ld	a5,0(s2)
    800076b4:	0004b703          	ld	a4,0(s1)
    800076b8:	00f70e63          	beq	a4,a5,800076d4 <uartputc+0xdc>
    800076bc:	00564683          	lbu	a3,5(a2)
    800076c0:	01f7f713          	andi	a4,a5,31
    800076c4:	00e58733          	add	a4,a1,a4
    800076c8:	0206f693          	andi	a3,a3,32
    800076cc:	00178793          	addi	a5,a5,1
    800076d0:	fc069ae3          	bnez	a3,800076a4 <uartputc+0xac>
    800076d4:	02813083          	ld	ra,40(sp)
    800076d8:	02013403          	ld	s0,32(sp)
    800076dc:	01813483          	ld	s1,24(sp)
    800076e0:	01013903          	ld	s2,16(sp)
    800076e4:	00813983          	ld	s3,8(sp)
    800076e8:	03010113          	addi	sp,sp,48
    800076ec:	00008067          	ret

00000000800076f0 <uartputc_sync>:
    800076f0:	ff010113          	addi	sp,sp,-16
    800076f4:	00813423          	sd	s0,8(sp)
    800076f8:	01010413          	addi	s0,sp,16
    800076fc:	00004717          	auipc	a4,0x4
    80007700:	2d472703          	lw	a4,724(a4) # 8000b9d0 <panicked>
    80007704:	02071663          	bnez	a4,80007730 <uartputc_sync+0x40>
    80007708:	00050793          	mv	a5,a0
    8000770c:	100006b7          	lui	a3,0x10000
    80007710:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80007714:	02077713          	andi	a4,a4,32
    80007718:	fe070ce3          	beqz	a4,80007710 <uartputc_sync+0x20>
    8000771c:	0ff7f793          	andi	a5,a5,255
    80007720:	00f68023          	sb	a5,0(a3)
    80007724:	00813403          	ld	s0,8(sp)
    80007728:	01010113          	addi	sp,sp,16
    8000772c:	00008067          	ret
    80007730:	0000006f          	j	80007730 <uartputc_sync+0x40>

0000000080007734 <uartstart>:
    80007734:	ff010113          	addi	sp,sp,-16
    80007738:	00813423          	sd	s0,8(sp)
    8000773c:	01010413          	addi	s0,sp,16
    80007740:	00004617          	auipc	a2,0x4
    80007744:	29860613          	addi	a2,a2,664 # 8000b9d8 <uart_tx_r>
    80007748:	00004517          	auipc	a0,0x4
    8000774c:	29850513          	addi	a0,a0,664 # 8000b9e0 <uart_tx_w>
    80007750:	00063783          	ld	a5,0(a2)
    80007754:	00053703          	ld	a4,0(a0)
    80007758:	04f70263          	beq	a4,a5,8000779c <uartstart+0x68>
    8000775c:	100005b7          	lui	a1,0x10000
    80007760:	00005817          	auipc	a6,0x5
    80007764:	50080813          	addi	a6,a6,1280 # 8000cc60 <uart_tx_buf>
    80007768:	01c0006f          	j	80007784 <uartstart+0x50>
    8000776c:	0006c703          	lbu	a4,0(a3)
    80007770:	00f63023          	sd	a5,0(a2)
    80007774:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007778:	00063783          	ld	a5,0(a2)
    8000777c:	00053703          	ld	a4,0(a0)
    80007780:	00f70e63          	beq	a4,a5,8000779c <uartstart+0x68>
    80007784:	01f7f713          	andi	a4,a5,31
    80007788:	00e806b3          	add	a3,a6,a4
    8000778c:	0055c703          	lbu	a4,5(a1)
    80007790:	00178793          	addi	a5,a5,1
    80007794:	02077713          	andi	a4,a4,32
    80007798:	fc071ae3          	bnez	a4,8000776c <uartstart+0x38>
    8000779c:	00813403          	ld	s0,8(sp)
    800077a0:	01010113          	addi	sp,sp,16
    800077a4:	00008067          	ret

00000000800077a8 <uartgetc>:
    800077a8:	ff010113          	addi	sp,sp,-16
    800077ac:	00813423          	sd	s0,8(sp)
    800077b0:	01010413          	addi	s0,sp,16
    800077b4:	10000737          	lui	a4,0x10000
    800077b8:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    800077bc:	0017f793          	andi	a5,a5,1
    800077c0:	00078c63          	beqz	a5,800077d8 <uartgetc+0x30>
    800077c4:	00074503          	lbu	a0,0(a4)
    800077c8:	0ff57513          	andi	a0,a0,255
    800077cc:	00813403          	ld	s0,8(sp)
    800077d0:	01010113          	addi	sp,sp,16
    800077d4:	00008067          	ret
    800077d8:	fff00513          	li	a0,-1
    800077dc:	ff1ff06f          	j	800077cc <uartgetc+0x24>

00000000800077e0 <uartintr>:
    800077e0:	100007b7          	lui	a5,0x10000
    800077e4:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    800077e8:	0017f793          	andi	a5,a5,1
    800077ec:	0a078463          	beqz	a5,80007894 <uartintr+0xb4>
    800077f0:	fe010113          	addi	sp,sp,-32
    800077f4:	00813823          	sd	s0,16(sp)
    800077f8:	00913423          	sd	s1,8(sp)
    800077fc:	00113c23          	sd	ra,24(sp)
    80007800:	02010413          	addi	s0,sp,32
    80007804:	100004b7          	lui	s1,0x10000
    80007808:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    8000780c:	0ff57513          	andi	a0,a0,255
    80007810:	fffff097          	auipc	ra,0xfffff
    80007814:	534080e7          	jalr	1332(ra) # 80006d44 <consoleintr>
    80007818:	0054c783          	lbu	a5,5(s1)
    8000781c:	0017f793          	andi	a5,a5,1
    80007820:	fe0794e3          	bnez	a5,80007808 <uartintr+0x28>
    80007824:	00004617          	auipc	a2,0x4
    80007828:	1b460613          	addi	a2,a2,436 # 8000b9d8 <uart_tx_r>
    8000782c:	00004517          	auipc	a0,0x4
    80007830:	1b450513          	addi	a0,a0,436 # 8000b9e0 <uart_tx_w>
    80007834:	00063783          	ld	a5,0(a2)
    80007838:	00053703          	ld	a4,0(a0)
    8000783c:	04f70263          	beq	a4,a5,80007880 <uartintr+0xa0>
    80007840:	100005b7          	lui	a1,0x10000
    80007844:	00005817          	auipc	a6,0x5
    80007848:	41c80813          	addi	a6,a6,1052 # 8000cc60 <uart_tx_buf>
    8000784c:	01c0006f          	j	80007868 <uartintr+0x88>
    80007850:	0006c703          	lbu	a4,0(a3)
    80007854:	00f63023          	sd	a5,0(a2)
    80007858:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    8000785c:	00063783          	ld	a5,0(a2)
    80007860:	00053703          	ld	a4,0(a0)
    80007864:	00f70e63          	beq	a4,a5,80007880 <uartintr+0xa0>
    80007868:	01f7f713          	andi	a4,a5,31
    8000786c:	00e806b3          	add	a3,a6,a4
    80007870:	0055c703          	lbu	a4,5(a1)
    80007874:	00178793          	addi	a5,a5,1
    80007878:	02077713          	andi	a4,a4,32
    8000787c:	fc071ae3          	bnez	a4,80007850 <uartintr+0x70>
    80007880:	01813083          	ld	ra,24(sp)
    80007884:	01013403          	ld	s0,16(sp)
    80007888:	00813483          	ld	s1,8(sp)
    8000788c:	02010113          	addi	sp,sp,32
    80007890:	00008067          	ret
    80007894:	00004617          	auipc	a2,0x4
    80007898:	14460613          	addi	a2,a2,324 # 8000b9d8 <uart_tx_r>
    8000789c:	00004517          	auipc	a0,0x4
    800078a0:	14450513          	addi	a0,a0,324 # 8000b9e0 <uart_tx_w>
    800078a4:	00063783          	ld	a5,0(a2)
    800078a8:	00053703          	ld	a4,0(a0)
    800078ac:	04f70263          	beq	a4,a5,800078f0 <uartintr+0x110>
    800078b0:	100005b7          	lui	a1,0x10000
    800078b4:	00005817          	auipc	a6,0x5
    800078b8:	3ac80813          	addi	a6,a6,940 # 8000cc60 <uart_tx_buf>
    800078bc:	01c0006f          	j	800078d8 <uartintr+0xf8>
    800078c0:	0006c703          	lbu	a4,0(a3)
    800078c4:	00f63023          	sd	a5,0(a2)
    800078c8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    800078cc:	00063783          	ld	a5,0(a2)
    800078d0:	00053703          	ld	a4,0(a0)
    800078d4:	02f70063          	beq	a4,a5,800078f4 <uartintr+0x114>
    800078d8:	01f7f713          	andi	a4,a5,31
    800078dc:	00e806b3          	add	a3,a6,a4
    800078e0:	0055c703          	lbu	a4,5(a1)
    800078e4:	00178793          	addi	a5,a5,1
    800078e8:	02077713          	andi	a4,a4,32
    800078ec:	fc071ae3          	bnez	a4,800078c0 <uartintr+0xe0>
    800078f0:	00008067          	ret
    800078f4:	00008067          	ret

00000000800078f8 <kinit>:
    800078f8:	fc010113          	addi	sp,sp,-64
    800078fc:	02913423          	sd	s1,40(sp)
    80007900:	fffff7b7          	lui	a5,0xfffff
    80007904:	00006497          	auipc	s1,0x6
    80007908:	37b48493          	addi	s1,s1,891 # 8000dc7f <end+0xfff>
    8000790c:	02813823          	sd	s0,48(sp)
    80007910:	01313c23          	sd	s3,24(sp)
    80007914:	00f4f4b3          	and	s1,s1,a5
    80007918:	02113c23          	sd	ra,56(sp)
    8000791c:	03213023          	sd	s2,32(sp)
    80007920:	01413823          	sd	s4,16(sp)
    80007924:	01513423          	sd	s5,8(sp)
    80007928:	04010413          	addi	s0,sp,64
    8000792c:	000017b7          	lui	a5,0x1
    80007930:	01100993          	li	s3,17
    80007934:	00f487b3          	add	a5,s1,a5
    80007938:	01b99993          	slli	s3,s3,0x1b
    8000793c:	06f9e063          	bltu	s3,a5,8000799c <kinit+0xa4>
    80007940:	00005a97          	auipc	s5,0x5
    80007944:	340a8a93          	addi	s5,s5,832 # 8000cc80 <end>
    80007948:	0754ec63          	bltu	s1,s5,800079c0 <kinit+0xc8>
    8000794c:	0734fa63          	bgeu	s1,s3,800079c0 <kinit+0xc8>
    80007950:	00088a37          	lui	s4,0x88
    80007954:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80007958:	00004917          	auipc	s2,0x4
    8000795c:	09090913          	addi	s2,s2,144 # 8000b9e8 <kmem>
    80007960:	00ca1a13          	slli	s4,s4,0xc
    80007964:	0140006f          	j	80007978 <kinit+0x80>
    80007968:	000017b7          	lui	a5,0x1
    8000796c:	00f484b3          	add	s1,s1,a5
    80007970:	0554e863          	bltu	s1,s5,800079c0 <kinit+0xc8>
    80007974:	0534f663          	bgeu	s1,s3,800079c0 <kinit+0xc8>
    80007978:	00001637          	lui	a2,0x1
    8000797c:	00100593          	li	a1,1
    80007980:	00048513          	mv	a0,s1
    80007984:	00000097          	auipc	ra,0x0
    80007988:	5e4080e7          	jalr	1508(ra) # 80007f68 <__memset>
    8000798c:	00093783          	ld	a5,0(s2)
    80007990:	00f4b023          	sd	a5,0(s1)
    80007994:	00993023          	sd	s1,0(s2)
    80007998:	fd4498e3          	bne	s1,s4,80007968 <kinit+0x70>
    8000799c:	03813083          	ld	ra,56(sp)
    800079a0:	03013403          	ld	s0,48(sp)
    800079a4:	02813483          	ld	s1,40(sp)
    800079a8:	02013903          	ld	s2,32(sp)
    800079ac:	01813983          	ld	s3,24(sp)
    800079b0:	01013a03          	ld	s4,16(sp)
    800079b4:	00813a83          	ld	s5,8(sp)
    800079b8:	04010113          	addi	sp,sp,64
    800079bc:	00008067          	ret
    800079c0:	00002517          	auipc	a0,0x2
    800079c4:	0b850513          	addi	a0,a0,184 # 80009a78 <digits+0x18>
    800079c8:	fffff097          	auipc	ra,0xfffff
    800079cc:	4b4080e7          	jalr	1204(ra) # 80006e7c <panic>

00000000800079d0 <freerange>:
    800079d0:	fc010113          	addi	sp,sp,-64
    800079d4:	000017b7          	lui	a5,0x1
    800079d8:	02913423          	sd	s1,40(sp)
    800079dc:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    800079e0:	009504b3          	add	s1,a0,s1
    800079e4:	fffff537          	lui	a0,0xfffff
    800079e8:	02813823          	sd	s0,48(sp)
    800079ec:	02113c23          	sd	ra,56(sp)
    800079f0:	03213023          	sd	s2,32(sp)
    800079f4:	01313c23          	sd	s3,24(sp)
    800079f8:	01413823          	sd	s4,16(sp)
    800079fc:	01513423          	sd	s5,8(sp)
    80007a00:	01613023          	sd	s6,0(sp)
    80007a04:	04010413          	addi	s0,sp,64
    80007a08:	00a4f4b3          	and	s1,s1,a0
    80007a0c:	00f487b3          	add	a5,s1,a5
    80007a10:	06f5e463          	bltu	a1,a5,80007a78 <freerange+0xa8>
    80007a14:	00005a97          	auipc	s5,0x5
    80007a18:	26ca8a93          	addi	s5,s5,620 # 8000cc80 <end>
    80007a1c:	0954e263          	bltu	s1,s5,80007aa0 <freerange+0xd0>
    80007a20:	01100993          	li	s3,17
    80007a24:	01b99993          	slli	s3,s3,0x1b
    80007a28:	0734fc63          	bgeu	s1,s3,80007aa0 <freerange+0xd0>
    80007a2c:	00058a13          	mv	s4,a1
    80007a30:	00004917          	auipc	s2,0x4
    80007a34:	fb890913          	addi	s2,s2,-72 # 8000b9e8 <kmem>
    80007a38:	00002b37          	lui	s6,0x2
    80007a3c:	0140006f          	j	80007a50 <freerange+0x80>
    80007a40:	000017b7          	lui	a5,0x1
    80007a44:	00f484b3          	add	s1,s1,a5
    80007a48:	0554ec63          	bltu	s1,s5,80007aa0 <freerange+0xd0>
    80007a4c:	0534fa63          	bgeu	s1,s3,80007aa0 <freerange+0xd0>
    80007a50:	00001637          	lui	a2,0x1
    80007a54:	00100593          	li	a1,1
    80007a58:	00048513          	mv	a0,s1
    80007a5c:	00000097          	auipc	ra,0x0
    80007a60:	50c080e7          	jalr	1292(ra) # 80007f68 <__memset>
    80007a64:	00093703          	ld	a4,0(s2)
    80007a68:	016487b3          	add	a5,s1,s6
    80007a6c:	00e4b023          	sd	a4,0(s1)
    80007a70:	00993023          	sd	s1,0(s2)
    80007a74:	fcfa76e3          	bgeu	s4,a5,80007a40 <freerange+0x70>
    80007a78:	03813083          	ld	ra,56(sp)
    80007a7c:	03013403          	ld	s0,48(sp)
    80007a80:	02813483          	ld	s1,40(sp)
    80007a84:	02013903          	ld	s2,32(sp)
    80007a88:	01813983          	ld	s3,24(sp)
    80007a8c:	01013a03          	ld	s4,16(sp)
    80007a90:	00813a83          	ld	s5,8(sp)
    80007a94:	00013b03          	ld	s6,0(sp)
    80007a98:	04010113          	addi	sp,sp,64
    80007a9c:	00008067          	ret
    80007aa0:	00002517          	auipc	a0,0x2
    80007aa4:	fd850513          	addi	a0,a0,-40 # 80009a78 <digits+0x18>
    80007aa8:	fffff097          	auipc	ra,0xfffff
    80007aac:	3d4080e7          	jalr	980(ra) # 80006e7c <panic>

0000000080007ab0 <kfree>:
    80007ab0:	fe010113          	addi	sp,sp,-32
    80007ab4:	00813823          	sd	s0,16(sp)
    80007ab8:	00113c23          	sd	ra,24(sp)
    80007abc:	00913423          	sd	s1,8(sp)
    80007ac0:	02010413          	addi	s0,sp,32
    80007ac4:	03451793          	slli	a5,a0,0x34
    80007ac8:	04079c63          	bnez	a5,80007b20 <kfree+0x70>
    80007acc:	00005797          	auipc	a5,0x5
    80007ad0:	1b478793          	addi	a5,a5,436 # 8000cc80 <end>
    80007ad4:	00050493          	mv	s1,a0
    80007ad8:	04f56463          	bltu	a0,a5,80007b20 <kfree+0x70>
    80007adc:	01100793          	li	a5,17
    80007ae0:	01b79793          	slli	a5,a5,0x1b
    80007ae4:	02f57e63          	bgeu	a0,a5,80007b20 <kfree+0x70>
    80007ae8:	00001637          	lui	a2,0x1
    80007aec:	00100593          	li	a1,1
    80007af0:	00000097          	auipc	ra,0x0
    80007af4:	478080e7          	jalr	1144(ra) # 80007f68 <__memset>
    80007af8:	00004797          	auipc	a5,0x4
    80007afc:	ef078793          	addi	a5,a5,-272 # 8000b9e8 <kmem>
    80007b00:	0007b703          	ld	a4,0(a5)
    80007b04:	01813083          	ld	ra,24(sp)
    80007b08:	01013403          	ld	s0,16(sp)
    80007b0c:	00e4b023          	sd	a4,0(s1)
    80007b10:	0097b023          	sd	s1,0(a5)
    80007b14:	00813483          	ld	s1,8(sp)
    80007b18:	02010113          	addi	sp,sp,32
    80007b1c:	00008067          	ret
    80007b20:	00002517          	auipc	a0,0x2
    80007b24:	f5850513          	addi	a0,a0,-168 # 80009a78 <digits+0x18>
    80007b28:	fffff097          	auipc	ra,0xfffff
    80007b2c:	354080e7          	jalr	852(ra) # 80006e7c <panic>

0000000080007b30 <kalloc>:
    80007b30:	fe010113          	addi	sp,sp,-32
    80007b34:	00813823          	sd	s0,16(sp)
    80007b38:	00913423          	sd	s1,8(sp)
    80007b3c:	00113c23          	sd	ra,24(sp)
    80007b40:	02010413          	addi	s0,sp,32
    80007b44:	00004797          	auipc	a5,0x4
    80007b48:	ea478793          	addi	a5,a5,-348 # 8000b9e8 <kmem>
    80007b4c:	0007b483          	ld	s1,0(a5)
    80007b50:	02048063          	beqz	s1,80007b70 <kalloc+0x40>
    80007b54:	0004b703          	ld	a4,0(s1)
    80007b58:	00001637          	lui	a2,0x1
    80007b5c:	00500593          	li	a1,5
    80007b60:	00048513          	mv	a0,s1
    80007b64:	00e7b023          	sd	a4,0(a5)
    80007b68:	00000097          	auipc	ra,0x0
    80007b6c:	400080e7          	jalr	1024(ra) # 80007f68 <__memset>
    80007b70:	01813083          	ld	ra,24(sp)
    80007b74:	01013403          	ld	s0,16(sp)
    80007b78:	00048513          	mv	a0,s1
    80007b7c:	00813483          	ld	s1,8(sp)
    80007b80:	02010113          	addi	sp,sp,32
    80007b84:	00008067          	ret

0000000080007b88 <initlock>:
    80007b88:	ff010113          	addi	sp,sp,-16
    80007b8c:	00813423          	sd	s0,8(sp)
    80007b90:	01010413          	addi	s0,sp,16
    80007b94:	00813403          	ld	s0,8(sp)
    80007b98:	00b53423          	sd	a1,8(a0)
    80007b9c:	00052023          	sw	zero,0(a0)
    80007ba0:	00053823          	sd	zero,16(a0)
    80007ba4:	01010113          	addi	sp,sp,16
    80007ba8:	00008067          	ret

0000000080007bac <acquire>:
    80007bac:	fe010113          	addi	sp,sp,-32
    80007bb0:	00813823          	sd	s0,16(sp)
    80007bb4:	00913423          	sd	s1,8(sp)
    80007bb8:	00113c23          	sd	ra,24(sp)
    80007bbc:	01213023          	sd	s2,0(sp)
    80007bc0:	02010413          	addi	s0,sp,32
    80007bc4:	00050493          	mv	s1,a0
    80007bc8:	10002973          	csrr	s2,sstatus
    80007bcc:	100027f3          	csrr	a5,sstatus
    80007bd0:	ffd7f793          	andi	a5,a5,-3
    80007bd4:	10079073          	csrw	sstatus,a5
    80007bd8:	fffff097          	auipc	ra,0xfffff
    80007bdc:	8e4080e7          	jalr	-1820(ra) # 800064bc <mycpu>
    80007be0:	07852783          	lw	a5,120(a0)
    80007be4:	06078e63          	beqz	a5,80007c60 <acquire+0xb4>
    80007be8:	fffff097          	auipc	ra,0xfffff
    80007bec:	8d4080e7          	jalr	-1836(ra) # 800064bc <mycpu>
    80007bf0:	07852783          	lw	a5,120(a0)
    80007bf4:	0004a703          	lw	a4,0(s1)
    80007bf8:	0017879b          	addiw	a5,a5,1
    80007bfc:	06f52c23          	sw	a5,120(a0)
    80007c00:	04071063          	bnez	a4,80007c40 <acquire+0x94>
    80007c04:	00100713          	li	a4,1
    80007c08:	00070793          	mv	a5,a4
    80007c0c:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80007c10:	0007879b          	sext.w	a5,a5
    80007c14:	fe079ae3          	bnez	a5,80007c08 <acquire+0x5c>
    80007c18:	0ff0000f          	fence
    80007c1c:	fffff097          	auipc	ra,0xfffff
    80007c20:	8a0080e7          	jalr	-1888(ra) # 800064bc <mycpu>
    80007c24:	01813083          	ld	ra,24(sp)
    80007c28:	01013403          	ld	s0,16(sp)
    80007c2c:	00a4b823          	sd	a0,16(s1)
    80007c30:	00013903          	ld	s2,0(sp)
    80007c34:	00813483          	ld	s1,8(sp)
    80007c38:	02010113          	addi	sp,sp,32
    80007c3c:	00008067          	ret
    80007c40:	0104b903          	ld	s2,16(s1)
    80007c44:	fffff097          	auipc	ra,0xfffff
    80007c48:	878080e7          	jalr	-1928(ra) # 800064bc <mycpu>
    80007c4c:	faa91ce3          	bne	s2,a0,80007c04 <acquire+0x58>
    80007c50:	00002517          	auipc	a0,0x2
    80007c54:	e3050513          	addi	a0,a0,-464 # 80009a80 <digits+0x20>
    80007c58:	fffff097          	auipc	ra,0xfffff
    80007c5c:	224080e7          	jalr	548(ra) # 80006e7c <panic>
    80007c60:	00195913          	srli	s2,s2,0x1
    80007c64:	fffff097          	auipc	ra,0xfffff
    80007c68:	858080e7          	jalr	-1960(ra) # 800064bc <mycpu>
    80007c6c:	00197913          	andi	s2,s2,1
    80007c70:	07252e23          	sw	s2,124(a0)
    80007c74:	f75ff06f          	j	80007be8 <acquire+0x3c>

0000000080007c78 <release>:
    80007c78:	fe010113          	addi	sp,sp,-32
    80007c7c:	00813823          	sd	s0,16(sp)
    80007c80:	00113c23          	sd	ra,24(sp)
    80007c84:	00913423          	sd	s1,8(sp)
    80007c88:	01213023          	sd	s2,0(sp)
    80007c8c:	02010413          	addi	s0,sp,32
    80007c90:	00052783          	lw	a5,0(a0)
    80007c94:	00079a63          	bnez	a5,80007ca8 <release+0x30>
    80007c98:	00002517          	auipc	a0,0x2
    80007c9c:	df050513          	addi	a0,a0,-528 # 80009a88 <digits+0x28>
    80007ca0:	fffff097          	auipc	ra,0xfffff
    80007ca4:	1dc080e7          	jalr	476(ra) # 80006e7c <panic>
    80007ca8:	01053903          	ld	s2,16(a0)
    80007cac:	00050493          	mv	s1,a0
    80007cb0:	fffff097          	auipc	ra,0xfffff
    80007cb4:	80c080e7          	jalr	-2036(ra) # 800064bc <mycpu>
    80007cb8:	fea910e3          	bne	s2,a0,80007c98 <release+0x20>
    80007cbc:	0004b823          	sd	zero,16(s1)
    80007cc0:	0ff0000f          	fence
    80007cc4:	0f50000f          	fence	iorw,ow
    80007cc8:	0804a02f          	amoswap.w	zero,zero,(s1)
    80007ccc:	ffffe097          	auipc	ra,0xffffe
    80007cd0:	7f0080e7          	jalr	2032(ra) # 800064bc <mycpu>
    80007cd4:	100027f3          	csrr	a5,sstatus
    80007cd8:	0027f793          	andi	a5,a5,2
    80007cdc:	04079a63          	bnez	a5,80007d30 <release+0xb8>
    80007ce0:	07852783          	lw	a5,120(a0)
    80007ce4:	02f05e63          	blez	a5,80007d20 <release+0xa8>
    80007ce8:	fff7871b          	addiw	a4,a5,-1
    80007cec:	06e52c23          	sw	a4,120(a0)
    80007cf0:	00071c63          	bnez	a4,80007d08 <release+0x90>
    80007cf4:	07c52783          	lw	a5,124(a0)
    80007cf8:	00078863          	beqz	a5,80007d08 <release+0x90>
    80007cfc:	100027f3          	csrr	a5,sstatus
    80007d00:	0027e793          	ori	a5,a5,2
    80007d04:	10079073          	csrw	sstatus,a5
    80007d08:	01813083          	ld	ra,24(sp)
    80007d0c:	01013403          	ld	s0,16(sp)
    80007d10:	00813483          	ld	s1,8(sp)
    80007d14:	00013903          	ld	s2,0(sp)
    80007d18:	02010113          	addi	sp,sp,32
    80007d1c:	00008067          	ret
    80007d20:	00002517          	auipc	a0,0x2
    80007d24:	d8850513          	addi	a0,a0,-632 # 80009aa8 <digits+0x48>
    80007d28:	fffff097          	auipc	ra,0xfffff
    80007d2c:	154080e7          	jalr	340(ra) # 80006e7c <panic>
    80007d30:	00002517          	auipc	a0,0x2
    80007d34:	d6050513          	addi	a0,a0,-672 # 80009a90 <digits+0x30>
    80007d38:	fffff097          	auipc	ra,0xfffff
    80007d3c:	144080e7          	jalr	324(ra) # 80006e7c <panic>

0000000080007d40 <holding>:
    80007d40:	00052783          	lw	a5,0(a0)
    80007d44:	00079663          	bnez	a5,80007d50 <holding+0x10>
    80007d48:	00000513          	li	a0,0
    80007d4c:	00008067          	ret
    80007d50:	fe010113          	addi	sp,sp,-32
    80007d54:	00813823          	sd	s0,16(sp)
    80007d58:	00913423          	sd	s1,8(sp)
    80007d5c:	00113c23          	sd	ra,24(sp)
    80007d60:	02010413          	addi	s0,sp,32
    80007d64:	01053483          	ld	s1,16(a0)
    80007d68:	ffffe097          	auipc	ra,0xffffe
    80007d6c:	754080e7          	jalr	1876(ra) # 800064bc <mycpu>
    80007d70:	01813083          	ld	ra,24(sp)
    80007d74:	01013403          	ld	s0,16(sp)
    80007d78:	40a48533          	sub	a0,s1,a0
    80007d7c:	00153513          	seqz	a0,a0
    80007d80:	00813483          	ld	s1,8(sp)
    80007d84:	02010113          	addi	sp,sp,32
    80007d88:	00008067          	ret

0000000080007d8c <push_off>:
    80007d8c:	fe010113          	addi	sp,sp,-32
    80007d90:	00813823          	sd	s0,16(sp)
    80007d94:	00113c23          	sd	ra,24(sp)
    80007d98:	00913423          	sd	s1,8(sp)
    80007d9c:	02010413          	addi	s0,sp,32
    80007da0:	100024f3          	csrr	s1,sstatus
    80007da4:	100027f3          	csrr	a5,sstatus
    80007da8:	ffd7f793          	andi	a5,a5,-3
    80007dac:	10079073          	csrw	sstatus,a5
    80007db0:	ffffe097          	auipc	ra,0xffffe
    80007db4:	70c080e7          	jalr	1804(ra) # 800064bc <mycpu>
    80007db8:	07852783          	lw	a5,120(a0)
    80007dbc:	02078663          	beqz	a5,80007de8 <push_off+0x5c>
    80007dc0:	ffffe097          	auipc	ra,0xffffe
    80007dc4:	6fc080e7          	jalr	1788(ra) # 800064bc <mycpu>
    80007dc8:	07852783          	lw	a5,120(a0)
    80007dcc:	01813083          	ld	ra,24(sp)
    80007dd0:	01013403          	ld	s0,16(sp)
    80007dd4:	0017879b          	addiw	a5,a5,1
    80007dd8:	06f52c23          	sw	a5,120(a0)
    80007ddc:	00813483          	ld	s1,8(sp)
    80007de0:	02010113          	addi	sp,sp,32
    80007de4:	00008067          	ret
    80007de8:	0014d493          	srli	s1,s1,0x1
    80007dec:	ffffe097          	auipc	ra,0xffffe
    80007df0:	6d0080e7          	jalr	1744(ra) # 800064bc <mycpu>
    80007df4:	0014f493          	andi	s1,s1,1
    80007df8:	06952e23          	sw	s1,124(a0)
    80007dfc:	fc5ff06f          	j	80007dc0 <push_off+0x34>

0000000080007e00 <pop_off>:
    80007e00:	ff010113          	addi	sp,sp,-16
    80007e04:	00813023          	sd	s0,0(sp)
    80007e08:	00113423          	sd	ra,8(sp)
    80007e0c:	01010413          	addi	s0,sp,16
    80007e10:	ffffe097          	auipc	ra,0xffffe
    80007e14:	6ac080e7          	jalr	1708(ra) # 800064bc <mycpu>
    80007e18:	100027f3          	csrr	a5,sstatus
    80007e1c:	0027f793          	andi	a5,a5,2
    80007e20:	04079663          	bnez	a5,80007e6c <pop_off+0x6c>
    80007e24:	07852783          	lw	a5,120(a0)
    80007e28:	02f05a63          	blez	a5,80007e5c <pop_off+0x5c>
    80007e2c:	fff7871b          	addiw	a4,a5,-1
    80007e30:	06e52c23          	sw	a4,120(a0)
    80007e34:	00071c63          	bnez	a4,80007e4c <pop_off+0x4c>
    80007e38:	07c52783          	lw	a5,124(a0)
    80007e3c:	00078863          	beqz	a5,80007e4c <pop_off+0x4c>
    80007e40:	100027f3          	csrr	a5,sstatus
    80007e44:	0027e793          	ori	a5,a5,2
    80007e48:	10079073          	csrw	sstatus,a5
    80007e4c:	00813083          	ld	ra,8(sp)
    80007e50:	00013403          	ld	s0,0(sp)
    80007e54:	01010113          	addi	sp,sp,16
    80007e58:	00008067          	ret
    80007e5c:	00002517          	auipc	a0,0x2
    80007e60:	c4c50513          	addi	a0,a0,-948 # 80009aa8 <digits+0x48>
    80007e64:	fffff097          	auipc	ra,0xfffff
    80007e68:	018080e7          	jalr	24(ra) # 80006e7c <panic>
    80007e6c:	00002517          	auipc	a0,0x2
    80007e70:	c2450513          	addi	a0,a0,-988 # 80009a90 <digits+0x30>
    80007e74:	fffff097          	auipc	ra,0xfffff
    80007e78:	008080e7          	jalr	8(ra) # 80006e7c <panic>

0000000080007e7c <push_on>:
    80007e7c:	fe010113          	addi	sp,sp,-32
    80007e80:	00813823          	sd	s0,16(sp)
    80007e84:	00113c23          	sd	ra,24(sp)
    80007e88:	00913423          	sd	s1,8(sp)
    80007e8c:	02010413          	addi	s0,sp,32
    80007e90:	100024f3          	csrr	s1,sstatus
    80007e94:	100027f3          	csrr	a5,sstatus
    80007e98:	0027e793          	ori	a5,a5,2
    80007e9c:	10079073          	csrw	sstatus,a5
    80007ea0:	ffffe097          	auipc	ra,0xffffe
    80007ea4:	61c080e7          	jalr	1564(ra) # 800064bc <mycpu>
    80007ea8:	07852783          	lw	a5,120(a0)
    80007eac:	02078663          	beqz	a5,80007ed8 <push_on+0x5c>
    80007eb0:	ffffe097          	auipc	ra,0xffffe
    80007eb4:	60c080e7          	jalr	1548(ra) # 800064bc <mycpu>
    80007eb8:	07852783          	lw	a5,120(a0)
    80007ebc:	01813083          	ld	ra,24(sp)
    80007ec0:	01013403          	ld	s0,16(sp)
    80007ec4:	0017879b          	addiw	a5,a5,1
    80007ec8:	06f52c23          	sw	a5,120(a0)
    80007ecc:	00813483          	ld	s1,8(sp)
    80007ed0:	02010113          	addi	sp,sp,32
    80007ed4:	00008067          	ret
    80007ed8:	0014d493          	srli	s1,s1,0x1
    80007edc:	ffffe097          	auipc	ra,0xffffe
    80007ee0:	5e0080e7          	jalr	1504(ra) # 800064bc <mycpu>
    80007ee4:	0014f493          	andi	s1,s1,1
    80007ee8:	06952e23          	sw	s1,124(a0)
    80007eec:	fc5ff06f          	j	80007eb0 <push_on+0x34>

0000000080007ef0 <pop_on>:
    80007ef0:	ff010113          	addi	sp,sp,-16
    80007ef4:	00813023          	sd	s0,0(sp)
    80007ef8:	00113423          	sd	ra,8(sp)
    80007efc:	01010413          	addi	s0,sp,16
    80007f00:	ffffe097          	auipc	ra,0xffffe
    80007f04:	5bc080e7          	jalr	1468(ra) # 800064bc <mycpu>
    80007f08:	100027f3          	csrr	a5,sstatus
    80007f0c:	0027f793          	andi	a5,a5,2
    80007f10:	04078463          	beqz	a5,80007f58 <pop_on+0x68>
    80007f14:	07852783          	lw	a5,120(a0)
    80007f18:	02f05863          	blez	a5,80007f48 <pop_on+0x58>
    80007f1c:	fff7879b          	addiw	a5,a5,-1
    80007f20:	06f52c23          	sw	a5,120(a0)
    80007f24:	07853783          	ld	a5,120(a0)
    80007f28:	00079863          	bnez	a5,80007f38 <pop_on+0x48>
    80007f2c:	100027f3          	csrr	a5,sstatus
    80007f30:	ffd7f793          	andi	a5,a5,-3
    80007f34:	10079073          	csrw	sstatus,a5
    80007f38:	00813083          	ld	ra,8(sp)
    80007f3c:	00013403          	ld	s0,0(sp)
    80007f40:	01010113          	addi	sp,sp,16
    80007f44:	00008067          	ret
    80007f48:	00002517          	auipc	a0,0x2
    80007f4c:	b8850513          	addi	a0,a0,-1144 # 80009ad0 <digits+0x70>
    80007f50:	fffff097          	auipc	ra,0xfffff
    80007f54:	f2c080e7          	jalr	-212(ra) # 80006e7c <panic>
    80007f58:	00002517          	auipc	a0,0x2
    80007f5c:	b5850513          	addi	a0,a0,-1192 # 80009ab0 <digits+0x50>
    80007f60:	fffff097          	auipc	ra,0xfffff
    80007f64:	f1c080e7          	jalr	-228(ra) # 80006e7c <panic>

0000000080007f68 <__memset>:
    80007f68:	ff010113          	addi	sp,sp,-16
    80007f6c:	00813423          	sd	s0,8(sp)
    80007f70:	01010413          	addi	s0,sp,16
    80007f74:	1a060e63          	beqz	a2,80008130 <__memset+0x1c8>
    80007f78:	40a007b3          	neg	a5,a0
    80007f7c:	0077f793          	andi	a5,a5,7
    80007f80:	00778693          	addi	a3,a5,7
    80007f84:	00b00813          	li	a6,11
    80007f88:	0ff5f593          	andi	a1,a1,255
    80007f8c:	fff6071b          	addiw	a4,a2,-1
    80007f90:	1b06e663          	bltu	a3,a6,8000813c <__memset+0x1d4>
    80007f94:	1cd76463          	bltu	a4,a3,8000815c <__memset+0x1f4>
    80007f98:	1a078e63          	beqz	a5,80008154 <__memset+0x1ec>
    80007f9c:	00b50023          	sb	a1,0(a0)
    80007fa0:	00100713          	li	a4,1
    80007fa4:	1ae78463          	beq	a5,a4,8000814c <__memset+0x1e4>
    80007fa8:	00b500a3          	sb	a1,1(a0)
    80007fac:	00200713          	li	a4,2
    80007fb0:	1ae78a63          	beq	a5,a4,80008164 <__memset+0x1fc>
    80007fb4:	00b50123          	sb	a1,2(a0)
    80007fb8:	00300713          	li	a4,3
    80007fbc:	18e78463          	beq	a5,a4,80008144 <__memset+0x1dc>
    80007fc0:	00b501a3          	sb	a1,3(a0)
    80007fc4:	00400713          	li	a4,4
    80007fc8:	1ae78263          	beq	a5,a4,8000816c <__memset+0x204>
    80007fcc:	00b50223          	sb	a1,4(a0)
    80007fd0:	00500713          	li	a4,5
    80007fd4:	1ae78063          	beq	a5,a4,80008174 <__memset+0x20c>
    80007fd8:	00b502a3          	sb	a1,5(a0)
    80007fdc:	00700713          	li	a4,7
    80007fe0:	18e79e63          	bne	a5,a4,8000817c <__memset+0x214>
    80007fe4:	00b50323          	sb	a1,6(a0)
    80007fe8:	00700e93          	li	t4,7
    80007fec:	00859713          	slli	a4,a1,0x8
    80007ff0:	00e5e733          	or	a4,a1,a4
    80007ff4:	01059e13          	slli	t3,a1,0x10
    80007ff8:	01c76e33          	or	t3,a4,t3
    80007ffc:	01859313          	slli	t1,a1,0x18
    80008000:	006e6333          	or	t1,t3,t1
    80008004:	02059893          	slli	a7,a1,0x20
    80008008:	40f60e3b          	subw	t3,a2,a5
    8000800c:	011368b3          	or	a7,t1,a7
    80008010:	02859813          	slli	a6,a1,0x28
    80008014:	0108e833          	or	a6,a7,a6
    80008018:	03059693          	slli	a3,a1,0x30
    8000801c:	003e589b          	srliw	a7,t3,0x3
    80008020:	00d866b3          	or	a3,a6,a3
    80008024:	03859713          	slli	a4,a1,0x38
    80008028:	00389813          	slli	a6,a7,0x3
    8000802c:	00f507b3          	add	a5,a0,a5
    80008030:	00e6e733          	or	a4,a3,a4
    80008034:	000e089b          	sext.w	a7,t3
    80008038:	00f806b3          	add	a3,a6,a5
    8000803c:	00e7b023          	sd	a4,0(a5)
    80008040:	00878793          	addi	a5,a5,8
    80008044:	fed79ce3          	bne	a5,a3,8000803c <__memset+0xd4>
    80008048:	ff8e7793          	andi	a5,t3,-8
    8000804c:	0007871b          	sext.w	a4,a5
    80008050:	01d787bb          	addw	a5,a5,t4
    80008054:	0ce88e63          	beq	a7,a4,80008130 <__memset+0x1c8>
    80008058:	00f50733          	add	a4,a0,a5
    8000805c:	00b70023          	sb	a1,0(a4)
    80008060:	0017871b          	addiw	a4,a5,1
    80008064:	0cc77663          	bgeu	a4,a2,80008130 <__memset+0x1c8>
    80008068:	00e50733          	add	a4,a0,a4
    8000806c:	00b70023          	sb	a1,0(a4)
    80008070:	0027871b          	addiw	a4,a5,2
    80008074:	0ac77e63          	bgeu	a4,a2,80008130 <__memset+0x1c8>
    80008078:	00e50733          	add	a4,a0,a4
    8000807c:	00b70023          	sb	a1,0(a4)
    80008080:	0037871b          	addiw	a4,a5,3
    80008084:	0ac77663          	bgeu	a4,a2,80008130 <__memset+0x1c8>
    80008088:	00e50733          	add	a4,a0,a4
    8000808c:	00b70023          	sb	a1,0(a4)
    80008090:	0047871b          	addiw	a4,a5,4
    80008094:	08c77e63          	bgeu	a4,a2,80008130 <__memset+0x1c8>
    80008098:	00e50733          	add	a4,a0,a4
    8000809c:	00b70023          	sb	a1,0(a4)
    800080a0:	0057871b          	addiw	a4,a5,5
    800080a4:	08c77663          	bgeu	a4,a2,80008130 <__memset+0x1c8>
    800080a8:	00e50733          	add	a4,a0,a4
    800080ac:	00b70023          	sb	a1,0(a4)
    800080b0:	0067871b          	addiw	a4,a5,6
    800080b4:	06c77e63          	bgeu	a4,a2,80008130 <__memset+0x1c8>
    800080b8:	00e50733          	add	a4,a0,a4
    800080bc:	00b70023          	sb	a1,0(a4)
    800080c0:	0077871b          	addiw	a4,a5,7
    800080c4:	06c77663          	bgeu	a4,a2,80008130 <__memset+0x1c8>
    800080c8:	00e50733          	add	a4,a0,a4
    800080cc:	00b70023          	sb	a1,0(a4)
    800080d0:	0087871b          	addiw	a4,a5,8
    800080d4:	04c77e63          	bgeu	a4,a2,80008130 <__memset+0x1c8>
    800080d8:	00e50733          	add	a4,a0,a4
    800080dc:	00b70023          	sb	a1,0(a4)
    800080e0:	0097871b          	addiw	a4,a5,9
    800080e4:	04c77663          	bgeu	a4,a2,80008130 <__memset+0x1c8>
    800080e8:	00e50733          	add	a4,a0,a4
    800080ec:	00b70023          	sb	a1,0(a4)
    800080f0:	00a7871b          	addiw	a4,a5,10
    800080f4:	02c77e63          	bgeu	a4,a2,80008130 <__memset+0x1c8>
    800080f8:	00e50733          	add	a4,a0,a4
    800080fc:	00b70023          	sb	a1,0(a4)
    80008100:	00b7871b          	addiw	a4,a5,11
    80008104:	02c77663          	bgeu	a4,a2,80008130 <__memset+0x1c8>
    80008108:	00e50733          	add	a4,a0,a4
    8000810c:	00b70023          	sb	a1,0(a4)
    80008110:	00c7871b          	addiw	a4,a5,12
    80008114:	00c77e63          	bgeu	a4,a2,80008130 <__memset+0x1c8>
    80008118:	00e50733          	add	a4,a0,a4
    8000811c:	00b70023          	sb	a1,0(a4)
    80008120:	00d7879b          	addiw	a5,a5,13
    80008124:	00c7f663          	bgeu	a5,a2,80008130 <__memset+0x1c8>
    80008128:	00f507b3          	add	a5,a0,a5
    8000812c:	00b78023          	sb	a1,0(a5)
    80008130:	00813403          	ld	s0,8(sp)
    80008134:	01010113          	addi	sp,sp,16
    80008138:	00008067          	ret
    8000813c:	00b00693          	li	a3,11
    80008140:	e55ff06f          	j	80007f94 <__memset+0x2c>
    80008144:	00300e93          	li	t4,3
    80008148:	ea5ff06f          	j	80007fec <__memset+0x84>
    8000814c:	00100e93          	li	t4,1
    80008150:	e9dff06f          	j	80007fec <__memset+0x84>
    80008154:	00000e93          	li	t4,0
    80008158:	e95ff06f          	j	80007fec <__memset+0x84>
    8000815c:	00000793          	li	a5,0
    80008160:	ef9ff06f          	j	80008058 <__memset+0xf0>
    80008164:	00200e93          	li	t4,2
    80008168:	e85ff06f          	j	80007fec <__memset+0x84>
    8000816c:	00400e93          	li	t4,4
    80008170:	e7dff06f          	j	80007fec <__memset+0x84>
    80008174:	00500e93          	li	t4,5
    80008178:	e75ff06f          	j	80007fec <__memset+0x84>
    8000817c:	00600e93          	li	t4,6
    80008180:	e6dff06f          	j	80007fec <__memset+0x84>

0000000080008184 <__memmove>:
    80008184:	ff010113          	addi	sp,sp,-16
    80008188:	00813423          	sd	s0,8(sp)
    8000818c:	01010413          	addi	s0,sp,16
    80008190:	0e060863          	beqz	a2,80008280 <__memmove+0xfc>
    80008194:	fff6069b          	addiw	a3,a2,-1
    80008198:	0006881b          	sext.w	a6,a3
    8000819c:	0ea5e863          	bltu	a1,a0,8000828c <__memmove+0x108>
    800081a0:	00758713          	addi	a4,a1,7
    800081a4:	00a5e7b3          	or	a5,a1,a0
    800081a8:	40a70733          	sub	a4,a4,a0
    800081ac:	0077f793          	andi	a5,a5,7
    800081b0:	00f73713          	sltiu	a4,a4,15
    800081b4:	00174713          	xori	a4,a4,1
    800081b8:	0017b793          	seqz	a5,a5
    800081bc:	00e7f7b3          	and	a5,a5,a4
    800081c0:	10078863          	beqz	a5,800082d0 <__memmove+0x14c>
    800081c4:	00900793          	li	a5,9
    800081c8:	1107f463          	bgeu	a5,a6,800082d0 <__memmove+0x14c>
    800081cc:	0036581b          	srliw	a6,a2,0x3
    800081d0:	fff8081b          	addiw	a6,a6,-1
    800081d4:	02081813          	slli	a6,a6,0x20
    800081d8:	01d85893          	srli	a7,a6,0x1d
    800081dc:	00858813          	addi	a6,a1,8
    800081e0:	00058793          	mv	a5,a1
    800081e4:	00050713          	mv	a4,a0
    800081e8:	01088833          	add	a6,a7,a6
    800081ec:	0007b883          	ld	a7,0(a5)
    800081f0:	00878793          	addi	a5,a5,8
    800081f4:	00870713          	addi	a4,a4,8
    800081f8:	ff173c23          	sd	a7,-8(a4)
    800081fc:	ff0798e3          	bne	a5,a6,800081ec <__memmove+0x68>
    80008200:	ff867713          	andi	a4,a2,-8
    80008204:	02071793          	slli	a5,a4,0x20
    80008208:	0207d793          	srli	a5,a5,0x20
    8000820c:	00f585b3          	add	a1,a1,a5
    80008210:	40e686bb          	subw	a3,a3,a4
    80008214:	00f507b3          	add	a5,a0,a5
    80008218:	06e60463          	beq	a2,a4,80008280 <__memmove+0xfc>
    8000821c:	0005c703          	lbu	a4,0(a1)
    80008220:	00e78023          	sb	a4,0(a5)
    80008224:	04068e63          	beqz	a3,80008280 <__memmove+0xfc>
    80008228:	0015c603          	lbu	a2,1(a1)
    8000822c:	00100713          	li	a4,1
    80008230:	00c780a3          	sb	a2,1(a5)
    80008234:	04e68663          	beq	a3,a4,80008280 <__memmove+0xfc>
    80008238:	0025c603          	lbu	a2,2(a1)
    8000823c:	00200713          	li	a4,2
    80008240:	00c78123          	sb	a2,2(a5)
    80008244:	02e68e63          	beq	a3,a4,80008280 <__memmove+0xfc>
    80008248:	0035c603          	lbu	a2,3(a1)
    8000824c:	00300713          	li	a4,3
    80008250:	00c781a3          	sb	a2,3(a5)
    80008254:	02e68663          	beq	a3,a4,80008280 <__memmove+0xfc>
    80008258:	0045c603          	lbu	a2,4(a1)
    8000825c:	00400713          	li	a4,4
    80008260:	00c78223          	sb	a2,4(a5)
    80008264:	00e68e63          	beq	a3,a4,80008280 <__memmove+0xfc>
    80008268:	0055c603          	lbu	a2,5(a1)
    8000826c:	00500713          	li	a4,5
    80008270:	00c782a3          	sb	a2,5(a5)
    80008274:	00e68663          	beq	a3,a4,80008280 <__memmove+0xfc>
    80008278:	0065c703          	lbu	a4,6(a1)
    8000827c:	00e78323          	sb	a4,6(a5)
    80008280:	00813403          	ld	s0,8(sp)
    80008284:	01010113          	addi	sp,sp,16
    80008288:	00008067          	ret
    8000828c:	02061713          	slli	a4,a2,0x20
    80008290:	02075713          	srli	a4,a4,0x20
    80008294:	00e587b3          	add	a5,a1,a4
    80008298:	f0f574e3          	bgeu	a0,a5,800081a0 <__memmove+0x1c>
    8000829c:	02069613          	slli	a2,a3,0x20
    800082a0:	02065613          	srli	a2,a2,0x20
    800082a4:	fff64613          	not	a2,a2
    800082a8:	00e50733          	add	a4,a0,a4
    800082ac:	00c78633          	add	a2,a5,a2
    800082b0:	fff7c683          	lbu	a3,-1(a5)
    800082b4:	fff78793          	addi	a5,a5,-1
    800082b8:	fff70713          	addi	a4,a4,-1
    800082bc:	00d70023          	sb	a3,0(a4)
    800082c0:	fec798e3          	bne	a5,a2,800082b0 <__memmove+0x12c>
    800082c4:	00813403          	ld	s0,8(sp)
    800082c8:	01010113          	addi	sp,sp,16
    800082cc:	00008067          	ret
    800082d0:	02069713          	slli	a4,a3,0x20
    800082d4:	02075713          	srli	a4,a4,0x20
    800082d8:	00170713          	addi	a4,a4,1
    800082dc:	00e50733          	add	a4,a0,a4
    800082e0:	00050793          	mv	a5,a0
    800082e4:	0005c683          	lbu	a3,0(a1)
    800082e8:	00178793          	addi	a5,a5,1
    800082ec:	00158593          	addi	a1,a1,1
    800082f0:	fed78fa3          	sb	a3,-1(a5)
    800082f4:	fee798e3          	bne	a5,a4,800082e4 <__memmove+0x160>
    800082f8:	f89ff06f          	j	80008280 <__memmove+0xfc>

00000000800082fc <__putc>:
    800082fc:	fe010113          	addi	sp,sp,-32
    80008300:	00813823          	sd	s0,16(sp)
    80008304:	00113c23          	sd	ra,24(sp)
    80008308:	02010413          	addi	s0,sp,32
    8000830c:	00050793          	mv	a5,a0
    80008310:	fef40593          	addi	a1,s0,-17
    80008314:	00100613          	li	a2,1
    80008318:	00000513          	li	a0,0
    8000831c:	fef407a3          	sb	a5,-17(s0)
    80008320:	fffff097          	auipc	ra,0xfffff
    80008324:	b3c080e7          	jalr	-1220(ra) # 80006e5c <console_write>
    80008328:	01813083          	ld	ra,24(sp)
    8000832c:	01013403          	ld	s0,16(sp)
    80008330:	02010113          	addi	sp,sp,32
    80008334:	00008067          	ret

0000000080008338 <__getc>:
    80008338:	fe010113          	addi	sp,sp,-32
    8000833c:	00813823          	sd	s0,16(sp)
    80008340:	00113c23          	sd	ra,24(sp)
    80008344:	02010413          	addi	s0,sp,32
    80008348:	fe840593          	addi	a1,s0,-24
    8000834c:	00100613          	li	a2,1
    80008350:	00000513          	li	a0,0
    80008354:	fffff097          	auipc	ra,0xfffff
    80008358:	ae8080e7          	jalr	-1304(ra) # 80006e3c <console_read>
    8000835c:	fe844503          	lbu	a0,-24(s0)
    80008360:	01813083          	ld	ra,24(sp)
    80008364:	01013403          	ld	s0,16(sp)
    80008368:	02010113          	addi	sp,sp,32
    8000836c:	00008067          	ret

0000000080008370 <console_handler>:
    80008370:	fe010113          	addi	sp,sp,-32
    80008374:	00813823          	sd	s0,16(sp)
    80008378:	00113c23          	sd	ra,24(sp)
    8000837c:	00913423          	sd	s1,8(sp)
    80008380:	02010413          	addi	s0,sp,32
    80008384:	14202773          	csrr	a4,scause
    80008388:	100027f3          	csrr	a5,sstatus
    8000838c:	0027f793          	andi	a5,a5,2
    80008390:	06079e63          	bnez	a5,8000840c <console_handler+0x9c>
    80008394:	00074c63          	bltz	a4,800083ac <console_handler+0x3c>
    80008398:	01813083          	ld	ra,24(sp)
    8000839c:	01013403          	ld	s0,16(sp)
    800083a0:	00813483          	ld	s1,8(sp)
    800083a4:	02010113          	addi	sp,sp,32
    800083a8:	00008067          	ret
    800083ac:	0ff77713          	andi	a4,a4,255
    800083b0:	00900793          	li	a5,9
    800083b4:	fef712e3          	bne	a4,a5,80008398 <console_handler+0x28>
    800083b8:	ffffe097          	auipc	ra,0xffffe
    800083bc:	6dc080e7          	jalr	1756(ra) # 80006a94 <plic_claim>
    800083c0:	00a00793          	li	a5,10
    800083c4:	00050493          	mv	s1,a0
    800083c8:	02f50c63          	beq	a0,a5,80008400 <console_handler+0x90>
    800083cc:	fc0506e3          	beqz	a0,80008398 <console_handler+0x28>
    800083d0:	00050593          	mv	a1,a0
    800083d4:	00001517          	auipc	a0,0x1
    800083d8:	60450513          	addi	a0,a0,1540 # 800099d8 <_ZTV9Semaphore+0xf0>
    800083dc:	fffff097          	auipc	ra,0xfffff
    800083e0:	afc080e7          	jalr	-1284(ra) # 80006ed8 <__printf>
    800083e4:	01013403          	ld	s0,16(sp)
    800083e8:	01813083          	ld	ra,24(sp)
    800083ec:	00048513          	mv	a0,s1
    800083f0:	00813483          	ld	s1,8(sp)
    800083f4:	02010113          	addi	sp,sp,32
    800083f8:	ffffe317          	auipc	t1,0xffffe
    800083fc:	6d430067          	jr	1748(t1) # 80006acc <plic_complete>
    80008400:	fffff097          	auipc	ra,0xfffff
    80008404:	3e0080e7          	jalr	992(ra) # 800077e0 <uartintr>
    80008408:	fddff06f          	j	800083e4 <console_handler+0x74>
    8000840c:	00001517          	auipc	a0,0x1
    80008410:	6cc50513          	addi	a0,a0,1740 # 80009ad8 <digits+0x78>
    80008414:	fffff097          	auipc	ra,0xfffff
    80008418:	a68080e7          	jalr	-1432(ra) # 80006e7c <panic>
	...
