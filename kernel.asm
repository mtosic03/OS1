
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	0000a117          	auipc	sp,0xa
    80000004:	32013103          	ld	sp,800(sp) # 8000a320 <_GLOBAL_OFFSET_TABLE_+0x8>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	601050ef          	jal	ra,80005e1c <start>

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
    800010c4:	4a9030ef          	jal	ra,80004d6c <_ZN5Riscv20handleSupervisorTrapEv>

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
    8000118c:	328080e7          	jalr	808(ra) # 800054b0 <_Z9mem_allocm>
    80001190:	00a4b423          	sd	a0,8(s1)
    sem_open(&itemAvailable, 0);
    80001194:	00000593          	li	a1,0
    80001198:	02048513          	addi	a0,s1,32
    8000119c:	00004097          	auipc	ra,0x4
    800011a0:	4b0080e7          	jalr	1200(ra) # 8000564c <_Z8sem_openPP4_semj>
    sem_open(&spaceAvailable, _cap);
    800011a4:	00090593          	mv	a1,s2
    800011a8:	01848513          	addi	a0,s1,24
    800011ac:	00004097          	auipc	ra,0x4
    800011b0:	4a0080e7          	jalr	1184(ra) # 8000564c <_Z8sem_openPP4_semj>
    sem_open(&mutexHead, 1);
    800011b4:	00100593          	li	a1,1
    800011b8:	02848513          	addi	a0,s1,40
    800011bc:	00004097          	auipc	ra,0x4
    800011c0:	490080e7          	jalr	1168(ra) # 8000564c <_Z8sem_openPP4_semj>
    sem_open(&mutexTail, 1);
    800011c4:	00100593          	li	a1,1
    800011c8:	03048513          	addi	a0,s1,48
    800011cc:	00004097          	auipc	ra,0x4
    800011d0:	480080e7          	jalr	1152(ra) # 8000564c <_Z8sem_openPP4_semj>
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
    80001214:	4a0080e7          	jalr	1184(ra) # 800056b0 <_Z8sem_waitP4_sem>

    sem_wait(mutexTail);
    80001218:	0304b503          	ld	a0,48(s1)
    8000121c:	00004097          	auipc	ra,0x4
    80001220:	494080e7          	jalr	1172(ra) # 800056b0 <_Z8sem_waitP4_sem>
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
    80001254:	490080e7          	jalr	1168(ra) # 800056e0 <_Z10sem_signalP4_sem>

    sem_signal(itemAvailable);
    80001258:	0204b503          	ld	a0,32(s1)
    8000125c:	00004097          	auipc	ra,0x4
    80001260:	484080e7          	jalr	1156(ra) # 800056e0 <_Z10sem_signalP4_sem>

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
    800012a0:	414080e7          	jalr	1044(ra) # 800056b0 <_Z8sem_waitP4_sem>

    sem_wait(mutexHead);
    800012a4:	0284b503          	ld	a0,40(s1)
    800012a8:	00004097          	auipc	ra,0x4
    800012ac:	408080e7          	jalr	1032(ra) # 800056b0 <_Z8sem_waitP4_sem>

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
    800012dc:	408080e7          	jalr	1032(ra) # 800056e0 <_Z10sem_signalP4_sem>

    sem_signal(spaceAvailable);
    800012e0:	0184b503          	ld	a0,24(s1)
    800012e4:	00004097          	auipc	ra,0x4
    800012e8:	3fc080e7          	jalr	1020(ra) # 800056e0 <_Z10sem_signalP4_sem>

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
    8000132c:	388080e7          	jalr	904(ra) # 800056b0 <_Z8sem_waitP4_sem>
    sem_wait(mutexTail);
    80001330:	0304b503          	ld	a0,48(s1)
    80001334:	00004097          	auipc	ra,0x4
    80001338:	37c080e7          	jalr	892(ra) # 800056b0 <_Z8sem_waitP4_sem>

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
    80001354:	390080e7          	jalr	912(ra) # 800056e0 <_Z10sem_signalP4_sem>
    sem_signal(mutexHead);
    80001358:	0284b503          	ld	a0,40(s1)
    8000135c:	00004097          	auipc	ra,0x4
    80001360:	384080e7          	jalr	900(ra) # 800056e0 <_Z10sem_signalP4_sem>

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
    800013b0:	3ac080e7          	jalr	940(ra) # 80005758 <_Z4putcc>
    printString("Buffer deleted!\n");
    800013b4:	00007517          	auipc	a0,0x7
    800013b8:	c6c50513          	addi	a0,a0,-916 # 80008020 <CONSOLE_STATUS+0x10>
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
    800013e0:	37c080e7          	jalr	892(ra) # 80005758 <_Z4putcc>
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
    80001410:	34c080e7          	jalr	844(ra) # 80005758 <_Z4putcc>
    putc('\n');
    80001414:	00a00513          	li	a0,10
    80001418:	00004097          	auipc	ra,0x4
    8000141c:	340080e7          	jalr	832(ra) # 80005758 <_Z4putcc>
    mem_free(buffer);
    80001420:	0084b503          	ld	a0,8(s1)
    80001424:	00004097          	auipc	ra,0x4
    80001428:	0cc080e7          	jalr	204(ra) # 800054f0 <_Z8mem_freePv>
    sem_close(itemAvailable);
    8000142c:	0204b503          	ld	a0,32(s1)
    80001430:	00004097          	auipc	ra,0x4
    80001434:	250080e7          	jalr	592(ra) # 80005680 <_Z9sem_closeP4_sem>
    sem_close(spaceAvailable);
    80001438:	0184b503          	ld	a0,24(s1)
    8000143c:	00004097          	auipc	ra,0x4
    80001440:	244080e7          	jalr	580(ra) # 80005680 <_Z9sem_closeP4_sem>
    sem_close(mutexTail);
    80001444:	0304b503          	ld	a0,48(s1)
    80001448:	00004097          	auipc	ra,0x4
    8000144c:	238080e7          	jalr	568(ra) # 80005680 <_Z9sem_closeP4_sem>
    sem_close(mutexHead);
    80001450:	0284b503          	ld	a0,40(s1)
    80001454:	00004097          	auipc	ra,0x4
    80001458:	22c080e7          	jalr	556(ra) # 80005680 <_Z9sem_closeP4_sem>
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
    800014b0:	004080e7          	jalr	4(ra) # 800054b0 <_Z9mem_allocm>
    800014b4:	00a4b423          	sd	a0,8(s1)
    itemAvailable = new Semaphore(0);
    800014b8:	01000513          	li	a0,16
    800014bc:	00004097          	auipc	ra,0x4
    800014c0:	374080e7          	jalr	884(ra) # 80005830 <_Znwm>
    800014c4:	00050993          	mv	s3,a0
    800014c8:	00000593          	li	a1,0
    800014cc:	00004097          	auipc	ra,0x4
    800014d0:	564080e7          	jalr	1380(ra) # 80005a30 <_ZN9SemaphoreC1Ei>
    800014d4:	0334b023          	sd	s3,32(s1)
    spaceAvailable = new Semaphore(_cap);
    800014d8:	01000513          	li	a0,16
    800014dc:	00004097          	auipc	ra,0x4
    800014e0:	354080e7          	jalr	852(ra) # 80005830 <_Znwm>
    800014e4:	00050993          	mv	s3,a0
    800014e8:	00090593          	mv	a1,s2
    800014ec:	00004097          	auipc	ra,0x4
    800014f0:	544080e7          	jalr	1348(ra) # 80005a30 <_ZN9SemaphoreC1Ei>
    800014f4:	0134bc23          	sd	s3,24(s1)
    mutexHead = new Semaphore(1);
    800014f8:	01000513          	li	a0,16
    800014fc:	00004097          	auipc	ra,0x4
    80001500:	334080e7          	jalr	820(ra) # 80005830 <_Znwm>
    80001504:	00050913          	mv	s2,a0
    80001508:	00100593          	li	a1,1
    8000150c:	00004097          	auipc	ra,0x4
    80001510:	524080e7          	jalr	1316(ra) # 80005a30 <_ZN9SemaphoreC1Ei>
    80001514:	0324b423          	sd	s2,40(s1)
    mutexTail = new Semaphore(1);
    80001518:	01000513          	li	a0,16
    8000151c:	00004097          	auipc	ra,0x4
    80001520:	314080e7          	jalr	788(ra) # 80005830 <_Znwm>
    80001524:	00050913          	mv	s2,a0
    80001528:	00100593          	li	a1,1
    8000152c:	00004097          	auipc	ra,0x4
    80001530:	504080e7          	jalr	1284(ra) # 80005a30 <_ZN9SemaphoreC1Ei>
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
    80001560:	324080e7          	jalr	804(ra) # 80005880 <_ZdlPv>
    80001564:	00048513          	mv	a0,s1
    80001568:	0000a097          	auipc	ra,0xa
    8000156c:	240080e7          	jalr	576(ra) # 8000b7a8 <_Unwind_Resume>
    spaceAvailable = new Semaphore(_cap);
    80001570:	00050493          	mv	s1,a0
    80001574:	00098513          	mv	a0,s3
    80001578:	00004097          	auipc	ra,0x4
    8000157c:	308080e7          	jalr	776(ra) # 80005880 <_ZdlPv>
    80001580:	00048513          	mv	a0,s1
    80001584:	0000a097          	auipc	ra,0xa
    80001588:	224080e7          	jalr	548(ra) # 8000b7a8 <_Unwind_Resume>
    mutexHead = new Semaphore(1);
    8000158c:	00050493          	mv	s1,a0
    80001590:	00090513          	mv	a0,s2
    80001594:	00004097          	auipc	ra,0x4
    80001598:	2ec080e7          	jalr	748(ra) # 80005880 <_ZdlPv>
    8000159c:	00048513          	mv	a0,s1
    800015a0:	0000a097          	auipc	ra,0xa
    800015a4:	208080e7          	jalr	520(ra) # 8000b7a8 <_Unwind_Resume>
    mutexTail = new Semaphore(1);
    800015a8:	00050493          	mv	s1,a0
    800015ac:	00090513          	mv	a0,s2
    800015b0:	00004097          	auipc	ra,0x4
    800015b4:	2d0080e7          	jalr	720(ra) # 80005880 <_ZdlPv>
    800015b8:	00048513          	mv	a0,s1
    800015bc:	0000a097          	auipc	ra,0xa
    800015c0:	1ec080e7          	jalr	492(ra) # 8000b7a8 <_Unwind_Resume>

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
    800015ec:	480080e7          	jalr	1152(ra) # 80005a68 <_ZN9Semaphore4waitEv>

    mutexTail->wait();
    800015f0:	0304b503          	ld	a0,48(s1)
    800015f4:	00004097          	auipc	ra,0x4
    800015f8:	474080e7          	jalr	1140(ra) # 80005a68 <_ZN9Semaphore4waitEv>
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
    8000162c:	46c080e7          	jalr	1132(ra) # 80005a94 <_ZN9Semaphore6signalEv>

    itemAvailable->signal();
    80001630:	0204b503          	ld	a0,32(s1)
    80001634:	00004097          	auipc	ra,0x4
    80001638:	460080e7          	jalr	1120(ra) # 80005a94 <_ZN9Semaphore6signalEv>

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
    80001678:	3f4080e7          	jalr	1012(ra) # 80005a68 <_ZN9Semaphore4waitEv>

    mutexHead->wait();
    8000167c:	0284b503          	ld	a0,40(s1)
    80001680:	00004097          	auipc	ra,0x4
    80001684:	3e8080e7          	jalr	1000(ra) # 80005a68 <_ZN9Semaphore4waitEv>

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
    800016b4:	3e4080e7          	jalr	996(ra) # 80005a94 <_ZN9Semaphore6signalEv>

    spaceAvailable->signal();
    800016b8:	0184b503          	ld	a0,24(s1)
    800016bc:	00004097          	auipc	ra,0x4
    800016c0:	3d8080e7          	jalr	984(ra) # 80005a94 <_ZN9Semaphore6signalEv>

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
    80001704:	368080e7          	jalr	872(ra) # 80005a68 <_ZN9Semaphore4waitEv>
    mutexTail->wait();
    80001708:	0304b503          	ld	a0,48(s1)
    8000170c:	00004097          	auipc	ra,0x4
    80001710:	35c080e7          	jalr	860(ra) # 80005a68 <_ZN9Semaphore4waitEv>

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
    8000172c:	36c080e7          	jalr	876(ra) # 80005a94 <_ZN9Semaphore6signalEv>
    mutexHead->signal();
    80001730:	0284b503          	ld	a0,40(s1)
    80001734:	00004097          	auipc	ra,0x4
    80001738:	360080e7          	jalr	864(ra) # 80005a94 <_ZN9Semaphore6signalEv>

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
    80001788:	364080e7          	jalr	868(ra) # 80005ae8 <_ZN7Console4putcEc>
    printString("Buffer deleted!\n");
    8000178c:	00007517          	auipc	a0,0x7
    80001790:	89450513          	addi	a0,a0,-1900 # 80008020 <CONSOLE_STATUS+0x10>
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
    800017b8:	334080e7          	jalr	820(ra) # 80005ae8 <_ZN7Console4putcEc>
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
    800017e8:	304080e7          	jalr	772(ra) # 80005ae8 <_ZN7Console4putcEc>
    Console::putc('\n');
    800017ec:	00a00513          	li	a0,10
    800017f0:	00004097          	auipc	ra,0x4
    800017f4:	2f8080e7          	jalr	760(ra) # 80005ae8 <_ZN7Console4putcEc>
    mem_free(buffer);
    800017f8:	0084b503          	ld	a0,8(s1)
    800017fc:	00004097          	auipc	ra,0x4
    80001800:	cf4080e7          	jalr	-780(ra) # 800054f0 <_Z8mem_freePv>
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
    800018a0:	00006517          	auipc	a0,0x6
    800018a4:	79850513          	addi	a0,a0,1944 # 80008038 <CONSOLE_STATUS+0x28>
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
    800018d0:	00006517          	auipc	a0,0x6
    800018d4:	78850513          	addi	a0,a0,1928 # 80008058 <CONSOLE_STATUS+0x48>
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
    80001900:	00006517          	auipc	a0,0x6
    80001904:	77850513          	addi	a0,a0,1912 # 80008078 <CONSOLE_STATUS+0x68>
    80001908:	00001097          	auipc	ra,0x1
    8000190c:	43c080e7          	jalr	1084(ra) # 80002d44 <_Z11printStringPKc>
    printInt(threadNum);
    80001910:	00000613          	li	a2,0
    80001914:	00a00593          	li	a1,10
    80001918:	00098513          	mv	a0,s3
    8000191c:	00001097          	auipc	ra,0x1
    80001920:	5d8080e7          	jalr	1496(ra) # 80002ef4 <_Z8printIntiii>
    printString(" i velicina bafera ");
    80001924:	00006517          	auipc	a0,0x6
    80001928:	76c50513          	addi	a0,a0,1900 # 80008090 <CONSOLE_STATUS+0x80>
    8000192c:	00001097          	auipc	ra,0x1
    80001930:	418080e7          	jalr	1048(ra) # 80002d44 <_Z11printStringPKc>
    printInt(n);
    80001934:	00000613          	li	a2,0
    80001938:	00a00593          	li	a1,10
    8000193c:	00048513          	mv	a0,s1
    80001940:	00001097          	auipc	ra,0x1
    80001944:	5b4080e7          	jalr	1460(ra) # 80002ef4 <_Z8printIntiii>
    printString(".\n");
    80001948:	00006517          	auipc	a0,0x6
    8000194c:	76050513          	addi	a0,a0,1888 # 800080a8 <CONSOLE_STATUS+0x98>
    80001950:	00001097          	auipc	ra,0x1
    80001954:	3f4080e7          	jalr	1012(ra) # 80002d44 <_Z11printStringPKc>
    if (threadNum > n) {
    80001958:	0334c463          	blt	s1,s3,80001980 <_Z20testConsumerProducerv+0x118>
    } else if (threadNum < 1) {
    8000195c:	03305c63          	blez	s3,80001994 <_Z20testConsumerProducerv+0x12c>
    BufferCPP *buffer = new BufferCPP(n);
    80001960:	03800513          	li	a0,56
    80001964:	00004097          	auipc	ra,0x4
    80001968:	ecc080e7          	jalr	-308(ra) # 80005830 <_Znwm>
    8000196c:	00050a93          	mv	s5,a0
    80001970:	00048593          	mv	a1,s1
    80001974:	00000097          	auipc	ra,0x0
    80001978:	afc080e7          	jalr	-1284(ra) # 80001470 <_ZN9BufferCPPC1Ei>
    8000197c:	0300006f          	j	800019ac <_Z20testConsumerProducerv+0x144>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80001980:	00006517          	auipc	a0,0x6
    80001984:	73050513          	addi	a0,a0,1840 # 800080b0 <CONSOLE_STATUS+0xa0>
    80001988:	00001097          	auipc	ra,0x1
    8000198c:	3bc080e7          	jalr	956(ra) # 80002d44 <_Z11printStringPKc>
        return;
    80001990:	0140006f          	j	800019a4 <_Z20testConsumerProducerv+0x13c>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80001994:	00006517          	auipc	a0,0x6
    80001998:	75c50513          	addi	a0,a0,1884 # 800080f0 <CONSOLE_STATUS+0xe0>
    8000199c:	00001097          	auipc	ra,0x1
    800019a0:	3a8080e7          	jalr	936(ra) # 80002d44 <_Z11printStringPKc>
        return;
    800019a4:	000c0113          	mv	sp,s8
    800019a8:	2140006f          	j	80001bbc <_Z20testConsumerProducerv+0x354>
    waitForAll = new Semaphore(0);
    800019ac:	01000513          	li	a0,16
    800019b0:	00004097          	auipc	ra,0x4
    800019b4:	e80080e7          	jalr	-384(ra) # 80005830 <_Znwm>
    800019b8:	00050913          	mv	s2,a0
    800019bc:	00000593          	li	a1,0
    800019c0:	00004097          	auipc	ra,0x4
    800019c4:	070080e7          	jalr	112(ra) # 80005a30 <_ZN9SemaphoreC1Ei>
    800019c8:	00009797          	auipc	a5,0x9
    800019cc:	c527b823          	sd	s2,-944(a5) # 8000a618 <_ZL10waitForAll>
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
    80001a28:	e0c080e7          	jalr	-500(ra) # 80005830 <_Znwm>
    80001a2c:	00050b93          	mv	s7,a0
    Consumer(thread_data *_td) : Thread(), td(_td) {}
    80001a30:	00004097          	auipc	ra,0x4
    80001a34:	f50080e7          	jalr	-176(ra) # 80005980 <_ZN6ThreadC1Ev>
    80001a38:	00006797          	auipc	a5,0x6
    80001a3c:	74878793          	addi	a5,a5,1864 # 80008180 <_ZTV8Consumer+0x10>
    80001a40:	00fbb023          	sd	a5,0(s7)
    80001a44:	029bb023          	sd	s1,32(s7)
    consumer->start();
    80001a48:	000b8513          	mv	a0,s7
    80001a4c:	00004097          	auipc	ra,0x4
    80001a50:	f6c080e7          	jalr	-148(ra) # 800059b8 <_ZN6Thread5startEv>
    threadData[0].id = 0;
    80001a54:	000b2023          	sw	zero,0(s6)
    threadData[0].buffer = buffer;
    80001a58:	015b3423          	sd	s5,8(s6)
    threadData[0].sem = waitForAll;
    80001a5c:	00009797          	auipc	a5,0x9
    80001a60:	bbc7b783          	ld	a5,-1092(a5) # 8000a618 <_ZL10waitForAll>
    80001a64:	00fb3823          	sd	a5,16(s6)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80001a68:	02800513          	li	a0,40
    80001a6c:	00004097          	auipc	ra,0x4
    80001a70:	dc4080e7          	jalr	-572(ra) # 80005830 <_Znwm>
    80001a74:	00050493          	mv	s1,a0
    ProducerKeyborad(thread_data *_td) : Thread(), td(_td) {}
    80001a78:	00004097          	auipc	ra,0x4
    80001a7c:	f08080e7          	jalr	-248(ra) # 80005980 <_ZN6ThreadC1Ev>
    80001a80:	00006797          	auipc	a5,0x6
    80001a84:	6b078793          	addi	a5,a5,1712 # 80008130 <_ZTV16ProducerKeyborad+0x10>
    80001a88:	00f4b023          	sd	a5,0(s1)
    80001a8c:	0364b023          	sd	s6,32(s1)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80001a90:	009a3023          	sd	s1,0(s4)
    producers[0]->start();
    80001a94:	00048513          	mv	a0,s1
    80001a98:	00004097          	auipc	ra,0x4
    80001a9c:	f20080e7          	jalr	-224(ra) # 800059b8 <_ZN6Thread5startEv>
    for (int i = 1; i < threadNum; i++) {
    80001aa0:	00100913          	li	s2,1
    80001aa4:	0300006f          	j	80001ad4 <_Z20testConsumerProducerv+0x26c>
    Producer(thread_data *_td) : Thread(), td(_td) {}
    80001aa8:	00006797          	auipc	a5,0x6
    80001aac:	6b078793          	addi	a5,a5,1712 # 80008158 <_ZTV8Producer+0x10>
    80001ab0:	00fcb023          	sd	a5,0(s9)
    80001ab4:	029cb023          	sd	s1,32(s9)
        producers[i] = new Producer(&threadData[i]);
    80001ab8:	00391793          	slli	a5,s2,0x3
    80001abc:	00fa07b3          	add	a5,s4,a5
    80001ac0:	0197b023          	sd	s9,0(a5)
        producers[i]->start();
    80001ac4:	000c8513          	mv	a0,s9
    80001ac8:	00004097          	auipc	ra,0x4
    80001acc:	ef0080e7          	jalr	-272(ra) # 800059b8 <_ZN6Thread5startEv>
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
    80001af0:	00009797          	auipc	a5,0x9
    80001af4:	b287b783          	ld	a5,-1240(a5) # 8000a618 <_ZL10waitForAll>
    80001af8:	00f4b823          	sd	a5,16(s1)
        producers[i] = new Producer(&threadData[i]);
    80001afc:	02800513          	li	a0,40
    80001b00:	00004097          	auipc	ra,0x4
    80001b04:	d30080e7          	jalr	-720(ra) # 80005830 <_Znwm>
    80001b08:	00050c93          	mv	s9,a0
    Producer(thread_data *_td) : Thread(), td(_td) {}
    80001b0c:	00004097          	auipc	ra,0x4
    80001b10:	e74080e7          	jalr	-396(ra) # 80005980 <_ZN6ThreadC1Ev>
    80001b14:	f95ff06f          	j	80001aa8 <_Z20testConsumerProducerv+0x240>
    Thread::dispatch();
    80001b18:	00004097          	auipc	ra,0x4
    80001b1c:	ed4080e7          	jalr	-300(ra) # 800059ec <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    80001b20:	00000493          	li	s1,0
    80001b24:	0180006f          	j	80001b3c <_Z20testConsumerProducerv+0x2d4>
        waitForAll->wait();
    80001b28:	00009517          	auipc	a0,0x9
    80001b2c:	af053503          	ld	a0,-1296(a0) # 8000a618 <_ZL10waitForAll>
    80001b30:	00004097          	auipc	ra,0x4
    80001b34:	f38080e7          	jalr	-200(ra) # 80005a68 <_ZN9Semaphore4waitEv>
    for (int i = 0; i <= threadNum; i++) {
    80001b38:	0014849b          	addiw	s1,s1,1
    80001b3c:	fe99d6e3          	bge	s3,s1,80001b28 <_Z20testConsumerProducerv+0x2c0>
    delete waitForAll;
    80001b40:	00009517          	auipc	a0,0x9
    80001b44:	ad853503          	ld	a0,-1320(a0) # 8000a618 <_ZL10waitForAll>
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
    80001bb4:	cd0080e7          	jalr	-816(ra) # 80005880 <_ZdlPv>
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
    80001c00:	c84080e7          	jalr	-892(ra) # 80005880 <_ZdlPv>
    80001c04:	00048513          	mv	a0,s1
    80001c08:	0000a097          	auipc	ra,0xa
    80001c0c:	ba0080e7          	jalr	-1120(ra) # 8000b7a8 <_Unwind_Resume>
    waitForAll = new Semaphore(0);
    80001c10:	00050493          	mv	s1,a0
    80001c14:	00090513          	mv	a0,s2
    80001c18:	00004097          	auipc	ra,0x4
    80001c1c:	c68080e7          	jalr	-920(ra) # 80005880 <_ZdlPv>
    80001c20:	00048513          	mv	a0,s1
    80001c24:	0000a097          	auipc	ra,0xa
    80001c28:	b84080e7          	jalr	-1148(ra) # 8000b7a8 <_Unwind_Resume>
    Thread *consumer = new Consumer(&threadData[threadNum]);
    80001c2c:	00050493          	mv	s1,a0
    80001c30:	000b8513          	mv	a0,s7
    80001c34:	00004097          	auipc	ra,0x4
    80001c38:	c4c080e7          	jalr	-948(ra) # 80005880 <_ZdlPv>
    80001c3c:	00048513          	mv	a0,s1
    80001c40:	0000a097          	auipc	ra,0xa
    80001c44:	b68080e7          	jalr	-1176(ra) # 8000b7a8 <_Unwind_Resume>
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80001c48:	00050913          	mv	s2,a0
    80001c4c:	00048513          	mv	a0,s1
    80001c50:	00004097          	auipc	ra,0x4
    80001c54:	c30080e7          	jalr	-976(ra) # 80005880 <_ZdlPv>
    80001c58:	00090513          	mv	a0,s2
    80001c5c:	0000a097          	auipc	ra,0xa
    80001c60:	b4c080e7          	jalr	-1204(ra) # 8000b7a8 <_Unwind_Resume>
        producers[i] = new Producer(&threadData[i]);
    80001c64:	00050493          	mv	s1,a0
    80001c68:	000c8513          	mv	a0,s9
    80001c6c:	00004097          	auipc	ra,0x4
    80001c70:	c14080e7          	jalr	-1004(ra) # 80005880 <_ZdlPv>
    80001c74:	00048513          	mv	a0,s1
    80001c78:	0000a097          	auipc	ra,0xa
    80001c7c:	b30080e7          	jalr	-1232(ra) # 8000b7a8 <_Unwind_Resume>

0000000080001c80 <_ZN8ConsumerD1Ev>:
class Consumer : public Thread {
    80001c80:	ff010113          	addi	sp,sp,-16
    80001c84:	00113423          	sd	ra,8(sp)
    80001c88:	00813023          	sd	s0,0(sp)
    80001c8c:	01010413          	addi	s0,sp,16
    80001c90:	00006797          	auipc	a5,0x6
    80001c94:	4f078793          	addi	a5,a5,1264 # 80008180 <_ZTV8Consumer+0x10>
    80001c98:	00f53023          	sd	a5,0(a0)
    80001c9c:	00004097          	auipc	ra,0x4
    80001ca0:	b0c080e7          	jalr	-1268(ra) # 800057a8 <_ZN6ThreadD1Ev>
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
    80001ccc:	00006797          	auipc	a5,0x6
    80001cd0:	4b478793          	addi	a5,a5,1204 # 80008180 <_ZTV8Consumer+0x10>
    80001cd4:	00f53023          	sd	a5,0(a0)
    80001cd8:	00004097          	auipc	ra,0x4
    80001cdc:	ad0080e7          	jalr	-1328(ra) # 800057a8 <_ZN6ThreadD1Ev>
    80001ce0:	00048513          	mv	a0,s1
    80001ce4:	00004097          	auipc	ra,0x4
    80001ce8:	b9c080e7          	jalr	-1124(ra) # 80005880 <_ZdlPv>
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
    80001d10:	00006797          	auipc	a5,0x6
    80001d14:	42078793          	addi	a5,a5,1056 # 80008130 <_ZTV16ProducerKeyborad+0x10>
    80001d18:	00f53023          	sd	a5,0(a0)
    80001d1c:	00004097          	auipc	ra,0x4
    80001d20:	a8c080e7          	jalr	-1396(ra) # 800057a8 <_ZN6ThreadD1Ev>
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
    80001d4c:	00006797          	auipc	a5,0x6
    80001d50:	3e478793          	addi	a5,a5,996 # 80008130 <_ZTV16ProducerKeyborad+0x10>
    80001d54:	00f53023          	sd	a5,0(a0)
    80001d58:	00004097          	auipc	ra,0x4
    80001d5c:	a50080e7          	jalr	-1456(ra) # 800057a8 <_ZN6ThreadD1Ev>
    80001d60:	00048513          	mv	a0,s1
    80001d64:	00004097          	auipc	ra,0x4
    80001d68:	b1c080e7          	jalr	-1252(ra) # 80005880 <_ZdlPv>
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
    80001d90:	00006797          	auipc	a5,0x6
    80001d94:	3c878793          	addi	a5,a5,968 # 80008158 <_ZTV8Producer+0x10>
    80001d98:	00f53023          	sd	a5,0(a0)
    80001d9c:	00004097          	auipc	ra,0x4
    80001da0:	a0c080e7          	jalr	-1524(ra) # 800057a8 <_ZN6ThreadD1Ev>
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
    80001dcc:	00006797          	auipc	a5,0x6
    80001dd0:	38c78793          	addi	a5,a5,908 # 80008158 <_ZTV8Producer+0x10>
    80001dd4:	00f53023          	sd	a5,0(a0)
    80001dd8:	00004097          	auipc	ra,0x4
    80001ddc:	9d0080e7          	jalr	-1584(ra) # 800057a8 <_ZN6ThreadD1Ev>
    80001de0:	00048513          	mv	a0,s1
    80001de4:	00004097          	auipc	ra,0x4
    80001de8:	a9c080e7          	jalr	-1380(ra) # 80005880 <_ZdlPv>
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
    80001e24:	00008797          	auipc	a5,0x8
    80001e28:	7ec7a783          	lw	a5,2028(a5) # 8000a610 <_ZL9threadEnd>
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
    80001e50:	c9c080e7          	jalr	-868(ra) # 80005ae8 <_ZN7Console4putcEc>
            if (i % 80 == 0) {
    80001e54:	05000793          	li	a5,80
    80001e58:	02f4e4bb          	remw	s1,s1,a5
    80001e5c:	fc0494e3          	bnez	s1,80001e24 <_ZN8Consumer3runEv+0x24>
                Console::putc('\n');
    80001e60:	00a00513          	li	a0,10
    80001e64:	00004097          	auipc	ra,0x4
    80001e68:	c84080e7          	jalr	-892(ra) # 80005ae8 <_ZN7Console4putcEc>
    80001e6c:	fb9ff06f          	j	80001e24 <_ZN8Consumer3runEv+0x24>
            int key = td->buffer->get();
    80001e70:	02093783          	ld	a5,32(s2)
    80001e74:	0087b503          	ld	a0,8(a5)
    80001e78:	fffff097          	auipc	ra,0xfffff
    80001e7c:	7dc080e7          	jalr	2012(ra) # 80001654 <_ZN9BufferCPP3getEv>
            Console::putc(key);
    80001e80:	0ff57513          	andi	a0,a0,255
    80001e84:	00004097          	auipc	ra,0x4
    80001e88:	c64080e7          	jalr	-924(ra) # 80005ae8 <_ZN7Console4putcEc>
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
    80001eac:	bec080e7          	jalr	-1044(ra) # 80005a94 <_ZN9Semaphore6signalEv>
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
    80001efc:	834080e7          	jalr	-1996(ra) # 8000572c <_Z4getcv>
    80001f00:	0005059b          	sext.w	a1,a0
    80001f04:	01b00793          	li	a5,27
    80001f08:	fef590e3          	bne	a1,a5,80001ee8 <_ZN16ProducerKeyborad3runEv+0x1c>
        threadEnd = 1;
    80001f0c:	00100793          	li	a5,1
    80001f10:	00008717          	auipc	a4,0x8
    80001f14:	70f72023          	sw	a5,1792(a4) # 8000a610 <_ZL9threadEnd>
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
    80001f38:	b60080e7          	jalr	-1184(ra) # 80005a94 <_ZN9Semaphore6signalEv>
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
    80001fac:	a6c080e7          	jalr	-1428(ra) # 80005a14 <_ZN6Thread5sleepEm>
        while (!threadEnd) {
    80001fb0:	00008797          	auipc	a5,0x8
    80001fb4:	6607a783          	lw	a5,1632(a5) # 8000a610 <_ZL9threadEnd>
    80001fb8:	fa078ee3          	beqz	a5,80001f74 <_ZN8Producer3runEv+0x24>
        td->sem->signal();
    80001fbc:	0204b783          	ld	a5,32(s1)
    80001fc0:	0107b503          	ld	a0,16(a5)
    80001fc4:	00004097          	auipc	ra,0x4
    80001fc8:	ad0080e7          	jalr	-1328(ra) # 80005a94 <_ZN9Semaphore6signalEv>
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
    8000200c:	00003097          	auipc	ra,0x3
    80002010:	720080e7          	jalr	1824(ra) # 8000572c <_Z4getcv>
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
    80002050:	9a0080e7          	jalr	-1632(ra) # 800059ec <_ZN6Thread8dispatchEv>
    80002054:	fb9ff06f          	j	8000200c <_ZN16ProducerKeyboard16producerKeyboardEPv+0x28>
        }
    }

    threadEnd = 1;
    80002058:	00100793          	li	a5,1
    8000205c:	00008717          	auipc	a4,0x8
    80002060:	5cf72223          	sw	a5,1476(a4) # 8000a620 <_ZL9threadEnd>
    td->buffer->put('!');
    80002064:	0209b783          	ld	a5,32(s3)
    80002068:	02100593          	li	a1,33
    8000206c:	0087b503          	ld	a0,8(a5)
    80002070:	fffff097          	auipc	ra,0xfffff
    80002074:	554080e7          	jalr	1364(ra) # 800015c4 <_ZN9BufferCPP3putEi>

    data->wait->signal();
    80002078:	0104b503          	ld	a0,16(s1)
    8000207c:	00004097          	auipc	ra,0x4
    80002080:	a18080e7          	jalr	-1512(ra) # 80005a94 <_ZN9Semaphore6signalEv>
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
    800020c0:	00008797          	auipc	a5,0x8
    800020c4:	5607a783          	lw	a5,1376(a5) # 8000a620 <_ZL9threadEnd>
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
    80002104:	8ec080e7          	jalr	-1812(ra) # 800059ec <_ZN6Thread8dispatchEv>
    80002108:	fb9ff06f          	j	800020c0 <_ZN12ProducerSync8producerEPv+0x20>
        }
    }

    data->wait->signal();
    8000210c:	0104b503          	ld	a0,16(s1)
    80002110:	00004097          	auipc	ra,0x4
    80002114:	984080e7          	jalr	-1660(ra) # 80005a94 <_ZN9Semaphore6signalEv>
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
    8000215c:	00008797          	auipc	a5,0x8
    80002160:	4c47a783          	lw	a5,1220(a5) # 8000a620 <_ZL9threadEnd>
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
    80002180:	00003097          	auipc	ra,0x3
    80002184:	5d8080e7          	jalr	1496(ra) # 80005758 <_Z4putcc>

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
    800021ac:	00003097          	auipc	ra,0x3
    800021b0:	5ac080e7          	jalr	1452(ra) # 80005758 <_Z4putcc>
    800021b4:	fa9ff06f          	j	8000215c <_ZN12ConsumerSync8consumerEPv+0x2c>
            Thread::dispatch();
    800021b8:	00004097          	auipc	ra,0x4
    800021bc:	834080e7          	jalr	-1996(ra) # 800059ec <_ZN6Thread8dispatchEv>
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
    800021dc:	910080e7          	jalr	-1776(ra) # 80005ae8 <_ZN7Console4putcEc>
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
    800021fc:	89c080e7          	jalr	-1892(ra) # 80005a94 <_ZN9Semaphore6signalEv>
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
    80002258:	00006517          	auipc	a0,0x6
    8000225c:	de050513          	addi	a0,a0,-544 # 80008038 <CONSOLE_STATUS+0x28>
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
    80002288:	00006517          	auipc	a0,0x6
    8000228c:	dd050513          	addi	a0,a0,-560 # 80008058 <CONSOLE_STATUS+0x48>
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
    800022b8:	00006517          	auipc	a0,0x6
    800022bc:	dc050513          	addi	a0,a0,-576 # 80008078 <CONSOLE_STATUS+0x68>
    800022c0:	00001097          	auipc	ra,0x1
    800022c4:	a84080e7          	jalr	-1404(ra) # 80002d44 <_Z11printStringPKc>
    800022c8:	00000613          	li	a2,0
    800022cc:	00a00593          	li	a1,10
    800022d0:	00090513          	mv	a0,s2
    800022d4:	00001097          	auipc	ra,0x1
    800022d8:	c20080e7          	jalr	-992(ra) # 80002ef4 <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    800022dc:	00006517          	auipc	a0,0x6
    800022e0:	db450513          	addi	a0,a0,-588 # 80008090 <CONSOLE_STATUS+0x80>
    800022e4:	00001097          	auipc	ra,0x1
    800022e8:	a60080e7          	jalr	-1440(ra) # 80002d44 <_Z11printStringPKc>
    800022ec:	00000613          	li	a2,0
    800022f0:	00a00593          	li	a1,10
    800022f4:	00048513          	mv	a0,s1
    800022f8:	00001097          	auipc	ra,0x1
    800022fc:	bfc080e7          	jalr	-1028(ra) # 80002ef4 <_Z8printIntiii>
    printString(".\n");
    80002300:	00006517          	auipc	a0,0x6
    80002304:	da850513          	addi	a0,a0,-600 # 800080a8 <CONSOLE_STATUS+0x98>
    80002308:	00001097          	auipc	ra,0x1
    8000230c:	a3c080e7          	jalr	-1476(ra) # 80002d44 <_Z11printStringPKc>
    if(threadNum > n) {
    80002310:	0324c463          	blt	s1,s2,80002338 <_Z29producerConsumer_CPP_Sync_APIv+0x118>
    } else if (threadNum < 1) {
    80002314:	03205c63          	blez	s2,8000234c <_Z29producerConsumer_CPP_Sync_APIv+0x12c>
    BufferCPP *buffer = new BufferCPP(n);
    80002318:	03800513          	li	a0,56
    8000231c:	00003097          	auipc	ra,0x3
    80002320:	514080e7          	jalr	1300(ra) # 80005830 <_Znwm>
    80002324:	00050a93          	mv	s5,a0
    80002328:	00048593          	mv	a1,s1
    8000232c:	fffff097          	auipc	ra,0xfffff
    80002330:	144080e7          	jalr	324(ra) # 80001470 <_ZN9BufferCPPC1Ei>
    80002334:	0300006f          	j	80002364 <_Z29producerConsumer_CPP_Sync_APIv+0x144>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80002338:	00006517          	auipc	a0,0x6
    8000233c:	d7850513          	addi	a0,a0,-648 # 800080b0 <CONSOLE_STATUS+0xa0>
    80002340:	00001097          	auipc	ra,0x1
    80002344:	a04080e7          	jalr	-1532(ra) # 80002d44 <_Z11printStringPKc>
        return;
    80002348:	0140006f          	j	8000235c <_Z29producerConsumer_CPP_Sync_APIv+0x13c>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    8000234c:	00006517          	auipc	a0,0x6
    80002350:	da450513          	addi	a0,a0,-604 # 800080f0 <CONSOLE_STATUS+0xe0>
    80002354:	00001097          	auipc	ra,0x1
    80002358:	9f0080e7          	jalr	-1552(ra) # 80002d44 <_Z11printStringPKc>
        return;
    8000235c:	000b8113          	mv	sp,s7
    80002360:	2380006f          	j	80002598 <_Z29producerConsumer_CPP_Sync_APIv+0x378>
    waitForAll = new Semaphore(0);
    80002364:	01000513          	li	a0,16
    80002368:	00003097          	auipc	ra,0x3
    8000236c:	4c8080e7          	jalr	1224(ra) # 80005830 <_Znwm>
    80002370:	00050493          	mv	s1,a0
    80002374:	00000593          	li	a1,0
    80002378:	00003097          	auipc	ra,0x3
    8000237c:	6b8080e7          	jalr	1720(ra) # 80005a30 <_ZN9SemaphoreC1Ei>
    80002380:	00008797          	auipc	a5,0x8
    80002384:	2a97b423          	sd	s1,680(a5) # 8000a628 <_ZL10waitForAll>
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
    800023e0:	454080e7          	jalr	1108(ra) # 80005830 <_Znwm>
    800023e4:	00050b13          	mv	s6,a0
    800023e8:	012c0c33          	add	s8,s8,s2
    800023ec:	003c1c13          	slli	s8,s8,0x3
    800023f0:	018a0c33          	add	s8,s4,s8
    ConsumerSync(thread_data* _td):Thread(), td(_td) {}
    800023f4:	00003097          	auipc	ra,0x3
    800023f8:	58c080e7          	jalr	1420(ra) # 80005980 <_ZN6ThreadC1Ev>
    800023fc:	00006797          	auipc	a5,0x6
    80002400:	dfc78793          	addi	a5,a5,-516 # 800081f8 <_ZTV12ConsumerSync+0x10>
    80002404:	00fb3023          	sd	a5,0(s6)
    80002408:	038b3023          	sd	s8,32(s6)
    consumerThread->start();
    8000240c:	000b0513          	mv	a0,s6
    80002410:	00003097          	auipc	ra,0x3
    80002414:	5a8080e7          	jalr	1448(ra) # 800059b8 <_ZN6Thread5startEv>
    for (int i = 0; i < threadNum; i++) {
    80002418:	00000493          	li	s1,0
    8000241c:	0380006f          	j	80002454 <_Z29producerConsumer_CPP_Sync_APIv+0x234>
    ProducerSync(thread_data* _td):Thread(), td(_td) {}
    80002420:	00006797          	auipc	a5,0x6
    80002424:	db078793          	addi	a5,a5,-592 # 800081d0 <_ZTV12ProducerSync+0x10>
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
    80002448:	00003097          	auipc	ra,0x3
    8000244c:	570080e7          	jalr	1392(ra) # 800059b8 <_ZN6Thread5startEv>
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
    80002470:	00008717          	auipc	a4,0x8
    80002474:	1b873703          	ld	a4,440(a4) # 8000a628 <_ZL10waitForAll>
    80002478:	00e7b823          	sd	a4,16(a5)
        if(i>0) {
    8000247c:	02905863          	blez	s1,800024ac <_Z29producerConsumer_CPP_Sync_APIv+0x28c>
            threads[i] = new ProducerSync(data+i);
    80002480:	02800513          	li	a0,40
    80002484:	00003097          	auipc	ra,0x3
    80002488:	3ac080e7          	jalr	940(ra) # 80005830 <_Znwm>
    8000248c:	00050c93          	mv	s9,a0
    80002490:	00149c13          	slli	s8,s1,0x1
    80002494:	009c0c33          	add	s8,s8,s1
    80002498:	003c1c13          	slli	s8,s8,0x3
    8000249c:	018a0c33          	add	s8,s4,s8
    ProducerSync(thread_data* _td):Thread(), td(_td) {}
    800024a0:	00003097          	auipc	ra,0x3
    800024a4:	4e0080e7          	jalr	1248(ra) # 80005980 <_ZN6ThreadC1Ev>
    800024a8:	f79ff06f          	j	80002420 <_Z29producerConsumer_CPP_Sync_APIv+0x200>
            threads[i] = new ProducerKeyboard(data+i);
    800024ac:	02800513          	li	a0,40
    800024b0:	00003097          	auipc	ra,0x3
    800024b4:	380080e7          	jalr	896(ra) # 80005830 <_Znwm>
    800024b8:	00050c93          	mv	s9,a0
    800024bc:	00149c13          	slli	s8,s1,0x1
    800024c0:	009c0c33          	add	s8,s8,s1
    800024c4:	003c1c13          	slli	s8,s8,0x3
    800024c8:	018a0c33          	add	s8,s4,s8
    ProducerKeyboard(thread_data* _td):Thread(), td(_td) {}
    800024cc:	00003097          	auipc	ra,0x3
    800024d0:	4b4080e7          	jalr	1204(ra) # 80005980 <_ZN6ThreadC1Ev>
    800024d4:	00006797          	auipc	a5,0x6
    800024d8:	cd478793          	addi	a5,a5,-812 # 800081a8 <_ZTV16ProducerKeyboard+0x10>
    800024dc:	00fcb023          	sd	a5,0(s9)
    800024e0:	038cb023          	sd	s8,32(s9)
            threads[i] = new ProducerKeyboard(data+i);
    800024e4:	00349793          	slli	a5,s1,0x3
    800024e8:	00f987b3          	add	a5,s3,a5
    800024ec:	0197b023          	sd	s9,0(a5)
    800024f0:	f4dff06f          	j	8000243c <_Z29producerConsumer_CPP_Sync_APIv+0x21c>
    Thread::dispatch();
    800024f4:	00003097          	auipc	ra,0x3
    800024f8:	4f8080e7          	jalr	1272(ra) # 800059ec <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    800024fc:	00000493          	li	s1,0
    80002500:	0180006f          	j	80002518 <_Z29producerConsumer_CPP_Sync_APIv+0x2f8>
        waitForAll->wait();
    80002504:	00008517          	auipc	a0,0x8
    80002508:	12453503          	ld	a0,292(a0) # 8000a628 <_ZL10waitForAll>
    8000250c:	00003097          	auipc	ra,0x3
    80002510:	55c080e7          	jalr	1372(ra) # 80005a68 <_ZN9Semaphore4waitEv>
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
    80002560:	00008517          	auipc	a0,0x8
    80002564:	0c853503          	ld	a0,200(a0) # 8000a628 <_ZL10waitForAll>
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
    80002590:	2f4080e7          	jalr	756(ra) # 80005880 <_ZdlPv>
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
    800025dc:	2a8080e7          	jalr	680(ra) # 80005880 <_ZdlPv>
    800025e0:	00048513          	mv	a0,s1
    800025e4:	00009097          	auipc	ra,0x9
    800025e8:	1c4080e7          	jalr	452(ra) # 8000b7a8 <_Unwind_Resume>
    waitForAll = new Semaphore(0);
    800025ec:	00050913          	mv	s2,a0
    800025f0:	00048513          	mv	a0,s1
    800025f4:	00003097          	auipc	ra,0x3
    800025f8:	28c080e7          	jalr	652(ra) # 80005880 <_ZdlPv>
    800025fc:	00090513          	mv	a0,s2
    80002600:	00009097          	auipc	ra,0x9
    80002604:	1a8080e7          	jalr	424(ra) # 8000b7a8 <_Unwind_Resume>
    consumerThread = new ConsumerSync(data+threadNum);
    80002608:	00050493          	mv	s1,a0
    8000260c:	000b0513          	mv	a0,s6
    80002610:	00003097          	auipc	ra,0x3
    80002614:	270080e7          	jalr	624(ra) # 80005880 <_ZdlPv>
    80002618:	00048513          	mv	a0,s1
    8000261c:	00009097          	auipc	ra,0x9
    80002620:	18c080e7          	jalr	396(ra) # 8000b7a8 <_Unwind_Resume>
            threads[i] = new ProducerSync(data+i);
    80002624:	00050493          	mv	s1,a0
    80002628:	000c8513          	mv	a0,s9
    8000262c:	00003097          	auipc	ra,0x3
    80002630:	254080e7          	jalr	596(ra) # 80005880 <_ZdlPv>
    80002634:	00048513          	mv	a0,s1
    80002638:	00009097          	auipc	ra,0x9
    8000263c:	170080e7          	jalr	368(ra) # 8000b7a8 <_Unwind_Resume>
            threads[i] = new ProducerKeyboard(data+i);
    80002640:	00050493          	mv	s1,a0
    80002644:	000c8513          	mv	a0,s9
    80002648:	00003097          	auipc	ra,0x3
    8000264c:	238080e7          	jalr	568(ra) # 80005880 <_ZdlPv>
    80002650:	00048513          	mv	a0,s1
    80002654:	00009097          	auipc	ra,0x9
    80002658:	154080e7          	jalr	340(ra) # 8000b7a8 <_Unwind_Resume>

000000008000265c <_ZN12ConsumerSyncD1Ev>:
class ConsumerSync:public Thread {
    8000265c:	ff010113          	addi	sp,sp,-16
    80002660:	00113423          	sd	ra,8(sp)
    80002664:	00813023          	sd	s0,0(sp)
    80002668:	01010413          	addi	s0,sp,16
    8000266c:	00006797          	auipc	a5,0x6
    80002670:	b8c78793          	addi	a5,a5,-1140 # 800081f8 <_ZTV12ConsumerSync+0x10>
    80002674:	00f53023          	sd	a5,0(a0)
    80002678:	00003097          	auipc	ra,0x3
    8000267c:	130080e7          	jalr	304(ra) # 800057a8 <_ZN6ThreadD1Ev>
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
    800026a8:	00006797          	auipc	a5,0x6
    800026ac:	b5078793          	addi	a5,a5,-1200 # 800081f8 <_ZTV12ConsumerSync+0x10>
    800026b0:	00f53023          	sd	a5,0(a0)
    800026b4:	00003097          	auipc	ra,0x3
    800026b8:	0f4080e7          	jalr	244(ra) # 800057a8 <_ZN6ThreadD1Ev>
    800026bc:	00048513          	mv	a0,s1
    800026c0:	00003097          	auipc	ra,0x3
    800026c4:	1c0080e7          	jalr	448(ra) # 80005880 <_ZdlPv>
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
    800026ec:	00006797          	auipc	a5,0x6
    800026f0:	ae478793          	addi	a5,a5,-1308 # 800081d0 <_ZTV12ProducerSync+0x10>
    800026f4:	00f53023          	sd	a5,0(a0)
    800026f8:	00003097          	auipc	ra,0x3
    800026fc:	0b0080e7          	jalr	176(ra) # 800057a8 <_ZN6ThreadD1Ev>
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
    80002728:	00006797          	auipc	a5,0x6
    8000272c:	aa878793          	addi	a5,a5,-1368 # 800081d0 <_ZTV12ProducerSync+0x10>
    80002730:	00f53023          	sd	a5,0(a0)
    80002734:	00003097          	auipc	ra,0x3
    80002738:	074080e7          	jalr	116(ra) # 800057a8 <_ZN6ThreadD1Ev>
    8000273c:	00048513          	mv	a0,s1
    80002740:	00003097          	auipc	ra,0x3
    80002744:	140080e7          	jalr	320(ra) # 80005880 <_ZdlPv>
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
    8000276c:	00006797          	auipc	a5,0x6
    80002770:	a3c78793          	addi	a5,a5,-1476 # 800081a8 <_ZTV16ProducerKeyboard+0x10>
    80002774:	00f53023          	sd	a5,0(a0)
    80002778:	00003097          	auipc	ra,0x3
    8000277c:	030080e7          	jalr	48(ra) # 800057a8 <_ZN6ThreadD1Ev>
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
    800027a8:	00006797          	auipc	a5,0x6
    800027ac:	a0078793          	addi	a5,a5,-1536 # 800081a8 <_ZTV16ProducerKeyboard+0x10>
    800027b0:	00f53023          	sd	a5,0(a0)
    800027b4:	00003097          	auipc	ra,0x3
    800027b8:	ff4080e7          	jalr	-12(ra) # 800057a8 <_ZN6ThreadD1Ev>
    800027bc:	00048513          	mv	a0,s1
    800027c0:	00003097          	auipc	ra,0x3
    800027c4:	0c0080e7          	jalr	192(ra) # 80005880 <_ZdlPv>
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
    80002884:	eac080e7          	jalr	-340(ra) # 8000572c <_Z4getcv>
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
    800028c4:	d68080e7          	jalr	-664(ra) # 80005628 <_Z15thread_dispatchv>
    800028c8:	fb9ff06f          	j	80002880 <_ZL16producerKeyboardPv+0x20>
        }
    }

    threadEnd = 1;
    800028cc:	00100793          	li	a5,1
    800028d0:	00008717          	auipc	a4,0x8
    800028d4:	d6f72023          	sw	a5,-672(a4) # 8000a630 <_ZL9threadEnd>
    data->buffer->put('!');
    800028d8:	02100593          	li	a1,33
    800028dc:	0084b503          	ld	a0,8(s1)
    800028e0:	fffff097          	auipc	ra,0xfffff
    800028e4:	90c080e7          	jalr	-1780(ra) # 800011ec <_ZN6Buffer3putEi>

    sem_signal(data->wait);
    800028e8:	0104b503          	ld	a0,16(s1)
    800028ec:	00003097          	auipc	ra,0x3
    800028f0:	df4080e7          	jalr	-524(ra) # 800056e0 <_Z10sem_signalP4_sem>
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
    8000292c:	00008797          	auipc	a5,0x8
    80002930:	d047a783          	lw	a5,-764(a5) # 8000a630 <_ZL9threadEnd>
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
    80002970:	cbc080e7          	jalr	-836(ra) # 80005628 <_Z15thread_dispatchv>
    80002974:	fb9ff06f          	j	8000292c <_ZL8producerPv+0x20>
        }
    }

    sem_signal(data->wait);
    80002978:	0104b503          	ld	a0,16(s1)
    8000297c:	00003097          	auipc	ra,0x3
    80002980:	d64080e7          	jalr	-668(ra) # 800056e0 <_Z10sem_signalP4_sem>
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
    800029c0:	00008797          	auipc	a5,0x8
    800029c4:	c707a783          	lw	a5,-912(a5) # 8000a630 <_ZL9threadEnd>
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
    800029e8:	d74080e7          	jalr	-652(ra) # 80005758 <_Z4putcc>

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
    80002a14:	d48080e7          	jalr	-696(ra) # 80005758 <_Z4putcc>
    80002a18:	fa9ff06f          	j	800029c0 <_ZL8consumerPv+0x24>
            thread_dispatch();
    80002a1c:	00003097          	auipc	ra,0x3
    80002a20:	c0c080e7          	jalr	-1012(ra) # 80005628 <_Z15thread_dispatchv>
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
    80002a3c:	d20080e7          	jalr	-736(ra) # 80005758 <_Z4putcc>
    while (data->buffer->getCnt() > 0) {
    80002a40:	00893503          	ld	a0,8(s2)
    80002a44:	fffff097          	auipc	ra,0xfffff
    80002a48:	8c4080e7          	jalr	-1852(ra) # 80001308 <_ZN6Buffer6getCntEv>
    80002a4c:	fca04ee3          	bgtz	a0,80002a28 <_ZL8consumerPv+0x8c>
    }

    sem_signal(data->wait);
    80002a50:	01093503          	ld	a0,16(s2)
    80002a54:	00003097          	auipc	ra,0x3
    80002a58:	c8c080e7          	jalr	-884(ra) # 800056e0 <_Z10sem_signalP4_sem>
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
    80002aa4:	00005517          	auipc	a0,0x5
    80002aa8:	59450513          	addi	a0,a0,1428 # 80008038 <CONSOLE_STATUS+0x28>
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
    80002ad4:	00005517          	auipc	a0,0x5
    80002ad8:	58450513          	addi	a0,a0,1412 # 80008058 <CONSOLE_STATUS+0x48>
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
    80002b04:	00005517          	auipc	a0,0x5
    80002b08:	57450513          	addi	a0,a0,1396 # 80008078 <CONSOLE_STATUS+0x68>
    80002b0c:	00000097          	auipc	ra,0x0
    80002b10:	238080e7          	jalr	568(ra) # 80002d44 <_Z11printStringPKc>
    80002b14:	00000613          	li	a2,0
    80002b18:	00a00593          	li	a1,10
    80002b1c:	00090513          	mv	a0,s2
    80002b20:	00000097          	auipc	ra,0x0
    80002b24:	3d4080e7          	jalr	980(ra) # 80002ef4 <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    80002b28:	00005517          	auipc	a0,0x5
    80002b2c:	56850513          	addi	a0,a0,1384 # 80008090 <CONSOLE_STATUS+0x80>
    80002b30:	00000097          	auipc	ra,0x0
    80002b34:	214080e7          	jalr	532(ra) # 80002d44 <_Z11printStringPKc>
    80002b38:	00000613          	li	a2,0
    80002b3c:	00a00593          	li	a1,10
    80002b40:	00048513          	mv	a0,s1
    80002b44:	00000097          	auipc	ra,0x0
    80002b48:	3b0080e7          	jalr	944(ra) # 80002ef4 <_Z8printIntiii>
    printString(".\n");
    80002b4c:	00005517          	auipc	a0,0x5
    80002b50:	55c50513          	addi	a0,a0,1372 # 800080a8 <CONSOLE_STATUS+0x98>
    80002b54:	00000097          	auipc	ra,0x0
    80002b58:	1f0080e7          	jalr	496(ra) # 80002d44 <_Z11printStringPKc>
    if(threadNum > n) {
    80002b5c:	0324c463          	blt	s1,s2,80002b84 <_Z22producerConsumer_C_APIv+0x10c>
    } else if (threadNum < 1) {
    80002b60:	03205c63          	blez	s2,80002b98 <_Z22producerConsumer_C_APIv+0x120>
    Buffer *buffer = new Buffer(n);
    80002b64:	03800513          	li	a0,56
    80002b68:	00003097          	auipc	ra,0x3
    80002b6c:	cc8080e7          	jalr	-824(ra) # 80005830 <_Znwm>
    80002b70:	00050a13          	mv	s4,a0
    80002b74:	00048593          	mv	a1,s1
    80002b78:	ffffe097          	auipc	ra,0xffffe
    80002b7c:	5d8080e7          	jalr	1496(ra) # 80001150 <_ZN6BufferC1Ei>
    80002b80:	0300006f          	j	80002bb0 <_Z22producerConsumer_C_APIv+0x138>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80002b84:	00005517          	auipc	a0,0x5
    80002b88:	52c50513          	addi	a0,a0,1324 # 800080b0 <CONSOLE_STATUS+0xa0>
    80002b8c:	00000097          	auipc	ra,0x0
    80002b90:	1b8080e7          	jalr	440(ra) # 80002d44 <_Z11printStringPKc>
        return;
    80002b94:	0140006f          	j	80002ba8 <_Z22producerConsumer_C_APIv+0x130>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80002b98:	00005517          	auipc	a0,0x5
    80002b9c:	55850513          	addi	a0,a0,1368 # 800080f0 <CONSOLE_STATUS+0xe0>
    80002ba0:	00000097          	auipc	ra,0x0
    80002ba4:	1a4080e7          	jalr	420(ra) # 80002d44 <_Z11printStringPKc>
        return;
    80002ba8:	000b0113          	mv	sp,s6
    80002bac:	1500006f          	j	80002cfc <_Z22producerConsumer_C_APIv+0x284>
    sem_open(&waitForAll, 0);
    80002bb0:	00000593          	li	a1,0
    80002bb4:	00008517          	auipc	a0,0x8
    80002bb8:	a8450513          	addi	a0,a0,-1404 # 8000a638 <_ZL10waitForAll>
    80002bbc:	00003097          	auipc	ra,0x3
    80002bc0:	a90080e7          	jalr	-1392(ra) # 8000564c <_Z8sem_openPP4_semj>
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
    80002c10:	00008717          	auipc	a4,0x8
    80002c14:	a2873703          	ld	a4,-1496(a4) # 8000a638 <_ZL10waitForAll>
    80002c18:	00e7b823          	sd	a4,16(a5)
    thread_create(&consumerThread, consumer, data + threadNum);
    80002c1c:	00078613          	mv	a2,a5
    80002c20:	00000597          	auipc	a1,0x0
    80002c24:	d7c58593          	addi	a1,a1,-644 # 8000299c <_ZL8consumerPv>
    80002c28:	f9840513          	addi	a0,s0,-104
    80002c2c:	00003097          	auipc	ra,0x3
    80002c30:	950080e7          	jalr	-1712(ra) # 8000557c <_Z13thread_createPP7_threadPFvPvES2_>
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
    80002c58:	928080e7          	jalr	-1752(ra) # 8000557c <_Z13thread_createPP7_threadPFvPvES2_>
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
    80002c7c:	00008717          	auipc	a4,0x8
    80002c80:	9bc73703          	ld	a4,-1604(a4) # 8000a638 <_ZL10waitForAll>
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
    80002ca8:	984080e7          	jalr	-1660(ra) # 80005628 <_Z15thread_dispatchv>
    for (int i = 0; i <= threadNum; i++) {
    80002cac:	00000493          	li	s1,0
    80002cb0:	0180006f          	j	80002cc8 <_Z22producerConsumer_C_APIv+0x250>
        sem_wait(waitForAll);
    80002cb4:	00008517          	auipc	a0,0x8
    80002cb8:	98453503          	ld	a0,-1660(a0) # 8000a638 <_ZL10waitForAll>
    80002cbc:	00003097          	auipc	ra,0x3
    80002cc0:	9f4080e7          	jalr	-1548(ra) # 800056b0 <_Z8sem_waitP4_sem>
    for (int i = 0; i <= threadNum; i++) {
    80002cc4:	0014849b          	addiw	s1,s1,1
    80002cc8:	fe9956e3          	bge	s2,s1,80002cb4 <_Z22producerConsumer_C_APIv+0x23c>
    sem_close(waitForAll);
    80002ccc:	00008517          	auipc	a0,0x8
    80002cd0:	96c53503          	ld	a0,-1684(a0) # 8000a638 <_ZL10waitForAll>
    80002cd4:	00003097          	auipc	ra,0x3
    80002cd8:	9ac080e7          	jalr	-1620(ra) # 80005680 <_Z9sem_closeP4_sem>
    delete buffer;
    80002cdc:	000a0e63          	beqz	s4,80002cf8 <_Z22producerConsumer_C_APIv+0x280>
    80002ce0:	000a0513          	mv	a0,s4
    80002ce4:	ffffe097          	auipc	ra,0xffffe
    80002ce8:	6ac080e7          	jalr	1708(ra) # 80001390 <_ZN6BufferD1Ev>
    80002cec:	000a0513          	mv	a0,s4
    80002cf0:	00003097          	auipc	ra,0x3
    80002cf4:	b90080e7          	jalr	-1136(ra) # 80005880 <_ZdlPv>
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
    80002d34:	b50080e7          	jalr	-1200(ra) # 80005880 <_ZdlPv>
    80002d38:	00048513          	mv	a0,s1
    80002d3c:	00009097          	auipc	ra,0x9
    80002d40:	a6c080e7          	jalr	-1428(ra) # 8000b7a8 <_Unwind_Resume>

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
    80002d64:	8c8080e7          	jalr	-1848(ra) # 80005628 <_Z15thread_dispatchv>
    80002d68:	00100613          	li	a2,1
    80002d6c:	00000593          	li	a1,0
    80002d70:	00008517          	auipc	a0,0x8
    80002d74:	8d050513          	addi	a0,a0,-1840 # 8000a640 <lockPrint>
    80002d78:	ffffe097          	auipc	ra,0xffffe
    80002d7c:	29c080e7          	jalr	668(ra) # 80001014 <copy_and_swap>
    80002d80:	fe0510e3          	bnez	a0,80002d60 <_Z11printStringPKc+0x1c>
    80002d84:	0100006f          	j	80002d94 <_Z11printStringPKc+0x50>
    while (*string != '\0')
    {
        putc(*string);
    80002d88:	00003097          	auipc	ra,0x3
    80002d8c:	9d0080e7          	jalr	-1584(ra) # 80005758 <_Z4putcc>
        string++;
    80002d90:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    80002d94:	0004c503          	lbu	a0,0(s1)
    80002d98:	fe0518e3          	bnez	a0,80002d88 <_Z11printStringPKc+0x44>
    }
    UNLOCK();
    80002d9c:	00000613          	li	a2,0
    80002da0:	00100593          	li	a1,1
    80002da4:	00008517          	auipc	a0,0x8
    80002da8:	89c50513          	addi	a0,a0,-1892 # 8000a640 <lockPrint>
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
    80002dfc:	00008517          	auipc	a0,0x8
    80002e00:	84450513          	addi	a0,a0,-1980 # 8000a640 <lockPrint>
    80002e04:	ffffe097          	auipc	ra,0xffffe
    80002e08:	210080e7          	jalr	528(ra) # 80001014 <copy_and_swap>
    80002e0c:	00050863          	beqz	a0,80002e1c <_Z9getStringPci+0x50>
    80002e10:	00003097          	auipc	ra,0x3
    80002e14:	818080e7          	jalr	-2024(ra) # 80005628 <_Z15thread_dispatchv>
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
    80002e30:	900080e7          	jalr	-1792(ra) # 8000572c <_Z4getcv>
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
    80002e6c:	00007517          	auipc	a0,0x7
    80002e70:	7d450513          	addi	a0,a0,2004 # 8000a640 <lockPrint>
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
    80002f20:	00002097          	auipc	ra,0x2
    80002f24:	708080e7          	jalr	1800(ra) # 80005628 <_Z15thread_dispatchv>
    80002f28:	00100613          	li	a2,1
    80002f2c:	00000593          	li	a1,0
    80002f30:	00007517          	auipc	a0,0x7
    80002f34:	71050513          	addi	a0,a0,1808 # 8000a640 <lockPrint>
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
    80002f70:	00007717          	auipc	a4,0x7
    80002f74:	39070713          	addi	a4,a4,912 # 8000a300 <digits>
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
    80002fcc:	00002097          	auipc	ra,0x2
    80002fd0:	78c080e7          	jalr	1932(ra) # 80005758 <_Z4putcc>
    while(--i >= 0)
    80002fd4:	fff4849b          	addiw	s1,s1,-1
    80002fd8:	fe04d4e3          	bgez	s1,80002fc0 <_Z8printIntiii+0xcc>

    UNLOCK();
    80002fdc:	00000613          	li	a2,0
    80002fe0:	00100593          	li	a1,1
    80002fe4:	00007517          	auipc	a0,0x7
    80002fe8:	65c50513          	addi	a0,a0,1628 # 8000a640 <lockPrint>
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
    8000307c:	00002097          	auipc	ra,0x2
    80003080:	5ac080e7          	jalr	1452(ra) # 80005628 <_Z15thread_dispatchv>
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
    800030a8:	00005517          	auipc	a0,0x5
    800030ac:	16850513          	addi	a0,a0,360 # 80008210 <_ZTV12ConsumerSync+0x28>
    800030b0:	00000097          	auipc	ra,0x0
    800030b4:	c94080e7          	jalr	-876(ra) # 80002d44 <_Z11printStringPKc>
    800030b8:	00000613          	li	a2,0
    800030bc:	00a00593          	li	a1,10
    800030c0:	00048513          	mv	a0,s1
    800030c4:	00000097          	auipc	ra,0x0
    800030c8:	e30080e7          	jalr	-464(ra) # 80002ef4 <_Z8printIntiii>
    800030cc:	00005517          	auipc	a0,0x5
    800030d0:	42c50513          	addi	a0,a0,1068 # 800084f8 <_ZTV7WorkerD+0x168>
    800030d4:	00000097          	auipc	ra,0x0
    800030d8:	c70080e7          	jalr	-912(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 13; i++) {
    800030dc:	0014849b          	addiw	s1,s1,1
    800030e0:	0ff4f493          	andi	s1,s1,255
    800030e4:	00c00793          	li	a5,12
    800030e8:	fc97f0e3          	bgeu	a5,s1,800030a8 <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    800030ec:	00005517          	auipc	a0,0x5
    800030f0:	12c50513          	addi	a0,a0,300 # 80008218 <_ZTV12ConsumerSync+0x30>
    800030f4:	00000097          	auipc	ra,0x0
    800030f8:	c50080e7          	jalr	-944(ra) # 80002d44 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    800030fc:	00500313          	li	t1,5
    thread_dispatch();
    80003100:	00002097          	auipc	ra,0x2
    80003104:	528080e7          	jalr	1320(ra) # 80005628 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    80003108:	01000513          	li	a0,16
    8000310c:	00000097          	auipc	ra,0x0
    80003110:	f08080e7          	jalr	-248(ra) # 80003014 <_ZL9fibonaccim>
    80003114:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80003118:	00005517          	auipc	a0,0x5
    8000311c:	11050513          	addi	a0,a0,272 # 80008228 <_ZTV12ConsumerSync+0x40>
    80003120:	00000097          	auipc	ra,0x0
    80003124:	c24080e7          	jalr	-988(ra) # 80002d44 <_Z11printStringPKc>
    80003128:	00000613          	li	a2,0
    8000312c:	00a00593          	li	a1,10
    80003130:	0009051b          	sext.w	a0,s2
    80003134:	00000097          	auipc	ra,0x0
    80003138:	dc0080e7          	jalr	-576(ra) # 80002ef4 <_Z8printIntiii>
    8000313c:	00005517          	auipc	a0,0x5
    80003140:	3bc50513          	addi	a0,a0,956 # 800084f8 <_ZTV7WorkerD+0x168>
    80003144:	00000097          	auipc	ra,0x0
    80003148:	c00080e7          	jalr	-1024(ra) # 80002d44 <_Z11printStringPKc>
    8000314c:	0400006f          	j	8000318c <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003150:	00005517          	auipc	a0,0x5
    80003154:	0c050513          	addi	a0,a0,192 # 80008210 <_ZTV12ConsumerSync+0x28>
    80003158:	00000097          	auipc	ra,0x0
    8000315c:	bec080e7          	jalr	-1044(ra) # 80002d44 <_Z11printStringPKc>
    80003160:	00000613          	li	a2,0
    80003164:	00a00593          	li	a1,10
    80003168:	00048513          	mv	a0,s1
    8000316c:	00000097          	auipc	ra,0x0
    80003170:	d88080e7          	jalr	-632(ra) # 80002ef4 <_Z8printIntiii>
    80003174:	00005517          	auipc	a0,0x5
    80003178:	38450513          	addi	a0,a0,900 # 800084f8 <_ZTV7WorkerD+0x168>
    8000317c:	00000097          	auipc	ra,0x0
    80003180:	bc8080e7          	jalr	-1080(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 16; i++) {
    80003184:	0014849b          	addiw	s1,s1,1
    80003188:	0ff4f493          	andi	s1,s1,255
    8000318c:	00f00793          	li	a5,15
    80003190:	fc97f0e3          	bgeu	a5,s1,80003150 <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    80003194:	00005517          	auipc	a0,0x5
    80003198:	0a450513          	addi	a0,a0,164 # 80008238 <_ZTV12ConsumerSync+0x50>
    8000319c:	00000097          	auipc	ra,0x0
    800031a0:	ba8080e7          	jalr	-1112(ra) # 80002d44 <_Z11printStringPKc>
    finishedD = true;
    800031a4:	00100793          	li	a5,1
    800031a8:	00007717          	auipc	a4,0x7
    800031ac:	4af70023          	sb	a5,1184(a4) # 8000a648 <_ZL9finishedD>
    thread_dispatch();
    800031b0:	00002097          	auipc	ra,0x2
    800031b4:	478080e7          	jalr	1144(ra) # 80005628 <_Z15thread_dispatchv>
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
    800031f0:	00005517          	auipc	a0,0x5
    800031f4:	05850513          	addi	a0,a0,88 # 80008248 <_ZTV12ConsumerSync+0x60>
    800031f8:	00000097          	auipc	ra,0x0
    800031fc:	b4c080e7          	jalr	-1204(ra) # 80002d44 <_Z11printStringPKc>
    80003200:	00000613          	li	a2,0
    80003204:	00a00593          	li	a1,10
    80003208:	00048513          	mv	a0,s1
    8000320c:	00000097          	auipc	ra,0x0
    80003210:	ce8080e7          	jalr	-792(ra) # 80002ef4 <_Z8printIntiii>
    80003214:	00005517          	auipc	a0,0x5
    80003218:	2e450513          	addi	a0,a0,740 # 800084f8 <_ZTV7WorkerD+0x168>
    8000321c:	00000097          	auipc	ra,0x0
    80003220:	b28080e7          	jalr	-1240(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 3; i++) {
    80003224:	0014849b          	addiw	s1,s1,1
    80003228:	0ff4f493          	andi	s1,s1,255
    8000322c:	00200793          	li	a5,2
    80003230:	fc97f0e3          	bgeu	a5,s1,800031f0 <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    80003234:	00005517          	auipc	a0,0x5
    80003238:	01c50513          	addi	a0,a0,28 # 80008250 <_ZTV12ConsumerSync+0x68>
    8000323c:	00000097          	auipc	ra,0x0
    80003240:	b08080e7          	jalr	-1272(ra) # 80002d44 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80003244:	00700313          	li	t1,7
    thread_dispatch();
    80003248:	00002097          	auipc	ra,0x2
    8000324c:	3e0080e7          	jalr	992(ra) # 80005628 <_Z15thread_dispatchv>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80003250:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    80003254:	00005517          	auipc	a0,0x5
    80003258:	00c50513          	addi	a0,a0,12 # 80008260 <_ZTV12ConsumerSync+0x78>
    8000325c:	00000097          	auipc	ra,0x0
    80003260:	ae8080e7          	jalr	-1304(ra) # 80002d44 <_Z11printStringPKc>
    80003264:	00000613          	li	a2,0
    80003268:	00a00593          	li	a1,10
    8000326c:	0009051b          	sext.w	a0,s2
    80003270:	00000097          	auipc	ra,0x0
    80003274:	c84080e7          	jalr	-892(ra) # 80002ef4 <_Z8printIntiii>
    80003278:	00005517          	auipc	a0,0x5
    8000327c:	28050513          	addi	a0,a0,640 # 800084f8 <_ZTV7WorkerD+0x168>
    80003280:	00000097          	auipc	ra,0x0
    80003284:	ac4080e7          	jalr	-1340(ra) # 80002d44 <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    80003288:	00c00513          	li	a0,12
    8000328c:	00000097          	auipc	ra,0x0
    80003290:	d88080e7          	jalr	-632(ra) # 80003014 <_ZL9fibonaccim>
    80003294:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80003298:	00005517          	auipc	a0,0x5
    8000329c:	fd050513          	addi	a0,a0,-48 # 80008268 <_ZTV12ConsumerSync+0x80>
    800032a0:	00000097          	auipc	ra,0x0
    800032a4:	aa4080e7          	jalr	-1372(ra) # 80002d44 <_Z11printStringPKc>
    800032a8:	00000613          	li	a2,0
    800032ac:	00a00593          	li	a1,10
    800032b0:	0009051b          	sext.w	a0,s2
    800032b4:	00000097          	auipc	ra,0x0
    800032b8:	c40080e7          	jalr	-960(ra) # 80002ef4 <_Z8printIntiii>
    800032bc:	00005517          	auipc	a0,0x5
    800032c0:	23c50513          	addi	a0,a0,572 # 800084f8 <_ZTV7WorkerD+0x168>
    800032c4:	00000097          	auipc	ra,0x0
    800032c8:	a80080e7          	jalr	-1408(ra) # 80002d44 <_Z11printStringPKc>
    800032cc:	0400006f          	j	8000330c <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    800032d0:	00005517          	auipc	a0,0x5
    800032d4:	f7850513          	addi	a0,a0,-136 # 80008248 <_ZTV12ConsumerSync+0x60>
    800032d8:	00000097          	auipc	ra,0x0
    800032dc:	a6c080e7          	jalr	-1428(ra) # 80002d44 <_Z11printStringPKc>
    800032e0:	00000613          	li	a2,0
    800032e4:	00a00593          	li	a1,10
    800032e8:	00048513          	mv	a0,s1
    800032ec:	00000097          	auipc	ra,0x0
    800032f0:	c08080e7          	jalr	-1016(ra) # 80002ef4 <_Z8printIntiii>
    800032f4:	00005517          	auipc	a0,0x5
    800032f8:	20450513          	addi	a0,a0,516 # 800084f8 <_ZTV7WorkerD+0x168>
    800032fc:	00000097          	auipc	ra,0x0
    80003300:	a48080e7          	jalr	-1464(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 6; i++) {
    80003304:	0014849b          	addiw	s1,s1,1
    80003308:	0ff4f493          	andi	s1,s1,255
    8000330c:	00500793          	li	a5,5
    80003310:	fc97f0e3          	bgeu	a5,s1,800032d0 <_ZL11workerBodyCPv+0x100>
    printString("A finished!\n");
    80003314:	00005517          	auipc	a0,0x5
    80003318:	f6450513          	addi	a0,a0,-156 # 80008278 <_ZTV12ConsumerSync+0x90>
    8000331c:	00000097          	auipc	ra,0x0
    80003320:	a28080e7          	jalr	-1496(ra) # 80002d44 <_Z11printStringPKc>
    finishedC = true;
    80003324:	00100793          	li	a5,1
    80003328:	00007717          	auipc	a4,0x7
    8000332c:	32f700a3          	sb	a5,801(a4) # 8000a649 <_ZL9finishedC>
    thread_dispatch();
    80003330:	00002097          	auipc	ra,0x2
    80003334:	2f8080e7          	jalr	760(ra) # 80005628 <_Z15thread_dispatchv>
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
    80003384:	2a8080e7          	jalr	680(ra) # 80005628 <_Z15thread_dispatchv>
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
    800033b4:	00005517          	auipc	a0,0x5
    800033b8:	ed450513          	addi	a0,a0,-300 # 80008288 <_ZTV12ConsumerSync+0xa0>
    800033bc:	00000097          	auipc	ra,0x0
    800033c0:	988080e7          	jalr	-1656(ra) # 80002d44 <_Z11printStringPKc>
    800033c4:	00000613          	li	a2,0
    800033c8:	00a00593          	li	a1,10
    800033cc:	0009051b          	sext.w	a0,s2
    800033d0:	00000097          	auipc	ra,0x0
    800033d4:	b24080e7          	jalr	-1244(ra) # 80002ef4 <_Z8printIntiii>
    800033d8:	00005517          	auipc	a0,0x5
    800033dc:	12050513          	addi	a0,a0,288 # 800084f8 <_ZTV7WorkerD+0x168>
    800033e0:	00000097          	auipc	ra,0x0
    800033e4:	964080e7          	jalr	-1692(ra) # 80002d44 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    800033e8:	00000493          	li	s1,0
    800033ec:	fa1ff06f          	j	8000338c <_ZL11workerBodyBPv+0x3c>
            asm volatile("csrr t6, sepc");
    800033f0:	14102ff3          	csrr	t6,sepc
    800033f4:	fb5ff06f          	j	800033a8 <_ZL11workerBodyBPv+0x58>
    printString("B finished!\n");
    800033f8:	00005517          	auipc	a0,0x5
    800033fc:	e9850513          	addi	a0,a0,-360 # 80008290 <_ZTV12ConsumerSync+0xa8>
    80003400:	00000097          	auipc	ra,0x0
    80003404:	944080e7          	jalr	-1724(ra) # 80002d44 <_Z11printStringPKc>
    finishedB = true;
    80003408:	00100793          	li	a5,1
    8000340c:	00007717          	auipc	a4,0x7
    80003410:	22f70f23          	sb	a5,574(a4) # 8000a64a <_ZL9finishedB>
    thread_dispatch();
    80003414:	00002097          	auipc	ra,0x2
    80003418:	214080e7          	jalr	532(ra) # 80005628 <_Z15thread_dispatchv>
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
    80003468:	1c4080e7          	jalr	452(ra) # 80005628 <_Z15thread_dispatchv>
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
    80003490:	00005517          	auipc	a0,0x5
    80003494:	e1050513          	addi	a0,a0,-496 # 800082a0 <_ZTV12ConsumerSync+0xb8>
    80003498:	00000097          	auipc	ra,0x0
    8000349c:	8ac080e7          	jalr	-1876(ra) # 80002d44 <_Z11printStringPKc>
    800034a0:	00000613          	li	a2,0
    800034a4:	00a00593          	li	a1,10
    800034a8:	0009051b          	sext.w	a0,s2
    800034ac:	00000097          	auipc	ra,0x0
    800034b0:	a48080e7          	jalr	-1464(ra) # 80002ef4 <_Z8printIntiii>
    800034b4:	00005517          	auipc	a0,0x5
    800034b8:	04450513          	addi	a0,a0,68 # 800084f8 <_ZTV7WorkerD+0x168>
    800034bc:	00000097          	auipc	ra,0x0
    800034c0:	888080e7          	jalr	-1912(ra) # 80002d44 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    800034c4:	00000493          	li	s1,0
    800034c8:	fa9ff06f          	j	80003470 <_ZL11workerBodyAPv+0x3c>
    printString("A finished!\n");
    800034cc:	00005517          	auipc	a0,0x5
    800034d0:	dac50513          	addi	a0,a0,-596 # 80008278 <_ZTV12ConsumerSync+0x90>
    800034d4:	00000097          	auipc	ra,0x0
    800034d8:	870080e7          	jalr	-1936(ra) # 80002d44 <_Z11printStringPKc>
    finishedA = true;
    800034dc:	00100793          	li	a5,1
    800034e0:	00007717          	auipc	a4,0x7
    800034e4:	16f705a3          	sb	a5,363(a4) # 8000a64b <_ZL9finishedA>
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
    80003524:	05c080e7          	jalr	92(ra) # 8000557c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadA created\n");
    80003528:	00005517          	auipc	a0,0x5
    8000352c:	d8050513          	addi	a0,a0,-640 # 800082a8 <_ZTV12ConsumerSync+0xc0>
    80003530:	00000097          	auipc	ra,0x0
    80003534:	814080e7          	jalr	-2028(ra) # 80002d44 <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    80003538:	00000613          	li	a2,0
    8000353c:	00000597          	auipc	a1,0x0
    80003540:	e1458593          	addi	a1,a1,-492 # 80003350 <_ZL11workerBodyBPv>
    80003544:	fd840513          	addi	a0,s0,-40
    80003548:	00002097          	auipc	ra,0x2
    8000354c:	034080e7          	jalr	52(ra) # 8000557c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadB created\n");
    80003550:	00005517          	auipc	a0,0x5
    80003554:	d7050513          	addi	a0,a0,-656 # 800082c0 <_ZTV12ConsumerSync+0xd8>
    80003558:	fffff097          	auipc	ra,0xfffff
    8000355c:	7ec080e7          	jalr	2028(ra) # 80002d44 <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    80003560:	00000613          	li	a2,0
    80003564:	00000597          	auipc	a1,0x0
    80003568:	c6c58593          	addi	a1,a1,-916 # 800031d0 <_ZL11workerBodyCPv>
    8000356c:	fe040513          	addi	a0,s0,-32
    80003570:	00002097          	auipc	ra,0x2
    80003574:	00c080e7          	jalr	12(ra) # 8000557c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadC created\n");
    80003578:	00005517          	auipc	a0,0x5
    8000357c:	d6050513          	addi	a0,a0,-672 # 800082d8 <_ZTV12ConsumerSync+0xf0>
    80003580:	fffff097          	auipc	ra,0xfffff
    80003584:	7c4080e7          	jalr	1988(ra) # 80002d44 <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    80003588:	00000613          	li	a2,0
    8000358c:	00000597          	auipc	a1,0x0
    80003590:	afc58593          	addi	a1,a1,-1284 # 80003088 <_ZL11workerBodyDPv>
    80003594:	fe840513          	addi	a0,s0,-24
    80003598:	00002097          	auipc	ra,0x2
    8000359c:	fe4080e7          	jalr	-28(ra) # 8000557c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadD created\n");
    800035a0:	00005517          	auipc	a0,0x5
    800035a4:	d5050513          	addi	a0,a0,-688 # 800082f0 <_ZTV12ConsumerSync+0x108>
    800035a8:	fffff097          	auipc	ra,0xfffff
    800035ac:	79c080e7          	jalr	1948(ra) # 80002d44 <_Z11printStringPKc>
    800035b0:	00c0006f          	j	800035bc <_Z16System_Mode_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    800035b4:	00002097          	auipc	ra,0x2
    800035b8:	074080e7          	jalr	116(ra) # 80005628 <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    800035bc:	00007797          	auipc	a5,0x7
    800035c0:	08f7c783          	lbu	a5,143(a5) # 8000a64b <_ZL9finishedA>
    800035c4:	fe0788e3          	beqz	a5,800035b4 <_Z16System_Mode_testv+0xb4>
    800035c8:	00007797          	auipc	a5,0x7
    800035cc:	0827c783          	lbu	a5,130(a5) # 8000a64a <_ZL9finishedB>
    800035d0:	fe0782e3          	beqz	a5,800035b4 <_Z16System_Mode_testv+0xb4>
    800035d4:	00007797          	auipc	a5,0x7
    800035d8:	0757c783          	lbu	a5,117(a5) # 8000a649 <_ZL9finishedC>
    800035dc:	fc078ce3          	beqz	a5,800035b4 <_Z16System_Mode_testv+0xb4>
    800035e0:	00007797          	auipc	a5,0x7
    800035e4:	0687c783          	lbu	a5,104(a5) # 8000a648 <_ZL9finishedD>
    800035e8:	fc0786e3          	beqz	a5,800035b4 <_Z16System_Mode_testv+0xb4>
    }

}
    800035ec:	02813083          	ld	ra,40(sp)
    800035f0:	02013403          	ld	s0,32(sp)
    800035f4:	03010113          	addi	sp,sp,48
    800035f8:	00008067          	ret

00000000800035fc <_ZL9sleepyRunPv>:

#include "printing.hpp"

static volatile bool finished[2];

static void sleepyRun(void *arg) {
    800035fc:	fe010113          	addi	sp,sp,-32
    80003600:	00113c23          	sd	ra,24(sp)
    80003604:	00813823          	sd	s0,16(sp)
    80003608:	00913423          	sd	s1,8(sp)
    8000360c:	01213023          	sd	s2,0(sp)
    80003610:	02010413          	addi	s0,sp,32
    time_t sleep_time = *((time_t *) arg);
    80003614:	00053903          	ld	s2,0(a0)
    int i = 6;
    80003618:	00600493          	li	s1,6
    8000361c:	0440006f          	j	80003660 <_ZL9sleepyRunPv+0x64>
    while (--i > 0) {

        printString("Hello ");
    80003620:	00005517          	auipc	a0,0x5
    80003624:	ce850513          	addi	a0,a0,-792 # 80008308 <_ZTV12ConsumerSync+0x120>
    80003628:	fffff097          	auipc	ra,0xfffff
    8000362c:	71c080e7          	jalr	1820(ra) # 80002d44 <_Z11printStringPKc>
        printInt(sleep_time);
    80003630:	00000613          	li	a2,0
    80003634:	00a00593          	li	a1,10
    80003638:	0009051b          	sext.w	a0,s2
    8000363c:	00000097          	auipc	ra,0x0
    80003640:	8b8080e7          	jalr	-1864(ra) # 80002ef4 <_Z8printIntiii>
        printString(" !\n");
    80003644:	00005517          	auipc	a0,0x5
    80003648:	ccc50513          	addi	a0,a0,-820 # 80008310 <_ZTV12ConsumerSync+0x128>
    8000364c:	fffff097          	auipc	ra,0xfffff
    80003650:	6f8080e7          	jalr	1784(ra) # 80002d44 <_Z11printStringPKc>
        time_sleep(sleep_time);
    80003654:	00090513          	mv	a0,s2
    80003658:	00002097          	auipc	ra,0x2
    8000365c:	0b8080e7          	jalr	184(ra) # 80005710 <_Z10time_sleepm>
    while (--i > 0) {
    80003660:	fff4849b          	addiw	s1,s1,-1
    80003664:	fa904ee3          	bgtz	s1,80003620 <_ZL9sleepyRunPv+0x24>
    }
    finished[sleep_time/10-1] = true;
    80003668:	00a00793          	li	a5,10
    8000366c:	02f95933          	divu	s2,s2,a5
    80003670:	fff90913          	addi	s2,s2,-1
    80003674:	00007797          	auipc	a5,0x7
    80003678:	fdc78793          	addi	a5,a5,-36 # 8000a650 <_ZL8finished>
    8000367c:	01278933          	add	s2,a5,s2
    80003680:	00100793          	li	a5,1
    80003684:	00f90023          	sb	a5,0(s2)
}
    80003688:	01813083          	ld	ra,24(sp)
    8000368c:	01013403          	ld	s0,16(sp)
    80003690:	00813483          	ld	s1,8(sp)
    80003694:	00013903          	ld	s2,0(sp)
    80003698:	02010113          	addi	sp,sp,32
    8000369c:	00008067          	ret

00000000800036a0 <_Z12testSleepingv>:

void testSleeping() {
    800036a0:	fc010113          	addi	sp,sp,-64
    800036a4:	02113c23          	sd	ra,56(sp)
    800036a8:	02813823          	sd	s0,48(sp)
    800036ac:	02913423          	sd	s1,40(sp)
    800036b0:	04010413          	addi	s0,sp,64
    const int sleepy_thread_count = 2;
    time_t sleep_times[sleepy_thread_count] = {10, 20};
    800036b4:	00a00793          	li	a5,10
    800036b8:	fcf43823          	sd	a5,-48(s0)
    800036bc:	01400793          	li	a5,20
    800036c0:	fcf43c23          	sd	a5,-40(s0)
    thread_t sleepyThread[sleepy_thread_count];

    for (int i = 0; i < sleepy_thread_count; i++) {
    800036c4:	00000493          	li	s1,0
    800036c8:	00100793          	li	a5,1
    800036cc:	0297c863          	blt	a5,s1,800036fc <_Z12testSleepingv+0x5c>
        thread_create(&sleepyThread[i], sleepyRun, sleep_times + i);
    800036d0:	00349513          	slli	a0,s1,0x3
    800036d4:	fd040793          	addi	a5,s0,-48
    800036d8:	00a78633          	add	a2,a5,a0
    800036dc:	00000597          	auipc	a1,0x0
    800036e0:	f2058593          	addi	a1,a1,-224 # 800035fc <_ZL9sleepyRunPv>
    800036e4:	fc040793          	addi	a5,s0,-64
    800036e8:	00a78533          	add	a0,a5,a0
    800036ec:	00002097          	auipc	ra,0x2
    800036f0:	e90080e7          	jalr	-368(ra) # 8000557c <_Z13thread_createPP7_threadPFvPvES2_>
    for (int i = 0; i < sleepy_thread_count; i++) {
    800036f4:	0014849b          	addiw	s1,s1,1
    800036f8:	fd1ff06f          	j	800036c8 <_Z12testSleepingv+0x28>
    }

    while (!(finished[0] && finished[1])) {}
    800036fc:	00007797          	auipc	a5,0x7
    80003700:	f547c783          	lbu	a5,-172(a5) # 8000a650 <_ZL8finished>
    80003704:	fe078ce3          	beqz	a5,800036fc <_Z12testSleepingv+0x5c>
    80003708:	00007797          	auipc	a5,0x7
    8000370c:	f497c783          	lbu	a5,-183(a5) # 8000a651 <_ZL8finished+0x1>
    80003710:	fe0786e3          	beqz	a5,800036fc <_Z12testSleepingv+0x5c>
}
    80003714:	03813083          	ld	ra,56(sp)
    80003718:	03013403          	ld	s0,48(sp)
    8000371c:	02813483          	ld	s1,40(sp)
    80003720:	04010113          	addi	sp,sp,64
    80003724:	00008067          	ret

0000000080003728 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80003728:	fe010113          	addi	sp,sp,-32
    8000372c:	00113c23          	sd	ra,24(sp)
    80003730:	00813823          	sd	s0,16(sp)
    80003734:	00913423          	sd	s1,8(sp)
    80003738:	01213023          	sd	s2,0(sp)
    8000373c:	02010413          	addi	s0,sp,32
    80003740:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80003744:	00100793          	li	a5,1
    80003748:	02a7f863          	bgeu	a5,a0,80003778 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    8000374c:	00a00793          	li	a5,10
    80003750:	02f577b3          	remu	a5,a0,a5
    80003754:	02078e63          	beqz	a5,80003790 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    80003758:	fff48513          	addi	a0,s1,-1
    8000375c:	00000097          	auipc	ra,0x0
    80003760:	fcc080e7          	jalr	-52(ra) # 80003728 <_ZL9fibonaccim>
    80003764:	00050913          	mv	s2,a0
    80003768:	ffe48513          	addi	a0,s1,-2
    8000376c:	00000097          	auipc	ra,0x0
    80003770:	fbc080e7          	jalr	-68(ra) # 80003728 <_ZL9fibonaccim>
    80003774:	00a90533          	add	a0,s2,a0
}
    80003778:	01813083          	ld	ra,24(sp)
    8000377c:	01013403          	ld	s0,16(sp)
    80003780:	00813483          	ld	s1,8(sp)
    80003784:	00013903          	ld	s2,0(sp)
    80003788:	02010113          	addi	sp,sp,32
    8000378c:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    80003790:	00002097          	auipc	ra,0x2
    80003794:	e98080e7          	jalr	-360(ra) # 80005628 <_Z15thread_dispatchv>
    80003798:	fc1ff06f          	j	80003758 <_ZL9fibonaccim+0x30>

000000008000379c <_ZN7WorkerA11workerBodyAEPv>:
    void run() override {
        workerBodyD(nullptr);
    }
};

void WorkerA::workerBodyA(void *arg) {
    8000379c:	fe010113          	addi	sp,sp,-32
    800037a0:	00113c23          	sd	ra,24(sp)
    800037a4:	00813823          	sd	s0,16(sp)
    800037a8:	00913423          	sd	s1,8(sp)
    800037ac:	01213023          	sd	s2,0(sp)
    800037b0:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    800037b4:	00000913          	li	s2,0
    800037b8:	0380006f          	j	800037f0 <_ZN7WorkerA11workerBodyAEPv+0x54>
        printString("A: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800037bc:	00170713          	addi	a4,a4,1
    800037c0:	000077b7          	lui	a5,0x7
    800037c4:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800037c8:	fee7fae3          	bgeu	a5,a4,800037bc <_ZN7WorkerA11workerBodyAEPv+0x20>
            thread_dispatch();
    800037cc:	00002097          	auipc	ra,0x2
    800037d0:	e5c080e7          	jalr	-420(ra) # 80005628 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    800037d4:	00148493          	addi	s1,s1,1
    800037d8:	000027b7          	lui	a5,0x2
    800037dc:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800037e0:	0097e663          	bltu	a5,s1,800037ec <_ZN7WorkerA11workerBodyAEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800037e4:	00000713          	li	a4,0
    800037e8:	fd9ff06f          	j	800037c0 <_ZN7WorkerA11workerBodyAEPv+0x24>
    for (uint64 i = 0; i < 10; i++) {
    800037ec:	00190913          	addi	s2,s2,1
    800037f0:	00900793          	li	a5,9
    800037f4:	0527e063          	bltu	a5,s2,80003834 <_ZN7WorkerA11workerBodyAEPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    800037f8:	00005517          	auipc	a0,0x5
    800037fc:	aa850513          	addi	a0,a0,-1368 # 800082a0 <_ZTV12ConsumerSync+0xb8>
    80003800:	fffff097          	auipc	ra,0xfffff
    80003804:	544080e7          	jalr	1348(ra) # 80002d44 <_Z11printStringPKc>
    80003808:	00000613          	li	a2,0
    8000380c:	00a00593          	li	a1,10
    80003810:	0009051b          	sext.w	a0,s2
    80003814:	fffff097          	auipc	ra,0xfffff
    80003818:	6e0080e7          	jalr	1760(ra) # 80002ef4 <_Z8printIntiii>
    8000381c:	00005517          	auipc	a0,0x5
    80003820:	cdc50513          	addi	a0,a0,-804 # 800084f8 <_ZTV7WorkerD+0x168>
    80003824:	fffff097          	auipc	ra,0xfffff
    80003828:	520080e7          	jalr	1312(ra) # 80002d44 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    8000382c:	00000493          	li	s1,0
    80003830:	fa9ff06f          	j	800037d8 <_ZN7WorkerA11workerBodyAEPv+0x3c>
        }
    }
    printString("A finished!\n");
    80003834:	00005517          	auipc	a0,0x5
    80003838:	a4450513          	addi	a0,a0,-1468 # 80008278 <_ZTV12ConsumerSync+0x90>
    8000383c:	fffff097          	auipc	ra,0xfffff
    80003840:	508080e7          	jalr	1288(ra) # 80002d44 <_Z11printStringPKc>
    finishedA = true;
    80003844:	00100793          	li	a5,1
    80003848:	00007717          	auipc	a4,0x7
    8000384c:	e0f706a3          	sb	a5,-499(a4) # 8000a655 <_ZL9finishedA>
}
    80003850:	01813083          	ld	ra,24(sp)
    80003854:	01013403          	ld	s0,16(sp)
    80003858:	00813483          	ld	s1,8(sp)
    8000385c:	00013903          	ld	s2,0(sp)
    80003860:	02010113          	addi	sp,sp,32
    80003864:	00008067          	ret

0000000080003868 <_ZN7WorkerB11workerBodyBEPv>:

void WorkerB::workerBodyB(void *arg) {
    80003868:	fe010113          	addi	sp,sp,-32
    8000386c:	00113c23          	sd	ra,24(sp)
    80003870:	00813823          	sd	s0,16(sp)
    80003874:	00913423          	sd	s1,8(sp)
    80003878:	01213023          	sd	s2,0(sp)
    8000387c:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80003880:	00000913          	li	s2,0
    80003884:	0380006f          	j	800038bc <_ZN7WorkerB11workerBodyBEPv+0x54>
        printString("B: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003888:	00170713          	addi	a4,a4,1
    8000388c:	000077b7          	lui	a5,0x7
    80003890:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80003894:	fee7fae3          	bgeu	a5,a4,80003888 <_ZN7WorkerB11workerBodyBEPv+0x20>
            thread_dispatch();
    80003898:	00002097          	auipc	ra,0x2
    8000389c:	d90080e7          	jalr	-624(ra) # 80005628 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    800038a0:	00148493          	addi	s1,s1,1
    800038a4:	000027b7          	lui	a5,0x2
    800038a8:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800038ac:	0097e663          	bltu	a5,s1,800038b8 <_ZN7WorkerB11workerBodyBEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800038b0:	00000713          	li	a4,0
    800038b4:	fd9ff06f          	j	8000388c <_ZN7WorkerB11workerBodyBEPv+0x24>
    for (uint64 i = 0; i < 16; i++) {
    800038b8:	00190913          	addi	s2,s2,1
    800038bc:	00f00793          	li	a5,15
    800038c0:	0527e063          	bltu	a5,s2,80003900 <_ZN7WorkerB11workerBodyBEPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    800038c4:	00005517          	auipc	a0,0x5
    800038c8:	9c450513          	addi	a0,a0,-1596 # 80008288 <_ZTV12ConsumerSync+0xa0>
    800038cc:	fffff097          	auipc	ra,0xfffff
    800038d0:	478080e7          	jalr	1144(ra) # 80002d44 <_Z11printStringPKc>
    800038d4:	00000613          	li	a2,0
    800038d8:	00a00593          	li	a1,10
    800038dc:	0009051b          	sext.w	a0,s2
    800038e0:	fffff097          	auipc	ra,0xfffff
    800038e4:	614080e7          	jalr	1556(ra) # 80002ef4 <_Z8printIntiii>
    800038e8:	00005517          	auipc	a0,0x5
    800038ec:	c1050513          	addi	a0,a0,-1008 # 800084f8 <_ZTV7WorkerD+0x168>
    800038f0:	fffff097          	auipc	ra,0xfffff
    800038f4:	454080e7          	jalr	1108(ra) # 80002d44 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    800038f8:	00000493          	li	s1,0
    800038fc:	fa9ff06f          	j	800038a4 <_ZN7WorkerB11workerBodyBEPv+0x3c>
        }
    }
    printString("B finished!\n");
    80003900:	00005517          	auipc	a0,0x5
    80003904:	99050513          	addi	a0,a0,-1648 # 80008290 <_ZTV12ConsumerSync+0xa8>
    80003908:	fffff097          	auipc	ra,0xfffff
    8000390c:	43c080e7          	jalr	1084(ra) # 80002d44 <_Z11printStringPKc>
    finishedB = true;
    80003910:	00100793          	li	a5,1
    80003914:	00007717          	auipc	a4,0x7
    80003918:	d4f70023          	sb	a5,-704(a4) # 8000a654 <_ZL9finishedB>
    thread_dispatch();
    8000391c:	00002097          	auipc	ra,0x2
    80003920:	d0c080e7          	jalr	-756(ra) # 80005628 <_Z15thread_dispatchv>
}
    80003924:	01813083          	ld	ra,24(sp)
    80003928:	01013403          	ld	s0,16(sp)
    8000392c:	00813483          	ld	s1,8(sp)
    80003930:	00013903          	ld	s2,0(sp)
    80003934:	02010113          	addi	sp,sp,32
    80003938:	00008067          	ret

000000008000393c <_ZN7WorkerC11workerBodyCEPv>:

void WorkerC::workerBodyC(void *arg) {
    8000393c:	fe010113          	addi	sp,sp,-32
    80003940:	00113c23          	sd	ra,24(sp)
    80003944:	00813823          	sd	s0,16(sp)
    80003948:	00913423          	sd	s1,8(sp)
    8000394c:	01213023          	sd	s2,0(sp)
    80003950:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80003954:	00000493          	li	s1,0
    80003958:	0400006f          	j	80003998 <_ZN7WorkerC11workerBodyCEPv+0x5c>
    for (; i < 3; i++) {
        printString("C: i="); printInt(i); printString("\n");
    8000395c:	00005517          	auipc	a0,0x5
    80003960:	8ec50513          	addi	a0,a0,-1812 # 80008248 <_ZTV12ConsumerSync+0x60>
    80003964:	fffff097          	auipc	ra,0xfffff
    80003968:	3e0080e7          	jalr	992(ra) # 80002d44 <_Z11printStringPKc>
    8000396c:	00000613          	li	a2,0
    80003970:	00a00593          	li	a1,10
    80003974:	00048513          	mv	a0,s1
    80003978:	fffff097          	auipc	ra,0xfffff
    8000397c:	57c080e7          	jalr	1404(ra) # 80002ef4 <_Z8printIntiii>
    80003980:	00005517          	auipc	a0,0x5
    80003984:	b7850513          	addi	a0,a0,-1160 # 800084f8 <_ZTV7WorkerD+0x168>
    80003988:	fffff097          	auipc	ra,0xfffff
    8000398c:	3bc080e7          	jalr	956(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 3; i++) {
    80003990:	0014849b          	addiw	s1,s1,1
    80003994:	0ff4f493          	andi	s1,s1,255
    80003998:	00200793          	li	a5,2
    8000399c:	fc97f0e3          	bgeu	a5,s1,8000395c <_ZN7WorkerC11workerBodyCEPv+0x20>
    }

    printString("C: dispatch\n");
    800039a0:	00005517          	auipc	a0,0x5
    800039a4:	8b050513          	addi	a0,a0,-1872 # 80008250 <_ZTV12ConsumerSync+0x68>
    800039a8:	fffff097          	auipc	ra,0xfffff
    800039ac:	39c080e7          	jalr	924(ra) # 80002d44 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    800039b0:	00700313          	li	t1,7
    thread_dispatch();
    800039b4:	00002097          	auipc	ra,0x2
    800039b8:	c74080e7          	jalr	-908(ra) # 80005628 <_Z15thread_dispatchv>

    uint64 t1 = 0;
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    800039bc:	00030913          	mv	s2,t1

    printString("C: t1="); printInt(t1); printString("\n");
    800039c0:	00005517          	auipc	a0,0x5
    800039c4:	8a050513          	addi	a0,a0,-1888 # 80008260 <_ZTV12ConsumerSync+0x78>
    800039c8:	fffff097          	auipc	ra,0xfffff
    800039cc:	37c080e7          	jalr	892(ra) # 80002d44 <_Z11printStringPKc>
    800039d0:	00000613          	li	a2,0
    800039d4:	00a00593          	li	a1,10
    800039d8:	0009051b          	sext.w	a0,s2
    800039dc:	fffff097          	auipc	ra,0xfffff
    800039e0:	518080e7          	jalr	1304(ra) # 80002ef4 <_Z8printIntiii>
    800039e4:	00005517          	auipc	a0,0x5
    800039e8:	b1450513          	addi	a0,a0,-1260 # 800084f8 <_ZTV7WorkerD+0x168>
    800039ec:	fffff097          	auipc	ra,0xfffff
    800039f0:	358080e7          	jalr	856(ra) # 80002d44 <_Z11printStringPKc>

    uint64 result = fibonacci(12);
    800039f4:	00c00513          	li	a0,12
    800039f8:	00000097          	auipc	ra,0x0
    800039fc:	d30080e7          	jalr	-720(ra) # 80003728 <_ZL9fibonaccim>
    80003a00:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80003a04:	00005517          	auipc	a0,0x5
    80003a08:	86450513          	addi	a0,a0,-1948 # 80008268 <_ZTV12ConsumerSync+0x80>
    80003a0c:	fffff097          	auipc	ra,0xfffff
    80003a10:	338080e7          	jalr	824(ra) # 80002d44 <_Z11printStringPKc>
    80003a14:	00000613          	li	a2,0
    80003a18:	00a00593          	li	a1,10
    80003a1c:	0009051b          	sext.w	a0,s2
    80003a20:	fffff097          	auipc	ra,0xfffff
    80003a24:	4d4080e7          	jalr	1236(ra) # 80002ef4 <_Z8printIntiii>
    80003a28:	00005517          	auipc	a0,0x5
    80003a2c:	ad050513          	addi	a0,a0,-1328 # 800084f8 <_ZTV7WorkerD+0x168>
    80003a30:	fffff097          	auipc	ra,0xfffff
    80003a34:	314080e7          	jalr	788(ra) # 80002d44 <_Z11printStringPKc>
    80003a38:	0400006f          	j	80003a78 <_ZN7WorkerC11workerBodyCEPv+0x13c>

    for (; i < 6; i++) {
        printString("C: i="); printInt(i); printString("\n");
    80003a3c:	00005517          	auipc	a0,0x5
    80003a40:	80c50513          	addi	a0,a0,-2036 # 80008248 <_ZTV12ConsumerSync+0x60>
    80003a44:	fffff097          	auipc	ra,0xfffff
    80003a48:	300080e7          	jalr	768(ra) # 80002d44 <_Z11printStringPKc>
    80003a4c:	00000613          	li	a2,0
    80003a50:	00a00593          	li	a1,10
    80003a54:	00048513          	mv	a0,s1
    80003a58:	fffff097          	auipc	ra,0xfffff
    80003a5c:	49c080e7          	jalr	1180(ra) # 80002ef4 <_Z8printIntiii>
    80003a60:	00005517          	auipc	a0,0x5
    80003a64:	a9850513          	addi	a0,a0,-1384 # 800084f8 <_ZTV7WorkerD+0x168>
    80003a68:	fffff097          	auipc	ra,0xfffff
    80003a6c:	2dc080e7          	jalr	732(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 6; i++) {
    80003a70:	0014849b          	addiw	s1,s1,1
    80003a74:	0ff4f493          	andi	s1,s1,255
    80003a78:	00500793          	li	a5,5
    80003a7c:	fc97f0e3          	bgeu	a5,s1,80003a3c <_ZN7WorkerC11workerBodyCEPv+0x100>
    }

    printString("A finished!\n");
    80003a80:	00004517          	auipc	a0,0x4
    80003a84:	7f850513          	addi	a0,a0,2040 # 80008278 <_ZTV12ConsumerSync+0x90>
    80003a88:	fffff097          	auipc	ra,0xfffff
    80003a8c:	2bc080e7          	jalr	700(ra) # 80002d44 <_Z11printStringPKc>
    finishedC = true;
    80003a90:	00100793          	li	a5,1
    80003a94:	00007717          	auipc	a4,0x7
    80003a98:	baf70fa3          	sb	a5,-1089(a4) # 8000a653 <_ZL9finishedC>
    thread_dispatch();
    80003a9c:	00002097          	auipc	ra,0x2
    80003aa0:	b8c080e7          	jalr	-1140(ra) # 80005628 <_Z15thread_dispatchv>
}
    80003aa4:	01813083          	ld	ra,24(sp)
    80003aa8:	01013403          	ld	s0,16(sp)
    80003aac:	00813483          	ld	s1,8(sp)
    80003ab0:	00013903          	ld	s2,0(sp)
    80003ab4:	02010113          	addi	sp,sp,32
    80003ab8:	00008067          	ret

0000000080003abc <_ZN7WorkerD11workerBodyDEPv>:

void WorkerD::workerBodyD(void* arg) {
    80003abc:	fe010113          	addi	sp,sp,-32
    80003ac0:	00113c23          	sd	ra,24(sp)
    80003ac4:	00813823          	sd	s0,16(sp)
    80003ac8:	00913423          	sd	s1,8(sp)
    80003acc:	01213023          	sd	s2,0(sp)
    80003ad0:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80003ad4:	00a00493          	li	s1,10
    80003ad8:	0400006f          	j	80003b18 <_ZN7WorkerD11workerBodyDEPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003adc:	00004517          	auipc	a0,0x4
    80003ae0:	73450513          	addi	a0,a0,1844 # 80008210 <_ZTV12ConsumerSync+0x28>
    80003ae4:	fffff097          	auipc	ra,0xfffff
    80003ae8:	260080e7          	jalr	608(ra) # 80002d44 <_Z11printStringPKc>
    80003aec:	00000613          	li	a2,0
    80003af0:	00a00593          	li	a1,10
    80003af4:	00048513          	mv	a0,s1
    80003af8:	fffff097          	auipc	ra,0xfffff
    80003afc:	3fc080e7          	jalr	1020(ra) # 80002ef4 <_Z8printIntiii>
    80003b00:	00005517          	auipc	a0,0x5
    80003b04:	9f850513          	addi	a0,a0,-1544 # 800084f8 <_ZTV7WorkerD+0x168>
    80003b08:	fffff097          	auipc	ra,0xfffff
    80003b0c:	23c080e7          	jalr	572(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 13; i++) {
    80003b10:	0014849b          	addiw	s1,s1,1
    80003b14:	0ff4f493          	andi	s1,s1,255
    80003b18:	00c00793          	li	a5,12
    80003b1c:	fc97f0e3          	bgeu	a5,s1,80003adc <_ZN7WorkerD11workerBodyDEPv+0x20>
    }

    printString("D: dispatch\n");
    80003b20:	00004517          	auipc	a0,0x4
    80003b24:	6f850513          	addi	a0,a0,1784 # 80008218 <_ZTV12ConsumerSync+0x30>
    80003b28:	fffff097          	auipc	ra,0xfffff
    80003b2c:	21c080e7          	jalr	540(ra) # 80002d44 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80003b30:	00500313          	li	t1,5
    thread_dispatch();
    80003b34:	00002097          	auipc	ra,0x2
    80003b38:	af4080e7          	jalr	-1292(ra) # 80005628 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    80003b3c:	01000513          	li	a0,16
    80003b40:	00000097          	auipc	ra,0x0
    80003b44:	be8080e7          	jalr	-1048(ra) # 80003728 <_ZL9fibonaccim>
    80003b48:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80003b4c:	00004517          	auipc	a0,0x4
    80003b50:	6dc50513          	addi	a0,a0,1756 # 80008228 <_ZTV12ConsumerSync+0x40>
    80003b54:	fffff097          	auipc	ra,0xfffff
    80003b58:	1f0080e7          	jalr	496(ra) # 80002d44 <_Z11printStringPKc>
    80003b5c:	00000613          	li	a2,0
    80003b60:	00a00593          	li	a1,10
    80003b64:	0009051b          	sext.w	a0,s2
    80003b68:	fffff097          	auipc	ra,0xfffff
    80003b6c:	38c080e7          	jalr	908(ra) # 80002ef4 <_Z8printIntiii>
    80003b70:	00005517          	auipc	a0,0x5
    80003b74:	98850513          	addi	a0,a0,-1656 # 800084f8 <_ZTV7WorkerD+0x168>
    80003b78:	fffff097          	auipc	ra,0xfffff
    80003b7c:	1cc080e7          	jalr	460(ra) # 80002d44 <_Z11printStringPKc>
    80003b80:	0400006f          	j	80003bc0 <_ZN7WorkerD11workerBodyDEPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003b84:	00004517          	auipc	a0,0x4
    80003b88:	68c50513          	addi	a0,a0,1676 # 80008210 <_ZTV12ConsumerSync+0x28>
    80003b8c:	fffff097          	auipc	ra,0xfffff
    80003b90:	1b8080e7          	jalr	440(ra) # 80002d44 <_Z11printStringPKc>
    80003b94:	00000613          	li	a2,0
    80003b98:	00a00593          	li	a1,10
    80003b9c:	00048513          	mv	a0,s1
    80003ba0:	fffff097          	auipc	ra,0xfffff
    80003ba4:	354080e7          	jalr	852(ra) # 80002ef4 <_Z8printIntiii>
    80003ba8:	00005517          	auipc	a0,0x5
    80003bac:	95050513          	addi	a0,a0,-1712 # 800084f8 <_ZTV7WorkerD+0x168>
    80003bb0:	fffff097          	auipc	ra,0xfffff
    80003bb4:	194080e7          	jalr	404(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 16; i++) {
    80003bb8:	0014849b          	addiw	s1,s1,1
    80003bbc:	0ff4f493          	andi	s1,s1,255
    80003bc0:	00f00793          	li	a5,15
    80003bc4:	fc97f0e3          	bgeu	a5,s1,80003b84 <_ZN7WorkerD11workerBodyDEPv+0xc8>
    }

    printString("D finished!\n");
    80003bc8:	00004517          	auipc	a0,0x4
    80003bcc:	67050513          	addi	a0,a0,1648 # 80008238 <_ZTV12ConsumerSync+0x50>
    80003bd0:	fffff097          	auipc	ra,0xfffff
    80003bd4:	174080e7          	jalr	372(ra) # 80002d44 <_Z11printStringPKc>
    finishedD = true;
    80003bd8:	00100793          	li	a5,1
    80003bdc:	00007717          	auipc	a4,0x7
    80003be0:	a6f70b23          	sb	a5,-1418(a4) # 8000a652 <_ZL9finishedD>
    thread_dispatch();
    80003be4:	00002097          	auipc	ra,0x2
    80003be8:	a44080e7          	jalr	-1468(ra) # 80005628 <_Z15thread_dispatchv>
}
    80003bec:	01813083          	ld	ra,24(sp)
    80003bf0:	01013403          	ld	s0,16(sp)
    80003bf4:	00813483          	ld	s1,8(sp)
    80003bf8:	00013903          	ld	s2,0(sp)
    80003bfc:	02010113          	addi	sp,sp,32
    80003c00:	00008067          	ret

0000000080003c04 <_Z20Threads_CPP_API_testv>:


void Threads_CPP_API_test() {
    80003c04:	fc010113          	addi	sp,sp,-64
    80003c08:	02113c23          	sd	ra,56(sp)
    80003c0c:	02813823          	sd	s0,48(sp)
    80003c10:	02913423          	sd	s1,40(sp)
    80003c14:	03213023          	sd	s2,32(sp)
    80003c18:	04010413          	addi	s0,sp,64
    Thread* threads[4];

    threads[0] = new WorkerA();
    80003c1c:	02000513          	li	a0,32
    80003c20:	00002097          	auipc	ra,0x2
    80003c24:	c10080e7          	jalr	-1008(ra) # 80005830 <_Znwm>
    80003c28:	00050493          	mv	s1,a0
    WorkerA():Thread() {}
    80003c2c:	00002097          	auipc	ra,0x2
    80003c30:	d54080e7          	jalr	-684(ra) # 80005980 <_ZN6ThreadC1Ev>
    80003c34:	00004797          	auipc	a5,0x4
    80003c38:	6f478793          	addi	a5,a5,1780 # 80008328 <_ZTV7WorkerA+0x10>
    80003c3c:	00f4b023          	sd	a5,0(s1)
    threads[0] = new WorkerA();
    80003c40:	fc943023          	sd	s1,-64(s0)
    printString("ThreadA created\n");
    80003c44:	00004517          	auipc	a0,0x4
    80003c48:	66450513          	addi	a0,a0,1636 # 800082a8 <_ZTV12ConsumerSync+0xc0>
    80003c4c:	fffff097          	auipc	ra,0xfffff
    80003c50:	0f8080e7          	jalr	248(ra) # 80002d44 <_Z11printStringPKc>

    threads[1] = new WorkerB();
    80003c54:	02000513          	li	a0,32
    80003c58:	00002097          	auipc	ra,0x2
    80003c5c:	bd8080e7          	jalr	-1064(ra) # 80005830 <_Znwm>
    80003c60:	00050493          	mv	s1,a0
    WorkerB():Thread() {}
    80003c64:	00002097          	auipc	ra,0x2
    80003c68:	d1c080e7          	jalr	-740(ra) # 80005980 <_ZN6ThreadC1Ev>
    80003c6c:	00004797          	auipc	a5,0x4
    80003c70:	6e478793          	addi	a5,a5,1764 # 80008350 <_ZTV7WorkerB+0x10>
    80003c74:	00f4b023          	sd	a5,0(s1)
    threads[1] = new WorkerB();
    80003c78:	fc943423          	sd	s1,-56(s0)
    printString("ThreadB created\n");
    80003c7c:	00004517          	auipc	a0,0x4
    80003c80:	64450513          	addi	a0,a0,1604 # 800082c0 <_ZTV12ConsumerSync+0xd8>
    80003c84:	fffff097          	auipc	ra,0xfffff
    80003c88:	0c0080e7          	jalr	192(ra) # 80002d44 <_Z11printStringPKc>

    threads[2] = new WorkerC();
    80003c8c:	02000513          	li	a0,32
    80003c90:	00002097          	auipc	ra,0x2
    80003c94:	ba0080e7          	jalr	-1120(ra) # 80005830 <_Znwm>
    80003c98:	00050493          	mv	s1,a0
    WorkerC():Thread() {}
    80003c9c:	00002097          	auipc	ra,0x2
    80003ca0:	ce4080e7          	jalr	-796(ra) # 80005980 <_ZN6ThreadC1Ev>
    80003ca4:	00004797          	auipc	a5,0x4
    80003ca8:	6d478793          	addi	a5,a5,1748 # 80008378 <_ZTV7WorkerC+0x10>
    80003cac:	00f4b023          	sd	a5,0(s1)
    threads[2] = new WorkerC();
    80003cb0:	fc943823          	sd	s1,-48(s0)
    printString("ThreadC created\n");
    80003cb4:	00004517          	auipc	a0,0x4
    80003cb8:	62450513          	addi	a0,a0,1572 # 800082d8 <_ZTV12ConsumerSync+0xf0>
    80003cbc:	fffff097          	auipc	ra,0xfffff
    80003cc0:	088080e7          	jalr	136(ra) # 80002d44 <_Z11printStringPKc>

    threads[3] = new WorkerD();
    80003cc4:	02000513          	li	a0,32
    80003cc8:	00002097          	auipc	ra,0x2
    80003ccc:	b68080e7          	jalr	-1176(ra) # 80005830 <_Znwm>
    80003cd0:	00050493          	mv	s1,a0
    WorkerD():Thread() {}
    80003cd4:	00002097          	auipc	ra,0x2
    80003cd8:	cac080e7          	jalr	-852(ra) # 80005980 <_ZN6ThreadC1Ev>
    80003cdc:	00004797          	auipc	a5,0x4
    80003ce0:	6c478793          	addi	a5,a5,1732 # 800083a0 <_ZTV7WorkerD+0x10>
    80003ce4:	00f4b023          	sd	a5,0(s1)
    threads[3] = new WorkerD();
    80003ce8:	fc943c23          	sd	s1,-40(s0)
    printString("ThreadD created\n");
    80003cec:	00004517          	auipc	a0,0x4
    80003cf0:	60450513          	addi	a0,a0,1540 # 800082f0 <_ZTV12ConsumerSync+0x108>
    80003cf4:	fffff097          	auipc	ra,0xfffff
    80003cf8:	050080e7          	jalr	80(ra) # 80002d44 <_Z11printStringPKc>

    for(int i=0; i<4; i++) {
    80003cfc:	00000493          	li	s1,0
    80003d00:	00300793          	li	a5,3
    80003d04:	0297c663          	blt	a5,s1,80003d30 <_Z20Threads_CPP_API_testv+0x12c>
        threads[i]->start();
    80003d08:	00349793          	slli	a5,s1,0x3
    80003d0c:	fe040713          	addi	a4,s0,-32
    80003d10:	00f707b3          	add	a5,a4,a5
    80003d14:	fe07b503          	ld	a0,-32(a5)
    80003d18:	00002097          	auipc	ra,0x2
    80003d1c:	ca0080e7          	jalr	-864(ra) # 800059b8 <_ZN6Thread5startEv>
    for(int i=0; i<4; i++) {
    80003d20:	0014849b          	addiw	s1,s1,1
    80003d24:	fddff06f          	j	80003d00 <_Z20Threads_CPP_API_testv+0xfc>
    }

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        Thread::dispatch();
    80003d28:	00002097          	auipc	ra,0x2
    80003d2c:	cc4080e7          	jalr	-828(ra) # 800059ec <_ZN6Thread8dispatchEv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80003d30:	00007797          	auipc	a5,0x7
    80003d34:	9257c783          	lbu	a5,-1755(a5) # 8000a655 <_ZL9finishedA>
    80003d38:	fe0788e3          	beqz	a5,80003d28 <_Z20Threads_CPP_API_testv+0x124>
    80003d3c:	00007797          	auipc	a5,0x7
    80003d40:	9187c783          	lbu	a5,-1768(a5) # 8000a654 <_ZL9finishedB>
    80003d44:	fe0782e3          	beqz	a5,80003d28 <_Z20Threads_CPP_API_testv+0x124>
    80003d48:	00007797          	auipc	a5,0x7
    80003d4c:	90b7c783          	lbu	a5,-1781(a5) # 8000a653 <_ZL9finishedC>
    80003d50:	fc078ce3          	beqz	a5,80003d28 <_Z20Threads_CPP_API_testv+0x124>
    80003d54:	00007797          	auipc	a5,0x7
    80003d58:	8fe7c783          	lbu	a5,-1794(a5) # 8000a652 <_ZL9finishedD>
    80003d5c:	fc0786e3          	beqz	a5,80003d28 <_Z20Threads_CPP_API_testv+0x124>
    80003d60:	fc040493          	addi	s1,s0,-64
    80003d64:	0080006f          	j	80003d6c <_Z20Threads_CPP_API_testv+0x168>
    }

    for (auto thread: threads) { delete thread; }
    80003d68:	00848493          	addi	s1,s1,8
    80003d6c:	fe040793          	addi	a5,s0,-32
    80003d70:	08f48663          	beq	s1,a5,80003dfc <_Z20Threads_CPP_API_testv+0x1f8>
    80003d74:	0004b503          	ld	a0,0(s1)
    80003d78:	fe0508e3          	beqz	a0,80003d68 <_Z20Threads_CPP_API_testv+0x164>
    80003d7c:	00053783          	ld	a5,0(a0)
    80003d80:	0107b783          	ld	a5,16(a5)
    80003d84:	000780e7          	jalr	a5
    80003d88:	fe1ff06f          	j	80003d68 <_Z20Threads_CPP_API_testv+0x164>
    threads[0] = new WorkerA();
    80003d8c:	00050913          	mv	s2,a0
    80003d90:	00048513          	mv	a0,s1
    80003d94:	00002097          	auipc	ra,0x2
    80003d98:	aec080e7          	jalr	-1300(ra) # 80005880 <_ZdlPv>
    80003d9c:	00090513          	mv	a0,s2
    80003da0:	00008097          	auipc	ra,0x8
    80003da4:	a08080e7          	jalr	-1528(ra) # 8000b7a8 <_Unwind_Resume>
    threads[1] = new WorkerB();
    80003da8:	00050913          	mv	s2,a0
    80003dac:	00048513          	mv	a0,s1
    80003db0:	00002097          	auipc	ra,0x2
    80003db4:	ad0080e7          	jalr	-1328(ra) # 80005880 <_ZdlPv>
    80003db8:	00090513          	mv	a0,s2
    80003dbc:	00008097          	auipc	ra,0x8
    80003dc0:	9ec080e7          	jalr	-1556(ra) # 8000b7a8 <_Unwind_Resume>
    threads[2] = new WorkerC();
    80003dc4:	00050913          	mv	s2,a0
    80003dc8:	00048513          	mv	a0,s1
    80003dcc:	00002097          	auipc	ra,0x2
    80003dd0:	ab4080e7          	jalr	-1356(ra) # 80005880 <_ZdlPv>
    80003dd4:	00090513          	mv	a0,s2
    80003dd8:	00008097          	auipc	ra,0x8
    80003ddc:	9d0080e7          	jalr	-1584(ra) # 8000b7a8 <_Unwind_Resume>
    threads[3] = new WorkerD();
    80003de0:	00050913          	mv	s2,a0
    80003de4:	00048513          	mv	a0,s1
    80003de8:	00002097          	auipc	ra,0x2
    80003dec:	a98080e7          	jalr	-1384(ra) # 80005880 <_ZdlPv>
    80003df0:	00090513          	mv	a0,s2
    80003df4:	00008097          	auipc	ra,0x8
    80003df8:	9b4080e7          	jalr	-1612(ra) # 8000b7a8 <_Unwind_Resume>
}
    80003dfc:	03813083          	ld	ra,56(sp)
    80003e00:	03013403          	ld	s0,48(sp)
    80003e04:	02813483          	ld	s1,40(sp)
    80003e08:	02013903          	ld	s2,32(sp)
    80003e0c:	04010113          	addi	sp,sp,64
    80003e10:	00008067          	ret

0000000080003e14 <_ZN7WorkerAD1Ev>:
class WorkerA: public Thread {
    80003e14:	ff010113          	addi	sp,sp,-16
    80003e18:	00113423          	sd	ra,8(sp)
    80003e1c:	00813023          	sd	s0,0(sp)
    80003e20:	01010413          	addi	s0,sp,16
    80003e24:	00004797          	auipc	a5,0x4
    80003e28:	50478793          	addi	a5,a5,1284 # 80008328 <_ZTV7WorkerA+0x10>
    80003e2c:	00f53023          	sd	a5,0(a0)
    80003e30:	00002097          	auipc	ra,0x2
    80003e34:	978080e7          	jalr	-1672(ra) # 800057a8 <_ZN6ThreadD1Ev>
    80003e38:	00813083          	ld	ra,8(sp)
    80003e3c:	00013403          	ld	s0,0(sp)
    80003e40:	01010113          	addi	sp,sp,16
    80003e44:	00008067          	ret

0000000080003e48 <_ZN7WorkerAD0Ev>:
    80003e48:	fe010113          	addi	sp,sp,-32
    80003e4c:	00113c23          	sd	ra,24(sp)
    80003e50:	00813823          	sd	s0,16(sp)
    80003e54:	00913423          	sd	s1,8(sp)
    80003e58:	02010413          	addi	s0,sp,32
    80003e5c:	00050493          	mv	s1,a0
    80003e60:	00004797          	auipc	a5,0x4
    80003e64:	4c878793          	addi	a5,a5,1224 # 80008328 <_ZTV7WorkerA+0x10>
    80003e68:	00f53023          	sd	a5,0(a0)
    80003e6c:	00002097          	auipc	ra,0x2
    80003e70:	93c080e7          	jalr	-1732(ra) # 800057a8 <_ZN6ThreadD1Ev>
    80003e74:	00048513          	mv	a0,s1
    80003e78:	00002097          	auipc	ra,0x2
    80003e7c:	a08080e7          	jalr	-1528(ra) # 80005880 <_ZdlPv>
    80003e80:	01813083          	ld	ra,24(sp)
    80003e84:	01013403          	ld	s0,16(sp)
    80003e88:	00813483          	ld	s1,8(sp)
    80003e8c:	02010113          	addi	sp,sp,32
    80003e90:	00008067          	ret

0000000080003e94 <_ZN7WorkerBD1Ev>:
class WorkerB: public Thread {
    80003e94:	ff010113          	addi	sp,sp,-16
    80003e98:	00113423          	sd	ra,8(sp)
    80003e9c:	00813023          	sd	s0,0(sp)
    80003ea0:	01010413          	addi	s0,sp,16
    80003ea4:	00004797          	auipc	a5,0x4
    80003ea8:	4ac78793          	addi	a5,a5,1196 # 80008350 <_ZTV7WorkerB+0x10>
    80003eac:	00f53023          	sd	a5,0(a0)
    80003eb0:	00002097          	auipc	ra,0x2
    80003eb4:	8f8080e7          	jalr	-1800(ra) # 800057a8 <_ZN6ThreadD1Ev>
    80003eb8:	00813083          	ld	ra,8(sp)
    80003ebc:	00013403          	ld	s0,0(sp)
    80003ec0:	01010113          	addi	sp,sp,16
    80003ec4:	00008067          	ret

0000000080003ec8 <_ZN7WorkerBD0Ev>:
    80003ec8:	fe010113          	addi	sp,sp,-32
    80003ecc:	00113c23          	sd	ra,24(sp)
    80003ed0:	00813823          	sd	s0,16(sp)
    80003ed4:	00913423          	sd	s1,8(sp)
    80003ed8:	02010413          	addi	s0,sp,32
    80003edc:	00050493          	mv	s1,a0
    80003ee0:	00004797          	auipc	a5,0x4
    80003ee4:	47078793          	addi	a5,a5,1136 # 80008350 <_ZTV7WorkerB+0x10>
    80003ee8:	00f53023          	sd	a5,0(a0)
    80003eec:	00002097          	auipc	ra,0x2
    80003ef0:	8bc080e7          	jalr	-1860(ra) # 800057a8 <_ZN6ThreadD1Ev>
    80003ef4:	00048513          	mv	a0,s1
    80003ef8:	00002097          	auipc	ra,0x2
    80003efc:	988080e7          	jalr	-1656(ra) # 80005880 <_ZdlPv>
    80003f00:	01813083          	ld	ra,24(sp)
    80003f04:	01013403          	ld	s0,16(sp)
    80003f08:	00813483          	ld	s1,8(sp)
    80003f0c:	02010113          	addi	sp,sp,32
    80003f10:	00008067          	ret

0000000080003f14 <_ZN7WorkerCD1Ev>:
class WorkerC: public Thread {
    80003f14:	ff010113          	addi	sp,sp,-16
    80003f18:	00113423          	sd	ra,8(sp)
    80003f1c:	00813023          	sd	s0,0(sp)
    80003f20:	01010413          	addi	s0,sp,16
    80003f24:	00004797          	auipc	a5,0x4
    80003f28:	45478793          	addi	a5,a5,1108 # 80008378 <_ZTV7WorkerC+0x10>
    80003f2c:	00f53023          	sd	a5,0(a0)
    80003f30:	00002097          	auipc	ra,0x2
    80003f34:	878080e7          	jalr	-1928(ra) # 800057a8 <_ZN6ThreadD1Ev>
    80003f38:	00813083          	ld	ra,8(sp)
    80003f3c:	00013403          	ld	s0,0(sp)
    80003f40:	01010113          	addi	sp,sp,16
    80003f44:	00008067          	ret

0000000080003f48 <_ZN7WorkerCD0Ev>:
    80003f48:	fe010113          	addi	sp,sp,-32
    80003f4c:	00113c23          	sd	ra,24(sp)
    80003f50:	00813823          	sd	s0,16(sp)
    80003f54:	00913423          	sd	s1,8(sp)
    80003f58:	02010413          	addi	s0,sp,32
    80003f5c:	00050493          	mv	s1,a0
    80003f60:	00004797          	auipc	a5,0x4
    80003f64:	41878793          	addi	a5,a5,1048 # 80008378 <_ZTV7WorkerC+0x10>
    80003f68:	00f53023          	sd	a5,0(a0)
    80003f6c:	00002097          	auipc	ra,0x2
    80003f70:	83c080e7          	jalr	-1988(ra) # 800057a8 <_ZN6ThreadD1Ev>
    80003f74:	00048513          	mv	a0,s1
    80003f78:	00002097          	auipc	ra,0x2
    80003f7c:	908080e7          	jalr	-1784(ra) # 80005880 <_ZdlPv>
    80003f80:	01813083          	ld	ra,24(sp)
    80003f84:	01013403          	ld	s0,16(sp)
    80003f88:	00813483          	ld	s1,8(sp)
    80003f8c:	02010113          	addi	sp,sp,32
    80003f90:	00008067          	ret

0000000080003f94 <_ZN7WorkerDD1Ev>:
class WorkerD: public Thread {
    80003f94:	ff010113          	addi	sp,sp,-16
    80003f98:	00113423          	sd	ra,8(sp)
    80003f9c:	00813023          	sd	s0,0(sp)
    80003fa0:	01010413          	addi	s0,sp,16
    80003fa4:	00004797          	auipc	a5,0x4
    80003fa8:	3fc78793          	addi	a5,a5,1020 # 800083a0 <_ZTV7WorkerD+0x10>
    80003fac:	00f53023          	sd	a5,0(a0)
    80003fb0:	00001097          	auipc	ra,0x1
    80003fb4:	7f8080e7          	jalr	2040(ra) # 800057a8 <_ZN6ThreadD1Ev>
    80003fb8:	00813083          	ld	ra,8(sp)
    80003fbc:	00013403          	ld	s0,0(sp)
    80003fc0:	01010113          	addi	sp,sp,16
    80003fc4:	00008067          	ret

0000000080003fc8 <_ZN7WorkerDD0Ev>:
    80003fc8:	fe010113          	addi	sp,sp,-32
    80003fcc:	00113c23          	sd	ra,24(sp)
    80003fd0:	00813823          	sd	s0,16(sp)
    80003fd4:	00913423          	sd	s1,8(sp)
    80003fd8:	02010413          	addi	s0,sp,32
    80003fdc:	00050493          	mv	s1,a0
    80003fe0:	00004797          	auipc	a5,0x4
    80003fe4:	3c078793          	addi	a5,a5,960 # 800083a0 <_ZTV7WorkerD+0x10>
    80003fe8:	00f53023          	sd	a5,0(a0)
    80003fec:	00001097          	auipc	ra,0x1
    80003ff0:	7bc080e7          	jalr	1980(ra) # 800057a8 <_ZN6ThreadD1Ev>
    80003ff4:	00048513          	mv	a0,s1
    80003ff8:	00002097          	auipc	ra,0x2
    80003ffc:	888080e7          	jalr	-1912(ra) # 80005880 <_ZdlPv>
    80004000:	01813083          	ld	ra,24(sp)
    80004004:	01013403          	ld	s0,16(sp)
    80004008:	00813483          	ld	s1,8(sp)
    8000400c:	02010113          	addi	sp,sp,32
    80004010:	00008067          	ret

0000000080004014 <_ZN7WorkerA3runEv>:
    void run() override {
    80004014:	ff010113          	addi	sp,sp,-16
    80004018:	00113423          	sd	ra,8(sp)
    8000401c:	00813023          	sd	s0,0(sp)
    80004020:	01010413          	addi	s0,sp,16
        workerBodyA(nullptr);
    80004024:	00000593          	li	a1,0
    80004028:	fffff097          	auipc	ra,0xfffff
    8000402c:	774080e7          	jalr	1908(ra) # 8000379c <_ZN7WorkerA11workerBodyAEPv>
    }
    80004030:	00813083          	ld	ra,8(sp)
    80004034:	00013403          	ld	s0,0(sp)
    80004038:	01010113          	addi	sp,sp,16
    8000403c:	00008067          	ret

0000000080004040 <_ZN7WorkerB3runEv>:
    void run() override {
    80004040:	ff010113          	addi	sp,sp,-16
    80004044:	00113423          	sd	ra,8(sp)
    80004048:	00813023          	sd	s0,0(sp)
    8000404c:	01010413          	addi	s0,sp,16
        workerBodyB(nullptr);
    80004050:	00000593          	li	a1,0
    80004054:	00000097          	auipc	ra,0x0
    80004058:	814080e7          	jalr	-2028(ra) # 80003868 <_ZN7WorkerB11workerBodyBEPv>
    }
    8000405c:	00813083          	ld	ra,8(sp)
    80004060:	00013403          	ld	s0,0(sp)
    80004064:	01010113          	addi	sp,sp,16
    80004068:	00008067          	ret

000000008000406c <_ZN7WorkerC3runEv>:
    void run() override {
    8000406c:	ff010113          	addi	sp,sp,-16
    80004070:	00113423          	sd	ra,8(sp)
    80004074:	00813023          	sd	s0,0(sp)
    80004078:	01010413          	addi	s0,sp,16
        workerBodyC(nullptr);
    8000407c:	00000593          	li	a1,0
    80004080:	00000097          	auipc	ra,0x0
    80004084:	8bc080e7          	jalr	-1860(ra) # 8000393c <_ZN7WorkerC11workerBodyCEPv>
    }
    80004088:	00813083          	ld	ra,8(sp)
    8000408c:	00013403          	ld	s0,0(sp)
    80004090:	01010113          	addi	sp,sp,16
    80004094:	00008067          	ret

0000000080004098 <_ZN7WorkerD3runEv>:
    void run() override {
    80004098:	ff010113          	addi	sp,sp,-16
    8000409c:	00113423          	sd	ra,8(sp)
    800040a0:	00813023          	sd	s0,0(sp)
    800040a4:	01010413          	addi	s0,sp,16
        workerBodyD(nullptr);
    800040a8:	00000593          	li	a1,0
    800040ac:	00000097          	auipc	ra,0x0
    800040b0:	a10080e7          	jalr	-1520(ra) # 80003abc <_ZN7WorkerD11workerBodyDEPv>
    }
    800040b4:	00813083          	ld	ra,8(sp)
    800040b8:	00013403          	ld	s0,0(sp)
    800040bc:	01010113          	addi	sp,sp,16
    800040c0:	00008067          	ret

00000000800040c4 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    800040c4:	fe010113          	addi	sp,sp,-32
    800040c8:	00113c23          	sd	ra,24(sp)
    800040cc:	00813823          	sd	s0,16(sp)
    800040d0:	00913423          	sd	s1,8(sp)
    800040d4:	01213023          	sd	s2,0(sp)
    800040d8:	02010413          	addi	s0,sp,32
    800040dc:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    800040e0:	00100793          	li	a5,1
    800040e4:	02a7f863          	bgeu	a5,a0,80004114 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    800040e8:	00a00793          	li	a5,10
    800040ec:	02f577b3          	remu	a5,a0,a5
    800040f0:	02078e63          	beqz	a5,8000412c <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    800040f4:	fff48513          	addi	a0,s1,-1
    800040f8:	00000097          	auipc	ra,0x0
    800040fc:	fcc080e7          	jalr	-52(ra) # 800040c4 <_ZL9fibonaccim>
    80004100:	00050913          	mv	s2,a0
    80004104:	ffe48513          	addi	a0,s1,-2
    80004108:	00000097          	auipc	ra,0x0
    8000410c:	fbc080e7          	jalr	-68(ra) # 800040c4 <_ZL9fibonaccim>
    80004110:	00a90533          	add	a0,s2,a0
}
    80004114:	01813083          	ld	ra,24(sp)
    80004118:	01013403          	ld	s0,16(sp)
    8000411c:	00813483          	ld	s1,8(sp)
    80004120:	00013903          	ld	s2,0(sp)
    80004124:	02010113          	addi	sp,sp,32
    80004128:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    8000412c:	00001097          	auipc	ra,0x1
    80004130:	4fc080e7          	jalr	1276(ra) # 80005628 <_Z15thread_dispatchv>
    80004134:	fc1ff06f          	j	800040f4 <_ZL9fibonaccim+0x30>

0000000080004138 <_ZL11workerBodyDPv>:
    printString("A finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    80004138:	fe010113          	addi	sp,sp,-32
    8000413c:	00113c23          	sd	ra,24(sp)
    80004140:	00813823          	sd	s0,16(sp)
    80004144:	00913423          	sd	s1,8(sp)
    80004148:	01213023          	sd	s2,0(sp)
    8000414c:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80004150:	00a00493          	li	s1,10
    80004154:	0400006f          	j	80004194 <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80004158:	00004517          	auipc	a0,0x4
    8000415c:	0b850513          	addi	a0,a0,184 # 80008210 <_ZTV12ConsumerSync+0x28>
    80004160:	fffff097          	auipc	ra,0xfffff
    80004164:	be4080e7          	jalr	-1052(ra) # 80002d44 <_Z11printStringPKc>
    80004168:	00000613          	li	a2,0
    8000416c:	00a00593          	li	a1,10
    80004170:	00048513          	mv	a0,s1
    80004174:	fffff097          	auipc	ra,0xfffff
    80004178:	d80080e7          	jalr	-640(ra) # 80002ef4 <_Z8printIntiii>
    8000417c:	00004517          	auipc	a0,0x4
    80004180:	37c50513          	addi	a0,a0,892 # 800084f8 <_ZTV7WorkerD+0x168>
    80004184:	fffff097          	auipc	ra,0xfffff
    80004188:	bc0080e7          	jalr	-1088(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 13; i++) {
    8000418c:	0014849b          	addiw	s1,s1,1
    80004190:	0ff4f493          	andi	s1,s1,255
    80004194:	00c00793          	li	a5,12
    80004198:	fc97f0e3          	bgeu	a5,s1,80004158 <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    8000419c:	00004517          	auipc	a0,0x4
    800041a0:	07c50513          	addi	a0,a0,124 # 80008218 <_ZTV12ConsumerSync+0x30>
    800041a4:	fffff097          	auipc	ra,0xfffff
    800041a8:	ba0080e7          	jalr	-1120(ra) # 80002d44 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    800041ac:	00500313          	li	t1,5
    thread_dispatch();
    800041b0:	00001097          	auipc	ra,0x1
    800041b4:	478080e7          	jalr	1144(ra) # 80005628 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    800041b8:	01000513          	li	a0,16
    800041bc:	00000097          	auipc	ra,0x0
    800041c0:	f08080e7          	jalr	-248(ra) # 800040c4 <_ZL9fibonaccim>
    800041c4:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    800041c8:	00004517          	auipc	a0,0x4
    800041cc:	06050513          	addi	a0,a0,96 # 80008228 <_ZTV12ConsumerSync+0x40>
    800041d0:	fffff097          	auipc	ra,0xfffff
    800041d4:	b74080e7          	jalr	-1164(ra) # 80002d44 <_Z11printStringPKc>
    800041d8:	00000613          	li	a2,0
    800041dc:	00a00593          	li	a1,10
    800041e0:	0009051b          	sext.w	a0,s2
    800041e4:	fffff097          	auipc	ra,0xfffff
    800041e8:	d10080e7          	jalr	-752(ra) # 80002ef4 <_Z8printIntiii>
    800041ec:	00004517          	auipc	a0,0x4
    800041f0:	30c50513          	addi	a0,a0,780 # 800084f8 <_ZTV7WorkerD+0x168>
    800041f4:	fffff097          	auipc	ra,0xfffff
    800041f8:	b50080e7          	jalr	-1200(ra) # 80002d44 <_Z11printStringPKc>
    800041fc:	0400006f          	j	8000423c <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80004200:	00004517          	auipc	a0,0x4
    80004204:	01050513          	addi	a0,a0,16 # 80008210 <_ZTV12ConsumerSync+0x28>
    80004208:	fffff097          	auipc	ra,0xfffff
    8000420c:	b3c080e7          	jalr	-1220(ra) # 80002d44 <_Z11printStringPKc>
    80004210:	00000613          	li	a2,0
    80004214:	00a00593          	li	a1,10
    80004218:	00048513          	mv	a0,s1
    8000421c:	fffff097          	auipc	ra,0xfffff
    80004220:	cd8080e7          	jalr	-808(ra) # 80002ef4 <_Z8printIntiii>
    80004224:	00004517          	auipc	a0,0x4
    80004228:	2d450513          	addi	a0,a0,724 # 800084f8 <_ZTV7WorkerD+0x168>
    8000422c:	fffff097          	auipc	ra,0xfffff
    80004230:	b18080e7          	jalr	-1256(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 16; i++) {
    80004234:	0014849b          	addiw	s1,s1,1
    80004238:	0ff4f493          	andi	s1,s1,255
    8000423c:	00f00793          	li	a5,15
    80004240:	fc97f0e3          	bgeu	a5,s1,80004200 <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    80004244:	00004517          	auipc	a0,0x4
    80004248:	ff450513          	addi	a0,a0,-12 # 80008238 <_ZTV12ConsumerSync+0x50>
    8000424c:	fffff097          	auipc	ra,0xfffff
    80004250:	af8080e7          	jalr	-1288(ra) # 80002d44 <_Z11printStringPKc>
    finishedD = true;
    80004254:	00100793          	li	a5,1
    80004258:	00006717          	auipc	a4,0x6
    8000425c:	3ef70f23          	sb	a5,1022(a4) # 8000a656 <_ZL9finishedD>
    thread_dispatch();
    80004260:	00001097          	auipc	ra,0x1
    80004264:	3c8080e7          	jalr	968(ra) # 80005628 <_Z15thread_dispatchv>
}
    80004268:	01813083          	ld	ra,24(sp)
    8000426c:	01013403          	ld	s0,16(sp)
    80004270:	00813483          	ld	s1,8(sp)
    80004274:	00013903          	ld	s2,0(sp)
    80004278:	02010113          	addi	sp,sp,32
    8000427c:	00008067          	ret

0000000080004280 <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    80004280:	fe010113          	addi	sp,sp,-32
    80004284:	00113c23          	sd	ra,24(sp)
    80004288:	00813823          	sd	s0,16(sp)
    8000428c:	00913423          	sd	s1,8(sp)
    80004290:	01213023          	sd	s2,0(sp)
    80004294:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80004298:	00000493          	li	s1,0
    8000429c:	0400006f          	j	800042dc <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    800042a0:	00004517          	auipc	a0,0x4
    800042a4:	fa850513          	addi	a0,a0,-88 # 80008248 <_ZTV12ConsumerSync+0x60>
    800042a8:	fffff097          	auipc	ra,0xfffff
    800042ac:	a9c080e7          	jalr	-1380(ra) # 80002d44 <_Z11printStringPKc>
    800042b0:	00000613          	li	a2,0
    800042b4:	00a00593          	li	a1,10
    800042b8:	00048513          	mv	a0,s1
    800042bc:	fffff097          	auipc	ra,0xfffff
    800042c0:	c38080e7          	jalr	-968(ra) # 80002ef4 <_Z8printIntiii>
    800042c4:	00004517          	auipc	a0,0x4
    800042c8:	23450513          	addi	a0,a0,564 # 800084f8 <_ZTV7WorkerD+0x168>
    800042cc:	fffff097          	auipc	ra,0xfffff
    800042d0:	a78080e7          	jalr	-1416(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 3; i++) {
    800042d4:	0014849b          	addiw	s1,s1,1
    800042d8:	0ff4f493          	andi	s1,s1,255
    800042dc:	00200793          	li	a5,2
    800042e0:	fc97f0e3          	bgeu	a5,s1,800042a0 <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    800042e4:	00004517          	auipc	a0,0x4
    800042e8:	f6c50513          	addi	a0,a0,-148 # 80008250 <_ZTV12ConsumerSync+0x68>
    800042ec:	fffff097          	auipc	ra,0xfffff
    800042f0:	a58080e7          	jalr	-1448(ra) # 80002d44 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    800042f4:	00700313          	li	t1,7
    thread_dispatch();
    800042f8:	00001097          	auipc	ra,0x1
    800042fc:	330080e7          	jalr	816(ra) # 80005628 <_Z15thread_dispatchv>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80004300:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    80004304:	00004517          	auipc	a0,0x4
    80004308:	f5c50513          	addi	a0,a0,-164 # 80008260 <_ZTV12ConsumerSync+0x78>
    8000430c:	fffff097          	auipc	ra,0xfffff
    80004310:	a38080e7          	jalr	-1480(ra) # 80002d44 <_Z11printStringPKc>
    80004314:	00000613          	li	a2,0
    80004318:	00a00593          	li	a1,10
    8000431c:	0009051b          	sext.w	a0,s2
    80004320:	fffff097          	auipc	ra,0xfffff
    80004324:	bd4080e7          	jalr	-1068(ra) # 80002ef4 <_Z8printIntiii>
    80004328:	00004517          	auipc	a0,0x4
    8000432c:	1d050513          	addi	a0,a0,464 # 800084f8 <_ZTV7WorkerD+0x168>
    80004330:	fffff097          	auipc	ra,0xfffff
    80004334:	a14080e7          	jalr	-1516(ra) # 80002d44 <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    80004338:	00c00513          	li	a0,12
    8000433c:	00000097          	auipc	ra,0x0
    80004340:	d88080e7          	jalr	-632(ra) # 800040c4 <_ZL9fibonaccim>
    80004344:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80004348:	00004517          	auipc	a0,0x4
    8000434c:	f2050513          	addi	a0,a0,-224 # 80008268 <_ZTV12ConsumerSync+0x80>
    80004350:	fffff097          	auipc	ra,0xfffff
    80004354:	9f4080e7          	jalr	-1548(ra) # 80002d44 <_Z11printStringPKc>
    80004358:	00000613          	li	a2,0
    8000435c:	00a00593          	li	a1,10
    80004360:	0009051b          	sext.w	a0,s2
    80004364:	fffff097          	auipc	ra,0xfffff
    80004368:	b90080e7          	jalr	-1136(ra) # 80002ef4 <_Z8printIntiii>
    8000436c:	00004517          	auipc	a0,0x4
    80004370:	18c50513          	addi	a0,a0,396 # 800084f8 <_ZTV7WorkerD+0x168>
    80004374:	fffff097          	auipc	ra,0xfffff
    80004378:	9d0080e7          	jalr	-1584(ra) # 80002d44 <_Z11printStringPKc>
    8000437c:	0400006f          	j	800043bc <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    80004380:	00004517          	auipc	a0,0x4
    80004384:	ec850513          	addi	a0,a0,-312 # 80008248 <_ZTV12ConsumerSync+0x60>
    80004388:	fffff097          	auipc	ra,0xfffff
    8000438c:	9bc080e7          	jalr	-1604(ra) # 80002d44 <_Z11printStringPKc>
    80004390:	00000613          	li	a2,0
    80004394:	00a00593          	li	a1,10
    80004398:	00048513          	mv	a0,s1
    8000439c:	fffff097          	auipc	ra,0xfffff
    800043a0:	b58080e7          	jalr	-1192(ra) # 80002ef4 <_Z8printIntiii>
    800043a4:	00004517          	auipc	a0,0x4
    800043a8:	15450513          	addi	a0,a0,340 # 800084f8 <_ZTV7WorkerD+0x168>
    800043ac:	fffff097          	auipc	ra,0xfffff
    800043b0:	998080e7          	jalr	-1640(ra) # 80002d44 <_Z11printStringPKc>
    for (; i < 6; i++) {
    800043b4:	0014849b          	addiw	s1,s1,1
    800043b8:	0ff4f493          	andi	s1,s1,255
    800043bc:	00500793          	li	a5,5
    800043c0:	fc97f0e3          	bgeu	a5,s1,80004380 <_ZL11workerBodyCPv+0x100>
    printString("A finished!\n");
    800043c4:	00004517          	auipc	a0,0x4
    800043c8:	eb450513          	addi	a0,a0,-332 # 80008278 <_ZTV12ConsumerSync+0x90>
    800043cc:	fffff097          	auipc	ra,0xfffff
    800043d0:	978080e7          	jalr	-1672(ra) # 80002d44 <_Z11printStringPKc>
    finishedC = true;
    800043d4:	00100793          	li	a5,1
    800043d8:	00006717          	auipc	a4,0x6
    800043dc:	26f70fa3          	sb	a5,639(a4) # 8000a657 <_ZL9finishedC>
    thread_dispatch();
    800043e0:	00001097          	auipc	ra,0x1
    800043e4:	248080e7          	jalr	584(ra) # 80005628 <_Z15thread_dispatchv>
}
    800043e8:	01813083          	ld	ra,24(sp)
    800043ec:	01013403          	ld	s0,16(sp)
    800043f0:	00813483          	ld	s1,8(sp)
    800043f4:	00013903          	ld	s2,0(sp)
    800043f8:	02010113          	addi	sp,sp,32
    800043fc:	00008067          	ret

0000000080004400 <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    80004400:	fe010113          	addi	sp,sp,-32
    80004404:	00113c23          	sd	ra,24(sp)
    80004408:	00813823          	sd	s0,16(sp)
    8000440c:	00913423          	sd	s1,8(sp)
    80004410:	01213023          	sd	s2,0(sp)
    80004414:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80004418:	00000913          	li	s2,0
    8000441c:	0380006f          	j	80004454 <_ZL11workerBodyBPv+0x54>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004420:	00170713          	addi	a4,a4,1
    80004424:	000077b7          	lui	a5,0x7
    80004428:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    8000442c:	fee7fae3          	bgeu	a5,a4,80004420 <_ZL11workerBodyBPv+0x20>
            thread_dispatch();
    80004430:	00001097          	auipc	ra,0x1
    80004434:	1f8080e7          	jalr	504(ra) # 80005628 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80004438:	00148493          	addi	s1,s1,1
    8000443c:	000027b7          	lui	a5,0x2
    80004440:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80004444:	0097e663          	bltu	a5,s1,80004450 <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004448:	00000713          	li	a4,0
    8000444c:	fd9ff06f          	j	80004424 <_ZL11workerBodyBPv+0x24>
    for (uint64 i = 0; i < 16; i++) {
    80004450:	00190913          	addi	s2,s2,1
    80004454:	00f00793          	li	a5,15
    80004458:	0527e063          	bltu	a5,s2,80004498 <_ZL11workerBodyBPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    8000445c:	00004517          	auipc	a0,0x4
    80004460:	e2c50513          	addi	a0,a0,-468 # 80008288 <_ZTV12ConsumerSync+0xa0>
    80004464:	fffff097          	auipc	ra,0xfffff
    80004468:	8e0080e7          	jalr	-1824(ra) # 80002d44 <_Z11printStringPKc>
    8000446c:	00000613          	li	a2,0
    80004470:	00a00593          	li	a1,10
    80004474:	0009051b          	sext.w	a0,s2
    80004478:	fffff097          	auipc	ra,0xfffff
    8000447c:	a7c080e7          	jalr	-1412(ra) # 80002ef4 <_Z8printIntiii>
    80004480:	00004517          	auipc	a0,0x4
    80004484:	07850513          	addi	a0,a0,120 # 800084f8 <_ZTV7WorkerD+0x168>
    80004488:	fffff097          	auipc	ra,0xfffff
    8000448c:	8bc080e7          	jalr	-1860(ra) # 80002d44 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80004490:	00000493          	li	s1,0
    80004494:	fa9ff06f          	j	8000443c <_ZL11workerBodyBPv+0x3c>
    printString("B finished!\n");
    80004498:	00004517          	auipc	a0,0x4
    8000449c:	df850513          	addi	a0,a0,-520 # 80008290 <_ZTV12ConsumerSync+0xa8>
    800044a0:	fffff097          	auipc	ra,0xfffff
    800044a4:	8a4080e7          	jalr	-1884(ra) # 80002d44 <_Z11printStringPKc>
    finishedB = true;
    800044a8:	00100793          	li	a5,1
    800044ac:	00006717          	auipc	a4,0x6
    800044b0:	1af70623          	sb	a5,428(a4) # 8000a658 <_ZL9finishedB>
    thread_dispatch();
    800044b4:	00001097          	auipc	ra,0x1
    800044b8:	174080e7          	jalr	372(ra) # 80005628 <_Z15thread_dispatchv>
}
    800044bc:	01813083          	ld	ra,24(sp)
    800044c0:	01013403          	ld	s0,16(sp)
    800044c4:	00813483          	ld	s1,8(sp)
    800044c8:	00013903          	ld	s2,0(sp)
    800044cc:	02010113          	addi	sp,sp,32
    800044d0:	00008067          	ret

00000000800044d4 <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    800044d4:	fe010113          	addi	sp,sp,-32
    800044d8:	00113c23          	sd	ra,24(sp)
    800044dc:	00813823          	sd	s0,16(sp)
    800044e0:	00913423          	sd	s1,8(sp)
    800044e4:	01213023          	sd	s2,0(sp)
    800044e8:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    800044ec:	00000913          	li	s2,0
    800044f0:	0380006f          	j	80004528 <_ZL11workerBodyAPv+0x54>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800044f4:	00170713          	addi	a4,a4,1
    800044f8:	000077b7          	lui	a5,0x7
    800044fc:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80004500:	fee7fae3          	bgeu	a5,a4,800044f4 <_ZL11workerBodyAPv+0x20>
            thread_dispatch();
    80004504:	00001097          	auipc	ra,0x1
    80004508:	124080e7          	jalr	292(ra) # 80005628 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    8000450c:	00148493          	addi	s1,s1,1
    80004510:	000027b7          	lui	a5,0x2
    80004514:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80004518:	0097e663          	bltu	a5,s1,80004524 <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    8000451c:	00000713          	li	a4,0
    80004520:	fd9ff06f          	j	800044f8 <_ZL11workerBodyAPv+0x24>
    for (uint64 i = 0; i < 10; i++) {
    80004524:	00190913          	addi	s2,s2,1
    80004528:	00900793          	li	a5,9
    8000452c:	0527e063          	bltu	a5,s2,8000456c <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80004530:	00004517          	auipc	a0,0x4
    80004534:	d7050513          	addi	a0,a0,-656 # 800082a0 <_ZTV12ConsumerSync+0xb8>
    80004538:	fffff097          	auipc	ra,0xfffff
    8000453c:	80c080e7          	jalr	-2036(ra) # 80002d44 <_Z11printStringPKc>
    80004540:	00000613          	li	a2,0
    80004544:	00a00593          	li	a1,10
    80004548:	0009051b          	sext.w	a0,s2
    8000454c:	fffff097          	auipc	ra,0xfffff
    80004550:	9a8080e7          	jalr	-1624(ra) # 80002ef4 <_Z8printIntiii>
    80004554:	00004517          	auipc	a0,0x4
    80004558:	fa450513          	addi	a0,a0,-92 # 800084f8 <_ZTV7WorkerD+0x168>
    8000455c:	ffffe097          	auipc	ra,0xffffe
    80004560:	7e8080e7          	jalr	2024(ra) # 80002d44 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80004564:	00000493          	li	s1,0
    80004568:	fa9ff06f          	j	80004510 <_ZL11workerBodyAPv+0x3c>
    printString("A finished!\n");
    8000456c:	00004517          	auipc	a0,0x4
    80004570:	d0c50513          	addi	a0,a0,-756 # 80008278 <_ZTV12ConsumerSync+0x90>
    80004574:	ffffe097          	auipc	ra,0xffffe
    80004578:	7d0080e7          	jalr	2000(ra) # 80002d44 <_Z11printStringPKc>
    finishedA = true;
    8000457c:	00100793          	li	a5,1
    80004580:	00006717          	auipc	a4,0x6
    80004584:	0cf70ca3          	sb	a5,217(a4) # 8000a659 <_ZL9finishedA>
}
    80004588:	01813083          	ld	ra,24(sp)
    8000458c:	01013403          	ld	s0,16(sp)
    80004590:	00813483          	ld	s1,8(sp)
    80004594:	00013903          	ld	s2,0(sp)
    80004598:	02010113          	addi	sp,sp,32
    8000459c:	00008067          	ret

00000000800045a0 <_Z18Threads_C_API_testv>:


void Threads_C_API_test() {
    800045a0:	fd010113          	addi	sp,sp,-48
    800045a4:	02113423          	sd	ra,40(sp)
    800045a8:	02813023          	sd	s0,32(sp)
    800045ac:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    800045b0:	00000613          	li	a2,0
    800045b4:	00000597          	auipc	a1,0x0
    800045b8:	f2058593          	addi	a1,a1,-224 # 800044d4 <_ZL11workerBodyAPv>
    800045bc:	fd040513          	addi	a0,s0,-48
    800045c0:	00001097          	auipc	ra,0x1
    800045c4:	fbc080e7          	jalr	-68(ra) # 8000557c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadA created\n");
    800045c8:	00004517          	auipc	a0,0x4
    800045cc:	ce050513          	addi	a0,a0,-800 # 800082a8 <_ZTV12ConsumerSync+0xc0>
    800045d0:	ffffe097          	auipc	ra,0xffffe
    800045d4:	774080e7          	jalr	1908(ra) # 80002d44 <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    800045d8:	00000613          	li	a2,0
    800045dc:	00000597          	auipc	a1,0x0
    800045e0:	e2458593          	addi	a1,a1,-476 # 80004400 <_ZL11workerBodyBPv>
    800045e4:	fd840513          	addi	a0,s0,-40
    800045e8:	00001097          	auipc	ra,0x1
    800045ec:	f94080e7          	jalr	-108(ra) # 8000557c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadB created\n");
    800045f0:	00004517          	auipc	a0,0x4
    800045f4:	cd050513          	addi	a0,a0,-816 # 800082c0 <_ZTV12ConsumerSync+0xd8>
    800045f8:	ffffe097          	auipc	ra,0xffffe
    800045fc:	74c080e7          	jalr	1868(ra) # 80002d44 <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    80004600:	00000613          	li	a2,0
    80004604:	00000597          	auipc	a1,0x0
    80004608:	c7c58593          	addi	a1,a1,-900 # 80004280 <_ZL11workerBodyCPv>
    8000460c:	fe040513          	addi	a0,s0,-32
    80004610:	00001097          	auipc	ra,0x1
    80004614:	f6c080e7          	jalr	-148(ra) # 8000557c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadC created\n");
    80004618:	00004517          	auipc	a0,0x4
    8000461c:	cc050513          	addi	a0,a0,-832 # 800082d8 <_ZTV12ConsumerSync+0xf0>
    80004620:	ffffe097          	auipc	ra,0xffffe
    80004624:	724080e7          	jalr	1828(ra) # 80002d44 <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    80004628:	00000613          	li	a2,0
    8000462c:	00000597          	auipc	a1,0x0
    80004630:	b0c58593          	addi	a1,a1,-1268 # 80004138 <_ZL11workerBodyDPv>
    80004634:	fe840513          	addi	a0,s0,-24
    80004638:	00001097          	auipc	ra,0x1
    8000463c:	f44080e7          	jalr	-188(ra) # 8000557c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadD created\n");
    80004640:	00004517          	auipc	a0,0x4
    80004644:	cb050513          	addi	a0,a0,-848 # 800082f0 <_ZTV12ConsumerSync+0x108>
    80004648:	ffffe097          	auipc	ra,0xffffe
    8000464c:	6fc080e7          	jalr	1788(ra) # 80002d44 <_Z11printStringPKc>
    80004650:	00c0006f          	j	8000465c <_Z18Threads_C_API_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    80004654:	00001097          	auipc	ra,0x1
    80004658:	fd4080e7          	jalr	-44(ra) # 80005628 <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    8000465c:	00006797          	auipc	a5,0x6
    80004660:	ffd7c783          	lbu	a5,-3(a5) # 8000a659 <_ZL9finishedA>
    80004664:	fe0788e3          	beqz	a5,80004654 <_Z18Threads_C_API_testv+0xb4>
    80004668:	00006797          	auipc	a5,0x6
    8000466c:	ff07c783          	lbu	a5,-16(a5) # 8000a658 <_ZL9finishedB>
    80004670:	fe0782e3          	beqz	a5,80004654 <_Z18Threads_C_API_testv+0xb4>
    80004674:	00006797          	auipc	a5,0x6
    80004678:	fe37c783          	lbu	a5,-29(a5) # 8000a657 <_ZL9finishedC>
    8000467c:	fc078ce3          	beqz	a5,80004654 <_Z18Threads_C_API_testv+0xb4>
    80004680:	00006797          	auipc	a5,0x6
    80004684:	fd67c783          	lbu	a5,-42(a5) # 8000a656 <_ZL9finishedD>
    80004688:	fc0786e3          	beqz	a5,80004654 <_Z18Threads_C_API_testv+0xb4>
    }

}
    8000468c:	02813083          	ld	ra,40(sp)
    80004690:	02013403          	ld	s0,32(sp)
    80004694:	03010113          	addi	sp,sp,48
    80004698:	00008067          	ret

000000008000469c <_Z8userMainv>:

#include "ThreadID_test.hpp"
#include "join_test.hpp"
#include "setMaxThread_test.hpp"
 
void userMain() {
    8000469c:	fe010113          	addi	sp,sp,-32
    800046a0:	00113c23          	sd	ra,24(sp)
    800046a4:	00813823          	sd	s0,16(sp)
    800046a8:	00913423          	sd	s1,8(sp)
    800046ac:	02010413          	addi	s0,sp,32


    printString("Unesite broj testa? [1-8]\n");
    800046b0:	00004517          	auipc	a0,0x4
    800046b4:	d0850513          	addi	a0,a0,-760 # 800083b8 <_ZTV7WorkerD+0x28>
    800046b8:	ffffe097          	auipc	ra,0xffffe
    800046bc:	68c080e7          	jalr	1676(ra) # 80002d44 <_Z11printStringPKc>
    int test = getc() - '0';
    800046c0:	00001097          	auipc	ra,0x1
    800046c4:	06c080e7          	jalr	108(ra) # 8000572c <_Z4getcv>
    800046c8:	fd05049b          	addiw	s1,a0,-48
    getc(); // Enter posle broja
    800046cc:	00001097          	auipc	ra,0x1
    800046d0:	060080e7          	jalr	96(ra) # 8000572c <_Z4getcv>
            printString("Nije navedeno da je zadatak 4 implementiran\n");
            return;
        }
    }

    switch (test) {
    800046d4:	00800793          	li	a5,8
    800046d8:	1097e263          	bltu	a5,s1,800047dc <_Z8userMainv+0x140>
    800046dc:	00249493          	slli	s1,s1,0x2
    800046e0:	00004717          	auipc	a4,0x4
    800046e4:	f3070713          	addi	a4,a4,-208 # 80008610 <_ZTV7WorkerD+0x280>
    800046e8:	00e484b3          	add	s1,s1,a4
    800046ec:	0004a783          	lw	a5,0(s1)
    800046f0:	00e787b3          	add	a5,a5,a4
    800046f4:	00078067          	jr	a5
        case 1:
#if LEVEL_2_IMPLEMENTED == 1
            Threads_C_API_test();
    800046f8:	00000097          	auipc	ra,0x0
    800046fc:	ea8080e7          	jalr	-344(ra) # 800045a0 <_Z18Threads_C_API_testv>
            printString("TEST 1 (zadatak 2, niti C API i sinhrona promena konteksta)\n");
    80004700:	00004517          	auipc	a0,0x4
    80004704:	cd850513          	addi	a0,a0,-808 # 800083d8 <_ZTV7WorkerD+0x48>
    80004708:	ffffe097          	auipc	ra,0xffffe
    8000470c:	63c080e7          	jalr	1596(ra) # 80002d44 <_Z11printStringPKc>
        default:
            printString("Niste uneli odgovarajuci broj za test\n");
    }


}
    80004710:	01813083          	ld	ra,24(sp)
    80004714:	01013403          	ld	s0,16(sp)
    80004718:	00813483          	ld	s1,8(sp)
    8000471c:	02010113          	addi	sp,sp,32
    80004720:	00008067          	ret
            Threads_CPP_API_test();
    80004724:	fffff097          	auipc	ra,0xfffff
    80004728:	4e0080e7          	jalr	1248(ra) # 80003c04 <_Z20Threads_CPP_API_testv>
            printString("TEST 2 (zadatak 2., niti CPP API i sinhrona promena konteksta)\n");
    8000472c:	00004517          	auipc	a0,0x4
    80004730:	cec50513          	addi	a0,a0,-788 # 80008418 <_ZTV7WorkerD+0x88>
    80004734:	ffffe097          	auipc	ra,0xffffe
    80004738:	610080e7          	jalr	1552(ra) # 80002d44 <_Z11printStringPKc>
            break;
    8000473c:	fd5ff06f          	j	80004710 <_Z8userMainv+0x74>
            producerConsumer_C_API();
    80004740:	ffffe097          	auipc	ra,0xffffe
    80004744:	338080e7          	jalr	824(ra) # 80002a78 <_Z22producerConsumer_C_APIv>
            printString("TEST 3 (zadatak 3., kompletan C API sa semaforima, sinhrona promena konteksta)\n");
    80004748:	00004517          	auipc	a0,0x4
    8000474c:	d1050513          	addi	a0,a0,-752 # 80008458 <_ZTV7WorkerD+0xc8>
    80004750:	ffffe097          	auipc	ra,0xffffe
    80004754:	5f4080e7          	jalr	1524(ra) # 80002d44 <_Z11printStringPKc>
            break;
    80004758:	fb9ff06f          	j	80004710 <_Z8userMainv+0x74>
            producerConsumer_CPP_Sync_API();
    8000475c:	ffffe097          	auipc	ra,0xffffe
    80004760:	ac4080e7          	jalr	-1340(ra) # 80002220 <_Z29producerConsumer_CPP_Sync_APIv>
            printString("TEST 4 (zadatak 3., kompletan CPP API sa semaforima, sinhrona promena konteksta)\n");
    80004764:	00004517          	auipc	a0,0x4
    80004768:	d4450513          	addi	a0,a0,-700 # 800084a8 <_ZTV7WorkerD+0x118>
    8000476c:	ffffe097          	auipc	ra,0xffffe
    80004770:	5d8080e7          	jalr	1496(ra) # 80002d44 <_Z11printStringPKc>
            break;
    80004774:	f9dff06f          	j	80004710 <_Z8userMainv+0x74>
            testSleeping();
    80004778:	fffff097          	auipc	ra,0xfffff
    8000477c:	f28080e7          	jalr	-216(ra) # 800036a0 <_Z12testSleepingv>
            printString("TEST 5 (zadatak 4., thread_sleep test C API)\n");
    80004780:	00004517          	auipc	a0,0x4
    80004784:	d8050513          	addi	a0,a0,-640 # 80008500 <_ZTV7WorkerD+0x170>
    80004788:	ffffe097          	auipc	ra,0xffffe
    8000478c:	5bc080e7          	jalr	1468(ra) # 80002d44 <_Z11printStringPKc>
            break;
    80004790:	f81ff06f          	j	80004710 <_Z8userMainv+0x74>
            testConsumerProducer();
    80004794:	ffffd097          	auipc	ra,0xffffd
    80004798:	0d4080e7          	jalr	212(ra) # 80001868 <_Z20testConsumerProducerv>
            printString("TEST 6 (zadatak 4. CPP API i asinhrona promena konteksta)\n");
    8000479c:	00004517          	auipc	a0,0x4
    800047a0:	d9450513          	addi	a0,a0,-620 # 80008530 <_ZTV7WorkerD+0x1a0>
    800047a4:	ffffe097          	auipc	ra,0xffffe
    800047a8:	5a0080e7          	jalr	1440(ra) # 80002d44 <_Z11printStringPKc>
            break;
    800047ac:	f65ff06f          	j	80004710 <_Z8userMainv+0x74>
            System_Mode_test();
    800047b0:	fffff097          	auipc	ra,0xfffff
    800047b4:	d50080e7          	jalr	-688(ra) # 80003500 <_Z16System_Mode_testv>
            printString("Test se nije uspesno zavrsio\n");
    800047b8:	00004517          	auipc	a0,0x4
    800047bc:	db850513          	addi	a0,a0,-584 # 80008570 <_ZTV7WorkerD+0x1e0>
    800047c0:	ffffe097          	auipc	ra,0xffffe
    800047c4:	584080e7          	jalr	1412(ra) # 80002d44 <_Z11printStringPKc>
            printString("TEST 7 (zadatak 2., testiranje da li se korisnicki kod izvrsava u korisnickom rezimu)\n");
    800047c8:	00004517          	auipc	a0,0x4
    800047cc:	dc850513          	addi	a0,a0,-568 # 80008590 <_ZTV7WorkerD+0x200>
    800047d0:	ffffe097          	auipc	ra,0xffffe
    800047d4:	574080e7          	jalr	1396(ra) # 80002d44 <_Z11printStringPKc>
    800047d8:	f39ff06f          	j	80004710 <_Z8userMainv+0x74>
            printString("Niste uneli odgovarajuci broj za test\n");
    800047dc:	00004517          	auipc	a0,0x4
    800047e0:	e0c50513          	addi	a0,a0,-500 # 800085e8 <_ZTV7WorkerD+0x258>
    800047e4:	ffffe097          	auipc	ra,0xffffe
    800047e8:	560080e7          	jalr	1376(ra) # 80002d44 <_Z11printStringPKc>
    800047ec:	f25ff06f          	j	80004710 <_Z8userMainv+0x74>

00000000800047f0 <_Z15userMainWrapperPv>:
#include "../h/MemoryAlloc.hpp"
#include "../h/print.hpp"

extern void userMain();

void userMainWrapper(void* sem){
    800047f0:	fe010113          	addi	sp,sp,-32
    800047f4:	00113c23          	sd	ra,24(sp)
    800047f8:	00813823          	sd	s0,16(sp)
    800047fc:	00913423          	sd	s1,8(sp)
    80004800:	02010413          	addi	s0,sp,32
    80004804:	00050493          	mv	s1,a0
    userMain();
    80004808:	00000097          	auipc	ra,0x0
    8000480c:	e94080e7          	jalr	-364(ra) # 8000469c <_Z8userMainv>
    ((Semaphore*)sem)->signal();
    80004810:	00048513          	mv	a0,s1
    80004814:	00001097          	auipc	ra,0x1
    80004818:	280080e7          	jalr	640(ra) # 80005a94 <_ZN9Semaphore6signalEv>
}
    8000481c:	01813083          	ld	ra,24(sp)
    80004820:	01013403          	ld	s0,16(sp)
    80004824:	00813483          	ld	s1,8(sp)
    80004828:	02010113          	addi	sp,sp,32
    8000482c:	00008067          	ret

0000000080004830 <main>:

int main()
{
    80004830:	fc010113          	addi	sp,sp,-64
    80004834:	02113c23          	sd	ra,56(sp)
    80004838:	02813823          	sd	s0,48(sp)
    8000483c:	02913423          	sd	s1,40(sp)
    80004840:	03213023          	sd	s2,32(sp)
    80004844:	04010413          	addi	s0,sp,64
    Riscv::w_stvec((uint64)&Riscv::supervisorTrap);
    80004848:	ffffc797          	auipc	a5,0xffffc
    8000484c:	7f878793          	addi	a5,a5,2040 # 80001040 <_ZN5Riscv14supervisorTrapEv>
    return stvec;
}

inline void Riscv::w_stvec(uint64 stvec)
{
    asm volatile ("csrw stvec, %[stvec]" : : [stvec] "r"(stvec));
    80004850:	10579073          	csrw	stvec,a5
    static size_t mem_get_largest_free_block();

    static void tryToJoin(Chunk *curr);

    static void initMem(){
        size_t memStart = ((size_t)HEAP_START_ADDR + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE * MEM_BLOCK_SIZE;
    80004854:	00006797          	auipc	a5,0x6
    80004858:	a9c7b783          	ld	a5,-1380(a5) # 8000a2f0 <HEAP_START_ADDR>
    8000485c:	03f78793          	addi	a5,a5,63
    80004860:	fc07f713          	andi	a4,a5,-64
        size_t memEnd = (size_t)HEAP_END_ADDR-((size_t)HEAP_END_ADDR % MEM_BLOCK_SIZE);
    80004864:	00006797          	auipc	a5,0x6
    80004868:	a847b783          	ld	a5,-1404(a5) # 8000a2e8 <HEAP_END_ADDR>
    8000486c:	fc07f793          	andi	a5,a5,-64
        head = (Chunk*)memStart;
    80004870:	00006697          	auipc	a3,0x6
    80004874:	e1068693          	addi	a3,a3,-496 # 8000a680 <_ZN11MemoryAlloc4headE>
    80004878:	00e6b023          	sd	a4,0(a3)
        head->next = nullptr;
    8000487c:	00073023          	sd	zero,0(a4)
        head->size = ((char*)memEnd - (char*)memStart);
    80004880:	0006b683          	ld	a3,0(a3)
    80004884:	40e787b3          	sub	a5,a5,a4
    80004888:	00f6b423          	sd	a5,8(a3)

        freeMemory = head->size;
    8000488c:	00006717          	auipc	a4,0x6
    80004890:	def73623          	sd	a5,-532(a4) # 8000a678 <_ZN11MemoryAlloc10freeMemoryE>
        largestFreeBlock = head->size;
    80004894:	00006717          	auipc	a4,0x6
    80004898:	dcf73e23          	sd	a5,-548(a4) # 8000a670 <_ZN11MemoryAlloc16largestFreeBlockE>
    MemoryAlloc::initMem();

    // prva nit ustvari sluzi da mi obmota kontrolni tok ovog main-a
    TCB* mainThread = TCB::createThread(nullptr, nullptr, nullptr);
    8000489c:	00000613          	li	a2,0
    800048a0:	00000593          	li	a1,0
    800048a4:	00000513          	li	a0,0
    800048a8:	00001097          	auipc	ra,0x1
    800048ac:	390080e7          	jalr	912(ra) # 80005c38 <_ZN3TCB12createThreadEPFvPvES0_Pm>
    TCB::running = mainThread;
    800048b0:	00006797          	auipc	a5,0x6
    800048b4:	dea7b423          	sd	a0,-536(a5) # 8000a698 <_ZN3TCB7runningE>
    
    // semafor kojim sinhronizujemo zavrsetak userMain-a
    Semaphore* userMainSem = new Semaphore(0);
    800048b8:	01000513          	li	a0,16
    800048bc:	00001097          	auipc	ra,0x1
    800048c0:	f74080e7          	jalr	-140(ra) # 80005830 <_Znwm>
    800048c4:	00050493          	mv	s1,a0
    800048c8:	00000593          	li	a1,0
    800048cc:	00001097          	auipc	ra,0x1
    800048d0:	164080e7          	jalr	356(ra) # 80005a30 <_ZN9SemaphoreC1Ei>
    Thread userThread(userMainWrapper, userMainSem);
    800048d4:	00048613          	mv	a2,s1
    800048d8:	00000597          	auipc	a1,0x0
    800048dc:	f1858593          	addi	a1,a1,-232 # 800047f0 <_Z15userMainWrapperPv>
    800048e0:	fc040513          	addi	a0,s0,-64
    800048e4:	00001097          	auipc	ra,0x1
    800048e8:	06c080e7          	jalr	108(ra) # 80005950 <_ZN6ThreadC1EPFvPvES0_>
    userThread.start();
    800048ec:	fc040513          	addi	a0,s0,-64
    800048f0:	00001097          	auipc	ra,0x1
    800048f4:	0c8080e7          	jalr	200(ra) # 800059b8 <_ZN6Thread5startEv>
    userThread.ping();
    800048f8:	fc040513          	addi	a0,s0,-64
    800048fc:	00001097          	auipc	ra,0x1
    80004900:	214080e7          	jalr	532(ra) # 80005b10 <_ZN6Thread4pingEv>
    userMainSem->wait();
    80004904:	00048513          	mv	a0,s1
    80004908:	00001097          	auipc	ra,0x1
    8000490c:	160080e7          	jalr	352(ra) # 80005a68 <_ZN9Semaphore4waitEv>
    80004910:	03c0006f          	j	8000494c <main+0x11c>
    Semaphore* userMainSem = new Semaphore(0);
    80004914:	00050913          	mv	s2,a0
    80004918:	00048513          	mv	a0,s1
    8000491c:	00001097          	auipc	ra,0x1
    80004920:	f64080e7          	jalr	-156(ra) # 80005880 <_ZdlPv>
    80004924:	00090513          	mv	a0,s2
    80004928:	00007097          	auipc	ra,0x7
    8000492c:	e80080e7          	jalr	-384(ra) # 8000b7a8 <_Unwind_Resume>
    Thread userThread(userMainWrapper, userMainSem);
    80004930:	00050493          	mv	s1,a0
    80004934:	fc040513          	addi	a0,s0,-64
    80004938:	00001097          	auipc	ra,0x1
    8000493c:	e70080e7          	jalr	-400(ra) # 800057a8 <_ZN6ThreadD1Ev>
    80004940:	00048513          	mv	a0,s1
    80004944:	00007097          	auipc	ra,0x7
    80004948:	e64080e7          	jalr	-412(ra) # 8000b7a8 <_Unwind_Resume>
    8000494c:	fc040513          	addi	a0,s0,-64
    80004950:	00001097          	auipc	ra,0x1
    80004954:	e58080e7          	jalr	-424(ra) # 800057a8 <_ZN6ThreadD1Ev>

    return 0;
}
    80004958:	00000513          	li	a0,0
    8000495c:	03813083          	ld	ra,56(sp)
    80004960:	03013403          	ld	s0,48(sp)
    80004964:	02813483          	ld	s1,40(sp)
    80004968:	02013903          	ld	s2,32(sp)
    8000496c:	04010113          	addi	sp,sp,64
    80004970:	00008067          	ret

0000000080004974 <_ZN11MemoryAllocC1Ev>:

MemoryAlloc::Chunk *MemoryAlloc::head = nullptr;
size_t MemoryAlloc::freeMemory = 0;
size_t MemoryAlloc::largestFreeBlock = 0;

MemoryAlloc::MemoryAlloc() {}
    80004974:	ff010113          	addi	sp,sp,-16
    80004978:	00813423          	sd	s0,8(sp)
    8000497c:	01010413          	addi	s0,sp,16
    80004980:	00813403          	ld	s0,8(sp)
    80004984:	01010113          	addi	sp,sp,16
    80004988:	00008067          	ret

000000008000498c <_ZN11MemoryAlloc11getInstanceEv>:

MemoryAlloc &MemoryAlloc::getInstance() {
    8000498c:	ff010113          	addi	sp,sp,-16
    80004990:	00813423          	sd	s0,8(sp)
    80004994:	01010413          	addi	s0,sp,16
    static MemoryAlloc instance;
    80004998:	00006797          	auipc	a5,0x6
    8000499c:	cc87c783          	lbu	a5,-824(a5) # 8000a660 <_ZGVZN11MemoryAlloc11getInstanceEvE8instance>
    800049a0:	00079863          	bnez	a5,800049b0 <_ZN11MemoryAlloc11getInstanceEv+0x24>
    800049a4:	00100793          	li	a5,1
    800049a8:	00006717          	auipc	a4,0x6
    800049ac:	caf70c23          	sb	a5,-840(a4) # 8000a660 <_ZGVZN11MemoryAlloc11getInstanceEvE8instance>
    return instance;
}
    800049b0:	00006517          	auipc	a0,0x6
    800049b4:	cb850513          	addi	a0,a0,-840 # 8000a668 <_ZZN11MemoryAlloc11getInstanceEvE8instance>
    800049b8:	00813403          	ld	s0,8(sp)
    800049bc:	01010113          	addi	sp,sp,16
    800049c0:	00008067          	ret

00000000800049c4 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>:
    }
    freeMemory -= curr->size + MEM_BLOCK_SIZE;
    updateLargest();
    return (char*)curr + MEM_BLOCK_SIZE;
}
void MemoryAlloc::tryToJoin(Chunk *curr) {
    800049c4:	ff010113          	addi	sp,sp,-16
    800049c8:	00813423          	sd	s0,8(sp)
    800049cc:	01010413          	addi	s0,sp,16
    800049d0:	01c0006f          	j	800049ec <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x28>
    while (curr && curr->next &&
           (char*)curr + MEM_BLOCK_SIZE + curr->size == (char*)curr->next) {
        curr->size += MEM_BLOCK_SIZE + curr->next->size;
    800049d4:	00873683          	ld	a3,8(a4)
    800049d8:	00d787b3          	add	a5,a5,a3
    800049dc:	04078793          	addi	a5,a5,64
    800049e0:	00f53423          	sd	a5,8(a0)
        curr->next = curr->next->next;
    800049e4:	00073783          	ld	a5,0(a4)
    800049e8:	00f53023          	sd	a5,0(a0)
    while (curr && curr->next &&
    800049ec:	00050e63          	beqz	a0,80004a08 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x44>
    800049f0:	00053703          	ld	a4,0(a0)
    800049f4:	00070a63          	beqz	a4,80004a08 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x44>
           (char*)curr + MEM_BLOCK_SIZE + curr->size == (char*)curr->next) {
    800049f8:	00853783          	ld	a5,8(a0)
    800049fc:	04078693          	addi	a3,a5,64
    80004a00:	00d506b3          	add	a3,a0,a3
    while (curr && curr->next &&
    80004a04:	fcd708e3          	beq	a4,a3,800049d4 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x10>
    }
}
    80004a08:	00813403          	ld	s0,8(sp)
    80004a0c:	01010113          	addi	sp,sp,16
    80004a10:	00008067          	ret

0000000080004a14 <_ZN11MemoryAlloc13updateLargestEv>:
        tryToJoin(curr);
    }
    updateLargest();
    return 0;
}
void MemoryAlloc::updateLargest() {
    80004a14:	ff010113          	addi	sp,sp,-16
    80004a18:	00813423          	sd	s0,8(sp)
    80004a1c:	01010413          	addi	s0,sp,16
    size_t largest = 0;
    for (Chunk *curr = head; curr != nullptr; curr = curr->next) {
    80004a20:	00006797          	auipc	a5,0x6
    80004a24:	c607b783          	ld	a5,-928(a5) # 8000a680 <_ZN11MemoryAlloc4headE>
    size_t largest = 0;
    80004a28:	00000693          	li	a3,0
    80004a2c:	0080006f          	j	80004a34 <_ZN11MemoryAlloc13updateLargestEv+0x20>
    for (Chunk *curr = head; curr != nullptr; curr = curr->next) {
    80004a30:	0007b783          	ld	a5,0(a5)
    80004a34:	00078a63          	beqz	a5,80004a48 <_ZN11MemoryAlloc13updateLargestEv+0x34>
        if (curr->size > largest)
    80004a38:	0087b703          	ld	a4,8(a5)
    80004a3c:	fee6fae3          	bgeu	a3,a4,80004a30 <_ZN11MemoryAlloc13updateLargestEv+0x1c>
            largest = curr->size;
    80004a40:	00070693          	mv	a3,a4
    80004a44:	fedff06f          	j	80004a30 <_ZN11MemoryAlloc13updateLargestEv+0x1c>
    }
    largestFreeBlock = largest;
    80004a48:	00006797          	auipc	a5,0x6
    80004a4c:	c2d7b423          	sd	a3,-984(a5) # 8000a670 <_ZN11MemoryAlloc16largestFreeBlockE>
}
    80004a50:	00813403          	ld	s0,8(sp)
    80004a54:	01010113          	addi	sp,sp,16
    80004a58:	00008067          	ret

0000000080004a5c <_ZN11MemoryAlloc9mem_allocEm>:
void* MemoryAlloc::mem_alloc(size_t size) {
    80004a5c:	fe010113          	addi	sp,sp,-32
    80004a60:	00113c23          	sd	ra,24(sp)
    80004a64:	00813823          	sd	s0,16(sp)
    80004a68:	00913423          	sd	s1,8(sp)
    80004a6c:	02010413          	addi	s0,sp,32
    if (size == 0 || !head) return nullptr;
    80004a70:	0c058863          	beqz	a1,80004b40 <_ZN11MemoryAlloc9mem_allocEm+0xe4>
    80004a74:	00006497          	auipc	s1,0x6
    80004a78:	c0c4b483          	ld	s1,-1012(s1) # 8000a680 <_ZN11MemoryAlloc4headE>
    80004a7c:	08048063          	beqz	s1,80004afc <_ZN11MemoryAlloc9mem_allocEm+0xa0>
    size = size * MEM_BLOCK_SIZE;
    80004a80:	00659593          	slli	a1,a1,0x6
    Chunk* prev = nullptr;
    80004a84:	00000713          	li	a4,0
    while (curr && curr->size < size) {
    80004a88:	00048c63          	beqz	s1,80004aa0 <_ZN11MemoryAlloc9mem_allocEm+0x44>
    80004a8c:	0084b783          	ld	a5,8(s1)
    80004a90:	00b7f863          	bgeu	a5,a1,80004aa0 <_ZN11MemoryAlloc9mem_allocEm+0x44>
        prev = curr;
    80004a94:	00048713          	mv	a4,s1
        curr = curr->next;
    80004a98:	0004b483          	ld	s1,0(s1)
    while (curr && curr->size < size) {
    80004a9c:	fedff06f          	j	80004a88 <_ZN11MemoryAlloc9mem_allocEm+0x2c>
    if (!curr) return nullptr; 
    80004aa0:	04048e63          	beqz	s1,80004afc <_ZN11MemoryAlloc9mem_allocEm+0xa0>
    if (curr->size >= size + MEM_BLOCK_SIZE) {
    80004aa4:	0084b783          	ld	a5,8(s1)
    80004aa8:	04058693          	addi	a3,a1,64
    80004aac:	06d7ea63          	bltu	a5,a3,80004b20 <_ZN11MemoryAlloc9mem_allocEm+0xc4>
        Chunk* newChunk = (Chunk*)((char*)curr + MEM_BLOCK_SIZE + size);
    80004ab0:	00d486b3          	add	a3,s1,a3
        newChunk->size = curr->size - size - MEM_BLOCK_SIZE;
    80004ab4:	40b787b3          	sub	a5,a5,a1
    80004ab8:	fc078793          	addi	a5,a5,-64
    80004abc:	00f6b423          	sd	a5,8(a3)
        newChunk->next = curr->next;
    80004ac0:	0004b783          	ld	a5,0(s1)
    80004ac4:	00f6b023          	sd	a5,0(a3)
        curr->size = size;
    80004ac8:	00b4b423          	sd	a1,8(s1)
        if (prev) prev->next = newChunk;
    80004acc:	04070463          	beqz	a4,80004b14 <_ZN11MemoryAlloc9mem_allocEm+0xb8>
    80004ad0:	00d73023          	sd	a3,0(a4)
    freeMemory -= curr->size + MEM_BLOCK_SIZE;
    80004ad4:	0084b683          	ld	a3,8(s1)
    80004ad8:	00006717          	auipc	a4,0x6
    80004adc:	ba070713          	addi	a4,a4,-1120 # 8000a678 <_ZN11MemoryAlloc10freeMemoryE>
    80004ae0:	00073783          	ld	a5,0(a4)
    80004ae4:	40d787b3          	sub	a5,a5,a3
    80004ae8:	fc078793          	addi	a5,a5,-64
    80004aec:	00f73023          	sd	a5,0(a4)
    updateLargest();
    80004af0:	00000097          	auipc	ra,0x0
    80004af4:	f24080e7          	jalr	-220(ra) # 80004a14 <_ZN11MemoryAlloc13updateLargestEv>
    return (char*)curr + MEM_BLOCK_SIZE;
    80004af8:	04048493          	addi	s1,s1,64
}
    80004afc:	00048513          	mv	a0,s1
    80004b00:	01813083          	ld	ra,24(sp)
    80004b04:	01013403          	ld	s0,16(sp)
    80004b08:	00813483          	ld	s1,8(sp)
    80004b0c:	02010113          	addi	sp,sp,32
    80004b10:	00008067          	ret
        else head = newChunk;
    80004b14:	00006797          	auipc	a5,0x6
    80004b18:	b6d7b623          	sd	a3,-1172(a5) # 8000a680 <_ZN11MemoryAlloc4headE>
    80004b1c:	fb9ff06f          	j	80004ad4 <_ZN11MemoryAlloc9mem_allocEm+0x78>
        if (prev) prev->next = curr->next;
    80004b20:	00070863          	beqz	a4,80004b30 <_ZN11MemoryAlloc9mem_allocEm+0xd4>
    80004b24:	0004b783          	ld	a5,0(s1)
    80004b28:	00f73023          	sd	a5,0(a4)
    80004b2c:	fa9ff06f          	j	80004ad4 <_ZN11MemoryAlloc9mem_allocEm+0x78>
        else head = curr->next;
    80004b30:	0004b783          	ld	a5,0(s1)
    80004b34:	00006717          	auipc	a4,0x6
    80004b38:	b4f73623          	sd	a5,-1204(a4) # 8000a680 <_ZN11MemoryAlloc4headE>
    80004b3c:	f99ff06f          	j	80004ad4 <_ZN11MemoryAlloc9mem_allocEm+0x78>
    if (size == 0 || !head) return nullptr;
    80004b40:	00000493          	li	s1,0
    80004b44:	fb9ff06f          	j	80004afc <_ZN11MemoryAlloc9mem_allocEm+0xa0>

0000000080004b48 <_ZN11MemoryAlloc8mem_freeEPv>:
    if (mem == nullptr || (char*)mem < HEAP_START_ADDR || (char*)mem >= HEAP_END_ADDR)
    80004b48:	0c050a63          	beqz	a0,80004c1c <_ZN11MemoryAlloc8mem_freeEPv+0xd4>
    80004b4c:	00005797          	auipc	a5,0x5
    80004b50:	7a47b783          	ld	a5,1956(a5) # 8000a2f0 <HEAP_START_ADDR>
    80004b54:	0cf56863          	bltu	a0,a5,80004c24 <_ZN11MemoryAlloc8mem_freeEPv+0xdc>
    80004b58:	00005797          	auipc	a5,0x5
    80004b5c:	7907b783          	ld	a5,1936(a5) # 8000a2e8 <HEAP_END_ADDR>
    80004b60:	0cf57663          	bgeu	a0,a5,80004c2c <_ZN11MemoryAlloc8mem_freeEPv+0xe4>
int MemoryAlloc::mem_free(void *mem) {
    80004b64:	fe010113          	addi	sp,sp,-32
    80004b68:	00113c23          	sd	ra,24(sp)
    80004b6c:	00813823          	sd	s0,16(sp)
    80004b70:	00913423          	sd	s1,8(sp)
    80004b74:	02010413          	addi	s0,sp,32
    Chunk *blk = (Chunk*)((char*)mem - MEM_BLOCK_SIZE);
    80004b78:	fc050493          	addi	s1,a0,-64
    if (!head || blk < head) {
    80004b7c:	00006797          	auipc	a5,0x6
    80004b80:	b047b783          	ld	a5,-1276(a5) # 8000a680 <_ZN11MemoryAlloc4headE>
    80004b84:	00078463          	beqz	a5,80004b8c <_ZN11MemoryAlloc8mem_freeEPv+0x44>
    80004b88:	06f4fc63          	bgeu	s1,a5,80004c00 <_ZN11MemoryAlloc8mem_freeEPv+0xb8>
        blk->next = head;
    80004b8c:	fcf53023          	sd	a5,-64(a0)
        head = blk;
    80004b90:	00006797          	auipc	a5,0x6
    80004b94:	ae97b823          	sd	s1,-1296(a5) # 8000a680 <_ZN11MemoryAlloc4headE>
    freeMemory += blk->size + MEM_BLOCK_SIZE;
    80004b98:	fc853783          	ld	a5,-56(a0)
    80004b9c:	00006717          	auipc	a4,0x6
    80004ba0:	adc70713          	addi	a4,a4,-1316 # 8000a678 <_ZN11MemoryAlloc10freeMemoryE>
    80004ba4:	00073683          	ld	a3,0(a4)
    80004ba8:	00d787b3          	add	a5,a5,a3
    80004bac:	04078793          	addi	a5,a5,64
    80004bb0:	00f73023          	sd	a5,0(a4)
    tryToJoin(blk);
    80004bb4:	00048513          	mv	a0,s1
    80004bb8:	00000097          	auipc	ra,0x0
    80004bbc:	e0c080e7          	jalr	-500(ra) # 800049c4 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>
    if (blk != head) {
    80004bc0:	00006797          	auipc	a5,0x6
    80004bc4:	ac07b783          	ld	a5,-1344(a5) # 8000a680 <_ZN11MemoryAlloc4headE>
    80004bc8:	00978c63          	beq	a5,s1,80004be0 <_ZN11MemoryAlloc8mem_freeEPv+0x98>
        while (curr->next != blk) curr = curr->next;
    80004bcc:	00078513          	mv	a0,a5
    80004bd0:	0007b783          	ld	a5,0(a5)
    80004bd4:	fe979ce3          	bne	a5,s1,80004bcc <_ZN11MemoryAlloc8mem_freeEPv+0x84>
        tryToJoin(curr);
    80004bd8:	00000097          	auipc	ra,0x0
    80004bdc:	dec080e7          	jalr	-532(ra) # 800049c4 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>
    updateLargest();
    80004be0:	00000097          	auipc	ra,0x0
    80004be4:	e34080e7          	jalr	-460(ra) # 80004a14 <_ZN11MemoryAlloc13updateLargestEv>
    return 0;
    80004be8:	00000513          	li	a0,0
}
    80004bec:	01813083          	ld	ra,24(sp)
    80004bf0:	01013403          	ld	s0,16(sp)
    80004bf4:	00813483          	ld	s1,8(sp)
    80004bf8:	02010113          	addi	sp,sp,32
    80004bfc:	00008067          	ret
        while (curr->next && curr->next < blk) {
    80004c00:	00078713          	mv	a4,a5
    80004c04:	0007b783          	ld	a5,0(a5)
    80004c08:	00078463          	beqz	a5,80004c10 <_ZN11MemoryAlloc8mem_freeEPv+0xc8>
    80004c0c:	fe97eae3          	bltu	a5,s1,80004c00 <_ZN11MemoryAlloc8mem_freeEPv+0xb8>
        blk->next = curr->next;
    80004c10:	fcf53023          	sd	a5,-64(a0)
        curr->next = blk;
    80004c14:	00973023          	sd	s1,0(a4)
    80004c18:	f81ff06f          	j	80004b98 <_ZN11MemoryAlloc8mem_freeEPv+0x50>
        return -1;
    80004c1c:	fff00513          	li	a0,-1
    80004c20:	00008067          	ret
    80004c24:	fff00513          	li	a0,-1
    80004c28:	00008067          	ret
    80004c2c:	fff00513          	li	a0,-1
}
    80004c30:	00008067          	ret

0000000080004c34 <_ZN11MemoryAlloc18mem_get_free_spaceEv>:

size_t MemoryAlloc::mem_get_free_space() {
    80004c34:	ff010113          	addi	sp,sp,-16
    80004c38:	00813423          	sd	s0,8(sp)
    80004c3c:	01010413          	addi	s0,sp,16
    return freeMemory;
}
    80004c40:	00006517          	auipc	a0,0x6
    80004c44:	a3853503          	ld	a0,-1480(a0) # 8000a678 <_ZN11MemoryAlloc10freeMemoryE>
    80004c48:	00813403          	ld	s0,8(sp)
    80004c4c:	01010113          	addi	sp,sp,16
    80004c50:	00008067          	ret

0000000080004c54 <_ZN11MemoryAlloc26mem_get_largest_free_blockEv>:

size_t MemoryAlloc::mem_get_largest_free_block() {
    80004c54:	ff010113          	addi	sp,sp,-16
    80004c58:	00813423          	sd	s0,8(sp)
    80004c5c:	01010413          	addi	s0,sp,16
    return largestFreeBlock;
}
    80004c60:	00006517          	auipc	a0,0x6
    80004c64:	a1053503          	ld	a0,-1520(a0) # 8000a670 <_ZN11MemoryAlloc16largestFreeBlockE>
    80004c68:	00813403          	ld	s0,8(sp)
    80004c6c:	01010113          	addi	sp,sp,16
    80004c70:	00008067          	ret

0000000080004c74 <_Z12_printStringPKc>:
#include "../h/print.hpp"
#include "../h/riscv.hpp"
#include "../lib/console.h"

void _printString(char const *string)
{
    80004c74:	fe010113          	addi	sp,sp,-32
    80004c78:	00113c23          	sd	ra,24(sp)
    80004c7c:	00813823          	sd	s0,16(sp)
    80004c80:	00913423          	sd	s1,8(sp)
    80004c84:	02010413          	addi	s0,sp,32
    80004c88:	00050493          	mv	s1,a0
    80004c8c:	0100006f          	j	80004c9c <_Z12_printStringPKc+0x28>
    while (*string != '\0')
    {
        __putc(*string);
    80004c90:	00003097          	auipc	ra,0x3
    80004c94:	24c080e7          	jalr	588(ra) # 80007edc <__putc>
        string++;
    80004c98:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    80004c9c:	0004c503          	lbu	a0,0(s1)
    80004ca0:	fe0518e3          	bnez	a0,80004c90 <_Z12_printStringPKc+0x1c>
    }
}
    80004ca4:	01813083          	ld	ra,24(sp)
    80004ca8:	01013403          	ld	s0,16(sp)
    80004cac:	00813483          	ld	s1,8(sp)
    80004cb0:	02010113          	addi	sp,sp,32
    80004cb4:	00008067          	ret

0000000080004cb8 <_Z13_printIntegermi>:

void _printInteger(uint64 integer, int base)
{
    80004cb8:	fd010113          	addi	sp,sp,-48
    80004cbc:	02113423          	sd	ra,40(sp)
    80004cc0:	02813023          	sd	s0,32(sp)
    80004cc4:	00913c23          	sd	s1,24(sp)
    80004cc8:	03010413          	addi	s0,sp,48
    {
        neg = 1;
        x = -integer;
    } else
    {
        x = integer;
    80004ccc:	0005051b          	sext.w	a0,a0
    }

    i = 0;
    80004cd0:	00000493          	li	s1,0
    do
    {
        buf[i++] = digits[x % base];
    80004cd4:	0005871b          	sext.w	a4,a1
    80004cd8:	02b576bb          	remuw	a3,a0,a1
    80004cdc:	02069613          	slli	a2,a3,0x20
    80004ce0:	02065613          	srli	a2,a2,0x20
    80004ce4:	00004697          	auipc	a3,0x4
    80004ce8:	95468693          	addi	a3,a3,-1708 # 80008638 <_ZZ13_printIntegermiE6digits>
    80004cec:	00c686b3          	add	a3,a3,a2
    80004cf0:	0006c683          	lbu	a3,0(a3)
    80004cf4:	fe040613          	addi	a2,s0,-32
    80004cf8:	009607b3          	add	a5,a2,s1
    80004cfc:	0014849b          	addiw	s1,s1,1
    80004d00:	fed78823          	sb	a3,-16(a5)
    } while ((x /= base) != 0);
    80004d04:	0005069b          	sext.w	a3,a0
    80004d08:	02b5553b          	divuw	a0,a0,a1
    80004d0c:	fce6f4e3          	bgeu	a3,a4,80004cd4 <_Z13_printIntegermi+0x1c>
    80004d10:	0180006f          	j	80004d28 <_Z13_printIntegermi+0x70>
    if (neg)
        buf[i++] = '-';

    while (--i >= 0) { __putc(buf[i]); }
    80004d14:	fe040793          	addi	a5,s0,-32
    80004d18:	009787b3          	add	a5,a5,s1
    80004d1c:	ff07c503          	lbu	a0,-16(a5)
    80004d20:	00003097          	auipc	ra,0x3
    80004d24:	1bc080e7          	jalr	444(ra) # 80007edc <__putc>
    80004d28:	fff4849b          	addiw	s1,s1,-1
    80004d2c:	fe04d4e3          	bgez	s1,80004d14 <_Z13_printIntegermi+0x5c>
    80004d30:	02813083          	ld	ra,40(sp)
    80004d34:	02013403          	ld	s0,32(sp)
    80004d38:	01813483          	ld	s1,24(sp)
    80004d3c:	03010113          	addi	sp,sp,48
    80004d40:	00008067          	ret

0000000080004d44 <_ZN5Riscv10popSppSpieEv>:
#include "../h/MemoryAlloc.hpp"
#include "../h/print.hpp"
#include "../h/Semaphore.hpp"

void Riscv::popSppSpie()
{
    80004d44:	ff010113          	addi	sp,sp,-16
    80004d48:	00813423          	sd	s0,8(sp)
    80004d4c:	01010413          	addi	s0,sp,16
    asm volatile ("csrs sstatus, %[mask]" : : [mask] "r"(mask));
}

inline void Riscv::mc_sstatus(uint64 mask)
{
    asm volatile ("csrc sstatus, %[mask]" : : [mask] "r"(mask));
    80004d50:	10000793          	li	a5,256
    80004d54:	1007b073          	csrc	sstatus,a5
    mc_sstatus(SSTATUS_SPP);
    asm volatile("csrw sepc, ra");
    80004d58:	14109073          	csrw	sepc,ra
    asm volatile("sret");
    80004d5c:	10200073          	sret
}
    80004d60:	00813403          	ld	s0,8(sp)
    80004d64:	01010113          	addi	sp,sp,16
    80004d68:	00008067          	ret

0000000080004d6c <_ZN5Riscv20handleSupervisorTrapEv>:

void Riscv::handleSupervisorTrap()
{
    80004d6c:	f4010113          	addi	sp,sp,-192
    80004d70:	0a113c23          	sd	ra,184(sp)
    80004d74:	0a813823          	sd	s0,176(sp)
    80004d78:	0a913423          	sd	s1,168(sp)
    80004d7c:	0c010413          	addi	s0,sp,192
    asm volatile ("csrr %[sepc], sepc" : [sepc] "=r"(sepc));
    80004d80:	141027f3          	csrr	a5,sepc
    80004d84:	f4f43c23          	sd	a5,-168(s0)
    return sepc;
    80004d88:	f5843783          	ld	a5,-168(s0)
    uint64 volatile sepc = r_sepc();
    80004d8c:	fcf43c23          	sd	a5,-40(s0)
}

inline uint64 Riscv::r_sstatus()
{
    uint64 volatile sstatus;
    asm volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    80004d90:	100027f3          	csrr	a5,sstatus
    80004d94:	f4f43823          	sd	a5,-176(s0)
    return sstatus;
    80004d98:	f5043783          	ld	a5,-176(s0)
    uint64 volatile sstatus = r_sstatus();
    80004d9c:	fcf43823          	sd	a5,-48(s0)
    asm volatile ("csrr %[scause], scause" : [scause] "=r"(scause));
    80004da0:	142027f3          	csrr	a5,scause
    80004da4:	f4f43423          	sd	a5,-184(s0)
    return scause;
    80004da8:	f4843483          	ld	s1,-184(s0)
    uint64 scause = r_scause();
    if (scause == 8 || scause == 9)
    80004dac:	ff848713          	addi	a4,s1,-8
    80004db0:	00100793          	li	a5,1
    80004db4:	06e7fc63          	bgeu	a5,a4,80004e2c <_ZN5Riscv20handleSupervisorTrapEv+0xc0>
                __putc(r_stack_reg(A1));
                break;
            }
        }
    }
    else if (scause == 0x8000000000000001UL)
    80004db8:	fff00793          	li	a5,-1
    80004dbc:	03f79793          	slli	a5,a5,0x3f
    80004dc0:	00178793          	addi	a5,a5,1
    80004dc4:	2af48663          	beq	s1,a5,80005070 <_ZN5Riscv20handleSupervisorTrapEv+0x304>
        // {
        //     TCB::timeSliceCounter = 0;
        //     TCB::dispatch();
        // }
    }
    else if (scause == 0x8000000000000009UL)
    80004dc8:	fff00793          	li	a5,-1
    80004dcc:	03f79793          	slli	a5,a5,0x3f
    80004dd0:	00978793          	addi	a5,a5,9
    80004dd4:	2cf48463          	beq	s1,a5,8000509c <_ZN5Riscv20handleSupervisorTrapEv+0x330>
        // interrupt: yes; cause code: supervisor external interrupt (PLIC; could be keyboard)
        console_handler();
    }
    else
    {
        _printString("Unhandled exception, SCAUSE: ");
    80004dd8:	00004517          	auipc	a0,0x4
    80004ddc:	87850513          	addi	a0,a0,-1928 # 80008650 <_ZZ13_printIntegermiE6digits+0x18>
    80004de0:	00000097          	auipc	ra,0x0
    80004de4:	e94080e7          	jalr	-364(ra) # 80004c74 <_Z12_printStringPKc>
        _printInteger(scause, 16);
    80004de8:	01000593          	li	a1,16
    80004dec:	00048513          	mv	a0,s1
    80004df0:	00000097          	auipc	ra,0x0
    80004df4:	ec8080e7          	jalr	-312(ra) # 80004cb8 <_Z13_printIntegermi>
        _printString(", SEPC: ");
    80004df8:	00004517          	auipc	a0,0x4
    80004dfc:	87850513          	addi	a0,a0,-1928 # 80008670 <_ZZ13_printIntegermiE6digits+0x38>
    80004e00:	00000097          	auipc	ra,0x0
    80004e04:	e74080e7          	jalr	-396(ra) # 80004c74 <_Z12_printStringPKc>
        _printInteger(sepc, 16);
    80004e08:	fd843503          	ld	a0,-40(s0)
    80004e0c:	01000593          	li	a1,16
    80004e10:	00000097          	auipc	ra,0x0
    80004e14:	ea8080e7          	jalr	-344(ra) # 80004cb8 <_Z13_printIntegermi>
        _printString("\n");
    80004e18:	00003517          	auipc	a0,0x3
    80004e1c:	6e050513          	addi	a0,a0,1760 # 800084f8 <_ZTV7WorkerD+0x168>
    80004e20:	00000097          	auipc	ra,0x0
    80004e24:	e54080e7          	jalr	-428(ra) # 80004c74 <_Z12_printStringPKc>
        while(1);
    80004e28:	0000006f          	j	80004e28 <_ZN5Riscv20handleSupervisorTrapEv+0xbc>
        sepc += 4;
    80004e2c:	fd843783          	ld	a5,-40(s0)
    80004e30:	00478793          	addi	a5,a5,4
    80004e34:	fcf43c23          	sd	a5,-40(s0)
};

inline uint64 Riscv::r_stack_reg(uint64 reg)
{
    uint64 volatile regValue;
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004e38:	05043783          	ld	a5,80(s0)
    80004e3c:	f6f43023          	sd	a5,-160(s0)
    return regValue;
    80004e40:	f6043783          	ld	a5,-160(s0)
        switch (call)
    80004e44:	04200713          	li	a4,66
    80004e48:	22f76863          	bltu	a4,a5,80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
    80004e4c:	00279793          	slli	a5,a5,0x2
    80004e50:	00004717          	auipc	a4,0x4
    80004e54:	82c70713          	addi	a4,a4,-2004 # 8000867c <_ZZ13_printIntegermiE6digits+0x44>
    80004e58:	00e787b3          	add	a5,a5,a4
    80004e5c:	0007a783          	lw	a5,0(a5)
    80004e60:	00e787b3          	add	a5,a5,a4
    80004e64:	00078067          	jr	a5
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004e68:	05843783          	ld	a5,88(s0)
    80004e6c:	f6f43423          	sd	a5,-152(s0)
    return regValue;
    80004e70:	f6843483          	ld	s1,-152(s0)
                if(TCB::running)TCB::running->addAllocBlocks(size);
    80004e74:	00006797          	auipc	a5,0x6
    80004e78:	8247b783          	ld	a5,-2012(a5) # 8000a698 <_ZN3TCB7runningE>
    80004e7c:	00078863          	beqz	a5,80004e8c <_ZN5Riscv20handleSupervisorTrapEv+0x120>
    void setPing(bool value){
        pinging=value;
    }

    void addAllocBlocks(size_t blocks){
        allocBlocks+=blocks;
    80004e80:	0387b703          	ld	a4,56(a5)
    80004e84:	00970733          	add	a4,a4,s1
    80004e88:	02e7bc23          	sd	a4,56(a5)
                void * ptr = MemoryAlloc::getInstance().mem_alloc(size);
    80004e8c:	00000097          	auipc	ra,0x0
    80004e90:	b00080e7          	jalr	-1280(ra) # 8000498c <_ZN11MemoryAlloc11getInstanceEv>
    80004e94:	00048593          	mv	a1,s1
    80004e98:	00000097          	auipc	ra,0x0
    80004e9c:	bc4080e7          	jalr	-1084(ra) # 80004a5c <_ZN11MemoryAlloc9mem_allocEm>
}

inline void Riscv::w_stack_reg(uint64 reg, uint64 value)
{
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004ea0:	04a43823          	sd	a0,80(s0)
}
    80004ea4:	1d40006f          	j	80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004ea8:	05843783          	ld	a5,88(s0)
    80004eac:	f6f43823          	sd	a5,-144(s0)
    return regValue;
    80004eb0:	f7043483          	ld	s1,-144(s0)
                int ret=MemoryAlloc::getInstance().mem_free(mem);
    80004eb4:	00000097          	auipc	ra,0x0
    80004eb8:	ad8080e7          	jalr	-1320(ra) # 8000498c <_ZN11MemoryAlloc11getInstanceEv>
    80004ebc:	00048513          	mv	a0,s1
    80004ec0:	00000097          	auipc	ra,0x0
    80004ec4:	c88080e7          	jalr	-888(ra) # 80004b48 <_ZN11MemoryAlloc8mem_freeEPv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004ec8:	04a43823          	sd	a0,80(s0)
}
    80004ecc:	1ac0006f          	j	80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
                size_t freeSpace=MemoryAlloc::getInstance().mem_get_free_space();
    80004ed0:	00000097          	auipc	ra,0x0
    80004ed4:	abc080e7          	jalr	-1348(ra) # 8000498c <_ZN11MemoryAlloc11getInstanceEv>
    80004ed8:	00000097          	auipc	ra,0x0
    80004edc:	d5c080e7          	jalr	-676(ra) # 80004c34 <_ZN11MemoryAlloc18mem_get_free_spaceEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004ee0:	04a43823          	sd	a0,80(s0)
}
    80004ee4:	1940006f          	j	80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
                size_t largestFreeBlock=MemoryAlloc::getInstance().mem_get_largest_free_block();
    80004ee8:	00000097          	auipc	ra,0x0
    80004eec:	aa4080e7          	jalr	-1372(ra) # 8000498c <_ZN11MemoryAlloc11getInstanceEv>
    80004ef0:	00000097          	auipc	ra,0x0
    80004ef4:	d64080e7          	jalr	-668(ra) # 80004c54 <_ZN11MemoryAlloc26mem_get_largest_free_blockEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004ef8:	04a43823          	sd	a0,80(s0)
}
    80004efc:	17c0006f          	j	80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004f00:	05843783          	ld	a5,88(s0)
    80004f04:	f8f43823          	sd	a5,-112(s0)
    return regValue;
    80004f08:	f9043483          	ld	s1,-112(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004f0c:	06043783          	ld	a5,96(s0)
    80004f10:	f8f43423          	sd	a5,-120(s0)
    return regValue;
    80004f14:	f8843503          	ld	a0,-120(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004f18:	06843783          	ld	a5,104(s0)
    80004f1c:	f8f43023          	sd	a5,-128(s0)
    return regValue;
    80004f20:	f8043583          	ld	a1,-128(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004f24:	07043783          	ld	a5,112(s0)
    80004f28:	f6f43c23          	sd	a5,-136(s0)
    return regValue;
    80004f2c:	f7843603          	ld	a2,-136(s0)
                TCB* thread = TCB::createThread((TCB::Body)start_routine, arg, (uint64*)stack);
    80004f30:	00001097          	auipc	ra,0x1
    80004f34:	d08080e7          	jalr	-760(ra) # 80005c38 <_ZN3TCB12createThreadEPFvPvES0_Pm>
                if (handle) *handle = (thread_t)thread;
    80004f38:	00048463          	beqz	s1,80004f40 <_ZN5Riscv20handleSupervisorTrapEv+0x1d4>
    80004f3c:	00a4b023          	sd	a0,0(s1)
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004f40:	00000793          	li	a5,0
    80004f44:	04f43823          	sd	a5,80(s0)
}
    80004f48:	1300006f          	j	80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
                TCB::exit();
    80004f4c:	00001097          	auipc	ra,0x1
    80004f50:	e70080e7          	jalr	-400(ra) # 80005dbc <_ZN3TCB4exitEv>
                break;
    80004f54:	1240006f          	j	80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
                TCB::dispatch();
    80004f58:	00001097          	auipc	ra,0x1
    80004f5c:	d74080e7          	jalr	-652(ra) # 80005ccc <_ZN3TCB8dispatchEv>
                break;
    80004f60:	1180006f          	j	80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004f64:	05843783          	ld	a5,88(s0)
    80004f68:	f8f43c23          	sd	a5,-104(s0)
    return regValue;
    80004f6c:	f9843503          	ld	a0,-104(s0)
                TCB::ping((TCB*)handle);
    80004f70:	00001097          	auipc	ra,0x1
    80004f74:	e8c080e7          	jalr	-372(ra) # 80005dfc <_ZN3TCB4pingEPS_>
                break;
    80004f78:	1000006f          	j	80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004f7c:	05843783          	ld	a5,88(s0)
    80004f80:	faf43423          	sd	a5,-88(s0)
    return regValue;
    80004f84:	fa843503          	ld	a0,-88(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004f88:	06043783          	ld	a5,96(s0)
    80004f8c:	faf43023          	sd	a5,-96(s0)
    return regValue;
    80004f90:	fa043583          	ld	a1,-96(s0)
                int ret = _Semaphore::createHandleSemaphore(handle, init);
    80004f94:	0005859b          	sext.w	a1,a1
    80004f98:	00000097          	auipc	ra,0x0
    80004f9c:	4a8080e7          	jalr	1192(ra) # 80005440 <_ZN10_Semaphore21createHandleSemaphoreEPPS_j>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004fa0:	04a43823          	sd	a0,80(s0)
}
    80004fa4:	0d40006f          	j	80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004fa8:	05843783          	ld	a5,88(s0)
    80004fac:	faf43823          	sd	a5,-80(s0)
    return regValue;
    80004fb0:	fb043483          	ld	s1,-80(s0)
                if (!sem) {
    80004fb4:	00049863          	bnez	s1,80004fc4 <_ZN5Riscv20handleSupervisorTrapEv+0x258>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004fb8:	fff00793          	li	a5,-1
    80004fbc:	04f43823          	sd	a5,80(s0)
}
    80004fc0:	0b80006f          	j	80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
                delete sem;
    80004fc4:	00048513          	mv	a0,s1
    80004fc8:	00000097          	auipc	ra,0x0
    80004fcc:	250080e7          	jalr	592(ra) # 80005218 <_ZN10_SemaphoreD1Ev>
    80004fd0:	00048513          	mv	a0,s1
    80004fd4:	00001097          	auipc	ra,0x1
    80004fd8:	8ac080e7          	jalr	-1876(ra) # 80005880 <_ZdlPv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004fdc:	00000793          	li	a5,0
    80004fe0:	04f43823          	sd	a5,80(s0)
}
    80004fe4:	0940006f          	j	80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004fe8:	05843783          	ld	a5,88(s0)
    80004fec:	faf43c23          	sd	a5,-72(s0)
    return regValue;
    80004ff0:	fb843503          	ld	a0,-72(s0)
                if (!sem) {
    80004ff4:	00051863          	bnez	a0,80005004 <_ZN5Riscv20handleSupervisorTrapEv+0x298>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004ff8:	fff00793          	li	a5,-1
    80004ffc:	04f43823          	sd	a5,80(s0)
}
    80005000:	0780006f          	j	80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
                int ret = sem->wait();
    80005004:	00000097          	auipc	ra,0x0
    80005008:	32c080e7          	jalr	812(ra) # 80005330 <_ZN10_Semaphore4waitEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    8000500c:	04a43823          	sd	a0,80(s0)
}
    80005010:	0680006f          	j	80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005014:	05843783          	ld	a5,88(s0)
    80005018:	fcf43023          	sd	a5,-64(s0)
    return regValue;
    8000501c:	fc043503          	ld	a0,-64(s0)
                if (!sem) {
    80005020:	00051863          	bnez	a0,80005030 <_ZN5Riscv20handleSupervisorTrapEv+0x2c4>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005024:	fff00793          	li	a5,-1
    80005028:	04f43823          	sd	a5,80(s0)
}
    8000502c:	04c0006f          	j	80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
                sem->signal();
    80005030:	00000097          	auipc	ra,0x0
    80005034:	3c8080e7          	jalr	968(ra) # 800053f8 <_ZN10_Semaphore6signalEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005038:	00000793          	li	a5,0
    8000503c:	04f43823          	sd	a5,80(s0)
}
    80005040:	0380006f          	j	80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
                char c = __getc();
    80005044:	00003097          	auipc	ra,0x3
    80005048:	ed4080e7          	jalr	-300(ra) # 80007f18 <__getc>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    8000504c:	04a43823          	sd	a0,80(s0)
}
    80005050:	0280006f          	j	80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005054:	05843783          	ld	a5,88(s0)
    80005058:	fcf43423          	sd	a5,-56(s0)
    return regValue;
    8000505c:	fc843503          	ld	a0,-56(s0)
                __putc(r_stack_reg(A1));
    80005060:	0ff57513          	andi	a0,a0,255
    80005064:	00003097          	auipc	ra,0x3
    80005068:	e78080e7          	jalr	-392(ra) # 80007edc <__putc>
                break;
    8000506c:	00c0006f          	j	80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
    asm volatile ("csrc sip, %[mask]" : : [mask] "r"(mask));
    80005070:	00200793          	li	a5,2
    80005074:	1447b073          	csrc	sip,a5
    }
    
    w_sstatus(sstatus);
    80005078:	fd043783          	ld	a5,-48(s0)
    asm volatile ("csrw sstatus, %[sstatus]" : : [sstatus] "r"(sstatus));
    8000507c:	10079073          	csrw	sstatus,a5
    w_sepc(sepc);
    80005080:	fd843783          	ld	a5,-40(s0)
    asm volatile ("csrw sepc, %[sepc]" : : [sepc] "r"(sepc));
    80005084:	14179073          	csrw	sepc,a5
    80005088:	0b813083          	ld	ra,184(sp)
    8000508c:	0b013403          	ld	s0,176(sp)
    80005090:	0a813483          	ld	s1,168(sp)
    80005094:	0c010113          	addi	sp,sp,192
    80005098:	00008067          	ret
        console_handler();
    8000509c:	00003097          	auipc	ra,0x3
    800050a0:	eb4080e7          	jalr	-332(ra) # 80007f50 <console_handler>
    800050a4:	fd5ff06f          	j	80005078 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>

00000000800050a8 <_Z41__static_initialization_and_destruction_0ii>:
}

void Scheduler::put(TCB *tcb)
{
    readyThreadQueue.addLast(tcb);
    800050a8:	ff010113          	addi	sp,sp,-16
    800050ac:	00813423          	sd	s0,8(sp)
    800050b0:	01010413          	addi	s0,sp,16
    800050b4:	00100793          	li	a5,1
    800050b8:	00f50863          	beq	a0,a5,800050c8 <_Z41__static_initialization_and_destruction_0ii+0x20>
    800050bc:	00813403          	ld	s0,8(sp)
    800050c0:	01010113          	addi	sp,sp,16
    800050c4:	00008067          	ret
    800050c8:	000107b7          	lui	a5,0x10
    800050cc:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    800050d0:	fef596e3          	bne	a1,a5,800050bc <_Z41__static_initialization_and_destruction_0ii+0x14>
        Elem *next;
        Elem(T* data,Elem *next):data(data),next(next){};
    };
    Elem *head,*tail;
public:
    List():head(0),tail(0){};
    800050d4:	00005797          	auipc	a5,0x5
    800050d8:	5fc78793          	addi	a5,a5,1532 # 8000a6d0 <_ZN9Scheduler16readyThreadQueueE>
    800050dc:	0007b023          	sd	zero,0(a5)
    800050e0:	0007b423          	sd	zero,8(a5)
    800050e4:	fd9ff06f          	j	800050bc <_Z41__static_initialization_and_destruction_0ii+0x14>

00000000800050e8 <_ZN9Scheduler3getEv>:
{
    800050e8:	fe010113          	addi	sp,sp,-32
    800050ec:	00113c23          	sd	ra,24(sp)
    800050f0:	00813823          	sd	s0,16(sp)
    800050f4:	00913423          	sd	s1,8(sp)
    800050f8:	02010413          	addi	s0,sp,32
            head=tail=elem;
        }
    }

    T* removeFirst(){
        if(!head){
    800050fc:	00005517          	auipc	a0,0x5
    80005100:	5d453503          	ld	a0,1492(a0) # 8000a6d0 <_ZN9Scheduler16readyThreadQueueE>
    80005104:	04050263          	beqz	a0,80005148 <_ZN9Scheduler3getEv+0x60>
            return 0;
        }
        else{
            Elem *elem=head;
            head=head->next;
    80005108:	00853783          	ld	a5,8(a0)
    8000510c:	00005717          	auipc	a4,0x5
    80005110:	5cf73223          	sd	a5,1476(a4) # 8000a6d0 <_ZN9Scheduler16readyThreadQueueE>
            if(!head){
    80005114:	02078463          	beqz	a5,8000513c <_ZN9Scheduler3getEv+0x54>
                tail=0;
            }
            T* ret=elem->data;
    80005118:	00053483          	ld	s1,0(a0)
            delete elem;
    8000511c:	00000097          	auipc	ra,0x0
    80005120:	764080e7          	jalr	1892(ra) # 80005880 <_ZdlPv>
}
    80005124:	00048513          	mv	a0,s1
    80005128:	01813083          	ld	ra,24(sp)
    8000512c:	01013403          	ld	s0,16(sp)
    80005130:	00813483          	ld	s1,8(sp)
    80005134:	02010113          	addi	sp,sp,32
    80005138:	00008067          	ret
                tail=0;
    8000513c:	00005797          	auipc	a5,0x5
    80005140:	5807be23          	sd	zero,1436(a5) # 8000a6d8 <_ZN9Scheduler16readyThreadQueueE+0x8>
    80005144:	fd5ff06f          	j	80005118 <_ZN9Scheduler3getEv+0x30>
            return 0;
    80005148:	00050493          	mv	s1,a0
    return readyThreadQueue.removeFirst();
    8000514c:	fd9ff06f          	j	80005124 <_ZN9Scheduler3getEv+0x3c>

0000000080005150 <_ZN9Scheduler3putEP3TCB>:
{
    80005150:	fe010113          	addi	sp,sp,-32
    80005154:	00113c23          	sd	ra,24(sp)
    80005158:	00813823          	sd	s0,16(sp)
    8000515c:	00913423          	sd	s1,8(sp)
    80005160:	02010413          	addi	s0,sp,32
    80005164:	00050493          	mv	s1,a0
        Elem *elem=new Elem(data,0);
    80005168:	01000513          	li	a0,16
    8000516c:	00000097          	auipc	ra,0x0
    80005170:	6c4080e7          	jalr	1732(ra) # 80005830 <_Znwm>
        Elem(T* data,Elem *next):data(data),next(next){};
    80005174:	00953023          	sd	s1,0(a0)
    80005178:	00053423          	sd	zero,8(a0)
        if(tail){
    8000517c:	00005797          	auipc	a5,0x5
    80005180:	55c7b783          	ld	a5,1372(a5) # 8000a6d8 <_ZN9Scheduler16readyThreadQueueE+0x8>
    80005184:	02078263          	beqz	a5,800051a8 <_ZN9Scheduler3putEP3TCB+0x58>
            tail->next=elem;
    80005188:	00a7b423          	sd	a0,8(a5)
            tail=elem;
    8000518c:	00005797          	auipc	a5,0x5
    80005190:	54a7b623          	sd	a0,1356(a5) # 8000a6d8 <_ZN9Scheduler16readyThreadQueueE+0x8>
    80005194:	01813083          	ld	ra,24(sp)
    80005198:	01013403          	ld	s0,16(sp)
    8000519c:	00813483          	ld	s1,8(sp)
    800051a0:	02010113          	addi	sp,sp,32
    800051a4:	00008067          	ret
            head=tail=elem;
    800051a8:	00005797          	auipc	a5,0x5
    800051ac:	52878793          	addi	a5,a5,1320 # 8000a6d0 <_ZN9Scheduler16readyThreadQueueE>
    800051b0:	00a7b423          	sd	a0,8(a5)
    800051b4:	00a7b023          	sd	a0,0(a5)
    800051b8:	fddff06f          	j	80005194 <_ZN9Scheduler3putEP3TCB+0x44>

00000000800051bc <_GLOBAL__sub_I__ZN9Scheduler16readyThreadQueueE>:
    800051bc:	ff010113          	addi	sp,sp,-16
    800051c0:	00113423          	sd	ra,8(sp)
    800051c4:	00813023          	sd	s0,0(sp)
    800051c8:	01010413          	addi	s0,sp,16
    800051cc:	000105b7          	lui	a1,0x10
    800051d0:	fff58593          	addi	a1,a1,-1 # ffff <_entry-0x7fff0001>
    800051d4:	00100513          	li	a0,1
    800051d8:	00000097          	auipc	ra,0x0
    800051dc:	ed0080e7          	jalr	-304(ra) # 800050a8 <_Z41__static_initialization_and_destruction_0ii>
    800051e0:	00813083          	ld	ra,8(sp)
    800051e4:	00013403          	ld	s0,0(sp)
    800051e8:	01010113          	addi	sp,sp,16
    800051ec:	00008067          	ret

00000000800051f0 <_ZN10_SemaphoreC1Ei>:
#include "../h/tcb.hpp"
#include "../h/scheduler.hpp"
#include "../h/MemoryAlloc.hpp"
#include "../h/syscall_cpp.hpp"

_Semaphore::_Semaphore(int init): value(init), closed(false), blockedQueue() {}
    800051f0:	ff010113          	addi	sp,sp,-16
    800051f4:	00813423          	sd	s0,8(sp)
    800051f8:	01010413          	addi	s0,sp,16
    800051fc:	00b52023          	sw	a1,0(a0)
    80005200:	00050223          	sb	zero,4(a0)
        Elem *next;
        Elem(T* data,Elem *next):data(data),next(next){};
    };
    Elem *head,*tail;
public:
    List():head(0),tail(0){};
    80005204:	00053423          	sd	zero,8(a0)
    80005208:	00053823          	sd	zero,16(a0)
    8000520c:	00813403          	ld	s0,8(sp)
    80005210:	01010113          	addi	sp,sp,16
    80005214:	00008067          	ret

0000000080005218 <_ZN10_SemaphoreD1Ev>:


_Semaphore::~_Semaphore() {
    80005218:	fe010113          	addi	sp,sp,-32
    8000521c:	00113c23          	sd	ra,24(sp)
    80005220:	00813823          	sd	s0,16(sp)
    80005224:	00913423          	sd	s1,8(sp)
    80005228:	01213023          	sd	s2,0(sp)
    8000522c:	02010413          	addi	s0,sp,32
    80005230:	00050913          	mv	s2,a0
    80005234:	0240006f          	j	80005258 <_ZN10_SemaphoreD1Ev+0x40>
            Elem *elem=head;
            head=head->next;
            if(!head){
                tail=0;
            }
            T* ret=elem->data;
    80005238:	00053483          	ld	s1,0(a0)
            delete elem;
    8000523c:	00000097          	auipc	ra,0x0
    80005240:	644080e7          	jalr	1604(ra) # 80005880 <_ZdlPv>
    while (TCB* t = blockedQueue.removeFirst()) {
    80005244:	02048c63          	beqz	s1,8000527c <_ZN10_SemaphoreD1Ev+0x64>
public:
    ~TCB() { delete stack; }

    bool isFinished() const { return finished; }

    void setFinished(bool value) { finished = value; }
    80005248:	02048823          	sb	zero,48(s1)
        t->setFinished(false);
        Scheduler::put(t);
    8000524c:	00048513          	mv	a0,s1
    80005250:	00000097          	auipc	ra,0x0
    80005254:	f00080e7          	jalr	-256(ra) # 80005150 <_ZN9Scheduler3putEP3TCB>
        if(!head){
    80005258:	00893503          	ld	a0,8(s2)
    8000525c:	00050c63          	beqz	a0,80005274 <_ZN10_SemaphoreD1Ev+0x5c>
            head=head->next;
    80005260:	00853783          	ld	a5,8(a0)
    80005264:	00f93423          	sd	a5,8(s2)
            if(!head){
    80005268:	fc0798e3          	bnez	a5,80005238 <_ZN10_SemaphoreD1Ev+0x20>
                tail=0;
    8000526c:	00093823          	sd	zero,16(s2)
    80005270:	fc9ff06f          	j	80005238 <_ZN10_SemaphoreD1Ev+0x20>
            return 0;
    80005274:	00050493          	mv	s1,a0
    80005278:	fcdff06f          	j	80005244 <_ZN10_SemaphoreD1Ev+0x2c>
    }
}
    8000527c:	01813083          	ld	ra,24(sp)
    80005280:	01013403          	ld	s0,16(sp)
    80005284:	00813483          	ld	s1,8(sp)
    80005288:	00013903          	ld	s2,0(sp)
    8000528c:	02010113          	addi	sp,sp,32
    80005290:	00008067          	ret

0000000080005294 <_ZN10_Semaphore5blockEv>:
    if(value <= 0){
        unblock();
    }
}

void _Semaphore::block() {
    80005294:	fd010113          	addi	sp,sp,-48
    80005298:	02113423          	sd	ra,40(sp)
    8000529c:	02813023          	sd	s0,32(sp)
    800052a0:	00913c23          	sd	s1,24(sp)
    800052a4:	01213823          	sd	s2,16(sp)
    800052a8:	01313423          	sd	s3,8(sp)
    800052ac:	03010413          	addi	s0,sp,48
    if(TCB::running->isFinished()) return;
    800052b0:	00005917          	auipc	s2,0x5
    800052b4:	3e893903          	ld	s2,1000(s2) # 8000a698 <_ZN3TCB7runningE>
    bool isFinished() const { return finished; }
    800052b8:	03094783          	lbu	a5,48(s2)
    800052bc:	02078063          	beqz	a5,800052dc <_ZN10_Semaphore5blockEv+0x48>

    blockedQueue.addLast(TCB::running);
    TCB::running->setBlocked(true);
    TCB::dispatch();
}
    800052c0:	02813083          	ld	ra,40(sp)
    800052c4:	02013403          	ld	s0,32(sp)
    800052c8:	01813483          	ld	s1,24(sp)
    800052cc:	01013903          	ld	s2,16(sp)
    800052d0:	00813983          	ld	s3,8(sp)
    800052d4:	03010113          	addi	sp,sp,48
    800052d8:	00008067          	ret
    800052dc:	00050493          	mv	s1,a0
    blockedQueue.addLast(TCB::running);
    800052e0:	00850993          	addi	s3,a0,8
        Elem *elem=new Elem(data,0);
    800052e4:	01000513          	li	a0,16
    800052e8:	00000097          	auipc	ra,0x0
    800052ec:	548080e7          	jalr	1352(ra) # 80005830 <_Znwm>
        Elem(T* data,Elem *next):data(data),next(next){};
    800052f0:	01253023          	sd	s2,0(a0)
    800052f4:	00053423          	sd	zero,8(a0)
        if(tail){
    800052f8:	0089b783          	ld	a5,8(s3)
    800052fc:	02078463          	beqz	a5,80005324 <_ZN10_Semaphore5blockEv+0x90>
            tail->next=elem;
    80005300:	00a7b423          	sd	a0,8(a5)
            tail=elem;
    80005304:	00a9b423          	sd	a0,8(s3)
    static void ping(TCB* handle);

    
    bool isBlocked() const { return blocked; }

    void setBlocked(bool value) { blocked = value; }
    80005308:	00005797          	auipc	a5,0x5
    8000530c:	3907b783          	ld	a5,912(a5) # 8000a698 <_ZN3TCB7runningE>
    80005310:	00100713          	li	a4,1
    80005314:	02e788a3          	sb	a4,49(a5)
    TCB::dispatch();
    80005318:	00001097          	auipc	ra,0x1
    8000531c:	9b4080e7          	jalr	-1612(ra) # 80005ccc <_ZN3TCB8dispatchEv>
    80005320:	fa1ff06f          	j	800052c0 <_ZN10_Semaphore5blockEv+0x2c>
            head=tail=elem;
    80005324:	00a9b423          	sd	a0,8(s3)
    80005328:	00a4b423          	sd	a0,8(s1)
    8000532c:	fddff06f          	j	80005308 <_ZN10_Semaphore5blockEv+0x74>

0000000080005330 <_ZN10_Semaphore4waitEv>:
    if(closed)return -1;
    80005330:	00454783          	lbu	a5,4(a0)
    80005334:	04079663          	bnez	a5,80005380 <_ZN10_Semaphore4waitEv+0x50>
    value--;
    80005338:	00052783          	lw	a5,0(a0)
    8000533c:	fff7879b          	addiw	a5,a5,-1
    80005340:	0007871b          	sext.w	a4,a5
    80005344:	00f52023          	sw	a5,0(a0)
    if(value < 0){
    80005348:	00074663          	bltz	a4,80005354 <_ZN10_Semaphore4waitEv+0x24>
   return 0;
    8000534c:	00000513          	li	a0,0
}
    80005350:	00008067          	ret
int _Semaphore::wait() {
    80005354:	ff010113          	addi	sp,sp,-16
    80005358:	00113423          	sd	ra,8(sp)
    8000535c:	00813023          	sd	s0,0(sp)
    80005360:	01010413          	addi	s0,sp,16
        block();
    80005364:	00000097          	auipc	ra,0x0
    80005368:	f30080e7          	jalr	-208(ra) # 80005294 <_ZN10_Semaphore5blockEv>
   return 0;
    8000536c:	00000513          	li	a0,0
}
    80005370:	00813083          	ld	ra,8(sp)
    80005374:	00013403          	ld	s0,0(sp)
    80005378:	01010113          	addi	sp,sp,16
    8000537c:	00008067          	ret
    if(closed)return -1;
    80005380:	fff00513          	li	a0,-1
    80005384:	00008067          	ret

0000000080005388 <_ZN10_Semaphore7unblockEv>:

void _Semaphore::unblock() {
    80005388:	fe010113          	addi	sp,sp,-32
    8000538c:	00113c23          	sd	ra,24(sp)
    80005390:	00813823          	sd	s0,16(sp)
    80005394:	00913423          	sd	s1,8(sp)
    80005398:	02010413          	addi	s0,sp,32
    8000539c:	00050793          	mv	a5,a0
        if(!head){
    800053a0:	00853503          	ld	a0,8(a0)
    800053a4:	04050663          	beqz	a0,800053f0 <_ZN10_Semaphore7unblockEv+0x68>
            head=head->next;
    800053a8:	00853703          	ld	a4,8(a0)
    800053ac:	00e7b423          	sd	a4,8(a5)
            if(!head){
    800053b0:	02070c63          	beqz	a4,800053e8 <_ZN10_Semaphore7unblockEv+0x60>
            T* ret=elem->data;
    800053b4:	00053483          	ld	s1,0(a0)
            delete elem;
    800053b8:	00000097          	auipc	ra,0x0
    800053bc:	4c8080e7          	jalr	1224(ra) # 80005880 <_ZdlPv>
   TCB* t= blockedQueue.removeFirst();
   if(t){
    800053c0:	00048a63          	beqz	s1,800053d4 <_ZN10_Semaphore7unblockEv+0x4c>
    800053c4:	020488a3          	sb	zero,49(s1)
        t->setBlocked(false);
        Scheduler::put(t);
    800053c8:	00048513          	mv	a0,s1
    800053cc:	00000097          	auipc	ra,0x0
    800053d0:	d84080e7          	jalr	-636(ra) # 80005150 <_ZN9Scheduler3putEP3TCB>
   }
}
    800053d4:	01813083          	ld	ra,24(sp)
    800053d8:	01013403          	ld	s0,16(sp)
    800053dc:	00813483          	ld	s1,8(sp)
    800053e0:	02010113          	addi	sp,sp,32
    800053e4:	00008067          	ret
                tail=0;
    800053e8:	0007b823          	sd	zero,16(a5)
    800053ec:	fc9ff06f          	j	800053b4 <_ZN10_Semaphore7unblockEv+0x2c>
            return 0;
    800053f0:	00050493          	mv	s1,a0
    800053f4:	fcdff06f          	j	800053c0 <_ZN10_Semaphore7unblockEv+0x38>

00000000800053f8 <_ZN10_Semaphore6signalEv>:
    if(closed) return;
    800053f8:	00454783          	lbu	a5,4(a0)
    800053fc:	00079c63          	bnez	a5,80005414 <_ZN10_Semaphore6signalEv+0x1c>
    value++;
    80005400:	00052783          	lw	a5,0(a0)
    80005404:	0017879b          	addiw	a5,a5,1
    80005408:	0007871b          	sext.w	a4,a5
    8000540c:	00f52023          	sw	a5,0(a0)
    if(value <= 0){
    80005410:	00e05463          	blez	a4,80005418 <_ZN10_Semaphore6signalEv+0x20>
    80005414:	00008067          	ret
void _Semaphore::signal() {
    80005418:	ff010113          	addi	sp,sp,-16
    8000541c:	00113423          	sd	ra,8(sp)
    80005420:	00813023          	sd	s0,0(sp)
    80005424:	01010413          	addi	s0,sp,16
        unblock();
    80005428:	00000097          	auipc	ra,0x0
    8000542c:	f60080e7          	jalr	-160(ra) # 80005388 <_ZN10_Semaphore7unblockEv>
}
    80005430:	00813083          	ld	ra,8(sp)
    80005434:	00013403          	ld	s0,0(sp)
    80005438:	01010113          	addi	sp,sp,16
    8000543c:	00008067          	ret

0000000080005440 <_ZN10_Semaphore21createHandleSemaphoreEPPS_j>:
int _Semaphore::createHandleSemaphore(_Semaphore** handle, unsigned init) {
    if (!handle) return -1;
    80005440:	06050463          	beqz	a0,800054a8 <_ZN10_Semaphore21createHandleSemaphoreEPPS_j+0x68>
int _Semaphore::createHandleSemaphore(_Semaphore** handle, unsigned init) {
    80005444:	fd010113          	addi	sp,sp,-48
    80005448:	02113423          	sd	ra,40(sp)
    8000544c:	02813023          	sd	s0,32(sp)
    80005450:	00913c23          	sd	s1,24(sp)
    80005454:	01213823          	sd	s2,16(sp)
    80005458:	01313423          	sd	s3,8(sp)
    8000545c:	03010413          	addi	s0,sp,48
    80005460:	00050493          	mv	s1,a0
    80005464:	00058913          	mv	s2,a1

    *handle = new _Semaphore(init);
    80005468:	01800513          	li	a0,24
    8000546c:	00000097          	auipc	ra,0x0
    80005470:	3c4080e7          	jalr	964(ra) # 80005830 <_Znwm>
    80005474:	00050993          	mv	s3,a0
    80005478:	00090593          	mv	a1,s2
    8000547c:	00000097          	auipc	ra,0x0
    80005480:	d74080e7          	jalr	-652(ra) # 800051f0 <_ZN10_SemaphoreC1Ei>
    80005484:	0134b023          	sd	s3,0(s1)

    return 0;
    80005488:	00000513          	li	a0,0
    8000548c:	02813083          	ld	ra,40(sp)
    80005490:	02013403          	ld	s0,32(sp)
    80005494:	01813483          	ld	s1,24(sp)
    80005498:	01013903          	ld	s2,16(sp)
    8000549c:	00813983          	ld	s3,8(sp)
    800054a0:	03010113          	addi	sp,sp,48
    800054a4:	00008067          	ret
    if (!handle) return -1;
    800054a8:	fff00513          	li	a0,-1
    800054ac:	00008067          	ret

00000000800054b0 <_Z9mem_allocm>:
#include "../h/syscall_c.hpp"



void *mem_alloc(size_t size) {
    800054b0:	ff010113          	addi	sp,sp,-16
    800054b4:	00813423          	sd	s0,8(sp)
    800054b8:	01010413          	addi	s0,sp,16
    if(size==0) return nullptr;
    800054bc:	02050663          	beqz	a0,800054e8 <_Z9mem_allocm+0x38>
    size = (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;     
    800054c0:	03f50513          	addi	a0,a0,63
    800054c4:	00655513          	srli	a0,a0,0x6
    asm volatile("mv a1, %[blocksize]" : :[blocksize] "r"(size));
    800054c8:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(MEM_ALLOC));
    800054cc:	00100793          	li	a5,1
    800054d0:	00078513          	mv	a0,a5

    asm volatile("ecall");
    800054d4:	00000073          	ecall

    void *ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    800054d8:	00050513          	mv	a0,a0
    return ret;
}
    800054dc:	00813403          	ld	s0,8(sp)
    800054e0:	01010113          	addi	sp,sp,16
    800054e4:	00008067          	ret
    if(size==0) return nullptr;
    800054e8:	00000513          	li	a0,0
    800054ec:	ff1ff06f          	j	800054dc <_Z9mem_allocm+0x2c>

00000000800054f0 <_Z8mem_freePv>:

int mem_free(void *mem) {
    800054f0:	ff010113          	addi	sp,sp,-16
    800054f4:	00813423          	sd	s0,8(sp)
    800054f8:	01010413          	addi	s0,sp,16
    if(mem==nullptr) return -1;
    800054fc:	02050463          	beqz	a0,80005524 <_Z8mem_freePv+0x34>
    asm volatile("mv a1, %[mem]" : :[mem] "r"(mem));
    80005500:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(MEM_FREE));
    80005504:	00200793          	li	a5,2
    80005508:	00078513          	mv	a0,a5
    asm volatile("ecall");
    8000550c:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005510:	00050513          	mv	a0,a0
    return ret;
    80005514:	0005051b          	sext.w	a0,a0
}
    80005518:	00813403          	ld	s0,8(sp)
    8000551c:	01010113          	addi	sp,sp,16
    80005520:	00008067          	ret
    if(mem==nullptr) return -1;
    80005524:	fff00513          	li	a0,-1
    80005528:	ff1ff06f          	j	80005518 <_Z8mem_freePv+0x28>

000000008000552c <_Z18mem_get_free_spacev>:

size_t mem_get_free_space() {
    8000552c:	ff010113          	addi	sp,sp,-16
    80005530:	00813423          	sd	s0,8(sp)
    80005534:	01010413          	addi	s0,sp,16
    asm volatile("mv a0,%0"::"r"(MEM_GET_FREE_SPACE));
    80005538:	00300793          	li	a5,3
    8000553c:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005540:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005544:	00050513          	mv	a0,a0
    return ret;
}
    80005548:	00813403          	ld	s0,8(sp)
    8000554c:	01010113          	addi	sp,sp,16
    80005550:	00008067          	ret

0000000080005554 <_Z26mem_get_largest_free_blockv>:

size_t mem_get_largest_free_block() {
    80005554:	ff010113          	addi	sp,sp,-16
    80005558:	00813423          	sd	s0,8(sp)
    8000555c:	01010413          	addi	s0,sp,16
    asm volatile("mv a0,%0"::"r"(MEM_GET_LARGEST_FREE_BLOCK));
    80005560:	00400793          	li	a5,4
    80005564:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005568:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    8000556c:	00050513          	mv	a0,a0
    return ret;
}
    80005570:	00813403          	ld	s0,8(sp)
    80005574:	01010113          	addi	sp,sp,16
    80005578:	00008067          	ret

000000008000557c <_Z13thread_createPP7_threadPFvPvES2_>:

int thread_create(thread_t *handle, void(*start_routine)(void *), void *arg) {
    8000557c:	fd010113          	addi	sp,sp,-48
    80005580:	02113423          	sd	ra,40(sp)
    80005584:	02813023          	sd	s0,32(sp)
    80005588:	00913c23          	sd	s1,24(sp)
    8000558c:	01213823          	sd	s2,16(sp)
    80005590:	01313423          	sd	s3,8(sp)
    80005594:	03010413          	addi	s0,sp,48
    80005598:	00050913          	mv	s2,a0
    8000559c:	00058493          	mv	s1,a1
    800055a0:	00060993          	mv	s3,a2
    void *stack_space = nullptr;
    if (start_routine) {
    800055a4:	04058863          	beqz	a1,800055f4 <_Z13thread_createPP7_threadPFvPvES2_+0x78>
        stack_space = mem_alloc(DEFAULT_STACK_SIZE);
    800055a8:	00001537          	lui	a0,0x1
    800055ac:	00000097          	auipc	ra,0x0
    800055b0:	f04080e7          	jalr	-252(ra) # 800054b0 <_Z9mem_allocm>
    }
    asm volatile("mv a4, %[stack]"         : : [stack] "r"(stack_space));
    800055b4:	00050713          	mv	a4,a0
    asm volatile("mv a3, %[arg]"           : : [arg] "r"(arg));
    800055b8:	00098693          	mv	a3,s3
    asm volatile("mv a2, %[start_routine]" : : [start_routine] "r"(start_routine));
    800055bc:	00048613          	mv	a2,s1
    asm volatile("mv a1, %[handle]"        : : [handle] "r"(handle));
    800055c0:	00090593          	mv	a1,s2
    asm volatile("mv a0, %0"               : : "r"(THREAD_CREATE));
    800055c4:	01100793          	li	a5,17
    800055c8:	00078513          	mv	a0,a5

    asm volatile("ecall");
    800055cc:	00000073          	ecall

    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    800055d0:	00050513          	mv	a0,a0
    return ret;
}
    800055d4:	0005051b          	sext.w	a0,a0
    800055d8:	02813083          	ld	ra,40(sp)
    800055dc:	02013403          	ld	s0,32(sp)
    800055e0:	01813483          	ld	s1,24(sp)
    800055e4:	01013903          	ld	s2,16(sp)
    800055e8:	00813983          	ld	s3,8(sp)
    800055ec:	03010113          	addi	sp,sp,48
    800055f0:	00008067          	ret
    void *stack_space = nullptr;
    800055f4:	00000513          	li	a0,0
    800055f8:	fbdff06f          	j	800055b4 <_Z13thread_createPP7_threadPFvPvES2_+0x38>

00000000800055fc <_Z11thread_exitv>:

int thread_exit() {
    800055fc:	ff010113          	addi	sp,sp,-16
    80005600:	00813423          	sd	s0,8(sp)
    80005604:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(THREAD_EXIT));
    80005608:	01200793          	li	a5,18
    8000560c:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005610:	00000073          	ecall

    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005614:	00050513          	mv	a0,a0
    return ret;
}
    80005618:	0005051b          	sext.w	a0,a0
    8000561c:	00813403          	ld	s0,8(sp)
    80005620:	01010113          	addi	sp,sp,16
    80005624:	00008067          	ret

0000000080005628 <_Z15thread_dispatchv>:

void thread_dispatch() {
    80005628:	ff010113          	addi	sp,sp,-16
    8000562c:	00813423          	sd	s0,8(sp)
    80005630:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(THREAD_DISPATCH));
    80005634:	01300793          	li	a5,19
    80005638:	00078513          	mv	a0,a5
    asm volatile("ecall");
    8000563c:	00000073          	ecall
}
    80005640:	00813403          	ld	s0,8(sp)
    80005644:	01010113          	addi	sp,sp,16
    80005648:	00008067          	ret

000000008000564c <_Z8sem_openPP4_semj>:

int sem_open(sem_t *handle, unsigned init) {
    8000564c:	ff010113          	addi	sp,sp,-16
    80005650:	00813423          	sd	s0,8(sp)
    80005654:	01010413          	addi	s0,sp,16
    asm volatile("mv a2, %[init]"::[init] "r"(init));
    80005658:	00058613          	mv	a2,a1
    asm volatile("mv a1, %[handle]"::[handle] "r"(handle));
    8000565c:	00050593          	mv	a1,a0
    asm volatile("mv a0, %0"::"r"(SEM_OPEN));
    80005660:	02100793          	li	a5,33
    80005664:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005668:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    8000566c:	00050513          	mv	a0,a0
    return ret;
}
    80005670:	0005051b          	sext.w	a0,a0
    80005674:	00813403          	ld	s0,8(sp)
    80005678:	01010113          	addi	sp,sp,16
    8000567c:	00008067          	ret

0000000080005680 <_Z9sem_closeP4_sem>:

int sem_close(sem_t handle) {
    80005680:	ff010113          	addi	sp,sp,-16
    80005684:	00813423          	sd	s0,8(sp)
    80005688:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    8000568c:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_CLOSE));
    80005690:	02200793          	li	a5,34
    80005694:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005698:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    8000569c:	00050513          	mv	a0,a0
    return ret;
}
    800056a0:	0005051b          	sext.w	a0,a0
    800056a4:	00813403          	ld	s0,8(sp)
    800056a8:	01010113          	addi	sp,sp,16
    800056ac:	00008067          	ret

00000000800056b0 <_Z8sem_waitP4_sem>:

int sem_wait(sem_t handle) {
    800056b0:	ff010113          	addi	sp,sp,-16
    800056b4:	00813423          	sd	s0,8(sp)
    800056b8:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    800056bc:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_WAIT));
    800056c0:	02300793          	li	a5,35
    800056c4:	00078513          	mv	a0,a5
    asm volatile("ecall");
    800056c8:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    800056cc:	00050513          	mv	a0,a0
    return ret;
}
    800056d0:	0005051b          	sext.w	a0,a0
    800056d4:	00813403          	ld	s0,8(sp)
    800056d8:	01010113          	addi	sp,sp,16
    800056dc:	00008067          	ret

00000000800056e0 <_Z10sem_signalP4_sem>:

int sem_signal(sem_t handle) {
    800056e0:	ff010113          	addi	sp,sp,-16
    800056e4:	00813423          	sd	s0,8(sp)
    800056e8:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    800056ec:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_SIGNAL));
    800056f0:	02400793          	li	a5,36
    800056f4:	00078513          	mv	a0,a5
    asm volatile("ecall");
    800056f8:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    800056fc:	00050513          	mv	a0,a0
    return ret;
}
    80005700:	0005051b          	sext.w	a0,a0
    80005704:	00813403          	ld	s0,8(sp)
    80005708:	01010113          	addi	sp,sp,16
    8000570c:	00008067          	ret

0000000080005710 <_Z10time_sleepm>:

int time_sleep(time_t ms) {
    80005710:	ff010113          	addi	sp,sp,-16
    80005714:	00813423          	sd	s0,8(sp)
    80005718:	01010413          	addi	s0,sp,16
    return 0;
}
    8000571c:	00000513          	li	a0,0
    80005720:	00813403          	ld	s0,8(sp)
    80005724:	01010113          	addi	sp,sp,16
    80005728:	00008067          	ret

000000008000572c <_Z4getcv>:

char getc() {
    8000572c:	ff010113          	addi	sp,sp,-16
    80005730:	00813423          	sd	s0,8(sp)
    80005734:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(GETC));
    80005738:	04100793          	li	a5,65
    8000573c:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005740:	00000073          	ecall
    char c;
    asm volatile("mv %[c], a0" : [c] "=r"(c));
    80005744:	00050513          	mv	a0,a0
    return c;
}
    80005748:	0ff57513          	andi	a0,a0,255
    8000574c:	00813403          	ld	s0,8(sp)
    80005750:	01010113          	addi	sp,sp,16
    80005754:	00008067          	ret

0000000080005758 <_Z4putcc>:

void putc(char c) {
    80005758:	ff010113          	addi	sp,sp,-16
    8000575c:	00813423          	sd	s0,8(sp)
    80005760:	01010413          	addi	s0,sp,16
    asm volatile("mv a1, %[ch]" : : [ch] "r"(c));
    80005764:	00050593          	mv	a1,a0
    asm volatile("mv a0, %0" :: "r"(PUTC));
    80005768:	04200793          	li	a5,66
    8000576c:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005770:	00000073          	ecall
}
    80005774:	00813403          	ld	s0,8(sp)
    80005778:	01010113          	addi	sp,sp,16
    8000577c:	00008067          	ret

0000000080005780 <_Z11thread_pingP7_thread>:

void thread_ping(thread_t handle){
    80005780:	ff010113          	addi	sp,sp,-16
    80005784:	00813423          	sd	s0,8(sp)
    80005788:	01010413          	addi	s0,sp,16
    asm volatile("mv a1, %[handle]" : : [handle] "r"(handle));
    8000578c:	00050593          	mv	a1,a0
    asm volatile("mv a0, %0" :: "r"(THREAD_PING));
    80005790:	01400793          	li	a5,20
    80005794:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005798:	00000073          	ecall
    8000579c:	00813403          	ld	s0,8(sp)
    800057a0:	01010113          	addi	sp,sp,16
    800057a4:	00008067          	ret

00000000800057a8 <_ZN6ThreadD1Ev>:

Thread::Thread(void (*body)(void*), void* arg): handle(nullptr), body(body), arg(arg) {}

Thread::Thread(): handle(nullptr), body(wrapper), arg(this) {}

Thread::~Thread() {}
    800057a8:	ff010113          	addi	sp,sp,-16
    800057ac:	00813423          	sd	s0,8(sp)
    800057b0:	01010413          	addi	s0,sp,16
    800057b4:	00003797          	auipc	a5,0x3
    800057b8:	fe478793          	addi	a5,a5,-28 # 80008798 <_ZTV6Thread+0x10>
    800057bc:	00f53023          	sd	a5,0(a0) # 1000 <_entry-0x7ffff000>
    800057c0:	00813403          	ld	s0,8(sp)
    800057c4:	01010113          	addi	sp,sp,16
    800057c8:	00008067          	ret

00000000800057cc <_ZN6Thread7wrapperEPv>:

int Thread::start(){
    return thread_create(&handle, body, arg);
}

void Thread::wrapper(void* arg){
    800057cc:	ff010113          	addi	sp,sp,-16
    800057d0:	00113423          	sd	ra,8(sp)
    800057d4:	00813023          	sd	s0,0(sp)
    800057d8:	01010413          	addi	s0,sp,16
    Thread* thread = (Thread*)arg;
    thread->run();
    800057dc:	00053783          	ld	a5,0(a0)
    800057e0:	0007b783          	ld	a5,0(a5)
    800057e4:	000780e7          	jalr	a5
}
    800057e8:	00813083          	ld	ra,8(sp)
    800057ec:	00013403          	ld	s0,0(sp)
    800057f0:	01010113          	addi	sp,sp,16
    800057f4:	00008067          	ret

00000000800057f8 <_ZN9SemaphoreD1Ev>:

Semaphore::Semaphore(int value){
    sem_open(&handle, value);
}

Semaphore::~Semaphore(){
    800057f8:	ff010113          	addi	sp,sp,-16
    800057fc:	00113423          	sd	ra,8(sp)
    80005800:	00813023          	sd	s0,0(sp)
    80005804:	01010413          	addi	s0,sp,16
    80005808:	00003797          	auipc	a5,0x3
    8000580c:	fb878793          	addi	a5,a5,-72 # 800087c0 <_ZTV9Semaphore+0x10>
    80005810:	00f53023          	sd	a5,0(a0)
    sem_close(handle);
    80005814:	00853503          	ld	a0,8(a0)
    80005818:	00000097          	auipc	ra,0x0
    8000581c:	e68080e7          	jalr	-408(ra) # 80005680 <_Z9sem_closeP4_sem>
}
    80005820:	00813083          	ld	ra,8(sp)
    80005824:	00013403          	ld	s0,0(sp)
    80005828:	01010113          	addi	sp,sp,16
    8000582c:	00008067          	ret

0000000080005830 <_Znwm>:
{
    80005830:	ff010113          	addi	sp,sp,-16
    80005834:	00113423          	sd	ra,8(sp)
    80005838:	00813023          	sd	s0,0(sp)
    8000583c:	01010413          	addi	s0,sp,16
    return mem_alloc(size);
    80005840:	00000097          	auipc	ra,0x0
    80005844:	c70080e7          	jalr	-912(ra) # 800054b0 <_Z9mem_allocm>
}
    80005848:	00813083          	ld	ra,8(sp)
    8000584c:	00013403          	ld	s0,0(sp)
    80005850:	01010113          	addi	sp,sp,16
    80005854:	00008067          	ret

0000000080005858 <_Znam>:
{
    80005858:	ff010113          	addi	sp,sp,-16
    8000585c:	00113423          	sd	ra,8(sp)
    80005860:	00813023          	sd	s0,0(sp)
    80005864:	01010413          	addi	s0,sp,16
    return mem_alloc(size);
    80005868:	00000097          	auipc	ra,0x0
    8000586c:	c48080e7          	jalr	-952(ra) # 800054b0 <_Z9mem_allocm>
}
    80005870:	00813083          	ld	ra,8(sp)
    80005874:	00013403          	ld	s0,0(sp)
    80005878:	01010113          	addi	sp,sp,16
    8000587c:	00008067          	ret

0000000080005880 <_ZdlPv>:
{
    80005880:	ff010113          	addi	sp,sp,-16
    80005884:	00113423          	sd	ra,8(sp)
    80005888:	00813023          	sd	s0,0(sp)
    8000588c:	01010413          	addi	s0,sp,16
    mem_free(ptr);
    80005890:	00000097          	auipc	ra,0x0
    80005894:	c60080e7          	jalr	-928(ra) # 800054f0 <_Z8mem_freePv>
}
    80005898:	00813083          	ld	ra,8(sp)
    8000589c:	00013403          	ld	s0,0(sp)
    800058a0:	01010113          	addi	sp,sp,16
    800058a4:	00008067          	ret

00000000800058a8 <_ZN6ThreadD0Ev>:
Thread::~Thread() {}
    800058a8:	fe010113          	addi	sp,sp,-32
    800058ac:	00113c23          	sd	ra,24(sp)
    800058b0:	00813823          	sd	s0,16(sp)
    800058b4:	00913423          	sd	s1,8(sp)
    800058b8:	02010413          	addi	s0,sp,32
    800058bc:	00050493          	mv	s1,a0
    800058c0:	00000097          	auipc	ra,0x0
    800058c4:	ee8080e7          	jalr	-280(ra) # 800057a8 <_ZN6ThreadD1Ev>
    800058c8:	00048513          	mv	a0,s1
    800058cc:	00000097          	auipc	ra,0x0
    800058d0:	fb4080e7          	jalr	-76(ra) # 80005880 <_ZdlPv>
    800058d4:	01813083          	ld	ra,24(sp)
    800058d8:	01013403          	ld	s0,16(sp)
    800058dc:	00813483          	ld	s1,8(sp)
    800058e0:	02010113          	addi	sp,sp,32
    800058e4:	00008067          	ret

00000000800058e8 <_ZN9SemaphoreD0Ev>:
Semaphore::~Semaphore(){
    800058e8:	fe010113          	addi	sp,sp,-32
    800058ec:	00113c23          	sd	ra,24(sp)
    800058f0:	00813823          	sd	s0,16(sp)
    800058f4:	00913423          	sd	s1,8(sp)
    800058f8:	02010413          	addi	s0,sp,32
    800058fc:	00050493          	mv	s1,a0
}
    80005900:	00000097          	auipc	ra,0x0
    80005904:	ef8080e7          	jalr	-264(ra) # 800057f8 <_ZN9SemaphoreD1Ev>
    80005908:	00048513          	mv	a0,s1
    8000590c:	00000097          	auipc	ra,0x0
    80005910:	f74080e7          	jalr	-140(ra) # 80005880 <_ZdlPv>
    80005914:	01813083          	ld	ra,24(sp)
    80005918:	01013403          	ld	s0,16(sp)
    8000591c:	00813483          	ld	s1,8(sp)
    80005920:	02010113          	addi	sp,sp,32
    80005924:	00008067          	ret

0000000080005928 <_ZdaPv>:
void operator delete[](void* ptr){
    80005928:	ff010113          	addi	sp,sp,-16
    8000592c:	00113423          	sd	ra,8(sp)
    80005930:	00813023          	sd	s0,0(sp)
    80005934:	01010413          	addi	s0,sp,16
    mem_free(ptr);
    80005938:	00000097          	auipc	ra,0x0
    8000593c:	bb8080e7          	jalr	-1096(ra) # 800054f0 <_Z8mem_freePv>
}
    80005940:	00813083          	ld	ra,8(sp)
    80005944:	00013403          	ld	s0,0(sp)
    80005948:	01010113          	addi	sp,sp,16
    8000594c:	00008067          	ret

0000000080005950 <_ZN6ThreadC1EPFvPvES0_>:
Thread::Thread(void (*body)(void*), void* arg): handle(nullptr), body(body), arg(arg) {}
    80005950:	ff010113          	addi	sp,sp,-16
    80005954:	00813423          	sd	s0,8(sp)
    80005958:	01010413          	addi	s0,sp,16
    8000595c:	00003797          	auipc	a5,0x3
    80005960:	e3c78793          	addi	a5,a5,-452 # 80008798 <_ZTV6Thread+0x10>
    80005964:	00f53023          	sd	a5,0(a0)
    80005968:	00053423          	sd	zero,8(a0)
    8000596c:	00b53823          	sd	a1,16(a0)
    80005970:	00c53c23          	sd	a2,24(a0)
    80005974:	00813403          	ld	s0,8(sp)
    80005978:	01010113          	addi	sp,sp,16
    8000597c:	00008067          	ret

0000000080005980 <_ZN6ThreadC1Ev>:
Thread::Thread(): handle(nullptr), body(wrapper), arg(this) {}
    80005980:	ff010113          	addi	sp,sp,-16
    80005984:	00813423          	sd	s0,8(sp)
    80005988:	01010413          	addi	s0,sp,16
    8000598c:	00003797          	auipc	a5,0x3
    80005990:	e0c78793          	addi	a5,a5,-500 # 80008798 <_ZTV6Thread+0x10>
    80005994:	00f53023          	sd	a5,0(a0)
    80005998:	00053423          	sd	zero,8(a0)
    8000599c:	00000797          	auipc	a5,0x0
    800059a0:	e3078793          	addi	a5,a5,-464 # 800057cc <_ZN6Thread7wrapperEPv>
    800059a4:	00f53823          	sd	a5,16(a0)
    800059a8:	00a53c23          	sd	a0,24(a0)
    800059ac:	00813403          	ld	s0,8(sp)
    800059b0:	01010113          	addi	sp,sp,16
    800059b4:	00008067          	ret

00000000800059b8 <_ZN6Thread5startEv>:
int Thread::start(){
    800059b8:	ff010113          	addi	sp,sp,-16
    800059bc:	00113423          	sd	ra,8(sp)
    800059c0:	00813023          	sd	s0,0(sp)
    800059c4:	01010413          	addi	s0,sp,16
    return thread_create(&handle, body, arg);
    800059c8:	01853603          	ld	a2,24(a0)
    800059cc:	01053583          	ld	a1,16(a0)
    800059d0:	00850513          	addi	a0,a0,8
    800059d4:	00000097          	auipc	ra,0x0
    800059d8:	ba8080e7          	jalr	-1112(ra) # 8000557c <_Z13thread_createPP7_threadPFvPvES2_>
}
    800059dc:	00813083          	ld	ra,8(sp)
    800059e0:	00013403          	ld	s0,0(sp)
    800059e4:	01010113          	addi	sp,sp,16
    800059e8:	00008067          	ret

00000000800059ec <_ZN6Thread8dispatchEv>:
void Thread::dispatch(){
    800059ec:	ff010113          	addi	sp,sp,-16
    800059f0:	00113423          	sd	ra,8(sp)
    800059f4:	00813023          	sd	s0,0(sp)
    800059f8:	01010413          	addi	s0,sp,16
    thread_dispatch();
    800059fc:	00000097          	auipc	ra,0x0
    80005a00:	c2c080e7          	jalr	-980(ra) # 80005628 <_Z15thread_dispatchv>
}
    80005a04:	00813083          	ld	ra,8(sp)
    80005a08:	00013403          	ld	s0,0(sp)
    80005a0c:	01010113          	addi	sp,sp,16
    80005a10:	00008067          	ret

0000000080005a14 <_ZN6Thread5sleepEm>:
int Thread::sleep(time_t time){
    80005a14:	ff010113          	addi	sp,sp,-16
    80005a18:	00813423          	sd	s0,8(sp)
    80005a1c:	01010413          	addi	s0,sp,16
}
    80005a20:	00000513          	li	a0,0
    80005a24:	00813403          	ld	s0,8(sp)
    80005a28:	01010113          	addi	sp,sp,16
    80005a2c:	00008067          	ret

0000000080005a30 <_ZN9SemaphoreC1Ei>:
Semaphore::Semaphore(int value){
    80005a30:	ff010113          	addi	sp,sp,-16
    80005a34:	00113423          	sd	ra,8(sp)
    80005a38:	00813023          	sd	s0,0(sp)
    80005a3c:	01010413          	addi	s0,sp,16
    80005a40:	00003797          	auipc	a5,0x3
    80005a44:	d8078793          	addi	a5,a5,-640 # 800087c0 <_ZTV9Semaphore+0x10>
    80005a48:	00f53023          	sd	a5,0(a0)
    sem_open(&handle, value);
    80005a4c:	00850513          	addi	a0,a0,8
    80005a50:	00000097          	auipc	ra,0x0
    80005a54:	bfc080e7          	jalr	-1028(ra) # 8000564c <_Z8sem_openPP4_semj>
}
    80005a58:	00813083          	ld	ra,8(sp)
    80005a5c:	00013403          	ld	s0,0(sp)
    80005a60:	01010113          	addi	sp,sp,16
    80005a64:	00008067          	ret

0000000080005a68 <_ZN9Semaphore4waitEv>:

int Semaphore::wait(){
    80005a68:	ff010113          	addi	sp,sp,-16
    80005a6c:	00113423          	sd	ra,8(sp)
    80005a70:	00813023          	sd	s0,0(sp)
    80005a74:	01010413          	addi	s0,sp,16
    return sem_wait(handle);
    80005a78:	00853503          	ld	a0,8(a0)
    80005a7c:	00000097          	auipc	ra,0x0
    80005a80:	c34080e7          	jalr	-972(ra) # 800056b0 <_Z8sem_waitP4_sem>
}
    80005a84:	00813083          	ld	ra,8(sp)
    80005a88:	00013403          	ld	s0,0(sp)
    80005a8c:	01010113          	addi	sp,sp,16
    80005a90:	00008067          	ret

0000000080005a94 <_ZN9Semaphore6signalEv>:

int Semaphore::signal(){
    80005a94:	ff010113          	addi	sp,sp,-16
    80005a98:	00113423          	sd	ra,8(sp)
    80005a9c:	00813023          	sd	s0,0(sp)
    80005aa0:	01010413          	addi	s0,sp,16
    return sem_signal(handle);
    80005aa4:	00853503          	ld	a0,8(a0)
    80005aa8:	00000097          	auipc	ra,0x0
    80005aac:	c38080e7          	jalr	-968(ra) # 800056e0 <_Z10sem_signalP4_sem>
}
    80005ab0:	00813083          	ld	ra,8(sp)
    80005ab4:	00013403          	ld	s0,0(sp)
    80005ab8:	01010113          	addi	sp,sp,16
    80005abc:	00008067          	ret

0000000080005ac0 <_ZN7Console4getcEv>:

char Console::getc() {
    80005ac0:	ff010113          	addi	sp,sp,-16
    80005ac4:	00113423          	sd	ra,8(sp)
    80005ac8:	00813023          	sd	s0,0(sp)
    80005acc:	01010413          	addi	s0,sp,16
    return ::getc();  
    80005ad0:	00000097          	auipc	ra,0x0
    80005ad4:	c5c080e7          	jalr	-932(ra) # 8000572c <_Z4getcv>
}
    80005ad8:	00813083          	ld	ra,8(sp)
    80005adc:	00013403          	ld	s0,0(sp)
    80005ae0:	01010113          	addi	sp,sp,16
    80005ae4:	00008067          	ret

0000000080005ae8 <_ZN7Console4putcEc>:

void Console::putc(char c) {
    80005ae8:	ff010113          	addi	sp,sp,-16
    80005aec:	00113423          	sd	ra,8(sp)
    80005af0:	00813023          	sd	s0,0(sp)
    80005af4:	01010413          	addi	s0,sp,16
    ::putc(c);        
    80005af8:	00000097          	auipc	ra,0x0
    80005afc:	c60080e7          	jalr	-928(ra) # 80005758 <_Z4putcc>
}
    80005b00:	00813083          	ld	ra,8(sp)
    80005b04:	00013403          	ld	s0,0(sp)
    80005b08:	01010113          	addi	sp,sp,16
    80005b0c:	00008067          	ret

0000000080005b10 <_ZN6Thread4pingEv>:
void Thread::ping(){
    80005b10:	ff010113          	addi	sp,sp,-16
    80005b14:	00113423          	sd	ra,8(sp)
    80005b18:	00813023          	sd	s0,0(sp)
    80005b1c:	01010413          	addi	s0,sp,16
    ::thread_ping(handle);
    80005b20:	00853503          	ld	a0,8(a0)
    80005b24:	00000097          	auipc	ra,0x0
    80005b28:	c5c080e7          	jalr	-932(ra) # 80005780 <_Z11thread_pingP7_thread>
    80005b2c:	00813083          	ld	ra,8(sp)
    80005b30:	00013403          	ld	s0,0(sp)
    80005b34:	01010113          	addi	sp,sp,16
    80005b38:	00008067          	ret

0000000080005b3c <_ZN6Thread3runEv>:
        thread_t handle;
        void (*body)(void*);
        void* arg;
    protected:
        Thread();
        virtual void run(){};
    80005b3c:	ff010113          	addi	sp,sp,-16
    80005b40:	00813423          	sd	s0,8(sp)
    80005b44:	01010413          	addi	s0,sp,16
    80005b48:	00813403          	ld	s0,8(sp)
    80005b4c:	01010113          	addi	sp,sp,16
    80005b50:	00008067          	ret

0000000080005b54 <_ZN3TCB13threadWrapperEv>:

    TCB::contextSwitch(&old->context, &running->context);
}

void TCB::threadWrapper()
{
    80005b54:	ff010113          	addi	sp,sp,-16
    80005b58:	00113423          	sd	ra,8(sp)
    80005b5c:	00813023          	sd	s0,0(sp)
    80005b60:	01010413          	addi	s0,sp,16
    Riscv::popSppSpie();
    80005b64:	fffff097          	auipc	ra,0xfffff
    80005b68:	1e0080e7          	jalr	480(ra) # 80004d44 <_ZN5Riscv10popSppSpieEv>
    running->body(running->arg);
    80005b6c:	00005797          	auipc	a5,0x5
    80005b70:	b2c7b783          	ld	a5,-1236(a5) # 8000a698 <_ZN3TCB7runningE>
    80005b74:	0007b703          	ld	a4,0(a5)
    80005b78:	0087b503          	ld	a0,8(a5)
    80005b7c:	000700e7          	jalr	a4
    thread_exit();
    80005b80:	00000097          	auipc	ra,0x0
    80005b84:	a7c080e7          	jalr	-1412(ra) # 800055fc <_Z11thread_exitv>
}
    80005b88:	00813083          	ld	ra,8(sp)
    80005b8c:	00013403          	ld	s0,0(sp)
    80005b90:	01010113          	addi	sp,sp,16
    80005b94:	00008067          	ret

0000000080005b98 <_ZN3TCBC1EPFvPvES0_Pm>:
            id(identifikator++)
    80005b98:	00b53023          	sd	a1,0(a0)
    80005b9c:	00c53423          	sd	a2,8(a0)
            stack(body != nullptr ? stack : nullptr),
    80005ba0:	08058263          	beqz	a1,80005c24 <_ZN3TCBC1EPFvPvES0_Pm+0x8c>
    80005ba4:	00068793          	mv	a5,a3
            id(identifikator++)
    80005ba8:	00f53823          	sd	a5,16(a0)
    80005bac:	00000797          	auipc	a5,0x0
    80005bb0:	fa878793          	addi	a5,a5,-88 # 80005b54 <_ZN3TCB13threadWrapperEv>
    80005bb4:	00f53c23          	sd	a5,24(a0)
                stack != nullptr ? (uint64)((char*)stack + DEFAULT_STACK_SIZE) : 0
    80005bb8:	06068a63          	beqz	a3,80005c2c <_ZN3TCBC1EPFvPvES0_Pm+0x94>
    80005bbc:	000017b7          	lui	a5,0x1
    80005bc0:	00f686b3          	add	a3,a3,a5
            id(identifikator++)
    80005bc4:	02d53023          	sd	a3,32(a0)
    80005bc8:	00200793          	li	a5,2
    80005bcc:	02f53423          	sd	a5,40(a0)
    80005bd0:	02050823          	sb	zero,48(a0)
    80005bd4:	020508a3          	sb	zero,49(a0)
    80005bd8:	02053c23          	sd	zero,56(a0)
    80005bdc:	04050023          	sb	zero,64(a0)
    80005be0:	00005717          	auipc	a4,0x5
    80005be4:	ab070713          	addi	a4,a4,-1360 # 8000a690 <_ZN3TCB13identifikatorE>
    80005be8:	00072783          	lw	a5,0(a4)
    80005bec:	0017869b          	addiw	a3,a5,1
    80005bf0:	00d72023          	sw	a3,0(a4)
    80005bf4:	04f52223          	sw	a5,68(a0)
        if (body != nullptr) { Scheduler::put(this); }
    80005bf8:	02058e63          	beqz	a1,80005c34 <_ZN3TCBC1EPFvPvES0_Pm+0x9c>
TCB::TCB(Body body, void* arg, uint64 *stack) :
    80005bfc:	ff010113          	addi	sp,sp,-16
    80005c00:	00113423          	sd	ra,8(sp)
    80005c04:	00813023          	sd	s0,0(sp)
    80005c08:	01010413          	addi	s0,sp,16
        if (body != nullptr) { Scheduler::put(this); }
    80005c0c:	fffff097          	auipc	ra,0xfffff
    80005c10:	544080e7          	jalr	1348(ra) # 80005150 <_ZN9Scheduler3putEP3TCB>
    }
    80005c14:	00813083          	ld	ra,8(sp)
    80005c18:	00013403          	ld	s0,0(sp)
    80005c1c:	01010113          	addi	sp,sp,16
    80005c20:	00008067          	ret
            stack(body != nullptr ? stack : nullptr),
    80005c24:	00000793          	li	a5,0
    80005c28:	f81ff06f          	j	80005ba8 <_ZN3TCBC1EPFvPvES0_Pm+0x10>
                stack != nullptr ? (uint64)((char*)stack + DEFAULT_STACK_SIZE) : 0
    80005c2c:	00000693          	li	a3,0
    80005c30:	f95ff06f          	j	80005bc4 <_ZN3TCBC1EPFvPvES0_Pm+0x2c>
    80005c34:	00008067          	ret

0000000080005c38 <_ZN3TCB12createThreadEPFvPvES0_Pm>:
{
    80005c38:	fd010113          	addi	sp,sp,-48
    80005c3c:	02113423          	sd	ra,40(sp)
    80005c40:	02813023          	sd	s0,32(sp)
    80005c44:	00913c23          	sd	s1,24(sp)
    80005c48:	01213823          	sd	s2,16(sp)
    80005c4c:	01313423          	sd	s3,8(sp)
    80005c50:	01413023          	sd	s4,0(sp)
    80005c54:	03010413          	addi	s0,sp,48
    80005c58:	00050913          	mv	s2,a0
    80005c5c:	00058993          	mv	s3,a1
    80005c60:	00060a13          	mv	s4,a2
    return new TCB(body, arg, stack);
    80005c64:	04800513          	li	a0,72
    80005c68:	00000097          	auipc	ra,0x0
    80005c6c:	bc8080e7          	jalr	-1080(ra) # 80005830 <_Znwm>
    80005c70:	00050493          	mv	s1,a0
    80005c74:	000a0693          	mv	a3,s4
    80005c78:	00098613          	mv	a2,s3
    80005c7c:	00090593          	mv	a1,s2
    80005c80:	00000097          	auipc	ra,0x0
    80005c84:	f18080e7          	jalr	-232(ra) # 80005b98 <_ZN3TCBC1EPFvPvES0_Pm>
    80005c88:	0200006f          	j	80005ca8 <_ZN3TCB12createThreadEPFvPvES0_Pm+0x70>
    80005c8c:	00050913          	mv	s2,a0
    80005c90:	00048513          	mv	a0,s1
    80005c94:	00000097          	auipc	ra,0x0
    80005c98:	bec080e7          	jalr	-1044(ra) # 80005880 <_ZdlPv>
    80005c9c:	00090513          	mv	a0,s2
    80005ca0:	00006097          	auipc	ra,0x6
    80005ca4:	b08080e7          	jalr	-1272(ra) # 8000b7a8 <_Unwind_Resume>
}
    80005ca8:	00048513          	mv	a0,s1
    80005cac:	02813083          	ld	ra,40(sp)
    80005cb0:	02013403          	ld	s0,32(sp)
    80005cb4:	01813483          	ld	s1,24(sp)
    80005cb8:	01013903          	ld	s2,16(sp)
    80005cbc:	00813983          	ld	s3,8(sp)
    80005cc0:	00013a03          	ld	s4,0(sp)
    80005cc4:	03010113          	addi	sp,sp,48
    80005cc8:	00008067          	ret

0000000080005ccc <_ZN3TCB8dispatchEv>:
{
    80005ccc:	fe010113          	addi	sp,sp,-32
    80005cd0:	00113c23          	sd	ra,24(sp)
    80005cd4:	00813823          	sd	s0,16(sp)
    80005cd8:	00913423          	sd	s1,8(sp)
    80005cdc:	02010413          	addi	s0,sp,32
    if(running->pinging){
    80005ce0:	00005797          	auipc	a5,0x5
    80005ce4:	9b87b783          	ld	a5,-1608(a5) # 8000a698 <_ZN3TCB7runningE>
    80005ce8:	0407c783          	lbu	a5,64(a5)
    80005cec:	04079863          	bnez	a5,80005d3c <_ZN3TCB8dispatchEv+0x70>
    TCB *old = running;
    80005cf0:	00005497          	auipc	s1,0x5
    80005cf4:	9a84b483          	ld	s1,-1624(s1) # 8000a698 <_ZN3TCB7runningE>
    bool isFinished() const { return finished; }
    80005cf8:	0304c783          	lbu	a5,48(s1)
    if (!old->isFinished() && !old->isBlocked()) { Scheduler::put(old); }
    80005cfc:	00079663          	bnez	a5,80005d08 <_ZN3TCB8dispatchEv+0x3c>
    }

    static void ping(TCB* handle);

    
    bool isBlocked() const { return blocked; }
    80005d00:	0314c783          	lbu	a5,49(s1)
    80005d04:	0a078463          	beqz	a5,80005dac <_ZN3TCB8dispatchEv+0xe0>
    running = Scheduler::get();
    80005d08:	fffff097          	auipc	ra,0xfffff
    80005d0c:	3e0080e7          	jalr	992(ra) # 800050e8 <_ZN9Scheduler3getEv>
    80005d10:	00005797          	auipc	a5,0x5
    80005d14:	98a7b423          	sd	a0,-1656(a5) # 8000a698 <_ZN3TCB7runningE>
    TCB::contextSwitch(&old->context, &running->context);
    80005d18:	01850593          	addi	a1,a0,24
    80005d1c:	01848513          	addi	a0,s1,24
    80005d20:	ffffb097          	auipc	ra,0xffffb
    80005d24:	2e0080e7          	jalr	736(ra) # 80001000 <_ZN3TCB13contextSwitchEPNS_7ContextES1_>
}
    80005d28:	01813083          	ld	ra,24(sp)
    80005d2c:	01013403          	ld	s0,16(sp)
    80005d30:	00813483          	ld	s1,8(sp)
    80005d34:	02010113          	addi	sp,sp,32
    80005d38:	00008067          	ret
        _printString("Thread ");
    80005d3c:	00003517          	auipc	a0,0x3
    80005d40:	a9450513          	addi	a0,a0,-1388 # 800087d0 <_ZTV9Semaphore+0x20>
    80005d44:	fffff097          	auipc	ra,0xfffff
    80005d48:	f30080e7          	jalr	-208(ra) # 80004c74 <_Z12_printStringPKc>
        _printInteger(running->id,10);
    80005d4c:	00005497          	auipc	s1,0x5
    80005d50:	94c48493          	addi	s1,s1,-1716 # 8000a698 <_ZN3TCB7runningE>
    80005d54:	0004b783          	ld	a5,0(s1)
    80005d58:	00a00593          	li	a1,10
    80005d5c:	0447a503          	lw	a0,68(a5)
    80005d60:	fffff097          	auipc	ra,0xfffff
    80005d64:	f58080e7          	jalr	-168(ra) # 80004cb8 <_Z13_printIntegermi>
        _printString(" has alocated: ");
    80005d68:	00003517          	auipc	a0,0x3
    80005d6c:	a7050513          	addi	a0,a0,-1424 # 800087d8 <_ZTV9Semaphore+0x28>
    80005d70:	fffff097          	auipc	ra,0xfffff
    80005d74:	f04080e7          	jalr	-252(ra) # 80004c74 <_Z12_printStringPKc>
        _printInteger(running->allocBlocks,10);
    80005d78:	0004b783          	ld	a5,0(s1)
    80005d7c:	00a00593          	li	a1,10
    80005d80:	0387b503          	ld	a0,56(a5)
    80005d84:	fffff097          	auipc	ra,0xfffff
    80005d88:	f34080e7          	jalr	-204(ra) # 80004cb8 <_Z13_printIntegermi>
        _printString(" blocks\n");
    80005d8c:	00003517          	auipc	a0,0x3
    80005d90:	a5c50513          	addi	a0,a0,-1444 # 800087e8 <_ZTV9Semaphore+0x38>
    80005d94:	fffff097          	auipc	ra,0xfffff
    80005d98:	ee0080e7          	jalr	-288(ra) # 80004c74 <_Z12_printStringPKc>
        running->allocBlocks = 0;
    80005d9c:	0004b783          	ld	a5,0(s1)
    80005da0:	0207bc23          	sd	zero,56(a5)
        running->pinging = false;
    80005da4:	04078023          	sb	zero,64(a5)
    80005da8:	f49ff06f          	j	80005cf0 <_ZN3TCB8dispatchEv+0x24>
    if (!old->isFinished() && !old->isBlocked()) { Scheduler::put(old); }
    80005dac:	00048513          	mv	a0,s1
    80005db0:	fffff097          	auipc	ra,0xfffff
    80005db4:	3a0080e7          	jalr	928(ra) # 80005150 <_ZN9Scheduler3putEP3TCB>
    80005db8:	f51ff06f          	j	80005d08 <_ZN3TCB8dispatchEv+0x3c>

0000000080005dbc <_ZN3TCB4exitEv>:

void TCB::exit()
{
    80005dbc:	ff010113          	addi	sp,sp,-16
    80005dc0:	00113423          	sd	ra,8(sp)
    80005dc4:	00813023          	sd	s0,0(sp)
    80005dc8:	01010413          	addi	s0,sp,16
    if(running->body)
    80005dcc:	00005797          	auipc	a5,0x5
    80005dd0:	8cc7b783          	ld	a5,-1844(a5) # 8000a698 <_ZN3TCB7runningE>
    80005dd4:	0007b703          	ld	a4,0(a5)
    80005dd8:	00070663          	beqz	a4,80005de4 <_ZN3TCB4exitEv+0x28>
    void setFinished(bool value) { finished = value; }
    80005ddc:	00100713          	li	a4,1
    80005de0:	02e78823          	sb	a4,48(a5)
        running->setFinished(true);
    dispatch();
    80005de4:	00000097          	auipc	ra,0x0
    80005de8:	ee8080e7          	jalr	-280(ra) # 80005ccc <_ZN3TCB8dispatchEv>
}
    80005dec:	00813083          	ld	ra,8(sp)
    80005df0:	00013403          	ld	s0,0(sp)
    80005df4:	01010113          	addi	sp,sp,16
    80005df8:	00008067          	ret

0000000080005dfc <_ZN3TCB4pingEPS_>:

void TCB::ping(TCB* handle){
    80005dfc:	ff010113          	addi	sp,sp,-16
    80005e00:	00813423          	sd	s0,8(sp)
    80005e04:	01010413          	addi	s0,sp,16
        pinging=value;
    80005e08:	00100793          	li	a5,1
    80005e0c:	04f50023          	sb	a5,64(a0)
    handle->setPing(true);
    80005e10:	00813403          	ld	s0,8(sp)
    80005e14:	01010113          	addi	sp,sp,16
    80005e18:	00008067          	ret

0000000080005e1c <start>:
    80005e1c:	ff010113          	addi	sp,sp,-16
    80005e20:	00813423          	sd	s0,8(sp)
    80005e24:	01010413          	addi	s0,sp,16
    80005e28:	300027f3          	csrr	a5,mstatus
    80005e2c:	ffffe737          	lui	a4,0xffffe
    80005e30:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff2ebf>
    80005e34:	00e7f7b3          	and	a5,a5,a4
    80005e38:	00001737          	lui	a4,0x1
    80005e3c:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80005e40:	00e7e7b3          	or	a5,a5,a4
    80005e44:	30079073          	csrw	mstatus,a5
    80005e48:	00000797          	auipc	a5,0x0
    80005e4c:	16078793          	addi	a5,a5,352 # 80005fa8 <system_main>
    80005e50:	34179073          	csrw	mepc,a5
    80005e54:	00000793          	li	a5,0
    80005e58:	18079073          	csrw	satp,a5
    80005e5c:	000107b7          	lui	a5,0x10
    80005e60:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80005e64:	30279073          	csrw	medeleg,a5
    80005e68:	30379073          	csrw	mideleg,a5
    80005e6c:	104027f3          	csrr	a5,sie
    80005e70:	2227e793          	ori	a5,a5,546
    80005e74:	10479073          	csrw	sie,a5
    80005e78:	fff00793          	li	a5,-1
    80005e7c:	00a7d793          	srli	a5,a5,0xa
    80005e80:	3b079073          	csrw	pmpaddr0,a5
    80005e84:	00f00793          	li	a5,15
    80005e88:	3a079073          	csrw	pmpcfg0,a5
    80005e8c:	f14027f3          	csrr	a5,mhartid
    80005e90:	0200c737          	lui	a4,0x200c
    80005e94:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80005e98:	0007869b          	sext.w	a3,a5
    80005e9c:	00269713          	slli	a4,a3,0x2
    80005ea0:	000f4637          	lui	a2,0xf4
    80005ea4:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80005ea8:	00d70733          	add	a4,a4,a3
    80005eac:	0037979b          	slliw	a5,a5,0x3
    80005eb0:	020046b7          	lui	a3,0x2004
    80005eb4:	00d787b3          	add	a5,a5,a3
    80005eb8:	00c585b3          	add	a1,a1,a2
    80005ebc:	00371693          	slli	a3,a4,0x3
    80005ec0:	00005717          	auipc	a4,0x5
    80005ec4:	82070713          	addi	a4,a4,-2016 # 8000a6e0 <timer_scratch>
    80005ec8:	00b7b023          	sd	a1,0(a5)
    80005ecc:	00d70733          	add	a4,a4,a3
    80005ed0:	00f73c23          	sd	a5,24(a4)
    80005ed4:	02c73023          	sd	a2,32(a4)
    80005ed8:	34071073          	csrw	mscratch,a4
    80005edc:	00000797          	auipc	a5,0x0
    80005ee0:	6e478793          	addi	a5,a5,1764 # 800065c0 <timervec>
    80005ee4:	30579073          	csrw	mtvec,a5
    80005ee8:	300027f3          	csrr	a5,mstatus
    80005eec:	0087e793          	ori	a5,a5,8
    80005ef0:	30079073          	csrw	mstatus,a5
    80005ef4:	304027f3          	csrr	a5,mie
    80005ef8:	0807e793          	ori	a5,a5,128
    80005efc:	30479073          	csrw	mie,a5
    80005f00:	f14027f3          	csrr	a5,mhartid
    80005f04:	0007879b          	sext.w	a5,a5
    80005f08:	00078213          	mv	tp,a5
    80005f0c:	30200073          	mret
    80005f10:	00813403          	ld	s0,8(sp)
    80005f14:	01010113          	addi	sp,sp,16
    80005f18:	00008067          	ret

0000000080005f1c <timerinit>:
    80005f1c:	ff010113          	addi	sp,sp,-16
    80005f20:	00813423          	sd	s0,8(sp)
    80005f24:	01010413          	addi	s0,sp,16
    80005f28:	f14027f3          	csrr	a5,mhartid
    80005f2c:	0200c737          	lui	a4,0x200c
    80005f30:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80005f34:	0007869b          	sext.w	a3,a5
    80005f38:	00269713          	slli	a4,a3,0x2
    80005f3c:	000f4637          	lui	a2,0xf4
    80005f40:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80005f44:	00d70733          	add	a4,a4,a3
    80005f48:	0037979b          	slliw	a5,a5,0x3
    80005f4c:	020046b7          	lui	a3,0x2004
    80005f50:	00d787b3          	add	a5,a5,a3
    80005f54:	00c585b3          	add	a1,a1,a2
    80005f58:	00371693          	slli	a3,a4,0x3
    80005f5c:	00004717          	auipc	a4,0x4
    80005f60:	78470713          	addi	a4,a4,1924 # 8000a6e0 <timer_scratch>
    80005f64:	00b7b023          	sd	a1,0(a5)
    80005f68:	00d70733          	add	a4,a4,a3
    80005f6c:	00f73c23          	sd	a5,24(a4)
    80005f70:	02c73023          	sd	a2,32(a4)
    80005f74:	34071073          	csrw	mscratch,a4
    80005f78:	00000797          	auipc	a5,0x0
    80005f7c:	64878793          	addi	a5,a5,1608 # 800065c0 <timervec>
    80005f80:	30579073          	csrw	mtvec,a5
    80005f84:	300027f3          	csrr	a5,mstatus
    80005f88:	0087e793          	ori	a5,a5,8
    80005f8c:	30079073          	csrw	mstatus,a5
    80005f90:	304027f3          	csrr	a5,mie
    80005f94:	0807e793          	ori	a5,a5,128
    80005f98:	30479073          	csrw	mie,a5
    80005f9c:	00813403          	ld	s0,8(sp)
    80005fa0:	01010113          	addi	sp,sp,16
    80005fa4:	00008067          	ret

0000000080005fa8 <system_main>:
    80005fa8:	fe010113          	addi	sp,sp,-32
    80005fac:	00813823          	sd	s0,16(sp)
    80005fb0:	00913423          	sd	s1,8(sp)
    80005fb4:	00113c23          	sd	ra,24(sp)
    80005fb8:	02010413          	addi	s0,sp,32
    80005fbc:	00000097          	auipc	ra,0x0
    80005fc0:	0c4080e7          	jalr	196(ra) # 80006080 <cpuid>
    80005fc4:	00004497          	auipc	s1,0x4
    80005fc8:	6dc48493          	addi	s1,s1,1756 # 8000a6a0 <started>
    80005fcc:	02050263          	beqz	a0,80005ff0 <system_main+0x48>
    80005fd0:	0004a783          	lw	a5,0(s1)
    80005fd4:	0007879b          	sext.w	a5,a5
    80005fd8:	fe078ce3          	beqz	a5,80005fd0 <system_main+0x28>
    80005fdc:	0ff0000f          	fence
    80005fe0:	00003517          	auipc	a0,0x3
    80005fe4:	84850513          	addi	a0,a0,-1976 # 80008828 <_ZTV9Semaphore+0x78>
    80005fe8:	00001097          	auipc	ra,0x1
    80005fec:	a74080e7          	jalr	-1420(ra) # 80006a5c <panic>
    80005ff0:	00001097          	auipc	ra,0x1
    80005ff4:	9c8080e7          	jalr	-1592(ra) # 800069b8 <consoleinit>
    80005ff8:	00001097          	auipc	ra,0x1
    80005ffc:	154080e7          	jalr	340(ra) # 8000714c <printfinit>
    80006000:	00002517          	auipc	a0,0x2
    80006004:	4f850513          	addi	a0,a0,1272 # 800084f8 <_ZTV7WorkerD+0x168>
    80006008:	00001097          	auipc	ra,0x1
    8000600c:	ab0080e7          	jalr	-1360(ra) # 80006ab8 <__printf>
    80006010:	00002517          	auipc	a0,0x2
    80006014:	7e850513          	addi	a0,a0,2024 # 800087f8 <_ZTV9Semaphore+0x48>
    80006018:	00001097          	auipc	ra,0x1
    8000601c:	aa0080e7          	jalr	-1376(ra) # 80006ab8 <__printf>
    80006020:	00002517          	auipc	a0,0x2
    80006024:	4d850513          	addi	a0,a0,1240 # 800084f8 <_ZTV7WorkerD+0x168>
    80006028:	00001097          	auipc	ra,0x1
    8000602c:	a90080e7          	jalr	-1392(ra) # 80006ab8 <__printf>
    80006030:	00001097          	auipc	ra,0x1
    80006034:	4a8080e7          	jalr	1192(ra) # 800074d8 <kinit>
    80006038:	00000097          	auipc	ra,0x0
    8000603c:	148080e7          	jalr	328(ra) # 80006180 <trapinit>
    80006040:	00000097          	auipc	ra,0x0
    80006044:	16c080e7          	jalr	364(ra) # 800061ac <trapinithart>
    80006048:	00000097          	auipc	ra,0x0
    8000604c:	5b8080e7          	jalr	1464(ra) # 80006600 <plicinit>
    80006050:	00000097          	auipc	ra,0x0
    80006054:	5d8080e7          	jalr	1496(ra) # 80006628 <plicinithart>
    80006058:	00000097          	auipc	ra,0x0
    8000605c:	078080e7          	jalr	120(ra) # 800060d0 <userinit>
    80006060:	0ff0000f          	fence
    80006064:	00100793          	li	a5,1
    80006068:	00002517          	auipc	a0,0x2
    8000606c:	7a850513          	addi	a0,a0,1960 # 80008810 <_ZTV9Semaphore+0x60>
    80006070:	00f4a023          	sw	a5,0(s1)
    80006074:	00001097          	auipc	ra,0x1
    80006078:	a44080e7          	jalr	-1468(ra) # 80006ab8 <__printf>
    8000607c:	0000006f          	j	8000607c <system_main+0xd4>

0000000080006080 <cpuid>:
    80006080:	ff010113          	addi	sp,sp,-16
    80006084:	00813423          	sd	s0,8(sp)
    80006088:	01010413          	addi	s0,sp,16
    8000608c:	00020513          	mv	a0,tp
    80006090:	00813403          	ld	s0,8(sp)
    80006094:	0005051b          	sext.w	a0,a0
    80006098:	01010113          	addi	sp,sp,16
    8000609c:	00008067          	ret

00000000800060a0 <mycpu>:
    800060a0:	ff010113          	addi	sp,sp,-16
    800060a4:	00813423          	sd	s0,8(sp)
    800060a8:	01010413          	addi	s0,sp,16
    800060ac:	00020793          	mv	a5,tp
    800060b0:	00813403          	ld	s0,8(sp)
    800060b4:	0007879b          	sext.w	a5,a5
    800060b8:	00779793          	slli	a5,a5,0x7
    800060bc:	00005517          	auipc	a0,0x5
    800060c0:	65450513          	addi	a0,a0,1620 # 8000b710 <cpus>
    800060c4:	00f50533          	add	a0,a0,a5
    800060c8:	01010113          	addi	sp,sp,16
    800060cc:	00008067          	ret

00000000800060d0 <userinit>:
    800060d0:	ff010113          	addi	sp,sp,-16
    800060d4:	00813423          	sd	s0,8(sp)
    800060d8:	01010413          	addi	s0,sp,16
    800060dc:	00813403          	ld	s0,8(sp)
    800060e0:	01010113          	addi	sp,sp,16
    800060e4:	ffffe317          	auipc	t1,0xffffe
    800060e8:	74c30067          	jr	1868(t1) # 80004830 <main>

00000000800060ec <either_copyout>:
    800060ec:	ff010113          	addi	sp,sp,-16
    800060f0:	00813023          	sd	s0,0(sp)
    800060f4:	00113423          	sd	ra,8(sp)
    800060f8:	01010413          	addi	s0,sp,16
    800060fc:	02051663          	bnez	a0,80006128 <either_copyout+0x3c>
    80006100:	00058513          	mv	a0,a1
    80006104:	00060593          	mv	a1,a2
    80006108:	0006861b          	sext.w	a2,a3
    8000610c:	00002097          	auipc	ra,0x2
    80006110:	c58080e7          	jalr	-936(ra) # 80007d64 <__memmove>
    80006114:	00813083          	ld	ra,8(sp)
    80006118:	00013403          	ld	s0,0(sp)
    8000611c:	00000513          	li	a0,0
    80006120:	01010113          	addi	sp,sp,16
    80006124:	00008067          	ret
    80006128:	00002517          	auipc	a0,0x2
    8000612c:	72850513          	addi	a0,a0,1832 # 80008850 <_ZTV9Semaphore+0xa0>
    80006130:	00001097          	auipc	ra,0x1
    80006134:	92c080e7          	jalr	-1748(ra) # 80006a5c <panic>

0000000080006138 <either_copyin>:
    80006138:	ff010113          	addi	sp,sp,-16
    8000613c:	00813023          	sd	s0,0(sp)
    80006140:	00113423          	sd	ra,8(sp)
    80006144:	01010413          	addi	s0,sp,16
    80006148:	02059463          	bnez	a1,80006170 <either_copyin+0x38>
    8000614c:	00060593          	mv	a1,a2
    80006150:	0006861b          	sext.w	a2,a3
    80006154:	00002097          	auipc	ra,0x2
    80006158:	c10080e7          	jalr	-1008(ra) # 80007d64 <__memmove>
    8000615c:	00813083          	ld	ra,8(sp)
    80006160:	00013403          	ld	s0,0(sp)
    80006164:	00000513          	li	a0,0
    80006168:	01010113          	addi	sp,sp,16
    8000616c:	00008067          	ret
    80006170:	00002517          	auipc	a0,0x2
    80006174:	70850513          	addi	a0,a0,1800 # 80008878 <_ZTV9Semaphore+0xc8>
    80006178:	00001097          	auipc	ra,0x1
    8000617c:	8e4080e7          	jalr	-1820(ra) # 80006a5c <panic>

0000000080006180 <trapinit>:
    80006180:	ff010113          	addi	sp,sp,-16
    80006184:	00813423          	sd	s0,8(sp)
    80006188:	01010413          	addi	s0,sp,16
    8000618c:	00813403          	ld	s0,8(sp)
    80006190:	00002597          	auipc	a1,0x2
    80006194:	71058593          	addi	a1,a1,1808 # 800088a0 <_ZTV9Semaphore+0xf0>
    80006198:	00005517          	auipc	a0,0x5
    8000619c:	5f850513          	addi	a0,a0,1528 # 8000b790 <tickslock>
    800061a0:	01010113          	addi	sp,sp,16
    800061a4:	00001317          	auipc	t1,0x1
    800061a8:	5c430067          	jr	1476(t1) # 80007768 <initlock>

00000000800061ac <trapinithart>:
    800061ac:	ff010113          	addi	sp,sp,-16
    800061b0:	00813423          	sd	s0,8(sp)
    800061b4:	01010413          	addi	s0,sp,16
    800061b8:	00000797          	auipc	a5,0x0
    800061bc:	2f878793          	addi	a5,a5,760 # 800064b0 <kernelvec>
    800061c0:	10579073          	csrw	stvec,a5
    800061c4:	00813403          	ld	s0,8(sp)
    800061c8:	01010113          	addi	sp,sp,16
    800061cc:	00008067          	ret

00000000800061d0 <usertrap>:
    800061d0:	ff010113          	addi	sp,sp,-16
    800061d4:	00813423          	sd	s0,8(sp)
    800061d8:	01010413          	addi	s0,sp,16
    800061dc:	00813403          	ld	s0,8(sp)
    800061e0:	01010113          	addi	sp,sp,16
    800061e4:	00008067          	ret

00000000800061e8 <usertrapret>:
    800061e8:	ff010113          	addi	sp,sp,-16
    800061ec:	00813423          	sd	s0,8(sp)
    800061f0:	01010413          	addi	s0,sp,16
    800061f4:	00813403          	ld	s0,8(sp)
    800061f8:	01010113          	addi	sp,sp,16
    800061fc:	00008067          	ret

0000000080006200 <kerneltrap>:
    80006200:	fe010113          	addi	sp,sp,-32
    80006204:	00813823          	sd	s0,16(sp)
    80006208:	00113c23          	sd	ra,24(sp)
    8000620c:	00913423          	sd	s1,8(sp)
    80006210:	02010413          	addi	s0,sp,32
    80006214:	142025f3          	csrr	a1,scause
    80006218:	100027f3          	csrr	a5,sstatus
    8000621c:	0027f793          	andi	a5,a5,2
    80006220:	10079c63          	bnez	a5,80006338 <kerneltrap+0x138>
    80006224:	142027f3          	csrr	a5,scause
    80006228:	0207ce63          	bltz	a5,80006264 <kerneltrap+0x64>
    8000622c:	00002517          	auipc	a0,0x2
    80006230:	6bc50513          	addi	a0,a0,1724 # 800088e8 <_ZTV9Semaphore+0x138>
    80006234:	00001097          	auipc	ra,0x1
    80006238:	884080e7          	jalr	-1916(ra) # 80006ab8 <__printf>
    8000623c:	141025f3          	csrr	a1,sepc
    80006240:	14302673          	csrr	a2,stval
    80006244:	00002517          	auipc	a0,0x2
    80006248:	6b450513          	addi	a0,a0,1716 # 800088f8 <_ZTV9Semaphore+0x148>
    8000624c:	00001097          	auipc	ra,0x1
    80006250:	86c080e7          	jalr	-1940(ra) # 80006ab8 <__printf>
    80006254:	00002517          	auipc	a0,0x2
    80006258:	6bc50513          	addi	a0,a0,1724 # 80008910 <_ZTV9Semaphore+0x160>
    8000625c:	00001097          	auipc	ra,0x1
    80006260:	800080e7          	jalr	-2048(ra) # 80006a5c <panic>
    80006264:	0ff7f713          	andi	a4,a5,255
    80006268:	00900693          	li	a3,9
    8000626c:	04d70063          	beq	a4,a3,800062ac <kerneltrap+0xac>
    80006270:	fff00713          	li	a4,-1
    80006274:	03f71713          	slli	a4,a4,0x3f
    80006278:	00170713          	addi	a4,a4,1
    8000627c:	fae798e3          	bne	a5,a4,8000622c <kerneltrap+0x2c>
    80006280:	00000097          	auipc	ra,0x0
    80006284:	e00080e7          	jalr	-512(ra) # 80006080 <cpuid>
    80006288:	06050663          	beqz	a0,800062f4 <kerneltrap+0xf4>
    8000628c:	144027f3          	csrr	a5,sip
    80006290:	ffd7f793          	andi	a5,a5,-3
    80006294:	14479073          	csrw	sip,a5
    80006298:	01813083          	ld	ra,24(sp)
    8000629c:	01013403          	ld	s0,16(sp)
    800062a0:	00813483          	ld	s1,8(sp)
    800062a4:	02010113          	addi	sp,sp,32
    800062a8:	00008067          	ret
    800062ac:	00000097          	auipc	ra,0x0
    800062b0:	3c8080e7          	jalr	968(ra) # 80006674 <plic_claim>
    800062b4:	00a00793          	li	a5,10
    800062b8:	00050493          	mv	s1,a0
    800062bc:	06f50863          	beq	a0,a5,8000632c <kerneltrap+0x12c>
    800062c0:	fc050ce3          	beqz	a0,80006298 <kerneltrap+0x98>
    800062c4:	00050593          	mv	a1,a0
    800062c8:	00002517          	auipc	a0,0x2
    800062cc:	60050513          	addi	a0,a0,1536 # 800088c8 <_ZTV9Semaphore+0x118>
    800062d0:	00000097          	auipc	ra,0x0
    800062d4:	7e8080e7          	jalr	2024(ra) # 80006ab8 <__printf>
    800062d8:	01013403          	ld	s0,16(sp)
    800062dc:	01813083          	ld	ra,24(sp)
    800062e0:	00048513          	mv	a0,s1
    800062e4:	00813483          	ld	s1,8(sp)
    800062e8:	02010113          	addi	sp,sp,32
    800062ec:	00000317          	auipc	t1,0x0
    800062f0:	3c030067          	jr	960(t1) # 800066ac <plic_complete>
    800062f4:	00005517          	auipc	a0,0x5
    800062f8:	49c50513          	addi	a0,a0,1180 # 8000b790 <tickslock>
    800062fc:	00001097          	auipc	ra,0x1
    80006300:	490080e7          	jalr	1168(ra) # 8000778c <acquire>
    80006304:	00004717          	auipc	a4,0x4
    80006308:	3a070713          	addi	a4,a4,928 # 8000a6a4 <ticks>
    8000630c:	00072783          	lw	a5,0(a4)
    80006310:	00005517          	auipc	a0,0x5
    80006314:	48050513          	addi	a0,a0,1152 # 8000b790 <tickslock>
    80006318:	0017879b          	addiw	a5,a5,1
    8000631c:	00f72023          	sw	a5,0(a4)
    80006320:	00001097          	auipc	ra,0x1
    80006324:	538080e7          	jalr	1336(ra) # 80007858 <release>
    80006328:	f65ff06f          	j	8000628c <kerneltrap+0x8c>
    8000632c:	00001097          	auipc	ra,0x1
    80006330:	094080e7          	jalr	148(ra) # 800073c0 <uartintr>
    80006334:	fa5ff06f          	j	800062d8 <kerneltrap+0xd8>
    80006338:	00002517          	auipc	a0,0x2
    8000633c:	57050513          	addi	a0,a0,1392 # 800088a8 <_ZTV9Semaphore+0xf8>
    80006340:	00000097          	auipc	ra,0x0
    80006344:	71c080e7          	jalr	1820(ra) # 80006a5c <panic>

0000000080006348 <clockintr>:
    80006348:	fe010113          	addi	sp,sp,-32
    8000634c:	00813823          	sd	s0,16(sp)
    80006350:	00913423          	sd	s1,8(sp)
    80006354:	00113c23          	sd	ra,24(sp)
    80006358:	02010413          	addi	s0,sp,32
    8000635c:	00005497          	auipc	s1,0x5
    80006360:	43448493          	addi	s1,s1,1076 # 8000b790 <tickslock>
    80006364:	00048513          	mv	a0,s1
    80006368:	00001097          	auipc	ra,0x1
    8000636c:	424080e7          	jalr	1060(ra) # 8000778c <acquire>
    80006370:	00004717          	auipc	a4,0x4
    80006374:	33470713          	addi	a4,a4,820 # 8000a6a4 <ticks>
    80006378:	00072783          	lw	a5,0(a4)
    8000637c:	01013403          	ld	s0,16(sp)
    80006380:	01813083          	ld	ra,24(sp)
    80006384:	00048513          	mv	a0,s1
    80006388:	0017879b          	addiw	a5,a5,1
    8000638c:	00813483          	ld	s1,8(sp)
    80006390:	00f72023          	sw	a5,0(a4)
    80006394:	02010113          	addi	sp,sp,32
    80006398:	00001317          	auipc	t1,0x1
    8000639c:	4c030067          	jr	1216(t1) # 80007858 <release>

00000000800063a0 <devintr>:
    800063a0:	142027f3          	csrr	a5,scause
    800063a4:	00000513          	li	a0,0
    800063a8:	0007c463          	bltz	a5,800063b0 <devintr+0x10>
    800063ac:	00008067          	ret
    800063b0:	fe010113          	addi	sp,sp,-32
    800063b4:	00813823          	sd	s0,16(sp)
    800063b8:	00113c23          	sd	ra,24(sp)
    800063bc:	00913423          	sd	s1,8(sp)
    800063c0:	02010413          	addi	s0,sp,32
    800063c4:	0ff7f713          	andi	a4,a5,255
    800063c8:	00900693          	li	a3,9
    800063cc:	04d70c63          	beq	a4,a3,80006424 <devintr+0x84>
    800063d0:	fff00713          	li	a4,-1
    800063d4:	03f71713          	slli	a4,a4,0x3f
    800063d8:	00170713          	addi	a4,a4,1
    800063dc:	00e78c63          	beq	a5,a4,800063f4 <devintr+0x54>
    800063e0:	01813083          	ld	ra,24(sp)
    800063e4:	01013403          	ld	s0,16(sp)
    800063e8:	00813483          	ld	s1,8(sp)
    800063ec:	02010113          	addi	sp,sp,32
    800063f0:	00008067          	ret
    800063f4:	00000097          	auipc	ra,0x0
    800063f8:	c8c080e7          	jalr	-884(ra) # 80006080 <cpuid>
    800063fc:	06050663          	beqz	a0,80006468 <devintr+0xc8>
    80006400:	144027f3          	csrr	a5,sip
    80006404:	ffd7f793          	andi	a5,a5,-3
    80006408:	14479073          	csrw	sip,a5
    8000640c:	01813083          	ld	ra,24(sp)
    80006410:	01013403          	ld	s0,16(sp)
    80006414:	00813483          	ld	s1,8(sp)
    80006418:	00200513          	li	a0,2
    8000641c:	02010113          	addi	sp,sp,32
    80006420:	00008067          	ret
    80006424:	00000097          	auipc	ra,0x0
    80006428:	250080e7          	jalr	592(ra) # 80006674 <plic_claim>
    8000642c:	00a00793          	li	a5,10
    80006430:	00050493          	mv	s1,a0
    80006434:	06f50663          	beq	a0,a5,800064a0 <devintr+0x100>
    80006438:	00100513          	li	a0,1
    8000643c:	fa0482e3          	beqz	s1,800063e0 <devintr+0x40>
    80006440:	00048593          	mv	a1,s1
    80006444:	00002517          	auipc	a0,0x2
    80006448:	48450513          	addi	a0,a0,1156 # 800088c8 <_ZTV9Semaphore+0x118>
    8000644c:	00000097          	auipc	ra,0x0
    80006450:	66c080e7          	jalr	1644(ra) # 80006ab8 <__printf>
    80006454:	00048513          	mv	a0,s1
    80006458:	00000097          	auipc	ra,0x0
    8000645c:	254080e7          	jalr	596(ra) # 800066ac <plic_complete>
    80006460:	00100513          	li	a0,1
    80006464:	f7dff06f          	j	800063e0 <devintr+0x40>
    80006468:	00005517          	auipc	a0,0x5
    8000646c:	32850513          	addi	a0,a0,808 # 8000b790 <tickslock>
    80006470:	00001097          	auipc	ra,0x1
    80006474:	31c080e7          	jalr	796(ra) # 8000778c <acquire>
    80006478:	00004717          	auipc	a4,0x4
    8000647c:	22c70713          	addi	a4,a4,556 # 8000a6a4 <ticks>
    80006480:	00072783          	lw	a5,0(a4)
    80006484:	00005517          	auipc	a0,0x5
    80006488:	30c50513          	addi	a0,a0,780 # 8000b790 <tickslock>
    8000648c:	0017879b          	addiw	a5,a5,1
    80006490:	00f72023          	sw	a5,0(a4)
    80006494:	00001097          	auipc	ra,0x1
    80006498:	3c4080e7          	jalr	964(ra) # 80007858 <release>
    8000649c:	f65ff06f          	j	80006400 <devintr+0x60>
    800064a0:	00001097          	auipc	ra,0x1
    800064a4:	f20080e7          	jalr	-224(ra) # 800073c0 <uartintr>
    800064a8:	fadff06f          	j	80006454 <devintr+0xb4>
    800064ac:	0000                	unimp
	...

00000000800064b0 <kernelvec>:
    800064b0:	f0010113          	addi	sp,sp,-256
    800064b4:	00113023          	sd	ra,0(sp)
    800064b8:	00213423          	sd	sp,8(sp)
    800064bc:	00313823          	sd	gp,16(sp)
    800064c0:	00413c23          	sd	tp,24(sp)
    800064c4:	02513023          	sd	t0,32(sp)
    800064c8:	02613423          	sd	t1,40(sp)
    800064cc:	02713823          	sd	t2,48(sp)
    800064d0:	02813c23          	sd	s0,56(sp)
    800064d4:	04913023          	sd	s1,64(sp)
    800064d8:	04a13423          	sd	a0,72(sp)
    800064dc:	04b13823          	sd	a1,80(sp)
    800064e0:	04c13c23          	sd	a2,88(sp)
    800064e4:	06d13023          	sd	a3,96(sp)
    800064e8:	06e13423          	sd	a4,104(sp)
    800064ec:	06f13823          	sd	a5,112(sp)
    800064f0:	07013c23          	sd	a6,120(sp)
    800064f4:	09113023          	sd	a7,128(sp)
    800064f8:	09213423          	sd	s2,136(sp)
    800064fc:	09313823          	sd	s3,144(sp)
    80006500:	09413c23          	sd	s4,152(sp)
    80006504:	0b513023          	sd	s5,160(sp)
    80006508:	0b613423          	sd	s6,168(sp)
    8000650c:	0b713823          	sd	s7,176(sp)
    80006510:	0b813c23          	sd	s8,184(sp)
    80006514:	0d913023          	sd	s9,192(sp)
    80006518:	0da13423          	sd	s10,200(sp)
    8000651c:	0db13823          	sd	s11,208(sp)
    80006520:	0dc13c23          	sd	t3,216(sp)
    80006524:	0fd13023          	sd	t4,224(sp)
    80006528:	0fe13423          	sd	t5,232(sp)
    8000652c:	0ff13823          	sd	t6,240(sp)
    80006530:	cd1ff0ef          	jal	ra,80006200 <kerneltrap>
    80006534:	00013083          	ld	ra,0(sp)
    80006538:	00813103          	ld	sp,8(sp)
    8000653c:	01013183          	ld	gp,16(sp)
    80006540:	02013283          	ld	t0,32(sp)
    80006544:	02813303          	ld	t1,40(sp)
    80006548:	03013383          	ld	t2,48(sp)
    8000654c:	03813403          	ld	s0,56(sp)
    80006550:	04013483          	ld	s1,64(sp)
    80006554:	04813503          	ld	a0,72(sp)
    80006558:	05013583          	ld	a1,80(sp)
    8000655c:	05813603          	ld	a2,88(sp)
    80006560:	06013683          	ld	a3,96(sp)
    80006564:	06813703          	ld	a4,104(sp)
    80006568:	07013783          	ld	a5,112(sp)
    8000656c:	07813803          	ld	a6,120(sp)
    80006570:	08013883          	ld	a7,128(sp)
    80006574:	08813903          	ld	s2,136(sp)
    80006578:	09013983          	ld	s3,144(sp)
    8000657c:	09813a03          	ld	s4,152(sp)
    80006580:	0a013a83          	ld	s5,160(sp)
    80006584:	0a813b03          	ld	s6,168(sp)
    80006588:	0b013b83          	ld	s7,176(sp)
    8000658c:	0b813c03          	ld	s8,184(sp)
    80006590:	0c013c83          	ld	s9,192(sp)
    80006594:	0c813d03          	ld	s10,200(sp)
    80006598:	0d013d83          	ld	s11,208(sp)
    8000659c:	0d813e03          	ld	t3,216(sp)
    800065a0:	0e013e83          	ld	t4,224(sp)
    800065a4:	0e813f03          	ld	t5,232(sp)
    800065a8:	0f013f83          	ld	t6,240(sp)
    800065ac:	10010113          	addi	sp,sp,256
    800065b0:	10200073          	sret
    800065b4:	00000013          	nop
    800065b8:	00000013          	nop
    800065bc:	00000013          	nop

00000000800065c0 <timervec>:
    800065c0:	34051573          	csrrw	a0,mscratch,a0
    800065c4:	00b53023          	sd	a1,0(a0)
    800065c8:	00c53423          	sd	a2,8(a0)
    800065cc:	00d53823          	sd	a3,16(a0)
    800065d0:	01853583          	ld	a1,24(a0)
    800065d4:	02053603          	ld	a2,32(a0)
    800065d8:	0005b683          	ld	a3,0(a1)
    800065dc:	00c686b3          	add	a3,a3,a2
    800065e0:	00d5b023          	sd	a3,0(a1)
    800065e4:	00200593          	li	a1,2
    800065e8:	14459073          	csrw	sip,a1
    800065ec:	01053683          	ld	a3,16(a0)
    800065f0:	00853603          	ld	a2,8(a0)
    800065f4:	00053583          	ld	a1,0(a0)
    800065f8:	34051573          	csrrw	a0,mscratch,a0
    800065fc:	30200073          	mret

0000000080006600 <plicinit>:
    80006600:	ff010113          	addi	sp,sp,-16
    80006604:	00813423          	sd	s0,8(sp)
    80006608:	01010413          	addi	s0,sp,16
    8000660c:	00813403          	ld	s0,8(sp)
    80006610:	0c0007b7          	lui	a5,0xc000
    80006614:	00100713          	li	a4,1
    80006618:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    8000661c:	00e7a223          	sw	a4,4(a5)
    80006620:	01010113          	addi	sp,sp,16
    80006624:	00008067          	ret

0000000080006628 <plicinithart>:
    80006628:	ff010113          	addi	sp,sp,-16
    8000662c:	00813023          	sd	s0,0(sp)
    80006630:	00113423          	sd	ra,8(sp)
    80006634:	01010413          	addi	s0,sp,16
    80006638:	00000097          	auipc	ra,0x0
    8000663c:	a48080e7          	jalr	-1464(ra) # 80006080 <cpuid>
    80006640:	0085171b          	slliw	a4,a0,0x8
    80006644:	0c0027b7          	lui	a5,0xc002
    80006648:	00e787b3          	add	a5,a5,a4
    8000664c:	40200713          	li	a4,1026
    80006650:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80006654:	00813083          	ld	ra,8(sp)
    80006658:	00013403          	ld	s0,0(sp)
    8000665c:	00d5151b          	slliw	a0,a0,0xd
    80006660:	0c2017b7          	lui	a5,0xc201
    80006664:	00a78533          	add	a0,a5,a0
    80006668:	00052023          	sw	zero,0(a0)
    8000666c:	01010113          	addi	sp,sp,16
    80006670:	00008067          	ret

0000000080006674 <plic_claim>:
    80006674:	ff010113          	addi	sp,sp,-16
    80006678:	00813023          	sd	s0,0(sp)
    8000667c:	00113423          	sd	ra,8(sp)
    80006680:	01010413          	addi	s0,sp,16
    80006684:	00000097          	auipc	ra,0x0
    80006688:	9fc080e7          	jalr	-1540(ra) # 80006080 <cpuid>
    8000668c:	00813083          	ld	ra,8(sp)
    80006690:	00013403          	ld	s0,0(sp)
    80006694:	00d5151b          	slliw	a0,a0,0xd
    80006698:	0c2017b7          	lui	a5,0xc201
    8000669c:	00a78533          	add	a0,a5,a0
    800066a0:	00452503          	lw	a0,4(a0)
    800066a4:	01010113          	addi	sp,sp,16
    800066a8:	00008067          	ret

00000000800066ac <plic_complete>:
    800066ac:	fe010113          	addi	sp,sp,-32
    800066b0:	00813823          	sd	s0,16(sp)
    800066b4:	00913423          	sd	s1,8(sp)
    800066b8:	00113c23          	sd	ra,24(sp)
    800066bc:	02010413          	addi	s0,sp,32
    800066c0:	00050493          	mv	s1,a0
    800066c4:	00000097          	auipc	ra,0x0
    800066c8:	9bc080e7          	jalr	-1604(ra) # 80006080 <cpuid>
    800066cc:	01813083          	ld	ra,24(sp)
    800066d0:	01013403          	ld	s0,16(sp)
    800066d4:	00d5179b          	slliw	a5,a0,0xd
    800066d8:	0c201737          	lui	a4,0xc201
    800066dc:	00f707b3          	add	a5,a4,a5
    800066e0:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    800066e4:	00813483          	ld	s1,8(sp)
    800066e8:	02010113          	addi	sp,sp,32
    800066ec:	00008067          	ret

00000000800066f0 <consolewrite>:
    800066f0:	fb010113          	addi	sp,sp,-80
    800066f4:	04813023          	sd	s0,64(sp)
    800066f8:	04113423          	sd	ra,72(sp)
    800066fc:	02913c23          	sd	s1,56(sp)
    80006700:	03213823          	sd	s2,48(sp)
    80006704:	03313423          	sd	s3,40(sp)
    80006708:	03413023          	sd	s4,32(sp)
    8000670c:	01513c23          	sd	s5,24(sp)
    80006710:	05010413          	addi	s0,sp,80
    80006714:	06c05c63          	blez	a2,8000678c <consolewrite+0x9c>
    80006718:	00060993          	mv	s3,a2
    8000671c:	00050a13          	mv	s4,a0
    80006720:	00058493          	mv	s1,a1
    80006724:	00000913          	li	s2,0
    80006728:	fff00a93          	li	s5,-1
    8000672c:	01c0006f          	j	80006748 <consolewrite+0x58>
    80006730:	fbf44503          	lbu	a0,-65(s0)
    80006734:	0019091b          	addiw	s2,s2,1
    80006738:	00148493          	addi	s1,s1,1
    8000673c:	00001097          	auipc	ra,0x1
    80006740:	a9c080e7          	jalr	-1380(ra) # 800071d8 <uartputc>
    80006744:	03298063          	beq	s3,s2,80006764 <consolewrite+0x74>
    80006748:	00048613          	mv	a2,s1
    8000674c:	00100693          	li	a3,1
    80006750:	000a0593          	mv	a1,s4
    80006754:	fbf40513          	addi	a0,s0,-65
    80006758:	00000097          	auipc	ra,0x0
    8000675c:	9e0080e7          	jalr	-1568(ra) # 80006138 <either_copyin>
    80006760:	fd5518e3          	bne	a0,s5,80006730 <consolewrite+0x40>
    80006764:	04813083          	ld	ra,72(sp)
    80006768:	04013403          	ld	s0,64(sp)
    8000676c:	03813483          	ld	s1,56(sp)
    80006770:	02813983          	ld	s3,40(sp)
    80006774:	02013a03          	ld	s4,32(sp)
    80006778:	01813a83          	ld	s5,24(sp)
    8000677c:	00090513          	mv	a0,s2
    80006780:	03013903          	ld	s2,48(sp)
    80006784:	05010113          	addi	sp,sp,80
    80006788:	00008067          	ret
    8000678c:	00000913          	li	s2,0
    80006790:	fd5ff06f          	j	80006764 <consolewrite+0x74>

0000000080006794 <consoleread>:
    80006794:	f9010113          	addi	sp,sp,-112
    80006798:	06813023          	sd	s0,96(sp)
    8000679c:	04913c23          	sd	s1,88(sp)
    800067a0:	05213823          	sd	s2,80(sp)
    800067a4:	05313423          	sd	s3,72(sp)
    800067a8:	05413023          	sd	s4,64(sp)
    800067ac:	03513c23          	sd	s5,56(sp)
    800067b0:	03613823          	sd	s6,48(sp)
    800067b4:	03713423          	sd	s7,40(sp)
    800067b8:	03813023          	sd	s8,32(sp)
    800067bc:	06113423          	sd	ra,104(sp)
    800067c0:	01913c23          	sd	s9,24(sp)
    800067c4:	07010413          	addi	s0,sp,112
    800067c8:	00060b93          	mv	s7,a2
    800067cc:	00050913          	mv	s2,a0
    800067d0:	00058c13          	mv	s8,a1
    800067d4:	00060b1b          	sext.w	s6,a2
    800067d8:	00005497          	auipc	s1,0x5
    800067dc:	fe048493          	addi	s1,s1,-32 # 8000b7b8 <cons>
    800067e0:	00400993          	li	s3,4
    800067e4:	fff00a13          	li	s4,-1
    800067e8:	00a00a93          	li	s5,10
    800067ec:	05705e63          	blez	s7,80006848 <consoleread+0xb4>
    800067f0:	09c4a703          	lw	a4,156(s1)
    800067f4:	0984a783          	lw	a5,152(s1)
    800067f8:	0007071b          	sext.w	a4,a4
    800067fc:	08e78463          	beq	a5,a4,80006884 <consoleread+0xf0>
    80006800:	07f7f713          	andi	a4,a5,127
    80006804:	00e48733          	add	a4,s1,a4
    80006808:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    8000680c:	0017869b          	addiw	a3,a5,1
    80006810:	08d4ac23          	sw	a3,152(s1)
    80006814:	00070c9b          	sext.w	s9,a4
    80006818:	0b370663          	beq	a4,s3,800068c4 <consoleread+0x130>
    8000681c:	00100693          	li	a3,1
    80006820:	f9f40613          	addi	a2,s0,-97
    80006824:	000c0593          	mv	a1,s8
    80006828:	00090513          	mv	a0,s2
    8000682c:	f8e40fa3          	sb	a4,-97(s0)
    80006830:	00000097          	auipc	ra,0x0
    80006834:	8bc080e7          	jalr	-1860(ra) # 800060ec <either_copyout>
    80006838:	01450863          	beq	a0,s4,80006848 <consoleread+0xb4>
    8000683c:	001c0c13          	addi	s8,s8,1
    80006840:	fffb8b9b          	addiw	s7,s7,-1
    80006844:	fb5c94e3          	bne	s9,s5,800067ec <consoleread+0x58>
    80006848:	000b851b          	sext.w	a0,s7
    8000684c:	06813083          	ld	ra,104(sp)
    80006850:	06013403          	ld	s0,96(sp)
    80006854:	05813483          	ld	s1,88(sp)
    80006858:	05013903          	ld	s2,80(sp)
    8000685c:	04813983          	ld	s3,72(sp)
    80006860:	04013a03          	ld	s4,64(sp)
    80006864:	03813a83          	ld	s5,56(sp)
    80006868:	02813b83          	ld	s7,40(sp)
    8000686c:	02013c03          	ld	s8,32(sp)
    80006870:	01813c83          	ld	s9,24(sp)
    80006874:	40ab053b          	subw	a0,s6,a0
    80006878:	03013b03          	ld	s6,48(sp)
    8000687c:	07010113          	addi	sp,sp,112
    80006880:	00008067          	ret
    80006884:	00001097          	auipc	ra,0x1
    80006888:	1d8080e7          	jalr	472(ra) # 80007a5c <push_on>
    8000688c:	0984a703          	lw	a4,152(s1)
    80006890:	09c4a783          	lw	a5,156(s1)
    80006894:	0007879b          	sext.w	a5,a5
    80006898:	fef70ce3          	beq	a4,a5,80006890 <consoleread+0xfc>
    8000689c:	00001097          	auipc	ra,0x1
    800068a0:	234080e7          	jalr	564(ra) # 80007ad0 <pop_on>
    800068a4:	0984a783          	lw	a5,152(s1)
    800068a8:	07f7f713          	andi	a4,a5,127
    800068ac:	00e48733          	add	a4,s1,a4
    800068b0:	01874703          	lbu	a4,24(a4)
    800068b4:	0017869b          	addiw	a3,a5,1
    800068b8:	08d4ac23          	sw	a3,152(s1)
    800068bc:	00070c9b          	sext.w	s9,a4
    800068c0:	f5371ee3          	bne	a4,s3,8000681c <consoleread+0x88>
    800068c4:	000b851b          	sext.w	a0,s7
    800068c8:	f96bf2e3          	bgeu	s7,s6,8000684c <consoleread+0xb8>
    800068cc:	08f4ac23          	sw	a5,152(s1)
    800068d0:	f7dff06f          	j	8000684c <consoleread+0xb8>

00000000800068d4 <consputc>:
    800068d4:	10000793          	li	a5,256
    800068d8:	00f50663          	beq	a0,a5,800068e4 <consputc+0x10>
    800068dc:	00001317          	auipc	t1,0x1
    800068e0:	9f430067          	jr	-1548(t1) # 800072d0 <uartputc_sync>
    800068e4:	ff010113          	addi	sp,sp,-16
    800068e8:	00113423          	sd	ra,8(sp)
    800068ec:	00813023          	sd	s0,0(sp)
    800068f0:	01010413          	addi	s0,sp,16
    800068f4:	00800513          	li	a0,8
    800068f8:	00001097          	auipc	ra,0x1
    800068fc:	9d8080e7          	jalr	-1576(ra) # 800072d0 <uartputc_sync>
    80006900:	02000513          	li	a0,32
    80006904:	00001097          	auipc	ra,0x1
    80006908:	9cc080e7          	jalr	-1588(ra) # 800072d0 <uartputc_sync>
    8000690c:	00013403          	ld	s0,0(sp)
    80006910:	00813083          	ld	ra,8(sp)
    80006914:	00800513          	li	a0,8
    80006918:	01010113          	addi	sp,sp,16
    8000691c:	00001317          	auipc	t1,0x1
    80006920:	9b430067          	jr	-1612(t1) # 800072d0 <uartputc_sync>

0000000080006924 <consoleintr>:
    80006924:	fe010113          	addi	sp,sp,-32
    80006928:	00813823          	sd	s0,16(sp)
    8000692c:	00913423          	sd	s1,8(sp)
    80006930:	01213023          	sd	s2,0(sp)
    80006934:	00113c23          	sd	ra,24(sp)
    80006938:	02010413          	addi	s0,sp,32
    8000693c:	00005917          	auipc	s2,0x5
    80006940:	e7c90913          	addi	s2,s2,-388 # 8000b7b8 <cons>
    80006944:	00050493          	mv	s1,a0
    80006948:	00090513          	mv	a0,s2
    8000694c:	00001097          	auipc	ra,0x1
    80006950:	e40080e7          	jalr	-448(ra) # 8000778c <acquire>
    80006954:	02048c63          	beqz	s1,8000698c <consoleintr+0x68>
    80006958:	0a092783          	lw	a5,160(s2)
    8000695c:	09892703          	lw	a4,152(s2)
    80006960:	07f00693          	li	a3,127
    80006964:	40e7873b          	subw	a4,a5,a4
    80006968:	02e6e263          	bltu	a3,a4,8000698c <consoleintr+0x68>
    8000696c:	00d00713          	li	a4,13
    80006970:	04e48063          	beq	s1,a4,800069b0 <consoleintr+0x8c>
    80006974:	07f7f713          	andi	a4,a5,127
    80006978:	00e90733          	add	a4,s2,a4
    8000697c:	0017879b          	addiw	a5,a5,1
    80006980:	0af92023          	sw	a5,160(s2)
    80006984:	00970c23          	sb	s1,24(a4)
    80006988:	08f92e23          	sw	a5,156(s2)
    8000698c:	01013403          	ld	s0,16(sp)
    80006990:	01813083          	ld	ra,24(sp)
    80006994:	00813483          	ld	s1,8(sp)
    80006998:	00013903          	ld	s2,0(sp)
    8000699c:	00005517          	auipc	a0,0x5
    800069a0:	e1c50513          	addi	a0,a0,-484 # 8000b7b8 <cons>
    800069a4:	02010113          	addi	sp,sp,32
    800069a8:	00001317          	auipc	t1,0x1
    800069ac:	eb030067          	jr	-336(t1) # 80007858 <release>
    800069b0:	00a00493          	li	s1,10
    800069b4:	fc1ff06f          	j	80006974 <consoleintr+0x50>

00000000800069b8 <consoleinit>:
    800069b8:	fe010113          	addi	sp,sp,-32
    800069bc:	00113c23          	sd	ra,24(sp)
    800069c0:	00813823          	sd	s0,16(sp)
    800069c4:	00913423          	sd	s1,8(sp)
    800069c8:	02010413          	addi	s0,sp,32
    800069cc:	00005497          	auipc	s1,0x5
    800069d0:	dec48493          	addi	s1,s1,-532 # 8000b7b8 <cons>
    800069d4:	00048513          	mv	a0,s1
    800069d8:	00002597          	auipc	a1,0x2
    800069dc:	f4858593          	addi	a1,a1,-184 # 80008920 <_ZTV9Semaphore+0x170>
    800069e0:	00001097          	auipc	ra,0x1
    800069e4:	d88080e7          	jalr	-632(ra) # 80007768 <initlock>
    800069e8:	00000097          	auipc	ra,0x0
    800069ec:	7ac080e7          	jalr	1964(ra) # 80007194 <uartinit>
    800069f0:	01813083          	ld	ra,24(sp)
    800069f4:	01013403          	ld	s0,16(sp)
    800069f8:	00000797          	auipc	a5,0x0
    800069fc:	d9c78793          	addi	a5,a5,-612 # 80006794 <consoleread>
    80006a00:	0af4bc23          	sd	a5,184(s1)
    80006a04:	00000797          	auipc	a5,0x0
    80006a08:	cec78793          	addi	a5,a5,-788 # 800066f0 <consolewrite>
    80006a0c:	0cf4b023          	sd	a5,192(s1)
    80006a10:	00813483          	ld	s1,8(sp)
    80006a14:	02010113          	addi	sp,sp,32
    80006a18:	00008067          	ret

0000000080006a1c <console_read>:
    80006a1c:	ff010113          	addi	sp,sp,-16
    80006a20:	00813423          	sd	s0,8(sp)
    80006a24:	01010413          	addi	s0,sp,16
    80006a28:	00813403          	ld	s0,8(sp)
    80006a2c:	00005317          	auipc	t1,0x5
    80006a30:	e4433303          	ld	t1,-444(t1) # 8000b870 <devsw+0x10>
    80006a34:	01010113          	addi	sp,sp,16
    80006a38:	00030067          	jr	t1

0000000080006a3c <console_write>:
    80006a3c:	ff010113          	addi	sp,sp,-16
    80006a40:	00813423          	sd	s0,8(sp)
    80006a44:	01010413          	addi	s0,sp,16
    80006a48:	00813403          	ld	s0,8(sp)
    80006a4c:	00005317          	auipc	t1,0x5
    80006a50:	e2c33303          	ld	t1,-468(t1) # 8000b878 <devsw+0x18>
    80006a54:	01010113          	addi	sp,sp,16
    80006a58:	00030067          	jr	t1

0000000080006a5c <panic>:
    80006a5c:	fe010113          	addi	sp,sp,-32
    80006a60:	00113c23          	sd	ra,24(sp)
    80006a64:	00813823          	sd	s0,16(sp)
    80006a68:	00913423          	sd	s1,8(sp)
    80006a6c:	02010413          	addi	s0,sp,32
    80006a70:	00050493          	mv	s1,a0
    80006a74:	00002517          	auipc	a0,0x2
    80006a78:	eb450513          	addi	a0,a0,-332 # 80008928 <_ZTV9Semaphore+0x178>
    80006a7c:	00005797          	auipc	a5,0x5
    80006a80:	e807ae23          	sw	zero,-356(a5) # 8000b918 <pr+0x18>
    80006a84:	00000097          	auipc	ra,0x0
    80006a88:	034080e7          	jalr	52(ra) # 80006ab8 <__printf>
    80006a8c:	00048513          	mv	a0,s1
    80006a90:	00000097          	auipc	ra,0x0
    80006a94:	028080e7          	jalr	40(ra) # 80006ab8 <__printf>
    80006a98:	00002517          	auipc	a0,0x2
    80006a9c:	a6050513          	addi	a0,a0,-1440 # 800084f8 <_ZTV7WorkerD+0x168>
    80006aa0:	00000097          	auipc	ra,0x0
    80006aa4:	018080e7          	jalr	24(ra) # 80006ab8 <__printf>
    80006aa8:	00100793          	li	a5,1
    80006aac:	00004717          	auipc	a4,0x4
    80006ab0:	bef72e23          	sw	a5,-1028(a4) # 8000a6a8 <panicked>
    80006ab4:	0000006f          	j	80006ab4 <panic+0x58>

0000000080006ab8 <__printf>:
    80006ab8:	f3010113          	addi	sp,sp,-208
    80006abc:	08813023          	sd	s0,128(sp)
    80006ac0:	07313423          	sd	s3,104(sp)
    80006ac4:	09010413          	addi	s0,sp,144
    80006ac8:	05813023          	sd	s8,64(sp)
    80006acc:	08113423          	sd	ra,136(sp)
    80006ad0:	06913c23          	sd	s1,120(sp)
    80006ad4:	07213823          	sd	s2,112(sp)
    80006ad8:	07413023          	sd	s4,96(sp)
    80006adc:	05513c23          	sd	s5,88(sp)
    80006ae0:	05613823          	sd	s6,80(sp)
    80006ae4:	05713423          	sd	s7,72(sp)
    80006ae8:	03913c23          	sd	s9,56(sp)
    80006aec:	03a13823          	sd	s10,48(sp)
    80006af0:	03b13423          	sd	s11,40(sp)
    80006af4:	00005317          	auipc	t1,0x5
    80006af8:	e0c30313          	addi	t1,t1,-500 # 8000b900 <pr>
    80006afc:	01832c03          	lw	s8,24(t1)
    80006b00:	00b43423          	sd	a1,8(s0)
    80006b04:	00c43823          	sd	a2,16(s0)
    80006b08:	00d43c23          	sd	a3,24(s0)
    80006b0c:	02e43023          	sd	a4,32(s0)
    80006b10:	02f43423          	sd	a5,40(s0)
    80006b14:	03043823          	sd	a6,48(s0)
    80006b18:	03143c23          	sd	a7,56(s0)
    80006b1c:	00050993          	mv	s3,a0
    80006b20:	4a0c1663          	bnez	s8,80006fcc <__printf+0x514>
    80006b24:	60098c63          	beqz	s3,8000713c <__printf+0x684>
    80006b28:	0009c503          	lbu	a0,0(s3)
    80006b2c:	00840793          	addi	a5,s0,8
    80006b30:	f6f43c23          	sd	a5,-136(s0)
    80006b34:	00000493          	li	s1,0
    80006b38:	22050063          	beqz	a0,80006d58 <__printf+0x2a0>
    80006b3c:	00002a37          	lui	s4,0x2
    80006b40:	00018ab7          	lui	s5,0x18
    80006b44:	000f4b37          	lui	s6,0xf4
    80006b48:	00989bb7          	lui	s7,0x989
    80006b4c:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80006b50:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80006b54:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80006b58:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    80006b5c:	00148c9b          	addiw	s9,s1,1
    80006b60:	02500793          	li	a5,37
    80006b64:	01998933          	add	s2,s3,s9
    80006b68:	38f51263          	bne	a0,a5,80006eec <__printf+0x434>
    80006b6c:	00094783          	lbu	a5,0(s2)
    80006b70:	00078c9b          	sext.w	s9,a5
    80006b74:	1e078263          	beqz	a5,80006d58 <__printf+0x2a0>
    80006b78:	0024849b          	addiw	s1,s1,2
    80006b7c:	07000713          	li	a4,112
    80006b80:	00998933          	add	s2,s3,s1
    80006b84:	38e78a63          	beq	a5,a4,80006f18 <__printf+0x460>
    80006b88:	20f76863          	bltu	a4,a5,80006d98 <__printf+0x2e0>
    80006b8c:	42a78863          	beq	a5,a0,80006fbc <__printf+0x504>
    80006b90:	06400713          	li	a4,100
    80006b94:	40e79663          	bne	a5,a4,80006fa0 <__printf+0x4e8>
    80006b98:	f7843783          	ld	a5,-136(s0)
    80006b9c:	0007a603          	lw	a2,0(a5)
    80006ba0:	00878793          	addi	a5,a5,8
    80006ba4:	f6f43c23          	sd	a5,-136(s0)
    80006ba8:	42064a63          	bltz	a2,80006fdc <__printf+0x524>
    80006bac:	00a00713          	li	a4,10
    80006bb0:	02e677bb          	remuw	a5,a2,a4
    80006bb4:	00002d97          	auipc	s11,0x2
    80006bb8:	d9cd8d93          	addi	s11,s11,-612 # 80008950 <digits>
    80006bbc:	00900593          	li	a1,9
    80006bc0:	0006051b          	sext.w	a0,a2
    80006bc4:	00000c93          	li	s9,0
    80006bc8:	02079793          	slli	a5,a5,0x20
    80006bcc:	0207d793          	srli	a5,a5,0x20
    80006bd0:	00fd87b3          	add	a5,s11,a5
    80006bd4:	0007c783          	lbu	a5,0(a5)
    80006bd8:	02e656bb          	divuw	a3,a2,a4
    80006bdc:	f8f40023          	sb	a5,-128(s0)
    80006be0:	14c5d863          	bge	a1,a2,80006d30 <__printf+0x278>
    80006be4:	06300593          	li	a1,99
    80006be8:	00100c93          	li	s9,1
    80006bec:	02e6f7bb          	remuw	a5,a3,a4
    80006bf0:	02079793          	slli	a5,a5,0x20
    80006bf4:	0207d793          	srli	a5,a5,0x20
    80006bf8:	00fd87b3          	add	a5,s11,a5
    80006bfc:	0007c783          	lbu	a5,0(a5)
    80006c00:	02e6d73b          	divuw	a4,a3,a4
    80006c04:	f8f400a3          	sb	a5,-127(s0)
    80006c08:	12a5f463          	bgeu	a1,a0,80006d30 <__printf+0x278>
    80006c0c:	00a00693          	li	a3,10
    80006c10:	00900593          	li	a1,9
    80006c14:	02d777bb          	remuw	a5,a4,a3
    80006c18:	02079793          	slli	a5,a5,0x20
    80006c1c:	0207d793          	srli	a5,a5,0x20
    80006c20:	00fd87b3          	add	a5,s11,a5
    80006c24:	0007c503          	lbu	a0,0(a5)
    80006c28:	02d757bb          	divuw	a5,a4,a3
    80006c2c:	f8a40123          	sb	a0,-126(s0)
    80006c30:	48e5f263          	bgeu	a1,a4,800070b4 <__printf+0x5fc>
    80006c34:	06300513          	li	a0,99
    80006c38:	02d7f5bb          	remuw	a1,a5,a3
    80006c3c:	02059593          	slli	a1,a1,0x20
    80006c40:	0205d593          	srli	a1,a1,0x20
    80006c44:	00bd85b3          	add	a1,s11,a1
    80006c48:	0005c583          	lbu	a1,0(a1)
    80006c4c:	02d7d7bb          	divuw	a5,a5,a3
    80006c50:	f8b401a3          	sb	a1,-125(s0)
    80006c54:	48e57263          	bgeu	a0,a4,800070d8 <__printf+0x620>
    80006c58:	3e700513          	li	a0,999
    80006c5c:	02d7f5bb          	remuw	a1,a5,a3
    80006c60:	02059593          	slli	a1,a1,0x20
    80006c64:	0205d593          	srli	a1,a1,0x20
    80006c68:	00bd85b3          	add	a1,s11,a1
    80006c6c:	0005c583          	lbu	a1,0(a1)
    80006c70:	02d7d7bb          	divuw	a5,a5,a3
    80006c74:	f8b40223          	sb	a1,-124(s0)
    80006c78:	46e57663          	bgeu	a0,a4,800070e4 <__printf+0x62c>
    80006c7c:	02d7f5bb          	remuw	a1,a5,a3
    80006c80:	02059593          	slli	a1,a1,0x20
    80006c84:	0205d593          	srli	a1,a1,0x20
    80006c88:	00bd85b3          	add	a1,s11,a1
    80006c8c:	0005c583          	lbu	a1,0(a1)
    80006c90:	02d7d7bb          	divuw	a5,a5,a3
    80006c94:	f8b402a3          	sb	a1,-123(s0)
    80006c98:	46ea7863          	bgeu	s4,a4,80007108 <__printf+0x650>
    80006c9c:	02d7f5bb          	remuw	a1,a5,a3
    80006ca0:	02059593          	slli	a1,a1,0x20
    80006ca4:	0205d593          	srli	a1,a1,0x20
    80006ca8:	00bd85b3          	add	a1,s11,a1
    80006cac:	0005c583          	lbu	a1,0(a1)
    80006cb0:	02d7d7bb          	divuw	a5,a5,a3
    80006cb4:	f8b40323          	sb	a1,-122(s0)
    80006cb8:	3eeaf863          	bgeu	s5,a4,800070a8 <__printf+0x5f0>
    80006cbc:	02d7f5bb          	remuw	a1,a5,a3
    80006cc0:	02059593          	slli	a1,a1,0x20
    80006cc4:	0205d593          	srli	a1,a1,0x20
    80006cc8:	00bd85b3          	add	a1,s11,a1
    80006ccc:	0005c583          	lbu	a1,0(a1)
    80006cd0:	02d7d7bb          	divuw	a5,a5,a3
    80006cd4:	f8b403a3          	sb	a1,-121(s0)
    80006cd8:	42eb7e63          	bgeu	s6,a4,80007114 <__printf+0x65c>
    80006cdc:	02d7f5bb          	remuw	a1,a5,a3
    80006ce0:	02059593          	slli	a1,a1,0x20
    80006ce4:	0205d593          	srli	a1,a1,0x20
    80006ce8:	00bd85b3          	add	a1,s11,a1
    80006cec:	0005c583          	lbu	a1,0(a1)
    80006cf0:	02d7d7bb          	divuw	a5,a5,a3
    80006cf4:	f8b40423          	sb	a1,-120(s0)
    80006cf8:	42ebfc63          	bgeu	s7,a4,80007130 <__printf+0x678>
    80006cfc:	02079793          	slli	a5,a5,0x20
    80006d00:	0207d793          	srli	a5,a5,0x20
    80006d04:	00fd8db3          	add	s11,s11,a5
    80006d08:	000dc703          	lbu	a4,0(s11)
    80006d0c:	00a00793          	li	a5,10
    80006d10:	00900c93          	li	s9,9
    80006d14:	f8e404a3          	sb	a4,-119(s0)
    80006d18:	00065c63          	bgez	a2,80006d30 <__printf+0x278>
    80006d1c:	f9040713          	addi	a4,s0,-112
    80006d20:	00f70733          	add	a4,a4,a5
    80006d24:	02d00693          	li	a3,45
    80006d28:	fed70823          	sb	a3,-16(a4)
    80006d2c:	00078c93          	mv	s9,a5
    80006d30:	f8040793          	addi	a5,s0,-128
    80006d34:	01978cb3          	add	s9,a5,s9
    80006d38:	f7f40d13          	addi	s10,s0,-129
    80006d3c:	000cc503          	lbu	a0,0(s9)
    80006d40:	fffc8c93          	addi	s9,s9,-1
    80006d44:	00000097          	auipc	ra,0x0
    80006d48:	b90080e7          	jalr	-1136(ra) # 800068d4 <consputc>
    80006d4c:	ffac98e3          	bne	s9,s10,80006d3c <__printf+0x284>
    80006d50:	00094503          	lbu	a0,0(s2)
    80006d54:	e00514e3          	bnez	a0,80006b5c <__printf+0xa4>
    80006d58:	1a0c1663          	bnez	s8,80006f04 <__printf+0x44c>
    80006d5c:	08813083          	ld	ra,136(sp)
    80006d60:	08013403          	ld	s0,128(sp)
    80006d64:	07813483          	ld	s1,120(sp)
    80006d68:	07013903          	ld	s2,112(sp)
    80006d6c:	06813983          	ld	s3,104(sp)
    80006d70:	06013a03          	ld	s4,96(sp)
    80006d74:	05813a83          	ld	s5,88(sp)
    80006d78:	05013b03          	ld	s6,80(sp)
    80006d7c:	04813b83          	ld	s7,72(sp)
    80006d80:	04013c03          	ld	s8,64(sp)
    80006d84:	03813c83          	ld	s9,56(sp)
    80006d88:	03013d03          	ld	s10,48(sp)
    80006d8c:	02813d83          	ld	s11,40(sp)
    80006d90:	0d010113          	addi	sp,sp,208
    80006d94:	00008067          	ret
    80006d98:	07300713          	li	a4,115
    80006d9c:	1ce78a63          	beq	a5,a4,80006f70 <__printf+0x4b8>
    80006da0:	07800713          	li	a4,120
    80006da4:	1ee79e63          	bne	a5,a4,80006fa0 <__printf+0x4e8>
    80006da8:	f7843783          	ld	a5,-136(s0)
    80006dac:	0007a703          	lw	a4,0(a5)
    80006db0:	00878793          	addi	a5,a5,8
    80006db4:	f6f43c23          	sd	a5,-136(s0)
    80006db8:	28074263          	bltz	a4,8000703c <__printf+0x584>
    80006dbc:	00002d97          	auipc	s11,0x2
    80006dc0:	b94d8d93          	addi	s11,s11,-1132 # 80008950 <digits>
    80006dc4:	00f77793          	andi	a5,a4,15
    80006dc8:	00fd87b3          	add	a5,s11,a5
    80006dcc:	0007c683          	lbu	a3,0(a5)
    80006dd0:	00f00613          	li	a2,15
    80006dd4:	0007079b          	sext.w	a5,a4
    80006dd8:	f8d40023          	sb	a3,-128(s0)
    80006ddc:	0047559b          	srliw	a1,a4,0x4
    80006de0:	0047569b          	srliw	a3,a4,0x4
    80006de4:	00000c93          	li	s9,0
    80006de8:	0ee65063          	bge	a2,a4,80006ec8 <__printf+0x410>
    80006dec:	00f6f693          	andi	a3,a3,15
    80006df0:	00dd86b3          	add	a3,s11,a3
    80006df4:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    80006df8:	0087d79b          	srliw	a5,a5,0x8
    80006dfc:	00100c93          	li	s9,1
    80006e00:	f8d400a3          	sb	a3,-127(s0)
    80006e04:	0cb67263          	bgeu	a2,a1,80006ec8 <__printf+0x410>
    80006e08:	00f7f693          	andi	a3,a5,15
    80006e0c:	00dd86b3          	add	a3,s11,a3
    80006e10:	0006c583          	lbu	a1,0(a3)
    80006e14:	00f00613          	li	a2,15
    80006e18:	0047d69b          	srliw	a3,a5,0x4
    80006e1c:	f8b40123          	sb	a1,-126(s0)
    80006e20:	0047d593          	srli	a1,a5,0x4
    80006e24:	28f67e63          	bgeu	a2,a5,800070c0 <__printf+0x608>
    80006e28:	00f6f693          	andi	a3,a3,15
    80006e2c:	00dd86b3          	add	a3,s11,a3
    80006e30:	0006c503          	lbu	a0,0(a3)
    80006e34:	0087d813          	srli	a6,a5,0x8
    80006e38:	0087d69b          	srliw	a3,a5,0x8
    80006e3c:	f8a401a3          	sb	a0,-125(s0)
    80006e40:	28b67663          	bgeu	a2,a1,800070cc <__printf+0x614>
    80006e44:	00f6f693          	andi	a3,a3,15
    80006e48:	00dd86b3          	add	a3,s11,a3
    80006e4c:	0006c583          	lbu	a1,0(a3)
    80006e50:	00c7d513          	srli	a0,a5,0xc
    80006e54:	00c7d69b          	srliw	a3,a5,0xc
    80006e58:	f8b40223          	sb	a1,-124(s0)
    80006e5c:	29067a63          	bgeu	a2,a6,800070f0 <__printf+0x638>
    80006e60:	00f6f693          	andi	a3,a3,15
    80006e64:	00dd86b3          	add	a3,s11,a3
    80006e68:	0006c583          	lbu	a1,0(a3)
    80006e6c:	0107d813          	srli	a6,a5,0x10
    80006e70:	0107d69b          	srliw	a3,a5,0x10
    80006e74:	f8b402a3          	sb	a1,-123(s0)
    80006e78:	28a67263          	bgeu	a2,a0,800070fc <__printf+0x644>
    80006e7c:	00f6f693          	andi	a3,a3,15
    80006e80:	00dd86b3          	add	a3,s11,a3
    80006e84:	0006c683          	lbu	a3,0(a3)
    80006e88:	0147d79b          	srliw	a5,a5,0x14
    80006e8c:	f8d40323          	sb	a3,-122(s0)
    80006e90:	21067663          	bgeu	a2,a6,8000709c <__printf+0x5e4>
    80006e94:	02079793          	slli	a5,a5,0x20
    80006e98:	0207d793          	srli	a5,a5,0x20
    80006e9c:	00fd8db3          	add	s11,s11,a5
    80006ea0:	000dc683          	lbu	a3,0(s11)
    80006ea4:	00800793          	li	a5,8
    80006ea8:	00700c93          	li	s9,7
    80006eac:	f8d403a3          	sb	a3,-121(s0)
    80006eb0:	00075c63          	bgez	a4,80006ec8 <__printf+0x410>
    80006eb4:	f9040713          	addi	a4,s0,-112
    80006eb8:	00f70733          	add	a4,a4,a5
    80006ebc:	02d00693          	li	a3,45
    80006ec0:	fed70823          	sb	a3,-16(a4)
    80006ec4:	00078c93          	mv	s9,a5
    80006ec8:	f8040793          	addi	a5,s0,-128
    80006ecc:	01978cb3          	add	s9,a5,s9
    80006ed0:	f7f40d13          	addi	s10,s0,-129
    80006ed4:	000cc503          	lbu	a0,0(s9)
    80006ed8:	fffc8c93          	addi	s9,s9,-1
    80006edc:	00000097          	auipc	ra,0x0
    80006ee0:	9f8080e7          	jalr	-1544(ra) # 800068d4 <consputc>
    80006ee4:	ff9d18e3          	bne	s10,s9,80006ed4 <__printf+0x41c>
    80006ee8:	0100006f          	j	80006ef8 <__printf+0x440>
    80006eec:	00000097          	auipc	ra,0x0
    80006ef0:	9e8080e7          	jalr	-1560(ra) # 800068d4 <consputc>
    80006ef4:	000c8493          	mv	s1,s9
    80006ef8:	00094503          	lbu	a0,0(s2)
    80006efc:	c60510e3          	bnez	a0,80006b5c <__printf+0xa4>
    80006f00:	e40c0ee3          	beqz	s8,80006d5c <__printf+0x2a4>
    80006f04:	00005517          	auipc	a0,0x5
    80006f08:	9fc50513          	addi	a0,a0,-1540 # 8000b900 <pr>
    80006f0c:	00001097          	auipc	ra,0x1
    80006f10:	94c080e7          	jalr	-1716(ra) # 80007858 <release>
    80006f14:	e49ff06f          	j	80006d5c <__printf+0x2a4>
    80006f18:	f7843783          	ld	a5,-136(s0)
    80006f1c:	03000513          	li	a0,48
    80006f20:	01000d13          	li	s10,16
    80006f24:	00878713          	addi	a4,a5,8
    80006f28:	0007bc83          	ld	s9,0(a5)
    80006f2c:	f6e43c23          	sd	a4,-136(s0)
    80006f30:	00000097          	auipc	ra,0x0
    80006f34:	9a4080e7          	jalr	-1628(ra) # 800068d4 <consputc>
    80006f38:	07800513          	li	a0,120
    80006f3c:	00000097          	auipc	ra,0x0
    80006f40:	998080e7          	jalr	-1640(ra) # 800068d4 <consputc>
    80006f44:	00002d97          	auipc	s11,0x2
    80006f48:	a0cd8d93          	addi	s11,s11,-1524 # 80008950 <digits>
    80006f4c:	03ccd793          	srli	a5,s9,0x3c
    80006f50:	00fd87b3          	add	a5,s11,a5
    80006f54:	0007c503          	lbu	a0,0(a5)
    80006f58:	fffd0d1b          	addiw	s10,s10,-1
    80006f5c:	004c9c93          	slli	s9,s9,0x4
    80006f60:	00000097          	auipc	ra,0x0
    80006f64:	974080e7          	jalr	-1676(ra) # 800068d4 <consputc>
    80006f68:	fe0d12e3          	bnez	s10,80006f4c <__printf+0x494>
    80006f6c:	f8dff06f          	j	80006ef8 <__printf+0x440>
    80006f70:	f7843783          	ld	a5,-136(s0)
    80006f74:	0007bc83          	ld	s9,0(a5)
    80006f78:	00878793          	addi	a5,a5,8
    80006f7c:	f6f43c23          	sd	a5,-136(s0)
    80006f80:	000c9a63          	bnez	s9,80006f94 <__printf+0x4dc>
    80006f84:	1080006f          	j	8000708c <__printf+0x5d4>
    80006f88:	001c8c93          	addi	s9,s9,1
    80006f8c:	00000097          	auipc	ra,0x0
    80006f90:	948080e7          	jalr	-1720(ra) # 800068d4 <consputc>
    80006f94:	000cc503          	lbu	a0,0(s9)
    80006f98:	fe0518e3          	bnez	a0,80006f88 <__printf+0x4d0>
    80006f9c:	f5dff06f          	j	80006ef8 <__printf+0x440>
    80006fa0:	02500513          	li	a0,37
    80006fa4:	00000097          	auipc	ra,0x0
    80006fa8:	930080e7          	jalr	-1744(ra) # 800068d4 <consputc>
    80006fac:	000c8513          	mv	a0,s9
    80006fb0:	00000097          	auipc	ra,0x0
    80006fb4:	924080e7          	jalr	-1756(ra) # 800068d4 <consputc>
    80006fb8:	f41ff06f          	j	80006ef8 <__printf+0x440>
    80006fbc:	02500513          	li	a0,37
    80006fc0:	00000097          	auipc	ra,0x0
    80006fc4:	914080e7          	jalr	-1772(ra) # 800068d4 <consputc>
    80006fc8:	f31ff06f          	j	80006ef8 <__printf+0x440>
    80006fcc:	00030513          	mv	a0,t1
    80006fd0:	00000097          	auipc	ra,0x0
    80006fd4:	7bc080e7          	jalr	1980(ra) # 8000778c <acquire>
    80006fd8:	b4dff06f          	j	80006b24 <__printf+0x6c>
    80006fdc:	40c0053b          	negw	a0,a2
    80006fe0:	00a00713          	li	a4,10
    80006fe4:	02e576bb          	remuw	a3,a0,a4
    80006fe8:	00002d97          	auipc	s11,0x2
    80006fec:	968d8d93          	addi	s11,s11,-1688 # 80008950 <digits>
    80006ff0:	ff700593          	li	a1,-9
    80006ff4:	02069693          	slli	a3,a3,0x20
    80006ff8:	0206d693          	srli	a3,a3,0x20
    80006ffc:	00dd86b3          	add	a3,s11,a3
    80007000:	0006c683          	lbu	a3,0(a3)
    80007004:	02e557bb          	divuw	a5,a0,a4
    80007008:	f8d40023          	sb	a3,-128(s0)
    8000700c:	10b65e63          	bge	a2,a1,80007128 <__printf+0x670>
    80007010:	06300593          	li	a1,99
    80007014:	02e7f6bb          	remuw	a3,a5,a4
    80007018:	02069693          	slli	a3,a3,0x20
    8000701c:	0206d693          	srli	a3,a3,0x20
    80007020:	00dd86b3          	add	a3,s11,a3
    80007024:	0006c683          	lbu	a3,0(a3)
    80007028:	02e7d73b          	divuw	a4,a5,a4
    8000702c:	00200793          	li	a5,2
    80007030:	f8d400a3          	sb	a3,-127(s0)
    80007034:	bca5ece3          	bltu	a1,a0,80006c0c <__printf+0x154>
    80007038:	ce5ff06f          	j	80006d1c <__printf+0x264>
    8000703c:	40e007bb          	negw	a5,a4
    80007040:	00002d97          	auipc	s11,0x2
    80007044:	910d8d93          	addi	s11,s11,-1776 # 80008950 <digits>
    80007048:	00f7f693          	andi	a3,a5,15
    8000704c:	00dd86b3          	add	a3,s11,a3
    80007050:	0006c583          	lbu	a1,0(a3)
    80007054:	ff100613          	li	a2,-15
    80007058:	0047d69b          	srliw	a3,a5,0x4
    8000705c:	f8b40023          	sb	a1,-128(s0)
    80007060:	0047d59b          	srliw	a1,a5,0x4
    80007064:	0ac75e63          	bge	a4,a2,80007120 <__printf+0x668>
    80007068:	00f6f693          	andi	a3,a3,15
    8000706c:	00dd86b3          	add	a3,s11,a3
    80007070:	0006c603          	lbu	a2,0(a3)
    80007074:	00f00693          	li	a3,15
    80007078:	0087d79b          	srliw	a5,a5,0x8
    8000707c:	f8c400a3          	sb	a2,-127(s0)
    80007080:	d8b6e4e3          	bltu	a3,a1,80006e08 <__printf+0x350>
    80007084:	00200793          	li	a5,2
    80007088:	e2dff06f          	j	80006eb4 <__printf+0x3fc>
    8000708c:	00002c97          	auipc	s9,0x2
    80007090:	8a4c8c93          	addi	s9,s9,-1884 # 80008930 <_ZTV9Semaphore+0x180>
    80007094:	02800513          	li	a0,40
    80007098:	ef1ff06f          	j	80006f88 <__printf+0x4d0>
    8000709c:	00700793          	li	a5,7
    800070a0:	00600c93          	li	s9,6
    800070a4:	e0dff06f          	j	80006eb0 <__printf+0x3f8>
    800070a8:	00700793          	li	a5,7
    800070ac:	00600c93          	li	s9,6
    800070b0:	c69ff06f          	j	80006d18 <__printf+0x260>
    800070b4:	00300793          	li	a5,3
    800070b8:	00200c93          	li	s9,2
    800070bc:	c5dff06f          	j	80006d18 <__printf+0x260>
    800070c0:	00300793          	li	a5,3
    800070c4:	00200c93          	li	s9,2
    800070c8:	de9ff06f          	j	80006eb0 <__printf+0x3f8>
    800070cc:	00400793          	li	a5,4
    800070d0:	00300c93          	li	s9,3
    800070d4:	dddff06f          	j	80006eb0 <__printf+0x3f8>
    800070d8:	00400793          	li	a5,4
    800070dc:	00300c93          	li	s9,3
    800070e0:	c39ff06f          	j	80006d18 <__printf+0x260>
    800070e4:	00500793          	li	a5,5
    800070e8:	00400c93          	li	s9,4
    800070ec:	c2dff06f          	j	80006d18 <__printf+0x260>
    800070f0:	00500793          	li	a5,5
    800070f4:	00400c93          	li	s9,4
    800070f8:	db9ff06f          	j	80006eb0 <__printf+0x3f8>
    800070fc:	00600793          	li	a5,6
    80007100:	00500c93          	li	s9,5
    80007104:	dadff06f          	j	80006eb0 <__printf+0x3f8>
    80007108:	00600793          	li	a5,6
    8000710c:	00500c93          	li	s9,5
    80007110:	c09ff06f          	j	80006d18 <__printf+0x260>
    80007114:	00800793          	li	a5,8
    80007118:	00700c93          	li	s9,7
    8000711c:	bfdff06f          	j	80006d18 <__printf+0x260>
    80007120:	00100793          	li	a5,1
    80007124:	d91ff06f          	j	80006eb4 <__printf+0x3fc>
    80007128:	00100793          	li	a5,1
    8000712c:	bf1ff06f          	j	80006d1c <__printf+0x264>
    80007130:	00900793          	li	a5,9
    80007134:	00800c93          	li	s9,8
    80007138:	be1ff06f          	j	80006d18 <__printf+0x260>
    8000713c:	00001517          	auipc	a0,0x1
    80007140:	7fc50513          	addi	a0,a0,2044 # 80008938 <_ZTV9Semaphore+0x188>
    80007144:	00000097          	auipc	ra,0x0
    80007148:	918080e7          	jalr	-1768(ra) # 80006a5c <panic>

000000008000714c <printfinit>:
    8000714c:	fe010113          	addi	sp,sp,-32
    80007150:	00813823          	sd	s0,16(sp)
    80007154:	00913423          	sd	s1,8(sp)
    80007158:	00113c23          	sd	ra,24(sp)
    8000715c:	02010413          	addi	s0,sp,32
    80007160:	00004497          	auipc	s1,0x4
    80007164:	7a048493          	addi	s1,s1,1952 # 8000b900 <pr>
    80007168:	00048513          	mv	a0,s1
    8000716c:	00001597          	auipc	a1,0x1
    80007170:	7dc58593          	addi	a1,a1,2012 # 80008948 <_ZTV9Semaphore+0x198>
    80007174:	00000097          	auipc	ra,0x0
    80007178:	5f4080e7          	jalr	1524(ra) # 80007768 <initlock>
    8000717c:	01813083          	ld	ra,24(sp)
    80007180:	01013403          	ld	s0,16(sp)
    80007184:	0004ac23          	sw	zero,24(s1)
    80007188:	00813483          	ld	s1,8(sp)
    8000718c:	02010113          	addi	sp,sp,32
    80007190:	00008067          	ret

0000000080007194 <uartinit>:
    80007194:	ff010113          	addi	sp,sp,-16
    80007198:	00813423          	sd	s0,8(sp)
    8000719c:	01010413          	addi	s0,sp,16
    800071a0:	100007b7          	lui	a5,0x10000
    800071a4:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    800071a8:	f8000713          	li	a4,-128
    800071ac:	00e781a3          	sb	a4,3(a5)
    800071b0:	00300713          	li	a4,3
    800071b4:	00e78023          	sb	a4,0(a5)
    800071b8:	000780a3          	sb	zero,1(a5)
    800071bc:	00e781a3          	sb	a4,3(a5)
    800071c0:	00700693          	li	a3,7
    800071c4:	00d78123          	sb	a3,2(a5)
    800071c8:	00e780a3          	sb	a4,1(a5)
    800071cc:	00813403          	ld	s0,8(sp)
    800071d0:	01010113          	addi	sp,sp,16
    800071d4:	00008067          	ret

00000000800071d8 <uartputc>:
    800071d8:	00003797          	auipc	a5,0x3
    800071dc:	4d07a783          	lw	a5,1232(a5) # 8000a6a8 <panicked>
    800071e0:	00078463          	beqz	a5,800071e8 <uartputc+0x10>
    800071e4:	0000006f          	j	800071e4 <uartputc+0xc>
    800071e8:	fd010113          	addi	sp,sp,-48
    800071ec:	02813023          	sd	s0,32(sp)
    800071f0:	00913c23          	sd	s1,24(sp)
    800071f4:	01213823          	sd	s2,16(sp)
    800071f8:	01313423          	sd	s3,8(sp)
    800071fc:	02113423          	sd	ra,40(sp)
    80007200:	03010413          	addi	s0,sp,48
    80007204:	00003917          	auipc	s2,0x3
    80007208:	4ac90913          	addi	s2,s2,1196 # 8000a6b0 <uart_tx_r>
    8000720c:	00093783          	ld	a5,0(s2)
    80007210:	00003497          	auipc	s1,0x3
    80007214:	4a848493          	addi	s1,s1,1192 # 8000a6b8 <uart_tx_w>
    80007218:	0004b703          	ld	a4,0(s1)
    8000721c:	02078693          	addi	a3,a5,32
    80007220:	00050993          	mv	s3,a0
    80007224:	02e69c63          	bne	a3,a4,8000725c <uartputc+0x84>
    80007228:	00001097          	auipc	ra,0x1
    8000722c:	834080e7          	jalr	-1996(ra) # 80007a5c <push_on>
    80007230:	00093783          	ld	a5,0(s2)
    80007234:	0004b703          	ld	a4,0(s1)
    80007238:	02078793          	addi	a5,a5,32
    8000723c:	00e79463          	bne	a5,a4,80007244 <uartputc+0x6c>
    80007240:	0000006f          	j	80007240 <uartputc+0x68>
    80007244:	00001097          	auipc	ra,0x1
    80007248:	88c080e7          	jalr	-1908(ra) # 80007ad0 <pop_on>
    8000724c:	00093783          	ld	a5,0(s2)
    80007250:	0004b703          	ld	a4,0(s1)
    80007254:	02078693          	addi	a3,a5,32
    80007258:	fce688e3          	beq	a3,a4,80007228 <uartputc+0x50>
    8000725c:	01f77693          	andi	a3,a4,31
    80007260:	00004597          	auipc	a1,0x4
    80007264:	6c058593          	addi	a1,a1,1728 # 8000b920 <uart_tx_buf>
    80007268:	00d586b3          	add	a3,a1,a3
    8000726c:	00170713          	addi	a4,a4,1
    80007270:	01368023          	sb	s3,0(a3)
    80007274:	00e4b023          	sd	a4,0(s1)
    80007278:	10000637          	lui	a2,0x10000
    8000727c:	02f71063          	bne	a4,a5,8000729c <uartputc+0xc4>
    80007280:	0340006f          	j	800072b4 <uartputc+0xdc>
    80007284:	00074703          	lbu	a4,0(a4)
    80007288:	00f93023          	sd	a5,0(s2)
    8000728c:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80007290:	00093783          	ld	a5,0(s2)
    80007294:	0004b703          	ld	a4,0(s1)
    80007298:	00f70e63          	beq	a4,a5,800072b4 <uartputc+0xdc>
    8000729c:	00564683          	lbu	a3,5(a2)
    800072a0:	01f7f713          	andi	a4,a5,31
    800072a4:	00e58733          	add	a4,a1,a4
    800072a8:	0206f693          	andi	a3,a3,32
    800072ac:	00178793          	addi	a5,a5,1
    800072b0:	fc069ae3          	bnez	a3,80007284 <uartputc+0xac>
    800072b4:	02813083          	ld	ra,40(sp)
    800072b8:	02013403          	ld	s0,32(sp)
    800072bc:	01813483          	ld	s1,24(sp)
    800072c0:	01013903          	ld	s2,16(sp)
    800072c4:	00813983          	ld	s3,8(sp)
    800072c8:	03010113          	addi	sp,sp,48
    800072cc:	00008067          	ret

00000000800072d0 <uartputc_sync>:
    800072d0:	ff010113          	addi	sp,sp,-16
    800072d4:	00813423          	sd	s0,8(sp)
    800072d8:	01010413          	addi	s0,sp,16
    800072dc:	00003717          	auipc	a4,0x3
    800072e0:	3cc72703          	lw	a4,972(a4) # 8000a6a8 <panicked>
    800072e4:	02071663          	bnez	a4,80007310 <uartputc_sync+0x40>
    800072e8:	00050793          	mv	a5,a0
    800072ec:	100006b7          	lui	a3,0x10000
    800072f0:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    800072f4:	02077713          	andi	a4,a4,32
    800072f8:	fe070ce3          	beqz	a4,800072f0 <uartputc_sync+0x20>
    800072fc:	0ff7f793          	andi	a5,a5,255
    80007300:	00f68023          	sb	a5,0(a3)
    80007304:	00813403          	ld	s0,8(sp)
    80007308:	01010113          	addi	sp,sp,16
    8000730c:	00008067          	ret
    80007310:	0000006f          	j	80007310 <uartputc_sync+0x40>

0000000080007314 <uartstart>:
    80007314:	ff010113          	addi	sp,sp,-16
    80007318:	00813423          	sd	s0,8(sp)
    8000731c:	01010413          	addi	s0,sp,16
    80007320:	00003617          	auipc	a2,0x3
    80007324:	39060613          	addi	a2,a2,912 # 8000a6b0 <uart_tx_r>
    80007328:	00003517          	auipc	a0,0x3
    8000732c:	39050513          	addi	a0,a0,912 # 8000a6b8 <uart_tx_w>
    80007330:	00063783          	ld	a5,0(a2)
    80007334:	00053703          	ld	a4,0(a0)
    80007338:	04f70263          	beq	a4,a5,8000737c <uartstart+0x68>
    8000733c:	100005b7          	lui	a1,0x10000
    80007340:	00004817          	auipc	a6,0x4
    80007344:	5e080813          	addi	a6,a6,1504 # 8000b920 <uart_tx_buf>
    80007348:	01c0006f          	j	80007364 <uartstart+0x50>
    8000734c:	0006c703          	lbu	a4,0(a3)
    80007350:	00f63023          	sd	a5,0(a2)
    80007354:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007358:	00063783          	ld	a5,0(a2)
    8000735c:	00053703          	ld	a4,0(a0)
    80007360:	00f70e63          	beq	a4,a5,8000737c <uartstart+0x68>
    80007364:	01f7f713          	andi	a4,a5,31
    80007368:	00e806b3          	add	a3,a6,a4
    8000736c:	0055c703          	lbu	a4,5(a1)
    80007370:	00178793          	addi	a5,a5,1
    80007374:	02077713          	andi	a4,a4,32
    80007378:	fc071ae3          	bnez	a4,8000734c <uartstart+0x38>
    8000737c:	00813403          	ld	s0,8(sp)
    80007380:	01010113          	addi	sp,sp,16
    80007384:	00008067          	ret

0000000080007388 <uartgetc>:
    80007388:	ff010113          	addi	sp,sp,-16
    8000738c:	00813423          	sd	s0,8(sp)
    80007390:	01010413          	addi	s0,sp,16
    80007394:	10000737          	lui	a4,0x10000
    80007398:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    8000739c:	0017f793          	andi	a5,a5,1
    800073a0:	00078c63          	beqz	a5,800073b8 <uartgetc+0x30>
    800073a4:	00074503          	lbu	a0,0(a4)
    800073a8:	0ff57513          	andi	a0,a0,255
    800073ac:	00813403          	ld	s0,8(sp)
    800073b0:	01010113          	addi	sp,sp,16
    800073b4:	00008067          	ret
    800073b8:	fff00513          	li	a0,-1
    800073bc:	ff1ff06f          	j	800073ac <uartgetc+0x24>

00000000800073c0 <uartintr>:
    800073c0:	100007b7          	lui	a5,0x10000
    800073c4:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    800073c8:	0017f793          	andi	a5,a5,1
    800073cc:	0a078463          	beqz	a5,80007474 <uartintr+0xb4>
    800073d0:	fe010113          	addi	sp,sp,-32
    800073d4:	00813823          	sd	s0,16(sp)
    800073d8:	00913423          	sd	s1,8(sp)
    800073dc:	00113c23          	sd	ra,24(sp)
    800073e0:	02010413          	addi	s0,sp,32
    800073e4:	100004b7          	lui	s1,0x10000
    800073e8:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    800073ec:	0ff57513          	andi	a0,a0,255
    800073f0:	fffff097          	auipc	ra,0xfffff
    800073f4:	534080e7          	jalr	1332(ra) # 80006924 <consoleintr>
    800073f8:	0054c783          	lbu	a5,5(s1)
    800073fc:	0017f793          	andi	a5,a5,1
    80007400:	fe0794e3          	bnez	a5,800073e8 <uartintr+0x28>
    80007404:	00003617          	auipc	a2,0x3
    80007408:	2ac60613          	addi	a2,a2,684 # 8000a6b0 <uart_tx_r>
    8000740c:	00003517          	auipc	a0,0x3
    80007410:	2ac50513          	addi	a0,a0,684 # 8000a6b8 <uart_tx_w>
    80007414:	00063783          	ld	a5,0(a2)
    80007418:	00053703          	ld	a4,0(a0)
    8000741c:	04f70263          	beq	a4,a5,80007460 <uartintr+0xa0>
    80007420:	100005b7          	lui	a1,0x10000
    80007424:	00004817          	auipc	a6,0x4
    80007428:	4fc80813          	addi	a6,a6,1276 # 8000b920 <uart_tx_buf>
    8000742c:	01c0006f          	j	80007448 <uartintr+0x88>
    80007430:	0006c703          	lbu	a4,0(a3)
    80007434:	00f63023          	sd	a5,0(a2)
    80007438:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    8000743c:	00063783          	ld	a5,0(a2)
    80007440:	00053703          	ld	a4,0(a0)
    80007444:	00f70e63          	beq	a4,a5,80007460 <uartintr+0xa0>
    80007448:	01f7f713          	andi	a4,a5,31
    8000744c:	00e806b3          	add	a3,a6,a4
    80007450:	0055c703          	lbu	a4,5(a1)
    80007454:	00178793          	addi	a5,a5,1
    80007458:	02077713          	andi	a4,a4,32
    8000745c:	fc071ae3          	bnez	a4,80007430 <uartintr+0x70>
    80007460:	01813083          	ld	ra,24(sp)
    80007464:	01013403          	ld	s0,16(sp)
    80007468:	00813483          	ld	s1,8(sp)
    8000746c:	02010113          	addi	sp,sp,32
    80007470:	00008067          	ret
    80007474:	00003617          	auipc	a2,0x3
    80007478:	23c60613          	addi	a2,a2,572 # 8000a6b0 <uart_tx_r>
    8000747c:	00003517          	auipc	a0,0x3
    80007480:	23c50513          	addi	a0,a0,572 # 8000a6b8 <uart_tx_w>
    80007484:	00063783          	ld	a5,0(a2)
    80007488:	00053703          	ld	a4,0(a0)
    8000748c:	04f70263          	beq	a4,a5,800074d0 <uartintr+0x110>
    80007490:	100005b7          	lui	a1,0x10000
    80007494:	00004817          	auipc	a6,0x4
    80007498:	48c80813          	addi	a6,a6,1164 # 8000b920 <uart_tx_buf>
    8000749c:	01c0006f          	j	800074b8 <uartintr+0xf8>
    800074a0:	0006c703          	lbu	a4,0(a3)
    800074a4:	00f63023          	sd	a5,0(a2)
    800074a8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    800074ac:	00063783          	ld	a5,0(a2)
    800074b0:	00053703          	ld	a4,0(a0)
    800074b4:	02f70063          	beq	a4,a5,800074d4 <uartintr+0x114>
    800074b8:	01f7f713          	andi	a4,a5,31
    800074bc:	00e806b3          	add	a3,a6,a4
    800074c0:	0055c703          	lbu	a4,5(a1)
    800074c4:	00178793          	addi	a5,a5,1
    800074c8:	02077713          	andi	a4,a4,32
    800074cc:	fc071ae3          	bnez	a4,800074a0 <uartintr+0xe0>
    800074d0:	00008067          	ret
    800074d4:	00008067          	ret

00000000800074d8 <kinit>:
    800074d8:	fc010113          	addi	sp,sp,-64
    800074dc:	02913423          	sd	s1,40(sp)
    800074e0:	fffff7b7          	lui	a5,0xfffff
    800074e4:	00005497          	auipc	s1,0x5
    800074e8:	45b48493          	addi	s1,s1,1115 # 8000c93f <end+0xfff>
    800074ec:	02813823          	sd	s0,48(sp)
    800074f0:	01313c23          	sd	s3,24(sp)
    800074f4:	00f4f4b3          	and	s1,s1,a5
    800074f8:	02113c23          	sd	ra,56(sp)
    800074fc:	03213023          	sd	s2,32(sp)
    80007500:	01413823          	sd	s4,16(sp)
    80007504:	01513423          	sd	s5,8(sp)
    80007508:	04010413          	addi	s0,sp,64
    8000750c:	000017b7          	lui	a5,0x1
    80007510:	01100993          	li	s3,17
    80007514:	00f487b3          	add	a5,s1,a5
    80007518:	01b99993          	slli	s3,s3,0x1b
    8000751c:	06f9e063          	bltu	s3,a5,8000757c <kinit+0xa4>
    80007520:	00004a97          	auipc	s5,0x4
    80007524:	420a8a93          	addi	s5,s5,1056 # 8000b940 <end>
    80007528:	0754ec63          	bltu	s1,s5,800075a0 <kinit+0xc8>
    8000752c:	0734fa63          	bgeu	s1,s3,800075a0 <kinit+0xc8>
    80007530:	00088a37          	lui	s4,0x88
    80007534:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80007538:	00003917          	auipc	s2,0x3
    8000753c:	18890913          	addi	s2,s2,392 # 8000a6c0 <kmem>
    80007540:	00ca1a13          	slli	s4,s4,0xc
    80007544:	0140006f          	j	80007558 <kinit+0x80>
    80007548:	000017b7          	lui	a5,0x1
    8000754c:	00f484b3          	add	s1,s1,a5
    80007550:	0554e863          	bltu	s1,s5,800075a0 <kinit+0xc8>
    80007554:	0534f663          	bgeu	s1,s3,800075a0 <kinit+0xc8>
    80007558:	00001637          	lui	a2,0x1
    8000755c:	00100593          	li	a1,1
    80007560:	00048513          	mv	a0,s1
    80007564:	00000097          	auipc	ra,0x0
    80007568:	5e4080e7          	jalr	1508(ra) # 80007b48 <__memset>
    8000756c:	00093783          	ld	a5,0(s2)
    80007570:	00f4b023          	sd	a5,0(s1)
    80007574:	00993023          	sd	s1,0(s2)
    80007578:	fd4498e3          	bne	s1,s4,80007548 <kinit+0x70>
    8000757c:	03813083          	ld	ra,56(sp)
    80007580:	03013403          	ld	s0,48(sp)
    80007584:	02813483          	ld	s1,40(sp)
    80007588:	02013903          	ld	s2,32(sp)
    8000758c:	01813983          	ld	s3,24(sp)
    80007590:	01013a03          	ld	s4,16(sp)
    80007594:	00813a83          	ld	s5,8(sp)
    80007598:	04010113          	addi	sp,sp,64
    8000759c:	00008067          	ret
    800075a0:	00001517          	auipc	a0,0x1
    800075a4:	3c850513          	addi	a0,a0,968 # 80008968 <digits+0x18>
    800075a8:	fffff097          	auipc	ra,0xfffff
    800075ac:	4b4080e7          	jalr	1204(ra) # 80006a5c <panic>

00000000800075b0 <freerange>:
    800075b0:	fc010113          	addi	sp,sp,-64
    800075b4:	000017b7          	lui	a5,0x1
    800075b8:	02913423          	sd	s1,40(sp)
    800075bc:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    800075c0:	009504b3          	add	s1,a0,s1
    800075c4:	fffff537          	lui	a0,0xfffff
    800075c8:	02813823          	sd	s0,48(sp)
    800075cc:	02113c23          	sd	ra,56(sp)
    800075d0:	03213023          	sd	s2,32(sp)
    800075d4:	01313c23          	sd	s3,24(sp)
    800075d8:	01413823          	sd	s4,16(sp)
    800075dc:	01513423          	sd	s5,8(sp)
    800075e0:	01613023          	sd	s6,0(sp)
    800075e4:	04010413          	addi	s0,sp,64
    800075e8:	00a4f4b3          	and	s1,s1,a0
    800075ec:	00f487b3          	add	a5,s1,a5
    800075f0:	06f5e463          	bltu	a1,a5,80007658 <freerange+0xa8>
    800075f4:	00004a97          	auipc	s5,0x4
    800075f8:	34ca8a93          	addi	s5,s5,844 # 8000b940 <end>
    800075fc:	0954e263          	bltu	s1,s5,80007680 <freerange+0xd0>
    80007600:	01100993          	li	s3,17
    80007604:	01b99993          	slli	s3,s3,0x1b
    80007608:	0734fc63          	bgeu	s1,s3,80007680 <freerange+0xd0>
    8000760c:	00058a13          	mv	s4,a1
    80007610:	00003917          	auipc	s2,0x3
    80007614:	0b090913          	addi	s2,s2,176 # 8000a6c0 <kmem>
    80007618:	00002b37          	lui	s6,0x2
    8000761c:	0140006f          	j	80007630 <freerange+0x80>
    80007620:	000017b7          	lui	a5,0x1
    80007624:	00f484b3          	add	s1,s1,a5
    80007628:	0554ec63          	bltu	s1,s5,80007680 <freerange+0xd0>
    8000762c:	0534fa63          	bgeu	s1,s3,80007680 <freerange+0xd0>
    80007630:	00001637          	lui	a2,0x1
    80007634:	00100593          	li	a1,1
    80007638:	00048513          	mv	a0,s1
    8000763c:	00000097          	auipc	ra,0x0
    80007640:	50c080e7          	jalr	1292(ra) # 80007b48 <__memset>
    80007644:	00093703          	ld	a4,0(s2)
    80007648:	016487b3          	add	a5,s1,s6
    8000764c:	00e4b023          	sd	a4,0(s1)
    80007650:	00993023          	sd	s1,0(s2)
    80007654:	fcfa76e3          	bgeu	s4,a5,80007620 <freerange+0x70>
    80007658:	03813083          	ld	ra,56(sp)
    8000765c:	03013403          	ld	s0,48(sp)
    80007660:	02813483          	ld	s1,40(sp)
    80007664:	02013903          	ld	s2,32(sp)
    80007668:	01813983          	ld	s3,24(sp)
    8000766c:	01013a03          	ld	s4,16(sp)
    80007670:	00813a83          	ld	s5,8(sp)
    80007674:	00013b03          	ld	s6,0(sp)
    80007678:	04010113          	addi	sp,sp,64
    8000767c:	00008067          	ret
    80007680:	00001517          	auipc	a0,0x1
    80007684:	2e850513          	addi	a0,a0,744 # 80008968 <digits+0x18>
    80007688:	fffff097          	auipc	ra,0xfffff
    8000768c:	3d4080e7          	jalr	980(ra) # 80006a5c <panic>

0000000080007690 <kfree>:
    80007690:	fe010113          	addi	sp,sp,-32
    80007694:	00813823          	sd	s0,16(sp)
    80007698:	00113c23          	sd	ra,24(sp)
    8000769c:	00913423          	sd	s1,8(sp)
    800076a0:	02010413          	addi	s0,sp,32
    800076a4:	03451793          	slli	a5,a0,0x34
    800076a8:	04079c63          	bnez	a5,80007700 <kfree+0x70>
    800076ac:	00004797          	auipc	a5,0x4
    800076b0:	29478793          	addi	a5,a5,660 # 8000b940 <end>
    800076b4:	00050493          	mv	s1,a0
    800076b8:	04f56463          	bltu	a0,a5,80007700 <kfree+0x70>
    800076bc:	01100793          	li	a5,17
    800076c0:	01b79793          	slli	a5,a5,0x1b
    800076c4:	02f57e63          	bgeu	a0,a5,80007700 <kfree+0x70>
    800076c8:	00001637          	lui	a2,0x1
    800076cc:	00100593          	li	a1,1
    800076d0:	00000097          	auipc	ra,0x0
    800076d4:	478080e7          	jalr	1144(ra) # 80007b48 <__memset>
    800076d8:	00003797          	auipc	a5,0x3
    800076dc:	fe878793          	addi	a5,a5,-24 # 8000a6c0 <kmem>
    800076e0:	0007b703          	ld	a4,0(a5)
    800076e4:	01813083          	ld	ra,24(sp)
    800076e8:	01013403          	ld	s0,16(sp)
    800076ec:	00e4b023          	sd	a4,0(s1)
    800076f0:	0097b023          	sd	s1,0(a5)
    800076f4:	00813483          	ld	s1,8(sp)
    800076f8:	02010113          	addi	sp,sp,32
    800076fc:	00008067          	ret
    80007700:	00001517          	auipc	a0,0x1
    80007704:	26850513          	addi	a0,a0,616 # 80008968 <digits+0x18>
    80007708:	fffff097          	auipc	ra,0xfffff
    8000770c:	354080e7          	jalr	852(ra) # 80006a5c <panic>

0000000080007710 <kalloc>:
    80007710:	fe010113          	addi	sp,sp,-32
    80007714:	00813823          	sd	s0,16(sp)
    80007718:	00913423          	sd	s1,8(sp)
    8000771c:	00113c23          	sd	ra,24(sp)
    80007720:	02010413          	addi	s0,sp,32
    80007724:	00003797          	auipc	a5,0x3
    80007728:	f9c78793          	addi	a5,a5,-100 # 8000a6c0 <kmem>
    8000772c:	0007b483          	ld	s1,0(a5)
    80007730:	02048063          	beqz	s1,80007750 <kalloc+0x40>
    80007734:	0004b703          	ld	a4,0(s1)
    80007738:	00001637          	lui	a2,0x1
    8000773c:	00500593          	li	a1,5
    80007740:	00048513          	mv	a0,s1
    80007744:	00e7b023          	sd	a4,0(a5)
    80007748:	00000097          	auipc	ra,0x0
    8000774c:	400080e7          	jalr	1024(ra) # 80007b48 <__memset>
    80007750:	01813083          	ld	ra,24(sp)
    80007754:	01013403          	ld	s0,16(sp)
    80007758:	00048513          	mv	a0,s1
    8000775c:	00813483          	ld	s1,8(sp)
    80007760:	02010113          	addi	sp,sp,32
    80007764:	00008067          	ret

0000000080007768 <initlock>:
    80007768:	ff010113          	addi	sp,sp,-16
    8000776c:	00813423          	sd	s0,8(sp)
    80007770:	01010413          	addi	s0,sp,16
    80007774:	00813403          	ld	s0,8(sp)
    80007778:	00b53423          	sd	a1,8(a0)
    8000777c:	00052023          	sw	zero,0(a0)
    80007780:	00053823          	sd	zero,16(a0)
    80007784:	01010113          	addi	sp,sp,16
    80007788:	00008067          	ret

000000008000778c <acquire>:
    8000778c:	fe010113          	addi	sp,sp,-32
    80007790:	00813823          	sd	s0,16(sp)
    80007794:	00913423          	sd	s1,8(sp)
    80007798:	00113c23          	sd	ra,24(sp)
    8000779c:	01213023          	sd	s2,0(sp)
    800077a0:	02010413          	addi	s0,sp,32
    800077a4:	00050493          	mv	s1,a0
    800077a8:	10002973          	csrr	s2,sstatus
    800077ac:	100027f3          	csrr	a5,sstatus
    800077b0:	ffd7f793          	andi	a5,a5,-3
    800077b4:	10079073          	csrw	sstatus,a5
    800077b8:	fffff097          	auipc	ra,0xfffff
    800077bc:	8e8080e7          	jalr	-1816(ra) # 800060a0 <mycpu>
    800077c0:	07852783          	lw	a5,120(a0)
    800077c4:	06078e63          	beqz	a5,80007840 <acquire+0xb4>
    800077c8:	fffff097          	auipc	ra,0xfffff
    800077cc:	8d8080e7          	jalr	-1832(ra) # 800060a0 <mycpu>
    800077d0:	07852783          	lw	a5,120(a0)
    800077d4:	0004a703          	lw	a4,0(s1)
    800077d8:	0017879b          	addiw	a5,a5,1
    800077dc:	06f52c23          	sw	a5,120(a0)
    800077e0:	04071063          	bnez	a4,80007820 <acquire+0x94>
    800077e4:	00100713          	li	a4,1
    800077e8:	00070793          	mv	a5,a4
    800077ec:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    800077f0:	0007879b          	sext.w	a5,a5
    800077f4:	fe079ae3          	bnez	a5,800077e8 <acquire+0x5c>
    800077f8:	0ff0000f          	fence
    800077fc:	fffff097          	auipc	ra,0xfffff
    80007800:	8a4080e7          	jalr	-1884(ra) # 800060a0 <mycpu>
    80007804:	01813083          	ld	ra,24(sp)
    80007808:	01013403          	ld	s0,16(sp)
    8000780c:	00a4b823          	sd	a0,16(s1)
    80007810:	00013903          	ld	s2,0(sp)
    80007814:	00813483          	ld	s1,8(sp)
    80007818:	02010113          	addi	sp,sp,32
    8000781c:	00008067          	ret
    80007820:	0104b903          	ld	s2,16(s1)
    80007824:	fffff097          	auipc	ra,0xfffff
    80007828:	87c080e7          	jalr	-1924(ra) # 800060a0 <mycpu>
    8000782c:	faa91ce3          	bne	s2,a0,800077e4 <acquire+0x58>
    80007830:	00001517          	auipc	a0,0x1
    80007834:	14050513          	addi	a0,a0,320 # 80008970 <digits+0x20>
    80007838:	fffff097          	auipc	ra,0xfffff
    8000783c:	224080e7          	jalr	548(ra) # 80006a5c <panic>
    80007840:	00195913          	srli	s2,s2,0x1
    80007844:	fffff097          	auipc	ra,0xfffff
    80007848:	85c080e7          	jalr	-1956(ra) # 800060a0 <mycpu>
    8000784c:	00197913          	andi	s2,s2,1
    80007850:	07252e23          	sw	s2,124(a0)
    80007854:	f75ff06f          	j	800077c8 <acquire+0x3c>

0000000080007858 <release>:
    80007858:	fe010113          	addi	sp,sp,-32
    8000785c:	00813823          	sd	s0,16(sp)
    80007860:	00113c23          	sd	ra,24(sp)
    80007864:	00913423          	sd	s1,8(sp)
    80007868:	01213023          	sd	s2,0(sp)
    8000786c:	02010413          	addi	s0,sp,32
    80007870:	00052783          	lw	a5,0(a0)
    80007874:	00079a63          	bnez	a5,80007888 <release+0x30>
    80007878:	00001517          	auipc	a0,0x1
    8000787c:	10050513          	addi	a0,a0,256 # 80008978 <digits+0x28>
    80007880:	fffff097          	auipc	ra,0xfffff
    80007884:	1dc080e7          	jalr	476(ra) # 80006a5c <panic>
    80007888:	01053903          	ld	s2,16(a0)
    8000788c:	00050493          	mv	s1,a0
    80007890:	fffff097          	auipc	ra,0xfffff
    80007894:	810080e7          	jalr	-2032(ra) # 800060a0 <mycpu>
    80007898:	fea910e3          	bne	s2,a0,80007878 <release+0x20>
    8000789c:	0004b823          	sd	zero,16(s1)
    800078a0:	0ff0000f          	fence
    800078a4:	0f50000f          	fence	iorw,ow
    800078a8:	0804a02f          	amoswap.w	zero,zero,(s1)
    800078ac:	ffffe097          	auipc	ra,0xffffe
    800078b0:	7f4080e7          	jalr	2036(ra) # 800060a0 <mycpu>
    800078b4:	100027f3          	csrr	a5,sstatus
    800078b8:	0027f793          	andi	a5,a5,2
    800078bc:	04079a63          	bnez	a5,80007910 <release+0xb8>
    800078c0:	07852783          	lw	a5,120(a0)
    800078c4:	02f05e63          	blez	a5,80007900 <release+0xa8>
    800078c8:	fff7871b          	addiw	a4,a5,-1
    800078cc:	06e52c23          	sw	a4,120(a0)
    800078d0:	00071c63          	bnez	a4,800078e8 <release+0x90>
    800078d4:	07c52783          	lw	a5,124(a0)
    800078d8:	00078863          	beqz	a5,800078e8 <release+0x90>
    800078dc:	100027f3          	csrr	a5,sstatus
    800078e0:	0027e793          	ori	a5,a5,2
    800078e4:	10079073          	csrw	sstatus,a5
    800078e8:	01813083          	ld	ra,24(sp)
    800078ec:	01013403          	ld	s0,16(sp)
    800078f0:	00813483          	ld	s1,8(sp)
    800078f4:	00013903          	ld	s2,0(sp)
    800078f8:	02010113          	addi	sp,sp,32
    800078fc:	00008067          	ret
    80007900:	00001517          	auipc	a0,0x1
    80007904:	09850513          	addi	a0,a0,152 # 80008998 <digits+0x48>
    80007908:	fffff097          	auipc	ra,0xfffff
    8000790c:	154080e7          	jalr	340(ra) # 80006a5c <panic>
    80007910:	00001517          	auipc	a0,0x1
    80007914:	07050513          	addi	a0,a0,112 # 80008980 <digits+0x30>
    80007918:	fffff097          	auipc	ra,0xfffff
    8000791c:	144080e7          	jalr	324(ra) # 80006a5c <panic>

0000000080007920 <holding>:
    80007920:	00052783          	lw	a5,0(a0)
    80007924:	00079663          	bnez	a5,80007930 <holding+0x10>
    80007928:	00000513          	li	a0,0
    8000792c:	00008067          	ret
    80007930:	fe010113          	addi	sp,sp,-32
    80007934:	00813823          	sd	s0,16(sp)
    80007938:	00913423          	sd	s1,8(sp)
    8000793c:	00113c23          	sd	ra,24(sp)
    80007940:	02010413          	addi	s0,sp,32
    80007944:	01053483          	ld	s1,16(a0)
    80007948:	ffffe097          	auipc	ra,0xffffe
    8000794c:	758080e7          	jalr	1880(ra) # 800060a0 <mycpu>
    80007950:	01813083          	ld	ra,24(sp)
    80007954:	01013403          	ld	s0,16(sp)
    80007958:	40a48533          	sub	a0,s1,a0
    8000795c:	00153513          	seqz	a0,a0
    80007960:	00813483          	ld	s1,8(sp)
    80007964:	02010113          	addi	sp,sp,32
    80007968:	00008067          	ret

000000008000796c <push_off>:
    8000796c:	fe010113          	addi	sp,sp,-32
    80007970:	00813823          	sd	s0,16(sp)
    80007974:	00113c23          	sd	ra,24(sp)
    80007978:	00913423          	sd	s1,8(sp)
    8000797c:	02010413          	addi	s0,sp,32
    80007980:	100024f3          	csrr	s1,sstatus
    80007984:	100027f3          	csrr	a5,sstatus
    80007988:	ffd7f793          	andi	a5,a5,-3
    8000798c:	10079073          	csrw	sstatus,a5
    80007990:	ffffe097          	auipc	ra,0xffffe
    80007994:	710080e7          	jalr	1808(ra) # 800060a0 <mycpu>
    80007998:	07852783          	lw	a5,120(a0)
    8000799c:	02078663          	beqz	a5,800079c8 <push_off+0x5c>
    800079a0:	ffffe097          	auipc	ra,0xffffe
    800079a4:	700080e7          	jalr	1792(ra) # 800060a0 <mycpu>
    800079a8:	07852783          	lw	a5,120(a0)
    800079ac:	01813083          	ld	ra,24(sp)
    800079b0:	01013403          	ld	s0,16(sp)
    800079b4:	0017879b          	addiw	a5,a5,1
    800079b8:	06f52c23          	sw	a5,120(a0)
    800079bc:	00813483          	ld	s1,8(sp)
    800079c0:	02010113          	addi	sp,sp,32
    800079c4:	00008067          	ret
    800079c8:	0014d493          	srli	s1,s1,0x1
    800079cc:	ffffe097          	auipc	ra,0xffffe
    800079d0:	6d4080e7          	jalr	1748(ra) # 800060a0 <mycpu>
    800079d4:	0014f493          	andi	s1,s1,1
    800079d8:	06952e23          	sw	s1,124(a0)
    800079dc:	fc5ff06f          	j	800079a0 <push_off+0x34>

00000000800079e0 <pop_off>:
    800079e0:	ff010113          	addi	sp,sp,-16
    800079e4:	00813023          	sd	s0,0(sp)
    800079e8:	00113423          	sd	ra,8(sp)
    800079ec:	01010413          	addi	s0,sp,16
    800079f0:	ffffe097          	auipc	ra,0xffffe
    800079f4:	6b0080e7          	jalr	1712(ra) # 800060a0 <mycpu>
    800079f8:	100027f3          	csrr	a5,sstatus
    800079fc:	0027f793          	andi	a5,a5,2
    80007a00:	04079663          	bnez	a5,80007a4c <pop_off+0x6c>
    80007a04:	07852783          	lw	a5,120(a0)
    80007a08:	02f05a63          	blez	a5,80007a3c <pop_off+0x5c>
    80007a0c:	fff7871b          	addiw	a4,a5,-1
    80007a10:	06e52c23          	sw	a4,120(a0)
    80007a14:	00071c63          	bnez	a4,80007a2c <pop_off+0x4c>
    80007a18:	07c52783          	lw	a5,124(a0)
    80007a1c:	00078863          	beqz	a5,80007a2c <pop_off+0x4c>
    80007a20:	100027f3          	csrr	a5,sstatus
    80007a24:	0027e793          	ori	a5,a5,2
    80007a28:	10079073          	csrw	sstatus,a5
    80007a2c:	00813083          	ld	ra,8(sp)
    80007a30:	00013403          	ld	s0,0(sp)
    80007a34:	01010113          	addi	sp,sp,16
    80007a38:	00008067          	ret
    80007a3c:	00001517          	auipc	a0,0x1
    80007a40:	f5c50513          	addi	a0,a0,-164 # 80008998 <digits+0x48>
    80007a44:	fffff097          	auipc	ra,0xfffff
    80007a48:	018080e7          	jalr	24(ra) # 80006a5c <panic>
    80007a4c:	00001517          	auipc	a0,0x1
    80007a50:	f3450513          	addi	a0,a0,-204 # 80008980 <digits+0x30>
    80007a54:	fffff097          	auipc	ra,0xfffff
    80007a58:	008080e7          	jalr	8(ra) # 80006a5c <panic>

0000000080007a5c <push_on>:
    80007a5c:	fe010113          	addi	sp,sp,-32
    80007a60:	00813823          	sd	s0,16(sp)
    80007a64:	00113c23          	sd	ra,24(sp)
    80007a68:	00913423          	sd	s1,8(sp)
    80007a6c:	02010413          	addi	s0,sp,32
    80007a70:	100024f3          	csrr	s1,sstatus
    80007a74:	100027f3          	csrr	a5,sstatus
    80007a78:	0027e793          	ori	a5,a5,2
    80007a7c:	10079073          	csrw	sstatus,a5
    80007a80:	ffffe097          	auipc	ra,0xffffe
    80007a84:	620080e7          	jalr	1568(ra) # 800060a0 <mycpu>
    80007a88:	07852783          	lw	a5,120(a0)
    80007a8c:	02078663          	beqz	a5,80007ab8 <push_on+0x5c>
    80007a90:	ffffe097          	auipc	ra,0xffffe
    80007a94:	610080e7          	jalr	1552(ra) # 800060a0 <mycpu>
    80007a98:	07852783          	lw	a5,120(a0)
    80007a9c:	01813083          	ld	ra,24(sp)
    80007aa0:	01013403          	ld	s0,16(sp)
    80007aa4:	0017879b          	addiw	a5,a5,1
    80007aa8:	06f52c23          	sw	a5,120(a0)
    80007aac:	00813483          	ld	s1,8(sp)
    80007ab0:	02010113          	addi	sp,sp,32
    80007ab4:	00008067          	ret
    80007ab8:	0014d493          	srli	s1,s1,0x1
    80007abc:	ffffe097          	auipc	ra,0xffffe
    80007ac0:	5e4080e7          	jalr	1508(ra) # 800060a0 <mycpu>
    80007ac4:	0014f493          	andi	s1,s1,1
    80007ac8:	06952e23          	sw	s1,124(a0)
    80007acc:	fc5ff06f          	j	80007a90 <push_on+0x34>

0000000080007ad0 <pop_on>:
    80007ad0:	ff010113          	addi	sp,sp,-16
    80007ad4:	00813023          	sd	s0,0(sp)
    80007ad8:	00113423          	sd	ra,8(sp)
    80007adc:	01010413          	addi	s0,sp,16
    80007ae0:	ffffe097          	auipc	ra,0xffffe
    80007ae4:	5c0080e7          	jalr	1472(ra) # 800060a0 <mycpu>
    80007ae8:	100027f3          	csrr	a5,sstatus
    80007aec:	0027f793          	andi	a5,a5,2
    80007af0:	04078463          	beqz	a5,80007b38 <pop_on+0x68>
    80007af4:	07852783          	lw	a5,120(a0)
    80007af8:	02f05863          	blez	a5,80007b28 <pop_on+0x58>
    80007afc:	fff7879b          	addiw	a5,a5,-1
    80007b00:	06f52c23          	sw	a5,120(a0)
    80007b04:	07853783          	ld	a5,120(a0)
    80007b08:	00079863          	bnez	a5,80007b18 <pop_on+0x48>
    80007b0c:	100027f3          	csrr	a5,sstatus
    80007b10:	ffd7f793          	andi	a5,a5,-3
    80007b14:	10079073          	csrw	sstatus,a5
    80007b18:	00813083          	ld	ra,8(sp)
    80007b1c:	00013403          	ld	s0,0(sp)
    80007b20:	01010113          	addi	sp,sp,16
    80007b24:	00008067          	ret
    80007b28:	00001517          	auipc	a0,0x1
    80007b2c:	e9850513          	addi	a0,a0,-360 # 800089c0 <digits+0x70>
    80007b30:	fffff097          	auipc	ra,0xfffff
    80007b34:	f2c080e7          	jalr	-212(ra) # 80006a5c <panic>
    80007b38:	00001517          	auipc	a0,0x1
    80007b3c:	e6850513          	addi	a0,a0,-408 # 800089a0 <digits+0x50>
    80007b40:	fffff097          	auipc	ra,0xfffff
    80007b44:	f1c080e7          	jalr	-228(ra) # 80006a5c <panic>

0000000080007b48 <__memset>:
    80007b48:	ff010113          	addi	sp,sp,-16
    80007b4c:	00813423          	sd	s0,8(sp)
    80007b50:	01010413          	addi	s0,sp,16
    80007b54:	1a060e63          	beqz	a2,80007d10 <__memset+0x1c8>
    80007b58:	40a007b3          	neg	a5,a0
    80007b5c:	0077f793          	andi	a5,a5,7
    80007b60:	00778693          	addi	a3,a5,7
    80007b64:	00b00813          	li	a6,11
    80007b68:	0ff5f593          	andi	a1,a1,255
    80007b6c:	fff6071b          	addiw	a4,a2,-1
    80007b70:	1b06e663          	bltu	a3,a6,80007d1c <__memset+0x1d4>
    80007b74:	1cd76463          	bltu	a4,a3,80007d3c <__memset+0x1f4>
    80007b78:	1a078e63          	beqz	a5,80007d34 <__memset+0x1ec>
    80007b7c:	00b50023          	sb	a1,0(a0)
    80007b80:	00100713          	li	a4,1
    80007b84:	1ae78463          	beq	a5,a4,80007d2c <__memset+0x1e4>
    80007b88:	00b500a3          	sb	a1,1(a0)
    80007b8c:	00200713          	li	a4,2
    80007b90:	1ae78a63          	beq	a5,a4,80007d44 <__memset+0x1fc>
    80007b94:	00b50123          	sb	a1,2(a0)
    80007b98:	00300713          	li	a4,3
    80007b9c:	18e78463          	beq	a5,a4,80007d24 <__memset+0x1dc>
    80007ba0:	00b501a3          	sb	a1,3(a0)
    80007ba4:	00400713          	li	a4,4
    80007ba8:	1ae78263          	beq	a5,a4,80007d4c <__memset+0x204>
    80007bac:	00b50223          	sb	a1,4(a0)
    80007bb0:	00500713          	li	a4,5
    80007bb4:	1ae78063          	beq	a5,a4,80007d54 <__memset+0x20c>
    80007bb8:	00b502a3          	sb	a1,5(a0)
    80007bbc:	00700713          	li	a4,7
    80007bc0:	18e79e63          	bne	a5,a4,80007d5c <__memset+0x214>
    80007bc4:	00b50323          	sb	a1,6(a0)
    80007bc8:	00700e93          	li	t4,7
    80007bcc:	00859713          	slli	a4,a1,0x8
    80007bd0:	00e5e733          	or	a4,a1,a4
    80007bd4:	01059e13          	slli	t3,a1,0x10
    80007bd8:	01c76e33          	or	t3,a4,t3
    80007bdc:	01859313          	slli	t1,a1,0x18
    80007be0:	006e6333          	or	t1,t3,t1
    80007be4:	02059893          	slli	a7,a1,0x20
    80007be8:	40f60e3b          	subw	t3,a2,a5
    80007bec:	011368b3          	or	a7,t1,a7
    80007bf0:	02859813          	slli	a6,a1,0x28
    80007bf4:	0108e833          	or	a6,a7,a6
    80007bf8:	03059693          	slli	a3,a1,0x30
    80007bfc:	003e589b          	srliw	a7,t3,0x3
    80007c00:	00d866b3          	or	a3,a6,a3
    80007c04:	03859713          	slli	a4,a1,0x38
    80007c08:	00389813          	slli	a6,a7,0x3
    80007c0c:	00f507b3          	add	a5,a0,a5
    80007c10:	00e6e733          	or	a4,a3,a4
    80007c14:	000e089b          	sext.w	a7,t3
    80007c18:	00f806b3          	add	a3,a6,a5
    80007c1c:	00e7b023          	sd	a4,0(a5)
    80007c20:	00878793          	addi	a5,a5,8
    80007c24:	fed79ce3          	bne	a5,a3,80007c1c <__memset+0xd4>
    80007c28:	ff8e7793          	andi	a5,t3,-8
    80007c2c:	0007871b          	sext.w	a4,a5
    80007c30:	01d787bb          	addw	a5,a5,t4
    80007c34:	0ce88e63          	beq	a7,a4,80007d10 <__memset+0x1c8>
    80007c38:	00f50733          	add	a4,a0,a5
    80007c3c:	00b70023          	sb	a1,0(a4)
    80007c40:	0017871b          	addiw	a4,a5,1
    80007c44:	0cc77663          	bgeu	a4,a2,80007d10 <__memset+0x1c8>
    80007c48:	00e50733          	add	a4,a0,a4
    80007c4c:	00b70023          	sb	a1,0(a4)
    80007c50:	0027871b          	addiw	a4,a5,2
    80007c54:	0ac77e63          	bgeu	a4,a2,80007d10 <__memset+0x1c8>
    80007c58:	00e50733          	add	a4,a0,a4
    80007c5c:	00b70023          	sb	a1,0(a4)
    80007c60:	0037871b          	addiw	a4,a5,3
    80007c64:	0ac77663          	bgeu	a4,a2,80007d10 <__memset+0x1c8>
    80007c68:	00e50733          	add	a4,a0,a4
    80007c6c:	00b70023          	sb	a1,0(a4)
    80007c70:	0047871b          	addiw	a4,a5,4
    80007c74:	08c77e63          	bgeu	a4,a2,80007d10 <__memset+0x1c8>
    80007c78:	00e50733          	add	a4,a0,a4
    80007c7c:	00b70023          	sb	a1,0(a4)
    80007c80:	0057871b          	addiw	a4,a5,5
    80007c84:	08c77663          	bgeu	a4,a2,80007d10 <__memset+0x1c8>
    80007c88:	00e50733          	add	a4,a0,a4
    80007c8c:	00b70023          	sb	a1,0(a4)
    80007c90:	0067871b          	addiw	a4,a5,6
    80007c94:	06c77e63          	bgeu	a4,a2,80007d10 <__memset+0x1c8>
    80007c98:	00e50733          	add	a4,a0,a4
    80007c9c:	00b70023          	sb	a1,0(a4)
    80007ca0:	0077871b          	addiw	a4,a5,7
    80007ca4:	06c77663          	bgeu	a4,a2,80007d10 <__memset+0x1c8>
    80007ca8:	00e50733          	add	a4,a0,a4
    80007cac:	00b70023          	sb	a1,0(a4)
    80007cb0:	0087871b          	addiw	a4,a5,8
    80007cb4:	04c77e63          	bgeu	a4,a2,80007d10 <__memset+0x1c8>
    80007cb8:	00e50733          	add	a4,a0,a4
    80007cbc:	00b70023          	sb	a1,0(a4)
    80007cc0:	0097871b          	addiw	a4,a5,9
    80007cc4:	04c77663          	bgeu	a4,a2,80007d10 <__memset+0x1c8>
    80007cc8:	00e50733          	add	a4,a0,a4
    80007ccc:	00b70023          	sb	a1,0(a4)
    80007cd0:	00a7871b          	addiw	a4,a5,10
    80007cd4:	02c77e63          	bgeu	a4,a2,80007d10 <__memset+0x1c8>
    80007cd8:	00e50733          	add	a4,a0,a4
    80007cdc:	00b70023          	sb	a1,0(a4)
    80007ce0:	00b7871b          	addiw	a4,a5,11
    80007ce4:	02c77663          	bgeu	a4,a2,80007d10 <__memset+0x1c8>
    80007ce8:	00e50733          	add	a4,a0,a4
    80007cec:	00b70023          	sb	a1,0(a4)
    80007cf0:	00c7871b          	addiw	a4,a5,12
    80007cf4:	00c77e63          	bgeu	a4,a2,80007d10 <__memset+0x1c8>
    80007cf8:	00e50733          	add	a4,a0,a4
    80007cfc:	00b70023          	sb	a1,0(a4)
    80007d00:	00d7879b          	addiw	a5,a5,13
    80007d04:	00c7f663          	bgeu	a5,a2,80007d10 <__memset+0x1c8>
    80007d08:	00f507b3          	add	a5,a0,a5
    80007d0c:	00b78023          	sb	a1,0(a5)
    80007d10:	00813403          	ld	s0,8(sp)
    80007d14:	01010113          	addi	sp,sp,16
    80007d18:	00008067          	ret
    80007d1c:	00b00693          	li	a3,11
    80007d20:	e55ff06f          	j	80007b74 <__memset+0x2c>
    80007d24:	00300e93          	li	t4,3
    80007d28:	ea5ff06f          	j	80007bcc <__memset+0x84>
    80007d2c:	00100e93          	li	t4,1
    80007d30:	e9dff06f          	j	80007bcc <__memset+0x84>
    80007d34:	00000e93          	li	t4,0
    80007d38:	e95ff06f          	j	80007bcc <__memset+0x84>
    80007d3c:	00000793          	li	a5,0
    80007d40:	ef9ff06f          	j	80007c38 <__memset+0xf0>
    80007d44:	00200e93          	li	t4,2
    80007d48:	e85ff06f          	j	80007bcc <__memset+0x84>
    80007d4c:	00400e93          	li	t4,4
    80007d50:	e7dff06f          	j	80007bcc <__memset+0x84>
    80007d54:	00500e93          	li	t4,5
    80007d58:	e75ff06f          	j	80007bcc <__memset+0x84>
    80007d5c:	00600e93          	li	t4,6
    80007d60:	e6dff06f          	j	80007bcc <__memset+0x84>

0000000080007d64 <__memmove>:
    80007d64:	ff010113          	addi	sp,sp,-16
    80007d68:	00813423          	sd	s0,8(sp)
    80007d6c:	01010413          	addi	s0,sp,16
    80007d70:	0e060863          	beqz	a2,80007e60 <__memmove+0xfc>
    80007d74:	fff6069b          	addiw	a3,a2,-1
    80007d78:	0006881b          	sext.w	a6,a3
    80007d7c:	0ea5e863          	bltu	a1,a0,80007e6c <__memmove+0x108>
    80007d80:	00758713          	addi	a4,a1,7
    80007d84:	00a5e7b3          	or	a5,a1,a0
    80007d88:	40a70733          	sub	a4,a4,a0
    80007d8c:	0077f793          	andi	a5,a5,7
    80007d90:	00f73713          	sltiu	a4,a4,15
    80007d94:	00174713          	xori	a4,a4,1
    80007d98:	0017b793          	seqz	a5,a5
    80007d9c:	00e7f7b3          	and	a5,a5,a4
    80007da0:	10078863          	beqz	a5,80007eb0 <__memmove+0x14c>
    80007da4:	00900793          	li	a5,9
    80007da8:	1107f463          	bgeu	a5,a6,80007eb0 <__memmove+0x14c>
    80007dac:	0036581b          	srliw	a6,a2,0x3
    80007db0:	fff8081b          	addiw	a6,a6,-1
    80007db4:	02081813          	slli	a6,a6,0x20
    80007db8:	01d85893          	srli	a7,a6,0x1d
    80007dbc:	00858813          	addi	a6,a1,8
    80007dc0:	00058793          	mv	a5,a1
    80007dc4:	00050713          	mv	a4,a0
    80007dc8:	01088833          	add	a6,a7,a6
    80007dcc:	0007b883          	ld	a7,0(a5)
    80007dd0:	00878793          	addi	a5,a5,8
    80007dd4:	00870713          	addi	a4,a4,8
    80007dd8:	ff173c23          	sd	a7,-8(a4)
    80007ddc:	ff0798e3          	bne	a5,a6,80007dcc <__memmove+0x68>
    80007de0:	ff867713          	andi	a4,a2,-8
    80007de4:	02071793          	slli	a5,a4,0x20
    80007de8:	0207d793          	srli	a5,a5,0x20
    80007dec:	00f585b3          	add	a1,a1,a5
    80007df0:	40e686bb          	subw	a3,a3,a4
    80007df4:	00f507b3          	add	a5,a0,a5
    80007df8:	06e60463          	beq	a2,a4,80007e60 <__memmove+0xfc>
    80007dfc:	0005c703          	lbu	a4,0(a1)
    80007e00:	00e78023          	sb	a4,0(a5)
    80007e04:	04068e63          	beqz	a3,80007e60 <__memmove+0xfc>
    80007e08:	0015c603          	lbu	a2,1(a1)
    80007e0c:	00100713          	li	a4,1
    80007e10:	00c780a3          	sb	a2,1(a5)
    80007e14:	04e68663          	beq	a3,a4,80007e60 <__memmove+0xfc>
    80007e18:	0025c603          	lbu	a2,2(a1)
    80007e1c:	00200713          	li	a4,2
    80007e20:	00c78123          	sb	a2,2(a5)
    80007e24:	02e68e63          	beq	a3,a4,80007e60 <__memmove+0xfc>
    80007e28:	0035c603          	lbu	a2,3(a1)
    80007e2c:	00300713          	li	a4,3
    80007e30:	00c781a3          	sb	a2,3(a5)
    80007e34:	02e68663          	beq	a3,a4,80007e60 <__memmove+0xfc>
    80007e38:	0045c603          	lbu	a2,4(a1)
    80007e3c:	00400713          	li	a4,4
    80007e40:	00c78223          	sb	a2,4(a5)
    80007e44:	00e68e63          	beq	a3,a4,80007e60 <__memmove+0xfc>
    80007e48:	0055c603          	lbu	a2,5(a1)
    80007e4c:	00500713          	li	a4,5
    80007e50:	00c782a3          	sb	a2,5(a5)
    80007e54:	00e68663          	beq	a3,a4,80007e60 <__memmove+0xfc>
    80007e58:	0065c703          	lbu	a4,6(a1)
    80007e5c:	00e78323          	sb	a4,6(a5)
    80007e60:	00813403          	ld	s0,8(sp)
    80007e64:	01010113          	addi	sp,sp,16
    80007e68:	00008067          	ret
    80007e6c:	02061713          	slli	a4,a2,0x20
    80007e70:	02075713          	srli	a4,a4,0x20
    80007e74:	00e587b3          	add	a5,a1,a4
    80007e78:	f0f574e3          	bgeu	a0,a5,80007d80 <__memmove+0x1c>
    80007e7c:	02069613          	slli	a2,a3,0x20
    80007e80:	02065613          	srli	a2,a2,0x20
    80007e84:	fff64613          	not	a2,a2
    80007e88:	00e50733          	add	a4,a0,a4
    80007e8c:	00c78633          	add	a2,a5,a2
    80007e90:	fff7c683          	lbu	a3,-1(a5)
    80007e94:	fff78793          	addi	a5,a5,-1
    80007e98:	fff70713          	addi	a4,a4,-1
    80007e9c:	00d70023          	sb	a3,0(a4)
    80007ea0:	fec798e3          	bne	a5,a2,80007e90 <__memmove+0x12c>
    80007ea4:	00813403          	ld	s0,8(sp)
    80007ea8:	01010113          	addi	sp,sp,16
    80007eac:	00008067          	ret
    80007eb0:	02069713          	slli	a4,a3,0x20
    80007eb4:	02075713          	srli	a4,a4,0x20
    80007eb8:	00170713          	addi	a4,a4,1
    80007ebc:	00e50733          	add	a4,a0,a4
    80007ec0:	00050793          	mv	a5,a0
    80007ec4:	0005c683          	lbu	a3,0(a1)
    80007ec8:	00178793          	addi	a5,a5,1
    80007ecc:	00158593          	addi	a1,a1,1
    80007ed0:	fed78fa3          	sb	a3,-1(a5)
    80007ed4:	fee798e3          	bne	a5,a4,80007ec4 <__memmove+0x160>
    80007ed8:	f89ff06f          	j	80007e60 <__memmove+0xfc>

0000000080007edc <__putc>:
    80007edc:	fe010113          	addi	sp,sp,-32
    80007ee0:	00813823          	sd	s0,16(sp)
    80007ee4:	00113c23          	sd	ra,24(sp)
    80007ee8:	02010413          	addi	s0,sp,32
    80007eec:	00050793          	mv	a5,a0
    80007ef0:	fef40593          	addi	a1,s0,-17
    80007ef4:	00100613          	li	a2,1
    80007ef8:	00000513          	li	a0,0
    80007efc:	fef407a3          	sb	a5,-17(s0)
    80007f00:	fffff097          	auipc	ra,0xfffff
    80007f04:	b3c080e7          	jalr	-1220(ra) # 80006a3c <console_write>
    80007f08:	01813083          	ld	ra,24(sp)
    80007f0c:	01013403          	ld	s0,16(sp)
    80007f10:	02010113          	addi	sp,sp,32
    80007f14:	00008067          	ret

0000000080007f18 <__getc>:
    80007f18:	fe010113          	addi	sp,sp,-32
    80007f1c:	00813823          	sd	s0,16(sp)
    80007f20:	00113c23          	sd	ra,24(sp)
    80007f24:	02010413          	addi	s0,sp,32
    80007f28:	fe840593          	addi	a1,s0,-24
    80007f2c:	00100613          	li	a2,1
    80007f30:	00000513          	li	a0,0
    80007f34:	fffff097          	auipc	ra,0xfffff
    80007f38:	ae8080e7          	jalr	-1304(ra) # 80006a1c <console_read>
    80007f3c:	fe844503          	lbu	a0,-24(s0)
    80007f40:	01813083          	ld	ra,24(sp)
    80007f44:	01013403          	ld	s0,16(sp)
    80007f48:	02010113          	addi	sp,sp,32
    80007f4c:	00008067          	ret

0000000080007f50 <console_handler>:
    80007f50:	fe010113          	addi	sp,sp,-32
    80007f54:	00813823          	sd	s0,16(sp)
    80007f58:	00113c23          	sd	ra,24(sp)
    80007f5c:	00913423          	sd	s1,8(sp)
    80007f60:	02010413          	addi	s0,sp,32
    80007f64:	14202773          	csrr	a4,scause
    80007f68:	100027f3          	csrr	a5,sstatus
    80007f6c:	0027f793          	andi	a5,a5,2
    80007f70:	06079e63          	bnez	a5,80007fec <console_handler+0x9c>
    80007f74:	00074c63          	bltz	a4,80007f8c <console_handler+0x3c>
    80007f78:	01813083          	ld	ra,24(sp)
    80007f7c:	01013403          	ld	s0,16(sp)
    80007f80:	00813483          	ld	s1,8(sp)
    80007f84:	02010113          	addi	sp,sp,32
    80007f88:	00008067          	ret
    80007f8c:	0ff77713          	andi	a4,a4,255
    80007f90:	00900793          	li	a5,9
    80007f94:	fef712e3          	bne	a4,a5,80007f78 <console_handler+0x28>
    80007f98:	ffffe097          	auipc	ra,0xffffe
    80007f9c:	6dc080e7          	jalr	1756(ra) # 80006674 <plic_claim>
    80007fa0:	00a00793          	li	a5,10
    80007fa4:	00050493          	mv	s1,a0
    80007fa8:	02f50c63          	beq	a0,a5,80007fe0 <console_handler+0x90>
    80007fac:	fc0506e3          	beqz	a0,80007f78 <console_handler+0x28>
    80007fb0:	00050593          	mv	a1,a0
    80007fb4:	00001517          	auipc	a0,0x1
    80007fb8:	91450513          	addi	a0,a0,-1772 # 800088c8 <_ZTV9Semaphore+0x118>
    80007fbc:	fffff097          	auipc	ra,0xfffff
    80007fc0:	afc080e7          	jalr	-1284(ra) # 80006ab8 <__printf>
    80007fc4:	01013403          	ld	s0,16(sp)
    80007fc8:	01813083          	ld	ra,24(sp)
    80007fcc:	00048513          	mv	a0,s1
    80007fd0:	00813483          	ld	s1,8(sp)
    80007fd4:	02010113          	addi	sp,sp,32
    80007fd8:	ffffe317          	auipc	t1,0xffffe
    80007fdc:	6d430067          	jr	1748(t1) # 800066ac <plic_complete>
    80007fe0:	fffff097          	auipc	ra,0xfffff
    80007fe4:	3e0080e7          	jalr	992(ra) # 800073c0 <uartintr>
    80007fe8:	fddff06f          	j	80007fc4 <console_handler+0x74>
    80007fec:	00001517          	auipc	a0,0x1
    80007ff0:	9dc50513          	addi	a0,a0,-1572 # 800089c8 <digits+0x78>
    80007ff4:	fffff097          	auipc	ra,0xfffff
    80007ff8:	a68080e7          	jalr	-1432(ra) # 80006a5c <panic>
    80007ffc:	0000                	unimp
	...
