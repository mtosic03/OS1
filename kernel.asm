
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	0000b117          	auipc	sp,0xb
    80000004:	3a013103          	ld	sp,928(sp) # 8000b3a0 <_GLOBAL_OFFSET_TABLE_+0x8>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	038060ef          	jal	ra,80006054 <start>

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
    800010c4:	7cd030ef          	jal	ra,80005090 <_ZN5Riscv20handleSupervisorTrapEv>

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
    8000118c:	630080e7          	jalr	1584(ra) # 800057b8 <_Z9mem_allocm>
    80001190:	00a4b423          	sd	a0,8(s1)
    sem_open(&itemAvailable, 0);
    80001194:	00000593          	li	a1,0
    80001198:	02048513          	addi	a0,s1,32
    8000119c:	00004097          	auipc	ra,0x4
    800011a0:	7b8080e7          	jalr	1976(ra) # 80005954 <_Z8sem_openPP4_semj>
    sem_open(&spaceAvailable, _cap);
    800011a4:	00090593          	mv	a1,s2
    800011a8:	01848513          	addi	a0,s1,24
    800011ac:	00004097          	auipc	ra,0x4
    800011b0:	7a8080e7          	jalr	1960(ra) # 80005954 <_Z8sem_openPP4_semj>
    sem_open(&mutexHead, 1);
    800011b4:	00100593          	li	a1,1
    800011b8:	02848513          	addi	a0,s1,40
    800011bc:	00004097          	auipc	ra,0x4
    800011c0:	798080e7          	jalr	1944(ra) # 80005954 <_Z8sem_openPP4_semj>
    sem_open(&mutexTail, 1);
    800011c4:	00100593          	li	a1,1
    800011c8:	03048513          	addi	a0,s1,48
    800011cc:	00004097          	auipc	ra,0x4
    800011d0:	788080e7          	jalr	1928(ra) # 80005954 <_Z8sem_openPP4_semj>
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
    80001210:	00004097          	auipc	ra,0x4
    80001214:	7a8080e7          	jalr	1960(ra) # 800059b8 <_Z8sem_waitP4_sem>

    sem_wait(mutexTail);
    80001218:	0304b503          	ld	a0,48(s1)
    8000121c:	00004097          	auipc	ra,0x4
    80001220:	79c080e7          	jalr	1948(ra) # 800059b8 <_Z8sem_waitP4_sem>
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
    80001250:	00004097          	auipc	ra,0x4
    80001254:	798080e7          	jalr	1944(ra) # 800059e8 <_Z10sem_signalP4_sem>

    sem_signal(itemAvailable);
    80001258:	0204b503          	ld	a0,32(s1)
    8000125c:	00004097          	auipc	ra,0x4
    80001260:	78c080e7          	jalr	1932(ra) # 800059e8 <_Z10sem_signalP4_sem>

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
    8000129c:	00004097          	auipc	ra,0x4
    800012a0:	71c080e7          	jalr	1820(ra) # 800059b8 <_Z8sem_waitP4_sem>

    sem_wait(mutexHead);
    800012a4:	0284b503          	ld	a0,40(s1)
    800012a8:	00004097          	auipc	ra,0x4
    800012ac:	710080e7          	jalr	1808(ra) # 800059b8 <_Z8sem_waitP4_sem>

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
    800012d8:	00004097          	auipc	ra,0x4
    800012dc:	710080e7          	jalr	1808(ra) # 800059e8 <_Z10sem_signalP4_sem>

    sem_signal(spaceAvailable);
    800012e0:	0184b503          	ld	a0,24(s1)
    800012e4:	00004097          	auipc	ra,0x4
    800012e8:	704080e7          	jalr	1796(ra) # 800059e8 <_Z10sem_signalP4_sem>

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
    80001328:	00004097          	auipc	ra,0x4
    8000132c:	690080e7          	jalr	1680(ra) # 800059b8 <_Z8sem_waitP4_sem>
    sem_wait(mutexTail);
    80001330:	0304b503          	ld	a0,48(s1)
    80001334:	00004097          	auipc	ra,0x4
    80001338:	684080e7          	jalr	1668(ra) # 800059b8 <_Z8sem_waitP4_sem>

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
    80001350:	00004097          	auipc	ra,0x4
    80001354:	698080e7          	jalr	1688(ra) # 800059e8 <_Z10sem_signalP4_sem>
    sem_signal(mutexHead);
    80001358:	0284b503          	ld	a0,40(s1)
    8000135c:	00004097          	auipc	ra,0x4
    80001360:	68c080e7          	jalr	1676(ra) # 800059e8 <_Z10sem_signalP4_sem>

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
    800013ac:	00004097          	auipc	ra,0x4
    800013b0:	6b4080e7          	jalr	1716(ra) # 80005a60 <_Z4putcc>
    printString("Buffer deleted!\n");
    800013b4:	00008517          	auipc	a0,0x8
    800013b8:	c6c50513          	addi	a0,a0,-916 # 80009020 <CONSOLE_STATUS+0x10>
    800013bc:	00002097          	auipc	ra,0x2
    800013c0:	988080e7          	jalr	-1656(ra) # 80002d44 <_Z11printStringPKc>
    800013c4:	0340006f          	j	800013f8 <_ZN6BufferD1Ev+0x68>
        char ch = buffer[head];
    800013c8:	0084b783          	ld	a5,8(s1)
    800013cc:	0104a703          	lw	a4,16(s1)
    800013d0:	00271713          	slli	a4,a4,0x2
    800013d4:	00e787b3          	add	a5,a5,a4
        putc(ch);
    800013d8:	0007c503          	lbu	a0,0(a5)
    800013dc:	00004097          	auipc	ra,0x4
    800013e0:	684080e7          	jalr	1668(ra) # 80005a60 <_Z4putcc>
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
    80001410:	654080e7          	jalr	1620(ra) # 80005a60 <_Z4putcc>
    putc('\n');
    80001414:	00a00513          	li	a0,10
    80001418:	00004097          	auipc	ra,0x4
    8000141c:	648080e7          	jalr	1608(ra) # 80005a60 <_Z4putcc>
    mem_free(buffer);
    80001420:	0084b503          	ld	a0,8(s1)
    80001424:	00004097          	auipc	ra,0x4
    80001428:	3d4080e7          	jalr	980(ra) # 800057f8 <_Z8mem_freePv>
    sem_close(itemAvailable);
    8000142c:	0204b503          	ld	a0,32(s1)
    80001430:	00004097          	auipc	ra,0x4
    80001434:	558080e7          	jalr	1368(ra) # 80005988 <_Z9sem_closeP4_sem>
    sem_close(spaceAvailable);
    80001438:	0184b503          	ld	a0,24(s1)
    8000143c:	00004097          	auipc	ra,0x4
    80001440:	54c080e7          	jalr	1356(ra) # 80005988 <_Z9sem_closeP4_sem>
    sem_close(mutexTail);
    80001444:	0304b503          	ld	a0,48(s1)
    80001448:	00004097          	auipc	ra,0x4
    8000144c:	540080e7          	jalr	1344(ra) # 80005988 <_Z9sem_closeP4_sem>
    sem_close(mutexHead);
    80001450:	0284b503          	ld	a0,40(s1)
    80001454:	00004097          	auipc	ra,0x4
    80001458:	534080e7          	jalr	1332(ra) # 80005988 <_Z9sem_closeP4_sem>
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
    800014b0:	30c080e7          	jalr	780(ra) # 800057b8 <_Z9mem_allocm>
    800014b4:	00a4b423          	sd	a0,8(s1)
    itemAvailable = new Semaphore(0);
    800014b8:	01000513          	li	a0,16
    800014bc:	00004097          	auipc	ra,0x4
    800014c0:	680080e7          	jalr	1664(ra) # 80005b3c <_Znwm>
    800014c4:	00050993          	mv	s3,a0
    800014c8:	00000593          	li	a1,0
    800014cc:	00005097          	auipc	ra,0x5
    800014d0:	870080e7          	jalr	-1936(ra) # 80005d3c <_ZN9SemaphoreC1Ei>
    800014d4:	0334b023          	sd	s3,32(s1)
    spaceAvailable = new Semaphore(_cap);
    800014d8:	01000513          	li	a0,16
    800014dc:	00004097          	auipc	ra,0x4
    800014e0:	660080e7          	jalr	1632(ra) # 80005b3c <_Znwm>
    800014e4:	00050993          	mv	s3,a0
    800014e8:	00090593          	mv	a1,s2
    800014ec:	00005097          	auipc	ra,0x5
    800014f0:	850080e7          	jalr	-1968(ra) # 80005d3c <_ZN9SemaphoreC1Ei>
    800014f4:	0134bc23          	sd	s3,24(s1)
    mutexHead = new Semaphore(1);
    800014f8:	01000513          	li	a0,16
    800014fc:	00004097          	auipc	ra,0x4
    80001500:	640080e7          	jalr	1600(ra) # 80005b3c <_Znwm>
    80001504:	00050913          	mv	s2,a0
    80001508:	00100593          	li	a1,1
    8000150c:	00005097          	auipc	ra,0x5
    80001510:	830080e7          	jalr	-2000(ra) # 80005d3c <_ZN9SemaphoreC1Ei>
    80001514:	0324b423          	sd	s2,40(s1)
    mutexTail = new Semaphore(1);
    80001518:	01000513          	li	a0,16
    8000151c:	00004097          	auipc	ra,0x4
    80001520:	620080e7          	jalr	1568(ra) # 80005b3c <_Znwm>
    80001524:	00050913          	mv	s2,a0
    80001528:	00100593          	li	a1,1
    8000152c:	00005097          	auipc	ra,0x5
    80001530:	810080e7          	jalr	-2032(ra) # 80005d3c <_ZN9SemaphoreC1Ei>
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
    80001560:	630080e7          	jalr	1584(ra) # 80005b8c <_ZdlPv>
    80001564:	00048513          	mv	a0,s1
    80001568:	0000b097          	auipc	ra,0xb
    8000156c:	2c0080e7          	jalr	704(ra) # 8000c828 <_Unwind_Resume>
    spaceAvailable = new Semaphore(_cap);
    80001570:	00050493          	mv	s1,a0
    80001574:	00098513          	mv	a0,s3
    80001578:	00004097          	auipc	ra,0x4
    8000157c:	614080e7          	jalr	1556(ra) # 80005b8c <_ZdlPv>
    80001580:	00048513          	mv	a0,s1
    80001584:	0000b097          	auipc	ra,0xb
    80001588:	2a4080e7          	jalr	676(ra) # 8000c828 <_Unwind_Resume>
    mutexHead = new Semaphore(1);
    8000158c:	00050493          	mv	s1,a0
    80001590:	00090513          	mv	a0,s2
    80001594:	00004097          	auipc	ra,0x4
    80001598:	5f8080e7          	jalr	1528(ra) # 80005b8c <_ZdlPv>
    8000159c:	00048513          	mv	a0,s1
    800015a0:	0000b097          	auipc	ra,0xb
    800015a4:	288080e7          	jalr	648(ra) # 8000c828 <_Unwind_Resume>
    mutexTail = new Semaphore(1);
    800015a8:	00050493          	mv	s1,a0
    800015ac:	00090513          	mv	a0,s2
    800015b0:	00004097          	auipc	ra,0x4
    800015b4:	5dc080e7          	jalr	1500(ra) # 80005b8c <_ZdlPv>
    800015b8:	00048513          	mv	a0,s1
    800015bc:	0000b097          	auipc	ra,0xb
    800015c0:	26c080e7          	jalr	620(ra) # 8000c828 <_Unwind_Resume>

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
    800015e8:	00004097          	auipc	ra,0x4
    800015ec:	78c080e7          	jalr	1932(ra) # 80005d74 <_ZN9Semaphore4waitEv>

    mutexTail->wait();
    800015f0:	0304b503          	ld	a0,48(s1)
    800015f4:	00004097          	auipc	ra,0x4
    800015f8:	780080e7          	jalr	1920(ra) # 80005d74 <_ZN9Semaphore4waitEv>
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
    80001628:	00004097          	auipc	ra,0x4
    8000162c:	778080e7          	jalr	1912(ra) # 80005da0 <_ZN9Semaphore6signalEv>

    itemAvailable->signal();
    80001630:	0204b503          	ld	a0,32(s1)
    80001634:	00004097          	auipc	ra,0x4
    80001638:	76c080e7          	jalr	1900(ra) # 80005da0 <_ZN9Semaphore6signalEv>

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
    80001674:	00004097          	auipc	ra,0x4
    80001678:	700080e7          	jalr	1792(ra) # 80005d74 <_ZN9Semaphore4waitEv>

    mutexHead->wait();
    8000167c:	0284b503          	ld	a0,40(s1)
    80001680:	00004097          	auipc	ra,0x4
    80001684:	6f4080e7          	jalr	1780(ra) # 80005d74 <_ZN9Semaphore4waitEv>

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
    800016b0:	00004097          	auipc	ra,0x4
    800016b4:	6f0080e7          	jalr	1776(ra) # 80005da0 <_ZN9Semaphore6signalEv>

    spaceAvailable->signal();
    800016b8:	0184b503          	ld	a0,24(s1)
    800016bc:	00004097          	auipc	ra,0x4
    800016c0:	6e4080e7          	jalr	1764(ra) # 80005da0 <_ZN9Semaphore6signalEv>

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
    80001700:	00004097          	auipc	ra,0x4
    80001704:	674080e7          	jalr	1652(ra) # 80005d74 <_ZN9Semaphore4waitEv>
    mutexTail->wait();
    80001708:	0304b503          	ld	a0,48(s1)
    8000170c:	00004097          	auipc	ra,0x4
    80001710:	668080e7          	jalr	1640(ra) # 80005d74 <_ZN9Semaphore4waitEv>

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
    80001728:	00004097          	auipc	ra,0x4
    8000172c:	678080e7          	jalr	1656(ra) # 80005da0 <_ZN9Semaphore6signalEv>
    mutexHead->signal();
    80001730:	0284b503          	ld	a0,40(s1)
    80001734:	00004097          	auipc	ra,0x4
    80001738:	66c080e7          	jalr	1644(ra) # 80005da0 <_ZN9Semaphore6signalEv>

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
    80001784:	00004097          	auipc	ra,0x4
    80001788:	670080e7          	jalr	1648(ra) # 80005df4 <_ZN7Console4putcEc>
    printString("Buffer deleted!\n");
    8000178c:	00008517          	auipc	a0,0x8
    80001790:	89450513          	addi	a0,a0,-1900 # 80009020 <CONSOLE_STATUS+0x10>
    80001794:	00001097          	auipc	ra,0x1
    80001798:	5b0080e7          	jalr	1456(ra) # 80002d44 <_Z11printStringPKc>
    8000179c:	0340006f          	j	800017d0 <_ZN9BufferCPPD1Ev+0x68>
        char ch = buffer[head];
    800017a0:	0084b783          	ld	a5,8(s1)
    800017a4:	0104a703          	lw	a4,16(s1)
    800017a8:	00271713          	slli	a4,a4,0x2
    800017ac:	00e787b3          	add	a5,a5,a4
        Console::putc(ch);
    800017b0:	0007c503          	lbu	a0,0(a5)
    800017b4:	00004097          	auipc	ra,0x4
    800017b8:	640080e7          	jalr	1600(ra) # 80005df4 <_ZN7Console4putcEc>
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
    800017e8:	610080e7          	jalr	1552(ra) # 80005df4 <_ZN7Console4putcEc>
    Console::putc('\n');
    800017ec:	00a00513          	li	a0,10
    800017f0:	00004097          	auipc	ra,0x4
    800017f4:	604080e7          	jalr	1540(ra) # 80005df4 <_ZN7Console4putcEc>
    mem_free(buffer);
    800017f8:	0084b503          	ld	a0,8(s1)
    800017fc:	00004097          	auipc	ra,0x4
    80001800:	ffc080e7          	jalr	-4(ra) # 800057f8 <_Z8mem_freePv>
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
    800018a8:	00001097          	auipc	ra,0x1
    800018ac:	49c080e7          	jalr	1180(ra) # 80002d44 <_Z11printStringPKc>
    getString(input, 30);
    800018b0:	01e00593          	li	a1,30
    800018b4:	f8040513          	addi	a0,s0,-128
    800018b8:	00001097          	auipc	ra,0x1
    800018bc:	514080e7          	jalr	1300(ra) # 80002dcc <_Z9getStringPci>
    threadNum = stringToInt(input);
    800018c0:	f8040513          	addi	a0,s0,-128
    800018c4:	00001097          	auipc	ra,0x1
    800018c8:	5e0080e7          	jalr	1504(ra) # 80002ea4 <_Z11stringToIntPKc>
    800018cc:	00050993          	mv	s3,a0
    printString("Unesite velicinu bafera?\n");
    800018d0:	00007517          	auipc	a0,0x7
    800018d4:	78850513          	addi	a0,a0,1928 # 80009058 <CONSOLE_STATUS+0x48>
    800018d8:	00001097          	auipc	ra,0x1
    800018dc:	46c080e7          	jalr	1132(ra) # 80002d44 <_Z11printStringPKc>
    getString(input, 30);
    800018e0:	01e00593          	li	a1,30
    800018e4:	f8040513          	addi	a0,s0,-128
    800018e8:	00001097          	auipc	ra,0x1
    800018ec:	4e4080e7          	jalr	1252(ra) # 80002dcc <_Z9getStringPci>
    n = stringToInt(input);
    800018f0:	f8040513          	addi	a0,s0,-128
    800018f4:	00001097          	auipc	ra,0x1
    800018f8:	5b0080e7          	jalr	1456(ra) # 80002ea4 <_Z11stringToIntPKc>
    800018fc:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca ");
    80001900:	00007517          	auipc	a0,0x7
    80001904:	77850513          	addi	a0,a0,1912 # 80009078 <CONSOLE_STATUS+0x68>
    80001908:	00001097          	auipc	ra,0x1
    8000190c:	43c080e7          	jalr	1084(ra) # 80002d44 <_Z11printStringPKc>
    printInt(threadNum);
    80001910:	00000613          	li	a2,0
    80001914:	00a00593          	li	a1,10
    80001918:	00098513          	mv	a0,s3
    8000191c:	00001097          	auipc	ra,0x1
    80001920:	5d8080e7          	jalr	1496(ra) # 80002ef4 <_Z8printIntiii>
    printString(" i velicina bafera ");
    80001924:	00007517          	auipc	a0,0x7
    80001928:	76c50513          	addi	a0,a0,1900 # 80009090 <CONSOLE_STATUS+0x80>
    8000192c:	00001097          	auipc	ra,0x1
    80001930:	418080e7          	jalr	1048(ra) # 80002d44 <_Z11printStringPKc>
    printInt(n);
    80001934:	00000613          	li	a2,0
    80001938:	00a00593          	li	a1,10
    8000193c:	00048513          	mv	a0,s1
    80001940:	00001097          	auipc	ra,0x1
    80001944:	5b4080e7          	jalr	1460(ra) # 80002ef4 <_Z8printIntiii>
    printString(".\n");
    80001948:	00007517          	auipc	a0,0x7
    8000194c:	76050513          	addi	a0,a0,1888 # 800090a8 <CONSOLE_STATUS+0x98>
    80001950:	00001097          	auipc	ra,0x1
    80001954:	3f4080e7          	jalr	1012(ra) # 80002d44 <_Z11printStringPKc>
    if (threadNum > n) {
    80001958:	0334c463          	blt	s1,s3,80001980 <_Z20testConsumerProducerv+0x118>
    } else if (threadNum < 1) {
    8000195c:	03305c63          	blez	s3,80001994 <_Z20testConsumerProducerv+0x12c>
    BufferCPP *buffer = new BufferCPP(n);
    80001960:	03800513          	li	a0,56
    80001964:	00004097          	auipc	ra,0x4
    80001968:	1d8080e7          	jalr	472(ra) # 80005b3c <_Znwm>
    8000196c:	00050a93          	mv	s5,a0
    80001970:	00048593          	mv	a1,s1
    80001974:	00000097          	auipc	ra,0x0
    80001978:	afc080e7          	jalr	-1284(ra) # 80001470 <_ZN9BufferCPPC1Ei>
    8000197c:	0300006f          	j	800019ac <_Z20testConsumerProducerv+0x144>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80001980:	00007517          	auipc	a0,0x7
    80001984:	73050513          	addi	a0,a0,1840 # 800090b0 <CONSOLE_STATUS+0xa0>
    80001988:	00001097          	auipc	ra,0x1
    8000198c:	3bc080e7          	jalr	956(ra) # 80002d44 <_Z11printStringPKc>
        return;
    80001990:	0140006f          	j	800019a4 <_Z20testConsumerProducerv+0x13c>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80001994:	00007517          	auipc	a0,0x7
    80001998:	75c50513          	addi	a0,a0,1884 # 800090f0 <CONSOLE_STATUS+0xe0>
    8000199c:	00001097          	auipc	ra,0x1
    800019a0:	3a8080e7          	jalr	936(ra) # 80002d44 <_Z11printStringPKc>
        return;
    800019a4:	000c0113          	mv	sp,s8
    800019a8:	2140006f          	j	80001bbc <_Z20testConsumerProducerv+0x354>
    waitForAll = new Semaphore(0);
    800019ac:	01000513          	li	a0,16
    800019b0:	00004097          	auipc	ra,0x4
    800019b4:	18c080e7          	jalr	396(ra) # 80005b3c <_Znwm>
    800019b8:	00050913          	mv	s2,a0
    800019bc:	00000593          	li	a1,0
    800019c0:	00004097          	auipc	ra,0x4
    800019c4:	37c080e7          	jalr	892(ra) # 80005d3c <_ZN9SemaphoreC1Ei>
    800019c8:	0000a797          	auipc	a5,0xa
    800019cc:	cd27b823          	sd	s2,-816(a5) # 8000b698 <_ZL10waitForAll>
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
    80001a28:	118080e7          	jalr	280(ra) # 80005b3c <_Znwm>
    80001a2c:	00050b93          	mv	s7,a0
    Consumer(thread_data *_td) : Thread(), td(_td) {}
    80001a30:	00004097          	auipc	ra,0x4
    80001a34:	25c080e7          	jalr	604(ra) # 80005c8c <_ZN6ThreadC1Ev>
    80001a38:	00007797          	auipc	a5,0x7
    80001a3c:	74878793          	addi	a5,a5,1864 # 80009180 <_ZTV8Consumer+0x10>
    80001a40:	00fbb023          	sd	a5,0(s7)
    80001a44:	029bb023          	sd	s1,32(s7)
    consumer->start();
    80001a48:	000b8513          	mv	a0,s7
    80001a4c:	00004097          	auipc	ra,0x4
    80001a50:	278080e7          	jalr	632(ra) # 80005cc4 <_ZN6Thread5startEv>
    threadData[0].id = 0;
    80001a54:	000b2023          	sw	zero,0(s6)
    threadData[0].buffer = buffer;
    80001a58:	015b3423          	sd	s5,8(s6)
    threadData[0].sem = waitForAll;
    80001a5c:	0000a797          	auipc	a5,0xa
    80001a60:	c3c7b783          	ld	a5,-964(a5) # 8000b698 <_ZL10waitForAll>
    80001a64:	00fb3823          	sd	a5,16(s6)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80001a68:	02800513          	li	a0,40
    80001a6c:	00004097          	auipc	ra,0x4
    80001a70:	0d0080e7          	jalr	208(ra) # 80005b3c <_Znwm>
    80001a74:	00050493          	mv	s1,a0
    ProducerKeyborad(thread_data *_td) : Thread(), td(_td) {}
    80001a78:	00004097          	auipc	ra,0x4
    80001a7c:	214080e7          	jalr	532(ra) # 80005c8c <_ZN6ThreadC1Ev>
    80001a80:	00007797          	auipc	a5,0x7
    80001a84:	6b078793          	addi	a5,a5,1712 # 80009130 <_ZTV16ProducerKeyborad+0x10>
    80001a88:	00f4b023          	sd	a5,0(s1)
    80001a8c:	0364b023          	sd	s6,32(s1)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80001a90:	009a3023          	sd	s1,0(s4)
    producers[0]->start();
    80001a94:	00048513          	mv	a0,s1
    80001a98:	00004097          	auipc	ra,0x4
    80001a9c:	22c080e7          	jalr	556(ra) # 80005cc4 <_ZN6Thread5startEv>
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
    80001acc:	1fc080e7          	jalr	508(ra) # 80005cc4 <_ZN6Thread5startEv>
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
    80001af4:	ba87b783          	ld	a5,-1112(a5) # 8000b698 <_ZL10waitForAll>
    80001af8:	00f4b823          	sd	a5,16(s1)
        producers[i] = new Producer(&threadData[i]);
    80001afc:	02800513          	li	a0,40
    80001b00:	00004097          	auipc	ra,0x4
    80001b04:	03c080e7          	jalr	60(ra) # 80005b3c <_Znwm>
    80001b08:	00050c93          	mv	s9,a0
    Producer(thread_data *_td) : Thread(), td(_td) {}
    80001b0c:	00004097          	auipc	ra,0x4
    80001b10:	180080e7          	jalr	384(ra) # 80005c8c <_ZN6ThreadC1Ev>
    80001b14:	f95ff06f          	j	80001aa8 <_Z20testConsumerProducerv+0x240>
    Thread::dispatch();
    80001b18:	00004097          	auipc	ra,0x4
    80001b1c:	1e0080e7          	jalr	480(ra) # 80005cf8 <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    80001b20:	00000493          	li	s1,0
    80001b24:	0180006f          	j	80001b3c <_Z20testConsumerProducerv+0x2d4>
        waitForAll->wait();
    80001b28:	0000a517          	auipc	a0,0xa
    80001b2c:	b7053503          	ld	a0,-1168(a0) # 8000b698 <_ZL10waitForAll>
    80001b30:	00004097          	auipc	ra,0x4
    80001b34:	244080e7          	jalr	580(ra) # 80005d74 <_ZN9Semaphore4waitEv>
    for (int i = 0; i <= threadNum; i++) {
    80001b38:	0014849b          	addiw	s1,s1,1
    80001b3c:	fe99d6e3          	bge	s3,s1,80001b28 <_Z20testConsumerProducerv+0x2c0>
    delete waitForAll;
    80001b40:	0000a517          	auipc	a0,0xa
    80001b44:	b5853503          	ld	a0,-1192(a0) # 8000b698 <_ZL10waitForAll>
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
    80001bb4:	fdc080e7          	jalr	-36(ra) # 80005b8c <_ZdlPv>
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
    80001c00:	f90080e7          	jalr	-112(ra) # 80005b8c <_ZdlPv>
    80001c04:	00048513          	mv	a0,s1
    80001c08:	0000b097          	auipc	ra,0xb
    80001c0c:	c20080e7          	jalr	-992(ra) # 8000c828 <_Unwind_Resume>
    waitForAll = new Semaphore(0);
    80001c10:	00050493          	mv	s1,a0
    80001c14:	00090513          	mv	a0,s2
    80001c18:	00004097          	auipc	ra,0x4
    80001c1c:	f74080e7          	jalr	-140(ra) # 80005b8c <_ZdlPv>
    80001c20:	00048513          	mv	a0,s1
    80001c24:	0000b097          	auipc	ra,0xb
    80001c28:	c04080e7          	jalr	-1020(ra) # 8000c828 <_Unwind_Resume>
    Thread *consumer = new Consumer(&threadData[threadNum]);
    80001c2c:	00050493          	mv	s1,a0
    80001c30:	000b8513          	mv	a0,s7
    80001c34:	00004097          	auipc	ra,0x4
    80001c38:	f58080e7          	jalr	-168(ra) # 80005b8c <_ZdlPv>
    80001c3c:	00048513          	mv	a0,s1
    80001c40:	0000b097          	auipc	ra,0xb
    80001c44:	be8080e7          	jalr	-1048(ra) # 8000c828 <_Unwind_Resume>
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80001c48:	00050913          	mv	s2,a0
    80001c4c:	00048513          	mv	a0,s1
    80001c50:	00004097          	auipc	ra,0x4
    80001c54:	f3c080e7          	jalr	-196(ra) # 80005b8c <_ZdlPv>
    80001c58:	00090513          	mv	a0,s2
    80001c5c:	0000b097          	auipc	ra,0xb
    80001c60:	bcc080e7          	jalr	-1076(ra) # 8000c828 <_Unwind_Resume>
        producers[i] = new Producer(&threadData[i]);
    80001c64:	00050493          	mv	s1,a0
    80001c68:	000c8513          	mv	a0,s9
    80001c6c:	00004097          	auipc	ra,0x4
    80001c70:	f20080e7          	jalr	-224(ra) # 80005b8c <_ZdlPv>
    80001c74:	00048513          	mv	a0,s1
    80001c78:	0000b097          	auipc	ra,0xb
    80001c7c:	bb0080e7          	jalr	-1104(ra) # 8000c828 <_Unwind_Resume>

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
    80001ca0:	e18080e7          	jalr	-488(ra) # 80005ab4 <_ZN6ThreadD1Ev>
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
    80001cdc:	ddc080e7          	jalr	-548(ra) # 80005ab4 <_ZN6ThreadD1Ev>
    80001ce0:	00048513          	mv	a0,s1
    80001ce4:	00004097          	auipc	ra,0x4
    80001ce8:	ea8080e7          	jalr	-344(ra) # 80005b8c <_ZdlPv>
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
    80001d20:	d98080e7          	jalr	-616(ra) # 80005ab4 <_ZN6ThreadD1Ev>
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
    80001d5c:	d5c080e7          	jalr	-676(ra) # 80005ab4 <_ZN6ThreadD1Ev>
    80001d60:	00048513          	mv	a0,s1
    80001d64:	00004097          	auipc	ra,0x4
    80001d68:	e28080e7          	jalr	-472(ra) # 80005b8c <_ZdlPv>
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
    80001da0:	d18080e7          	jalr	-744(ra) # 80005ab4 <_ZN6ThreadD1Ev>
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
    80001ddc:	cdc080e7          	jalr	-804(ra) # 80005ab4 <_ZN6ThreadD1Ev>
    80001de0:	00048513          	mv	a0,s1
    80001de4:	00004097          	auipc	ra,0x4
    80001de8:	da8080e7          	jalr	-600(ra) # 80005b8c <_ZdlPv>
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
    80001e28:	86c7a783          	lw	a5,-1940(a5) # 8000b690 <_ZL9threadEnd>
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
    80001e50:	fa8080e7          	jalr	-88(ra) # 80005df4 <_ZN7Console4putcEc>
            if (i % 80 == 0) {
    80001e54:	05000793          	li	a5,80
    80001e58:	02f4e4bb          	remw	s1,s1,a5
    80001e5c:	fc0494e3          	bnez	s1,80001e24 <_ZN8Consumer3runEv+0x24>
                Console::putc('\n');
    80001e60:	00a00513          	li	a0,10
    80001e64:	00004097          	auipc	ra,0x4
    80001e68:	f90080e7          	jalr	-112(ra) # 80005df4 <_ZN7Console4putcEc>
    80001e6c:	fb9ff06f          	j	80001e24 <_ZN8Consumer3runEv+0x24>
            int key = td->buffer->get();
    80001e70:	02093783          	ld	a5,32(s2)
    80001e74:	0087b503          	ld	a0,8(a5)
    80001e78:	fffff097          	auipc	ra,0xfffff
    80001e7c:	7dc080e7          	jalr	2012(ra) # 80001654 <_ZN9BufferCPP3getEv>
            Console::putc(key);
    80001e80:	0ff57513          	andi	a0,a0,255
    80001e84:	00004097          	auipc	ra,0x4
    80001e88:	f70080e7          	jalr	-144(ra) # 80005df4 <_ZN7Console4putcEc>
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
    80001eac:	ef8080e7          	jalr	-264(ra) # 80005da0 <_ZN9Semaphore6signalEv>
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
    80001efc:	b3c080e7          	jalr	-1220(ra) # 80005a34 <_Z4getcv>
    80001f00:	0005059b          	sext.w	a1,a0
    80001f04:	01b00793          	li	a5,27
    80001f08:	fef590e3          	bne	a1,a5,80001ee8 <_ZN16ProducerKeyborad3runEv+0x1c>
        threadEnd = 1;
    80001f0c:	00100793          	li	a5,1
    80001f10:	00009717          	auipc	a4,0x9
    80001f14:	78f72023          	sw	a5,1920(a4) # 8000b690 <_ZL9threadEnd>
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
    80001f38:	e6c080e7          	jalr	-404(ra) # 80005da0 <_ZN9Semaphore6signalEv>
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
    80001fac:	d78080e7          	jalr	-648(ra) # 80005d20 <_ZN6Thread5sleepEm>
        while (!threadEnd) {
    80001fb0:	00009797          	auipc	a5,0x9
    80001fb4:	6e07a783          	lw	a5,1760(a5) # 8000b690 <_ZL9threadEnd>
    80001fb8:	fa078ee3          	beqz	a5,80001f74 <_ZN8Producer3runEv+0x24>
        td->sem->signal();
    80001fbc:	0204b783          	ld	a5,32(s1)
    80001fc0:	0107b503          	ld	a0,16(a5)
    80001fc4:	00004097          	auipc	ra,0x4
    80001fc8:	ddc080e7          	jalr	-548(ra) # 80005da0 <_ZN9Semaphore6signalEv>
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
    80002010:	a28080e7          	jalr	-1496(ra) # 80005a34 <_Z4getcv>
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
    80002050:	cac080e7          	jalr	-852(ra) # 80005cf8 <_ZN6Thread8dispatchEv>
    80002054:	fb9ff06f          	j	8000200c <_ZN16ProducerKeyboard16producerKeyboardEPv+0x28>
        }
    }

    threadEnd = 1;
    80002058:	00100793          	li	a5,1
    8000205c:	00009717          	auipc	a4,0x9
    80002060:	64f72223          	sw	a5,1604(a4) # 8000b6a0 <_ZL9threadEnd>
    td->buffer->put('!');
    80002064:	0209b783          	ld	a5,32(s3)
    80002068:	02100593          	li	a1,33
    8000206c:	0087b503          	ld	a0,8(a5)
    80002070:	fffff097          	auipc	ra,0xfffff
    80002074:	554080e7          	jalr	1364(ra) # 800015c4 <_ZN9BufferCPP3putEi>

    data->wait->signal();
    80002078:	0104b503          	ld	a0,16(s1)
    8000207c:	00004097          	auipc	ra,0x4
    80002080:	d24080e7          	jalr	-732(ra) # 80005da0 <_ZN9Semaphore6signalEv>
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
    800020c0:	00009797          	auipc	a5,0x9
    800020c4:	5e07a783          	lw	a5,1504(a5) # 8000b6a0 <_ZL9threadEnd>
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
    80002104:	bf8080e7          	jalr	-1032(ra) # 80005cf8 <_ZN6Thread8dispatchEv>
    80002108:	fb9ff06f          	j	800020c0 <_ZN12ProducerSync8producerEPv+0x20>
        }
    }

    data->wait->signal();
    8000210c:	0104b503          	ld	a0,16(s1)
    80002110:	00004097          	auipc	ra,0x4
    80002114:	c90080e7          	jalr	-880(ra) # 80005da0 <_ZN9Semaphore6signalEv>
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
    80002160:	5447a783          	lw	a5,1348(a5) # 8000b6a0 <_ZL9threadEnd>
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
    80002184:	8e0080e7          	jalr	-1824(ra) # 80005a60 <_Z4putcc>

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
    800021b0:	8b4080e7          	jalr	-1868(ra) # 80005a60 <_Z4putcc>
    800021b4:	fa9ff06f          	j	8000215c <_ZN12ConsumerSync8consumerEPv+0x2c>
            Thread::dispatch();
    800021b8:	00004097          	auipc	ra,0x4
    800021bc:	b40080e7          	jalr	-1216(ra) # 80005cf8 <_ZN6Thread8dispatchEv>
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
    800021dc:	c1c080e7          	jalr	-996(ra) # 80005df4 <_ZN7Console4putcEc>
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
    800021fc:	ba8080e7          	jalr	-1112(ra) # 80005da0 <_ZN9Semaphore6signalEv>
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
    80002264:	ae4080e7          	jalr	-1308(ra) # 80002d44 <_Z11printStringPKc>
    getString(input, 30);
    80002268:	01e00593          	li	a1,30
    8000226c:	f8040513          	addi	a0,s0,-128
    80002270:	00001097          	auipc	ra,0x1
    80002274:	b5c080e7          	jalr	-1188(ra) # 80002dcc <_Z9getStringPci>
    threadNum = stringToInt(input);
    80002278:	f8040513          	addi	a0,s0,-128
    8000227c:	00001097          	auipc	ra,0x1
    80002280:	c28080e7          	jalr	-984(ra) # 80002ea4 <_Z11stringToIntPKc>
    80002284:	00050913          	mv	s2,a0
    printString("Unesite velicinu bafera?\n");
    80002288:	00007517          	auipc	a0,0x7
    8000228c:	dd050513          	addi	a0,a0,-560 # 80009058 <CONSOLE_STATUS+0x48>
    80002290:	00001097          	auipc	ra,0x1
    80002294:	ab4080e7          	jalr	-1356(ra) # 80002d44 <_Z11printStringPKc>
    getString(input, 30);
    80002298:	01e00593          	li	a1,30
    8000229c:	f8040513          	addi	a0,s0,-128
    800022a0:	00001097          	auipc	ra,0x1
    800022a4:	b2c080e7          	jalr	-1236(ra) # 80002dcc <_Z9getStringPci>
    n = stringToInt(input);
    800022a8:	f8040513          	addi	a0,s0,-128
    800022ac:	00001097          	auipc	ra,0x1
    800022b0:	bf8080e7          	jalr	-1032(ra) # 80002ea4 <_Z11stringToIntPKc>
    800022b4:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca "); printInt(threadNum);
    800022b8:	00007517          	auipc	a0,0x7
    800022bc:	dc050513          	addi	a0,a0,-576 # 80009078 <CONSOLE_STATUS+0x68>
    800022c0:	00001097          	auipc	ra,0x1
    800022c4:	a84080e7          	jalr	-1404(ra) # 80002d44 <_Z11printStringPKc>
    800022c8:	00000613          	li	a2,0
    800022cc:	00a00593          	li	a1,10
    800022d0:	00090513          	mv	a0,s2
    800022d4:	00001097          	auipc	ra,0x1
    800022d8:	c20080e7          	jalr	-992(ra) # 80002ef4 <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    800022dc:	00007517          	auipc	a0,0x7
    800022e0:	db450513          	addi	a0,a0,-588 # 80009090 <CONSOLE_STATUS+0x80>
    800022e4:	00001097          	auipc	ra,0x1
    800022e8:	a60080e7          	jalr	-1440(ra) # 80002d44 <_Z11printStringPKc>
    800022ec:	00000613          	li	a2,0
    800022f0:	00a00593          	li	a1,10
    800022f4:	00048513          	mv	a0,s1
    800022f8:	00001097          	auipc	ra,0x1
    800022fc:	bfc080e7          	jalr	-1028(ra) # 80002ef4 <_Z8printIntiii>
    printString(".\n");
    80002300:	00007517          	auipc	a0,0x7
    80002304:	da850513          	addi	a0,a0,-600 # 800090a8 <CONSOLE_STATUS+0x98>
    80002308:	00001097          	auipc	ra,0x1
    8000230c:	a3c080e7          	jalr	-1476(ra) # 80002d44 <_Z11printStringPKc>
    if(threadNum > n) {
    80002310:	0324c463          	blt	s1,s2,80002338 <_Z29producerConsumer_CPP_Sync_APIv+0x118>
    } else if (threadNum < 1) {
    80002314:	03205c63          	blez	s2,8000234c <_Z29producerConsumer_CPP_Sync_APIv+0x12c>
    BufferCPP *buffer = new BufferCPP(n);
    80002318:	03800513          	li	a0,56
    8000231c:	00004097          	auipc	ra,0x4
    80002320:	820080e7          	jalr	-2016(ra) # 80005b3c <_Znwm>
    80002324:	00050a93          	mv	s5,a0
    80002328:	00048593          	mv	a1,s1
    8000232c:	fffff097          	auipc	ra,0xfffff
    80002330:	144080e7          	jalr	324(ra) # 80001470 <_ZN9BufferCPPC1Ei>
    80002334:	0300006f          	j	80002364 <_Z29producerConsumer_CPP_Sync_APIv+0x144>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80002338:	00007517          	auipc	a0,0x7
    8000233c:	d7850513          	addi	a0,a0,-648 # 800090b0 <CONSOLE_STATUS+0xa0>
    80002340:	00001097          	auipc	ra,0x1
    80002344:	a04080e7          	jalr	-1532(ra) # 80002d44 <_Z11printStringPKc>
        return;
    80002348:	0140006f          	j	8000235c <_Z29producerConsumer_CPP_Sync_APIv+0x13c>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    8000234c:	00007517          	auipc	a0,0x7
    80002350:	da450513          	addi	a0,a0,-604 # 800090f0 <CONSOLE_STATUS+0xe0>
    80002354:	00001097          	auipc	ra,0x1
    80002358:	9f0080e7          	jalr	-1552(ra) # 80002d44 <_Z11printStringPKc>
        return;
    8000235c:	000b8113          	mv	sp,s7
    80002360:	2380006f          	j	80002598 <_Z29producerConsumer_CPP_Sync_APIv+0x378>
    waitForAll = new Semaphore(0);
    80002364:	01000513          	li	a0,16
    80002368:	00003097          	auipc	ra,0x3
    8000236c:	7d4080e7          	jalr	2004(ra) # 80005b3c <_Znwm>
    80002370:	00050493          	mv	s1,a0
    80002374:	00000593          	li	a1,0
    80002378:	00004097          	auipc	ra,0x4
    8000237c:	9c4080e7          	jalr	-1596(ra) # 80005d3c <_ZN9SemaphoreC1Ei>
    80002380:	00009797          	auipc	a5,0x9
    80002384:	3297b423          	sd	s1,808(a5) # 8000b6a8 <_ZL10waitForAll>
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
    800023dc:	00003097          	auipc	ra,0x3
    800023e0:	760080e7          	jalr	1888(ra) # 80005b3c <_Znwm>
    800023e4:	00050b13          	mv	s6,a0
    800023e8:	012c0c33          	add	s8,s8,s2
    800023ec:	003c1c13          	slli	s8,s8,0x3
    800023f0:	018a0c33          	add	s8,s4,s8
    ConsumerSync(thread_data* _td):Thread(), td(_td) {}
    800023f4:	00004097          	auipc	ra,0x4
    800023f8:	898080e7          	jalr	-1896(ra) # 80005c8c <_ZN6ThreadC1Ev>
    800023fc:	00007797          	auipc	a5,0x7
    80002400:	dfc78793          	addi	a5,a5,-516 # 800091f8 <_ZTV12ConsumerSync+0x10>
    80002404:	00fb3023          	sd	a5,0(s6)
    80002408:	038b3023          	sd	s8,32(s6)
    consumerThread->start();
    8000240c:	000b0513          	mv	a0,s6
    80002410:	00004097          	auipc	ra,0x4
    80002414:	8b4080e7          	jalr	-1868(ra) # 80005cc4 <_ZN6Thread5startEv>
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
    8000244c:	87c080e7          	jalr	-1924(ra) # 80005cc4 <_ZN6Thread5startEv>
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
    80002474:	23873703          	ld	a4,568(a4) # 8000b6a8 <_ZL10waitForAll>
    80002478:	00e7b823          	sd	a4,16(a5)
        if(i>0) {
    8000247c:	02905863          	blez	s1,800024ac <_Z29producerConsumer_CPP_Sync_APIv+0x28c>
            threads[i] = new ProducerSync(data+i);
    80002480:	02800513          	li	a0,40
    80002484:	00003097          	auipc	ra,0x3
    80002488:	6b8080e7          	jalr	1720(ra) # 80005b3c <_Znwm>
    8000248c:	00050c93          	mv	s9,a0
    80002490:	00149c13          	slli	s8,s1,0x1
    80002494:	009c0c33          	add	s8,s8,s1
    80002498:	003c1c13          	slli	s8,s8,0x3
    8000249c:	018a0c33          	add	s8,s4,s8
    ProducerSync(thread_data* _td):Thread(), td(_td) {}
    800024a0:	00003097          	auipc	ra,0x3
    800024a4:	7ec080e7          	jalr	2028(ra) # 80005c8c <_ZN6ThreadC1Ev>
    800024a8:	f79ff06f          	j	80002420 <_Z29producerConsumer_CPP_Sync_APIv+0x200>
            threads[i] = new ProducerKeyboard(data+i);
    800024ac:	02800513          	li	a0,40
    800024b0:	00003097          	auipc	ra,0x3
    800024b4:	68c080e7          	jalr	1676(ra) # 80005b3c <_Znwm>
    800024b8:	00050c93          	mv	s9,a0
    800024bc:	00149c13          	slli	s8,s1,0x1
    800024c0:	009c0c33          	add	s8,s8,s1
    800024c4:	003c1c13          	slli	s8,s8,0x3
    800024c8:	018a0c33          	add	s8,s4,s8
    ProducerKeyboard(thread_data* _td):Thread(), td(_td) {}
    800024cc:	00003097          	auipc	ra,0x3
    800024d0:	7c0080e7          	jalr	1984(ra) # 80005c8c <_ZN6ThreadC1Ev>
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
    800024f8:	804080e7          	jalr	-2044(ra) # 80005cf8 <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    800024fc:	00000493          	li	s1,0
    80002500:	0180006f          	j	80002518 <_Z29producerConsumer_CPP_Sync_APIv+0x2f8>
        waitForAll->wait();
    80002504:	00009517          	auipc	a0,0x9
    80002508:	1a453503          	ld	a0,420(a0) # 8000b6a8 <_ZL10waitForAll>
    8000250c:	00004097          	auipc	ra,0x4
    80002510:	868080e7          	jalr	-1944(ra) # 80005d74 <_ZN9Semaphore4waitEv>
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
    80002564:	14853503          	ld	a0,328(a0) # 8000b6a8 <_ZL10waitForAll>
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
    80002590:	600080e7          	jalr	1536(ra) # 80005b8c <_ZdlPv>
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
    800025dc:	5b4080e7          	jalr	1460(ra) # 80005b8c <_ZdlPv>
    800025e0:	00048513          	mv	a0,s1
    800025e4:	0000a097          	auipc	ra,0xa
    800025e8:	244080e7          	jalr	580(ra) # 8000c828 <_Unwind_Resume>
    waitForAll = new Semaphore(0);
    800025ec:	00050913          	mv	s2,a0
    800025f0:	00048513          	mv	a0,s1
    800025f4:	00003097          	auipc	ra,0x3
    800025f8:	598080e7          	jalr	1432(ra) # 80005b8c <_ZdlPv>
    800025fc:	00090513          	mv	a0,s2
    80002600:	0000a097          	auipc	ra,0xa
    80002604:	228080e7          	jalr	552(ra) # 8000c828 <_Unwind_Resume>
    consumerThread = new ConsumerSync(data+threadNum);
    80002608:	00050493          	mv	s1,a0
    8000260c:	000b0513          	mv	a0,s6
    80002610:	00003097          	auipc	ra,0x3
    80002614:	57c080e7          	jalr	1404(ra) # 80005b8c <_ZdlPv>
    80002618:	00048513          	mv	a0,s1
    8000261c:	0000a097          	auipc	ra,0xa
    80002620:	20c080e7          	jalr	524(ra) # 8000c828 <_Unwind_Resume>
            threads[i] = new ProducerSync(data+i);
    80002624:	00050493          	mv	s1,a0
    80002628:	000c8513          	mv	a0,s9
    8000262c:	00003097          	auipc	ra,0x3
    80002630:	560080e7          	jalr	1376(ra) # 80005b8c <_ZdlPv>
    80002634:	00048513          	mv	a0,s1
    80002638:	0000a097          	auipc	ra,0xa
    8000263c:	1f0080e7          	jalr	496(ra) # 8000c828 <_Unwind_Resume>
            threads[i] = new ProducerKeyboard(data+i);
    80002640:	00050493          	mv	s1,a0
    80002644:	000c8513          	mv	a0,s9
    80002648:	00003097          	auipc	ra,0x3
    8000264c:	544080e7          	jalr	1348(ra) # 80005b8c <_ZdlPv>
    80002650:	00048513          	mv	a0,s1
    80002654:	0000a097          	auipc	ra,0xa
    80002658:	1d4080e7          	jalr	468(ra) # 8000c828 <_Unwind_Resume>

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
    8000267c:	43c080e7          	jalr	1084(ra) # 80005ab4 <_ZN6ThreadD1Ev>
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
    800026b8:	400080e7          	jalr	1024(ra) # 80005ab4 <_ZN6ThreadD1Ev>
    800026bc:	00048513          	mv	a0,s1
    800026c0:	00003097          	auipc	ra,0x3
    800026c4:	4cc080e7          	jalr	1228(ra) # 80005b8c <_ZdlPv>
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
    800026fc:	3bc080e7          	jalr	956(ra) # 80005ab4 <_ZN6ThreadD1Ev>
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
    80002738:	380080e7          	jalr	896(ra) # 80005ab4 <_ZN6ThreadD1Ev>
    8000273c:	00048513          	mv	a0,s1
    80002740:	00003097          	auipc	ra,0x3
    80002744:	44c080e7          	jalr	1100(ra) # 80005b8c <_ZdlPv>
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
    8000277c:	33c080e7          	jalr	828(ra) # 80005ab4 <_ZN6ThreadD1Ev>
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
    800027b8:	300080e7          	jalr	768(ra) # 80005ab4 <_ZN6ThreadD1Ev>
    800027bc:	00048513          	mv	a0,s1
    800027c0:	00003097          	auipc	ra,0x3
    800027c4:	3cc080e7          	jalr	972(ra) # 80005b8c <_ZdlPv>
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
    80002884:	1b4080e7          	jalr	436(ra) # 80005a34 <_Z4getcv>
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
    800028c4:	070080e7          	jalr	112(ra) # 80005930 <_Z15thread_dispatchv>
    800028c8:	fb9ff06f          	j	80002880 <_ZL16producerKeyboardPv+0x20>
        }
    }

    threadEnd = 1;
    800028cc:	00100793          	li	a5,1
    800028d0:	00009717          	auipc	a4,0x9
    800028d4:	def72023          	sw	a5,-544(a4) # 8000b6b0 <_ZL9threadEnd>
    data->buffer->put('!');
    800028d8:	02100593          	li	a1,33
    800028dc:	0084b503          	ld	a0,8(s1)
    800028e0:	fffff097          	auipc	ra,0xfffff
    800028e4:	90c080e7          	jalr	-1780(ra) # 800011ec <_ZN6Buffer3putEi>

    sem_signal(data->wait);
    800028e8:	0104b503          	ld	a0,16(s1)
    800028ec:	00003097          	auipc	ra,0x3
    800028f0:	0fc080e7          	jalr	252(ra) # 800059e8 <_Z10sem_signalP4_sem>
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
    80002930:	d847a783          	lw	a5,-636(a5) # 8000b6b0 <_ZL9threadEnd>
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
    80002970:	fc4080e7          	jalr	-60(ra) # 80005930 <_Z15thread_dispatchv>
    80002974:	fb9ff06f          	j	8000292c <_ZL8producerPv+0x20>
        }
    }

    sem_signal(data->wait);
    80002978:	0104b503          	ld	a0,16(s1)
    8000297c:	00003097          	auipc	ra,0x3
    80002980:	06c080e7          	jalr	108(ra) # 800059e8 <_Z10sem_signalP4_sem>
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
    800029c4:	cf07a783          	lw	a5,-784(a5) # 8000b6b0 <_ZL9threadEnd>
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
    800029e8:	07c080e7          	jalr	124(ra) # 80005a60 <_Z4putcc>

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
    80002a14:	050080e7          	jalr	80(ra) # 80005a60 <_Z4putcc>
    80002a18:	fa9ff06f          	j	800029c0 <_ZL8consumerPv+0x24>
            thread_dispatch();
    80002a1c:	00003097          	auipc	ra,0x3
    80002a20:	f14080e7          	jalr	-236(ra) # 80005930 <_Z15thread_dispatchv>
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
    80002a3c:	028080e7          	jalr	40(ra) # 80005a60 <_Z4putcc>
    while (data->buffer->getCnt() > 0) {
    80002a40:	00893503          	ld	a0,8(s2)
    80002a44:	fffff097          	auipc	ra,0xfffff
    80002a48:	8c4080e7          	jalr	-1852(ra) # 80001308 <_ZN6Buffer6getCntEv>
    80002a4c:	fca04ee3          	bgtz	a0,80002a28 <_ZL8consumerPv+0x8c>
    }

    sem_signal(data->wait);
    80002a50:	01093503          	ld	a0,16(s2)
    80002a54:	00003097          	auipc	ra,0x3
    80002a58:	f94080e7          	jalr	-108(ra) # 800059e8 <_Z10sem_signalP4_sem>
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
    80002ab0:	298080e7          	jalr	664(ra) # 80002d44 <_Z11printStringPKc>
    getString(input, 30);
    80002ab4:	01e00593          	li	a1,30
    80002ab8:	fa040513          	addi	a0,s0,-96
    80002abc:	00000097          	auipc	ra,0x0
    80002ac0:	310080e7          	jalr	784(ra) # 80002dcc <_Z9getStringPci>
    threadNum = stringToInt(input);
    80002ac4:	fa040513          	addi	a0,s0,-96
    80002ac8:	00000097          	auipc	ra,0x0
    80002acc:	3dc080e7          	jalr	988(ra) # 80002ea4 <_Z11stringToIntPKc>
    80002ad0:	00050913          	mv	s2,a0
    printString("Unesite velicinu bafera?\n");
    80002ad4:	00006517          	auipc	a0,0x6
    80002ad8:	58450513          	addi	a0,a0,1412 # 80009058 <CONSOLE_STATUS+0x48>
    80002adc:	00000097          	auipc	ra,0x0
    80002ae0:	268080e7          	jalr	616(ra) # 80002d44 <_Z11printStringPKc>
    getString(input, 30);
    80002ae4:	01e00593          	li	a1,30
    80002ae8:	fa040513          	addi	a0,s0,-96
    80002aec:	00000097          	auipc	ra,0x0
    80002af0:	2e0080e7          	jalr	736(ra) # 80002dcc <_Z9getStringPci>
    n = stringToInt(input);
    80002af4:	fa040513          	addi	a0,s0,-96
    80002af8:	00000097          	auipc	ra,0x0
    80002afc:	3ac080e7          	jalr	940(ra) # 80002ea4 <_Z11stringToIntPKc>
    80002b00:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca "); printInt(threadNum);
    80002b04:	00006517          	auipc	a0,0x6
    80002b08:	57450513          	addi	a0,a0,1396 # 80009078 <CONSOLE_STATUS+0x68>
    80002b0c:	00000097          	auipc	ra,0x0
    80002b10:	238080e7          	jalr	568(ra) # 80002d44 <_Z11printStringPKc>
    80002b14:	00000613          	li	a2,0
    80002b18:	00a00593          	li	a1,10
    80002b1c:	00090513          	mv	a0,s2
    80002b20:	00000097          	auipc	ra,0x0
    80002b24:	3d4080e7          	jalr	980(ra) # 80002ef4 <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    80002b28:	00006517          	auipc	a0,0x6
    80002b2c:	56850513          	addi	a0,a0,1384 # 80009090 <CONSOLE_STATUS+0x80>
    80002b30:	00000097          	auipc	ra,0x0
    80002b34:	214080e7          	jalr	532(ra) # 80002d44 <_Z11printStringPKc>
    80002b38:	00000613          	li	a2,0
    80002b3c:	00a00593          	li	a1,10
    80002b40:	00048513          	mv	a0,s1
    80002b44:	00000097          	auipc	ra,0x0
    80002b48:	3b0080e7          	jalr	944(ra) # 80002ef4 <_Z8printIntiii>
    printString(".\n");
    80002b4c:	00006517          	auipc	a0,0x6
    80002b50:	55c50513          	addi	a0,a0,1372 # 800090a8 <CONSOLE_STATUS+0x98>
    80002b54:	00000097          	auipc	ra,0x0
    80002b58:	1f0080e7          	jalr	496(ra) # 80002d44 <_Z11printStringPKc>
    if(threadNum > n) {
    80002b5c:	0324c463          	blt	s1,s2,80002b84 <_Z22producerConsumer_C_APIv+0x10c>
    } else if (threadNum < 1) {
    80002b60:	03205c63          	blez	s2,80002b98 <_Z22producerConsumer_C_APIv+0x120>
    Buffer *buffer = new Buffer(n);
    80002b64:	03800513          	li	a0,56
    80002b68:	00003097          	auipc	ra,0x3
    80002b6c:	fd4080e7          	jalr	-44(ra) # 80005b3c <_Znwm>
    80002b70:	00050a13          	mv	s4,a0
    80002b74:	00048593          	mv	a1,s1
    80002b78:	ffffe097          	auipc	ra,0xffffe
    80002b7c:	5d8080e7          	jalr	1496(ra) # 80001150 <_ZN6BufferC1Ei>
    80002b80:	0300006f          	j	80002bb0 <_Z22producerConsumer_C_APIv+0x138>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80002b84:	00006517          	auipc	a0,0x6
    80002b88:	52c50513          	addi	a0,a0,1324 # 800090b0 <CONSOLE_STATUS+0xa0>
    80002b8c:	00000097          	auipc	ra,0x0
    80002b90:	1b8080e7          	jalr	440(ra) # 80002d44 <_Z11printStringPKc>
        return;
    80002b94:	0140006f          	j	80002ba8 <_Z22producerConsumer_C_APIv+0x130>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80002b98:	00006517          	auipc	a0,0x6
    80002b9c:	55850513          	addi	a0,a0,1368 # 800090f0 <CONSOLE_STATUS+0xe0>
    80002ba0:	00000097          	auipc	ra,0x0
    80002ba4:	1a4080e7          	jalr	420(ra) # 80002d44 <_Z11printStringPKc>
        return;
    80002ba8:	000b0113          	mv	sp,s6
    80002bac:	1500006f          	j	80002cfc <_Z22producerConsumer_C_APIv+0x284>
    sem_open(&waitForAll, 0);
    80002bb0:	00000593          	li	a1,0
    80002bb4:	00009517          	auipc	a0,0x9
    80002bb8:	b0450513          	addi	a0,a0,-1276 # 8000b6b8 <_ZL10waitForAll>
    80002bbc:	00003097          	auipc	ra,0x3
    80002bc0:	d98080e7          	jalr	-616(ra) # 80005954 <_Z8sem_openPP4_semj>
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
    80002c14:	aa873703          	ld	a4,-1368(a4) # 8000b6b8 <_ZL10waitForAll>
    80002c18:	00e7b823          	sd	a4,16(a5)
    thread_create(&consumerThread, consumer, data + threadNum);
    80002c1c:	00078613          	mv	a2,a5
    80002c20:	00000597          	auipc	a1,0x0
    80002c24:	d7c58593          	addi	a1,a1,-644 # 8000299c <_ZL8consumerPv>
    80002c28:	f9840513          	addi	a0,s0,-104
    80002c2c:	00003097          	auipc	ra,0x3
    80002c30:	c58080e7          	jalr	-936(ra) # 80005884 <_Z13thread_createPP7_threadPFvPvES2_>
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
    80002c58:	c30080e7          	jalr	-976(ra) # 80005884 <_Z13thread_createPP7_threadPFvPvES2_>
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
    80002c80:	a3c73703          	ld	a4,-1476(a4) # 8000b6b8 <_ZL10waitForAll>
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
    80002ca8:	c8c080e7          	jalr	-884(ra) # 80005930 <_Z15thread_dispatchv>
    for (int i = 0; i <= threadNum; i++) {
    80002cac:	00000493          	li	s1,0
    80002cb0:	0180006f          	j	80002cc8 <_Z22producerConsumer_C_APIv+0x250>
        sem_wait(waitForAll);
    80002cb4:	00009517          	auipc	a0,0x9
    80002cb8:	a0453503          	ld	a0,-1532(a0) # 8000b6b8 <_ZL10waitForAll>
    80002cbc:	00003097          	auipc	ra,0x3
    80002cc0:	cfc080e7          	jalr	-772(ra) # 800059b8 <_Z8sem_waitP4_sem>
    for (int i = 0; i <= threadNum; i++) {
    80002cc4:	0014849b          	addiw	s1,s1,1
    80002cc8:	fe9956e3          	bge	s2,s1,80002cb4 <_Z22producerConsumer_C_APIv+0x23c>
    sem_close(waitForAll);
    80002ccc:	00009517          	auipc	a0,0x9
    80002cd0:	9ec53503          	ld	a0,-1556(a0) # 8000b6b8 <_ZL10waitForAll>
    80002cd4:	00003097          	auipc	ra,0x3
    80002cd8:	cb4080e7          	jalr	-844(ra) # 80005988 <_Z9sem_closeP4_sem>
    delete buffer;
    80002cdc:	000a0e63          	beqz	s4,80002cf8 <_Z22producerConsumer_C_APIv+0x280>
    80002ce0:	000a0513          	mv	a0,s4
    80002ce4:	ffffe097          	auipc	ra,0xffffe
    80002ce8:	6ac080e7          	jalr	1708(ra) # 80001390 <_ZN6BufferD1Ev>
    80002cec:	000a0513          	mv	a0,s4
    80002cf0:	00003097          	auipc	ra,0x3
    80002cf4:	e9c080e7          	jalr	-356(ra) # 80005b8c <_ZdlPv>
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
    80002d34:	e5c080e7          	jalr	-420(ra) # 80005b8c <_ZdlPv>
    80002d38:	00048513          	mv	a0,s1
    80002d3c:	0000a097          	auipc	ra,0xa
    80002d40:	aec080e7          	jalr	-1300(ra) # 8000c828 <_Unwind_Resume>

0000000080002d44 <_Z11printStringPKc>:

#define LOCK() while(copy_and_swap(lockPrint, 0, 1)) thread_dispatch()
#define UNLOCK() while(copy_and_swap(lockPrint, 1, 0))

void printString(char const *string)
{
    80002d44:	fe010113          	addi	sp,sp,-32
    80002d48:	00113c23          	sd	ra,24(sp)
    80002d4c:	00813823          	sd	s0,16(sp)
    80002d50:	00913423          	sd	s1,8(sp)
    80002d54:	02010413          	addi	s0,sp,32
    80002d58:	00050493          	mv	s1,a0
    80002d5c:	00c0006f          	j	80002d68 <_Z11printStringPKc+0x24>
    LOCK();
    80002d60:	00003097          	auipc	ra,0x3
    80002d64:	bd0080e7          	jalr	-1072(ra) # 80005930 <_Z15thread_dispatchv>
    80002d68:	00100613          	li	a2,1
    80002d6c:	00000593          	li	a1,0
    80002d70:	00009517          	auipc	a0,0x9
    80002d74:	95050513          	addi	a0,a0,-1712 # 8000b6c0 <lockPrint>
    80002d78:	ffffe097          	auipc	ra,0xffffe
    80002d7c:	29c080e7          	jalr	668(ra) # 80001014 <copy_and_swap>
    80002d80:	fe0510e3          	bnez	a0,80002d60 <_Z11printStringPKc+0x1c>
    80002d84:	0100006f          	j	80002d94 <_Z11printStringPKc+0x50>
    while (*string != '\0')
    {
        putc(*string);
    80002d88:	00003097          	auipc	ra,0x3
    80002d8c:	cd8080e7          	jalr	-808(ra) # 80005a60 <_Z4putcc>
        string++;
    80002d90:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    80002d94:	0004c503          	lbu	a0,0(s1)
    80002d98:	fe0518e3          	bnez	a0,80002d88 <_Z11printStringPKc+0x44>
    }
    UNLOCK();
    80002d9c:	00000613          	li	a2,0
    80002da0:	00100593          	li	a1,1
    80002da4:	00009517          	auipc	a0,0x9
    80002da8:	91c50513          	addi	a0,a0,-1764 # 8000b6c0 <lockPrint>
    80002dac:	ffffe097          	auipc	ra,0xffffe
    80002db0:	268080e7          	jalr	616(ra) # 80001014 <copy_and_swap>
    80002db4:	fe0514e3          	bnez	a0,80002d9c <_Z11printStringPKc+0x58>
}
    80002db8:	01813083          	ld	ra,24(sp)
    80002dbc:	01013403          	ld	s0,16(sp)
    80002dc0:	00813483          	ld	s1,8(sp)
    80002dc4:	02010113          	addi	sp,sp,32
    80002dc8:	00008067          	ret

0000000080002dcc <_Z9getStringPci>:

char* getString(char *buf, int max) {
    80002dcc:	fd010113          	addi	sp,sp,-48
    80002dd0:	02113423          	sd	ra,40(sp)
    80002dd4:	02813023          	sd	s0,32(sp)
    80002dd8:	00913c23          	sd	s1,24(sp)
    80002ddc:	01213823          	sd	s2,16(sp)
    80002de0:	01313423          	sd	s3,8(sp)
    80002de4:	01413023          	sd	s4,0(sp)
    80002de8:	03010413          	addi	s0,sp,48
    80002dec:	00050993          	mv	s3,a0
    80002df0:	00058a13          	mv	s4,a1
    LOCK();
    80002df4:	00100613          	li	a2,1
    80002df8:	00000593          	li	a1,0
    80002dfc:	00009517          	auipc	a0,0x9
    80002e00:	8c450513          	addi	a0,a0,-1852 # 8000b6c0 <lockPrint>
    80002e04:	ffffe097          	auipc	ra,0xffffe
    80002e08:	210080e7          	jalr	528(ra) # 80001014 <copy_and_swap>
    80002e0c:	00050863          	beqz	a0,80002e1c <_Z9getStringPci+0x50>
    80002e10:	00003097          	auipc	ra,0x3
    80002e14:	b20080e7          	jalr	-1248(ra) # 80005930 <_Z15thread_dispatchv>
    80002e18:	fddff06f          	j	80002df4 <_Z9getStringPci+0x28>
    int i, cc;
    char c;

    for(i=0; i+1 < max; ){
    80002e1c:	00000913          	li	s2,0
    80002e20:	00090493          	mv	s1,s2
    80002e24:	0019091b          	addiw	s2,s2,1
    80002e28:	03495a63          	bge	s2,s4,80002e5c <_Z9getStringPci+0x90>
        cc = getc();
    80002e2c:	00003097          	auipc	ra,0x3
    80002e30:	c08080e7          	jalr	-1016(ra) # 80005a34 <_Z4getcv>
        if(cc < 1)
    80002e34:	02050463          	beqz	a0,80002e5c <_Z9getStringPci+0x90>
            break;
        c = cc;
        buf[i++] = c;
    80002e38:	009984b3          	add	s1,s3,s1
    80002e3c:	00a48023          	sb	a0,0(s1)
        if(c == '\n' || c == '\r')
    80002e40:	00a00793          	li	a5,10
    80002e44:	00f50a63          	beq	a0,a5,80002e58 <_Z9getStringPci+0x8c>
    80002e48:	00d00793          	li	a5,13
    80002e4c:	fcf51ae3          	bne	a0,a5,80002e20 <_Z9getStringPci+0x54>
        buf[i++] = c;
    80002e50:	00090493          	mv	s1,s2
    80002e54:	0080006f          	j	80002e5c <_Z9getStringPci+0x90>
    80002e58:	00090493          	mv	s1,s2
            break;
    }
    buf[i] = '\0';
    80002e5c:	009984b3          	add	s1,s3,s1
    80002e60:	00048023          	sb	zero,0(s1)

    UNLOCK();
    80002e64:	00000613          	li	a2,0
    80002e68:	00100593          	li	a1,1
    80002e6c:	00009517          	auipc	a0,0x9
    80002e70:	85450513          	addi	a0,a0,-1964 # 8000b6c0 <lockPrint>
    80002e74:	ffffe097          	auipc	ra,0xffffe
    80002e78:	1a0080e7          	jalr	416(ra) # 80001014 <copy_and_swap>
    80002e7c:	fe0514e3          	bnez	a0,80002e64 <_Z9getStringPci+0x98>
    return buf;
}
    80002e80:	00098513          	mv	a0,s3
    80002e84:	02813083          	ld	ra,40(sp)
    80002e88:	02013403          	ld	s0,32(sp)
    80002e8c:	01813483          	ld	s1,24(sp)
    80002e90:	01013903          	ld	s2,16(sp)
    80002e94:	00813983          	ld	s3,8(sp)
    80002e98:	00013a03          	ld	s4,0(sp)
    80002e9c:	03010113          	addi	sp,sp,48
    80002ea0:	00008067          	ret

0000000080002ea4 <_Z11stringToIntPKc>:

int stringToInt(const char *s) {
    80002ea4:	ff010113          	addi	sp,sp,-16
    80002ea8:	00813423          	sd	s0,8(sp)
    80002eac:	01010413          	addi	s0,sp,16
    80002eb0:	00050693          	mv	a3,a0
    int n;

    n = 0;
    80002eb4:	00000513          	li	a0,0
    80002eb8:	01c0006f          	j	80002ed4 <_Z11stringToIntPKc+0x30>
    while ('0' <= *s && *s <= '9')
        n = n * 10 + *s++ - '0';
    80002ebc:	0025179b          	slliw	a5,a0,0x2
    80002ec0:	00a787bb          	addw	a5,a5,a0
    80002ec4:	0017979b          	slliw	a5,a5,0x1
    80002ec8:	00168693          	addi	a3,a3,1
    80002ecc:	00c787bb          	addw	a5,a5,a2
    80002ed0:	fd07851b          	addiw	a0,a5,-48
    while ('0' <= *s && *s <= '9')
    80002ed4:	0006c603          	lbu	a2,0(a3)
    80002ed8:	fd06071b          	addiw	a4,a2,-48
    80002edc:	0ff77713          	andi	a4,a4,255
    80002ee0:	00900793          	li	a5,9
    80002ee4:	fce7fce3          	bgeu	a5,a4,80002ebc <_Z11stringToIntPKc+0x18>
    return n;
}
    80002ee8:	00813403          	ld	s0,8(sp)
    80002eec:	01010113          	addi	sp,sp,16
    80002ef0:	00008067          	ret

0000000080002ef4 <_Z8printIntiii>:

char digits[] = "0123456789ABCDEF";

void printInt(int xx, int base, int sgn)
{
    80002ef4:	fc010113          	addi	sp,sp,-64
    80002ef8:	02113c23          	sd	ra,56(sp)
    80002efc:	02813823          	sd	s0,48(sp)
    80002f00:	02913423          	sd	s1,40(sp)
    80002f04:	03213023          	sd	s2,32(sp)
    80002f08:	01313c23          	sd	s3,24(sp)
    80002f0c:	04010413          	addi	s0,sp,64
    80002f10:	00050493          	mv	s1,a0
    80002f14:	00058913          	mv	s2,a1
    80002f18:	00060993          	mv	s3,a2
    80002f1c:	00c0006f          	j	80002f28 <_Z8printIntiii+0x34>
    LOCK();
    80002f20:	00003097          	auipc	ra,0x3
    80002f24:	a10080e7          	jalr	-1520(ra) # 80005930 <_Z15thread_dispatchv>
    80002f28:	00100613          	li	a2,1
    80002f2c:	00000593          	li	a1,0
    80002f30:	00008517          	auipc	a0,0x8
    80002f34:	79050513          	addi	a0,a0,1936 # 8000b6c0 <lockPrint>
    80002f38:	ffffe097          	auipc	ra,0xffffe
    80002f3c:	0dc080e7          	jalr	220(ra) # 80001014 <copy_and_swap>
    80002f40:	fe0510e3          	bnez	a0,80002f20 <_Z8printIntiii+0x2c>
    char buf[16];
    int i, neg;
    uint x;

    neg = 0;
    if(sgn && xx < 0){
    80002f44:	00098463          	beqz	s3,80002f4c <_Z8printIntiii+0x58>
    80002f48:	0604c663          	bltz	s1,80002fb4 <_Z8printIntiii+0xc0>
        neg = 1;
        x = -xx;
    } else {
        x = xx;
    80002f4c:	0004851b          	sext.w	a0,s1
    neg = 0;
    80002f50:	00000593          	li	a1,0
    }

    i = 0;
    80002f54:	00000493          	li	s1,0
    do{
        buf[i++] = digits[x % base];
    80002f58:	0009079b          	sext.w	a5,s2
    80002f5c:	0325773b          	remuw	a4,a0,s2
    80002f60:	00048613          	mv	a2,s1
    80002f64:	0014849b          	addiw	s1,s1,1
    80002f68:	02071693          	slli	a3,a4,0x20
    80002f6c:	0206d693          	srli	a3,a3,0x20
    80002f70:	00008717          	auipc	a4,0x8
    80002f74:	41070713          	addi	a4,a4,1040 # 8000b380 <digits>
    80002f78:	00d70733          	add	a4,a4,a3
    80002f7c:	00074683          	lbu	a3,0(a4)
    80002f80:	fd040713          	addi	a4,s0,-48
    80002f84:	00c70733          	add	a4,a4,a2
    80002f88:	fed70823          	sb	a3,-16(a4)
    }while((x /= base) != 0);
    80002f8c:	0005071b          	sext.w	a4,a0
    80002f90:	0325553b          	divuw	a0,a0,s2
    80002f94:	fcf772e3          	bgeu	a4,a5,80002f58 <_Z8printIntiii+0x64>
    if(neg)
    80002f98:	02058e63          	beqz	a1,80002fd4 <_Z8printIntiii+0xe0>
        buf[i++] = '-';
    80002f9c:	fd040793          	addi	a5,s0,-48
    80002fa0:	009784b3          	add	s1,a5,s1
    80002fa4:	02d00793          	li	a5,45
    80002fa8:	fef48823          	sb	a5,-16(s1)
    80002fac:	0026049b          	addiw	s1,a2,2
    80002fb0:	0240006f          	j	80002fd4 <_Z8printIntiii+0xe0>
        x = -xx;
    80002fb4:	4090053b          	negw	a0,s1
        neg = 1;
    80002fb8:	00100593          	li	a1,1
        x = -xx;
    80002fbc:	f99ff06f          	j	80002f54 <_Z8printIntiii+0x60>

    while(--i >= 0)
        putc(buf[i]);
    80002fc0:	fd040793          	addi	a5,s0,-48
    80002fc4:	009787b3          	add	a5,a5,s1
    80002fc8:	ff07c503          	lbu	a0,-16(a5)
    80002fcc:	00003097          	auipc	ra,0x3
    80002fd0:	a94080e7          	jalr	-1388(ra) # 80005a60 <_Z4putcc>
    while(--i >= 0)
    80002fd4:	fff4849b          	addiw	s1,s1,-1
    80002fd8:	fe04d4e3          	bgez	s1,80002fc0 <_Z8printIntiii+0xcc>

    UNLOCK();
    80002fdc:	00000613          	li	a2,0
    80002fe0:	00100593          	li	a1,1
    80002fe4:	00008517          	auipc	a0,0x8
    80002fe8:	6dc50513          	addi	a0,a0,1756 # 8000b6c0 <lockPrint>
    80002fec:	ffffe097          	auipc	ra,0xffffe
    80002ff0:	028080e7          	jalr	40(ra) # 80001014 <copy_and_swap>
    80002ff4:	fe0514e3          	bnez	a0,80002fdc <_Z8printIntiii+0xe8>
    80002ff8:	03813083          	ld	ra,56(sp)
    80002ffc:	03013403          	ld	s0,48(sp)
    80003000:	02813483          	ld	s1,40(sp)
    80003004:	02013903          	ld	s2,32(sp)
    80003008:	01813983          	ld	s3,24(sp)
    8000300c:	04010113          	addi	sp,sp,64
    80003010:	00008067          	ret

0000000080003014 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80003014:	fe010113          	addi	sp,sp,-32
    80003018:	00113c23          	sd	ra,24(sp)
    8000301c:	00813823          	sd	s0,16(sp)
    80003020:	00913423          	sd	s1,8(sp)
    80003024:	01213023          	sd	s2,0(sp)
    80003028:	02010413          	addi	s0,sp,32
    8000302c:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80003030:	00100793          	li	a5,1
    80003034:	02a7f863          	bgeu	a5,a0,80003064 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80003038:	00a00793          	li	a5,10
    8000303c:	02f577b3          	remu	a5,a0,a5
    80003040:	02078e63          	beqz	a5,8000307c <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    80003044:	fff48513          	addi	a0,s1,-1
    80003048:	00000097          	auipc	ra,0x0
    8000304c:	fcc080e7          	jalr	-52(ra) # 80003014 <_ZL9fibonaccim>
    80003050:	00050913          	mv	s2,a0
    80003054:	ffe48513          	addi	a0,s1,-2
    80003058:	00000097          	auipc	ra,0x0
    8000305c:	fbc080e7          	jalr	-68(ra) # 80003014 <_ZL9fibonaccim>
    80003060:	00a90533          	add	a0,s2,a0
}
    80003064:	01813083          	ld	ra,24(sp)
    80003068:	01013403          	ld	s0,16(sp)
    8000306c:	00813483          	ld	s1,8(sp)
    80003070:	00013903          	ld	s2,0(sp)
    80003074:	02010113          	addi	sp,sp,32
    80003078:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    8000307c:	00003097          	auipc	ra,0x3
    80003080:	8b4080e7          	jalr	-1868(ra) # 80005930 <_Z15thread_dispatchv>
    80003084:	fc1ff06f          	j	80003044 <_ZL9fibonaccim+0x30>

0000000080003088 <_ZL11workerBodyDPv>:
    printString("A finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    80003088:	fe010113          	addi	sp,sp,-32
    8000308c:	00113c23          	sd	ra,24(sp)
    80003090:	00813823          	sd	s0,16(sp)
    80003094:	00913423          	sd	s1,8(sp)
    80003098:	01213023          	sd	s2,0(sp)
    8000309c:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    800030a0:	00a00493          	li	s1,10
    800030a4:	0400006f          	j	800030e4 <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    800030a8:	00006517          	auipc	a0,0x6
    800030ac:	16850513          	addi	a0,a0,360 # 80009210 <_ZTV12ConsumerSync+0x28>
    800030b0:	00000097          	auipc	ra,0x0
    800030b4:	c94080e7          	jalr	-876(ra) # 80002d44 <_Z11printStringPKc>
    800030b8:	00000613          	li	a2,0
    800030bc:	00a00593          	li	a1,10
    800030c0:	00048513          	mv	a0,s1
    800030c4:	00000097          	auipc	ra,0x0
    800030c8:	e30080e7          	jalr	-464(ra) # 80002ef4 <_Z8printIntiii>
    800030cc:	00006517          	auipc	a0,0x6
    800030d0:	44450513          	addi	a0,a0,1092 # 80009510 <_ZTV7WorkerD+0x168>
    800030d4:	00000097          	auipc	ra,0x0
    800030d8:	c70080e7          	jalr	-912(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 13; i++) {
    800030dc:	0014849b          	addiw	s1,s1,1
    800030e0:	0ff4f493          	andi	s1,s1,255
    800030e4:	00c00793          	li	a5,12
    800030e8:	fc97f0e3          	bgeu	a5,s1,800030a8 <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    800030ec:	00006517          	auipc	a0,0x6
    800030f0:	12c50513          	addi	a0,a0,300 # 80009218 <_ZTV12ConsumerSync+0x30>
    800030f4:	00000097          	auipc	ra,0x0
    800030f8:	c50080e7          	jalr	-944(ra) # 80002d44 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    800030fc:	00500313          	li	t1,5
    thread_dispatch();
    80003100:	00003097          	auipc	ra,0x3
    80003104:	830080e7          	jalr	-2000(ra) # 80005930 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    80003108:	01000513          	li	a0,16
    8000310c:	00000097          	auipc	ra,0x0
    80003110:	f08080e7          	jalr	-248(ra) # 80003014 <_ZL9fibonaccim>
    80003114:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80003118:	00006517          	auipc	a0,0x6
    8000311c:	11050513          	addi	a0,a0,272 # 80009228 <_ZTV12ConsumerSync+0x40>
    80003120:	00000097          	auipc	ra,0x0
    80003124:	c24080e7          	jalr	-988(ra) # 80002d44 <_Z11printStringPKc>
    80003128:	00000613          	li	a2,0
    8000312c:	00a00593          	li	a1,10
    80003130:	0009051b          	sext.w	a0,s2
    80003134:	00000097          	auipc	ra,0x0
    80003138:	dc0080e7          	jalr	-576(ra) # 80002ef4 <_Z8printIntiii>
    8000313c:	00006517          	auipc	a0,0x6
    80003140:	3d450513          	addi	a0,a0,980 # 80009510 <_ZTV7WorkerD+0x168>
    80003144:	00000097          	auipc	ra,0x0
    80003148:	c00080e7          	jalr	-1024(ra) # 80002d44 <_Z11printStringPKc>
    8000314c:	0400006f          	j	8000318c <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003150:	00006517          	auipc	a0,0x6
    80003154:	0c050513          	addi	a0,a0,192 # 80009210 <_ZTV12ConsumerSync+0x28>
    80003158:	00000097          	auipc	ra,0x0
    8000315c:	bec080e7          	jalr	-1044(ra) # 80002d44 <_Z11printStringPKc>
    80003160:	00000613          	li	a2,0
    80003164:	00a00593          	li	a1,10
    80003168:	00048513          	mv	a0,s1
    8000316c:	00000097          	auipc	ra,0x0
    80003170:	d88080e7          	jalr	-632(ra) # 80002ef4 <_Z8printIntiii>
    80003174:	00006517          	auipc	a0,0x6
    80003178:	39c50513          	addi	a0,a0,924 # 80009510 <_ZTV7WorkerD+0x168>
    8000317c:	00000097          	auipc	ra,0x0
    80003180:	bc8080e7          	jalr	-1080(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 16; i++) {
    80003184:	0014849b          	addiw	s1,s1,1
    80003188:	0ff4f493          	andi	s1,s1,255
    8000318c:	00f00793          	li	a5,15
    80003190:	fc97f0e3          	bgeu	a5,s1,80003150 <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    80003194:	00006517          	auipc	a0,0x6
    80003198:	0a450513          	addi	a0,a0,164 # 80009238 <_ZTV12ConsumerSync+0x50>
    8000319c:	00000097          	auipc	ra,0x0
    800031a0:	ba8080e7          	jalr	-1112(ra) # 80002d44 <_Z11printStringPKc>
    finishedD = true;
    800031a4:	00100793          	li	a5,1
    800031a8:	00008717          	auipc	a4,0x8
    800031ac:	52f70023          	sb	a5,1312(a4) # 8000b6c8 <_ZL9finishedD>
    thread_dispatch();
    800031b0:	00002097          	auipc	ra,0x2
    800031b4:	780080e7          	jalr	1920(ra) # 80005930 <_Z15thread_dispatchv>
}
    800031b8:	01813083          	ld	ra,24(sp)
    800031bc:	01013403          	ld	s0,16(sp)
    800031c0:	00813483          	ld	s1,8(sp)
    800031c4:	00013903          	ld	s2,0(sp)
    800031c8:	02010113          	addi	sp,sp,32
    800031cc:	00008067          	ret

00000000800031d0 <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    800031d0:	fe010113          	addi	sp,sp,-32
    800031d4:	00113c23          	sd	ra,24(sp)
    800031d8:	00813823          	sd	s0,16(sp)
    800031dc:	00913423          	sd	s1,8(sp)
    800031e0:	01213023          	sd	s2,0(sp)
    800031e4:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    800031e8:	00000493          	li	s1,0
    800031ec:	0400006f          	j	8000322c <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    800031f0:	00006517          	auipc	a0,0x6
    800031f4:	05850513          	addi	a0,a0,88 # 80009248 <_ZTV12ConsumerSync+0x60>
    800031f8:	00000097          	auipc	ra,0x0
    800031fc:	b4c080e7          	jalr	-1204(ra) # 80002d44 <_Z11printStringPKc>
    80003200:	00000613          	li	a2,0
    80003204:	00a00593          	li	a1,10
    80003208:	00048513          	mv	a0,s1
    8000320c:	00000097          	auipc	ra,0x0
    80003210:	ce8080e7          	jalr	-792(ra) # 80002ef4 <_Z8printIntiii>
    80003214:	00006517          	auipc	a0,0x6
    80003218:	2fc50513          	addi	a0,a0,764 # 80009510 <_ZTV7WorkerD+0x168>
    8000321c:	00000097          	auipc	ra,0x0
    80003220:	b28080e7          	jalr	-1240(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 3; i++) {
    80003224:	0014849b          	addiw	s1,s1,1
    80003228:	0ff4f493          	andi	s1,s1,255
    8000322c:	00200793          	li	a5,2
    80003230:	fc97f0e3          	bgeu	a5,s1,800031f0 <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    80003234:	00006517          	auipc	a0,0x6
    80003238:	01c50513          	addi	a0,a0,28 # 80009250 <_ZTV12ConsumerSync+0x68>
    8000323c:	00000097          	auipc	ra,0x0
    80003240:	b08080e7          	jalr	-1272(ra) # 80002d44 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80003244:	00700313          	li	t1,7
    thread_dispatch();
    80003248:	00002097          	auipc	ra,0x2
    8000324c:	6e8080e7          	jalr	1768(ra) # 80005930 <_Z15thread_dispatchv>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80003250:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    80003254:	00006517          	auipc	a0,0x6
    80003258:	00c50513          	addi	a0,a0,12 # 80009260 <_ZTV12ConsumerSync+0x78>
    8000325c:	00000097          	auipc	ra,0x0
    80003260:	ae8080e7          	jalr	-1304(ra) # 80002d44 <_Z11printStringPKc>
    80003264:	00000613          	li	a2,0
    80003268:	00a00593          	li	a1,10
    8000326c:	0009051b          	sext.w	a0,s2
    80003270:	00000097          	auipc	ra,0x0
    80003274:	c84080e7          	jalr	-892(ra) # 80002ef4 <_Z8printIntiii>
    80003278:	00006517          	auipc	a0,0x6
    8000327c:	29850513          	addi	a0,a0,664 # 80009510 <_ZTV7WorkerD+0x168>
    80003280:	00000097          	auipc	ra,0x0
    80003284:	ac4080e7          	jalr	-1340(ra) # 80002d44 <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    80003288:	00c00513          	li	a0,12
    8000328c:	00000097          	auipc	ra,0x0
    80003290:	d88080e7          	jalr	-632(ra) # 80003014 <_ZL9fibonaccim>
    80003294:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80003298:	00006517          	auipc	a0,0x6
    8000329c:	fd050513          	addi	a0,a0,-48 # 80009268 <_ZTV12ConsumerSync+0x80>
    800032a0:	00000097          	auipc	ra,0x0
    800032a4:	aa4080e7          	jalr	-1372(ra) # 80002d44 <_Z11printStringPKc>
    800032a8:	00000613          	li	a2,0
    800032ac:	00a00593          	li	a1,10
    800032b0:	0009051b          	sext.w	a0,s2
    800032b4:	00000097          	auipc	ra,0x0
    800032b8:	c40080e7          	jalr	-960(ra) # 80002ef4 <_Z8printIntiii>
    800032bc:	00006517          	auipc	a0,0x6
    800032c0:	25450513          	addi	a0,a0,596 # 80009510 <_ZTV7WorkerD+0x168>
    800032c4:	00000097          	auipc	ra,0x0
    800032c8:	a80080e7          	jalr	-1408(ra) # 80002d44 <_Z11printStringPKc>
    800032cc:	0400006f          	j	8000330c <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    800032d0:	00006517          	auipc	a0,0x6
    800032d4:	f7850513          	addi	a0,a0,-136 # 80009248 <_ZTV12ConsumerSync+0x60>
    800032d8:	00000097          	auipc	ra,0x0
    800032dc:	a6c080e7          	jalr	-1428(ra) # 80002d44 <_Z11printStringPKc>
    800032e0:	00000613          	li	a2,0
    800032e4:	00a00593          	li	a1,10
    800032e8:	00048513          	mv	a0,s1
    800032ec:	00000097          	auipc	ra,0x0
    800032f0:	c08080e7          	jalr	-1016(ra) # 80002ef4 <_Z8printIntiii>
    800032f4:	00006517          	auipc	a0,0x6
    800032f8:	21c50513          	addi	a0,a0,540 # 80009510 <_ZTV7WorkerD+0x168>
    800032fc:	00000097          	auipc	ra,0x0
    80003300:	a48080e7          	jalr	-1464(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 6; i++) {
    80003304:	0014849b          	addiw	s1,s1,1
    80003308:	0ff4f493          	andi	s1,s1,255
    8000330c:	00500793          	li	a5,5
    80003310:	fc97f0e3          	bgeu	a5,s1,800032d0 <_ZL11workerBodyCPv+0x100>
    printString("A finished!\n");
    80003314:	00006517          	auipc	a0,0x6
    80003318:	f6450513          	addi	a0,a0,-156 # 80009278 <_ZTV12ConsumerSync+0x90>
    8000331c:	00000097          	auipc	ra,0x0
    80003320:	a28080e7          	jalr	-1496(ra) # 80002d44 <_Z11printStringPKc>
    finishedC = true;
    80003324:	00100793          	li	a5,1
    80003328:	00008717          	auipc	a4,0x8
    8000332c:	3af700a3          	sb	a5,929(a4) # 8000b6c9 <_ZL9finishedC>
    thread_dispatch();
    80003330:	00002097          	auipc	ra,0x2
    80003334:	600080e7          	jalr	1536(ra) # 80005930 <_Z15thread_dispatchv>
}
    80003338:	01813083          	ld	ra,24(sp)
    8000333c:	01013403          	ld	s0,16(sp)
    80003340:	00813483          	ld	s1,8(sp)
    80003344:	00013903          	ld	s2,0(sp)
    80003348:	02010113          	addi	sp,sp,32
    8000334c:	00008067          	ret

0000000080003350 <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    80003350:	fe010113          	addi	sp,sp,-32
    80003354:	00113c23          	sd	ra,24(sp)
    80003358:	00813823          	sd	s0,16(sp)
    8000335c:	00913423          	sd	s1,8(sp)
    80003360:	01213023          	sd	s2,0(sp)
    80003364:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80003368:	00000913          	li	s2,0
    8000336c:	0400006f          	j	800033ac <_ZL11workerBodyBPv+0x5c>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003370:	00170713          	addi	a4,a4,1
    80003374:	000077b7          	lui	a5,0x7
    80003378:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    8000337c:	fee7fae3          	bgeu	a5,a4,80003370 <_ZL11workerBodyBPv+0x20>
            thread_dispatch();
    80003380:	00002097          	auipc	ra,0x2
    80003384:	5b0080e7          	jalr	1456(ra) # 80005930 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80003388:	00148493          	addi	s1,s1,1
    8000338c:	000027b7          	lui	a5,0x2
    80003390:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80003394:	0097e663          	bltu	a5,s1,800033a0 <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003398:	00000713          	li	a4,0
    8000339c:	fd9ff06f          	j	80003374 <_ZL11workerBodyBPv+0x24>
        if (i == 10) {
    800033a0:	00a00793          	li	a5,10
    800033a4:	04f90663          	beq	s2,a5,800033f0 <_ZL11workerBodyBPv+0xa0>
    for (uint64 i = 0; i < 16; i++) {
    800033a8:	00190913          	addi	s2,s2,1
    800033ac:	00f00793          	li	a5,15
    800033b0:	0527e463          	bltu	a5,s2,800033f8 <_ZL11workerBodyBPv+0xa8>
        printString("B: i="); printInt(i); printString("\n");
    800033b4:	00006517          	auipc	a0,0x6
    800033b8:	ed450513          	addi	a0,a0,-300 # 80009288 <_ZTV12ConsumerSync+0xa0>
    800033bc:	00000097          	auipc	ra,0x0
    800033c0:	988080e7          	jalr	-1656(ra) # 80002d44 <_Z11printStringPKc>
    800033c4:	00000613          	li	a2,0
    800033c8:	00a00593          	li	a1,10
    800033cc:	0009051b          	sext.w	a0,s2
    800033d0:	00000097          	auipc	ra,0x0
    800033d4:	b24080e7          	jalr	-1244(ra) # 80002ef4 <_Z8printIntiii>
    800033d8:	00006517          	auipc	a0,0x6
    800033dc:	13850513          	addi	a0,a0,312 # 80009510 <_ZTV7WorkerD+0x168>
    800033e0:	00000097          	auipc	ra,0x0
    800033e4:	964080e7          	jalr	-1692(ra) # 80002d44 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    800033e8:	00000493          	li	s1,0
    800033ec:	fa1ff06f          	j	8000338c <_ZL11workerBodyBPv+0x3c>
            asm volatile("csrr t6, sepc");
    800033f0:	14102ff3          	csrr	t6,sepc
    800033f4:	fb5ff06f          	j	800033a8 <_ZL11workerBodyBPv+0x58>
    printString("B finished!\n");
    800033f8:	00006517          	auipc	a0,0x6
    800033fc:	e9850513          	addi	a0,a0,-360 # 80009290 <_ZTV12ConsumerSync+0xa8>
    80003400:	00000097          	auipc	ra,0x0
    80003404:	944080e7          	jalr	-1724(ra) # 80002d44 <_Z11printStringPKc>
    finishedB = true;
    80003408:	00100793          	li	a5,1
    8000340c:	00008717          	auipc	a4,0x8
    80003410:	2af70f23          	sb	a5,702(a4) # 8000b6ca <_ZL9finishedB>
    thread_dispatch();
    80003414:	00002097          	auipc	ra,0x2
    80003418:	51c080e7          	jalr	1308(ra) # 80005930 <_Z15thread_dispatchv>
}
    8000341c:	01813083          	ld	ra,24(sp)
    80003420:	01013403          	ld	s0,16(sp)
    80003424:	00813483          	ld	s1,8(sp)
    80003428:	00013903          	ld	s2,0(sp)
    8000342c:	02010113          	addi	sp,sp,32
    80003430:	00008067          	ret

0000000080003434 <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    80003434:	fe010113          	addi	sp,sp,-32
    80003438:	00113c23          	sd	ra,24(sp)
    8000343c:	00813823          	sd	s0,16(sp)
    80003440:	00913423          	sd	s1,8(sp)
    80003444:	01213023          	sd	s2,0(sp)
    80003448:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    8000344c:	00000913          	li	s2,0
    80003450:	0380006f          	j	80003488 <_ZL11workerBodyAPv+0x54>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003454:	00170713          	addi	a4,a4,1
    80003458:	000077b7          	lui	a5,0x7
    8000345c:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80003460:	fee7fae3          	bgeu	a5,a4,80003454 <_ZL11workerBodyAPv+0x20>
            thread_dispatch();
    80003464:	00002097          	auipc	ra,0x2
    80003468:	4cc080e7          	jalr	1228(ra) # 80005930 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    8000346c:	00148493          	addi	s1,s1,1
    80003470:	000027b7          	lui	a5,0x2
    80003474:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80003478:	0097e663          	bltu	a5,s1,80003484 <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    8000347c:	00000713          	li	a4,0
    80003480:	fd9ff06f          	j	80003458 <_ZL11workerBodyAPv+0x24>
    for (uint64 i = 0; i < 10; i++) {
    80003484:	00190913          	addi	s2,s2,1
    80003488:	00900793          	li	a5,9
    8000348c:	0527e063          	bltu	a5,s2,800034cc <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80003490:	00006517          	auipc	a0,0x6
    80003494:	e1050513          	addi	a0,a0,-496 # 800092a0 <_ZTV12ConsumerSync+0xb8>
    80003498:	00000097          	auipc	ra,0x0
    8000349c:	8ac080e7          	jalr	-1876(ra) # 80002d44 <_Z11printStringPKc>
    800034a0:	00000613          	li	a2,0
    800034a4:	00a00593          	li	a1,10
    800034a8:	0009051b          	sext.w	a0,s2
    800034ac:	00000097          	auipc	ra,0x0
    800034b0:	a48080e7          	jalr	-1464(ra) # 80002ef4 <_Z8printIntiii>
    800034b4:	00006517          	auipc	a0,0x6
    800034b8:	05c50513          	addi	a0,a0,92 # 80009510 <_ZTV7WorkerD+0x168>
    800034bc:	00000097          	auipc	ra,0x0
    800034c0:	888080e7          	jalr	-1912(ra) # 80002d44 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    800034c4:	00000493          	li	s1,0
    800034c8:	fa9ff06f          	j	80003470 <_ZL11workerBodyAPv+0x3c>
    printString("A finished!\n");
    800034cc:	00006517          	auipc	a0,0x6
    800034d0:	dac50513          	addi	a0,a0,-596 # 80009278 <_ZTV12ConsumerSync+0x90>
    800034d4:	00000097          	auipc	ra,0x0
    800034d8:	870080e7          	jalr	-1936(ra) # 80002d44 <_Z11printStringPKc>
    finishedA = true;
    800034dc:	00100793          	li	a5,1
    800034e0:	00008717          	auipc	a4,0x8
    800034e4:	1ef705a3          	sb	a5,491(a4) # 8000b6cb <_ZL9finishedA>
}
    800034e8:	01813083          	ld	ra,24(sp)
    800034ec:	01013403          	ld	s0,16(sp)
    800034f0:	00813483          	ld	s1,8(sp)
    800034f4:	00013903          	ld	s2,0(sp)
    800034f8:	02010113          	addi	sp,sp,32
    800034fc:	00008067          	ret

0000000080003500 <_Z16System_Mode_testv>:


void System_Mode_test() {
    80003500:	fd010113          	addi	sp,sp,-48
    80003504:	02113423          	sd	ra,40(sp)
    80003508:	02813023          	sd	s0,32(sp)
    8000350c:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    80003510:	00000613          	li	a2,0
    80003514:	00000597          	auipc	a1,0x0
    80003518:	f2058593          	addi	a1,a1,-224 # 80003434 <_ZL11workerBodyAPv>
    8000351c:	fd040513          	addi	a0,s0,-48
    80003520:	00002097          	auipc	ra,0x2
    80003524:	364080e7          	jalr	868(ra) # 80005884 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadA created\n");
    80003528:	00006517          	auipc	a0,0x6
    8000352c:	d8050513          	addi	a0,a0,-640 # 800092a8 <_ZTV12ConsumerSync+0xc0>
    80003530:	00000097          	auipc	ra,0x0
    80003534:	814080e7          	jalr	-2028(ra) # 80002d44 <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    80003538:	00000613          	li	a2,0
    8000353c:	00000597          	auipc	a1,0x0
    80003540:	e1458593          	addi	a1,a1,-492 # 80003350 <_ZL11workerBodyBPv>
    80003544:	fd840513          	addi	a0,s0,-40
    80003548:	00002097          	auipc	ra,0x2
    8000354c:	33c080e7          	jalr	828(ra) # 80005884 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadB created\n");
    80003550:	00006517          	auipc	a0,0x6
    80003554:	d7050513          	addi	a0,a0,-656 # 800092c0 <_ZTV12ConsumerSync+0xd8>
    80003558:	fffff097          	auipc	ra,0xfffff
    8000355c:	7ec080e7          	jalr	2028(ra) # 80002d44 <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    80003560:	00000613          	li	a2,0
    80003564:	00000597          	auipc	a1,0x0
    80003568:	c6c58593          	addi	a1,a1,-916 # 800031d0 <_ZL11workerBodyCPv>
    8000356c:	fe040513          	addi	a0,s0,-32
    80003570:	00002097          	auipc	ra,0x2
    80003574:	314080e7          	jalr	788(ra) # 80005884 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadC created\n");
    80003578:	00006517          	auipc	a0,0x6
    8000357c:	d6050513          	addi	a0,a0,-672 # 800092d8 <_ZTV12ConsumerSync+0xf0>
    80003580:	fffff097          	auipc	ra,0xfffff
    80003584:	7c4080e7          	jalr	1988(ra) # 80002d44 <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    80003588:	00000613          	li	a2,0
    8000358c:	00000597          	auipc	a1,0x0
    80003590:	afc58593          	addi	a1,a1,-1284 # 80003088 <_ZL11workerBodyDPv>
    80003594:	fe840513          	addi	a0,s0,-24
    80003598:	00002097          	auipc	ra,0x2
    8000359c:	2ec080e7          	jalr	748(ra) # 80005884 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadD created\n");
    800035a0:	00006517          	auipc	a0,0x6
    800035a4:	d5050513          	addi	a0,a0,-688 # 800092f0 <_ZTV12ConsumerSync+0x108>
    800035a8:	fffff097          	auipc	ra,0xfffff
    800035ac:	79c080e7          	jalr	1948(ra) # 80002d44 <_Z11printStringPKc>
    800035b0:	00c0006f          	j	800035bc <_Z16System_Mode_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    800035b4:	00002097          	auipc	ra,0x2
    800035b8:	37c080e7          	jalr	892(ra) # 80005930 <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    800035bc:	00008797          	auipc	a5,0x8
    800035c0:	10f7c783          	lbu	a5,271(a5) # 8000b6cb <_ZL9finishedA>
    800035c4:	fe0788e3          	beqz	a5,800035b4 <_Z16System_Mode_testv+0xb4>
    800035c8:	00008797          	auipc	a5,0x8
    800035cc:	1027c783          	lbu	a5,258(a5) # 8000b6ca <_ZL9finishedB>
    800035d0:	fe0782e3          	beqz	a5,800035b4 <_Z16System_Mode_testv+0xb4>
    800035d4:	00008797          	auipc	a5,0x8
    800035d8:	0f57c783          	lbu	a5,245(a5) # 8000b6c9 <_ZL9finishedC>
    800035dc:	fc078ce3          	beqz	a5,800035b4 <_Z16System_Mode_testv+0xb4>
    800035e0:	00008797          	auipc	a5,0x8
    800035e4:	0e87c783          	lbu	a5,232(a5) # 8000b6c8 <_ZL9finishedD>
    800035e8:	fc0786e3          	beqz	a5,800035b4 <_Z16System_Mode_testv+0xb4>
    }

}
    800035ec:	02813083          	ld	ra,40(sp)
    800035f0:	02013403          	ld	s0,32(sp)
    800035f4:	03010113          	addi	sp,sp,48
    800035f8:	00008067          	ret

00000000800035fc <_Z11workerBodyAPv>:
static  bool finishedA;
static  bool finishedB;
static  bool finishedC;


void workerBodyA(void *args){
    800035fc:	fe010113          	addi	sp,sp,-32
    80003600:	00113c23          	sd	ra,24(sp)
    80003604:	00813823          	sd	s0,16(sp)
    80003608:	00913423          	sd	s1,8(sp)
    8000360c:	01213023          	sd	s2,0(sp)
    80003610:	02010413          	addi	s0,sp,32
    int id=getThreadId();
    80003614:	00002097          	auipc	ra,0x2
    80003618:	474080e7          	jalr	1140(ra) # 80005a88 <_Z11getThreadIdv>
    8000361c:	00050913          	mv	s2,a0
    for(int i=0;i<10;i++){
    80003620:	00000493          	li	s1,0
    80003624:	0200006f          	j	80003644 <_Z11workerBodyAPv+0x48>
        printString("A: ");
        printInt(id);
        printString("\n");
        for(int j=0;j<1000000;j++);
    80003628:	0017071b          	addiw	a4,a4,1
    8000362c:	000f47b7          	lui	a5,0xf4
    80003630:	23f78793          	addi	a5,a5,575 # f423f <_entry-0x7ff0bdc1>
    80003634:	fee7dae3          	bge	a5,a4,80003628 <_Z11workerBodyAPv+0x2c>
        thread_dispatch();
    80003638:	00002097          	auipc	ra,0x2
    8000363c:	2f8080e7          	jalr	760(ra) # 80005930 <_Z15thread_dispatchv>
    for(int i=0;i<10;i++){
    80003640:	0014849b          	addiw	s1,s1,1
    80003644:	00900793          	li	a5,9
    80003648:	0497c063          	blt	a5,s1,80003688 <_Z11workerBodyAPv+0x8c>
        printString("A: ");
    8000364c:	00006517          	auipc	a0,0x6
    80003650:	cbc50513          	addi	a0,a0,-836 # 80009308 <_ZTV12ConsumerSync+0x120>
    80003654:	fffff097          	auipc	ra,0xfffff
    80003658:	6f0080e7          	jalr	1776(ra) # 80002d44 <_Z11printStringPKc>
        printInt(id);
    8000365c:	00000613          	li	a2,0
    80003660:	00a00593          	li	a1,10
    80003664:	00090513          	mv	a0,s2
    80003668:	00000097          	auipc	ra,0x0
    8000366c:	88c080e7          	jalr	-1908(ra) # 80002ef4 <_Z8printIntiii>
        printString("\n");
    80003670:	00006517          	auipc	a0,0x6
    80003674:	ea050513          	addi	a0,a0,-352 # 80009510 <_ZTV7WorkerD+0x168>
    80003678:	fffff097          	auipc	ra,0xfffff
    8000367c:	6cc080e7          	jalr	1740(ra) # 80002d44 <_Z11printStringPKc>
        for(int j=0;j<1000000;j++);
    80003680:	00000713          	li	a4,0
    80003684:	fa9ff06f          	j	8000362c <_Z11workerBodyAPv+0x30>
    }
    finishedA=true;
    80003688:	00100793          	li	a5,1
    8000368c:	00008717          	auipc	a4,0x8
    80003690:	04f70123          	sb	a5,66(a4) # 8000b6ce <_ZL9finishedA>
}
    80003694:	01813083          	ld	ra,24(sp)
    80003698:	01013403          	ld	s0,16(sp)
    8000369c:	00813483          	ld	s1,8(sp)
    800036a0:	00013903          	ld	s2,0(sp)
    800036a4:	02010113          	addi	sp,sp,32
    800036a8:	00008067          	ret

00000000800036ac <_Z11workerBodyBPv>:
void workerBodyB(void *args){
    800036ac:	fe010113          	addi	sp,sp,-32
    800036b0:	00113c23          	sd	ra,24(sp)
    800036b4:	00813823          	sd	s0,16(sp)
    800036b8:	00913423          	sd	s1,8(sp)
    800036bc:	01213023          	sd	s2,0(sp)
    800036c0:	02010413          	addi	s0,sp,32
    int id=getThreadId();
    800036c4:	00002097          	auipc	ra,0x2
    800036c8:	3c4080e7          	jalr	964(ra) # 80005a88 <_Z11getThreadIdv>
    800036cc:	00050913          	mv	s2,a0
    for(int i=0;i<10;i++){
    800036d0:	00000493          	li	s1,0
    800036d4:	0200006f          	j	800036f4 <_Z11workerBodyBPv+0x48>
        printString("B: ");
        printInt(id);
        printString("\n");
        for(int j=0;j<1000000;j++);
    800036d8:	0017071b          	addiw	a4,a4,1
    800036dc:	000f47b7          	lui	a5,0xf4
    800036e0:	23f78793          	addi	a5,a5,575 # f423f <_entry-0x7ff0bdc1>
    800036e4:	fee7dae3          	bge	a5,a4,800036d8 <_Z11workerBodyBPv+0x2c>
        thread_dispatch();
    800036e8:	00002097          	auipc	ra,0x2
    800036ec:	248080e7          	jalr	584(ra) # 80005930 <_Z15thread_dispatchv>
    for(int i=0;i<10;i++){
    800036f0:	0014849b          	addiw	s1,s1,1
    800036f4:	00900793          	li	a5,9
    800036f8:	0497c063          	blt	a5,s1,80003738 <_Z11workerBodyBPv+0x8c>
        printString("B: ");
    800036fc:	00006517          	auipc	a0,0x6
    80003700:	c1450513          	addi	a0,a0,-1004 # 80009310 <_ZTV12ConsumerSync+0x128>
    80003704:	fffff097          	auipc	ra,0xfffff
    80003708:	640080e7          	jalr	1600(ra) # 80002d44 <_Z11printStringPKc>
        printInt(id);
    8000370c:	00000613          	li	a2,0
    80003710:	00a00593          	li	a1,10
    80003714:	00090513          	mv	a0,s2
    80003718:	fffff097          	auipc	ra,0xfffff
    8000371c:	7dc080e7          	jalr	2012(ra) # 80002ef4 <_Z8printIntiii>
        printString("\n");
    80003720:	00006517          	auipc	a0,0x6
    80003724:	df050513          	addi	a0,a0,-528 # 80009510 <_ZTV7WorkerD+0x168>
    80003728:	fffff097          	auipc	ra,0xfffff
    8000372c:	61c080e7          	jalr	1564(ra) # 80002d44 <_Z11printStringPKc>
        for(int j=0;j<1000000;j++);
    80003730:	00000713          	li	a4,0
    80003734:	fa9ff06f          	j	800036dc <_Z11workerBodyBPv+0x30>
    }
    finishedB=true;
    80003738:	00100793          	li	a5,1
    8000373c:	00008717          	auipc	a4,0x8
    80003740:	f8f708a3          	sb	a5,-111(a4) # 8000b6cd <_ZL9finishedB>
}
    80003744:	01813083          	ld	ra,24(sp)
    80003748:	01013403          	ld	s0,16(sp)
    8000374c:	00813483          	ld	s1,8(sp)
    80003750:	00013903          	ld	s2,0(sp)
    80003754:	02010113          	addi	sp,sp,32
    80003758:	00008067          	ret

000000008000375c <_Z11workerBodyCPv>:
void workerBodyC(void *args){
    8000375c:	fe010113          	addi	sp,sp,-32
    80003760:	00113c23          	sd	ra,24(sp)
    80003764:	00813823          	sd	s0,16(sp)
    80003768:	00913423          	sd	s1,8(sp)
    8000376c:	01213023          	sd	s2,0(sp)
    80003770:	02010413          	addi	s0,sp,32
    int id=getThreadId();
    80003774:	00002097          	auipc	ra,0x2
    80003778:	314080e7          	jalr	788(ra) # 80005a88 <_Z11getThreadIdv>
    8000377c:	00050913          	mv	s2,a0
    for(int i=0;i<10;i++){
    80003780:	00000493          	li	s1,0
    80003784:	0200006f          	j	800037a4 <_Z11workerBodyCPv+0x48>
        printString("C: ");
        printInt(id);
        printString("\n");
        for(int j=0;j<1000000;j++);
    80003788:	0017071b          	addiw	a4,a4,1
    8000378c:	000f47b7          	lui	a5,0xf4
    80003790:	23f78793          	addi	a5,a5,575 # f423f <_entry-0x7ff0bdc1>
    80003794:	fee7dae3          	bge	a5,a4,80003788 <_Z11workerBodyCPv+0x2c>
        thread_dispatch();
    80003798:	00002097          	auipc	ra,0x2
    8000379c:	198080e7          	jalr	408(ra) # 80005930 <_Z15thread_dispatchv>
    for(int i=0;i<10;i++){
    800037a0:	0014849b          	addiw	s1,s1,1
    800037a4:	00900793          	li	a5,9
    800037a8:	0497c063          	blt	a5,s1,800037e8 <_Z11workerBodyCPv+0x8c>
        printString("C: ");
    800037ac:	00006517          	auipc	a0,0x6
    800037b0:	b6c50513          	addi	a0,a0,-1172 # 80009318 <_ZTV12ConsumerSync+0x130>
    800037b4:	fffff097          	auipc	ra,0xfffff
    800037b8:	590080e7          	jalr	1424(ra) # 80002d44 <_Z11printStringPKc>
        printInt(id);
    800037bc:	00000613          	li	a2,0
    800037c0:	00a00593          	li	a1,10
    800037c4:	00090513          	mv	a0,s2
    800037c8:	fffff097          	auipc	ra,0xfffff
    800037cc:	72c080e7          	jalr	1836(ra) # 80002ef4 <_Z8printIntiii>
        printString("\n");
    800037d0:	00006517          	auipc	a0,0x6
    800037d4:	d4050513          	addi	a0,a0,-704 # 80009510 <_ZTV7WorkerD+0x168>
    800037d8:	fffff097          	auipc	ra,0xfffff
    800037dc:	56c080e7          	jalr	1388(ra) # 80002d44 <_Z11printStringPKc>
        for(int j=0;j<1000000;j++);
    800037e0:	00000713          	li	a4,0
    800037e4:	fa9ff06f          	j	8000378c <_Z11workerBodyCPv+0x30>
    }
    finishedC=true;
    800037e8:	00100793          	li	a5,1
    800037ec:	00008717          	auipc	a4,0x8
    800037f0:	eef70023          	sb	a5,-288(a4) # 8000b6cc <_ZL9finishedC>
}
    800037f4:	01813083          	ld	ra,24(sp)
    800037f8:	01013403          	ld	s0,16(sp)
    800037fc:	00813483          	ld	s1,8(sp)
    80003800:	00013903          	ld	s2,0(sp)
    80003804:	02010113          	addi	sp,sp,32
    80003808:	00008067          	ret

000000008000380c <_Z14thread_id_testv>:

void thread_id_test(){
    8000380c:	fd010113          	addi	sp,sp,-48
    80003810:	02113423          	sd	ra,40(sp)
    80003814:	02813023          	sd	s0,32(sp)
    80003818:	03010413          	addi	s0,sp,48
    thread_t threads[3];
    thread_create(&threads[0],workerBodyA,nullptr);
    8000381c:	00000613          	li	a2,0
    80003820:	00000597          	auipc	a1,0x0
    80003824:	ddc58593          	addi	a1,a1,-548 # 800035fc <_Z11workerBodyAPv>
    80003828:	fd840513          	addi	a0,s0,-40
    8000382c:	00002097          	auipc	ra,0x2
    80003830:	058080e7          	jalr	88(ra) # 80005884 <_Z13thread_createPP7_threadPFvPvES2_>
    thread_create(&threads[1],workerBodyB,nullptr);
    80003834:	00000613          	li	a2,0
    80003838:	00000597          	auipc	a1,0x0
    8000383c:	e7458593          	addi	a1,a1,-396 # 800036ac <_Z11workerBodyBPv>
    80003840:	fe040513          	addi	a0,s0,-32
    80003844:	00002097          	auipc	ra,0x2
    80003848:	040080e7          	jalr	64(ra) # 80005884 <_Z13thread_createPP7_threadPFvPvES2_>
    thread_create(&threads[2],workerBodyC,nullptr);
    8000384c:	00000613          	li	a2,0
    80003850:	00000597          	auipc	a1,0x0
    80003854:	f0c58593          	addi	a1,a1,-244 # 8000375c <_Z11workerBodyCPv>
    80003858:	fe840513          	addi	a0,s0,-24
    8000385c:	00002097          	auipc	ra,0x2
    80003860:	028080e7          	jalr	40(ra) # 80005884 <_Z13thread_createPP7_threadPFvPvES2_>
    80003864:	00c0006f          	j	80003870 <_Z14thread_id_testv+0x64>
    while (!(finishedA && finishedB && finishedC)) {
        thread_dispatch();
    80003868:	00002097          	auipc	ra,0x2
    8000386c:	0c8080e7          	jalr	200(ra) # 80005930 <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC)) {
    80003870:	00008797          	auipc	a5,0x8
    80003874:	e5e7c783          	lbu	a5,-418(a5) # 8000b6ce <_ZL9finishedA>
    80003878:	fe0788e3          	beqz	a5,80003868 <_Z14thread_id_testv+0x5c>
    8000387c:	00008797          	auipc	a5,0x8
    80003880:	e517c783          	lbu	a5,-431(a5) # 8000b6cd <_ZL9finishedB>
    80003884:	fe0782e3          	beqz	a5,80003868 <_Z14thread_id_testv+0x5c>
    80003888:	00008797          	auipc	a5,0x8
    8000388c:	e447c783          	lbu	a5,-444(a5) # 8000b6cc <_ZL9finishedC>
    80003890:	fc078ce3          	beqz	a5,80003868 <_Z14thread_id_testv+0x5c>
    }
    80003894:	02813083          	ld	ra,40(sp)
    80003898:	02013403          	ld	s0,32(sp)
    8000389c:	03010113          	addi	sp,sp,48
    800038a0:	00008067          	ret

00000000800038a4 <_ZL9sleepyRunPv>:

#include "printing.hpp"

static volatile bool finished[2];

static void sleepyRun(void *arg) {
    800038a4:	fe010113          	addi	sp,sp,-32
    800038a8:	00113c23          	sd	ra,24(sp)
    800038ac:	00813823          	sd	s0,16(sp)
    800038b0:	00913423          	sd	s1,8(sp)
    800038b4:	01213023          	sd	s2,0(sp)
    800038b8:	02010413          	addi	s0,sp,32
    time_t sleep_time = *((time_t *) arg);
    800038bc:	00053903          	ld	s2,0(a0)
    int i = 6;
    800038c0:	00600493          	li	s1,6
    800038c4:	0440006f          	j	80003908 <_ZL9sleepyRunPv+0x64>
    while (--i > 0) {

        printString("Hello ");
    800038c8:	00006517          	auipc	a0,0x6
    800038cc:	a5850513          	addi	a0,a0,-1448 # 80009320 <_ZTV12ConsumerSync+0x138>
    800038d0:	fffff097          	auipc	ra,0xfffff
    800038d4:	474080e7          	jalr	1140(ra) # 80002d44 <_Z11printStringPKc>
        printInt(sleep_time);
    800038d8:	00000613          	li	a2,0
    800038dc:	00a00593          	li	a1,10
    800038e0:	0009051b          	sext.w	a0,s2
    800038e4:	fffff097          	auipc	ra,0xfffff
    800038e8:	610080e7          	jalr	1552(ra) # 80002ef4 <_Z8printIntiii>
        printString(" !\n");
    800038ec:	00006517          	auipc	a0,0x6
    800038f0:	a3c50513          	addi	a0,a0,-1476 # 80009328 <_ZTV12ConsumerSync+0x140>
    800038f4:	fffff097          	auipc	ra,0xfffff
    800038f8:	450080e7          	jalr	1104(ra) # 80002d44 <_Z11printStringPKc>
        time_sleep(sleep_time);
    800038fc:	00090513          	mv	a0,s2
    80003900:	00002097          	auipc	ra,0x2
    80003904:	118080e7          	jalr	280(ra) # 80005a18 <_Z10time_sleepm>
    while (--i > 0) {
    80003908:	fff4849b          	addiw	s1,s1,-1
    8000390c:	fa904ee3          	bgtz	s1,800038c8 <_ZL9sleepyRunPv+0x24>
    }
    finished[sleep_time/10-1] = true;
    80003910:	00a00793          	li	a5,10
    80003914:	02f95933          	divu	s2,s2,a5
    80003918:	fff90913          	addi	s2,s2,-1
    8000391c:	00008797          	auipc	a5,0x8
    80003920:	db478793          	addi	a5,a5,-588 # 8000b6d0 <_ZL8finished>
    80003924:	01278933          	add	s2,a5,s2
    80003928:	00100793          	li	a5,1
    8000392c:	00f90023          	sb	a5,0(s2)
}
    80003930:	01813083          	ld	ra,24(sp)
    80003934:	01013403          	ld	s0,16(sp)
    80003938:	00813483          	ld	s1,8(sp)
    8000393c:	00013903          	ld	s2,0(sp)
    80003940:	02010113          	addi	sp,sp,32
    80003944:	00008067          	ret

0000000080003948 <_Z12testSleepingv>:

void testSleeping() {
    80003948:	fc010113          	addi	sp,sp,-64
    8000394c:	02113c23          	sd	ra,56(sp)
    80003950:	02813823          	sd	s0,48(sp)
    80003954:	02913423          	sd	s1,40(sp)
    80003958:	04010413          	addi	s0,sp,64
    const int sleepy_thread_count = 2;
    time_t sleep_times[sleepy_thread_count] = {10, 20};
    8000395c:	00a00793          	li	a5,10
    80003960:	fcf43823          	sd	a5,-48(s0)
    80003964:	01400793          	li	a5,20
    80003968:	fcf43c23          	sd	a5,-40(s0)
    thread_t sleepyThread[sleepy_thread_count];

    for (int i = 0; i < sleepy_thread_count; i++) {
    8000396c:	00000493          	li	s1,0
    80003970:	00100793          	li	a5,1
    80003974:	0297c863          	blt	a5,s1,800039a4 <_Z12testSleepingv+0x5c>
        thread_create(&sleepyThread[i], sleepyRun, sleep_times + i);
    80003978:	00349513          	slli	a0,s1,0x3
    8000397c:	fd040793          	addi	a5,s0,-48
    80003980:	00a78633          	add	a2,a5,a0
    80003984:	00000597          	auipc	a1,0x0
    80003988:	f2058593          	addi	a1,a1,-224 # 800038a4 <_ZL9sleepyRunPv>
    8000398c:	fc040793          	addi	a5,s0,-64
    80003990:	00a78533          	add	a0,a5,a0
    80003994:	00002097          	auipc	ra,0x2
    80003998:	ef0080e7          	jalr	-272(ra) # 80005884 <_Z13thread_createPP7_threadPFvPvES2_>
    for (int i = 0; i < sleepy_thread_count; i++) {
    8000399c:	0014849b          	addiw	s1,s1,1
    800039a0:	fd1ff06f          	j	80003970 <_Z12testSleepingv+0x28>
    }

    while (!(finished[0] && finished[1])) {}
    800039a4:	00008797          	auipc	a5,0x8
    800039a8:	d2c7c783          	lbu	a5,-724(a5) # 8000b6d0 <_ZL8finished>
    800039ac:	fe078ce3          	beqz	a5,800039a4 <_Z12testSleepingv+0x5c>
    800039b0:	00008797          	auipc	a5,0x8
    800039b4:	d217c783          	lbu	a5,-735(a5) # 8000b6d1 <_ZL8finished+0x1>
    800039b8:	fe0786e3          	beqz	a5,800039a4 <_Z12testSleepingv+0x5c>
}
    800039bc:	03813083          	ld	ra,56(sp)
    800039c0:	03013403          	ld	s0,48(sp)
    800039c4:	02813483          	ld	s1,40(sp)
    800039c8:	04010113          	addi	sp,sp,64
    800039cc:	00008067          	ret

00000000800039d0 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    800039d0:	fe010113          	addi	sp,sp,-32
    800039d4:	00113c23          	sd	ra,24(sp)
    800039d8:	00813823          	sd	s0,16(sp)
    800039dc:	00913423          	sd	s1,8(sp)
    800039e0:	01213023          	sd	s2,0(sp)
    800039e4:	02010413          	addi	s0,sp,32
    800039e8:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    800039ec:	00100793          	li	a5,1
    800039f0:	02a7f863          	bgeu	a5,a0,80003a20 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    800039f4:	00a00793          	li	a5,10
    800039f8:	02f577b3          	remu	a5,a0,a5
    800039fc:	02078e63          	beqz	a5,80003a38 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    80003a00:	fff48513          	addi	a0,s1,-1
    80003a04:	00000097          	auipc	ra,0x0
    80003a08:	fcc080e7          	jalr	-52(ra) # 800039d0 <_ZL9fibonaccim>
    80003a0c:	00050913          	mv	s2,a0
    80003a10:	ffe48513          	addi	a0,s1,-2
    80003a14:	00000097          	auipc	ra,0x0
    80003a18:	fbc080e7          	jalr	-68(ra) # 800039d0 <_ZL9fibonaccim>
    80003a1c:	00a90533          	add	a0,s2,a0
}
    80003a20:	01813083          	ld	ra,24(sp)
    80003a24:	01013403          	ld	s0,16(sp)
    80003a28:	00813483          	ld	s1,8(sp)
    80003a2c:	00013903          	ld	s2,0(sp)
    80003a30:	02010113          	addi	sp,sp,32
    80003a34:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    80003a38:	00002097          	auipc	ra,0x2
    80003a3c:	ef8080e7          	jalr	-264(ra) # 80005930 <_Z15thread_dispatchv>
    80003a40:	fc1ff06f          	j	80003a00 <_ZL9fibonaccim+0x30>

0000000080003a44 <_ZN7WorkerA11workerBodyAEPv>:
    void run() override {
        workerBodyD(nullptr);
    }
};

void WorkerA::workerBodyA(void *arg) {
    80003a44:	fe010113          	addi	sp,sp,-32
    80003a48:	00113c23          	sd	ra,24(sp)
    80003a4c:	00813823          	sd	s0,16(sp)
    80003a50:	00913423          	sd	s1,8(sp)
    80003a54:	01213023          	sd	s2,0(sp)
    80003a58:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80003a5c:	00000913          	li	s2,0
    80003a60:	0380006f          	j	80003a98 <_ZN7WorkerA11workerBodyAEPv+0x54>
        printString("A: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003a64:	00170713          	addi	a4,a4,1
    80003a68:	000077b7          	lui	a5,0x7
    80003a6c:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80003a70:	fee7fae3          	bgeu	a5,a4,80003a64 <_ZN7WorkerA11workerBodyAEPv+0x20>
            thread_dispatch();
    80003a74:	00002097          	auipc	ra,0x2
    80003a78:	ebc080e7          	jalr	-324(ra) # 80005930 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80003a7c:	00148493          	addi	s1,s1,1
    80003a80:	000027b7          	lui	a5,0x2
    80003a84:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80003a88:	0097e663          	bltu	a5,s1,80003a94 <_ZN7WorkerA11workerBodyAEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003a8c:	00000713          	li	a4,0
    80003a90:	fd9ff06f          	j	80003a68 <_ZN7WorkerA11workerBodyAEPv+0x24>
    for (uint64 i = 0; i < 10; i++) {
    80003a94:	00190913          	addi	s2,s2,1
    80003a98:	00900793          	li	a5,9
    80003a9c:	0527e063          	bltu	a5,s2,80003adc <_ZN7WorkerA11workerBodyAEPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80003aa0:	00006517          	auipc	a0,0x6
    80003aa4:	80050513          	addi	a0,a0,-2048 # 800092a0 <_ZTV12ConsumerSync+0xb8>
    80003aa8:	fffff097          	auipc	ra,0xfffff
    80003aac:	29c080e7          	jalr	668(ra) # 80002d44 <_Z11printStringPKc>
    80003ab0:	00000613          	li	a2,0
    80003ab4:	00a00593          	li	a1,10
    80003ab8:	0009051b          	sext.w	a0,s2
    80003abc:	fffff097          	auipc	ra,0xfffff
    80003ac0:	438080e7          	jalr	1080(ra) # 80002ef4 <_Z8printIntiii>
    80003ac4:	00006517          	auipc	a0,0x6
    80003ac8:	a4c50513          	addi	a0,a0,-1460 # 80009510 <_ZTV7WorkerD+0x168>
    80003acc:	fffff097          	auipc	ra,0xfffff
    80003ad0:	278080e7          	jalr	632(ra) # 80002d44 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80003ad4:	00000493          	li	s1,0
    80003ad8:	fa9ff06f          	j	80003a80 <_ZN7WorkerA11workerBodyAEPv+0x3c>
        }
    }
    printString("A finished!\n");
    80003adc:	00005517          	auipc	a0,0x5
    80003ae0:	79c50513          	addi	a0,a0,1948 # 80009278 <_ZTV12ConsumerSync+0x90>
    80003ae4:	fffff097          	auipc	ra,0xfffff
    80003ae8:	260080e7          	jalr	608(ra) # 80002d44 <_Z11printStringPKc>
    finishedA = true;
    80003aec:	00100793          	li	a5,1
    80003af0:	00008717          	auipc	a4,0x8
    80003af4:	bef702a3          	sb	a5,-1051(a4) # 8000b6d5 <_ZL9finishedA>
}
    80003af8:	01813083          	ld	ra,24(sp)
    80003afc:	01013403          	ld	s0,16(sp)
    80003b00:	00813483          	ld	s1,8(sp)
    80003b04:	00013903          	ld	s2,0(sp)
    80003b08:	02010113          	addi	sp,sp,32
    80003b0c:	00008067          	ret

0000000080003b10 <_ZN7WorkerB11workerBodyBEPv>:

void WorkerB::workerBodyB(void *arg) {
    80003b10:	fe010113          	addi	sp,sp,-32
    80003b14:	00113c23          	sd	ra,24(sp)
    80003b18:	00813823          	sd	s0,16(sp)
    80003b1c:	00913423          	sd	s1,8(sp)
    80003b20:	01213023          	sd	s2,0(sp)
    80003b24:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80003b28:	00000913          	li	s2,0
    80003b2c:	0380006f          	j	80003b64 <_ZN7WorkerB11workerBodyBEPv+0x54>
        printString("B: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003b30:	00170713          	addi	a4,a4,1
    80003b34:	000077b7          	lui	a5,0x7
    80003b38:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80003b3c:	fee7fae3          	bgeu	a5,a4,80003b30 <_ZN7WorkerB11workerBodyBEPv+0x20>
            thread_dispatch();
    80003b40:	00002097          	auipc	ra,0x2
    80003b44:	df0080e7          	jalr	-528(ra) # 80005930 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80003b48:	00148493          	addi	s1,s1,1
    80003b4c:	000027b7          	lui	a5,0x2
    80003b50:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80003b54:	0097e663          	bltu	a5,s1,80003b60 <_ZN7WorkerB11workerBodyBEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003b58:	00000713          	li	a4,0
    80003b5c:	fd9ff06f          	j	80003b34 <_ZN7WorkerB11workerBodyBEPv+0x24>
    for (uint64 i = 0; i < 16; i++) {
    80003b60:	00190913          	addi	s2,s2,1
    80003b64:	00f00793          	li	a5,15
    80003b68:	0527e063          	bltu	a5,s2,80003ba8 <_ZN7WorkerB11workerBodyBEPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    80003b6c:	00005517          	auipc	a0,0x5
    80003b70:	71c50513          	addi	a0,a0,1820 # 80009288 <_ZTV12ConsumerSync+0xa0>
    80003b74:	fffff097          	auipc	ra,0xfffff
    80003b78:	1d0080e7          	jalr	464(ra) # 80002d44 <_Z11printStringPKc>
    80003b7c:	00000613          	li	a2,0
    80003b80:	00a00593          	li	a1,10
    80003b84:	0009051b          	sext.w	a0,s2
    80003b88:	fffff097          	auipc	ra,0xfffff
    80003b8c:	36c080e7          	jalr	876(ra) # 80002ef4 <_Z8printIntiii>
    80003b90:	00006517          	auipc	a0,0x6
    80003b94:	98050513          	addi	a0,a0,-1664 # 80009510 <_ZTV7WorkerD+0x168>
    80003b98:	fffff097          	auipc	ra,0xfffff
    80003b9c:	1ac080e7          	jalr	428(ra) # 80002d44 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80003ba0:	00000493          	li	s1,0
    80003ba4:	fa9ff06f          	j	80003b4c <_ZN7WorkerB11workerBodyBEPv+0x3c>
        }
    }
    printString("B finished!\n");
    80003ba8:	00005517          	auipc	a0,0x5
    80003bac:	6e850513          	addi	a0,a0,1768 # 80009290 <_ZTV12ConsumerSync+0xa8>
    80003bb0:	fffff097          	auipc	ra,0xfffff
    80003bb4:	194080e7          	jalr	404(ra) # 80002d44 <_Z11printStringPKc>
    finishedB = true;
    80003bb8:	00100793          	li	a5,1
    80003bbc:	00008717          	auipc	a4,0x8
    80003bc0:	b0f70c23          	sb	a5,-1256(a4) # 8000b6d4 <_ZL9finishedB>
    thread_dispatch();
    80003bc4:	00002097          	auipc	ra,0x2
    80003bc8:	d6c080e7          	jalr	-660(ra) # 80005930 <_Z15thread_dispatchv>
}
    80003bcc:	01813083          	ld	ra,24(sp)
    80003bd0:	01013403          	ld	s0,16(sp)
    80003bd4:	00813483          	ld	s1,8(sp)
    80003bd8:	00013903          	ld	s2,0(sp)
    80003bdc:	02010113          	addi	sp,sp,32
    80003be0:	00008067          	ret

0000000080003be4 <_ZN7WorkerC11workerBodyCEPv>:

void WorkerC::workerBodyC(void *arg) {
    80003be4:	fe010113          	addi	sp,sp,-32
    80003be8:	00113c23          	sd	ra,24(sp)
    80003bec:	00813823          	sd	s0,16(sp)
    80003bf0:	00913423          	sd	s1,8(sp)
    80003bf4:	01213023          	sd	s2,0(sp)
    80003bf8:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80003bfc:	00000493          	li	s1,0
    80003c00:	0400006f          	j	80003c40 <_ZN7WorkerC11workerBodyCEPv+0x5c>
    for (; i < 3; i++) {
        printString("C: i="); printInt(i); printString("\n");
    80003c04:	00005517          	auipc	a0,0x5
    80003c08:	64450513          	addi	a0,a0,1604 # 80009248 <_ZTV12ConsumerSync+0x60>
    80003c0c:	fffff097          	auipc	ra,0xfffff
    80003c10:	138080e7          	jalr	312(ra) # 80002d44 <_Z11printStringPKc>
    80003c14:	00000613          	li	a2,0
    80003c18:	00a00593          	li	a1,10
    80003c1c:	00048513          	mv	a0,s1
    80003c20:	fffff097          	auipc	ra,0xfffff
    80003c24:	2d4080e7          	jalr	724(ra) # 80002ef4 <_Z8printIntiii>
    80003c28:	00006517          	auipc	a0,0x6
    80003c2c:	8e850513          	addi	a0,a0,-1816 # 80009510 <_ZTV7WorkerD+0x168>
    80003c30:	fffff097          	auipc	ra,0xfffff
    80003c34:	114080e7          	jalr	276(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 3; i++) {
    80003c38:	0014849b          	addiw	s1,s1,1
    80003c3c:	0ff4f493          	andi	s1,s1,255
    80003c40:	00200793          	li	a5,2
    80003c44:	fc97f0e3          	bgeu	a5,s1,80003c04 <_ZN7WorkerC11workerBodyCEPv+0x20>
    }

    printString("C: dispatch\n");
    80003c48:	00005517          	auipc	a0,0x5
    80003c4c:	60850513          	addi	a0,a0,1544 # 80009250 <_ZTV12ConsumerSync+0x68>
    80003c50:	fffff097          	auipc	ra,0xfffff
    80003c54:	0f4080e7          	jalr	244(ra) # 80002d44 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80003c58:	00700313          	li	t1,7
    thread_dispatch();
    80003c5c:	00002097          	auipc	ra,0x2
    80003c60:	cd4080e7          	jalr	-812(ra) # 80005930 <_Z15thread_dispatchv>

    uint64 t1 = 0;
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80003c64:	00030913          	mv	s2,t1

    printString("C: t1="); printInt(t1); printString("\n");
    80003c68:	00005517          	auipc	a0,0x5
    80003c6c:	5f850513          	addi	a0,a0,1528 # 80009260 <_ZTV12ConsumerSync+0x78>
    80003c70:	fffff097          	auipc	ra,0xfffff
    80003c74:	0d4080e7          	jalr	212(ra) # 80002d44 <_Z11printStringPKc>
    80003c78:	00000613          	li	a2,0
    80003c7c:	00a00593          	li	a1,10
    80003c80:	0009051b          	sext.w	a0,s2
    80003c84:	fffff097          	auipc	ra,0xfffff
    80003c88:	270080e7          	jalr	624(ra) # 80002ef4 <_Z8printIntiii>
    80003c8c:	00006517          	auipc	a0,0x6
    80003c90:	88450513          	addi	a0,a0,-1916 # 80009510 <_ZTV7WorkerD+0x168>
    80003c94:	fffff097          	auipc	ra,0xfffff
    80003c98:	0b0080e7          	jalr	176(ra) # 80002d44 <_Z11printStringPKc>

    uint64 result = fibonacci(12);
    80003c9c:	00c00513          	li	a0,12
    80003ca0:	00000097          	auipc	ra,0x0
    80003ca4:	d30080e7          	jalr	-720(ra) # 800039d0 <_ZL9fibonaccim>
    80003ca8:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80003cac:	00005517          	auipc	a0,0x5
    80003cb0:	5bc50513          	addi	a0,a0,1468 # 80009268 <_ZTV12ConsumerSync+0x80>
    80003cb4:	fffff097          	auipc	ra,0xfffff
    80003cb8:	090080e7          	jalr	144(ra) # 80002d44 <_Z11printStringPKc>
    80003cbc:	00000613          	li	a2,0
    80003cc0:	00a00593          	li	a1,10
    80003cc4:	0009051b          	sext.w	a0,s2
    80003cc8:	fffff097          	auipc	ra,0xfffff
    80003ccc:	22c080e7          	jalr	556(ra) # 80002ef4 <_Z8printIntiii>
    80003cd0:	00006517          	auipc	a0,0x6
    80003cd4:	84050513          	addi	a0,a0,-1984 # 80009510 <_ZTV7WorkerD+0x168>
    80003cd8:	fffff097          	auipc	ra,0xfffff
    80003cdc:	06c080e7          	jalr	108(ra) # 80002d44 <_Z11printStringPKc>
    80003ce0:	0400006f          	j	80003d20 <_ZN7WorkerC11workerBodyCEPv+0x13c>

    for (; i < 6; i++) {
        printString("C: i="); printInt(i); printString("\n");
    80003ce4:	00005517          	auipc	a0,0x5
    80003ce8:	56450513          	addi	a0,a0,1380 # 80009248 <_ZTV12ConsumerSync+0x60>
    80003cec:	fffff097          	auipc	ra,0xfffff
    80003cf0:	058080e7          	jalr	88(ra) # 80002d44 <_Z11printStringPKc>
    80003cf4:	00000613          	li	a2,0
    80003cf8:	00a00593          	li	a1,10
    80003cfc:	00048513          	mv	a0,s1
    80003d00:	fffff097          	auipc	ra,0xfffff
    80003d04:	1f4080e7          	jalr	500(ra) # 80002ef4 <_Z8printIntiii>
    80003d08:	00006517          	auipc	a0,0x6
    80003d0c:	80850513          	addi	a0,a0,-2040 # 80009510 <_ZTV7WorkerD+0x168>
    80003d10:	fffff097          	auipc	ra,0xfffff
    80003d14:	034080e7          	jalr	52(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 6; i++) {
    80003d18:	0014849b          	addiw	s1,s1,1
    80003d1c:	0ff4f493          	andi	s1,s1,255
    80003d20:	00500793          	li	a5,5
    80003d24:	fc97f0e3          	bgeu	a5,s1,80003ce4 <_ZN7WorkerC11workerBodyCEPv+0x100>
    }

    printString("A finished!\n");
    80003d28:	00005517          	auipc	a0,0x5
    80003d2c:	55050513          	addi	a0,a0,1360 # 80009278 <_ZTV12ConsumerSync+0x90>
    80003d30:	fffff097          	auipc	ra,0xfffff
    80003d34:	014080e7          	jalr	20(ra) # 80002d44 <_Z11printStringPKc>
    finishedC = true;
    80003d38:	00100793          	li	a5,1
    80003d3c:	00008717          	auipc	a4,0x8
    80003d40:	98f70ba3          	sb	a5,-1641(a4) # 8000b6d3 <_ZL9finishedC>
    thread_dispatch();
    80003d44:	00002097          	auipc	ra,0x2
    80003d48:	bec080e7          	jalr	-1044(ra) # 80005930 <_Z15thread_dispatchv>
}
    80003d4c:	01813083          	ld	ra,24(sp)
    80003d50:	01013403          	ld	s0,16(sp)
    80003d54:	00813483          	ld	s1,8(sp)
    80003d58:	00013903          	ld	s2,0(sp)
    80003d5c:	02010113          	addi	sp,sp,32
    80003d60:	00008067          	ret

0000000080003d64 <_ZN7WorkerD11workerBodyDEPv>:

void WorkerD::workerBodyD(void* arg) {
    80003d64:	fe010113          	addi	sp,sp,-32
    80003d68:	00113c23          	sd	ra,24(sp)
    80003d6c:	00813823          	sd	s0,16(sp)
    80003d70:	00913423          	sd	s1,8(sp)
    80003d74:	01213023          	sd	s2,0(sp)
    80003d78:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80003d7c:	00a00493          	li	s1,10
    80003d80:	0400006f          	j	80003dc0 <_ZN7WorkerD11workerBodyDEPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003d84:	00005517          	auipc	a0,0x5
    80003d88:	48c50513          	addi	a0,a0,1164 # 80009210 <_ZTV12ConsumerSync+0x28>
    80003d8c:	fffff097          	auipc	ra,0xfffff
    80003d90:	fb8080e7          	jalr	-72(ra) # 80002d44 <_Z11printStringPKc>
    80003d94:	00000613          	li	a2,0
    80003d98:	00a00593          	li	a1,10
    80003d9c:	00048513          	mv	a0,s1
    80003da0:	fffff097          	auipc	ra,0xfffff
    80003da4:	154080e7          	jalr	340(ra) # 80002ef4 <_Z8printIntiii>
    80003da8:	00005517          	auipc	a0,0x5
    80003dac:	76850513          	addi	a0,a0,1896 # 80009510 <_ZTV7WorkerD+0x168>
    80003db0:	fffff097          	auipc	ra,0xfffff
    80003db4:	f94080e7          	jalr	-108(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 13; i++) {
    80003db8:	0014849b          	addiw	s1,s1,1
    80003dbc:	0ff4f493          	andi	s1,s1,255
    80003dc0:	00c00793          	li	a5,12
    80003dc4:	fc97f0e3          	bgeu	a5,s1,80003d84 <_ZN7WorkerD11workerBodyDEPv+0x20>
    }

    printString("D: dispatch\n");
    80003dc8:	00005517          	auipc	a0,0x5
    80003dcc:	45050513          	addi	a0,a0,1104 # 80009218 <_ZTV12ConsumerSync+0x30>
    80003dd0:	fffff097          	auipc	ra,0xfffff
    80003dd4:	f74080e7          	jalr	-140(ra) # 80002d44 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80003dd8:	00500313          	li	t1,5
    thread_dispatch();
    80003ddc:	00002097          	auipc	ra,0x2
    80003de0:	b54080e7          	jalr	-1196(ra) # 80005930 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    80003de4:	01000513          	li	a0,16
    80003de8:	00000097          	auipc	ra,0x0
    80003dec:	be8080e7          	jalr	-1048(ra) # 800039d0 <_ZL9fibonaccim>
    80003df0:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80003df4:	00005517          	auipc	a0,0x5
    80003df8:	43450513          	addi	a0,a0,1076 # 80009228 <_ZTV12ConsumerSync+0x40>
    80003dfc:	fffff097          	auipc	ra,0xfffff
    80003e00:	f48080e7          	jalr	-184(ra) # 80002d44 <_Z11printStringPKc>
    80003e04:	00000613          	li	a2,0
    80003e08:	00a00593          	li	a1,10
    80003e0c:	0009051b          	sext.w	a0,s2
    80003e10:	fffff097          	auipc	ra,0xfffff
    80003e14:	0e4080e7          	jalr	228(ra) # 80002ef4 <_Z8printIntiii>
    80003e18:	00005517          	auipc	a0,0x5
    80003e1c:	6f850513          	addi	a0,a0,1784 # 80009510 <_ZTV7WorkerD+0x168>
    80003e20:	fffff097          	auipc	ra,0xfffff
    80003e24:	f24080e7          	jalr	-220(ra) # 80002d44 <_Z11printStringPKc>
    80003e28:	0400006f          	j	80003e68 <_ZN7WorkerD11workerBodyDEPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003e2c:	00005517          	auipc	a0,0x5
    80003e30:	3e450513          	addi	a0,a0,996 # 80009210 <_ZTV12ConsumerSync+0x28>
    80003e34:	fffff097          	auipc	ra,0xfffff
    80003e38:	f10080e7          	jalr	-240(ra) # 80002d44 <_Z11printStringPKc>
    80003e3c:	00000613          	li	a2,0
    80003e40:	00a00593          	li	a1,10
    80003e44:	00048513          	mv	a0,s1
    80003e48:	fffff097          	auipc	ra,0xfffff
    80003e4c:	0ac080e7          	jalr	172(ra) # 80002ef4 <_Z8printIntiii>
    80003e50:	00005517          	auipc	a0,0x5
    80003e54:	6c050513          	addi	a0,a0,1728 # 80009510 <_ZTV7WorkerD+0x168>
    80003e58:	fffff097          	auipc	ra,0xfffff
    80003e5c:	eec080e7          	jalr	-276(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 16; i++) {
    80003e60:	0014849b          	addiw	s1,s1,1
    80003e64:	0ff4f493          	andi	s1,s1,255
    80003e68:	00f00793          	li	a5,15
    80003e6c:	fc97f0e3          	bgeu	a5,s1,80003e2c <_ZN7WorkerD11workerBodyDEPv+0xc8>
    }

    printString("D finished!\n");
    80003e70:	00005517          	auipc	a0,0x5
    80003e74:	3c850513          	addi	a0,a0,968 # 80009238 <_ZTV12ConsumerSync+0x50>
    80003e78:	fffff097          	auipc	ra,0xfffff
    80003e7c:	ecc080e7          	jalr	-308(ra) # 80002d44 <_Z11printStringPKc>
    finishedD = true;
    80003e80:	00100793          	li	a5,1
    80003e84:	00008717          	auipc	a4,0x8
    80003e88:	84f70723          	sb	a5,-1970(a4) # 8000b6d2 <_ZL9finishedD>
    thread_dispatch();
    80003e8c:	00002097          	auipc	ra,0x2
    80003e90:	aa4080e7          	jalr	-1372(ra) # 80005930 <_Z15thread_dispatchv>
}
    80003e94:	01813083          	ld	ra,24(sp)
    80003e98:	01013403          	ld	s0,16(sp)
    80003e9c:	00813483          	ld	s1,8(sp)
    80003ea0:	00013903          	ld	s2,0(sp)
    80003ea4:	02010113          	addi	sp,sp,32
    80003ea8:	00008067          	ret

0000000080003eac <_Z20Threads_CPP_API_testv>:


void Threads_CPP_API_test() {
    80003eac:	fc010113          	addi	sp,sp,-64
    80003eb0:	02113c23          	sd	ra,56(sp)
    80003eb4:	02813823          	sd	s0,48(sp)
    80003eb8:	02913423          	sd	s1,40(sp)
    80003ebc:	03213023          	sd	s2,32(sp)
    80003ec0:	04010413          	addi	s0,sp,64
    Thread* threads[4];

    threads[0] = new WorkerA();
    80003ec4:	02000513          	li	a0,32
    80003ec8:	00002097          	auipc	ra,0x2
    80003ecc:	c74080e7          	jalr	-908(ra) # 80005b3c <_Znwm>
    80003ed0:	00050493          	mv	s1,a0
    WorkerA():Thread() {}
    80003ed4:	00002097          	auipc	ra,0x2
    80003ed8:	db8080e7          	jalr	-584(ra) # 80005c8c <_ZN6ThreadC1Ev>
    80003edc:	00005797          	auipc	a5,0x5
    80003ee0:	46478793          	addi	a5,a5,1124 # 80009340 <_ZTV7WorkerA+0x10>
    80003ee4:	00f4b023          	sd	a5,0(s1)
    threads[0] = new WorkerA();
    80003ee8:	fc943023          	sd	s1,-64(s0)
    printString("ThreadA created\n");
    80003eec:	00005517          	auipc	a0,0x5
    80003ef0:	3bc50513          	addi	a0,a0,956 # 800092a8 <_ZTV12ConsumerSync+0xc0>
    80003ef4:	fffff097          	auipc	ra,0xfffff
    80003ef8:	e50080e7          	jalr	-432(ra) # 80002d44 <_Z11printStringPKc>

    threads[1] = new WorkerB();
    80003efc:	02000513          	li	a0,32
    80003f00:	00002097          	auipc	ra,0x2
    80003f04:	c3c080e7          	jalr	-964(ra) # 80005b3c <_Znwm>
    80003f08:	00050493          	mv	s1,a0
    WorkerB():Thread() {}
    80003f0c:	00002097          	auipc	ra,0x2
    80003f10:	d80080e7          	jalr	-640(ra) # 80005c8c <_ZN6ThreadC1Ev>
    80003f14:	00005797          	auipc	a5,0x5
    80003f18:	45478793          	addi	a5,a5,1108 # 80009368 <_ZTV7WorkerB+0x10>
    80003f1c:	00f4b023          	sd	a5,0(s1)
    threads[1] = new WorkerB();
    80003f20:	fc943423          	sd	s1,-56(s0)
    printString("ThreadB created\n");
    80003f24:	00005517          	auipc	a0,0x5
    80003f28:	39c50513          	addi	a0,a0,924 # 800092c0 <_ZTV12ConsumerSync+0xd8>
    80003f2c:	fffff097          	auipc	ra,0xfffff
    80003f30:	e18080e7          	jalr	-488(ra) # 80002d44 <_Z11printStringPKc>

    threads[2] = new WorkerC();
    80003f34:	02000513          	li	a0,32
    80003f38:	00002097          	auipc	ra,0x2
    80003f3c:	c04080e7          	jalr	-1020(ra) # 80005b3c <_Znwm>
    80003f40:	00050493          	mv	s1,a0
    WorkerC():Thread() {}
    80003f44:	00002097          	auipc	ra,0x2
    80003f48:	d48080e7          	jalr	-696(ra) # 80005c8c <_ZN6ThreadC1Ev>
    80003f4c:	00005797          	auipc	a5,0x5
    80003f50:	44478793          	addi	a5,a5,1092 # 80009390 <_ZTV7WorkerC+0x10>
    80003f54:	00f4b023          	sd	a5,0(s1)
    threads[2] = new WorkerC();
    80003f58:	fc943823          	sd	s1,-48(s0)
    printString("ThreadC created\n");
    80003f5c:	00005517          	auipc	a0,0x5
    80003f60:	37c50513          	addi	a0,a0,892 # 800092d8 <_ZTV12ConsumerSync+0xf0>
    80003f64:	fffff097          	auipc	ra,0xfffff
    80003f68:	de0080e7          	jalr	-544(ra) # 80002d44 <_Z11printStringPKc>

    threads[3] = new WorkerD();
    80003f6c:	02000513          	li	a0,32
    80003f70:	00002097          	auipc	ra,0x2
    80003f74:	bcc080e7          	jalr	-1076(ra) # 80005b3c <_Znwm>
    80003f78:	00050493          	mv	s1,a0
    WorkerD():Thread() {}
    80003f7c:	00002097          	auipc	ra,0x2
    80003f80:	d10080e7          	jalr	-752(ra) # 80005c8c <_ZN6ThreadC1Ev>
    80003f84:	00005797          	auipc	a5,0x5
    80003f88:	43478793          	addi	a5,a5,1076 # 800093b8 <_ZTV7WorkerD+0x10>
    80003f8c:	00f4b023          	sd	a5,0(s1)
    threads[3] = new WorkerD();
    80003f90:	fc943c23          	sd	s1,-40(s0)
    printString("ThreadD created\n");
    80003f94:	00005517          	auipc	a0,0x5
    80003f98:	35c50513          	addi	a0,a0,860 # 800092f0 <_ZTV12ConsumerSync+0x108>
    80003f9c:	fffff097          	auipc	ra,0xfffff
    80003fa0:	da8080e7          	jalr	-600(ra) # 80002d44 <_Z11printStringPKc>

    for(int i=0; i<4; i++) {
    80003fa4:	00000493          	li	s1,0
    80003fa8:	00300793          	li	a5,3
    80003fac:	0297c663          	blt	a5,s1,80003fd8 <_Z20Threads_CPP_API_testv+0x12c>
        threads[i]->start();
    80003fb0:	00349793          	slli	a5,s1,0x3
    80003fb4:	fe040713          	addi	a4,s0,-32
    80003fb8:	00f707b3          	add	a5,a4,a5
    80003fbc:	fe07b503          	ld	a0,-32(a5)
    80003fc0:	00002097          	auipc	ra,0x2
    80003fc4:	d04080e7          	jalr	-764(ra) # 80005cc4 <_ZN6Thread5startEv>
    for(int i=0; i<4; i++) {
    80003fc8:	0014849b          	addiw	s1,s1,1
    80003fcc:	fddff06f          	j	80003fa8 <_Z20Threads_CPP_API_testv+0xfc>
    }

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        Thread::dispatch();
    80003fd0:	00002097          	auipc	ra,0x2
    80003fd4:	d28080e7          	jalr	-728(ra) # 80005cf8 <_ZN6Thread8dispatchEv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80003fd8:	00007797          	auipc	a5,0x7
    80003fdc:	6fd7c783          	lbu	a5,1789(a5) # 8000b6d5 <_ZL9finishedA>
    80003fe0:	fe0788e3          	beqz	a5,80003fd0 <_Z20Threads_CPP_API_testv+0x124>
    80003fe4:	00007797          	auipc	a5,0x7
    80003fe8:	6f07c783          	lbu	a5,1776(a5) # 8000b6d4 <_ZL9finishedB>
    80003fec:	fe0782e3          	beqz	a5,80003fd0 <_Z20Threads_CPP_API_testv+0x124>
    80003ff0:	00007797          	auipc	a5,0x7
    80003ff4:	6e37c783          	lbu	a5,1763(a5) # 8000b6d3 <_ZL9finishedC>
    80003ff8:	fc078ce3          	beqz	a5,80003fd0 <_Z20Threads_CPP_API_testv+0x124>
    80003ffc:	00007797          	auipc	a5,0x7
    80004000:	6d67c783          	lbu	a5,1750(a5) # 8000b6d2 <_ZL9finishedD>
    80004004:	fc0786e3          	beqz	a5,80003fd0 <_Z20Threads_CPP_API_testv+0x124>
    80004008:	fc040493          	addi	s1,s0,-64
    8000400c:	0080006f          	j	80004014 <_Z20Threads_CPP_API_testv+0x168>
    }

    for (auto thread: threads) { delete thread; }
    80004010:	00848493          	addi	s1,s1,8
    80004014:	fe040793          	addi	a5,s0,-32
    80004018:	08f48663          	beq	s1,a5,800040a4 <_Z20Threads_CPP_API_testv+0x1f8>
    8000401c:	0004b503          	ld	a0,0(s1)
    80004020:	fe0508e3          	beqz	a0,80004010 <_Z20Threads_CPP_API_testv+0x164>
    80004024:	00053783          	ld	a5,0(a0)
    80004028:	0107b783          	ld	a5,16(a5)
    8000402c:	000780e7          	jalr	a5
    80004030:	fe1ff06f          	j	80004010 <_Z20Threads_CPP_API_testv+0x164>
    threads[0] = new WorkerA();
    80004034:	00050913          	mv	s2,a0
    80004038:	00048513          	mv	a0,s1
    8000403c:	00002097          	auipc	ra,0x2
    80004040:	b50080e7          	jalr	-1200(ra) # 80005b8c <_ZdlPv>
    80004044:	00090513          	mv	a0,s2
    80004048:	00008097          	auipc	ra,0x8
    8000404c:	7e0080e7          	jalr	2016(ra) # 8000c828 <_Unwind_Resume>
    threads[1] = new WorkerB();
    80004050:	00050913          	mv	s2,a0
    80004054:	00048513          	mv	a0,s1
    80004058:	00002097          	auipc	ra,0x2
    8000405c:	b34080e7          	jalr	-1228(ra) # 80005b8c <_ZdlPv>
    80004060:	00090513          	mv	a0,s2
    80004064:	00008097          	auipc	ra,0x8
    80004068:	7c4080e7          	jalr	1988(ra) # 8000c828 <_Unwind_Resume>
    threads[2] = new WorkerC();
    8000406c:	00050913          	mv	s2,a0
    80004070:	00048513          	mv	a0,s1
    80004074:	00002097          	auipc	ra,0x2
    80004078:	b18080e7          	jalr	-1256(ra) # 80005b8c <_ZdlPv>
    8000407c:	00090513          	mv	a0,s2
    80004080:	00008097          	auipc	ra,0x8
    80004084:	7a8080e7          	jalr	1960(ra) # 8000c828 <_Unwind_Resume>
    threads[3] = new WorkerD();
    80004088:	00050913          	mv	s2,a0
    8000408c:	00048513          	mv	a0,s1
    80004090:	00002097          	auipc	ra,0x2
    80004094:	afc080e7          	jalr	-1284(ra) # 80005b8c <_ZdlPv>
    80004098:	00090513          	mv	a0,s2
    8000409c:	00008097          	auipc	ra,0x8
    800040a0:	78c080e7          	jalr	1932(ra) # 8000c828 <_Unwind_Resume>
}
    800040a4:	03813083          	ld	ra,56(sp)
    800040a8:	03013403          	ld	s0,48(sp)
    800040ac:	02813483          	ld	s1,40(sp)
    800040b0:	02013903          	ld	s2,32(sp)
    800040b4:	04010113          	addi	sp,sp,64
    800040b8:	00008067          	ret

00000000800040bc <_ZN7WorkerAD1Ev>:
class WorkerA: public Thread {
    800040bc:	ff010113          	addi	sp,sp,-16
    800040c0:	00113423          	sd	ra,8(sp)
    800040c4:	00813023          	sd	s0,0(sp)
    800040c8:	01010413          	addi	s0,sp,16
    800040cc:	00005797          	auipc	a5,0x5
    800040d0:	27478793          	addi	a5,a5,628 # 80009340 <_ZTV7WorkerA+0x10>
    800040d4:	00f53023          	sd	a5,0(a0)
    800040d8:	00002097          	auipc	ra,0x2
    800040dc:	9dc080e7          	jalr	-1572(ra) # 80005ab4 <_ZN6ThreadD1Ev>
    800040e0:	00813083          	ld	ra,8(sp)
    800040e4:	00013403          	ld	s0,0(sp)
    800040e8:	01010113          	addi	sp,sp,16
    800040ec:	00008067          	ret

00000000800040f0 <_ZN7WorkerAD0Ev>:
    800040f0:	fe010113          	addi	sp,sp,-32
    800040f4:	00113c23          	sd	ra,24(sp)
    800040f8:	00813823          	sd	s0,16(sp)
    800040fc:	00913423          	sd	s1,8(sp)
    80004100:	02010413          	addi	s0,sp,32
    80004104:	00050493          	mv	s1,a0
    80004108:	00005797          	auipc	a5,0x5
    8000410c:	23878793          	addi	a5,a5,568 # 80009340 <_ZTV7WorkerA+0x10>
    80004110:	00f53023          	sd	a5,0(a0)
    80004114:	00002097          	auipc	ra,0x2
    80004118:	9a0080e7          	jalr	-1632(ra) # 80005ab4 <_ZN6ThreadD1Ev>
    8000411c:	00048513          	mv	a0,s1
    80004120:	00002097          	auipc	ra,0x2
    80004124:	a6c080e7          	jalr	-1428(ra) # 80005b8c <_ZdlPv>
    80004128:	01813083          	ld	ra,24(sp)
    8000412c:	01013403          	ld	s0,16(sp)
    80004130:	00813483          	ld	s1,8(sp)
    80004134:	02010113          	addi	sp,sp,32
    80004138:	00008067          	ret

000000008000413c <_ZN7WorkerBD1Ev>:
class WorkerB: public Thread {
    8000413c:	ff010113          	addi	sp,sp,-16
    80004140:	00113423          	sd	ra,8(sp)
    80004144:	00813023          	sd	s0,0(sp)
    80004148:	01010413          	addi	s0,sp,16
    8000414c:	00005797          	auipc	a5,0x5
    80004150:	21c78793          	addi	a5,a5,540 # 80009368 <_ZTV7WorkerB+0x10>
    80004154:	00f53023          	sd	a5,0(a0)
    80004158:	00002097          	auipc	ra,0x2
    8000415c:	95c080e7          	jalr	-1700(ra) # 80005ab4 <_ZN6ThreadD1Ev>
    80004160:	00813083          	ld	ra,8(sp)
    80004164:	00013403          	ld	s0,0(sp)
    80004168:	01010113          	addi	sp,sp,16
    8000416c:	00008067          	ret

0000000080004170 <_ZN7WorkerBD0Ev>:
    80004170:	fe010113          	addi	sp,sp,-32
    80004174:	00113c23          	sd	ra,24(sp)
    80004178:	00813823          	sd	s0,16(sp)
    8000417c:	00913423          	sd	s1,8(sp)
    80004180:	02010413          	addi	s0,sp,32
    80004184:	00050493          	mv	s1,a0
    80004188:	00005797          	auipc	a5,0x5
    8000418c:	1e078793          	addi	a5,a5,480 # 80009368 <_ZTV7WorkerB+0x10>
    80004190:	00f53023          	sd	a5,0(a0)
    80004194:	00002097          	auipc	ra,0x2
    80004198:	920080e7          	jalr	-1760(ra) # 80005ab4 <_ZN6ThreadD1Ev>
    8000419c:	00048513          	mv	a0,s1
    800041a0:	00002097          	auipc	ra,0x2
    800041a4:	9ec080e7          	jalr	-1556(ra) # 80005b8c <_ZdlPv>
    800041a8:	01813083          	ld	ra,24(sp)
    800041ac:	01013403          	ld	s0,16(sp)
    800041b0:	00813483          	ld	s1,8(sp)
    800041b4:	02010113          	addi	sp,sp,32
    800041b8:	00008067          	ret

00000000800041bc <_ZN7WorkerCD1Ev>:
class WorkerC: public Thread {
    800041bc:	ff010113          	addi	sp,sp,-16
    800041c0:	00113423          	sd	ra,8(sp)
    800041c4:	00813023          	sd	s0,0(sp)
    800041c8:	01010413          	addi	s0,sp,16
    800041cc:	00005797          	auipc	a5,0x5
    800041d0:	1c478793          	addi	a5,a5,452 # 80009390 <_ZTV7WorkerC+0x10>
    800041d4:	00f53023          	sd	a5,0(a0)
    800041d8:	00002097          	auipc	ra,0x2
    800041dc:	8dc080e7          	jalr	-1828(ra) # 80005ab4 <_ZN6ThreadD1Ev>
    800041e0:	00813083          	ld	ra,8(sp)
    800041e4:	00013403          	ld	s0,0(sp)
    800041e8:	01010113          	addi	sp,sp,16
    800041ec:	00008067          	ret

00000000800041f0 <_ZN7WorkerCD0Ev>:
    800041f0:	fe010113          	addi	sp,sp,-32
    800041f4:	00113c23          	sd	ra,24(sp)
    800041f8:	00813823          	sd	s0,16(sp)
    800041fc:	00913423          	sd	s1,8(sp)
    80004200:	02010413          	addi	s0,sp,32
    80004204:	00050493          	mv	s1,a0
    80004208:	00005797          	auipc	a5,0x5
    8000420c:	18878793          	addi	a5,a5,392 # 80009390 <_ZTV7WorkerC+0x10>
    80004210:	00f53023          	sd	a5,0(a0)
    80004214:	00002097          	auipc	ra,0x2
    80004218:	8a0080e7          	jalr	-1888(ra) # 80005ab4 <_ZN6ThreadD1Ev>
    8000421c:	00048513          	mv	a0,s1
    80004220:	00002097          	auipc	ra,0x2
    80004224:	96c080e7          	jalr	-1684(ra) # 80005b8c <_ZdlPv>
    80004228:	01813083          	ld	ra,24(sp)
    8000422c:	01013403          	ld	s0,16(sp)
    80004230:	00813483          	ld	s1,8(sp)
    80004234:	02010113          	addi	sp,sp,32
    80004238:	00008067          	ret

000000008000423c <_ZN7WorkerDD1Ev>:
class WorkerD: public Thread {
    8000423c:	ff010113          	addi	sp,sp,-16
    80004240:	00113423          	sd	ra,8(sp)
    80004244:	00813023          	sd	s0,0(sp)
    80004248:	01010413          	addi	s0,sp,16
    8000424c:	00005797          	auipc	a5,0x5
    80004250:	16c78793          	addi	a5,a5,364 # 800093b8 <_ZTV7WorkerD+0x10>
    80004254:	00f53023          	sd	a5,0(a0)
    80004258:	00002097          	auipc	ra,0x2
    8000425c:	85c080e7          	jalr	-1956(ra) # 80005ab4 <_ZN6ThreadD1Ev>
    80004260:	00813083          	ld	ra,8(sp)
    80004264:	00013403          	ld	s0,0(sp)
    80004268:	01010113          	addi	sp,sp,16
    8000426c:	00008067          	ret

0000000080004270 <_ZN7WorkerDD0Ev>:
    80004270:	fe010113          	addi	sp,sp,-32
    80004274:	00113c23          	sd	ra,24(sp)
    80004278:	00813823          	sd	s0,16(sp)
    8000427c:	00913423          	sd	s1,8(sp)
    80004280:	02010413          	addi	s0,sp,32
    80004284:	00050493          	mv	s1,a0
    80004288:	00005797          	auipc	a5,0x5
    8000428c:	13078793          	addi	a5,a5,304 # 800093b8 <_ZTV7WorkerD+0x10>
    80004290:	00f53023          	sd	a5,0(a0)
    80004294:	00002097          	auipc	ra,0x2
    80004298:	820080e7          	jalr	-2016(ra) # 80005ab4 <_ZN6ThreadD1Ev>
    8000429c:	00048513          	mv	a0,s1
    800042a0:	00002097          	auipc	ra,0x2
    800042a4:	8ec080e7          	jalr	-1812(ra) # 80005b8c <_ZdlPv>
    800042a8:	01813083          	ld	ra,24(sp)
    800042ac:	01013403          	ld	s0,16(sp)
    800042b0:	00813483          	ld	s1,8(sp)
    800042b4:	02010113          	addi	sp,sp,32
    800042b8:	00008067          	ret

00000000800042bc <_ZN7WorkerA3runEv>:
    void run() override {
    800042bc:	ff010113          	addi	sp,sp,-16
    800042c0:	00113423          	sd	ra,8(sp)
    800042c4:	00813023          	sd	s0,0(sp)
    800042c8:	01010413          	addi	s0,sp,16
        workerBodyA(nullptr);
    800042cc:	00000593          	li	a1,0
    800042d0:	fffff097          	auipc	ra,0xfffff
    800042d4:	774080e7          	jalr	1908(ra) # 80003a44 <_ZN7WorkerA11workerBodyAEPv>
    }
    800042d8:	00813083          	ld	ra,8(sp)
    800042dc:	00013403          	ld	s0,0(sp)
    800042e0:	01010113          	addi	sp,sp,16
    800042e4:	00008067          	ret

00000000800042e8 <_ZN7WorkerB3runEv>:
    void run() override {
    800042e8:	ff010113          	addi	sp,sp,-16
    800042ec:	00113423          	sd	ra,8(sp)
    800042f0:	00813023          	sd	s0,0(sp)
    800042f4:	01010413          	addi	s0,sp,16
        workerBodyB(nullptr);
    800042f8:	00000593          	li	a1,0
    800042fc:	00000097          	auipc	ra,0x0
    80004300:	814080e7          	jalr	-2028(ra) # 80003b10 <_ZN7WorkerB11workerBodyBEPv>
    }
    80004304:	00813083          	ld	ra,8(sp)
    80004308:	00013403          	ld	s0,0(sp)
    8000430c:	01010113          	addi	sp,sp,16
    80004310:	00008067          	ret

0000000080004314 <_ZN7WorkerC3runEv>:
    void run() override {
    80004314:	ff010113          	addi	sp,sp,-16
    80004318:	00113423          	sd	ra,8(sp)
    8000431c:	00813023          	sd	s0,0(sp)
    80004320:	01010413          	addi	s0,sp,16
        workerBodyC(nullptr);
    80004324:	00000593          	li	a1,0
    80004328:	00000097          	auipc	ra,0x0
    8000432c:	8bc080e7          	jalr	-1860(ra) # 80003be4 <_ZN7WorkerC11workerBodyCEPv>
    }
    80004330:	00813083          	ld	ra,8(sp)
    80004334:	00013403          	ld	s0,0(sp)
    80004338:	01010113          	addi	sp,sp,16
    8000433c:	00008067          	ret

0000000080004340 <_ZN7WorkerD3runEv>:
    void run() override {
    80004340:	ff010113          	addi	sp,sp,-16
    80004344:	00113423          	sd	ra,8(sp)
    80004348:	00813023          	sd	s0,0(sp)
    8000434c:	01010413          	addi	s0,sp,16
        workerBodyD(nullptr);
    80004350:	00000593          	li	a1,0
    80004354:	00000097          	auipc	ra,0x0
    80004358:	a10080e7          	jalr	-1520(ra) # 80003d64 <_ZN7WorkerD11workerBodyDEPv>
    }
    8000435c:	00813083          	ld	ra,8(sp)
    80004360:	00013403          	ld	s0,0(sp)
    80004364:	01010113          	addi	sp,sp,16
    80004368:	00008067          	ret

000000008000436c <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    8000436c:	fe010113          	addi	sp,sp,-32
    80004370:	00113c23          	sd	ra,24(sp)
    80004374:	00813823          	sd	s0,16(sp)
    80004378:	00913423          	sd	s1,8(sp)
    8000437c:	01213023          	sd	s2,0(sp)
    80004380:	02010413          	addi	s0,sp,32
    80004384:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80004388:	00100793          	li	a5,1
    8000438c:	02a7f863          	bgeu	a5,a0,800043bc <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80004390:	00a00793          	li	a5,10
    80004394:	02f577b3          	remu	a5,a0,a5
    80004398:	02078e63          	beqz	a5,800043d4 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    8000439c:	fff48513          	addi	a0,s1,-1
    800043a0:	00000097          	auipc	ra,0x0
    800043a4:	fcc080e7          	jalr	-52(ra) # 8000436c <_ZL9fibonaccim>
    800043a8:	00050913          	mv	s2,a0
    800043ac:	ffe48513          	addi	a0,s1,-2
    800043b0:	00000097          	auipc	ra,0x0
    800043b4:	fbc080e7          	jalr	-68(ra) # 8000436c <_ZL9fibonaccim>
    800043b8:	00a90533          	add	a0,s2,a0
}
    800043bc:	01813083          	ld	ra,24(sp)
    800043c0:	01013403          	ld	s0,16(sp)
    800043c4:	00813483          	ld	s1,8(sp)
    800043c8:	00013903          	ld	s2,0(sp)
    800043cc:	02010113          	addi	sp,sp,32
    800043d0:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    800043d4:	00001097          	auipc	ra,0x1
    800043d8:	55c080e7          	jalr	1372(ra) # 80005930 <_Z15thread_dispatchv>
    800043dc:	fc1ff06f          	j	8000439c <_ZL9fibonaccim+0x30>

00000000800043e0 <_ZL11workerBodyDPv>:
    printString("A finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    800043e0:	fe010113          	addi	sp,sp,-32
    800043e4:	00113c23          	sd	ra,24(sp)
    800043e8:	00813823          	sd	s0,16(sp)
    800043ec:	00913423          	sd	s1,8(sp)
    800043f0:	01213023          	sd	s2,0(sp)
    800043f4:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    800043f8:	00a00493          	li	s1,10
    800043fc:	0400006f          	j	8000443c <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80004400:	00005517          	auipc	a0,0x5
    80004404:	e1050513          	addi	a0,a0,-496 # 80009210 <_ZTV12ConsumerSync+0x28>
    80004408:	fffff097          	auipc	ra,0xfffff
    8000440c:	93c080e7          	jalr	-1732(ra) # 80002d44 <_Z11printStringPKc>
    80004410:	00000613          	li	a2,0
    80004414:	00a00593          	li	a1,10
    80004418:	00048513          	mv	a0,s1
    8000441c:	fffff097          	auipc	ra,0xfffff
    80004420:	ad8080e7          	jalr	-1320(ra) # 80002ef4 <_Z8printIntiii>
    80004424:	00005517          	auipc	a0,0x5
    80004428:	0ec50513          	addi	a0,a0,236 # 80009510 <_ZTV7WorkerD+0x168>
    8000442c:	fffff097          	auipc	ra,0xfffff
    80004430:	918080e7          	jalr	-1768(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 13; i++) {
    80004434:	0014849b          	addiw	s1,s1,1
    80004438:	0ff4f493          	andi	s1,s1,255
    8000443c:	00c00793          	li	a5,12
    80004440:	fc97f0e3          	bgeu	a5,s1,80004400 <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    80004444:	00005517          	auipc	a0,0x5
    80004448:	dd450513          	addi	a0,a0,-556 # 80009218 <_ZTV12ConsumerSync+0x30>
    8000444c:	fffff097          	auipc	ra,0xfffff
    80004450:	8f8080e7          	jalr	-1800(ra) # 80002d44 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80004454:	00500313          	li	t1,5
    thread_dispatch();
    80004458:	00001097          	auipc	ra,0x1
    8000445c:	4d8080e7          	jalr	1240(ra) # 80005930 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    80004460:	01000513          	li	a0,16
    80004464:	00000097          	auipc	ra,0x0
    80004468:	f08080e7          	jalr	-248(ra) # 8000436c <_ZL9fibonaccim>
    8000446c:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80004470:	00005517          	auipc	a0,0x5
    80004474:	db850513          	addi	a0,a0,-584 # 80009228 <_ZTV12ConsumerSync+0x40>
    80004478:	fffff097          	auipc	ra,0xfffff
    8000447c:	8cc080e7          	jalr	-1844(ra) # 80002d44 <_Z11printStringPKc>
    80004480:	00000613          	li	a2,0
    80004484:	00a00593          	li	a1,10
    80004488:	0009051b          	sext.w	a0,s2
    8000448c:	fffff097          	auipc	ra,0xfffff
    80004490:	a68080e7          	jalr	-1432(ra) # 80002ef4 <_Z8printIntiii>
    80004494:	00005517          	auipc	a0,0x5
    80004498:	07c50513          	addi	a0,a0,124 # 80009510 <_ZTV7WorkerD+0x168>
    8000449c:	fffff097          	auipc	ra,0xfffff
    800044a0:	8a8080e7          	jalr	-1880(ra) # 80002d44 <_Z11printStringPKc>
    800044a4:	0400006f          	j	800044e4 <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    800044a8:	00005517          	auipc	a0,0x5
    800044ac:	d6850513          	addi	a0,a0,-664 # 80009210 <_ZTV12ConsumerSync+0x28>
    800044b0:	fffff097          	auipc	ra,0xfffff
    800044b4:	894080e7          	jalr	-1900(ra) # 80002d44 <_Z11printStringPKc>
    800044b8:	00000613          	li	a2,0
    800044bc:	00a00593          	li	a1,10
    800044c0:	00048513          	mv	a0,s1
    800044c4:	fffff097          	auipc	ra,0xfffff
    800044c8:	a30080e7          	jalr	-1488(ra) # 80002ef4 <_Z8printIntiii>
    800044cc:	00005517          	auipc	a0,0x5
    800044d0:	04450513          	addi	a0,a0,68 # 80009510 <_ZTV7WorkerD+0x168>
    800044d4:	fffff097          	auipc	ra,0xfffff
    800044d8:	870080e7          	jalr	-1936(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 16; i++) {
    800044dc:	0014849b          	addiw	s1,s1,1
    800044e0:	0ff4f493          	andi	s1,s1,255
    800044e4:	00f00793          	li	a5,15
    800044e8:	fc97f0e3          	bgeu	a5,s1,800044a8 <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    800044ec:	00005517          	auipc	a0,0x5
    800044f0:	d4c50513          	addi	a0,a0,-692 # 80009238 <_ZTV12ConsumerSync+0x50>
    800044f4:	fffff097          	auipc	ra,0xfffff
    800044f8:	850080e7          	jalr	-1968(ra) # 80002d44 <_Z11printStringPKc>
    finishedD = true;
    800044fc:	00100793          	li	a5,1
    80004500:	00007717          	auipc	a4,0x7
    80004504:	1cf70b23          	sb	a5,470(a4) # 8000b6d6 <_ZL9finishedD>
    thread_dispatch();
    80004508:	00001097          	auipc	ra,0x1
    8000450c:	428080e7          	jalr	1064(ra) # 80005930 <_Z15thread_dispatchv>
}
    80004510:	01813083          	ld	ra,24(sp)
    80004514:	01013403          	ld	s0,16(sp)
    80004518:	00813483          	ld	s1,8(sp)
    8000451c:	00013903          	ld	s2,0(sp)
    80004520:	02010113          	addi	sp,sp,32
    80004524:	00008067          	ret

0000000080004528 <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    80004528:	fe010113          	addi	sp,sp,-32
    8000452c:	00113c23          	sd	ra,24(sp)
    80004530:	00813823          	sd	s0,16(sp)
    80004534:	00913423          	sd	s1,8(sp)
    80004538:	01213023          	sd	s2,0(sp)
    8000453c:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80004540:	00000493          	li	s1,0
    80004544:	0400006f          	j	80004584 <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    80004548:	00005517          	auipc	a0,0x5
    8000454c:	d0050513          	addi	a0,a0,-768 # 80009248 <_ZTV12ConsumerSync+0x60>
    80004550:	ffffe097          	auipc	ra,0xffffe
    80004554:	7f4080e7          	jalr	2036(ra) # 80002d44 <_Z11printStringPKc>
    80004558:	00000613          	li	a2,0
    8000455c:	00a00593          	li	a1,10
    80004560:	00048513          	mv	a0,s1
    80004564:	fffff097          	auipc	ra,0xfffff
    80004568:	990080e7          	jalr	-1648(ra) # 80002ef4 <_Z8printIntiii>
    8000456c:	00005517          	auipc	a0,0x5
    80004570:	fa450513          	addi	a0,a0,-92 # 80009510 <_ZTV7WorkerD+0x168>
    80004574:	ffffe097          	auipc	ra,0xffffe
    80004578:	7d0080e7          	jalr	2000(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 3; i++) {
    8000457c:	0014849b          	addiw	s1,s1,1
    80004580:	0ff4f493          	andi	s1,s1,255
    80004584:	00200793          	li	a5,2
    80004588:	fc97f0e3          	bgeu	a5,s1,80004548 <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    8000458c:	00005517          	auipc	a0,0x5
    80004590:	cc450513          	addi	a0,a0,-828 # 80009250 <_ZTV12ConsumerSync+0x68>
    80004594:	ffffe097          	auipc	ra,0xffffe
    80004598:	7b0080e7          	jalr	1968(ra) # 80002d44 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    8000459c:	00700313          	li	t1,7
    thread_dispatch();
    800045a0:	00001097          	auipc	ra,0x1
    800045a4:	390080e7          	jalr	912(ra) # 80005930 <_Z15thread_dispatchv>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    800045a8:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    800045ac:	00005517          	auipc	a0,0x5
    800045b0:	cb450513          	addi	a0,a0,-844 # 80009260 <_ZTV12ConsumerSync+0x78>
    800045b4:	ffffe097          	auipc	ra,0xffffe
    800045b8:	790080e7          	jalr	1936(ra) # 80002d44 <_Z11printStringPKc>
    800045bc:	00000613          	li	a2,0
    800045c0:	00a00593          	li	a1,10
    800045c4:	0009051b          	sext.w	a0,s2
    800045c8:	fffff097          	auipc	ra,0xfffff
    800045cc:	92c080e7          	jalr	-1748(ra) # 80002ef4 <_Z8printIntiii>
    800045d0:	00005517          	auipc	a0,0x5
    800045d4:	f4050513          	addi	a0,a0,-192 # 80009510 <_ZTV7WorkerD+0x168>
    800045d8:	ffffe097          	auipc	ra,0xffffe
    800045dc:	76c080e7          	jalr	1900(ra) # 80002d44 <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    800045e0:	00c00513          	li	a0,12
    800045e4:	00000097          	auipc	ra,0x0
    800045e8:	d88080e7          	jalr	-632(ra) # 8000436c <_ZL9fibonaccim>
    800045ec:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    800045f0:	00005517          	auipc	a0,0x5
    800045f4:	c7850513          	addi	a0,a0,-904 # 80009268 <_ZTV12ConsumerSync+0x80>
    800045f8:	ffffe097          	auipc	ra,0xffffe
    800045fc:	74c080e7          	jalr	1868(ra) # 80002d44 <_Z11printStringPKc>
    80004600:	00000613          	li	a2,0
    80004604:	00a00593          	li	a1,10
    80004608:	0009051b          	sext.w	a0,s2
    8000460c:	fffff097          	auipc	ra,0xfffff
    80004610:	8e8080e7          	jalr	-1816(ra) # 80002ef4 <_Z8printIntiii>
    80004614:	00005517          	auipc	a0,0x5
    80004618:	efc50513          	addi	a0,a0,-260 # 80009510 <_ZTV7WorkerD+0x168>
    8000461c:	ffffe097          	auipc	ra,0xffffe
    80004620:	728080e7          	jalr	1832(ra) # 80002d44 <_Z11printStringPKc>
    80004624:	0400006f          	j	80004664 <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    80004628:	00005517          	auipc	a0,0x5
    8000462c:	c2050513          	addi	a0,a0,-992 # 80009248 <_ZTV12ConsumerSync+0x60>
    80004630:	ffffe097          	auipc	ra,0xffffe
    80004634:	714080e7          	jalr	1812(ra) # 80002d44 <_Z11printStringPKc>
    80004638:	00000613          	li	a2,0
    8000463c:	00a00593          	li	a1,10
    80004640:	00048513          	mv	a0,s1
    80004644:	fffff097          	auipc	ra,0xfffff
    80004648:	8b0080e7          	jalr	-1872(ra) # 80002ef4 <_Z8printIntiii>
    8000464c:	00005517          	auipc	a0,0x5
    80004650:	ec450513          	addi	a0,a0,-316 # 80009510 <_ZTV7WorkerD+0x168>
    80004654:	ffffe097          	auipc	ra,0xffffe
    80004658:	6f0080e7          	jalr	1776(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 6; i++) {
    8000465c:	0014849b          	addiw	s1,s1,1
    80004660:	0ff4f493          	andi	s1,s1,255
    80004664:	00500793          	li	a5,5
    80004668:	fc97f0e3          	bgeu	a5,s1,80004628 <_ZL11workerBodyCPv+0x100>
    printString("A finished!\n");
    8000466c:	00005517          	auipc	a0,0x5
    80004670:	c0c50513          	addi	a0,a0,-1012 # 80009278 <_ZTV12ConsumerSync+0x90>
    80004674:	ffffe097          	auipc	ra,0xffffe
    80004678:	6d0080e7          	jalr	1744(ra) # 80002d44 <_Z11printStringPKc>
    finishedC = true;
    8000467c:	00100793          	li	a5,1
    80004680:	00007717          	auipc	a4,0x7
    80004684:	04f70ba3          	sb	a5,87(a4) # 8000b6d7 <_ZL9finishedC>
    thread_dispatch();
    80004688:	00001097          	auipc	ra,0x1
    8000468c:	2a8080e7          	jalr	680(ra) # 80005930 <_Z15thread_dispatchv>
}
    80004690:	01813083          	ld	ra,24(sp)
    80004694:	01013403          	ld	s0,16(sp)
    80004698:	00813483          	ld	s1,8(sp)
    8000469c:	00013903          	ld	s2,0(sp)
    800046a0:	02010113          	addi	sp,sp,32
    800046a4:	00008067          	ret

00000000800046a8 <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    800046a8:	fe010113          	addi	sp,sp,-32
    800046ac:	00113c23          	sd	ra,24(sp)
    800046b0:	00813823          	sd	s0,16(sp)
    800046b4:	00913423          	sd	s1,8(sp)
    800046b8:	01213023          	sd	s2,0(sp)
    800046bc:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    800046c0:	00000913          	li	s2,0
    800046c4:	0380006f          	j	800046fc <_ZL11workerBodyBPv+0x54>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800046c8:	00170713          	addi	a4,a4,1
    800046cc:	000077b7          	lui	a5,0x7
    800046d0:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800046d4:	fee7fae3          	bgeu	a5,a4,800046c8 <_ZL11workerBodyBPv+0x20>
            thread_dispatch();
    800046d8:	00001097          	auipc	ra,0x1
    800046dc:	258080e7          	jalr	600(ra) # 80005930 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    800046e0:	00148493          	addi	s1,s1,1
    800046e4:	000027b7          	lui	a5,0x2
    800046e8:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800046ec:	0097e663          	bltu	a5,s1,800046f8 <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800046f0:	00000713          	li	a4,0
    800046f4:	fd9ff06f          	j	800046cc <_ZL11workerBodyBPv+0x24>
    for (uint64 i = 0; i < 16; i++) {
    800046f8:	00190913          	addi	s2,s2,1
    800046fc:	00f00793          	li	a5,15
    80004700:	0527e063          	bltu	a5,s2,80004740 <_ZL11workerBodyBPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    80004704:	00005517          	auipc	a0,0x5
    80004708:	b8450513          	addi	a0,a0,-1148 # 80009288 <_ZTV12ConsumerSync+0xa0>
    8000470c:	ffffe097          	auipc	ra,0xffffe
    80004710:	638080e7          	jalr	1592(ra) # 80002d44 <_Z11printStringPKc>
    80004714:	00000613          	li	a2,0
    80004718:	00a00593          	li	a1,10
    8000471c:	0009051b          	sext.w	a0,s2
    80004720:	ffffe097          	auipc	ra,0xffffe
    80004724:	7d4080e7          	jalr	2004(ra) # 80002ef4 <_Z8printIntiii>
    80004728:	00005517          	auipc	a0,0x5
    8000472c:	de850513          	addi	a0,a0,-536 # 80009510 <_ZTV7WorkerD+0x168>
    80004730:	ffffe097          	auipc	ra,0xffffe
    80004734:	614080e7          	jalr	1556(ra) # 80002d44 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80004738:	00000493          	li	s1,0
    8000473c:	fa9ff06f          	j	800046e4 <_ZL11workerBodyBPv+0x3c>
    printString("B finished!\n");
    80004740:	00005517          	auipc	a0,0x5
    80004744:	b5050513          	addi	a0,a0,-1200 # 80009290 <_ZTV12ConsumerSync+0xa8>
    80004748:	ffffe097          	auipc	ra,0xffffe
    8000474c:	5fc080e7          	jalr	1532(ra) # 80002d44 <_Z11printStringPKc>
    finishedB = true;
    80004750:	00100793          	li	a5,1
    80004754:	00007717          	auipc	a4,0x7
    80004758:	f8f70223          	sb	a5,-124(a4) # 8000b6d8 <_ZL9finishedB>
    thread_dispatch();
    8000475c:	00001097          	auipc	ra,0x1
    80004760:	1d4080e7          	jalr	468(ra) # 80005930 <_Z15thread_dispatchv>
}
    80004764:	01813083          	ld	ra,24(sp)
    80004768:	01013403          	ld	s0,16(sp)
    8000476c:	00813483          	ld	s1,8(sp)
    80004770:	00013903          	ld	s2,0(sp)
    80004774:	02010113          	addi	sp,sp,32
    80004778:	00008067          	ret

000000008000477c <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    8000477c:	fe010113          	addi	sp,sp,-32
    80004780:	00113c23          	sd	ra,24(sp)
    80004784:	00813823          	sd	s0,16(sp)
    80004788:	00913423          	sd	s1,8(sp)
    8000478c:	01213023          	sd	s2,0(sp)
    80004790:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80004794:	00000913          	li	s2,0
    80004798:	0380006f          	j	800047d0 <_ZL11workerBodyAPv+0x54>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    8000479c:	00170713          	addi	a4,a4,1
    800047a0:	000077b7          	lui	a5,0x7
    800047a4:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800047a8:	fee7fae3          	bgeu	a5,a4,8000479c <_ZL11workerBodyAPv+0x20>
            thread_dispatch();
    800047ac:	00001097          	auipc	ra,0x1
    800047b0:	184080e7          	jalr	388(ra) # 80005930 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    800047b4:	00148493          	addi	s1,s1,1
    800047b8:	000027b7          	lui	a5,0x2
    800047bc:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800047c0:	0097e663          	bltu	a5,s1,800047cc <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800047c4:	00000713          	li	a4,0
    800047c8:	fd9ff06f          	j	800047a0 <_ZL11workerBodyAPv+0x24>
    for (uint64 i = 0; i < 10; i++) {
    800047cc:	00190913          	addi	s2,s2,1
    800047d0:	00900793          	li	a5,9
    800047d4:	0527e063          	bltu	a5,s2,80004814 <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    800047d8:	00005517          	auipc	a0,0x5
    800047dc:	ac850513          	addi	a0,a0,-1336 # 800092a0 <_ZTV12ConsumerSync+0xb8>
    800047e0:	ffffe097          	auipc	ra,0xffffe
    800047e4:	564080e7          	jalr	1380(ra) # 80002d44 <_Z11printStringPKc>
    800047e8:	00000613          	li	a2,0
    800047ec:	00a00593          	li	a1,10
    800047f0:	0009051b          	sext.w	a0,s2
    800047f4:	ffffe097          	auipc	ra,0xffffe
    800047f8:	700080e7          	jalr	1792(ra) # 80002ef4 <_Z8printIntiii>
    800047fc:	00005517          	auipc	a0,0x5
    80004800:	d1450513          	addi	a0,a0,-748 # 80009510 <_ZTV7WorkerD+0x168>
    80004804:	ffffe097          	auipc	ra,0xffffe
    80004808:	540080e7          	jalr	1344(ra) # 80002d44 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    8000480c:	00000493          	li	s1,0
    80004810:	fa9ff06f          	j	800047b8 <_ZL11workerBodyAPv+0x3c>
    printString("A finished!\n");
    80004814:	00005517          	auipc	a0,0x5
    80004818:	a6450513          	addi	a0,a0,-1436 # 80009278 <_ZTV12ConsumerSync+0x90>
    8000481c:	ffffe097          	auipc	ra,0xffffe
    80004820:	528080e7          	jalr	1320(ra) # 80002d44 <_Z11printStringPKc>
    finishedA = true;
    80004824:	00100793          	li	a5,1
    80004828:	00007717          	auipc	a4,0x7
    8000482c:	eaf708a3          	sb	a5,-335(a4) # 8000b6d9 <_ZL9finishedA>
}
    80004830:	01813083          	ld	ra,24(sp)
    80004834:	01013403          	ld	s0,16(sp)
    80004838:	00813483          	ld	s1,8(sp)
    8000483c:	00013903          	ld	s2,0(sp)
    80004840:	02010113          	addi	sp,sp,32
    80004844:	00008067          	ret

0000000080004848 <_Z18Threads_C_API_testv>:


void Threads_C_API_test() {
    80004848:	fd010113          	addi	sp,sp,-48
    8000484c:	02113423          	sd	ra,40(sp)
    80004850:	02813023          	sd	s0,32(sp)
    80004854:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    80004858:	00000613          	li	a2,0
    8000485c:	00000597          	auipc	a1,0x0
    80004860:	f2058593          	addi	a1,a1,-224 # 8000477c <_ZL11workerBodyAPv>
    80004864:	fd040513          	addi	a0,s0,-48
    80004868:	00001097          	auipc	ra,0x1
    8000486c:	01c080e7          	jalr	28(ra) # 80005884 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadA created\n");
    80004870:	00005517          	auipc	a0,0x5
    80004874:	a3850513          	addi	a0,a0,-1480 # 800092a8 <_ZTV12ConsumerSync+0xc0>
    80004878:	ffffe097          	auipc	ra,0xffffe
    8000487c:	4cc080e7          	jalr	1228(ra) # 80002d44 <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    80004880:	00000613          	li	a2,0
    80004884:	00000597          	auipc	a1,0x0
    80004888:	e2458593          	addi	a1,a1,-476 # 800046a8 <_ZL11workerBodyBPv>
    8000488c:	fd840513          	addi	a0,s0,-40
    80004890:	00001097          	auipc	ra,0x1
    80004894:	ff4080e7          	jalr	-12(ra) # 80005884 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadB created\n");
    80004898:	00005517          	auipc	a0,0x5
    8000489c:	a2850513          	addi	a0,a0,-1496 # 800092c0 <_ZTV12ConsumerSync+0xd8>
    800048a0:	ffffe097          	auipc	ra,0xffffe
    800048a4:	4a4080e7          	jalr	1188(ra) # 80002d44 <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    800048a8:	00000613          	li	a2,0
    800048ac:	00000597          	auipc	a1,0x0
    800048b0:	c7c58593          	addi	a1,a1,-900 # 80004528 <_ZL11workerBodyCPv>
    800048b4:	fe040513          	addi	a0,s0,-32
    800048b8:	00001097          	auipc	ra,0x1
    800048bc:	fcc080e7          	jalr	-52(ra) # 80005884 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadC created\n");
    800048c0:	00005517          	auipc	a0,0x5
    800048c4:	a1850513          	addi	a0,a0,-1512 # 800092d8 <_ZTV12ConsumerSync+0xf0>
    800048c8:	ffffe097          	auipc	ra,0xffffe
    800048cc:	47c080e7          	jalr	1148(ra) # 80002d44 <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    800048d0:	00000613          	li	a2,0
    800048d4:	00000597          	auipc	a1,0x0
    800048d8:	b0c58593          	addi	a1,a1,-1268 # 800043e0 <_ZL11workerBodyDPv>
    800048dc:	fe840513          	addi	a0,s0,-24
    800048e0:	00001097          	auipc	ra,0x1
    800048e4:	fa4080e7          	jalr	-92(ra) # 80005884 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadD created\n");
    800048e8:	00005517          	auipc	a0,0x5
    800048ec:	a0850513          	addi	a0,a0,-1528 # 800092f0 <_ZTV12ConsumerSync+0x108>
    800048f0:	ffffe097          	auipc	ra,0xffffe
    800048f4:	454080e7          	jalr	1108(ra) # 80002d44 <_Z11printStringPKc>
    800048f8:	00c0006f          	j	80004904 <_Z18Threads_C_API_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    800048fc:	00001097          	auipc	ra,0x1
    80004900:	034080e7          	jalr	52(ra) # 80005930 <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80004904:	00007797          	auipc	a5,0x7
    80004908:	dd57c783          	lbu	a5,-555(a5) # 8000b6d9 <_ZL9finishedA>
    8000490c:	fe0788e3          	beqz	a5,800048fc <_Z18Threads_C_API_testv+0xb4>
    80004910:	00007797          	auipc	a5,0x7
    80004914:	dc87c783          	lbu	a5,-568(a5) # 8000b6d8 <_ZL9finishedB>
    80004918:	fe0782e3          	beqz	a5,800048fc <_Z18Threads_C_API_testv+0xb4>
    8000491c:	00007797          	auipc	a5,0x7
    80004920:	dbb7c783          	lbu	a5,-581(a5) # 8000b6d7 <_ZL9finishedC>
    80004924:	fc078ce3          	beqz	a5,800048fc <_Z18Threads_C_API_testv+0xb4>
    80004928:	00007797          	auipc	a5,0x7
    8000492c:	dae7c783          	lbu	a5,-594(a5) # 8000b6d6 <_ZL9finishedD>
    80004930:	fc0786e3          	beqz	a5,800048fc <_Z18Threads_C_API_testv+0xb4>
    }

}
    80004934:	02813083          	ld	ra,40(sp)
    80004938:	02013403          	ld	s0,32(sp)
    8000493c:	03010113          	addi	sp,sp,48
    80004940:	00008067          	ret

0000000080004944 <_Z8userMainv>:
#endif

#include "ThreadID_test.hpp"


void userMain() {
    80004944:	fe010113          	addi	sp,sp,-32
    80004948:	00113c23          	sd	ra,24(sp)
    8000494c:	00813823          	sd	s0,16(sp)
    80004950:	00913423          	sd	s1,8(sp)
    80004954:	02010413          	addi	s0,sp,32


    printString("Unesite broj testa? [1-8]\n");
    80004958:	00005517          	auipc	a0,0x5
    8000495c:	a7850513          	addi	a0,a0,-1416 # 800093d0 <_ZTV7WorkerD+0x28>
    80004960:	ffffe097          	auipc	ra,0xffffe
    80004964:	3e4080e7          	jalr	996(ra) # 80002d44 <_Z11printStringPKc>
    int test = getc() - '0';
    80004968:	00001097          	auipc	ra,0x1
    8000496c:	0cc080e7          	jalr	204(ra) # 80005a34 <_Z4getcv>
    80004970:	fd05049b          	addiw	s1,a0,-48
    getc(); // Enter posle broja
    80004974:	00001097          	auipc	ra,0x1
    80004978:	0c0080e7          	jalr	192(ra) # 80005a34 <_Z4getcv>
            printString("Nije navedeno da je zadatak 4 implementiran\n");
            return;
        }
    }

    switch (test) {
    8000497c:	00800793          	li	a5,8
    80004980:	1097e663          	bltu	a5,s1,80004a8c <_Z8userMainv+0x148>
    80004984:	00249493          	slli	s1,s1,0x2
    80004988:	00005717          	auipc	a4,0x5
    8000498c:	ca070713          	addi	a4,a4,-864 # 80009628 <_ZTV7WorkerD+0x280>
    80004990:	00e484b3          	add	s1,s1,a4
    80004994:	0004a783          	lw	a5,0(s1)
    80004998:	00e787b3          	add	a5,a5,a4
    8000499c:	00078067          	jr	a5
        case 1:
#if LEVEL_2_IMPLEMENTED == 1
            Threads_C_API_test();
    800049a0:	00000097          	auipc	ra,0x0
    800049a4:	ea8080e7          	jalr	-344(ra) # 80004848 <_Z18Threads_C_API_testv>
            printString("TEST 1 (zadatak 2, niti C API i sinhrona promena konteksta)\n");
    800049a8:	00005517          	auipc	a0,0x5
    800049ac:	a4850513          	addi	a0,a0,-1464 # 800093f0 <_ZTV7WorkerD+0x48>
    800049b0:	ffffe097          	auipc	ra,0xffffe
    800049b4:	394080e7          	jalr	916(ra) # 80002d44 <_Z11printStringPKc>
#endif
            break;
    800049b8:	0c00006f          	j	80004a78 <_Z8userMainv+0x134>
        case 2:
#if LEVEL_2_IMPLEMENTED == 1
            Threads_CPP_API_test();
    800049bc:	fffff097          	auipc	ra,0xfffff
    800049c0:	4f0080e7          	jalr	1264(ra) # 80003eac <_Z20Threads_CPP_API_testv>
            printString("TEST 2 (zadatak 2., niti CPP API i sinhrona promena konteksta)\n");
    800049c4:	00005517          	auipc	a0,0x5
    800049c8:	a6c50513          	addi	a0,a0,-1428 # 80009430 <_ZTV7WorkerD+0x88>
    800049cc:	ffffe097          	auipc	ra,0xffffe
    800049d0:	378080e7          	jalr	888(ra) # 80002d44 <_Z11printStringPKc>
#endif
            break;
    800049d4:	0a40006f          	j	80004a78 <_Z8userMainv+0x134>
        case 3:
#if LEVEL_3_IMPLEMENTED == 1
            producerConsumer_C_API();
    800049d8:	ffffe097          	auipc	ra,0xffffe
    800049dc:	0a0080e7          	jalr	160(ra) # 80002a78 <_Z22producerConsumer_C_APIv>
            printString("TEST 3 (zadatak 3., kompletan C API sa semaforima, sinhrona promena konteksta)\n");
    800049e0:	00005517          	auipc	a0,0x5
    800049e4:	a9050513          	addi	a0,a0,-1392 # 80009470 <_ZTV7WorkerD+0xc8>
    800049e8:	ffffe097          	auipc	ra,0xffffe
    800049ec:	35c080e7          	jalr	860(ra) # 80002d44 <_Z11printStringPKc>
#endif
            break;
    800049f0:	0880006f          	j	80004a78 <_Z8userMainv+0x134>
        case 4:
#if LEVEL_3_IMPLEMENTED == 1
            producerConsumer_CPP_Sync_API();
    800049f4:	ffffe097          	auipc	ra,0xffffe
    800049f8:	82c080e7          	jalr	-2004(ra) # 80002220 <_Z29producerConsumer_CPP_Sync_APIv>
            printString("TEST 4 (zadatak 3., kompletan CPP API sa semaforima, sinhrona promena konteksta)\n");
    800049fc:	00005517          	auipc	a0,0x5
    80004a00:	ac450513          	addi	a0,a0,-1340 # 800094c0 <_ZTV7WorkerD+0x118>
    80004a04:	ffffe097          	auipc	ra,0xffffe
    80004a08:	340080e7          	jalr	832(ra) # 80002d44 <_Z11printStringPKc>
#endif
            break;
    80004a0c:	06c0006f          	j	80004a78 <_Z8userMainv+0x134>
        case 5:
#if LEVEL_4_IMPLEMENTED == 1
            testSleeping();
    80004a10:	fffff097          	auipc	ra,0xfffff
    80004a14:	f38080e7          	jalr	-200(ra) # 80003948 <_Z12testSleepingv>
            printString("TEST 5 (zadatak 4., thread_sleep test C API)\n");
    80004a18:	00005517          	auipc	a0,0x5
    80004a1c:	b0050513          	addi	a0,a0,-1280 # 80009518 <_ZTV7WorkerD+0x170>
    80004a20:	ffffe097          	auipc	ra,0xffffe
    80004a24:	324080e7          	jalr	804(ra) # 80002d44 <_Z11printStringPKc>
#endif
            break;
    80004a28:	0500006f          	j	80004a78 <_Z8userMainv+0x134>
        case 6:
#if LEVEL_4_IMPLEMENTED == 1
            testConsumerProducer();
    80004a2c:	ffffd097          	auipc	ra,0xffffd
    80004a30:	e3c080e7          	jalr	-452(ra) # 80001868 <_Z20testConsumerProducerv>
            printString("TEST 6 (zadatak 4. CPP API i asinhrona promena konteksta)\n");
    80004a34:	00005517          	auipc	a0,0x5
    80004a38:	b1450513          	addi	a0,a0,-1260 # 80009548 <_ZTV7WorkerD+0x1a0>
    80004a3c:	ffffe097          	auipc	ra,0xffffe
    80004a40:	308080e7          	jalr	776(ra) # 80002d44 <_Z11printStringPKc>
#endif
            break;
    80004a44:	0340006f          	j	80004a78 <_Z8userMainv+0x134>
        case 7:
#if LEVEL_2_IMPLEMENTED == 1
            System_Mode_test();
    80004a48:	fffff097          	auipc	ra,0xfffff
    80004a4c:	ab8080e7          	jalr	-1352(ra) # 80003500 <_Z16System_Mode_testv>
            printString("Test se nije uspesno zavrsio\n");
    80004a50:	00005517          	auipc	a0,0x5
    80004a54:	b3850513          	addi	a0,a0,-1224 # 80009588 <_ZTV7WorkerD+0x1e0>
    80004a58:	ffffe097          	auipc	ra,0xffffe
    80004a5c:	2ec080e7          	jalr	748(ra) # 80002d44 <_Z11printStringPKc>
            printString("TEST 7 (zadatak 2., testiranje da li se korisnicki kod izvrsava u korisnickom rezimu)\n");
    80004a60:	00005517          	auipc	a0,0x5
    80004a64:	b4850513          	addi	a0,a0,-1208 # 800095a8 <_ZTV7WorkerD+0x200>
    80004a68:	ffffe097          	auipc	ra,0xffffe
    80004a6c:	2dc080e7          	jalr	732(ra) # 80002d44 <_Z11printStringPKc>
#endif
        case 8:
#if LEVEL_4_IMPLEMENTED == 1
            thread_id_test();
    80004a70:	fffff097          	auipc	ra,0xfffff
    80004a74:	d9c080e7          	jalr	-612(ra) # 8000380c <_Z14thread_id_testv>
        default:
            printString("Niste uneli odgovarajuci broj za test\n");
    }


}
    80004a78:	01813083          	ld	ra,24(sp)
    80004a7c:	01013403          	ld	s0,16(sp)
    80004a80:	00813483          	ld	s1,8(sp)
    80004a84:	02010113          	addi	sp,sp,32
    80004a88:	00008067          	ret
            printString("Niste uneli odgovarajuci broj za test\n");
    80004a8c:	00005517          	auipc	a0,0x5
    80004a90:	b7450513          	addi	a0,a0,-1164 # 80009600 <_ZTV7WorkerD+0x258>
    80004a94:	ffffe097          	auipc	ra,0xffffe
    80004a98:	2b0080e7          	jalr	688(ra) # 80002d44 <_Z11printStringPKc>
    80004a9c:	fddff06f          	j	80004a78 <_Z8userMainv+0x134>

0000000080004aa0 <_Z15userMainWrapperPv>:
#include "../h/MemoryAlloc.hpp"
#include "../h/print.hpp"

extern void userMain();

void userMainWrapper(void* sem){
    80004aa0:	fe010113          	addi	sp,sp,-32
    80004aa4:	00113c23          	sd	ra,24(sp)
    80004aa8:	00813823          	sd	s0,16(sp)
    80004aac:	00913423          	sd	s1,8(sp)
    80004ab0:	01213023          	sd	s2,0(sp)
    80004ab4:	02010413          	addi	s0,sp,32
    80004ab8:	00050493          	mv	s1,a0
    userMain();
    80004abc:	00000097          	auipc	ra,0x0
    80004ac0:	e88080e7          	jalr	-376(ra) # 80004944 <_Z8userMainv>
    int id=getThreadId();
    80004ac4:	00001097          	auipc	ra,0x1
    80004ac8:	fc4080e7          	jalr	-60(ra) # 80005a88 <_Z11getThreadIdv>
    80004acc:	00050913          	mv	s2,a0
    _printString("User main id:");
    80004ad0:	00005517          	auipc	a0,0x5
    80004ad4:	b8050513          	addi	a0,a0,-1152 # 80009650 <_ZTV7WorkerD+0x2a8>
    80004ad8:	00000097          	auipc	ra,0x0
    80004adc:	4c0080e7          	jalr	1216(ra) # 80004f98 <_Z12_printStringPKc>
    _printInteger(id,10);
    80004ae0:	00a00593          	li	a1,10
    80004ae4:	00090513          	mv	a0,s2
    80004ae8:	00000097          	auipc	ra,0x0
    80004aec:	4f4080e7          	jalr	1268(ra) # 80004fdc <_Z13_printIntegermi>
    _printString("\n");
    80004af0:	00005517          	auipc	a0,0x5
    80004af4:	a2050513          	addi	a0,a0,-1504 # 80009510 <_ZTV7WorkerD+0x168>
    80004af8:	00000097          	auipc	ra,0x0
    80004afc:	4a0080e7          	jalr	1184(ra) # 80004f98 <_Z12_printStringPKc>
    ((Semaphore*)sem)->signal();
    80004b00:	00048513          	mv	a0,s1
    80004b04:	00001097          	auipc	ra,0x1
    80004b08:	29c080e7          	jalr	668(ra) # 80005da0 <_ZN9Semaphore6signalEv>
}
    80004b0c:	01813083          	ld	ra,24(sp)
    80004b10:	01013403          	ld	s0,16(sp)
    80004b14:	00813483          	ld	s1,8(sp)
    80004b18:	00013903          	ld	s2,0(sp)
    80004b1c:	02010113          	addi	sp,sp,32
    80004b20:	00008067          	ret

0000000080004b24 <main>:

int main()
{
    80004b24:	fc010113          	addi	sp,sp,-64
    80004b28:	02113c23          	sd	ra,56(sp)
    80004b2c:	02813823          	sd	s0,48(sp)
    80004b30:	02913423          	sd	s1,40(sp)
    80004b34:	03213023          	sd	s2,32(sp)
    80004b38:	04010413          	addi	s0,sp,64
    Riscv::w_stvec((uint64)&Riscv::supervisorTrap);
    80004b3c:	ffffc797          	auipc	a5,0xffffc
    80004b40:	50478793          	addi	a5,a5,1284 # 80001040 <_ZN5Riscv14supervisorTrapEv>
    return stvec;
}

inline void Riscv::w_stvec(uint64 stvec)
{
    asm volatile ("csrw stvec, %[stvec]" : : [stvec] "r"(stvec));
    80004b44:	10579073          	csrw	stvec,a5
    static size_t mem_get_largest_free_block();

    static void tryToJoin(Chunk *curr);

    static void initMem(){
        size_t memStart = ((size_t)HEAP_START_ADDR + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE * MEM_BLOCK_SIZE;
    80004b48:	00007797          	auipc	a5,0x7
    80004b4c:	8287b783          	ld	a5,-2008(a5) # 8000b370 <HEAP_START_ADDR>
    80004b50:	03f78793          	addi	a5,a5,63
    80004b54:	fc07f713          	andi	a4,a5,-64
        size_t memEnd = (size_t)HEAP_END_ADDR-((size_t)HEAP_END_ADDR % MEM_BLOCK_SIZE);
    80004b58:	00007797          	auipc	a5,0x7
    80004b5c:	8107b783          	ld	a5,-2032(a5) # 8000b368 <HEAP_END_ADDR>
    80004b60:	fc07f793          	andi	a5,a5,-64
        head = (Chunk*)memStart;
    80004b64:	00007697          	auipc	a3,0x7
    80004b68:	b9c68693          	addi	a3,a3,-1124 # 8000b700 <_ZN11MemoryAlloc4headE>
    80004b6c:	00e6b023          	sd	a4,0(a3)
        head->next = nullptr;
    80004b70:	00073023          	sd	zero,0(a4)
        head->size = ((char*)memEnd - (char*)memStart);
    80004b74:	0006b683          	ld	a3,0(a3)
    80004b78:	40e787b3          	sub	a5,a5,a4
    80004b7c:	00f6b423          	sd	a5,8(a3)

        freeMemory = head->size;
    80004b80:	00007717          	auipc	a4,0x7
    80004b84:	b6f73c23          	sd	a5,-1160(a4) # 8000b6f8 <_ZN11MemoryAlloc10freeMemoryE>
        largestFreeBlock = head->size;
    80004b88:	00007717          	auipc	a4,0x7
    80004b8c:	b6f73423          	sd	a5,-1176(a4) # 8000b6f0 <_ZN11MemoryAlloc16largestFreeBlockE>
    MemoryAlloc::initMem();

    // prva nit ustvari sluzi da mi obmota kontrolni tok ovog main-a
    TCB* mainThread = TCB::createThread(nullptr, nullptr, nullptr);
    80004b90:	00000613          	li	a2,0
    80004b94:	00000593          	li	a1,0
    80004b98:	00000513          	li	a0,0
    80004b9c:	00001097          	auipc	ra,0x1
    80004ba0:	374080e7          	jalr	884(ra) # 80005f10 <_ZN3TCB12createThreadEPFvPvES0_Pm>
    TCB::running = mainThread;
    80004ba4:	00007797          	auipc	a5,0x7
    80004ba8:	b6a7ba23          	sd	a0,-1164(a5) # 8000b718 <_ZN3TCB7runningE>
    int id=getThreadId();
    80004bac:	00001097          	auipc	ra,0x1
    80004bb0:	edc080e7          	jalr	-292(ra) # 80005a88 <_Z11getThreadIdv>
    80004bb4:	00050493          	mv	s1,a0
    _printString("Main id:");
    80004bb8:	00005517          	auipc	a0,0x5
    80004bbc:	aa850513          	addi	a0,a0,-1368 # 80009660 <_ZTV7WorkerD+0x2b8>
    80004bc0:	00000097          	auipc	ra,0x0
    80004bc4:	3d8080e7          	jalr	984(ra) # 80004f98 <_Z12_printStringPKc>
    _printInteger(id,10);
    80004bc8:	00a00593          	li	a1,10
    80004bcc:	00048513          	mv	a0,s1
    80004bd0:	00000097          	auipc	ra,0x0
    80004bd4:	40c080e7          	jalr	1036(ra) # 80004fdc <_Z13_printIntegermi>
    _printString("\n");
    80004bd8:	00005517          	auipc	a0,0x5
    80004bdc:	93850513          	addi	a0,a0,-1736 # 80009510 <_ZTV7WorkerD+0x168>
    80004be0:	00000097          	auipc	ra,0x0
    80004be4:	3b8080e7          	jalr	952(ra) # 80004f98 <_Z12_printStringPKc>
    // semafor kojim sinhronizujemo zavrsetak userMain-a
    Semaphore* userMainSem = new Semaphore(0);
    80004be8:	01000513          	li	a0,16
    80004bec:	00001097          	auipc	ra,0x1
    80004bf0:	f50080e7          	jalr	-176(ra) # 80005b3c <_Znwm>
    80004bf4:	00050493          	mv	s1,a0
    80004bf8:	00000593          	li	a1,0
    80004bfc:	00001097          	auipc	ra,0x1
    80004c00:	140080e7          	jalr	320(ra) # 80005d3c <_ZN9SemaphoreC1Ei>
    Thread userThread(userMainWrapper, userMainSem);
    80004c04:	00048613          	mv	a2,s1
    80004c08:	00000597          	auipc	a1,0x0
    80004c0c:	e9858593          	addi	a1,a1,-360 # 80004aa0 <_Z15userMainWrapperPv>
    80004c10:	fc040513          	addi	a0,s0,-64
    80004c14:	00001097          	auipc	ra,0x1
    80004c18:	048080e7          	jalr	72(ra) # 80005c5c <_ZN6ThreadC1EPFvPvES0_>
    userThread.start();
    80004c1c:	fc040513          	addi	a0,s0,-64
    80004c20:	00001097          	auipc	ra,0x1
    80004c24:	0a4080e7          	jalr	164(ra) # 80005cc4 <_ZN6Thread5startEv>
    userMainSem->wait();
    80004c28:	00048513          	mv	a0,s1
    80004c2c:	00001097          	auipc	ra,0x1
    80004c30:	148080e7          	jalr	328(ra) # 80005d74 <_ZN9Semaphore4waitEv>
    80004c34:	03c0006f          	j	80004c70 <main+0x14c>
    Semaphore* userMainSem = new Semaphore(0);
    80004c38:	00050913          	mv	s2,a0
    80004c3c:	00048513          	mv	a0,s1
    80004c40:	00001097          	auipc	ra,0x1
    80004c44:	f4c080e7          	jalr	-180(ra) # 80005b8c <_ZdlPv>
    80004c48:	00090513          	mv	a0,s2
    80004c4c:	00008097          	auipc	ra,0x8
    80004c50:	bdc080e7          	jalr	-1060(ra) # 8000c828 <_Unwind_Resume>
    Thread userThread(userMainWrapper, userMainSem);
    80004c54:	00050493          	mv	s1,a0
    80004c58:	fc040513          	addi	a0,s0,-64
    80004c5c:	00001097          	auipc	ra,0x1
    80004c60:	e58080e7          	jalr	-424(ra) # 80005ab4 <_ZN6ThreadD1Ev>
    80004c64:	00048513          	mv	a0,s1
    80004c68:	00008097          	auipc	ra,0x8
    80004c6c:	bc0080e7          	jalr	-1088(ra) # 8000c828 <_Unwind_Resume>
    80004c70:	fc040513          	addi	a0,s0,-64
    80004c74:	00001097          	auipc	ra,0x1
    80004c78:	e40080e7          	jalr	-448(ra) # 80005ab4 <_ZN6ThreadD1Ev>

    return 0;
}
    80004c7c:	00000513          	li	a0,0
    80004c80:	03813083          	ld	ra,56(sp)
    80004c84:	03013403          	ld	s0,48(sp)
    80004c88:	02813483          	ld	s1,40(sp)
    80004c8c:	02013903          	ld	s2,32(sp)
    80004c90:	04010113          	addi	sp,sp,64
    80004c94:	00008067          	ret

0000000080004c98 <_ZN11MemoryAllocC1Ev>:

MemoryAlloc::Chunk *MemoryAlloc::head = nullptr;
size_t MemoryAlloc::freeMemory = 0;
size_t MemoryAlloc::largestFreeBlock = 0;

MemoryAlloc::MemoryAlloc() {}
    80004c98:	ff010113          	addi	sp,sp,-16
    80004c9c:	00813423          	sd	s0,8(sp)
    80004ca0:	01010413          	addi	s0,sp,16
    80004ca4:	00813403          	ld	s0,8(sp)
    80004ca8:	01010113          	addi	sp,sp,16
    80004cac:	00008067          	ret

0000000080004cb0 <_ZN11MemoryAlloc11getInstanceEv>:

MemoryAlloc &MemoryAlloc::getInstance() {
    80004cb0:	ff010113          	addi	sp,sp,-16
    80004cb4:	00813423          	sd	s0,8(sp)
    80004cb8:	01010413          	addi	s0,sp,16
    static MemoryAlloc instance;
    80004cbc:	00007797          	auipc	a5,0x7
    80004cc0:	a247c783          	lbu	a5,-1500(a5) # 8000b6e0 <_ZGVZN11MemoryAlloc11getInstanceEvE8instance>
    80004cc4:	00079863          	bnez	a5,80004cd4 <_ZN11MemoryAlloc11getInstanceEv+0x24>
    80004cc8:	00100793          	li	a5,1
    80004ccc:	00007717          	auipc	a4,0x7
    80004cd0:	a0f70a23          	sb	a5,-1516(a4) # 8000b6e0 <_ZGVZN11MemoryAlloc11getInstanceEvE8instance>
    return instance;
}
    80004cd4:	00007517          	auipc	a0,0x7
    80004cd8:	a1450513          	addi	a0,a0,-1516 # 8000b6e8 <_ZZN11MemoryAlloc11getInstanceEvE8instance>
    80004cdc:	00813403          	ld	s0,8(sp)
    80004ce0:	01010113          	addi	sp,sp,16
    80004ce4:	00008067          	ret

0000000080004ce8 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>:
    }
    freeMemory -= curr->size + MEM_BLOCK_SIZE;
    updateLargest();
    return (char*)curr + MEM_BLOCK_SIZE;
}
void MemoryAlloc::tryToJoin(Chunk *curr) {
    80004ce8:	ff010113          	addi	sp,sp,-16
    80004cec:	00813423          	sd	s0,8(sp)
    80004cf0:	01010413          	addi	s0,sp,16
    80004cf4:	01c0006f          	j	80004d10 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x28>
    while (curr && curr->next &&
           (char*)curr + MEM_BLOCK_SIZE + curr->size == (char*)curr->next) {
        curr->size += MEM_BLOCK_SIZE + curr->next->size;
    80004cf8:	00873683          	ld	a3,8(a4)
    80004cfc:	00d787b3          	add	a5,a5,a3
    80004d00:	04078793          	addi	a5,a5,64
    80004d04:	00f53423          	sd	a5,8(a0)
        curr->next = curr->next->next;
    80004d08:	00073783          	ld	a5,0(a4)
    80004d0c:	00f53023          	sd	a5,0(a0)
    while (curr && curr->next &&
    80004d10:	00050e63          	beqz	a0,80004d2c <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x44>
    80004d14:	00053703          	ld	a4,0(a0)
    80004d18:	00070a63          	beqz	a4,80004d2c <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x44>
           (char*)curr + MEM_BLOCK_SIZE + curr->size == (char*)curr->next) {
    80004d1c:	00853783          	ld	a5,8(a0)
    80004d20:	04078693          	addi	a3,a5,64
    80004d24:	00d506b3          	add	a3,a0,a3
    while (curr && curr->next &&
    80004d28:	fcd708e3          	beq	a4,a3,80004cf8 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x10>
    }
}
    80004d2c:	00813403          	ld	s0,8(sp)
    80004d30:	01010113          	addi	sp,sp,16
    80004d34:	00008067          	ret

0000000080004d38 <_ZN11MemoryAlloc13updateLargestEv>:
        tryToJoin(curr);
    }
    updateLargest();
    return 0;
}
void MemoryAlloc::updateLargest() {
    80004d38:	ff010113          	addi	sp,sp,-16
    80004d3c:	00813423          	sd	s0,8(sp)
    80004d40:	01010413          	addi	s0,sp,16
    size_t largest = 0;
    for (Chunk *curr = head; curr != nullptr; curr = curr->next) {
    80004d44:	00007797          	auipc	a5,0x7
    80004d48:	9bc7b783          	ld	a5,-1604(a5) # 8000b700 <_ZN11MemoryAlloc4headE>
    size_t largest = 0;
    80004d4c:	00000693          	li	a3,0
    80004d50:	0080006f          	j	80004d58 <_ZN11MemoryAlloc13updateLargestEv+0x20>
    for (Chunk *curr = head; curr != nullptr; curr = curr->next) {
    80004d54:	0007b783          	ld	a5,0(a5)
    80004d58:	00078a63          	beqz	a5,80004d6c <_ZN11MemoryAlloc13updateLargestEv+0x34>
        if (curr->size > largest)
    80004d5c:	0087b703          	ld	a4,8(a5)
    80004d60:	fee6fae3          	bgeu	a3,a4,80004d54 <_ZN11MemoryAlloc13updateLargestEv+0x1c>
            largest = curr->size;
    80004d64:	00070693          	mv	a3,a4
    80004d68:	fedff06f          	j	80004d54 <_ZN11MemoryAlloc13updateLargestEv+0x1c>
    }
    largestFreeBlock = largest;
    80004d6c:	00007797          	auipc	a5,0x7
    80004d70:	98d7b223          	sd	a3,-1660(a5) # 8000b6f0 <_ZN11MemoryAlloc16largestFreeBlockE>
}
    80004d74:	00813403          	ld	s0,8(sp)
    80004d78:	01010113          	addi	sp,sp,16
    80004d7c:	00008067          	ret

0000000080004d80 <_ZN11MemoryAlloc9mem_allocEm>:
void* MemoryAlloc::mem_alloc(size_t size) {
    80004d80:	fe010113          	addi	sp,sp,-32
    80004d84:	00113c23          	sd	ra,24(sp)
    80004d88:	00813823          	sd	s0,16(sp)
    80004d8c:	00913423          	sd	s1,8(sp)
    80004d90:	02010413          	addi	s0,sp,32
    if (size == 0 || !head) return nullptr;
    80004d94:	0c058863          	beqz	a1,80004e64 <_ZN11MemoryAlloc9mem_allocEm+0xe4>
    80004d98:	00007497          	auipc	s1,0x7
    80004d9c:	9684b483          	ld	s1,-1688(s1) # 8000b700 <_ZN11MemoryAlloc4headE>
    80004da0:	08048063          	beqz	s1,80004e20 <_ZN11MemoryAlloc9mem_allocEm+0xa0>
    size = size * MEM_BLOCK_SIZE;
    80004da4:	00659593          	slli	a1,a1,0x6
    Chunk* prev = nullptr;
    80004da8:	00000713          	li	a4,0
    while (curr && curr->size < size) {
    80004dac:	00048c63          	beqz	s1,80004dc4 <_ZN11MemoryAlloc9mem_allocEm+0x44>
    80004db0:	0084b783          	ld	a5,8(s1)
    80004db4:	00b7f863          	bgeu	a5,a1,80004dc4 <_ZN11MemoryAlloc9mem_allocEm+0x44>
        prev = curr;
    80004db8:	00048713          	mv	a4,s1
        curr = curr->next;
    80004dbc:	0004b483          	ld	s1,0(s1)
    while (curr && curr->size < size) {
    80004dc0:	fedff06f          	j	80004dac <_ZN11MemoryAlloc9mem_allocEm+0x2c>
    if (!curr) return nullptr; 
    80004dc4:	04048e63          	beqz	s1,80004e20 <_ZN11MemoryAlloc9mem_allocEm+0xa0>
    if (curr->size >= size + MEM_BLOCK_SIZE) {
    80004dc8:	0084b783          	ld	a5,8(s1)
    80004dcc:	04058693          	addi	a3,a1,64
    80004dd0:	06d7ea63          	bltu	a5,a3,80004e44 <_ZN11MemoryAlloc9mem_allocEm+0xc4>
        Chunk* newChunk = (Chunk*)((char*)curr + MEM_BLOCK_SIZE + size);
    80004dd4:	00d486b3          	add	a3,s1,a3
        newChunk->size = curr->size - size - MEM_BLOCK_SIZE;
    80004dd8:	40b787b3          	sub	a5,a5,a1
    80004ddc:	fc078793          	addi	a5,a5,-64
    80004de0:	00f6b423          	sd	a5,8(a3)
        newChunk->next = curr->next;
    80004de4:	0004b783          	ld	a5,0(s1)
    80004de8:	00f6b023          	sd	a5,0(a3)
        curr->size = size;
    80004dec:	00b4b423          	sd	a1,8(s1)
        if (prev) prev->next = newChunk;
    80004df0:	04070463          	beqz	a4,80004e38 <_ZN11MemoryAlloc9mem_allocEm+0xb8>
    80004df4:	00d73023          	sd	a3,0(a4)
    freeMemory -= curr->size + MEM_BLOCK_SIZE;
    80004df8:	0084b683          	ld	a3,8(s1)
    80004dfc:	00007717          	auipc	a4,0x7
    80004e00:	8fc70713          	addi	a4,a4,-1796 # 8000b6f8 <_ZN11MemoryAlloc10freeMemoryE>
    80004e04:	00073783          	ld	a5,0(a4)
    80004e08:	40d787b3          	sub	a5,a5,a3
    80004e0c:	fc078793          	addi	a5,a5,-64
    80004e10:	00f73023          	sd	a5,0(a4)
    updateLargest();
    80004e14:	00000097          	auipc	ra,0x0
    80004e18:	f24080e7          	jalr	-220(ra) # 80004d38 <_ZN11MemoryAlloc13updateLargestEv>
    return (char*)curr + MEM_BLOCK_SIZE;
    80004e1c:	04048493          	addi	s1,s1,64
}
    80004e20:	00048513          	mv	a0,s1
    80004e24:	01813083          	ld	ra,24(sp)
    80004e28:	01013403          	ld	s0,16(sp)
    80004e2c:	00813483          	ld	s1,8(sp)
    80004e30:	02010113          	addi	sp,sp,32
    80004e34:	00008067          	ret
        else head = newChunk;
    80004e38:	00007797          	auipc	a5,0x7
    80004e3c:	8cd7b423          	sd	a3,-1848(a5) # 8000b700 <_ZN11MemoryAlloc4headE>
    80004e40:	fb9ff06f          	j	80004df8 <_ZN11MemoryAlloc9mem_allocEm+0x78>
        if (prev) prev->next = curr->next;
    80004e44:	00070863          	beqz	a4,80004e54 <_ZN11MemoryAlloc9mem_allocEm+0xd4>
    80004e48:	0004b783          	ld	a5,0(s1)
    80004e4c:	00f73023          	sd	a5,0(a4)
    80004e50:	fa9ff06f          	j	80004df8 <_ZN11MemoryAlloc9mem_allocEm+0x78>
        else head = curr->next;
    80004e54:	0004b783          	ld	a5,0(s1)
    80004e58:	00007717          	auipc	a4,0x7
    80004e5c:	8af73423          	sd	a5,-1880(a4) # 8000b700 <_ZN11MemoryAlloc4headE>
    80004e60:	f99ff06f          	j	80004df8 <_ZN11MemoryAlloc9mem_allocEm+0x78>
    if (size == 0 || !head) return nullptr;
    80004e64:	00000493          	li	s1,0
    80004e68:	fb9ff06f          	j	80004e20 <_ZN11MemoryAlloc9mem_allocEm+0xa0>

0000000080004e6c <_ZN11MemoryAlloc8mem_freeEPv>:
    if (mem == nullptr || (char*)mem < HEAP_START_ADDR || (char*)mem >= HEAP_END_ADDR)
    80004e6c:	0c050a63          	beqz	a0,80004f40 <_ZN11MemoryAlloc8mem_freeEPv+0xd4>
    80004e70:	00006797          	auipc	a5,0x6
    80004e74:	5007b783          	ld	a5,1280(a5) # 8000b370 <HEAP_START_ADDR>
    80004e78:	0cf56863          	bltu	a0,a5,80004f48 <_ZN11MemoryAlloc8mem_freeEPv+0xdc>
    80004e7c:	00006797          	auipc	a5,0x6
    80004e80:	4ec7b783          	ld	a5,1260(a5) # 8000b368 <HEAP_END_ADDR>
    80004e84:	0cf57663          	bgeu	a0,a5,80004f50 <_ZN11MemoryAlloc8mem_freeEPv+0xe4>
int MemoryAlloc::mem_free(void *mem) {
    80004e88:	fe010113          	addi	sp,sp,-32
    80004e8c:	00113c23          	sd	ra,24(sp)
    80004e90:	00813823          	sd	s0,16(sp)
    80004e94:	00913423          	sd	s1,8(sp)
    80004e98:	02010413          	addi	s0,sp,32
    Chunk *blk = (Chunk*)((char*)mem - MEM_BLOCK_SIZE);
    80004e9c:	fc050493          	addi	s1,a0,-64
    if (!head || blk < head) {
    80004ea0:	00007797          	auipc	a5,0x7
    80004ea4:	8607b783          	ld	a5,-1952(a5) # 8000b700 <_ZN11MemoryAlloc4headE>
    80004ea8:	00078463          	beqz	a5,80004eb0 <_ZN11MemoryAlloc8mem_freeEPv+0x44>
    80004eac:	06f4fc63          	bgeu	s1,a5,80004f24 <_ZN11MemoryAlloc8mem_freeEPv+0xb8>
        blk->next = head;
    80004eb0:	fcf53023          	sd	a5,-64(a0)
        head = blk;
    80004eb4:	00007797          	auipc	a5,0x7
    80004eb8:	8497b623          	sd	s1,-1972(a5) # 8000b700 <_ZN11MemoryAlloc4headE>
    freeMemory += blk->size + MEM_BLOCK_SIZE;
    80004ebc:	fc853783          	ld	a5,-56(a0)
    80004ec0:	00007717          	auipc	a4,0x7
    80004ec4:	83870713          	addi	a4,a4,-1992 # 8000b6f8 <_ZN11MemoryAlloc10freeMemoryE>
    80004ec8:	00073683          	ld	a3,0(a4)
    80004ecc:	00d787b3          	add	a5,a5,a3
    80004ed0:	04078793          	addi	a5,a5,64
    80004ed4:	00f73023          	sd	a5,0(a4)
    tryToJoin(blk);
    80004ed8:	00048513          	mv	a0,s1
    80004edc:	00000097          	auipc	ra,0x0
    80004ee0:	e0c080e7          	jalr	-500(ra) # 80004ce8 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>
    if (blk != head) {
    80004ee4:	00007797          	auipc	a5,0x7
    80004ee8:	81c7b783          	ld	a5,-2020(a5) # 8000b700 <_ZN11MemoryAlloc4headE>
    80004eec:	00978c63          	beq	a5,s1,80004f04 <_ZN11MemoryAlloc8mem_freeEPv+0x98>
        while (curr->next != blk) curr = curr->next;
    80004ef0:	00078513          	mv	a0,a5
    80004ef4:	0007b783          	ld	a5,0(a5)
    80004ef8:	fe979ce3          	bne	a5,s1,80004ef0 <_ZN11MemoryAlloc8mem_freeEPv+0x84>
        tryToJoin(curr);
    80004efc:	00000097          	auipc	ra,0x0
    80004f00:	dec080e7          	jalr	-532(ra) # 80004ce8 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>
    updateLargest();
    80004f04:	00000097          	auipc	ra,0x0
    80004f08:	e34080e7          	jalr	-460(ra) # 80004d38 <_ZN11MemoryAlloc13updateLargestEv>
    return 0;
    80004f0c:	00000513          	li	a0,0
}
    80004f10:	01813083          	ld	ra,24(sp)
    80004f14:	01013403          	ld	s0,16(sp)
    80004f18:	00813483          	ld	s1,8(sp)
    80004f1c:	02010113          	addi	sp,sp,32
    80004f20:	00008067          	ret
        while (curr->next && curr->next < blk) {
    80004f24:	00078713          	mv	a4,a5
    80004f28:	0007b783          	ld	a5,0(a5)
    80004f2c:	00078463          	beqz	a5,80004f34 <_ZN11MemoryAlloc8mem_freeEPv+0xc8>
    80004f30:	fe97eae3          	bltu	a5,s1,80004f24 <_ZN11MemoryAlloc8mem_freeEPv+0xb8>
        blk->next = curr->next;
    80004f34:	fcf53023          	sd	a5,-64(a0)
        curr->next = blk;
    80004f38:	00973023          	sd	s1,0(a4)
    80004f3c:	f81ff06f          	j	80004ebc <_ZN11MemoryAlloc8mem_freeEPv+0x50>
        return -1;
    80004f40:	fff00513          	li	a0,-1
    80004f44:	00008067          	ret
    80004f48:	fff00513          	li	a0,-1
    80004f4c:	00008067          	ret
    80004f50:	fff00513          	li	a0,-1
}
    80004f54:	00008067          	ret

0000000080004f58 <_ZN11MemoryAlloc18mem_get_free_spaceEv>:

size_t MemoryAlloc::mem_get_free_space() {
    80004f58:	ff010113          	addi	sp,sp,-16
    80004f5c:	00813423          	sd	s0,8(sp)
    80004f60:	01010413          	addi	s0,sp,16
    return freeMemory;
}
    80004f64:	00006517          	auipc	a0,0x6
    80004f68:	79453503          	ld	a0,1940(a0) # 8000b6f8 <_ZN11MemoryAlloc10freeMemoryE>
    80004f6c:	00813403          	ld	s0,8(sp)
    80004f70:	01010113          	addi	sp,sp,16
    80004f74:	00008067          	ret

0000000080004f78 <_ZN11MemoryAlloc26mem_get_largest_free_blockEv>:

size_t MemoryAlloc::mem_get_largest_free_block() {
    80004f78:	ff010113          	addi	sp,sp,-16
    80004f7c:	00813423          	sd	s0,8(sp)
    80004f80:	01010413          	addi	s0,sp,16
    return largestFreeBlock;
}
    80004f84:	00006517          	auipc	a0,0x6
    80004f88:	76c53503          	ld	a0,1900(a0) # 8000b6f0 <_ZN11MemoryAlloc16largestFreeBlockE>
    80004f8c:	00813403          	ld	s0,8(sp)
    80004f90:	01010113          	addi	sp,sp,16
    80004f94:	00008067          	ret

0000000080004f98 <_Z12_printStringPKc>:
#include "../h/print.hpp"
#include "../h/riscv.hpp"
#include "../lib/console.h"

void _printString(char const *string)
{
    80004f98:	fe010113          	addi	sp,sp,-32
    80004f9c:	00113c23          	sd	ra,24(sp)
    80004fa0:	00813823          	sd	s0,16(sp)
    80004fa4:	00913423          	sd	s1,8(sp)
    80004fa8:	02010413          	addi	s0,sp,32
    80004fac:	00050493          	mv	s1,a0
    80004fb0:	0100006f          	j	80004fc0 <_Z12_printStringPKc+0x28>
    while (*string != '\0')
    {
        __putc(*string);
    80004fb4:	00003097          	auipc	ra,0x3
    80004fb8:	168080e7          	jalr	360(ra) # 8000811c <__putc>
        string++;
    80004fbc:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    80004fc0:	0004c503          	lbu	a0,0(s1)
    80004fc4:	fe0518e3          	bnez	a0,80004fb4 <_Z12_printStringPKc+0x1c>
    }
}
    80004fc8:	01813083          	ld	ra,24(sp)
    80004fcc:	01013403          	ld	s0,16(sp)
    80004fd0:	00813483          	ld	s1,8(sp)
    80004fd4:	02010113          	addi	sp,sp,32
    80004fd8:	00008067          	ret

0000000080004fdc <_Z13_printIntegermi>:

void _printInteger(uint64 integer, int base)
{
    80004fdc:	fd010113          	addi	sp,sp,-48
    80004fe0:	02113423          	sd	ra,40(sp)
    80004fe4:	02813023          	sd	s0,32(sp)
    80004fe8:	00913c23          	sd	s1,24(sp)
    80004fec:	03010413          	addi	s0,sp,48
    {
        neg = 1;
        x = -integer;
    } else
    {
        x = integer;
    80004ff0:	0005051b          	sext.w	a0,a0
    }

    i = 0;
    80004ff4:	00000493          	li	s1,0
    do
    {
        buf[i++] = digits[x % base];
    80004ff8:	0005871b          	sext.w	a4,a1
    80004ffc:	02b576bb          	remuw	a3,a0,a1
    80005000:	02069613          	slli	a2,a3,0x20
    80005004:	02065613          	srli	a2,a2,0x20
    80005008:	00004697          	auipc	a3,0x4
    8000500c:	66868693          	addi	a3,a3,1640 # 80009670 <_ZZ13_printIntegermiE6digits>
    80005010:	00c686b3          	add	a3,a3,a2
    80005014:	0006c683          	lbu	a3,0(a3)
    80005018:	fe040613          	addi	a2,s0,-32
    8000501c:	009607b3          	add	a5,a2,s1
    80005020:	0014849b          	addiw	s1,s1,1
    80005024:	fed78823          	sb	a3,-16(a5)
    } while ((x /= base) != 0);
    80005028:	0005069b          	sext.w	a3,a0
    8000502c:	02b5553b          	divuw	a0,a0,a1
    80005030:	fce6f4e3          	bgeu	a3,a4,80004ff8 <_Z13_printIntegermi+0x1c>
    80005034:	0180006f          	j	8000504c <_Z13_printIntegermi+0x70>
    if (neg)
        buf[i++] = '-';

    while (--i >= 0) { __putc(buf[i]); }
    80005038:	fe040793          	addi	a5,s0,-32
    8000503c:	009787b3          	add	a5,a5,s1
    80005040:	ff07c503          	lbu	a0,-16(a5)
    80005044:	00003097          	auipc	ra,0x3
    80005048:	0d8080e7          	jalr	216(ra) # 8000811c <__putc>
    8000504c:	fff4849b          	addiw	s1,s1,-1
    80005050:	fe04d4e3          	bgez	s1,80005038 <_Z13_printIntegermi+0x5c>
    80005054:	02813083          	ld	ra,40(sp)
    80005058:	02013403          	ld	s0,32(sp)
    8000505c:	01813483          	ld	s1,24(sp)
    80005060:	03010113          	addi	sp,sp,48
    80005064:	00008067          	ret

0000000080005068 <_ZN5Riscv10popSppSpieEv>:
#include "../h/MemoryAlloc.hpp"
#include "../h/print.hpp"
#include "../h/Semaphore.hpp"

void Riscv::popSppSpie()
{
    80005068:	ff010113          	addi	sp,sp,-16
    8000506c:	00813423          	sd	s0,8(sp)
    80005070:	01010413          	addi	s0,sp,16
    asm volatile ("csrs sstatus, %[mask]" : : [mask] "r"(mask));
}

inline void Riscv::mc_sstatus(uint64 mask)
{
    asm volatile ("csrc sstatus, %[mask]" : : [mask] "r"(mask));
    80005074:	10000793          	li	a5,256
    80005078:	1007b073          	csrc	sstatus,a5
    mc_sstatus(SSTATUS_SPP);
    asm volatile("csrw sepc, ra");
    8000507c:	14109073          	csrw	sepc,ra
    asm volatile("sret");
    80005080:	10200073          	sret
}
    80005084:	00813403          	ld	s0,8(sp)
    80005088:	01010113          	addi	sp,sp,16
    8000508c:	00008067          	ret

0000000080005090 <_ZN5Riscv20handleSupervisorTrapEv>:

void Riscv::handleSupervisorTrap()
{
    80005090:	f5010113          	addi	sp,sp,-176
    80005094:	0a113423          	sd	ra,168(sp)
    80005098:	0a813023          	sd	s0,160(sp)
    8000509c:	08913c23          	sd	s1,152(sp)
    800050a0:	0b010413          	addi	s0,sp,176
    asm volatile ("csrr %[sepc], sepc" : [sepc] "=r"(sepc));
    800050a4:	141027f3          	csrr	a5,sepc
    800050a8:	f6f43023          	sd	a5,-160(s0)
    return sepc;
    800050ac:	f6043783          	ld	a5,-160(s0)
    uint64 volatile sepc = r_sepc();
    800050b0:	fcf43c23          	sd	a5,-40(s0)
}

inline uint64 Riscv::r_sstatus()
{
    uint64 volatile sstatus;
    asm volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    800050b4:	100027f3          	csrr	a5,sstatus
    800050b8:	f4f43c23          	sd	a5,-168(s0)
    return sstatus;
    800050bc:	f5843783          	ld	a5,-168(s0)
    uint64 volatile sstatus = r_sstatus();
    800050c0:	fcf43823          	sd	a5,-48(s0)
    asm volatile ("csrr %[scause], scause" : [scause] "=r"(scause));
    800050c4:	142027f3          	csrr	a5,scause
    800050c8:	f4f43823          	sd	a5,-176(s0)
    return scause;
    800050cc:	f5043483          	ld	s1,-176(s0)
    uint64 scause = r_scause();
    if (scause == 8 || scause == 9)
    800050d0:	ff848713          	addi	a4,s1,-8
    800050d4:	00100793          	li	a5,1
    800050d8:	06e7fc63          	bgeu	a5,a4,80005150 <_ZN5Riscv20handleSupervisorTrapEv+0xc0>
                __putc(r_stack_reg(A1));
                break;
            }
        }
    }
    else if (scause == 0x8000000000000001UL)
    800050dc:	fff00793          	li	a5,-1
    800050e0:	03f79793          	slli	a5,a5,0x3f
    800050e4:	00178793          	addi	a5,a5,1
    800050e8:	28f48863          	beq	s1,a5,80005378 <_ZN5Riscv20handleSupervisorTrapEv+0x2e8>
        // {
        //     TCB::timeSliceCounter = 0;
        //     TCB::dispatch();
        // }
    }
    else if (scause == 0x8000000000000009UL)
    800050ec:	fff00793          	li	a5,-1
    800050f0:	03f79793          	slli	a5,a5,0x3f
    800050f4:	00978793          	addi	a5,a5,9
    800050f8:	2af48663          	beq	s1,a5,800053a4 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
        // interrupt: yes; cause code: supervisor external interrupt (PLIC; could be keyboard)
        console_handler();
    }
    else
    {
        _printString("Unhandled exception, SCAUSE: ");
    800050fc:	00004517          	auipc	a0,0x4
    80005100:	58c50513          	addi	a0,a0,1420 # 80009688 <_ZZ13_printIntegermiE6digits+0x18>
    80005104:	00000097          	auipc	ra,0x0
    80005108:	e94080e7          	jalr	-364(ra) # 80004f98 <_Z12_printStringPKc>
        _printInteger(scause, 16);
    8000510c:	01000593          	li	a1,16
    80005110:	00048513          	mv	a0,s1
    80005114:	00000097          	auipc	ra,0x0
    80005118:	ec8080e7          	jalr	-312(ra) # 80004fdc <_Z13_printIntegermi>
        _printString(", SEPC: ");
    8000511c:	00004517          	auipc	a0,0x4
    80005120:	58c50513          	addi	a0,a0,1420 # 800096a8 <_ZZ13_printIntegermiE6digits+0x38>
    80005124:	00000097          	auipc	ra,0x0
    80005128:	e74080e7          	jalr	-396(ra) # 80004f98 <_Z12_printStringPKc>
        _printInteger(sepc, 16);
    8000512c:	fd843503          	ld	a0,-40(s0)
    80005130:	01000593          	li	a1,16
    80005134:	00000097          	auipc	ra,0x0
    80005138:	ea8080e7          	jalr	-344(ra) # 80004fdc <_Z13_printIntegermi>
        _printString("\n");
    8000513c:	00004517          	auipc	a0,0x4
    80005140:	3d450513          	addi	a0,a0,980 # 80009510 <_ZTV7WorkerD+0x168>
    80005144:	00000097          	auipc	ra,0x0
    80005148:	e54080e7          	jalr	-428(ra) # 80004f98 <_Z12_printStringPKc>
        while(1);
    8000514c:	0000006f          	j	8000514c <_ZN5Riscv20handleSupervisorTrapEv+0xbc>
        sepc += 4;
    80005150:	fd843783          	ld	a5,-40(s0)
    80005154:	00478793          	addi	a5,a5,4
    80005158:	fcf43c23          	sd	a5,-40(s0)
};

inline uint64 Riscv::r_stack_reg(uint64 reg)
{
    uint64 volatile regValue;
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    8000515c:	05043783          	ld	a5,80(s0)
    80005160:	f6f43423          	sd	a5,-152(s0)
    return regValue;
    80005164:	f6843783          	ld	a5,-152(s0)
        switch (call)
    80005168:	04200713          	li	a4,66
    8000516c:	20f76a63          	bltu	a4,a5,80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>
    80005170:	00279793          	slli	a5,a5,0x2
    80005174:	00004717          	auipc	a4,0x4
    80005178:	54070713          	addi	a4,a4,1344 # 800096b4 <_ZZ13_printIntegermiE6digits+0x44>
    8000517c:	00e787b3          	add	a5,a5,a4
    80005180:	0007a783          	lw	a5,0(a5)
    80005184:	00e787b3          	add	a5,a5,a4
    80005188:	00078067          	jr	a5
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    8000518c:	05843783          	ld	a5,88(s0)
    80005190:	f6f43823          	sd	a5,-144(s0)
    return regValue;
    80005194:	f7043483          	ld	s1,-144(s0)
                void * ptr = MemoryAlloc::getInstance().mem_alloc(size);
    80005198:	00000097          	auipc	ra,0x0
    8000519c:	b18080e7          	jalr	-1256(ra) # 80004cb0 <_ZN11MemoryAlloc11getInstanceEv>
    800051a0:	00048593          	mv	a1,s1
    800051a4:	00000097          	auipc	ra,0x0
    800051a8:	bdc080e7          	jalr	-1060(ra) # 80004d80 <_ZN11MemoryAlloc9mem_allocEm>
}

inline void Riscv::w_stack_reg(uint64 reg, uint64 value)
{
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800051ac:	04a43823          	sd	a0,80(s0)
}
    800051b0:	1d00006f          	j	80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800051b4:	05843783          	ld	a5,88(s0)
    800051b8:	f6f43c23          	sd	a5,-136(s0)
    return regValue;
    800051bc:	f7843483          	ld	s1,-136(s0)
                int ret=MemoryAlloc::getInstance().mem_free(mem);
    800051c0:	00000097          	auipc	ra,0x0
    800051c4:	af0080e7          	jalr	-1296(ra) # 80004cb0 <_ZN11MemoryAlloc11getInstanceEv>
    800051c8:	00048513          	mv	a0,s1
    800051cc:	00000097          	auipc	ra,0x0
    800051d0:	ca0080e7          	jalr	-864(ra) # 80004e6c <_ZN11MemoryAlloc8mem_freeEPv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800051d4:	04a43823          	sd	a0,80(s0)
}
    800051d8:	1a80006f          	j	80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>
                size_t freeSpace=MemoryAlloc::getInstance().mem_get_free_space();
    800051dc:	00000097          	auipc	ra,0x0
    800051e0:	ad4080e7          	jalr	-1324(ra) # 80004cb0 <_ZN11MemoryAlloc11getInstanceEv>
    800051e4:	00000097          	auipc	ra,0x0
    800051e8:	d74080e7          	jalr	-652(ra) # 80004f58 <_ZN11MemoryAlloc18mem_get_free_spaceEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800051ec:	04a43823          	sd	a0,80(s0)
}
    800051f0:	1900006f          	j	80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>
                size_t largestFreeBlock=MemoryAlloc::getInstance().mem_get_largest_free_block();
    800051f4:	00000097          	auipc	ra,0x0
    800051f8:	abc080e7          	jalr	-1348(ra) # 80004cb0 <_ZN11MemoryAlloc11getInstanceEv>
    800051fc:	00000097          	auipc	ra,0x0
    80005200:	d7c080e7          	jalr	-644(ra) # 80004f78 <_ZN11MemoryAlloc26mem_get_largest_free_blockEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005204:	04a43823          	sd	a0,80(s0)
}
    80005208:	1780006f          	j	80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    8000520c:	05843783          	ld	a5,88(s0)
    80005210:	f8f43c23          	sd	a5,-104(s0)
    return regValue;
    80005214:	f9843483          	ld	s1,-104(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005218:	06043783          	ld	a5,96(s0)
    8000521c:	f8f43823          	sd	a5,-112(s0)
    return regValue;
    80005220:	f9043503          	ld	a0,-112(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005224:	06843783          	ld	a5,104(s0)
    80005228:	f8f43423          	sd	a5,-120(s0)
    return regValue;
    8000522c:	f8843583          	ld	a1,-120(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005230:	07043783          	ld	a5,112(s0)
    80005234:	f8f43023          	sd	a5,-128(s0)
    return regValue;
    80005238:	f8043603          	ld	a2,-128(s0)
                TCB* thread = TCB::createThread((TCB::Body)start_routine, arg, (uint64*)stack);
    8000523c:	00001097          	auipc	ra,0x1
    80005240:	cd4080e7          	jalr	-812(ra) # 80005f10 <_ZN3TCB12createThreadEPFvPvES0_Pm>
                if (handle) *handle = (thread_t)thread;
    80005244:	00048463          	beqz	s1,8000524c <_ZN5Riscv20handleSupervisorTrapEv+0x1bc>
    80005248:	00a4b023          	sd	a0,0(s1)
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    8000524c:	00000793          	li	a5,0
    80005250:	04f43823          	sd	a5,80(s0)
}
    80005254:	12c0006f          	j	80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>
                TCB::exit();
    80005258:	00001097          	auipc	ra,0x1
    8000525c:	dbc080e7          	jalr	-580(ra) # 80006014 <_ZN3TCB4exitEv>
                break;
    80005260:	1200006f          	j	80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>
                TCB::dispatch();
    80005264:	00001097          	auipc	ra,0x1
    80005268:	d40080e7          	jalr	-704(ra) # 80005fa4 <_ZN3TCB8dispatchEv>
                break;
    8000526c:	1140006f          	j	80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>
                int id=TCB::running->getIdentifikator();
    80005270:	00006797          	auipc	a5,0x6
    80005274:	4a87b783          	ld	a5,1192(a5) # 8000b718 <_ZN3TCB7runningE>

    void setBlocked(bool value) { blocked = value; }

    uint64 getTimeSlice() const { return timeSlice; }

    int getIdentifikator(){return id;}
    80005278:	0347a783          	lw	a5,52(a5)
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    8000527c:	04f43823          	sd	a5,80(s0)
}
    80005280:	1000006f          	j	80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005284:	05843783          	ld	a5,88(s0)
    80005288:	faf43423          	sd	a5,-88(s0)
    return regValue;
    8000528c:	fa843503          	ld	a0,-88(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005290:	06043783          	ld	a5,96(s0)
    80005294:	faf43023          	sd	a5,-96(s0)
    return regValue;
    80005298:	fa043583          	ld	a1,-96(s0)
                int ret = _Semaphore::createHandleSemaphore(handle, init);
    8000529c:	0005859b          	sext.w	a1,a1
    800052a0:	00000097          	auipc	ra,0x0
    800052a4:	4a8080e7          	jalr	1192(ra) # 80005748 <_ZN10_Semaphore21createHandleSemaphoreEPPS_j>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800052a8:	04a43823          	sd	a0,80(s0)
}
    800052ac:	0d40006f          	j	80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800052b0:	05843783          	ld	a5,88(s0)
    800052b4:	faf43823          	sd	a5,-80(s0)
    return regValue;
    800052b8:	fb043483          	ld	s1,-80(s0)
                if (!sem) {
    800052bc:	00049863          	bnez	s1,800052cc <_ZN5Riscv20handleSupervisorTrapEv+0x23c>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800052c0:	fff00793          	li	a5,-1
    800052c4:	04f43823          	sd	a5,80(s0)
}
    800052c8:	0b80006f          	j	80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>
                delete sem;
    800052cc:	00048513          	mv	a0,s1
    800052d0:	00000097          	auipc	ra,0x0
    800052d4:	250080e7          	jalr	592(ra) # 80005520 <_ZN10_SemaphoreD1Ev>
    800052d8:	00048513          	mv	a0,s1
    800052dc:	00001097          	auipc	ra,0x1
    800052e0:	8b0080e7          	jalr	-1872(ra) # 80005b8c <_ZdlPv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800052e4:	00000793          	li	a5,0
    800052e8:	04f43823          	sd	a5,80(s0)
}
    800052ec:	0940006f          	j	80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800052f0:	05843783          	ld	a5,88(s0)
    800052f4:	faf43c23          	sd	a5,-72(s0)
    return regValue;
    800052f8:	fb843503          	ld	a0,-72(s0)
                if (!sem) {
    800052fc:	00051863          	bnez	a0,8000530c <_ZN5Riscv20handleSupervisorTrapEv+0x27c>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005300:	fff00793          	li	a5,-1
    80005304:	04f43823          	sd	a5,80(s0)
}
    80005308:	0780006f          	j	80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>
                int ret = sem->wait();
    8000530c:	00000097          	auipc	ra,0x0
    80005310:	32c080e7          	jalr	812(ra) # 80005638 <_ZN10_Semaphore4waitEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005314:	04a43823          	sd	a0,80(s0)
}
    80005318:	0680006f          	j	80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    8000531c:	05843783          	ld	a5,88(s0)
    80005320:	fcf43023          	sd	a5,-64(s0)
    return regValue;
    80005324:	fc043503          	ld	a0,-64(s0)
                if (!sem) {
    80005328:	00051863          	bnez	a0,80005338 <_ZN5Riscv20handleSupervisorTrapEv+0x2a8>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    8000532c:	fff00793          	li	a5,-1
    80005330:	04f43823          	sd	a5,80(s0)
}
    80005334:	04c0006f          	j	80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>
                sem->signal();
    80005338:	00000097          	auipc	ra,0x0
    8000533c:	3c8080e7          	jalr	968(ra) # 80005700 <_ZN10_Semaphore6signalEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005340:	00000793          	li	a5,0
    80005344:	04f43823          	sd	a5,80(s0)
}
    80005348:	0380006f          	j	80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>
                char c = __getc();
    8000534c:	00003097          	auipc	ra,0x3
    80005350:	e0c080e7          	jalr	-500(ra) # 80008158 <__getc>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005354:	04a43823          	sd	a0,80(s0)
}
    80005358:	0280006f          	j	80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    8000535c:	05843783          	ld	a5,88(s0)
    80005360:	fcf43423          	sd	a5,-56(s0)
    return regValue;
    80005364:	fc843503          	ld	a0,-56(s0)
                __putc(r_stack_reg(A1));
    80005368:	0ff57513          	andi	a0,a0,255
    8000536c:	00003097          	auipc	ra,0x3
    80005370:	db0080e7          	jalr	-592(ra) # 8000811c <__putc>
                break;
    80005374:	00c0006f          	j	80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>
    asm volatile ("csrc sip, %[mask]" : : [mask] "r"(mask));
    80005378:	00200793          	li	a5,2
    8000537c:	1447b073          	csrc	sip,a5
    }
    
    w_sstatus(sstatus);
    80005380:	fd043783          	ld	a5,-48(s0)
    asm volatile ("csrw sstatus, %[sstatus]" : : [sstatus] "r"(sstatus));
    80005384:	10079073          	csrw	sstatus,a5
    w_sepc(sepc);
    80005388:	fd843783          	ld	a5,-40(s0)
    asm volatile ("csrw sepc, %[sepc]" : : [sepc] "r"(sepc));
    8000538c:	14179073          	csrw	sepc,a5
    80005390:	0a813083          	ld	ra,168(sp)
    80005394:	0a013403          	ld	s0,160(sp)
    80005398:	09813483          	ld	s1,152(sp)
    8000539c:	0b010113          	addi	sp,sp,176
    800053a0:	00008067          	ret
        console_handler();
    800053a4:	00003097          	auipc	ra,0x3
    800053a8:	dec080e7          	jalr	-532(ra) # 80008190 <console_handler>
    800053ac:	fd5ff06f          	j	80005380 <_ZN5Riscv20handleSupervisorTrapEv+0x2f0>

00000000800053b0 <_Z41__static_initialization_and_destruction_0ii>:
}

void Scheduler::put(TCB *tcb)
{
    readyThreadQueue.addLast(tcb);
    800053b0:	ff010113          	addi	sp,sp,-16
    800053b4:	00813423          	sd	s0,8(sp)
    800053b8:	01010413          	addi	s0,sp,16
    800053bc:	00100793          	li	a5,1
    800053c0:	00f50863          	beq	a0,a5,800053d0 <_Z41__static_initialization_and_destruction_0ii+0x20>
    800053c4:	00813403          	ld	s0,8(sp)
    800053c8:	01010113          	addi	sp,sp,16
    800053cc:	00008067          	ret
    800053d0:	000107b7          	lui	a5,0x10
    800053d4:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    800053d8:	fef596e3          	bne	a1,a5,800053c4 <_Z41__static_initialization_and_destruction_0ii+0x14>
        Elem *next;
        Elem(T* data,Elem *next):data(data),next(next){};
    };
    Elem *head,*tail;
public:
    List():head(0),tail(0){};
    800053dc:	00006797          	auipc	a5,0x6
    800053e0:	37478793          	addi	a5,a5,884 # 8000b750 <_ZN9Scheduler16readyThreadQueueE>
    800053e4:	0007b023          	sd	zero,0(a5)
    800053e8:	0007b423          	sd	zero,8(a5)
    800053ec:	fd9ff06f          	j	800053c4 <_Z41__static_initialization_and_destruction_0ii+0x14>

00000000800053f0 <_ZN9Scheduler3getEv>:
{
    800053f0:	fe010113          	addi	sp,sp,-32
    800053f4:	00113c23          	sd	ra,24(sp)
    800053f8:	00813823          	sd	s0,16(sp)
    800053fc:	00913423          	sd	s1,8(sp)
    80005400:	02010413          	addi	s0,sp,32
            head=tail=elem;
        }
    }

    T* removeFirst(){
        if(!head){
    80005404:	00006517          	auipc	a0,0x6
    80005408:	34c53503          	ld	a0,844(a0) # 8000b750 <_ZN9Scheduler16readyThreadQueueE>
    8000540c:	04050263          	beqz	a0,80005450 <_ZN9Scheduler3getEv+0x60>
            return 0;
        }
        else{
            Elem *elem=head;
            head=head->next;
    80005410:	00853783          	ld	a5,8(a0)
    80005414:	00006717          	auipc	a4,0x6
    80005418:	32f73e23          	sd	a5,828(a4) # 8000b750 <_ZN9Scheduler16readyThreadQueueE>
            if(!head){
    8000541c:	02078463          	beqz	a5,80005444 <_ZN9Scheduler3getEv+0x54>
                tail=0;
            }
            T* ret=elem->data;
    80005420:	00053483          	ld	s1,0(a0)
            delete elem;
    80005424:	00000097          	auipc	ra,0x0
    80005428:	768080e7          	jalr	1896(ra) # 80005b8c <_ZdlPv>
}
    8000542c:	00048513          	mv	a0,s1
    80005430:	01813083          	ld	ra,24(sp)
    80005434:	01013403          	ld	s0,16(sp)
    80005438:	00813483          	ld	s1,8(sp)
    8000543c:	02010113          	addi	sp,sp,32
    80005440:	00008067          	ret
                tail=0;
    80005444:	00006797          	auipc	a5,0x6
    80005448:	3007ba23          	sd	zero,788(a5) # 8000b758 <_ZN9Scheduler16readyThreadQueueE+0x8>
    8000544c:	fd5ff06f          	j	80005420 <_ZN9Scheduler3getEv+0x30>
            return 0;
    80005450:	00050493          	mv	s1,a0
    return readyThreadQueue.removeFirst();
    80005454:	fd9ff06f          	j	8000542c <_ZN9Scheduler3getEv+0x3c>

0000000080005458 <_ZN9Scheduler3putEP3TCB>:
{
    80005458:	fe010113          	addi	sp,sp,-32
    8000545c:	00113c23          	sd	ra,24(sp)
    80005460:	00813823          	sd	s0,16(sp)
    80005464:	00913423          	sd	s1,8(sp)
    80005468:	02010413          	addi	s0,sp,32
    8000546c:	00050493          	mv	s1,a0
        Elem *elem=new Elem(data,0);
    80005470:	01000513          	li	a0,16
    80005474:	00000097          	auipc	ra,0x0
    80005478:	6c8080e7          	jalr	1736(ra) # 80005b3c <_Znwm>
        Elem(T* data,Elem *next):data(data),next(next){};
    8000547c:	00953023          	sd	s1,0(a0)
    80005480:	00053423          	sd	zero,8(a0)
        if(tail){
    80005484:	00006797          	auipc	a5,0x6
    80005488:	2d47b783          	ld	a5,724(a5) # 8000b758 <_ZN9Scheduler16readyThreadQueueE+0x8>
    8000548c:	02078263          	beqz	a5,800054b0 <_ZN9Scheduler3putEP3TCB+0x58>
            tail->next=elem;
    80005490:	00a7b423          	sd	a0,8(a5)
            tail=elem;
    80005494:	00006797          	auipc	a5,0x6
    80005498:	2ca7b223          	sd	a0,708(a5) # 8000b758 <_ZN9Scheduler16readyThreadQueueE+0x8>
    8000549c:	01813083          	ld	ra,24(sp)
    800054a0:	01013403          	ld	s0,16(sp)
    800054a4:	00813483          	ld	s1,8(sp)
    800054a8:	02010113          	addi	sp,sp,32
    800054ac:	00008067          	ret
            head=tail=elem;
    800054b0:	00006797          	auipc	a5,0x6
    800054b4:	2a078793          	addi	a5,a5,672 # 8000b750 <_ZN9Scheduler16readyThreadQueueE>
    800054b8:	00a7b423          	sd	a0,8(a5)
    800054bc:	00a7b023          	sd	a0,0(a5)
    800054c0:	fddff06f          	j	8000549c <_ZN9Scheduler3putEP3TCB+0x44>

00000000800054c4 <_GLOBAL__sub_I__ZN9Scheduler16readyThreadQueueE>:
    800054c4:	ff010113          	addi	sp,sp,-16
    800054c8:	00113423          	sd	ra,8(sp)
    800054cc:	00813023          	sd	s0,0(sp)
    800054d0:	01010413          	addi	s0,sp,16
    800054d4:	000105b7          	lui	a1,0x10
    800054d8:	fff58593          	addi	a1,a1,-1 # ffff <_entry-0x7fff0001>
    800054dc:	00100513          	li	a0,1
    800054e0:	00000097          	auipc	ra,0x0
    800054e4:	ed0080e7          	jalr	-304(ra) # 800053b0 <_Z41__static_initialization_and_destruction_0ii>
    800054e8:	00813083          	ld	ra,8(sp)
    800054ec:	00013403          	ld	s0,0(sp)
    800054f0:	01010113          	addi	sp,sp,16
    800054f4:	00008067          	ret

00000000800054f8 <_ZN10_SemaphoreC1Ei>:
#include "../h/tcb.hpp"
#include "../h/scheduler.hpp"
#include "../h/MemoryAlloc.hpp"
#include "../h/syscall_cpp.hpp"

_Semaphore::_Semaphore(int init): value(init), closed(false), blockedQueue() {}
    800054f8:	ff010113          	addi	sp,sp,-16
    800054fc:	00813423          	sd	s0,8(sp)
    80005500:	01010413          	addi	s0,sp,16
    80005504:	00b52023          	sw	a1,0(a0)
    80005508:	00050223          	sb	zero,4(a0)
        Elem *next;
        Elem(T* data,Elem *next):data(data),next(next){};
    };
    Elem *head,*tail;
public:
    List():head(0),tail(0){};
    8000550c:	00053423          	sd	zero,8(a0)
    80005510:	00053823          	sd	zero,16(a0)
    80005514:	00813403          	ld	s0,8(sp)
    80005518:	01010113          	addi	sp,sp,16
    8000551c:	00008067          	ret

0000000080005520 <_ZN10_SemaphoreD1Ev>:


_Semaphore::~_Semaphore() {
    80005520:	fe010113          	addi	sp,sp,-32
    80005524:	00113c23          	sd	ra,24(sp)
    80005528:	00813823          	sd	s0,16(sp)
    8000552c:	00913423          	sd	s1,8(sp)
    80005530:	01213023          	sd	s2,0(sp)
    80005534:	02010413          	addi	s0,sp,32
    80005538:	00050913          	mv	s2,a0
    8000553c:	0240006f          	j	80005560 <_ZN10_SemaphoreD1Ev+0x40>
            Elem *elem=head;
            head=head->next;
            if(!head){
                tail=0;
            }
            T* ret=elem->data;
    80005540:	00053483          	ld	s1,0(a0)
            delete elem;
    80005544:	00000097          	auipc	ra,0x0
    80005548:	648080e7          	jalr	1608(ra) # 80005b8c <_ZdlPv>
    while (TCB* t = blockedQueue.removeFirst()) {
    8000554c:	02048c63          	beqz	s1,80005584 <_ZN10_SemaphoreD1Ev+0x64>
public:
    ~TCB() { delete stack; }

    bool isFinished() const { return finished; }

    void setFinished(bool value) { finished = value; }
    80005550:	02048823          	sb	zero,48(s1)
        t->setFinished(false);
        Scheduler::put(t);
    80005554:	00048513          	mv	a0,s1
    80005558:	00000097          	auipc	ra,0x0
    8000555c:	f00080e7          	jalr	-256(ra) # 80005458 <_ZN9Scheduler3putEP3TCB>
        if(!head){
    80005560:	00893503          	ld	a0,8(s2)
    80005564:	00050c63          	beqz	a0,8000557c <_ZN10_SemaphoreD1Ev+0x5c>
            head=head->next;
    80005568:	00853783          	ld	a5,8(a0)
    8000556c:	00f93423          	sd	a5,8(s2)
            if(!head){
    80005570:	fc0798e3          	bnez	a5,80005540 <_ZN10_SemaphoreD1Ev+0x20>
                tail=0;
    80005574:	00093823          	sd	zero,16(s2)
    80005578:	fc9ff06f          	j	80005540 <_ZN10_SemaphoreD1Ev+0x20>
            return 0;
    8000557c:	00050493          	mv	s1,a0
    80005580:	fcdff06f          	j	8000554c <_ZN10_SemaphoreD1Ev+0x2c>
    }
}
    80005584:	01813083          	ld	ra,24(sp)
    80005588:	01013403          	ld	s0,16(sp)
    8000558c:	00813483          	ld	s1,8(sp)
    80005590:	00013903          	ld	s2,0(sp)
    80005594:	02010113          	addi	sp,sp,32
    80005598:	00008067          	ret

000000008000559c <_ZN10_Semaphore5blockEv>:
    if(value <= 0){
        unblock();
    }
}

void _Semaphore::block() {
    8000559c:	fd010113          	addi	sp,sp,-48
    800055a0:	02113423          	sd	ra,40(sp)
    800055a4:	02813023          	sd	s0,32(sp)
    800055a8:	00913c23          	sd	s1,24(sp)
    800055ac:	01213823          	sd	s2,16(sp)
    800055b0:	01313423          	sd	s3,8(sp)
    800055b4:	03010413          	addi	s0,sp,48
    if(TCB::running->isFinished()) return;
    800055b8:	00006917          	auipc	s2,0x6
    800055bc:	16093903          	ld	s2,352(s2) # 8000b718 <_ZN3TCB7runningE>
    bool isFinished() const { return finished; }
    800055c0:	03094783          	lbu	a5,48(s2)
    800055c4:	02078063          	beqz	a5,800055e4 <_ZN10_Semaphore5blockEv+0x48>

    blockedQueue.addLast(TCB::running);
    TCB::running->setBlocked(true);
    TCB::dispatch();
}
    800055c8:	02813083          	ld	ra,40(sp)
    800055cc:	02013403          	ld	s0,32(sp)
    800055d0:	01813483          	ld	s1,24(sp)
    800055d4:	01013903          	ld	s2,16(sp)
    800055d8:	00813983          	ld	s3,8(sp)
    800055dc:	03010113          	addi	sp,sp,48
    800055e0:	00008067          	ret
    800055e4:	00050493          	mv	s1,a0
    blockedQueue.addLast(TCB::running);
    800055e8:	00850993          	addi	s3,a0,8
        Elem *elem=new Elem(data,0);
    800055ec:	01000513          	li	a0,16
    800055f0:	00000097          	auipc	ra,0x0
    800055f4:	54c080e7          	jalr	1356(ra) # 80005b3c <_Znwm>
        Elem(T* data,Elem *next):data(data),next(next){};
    800055f8:	01253023          	sd	s2,0(a0)
    800055fc:	00053423          	sd	zero,8(a0)
        if(tail){
    80005600:	0089b783          	ld	a5,8(s3)
    80005604:	02078463          	beqz	a5,8000562c <_ZN10_Semaphore5blockEv+0x90>
            tail->next=elem;
    80005608:	00a7b423          	sd	a0,8(a5)
            tail=elem;
    8000560c:	00a9b423          	sd	a0,8(s3)

    
    bool isBlocked() const { return blocked; }

    void setBlocked(bool value) { blocked = value; }
    80005610:	00006797          	auipc	a5,0x6
    80005614:	1087b783          	ld	a5,264(a5) # 8000b718 <_ZN3TCB7runningE>
    80005618:	00100713          	li	a4,1
    8000561c:	02e788a3          	sb	a4,49(a5)
    TCB::dispatch();
    80005620:	00001097          	auipc	ra,0x1
    80005624:	984080e7          	jalr	-1660(ra) # 80005fa4 <_ZN3TCB8dispatchEv>
    80005628:	fa1ff06f          	j	800055c8 <_ZN10_Semaphore5blockEv+0x2c>
            head=tail=elem;
    8000562c:	00a9b423          	sd	a0,8(s3)
    80005630:	00a4b423          	sd	a0,8(s1)
    80005634:	fddff06f          	j	80005610 <_ZN10_Semaphore5blockEv+0x74>

0000000080005638 <_ZN10_Semaphore4waitEv>:
    if(closed)return -1;
    80005638:	00454783          	lbu	a5,4(a0)
    8000563c:	04079663          	bnez	a5,80005688 <_ZN10_Semaphore4waitEv+0x50>
    value--;
    80005640:	00052783          	lw	a5,0(a0)
    80005644:	fff7879b          	addiw	a5,a5,-1
    80005648:	0007871b          	sext.w	a4,a5
    8000564c:	00f52023          	sw	a5,0(a0)
    if(value < 0){
    80005650:	00074663          	bltz	a4,8000565c <_ZN10_Semaphore4waitEv+0x24>
   return 0;
    80005654:	00000513          	li	a0,0
}
    80005658:	00008067          	ret
int _Semaphore::wait() {
    8000565c:	ff010113          	addi	sp,sp,-16
    80005660:	00113423          	sd	ra,8(sp)
    80005664:	00813023          	sd	s0,0(sp)
    80005668:	01010413          	addi	s0,sp,16
        block();
    8000566c:	00000097          	auipc	ra,0x0
    80005670:	f30080e7          	jalr	-208(ra) # 8000559c <_ZN10_Semaphore5blockEv>
   return 0;
    80005674:	00000513          	li	a0,0
}
    80005678:	00813083          	ld	ra,8(sp)
    8000567c:	00013403          	ld	s0,0(sp)
    80005680:	01010113          	addi	sp,sp,16
    80005684:	00008067          	ret
    if(closed)return -1;
    80005688:	fff00513          	li	a0,-1
    8000568c:	00008067          	ret

0000000080005690 <_ZN10_Semaphore7unblockEv>:

void _Semaphore::unblock() {
    80005690:	fe010113          	addi	sp,sp,-32
    80005694:	00113c23          	sd	ra,24(sp)
    80005698:	00813823          	sd	s0,16(sp)
    8000569c:	00913423          	sd	s1,8(sp)
    800056a0:	02010413          	addi	s0,sp,32
    800056a4:	00050793          	mv	a5,a0
        if(!head){
    800056a8:	00853503          	ld	a0,8(a0)
    800056ac:	04050663          	beqz	a0,800056f8 <_ZN10_Semaphore7unblockEv+0x68>
            head=head->next;
    800056b0:	00853703          	ld	a4,8(a0)
    800056b4:	00e7b423          	sd	a4,8(a5)
            if(!head){
    800056b8:	02070c63          	beqz	a4,800056f0 <_ZN10_Semaphore7unblockEv+0x60>
            T* ret=elem->data;
    800056bc:	00053483          	ld	s1,0(a0)
            delete elem;
    800056c0:	00000097          	auipc	ra,0x0
    800056c4:	4cc080e7          	jalr	1228(ra) # 80005b8c <_ZdlPv>
   TCB* t= blockedQueue.removeFirst();
   if(t){
    800056c8:	00048a63          	beqz	s1,800056dc <_ZN10_Semaphore7unblockEv+0x4c>
    800056cc:	020488a3          	sb	zero,49(s1)
        t->setBlocked(false);
        Scheduler::put(t);
    800056d0:	00048513          	mv	a0,s1
    800056d4:	00000097          	auipc	ra,0x0
    800056d8:	d84080e7          	jalr	-636(ra) # 80005458 <_ZN9Scheduler3putEP3TCB>
   }
}
    800056dc:	01813083          	ld	ra,24(sp)
    800056e0:	01013403          	ld	s0,16(sp)
    800056e4:	00813483          	ld	s1,8(sp)
    800056e8:	02010113          	addi	sp,sp,32
    800056ec:	00008067          	ret
                tail=0;
    800056f0:	0007b823          	sd	zero,16(a5)
    800056f4:	fc9ff06f          	j	800056bc <_ZN10_Semaphore7unblockEv+0x2c>
            return 0;
    800056f8:	00050493          	mv	s1,a0
    800056fc:	fcdff06f          	j	800056c8 <_ZN10_Semaphore7unblockEv+0x38>

0000000080005700 <_ZN10_Semaphore6signalEv>:
    if(closed) return;
    80005700:	00454783          	lbu	a5,4(a0)
    80005704:	00079c63          	bnez	a5,8000571c <_ZN10_Semaphore6signalEv+0x1c>
    value++;
    80005708:	00052783          	lw	a5,0(a0)
    8000570c:	0017879b          	addiw	a5,a5,1
    80005710:	0007871b          	sext.w	a4,a5
    80005714:	00f52023          	sw	a5,0(a0)
    if(value <= 0){
    80005718:	00e05463          	blez	a4,80005720 <_ZN10_Semaphore6signalEv+0x20>
    8000571c:	00008067          	ret
void _Semaphore::signal() {
    80005720:	ff010113          	addi	sp,sp,-16
    80005724:	00113423          	sd	ra,8(sp)
    80005728:	00813023          	sd	s0,0(sp)
    8000572c:	01010413          	addi	s0,sp,16
        unblock();
    80005730:	00000097          	auipc	ra,0x0
    80005734:	f60080e7          	jalr	-160(ra) # 80005690 <_ZN10_Semaphore7unblockEv>
}
    80005738:	00813083          	ld	ra,8(sp)
    8000573c:	00013403          	ld	s0,0(sp)
    80005740:	01010113          	addi	sp,sp,16
    80005744:	00008067          	ret

0000000080005748 <_ZN10_Semaphore21createHandleSemaphoreEPPS_j>:
int _Semaphore::createHandleSemaphore(_Semaphore** handle, unsigned init) {
    if (!handle) return -1;
    80005748:	06050463          	beqz	a0,800057b0 <_ZN10_Semaphore21createHandleSemaphoreEPPS_j+0x68>
int _Semaphore::createHandleSemaphore(_Semaphore** handle, unsigned init) {
    8000574c:	fd010113          	addi	sp,sp,-48
    80005750:	02113423          	sd	ra,40(sp)
    80005754:	02813023          	sd	s0,32(sp)
    80005758:	00913c23          	sd	s1,24(sp)
    8000575c:	01213823          	sd	s2,16(sp)
    80005760:	01313423          	sd	s3,8(sp)
    80005764:	03010413          	addi	s0,sp,48
    80005768:	00050493          	mv	s1,a0
    8000576c:	00058913          	mv	s2,a1

    *handle = new _Semaphore(init);
    80005770:	01800513          	li	a0,24
    80005774:	00000097          	auipc	ra,0x0
    80005778:	3c8080e7          	jalr	968(ra) # 80005b3c <_Znwm>
    8000577c:	00050993          	mv	s3,a0
    80005780:	00090593          	mv	a1,s2
    80005784:	00000097          	auipc	ra,0x0
    80005788:	d74080e7          	jalr	-652(ra) # 800054f8 <_ZN10_SemaphoreC1Ei>
    8000578c:	0134b023          	sd	s3,0(s1)

    return 0;
    80005790:	00000513          	li	a0,0
    80005794:	02813083          	ld	ra,40(sp)
    80005798:	02013403          	ld	s0,32(sp)
    8000579c:	01813483          	ld	s1,24(sp)
    800057a0:	01013903          	ld	s2,16(sp)
    800057a4:	00813983          	ld	s3,8(sp)
    800057a8:	03010113          	addi	sp,sp,48
    800057ac:	00008067          	ret
    if (!handle) return -1;
    800057b0:	fff00513          	li	a0,-1
    800057b4:	00008067          	ret

00000000800057b8 <_Z9mem_allocm>:
#include "../h/syscall_c.hpp"



void *mem_alloc(size_t size) {
    800057b8:	ff010113          	addi	sp,sp,-16
    800057bc:	00813423          	sd	s0,8(sp)
    800057c0:	01010413          	addi	s0,sp,16
    if(size==0) return nullptr;
    800057c4:	02050663          	beqz	a0,800057f0 <_Z9mem_allocm+0x38>
    size = (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;     
    800057c8:	03f50513          	addi	a0,a0,63
    800057cc:	00655513          	srli	a0,a0,0x6
    asm volatile("mv a1, %[blocksize]" : :[blocksize] "r"(size));
    800057d0:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(MEM_ALLOC));
    800057d4:	00100793          	li	a5,1
    800057d8:	00078513          	mv	a0,a5

    asm volatile("ecall");
    800057dc:	00000073          	ecall

    void *ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    800057e0:	00050513          	mv	a0,a0
    return ret;
}
    800057e4:	00813403          	ld	s0,8(sp)
    800057e8:	01010113          	addi	sp,sp,16
    800057ec:	00008067          	ret
    if(size==0) return nullptr;
    800057f0:	00000513          	li	a0,0
    800057f4:	ff1ff06f          	j	800057e4 <_Z9mem_allocm+0x2c>

00000000800057f8 <_Z8mem_freePv>:

int mem_free(void *mem) {
    800057f8:	ff010113          	addi	sp,sp,-16
    800057fc:	00813423          	sd	s0,8(sp)
    80005800:	01010413          	addi	s0,sp,16
    if(mem==nullptr) return -1;
    80005804:	02050463          	beqz	a0,8000582c <_Z8mem_freePv+0x34>
    asm volatile("mv a1, %[mem]" : :[mem] "r"(mem));
    80005808:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(MEM_FREE));
    8000580c:	00200793          	li	a5,2
    80005810:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005814:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005818:	00050513          	mv	a0,a0
    return ret;
    8000581c:	0005051b          	sext.w	a0,a0
}
    80005820:	00813403          	ld	s0,8(sp)
    80005824:	01010113          	addi	sp,sp,16
    80005828:	00008067          	ret
    if(mem==nullptr) return -1;
    8000582c:	fff00513          	li	a0,-1
    80005830:	ff1ff06f          	j	80005820 <_Z8mem_freePv+0x28>

0000000080005834 <_Z18mem_get_free_spacev>:

size_t mem_get_free_space() {
    80005834:	ff010113          	addi	sp,sp,-16
    80005838:	00813423          	sd	s0,8(sp)
    8000583c:	01010413          	addi	s0,sp,16
    asm volatile("mv a0,%0"::"r"(MEM_GET_FREE_SPACE));
    80005840:	00300793          	li	a5,3
    80005844:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005848:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    8000584c:	00050513          	mv	a0,a0
    return ret;
}
    80005850:	00813403          	ld	s0,8(sp)
    80005854:	01010113          	addi	sp,sp,16
    80005858:	00008067          	ret

000000008000585c <_Z26mem_get_largest_free_blockv>:

size_t mem_get_largest_free_block() {
    8000585c:	ff010113          	addi	sp,sp,-16
    80005860:	00813423          	sd	s0,8(sp)
    80005864:	01010413          	addi	s0,sp,16
    asm volatile("mv a0,%0"::"r"(MEM_GET_LARGEST_FREE_BLOCK));
    80005868:	00400793          	li	a5,4
    8000586c:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005870:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005874:	00050513          	mv	a0,a0
    return ret;
}
    80005878:	00813403          	ld	s0,8(sp)
    8000587c:	01010113          	addi	sp,sp,16
    80005880:	00008067          	ret

0000000080005884 <_Z13thread_createPP7_threadPFvPvES2_>:

int thread_create(thread_t *handle, void(*start_routine)(void *), void *arg) {
    80005884:	fd010113          	addi	sp,sp,-48
    80005888:	02113423          	sd	ra,40(sp)
    8000588c:	02813023          	sd	s0,32(sp)
    80005890:	00913c23          	sd	s1,24(sp)
    80005894:	01213823          	sd	s2,16(sp)
    80005898:	01313423          	sd	s3,8(sp)
    8000589c:	03010413          	addi	s0,sp,48
    800058a0:	00050913          	mv	s2,a0
    800058a4:	00058493          	mv	s1,a1
    800058a8:	00060993          	mv	s3,a2
    void *stack_space = nullptr;
    if (start_routine) {
    800058ac:	04058863          	beqz	a1,800058fc <_Z13thread_createPP7_threadPFvPvES2_+0x78>
        stack_space = mem_alloc(DEFAULT_STACK_SIZE);
    800058b0:	00001537          	lui	a0,0x1
    800058b4:	00000097          	auipc	ra,0x0
    800058b8:	f04080e7          	jalr	-252(ra) # 800057b8 <_Z9mem_allocm>
    }
    asm volatile("mv a4, %[stack]"         : : [stack] "r"(stack_space));
    800058bc:	00050713          	mv	a4,a0
    asm volatile("mv a3, %[arg]"           : : [arg] "r"(arg));
    800058c0:	00098693          	mv	a3,s3
    asm volatile("mv a2, %[start_routine]" : : [start_routine] "r"(start_routine));
    800058c4:	00048613          	mv	a2,s1
    asm volatile("mv a1, %[handle]"        : : [handle] "r"(handle));
    800058c8:	00090593          	mv	a1,s2
    asm volatile("mv a0, %0"               : : "r"(THREAD_CREATE));
    800058cc:	01100793          	li	a5,17
    800058d0:	00078513          	mv	a0,a5

    asm volatile("ecall");
    800058d4:	00000073          	ecall

    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    800058d8:	00050513          	mv	a0,a0
    return ret;
}
    800058dc:	0005051b          	sext.w	a0,a0
    800058e0:	02813083          	ld	ra,40(sp)
    800058e4:	02013403          	ld	s0,32(sp)
    800058e8:	01813483          	ld	s1,24(sp)
    800058ec:	01013903          	ld	s2,16(sp)
    800058f0:	00813983          	ld	s3,8(sp)
    800058f4:	03010113          	addi	sp,sp,48
    800058f8:	00008067          	ret
    void *stack_space = nullptr;
    800058fc:	00000513          	li	a0,0
    80005900:	fbdff06f          	j	800058bc <_Z13thread_createPP7_threadPFvPvES2_+0x38>

0000000080005904 <_Z11thread_exitv>:

int thread_exit() {
    80005904:	ff010113          	addi	sp,sp,-16
    80005908:	00813423          	sd	s0,8(sp)
    8000590c:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(THREAD_EXIT));
    80005910:	01200793          	li	a5,18
    80005914:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005918:	00000073          	ecall

    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    8000591c:	00050513          	mv	a0,a0
    return ret;
}
    80005920:	0005051b          	sext.w	a0,a0
    80005924:	00813403          	ld	s0,8(sp)
    80005928:	01010113          	addi	sp,sp,16
    8000592c:	00008067          	ret

0000000080005930 <_Z15thread_dispatchv>:

void thread_dispatch() {
    80005930:	ff010113          	addi	sp,sp,-16
    80005934:	00813423          	sd	s0,8(sp)
    80005938:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(THREAD_DISPATCH));
    8000593c:	01300793          	li	a5,19
    80005940:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005944:	00000073          	ecall
}
    80005948:	00813403          	ld	s0,8(sp)
    8000594c:	01010113          	addi	sp,sp,16
    80005950:	00008067          	ret

0000000080005954 <_Z8sem_openPP4_semj>:

int sem_open(sem_t *handle, unsigned init) {
    80005954:	ff010113          	addi	sp,sp,-16
    80005958:	00813423          	sd	s0,8(sp)
    8000595c:	01010413          	addi	s0,sp,16
    asm volatile("mv a2, %[init]"::[init] "r"(init));
    80005960:	00058613          	mv	a2,a1
    asm volatile("mv a1, %[handle]"::[handle] "r"(handle));
    80005964:	00050593          	mv	a1,a0
    asm volatile("mv a0, %0"::"r"(SEM_OPEN));
    80005968:	02100793          	li	a5,33
    8000596c:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005970:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005974:	00050513          	mv	a0,a0
    return ret;
}
    80005978:	0005051b          	sext.w	a0,a0
    8000597c:	00813403          	ld	s0,8(sp)
    80005980:	01010113          	addi	sp,sp,16
    80005984:	00008067          	ret

0000000080005988 <_Z9sem_closeP4_sem>:

int sem_close(sem_t handle) {
    80005988:	ff010113          	addi	sp,sp,-16
    8000598c:	00813423          	sd	s0,8(sp)
    80005990:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    80005994:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_CLOSE));
    80005998:	02200793          	li	a5,34
    8000599c:	00078513          	mv	a0,a5
    asm volatile("ecall");
    800059a0:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    800059a4:	00050513          	mv	a0,a0
    return ret;
}
    800059a8:	0005051b          	sext.w	a0,a0
    800059ac:	00813403          	ld	s0,8(sp)
    800059b0:	01010113          	addi	sp,sp,16
    800059b4:	00008067          	ret

00000000800059b8 <_Z8sem_waitP4_sem>:

int sem_wait(sem_t handle) {
    800059b8:	ff010113          	addi	sp,sp,-16
    800059bc:	00813423          	sd	s0,8(sp)
    800059c0:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    800059c4:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_WAIT));
    800059c8:	02300793          	li	a5,35
    800059cc:	00078513          	mv	a0,a5
    asm volatile("ecall");
    800059d0:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    800059d4:	00050513          	mv	a0,a0
    return ret;
}
    800059d8:	0005051b          	sext.w	a0,a0
    800059dc:	00813403          	ld	s0,8(sp)
    800059e0:	01010113          	addi	sp,sp,16
    800059e4:	00008067          	ret

00000000800059e8 <_Z10sem_signalP4_sem>:

int sem_signal(sem_t handle) {
    800059e8:	ff010113          	addi	sp,sp,-16
    800059ec:	00813423          	sd	s0,8(sp)
    800059f0:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    800059f4:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_SIGNAL));
    800059f8:	02400793          	li	a5,36
    800059fc:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005a00:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005a04:	00050513          	mv	a0,a0
    return ret;
}
    80005a08:	0005051b          	sext.w	a0,a0
    80005a0c:	00813403          	ld	s0,8(sp)
    80005a10:	01010113          	addi	sp,sp,16
    80005a14:	00008067          	ret

0000000080005a18 <_Z10time_sleepm>:

int time_sleep(time_t ms) {
    80005a18:	ff010113          	addi	sp,sp,-16
    80005a1c:	00813423          	sd	s0,8(sp)
    80005a20:	01010413          	addi	s0,sp,16
    return 0;
}
    80005a24:	00000513          	li	a0,0
    80005a28:	00813403          	ld	s0,8(sp)
    80005a2c:	01010113          	addi	sp,sp,16
    80005a30:	00008067          	ret

0000000080005a34 <_Z4getcv>:

char getc() {
    80005a34:	ff010113          	addi	sp,sp,-16
    80005a38:	00813423          	sd	s0,8(sp)
    80005a3c:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(GETC));
    80005a40:	04100793          	li	a5,65
    80005a44:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005a48:	00000073          	ecall
    char c;
    asm volatile("mv %[c], a0" : [c] "=r"(c));
    80005a4c:	00050513          	mv	a0,a0
    return c;
}
    80005a50:	0ff57513          	andi	a0,a0,255
    80005a54:	00813403          	ld	s0,8(sp)
    80005a58:	01010113          	addi	sp,sp,16
    80005a5c:	00008067          	ret

0000000080005a60 <_Z4putcc>:

void putc(char c) {
    80005a60:	ff010113          	addi	sp,sp,-16
    80005a64:	00813423          	sd	s0,8(sp)
    80005a68:	01010413          	addi	s0,sp,16
    asm volatile("mv a1, %[ch]" : : [ch] "r"(c));
    80005a6c:	00050593          	mv	a1,a0
    asm volatile("mv a0, %0" :: "r"(PUTC));
    80005a70:	04200793          	li	a5,66
    80005a74:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005a78:	00000073          	ecall
}
    80005a7c:	00813403          	ld	s0,8(sp)
    80005a80:	01010113          	addi	sp,sp,16
    80005a84:	00008067          	ret

0000000080005a88 <_Z11getThreadIdv>:

int getThreadId(){
    80005a88:	ff010113          	addi	sp,sp,-16
    80005a8c:	00813423          	sd	s0,8(sp)
    80005a90:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(GET_THREAD_ID));
    80005a94:	01400793          	li	a5,20
    80005a98:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005a9c:	00000073          	ecall
    int id;
    asm volatile("mv %[id], a0" : [id] "=r"(id));
    80005aa0:	00050513          	mv	a0,a0
    return id;
    80005aa4:	0005051b          	sext.w	a0,a0
    80005aa8:	00813403          	ld	s0,8(sp)
    80005aac:	01010113          	addi	sp,sp,16
    80005ab0:	00008067          	ret

0000000080005ab4 <_ZN6ThreadD1Ev>:

Thread::Thread(void (*body)(void*), void* arg): handle(nullptr), body(body), arg(arg) {}

Thread::Thread(): handle(nullptr), body(wrapper), arg(this) {}

Thread::~Thread() {}
    80005ab4:	ff010113          	addi	sp,sp,-16
    80005ab8:	00813423          	sd	s0,8(sp)
    80005abc:	01010413          	addi	s0,sp,16
    80005ac0:	00004797          	auipc	a5,0x4
    80005ac4:	d1078793          	addi	a5,a5,-752 # 800097d0 <_ZTV6Thread+0x10>
    80005ac8:	00f53023          	sd	a5,0(a0) # 1000 <_entry-0x7ffff000>
    80005acc:	00813403          	ld	s0,8(sp)
    80005ad0:	01010113          	addi	sp,sp,16
    80005ad4:	00008067          	ret

0000000080005ad8 <_ZN6Thread7wrapperEPv>:

int Thread::start(){
    return thread_create(&handle, body, arg);
}

void Thread::wrapper(void* arg){
    80005ad8:	ff010113          	addi	sp,sp,-16
    80005adc:	00113423          	sd	ra,8(sp)
    80005ae0:	00813023          	sd	s0,0(sp)
    80005ae4:	01010413          	addi	s0,sp,16
    Thread* thread = (Thread*)arg;
    thread->run();
    80005ae8:	00053783          	ld	a5,0(a0)
    80005aec:	0007b783          	ld	a5,0(a5)
    80005af0:	000780e7          	jalr	a5
}
    80005af4:	00813083          	ld	ra,8(sp)
    80005af8:	00013403          	ld	s0,0(sp)
    80005afc:	01010113          	addi	sp,sp,16
    80005b00:	00008067          	ret

0000000080005b04 <_ZN9SemaphoreD1Ev>:

Semaphore::Semaphore(int value){
    sem_open(&handle, value);
}

Semaphore::~Semaphore(){
    80005b04:	ff010113          	addi	sp,sp,-16
    80005b08:	00113423          	sd	ra,8(sp)
    80005b0c:	00813023          	sd	s0,0(sp)
    80005b10:	01010413          	addi	s0,sp,16
    80005b14:	00004797          	auipc	a5,0x4
    80005b18:	ce478793          	addi	a5,a5,-796 # 800097f8 <_ZTV9Semaphore+0x10>
    80005b1c:	00f53023          	sd	a5,0(a0)
    sem_close(handle);
    80005b20:	00853503          	ld	a0,8(a0)
    80005b24:	00000097          	auipc	ra,0x0
    80005b28:	e64080e7          	jalr	-412(ra) # 80005988 <_Z9sem_closeP4_sem>
}
    80005b2c:	00813083          	ld	ra,8(sp)
    80005b30:	00013403          	ld	s0,0(sp)
    80005b34:	01010113          	addi	sp,sp,16
    80005b38:	00008067          	ret

0000000080005b3c <_Znwm>:
{
    80005b3c:	ff010113          	addi	sp,sp,-16
    80005b40:	00113423          	sd	ra,8(sp)
    80005b44:	00813023          	sd	s0,0(sp)
    80005b48:	01010413          	addi	s0,sp,16
    return mem_alloc(size);
    80005b4c:	00000097          	auipc	ra,0x0
    80005b50:	c6c080e7          	jalr	-916(ra) # 800057b8 <_Z9mem_allocm>
}
    80005b54:	00813083          	ld	ra,8(sp)
    80005b58:	00013403          	ld	s0,0(sp)
    80005b5c:	01010113          	addi	sp,sp,16
    80005b60:	00008067          	ret

0000000080005b64 <_Znam>:
{
    80005b64:	ff010113          	addi	sp,sp,-16
    80005b68:	00113423          	sd	ra,8(sp)
    80005b6c:	00813023          	sd	s0,0(sp)
    80005b70:	01010413          	addi	s0,sp,16
    return mem_alloc(size);
    80005b74:	00000097          	auipc	ra,0x0
    80005b78:	c44080e7          	jalr	-956(ra) # 800057b8 <_Z9mem_allocm>
}
    80005b7c:	00813083          	ld	ra,8(sp)
    80005b80:	00013403          	ld	s0,0(sp)
    80005b84:	01010113          	addi	sp,sp,16
    80005b88:	00008067          	ret

0000000080005b8c <_ZdlPv>:
{
    80005b8c:	ff010113          	addi	sp,sp,-16
    80005b90:	00113423          	sd	ra,8(sp)
    80005b94:	00813023          	sd	s0,0(sp)
    80005b98:	01010413          	addi	s0,sp,16
    mem_free(ptr);
    80005b9c:	00000097          	auipc	ra,0x0
    80005ba0:	c5c080e7          	jalr	-932(ra) # 800057f8 <_Z8mem_freePv>
}
    80005ba4:	00813083          	ld	ra,8(sp)
    80005ba8:	00013403          	ld	s0,0(sp)
    80005bac:	01010113          	addi	sp,sp,16
    80005bb0:	00008067          	ret

0000000080005bb4 <_ZN6ThreadD0Ev>:
Thread::~Thread() {}
    80005bb4:	fe010113          	addi	sp,sp,-32
    80005bb8:	00113c23          	sd	ra,24(sp)
    80005bbc:	00813823          	sd	s0,16(sp)
    80005bc0:	00913423          	sd	s1,8(sp)
    80005bc4:	02010413          	addi	s0,sp,32
    80005bc8:	00050493          	mv	s1,a0
    80005bcc:	00000097          	auipc	ra,0x0
    80005bd0:	ee8080e7          	jalr	-280(ra) # 80005ab4 <_ZN6ThreadD1Ev>
    80005bd4:	00048513          	mv	a0,s1
    80005bd8:	00000097          	auipc	ra,0x0
    80005bdc:	fb4080e7          	jalr	-76(ra) # 80005b8c <_ZdlPv>
    80005be0:	01813083          	ld	ra,24(sp)
    80005be4:	01013403          	ld	s0,16(sp)
    80005be8:	00813483          	ld	s1,8(sp)
    80005bec:	02010113          	addi	sp,sp,32
    80005bf0:	00008067          	ret

0000000080005bf4 <_ZN9SemaphoreD0Ev>:
Semaphore::~Semaphore(){
    80005bf4:	fe010113          	addi	sp,sp,-32
    80005bf8:	00113c23          	sd	ra,24(sp)
    80005bfc:	00813823          	sd	s0,16(sp)
    80005c00:	00913423          	sd	s1,8(sp)
    80005c04:	02010413          	addi	s0,sp,32
    80005c08:	00050493          	mv	s1,a0
}
    80005c0c:	00000097          	auipc	ra,0x0
    80005c10:	ef8080e7          	jalr	-264(ra) # 80005b04 <_ZN9SemaphoreD1Ev>
    80005c14:	00048513          	mv	a0,s1
    80005c18:	00000097          	auipc	ra,0x0
    80005c1c:	f74080e7          	jalr	-140(ra) # 80005b8c <_ZdlPv>
    80005c20:	01813083          	ld	ra,24(sp)
    80005c24:	01013403          	ld	s0,16(sp)
    80005c28:	00813483          	ld	s1,8(sp)
    80005c2c:	02010113          	addi	sp,sp,32
    80005c30:	00008067          	ret

0000000080005c34 <_ZdaPv>:
void operator delete[](void* ptr){
    80005c34:	ff010113          	addi	sp,sp,-16
    80005c38:	00113423          	sd	ra,8(sp)
    80005c3c:	00813023          	sd	s0,0(sp)
    80005c40:	01010413          	addi	s0,sp,16
    mem_free(ptr);
    80005c44:	00000097          	auipc	ra,0x0
    80005c48:	bb4080e7          	jalr	-1100(ra) # 800057f8 <_Z8mem_freePv>
}
    80005c4c:	00813083          	ld	ra,8(sp)
    80005c50:	00013403          	ld	s0,0(sp)
    80005c54:	01010113          	addi	sp,sp,16
    80005c58:	00008067          	ret

0000000080005c5c <_ZN6ThreadC1EPFvPvES0_>:
Thread::Thread(void (*body)(void*), void* arg): handle(nullptr), body(body), arg(arg) {}
    80005c5c:	ff010113          	addi	sp,sp,-16
    80005c60:	00813423          	sd	s0,8(sp)
    80005c64:	01010413          	addi	s0,sp,16
    80005c68:	00004797          	auipc	a5,0x4
    80005c6c:	b6878793          	addi	a5,a5,-1176 # 800097d0 <_ZTV6Thread+0x10>
    80005c70:	00f53023          	sd	a5,0(a0)
    80005c74:	00053423          	sd	zero,8(a0)
    80005c78:	00b53823          	sd	a1,16(a0)
    80005c7c:	00c53c23          	sd	a2,24(a0)
    80005c80:	00813403          	ld	s0,8(sp)
    80005c84:	01010113          	addi	sp,sp,16
    80005c88:	00008067          	ret

0000000080005c8c <_ZN6ThreadC1Ev>:
Thread::Thread(): handle(nullptr), body(wrapper), arg(this) {}
    80005c8c:	ff010113          	addi	sp,sp,-16
    80005c90:	00813423          	sd	s0,8(sp)
    80005c94:	01010413          	addi	s0,sp,16
    80005c98:	00004797          	auipc	a5,0x4
    80005c9c:	b3878793          	addi	a5,a5,-1224 # 800097d0 <_ZTV6Thread+0x10>
    80005ca0:	00f53023          	sd	a5,0(a0)
    80005ca4:	00053423          	sd	zero,8(a0)
    80005ca8:	00000797          	auipc	a5,0x0
    80005cac:	e3078793          	addi	a5,a5,-464 # 80005ad8 <_ZN6Thread7wrapperEPv>
    80005cb0:	00f53823          	sd	a5,16(a0)
    80005cb4:	00a53c23          	sd	a0,24(a0)
    80005cb8:	00813403          	ld	s0,8(sp)
    80005cbc:	01010113          	addi	sp,sp,16
    80005cc0:	00008067          	ret

0000000080005cc4 <_ZN6Thread5startEv>:
int Thread::start(){
    80005cc4:	ff010113          	addi	sp,sp,-16
    80005cc8:	00113423          	sd	ra,8(sp)
    80005ccc:	00813023          	sd	s0,0(sp)
    80005cd0:	01010413          	addi	s0,sp,16
    return thread_create(&handle, body, arg);
    80005cd4:	01853603          	ld	a2,24(a0)
    80005cd8:	01053583          	ld	a1,16(a0)
    80005cdc:	00850513          	addi	a0,a0,8
    80005ce0:	00000097          	auipc	ra,0x0
    80005ce4:	ba4080e7          	jalr	-1116(ra) # 80005884 <_Z13thread_createPP7_threadPFvPvES2_>
}
    80005ce8:	00813083          	ld	ra,8(sp)
    80005cec:	00013403          	ld	s0,0(sp)
    80005cf0:	01010113          	addi	sp,sp,16
    80005cf4:	00008067          	ret

0000000080005cf8 <_ZN6Thread8dispatchEv>:
void Thread::dispatch(){
    80005cf8:	ff010113          	addi	sp,sp,-16
    80005cfc:	00113423          	sd	ra,8(sp)
    80005d00:	00813023          	sd	s0,0(sp)
    80005d04:	01010413          	addi	s0,sp,16
    thread_dispatch();
    80005d08:	00000097          	auipc	ra,0x0
    80005d0c:	c28080e7          	jalr	-984(ra) # 80005930 <_Z15thread_dispatchv>
}
    80005d10:	00813083          	ld	ra,8(sp)
    80005d14:	00013403          	ld	s0,0(sp)
    80005d18:	01010113          	addi	sp,sp,16
    80005d1c:	00008067          	ret

0000000080005d20 <_ZN6Thread5sleepEm>:
int Thread::sleep(time_t time){
    80005d20:	ff010113          	addi	sp,sp,-16
    80005d24:	00813423          	sd	s0,8(sp)
    80005d28:	01010413          	addi	s0,sp,16
}
    80005d2c:	00000513          	li	a0,0
    80005d30:	00813403          	ld	s0,8(sp)
    80005d34:	01010113          	addi	sp,sp,16
    80005d38:	00008067          	ret

0000000080005d3c <_ZN9SemaphoreC1Ei>:
Semaphore::Semaphore(int value){
    80005d3c:	ff010113          	addi	sp,sp,-16
    80005d40:	00113423          	sd	ra,8(sp)
    80005d44:	00813023          	sd	s0,0(sp)
    80005d48:	01010413          	addi	s0,sp,16
    80005d4c:	00004797          	auipc	a5,0x4
    80005d50:	aac78793          	addi	a5,a5,-1364 # 800097f8 <_ZTV9Semaphore+0x10>
    80005d54:	00f53023          	sd	a5,0(a0)
    sem_open(&handle, value);
    80005d58:	00850513          	addi	a0,a0,8
    80005d5c:	00000097          	auipc	ra,0x0
    80005d60:	bf8080e7          	jalr	-1032(ra) # 80005954 <_Z8sem_openPP4_semj>
}
    80005d64:	00813083          	ld	ra,8(sp)
    80005d68:	00013403          	ld	s0,0(sp)
    80005d6c:	01010113          	addi	sp,sp,16
    80005d70:	00008067          	ret

0000000080005d74 <_ZN9Semaphore4waitEv>:

int Semaphore::wait(){
    80005d74:	ff010113          	addi	sp,sp,-16
    80005d78:	00113423          	sd	ra,8(sp)
    80005d7c:	00813023          	sd	s0,0(sp)
    80005d80:	01010413          	addi	s0,sp,16
    return sem_wait(handle);
    80005d84:	00853503          	ld	a0,8(a0)
    80005d88:	00000097          	auipc	ra,0x0
    80005d8c:	c30080e7          	jalr	-976(ra) # 800059b8 <_Z8sem_waitP4_sem>
}
    80005d90:	00813083          	ld	ra,8(sp)
    80005d94:	00013403          	ld	s0,0(sp)
    80005d98:	01010113          	addi	sp,sp,16
    80005d9c:	00008067          	ret

0000000080005da0 <_ZN9Semaphore6signalEv>:

int Semaphore::signal(){
    80005da0:	ff010113          	addi	sp,sp,-16
    80005da4:	00113423          	sd	ra,8(sp)
    80005da8:	00813023          	sd	s0,0(sp)
    80005dac:	01010413          	addi	s0,sp,16
    return sem_signal(handle);
    80005db0:	00853503          	ld	a0,8(a0)
    80005db4:	00000097          	auipc	ra,0x0
    80005db8:	c34080e7          	jalr	-972(ra) # 800059e8 <_Z10sem_signalP4_sem>
}
    80005dbc:	00813083          	ld	ra,8(sp)
    80005dc0:	00013403          	ld	s0,0(sp)
    80005dc4:	01010113          	addi	sp,sp,16
    80005dc8:	00008067          	ret

0000000080005dcc <_ZN7Console4getcEv>:

char Console::getc() {
    80005dcc:	ff010113          	addi	sp,sp,-16
    80005dd0:	00113423          	sd	ra,8(sp)
    80005dd4:	00813023          	sd	s0,0(sp)
    80005dd8:	01010413          	addi	s0,sp,16
    return ::getc();  
    80005ddc:	00000097          	auipc	ra,0x0
    80005de0:	c58080e7          	jalr	-936(ra) # 80005a34 <_Z4getcv>
}
    80005de4:	00813083          	ld	ra,8(sp)
    80005de8:	00013403          	ld	s0,0(sp)
    80005dec:	01010113          	addi	sp,sp,16
    80005df0:	00008067          	ret

0000000080005df4 <_ZN7Console4putcEc>:

void Console::putc(char c) {
    80005df4:	ff010113          	addi	sp,sp,-16
    80005df8:	00113423          	sd	ra,8(sp)
    80005dfc:	00813023          	sd	s0,0(sp)
    80005e00:	01010413          	addi	s0,sp,16
    ::putc(c);        
    80005e04:	00000097          	auipc	ra,0x0
    80005e08:	c5c080e7          	jalr	-932(ra) # 80005a60 <_Z4putcc>
    80005e0c:	00813083          	ld	ra,8(sp)
    80005e10:	00013403          	ld	s0,0(sp)
    80005e14:	01010113          	addi	sp,sp,16
    80005e18:	00008067          	ret

0000000080005e1c <_ZN6Thread3runEv>:
        thread_t handle;
        void (*body)(void*);
        void* arg;
    protected:
        Thread();
        virtual void run(){};
    80005e1c:	ff010113          	addi	sp,sp,-16
    80005e20:	00813423          	sd	s0,8(sp)
    80005e24:	01010413          	addi	s0,sp,16
    80005e28:	00813403          	ld	s0,8(sp)
    80005e2c:	01010113          	addi	sp,sp,16
    80005e30:	00008067          	ret

0000000080005e34 <_ZN3TCB13threadWrapperEv>:

    TCB::contextSwitch(&old->context, &running->context);
}

void TCB::threadWrapper()
{
    80005e34:	ff010113          	addi	sp,sp,-16
    80005e38:	00113423          	sd	ra,8(sp)
    80005e3c:	00813023          	sd	s0,0(sp)
    80005e40:	01010413          	addi	s0,sp,16
    Riscv::popSppSpie();
    80005e44:	fffff097          	auipc	ra,0xfffff
    80005e48:	224080e7          	jalr	548(ra) # 80005068 <_ZN5Riscv10popSppSpieEv>
    running->body(running->arg);
    80005e4c:	00006797          	auipc	a5,0x6
    80005e50:	8cc7b783          	ld	a5,-1844(a5) # 8000b718 <_ZN3TCB7runningE>
    80005e54:	0007b703          	ld	a4,0(a5)
    80005e58:	0087b503          	ld	a0,8(a5)
    80005e5c:	000700e7          	jalr	a4
    thread_exit();
    80005e60:	00000097          	auipc	ra,0x0
    80005e64:	aa4080e7          	jalr	-1372(ra) # 80005904 <_Z11thread_exitv>
}
    80005e68:	00813083          	ld	ra,8(sp)
    80005e6c:	00013403          	ld	s0,0(sp)
    80005e70:	01010113          	addi	sp,sp,16
    80005e74:	00008067          	ret

0000000080005e78 <_ZN3TCBC1EPFvPvES0_Pm>:
            id(identifikator++)
    80005e78:	00b53023          	sd	a1,0(a0)
    80005e7c:	00c53423          	sd	a2,8(a0)
            stack(body != nullptr ? stack : nullptr),
    80005e80:	06058e63          	beqz	a1,80005efc <_ZN3TCBC1EPFvPvES0_Pm+0x84>
    80005e84:	00068793          	mv	a5,a3
            id(identifikator++)
    80005e88:	00f53823          	sd	a5,16(a0)
    80005e8c:	00000797          	auipc	a5,0x0
    80005e90:	fa878793          	addi	a5,a5,-88 # 80005e34 <_ZN3TCB13threadWrapperEv>
    80005e94:	00f53c23          	sd	a5,24(a0)
                stack != nullptr ? (uint64)((char*)stack + DEFAULT_STACK_SIZE) : 0
    80005e98:	06068663          	beqz	a3,80005f04 <_ZN3TCBC1EPFvPvES0_Pm+0x8c>
    80005e9c:	000017b7          	lui	a5,0x1
    80005ea0:	00f686b3          	add	a3,a3,a5
            id(identifikator++)
    80005ea4:	02d53023          	sd	a3,32(a0)
    80005ea8:	00200793          	li	a5,2
    80005eac:	02f53423          	sd	a5,40(a0)
    80005eb0:	02050823          	sb	zero,48(a0)
    80005eb4:	020508a3          	sb	zero,49(a0)
    80005eb8:	00006717          	auipc	a4,0x6
    80005ebc:	85070713          	addi	a4,a4,-1968 # 8000b708 <_ZN3TCB13identifikatorE>
    80005ec0:	00072783          	lw	a5,0(a4)
    80005ec4:	0017869b          	addiw	a3,a5,1
    80005ec8:	00d72023          	sw	a3,0(a4)
    80005ecc:	02f52a23          	sw	a5,52(a0)
        if (body != nullptr) { Scheduler::put(this); }
    80005ed0:	02058e63          	beqz	a1,80005f0c <_ZN3TCBC1EPFvPvES0_Pm+0x94>
TCB::TCB(Body body, void* arg, uint64 *stack) :
    80005ed4:	ff010113          	addi	sp,sp,-16
    80005ed8:	00113423          	sd	ra,8(sp)
    80005edc:	00813023          	sd	s0,0(sp)
    80005ee0:	01010413          	addi	s0,sp,16
        if (body != nullptr) { Scheduler::put(this); }
    80005ee4:	fffff097          	auipc	ra,0xfffff
    80005ee8:	574080e7          	jalr	1396(ra) # 80005458 <_ZN9Scheduler3putEP3TCB>
    }
    80005eec:	00813083          	ld	ra,8(sp)
    80005ef0:	00013403          	ld	s0,0(sp)
    80005ef4:	01010113          	addi	sp,sp,16
    80005ef8:	00008067          	ret
            stack(body != nullptr ? stack : nullptr),
    80005efc:	00000793          	li	a5,0
    80005f00:	f89ff06f          	j	80005e88 <_ZN3TCBC1EPFvPvES0_Pm+0x10>
                stack != nullptr ? (uint64)((char*)stack + DEFAULT_STACK_SIZE) : 0
    80005f04:	00000693          	li	a3,0
    80005f08:	f9dff06f          	j	80005ea4 <_ZN3TCBC1EPFvPvES0_Pm+0x2c>
    80005f0c:	00008067          	ret

0000000080005f10 <_ZN3TCB12createThreadEPFvPvES0_Pm>:
{
    80005f10:	fd010113          	addi	sp,sp,-48
    80005f14:	02113423          	sd	ra,40(sp)
    80005f18:	02813023          	sd	s0,32(sp)
    80005f1c:	00913c23          	sd	s1,24(sp)
    80005f20:	01213823          	sd	s2,16(sp)
    80005f24:	01313423          	sd	s3,8(sp)
    80005f28:	01413023          	sd	s4,0(sp)
    80005f2c:	03010413          	addi	s0,sp,48
    80005f30:	00050913          	mv	s2,a0
    80005f34:	00058993          	mv	s3,a1
    80005f38:	00060a13          	mv	s4,a2
    return new TCB(body, arg, stack);
    80005f3c:	03800513          	li	a0,56
    80005f40:	00000097          	auipc	ra,0x0
    80005f44:	bfc080e7          	jalr	-1028(ra) # 80005b3c <_Znwm>
    80005f48:	00050493          	mv	s1,a0
    80005f4c:	000a0693          	mv	a3,s4
    80005f50:	00098613          	mv	a2,s3
    80005f54:	00090593          	mv	a1,s2
    80005f58:	00000097          	auipc	ra,0x0
    80005f5c:	f20080e7          	jalr	-224(ra) # 80005e78 <_ZN3TCBC1EPFvPvES0_Pm>
    80005f60:	0200006f          	j	80005f80 <_ZN3TCB12createThreadEPFvPvES0_Pm+0x70>
    80005f64:	00050913          	mv	s2,a0
    80005f68:	00048513          	mv	a0,s1
    80005f6c:	00000097          	auipc	ra,0x0
    80005f70:	c20080e7          	jalr	-992(ra) # 80005b8c <_ZdlPv>
    80005f74:	00090513          	mv	a0,s2
    80005f78:	00007097          	auipc	ra,0x7
    80005f7c:	8b0080e7          	jalr	-1872(ra) # 8000c828 <_Unwind_Resume>
}
    80005f80:	00048513          	mv	a0,s1
    80005f84:	02813083          	ld	ra,40(sp)
    80005f88:	02013403          	ld	s0,32(sp)
    80005f8c:	01813483          	ld	s1,24(sp)
    80005f90:	01013903          	ld	s2,16(sp)
    80005f94:	00813983          	ld	s3,8(sp)
    80005f98:	00013a03          	ld	s4,0(sp)
    80005f9c:	03010113          	addi	sp,sp,48
    80005fa0:	00008067          	ret

0000000080005fa4 <_ZN3TCB8dispatchEv>:
{
    80005fa4:	fe010113          	addi	sp,sp,-32
    80005fa8:	00113c23          	sd	ra,24(sp)
    80005fac:	00813823          	sd	s0,16(sp)
    80005fb0:	00913423          	sd	s1,8(sp)
    80005fb4:	02010413          	addi	s0,sp,32
    TCB *old = running;
    80005fb8:	00005497          	auipc	s1,0x5
    80005fbc:	7604b483          	ld	s1,1888(s1) # 8000b718 <_ZN3TCB7runningE>
    bool isFinished() const { return finished; }
    80005fc0:	0304c783          	lbu	a5,48(s1)
    if (!old->isFinished() && !old->isBlocked()) { Scheduler::put(old); }
    80005fc4:	00079663          	bnez	a5,80005fd0 <_ZN3TCB8dispatchEv+0x2c>
    bool isBlocked() const { return blocked; }
    80005fc8:	0314c783          	lbu	a5,49(s1)
    80005fcc:	02078c63          	beqz	a5,80006004 <_ZN3TCB8dispatchEv+0x60>
    running = Scheduler::get();
    80005fd0:	fffff097          	auipc	ra,0xfffff
    80005fd4:	420080e7          	jalr	1056(ra) # 800053f0 <_ZN9Scheduler3getEv>
    80005fd8:	00005797          	auipc	a5,0x5
    80005fdc:	74a7b023          	sd	a0,1856(a5) # 8000b718 <_ZN3TCB7runningE>
    TCB::contextSwitch(&old->context, &running->context);
    80005fe0:	01850593          	addi	a1,a0,24
    80005fe4:	01848513          	addi	a0,s1,24
    80005fe8:	ffffb097          	auipc	ra,0xffffb
    80005fec:	018080e7          	jalr	24(ra) # 80001000 <_ZN3TCB13contextSwitchEPNS_7ContextES1_>
}
    80005ff0:	01813083          	ld	ra,24(sp)
    80005ff4:	01013403          	ld	s0,16(sp)
    80005ff8:	00813483          	ld	s1,8(sp)
    80005ffc:	02010113          	addi	sp,sp,32
    80006000:	00008067          	ret
    if (!old->isFinished() && !old->isBlocked()) { Scheduler::put(old); }
    80006004:	00048513          	mv	a0,s1
    80006008:	fffff097          	auipc	ra,0xfffff
    8000600c:	450080e7          	jalr	1104(ra) # 80005458 <_ZN9Scheduler3putEP3TCB>
    80006010:	fc1ff06f          	j	80005fd0 <_ZN3TCB8dispatchEv+0x2c>

0000000080006014 <_ZN3TCB4exitEv>:

void TCB::exit()
{
    80006014:	ff010113          	addi	sp,sp,-16
    80006018:	00113423          	sd	ra,8(sp)
    8000601c:	00813023          	sd	s0,0(sp)
    80006020:	01010413          	addi	s0,sp,16
    if(running->body)
    80006024:	00005797          	auipc	a5,0x5
    80006028:	6f47b783          	ld	a5,1780(a5) # 8000b718 <_ZN3TCB7runningE>
    8000602c:	0007b703          	ld	a4,0(a5)
    80006030:	00070663          	beqz	a4,8000603c <_ZN3TCB4exitEv+0x28>
    void setFinished(bool value) { finished = value; }
    80006034:	00100713          	li	a4,1
    80006038:	02e78823          	sb	a4,48(a5)
        running->setFinished(true);
    dispatch();
    8000603c:	00000097          	auipc	ra,0x0
    80006040:	f68080e7          	jalr	-152(ra) # 80005fa4 <_ZN3TCB8dispatchEv>
    80006044:	00813083          	ld	ra,8(sp)
    80006048:	00013403          	ld	s0,0(sp)
    8000604c:	01010113          	addi	sp,sp,16
    80006050:	00008067          	ret

0000000080006054 <start>:
    80006054:	ff010113          	addi	sp,sp,-16
    80006058:	00813423          	sd	s0,8(sp)
    8000605c:	01010413          	addi	s0,sp,16
    80006060:	300027f3          	csrr	a5,mstatus
    80006064:	ffffe737          	lui	a4,0xffffe
    80006068:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff1e3f>
    8000606c:	00e7f7b3          	and	a5,a5,a4
    80006070:	00001737          	lui	a4,0x1
    80006074:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80006078:	00e7e7b3          	or	a5,a5,a4
    8000607c:	30079073          	csrw	mstatus,a5
    80006080:	00000797          	auipc	a5,0x0
    80006084:	16078793          	addi	a5,a5,352 # 800061e0 <system_main>
    80006088:	34179073          	csrw	mepc,a5
    8000608c:	00000793          	li	a5,0
    80006090:	18079073          	csrw	satp,a5
    80006094:	000107b7          	lui	a5,0x10
    80006098:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    8000609c:	30279073          	csrw	medeleg,a5
    800060a0:	30379073          	csrw	mideleg,a5
    800060a4:	104027f3          	csrr	a5,sie
    800060a8:	2227e793          	ori	a5,a5,546
    800060ac:	10479073          	csrw	sie,a5
    800060b0:	fff00793          	li	a5,-1
    800060b4:	00a7d793          	srli	a5,a5,0xa
    800060b8:	3b079073          	csrw	pmpaddr0,a5
    800060bc:	00f00793          	li	a5,15
    800060c0:	3a079073          	csrw	pmpcfg0,a5
    800060c4:	f14027f3          	csrr	a5,mhartid
    800060c8:	0200c737          	lui	a4,0x200c
    800060cc:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    800060d0:	0007869b          	sext.w	a3,a5
    800060d4:	00269713          	slli	a4,a3,0x2
    800060d8:	000f4637          	lui	a2,0xf4
    800060dc:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    800060e0:	00d70733          	add	a4,a4,a3
    800060e4:	0037979b          	slliw	a5,a5,0x3
    800060e8:	020046b7          	lui	a3,0x2004
    800060ec:	00d787b3          	add	a5,a5,a3
    800060f0:	00c585b3          	add	a1,a1,a2
    800060f4:	00371693          	slli	a3,a4,0x3
    800060f8:	00005717          	auipc	a4,0x5
    800060fc:	66870713          	addi	a4,a4,1640 # 8000b760 <timer_scratch>
    80006100:	00b7b023          	sd	a1,0(a5)
    80006104:	00d70733          	add	a4,a4,a3
    80006108:	00f73c23          	sd	a5,24(a4)
    8000610c:	02c73023          	sd	a2,32(a4)
    80006110:	34071073          	csrw	mscratch,a4
    80006114:	00000797          	auipc	a5,0x0
    80006118:	6ec78793          	addi	a5,a5,1772 # 80006800 <timervec>
    8000611c:	30579073          	csrw	mtvec,a5
    80006120:	300027f3          	csrr	a5,mstatus
    80006124:	0087e793          	ori	a5,a5,8
    80006128:	30079073          	csrw	mstatus,a5
    8000612c:	304027f3          	csrr	a5,mie
    80006130:	0807e793          	ori	a5,a5,128
    80006134:	30479073          	csrw	mie,a5
    80006138:	f14027f3          	csrr	a5,mhartid
    8000613c:	0007879b          	sext.w	a5,a5
    80006140:	00078213          	mv	tp,a5
    80006144:	30200073          	mret
    80006148:	00813403          	ld	s0,8(sp)
    8000614c:	01010113          	addi	sp,sp,16
    80006150:	00008067          	ret

0000000080006154 <timerinit>:
    80006154:	ff010113          	addi	sp,sp,-16
    80006158:	00813423          	sd	s0,8(sp)
    8000615c:	01010413          	addi	s0,sp,16
    80006160:	f14027f3          	csrr	a5,mhartid
    80006164:	0200c737          	lui	a4,0x200c
    80006168:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    8000616c:	0007869b          	sext.w	a3,a5
    80006170:	00269713          	slli	a4,a3,0x2
    80006174:	000f4637          	lui	a2,0xf4
    80006178:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    8000617c:	00d70733          	add	a4,a4,a3
    80006180:	0037979b          	slliw	a5,a5,0x3
    80006184:	020046b7          	lui	a3,0x2004
    80006188:	00d787b3          	add	a5,a5,a3
    8000618c:	00c585b3          	add	a1,a1,a2
    80006190:	00371693          	slli	a3,a4,0x3
    80006194:	00005717          	auipc	a4,0x5
    80006198:	5cc70713          	addi	a4,a4,1484 # 8000b760 <timer_scratch>
    8000619c:	00b7b023          	sd	a1,0(a5)
    800061a0:	00d70733          	add	a4,a4,a3
    800061a4:	00f73c23          	sd	a5,24(a4)
    800061a8:	02c73023          	sd	a2,32(a4)
    800061ac:	34071073          	csrw	mscratch,a4
    800061b0:	00000797          	auipc	a5,0x0
    800061b4:	65078793          	addi	a5,a5,1616 # 80006800 <timervec>
    800061b8:	30579073          	csrw	mtvec,a5
    800061bc:	300027f3          	csrr	a5,mstatus
    800061c0:	0087e793          	ori	a5,a5,8
    800061c4:	30079073          	csrw	mstatus,a5
    800061c8:	304027f3          	csrr	a5,mie
    800061cc:	0807e793          	ori	a5,a5,128
    800061d0:	30479073          	csrw	mie,a5
    800061d4:	00813403          	ld	s0,8(sp)
    800061d8:	01010113          	addi	sp,sp,16
    800061dc:	00008067          	ret

00000000800061e0 <system_main>:
    800061e0:	fe010113          	addi	sp,sp,-32
    800061e4:	00813823          	sd	s0,16(sp)
    800061e8:	00913423          	sd	s1,8(sp)
    800061ec:	00113c23          	sd	ra,24(sp)
    800061f0:	02010413          	addi	s0,sp,32
    800061f4:	00000097          	auipc	ra,0x0
    800061f8:	0c4080e7          	jalr	196(ra) # 800062b8 <cpuid>
    800061fc:	00005497          	auipc	s1,0x5
    80006200:	52448493          	addi	s1,s1,1316 # 8000b720 <started>
    80006204:	02050263          	beqz	a0,80006228 <system_main+0x48>
    80006208:	0004a783          	lw	a5,0(s1)
    8000620c:	0007879b          	sext.w	a5,a5
    80006210:	fe078ce3          	beqz	a5,80006208 <system_main+0x28>
    80006214:	0ff0000f          	fence
    80006218:	00003517          	auipc	a0,0x3
    8000621c:	62050513          	addi	a0,a0,1568 # 80009838 <_ZTV9Semaphore+0x50>
    80006220:	00001097          	auipc	ra,0x1
    80006224:	a7c080e7          	jalr	-1412(ra) # 80006c9c <panic>
    80006228:	00001097          	auipc	ra,0x1
    8000622c:	9d0080e7          	jalr	-1584(ra) # 80006bf8 <consoleinit>
    80006230:	00001097          	auipc	ra,0x1
    80006234:	15c080e7          	jalr	348(ra) # 8000738c <printfinit>
    80006238:	00003517          	auipc	a0,0x3
    8000623c:	2d850513          	addi	a0,a0,728 # 80009510 <_ZTV7WorkerD+0x168>
    80006240:	00001097          	auipc	ra,0x1
    80006244:	ab8080e7          	jalr	-1352(ra) # 80006cf8 <__printf>
    80006248:	00003517          	auipc	a0,0x3
    8000624c:	5c050513          	addi	a0,a0,1472 # 80009808 <_ZTV9Semaphore+0x20>
    80006250:	00001097          	auipc	ra,0x1
    80006254:	aa8080e7          	jalr	-1368(ra) # 80006cf8 <__printf>
    80006258:	00003517          	auipc	a0,0x3
    8000625c:	2b850513          	addi	a0,a0,696 # 80009510 <_ZTV7WorkerD+0x168>
    80006260:	00001097          	auipc	ra,0x1
    80006264:	a98080e7          	jalr	-1384(ra) # 80006cf8 <__printf>
    80006268:	00001097          	auipc	ra,0x1
    8000626c:	4b0080e7          	jalr	1200(ra) # 80007718 <kinit>
    80006270:	00000097          	auipc	ra,0x0
    80006274:	148080e7          	jalr	328(ra) # 800063b8 <trapinit>
    80006278:	00000097          	auipc	ra,0x0
    8000627c:	16c080e7          	jalr	364(ra) # 800063e4 <trapinithart>
    80006280:	00000097          	auipc	ra,0x0
    80006284:	5c0080e7          	jalr	1472(ra) # 80006840 <plicinit>
    80006288:	00000097          	auipc	ra,0x0
    8000628c:	5e0080e7          	jalr	1504(ra) # 80006868 <plicinithart>
    80006290:	00000097          	auipc	ra,0x0
    80006294:	078080e7          	jalr	120(ra) # 80006308 <userinit>
    80006298:	0ff0000f          	fence
    8000629c:	00100793          	li	a5,1
    800062a0:	00003517          	auipc	a0,0x3
    800062a4:	58050513          	addi	a0,a0,1408 # 80009820 <_ZTV9Semaphore+0x38>
    800062a8:	00f4a023          	sw	a5,0(s1)
    800062ac:	00001097          	auipc	ra,0x1
    800062b0:	a4c080e7          	jalr	-1460(ra) # 80006cf8 <__printf>
    800062b4:	0000006f          	j	800062b4 <system_main+0xd4>

00000000800062b8 <cpuid>:
    800062b8:	ff010113          	addi	sp,sp,-16
    800062bc:	00813423          	sd	s0,8(sp)
    800062c0:	01010413          	addi	s0,sp,16
    800062c4:	00020513          	mv	a0,tp
    800062c8:	00813403          	ld	s0,8(sp)
    800062cc:	0005051b          	sext.w	a0,a0
    800062d0:	01010113          	addi	sp,sp,16
    800062d4:	00008067          	ret

00000000800062d8 <mycpu>:
    800062d8:	ff010113          	addi	sp,sp,-16
    800062dc:	00813423          	sd	s0,8(sp)
    800062e0:	01010413          	addi	s0,sp,16
    800062e4:	00020793          	mv	a5,tp
    800062e8:	00813403          	ld	s0,8(sp)
    800062ec:	0007879b          	sext.w	a5,a5
    800062f0:	00779793          	slli	a5,a5,0x7
    800062f4:	00006517          	auipc	a0,0x6
    800062f8:	49c50513          	addi	a0,a0,1180 # 8000c790 <cpus>
    800062fc:	00f50533          	add	a0,a0,a5
    80006300:	01010113          	addi	sp,sp,16
    80006304:	00008067          	ret

0000000080006308 <userinit>:
    80006308:	ff010113          	addi	sp,sp,-16
    8000630c:	00813423          	sd	s0,8(sp)
    80006310:	01010413          	addi	s0,sp,16
    80006314:	00813403          	ld	s0,8(sp)
    80006318:	01010113          	addi	sp,sp,16
    8000631c:	fffff317          	auipc	t1,0xfffff
    80006320:	80830067          	jr	-2040(t1) # 80004b24 <main>

0000000080006324 <either_copyout>:
    80006324:	ff010113          	addi	sp,sp,-16
    80006328:	00813023          	sd	s0,0(sp)
    8000632c:	00113423          	sd	ra,8(sp)
    80006330:	01010413          	addi	s0,sp,16
    80006334:	02051663          	bnez	a0,80006360 <either_copyout+0x3c>
    80006338:	00058513          	mv	a0,a1
    8000633c:	00060593          	mv	a1,a2
    80006340:	0006861b          	sext.w	a2,a3
    80006344:	00002097          	auipc	ra,0x2
    80006348:	c60080e7          	jalr	-928(ra) # 80007fa4 <__memmove>
    8000634c:	00813083          	ld	ra,8(sp)
    80006350:	00013403          	ld	s0,0(sp)
    80006354:	00000513          	li	a0,0
    80006358:	01010113          	addi	sp,sp,16
    8000635c:	00008067          	ret
    80006360:	00003517          	auipc	a0,0x3
    80006364:	50050513          	addi	a0,a0,1280 # 80009860 <_ZTV9Semaphore+0x78>
    80006368:	00001097          	auipc	ra,0x1
    8000636c:	934080e7          	jalr	-1740(ra) # 80006c9c <panic>

0000000080006370 <either_copyin>:
    80006370:	ff010113          	addi	sp,sp,-16
    80006374:	00813023          	sd	s0,0(sp)
    80006378:	00113423          	sd	ra,8(sp)
    8000637c:	01010413          	addi	s0,sp,16
    80006380:	02059463          	bnez	a1,800063a8 <either_copyin+0x38>
    80006384:	00060593          	mv	a1,a2
    80006388:	0006861b          	sext.w	a2,a3
    8000638c:	00002097          	auipc	ra,0x2
    80006390:	c18080e7          	jalr	-1000(ra) # 80007fa4 <__memmove>
    80006394:	00813083          	ld	ra,8(sp)
    80006398:	00013403          	ld	s0,0(sp)
    8000639c:	00000513          	li	a0,0
    800063a0:	01010113          	addi	sp,sp,16
    800063a4:	00008067          	ret
    800063a8:	00003517          	auipc	a0,0x3
    800063ac:	4e050513          	addi	a0,a0,1248 # 80009888 <_ZTV9Semaphore+0xa0>
    800063b0:	00001097          	auipc	ra,0x1
    800063b4:	8ec080e7          	jalr	-1812(ra) # 80006c9c <panic>

00000000800063b8 <trapinit>:
    800063b8:	ff010113          	addi	sp,sp,-16
    800063bc:	00813423          	sd	s0,8(sp)
    800063c0:	01010413          	addi	s0,sp,16
    800063c4:	00813403          	ld	s0,8(sp)
    800063c8:	00003597          	auipc	a1,0x3
    800063cc:	4e858593          	addi	a1,a1,1256 # 800098b0 <_ZTV9Semaphore+0xc8>
    800063d0:	00006517          	auipc	a0,0x6
    800063d4:	44050513          	addi	a0,a0,1088 # 8000c810 <tickslock>
    800063d8:	01010113          	addi	sp,sp,16
    800063dc:	00001317          	auipc	t1,0x1
    800063e0:	5cc30067          	jr	1484(t1) # 800079a8 <initlock>

00000000800063e4 <trapinithart>:
    800063e4:	ff010113          	addi	sp,sp,-16
    800063e8:	00813423          	sd	s0,8(sp)
    800063ec:	01010413          	addi	s0,sp,16
    800063f0:	00000797          	auipc	a5,0x0
    800063f4:	30078793          	addi	a5,a5,768 # 800066f0 <kernelvec>
    800063f8:	10579073          	csrw	stvec,a5
    800063fc:	00813403          	ld	s0,8(sp)
    80006400:	01010113          	addi	sp,sp,16
    80006404:	00008067          	ret

0000000080006408 <usertrap>:
    80006408:	ff010113          	addi	sp,sp,-16
    8000640c:	00813423          	sd	s0,8(sp)
    80006410:	01010413          	addi	s0,sp,16
    80006414:	00813403          	ld	s0,8(sp)
    80006418:	01010113          	addi	sp,sp,16
    8000641c:	00008067          	ret

0000000080006420 <usertrapret>:
    80006420:	ff010113          	addi	sp,sp,-16
    80006424:	00813423          	sd	s0,8(sp)
    80006428:	01010413          	addi	s0,sp,16
    8000642c:	00813403          	ld	s0,8(sp)
    80006430:	01010113          	addi	sp,sp,16
    80006434:	00008067          	ret

0000000080006438 <kerneltrap>:
    80006438:	fe010113          	addi	sp,sp,-32
    8000643c:	00813823          	sd	s0,16(sp)
    80006440:	00113c23          	sd	ra,24(sp)
    80006444:	00913423          	sd	s1,8(sp)
    80006448:	02010413          	addi	s0,sp,32
    8000644c:	142025f3          	csrr	a1,scause
    80006450:	100027f3          	csrr	a5,sstatus
    80006454:	0027f793          	andi	a5,a5,2
    80006458:	10079c63          	bnez	a5,80006570 <kerneltrap+0x138>
    8000645c:	142027f3          	csrr	a5,scause
    80006460:	0207ce63          	bltz	a5,8000649c <kerneltrap+0x64>
    80006464:	00003517          	auipc	a0,0x3
    80006468:	49450513          	addi	a0,a0,1172 # 800098f8 <_ZTV9Semaphore+0x110>
    8000646c:	00001097          	auipc	ra,0x1
    80006470:	88c080e7          	jalr	-1908(ra) # 80006cf8 <__printf>
    80006474:	141025f3          	csrr	a1,sepc
    80006478:	14302673          	csrr	a2,stval
    8000647c:	00003517          	auipc	a0,0x3
    80006480:	48c50513          	addi	a0,a0,1164 # 80009908 <_ZTV9Semaphore+0x120>
    80006484:	00001097          	auipc	ra,0x1
    80006488:	874080e7          	jalr	-1932(ra) # 80006cf8 <__printf>
    8000648c:	00003517          	auipc	a0,0x3
    80006490:	49450513          	addi	a0,a0,1172 # 80009920 <_ZTV9Semaphore+0x138>
    80006494:	00001097          	auipc	ra,0x1
    80006498:	808080e7          	jalr	-2040(ra) # 80006c9c <panic>
    8000649c:	0ff7f713          	andi	a4,a5,255
    800064a0:	00900693          	li	a3,9
    800064a4:	04d70063          	beq	a4,a3,800064e4 <kerneltrap+0xac>
    800064a8:	fff00713          	li	a4,-1
    800064ac:	03f71713          	slli	a4,a4,0x3f
    800064b0:	00170713          	addi	a4,a4,1
    800064b4:	fae798e3          	bne	a5,a4,80006464 <kerneltrap+0x2c>
    800064b8:	00000097          	auipc	ra,0x0
    800064bc:	e00080e7          	jalr	-512(ra) # 800062b8 <cpuid>
    800064c0:	06050663          	beqz	a0,8000652c <kerneltrap+0xf4>
    800064c4:	144027f3          	csrr	a5,sip
    800064c8:	ffd7f793          	andi	a5,a5,-3
    800064cc:	14479073          	csrw	sip,a5
    800064d0:	01813083          	ld	ra,24(sp)
    800064d4:	01013403          	ld	s0,16(sp)
    800064d8:	00813483          	ld	s1,8(sp)
    800064dc:	02010113          	addi	sp,sp,32
    800064e0:	00008067          	ret
    800064e4:	00000097          	auipc	ra,0x0
    800064e8:	3d0080e7          	jalr	976(ra) # 800068b4 <plic_claim>
    800064ec:	00a00793          	li	a5,10
    800064f0:	00050493          	mv	s1,a0
    800064f4:	06f50863          	beq	a0,a5,80006564 <kerneltrap+0x12c>
    800064f8:	fc050ce3          	beqz	a0,800064d0 <kerneltrap+0x98>
    800064fc:	00050593          	mv	a1,a0
    80006500:	00003517          	auipc	a0,0x3
    80006504:	3d850513          	addi	a0,a0,984 # 800098d8 <_ZTV9Semaphore+0xf0>
    80006508:	00000097          	auipc	ra,0x0
    8000650c:	7f0080e7          	jalr	2032(ra) # 80006cf8 <__printf>
    80006510:	01013403          	ld	s0,16(sp)
    80006514:	01813083          	ld	ra,24(sp)
    80006518:	00048513          	mv	a0,s1
    8000651c:	00813483          	ld	s1,8(sp)
    80006520:	02010113          	addi	sp,sp,32
    80006524:	00000317          	auipc	t1,0x0
    80006528:	3c830067          	jr	968(t1) # 800068ec <plic_complete>
    8000652c:	00006517          	auipc	a0,0x6
    80006530:	2e450513          	addi	a0,a0,740 # 8000c810 <tickslock>
    80006534:	00001097          	auipc	ra,0x1
    80006538:	498080e7          	jalr	1176(ra) # 800079cc <acquire>
    8000653c:	00005717          	auipc	a4,0x5
    80006540:	1e870713          	addi	a4,a4,488 # 8000b724 <ticks>
    80006544:	00072783          	lw	a5,0(a4)
    80006548:	00006517          	auipc	a0,0x6
    8000654c:	2c850513          	addi	a0,a0,712 # 8000c810 <tickslock>
    80006550:	0017879b          	addiw	a5,a5,1
    80006554:	00f72023          	sw	a5,0(a4)
    80006558:	00001097          	auipc	ra,0x1
    8000655c:	540080e7          	jalr	1344(ra) # 80007a98 <release>
    80006560:	f65ff06f          	j	800064c4 <kerneltrap+0x8c>
    80006564:	00001097          	auipc	ra,0x1
    80006568:	09c080e7          	jalr	156(ra) # 80007600 <uartintr>
    8000656c:	fa5ff06f          	j	80006510 <kerneltrap+0xd8>
    80006570:	00003517          	auipc	a0,0x3
    80006574:	34850513          	addi	a0,a0,840 # 800098b8 <_ZTV9Semaphore+0xd0>
    80006578:	00000097          	auipc	ra,0x0
    8000657c:	724080e7          	jalr	1828(ra) # 80006c9c <panic>

0000000080006580 <clockintr>:
    80006580:	fe010113          	addi	sp,sp,-32
    80006584:	00813823          	sd	s0,16(sp)
    80006588:	00913423          	sd	s1,8(sp)
    8000658c:	00113c23          	sd	ra,24(sp)
    80006590:	02010413          	addi	s0,sp,32
    80006594:	00006497          	auipc	s1,0x6
    80006598:	27c48493          	addi	s1,s1,636 # 8000c810 <tickslock>
    8000659c:	00048513          	mv	a0,s1
    800065a0:	00001097          	auipc	ra,0x1
    800065a4:	42c080e7          	jalr	1068(ra) # 800079cc <acquire>
    800065a8:	00005717          	auipc	a4,0x5
    800065ac:	17c70713          	addi	a4,a4,380 # 8000b724 <ticks>
    800065b0:	00072783          	lw	a5,0(a4)
    800065b4:	01013403          	ld	s0,16(sp)
    800065b8:	01813083          	ld	ra,24(sp)
    800065bc:	00048513          	mv	a0,s1
    800065c0:	0017879b          	addiw	a5,a5,1
    800065c4:	00813483          	ld	s1,8(sp)
    800065c8:	00f72023          	sw	a5,0(a4)
    800065cc:	02010113          	addi	sp,sp,32
    800065d0:	00001317          	auipc	t1,0x1
    800065d4:	4c830067          	jr	1224(t1) # 80007a98 <release>

00000000800065d8 <devintr>:
    800065d8:	142027f3          	csrr	a5,scause
    800065dc:	00000513          	li	a0,0
    800065e0:	0007c463          	bltz	a5,800065e8 <devintr+0x10>
    800065e4:	00008067          	ret
    800065e8:	fe010113          	addi	sp,sp,-32
    800065ec:	00813823          	sd	s0,16(sp)
    800065f0:	00113c23          	sd	ra,24(sp)
    800065f4:	00913423          	sd	s1,8(sp)
    800065f8:	02010413          	addi	s0,sp,32
    800065fc:	0ff7f713          	andi	a4,a5,255
    80006600:	00900693          	li	a3,9
    80006604:	04d70c63          	beq	a4,a3,8000665c <devintr+0x84>
    80006608:	fff00713          	li	a4,-1
    8000660c:	03f71713          	slli	a4,a4,0x3f
    80006610:	00170713          	addi	a4,a4,1
    80006614:	00e78c63          	beq	a5,a4,8000662c <devintr+0x54>
    80006618:	01813083          	ld	ra,24(sp)
    8000661c:	01013403          	ld	s0,16(sp)
    80006620:	00813483          	ld	s1,8(sp)
    80006624:	02010113          	addi	sp,sp,32
    80006628:	00008067          	ret
    8000662c:	00000097          	auipc	ra,0x0
    80006630:	c8c080e7          	jalr	-884(ra) # 800062b8 <cpuid>
    80006634:	06050663          	beqz	a0,800066a0 <devintr+0xc8>
    80006638:	144027f3          	csrr	a5,sip
    8000663c:	ffd7f793          	andi	a5,a5,-3
    80006640:	14479073          	csrw	sip,a5
    80006644:	01813083          	ld	ra,24(sp)
    80006648:	01013403          	ld	s0,16(sp)
    8000664c:	00813483          	ld	s1,8(sp)
    80006650:	00200513          	li	a0,2
    80006654:	02010113          	addi	sp,sp,32
    80006658:	00008067          	ret
    8000665c:	00000097          	auipc	ra,0x0
    80006660:	258080e7          	jalr	600(ra) # 800068b4 <plic_claim>
    80006664:	00a00793          	li	a5,10
    80006668:	00050493          	mv	s1,a0
    8000666c:	06f50663          	beq	a0,a5,800066d8 <devintr+0x100>
    80006670:	00100513          	li	a0,1
    80006674:	fa0482e3          	beqz	s1,80006618 <devintr+0x40>
    80006678:	00048593          	mv	a1,s1
    8000667c:	00003517          	auipc	a0,0x3
    80006680:	25c50513          	addi	a0,a0,604 # 800098d8 <_ZTV9Semaphore+0xf0>
    80006684:	00000097          	auipc	ra,0x0
    80006688:	674080e7          	jalr	1652(ra) # 80006cf8 <__printf>
    8000668c:	00048513          	mv	a0,s1
    80006690:	00000097          	auipc	ra,0x0
    80006694:	25c080e7          	jalr	604(ra) # 800068ec <plic_complete>
    80006698:	00100513          	li	a0,1
    8000669c:	f7dff06f          	j	80006618 <devintr+0x40>
    800066a0:	00006517          	auipc	a0,0x6
    800066a4:	17050513          	addi	a0,a0,368 # 8000c810 <tickslock>
    800066a8:	00001097          	auipc	ra,0x1
    800066ac:	324080e7          	jalr	804(ra) # 800079cc <acquire>
    800066b0:	00005717          	auipc	a4,0x5
    800066b4:	07470713          	addi	a4,a4,116 # 8000b724 <ticks>
    800066b8:	00072783          	lw	a5,0(a4)
    800066bc:	00006517          	auipc	a0,0x6
    800066c0:	15450513          	addi	a0,a0,340 # 8000c810 <tickslock>
    800066c4:	0017879b          	addiw	a5,a5,1
    800066c8:	00f72023          	sw	a5,0(a4)
    800066cc:	00001097          	auipc	ra,0x1
    800066d0:	3cc080e7          	jalr	972(ra) # 80007a98 <release>
    800066d4:	f65ff06f          	j	80006638 <devintr+0x60>
    800066d8:	00001097          	auipc	ra,0x1
    800066dc:	f28080e7          	jalr	-216(ra) # 80007600 <uartintr>
    800066e0:	fadff06f          	j	8000668c <devintr+0xb4>
	...

00000000800066f0 <kernelvec>:
    800066f0:	f0010113          	addi	sp,sp,-256
    800066f4:	00113023          	sd	ra,0(sp)
    800066f8:	00213423          	sd	sp,8(sp)
    800066fc:	00313823          	sd	gp,16(sp)
    80006700:	00413c23          	sd	tp,24(sp)
    80006704:	02513023          	sd	t0,32(sp)
    80006708:	02613423          	sd	t1,40(sp)
    8000670c:	02713823          	sd	t2,48(sp)
    80006710:	02813c23          	sd	s0,56(sp)
    80006714:	04913023          	sd	s1,64(sp)
    80006718:	04a13423          	sd	a0,72(sp)
    8000671c:	04b13823          	sd	a1,80(sp)
    80006720:	04c13c23          	sd	a2,88(sp)
    80006724:	06d13023          	sd	a3,96(sp)
    80006728:	06e13423          	sd	a4,104(sp)
    8000672c:	06f13823          	sd	a5,112(sp)
    80006730:	07013c23          	sd	a6,120(sp)
    80006734:	09113023          	sd	a7,128(sp)
    80006738:	09213423          	sd	s2,136(sp)
    8000673c:	09313823          	sd	s3,144(sp)
    80006740:	09413c23          	sd	s4,152(sp)
    80006744:	0b513023          	sd	s5,160(sp)
    80006748:	0b613423          	sd	s6,168(sp)
    8000674c:	0b713823          	sd	s7,176(sp)
    80006750:	0b813c23          	sd	s8,184(sp)
    80006754:	0d913023          	sd	s9,192(sp)
    80006758:	0da13423          	sd	s10,200(sp)
    8000675c:	0db13823          	sd	s11,208(sp)
    80006760:	0dc13c23          	sd	t3,216(sp)
    80006764:	0fd13023          	sd	t4,224(sp)
    80006768:	0fe13423          	sd	t5,232(sp)
    8000676c:	0ff13823          	sd	t6,240(sp)
    80006770:	cc9ff0ef          	jal	ra,80006438 <kerneltrap>
    80006774:	00013083          	ld	ra,0(sp)
    80006778:	00813103          	ld	sp,8(sp)
    8000677c:	01013183          	ld	gp,16(sp)
    80006780:	02013283          	ld	t0,32(sp)
    80006784:	02813303          	ld	t1,40(sp)
    80006788:	03013383          	ld	t2,48(sp)
    8000678c:	03813403          	ld	s0,56(sp)
    80006790:	04013483          	ld	s1,64(sp)
    80006794:	04813503          	ld	a0,72(sp)
    80006798:	05013583          	ld	a1,80(sp)
    8000679c:	05813603          	ld	a2,88(sp)
    800067a0:	06013683          	ld	a3,96(sp)
    800067a4:	06813703          	ld	a4,104(sp)
    800067a8:	07013783          	ld	a5,112(sp)
    800067ac:	07813803          	ld	a6,120(sp)
    800067b0:	08013883          	ld	a7,128(sp)
    800067b4:	08813903          	ld	s2,136(sp)
    800067b8:	09013983          	ld	s3,144(sp)
    800067bc:	09813a03          	ld	s4,152(sp)
    800067c0:	0a013a83          	ld	s5,160(sp)
    800067c4:	0a813b03          	ld	s6,168(sp)
    800067c8:	0b013b83          	ld	s7,176(sp)
    800067cc:	0b813c03          	ld	s8,184(sp)
    800067d0:	0c013c83          	ld	s9,192(sp)
    800067d4:	0c813d03          	ld	s10,200(sp)
    800067d8:	0d013d83          	ld	s11,208(sp)
    800067dc:	0d813e03          	ld	t3,216(sp)
    800067e0:	0e013e83          	ld	t4,224(sp)
    800067e4:	0e813f03          	ld	t5,232(sp)
    800067e8:	0f013f83          	ld	t6,240(sp)
    800067ec:	10010113          	addi	sp,sp,256
    800067f0:	10200073          	sret
    800067f4:	00000013          	nop
    800067f8:	00000013          	nop
    800067fc:	00000013          	nop

0000000080006800 <timervec>:
    80006800:	34051573          	csrrw	a0,mscratch,a0
    80006804:	00b53023          	sd	a1,0(a0)
    80006808:	00c53423          	sd	a2,8(a0)
    8000680c:	00d53823          	sd	a3,16(a0)
    80006810:	01853583          	ld	a1,24(a0)
    80006814:	02053603          	ld	a2,32(a0)
    80006818:	0005b683          	ld	a3,0(a1)
    8000681c:	00c686b3          	add	a3,a3,a2
    80006820:	00d5b023          	sd	a3,0(a1)
    80006824:	00200593          	li	a1,2
    80006828:	14459073          	csrw	sip,a1
    8000682c:	01053683          	ld	a3,16(a0)
    80006830:	00853603          	ld	a2,8(a0)
    80006834:	00053583          	ld	a1,0(a0)
    80006838:	34051573          	csrrw	a0,mscratch,a0
    8000683c:	30200073          	mret

0000000080006840 <plicinit>:
    80006840:	ff010113          	addi	sp,sp,-16
    80006844:	00813423          	sd	s0,8(sp)
    80006848:	01010413          	addi	s0,sp,16
    8000684c:	00813403          	ld	s0,8(sp)
    80006850:	0c0007b7          	lui	a5,0xc000
    80006854:	00100713          	li	a4,1
    80006858:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    8000685c:	00e7a223          	sw	a4,4(a5)
    80006860:	01010113          	addi	sp,sp,16
    80006864:	00008067          	ret

0000000080006868 <plicinithart>:
    80006868:	ff010113          	addi	sp,sp,-16
    8000686c:	00813023          	sd	s0,0(sp)
    80006870:	00113423          	sd	ra,8(sp)
    80006874:	01010413          	addi	s0,sp,16
    80006878:	00000097          	auipc	ra,0x0
    8000687c:	a40080e7          	jalr	-1472(ra) # 800062b8 <cpuid>
    80006880:	0085171b          	slliw	a4,a0,0x8
    80006884:	0c0027b7          	lui	a5,0xc002
    80006888:	00e787b3          	add	a5,a5,a4
    8000688c:	40200713          	li	a4,1026
    80006890:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80006894:	00813083          	ld	ra,8(sp)
    80006898:	00013403          	ld	s0,0(sp)
    8000689c:	00d5151b          	slliw	a0,a0,0xd
    800068a0:	0c2017b7          	lui	a5,0xc201
    800068a4:	00a78533          	add	a0,a5,a0
    800068a8:	00052023          	sw	zero,0(a0)
    800068ac:	01010113          	addi	sp,sp,16
    800068b0:	00008067          	ret

00000000800068b4 <plic_claim>:
    800068b4:	ff010113          	addi	sp,sp,-16
    800068b8:	00813023          	sd	s0,0(sp)
    800068bc:	00113423          	sd	ra,8(sp)
    800068c0:	01010413          	addi	s0,sp,16
    800068c4:	00000097          	auipc	ra,0x0
    800068c8:	9f4080e7          	jalr	-1548(ra) # 800062b8 <cpuid>
    800068cc:	00813083          	ld	ra,8(sp)
    800068d0:	00013403          	ld	s0,0(sp)
    800068d4:	00d5151b          	slliw	a0,a0,0xd
    800068d8:	0c2017b7          	lui	a5,0xc201
    800068dc:	00a78533          	add	a0,a5,a0
    800068e0:	00452503          	lw	a0,4(a0)
    800068e4:	01010113          	addi	sp,sp,16
    800068e8:	00008067          	ret

00000000800068ec <plic_complete>:
    800068ec:	fe010113          	addi	sp,sp,-32
    800068f0:	00813823          	sd	s0,16(sp)
    800068f4:	00913423          	sd	s1,8(sp)
    800068f8:	00113c23          	sd	ra,24(sp)
    800068fc:	02010413          	addi	s0,sp,32
    80006900:	00050493          	mv	s1,a0
    80006904:	00000097          	auipc	ra,0x0
    80006908:	9b4080e7          	jalr	-1612(ra) # 800062b8 <cpuid>
    8000690c:	01813083          	ld	ra,24(sp)
    80006910:	01013403          	ld	s0,16(sp)
    80006914:	00d5179b          	slliw	a5,a0,0xd
    80006918:	0c201737          	lui	a4,0xc201
    8000691c:	00f707b3          	add	a5,a4,a5
    80006920:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80006924:	00813483          	ld	s1,8(sp)
    80006928:	02010113          	addi	sp,sp,32
    8000692c:	00008067          	ret

0000000080006930 <consolewrite>:
    80006930:	fb010113          	addi	sp,sp,-80
    80006934:	04813023          	sd	s0,64(sp)
    80006938:	04113423          	sd	ra,72(sp)
    8000693c:	02913c23          	sd	s1,56(sp)
    80006940:	03213823          	sd	s2,48(sp)
    80006944:	03313423          	sd	s3,40(sp)
    80006948:	03413023          	sd	s4,32(sp)
    8000694c:	01513c23          	sd	s5,24(sp)
    80006950:	05010413          	addi	s0,sp,80
    80006954:	06c05c63          	blez	a2,800069cc <consolewrite+0x9c>
    80006958:	00060993          	mv	s3,a2
    8000695c:	00050a13          	mv	s4,a0
    80006960:	00058493          	mv	s1,a1
    80006964:	00000913          	li	s2,0
    80006968:	fff00a93          	li	s5,-1
    8000696c:	01c0006f          	j	80006988 <consolewrite+0x58>
    80006970:	fbf44503          	lbu	a0,-65(s0)
    80006974:	0019091b          	addiw	s2,s2,1
    80006978:	00148493          	addi	s1,s1,1
    8000697c:	00001097          	auipc	ra,0x1
    80006980:	a9c080e7          	jalr	-1380(ra) # 80007418 <uartputc>
    80006984:	03298063          	beq	s3,s2,800069a4 <consolewrite+0x74>
    80006988:	00048613          	mv	a2,s1
    8000698c:	00100693          	li	a3,1
    80006990:	000a0593          	mv	a1,s4
    80006994:	fbf40513          	addi	a0,s0,-65
    80006998:	00000097          	auipc	ra,0x0
    8000699c:	9d8080e7          	jalr	-1576(ra) # 80006370 <either_copyin>
    800069a0:	fd5518e3          	bne	a0,s5,80006970 <consolewrite+0x40>
    800069a4:	04813083          	ld	ra,72(sp)
    800069a8:	04013403          	ld	s0,64(sp)
    800069ac:	03813483          	ld	s1,56(sp)
    800069b0:	02813983          	ld	s3,40(sp)
    800069b4:	02013a03          	ld	s4,32(sp)
    800069b8:	01813a83          	ld	s5,24(sp)
    800069bc:	00090513          	mv	a0,s2
    800069c0:	03013903          	ld	s2,48(sp)
    800069c4:	05010113          	addi	sp,sp,80
    800069c8:	00008067          	ret
    800069cc:	00000913          	li	s2,0
    800069d0:	fd5ff06f          	j	800069a4 <consolewrite+0x74>

00000000800069d4 <consoleread>:
    800069d4:	f9010113          	addi	sp,sp,-112
    800069d8:	06813023          	sd	s0,96(sp)
    800069dc:	04913c23          	sd	s1,88(sp)
    800069e0:	05213823          	sd	s2,80(sp)
    800069e4:	05313423          	sd	s3,72(sp)
    800069e8:	05413023          	sd	s4,64(sp)
    800069ec:	03513c23          	sd	s5,56(sp)
    800069f0:	03613823          	sd	s6,48(sp)
    800069f4:	03713423          	sd	s7,40(sp)
    800069f8:	03813023          	sd	s8,32(sp)
    800069fc:	06113423          	sd	ra,104(sp)
    80006a00:	01913c23          	sd	s9,24(sp)
    80006a04:	07010413          	addi	s0,sp,112
    80006a08:	00060b93          	mv	s7,a2
    80006a0c:	00050913          	mv	s2,a0
    80006a10:	00058c13          	mv	s8,a1
    80006a14:	00060b1b          	sext.w	s6,a2
    80006a18:	00006497          	auipc	s1,0x6
    80006a1c:	e2048493          	addi	s1,s1,-480 # 8000c838 <cons>
    80006a20:	00400993          	li	s3,4
    80006a24:	fff00a13          	li	s4,-1
    80006a28:	00a00a93          	li	s5,10
    80006a2c:	05705e63          	blez	s7,80006a88 <consoleread+0xb4>
    80006a30:	09c4a703          	lw	a4,156(s1)
    80006a34:	0984a783          	lw	a5,152(s1)
    80006a38:	0007071b          	sext.w	a4,a4
    80006a3c:	08e78463          	beq	a5,a4,80006ac4 <consoleread+0xf0>
    80006a40:	07f7f713          	andi	a4,a5,127
    80006a44:	00e48733          	add	a4,s1,a4
    80006a48:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    80006a4c:	0017869b          	addiw	a3,a5,1
    80006a50:	08d4ac23          	sw	a3,152(s1)
    80006a54:	00070c9b          	sext.w	s9,a4
    80006a58:	0b370663          	beq	a4,s3,80006b04 <consoleread+0x130>
    80006a5c:	00100693          	li	a3,1
    80006a60:	f9f40613          	addi	a2,s0,-97
    80006a64:	000c0593          	mv	a1,s8
    80006a68:	00090513          	mv	a0,s2
    80006a6c:	f8e40fa3          	sb	a4,-97(s0)
    80006a70:	00000097          	auipc	ra,0x0
    80006a74:	8b4080e7          	jalr	-1868(ra) # 80006324 <either_copyout>
    80006a78:	01450863          	beq	a0,s4,80006a88 <consoleread+0xb4>
    80006a7c:	001c0c13          	addi	s8,s8,1
    80006a80:	fffb8b9b          	addiw	s7,s7,-1
    80006a84:	fb5c94e3          	bne	s9,s5,80006a2c <consoleread+0x58>
    80006a88:	000b851b          	sext.w	a0,s7
    80006a8c:	06813083          	ld	ra,104(sp)
    80006a90:	06013403          	ld	s0,96(sp)
    80006a94:	05813483          	ld	s1,88(sp)
    80006a98:	05013903          	ld	s2,80(sp)
    80006a9c:	04813983          	ld	s3,72(sp)
    80006aa0:	04013a03          	ld	s4,64(sp)
    80006aa4:	03813a83          	ld	s5,56(sp)
    80006aa8:	02813b83          	ld	s7,40(sp)
    80006aac:	02013c03          	ld	s8,32(sp)
    80006ab0:	01813c83          	ld	s9,24(sp)
    80006ab4:	40ab053b          	subw	a0,s6,a0
    80006ab8:	03013b03          	ld	s6,48(sp)
    80006abc:	07010113          	addi	sp,sp,112
    80006ac0:	00008067          	ret
    80006ac4:	00001097          	auipc	ra,0x1
    80006ac8:	1d8080e7          	jalr	472(ra) # 80007c9c <push_on>
    80006acc:	0984a703          	lw	a4,152(s1)
    80006ad0:	09c4a783          	lw	a5,156(s1)
    80006ad4:	0007879b          	sext.w	a5,a5
    80006ad8:	fef70ce3          	beq	a4,a5,80006ad0 <consoleread+0xfc>
    80006adc:	00001097          	auipc	ra,0x1
    80006ae0:	234080e7          	jalr	564(ra) # 80007d10 <pop_on>
    80006ae4:	0984a783          	lw	a5,152(s1)
    80006ae8:	07f7f713          	andi	a4,a5,127
    80006aec:	00e48733          	add	a4,s1,a4
    80006af0:	01874703          	lbu	a4,24(a4)
    80006af4:	0017869b          	addiw	a3,a5,1
    80006af8:	08d4ac23          	sw	a3,152(s1)
    80006afc:	00070c9b          	sext.w	s9,a4
    80006b00:	f5371ee3          	bne	a4,s3,80006a5c <consoleread+0x88>
    80006b04:	000b851b          	sext.w	a0,s7
    80006b08:	f96bf2e3          	bgeu	s7,s6,80006a8c <consoleread+0xb8>
    80006b0c:	08f4ac23          	sw	a5,152(s1)
    80006b10:	f7dff06f          	j	80006a8c <consoleread+0xb8>

0000000080006b14 <consputc>:
    80006b14:	10000793          	li	a5,256
    80006b18:	00f50663          	beq	a0,a5,80006b24 <consputc+0x10>
    80006b1c:	00001317          	auipc	t1,0x1
    80006b20:	9f430067          	jr	-1548(t1) # 80007510 <uartputc_sync>
    80006b24:	ff010113          	addi	sp,sp,-16
    80006b28:	00113423          	sd	ra,8(sp)
    80006b2c:	00813023          	sd	s0,0(sp)
    80006b30:	01010413          	addi	s0,sp,16
    80006b34:	00800513          	li	a0,8
    80006b38:	00001097          	auipc	ra,0x1
    80006b3c:	9d8080e7          	jalr	-1576(ra) # 80007510 <uartputc_sync>
    80006b40:	02000513          	li	a0,32
    80006b44:	00001097          	auipc	ra,0x1
    80006b48:	9cc080e7          	jalr	-1588(ra) # 80007510 <uartputc_sync>
    80006b4c:	00013403          	ld	s0,0(sp)
    80006b50:	00813083          	ld	ra,8(sp)
    80006b54:	00800513          	li	a0,8
    80006b58:	01010113          	addi	sp,sp,16
    80006b5c:	00001317          	auipc	t1,0x1
    80006b60:	9b430067          	jr	-1612(t1) # 80007510 <uartputc_sync>

0000000080006b64 <consoleintr>:
    80006b64:	fe010113          	addi	sp,sp,-32
    80006b68:	00813823          	sd	s0,16(sp)
    80006b6c:	00913423          	sd	s1,8(sp)
    80006b70:	01213023          	sd	s2,0(sp)
    80006b74:	00113c23          	sd	ra,24(sp)
    80006b78:	02010413          	addi	s0,sp,32
    80006b7c:	00006917          	auipc	s2,0x6
    80006b80:	cbc90913          	addi	s2,s2,-836 # 8000c838 <cons>
    80006b84:	00050493          	mv	s1,a0
    80006b88:	00090513          	mv	a0,s2
    80006b8c:	00001097          	auipc	ra,0x1
    80006b90:	e40080e7          	jalr	-448(ra) # 800079cc <acquire>
    80006b94:	02048c63          	beqz	s1,80006bcc <consoleintr+0x68>
    80006b98:	0a092783          	lw	a5,160(s2)
    80006b9c:	09892703          	lw	a4,152(s2)
    80006ba0:	07f00693          	li	a3,127
    80006ba4:	40e7873b          	subw	a4,a5,a4
    80006ba8:	02e6e263          	bltu	a3,a4,80006bcc <consoleintr+0x68>
    80006bac:	00d00713          	li	a4,13
    80006bb0:	04e48063          	beq	s1,a4,80006bf0 <consoleintr+0x8c>
    80006bb4:	07f7f713          	andi	a4,a5,127
    80006bb8:	00e90733          	add	a4,s2,a4
    80006bbc:	0017879b          	addiw	a5,a5,1
    80006bc0:	0af92023          	sw	a5,160(s2)
    80006bc4:	00970c23          	sb	s1,24(a4)
    80006bc8:	08f92e23          	sw	a5,156(s2)
    80006bcc:	01013403          	ld	s0,16(sp)
    80006bd0:	01813083          	ld	ra,24(sp)
    80006bd4:	00813483          	ld	s1,8(sp)
    80006bd8:	00013903          	ld	s2,0(sp)
    80006bdc:	00006517          	auipc	a0,0x6
    80006be0:	c5c50513          	addi	a0,a0,-932 # 8000c838 <cons>
    80006be4:	02010113          	addi	sp,sp,32
    80006be8:	00001317          	auipc	t1,0x1
    80006bec:	eb030067          	jr	-336(t1) # 80007a98 <release>
    80006bf0:	00a00493          	li	s1,10
    80006bf4:	fc1ff06f          	j	80006bb4 <consoleintr+0x50>

0000000080006bf8 <consoleinit>:
    80006bf8:	fe010113          	addi	sp,sp,-32
    80006bfc:	00113c23          	sd	ra,24(sp)
    80006c00:	00813823          	sd	s0,16(sp)
    80006c04:	00913423          	sd	s1,8(sp)
    80006c08:	02010413          	addi	s0,sp,32
    80006c0c:	00006497          	auipc	s1,0x6
    80006c10:	c2c48493          	addi	s1,s1,-980 # 8000c838 <cons>
    80006c14:	00048513          	mv	a0,s1
    80006c18:	00003597          	auipc	a1,0x3
    80006c1c:	d1858593          	addi	a1,a1,-744 # 80009930 <_ZTV9Semaphore+0x148>
    80006c20:	00001097          	auipc	ra,0x1
    80006c24:	d88080e7          	jalr	-632(ra) # 800079a8 <initlock>
    80006c28:	00000097          	auipc	ra,0x0
    80006c2c:	7ac080e7          	jalr	1964(ra) # 800073d4 <uartinit>
    80006c30:	01813083          	ld	ra,24(sp)
    80006c34:	01013403          	ld	s0,16(sp)
    80006c38:	00000797          	auipc	a5,0x0
    80006c3c:	d9c78793          	addi	a5,a5,-612 # 800069d4 <consoleread>
    80006c40:	0af4bc23          	sd	a5,184(s1)
    80006c44:	00000797          	auipc	a5,0x0
    80006c48:	cec78793          	addi	a5,a5,-788 # 80006930 <consolewrite>
    80006c4c:	0cf4b023          	sd	a5,192(s1)
    80006c50:	00813483          	ld	s1,8(sp)
    80006c54:	02010113          	addi	sp,sp,32
    80006c58:	00008067          	ret

0000000080006c5c <console_read>:
    80006c5c:	ff010113          	addi	sp,sp,-16
    80006c60:	00813423          	sd	s0,8(sp)
    80006c64:	01010413          	addi	s0,sp,16
    80006c68:	00813403          	ld	s0,8(sp)
    80006c6c:	00006317          	auipc	t1,0x6
    80006c70:	c8433303          	ld	t1,-892(t1) # 8000c8f0 <devsw+0x10>
    80006c74:	01010113          	addi	sp,sp,16
    80006c78:	00030067          	jr	t1

0000000080006c7c <console_write>:
    80006c7c:	ff010113          	addi	sp,sp,-16
    80006c80:	00813423          	sd	s0,8(sp)
    80006c84:	01010413          	addi	s0,sp,16
    80006c88:	00813403          	ld	s0,8(sp)
    80006c8c:	00006317          	auipc	t1,0x6
    80006c90:	c6c33303          	ld	t1,-916(t1) # 8000c8f8 <devsw+0x18>
    80006c94:	01010113          	addi	sp,sp,16
    80006c98:	00030067          	jr	t1

0000000080006c9c <panic>:
    80006c9c:	fe010113          	addi	sp,sp,-32
    80006ca0:	00113c23          	sd	ra,24(sp)
    80006ca4:	00813823          	sd	s0,16(sp)
    80006ca8:	00913423          	sd	s1,8(sp)
    80006cac:	02010413          	addi	s0,sp,32
    80006cb0:	00050493          	mv	s1,a0
    80006cb4:	00003517          	auipc	a0,0x3
    80006cb8:	c8450513          	addi	a0,a0,-892 # 80009938 <_ZTV9Semaphore+0x150>
    80006cbc:	00006797          	auipc	a5,0x6
    80006cc0:	cc07ae23          	sw	zero,-804(a5) # 8000c998 <pr+0x18>
    80006cc4:	00000097          	auipc	ra,0x0
    80006cc8:	034080e7          	jalr	52(ra) # 80006cf8 <__printf>
    80006ccc:	00048513          	mv	a0,s1
    80006cd0:	00000097          	auipc	ra,0x0
    80006cd4:	028080e7          	jalr	40(ra) # 80006cf8 <__printf>
    80006cd8:	00003517          	auipc	a0,0x3
    80006cdc:	83850513          	addi	a0,a0,-1992 # 80009510 <_ZTV7WorkerD+0x168>
    80006ce0:	00000097          	auipc	ra,0x0
    80006ce4:	018080e7          	jalr	24(ra) # 80006cf8 <__printf>
    80006ce8:	00100793          	li	a5,1
    80006cec:	00005717          	auipc	a4,0x5
    80006cf0:	a2f72e23          	sw	a5,-1476(a4) # 8000b728 <panicked>
    80006cf4:	0000006f          	j	80006cf4 <panic+0x58>

0000000080006cf8 <__printf>:
    80006cf8:	f3010113          	addi	sp,sp,-208
    80006cfc:	08813023          	sd	s0,128(sp)
    80006d00:	07313423          	sd	s3,104(sp)
    80006d04:	09010413          	addi	s0,sp,144
    80006d08:	05813023          	sd	s8,64(sp)
    80006d0c:	08113423          	sd	ra,136(sp)
    80006d10:	06913c23          	sd	s1,120(sp)
    80006d14:	07213823          	sd	s2,112(sp)
    80006d18:	07413023          	sd	s4,96(sp)
    80006d1c:	05513c23          	sd	s5,88(sp)
    80006d20:	05613823          	sd	s6,80(sp)
    80006d24:	05713423          	sd	s7,72(sp)
    80006d28:	03913c23          	sd	s9,56(sp)
    80006d2c:	03a13823          	sd	s10,48(sp)
    80006d30:	03b13423          	sd	s11,40(sp)
    80006d34:	00006317          	auipc	t1,0x6
    80006d38:	c4c30313          	addi	t1,t1,-948 # 8000c980 <pr>
    80006d3c:	01832c03          	lw	s8,24(t1)
    80006d40:	00b43423          	sd	a1,8(s0)
    80006d44:	00c43823          	sd	a2,16(s0)
    80006d48:	00d43c23          	sd	a3,24(s0)
    80006d4c:	02e43023          	sd	a4,32(s0)
    80006d50:	02f43423          	sd	a5,40(s0)
    80006d54:	03043823          	sd	a6,48(s0)
    80006d58:	03143c23          	sd	a7,56(s0)
    80006d5c:	00050993          	mv	s3,a0
    80006d60:	4a0c1663          	bnez	s8,8000720c <__printf+0x514>
    80006d64:	60098c63          	beqz	s3,8000737c <__printf+0x684>
    80006d68:	0009c503          	lbu	a0,0(s3)
    80006d6c:	00840793          	addi	a5,s0,8
    80006d70:	f6f43c23          	sd	a5,-136(s0)
    80006d74:	00000493          	li	s1,0
    80006d78:	22050063          	beqz	a0,80006f98 <__printf+0x2a0>
    80006d7c:	00002a37          	lui	s4,0x2
    80006d80:	00018ab7          	lui	s5,0x18
    80006d84:	000f4b37          	lui	s6,0xf4
    80006d88:	00989bb7          	lui	s7,0x989
    80006d8c:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80006d90:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80006d94:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80006d98:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    80006d9c:	00148c9b          	addiw	s9,s1,1
    80006da0:	02500793          	li	a5,37
    80006da4:	01998933          	add	s2,s3,s9
    80006da8:	38f51263          	bne	a0,a5,8000712c <__printf+0x434>
    80006dac:	00094783          	lbu	a5,0(s2)
    80006db0:	00078c9b          	sext.w	s9,a5
    80006db4:	1e078263          	beqz	a5,80006f98 <__printf+0x2a0>
    80006db8:	0024849b          	addiw	s1,s1,2
    80006dbc:	07000713          	li	a4,112
    80006dc0:	00998933          	add	s2,s3,s1
    80006dc4:	38e78a63          	beq	a5,a4,80007158 <__printf+0x460>
    80006dc8:	20f76863          	bltu	a4,a5,80006fd8 <__printf+0x2e0>
    80006dcc:	42a78863          	beq	a5,a0,800071fc <__printf+0x504>
    80006dd0:	06400713          	li	a4,100
    80006dd4:	40e79663          	bne	a5,a4,800071e0 <__printf+0x4e8>
    80006dd8:	f7843783          	ld	a5,-136(s0)
    80006ddc:	0007a603          	lw	a2,0(a5)
    80006de0:	00878793          	addi	a5,a5,8
    80006de4:	f6f43c23          	sd	a5,-136(s0)
    80006de8:	42064a63          	bltz	a2,8000721c <__printf+0x524>
    80006dec:	00a00713          	li	a4,10
    80006df0:	02e677bb          	remuw	a5,a2,a4
    80006df4:	00003d97          	auipc	s11,0x3
    80006df8:	b6cd8d93          	addi	s11,s11,-1172 # 80009960 <digits>
    80006dfc:	00900593          	li	a1,9
    80006e00:	0006051b          	sext.w	a0,a2
    80006e04:	00000c93          	li	s9,0
    80006e08:	02079793          	slli	a5,a5,0x20
    80006e0c:	0207d793          	srli	a5,a5,0x20
    80006e10:	00fd87b3          	add	a5,s11,a5
    80006e14:	0007c783          	lbu	a5,0(a5)
    80006e18:	02e656bb          	divuw	a3,a2,a4
    80006e1c:	f8f40023          	sb	a5,-128(s0)
    80006e20:	14c5d863          	bge	a1,a2,80006f70 <__printf+0x278>
    80006e24:	06300593          	li	a1,99
    80006e28:	00100c93          	li	s9,1
    80006e2c:	02e6f7bb          	remuw	a5,a3,a4
    80006e30:	02079793          	slli	a5,a5,0x20
    80006e34:	0207d793          	srli	a5,a5,0x20
    80006e38:	00fd87b3          	add	a5,s11,a5
    80006e3c:	0007c783          	lbu	a5,0(a5)
    80006e40:	02e6d73b          	divuw	a4,a3,a4
    80006e44:	f8f400a3          	sb	a5,-127(s0)
    80006e48:	12a5f463          	bgeu	a1,a0,80006f70 <__printf+0x278>
    80006e4c:	00a00693          	li	a3,10
    80006e50:	00900593          	li	a1,9
    80006e54:	02d777bb          	remuw	a5,a4,a3
    80006e58:	02079793          	slli	a5,a5,0x20
    80006e5c:	0207d793          	srli	a5,a5,0x20
    80006e60:	00fd87b3          	add	a5,s11,a5
    80006e64:	0007c503          	lbu	a0,0(a5)
    80006e68:	02d757bb          	divuw	a5,a4,a3
    80006e6c:	f8a40123          	sb	a0,-126(s0)
    80006e70:	48e5f263          	bgeu	a1,a4,800072f4 <__printf+0x5fc>
    80006e74:	06300513          	li	a0,99
    80006e78:	02d7f5bb          	remuw	a1,a5,a3
    80006e7c:	02059593          	slli	a1,a1,0x20
    80006e80:	0205d593          	srli	a1,a1,0x20
    80006e84:	00bd85b3          	add	a1,s11,a1
    80006e88:	0005c583          	lbu	a1,0(a1)
    80006e8c:	02d7d7bb          	divuw	a5,a5,a3
    80006e90:	f8b401a3          	sb	a1,-125(s0)
    80006e94:	48e57263          	bgeu	a0,a4,80007318 <__printf+0x620>
    80006e98:	3e700513          	li	a0,999
    80006e9c:	02d7f5bb          	remuw	a1,a5,a3
    80006ea0:	02059593          	slli	a1,a1,0x20
    80006ea4:	0205d593          	srli	a1,a1,0x20
    80006ea8:	00bd85b3          	add	a1,s11,a1
    80006eac:	0005c583          	lbu	a1,0(a1)
    80006eb0:	02d7d7bb          	divuw	a5,a5,a3
    80006eb4:	f8b40223          	sb	a1,-124(s0)
    80006eb8:	46e57663          	bgeu	a0,a4,80007324 <__printf+0x62c>
    80006ebc:	02d7f5bb          	remuw	a1,a5,a3
    80006ec0:	02059593          	slli	a1,a1,0x20
    80006ec4:	0205d593          	srli	a1,a1,0x20
    80006ec8:	00bd85b3          	add	a1,s11,a1
    80006ecc:	0005c583          	lbu	a1,0(a1)
    80006ed0:	02d7d7bb          	divuw	a5,a5,a3
    80006ed4:	f8b402a3          	sb	a1,-123(s0)
    80006ed8:	46ea7863          	bgeu	s4,a4,80007348 <__printf+0x650>
    80006edc:	02d7f5bb          	remuw	a1,a5,a3
    80006ee0:	02059593          	slli	a1,a1,0x20
    80006ee4:	0205d593          	srli	a1,a1,0x20
    80006ee8:	00bd85b3          	add	a1,s11,a1
    80006eec:	0005c583          	lbu	a1,0(a1)
    80006ef0:	02d7d7bb          	divuw	a5,a5,a3
    80006ef4:	f8b40323          	sb	a1,-122(s0)
    80006ef8:	3eeaf863          	bgeu	s5,a4,800072e8 <__printf+0x5f0>
    80006efc:	02d7f5bb          	remuw	a1,a5,a3
    80006f00:	02059593          	slli	a1,a1,0x20
    80006f04:	0205d593          	srli	a1,a1,0x20
    80006f08:	00bd85b3          	add	a1,s11,a1
    80006f0c:	0005c583          	lbu	a1,0(a1)
    80006f10:	02d7d7bb          	divuw	a5,a5,a3
    80006f14:	f8b403a3          	sb	a1,-121(s0)
    80006f18:	42eb7e63          	bgeu	s6,a4,80007354 <__printf+0x65c>
    80006f1c:	02d7f5bb          	remuw	a1,a5,a3
    80006f20:	02059593          	slli	a1,a1,0x20
    80006f24:	0205d593          	srli	a1,a1,0x20
    80006f28:	00bd85b3          	add	a1,s11,a1
    80006f2c:	0005c583          	lbu	a1,0(a1)
    80006f30:	02d7d7bb          	divuw	a5,a5,a3
    80006f34:	f8b40423          	sb	a1,-120(s0)
    80006f38:	42ebfc63          	bgeu	s7,a4,80007370 <__printf+0x678>
    80006f3c:	02079793          	slli	a5,a5,0x20
    80006f40:	0207d793          	srli	a5,a5,0x20
    80006f44:	00fd8db3          	add	s11,s11,a5
    80006f48:	000dc703          	lbu	a4,0(s11)
    80006f4c:	00a00793          	li	a5,10
    80006f50:	00900c93          	li	s9,9
    80006f54:	f8e404a3          	sb	a4,-119(s0)
    80006f58:	00065c63          	bgez	a2,80006f70 <__printf+0x278>
    80006f5c:	f9040713          	addi	a4,s0,-112
    80006f60:	00f70733          	add	a4,a4,a5
    80006f64:	02d00693          	li	a3,45
    80006f68:	fed70823          	sb	a3,-16(a4)
    80006f6c:	00078c93          	mv	s9,a5
    80006f70:	f8040793          	addi	a5,s0,-128
    80006f74:	01978cb3          	add	s9,a5,s9
    80006f78:	f7f40d13          	addi	s10,s0,-129
    80006f7c:	000cc503          	lbu	a0,0(s9)
    80006f80:	fffc8c93          	addi	s9,s9,-1
    80006f84:	00000097          	auipc	ra,0x0
    80006f88:	b90080e7          	jalr	-1136(ra) # 80006b14 <consputc>
    80006f8c:	ffac98e3          	bne	s9,s10,80006f7c <__printf+0x284>
    80006f90:	00094503          	lbu	a0,0(s2)
    80006f94:	e00514e3          	bnez	a0,80006d9c <__printf+0xa4>
    80006f98:	1a0c1663          	bnez	s8,80007144 <__printf+0x44c>
    80006f9c:	08813083          	ld	ra,136(sp)
    80006fa0:	08013403          	ld	s0,128(sp)
    80006fa4:	07813483          	ld	s1,120(sp)
    80006fa8:	07013903          	ld	s2,112(sp)
    80006fac:	06813983          	ld	s3,104(sp)
    80006fb0:	06013a03          	ld	s4,96(sp)
    80006fb4:	05813a83          	ld	s5,88(sp)
    80006fb8:	05013b03          	ld	s6,80(sp)
    80006fbc:	04813b83          	ld	s7,72(sp)
    80006fc0:	04013c03          	ld	s8,64(sp)
    80006fc4:	03813c83          	ld	s9,56(sp)
    80006fc8:	03013d03          	ld	s10,48(sp)
    80006fcc:	02813d83          	ld	s11,40(sp)
    80006fd0:	0d010113          	addi	sp,sp,208
    80006fd4:	00008067          	ret
    80006fd8:	07300713          	li	a4,115
    80006fdc:	1ce78a63          	beq	a5,a4,800071b0 <__printf+0x4b8>
    80006fe0:	07800713          	li	a4,120
    80006fe4:	1ee79e63          	bne	a5,a4,800071e0 <__printf+0x4e8>
    80006fe8:	f7843783          	ld	a5,-136(s0)
    80006fec:	0007a703          	lw	a4,0(a5)
    80006ff0:	00878793          	addi	a5,a5,8
    80006ff4:	f6f43c23          	sd	a5,-136(s0)
    80006ff8:	28074263          	bltz	a4,8000727c <__printf+0x584>
    80006ffc:	00003d97          	auipc	s11,0x3
    80007000:	964d8d93          	addi	s11,s11,-1692 # 80009960 <digits>
    80007004:	00f77793          	andi	a5,a4,15
    80007008:	00fd87b3          	add	a5,s11,a5
    8000700c:	0007c683          	lbu	a3,0(a5)
    80007010:	00f00613          	li	a2,15
    80007014:	0007079b          	sext.w	a5,a4
    80007018:	f8d40023          	sb	a3,-128(s0)
    8000701c:	0047559b          	srliw	a1,a4,0x4
    80007020:	0047569b          	srliw	a3,a4,0x4
    80007024:	00000c93          	li	s9,0
    80007028:	0ee65063          	bge	a2,a4,80007108 <__printf+0x410>
    8000702c:	00f6f693          	andi	a3,a3,15
    80007030:	00dd86b3          	add	a3,s11,a3
    80007034:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    80007038:	0087d79b          	srliw	a5,a5,0x8
    8000703c:	00100c93          	li	s9,1
    80007040:	f8d400a3          	sb	a3,-127(s0)
    80007044:	0cb67263          	bgeu	a2,a1,80007108 <__printf+0x410>
    80007048:	00f7f693          	andi	a3,a5,15
    8000704c:	00dd86b3          	add	a3,s11,a3
    80007050:	0006c583          	lbu	a1,0(a3)
    80007054:	00f00613          	li	a2,15
    80007058:	0047d69b          	srliw	a3,a5,0x4
    8000705c:	f8b40123          	sb	a1,-126(s0)
    80007060:	0047d593          	srli	a1,a5,0x4
    80007064:	28f67e63          	bgeu	a2,a5,80007300 <__printf+0x608>
    80007068:	00f6f693          	andi	a3,a3,15
    8000706c:	00dd86b3          	add	a3,s11,a3
    80007070:	0006c503          	lbu	a0,0(a3)
    80007074:	0087d813          	srli	a6,a5,0x8
    80007078:	0087d69b          	srliw	a3,a5,0x8
    8000707c:	f8a401a3          	sb	a0,-125(s0)
    80007080:	28b67663          	bgeu	a2,a1,8000730c <__printf+0x614>
    80007084:	00f6f693          	andi	a3,a3,15
    80007088:	00dd86b3          	add	a3,s11,a3
    8000708c:	0006c583          	lbu	a1,0(a3)
    80007090:	00c7d513          	srli	a0,a5,0xc
    80007094:	00c7d69b          	srliw	a3,a5,0xc
    80007098:	f8b40223          	sb	a1,-124(s0)
    8000709c:	29067a63          	bgeu	a2,a6,80007330 <__printf+0x638>
    800070a0:	00f6f693          	andi	a3,a3,15
    800070a4:	00dd86b3          	add	a3,s11,a3
    800070a8:	0006c583          	lbu	a1,0(a3)
    800070ac:	0107d813          	srli	a6,a5,0x10
    800070b0:	0107d69b          	srliw	a3,a5,0x10
    800070b4:	f8b402a3          	sb	a1,-123(s0)
    800070b8:	28a67263          	bgeu	a2,a0,8000733c <__printf+0x644>
    800070bc:	00f6f693          	andi	a3,a3,15
    800070c0:	00dd86b3          	add	a3,s11,a3
    800070c4:	0006c683          	lbu	a3,0(a3)
    800070c8:	0147d79b          	srliw	a5,a5,0x14
    800070cc:	f8d40323          	sb	a3,-122(s0)
    800070d0:	21067663          	bgeu	a2,a6,800072dc <__printf+0x5e4>
    800070d4:	02079793          	slli	a5,a5,0x20
    800070d8:	0207d793          	srli	a5,a5,0x20
    800070dc:	00fd8db3          	add	s11,s11,a5
    800070e0:	000dc683          	lbu	a3,0(s11)
    800070e4:	00800793          	li	a5,8
    800070e8:	00700c93          	li	s9,7
    800070ec:	f8d403a3          	sb	a3,-121(s0)
    800070f0:	00075c63          	bgez	a4,80007108 <__printf+0x410>
    800070f4:	f9040713          	addi	a4,s0,-112
    800070f8:	00f70733          	add	a4,a4,a5
    800070fc:	02d00693          	li	a3,45
    80007100:	fed70823          	sb	a3,-16(a4)
    80007104:	00078c93          	mv	s9,a5
    80007108:	f8040793          	addi	a5,s0,-128
    8000710c:	01978cb3          	add	s9,a5,s9
    80007110:	f7f40d13          	addi	s10,s0,-129
    80007114:	000cc503          	lbu	a0,0(s9)
    80007118:	fffc8c93          	addi	s9,s9,-1
    8000711c:	00000097          	auipc	ra,0x0
    80007120:	9f8080e7          	jalr	-1544(ra) # 80006b14 <consputc>
    80007124:	ff9d18e3          	bne	s10,s9,80007114 <__printf+0x41c>
    80007128:	0100006f          	j	80007138 <__printf+0x440>
    8000712c:	00000097          	auipc	ra,0x0
    80007130:	9e8080e7          	jalr	-1560(ra) # 80006b14 <consputc>
    80007134:	000c8493          	mv	s1,s9
    80007138:	00094503          	lbu	a0,0(s2)
    8000713c:	c60510e3          	bnez	a0,80006d9c <__printf+0xa4>
    80007140:	e40c0ee3          	beqz	s8,80006f9c <__printf+0x2a4>
    80007144:	00006517          	auipc	a0,0x6
    80007148:	83c50513          	addi	a0,a0,-1988 # 8000c980 <pr>
    8000714c:	00001097          	auipc	ra,0x1
    80007150:	94c080e7          	jalr	-1716(ra) # 80007a98 <release>
    80007154:	e49ff06f          	j	80006f9c <__printf+0x2a4>
    80007158:	f7843783          	ld	a5,-136(s0)
    8000715c:	03000513          	li	a0,48
    80007160:	01000d13          	li	s10,16
    80007164:	00878713          	addi	a4,a5,8
    80007168:	0007bc83          	ld	s9,0(a5)
    8000716c:	f6e43c23          	sd	a4,-136(s0)
    80007170:	00000097          	auipc	ra,0x0
    80007174:	9a4080e7          	jalr	-1628(ra) # 80006b14 <consputc>
    80007178:	07800513          	li	a0,120
    8000717c:	00000097          	auipc	ra,0x0
    80007180:	998080e7          	jalr	-1640(ra) # 80006b14 <consputc>
    80007184:	00002d97          	auipc	s11,0x2
    80007188:	7dcd8d93          	addi	s11,s11,2012 # 80009960 <digits>
    8000718c:	03ccd793          	srli	a5,s9,0x3c
    80007190:	00fd87b3          	add	a5,s11,a5
    80007194:	0007c503          	lbu	a0,0(a5)
    80007198:	fffd0d1b          	addiw	s10,s10,-1
    8000719c:	004c9c93          	slli	s9,s9,0x4
    800071a0:	00000097          	auipc	ra,0x0
    800071a4:	974080e7          	jalr	-1676(ra) # 80006b14 <consputc>
    800071a8:	fe0d12e3          	bnez	s10,8000718c <__printf+0x494>
    800071ac:	f8dff06f          	j	80007138 <__printf+0x440>
    800071b0:	f7843783          	ld	a5,-136(s0)
    800071b4:	0007bc83          	ld	s9,0(a5)
    800071b8:	00878793          	addi	a5,a5,8
    800071bc:	f6f43c23          	sd	a5,-136(s0)
    800071c0:	000c9a63          	bnez	s9,800071d4 <__printf+0x4dc>
    800071c4:	1080006f          	j	800072cc <__printf+0x5d4>
    800071c8:	001c8c93          	addi	s9,s9,1
    800071cc:	00000097          	auipc	ra,0x0
    800071d0:	948080e7          	jalr	-1720(ra) # 80006b14 <consputc>
    800071d4:	000cc503          	lbu	a0,0(s9)
    800071d8:	fe0518e3          	bnez	a0,800071c8 <__printf+0x4d0>
    800071dc:	f5dff06f          	j	80007138 <__printf+0x440>
    800071e0:	02500513          	li	a0,37
    800071e4:	00000097          	auipc	ra,0x0
    800071e8:	930080e7          	jalr	-1744(ra) # 80006b14 <consputc>
    800071ec:	000c8513          	mv	a0,s9
    800071f0:	00000097          	auipc	ra,0x0
    800071f4:	924080e7          	jalr	-1756(ra) # 80006b14 <consputc>
    800071f8:	f41ff06f          	j	80007138 <__printf+0x440>
    800071fc:	02500513          	li	a0,37
    80007200:	00000097          	auipc	ra,0x0
    80007204:	914080e7          	jalr	-1772(ra) # 80006b14 <consputc>
    80007208:	f31ff06f          	j	80007138 <__printf+0x440>
    8000720c:	00030513          	mv	a0,t1
    80007210:	00000097          	auipc	ra,0x0
    80007214:	7bc080e7          	jalr	1980(ra) # 800079cc <acquire>
    80007218:	b4dff06f          	j	80006d64 <__printf+0x6c>
    8000721c:	40c0053b          	negw	a0,a2
    80007220:	00a00713          	li	a4,10
    80007224:	02e576bb          	remuw	a3,a0,a4
    80007228:	00002d97          	auipc	s11,0x2
    8000722c:	738d8d93          	addi	s11,s11,1848 # 80009960 <digits>
    80007230:	ff700593          	li	a1,-9
    80007234:	02069693          	slli	a3,a3,0x20
    80007238:	0206d693          	srli	a3,a3,0x20
    8000723c:	00dd86b3          	add	a3,s11,a3
    80007240:	0006c683          	lbu	a3,0(a3)
    80007244:	02e557bb          	divuw	a5,a0,a4
    80007248:	f8d40023          	sb	a3,-128(s0)
    8000724c:	10b65e63          	bge	a2,a1,80007368 <__printf+0x670>
    80007250:	06300593          	li	a1,99
    80007254:	02e7f6bb          	remuw	a3,a5,a4
    80007258:	02069693          	slli	a3,a3,0x20
    8000725c:	0206d693          	srli	a3,a3,0x20
    80007260:	00dd86b3          	add	a3,s11,a3
    80007264:	0006c683          	lbu	a3,0(a3)
    80007268:	02e7d73b          	divuw	a4,a5,a4
    8000726c:	00200793          	li	a5,2
    80007270:	f8d400a3          	sb	a3,-127(s0)
    80007274:	bca5ece3          	bltu	a1,a0,80006e4c <__printf+0x154>
    80007278:	ce5ff06f          	j	80006f5c <__printf+0x264>
    8000727c:	40e007bb          	negw	a5,a4
    80007280:	00002d97          	auipc	s11,0x2
    80007284:	6e0d8d93          	addi	s11,s11,1760 # 80009960 <digits>
    80007288:	00f7f693          	andi	a3,a5,15
    8000728c:	00dd86b3          	add	a3,s11,a3
    80007290:	0006c583          	lbu	a1,0(a3)
    80007294:	ff100613          	li	a2,-15
    80007298:	0047d69b          	srliw	a3,a5,0x4
    8000729c:	f8b40023          	sb	a1,-128(s0)
    800072a0:	0047d59b          	srliw	a1,a5,0x4
    800072a4:	0ac75e63          	bge	a4,a2,80007360 <__printf+0x668>
    800072a8:	00f6f693          	andi	a3,a3,15
    800072ac:	00dd86b3          	add	a3,s11,a3
    800072b0:	0006c603          	lbu	a2,0(a3)
    800072b4:	00f00693          	li	a3,15
    800072b8:	0087d79b          	srliw	a5,a5,0x8
    800072bc:	f8c400a3          	sb	a2,-127(s0)
    800072c0:	d8b6e4e3          	bltu	a3,a1,80007048 <__printf+0x350>
    800072c4:	00200793          	li	a5,2
    800072c8:	e2dff06f          	j	800070f4 <__printf+0x3fc>
    800072cc:	00002c97          	auipc	s9,0x2
    800072d0:	674c8c93          	addi	s9,s9,1652 # 80009940 <_ZTV9Semaphore+0x158>
    800072d4:	02800513          	li	a0,40
    800072d8:	ef1ff06f          	j	800071c8 <__printf+0x4d0>
    800072dc:	00700793          	li	a5,7
    800072e0:	00600c93          	li	s9,6
    800072e4:	e0dff06f          	j	800070f0 <__printf+0x3f8>
    800072e8:	00700793          	li	a5,7
    800072ec:	00600c93          	li	s9,6
    800072f0:	c69ff06f          	j	80006f58 <__printf+0x260>
    800072f4:	00300793          	li	a5,3
    800072f8:	00200c93          	li	s9,2
    800072fc:	c5dff06f          	j	80006f58 <__printf+0x260>
    80007300:	00300793          	li	a5,3
    80007304:	00200c93          	li	s9,2
    80007308:	de9ff06f          	j	800070f0 <__printf+0x3f8>
    8000730c:	00400793          	li	a5,4
    80007310:	00300c93          	li	s9,3
    80007314:	dddff06f          	j	800070f0 <__printf+0x3f8>
    80007318:	00400793          	li	a5,4
    8000731c:	00300c93          	li	s9,3
    80007320:	c39ff06f          	j	80006f58 <__printf+0x260>
    80007324:	00500793          	li	a5,5
    80007328:	00400c93          	li	s9,4
    8000732c:	c2dff06f          	j	80006f58 <__printf+0x260>
    80007330:	00500793          	li	a5,5
    80007334:	00400c93          	li	s9,4
    80007338:	db9ff06f          	j	800070f0 <__printf+0x3f8>
    8000733c:	00600793          	li	a5,6
    80007340:	00500c93          	li	s9,5
    80007344:	dadff06f          	j	800070f0 <__printf+0x3f8>
    80007348:	00600793          	li	a5,6
    8000734c:	00500c93          	li	s9,5
    80007350:	c09ff06f          	j	80006f58 <__printf+0x260>
    80007354:	00800793          	li	a5,8
    80007358:	00700c93          	li	s9,7
    8000735c:	bfdff06f          	j	80006f58 <__printf+0x260>
    80007360:	00100793          	li	a5,1
    80007364:	d91ff06f          	j	800070f4 <__printf+0x3fc>
    80007368:	00100793          	li	a5,1
    8000736c:	bf1ff06f          	j	80006f5c <__printf+0x264>
    80007370:	00900793          	li	a5,9
    80007374:	00800c93          	li	s9,8
    80007378:	be1ff06f          	j	80006f58 <__printf+0x260>
    8000737c:	00002517          	auipc	a0,0x2
    80007380:	5cc50513          	addi	a0,a0,1484 # 80009948 <_ZTV9Semaphore+0x160>
    80007384:	00000097          	auipc	ra,0x0
    80007388:	918080e7          	jalr	-1768(ra) # 80006c9c <panic>

000000008000738c <printfinit>:
    8000738c:	fe010113          	addi	sp,sp,-32
    80007390:	00813823          	sd	s0,16(sp)
    80007394:	00913423          	sd	s1,8(sp)
    80007398:	00113c23          	sd	ra,24(sp)
    8000739c:	02010413          	addi	s0,sp,32
    800073a0:	00005497          	auipc	s1,0x5
    800073a4:	5e048493          	addi	s1,s1,1504 # 8000c980 <pr>
    800073a8:	00048513          	mv	a0,s1
    800073ac:	00002597          	auipc	a1,0x2
    800073b0:	5ac58593          	addi	a1,a1,1452 # 80009958 <_ZTV9Semaphore+0x170>
    800073b4:	00000097          	auipc	ra,0x0
    800073b8:	5f4080e7          	jalr	1524(ra) # 800079a8 <initlock>
    800073bc:	01813083          	ld	ra,24(sp)
    800073c0:	01013403          	ld	s0,16(sp)
    800073c4:	0004ac23          	sw	zero,24(s1)
    800073c8:	00813483          	ld	s1,8(sp)
    800073cc:	02010113          	addi	sp,sp,32
    800073d0:	00008067          	ret

00000000800073d4 <uartinit>:
    800073d4:	ff010113          	addi	sp,sp,-16
    800073d8:	00813423          	sd	s0,8(sp)
    800073dc:	01010413          	addi	s0,sp,16
    800073e0:	100007b7          	lui	a5,0x10000
    800073e4:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    800073e8:	f8000713          	li	a4,-128
    800073ec:	00e781a3          	sb	a4,3(a5)
    800073f0:	00300713          	li	a4,3
    800073f4:	00e78023          	sb	a4,0(a5)
    800073f8:	000780a3          	sb	zero,1(a5)
    800073fc:	00e781a3          	sb	a4,3(a5)
    80007400:	00700693          	li	a3,7
    80007404:	00d78123          	sb	a3,2(a5)
    80007408:	00e780a3          	sb	a4,1(a5)
    8000740c:	00813403          	ld	s0,8(sp)
    80007410:	01010113          	addi	sp,sp,16
    80007414:	00008067          	ret

0000000080007418 <uartputc>:
    80007418:	00004797          	auipc	a5,0x4
    8000741c:	3107a783          	lw	a5,784(a5) # 8000b728 <panicked>
    80007420:	00078463          	beqz	a5,80007428 <uartputc+0x10>
    80007424:	0000006f          	j	80007424 <uartputc+0xc>
    80007428:	fd010113          	addi	sp,sp,-48
    8000742c:	02813023          	sd	s0,32(sp)
    80007430:	00913c23          	sd	s1,24(sp)
    80007434:	01213823          	sd	s2,16(sp)
    80007438:	01313423          	sd	s3,8(sp)
    8000743c:	02113423          	sd	ra,40(sp)
    80007440:	03010413          	addi	s0,sp,48
    80007444:	00004917          	auipc	s2,0x4
    80007448:	2ec90913          	addi	s2,s2,748 # 8000b730 <uart_tx_r>
    8000744c:	00093783          	ld	a5,0(s2)
    80007450:	00004497          	auipc	s1,0x4
    80007454:	2e848493          	addi	s1,s1,744 # 8000b738 <uart_tx_w>
    80007458:	0004b703          	ld	a4,0(s1)
    8000745c:	02078693          	addi	a3,a5,32
    80007460:	00050993          	mv	s3,a0
    80007464:	02e69c63          	bne	a3,a4,8000749c <uartputc+0x84>
    80007468:	00001097          	auipc	ra,0x1
    8000746c:	834080e7          	jalr	-1996(ra) # 80007c9c <push_on>
    80007470:	00093783          	ld	a5,0(s2)
    80007474:	0004b703          	ld	a4,0(s1)
    80007478:	02078793          	addi	a5,a5,32
    8000747c:	00e79463          	bne	a5,a4,80007484 <uartputc+0x6c>
    80007480:	0000006f          	j	80007480 <uartputc+0x68>
    80007484:	00001097          	auipc	ra,0x1
    80007488:	88c080e7          	jalr	-1908(ra) # 80007d10 <pop_on>
    8000748c:	00093783          	ld	a5,0(s2)
    80007490:	0004b703          	ld	a4,0(s1)
    80007494:	02078693          	addi	a3,a5,32
    80007498:	fce688e3          	beq	a3,a4,80007468 <uartputc+0x50>
    8000749c:	01f77693          	andi	a3,a4,31
    800074a0:	00005597          	auipc	a1,0x5
    800074a4:	50058593          	addi	a1,a1,1280 # 8000c9a0 <uart_tx_buf>
    800074a8:	00d586b3          	add	a3,a1,a3
    800074ac:	00170713          	addi	a4,a4,1
    800074b0:	01368023          	sb	s3,0(a3)
    800074b4:	00e4b023          	sd	a4,0(s1)
    800074b8:	10000637          	lui	a2,0x10000
    800074bc:	02f71063          	bne	a4,a5,800074dc <uartputc+0xc4>
    800074c0:	0340006f          	j	800074f4 <uartputc+0xdc>
    800074c4:	00074703          	lbu	a4,0(a4)
    800074c8:	00f93023          	sd	a5,0(s2)
    800074cc:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    800074d0:	00093783          	ld	a5,0(s2)
    800074d4:	0004b703          	ld	a4,0(s1)
    800074d8:	00f70e63          	beq	a4,a5,800074f4 <uartputc+0xdc>
    800074dc:	00564683          	lbu	a3,5(a2)
    800074e0:	01f7f713          	andi	a4,a5,31
    800074e4:	00e58733          	add	a4,a1,a4
    800074e8:	0206f693          	andi	a3,a3,32
    800074ec:	00178793          	addi	a5,a5,1
    800074f0:	fc069ae3          	bnez	a3,800074c4 <uartputc+0xac>
    800074f4:	02813083          	ld	ra,40(sp)
    800074f8:	02013403          	ld	s0,32(sp)
    800074fc:	01813483          	ld	s1,24(sp)
    80007500:	01013903          	ld	s2,16(sp)
    80007504:	00813983          	ld	s3,8(sp)
    80007508:	03010113          	addi	sp,sp,48
    8000750c:	00008067          	ret

0000000080007510 <uartputc_sync>:
    80007510:	ff010113          	addi	sp,sp,-16
    80007514:	00813423          	sd	s0,8(sp)
    80007518:	01010413          	addi	s0,sp,16
    8000751c:	00004717          	auipc	a4,0x4
    80007520:	20c72703          	lw	a4,524(a4) # 8000b728 <panicked>
    80007524:	02071663          	bnez	a4,80007550 <uartputc_sync+0x40>
    80007528:	00050793          	mv	a5,a0
    8000752c:	100006b7          	lui	a3,0x10000
    80007530:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80007534:	02077713          	andi	a4,a4,32
    80007538:	fe070ce3          	beqz	a4,80007530 <uartputc_sync+0x20>
    8000753c:	0ff7f793          	andi	a5,a5,255
    80007540:	00f68023          	sb	a5,0(a3)
    80007544:	00813403          	ld	s0,8(sp)
    80007548:	01010113          	addi	sp,sp,16
    8000754c:	00008067          	ret
    80007550:	0000006f          	j	80007550 <uartputc_sync+0x40>

0000000080007554 <uartstart>:
    80007554:	ff010113          	addi	sp,sp,-16
    80007558:	00813423          	sd	s0,8(sp)
    8000755c:	01010413          	addi	s0,sp,16
    80007560:	00004617          	auipc	a2,0x4
    80007564:	1d060613          	addi	a2,a2,464 # 8000b730 <uart_tx_r>
    80007568:	00004517          	auipc	a0,0x4
    8000756c:	1d050513          	addi	a0,a0,464 # 8000b738 <uart_tx_w>
    80007570:	00063783          	ld	a5,0(a2)
    80007574:	00053703          	ld	a4,0(a0)
    80007578:	04f70263          	beq	a4,a5,800075bc <uartstart+0x68>
    8000757c:	100005b7          	lui	a1,0x10000
    80007580:	00005817          	auipc	a6,0x5
    80007584:	42080813          	addi	a6,a6,1056 # 8000c9a0 <uart_tx_buf>
    80007588:	01c0006f          	j	800075a4 <uartstart+0x50>
    8000758c:	0006c703          	lbu	a4,0(a3)
    80007590:	00f63023          	sd	a5,0(a2)
    80007594:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007598:	00063783          	ld	a5,0(a2)
    8000759c:	00053703          	ld	a4,0(a0)
    800075a0:	00f70e63          	beq	a4,a5,800075bc <uartstart+0x68>
    800075a4:	01f7f713          	andi	a4,a5,31
    800075a8:	00e806b3          	add	a3,a6,a4
    800075ac:	0055c703          	lbu	a4,5(a1)
    800075b0:	00178793          	addi	a5,a5,1
    800075b4:	02077713          	andi	a4,a4,32
    800075b8:	fc071ae3          	bnez	a4,8000758c <uartstart+0x38>
    800075bc:	00813403          	ld	s0,8(sp)
    800075c0:	01010113          	addi	sp,sp,16
    800075c4:	00008067          	ret

00000000800075c8 <uartgetc>:
    800075c8:	ff010113          	addi	sp,sp,-16
    800075cc:	00813423          	sd	s0,8(sp)
    800075d0:	01010413          	addi	s0,sp,16
    800075d4:	10000737          	lui	a4,0x10000
    800075d8:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    800075dc:	0017f793          	andi	a5,a5,1
    800075e0:	00078c63          	beqz	a5,800075f8 <uartgetc+0x30>
    800075e4:	00074503          	lbu	a0,0(a4)
    800075e8:	0ff57513          	andi	a0,a0,255
    800075ec:	00813403          	ld	s0,8(sp)
    800075f0:	01010113          	addi	sp,sp,16
    800075f4:	00008067          	ret
    800075f8:	fff00513          	li	a0,-1
    800075fc:	ff1ff06f          	j	800075ec <uartgetc+0x24>

0000000080007600 <uartintr>:
    80007600:	100007b7          	lui	a5,0x10000
    80007604:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80007608:	0017f793          	andi	a5,a5,1
    8000760c:	0a078463          	beqz	a5,800076b4 <uartintr+0xb4>
    80007610:	fe010113          	addi	sp,sp,-32
    80007614:	00813823          	sd	s0,16(sp)
    80007618:	00913423          	sd	s1,8(sp)
    8000761c:	00113c23          	sd	ra,24(sp)
    80007620:	02010413          	addi	s0,sp,32
    80007624:	100004b7          	lui	s1,0x10000
    80007628:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    8000762c:	0ff57513          	andi	a0,a0,255
    80007630:	fffff097          	auipc	ra,0xfffff
    80007634:	534080e7          	jalr	1332(ra) # 80006b64 <consoleintr>
    80007638:	0054c783          	lbu	a5,5(s1)
    8000763c:	0017f793          	andi	a5,a5,1
    80007640:	fe0794e3          	bnez	a5,80007628 <uartintr+0x28>
    80007644:	00004617          	auipc	a2,0x4
    80007648:	0ec60613          	addi	a2,a2,236 # 8000b730 <uart_tx_r>
    8000764c:	00004517          	auipc	a0,0x4
    80007650:	0ec50513          	addi	a0,a0,236 # 8000b738 <uart_tx_w>
    80007654:	00063783          	ld	a5,0(a2)
    80007658:	00053703          	ld	a4,0(a0)
    8000765c:	04f70263          	beq	a4,a5,800076a0 <uartintr+0xa0>
    80007660:	100005b7          	lui	a1,0x10000
    80007664:	00005817          	auipc	a6,0x5
    80007668:	33c80813          	addi	a6,a6,828 # 8000c9a0 <uart_tx_buf>
    8000766c:	01c0006f          	j	80007688 <uartintr+0x88>
    80007670:	0006c703          	lbu	a4,0(a3)
    80007674:	00f63023          	sd	a5,0(a2)
    80007678:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    8000767c:	00063783          	ld	a5,0(a2)
    80007680:	00053703          	ld	a4,0(a0)
    80007684:	00f70e63          	beq	a4,a5,800076a0 <uartintr+0xa0>
    80007688:	01f7f713          	andi	a4,a5,31
    8000768c:	00e806b3          	add	a3,a6,a4
    80007690:	0055c703          	lbu	a4,5(a1)
    80007694:	00178793          	addi	a5,a5,1
    80007698:	02077713          	andi	a4,a4,32
    8000769c:	fc071ae3          	bnez	a4,80007670 <uartintr+0x70>
    800076a0:	01813083          	ld	ra,24(sp)
    800076a4:	01013403          	ld	s0,16(sp)
    800076a8:	00813483          	ld	s1,8(sp)
    800076ac:	02010113          	addi	sp,sp,32
    800076b0:	00008067          	ret
    800076b4:	00004617          	auipc	a2,0x4
    800076b8:	07c60613          	addi	a2,a2,124 # 8000b730 <uart_tx_r>
    800076bc:	00004517          	auipc	a0,0x4
    800076c0:	07c50513          	addi	a0,a0,124 # 8000b738 <uart_tx_w>
    800076c4:	00063783          	ld	a5,0(a2)
    800076c8:	00053703          	ld	a4,0(a0)
    800076cc:	04f70263          	beq	a4,a5,80007710 <uartintr+0x110>
    800076d0:	100005b7          	lui	a1,0x10000
    800076d4:	00005817          	auipc	a6,0x5
    800076d8:	2cc80813          	addi	a6,a6,716 # 8000c9a0 <uart_tx_buf>
    800076dc:	01c0006f          	j	800076f8 <uartintr+0xf8>
    800076e0:	0006c703          	lbu	a4,0(a3)
    800076e4:	00f63023          	sd	a5,0(a2)
    800076e8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    800076ec:	00063783          	ld	a5,0(a2)
    800076f0:	00053703          	ld	a4,0(a0)
    800076f4:	02f70063          	beq	a4,a5,80007714 <uartintr+0x114>
    800076f8:	01f7f713          	andi	a4,a5,31
    800076fc:	00e806b3          	add	a3,a6,a4
    80007700:	0055c703          	lbu	a4,5(a1)
    80007704:	00178793          	addi	a5,a5,1
    80007708:	02077713          	andi	a4,a4,32
    8000770c:	fc071ae3          	bnez	a4,800076e0 <uartintr+0xe0>
    80007710:	00008067          	ret
    80007714:	00008067          	ret

0000000080007718 <kinit>:
    80007718:	fc010113          	addi	sp,sp,-64
    8000771c:	02913423          	sd	s1,40(sp)
    80007720:	fffff7b7          	lui	a5,0xfffff
    80007724:	00006497          	auipc	s1,0x6
    80007728:	29b48493          	addi	s1,s1,667 # 8000d9bf <end+0xfff>
    8000772c:	02813823          	sd	s0,48(sp)
    80007730:	01313c23          	sd	s3,24(sp)
    80007734:	00f4f4b3          	and	s1,s1,a5
    80007738:	02113c23          	sd	ra,56(sp)
    8000773c:	03213023          	sd	s2,32(sp)
    80007740:	01413823          	sd	s4,16(sp)
    80007744:	01513423          	sd	s5,8(sp)
    80007748:	04010413          	addi	s0,sp,64
    8000774c:	000017b7          	lui	a5,0x1
    80007750:	01100993          	li	s3,17
    80007754:	00f487b3          	add	a5,s1,a5
    80007758:	01b99993          	slli	s3,s3,0x1b
    8000775c:	06f9e063          	bltu	s3,a5,800077bc <kinit+0xa4>
    80007760:	00005a97          	auipc	s5,0x5
    80007764:	260a8a93          	addi	s5,s5,608 # 8000c9c0 <end>
    80007768:	0754ec63          	bltu	s1,s5,800077e0 <kinit+0xc8>
    8000776c:	0734fa63          	bgeu	s1,s3,800077e0 <kinit+0xc8>
    80007770:	00088a37          	lui	s4,0x88
    80007774:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80007778:	00004917          	auipc	s2,0x4
    8000777c:	fc890913          	addi	s2,s2,-56 # 8000b740 <kmem>
    80007780:	00ca1a13          	slli	s4,s4,0xc
    80007784:	0140006f          	j	80007798 <kinit+0x80>
    80007788:	000017b7          	lui	a5,0x1
    8000778c:	00f484b3          	add	s1,s1,a5
    80007790:	0554e863          	bltu	s1,s5,800077e0 <kinit+0xc8>
    80007794:	0534f663          	bgeu	s1,s3,800077e0 <kinit+0xc8>
    80007798:	00001637          	lui	a2,0x1
    8000779c:	00100593          	li	a1,1
    800077a0:	00048513          	mv	a0,s1
    800077a4:	00000097          	auipc	ra,0x0
    800077a8:	5e4080e7          	jalr	1508(ra) # 80007d88 <__memset>
    800077ac:	00093783          	ld	a5,0(s2)
    800077b0:	00f4b023          	sd	a5,0(s1)
    800077b4:	00993023          	sd	s1,0(s2)
    800077b8:	fd4498e3          	bne	s1,s4,80007788 <kinit+0x70>
    800077bc:	03813083          	ld	ra,56(sp)
    800077c0:	03013403          	ld	s0,48(sp)
    800077c4:	02813483          	ld	s1,40(sp)
    800077c8:	02013903          	ld	s2,32(sp)
    800077cc:	01813983          	ld	s3,24(sp)
    800077d0:	01013a03          	ld	s4,16(sp)
    800077d4:	00813a83          	ld	s5,8(sp)
    800077d8:	04010113          	addi	sp,sp,64
    800077dc:	00008067          	ret
    800077e0:	00002517          	auipc	a0,0x2
    800077e4:	19850513          	addi	a0,a0,408 # 80009978 <digits+0x18>
    800077e8:	fffff097          	auipc	ra,0xfffff
    800077ec:	4b4080e7          	jalr	1204(ra) # 80006c9c <panic>

00000000800077f0 <freerange>:
    800077f0:	fc010113          	addi	sp,sp,-64
    800077f4:	000017b7          	lui	a5,0x1
    800077f8:	02913423          	sd	s1,40(sp)
    800077fc:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80007800:	009504b3          	add	s1,a0,s1
    80007804:	fffff537          	lui	a0,0xfffff
    80007808:	02813823          	sd	s0,48(sp)
    8000780c:	02113c23          	sd	ra,56(sp)
    80007810:	03213023          	sd	s2,32(sp)
    80007814:	01313c23          	sd	s3,24(sp)
    80007818:	01413823          	sd	s4,16(sp)
    8000781c:	01513423          	sd	s5,8(sp)
    80007820:	01613023          	sd	s6,0(sp)
    80007824:	04010413          	addi	s0,sp,64
    80007828:	00a4f4b3          	and	s1,s1,a0
    8000782c:	00f487b3          	add	a5,s1,a5
    80007830:	06f5e463          	bltu	a1,a5,80007898 <freerange+0xa8>
    80007834:	00005a97          	auipc	s5,0x5
    80007838:	18ca8a93          	addi	s5,s5,396 # 8000c9c0 <end>
    8000783c:	0954e263          	bltu	s1,s5,800078c0 <freerange+0xd0>
    80007840:	01100993          	li	s3,17
    80007844:	01b99993          	slli	s3,s3,0x1b
    80007848:	0734fc63          	bgeu	s1,s3,800078c0 <freerange+0xd0>
    8000784c:	00058a13          	mv	s4,a1
    80007850:	00004917          	auipc	s2,0x4
    80007854:	ef090913          	addi	s2,s2,-272 # 8000b740 <kmem>
    80007858:	00002b37          	lui	s6,0x2
    8000785c:	0140006f          	j	80007870 <freerange+0x80>
    80007860:	000017b7          	lui	a5,0x1
    80007864:	00f484b3          	add	s1,s1,a5
    80007868:	0554ec63          	bltu	s1,s5,800078c0 <freerange+0xd0>
    8000786c:	0534fa63          	bgeu	s1,s3,800078c0 <freerange+0xd0>
    80007870:	00001637          	lui	a2,0x1
    80007874:	00100593          	li	a1,1
    80007878:	00048513          	mv	a0,s1
    8000787c:	00000097          	auipc	ra,0x0
    80007880:	50c080e7          	jalr	1292(ra) # 80007d88 <__memset>
    80007884:	00093703          	ld	a4,0(s2)
    80007888:	016487b3          	add	a5,s1,s6
    8000788c:	00e4b023          	sd	a4,0(s1)
    80007890:	00993023          	sd	s1,0(s2)
    80007894:	fcfa76e3          	bgeu	s4,a5,80007860 <freerange+0x70>
    80007898:	03813083          	ld	ra,56(sp)
    8000789c:	03013403          	ld	s0,48(sp)
    800078a0:	02813483          	ld	s1,40(sp)
    800078a4:	02013903          	ld	s2,32(sp)
    800078a8:	01813983          	ld	s3,24(sp)
    800078ac:	01013a03          	ld	s4,16(sp)
    800078b0:	00813a83          	ld	s5,8(sp)
    800078b4:	00013b03          	ld	s6,0(sp)
    800078b8:	04010113          	addi	sp,sp,64
    800078bc:	00008067          	ret
    800078c0:	00002517          	auipc	a0,0x2
    800078c4:	0b850513          	addi	a0,a0,184 # 80009978 <digits+0x18>
    800078c8:	fffff097          	auipc	ra,0xfffff
    800078cc:	3d4080e7          	jalr	980(ra) # 80006c9c <panic>

00000000800078d0 <kfree>:
    800078d0:	fe010113          	addi	sp,sp,-32
    800078d4:	00813823          	sd	s0,16(sp)
    800078d8:	00113c23          	sd	ra,24(sp)
    800078dc:	00913423          	sd	s1,8(sp)
    800078e0:	02010413          	addi	s0,sp,32
    800078e4:	03451793          	slli	a5,a0,0x34
    800078e8:	04079c63          	bnez	a5,80007940 <kfree+0x70>
    800078ec:	00005797          	auipc	a5,0x5
    800078f0:	0d478793          	addi	a5,a5,212 # 8000c9c0 <end>
    800078f4:	00050493          	mv	s1,a0
    800078f8:	04f56463          	bltu	a0,a5,80007940 <kfree+0x70>
    800078fc:	01100793          	li	a5,17
    80007900:	01b79793          	slli	a5,a5,0x1b
    80007904:	02f57e63          	bgeu	a0,a5,80007940 <kfree+0x70>
    80007908:	00001637          	lui	a2,0x1
    8000790c:	00100593          	li	a1,1
    80007910:	00000097          	auipc	ra,0x0
    80007914:	478080e7          	jalr	1144(ra) # 80007d88 <__memset>
    80007918:	00004797          	auipc	a5,0x4
    8000791c:	e2878793          	addi	a5,a5,-472 # 8000b740 <kmem>
    80007920:	0007b703          	ld	a4,0(a5)
    80007924:	01813083          	ld	ra,24(sp)
    80007928:	01013403          	ld	s0,16(sp)
    8000792c:	00e4b023          	sd	a4,0(s1)
    80007930:	0097b023          	sd	s1,0(a5)
    80007934:	00813483          	ld	s1,8(sp)
    80007938:	02010113          	addi	sp,sp,32
    8000793c:	00008067          	ret
    80007940:	00002517          	auipc	a0,0x2
    80007944:	03850513          	addi	a0,a0,56 # 80009978 <digits+0x18>
    80007948:	fffff097          	auipc	ra,0xfffff
    8000794c:	354080e7          	jalr	852(ra) # 80006c9c <panic>

0000000080007950 <kalloc>:
    80007950:	fe010113          	addi	sp,sp,-32
    80007954:	00813823          	sd	s0,16(sp)
    80007958:	00913423          	sd	s1,8(sp)
    8000795c:	00113c23          	sd	ra,24(sp)
    80007960:	02010413          	addi	s0,sp,32
    80007964:	00004797          	auipc	a5,0x4
    80007968:	ddc78793          	addi	a5,a5,-548 # 8000b740 <kmem>
    8000796c:	0007b483          	ld	s1,0(a5)
    80007970:	02048063          	beqz	s1,80007990 <kalloc+0x40>
    80007974:	0004b703          	ld	a4,0(s1)
    80007978:	00001637          	lui	a2,0x1
    8000797c:	00500593          	li	a1,5
    80007980:	00048513          	mv	a0,s1
    80007984:	00e7b023          	sd	a4,0(a5)
    80007988:	00000097          	auipc	ra,0x0
    8000798c:	400080e7          	jalr	1024(ra) # 80007d88 <__memset>
    80007990:	01813083          	ld	ra,24(sp)
    80007994:	01013403          	ld	s0,16(sp)
    80007998:	00048513          	mv	a0,s1
    8000799c:	00813483          	ld	s1,8(sp)
    800079a0:	02010113          	addi	sp,sp,32
    800079a4:	00008067          	ret

00000000800079a8 <initlock>:
    800079a8:	ff010113          	addi	sp,sp,-16
    800079ac:	00813423          	sd	s0,8(sp)
    800079b0:	01010413          	addi	s0,sp,16
    800079b4:	00813403          	ld	s0,8(sp)
    800079b8:	00b53423          	sd	a1,8(a0)
    800079bc:	00052023          	sw	zero,0(a0)
    800079c0:	00053823          	sd	zero,16(a0)
    800079c4:	01010113          	addi	sp,sp,16
    800079c8:	00008067          	ret

00000000800079cc <acquire>:
    800079cc:	fe010113          	addi	sp,sp,-32
    800079d0:	00813823          	sd	s0,16(sp)
    800079d4:	00913423          	sd	s1,8(sp)
    800079d8:	00113c23          	sd	ra,24(sp)
    800079dc:	01213023          	sd	s2,0(sp)
    800079e0:	02010413          	addi	s0,sp,32
    800079e4:	00050493          	mv	s1,a0
    800079e8:	10002973          	csrr	s2,sstatus
    800079ec:	100027f3          	csrr	a5,sstatus
    800079f0:	ffd7f793          	andi	a5,a5,-3
    800079f4:	10079073          	csrw	sstatus,a5
    800079f8:	fffff097          	auipc	ra,0xfffff
    800079fc:	8e0080e7          	jalr	-1824(ra) # 800062d8 <mycpu>
    80007a00:	07852783          	lw	a5,120(a0)
    80007a04:	06078e63          	beqz	a5,80007a80 <acquire+0xb4>
    80007a08:	fffff097          	auipc	ra,0xfffff
    80007a0c:	8d0080e7          	jalr	-1840(ra) # 800062d8 <mycpu>
    80007a10:	07852783          	lw	a5,120(a0)
    80007a14:	0004a703          	lw	a4,0(s1)
    80007a18:	0017879b          	addiw	a5,a5,1
    80007a1c:	06f52c23          	sw	a5,120(a0)
    80007a20:	04071063          	bnez	a4,80007a60 <acquire+0x94>
    80007a24:	00100713          	li	a4,1
    80007a28:	00070793          	mv	a5,a4
    80007a2c:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80007a30:	0007879b          	sext.w	a5,a5
    80007a34:	fe079ae3          	bnez	a5,80007a28 <acquire+0x5c>
    80007a38:	0ff0000f          	fence
    80007a3c:	fffff097          	auipc	ra,0xfffff
    80007a40:	89c080e7          	jalr	-1892(ra) # 800062d8 <mycpu>
    80007a44:	01813083          	ld	ra,24(sp)
    80007a48:	01013403          	ld	s0,16(sp)
    80007a4c:	00a4b823          	sd	a0,16(s1)
    80007a50:	00013903          	ld	s2,0(sp)
    80007a54:	00813483          	ld	s1,8(sp)
    80007a58:	02010113          	addi	sp,sp,32
    80007a5c:	00008067          	ret
    80007a60:	0104b903          	ld	s2,16(s1)
    80007a64:	fffff097          	auipc	ra,0xfffff
    80007a68:	874080e7          	jalr	-1932(ra) # 800062d8 <mycpu>
    80007a6c:	faa91ce3          	bne	s2,a0,80007a24 <acquire+0x58>
    80007a70:	00002517          	auipc	a0,0x2
    80007a74:	f1050513          	addi	a0,a0,-240 # 80009980 <digits+0x20>
    80007a78:	fffff097          	auipc	ra,0xfffff
    80007a7c:	224080e7          	jalr	548(ra) # 80006c9c <panic>
    80007a80:	00195913          	srli	s2,s2,0x1
    80007a84:	fffff097          	auipc	ra,0xfffff
    80007a88:	854080e7          	jalr	-1964(ra) # 800062d8 <mycpu>
    80007a8c:	00197913          	andi	s2,s2,1
    80007a90:	07252e23          	sw	s2,124(a0)
    80007a94:	f75ff06f          	j	80007a08 <acquire+0x3c>

0000000080007a98 <release>:
    80007a98:	fe010113          	addi	sp,sp,-32
    80007a9c:	00813823          	sd	s0,16(sp)
    80007aa0:	00113c23          	sd	ra,24(sp)
    80007aa4:	00913423          	sd	s1,8(sp)
    80007aa8:	01213023          	sd	s2,0(sp)
    80007aac:	02010413          	addi	s0,sp,32
    80007ab0:	00052783          	lw	a5,0(a0)
    80007ab4:	00079a63          	bnez	a5,80007ac8 <release+0x30>
    80007ab8:	00002517          	auipc	a0,0x2
    80007abc:	ed050513          	addi	a0,a0,-304 # 80009988 <digits+0x28>
    80007ac0:	fffff097          	auipc	ra,0xfffff
    80007ac4:	1dc080e7          	jalr	476(ra) # 80006c9c <panic>
    80007ac8:	01053903          	ld	s2,16(a0)
    80007acc:	00050493          	mv	s1,a0
    80007ad0:	fffff097          	auipc	ra,0xfffff
    80007ad4:	808080e7          	jalr	-2040(ra) # 800062d8 <mycpu>
    80007ad8:	fea910e3          	bne	s2,a0,80007ab8 <release+0x20>
    80007adc:	0004b823          	sd	zero,16(s1)
    80007ae0:	0ff0000f          	fence
    80007ae4:	0f50000f          	fence	iorw,ow
    80007ae8:	0804a02f          	amoswap.w	zero,zero,(s1)
    80007aec:	ffffe097          	auipc	ra,0xffffe
    80007af0:	7ec080e7          	jalr	2028(ra) # 800062d8 <mycpu>
    80007af4:	100027f3          	csrr	a5,sstatus
    80007af8:	0027f793          	andi	a5,a5,2
    80007afc:	04079a63          	bnez	a5,80007b50 <release+0xb8>
    80007b00:	07852783          	lw	a5,120(a0)
    80007b04:	02f05e63          	blez	a5,80007b40 <release+0xa8>
    80007b08:	fff7871b          	addiw	a4,a5,-1
    80007b0c:	06e52c23          	sw	a4,120(a0)
    80007b10:	00071c63          	bnez	a4,80007b28 <release+0x90>
    80007b14:	07c52783          	lw	a5,124(a0)
    80007b18:	00078863          	beqz	a5,80007b28 <release+0x90>
    80007b1c:	100027f3          	csrr	a5,sstatus
    80007b20:	0027e793          	ori	a5,a5,2
    80007b24:	10079073          	csrw	sstatus,a5
    80007b28:	01813083          	ld	ra,24(sp)
    80007b2c:	01013403          	ld	s0,16(sp)
    80007b30:	00813483          	ld	s1,8(sp)
    80007b34:	00013903          	ld	s2,0(sp)
    80007b38:	02010113          	addi	sp,sp,32
    80007b3c:	00008067          	ret
    80007b40:	00002517          	auipc	a0,0x2
    80007b44:	e6850513          	addi	a0,a0,-408 # 800099a8 <digits+0x48>
    80007b48:	fffff097          	auipc	ra,0xfffff
    80007b4c:	154080e7          	jalr	340(ra) # 80006c9c <panic>
    80007b50:	00002517          	auipc	a0,0x2
    80007b54:	e4050513          	addi	a0,a0,-448 # 80009990 <digits+0x30>
    80007b58:	fffff097          	auipc	ra,0xfffff
    80007b5c:	144080e7          	jalr	324(ra) # 80006c9c <panic>

0000000080007b60 <holding>:
    80007b60:	00052783          	lw	a5,0(a0)
    80007b64:	00079663          	bnez	a5,80007b70 <holding+0x10>
    80007b68:	00000513          	li	a0,0
    80007b6c:	00008067          	ret
    80007b70:	fe010113          	addi	sp,sp,-32
    80007b74:	00813823          	sd	s0,16(sp)
    80007b78:	00913423          	sd	s1,8(sp)
    80007b7c:	00113c23          	sd	ra,24(sp)
    80007b80:	02010413          	addi	s0,sp,32
    80007b84:	01053483          	ld	s1,16(a0)
    80007b88:	ffffe097          	auipc	ra,0xffffe
    80007b8c:	750080e7          	jalr	1872(ra) # 800062d8 <mycpu>
    80007b90:	01813083          	ld	ra,24(sp)
    80007b94:	01013403          	ld	s0,16(sp)
    80007b98:	40a48533          	sub	a0,s1,a0
    80007b9c:	00153513          	seqz	a0,a0
    80007ba0:	00813483          	ld	s1,8(sp)
    80007ba4:	02010113          	addi	sp,sp,32
    80007ba8:	00008067          	ret

0000000080007bac <push_off>:
    80007bac:	fe010113          	addi	sp,sp,-32
    80007bb0:	00813823          	sd	s0,16(sp)
    80007bb4:	00113c23          	sd	ra,24(sp)
    80007bb8:	00913423          	sd	s1,8(sp)
    80007bbc:	02010413          	addi	s0,sp,32
    80007bc0:	100024f3          	csrr	s1,sstatus
    80007bc4:	100027f3          	csrr	a5,sstatus
    80007bc8:	ffd7f793          	andi	a5,a5,-3
    80007bcc:	10079073          	csrw	sstatus,a5
    80007bd0:	ffffe097          	auipc	ra,0xffffe
    80007bd4:	708080e7          	jalr	1800(ra) # 800062d8 <mycpu>
    80007bd8:	07852783          	lw	a5,120(a0)
    80007bdc:	02078663          	beqz	a5,80007c08 <push_off+0x5c>
    80007be0:	ffffe097          	auipc	ra,0xffffe
    80007be4:	6f8080e7          	jalr	1784(ra) # 800062d8 <mycpu>
    80007be8:	07852783          	lw	a5,120(a0)
    80007bec:	01813083          	ld	ra,24(sp)
    80007bf0:	01013403          	ld	s0,16(sp)
    80007bf4:	0017879b          	addiw	a5,a5,1
    80007bf8:	06f52c23          	sw	a5,120(a0)
    80007bfc:	00813483          	ld	s1,8(sp)
    80007c00:	02010113          	addi	sp,sp,32
    80007c04:	00008067          	ret
    80007c08:	0014d493          	srli	s1,s1,0x1
    80007c0c:	ffffe097          	auipc	ra,0xffffe
    80007c10:	6cc080e7          	jalr	1740(ra) # 800062d8 <mycpu>
    80007c14:	0014f493          	andi	s1,s1,1
    80007c18:	06952e23          	sw	s1,124(a0)
    80007c1c:	fc5ff06f          	j	80007be0 <push_off+0x34>

0000000080007c20 <pop_off>:
    80007c20:	ff010113          	addi	sp,sp,-16
    80007c24:	00813023          	sd	s0,0(sp)
    80007c28:	00113423          	sd	ra,8(sp)
    80007c2c:	01010413          	addi	s0,sp,16
    80007c30:	ffffe097          	auipc	ra,0xffffe
    80007c34:	6a8080e7          	jalr	1704(ra) # 800062d8 <mycpu>
    80007c38:	100027f3          	csrr	a5,sstatus
    80007c3c:	0027f793          	andi	a5,a5,2
    80007c40:	04079663          	bnez	a5,80007c8c <pop_off+0x6c>
    80007c44:	07852783          	lw	a5,120(a0)
    80007c48:	02f05a63          	blez	a5,80007c7c <pop_off+0x5c>
    80007c4c:	fff7871b          	addiw	a4,a5,-1
    80007c50:	06e52c23          	sw	a4,120(a0)
    80007c54:	00071c63          	bnez	a4,80007c6c <pop_off+0x4c>
    80007c58:	07c52783          	lw	a5,124(a0)
    80007c5c:	00078863          	beqz	a5,80007c6c <pop_off+0x4c>
    80007c60:	100027f3          	csrr	a5,sstatus
    80007c64:	0027e793          	ori	a5,a5,2
    80007c68:	10079073          	csrw	sstatus,a5
    80007c6c:	00813083          	ld	ra,8(sp)
    80007c70:	00013403          	ld	s0,0(sp)
    80007c74:	01010113          	addi	sp,sp,16
    80007c78:	00008067          	ret
    80007c7c:	00002517          	auipc	a0,0x2
    80007c80:	d2c50513          	addi	a0,a0,-724 # 800099a8 <digits+0x48>
    80007c84:	fffff097          	auipc	ra,0xfffff
    80007c88:	018080e7          	jalr	24(ra) # 80006c9c <panic>
    80007c8c:	00002517          	auipc	a0,0x2
    80007c90:	d0450513          	addi	a0,a0,-764 # 80009990 <digits+0x30>
    80007c94:	fffff097          	auipc	ra,0xfffff
    80007c98:	008080e7          	jalr	8(ra) # 80006c9c <panic>

0000000080007c9c <push_on>:
    80007c9c:	fe010113          	addi	sp,sp,-32
    80007ca0:	00813823          	sd	s0,16(sp)
    80007ca4:	00113c23          	sd	ra,24(sp)
    80007ca8:	00913423          	sd	s1,8(sp)
    80007cac:	02010413          	addi	s0,sp,32
    80007cb0:	100024f3          	csrr	s1,sstatus
    80007cb4:	100027f3          	csrr	a5,sstatus
    80007cb8:	0027e793          	ori	a5,a5,2
    80007cbc:	10079073          	csrw	sstatus,a5
    80007cc0:	ffffe097          	auipc	ra,0xffffe
    80007cc4:	618080e7          	jalr	1560(ra) # 800062d8 <mycpu>
    80007cc8:	07852783          	lw	a5,120(a0)
    80007ccc:	02078663          	beqz	a5,80007cf8 <push_on+0x5c>
    80007cd0:	ffffe097          	auipc	ra,0xffffe
    80007cd4:	608080e7          	jalr	1544(ra) # 800062d8 <mycpu>
    80007cd8:	07852783          	lw	a5,120(a0)
    80007cdc:	01813083          	ld	ra,24(sp)
    80007ce0:	01013403          	ld	s0,16(sp)
    80007ce4:	0017879b          	addiw	a5,a5,1
    80007ce8:	06f52c23          	sw	a5,120(a0)
    80007cec:	00813483          	ld	s1,8(sp)
    80007cf0:	02010113          	addi	sp,sp,32
    80007cf4:	00008067          	ret
    80007cf8:	0014d493          	srli	s1,s1,0x1
    80007cfc:	ffffe097          	auipc	ra,0xffffe
    80007d00:	5dc080e7          	jalr	1500(ra) # 800062d8 <mycpu>
    80007d04:	0014f493          	andi	s1,s1,1
    80007d08:	06952e23          	sw	s1,124(a0)
    80007d0c:	fc5ff06f          	j	80007cd0 <push_on+0x34>

0000000080007d10 <pop_on>:
    80007d10:	ff010113          	addi	sp,sp,-16
    80007d14:	00813023          	sd	s0,0(sp)
    80007d18:	00113423          	sd	ra,8(sp)
    80007d1c:	01010413          	addi	s0,sp,16
    80007d20:	ffffe097          	auipc	ra,0xffffe
    80007d24:	5b8080e7          	jalr	1464(ra) # 800062d8 <mycpu>
    80007d28:	100027f3          	csrr	a5,sstatus
    80007d2c:	0027f793          	andi	a5,a5,2
    80007d30:	04078463          	beqz	a5,80007d78 <pop_on+0x68>
    80007d34:	07852783          	lw	a5,120(a0)
    80007d38:	02f05863          	blez	a5,80007d68 <pop_on+0x58>
    80007d3c:	fff7879b          	addiw	a5,a5,-1
    80007d40:	06f52c23          	sw	a5,120(a0)
    80007d44:	07853783          	ld	a5,120(a0)
    80007d48:	00079863          	bnez	a5,80007d58 <pop_on+0x48>
    80007d4c:	100027f3          	csrr	a5,sstatus
    80007d50:	ffd7f793          	andi	a5,a5,-3
    80007d54:	10079073          	csrw	sstatus,a5
    80007d58:	00813083          	ld	ra,8(sp)
    80007d5c:	00013403          	ld	s0,0(sp)
    80007d60:	01010113          	addi	sp,sp,16
    80007d64:	00008067          	ret
    80007d68:	00002517          	auipc	a0,0x2
    80007d6c:	c6850513          	addi	a0,a0,-920 # 800099d0 <digits+0x70>
    80007d70:	fffff097          	auipc	ra,0xfffff
    80007d74:	f2c080e7          	jalr	-212(ra) # 80006c9c <panic>
    80007d78:	00002517          	auipc	a0,0x2
    80007d7c:	c3850513          	addi	a0,a0,-968 # 800099b0 <digits+0x50>
    80007d80:	fffff097          	auipc	ra,0xfffff
    80007d84:	f1c080e7          	jalr	-228(ra) # 80006c9c <panic>

0000000080007d88 <__memset>:
    80007d88:	ff010113          	addi	sp,sp,-16
    80007d8c:	00813423          	sd	s0,8(sp)
    80007d90:	01010413          	addi	s0,sp,16
    80007d94:	1a060e63          	beqz	a2,80007f50 <__memset+0x1c8>
    80007d98:	40a007b3          	neg	a5,a0
    80007d9c:	0077f793          	andi	a5,a5,7
    80007da0:	00778693          	addi	a3,a5,7
    80007da4:	00b00813          	li	a6,11
    80007da8:	0ff5f593          	andi	a1,a1,255
    80007dac:	fff6071b          	addiw	a4,a2,-1
    80007db0:	1b06e663          	bltu	a3,a6,80007f5c <__memset+0x1d4>
    80007db4:	1cd76463          	bltu	a4,a3,80007f7c <__memset+0x1f4>
    80007db8:	1a078e63          	beqz	a5,80007f74 <__memset+0x1ec>
    80007dbc:	00b50023          	sb	a1,0(a0)
    80007dc0:	00100713          	li	a4,1
    80007dc4:	1ae78463          	beq	a5,a4,80007f6c <__memset+0x1e4>
    80007dc8:	00b500a3          	sb	a1,1(a0)
    80007dcc:	00200713          	li	a4,2
    80007dd0:	1ae78a63          	beq	a5,a4,80007f84 <__memset+0x1fc>
    80007dd4:	00b50123          	sb	a1,2(a0)
    80007dd8:	00300713          	li	a4,3
    80007ddc:	18e78463          	beq	a5,a4,80007f64 <__memset+0x1dc>
    80007de0:	00b501a3          	sb	a1,3(a0)
    80007de4:	00400713          	li	a4,4
    80007de8:	1ae78263          	beq	a5,a4,80007f8c <__memset+0x204>
    80007dec:	00b50223          	sb	a1,4(a0)
    80007df0:	00500713          	li	a4,5
    80007df4:	1ae78063          	beq	a5,a4,80007f94 <__memset+0x20c>
    80007df8:	00b502a3          	sb	a1,5(a0)
    80007dfc:	00700713          	li	a4,7
    80007e00:	18e79e63          	bne	a5,a4,80007f9c <__memset+0x214>
    80007e04:	00b50323          	sb	a1,6(a0)
    80007e08:	00700e93          	li	t4,7
    80007e0c:	00859713          	slli	a4,a1,0x8
    80007e10:	00e5e733          	or	a4,a1,a4
    80007e14:	01059e13          	slli	t3,a1,0x10
    80007e18:	01c76e33          	or	t3,a4,t3
    80007e1c:	01859313          	slli	t1,a1,0x18
    80007e20:	006e6333          	or	t1,t3,t1
    80007e24:	02059893          	slli	a7,a1,0x20
    80007e28:	40f60e3b          	subw	t3,a2,a5
    80007e2c:	011368b3          	or	a7,t1,a7
    80007e30:	02859813          	slli	a6,a1,0x28
    80007e34:	0108e833          	or	a6,a7,a6
    80007e38:	03059693          	slli	a3,a1,0x30
    80007e3c:	003e589b          	srliw	a7,t3,0x3
    80007e40:	00d866b3          	or	a3,a6,a3
    80007e44:	03859713          	slli	a4,a1,0x38
    80007e48:	00389813          	slli	a6,a7,0x3
    80007e4c:	00f507b3          	add	a5,a0,a5
    80007e50:	00e6e733          	or	a4,a3,a4
    80007e54:	000e089b          	sext.w	a7,t3
    80007e58:	00f806b3          	add	a3,a6,a5
    80007e5c:	00e7b023          	sd	a4,0(a5)
    80007e60:	00878793          	addi	a5,a5,8
    80007e64:	fed79ce3          	bne	a5,a3,80007e5c <__memset+0xd4>
    80007e68:	ff8e7793          	andi	a5,t3,-8
    80007e6c:	0007871b          	sext.w	a4,a5
    80007e70:	01d787bb          	addw	a5,a5,t4
    80007e74:	0ce88e63          	beq	a7,a4,80007f50 <__memset+0x1c8>
    80007e78:	00f50733          	add	a4,a0,a5
    80007e7c:	00b70023          	sb	a1,0(a4)
    80007e80:	0017871b          	addiw	a4,a5,1
    80007e84:	0cc77663          	bgeu	a4,a2,80007f50 <__memset+0x1c8>
    80007e88:	00e50733          	add	a4,a0,a4
    80007e8c:	00b70023          	sb	a1,0(a4)
    80007e90:	0027871b          	addiw	a4,a5,2
    80007e94:	0ac77e63          	bgeu	a4,a2,80007f50 <__memset+0x1c8>
    80007e98:	00e50733          	add	a4,a0,a4
    80007e9c:	00b70023          	sb	a1,0(a4)
    80007ea0:	0037871b          	addiw	a4,a5,3
    80007ea4:	0ac77663          	bgeu	a4,a2,80007f50 <__memset+0x1c8>
    80007ea8:	00e50733          	add	a4,a0,a4
    80007eac:	00b70023          	sb	a1,0(a4)
    80007eb0:	0047871b          	addiw	a4,a5,4
    80007eb4:	08c77e63          	bgeu	a4,a2,80007f50 <__memset+0x1c8>
    80007eb8:	00e50733          	add	a4,a0,a4
    80007ebc:	00b70023          	sb	a1,0(a4)
    80007ec0:	0057871b          	addiw	a4,a5,5
    80007ec4:	08c77663          	bgeu	a4,a2,80007f50 <__memset+0x1c8>
    80007ec8:	00e50733          	add	a4,a0,a4
    80007ecc:	00b70023          	sb	a1,0(a4)
    80007ed0:	0067871b          	addiw	a4,a5,6
    80007ed4:	06c77e63          	bgeu	a4,a2,80007f50 <__memset+0x1c8>
    80007ed8:	00e50733          	add	a4,a0,a4
    80007edc:	00b70023          	sb	a1,0(a4)
    80007ee0:	0077871b          	addiw	a4,a5,7
    80007ee4:	06c77663          	bgeu	a4,a2,80007f50 <__memset+0x1c8>
    80007ee8:	00e50733          	add	a4,a0,a4
    80007eec:	00b70023          	sb	a1,0(a4)
    80007ef0:	0087871b          	addiw	a4,a5,8
    80007ef4:	04c77e63          	bgeu	a4,a2,80007f50 <__memset+0x1c8>
    80007ef8:	00e50733          	add	a4,a0,a4
    80007efc:	00b70023          	sb	a1,0(a4)
    80007f00:	0097871b          	addiw	a4,a5,9
    80007f04:	04c77663          	bgeu	a4,a2,80007f50 <__memset+0x1c8>
    80007f08:	00e50733          	add	a4,a0,a4
    80007f0c:	00b70023          	sb	a1,0(a4)
    80007f10:	00a7871b          	addiw	a4,a5,10
    80007f14:	02c77e63          	bgeu	a4,a2,80007f50 <__memset+0x1c8>
    80007f18:	00e50733          	add	a4,a0,a4
    80007f1c:	00b70023          	sb	a1,0(a4)
    80007f20:	00b7871b          	addiw	a4,a5,11
    80007f24:	02c77663          	bgeu	a4,a2,80007f50 <__memset+0x1c8>
    80007f28:	00e50733          	add	a4,a0,a4
    80007f2c:	00b70023          	sb	a1,0(a4)
    80007f30:	00c7871b          	addiw	a4,a5,12
    80007f34:	00c77e63          	bgeu	a4,a2,80007f50 <__memset+0x1c8>
    80007f38:	00e50733          	add	a4,a0,a4
    80007f3c:	00b70023          	sb	a1,0(a4)
    80007f40:	00d7879b          	addiw	a5,a5,13
    80007f44:	00c7f663          	bgeu	a5,a2,80007f50 <__memset+0x1c8>
    80007f48:	00f507b3          	add	a5,a0,a5
    80007f4c:	00b78023          	sb	a1,0(a5)
    80007f50:	00813403          	ld	s0,8(sp)
    80007f54:	01010113          	addi	sp,sp,16
    80007f58:	00008067          	ret
    80007f5c:	00b00693          	li	a3,11
    80007f60:	e55ff06f          	j	80007db4 <__memset+0x2c>
    80007f64:	00300e93          	li	t4,3
    80007f68:	ea5ff06f          	j	80007e0c <__memset+0x84>
    80007f6c:	00100e93          	li	t4,1
    80007f70:	e9dff06f          	j	80007e0c <__memset+0x84>
    80007f74:	00000e93          	li	t4,0
    80007f78:	e95ff06f          	j	80007e0c <__memset+0x84>
    80007f7c:	00000793          	li	a5,0
    80007f80:	ef9ff06f          	j	80007e78 <__memset+0xf0>
    80007f84:	00200e93          	li	t4,2
    80007f88:	e85ff06f          	j	80007e0c <__memset+0x84>
    80007f8c:	00400e93          	li	t4,4
    80007f90:	e7dff06f          	j	80007e0c <__memset+0x84>
    80007f94:	00500e93          	li	t4,5
    80007f98:	e75ff06f          	j	80007e0c <__memset+0x84>
    80007f9c:	00600e93          	li	t4,6
    80007fa0:	e6dff06f          	j	80007e0c <__memset+0x84>

0000000080007fa4 <__memmove>:
    80007fa4:	ff010113          	addi	sp,sp,-16
    80007fa8:	00813423          	sd	s0,8(sp)
    80007fac:	01010413          	addi	s0,sp,16
    80007fb0:	0e060863          	beqz	a2,800080a0 <__memmove+0xfc>
    80007fb4:	fff6069b          	addiw	a3,a2,-1
    80007fb8:	0006881b          	sext.w	a6,a3
    80007fbc:	0ea5e863          	bltu	a1,a0,800080ac <__memmove+0x108>
    80007fc0:	00758713          	addi	a4,a1,7
    80007fc4:	00a5e7b3          	or	a5,a1,a0
    80007fc8:	40a70733          	sub	a4,a4,a0
    80007fcc:	0077f793          	andi	a5,a5,7
    80007fd0:	00f73713          	sltiu	a4,a4,15
    80007fd4:	00174713          	xori	a4,a4,1
    80007fd8:	0017b793          	seqz	a5,a5
    80007fdc:	00e7f7b3          	and	a5,a5,a4
    80007fe0:	10078863          	beqz	a5,800080f0 <__memmove+0x14c>
    80007fe4:	00900793          	li	a5,9
    80007fe8:	1107f463          	bgeu	a5,a6,800080f0 <__memmove+0x14c>
    80007fec:	0036581b          	srliw	a6,a2,0x3
    80007ff0:	fff8081b          	addiw	a6,a6,-1
    80007ff4:	02081813          	slli	a6,a6,0x20
    80007ff8:	01d85893          	srli	a7,a6,0x1d
    80007ffc:	00858813          	addi	a6,a1,8
    80008000:	00058793          	mv	a5,a1
    80008004:	00050713          	mv	a4,a0
    80008008:	01088833          	add	a6,a7,a6
    8000800c:	0007b883          	ld	a7,0(a5)
    80008010:	00878793          	addi	a5,a5,8
    80008014:	00870713          	addi	a4,a4,8
    80008018:	ff173c23          	sd	a7,-8(a4)
    8000801c:	ff0798e3          	bne	a5,a6,8000800c <__memmove+0x68>
    80008020:	ff867713          	andi	a4,a2,-8
    80008024:	02071793          	slli	a5,a4,0x20
    80008028:	0207d793          	srli	a5,a5,0x20
    8000802c:	00f585b3          	add	a1,a1,a5
    80008030:	40e686bb          	subw	a3,a3,a4
    80008034:	00f507b3          	add	a5,a0,a5
    80008038:	06e60463          	beq	a2,a4,800080a0 <__memmove+0xfc>
    8000803c:	0005c703          	lbu	a4,0(a1)
    80008040:	00e78023          	sb	a4,0(a5)
    80008044:	04068e63          	beqz	a3,800080a0 <__memmove+0xfc>
    80008048:	0015c603          	lbu	a2,1(a1)
    8000804c:	00100713          	li	a4,1
    80008050:	00c780a3          	sb	a2,1(a5)
    80008054:	04e68663          	beq	a3,a4,800080a0 <__memmove+0xfc>
    80008058:	0025c603          	lbu	a2,2(a1)
    8000805c:	00200713          	li	a4,2
    80008060:	00c78123          	sb	a2,2(a5)
    80008064:	02e68e63          	beq	a3,a4,800080a0 <__memmove+0xfc>
    80008068:	0035c603          	lbu	a2,3(a1)
    8000806c:	00300713          	li	a4,3
    80008070:	00c781a3          	sb	a2,3(a5)
    80008074:	02e68663          	beq	a3,a4,800080a0 <__memmove+0xfc>
    80008078:	0045c603          	lbu	a2,4(a1)
    8000807c:	00400713          	li	a4,4
    80008080:	00c78223          	sb	a2,4(a5)
    80008084:	00e68e63          	beq	a3,a4,800080a0 <__memmove+0xfc>
    80008088:	0055c603          	lbu	a2,5(a1)
    8000808c:	00500713          	li	a4,5
    80008090:	00c782a3          	sb	a2,5(a5)
    80008094:	00e68663          	beq	a3,a4,800080a0 <__memmove+0xfc>
    80008098:	0065c703          	lbu	a4,6(a1)
    8000809c:	00e78323          	sb	a4,6(a5)
    800080a0:	00813403          	ld	s0,8(sp)
    800080a4:	01010113          	addi	sp,sp,16
    800080a8:	00008067          	ret
    800080ac:	02061713          	slli	a4,a2,0x20
    800080b0:	02075713          	srli	a4,a4,0x20
    800080b4:	00e587b3          	add	a5,a1,a4
    800080b8:	f0f574e3          	bgeu	a0,a5,80007fc0 <__memmove+0x1c>
    800080bc:	02069613          	slli	a2,a3,0x20
    800080c0:	02065613          	srli	a2,a2,0x20
    800080c4:	fff64613          	not	a2,a2
    800080c8:	00e50733          	add	a4,a0,a4
    800080cc:	00c78633          	add	a2,a5,a2
    800080d0:	fff7c683          	lbu	a3,-1(a5)
    800080d4:	fff78793          	addi	a5,a5,-1
    800080d8:	fff70713          	addi	a4,a4,-1
    800080dc:	00d70023          	sb	a3,0(a4)
    800080e0:	fec798e3          	bne	a5,a2,800080d0 <__memmove+0x12c>
    800080e4:	00813403          	ld	s0,8(sp)
    800080e8:	01010113          	addi	sp,sp,16
    800080ec:	00008067          	ret
    800080f0:	02069713          	slli	a4,a3,0x20
    800080f4:	02075713          	srli	a4,a4,0x20
    800080f8:	00170713          	addi	a4,a4,1
    800080fc:	00e50733          	add	a4,a0,a4
    80008100:	00050793          	mv	a5,a0
    80008104:	0005c683          	lbu	a3,0(a1)
    80008108:	00178793          	addi	a5,a5,1
    8000810c:	00158593          	addi	a1,a1,1
    80008110:	fed78fa3          	sb	a3,-1(a5)
    80008114:	fee798e3          	bne	a5,a4,80008104 <__memmove+0x160>
    80008118:	f89ff06f          	j	800080a0 <__memmove+0xfc>

000000008000811c <__putc>:
    8000811c:	fe010113          	addi	sp,sp,-32
    80008120:	00813823          	sd	s0,16(sp)
    80008124:	00113c23          	sd	ra,24(sp)
    80008128:	02010413          	addi	s0,sp,32
    8000812c:	00050793          	mv	a5,a0
    80008130:	fef40593          	addi	a1,s0,-17
    80008134:	00100613          	li	a2,1
    80008138:	00000513          	li	a0,0
    8000813c:	fef407a3          	sb	a5,-17(s0)
    80008140:	fffff097          	auipc	ra,0xfffff
    80008144:	b3c080e7          	jalr	-1220(ra) # 80006c7c <console_write>
    80008148:	01813083          	ld	ra,24(sp)
    8000814c:	01013403          	ld	s0,16(sp)
    80008150:	02010113          	addi	sp,sp,32
    80008154:	00008067          	ret

0000000080008158 <__getc>:
    80008158:	fe010113          	addi	sp,sp,-32
    8000815c:	00813823          	sd	s0,16(sp)
    80008160:	00113c23          	sd	ra,24(sp)
    80008164:	02010413          	addi	s0,sp,32
    80008168:	fe840593          	addi	a1,s0,-24
    8000816c:	00100613          	li	a2,1
    80008170:	00000513          	li	a0,0
    80008174:	fffff097          	auipc	ra,0xfffff
    80008178:	ae8080e7          	jalr	-1304(ra) # 80006c5c <console_read>
    8000817c:	fe844503          	lbu	a0,-24(s0)
    80008180:	01813083          	ld	ra,24(sp)
    80008184:	01013403          	ld	s0,16(sp)
    80008188:	02010113          	addi	sp,sp,32
    8000818c:	00008067          	ret

0000000080008190 <console_handler>:
    80008190:	fe010113          	addi	sp,sp,-32
    80008194:	00813823          	sd	s0,16(sp)
    80008198:	00113c23          	sd	ra,24(sp)
    8000819c:	00913423          	sd	s1,8(sp)
    800081a0:	02010413          	addi	s0,sp,32
    800081a4:	14202773          	csrr	a4,scause
    800081a8:	100027f3          	csrr	a5,sstatus
    800081ac:	0027f793          	andi	a5,a5,2
    800081b0:	06079e63          	bnez	a5,8000822c <console_handler+0x9c>
    800081b4:	00074c63          	bltz	a4,800081cc <console_handler+0x3c>
    800081b8:	01813083          	ld	ra,24(sp)
    800081bc:	01013403          	ld	s0,16(sp)
    800081c0:	00813483          	ld	s1,8(sp)
    800081c4:	02010113          	addi	sp,sp,32
    800081c8:	00008067          	ret
    800081cc:	0ff77713          	andi	a4,a4,255
    800081d0:	00900793          	li	a5,9
    800081d4:	fef712e3          	bne	a4,a5,800081b8 <console_handler+0x28>
    800081d8:	ffffe097          	auipc	ra,0xffffe
    800081dc:	6dc080e7          	jalr	1756(ra) # 800068b4 <plic_claim>
    800081e0:	00a00793          	li	a5,10
    800081e4:	00050493          	mv	s1,a0
    800081e8:	02f50c63          	beq	a0,a5,80008220 <console_handler+0x90>
    800081ec:	fc0506e3          	beqz	a0,800081b8 <console_handler+0x28>
    800081f0:	00050593          	mv	a1,a0
    800081f4:	00001517          	auipc	a0,0x1
    800081f8:	6e450513          	addi	a0,a0,1764 # 800098d8 <_ZTV9Semaphore+0xf0>
    800081fc:	fffff097          	auipc	ra,0xfffff
    80008200:	afc080e7          	jalr	-1284(ra) # 80006cf8 <__printf>
    80008204:	01013403          	ld	s0,16(sp)
    80008208:	01813083          	ld	ra,24(sp)
    8000820c:	00048513          	mv	a0,s1
    80008210:	00813483          	ld	s1,8(sp)
    80008214:	02010113          	addi	sp,sp,32
    80008218:	ffffe317          	auipc	t1,0xffffe
    8000821c:	6d430067          	jr	1748(t1) # 800068ec <plic_complete>
    80008220:	fffff097          	auipc	ra,0xfffff
    80008224:	3e0080e7          	jalr	992(ra) # 80007600 <uartintr>
    80008228:	fddff06f          	j	80008204 <console_handler+0x74>
    8000822c:	00001517          	auipc	a0,0x1
    80008230:	7ac50513          	addi	a0,a0,1964 # 800099d8 <digits+0x78>
    80008234:	fffff097          	auipc	ra,0xfffff
    80008238:	a68080e7          	jalr	-1432(ra) # 80006c9c <panic>
	...
