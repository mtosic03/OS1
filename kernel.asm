
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	0000a117          	auipc	sp,0xa
    80000004:	29013103          	ld	sp,656(sp) # 8000a290 <_GLOBAL_OFFSET_TABLE_+0x8>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	4b1050ef          	jal	ra,80005ccc <start>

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
    800010c4:	49d030ef          	jal	ra,80004d60 <_ZN5Riscv20handleSupervisorTrapEv>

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
    8000118c:	2ec080e7          	jalr	748(ra) # 80005474 <_Z9mem_allocm>
    80001190:	00a4b423          	sd	a0,8(s1)
    sem_open(&itemAvailable, 0);
    80001194:	00000593          	li	a1,0
    80001198:	02048513          	addi	a0,s1,32
    8000119c:	00004097          	auipc	ra,0x4
    800011a0:	474080e7          	jalr	1140(ra) # 80005610 <_Z8sem_openPP4_semj>
    sem_open(&spaceAvailable, _cap);
    800011a4:	00090593          	mv	a1,s2
    800011a8:	01848513          	addi	a0,s1,24
    800011ac:	00004097          	auipc	ra,0x4
    800011b0:	464080e7          	jalr	1124(ra) # 80005610 <_Z8sem_openPP4_semj>
    sem_open(&mutexHead, 1);
    800011b4:	00100593          	li	a1,1
    800011b8:	02848513          	addi	a0,s1,40
    800011bc:	00004097          	auipc	ra,0x4
    800011c0:	454080e7          	jalr	1108(ra) # 80005610 <_Z8sem_openPP4_semj>
    sem_open(&mutexTail, 1);
    800011c4:	00100593          	li	a1,1
    800011c8:	03048513          	addi	a0,s1,48
    800011cc:	00004097          	auipc	ra,0x4
    800011d0:	444080e7          	jalr	1092(ra) # 80005610 <_Z8sem_openPP4_semj>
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
    80001214:	464080e7          	jalr	1124(ra) # 80005674 <_Z8sem_waitP4_sem>

    sem_wait(mutexTail);
    80001218:	0304b503          	ld	a0,48(s1)
    8000121c:	00004097          	auipc	ra,0x4
    80001220:	458080e7          	jalr	1112(ra) # 80005674 <_Z8sem_waitP4_sem>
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
    80001254:	454080e7          	jalr	1108(ra) # 800056a4 <_Z10sem_signalP4_sem>

    sem_signal(itemAvailable);
    80001258:	0204b503          	ld	a0,32(s1)
    8000125c:	00004097          	auipc	ra,0x4
    80001260:	448080e7          	jalr	1096(ra) # 800056a4 <_Z10sem_signalP4_sem>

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
    800012a0:	3d8080e7          	jalr	984(ra) # 80005674 <_Z8sem_waitP4_sem>

    sem_wait(mutexHead);
    800012a4:	0284b503          	ld	a0,40(s1)
    800012a8:	00004097          	auipc	ra,0x4
    800012ac:	3cc080e7          	jalr	972(ra) # 80005674 <_Z8sem_waitP4_sem>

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
    800012dc:	3cc080e7          	jalr	972(ra) # 800056a4 <_Z10sem_signalP4_sem>

    sem_signal(spaceAvailable);
    800012e0:	0184b503          	ld	a0,24(s1)
    800012e4:	00004097          	auipc	ra,0x4
    800012e8:	3c0080e7          	jalr	960(ra) # 800056a4 <_Z10sem_signalP4_sem>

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
    8000132c:	34c080e7          	jalr	844(ra) # 80005674 <_Z8sem_waitP4_sem>
    sem_wait(mutexTail);
    80001330:	0304b503          	ld	a0,48(s1)
    80001334:	00004097          	auipc	ra,0x4
    80001338:	340080e7          	jalr	832(ra) # 80005674 <_Z8sem_waitP4_sem>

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
    80001354:	354080e7          	jalr	852(ra) # 800056a4 <_Z10sem_signalP4_sem>
    sem_signal(mutexHead);
    80001358:	0284b503          	ld	a0,40(s1)
    8000135c:	00004097          	auipc	ra,0x4
    80001360:	348080e7          	jalr	840(ra) # 800056a4 <_Z10sem_signalP4_sem>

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
    800013b0:	370080e7          	jalr	880(ra) # 8000571c <_Z4putcc>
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
    800013e0:	340080e7          	jalr	832(ra) # 8000571c <_Z4putcc>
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
    80001410:	310080e7          	jalr	784(ra) # 8000571c <_Z4putcc>
    putc('\n');
    80001414:	00a00513          	li	a0,10
    80001418:	00004097          	auipc	ra,0x4
    8000141c:	304080e7          	jalr	772(ra) # 8000571c <_Z4putcc>
    mem_free(buffer);
    80001420:	0084b503          	ld	a0,8(s1)
    80001424:	00004097          	auipc	ra,0x4
    80001428:	090080e7          	jalr	144(ra) # 800054b4 <_Z8mem_freePv>
    sem_close(itemAvailable);
    8000142c:	0204b503          	ld	a0,32(s1)
    80001430:	00004097          	auipc	ra,0x4
    80001434:	214080e7          	jalr	532(ra) # 80005644 <_Z9sem_closeP4_sem>
    sem_close(spaceAvailable);
    80001438:	0184b503          	ld	a0,24(s1)
    8000143c:	00004097          	auipc	ra,0x4
    80001440:	208080e7          	jalr	520(ra) # 80005644 <_Z9sem_closeP4_sem>
    sem_close(mutexTail);
    80001444:	0304b503          	ld	a0,48(s1)
    80001448:	00004097          	auipc	ra,0x4
    8000144c:	1fc080e7          	jalr	508(ra) # 80005644 <_Z9sem_closeP4_sem>
    sem_close(mutexHead);
    80001450:	0284b503          	ld	a0,40(s1)
    80001454:	00004097          	auipc	ra,0x4
    80001458:	1f0080e7          	jalr	496(ra) # 80005644 <_Z9sem_closeP4_sem>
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
    800014b0:	fc8080e7          	jalr	-56(ra) # 80005474 <_Z9mem_allocm>
    800014b4:	00a4b423          	sd	a0,8(s1)
    itemAvailable = new Semaphore(0);
    800014b8:	01000513          	li	a0,16
    800014bc:	00004097          	auipc	ra,0x4
    800014c0:	310080e7          	jalr	784(ra) # 800057cc <_Znwm>
    800014c4:	00050993          	mv	s3,a0
    800014c8:	00000593          	li	a1,0
    800014cc:	00004097          	auipc	ra,0x4
    800014d0:	500080e7          	jalr	1280(ra) # 800059cc <_ZN9SemaphoreC1Ei>
    800014d4:	0334b023          	sd	s3,32(s1)
    spaceAvailable = new Semaphore(_cap);
    800014d8:	01000513          	li	a0,16
    800014dc:	00004097          	auipc	ra,0x4
    800014e0:	2f0080e7          	jalr	752(ra) # 800057cc <_Znwm>
    800014e4:	00050993          	mv	s3,a0
    800014e8:	00090593          	mv	a1,s2
    800014ec:	00004097          	auipc	ra,0x4
    800014f0:	4e0080e7          	jalr	1248(ra) # 800059cc <_ZN9SemaphoreC1Ei>
    800014f4:	0134bc23          	sd	s3,24(s1)
    mutexHead = new Semaphore(1);
    800014f8:	01000513          	li	a0,16
    800014fc:	00004097          	auipc	ra,0x4
    80001500:	2d0080e7          	jalr	720(ra) # 800057cc <_Znwm>
    80001504:	00050913          	mv	s2,a0
    80001508:	00100593          	li	a1,1
    8000150c:	00004097          	auipc	ra,0x4
    80001510:	4c0080e7          	jalr	1216(ra) # 800059cc <_ZN9SemaphoreC1Ei>
    80001514:	0324b423          	sd	s2,40(s1)
    mutexTail = new Semaphore(1);
    80001518:	01000513          	li	a0,16
    8000151c:	00004097          	auipc	ra,0x4
    80001520:	2b0080e7          	jalr	688(ra) # 800057cc <_Znwm>
    80001524:	00050913          	mv	s2,a0
    80001528:	00100593          	li	a1,1
    8000152c:	00004097          	auipc	ra,0x4
    80001530:	4a0080e7          	jalr	1184(ra) # 800059cc <_ZN9SemaphoreC1Ei>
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
    80001560:	2c0080e7          	jalr	704(ra) # 8000581c <_ZdlPv>
    80001564:	00048513          	mv	a0,s1
    80001568:	0000a097          	auipc	ra,0xa
    8000156c:	1a0080e7          	jalr	416(ra) # 8000b708 <_Unwind_Resume>
    spaceAvailable = new Semaphore(_cap);
    80001570:	00050493          	mv	s1,a0
    80001574:	00098513          	mv	a0,s3
    80001578:	00004097          	auipc	ra,0x4
    8000157c:	2a4080e7          	jalr	676(ra) # 8000581c <_ZdlPv>
    80001580:	00048513          	mv	a0,s1
    80001584:	0000a097          	auipc	ra,0xa
    80001588:	184080e7          	jalr	388(ra) # 8000b708 <_Unwind_Resume>
    mutexHead = new Semaphore(1);
    8000158c:	00050493          	mv	s1,a0
    80001590:	00090513          	mv	a0,s2
    80001594:	00004097          	auipc	ra,0x4
    80001598:	288080e7          	jalr	648(ra) # 8000581c <_ZdlPv>
    8000159c:	00048513          	mv	a0,s1
    800015a0:	0000a097          	auipc	ra,0xa
    800015a4:	168080e7          	jalr	360(ra) # 8000b708 <_Unwind_Resume>
    mutexTail = new Semaphore(1);
    800015a8:	00050493          	mv	s1,a0
    800015ac:	00090513          	mv	a0,s2
    800015b0:	00004097          	auipc	ra,0x4
    800015b4:	26c080e7          	jalr	620(ra) # 8000581c <_ZdlPv>
    800015b8:	00048513          	mv	a0,s1
    800015bc:	0000a097          	auipc	ra,0xa
    800015c0:	14c080e7          	jalr	332(ra) # 8000b708 <_Unwind_Resume>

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
    800015ec:	41c080e7          	jalr	1052(ra) # 80005a04 <_ZN9Semaphore4waitEv>

    mutexTail->wait();
    800015f0:	0304b503          	ld	a0,48(s1)
    800015f4:	00004097          	auipc	ra,0x4
    800015f8:	410080e7          	jalr	1040(ra) # 80005a04 <_ZN9Semaphore4waitEv>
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
    8000162c:	408080e7          	jalr	1032(ra) # 80005a30 <_ZN9Semaphore6signalEv>

    itemAvailable->signal();
    80001630:	0204b503          	ld	a0,32(s1)
    80001634:	00004097          	auipc	ra,0x4
    80001638:	3fc080e7          	jalr	1020(ra) # 80005a30 <_ZN9Semaphore6signalEv>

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
    80001678:	390080e7          	jalr	912(ra) # 80005a04 <_ZN9Semaphore4waitEv>

    mutexHead->wait();
    8000167c:	0284b503          	ld	a0,40(s1)
    80001680:	00004097          	auipc	ra,0x4
    80001684:	384080e7          	jalr	900(ra) # 80005a04 <_ZN9Semaphore4waitEv>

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
    800016b4:	380080e7          	jalr	896(ra) # 80005a30 <_ZN9Semaphore6signalEv>

    spaceAvailable->signal();
    800016b8:	0184b503          	ld	a0,24(s1)
    800016bc:	00004097          	auipc	ra,0x4
    800016c0:	374080e7          	jalr	884(ra) # 80005a30 <_ZN9Semaphore6signalEv>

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
    80001704:	304080e7          	jalr	772(ra) # 80005a04 <_ZN9Semaphore4waitEv>
    mutexTail->wait();
    80001708:	0304b503          	ld	a0,48(s1)
    8000170c:	00004097          	auipc	ra,0x4
    80001710:	2f8080e7          	jalr	760(ra) # 80005a04 <_ZN9Semaphore4waitEv>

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
    8000172c:	308080e7          	jalr	776(ra) # 80005a30 <_ZN9Semaphore6signalEv>
    mutexHead->signal();
    80001730:	0284b503          	ld	a0,40(s1)
    80001734:	00004097          	auipc	ra,0x4
    80001738:	2fc080e7          	jalr	764(ra) # 80005a30 <_ZN9Semaphore6signalEv>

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
    80001788:	300080e7          	jalr	768(ra) # 80005a84 <_ZN7Console4putcEc>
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
    800017b8:	2d0080e7          	jalr	720(ra) # 80005a84 <_ZN7Console4putcEc>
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
    800017e8:	2a0080e7          	jalr	672(ra) # 80005a84 <_ZN7Console4putcEc>
    Console::putc('\n');
    800017ec:	00a00513          	li	a0,10
    800017f0:	00004097          	auipc	ra,0x4
    800017f4:	294080e7          	jalr	660(ra) # 80005a84 <_ZN7Console4putcEc>
    mem_free(buffer);
    800017f8:	0084b503          	ld	a0,8(s1)
    800017fc:	00004097          	auipc	ra,0x4
    80001800:	cb8080e7          	jalr	-840(ra) # 800054b4 <_Z8mem_freePv>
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
    80001968:	e68080e7          	jalr	-408(ra) # 800057cc <_Znwm>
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
    800019b4:	e1c080e7          	jalr	-484(ra) # 800057cc <_Znwm>
    800019b8:	00050913          	mv	s2,a0
    800019bc:	00000593          	li	a1,0
    800019c0:	00004097          	auipc	ra,0x4
    800019c4:	00c080e7          	jalr	12(ra) # 800059cc <_ZN9SemaphoreC1Ei>
    800019c8:	00009797          	auipc	a5,0x9
    800019cc:	bd27b023          	sd	s2,-1088(a5) # 8000a588 <_ZL10waitForAll>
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
    80001a28:	da8080e7          	jalr	-600(ra) # 800057cc <_Znwm>
    80001a2c:	00050b93          	mv	s7,a0
    Consumer(thread_data *_td) : Thread(), td(_td) {}
    80001a30:	00004097          	auipc	ra,0x4
    80001a34:	eec080e7          	jalr	-276(ra) # 8000591c <_ZN6ThreadC1Ev>
    80001a38:	00006797          	auipc	a5,0x6
    80001a3c:	74878793          	addi	a5,a5,1864 # 80008180 <_ZTV8Consumer+0x10>
    80001a40:	00fbb023          	sd	a5,0(s7)
    80001a44:	029bb023          	sd	s1,32(s7)
    consumer->start();
    80001a48:	000b8513          	mv	a0,s7
    80001a4c:	00004097          	auipc	ra,0x4
    80001a50:	f08080e7          	jalr	-248(ra) # 80005954 <_ZN6Thread5startEv>
    threadData[0].id = 0;
    80001a54:	000b2023          	sw	zero,0(s6)
    threadData[0].buffer = buffer;
    80001a58:	015b3423          	sd	s5,8(s6)
    threadData[0].sem = waitForAll;
    80001a5c:	00009797          	auipc	a5,0x9
    80001a60:	b2c7b783          	ld	a5,-1236(a5) # 8000a588 <_ZL10waitForAll>
    80001a64:	00fb3823          	sd	a5,16(s6)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80001a68:	02800513          	li	a0,40
    80001a6c:	00004097          	auipc	ra,0x4
    80001a70:	d60080e7          	jalr	-672(ra) # 800057cc <_Znwm>
    80001a74:	00050493          	mv	s1,a0
    ProducerKeyborad(thread_data *_td) : Thread(), td(_td) {}
    80001a78:	00004097          	auipc	ra,0x4
    80001a7c:	ea4080e7          	jalr	-348(ra) # 8000591c <_ZN6ThreadC1Ev>
    80001a80:	00006797          	auipc	a5,0x6
    80001a84:	6b078793          	addi	a5,a5,1712 # 80008130 <_ZTV16ProducerKeyborad+0x10>
    80001a88:	00f4b023          	sd	a5,0(s1)
    80001a8c:	0364b023          	sd	s6,32(s1)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80001a90:	009a3023          	sd	s1,0(s4)
    producers[0]->start();
    80001a94:	00048513          	mv	a0,s1
    80001a98:	00004097          	auipc	ra,0x4
    80001a9c:	ebc080e7          	jalr	-324(ra) # 80005954 <_ZN6Thread5startEv>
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
    80001acc:	e8c080e7          	jalr	-372(ra) # 80005954 <_ZN6Thread5startEv>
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
    80001af4:	a987b783          	ld	a5,-1384(a5) # 8000a588 <_ZL10waitForAll>
    80001af8:	00f4b823          	sd	a5,16(s1)
        producers[i] = new Producer(&threadData[i]);
    80001afc:	02800513          	li	a0,40
    80001b00:	00004097          	auipc	ra,0x4
    80001b04:	ccc080e7          	jalr	-820(ra) # 800057cc <_Znwm>
    80001b08:	00050c93          	mv	s9,a0
    Producer(thread_data *_td) : Thread(), td(_td) {}
    80001b0c:	00004097          	auipc	ra,0x4
    80001b10:	e10080e7          	jalr	-496(ra) # 8000591c <_ZN6ThreadC1Ev>
    80001b14:	f95ff06f          	j	80001aa8 <_Z20testConsumerProducerv+0x240>
    Thread::dispatch();
    80001b18:	00004097          	auipc	ra,0x4
    80001b1c:	e70080e7          	jalr	-400(ra) # 80005988 <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    80001b20:	00000493          	li	s1,0
    80001b24:	0180006f          	j	80001b3c <_Z20testConsumerProducerv+0x2d4>
        waitForAll->wait();
    80001b28:	00009517          	auipc	a0,0x9
    80001b2c:	a6053503          	ld	a0,-1440(a0) # 8000a588 <_ZL10waitForAll>
    80001b30:	00004097          	auipc	ra,0x4
    80001b34:	ed4080e7          	jalr	-300(ra) # 80005a04 <_ZN9Semaphore4waitEv>
    for (int i = 0; i <= threadNum; i++) {
    80001b38:	0014849b          	addiw	s1,s1,1
    80001b3c:	fe99d6e3          	bge	s3,s1,80001b28 <_Z20testConsumerProducerv+0x2c0>
    delete waitForAll;
    80001b40:	00009517          	auipc	a0,0x9
    80001b44:	a4853503          	ld	a0,-1464(a0) # 8000a588 <_ZL10waitForAll>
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
    80001bb4:	c6c080e7          	jalr	-916(ra) # 8000581c <_ZdlPv>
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
    80001c00:	c20080e7          	jalr	-992(ra) # 8000581c <_ZdlPv>
    80001c04:	00048513          	mv	a0,s1
    80001c08:	0000a097          	auipc	ra,0xa
    80001c0c:	b00080e7          	jalr	-1280(ra) # 8000b708 <_Unwind_Resume>
    waitForAll = new Semaphore(0);
    80001c10:	00050493          	mv	s1,a0
    80001c14:	00090513          	mv	a0,s2
    80001c18:	00004097          	auipc	ra,0x4
    80001c1c:	c04080e7          	jalr	-1020(ra) # 8000581c <_ZdlPv>
    80001c20:	00048513          	mv	a0,s1
    80001c24:	0000a097          	auipc	ra,0xa
    80001c28:	ae4080e7          	jalr	-1308(ra) # 8000b708 <_Unwind_Resume>
    Thread *consumer = new Consumer(&threadData[threadNum]);
    80001c2c:	00050493          	mv	s1,a0
    80001c30:	000b8513          	mv	a0,s7
    80001c34:	00004097          	auipc	ra,0x4
    80001c38:	be8080e7          	jalr	-1048(ra) # 8000581c <_ZdlPv>
    80001c3c:	00048513          	mv	a0,s1
    80001c40:	0000a097          	auipc	ra,0xa
    80001c44:	ac8080e7          	jalr	-1336(ra) # 8000b708 <_Unwind_Resume>
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80001c48:	00050913          	mv	s2,a0
    80001c4c:	00048513          	mv	a0,s1
    80001c50:	00004097          	auipc	ra,0x4
    80001c54:	bcc080e7          	jalr	-1076(ra) # 8000581c <_ZdlPv>
    80001c58:	00090513          	mv	a0,s2
    80001c5c:	0000a097          	auipc	ra,0xa
    80001c60:	aac080e7          	jalr	-1364(ra) # 8000b708 <_Unwind_Resume>
        producers[i] = new Producer(&threadData[i]);
    80001c64:	00050493          	mv	s1,a0
    80001c68:	000c8513          	mv	a0,s9
    80001c6c:	00004097          	auipc	ra,0x4
    80001c70:	bb0080e7          	jalr	-1104(ra) # 8000581c <_ZdlPv>
    80001c74:	00048513          	mv	a0,s1
    80001c78:	0000a097          	auipc	ra,0xa
    80001c7c:	a90080e7          	jalr	-1392(ra) # 8000b708 <_Unwind_Resume>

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
    80001ca0:	aa8080e7          	jalr	-1368(ra) # 80005744 <_ZN6ThreadD1Ev>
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
    80001cdc:	a6c080e7          	jalr	-1428(ra) # 80005744 <_ZN6ThreadD1Ev>
    80001ce0:	00048513          	mv	a0,s1
    80001ce4:	00004097          	auipc	ra,0x4
    80001ce8:	b38080e7          	jalr	-1224(ra) # 8000581c <_ZdlPv>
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
    80001d20:	a28080e7          	jalr	-1496(ra) # 80005744 <_ZN6ThreadD1Ev>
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
    80001d5c:	9ec080e7          	jalr	-1556(ra) # 80005744 <_ZN6ThreadD1Ev>
    80001d60:	00048513          	mv	a0,s1
    80001d64:	00004097          	auipc	ra,0x4
    80001d68:	ab8080e7          	jalr	-1352(ra) # 8000581c <_ZdlPv>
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
    80001da0:	9a8080e7          	jalr	-1624(ra) # 80005744 <_ZN6ThreadD1Ev>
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
    80001ddc:	96c080e7          	jalr	-1684(ra) # 80005744 <_ZN6ThreadD1Ev>
    80001de0:	00048513          	mv	a0,s1
    80001de4:	00004097          	auipc	ra,0x4
    80001de8:	a38080e7          	jalr	-1480(ra) # 8000581c <_ZdlPv>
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
    80001e28:	75c7a783          	lw	a5,1884(a5) # 8000a580 <_ZL9threadEnd>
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
    80001e50:	c38080e7          	jalr	-968(ra) # 80005a84 <_ZN7Console4putcEc>
            if (i % 80 == 0) {
    80001e54:	05000793          	li	a5,80
    80001e58:	02f4e4bb          	remw	s1,s1,a5
    80001e5c:	fc0494e3          	bnez	s1,80001e24 <_ZN8Consumer3runEv+0x24>
                Console::putc('\n');
    80001e60:	00a00513          	li	a0,10
    80001e64:	00004097          	auipc	ra,0x4
    80001e68:	c20080e7          	jalr	-992(ra) # 80005a84 <_ZN7Console4putcEc>
    80001e6c:	fb9ff06f          	j	80001e24 <_ZN8Consumer3runEv+0x24>
            int key = td->buffer->get();
    80001e70:	02093783          	ld	a5,32(s2)
    80001e74:	0087b503          	ld	a0,8(a5)
    80001e78:	fffff097          	auipc	ra,0xfffff
    80001e7c:	7dc080e7          	jalr	2012(ra) # 80001654 <_ZN9BufferCPP3getEv>
            Console::putc(key);
    80001e80:	0ff57513          	andi	a0,a0,255
    80001e84:	00004097          	auipc	ra,0x4
    80001e88:	c00080e7          	jalr	-1024(ra) # 80005a84 <_ZN7Console4putcEc>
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
    80001eac:	b88080e7          	jalr	-1144(ra) # 80005a30 <_ZN9Semaphore6signalEv>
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
    80001ef8:	00003097          	auipc	ra,0x3
    80001efc:	7f8080e7          	jalr	2040(ra) # 800056f0 <_Z4getcv>
    80001f00:	0005059b          	sext.w	a1,a0
    80001f04:	01b00793          	li	a5,27
    80001f08:	fef590e3          	bne	a1,a5,80001ee8 <_ZN16ProducerKeyborad3runEv+0x1c>
        threadEnd = 1;
    80001f0c:	00100793          	li	a5,1
    80001f10:	00008717          	auipc	a4,0x8
    80001f14:	66f72823          	sw	a5,1648(a4) # 8000a580 <_ZL9threadEnd>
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
    80001f38:	afc080e7          	jalr	-1284(ra) # 80005a30 <_ZN9Semaphore6signalEv>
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
    80001fac:	a08080e7          	jalr	-1528(ra) # 800059b0 <_ZN6Thread5sleepEm>
        while (!threadEnd) {
    80001fb0:	00008797          	auipc	a5,0x8
    80001fb4:	5d07a783          	lw	a5,1488(a5) # 8000a580 <_ZL9threadEnd>
    80001fb8:	fa078ee3          	beqz	a5,80001f74 <_ZN8Producer3runEv+0x24>
        td->sem->signal();
    80001fbc:	0204b783          	ld	a5,32(s1)
    80001fc0:	0107b503          	ld	a0,16(a5)
    80001fc4:	00004097          	auipc	ra,0x4
    80001fc8:	a6c080e7          	jalr	-1428(ra) # 80005a30 <_ZN9Semaphore6signalEv>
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
    80002010:	6e4080e7          	jalr	1764(ra) # 800056f0 <_Z4getcv>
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
    80002050:	93c080e7          	jalr	-1732(ra) # 80005988 <_ZN6Thread8dispatchEv>
    80002054:	fb9ff06f          	j	8000200c <_ZN16ProducerKeyboard16producerKeyboardEPv+0x28>
        }
    }

    threadEnd = 1;
    80002058:	00100793          	li	a5,1
    8000205c:	00008717          	auipc	a4,0x8
    80002060:	52f72a23          	sw	a5,1332(a4) # 8000a590 <_ZL9threadEnd>
    td->buffer->put('!');
    80002064:	0209b783          	ld	a5,32(s3)
    80002068:	02100593          	li	a1,33
    8000206c:	0087b503          	ld	a0,8(a5)
    80002070:	fffff097          	auipc	ra,0xfffff
    80002074:	554080e7          	jalr	1364(ra) # 800015c4 <_ZN9BufferCPP3putEi>

    data->wait->signal();
    80002078:	0104b503          	ld	a0,16(s1)
    8000207c:	00004097          	auipc	ra,0x4
    80002080:	9b4080e7          	jalr	-1612(ra) # 80005a30 <_ZN9Semaphore6signalEv>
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
    800020c4:	4d07a783          	lw	a5,1232(a5) # 8000a590 <_ZL9threadEnd>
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
    80002104:	888080e7          	jalr	-1912(ra) # 80005988 <_ZN6Thread8dispatchEv>
    80002108:	fb9ff06f          	j	800020c0 <_ZN12ProducerSync8producerEPv+0x20>
        }
    }

    data->wait->signal();
    8000210c:	0104b503          	ld	a0,16(s1)
    80002110:	00004097          	auipc	ra,0x4
    80002114:	920080e7          	jalr	-1760(ra) # 80005a30 <_ZN9Semaphore6signalEv>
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
    80002160:	4347a783          	lw	a5,1076(a5) # 8000a590 <_ZL9threadEnd>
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
    80002184:	59c080e7          	jalr	1436(ra) # 8000571c <_Z4putcc>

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
    800021b0:	570080e7          	jalr	1392(ra) # 8000571c <_Z4putcc>
    800021b4:	fa9ff06f          	j	8000215c <_ZN12ConsumerSync8consumerEPv+0x2c>
            Thread::dispatch();
    800021b8:	00003097          	auipc	ra,0x3
    800021bc:	7d0080e7          	jalr	2000(ra) # 80005988 <_ZN6Thread8dispatchEv>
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
    800021dc:	8ac080e7          	jalr	-1876(ra) # 80005a84 <_ZN7Console4putcEc>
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
    800021fc:	838080e7          	jalr	-1992(ra) # 80005a30 <_ZN9Semaphore6signalEv>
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
    80002320:	4b0080e7          	jalr	1200(ra) # 800057cc <_Znwm>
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
    8000236c:	464080e7          	jalr	1124(ra) # 800057cc <_Znwm>
    80002370:	00050493          	mv	s1,a0
    80002374:	00000593          	li	a1,0
    80002378:	00003097          	auipc	ra,0x3
    8000237c:	654080e7          	jalr	1620(ra) # 800059cc <_ZN9SemaphoreC1Ei>
    80002380:	00008797          	auipc	a5,0x8
    80002384:	2097bc23          	sd	s1,536(a5) # 8000a598 <_ZL10waitForAll>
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
    800023e0:	3f0080e7          	jalr	1008(ra) # 800057cc <_Znwm>
    800023e4:	00050b13          	mv	s6,a0
    800023e8:	012c0c33          	add	s8,s8,s2
    800023ec:	003c1c13          	slli	s8,s8,0x3
    800023f0:	018a0c33          	add	s8,s4,s8
    ConsumerSync(thread_data* _td):Thread(), td(_td) {}
    800023f4:	00003097          	auipc	ra,0x3
    800023f8:	528080e7          	jalr	1320(ra) # 8000591c <_ZN6ThreadC1Ev>
    800023fc:	00006797          	auipc	a5,0x6
    80002400:	dfc78793          	addi	a5,a5,-516 # 800081f8 <_ZTV12ConsumerSync+0x10>
    80002404:	00fb3023          	sd	a5,0(s6)
    80002408:	038b3023          	sd	s8,32(s6)
    consumerThread->start();
    8000240c:	000b0513          	mv	a0,s6
    80002410:	00003097          	auipc	ra,0x3
    80002414:	544080e7          	jalr	1348(ra) # 80005954 <_ZN6Thread5startEv>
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
    8000244c:	50c080e7          	jalr	1292(ra) # 80005954 <_ZN6Thread5startEv>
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
    80002474:	12873703          	ld	a4,296(a4) # 8000a598 <_ZL10waitForAll>
    80002478:	00e7b823          	sd	a4,16(a5)
        if(i>0) {
    8000247c:	02905863          	blez	s1,800024ac <_Z29producerConsumer_CPP_Sync_APIv+0x28c>
            threads[i] = new ProducerSync(data+i);
    80002480:	02800513          	li	a0,40
    80002484:	00003097          	auipc	ra,0x3
    80002488:	348080e7          	jalr	840(ra) # 800057cc <_Znwm>
    8000248c:	00050c93          	mv	s9,a0
    80002490:	00149c13          	slli	s8,s1,0x1
    80002494:	009c0c33          	add	s8,s8,s1
    80002498:	003c1c13          	slli	s8,s8,0x3
    8000249c:	018a0c33          	add	s8,s4,s8
    ProducerSync(thread_data* _td):Thread(), td(_td) {}
    800024a0:	00003097          	auipc	ra,0x3
    800024a4:	47c080e7          	jalr	1148(ra) # 8000591c <_ZN6ThreadC1Ev>
    800024a8:	f79ff06f          	j	80002420 <_Z29producerConsumer_CPP_Sync_APIv+0x200>
            threads[i] = new ProducerKeyboard(data+i);
    800024ac:	02800513          	li	a0,40
    800024b0:	00003097          	auipc	ra,0x3
    800024b4:	31c080e7          	jalr	796(ra) # 800057cc <_Znwm>
    800024b8:	00050c93          	mv	s9,a0
    800024bc:	00149c13          	slli	s8,s1,0x1
    800024c0:	009c0c33          	add	s8,s8,s1
    800024c4:	003c1c13          	slli	s8,s8,0x3
    800024c8:	018a0c33          	add	s8,s4,s8
    ProducerKeyboard(thread_data* _td):Thread(), td(_td) {}
    800024cc:	00003097          	auipc	ra,0x3
    800024d0:	450080e7          	jalr	1104(ra) # 8000591c <_ZN6ThreadC1Ev>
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
    800024f8:	494080e7          	jalr	1172(ra) # 80005988 <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    800024fc:	00000493          	li	s1,0
    80002500:	0180006f          	j	80002518 <_Z29producerConsumer_CPP_Sync_APIv+0x2f8>
        waitForAll->wait();
    80002504:	00008517          	auipc	a0,0x8
    80002508:	09453503          	ld	a0,148(a0) # 8000a598 <_ZL10waitForAll>
    8000250c:	00003097          	auipc	ra,0x3
    80002510:	4f8080e7          	jalr	1272(ra) # 80005a04 <_ZN9Semaphore4waitEv>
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
    80002564:	03853503          	ld	a0,56(a0) # 8000a598 <_ZL10waitForAll>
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
    80002590:	290080e7          	jalr	656(ra) # 8000581c <_ZdlPv>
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
    800025dc:	244080e7          	jalr	580(ra) # 8000581c <_ZdlPv>
    800025e0:	00048513          	mv	a0,s1
    800025e4:	00009097          	auipc	ra,0x9
    800025e8:	124080e7          	jalr	292(ra) # 8000b708 <_Unwind_Resume>
    waitForAll = new Semaphore(0);
    800025ec:	00050913          	mv	s2,a0
    800025f0:	00048513          	mv	a0,s1
    800025f4:	00003097          	auipc	ra,0x3
    800025f8:	228080e7          	jalr	552(ra) # 8000581c <_ZdlPv>
    800025fc:	00090513          	mv	a0,s2
    80002600:	00009097          	auipc	ra,0x9
    80002604:	108080e7          	jalr	264(ra) # 8000b708 <_Unwind_Resume>
    consumerThread = new ConsumerSync(data+threadNum);
    80002608:	00050493          	mv	s1,a0
    8000260c:	000b0513          	mv	a0,s6
    80002610:	00003097          	auipc	ra,0x3
    80002614:	20c080e7          	jalr	524(ra) # 8000581c <_ZdlPv>
    80002618:	00048513          	mv	a0,s1
    8000261c:	00009097          	auipc	ra,0x9
    80002620:	0ec080e7          	jalr	236(ra) # 8000b708 <_Unwind_Resume>
            threads[i] = new ProducerSync(data+i);
    80002624:	00050493          	mv	s1,a0
    80002628:	000c8513          	mv	a0,s9
    8000262c:	00003097          	auipc	ra,0x3
    80002630:	1f0080e7          	jalr	496(ra) # 8000581c <_ZdlPv>
    80002634:	00048513          	mv	a0,s1
    80002638:	00009097          	auipc	ra,0x9
    8000263c:	0d0080e7          	jalr	208(ra) # 8000b708 <_Unwind_Resume>
            threads[i] = new ProducerKeyboard(data+i);
    80002640:	00050493          	mv	s1,a0
    80002644:	000c8513          	mv	a0,s9
    80002648:	00003097          	auipc	ra,0x3
    8000264c:	1d4080e7          	jalr	468(ra) # 8000581c <_ZdlPv>
    80002650:	00048513          	mv	a0,s1
    80002654:	00009097          	auipc	ra,0x9
    80002658:	0b4080e7          	jalr	180(ra) # 8000b708 <_Unwind_Resume>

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
    8000267c:	0cc080e7          	jalr	204(ra) # 80005744 <_ZN6ThreadD1Ev>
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
    800026b8:	090080e7          	jalr	144(ra) # 80005744 <_ZN6ThreadD1Ev>
    800026bc:	00048513          	mv	a0,s1
    800026c0:	00003097          	auipc	ra,0x3
    800026c4:	15c080e7          	jalr	348(ra) # 8000581c <_ZdlPv>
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
    800026fc:	04c080e7          	jalr	76(ra) # 80005744 <_ZN6ThreadD1Ev>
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
    80002738:	010080e7          	jalr	16(ra) # 80005744 <_ZN6ThreadD1Ev>
    8000273c:	00048513          	mv	a0,s1
    80002740:	00003097          	auipc	ra,0x3
    80002744:	0dc080e7          	jalr	220(ra) # 8000581c <_ZdlPv>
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
    8000277c:	fcc080e7          	jalr	-52(ra) # 80005744 <_ZN6ThreadD1Ev>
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
    800027b8:	f90080e7          	jalr	-112(ra) # 80005744 <_ZN6ThreadD1Ev>
    800027bc:	00048513          	mv	a0,s1
    800027c0:	00003097          	auipc	ra,0x3
    800027c4:	05c080e7          	jalr	92(ra) # 8000581c <_ZdlPv>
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
    80002884:	e70080e7          	jalr	-400(ra) # 800056f0 <_Z4getcv>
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
    800028c4:	d2c080e7          	jalr	-724(ra) # 800055ec <_Z15thread_dispatchv>
    800028c8:	fb9ff06f          	j	80002880 <_ZL16producerKeyboardPv+0x20>
        }
    }

    threadEnd = 1;
    800028cc:	00100793          	li	a5,1
    800028d0:	00008717          	auipc	a4,0x8
    800028d4:	ccf72823          	sw	a5,-816(a4) # 8000a5a0 <_ZL9threadEnd>
    data->buffer->put('!');
    800028d8:	02100593          	li	a1,33
    800028dc:	0084b503          	ld	a0,8(s1)
    800028e0:	fffff097          	auipc	ra,0xfffff
    800028e4:	90c080e7          	jalr	-1780(ra) # 800011ec <_ZN6Buffer3putEi>

    sem_signal(data->wait);
    800028e8:	0104b503          	ld	a0,16(s1)
    800028ec:	00003097          	auipc	ra,0x3
    800028f0:	db8080e7          	jalr	-584(ra) # 800056a4 <_Z10sem_signalP4_sem>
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
    80002930:	c747a783          	lw	a5,-908(a5) # 8000a5a0 <_ZL9threadEnd>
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
    80002970:	c80080e7          	jalr	-896(ra) # 800055ec <_Z15thread_dispatchv>
    80002974:	fb9ff06f          	j	8000292c <_ZL8producerPv+0x20>
        }
    }

    sem_signal(data->wait);
    80002978:	0104b503          	ld	a0,16(s1)
    8000297c:	00003097          	auipc	ra,0x3
    80002980:	d28080e7          	jalr	-728(ra) # 800056a4 <_Z10sem_signalP4_sem>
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
    800029c4:	be07a783          	lw	a5,-1056(a5) # 8000a5a0 <_ZL9threadEnd>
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
    800029e8:	d38080e7          	jalr	-712(ra) # 8000571c <_Z4putcc>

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
    80002a14:	d0c080e7          	jalr	-756(ra) # 8000571c <_Z4putcc>
    80002a18:	fa9ff06f          	j	800029c0 <_ZL8consumerPv+0x24>
            thread_dispatch();
    80002a1c:	00003097          	auipc	ra,0x3
    80002a20:	bd0080e7          	jalr	-1072(ra) # 800055ec <_Z15thread_dispatchv>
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
    80002a3c:	ce4080e7          	jalr	-796(ra) # 8000571c <_Z4putcc>
    while (data->buffer->getCnt() > 0) {
    80002a40:	00893503          	ld	a0,8(s2)
    80002a44:	fffff097          	auipc	ra,0xfffff
    80002a48:	8c4080e7          	jalr	-1852(ra) # 80001308 <_ZN6Buffer6getCntEv>
    80002a4c:	fca04ee3          	bgtz	a0,80002a28 <_ZL8consumerPv+0x8c>
    }

    sem_signal(data->wait);
    80002a50:	01093503          	ld	a0,16(s2)
    80002a54:	00003097          	auipc	ra,0x3
    80002a58:	c50080e7          	jalr	-944(ra) # 800056a4 <_Z10sem_signalP4_sem>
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
    80002b6c:	c64080e7          	jalr	-924(ra) # 800057cc <_Znwm>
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
    80002bb8:	9f450513          	addi	a0,a0,-1548 # 8000a5a8 <_ZL10waitForAll>
    80002bbc:	00003097          	auipc	ra,0x3
    80002bc0:	a54080e7          	jalr	-1452(ra) # 80005610 <_Z8sem_openPP4_semj>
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
    80002c14:	99873703          	ld	a4,-1640(a4) # 8000a5a8 <_ZL10waitForAll>
    80002c18:	00e7b823          	sd	a4,16(a5)
    thread_create(&consumerThread, consumer, data + threadNum);
    80002c1c:	00078613          	mv	a2,a5
    80002c20:	00000597          	auipc	a1,0x0
    80002c24:	d7c58593          	addi	a1,a1,-644 # 8000299c <_ZL8consumerPv>
    80002c28:	f9840513          	addi	a0,s0,-104
    80002c2c:	00003097          	auipc	ra,0x3
    80002c30:	914080e7          	jalr	-1772(ra) # 80005540 <_Z13thread_createPP7_threadPFvPvES2_>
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
    80002c58:	8ec080e7          	jalr	-1812(ra) # 80005540 <_Z13thread_createPP7_threadPFvPvES2_>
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
    80002c80:	92c73703          	ld	a4,-1748(a4) # 8000a5a8 <_ZL10waitForAll>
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
    80002ca8:	948080e7          	jalr	-1720(ra) # 800055ec <_Z15thread_dispatchv>
    for (int i = 0; i <= threadNum; i++) {
    80002cac:	00000493          	li	s1,0
    80002cb0:	0180006f          	j	80002cc8 <_Z22producerConsumer_C_APIv+0x250>
        sem_wait(waitForAll);
    80002cb4:	00008517          	auipc	a0,0x8
    80002cb8:	8f453503          	ld	a0,-1804(a0) # 8000a5a8 <_ZL10waitForAll>
    80002cbc:	00003097          	auipc	ra,0x3
    80002cc0:	9b8080e7          	jalr	-1608(ra) # 80005674 <_Z8sem_waitP4_sem>
    for (int i = 0; i <= threadNum; i++) {
    80002cc4:	0014849b          	addiw	s1,s1,1
    80002cc8:	fe9956e3          	bge	s2,s1,80002cb4 <_Z22producerConsumer_C_APIv+0x23c>
    sem_close(waitForAll);
    80002ccc:	00008517          	auipc	a0,0x8
    80002cd0:	8dc53503          	ld	a0,-1828(a0) # 8000a5a8 <_ZL10waitForAll>
    80002cd4:	00003097          	auipc	ra,0x3
    80002cd8:	970080e7          	jalr	-1680(ra) # 80005644 <_Z9sem_closeP4_sem>
    delete buffer;
    80002cdc:	000a0e63          	beqz	s4,80002cf8 <_Z22producerConsumer_C_APIv+0x280>
    80002ce0:	000a0513          	mv	a0,s4
    80002ce4:	ffffe097          	auipc	ra,0xffffe
    80002ce8:	6ac080e7          	jalr	1708(ra) # 80001390 <_ZN6BufferD1Ev>
    80002cec:	000a0513          	mv	a0,s4
    80002cf0:	00003097          	auipc	ra,0x3
    80002cf4:	b2c080e7          	jalr	-1236(ra) # 8000581c <_ZdlPv>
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
    80002d34:	aec080e7          	jalr	-1300(ra) # 8000581c <_ZdlPv>
    80002d38:	00048513          	mv	a0,s1
    80002d3c:	00009097          	auipc	ra,0x9
    80002d40:	9cc080e7          	jalr	-1588(ra) # 8000b708 <_Unwind_Resume>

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
    80002d64:	88c080e7          	jalr	-1908(ra) # 800055ec <_Z15thread_dispatchv>
    80002d68:	00100613          	li	a2,1
    80002d6c:	00000593          	li	a1,0
    80002d70:	00008517          	auipc	a0,0x8
    80002d74:	84050513          	addi	a0,a0,-1984 # 8000a5b0 <lockPrint>
    80002d78:	ffffe097          	auipc	ra,0xffffe
    80002d7c:	29c080e7          	jalr	668(ra) # 80001014 <copy_and_swap>
    80002d80:	fe0510e3          	bnez	a0,80002d60 <_Z11printStringPKc+0x1c>
    80002d84:	0100006f          	j	80002d94 <_Z11printStringPKc+0x50>
    while (*string != '\0')
    {
        putc(*string);
    80002d88:	00003097          	auipc	ra,0x3
    80002d8c:	994080e7          	jalr	-1644(ra) # 8000571c <_Z4putcc>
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
    80002da8:	80c50513          	addi	a0,a0,-2036 # 8000a5b0 <lockPrint>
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
    80002dfc:	00007517          	auipc	a0,0x7
    80002e00:	7b450513          	addi	a0,a0,1972 # 8000a5b0 <lockPrint>
    80002e04:	ffffe097          	auipc	ra,0xffffe
    80002e08:	210080e7          	jalr	528(ra) # 80001014 <copy_and_swap>
    80002e0c:	00050863          	beqz	a0,80002e1c <_Z9getStringPci+0x50>
    80002e10:	00002097          	auipc	ra,0x2
    80002e14:	7dc080e7          	jalr	2012(ra) # 800055ec <_Z15thread_dispatchv>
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
    80002e30:	8c4080e7          	jalr	-1852(ra) # 800056f0 <_Z4getcv>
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
    80002e70:	74450513          	addi	a0,a0,1860 # 8000a5b0 <lockPrint>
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
    80002f24:	6cc080e7          	jalr	1740(ra) # 800055ec <_Z15thread_dispatchv>
    80002f28:	00100613          	li	a2,1
    80002f2c:	00000593          	li	a1,0
    80002f30:	00007517          	auipc	a0,0x7
    80002f34:	68050513          	addi	a0,a0,1664 # 8000a5b0 <lockPrint>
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
    80002f74:	30070713          	addi	a4,a4,768 # 8000a270 <digits>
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
    80002fd0:	750080e7          	jalr	1872(ra) # 8000571c <_Z4putcc>
    while(--i >= 0)
    80002fd4:	fff4849b          	addiw	s1,s1,-1
    80002fd8:	fe04d4e3          	bgez	s1,80002fc0 <_Z8printIntiii+0xcc>

    UNLOCK();
    80002fdc:	00000613          	li	a2,0
    80002fe0:	00100593          	li	a1,1
    80002fe4:	00007517          	auipc	a0,0x7
    80002fe8:	5cc50513          	addi	a0,a0,1484 # 8000a5b0 <lockPrint>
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
    80003080:	570080e7          	jalr	1392(ra) # 800055ec <_Z15thread_dispatchv>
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
    80003104:	4ec080e7          	jalr	1260(ra) # 800055ec <_Z15thread_dispatchv>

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
    800031ac:	40f70823          	sb	a5,1040(a4) # 8000a5b8 <_ZL9finishedD>
    thread_dispatch();
    800031b0:	00002097          	auipc	ra,0x2
    800031b4:	43c080e7          	jalr	1084(ra) # 800055ec <_Z15thread_dispatchv>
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
    8000324c:	3a4080e7          	jalr	932(ra) # 800055ec <_Z15thread_dispatchv>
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
    8000332c:	28f708a3          	sb	a5,657(a4) # 8000a5b9 <_ZL9finishedC>
    thread_dispatch();
    80003330:	00002097          	auipc	ra,0x2
    80003334:	2bc080e7          	jalr	700(ra) # 800055ec <_Z15thread_dispatchv>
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
    80003384:	26c080e7          	jalr	620(ra) # 800055ec <_Z15thread_dispatchv>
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
    80003410:	1af70723          	sb	a5,430(a4) # 8000a5ba <_ZL9finishedB>
    thread_dispatch();
    80003414:	00002097          	auipc	ra,0x2
    80003418:	1d8080e7          	jalr	472(ra) # 800055ec <_Z15thread_dispatchv>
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
    80003468:	188080e7          	jalr	392(ra) # 800055ec <_Z15thread_dispatchv>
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
    800034e4:	0cf70da3          	sb	a5,219(a4) # 8000a5bb <_ZL9finishedA>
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
    80003524:	020080e7          	jalr	32(ra) # 80005540 <_Z13thread_createPP7_threadPFvPvES2_>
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
    8000354c:	ff8080e7          	jalr	-8(ra) # 80005540 <_Z13thread_createPP7_threadPFvPvES2_>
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
    80003574:	fd0080e7          	jalr	-48(ra) # 80005540 <_Z13thread_createPP7_threadPFvPvES2_>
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
    8000359c:	fa8080e7          	jalr	-88(ra) # 80005540 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadD created\n");
    800035a0:	00005517          	auipc	a0,0x5
    800035a4:	d5050513          	addi	a0,a0,-688 # 800082f0 <_ZTV12ConsumerSync+0x108>
    800035a8:	fffff097          	auipc	ra,0xfffff
    800035ac:	79c080e7          	jalr	1948(ra) # 80002d44 <_Z11printStringPKc>
    800035b0:	00c0006f          	j	800035bc <_Z16System_Mode_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    800035b4:	00002097          	auipc	ra,0x2
    800035b8:	038080e7          	jalr	56(ra) # 800055ec <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    800035bc:	00007797          	auipc	a5,0x7
    800035c0:	fff7c783          	lbu	a5,-1(a5) # 8000a5bb <_ZL9finishedA>
    800035c4:	fe0788e3          	beqz	a5,800035b4 <_Z16System_Mode_testv+0xb4>
    800035c8:	00007797          	auipc	a5,0x7
    800035cc:	ff27c783          	lbu	a5,-14(a5) # 8000a5ba <_ZL9finishedB>
    800035d0:	fe0782e3          	beqz	a5,800035b4 <_Z16System_Mode_testv+0xb4>
    800035d4:	00007797          	auipc	a5,0x7
    800035d8:	fe57c783          	lbu	a5,-27(a5) # 8000a5b9 <_ZL9finishedC>
    800035dc:	fc078ce3          	beqz	a5,800035b4 <_Z16System_Mode_testv+0xb4>
    800035e0:	00007797          	auipc	a5,0x7
    800035e4:	fd87c783          	lbu	a5,-40(a5) # 8000a5b8 <_ZL9finishedD>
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
    8000365c:	07c080e7          	jalr	124(ra) # 800056d4 <_Z10time_sleepm>
    while (--i > 0) {
    80003660:	fff4849b          	addiw	s1,s1,-1
    80003664:	fa904ee3          	bgtz	s1,80003620 <_ZL9sleepyRunPv+0x24>
    }
    finished[sleep_time/10-1] = true;
    80003668:	00a00793          	li	a5,10
    8000366c:	02f95933          	divu	s2,s2,a5
    80003670:	fff90913          	addi	s2,s2,-1
    80003674:	00007797          	auipc	a5,0x7
    80003678:	f4c78793          	addi	a5,a5,-180 # 8000a5c0 <_ZL8finished>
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
    800036f0:	e54080e7          	jalr	-428(ra) # 80005540 <_Z13thread_createPP7_threadPFvPvES2_>
    for (int i = 0; i < sleepy_thread_count; i++) {
    800036f4:	0014849b          	addiw	s1,s1,1
    800036f8:	fd1ff06f          	j	800036c8 <_Z12testSleepingv+0x28>
    }

    while (!(finished[0] && finished[1])) {}
    800036fc:	00007797          	auipc	a5,0x7
    80003700:	ec47c783          	lbu	a5,-316(a5) # 8000a5c0 <_ZL8finished>
    80003704:	fe078ce3          	beqz	a5,800036fc <_Z12testSleepingv+0x5c>
    80003708:	00007797          	auipc	a5,0x7
    8000370c:	eb97c783          	lbu	a5,-327(a5) # 8000a5c1 <_ZL8finished+0x1>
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
    80003794:	e5c080e7          	jalr	-420(ra) # 800055ec <_Z15thread_dispatchv>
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
    800037d0:	e20080e7          	jalr	-480(ra) # 800055ec <_Z15thread_dispatchv>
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
    8000384c:	d6f70ea3          	sb	a5,-643(a4) # 8000a5c5 <_ZL9finishedA>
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
    8000389c:	d54080e7          	jalr	-684(ra) # 800055ec <_Z15thread_dispatchv>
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
    80003918:	caf70823          	sb	a5,-848(a4) # 8000a5c4 <_ZL9finishedB>
    thread_dispatch();
    8000391c:	00002097          	auipc	ra,0x2
    80003920:	cd0080e7          	jalr	-816(ra) # 800055ec <_Z15thread_dispatchv>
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
    800039b8:	c38080e7          	jalr	-968(ra) # 800055ec <_Z15thread_dispatchv>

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
    80003a98:	b2f707a3          	sb	a5,-1233(a4) # 8000a5c3 <_ZL9finishedC>
    thread_dispatch();
    80003a9c:	00002097          	auipc	ra,0x2
    80003aa0:	b50080e7          	jalr	-1200(ra) # 800055ec <_Z15thread_dispatchv>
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
    80003b38:	ab8080e7          	jalr	-1352(ra) # 800055ec <_Z15thread_dispatchv>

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
    80003be0:	9ef70323          	sb	a5,-1562(a4) # 8000a5c2 <_ZL9finishedD>
    thread_dispatch();
    80003be4:	00002097          	auipc	ra,0x2
    80003be8:	a08080e7          	jalr	-1528(ra) # 800055ec <_Z15thread_dispatchv>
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
    80003c24:	bac080e7          	jalr	-1108(ra) # 800057cc <_Znwm>
    80003c28:	00050493          	mv	s1,a0
    WorkerA():Thread() {}
    80003c2c:	00002097          	auipc	ra,0x2
    80003c30:	cf0080e7          	jalr	-784(ra) # 8000591c <_ZN6ThreadC1Ev>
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
    80003c5c:	b74080e7          	jalr	-1164(ra) # 800057cc <_Znwm>
    80003c60:	00050493          	mv	s1,a0
    WorkerB():Thread() {}
    80003c64:	00002097          	auipc	ra,0x2
    80003c68:	cb8080e7          	jalr	-840(ra) # 8000591c <_ZN6ThreadC1Ev>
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
    80003c94:	b3c080e7          	jalr	-1220(ra) # 800057cc <_Znwm>
    80003c98:	00050493          	mv	s1,a0
    WorkerC():Thread() {}
    80003c9c:	00002097          	auipc	ra,0x2
    80003ca0:	c80080e7          	jalr	-896(ra) # 8000591c <_ZN6ThreadC1Ev>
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
    80003ccc:	b04080e7          	jalr	-1276(ra) # 800057cc <_Znwm>
    80003cd0:	00050493          	mv	s1,a0
    WorkerD():Thread() {}
    80003cd4:	00002097          	auipc	ra,0x2
    80003cd8:	c48080e7          	jalr	-952(ra) # 8000591c <_ZN6ThreadC1Ev>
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
    80003d1c:	c3c080e7          	jalr	-964(ra) # 80005954 <_ZN6Thread5startEv>
    for(int i=0; i<4; i++) {
    80003d20:	0014849b          	addiw	s1,s1,1
    80003d24:	fddff06f          	j	80003d00 <_Z20Threads_CPP_API_testv+0xfc>
    }

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        Thread::dispatch();
    80003d28:	00002097          	auipc	ra,0x2
    80003d2c:	c60080e7          	jalr	-928(ra) # 80005988 <_ZN6Thread8dispatchEv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80003d30:	00007797          	auipc	a5,0x7
    80003d34:	8957c783          	lbu	a5,-1899(a5) # 8000a5c5 <_ZL9finishedA>
    80003d38:	fe0788e3          	beqz	a5,80003d28 <_Z20Threads_CPP_API_testv+0x124>
    80003d3c:	00007797          	auipc	a5,0x7
    80003d40:	8887c783          	lbu	a5,-1912(a5) # 8000a5c4 <_ZL9finishedB>
    80003d44:	fe0782e3          	beqz	a5,80003d28 <_Z20Threads_CPP_API_testv+0x124>
    80003d48:	00007797          	auipc	a5,0x7
    80003d4c:	87b7c783          	lbu	a5,-1925(a5) # 8000a5c3 <_ZL9finishedC>
    80003d50:	fc078ce3          	beqz	a5,80003d28 <_Z20Threads_CPP_API_testv+0x124>
    80003d54:	00007797          	auipc	a5,0x7
    80003d58:	86e7c783          	lbu	a5,-1938(a5) # 8000a5c2 <_ZL9finishedD>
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
    80003d98:	a88080e7          	jalr	-1400(ra) # 8000581c <_ZdlPv>
    80003d9c:	00090513          	mv	a0,s2
    80003da0:	00008097          	auipc	ra,0x8
    80003da4:	968080e7          	jalr	-1688(ra) # 8000b708 <_Unwind_Resume>
    threads[1] = new WorkerB();
    80003da8:	00050913          	mv	s2,a0
    80003dac:	00048513          	mv	a0,s1
    80003db0:	00002097          	auipc	ra,0x2
    80003db4:	a6c080e7          	jalr	-1428(ra) # 8000581c <_ZdlPv>
    80003db8:	00090513          	mv	a0,s2
    80003dbc:	00008097          	auipc	ra,0x8
    80003dc0:	94c080e7          	jalr	-1716(ra) # 8000b708 <_Unwind_Resume>
    threads[2] = new WorkerC();
    80003dc4:	00050913          	mv	s2,a0
    80003dc8:	00048513          	mv	a0,s1
    80003dcc:	00002097          	auipc	ra,0x2
    80003dd0:	a50080e7          	jalr	-1456(ra) # 8000581c <_ZdlPv>
    80003dd4:	00090513          	mv	a0,s2
    80003dd8:	00008097          	auipc	ra,0x8
    80003ddc:	930080e7          	jalr	-1744(ra) # 8000b708 <_Unwind_Resume>
    threads[3] = new WorkerD();
    80003de0:	00050913          	mv	s2,a0
    80003de4:	00048513          	mv	a0,s1
    80003de8:	00002097          	auipc	ra,0x2
    80003dec:	a34080e7          	jalr	-1484(ra) # 8000581c <_ZdlPv>
    80003df0:	00090513          	mv	a0,s2
    80003df4:	00008097          	auipc	ra,0x8
    80003df8:	914080e7          	jalr	-1772(ra) # 8000b708 <_Unwind_Resume>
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
    80003e34:	914080e7          	jalr	-1772(ra) # 80005744 <_ZN6ThreadD1Ev>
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
    80003e70:	8d8080e7          	jalr	-1832(ra) # 80005744 <_ZN6ThreadD1Ev>
    80003e74:	00048513          	mv	a0,s1
    80003e78:	00002097          	auipc	ra,0x2
    80003e7c:	9a4080e7          	jalr	-1628(ra) # 8000581c <_ZdlPv>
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
    80003eb4:	894080e7          	jalr	-1900(ra) # 80005744 <_ZN6ThreadD1Ev>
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
    80003ef0:	858080e7          	jalr	-1960(ra) # 80005744 <_ZN6ThreadD1Ev>
    80003ef4:	00048513          	mv	a0,s1
    80003ef8:	00002097          	auipc	ra,0x2
    80003efc:	924080e7          	jalr	-1756(ra) # 8000581c <_ZdlPv>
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
    80003f34:	814080e7          	jalr	-2028(ra) # 80005744 <_ZN6ThreadD1Ev>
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
    80003f6c:	00001097          	auipc	ra,0x1
    80003f70:	7d8080e7          	jalr	2008(ra) # 80005744 <_ZN6ThreadD1Ev>
    80003f74:	00048513          	mv	a0,s1
    80003f78:	00002097          	auipc	ra,0x2
    80003f7c:	8a4080e7          	jalr	-1884(ra) # 8000581c <_ZdlPv>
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
    80003fb4:	794080e7          	jalr	1940(ra) # 80005744 <_ZN6ThreadD1Ev>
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
    80003ff0:	758080e7          	jalr	1880(ra) # 80005744 <_ZN6ThreadD1Ev>
    80003ff4:	00048513          	mv	a0,s1
    80003ff8:	00002097          	auipc	ra,0x2
    80003ffc:	824080e7          	jalr	-2012(ra) # 8000581c <_ZdlPv>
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
    80004130:	4c0080e7          	jalr	1216(ra) # 800055ec <_Z15thread_dispatchv>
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
    800041b4:	43c080e7          	jalr	1084(ra) # 800055ec <_Z15thread_dispatchv>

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
    8000425c:	36f70723          	sb	a5,878(a4) # 8000a5c6 <_ZL9finishedD>
    thread_dispatch();
    80004260:	00001097          	auipc	ra,0x1
    80004264:	38c080e7          	jalr	908(ra) # 800055ec <_Z15thread_dispatchv>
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
    800042fc:	2f4080e7          	jalr	756(ra) # 800055ec <_Z15thread_dispatchv>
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
    800043dc:	1ef707a3          	sb	a5,495(a4) # 8000a5c7 <_ZL9finishedC>
    thread_dispatch();
    800043e0:	00001097          	auipc	ra,0x1
    800043e4:	20c080e7          	jalr	524(ra) # 800055ec <_Z15thread_dispatchv>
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
    80004434:	1bc080e7          	jalr	444(ra) # 800055ec <_Z15thread_dispatchv>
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
    800044b0:	10f70e23          	sb	a5,284(a4) # 8000a5c8 <_ZL9finishedB>
    thread_dispatch();
    800044b4:	00001097          	auipc	ra,0x1
    800044b8:	138080e7          	jalr	312(ra) # 800055ec <_Z15thread_dispatchv>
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
    80004508:	0e8080e7          	jalr	232(ra) # 800055ec <_Z15thread_dispatchv>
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
    80004584:	04f704a3          	sb	a5,73(a4) # 8000a5c9 <_ZL9finishedA>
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
    800045c4:	f80080e7          	jalr	-128(ra) # 80005540 <_Z13thread_createPP7_threadPFvPvES2_>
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
    800045ec:	f58080e7          	jalr	-168(ra) # 80005540 <_Z13thread_createPP7_threadPFvPvES2_>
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
    80004614:	f30080e7          	jalr	-208(ra) # 80005540 <_Z13thread_createPP7_threadPFvPvES2_>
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
    8000463c:	f08080e7          	jalr	-248(ra) # 80005540 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadD created\n");
    80004640:	00004517          	auipc	a0,0x4
    80004644:	cb050513          	addi	a0,a0,-848 # 800082f0 <_ZTV12ConsumerSync+0x108>
    80004648:	ffffe097          	auipc	ra,0xffffe
    8000464c:	6fc080e7          	jalr	1788(ra) # 80002d44 <_Z11printStringPKc>
    80004650:	00c0006f          	j	8000465c <_Z18Threads_C_API_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    80004654:	00001097          	auipc	ra,0x1
    80004658:	f98080e7          	jalr	-104(ra) # 800055ec <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    8000465c:	00006797          	auipc	a5,0x6
    80004660:	f6d7c783          	lbu	a5,-147(a5) # 8000a5c9 <_ZL9finishedA>
    80004664:	fe0788e3          	beqz	a5,80004654 <_Z18Threads_C_API_testv+0xb4>
    80004668:	00006797          	auipc	a5,0x6
    8000466c:	f607c783          	lbu	a5,-160(a5) # 8000a5c8 <_ZL9finishedB>
    80004670:	fe0782e3          	beqz	a5,80004654 <_Z18Threads_C_API_testv+0xb4>
    80004674:	00006797          	auipc	a5,0x6
    80004678:	f537c783          	lbu	a5,-173(a5) # 8000a5c7 <_ZL9finishedC>
    8000467c:	fc078ce3          	beqz	a5,80004654 <_Z18Threads_C_API_testv+0xb4>
    80004680:	00006797          	auipc	a5,0x6
    80004684:	f467c783          	lbu	a5,-186(a5) # 8000a5c6 <_ZL9finishedD>
    80004688:	fc0786e3          	beqz	a5,80004654 <_Z18Threads_C_API_testv+0xb4>
    }

}
    8000468c:	02813083          	ld	ra,40(sp)
    80004690:	02013403          	ld	s0,32(sp)
    80004694:	03010113          	addi	sp,sp,48
    80004698:	00008067          	ret

000000008000469c <_Z8userMainv>:
#include "ConsumerProducer_CPP_API_test.hpp"
#include "System_Mode_test.hpp"

#endif

void userMain() {
    8000469c:	fe010113          	addi	sp,sp,-32
    800046a0:	00113c23          	sd	ra,24(sp)
    800046a4:	00813823          	sd	s0,16(sp)
    800046a8:	00913423          	sd	s1,8(sp)
    800046ac:	02010413          	addi	s0,sp,32
    printString("Unesite broj testa? [1-7]\n");
    800046b0:	00004517          	auipc	a0,0x4
    800046b4:	d0850513          	addi	a0,a0,-760 # 800083b8 <_ZTV7WorkerD+0x28>
    800046b8:	ffffe097          	auipc	ra,0xffffe
    800046bc:	68c080e7          	jalr	1676(ra) # 80002d44 <_Z11printStringPKc>
    int test = getc() - '0';
    800046c0:	00001097          	auipc	ra,0x1
    800046c4:	030080e7          	jalr	48(ra) # 800056f0 <_Z4getcv>
    800046c8:	fd05049b          	addiw	s1,a0,-48
    getc(); // Enter posle broja
    800046cc:	00001097          	auipc	ra,0x1
    800046d0:	024080e7          	jalr	36(ra) # 800056f0 <_Z4getcv>
            printString("Nije navedeno da je zadatak 4 implementiran\n");
            return;
        }
    }

    switch (test) {
    800046d4:	00700793          	li	a5,7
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
#endif
            break;
        default:
            printString("Niste uneli odgovarajuci broj za test\n");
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
            break;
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
    80004818:	21c080e7          	jalr	540(ra) # 80005a30 <_ZN9Semaphore6signalEv>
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
    80004858:	a0c7b783          	ld	a5,-1524(a5) # 8000a260 <HEAP_START_ADDR>
    8000485c:	03f78793          	addi	a5,a5,63
    80004860:	fc07f713          	andi	a4,a5,-64
        size_t memEnd = (size_t)HEAP_END_ADDR-((size_t)HEAP_END_ADDR % MEM_BLOCK_SIZE);
    80004864:	00006797          	auipc	a5,0x6
    80004868:	9f47b783          	ld	a5,-1548(a5) # 8000a258 <HEAP_END_ADDR>
    8000486c:	fc07f793          	andi	a5,a5,-64
        head = (Chunk*)memStart;
    80004870:	00006697          	auipc	a3,0x6
    80004874:	d8068693          	addi	a3,a3,-640 # 8000a5f0 <_ZN11MemoryAlloc4headE>
    80004878:	00e6b023          	sd	a4,0(a3)
        head->next = nullptr;
    8000487c:	00073023          	sd	zero,0(a4)
        head->size = ((char*)memEnd - (char*)memStart);
    80004880:	0006b683          	ld	a3,0(a3)
    80004884:	40e787b3          	sub	a5,a5,a4
    80004888:	00f6b423          	sd	a5,8(a3)

        freeMemory = head->size;
    8000488c:	00006717          	auipc	a4,0x6
    80004890:	d4f73e23          	sd	a5,-676(a4) # 8000a5e8 <_ZN11MemoryAlloc10freeMemoryE>
        largestFreeBlock = head->size;
    80004894:	00006717          	auipc	a4,0x6
    80004898:	d4f73623          	sd	a5,-692(a4) # 8000a5e0 <_ZN11MemoryAlloc16largestFreeBlockE>
    MemoryAlloc::initMem();

    // prva nit ustvari sluzi da mi obmota kontrolni tok ovog main-a
    TCB* mainThread = TCB::createThread(nullptr, nullptr, nullptr);
    8000489c:	00000613          	li	a2,0
    800048a0:	00000593          	li	a1,0
    800048a4:	00000513          	li	a0,0
    800048a8:	00001097          	auipc	ra,0x1
    800048ac:	2e0080e7          	jalr	736(ra) # 80005b88 <_ZN3TCB12createThreadEPFvPvES0_Pm>
    TCB::running = mainThread;
    800048b0:	00006797          	auipc	a5,0x6
    800048b4:	d4a7b823          	sd	a0,-688(a5) # 8000a600 <_ZN3TCB7runningE>

    // semafor kojim sinhronizujemo zavrsetak userMain-a
    Semaphore* userMainSem = new Semaphore(0);
    800048b8:	01000513          	li	a0,16
    800048bc:	00001097          	auipc	ra,0x1
    800048c0:	f10080e7          	jalr	-240(ra) # 800057cc <_Znwm>
    800048c4:	00050493          	mv	s1,a0
    800048c8:	00000593          	li	a1,0
    800048cc:	00001097          	auipc	ra,0x1
    800048d0:	100080e7          	jalr	256(ra) # 800059cc <_ZN9SemaphoreC1Ei>
    Thread userThread(userMainWrapper, userMainSem);
    800048d4:	00048613          	mv	a2,s1
    800048d8:	00000597          	auipc	a1,0x0
    800048dc:	f1858593          	addi	a1,a1,-232 # 800047f0 <_Z15userMainWrapperPv>
    800048e0:	fc040513          	addi	a0,s0,-64
    800048e4:	00001097          	auipc	ra,0x1
    800048e8:	008080e7          	jalr	8(ra) # 800058ec <_ZN6ThreadC1EPFvPvES0_>
    userThread.start();
    800048ec:	fc040513          	addi	a0,s0,-64
    800048f0:	00001097          	auipc	ra,0x1
    800048f4:	064080e7          	jalr	100(ra) # 80005954 <_ZN6Thread5startEv>

    userMainSem->wait();
    800048f8:	00048513          	mv	a0,s1
    800048fc:	00001097          	auipc	ra,0x1
    80004900:	108080e7          	jalr	264(ra) # 80005a04 <_ZN9Semaphore4waitEv>
    80004904:	03c0006f          	j	80004940 <main+0x110>
    Semaphore* userMainSem = new Semaphore(0);
    80004908:	00050913          	mv	s2,a0
    8000490c:	00048513          	mv	a0,s1
    80004910:	00001097          	auipc	ra,0x1
    80004914:	f0c080e7          	jalr	-244(ra) # 8000581c <_ZdlPv>
    80004918:	00090513          	mv	a0,s2
    8000491c:	00007097          	auipc	ra,0x7
    80004920:	dec080e7          	jalr	-532(ra) # 8000b708 <_Unwind_Resume>
    Thread userThread(userMainWrapper, userMainSem);
    80004924:	00050493          	mv	s1,a0
    80004928:	fc040513          	addi	a0,s0,-64
    8000492c:	00001097          	auipc	ra,0x1
    80004930:	e18080e7          	jalr	-488(ra) # 80005744 <_ZN6ThreadD1Ev>
    80004934:	00048513          	mv	a0,s1
    80004938:	00007097          	auipc	ra,0x7
    8000493c:	dd0080e7          	jalr	-560(ra) # 8000b708 <_Unwind_Resume>
    80004940:	fc040513          	addi	a0,s0,-64
    80004944:	00001097          	auipc	ra,0x1
    80004948:	e00080e7          	jalr	-512(ra) # 80005744 <_ZN6ThreadD1Ev>

    return 0;
}
    8000494c:	00000513          	li	a0,0
    80004950:	03813083          	ld	ra,56(sp)
    80004954:	03013403          	ld	s0,48(sp)
    80004958:	02813483          	ld	s1,40(sp)
    8000495c:	02013903          	ld	s2,32(sp)
    80004960:	04010113          	addi	sp,sp,64
    80004964:	00008067          	ret

0000000080004968 <_ZN11MemoryAllocC1Ev>:

MemoryAlloc::Chunk *MemoryAlloc::head = nullptr;
size_t MemoryAlloc::freeMemory = 0;
size_t MemoryAlloc::largestFreeBlock = 0;

MemoryAlloc::MemoryAlloc() {}
    80004968:	ff010113          	addi	sp,sp,-16
    8000496c:	00813423          	sd	s0,8(sp)
    80004970:	01010413          	addi	s0,sp,16
    80004974:	00813403          	ld	s0,8(sp)
    80004978:	01010113          	addi	sp,sp,16
    8000497c:	00008067          	ret

0000000080004980 <_ZN11MemoryAlloc11getInstanceEv>:

MemoryAlloc &MemoryAlloc::getInstance() {
    80004980:	ff010113          	addi	sp,sp,-16
    80004984:	00813423          	sd	s0,8(sp)
    80004988:	01010413          	addi	s0,sp,16
    static MemoryAlloc instance;
    8000498c:	00006797          	auipc	a5,0x6
    80004990:	c447c783          	lbu	a5,-956(a5) # 8000a5d0 <_ZGVZN11MemoryAlloc11getInstanceEvE8instance>
    80004994:	00079863          	bnez	a5,800049a4 <_ZN11MemoryAlloc11getInstanceEv+0x24>
    80004998:	00100793          	li	a5,1
    8000499c:	00006717          	auipc	a4,0x6
    800049a0:	c2f70a23          	sb	a5,-972(a4) # 8000a5d0 <_ZGVZN11MemoryAlloc11getInstanceEvE8instance>
    return instance;
}
    800049a4:	00006517          	auipc	a0,0x6
    800049a8:	c3450513          	addi	a0,a0,-972 # 8000a5d8 <_ZZN11MemoryAlloc11getInstanceEvE8instance>
    800049ac:	00813403          	ld	s0,8(sp)
    800049b0:	01010113          	addi	sp,sp,16
    800049b4:	00008067          	ret

00000000800049b8 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>:
    }
    freeMemory -= curr->size + MEM_BLOCK_SIZE;
    updateLargest();
    return (char*)curr + MEM_BLOCK_SIZE;
}
void MemoryAlloc::tryToJoin(Chunk *curr) {
    800049b8:	ff010113          	addi	sp,sp,-16
    800049bc:	00813423          	sd	s0,8(sp)
    800049c0:	01010413          	addi	s0,sp,16
    800049c4:	01c0006f          	j	800049e0 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x28>
    while (curr && curr->next &&
           (char*)curr + MEM_BLOCK_SIZE + curr->size == (char*)curr->next) {
        curr->size += MEM_BLOCK_SIZE + curr->next->size;
    800049c8:	00873683          	ld	a3,8(a4)
    800049cc:	00d787b3          	add	a5,a5,a3
    800049d0:	04078793          	addi	a5,a5,64
    800049d4:	00f53423          	sd	a5,8(a0)
        curr->next = curr->next->next;
    800049d8:	00073783          	ld	a5,0(a4)
    800049dc:	00f53023          	sd	a5,0(a0)
    while (curr && curr->next &&
    800049e0:	00050e63          	beqz	a0,800049fc <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x44>
    800049e4:	00053703          	ld	a4,0(a0)
    800049e8:	00070a63          	beqz	a4,800049fc <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x44>
           (char*)curr + MEM_BLOCK_SIZE + curr->size == (char*)curr->next) {
    800049ec:	00853783          	ld	a5,8(a0)
    800049f0:	04078693          	addi	a3,a5,64
    800049f4:	00d506b3          	add	a3,a0,a3
    while (curr && curr->next &&
    800049f8:	fcd708e3          	beq	a4,a3,800049c8 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x10>
    }
}
    800049fc:	00813403          	ld	s0,8(sp)
    80004a00:	01010113          	addi	sp,sp,16
    80004a04:	00008067          	ret

0000000080004a08 <_ZN11MemoryAlloc13updateLargestEv>:
        tryToJoin(curr);
    }
    updateLargest();
    return 0;
}
void MemoryAlloc::updateLargest() {
    80004a08:	ff010113          	addi	sp,sp,-16
    80004a0c:	00813423          	sd	s0,8(sp)
    80004a10:	01010413          	addi	s0,sp,16
    size_t largest = 0;
    for (Chunk *curr = head; curr != nullptr; curr = curr->next) {
    80004a14:	00006797          	auipc	a5,0x6
    80004a18:	bdc7b783          	ld	a5,-1060(a5) # 8000a5f0 <_ZN11MemoryAlloc4headE>
    size_t largest = 0;
    80004a1c:	00000693          	li	a3,0
    80004a20:	0080006f          	j	80004a28 <_ZN11MemoryAlloc13updateLargestEv+0x20>
    for (Chunk *curr = head; curr != nullptr; curr = curr->next) {
    80004a24:	0007b783          	ld	a5,0(a5)
    80004a28:	00078a63          	beqz	a5,80004a3c <_ZN11MemoryAlloc13updateLargestEv+0x34>
        if (curr->size > largest)
    80004a2c:	0087b703          	ld	a4,8(a5)
    80004a30:	fee6fae3          	bgeu	a3,a4,80004a24 <_ZN11MemoryAlloc13updateLargestEv+0x1c>
            largest = curr->size;
    80004a34:	00070693          	mv	a3,a4
    80004a38:	fedff06f          	j	80004a24 <_ZN11MemoryAlloc13updateLargestEv+0x1c>
    }
    largestFreeBlock = largest;
    80004a3c:	00006797          	auipc	a5,0x6
    80004a40:	bad7b223          	sd	a3,-1116(a5) # 8000a5e0 <_ZN11MemoryAlloc16largestFreeBlockE>
}
    80004a44:	00813403          	ld	s0,8(sp)
    80004a48:	01010113          	addi	sp,sp,16
    80004a4c:	00008067          	ret

0000000080004a50 <_ZN11MemoryAlloc9mem_allocEm>:
void* MemoryAlloc::mem_alloc(size_t size) {
    80004a50:	fe010113          	addi	sp,sp,-32
    80004a54:	00113c23          	sd	ra,24(sp)
    80004a58:	00813823          	sd	s0,16(sp)
    80004a5c:	00913423          	sd	s1,8(sp)
    80004a60:	02010413          	addi	s0,sp,32
    if (size == 0 || !head) return nullptr;
    80004a64:	0c058863          	beqz	a1,80004b34 <_ZN11MemoryAlloc9mem_allocEm+0xe4>
    80004a68:	00006497          	auipc	s1,0x6
    80004a6c:	b884b483          	ld	s1,-1144(s1) # 8000a5f0 <_ZN11MemoryAlloc4headE>
    80004a70:	08048063          	beqz	s1,80004af0 <_ZN11MemoryAlloc9mem_allocEm+0xa0>
    size = size * MEM_BLOCK_SIZE;
    80004a74:	00659593          	slli	a1,a1,0x6
    Chunk* prev = nullptr;
    80004a78:	00000713          	li	a4,0
    while (curr && curr->size < size) {
    80004a7c:	00048c63          	beqz	s1,80004a94 <_ZN11MemoryAlloc9mem_allocEm+0x44>
    80004a80:	0084b783          	ld	a5,8(s1)
    80004a84:	00b7f863          	bgeu	a5,a1,80004a94 <_ZN11MemoryAlloc9mem_allocEm+0x44>
        prev = curr;
    80004a88:	00048713          	mv	a4,s1
        curr = curr->next;
    80004a8c:	0004b483          	ld	s1,0(s1)
    while (curr && curr->size < size) {
    80004a90:	fedff06f          	j	80004a7c <_ZN11MemoryAlloc9mem_allocEm+0x2c>
    if (!curr) return nullptr; 
    80004a94:	04048e63          	beqz	s1,80004af0 <_ZN11MemoryAlloc9mem_allocEm+0xa0>
    if (curr->size >= size + MEM_BLOCK_SIZE) {
    80004a98:	0084b783          	ld	a5,8(s1)
    80004a9c:	04058693          	addi	a3,a1,64
    80004aa0:	06d7ea63          	bltu	a5,a3,80004b14 <_ZN11MemoryAlloc9mem_allocEm+0xc4>
        Chunk* newChunk = (Chunk*)((char*)curr + MEM_BLOCK_SIZE + size);
    80004aa4:	00d486b3          	add	a3,s1,a3
        newChunk->size = curr->size - size - MEM_BLOCK_SIZE;
    80004aa8:	40b787b3          	sub	a5,a5,a1
    80004aac:	fc078793          	addi	a5,a5,-64
    80004ab0:	00f6b423          	sd	a5,8(a3)
        newChunk->next = curr->next;
    80004ab4:	0004b783          	ld	a5,0(s1)
    80004ab8:	00f6b023          	sd	a5,0(a3)
        curr->size = size;
    80004abc:	00b4b423          	sd	a1,8(s1)
        if (prev) prev->next = newChunk;
    80004ac0:	04070463          	beqz	a4,80004b08 <_ZN11MemoryAlloc9mem_allocEm+0xb8>
    80004ac4:	00d73023          	sd	a3,0(a4)
    freeMemory -= curr->size + MEM_BLOCK_SIZE;
    80004ac8:	0084b683          	ld	a3,8(s1)
    80004acc:	00006717          	auipc	a4,0x6
    80004ad0:	b1c70713          	addi	a4,a4,-1252 # 8000a5e8 <_ZN11MemoryAlloc10freeMemoryE>
    80004ad4:	00073783          	ld	a5,0(a4)
    80004ad8:	40d787b3          	sub	a5,a5,a3
    80004adc:	fc078793          	addi	a5,a5,-64
    80004ae0:	00f73023          	sd	a5,0(a4)
    updateLargest();
    80004ae4:	00000097          	auipc	ra,0x0
    80004ae8:	f24080e7          	jalr	-220(ra) # 80004a08 <_ZN11MemoryAlloc13updateLargestEv>
    return (char*)curr + MEM_BLOCK_SIZE;
    80004aec:	04048493          	addi	s1,s1,64
}
    80004af0:	00048513          	mv	a0,s1
    80004af4:	01813083          	ld	ra,24(sp)
    80004af8:	01013403          	ld	s0,16(sp)
    80004afc:	00813483          	ld	s1,8(sp)
    80004b00:	02010113          	addi	sp,sp,32
    80004b04:	00008067          	ret
        else head = newChunk;
    80004b08:	00006797          	auipc	a5,0x6
    80004b0c:	aed7b423          	sd	a3,-1304(a5) # 8000a5f0 <_ZN11MemoryAlloc4headE>
    80004b10:	fb9ff06f          	j	80004ac8 <_ZN11MemoryAlloc9mem_allocEm+0x78>
        if (prev) prev->next = curr->next;
    80004b14:	00070863          	beqz	a4,80004b24 <_ZN11MemoryAlloc9mem_allocEm+0xd4>
    80004b18:	0004b783          	ld	a5,0(s1)
    80004b1c:	00f73023          	sd	a5,0(a4)
    80004b20:	fa9ff06f          	j	80004ac8 <_ZN11MemoryAlloc9mem_allocEm+0x78>
        else head = curr->next;
    80004b24:	0004b783          	ld	a5,0(s1)
    80004b28:	00006717          	auipc	a4,0x6
    80004b2c:	acf73423          	sd	a5,-1336(a4) # 8000a5f0 <_ZN11MemoryAlloc4headE>
    80004b30:	f99ff06f          	j	80004ac8 <_ZN11MemoryAlloc9mem_allocEm+0x78>
    if (size == 0 || !head) return nullptr;
    80004b34:	00000493          	li	s1,0
    80004b38:	fb9ff06f          	j	80004af0 <_ZN11MemoryAlloc9mem_allocEm+0xa0>

0000000080004b3c <_ZN11MemoryAlloc8mem_freeEPv>:
    if (mem == nullptr || (char*)mem < HEAP_START_ADDR || (char*)mem >= HEAP_END_ADDR)
    80004b3c:	0c050a63          	beqz	a0,80004c10 <_ZN11MemoryAlloc8mem_freeEPv+0xd4>
    80004b40:	00005797          	auipc	a5,0x5
    80004b44:	7207b783          	ld	a5,1824(a5) # 8000a260 <HEAP_START_ADDR>
    80004b48:	0cf56863          	bltu	a0,a5,80004c18 <_ZN11MemoryAlloc8mem_freeEPv+0xdc>
    80004b4c:	00005797          	auipc	a5,0x5
    80004b50:	70c7b783          	ld	a5,1804(a5) # 8000a258 <HEAP_END_ADDR>
    80004b54:	0cf57663          	bgeu	a0,a5,80004c20 <_ZN11MemoryAlloc8mem_freeEPv+0xe4>
int MemoryAlloc::mem_free(void *mem) {
    80004b58:	fe010113          	addi	sp,sp,-32
    80004b5c:	00113c23          	sd	ra,24(sp)
    80004b60:	00813823          	sd	s0,16(sp)
    80004b64:	00913423          	sd	s1,8(sp)
    80004b68:	02010413          	addi	s0,sp,32
    Chunk *blk = (Chunk*)((char*)mem - MEM_BLOCK_SIZE);
    80004b6c:	fc050493          	addi	s1,a0,-64
    if (!head || blk < head) {
    80004b70:	00006797          	auipc	a5,0x6
    80004b74:	a807b783          	ld	a5,-1408(a5) # 8000a5f0 <_ZN11MemoryAlloc4headE>
    80004b78:	00078463          	beqz	a5,80004b80 <_ZN11MemoryAlloc8mem_freeEPv+0x44>
    80004b7c:	06f4fc63          	bgeu	s1,a5,80004bf4 <_ZN11MemoryAlloc8mem_freeEPv+0xb8>
        blk->next = head;
    80004b80:	fcf53023          	sd	a5,-64(a0)
        head = blk;
    80004b84:	00006797          	auipc	a5,0x6
    80004b88:	a697b623          	sd	s1,-1428(a5) # 8000a5f0 <_ZN11MemoryAlloc4headE>
    freeMemory += blk->size + MEM_BLOCK_SIZE;
    80004b8c:	fc853783          	ld	a5,-56(a0)
    80004b90:	00006717          	auipc	a4,0x6
    80004b94:	a5870713          	addi	a4,a4,-1448 # 8000a5e8 <_ZN11MemoryAlloc10freeMemoryE>
    80004b98:	00073683          	ld	a3,0(a4)
    80004b9c:	00d787b3          	add	a5,a5,a3
    80004ba0:	04078793          	addi	a5,a5,64
    80004ba4:	00f73023          	sd	a5,0(a4)
    tryToJoin(blk);
    80004ba8:	00048513          	mv	a0,s1
    80004bac:	00000097          	auipc	ra,0x0
    80004bb0:	e0c080e7          	jalr	-500(ra) # 800049b8 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>
    if (blk != head) {
    80004bb4:	00006797          	auipc	a5,0x6
    80004bb8:	a3c7b783          	ld	a5,-1476(a5) # 8000a5f0 <_ZN11MemoryAlloc4headE>
    80004bbc:	00978c63          	beq	a5,s1,80004bd4 <_ZN11MemoryAlloc8mem_freeEPv+0x98>
        while (curr->next != blk) curr = curr->next;
    80004bc0:	00078513          	mv	a0,a5
    80004bc4:	0007b783          	ld	a5,0(a5)
    80004bc8:	fe979ce3          	bne	a5,s1,80004bc0 <_ZN11MemoryAlloc8mem_freeEPv+0x84>
        tryToJoin(curr);
    80004bcc:	00000097          	auipc	ra,0x0
    80004bd0:	dec080e7          	jalr	-532(ra) # 800049b8 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>
    updateLargest();
    80004bd4:	00000097          	auipc	ra,0x0
    80004bd8:	e34080e7          	jalr	-460(ra) # 80004a08 <_ZN11MemoryAlloc13updateLargestEv>
    return 0;
    80004bdc:	00000513          	li	a0,0
}
    80004be0:	01813083          	ld	ra,24(sp)
    80004be4:	01013403          	ld	s0,16(sp)
    80004be8:	00813483          	ld	s1,8(sp)
    80004bec:	02010113          	addi	sp,sp,32
    80004bf0:	00008067          	ret
        while (curr->next && curr->next < blk) {
    80004bf4:	00078713          	mv	a4,a5
    80004bf8:	0007b783          	ld	a5,0(a5)
    80004bfc:	00078463          	beqz	a5,80004c04 <_ZN11MemoryAlloc8mem_freeEPv+0xc8>
    80004c00:	fe97eae3          	bltu	a5,s1,80004bf4 <_ZN11MemoryAlloc8mem_freeEPv+0xb8>
        blk->next = curr->next;
    80004c04:	fcf53023          	sd	a5,-64(a0)
        curr->next = blk;
    80004c08:	00973023          	sd	s1,0(a4)
    80004c0c:	f81ff06f          	j	80004b8c <_ZN11MemoryAlloc8mem_freeEPv+0x50>
        return -1;
    80004c10:	fff00513          	li	a0,-1
    80004c14:	00008067          	ret
    80004c18:	fff00513          	li	a0,-1
    80004c1c:	00008067          	ret
    80004c20:	fff00513          	li	a0,-1
}
    80004c24:	00008067          	ret

0000000080004c28 <_ZN11MemoryAlloc18mem_get_free_spaceEv>:

size_t MemoryAlloc::mem_get_free_space() {
    80004c28:	ff010113          	addi	sp,sp,-16
    80004c2c:	00813423          	sd	s0,8(sp)
    80004c30:	01010413          	addi	s0,sp,16
    return freeMemory;
}
    80004c34:	00006517          	auipc	a0,0x6
    80004c38:	9b453503          	ld	a0,-1612(a0) # 8000a5e8 <_ZN11MemoryAlloc10freeMemoryE>
    80004c3c:	00813403          	ld	s0,8(sp)
    80004c40:	01010113          	addi	sp,sp,16
    80004c44:	00008067          	ret

0000000080004c48 <_ZN11MemoryAlloc26mem_get_largest_free_blockEv>:

size_t MemoryAlloc::mem_get_largest_free_block() {
    80004c48:	ff010113          	addi	sp,sp,-16
    80004c4c:	00813423          	sd	s0,8(sp)
    80004c50:	01010413          	addi	s0,sp,16
    return largestFreeBlock;
}
    80004c54:	00006517          	auipc	a0,0x6
    80004c58:	98c53503          	ld	a0,-1652(a0) # 8000a5e0 <_ZN11MemoryAlloc16largestFreeBlockE>
    80004c5c:	00813403          	ld	s0,8(sp)
    80004c60:	01010113          	addi	sp,sp,16
    80004c64:	00008067          	ret

0000000080004c68 <_Z12_printStringPKc>:
#include "../h/print.hpp"
#include "../h/riscv.hpp"
#include "../lib/console.h"

void _printString(char const *string)
{
    80004c68:	fe010113          	addi	sp,sp,-32
    80004c6c:	00113c23          	sd	ra,24(sp)
    80004c70:	00813823          	sd	s0,16(sp)
    80004c74:	00913423          	sd	s1,8(sp)
    80004c78:	02010413          	addi	s0,sp,32
    80004c7c:	00050493          	mv	s1,a0
    80004c80:	0100006f          	j	80004c90 <_Z12_printStringPKc+0x28>
    while (*string != '\0')
    {
        __putc(*string);
    80004c84:	00003097          	auipc	ra,0x3
    80004c88:	108080e7          	jalr	264(ra) # 80007d8c <__putc>
        string++;
    80004c8c:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    80004c90:	0004c503          	lbu	a0,0(s1)
    80004c94:	fe0518e3          	bnez	a0,80004c84 <_Z12_printStringPKc+0x1c>
    }
}
    80004c98:	01813083          	ld	ra,24(sp)
    80004c9c:	01013403          	ld	s0,16(sp)
    80004ca0:	00813483          	ld	s1,8(sp)
    80004ca4:	02010113          	addi	sp,sp,32
    80004ca8:	00008067          	ret

0000000080004cac <_Z13_printIntegermi>:

void _printInteger(uint64 integer, int base)
{
    80004cac:	fd010113          	addi	sp,sp,-48
    80004cb0:	02113423          	sd	ra,40(sp)
    80004cb4:	02813023          	sd	s0,32(sp)
    80004cb8:	00913c23          	sd	s1,24(sp)
    80004cbc:	03010413          	addi	s0,sp,48
    {
        neg = 1;
        x = -integer;
    } else
    {
        x = integer;
    80004cc0:	0005051b          	sext.w	a0,a0
    }

    i = 0;
    80004cc4:	00000493          	li	s1,0
    do
    {
        buf[i++] = digits[x % base];
    80004cc8:	0005871b          	sext.w	a4,a1
    80004ccc:	02b576bb          	remuw	a3,a0,a1
    80004cd0:	02069613          	slli	a2,a3,0x20
    80004cd4:	02065613          	srli	a2,a2,0x20
    80004cd8:	00004697          	auipc	a3,0x4
    80004cdc:	95868693          	addi	a3,a3,-1704 # 80008630 <_ZZ13_printIntegermiE6digits>
    80004ce0:	00c686b3          	add	a3,a3,a2
    80004ce4:	0006c683          	lbu	a3,0(a3)
    80004ce8:	fe040613          	addi	a2,s0,-32
    80004cec:	009607b3          	add	a5,a2,s1
    80004cf0:	0014849b          	addiw	s1,s1,1
    80004cf4:	fed78823          	sb	a3,-16(a5)
    } while ((x /= base) != 0);
    80004cf8:	0005069b          	sext.w	a3,a0
    80004cfc:	02b5553b          	divuw	a0,a0,a1
    80004d00:	fce6f4e3          	bgeu	a3,a4,80004cc8 <_Z13_printIntegermi+0x1c>
    80004d04:	0180006f          	j	80004d1c <_Z13_printIntegermi+0x70>
    if (neg)
        buf[i++] = '-';

    while (--i >= 0) { __putc(buf[i]); }
    80004d08:	fe040793          	addi	a5,s0,-32
    80004d0c:	009787b3          	add	a5,a5,s1
    80004d10:	ff07c503          	lbu	a0,-16(a5)
    80004d14:	00003097          	auipc	ra,0x3
    80004d18:	078080e7          	jalr	120(ra) # 80007d8c <__putc>
    80004d1c:	fff4849b          	addiw	s1,s1,-1
    80004d20:	fe04d4e3          	bgez	s1,80004d08 <_Z13_printIntegermi+0x5c>
    80004d24:	02813083          	ld	ra,40(sp)
    80004d28:	02013403          	ld	s0,32(sp)
    80004d2c:	01813483          	ld	s1,24(sp)
    80004d30:	03010113          	addi	sp,sp,48
    80004d34:	00008067          	ret

0000000080004d38 <_ZN5Riscv10popSppSpieEv>:
#include "../h/MemoryAlloc.hpp"
#include "../h/print.hpp"
#include "../h/Semaphore.hpp"

void Riscv::popSppSpie()
{
    80004d38:	ff010113          	addi	sp,sp,-16
    80004d3c:	00813423          	sd	s0,8(sp)
    80004d40:	01010413          	addi	s0,sp,16
    asm volatile ("csrs sstatus, %[mask]" : : [mask] "r"(mask));
}

inline void Riscv::mc_sstatus(uint64 mask)
{
    asm volatile ("csrc sstatus, %[mask]" : : [mask] "r"(mask));
    80004d44:	10000793          	li	a5,256
    80004d48:	1007b073          	csrc	sstatus,a5
    mc_sstatus(SSTATUS_SPP);
    asm volatile("csrw sepc, ra");
    80004d4c:	14109073          	csrw	sepc,ra
    asm volatile("sret");
    80004d50:	10200073          	sret
}
    80004d54:	00813403          	ld	s0,8(sp)
    80004d58:	01010113          	addi	sp,sp,16
    80004d5c:	00008067          	ret

0000000080004d60 <_ZN5Riscv20handleSupervisorTrapEv>:

void Riscv::handleSupervisorTrap()
{
    80004d60:	f5010113          	addi	sp,sp,-176
    80004d64:	0a113423          	sd	ra,168(sp)
    80004d68:	0a813023          	sd	s0,160(sp)
    80004d6c:	08913c23          	sd	s1,152(sp)
    80004d70:	0b010413          	addi	s0,sp,176
    asm volatile ("csrr %[sepc], sepc" : [sepc] "=r"(sepc));
    80004d74:	141027f3          	csrr	a5,sepc
    80004d78:	f6f43023          	sd	a5,-160(s0)
    return sepc;
    80004d7c:	f6043783          	ld	a5,-160(s0)
    uint64 volatile sepc = r_sepc();
    80004d80:	fcf43c23          	sd	a5,-40(s0)
}

inline uint64 Riscv::r_sstatus()
{
    uint64 volatile sstatus;
    asm volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    80004d84:	100027f3          	csrr	a5,sstatus
    80004d88:	f4f43c23          	sd	a5,-168(s0)
    return sstatus;
    80004d8c:	f5843783          	ld	a5,-168(s0)
    uint64 volatile sstatus = r_sstatus();
    80004d90:	fcf43823          	sd	a5,-48(s0)
    asm volatile ("csrr %[scause], scause" : [scause] "=r"(scause));
    80004d94:	142027f3          	csrr	a5,scause
    80004d98:	f4f43823          	sd	a5,-176(s0)
    return scause;
    80004d9c:	f5043483          	ld	s1,-176(s0)
    uint64 scause = r_scause();
    if (scause == 8 || scause == 9)
    80004da0:	ff848713          	addi	a4,s1,-8
    80004da4:	00100793          	li	a5,1
    80004da8:	06e7fc63          	bgeu	a5,a4,80004e20 <_ZN5Riscv20handleSupervisorTrapEv+0xc0>
                __putc(r_stack_reg(A1));
                break;
            }
        }
    }
    else if (scause == 0x8000000000000001UL)
    80004dac:	fff00793          	li	a5,-1
    80004db0:	03f79793          	slli	a5,a5,0x3f
    80004db4:	00178793          	addi	a5,a5,1
    80004db8:	26f48e63          	beq	s1,a5,80005034 <_ZN5Riscv20handleSupervisorTrapEv+0x2d4>
        // {
        //     TCB::timeSliceCounter = 0;
        //     TCB::dispatch();
        // }
    }
    else if (scause == 0x8000000000000009UL)
    80004dbc:	fff00793          	li	a5,-1
    80004dc0:	03f79793          	slli	a5,a5,0x3f
    80004dc4:	00978793          	addi	a5,a5,9
    80004dc8:	28f48c63          	beq	s1,a5,80005060 <_ZN5Riscv20handleSupervisorTrapEv+0x300>
        // interrupt: yes; cause code: supervisor external interrupt (PLIC; could be keyboard)
        console_handler();
    }
    else
    {
        _printString("Unhandled exception, SCAUSE: ");
    80004dcc:	00004517          	auipc	a0,0x4
    80004dd0:	87c50513          	addi	a0,a0,-1924 # 80008648 <_ZZ13_printIntegermiE6digits+0x18>
    80004dd4:	00000097          	auipc	ra,0x0
    80004dd8:	e94080e7          	jalr	-364(ra) # 80004c68 <_Z12_printStringPKc>
        _printInteger(scause, 16);
    80004ddc:	01000593          	li	a1,16
    80004de0:	00048513          	mv	a0,s1
    80004de4:	00000097          	auipc	ra,0x0
    80004de8:	ec8080e7          	jalr	-312(ra) # 80004cac <_Z13_printIntegermi>
        _printString(", SEPC: ");
    80004dec:	00004517          	auipc	a0,0x4
    80004df0:	87c50513          	addi	a0,a0,-1924 # 80008668 <_ZZ13_printIntegermiE6digits+0x38>
    80004df4:	00000097          	auipc	ra,0x0
    80004df8:	e74080e7          	jalr	-396(ra) # 80004c68 <_Z12_printStringPKc>
        _printInteger(sepc, 16);
    80004dfc:	fd843503          	ld	a0,-40(s0)
    80004e00:	01000593          	li	a1,16
    80004e04:	00000097          	auipc	ra,0x0
    80004e08:	ea8080e7          	jalr	-344(ra) # 80004cac <_Z13_printIntegermi>
        _printString("\n");
    80004e0c:	00003517          	auipc	a0,0x3
    80004e10:	6ec50513          	addi	a0,a0,1772 # 800084f8 <_ZTV7WorkerD+0x168>
    80004e14:	00000097          	auipc	ra,0x0
    80004e18:	e54080e7          	jalr	-428(ra) # 80004c68 <_Z12_printStringPKc>
        while(1);
    80004e1c:	0000006f          	j	80004e1c <_ZN5Riscv20handleSupervisorTrapEv+0xbc>
        sepc += 4;
    80004e20:	fd843783          	ld	a5,-40(s0)
    80004e24:	00478793          	addi	a5,a5,4
    80004e28:	fcf43c23          	sd	a5,-40(s0)
};

inline uint64 Riscv::r_stack_reg(uint64 reg)
{
    uint64 volatile regValue;
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004e2c:	05043783          	ld	a5,80(s0)
    80004e30:	f6f43423          	sd	a5,-152(s0)
    return regValue;
    80004e34:	f6843783          	ld	a5,-152(s0)
        switch (call)
    80004e38:	04200713          	li	a4,66
    80004e3c:	20f76063          	bltu	a4,a5,8000503c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
    80004e40:	00279793          	slli	a5,a5,0x2
    80004e44:	00004717          	auipc	a4,0x4
    80004e48:	83070713          	addi	a4,a4,-2000 # 80008674 <_ZZ13_printIntegermiE6digits+0x44>
    80004e4c:	00e787b3          	add	a5,a5,a4
    80004e50:	0007a783          	lw	a5,0(a5)
    80004e54:	00e787b3          	add	a5,a5,a4
    80004e58:	00078067          	jr	a5
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004e5c:	05843783          	ld	a5,88(s0)
    80004e60:	f6f43823          	sd	a5,-144(s0)
    return regValue;
    80004e64:	f7043483          	ld	s1,-144(s0)
                void * ptr = MemoryAlloc::getInstance().mem_alloc(size);
    80004e68:	00000097          	auipc	ra,0x0
    80004e6c:	b18080e7          	jalr	-1256(ra) # 80004980 <_ZN11MemoryAlloc11getInstanceEv>
    80004e70:	00048593          	mv	a1,s1
    80004e74:	00000097          	auipc	ra,0x0
    80004e78:	bdc080e7          	jalr	-1060(ra) # 80004a50 <_ZN11MemoryAlloc9mem_allocEm>
}

inline void Riscv::w_stack_reg(uint64 reg, uint64 value)
{
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004e7c:	04a43823          	sd	a0,80(s0)
}
    80004e80:	1bc0006f          	j	8000503c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004e84:	05843783          	ld	a5,88(s0)
    80004e88:	f6f43c23          	sd	a5,-136(s0)
    return regValue;
    80004e8c:	f7843483          	ld	s1,-136(s0)
                int ret=MemoryAlloc::getInstance().mem_free(mem);
    80004e90:	00000097          	auipc	ra,0x0
    80004e94:	af0080e7          	jalr	-1296(ra) # 80004980 <_ZN11MemoryAlloc11getInstanceEv>
    80004e98:	00048513          	mv	a0,s1
    80004e9c:	00000097          	auipc	ra,0x0
    80004ea0:	ca0080e7          	jalr	-864(ra) # 80004b3c <_ZN11MemoryAlloc8mem_freeEPv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004ea4:	04a43823          	sd	a0,80(s0)
}
    80004ea8:	1940006f          	j	8000503c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
                size_t freeSpace=MemoryAlloc::getInstance().mem_get_free_space();
    80004eac:	00000097          	auipc	ra,0x0
    80004eb0:	ad4080e7          	jalr	-1324(ra) # 80004980 <_ZN11MemoryAlloc11getInstanceEv>
    80004eb4:	00000097          	auipc	ra,0x0
    80004eb8:	d74080e7          	jalr	-652(ra) # 80004c28 <_ZN11MemoryAlloc18mem_get_free_spaceEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004ebc:	04a43823          	sd	a0,80(s0)
}
    80004ec0:	17c0006f          	j	8000503c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
                size_t largestFreeBlock=MemoryAlloc::getInstance().mem_get_largest_free_block();
    80004ec4:	00000097          	auipc	ra,0x0
    80004ec8:	abc080e7          	jalr	-1348(ra) # 80004980 <_ZN11MemoryAlloc11getInstanceEv>
    80004ecc:	00000097          	auipc	ra,0x0
    80004ed0:	d7c080e7          	jalr	-644(ra) # 80004c48 <_ZN11MemoryAlloc26mem_get_largest_free_blockEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004ed4:	04a43823          	sd	a0,80(s0)
}
    80004ed8:	1640006f          	j	8000503c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004edc:	05843783          	ld	a5,88(s0)
    80004ee0:	f8f43c23          	sd	a5,-104(s0)
    return regValue;
    80004ee4:	f9843483          	ld	s1,-104(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004ee8:	06043783          	ld	a5,96(s0)
    80004eec:	f8f43823          	sd	a5,-112(s0)
    return regValue;
    80004ef0:	f9043503          	ld	a0,-112(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004ef4:	06843783          	ld	a5,104(s0)
    80004ef8:	f8f43423          	sd	a5,-120(s0)
    return regValue;
    80004efc:	f8843583          	ld	a1,-120(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004f00:	07043783          	ld	a5,112(s0)
    80004f04:	f8f43023          	sd	a5,-128(s0)
    return regValue;
    80004f08:	f8043603          	ld	a2,-128(s0)
                TCB* thread = TCB::createThread((TCB::Body)start_routine, arg, (uint64*)stack);
    80004f0c:	00001097          	auipc	ra,0x1
    80004f10:	c7c080e7          	jalr	-900(ra) # 80005b88 <_ZN3TCB12createThreadEPFvPvES0_Pm>
                if (handle) *handle = (thread_t)thread;
    80004f14:	00048463          	beqz	s1,80004f1c <_ZN5Riscv20handleSupervisorTrapEv+0x1bc>
    80004f18:	00a4b023          	sd	a0,0(s1)
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004f1c:	00000793          	li	a5,0
    80004f20:	04f43823          	sd	a5,80(s0)
}
    80004f24:	1180006f          	j	8000503c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
                TCB::exit();
    80004f28:	00001097          	auipc	ra,0x1
    80004f2c:	d64080e7          	jalr	-668(ra) # 80005c8c <_ZN3TCB4exitEv>
                break;
    80004f30:	10c0006f          	j	8000503c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
                TCB::dispatch();
    80004f34:	00001097          	auipc	ra,0x1
    80004f38:	ce8080e7          	jalr	-792(ra) # 80005c1c <_ZN3TCB8dispatchEv>
                break;
    80004f3c:	1000006f          	j	8000503c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004f40:	05843783          	ld	a5,88(s0)
    80004f44:	faf43423          	sd	a5,-88(s0)
    return regValue;
    80004f48:	fa843503          	ld	a0,-88(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004f4c:	06043783          	ld	a5,96(s0)
    80004f50:	faf43023          	sd	a5,-96(s0)
    return regValue;
    80004f54:	fa043583          	ld	a1,-96(s0)
                int ret = _Semaphore::createHandleSemaphore(handle, init);
    80004f58:	0005859b          	sext.w	a1,a1
    80004f5c:	00000097          	auipc	ra,0x0
    80004f60:	4a8080e7          	jalr	1192(ra) # 80005404 <_ZN10_Semaphore21createHandleSemaphoreEPPS_j>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004f64:	04a43823          	sd	a0,80(s0)
}
    80004f68:	0d40006f          	j	8000503c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004f6c:	05843783          	ld	a5,88(s0)
    80004f70:	faf43823          	sd	a5,-80(s0)
    return regValue;
    80004f74:	fb043483          	ld	s1,-80(s0)
                if (!sem) {
    80004f78:	00049863          	bnez	s1,80004f88 <_ZN5Riscv20handleSupervisorTrapEv+0x228>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004f7c:	fff00793          	li	a5,-1
    80004f80:	04f43823          	sd	a5,80(s0)
}
    80004f84:	0b80006f          	j	8000503c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
                delete sem;
    80004f88:	00048513          	mv	a0,s1
    80004f8c:	00000097          	auipc	ra,0x0
    80004f90:	250080e7          	jalr	592(ra) # 800051dc <_ZN10_SemaphoreD1Ev>
    80004f94:	00048513          	mv	a0,s1
    80004f98:	00001097          	auipc	ra,0x1
    80004f9c:	884080e7          	jalr	-1916(ra) # 8000581c <_ZdlPv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004fa0:	00000793          	li	a5,0
    80004fa4:	04f43823          	sd	a5,80(s0)
}
    80004fa8:	0940006f          	j	8000503c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004fac:	05843783          	ld	a5,88(s0)
    80004fb0:	faf43c23          	sd	a5,-72(s0)
    return regValue;
    80004fb4:	fb843503          	ld	a0,-72(s0)
                if (!sem) {
    80004fb8:	00051863          	bnez	a0,80004fc8 <_ZN5Riscv20handleSupervisorTrapEv+0x268>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004fbc:	fff00793          	li	a5,-1
    80004fc0:	04f43823          	sd	a5,80(s0)
}
    80004fc4:	0780006f          	j	8000503c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
                int ret = sem->wait();
    80004fc8:	00000097          	auipc	ra,0x0
    80004fcc:	32c080e7          	jalr	812(ra) # 800052f4 <_ZN10_Semaphore4waitEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004fd0:	04a43823          	sd	a0,80(s0)
}
    80004fd4:	0680006f          	j	8000503c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80004fd8:	05843783          	ld	a5,88(s0)
    80004fdc:	fcf43023          	sd	a5,-64(s0)
    return regValue;
    80004fe0:	fc043503          	ld	a0,-64(s0)
                if (!sem) {
    80004fe4:	00051863          	bnez	a0,80004ff4 <_ZN5Riscv20handleSupervisorTrapEv+0x294>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004fe8:	fff00793          	li	a5,-1
    80004fec:	04f43823          	sd	a5,80(s0)
}
    80004ff0:	04c0006f          	j	8000503c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
                sem->signal();
    80004ff4:	00000097          	auipc	ra,0x0
    80004ff8:	3c8080e7          	jalr	968(ra) # 800053bc <_ZN10_Semaphore6signalEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80004ffc:	00000793          	li	a5,0
    80005000:	04f43823          	sd	a5,80(s0)
}
    80005004:	0380006f          	j	8000503c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
                char c = __getc();
    80005008:	00003097          	auipc	ra,0x3
    8000500c:	dc0080e7          	jalr	-576(ra) # 80007dc8 <__getc>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005010:	04a43823          	sd	a0,80(s0)
}
    80005014:	0280006f          	j	8000503c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005018:	05843783          	ld	a5,88(s0)
    8000501c:	fcf43423          	sd	a5,-56(s0)
    return regValue;
    80005020:	fc843503          	ld	a0,-56(s0)
                __putc(r_stack_reg(A1));
    80005024:	0ff57513          	andi	a0,a0,255
    80005028:	00003097          	auipc	ra,0x3
    8000502c:	d64080e7          	jalr	-668(ra) # 80007d8c <__putc>
                break;
    80005030:	00c0006f          	j	8000503c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
    asm volatile ("csrc sip, %[mask]" : : [mask] "r"(mask));
    80005034:	00200793          	li	a5,2
    80005038:	1447b073          	csrc	sip,a5
    }
    
    w_sstatus(sstatus);
    8000503c:	fd043783          	ld	a5,-48(s0)
    asm volatile ("csrw sstatus, %[sstatus]" : : [sstatus] "r"(sstatus));
    80005040:	10079073          	csrw	sstatus,a5
    w_sepc(sepc);
    80005044:	fd843783          	ld	a5,-40(s0)
    asm volatile ("csrw sepc, %[sepc]" : : [sepc] "r"(sepc));
    80005048:	14179073          	csrw	sepc,a5
    8000504c:	0a813083          	ld	ra,168(sp)
    80005050:	0a013403          	ld	s0,160(sp)
    80005054:	09813483          	ld	s1,152(sp)
    80005058:	0b010113          	addi	sp,sp,176
    8000505c:	00008067          	ret
        console_handler();
    80005060:	00003097          	auipc	ra,0x3
    80005064:	da0080e7          	jalr	-608(ra) # 80007e00 <console_handler>
    80005068:	fd5ff06f          	j	8000503c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>

000000008000506c <_Z41__static_initialization_and_destruction_0ii>:
}

void Scheduler::put(TCB *tcb)
{
    readyThreadQueue.addLast(tcb);
    8000506c:	ff010113          	addi	sp,sp,-16
    80005070:	00813423          	sd	s0,8(sp)
    80005074:	01010413          	addi	s0,sp,16
    80005078:	00100793          	li	a5,1
    8000507c:	00f50863          	beq	a0,a5,8000508c <_Z41__static_initialization_and_destruction_0ii+0x20>
    80005080:	00813403          	ld	s0,8(sp)
    80005084:	01010113          	addi	sp,sp,16
    80005088:	00008067          	ret
    8000508c:	000107b7          	lui	a5,0x10
    80005090:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80005094:	fef596e3          	bne	a1,a5,80005080 <_Z41__static_initialization_and_destruction_0ii+0x14>
        Elem *next;
        Elem(T* data,Elem *next):data(data),next(next){};
    };
    Elem *head,*tail;
public:
    List():head(0),tail(0){};
    80005098:	00005797          	auipc	a5,0x5
    8000509c:	59878793          	addi	a5,a5,1432 # 8000a630 <_ZN9Scheduler16readyThreadQueueE>
    800050a0:	0007b023          	sd	zero,0(a5)
    800050a4:	0007b423          	sd	zero,8(a5)
    800050a8:	fd9ff06f          	j	80005080 <_Z41__static_initialization_and_destruction_0ii+0x14>

00000000800050ac <_ZN9Scheduler3getEv>:
{
    800050ac:	fe010113          	addi	sp,sp,-32
    800050b0:	00113c23          	sd	ra,24(sp)
    800050b4:	00813823          	sd	s0,16(sp)
    800050b8:	00913423          	sd	s1,8(sp)
    800050bc:	02010413          	addi	s0,sp,32
            head=tail=elem;
        }
    }

    T* removeFirst(){
        if(!head){
    800050c0:	00005517          	auipc	a0,0x5
    800050c4:	57053503          	ld	a0,1392(a0) # 8000a630 <_ZN9Scheduler16readyThreadQueueE>
    800050c8:	04050263          	beqz	a0,8000510c <_ZN9Scheduler3getEv+0x60>
            return 0;
        }
        else{
            Elem *elem=head;
            head=head->next;
    800050cc:	00853783          	ld	a5,8(a0)
    800050d0:	00005717          	auipc	a4,0x5
    800050d4:	56f73023          	sd	a5,1376(a4) # 8000a630 <_ZN9Scheduler16readyThreadQueueE>
            if(!head){
    800050d8:	02078463          	beqz	a5,80005100 <_ZN9Scheduler3getEv+0x54>
                tail=0;
            }
            T* ret=elem->data;
    800050dc:	00053483          	ld	s1,0(a0)
            delete elem;
    800050e0:	00000097          	auipc	ra,0x0
    800050e4:	73c080e7          	jalr	1852(ra) # 8000581c <_ZdlPv>
}
    800050e8:	00048513          	mv	a0,s1
    800050ec:	01813083          	ld	ra,24(sp)
    800050f0:	01013403          	ld	s0,16(sp)
    800050f4:	00813483          	ld	s1,8(sp)
    800050f8:	02010113          	addi	sp,sp,32
    800050fc:	00008067          	ret
                tail=0;
    80005100:	00005797          	auipc	a5,0x5
    80005104:	5207bc23          	sd	zero,1336(a5) # 8000a638 <_ZN9Scheduler16readyThreadQueueE+0x8>
    80005108:	fd5ff06f          	j	800050dc <_ZN9Scheduler3getEv+0x30>
            return 0;
    8000510c:	00050493          	mv	s1,a0
    return readyThreadQueue.removeFirst();
    80005110:	fd9ff06f          	j	800050e8 <_ZN9Scheduler3getEv+0x3c>

0000000080005114 <_ZN9Scheduler3putEP3TCB>:
{
    80005114:	fe010113          	addi	sp,sp,-32
    80005118:	00113c23          	sd	ra,24(sp)
    8000511c:	00813823          	sd	s0,16(sp)
    80005120:	00913423          	sd	s1,8(sp)
    80005124:	02010413          	addi	s0,sp,32
    80005128:	00050493          	mv	s1,a0
        Elem *elem=new Elem(data,0);
    8000512c:	01000513          	li	a0,16
    80005130:	00000097          	auipc	ra,0x0
    80005134:	69c080e7          	jalr	1692(ra) # 800057cc <_Znwm>
        Elem(T* data,Elem *next):data(data),next(next){};
    80005138:	00953023          	sd	s1,0(a0)
    8000513c:	00053423          	sd	zero,8(a0)
        if(tail){
    80005140:	00005797          	auipc	a5,0x5
    80005144:	4f87b783          	ld	a5,1272(a5) # 8000a638 <_ZN9Scheduler16readyThreadQueueE+0x8>
    80005148:	02078263          	beqz	a5,8000516c <_ZN9Scheduler3putEP3TCB+0x58>
            tail->next=elem;
    8000514c:	00a7b423          	sd	a0,8(a5)
            tail=elem;
    80005150:	00005797          	auipc	a5,0x5
    80005154:	4ea7b423          	sd	a0,1256(a5) # 8000a638 <_ZN9Scheduler16readyThreadQueueE+0x8>
    80005158:	01813083          	ld	ra,24(sp)
    8000515c:	01013403          	ld	s0,16(sp)
    80005160:	00813483          	ld	s1,8(sp)
    80005164:	02010113          	addi	sp,sp,32
    80005168:	00008067          	ret
            head=tail=elem;
    8000516c:	00005797          	auipc	a5,0x5
    80005170:	4c478793          	addi	a5,a5,1220 # 8000a630 <_ZN9Scheduler16readyThreadQueueE>
    80005174:	00a7b423          	sd	a0,8(a5)
    80005178:	00a7b023          	sd	a0,0(a5)
    8000517c:	fddff06f          	j	80005158 <_ZN9Scheduler3putEP3TCB+0x44>

0000000080005180 <_GLOBAL__sub_I__ZN9Scheduler16readyThreadQueueE>:
    80005180:	ff010113          	addi	sp,sp,-16
    80005184:	00113423          	sd	ra,8(sp)
    80005188:	00813023          	sd	s0,0(sp)
    8000518c:	01010413          	addi	s0,sp,16
    80005190:	000105b7          	lui	a1,0x10
    80005194:	fff58593          	addi	a1,a1,-1 # ffff <_entry-0x7fff0001>
    80005198:	00100513          	li	a0,1
    8000519c:	00000097          	auipc	ra,0x0
    800051a0:	ed0080e7          	jalr	-304(ra) # 8000506c <_Z41__static_initialization_and_destruction_0ii>
    800051a4:	00813083          	ld	ra,8(sp)
    800051a8:	00013403          	ld	s0,0(sp)
    800051ac:	01010113          	addi	sp,sp,16
    800051b0:	00008067          	ret

00000000800051b4 <_ZN10_SemaphoreC1Ei>:
#include "../h/tcb.hpp"
#include "../h/scheduler.hpp"
#include "../h/MemoryAlloc.hpp"
#include "../h/syscall_cpp.hpp"

_Semaphore::_Semaphore(int init): value(init), closed(false), blockedQueue() {}
    800051b4:	ff010113          	addi	sp,sp,-16
    800051b8:	00813423          	sd	s0,8(sp)
    800051bc:	01010413          	addi	s0,sp,16
    800051c0:	00b52023          	sw	a1,0(a0)
    800051c4:	00050223          	sb	zero,4(a0)
        Elem *next;
        Elem(T* data,Elem *next):data(data),next(next){};
    };
    Elem *head,*tail;
public:
    List():head(0),tail(0){};
    800051c8:	00053423          	sd	zero,8(a0)
    800051cc:	00053823          	sd	zero,16(a0)
    800051d0:	00813403          	ld	s0,8(sp)
    800051d4:	01010113          	addi	sp,sp,16
    800051d8:	00008067          	ret

00000000800051dc <_ZN10_SemaphoreD1Ev>:


_Semaphore::~_Semaphore() {
    800051dc:	fe010113          	addi	sp,sp,-32
    800051e0:	00113c23          	sd	ra,24(sp)
    800051e4:	00813823          	sd	s0,16(sp)
    800051e8:	00913423          	sd	s1,8(sp)
    800051ec:	01213023          	sd	s2,0(sp)
    800051f0:	02010413          	addi	s0,sp,32
    800051f4:	00050913          	mv	s2,a0
    800051f8:	0240006f          	j	8000521c <_ZN10_SemaphoreD1Ev+0x40>
            Elem *elem=head;
            head=head->next;
            if(!head){
                tail=0;
            }
            T* ret=elem->data;
    800051fc:	00053483          	ld	s1,0(a0)
            delete elem;
    80005200:	00000097          	auipc	ra,0x0
    80005204:	61c080e7          	jalr	1564(ra) # 8000581c <_ZdlPv>
    while (TCB* t = blockedQueue.removeFirst()) {
    80005208:	02048c63          	beqz	s1,80005240 <_ZN10_SemaphoreD1Ev+0x64>
public:
    ~TCB() { delete stack; }

    bool isFinished() const { return finished; }

    void setFinished(bool value) { finished = value; }
    8000520c:	02048823          	sb	zero,48(s1)
        t->setFinished(false);
        Scheduler::put(t);
    80005210:	00048513          	mv	a0,s1
    80005214:	00000097          	auipc	ra,0x0
    80005218:	f00080e7          	jalr	-256(ra) # 80005114 <_ZN9Scheduler3putEP3TCB>
        if(!head){
    8000521c:	00893503          	ld	a0,8(s2)
    80005220:	00050c63          	beqz	a0,80005238 <_ZN10_SemaphoreD1Ev+0x5c>
            head=head->next;
    80005224:	00853783          	ld	a5,8(a0)
    80005228:	00f93423          	sd	a5,8(s2)
            if(!head){
    8000522c:	fc0798e3          	bnez	a5,800051fc <_ZN10_SemaphoreD1Ev+0x20>
                tail=0;
    80005230:	00093823          	sd	zero,16(s2)
    80005234:	fc9ff06f          	j	800051fc <_ZN10_SemaphoreD1Ev+0x20>
            return 0;
    80005238:	00050493          	mv	s1,a0
    8000523c:	fcdff06f          	j	80005208 <_ZN10_SemaphoreD1Ev+0x2c>
    }
}
    80005240:	01813083          	ld	ra,24(sp)
    80005244:	01013403          	ld	s0,16(sp)
    80005248:	00813483          	ld	s1,8(sp)
    8000524c:	00013903          	ld	s2,0(sp)
    80005250:	02010113          	addi	sp,sp,32
    80005254:	00008067          	ret

0000000080005258 <_ZN10_Semaphore5blockEv>:
    if(value <= 0){
        unblock();
    }
}

void _Semaphore::block() {
    80005258:	fd010113          	addi	sp,sp,-48
    8000525c:	02113423          	sd	ra,40(sp)
    80005260:	02813023          	sd	s0,32(sp)
    80005264:	00913c23          	sd	s1,24(sp)
    80005268:	01213823          	sd	s2,16(sp)
    8000526c:	01313423          	sd	s3,8(sp)
    80005270:	03010413          	addi	s0,sp,48
    if(TCB::running->isFinished()) return;
    80005274:	00005917          	auipc	s2,0x5
    80005278:	38c93903          	ld	s2,908(s2) # 8000a600 <_ZN3TCB7runningE>
    bool isFinished() const { return finished; }
    8000527c:	03094783          	lbu	a5,48(s2)
    80005280:	02078063          	beqz	a5,800052a0 <_ZN10_Semaphore5blockEv+0x48>

    blockedQueue.addLast(TCB::running);
    TCB::running->setBlocked(true);
    TCB::dispatch();
}
    80005284:	02813083          	ld	ra,40(sp)
    80005288:	02013403          	ld	s0,32(sp)
    8000528c:	01813483          	ld	s1,24(sp)
    80005290:	01013903          	ld	s2,16(sp)
    80005294:	00813983          	ld	s3,8(sp)
    80005298:	03010113          	addi	sp,sp,48
    8000529c:	00008067          	ret
    800052a0:	00050493          	mv	s1,a0
    blockedQueue.addLast(TCB::running);
    800052a4:	00850993          	addi	s3,a0,8
        Elem *elem=new Elem(data,0);
    800052a8:	01000513          	li	a0,16
    800052ac:	00000097          	auipc	ra,0x0
    800052b0:	520080e7          	jalr	1312(ra) # 800057cc <_Znwm>
        Elem(T* data,Elem *next):data(data),next(next){};
    800052b4:	01253023          	sd	s2,0(a0)
    800052b8:	00053423          	sd	zero,8(a0)
        if(tail){
    800052bc:	0089b783          	ld	a5,8(s3)
    800052c0:	02078463          	beqz	a5,800052e8 <_ZN10_Semaphore5blockEv+0x90>
            tail->next=elem;
    800052c4:	00a7b423          	sd	a0,8(a5)
            tail=elem;
    800052c8:	00a9b423          	sd	a0,8(s3)

    
    bool isBlocked() const { return blocked; }

    void setBlocked(bool value) { blocked = value; }
    800052cc:	00005797          	auipc	a5,0x5
    800052d0:	3347b783          	ld	a5,820(a5) # 8000a600 <_ZN3TCB7runningE>
    800052d4:	00100713          	li	a4,1
    800052d8:	02e788a3          	sb	a4,49(a5)
    TCB::dispatch();
    800052dc:	00001097          	auipc	ra,0x1
    800052e0:	940080e7          	jalr	-1728(ra) # 80005c1c <_ZN3TCB8dispatchEv>
    800052e4:	fa1ff06f          	j	80005284 <_ZN10_Semaphore5blockEv+0x2c>
            head=tail=elem;
    800052e8:	00a9b423          	sd	a0,8(s3)
    800052ec:	00a4b423          	sd	a0,8(s1)
    800052f0:	fddff06f          	j	800052cc <_ZN10_Semaphore5blockEv+0x74>

00000000800052f4 <_ZN10_Semaphore4waitEv>:
    if(closed)return -1;
    800052f4:	00454783          	lbu	a5,4(a0)
    800052f8:	04079663          	bnez	a5,80005344 <_ZN10_Semaphore4waitEv+0x50>
    value--;
    800052fc:	00052783          	lw	a5,0(a0)
    80005300:	fff7879b          	addiw	a5,a5,-1
    80005304:	0007871b          	sext.w	a4,a5
    80005308:	00f52023          	sw	a5,0(a0)
    if(value < 0){
    8000530c:	00074663          	bltz	a4,80005318 <_ZN10_Semaphore4waitEv+0x24>
   return 0;
    80005310:	00000513          	li	a0,0
}
    80005314:	00008067          	ret
int _Semaphore::wait() {
    80005318:	ff010113          	addi	sp,sp,-16
    8000531c:	00113423          	sd	ra,8(sp)
    80005320:	00813023          	sd	s0,0(sp)
    80005324:	01010413          	addi	s0,sp,16
        block();
    80005328:	00000097          	auipc	ra,0x0
    8000532c:	f30080e7          	jalr	-208(ra) # 80005258 <_ZN10_Semaphore5blockEv>
   return 0;
    80005330:	00000513          	li	a0,0
}
    80005334:	00813083          	ld	ra,8(sp)
    80005338:	00013403          	ld	s0,0(sp)
    8000533c:	01010113          	addi	sp,sp,16
    80005340:	00008067          	ret
    if(closed)return -1;
    80005344:	fff00513          	li	a0,-1
    80005348:	00008067          	ret

000000008000534c <_ZN10_Semaphore7unblockEv>:

void _Semaphore::unblock() {
    8000534c:	fe010113          	addi	sp,sp,-32
    80005350:	00113c23          	sd	ra,24(sp)
    80005354:	00813823          	sd	s0,16(sp)
    80005358:	00913423          	sd	s1,8(sp)
    8000535c:	02010413          	addi	s0,sp,32
    80005360:	00050793          	mv	a5,a0
        if(!head){
    80005364:	00853503          	ld	a0,8(a0)
    80005368:	04050663          	beqz	a0,800053b4 <_ZN10_Semaphore7unblockEv+0x68>
            head=head->next;
    8000536c:	00853703          	ld	a4,8(a0)
    80005370:	00e7b423          	sd	a4,8(a5)
            if(!head){
    80005374:	02070c63          	beqz	a4,800053ac <_ZN10_Semaphore7unblockEv+0x60>
            T* ret=elem->data;
    80005378:	00053483          	ld	s1,0(a0)
            delete elem;
    8000537c:	00000097          	auipc	ra,0x0
    80005380:	4a0080e7          	jalr	1184(ra) # 8000581c <_ZdlPv>
   TCB* t= blockedQueue.removeFirst();
   if(t){
    80005384:	00048a63          	beqz	s1,80005398 <_ZN10_Semaphore7unblockEv+0x4c>
    80005388:	020488a3          	sb	zero,49(s1)
        t->setBlocked(false);
        Scheduler::put(t);
    8000538c:	00048513          	mv	a0,s1
    80005390:	00000097          	auipc	ra,0x0
    80005394:	d84080e7          	jalr	-636(ra) # 80005114 <_ZN9Scheduler3putEP3TCB>
   }
}
    80005398:	01813083          	ld	ra,24(sp)
    8000539c:	01013403          	ld	s0,16(sp)
    800053a0:	00813483          	ld	s1,8(sp)
    800053a4:	02010113          	addi	sp,sp,32
    800053a8:	00008067          	ret
                tail=0;
    800053ac:	0007b823          	sd	zero,16(a5)
    800053b0:	fc9ff06f          	j	80005378 <_ZN10_Semaphore7unblockEv+0x2c>
            return 0;
    800053b4:	00050493          	mv	s1,a0
    800053b8:	fcdff06f          	j	80005384 <_ZN10_Semaphore7unblockEv+0x38>

00000000800053bc <_ZN10_Semaphore6signalEv>:
    if(closed) return;
    800053bc:	00454783          	lbu	a5,4(a0)
    800053c0:	00079c63          	bnez	a5,800053d8 <_ZN10_Semaphore6signalEv+0x1c>
    value++;
    800053c4:	00052783          	lw	a5,0(a0)
    800053c8:	0017879b          	addiw	a5,a5,1
    800053cc:	0007871b          	sext.w	a4,a5
    800053d0:	00f52023          	sw	a5,0(a0)
    if(value <= 0){
    800053d4:	00e05463          	blez	a4,800053dc <_ZN10_Semaphore6signalEv+0x20>
    800053d8:	00008067          	ret
void _Semaphore::signal() {
    800053dc:	ff010113          	addi	sp,sp,-16
    800053e0:	00113423          	sd	ra,8(sp)
    800053e4:	00813023          	sd	s0,0(sp)
    800053e8:	01010413          	addi	s0,sp,16
        unblock();
    800053ec:	00000097          	auipc	ra,0x0
    800053f0:	f60080e7          	jalr	-160(ra) # 8000534c <_ZN10_Semaphore7unblockEv>
}
    800053f4:	00813083          	ld	ra,8(sp)
    800053f8:	00013403          	ld	s0,0(sp)
    800053fc:	01010113          	addi	sp,sp,16
    80005400:	00008067          	ret

0000000080005404 <_ZN10_Semaphore21createHandleSemaphoreEPPS_j>:
int _Semaphore::createHandleSemaphore(_Semaphore** handle, unsigned init) {
    if (!handle) return -1;
    80005404:	06050463          	beqz	a0,8000546c <_ZN10_Semaphore21createHandleSemaphoreEPPS_j+0x68>
int _Semaphore::createHandleSemaphore(_Semaphore** handle, unsigned init) {
    80005408:	fd010113          	addi	sp,sp,-48
    8000540c:	02113423          	sd	ra,40(sp)
    80005410:	02813023          	sd	s0,32(sp)
    80005414:	00913c23          	sd	s1,24(sp)
    80005418:	01213823          	sd	s2,16(sp)
    8000541c:	01313423          	sd	s3,8(sp)
    80005420:	03010413          	addi	s0,sp,48
    80005424:	00050493          	mv	s1,a0
    80005428:	00058913          	mv	s2,a1

    *handle = new _Semaphore(init);
    8000542c:	01800513          	li	a0,24
    80005430:	00000097          	auipc	ra,0x0
    80005434:	39c080e7          	jalr	924(ra) # 800057cc <_Znwm>
    80005438:	00050993          	mv	s3,a0
    8000543c:	00090593          	mv	a1,s2
    80005440:	00000097          	auipc	ra,0x0
    80005444:	d74080e7          	jalr	-652(ra) # 800051b4 <_ZN10_SemaphoreC1Ei>
    80005448:	0134b023          	sd	s3,0(s1)

    return 0;
    8000544c:	00000513          	li	a0,0
    80005450:	02813083          	ld	ra,40(sp)
    80005454:	02013403          	ld	s0,32(sp)
    80005458:	01813483          	ld	s1,24(sp)
    8000545c:	01013903          	ld	s2,16(sp)
    80005460:	00813983          	ld	s3,8(sp)
    80005464:	03010113          	addi	sp,sp,48
    80005468:	00008067          	ret
    if (!handle) return -1;
    8000546c:	fff00513          	li	a0,-1
    80005470:	00008067          	ret

0000000080005474 <_Z9mem_allocm>:
#include "../h/syscall_c.hpp"



void *mem_alloc(size_t size) {
    80005474:	ff010113          	addi	sp,sp,-16
    80005478:	00813423          	sd	s0,8(sp)
    8000547c:	01010413          	addi	s0,sp,16
    if(size==0) return nullptr;
    80005480:	02050663          	beqz	a0,800054ac <_Z9mem_allocm+0x38>
    size = (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;     
    80005484:	03f50513          	addi	a0,a0,63
    80005488:	00655513          	srli	a0,a0,0x6
    asm volatile("mv a1, %[blocksize]" : :[blocksize] "r"(size));
    8000548c:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(MEM_ALLOC));
    80005490:	00100793          	li	a5,1
    80005494:	00078513          	mv	a0,a5

    asm volatile("ecall");
    80005498:	00000073          	ecall

    void *ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    8000549c:	00050513          	mv	a0,a0
    return ret;
}
    800054a0:	00813403          	ld	s0,8(sp)
    800054a4:	01010113          	addi	sp,sp,16
    800054a8:	00008067          	ret
    if(size==0) return nullptr;
    800054ac:	00000513          	li	a0,0
    800054b0:	ff1ff06f          	j	800054a0 <_Z9mem_allocm+0x2c>

00000000800054b4 <_Z8mem_freePv>:

int mem_free(void *mem) {
    800054b4:	ff010113          	addi	sp,sp,-16
    800054b8:	00813423          	sd	s0,8(sp)
    800054bc:	01010413          	addi	s0,sp,16
    if(mem==nullptr) return -1;
    800054c0:	02050463          	beqz	a0,800054e8 <_Z8mem_freePv+0x34>
    asm volatile("mv a1, %[mem]" : :[mem] "r"(mem));
    800054c4:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(MEM_FREE));
    800054c8:	00200793          	li	a5,2
    800054cc:	00078513          	mv	a0,a5
    asm volatile("ecall");
    800054d0:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    800054d4:	00050513          	mv	a0,a0
    return ret;
    800054d8:	0005051b          	sext.w	a0,a0
}
    800054dc:	00813403          	ld	s0,8(sp)
    800054e0:	01010113          	addi	sp,sp,16
    800054e4:	00008067          	ret
    if(mem==nullptr) return -1;
    800054e8:	fff00513          	li	a0,-1
    800054ec:	ff1ff06f          	j	800054dc <_Z8mem_freePv+0x28>

00000000800054f0 <_Z18mem_get_free_spacev>:

size_t mem_get_free_space() {
    800054f0:	ff010113          	addi	sp,sp,-16
    800054f4:	00813423          	sd	s0,8(sp)
    800054f8:	01010413          	addi	s0,sp,16
    asm volatile("mv a0,%0"::"r"(MEM_GET_FREE_SPACE));
    800054fc:	00300793          	li	a5,3
    80005500:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005504:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005508:	00050513          	mv	a0,a0
    return ret;
}
    8000550c:	00813403          	ld	s0,8(sp)
    80005510:	01010113          	addi	sp,sp,16
    80005514:	00008067          	ret

0000000080005518 <_Z26mem_get_largest_free_blockv>:

size_t mem_get_largest_free_block() {
    80005518:	ff010113          	addi	sp,sp,-16
    8000551c:	00813423          	sd	s0,8(sp)
    80005520:	01010413          	addi	s0,sp,16
    asm volatile("mv a0,%0"::"r"(MEM_GET_LARGEST_FREE_BLOCK));
    80005524:	00400793          	li	a5,4
    80005528:	00078513          	mv	a0,a5
    asm volatile("ecall");
    8000552c:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005530:	00050513          	mv	a0,a0
    return ret;
}
    80005534:	00813403          	ld	s0,8(sp)
    80005538:	01010113          	addi	sp,sp,16
    8000553c:	00008067          	ret

0000000080005540 <_Z13thread_createPP7_threadPFvPvES2_>:

int thread_create(thread_t *handle, void(*start_routine)(void *), void *arg) {
    80005540:	fd010113          	addi	sp,sp,-48
    80005544:	02113423          	sd	ra,40(sp)
    80005548:	02813023          	sd	s0,32(sp)
    8000554c:	00913c23          	sd	s1,24(sp)
    80005550:	01213823          	sd	s2,16(sp)
    80005554:	01313423          	sd	s3,8(sp)
    80005558:	03010413          	addi	s0,sp,48
    8000555c:	00050913          	mv	s2,a0
    80005560:	00058493          	mv	s1,a1
    80005564:	00060993          	mv	s3,a2
    void *stack_space = nullptr;
    if (start_routine) {
    80005568:	04058863          	beqz	a1,800055b8 <_Z13thread_createPP7_threadPFvPvES2_+0x78>
        stack_space = mem_alloc(DEFAULT_STACK_SIZE);
    8000556c:	00001537          	lui	a0,0x1
    80005570:	00000097          	auipc	ra,0x0
    80005574:	f04080e7          	jalr	-252(ra) # 80005474 <_Z9mem_allocm>
    }
    asm volatile("mv a4, %[stack]"         : : [stack] "r"(stack_space));
    80005578:	00050713          	mv	a4,a0
    asm volatile("mv a3, %[arg]"           : : [arg] "r"(arg));
    8000557c:	00098693          	mv	a3,s3
    asm volatile("mv a2, %[start_routine]" : : [start_routine] "r"(start_routine));
    80005580:	00048613          	mv	a2,s1
    asm volatile("mv a1, %[handle]"        : : [handle] "r"(handle));
    80005584:	00090593          	mv	a1,s2
    asm volatile("mv a0, %0"               : : "r"(THREAD_CREATE));
    80005588:	01100793          	li	a5,17
    8000558c:	00078513          	mv	a0,a5

    asm volatile("ecall");
    80005590:	00000073          	ecall

    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005594:	00050513          	mv	a0,a0
    return ret;
}
    80005598:	0005051b          	sext.w	a0,a0
    8000559c:	02813083          	ld	ra,40(sp)
    800055a0:	02013403          	ld	s0,32(sp)
    800055a4:	01813483          	ld	s1,24(sp)
    800055a8:	01013903          	ld	s2,16(sp)
    800055ac:	00813983          	ld	s3,8(sp)
    800055b0:	03010113          	addi	sp,sp,48
    800055b4:	00008067          	ret
    void *stack_space = nullptr;
    800055b8:	00000513          	li	a0,0
    800055bc:	fbdff06f          	j	80005578 <_Z13thread_createPP7_threadPFvPvES2_+0x38>

00000000800055c0 <_Z11thread_exitv>:

int thread_exit() {
    800055c0:	ff010113          	addi	sp,sp,-16
    800055c4:	00813423          	sd	s0,8(sp)
    800055c8:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(THREAD_EXIT));
    800055cc:	01200793          	li	a5,18
    800055d0:	00078513          	mv	a0,a5
    asm volatile("ecall");
    800055d4:	00000073          	ecall

    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    800055d8:	00050513          	mv	a0,a0
    return ret;
}
    800055dc:	0005051b          	sext.w	a0,a0
    800055e0:	00813403          	ld	s0,8(sp)
    800055e4:	01010113          	addi	sp,sp,16
    800055e8:	00008067          	ret

00000000800055ec <_Z15thread_dispatchv>:

void thread_dispatch() {
    800055ec:	ff010113          	addi	sp,sp,-16
    800055f0:	00813423          	sd	s0,8(sp)
    800055f4:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(THREAD_DISPATCH));
    800055f8:	01300793          	li	a5,19
    800055fc:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005600:	00000073          	ecall
}
    80005604:	00813403          	ld	s0,8(sp)
    80005608:	01010113          	addi	sp,sp,16
    8000560c:	00008067          	ret

0000000080005610 <_Z8sem_openPP4_semj>:

int sem_open(sem_t *handle, unsigned init) {
    80005610:	ff010113          	addi	sp,sp,-16
    80005614:	00813423          	sd	s0,8(sp)
    80005618:	01010413          	addi	s0,sp,16
    asm volatile("mv a2, %[init]"::[init] "r"(init));
    8000561c:	00058613          	mv	a2,a1
    asm volatile("mv a1, %[handle]"::[handle] "r"(handle));
    80005620:	00050593          	mv	a1,a0
    asm volatile("mv a0, %0"::"r"(SEM_OPEN));
    80005624:	02100793          	li	a5,33
    80005628:	00078513          	mv	a0,a5
    asm volatile("ecall");
    8000562c:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005630:	00050513          	mv	a0,a0
    return ret;
}
    80005634:	0005051b          	sext.w	a0,a0
    80005638:	00813403          	ld	s0,8(sp)
    8000563c:	01010113          	addi	sp,sp,16
    80005640:	00008067          	ret

0000000080005644 <_Z9sem_closeP4_sem>:

int sem_close(sem_t handle) {
    80005644:	ff010113          	addi	sp,sp,-16
    80005648:	00813423          	sd	s0,8(sp)
    8000564c:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    80005650:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_CLOSE));
    80005654:	02200793          	li	a5,34
    80005658:	00078513          	mv	a0,a5
    asm volatile("ecall");
    8000565c:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005660:	00050513          	mv	a0,a0
    return ret;
}
    80005664:	0005051b          	sext.w	a0,a0
    80005668:	00813403          	ld	s0,8(sp)
    8000566c:	01010113          	addi	sp,sp,16
    80005670:	00008067          	ret

0000000080005674 <_Z8sem_waitP4_sem>:

int sem_wait(sem_t handle) {
    80005674:	ff010113          	addi	sp,sp,-16
    80005678:	00813423          	sd	s0,8(sp)
    8000567c:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    80005680:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_WAIT));
    80005684:	02300793          	li	a5,35
    80005688:	00078513          	mv	a0,a5
    asm volatile("ecall");
    8000568c:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005690:	00050513          	mv	a0,a0
    return ret;
}
    80005694:	0005051b          	sext.w	a0,a0
    80005698:	00813403          	ld	s0,8(sp)
    8000569c:	01010113          	addi	sp,sp,16
    800056a0:	00008067          	ret

00000000800056a4 <_Z10sem_signalP4_sem>:

int sem_signal(sem_t handle) {
    800056a4:	ff010113          	addi	sp,sp,-16
    800056a8:	00813423          	sd	s0,8(sp)
    800056ac:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    800056b0:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_SIGNAL));
    800056b4:	02400793          	li	a5,36
    800056b8:	00078513          	mv	a0,a5
    asm volatile("ecall");
    800056bc:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    800056c0:	00050513          	mv	a0,a0
    return ret;
}
    800056c4:	0005051b          	sext.w	a0,a0
    800056c8:	00813403          	ld	s0,8(sp)
    800056cc:	01010113          	addi	sp,sp,16
    800056d0:	00008067          	ret

00000000800056d4 <_Z10time_sleepm>:

int time_sleep(time_t ms) {
    800056d4:	ff010113          	addi	sp,sp,-16
    800056d8:	00813423          	sd	s0,8(sp)
    800056dc:	01010413          	addi	s0,sp,16
    return 0;
}
    800056e0:	00000513          	li	a0,0
    800056e4:	00813403          	ld	s0,8(sp)
    800056e8:	01010113          	addi	sp,sp,16
    800056ec:	00008067          	ret

00000000800056f0 <_Z4getcv>:

char getc() {
    800056f0:	ff010113          	addi	sp,sp,-16
    800056f4:	00813423          	sd	s0,8(sp)
    800056f8:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(GETC));
    800056fc:	04100793          	li	a5,65
    80005700:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005704:	00000073          	ecall
    char c;
    asm volatile("mv %[c], a0" : [c] "=r"(c));
    80005708:	00050513          	mv	a0,a0
    return c;
}
    8000570c:	0ff57513          	andi	a0,a0,255
    80005710:	00813403          	ld	s0,8(sp)
    80005714:	01010113          	addi	sp,sp,16
    80005718:	00008067          	ret

000000008000571c <_Z4putcc>:

void putc(char c) {
    8000571c:	ff010113          	addi	sp,sp,-16
    80005720:	00813423          	sd	s0,8(sp)
    80005724:	01010413          	addi	s0,sp,16
    asm volatile("mv a1, %[ch]" : : [ch] "r"(c));
    80005728:	00050593          	mv	a1,a0
    asm volatile("mv a0, %0" :: "r"(PUTC));
    8000572c:	04200793          	li	a5,66
    80005730:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005734:	00000073          	ecall
    80005738:	00813403          	ld	s0,8(sp)
    8000573c:	01010113          	addi	sp,sp,16
    80005740:	00008067          	ret

0000000080005744 <_ZN6ThreadD1Ev>:

Thread::Thread(void (*body)(void*), void* arg): handle(nullptr), body(body), arg(arg) {}

Thread::Thread(): handle(nullptr), body(wrapper), arg(this) {}

Thread::~Thread() {}
    80005744:	ff010113          	addi	sp,sp,-16
    80005748:	00813423          	sd	s0,8(sp)
    8000574c:	01010413          	addi	s0,sp,16
    80005750:	00003797          	auipc	a5,0x3
    80005754:	04078793          	addi	a5,a5,64 # 80008790 <_ZTV6Thread+0x10>
    80005758:	00f53023          	sd	a5,0(a0) # 1000 <_entry-0x7ffff000>
    8000575c:	00813403          	ld	s0,8(sp)
    80005760:	01010113          	addi	sp,sp,16
    80005764:	00008067          	ret

0000000080005768 <_ZN6Thread7wrapperEPv>:

int Thread::start(){
    return thread_create(&handle, body, arg);
}

void Thread::wrapper(void* arg){
    80005768:	ff010113          	addi	sp,sp,-16
    8000576c:	00113423          	sd	ra,8(sp)
    80005770:	00813023          	sd	s0,0(sp)
    80005774:	01010413          	addi	s0,sp,16
    Thread* thread = (Thread*)arg;
    thread->run();
    80005778:	00053783          	ld	a5,0(a0)
    8000577c:	0007b783          	ld	a5,0(a5)
    80005780:	000780e7          	jalr	a5
}
    80005784:	00813083          	ld	ra,8(sp)
    80005788:	00013403          	ld	s0,0(sp)
    8000578c:	01010113          	addi	sp,sp,16
    80005790:	00008067          	ret

0000000080005794 <_ZN9SemaphoreD1Ev>:

Semaphore::Semaphore(int value){
    sem_open(&handle, value);
}

Semaphore::~Semaphore(){
    80005794:	ff010113          	addi	sp,sp,-16
    80005798:	00113423          	sd	ra,8(sp)
    8000579c:	00813023          	sd	s0,0(sp)
    800057a0:	01010413          	addi	s0,sp,16
    800057a4:	00003797          	auipc	a5,0x3
    800057a8:	01478793          	addi	a5,a5,20 # 800087b8 <_ZTV9Semaphore+0x10>
    800057ac:	00f53023          	sd	a5,0(a0)
    sem_close(handle);
    800057b0:	00853503          	ld	a0,8(a0)
    800057b4:	00000097          	auipc	ra,0x0
    800057b8:	e90080e7          	jalr	-368(ra) # 80005644 <_Z9sem_closeP4_sem>
}
    800057bc:	00813083          	ld	ra,8(sp)
    800057c0:	00013403          	ld	s0,0(sp)
    800057c4:	01010113          	addi	sp,sp,16
    800057c8:	00008067          	ret

00000000800057cc <_Znwm>:
{
    800057cc:	ff010113          	addi	sp,sp,-16
    800057d0:	00113423          	sd	ra,8(sp)
    800057d4:	00813023          	sd	s0,0(sp)
    800057d8:	01010413          	addi	s0,sp,16
    return mem_alloc(size);
    800057dc:	00000097          	auipc	ra,0x0
    800057e0:	c98080e7          	jalr	-872(ra) # 80005474 <_Z9mem_allocm>
}
    800057e4:	00813083          	ld	ra,8(sp)
    800057e8:	00013403          	ld	s0,0(sp)
    800057ec:	01010113          	addi	sp,sp,16
    800057f0:	00008067          	ret

00000000800057f4 <_Znam>:
{
    800057f4:	ff010113          	addi	sp,sp,-16
    800057f8:	00113423          	sd	ra,8(sp)
    800057fc:	00813023          	sd	s0,0(sp)
    80005800:	01010413          	addi	s0,sp,16
    return mem_alloc(size);
    80005804:	00000097          	auipc	ra,0x0
    80005808:	c70080e7          	jalr	-912(ra) # 80005474 <_Z9mem_allocm>
}
    8000580c:	00813083          	ld	ra,8(sp)
    80005810:	00013403          	ld	s0,0(sp)
    80005814:	01010113          	addi	sp,sp,16
    80005818:	00008067          	ret

000000008000581c <_ZdlPv>:
{
    8000581c:	ff010113          	addi	sp,sp,-16
    80005820:	00113423          	sd	ra,8(sp)
    80005824:	00813023          	sd	s0,0(sp)
    80005828:	01010413          	addi	s0,sp,16
    mem_free(ptr);
    8000582c:	00000097          	auipc	ra,0x0
    80005830:	c88080e7          	jalr	-888(ra) # 800054b4 <_Z8mem_freePv>
}
    80005834:	00813083          	ld	ra,8(sp)
    80005838:	00013403          	ld	s0,0(sp)
    8000583c:	01010113          	addi	sp,sp,16
    80005840:	00008067          	ret

0000000080005844 <_ZN6ThreadD0Ev>:
Thread::~Thread() {}
    80005844:	fe010113          	addi	sp,sp,-32
    80005848:	00113c23          	sd	ra,24(sp)
    8000584c:	00813823          	sd	s0,16(sp)
    80005850:	00913423          	sd	s1,8(sp)
    80005854:	02010413          	addi	s0,sp,32
    80005858:	00050493          	mv	s1,a0
    8000585c:	00000097          	auipc	ra,0x0
    80005860:	ee8080e7          	jalr	-280(ra) # 80005744 <_ZN6ThreadD1Ev>
    80005864:	00048513          	mv	a0,s1
    80005868:	00000097          	auipc	ra,0x0
    8000586c:	fb4080e7          	jalr	-76(ra) # 8000581c <_ZdlPv>
    80005870:	01813083          	ld	ra,24(sp)
    80005874:	01013403          	ld	s0,16(sp)
    80005878:	00813483          	ld	s1,8(sp)
    8000587c:	02010113          	addi	sp,sp,32
    80005880:	00008067          	ret

0000000080005884 <_ZN9SemaphoreD0Ev>:
Semaphore::~Semaphore(){
    80005884:	fe010113          	addi	sp,sp,-32
    80005888:	00113c23          	sd	ra,24(sp)
    8000588c:	00813823          	sd	s0,16(sp)
    80005890:	00913423          	sd	s1,8(sp)
    80005894:	02010413          	addi	s0,sp,32
    80005898:	00050493          	mv	s1,a0
}
    8000589c:	00000097          	auipc	ra,0x0
    800058a0:	ef8080e7          	jalr	-264(ra) # 80005794 <_ZN9SemaphoreD1Ev>
    800058a4:	00048513          	mv	a0,s1
    800058a8:	00000097          	auipc	ra,0x0
    800058ac:	f74080e7          	jalr	-140(ra) # 8000581c <_ZdlPv>
    800058b0:	01813083          	ld	ra,24(sp)
    800058b4:	01013403          	ld	s0,16(sp)
    800058b8:	00813483          	ld	s1,8(sp)
    800058bc:	02010113          	addi	sp,sp,32
    800058c0:	00008067          	ret

00000000800058c4 <_ZdaPv>:
void operator delete[](void* ptr){
    800058c4:	ff010113          	addi	sp,sp,-16
    800058c8:	00113423          	sd	ra,8(sp)
    800058cc:	00813023          	sd	s0,0(sp)
    800058d0:	01010413          	addi	s0,sp,16
    mem_free(ptr);
    800058d4:	00000097          	auipc	ra,0x0
    800058d8:	be0080e7          	jalr	-1056(ra) # 800054b4 <_Z8mem_freePv>
}
    800058dc:	00813083          	ld	ra,8(sp)
    800058e0:	00013403          	ld	s0,0(sp)
    800058e4:	01010113          	addi	sp,sp,16
    800058e8:	00008067          	ret

00000000800058ec <_ZN6ThreadC1EPFvPvES0_>:
Thread::Thread(void (*body)(void*), void* arg): handle(nullptr), body(body), arg(arg) {}
    800058ec:	ff010113          	addi	sp,sp,-16
    800058f0:	00813423          	sd	s0,8(sp)
    800058f4:	01010413          	addi	s0,sp,16
    800058f8:	00003797          	auipc	a5,0x3
    800058fc:	e9878793          	addi	a5,a5,-360 # 80008790 <_ZTV6Thread+0x10>
    80005900:	00f53023          	sd	a5,0(a0)
    80005904:	00053423          	sd	zero,8(a0)
    80005908:	00b53823          	sd	a1,16(a0)
    8000590c:	00c53c23          	sd	a2,24(a0)
    80005910:	00813403          	ld	s0,8(sp)
    80005914:	01010113          	addi	sp,sp,16
    80005918:	00008067          	ret

000000008000591c <_ZN6ThreadC1Ev>:
Thread::Thread(): handle(nullptr), body(wrapper), arg(this) {}
    8000591c:	ff010113          	addi	sp,sp,-16
    80005920:	00813423          	sd	s0,8(sp)
    80005924:	01010413          	addi	s0,sp,16
    80005928:	00003797          	auipc	a5,0x3
    8000592c:	e6878793          	addi	a5,a5,-408 # 80008790 <_ZTV6Thread+0x10>
    80005930:	00f53023          	sd	a5,0(a0)
    80005934:	00053423          	sd	zero,8(a0)
    80005938:	00000797          	auipc	a5,0x0
    8000593c:	e3078793          	addi	a5,a5,-464 # 80005768 <_ZN6Thread7wrapperEPv>
    80005940:	00f53823          	sd	a5,16(a0)
    80005944:	00a53c23          	sd	a0,24(a0)
    80005948:	00813403          	ld	s0,8(sp)
    8000594c:	01010113          	addi	sp,sp,16
    80005950:	00008067          	ret

0000000080005954 <_ZN6Thread5startEv>:
int Thread::start(){
    80005954:	ff010113          	addi	sp,sp,-16
    80005958:	00113423          	sd	ra,8(sp)
    8000595c:	00813023          	sd	s0,0(sp)
    80005960:	01010413          	addi	s0,sp,16
    return thread_create(&handle, body, arg);
    80005964:	01853603          	ld	a2,24(a0)
    80005968:	01053583          	ld	a1,16(a0)
    8000596c:	00850513          	addi	a0,a0,8
    80005970:	00000097          	auipc	ra,0x0
    80005974:	bd0080e7          	jalr	-1072(ra) # 80005540 <_Z13thread_createPP7_threadPFvPvES2_>
}
    80005978:	00813083          	ld	ra,8(sp)
    8000597c:	00013403          	ld	s0,0(sp)
    80005980:	01010113          	addi	sp,sp,16
    80005984:	00008067          	ret

0000000080005988 <_ZN6Thread8dispatchEv>:
void Thread::dispatch(){
    80005988:	ff010113          	addi	sp,sp,-16
    8000598c:	00113423          	sd	ra,8(sp)
    80005990:	00813023          	sd	s0,0(sp)
    80005994:	01010413          	addi	s0,sp,16
    thread_dispatch();
    80005998:	00000097          	auipc	ra,0x0
    8000599c:	c54080e7          	jalr	-940(ra) # 800055ec <_Z15thread_dispatchv>
}
    800059a0:	00813083          	ld	ra,8(sp)
    800059a4:	00013403          	ld	s0,0(sp)
    800059a8:	01010113          	addi	sp,sp,16
    800059ac:	00008067          	ret

00000000800059b0 <_ZN6Thread5sleepEm>:
int Thread::sleep(time_t time){
    800059b0:	ff010113          	addi	sp,sp,-16
    800059b4:	00813423          	sd	s0,8(sp)
    800059b8:	01010413          	addi	s0,sp,16
}
    800059bc:	00000513          	li	a0,0
    800059c0:	00813403          	ld	s0,8(sp)
    800059c4:	01010113          	addi	sp,sp,16
    800059c8:	00008067          	ret

00000000800059cc <_ZN9SemaphoreC1Ei>:
Semaphore::Semaphore(int value){
    800059cc:	ff010113          	addi	sp,sp,-16
    800059d0:	00113423          	sd	ra,8(sp)
    800059d4:	00813023          	sd	s0,0(sp)
    800059d8:	01010413          	addi	s0,sp,16
    800059dc:	00003797          	auipc	a5,0x3
    800059e0:	ddc78793          	addi	a5,a5,-548 # 800087b8 <_ZTV9Semaphore+0x10>
    800059e4:	00f53023          	sd	a5,0(a0)
    sem_open(&handle, value);
    800059e8:	00850513          	addi	a0,a0,8
    800059ec:	00000097          	auipc	ra,0x0
    800059f0:	c24080e7          	jalr	-988(ra) # 80005610 <_Z8sem_openPP4_semj>
}
    800059f4:	00813083          	ld	ra,8(sp)
    800059f8:	00013403          	ld	s0,0(sp)
    800059fc:	01010113          	addi	sp,sp,16
    80005a00:	00008067          	ret

0000000080005a04 <_ZN9Semaphore4waitEv>:

int Semaphore::wait(){
    80005a04:	ff010113          	addi	sp,sp,-16
    80005a08:	00113423          	sd	ra,8(sp)
    80005a0c:	00813023          	sd	s0,0(sp)
    80005a10:	01010413          	addi	s0,sp,16
    return sem_wait(handle);
    80005a14:	00853503          	ld	a0,8(a0)
    80005a18:	00000097          	auipc	ra,0x0
    80005a1c:	c5c080e7          	jalr	-932(ra) # 80005674 <_Z8sem_waitP4_sem>
}
    80005a20:	00813083          	ld	ra,8(sp)
    80005a24:	00013403          	ld	s0,0(sp)
    80005a28:	01010113          	addi	sp,sp,16
    80005a2c:	00008067          	ret

0000000080005a30 <_ZN9Semaphore6signalEv>:

int Semaphore::signal(){
    80005a30:	ff010113          	addi	sp,sp,-16
    80005a34:	00113423          	sd	ra,8(sp)
    80005a38:	00813023          	sd	s0,0(sp)
    80005a3c:	01010413          	addi	s0,sp,16
    return sem_signal(handle);
    80005a40:	00853503          	ld	a0,8(a0)
    80005a44:	00000097          	auipc	ra,0x0
    80005a48:	c60080e7          	jalr	-928(ra) # 800056a4 <_Z10sem_signalP4_sem>
}
    80005a4c:	00813083          	ld	ra,8(sp)
    80005a50:	00013403          	ld	s0,0(sp)
    80005a54:	01010113          	addi	sp,sp,16
    80005a58:	00008067          	ret

0000000080005a5c <_ZN7Console4getcEv>:

char Console::getc() {
    80005a5c:	ff010113          	addi	sp,sp,-16
    80005a60:	00113423          	sd	ra,8(sp)
    80005a64:	00813023          	sd	s0,0(sp)
    80005a68:	01010413          	addi	s0,sp,16
    return ::getc();  
    80005a6c:	00000097          	auipc	ra,0x0
    80005a70:	c84080e7          	jalr	-892(ra) # 800056f0 <_Z4getcv>
}
    80005a74:	00813083          	ld	ra,8(sp)
    80005a78:	00013403          	ld	s0,0(sp)
    80005a7c:	01010113          	addi	sp,sp,16
    80005a80:	00008067          	ret

0000000080005a84 <_ZN7Console4putcEc>:

void Console::putc(char c) {
    80005a84:	ff010113          	addi	sp,sp,-16
    80005a88:	00113423          	sd	ra,8(sp)
    80005a8c:	00813023          	sd	s0,0(sp)
    80005a90:	01010413          	addi	s0,sp,16
    ::putc(c);        
    80005a94:	00000097          	auipc	ra,0x0
    80005a98:	c88080e7          	jalr	-888(ra) # 8000571c <_Z4putcc>
    80005a9c:	00813083          	ld	ra,8(sp)
    80005aa0:	00013403          	ld	s0,0(sp)
    80005aa4:	01010113          	addi	sp,sp,16
    80005aa8:	00008067          	ret

0000000080005aac <_ZN6Thread3runEv>:
        thread_t handle;
        void (*body)(void*);
        void* arg;
    protected:
        Thread();
        virtual void run(){};
    80005aac:	ff010113          	addi	sp,sp,-16
    80005ab0:	00813423          	sd	s0,8(sp)
    80005ab4:	01010413          	addi	s0,sp,16
    80005ab8:	00813403          	ld	s0,8(sp)
    80005abc:	01010113          	addi	sp,sp,16
    80005ac0:	00008067          	ret

0000000080005ac4 <_ZN3TCB13threadWrapperEv>:

    TCB::contextSwitch(&old->context, &running->context);
}

void TCB::threadWrapper()
{
    80005ac4:	ff010113          	addi	sp,sp,-16
    80005ac8:	00113423          	sd	ra,8(sp)
    80005acc:	00813023          	sd	s0,0(sp)
    80005ad0:	01010413          	addi	s0,sp,16
    Riscv::popSppSpie();
    80005ad4:	fffff097          	auipc	ra,0xfffff
    80005ad8:	264080e7          	jalr	612(ra) # 80004d38 <_ZN5Riscv10popSppSpieEv>
    running->body(running->arg);
    80005adc:	00005797          	auipc	a5,0x5
    80005ae0:	b247b783          	ld	a5,-1244(a5) # 8000a600 <_ZN3TCB7runningE>
    80005ae4:	0007b703          	ld	a4,0(a5)
    80005ae8:	0087b503          	ld	a0,8(a5)
    80005aec:	000700e7          	jalr	a4
    thread_exit();
    80005af0:	00000097          	auipc	ra,0x0
    80005af4:	ad0080e7          	jalr	-1328(ra) # 800055c0 <_Z11thread_exitv>
}
    80005af8:	00813083          	ld	ra,8(sp)
    80005afc:	00013403          	ld	s0,0(sp)
    80005b00:	01010113          	addi	sp,sp,16
    80005b04:	00008067          	ret

0000000080005b08 <_ZN3TCBC1EPFvPvES0_Pm>:
            })
    80005b08:	00b53023          	sd	a1,0(a0)
    80005b0c:	00c53423          	sd	a2,8(a0)
            stack(body != nullptr ? stack : nullptr),
    80005b10:	06058263          	beqz	a1,80005b74 <_ZN3TCBC1EPFvPvES0_Pm+0x6c>
    80005b14:	00068793          	mv	a5,a3
            })
    80005b18:	00f53823          	sd	a5,16(a0)
    80005b1c:	00000797          	auipc	a5,0x0
    80005b20:	fa878793          	addi	a5,a5,-88 # 80005ac4 <_ZN3TCB13threadWrapperEv>
    80005b24:	00f53c23          	sd	a5,24(a0)
                stack != nullptr ? (uint64)((char*)stack + DEFAULT_STACK_SIZE) : 0
    80005b28:	04068a63          	beqz	a3,80005b7c <_ZN3TCBC1EPFvPvES0_Pm+0x74>
    80005b2c:	000017b7          	lui	a5,0x1
    80005b30:	00f686b3          	add	a3,a3,a5
            })
    80005b34:	02d53023          	sd	a3,32(a0)
    80005b38:	00200793          	li	a5,2
    80005b3c:	02f53423          	sd	a5,40(a0)
    80005b40:	02050823          	sb	zero,48(a0)
    80005b44:	020508a3          	sb	zero,49(a0)
        if (body != nullptr) { Scheduler::put(this); }
    80005b48:	02058e63          	beqz	a1,80005b84 <_ZN3TCBC1EPFvPvES0_Pm+0x7c>
TCB::TCB(Body body, void* arg, uint64 *stack) :
    80005b4c:	ff010113          	addi	sp,sp,-16
    80005b50:	00113423          	sd	ra,8(sp)
    80005b54:	00813023          	sd	s0,0(sp)
    80005b58:	01010413          	addi	s0,sp,16
        if (body != nullptr) { Scheduler::put(this); }
    80005b5c:	fffff097          	auipc	ra,0xfffff
    80005b60:	5b8080e7          	jalr	1464(ra) # 80005114 <_ZN9Scheduler3putEP3TCB>
    }
    80005b64:	00813083          	ld	ra,8(sp)
    80005b68:	00013403          	ld	s0,0(sp)
    80005b6c:	01010113          	addi	sp,sp,16
    80005b70:	00008067          	ret
            stack(body != nullptr ? stack : nullptr),
    80005b74:	00000793          	li	a5,0
    80005b78:	fa1ff06f          	j	80005b18 <_ZN3TCBC1EPFvPvES0_Pm+0x10>
                stack != nullptr ? (uint64)((char*)stack + DEFAULT_STACK_SIZE) : 0
    80005b7c:	00000693          	li	a3,0
    80005b80:	fb5ff06f          	j	80005b34 <_ZN3TCBC1EPFvPvES0_Pm+0x2c>
    80005b84:	00008067          	ret

0000000080005b88 <_ZN3TCB12createThreadEPFvPvES0_Pm>:
{
    80005b88:	fd010113          	addi	sp,sp,-48
    80005b8c:	02113423          	sd	ra,40(sp)
    80005b90:	02813023          	sd	s0,32(sp)
    80005b94:	00913c23          	sd	s1,24(sp)
    80005b98:	01213823          	sd	s2,16(sp)
    80005b9c:	01313423          	sd	s3,8(sp)
    80005ba0:	01413023          	sd	s4,0(sp)
    80005ba4:	03010413          	addi	s0,sp,48
    80005ba8:	00050913          	mv	s2,a0
    80005bac:	00058993          	mv	s3,a1
    80005bb0:	00060a13          	mv	s4,a2
    return new TCB(body, arg, stack);
    80005bb4:	03800513          	li	a0,56
    80005bb8:	00000097          	auipc	ra,0x0
    80005bbc:	c14080e7          	jalr	-1004(ra) # 800057cc <_Znwm>
    80005bc0:	00050493          	mv	s1,a0
    80005bc4:	000a0693          	mv	a3,s4
    80005bc8:	00098613          	mv	a2,s3
    80005bcc:	00090593          	mv	a1,s2
    80005bd0:	00000097          	auipc	ra,0x0
    80005bd4:	f38080e7          	jalr	-200(ra) # 80005b08 <_ZN3TCBC1EPFvPvES0_Pm>
    80005bd8:	0200006f          	j	80005bf8 <_ZN3TCB12createThreadEPFvPvES0_Pm+0x70>
    80005bdc:	00050913          	mv	s2,a0
    80005be0:	00048513          	mv	a0,s1
    80005be4:	00000097          	auipc	ra,0x0
    80005be8:	c38080e7          	jalr	-968(ra) # 8000581c <_ZdlPv>
    80005bec:	00090513          	mv	a0,s2
    80005bf0:	00006097          	auipc	ra,0x6
    80005bf4:	b18080e7          	jalr	-1256(ra) # 8000b708 <_Unwind_Resume>
}
    80005bf8:	00048513          	mv	a0,s1
    80005bfc:	02813083          	ld	ra,40(sp)
    80005c00:	02013403          	ld	s0,32(sp)
    80005c04:	01813483          	ld	s1,24(sp)
    80005c08:	01013903          	ld	s2,16(sp)
    80005c0c:	00813983          	ld	s3,8(sp)
    80005c10:	00013a03          	ld	s4,0(sp)
    80005c14:	03010113          	addi	sp,sp,48
    80005c18:	00008067          	ret

0000000080005c1c <_ZN3TCB8dispatchEv>:
{
    80005c1c:	fe010113          	addi	sp,sp,-32
    80005c20:	00113c23          	sd	ra,24(sp)
    80005c24:	00813823          	sd	s0,16(sp)
    80005c28:	00913423          	sd	s1,8(sp)
    80005c2c:	02010413          	addi	s0,sp,32
    TCB *old = running;
    80005c30:	00005497          	auipc	s1,0x5
    80005c34:	9d04b483          	ld	s1,-1584(s1) # 8000a600 <_ZN3TCB7runningE>
class TCB
{
public:
    ~TCB() { delete stack; }

    bool isFinished() const { return finished; }
    80005c38:	0304c783          	lbu	a5,48(s1)
    if (!old->isFinished() && !old->isBlocked()) { Scheduler::put(old); }
    80005c3c:	00079663          	bnez	a5,80005c48 <_ZN3TCB8dispatchEv+0x2c>

    void setFinished(bool value) { finished = value; }

    
    bool isBlocked() const { return blocked; }
    80005c40:	0314c783          	lbu	a5,49(s1)
    80005c44:	02078c63          	beqz	a5,80005c7c <_ZN3TCB8dispatchEv+0x60>
    running = Scheduler::get();
    80005c48:	fffff097          	auipc	ra,0xfffff
    80005c4c:	464080e7          	jalr	1124(ra) # 800050ac <_ZN9Scheduler3getEv>
    80005c50:	00005797          	auipc	a5,0x5
    80005c54:	9aa7b823          	sd	a0,-1616(a5) # 8000a600 <_ZN3TCB7runningE>
    TCB::contextSwitch(&old->context, &running->context);
    80005c58:	01850593          	addi	a1,a0,24
    80005c5c:	01848513          	addi	a0,s1,24
    80005c60:	ffffb097          	auipc	ra,0xffffb
    80005c64:	3a0080e7          	jalr	928(ra) # 80001000 <_ZN3TCB13contextSwitchEPNS_7ContextES1_>
}
    80005c68:	01813083          	ld	ra,24(sp)
    80005c6c:	01013403          	ld	s0,16(sp)
    80005c70:	00813483          	ld	s1,8(sp)
    80005c74:	02010113          	addi	sp,sp,32
    80005c78:	00008067          	ret
    if (!old->isFinished() && !old->isBlocked()) { Scheduler::put(old); }
    80005c7c:	00048513          	mv	a0,s1
    80005c80:	fffff097          	auipc	ra,0xfffff
    80005c84:	494080e7          	jalr	1172(ra) # 80005114 <_ZN9Scheduler3putEP3TCB>
    80005c88:	fc1ff06f          	j	80005c48 <_ZN3TCB8dispatchEv+0x2c>

0000000080005c8c <_ZN3TCB4exitEv>:

void TCB::exit()
{
    80005c8c:	ff010113          	addi	sp,sp,-16
    80005c90:	00113423          	sd	ra,8(sp)
    80005c94:	00813023          	sd	s0,0(sp)
    80005c98:	01010413          	addi	s0,sp,16
    if(running->body)
    80005c9c:	00005797          	auipc	a5,0x5
    80005ca0:	9647b783          	ld	a5,-1692(a5) # 8000a600 <_ZN3TCB7runningE>
    80005ca4:	0007b703          	ld	a4,0(a5)
    80005ca8:	00070663          	beqz	a4,80005cb4 <_ZN3TCB4exitEv+0x28>
    void setFinished(bool value) { finished = value; }
    80005cac:	00100713          	li	a4,1
    80005cb0:	02e78823          	sb	a4,48(a5)
        running->setFinished(true);
    dispatch();
    80005cb4:	00000097          	auipc	ra,0x0
    80005cb8:	f68080e7          	jalr	-152(ra) # 80005c1c <_ZN3TCB8dispatchEv>
    80005cbc:	00813083          	ld	ra,8(sp)
    80005cc0:	00013403          	ld	s0,0(sp)
    80005cc4:	01010113          	addi	sp,sp,16
    80005cc8:	00008067          	ret

0000000080005ccc <start>:
    80005ccc:	ff010113          	addi	sp,sp,-16
    80005cd0:	00813423          	sd	s0,8(sp)
    80005cd4:	01010413          	addi	s0,sp,16
    80005cd8:	300027f3          	csrr	a5,mstatus
    80005cdc:	ffffe737          	lui	a4,0xffffe
    80005ce0:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff2f5f>
    80005ce4:	00e7f7b3          	and	a5,a5,a4
    80005ce8:	00001737          	lui	a4,0x1
    80005cec:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80005cf0:	00e7e7b3          	or	a5,a5,a4
    80005cf4:	30079073          	csrw	mstatus,a5
    80005cf8:	00000797          	auipc	a5,0x0
    80005cfc:	16078793          	addi	a5,a5,352 # 80005e58 <system_main>
    80005d00:	34179073          	csrw	mepc,a5
    80005d04:	00000793          	li	a5,0
    80005d08:	18079073          	csrw	satp,a5
    80005d0c:	000107b7          	lui	a5,0x10
    80005d10:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80005d14:	30279073          	csrw	medeleg,a5
    80005d18:	30379073          	csrw	mideleg,a5
    80005d1c:	104027f3          	csrr	a5,sie
    80005d20:	2227e793          	ori	a5,a5,546
    80005d24:	10479073          	csrw	sie,a5
    80005d28:	fff00793          	li	a5,-1
    80005d2c:	00a7d793          	srli	a5,a5,0xa
    80005d30:	3b079073          	csrw	pmpaddr0,a5
    80005d34:	00f00793          	li	a5,15
    80005d38:	3a079073          	csrw	pmpcfg0,a5
    80005d3c:	f14027f3          	csrr	a5,mhartid
    80005d40:	0200c737          	lui	a4,0x200c
    80005d44:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80005d48:	0007869b          	sext.w	a3,a5
    80005d4c:	00269713          	slli	a4,a3,0x2
    80005d50:	000f4637          	lui	a2,0xf4
    80005d54:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80005d58:	00d70733          	add	a4,a4,a3
    80005d5c:	0037979b          	slliw	a5,a5,0x3
    80005d60:	020046b7          	lui	a3,0x2004
    80005d64:	00d787b3          	add	a5,a5,a3
    80005d68:	00c585b3          	add	a1,a1,a2
    80005d6c:	00371693          	slli	a3,a4,0x3
    80005d70:	00005717          	auipc	a4,0x5
    80005d74:	8d070713          	addi	a4,a4,-1840 # 8000a640 <timer_scratch>
    80005d78:	00b7b023          	sd	a1,0(a5)
    80005d7c:	00d70733          	add	a4,a4,a3
    80005d80:	00f73c23          	sd	a5,24(a4)
    80005d84:	02c73023          	sd	a2,32(a4)
    80005d88:	34071073          	csrw	mscratch,a4
    80005d8c:	00000797          	auipc	a5,0x0
    80005d90:	6e478793          	addi	a5,a5,1764 # 80006470 <timervec>
    80005d94:	30579073          	csrw	mtvec,a5
    80005d98:	300027f3          	csrr	a5,mstatus
    80005d9c:	0087e793          	ori	a5,a5,8
    80005da0:	30079073          	csrw	mstatus,a5
    80005da4:	304027f3          	csrr	a5,mie
    80005da8:	0807e793          	ori	a5,a5,128
    80005dac:	30479073          	csrw	mie,a5
    80005db0:	f14027f3          	csrr	a5,mhartid
    80005db4:	0007879b          	sext.w	a5,a5
    80005db8:	00078213          	mv	tp,a5
    80005dbc:	30200073          	mret
    80005dc0:	00813403          	ld	s0,8(sp)
    80005dc4:	01010113          	addi	sp,sp,16
    80005dc8:	00008067          	ret

0000000080005dcc <timerinit>:
    80005dcc:	ff010113          	addi	sp,sp,-16
    80005dd0:	00813423          	sd	s0,8(sp)
    80005dd4:	01010413          	addi	s0,sp,16
    80005dd8:	f14027f3          	csrr	a5,mhartid
    80005ddc:	0200c737          	lui	a4,0x200c
    80005de0:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80005de4:	0007869b          	sext.w	a3,a5
    80005de8:	00269713          	slli	a4,a3,0x2
    80005dec:	000f4637          	lui	a2,0xf4
    80005df0:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80005df4:	00d70733          	add	a4,a4,a3
    80005df8:	0037979b          	slliw	a5,a5,0x3
    80005dfc:	020046b7          	lui	a3,0x2004
    80005e00:	00d787b3          	add	a5,a5,a3
    80005e04:	00c585b3          	add	a1,a1,a2
    80005e08:	00371693          	slli	a3,a4,0x3
    80005e0c:	00005717          	auipc	a4,0x5
    80005e10:	83470713          	addi	a4,a4,-1996 # 8000a640 <timer_scratch>
    80005e14:	00b7b023          	sd	a1,0(a5)
    80005e18:	00d70733          	add	a4,a4,a3
    80005e1c:	00f73c23          	sd	a5,24(a4)
    80005e20:	02c73023          	sd	a2,32(a4)
    80005e24:	34071073          	csrw	mscratch,a4
    80005e28:	00000797          	auipc	a5,0x0
    80005e2c:	64878793          	addi	a5,a5,1608 # 80006470 <timervec>
    80005e30:	30579073          	csrw	mtvec,a5
    80005e34:	300027f3          	csrr	a5,mstatus
    80005e38:	0087e793          	ori	a5,a5,8
    80005e3c:	30079073          	csrw	mstatus,a5
    80005e40:	304027f3          	csrr	a5,mie
    80005e44:	0807e793          	ori	a5,a5,128
    80005e48:	30479073          	csrw	mie,a5
    80005e4c:	00813403          	ld	s0,8(sp)
    80005e50:	01010113          	addi	sp,sp,16
    80005e54:	00008067          	ret

0000000080005e58 <system_main>:
    80005e58:	fe010113          	addi	sp,sp,-32
    80005e5c:	00813823          	sd	s0,16(sp)
    80005e60:	00913423          	sd	s1,8(sp)
    80005e64:	00113c23          	sd	ra,24(sp)
    80005e68:	02010413          	addi	s0,sp,32
    80005e6c:	00000097          	auipc	ra,0x0
    80005e70:	0c4080e7          	jalr	196(ra) # 80005f30 <cpuid>
    80005e74:	00004497          	auipc	s1,0x4
    80005e78:	79448493          	addi	s1,s1,1940 # 8000a608 <started>
    80005e7c:	02050263          	beqz	a0,80005ea0 <system_main+0x48>
    80005e80:	0004a783          	lw	a5,0(s1)
    80005e84:	0007879b          	sext.w	a5,a5
    80005e88:	fe078ce3          	beqz	a5,80005e80 <system_main+0x28>
    80005e8c:	0ff0000f          	fence
    80005e90:	00003517          	auipc	a0,0x3
    80005e94:	96850513          	addi	a0,a0,-1688 # 800087f8 <_ZTV9Semaphore+0x50>
    80005e98:	00001097          	auipc	ra,0x1
    80005e9c:	a74080e7          	jalr	-1420(ra) # 8000690c <panic>
    80005ea0:	00001097          	auipc	ra,0x1
    80005ea4:	9c8080e7          	jalr	-1592(ra) # 80006868 <consoleinit>
    80005ea8:	00001097          	auipc	ra,0x1
    80005eac:	154080e7          	jalr	340(ra) # 80006ffc <printfinit>
    80005eb0:	00002517          	auipc	a0,0x2
    80005eb4:	64850513          	addi	a0,a0,1608 # 800084f8 <_ZTV7WorkerD+0x168>
    80005eb8:	00001097          	auipc	ra,0x1
    80005ebc:	ab0080e7          	jalr	-1360(ra) # 80006968 <__printf>
    80005ec0:	00003517          	auipc	a0,0x3
    80005ec4:	90850513          	addi	a0,a0,-1784 # 800087c8 <_ZTV9Semaphore+0x20>
    80005ec8:	00001097          	auipc	ra,0x1
    80005ecc:	aa0080e7          	jalr	-1376(ra) # 80006968 <__printf>
    80005ed0:	00002517          	auipc	a0,0x2
    80005ed4:	62850513          	addi	a0,a0,1576 # 800084f8 <_ZTV7WorkerD+0x168>
    80005ed8:	00001097          	auipc	ra,0x1
    80005edc:	a90080e7          	jalr	-1392(ra) # 80006968 <__printf>
    80005ee0:	00001097          	auipc	ra,0x1
    80005ee4:	4a8080e7          	jalr	1192(ra) # 80007388 <kinit>
    80005ee8:	00000097          	auipc	ra,0x0
    80005eec:	148080e7          	jalr	328(ra) # 80006030 <trapinit>
    80005ef0:	00000097          	auipc	ra,0x0
    80005ef4:	16c080e7          	jalr	364(ra) # 8000605c <trapinithart>
    80005ef8:	00000097          	auipc	ra,0x0
    80005efc:	5b8080e7          	jalr	1464(ra) # 800064b0 <plicinit>
    80005f00:	00000097          	auipc	ra,0x0
    80005f04:	5d8080e7          	jalr	1496(ra) # 800064d8 <plicinithart>
    80005f08:	00000097          	auipc	ra,0x0
    80005f0c:	078080e7          	jalr	120(ra) # 80005f80 <userinit>
    80005f10:	0ff0000f          	fence
    80005f14:	00100793          	li	a5,1
    80005f18:	00003517          	auipc	a0,0x3
    80005f1c:	8c850513          	addi	a0,a0,-1848 # 800087e0 <_ZTV9Semaphore+0x38>
    80005f20:	00f4a023          	sw	a5,0(s1)
    80005f24:	00001097          	auipc	ra,0x1
    80005f28:	a44080e7          	jalr	-1468(ra) # 80006968 <__printf>
    80005f2c:	0000006f          	j	80005f2c <system_main+0xd4>

0000000080005f30 <cpuid>:
    80005f30:	ff010113          	addi	sp,sp,-16
    80005f34:	00813423          	sd	s0,8(sp)
    80005f38:	01010413          	addi	s0,sp,16
    80005f3c:	00020513          	mv	a0,tp
    80005f40:	00813403          	ld	s0,8(sp)
    80005f44:	0005051b          	sext.w	a0,a0
    80005f48:	01010113          	addi	sp,sp,16
    80005f4c:	00008067          	ret

0000000080005f50 <mycpu>:
    80005f50:	ff010113          	addi	sp,sp,-16
    80005f54:	00813423          	sd	s0,8(sp)
    80005f58:	01010413          	addi	s0,sp,16
    80005f5c:	00020793          	mv	a5,tp
    80005f60:	00813403          	ld	s0,8(sp)
    80005f64:	0007879b          	sext.w	a5,a5
    80005f68:	00779793          	slli	a5,a5,0x7
    80005f6c:	00005517          	auipc	a0,0x5
    80005f70:	70450513          	addi	a0,a0,1796 # 8000b670 <cpus>
    80005f74:	00f50533          	add	a0,a0,a5
    80005f78:	01010113          	addi	sp,sp,16
    80005f7c:	00008067          	ret

0000000080005f80 <userinit>:
    80005f80:	ff010113          	addi	sp,sp,-16
    80005f84:	00813423          	sd	s0,8(sp)
    80005f88:	01010413          	addi	s0,sp,16
    80005f8c:	00813403          	ld	s0,8(sp)
    80005f90:	01010113          	addi	sp,sp,16
    80005f94:	fffff317          	auipc	t1,0xfffff
    80005f98:	89c30067          	jr	-1892(t1) # 80004830 <main>

0000000080005f9c <either_copyout>:
    80005f9c:	ff010113          	addi	sp,sp,-16
    80005fa0:	00813023          	sd	s0,0(sp)
    80005fa4:	00113423          	sd	ra,8(sp)
    80005fa8:	01010413          	addi	s0,sp,16
    80005fac:	02051663          	bnez	a0,80005fd8 <either_copyout+0x3c>
    80005fb0:	00058513          	mv	a0,a1
    80005fb4:	00060593          	mv	a1,a2
    80005fb8:	0006861b          	sext.w	a2,a3
    80005fbc:	00002097          	auipc	ra,0x2
    80005fc0:	c58080e7          	jalr	-936(ra) # 80007c14 <__memmove>
    80005fc4:	00813083          	ld	ra,8(sp)
    80005fc8:	00013403          	ld	s0,0(sp)
    80005fcc:	00000513          	li	a0,0
    80005fd0:	01010113          	addi	sp,sp,16
    80005fd4:	00008067          	ret
    80005fd8:	00003517          	auipc	a0,0x3
    80005fdc:	84850513          	addi	a0,a0,-1976 # 80008820 <_ZTV9Semaphore+0x78>
    80005fe0:	00001097          	auipc	ra,0x1
    80005fe4:	92c080e7          	jalr	-1748(ra) # 8000690c <panic>

0000000080005fe8 <either_copyin>:
    80005fe8:	ff010113          	addi	sp,sp,-16
    80005fec:	00813023          	sd	s0,0(sp)
    80005ff0:	00113423          	sd	ra,8(sp)
    80005ff4:	01010413          	addi	s0,sp,16
    80005ff8:	02059463          	bnez	a1,80006020 <either_copyin+0x38>
    80005ffc:	00060593          	mv	a1,a2
    80006000:	0006861b          	sext.w	a2,a3
    80006004:	00002097          	auipc	ra,0x2
    80006008:	c10080e7          	jalr	-1008(ra) # 80007c14 <__memmove>
    8000600c:	00813083          	ld	ra,8(sp)
    80006010:	00013403          	ld	s0,0(sp)
    80006014:	00000513          	li	a0,0
    80006018:	01010113          	addi	sp,sp,16
    8000601c:	00008067          	ret
    80006020:	00003517          	auipc	a0,0x3
    80006024:	82850513          	addi	a0,a0,-2008 # 80008848 <_ZTV9Semaphore+0xa0>
    80006028:	00001097          	auipc	ra,0x1
    8000602c:	8e4080e7          	jalr	-1820(ra) # 8000690c <panic>

0000000080006030 <trapinit>:
    80006030:	ff010113          	addi	sp,sp,-16
    80006034:	00813423          	sd	s0,8(sp)
    80006038:	01010413          	addi	s0,sp,16
    8000603c:	00813403          	ld	s0,8(sp)
    80006040:	00003597          	auipc	a1,0x3
    80006044:	83058593          	addi	a1,a1,-2000 # 80008870 <_ZTV9Semaphore+0xc8>
    80006048:	00005517          	auipc	a0,0x5
    8000604c:	6a850513          	addi	a0,a0,1704 # 8000b6f0 <tickslock>
    80006050:	01010113          	addi	sp,sp,16
    80006054:	00001317          	auipc	t1,0x1
    80006058:	5c430067          	jr	1476(t1) # 80007618 <initlock>

000000008000605c <trapinithart>:
    8000605c:	ff010113          	addi	sp,sp,-16
    80006060:	00813423          	sd	s0,8(sp)
    80006064:	01010413          	addi	s0,sp,16
    80006068:	00000797          	auipc	a5,0x0
    8000606c:	2f878793          	addi	a5,a5,760 # 80006360 <kernelvec>
    80006070:	10579073          	csrw	stvec,a5
    80006074:	00813403          	ld	s0,8(sp)
    80006078:	01010113          	addi	sp,sp,16
    8000607c:	00008067          	ret

0000000080006080 <usertrap>:
    80006080:	ff010113          	addi	sp,sp,-16
    80006084:	00813423          	sd	s0,8(sp)
    80006088:	01010413          	addi	s0,sp,16
    8000608c:	00813403          	ld	s0,8(sp)
    80006090:	01010113          	addi	sp,sp,16
    80006094:	00008067          	ret

0000000080006098 <usertrapret>:
    80006098:	ff010113          	addi	sp,sp,-16
    8000609c:	00813423          	sd	s0,8(sp)
    800060a0:	01010413          	addi	s0,sp,16
    800060a4:	00813403          	ld	s0,8(sp)
    800060a8:	01010113          	addi	sp,sp,16
    800060ac:	00008067          	ret

00000000800060b0 <kerneltrap>:
    800060b0:	fe010113          	addi	sp,sp,-32
    800060b4:	00813823          	sd	s0,16(sp)
    800060b8:	00113c23          	sd	ra,24(sp)
    800060bc:	00913423          	sd	s1,8(sp)
    800060c0:	02010413          	addi	s0,sp,32
    800060c4:	142025f3          	csrr	a1,scause
    800060c8:	100027f3          	csrr	a5,sstatus
    800060cc:	0027f793          	andi	a5,a5,2
    800060d0:	10079c63          	bnez	a5,800061e8 <kerneltrap+0x138>
    800060d4:	142027f3          	csrr	a5,scause
    800060d8:	0207ce63          	bltz	a5,80006114 <kerneltrap+0x64>
    800060dc:	00002517          	auipc	a0,0x2
    800060e0:	7dc50513          	addi	a0,a0,2012 # 800088b8 <_ZTV9Semaphore+0x110>
    800060e4:	00001097          	auipc	ra,0x1
    800060e8:	884080e7          	jalr	-1916(ra) # 80006968 <__printf>
    800060ec:	141025f3          	csrr	a1,sepc
    800060f0:	14302673          	csrr	a2,stval
    800060f4:	00002517          	auipc	a0,0x2
    800060f8:	7d450513          	addi	a0,a0,2004 # 800088c8 <_ZTV9Semaphore+0x120>
    800060fc:	00001097          	auipc	ra,0x1
    80006100:	86c080e7          	jalr	-1940(ra) # 80006968 <__printf>
    80006104:	00002517          	auipc	a0,0x2
    80006108:	7dc50513          	addi	a0,a0,2012 # 800088e0 <_ZTV9Semaphore+0x138>
    8000610c:	00001097          	auipc	ra,0x1
    80006110:	800080e7          	jalr	-2048(ra) # 8000690c <panic>
    80006114:	0ff7f713          	andi	a4,a5,255
    80006118:	00900693          	li	a3,9
    8000611c:	04d70063          	beq	a4,a3,8000615c <kerneltrap+0xac>
    80006120:	fff00713          	li	a4,-1
    80006124:	03f71713          	slli	a4,a4,0x3f
    80006128:	00170713          	addi	a4,a4,1
    8000612c:	fae798e3          	bne	a5,a4,800060dc <kerneltrap+0x2c>
    80006130:	00000097          	auipc	ra,0x0
    80006134:	e00080e7          	jalr	-512(ra) # 80005f30 <cpuid>
    80006138:	06050663          	beqz	a0,800061a4 <kerneltrap+0xf4>
    8000613c:	144027f3          	csrr	a5,sip
    80006140:	ffd7f793          	andi	a5,a5,-3
    80006144:	14479073          	csrw	sip,a5
    80006148:	01813083          	ld	ra,24(sp)
    8000614c:	01013403          	ld	s0,16(sp)
    80006150:	00813483          	ld	s1,8(sp)
    80006154:	02010113          	addi	sp,sp,32
    80006158:	00008067          	ret
    8000615c:	00000097          	auipc	ra,0x0
    80006160:	3c8080e7          	jalr	968(ra) # 80006524 <plic_claim>
    80006164:	00a00793          	li	a5,10
    80006168:	00050493          	mv	s1,a0
    8000616c:	06f50863          	beq	a0,a5,800061dc <kerneltrap+0x12c>
    80006170:	fc050ce3          	beqz	a0,80006148 <kerneltrap+0x98>
    80006174:	00050593          	mv	a1,a0
    80006178:	00002517          	auipc	a0,0x2
    8000617c:	72050513          	addi	a0,a0,1824 # 80008898 <_ZTV9Semaphore+0xf0>
    80006180:	00000097          	auipc	ra,0x0
    80006184:	7e8080e7          	jalr	2024(ra) # 80006968 <__printf>
    80006188:	01013403          	ld	s0,16(sp)
    8000618c:	01813083          	ld	ra,24(sp)
    80006190:	00048513          	mv	a0,s1
    80006194:	00813483          	ld	s1,8(sp)
    80006198:	02010113          	addi	sp,sp,32
    8000619c:	00000317          	auipc	t1,0x0
    800061a0:	3c030067          	jr	960(t1) # 8000655c <plic_complete>
    800061a4:	00005517          	auipc	a0,0x5
    800061a8:	54c50513          	addi	a0,a0,1356 # 8000b6f0 <tickslock>
    800061ac:	00001097          	auipc	ra,0x1
    800061b0:	490080e7          	jalr	1168(ra) # 8000763c <acquire>
    800061b4:	00004717          	auipc	a4,0x4
    800061b8:	45870713          	addi	a4,a4,1112 # 8000a60c <ticks>
    800061bc:	00072783          	lw	a5,0(a4)
    800061c0:	00005517          	auipc	a0,0x5
    800061c4:	53050513          	addi	a0,a0,1328 # 8000b6f0 <tickslock>
    800061c8:	0017879b          	addiw	a5,a5,1
    800061cc:	00f72023          	sw	a5,0(a4)
    800061d0:	00001097          	auipc	ra,0x1
    800061d4:	538080e7          	jalr	1336(ra) # 80007708 <release>
    800061d8:	f65ff06f          	j	8000613c <kerneltrap+0x8c>
    800061dc:	00001097          	auipc	ra,0x1
    800061e0:	094080e7          	jalr	148(ra) # 80007270 <uartintr>
    800061e4:	fa5ff06f          	j	80006188 <kerneltrap+0xd8>
    800061e8:	00002517          	auipc	a0,0x2
    800061ec:	69050513          	addi	a0,a0,1680 # 80008878 <_ZTV9Semaphore+0xd0>
    800061f0:	00000097          	auipc	ra,0x0
    800061f4:	71c080e7          	jalr	1820(ra) # 8000690c <panic>

00000000800061f8 <clockintr>:
    800061f8:	fe010113          	addi	sp,sp,-32
    800061fc:	00813823          	sd	s0,16(sp)
    80006200:	00913423          	sd	s1,8(sp)
    80006204:	00113c23          	sd	ra,24(sp)
    80006208:	02010413          	addi	s0,sp,32
    8000620c:	00005497          	auipc	s1,0x5
    80006210:	4e448493          	addi	s1,s1,1252 # 8000b6f0 <tickslock>
    80006214:	00048513          	mv	a0,s1
    80006218:	00001097          	auipc	ra,0x1
    8000621c:	424080e7          	jalr	1060(ra) # 8000763c <acquire>
    80006220:	00004717          	auipc	a4,0x4
    80006224:	3ec70713          	addi	a4,a4,1004 # 8000a60c <ticks>
    80006228:	00072783          	lw	a5,0(a4)
    8000622c:	01013403          	ld	s0,16(sp)
    80006230:	01813083          	ld	ra,24(sp)
    80006234:	00048513          	mv	a0,s1
    80006238:	0017879b          	addiw	a5,a5,1
    8000623c:	00813483          	ld	s1,8(sp)
    80006240:	00f72023          	sw	a5,0(a4)
    80006244:	02010113          	addi	sp,sp,32
    80006248:	00001317          	auipc	t1,0x1
    8000624c:	4c030067          	jr	1216(t1) # 80007708 <release>

0000000080006250 <devintr>:
    80006250:	142027f3          	csrr	a5,scause
    80006254:	00000513          	li	a0,0
    80006258:	0007c463          	bltz	a5,80006260 <devintr+0x10>
    8000625c:	00008067          	ret
    80006260:	fe010113          	addi	sp,sp,-32
    80006264:	00813823          	sd	s0,16(sp)
    80006268:	00113c23          	sd	ra,24(sp)
    8000626c:	00913423          	sd	s1,8(sp)
    80006270:	02010413          	addi	s0,sp,32
    80006274:	0ff7f713          	andi	a4,a5,255
    80006278:	00900693          	li	a3,9
    8000627c:	04d70c63          	beq	a4,a3,800062d4 <devintr+0x84>
    80006280:	fff00713          	li	a4,-1
    80006284:	03f71713          	slli	a4,a4,0x3f
    80006288:	00170713          	addi	a4,a4,1
    8000628c:	00e78c63          	beq	a5,a4,800062a4 <devintr+0x54>
    80006290:	01813083          	ld	ra,24(sp)
    80006294:	01013403          	ld	s0,16(sp)
    80006298:	00813483          	ld	s1,8(sp)
    8000629c:	02010113          	addi	sp,sp,32
    800062a0:	00008067          	ret
    800062a4:	00000097          	auipc	ra,0x0
    800062a8:	c8c080e7          	jalr	-884(ra) # 80005f30 <cpuid>
    800062ac:	06050663          	beqz	a0,80006318 <devintr+0xc8>
    800062b0:	144027f3          	csrr	a5,sip
    800062b4:	ffd7f793          	andi	a5,a5,-3
    800062b8:	14479073          	csrw	sip,a5
    800062bc:	01813083          	ld	ra,24(sp)
    800062c0:	01013403          	ld	s0,16(sp)
    800062c4:	00813483          	ld	s1,8(sp)
    800062c8:	00200513          	li	a0,2
    800062cc:	02010113          	addi	sp,sp,32
    800062d0:	00008067          	ret
    800062d4:	00000097          	auipc	ra,0x0
    800062d8:	250080e7          	jalr	592(ra) # 80006524 <plic_claim>
    800062dc:	00a00793          	li	a5,10
    800062e0:	00050493          	mv	s1,a0
    800062e4:	06f50663          	beq	a0,a5,80006350 <devintr+0x100>
    800062e8:	00100513          	li	a0,1
    800062ec:	fa0482e3          	beqz	s1,80006290 <devintr+0x40>
    800062f0:	00048593          	mv	a1,s1
    800062f4:	00002517          	auipc	a0,0x2
    800062f8:	5a450513          	addi	a0,a0,1444 # 80008898 <_ZTV9Semaphore+0xf0>
    800062fc:	00000097          	auipc	ra,0x0
    80006300:	66c080e7          	jalr	1644(ra) # 80006968 <__printf>
    80006304:	00048513          	mv	a0,s1
    80006308:	00000097          	auipc	ra,0x0
    8000630c:	254080e7          	jalr	596(ra) # 8000655c <plic_complete>
    80006310:	00100513          	li	a0,1
    80006314:	f7dff06f          	j	80006290 <devintr+0x40>
    80006318:	00005517          	auipc	a0,0x5
    8000631c:	3d850513          	addi	a0,a0,984 # 8000b6f0 <tickslock>
    80006320:	00001097          	auipc	ra,0x1
    80006324:	31c080e7          	jalr	796(ra) # 8000763c <acquire>
    80006328:	00004717          	auipc	a4,0x4
    8000632c:	2e470713          	addi	a4,a4,740 # 8000a60c <ticks>
    80006330:	00072783          	lw	a5,0(a4)
    80006334:	00005517          	auipc	a0,0x5
    80006338:	3bc50513          	addi	a0,a0,956 # 8000b6f0 <tickslock>
    8000633c:	0017879b          	addiw	a5,a5,1
    80006340:	00f72023          	sw	a5,0(a4)
    80006344:	00001097          	auipc	ra,0x1
    80006348:	3c4080e7          	jalr	964(ra) # 80007708 <release>
    8000634c:	f65ff06f          	j	800062b0 <devintr+0x60>
    80006350:	00001097          	auipc	ra,0x1
    80006354:	f20080e7          	jalr	-224(ra) # 80007270 <uartintr>
    80006358:	fadff06f          	j	80006304 <devintr+0xb4>
    8000635c:	0000                	unimp
	...

0000000080006360 <kernelvec>:
    80006360:	f0010113          	addi	sp,sp,-256
    80006364:	00113023          	sd	ra,0(sp)
    80006368:	00213423          	sd	sp,8(sp)
    8000636c:	00313823          	sd	gp,16(sp)
    80006370:	00413c23          	sd	tp,24(sp)
    80006374:	02513023          	sd	t0,32(sp)
    80006378:	02613423          	sd	t1,40(sp)
    8000637c:	02713823          	sd	t2,48(sp)
    80006380:	02813c23          	sd	s0,56(sp)
    80006384:	04913023          	sd	s1,64(sp)
    80006388:	04a13423          	sd	a0,72(sp)
    8000638c:	04b13823          	sd	a1,80(sp)
    80006390:	04c13c23          	sd	a2,88(sp)
    80006394:	06d13023          	sd	a3,96(sp)
    80006398:	06e13423          	sd	a4,104(sp)
    8000639c:	06f13823          	sd	a5,112(sp)
    800063a0:	07013c23          	sd	a6,120(sp)
    800063a4:	09113023          	sd	a7,128(sp)
    800063a8:	09213423          	sd	s2,136(sp)
    800063ac:	09313823          	sd	s3,144(sp)
    800063b0:	09413c23          	sd	s4,152(sp)
    800063b4:	0b513023          	sd	s5,160(sp)
    800063b8:	0b613423          	sd	s6,168(sp)
    800063bc:	0b713823          	sd	s7,176(sp)
    800063c0:	0b813c23          	sd	s8,184(sp)
    800063c4:	0d913023          	sd	s9,192(sp)
    800063c8:	0da13423          	sd	s10,200(sp)
    800063cc:	0db13823          	sd	s11,208(sp)
    800063d0:	0dc13c23          	sd	t3,216(sp)
    800063d4:	0fd13023          	sd	t4,224(sp)
    800063d8:	0fe13423          	sd	t5,232(sp)
    800063dc:	0ff13823          	sd	t6,240(sp)
    800063e0:	cd1ff0ef          	jal	ra,800060b0 <kerneltrap>
    800063e4:	00013083          	ld	ra,0(sp)
    800063e8:	00813103          	ld	sp,8(sp)
    800063ec:	01013183          	ld	gp,16(sp)
    800063f0:	02013283          	ld	t0,32(sp)
    800063f4:	02813303          	ld	t1,40(sp)
    800063f8:	03013383          	ld	t2,48(sp)
    800063fc:	03813403          	ld	s0,56(sp)
    80006400:	04013483          	ld	s1,64(sp)
    80006404:	04813503          	ld	a0,72(sp)
    80006408:	05013583          	ld	a1,80(sp)
    8000640c:	05813603          	ld	a2,88(sp)
    80006410:	06013683          	ld	a3,96(sp)
    80006414:	06813703          	ld	a4,104(sp)
    80006418:	07013783          	ld	a5,112(sp)
    8000641c:	07813803          	ld	a6,120(sp)
    80006420:	08013883          	ld	a7,128(sp)
    80006424:	08813903          	ld	s2,136(sp)
    80006428:	09013983          	ld	s3,144(sp)
    8000642c:	09813a03          	ld	s4,152(sp)
    80006430:	0a013a83          	ld	s5,160(sp)
    80006434:	0a813b03          	ld	s6,168(sp)
    80006438:	0b013b83          	ld	s7,176(sp)
    8000643c:	0b813c03          	ld	s8,184(sp)
    80006440:	0c013c83          	ld	s9,192(sp)
    80006444:	0c813d03          	ld	s10,200(sp)
    80006448:	0d013d83          	ld	s11,208(sp)
    8000644c:	0d813e03          	ld	t3,216(sp)
    80006450:	0e013e83          	ld	t4,224(sp)
    80006454:	0e813f03          	ld	t5,232(sp)
    80006458:	0f013f83          	ld	t6,240(sp)
    8000645c:	10010113          	addi	sp,sp,256
    80006460:	10200073          	sret
    80006464:	00000013          	nop
    80006468:	00000013          	nop
    8000646c:	00000013          	nop

0000000080006470 <timervec>:
    80006470:	34051573          	csrrw	a0,mscratch,a0
    80006474:	00b53023          	sd	a1,0(a0)
    80006478:	00c53423          	sd	a2,8(a0)
    8000647c:	00d53823          	sd	a3,16(a0)
    80006480:	01853583          	ld	a1,24(a0)
    80006484:	02053603          	ld	a2,32(a0)
    80006488:	0005b683          	ld	a3,0(a1)
    8000648c:	00c686b3          	add	a3,a3,a2
    80006490:	00d5b023          	sd	a3,0(a1)
    80006494:	00200593          	li	a1,2
    80006498:	14459073          	csrw	sip,a1
    8000649c:	01053683          	ld	a3,16(a0)
    800064a0:	00853603          	ld	a2,8(a0)
    800064a4:	00053583          	ld	a1,0(a0)
    800064a8:	34051573          	csrrw	a0,mscratch,a0
    800064ac:	30200073          	mret

00000000800064b0 <plicinit>:
    800064b0:	ff010113          	addi	sp,sp,-16
    800064b4:	00813423          	sd	s0,8(sp)
    800064b8:	01010413          	addi	s0,sp,16
    800064bc:	00813403          	ld	s0,8(sp)
    800064c0:	0c0007b7          	lui	a5,0xc000
    800064c4:	00100713          	li	a4,1
    800064c8:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    800064cc:	00e7a223          	sw	a4,4(a5)
    800064d0:	01010113          	addi	sp,sp,16
    800064d4:	00008067          	ret

00000000800064d8 <plicinithart>:
    800064d8:	ff010113          	addi	sp,sp,-16
    800064dc:	00813023          	sd	s0,0(sp)
    800064e0:	00113423          	sd	ra,8(sp)
    800064e4:	01010413          	addi	s0,sp,16
    800064e8:	00000097          	auipc	ra,0x0
    800064ec:	a48080e7          	jalr	-1464(ra) # 80005f30 <cpuid>
    800064f0:	0085171b          	slliw	a4,a0,0x8
    800064f4:	0c0027b7          	lui	a5,0xc002
    800064f8:	00e787b3          	add	a5,a5,a4
    800064fc:	40200713          	li	a4,1026
    80006500:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80006504:	00813083          	ld	ra,8(sp)
    80006508:	00013403          	ld	s0,0(sp)
    8000650c:	00d5151b          	slliw	a0,a0,0xd
    80006510:	0c2017b7          	lui	a5,0xc201
    80006514:	00a78533          	add	a0,a5,a0
    80006518:	00052023          	sw	zero,0(a0)
    8000651c:	01010113          	addi	sp,sp,16
    80006520:	00008067          	ret

0000000080006524 <plic_claim>:
    80006524:	ff010113          	addi	sp,sp,-16
    80006528:	00813023          	sd	s0,0(sp)
    8000652c:	00113423          	sd	ra,8(sp)
    80006530:	01010413          	addi	s0,sp,16
    80006534:	00000097          	auipc	ra,0x0
    80006538:	9fc080e7          	jalr	-1540(ra) # 80005f30 <cpuid>
    8000653c:	00813083          	ld	ra,8(sp)
    80006540:	00013403          	ld	s0,0(sp)
    80006544:	00d5151b          	slliw	a0,a0,0xd
    80006548:	0c2017b7          	lui	a5,0xc201
    8000654c:	00a78533          	add	a0,a5,a0
    80006550:	00452503          	lw	a0,4(a0)
    80006554:	01010113          	addi	sp,sp,16
    80006558:	00008067          	ret

000000008000655c <plic_complete>:
    8000655c:	fe010113          	addi	sp,sp,-32
    80006560:	00813823          	sd	s0,16(sp)
    80006564:	00913423          	sd	s1,8(sp)
    80006568:	00113c23          	sd	ra,24(sp)
    8000656c:	02010413          	addi	s0,sp,32
    80006570:	00050493          	mv	s1,a0
    80006574:	00000097          	auipc	ra,0x0
    80006578:	9bc080e7          	jalr	-1604(ra) # 80005f30 <cpuid>
    8000657c:	01813083          	ld	ra,24(sp)
    80006580:	01013403          	ld	s0,16(sp)
    80006584:	00d5179b          	slliw	a5,a0,0xd
    80006588:	0c201737          	lui	a4,0xc201
    8000658c:	00f707b3          	add	a5,a4,a5
    80006590:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80006594:	00813483          	ld	s1,8(sp)
    80006598:	02010113          	addi	sp,sp,32
    8000659c:	00008067          	ret

00000000800065a0 <consolewrite>:
    800065a0:	fb010113          	addi	sp,sp,-80
    800065a4:	04813023          	sd	s0,64(sp)
    800065a8:	04113423          	sd	ra,72(sp)
    800065ac:	02913c23          	sd	s1,56(sp)
    800065b0:	03213823          	sd	s2,48(sp)
    800065b4:	03313423          	sd	s3,40(sp)
    800065b8:	03413023          	sd	s4,32(sp)
    800065bc:	01513c23          	sd	s5,24(sp)
    800065c0:	05010413          	addi	s0,sp,80
    800065c4:	06c05c63          	blez	a2,8000663c <consolewrite+0x9c>
    800065c8:	00060993          	mv	s3,a2
    800065cc:	00050a13          	mv	s4,a0
    800065d0:	00058493          	mv	s1,a1
    800065d4:	00000913          	li	s2,0
    800065d8:	fff00a93          	li	s5,-1
    800065dc:	01c0006f          	j	800065f8 <consolewrite+0x58>
    800065e0:	fbf44503          	lbu	a0,-65(s0)
    800065e4:	0019091b          	addiw	s2,s2,1
    800065e8:	00148493          	addi	s1,s1,1
    800065ec:	00001097          	auipc	ra,0x1
    800065f0:	a9c080e7          	jalr	-1380(ra) # 80007088 <uartputc>
    800065f4:	03298063          	beq	s3,s2,80006614 <consolewrite+0x74>
    800065f8:	00048613          	mv	a2,s1
    800065fc:	00100693          	li	a3,1
    80006600:	000a0593          	mv	a1,s4
    80006604:	fbf40513          	addi	a0,s0,-65
    80006608:	00000097          	auipc	ra,0x0
    8000660c:	9e0080e7          	jalr	-1568(ra) # 80005fe8 <either_copyin>
    80006610:	fd5518e3          	bne	a0,s5,800065e0 <consolewrite+0x40>
    80006614:	04813083          	ld	ra,72(sp)
    80006618:	04013403          	ld	s0,64(sp)
    8000661c:	03813483          	ld	s1,56(sp)
    80006620:	02813983          	ld	s3,40(sp)
    80006624:	02013a03          	ld	s4,32(sp)
    80006628:	01813a83          	ld	s5,24(sp)
    8000662c:	00090513          	mv	a0,s2
    80006630:	03013903          	ld	s2,48(sp)
    80006634:	05010113          	addi	sp,sp,80
    80006638:	00008067          	ret
    8000663c:	00000913          	li	s2,0
    80006640:	fd5ff06f          	j	80006614 <consolewrite+0x74>

0000000080006644 <consoleread>:
    80006644:	f9010113          	addi	sp,sp,-112
    80006648:	06813023          	sd	s0,96(sp)
    8000664c:	04913c23          	sd	s1,88(sp)
    80006650:	05213823          	sd	s2,80(sp)
    80006654:	05313423          	sd	s3,72(sp)
    80006658:	05413023          	sd	s4,64(sp)
    8000665c:	03513c23          	sd	s5,56(sp)
    80006660:	03613823          	sd	s6,48(sp)
    80006664:	03713423          	sd	s7,40(sp)
    80006668:	03813023          	sd	s8,32(sp)
    8000666c:	06113423          	sd	ra,104(sp)
    80006670:	01913c23          	sd	s9,24(sp)
    80006674:	07010413          	addi	s0,sp,112
    80006678:	00060b93          	mv	s7,a2
    8000667c:	00050913          	mv	s2,a0
    80006680:	00058c13          	mv	s8,a1
    80006684:	00060b1b          	sext.w	s6,a2
    80006688:	00005497          	auipc	s1,0x5
    8000668c:	09048493          	addi	s1,s1,144 # 8000b718 <cons>
    80006690:	00400993          	li	s3,4
    80006694:	fff00a13          	li	s4,-1
    80006698:	00a00a93          	li	s5,10
    8000669c:	05705e63          	blez	s7,800066f8 <consoleread+0xb4>
    800066a0:	09c4a703          	lw	a4,156(s1)
    800066a4:	0984a783          	lw	a5,152(s1)
    800066a8:	0007071b          	sext.w	a4,a4
    800066ac:	08e78463          	beq	a5,a4,80006734 <consoleread+0xf0>
    800066b0:	07f7f713          	andi	a4,a5,127
    800066b4:	00e48733          	add	a4,s1,a4
    800066b8:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    800066bc:	0017869b          	addiw	a3,a5,1
    800066c0:	08d4ac23          	sw	a3,152(s1)
    800066c4:	00070c9b          	sext.w	s9,a4
    800066c8:	0b370663          	beq	a4,s3,80006774 <consoleread+0x130>
    800066cc:	00100693          	li	a3,1
    800066d0:	f9f40613          	addi	a2,s0,-97
    800066d4:	000c0593          	mv	a1,s8
    800066d8:	00090513          	mv	a0,s2
    800066dc:	f8e40fa3          	sb	a4,-97(s0)
    800066e0:	00000097          	auipc	ra,0x0
    800066e4:	8bc080e7          	jalr	-1860(ra) # 80005f9c <either_copyout>
    800066e8:	01450863          	beq	a0,s4,800066f8 <consoleread+0xb4>
    800066ec:	001c0c13          	addi	s8,s8,1
    800066f0:	fffb8b9b          	addiw	s7,s7,-1
    800066f4:	fb5c94e3          	bne	s9,s5,8000669c <consoleread+0x58>
    800066f8:	000b851b          	sext.w	a0,s7
    800066fc:	06813083          	ld	ra,104(sp)
    80006700:	06013403          	ld	s0,96(sp)
    80006704:	05813483          	ld	s1,88(sp)
    80006708:	05013903          	ld	s2,80(sp)
    8000670c:	04813983          	ld	s3,72(sp)
    80006710:	04013a03          	ld	s4,64(sp)
    80006714:	03813a83          	ld	s5,56(sp)
    80006718:	02813b83          	ld	s7,40(sp)
    8000671c:	02013c03          	ld	s8,32(sp)
    80006720:	01813c83          	ld	s9,24(sp)
    80006724:	40ab053b          	subw	a0,s6,a0
    80006728:	03013b03          	ld	s6,48(sp)
    8000672c:	07010113          	addi	sp,sp,112
    80006730:	00008067          	ret
    80006734:	00001097          	auipc	ra,0x1
    80006738:	1d8080e7          	jalr	472(ra) # 8000790c <push_on>
    8000673c:	0984a703          	lw	a4,152(s1)
    80006740:	09c4a783          	lw	a5,156(s1)
    80006744:	0007879b          	sext.w	a5,a5
    80006748:	fef70ce3          	beq	a4,a5,80006740 <consoleread+0xfc>
    8000674c:	00001097          	auipc	ra,0x1
    80006750:	234080e7          	jalr	564(ra) # 80007980 <pop_on>
    80006754:	0984a783          	lw	a5,152(s1)
    80006758:	07f7f713          	andi	a4,a5,127
    8000675c:	00e48733          	add	a4,s1,a4
    80006760:	01874703          	lbu	a4,24(a4)
    80006764:	0017869b          	addiw	a3,a5,1
    80006768:	08d4ac23          	sw	a3,152(s1)
    8000676c:	00070c9b          	sext.w	s9,a4
    80006770:	f5371ee3          	bne	a4,s3,800066cc <consoleread+0x88>
    80006774:	000b851b          	sext.w	a0,s7
    80006778:	f96bf2e3          	bgeu	s7,s6,800066fc <consoleread+0xb8>
    8000677c:	08f4ac23          	sw	a5,152(s1)
    80006780:	f7dff06f          	j	800066fc <consoleread+0xb8>

0000000080006784 <consputc>:
    80006784:	10000793          	li	a5,256
    80006788:	00f50663          	beq	a0,a5,80006794 <consputc+0x10>
    8000678c:	00001317          	auipc	t1,0x1
    80006790:	9f430067          	jr	-1548(t1) # 80007180 <uartputc_sync>
    80006794:	ff010113          	addi	sp,sp,-16
    80006798:	00113423          	sd	ra,8(sp)
    8000679c:	00813023          	sd	s0,0(sp)
    800067a0:	01010413          	addi	s0,sp,16
    800067a4:	00800513          	li	a0,8
    800067a8:	00001097          	auipc	ra,0x1
    800067ac:	9d8080e7          	jalr	-1576(ra) # 80007180 <uartputc_sync>
    800067b0:	02000513          	li	a0,32
    800067b4:	00001097          	auipc	ra,0x1
    800067b8:	9cc080e7          	jalr	-1588(ra) # 80007180 <uartputc_sync>
    800067bc:	00013403          	ld	s0,0(sp)
    800067c0:	00813083          	ld	ra,8(sp)
    800067c4:	00800513          	li	a0,8
    800067c8:	01010113          	addi	sp,sp,16
    800067cc:	00001317          	auipc	t1,0x1
    800067d0:	9b430067          	jr	-1612(t1) # 80007180 <uartputc_sync>

00000000800067d4 <consoleintr>:
    800067d4:	fe010113          	addi	sp,sp,-32
    800067d8:	00813823          	sd	s0,16(sp)
    800067dc:	00913423          	sd	s1,8(sp)
    800067e0:	01213023          	sd	s2,0(sp)
    800067e4:	00113c23          	sd	ra,24(sp)
    800067e8:	02010413          	addi	s0,sp,32
    800067ec:	00005917          	auipc	s2,0x5
    800067f0:	f2c90913          	addi	s2,s2,-212 # 8000b718 <cons>
    800067f4:	00050493          	mv	s1,a0
    800067f8:	00090513          	mv	a0,s2
    800067fc:	00001097          	auipc	ra,0x1
    80006800:	e40080e7          	jalr	-448(ra) # 8000763c <acquire>
    80006804:	02048c63          	beqz	s1,8000683c <consoleintr+0x68>
    80006808:	0a092783          	lw	a5,160(s2)
    8000680c:	09892703          	lw	a4,152(s2)
    80006810:	07f00693          	li	a3,127
    80006814:	40e7873b          	subw	a4,a5,a4
    80006818:	02e6e263          	bltu	a3,a4,8000683c <consoleintr+0x68>
    8000681c:	00d00713          	li	a4,13
    80006820:	04e48063          	beq	s1,a4,80006860 <consoleintr+0x8c>
    80006824:	07f7f713          	andi	a4,a5,127
    80006828:	00e90733          	add	a4,s2,a4
    8000682c:	0017879b          	addiw	a5,a5,1
    80006830:	0af92023          	sw	a5,160(s2)
    80006834:	00970c23          	sb	s1,24(a4)
    80006838:	08f92e23          	sw	a5,156(s2)
    8000683c:	01013403          	ld	s0,16(sp)
    80006840:	01813083          	ld	ra,24(sp)
    80006844:	00813483          	ld	s1,8(sp)
    80006848:	00013903          	ld	s2,0(sp)
    8000684c:	00005517          	auipc	a0,0x5
    80006850:	ecc50513          	addi	a0,a0,-308 # 8000b718 <cons>
    80006854:	02010113          	addi	sp,sp,32
    80006858:	00001317          	auipc	t1,0x1
    8000685c:	eb030067          	jr	-336(t1) # 80007708 <release>
    80006860:	00a00493          	li	s1,10
    80006864:	fc1ff06f          	j	80006824 <consoleintr+0x50>

0000000080006868 <consoleinit>:
    80006868:	fe010113          	addi	sp,sp,-32
    8000686c:	00113c23          	sd	ra,24(sp)
    80006870:	00813823          	sd	s0,16(sp)
    80006874:	00913423          	sd	s1,8(sp)
    80006878:	02010413          	addi	s0,sp,32
    8000687c:	00005497          	auipc	s1,0x5
    80006880:	e9c48493          	addi	s1,s1,-356 # 8000b718 <cons>
    80006884:	00048513          	mv	a0,s1
    80006888:	00002597          	auipc	a1,0x2
    8000688c:	06858593          	addi	a1,a1,104 # 800088f0 <_ZTV9Semaphore+0x148>
    80006890:	00001097          	auipc	ra,0x1
    80006894:	d88080e7          	jalr	-632(ra) # 80007618 <initlock>
    80006898:	00000097          	auipc	ra,0x0
    8000689c:	7ac080e7          	jalr	1964(ra) # 80007044 <uartinit>
    800068a0:	01813083          	ld	ra,24(sp)
    800068a4:	01013403          	ld	s0,16(sp)
    800068a8:	00000797          	auipc	a5,0x0
    800068ac:	d9c78793          	addi	a5,a5,-612 # 80006644 <consoleread>
    800068b0:	0af4bc23          	sd	a5,184(s1)
    800068b4:	00000797          	auipc	a5,0x0
    800068b8:	cec78793          	addi	a5,a5,-788 # 800065a0 <consolewrite>
    800068bc:	0cf4b023          	sd	a5,192(s1)
    800068c0:	00813483          	ld	s1,8(sp)
    800068c4:	02010113          	addi	sp,sp,32
    800068c8:	00008067          	ret

00000000800068cc <console_read>:
    800068cc:	ff010113          	addi	sp,sp,-16
    800068d0:	00813423          	sd	s0,8(sp)
    800068d4:	01010413          	addi	s0,sp,16
    800068d8:	00813403          	ld	s0,8(sp)
    800068dc:	00005317          	auipc	t1,0x5
    800068e0:	ef433303          	ld	t1,-268(t1) # 8000b7d0 <devsw+0x10>
    800068e4:	01010113          	addi	sp,sp,16
    800068e8:	00030067          	jr	t1

00000000800068ec <console_write>:
    800068ec:	ff010113          	addi	sp,sp,-16
    800068f0:	00813423          	sd	s0,8(sp)
    800068f4:	01010413          	addi	s0,sp,16
    800068f8:	00813403          	ld	s0,8(sp)
    800068fc:	00005317          	auipc	t1,0x5
    80006900:	edc33303          	ld	t1,-292(t1) # 8000b7d8 <devsw+0x18>
    80006904:	01010113          	addi	sp,sp,16
    80006908:	00030067          	jr	t1

000000008000690c <panic>:
    8000690c:	fe010113          	addi	sp,sp,-32
    80006910:	00113c23          	sd	ra,24(sp)
    80006914:	00813823          	sd	s0,16(sp)
    80006918:	00913423          	sd	s1,8(sp)
    8000691c:	02010413          	addi	s0,sp,32
    80006920:	00050493          	mv	s1,a0
    80006924:	00002517          	auipc	a0,0x2
    80006928:	fd450513          	addi	a0,a0,-44 # 800088f8 <_ZTV9Semaphore+0x150>
    8000692c:	00005797          	auipc	a5,0x5
    80006930:	f407a623          	sw	zero,-180(a5) # 8000b878 <pr+0x18>
    80006934:	00000097          	auipc	ra,0x0
    80006938:	034080e7          	jalr	52(ra) # 80006968 <__printf>
    8000693c:	00048513          	mv	a0,s1
    80006940:	00000097          	auipc	ra,0x0
    80006944:	028080e7          	jalr	40(ra) # 80006968 <__printf>
    80006948:	00002517          	auipc	a0,0x2
    8000694c:	bb050513          	addi	a0,a0,-1104 # 800084f8 <_ZTV7WorkerD+0x168>
    80006950:	00000097          	auipc	ra,0x0
    80006954:	018080e7          	jalr	24(ra) # 80006968 <__printf>
    80006958:	00100793          	li	a5,1
    8000695c:	00004717          	auipc	a4,0x4
    80006960:	caf72a23          	sw	a5,-844(a4) # 8000a610 <panicked>
    80006964:	0000006f          	j	80006964 <panic+0x58>

0000000080006968 <__printf>:
    80006968:	f3010113          	addi	sp,sp,-208
    8000696c:	08813023          	sd	s0,128(sp)
    80006970:	07313423          	sd	s3,104(sp)
    80006974:	09010413          	addi	s0,sp,144
    80006978:	05813023          	sd	s8,64(sp)
    8000697c:	08113423          	sd	ra,136(sp)
    80006980:	06913c23          	sd	s1,120(sp)
    80006984:	07213823          	sd	s2,112(sp)
    80006988:	07413023          	sd	s4,96(sp)
    8000698c:	05513c23          	sd	s5,88(sp)
    80006990:	05613823          	sd	s6,80(sp)
    80006994:	05713423          	sd	s7,72(sp)
    80006998:	03913c23          	sd	s9,56(sp)
    8000699c:	03a13823          	sd	s10,48(sp)
    800069a0:	03b13423          	sd	s11,40(sp)
    800069a4:	00005317          	auipc	t1,0x5
    800069a8:	ebc30313          	addi	t1,t1,-324 # 8000b860 <pr>
    800069ac:	01832c03          	lw	s8,24(t1)
    800069b0:	00b43423          	sd	a1,8(s0)
    800069b4:	00c43823          	sd	a2,16(s0)
    800069b8:	00d43c23          	sd	a3,24(s0)
    800069bc:	02e43023          	sd	a4,32(s0)
    800069c0:	02f43423          	sd	a5,40(s0)
    800069c4:	03043823          	sd	a6,48(s0)
    800069c8:	03143c23          	sd	a7,56(s0)
    800069cc:	00050993          	mv	s3,a0
    800069d0:	4a0c1663          	bnez	s8,80006e7c <__printf+0x514>
    800069d4:	60098c63          	beqz	s3,80006fec <__printf+0x684>
    800069d8:	0009c503          	lbu	a0,0(s3)
    800069dc:	00840793          	addi	a5,s0,8
    800069e0:	f6f43c23          	sd	a5,-136(s0)
    800069e4:	00000493          	li	s1,0
    800069e8:	22050063          	beqz	a0,80006c08 <__printf+0x2a0>
    800069ec:	00002a37          	lui	s4,0x2
    800069f0:	00018ab7          	lui	s5,0x18
    800069f4:	000f4b37          	lui	s6,0xf4
    800069f8:	00989bb7          	lui	s7,0x989
    800069fc:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80006a00:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80006a04:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80006a08:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    80006a0c:	00148c9b          	addiw	s9,s1,1
    80006a10:	02500793          	li	a5,37
    80006a14:	01998933          	add	s2,s3,s9
    80006a18:	38f51263          	bne	a0,a5,80006d9c <__printf+0x434>
    80006a1c:	00094783          	lbu	a5,0(s2)
    80006a20:	00078c9b          	sext.w	s9,a5
    80006a24:	1e078263          	beqz	a5,80006c08 <__printf+0x2a0>
    80006a28:	0024849b          	addiw	s1,s1,2
    80006a2c:	07000713          	li	a4,112
    80006a30:	00998933          	add	s2,s3,s1
    80006a34:	38e78a63          	beq	a5,a4,80006dc8 <__printf+0x460>
    80006a38:	20f76863          	bltu	a4,a5,80006c48 <__printf+0x2e0>
    80006a3c:	42a78863          	beq	a5,a0,80006e6c <__printf+0x504>
    80006a40:	06400713          	li	a4,100
    80006a44:	40e79663          	bne	a5,a4,80006e50 <__printf+0x4e8>
    80006a48:	f7843783          	ld	a5,-136(s0)
    80006a4c:	0007a603          	lw	a2,0(a5)
    80006a50:	00878793          	addi	a5,a5,8
    80006a54:	f6f43c23          	sd	a5,-136(s0)
    80006a58:	42064a63          	bltz	a2,80006e8c <__printf+0x524>
    80006a5c:	00a00713          	li	a4,10
    80006a60:	02e677bb          	remuw	a5,a2,a4
    80006a64:	00002d97          	auipc	s11,0x2
    80006a68:	ebcd8d93          	addi	s11,s11,-324 # 80008920 <digits>
    80006a6c:	00900593          	li	a1,9
    80006a70:	0006051b          	sext.w	a0,a2
    80006a74:	00000c93          	li	s9,0
    80006a78:	02079793          	slli	a5,a5,0x20
    80006a7c:	0207d793          	srli	a5,a5,0x20
    80006a80:	00fd87b3          	add	a5,s11,a5
    80006a84:	0007c783          	lbu	a5,0(a5)
    80006a88:	02e656bb          	divuw	a3,a2,a4
    80006a8c:	f8f40023          	sb	a5,-128(s0)
    80006a90:	14c5d863          	bge	a1,a2,80006be0 <__printf+0x278>
    80006a94:	06300593          	li	a1,99
    80006a98:	00100c93          	li	s9,1
    80006a9c:	02e6f7bb          	remuw	a5,a3,a4
    80006aa0:	02079793          	slli	a5,a5,0x20
    80006aa4:	0207d793          	srli	a5,a5,0x20
    80006aa8:	00fd87b3          	add	a5,s11,a5
    80006aac:	0007c783          	lbu	a5,0(a5)
    80006ab0:	02e6d73b          	divuw	a4,a3,a4
    80006ab4:	f8f400a3          	sb	a5,-127(s0)
    80006ab8:	12a5f463          	bgeu	a1,a0,80006be0 <__printf+0x278>
    80006abc:	00a00693          	li	a3,10
    80006ac0:	00900593          	li	a1,9
    80006ac4:	02d777bb          	remuw	a5,a4,a3
    80006ac8:	02079793          	slli	a5,a5,0x20
    80006acc:	0207d793          	srli	a5,a5,0x20
    80006ad0:	00fd87b3          	add	a5,s11,a5
    80006ad4:	0007c503          	lbu	a0,0(a5)
    80006ad8:	02d757bb          	divuw	a5,a4,a3
    80006adc:	f8a40123          	sb	a0,-126(s0)
    80006ae0:	48e5f263          	bgeu	a1,a4,80006f64 <__printf+0x5fc>
    80006ae4:	06300513          	li	a0,99
    80006ae8:	02d7f5bb          	remuw	a1,a5,a3
    80006aec:	02059593          	slli	a1,a1,0x20
    80006af0:	0205d593          	srli	a1,a1,0x20
    80006af4:	00bd85b3          	add	a1,s11,a1
    80006af8:	0005c583          	lbu	a1,0(a1)
    80006afc:	02d7d7bb          	divuw	a5,a5,a3
    80006b00:	f8b401a3          	sb	a1,-125(s0)
    80006b04:	48e57263          	bgeu	a0,a4,80006f88 <__printf+0x620>
    80006b08:	3e700513          	li	a0,999
    80006b0c:	02d7f5bb          	remuw	a1,a5,a3
    80006b10:	02059593          	slli	a1,a1,0x20
    80006b14:	0205d593          	srli	a1,a1,0x20
    80006b18:	00bd85b3          	add	a1,s11,a1
    80006b1c:	0005c583          	lbu	a1,0(a1)
    80006b20:	02d7d7bb          	divuw	a5,a5,a3
    80006b24:	f8b40223          	sb	a1,-124(s0)
    80006b28:	46e57663          	bgeu	a0,a4,80006f94 <__printf+0x62c>
    80006b2c:	02d7f5bb          	remuw	a1,a5,a3
    80006b30:	02059593          	slli	a1,a1,0x20
    80006b34:	0205d593          	srli	a1,a1,0x20
    80006b38:	00bd85b3          	add	a1,s11,a1
    80006b3c:	0005c583          	lbu	a1,0(a1)
    80006b40:	02d7d7bb          	divuw	a5,a5,a3
    80006b44:	f8b402a3          	sb	a1,-123(s0)
    80006b48:	46ea7863          	bgeu	s4,a4,80006fb8 <__printf+0x650>
    80006b4c:	02d7f5bb          	remuw	a1,a5,a3
    80006b50:	02059593          	slli	a1,a1,0x20
    80006b54:	0205d593          	srli	a1,a1,0x20
    80006b58:	00bd85b3          	add	a1,s11,a1
    80006b5c:	0005c583          	lbu	a1,0(a1)
    80006b60:	02d7d7bb          	divuw	a5,a5,a3
    80006b64:	f8b40323          	sb	a1,-122(s0)
    80006b68:	3eeaf863          	bgeu	s5,a4,80006f58 <__printf+0x5f0>
    80006b6c:	02d7f5bb          	remuw	a1,a5,a3
    80006b70:	02059593          	slli	a1,a1,0x20
    80006b74:	0205d593          	srli	a1,a1,0x20
    80006b78:	00bd85b3          	add	a1,s11,a1
    80006b7c:	0005c583          	lbu	a1,0(a1)
    80006b80:	02d7d7bb          	divuw	a5,a5,a3
    80006b84:	f8b403a3          	sb	a1,-121(s0)
    80006b88:	42eb7e63          	bgeu	s6,a4,80006fc4 <__printf+0x65c>
    80006b8c:	02d7f5bb          	remuw	a1,a5,a3
    80006b90:	02059593          	slli	a1,a1,0x20
    80006b94:	0205d593          	srli	a1,a1,0x20
    80006b98:	00bd85b3          	add	a1,s11,a1
    80006b9c:	0005c583          	lbu	a1,0(a1)
    80006ba0:	02d7d7bb          	divuw	a5,a5,a3
    80006ba4:	f8b40423          	sb	a1,-120(s0)
    80006ba8:	42ebfc63          	bgeu	s7,a4,80006fe0 <__printf+0x678>
    80006bac:	02079793          	slli	a5,a5,0x20
    80006bb0:	0207d793          	srli	a5,a5,0x20
    80006bb4:	00fd8db3          	add	s11,s11,a5
    80006bb8:	000dc703          	lbu	a4,0(s11)
    80006bbc:	00a00793          	li	a5,10
    80006bc0:	00900c93          	li	s9,9
    80006bc4:	f8e404a3          	sb	a4,-119(s0)
    80006bc8:	00065c63          	bgez	a2,80006be0 <__printf+0x278>
    80006bcc:	f9040713          	addi	a4,s0,-112
    80006bd0:	00f70733          	add	a4,a4,a5
    80006bd4:	02d00693          	li	a3,45
    80006bd8:	fed70823          	sb	a3,-16(a4)
    80006bdc:	00078c93          	mv	s9,a5
    80006be0:	f8040793          	addi	a5,s0,-128
    80006be4:	01978cb3          	add	s9,a5,s9
    80006be8:	f7f40d13          	addi	s10,s0,-129
    80006bec:	000cc503          	lbu	a0,0(s9)
    80006bf0:	fffc8c93          	addi	s9,s9,-1
    80006bf4:	00000097          	auipc	ra,0x0
    80006bf8:	b90080e7          	jalr	-1136(ra) # 80006784 <consputc>
    80006bfc:	ffac98e3          	bne	s9,s10,80006bec <__printf+0x284>
    80006c00:	00094503          	lbu	a0,0(s2)
    80006c04:	e00514e3          	bnez	a0,80006a0c <__printf+0xa4>
    80006c08:	1a0c1663          	bnez	s8,80006db4 <__printf+0x44c>
    80006c0c:	08813083          	ld	ra,136(sp)
    80006c10:	08013403          	ld	s0,128(sp)
    80006c14:	07813483          	ld	s1,120(sp)
    80006c18:	07013903          	ld	s2,112(sp)
    80006c1c:	06813983          	ld	s3,104(sp)
    80006c20:	06013a03          	ld	s4,96(sp)
    80006c24:	05813a83          	ld	s5,88(sp)
    80006c28:	05013b03          	ld	s6,80(sp)
    80006c2c:	04813b83          	ld	s7,72(sp)
    80006c30:	04013c03          	ld	s8,64(sp)
    80006c34:	03813c83          	ld	s9,56(sp)
    80006c38:	03013d03          	ld	s10,48(sp)
    80006c3c:	02813d83          	ld	s11,40(sp)
    80006c40:	0d010113          	addi	sp,sp,208
    80006c44:	00008067          	ret
    80006c48:	07300713          	li	a4,115
    80006c4c:	1ce78a63          	beq	a5,a4,80006e20 <__printf+0x4b8>
    80006c50:	07800713          	li	a4,120
    80006c54:	1ee79e63          	bne	a5,a4,80006e50 <__printf+0x4e8>
    80006c58:	f7843783          	ld	a5,-136(s0)
    80006c5c:	0007a703          	lw	a4,0(a5)
    80006c60:	00878793          	addi	a5,a5,8
    80006c64:	f6f43c23          	sd	a5,-136(s0)
    80006c68:	28074263          	bltz	a4,80006eec <__printf+0x584>
    80006c6c:	00002d97          	auipc	s11,0x2
    80006c70:	cb4d8d93          	addi	s11,s11,-844 # 80008920 <digits>
    80006c74:	00f77793          	andi	a5,a4,15
    80006c78:	00fd87b3          	add	a5,s11,a5
    80006c7c:	0007c683          	lbu	a3,0(a5)
    80006c80:	00f00613          	li	a2,15
    80006c84:	0007079b          	sext.w	a5,a4
    80006c88:	f8d40023          	sb	a3,-128(s0)
    80006c8c:	0047559b          	srliw	a1,a4,0x4
    80006c90:	0047569b          	srliw	a3,a4,0x4
    80006c94:	00000c93          	li	s9,0
    80006c98:	0ee65063          	bge	a2,a4,80006d78 <__printf+0x410>
    80006c9c:	00f6f693          	andi	a3,a3,15
    80006ca0:	00dd86b3          	add	a3,s11,a3
    80006ca4:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    80006ca8:	0087d79b          	srliw	a5,a5,0x8
    80006cac:	00100c93          	li	s9,1
    80006cb0:	f8d400a3          	sb	a3,-127(s0)
    80006cb4:	0cb67263          	bgeu	a2,a1,80006d78 <__printf+0x410>
    80006cb8:	00f7f693          	andi	a3,a5,15
    80006cbc:	00dd86b3          	add	a3,s11,a3
    80006cc0:	0006c583          	lbu	a1,0(a3)
    80006cc4:	00f00613          	li	a2,15
    80006cc8:	0047d69b          	srliw	a3,a5,0x4
    80006ccc:	f8b40123          	sb	a1,-126(s0)
    80006cd0:	0047d593          	srli	a1,a5,0x4
    80006cd4:	28f67e63          	bgeu	a2,a5,80006f70 <__printf+0x608>
    80006cd8:	00f6f693          	andi	a3,a3,15
    80006cdc:	00dd86b3          	add	a3,s11,a3
    80006ce0:	0006c503          	lbu	a0,0(a3)
    80006ce4:	0087d813          	srli	a6,a5,0x8
    80006ce8:	0087d69b          	srliw	a3,a5,0x8
    80006cec:	f8a401a3          	sb	a0,-125(s0)
    80006cf0:	28b67663          	bgeu	a2,a1,80006f7c <__printf+0x614>
    80006cf4:	00f6f693          	andi	a3,a3,15
    80006cf8:	00dd86b3          	add	a3,s11,a3
    80006cfc:	0006c583          	lbu	a1,0(a3)
    80006d00:	00c7d513          	srli	a0,a5,0xc
    80006d04:	00c7d69b          	srliw	a3,a5,0xc
    80006d08:	f8b40223          	sb	a1,-124(s0)
    80006d0c:	29067a63          	bgeu	a2,a6,80006fa0 <__printf+0x638>
    80006d10:	00f6f693          	andi	a3,a3,15
    80006d14:	00dd86b3          	add	a3,s11,a3
    80006d18:	0006c583          	lbu	a1,0(a3)
    80006d1c:	0107d813          	srli	a6,a5,0x10
    80006d20:	0107d69b          	srliw	a3,a5,0x10
    80006d24:	f8b402a3          	sb	a1,-123(s0)
    80006d28:	28a67263          	bgeu	a2,a0,80006fac <__printf+0x644>
    80006d2c:	00f6f693          	andi	a3,a3,15
    80006d30:	00dd86b3          	add	a3,s11,a3
    80006d34:	0006c683          	lbu	a3,0(a3)
    80006d38:	0147d79b          	srliw	a5,a5,0x14
    80006d3c:	f8d40323          	sb	a3,-122(s0)
    80006d40:	21067663          	bgeu	a2,a6,80006f4c <__printf+0x5e4>
    80006d44:	02079793          	slli	a5,a5,0x20
    80006d48:	0207d793          	srli	a5,a5,0x20
    80006d4c:	00fd8db3          	add	s11,s11,a5
    80006d50:	000dc683          	lbu	a3,0(s11)
    80006d54:	00800793          	li	a5,8
    80006d58:	00700c93          	li	s9,7
    80006d5c:	f8d403a3          	sb	a3,-121(s0)
    80006d60:	00075c63          	bgez	a4,80006d78 <__printf+0x410>
    80006d64:	f9040713          	addi	a4,s0,-112
    80006d68:	00f70733          	add	a4,a4,a5
    80006d6c:	02d00693          	li	a3,45
    80006d70:	fed70823          	sb	a3,-16(a4)
    80006d74:	00078c93          	mv	s9,a5
    80006d78:	f8040793          	addi	a5,s0,-128
    80006d7c:	01978cb3          	add	s9,a5,s9
    80006d80:	f7f40d13          	addi	s10,s0,-129
    80006d84:	000cc503          	lbu	a0,0(s9)
    80006d88:	fffc8c93          	addi	s9,s9,-1
    80006d8c:	00000097          	auipc	ra,0x0
    80006d90:	9f8080e7          	jalr	-1544(ra) # 80006784 <consputc>
    80006d94:	ff9d18e3          	bne	s10,s9,80006d84 <__printf+0x41c>
    80006d98:	0100006f          	j	80006da8 <__printf+0x440>
    80006d9c:	00000097          	auipc	ra,0x0
    80006da0:	9e8080e7          	jalr	-1560(ra) # 80006784 <consputc>
    80006da4:	000c8493          	mv	s1,s9
    80006da8:	00094503          	lbu	a0,0(s2)
    80006dac:	c60510e3          	bnez	a0,80006a0c <__printf+0xa4>
    80006db0:	e40c0ee3          	beqz	s8,80006c0c <__printf+0x2a4>
    80006db4:	00005517          	auipc	a0,0x5
    80006db8:	aac50513          	addi	a0,a0,-1364 # 8000b860 <pr>
    80006dbc:	00001097          	auipc	ra,0x1
    80006dc0:	94c080e7          	jalr	-1716(ra) # 80007708 <release>
    80006dc4:	e49ff06f          	j	80006c0c <__printf+0x2a4>
    80006dc8:	f7843783          	ld	a5,-136(s0)
    80006dcc:	03000513          	li	a0,48
    80006dd0:	01000d13          	li	s10,16
    80006dd4:	00878713          	addi	a4,a5,8
    80006dd8:	0007bc83          	ld	s9,0(a5)
    80006ddc:	f6e43c23          	sd	a4,-136(s0)
    80006de0:	00000097          	auipc	ra,0x0
    80006de4:	9a4080e7          	jalr	-1628(ra) # 80006784 <consputc>
    80006de8:	07800513          	li	a0,120
    80006dec:	00000097          	auipc	ra,0x0
    80006df0:	998080e7          	jalr	-1640(ra) # 80006784 <consputc>
    80006df4:	00002d97          	auipc	s11,0x2
    80006df8:	b2cd8d93          	addi	s11,s11,-1236 # 80008920 <digits>
    80006dfc:	03ccd793          	srli	a5,s9,0x3c
    80006e00:	00fd87b3          	add	a5,s11,a5
    80006e04:	0007c503          	lbu	a0,0(a5)
    80006e08:	fffd0d1b          	addiw	s10,s10,-1
    80006e0c:	004c9c93          	slli	s9,s9,0x4
    80006e10:	00000097          	auipc	ra,0x0
    80006e14:	974080e7          	jalr	-1676(ra) # 80006784 <consputc>
    80006e18:	fe0d12e3          	bnez	s10,80006dfc <__printf+0x494>
    80006e1c:	f8dff06f          	j	80006da8 <__printf+0x440>
    80006e20:	f7843783          	ld	a5,-136(s0)
    80006e24:	0007bc83          	ld	s9,0(a5)
    80006e28:	00878793          	addi	a5,a5,8
    80006e2c:	f6f43c23          	sd	a5,-136(s0)
    80006e30:	000c9a63          	bnez	s9,80006e44 <__printf+0x4dc>
    80006e34:	1080006f          	j	80006f3c <__printf+0x5d4>
    80006e38:	001c8c93          	addi	s9,s9,1
    80006e3c:	00000097          	auipc	ra,0x0
    80006e40:	948080e7          	jalr	-1720(ra) # 80006784 <consputc>
    80006e44:	000cc503          	lbu	a0,0(s9)
    80006e48:	fe0518e3          	bnez	a0,80006e38 <__printf+0x4d0>
    80006e4c:	f5dff06f          	j	80006da8 <__printf+0x440>
    80006e50:	02500513          	li	a0,37
    80006e54:	00000097          	auipc	ra,0x0
    80006e58:	930080e7          	jalr	-1744(ra) # 80006784 <consputc>
    80006e5c:	000c8513          	mv	a0,s9
    80006e60:	00000097          	auipc	ra,0x0
    80006e64:	924080e7          	jalr	-1756(ra) # 80006784 <consputc>
    80006e68:	f41ff06f          	j	80006da8 <__printf+0x440>
    80006e6c:	02500513          	li	a0,37
    80006e70:	00000097          	auipc	ra,0x0
    80006e74:	914080e7          	jalr	-1772(ra) # 80006784 <consputc>
    80006e78:	f31ff06f          	j	80006da8 <__printf+0x440>
    80006e7c:	00030513          	mv	a0,t1
    80006e80:	00000097          	auipc	ra,0x0
    80006e84:	7bc080e7          	jalr	1980(ra) # 8000763c <acquire>
    80006e88:	b4dff06f          	j	800069d4 <__printf+0x6c>
    80006e8c:	40c0053b          	negw	a0,a2
    80006e90:	00a00713          	li	a4,10
    80006e94:	02e576bb          	remuw	a3,a0,a4
    80006e98:	00002d97          	auipc	s11,0x2
    80006e9c:	a88d8d93          	addi	s11,s11,-1400 # 80008920 <digits>
    80006ea0:	ff700593          	li	a1,-9
    80006ea4:	02069693          	slli	a3,a3,0x20
    80006ea8:	0206d693          	srli	a3,a3,0x20
    80006eac:	00dd86b3          	add	a3,s11,a3
    80006eb0:	0006c683          	lbu	a3,0(a3)
    80006eb4:	02e557bb          	divuw	a5,a0,a4
    80006eb8:	f8d40023          	sb	a3,-128(s0)
    80006ebc:	10b65e63          	bge	a2,a1,80006fd8 <__printf+0x670>
    80006ec0:	06300593          	li	a1,99
    80006ec4:	02e7f6bb          	remuw	a3,a5,a4
    80006ec8:	02069693          	slli	a3,a3,0x20
    80006ecc:	0206d693          	srli	a3,a3,0x20
    80006ed0:	00dd86b3          	add	a3,s11,a3
    80006ed4:	0006c683          	lbu	a3,0(a3)
    80006ed8:	02e7d73b          	divuw	a4,a5,a4
    80006edc:	00200793          	li	a5,2
    80006ee0:	f8d400a3          	sb	a3,-127(s0)
    80006ee4:	bca5ece3          	bltu	a1,a0,80006abc <__printf+0x154>
    80006ee8:	ce5ff06f          	j	80006bcc <__printf+0x264>
    80006eec:	40e007bb          	negw	a5,a4
    80006ef0:	00002d97          	auipc	s11,0x2
    80006ef4:	a30d8d93          	addi	s11,s11,-1488 # 80008920 <digits>
    80006ef8:	00f7f693          	andi	a3,a5,15
    80006efc:	00dd86b3          	add	a3,s11,a3
    80006f00:	0006c583          	lbu	a1,0(a3)
    80006f04:	ff100613          	li	a2,-15
    80006f08:	0047d69b          	srliw	a3,a5,0x4
    80006f0c:	f8b40023          	sb	a1,-128(s0)
    80006f10:	0047d59b          	srliw	a1,a5,0x4
    80006f14:	0ac75e63          	bge	a4,a2,80006fd0 <__printf+0x668>
    80006f18:	00f6f693          	andi	a3,a3,15
    80006f1c:	00dd86b3          	add	a3,s11,a3
    80006f20:	0006c603          	lbu	a2,0(a3)
    80006f24:	00f00693          	li	a3,15
    80006f28:	0087d79b          	srliw	a5,a5,0x8
    80006f2c:	f8c400a3          	sb	a2,-127(s0)
    80006f30:	d8b6e4e3          	bltu	a3,a1,80006cb8 <__printf+0x350>
    80006f34:	00200793          	li	a5,2
    80006f38:	e2dff06f          	j	80006d64 <__printf+0x3fc>
    80006f3c:	00002c97          	auipc	s9,0x2
    80006f40:	9c4c8c93          	addi	s9,s9,-1596 # 80008900 <_ZTV9Semaphore+0x158>
    80006f44:	02800513          	li	a0,40
    80006f48:	ef1ff06f          	j	80006e38 <__printf+0x4d0>
    80006f4c:	00700793          	li	a5,7
    80006f50:	00600c93          	li	s9,6
    80006f54:	e0dff06f          	j	80006d60 <__printf+0x3f8>
    80006f58:	00700793          	li	a5,7
    80006f5c:	00600c93          	li	s9,6
    80006f60:	c69ff06f          	j	80006bc8 <__printf+0x260>
    80006f64:	00300793          	li	a5,3
    80006f68:	00200c93          	li	s9,2
    80006f6c:	c5dff06f          	j	80006bc8 <__printf+0x260>
    80006f70:	00300793          	li	a5,3
    80006f74:	00200c93          	li	s9,2
    80006f78:	de9ff06f          	j	80006d60 <__printf+0x3f8>
    80006f7c:	00400793          	li	a5,4
    80006f80:	00300c93          	li	s9,3
    80006f84:	dddff06f          	j	80006d60 <__printf+0x3f8>
    80006f88:	00400793          	li	a5,4
    80006f8c:	00300c93          	li	s9,3
    80006f90:	c39ff06f          	j	80006bc8 <__printf+0x260>
    80006f94:	00500793          	li	a5,5
    80006f98:	00400c93          	li	s9,4
    80006f9c:	c2dff06f          	j	80006bc8 <__printf+0x260>
    80006fa0:	00500793          	li	a5,5
    80006fa4:	00400c93          	li	s9,4
    80006fa8:	db9ff06f          	j	80006d60 <__printf+0x3f8>
    80006fac:	00600793          	li	a5,6
    80006fb0:	00500c93          	li	s9,5
    80006fb4:	dadff06f          	j	80006d60 <__printf+0x3f8>
    80006fb8:	00600793          	li	a5,6
    80006fbc:	00500c93          	li	s9,5
    80006fc0:	c09ff06f          	j	80006bc8 <__printf+0x260>
    80006fc4:	00800793          	li	a5,8
    80006fc8:	00700c93          	li	s9,7
    80006fcc:	bfdff06f          	j	80006bc8 <__printf+0x260>
    80006fd0:	00100793          	li	a5,1
    80006fd4:	d91ff06f          	j	80006d64 <__printf+0x3fc>
    80006fd8:	00100793          	li	a5,1
    80006fdc:	bf1ff06f          	j	80006bcc <__printf+0x264>
    80006fe0:	00900793          	li	a5,9
    80006fe4:	00800c93          	li	s9,8
    80006fe8:	be1ff06f          	j	80006bc8 <__printf+0x260>
    80006fec:	00002517          	auipc	a0,0x2
    80006ff0:	91c50513          	addi	a0,a0,-1764 # 80008908 <_ZTV9Semaphore+0x160>
    80006ff4:	00000097          	auipc	ra,0x0
    80006ff8:	918080e7          	jalr	-1768(ra) # 8000690c <panic>

0000000080006ffc <printfinit>:
    80006ffc:	fe010113          	addi	sp,sp,-32
    80007000:	00813823          	sd	s0,16(sp)
    80007004:	00913423          	sd	s1,8(sp)
    80007008:	00113c23          	sd	ra,24(sp)
    8000700c:	02010413          	addi	s0,sp,32
    80007010:	00005497          	auipc	s1,0x5
    80007014:	85048493          	addi	s1,s1,-1968 # 8000b860 <pr>
    80007018:	00048513          	mv	a0,s1
    8000701c:	00002597          	auipc	a1,0x2
    80007020:	8fc58593          	addi	a1,a1,-1796 # 80008918 <_ZTV9Semaphore+0x170>
    80007024:	00000097          	auipc	ra,0x0
    80007028:	5f4080e7          	jalr	1524(ra) # 80007618 <initlock>
    8000702c:	01813083          	ld	ra,24(sp)
    80007030:	01013403          	ld	s0,16(sp)
    80007034:	0004ac23          	sw	zero,24(s1)
    80007038:	00813483          	ld	s1,8(sp)
    8000703c:	02010113          	addi	sp,sp,32
    80007040:	00008067          	ret

0000000080007044 <uartinit>:
    80007044:	ff010113          	addi	sp,sp,-16
    80007048:	00813423          	sd	s0,8(sp)
    8000704c:	01010413          	addi	s0,sp,16
    80007050:	100007b7          	lui	a5,0x10000
    80007054:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    80007058:	f8000713          	li	a4,-128
    8000705c:	00e781a3          	sb	a4,3(a5)
    80007060:	00300713          	li	a4,3
    80007064:	00e78023          	sb	a4,0(a5)
    80007068:	000780a3          	sb	zero,1(a5)
    8000706c:	00e781a3          	sb	a4,3(a5)
    80007070:	00700693          	li	a3,7
    80007074:	00d78123          	sb	a3,2(a5)
    80007078:	00e780a3          	sb	a4,1(a5)
    8000707c:	00813403          	ld	s0,8(sp)
    80007080:	01010113          	addi	sp,sp,16
    80007084:	00008067          	ret

0000000080007088 <uartputc>:
    80007088:	00003797          	auipc	a5,0x3
    8000708c:	5887a783          	lw	a5,1416(a5) # 8000a610 <panicked>
    80007090:	00078463          	beqz	a5,80007098 <uartputc+0x10>
    80007094:	0000006f          	j	80007094 <uartputc+0xc>
    80007098:	fd010113          	addi	sp,sp,-48
    8000709c:	02813023          	sd	s0,32(sp)
    800070a0:	00913c23          	sd	s1,24(sp)
    800070a4:	01213823          	sd	s2,16(sp)
    800070a8:	01313423          	sd	s3,8(sp)
    800070ac:	02113423          	sd	ra,40(sp)
    800070b0:	03010413          	addi	s0,sp,48
    800070b4:	00003917          	auipc	s2,0x3
    800070b8:	56490913          	addi	s2,s2,1380 # 8000a618 <uart_tx_r>
    800070bc:	00093783          	ld	a5,0(s2)
    800070c0:	00003497          	auipc	s1,0x3
    800070c4:	56048493          	addi	s1,s1,1376 # 8000a620 <uart_tx_w>
    800070c8:	0004b703          	ld	a4,0(s1)
    800070cc:	02078693          	addi	a3,a5,32
    800070d0:	00050993          	mv	s3,a0
    800070d4:	02e69c63          	bne	a3,a4,8000710c <uartputc+0x84>
    800070d8:	00001097          	auipc	ra,0x1
    800070dc:	834080e7          	jalr	-1996(ra) # 8000790c <push_on>
    800070e0:	00093783          	ld	a5,0(s2)
    800070e4:	0004b703          	ld	a4,0(s1)
    800070e8:	02078793          	addi	a5,a5,32
    800070ec:	00e79463          	bne	a5,a4,800070f4 <uartputc+0x6c>
    800070f0:	0000006f          	j	800070f0 <uartputc+0x68>
    800070f4:	00001097          	auipc	ra,0x1
    800070f8:	88c080e7          	jalr	-1908(ra) # 80007980 <pop_on>
    800070fc:	00093783          	ld	a5,0(s2)
    80007100:	0004b703          	ld	a4,0(s1)
    80007104:	02078693          	addi	a3,a5,32
    80007108:	fce688e3          	beq	a3,a4,800070d8 <uartputc+0x50>
    8000710c:	01f77693          	andi	a3,a4,31
    80007110:	00004597          	auipc	a1,0x4
    80007114:	77058593          	addi	a1,a1,1904 # 8000b880 <uart_tx_buf>
    80007118:	00d586b3          	add	a3,a1,a3
    8000711c:	00170713          	addi	a4,a4,1
    80007120:	01368023          	sb	s3,0(a3)
    80007124:	00e4b023          	sd	a4,0(s1)
    80007128:	10000637          	lui	a2,0x10000
    8000712c:	02f71063          	bne	a4,a5,8000714c <uartputc+0xc4>
    80007130:	0340006f          	j	80007164 <uartputc+0xdc>
    80007134:	00074703          	lbu	a4,0(a4)
    80007138:	00f93023          	sd	a5,0(s2)
    8000713c:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80007140:	00093783          	ld	a5,0(s2)
    80007144:	0004b703          	ld	a4,0(s1)
    80007148:	00f70e63          	beq	a4,a5,80007164 <uartputc+0xdc>
    8000714c:	00564683          	lbu	a3,5(a2)
    80007150:	01f7f713          	andi	a4,a5,31
    80007154:	00e58733          	add	a4,a1,a4
    80007158:	0206f693          	andi	a3,a3,32
    8000715c:	00178793          	addi	a5,a5,1
    80007160:	fc069ae3          	bnez	a3,80007134 <uartputc+0xac>
    80007164:	02813083          	ld	ra,40(sp)
    80007168:	02013403          	ld	s0,32(sp)
    8000716c:	01813483          	ld	s1,24(sp)
    80007170:	01013903          	ld	s2,16(sp)
    80007174:	00813983          	ld	s3,8(sp)
    80007178:	03010113          	addi	sp,sp,48
    8000717c:	00008067          	ret

0000000080007180 <uartputc_sync>:
    80007180:	ff010113          	addi	sp,sp,-16
    80007184:	00813423          	sd	s0,8(sp)
    80007188:	01010413          	addi	s0,sp,16
    8000718c:	00003717          	auipc	a4,0x3
    80007190:	48472703          	lw	a4,1156(a4) # 8000a610 <panicked>
    80007194:	02071663          	bnez	a4,800071c0 <uartputc_sync+0x40>
    80007198:	00050793          	mv	a5,a0
    8000719c:	100006b7          	lui	a3,0x10000
    800071a0:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    800071a4:	02077713          	andi	a4,a4,32
    800071a8:	fe070ce3          	beqz	a4,800071a0 <uartputc_sync+0x20>
    800071ac:	0ff7f793          	andi	a5,a5,255
    800071b0:	00f68023          	sb	a5,0(a3)
    800071b4:	00813403          	ld	s0,8(sp)
    800071b8:	01010113          	addi	sp,sp,16
    800071bc:	00008067          	ret
    800071c0:	0000006f          	j	800071c0 <uartputc_sync+0x40>

00000000800071c4 <uartstart>:
    800071c4:	ff010113          	addi	sp,sp,-16
    800071c8:	00813423          	sd	s0,8(sp)
    800071cc:	01010413          	addi	s0,sp,16
    800071d0:	00003617          	auipc	a2,0x3
    800071d4:	44860613          	addi	a2,a2,1096 # 8000a618 <uart_tx_r>
    800071d8:	00003517          	auipc	a0,0x3
    800071dc:	44850513          	addi	a0,a0,1096 # 8000a620 <uart_tx_w>
    800071e0:	00063783          	ld	a5,0(a2)
    800071e4:	00053703          	ld	a4,0(a0)
    800071e8:	04f70263          	beq	a4,a5,8000722c <uartstart+0x68>
    800071ec:	100005b7          	lui	a1,0x10000
    800071f0:	00004817          	auipc	a6,0x4
    800071f4:	69080813          	addi	a6,a6,1680 # 8000b880 <uart_tx_buf>
    800071f8:	01c0006f          	j	80007214 <uartstart+0x50>
    800071fc:	0006c703          	lbu	a4,0(a3)
    80007200:	00f63023          	sd	a5,0(a2)
    80007204:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007208:	00063783          	ld	a5,0(a2)
    8000720c:	00053703          	ld	a4,0(a0)
    80007210:	00f70e63          	beq	a4,a5,8000722c <uartstart+0x68>
    80007214:	01f7f713          	andi	a4,a5,31
    80007218:	00e806b3          	add	a3,a6,a4
    8000721c:	0055c703          	lbu	a4,5(a1)
    80007220:	00178793          	addi	a5,a5,1
    80007224:	02077713          	andi	a4,a4,32
    80007228:	fc071ae3          	bnez	a4,800071fc <uartstart+0x38>
    8000722c:	00813403          	ld	s0,8(sp)
    80007230:	01010113          	addi	sp,sp,16
    80007234:	00008067          	ret

0000000080007238 <uartgetc>:
    80007238:	ff010113          	addi	sp,sp,-16
    8000723c:	00813423          	sd	s0,8(sp)
    80007240:	01010413          	addi	s0,sp,16
    80007244:	10000737          	lui	a4,0x10000
    80007248:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    8000724c:	0017f793          	andi	a5,a5,1
    80007250:	00078c63          	beqz	a5,80007268 <uartgetc+0x30>
    80007254:	00074503          	lbu	a0,0(a4)
    80007258:	0ff57513          	andi	a0,a0,255
    8000725c:	00813403          	ld	s0,8(sp)
    80007260:	01010113          	addi	sp,sp,16
    80007264:	00008067          	ret
    80007268:	fff00513          	li	a0,-1
    8000726c:	ff1ff06f          	j	8000725c <uartgetc+0x24>

0000000080007270 <uartintr>:
    80007270:	100007b7          	lui	a5,0x10000
    80007274:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80007278:	0017f793          	andi	a5,a5,1
    8000727c:	0a078463          	beqz	a5,80007324 <uartintr+0xb4>
    80007280:	fe010113          	addi	sp,sp,-32
    80007284:	00813823          	sd	s0,16(sp)
    80007288:	00913423          	sd	s1,8(sp)
    8000728c:	00113c23          	sd	ra,24(sp)
    80007290:	02010413          	addi	s0,sp,32
    80007294:	100004b7          	lui	s1,0x10000
    80007298:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    8000729c:	0ff57513          	andi	a0,a0,255
    800072a0:	fffff097          	auipc	ra,0xfffff
    800072a4:	534080e7          	jalr	1332(ra) # 800067d4 <consoleintr>
    800072a8:	0054c783          	lbu	a5,5(s1)
    800072ac:	0017f793          	andi	a5,a5,1
    800072b0:	fe0794e3          	bnez	a5,80007298 <uartintr+0x28>
    800072b4:	00003617          	auipc	a2,0x3
    800072b8:	36460613          	addi	a2,a2,868 # 8000a618 <uart_tx_r>
    800072bc:	00003517          	auipc	a0,0x3
    800072c0:	36450513          	addi	a0,a0,868 # 8000a620 <uart_tx_w>
    800072c4:	00063783          	ld	a5,0(a2)
    800072c8:	00053703          	ld	a4,0(a0)
    800072cc:	04f70263          	beq	a4,a5,80007310 <uartintr+0xa0>
    800072d0:	100005b7          	lui	a1,0x10000
    800072d4:	00004817          	auipc	a6,0x4
    800072d8:	5ac80813          	addi	a6,a6,1452 # 8000b880 <uart_tx_buf>
    800072dc:	01c0006f          	j	800072f8 <uartintr+0x88>
    800072e0:	0006c703          	lbu	a4,0(a3)
    800072e4:	00f63023          	sd	a5,0(a2)
    800072e8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    800072ec:	00063783          	ld	a5,0(a2)
    800072f0:	00053703          	ld	a4,0(a0)
    800072f4:	00f70e63          	beq	a4,a5,80007310 <uartintr+0xa0>
    800072f8:	01f7f713          	andi	a4,a5,31
    800072fc:	00e806b3          	add	a3,a6,a4
    80007300:	0055c703          	lbu	a4,5(a1)
    80007304:	00178793          	addi	a5,a5,1
    80007308:	02077713          	andi	a4,a4,32
    8000730c:	fc071ae3          	bnez	a4,800072e0 <uartintr+0x70>
    80007310:	01813083          	ld	ra,24(sp)
    80007314:	01013403          	ld	s0,16(sp)
    80007318:	00813483          	ld	s1,8(sp)
    8000731c:	02010113          	addi	sp,sp,32
    80007320:	00008067          	ret
    80007324:	00003617          	auipc	a2,0x3
    80007328:	2f460613          	addi	a2,a2,756 # 8000a618 <uart_tx_r>
    8000732c:	00003517          	auipc	a0,0x3
    80007330:	2f450513          	addi	a0,a0,756 # 8000a620 <uart_tx_w>
    80007334:	00063783          	ld	a5,0(a2)
    80007338:	00053703          	ld	a4,0(a0)
    8000733c:	04f70263          	beq	a4,a5,80007380 <uartintr+0x110>
    80007340:	100005b7          	lui	a1,0x10000
    80007344:	00004817          	auipc	a6,0x4
    80007348:	53c80813          	addi	a6,a6,1340 # 8000b880 <uart_tx_buf>
    8000734c:	01c0006f          	j	80007368 <uartintr+0xf8>
    80007350:	0006c703          	lbu	a4,0(a3)
    80007354:	00f63023          	sd	a5,0(a2)
    80007358:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    8000735c:	00063783          	ld	a5,0(a2)
    80007360:	00053703          	ld	a4,0(a0)
    80007364:	02f70063          	beq	a4,a5,80007384 <uartintr+0x114>
    80007368:	01f7f713          	andi	a4,a5,31
    8000736c:	00e806b3          	add	a3,a6,a4
    80007370:	0055c703          	lbu	a4,5(a1)
    80007374:	00178793          	addi	a5,a5,1
    80007378:	02077713          	andi	a4,a4,32
    8000737c:	fc071ae3          	bnez	a4,80007350 <uartintr+0xe0>
    80007380:	00008067          	ret
    80007384:	00008067          	ret

0000000080007388 <kinit>:
    80007388:	fc010113          	addi	sp,sp,-64
    8000738c:	02913423          	sd	s1,40(sp)
    80007390:	fffff7b7          	lui	a5,0xfffff
    80007394:	00005497          	auipc	s1,0x5
    80007398:	50b48493          	addi	s1,s1,1291 # 8000c89f <end+0xfff>
    8000739c:	02813823          	sd	s0,48(sp)
    800073a0:	01313c23          	sd	s3,24(sp)
    800073a4:	00f4f4b3          	and	s1,s1,a5
    800073a8:	02113c23          	sd	ra,56(sp)
    800073ac:	03213023          	sd	s2,32(sp)
    800073b0:	01413823          	sd	s4,16(sp)
    800073b4:	01513423          	sd	s5,8(sp)
    800073b8:	04010413          	addi	s0,sp,64
    800073bc:	000017b7          	lui	a5,0x1
    800073c0:	01100993          	li	s3,17
    800073c4:	00f487b3          	add	a5,s1,a5
    800073c8:	01b99993          	slli	s3,s3,0x1b
    800073cc:	06f9e063          	bltu	s3,a5,8000742c <kinit+0xa4>
    800073d0:	00004a97          	auipc	s5,0x4
    800073d4:	4d0a8a93          	addi	s5,s5,1232 # 8000b8a0 <end>
    800073d8:	0754ec63          	bltu	s1,s5,80007450 <kinit+0xc8>
    800073dc:	0734fa63          	bgeu	s1,s3,80007450 <kinit+0xc8>
    800073e0:	00088a37          	lui	s4,0x88
    800073e4:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    800073e8:	00003917          	auipc	s2,0x3
    800073ec:	24090913          	addi	s2,s2,576 # 8000a628 <kmem>
    800073f0:	00ca1a13          	slli	s4,s4,0xc
    800073f4:	0140006f          	j	80007408 <kinit+0x80>
    800073f8:	000017b7          	lui	a5,0x1
    800073fc:	00f484b3          	add	s1,s1,a5
    80007400:	0554e863          	bltu	s1,s5,80007450 <kinit+0xc8>
    80007404:	0534f663          	bgeu	s1,s3,80007450 <kinit+0xc8>
    80007408:	00001637          	lui	a2,0x1
    8000740c:	00100593          	li	a1,1
    80007410:	00048513          	mv	a0,s1
    80007414:	00000097          	auipc	ra,0x0
    80007418:	5e4080e7          	jalr	1508(ra) # 800079f8 <__memset>
    8000741c:	00093783          	ld	a5,0(s2)
    80007420:	00f4b023          	sd	a5,0(s1)
    80007424:	00993023          	sd	s1,0(s2)
    80007428:	fd4498e3          	bne	s1,s4,800073f8 <kinit+0x70>
    8000742c:	03813083          	ld	ra,56(sp)
    80007430:	03013403          	ld	s0,48(sp)
    80007434:	02813483          	ld	s1,40(sp)
    80007438:	02013903          	ld	s2,32(sp)
    8000743c:	01813983          	ld	s3,24(sp)
    80007440:	01013a03          	ld	s4,16(sp)
    80007444:	00813a83          	ld	s5,8(sp)
    80007448:	04010113          	addi	sp,sp,64
    8000744c:	00008067          	ret
    80007450:	00001517          	auipc	a0,0x1
    80007454:	4e850513          	addi	a0,a0,1256 # 80008938 <digits+0x18>
    80007458:	fffff097          	auipc	ra,0xfffff
    8000745c:	4b4080e7          	jalr	1204(ra) # 8000690c <panic>

0000000080007460 <freerange>:
    80007460:	fc010113          	addi	sp,sp,-64
    80007464:	000017b7          	lui	a5,0x1
    80007468:	02913423          	sd	s1,40(sp)
    8000746c:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80007470:	009504b3          	add	s1,a0,s1
    80007474:	fffff537          	lui	a0,0xfffff
    80007478:	02813823          	sd	s0,48(sp)
    8000747c:	02113c23          	sd	ra,56(sp)
    80007480:	03213023          	sd	s2,32(sp)
    80007484:	01313c23          	sd	s3,24(sp)
    80007488:	01413823          	sd	s4,16(sp)
    8000748c:	01513423          	sd	s5,8(sp)
    80007490:	01613023          	sd	s6,0(sp)
    80007494:	04010413          	addi	s0,sp,64
    80007498:	00a4f4b3          	and	s1,s1,a0
    8000749c:	00f487b3          	add	a5,s1,a5
    800074a0:	06f5e463          	bltu	a1,a5,80007508 <freerange+0xa8>
    800074a4:	00004a97          	auipc	s5,0x4
    800074a8:	3fca8a93          	addi	s5,s5,1020 # 8000b8a0 <end>
    800074ac:	0954e263          	bltu	s1,s5,80007530 <freerange+0xd0>
    800074b0:	01100993          	li	s3,17
    800074b4:	01b99993          	slli	s3,s3,0x1b
    800074b8:	0734fc63          	bgeu	s1,s3,80007530 <freerange+0xd0>
    800074bc:	00058a13          	mv	s4,a1
    800074c0:	00003917          	auipc	s2,0x3
    800074c4:	16890913          	addi	s2,s2,360 # 8000a628 <kmem>
    800074c8:	00002b37          	lui	s6,0x2
    800074cc:	0140006f          	j	800074e0 <freerange+0x80>
    800074d0:	000017b7          	lui	a5,0x1
    800074d4:	00f484b3          	add	s1,s1,a5
    800074d8:	0554ec63          	bltu	s1,s5,80007530 <freerange+0xd0>
    800074dc:	0534fa63          	bgeu	s1,s3,80007530 <freerange+0xd0>
    800074e0:	00001637          	lui	a2,0x1
    800074e4:	00100593          	li	a1,1
    800074e8:	00048513          	mv	a0,s1
    800074ec:	00000097          	auipc	ra,0x0
    800074f0:	50c080e7          	jalr	1292(ra) # 800079f8 <__memset>
    800074f4:	00093703          	ld	a4,0(s2)
    800074f8:	016487b3          	add	a5,s1,s6
    800074fc:	00e4b023          	sd	a4,0(s1)
    80007500:	00993023          	sd	s1,0(s2)
    80007504:	fcfa76e3          	bgeu	s4,a5,800074d0 <freerange+0x70>
    80007508:	03813083          	ld	ra,56(sp)
    8000750c:	03013403          	ld	s0,48(sp)
    80007510:	02813483          	ld	s1,40(sp)
    80007514:	02013903          	ld	s2,32(sp)
    80007518:	01813983          	ld	s3,24(sp)
    8000751c:	01013a03          	ld	s4,16(sp)
    80007520:	00813a83          	ld	s5,8(sp)
    80007524:	00013b03          	ld	s6,0(sp)
    80007528:	04010113          	addi	sp,sp,64
    8000752c:	00008067          	ret
    80007530:	00001517          	auipc	a0,0x1
    80007534:	40850513          	addi	a0,a0,1032 # 80008938 <digits+0x18>
    80007538:	fffff097          	auipc	ra,0xfffff
    8000753c:	3d4080e7          	jalr	980(ra) # 8000690c <panic>

0000000080007540 <kfree>:
    80007540:	fe010113          	addi	sp,sp,-32
    80007544:	00813823          	sd	s0,16(sp)
    80007548:	00113c23          	sd	ra,24(sp)
    8000754c:	00913423          	sd	s1,8(sp)
    80007550:	02010413          	addi	s0,sp,32
    80007554:	03451793          	slli	a5,a0,0x34
    80007558:	04079c63          	bnez	a5,800075b0 <kfree+0x70>
    8000755c:	00004797          	auipc	a5,0x4
    80007560:	34478793          	addi	a5,a5,836 # 8000b8a0 <end>
    80007564:	00050493          	mv	s1,a0
    80007568:	04f56463          	bltu	a0,a5,800075b0 <kfree+0x70>
    8000756c:	01100793          	li	a5,17
    80007570:	01b79793          	slli	a5,a5,0x1b
    80007574:	02f57e63          	bgeu	a0,a5,800075b0 <kfree+0x70>
    80007578:	00001637          	lui	a2,0x1
    8000757c:	00100593          	li	a1,1
    80007580:	00000097          	auipc	ra,0x0
    80007584:	478080e7          	jalr	1144(ra) # 800079f8 <__memset>
    80007588:	00003797          	auipc	a5,0x3
    8000758c:	0a078793          	addi	a5,a5,160 # 8000a628 <kmem>
    80007590:	0007b703          	ld	a4,0(a5)
    80007594:	01813083          	ld	ra,24(sp)
    80007598:	01013403          	ld	s0,16(sp)
    8000759c:	00e4b023          	sd	a4,0(s1)
    800075a0:	0097b023          	sd	s1,0(a5)
    800075a4:	00813483          	ld	s1,8(sp)
    800075a8:	02010113          	addi	sp,sp,32
    800075ac:	00008067          	ret
    800075b0:	00001517          	auipc	a0,0x1
    800075b4:	38850513          	addi	a0,a0,904 # 80008938 <digits+0x18>
    800075b8:	fffff097          	auipc	ra,0xfffff
    800075bc:	354080e7          	jalr	852(ra) # 8000690c <panic>

00000000800075c0 <kalloc>:
    800075c0:	fe010113          	addi	sp,sp,-32
    800075c4:	00813823          	sd	s0,16(sp)
    800075c8:	00913423          	sd	s1,8(sp)
    800075cc:	00113c23          	sd	ra,24(sp)
    800075d0:	02010413          	addi	s0,sp,32
    800075d4:	00003797          	auipc	a5,0x3
    800075d8:	05478793          	addi	a5,a5,84 # 8000a628 <kmem>
    800075dc:	0007b483          	ld	s1,0(a5)
    800075e0:	02048063          	beqz	s1,80007600 <kalloc+0x40>
    800075e4:	0004b703          	ld	a4,0(s1)
    800075e8:	00001637          	lui	a2,0x1
    800075ec:	00500593          	li	a1,5
    800075f0:	00048513          	mv	a0,s1
    800075f4:	00e7b023          	sd	a4,0(a5)
    800075f8:	00000097          	auipc	ra,0x0
    800075fc:	400080e7          	jalr	1024(ra) # 800079f8 <__memset>
    80007600:	01813083          	ld	ra,24(sp)
    80007604:	01013403          	ld	s0,16(sp)
    80007608:	00048513          	mv	a0,s1
    8000760c:	00813483          	ld	s1,8(sp)
    80007610:	02010113          	addi	sp,sp,32
    80007614:	00008067          	ret

0000000080007618 <initlock>:
    80007618:	ff010113          	addi	sp,sp,-16
    8000761c:	00813423          	sd	s0,8(sp)
    80007620:	01010413          	addi	s0,sp,16
    80007624:	00813403          	ld	s0,8(sp)
    80007628:	00b53423          	sd	a1,8(a0)
    8000762c:	00052023          	sw	zero,0(a0)
    80007630:	00053823          	sd	zero,16(a0)
    80007634:	01010113          	addi	sp,sp,16
    80007638:	00008067          	ret

000000008000763c <acquire>:
    8000763c:	fe010113          	addi	sp,sp,-32
    80007640:	00813823          	sd	s0,16(sp)
    80007644:	00913423          	sd	s1,8(sp)
    80007648:	00113c23          	sd	ra,24(sp)
    8000764c:	01213023          	sd	s2,0(sp)
    80007650:	02010413          	addi	s0,sp,32
    80007654:	00050493          	mv	s1,a0
    80007658:	10002973          	csrr	s2,sstatus
    8000765c:	100027f3          	csrr	a5,sstatus
    80007660:	ffd7f793          	andi	a5,a5,-3
    80007664:	10079073          	csrw	sstatus,a5
    80007668:	fffff097          	auipc	ra,0xfffff
    8000766c:	8e8080e7          	jalr	-1816(ra) # 80005f50 <mycpu>
    80007670:	07852783          	lw	a5,120(a0)
    80007674:	06078e63          	beqz	a5,800076f0 <acquire+0xb4>
    80007678:	fffff097          	auipc	ra,0xfffff
    8000767c:	8d8080e7          	jalr	-1832(ra) # 80005f50 <mycpu>
    80007680:	07852783          	lw	a5,120(a0)
    80007684:	0004a703          	lw	a4,0(s1)
    80007688:	0017879b          	addiw	a5,a5,1
    8000768c:	06f52c23          	sw	a5,120(a0)
    80007690:	04071063          	bnez	a4,800076d0 <acquire+0x94>
    80007694:	00100713          	li	a4,1
    80007698:	00070793          	mv	a5,a4
    8000769c:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    800076a0:	0007879b          	sext.w	a5,a5
    800076a4:	fe079ae3          	bnez	a5,80007698 <acquire+0x5c>
    800076a8:	0ff0000f          	fence
    800076ac:	fffff097          	auipc	ra,0xfffff
    800076b0:	8a4080e7          	jalr	-1884(ra) # 80005f50 <mycpu>
    800076b4:	01813083          	ld	ra,24(sp)
    800076b8:	01013403          	ld	s0,16(sp)
    800076bc:	00a4b823          	sd	a0,16(s1)
    800076c0:	00013903          	ld	s2,0(sp)
    800076c4:	00813483          	ld	s1,8(sp)
    800076c8:	02010113          	addi	sp,sp,32
    800076cc:	00008067          	ret
    800076d0:	0104b903          	ld	s2,16(s1)
    800076d4:	fffff097          	auipc	ra,0xfffff
    800076d8:	87c080e7          	jalr	-1924(ra) # 80005f50 <mycpu>
    800076dc:	faa91ce3          	bne	s2,a0,80007694 <acquire+0x58>
    800076e0:	00001517          	auipc	a0,0x1
    800076e4:	26050513          	addi	a0,a0,608 # 80008940 <digits+0x20>
    800076e8:	fffff097          	auipc	ra,0xfffff
    800076ec:	224080e7          	jalr	548(ra) # 8000690c <panic>
    800076f0:	00195913          	srli	s2,s2,0x1
    800076f4:	fffff097          	auipc	ra,0xfffff
    800076f8:	85c080e7          	jalr	-1956(ra) # 80005f50 <mycpu>
    800076fc:	00197913          	andi	s2,s2,1
    80007700:	07252e23          	sw	s2,124(a0)
    80007704:	f75ff06f          	j	80007678 <acquire+0x3c>

0000000080007708 <release>:
    80007708:	fe010113          	addi	sp,sp,-32
    8000770c:	00813823          	sd	s0,16(sp)
    80007710:	00113c23          	sd	ra,24(sp)
    80007714:	00913423          	sd	s1,8(sp)
    80007718:	01213023          	sd	s2,0(sp)
    8000771c:	02010413          	addi	s0,sp,32
    80007720:	00052783          	lw	a5,0(a0)
    80007724:	00079a63          	bnez	a5,80007738 <release+0x30>
    80007728:	00001517          	auipc	a0,0x1
    8000772c:	22050513          	addi	a0,a0,544 # 80008948 <digits+0x28>
    80007730:	fffff097          	auipc	ra,0xfffff
    80007734:	1dc080e7          	jalr	476(ra) # 8000690c <panic>
    80007738:	01053903          	ld	s2,16(a0)
    8000773c:	00050493          	mv	s1,a0
    80007740:	fffff097          	auipc	ra,0xfffff
    80007744:	810080e7          	jalr	-2032(ra) # 80005f50 <mycpu>
    80007748:	fea910e3          	bne	s2,a0,80007728 <release+0x20>
    8000774c:	0004b823          	sd	zero,16(s1)
    80007750:	0ff0000f          	fence
    80007754:	0f50000f          	fence	iorw,ow
    80007758:	0804a02f          	amoswap.w	zero,zero,(s1)
    8000775c:	ffffe097          	auipc	ra,0xffffe
    80007760:	7f4080e7          	jalr	2036(ra) # 80005f50 <mycpu>
    80007764:	100027f3          	csrr	a5,sstatus
    80007768:	0027f793          	andi	a5,a5,2
    8000776c:	04079a63          	bnez	a5,800077c0 <release+0xb8>
    80007770:	07852783          	lw	a5,120(a0)
    80007774:	02f05e63          	blez	a5,800077b0 <release+0xa8>
    80007778:	fff7871b          	addiw	a4,a5,-1
    8000777c:	06e52c23          	sw	a4,120(a0)
    80007780:	00071c63          	bnez	a4,80007798 <release+0x90>
    80007784:	07c52783          	lw	a5,124(a0)
    80007788:	00078863          	beqz	a5,80007798 <release+0x90>
    8000778c:	100027f3          	csrr	a5,sstatus
    80007790:	0027e793          	ori	a5,a5,2
    80007794:	10079073          	csrw	sstatus,a5
    80007798:	01813083          	ld	ra,24(sp)
    8000779c:	01013403          	ld	s0,16(sp)
    800077a0:	00813483          	ld	s1,8(sp)
    800077a4:	00013903          	ld	s2,0(sp)
    800077a8:	02010113          	addi	sp,sp,32
    800077ac:	00008067          	ret
    800077b0:	00001517          	auipc	a0,0x1
    800077b4:	1b850513          	addi	a0,a0,440 # 80008968 <digits+0x48>
    800077b8:	fffff097          	auipc	ra,0xfffff
    800077bc:	154080e7          	jalr	340(ra) # 8000690c <panic>
    800077c0:	00001517          	auipc	a0,0x1
    800077c4:	19050513          	addi	a0,a0,400 # 80008950 <digits+0x30>
    800077c8:	fffff097          	auipc	ra,0xfffff
    800077cc:	144080e7          	jalr	324(ra) # 8000690c <panic>

00000000800077d0 <holding>:
    800077d0:	00052783          	lw	a5,0(a0)
    800077d4:	00079663          	bnez	a5,800077e0 <holding+0x10>
    800077d8:	00000513          	li	a0,0
    800077dc:	00008067          	ret
    800077e0:	fe010113          	addi	sp,sp,-32
    800077e4:	00813823          	sd	s0,16(sp)
    800077e8:	00913423          	sd	s1,8(sp)
    800077ec:	00113c23          	sd	ra,24(sp)
    800077f0:	02010413          	addi	s0,sp,32
    800077f4:	01053483          	ld	s1,16(a0)
    800077f8:	ffffe097          	auipc	ra,0xffffe
    800077fc:	758080e7          	jalr	1880(ra) # 80005f50 <mycpu>
    80007800:	01813083          	ld	ra,24(sp)
    80007804:	01013403          	ld	s0,16(sp)
    80007808:	40a48533          	sub	a0,s1,a0
    8000780c:	00153513          	seqz	a0,a0
    80007810:	00813483          	ld	s1,8(sp)
    80007814:	02010113          	addi	sp,sp,32
    80007818:	00008067          	ret

000000008000781c <push_off>:
    8000781c:	fe010113          	addi	sp,sp,-32
    80007820:	00813823          	sd	s0,16(sp)
    80007824:	00113c23          	sd	ra,24(sp)
    80007828:	00913423          	sd	s1,8(sp)
    8000782c:	02010413          	addi	s0,sp,32
    80007830:	100024f3          	csrr	s1,sstatus
    80007834:	100027f3          	csrr	a5,sstatus
    80007838:	ffd7f793          	andi	a5,a5,-3
    8000783c:	10079073          	csrw	sstatus,a5
    80007840:	ffffe097          	auipc	ra,0xffffe
    80007844:	710080e7          	jalr	1808(ra) # 80005f50 <mycpu>
    80007848:	07852783          	lw	a5,120(a0)
    8000784c:	02078663          	beqz	a5,80007878 <push_off+0x5c>
    80007850:	ffffe097          	auipc	ra,0xffffe
    80007854:	700080e7          	jalr	1792(ra) # 80005f50 <mycpu>
    80007858:	07852783          	lw	a5,120(a0)
    8000785c:	01813083          	ld	ra,24(sp)
    80007860:	01013403          	ld	s0,16(sp)
    80007864:	0017879b          	addiw	a5,a5,1
    80007868:	06f52c23          	sw	a5,120(a0)
    8000786c:	00813483          	ld	s1,8(sp)
    80007870:	02010113          	addi	sp,sp,32
    80007874:	00008067          	ret
    80007878:	0014d493          	srli	s1,s1,0x1
    8000787c:	ffffe097          	auipc	ra,0xffffe
    80007880:	6d4080e7          	jalr	1748(ra) # 80005f50 <mycpu>
    80007884:	0014f493          	andi	s1,s1,1
    80007888:	06952e23          	sw	s1,124(a0)
    8000788c:	fc5ff06f          	j	80007850 <push_off+0x34>

0000000080007890 <pop_off>:
    80007890:	ff010113          	addi	sp,sp,-16
    80007894:	00813023          	sd	s0,0(sp)
    80007898:	00113423          	sd	ra,8(sp)
    8000789c:	01010413          	addi	s0,sp,16
    800078a0:	ffffe097          	auipc	ra,0xffffe
    800078a4:	6b0080e7          	jalr	1712(ra) # 80005f50 <mycpu>
    800078a8:	100027f3          	csrr	a5,sstatus
    800078ac:	0027f793          	andi	a5,a5,2
    800078b0:	04079663          	bnez	a5,800078fc <pop_off+0x6c>
    800078b4:	07852783          	lw	a5,120(a0)
    800078b8:	02f05a63          	blez	a5,800078ec <pop_off+0x5c>
    800078bc:	fff7871b          	addiw	a4,a5,-1
    800078c0:	06e52c23          	sw	a4,120(a0)
    800078c4:	00071c63          	bnez	a4,800078dc <pop_off+0x4c>
    800078c8:	07c52783          	lw	a5,124(a0)
    800078cc:	00078863          	beqz	a5,800078dc <pop_off+0x4c>
    800078d0:	100027f3          	csrr	a5,sstatus
    800078d4:	0027e793          	ori	a5,a5,2
    800078d8:	10079073          	csrw	sstatus,a5
    800078dc:	00813083          	ld	ra,8(sp)
    800078e0:	00013403          	ld	s0,0(sp)
    800078e4:	01010113          	addi	sp,sp,16
    800078e8:	00008067          	ret
    800078ec:	00001517          	auipc	a0,0x1
    800078f0:	07c50513          	addi	a0,a0,124 # 80008968 <digits+0x48>
    800078f4:	fffff097          	auipc	ra,0xfffff
    800078f8:	018080e7          	jalr	24(ra) # 8000690c <panic>
    800078fc:	00001517          	auipc	a0,0x1
    80007900:	05450513          	addi	a0,a0,84 # 80008950 <digits+0x30>
    80007904:	fffff097          	auipc	ra,0xfffff
    80007908:	008080e7          	jalr	8(ra) # 8000690c <panic>

000000008000790c <push_on>:
    8000790c:	fe010113          	addi	sp,sp,-32
    80007910:	00813823          	sd	s0,16(sp)
    80007914:	00113c23          	sd	ra,24(sp)
    80007918:	00913423          	sd	s1,8(sp)
    8000791c:	02010413          	addi	s0,sp,32
    80007920:	100024f3          	csrr	s1,sstatus
    80007924:	100027f3          	csrr	a5,sstatus
    80007928:	0027e793          	ori	a5,a5,2
    8000792c:	10079073          	csrw	sstatus,a5
    80007930:	ffffe097          	auipc	ra,0xffffe
    80007934:	620080e7          	jalr	1568(ra) # 80005f50 <mycpu>
    80007938:	07852783          	lw	a5,120(a0)
    8000793c:	02078663          	beqz	a5,80007968 <push_on+0x5c>
    80007940:	ffffe097          	auipc	ra,0xffffe
    80007944:	610080e7          	jalr	1552(ra) # 80005f50 <mycpu>
    80007948:	07852783          	lw	a5,120(a0)
    8000794c:	01813083          	ld	ra,24(sp)
    80007950:	01013403          	ld	s0,16(sp)
    80007954:	0017879b          	addiw	a5,a5,1
    80007958:	06f52c23          	sw	a5,120(a0)
    8000795c:	00813483          	ld	s1,8(sp)
    80007960:	02010113          	addi	sp,sp,32
    80007964:	00008067          	ret
    80007968:	0014d493          	srli	s1,s1,0x1
    8000796c:	ffffe097          	auipc	ra,0xffffe
    80007970:	5e4080e7          	jalr	1508(ra) # 80005f50 <mycpu>
    80007974:	0014f493          	andi	s1,s1,1
    80007978:	06952e23          	sw	s1,124(a0)
    8000797c:	fc5ff06f          	j	80007940 <push_on+0x34>

0000000080007980 <pop_on>:
    80007980:	ff010113          	addi	sp,sp,-16
    80007984:	00813023          	sd	s0,0(sp)
    80007988:	00113423          	sd	ra,8(sp)
    8000798c:	01010413          	addi	s0,sp,16
    80007990:	ffffe097          	auipc	ra,0xffffe
    80007994:	5c0080e7          	jalr	1472(ra) # 80005f50 <mycpu>
    80007998:	100027f3          	csrr	a5,sstatus
    8000799c:	0027f793          	andi	a5,a5,2
    800079a0:	04078463          	beqz	a5,800079e8 <pop_on+0x68>
    800079a4:	07852783          	lw	a5,120(a0)
    800079a8:	02f05863          	blez	a5,800079d8 <pop_on+0x58>
    800079ac:	fff7879b          	addiw	a5,a5,-1
    800079b0:	06f52c23          	sw	a5,120(a0)
    800079b4:	07853783          	ld	a5,120(a0)
    800079b8:	00079863          	bnez	a5,800079c8 <pop_on+0x48>
    800079bc:	100027f3          	csrr	a5,sstatus
    800079c0:	ffd7f793          	andi	a5,a5,-3
    800079c4:	10079073          	csrw	sstatus,a5
    800079c8:	00813083          	ld	ra,8(sp)
    800079cc:	00013403          	ld	s0,0(sp)
    800079d0:	01010113          	addi	sp,sp,16
    800079d4:	00008067          	ret
    800079d8:	00001517          	auipc	a0,0x1
    800079dc:	fb850513          	addi	a0,a0,-72 # 80008990 <digits+0x70>
    800079e0:	fffff097          	auipc	ra,0xfffff
    800079e4:	f2c080e7          	jalr	-212(ra) # 8000690c <panic>
    800079e8:	00001517          	auipc	a0,0x1
    800079ec:	f8850513          	addi	a0,a0,-120 # 80008970 <digits+0x50>
    800079f0:	fffff097          	auipc	ra,0xfffff
    800079f4:	f1c080e7          	jalr	-228(ra) # 8000690c <panic>

00000000800079f8 <__memset>:
    800079f8:	ff010113          	addi	sp,sp,-16
    800079fc:	00813423          	sd	s0,8(sp)
    80007a00:	01010413          	addi	s0,sp,16
    80007a04:	1a060e63          	beqz	a2,80007bc0 <__memset+0x1c8>
    80007a08:	40a007b3          	neg	a5,a0
    80007a0c:	0077f793          	andi	a5,a5,7
    80007a10:	00778693          	addi	a3,a5,7
    80007a14:	00b00813          	li	a6,11
    80007a18:	0ff5f593          	andi	a1,a1,255
    80007a1c:	fff6071b          	addiw	a4,a2,-1
    80007a20:	1b06e663          	bltu	a3,a6,80007bcc <__memset+0x1d4>
    80007a24:	1cd76463          	bltu	a4,a3,80007bec <__memset+0x1f4>
    80007a28:	1a078e63          	beqz	a5,80007be4 <__memset+0x1ec>
    80007a2c:	00b50023          	sb	a1,0(a0)
    80007a30:	00100713          	li	a4,1
    80007a34:	1ae78463          	beq	a5,a4,80007bdc <__memset+0x1e4>
    80007a38:	00b500a3          	sb	a1,1(a0)
    80007a3c:	00200713          	li	a4,2
    80007a40:	1ae78a63          	beq	a5,a4,80007bf4 <__memset+0x1fc>
    80007a44:	00b50123          	sb	a1,2(a0)
    80007a48:	00300713          	li	a4,3
    80007a4c:	18e78463          	beq	a5,a4,80007bd4 <__memset+0x1dc>
    80007a50:	00b501a3          	sb	a1,3(a0)
    80007a54:	00400713          	li	a4,4
    80007a58:	1ae78263          	beq	a5,a4,80007bfc <__memset+0x204>
    80007a5c:	00b50223          	sb	a1,4(a0)
    80007a60:	00500713          	li	a4,5
    80007a64:	1ae78063          	beq	a5,a4,80007c04 <__memset+0x20c>
    80007a68:	00b502a3          	sb	a1,5(a0)
    80007a6c:	00700713          	li	a4,7
    80007a70:	18e79e63          	bne	a5,a4,80007c0c <__memset+0x214>
    80007a74:	00b50323          	sb	a1,6(a0)
    80007a78:	00700e93          	li	t4,7
    80007a7c:	00859713          	slli	a4,a1,0x8
    80007a80:	00e5e733          	or	a4,a1,a4
    80007a84:	01059e13          	slli	t3,a1,0x10
    80007a88:	01c76e33          	or	t3,a4,t3
    80007a8c:	01859313          	slli	t1,a1,0x18
    80007a90:	006e6333          	or	t1,t3,t1
    80007a94:	02059893          	slli	a7,a1,0x20
    80007a98:	40f60e3b          	subw	t3,a2,a5
    80007a9c:	011368b3          	or	a7,t1,a7
    80007aa0:	02859813          	slli	a6,a1,0x28
    80007aa4:	0108e833          	or	a6,a7,a6
    80007aa8:	03059693          	slli	a3,a1,0x30
    80007aac:	003e589b          	srliw	a7,t3,0x3
    80007ab0:	00d866b3          	or	a3,a6,a3
    80007ab4:	03859713          	slli	a4,a1,0x38
    80007ab8:	00389813          	slli	a6,a7,0x3
    80007abc:	00f507b3          	add	a5,a0,a5
    80007ac0:	00e6e733          	or	a4,a3,a4
    80007ac4:	000e089b          	sext.w	a7,t3
    80007ac8:	00f806b3          	add	a3,a6,a5
    80007acc:	00e7b023          	sd	a4,0(a5)
    80007ad0:	00878793          	addi	a5,a5,8
    80007ad4:	fed79ce3          	bne	a5,a3,80007acc <__memset+0xd4>
    80007ad8:	ff8e7793          	andi	a5,t3,-8
    80007adc:	0007871b          	sext.w	a4,a5
    80007ae0:	01d787bb          	addw	a5,a5,t4
    80007ae4:	0ce88e63          	beq	a7,a4,80007bc0 <__memset+0x1c8>
    80007ae8:	00f50733          	add	a4,a0,a5
    80007aec:	00b70023          	sb	a1,0(a4)
    80007af0:	0017871b          	addiw	a4,a5,1
    80007af4:	0cc77663          	bgeu	a4,a2,80007bc0 <__memset+0x1c8>
    80007af8:	00e50733          	add	a4,a0,a4
    80007afc:	00b70023          	sb	a1,0(a4)
    80007b00:	0027871b          	addiw	a4,a5,2
    80007b04:	0ac77e63          	bgeu	a4,a2,80007bc0 <__memset+0x1c8>
    80007b08:	00e50733          	add	a4,a0,a4
    80007b0c:	00b70023          	sb	a1,0(a4)
    80007b10:	0037871b          	addiw	a4,a5,3
    80007b14:	0ac77663          	bgeu	a4,a2,80007bc0 <__memset+0x1c8>
    80007b18:	00e50733          	add	a4,a0,a4
    80007b1c:	00b70023          	sb	a1,0(a4)
    80007b20:	0047871b          	addiw	a4,a5,4
    80007b24:	08c77e63          	bgeu	a4,a2,80007bc0 <__memset+0x1c8>
    80007b28:	00e50733          	add	a4,a0,a4
    80007b2c:	00b70023          	sb	a1,0(a4)
    80007b30:	0057871b          	addiw	a4,a5,5
    80007b34:	08c77663          	bgeu	a4,a2,80007bc0 <__memset+0x1c8>
    80007b38:	00e50733          	add	a4,a0,a4
    80007b3c:	00b70023          	sb	a1,0(a4)
    80007b40:	0067871b          	addiw	a4,a5,6
    80007b44:	06c77e63          	bgeu	a4,a2,80007bc0 <__memset+0x1c8>
    80007b48:	00e50733          	add	a4,a0,a4
    80007b4c:	00b70023          	sb	a1,0(a4)
    80007b50:	0077871b          	addiw	a4,a5,7
    80007b54:	06c77663          	bgeu	a4,a2,80007bc0 <__memset+0x1c8>
    80007b58:	00e50733          	add	a4,a0,a4
    80007b5c:	00b70023          	sb	a1,0(a4)
    80007b60:	0087871b          	addiw	a4,a5,8
    80007b64:	04c77e63          	bgeu	a4,a2,80007bc0 <__memset+0x1c8>
    80007b68:	00e50733          	add	a4,a0,a4
    80007b6c:	00b70023          	sb	a1,0(a4)
    80007b70:	0097871b          	addiw	a4,a5,9
    80007b74:	04c77663          	bgeu	a4,a2,80007bc0 <__memset+0x1c8>
    80007b78:	00e50733          	add	a4,a0,a4
    80007b7c:	00b70023          	sb	a1,0(a4)
    80007b80:	00a7871b          	addiw	a4,a5,10
    80007b84:	02c77e63          	bgeu	a4,a2,80007bc0 <__memset+0x1c8>
    80007b88:	00e50733          	add	a4,a0,a4
    80007b8c:	00b70023          	sb	a1,0(a4)
    80007b90:	00b7871b          	addiw	a4,a5,11
    80007b94:	02c77663          	bgeu	a4,a2,80007bc0 <__memset+0x1c8>
    80007b98:	00e50733          	add	a4,a0,a4
    80007b9c:	00b70023          	sb	a1,0(a4)
    80007ba0:	00c7871b          	addiw	a4,a5,12
    80007ba4:	00c77e63          	bgeu	a4,a2,80007bc0 <__memset+0x1c8>
    80007ba8:	00e50733          	add	a4,a0,a4
    80007bac:	00b70023          	sb	a1,0(a4)
    80007bb0:	00d7879b          	addiw	a5,a5,13
    80007bb4:	00c7f663          	bgeu	a5,a2,80007bc0 <__memset+0x1c8>
    80007bb8:	00f507b3          	add	a5,a0,a5
    80007bbc:	00b78023          	sb	a1,0(a5)
    80007bc0:	00813403          	ld	s0,8(sp)
    80007bc4:	01010113          	addi	sp,sp,16
    80007bc8:	00008067          	ret
    80007bcc:	00b00693          	li	a3,11
    80007bd0:	e55ff06f          	j	80007a24 <__memset+0x2c>
    80007bd4:	00300e93          	li	t4,3
    80007bd8:	ea5ff06f          	j	80007a7c <__memset+0x84>
    80007bdc:	00100e93          	li	t4,1
    80007be0:	e9dff06f          	j	80007a7c <__memset+0x84>
    80007be4:	00000e93          	li	t4,0
    80007be8:	e95ff06f          	j	80007a7c <__memset+0x84>
    80007bec:	00000793          	li	a5,0
    80007bf0:	ef9ff06f          	j	80007ae8 <__memset+0xf0>
    80007bf4:	00200e93          	li	t4,2
    80007bf8:	e85ff06f          	j	80007a7c <__memset+0x84>
    80007bfc:	00400e93          	li	t4,4
    80007c00:	e7dff06f          	j	80007a7c <__memset+0x84>
    80007c04:	00500e93          	li	t4,5
    80007c08:	e75ff06f          	j	80007a7c <__memset+0x84>
    80007c0c:	00600e93          	li	t4,6
    80007c10:	e6dff06f          	j	80007a7c <__memset+0x84>

0000000080007c14 <__memmove>:
    80007c14:	ff010113          	addi	sp,sp,-16
    80007c18:	00813423          	sd	s0,8(sp)
    80007c1c:	01010413          	addi	s0,sp,16
    80007c20:	0e060863          	beqz	a2,80007d10 <__memmove+0xfc>
    80007c24:	fff6069b          	addiw	a3,a2,-1
    80007c28:	0006881b          	sext.w	a6,a3
    80007c2c:	0ea5e863          	bltu	a1,a0,80007d1c <__memmove+0x108>
    80007c30:	00758713          	addi	a4,a1,7
    80007c34:	00a5e7b3          	or	a5,a1,a0
    80007c38:	40a70733          	sub	a4,a4,a0
    80007c3c:	0077f793          	andi	a5,a5,7
    80007c40:	00f73713          	sltiu	a4,a4,15
    80007c44:	00174713          	xori	a4,a4,1
    80007c48:	0017b793          	seqz	a5,a5
    80007c4c:	00e7f7b3          	and	a5,a5,a4
    80007c50:	10078863          	beqz	a5,80007d60 <__memmove+0x14c>
    80007c54:	00900793          	li	a5,9
    80007c58:	1107f463          	bgeu	a5,a6,80007d60 <__memmove+0x14c>
    80007c5c:	0036581b          	srliw	a6,a2,0x3
    80007c60:	fff8081b          	addiw	a6,a6,-1
    80007c64:	02081813          	slli	a6,a6,0x20
    80007c68:	01d85893          	srli	a7,a6,0x1d
    80007c6c:	00858813          	addi	a6,a1,8
    80007c70:	00058793          	mv	a5,a1
    80007c74:	00050713          	mv	a4,a0
    80007c78:	01088833          	add	a6,a7,a6
    80007c7c:	0007b883          	ld	a7,0(a5)
    80007c80:	00878793          	addi	a5,a5,8
    80007c84:	00870713          	addi	a4,a4,8
    80007c88:	ff173c23          	sd	a7,-8(a4)
    80007c8c:	ff0798e3          	bne	a5,a6,80007c7c <__memmove+0x68>
    80007c90:	ff867713          	andi	a4,a2,-8
    80007c94:	02071793          	slli	a5,a4,0x20
    80007c98:	0207d793          	srli	a5,a5,0x20
    80007c9c:	00f585b3          	add	a1,a1,a5
    80007ca0:	40e686bb          	subw	a3,a3,a4
    80007ca4:	00f507b3          	add	a5,a0,a5
    80007ca8:	06e60463          	beq	a2,a4,80007d10 <__memmove+0xfc>
    80007cac:	0005c703          	lbu	a4,0(a1)
    80007cb0:	00e78023          	sb	a4,0(a5)
    80007cb4:	04068e63          	beqz	a3,80007d10 <__memmove+0xfc>
    80007cb8:	0015c603          	lbu	a2,1(a1)
    80007cbc:	00100713          	li	a4,1
    80007cc0:	00c780a3          	sb	a2,1(a5)
    80007cc4:	04e68663          	beq	a3,a4,80007d10 <__memmove+0xfc>
    80007cc8:	0025c603          	lbu	a2,2(a1)
    80007ccc:	00200713          	li	a4,2
    80007cd0:	00c78123          	sb	a2,2(a5)
    80007cd4:	02e68e63          	beq	a3,a4,80007d10 <__memmove+0xfc>
    80007cd8:	0035c603          	lbu	a2,3(a1)
    80007cdc:	00300713          	li	a4,3
    80007ce0:	00c781a3          	sb	a2,3(a5)
    80007ce4:	02e68663          	beq	a3,a4,80007d10 <__memmove+0xfc>
    80007ce8:	0045c603          	lbu	a2,4(a1)
    80007cec:	00400713          	li	a4,4
    80007cf0:	00c78223          	sb	a2,4(a5)
    80007cf4:	00e68e63          	beq	a3,a4,80007d10 <__memmove+0xfc>
    80007cf8:	0055c603          	lbu	a2,5(a1)
    80007cfc:	00500713          	li	a4,5
    80007d00:	00c782a3          	sb	a2,5(a5)
    80007d04:	00e68663          	beq	a3,a4,80007d10 <__memmove+0xfc>
    80007d08:	0065c703          	lbu	a4,6(a1)
    80007d0c:	00e78323          	sb	a4,6(a5)
    80007d10:	00813403          	ld	s0,8(sp)
    80007d14:	01010113          	addi	sp,sp,16
    80007d18:	00008067          	ret
    80007d1c:	02061713          	slli	a4,a2,0x20
    80007d20:	02075713          	srli	a4,a4,0x20
    80007d24:	00e587b3          	add	a5,a1,a4
    80007d28:	f0f574e3          	bgeu	a0,a5,80007c30 <__memmove+0x1c>
    80007d2c:	02069613          	slli	a2,a3,0x20
    80007d30:	02065613          	srli	a2,a2,0x20
    80007d34:	fff64613          	not	a2,a2
    80007d38:	00e50733          	add	a4,a0,a4
    80007d3c:	00c78633          	add	a2,a5,a2
    80007d40:	fff7c683          	lbu	a3,-1(a5)
    80007d44:	fff78793          	addi	a5,a5,-1
    80007d48:	fff70713          	addi	a4,a4,-1
    80007d4c:	00d70023          	sb	a3,0(a4)
    80007d50:	fec798e3          	bne	a5,a2,80007d40 <__memmove+0x12c>
    80007d54:	00813403          	ld	s0,8(sp)
    80007d58:	01010113          	addi	sp,sp,16
    80007d5c:	00008067          	ret
    80007d60:	02069713          	slli	a4,a3,0x20
    80007d64:	02075713          	srli	a4,a4,0x20
    80007d68:	00170713          	addi	a4,a4,1
    80007d6c:	00e50733          	add	a4,a0,a4
    80007d70:	00050793          	mv	a5,a0
    80007d74:	0005c683          	lbu	a3,0(a1)
    80007d78:	00178793          	addi	a5,a5,1
    80007d7c:	00158593          	addi	a1,a1,1
    80007d80:	fed78fa3          	sb	a3,-1(a5)
    80007d84:	fee798e3          	bne	a5,a4,80007d74 <__memmove+0x160>
    80007d88:	f89ff06f          	j	80007d10 <__memmove+0xfc>

0000000080007d8c <__putc>:
    80007d8c:	fe010113          	addi	sp,sp,-32
    80007d90:	00813823          	sd	s0,16(sp)
    80007d94:	00113c23          	sd	ra,24(sp)
    80007d98:	02010413          	addi	s0,sp,32
    80007d9c:	00050793          	mv	a5,a0
    80007da0:	fef40593          	addi	a1,s0,-17
    80007da4:	00100613          	li	a2,1
    80007da8:	00000513          	li	a0,0
    80007dac:	fef407a3          	sb	a5,-17(s0)
    80007db0:	fffff097          	auipc	ra,0xfffff
    80007db4:	b3c080e7          	jalr	-1220(ra) # 800068ec <console_write>
    80007db8:	01813083          	ld	ra,24(sp)
    80007dbc:	01013403          	ld	s0,16(sp)
    80007dc0:	02010113          	addi	sp,sp,32
    80007dc4:	00008067          	ret

0000000080007dc8 <__getc>:
    80007dc8:	fe010113          	addi	sp,sp,-32
    80007dcc:	00813823          	sd	s0,16(sp)
    80007dd0:	00113c23          	sd	ra,24(sp)
    80007dd4:	02010413          	addi	s0,sp,32
    80007dd8:	fe840593          	addi	a1,s0,-24
    80007ddc:	00100613          	li	a2,1
    80007de0:	00000513          	li	a0,0
    80007de4:	fffff097          	auipc	ra,0xfffff
    80007de8:	ae8080e7          	jalr	-1304(ra) # 800068cc <console_read>
    80007dec:	fe844503          	lbu	a0,-24(s0)
    80007df0:	01813083          	ld	ra,24(sp)
    80007df4:	01013403          	ld	s0,16(sp)
    80007df8:	02010113          	addi	sp,sp,32
    80007dfc:	00008067          	ret

0000000080007e00 <console_handler>:
    80007e00:	fe010113          	addi	sp,sp,-32
    80007e04:	00813823          	sd	s0,16(sp)
    80007e08:	00113c23          	sd	ra,24(sp)
    80007e0c:	00913423          	sd	s1,8(sp)
    80007e10:	02010413          	addi	s0,sp,32
    80007e14:	14202773          	csrr	a4,scause
    80007e18:	100027f3          	csrr	a5,sstatus
    80007e1c:	0027f793          	andi	a5,a5,2
    80007e20:	06079e63          	bnez	a5,80007e9c <console_handler+0x9c>
    80007e24:	00074c63          	bltz	a4,80007e3c <console_handler+0x3c>
    80007e28:	01813083          	ld	ra,24(sp)
    80007e2c:	01013403          	ld	s0,16(sp)
    80007e30:	00813483          	ld	s1,8(sp)
    80007e34:	02010113          	addi	sp,sp,32
    80007e38:	00008067          	ret
    80007e3c:	0ff77713          	andi	a4,a4,255
    80007e40:	00900793          	li	a5,9
    80007e44:	fef712e3          	bne	a4,a5,80007e28 <console_handler+0x28>
    80007e48:	ffffe097          	auipc	ra,0xffffe
    80007e4c:	6dc080e7          	jalr	1756(ra) # 80006524 <plic_claim>
    80007e50:	00a00793          	li	a5,10
    80007e54:	00050493          	mv	s1,a0
    80007e58:	02f50c63          	beq	a0,a5,80007e90 <console_handler+0x90>
    80007e5c:	fc0506e3          	beqz	a0,80007e28 <console_handler+0x28>
    80007e60:	00050593          	mv	a1,a0
    80007e64:	00001517          	auipc	a0,0x1
    80007e68:	a3450513          	addi	a0,a0,-1484 # 80008898 <_ZTV9Semaphore+0xf0>
    80007e6c:	fffff097          	auipc	ra,0xfffff
    80007e70:	afc080e7          	jalr	-1284(ra) # 80006968 <__printf>
    80007e74:	01013403          	ld	s0,16(sp)
    80007e78:	01813083          	ld	ra,24(sp)
    80007e7c:	00048513          	mv	a0,s1
    80007e80:	00813483          	ld	s1,8(sp)
    80007e84:	02010113          	addi	sp,sp,32
    80007e88:	ffffe317          	auipc	t1,0xffffe
    80007e8c:	6d430067          	jr	1748(t1) # 8000655c <plic_complete>
    80007e90:	fffff097          	auipc	ra,0xfffff
    80007e94:	3e0080e7          	jalr	992(ra) # 80007270 <uartintr>
    80007e98:	fddff06f          	j	80007e74 <console_handler+0x74>
    80007e9c:	00001517          	auipc	a0,0x1
    80007ea0:	afc50513          	addi	a0,a0,-1284 # 80008998 <digits+0x78>
    80007ea4:	fffff097          	auipc	ra,0xfffff
    80007ea8:	a68080e7          	jalr	-1432(ra) # 8000690c <panic>
	...
