
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	0000c117          	auipc	sp,0xc
    80000004:	84013103          	ld	sp,-1984(sp) # 8000b840 <_GLOBAL_OFFSET_TABLE_+0x8>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	065060ef          	jal	ra,80006880 <start>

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
    800010c4:	68c040ef          	jal	ra,80005750 <_ZN5Riscv20handleSupervisorTrapEv>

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
    80001188:	00005097          	auipc	ra,0x5
    8000118c:	cdc080e7          	jalr	-804(ra) # 80005e64 <_Z9mem_allocm>
    80001190:	00a4b423          	sd	a0,8(s1)
    sem_open(&itemAvailable, 0);
    80001194:	00000593          	li	a1,0
    80001198:	02048513          	addi	a0,s1,32
    8000119c:	00005097          	auipc	ra,0x5
    800011a0:	e64080e7          	jalr	-412(ra) # 80006000 <_Z8sem_openPP4_semj>
    sem_open(&spaceAvailable, _cap);
    800011a4:	00090593          	mv	a1,s2
    800011a8:	01848513          	addi	a0,s1,24
    800011ac:	00005097          	auipc	ra,0x5
    800011b0:	e54080e7          	jalr	-428(ra) # 80006000 <_Z8sem_openPP4_semj>
    sem_open(&mutexHead, 1);
    800011b4:	00100593          	li	a1,1
    800011b8:	02848513          	addi	a0,s1,40
    800011bc:	00005097          	auipc	ra,0x5
    800011c0:	e44080e7          	jalr	-444(ra) # 80006000 <_Z8sem_openPP4_semj>
    sem_open(&mutexTail, 1);
    800011c4:	00100593          	li	a1,1
    800011c8:	03048513          	addi	a0,s1,48
    800011cc:	00005097          	auipc	ra,0x5
    800011d0:	e34080e7          	jalr	-460(ra) # 80006000 <_Z8sem_openPP4_semj>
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
    80001214:	e54080e7          	jalr	-428(ra) # 80006064 <_Z8sem_waitP4_sem>

    sem_wait(mutexTail);
    80001218:	0304b503          	ld	a0,48(s1)
    8000121c:	00005097          	auipc	ra,0x5
    80001220:	e48080e7          	jalr	-440(ra) # 80006064 <_Z8sem_waitP4_sem>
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
    80001254:	e44080e7          	jalr	-444(ra) # 80006094 <_Z10sem_signalP4_sem>

    sem_signal(itemAvailable);
    80001258:	0204b503          	ld	a0,32(s1)
    8000125c:	00005097          	auipc	ra,0x5
    80001260:	e38080e7          	jalr	-456(ra) # 80006094 <_Z10sem_signalP4_sem>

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
    800012a0:	dc8080e7          	jalr	-568(ra) # 80006064 <_Z8sem_waitP4_sem>

    sem_wait(mutexHead);
    800012a4:	0284b503          	ld	a0,40(s1)
    800012a8:	00005097          	auipc	ra,0x5
    800012ac:	dbc080e7          	jalr	-580(ra) # 80006064 <_Z8sem_waitP4_sem>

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
    800012dc:	dbc080e7          	jalr	-580(ra) # 80006094 <_Z10sem_signalP4_sem>

    sem_signal(spaceAvailable);
    800012e0:	0184b503          	ld	a0,24(s1)
    800012e4:	00005097          	auipc	ra,0x5
    800012e8:	db0080e7          	jalr	-592(ra) # 80006094 <_Z10sem_signalP4_sem>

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
    8000132c:	d3c080e7          	jalr	-708(ra) # 80006064 <_Z8sem_waitP4_sem>
    sem_wait(mutexTail);
    80001330:	0304b503          	ld	a0,48(s1)
    80001334:	00005097          	auipc	ra,0x5
    80001338:	d30080e7          	jalr	-720(ra) # 80006064 <_Z8sem_waitP4_sem>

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
    80001354:	d44080e7          	jalr	-700(ra) # 80006094 <_Z10sem_signalP4_sem>
    sem_signal(mutexHead);
    80001358:	0284b503          	ld	a0,40(s1)
    8000135c:	00005097          	auipc	ra,0x5
    80001360:	d38080e7          	jalr	-712(ra) # 80006094 <_Z10sem_signalP4_sem>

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
    800013b0:	d60080e7          	jalr	-672(ra) # 8000610c <_Z4putcc>
    printString("Buffer deleted!\n");
    800013b4:	00008517          	auipc	a0,0x8
    800013b8:	c6c50513          	addi	a0,a0,-916 # 80009020 <CONSOLE_STATUS+0x10>
    800013bc:	00002097          	auipc	ra,0x2
    800013c0:	e20080e7          	jalr	-480(ra) # 800031dc <_Z11printStringPKc>
    800013c4:	0340006f          	j	800013f8 <_ZN6BufferD1Ev+0x68>
        char ch = buffer[head];
    800013c8:	0084b783          	ld	a5,8(s1)
    800013cc:	0104a703          	lw	a4,16(s1)
    800013d0:	00271713          	slli	a4,a4,0x2
    800013d4:	00e787b3          	add	a5,a5,a4
        putc(ch);
    800013d8:	0007c503          	lbu	a0,0(a5)
    800013dc:	00005097          	auipc	ra,0x5
    800013e0:	d30080e7          	jalr	-720(ra) # 8000610c <_Z4putcc>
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
    8000140c:	00005097          	auipc	ra,0x5
    80001410:	d00080e7          	jalr	-768(ra) # 8000610c <_Z4putcc>
    putc('\n');
    80001414:	00a00513          	li	a0,10
    80001418:	00005097          	auipc	ra,0x5
    8000141c:	cf4080e7          	jalr	-780(ra) # 8000610c <_Z4putcc>
    mem_free(buffer);
    80001420:	0084b503          	ld	a0,8(s1)
    80001424:	00005097          	auipc	ra,0x5
    80001428:	a80080e7          	jalr	-1408(ra) # 80005ea4 <_Z8mem_freePv>
    sem_close(itemAvailable);
    8000142c:	0204b503          	ld	a0,32(s1)
    80001430:	00005097          	auipc	ra,0x5
    80001434:	c04080e7          	jalr	-1020(ra) # 80006034 <_Z9sem_closeP4_sem>
    sem_close(spaceAvailable);
    80001438:	0184b503          	ld	a0,24(s1)
    8000143c:	00005097          	auipc	ra,0x5
    80001440:	bf8080e7          	jalr	-1032(ra) # 80006034 <_Z9sem_closeP4_sem>
    sem_close(mutexTail);
    80001444:	0304b503          	ld	a0,48(s1)
    80001448:	00005097          	auipc	ra,0x5
    8000144c:	bec080e7          	jalr	-1044(ra) # 80006034 <_Z9sem_closeP4_sem>
    sem_close(mutexHead);
    80001450:	0284b503          	ld	a0,40(s1)
    80001454:	00005097          	auipc	ra,0x5
    80001458:	be0080e7          	jalr	-1056(ra) # 80006034 <_Z9sem_closeP4_sem>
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
    800014ac:	00005097          	auipc	ra,0x5
    800014b0:	9b8080e7          	jalr	-1608(ra) # 80005e64 <_Z9mem_allocm>
    800014b4:	00a4b423          	sd	a0,8(s1)
    itemAvailable = new Semaphore(0);
    800014b8:	01000513          	li	a0,16
    800014bc:	00005097          	auipc	ra,0x5
    800014c0:	d00080e7          	jalr	-768(ra) # 800061bc <_Znwm>
    800014c4:	00050993          	mv	s3,a0
    800014c8:	00000593          	li	a1,0
    800014cc:	00005097          	auipc	ra,0x5
    800014d0:	ef0080e7          	jalr	-272(ra) # 800063bc <_ZN9SemaphoreC1Ei>
    800014d4:	0334b023          	sd	s3,32(s1)
    spaceAvailable = new Semaphore(_cap);
    800014d8:	01000513          	li	a0,16
    800014dc:	00005097          	auipc	ra,0x5
    800014e0:	ce0080e7          	jalr	-800(ra) # 800061bc <_Znwm>
    800014e4:	00050993          	mv	s3,a0
    800014e8:	00090593          	mv	a1,s2
    800014ec:	00005097          	auipc	ra,0x5
    800014f0:	ed0080e7          	jalr	-304(ra) # 800063bc <_ZN9SemaphoreC1Ei>
    800014f4:	0134bc23          	sd	s3,24(s1)
    mutexHead = new Semaphore(1);
    800014f8:	01000513          	li	a0,16
    800014fc:	00005097          	auipc	ra,0x5
    80001500:	cc0080e7          	jalr	-832(ra) # 800061bc <_Znwm>
    80001504:	00050913          	mv	s2,a0
    80001508:	00100593          	li	a1,1
    8000150c:	00005097          	auipc	ra,0x5
    80001510:	eb0080e7          	jalr	-336(ra) # 800063bc <_ZN9SemaphoreC1Ei>
    80001514:	0324b423          	sd	s2,40(s1)
    mutexTail = new Semaphore(1);
    80001518:	01000513          	li	a0,16
    8000151c:	00005097          	auipc	ra,0x5
    80001520:	ca0080e7          	jalr	-864(ra) # 800061bc <_Znwm>
    80001524:	00050913          	mv	s2,a0
    80001528:	00100593          	li	a1,1
    8000152c:	00005097          	auipc	ra,0x5
    80001530:	e90080e7          	jalr	-368(ra) # 800063bc <_ZN9SemaphoreC1Ei>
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
    8000155c:	00005097          	auipc	ra,0x5
    80001560:	cb0080e7          	jalr	-848(ra) # 8000620c <_ZdlPv>
    80001564:	00048513          	mv	a0,s1
    80001568:	0000c097          	auipc	ra,0xc
    8000156c:	880080e7          	jalr	-1920(ra) # 8000cde8 <_Unwind_Resume>
    spaceAvailable = new Semaphore(_cap);
    80001570:	00050493          	mv	s1,a0
    80001574:	00098513          	mv	a0,s3
    80001578:	00005097          	auipc	ra,0x5
    8000157c:	c94080e7          	jalr	-876(ra) # 8000620c <_ZdlPv>
    80001580:	00048513          	mv	a0,s1
    80001584:	0000c097          	auipc	ra,0xc
    80001588:	864080e7          	jalr	-1948(ra) # 8000cde8 <_Unwind_Resume>
    mutexHead = new Semaphore(1);
    8000158c:	00050493          	mv	s1,a0
    80001590:	00090513          	mv	a0,s2
    80001594:	00005097          	auipc	ra,0x5
    80001598:	c78080e7          	jalr	-904(ra) # 8000620c <_ZdlPv>
    8000159c:	00048513          	mv	a0,s1
    800015a0:	0000c097          	auipc	ra,0xc
    800015a4:	848080e7          	jalr	-1976(ra) # 8000cde8 <_Unwind_Resume>
    mutexTail = new Semaphore(1);
    800015a8:	00050493          	mv	s1,a0
    800015ac:	00090513          	mv	a0,s2
    800015b0:	00005097          	auipc	ra,0x5
    800015b4:	c5c080e7          	jalr	-932(ra) # 8000620c <_ZdlPv>
    800015b8:	00048513          	mv	a0,s1
    800015bc:	0000c097          	auipc	ra,0xc
    800015c0:	82c080e7          	jalr	-2004(ra) # 8000cde8 <_Unwind_Resume>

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
    800015ec:	e0c080e7          	jalr	-500(ra) # 800063f4 <_ZN9Semaphore4waitEv>

    mutexTail->wait();
    800015f0:	0304b503          	ld	a0,48(s1)
    800015f4:	00005097          	auipc	ra,0x5
    800015f8:	e00080e7          	jalr	-512(ra) # 800063f4 <_ZN9Semaphore4waitEv>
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
    8000162c:	df8080e7          	jalr	-520(ra) # 80006420 <_ZN9Semaphore6signalEv>

    itemAvailable->signal();
    80001630:	0204b503          	ld	a0,32(s1)
    80001634:	00005097          	auipc	ra,0x5
    80001638:	dec080e7          	jalr	-532(ra) # 80006420 <_ZN9Semaphore6signalEv>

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
    80001678:	d80080e7          	jalr	-640(ra) # 800063f4 <_ZN9Semaphore4waitEv>

    mutexHead->wait();
    8000167c:	0284b503          	ld	a0,40(s1)
    80001680:	00005097          	auipc	ra,0x5
    80001684:	d74080e7          	jalr	-652(ra) # 800063f4 <_ZN9Semaphore4waitEv>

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
    800016b4:	d70080e7          	jalr	-656(ra) # 80006420 <_ZN9Semaphore6signalEv>

    spaceAvailable->signal();
    800016b8:	0184b503          	ld	a0,24(s1)
    800016bc:	00005097          	auipc	ra,0x5
    800016c0:	d64080e7          	jalr	-668(ra) # 80006420 <_ZN9Semaphore6signalEv>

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
    80001704:	cf4080e7          	jalr	-780(ra) # 800063f4 <_ZN9Semaphore4waitEv>
    mutexTail->wait();
    80001708:	0304b503          	ld	a0,48(s1)
    8000170c:	00005097          	auipc	ra,0x5
    80001710:	ce8080e7          	jalr	-792(ra) # 800063f4 <_ZN9Semaphore4waitEv>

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
    8000172c:	cf8080e7          	jalr	-776(ra) # 80006420 <_ZN9Semaphore6signalEv>
    mutexHead->signal();
    80001730:	0284b503          	ld	a0,40(s1)
    80001734:	00005097          	auipc	ra,0x5
    80001738:	cec080e7          	jalr	-788(ra) # 80006420 <_ZN9Semaphore6signalEv>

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
    80001788:	cf0080e7          	jalr	-784(ra) # 80006474 <_ZN7Console4putcEc>
    printString("Buffer deleted!\n");
    8000178c:	00008517          	auipc	a0,0x8
    80001790:	89450513          	addi	a0,a0,-1900 # 80009020 <CONSOLE_STATUS+0x10>
    80001794:	00002097          	auipc	ra,0x2
    80001798:	a48080e7          	jalr	-1464(ra) # 800031dc <_Z11printStringPKc>
    8000179c:	0340006f          	j	800017d0 <_ZN9BufferCPPD1Ev+0x68>
        char ch = buffer[head];
    800017a0:	0084b783          	ld	a5,8(s1)
    800017a4:	0104a703          	lw	a4,16(s1)
    800017a8:	00271713          	slli	a4,a4,0x2
    800017ac:	00e787b3          	add	a5,a5,a4
        Console::putc(ch);
    800017b0:	0007c503          	lbu	a0,0(a5)
    800017b4:	00005097          	auipc	ra,0x5
    800017b8:	cc0080e7          	jalr	-832(ra) # 80006474 <_ZN7Console4putcEc>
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
    800017e4:	00005097          	auipc	ra,0x5
    800017e8:	c90080e7          	jalr	-880(ra) # 80006474 <_ZN7Console4putcEc>
    Console::putc('\n');
    800017ec:	00a00513          	li	a0,10
    800017f0:	00005097          	auipc	ra,0x5
    800017f4:	c84080e7          	jalr	-892(ra) # 80006474 <_ZN7Console4putcEc>
    mem_free(buffer);
    800017f8:	0084b503          	ld	a0,8(s1)
    800017fc:	00004097          	auipc	ra,0x4
    80001800:	6a8080e7          	jalr	1704(ra) # 80005ea4 <_Z8mem_freePv>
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
    800018ac:	934080e7          	jalr	-1740(ra) # 800031dc <_Z11printStringPKc>
    getString(input, 30);
    800018b0:	01e00593          	li	a1,30
    800018b4:	f8040513          	addi	a0,s0,-128
    800018b8:	00002097          	auipc	ra,0x2
    800018bc:	9ac080e7          	jalr	-1620(ra) # 80003264 <_Z9getStringPci>
    threadNum = stringToInt(input);
    800018c0:	f8040513          	addi	a0,s0,-128
    800018c4:	00002097          	auipc	ra,0x2
    800018c8:	a78080e7          	jalr	-1416(ra) # 8000333c <_Z11stringToIntPKc>
    800018cc:	00050993          	mv	s3,a0
    printString("Unesite velicinu bafera?\n");
    800018d0:	00007517          	auipc	a0,0x7
    800018d4:	78850513          	addi	a0,a0,1928 # 80009058 <CONSOLE_STATUS+0x48>
    800018d8:	00002097          	auipc	ra,0x2
    800018dc:	904080e7          	jalr	-1788(ra) # 800031dc <_Z11printStringPKc>
    getString(input, 30);
    800018e0:	01e00593          	li	a1,30
    800018e4:	f8040513          	addi	a0,s0,-128
    800018e8:	00002097          	auipc	ra,0x2
    800018ec:	97c080e7          	jalr	-1668(ra) # 80003264 <_Z9getStringPci>
    n = stringToInt(input);
    800018f0:	f8040513          	addi	a0,s0,-128
    800018f4:	00002097          	auipc	ra,0x2
    800018f8:	a48080e7          	jalr	-1464(ra) # 8000333c <_Z11stringToIntPKc>
    800018fc:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca ");
    80001900:	00007517          	auipc	a0,0x7
    80001904:	77850513          	addi	a0,a0,1912 # 80009078 <CONSOLE_STATUS+0x68>
    80001908:	00002097          	auipc	ra,0x2
    8000190c:	8d4080e7          	jalr	-1836(ra) # 800031dc <_Z11printStringPKc>
    printInt(threadNum);
    80001910:	00000613          	li	a2,0
    80001914:	00a00593          	li	a1,10
    80001918:	00098513          	mv	a0,s3
    8000191c:	00002097          	auipc	ra,0x2
    80001920:	a70080e7          	jalr	-1424(ra) # 8000338c <_Z8printIntiii>
    printString(" i velicina bafera ");
    80001924:	00007517          	auipc	a0,0x7
    80001928:	76c50513          	addi	a0,a0,1900 # 80009090 <CONSOLE_STATUS+0x80>
    8000192c:	00002097          	auipc	ra,0x2
    80001930:	8b0080e7          	jalr	-1872(ra) # 800031dc <_Z11printStringPKc>
    printInt(n);
    80001934:	00000613          	li	a2,0
    80001938:	00a00593          	li	a1,10
    8000193c:	00048513          	mv	a0,s1
    80001940:	00002097          	auipc	ra,0x2
    80001944:	a4c080e7          	jalr	-1460(ra) # 8000338c <_Z8printIntiii>
    printString(".\n");
    80001948:	00007517          	auipc	a0,0x7
    8000194c:	76050513          	addi	a0,a0,1888 # 800090a8 <CONSOLE_STATUS+0x98>
    80001950:	00002097          	auipc	ra,0x2
    80001954:	88c080e7          	jalr	-1908(ra) # 800031dc <_Z11printStringPKc>
    if (threadNum > n) {
    80001958:	0334c463          	blt	s1,s3,80001980 <_Z20testConsumerProducerv+0x118>
    } else if (threadNum < 1) {
    8000195c:	03305c63          	blez	s3,80001994 <_Z20testConsumerProducerv+0x12c>
    BufferCPP *buffer = new BufferCPP(n);
    80001960:	03800513          	li	a0,56
    80001964:	00005097          	auipc	ra,0x5
    80001968:	858080e7          	jalr	-1960(ra) # 800061bc <_Znwm>
    8000196c:	00050a93          	mv	s5,a0
    80001970:	00048593          	mv	a1,s1
    80001974:	00000097          	auipc	ra,0x0
    80001978:	afc080e7          	jalr	-1284(ra) # 80001470 <_ZN9BufferCPPC1Ei>
    8000197c:	0300006f          	j	800019ac <_Z20testConsumerProducerv+0x144>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80001980:	00007517          	auipc	a0,0x7
    80001984:	73050513          	addi	a0,a0,1840 # 800090b0 <CONSOLE_STATUS+0xa0>
    80001988:	00002097          	auipc	ra,0x2
    8000198c:	854080e7          	jalr	-1964(ra) # 800031dc <_Z11printStringPKc>
        return;
    80001990:	0140006f          	j	800019a4 <_Z20testConsumerProducerv+0x13c>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80001994:	00007517          	auipc	a0,0x7
    80001998:	75c50513          	addi	a0,a0,1884 # 800090f0 <CONSOLE_STATUS+0xe0>
    8000199c:	00002097          	auipc	ra,0x2
    800019a0:	840080e7          	jalr	-1984(ra) # 800031dc <_Z11printStringPKc>
        return;
    800019a4:	000c0113          	mv	sp,s8
    800019a8:	2140006f          	j	80001bbc <_Z20testConsumerProducerv+0x354>
    waitForAll = new Semaphore(0);
    800019ac:	01000513          	li	a0,16
    800019b0:	00005097          	auipc	ra,0x5
    800019b4:	80c080e7          	jalr	-2036(ra) # 800061bc <_Znwm>
    800019b8:	00050913          	mv	s2,a0
    800019bc:	00000593          	li	a1,0
    800019c0:	00005097          	auipc	ra,0x5
    800019c4:	9fc080e7          	jalr	-1540(ra) # 800063bc <_ZN9SemaphoreC1Ei>
    800019c8:	0000a797          	auipc	a5,0xa
    800019cc:	2b27b023          	sd	s2,672(a5) # 8000bc68 <_ZL10waitForAll>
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
    80001a28:	798080e7          	jalr	1944(ra) # 800061bc <_Znwm>
    80001a2c:	00050b93          	mv	s7,a0
    Consumer(thread_data *_td) : Thread(), td(_td) {}
    80001a30:	00005097          	auipc	ra,0x5
    80001a34:	8dc080e7          	jalr	-1828(ra) # 8000630c <_ZN6ThreadC1Ev>
    80001a38:	00007797          	auipc	a5,0x7
    80001a3c:	74878793          	addi	a5,a5,1864 # 80009180 <_ZTV8Consumer+0x10>
    80001a40:	00fbb023          	sd	a5,0(s7)
    80001a44:	029bb023          	sd	s1,32(s7)
    consumer->start();
    80001a48:	000b8513          	mv	a0,s7
    80001a4c:	00005097          	auipc	ra,0x5
    80001a50:	8f8080e7          	jalr	-1800(ra) # 80006344 <_ZN6Thread5startEv>
    threadData[0].id = 0;
    80001a54:	000b2023          	sw	zero,0(s6)
    threadData[0].buffer = buffer;
    80001a58:	015b3423          	sd	s5,8(s6)
    threadData[0].sem = waitForAll;
    80001a5c:	0000a797          	auipc	a5,0xa
    80001a60:	20c7b783          	ld	a5,524(a5) # 8000bc68 <_ZL10waitForAll>
    80001a64:	00fb3823          	sd	a5,16(s6)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80001a68:	02800513          	li	a0,40
    80001a6c:	00004097          	auipc	ra,0x4
    80001a70:	750080e7          	jalr	1872(ra) # 800061bc <_Znwm>
    80001a74:	00050493          	mv	s1,a0
    ProducerKeyborad(thread_data *_td) : Thread(), td(_td) {}
    80001a78:	00005097          	auipc	ra,0x5
    80001a7c:	894080e7          	jalr	-1900(ra) # 8000630c <_ZN6ThreadC1Ev>
    80001a80:	00007797          	auipc	a5,0x7
    80001a84:	6b078793          	addi	a5,a5,1712 # 80009130 <_ZTV16ProducerKeyborad+0x10>
    80001a88:	00f4b023          	sd	a5,0(s1)
    80001a8c:	0364b023          	sd	s6,32(s1)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80001a90:	009a3023          	sd	s1,0(s4)
    producers[0]->start();
    80001a94:	00048513          	mv	a0,s1
    80001a98:	00005097          	auipc	ra,0x5
    80001a9c:	8ac080e7          	jalr	-1876(ra) # 80006344 <_ZN6Thread5startEv>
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
    80001ac8:	00005097          	auipc	ra,0x5
    80001acc:	87c080e7          	jalr	-1924(ra) # 80006344 <_ZN6Thread5startEv>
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
    80001af4:	1787b783          	ld	a5,376(a5) # 8000bc68 <_ZL10waitForAll>
    80001af8:	00f4b823          	sd	a5,16(s1)
        producers[i] = new Producer(&threadData[i]);
    80001afc:	02800513          	li	a0,40
    80001b00:	00004097          	auipc	ra,0x4
    80001b04:	6bc080e7          	jalr	1724(ra) # 800061bc <_Znwm>
    80001b08:	00050c93          	mv	s9,a0
    Producer(thread_data *_td) : Thread(), td(_td) {}
    80001b0c:	00005097          	auipc	ra,0x5
    80001b10:	800080e7          	jalr	-2048(ra) # 8000630c <_ZN6ThreadC1Ev>
    80001b14:	f95ff06f          	j	80001aa8 <_Z20testConsumerProducerv+0x240>
    Thread::dispatch();
    80001b18:	00005097          	auipc	ra,0x5
    80001b1c:	860080e7          	jalr	-1952(ra) # 80006378 <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    80001b20:	00000493          	li	s1,0
    80001b24:	0180006f          	j	80001b3c <_Z20testConsumerProducerv+0x2d4>
        waitForAll->wait();
    80001b28:	0000a517          	auipc	a0,0xa
    80001b2c:	14053503          	ld	a0,320(a0) # 8000bc68 <_ZL10waitForAll>
    80001b30:	00005097          	auipc	ra,0x5
    80001b34:	8c4080e7          	jalr	-1852(ra) # 800063f4 <_ZN9Semaphore4waitEv>
    for (int i = 0; i <= threadNum; i++) {
    80001b38:	0014849b          	addiw	s1,s1,1
    80001b3c:	fe99d6e3          	bge	s3,s1,80001b28 <_Z20testConsumerProducerv+0x2c0>
    delete waitForAll;
    80001b40:	0000a517          	auipc	a0,0xa
    80001b44:	12853503          	ld	a0,296(a0) # 8000bc68 <_ZL10waitForAll>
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
    80001bb4:	65c080e7          	jalr	1628(ra) # 8000620c <_ZdlPv>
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
    80001c00:	610080e7          	jalr	1552(ra) # 8000620c <_ZdlPv>
    80001c04:	00048513          	mv	a0,s1
    80001c08:	0000b097          	auipc	ra,0xb
    80001c0c:	1e0080e7          	jalr	480(ra) # 8000cde8 <_Unwind_Resume>
    waitForAll = new Semaphore(0);
    80001c10:	00050493          	mv	s1,a0
    80001c14:	00090513          	mv	a0,s2
    80001c18:	00004097          	auipc	ra,0x4
    80001c1c:	5f4080e7          	jalr	1524(ra) # 8000620c <_ZdlPv>
    80001c20:	00048513          	mv	a0,s1
    80001c24:	0000b097          	auipc	ra,0xb
    80001c28:	1c4080e7          	jalr	452(ra) # 8000cde8 <_Unwind_Resume>
    Thread *consumer = new Consumer(&threadData[threadNum]);
    80001c2c:	00050493          	mv	s1,a0
    80001c30:	000b8513          	mv	a0,s7
    80001c34:	00004097          	auipc	ra,0x4
    80001c38:	5d8080e7          	jalr	1496(ra) # 8000620c <_ZdlPv>
    80001c3c:	00048513          	mv	a0,s1
    80001c40:	0000b097          	auipc	ra,0xb
    80001c44:	1a8080e7          	jalr	424(ra) # 8000cde8 <_Unwind_Resume>
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80001c48:	00050913          	mv	s2,a0
    80001c4c:	00048513          	mv	a0,s1
    80001c50:	00004097          	auipc	ra,0x4
    80001c54:	5bc080e7          	jalr	1468(ra) # 8000620c <_ZdlPv>
    80001c58:	00090513          	mv	a0,s2
    80001c5c:	0000b097          	auipc	ra,0xb
    80001c60:	18c080e7          	jalr	396(ra) # 8000cde8 <_Unwind_Resume>
        producers[i] = new Producer(&threadData[i]);
    80001c64:	00050493          	mv	s1,a0
    80001c68:	000c8513          	mv	a0,s9
    80001c6c:	00004097          	auipc	ra,0x4
    80001c70:	5a0080e7          	jalr	1440(ra) # 8000620c <_ZdlPv>
    80001c74:	00048513          	mv	a0,s1
    80001c78:	0000b097          	auipc	ra,0xb
    80001c7c:	170080e7          	jalr	368(ra) # 8000cde8 <_Unwind_Resume>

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
    80001ca0:	498080e7          	jalr	1176(ra) # 80006134 <_ZN6ThreadD1Ev>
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
    80001cdc:	45c080e7          	jalr	1116(ra) # 80006134 <_ZN6ThreadD1Ev>
    80001ce0:	00048513          	mv	a0,s1
    80001ce4:	00004097          	auipc	ra,0x4
    80001ce8:	528080e7          	jalr	1320(ra) # 8000620c <_ZdlPv>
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
    80001d20:	418080e7          	jalr	1048(ra) # 80006134 <_ZN6ThreadD1Ev>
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
    80001d5c:	3dc080e7          	jalr	988(ra) # 80006134 <_ZN6ThreadD1Ev>
    80001d60:	00048513          	mv	a0,s1
    80001d64:	00004097          	auipc	ra,0x4
    80001d68:	4a8080e7          	jalr	1192(ra) # 8000620c <_ZdlPv>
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
    80001da0:	398080e7          	jalr	920(ra) # 80006134 <_ZN6ThreadD1Ev>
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
    80001ddc:	35c080e7          	jalr	860(ra) # 80006134 <_ZN6ThreadD1Ev>
    80001de0:	00048513          	mv	a0,s1
    80001de4:	00004097          	auipc	ra,0x4
    80001de8:	428080e7          	jalr	1064(ra) # 8000620c <_ZdlPv>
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
    80001e28:	e3c7a783          	lw	a5,-452(a5) # 8000bc60 <_ZL9threadEnd>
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
    80001e50:	628080e7          	jalr	1576(ra) # 80006474 <_ZN7Console4putcEc>
            if (i % 80 == 0) {
    80001e54:	05000793          	li	a5,80
    80001e58:	02f4e4bb          	remw	s1,s1,a5
    80001e5c:	fc0494e3          	bnez	s1,80001e24 <_ZN8Consumer3runEv+0x24>
                Console::putc('\n');
    80001e60:	00a00513          	li	a0,10
    80001e64:	00004097          	auipc	ra,0x4
    80001e68:	610080e7          	jalr	1552(ra) # 80006474 <_ZN7Console4putcEc>
    80001e6c:	fb9ff06f          	j	80001e24 <_ZN8Consumer3runEv+0x24>
            int key = td->buffer->get();
    80001e70:	02093783          	ld	a5,32(s2)
    80001e74:	0087b503          	ld	a0,8(a5)
    80001e78:	fffff097          	auipc	ra,0xfffff
    80001e7c:	7dc080e7          	jalr	2012(ra) # 80001654 <_ZN9BufferCPP3getEv>
            Console::putc(key);
    80001e80:	0ff57513          	andi	a0,a0,255
    80001e84:	00004097          	auipc	ra,0x4
    80001e88:	5f0080e7          	jalr	1520(ra) # 80006474 <_ZN7Console4putcEc>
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
    80001eac:	578080e7          	jalr	1400(ra) # 80006420 <_ZN9Semaphore6signalEv>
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
    80001efc:	1e8080e7          	jalr	488(ra) # 800060e0 <_Z4getcv>
    80001f00:	0005059b          	sext.w	a1,a0
    80001f04:	01b00793          	li	a5,27
    80001f08:	fef590e3          	bne	a1,a5,80001ee8 <_ZN16ProducerKeyborad3runEv+0x1c>
        threadEnd = 1;
    80001f0c:	00100793          	li	a5,1
    80001f10:	0000a717          	auipc	a4,0xa
    80001f14:	d4f72823          	sw	a5,-688(a4) # 8000bc60 <_ZL9threadEnd>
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
    80001f38:	4ec080e7          	jalr	1260(ra) # 80006420 <_ZN9Semaphore6signalEv>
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
    80001fac:	3f8080e7          	jalr	1016(ra) # 800063a0 <_ZN6Thread5sleepEm>
        while (!threadEnd) {
    80001fb0:	0000a797          	auipc	a5,0xa
    80001fb4:	cb07a783          	lw	a5,-848(a5) # 8000bc60 <_ZL9threadEnd>
    80001fb8:	fa078ee3          	beqz	a5,80001f74 <_ZN8Producer3runEv+0x24>
        td->sem->signal();
    80001fbc:	0204b783          	ld	a5,32(s1)
    80001fc0:	0107b503          	ld	a0,16(a5)
    80001fc4:	00004097          	auipc	ra,0x4
    80001fc8:	45c080e7          	jalr	1116(ra) # 80006420 <_ZN9Semaphore6signalEv>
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
    80002010:	0d4080e7          	jalr	212(ra) # 800060e0 <_Z4getcv>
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
    80002050:	32c080e7          	jalr	812(ra) # 80006378 <_ZN6Thread8dispatchEv>
    80002054:	fb9ff06f          	j	8000200c <_ZN16ProducerKeyboard16producerKeyboardEPv+0x28>
        }
    }

    threadEnd = 1;
    80002058:	00100793          	li	a5,1
    8000205c:	0000a717          	auipc	a4,0xa
    80002060:	c0f72a23          	sw	a5,-1004(a4) # 8000bc70 <_ZL9threadEnd>
    td->buffer->put('!');
    80002064:	0209b783          	ld	a5,32(s3)
    80002068:	02100593          	li	a1,33
    8000206c:	0087b503          	ld	a0,8(a5)
    80002070:	fffff097          	auipc	ra,0xfffff
    80002074:	554080e7          	jalr	1364(ra) # 800015c4 <_ZN9BufferCPP3putEi>

    data->wait->signal();
    80002078:	0104b503          	ld	a0,16(s1)
    8000207c:	00004097          	auipc	ra,0x4
    80002080:	3a4080e7          	jalr	932(ra) # 80006420 <_ZN9Semaphore6signalEv>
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
    800020c4:	bb07a783          	lw	a5,-1104(a5) # 8000bc70 <_ZL9threadEnd>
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
    80002104:	278080e7          	jalr	632(ra) # 80006378 <_ZN6Thread8dispatchEv>
    80002108:	fb9ff06f          	j	800020c0 <_ZN12ProducerSync8producerEPv+0x20>
        }
    }

    data->wait->signal();
    8000210c:	0104b503          	ld	a0,16(s1)
    80002110:	00004097          	auipc	ra,0x4
    80002114:	310080e7          	jalr	784(ra) # 80006420 <_ZN9Semaphore6signalEv>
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
    8000215c:	0000a797          	auipc	a5,0xa
    80002160:	b147a783          	lw	a5,-1260(a5) # 8000bc70 <_ZL9threadEnd>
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
    80002184:	f8c080e7          	jalr	-116(ra) # 8000610c <_Z4putcc>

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
    800021b0:	f60080e7          	jalr	-160(ra) # 8000610c <_Z4putcc>
    800021b4:	fa9ff06f          	j	8000215c <_ZN12ConsumerSync8consumerEPv+0x2c>
            Thread::dispatch();
    800021b8:	00004097          	auipc	ra,0x4
    800021bc:	1c0080e7          	jalr	448(ra) # 80006378 <_ZN6Thread8dispatchEv>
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
    800021dc:	29c080e7          	jalr	668(ra) # 80006474 <_ZN7Console4putcEc>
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
    800021fc:	228080e7          	jalr	552(ra) # 80006420 <_ZN9Semaphore6signalEv>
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
    80002264:	f7c080e7          	jalr	-132(ra) # 800031dc <_Z11printStringPKc>
    getString(input, 30);
    80002268:	01e00593          	li	a1,30
    8000226c:	f8040513          	addi	a0,s0,-128
    80002270:	00001097          	auipc	ra,0x1
    80002274:	ff4080e7          	jalr	-12(ra) # 80003264 <_Z9getStringPci>
    threadNum = stringToInt(input);
    80002278:	f8040513          	addi	a0,s0,-128
    8000227c:	00001097          	auipc	ra,0x1
    80002280:	0c0080e7          	jalr	192(ra) # 8000333c <_Z11stringToIntPKc>
    80002284:	00050913          	mv	s2,a0
    printString("Unesite velicinu bafera?\n");
    80002288:	00007517          	auipc	a0,0x7
    8000228c:	dd050513          	addi	a0,a0,-560 # 80009058 <CONSOLE_STATUS+0x48>
    80002290:	00001097          	auipc	ra,0x1
    80002294:	f4c080e7          	jalr	-180(ra) # 800031dc <_Z11printStringPKc>
    getString(input, 30);
    80002298:	01e00593          	li	a1,30
    8000229c:	f8040513          	addi	a0,s0,-128
    800022a0:	00001097          	auipc	ra,0x1
    800022a4:	fc4080e7          	jalr	-60(ra) # 80003264 <_Z9getStringPci>
    n = stringToInt(input);
    800022a8:	f8040513          	addi	a0,s0,-128
    800022ac:	00001097          	auipc	ra,0x1
    800022b0:	090080e7          	jalr	144(ra) # 8000333c <_Z11stringToIntPKc>
    800022b4:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca "); printInt(threadNum);
    800022b8:	00007517          	auipc	a0,0x7
    800022bc:	dc050513          	addi	a0,a0,-576 # 80009078 <CONSOLE_STATUS+0x68>
    800022c0:	00001097          	auipc	ra,0x1
    800022c4:	f1c080e7          	jalr	-228(ra) # 800031dc <_Z11printStringPKc>
    800022c8:	00000613          	li	a2,0
    800022cc:	00a00593          	li	a1,10
    800022d0:	00090513          	mv	a0,s2
    800022d4:	00001097          	auipc	ra,0x1
    800022d8:	0b8080e7          	jalr	184(ra) # 8000338c <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    800022dc:	00007517          	auipc	a0,0x7
    800022e0:	db450513          	addi	a0,a0,-588 # 80009090 <CONSOLE_STATUS+0x80>
    800022e4:	00001097          	auipc	ra,0x1
    800022e8:	ef8080e7          	jalr	-264(ra) # 800031dc <_Z11printStringPKc>
    800022ec:	00000613          	li	a2,0
    800022f0:	00a00593          	li	a1,10
    800022f4:	00048513          	mv	a0,s1
    800022f8:	00001097          	auipc	ra,0x1
    800022fc:	094080e7          	jalr	148(ra) # 8000338c <_Z8printIntiii>
    printString(".\n");
    80002300:	00007517          	auipc	a0,0x7
    80002304:	da850513          	addi	a0,a0,-600 # 800090a8 <CONSOLE_STATUS+0x98>
    80002308:	00001097          	auipc	ra,0x1
    8000230c:	ed4080e7          	jalr	-300(ra) # 800031dc <_Z11printStringPKc>
    if(threadNum > n) {
    80002310:	0324c463          	blt	s1,s2,80002338 <_Z29producerConsumer_CPP_Sync_APIv+0x118>
    } else if (threadNum < 1) {
    80002314:	03205c63          	blez	s2,8000234c <_Z29producerConsumer_CPP_Sync_APIv+0x12c>
    BufferCPP *buffer = new BufferCPP(n);
    80002318:	03800513          	li	a0,56
    8000231c:	00004097          	auipc	ra,0x4
    80002320:	ea0080e7          	jalr	-352(ra) # 800061bc <_Znwm>
    80002324:	00050a93          	mv	s5,a0
    80002328:	00048593          	mv	a1,s1
    8000232c:	fffff097          	auipc	ra,0xfffff
    80002330:	144080e7          	jalr	324(ra) # 80001470 <_ZN9BufferCPPC1Ei>
    80002334:	0300006f          	j	80002364 <_Z29producerConsumer_CPP_Sync_APIv+0x144>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80002338:	00007517          	auipc	a0,0x7
    8000233c:	d7850513          	addi	a0,a0,-648 # 800090b0 <CONSOLE_STATUS+0xa0>
    80002340:	00001097          	auipc	ra,0x1
    80002344:	e9c080e7          	jalr	-356(ra) # 800031dc <_Z11printStringPKc>
        return;
    80002348:	0140006f          	j	8000235c <_Z29producerConsumer_CPP_Sync_APIv+0x13c>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    8000234c:	00007517          	auipc	a0,0x7
    80002350:	da450513          	addi	a0,a0,-604 # 800090f0 <CONSOLE_STATUS+0xe0>
    80002354:	00001097          	auipc	ra,0x1
    80002358:	e88080e7          	jalr	-376(ra) # 800031dc <_Z11printStringPKc>
        return;
    8000235c:	000b8113          	mv	sp,s7
    80002360:	2380006f          	j	80002598 <_Z29producerConsumer_CPP_Sync_APIv+0x378>
    waitForAll = new Semaphore(0);
    80002364:	01000513          	li	a0,16
    80002368:	00004097          	auipc	ra,0x4
    8000236c:	e54080e7          	jalr	-428(ra) # 800061bc <_Znwm>
    80002370:	00050493          	mv	s1,a0
    80002374:	00000593          	li	a1,0
    80002378:	00004097          	auipc	ra,0x4
    8000237c:	044080e7          	jalr	68(ra) # 800063bc <_ZN9SemaphoreC1Ei>
    80002380:	0000a797          	auipc	a5,0xa
    80002384:	8e97bc23          	sd	s1,-1800(a5) # 8000bc78 <_ZL10waitForAll>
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
    800023e0:	de0080e7          	jalr	-544(ra) # 800061bc <_Znwm>
    800023e4:	00050b13          	mv	s6,a0
    800023e8:	012c0c33          	add	s8,s8,s2
    800023ec:	003c1c13          	slli	s8,s8,0x3
    800023f0:	018a0c33          	add	s8,s4,s8
    ConsumerSync(thread_data* _td):Thread(), td(_td) {}
    800023f4:	00004097          	auipc	ra,0x4
    800023f8:	f18080e7          	jalr	-232(ra) # 8000630c <_ZN6ThreadC1Ev>
    800023fc:	00007797          	auipc	a5,0x7
    80002400:	dfc78793          	addi	a5,a5,-516 # 800091f8 <_ZTV12ConsumerSync+0x10>
    80002404:	00fb3023          	sd	a5,0(s6)
    80002408:	038b3023          	sd	s8,32(s6)
    consumerThread->start();
    8000240c:	000b0513          	mv	a0,s6
    80002410:	00004097          	auipc	ra,0x4
    80002414:	f34080e7          	jalr	-204(ra) # 80006344 <_ZN6Thread5startEv>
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
    8000244c:	efc080e7          	jalr	-260(ra) # 80006344 <_ZN6Thread5startEv>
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
    80002470:	0000a717          	auipc	a4,0xa
    80002474:	80873703          	ld	a4,-2040(a4) # 8000bc78 <_ZL10waitForAll>
    80002478:	00e7b823          	sd	a4,16(a5)
        if(i>0) {
    8000247c:	02905863          	blez	s1,800024ac <_Z29producerConsumer_CPP_Sync_APIv+0x28c>
            threads[i] = new ProducerSync(data+i);
    80002480:	02800513          	li	a0,40
    80002484:	00004097          	auipc	ra,0x4
    80002488:	d38080e7          	jalr	-712(ra) # 800061bc <_Znwm>
    8000248c:	00050c93          	mv	s9,a0
    80002490:	00149c13          	slli	s8,s1,0x1
    80002494:	009c0c33          	add	s8,s8,s1
    80002498:	003c1c13          	slli	s8,s8,0x3
    8000249c:	018a0c33          	add	s8,s4,s8
    ProducerSync(thread_data* _td):Thread(), td(_td) {}
    800024a0:	00004097          	auipc	ra,0x4
    800024a4:	e6c080e7          	jalr	-404(ra) # 8000630c <_ZN6ThreadC1Ev>
    800024a8:	f79ff06f          	j	80002420 <_Z29producerConsumer_CPP_Sync_APIv+0x200>
            threads[i] = new ProducerKeyboard(data+i);
    800024ac:	02800513          	li	a0,40
    800024b0:	00004097          	auipc	ra,0x4
    800024b4:	d0c080e7          	jalr	-756(ra) # 800061bc <_Znwm>
    800024b8:	00050c93          	mv	s9,a0
    800024bc:	00149c13          	slli	s8,s1,0x1
    800024c0:	009c0c33          	add	s8,s8,s1
    800024c4:	003c1c13          	slli	s8,s8,0x3
    800024c8:	018a0c33          	add	s8,s4,s8
    ProducerKeyboard(thread_data* _td):Thread(), td(_td) {}
    800024cc:	00004097          	auipc	ra,0x4
    800024d0:	e40080e7          	jalr	-448(ra) # 8000630c <_ZN6ThreadC1Ev>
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
    800024f8:	e84080e7          	jalr	-380(ra) # 80006378 <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    800024fc:	00000493          	li	s1,0
    80002500:	0180006f          	j	80002518 <_Z29producerConsumer_CPP_Sync_APIv+0x2f8>
        waitForAll->wait();
    80002504:	00009517          	auipc	a0,0x9
    80002508:	77453503          	ld	a0,1908(a0) # 8000bc78 <_ZL10waitForAll>
    8000250c:	00004097          	auipc	ra,0x4
    80002510:	ee8080e7          	jalr	-280(ra) # 800063f4 <_ZN9Semaphore4waitEv>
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
    80002564:	71853503          	ld	a0,1816(a0) # 8000bc78 <_ZL10waitForAll>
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
    8000258c:	00004097          	auipc	ra,0x4
    80002590:	c80080e7          	jalr	-896(ra) # 8000620c <_ZdlPv>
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
    800025d8:	00004097          	auipc	ra,0x4
    800025dc:	c34080e7          	jalr	-972(ra) # 8000620c <_ZdlPv>
    800025e0:	00048513          	mv	a0,s1
    800025e4:	0000b097          	auipc	ra,0xb
    800025e8:	804080e7          	jalr	-2044(ra) # 8000cde8 <_Unwind_Resume>
    waitForAll = new Semaphore(0);
    800025ec:	00050913          	mv	s2,a0
    800025f0:	00048513          	mv	a0,s1
    800025f4:	00004097          	auipc	ra,0x4
    800025f8:	c18080e7          	jalr	-1000(ra) # 8000620c <_ZdlPv>
    800025fc:	00090513          	mv	a0,s2
    80002600:	0000a097          	auipc	ra,0xa
    80002604:	7e8080e7          	jalr	2024(ra) # 8000cde8 <_Unwind_Resume>
    consumerThread = new ConsumerSync(data+threadNum);
    80002608:	00050493          	mv	s1,a0
    8000260c:	000b0513          	mv	a0,s6
    80002610:	00004097          	auipc	ra,0x4
    80002614:	bfc080e7          	jalr	-1028(ra) # 8000620c <_ZdlPv>
    80002618:	00048513          	mv	a0,s1
    8000261c:	0000a097          	auipc	ra,0xa
    80002620:	7cc080e7          	jalr	1996(ra) # 8000cde8 <_Unwind_Resume>
            threads[i] = new ProducerSync(data+i);
    80002624:	00050493          	mv	s1,a0
    80002628:	000c8513          	mv	a0,s9
    8000262c:	00004097          	auipc	ra,0x4
    80002630:	be0080e7          	jalr	-1056(ra) # 8000620c <_ZdlPv>
    80002634:	00048513          	mv	a0,s1
    80002638:	0000a097          	auipc	ra,0xa
    8000263c:	7b0080e7          	jalr	1968(ra) # 8000cde8 <_Unwind_Resume>
            threads[i] = new ProducerKeyboard(data+i);
    80002640:	00050493          	mv	s1,a0
    80002644:	000c8513          	mv	a0,s9
    80002648:	00004097          	auipc	ra,0x4
    8000264c:	bc4080e7          	jalr	-1084(ra) # 8000620c <_ZdlPv>
    80002650:	00048513          	mv	a0,s1
    80002654:	0000a097          	auipc	ra,0xa
    80002658:	794080e7          	jalr	1940(ra) # 8000cde8 <_Unwind_Resume>

000000008000265c <_ZN12ConsumerSyncD1Ev>:
class ConsumerSync:public Thread {
    8000265c:	ff010113          	addi	sp,sp,-16
    80002660:	00113423          	sd	ra,8(sp)
    80002664:	00813023          	sd	s0,0(sp)
    80002668:	01010413          	addi	s0,sp,16
    8000266c:	00007797          	auipc	a5,0x7
    80002670:	b8c78793          	addi	a5,a5,-1140 # 800091f8 <_ZTV12ConsumerSync+0x10>
    80002674:	00f53023          	sd	a5,0(a0)
    80002678:	00004097          	auipc	ra,0x4
    8000267c:	abc080e7          	jalr	-1348(ra) # 80006134 <_ZN6ThreadD1Ev>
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
    800026b4:	00004097          	auipc	ra,0x4
    800026b8:	a80080e7          	jalr	-1408(ra) # 80006134 <_ZN6ThreadD1Ev>
    800026bc:	00048513          	mv	a0,s1
    800026c0:	00004097          	auipc	ra,0x4
    800026c4:	b4c080e7          	jalr	-1204(ra) # 8000620c <_ZdlPv>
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
    800026f8:	00004097          	auipc	ra,0x4
    800026fc:	a3c080e7          	jalr	-1476(ra) # 80006134 <_ZN6ThreadD1Ev>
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
    80002734:	00004097          	auipc	ra,0x4
    80002738:	a00080e7          	jalr	-1536(ra) # 80006134 <_ZN6ThreadD1Ev>
    8000273c:	00048513          	mv	a0,s1
    80002740:	00004097          	auipc	ra,0x4
    80002744:	acc080e7          	jalr	-1332(ra) # 8000620c <_ZdlPv>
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
    80002778:	00004097          	auipc	ra,0x4
    8000277c:	9bc080e7          	jalr	-1604(ra) # 80006134 <_ZN6ThreadD1Ev>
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
    800027b4:	00004097          	auipc	ra,0x4
    800027b8:	980080e7          	jalr	-1664(ra) # 80006134 <_ZN6ThreadD1Ev>
    800027bc:	00048513          	mv	a0,s1
    800027c0:	00004097          	auipc	ra,0x4
    800027c4:	a4c080e7          	jalr	-1460(ra) # 8000620c <_ZdlPv>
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
    80002880:	00004097          	auipc	ra,0x4
    80002884:	860080e7          	jalr	-1952(ra) # 800060e0 <_Z4getcv>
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
    800028c4:	71c080e7          	jalr	1820(ra) # 80005fdc <_Z15thread_dispatchv>
    800028c8:	fb9ff06f          	j	80002880 <_ZL16producerKeyboardPv+0x20>
        }
    }

    threadEnd = 1;
    800028cc:	00100793          	li	a5,1
    800028d0:	00009717          	auipc	a4,0x9
    800028d4:	3af72823          	sw	a5,944(a4) # 8000bc80 <_ZL9threadEnd>
    data->buffer->put('!');
    800028d8:	02100593          	li	a1,33
    800028dc:	0084b503          	ld	a0,8(s1)
    800028e0:	fffff097          	auipc	ra,0xfffff
    800028e4:	90c080e7          	jalr	-1780(ra) # 800011ec <_ZN6Buffer3putEi>

    sem_signal(data->wait);
    800028e8:	0104b503          	ld	a0,16(s1)
    800028ec:	00003097          	auipc	ra,0x3
    800028f0:	7a8080e7          	jalr	1960(ra) # 80006094 <_Z10sem_signalP4_sem>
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
    80002930:	3547a783          	lw	a5,852(a5) # 8000bc80 <_ZL9threadEnd>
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
    80002970:	670080e7          	jalr	1648(ra) # 80005fdc <_Z15thread_dispatchv>
    80002974:	fb9ff06f          	j	8000292c <_ZL8producerPv+0x20>
        }
    }

    sem_signal(data->wait);
    80002978:	0104b503          	ld	a0,16(s1)
    8000297c:	00003097          	auipc	ra,0x3
    80002980:	718080e7          	jalr	1816(ra) # 80006094 <_Z10sem_signalP4_sem>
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
    800029c4:	2c07a783          	lw	a5,704(a5) # 8000bc80 <_ZL9threadEnd>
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
    800029e8:	728080e7          	jalr	1832(ra) # 8000610c <_Z4putcc>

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
    80002a14:	6fc080e7          	jalr	1788(ra) # 8000610c <_Z4putcc>
    80002a18:	fa9ff06f          	j	800029c0 <_ZL8consumerPv+0x24>
            thread_dispatch();
    80002a1c:	00003097          	auipc	ra,0x3
    80002a20:	5c0080e7          	jalr	1472(ra) # 80005fdc <_Z15thread_dispatchv>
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
    80002a3c:	6d4080e7          	jalr	1748(ra) # 8000610c <_Z4putcc>
    while (data->buffer->getCnt() > 0) {
    80002a40:	00893503          	ld	a0,8(s2)
    80002a44:	fffff097          	auipc	ra,0xfffff
    80002a48:	8c4080e7          	jalr	-1852(ra) # 80001308 <_ZN6Buffer6getCntEv>
    80002a4c:	fca04ee3          	bgtz	a0,80002a28 <_ZL8consumerPv+0x8c>
    }

    sem_signal(data->wait);
    80002a50:	01093503          	ld	a0,16(s2)
    80002a54:	00003097          	auipc	ra,0x3
    80002a58:	640080e7          	jalr	1600(ra) # 80006094 <_Z10sem_signalP4_sem>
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
    80002ab0:	730080e7          	jalr	1840(ra) # 800031dc <_Z11printStringPKc>
    getString(input, 30);
    80002ab4:	01e00593          	li	a1,30
    80002ab8:	fa040513          	addi	a0,s0,-96
    80002abc:	00000097          	auipc	ra,0x0
    80002ac0:	7a8080e7          	jalr	1960(ra) # 80003264 <_Z9getStringPci>
    threadNum = stringToInt(input);
    80002ac4:	fa040513          	addi	a0,s0,-96
    80002ac8:	00001097          	auipc	ra,0x1
    80002acc:	874080e7          	jalr	-1932(ra) # 8000333c <_Z11stringToIntPKc>
    80002ad0:	00050913          	mv	s2,a0
    printString("Unesite velicinu bafera?\n");
    80002ad4:	00006517          	auipc	a0,0x6
    80002ad8:	58450513          	addi	a0,a0,1412 # 80009058 <CONSOLE_STATUS+0x48>
    80002adc:	00000097          	auipc	ra,0x0
    80002ae0:	700080e7          	jalr	1792(ra) # 800031dc <_Z11printStringPKc>
    getString(input, 30);
    80002ae4:	01e00593          	li	a1,30
    80002ae8:	fa040513          	addi	a0,s0,-96
    80002aec:	00000097          	auipc	ra,0x0
    80002af0:	778080e7          	jalr	1912(ra) # 80003264 <_Z9getStringPci>
    n = stringToInt(input);
    80002af4:	fa040513          	addi	a0,s0,-96
    80002af8:	00001097          	auipc	ra,0x1
    80002afc:	844080e7          	jalr	-1980(ra) # 8000333c <_Z11stringToIntPKc>
    80002b00:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca "); printInt(threadNum);
    80002b04:	00006517          	auipc	a0,0x6
    80002b08:	57450513          	addi	a0,a0,1396 # 80009078 <CONSOLE_STATUS+0x68>
    80002b0c:	00000097          	auipc	ra,0x0
    80002b10:	6d0080e7          	jalr	1744(ra) # 800031dc <_Z11printStringPKc>
    80002b14:	00000613          	li	a2,0
    80002b18:	00a00593          	li	a1,10
    80002b1c:	00090513          	mv	a0,s2
    80002b20:	00001097          	auipc	ra,0x1
    80002b24:	86c080e7          	jalr	-1940(ra) # 8000338c <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    80002b28:	00006517          	auipc	a0,0x6
    80002b2c:	56850513          	addi	a0,a0,1384 # 80009090 <CONSOLE_STATUS+0x80>
    80002b30:	00000097          	auipc	ra,0x0
    80002b34:	6ac080e7          	jalr	1708(ra) # 800031dc <_Z11printStringPKc>
    80002b38:	00000613          	li	a2,0
    80002b3c:	00a00593          	li	a1,10
    80002b40:	00048513          	mv	a0,s1
    80002b44:	00001097          	auipc	ra,0x1
    80002b48:	848080e7          	jalr	-1976(ra) # 8000338c <_Z8printIntiii>
    printString(".\n");
    80002b4c:	00006517          	auipc	a0,0x6
    80002b50:	55c50513          	addi	a0,a0,1372 # 800090a8 <CONSOLE_STATUS+0x98>
    80002b54:	00000097          	auipc	ra,0x0
    80002b58:	688080e7          	jalr	1672(ra) # 800031dc <_Z11printStringPKc>
    if(threadNum > n) {
    80002b5c:	0324c463          	blt	s1,s2,80002b84 <_Z22producerConsumer_C_APIv+0x10c>
    } else if (threadNum < 1) {
    80002b60:	03205c63          	blez	s2,80002b98 <_Z22producerConsumer_C_APIv+0x120>
    Buffer *buffer = new Buffer(n);
    80002b64:	03800513          	li	a0,56
    80002b68:	00003097          	auipc	ra,0x3
    80002b6c:	654080e7          	jalr	1620(ra) # 800061bc <_Znwm>
    80002b70:	00050a13          	mv	s4,a0
    80002b74:	00048593          	mv	a1,s1
    80002b78:	ffffe097          	auipc	ra,0xffffe
    80002b7c:	5d8080e7          	jalr	1496(ra) # 80001150 <_ZN6BufferC1Ei>
    80002b80:	0300006f          	j	80002bb0 <_Z22producerConsumer_C_APIv+0x138>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80002b84:	00006517          	auipc	a0,0x6
    80002b88:	52c50513          	addi	a0,a0,1324 # 800090b0 <CONSOLE_STATUS+0xa0>
    80002b8c:	00000097          	auipc	ra,0x0
    80002b90:	650080e7          	jalr	1616(ra) # 800031dc <_Z11printStringPKc>
        return;
    80002b94:	0140006f          	j	80002ba8 <_Z22producerConsumer_C_APIv+0x130>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80002b98:	00006517          	auipc	a0,0x6
    80002b9c:	55850513          	addi	a0,a0,1368 # 800090f0 <CONSOLE_STATUS+0xe0>
    80002ba0:	00000097          	auipc	ra,0x0
    80002ba4:	63c080e7          	jalr	1596(ra) # 800031dc <_Z11printStringPKc>
        return;
    80002ba8:	000b0113          	mv	sp,s6
    80002bac:	1500006f          	j	80002cfc <_Z22producerConsumer_C_APIv+0x284>
    sem_open(&waitForAll, 0);
    80002bb0:	00000593          	li	a1,0
    80002bb4:	00009517          	auipc	a0,0x9
    80002bb8:	0d450513          	addi	a0,a0,212 # 8000bc88 <_ZL10waitForAll>
    80002bbc:	00003097          	auipc	ra,0x3
    80002bc0:	444080e7          	jalr	1092(ra) # 80006000 <_Z8sem_openPP4_semj>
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
    80002c14:	07873703          	ld	a4,120(a4) # 8000bc88 <_ZL10waitForAll>
    80002c18:	00e7b823          	sd	a4,16(a5)
    thread_create(&consumerThread, consumer, data + threadNum);
    80002c1c:	00078613          	mv	a2,a5
    80002c20:	00000597          	auipc	a1,0x0
    80002c24:	d7c58593          	addi	a1,a1,-644 # 8000299c <_ZL8consumerPv>
    80002c28:	f9840513          	addi	a0,s0,-104
    80002c2c:	00003097          	auipc	ra,0x3
    80002c30:	304080e7          	jalr	772(ra) # 80005f30 <_Z13thread_createPP7_threadPFvPvES2_>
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
    80002c58:	2dc080e7          	jalr	732(ra) # 80005f30 <_Z13thread_createPP7_threadPFvPvES2_>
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
    80002c80:	00c73703          	ld	a4,12(a4) # 8000bc88 <_ZL10waitForAll>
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
    80002ca8:	338080e7          	jalr	824(ra) # 80005fdc <_Z15thread_dispatchv>
    for (int i = 0; i <= threadNum; i++) {
    80002cac:	00000493          	li	s1,0
    80002cb0:	0180006f          	j	80002cc8 <_Z22producerConsumer_C_APIv+0x250>
        sem_wait(waitForAll);
    80002cb4:	00009517          	auipc	a0,0x9
    80002cb8:	fd453503          	ld	a0,-44(a0) # 8000bc88 <_ZL10waitForAll>
    80002cbc:	00003097          	auipc	ra,0x3
    80002cc0:	3a8080e7          	jalr	936(ra) # 80006064 <_Z8sem_waitP4_sem>
    for (int i = 0; i <= threadNum; i++) {
    80002cc4:	0014849b          	addiw	s1,s1,1
    80002cc8:	fe9956e3          	bge	s2,s1,80002cb4 <_Z22producerConsumer_C_APIv+0x23c>
    sem_close(waitForAll);
    80002ccc:	00009517          	auipc	a0,0x9
    80002cd0:	fbc53503          	ld	a0,-68(a0) # 8000bc88 <_ZL10waitForAll>
    80002cd4:	00003097          	auipc	ra,0x3
    80002cd8:	360080e7          	jalr	864(ra) # 80006034 <_Z9sem_closeP4_sem>
    delete buffer;
    80002cdc:	000a0e63          	beqz	s4,80002cf8 <_Z22producerConsumer_C_APIv+0x280>
    80002ce0:	000a0513          	mv	a0,s4
    80002ce4:	ffffe097          	auipc	ra,0xffffe
    80002ce8:	6ac080e7          	jalr	1708(ra) # 80001390 <_ZN6BufferD1Ev>
    80002cec:	000a0513          	mv	a0,s4
    80002cf0:	00003097          	auipc	ra,0x3
    80002cf4:	51c080e7          	jalr	1308(ra) # 8000620c <_ZdlPv>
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
    80002d34:	4dc080e7          	jalr	1244(ra) # 8000620c <_ZdlPv>
    80002d38:	00048513          	mv	a0,s1
    80002d3c:	0000a097          	auipc	ra,0xa
    80002d40:	0ac080e7          	jalr	172(ra) # 8000cde8 <_Unwind_Resume>

0000000080002d44 <_Z14MatrixAdditionv>:
            mutex->signal();
            doneRows->signal();
        }
};

void MatrixAddition(){
    80002d44:	f9010113          	addi	sp,sp,-112
    80002d48:	06113423          	sd	ra,104(sp)
    80002d4c:	06813023          	sd	s0,96(sp)
    80002d50:	04913c23          	sd	s1,88(sp)
    80002d54:	05213823          	sd	s2,80(sp)
    80002d58:	05313423          	sd	s3,72(sp)
    80002d5c:	05413023          	sd	s4,64(sp)
    80002d60:	03513c23          	sd	s5,56(sp)
    80002d64:	03613823          	sd	s6,48(sp)
    80002d68:	03713423          	sd	s7,40(sp)
    80002d6c:	03813023          	sd	s8,32(sp)
    80002d70:	01913c23          	sd	s9,24(sp)
    80002d74:	07010413          	addi	s0,sp,112
    Semaphore *mutex=new Semaphore(1);
    80002d78:	01000513          	li	a0,16
    80002d7c:	00003097          	auipc	ra,0x3
    80002d80:	440080e7          	jalr	1088(ra) # 800061bc <_Znwm>
    80002d84:	00050b93          	mv	s7,a0
    80002d88:	00100593          	li	a1,1
    80002d8c:	00003097          	auipc	ra,0x3
    80002d90:	630080e7          	jalr	1584(ra) # 800063bc <_ZN9SemaphoreC1Ei>
    Semaphore *doneRows=new Semaphore(0);
    80002d94:	01000513          	li	a0,16
    80002d98:	00003097          	auipc	ra,0x3
    80002d9c:	424080e7          	jalr	1060(ra) # 800061bc <_Znwm>
    80002da0:	00050b13          	mv	s6,a0
    80002da4:	00000593          	li	a1,0
    80002da8:	00003097          	auipc	ra,0x3
    80002dac:	614080e7          	jalr	1556(ra) # 800063bc <_ZN9SemaphoreC1Ei>

    char c;
    int n = 0;
    printString("Enter the number of rows and columns of matrix: \n");
    80002db0:	00006517          	auipc	a0,0x6
    80002db4:	47050513          	addi	a0,a0,1136 # 80009220 <_ZTV12ConsumerSync+0x38>
    80002db8:	00000097          	auipc	ra,0x0
    80002dbc:	424080e7          	jalr	1060(ra) # 800031dc <_Z11printStringPKc>
    
    int m = 0;
    80002dc0:	00000913          	li	s2,0
    while (c = getc(), (c  >= '0' && c <= '9')) {
    80002dc4:	00003097          	auipc	ra,0x3
    80002dc8:	31c080e7          	jalr	796(ra) # 800060e0 <_Z4getcv>
    80002dcc:	fd05079b          	addiw	a5,a0,-48
    80002dd0:	0ff7f793          	andi	a5,a5,255
    80002dd4:	00900713          	li	a4,9
    80002dd8:	00f76e63          	bltu	a4,a5,80002df4 <_Z14MatrixAdditionv+0xb0>
        m = m * 10 + c - '0';
    80002ddc:	0029179b          	slliw	a5,s2,0x2
    80002de0:	0127893b          	addw	s2,a5,s2
    80002de4:	0019191b          	slliw	s2,s2,0x1
    80002de8:	00a9093b          	addw	s2,s2,a0
    80002dec:	fd09091b          	addiw	s2,s2,-48
    while (c = getc(), (c  >= '0' && c <= '9')) {
    80002df0:	fd5ff06f          	j	80002dc4 <_Z14MatrixAdditionv+0x80>
    int n = 0;
    80002df4:	00000a93          	li	s5,0
    }

    while (c = getc(), (c  >= '0' && c <= '9')) {
    80002df8:	00003097          	auipc	ra,0x3
    80002dfc:	2e8080e7          	jalr	744(ra) # 800060e0 <_Z4getcv>
    80002e00:	fd05079b          	addiw	a5,a0,-48
    80002e04:	0ff7f793          	andi	a5,a5,255
    80002e08:	00900713          	li	a4,9
    80002e0c:	00f76e63          	bltu	a4,a5,80002e28 <_Z14MatrixAdditionv+0xe4>
        n = n * 10 + c - '0';
    80002e10:	002a979b          	slliw	a5,s5,0x2
    80002e14:	01578abb          	addw	s5,a5,s5
    80002e18:	001a9a9b          	slliw	s5,s5,0x1
    80002e1c:	00aa8abb          	addw	s5,s5,a0
    80002e20:	fd0a8a9b          	addiw	s5,s5,-48
    while (c = getc(), (c  >= '0' && c <= '9')) {
    80002e24:	fd5ff06f          	j	80002df8 <_Z14MatrixAdditionv+0xb4>
    }

    int *matrix=(int *)mem_alloc(m*n*sizeof(int));
    80002e28:	032a853b          	mulw	a0,s5,s2
    80002e2c:	00251513          	slli	a0,a0,0x2
    80002e30:	00003097          	auipc	ra,0x3
    80002e34:	034080e7          	jalr	52(ra) # 80005e64 <_Z9mem_allocm>
    80002e38:	00050a13          	mv	s4,a0

    printString("Matrix sizes: ");
    80002e3c:	00006517          	auipc	a0,0x6
    80002e40:	41c50513          	addi	a0,a0,1052 # 80009258 <_ZTV12ConsumerSync+0x70>
    80002e44:	00000097          	auipc	ra,0x0
    80002e48:	398080e7          	jalr	920(ra) # 800031dc <_Z11printStringPKc>
    printInt(m);
    80002e4c:	00000613          	li	a2,0
    80002e50:	00a00593          	li	a1,10
    80002e54:	00090513          	mv	a0,s2
    80002e58:	00000097          	auipc	ra,0x0
    80002e5c:	534080e7          	jalr	1332(ra) # 8000338c <_Z8printIntiii>
    printString(" x ");
    80002e60:	00006517          	auipc	a0,0x6
    80002e64:	40850513          	addi	a0,a0,1032 # 80009268 <_ZTV12ConsumerSync+0x80>
    80002e68:	00000097          	auipc	ra,0x0
    80002e6c:	374080e7          	jalr	884(ra) # 800031dc <_Z11printStringPKc>
    printInt(n);
    80002e70:	00000613          	li	a2,0
    80002e74:	00a00593          	li	a1,10
    80002e78:	000a8513          	mv	a0,s5
    80002e7c:	00000097          	auipc	ra,0x0
    80002e80:	510080e7          	jalr	1296(ra) # 8000338c <_Z8printIntiii>
    printString("\n");
    80002e84:	00006517          	auipc	a0,0x6
    80002e88:	3cc50513          	addi	a0,a0,972 # 80009250 <_ZTV12ConsumerSync+0x68>
    80002e8c:	00000097          	auipc	ra,0x0
    80002e90:	350080e7          	jalr	848(ra) # 800031dc <_Z11printStringPKc>

    printString("Enter matrix values: \n");
    80002e94:	00006517          	auipc	a0,0x6
    80002e98:	3dc50513          	addi	a0,a0,988 # 80009270 <_ZTV12ConsumerSync+0x88>
    80002e9c:	00000097          	auipc	ra,0x0
    80002ea0:	340080e7          	jalr	832(ra) # 800031dc <_Z11printStringPKc>
    for(int i = 0; i < n; i++){
    80002ea4:	00000993          	li	s3,0
    80002ea8:	0580006f          	j	80002f00 <_Z14MatrixAdditionv+0x1bc>
        for(int j = 0; j < m; j++){
            int value = 0;
            while (c = getc(), (c  >= '0' && c <= '9')) {
                value = value * 10 + c - '0';
    80002eac:	002c179b          	slliw	a5,s8,0x2
    80002eb0:	018787bb          	addw	a5,a5,s8
    80002eb4:	0017979b          	slliw	a5,a5,0x1
    80002eb8:	00a7853b          	addw	a0,a5,a0
    80002ebc:	fd050c1b          	addiw	s8,a0,-48
            while (c = getc(), (c  >= '0' && c <= '9')) {
    80002ec0:	00003097          	auipc	ra,0x3
    80002ec4:	220080e7          	jalr	544(ra) # 800060e0 <_Z4getcv>
    80002ec8:	fd05079b          	addiw	a5,a0,-48
    80002ecc:	0ff7f793          	andi	a5,a5,255
    80002ed0:	00900713          	li	a4,9
    80002ed4:	fcf77ce3          	bgeu	a4,a5,80002eac <_Z14MatrixAdditionv+0x168>
            }
            matrix[i*m + j] = value;
    80002ed8:	033907bb          	mulw	a5,s2,s3
    80002edc:	009787bb          	addw	a5,a5,s1
    80002ee0:	00279793          	slli	a5,a5,0x2
    80002ee4:	00fa07b3          	add	a5,s4,a5
    80002ee8:	0187a023          	sw	s8,0(a5)
        for(int j = 0; j < m; j++){
    80002eec:	0014849b          	addiw	s1,s1,1
    80002ef0:	0124d663          	bge	s1,s2,80002efc <_Z14MatrixAdditionv+0x1b8>
            int value = 0;
    80002ef4:	00000c13          	li	s8,0
    80002ef8:	fc9ff06f          	j	80002ec0 <_Z14MatrixAdditionv+0x17c>
    for(int i = 0; i < n; i++){
    80002efc:	0019899b          	addiw	s3,s3,1
    80002f00:	0159d663          	bge	s3,s5,80002f0c <_Z14MatrixAdditionv+0x1c8>
        for(int j = 0; j < m; j++){
    80002f04:	00000493          	li	s1,0
    80002f08:	fe9ff06f          	j	80002ef0 <_Z14MatrixAdditionv+0x1ac>
        }
    }

    Thread **threads = (Thread**)mem_alloc(n*sizeof(Thread*));
    80002f0c:	003a9513          	slli	a0,s5,0x3
    80002f10:	00003097          	auipc	ra,0x3
    80002f14:	f54080e7          	jalr	-172(ra) # 80005e64 <_Z9mem_allocm>
    80002f18:	00050c93          	mv	s9,a0

    int val = 0;
    80002f1c:	f8042e23          	sw	zero,-100(s0)

    for(int i = 0; i < n; i++){
    80002f20:	00000c13          	li	s8,0
    80002f24:	0380006f          	j	80002f5c <_Z14MatrixAdditionv+0x218>
            row(row),m(m),val(val),mutex(mutex),doneRows(doneRows){}
    80002f28:	00006797          	auipc	a5,0x6
    80002f2c:	3b878793          	addi	a5,a5,952 # 800092e0 <_ZTV12MatrixThread+0x10>
    80002f30:	00f4b023          	sd	a5,0(s1)
    80002f34:	0334b023          	sd	s3,32(s1)
    80002f38:	0324a423          	sw	s2,40(s1)
    80002f3c:	f9c40793          	addi	a5,s0,-100
    80002f40:	02f4b823          	sd	a5,48(s1)
    80002f44:	0374bc23          	sd	s7,56(s1)
    80002f48:	0564b023          	sd	s6,64(s1)
        threads[i] = new MatrixThread(matrix + i*m, m, &val, mutex, doneRows);
    80002f4c:	003c1793          	slli	a5,s8,0x3
    80002f50:	00fc87b3          	add	a5,s9,a5
    80002f54:	0097b023          	sd	s1,0(a5)
    for(int i = 0; i < n; i++){
    80002f58:	001c0c1b          	addiw	s8,s8,1
    80002f5c:	035c5663          	bge	s8,s5,80002f88 <_Z14MatrixAdditionv+0x244>
        threads[i] = new MatrixThread(matrix + i*m, m, &val, mutex, doneRows);
    80002f60:	04800513          	li	a0,72
    80002f64:	00003097          	auipc	ra,0x3
    80002f68:	258080e7          	jalr	600(ra) # 800061bc <_Znwm>
    80002f6c:	00050493          	mv	s1,a0
    80002f70:	038909bb          	mulw	s3,s2,s8
    80002f74:	00299993          	slli	s3,s3,0x2
    80002f78:	013a09b3          	add	s3,s4,s3
            row(row),m(m),val(val),mutex(mutex),doneRows(doneRows){}
    80002f7c:	00003097          	auipc	ra,0x3
    80002f80:	390080e7          	jalr	912(ra) # 8000630c <_ZN6ThreadC1Ev>
    80002f84:	fa5ff06f          	j	80002f28 <_Z14MatrixAdditionv+0x1e4>
    }
    for(int i = 0; i < n; i++){
    80002f88:	00000493          	li	s1,0
    80002f8c:	0354d063          	bge	s1,s5,80002fac <_Z14MatrixAdditionv+0x268>
        threads[i]->start();
    80002f90:	00349793          	slli	a5,s1,0x3
    80002f94:	00fc87b3          	add	a5,s9,a5
    80002f98:	0007b503          	ld	a0,0(a5)
    80002f9c:	00003097          	auipc	ra,0x3
    80002fa0:	3a8080e7          	jalr	936(ra) # 80006344 <_ZN6Thread5startEv>
    for(int i = 0; i < n; i++){
    80002fa4:	0014849b          	addiw	s1,s1,1
    80002fa8:	fe5ff06f          	j	80002f8c <_Z14MatrixAdditionv+0x248>
    }

    for(int i = 0; i < n; i++){
    80002fac:	00000493          	li	s1,0
    80002fb0:	0154dc63          	bge	s1,s5,80002fc8 <_Z14MatrixAdditionv+0x284>
        doneRows->wait();
    80002fb4:	000b0513          	mv	a0,s6
    80002fb8:	00003097          	auipc	ra,0x3
    80002fbc:	43c080e7          	jalr	1084(ra) # 800063f4 <_ZN9Semaphore4waitEv>
    for(int i = 0; i < n; i++){
    80002fc0:	0014849b          	addiw	s1,s1,1
    80002fc4:	fedff06f          	j	80002fb0 <_Z14MatrixAdditionv+0x26c>
    }

    printString("Sum of all elements in matrix is: ");
    80002fc8:	00006517          	auipc	a0,0x6
    80002fcc:	2c050513          	addi	a0,a0,704 # 80009288 <_ZTV12ConsumerSync+0xa0>
    80002fd0:	00000097          	auipc	ra,0x0
    80002fd4:	20c080e7          	jalr	524(ra) # 800031dc <_Z11printStringPKc>
    printInt(val);
    80002fd8:	00000613          	li	a2,0
    80002fdc:	00a00593          	li	a1,10
    80002fe0:	f9c42503          	lw	a0,-100(s0)
    80002fe4:	00000097          	auipc	ra,0x0
    80002fe8:	3a8080e7          	jalr	936(ra) # 8000338c <_Z8printIntiii>
    printString("\n");
    80002fec:	00006517          	auipc	a0,0x6
    80002ff0:	26450513          	addi	a0,a0,612 # 80009250 <_ZTV12ConsumerSync+0x68>
    80002ff4:	00000097          	auipc	ra,0x0
    80002ff8:	1e8080e7          	jalr	488(ra) # 800031dc <_Z11printStringPKc>
    printString("Matrix addition test finished!\n");
    80002ffc:	00006517          	auipc	a0,0x6
    80003000:	2b450513          	addi	a0,a0,692 # 800092b0 <_ZTV12ConsumerSync+0xc8>
    80003004:	00000097          	auipc	ra,0x0
    80003008:	1d8080e7          	jalr	472(ra) # 800031dc <_Z11printStringPKc>
    8000300c:	06813083          	ld	ra,104(sp)
    80003010:	06013403          	ld	s0,96(sp)
    80003014:	05813483          	ld	s1,88(sp)
    80003018:	05013903          	ld	s2,80(sp)
    8000301c:	04813983          	ld	s3,72(sp)
    80003020:	04013a03          	ld	s4,64(sp)
    80003024:	03813a83          	ld	s5,56(sp)
    80003028:	03013b03          	ld	s6,48(sp)
    8000302c:	02813b83          	ld	s7,40(sp)
    80003030:	02013c03          	ld	s8,32(sp)
    80003034:	01813c83          	ld	s9,24(sp)
    80003038:	07010113          	addi	sp,sp,112
    8000303c:	00008067          	ret
    Semaphore *mutex=new Semaphore(1);
    80003040:	00050493          	mv	s1,a0
    80003044:	000b8513          	mv	a0,s7
    80003048:	00003097          	auipc	ra,0x3
    8000304c:	1c4080e7          	jalr	452(ra) # 8000620c <_ZdlPv>
    80003050:	00048513          	mv	a0,s1
    80003054:	0000a097          	auipc	ra,0xa
    80003058:	d94080e7          	jalr	-620(ra) # 8000cde8 <_Unwind_Resume>
    Semaphore *doneRows=new Semaphore(0);
    8000305c:	00050493          	mv	s1,a0
    80003060:	000b0513          	mv	a0,s6
    80003064:	00003097          	auipc	ra,0x3
    80003068:	1a8080e7          	jalr	424(ra) # 8000620c <_ZdlPv>
    8000306c:	00048513          	mv	a0,s1
    80003070:	0000a097          	auipc	ra,0xa
    80003074:	d78080e7          	jalr	-648(ra) # 8000cde8 <_Unwind_Resume>
        threads[i] = new MatrixThread(matrix + i*m, m, &val, mutex, doneRows);
    80003078:	00050913          	mv	s2,a0
    8000307c:	00048513          	mv	a0,s1
    80003080:	00003097          	auipc	ra,0x3
    80003084:	18c080e7          	jalr	396(ra) # 8000620c <_ZdlPv>
    80003088:	00090513          	mv	a0,s2
    8000308c:	0000a097          	auipc	ra,0xa
    80003090:	d5c080e7          	jalr	-676(ra) # 8000cde8 <_Unwind_Resume>

0000000080003094 <_ZN12MatrixThreadD1Ev>:
class MatrixThread: public Thread{
    80003094:	ff010113          	addi	sp,sp,-16
    80003098:	00113423          	sd	ra,8(sp)
    8000309c:	00813023          	sd	s0,0(sp)
    800030a0:	01010413          	addi	s0,sp,16
    800030a4:	00006797          	auipc	a5,0x6
    800030a8:	23c78793          	addi	a5,a5,572 # 800092e0 <_ZTV12MatrixThread+0x10>
    800030ac:	00f53023          	sd	a5,0(a0)
    800030b0:	00003097          	auipc	ra,0x3
    800030b4:	084080e7          	jalr	132(ra) # 80006134 <_ZN6ThreadD1Ev>
    800030b8:	00813083          	ld	ra,8(sp)
    800030bc:	00013403          	ld	s0,0(sp)
    800030c0:	01010113          	addi	sp,sp,16
    800030c4:	00008067          	ret

00000000800030c8 <_ZN12MatrixThreadD0Ev>:
    800030c8:	fe010113          	addi	sp,sp,-32
    800030cc:	00113c23          	sd	ra,24(sp)
    800030d0:	00813823          	sd	s0,16(sp)
    800030d4:	00913423          	sd	s1,8(sp)
    800030d8:	02010413          	addi	s0,sp,32
    800030dc:	00050493          	mv	s1,a0
    800030e0:	00006797          	auipc	a5,0x6
    800030e4:	20078793          	addi	a5,a5,512 # 800092e0 <_ZTV12MatrixThread+0x10>
    800030e8:	00f53023          	sd	a5,0(a0)
    800030ec:	00003097          	auipc	ra,0x3
    800030f0:	048080e7          	jalr	72(ra) # 80006134 <_ZN6ThreadD1Ev>
    800030f4:	00048513          	mv	a0,s1
    800030f8:	00003097          	auipc	ra,0x3
    800030fc:	114080e7          	jalr	276(ra) # 8000620c <_ZdlPv>
    80003100:	01813083          	ld	ra,24(sp)
    80003104:	01013403          	ld	s0,16(sp)
    80003108:	00813483          	ld	s1,8(sp)
    8000310c:	02010113          	addi	sp,sp,32
    80003110:	00008067          	ret

0000000080003114 <_ZN12MatrixThread3runEv>:
        virtual void run() override{
    80003114:	fe010113          	addi	sp,sp,-32
    80003118:	00113c23          	sd	ra,24(sp)
    8000311c:	00813823          	sd	s0,16(sp)
    80003120:	00913423          	sd	s1,8(sp)
    80003124:	01213023          	sd	s2,0(sp)
    80003128:	02010413          	addi	s0,sp,32
    8000312c:	00050493          	mv	s1,a0
            for(int i=0;i<m;i++){
    80003130:	00000793          	li	a5,0
            int sum=0;
    80003134:	00000913          	li	s2,0
    80003138:	01c0006f          	j	80003154 <_ZN12MatrixThread3runEv+0x40>
                sum+=row[i];
    8000313c:	0204b703          	ld	a4,32(s1)
    80003140:	00279693          	slli	a3,a5,0x2
    80003144:	00d70733          	add	a4,a4,a3
    80003148:	00072703          	lw	a4,0(a4)
    8000314c:	0127093b          	addw	s2,a4,s2
            for(int i=0;i<m;i++){
    80003150:	0017879b          	addiw	a5,a5,1
    80003154:	0284a703          	lw	a4,40(s1)
    80003158:	fee7c2e3          	blt	a5,a4,8000313c <_ZN12MatrixThread3runEv+0x28>
            printString("Sum of row is ");
    8000315c:	00006517          	auipc	a0,0x6
    80003160:	0b450513          	addi	a0,a0,180 # 80009210 <_ZTV12ConsumerSync+0x28>
    80003164:	00000097          	auipc	ra,0x0
    80003168:	078080e7          	jalr	120(ra) # 800031dc <_Z11printStringPKc>
            printInt(sum);
    8000316c:	00000613          	li	a2,0
    80003170:	00a00593          	li	a1,10
    80003174:	00090513          	mv	a0,s2
    80003178:	00000097          	auipc	ra,0x0
    8000317c:	214080e7          	jalr	532(ra) # 8000338c <_Z8printIntiii>
            printString("\n");
    80003180:	00006517          	auipc	a0,0x6
    80003184:	0d050513          	addi	a0,a0,208 # 80009250 <_ZTV12ConsumerSync+0x68>
    80003188:	00000097          	auipc	ra,0x0
    8000318c:	054080e7          	jalr	84(ra) # 800031dc <_Z11printStringPKc>
            mutex->wait();
    80003190:	0384b503          	ld	a0,56(s1)
    80003194:	00003097          	auipc	ra,0x3
    80003198:	260080e7          	jalr	608(ra) # 800063f4 <_ZN9Semaphore4waitEv>
            *val+=sum;
    8000319c:	0304b703          	ld	a4,48(s1)
    800031a0:	00072783          	lw	a5,0(a4)
    800031a4:	0127893b          	addw	s2,a5,s2
    800031a8:	01272023          	sw	s2,0(a4)
            mutex->signal();
    800031ac:	0384b503          	ld	a0,56(s1)
    800031b0:	00003097          	auipc	ra,0x3
    800031b4:	270080e7          	jalr	624(ra) # 80006420 <_ZN9Semaphore6signalEv>
            doneRows->signal();
    800031b8:	0404b503          	ld	a0,64(s1)
    800031bc:	00003097          	auipc	ra,0x3
    800031c0:	264080e7          	jalr	612(ra) # 80006420 <_ZN9Semaphore6signalEv>
        }
    800031c4:	01813083          	ld	ra,24(sp)
    800031c8:	01013403          	ld	s0,16(sp)
    800031cc:	00813483          	ld	s1,8(sp)
    800031d0:	00013903          	ld	s2,0(sp)
    800031d4:	02010113          	addi	sp,sp,32
    800031d8:	00008067          	ret

00000000800031dc <_Z11printStringPKc>:

#define LOCK() while(copy_and_swap(lockPrint, 0, 1)) thread_dispatch()
#define UNLOCK() while(copy_and_swap(lockPrint, 1, 0))

void printString(char const *string)
{
    800031dc:	fe010113          	addi	sp,sp,-32
    800031e0:	00113c23          	sd	ra,24(sp)
    800031e4:	00813823          	sd	s0,16(sp)
    800031e8:	00913423          	sd	s1,8(sp)
    800031ec:	02010413          	addi	s0,sp,32
    800031f0:	00050493          	mv	s1,a0
    800031f4:	00c0006f          	j	80003200 <_Z11printStringPKc+0x24>
    LOCK();
    800031f8:	00003097          	auipc	ra,0x3
    800031fc:	de4080e7          	jalr	-540(ra) # 80005fdc <_Z15thread_dispatchv>
    80003200:	00100613          	li	a2,1
    80003204:	00000593          	li	a1,0
    80003208:	00009517          	auipc	a0,0x9
    8000320c:	a8850513          	addi	a0,a0,-1400 # 8000bc90 <lockPrint>
    80003210:	ffffe097          	auipc	ra,0xffffe
    80003214:	e04080e7          	jalr	-508(ra) # 80001014 <copy_and_swap>
    80003218:	fe0510e3          	bnez	a0,800031f8 <_Z11printStringPKc+0x1c>
    8000321c:	0100006f          	j	8000322c <_Z11printStringPKc+0x50>
    while (*string != '\0')
    {
        putc(*string);
    80003220:	00003097          	auipc	ra,0x3
    80003224:	eec080e7          	jalr	-276(ra) # 8000610c <_Z4putcc>
        string++;
    80003228:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    8000322c:	0004c503          	lbu	a0,0(s1)
    80003230:	fe0518e3          	bnez	a0,80003220 <_Z11printStringPKc+0x44>
    }
    UNLOCK();
    80003234:	00000613          	li	a2,0
    80003238:	00100593          	li	a1,1
    8000323c:	00009517          	auipc	a0,0x9
    80003240:	a5450513          	addi	a0,a0,-1452 # 8000bc90 <lockPrint>
    80003244:	ffffe097          	auipc	ra,0xffffe
    80003248:	dd0080e7          	jalr	-560(ra) # 80001014 <copy_and_swap>
    8000324c:	fe0514e3          	bnez	a0,80003234 <_Z11printStringPKc+0x58>
}
    80003250:	01813083          	ld	ra,24(sp)
    80003254:	01013403          	ld	s0,16(sp)
    80003258:	00813483          	ld	s1,8(sp)
    8000325c:	02010113          	addi	sp,sp,32
    80003260:	00008067          	ret

0000000080003264 <_Z9getStringPci>:

char* getString(char *buf, int max) {
    80003264:	fd010113          	addi	sp,sp,-48
    80003268:	02113423          	sd	ra,40(sp)
    8000326c:	02813023          	sd	s0,32(sp)
    80003270:	00913c23          	sd	s1,24(sp)
    80003274:	01213823          	sd	s2,16(sp)
    80003278:	01313423          	sd	s3,8(sp)
    8000327c:	01413023          	sd	s4,0(sp)
    80003280:	03010413          	addi	s0,sp,48
    80003284:	00050993          	mv	s3,a0
    80003288:	00058a13          	mv	s4,a1
    LOCK();
    8000328c:	00100613          	li	a2,1
    80003290:	00000593          	li	a1,0
    80003294:	00009517          	auipc	a0,0x9
    80003298:	9fc50513          	addi	a0,a0,-1540 # 8000bc90 <lockPrint>
    8000329c:	ffffe097          	auipc	ra,0xffffe
    800032a0:	d78080e7          	jalr	-648(ra) # 80001014 <copy_and_swap>
    800032a4:	00050863          	beqz	a0,800032b4 <_Z9getStringPci+0x50>
    800032a8:	00003097          	auipc	ra,0x3
    800032ac:	d34080e7          	jalr	-716(ra) # 80005fdc <_Z15thread_dispatchv>
    800032b0:	fddff06f          	j	8000328c <_Z9getStringPci+0x28>
    int i, cc;
    char c;

    for(i=0; i+1 < max; ){
    800032b4:	00000913          	li	s2,0
    800032b8:	00090493          	mv	s1,s2
    800032bc:	0019091b          	addiw	s2,s2,1
    800032c0:	03495a63          	bge	s2,s4,800032f4 <_Z9getStringPci+0x90>
        cc = getc();
    800032c4:	00003097          	auipc	ra,0x3
    800032c8:	e1c080e7          	jalr	-484(ra) # 800060e0 <_Z4getcv>
        if(cc < 1)
    800032cc:	02050463          	beqz	a0,800032f4 <_Z9getStringPci+0x90>
            break;
        c = cc;
        buf[i++] = c;
    800032d0:	009984b3          	add	s1,s3,s1
    800032d4:	00a48023          	sb	a0,0(s1)
        if(c == '\n' || c == '\r')
    800032d8:	00a00793          	li	a5,10
    800032dc:	00f50a63          	beq	a0,a5,800032f0 <_Z9getStringPci+0x8c>
    800032e0:	00d00793          	li	a5,13
    800032e4:	fcf51ae3          	bne	a0,a5,800032b8 <_Z9getStringPci+0x54>
        buf[i++] = c;
    800032e8:	00090493          	mv	s1,s2
    800032ec:	0080006f          	j	800032f4 <_Z9getStringPci+0x90>
    800032f0:	00090493          	mv	s1,s2
            break;
    }
    buf[i] = '\0';
    800032f4:	009984b3          	add	s1,s3,s1
    800032f8:	00048023          	sb	zero,0(s1)

    UNLOCK();
    800032fc:	00000613          	li	a2,0
    80003300:	00100593          	li	a1,1
    80003304:	00009517          	auipc	a0,0x9
    80003308:	98c50513          	addi	a0,a0,-1652 # 8000bc90 <lockPrint>
    8000330c:	ffffe097          	auipc	ra,0xffffe
    80003310:	d08080e7          	jalr	-760(ra) # 80001014 <copy_and_swap>
    80003314:	fe0514e3          	bnez	a0,800032fc <_Z9getStringPci+0x98>
    return buf;
}
    80003318:	00098513          	mv	a0,s3
    8000331c:	02813083          	ld	ra,40(sp)
    80003320:	02013403          	ld	s0,32(sp)
    80003324:	01813483          	ld	s1,24(sp)
    80003328:	01013903          	ld	s2,16(sp)
    8000332c:	00813983          	ld	s3,8(sp)
    80003330:	00013a03          	ld	s4,0(sp)
    80003334:	03010113          	addi	sp,sp,48
    80003338:	00008067          	ret

000000008000333c <_Z11stringToIntPKc>:

int stringToInt(const char *s) {
    8000333c:	ff010113          	addi	sp,sp,-16
    80003340:	00813423          	sd	s0,8(sp)
    80003344:	01010413          	addi	s0,sp,16
    80003348:	00050693          	mv	a3,a0
    int n;

    n = 0;
    8000334c:	00000513          	li	a0,0
    80003350:	01c0006f          	j	8000336c <_Z11stringToIntPKc+0x30>
    while ('0' <= *s && *s <= '9')
        n = n * 10 + *s++ - '0';
    80003354:	0025179b          	slliw	a5,a0,0x2
    80003358:	00a787bb          	addw	a5,a5,a0
    8000335c:	0017979b          	slliw	a5,a5,0x1
    80003360:	00168693          	addi	a3,a3,1
    80003364:	00c787bb          	addw	a5,a5,a2
    80003368:	fd07851b          	addiw	a0,a5,-48
    while ('0' <= *s && *s <= '9')
    8000336c:	0006c603          	lbu	a2,0(a3)
    80003370:	fd06071b          	addiw	a4,a2,-48
    80003374:	0ff77713          	andi	a4,a4,255
    80003378:	00900793          	li	a5,9
    8000337c:	fce7fce3          	bgeu	a5,a4,80003354 <_Z11stringToIntPKc+0x18>
    return n;
}
    80003380:	00813403          	ld	s0,8(sp)
    80003384:	01010113          	addi	sp,sp,16
    80003388:	00008067          	ret

000000008000338c <_Z8printIntiii>:

char digits[] = "0123456789ABCDEF";

void printInt(int xx, int base, int sgn)
{
    8000338c:	fc010113          	addi	sp,sp,-64
    80003390:	02113c23          	sd	ra,56(sp)
    80003394:	02813823          	sd	s0,48(sp)
    80003398:	02913423          	sd	s1,40(sp)
    8000339c:	03213023          	sd	s2,32(sp)
    800033a0:	01313c23          	sd	s3,24(sp)
    800033a4:	04010413          	addi	s0,sp,64
    800033a8:	00050493          	mv	s1,a0
    800033ac:	00058913          	mv	s2,a1
    800033b0:	00060993          	mv	s3,a2
    800033b4:	00c0006f          	j	800033c0 <_Z8printIntiii+0x34>
    LOCK();
    800033b8:	00003097          	auipc	ra,0x3
    800033bc:	c24080e7          	jalr	-988(ra) # 80005fdc <_Z15thread_dispatchv>
    800033c0:	00100613          	li	a2,1
    800033c4:	00000593          	li	a1,0
    800033c8:	00009517          	auipc	a0,0x9
    800033cc:	8c850513          	addi	a0,a0,-1848 # 8000bc90 <lockPrint>
    800033d0:	ffffe097          	auipc	ra,0xffffe
    800033d4:	c44080e7          	jalr	-956(ra) # 80001014 <copy_and_swap>
    800033d8:	fe0510e3          	bnez	a0,800033b8 <_Z8printIntiii+0x2c>
    char buf[16];
    int i, neg;
    uint x;

    neg = 0;
    if(sgn && xx < 0){
    800033dc:	00098463          	beqz	s3,800033e4 <_Z8printIntiii+0x58>
    800033e0:	0604c663          	bltz	s1,8000344c <_Z8printIntiii+0xc0>
        neg = 1;
        x = -xx;
    } else {
        x = xx;
    800033e4:	0004851b          	sext.w	a0,s1
    neg = 0;
    800033e8:	00000593          	li	a1,0
    }

    i = 0;
    800033ec:	00000493          	li	s1,0
    do{
        buf[i++] = digits[x % base];
    800033f0:	0009079b          	sext.w	a5,s2
    800033f4:	0325773b          	remuw	a4,a0,s2
    800033f8:	00048613          	mv	a2,s1
    800033fc:	0014849b          	addiw	s1,s1,1
    80003400:	02071693          	slli	a3,a4,0x20
    80003404:	0206d693          	srli	a3,a3,0x20
    80003408:	00008717          	auipc	a4,0x8
    8000340c:	41870713          	addi	a4,a4,1048 # 8000b820 <digits>
    80003410:	00d70733          	add	a4,a4,a3
    80003414:	00074683          	lbu	a3,0(a4)
    80003418:	fd040713          	addi	a4,s0,-48
    8000341c:	00c70733          	add	a4,a4,a2
    80003420:	fed70823          	sb	a3,-16(a4)
    }while((x /= base) != 0);
    80003424:	0005071b          	sext.w	a4,a0
    80003428:	0325553b          	divuw	a0,a0,s2
    8000342c:	fcf772e3          	bgeu	a4,a5,800033f0 <_Z8printIntiii+0x64>
    if(neg)
    80003430:	02058e63          	beqz	a1,8000346c <_Z8printIntiii+0xe0>
        buf[i++] = '-';
    80003434:	fd040793          	addi	a5,s0,-48
    80003438:	009784b3          	add	s1,a5,s1
    8000343c:	02d00793          	li	a5,45
    80003440:	fef48823          	sb	a5,-16(s1)
    80003444:	0026049b          	addiw	s1,a2,2
    80003448:	0240006f          	j	8000346c <_Z8printIntiii+0xe0>
        x = -xx;
    8000344c:	4090053b          	negw	a0,s1
        neg = 1;
    80003450:	00100593          	li	a1,1
        x = -xx;
    80003454:	f99ff06f          	j	800033ec <_Z8printIntiii+0x60>

    while(--i >= 0)
        putc(buf[i]);
    80003458:	fd040793          	addi	a5,s0,-48
    8000345c:	009787b3          	add	a5,a5,s1
    80003460:	ff07c503          	lbu	a0,-16(a5)
    80003464:	00003097          	auipc	ra,0x3
    80003468:	ca8080e7          	jalr	-856(ra) # 8000610c <_Z4putcc>
    while(--i >= 0)
    8000346c:	fff4849b          	addiw	s1,s1,-1
    80003470:	fe04d4e3          	bgez	s1,80003458 <_Z8printIntiii+0xcc>

    UNLOCK();
    80003474:	00000613          	li	a2,0
    80003478:	00100593          	li	a1,1
    8000347c:	00009517          	auipc	a0,0x9
    80003480:	81450513          	addi	a0,a0,-2028 # 8000bc90 <lockPrint>
    80003484:	ffffe097          	auipc	ra,0xffffe
    80003488:	b90080e7          	jalr	-1136(ra) # 80001014 <copy_and_swap>
    8000348c:	fe0514e3          	bnez	a0,80003474 <_Z8printIntiii+0xe8>
    80003490:	03813083          	ld	ra,56(sp)
    80003494:	03013403          	ld	s0,48(sp)
    80003498:	02813483          	ld	s1,40(sp)
    8000349c:	02013903          	ld	s2,32(sp)
    800034a0:	01813983          	ld	s3,24(sp)
    800034a4:	04010113          	addi	sp,sp,64
    800034a8:	00008067          	ret

00000000800034ac <_Z13resource_testv>:
    }

private:
    Resource* r;
};
void resource_test(){
    800034ac:	fe010113          	addi	sp,sp,-32
    800034b0:	00113c23          	sd	ra,24(sp)
    800034b4:	00813823          	sd	s0,16(sp)
    800034b8:	00913423          	sd	s1,8(sp)
    800034bc:	01213023          	sd	s2,0(sp)
    800034c0:	02010413          	addi	s0,sp,32
     Resource* r = new Resource(10);
    800034c4:	02000513          	li	a0,32
    800034c8:	00003097          	auipc	ra,0x3
    800034cc:	cf4080e7          	jalr	-780(ra) # 800061bc <_Znwm>
    800034d0:	00050913          	mv	s2,a0
    800034d4:	00a00593          	li	a1,10
    800034d8:	00003097          	auipc	ra,0x3
    800034dc:	fc4080e7          	jalr	-60(ra) # 8000649c <_ZN8ResourceC1Ei>
    Thread* a = new ThreadA(r);
    800034e0:	02800513          	li	a0,40
    800034e4:	00003097          	auipc	ra,0x3
    800034e8:	cd8080e7          	jalr	-808(ra) # 800061bc <_Znwm>
    800034ec:	00050493          	mv	s1,a0
    ThreadA(Resource* r) : r(r) {}
    800034f0:	00003097          	auipc	ra,0x3
    800034f4:	e1c080e7          	jalr	-484(ra) # 8000630c <_ZN6ThreadC1Ev>
    800034f8:	00006797          	auipc	a5,0x6
    800034fc:	f6078793          	addi	a5,a5,-160 # 80009458 <_ZTV7ThreadA+0x10>
    80003500:	00f4b023          	sd	a5,0(s1)
    80003504:	0324b023          	sd	s2,32(s1)

    a->start();
    80003508:	00048513          	mv	a0,s1
    8000350c:	00003097          	auipc	ra,0x3
    80003510:	e38080e7          	jalr	-456(ra) # 80006344 <_ZN6Thread5startEv>
    80003514:	00c0006f          	j	80003520 <_Z13resource_testv+0x74>

    while (!finishedB || !finishedC) {
        thread_dispatch();
    80003518:	00003097          	auipc	ra,0x3
    8000351c:	ac4080e7          	jalr	-1340(ra) # 80005fdc <_Z15thread_dispatchv>
    while (!finishedB || !finishedC) {
    80003520:	00008797          	auipc	a5,0x8
    80003524:	7797c783          	lbu	a5,1913(a5) # 8000bc99 <_ZL9finishedB>
    80003528:	fe0788e3          	beqz	a5,80003518 <_Z13resource_testv+0x6c>
    8000352c:	00008797          	auipc	a5,0x8
    80003530:	76c7c783          	lbu	a5,1900(a5) # 8000bc98 <_ZL9finishedC>
    80003534:	fe0782e3          	beqz	a5,80003518 <_Z13resource_testv+0x6c>
    }

    printString("Test finished");
    80003538:	00006517          	auipc	a0,0x6
    8000353c:	eb050513          	addi	a0,a0,-336 # 800093e8 <_ZTV12MatrixThread+0x118>
    80003540:	00000097          	auipc	ra,0x0
    80003544:	c9c080e7          	jalr	-868(ra) # 800031dc <_Z11printStringPKc>
    80003548:	01813083          	ld	ra,24(sp)
    8000354c:	01013403          	ld	s0,16(sp)
    80003550:	00813483          	ld	s1,8(sp)
    80003554:	00013903          	ld	s2,0(sp)
    80003558:	02010113          	addi	sp,sp,32
    8000355c:	00008067          	ret
     Resource* r = new Resource(10);
    80003560:	00050493          	mv	s1,a0
    80003564:	00090513          	mv	a0,s2
    80003568:	00003097          	auipc	ra,0x3
    8000356c:	ca4080e7          	jalr	-860(ra) # 8000620c <_ZdlPv>
    80003570:	00048513          	mv	a0,s1
    80003574:	0000a097          	auipc	ra,0xa
    80003578:	874080e7          	jalr	-1932(ra) # 8000cde8 <_Unwind_Resume>
    Thread* a = new ThreadA(r);
    8000357c:	00050913          	mv	s2,a0
    80003580:	00048513          	mv	a0,s1
    80003584:	00003097          	auipc	ra,0x3
    80003588:	c88080e7          	jalr	-888(ra) # 8000620c <_ZdlPv>
    8000358c:	00090513          	mv	a0,s2
    80003590:	0000a097          	auipc	ra,0xa
    80003594:	858080e7          	jalr	-1960(ra) # 8000cde8 <_Unwind_Resume>

0000000080003598 <_ZN7ThreadAD1Ev>:
class ThreadA : public Thread {
    80003598:	ff010113          	addi	sp,sp,-16
    8000359c:	00113423          	sd	ra,8(sp)
    800035a0:	00813023          	sd	s0,0(sp)
    800035a4:	01010413          	addi	s0,sp,16
    800035a8:	00006797          	auipc	a5,0x6
    800035ac:	eb078793          	addi	a5,a5,-336 # 80009458 <_ZTV7ThreadA+0x10>
    800035b0:	00f53023          	sd	a5,0(a0)
    800035b4:	00003097          	auipc	ra,0x3
    800035b8:	b80080e7          	jalr	-1152(ra) # 80006134 <_ZN6ThreadD1Ev>
    800035bc:	00813083          	ld	ra,8(sp)
    800035c0:	00013403          	ld	s0,0(sp)
    800035c4:	01010113          	addi	sp,sp,16
    800035c8:	00008067          	ret

00000000800035cc <_ZN7ThreadAD0Ev>:
    800035cc:	fe010113          	addi	sp,sp,-32
    800035d0:	00113c23          	sd	ra,24(sp)
    800035d4:	00813823          	sd	s0,16(sp)
    800035d8:	00913423          	sd	s1,8(sp)
    800035dc:	02010413          	addi	s0,sp,32
    800035e0:	00050493          	mv	s1,a0
    800035e4:	00006797          	auipc	a5,0x6
    800035e8:	e7478793          	addi	a5,a5,-396 # 80009458 <_ZTV7ThreadA+0x10>
    800035ec:	00f53023          	sd	a5,0(a0)
    800035f0:	00003097          	auipc	ra,0x3
    800035f4:	b44080e7          	jalr	-1212(ra) # 80006134 <_ZN6ThreadD1Ev>
    800035f8:	00048513          	mv	a0,s1
    800035fc:	00003097          	auipc	ra,0x3
    80003600:	c10080e7          	jalr	-1008(ra) # 8000620c <_ZdlPv>
    80003604:	01813083          	ld	ra,24(sp)
    80003608:	01013403          	ld	s0,16(sp)
    8000360c:	00813483          	ld	s1,8(sp)
    80003610:	02010113          	addi	sp,sp,32
    80003614:	00008067          	ret

0000000080003618 <_ZN7ThreadBD1Ev>:
class ThreadB : public Thread {
    80003618:	ff010113          	addi	sp,sp,-16
    8000361c:	00113423          	sd	ra,8(sp)
    80003620:	00813023          	sd	s0,0(sp)
    80003624:	01010413          	addi	s0,sp,16
    80003628:	00006797          	auipc	a5,0x6
    8000362c:	de078793          	addi	a5,a5,-544 # 80009408 <_ZTV7ThreadB+0x10>
    80003630:	00f53023          	sd	a5,0(a0)
    80003634:	00003097          	auipc	ra,0x3
    80003638:	b00080e7          	jalr	-1280(ra) # 80006134 <_ZN6ThreadD1Ev>
    8000363c:	00813083          	ld	ra,8(sp)
    80003640:	00013403          	ld	s0,0(sp)
    80003644:	01010113          	addi	sp,sp,16
    80003648:	00008067          	ret

000000008000364c <_ZN7ThreadBD0Ev>:
    8000364c:	fe010113          	addi	sp,sp,-32
    80003650:	00113c23          	sd	ra,24(sp)
    80003654:	00813823          	sd	s0,16(sp)
    80003658:	00913423          	sd	s1,8(sp)
    8000365c:	02010413          	addi	s0,sp,32
    80003660:	00050493          	mv	s1,a0
    80003664:	00006797          	auipc	a5,0x6
    80003668:	da478793          	addi	a5,a5,-604 # 80009408 <_ZTV7ThreadB+0x10>
    8000366c:	00f53023          	sd	a5,0(a0)
    80003670:	00003097          	auipc	ra,0x3
    80003674:	ac4080e7          	jalr	-1340(ra) # 80006134 <_ZN6ThreadD1Ev>
    80003678:	00048513          	mv	a0,s1
    8000367c:	00003097          	auipc	ra,0x3
    80003680:	b90080e7          	jalr	-1136(ra) # 8000620c <_ZdlPv>
    80003684:	01813083          	ld	ra,24(sp)
    80003688:	01013403          	ld	s0,16(sp)
    8000368c:	00813483          	ld	s1,8(sp)
    80003690:	02010113          	addi	sp,sp,32
    80003694:	00008067          	ret

0000000080003698 <_ZN7ThreadCD1Ev>:
class ThreadC : public Thread {
    80003698:	ff010113          	addi	sp,sp,-16
    8000369c:	00113423          	sd	ra,8(sp)
    800036a0:	00813023          	sd	s0,0(sp)
    800036a4:	01010413          	addi	s0,sp,16
    800036a8:	00006797          	auipc	a5,0x6
    800036ac:	d8878793          	addi	a5,a5,-632 # 80009430 <_ZTV7ThreadC+0x10>
    800036b0:	00f53023          	sd	a5,0(a0)
    800036b4:	00003097          	auipc	ra,0x3
    800036b8:	a80080e7          	jalr	-1408(ra) # 80006134 <_ZN6ThreadD1Ev>
    800036bc:	00813083          	ld	ra,8(sp)
    800036c0:	00013403          	ld	s0,0(sp)
    800036c4:	01010113          	addi	sp,sp,16
    800036c8:	00008067          	ret

00000000800036cc <_ZN7ThreadCD0Ev>:
    800036cc:	fe010113          	addi	sp,sp,-32
    800036d0:	00113c23          	sd	ra,24(sp)
    800036d4:	00813823          	sd	s0,16(sp)
    800036d8:	00913423          	sd	s1,8(sp)
    800036dc:	02010413          	addi	s0,sp,32
    800036e0:	00050493          	mv	s1,a0
    800036e4:	00006797          	auipc	a5,0x6
    800036e8:	d4c78793          	addi	a5,a5,-692 # 80009430 <_ZTV7ThreadC+0x10>
    800036ec:	00f53023          	sd	a5,0(a0)
    800036f0:	00003097          	auipc	ra,0x3
    800036f4:	a44080e7          	jalr	-1468(ra) # 80006134 <_ZN6ThreadD1Ev>
    800036f8:	00048513          	mv	a0,s1
    800036fc:	00003097          	auipc	ra,0x3
    80003700:	b10080e7          	jalr	-1264(ra) # 8000620c <_ZdlPv>
    80003704:	01813083          	ld	ra,24(sp)
    80003708:	01013403          	ld	s0,16(sp)
    8000370c:	00813483          	ld	s1,8(sp)
    80003710:	02010113          	addi	sp,sp,32
    80003714:	00008067          	ret

0000000080003718 <_ZN7ThreadB3runEv>:
    void run() override {
    80003718:	fe010113          	addi	sp,sp,-32
    8000371c:	00113c23          	sd	ra,24(sp)
    80003720:	00813823          	sd	s0,16(sp)
    80003724:	00913423          	sd	s1,8(sp)
    80003728:	01213023          	sd	s2,0(sp)
    8000372c:	02010413          	addi	s0,sp,32
    80003730:	00050913          	mv	s2,a0
        for (int i = 0; i < 2; i++) {
    80003734:	00000493          	li	s1,0
    80003738:	0580006f          	j	80003790 <_ZN7ThreadB3runEv+0x78>
            r->take(3);
    8000373c:	00300593          	li	a1,3
    80003740:	02093503          	ld	a0,32(s2)
    80003744:	00003097          	auipc	ra,0x3
    80003748:	e08080e7          	jalr	-504(ra) # 8000654c <_ZN8Resource4takeEi>
            printString("B je uzela 3 resursa\n");
    8000374c:	00006517          	auipc	a0,0x6
    80003750:	bac50513          	addi	a0,a0,-1108 # 800092f8 <_ZTV12MatrixThread+0x28>
    80003754:	00000097          	auipc	ra,0x0
    80003758:	a88080e7          	jalr	-1400(ra) # 800031dc <_Z11printStringPKc>
            thread_dispatch();
    8000375c:	00003097          	auipc	ra,0x3
    80003760:	880080e7          	jalr	-1920(ra) # 80005fdc <_Z15thread_dispatchv>
            r->give_back(3);
    80003764:	00300593          	li	a1,3
    80003768:	02093503          	ld	a0,32(s2)
    8000376c:	00003097          	auipc	ra,0x3
    80003770:	e74080e7          	jalr	-396(ra) # 800065e0 <_ZN8Resource9give_backEi>
            printString("B je vratila 3 resursa\n");
    80003774:	00006517          	auipc	a0,0x6
    80003778:	b9c50513          	addi	a0,a0,-1124 # 80009310 <_ZTV12MatrixThread+0x40>
    8000377c:	00000097          	auipc	ra,0x0
    80003780:	a60080e7          	jalr	-1440(ra) # 800031dc <_Z11printStringPKc>
            thread_dispatch();
    80003784:	00003097          	auipc	ra,0x3
    80003788:	858080e7          	jalr	-1960(ra) # 80005fdc <_Z15thread_dispatchv>
        for (int i = 0; i < 2; i++) {
    8000378c:	0014849b          	addiw	s1,s1,1
    80003790:	00100793          	li	a5,1
    80003794:	fa97d4e3          	bge	a5,s1,8000373c <_ZN7ThreadB3runEv+0x24>
        finishedB = true;
    80003798:	00100793          	li	a5,1
    8000379c:	00008717          	auipc	a4,0x8
    800037a0:	4ef70ea3          	sb	a5,1277(a4) # 8000bc99 <_ZL9finishedB>
    }
    800037a4:	01813083          	ld	ra,24(sp)
    800037a8:	01013403          	ld	s0,16(sp)
    800037ac:	00813483          	ld	s1,8(sp)
    800037b0:	00013903          	ld	s2,0(sp)
    800037b4:	02010113          	addi	sp,sp,32
    800037b8:	00008067          	ret

00000000800037bc <_ZN7ThreadC3runEv>:
    void run() override {
    800037bc:	fe010113          	addi	sp,sp,-32
    800037c0:	00113c23          	sd	ra,24(sp)
    800037c4:	00813823          	sd	s0,16(sp)
    800037c8:	00913423          	sd	s1,8(sp)
    800037cc:	01213023          	sd	s2,0(sp)
    800037d0:	02010413          	addi	s0,sp,32
    800037d4:	00050913          	mv	s2,a0
        for (int i = 0; i < 2; i++) {
    800037d8:	00000493          	li	s1,0
    800037dc:	0580006f          	j	80003834 <_ZN7ThreadC3runEv+0x78>
            r->take(2);
    800037e0:	00200593          	li	a1,2
    800037e4:	02093503          	ld	a0,32(s2)
    800037e8:	00003097          	auipc	ra,0x3
    800037ec:	d64080e7          	jalr	-668(ra) # 8000654c <_ZN8Resource4takeEi>
            printString("C je uzela 2 resursa\n");
    800037f0:	00006517          	auipc	a0,0x6
    800037f4:	b3850513          	addi	a0,a0,-1224 # 80009328 <_ZTV12MatrixThread+0x58>
    800037f8:	00000097          	auipc	ra,0x0
    800037fc:	9e4080e7          	jalr	-1564(ra) # 800031dc <_Z11printStringPKc>
            thread_dispatch();
    80003800:	00002097          	auipc	ra,0x2
    80003804:	7dc080e7          	jalr	2012(ra) # 80005fdc <_Z15thread_dispatchv>
            r->give_back(2);
    80003808:	00200593          	li	a1,2
    8000380c:	02093503          	ld	a0,32(s2)
    80003810:	00003097          	auipc	ra,0x3
    80003814:	dd0080e7          	jalr	-560(ra) # 800065e0 <_ZN8Resource9give_backEi>
            printString("C je vratila 2 resursa\n");
    80003818:	00006517          	auipc	a0,0x6
    8000381c:	b2850513          	addi	a0,a0,-1240 # 80009340 <_ZTV12MatrixThread+0x70>
    80003820:	00000097          	auipc	ra,0x0
    80003824:	9bc080e7          	jalr	-1604(ra) # 800031dc <_Z11printStringPKc>
            thread_dispatch();
    80003828:	00002097          	auipc	ra,0x2
    8000382c:	7b4080e7          	jalr	1972(ra) # 80005fdc <_Z15thread_dispatchv>
        for (int i = 0; i < 2; i++) {
    80003830:	0014849b          	addiw	s1,s1,1
    80003834:	00100793          	li	a5,1
    80003838:	fa97d4e3          	bge	a5,s1,800037e0 <_ZN7ThreadC3runEv+0x24>
        finishedC = true;
    8000383c:	00100793          	li	a5,1
    80003840:	00008717          	auipc	a4,0x8
    80003844:	44f70c23          	sb	a5,1112(a4) # 8000bc98 <_ZL9finishedC>
    }
    80003848:	01813083          	ld	ra,24(sp)
    8000384c:	01013403          	ld	s0,16(sp)
    80003850:	00813483          	ld	s1,8(sp)
    80003854:	00013903          	ld	s2,0(sp)
    80003858:	02010113          	addi	sp,sp,32
    8000385c:	00008067          	ret

0000000080003860 <_ZN7ThreadA3runEv>:
    void run() override {
    80003860:	fd010113          	addi	sp,sp,-48
    80003864:	02113423          	sd	ra,40(sp)
    80003868:	02813023          	sd	s0,32(sp)
    8000386c:	00913c23          	sd	s1,24(sp)
    80003870:	01213823          	sd	s2,16(sp)
    80003874:	01313423          	sd	s3,8(sp)
    80003878:	01413023          	sd	s4,0(sp)
    8000387c:	03010413          	addi	s0,sp,48
    80003880:	00050493          	mv	s1,a0
        printString("A uzima 6 resursa...\n");
    80003884:	00006517          	auipc	a0,0x6
    80003888:	ad450513          	addi	a0,a0,-1324 # 80009358 <_ZTV12MatrixThread+0x88>
    8000388c:	00000097          	auipc	ra,0x0
    80003890:	950080e7          	jalr	-1712(ra) # 800031dc <_Z11printStringPKc>
        r->take(6);
    80003894:	00600593          	li	a1,6
    80003898:	0204b503          	ld	a0,32(s1)
    8000389c:	00003097          	auipc	ra,0x3
    800038a0:	cb0080e7          	jalr	-848(ra) # 8000654c <_ZN8Resource4takeEi>
        printString("A je uzela 6 resursa\n");
    800038a4:	00006517          	auipc	a0,0x6
    800038a8:	acc50513          	addi	a0,a0,-1332 # 80009370 <_ZTV12MatrixThread+0xa0>
    800038ac:	00000097          	auipc	ra,0x0
    800038b0:	930080e7          	jalr	-1744(ra) # 800031dc <_Z11printStringPKc>
        Thread* b = new ThreadB(r);
    800038b4:	02800513          	li	a0,40
    800038b8:	00003097          	auipc	ra,0x3
    800038bc:	904080e7          	jalr	-1788(ra) # 800061bc <_Znwm>
    800038c0:	00050993          	mv	s3,a0
    800038c4:	0204b903          	ld	s2,32(s1)
    ThreadB(Resource* r) : r(r) {}
    800038c8:	00003097          	auipc	ra,0x3
    800038cc:	a44080e7          	jalr	-1468(ra) # 8000630c <_ZN6ThreadC1Ev>
    800038d0:	00006797          	auipc	a5,0x6
    800038d4:	b3878793          	addi	a5,a5,-1224 # 80009408 <_ZTV7ThreadB+0x10>
    800038d8:	00f9b023          	sd	a5,0(s3)
    800038dc:	0329b023          	sd	s2,32(s3)
        Thread* c = new ThreadC(r);
    800038e0:	02800513          	li	a0,40
    800038e4:	00003097          	auipc	ra,0x3
    800038e8:	8d8080e7          	jalr	-1832(ra) # 800061bc <_Znwm>
    800038ec:	00050913          	mv	s2,a0
    800038f0:	0204ba03          	ld	s4,32(s1)
    ThreadC(Resource* r) : r(r) {}
    800038f4:	00003097          	auipc	ra,0x3
    800038f8:	a18080e7          	jalr	-1512(ra) # 8000630c <_ZN6ThreadC1Ev>
    800038fc:	00006797          	auipc	a5,0x6
    80003900:	b3478793          	addi	a5,a5,-1228 # 80009430 <_ZTV7ThreadC+0x10>
    80003904:	00f93023          	sd	a5,0(s2)
    80003908:	03493023          	sd	s4,32(s2)
        b->start();
    8000390c:	00098513          	mv	a0,s3
    80003910:	00003097          	auipc	ra,0x3
    80003914:	a34080e7          	jalr	-1484(ra) # 80006344 <_ZN6Thread5startEv>
        c->start();
    80003918:	00090513          	mv	a0,s2
    8000391c:	00003097          	auipc	ra,0x3
    80003920:	a28080e7          	jalr	-1496(ra) # 80006344 <_ZN6Thread5startEv>
    80003924:	00c0006f          	j	80003930 <_ZN7ThreadA3runEv+0xd0>
        while (!finishedB) thread_dispatch();
    80003928:	00002097          	auipc	ra,0x2
    8000392c:	6b4080e7          	jalr	1716(ra) # 80005fdc <_Z15thread_dispatchv>
    80003930:	00008797          	auipc	a5,0x8
    80003934:	3697c783          	lbu	a5,873(a5) # 8000bc99 <_ZL9finishedB>
    80003938:	fe0788e3          	beqz	a5,80003928 <_ZN7ThreadA3runEv+0xc8>
        printString("A vraca 2 resursa (B zavrsila)\n");
    8000393c:	00006517          	auipc	a0,0x6
    80003940:	a4c50513          	addi	a0,a0,-1460 # 80009388 <_ZTV12MatrixThread+0xb8>
    80003944:	00000097          	auipc	ra,0x0
    80003948:	898080e7          	jalr	-1896(ra) # 800031dc <_Z11printStringPKc>
        r->give_back(2);
    8000394c:	00200593          	li	a1,2
    80003950:	0204b503          	ld	a0,32(s1)
    80003954:	00003097          	auipc	ra,0x3
    80003958:	c8c080e7          	jalr	-884(ra) # 800065e0 <_ZN8Resource9give_backEi>
    8000395c:	00c0006f          	j	80003968 <_ZN7ThreadA3runEv+0x108>
        while (!finishedC) thread_dispatch();
    80003960:	00002097          	auipc	ra,0x2
    80003964:	67c080e7          	jalr	1660(ra) # 80005fdc <_Z15thread_dispatchv>
    80003968:	00008797          	auipc	a5,0x8
    8000396c:	3307c783          	lbu	a5,816(a5) # 8000bc98 <_ZL9finishedC>
    80003970:	fe0788e3          	beqz	a5,80003960 <_ZN7ThreadA3runEv+0x100>
        printString("A vraca preostala 4 resursa (C zavrsila)\n");
    80003974:	00006517          	auipc	a0,0x6
    80003978:	a3450513          	addi	a0,a0,-1484 # 800093a8 <_ZTV12MatrixThread+0xd8>
    8000397c:	00000097          	auipc	ra,0x0
    80003980:	860080e7          	jalr	-1952(ra) # 800031dc <_Z11printStringPKc>
        r->give_back(4);
    80003984:	00400593          	li	a1,4
    80003988:	0204b503          	ld	a0,32(s1)
    8000398c:	00003097          	auipc	ra,0x3
    80003990:	c54080e7          	jalr	-940(ra) # 800065e0 <_ZN8Resource9give_backEi>
        printString("A zavrsila\n");
    80003994:	00006517          	auipc	a0,0x6
    80003998:	a4450513          	addi	a0,a0,-1468 # 800093d8 <_ZTV12MatrixThread+0x108>
    8000399c:	00000097          	auipc	ra,0x0
    800039a0:	840080e7          	jalr	-1984(ra) # 800031dc <_Z11printStringPKc>
    }
    800039a4:	02813083          	ld	ra,40(sp)
    800039a8:	02013403          	ld	s0,32(sp)
    800039ac:	01813483          	ld	s1,24(sp)
    800039b0:	01013903          	ld	s2,16(sp)
    800039b4:	00813983          	ld	s3,8(sp)
    800039b8:	00013a03          	ld	s4,0(sp)
    800039bc:	03010113          	addi	sp,sp,48
    800039c0:	00008067          	ret
        Thread* b = new ThreadB(r);
    800039c4:	00050493          	mv	s1,a0
    800039c8:	00098513          	mv	a0,s3
    800039cc:	00003097          	auipc	ra,0x3
    800039d0:	840080e7          	jalr	-1984(ra) # 8000620c <_ZdlPv>
    800039d4:	00048513          	mv	a0,s1
    800039d8:	00009097          	auipc	ra,0x9
    800039dc:	410080e7          	jalr	1040(ra) # 8000cde8 <_Unwind_Resume>
        Thread* c = new ThreadC(r);
    800039e0:	00050493          	mv	s1,a0
    800039e4:	00090513          	mv	a0,s2
    800039e8:	00003097          	auipc	ra,0x3
    800039ec:	824080e7          	jalr	-2012(ra) # 8000620c <_ZdlPv>
    800039f0:	00048513          	mv	a0,s1
    800039f4:	00009097          	auipc	ra,0x9
    800039f8:	3f4080e7          	jalr	1012(ra) # 8000cde8 <_Unwind_Resume>

00000000800039fc <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    800039fc:	fe010113          	addi	sp,sp,-32
    80003a00:	00113c23          	sd	ra,24(sp)
    80003a04:	00813823          	sd	s0,16(sp)
    80003a08:	00913423          	sd	s1,8(sp)
    80003a0c:	01213023          	sd	s2,0(sp)
    80003a10:	02010413          	addi	s0,sp,32
    80003a14:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80003a18:	00100793          	li	a5,1
    80003a1c:	02a7f863          	bgeu	a5,a0,80003a4c <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80003a20:	00a00793          	li	a5,10
    80003a24:	02f577b3          	remu	a5,a0,a5
    80003a28:	02078e63          	beqz	a5,80003a64 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    80003a2c:	fff48513          	addi	a0,s1,-1
    80003a30:	00000097          	auipc	ra,0x0
    80003a34:	fcc080e7          	jalr	-52(ra) # 800039fc <_ZL9fibonaccim>
    80003a38:	00050913          	mv	s2,a0
    80003a3c:	ffe48513          	addi	a0,s1,-2
    80003a40:	00000097          	auipc	ra,0x0
    80003a44:	fbc080e7          	jalr	-68(ra) # 800039fc <_ZL9fibonaccim>
    80003a48:	00a90533          	add	a0,s2,a0
}
    80003a4c:	01813083          	ld	ra,24(sp)
    80003a50:	01013403          	ld	s0,16(sp)
    80003a54:	00813483          	ld	s1,8(sp)
    80003a58:	00013903          	ld	s2,0(sp)
    80003a5c:	02010113          	addi	sp,sp,32
    80003a60:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    80003a64:	00002097          	auipc	ra,0x2
    80003a68:	578080e7          	jalr	1400(ra) # 80005fdc <_Z15thread_dispatchv>
    80003a6c:	fc1ff06f          	j	80003a2c <_ZL9fibonaccim+0x30>

0000000080003a70 <_ZL11workerBodyDPv>:
    printString("A finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    80003a70:	fe010113          	addi	sp,sp,-32
    80003a74:	00113c23          	sd	ra,24(sp)
    80003a78:	00813823          	sd	s0,16(sp)
    80003a7c:	00913423          	sd	s1,8(sp)
    80003a80:	01213023          	sd	s2,0(sp)
    80003a84:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80003a88:	00a00493          	li	s1,10
    80003a8c:	0400006f          	j	80003acc <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003a90:	00006517          	auipc	a0,0x6
    80003a94:	9e050513          	addi	a0,a0,-1568 # 80009470 <_ZTV7ThreadA+0x28>
    80003a98:	fffff097          	auipc	ra,0xfffff
    80003a9c:	744080e7          	jalr	1860(ra) # 800031dc <_Z11printStringPKc>
    80003aa0:	00000613          	li	a2,0
    80003aa4:	00a00593          	li	a1,10
    80003aa8:	00048513          	mv	a0,s1
    80003aac:	00000097          	auipc	ra,0x0
    80003ab0:	8e0080e7          	jalr	-1824(ra) # 8000338c <_Z8printIntiii>
    80003ab4:	00005517          	auipc	a0,0x5
    80003ab8:	79c50513          	addi	a0,a0,1948 # 80009250 <_ZTV12ConsumerSync+0x68>
    80003abc:	fffff097          	auipc	ra,0xfffff
    80003ac0:	720080e7          	jalr	1824(ra) # 800031dc <_Z11printStringPKc>
    for (; i < 13; i++) {
    80003ac4:	0014849b          	addiw	s1,s1,1
    80003ac8:	0ff4f493          	andi	s1,s1,255
    80003acc:	00c00793          	li	a5,12
    80003ad0:	fc97f0e3          	bgeu	a5,s1,80003a90 <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    80003ad4:	00006517          	auipc	a0,0x6
    80003ad8:	9a450513          	addi	a0,a0,-1628 # 80009478 <_ZTV7ThreadA+0x30>
    80003adc:	fffff097          	auipc	ra,0xfffff
    80003ae0:	700080e7          	jalr	1792(ra) # 800031dc <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80003ae4:	00500313          	li	t1,5
    thread_dispatch();
    80003ae8:	00002097          	auipc	ra,0x2
    80003aec:	4f4080e7          	jalr	1268(ra) # 80005fdc <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    80003af0:	01000513          	li	a0,16
    80003af4:	00000097          	auipc	ra,0x0
    80003af8:	f08080e7          	jalr	-248(ra) # 800039fc <_ZL9fibonaccim>
    80003afc:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80003b00:	00006517          	auipc	a0,0x6
    80003b04:	98850513          	addi	a0,a0,-1656 # 80009488 <_ZTV7ThreadA+0x40>
    80003b08:	fffff097          	auipc	ra,0xfffff
    80003b0c:	6d4080e7          	jalr	1748(ra) # 800031dc <_Z11printStringPKc>
    80003b10:	00000613          	li	a2,0
    80003b14:	00a00593          	li	a1,10
    80003b18:	0009051b          	sext.w	a0,s2
    80003b1c:	00000097          	auipc	ra,0x0
    80003b20:	870080e7          	jalr	-1936(ra) # 8000338c <_Z8printIntiii>
    80003b24:	00005517          	auipc	a0,0x5
    80003b28:	72c50513          	addi	a0,a0,1836 # 80009250 <_ZTV12ConsumerSync+0x68>
    80003b2c:	fffff097          	auipc	ra,0xfffff
    80003b30:	6b0080e7          	jalr	1712(ra) # 800031dc <_Z11printStringPKc>
    80003b34:	0400006f          	j	80003b74 <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003b38:	00006517          	auipc	a0,0x6
    80003b3c:	93850513          	addi	a0,a0,-1736 # 80009470 <_ZTV7ThreadA+0x28>
    80003b40:	fffff097          	auipc	ra,0xfffff
    80003b44:	69c080e7          	jalr	1692(ra) # 800031dc <_Z11printStringPKc>
    80003b48:	00000613          	li	a2,0
    80003b4c:	00a00593          	li	a1,10
    80003b50:	00048513          	mv	a0,s1
    80003b54:	00000097          	auipc	ra,0x0
    80003b58:	838080e7          	jalr	-1992(ra) # 8000338c <_Z8printIntiii>
    80003b5c:	00005517          	auipc	a0,0x5
    80003b60:	6f450513          	addi	a0,a0,1780 # 80009250 <_ZTV12ConsumerSync+0x68>
    80003b64:	fffff097          	auipc	ra,0xfffff
    80003b68:	678080e7          	jalr	1656(ra) # 800031dc <_Z11printStringPKc>
    for (; i < 16; i++) {
    80003b6c:	0014849b          	addiw	s1,s1,1
    80003b70:	0ff4f493          	andi	s1,s1,255
    80003b74:	00f00793          	li	a5,15
    80003b78:	fc97f0e3          	bgeu	a5,s1,80003b38 <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    80003b7c:	00006517          	auipc	a0,0x6
    80003b80:	91c50513          	addi	a0,a0,-1764 # 80009498 <_ZTV7ThreadA+0x50>
    80003b84:	fffff097          	auipc	ra,0xfffff
    80003b88:	658080e7          	jalr	1624(ra) # 800031dc <_Z11printStringPKc>
    finishedD = true;
    80003b8c:	00100793          	li	a5,1
    80003b90:	00008717          	auipc	a4,0x8
    80003b94:	10f70523          	sb	a5,266(a4) # 8000bc9a <_ZL9finishedD>
    thread_dispatch();
    80003b98:	00002097          	auipc	ra,0x2
    80003b9c:	444080e7          	jalr	1092(ra) # 80005fdc <_Z15thread_dispatchv>
}
    80003ba0:	01813083          	ld	ra,24(sp)
    80003ba4:	01013403          	ld	s0,16(sp)
    80003ba8:	00813483          	ld	s1,8(sp)
    80003bac:	00013903          	ld	s2,0(sp)
    80003bb0:	02010113          	addi	sp,sp,32
    80003bb4:	00008067          	ret

0000000080003bb8 <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    80003bb8:	fe010113          	addi	sp,sp,-32
    80003bbc:	00113c23          	sd	ra,24(sp)
    80003bc0:	00813823          	sd	s0,16(sp)
    80003bc4:	00913423          	sd	s1,8(sp)
    80003bc8:	01213023          	sd	s2,0(sp)
    80003bcc:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80003bd0:	00000493          	li	s1,0
    80003bd4:	0400006f          	j	80003c14 <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    80003bd8:	00006517          	auipc	a0,0x6
    80003bdc:	8d050513          	addi	a0,a0,-1840 # 800094a8 <_ZTV7ThreadA+0x60>
    80003be0:	fffff097          	auipc	ra,0xfffff
    80003be4:	5fc080e7          	jalr	1532(ra) # 800031dc <_Z11printStringPKc>
    80003be8:	00000613          	li	a2,0
    80003bec:	00a00593          	li	a1,10
    80003bf0:	00048513          	mv	a0,s1
    80003bf4:	fffff097          	auipc	ra,0xfffff
    80003bf8:	798080e7          	jalr	1944(ra) # 8000338c <_Z8printIntiii>
    80003bfc:	00005517          	auipc	a0,0x5
    80003c00:	65450513          	addi	a0,a0,1620 # 80009250 <_ZTV12ConsumerSync+0x68>
    80003c04:	fffff097          	auipc	ra,0xfffff
    80003c08:	5d8080e7          	jalr	1496(ra) # 800031dc <_Z11printStringPKc>
    for (; i < 3; i++) {
    80003c0c:	0014849b          	addiw	s1,s1,1
    80003c10:	0ff4f493          	andi	s1,s1,255
    80003c14:	00200793          	li	a5,2
    80003c18:	fc97f0e3          	bgeu	a5,s1,80003bd8 <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    80003c1c:	00006517          	auipc	a0,0x6
    80003c20:	89450513          	addi	a0,a0,-1900 # 800094b0 <_ZTV7ThreadA+0x68>
    80003c24:	fffff097          	auipc	ra,0xfffff
    80003c28:	5b8080e7          	jalr	1464(ra) # 800031dc <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80003c2c:	00700313          	li	t1,7
    thread_dispatch();
    80003c30:	00002097          	auipc	ra,0x2
    80003c34:	3ac080e7          	jalr	940(ra) # 80005fdc <_Z15thread_dispatchv>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80003c38:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    80003c3c:	00006517          	auipc	a0,0x6
    80003c40:	88450513          	addi	a0,a0,-1916 # 800094c0 <_ZTV7ThreadA+0x78>
    80003c44:	fffff097          	auipc	ra,0xfffff
    80003c48:	598080e7          	jalr	1432(ra) # 800031dc <_Z11printStringPKc>
    80003c4c:	00000613          	li	a2,0
    80003c50:	00a00593          	li	a1,10
    80003c54:	0009051b          	sext.w	a0,s2
    80003c58:	fffff097          	auipc	ra,0xfffff
    80003c5c:	734080e7          	jalr	1844(ra) # 8000338c <_Z8printIntiii>
    80003c60:	00005517          	auipc	a0,0x5
    80003c64:	5f050513          	addi	a0,a0,1520 # 80009250 <_ZTV12ConsumerSync+0x68>
    80003c68:	fffff097          	auipc	ra,0xfffff
    80003c6c:	574080e7          	jalr	1396(ra) # 800031dc <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    80003c70:	00c00513          	li	a0,12
    80003c74:	00000097          	auipc	ra,0x0
    80003c78:	d88080e7          	jalr	-632(ra) # 800039fc <_ZL9fibonaccim>
    80003c7c:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80003c80:	00006517          	auipc	a0,0x6
    80003c84:	84850513          	addi	a0,a0,-1976 # 800094c8 <_ZTV7ThreadA+0x80>
    80003c88:	fffff097          	auipc	ra,0xfffff
    80003c8c:	554080e7          	jalr	1364(ra) # 800031dc <_Z11printStringPKc>
    80003c90:	00000613          	li	a2,0
    80003c94:	00a00593          	li	a1,10
    80003c98:	0009051b          	sext.w	a0,s2
    80003c9c:	fffff097          	auipc	ra,0xfffff
    80003ca0:	6f0080e7          	jalr	1776(ra) # 8000338c <_Z8printIntiii>
    80003ca4:	00005517          	auipc	a0,0x5
    80003ca8:	5ac50513          	addi	a0,a0,1452 # 80009250 <_ZTV12ConsumerSync+0x68>
    80003cac:	fffff097          	auipc	ra,0xfffff
    80003cb0:	530080e7          	jalr	1328(ra) # 800031dc <_Z11printStringPKc>
    80003cb4:	0400006f          	j	80003cf4 <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    80003cb8:	00005517          	auipc	a0,0x5
    80003cbc:	7f050513          	addi	a0,a0,2032 # 800094a8 <_ZTV7ThreadA+0x60>
    80003cc0:	fffff097          	auipc	ra,0xfffff
    80003cc4:	51c080e7          	jalr	1308(ra) # 800031dc <_Z11printStringPKc>
    80003cc8:	00000613          	li	a2,0
    80003ccc:	00a00593          	li	a1,10
    80003cd0:	00048513          	mv	a0,s1
    80003cd4:	fffff097          	auipc	ra,0xfffff
    80003cd8:	6b8080e7          	jalr	1720(ra) # 8000338c <_Z8printIntiii>
    80003cdc:	00005517          	auipc	a0,0x5
    80003ce0:	57450513          	addi	a0,a0,1396 # 80009250 <_ZTV12ConsumerSync+0x68>
    80003ce4:	fffff097          	auipc	ra,0xfffff
    80003ce8:	4f8080e7          	jalr	1272(ra) # 800031dc <_Z11printStringPKc>
    for (; i < 6; i++) {
    80003cec:	0014849b          	addiw	s1,s1,1
    80003cf0:	0ff4f493          	andi	s1,s1,255
    80003cf4:	00500793          	li	a5,5
    80003cf8:	fc97f0e3          	bgeu	a5,s1,80003cb8 <_ZL11workerBodyCPv+0x100>
    printString("A finished!\n");
    80003cfc:	00005517          	auipc	a0,0x5
    80003d00:	7dc50513          	addi	a0,a0,2012 # 800094d8 <_ZTV7ThreadA+0x90>
    80003d04:	fffff097          	auipc	ra,0xfffff
    80003d08:	4d8080e7          	jalr	1240(ra) # 800031dc <_Z11printStringPKc>
    finishedC = true;
    80003d0c:	00100793          	li	a5,1
    80003d10:	00008717          	auipc	a4,0x8
    80003d14:	f8f705a3          	sb	a5,-117(a4) # 8000bc9b <_ZL9finishedC>
    thread_dispatch();
    80003d18:	00002097          	auipc	ra,0x2
    80003d1c:	2c4080e7          	jalr	708(ra) # 80005fdc <_Z15thread_dispatchv>
}
    80003d20:	01813083          	ld	ra,24(sp)
    80003d24:	01013403          	ld	s0,16(sp)
    80003d28:	00813483          	ld	s1,8(sp)
    80003d2c:	00013903          	ld	s2,0(sp)
    80003d30:	02010113          	addi	sp,sp,32
    80003d34:	00008067          	ret

0000000080003d38 <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    80003d38:	fe010113          	addi	sp,sp,-32
    80003d3c:	00113c23          	sd	ra,24(sp)
    80003d40:	00813823          	sd	s0,16(sp)
    80003d44:	00913423          	sd	s1,8(sp)
    80003d48:	01213023          	sd	s2,0(sp)
    80003d4c:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80003d50:	00000913          	li	s2,0
    80003d54:	0400006f          	j	80003d94 <_ZL11workerBodyBPv+0x5c>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003d58:	00170713          	addi	a4,a4,1
    80003d5c:	000077b7          	lui	a5,0x7
    80003d60:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80003d64:	fee7fae3          	bgeu	a5,a4,80003d58 <_ZL11workerBodyBPv+0x20>
            thread_dispatch();
    80003d68:	00002097          	auipc	ra,0x2
    80003d6c:	274080e7          	jalr	628(ra) # 80005fdc <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80003d70:	00148493          	addi	s1,s1,1
    80003d74:	000027b7          	lui	a5,0x2
    80003d78:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80003d7c:	0097e663          	bltu	a5,s1,80003d88 <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003d80:	00000713          	li	a4,0
    80003d84:	fd9ff06f          	j	80003d5c <_ZL11workerBodyBPv+0x24>
        if (i == 10) {
    80003d88:	00a00793          	li	a5,10
    80003d8c:	04f90663          	beq	s2,a5,80003dd8 <_ZL11workerBodyBPv+0xa0>
    for (uint64 i = 0; i < 16; i++) {
    80003d90:	00190913          	addi	s2,s2,1
    80003d94:	00f00793          	li	a5,15
    80003d98:	0527e463          	bltu	a5,s2,80003de0 <_ZL11workerBodyBPv+0xa8>
        printString("B: i="); printInt(i); printString("\n");
    80003d9c:	00005517          	auipc	a0,0x5
    80003da0:	74c50513          	addi	a0,a0,1868 # 800094e8 <_ZTV7ThreadA+0xa0>
    80003da4:	fffff097          	auipc	ra,0xfffff
    80003da8:	438080e7          	jalr	1080(ra) # 800031dc <_Z11printStringPKc>
    80003dac:	00000613          	li	a2,0
    80003db0:	00a00593          	li	a1,10
    80003db4:	0009051b          	sext.w	a0,s2
    80003db8:	fffff097          	auipc	ra,0xfffff
    80003dbc:	5d4080e7          	jalr	1492(ra) # 8000338c <_Z8printIntiii>
    80003dc0:	00005517          	auipc	a0,0x5
    80003dc4:	49050513          	addi	a0,a0,1168 # 80009250 <_ZTV12ConsumerSync+0x68>
    80003dc8:	fffff097          	auipc	ra,0xfffff
    80003dcc:	414080e7          	jalr	1044(ra) # 800031dc <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80003dd0:	00000493          	li	s1,0
    80003dd4:	fa1ff06f          	j	80003d74 <_ZL11workerBodyBPv+0x3c>
            asm volatile("csrr t6, sepc");
    80003dd8:	14102ff3          	csrr	t6,sepc
    80003ddc:	fb5ff06f          	j	80003d90 <_ZL11workerBodyBPv+0x58>
    printString("B finished!\n");
    80003de0:	00005517          	auipc	a0,0x5
    80003de4:	71050513          	addi	a0,a0,1808 # 800094f0 <_ZTV7ThreadA+0xa8>
    80003de8:	fffff097          	auipc	ra,0xfffff
    80003dec:	3f4080e7          	jalr	1012(ra) # 800031dc <_Z11printStringPKc>
    finishedB = true;
    80003df0:	00100793          	li	a5,1
    80003df4:	00008717          	auipc	a4,0x8
    80003df8:	eaf70423          	sb	a5,-344(a4) # 8000bc9c <_ZL9finishedB>
    thread_dispatch();
    80003dfc:	00002097          	auipc	ra,0x2
    80003e00:	1e0080e7          	jalr	480(ra) # 80005fdc <_Z15thread_dispatchv>
}
    80003e04:	01813083          	ld	ra,24(sp)
    80003e08:	01013403          	ld	s0,16(sp)
    80003e0c:	00813483          	ld	s1,8(sp)
    80003e10:	00013903          	ld	s2,0(sp)
    80003e14:	02010113          	addi	sp,sp,32
    80003e18:	00008067          	ret

0000000080003e1c <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    80003e1c:	fe010113          	addi	sp,sp,-32
    80003e20:	00113c23          	sd	ra,24(sp)
    80003e24:	00813823          	sd	s0,16(sp)
    80003e28:	00913423          	sd	s1,8(sp)
    80003e2c:	01213023          	sd	s2,0(sp)
    80003e30:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80003e34:	00000913          	li	s2,0
    80003e38:	0380006f          	j	80003e70 <_ZL11workerBodyAPv+0x54>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003e3c:	00170713          	addi	a4,a4,1
    80003e40:	000077b7          	lui	a5,0x7
    80003e44:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80003e48:	fee7fae3          	bgeu	a5,a4,80003e3c <_ZL11workerBodyAPv+0x20>
            thread_dispatch();
    80003e4c:	00002097          	auipc	ra,0x2
    80003e50:	190080e7          	jalr	400(ra) # 80005fdc <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80003e54:	00148493          	addi	s1,s1,1
    80003e58:	000027b7          	lui	a5,0x2
    80003e5c:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80003e60:	0097e663          	bltu	a5,s1,80003e6c <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003e64:	00000713          	li	a4,0
    80003e68:	fd9ff06f          	j	80003e40 <_ZL11workerBodyAPv+0x24>
    for (uint64 i = 0; i < 10; i++) {
    80003e6c:	00190913          	addi	s2,s2,1
    80003e70:	00900793          	li	a5,9
    80003e74:	0527e063          	bltu	a5,s2,80003eb4 <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80003e78:	00005517          	auipc	a0,0x5
    80003e7c:	68850513          	addi	a0,a0,1672 # 80009500 <_ZTV7ThreadA+0xb8>
    80003e80:	fffff097          	auipc	ra,0xfffff
    80003e84:	35c080e7          	jalr	860(ra) # 800031dc <_Z11printStringPKc>
    80003e88:	00000613          	li	a2,0
    80003e8c:	00a00593          	li	a1,10
    80003e90:	0009051b          	sext.w	a0,s2
    80003e94:	fffff097          	auipc	ra,0xfffff
    80003e98:	4f8080e7          	jalr	1272(ra) # 8000338c <_Z8printIntiii>
    80003e9c:	00005517          	auipc	a0,0x5
    80003ea0:	3b450513          	addi	a0,a0,948 # 80009250 <_ZTV12ConsumerSync+0x68>
    80003ea4:	fffff097          	auipc	ra,0xfffff
    80003ea8:	338080e7          	jalr	824(ra) # 800031dc <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80003eac:	00000493          	li	s1,0
    80003eb0:	fa9ff06f          	j	80003e58 <_ZL11workerBodyAPv+0x3c>
    printString("A finished!\n");
    80003eb4:	00005517          	auipc	a0,0x5
    80003eb8:	62450513          	addi	a0,a0,1572 # 800094d8 <_ZTV7ThreadA+0x90>
    80003ebc:	fffff097          	auipc	ra,0xfffff
    80003ec0:	320080e7          	jalr	800(ra) # 800031dc <_Z11printStringPKc>
    finishedA = true;
    80003ec4:	00100793          	li	a5,1
    80003ec8:	00008717          	auipc	a4,0x8
    80003ecc:	dcf70aa3          	sb	a5,-555(a4) # 8000bc9d <_ZL9finishedA>
}
    80003ed0:	01813083          	ld	ra,24(sp)
    80003ed4:	01013403          	ld	s0,16(sp)
    80003ed8:	00813483          	ld	s1,8(sp)
    80003edc:	00013903          	ld	s2,0(sp)
    80003ee0:	02010113          	addi	sp,sp,32
    80003ee4:	00008067          	ret

0000000080003ee8 <_Z16System_Mode_testv>:


void System_Mode_test() {
    80003ee8:	fd010113          	addi	sp,sp,-48
    80003eec:	02113423          	sd	ra,40(sp)
    80003ef0:	02813023          	sd	s0,32(sp)
    80003ef4:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    80003ef8:	00000613          	li	a2,0
    80003efc:	00000597          	auipc	a1,0x0
    80003f00:	f2058593          	addi	a1,a1,-224 # 80003e1c <_ZL11workerBodyAPv>
    80003f04:	fd040513          	addi	a0,s0,-48
    80003f08:	00002097          	auipc	ra,0x2
    80003f0c:	028080e7          	jalr	40(ra) # 80005f30 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadA created\n");
    80003f10:	00005517          	auipc	a0,0x5
    80003f14:	5f850513          	addi	a0,a0,1528 # 80009508 <_ZTV7ThreadA+0xc0>
    80003f18:	fffff097          	auipc	ra,0xfffff
    80003f1c:	2c4080e7          	jalr	708(ra) # 800031dc <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    80003f20:	00000613          	li	a2,0
    80003f24:	00000597          	auipc	a1,0x0
    80003f28:	e1458593          	addi	a1,a1,-492 # 80003d38 <_ZL11workerBodyBPv>
    80003f2c:	fd840513          	addi	a0,s0,-40
    80003f30:	00002097          	auipc	ra,0x2
    80003f34:	000080e7          	jalr	ra # 80005f30 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadB created\n");
    80003f38:	00005517          	auipc	a0,0x5
    80003f3c:	5e850513          	addi	a0,a0,1512 # 80009520 <_ZTV7ThreadA+0xd8>
    80003f40:	fffff097          	auipc	ra,0xfffff
    80003f44:	29c080e7          	jalr	668(ra) # 800031dc <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    80003f48:	00000613          	li	a2,0
    80003f4c:	00000597          	auipc	a1,0x0
    80003f50:	c6c58593          	addi	a1,a1,-916 # 80003bb8 <_ZL11workerBodyCPv>
    80003f54:	fe040513          	addi	a0,s0,-32
    80003f58:	00002097          	auipc	ra,0x2
    80003f5c:	fd8080e7          	jalr	-40(ra) # 80005f30 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadC created\n");
    80003f60:	00005517          	auipc	a0,0x5
    80003f64:	5d850513          	addi	a0,a0,1496 # 80009538 <_ZTV7ThreadA+0xf0>
    80003f68:	fffff097          	auipc	ra,0xfffff
    80003f6c:	274080e7          	jalr	628(ra) # 800031dc <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    80003f70:	00000613          	li	a2,0
    80003f74:	00000597          	auipc	a1,0x0
    80003f78:	afc58593          	addi	a1,a1,-1284 # 80003a70 <_ZL11workerBodyDPv>
    80003f7c:	fe840513          	addi	a0,s0,-24
    80003f80:	00002097          	auipc	ra,0x2
    80003f84:	fb0080e7          	jalr	-80(ra) # 80005f30 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadD created\n");
    80003f88:	00005517          	auipc	a0,0x5
    80003f8c:	5c850513          	addi	a0,a0,1480 # 80009550 <_ZTV7ThreadA+0x108>
    80003f90:	fffff097          	auipc	ra,0xfffff
    80003f94:	24c080e7          	jalr	588(ra) # 800031dc <_Z11printStringPKc>
    80003f98:	00c0006f          	j	80003fa4 <_Z16System_Mode_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    80003f9c:	00002097          	auipc	ra,0x2
    80003fa0:	040080e7          	jalr	64(ra) # 80005fdc <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80003fa4:	00008797          	auipc	a5,0x8
    80003fa8:	cf97c783          	lbu	a5,-775(a5) # 8000bc9d <_ZL9finishedA>
    80003fac:	fe0788e3          	beqz	a5,80003f9c <_Z16System_Mode_testv+0xb4>
    80003fb0:	00008797          	auipc	a5,0x8
    80003fb4:	cec7c783          	lbu	a5,-788(a5) # 8000bc9c <_ZL9finishedB>
    80003fb8:	fe0782e3          	beqz	a5,80003f9c <_Z16System_Mode_testv+0xb4>
    80003fbc:	00008797          	auipc	a5,0x8
    80003fc0:	cdf7c783          	lbu	a5,-801(a5) # 8000bc9b <_ZL9finishedC>
    80003fc4:	fc078ce3          	beqz	a5,80003f9c <_Z16System_Mode_testv+0xb4>
    80003fc8:	00008797          	auipc	a5,0x8
    80003fcc:	cd27c783          	lbu	a5,-814(a5) # 8000bc9a <_ZL9finishedD>
    80003fd0:	fc0786e3          	beqz	a5,80003f9c <_Z16System_Mode_testv+0xb4>
    }

}
    80003fd4:	02813083          	ld	ra,40(sp)
    80003fd8:	02013403          	ld	s0,32(sp)
    80003fdc:	03010113          	addi	sp,sp,48
    80003fe0:	00008067          	ret

0000000080003fe4 <_ZL9sleepyRunPv>:

#include "printing.hpp"

static volatile bool finished[2];

static void sleepyRun(void *arg) {
    80003fe4:	fe010113          	addi	sp,sp,-32
    80003fe8:	00113c23          	sd	ra,24(sp)
    80003fec:	00813823          	sd	s0,16(sp)
    80003ff0:	00913423          	sd	s1,8(sp)
    80003ff4:	01213023          	sd	s2,0(sp)
    80003ff8:	02010413          	addi	s0,sp,32
    time_t sleep_time = *((time_t *) arg);
    80003ffc:	00053903          	ld	s2,0(a0)
    int i = 6;
    80004000:	00600493          	li	s1,6
    80004004:	0440006f          	j	80004048 <_ZL9sleepyRunPv+0x64>
    while (--i > 0) {

        printString("Hello ");
    80004008:	00005517          	auipc	a0,0x5
    8000400c:	56050513          	addi	a0,a0,1376 # 80009568 <_ZTV7ThreadA+0x120>
    80004010:	fffff097          	auipc	ra,0xfffff
    80004014:	1cc080e7          	jalr	460(ra) # 800031dc <_Z11printStringPKc>
        printInt(sleep_time);
    80004018:	00000613          	li	a2,0
    8000401c:	00a00593          	li	a1,10
    80004020:	0009051b          	sext.w	a0,s2
    80004024:	fffff097          	auipc	ra,0xfffff
    80004028:	368080e7          	jalr	872(ra) # 8000338c <_Z8printIntiii>
        printString(" !\n");
    8000402c:	00005517          	auipc	a0,0x5
    80004030:	54450513          	addi	a0,a0,1348 # 80009570 <_ZTV7ThreadA+0x128>
    80004034:	fffff097          	auipc	ra,0xfffff
    80004038:	1a8080e7          	jalr	424(ra) # 800031dc <_Z11printStringPKc>
        time_sleep(sleep_time);
    8000403c:	00090513          	mv	a0,s2
    80004040:	00002097          	auipc	ra,0x2
    80004044:	084080e7          	jalr	132(ra) # 800060c4 <_Z10time_sleepm>
    while (--i > 0) {
    80004048:	fff4849b          	addiw	s1,s1,-1
    8000404c:	fa904ee3          	bgtz	s1,80004008 <_ZL9sleepyRunPv+0x24>
    }
    finished[sleep_time/10-1] = true;
    80004050:	00a00793          	li	a5,10
    80004054:	02f95933          	divu	s2,s2,a5
    80004058:	fff90913          	addi	s2,s2,-1
    8000405c:	00008797          	auipc	a5,0x8
    80004060:	c4478793          	addi	a5,a5,-956 # 8000bca0 <_ZL8finished>
    80004064:	01278933          	add	s2,a5,s2
    80004068:	00100793          	li	a5,1
    8000406c:	00f90023          	sb	a5,0(s2)
}
    80004070:	01813083          	ld	ra,24(sp)
    80004074:	01013403          	ld	s0,16(sp)
    80004078:	00813483          	ld	s1,8(sp)
    8000407c:	00013903          	ld	s2,0(sp)
    80004080:	02010113          	addi	sp,sp,32
    80004084:	00008067          	ret

0000000080004088 <_Z12testSleepingv>:

void testSleeping() {
    80004088:	fc010113          	addi	sp,sp,-64
    8000408c:	02113c23          	sd	ra,56(sp)
    80004090:	02813823          	sd	s0,48(sp)
    80004094:	02913423          	sd	s1,40(sp)
    80004098:	04010413          	addi	s0,sp,64
    const int sleepy_thread_count = 2;
    time_t sleep_times[sleepy_thread_count] = {10, 20};
    8000409c:	00a00793          	li	a5,10
    800040a0:	fcf43823          	sd	a5,-48(s0)
    800040a4:	01400793          	li	a5,20
    800040a8:	fcf43c23          	sd	a5,-40(s0)
    thread_t sleepyThread[sleepy_thread_count];

    for (int i = 0; i < sleepy_thread_count; i++) {
    800040ac:	00000493          	li	s1,0
    800040b0:	00100793          	li	a5,1
    800040b4:	0297c863          	blt	a5,s1,800040e4 <_Z12testSleepingv+0x5c>
        thread_create(&sleepyThread[i], sleepyRun, sleep_times + i);
    800040b8:	00349513          	slli	a0,s1,0x3
    800040bc:	fd040793          	addi	a5,s0,-48
    800040c0:	00a78633          	add	a2,a5,a0
    800040c4:	00000597          	auipc	a1,0x0
    800040c8:	f2058593          	addi	a1,a1,-224 # 80003fe4 <_ZL9sleepyRunPv>
    800040cc:	fc040793          	addi	a5,s0,-64
    800040d0:	00a78533          	add	a0,a5,a0
    800040d4:	00002097          	auipc	ra,0x2
    800040d8:	e5c080e7          	jalr	-420(ra) # 80005f30 <_Z13thread_createPP7_threadPFvPvES2_>
    for (int i = 0; i < sleepy_thread_count; i++) {
    800040dc:	0014849b          	addiw	s1,s1,1
    800040e0:	fd1ff06f          	j	800040b0 <_Z12testSleepingv+0x28>
    }

    while (!(finished[0] && finished[1])) {}
    800040e4:	00008797          	auipc	a5,0x8
    800040e8:	bbc7c783          	lbu	a5,-1092(a5) # 8000bca0 <_ZL8finished>
    800040ec:	fe078ce3          	beqz	a5,800040e4 <_Z12testSleepingv+0x5c>
    800040f0:	00008797          	auipc	a5,0x8
    800040f4:	bb17c783          	lbu	a5,-1103(a5) # 8000bca1 <_ZL8finished+0x1>
    800040f8:	fe0786e3          	beqz	a5,800040e4 <_Z12testSleepingv+0x5c>
}
    800040fc:	03813083          	ld	ra,56(sp)
    80004100:	03013403          	ld	s0,48(sp)
    80004104:	02813483          	ld	s1,40(sp)
    80004108:	04010113          	addi	sp,sp,64
    8000410c:	00008067          	ret

0000000080004110 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80004110:	fe010113          	addi	sp,sp,-32
    80004114:	00113c23          	sd	ra,24(sp)
    80004118:	00813823          	sd	s0,16(sp)
    8000411c:	00913423          	sd	s1,8(sp)
    80004120:	01213023          	sd	s2,0(sp)
    80004124:	02010413          	addi	s0,sp,32
    80004128:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    8000412c:	00100793          	li	a5,1
    80004130:	02a7f863          	bgeu	a5,a0,80004160 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80004134:	00a00793          	li	a5,10
    80004138:	02f577b3          	remu	a5,a0,a5
    8000413c:	02078e63          	beqz	a5,80004178 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    80004140:	fff48513          	addi	a0,s1,-1
    80004144:	00000097          	auipc	ra,0x0
    80004148:	fcc080e7          	jalr	-52(ra) # 80004110 <_ZL9fibonaccim>
    8000414c:	00050913          	mv	s2,a0
    80004150:	ffe48513          	addi	a0,s1,-2
    80004154:	00000097          	auipc	ra,0x0
    80004158:	fbc080e7          	jalr	-68(ra) # 80004110 <_ZL9fibonaccim>
    8000415c:	00a90533          	add	a0,s2,a0
}
    80004160:	01813083          	ld	ra,24(sp)
    80004164:	01013403          	ld	s0,16(sp)
    80004168:	00813483          	ld	s1,8(sp)
    8000416c:	00013903          	ld	s2,0(sp)
    80004170:	02010113          	addi	sp,sp,32
    80004174:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    80004178:	00002097          	auipc	ra,0x2
    8000417c:	e64080e7          	jalr	-412(ra) # 80005fdc <_Z15thread_dispatchv>
    80004180:	fc1ff06f          	j	80004140 <_ZL9fibonaccim+0x30>

0000000080004184 <_ZN7WorkerA11workerBodyAEPv>:
    void run() override {
        workerBodyD(nullptr);
    }
};

void WorkerA::workerBodyA(void *arg) {
    80004184:	fe010113          	addi	sp,sp,-32
    80004188:	00113c23          	sd	ra,24(sp)
    8000418c:	00813823          	sd	s0,16(sp)
    80004190:	00913423          	sd	s1,8(sp)
    80004194:	01213023          	sd	s2,0(sp)
    80004198:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    8000419c:	00000913          	li	s2,0
    800041a0:	0380006f          	j	800041d8 <_ZN7WorkerA11workerBodyAEPv+0x54>
        printString("A: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800041a4:	00170713          	addi	a4,a4,1
    800041a8:	000077b7          	lui	a5,0x7
    800041ac:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800041b0:	fee7fae3          	bgeu	a5,a4,800041a4 <_ZN7WorkerA11workerBodyAEPv+0x20>
            thread_dispatch();
    800041b4:	00002097          	auipc	ra,0x2
    800041b8:	e28080e7          	jalr	-472(ra) # 80005fdc <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    800041bc:	00148493          	addi	s1,s1,1
    800041c0:	000027b7          	lui	a5,0x2
    800041c4:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800041c8:	0097e663          	bltu	a5,s1,800041d4 <_ZN7WorkerA11workerBodyAEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800041cc:	00000713          	li	a4,0
    800041d0:	fd9ff06f          	j	800041a8 <_ZN7WorkerA11workerBodyAEPv+0x24>
    for (uint64 i = 0; i < 10; i++) {
    800041d4:	00190913          	addi	s2,s2,1
    800041d8:	00900793          	li	a5,9
    800041dc:	0527e063          	bltu	a5,s2,8000421c <_ZN7WorkerA11workerBodyAEPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    800041e0:	00005517          	auipc	a0,0x5
    800041e4:	32050513          	addi	a0,a0,800 # 80009500 <_ZTV7ThreadA+0xb8>
    800041e8:	fffff097          	auipc	ra,0xfffff
    800041ec:	ff4080e7          	jalr	-12(ra) # 800031dc <_Z11printStringPKc>
    800041f0:	00000613          	li	a2,0
    800041f4:	00a00593          	li	a1,10
    800041f8:	0009051b          	sext.w	a0,s2
    800041fc:	fffff097          	auipc	ra,0xfffff
    80004200:	190080e7          	jalr	400(ra) # 8000338c <_Z8printIntiii>
    80004204:	00005517          	auipc	a0,0x5
    80004208:	04c50513          	addi	a0,a0,76 # 80009250 <_ZTV12ConsumerSync+0x68>
    8000420c:	fffff097          	auipc	ra,0xfffff
    80004210:	fd0080e7          	jalr	-48(ra) # 800031dc <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80004214:	00000493          	li	s1,0
    80004218:	fa9ff06f          	j	800041c0 <_ZN7WorkerA11workerBodyAEPv+0x3c>
        }
    }
    printString("A finished!\n");
    8000421c:	00005517          	auipc	a0,0x5
    80004220:	2bc50513          	addi	a0,a0,700 # 800094d8 <_ZTV7ThreadA+0x90>
    80004224:	fffff097          	auipc	ra,0xfffff
    80004228:	fb8080e7          	jalr	-72(ra) # 800031dc <_Z11printStringPKc>
    finishedA = true;
    8000422c:	00100793          	li	a5,1
    80004230:	00008717          	auipc	a4,0x8
    80004234:	a6f70aa3          	sb	a5,-1419(a4) # 8000bca5 <_ZL9finishedA>
}
    80004238:	01813083          	ld	ra,24(sp)
    8000423c:	01013403          	ld	s0,16(sp)
    80004240:	00813483          	ld	s1,8(sp)
    80004244:	00013903          	ld	s2,0(sp)
    80004248:	02010113          	addi	sp,sp,32
    8000424c:	00008067          	ret

0000000080004250 <_ZN7WorkerB11workerBodyBEPv>:

void WorkerB::workerBodyB(void *arg) {
    80004250:	fe010113          	addi	sp,sp,-32
    80004254:	00113c23          	sd	ra,24(sp)
    80004258:	00813823          	sd	s0,16(sp)
    8000425c:	00913423          	sd	s1,8(sp)
    80004260:	01213023          	sd	s2,0(sp)
    80004264:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80004268:	00000913          	li	s2,0
    8000426c:	0380006f          	j	800042a4 <_ZN7WorkerB11workerBodyBEPv+0x54>
        printString("B: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004270:	00170713          	addi	a4,a4,1
    80004274:	000077b7          	lui	a5,0x7
    80004278:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    8000427c:	fee7fae3          	bgeu	a5,a4,80004270 <_ZN7WorkerB11workerBodyBEPv+0x20>
            thread_dispatch();
    80004280:	00002097          	auipc	ra,0x2
    80004284:	d5c080e7          	jalr	-676(ra) # 80005fdc <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80004288:	00148493          	addi	s1,s1,1
    8000428c:	000027b7          	lui	a5,0x2
    80004290:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80004294:	0097e663          	bltu	a5,s1,800042a0 <_ZN7WorkerB11workerBodyBEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004298:	00000713          	li	a4,0
    8000429c:	fd9ff06f          	j	80004274 <_ZN7WorkerB11workerBodyBEPv+0x24>
    for (uint64 i = 0; i < 16; i++) {
    800042a0:	00190913          	addi	s2,s2,1
    800042a4:	00f00793          	li	a5,15
    800042a8:	0527e063          	bltu	a5,s2,800042e8 <_ZN7WorkerB11workerBodyBEPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    800042ac:	00005517          	auipc	a0,0x5
    800042b0:	23c50513          	addi	a0,a0,572 # 800094e8 <_ZTV7ThreadA+0xa0>
    800042b4:	fffff097          	auipc	ra,0xfffff
    800042b8:	f28080e7          	jalr	-216(ra) # 800031dc <_Z11printStringPKc>
    800042bc:	00000613          	li	a2,0
    800042c0:	00a00593          	li	a1,10
    800042c4:	0009051b          	sext.w	a0,s2
    800042c8:	fffff097          	auipc	ra,0xfffff
    800042cc:	0c4080e7          	jalr	196(ra) # 8000338c <_Z8printIntiii>
    800042d0:	00005517          	auipc	a0,0x5
    800042d4:	f8050513          	addi	a0,a0,-128 # 80009250 <_ZTV12ConsumerSync+0x68>
    800042d8:	fffff097          	auipc	ra,0xfffff
    800042dc:	f04080e7          	jalr	-252(ra) # 800031dc <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    800042e0:	00000493          	li	s1,0
    800042e4:	fa9ff06f          	j	8000428c <_ZN7WorkerB11workerBodyBEPv+0x3c>
        }
    }
    printString("B finished!\n");
    800042e8:	00005517          	auipc	a0,0x5
    800042ec:	20850513          	addi	a0,a0,520 # 800094f0 <_ZTV7ThreadA+0xa8>
    800042f0:	fffff097          	auipc	ra,0xfffff
    800042f4:	eec080e7          	jalr	-276(ra) # 800031dc <_Z11printStringPKc>
    finishedB = true;
    800042f8:	00100793          	li	a5,1
    800042fc:	00008717          	auipc	a4,0x8
    80004300:	9af70423          	sb	a5,-1624(a4) # 8000bca4 <_ZL9finishedB>
    thread_dispatch();
    80004304:	00002097          	auipc	ra,0x2
    80004308:	cd8080e7          	jalr	-808(ra) # 80005fdc <_Z15thread_dispatchv>
}
    8000430c:	01813083          	ld	ra,24(sp)
    80004310:	01013403          	ld	s0,16(sp)
    80004314:	00813483          	ld	s1,8(sp)
    80004318:	00013903          	ld	s2,0(sp)
    8000431c:	02010113          	addi	sp,sp,32
    80004320:	00008067          	ret

0000000080004324 <_ZN7WorkerC11workerBodyCEPv>:

void WorkerC::workerBodyC(void *arg) {
    80004324:	fe010113          	addi	sp,sp,-32
    80004328:	00113c23          	sd	ra,24(sp)
    8000432c:	00813823          	sd	s0,16(sp)
    80004330:	00913423          	sd	s1,8(sp)
    80004334:	01213023          	sd	s2,0(sp)
    80004338:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    8000433c:	00000493          	li	s1,0
    80004340:	0400006f          	j	80004380 <_ZN7WorkerC11workerBodyCEPv+0x5c>
    for (; i < 3; i++) {
        printString("C: i="); printInt(i); printString("\n");
    80004344:	00005517          	auipc	a0,0x5
    80004348:	16450513          	addi	a0,a0,356 # 800094a8 <_ZTV7ThreadA+0x60>
    8000434c:	fffff097          	auipc	ra,0xfffff
    80004350:	e90080e7          	jalr	-368(ra) # 800031dc <_Z11printStringPKc>
    80004354:	00000613          	li	a2,0
    80004358:	00a00593          	li	a1,10
    8000435c:	00048513          	mv	a0,s1
    80004360:	fffff097          	auipc	ra,0xfffff
    80004364:	02c080e7          	jalr	44(ra) # 8000338c <_Z8printIntiii>
    80004368:	00005517          	auipc	a0,0x5
    8000436c:	ee850513          	addi	a0,a0,-280 # 80009250 <_ZTV12ConsumerSync+0x68>
    80004370:	fffff097          	auipc	ra,0xfffff
    80004374:	e6c080e7          	jalr	-404(ra) # 800031dc <_Z11printStringPKc>
    for (; i < 3; i++) {
    80004378:	0014849b          	addiw	s1,s1,1
    8000437c:	0ff4f493          	andi	s1,s1,255
    80004380:	00200793          	li	a5,2
    80004384:	fc97f0e3          	bgeu	a5,s1,80004344 <_ZN7WorkerC11workerBodyCEPv+0x20>
    }

    printString("C: dispatch\n");
    80004388:	00005517          	auipc	a0,0x5
    8000438c:	12850513          	addi	a0,a0,296 # 800094b0 <_ZTV7ThreadA+0x68>
    80004390:	fffff097          	auipc	ra,0xfffff
    80004394:	e4c080e7          	jalr	-436(ra) # 800031dc <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80004398:	00700313          	li	t1,7
    thread_dispatch();
    8000439c:	00002097          	auipc	ra,0x2
    800043a0:	c40080e7          	jalr	-960(ra) # 80005fdc <_Z15thread_dispatchv>

    uint64 t1 = 0;
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    800043a4:	00030913          	mv	s2,t1

    printString("C: t1="); printInt(t1); printString("\n");
    800043a8:	00005517          	auipc	a0,0x5
    800043ac:	11850513          	addi	a0,a0,280 # 800094c0 <_ZTV7ThreadA+0x78>
    800043b0:	fffff097          	auipc	ra,0xfffff
    800043b4:	e2c080e7          	jalr	-468(ra) # 800031dc <_Z11printStringPKc>
    800043b8:	00000613          	li	a2,0
    800043bc:	00a00593          	li	a1,10
    800043c0:	0009051b          	sext.w	a0,s2
    800043c4:	fffff097          	auipc	ra,0xfffff
    800043c8:	fc8080e7          	jalr	-56(ra) # 8000338c <_Z8printIntiii>
    800043cc:	00005517          	auipc	a0,0x5
    800043d0:	e8450513          	addi	a0,a0,-380 # 80009250 <_ZTV12ConsumerSync+0x68>
    800043d4:	fffff097          	auipc	ra,0xfffff
    800043d8:	e08080e7          	jalr	-504(ra) # 800031dc <_Z11printStringPKc>

    uint64 result = fibonacci(12);
    800043dc:	00c00513          	li	a0,12
    800043e0:	00000097          	auipc	ra,0x0
    800043e4:	d30080e7          	jalr	-720(ra) # 80004110 <_ZL9fibonaccim>
    800043e8:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    800043ec:	00005517          	auipc	a0,0x5
    800043f0:	0dc50513          	addi	a0,a0,220 # 800094c8 <_ZTV7ThreadA+0x80>
    800043f4:	fffff097          	auipc	ra,0xfffff
    800043f8:	de8080e7          	jalr	-536(ra) # 800031dc <_Z11printStringPKc>
    800043fc:	00000613          	li	a2,0
    80004400:	00a00593          	li	a1,10
    80004404:	0009051b          	sext.w	a0,s2
    80004408:	fffff097          	auipc	ra,0xfffff
    8000440c:	f84080e7          	jalr	-124(ra) # 8000338c <_Z8printIntiii>
    80004410:	00005517          	auipc	a0,0x5
    80004414:	e4050513          	addi	a0,a0,-448 # 80009250 <_ZTV12ConsumerSync+0x68>
    80004418:	fffff097          	auipc	ra,0xfffff
    8000441c:	dc4080e7          	jalr	-572(ra) # 800031dc <_Z11printStringPKc>
    80004420:	0400006f          	j	80004460 <_ZN7WorkerC11workerBodyCEPv+0x13c>

    for (; i < 6; i++) {
        printString("C: i="); printInt(i); printString("\n");
    80004424:	00005517          	auipc	a0,0x5
    80004428:	08450513          	addi	a0,a0,132 # 800094a8 <_ZTV7ThreadA+0x60>
    8000442c:	fffff097          	auipc	ra,0xfffff
    80004430:	db0080e7          	jalr	-592(ra) # 800031dc <_Z11printStringPKc>
    80004434:	00000613          	li	a2,0
    80004438:	00a00593          	li	a1,10
    8000443c:	00048513          	mv	a0,s1
    80004440:	fffff097          	auipc	ra,0xfffff
    80004444:	f4c080e7          	jalr	-180(ra) # 8000338c <_Z8printIntiii>
    80004448:	00005517          	auipc	a0,0x5
    8000444c:	e0850513          	addi	a0,a0,-504 # 80009250 <_ZTV12ConsumerSync+0x68>
    80004450:	fffff097          	auipc	ra,0xfffff
    80004454:	d8c080e7          	jalr	-628(ra) # 800031dc <_Z11printStringPKc>
    for (; i < 6; i++) {
    80004458:	0014849b          	addiw	s1,s1,1
    8000445c:	0ff4f493          	andi	s1,s1,255
    80004460:	00500793          	li	a5,5
    80004464:	fc97f0e3          	bgeu	a5,s1,80004424 <_ZN7WorkerC11workerBodyCEPv+0x100>
    }

    printString("A finished!\n");
    80004468:	00005517          	auipc	a0,0x5
    8000446c:	07050513          	addi	a0,a0,112 # 800094d8 <_ZTV7ThreadA+0x90>
    80004470:	fffff097          	auipc	ra,0xfffff
    80004474:	d6c080e7          	jalr	-660(ra) # 800031dc <_Z11printStringPKc>
    finishedC = true;
    80004478:	00100793          	li	a5,1
    8000447c:	00008717          	auipc	a4,0x8
    80004480:	82f703a3          	sb	a5,-2009(a4) # 8000bca3 <_ZL9finishedC>
    thread_dispatch();
    80004484:	00002097          	auipc	ra,0x2
    80004488:	b58080e7          	jalr	-1192(ra) # 80005fdc <_Z15thread_dispatchv>
}
    8000448c:	01813083          	ld	ra,24(sp)
    80004490:	01013403          	ld	s0,16(sp)
    80004494:	00813483          	ld	s1,8(sp)
    80004498:	00013903          	ld	s2,0(sp)
    8000449c:	02010113          	addi	sp,sp,32
    800044a0:	00008067          	ret

00000000800044a4 <_ZN7WorkerD11workerBodyDEPv>:

void WorkerD::workerBodyD(void* arg) {
    800044a4:	fe010113          	addi	sp,sp,-32
    800044a8:	00113c23          	sd	ra,24(sp)
    800044ac:	00813823          	sd	s0,16(sp)
    800044b0:	00913423          	sd	s1,8(sp)
    800044b4:	01213023          	sd	s2,0(sp)
    800044b8:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    800044bc:	00a00493          	li	s1,10
    800044c0:	0400006f          	j	80004500 <_ZN7WorkerD11workerBodyDEPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    800044c4:	00005517          	auipc	a0,0x5
    800044c8:	fac50513          	addi	a0,a0,-84 # 80009470 <_ZTV7ThreadA+0x28>
    800044cc:	fffff097          	auipc	ra,0xfffff
    800044d0:	d10080e7          	jalr	-752(ra) # 800031dc <_Z11printStringPKc>
    800044d4:	00000613          	li	a2,0
    800044d8:	00a00593          	li	a1,10
    800044dc:	00048513          	mv	a0,s1
    800044e0:	fffff097          	auipc	ra,0xfffff
    800044e4:	eac080e7          	jalr	-340(ra) # 8000338c <_Z8printIntiii>
    800044e8:	00005517          	auipc	a0,0x5
    800044ec:	d6850513          	addi	a0,a0,-664 # 80009250 <_ZTV12ConsumerSync+0x68>
    800044f0:	fffff097          	auipc	ra,0xfffff
    800044f4:	cec080e7          	jalr	-788(ra) # 800031dc <_Z11printStringPKc>
    for (; i < 13; i++) {
    800044f8:	0014849b          	addiw	s1,s1,1
    800044fc:	0ff4f493          	andi	s1,s1,255
    80004500:	00c00793          	li	a5,12
    80004504:	fc97f0e3          	bgeu	a5,s1,800044c4 <_ZN7WorkerD11workerBodyDEPv+0x20>
    }

    printString("D: dispatch\n");
    80004508:	00005517          	auipc	a0,0x5
    8000450c:	f7050513          	addi	a0,a0,-144 # 80009478 <_ZTV7ThreadA+0x30>
    80004510:	fffff097          	auipc	ra,0xfffff
    80004514:	ccc080e7          	jalr	-820(ra) # 800031dc <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80004518:	00500313          	li	t1,5
    thread_dispatch();
    8000451c:	00002097          	auipc	ra,0x2
    80004520:	ac0080e7          	jalr	-1344(ra) # 80005fdc <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    80004524:	01000513          	li	a0,16
    80004528:	00000097          	auipc	ra,0x0
    8000452c:	be8080e7          	jalr	-1048(ra) # 80004110 <_ZL9fibonaccim>
    80004530:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80004534:	00005517          	auipc	a0,0x5
    80004538:	f5450513          	addi	a0,a0,-172 # 80009488 <_ZTV7ThreadA+0x40>
    8000453c:	fffff097          	auipc	ra,0xfffff
    80004540:	ca0080e7          	jalr	-864(ra) # 800031dc <_Z11printStringPKc>
    80004544:	00000613          	li	a2,0
    80004548:	00a00593          	li	a1,10
    8000454c:	0009051b          	sext.w	a0,s2
    80004550:	fffff097          	auipc	ra,0xfffff
    80004554:	e3c080e7          	jalr	-452(ra) # 8000338c <_Z8printIntiii>
    80004558:	00005517          	auipc	a0,0x5
    8000455c:	cf850513          	addi	a0,a0,-776 # 80009250 <_ZTV12ConsumerSync+0x68>
    80004560:	fffff097          	auipc	ra,0xfffff
    80004564:	c7c080e7          	jalr	-900(ra) # 800031dc <_Z11printStringPKc>
    80004568:	0400006f          	j	800045a8 <_ZN7WorkerD11workerBodyDEPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    8000456c:	00005517          	auipc	a0,0x5
    80004570:	f0450513          	addi	a0,a0,-252 # 80009470 <_ZTV7ThreadA+0x28>
    80004574:	fffff097          	auipc	ra,0xfffff
    80004578:	c68080e7          	jalr	-920(ra) # 800031dc <_Z11printStringPKc>
    8000457c:	00000613          	li	a2,0
    80004580:	00a00593          	li	a1,10
    80004584:	00048513          	mv	a0,s1
    80004588:	fffff097          	auipc	ra,0xfffff
    8000458c:	e04080e7          	jalr	-508(ra) # 8000338c <_Z8printIntiii>
    80004590:	00005517          	auipc	a0,0x5
    80004594:	cc050513          	addi	a0,a0,-832 # 80009250 <_ZTV12ConsumerSync+0x68>
    80004598:	fffff097          	auipc	ra,0xfffff
    8000459c:	c44080e7          	jalr	-956(ra) # 800031dc <_Z11printStringPKc>
    for (; i < 16; i++) {
    800045a0:	0014849b          	addiw	s1,s1,1
    800045a4:	0ff4f493          	andi	s1,s1,255
    800045a8:	00f00793          	li	a5,15
    800045ac:	fc97f0e3          	bgeu	a5,s1,8000456c <_ZN7WorkerD11workerBodyDEPv+0xc8>
    }

    printString("D finished!\n");
    800045b0:	00005517          	auipc	a0,0x5
    800045b4:	ee850513          	addi	a0,a0,-280 # 80009498 <_ZTV7ThreadA+0x50>
    800045b8:	fffff097          	auipc	ra,0xfffff
    800045bc:	c24080e7          	jalr	-988(ra) # 800031dc <_Z11printStringPKc>
    finishedD = true;
    800045c0:	00100793          	li	a5,1
    800045c4:	00007717          	auipc	a4,0x7
    800045c8:	6cf70f23          	sb	a5,1758(a4) # 8000bca2 <_ZL9finishedD>
    thread_dispatch();
    800045cc:	00002097          	auipc	ra,0x2
    800045d0:	a10080e7          	jalr	-1520(ra) # 80005fdc <_Z15thread_dispatchv>
}
    800045d4:	01813083          	ld	ra,24(sp)
    800045d8:	01013403          	ld	s0,16(sp)
    800045dc:	00813483          	ld	s1,8(sp)
    800045e0:	00013903          	ld	s2,0(sp)
    800045e4:	02010113          	addi	sp,sp,32
    800045e8:	00008067          	ret

00000000800045ec <_Z20Threads_CPP_API_testv>:


void Threads_CPP_API_test() {
    800045ec:	fc010113          	addi	sp,sp,-64
    800045f0:	02113c23          	sd	ra,56(sp)
    800045f4:	02813823          	sd	s0,48(sp)
    800045f8:	02913423          	sd	s1,40(sp)
    800045fc:	03213023          	sd	s2,32(sp)
    80004600:	04010413          	addi	s0,sp,64
    Thread* threads[4];

    threads[0] = new WorkerA();
    80004604:	02000513          	li	a0,32
    80004608:	00002097          	auipc	ra,0x2
    8000460c:	bb4080e7          	jalr	-1100(ra) # 800061bc <_Znwm>
    80004610:	00050493          	mv	s1,a0
    WorkerA():Thread() {}
    80004614:	00002097          	auipc	ra,0x2
    80004618:	cf8080e7          	jalr	-776(ra) # 8000630c <_ZN6ThreadC1Ev>
    8000461c:	00005797          	auipc	a5,0x5
    80004620:	f6c78793          	addi	a5,a5,-148 # 80009588 <_ZTV7WorkerA+0x10>
    80004624:	00f4b023          	sd	a5,0(s1)
    threads[0] = new WorkerA();
    80004628:	fc943023          	sd	s1,-64(s0)
    printString("ThreadA created\n");
    8000462c:	00005517          	auipc	a0,0x5
    80004630:	edc50513          	addi	a0,a0,-292 # 80009508 <_ZTV7ThreadA+0xc0>
    80004634:	fffff097          	auipc	ra,0xfffff
    80004638:	ba8080e7          	jalr	-1112(ra) # 800031dc <_Z11printStringPKc>

    threads[1] = new WorkerB();
    8000463c:	02000513          	li	a0,32
    80004640:	00002097          	auipc	ra,0x2
    80004644:	b7c080e7          	jalr	-1156(ra) # 800061bc <_Znwm>
    80004648:	00050493          	mv	s1,a0
    WorkerB():Thread() {}
    8000464c:	00002097          	auipc	ra,0x2
    80004650:	cc0080e7          	jalr	-832(ra) # 8000630c <_ZN6ThreadC1Ev>
    80004654:	00005797          	auipc	a5,0x5
    80004658:	f5c78793          	addi	a5,a5,-164 # 800095b0 <_ZTV7WorkerB+0x10>
    8000465c:	00f4b023          	sd	a5,0(s1)
    threads[1] = new WorkerB();
    80004660:	fc943423          	sd	s1,-56(s0)
    printString("ThreadB created\n");
    80004664:	00005517          	auipc	a0,0x5
    80004668:	ebc50513          	addi	a0,a0,-324 # 80009520 <_ZTV7ThreadA+0xd8>
    8000466c:	fffff097          	auipc	ra,0xfffff
    80004670:	b70080e7          	jalr	-1168(ra) # 800031dc <_Z11printStringPKc>

    threads[2] = new WorkerC();
    80004674:	02000513          	li	a0,32
    80004678:	00002097          	auipc	ra,0x2
    8000467c:	b44080e7          	jalr	-1212(ra) # 800061bc <_Znwm>
    80004680:	00050493          	mv	s1,a0
    WorkerC():Thread() {}
    80004684:	00002097          	auipc	ra,0x2
    80004688:	c88080e7          	jalr	-888(ra) # 8000630c <_ZN6ThreadC1Ev>
    8000468c:	00005797          	auipc	a5,0x5
    80004690:	f4c78793          	addi	a5,a5,-180 # 800095d8 <_ZTV7WorkerC+0x10>
    80004694:	00f4b023          	sd	a5,0(s1)
    threads[2] = new WorkerC();
    80004698:	fc943823          	sd	s1,-48(s0)
    printString("ThreadC created\n");
    8000469c:	00005517          	auipc	a0,0x5
    800046a0:	e9c50513          	addi	a0,a0,-356 # 80009538 <_ZTV7ThreadA+0xf0>
    800046a4:	fffff097          	auipc	ra,0xfffff
    800046a8:	b38080e7          	jalr	-1224(ra) # 800031dc <_Z11printStringPKc>

    threads[3] = new WorkerD();
    800046ac:	02000513          	li	a0,32
    800046b0:	00002097          	auipc	ra,0x2
    800046b4:	b0c080e7          	jalr	-1268(ra) # 800061bc <_Znwm>
    800046b8:	00050493          	mv	s1,a0
    WorkerD():Thread() {}
    800046bc:	00002097          	auipc	ra,0x2
    800046c0:	c50080e7          	jalr	-944(ra) # 8000630c <_ZN6ThreadC1Ev>
    800046c4:	00005797          	auipc	a5,0x5
    800046c8:	f3c78793          	addi	a5,a5,-196 # 80009600 <_ZTV7WorkerD+0x10>
    800046cc:	00f4b023          	sd	a5,0(s1)
    threads[3] = new WorkerD();
    800046d0:	fc943c23          	sd	s1,-40(s0)
    printString("ThreadD created\n");
    800046d4:	00005517          	auipc	a0,0x5
    800046d8:	e7c50513          	addi	a0,a0,-388 # 80009550 <_ZTV7ThreadA+0x108>
    800046dc:	fffff097          	auipc	ra,0xfffff
    800046e0:	b00080e7          	jalr	-1280(ra) # 800031dc <_Z11printStringPKc>

    for(int i=0; i<4; i++) {
    800046e4:	00000493          	li	s1,0
    800046e8:	00300793          	li	a5,3
    800046ec:	0297c663          	blt	a5,s1,80004718 <_Z20Threads_CPP_API_testv+0x12c>
        threads[i]->start();
    800046f0:	00349793          	slli	a5,s1,0x3
    800046f4:	fe040713          	addi	a4,s0,-32
    800046f8:	00f707b3          	add	a5,a4,a5
    800046fc:	fe07b503          	ld	a0,-32(a5)
    80004700:	00002097          	auipc	ra,0x2
    80004704:	c44080e7          	jalr	-956(ra) # 80006344 <_ZN6Thread5startEv>
    for(int i=0; i<4; i++) {
    80004708:	0014849b          	addiw	s1,s1,1
    8000470c:	fddff06f          	j	800046e8 <_Z20Threads_CPP_API_testv+0xfc>
    }

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        Thread::dispatch();
    80004710:	00002097          	auipc	ra,0x2
    80004714:	c68080e7          	jalr	-920(ra) # 80006378 <_ZN6Thread8dispatchEv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80004718:	00007797          	auipc	a5,0x7
    8000471c:	58d7c783          	lbu	a5,1421(a5) # 8000bca5 <_ZL9finishedA>
    80004720:	fe0788e3          	beqz	a5,80004710 <_Z20Threads_CPP_API_testv+0x124>
    80004724:	00007797          	auipc	a5,0x7
    80004728:	5807c783          	lbu	a5,1408(a5) # 8000bca4 <_ZL9finishedB>
    8000472c:	fe0782e3          	beqz	a5,80004710 <_Z20Threads_CPP_API_testv+0x124>
    80004730:	00007797          	auipc	a5,0x7
    80004734:	5737c783          	lbu	a5,1395(a5) # 8000bca3 <_ZL9finishedC>
    80004738:	fc078ce3          	beqz	a5,80004710 <_Z20Threads_CPP_API_testv+0x124>
    8000473c:	00007797          	auipc	a5,0x7
    80004740:	5667c783          	lbu	a5,1382(a5) # 8000bca2 <_ZL9finishedD>
    80004744:	fc0786e3          	beqz	a5,80004710 <_Z20Threads_CPP_API_testv+0x124>
    80004748:	fc040493          	addi	s1,s0,-64
    8000474c:	0080006f          	j	80004754 <_Z20Threads_CPP_API_testv+0x168>
    }

    for (auto thread: threads) { delete thread; }
    80004750:	00848493          	addi	s1,s1,8
    80004754:	fe040793          	addi	a5,s0,-32
    80004758:	08f48663          	beq	s1,a5,800047e4 <_Z20Threads_CPP_API_testv+0x1f8>
    8000475c:	0004b503          	ld	a0,0(s1)
    80004760:	fe0508e3          	beqz	a0,80004750 <_Z20Threads_CPP_API_testv+0x164>
    80004764:	00053783          	ld	a5,0(a0)
    80004768:	0107b783          	ld	a5,16(a5)
    8000476c:	000780e7          	jalr	a5
    80004770:	fe1ff06f          	j	80004750 <_Z20Threads_CPP_API_testv+0x164>
    threads[0] = new WorkerA();
    80004774:	00050913          	mv	s2,a0
    80004778:	00048513          	mv	a0,s1
    8000477c:	00002097          	auipc	ra,0x2
    80004780:	a90080e7          	jalr	-1392(ra) # 8000620c <_ZdlPv>
    80004784:	00090513          	mv	a0,s2
    80004788:	00008097          	auipc	ra,0x8
    8000478c:	660080e7          	jalr	1632(ra) # 8000cde8 <_Unwind_Resume>
    threads[1] = new WorkerB();
    80004790:	00050913          	mv	s2,a0
    80004794:	00048513          	mv	a0,s1
    80004798:	00002097          	auipc	ra,0x2
    8000479c:	a74080e7          	jalr	-1420(ra) # 8000620c <_ZdlPv>
    800047a0:	00090513          	mv	a0,s2
    800047a4:	00008097          	auipc	ra,0x8
    800047a8:	644080e7          	jalr	1604(ra) # 8000cde8 <_Unwind_Resume>
    threads[2] = new WorkerC();
    800047ac:	00050913          	mv	s2,a0
    800047b0:	00048513          	mv	a0,s1
    800047b4:	00002097          	auipc	ra,0x2
    800047b8:	a58080e7          	jalr	-1448(ra) # 8000620c <_ZdlPv>
    800047bc:	00090513          	mv	a0,s2
    800047c0:	00008097          	auipc	ra,0x8
    800047c4:	628080e7          	jalr	1576(ra) # 8000cde8 <_Unwind_Resume>
    threads[3] = new WorkerD();
    800047c8:	00050913          	mv	s2,a0
    800047cc:	00048513          	mv	a0,s1
    800047d0:	00002097          	auipc	ra,0x2
    800047d4:	a3c080e7          	jalr	-1476(ra) # 8000620c <_ZdlPv>
    800047d8:	00090513          	mv	a0,s2
    800047dc:	00008097          	auipc	ra,0x8
    800047e0:	60c080e7          	jalr	1548(ra) # 8000cde8 <_Unwind_Resume>
}
    800047e4:	03813083          	ld	ra,56(sp)
    800047e8:	03013403          	ld	s0,48(sp)
    800047ec:	02813483          	ld	s1,40(sp)
    800047f0:	02013903          	ld	s2,32(sp)
    800047f4:	04010113          	addi	sp,sp,64
    800047f8:	00008067          	ret

00000000800047fc <_ZN7WorkerAD1Ev>:
class WorkerA: public Thread {
    800047fc:	ff010113          	addi	sp,sp,-16
    80004800:	00113423          	sd	ra,8(sp)
    80004804:	00813023          	sd	s0,0(sp)
    80004808:	01010413          	addi	s0,sp,16
    8000480c:	00005797          	auipc	a5,0x5
    80004810:	d7c78793          	addi	a5,a5,-644 # 80009588 <_ZTV7WorkerA+0x10>
    80004814:	00f53023          	sd	a5,0(a0)
    80004818:	00002097          	auipc	ra,0x2
    8000481c:	91c080e7          	jalr	-1764(ra) # 80006134 <_ZN6ThreadD1Ev>
    80004820:	00813083          	ld	ra,8(sp)
    80004824:	00013403          	ld	s0,0(sp)
    80004828:	01010113          	addi	sp,sp,16
    8000482c:	00008067          	ret

0000000080004830 <_ZN7WorkerAD0Ev>:
    80004830:	fe010113          	addi	sp,sp,-32
    80004834:	00113c23          	sd	ra,24(sp)
    80004838:	00813823          	sd	s0,16(sp)
    8000483c:	00913423          	sd	s1,8(sp)
    80004840:	02010413          	addi	s0,sp,32
    80004844:	00050493          	mv	s1,a0
    80004848:	00005797          	auipc	a5,0x5
    8000484c:	d4078793          	addi	a5,a5,-704 # 80009588 <_ZTV7WorkerA+0x10>
    80004850:	00f53023          	sd	a5,0(a0)
    80004854:	00002097          	auipc	ra,0x2
    80004858:	8e0080e7          	jalr	-1824(ra) # 80006134 <_ZN6ThreadD1Ev>
    8000485c:	00048513          	mv	a0,s1
    80004860:	00002097          	auipc	ra,0x2
    80004864:	9ac080e7          	jalr	-1620(ra) # 8000620c <_ZdlPv>
    80004868:	01813083          	ld	ra,24(sp)
    8000486c:	01013403          	ld	s0,16(sp)
    80004870:	00813483          	ld	s1,8(sp)
    80004874:	02010113          	addi	sp,sp,32
    80004878:	00008067          	ret

000000008000487c <_ZN7WorkerBD1Ev>:
class WorkerB: public Thread {
    8000487c:	ff010113          	addi	sp,sp,-16
    80004880:	00113423          	sd	ra,8(sp)
    80004884:	00813023          	sd	s0,0(sp)
    80004888:	01010413          	addi	s0,sp,16
    8000488c:	00005797          	auipc	a5,0x5
    80004890:	d2478793          	addi	a5,a5,-732 # 800095b0 <_ZTV7WorkerB+0x10>
    80004894:	00f53023          	sd	a5,0(a0)
    80004898:	00002097          	auipc	ra,0x2
    8000489c:	89c080e7          	jalr	-1892(ra) # 80006134 <_ZN6ThreadD1Ev>
    800048a0:	00813083          	ld	ra,8(sp)
    800048a4:	00013403          	ld	s0,0(sp)
    800048a8:	01010113          	addi	sp,sp,16
    800048ac:	00008067          	ret

00000000800048b0 <_ZN7WorkerBD0Ev>:
    800048b0:	fe010113          	addi	sp,sp,-32
    800048b4:	00113c23          	sd	ra,24(sp)
    800048b8:	00813823          	sd	s0,16(sp)
    800048bc:	00913423          	sd	s1,8(sp)
    800048c0:	02010413          	addi	s0,sp,32
    800048c4:	00050493          	mv	s1,a0
    800048c8:	00005797          	auipc	a5,0x5
    800048cc:	ce878793          	addi	a5,a5,-792 # 800095b0 <_ZTV7WorkerB+0x10>
    800048d0:	00f53023          	sd	a5,0(a0)
    800048d4:	00002097          	auipc	ra,0x2
    800048d8:	860080e7          	jalr	-1952(ra) # 80006134 <_ZN6ThreadD1Ev>
    800048dc:	00048513          	mv	a0,s1
    800048e0:	00002097          	auipc	ra,0x2
    800048e4:	92c080e7          	jalr	-1748(ra) # 8000620c <_ZdlPv>
    800048e8:	01813083          	ld	ra,24(sp)
    800048ec:	01013403          	ld	s0,16(sp)
    800048f0:	00813483          	ld	s1,8(sp)
    800048f4:	02010113          	addi	sp,sp,32
    800048f8:	00008067          	ret

00000000800048fc <_ZN7WorkerCD1Ev>:
class WorkerC: public Thread {
    800048fc:	ff010113          	addi	sp,sp,-16
    80004900:	00113423          	sd	ra,8(sp)
    80004904:	00813023          	sd	s0,0(sp)
    80004908:	01010413          	addi	s0,sp,16
    8000490c:	00005797          	auipc	a5,0x5
    80004910:	ccc78793          	addi	a5,a5,-820 # 800095d8 <_ZTV7WorkerC+0x10>
    80004914:	00f53023          	sd	a5,0(a0)
    80004918:	00002097          	auipc	ra,0x2
    8000491c:	81c080e7          	jalr	-2020(ra) # 80006134 <_ZN6ThreadD1Ev>
    80004920:	00813083          	ld	ra,8(sp)
    80004924:	00013403          	ld	s0,0(sp)
    80004928:	01010113          	addi	sp,sp,16
    8000492c:	00008067          	ret

0000000080004930 <_ZN7WorkerCD0Ev>:
    80004930:	fe010113          	addi	sp,sp,-32
    80004934:	00113c23          	sd	ra,24(sp)
    80004938:	00813823          	sd	s0,16(sp)
    8000493c:	00913423          	sd	s1,8(sp)
    80004940:	02010413          	addi	s0,sp,32
    80004944:	00050493          	mv	s1,a0
    80004948:	00005797          	auipc	a5,0x5
    8000494c:	c9078793          	addi	a5,a5,-880 # 800095d8 <_ZTV7WorkerC+0x10>
    80004950:	00f53023          	sd	a5,0(a0)
    80004954:	00001097          	auipc	ra,0x1
    80004958:	7e0080e7          	jalr	2016(ra) # 80006134 <_ZN6ThreadD1Ev>
    8000495c:	00048513          	mv	a0,s1
    80004960:	00002097          	auipc	ra,0x2
    80004964:	8ac080e7          	jalr	-1876(ra) # 8000620c <_ZdlPv>
    80004968:	01813083          	ld	ra,24(sp)
    8000496c:	01013403          	ld	s0,16(sp)
    80004970:	00813483          	ld	s1,8(sp)
    80004974:	02010113          	addi	sp,sp,32
    80004978:	00008067          	ret

000000008000497c <_ZN7WorkerDD1Ev>:
class WorkerD: public Thread {
    8000497c:	ff010113          	addi	sp,sp,-16
    80004980:	00113423          	sd	ra,8(sp)
    80004984:	00813023          	sd	s0,0(sp)
    80004988:	01010413          	addi	s0,sp,16
    8000498c:	00005797          	auipc	a5,0x5
    80004990:	c7478793          	addi	a5,a5,-908 # 80009600 <_ZTV7WorkerD+0x10>
    80004994:	00f53023          	sd	a5,0(a0)
    80004998:	00001097          	auipc	ra,0x1
    8000499c:	79c080e7          	jalr	1948(ra) # 80006134 <_ZN6ThreadD1Ev>
    800049a0:	00813083          	ld	ra,8(sp)
    800049a4:	00013403          	ld	s0,0(sp)
    800049a8:	01010113          	addi	sp,sp,16
    800049ac:	00008067          	ret

00000000800049b0 <_ZN7WorkerDD0Ev>:
    800049b0:	fe010113          	addi	sp,sp,-32
    800049b4:	00113c23          	sd	ra,24(sp)
    800049b8:	00813823          	sd	s0,16(sp)
    800049bc:	00913423          	sd	s1,8(sp)
    800049c0:	02010413          	addi	s0,sp,32
    800049c4:	00050493          	mv	s1,a0
    800049c8:	00005797          	auipc	a5,0x5
    800049cc:	c3878793          	addi	a5,a5,-968 # 80009600 <_ZTV7WorkerD+0x10>
    800049d0:	00f53023          	sd	a5,0(a0)
    800049d4:	00001097          	auipc	ra,0x1
    800049d8:	760080e7          	jalr	1888(ra) # 80006134 <_ZN6ThreadD1Ev>
    800049dc:	00048513          	mv	a0,s1
    800049e0:	00002097          	auipc	ra,0x2
    800049e4:	82c080e7          	jalr	-2004(ra) # 8000620c <_ZdlPv>
    800049e8:	01813083          	ld	ra,24(sp)
    800049ec:	01013403          	ld	s0,16(sp)
    800049f0:	00813483          	ld	s1,8(sp)
    800049f4:	02010113          	addi	sp,sp,32
    800049f8:	00008067          	ret

00000000800049fc <_ZN7WorkerA3runEv>:
    void run() override {
    800049fc:	ff010113          	addi	sp,sp,-16
    80004a00:	00113423          	sd	ra,8(sp)
    80004a04:	00813023          	sd	s0,0(sp)
    80004a08:	01010413          	addi	s0,sp,16
        workerBodyA(nullptr);
    80004a0c:	00000593          	li	a1,0
    80004a10:	fffff097          	auipc	ra,0xfffff
    80004a14:	774080e7          	jalr	1908(ra) # 80004184 <_ZN7WorkerA11workerBodyAEPv>
    }
    80004a18:	00813083          	ld	ra,8(sp)
    80004a1c:	00013403          	ld	s0,0(sp)
    80004a20:	01010113          	addi	sp,sp,16
    80004a24:	00008067          	ret

0000000080004a28 <_ZN7WorkerB3runEv>:
    void run() override {
    80004a28:	ff010113          	addi	sp,sp,-16
    80004a2c:	00113423          	sd	ra,8(sp)
    80004a30:	00813023          	sd	s0,0(sp)
    80004a34:	01010413          	addi	s0,sp,16
        workerBodyB(nullptr);
    80004a38:	00000593          	li	a1,0
    80004a3c:	00000097          	auipc	ra,0x0
    80004a40:	814080e7          	jalr	-2028(ra) # 80004250 <_ZN7WorkerB11workerBodyBEPv>
    }
    80004a44:	00813083          	ld	ra,8(sp)
    80004a48:	00013403          	ld	s0,0(sp)
    80004a4c:	01010113          	addi	sp,sp,16
    80004a50:	00008067          	ret

0000000080004a54 <_ZN7WorkerC3runEv>:
    void run() override {
    80004a54:	ff010113          	addi	sp,sp,-16
    80004a58:	00113423          	sd	ra,8(sp)
    80004a5c:	00813023          	sd	s0,0(sp)
    80004a60:	01010413          	addi	s0,sp,16
        workerBodyC(nullptr);
    80004a64:	00000593          	li	a1,0
    80004a68:	00000097          	auipc	ra,0x0
    80004a6c:	8bc080e7          	jalr	-1860(ra) # 80004324 <_ZN7WorkerC11workerBodyCEPv>
    }
    80004a70:	00813083          	ld	ra,8(sp)
    80004a74:	00013403          	ld	s0,0(sp)
    80004a78:	01010113          	addi	sp,sp,16
    80004a7c:	00008067          	ret

0000000080004a80 <_ZN7WorkerD3runEv>:
    void run() override {
    80004a80:	ff010113          	addi	sp,sp,-16
    80004a84:	00113423          	sd	ra,8(sp)
    80004a88:	00813023          	sd	s0,0(sp)
    80004a8c:	01010413          	addi	s0,sp,16
        workerBodyD(nullptr);
    80004a90:	00000593          	li	a1,0
    80004a94:	00000097          	auipc	ra,0x0
    80004a98:	a10080e7          	jalr	-1520(ra) # 800044a4 <_ZN7WorkerD11workerBodyDEPv>
    }
    80004a9c:	00813083          	ld	ra,8(sp)
    80004aa0:	00013403          	ld	s0,0(sp)
    80004aa4:	01010113          	addi	sp,sp,16
    80004aa8:	00008067          	ret

0000000080004aac <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80004aac:	fe010113          	addi	sp,sp,-32
    80004ab0:	00113c23          	sd	ra,24(sp)
    80004ab4:	00813823          	sd	s0,16(sp)
    80004ab8:	00913423          	sd	s1,8(sp)
    80004abc:	01213023          	sd	s2,0(sp)
    80004ac0:	02010413          	addi	s0,sp,32
    80004ac4:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80004ac8:	00100793          	li	a5,1
    80004acc:	02a7f863          	bgeu	a5,a0,80004afc <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80004ad0:	00a00793          	li	a5,10
    80004ad4:	02f577b3          	remu	a5,a0,a5
    80004ad8:	02078e63          	beqz	a5,80004b14 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    80004adc:	fff48513          	addi	a0,s1,-1
    80004ae0:	00000097          	auipc	ra,0x0
    80004ae4:	fcc080e7          	jalr	-52(ra) # 80004aac <_ZL9fibonaccim>
    80004ae8:	00050913          	mv	s2,a0
    80004aec:	ffe48513          	addi	a0,s1,-2
    80004af0:	00000097          	auipc	ra,0x0
    80004af4:	fbc080e7          	jalr	-68(ra) # 80004aac <_ZL9fibonaccim>
    80004af8:	00a90533          	add	a0,s2,a0
}
    80004afc:	01813083          	ld	ra,24(sp)
    80004b00:	01013403          	ld	s0,16(sp)
    80004b04:	00813483          	ld	s1,8(sp)
    80004b08:	00013903          	ld	s2,0(sp)
    80004b0c:	02010113          	addi	sp,sp,32
    80004b10:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    80004b14:	00001097          	auipc	ra,0x1
    80004b18:	4c8080e7          	jalr	1224(ra) # 80005fdc <_Z15thread_dispatchv>
    80004b1c:	fc1ff06f          	j	80004adc <_ZL9fibonaccim+0x30>

0000000080004b20 <_ZL11workerBodyDPv>:
    printString("A finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    80004b20:	fe010113          	addi	sp,sp,-32
    80004b24:	00113c23          	sd	ra,24(sp)
    80004b28:	00813823          	sd	s0,16(sp)
    80004b2c:	00913423          	sd	s1,8(sp)
    80004b30:	01213023          	sd	s2,0(sp)
    80004b34:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80004b38:	00a00493          	li	s1,10
    80004b3c:	0400006f          	j	80004b7c <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80004b40:	00005517          	auipc	a0,0x5
    80004b44:	93050513          	addi	a0,a0,-1744 # 80009470 <_ZTV7ThreadA+0x28>
    80004b48:	ffffe097          	auipc	ra,0xffffe
    80004b4c:	694080e7          	jalr	1684(ra) # 800031dc <_Z11printStringPKc>
    80004b50:	00000613          	li	a2,0
    80004b54:	00a00593          	li	a1,10
    80004b58:	00048513          	mv	a0,s1
    80004b5c:	fffff097          	auipc	ra,0xfffff
    80004b60:	830080e7          	jalr	-2000(ra) # 8000338c <_Z8printIntiii>
    80004b64:	00004517          	auipc	a0,0x4
    80004b68:	6ec50513          	addi	a0,a0,1772 # 80009250 <_ZTV12ConsumerSync+0x68>
    80004b6c:	ffffe097          	auipc	ra,0xffffe
    80004b70:	670080e7          	jalr	1648(ra) # 800031dc <_Z11printStringPKc>
    for (; i < 13; i++) {
    80004b74:	0014849b          	addiw	s1,s1,1
    80004b78:	0ff4f493          	andi	s1,s1,255
    80004b7c:	00c00793          	li	a5,12
    80004b80:	fc97f0e3          	bgeu	a5,s1,80004b40 <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    80004b84:	00005517          	auipc	a0,0x5
    80004b88:	8f450513          	addi	a0,a0,-1804 # 80009478 <_ZTV7ThreadA+0x30>
    80004b8c:	ffffe097          	auipc	ra,0xffffe
    80004b90:	650080e7          	jalr	1616(ra) # 800031dc <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80004b94:	00500313          	li	t1,5
    thread_dispatch();
    80004b98:	00001097          	auipc	ra,0x1
    80004b9c:	444080e7          	jalr	1092(ra) # 80005fdc <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    80004ba0:	01000513          	li	a0,16
    80004ba4:	00000097          	auipc	ra,0x0
    80004ba8:	f08080e7          	jalr	-248(ra) # 80004aac <_ZL9fibonaccim>
    80004bac:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80004bb0:	00005517          	auipc	a0,0x5
    80004bb4:	8d850513          	addi	a0,a0,-1832 # 80009488 <_ZTV7ThreadA+0x40>
    80004bb8:	ffffe097          	auipc	ra,0xffffe
    80004bbc:	624080e7          	jalr	1572(ra) # 800031dc <_Z11printStringPKc>
    80004bc0:	00000613          	li	a2,0
    80004bc4:	00a00593          	li	a1,10
    80004bc8:	0009051b          	sext.w	a0,s2
    80004bcc:	ffffe097          	auipc	ra,0xffffe
    80004bd0:	7c0080e7          	jalr	1984(ra) # 8000338c <_Z8printIntiii>
    80004bd4:	00004517          	auipc	a0,0x4
    80004bd8:	67c50513          	addi	a0,a0,1660 # 80009250 <_ZTV12ConsumerSync+0x68>
    80004bdc:	ffffe097          	auipc	ra,0xffffe
    80004be0:	600080e7          	jalr	1536(ra) # 800031dc <_Z11printStringPKc>
    80004be4:	0400006f          	j	80004c24 <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80004be8:	00005517          	auipc	a0,0x5
    80004bec:	88850513          	addi	a0,a0,-1912 # 80009470 <_ZTV7ThreadA+0x28>
    80004bf0:	ffffe097          	auipc	ra,0xffffe
    80004bf4:	5ec080e7          	jalr	1516(ra) # 800031dc <_Z11printStringPKc>
    80004bf8:	00000613          	li	a2,0
    80004bfc:	00a00593          	li	a1,10
    80004c00:	00048513          	mv	a0,s1
    80004c04:	ffffe097          	auipc	ra,0xffffe
    80004c08:	788080e7          	jalr	1928(ra) # 8000338c <_Z8printIntiii>
    80004c0c:	00004517          	auipc	a0,0x4
    80004c10:	64450513          	addi	a0,a0,1604 # 80009250 <_ZTV12ConsumerSync+0x68>
    80004c14:	ffffe097          	auipc	ra,0xffffe
    80004c18:	5c8080e7          	jalr	1480(ra) # 800031dc <_Z11printStringPKc>
    for (; i < 16; i++) {
    80004c1c:	0014849b          	addiw	s1,s1,1
    80004c20:	0ff4f493          	andi	s1,s1,255
    80004c24:	00f00793          	li	a5,15
    80004c28:	fc97f0e3          	bgeu	a5,s1,80004be8 <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    80004c2c:	00005517          	auipc	a0,0x5
    80004c30:	86c50513          	addi	a0,a0,-1940 # 80009498 <_ZTV7ThreadA+0x50>
    80004c34:	ffffe097          	auipc	ra,0xffffe
    80004c38:	5a8080e7          	jalr	1448(ra) # 800031dc <_Z11printStringPKc>
    finishedD = true;
    80004c3c:	00100793          	li	a5,1
    80004c40:	00007717          	auipc	a4,0x7
    80004c44:	06f70323          	sb	a5,102(a4) # 8000bca6 <_ZL9finishedD>
    thread_dispatch();
    80004c48:	00001097          	auipc	ra,0x1
    80004c4c:	394080e7          	jalr	916(ra) # 80005fdc <_Z15thread_dispatchv>
}
    80004c50:	01813083          	ld	ra,24(sp)
    80004c54:	01013403          	ld	s0,16(sp)
    80004c58:	00813483          	ld	s1,8(sp)
    80004c5c:	00013903          	ld	s2,0(sp)
    80004c60:	02010113          	addi	sp,sp,32
    80004c64:	00008067          	ret

0000000080004c68 <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    80004c68:	fe010113          	addi	sp,sp,-32
    80004c6c:	00113c23          	sd	ra,24(sp)
    80004c70:	00813823          	sd	s0,16(sp)
    80004c74:	00913423          	sd	s1,8(sp)
    80004c78:	01213023          	sd	s2,0(sp)
    80004c7c:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80004c80:	00000493          	li	s1,0
    80004c84:	0400006f          	j	80004cc4 <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    80004c88:	00005517          	auipc	a0,0x5
    80004c8c:	82050513          	addi	a0,a0,-2016 # 800094a8 <_ZTV7ThreadA+0x60>
    80004c90:	ffffe097          	auipc	ra,0xffffe
    80004c94:	54c080e7          	jalr	1356(ra) # 800031dc <_Z11printStringPKc>
    80004c98:	00000613          	li	a2,0
    80004c9c:	00a00593          	li	a1,10
    80004ca0:	00048513          	mv	a0,s1
    80004ca4:	ffffe097          	auipc	ra,0xffffe
    80004ca8:	6e8080e7          	jalr	1768(ra) # 8000338c <_Z8printIntiii>
    80004cac:	00004517          	auipc	a0,0x4
    80004cb0:	5a450513          	addi	a0,a0,1444 # 80009250 <_ZTV12ConsumerSync+0x68>
    80004cb4:	ffffe097          	auipc	ra,0xffffe
    80004cb8:	528080e7          	jalr	1320(ra) # 800031dc <_Z11printStringPKc>
    for (; i < 3; i++) {
    80004cbc:	0014849b          	addiw	s1,s1,1
    80004cc0:	0ff4f493          	andi	s1,s1,255
    80004cc4:	00200793          	li	a5,2
    80004cc8:	fc97f0e3          	bgeu	a5,s1,80004c88 <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    80004ccc:	00004517          	auipc	a0,0x4
    80004cd0:	7e450513          	addi	a0,a0,2020 # 800094b0 <_ZTV7ThreadA+0x68>
    80004cd4:	ffffe097          	auipc	ra,0xffffe
    80004cd8:	508080e7          	jalr	1288(ra) # 800031dc <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80004cdc:	00700313          	li	t1,7
    thread_dispatch();
    80004ce0:	00001097          	auipc	ra,0x1
    80004ce4:	2fc080e7          	jalr	764(ra) # 80005fdc <_Z15thread_dispatchv>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80004ce8:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    80004cec:	00004517          	auipc	a0,0x4
    80004cf0:	7d450513          	addi	a0,a0,2004 # 800094c0 <_ZTV7ThreadA+0x78>
    80004cf4:	ffffe097          	auipc	ra,0xffffe
    80004cf8:	4e8080e7          	jalr	1256(ra) # 800031dc <_Z11printStringPKc>
    80004cfc:	00000613          	li	a2,0
    80004d00:	00a00593          	li	a1,10
    80004d04:	0009051b          	sext.w	a0,s2
    80004d08:	ffffe097          	auipc	ra,0xffffe
    80004d0c:	684080e7          	jalr	1668(ra) # 8000338c <_Z8printIntiii>
    80004d10:	00004517          	auipc	a0,0x4
    80004d14:	54050513          	addi	a0,a0,1344 # 80009250 <_ZTV12ConsumerSync+0x68>
    80004d18:	ffffe097          	auipc	ra,0xffffe
    80004d1c:	4c4080e7          	jalr	1220(ra) # 800031dc <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    80004d20:	00c00513          	li	a0,12
    80004d24:	00000097          	auipc	ra,0x0
    80004d28:	d88080e7          	jalr	-632(ra) # 80004aac <_ZL9fibonaccim>
    80004d2c:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80004d30:	00004517          	auipc	a0,0x4
    80004d34:	79850513          	addi	a0,a0,1944 # 800094c8 <_ZTV7ThreadA+0x80>
    80004d38:	ffffe097          	auipc	ra,0xffffe
    80004d3c:	4a4080e7          	jalr	1188(ra) # 800031dc <_Z11printStringPKc>
    80004d40:	00000613          	li	a2,0
    80004d44:	00a00593          	li	a1,10
    80004d48:	0009051b          	sext.w	a0,s2
    80004d4c:	ffffe097          	auipc	ra,0xffffe
    80004d50:	640080e7          	jalr	1600(ra) # 8000338c <_Z8printIntiii>
    80004d54:	00004517          	auipc	a0,0x4
    80004d58:	4fc50513          	addi	a0,a0,1276 # 80009250 <_ZTV12ConsumerSync+0x68>
    80004d5c:	ffffe097          	auipc	ra,0xffffe
    80004d60:	480080e7          	jalr	1152(ra) # 800031dc <_Z11printStringPKc>
    80004d64:	0400006f          	j	80004da4 <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    80004d68:	00004517          	auipc	a0,0x4
    80004d6c:	74050513          	addi	a0,a0,1856 # 800094a8 <_ZTV7ThreadA+0x60>
    80004d70:	ffffe097          	auipc	ra,0xffffe
    80004d74:	46c080e7          	jalr	1132(ra) # 800031dc <_Z11printStringPKc>
    80004d78:	00000613          	li	a2,0
    80004d7c:	00a00593          	li	a1,10
    80004d80:	00048513          	mv	a0,s1
    80004d84:	ffffe097          	auipc	ra,0xffffe
    80004d88:	608080e7          	jalr	1544(ra) # 8000338c <_Z8printIntiii>
    80004d8c:	00004517          	auipc	a0,0x4
    80004d90:	4c450513          	addi	a0,a0,1220 # 80009250 <_ZTV12ConsumerSync+0x68>
    80004d94:	ffffe097          	auipc	ra,0xffffe
    80004d98:	448080e7          	jalr	1096(ra) # 800031dc <_Z11printStringPKc>
    for (; i < 6; i++) {
    80004d9c:	0014849b          	addiw	s1,s1,1
    80004da0:	0ff4f493          	andi	s1,s1,255
    80004da4:	00500793          	li	a5,5
    80004da8:	fc97f0e3          	bgeu	a5,s1,80004d68 <_ZL11workerBodyCPv+0x100>
    printString("A finished!\n");
    80004dac:	00004517          	auipc	a0,0x4
    80004db0:	72c50513          	addi	a0,a0,1836 # 800094d8 <_ZTV7ThreadA+0x90>
    80004db4:	ffffe097          	auipc	ra,0xffffe
    80004db8:	428080e7          	jalr	1064(ra) # 800031dc <_Z11printStringPKc>
    finishedC = true;
    80004dbc:	00100793          	li	a5,1
    80004dc0:	00007717          	auipc	a4,0x7
    80004dc4:	eef703a3          	sb	a5,-281(a4) # 8000bca7 <_ZL9finishedC>
    thread_dispatch();
    80004dc8:	00001097          	auipc	ra,0x1
    80004dcc:	214080e7          	jalr	532(ra) # 80005fdc <_Z15thread_dispatchv>
}
    80004dd0:	01813083          	ld	ra,24(sp)
    80004dd4:	01013403          	ld	s0,16(sp)
    80004dd8:	00813483          	ld	s1,8(sp)
    80004ddc:	00013903          	ld	s2,0(sp)
    80004de0:	02010113          	addi	sp,sp,32
    80004de4:	00008067          	ret

0000000080004de8 <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    80004de8:	fe010113          	addi	sp,sp,-32
    80004dec:	00113c23          	sd	ra,24(sp)
    80004df0:	00813823          	sd	s0,16(sp)
    80004df4:	00913423          	sd	s1,8(sp)
    80004df8:	01213023          	sd	s2,0(sp)
    80004dfc:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80004e00:	00000913          	li	s2,0
    80004e04:	0380006f          	j	80004e3c <_ZL11workerBodyBPv+0x54>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004e08:	00170713          	addi	a4,a4,1
    80004e0c:	000077b7          	lui	a5,0x7
    80004e10:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80004e14:	fee7fae3          	bgeu	a5,a4,80004e08 <_ZL11workerBodyBPv+0x20>
            thread_dispatch();
    80004e18:	00001097          	auipc	ra,0x1
    80004e1c:	1c4080e7          	jalr	452(ra) # 80005fdc <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80004e20:	00148493          	addi	s1,s1,1
    80004e24:	000027b7          	lui	a5,0x2
    80004e28:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80004e2c:	0097e663          	bltu	a5,s1,80004e38 <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004e30:	00000713          	li	a4,0
    80004e34:	fd9ff06f          	j	80004e0c <_ZL11workerBodyBPv+0x24>
    for (uint64 i = 0; i < 16; i++) {
    80004e38:	00190913          	addi	s2,s2,1
    80004e3c:	00f00793          	li	a5,15
    80004e40:	0527e063          	bltu	a5,s2,80004e80 <_ZL11workerBodyBPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    80004e44:	00004517          	auipc	a0,0x4
    80004e48:	6a450513          	addi	a0,a0,1700 # 800094e8 <_ZTV7ThreadA+0xa0>
    80004e4c:	ffffe097          	auipc	ra,0xffffe
    80004e50:	390080e7          	jalr	912(ra) # 800031dc <_Z11printStringPKc>
    80004e54:	00000613          	li	a2,0
    80004e58:	00a00593          	li	a1,10
    80004e5c:	0009051b          	sext.w	a0,s2
    80004e60:	ffffe097          	auipc	ra,0xffffe
    80004e64:	52c080e7          	jalr	1324(ra) # 8000338c <_Z8printIntiii>
    80004e68:	00004517          	auipc	a0,0x4
    80004e6c:	3e850513          	addi	a0,a0,1000 # 80009250 <_ZTV12ConsumerSync+0x68>
    80004e70:	ffffe097          	auipc	ra,0xffffe
    80004e74:	36c080e7          	jalr	876(ra) # 800031dc <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80004e78:	00000493          	li	s1,0
    80004e7c:	fa9ff06f          	j	80004e24 <_ZL11workerBodyBPv+0x3c>
    printString("B finished!\n");
    80004e80:	00004517          	auipc	a0,0x4
    80004e84:	67050513          	addi	a0,a0,1648 # 800094f0 <_ZTV7ThreadA+0xa8>
    80004e88:	ffffe097          	auipc	ra,0xffffe
    80004e8c:	354080e7          	jalr	852(ra) # 800031dc <_Z11printStringPKc>
    finishedB = true;
    80004e90:	00100793          	li	a5,1
    80004e94:	00007717          	auipc	a4,0x7
    80004e98:	e0f70a23          	sb	a5,-492(a4) # 8000bca8 <_ZL9finishedB>
    thread_dispatch();
    80004e9c:	00001097          	auipc	ra,0x1
    80004ea0:	140080e7          	jalr	320(ra) # 80005fdc <_Z15thread_dispatchv>
}
    80004ea4:	01813083          	ld	ra,24(sp)
    80004ea8:	01013403          	ld	s0,16(sp)
    80004eac:	00813483          	ld	s1,8(sp)
    80004eb0:	00013903          	ld	s2,0(sp)
    80004eb4:	02010113          	addi	sp,sp,32
    80004eb8:	00008067          	ret

0000000080004ebc <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    80004ebc:	fe010113          	addi	sp,sp,-32
    80004ec0:	00113c23          	sd	ra,24(sp)
    80004ec4:	00813823          	sd	s0,16(sp)
    80004ec8:	00913423          	sd	s1,8(sp)
    80004ecc:	01213023          	sd	s2,0(sp)
    80004ed0:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80004ed4:	00000913          	li	s2,0
    80004ed8:	0380006f          	j	80004f10 <_ZL11workerBodyAPv+0x54>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004edc:	00170713          	addi	a4,a4,1
    80004ee0:	000077b7          	lui	a5,0x7
    80004ee4:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80004ee8:	fee7fae3          	bgeu	a5,a4,80004edc <_ZL11workerBodyAPv+0x20>
            thread_dispatch();
    80004eec:	00001097          	auipc	ra,0x1
    80004ef0:	0f0080e7          	jalr	240(ra) # 80005fdc <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80004ef4:	00148493          	addi	s1,s1,1
    80004ef8:	000027b7          	lui	a5,0x2
    80004efc:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80004f00:	0097e663          	bltu	a5,s1,80004f0c <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004f04:	00000713          	li	a4,0
    80004f08:	fd9ff06f          	j	80004ee0 <_ZL11workerBodyAPv+0x24>
    for (uint64 i = 0; i < 10; i++) {
    80004f0c:	00190913          	addi	s2,s2,1
    80004f10:	00900793          	li	a5,9
    80004f14:	0527e063          	bltu	a5,s2,80004f54 <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80004f18:	00004517          	auipc	a0,0x4
    80004f1c:	5e850513          	addi	a0,a0,1512 # 80009500 <_ZTV7ThreadA+0xb8>
    80004f20:	ffffe097          	auipc	ra,0xffffe
    80004f24:	2bc080e7          	jalr	700(ra) # 800031dc <_Z11printStringPKc>
    80004f28:	00000613          	li	a2,0
    80004f2c:	00a00593          	li	a1,10
    80004f30:	0009051b          	sext.w	a0,s2
    80004f34:	ffffe097          	auipc	ra,0xffffe
    80004f38:	458080e7          	jalr	1112(ra) # 8000338c <_Z8printIntiii>
    80004f3c:	00004517          	auipc	a0,0x4
    80004f40:	31450513          	addi	a0,a0,788 # 80009250 <_ZTV12ConsumerSync+0x68>
    80004f44:	ffffe097          	auipc	ra,0xffffe
    80004f48:	298080e7          	jalr	664(ra) # 800031dc <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80004f4c:	00000493          	li	s1,0
    80004f50:	fa9ff06f          	j	80004ef8 <_ZL11workerBodyAPv+0x3c>
    printString("A finished!\n");
    80004f54:	00004517          	auipc	a0,0x4
    80004f58:	58450513          	addi	a0,a0,1412 # 800094d8 <_ZTV7ThreadA+0x90>
    80004f5c:	ffffe097          	auipc	ra,0xffffe
    80004f60:	280080e7          	jalr	640(ra) # 800031dc <_Z11printStringPKc>
    finishedA = true;
    80004f64:	00100793          	li	a5,1
    80004f68:	00007717          	auipc	a4,0x7
    80004f6c:	d4f700a3          	sb	a5,-703(a4) # 8000bca9 <_ZL9finishedA>
}
    80004f70:	01813083          	ld	ra,24(sp)
    80004f74:	01013403          	ld	s0,16(sp)
    80004f78:	00813483          	ld	s1,8(sp)
    80004f7c:	00013903          	ld	s2,0(sp)
    80004f80:	02010113          	addi	sp,sp,32
    80004f84:	00008067          	ret

0000000080004f88 <_Z18Threads_C_API_testv>:


void Threads_C_API_test() {
    80004f88:	fd010113          	addi	sp,sp,-48
    80004f8c:	02113423          	sd	ra,40(sp)
    80004f90:	02813023          	sd	s0,32(sp)
    80004f94:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    80004f98:	00000613          	li	a2,0
    80004f9c:	00000597          	auipc	a1,0x0
    80004fa0:	f2058593          	addi	a1,a1,-224 # 80004ebc <_ZL11workerBodyAPv>
    80004fa4:	fd040513          	addi	a0,s0,-48
    80004fa8:	00001097          	auipc	ra,0x1
    80004fac:	f88080e7          	jalr	-120(ra) # 80005f30 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadA created\n");
    80004fb0:	00004517          	auipc	a0,0x4
    80004fb4:	55850513          	addi	a0,a0,1368 # 80009508 <_ZTV7ThreadA+0xc0>
    80004fb8:	ffffe097          	auipc	ra,0xffffe
    80004fbc:	224080e7          	jalr	548(ra) # 800031dc <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    80004fc0:	00000613          	li	a2,0
    80004fc4:	00000597          	auipc	a1,0x0
    80004fc8:	e2458593          	addi	a1,a1,-476 # 80004de8 <_ZL11workerBodyBPv>
    80004fcc:	fd840513          	addi	a0,s0,-40
    80004fd0:	00001097          	auipc	ra,0x1
    80004fd4:	f60080e7          	jalr	-160(ra) # 80005f30 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadB created\n");
    80004fd8:	00004517          	auipc	a0,0x4
    80004fdc:	54850513          	addi	a0,a0,1352 # 80009520 <_ZTV7ThreadA+0xd8>
    80004fe0:	ffffe097          	auipc	ra,0xffffe
    80004fe4:	1fc080e7          	jalr	508(ra) # 800031dc <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    80004fe8:	00000613          	li	a2,0
    80004fec:	00000597          	auipc	a1,0x0
    80004ff0:	c7c58593          	addi	a1,a1,-900 # 80004c68 <_ZL11workerBodyCPv>
    80004ff4:	fe040513          	addi	a0,s0,-32
    80004ff8:	00001097          	auipc	ra,0x1
    80004ffc:	f38080e7          	jalr	-200(ra) # 80005f30 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadC created\n");
    80005000:	00004517          	auipc	a0,0x4
    80005004:	53850513          	addi	a0,a0,1336 # 80009538 <_ZTV7ThreadA+0xf0>
    80005008:	ffffe097          	auipc	ra,0xffffe
    8000500c:	1d4080e7          	jalr	468(ra) # 800031dc <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    80005010:	00000613          	li	a2,0
    80005014:	00000597          	auipc	a1,0x0
    80005018:	b0c58593          	addi	a1,a1,-1268 # 80004b20 <_ZL11workerBodyDPv>
    8000501c:	fe840513          	addi	a0,s0,-24
    80005020:	00001097          	auipc	ra,0x1
    80005024:	f10080e7          	jalr	-240(ra) # 80005f30 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadD created\n");
    80005028:	00004517          	auipc	a0,0x4
    8000502c:	52850513          	addi	a0,a0,1320 # 80009550 <_ZTV7ThreadA+0x108>
    80005030:	ffffe097          	auipc	ra,0xffffe
    80005034:	1ac080e7          	jalr	428(ra) # 800031dc <_Z11printStringPKc>
    80005038:	00c0006f          	j	80005044 <_Z18Threads_C_API_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    8000503c:	00001097          	auipc	ra,0x1
    80005040:	fa0080e7          	jalr	-96(ra) # 80005fdc <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80005044:	00007797          	auipc	a5,0x7
    80005048:	c657c783          	lbu	a5,-923(a5) # 8000bca9 <_ZL9finishedA>
    8000504c:	fe0788e3          	beqz	a5,8000503c <_Z18Threads_C_API_testv+0xb4>
    80005050:	00007797          	auipc	a5,0x7
    80005054:	c587c783          	lbu	a5,-936(a5) # 8000bca8 <_ZL9finishedB>
    80005058:	fe0782e3          	beqz	a5,8000503c <_Z18Threads_C_API_testv+0xb4>
    8000505c:	00007797          	auipc	a5,0x7
    80005060:	c4b7c783          	lbu	a5,-949(a5) # 8000bca7 <_ZL9finishedC>
    80005064:	fc078ce3          	beqz	a5,8000503c <_Z18Threads_C_API_testv+0xb4>
    80005068:	00007797          	auipc	a5,0x7
    8000506c:	c3e7c783          	lbu	a5,-962(a5) # 8000bca6 <_ZL9finishedD>
    80005070:	fc0786e3          	beqz	a5,8000503c <_Z18Threads_C_API_testv+0xb4>
    }

}
    80005074:	02813083          	ld	ra,40(sp)
    80005078:	02013403          	ld	s0,32(sp)
    8000507c:	03010113          	addi	sp,sp,48
    80005080:	00008067          	ret

0000000080005084 <_Z8userMainv>:
#include "ThreadID_test.hpp"
#include "join_test.hpp"
#include "setMaxThread_test.hpp"
#include "matrixAdditionTest.hpp"
#include "Resource_test.hpp"
void userMain() {
    80005084:	fe010113          	addi	sp,sp,-32
    80005088:	00113c23          	sd	ra,24(sp)
    8000508c:	00813823          	sd	s0,16(sp)
    80005090:	00913423          	sd	s1,8(sp)
    80005094:	02010413          	addi	s0,sp,32


    printString("Unesite broj testa? [1-8]\n");
    80005098:	00004517          	auipc	a0,0x4
    8000509c:	58050513          	addi	a0,a0,1408 # 80009618 <_ZTV7WorkerD+0x28>
    800050a0:	ffffe097          	auipc	ra,0xffffe
    800050a4:	13c080e7          	jalr	316(ra) # 800031dc <_Z11printStringPKc>
    int test = getc() - '0';
    800050a8:	00001097          	auipc	ra,0x1
    800050ac:	038080e7          	jalr	56(ra) # 800060e0 <_Z4getcv>
    800050b0:	fd05049b          	addiw	s1,a0,-48
    getc(); // Enter posle broja
    800050b4:	00001097          	auipc	ra,0x1
    800050b8:	02c080e7          	jalr	44(ra) # 800060e0 <_Z4getcv>
            printString("Nije navedeno da je zadatak 4 implementiran\n");
            return;
        }
    }

    switch (test) {
    800050bc:	00800793          	li	a5,8
    800050c0:	1097e663          	bltu	a5,s1,800051cc <_Z8userMainv+0x148>
    800050c4:	00249493          	slli	s1,s1,0x2
    800050c8:	00004717          	auipc	a4,0x4
    800050cc:	7a870713          	addi	a4,a4,1960 # 80009870 <_ZTV7WorkerD+0x280>
    800050d0:	00e484b3          	add	s1,s1,a4
    800050d4:	0004a783          	lw	a5,0(s1)
    800050d8:	00e787b3          	add	a5,a5,a4
    800050dc:	00078067          	jr	a5
        case 1:
#if LEVEL_2_IMPLEMENTED == 1
            Threads_C_API_test();
    800050e0:	00000097          	auipc	ra,0x0
    800050e4:	ea8080e7          	jalr	-344(ra) # 80004f88 <_Z18Threads_C_API_testv>
            printString("TEST 1 (zadatak 2, niti C API i sinhrona promena konteksta)\n");
    800050e8:	00004517          	auipc	a0,0x4
    800050ec:	55050513          	addi	a0,a0,1360 # 80009638 <_ZTV7WorkerD+0x48>
    800050f0:	ffffe097          	auipc	ra,0xffffe
    800050f4:	0ec080e7          	jalr	236(ra) # 800031dc <_Z11printStringPKc>
#endif
            break;
    800050f8:	0c00006f          	j	800051b8 <_Z8userMainv+0x134>
        case 2:
#if LEVEL_2_IMPLEMENTED == 1
            Threads_CPP_API_test();
    800050fc:	fffff097          	auipc	ra,0xfffff
    80005100:	4f0080e7          	jalr	1264(ra) # 800045ec <_Z20Threads_CPP_API_testv>
            printString("TEST 2 (zadatak 2., niti CPP API i sinhrona promena konteksta)\n");
    80005104:	00004517          	auipc	a0,0x4
    80005108:	57450513          	addi	a0,a0,1396 # 80009678 <_ZTV7WorkerD+0x88>
    8000510c:	ffffe097          	auipc	ra,0xffffe
    80005110:	0d0080e7          	jalr	208(ra) # 800031dc <_Z11printStringPKc>
#endif
            break;
    80005114:	0a40006f          	j	800051b8 <_Z8userMainv+0x134>
        case 3:
#if LEVEL_3_IMPLEMENTED == 1
            producerConsumer_C_API();
    80005118:	ffffe097          	auipc	ra,0xffffe
    8000511c:	960080e7          	jalr	-1696(ra) # 80002a78 <_Z22producerConsumer_C_APIv>
            printString("TEST 3 (zadatak 3., kompletan C API sa semaforima, sinhrona promena konteksta)\n");
    80005120:	00004517          	auipc	a0,0x4
    80005124:	59850513          	addi	a0,a0,1432 # 800096b8 <_ZTV7WorkerD+0xc8>
    80005128:	ffffe097          	auipc	ra,0xffffe
    8000512c:	0b4080e7          	jalr	180(ra) # 800031dc <_Z11printStringPKc>
#endif
            break;
    80005130:	0880006f          	j	800051b8 <_Z8userMainv+0x134>
        case 4:
#if LEVEL_3_IMPLEMENTED == 1
            producerConsumer_CPP_Sync_API();
    80005134:	ffffd097          	auipc	ra,0xffffd
    80005138:	0ec080e7          	jalr	236(ra) # 80002220 <_Z29producerConsumer_CPP_Sync_APIv>
            printString("TEST 4 (zadatak 3., kompletan CPP API sa semaforima, sinhrona promena konteksta)\n");
    8000513c:	00004517          	auipc	a0,0x4
    80005140:	5cc50513          	addi	a0,a0,1484 # 80009708 <_ZTV7WorkerD+0x118>
    80005144:	ffffe097          	auipc	ra,0xffffe
    80005148:	098080e7          	jalr	152(ra) # 800031dc <_Z11printStringPKc>
#endif
            break;
    8000514c:	06c0006f          	j	800051b8 <_Z8userMainv+0x134>
        case 5:
#if LEVEL_4_IMPLEMENTED == 1
            testSleeping();
    80005150:	fffff097          	auipc	ra,0xfffff
    80005154:	f38080e7          	jalr	-200(ra) # 80004088 <_Z12testSleepingv>
            printString("TEST 5 (zadatak 4., thread_sleep test C API)\n");
    80005158:	00004517          	auipc	a0,0x4
    8000515c:	60850513          	addi	a0,a0,1544 # 80009760 <_ZTV7WorkerD+0x170>
    80005160:	ffffe097          	auipc	ra,0xffffe
    80005164:	07c080e7          	jalr	124(ra) # 800031dc <_Z11printStringPKc>
#endif
            break;
    80005168:	0500006f          	j	800051b8 <_Z8userMainv+0x134>
        case 6:
#if LEVEL_4_IMPLEMENTED == 1
            testConsumerProducer();
    8000516c:	ffffc097          	auipc	ra,0xffffc
    80005170:	6fc080e7          	jalr	1788(ra) # 80001868 <_Z20testConsumerProducerv>
            printString("TEST 6 (zadatak 4. CPP API i asinhrona promena konteksta)\n");
    80005174:	00004517          	auipc	a0,0x4
    80005178:	61c50513          	addi	a0,a0,1564 # 80009790 <_ZTV7WorkerD+0x1a0>
    8000517c:	ffffe097          	auipc	ra,0xffffe
    80005180:	060080e7          	jalr	96(ra) # 800031dc <_Z11printStringPKc>
#endif
            break;
    80005184:	0340006f          	j	800051b8 <_Z8userMainv+0x134>
        case 7:
#if LEVEL_2_IMPLEMENTED == 1
            System_Mode_test();
    80005188:	fffff097          	auipc	ra,0xfffff
    8000518c:	d60080e7          	jalr	-672(ra) # 80003ee8 <_Z16System_Mode_testv>
            printString("Test se nije uspesno zavrsio\n");
    80005190:	00004517          	auipc	a0,0x4
    80005194:	64050513          	addi	a0,a0,1600 # 800097d0 <_ZTV7WorkerD+0x1e0>
    80005198:	ffffe097          	auipc	ra,0xffffe
    8000519c:	044080e7          	jalr	68(ra) # 800031dc <_Z11printStringPKc>
            printString("TEST 7 (zadatak 2., testiranje da li se korisnicki kod izvrsava u korisnickom rezimu)\n");
    800051a0:	00004517          	auipc	a0,0x4
    800051a4:	65050513          	addi	a0,a0,1616 # 800097f0 <_ZTV7WorkerD+0x200>
    800051a8:	ffffe097          	auipc	ra,0xffffe
    800051ac:	034080e7          	jalr	52(ra) # 800031dc <_Z11printStringPKc>
#endif
        case 8:
#if LEVEL_4_IMPLEMENTED == 1
            //set_max_threads_test();
            //MatrixAddition();
            resource_test();
    800051b0:	ffffe097          	auipc	ra,0xffffe
    800051b4:	2fc080e7          	jalr	764(ra) # 800034ac <_Z13resource_testv>
        default:
            printString("Niste uneli odgovarajuci broj za test\n");
    }


}
    800051b8:	01813083          	ld	ra,24(sp)
    800051bc:	01013403          	ld	s0,16(sp)
    800051c0:	00813483          	ld	s1,8(sp)
    800051c4:	02010113          	addi	sp,sp,32
    800051c8:	00008067          	ret
            printString("Niste uneli odgovarajuci broj za test\n");
    800051cc:	00004517          	auipc	a0,0x4
    800051d0:	67c50513          	addi	a0,a0,1660 # 80009848 <_ZTV7WorkerD+0x258>
    800051d4:	ffffe097          	auipc	ra,0xffffe
    800051d8:	008080e7          	jalr	8(ra) # 800031dc <_Z11printStringPKc>
    800051dc:	fddff06f          	j	800051b8 <_Z8userMainv+0x134>

00000000800051e0 <_Z15userMainWrapperPv>:
#include "../h/MemoryAlloc.hpp"
#include "../h/print.hpp"

extern void userMain();

void userMainWrapper(void* sem){
    800051e0:	fe010113          	addi	sp,sp,-32
    800051e4:	00113c23          	sd	ra,24(sp)
    800051e8:	00813823          	sd	s0,16(sp)
    800051ec:	00913423          	sd	s1,8(sp)
    800051f0:	02010413          	addi	s0,sp,32
    800051f4:	00050493          	mv	s1,a0
    userMain();
    800051f8:	00000097          	auipc	ra,0x0
    800051fc:	e8c080e7          	jalr	-372(ra) # 80005084 <_Z8userMainv>
    ((Semaphore*)sem)->signal();
    80005200:	00048513          	mv	a0,s1
    80005204:	00001097          	auipc	ra,0x1
    80005208:	21c080e7          	jalr	540(ra) # 80006420 <_ZN9Semaphore6signalEv>
}
    8000520c:	01813083          	ld	ra,24(sp)
    80005210:	01013403          	ld	s0,16(sp)
    80005214:	00813483          	ld	s1,8(sp)
    80005218:	02010113          	addi	sp,sp,32
    8000521c:	00008067          	ret

0000000080005220 <main>:

int main()
{
    80005220:	fc010113          	addi	sp,sp,-64
    80005224:	02113c23          	sd	ra,56(sp)
    80005228:	02813823          	sd	s0,48(sp)
    8000522c:	02913423          	sd	s1,40(sp)
    80005230:	03213023          	sd	s2,32(sp)
    80005234:	04010413          	addi	s0,sp,64
    Riscv::w_stvec((uint64)&Riscv::supervisorTrap);
    80005238:	ffffc797          	auipc	a5,0xffffc
    8000523c:	e0878793          	addi	a5,a5,-504 # 80001040 <_ZN5Riscv14supervisorTrapEv>
    return stvec;
}

inline void Riscv::w_stvec(uint64 stvec)
{
    asm volatile ("csrw stvec, %[stvec]" : : [stvec] "r"(stvec));
    80005240:	10579073          	csrw	stvec,a5
    static size_t mem_get_largest_free_block();

    static void tryToJoin(Chunk *curr);

    static void initMem(){
        size_t memStart = ((size_t)HEAP_START_ADDR + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE * MEM_BLOCK_SIZE;
    80005244:	00006797          	auipc	a5,0x6
    80005248:	5cc7b783          	ld	a5,1484(a5) # 8000b810 <HEAP_START_ADDR>
    8000524c:	03f78793          	addi	a5,a5,63
    80005250:	fc07f713          	andi	a4,a5,-64
        size_t memEnd = (size_t)HEAP_END_ADDR-((size_t)HEAP_END_ADDR % MEM_BLOCK_SIZE);
    80005254:	00006797          	auipc	a5,0x6
    80005258:	5b47b783          	ld	a5,1460(a5) # 8000b808 <HEAP_END_ADDR>
    8000525c:	fc07f793          	andi	a5,a5,-64
        head = (Chunk*)memStart;
    80005260:	00007697          	auipc	a3,0x7
    80005264:	a7068693          	addi	a3,a3,-1424 # 8000bcd0 <_ZN11MemoryAlloc4headE>
    80005268:	00e6b023          	sd	a4,0(a3)
        head->next = nullptr;
    8000526c:	00073023          	sd	zero,0(a4)
        head->size = ((char*)memEnd - (char*)memStart);
    80005270:	0006b683          	ld	a3,0(a3)
    80005274:	40e787b3          	sub	a5,a5,a4
    80005278:	00f6b423          	sd	a5,8(a3)

        freeMemory = head->size;
    8000527c:	00007717          	auipc	a4,0x7
    80005280:	a4f73623          	sd	a5,-1460(a4) # 8000bcc8 <_ZN11MemoryAlloc10freeMemoryE>
        largestFreeBlock = head->size;
    80005284:	00007717          	auipc	a4,0x7
    80005288:	a2f73e23          	sd	a5,-1476(a4) # 8000bcc0 <_ZN11MemoryAlloc16largestFreeBlockE>
    MemoryAlloc::initMem();

    // prva nit ustvari sluzi da mi obmota kontrolni tok ovog main-a
    TCB* mainThread = TCB::createThread(nullptr, nullptr, nullptr);
    8000528c:	00000613          	li	a2,0
    80005290:	00000593          	li	a1,0
    80005294:	00000513          	li	a0,0
    80005298:	00001097          	auipc	ra,0x1
    8000529c:	4a4080e7          	jalr	1188(ra) # 8000673c <_ZN3TCB12createThreadEPFvPvES0_Pm>
    TCB::running = mainThread;
    800052a0:	00007797          	auipc	a5,0x7
    800052a4:	a4a7b023          	sd	a0,-1472(a5) # 8000bce0 <_ZN3TCB7runningE>

    // semafor kojim sinhronizujemo zavrsetak userMain-a
    Semaphore* userMainSem = new Semaphore(0);
    800052a8:	01000513          	li	a0,16
    800052ac:	00001097          	auipc	ra,0x1
    800052b0:	f10080e7          	jalr	-240(ra) # 800061bc <_Znwm>
    800052b4:	00050493          	mv	s1,a0
    800052b8:	00000593          	li	a1,0
    800052bc:	00001097          	auipc	ra,0x1
    800052c0:	100080e7          	jalr	256(ra) # 800063bc <_ZN9SemaphoreC1Ei>
    Thread userThread(userMainWrapper, userMainSem);
    800052c4:	00048613          	mv	a2,s1
    800052c8:	00000597          	auipc	a1,0x0
    800052cc:	f1858593          	addi	a1,a1,-232 # 800051e0 <_Z15userMainWrapperPv>
    800052d0:	fc040513          	addi	a0,s0,-64
    800052d4:	00001097          	auipc	ra,0x1
    800052d8:	008080e7          	jalr	8(ra) # 800062dc <_ZN6ThreadC1EPFvPvES0_>
    userThread.start();
    800052dc:	fc040513          	addi	a0,s0,-64
    800052e0:	00001097          	auipc	ra,0x1
    800052e4:	064080e7          	jalr	100(ra) # 80006344 <_ZN6Thread5startEv>

    userMainSem->wait();
    800052e8:	00048513          	mv	a0,s1
    800052ec:	00001097          	auipc	ra,0x1
    800052f0:	108080e7          	jalr	264(ra) # 800063f4 <_ZN9Semaphore4waitEv>
    800052f4:	03c0006f          	j	80005330 <main+0x110>
    Semaphore* userMainSem = new Semaphore(0);
    800052f8:	00050913          	mv	s2,a0
    800052fc:	00048513          	mv	a0,s1
    80005300:	00001097          	auipc	ra,0x1
    80005304:	f0c080e7          	jalr	-244(ra) # 8000620c <_ZdlPv>
    80005308:	00090513          	mv	a0,s2
    8000530c:	00008097          	auipc	ra,0x8
    80005310:	adc080e7          	jalr	-1316(ra) # 8000cde8 <_Unwind_Resume>
    Thread userThread(userMainWrapper, userMainSem);
    80005314:	00050493          	mv	s1,a0
    80005318:	fc040513          	addi	a0,s0,-64
    8000531c:	00001097          	auipc	ra,0x1
    80005320:	e18080e7          	jalr	-488(ra) # 80006134 <_ZN6ThreadD1Ev>
    80005324:	00048513          	mv	a0,s1
    80005328:	00008097          	auipc	ra,0x8
    8000532c:	ac0080e7          	jalr	-1344(ra) # 8000cde8 <_Unwind_Resume>
    80005330:	fc040513          	addi	a0,s0,-64
    80005334:	00001097          	auipc	ra,0x1
    80005338:	e00080e7          	jalr	-512(ra) # 80006134 <_ZN6ThreadD1Ev>

    return 0;
}
    8000533c:	00000513          	li	a0,0
    80005340:	03813083          	ld	ra,56(sp)
    80005344:	03013403          	ld	s0,48(sp)
    80005348:	02813483          	ld	s1,40(sp)
    8000534c:	02013903          	ld	s2,32(sp)
    80005350:	04010113          	addi	sp,sp,64
    80005354:	00008067          	ret

0000000080005358 <_ZN11MemoryAllocC1Ev>:

MemoryAlloc::Chunk *MemoryAlloc::head = nullptr;
size_t MemoryAlloc::freeMemory = 0;
size_t MemoryAlloc::largestFreeBlock = 0;

MemoryAlloc::MemoryAlloc() {}
    80005358:	ff010113          	addi	sp,sp,-16
    8000535c:	00813423          	sd	s0,8(sp)
    80005360:	01010413          	addi	s0,sp,16
    80005364:	00813403          	ld	s0,8(sp)
    80005368:	01010113          	addi	sp,sp,16
    8000536c:	00008067          	ret

0000000080005370 <_ZN11MemoryAlloc11getInstanceEv>:

MemoryAlloc &MemoryAlloc::getInstance() {
    80005370:	ff010113          	addi	sp,sp,-16
    80005374:	00813423          	sd	s0,8(sp)
    80005378:	01010413          	addi	s0,sp,16
    static MemoryAlloc instance;
    8000537c:	00007797          	auipc	a5,0x7
    80005380:	9347c783          	lbu	a5,-1740(a5) # 8000bcb0 <_ZGVZN11MemoryAlloc11getInstanceEvE8instance>
    80005384:	00079863          	bnez	a5,80005394 <_ZN11MemoryAlloc11getInstanceEv+0x24>
    80005388:	00100793          	li	a5,1
    8000538c:	00007717          	auipc	a4,0x7
    80005390:	92f70223          	sb	a5,-1756(a4) # 8000bcb0 <_ZGVZN11MemoryAlloc11getInstanceEvE8instance>
    return instance;
}
    80005394:	00007517          	auipc	a0,0x7
    80005398:	92450513          	addi	a0,a0,-1756 # 8000bcb8 <_ZZN11MemoryAlloc11getInstanceEvE8instance>
    8000539c:	00813403          	ld	s0,8(sp)
    800053a0:	01010113          	addi	sp,sp,16
    800053a4:	00008067          	ret

00000000800053a8 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>:
    }
    freeMemory -= curr->size + MEM_BLOCK_SIZE;
    updateLargest();
    return (char*)curr + MEM_BLOCK_SIZE;
}
void MemoryAlloc::tryToJoin(Chunk *curr) {
    800053a8:	ff010113          	addi	sp,sp,-16
    800053ac:	00813423          	sd	s0,8(sp)
    800053b0:	01010413          	addi	s0,sp,16
    800053b4:	01c0006f          	j	800053d0 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x28>
    while (curr && curr->next &&
           (char*)curr + MEM_BLOCK_SIZE + curr->size == (char*)curr->next) {
        curr->size += MEM_BLOCK_SIZE + curr->next->size;
    800053b8:	00873683          	ld	a3,8(a4)
    800053bc:	00d787b3          	add	a5,a5,a3
    800053c0:	04078793          	addi	a5,a5,64
    800053c4:	00f53423          	sd	a5,8(a0)
        curr->next = curr->next->next;
    800053c8:	00073783          	ld	a5,0(a4)
    800053cc:	00f53023          	sd	a5,0(a0)
    while (curr && curr->next &&
    800053d0:	00050e63          	beqz	a0,800053ec <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x44>
    800053d4:	00053703          	ld	a4,0(a0)
    800053d8:	00070a63          	beqz	a4,800053ec <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x44>
           (char*)curr + MEM_BLOCK_SIZE + curr->size == (char*)curr->next) {
    800053dc:	00853783          	ld	a5,8(a0)
    800053e0:	04078693          	addi	a3,a5,64
    800053e4:	00d506b3          	add	a3,a0,a3
    while (curr && curr->next &&
    800053e8:	fcd708e3          	beq	a4,a3,800053b8 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x10>
    }
}
    800053ec:	00813403          	ld	s0,8(sp)
    800053f0:	01010113          	addi	sp,sp,16
    800053f4:	00008067          	ret

00000000800053f8 <_ZN11MemoryAlloc13updateLargestEv>:
        tryToJoin(curr);
    }
    updateLargest();
    return 0;
}
void MemoryAlloc::updateLargest() {
    800053f8:	ff010113          	addi	sp,sp,-16
    800053fc:	00813423          	sd	s0,8(sp)
    80005400:	01010413          	addi	s0,sp,16
    size_t largest = 0;
    for (Chunk *curr = head; curr != nullptr; curr = curr->next) {
    80005404:	00007797          	auipc	a5,0x7
    80005408:	8cc7b783          	ld	a5,-1844(a5) # 8000bcd0 <_ZN11MemoryAlloc4headE>
    size_t largest = 0;
    8000540c:	00000693          	li	a3,0
    80005410:	0080006f          	j	80005418 <_ZN11MemoryAlloc13updateLargestEv+0x20>
    for (Chunk *curr = head; curr != nullptr; curr = curr->next) {
    80005414:	0007b783          	ld	a5,0(a5)
    80005418:	00078a63          	beqz	a5,8000542c <_ZN11MemoryAlloc13updateLargestEv+0x34>
        if (curr->size > largest)
    8000541c:	0087b703          	ld	a4,8(a5)
    80005420:	fee6fae3          	bgeu	a3,a4,80005414 <_ZN11MemoryAlloc13updateLargestEv+0x1c>
            largest = curr->size;
    80005424:	00070693          	mv	a3,a4
    80005428:	fedff06f          	j	80005414 <_ZN11MemoryAlloc13updateLargestEv+0x1c>
    }
    largestFreeBlock = largest;
    8000542c:	00007797          	auipc	a5,0x7
    80005430:	88d7ba23          	sd	a3,-1900(a5) # 8000bcc0 <_ZN11MemoryAlloc16largestFreeBlockE>
}
    80005434:	00813403          	ld	s0,8(sp)
    80005438:	01010113          	addi	sp,sp,16
    8000543c:	00008067          	ret

0000000080005440 <_ZN11MemoryAlloc9mem_allocEm>:
void* MemoryAlloc::mem_alloc(size_t size) {
    80005440:	fe010113          	addi	sp,sp,-32
    80005444:	00113c23          	sd	ra,24(sp)
    80005448:	00813823          	sd	s0,16(sp)
    8000544c:	00913423          	sd	s1,8(sp)
    80005450:	02010413          	addi	s0,sp,32
    if (size == 0 || !head) return nullptr;
    80005454:	0c058863          	beqz	a1,80005524 <_ZN11MemoryAlloc9mem_allocEm+0xe4>
    80005458:	00007497          	auipc	s1,0x7
    8000545c:	8784b483          	ld	s1,-1928(s1) # 8000bcd0 <_ZN11MemoryAlloc4headE>
    80005460:	08048063          	beqz	s1,800054e0 <_ZN11MemoryAlloc9mem_allocEm+0xa0>
    size = size * MEM_BLOCK_SIZE;
    80005464:	00659593          	slli	a1,a1,0x6
    Chunk* prev = nullptr;
    80005468:	00000713          	li	a4,0
    while (curr && curr->size < size) {
    8000546c:	00048c63          	beqz	s1,80005484 <_ZN11MemoryAlloc9mem_allocEm+0x44>
    80005470:	0084b783          	ld	a5,8(s1)
    80005474:	00b7f863          	bgeu	a5,a1,80005484 <_ZN11MemoryAlloc9mem_allocEm+0x44>
        prev = curr;
    80005478:	00048713          	mv	a4,s1
        curr = curr->next;
    8000547c:	0004b483          	ld	s1,0(s1)
    while (curr && curr->size < size) {
    80005480:	fedff06f          	j	8000546c <_ZN11MemoryAlloc9mem_allocEm+0x2c>
    if (!curr) return nullptr; 
    80005484:	04048e63          	beqz	s1,800054e0 <_ZN11MemoryAlloc9mem_allocEm+0xa0>
    if (curr->size >= size + MEM_BLOCK_SIZE) {
    80005488:	0084b783          	ld	a5,8(s1)
    8000548c:	04058693          	addi	a3,a1,64
    80005490:	06d7ea63          	bltu	a5,a3,80005504 <_ZN11MemoryAlloc9mem_allocEm+0xc4>
        Chunk* newChunk = (Chunk*)((char*)curr + MEM_BLOCK_SIZE + size);
    80005494:	00d486b3          	add	a3,s1,a3
        newChunk->size = curr->size - size - MEM_BLOCK_SIZE;
    80005498:	40b787b3          	sub	a5,a5,a1
    8000549c:	fc078793          	addi	a5,a5,-64
    800054a0:	00f6b423          	sd	a5,8(a3)
        newChunk->next = curr->next;
    800054a4:	0004b783          	ld	a5,0(s1)
    800054a8:	00f6b023          	sd	a5,0(a3)
        curr->size = size;
    800054ac:	00b4b423          	sd	a1,8(s1)
        if (prev) prev->next = newChunk;
    800054b0:	04070463          	beqz	a4,800054f8 <_ZN11MemoryAlloc9mem_allocEm+0xb8>
    800054b4:	00d73023          	sd	a3,0(a4)
    freeMemory -= curr->size + MEM_BLOCK_SIZE;
    800054b8:	0084b683          	ld	a3,8(s1)
    800054bc:	00007717          	auipc	a4,0x7
    800054c0:	80c70713          	addi	a4,a4,-2036 # 8000bcc8 <_ZN11MemoryAlloc10freeMemoryE>
    800054c4:	00073783          	ld	a5,0(a4)
    800054c8:	40d787b3          	sub	a5,a5,a3
    800054cc:	fc078793          	addi	a5,a5,-64
    800054d0:	00f73023          	sd	a5,0(a4)
    updateLargest();
    800054d4:	00000097          	auipc	ra,0x0
    800054d8:	f24080e7          	jalr	-220(ra) # 800053f8 <_ZN11MemoryAlloc13updateLargestEv>
    return (char*)curr + MEM_BLOCK_SIZE;
    800054dc:	04048493          	addi	s1,s1,64
}
    800054e0:	00048513          	mv	a0,s1
    800054e4:	01813083          	ld	ra,24(sp)
    800054e8:	01013403          	ld	s0,16(sp)
    800054ec:	00813483          	ld	s1,8(sp)
    800054f0:	02010113          	addi	sp,sp,32
    800054f4:	00008067          	ret
        else head = newChunk;
    800054f8:	00006797          	auipc	a5,0x6
    800054fc:	7cd7bc23          	sd	a3,2008(a5) # 8000bcd0 <_ZN11MemoryAlloc4headE>
    80005500:	fb9ff06f          	j	800054b8 <_ZN11MemoryAlloc9mem_allocEm+0x78>
        if (prev) prev->next = curr->next;
    80005504:	00070863          	beqz	a4,80005514 <_ZN11MemoryAlloc9mem_allocEm+0xd4>
    80005508:	0004b783          	ld	a5,0(s1)
    8000550c:	00f73023          	sd	a5,0(a4)
    80005510:	fa9ff06f          	j	800054b8 <_ZN11MemoryAlloc9mem_allocEm+0x78>
        else head = curr->next;
    80005514:	0004b783          	ld	a5,0(s1)
    80005518:	00006717          	auipc	a4,0x6
    8000551c:	7af73c23          	sd	a5,1976(a4) # 8000bcd0 <_ZN11MemoryAlloc4headE>
    80005520:	f99ff06f          	j	800054b8 <_ZN11MemoryAlloc9mem_allocEm+0x78>
    if (size == 0 || !head) return nullptr;
    80005524:	00000493          	li	s1,0
    80005528:	fb9ff06f          	j	800054e0 <_ZN11MemoryAlloc9mem_allocEm+0xa0>

000000008000552c <_ZN11MemoryAlloc8mem_freeEPv>:
    if (mem == nullptr || (char*)mem < HEAP_START_ADDR || (char*)mem >= HEAP_END_ADDR)
    8000552c:	0c050a63          	beqz	a0,80005600 <_ZN11MemoryAlloc8mem_freeEPv+0xd4>
    80005530:	00006797          	auipc	a5,0x6
    80005534:	2e07b783          	ld	a5,736(a5) # 8000b810 <HEAP_START_ADDR>
    80005538:	0cf56863          	bltu	a0,a5,80005608 <_ZN11MemoryAlloc8mem_freeEPv+0xdc>
    8000553c:	00006797          	auipc	a5,0x6
    80005540:	2cc7b783          	ld	a5,716(a5) # 8000b808 <HEAP_END_ADDR>
    80005544:	0cf57663          	bgeu	a0,a5,80005610 <_ZN11MemoryAlloc8mem_freeEPv+0xe4>
int MemoryAlloc::mem_free(void *mem) {
    80005548:	fe010113          	addi	sp,sp,-32
    8000554c:	00113c23          	sd	ra,24(sp)
    80005550:	00813823          	sd	s0,16(sp)
    80005554:	00913423          	sd	s1,8(sp)
    80005558:	02010413          	addi	s0,sp,32
    Chunk *blk = (Chunk*)((char*)mem - MEM_BLOCK_SIZE);
    8000555c:	fc050493          	addi	s1,a0,-64
    if (!head || blk < head) {
    80005560:	00006797          	auipc	a5,0x6
    80005564:	7707b783          	ld	a5,1904(a5) # 8000bcd0 <_ZN11MemoryAlloc4headE>
    80005568:	00078463          	beqz	a5,80005570 <_ZN11MemoryAlloc8mem_freeEPv+0x44>
    8000556c:	06f4fc63          	bgeu	s1,a5,800055e4 <_ZN11MemoryAlloc8mem_freeEPv+0xb8>
        blk->next = head;
    80005570:	fcf53023          	sd	a5,-64(a0)
        head = blk;
    80005574:	00006797          	auipc	a5,0x6
    80005578:	7497be23          	sd	s1,1884(a5) # 8000bcd0 <_ZN11MemoryAlloc4headE>
    freeMemory += blk->size + MEM_BLOCK_SIZE;
    8000557c:	fc853783          	ld	a5,-56(a0)
    80005580:	00006717          	auipc	a4,0x6
    80005584:	74870713          	addi	a4,a4,1864 # 8000bcc8 <_ZN11MemoryAlloc10freeMemoryE>
    80005588:	00073683          	ld	a3,0(a4)
    8000558c:	00d787b3          	add	a5,a5,a3
    80005590:	04078793          	addi	a5,a5,64
    80005594:	00f73023          	sd	a5,0(a4)
    tryToJoin(blk);
    80005598:	00048513          	mv	a0,s1
    8000559c:	00000097          	auipc	ra,0x0
    800055a0:	e0c080e7          	jalr	-500(ra) # 800053a8 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>
    if (blk != head) {
    800055a4:	00006797          	auipc	a5,0x6
    800055a8:	72c7b783          	ld	a5,1836(a5) # 8000bcd0 <_ZN11MemoryAlloc4headE>
    800055ac:	00978c63          	beq	a5,s1,800055c4 <_ZN11MemoryAlloc8mem_freeEPv+0x98>
        while (curr->next != blk) curr = curr->next;
    800055b0:	00078513          	mv	a0,a5
    800055b4:	0007b783          	ld	a5,0(a5)
    800055b8:	fe979ce3          	bne	a5,s1,800055b0 <_ZN11MemoryAlloc8mem_freeEPv+0x84>
        tryToJoin(curr);
    800055bc:	00000097          	auipc	ra,0x0
    800055c0:	dec080e7          	jalr	-532(ra) # 800053a8 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>
    updateLargest();
    800055c4:	00000097          	auipc	ra,0x0
    800055c8:	e34080e7          	jalr	-460(ra) # 800053f8 <_ZN11MemoryAlloc13updateLargestEv>
    return 0;
    800055cc:	00000513          	li	a0,0
}
    800055d0:	01813083          	ld	ra,24(sp)
    800055d4:	01013403          	ld	s0,16(sp)
    800055d8:	00813483          	ld	s1,8(sp)
    800055dc:	02010113          	addi	sp,sp,32
    800055e0:	00008067          	ret
        while (curr->next && curr->next < blk) {
    800055e4:	00078713          	mv	a4,a5
    800055e8:	0007b783          	ld	a5,0(a5)
    800055ec:	00078463          	beqz	a5,800055f4 <_ZN11MemoryAlloc8mem_freeEPv+0xc8>
    800055f0:	fe97eae3          	bltu	a5,s1,800055e4 <_ZN11MemoryAlloc8mem_freeEPv+0xb8>
        blk->next = curr->next;
    800055f4:	fcf53023          	sd	a5,-64(a0)
        curr->next = blk;
    800055f8:	00973023          	sd	s1,0(a4)
    800055fc:	f81ff06f          	j	8000557c <_ZN11MemoryAlloc8mem_freeEPv+0x50>
        return -1;
    80005600:	fff00513          	li	a0,-1
    80005604:	00008067          	ret
    80005608:	fff00513          	li	a0,-1
    8000560c:	00008067          	ret
    80005610:	fff00513          	li	a0,-1
}
    80005614:	00008067          	ret

0000000080005618 <_ZN11MemoryAlloc18mem_get_free_spaceEv>:

size_t MemoryAlloc::mem_get_free_space() {
    80005618:	ff010113          	addi	sp,sp,-16
    8000561c:	00813423          	sd	s0,8(sp)
    80005620:	01010413          	addi	s0,sp,16
    return freeMemory;
}
    80005624:	00006517          	auipc	a0,0x6
    80005628:	6a453503          	ld	a0,1700(a0) # 8000bcc8 <_ZN11MemoryAlloc10freeMemoryE>
    8000562c:	00813403          	ld	s0,8(sp)
    80005630:	01010113          	addi	sp,sp,16
    80005634:	00008067          	ret

0000000080005638 <_ZN11MemoryAlloc26mem_get_largest_free_blockEv>:

size_t MemoryAlloc::mem_get_largest_free_block() {
    80005638:	ff010113          	addi	sp,sp,-16
    8000563c:	00813423          	sd	s0,8(sp)
    80005640:	01010413          	addi	s0,sp,16
    return largestFreeBlock;
}
    80005644:	00006517          	auipc	a0,0x6
    80005648:	67c53503          	ld	a0,1660(a0) # 8000bcc0 <_ZN11MemoryAlloc16largestFreeBlockE>
    8000564c:	00813403          	ld	s0,8(sp)
    80005650:	01010113          	addi	sp,sp,16
    80005654:	00008067          	ret

0000000080005658 <_Z12_printStringPKc>:
#include "../h/print.hpp"
#include "../h/riscv.hpp"
#include "../lib/console.h"

void _printString(char const *string)
{
    80005658:	fe010113          	addi	sp,sp,-32
    8000565c:	00113c23          	sd	ra,24(sp)
    80005660:	00813823          	sd	s0,16(sp)
    80005664:	00913423          	sd	s1,8(sp)
    80005668:	02010413          	addi	s0,sp,32
    8000566c:	00050493          	mv	s1,a0
    80005670:	0100006f          	j	80005680 <_Z12_printStringPKc+0x28>
    while (*string != '\0')
    {
        __putc(*string);
    80005674:	00003097          	auipc	ra,0x3
    80005678:	2c8080e7          	jalr	712(ra) # 8000893c <__putc>
        string++;
    8000567c:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    80005680:	0004c503          	lbu	a0,0(s1)
    80005684:	fe0518e3          	bnez	a0,80005674 <_Z12_printStringPKc+0x1c>
    }
}
    80005688:	01813083          	ld	ra,24(sp)
    8000568c:	01013403          	ld	s0,16(sp)
    80005690:	00813483          	ld	s1,8(sp)
    80005694:	02010113          	addi	sp,sp,32
    80005698:	00008067          	ret

000000008000569c <_Z13_printIntegermi>:

void _printInteger(uint64 integer, int base)
{
    8000569c:	fd010113          	addi	sp,sp,-48
    800056a0:	02113423          	sd	ra,40(sp)
    800056a4:	02813023          	sd	s0,32(sp)
    800056a8:	00913c23          	sd	s1,24(sp)
    800056ac:	03010413          	addi	s0,sp,48
    {
        neg = 1;
        x = -integer;
    } else
    {
        x = integer;
    800056b0:	0005051b          	sext.w	a0,a0
    }

    i = 0;
    800056b4:	00000493          	li	s1,0
    do
    {
        buf[i++] = digits[x % base];
    800056b8:	0005871b          	sext.w	a4,a1
    800056bc:	02b576bb          	remuw	a3,a0,a1
    800056c0:	02069613          	slli	a2,a3,0x20
    800056c4:	02065613          	srli	a2,a2,0x20
    800056c8:	00004697          	auipc	a3,0x4
    800056cc:	1d068693          	addi	a3,a3,464 # 80009898 <_ZZ13_printIntegermiE6digits>
    800056d0:	00c686b3          	add	a3,a3,a2
    800056d4:	0006c683          	lbu	a3,0(a3)
    800056d8:	fe040613          	addi	a2,s0,-32
    800056dc:	009607b3          	add	a5,a2,s1
    800056e0:	0014849b          	addiw	s1,s1,1
    800056e4:	fed78823          	sb	a3,-16(a5)
    } while ((x /= base) != 0);
    800056e8:	0005069b          	sext.w	a3,a0
    800056ec:	02b5553b          	divuw	a0,a0,a1
    800056f0:	fce6f4e3          	bgeu	a3,a4,800056b8 <_Z13_printIntegermi+0x1c>
    800056f4:	0180006f          	j	8000570c <_Z13_printIntegermi+0x70>
    if (neg)
        buf[i++] = '-';

    while (--i >= 0) { __putc(buf[i]); }
    800056f8:	fe040793          	addi	a5,s0,-32
    800056fc:	009787b3          	add	a5,a5,s1
    80005700:	ff07c503          	lbu	a0,-16(a5)
    80005704:	00003097          	auipc	ra,0x3
    80005708:	238080e7          	jalr	568(ra) # 8000893c <__putc>
    8000570c:	fff4849b          	addiw	s1,s1,-1
    80005710:	fe04d4e3          	bgez	s1,800056f8 <_Z13_printIntegermi+0x5c>
    80005714:	02813083          	ld	ra,40(sp)
    80005718:	02013403          	ld	s0,32(sp)
    8000571c:	01813483          	ld	s1,24(sp)
    80005720:	03010113          	addi	sp,sp,48
    80005724:	00008067          	ret

0000000080005728 <_ZN5Riscv10popSppSpieEv>:
#include "../h/MemoryAlloc.hpp"
#include "../h/print.hpp"
#include "../h/Semaphore.hpp"

void Riscv::popSppSpie()
{
    80005728:	ff010113          	addi	sp,sp,-16
    8000572c:	00813423          	sd	s0,8(sp)
    80005730:	01010413          	addi	s0,sp,16
    asm volatile ("csrs sstatus, %[mask]" : : [mask] "r"(mask));
}

inline void Riscv::mc_sstatus(uint64 mask)
{
    asm volatile ("csrc sstatus, %[mask]" : : [mask] "r"(mask));
    80005734:	10000793          	li	a5,256
    80005738:	1007b073          	csrc	sstatus,a5
    mc_sstatus(SSTATUS_SPP);
    asm volatile("csrw sepc, ra");
    8000573c:	14109073          	csrw	sepc,ra
    asm volatile("sret");
    80005740:	10200073          	sret
}
    80005744:	00813403          	ld	s0,8(sp)
    80005748:	01010113          	addi	sp,sp,16
    8000574c:	00008067          	ret

0000000080005750 <_ZN5Riscv20handleSupervisorTrapEv>:

void Riscv::handleSupervisorTrap()
{
    80005750:	f5010113          	addi	sp,sp,-176
    80005754:	0a113423          	sd	ra,168(sp)
    80005758:	0a813023          	sd	s0,160(sp)
    8000575c:	08913c23          	sd	s1,152(sp)
    80005760:	0b010413          	addi	s0,sp,176
    asm volatile ("csrr %[sepc], sepc" : [sepc] "=r"(sepc));
    80005764:	141027f3          	csrr	a5,sepc
    80005768:	f6f43023          	sd	a5,-160(s0)
    return sepc;
    8000576c:	f6043783          	ld	a5,-160(s0)
    uint64 volatile sepc = r_sepc();
    80005770:	fcf43c23          	sd	a5,-40(s0)
}

inline uint64 Riscv::r_sstatus()
{
    uint64 volatile sstatus;
    asm volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    80005774:	100027f3          	csrr	a5,sstatus
    80005778:	f4f43c23          	sd	a5,-168(s0)
    return sstatus;
    8000577c:	f5843783          	ld	a5,-168(s0)
    uint64 volatile sstatus = r_sstatus();
    80005780:	fcf43823          	sd	a5,-48(s0)
    asm volatile ("csrr %[scause], scause" : [scause] "=r"(scause));
    80005784:	142027f3          	csrr	a5,scause
    80005788:	f4f43823          	sd	a5,-176(s0)
    return scause;
    8000578c:	f5043483          	ld	s1,-176(s0)
    uint64 scause = r_scause();
    if (scause == 8 || scause == 9)
    80005790:	ff848713          	addi	a4,s1,-8
    80005794:	00100793          	li	a5,1
    80005798:	06e7fc63          	bgeu	a5,a4,80005810 <_ZN5Riscv20handleSupervisorTrapEv+0xc0>
                __putc(r_stack_reg(A1));
                break;
            }
        }
    }
    else if (scause == 0x8000000000000001UL)
    8000579c:	fff00793          	li	a5,-1
    800057a0:	03f79793          	slli	a5,a5,0x3f
    800057a4:	00178793          	addi	a5,a5,1
    800057a8:	26f48e63          	beq	s1,a5,80005a24 <_ZN5Riscv20handleSupervisorTrapEv+0x2d4>
        // {
        //     TCB::timeSliceCounter = 0;
        //     TCB::dispatch();
        // }
    }
    else if (scause == 0x8000000000000009UL)
    800057ac:	fff00793          	li	a5,-1
    800057b0:	03f79793          	slli	a5,a5,0x3f
    800057b4:	00978793          	addi	a5,a5,9
    800057b8:	28f48c63          	beq	s1,a5,80005a50 <_ZN5Riscv20handleSupervisorTrapEv+0x300>
        // interrupt: yes; cause code: supervisor external interrupt (PLIC; could be keyboard)
        console_handler();
    }
    else
    {
        _printString("Unhandled exception, SCAUSE: ");
    800057bc:	00004517          	auipc	a0,0x4
    800057c0:	0f450513          	addi	a0,a0,244 # 800098b0 <_ZZ13_printIntegermiE6digits+0x18>
    800057c4:	00000097          	auipc	ra,0x0
    800057c8:	e94080e7          	jalr	-364(ra) # 80005658 <_Z12_printStringPKc>
        _printInteger(scause, 16);
    800057cc:	01000593          	li	a1,16
    800057d0:	00048513          	mv	a0,s1
    800057d4:	00000097          	auipc	ra,0x0
    800057d8:	ec8080e7          	jalr	-312(ra) # 8000569c <_Z13_printIntegermi>
        _printString(", SEPC: ");
    800057dc:	00004517          	auipc	a0,0x4
    800057e0:	0f450513          	addi	a0,a0,244 # 800098d0 <_ZZ13_printIntegermiE6digits+0x38>
    800057e4:	00000097          	auipc	ra,0x0
    800057e8:	e74080e7          	jalr	-396(ra) # 80005658 <_Z12_printStringPKc>
        _printInteger(sepc, 16);
    800057ec:	fd843503          	ld	a0,-40(s0)
    800057f0:	01000593          	li	a1,16
    800057f4:	00000097          	auipc	ra,0x0
    800057f8:	ea8080e7          	jalr	-344(ra) # 8000569c <_Z13_printIntegermi>
        _printString("\n");
    800057fc:	00004517          	auipc	a0,0x4
    80005800:	a5450513          	addi	a0,a0,-1452 # 80009250 <_ZTV12ConsumerSync+0x68>
    80005804:	00000097          	auipc	ra,0x0
    80005808:	e54080e7          	jalr	-428(ra) # 80005658 <_Z12_printStringPKc>
        while(1);
    8000580c:	0000006f          	j	8000580c <_ZN5Riscv20handleSupervisorTrapEv+0xbc>
        sepc += 4;
    80005810:	fd843783          	ld	a5,-40(s0)
    80005814:	00478793          	addi	a5,a5,4
    80005818:	fcf43c23          	sd	a5,-40(s0)
};

inline uint64 Riscv::r_stack_reg(uint64 reg)
{
    uint64 volatile regValue;
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    8000581c:	05043783          	ld	a5,80(s0)
    80005820:	f6f43423          	sd	a5,-152(s0)
    return regValue;
    80005824:	f6843783          	ld	a5,-152(s0)
        switch (call)
    80005828:	04200713          	li	a4,66
    8000582c:	20f76063          	bltu	a4,a5,80005a2c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
    80005830:	00279793          	slli	a5,a5,0x2
    80005834:	00004717          	auipc	a4,0x4
    80005838:	0a870713          	addi	a4,a4,168 # 800098dc <_ZZ13_printIntegermiE6digits+0x44>
    8000583c:	00e787b3          	add	a5,a5,a4
    80005840:	0007a783          	lw	a5,0(a5)
    80005844:	00e787b3          	add	a5,a5,a4
    80005848:	00078067          	jr	a5
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    8000584c:	05843783          	ld	a5,88(s0)
    80005850:	f6f43823          	sd	a5,-144(s0)
    return regValue;
    80005854:	f7043483          	ld	s1,-144(s0)
                void * ptr = MemoryAlloc::getInstance().mem_alloc(size);
    80005858:	00000097          	auipc	ra,0x0
    8000585c:	b18080e7          	jalr	-1256(ra) # 80005370 <_ZN11MemoryAlloc11getInstanceEv>
    80005860:	00048593          	mv	a1,s1
    80005864:	00000097          	auipc	ra,0x0
    80005868:	bdc080e7          	jalr	-1060(ra) # 80005440 <_ZN11MemoryAlloc9mem_allocEm>
}

inline void Riscv::w_stack_reg(uint64 reg, uint64 value)
{
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    8000586c:	04a43823          	sd	a0,80(s0)
}
    80005870:	1bc0006f          	j	80005a2c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005874:	05843783          	ld	a5,88(s0)
    80005878:	f6f43c23          	sd	a5,-136(s0)
    return regValue;
    8000587c:	f7843483          	ld	s1,-136(s0)
                int ret=MemoryAlloc::getInstance().mem_free(mem);
    80005880:	00000097          	auipc	ra,0x0
    80005884:	af0080e7          	jalr	-1296(ra) # 80005370 <_ZN11MemoryAlloc11getInstanceEv>
    80005888:	00048513          	mv	a0,s1
    8000588c:	00000097          	auipc	ra,0x0
    80005890:	ca0080e7          	jalr	-864(ra) # 8000552c <_ZN11MemoryAlloc8mem_freeEPv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005894:	04a43823          	sd	a0,80(s0)
}
    80005898:	1940006f          	j	80005a2c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
                size_t freeSpace=MemoryAlloc::getInstance().mem_get_free_space();
    8000589c:	00000097          	auipc	ra,0x0
    800058a0:	ad4080e7          	jalr	-1324(ra) # 80005370 <_ZN11MemoryAlloc11getInstanceEv>
    800058a4:	00000097          	auipc	ra,0x0
    800058a8:	d74080e7          	jalr	-652(ra) # 80005618 <_ZN11MemoryAlloc18mem_get_free_spaceEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800058ac:	04a43823          	sd	a0,80(s0)
}
    800058b0:	17c0006f          	j	80005a2c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
                size_t largestFreeBlock=MemoryAlloc::getInstance().mem_get_largest_free_block();
    800058b4:	00000097          	auipc	ra,0x0
    800058b8:	abc080e7          	jalr	-1348(ra) # 80005370 <_ZN11MemoryAlloc11getInstanceEv>
    800058bc:	00000097          	auipc	ra,0x0
    800058c0:	d7c080e7          	jalr	-644(ra) # 80005638 <_ZN11MemoryAlloc26mem_get_largest_free_blockEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800058c4:	04a43823          	sd	a0,80(s0)
}
    800058c8:	1640006f          	j	80005a2c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800058cc:	05843783          	ld	a5,88(s0)
    800058d0:	f8f43c23          	sd	a5,-104(s0)
    return regValue;
    800058d4:	f9843483          	ld	s1,-104(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800058d8:	06043783          	ld	a5,96(s0)
    800058dc:	f8f43823          	sd	a5,-112(s0)
    return regValue;
    800058e0:	f9043503          	ld	a0,-112(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800058e4:	06843783          	ld	a5,104(s0)
    800058e8:	f8f43423          	sd	a5,-120(s0)
    return regValue;
    800058ec:	f8843583          	ld	a1,-120(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800058f0:	07043783          	ld	a5,112(s0)
    800058f4:	f8f43023          	sd	a5,-128(s0)
    return regValue;
    800058f8:	f8043603          	ld	a2,-128(s0)
                TCB* thread = TCB::createThread((TCB::Body)start_routine, arg, (uint64*)stack);
    800058fc:	00001097          	auipc	ra,0x1
    80005900:	e40080e7          	jalr	-448(ra) # 8000673c <_ZN3TCB12createThreadEPFvPvES0_Pm>
                if (handle) *handle = (thread_t)thread;
    80005904:	00048463          	beqz	s1,8000590c <_ZN5Riscv20handleSupervisorTrapEv+0x1bc>
    80005908:	00a4b023          	sd	a0,0(s1)
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    8000590c:	00000793          	li	a5,0
    80005910:	04f43823          	sd	a5,80(s0)
}
    80005914:	1180006f          	j	80005a2c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
                TCB::exit();
    80005918:	00001097          	auipc	ra,0x1
    8000591c:	f28080e7          	jalr	-216(ra) # 80006840 <_ZN3TCB4exitEv>
                break;
    80005920:	10c0006f          	j	80005a2c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
                TCB::dispatch();
    80005924:	00001097          	auipc	ra,0x1
    80005928:	eac080e7          	jalr	-340(ra) # 800067d0 <_ZN3TCB8dispatchEv>
                break;
    8000592c:	1000006f          	j	80005a2c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005930:	05843783          	ld	a5,88(s0)
    80005934:	faf43423          	sd	a5,-88(s0)
    return regValue;
    80005938:	fa843503          	ld	a0,-88(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    8000593c:	06043783          	ld	a5,96(s0)
    80005940:	faf43023          	sd	a5,-96(s0)
    return regValue;
    80005944:	fa043583          	ld	a1,-96(s0)
                int ret = _Semaphore::createHandleSemaphore(handle, init);
    80005948:	0005859b          	sext.w	a1,a1
    8000594c:	00000097          	auipc	ra,0x0
    80005950:	4a8080e7          	jalr	1192(ra) # 80005df4 <_ZN10_Semaphore21createHandleSemaphoreEPPS_j>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005954:	04a43823          	sd	a0,80(s0)
}
    80005958:	0d40006f          	j	80005a2c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    8000595c:	05843783          	ld	a5,88(s0)
    80005960:	faf43823          	sd	a5,-80(s0)
    return regValue;
    80005964:	fb043483          	ld	s1,-80(s0)
                if (!sem) {
    80005968:	00049863          	bnez	s1,80005978 <_ZN5Riscv20handleSupervisorTrapEv+0x228>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    8000596c:	fff00793          	li	a5,-1
    80005970:	04f43823          	sd	a5,80(s0)
}
    80005974:	0b80006f          	j	80005a2c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
                delete sem;
    80005978:	00048513          	mv	a0,s1
    8000597c:	00000097          	auipc	ra,0x0
    80005980:	250080e7          	jalr	592(ra) # 80005bcc <_ZN10_SemaphoreD1Ev>
    80005984:	00048513          	mv	a0,s1
    80005988:	00001097          	auipc	ra,0x1
    8000598c:	884080e7          	jalr	-1916(ra) # 8000620c <_ZdlPv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005990:	00000793          	li	a5,0
    80005994:	04f43823          	sd	a5,80(s0)
}
    80005998:	0940006f          	j	80005a2c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    8000599c:	05843783          	ld	a5,88(s0)
    800059a0:	faf43c23          	sd	a5,-72(s0)
    return regValue;
    800059a4:	fb843503          	ld	a0,-72(s0)
                if (!sem) {
    800059a8:	00051863          	bnez	a0,800059b8 <_ZN5Riscv20handleSupervisorTrapEv+0x268>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800059ac:	fff00793          	li	a5,-1
    800059b0:	04f43823          	sd	a5,80(s0)
}
    800059b4:	0780006f          	j	80005a2c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
                int ret = sem->wait();
    800059b8:	00000097          	auipc	ra,0x0
    800059bc:	32c080e7          	jalr	812(ra) # 80005ce4 <_ZN10_Semaphore4waitEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800059c0:	04a43823          	sd	a0,80(s0)
}
    800059c4:	0680006f          	j	80005a2c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800059c8:	05843783          	ld	a5,88(s0)
    800059cc:	fcf43023          	sd	a5,-64(s0)
    return regValue;
    800059d0:	fc043503          	ld	a0,-64(s0)
                if (!sem) {
    800059d4:	00051863          	bnez	a0,800059e4 <_ZN5Riscv20handleSupervisorTrapEv+0x294>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800059d8:	fff00793          	li	a5,-1
    800059dc:	04f43823          	sd	a5,80(s0)
}
    800059e0:	04c0006f          	j	80005a2c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
                sem->signal();
    800059e4:	00000097          	auipc	ra,0x0
    800059e8:	3c8080e7          	jalr	968(ra) # 80005dac <_ZN10_Semaphore6signalEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800059ec:	00000793          	li	a5,0
    800059f0:	04f43823          	sd	a5,80(s0)
}
    800059f4:	0380006f          	j	80005a2c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
                char c = __getc();
    800059f8:	00003097          	auipc	ra,0x3
    800059fc:	f80080e7          	jalr	-128(ra) # 80008978 <__getc>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005a00:	04a43823          	sd	a0,80(s0)
}
    80005a04:	0280006f          	j	80005a2c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005a08:	05843783          	ld	a5,88(s0)
    80005a0c:	fcf43423          	sd	a5,-56(s0)
    return regValue;
    80005a10:	fc843503          	ld	a0,-56(s0)
                __putc(r_stack_reg(A1));
    80005a14:	0ff57513          	andi	a0,a0,255
    80005a18:	00003097          	auipc	ra,0x3
    80005a1c:	f24080e7          	jalr	-220(ra) # 8000893c <__putc>
                break;
    80005a20:	00c0006f          	j	80005a2c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>
    asm volatile ("csrc sip, %[mask]" : : [mask] "r"(mask));
    80005a24:	00200793          	li	a5,2
    80005a28:	1447b073          	csrc	sip,a5
    }
    
    w_sstatus(sstatus);
    80005a2c:	fd043783          	ld	a5,-48(s0)
    asm volatile ("csrw sstatus, %[sstatus]" : : [sstatus] "r"(sstatus));
    80005a30:	10079073          	csrw	sstatus,a5
    w_sepc(sepc);
    80005a34:	fd843783          	ld	a5,-40(s0)
    asm volatile ("csrw sepc, %[sepc]" : : [sepc] "r"(sepc));
    80005a38:	14179073          	csrw	sepc,a5
    80005a3c:	0a813083          	ld	ra,168(sp)
    80005a40:	0a013403          	ld	s0,160(sp)
    80005a44:	09813483          	ld	s1,152(sp)
    80005a48:	0b010113          	addi	sp,sp,176
    80005a4c:	00008067          	ret
        console_handler();
    80005a50:	00003097          	auipc	ra,0x3
    80005a54:	f60080e7          	jalr	-160(ra) # 800089b0 <console_handler>
    80005a58:	fd5ff06f          	j	80005a2c <_ZN5Riscv20handleSupervisorTrapEv+0x2dc>

0000000080005a5c <_Z41__static_initialization_and_destruction_0ii>:
}

void Scheduler::put(TCB *tcb)
{
    readyThreadQueue.addLast(tcb);
    80005a5c:	ff010113          	addi	sp,sp,-16
    80005a60:	00813423          	sd	s0,8(sp)
    80005a64:	01010413          	addi	s0,sp,16
    80005a68:	00100793          	li	a5,1
    80005a6c:	00f50863          	beq	a0,a5,80005a7c <_Z41__static_initialization_and_destruction_0ii+0x20>
    80005a70:	00813403          	ld	s0,8(sp)
    80005a74:	01010113          	addi	sp,sp,16
    80005a78:	00008067          	ret
    80005a7c:	000107b7          	lui	a5,0x10
    80005a80:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80005a84:	fef596e3          	bne	a1,a5,80005a70 <_Z41__static_initialization_and_destruction_0ii+0x14>
        Elem *next;
        Elem(T* data,Elem *next):data(data),next(next){};
    };
    Elem *head,*tail;
public:
    List():head(0),tail(0){};
    80005a88:	00006797          	auipc	a5,0x6
    80005a8c:	28878793          	addi	a5,a5,648 # 8000bd10 <_ZN9Scheduler16readyThreadQueueE>
    80005a90:	0007b023          	sd	zero,0(a5)
    80005a94:	0007b423          	sd	zero,8(a5)
    80005a98:	fd9ff06f          	j	80005a70 <_Z41__static_initialization_and_destruction_0ii+0x14>

0000000080005a9c <_ZN9Scheduler3getEv>:
{
    80005a9c:	fe010113          	addi	sp,sp,-32
    80005aa0:	00113c23          	sd	ra,24(sp)
    80005aa4:	00813823          	sd	s0,16(sp)
    80005aa8:	00913423          	sd	s1,8(sp)
    80005aac:	02010413          	addi	s0,sp,32
            head=tail=elem;
        }
    }

    T* removeFirst(){
        if(!head){
    80005ab0:	00006517          	auipc	a0,0x6
    80005ab4:	26053503          	ld	a0,608(a0) # 8000bd10 <_ZN9Scheduler16readyThreadQueueE>
    80005ab8:	04050263          	beqz	a0,80005afc <_ZN9Scheduler3getEv+0x60>
            return 0;
        }
        else{
            Elem *elem=head;
            head=head->next;
    80005abc:	00853783          	ld	a5,8(a0)
    80005ac0:	00006717          	auipc	a4,0x6
    80005ac4:	24f73823          	sd	a5,592(a4) # 8000bd10 <_ZN9Scheduler16readyThreadQueueE>
            if(!head){
    80005ac8:	02078463          	beqz	a5,80005af0 <_ZN9Scheduler3getEv+0x54>
                tail=0;
            }
            T* ret=elem->data;
    80005acc:	00053483          	ld	s1,0(a0)
            delete elem;
    80005ad0:	00000097          	auipc	ra,0x0
    80005ad4:	73c080e7          	jalr	1852(ra) # 8000620c <_ZdlPv>
}
    80005ad8:	00048513          	mv	a0,s1
    80005adc:	01813083          	ld	ra,24(sp)
    80005ae0:	01013403          	ld	s0,16(sp)
    80005ae4:	00813483          	ld	s1,8(sp)
    80005ae8:	02010113          	addi	sp,sp,32
    80005aec:	00008067          	ret
                tail=0;
    80005af0:	00006797          	auipc	a5,0x6
    80005af4:	2207b423          	sd	zero,552(a5) # 8000bd18 <_ZN9Scheduler16readyThreadQueueE+0x8>
    80005af8:	fd5ff06f          	j	80005acc <_ZN9Scheduler3getEv+0x30>
            return 0;
    80005afc:	00050493          	mv	s1,a0
    return readyThreadQueue.removeFirst();
    80005b00:	fd9ff06f          	j	80005ad8 <_ZN9Scheduler3getEv+0x3c>

0000000080005b04 <_ZN9Scheduler3putEP3TCB>:
{
    80005b04:	fe010113          	addi	sp,sp,-32
    80005b08:	00113c23          	sd	ra,24(sp)
    80005b0c:	00813823          	sd	s0,16(sp)
    80005b10:	00913423          	sd	s1,8(sp)
    80005b14:	02010413          	addi	s0,sp,32
    80005b18:	00050493          	mv	s1,a0
        Elem *elem=new Elem(data,0);
    80005b1c:	01000513          	li	a0,16
    80005b20:	00000097          	auipc	ra,0x0
    80005b24:	69c080e7          	jalr	1692(ra) # 800061bc <_Znwm>
        Elem(T* data,Elem *next):data(data),next(next){};
    80005b28:	00953023          	sd	s1,0(a0)
    80005b2c:	00053423          	sd	zero,8(a0)
        if(tail){
    80005b30:	00006797          	auipc	a5,0x6
    80005b34:	1e87b783          	ld	a5,488(a5) # 8000bd18 <_ZN9Scheduler16readyThreadQueueE+0x8>
    80005b38:	02078263          	beqz	a5,80005b5c <_ZN9Scheduler3putEP3TCB+0x58>
            tail->next=elem;
    80005b3c:	00a7b423          	sd	a0,8(a5)
            tail=elem;
    80005b40:	00006797          	auipc	a5,0x6
    80005b44:	1ca7bc23          	sd	a0,472(a5) # 8000bd18 <_ZN9Scheduler16readyThreadQueueE+0x8>
    80005b48:	01813083          	ld	ra,24(sp)
    80005b4c:	01013403          	ld	s0,16(sp)
    80005b50:	00813483          	ld	s1,8(sp)
    80005b54:	02010113          	addi	sp,sp,32
    80005b58:	00008067          	ret
            head=tail=elem;
    80005b5c:	00006797          	auipc	a5,0x6
    80005b60:	1b478793          	addi	a5,a5,436 # 8000bd10 <_ZN9Scheduler16readyThreadQueueE>
    80005b64:	00a7b423          	sd	a0,8(a5)
    80005b68:	00a7b023          	sd	a0,0(a5)
    80005b6c:	fddff06f          	j	80005b48 <_ZN9Scheduler3putEP3TCB+0x44>

0000000080005b70 <_GLOBAL__sub_I__ZN9Scheduler16readyThreadQueueE>:
    80005b70:	ff010113          	addi	sp,sp,-16
    80005b74:	00113423          	sd	ra,8(sp)
    80005b78:	00813023          	sd	s0,0(sp)
    80005b7c:	01010413          	addi	s0,sp,16
    80005b80:	000105b7          	lui	a1,0x10
    80005b84:	fff58593          	addi	a1,a1,-1 # ffff <_entry-0x7fff0001>
    80005b88:	00100513          	li	a0,1
    80005b8c:	00000097          	auipc	ra,0x0
    80005b90:	ed0080e7          	jalr	-304(ra) # 80005a5c <_Z41__static_initialization_and_destruction_0ii>
    80005b94:	00813083          	ld	ra,8(sp)
    80005b98:	00013403          	ld	s0,0(sp)
    80005b9c:	01010113          	addi	sp,sp,16
    80005ba0:	00008067          	ret

0000000080005ba4 <_ZN10_SemaphoreC1Ei>:
#include "../h/tcb.hpp"
#include "../h/scheduler.hpp"
#include "../h/MemoryAlloc.hpp"
#include "../h/syscall_cpp.hpp"

_Semaphore::_Semaphore(int init): value(init), closed(false), blockedQueue() {}
    80005ba4:	ff010113          	addi	sp,sp,-16
    80005ba8:	00813423          	sd	s0,8(sp)
    80005bac:	01010413          	addi	s0,sp,16
    80005bb0:	00b52023          	sw	a1,0(a0)
    80005bb4:	00050223          	sb	zero,4(a0)
        Elem *next;
        Elem(T* data,Elem *next):data(data),next(next){};
    };
    Elem *head,*tail;
public:
    List():head(0),tail(0){};
    80005bb8:	00053423          	sd	zero,8(a0)
    80005bbc:	00053823          	sd	zero,16(a0)
    80005bc0:	00813403          	ld	s0,8(sp)
    80005bc4:	01010113          	addi	sp,sp,16
    80005bc8:	00008067          	ret

0000000080005bcc <_ZN10_SemaphoreD1Ev>:


_Semaphore::~_Semaphore() {
    80005bcc:	fe010113          	addi	sp,sp,-32
    80005bd0:	00113c23          	sd	ra,24(sp)
    80005bd4:	00813823          	sd	s0,16(sp)
    80005bd8:	00913423          	sd	s1,8(sp)
    80005bdc:	01213023          	sd	s2,0(sp)
    80005be0:	02010413          	addi	s0,sp,32
    80005be4:	00050913          	mv	s2,a0
    80005be8:	0240006f          	j	80005c0c <_ZN10_SemaphoreD1Ev+0x40>
            Elem *elem=head;
            head=head->next;
            if(!head){
                tail=0;
            }
            T* ret=elem->data;
    80005bec:	00053483          	ld	s1,0(a0)
            delete elem;
    80005bf0:	00000097          	auipc	ra,0x0
    80005bf4:	61c080e7          	jalr	1564(ra) # 8000620c <_ZdlPv>
    while (TCB* t = blockedQueue.removeFirst()) {
    80005bf8:	02048c63          	beqz	s1,80005c30 <_ZN10_SemaphoreD1Ev+0x64>
public:
    ~TCB() { delete stack; }

    bool isFinished() const { return finished; }

    void setFinished(bool value) { finished = value; }
    80005bfc:	02048823          	sb	zero,48(s1)
        t->setFinished(false);
        Scheduler::put(t);
    80005c00:	00048513          	mv	a0,s1
    80005c04:	00000097          	auipc	ra,0x0
    80005c08:	f00080e7          	jalr	-256(ra) # 80005b04 <_ZN9Scheduler3putEP3TCB>
        if(!head){
    80005c0c:	00893503          	ld	a0,8(s2)
    80005c10:	00050c63          	beqz	a0,80005c28 <_ZN10_SemaphoreD1Ev+0x5c>
            head=head->next;
    80005c14:	00853783          	ld	a5,8(a0)
    80005c18:	00f93423          	sd	a5,8(s2)
            if(!head){
    80005c1c:	fc0798e3          	bnez	a5,80005bec <_ZN10_SemaphoreD1Ev+0x20>
                tail=0;
    80005c20:	00093823          	sd	zero,16(s2)
    80005c24:	fc9ff06f          	j	80005bec <_ZN10_SemaphoreD1Ev+0x20>
            return 0;
    80005c28:	00050493          	mv	s1,a0
    80005c2c:	fcdff06f          	j	80005bf8 <_ZN10_SemaphoreD1Ev+0x2c>
    }
}
    80005c30:	01813083          	ld	ra,24(sp)
    80005c34:	01013403          	ld	s0,16(sp)
    80005c38:	00813483          	ld	s1,8(sp)
    80005c3c:	00013903          	ld	s2,0(sp)
    80005c40:	02010113          	addi	sp,sp,32
    80005c44:	00008067          	ret

0000000080005c48 <_ZN10_Semaphore5blockEv>:
    if(value <= 0){
        unblock();
    }
}

void _Semaphore::block() {
    80005c48:	fd010113          	addi	sp,sp,-48
    80005c4c:	02113423          	sd	ra,40(sp)
    80005c50:	02813023          	sd	s0,32(sp)
    80005c54:	00913c23          	sd	s1,24(sp)
    80005c58:	01213823          	sd	s2,16(sp)
    80005c5c:	01313423          	sd	s3,8(sp)
    80005c60:	03010413          	addi	s0,sp,48
    if(TCB::running->isFinished()) return;
    80005c64:	00006917          	auipc	s2,0x6
    80005c68:	07c93903          	ld	s2,124(s2) # 8000bce0 <_ZN3TCB7runningE>
    bool isFinished() const { return finished; }
    80005c6c:	03094783          	lbu	a5,48(s2)
    80005c70:	02078063          	beqz	a5,80005c90 <_ZN10_Semaphore5blockEv+0x48>

    blockedQueue.addLast(TCB::running);
    TCB::running->setBlocked(true);
    TCB::dispatch();
}
    80005c74:	02813083          	ld	ra,40(sp)
    80005c78:	02013403          	ld	s0,32(sp)
    80005c7c:	01813483          	ld	s1,24(sp)
    80005c80:	01013903          	ld	s2,16(sp)
    80005c84:	00813983          	ld	s3,8(sp)
    80005c88:	03010113          	addi	sp,sp,48
    80005c8c:	00008067          	ret
    80005c90:	00050493          	mv	s1,a0
    blockedQueue.addLast(TCB::running);
    80005c94:	00850993          	addi	s3,a0,8
        Elem *elem=new Elem(data,0);
    80005c98:	01000513          	li	a0,16
    80005c9c:	00000097          	auipc	ra,0x0
    80005ca0:	520080e7          	jalr	1312(ra) # 800061bc <_Znwm>
        Elem(T* data,Elem *next):data(data),next(next){};
    80005ca4:	01253023          	sd	s2,0(a0)
    80005ca8:	00053423          	sd	zero,8(a0)
        if(tail){
    80005cac:	0089b783          	ld	a5,8(s3)
    80005cb0:	02078463          	beqz	a5,80005cd8 <_ZN10_Semaphore5blockEv+0x90>
            tail->next=elem;
    80005cb4:	00a7b423          	sd	a0,8(a5)
            tail=elem;
    80005cb8:	00a9b423          	sd	a0,8(s3)

    
    bool isBlocked() const { return blocked; }

    void setBlocked(bool value) { blocked = value; }
    80005cbc:	00006797          	auipc	a5,0x6
    80005cc0:	0247b783          	ld	a5,36(a5) # 8000bce0 <_ZN3TCB7runningE>
    80005cc4:	00100713          	li	a4,1
    80005cc8:	02e788a3          	sb	a4,49(a5)
    TCB::dispatch();
    80005ccc:	00001097          	auipc	ra,0x1
    80005cd0:	b04080e7          	jalr	-1276(ra) # 800067d0 <_ZN3TCB8dispatchEv>
    80005cd4:	fa1ff06f          	j	80005c74 <_ZN10_Semaphore5blockEv+0x2c>
            head=tail=elem;
    80005cd8:	00a9b423          	sd	a0,8(s3)
    80005cdc:	00a4b423          	sd	a0,8(s1)
    80005ce0:	fddff06f          	j	80005cbc <_ZN10_Semaphore5blockEv+0x74>

0000000080005ce4 <_ZN10_Semaphore4waitEv>:
    if(closed)return -1;
    80005ce4:	00454783          	lbu	a5,4(a0)
    80005ce8:	04079663          	bnez	a5,80005d34 <_ZN10_Semaphore4waitEv+0x50>
    value--;
    80005cec:	00052783          	lw	a5,0(a0)
    80005cf0:	fff7879b          	addiw	a5,a5,-1
    80005cf4:	0007871b          	sext.w	a4,a5
    80005cf8:	00f52023          	sw	a5,0(a0)
    if(value < 0){
    80005cfc:	00074663          	bltz	a4,80005d08 <_ZN10_Semaphore4waitEv+0x24>
   return 0;
    80005d00:	00000513          	li	a0,0
}
    80005d04:	00008067          	ret
int _Semaphore::wait() {
    80005d08:	ff010113          	addi	sp,sp,-16
    80005d0c:	00113423          	sd	ra,8(sp)
    80005d10:	00813023          	sd	s0,0(sp)
    80005d14:	01010413          	addi	s0,sp,16
        block();
    80005d18:	00000097          	auipc	ra,0x0
    80005d1c:	f30080e7          	jalr	-208(ra) # 80005c48 <_ZN10_Semaphore5blockEv>
   return 0;
    80005d20:	00000513          	li	a0,0
}
    80005d24:	00813083          	ld	ra,8(sp)
    80005d28:	00013403          	ld	s0,0(sp)
    80005d2c:	01010113          	addi	sp,sp,16
    80005d30:	00008067          	ret
    if(closed)return -1;
    80005d34:	fff00513          	li	a0,-1
    80005d38:	00008067          	ret

0000000080005d3c <_ZN10_Semaphore7unblockEv>:

void _Semaphore::unblock() {
    80005d3c:	fe010113          	addi	sp,sp,-32
    80005d40:	00113c23          	sd	ra,24(sp)
    80005d44:	00813823          	sd	s0,16(sp)
    80005d48:	00913423          	sd	s1,8(sp)
    80005d4c:	02010413          	addi	s0,sp,32
    80005d50:	00050793          	mv	a5,a0
        if(!head){
    80005d54:	00853503          	ld	a0,8(a0)
    80005d58:	04050663          	beqz	a0,80005da4 <_ZN10_Semaphore7unblockEv+0x68>
            head=head->next;
    80005d5c:	00853703          	ld	a4,8(a0)
    80005d60:	00e7b423          	sd	a4,8(a5)
            if(!head){
    80005d64:	02070c63          	beqz	a4,80005d9c <_ZN10_Semaphore7unblockEv+0x60>
            T* ret=elem->data;
    80005d68:	00053483          	ld	s1,0(a0)
            delete elem;
    80005d6c:	00000097          	auipc	ra,0x0
    80005d70:	4a0080e7          	jalr	1184(ra) # 8000620c <_ZdlPv>
   TCB* t= blockedQueue.removeFirst();
   if(t){
    80005d74:	00048a63          	beqz	s1,80005d88 <_ZN10_Semaphore7unblockEv+0x4c>
    80005d78:	020488a3          	sb	zero,49(s1)
        t->setBlocked(false);
        Scheduler::put(t);
    80005d7c:	00048513          	mv	a0,s1
    80005d80:	00000097          	auipc	ra,0x0
    80005d84:	d84080e7          	jalr	-636(ra) # 80005b04 <_ZN9Scheduler3putEP3TCB>
   }
}
    80005d88:	01813083          	ld	ra,24(sp)
    80005d8c:	01013403          	ld	s0,16(sp)
    80005d90:	00813483          	ld	s1,8(sp)
    80005d94:	02010113          	addi	sp,sp,32
    80005d98:	00008067          	ret
                tail=0;
    80005d9c:	0007b823          	sd	zero,16(a5)
    80005da0:	fc9ff06f          	j	80005d68 <_ZN10_Semaphore7unblockEv+0x2c>
            return 0;
    80005da4:	00050493          	mv	s1,a0
    80005da8:	fcdff06f          	j	80005d74 <_ZN10_Semaphore7unblockEv+0x38>

0000000080005dac <_ZN10_Semaphore6signalEv>:
    if(closed) return;
    80005dac:	00454783          	lbu	a5,4(a0)
    80005db0:	00079c63          	bnez	a5,80005dc8 <_ZN10_Semaphore6signalEv+0x1c>
    value++;
    80005db4:	00052783          	lw	a5,0(a0)
    80005db8:	0017879b          	addiw	a5,a5,1
    80005dbc:	0007871b          	sext.w	a4,a5
    80005dc0:	00f52023          	sw	a5,0(a0)
    if(value <= 0){
    80005dc4:	00e05463          	blez	a4,80005dcc <_ZN10_Semaphore6signalEv+0x20>
    80005dc8:	00008067          	ret
void _Semaphore::signal() {
    80005dcc:	ff010113          	addi	sp,sp,-16
    80005dd0:	00113423          	sd	ra,8(sp)
    80005dd4:	00813023          	sd	s0,0(sp)
    80005dd8:	01010413          	addi	s0,sp,16
        unblock();
    80005ddc:	00000097          	auipc	ra,0x0
    80005de0:	f60080e7          	jalr	-160(ra) # 80005d3c <_ZN10_Semaphore7unblockEv>
}
    80005de4:	00813083          	ld	ra,8(sp)
    80005de8:	00013403          	ld	s0,0(sp)
    80005dec:	01010113          	addi	sp,sp,16
    80005df0:	00008067          	ret

0000000080005df4 <_ZN10_Semaphore21createHandleSemaphoreEPPS_j>:
int _Semaphore::createHandleSemaphore(_Semaphore** handle, unsigned init) {
    if (!handle) return -1;
    80005df4:	06050463          	beqz	a0,80005e5c <_ZN10_Semaphore21createHandleSemaphoreEPPS_j+0x68>
int _Semaphore::createHandleSemaphore(_Semaphore** handle, unsigned init) {
    80005df8:	fd010113          	addi	sp,sp,-48
    80005dfc:	02113423          	sd	ra,40(sp)
    80005e00:	02813023          	sd	s0,32(sp)
    80005e04:	00913c23          	sd	s1,24(sp)
    80005e08:	01213823          	sd	s2,16(sp)
    80005e0c:	01313423          	sd	s3,8(sp)
    80005e10:	03010413          	addi	s0,sp,48
    80005e14:	00050493          	mv	s1,a0
    80005e18:	00058913          	mv	s2,a1

    *handle = new _Semaphore(init);
    80005e1c:	01800513          	li	a0,24
    80005e20:	00000097          	auipc	ra,0x0
    80005e24:	39c080e7          	jalr	924(ra) # 800061bc <_Znwm>
    80005e28:	00050993          	mv	s3,a0
    80005e2c:	00090593          	mv	a1,s2
    80005e30:	00000097          	auipc	ra,0x0
    80005e34:	d74080e7          	jalr	-652(ra) # 80005ba4 <_ZN10_SemaphoreC1Ei>
    80005e38:	0134b023          	sd	s3,0(s1)

    return 0;
    80005e3c:	00000513          	li	a0,0
    80005e40:	02813083          	ld	ra,40(sp)
    80005e44:	02013403          	ld	s0,32(sp)
    80005e48:	01813483          	ld	s1,24(sp)
    80005e4c:	01013903          	ld	s2,16(sp)
    80005e50:	00813983          	ld	s3,8(sp)
    80005e54:	03010113          	addi	sp,sp,48
    80005e58:	00008067          	ret
    if (!handle) return -1;
    80005e5c:	fff00513          	li	a0,-1
    80005e60:	00008067          	ret

0000000080005e64 <_Z9mem_allocm>:
#include "../h/syscall_c.hpp"



void *mem_alloc(size_t size) {
    80005e64:	ff010113          	addi	sp,sp,-16
    80005e68:	00813423          	sd	s0,8(sp)
    80005e6c:	01010413          	addi	s0,sp,16
    if(size==0) return nullptr;
    80005e70:	02050663          	beqz	a0,80005e9c <_Z9mem_allocm+0x38>
    size = (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;     
    80005e74:	03f50513          	addi	a0,a0,63
    80005e78:	00655513          	srli	a0,a0,0x6
    asm volatile("mv a1, %[blocksize]" : :[blocksize] "r"(size));
    80005e7c:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(MEM_ALLOC));
    80005e80:	00100793          	li	a5,1
    80005e84:	00078513          	mv	a0,a5

    asm volatile("ecall");
    80005e88:	00000073          	ecall

    void *ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005e8c:	00050513          	mv	a0,a0
    return ret;
}
    80005e90:	00813403          	ld	s0,8(sp)
    80005e94:	01010113          	addi	sp,sp,16
    80005e98:	00008067          	ret
    if(size==0) return nullptr;
    80005e9c:	00000513          	li	a0,0
    80005ea0:	ff1ff06f          	j	80005e90 <_Z9mem_allocm+0x2c>

0000000080005ea4 <_Z8mem_freePv>:

int mem_free(void *mem) {
    80005ea4:	ff010113          	addi	sp,sp,-16
    80005ea8:	00813423          	sd	s0,8(sp)
    80005eac:	01010413          	addi	s0,sp,16
    if(mem==nullptr) return -1;
    80005eb0:	02050463          	beqz	a0,80005ed8 <_Z8mem_freePv+0x34>
    asm volatile("mv a1, %[mem]" : :[mem] "r"(mem));
    80005eb4:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(MEM_FREE));
    80005eb8:	00200793          	li	a5,2
    80005ebc:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005ec0:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005ec4:	00050513          	mv	a0,a0
    return ret;
    80005ec8:	0005051b          	sext.w	a0,a0
}
    80005ecc:	00813403          	ld	s0,8(sp)
    80005ed0:	01010113          	addi	sp,sp,16
    80005ed4:	00008067          	ret
    if(mem==nullptr) return -1;
    80005ed8:	fff00513          	li	a0,-1
    80005edc:	ff1ff06f          	j	80005ecc <_Z8mem_freePv+0x28>

0000000080005ee0 <_Z18mem_get_free_spacev>:

size_t mem_get_free_space() {
    80005ee0:	ff010113          	addi	sp,sp,-16
    80005ee4:	00813423          	sd	s0,8(sp)
    80005ee8:	01010413          	addi	s0,sp,16
    asm volatile("mv a0,%0"::"r"(MEM_GET_FREE_SPACE));
    80005eec:	00300793          	li	a5,3
    80005ef0:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005ef4:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005ef8:	00050513          	mv	a0,a0
    return ret;
}
    80005efc:	00813403          	ld	s0,8(sp)
    80005f00:	01010113          	addi	sp,sp,16
    80005f04:	00008067          	ret

0000000080005f08 <_Z26mem_get_largest_free_blockv>:

size_t mem_get_largest_free_block() {
    80005f08:	ff010113          	addi	sp,sp,-16
    80005f0c:	00813423          	sd	s0,8(sp)
    80005f10:	01010413          	addi	s0,sp,16
    asm volatile("mv a0,%0"::"r"(MEM_GET_LARGEST_FREE_BLOCK));
    80005f14:	00400793          	li	a5,4
    80005f18:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005f1c:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005f20:	00050513          	mv	a0,a0
    return ret;
}
    80005f24:	00813403          	ld	s0,8(sp)
    80005f28:	01010113          	addi	sp,sp,16
    80005f2c:	00008067          	ret

0000000080005f30 <_Z13thread_createPP7_threadPFvPvES2_>:

int thread_create(thread_t *handle, void(*start_routine)(void *), void *arg) {
    80005f30:	fd010113          	addi	sp,sp,-48
    80005f34:	02113423          	sd	ra,40(sp)
    80005f38:	02813023          	sd	s0,32(sp)
    80005f3c:	00913c23          	sd	s1,24(sp)
    80005f40:	01213823          	sd	s2,16(sp)
    80005f44:	01313423          	sd	s3,8(sp)
    80005f48:	03010413          	addi	s0,sp,48
    80005f4c:	00050913          	mv	s2,a0
    80005f50:	00058493          	mv	s1,a1
    80005f54:	00060993          	mv	s3,a2
    void *stack_space = nullptr;
    if (start_routine) {
    80005f58:	04058863          	beqz	a1,80005fa8 <_Z13thread_createPP7_threadPFvPvES2_+0x78>
        stack_space = mem_alloc(DEFAULT_STACK_SIZE);
    80005f5c:	00001537          	lui	a0,0x1
    80005f60:	00000097          	auipc	ra,0x0
    80005f64:	f04080e7          	jalr	-252(ra) # 80005e64 <_Z9mem_allocm>
    }
    asm volatile("mv a4, %[stack]"         : : [stack] "r"(stack_space));
    80005f68:	00050713          	mv	a4,a0
    asm volatile("mv a3, %[arg]"           : : [arg] "r"(arg));
    80005f6c:	00098693          	mv	a3,s3
    asm volatile("mv a2, %[start_routine]" : : [start_routine] "r"(start_routine));
    80005f70:	00048613          	mv	a2,s1
    asm volatile("mv a1, %[handle]"        : : [handle] "r"(handle));
    80005f74:	00090593          	mv	a1,s2
    asm volatile("mv a0, %0"               : : "r"(THREAD_CREATE));
    80005f78:	01100793          	li	a5,17
    80005f7c:	00078513          	mv	a0,a5

    asm volatile("ecall");
    80005f80:	00000073          	ecall

    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005f84:	00050513          	mv	a0,a0
    return ret;
}
    80005f88:	0005051b          	sext.w	a0,a0
    80005f8c:	02813083          	ld	ra,40(sp)
    80005f90:	02013403          	ld	s0,32(sp)
    80005f94:	01813483          	ld	s1,24(sp)
    80005f98:	01013903          	ld	s2,16(sp)
    80005f9c:	00813983          	ld	s3,8(sp)
    80005fa0:	03010113          	addi	sp,sp,48
    80005fa4:	00008067          	ret
    void *stack_space = nullptr;
    80005fa8:	00000513          	li	a0,0
    80005fac:	fbdff06f          	j	80005f68 <_Z13thread_createPP7_threadPFvPvES2_+0x38>

0000000080005fb0 <_Z11thread_exitv>:

int thread_exit() {
    80005fb0:	ff010113          	addi	sp,sp,-16
    80005fb4:	00813423          	sd	s0,8(sp)
    80005fb8:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(THREAD_EXIT));
    80005fbc:	01200793          	li	a5,18
    80005fc0:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005fc4:	00000073          	ecall

    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005fc8:	00050513          	mv	a0,a0
    return ret;
}
    80005fcc:	0005051b          	sext.w	a0,a0
    80005fd0:	00813403          	ld	s0,8(sp)
    80005fd4:	01010113          	addi	sp,sp,16
    80005fd8:	00008067          	ret

0000000080005fdc <_Z15thread_dispatchv>:

void thread_dispatch() {
    80005fdc:	ff010113          	addi	sp,sp,-16
    80005fe0:	00813423          	sd	s0,8(sp)
    80005fe4:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(THREAD_DISPATCH));
    80005fe8:	01300793          	li	a5,19
    80005fec:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005ff0:	00000073          	ecall
}
    80005ff4:	00813403          	ld	s0,8(sp)
    80005ff8:	01010113          	addi	sp,sp,16
    80005ffc:	00008067          	ret

0000000080006000 <_Z8sem_openPP4_semj>:

int sem_open(sem_t *handle, unsigned init) {
    80006000:	ff010113          	addi	sp,sp,-16
    80006004:	00813423          	sd	s0,8(sp)
    80006008:	01010413          	addi	s0,sp,16
    asm volatile("mv a2, %[init]"::[init] "r"(init));
    8000600c:	00058613          	mv	a2,a1
    asm volatile("mv a1, %[handle]"::[handle] "r"(handle));
    80006010:	00050593          	mv	a1,a0
    asm volatile("mv a0, %0"::"r"(SEM_OPEN));
    80006014:	02100793          	li	a5,33
    80006018:	00078513          	mv	a0,a5
    asm volatile("ecall");
    8000601c:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80006020:	00050513          	mv	a0,a0
    return ret;
}
    80006024:	0005051b          	sext.w	a0,a0
    80006028:	00813403          	ld	s0,8(sp)
    8000602c:	01010113          	addi	sp,sp,16
    80006030:	00008067          	ret

0000000080006034 <_Z9sem_closeP4_sem>:

int sem_close(sem_t handle) {
    80006034:	ff010113          	addi	sp,sp,-16
    80006038:	00813423          	sd	s0,8(sp)
    8000603c:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    80006040:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_CLOSE));
    80006044:	02200793          	li	a5,34
    80006048:	00078513          	mv	a0,a5
    asm volatile("ecall");
    8000604c:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80006050:	00050513          	mv	a0,a0
    return ret;
}
    80006054:	0005051b          	sext.w	a0,a0
    80006058:	00813403          	ld	s0,8(sp)
    8000605c:	01010113          	addi	sp,sp,16
    80006060:	00008067          	ret

0000000080006064 <_Z8sem_waitP4_sem>:

int sem_wait(sem_t handle) {
    80006064:	ff010113          	addi	sp,sp,-16
    80006068:	00813423          	sd	s0,8(sp)
    8000606c:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    80006070:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_WAIT));
    80006074:	02300793          	li	a5,35
    80006078:	00078513          	mv	a0,a5
    asm volatile("ecall");
    8000607c:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80006080:	00050513          	mv	a0,a0
    return ret;
}
    80006084:	0005051b          	sext.w	a0,a0
    80006088:	00813403          	ld	s0,8(sp)
    8000608c:	01010113          	addi	sp,sp,16
    80006090:	00008067          	ret

0000000080006094 <_Z10sem_signalP4_sem>:

int sem_signal(sem_t handle) {
    80006094:	ff010113          	addi	sp,sp,-16
    80006098:	00813423          	sd	s0,8(sp)
    8000609c:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    800060a0:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_SIGNAL));
    800060a4:	02400793          	li	a5,36
    800060a8:	00078513          	mv	a0,a5
    asm volatile("ecall");
    800060ac:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    800060b0:	00050513          	mv	a0,a0
    return ret;
}
    800060b4:	0005051b          	sext.w	a0,a0
    800060b8:	00813403          	ld	s0,8(sp)
    800060bc:	01010113          	addi	sp,sp,16
    800060c0:	00008067          	ret

00000000800060c4 <_Z10time_sleepm>:

int time_sleep(time_t ms) {
    800060c4:	ff010113          	addi	sp,sp,-16
    800060c8:	00813423          	sd	s0,8(sp)
    800060cc:	01010413          	addi	s0,sp,16
    return 0;
}
    800060d0:	00000513          	li	a0,0
    800060d4:	00813403          	ld	s0,8(sp)
    800060d8:	01010113          	addi	sp,sp,16
    800060dc:	00008067          	ret

00000000800060e0 <_Z4getcv>:

char getc() {
    800060e0:	ff010113          	addi	sp,sp,-16
    800060e4:	00813423          	sd	s0,8(sp)
    800060e8:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(GETC));
    800060ec:	04100793          	li	a5,65
    800060f0:	00078513          	mv	a0,a5
    asm volatile("ecall");
    800060f4:	00000073          	ecall
    char c;
    asm volatile("mv %[c], a0" : [c] "=r"(c));
    800060f8:	00050513          	mv	a0,a0
    return c;
}
    800060fc:	0ff57513          	andi	a0,a0,255
    80006100:	00813403          	ld	s0,8(sp)
    80006104:	01010113          	addi	sp,sp,16
    80006108:	00008067          	ret

000000008000610c <_Z4putcc>:

void putc(char c) {
    8000610c:	ff010113          	addi	sp,sp,-16
    80006110:	00813423          	sd	s0,8(sp)
    80006114:	01010413          	addi	s0,sp,16
    asm volatile("mv a1, %[ch]" : : [ch] "r"(c));
    80006118:	00050593          	mv	a1,a0
    asm volatile("mv a0, %0" :: "r"(PUTC));
    8000611c:	04200793          	li	a5,66
    80006120:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80006124:	00000073          	ecall
    80006128:	00813403          	ld	s0,8(sp)
    8000612c:	01010113          	addi	sp,sp,16
    80006130:	00008067          	ret

0000000080006134 <_ZN6ThreadD1Ev>:

Thread::Thread(void (*body)(void*), void* arg): handle(nullptr), body(body), arg(arg) {}

Thread::Thread(): handle(nullptr), body(wrapper), arg(this) {}

Thread::~Thread() {}
    80006134:	ff010113          	addi	sp,sp,-16
    80006138:	00813423          	sd	s0,8(sp)
    8000613c:	01010413          	addi	s0,sp,16
    80006140:	00004797          	auipc	a5,0x4
    80006144:	8b878793          	addi	a5,a5,-1864 # 800099f8 <_ZTV6Thread+0x10>
    80006148:	00f53023          	sd	a5,0(a0) # 1000 <_entry-0x7ffff000>
    8000614c:	00813403          	ld	s0,8(sp)
    80006150:	01010113          	addi	sp,sp,16
    80006154:	00008067          	ret

0000000080006158 <_ZN6Thread7wrapperEPv>:

int Thread::start(){
    return thread_create(&handle, body, arg);
}

void Thread::wrapper(void* arg){
    80006158:	ff010113          	addi	sp,sp,-16
    8000615c:	00113423          	sd	ra,8(sp)
    80006160:	00813023          	sd	s0,0(sp)
    80006164:	01010413          	addi	s0,sp,16
    Thread* thread = (Thread*)arg;
    thread->run();
    80006168:	00053783          	ld	a5,0(a0)
    8000616c:	0007b783          	ld	a5,0(a5)
    80006170:	000780e7          	jalr	a5
}
    80006174:	00813083          	ld	ra,8(sp)
    80006178:	00013403          	ld	s0,0(sp)
    8000617c:	01010113          	addi	sp,sp,16
    80006180:	00008067          	ret

0000000080006184 <_ZN9SemaphoreD1Ev>:

Semaphore::Semaphore(int value){
    sem_open(&handle, value);
}

Semaphore::~Semaphore(){
    80006184:	ff010113          	addi	sp,sp,-16
    80006188:	00113423          	sd	ra,8(sp)
    8000618c:	00813023          	sd	s0,0(sp)
    80006190:	01010413          	addi	s0,sp,16
    80006194:	00004797          	auipc	a5,0x4
    80006198:	88c78793          	addi	a5,a5,-1908 # 80009a20 <_ZTV9Semaphore+0x10>
    8000619c:	00f53023          	sd	a5,0(a0)
    sem_close(handle);
    800061a0:	00853503          	ld	a0,8(a0)
    800061a4:	00000097          	auipc	ra,0x0
    800061a8:	e90080e7          	jalr	-368(ra) # 80006034 <_Z9sem_closeP4_sem>
}
    800061ac:	00813083          	ld	ra,8(sp)
    800061b0:	00013403          	ld	s0,0(sp)
    800061b4:	01010113          	addi	sp,sp,16
    800061b8:	00008067          	ret

00000000800061bc <_Znwm>:
{
    800061bc:	ff010113          	addi	sp,sp,-16
    800061c0:	00113423          	sd	ra,8(sp)
    800061c4:	00813023          	sd	s0,0(sp)
    800061c8:	01010413          	addi	s0,sp,16
    return mem_alloc(size);
    800061cc:	00000097          	auipc	ra,0x0
    800061d0:	c98080e7          	jalr	-872(ra) # 80005e64 <_Z9mem_allocm>
}
    800061d4:	00813083          	ld	ra,8(sp)
    800061d8:	00013403          	ld	s0,0(sp)
    800061dc:	01010113          	addi	sp,sp,16
    800061e0:	00008067          	ret

00000000800061e4 <_Znam>:
{
    800061e4:	ff010113          	addi	sp,sp,-16
    800061e8:	00113423          	sd	ra,8(sp)
    800061ec:	00813023          	sd	s0,0(sp)
    800061f0:	01010413          	addi	s0,sp,16
    return mem_alloc(size);
    800061f4:	00000097          	auipc	ra,0x0
    800061f8:	c70080e7          	jalr	-912(ra) # 80005e64 <_Z9mem_allocm>
}
    800061fc:	00813083          	ld	ra,8(sp)
    80006200:	00013403          	ld	s0,0(sp)
    80006204:	01010113          	addi	sp,sp,16
    80006208:	00008067          	ret

000000008000620c <_ZdlPv>:
{
    8000620c:	ff010113          	addi	sp,sp,-16
    80006210:	00113423          	sd	ra,8(sp)
    80006214:	00813023          	sd	s0,0(sp)
    80006218:	01010413          	addi	s0,sp,16
    mem_free(ptr);
    8000621c:	00000097          	auipc	ra,0x0
    80006220:	c88080e7          	jalr	-888(ra) # 80005ea4 <_Z8mem_freePv>
}
    80006224:	00813083          	ld	ra,8(sp)
    80006228:	00013403          	ld	s0,0(sp)
    8000622c:	01010113          	addi	sp,sp,16
    80006230:	00008067          	ret

0000000080006234 <_ZN6ThreadD0Ev>:
Thread::~Thread() {}
    80006234:	fe010113          	addi	sp,sp,-32
    80006238:	00113c23          	sd	ra,24(sp)
    8000623c:	00813823          	sd	s0,16(sp)
    80006240:	00913423          	sd	s1,8(sp)
    80006244:	02010413          	addi	s0,sp,32
    80006248:	00050493          	mv	s1,a0
    8000624c:	00000097          	auipc	ra,0x0
    80006250:	ee8080e7          	jalr	-280(ra) # 80006134 <_ZN6ThreadD1Ev>
    80006254:	00048513          	mv	a0,s1
    80006258:	00000097          	auipc	ra,0x0
    8000625c:	fb4080e7          	jalr	-76(ra) # 8000620c <_ZdlPv>
    80006260:	01813083          	ld	ra,24(sp)
    80006264:	01013403          	ld	s0,16(sp)
    80006268:	00813483          	ld	s1,8(sp)
    8000626c:	02010113          	addi	sp,sp,32
    80006270:	00008067          	ret

0000000080006274 <_ZN9SemaphoreD0Ev>:
Semaphore::~Semaphore(){
    80006274:	fe010113          	addi	sp,sp,-32
    80006278:	00113c23          	sd	ra,24(sp)
    8000627c:	00813823          	sd	s0,16(sp)
    80006280:	00913423          	sd	s1,8(sp)
    80006284:	02010413          	addi	s0,sp,32
    80006288:	00050493          	mv	s1,a0
}
    8000628c:	00000097          	auipc	ra,0x0
    80006290:	ef8080e7          	jalr	-264(ra) # 80006184 <_ZN9SemaphoreD1Ev>
    80006294:	00048513          	mv	a0,s1
    80006298:	00000097          	auipc	ra,0x0
    8000629c:	f74080e7          	jalr	-140(ra) # 8000620c <_ZdlPv>
    800062a0:	01813083          	ld	ra,24(sp)
    800062a4:	01013403          	ld	s0,16(sp)
    800062a8:	00813483          	ld	s1,8(sp)
    800062ac:	02010113          	addi	sp,sp,32
    800062b0:	00008067          	ret

00000000800062b4 <_ZdaPv>:
void operator delete[](void* ptr){
    800062b4:	ff010113          	addi	sp,sp,-16
    800062b8:	00113423          	sd	ra,8(sp)
    800062bc:	00813023          	sd	s0,0(sp)
    800062c0:	01010413          	addi	s0,sp,16
    mem_free(ptr);
    800062c4:	00000097          	auipc	ra,0x0
    800062c8:	be0080e7          	jalr	-1056(ra) # 80005ea4 <_Z8mem_freePv>
}
    800062cc:	00813083          	ld	ra,8(sp)
    800062d0:	00013403          	ld	s0,0(sp)
    800062d4:	01010113          	addi	sp,sp,16
    800062d8:	00008067          	ret

00000000800062dc <_ZN6ThreadC1EPFvPvES0_>:
Thread::Thread(void (*body)(void*), void* arg): handle(nullptr), body(body), arg(arg) {}
    800062dc:	ff010113          	addi	sp,sp,-16
    800062e0:	00813423          	sd	s0,8(sp)
    800062e4:	01010413          	addi	s0,sp,16
    800062e8:	00003797          	auipc	a5,0x3
    800062ec:	71078793          	addi	a5,a5,1808 # 800099f8 <_ZTV6Thread+0x10>
    800062f0:	00f53023          	sd	a5,0(a0)
    800062f4:	00053423          	sd	zero,8(a0)
    800062f8:	00b53823          	sd	a1,16(a0)
    800062fc:	00c53c23          	sd	a2,24(a0)
    80006300:	00813403          	ld	s0,8(sp)
    80006304:	01010113          	addi	sp,sp,16
    80006308:	00008067          	ret

000000008000630c <_ZN6ThreadC1Ev>:
Thread::Thread(): handle(nullptr), body(wrapper), arg(this) {}
    8000630c:	ff010113          	addi	sp,sp,-16
    80006310:	00813423          	sd	s0,8(sp)
    80006314:	01010413          	addi	s0,sp,16
    80006318:	00003797          	auipc	a5,0x3
    8000631c:	6e078793          	addi	a5,a5,1760 # 800099f8 <_ZTV6Thread+0x10>
    80006320:	00f53023          	sd	a5,0(a0)
    80006324:	00053423          	sd	zero,8(a0)
    80006328:	00000797          	auipc	a5,0x0
    8000632c:	e3078793          	addi	a5,a5,-464 # 80006158 <_ZN6Thread7wrapperEPv>
    80006330:	00f53823          	sd	a5,16(a0)
    80006334:	00a53c23          	sd	a0,24(a0)
    80006338:	00813403          	ld	s0,8(sp)
    8000633c:	01010113          	addi	sp,sp,16
    80006340:	00008067          	ret

0000000080006344 <_ZN6Thread5startEv>:
int Thread::start(){
    80006344:	ff010113          	addi	sp,sp,-16
    80006348:	00113423          	sd	ra,8(sp)
    8000634c:	00813023          	sd	s0,0(sp)
    80006350:	01010413          	addi	s0,sp,16
    return thread_create(&handle, body, arg);
    80006354:	01853603          	ld	a2,24(a0)
    80006358:	01053583          	ld	a1,16(a0)
    8000635c:	00850513          	addi	a0,a0,8
    80006360:	00000097          	auipc	ra,0x0
    80006364:	bd0080e7          	jalr	-1072(ra) # 80005f30 <_Z13thread_createPP7_threadPFvPvES2_>
}
    80006368:	00813083          	ld	ra,8(sp)
    8000636c:	00013403          	ld	s0,0(sp)
    80006370:	01010113          	addi	sp,sp,16
    80006374:	00008067          	ret

0000000080006378 <_ZN6Thread8dispatchEv>:
void Thread::dispatch(){
    80006378:	ff010113          	addi	sp,sp,-16
    8000637c:	00113423          	sd	ra,8(sp)
    80006380:	00813023          	sd	s0,0(sp)
    80006384:	01010413          	addi	s0,sp,16
    thread_dispatch();
    80006388:	00000097          	auipc	ra,0x0
    8000638c:	c54080e7          	jalr	-940(ra) # 80005fdc <_Z15thread_dispatchv>
}
    80006390:	00813083          	ld	ra,8(sp)
    80006394:	00013403          	ld	s0,0(sp)
    80006398:	01010113          	addi	sp,sp,16
    8000639c:	00008067          	ret

00000000800063a0 <_ZN6Thread5sleepEm>:
int Thread::sleep(time_t time){
    800063a0:	ff010113          	addi	sp,sp,-16
    800063a4:	00813423          	sd	s0,8(sp)
    800063a8:	01010413          	addi	s0,sp,16
}
    800063ac:	00000513          	li	a0,0
    800063b0:	00813403          	ld	s0,8(sp)
    800063b4:	01010113          	addi	sp,sp,16
    800063b8:	00008067          	ret

00000000800063bc <_ZN9SemaphoreC1Ei>:
Semaphore::Semaphore(int value){
    800063bc:	ff010113          	addi	sp,sp,-16
    800063c0:	00113423          	sd	ra,8(sp)
    800063c4:	00813023          	sd	s0,0(sp)
    800063c8:	01010413          	addi	s0,sp,16
    800063cc:	00003797          	auipc	a5,0x3
    800063d0:	65478793          	addi	a5,a5,1620 # 80009a20 <_ZTV9Semaphore+0x10>
    800063d4:	00f53023          	sd	a5,0(a0)
    sem_open(&handle, value);
    800063d8:	00850513          	addi	a0,a0,8
    800063dc:	00000097          	auipc	ra,0x0
    800063e0:	c24080e7          	jalr	-988(ra) # 80006000 <_Z8sem_openPP4_semj>
}
    800063e4:	00813083          	ld	ra,8(sp)
    800063e8:	00013403          	ld	s0,0(sp)
    800063ec:	01010113          	addi	sp,sp,16
    800063f0:	00008067          	ret

00000000800063f4 <_ZN9Semaphore4waitEv>:

int Semaphore::wait(){
    800063f4:	ff010113          	addi	sp,sp,-16
    800063f8:	00113423          	sd	ra,8(sp)
    800063fc:	00813023          	sd	s0,0(sp)
    80006400:	01010413          	addi	s0,sp,16
    return sem_wait(handle);
    80006404:	00853503          	ld	a0,8(a0)
    80006408:	00000097          	auipc	ra,0x0
    8000640c:	c5c080e7          	jalr	-932(ra) # 80006064 <_Z8sem_waitP4_sem>
}
    80006410:	00813083          	ld	ra,8(sp)
    80006414:	00013403          	ld	s0,0(sp)
    80006418:	01010113          	addi	sp,sp,16
    8000641c:	00008067          	ret

0000000080006420 <_ZN9Semaphore6signalEv>:

int Semaphore::signal(){
    80006420:	ff010113          	addi	sp,sp,-16
    80006424:	00113423          	sd	ra,8(sp)
    80006428:	00813023          	sd	s0,0(sp)
    8000642c:	01010413          	addi	s0,sp,16
    return sem_signal(handle);
    80006430:	00853503          	ld	a0,8(a0)
    80006434:	00000097          	auipc	ra,0x0
    80006438:	c60080e7          	jalr	-928(ra) # 80006094 <_Z10sem_signalP4_sem>
}
    8000643c:	00813083          	ld	ra,8(sp)
    80006440:	00013403          	ld	s0,0(sp)
    80006444:	01010113          	addi	sp,sp,16
    80006448:	00008067          	ret

000000008000644c <_ZN7Console4getcEv>:

char Console::getc() {
    8000644c:	ff010113          	addi	sp,sp,-16
    80006450:	00113423          	sd	ra,8(sp)
    80006454:	00813023          	sd	s0,0(sp)
    80006458:	01010413          	addi	s0,sp,16
    return ::getc();  
    8000645c:	00000097          	auipc	ra,0x0
    80006460:	c84080e7          	jalr	-892(ra) # 800060e0 <_Z4getcv>
}
    80006464:	00813083          	ld	ra,8(sp)
    80006468:	00013403          	ld	s0,0(sp)
    8000646c:	01010113          	addi	sp,sp,16
    80006470:	00008067          	ret

0000000080006474 <_ZN7Console4putcEc>:

void Console::putc(char c) {
    80006474:	ff010113          	addi	sp,sp,-16
    80006478:	00113423          	sd	ra,8(sp)
    8000647c:	00813023          	sd	s0,0(sp)
    80006480:	01010413          	addi	s0,sp,16
    ::putc(c);        
    80006484:	00000097          	auipc	ra,0x0
    80006488:	c88080e7          	jalr	-888(ra) # 8000610c <_Z4putcc>
}
    8000648c:	00813083          	ld	ra,8(sp)
    80006490:	00013403          	ld	s0,0(sp)
    80006494:	01010113          	addi	sp,sp,16
    80006498:	00008067          	ret

000000008000649c <_ZN8ResourceC1Ei>:

Resource::Resource(int N):N(N){
    8000649c:	fe010113          	addi	sp,sp,-32
    800064a0:	00113c23          	sd	ra,24(sp)
    800064a4:	00813823          	sd	s0,16(sp)
    800064a8:	00913423          	sd	s1,8(sp)
    800064ac:	01213023          	sd	s2,0(sp)
    800064b0:	02010413          	addi	s0,sp,32
    800064b4:	00050493          	mv	s1,a0
    800064b8:	00b52823          	sw	a1,16(a0)
    sem=new Semaphore(0);
    800064bc:	01000513          	li	a0,16
    800064c0:	00000097          	auipc	ra,0x0
    800064c4:	cfc080e7          	jalr	-772(ra) # 800061bc <_Znwm>
    800064c8:	00050913          	mv	s2,a0
    800064cc:	00000593          	li	a1,0
    800064d0:	00000097          	auipc	ra,0x0
    800064d4:	eec080e7          	jalr	-276(ra) # 800063bc <_ZN9SemaphoreC1Ei>
    800064d8:	0124b023          	sd	s2,0(s1)
    mutex=new Semaphore(1);
    800064dc:	01000513          	li	a0,16
    800064e0:	00000097          	auipc	ra,0x0
    800064e4:	cdc080e7          	jalr	-804(ra) # 800061bc <_Znwm>
    800064e8:	00050913          	mv	s2,a0
    800064ec:	00100593          	li	a1,1
    800064f0:	00000097          	auipc	ra,0x0
    800064f4:	ecc080e7          	jalr	-308(ra) # 800063bc <_ZN9SemaphoreC1Ei>
    800064f8:	0124b423          	sd	s2,8(s1)
}
    800064fc:	01813083          	ld	ra,24(sp)
    80006500:	01013403          	ld	s0,16(sp)
    80006504:	00813483          	ld	s1,8(sp)
    80006508:	00013903          	ld	s2,0(sp)
    8000650c:	02010113          	addi	sp,sp,32
    80006510:	00008067          	ret
    sem=new Semaphore(0);
    80006514:	00050493          	mv	s1,a0
    80006518:	00090513          	mv	a0,s2
    8000651c:	00000097          	auipc	ra,0x0
    80006520:	cf0080e7          	jalr	-784(ra) # 8000620c <_ZdlPv>
    80006524:	00048513          	mv	a0,s1
    80006528:	00007097          	auipc	ra,0x7
    8000652c:	8c0080e7          	jalr	-1856(ra) # 8000cde8 <_Unwind_Resume>
    mutex=new Semaphore(1);
    80006530:	00050493          	mv	s1,a0
    80006534:	00090513          	mv	a0,s2
    80006538:	00000097          	auipc	ra,0x0
    8000653c:	cd4080e7          	jalr	-812(ra) # 8000620c <_ZdlPv>
    80006540:	00048513          	mv	a0,s1
    80006544:	00007097          	auipc	ra,0x7
    80006548:	8a4080e7          	jalr	-1884(ra) # 8000cde8 <_Unwind_Resume>

000000008000654c <_ZN8Resource4takeEi>:

void Resource::take(int num_of_instances){
    8000654c:	fe010113          	addi	sp,sp,-32
    80006550:	00113c23          	sd	ra,24(sp)
    80006554:	00813823          	sd	s0,16(sp)
    80006558:	00913423          	sd	s1,8(sp)
    8000655c:	01213023          	sd	s2,0(sp)
    80006560:	02010413          	addi	s0,sp,32
    80006564:	00050493          	mv	s1,a0
    80006568:	00058913          	mv	s2,a1
    mutex->wait();
    8000656c:	00853503          	ld	a0,8(a0)
    80006570:	00000097          	auipc	ra,0x0
    80006574:	e84080e7          	jalr	-380(ra) # 800063f4 <_ZN9Semaphore4waitEv>
    80006578:	0340006f          	j	800065ac <_ZN8Resource4takeEi+0x60>
    while(num_of_instances>N){
        waiting++;
    8000657c:	0184a783          	lw	a5,24(s1)
    80006580:	0017879b          	addiw	a5,a5,1
    80006584:	00f4ac23          	sw	a5,24(s1)
        mutex->signal();
    80006588:	0084b503          	ld	a0,8(s1)
    8000658c:	00000097          	auipc	ra,0x0
    80006590:	e94080e7          	jalr	-364(ra) # 80006420 <_ZN9Semaphore6signalEv>
        sem->wait();
    80006594:	0004b503          	ld	a0,0(s1)
    80006598:	00000097          	auipc	ra,0x0
    8000659c:	e5c080e7          	jalr	-420(ra) # 800063f4 <_ZN9Semaphore4waitEv>
        mutex->wait();
    800065a0:	0084b503          	ld	a0,8(s1)
    800065a4:	00000097          	auipc	ra,0x0
    800065a8:	e50080e7          	jalr	-432(ra) # 800063f4 <_ZN9Semaphore4waitEv>
    while(num_of_instances>N){
    800065ac:	0104a783          	lw	a5,16(s1)
    800065b0:	fd27c6e3          	blt	a5,s2,8000657c <_ZN8Resource4takeEi+0x30>
    }

    this->N-=num_of_instances;
    800065b4:	412787bb          	subw	a5,a5,s2
    800065b8:	00f4a823          	sw	a5,16(s1)
    mutex->signal();
    800065bc:	0084b503          	ld	a0,8(s1)
    800065c0:	00000097          	auipc	ra,0x0
    800065c4:	e60080e7          	jalr	-416(ra) # 80006420 <_ZN9Semaphore6signalEv>
}
    800065c8:	01813083          	ld	ra,24(sp)
    800065cc:	01013403          	ld	s0,16(sp)
    800065d0:	00813483          	ld	s1,8(sp)
    800065d4:	00013903          	ld	s2,0(sp)
    800065d8:	02010113          	addi	sp,sp,32
    800065dc:	00008067          	ret

00000000800065e0 <_ZN8Resource9give_backEi>:

int Resource::give_back(int num_of_instances){
    800065e0:	fe010113          	addi	sp,sp,-32
    800065e4:	00113c23          	sd	ra,24(sp)
    800065e8:	00813823          	sd	s0,16(sp)
    800065ec:	00913423          	sd	s1,8(sp)
    800065f0:	01213023          	sd	s2,0(sp)
    800065f4:	02010413          	addi	s0,sp,32
    800065f8:	00050493          	mv	s1,a0
    800065fc:	00058913          	mv	s2,a1
    mutex->wait();
    80006600:	00853503          	ld	a0,8(a0)
    80006604:	00000097          	auipc	ra,0x0
    80006608:	df0080e7          	jalr	-528(ra) # 800063f4 <_ZN9Semaphore4waitEv>
    this->N+=num_of_instances;
    8000660c:	0104a783          	lw	a5,16(s1)
    80006610:	012787bb          	addw	a5,a5,s2
    80006614:	00f4a823          	sw	a5,16(s1)
    80006618:	0180006f          	j	80006630 <_ZN8Resource9give_backEi+0x50>
    while(waiting>0){
        waiting--;
    8000661c:	fff7879b          	addiw	a5,a5,-1
    80006620:	00f4ac23          	sw	a5,24(s1)
        sem->signal();
    80006624:	0004b503          	ld	a0,0(s1)
    80006628:	00000097          	auipc	ra,0x0
    8000662c:	df8080e7          	jalr	-520(ra) # 80006420 <_ZN9Semaphore6signalEv>
    while(waiting>0){
    80006630:	0184a783          	lw	a5,24(s1)
    80006634:	fef044e3          	bgtz	a5,8000661c <_ZN8Resource9give_backEi+0x3c>
    }

    mutex->signal();
    80006638:	0084b503          	ld	a0,8(s1)
    8000663c:	00000097          	auipc	ra,0x0
    80006640:	de4080e7          	jalr	-540(ra) # 80006420 <_ZN9Semaphore6signalEv>
    return num_of_instances;
    80006644:	00090513          	mv	a0,s2
    80006648:	01813083          	ld	ra,24(sp)
    8000664c:	01013403          	ld	s0,16(sp)
    80006650:	00813483          	ld	s1,8(sp)
    80006654:	00013903          	ld	s2,0(sp)
    80006658:	02010113          	addi	sp,sp,32
    8000665c:	00008067          	ret

0000000080006660 <_ZN6Thread3runEv>:
        thread_t handle;
        void (*body)(void*);
        void* arg;
    protected:
        Thread();
        virtual void run(){};
    80006660:	ff010113          	addi	sp,sp,-16
    80006664:	00813423          	sd	s0,8(sp)
    80006668:	01010413          	addi	s0,sp,16
    8000666c:	00813403          	ld	s0,8(sp)
    80006670:	01010113          	addi	sp,sp,16
    80006674:	00008067          	ret

0000000080006678 <_ZN3TCB13threadWrapperEv>:

    TCB::contextSwitch(&old->context, &running->context);
}

void TCB::threadWrapper()
{
    80006678:	ff010113          	addi	sp,sp,-16
    8000667c:	00113423          	sd	ra,8(sp)
    80006680:	00813023          	sd	s0,0(sp)
    80006684:	01010413          	addi	s0,sp,16
    Riscv::popSppSpie();
    80006688:	fffff097          	auipc	ra,0xfffff
    8000668c:	0a0080e7          	jalr	160(ra) # 80005728 <_ZN5Riscv10popSppSpieEv>
    running->body(running->arg);
    80006690:	00005797          	auipc	a5,0x5
    80006694:	6507b783          	ld	a5,1616(a5) # 8000bce0 <_ZN3TCB7runningE>
    80006698:	0007b703          	ld	a4,0(a5)
    8000669c:	0087b503          	ld	a0,8(a5)
    800066a0:	000700e7          	jalr	a4
    thread_exit();
    800066a4:	00000097          	auipc	ra,0x0
    800066a8:	90c080e7          	jalr	-1780(ra) # 80005fb0 <_Z11thread_exitv>
}
    800066ac:	00813083          	ld	ra,8(sp)
    800066b0:	00013403          	ld	s0,0(sp)
    800066b4:	01010113          	addi	sp,sp,16
    800066b8:	00008067          	ret

00000000800066bc <_ZN3TCBC1EPFvPvES0_Pm>:
            })
    800066bc:	00b53023          	sd	a1,0(a0)
    800066c0:	00c53423          	sd	a2,8(a0)
            stack(body != nullptr ? stack : nullptr),
    800066c4:	06058263          	beqz	a1,80006728 <_ZN3TCBC1EPFvPvES0_Pm+0x6c>
    800066c8:	00068793          	mv	a5,a3
            })
    800066cc:	00f53823          	sd	a5,16(a0)
    800066d0:	00000797          	auipc	a5,0x0
    800066d4:	fa878793          	addi	a5,a5,-88 # 80006678 <_ZN3TCB13threadWrapperEv>
    800066d8:	00f53c23          	sd	a5,24(a0)
                stack != nullptr ? (uint64)((char*)stack + DEFAULT_STACK_SIZE) : 0
    800066dc:	04068a63          	beqz	a3,80006730 <_ZN3TCBC1EPFvPvES0_Pm+0x74>
    800066e0:	000017b7          	lui	a5,0x1
    800066e4:	00f686b3          	add	a3,a3,a5
            })
    800066e8:	02d53023          	sd	a3,32(a0)
    800066ec:	00200793          	li	a5,2
    800066f0:	02f53423          	sd	a5,40(a0)
    800066f4:	02050823          	sb	zero,48(a0)
    800066f8:	020508a3          	sb	zero,49(a0)
        if (body != nullptr) { Scheduler::put(this); }
    800066fc:	02058e63          	beqz	a1,80006738 <_ZN3TCBC1EPFvPvES0_Pm+0x7c>
TCB::TCB(Body body, void* arg, uint64 *stack) :
    80006700:	ff010113          	addi	sp,sp,-16
    80006704:	00113423          	sd	ra,8(sp)
    80006708:	00813023          	sd	s0,0(sp)
    8000670c:	01010413          	addi	s0,sp,16
        if (body != nullptr) { Scheduler::put(this); }
    80006710:	fffff097          	auipc	ra,0xfffff
    80006714:	3f4080e7          	jalr	1012(ra) # 80005b04 <_ZN9Scheduler3putEP3TCB>
    }
    80006718:	00813083          	ld	ra,8(sp)
    8000671c:	00013403          	ld	s0,0(sp)
    80006720:	01010113          	addi	sp,sp,16
    80006724:	00008067          	ret
            stack(body != nullptr ? stack : nullptr),
    80006728:	00000793          	li	a5,0
    8000672c:	fa1ff06f          	j	800066cc <_ZN3TCBC1EPFvPvES0_Pm+0x10>
                stack != nullptr ? (uint64)((char*)stack + DEFAULT_STACK_SIZE) : 0
    80006730:	00000693          	li	a3,0
    80006734:	fb5ff06f          	j	800066e8 <_ZN3TCBC1EPFvPvES0_Pm+0x2c>
    80006738:	00008067          	ret

000000008000673c <_ZN3TCB12createThreadEPFvPvES0_Pm>:
{
    8000673c:	fd010113          	addi	sp,sp,-48
    80006740:	02113423          	sd	ra,40(sp)
    80006744:	02813023          	sd	s0,32(sp)
    80006748:	00913c23          	sd	s1,24(sp)
    8000674c:	01213823          	sd	s2,16(sp)
    80006750:	01313423          	sd	s3,8(sp)
    80006754:	01413023          	sd	s4,0(sp)
    80006758:	03010413          	addi	s0,sp,48
    8000675c:	00050913          	mv	s2,a0
    80006760:	00058993          	mv	s3,a1
    80006764:	00060a13          	mv	s4,a2
    return new TCB(body, arg, stack);
    80006768:	03800513          	li	a0,56
    8000676c:	00000097          	auipc	ra,0x0
    80006770:	a50080e7          	jalr	-1456(ra) # 800061bc <_Znwm>
    80006774:	00050493          	mv	s1,a0
    80006778:	000a0693          	mv	a3,s4
    8000677c:	00098613          	mv	a2,s3
    80006780:	00090593          	mv	a1,s2
    80006784:	00000097          	auipc	ra,0x0
    80006788:	f38080e7          	jalr	-200(ra) # 800066bc <_ZN3TCBC1EPFvPvES0_Pm>
    8000678c:	0200006f          	j	800067ac <_ZN3TCB12createThreadEPFvPvES0_Pm+0x70>
    80006790:	00050913          	mv	s2,a0
    80006794:	00048513          	mv	a0,s1
    80006798:	00000097          	auipc	ra,0x0
    8000679c:	a74080e7          	jalr	-1420(ra) # 8000620c <_ZdlPv>
    800067a0:	00090513          	mv	a0,s2
    800067a4:	00006097          	auipc	ra,0x6
    800067a8:	644080e7          	jalr	1604(ra) # 8000cde8 <_Unwind_Resume>
}
    800067ac:	00048513          	mv	a0,s1
    800067b0:	02813083          	ld	ra,40(sp)
    800067b4:	02013403          	ld	s0,32(sp)
    800067b8:	01813483          	ld	s1,24(sp)
    800067bc:	01013903          	ld	s2,16(sp)
    800067c0:	00813983          	ld	s3,8(sp)
    800067c4:	00013a03          	ld	s4,0(sp)
    800067c8:	03010113          	addi	sp,sp,48
    800067cc:	00008067          	ret

00000000800067d0 <_ZN3TCB8dispatchEv>:
{
    800067d0:	fe010113          	addi	sp,sp,-32
    800067d4:	00113c23          	sd	ra,24(sp)
    800067d8:	00813823          	sd	s0,16(sp)
    800067dc:	00913423          	sd	s1,8(sp)
    800067e0:	02010413          	addi	s0,sp,32
    TCB *old = running;
    800067e4:	00005497          	auipc	s1,0x5
    800067e8:	4fc4b483          	ld	s1,1276(s1) # 8000bce0 <_ZN3TCB7runningE>
class TCB
{
public:
    ~TCB() { delete stack; }

    bool isFinished() const { return finished; }
    800067ec:	0304c783          	lbu	a5,48(s1)
    if (!old->isFinished() && !old->isBlocked()) { Scheduler::put(old); }
    800067f0:	00079663          	bnez	a5,800067fc <_ZN3TCB8dispatchEv+0x2c>

    void setFinished(bool value) { finished = value; }

    
    bool isBlocked() const { return blocked; }
    800067f4:	0314c783          	lbu	a5,49(s1)
    800067f8:	02078c63          	beqz	a5,80006830 <_ZN3TCB8dispatchEv+0x60>
    running = Scheduler::get();
    800067fc:	fffff097          	auipc	ra,0xfffff
    80006800:	2a0080e7          	jalr	672(ra) # 80005a9c <_ZN9Scheduler3getEv>
    80006804:	00005797          	auipc	a5,0x5
    80006808:	4ca7be23          	sd	a0,1244(a5) # 8000bce0 <_ZN3TCB7runningE>
    TCB::contextSwitch(&old->context, &running->context);
    8000680c:	01850593          	addi	a1,a0,24
    80006810:	01848513          	addi	a0,s1,24
    80006814:	ffffa097          	auipc	ra,0xffffa
    80006818:	7ec080e7          	jalr	2028(ra) # 80001000 <_ZN3TCB13contextSwitchEPNS_7ContextES1_>
}
    8000681c:	01813083          	ld	ra,24(sp)
    80006820:	01013403          	ld	s0,16(sp)
    80006824:	00813483          	ld	s1,8(sp)
    80006828:	02010113          	addi	sp,sp,32
    8000682c:	00008067          	ret
    if (!old->isFinished() && !old->isBlocked()) { Scheduler::put(old); }
    80006830:	00048513          	mv	a0,s1
    80006834:	fffff097          	auipc	ra,0xfffff
    80006838:	2d0080e7          	jalr	720(ra) # 80005b04 <_ZN9Scheduler3putEP3TCB>
    8000683c:	fc1ff06f          	j	800067fc <_ZN3TCB8dispatchEv+0x2c>

0000000080006840 <_ZN3TCB4exitEv>:

void TCB::exit()
{
    80006840:	ff010113          	addi	sp,sp,-16
    80006844:	00113423          	sd	ra,8(sp)
    80006848:	00813023          	sd	s0,0(sp)
    8000684c:	01010413          	addi	s0,sp,16
    if(running->body)
    80006850:	00005797          	auipc	a5,0x5
    80006854:	4907b783          	ld	a5,1168(a5) # 8000bce0 <_ZN3TCB7runningE>
    80006858:	0007b703          	ld	a4,0(a5)
    8000685c:	00070663          	beqz	a4,80006868 <_ZN3TCB4exitEv+0x28>
    void setFinished(bool value) { finished = value; }
    80006860:	00100713          	li	a4,1
    80006864:	02e78823          	sb	a4,48(a5)
        running->setFinished(true);
    dispatch();
    80006868:	00000097          	auipc	ra,0x0
    8000686c:	f68080e7          	jalr	-152(ra) # 800067d0 <_ZN3TCB8dispatchEv>
    80006870:	00813083          	ld	ra,8(sp)
    80006874:	00013403          	ld	s0,0(sp)
    80006878:	01010113          	addi	sp,sp,16
    8000687c:	00008067          	ret

0000000080006880 <start>:
    80006880:	ff010113          	addi	sp,sp,-16
    80006884:	00813423          	sd	s0,8(sp)
    80006888:	01010413          	addi	s0,sp,16
    8000688c:	300027f3          	csrr	a5,mstatus
    80006890:	ffffe737          	lui	a4,0xffffe
    80006894:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff187f>
    80006898:	00e7f7b3          	and	a5,a5,a4
    8000689c:	00001737          	lui	a4,0x1
    800068a0:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    800068a4:	00e7e7b3          	or	a5,a5,a4
    800068a8:	30079073          	csrw	mstatus,a5
    800068ac:	00000797          	auipc	a5,0x0
    800068b0:	16078793          	addi	a5,a5,352 # 80006a0c <system_main>
    800068b4:	34179073          	csrw	mepc,a5
    800068b8:	00000793          	li	a5,0
    800068bc:	18079073          	csrw	satp,a5
    800068c0:	000107b7          	lui	a5,0x10
    800068c4:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    800068c8:	30279073          	csrw	medeleg,a5
    800068cc:	30379073          	csrw	mideleg,a5
    800068d0:	104027f3          	csrr	a5,sie
    800068d4:	2227e793          	ori	a5,a5,546
    800068d8:	10479073          	csrw	sie,a5
    800068dc:	fff00793          	li	a5,-1
    800068e0:	00a7d793          	srli	a5,a5,0xa
    800068e4:	3b079073          	csrw	pmpaddr0,a5
    800068e8:	00f00793          	li	a5,15
    800068ec:	3a079073          	csrw	pmpcfg0,a5
    800068f0:	f14027f3          	csrr	a5,mhartid
    800068f4:	0200c737          	lui	a4,0x200c
    800068f8:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    800068fc:	0007869b          	sext.w	a3,a5
    80006900:	00269713          	slli	a4,a3,0x2
    80006904:	000f4637          	lui	a2,0xf4
    80006908:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    8000690c:	00d70733          	add	a4,a4,a3
    80006910:	0037979b          	slliw	a5,a5,0x3
    80006914:	020046b7          	lui	a3,0x2004
    80006918:	00d787b3          	add	a5,a5,a3
    8000691c:	00c585b3          	add	a1,a1,a2
    80006920:	00371693          	slli	a3,a4,0x3
    80006924:	00005717          	auipc	a4,0x5
    80006928:	3fc70713          	addi	a4,a4,1020 # 8000bd20 <timer_scratch>
    8000692c:	00b7b023          	sd	a1,0(a5)
    80006930:	00d70733          	add	a4,a4,a3
    80006934:	00f73c23          	sd	a5,24(a4)
    80006938:	02c73023          	sd	a2,32(a4)
    8000693c:	34071073          	csrw	mscratch,a4
    80006940:	00000797          	auipc	a5,0x0
    80006944:	6e078793          	addi	a5,a5,1760 # 80007020 <timervec>
    80006948:	30579073          	csrw	mtvec,a5
    8000694c:	300027f3          	csrr	a5,mstatus
    80006950:	0087e793          	ori	a5,a5,8
    80006954:	30079073          	csrw	mstatus,a5
    80006958:	304027f3          	csrr	a5,mie
    8000695c:	0807e793          	ori	a5,a5,128
    80006960:	30479073          	csrw	mie,a5
    80006964:	f14027f3          	csrr	a5,mhartid
    80006968:	0007879b          	sext.w	a5,a5
    8000696c:	00078213          	mv	tp,a5
    80006970:	30200073          	mret
    80006974:	00813403          	ld	s0,8(sp)
    80006978:	01010113          	addi	sp,sp,16
    8000697c:	00008067          	ret

0000000080006980 <timerinit>:
    80006980:	ff010113          	addi	sp,sp,-16
    80006984:	00813423          	sd	s0,8(sp)
    80006988:	01010413          	addi	s0,sp,16
    8000698c:	f14027f3          	csrr	a5,mhartid
    80006990:	0200c737          	lui	a4,0x200c
    80006994:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80006998:	0007869b          	sext.w	a3,a5
    8000699c:	00269713          	slli	a4,a3,0x2
    800069a0:	000f4637          	lui	a2,0xf4
    800069a4:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    800069a8:	00d70733          	add	a4,a4,a3
    800069ac:	0037979b          	slliw	a5,a5,0x3
    800069b0:	020046b7          	lui	a3,0x2004
    800069b4:	00d787b3          	add	a5,a5,a3
    800069b8:	00c585b3          	add	a1,a1,a2
    800069bc:	00371693          	slli	a3,a4,0x3
    800069c0:	00005717          	auipc	a4,0x5
    800069c4:	36070713          	addi	a4,a4,864 # 8000bd20 <timer_scratch>
    800069c8:	00b7b023          	sd	a1,0(a5)
    800069cc:	00d70733          	add	a4,a4,a3
    800069d0:	00f73c23          	sd	a5,24(a4)
    800069d4:	02c73023          	sd	a2,32(a4)
    800069d8:	34071073          	csrw	mscratch,a4
    800069dc:	00000797          	auipc	a5,0x0
    800069e0:	64478793          	addi	a5,a5,1604 # 80007020 <timervec>
    800069e4:	30579073          	csrw	mtvec,a5
    800069e8:	300027f3          	csrr	a5,mstatus
    800069ec:	0087e793          	ori	a5,a5,8
    800069f0:	30079073          	csrw	mstatus,a5
    800069f4:	304027f3          	csrr	a5,mie
    800069f8:	0807e793          	ori	a5,a5,128
    800069fc:	30479073          	csrw	mie,a5
    80006a00:	00813403          	ld	s0,8(sp)
    80006a04:	01010113          	addi	sp,sp,16
    80006a08:	00008067          	ret

0000000080006a0c <system_main>:
    80006a0c:	fe010113          	addi	sp,sp,-32
    80006a10:	00813823          	sd	s0,16(sp)
    80006a14:	00913423          	sd	s1,8(sp)
    80006a18:	00113c23          	sd	ra,24(sp)
    80006a1c:	02010413          	addi	s0,sp,32
    80006a20:	00000097          	auipc	ra,0x0
    80006a24:	0c4080e7          	jalr	196(ra) # 80006ae4 <cpuid>
    80006a28:	00005497          	auipc	s1,0x5
    80006a2c:	2c048493          	addi	s1,s1,704 # 8000bce8 <started>
    80006a30:	02050263          	beqz	a0,80006a54 <system_main+0x48>
    80006a34:	0004a783          	lw	a5,0(s1)
    80006a38:	0007879b          	sext.w	a5,a5
    80006a3c:	fe078ce3          	beqz	a5,80006a34 <system_main+0x28>
    80006a40:	0ff0000f          	fence
    80006a44:	00003517          	auipc	a0,0x3
    80006a48:	01c50513          	addi	a0,a0,28 # 80009a60 <_ZTV9Semaphore+0x50>
    80006a4c:	00001097          	auipc	ra,0x1
    80006a50:	a70080e7          	jalr	-1424(ra) # 800074bc <panic>
    80006a54:	00001097          	auipc	ra,0x1
    80006a58:	9c4080e7          	jalr	-1596(ra) # 80007418 <consoleinit>
    80006a5c:	00001097          	auipc	ra,0x1
    80006a60:	150080e7          	jalr	336(ra) # 80007bac <printfinit>
    80006a64:	00002517          	auipc	a0,0x2
    80006a68:	7ec50513          	addi	a0,a0,2028 # 80009250 <_ZTV12ConsumerSync+0x68>
    80006a6c:	00001097          	auipc	ra,0x1
    80006a70:	aac080e7          	jalr	-1364(ra) # 80007518 <__printf>
    80006a74:	00003517          	auipc	a0,0x3
    80006a78:	fbc50513          	addi	a0,a0,-68 # 80009a30 <_ZTV9Semaphore+0x20>
    80006a7c:	00001097          	auipc	ra,0x1
    80006a80:	a9c080e7          	jalr	-1380(ra) # 80007518 <__printf>
    80006a84:	00002517          	auipc	a0,0x2
    80006a88:	7cc50513          	addi	a0,a0,1996 # 80009250 <_ZTV12ConsumerSync+0x68>
    80006a8c:	00001097          	auipc	ra,0x1
    80006a90:	a8c080e7          	jalr	-1396(ra) # 80007518 <__printf>
    80006a94:	00001097          	auipc	ra,0x1
    80006a98:	4a4080e7          	jalr	1188(ra) # 80007f38 <kinit>
    80006a9c:	00000097          	auipc	ra,0x0
    80006aa0:	148080e7          	jalr	328(ra) # 80006be4 <trapinit>
    80006aa4:	00000097          	auipc	ra,0x0
    80006aa8:	16c080e7          	jalr	364(ra) # 80006c10 <trapinithart>
    80006aac:	00000097          	auipc	ra,0x0
    80006ab0:	5b4080e7          	jalr	1460(ra) # 80007060 <plicinit>
    80006ab4:	00000097          	auipc	ra,0x0
    80006ab8:	5d4080e7          	jalr	1492(ra) # 80007088 <plicinithart>
    80006abc:	00000097          	auipc	ra,0x0
    80006ac0:	078080e7          	jalr	120(ra) # 80006b34 <userinit>
    80006ac4:	0ff0000f          	fence
    80006ac8:	00100793          	li	a5,1
    80006acc:	00003517          	auipc	a0,0x3
    80006ad0:	f7c50513          	addi	a0,a0,-132 # 80009a48 <_ZTV9Semaphore+0x38>
    80006ad4:	00f4a023          	sw	a5,0(s1)
    80006ad8:	00001097          	auipc	ra,0x1
    80006adc:	a40080e7          	jalr	-1472(ra) # 80007518 <__printf>
    80006ae0:	0000006f          	j	80006ae0 <system_main+0xd4>

0000000080006ae4 <cpuid>:
    80006ae4:	ff010113          	addi	sp,sp,-16
    80006ae8:	00813423          	sd	s0,8(sp)
    80006aec:	01010413          	addi	s0,sp,16
    80006af0:	00020513          	mv	a0,tp
    80006af4:	00813403          	ld	s0,8(sp)
    80006af8:	0005051b          	sext.w	a0,a0
    80006afc:	01010113          	addi	sp,sp,16
    80006b00:	00008067          	ret

0000000080006b04 <mycpu>:
    80006b04:	ff010113          	addi	sp,sp,-16
    80006b08:	00813423          	sd	s0,8(sp)
    80006b0c:	01010413          	addi	s0,sp,16
    80006b10:	00020793          	mv	a5,tp
    80006b14:	00813403          	ld	s0,8(sp)
    80006b18:	0007879b          	sext.w	a5,a5
    80006b1c:	00779793          	slli	a5,a5,0x7
    80006b20:	00006517          	auipc	a0,0x6
    80006b24:	23050513          	addi	a0,a0,560 # 8000cd50 <cpus>
    80006b28:	00f50533          	add	a0,a0,a5
    80006b2c:	01010113          	addi	sp,sp,16
    80006b30:	00008067          	ret

0000000080006b34 <userinit>:
    80006b34:	ff010113          	addi	sp,sp,-16
    80006b38:	00813423          	sd	s0,8(sp)
    80006b3c:	01010413          	addi	s0,sp,16
    80006b40:	00813403          	ld	s0,8(sp)
    80006b44:	01010113          	addi	sp,sp,16
    80006b48:	ffffe317          	auipc	t1,0xffffe
    80006b4c:	6d830067          	jr	1752(t1) # 80005220 <main>

0000000080006b50 <either_copyout>:
    80006b50:	ff010113          	addi	sp,sp,-16
    80006b54:	00813023          	sd	s0,0(sp)
    80006b58:	00113423          	sd	ra,8(sp)
    80006b5c:	01010413          	addi	s0,sp,16
    80006b60:	02051663          	bnez	a0,80006b8c <either_copyout+0x3c>
    80006b64:	00058513          	mv	a0,a1
    80006b68:	00060593          	mv	a1,a2
    80006b6c:	0006861b          	sext.w	a2,a3
    80006b70:	00002097          	auipc	ra,0x2
    80006b74:	c54080e7          	jalr	-940(ra) # 800087c4 <__memmove>
    80006b78:	00813083          	ld	ra,8(sp)
    80006b7c:	00013403          	ld	s0,0(sp)
    80006b80:	00000513          	li	a0,0
    80006b84:	01010113          	addi	sp,sp,16
    80006b88:	00008067          	ret
    80006b8c:	00003517          	auipc	a0,0x3
    80006b90:	efc50513          	addi	a0,a0,-260 # 80009a88 <_ZTV9Semaphore+0x78>
    80006b94:	00001097          	auipc	ra,0x1
    80006b98:	928080e7          	jalr	-1752(ra) # 800074bc <panic>

0000000080006b9c <either_copyin>:
    80006b9c:	ff010113          	addi	sp,sp,-16
    80006ba0:	00813023          	sd	s0,0(sp)
    80006ba4:	00113423          	sd	ra,8(sp)
    80006ba8:	01010413          	addi	s0,sp,16
    80006bac:	02059463          	bnez	a1,80006bd4 <either_copyin+0x38>
    80006bb0:	00060593          	mv	a1,a2
    80006bb4:	0006861b          	sext.w	a2,a3
    80006bb8:	00002097          	auipc	ra,0x2
    80006bbc:	c0c080e7          	jalr	-1012(ra) # 800087c4 <__memmove>
    80006bc0:	00813083          	ld	ra,8(sp)
    80006bc4:	00013403          	ld	s0,0(sp)
    80006bc8:	00000513          	li	a0,0
    80006bcc:	01010113          	addi	sp,sp,16
    80006bd0:	00008067          	ret
    80006bd4:	00003517          	auipc	a0,0x3
    80006bd8:	edc50513          	addi	a0,a0,-292 # 80009ab0 <_ZTV9Semaphore+0xa0>
    80006bdc:	00001097          	auipc	ra,0x1
    80006be0:	8e0080e7          	jalr	-1824(ra) # 800074bc <panic>

0000000080006be4 <trapinit>:
    80006be4:	ff010113          	addi	sp,sp,-16
    80006be8:	00813423          	sd	s0,8(sp)
    80006bec:	01010413          	addi	s0,sp,16
    80006bf0:	00813403          	ld	s0,8(sp)
    80006bf4:	00003597          	auipc	a1,0x3
    80006bf8:	ee458593          	addi	a1,a1,-284 # 80009ad8 <_ZTV9Semaphore+0xc8>
    80006bfc:	00006517          	auipc	a0,0x6
    80006c00:	1d450513          	addi	a0,a0,468 # 8000cdd0 <tickslock>
    80006c04:	01010113          	addi	sp,sp,16
    80006c08:	00001317          	auipc	t1,0x1
    80006c0c:	5c030067          	jr	1472(t1) # 800081c8 <initlock>

0000000080006c10 <trapinithart>:
    80006c10:	ff010113          	addi	sp,sp,-16
    80006c14:	00813423          	sd	s0,8(sp)
    80006c18:	01010413          	addi	s0,sp,16
    80006c1c:	00000797          	auipc	a5,0x0
    80006c20:	2f478793          	addi	a5,a5,756 # 80006f10 <kernelvec>
    80006c24:	10579073          	csrw	stvec,a5
    80006c28:	00813403          	ld	s0,8(sp)
    80006c2c:	01010113          	addi	sp,sp,16
    80006c30:	00008067          	ret

0000000080006c34 <usertrap>:
    80006c34:	ff010113          	addi	sp,sp,-16
    80006c38:	00813423          	sd	s0,8(sp)
    80006c3c:	01010413          	addi	s0,sp,16
    80006c40:	00813403          	ld	s0,8(sp)
    80006c44:	01010113          	addi	sp,sp,16
    80006c48:	00008067          	ret

0000000080006c4c <usertrapret>:
    80006c4c:	ff010113          	addi	sp,sp,-16
    80006c50:	00813423          	sd	s0,8(sp)
    80006c54:	01010413          	addi	s0,sp,16
    80006c58:	00813403          	ld	s0,8(sp)
    80006c5c:	01010113          	addi	sp,sp,16
    80006c60:	00008067          	ret

0000000080006c64 <kerneltrap>:
    80006c64:	fe010113          	addi	sp,sp,-32
    80006c68:	00813823          	sd	s0,16(sp)
    80006c6c:	00113c23          	sd	ra,24(sp)
    80006c70:	00913423          	sd	s1,8(sp)
    80006c74:	02010413          	addi	s0,sp,32
    80006c78:	142025f3          	csrr	a1,scause
    80006c7c:	100027f3          	csrr	a5,sstatus
    80006c80:	0027f793          	andi	a5,a5,2
    80006c84:	10079c63          	bnez	a5,80006d9c <kerneltrap+0x138>
    80006c88:	142027f3          	csrr	a5,scause
    80006c8c:	0207ce63          	bltz	a5,80006cc8 <kerneltrap+0x64>
    80006c90:	00003517          	auipc	a0,0x3
    80006c94:	e9050513          	addi	a0,a0,-368 # 80009b20 <_ZTV9Semaphore+0x110>
    80006c98:	00001097          	auipc	ra,0x1
    80006c9c:	880080e7          	jalr	-1920(ra) # 80007518 <__printf>
    80006ca0:	141025f3          	csrr	a1,sepc
    80006ca4:	14302673          	csrr	a2,stval
    80006ca8:	00003517          	auipc	a0,0x3
    80006cac:	e8850513          	addi	a0,a0,-376 # 80009b30 <_ZTV9Semaphore+0x120>
    80006cb0:	00001097          	auipc	ra,0x1
    80006cb4:	868080e7          	jalr	-1944(ra) # 80007518 <__printf>
    80006cb8:	00003517          	auipc	a0,0x3
    80006cbc:	e9050513          	addi	a0,a0,-368 # 80009b48 <_ZTV9Semaphore+0x138>
    80006cc0:	00000097          	auipc	ra,0x0
    80006cc4:	7fc080e7          	jalr	2044(ra) # 800074bc <panic>
    80006cc8:	0ff7f713          	andi	a4,a5,255
    80006ccc:	00900693          	li	a3,9
    80006cd0:	04d70063          	beq	a4,a3,80006d10 <kerneltrap+0xac>
    80006cd4:	fff00713          	li	a4,-1
    80006cd8:	03f71713          	slli	a4,a4,0x3f
    80006cdc:	00170713          	addi	a4,a4,1
    80006ce0:	fae798e3          	bne	a5,a4,80006c90 <kerneltrap+0x2c>
    80006ce4:	00000097          	auipc	ra,0x0
    80006ce8:	e00080e7          	jalr	-512(ra) # 80006ae4 <cpuid>
    80006cec:	06050663          	beqz	a0,80006d58 <kerneltrap+0xf4>
    80006cf0:	144027f3          	csrr	a5,sip
    80006cf4:	ffd7f793          	andi	a5,a5,-3
    80006cf8:	14479073          	csrw	sip,a5
    80006cfc:	01813083          	ld	ra,24(sp)
    80006d00:	01013403          	ld	s0,16(sp)
    80006d04:	00813483          	ld	s1,8(sp)
    80006d08:	02010113          	addi	sp,sp,32
    80006d0c:	00008067          	ret
    80006d10:	00000097          	auipc	ra,0x0
    80006d14:	3c4080e7          	jalr	964(ra) # 800070d4 <plic_claim>
    80006d18:	00a00793          	li	a5,10
    80006d1c:	00050493          	mv	s1,a0
    80006d20:	06f50863          	beq	a0,a5,80006d90 <kerneltrap+0x12c>
    80006d24:	fc050ce3          	beqz	a0,80006cfc <kerneltrap+0x98>
    80006d28:	00050593          	mv	a1,a0
    80006d2c:	00003517          	auipc	a0,0x3
    80006d30:	dd450513          	addi	a0,a0,-556 # 80009b00 <_ZTV9Semaphore+0xf0>
    80006d34:	00000097          	auipc	ra,0x0
    80006d38:	7e4080e7          	jalr	2020(ra) # 80007518 <__printf>
    80006d3c:	01013403          	ld	s0,16(sp)
    80006d40:	01813083          	ld	ra,24(sp)
    80006d44:	00048513          	mv	a0,s1
    80006d48:	00813483          	ld	s1,8(sp)
    80006d4c:	02010113          	addi	sp,sp,32
    80006d50:	00000317          	auipc	t1,0x0
    80006d54:	3bc30067          	jr	956(t1) # 8000710c <plic_complete>
    80006d58:	00006517          	auipc	a0,0x6
    80006d5c:	07850513          	addi	a0,a0,120 # 8000cdd0 <tickslock>
    80006d60:	00001097          	auipc	ra,0x1
    80006d64:	48c080e7          	jalr	1164(ra) # 800081ec <acquire>
    80006d68:	00005717          	auipc	a4,0x5
    80006d6c:	f8470713          	addi	a4,a4,-124 # 8000bcec <ticks>
    80006d70:	00072783          	lw	a5,0(a4)
    80006d74:	00006517          	auipc	a0,0x6
    80006d78:	05c50513          	addi	a0,a0,92 # 8000cdd0 <tickslock>
    80006d7c:	0017879b          	addiw	a5,a5,1
    80006d80:	00f72023          	sw	a5,0(a4)
    80006d84:	00001097          	auipc	ra,0x1
    80006d88:	534080e7          	jalr	1332(ra) # 800082b8 <release>
    80006d8c:	f65ff06f          	j	80006cf0 <kerneltrap+0x8c>
    80006d90:	00001097          	auipc	ra,0x1
    80006d94:	090080e7          	jalr	144(ra) # 80007e20 <uartintr>
    80006d98:	fa5ff06f          	j	80006d3c <kerneltrap+0xd8>
    80006d9c:	00003517          	auipc	a0,0x3
    80006da0:	d4450513          	addi	a0,a0,-700 # 80009ae0 <_ZTV9Semaphore+0xd0>
    80006da4:	00000097          	auipc	ra,0x0
    80006da8:	718080e7          	jalr	1816(ra) # 800074bc <panic>

0000000080006dac <clockintr>:
    80006dac:	fe010113          	addi	sp,sp,-32
    80006db0:	00813823          	sd	s0,16(sp)
    80006db4:	00913423          	sd	s1,8(sp)
    80006db8:	00113c23          	sd	ra,24(sp)
    80006dbc:	02010413          	addi	s0,sp,32
    80006dc0:	00006497          	auipc	s1,0x6
    80006dc4:	01048493          	addi	s1,s1,16 # 8000cdd0 <tickslock>
    80006dc8:	00048513          	mv	a0,s1
    80006dcc:	00001097          	auipc	ra,0x1
    80006dd0:	420080e7          	jalr	1056(ra) # 800081ec <acquire>
    80006dd4:	00005717          	auipc	a4,0x5
    80006dd8:	f1870713          	addi	a4,a4,-232 # 8000bcec <ticks>
    80006ddc:	00072783          	lw	a5,0(a4)
    80006de0:	01013403          	ld	s0,16(sp)
    80006de4:	01813083          	ld	ra,24(sp)
    80006de8:	00048513          	mv	a0,s1
    80006dec:	0017879b          	addiw	a5,a5,1
    80006df0:	00813483          	ld	s1,8(sp)
    80006df4:	00f72023          	sw	a5,0(a4)
    80006df8:	02010113          	addi	sp,sp,32
    80006dfc:	00001317          	auipc	t1,0x1
    80006e00:	4bc30067          	jr	1212(t1) # 800082b8 <release>

0000000080006e04 <devintr>:
    80006e04:	142027f3          	csrr	a5,scause
    80006e08:	00000513          	li	a0,0
    80006e0c:	0007c463          	bltz	a5,80006e14 <devintr+0x10>
    80006e10:	00008067          	ret
    80006e14:	fe010113          	addi	sp,sp,-32
    80006e18:	00813823          	sd	s0,16(sp)
    80006e1c:	00113c23          	sd	ra,24(sp)
    80006e20:	00913423          	sd	s1,8(sp)
    80006e24:	02010413          	addi	s0,sp,32
    80006e28:	0ff7f713          	andi	a4,a5,255
    80006e2c:	00900693          	li	a3,9
    80006e30:	04d70c63          	beq	a4,a3,80006e88 <devintr+0x84>
    80006e34:	fff00713          	li	a4,-1
    80006e38:	03f71713          	slli	a4,a4,0x3f
    80006e3c:	00170713          	addi	a4,a4,1
    80006e40:	00e78c63          	beq	a5,a4,80006e58 <devintr+0x54>
    80006e44:	01813083          	ld	ra,24(sp)
    80006e48:	01013403          	ld	s0,16(sp)
    80006e4c:	00813483          	ld	s1,8(sp)
    80006e50:	02010113          	addi	sp,sp,32
    80006e54:	00008067          	ret
    80006e58:	00000097          	auipc	ra,0x0
    80006e5c:	c8c080e7          	jalr	-884(ra) # 80006ae4 <cpuid>
    80006e60:	06050663          	beqz	a0,80006ecc <devintr+0xc8>
    80006e64:	144027f3          	csrr	a5,sip
    80006e68:	ffd7f793          	andi	a5,a5,-3
    80006e6c:	14479073          	csrw	sip,a5
    80006e70:	01813083          	ld	ra,24(sp)
    80006e74:	01013403          	ld	s0,16(sp)
    80006e78:	00813483          	ld	s1,8(sp)
    80006e7c:	00200513          	li	a0,2
    80006e80:	02010113          	addi	sp,sp,32
    80006e84:	00008067          	ret
    80006e88:	00000097          	auipc	ra,0x0
    80006e8c:	24c080e7          	jalr	588(ra) # 800070d4 <plic_claim>
    80006e90:	00a00793          	li	a5,10
    80006e94:	00050493          	mv	s1,a0
    80006e98:	06f50663          	beq	a0,a5,80006f04 <devintr+0x100>
    80006e9c:	00100513          	li	a0,1
    80006ea0:	fa0482e3          	beqz	s1,80006e44 <devintr+0x40>
    80006ea4:	00048593          	mv	a1,s1
    80006ea8:	00003517          	auipc	a0,0x3
    80006eac:	c5850513          	addi	a0,a0,-936 # 80009b00 <_ZTV9Semaphore+0xf0>
    80006eb0:	00000097          	auipc	ra,0x0
    80006eb4:	668080e7          	jalr	1640(ra) # 80007518 <__printf>
    80006eb8:	00048513          	mv	a0,s1
    80006ebc:	00000097          	auipc	ra,0x0
    80006ec0:	250080e7          	jalr	592(ra) # 8000710c <plic_complete>
    80006ec4:	00100513          	li	a0,1
    80006ec8:	f7dff06f          	j	80006e44 <devintr+0x40>
    80006ecc:	00006517          	auipc	a0,0x6
    80006ed0:	f0450513          	addi	a0,a0,-252 # 8000cdd0 <tickslock>
    80006ed4:	00001097          	auipc	ra,0x1
    80006ed8:	318080e7          	jalr	792(ra) # 800081ec <acquire>
    80006edc:	00005717          	auipc	a4,0x5
    80006ee0:	e1070713          	addi	a4,a4,-496 # 8000bcec <ticks>
    80006ee4:	00072783          	lw	a5,0(a4)
    80006ee8:	00006517          	auipc	a0,0x6
    80006eec:	ee850513          	addi	a0,a0,-280 # 8000cdd0 <tickslock>
    80006ef0:	0017879b          	addiw	a5,a5,1
    80006ef4:	00f72023          	sw	a5,0(a4)
    80006ef8:	00001097          	auipc	ra,0x1
    80006efc:	3c0080e7          	jalr	960(ra) # 800082b8 <release>
    80006f00:	f65ff06f          	j	80006e64 <devintr+0x60>
    80006f04:	00001097          	auipc	ra,0x1
    80006f08:	f1c080e7          	jalr	-228(ra) # 80007e20 <uartintr>
    80006f0c:	fadff06f          	j	80006eb8 <devintr+0xb4>

0000000080006f10 <kernelvec>:
    80006f10:	f0010113          	addi	sp,sp,-256
    80006f14:	00113023          	sd	ra,0(sp)
    80006f18:	00213423          	sd	sp,8(sp)
    80006f1c:	00313823          	sd	gp,16(sp)
    80006f20:	00413c23          	sd	tp,24(sp)
    80006f24:	02513023          	sd	t0,32(sp)
    80006f28:	02613423          	sd	t1,40(sp)
    80006f2c:	02713823          	sd	t2,48(sp)
    80006f30:	02813c23          	sd	s0,56(sp)
    80006f34:	04913023          	sd	s1,64(sp)
    80006f38:	04a13423          	sd	a0,72(sp)
    80006f3c:	04b13823          	sd	a1,80(sp)
    80006f40:	04c13c23          	sd	a2,88(sp)
    80006f44:	06d13023          	sd	a3,96(sp)
    80006f48:	06e13423          	sd	a4,104(sp)
    80006f4c:	06f13823          	sd	a5,112(sp)
    80006f50:	07013c23          	sd	a6,120(sp)
    80006f54:	09113023          	sd	a7,128(sp)
    80006f58:	09213423          	sd	s2,136(sp)
    80006f5c:	09313823          	sd	s3,144(sp)
    80006f60:	09413c23          	sd	s4,152(sp)
    80006f64:	0b513023          	sd	s5,160(sp)
    80006f68:	0b613423          	sd	s6,168(sp)
    80006f6c:	0b713823          	sd	s7,176(sp)
    80006f70:	0b813c23          	sd	s8,184(sp)
    80006f74:	0d913023          	sd	s9,192(sp)
    80006f78:	0da13423          	sd	s10,200(sp)
    80006f7c:	0db13823          	sd	s11,208(sp)
    80006f80:	0dc13c23          	sd	t3,216(sp)
    80006f84:	0fd13023          	sd	t4,224(sp)
    80006f88:	0fe13423          	sd	t5,232(sp)
    80006f8c:	0ff13823          	sd	t6,240(sp)
    80006f90:	cd5ff0ef          	jal	ra,80006c64 <kerneltrap>
    80006f94:	00013083          	ld	ra,0(sp)
    80006f98:	00813103          	ld	sp,8(sp)
    80006f9c:	01013183          	ld	gp,16(sp)
    80006fa0:	02013283          	ld	t0,32(sp)
    80006fa4:	02813303          	ld	t1,40(sp)
    80006fa8:	03013383          	ld	t2,48(sp)
    80006fac:	03813403          	ld	s0,56(sp)
    80006fb0:	04013483          	ld	s1,64(sp)
    80006fb4:	04813503          	ld	a0,72(sp)
    80006fb8:	05013583          	ld	a1,80(sp)
    80006fbc:	05813603          	ld	a2,88(sp)
    80006fc0:	06013683          	ld	a3,96(sp)
    80006fc4:	06813703          	ld	a4,104(sp)
    80006fc8:	07013783          	ld	a5,112(sp)
    80006fcc:	07813803          	ld	a6,120(sp)
    80006fd0:	08013883          	ld	a7,128(sp)
    80006fd4:	08813903          	ld	s2,136(sp)
    80006fd8:	09013983          	ld	s3,144(sp)
    80006fdc:	09813a03          	ld	s4,152(sp)
    80006fe0:	0a013a83          	ld	s5,160(sp)
    80006fe4:	0a813b03          	ld	s6,168(sp)
    80006fe8:	0b013b83          	ld	s7,176(sp)
    80006fec:	0b813c03          	ld	s8,184(sp)
    80006ff0:	0c013c83          	ld	s9,192(sp)
    80006ff4:	0c813d03          	ld	s10,200(sp)
    80006ff8:	0d013d83          	ld	s11,208(sp)
    80006ffc:	0d813e03          	ld	t3,216(sp)
    80007000:	0e013e83          	ld	t4,224(sp)
    80007004:	0e813f03          	ld	t5,232(sp)
    80007008:	0f013f83          	ld	t6,240(sp)
    8000700c:	10010113          	addi	sp,sp,256
    80007010:	10200073          	sret
    80007014:	00000013          	nop
    80007018:	00000013          	nop
    8000701c:	00000013          	nop

0000000080007020 <timervec>:
    80007020:	34051573          	csrrw	a0,mscratch,a0
    80007024:	00b53023          	sd	a1,0(a0)
    80007028:	00c53423          	sd	a2,8(a0)
    8000702c:	00d53823          	sd	a3,16(a0)
    80007030:	01853583          	ld	a1,24(a0)
    80007034:	02053603          	ld	a2,32(a0)
    80007038:	0005b683          	ld	a3,0(a1)
    8000703c:	00c686b3          	add	a3,a3,a2
    80007040:	00d5b023          	sd	a3,0(a1)
    80007044:	00200593          	li	a1,2
    80007048:	14459073          	csrw	sip,a1
    8000704c:	01053683          	ld	a3,16(a0)
    80007050:	00853603          	ld	a2,8(a0)
    80007054:	00053583          	ld	a1,0(a0)
    80007058:	34051573          	csrrw	a0,mscratch,a0
    8000705c:	30200073          	mret

0000000080007060 <plicinit>:
    80007060:	ff010113          	addi	sp,sp,-16
    80007064:	00813423          	sd	s0,8(sp)
    80007068:	01010413          	addi	s0,sp,16
    8000706c:	00813403          	ld	s0,8(sp)
    80007070:	0c0007b7          	lui	a5,0xc000
    80007074:	00100713          	li	a4,1
    80007078:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    8000707c:	00e7a223          	sw	a4,4(a5)
    80007080:	01010113          	addi	sp,sp,16
    80007084:	00008067          	ret

0000000080007088 <plicinithart>:
    80007088:	ff010113          	addi	sp,sp,-16
    8000708c:	00813023          	sd	s0,0(sp)
    80007090:	00113423          	sd	ra,8(sp)
    80007094:	01010413          	addi	s0,sp,16
    80007098:	00000097          	auipc	ra,0x0
    8000709c:	a4c080e7          	jalr	-1460(ra) # 80006ae4 <cpuid>
    800070a0:	0085171b          	slliw	a4,a0,0x8
    800070a4:	0c0027b7          	lui	a5,0xc002
    800070a8:	00e787b3          	add	a5,a5,a4
    800070ac:	40200713          	li	a4,1026
    800070b0:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    800070b4:	00813083          	ld	ra,8(sp)
    800070b8:	00013403          	ld	s0,0(sp)
    800070bc:	00d5151b          	slliw	a0,a0,0xd
    800070c0:	0c2017b7          	lui	a5,0xc201
    800070c4:	00a78533          	add	a0,a5,a0
    800070c8:	00052023          	sw	zero,0(a0)
    800070cc:	01010113          	addi	sp,sp,16
    800070d0:	00008067          	ret

00000000800070d4 <plic_claim>:
    800070d4:	ff010113          	addi	sp,sp,-16
    800070d8:	00813023          	sd	s0,0(sp)
    800070dc:	00113423          	sd	ra,8(sp)
    800070e0:	01010413          	addi	s0,sp,16
    800070e4:	00000097          	auipc	ra,0x0
    800070e8:	a00080e7          	jalr	-1536(ra) # 80006ae4 <cpuid>
    800070ec:	00813083          	ld	ra,8(sp)
    800070f0:	00013403          	ld	s0,0(sp)
    800070f4:	00d5151b          	slliw	a0,a0,0xd
    800070f8:	0c2017b7          	lui	a5,0xc201
    800070fc:	00a78533          	add	a0,a5,a0
    80007100:	00452503          	lw	a0,4(a0)
    80007104:	01010113          	addi	sp,sp,16
    80007108:	00008067          	ret

000000008000710c <plic_complete>:
    8000710c:	fe010113          	addi	sp,sp,-32
    80007110:	00813823          	sd	s0,16(sp)
    80007114:	00913423          	sd	s1,8(sp)
    80007118:	00113c23          	sd	ra,24(sp)
    8000711c:	02010413          	addi	s0,sp,32
    80007120:	00050493          	mv	s1,a0
    80007124:	00000097          	auipc	ra,0x0
    80007128:	9c0080e7          	jalr	-1600(ra) # 80006ae4 <cpuid>
    8000712c:	01813083          	ld	ra,24(sp)
    80007130:	01013403          	ld	s0,16(sp)
    80007134:	00d5179b          	slliw	a5,a0,0xd
    80007138:	0c201737          	lui	a4,0xc201
    8000713c:	00f707b3          	add	a5,a4,a5
    80007140:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80007144:	00813483          	ld	s1,8(sp)
    80007148:	02010113          	addi	sp,sp,32
    8000714c:	00008067          	ret

0000000080007150 <consolewrite>:
    80007150:	fb010113          	addi	sp,sp,-80
    80007154:	04813023          	sd	s0,64(sp)
    80007158:	04113423          	sd	ra,72(sp)
    8000715c:	02913c23          	sd	s1,56(sp)
    80007160:	03213823          	sd	s2,48(sp)
    80007164:	03313423          	sd	s3,40(sp)
    80007168:	03413023          	sd	s4,32(sp)
    8000716c:	01513c23          	sd	s5,24(sp)
    80007170:	05010413          	addi	s0,sp,80
    80007174:	06c05c63          	blez	a2,800071ec <consolewrite+0x9c>
    80007178:	00060993          	mv	s3,a2
    8000717c:	00050a13          	mv	s4,a0
    80007180:	00058493          	mv	s1,a1
    80007184:	00000913          	li	s2,0
    80007188:	fff00a93          	li	s5,-1
    8000718c:	01c0006f          	j	800071a8 <consolewrite+0x58>
    80007190:	fbf44503          	lbu	a0,-65(s0)
    80007194:	0019091b          	addiw	s2,s2,1
    80007198:	00148493          	addi	s1,s1,1
    8000719c:	00001097          	auipc	ra,0x1
    800071a0:	a9c080e7          	jalr	-1380(ra) # 80007c38 <uartputc>
    800071a4:	03298063          	beq	s3,s2,800071c4 <consolewrite+0x74>
    800071a8:	00048613          	mv	a2,s1
    800071ac:	00100693          	li	a3,1
    800071b0:	000a0593          	mv	a1,s4
    800071b4:	fbf40513          	addi	a0,s0,-65
    800071b8:	00000097          	auipc	ra,0x0
    800071bc:	9e4080e7          	jalr	-1564(ra) # 80006b9c <either_copyin>
    800071c0:	fd5518e3          	bne	a0,s5,80007190 <consolewrite+0x40>
    800071c4:	04813083          	ld	ra,72(sp)
    800071c8:	04013403          	ld	s0,64(sp)
    800071cc:	03813483          	ld	s1,56(sp)
    800071d0:	02813983          	ld	s3,40(sp)
    800071d4:	02013a03          	ld	s4,32(sp)
    800071d8:	01813a83          	ld	s5,24(sp)
    800071dc:	00090513          	mv	a0,s2
    800071e0:	03013903          	ld	s2,48(sp)
    800071e4:	05010113          	addi	sp,sp,80
    800071e8:	00008067          	ret
    800071ec:	00000913          	li	s2,0
    800071f0:	fd5ff06f          	j	800071c4 <consolewrite+0x74>

00000000800071f4 <consoleread>:
    800071f4:	f9010113          	addi	sp,sp,-112
    800071f8:	06813023          	sd	s0,96(sp)
    800071fc:	04913c23          	sd	s1,88(sp)
    80007200:	05213823          	sd	s2,80(sp)
    80007204:	05313423          	sd	s3,72(sp)
    80007208:	05413023          	sd	s4,64(sp)
    8000720c:	03513c23          	sd	s5,56(sp)
    80007210:	03613823          	sd	s6,48(sp)
    80007214:	03713423          	sd	s7,40(sp)
    80007218:	03813023          	sd	s8,32(sp)
    8000721c:	06113423          	sd	ra,104(sp)
    80007220:	01913c23          	sd	s9,24(sp)
    80007224:	07010413          	addi	s0,sp,112
    80007228:	00060b93          	mv	s7,a2
    8000722c:	00050913          	mv	s2,a0
    80007230:	00058c13          	mv	s8,a1
    80007234:	00060b1b          	sext.w	s6,a2
    80007238:	00006497          	auipc	s1,0x6
    8000723c:	bc048493          	addi	s1,s1,-1088 # 8000cdf8 <cons>
    80007240:	00400993          	li	s3,4
    80007244:	fff00a13          	li	s4,-1
    80007248:	00a00a93          	li	s5,10
    8000724c:	05705e63          	blez	s7,800072a8 <consoleread+0xb4>
    80007250:	09c4a703          	lw	a4,156(s1)
    80007254:	0984a783          	lw	a5,152(s1)
    80007258:	0007071b          	sext.w	a4,a4
    8000725c:	08e78463          	beq	a5,a4,800072e4 <consoleread+0xf0>
    80007260:	07f7f713          	andi	a4,a5,127
    80007264:	00e48733          	add	a4,s1,a4
    80007268:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    8000726c:	0017869b          	addiw	a3,a5,1
    80007270:	08d4ac23          	sw	a3,152(s1)
    80007274:	00070c9b          	sext.w	s9,a4
    80007278:	0b370663          	beq	a4,s3,80007324 <consoleread+0x130>
    8000727c:	00100693          	li	a3,1
    80007280:	f9f40613          	addi	a2,s0,-97
    80007284:	000c0593          	mv	a1,s8
    80007288:	00090513          	mv	a0,s2
    8000728c:	f8e40fa3          	sb	a4,-97(s0)
    80007290:	00000097          	auipc	ra,0x0
    80007294:	8c0080e7          	jalr	-1856(ra) # 80006b50 <either_copyout>
    80007298:	01450863          	beq	a0,s4,800072a8 <consoleread+0xb4>
    8000729c:	001c0c13          	addi	s8,s8,1
    800072a0:	fffb8b9b          	addiw	s7,s7,-1
    800072a4:	fb5c94e3          	bne	s9,s5,8000724c <consoleread+0x58>
    800072a8:	000b851b          	sext.w	a0,s7
    800072ac:	06813083          	ld	ra,104(sp)
    800072b0:	06013403          	ld	s0,96(sp)
    800072b4:	05813483          	ld	s1,88(sp)
    800072b8:	05013903          	ld	s2,80(sp)
    800072bc:	04813983          	ld	s3,72(sp)
    800072c0:	04013a03          	ld	s4,64(sp)
    800072c4:	03813a83          	ld	s5,56(sp)
    800072c8:	02813b83          	ld	s7,40(sp)
    800072cc:	02013c03          	ld	s8,32(sp)
    800072d0:	01813c83          	ld	s9,24(sp)
    800072d4:	40ab053b          	subw	a0,s6,a0
    800072d8:	03013b03          	ld	s6,48(sp)
    800072dc:	07010113          	addi	sp,sp,112
    800072e0:	00008067          	ret
    800072e4:	00001097          	auipc	ra,0x1
    800072e8:	1d8080e7          	jalr	472(ra) # 800084bc <push_on>
    800072ec:	0984a703          	lw	a4,152(s1)
    800072f0:	09c4a783          	lw	a5,156(s1)
    800072f4:	0007879b          	sext.w	a5,a5
    800072f8:	fef70ce3          	beq	a4,a5,800072f0 <consoleread+0xfc>
    800072fc:	00001097          	auipc	ra,0x1
    80007300:	234080e7          	jalr	564(ra) # 80008530 <pop_on>
    80007304:	0984a783          	lw	a5,152(s1)
    80007308:	07f7f713          	andi	a4,a5,127
    8000730c:	00e48733          	add	a4,s1,a4
    80007310:	01874703          	lbu	a4,24(a4)
    80007314:	0017869b          	addiw	a3,a5,1
    80007318:	08d4ac23          	sw	a3,152(s1)
    8000731c:	00070c9b          	sext.w	s9,a4
    80007320:	f5371ee3          	bne	a4,s3,8000727c <consoleread+0x88>
    80007324:	000b851b          	sext.w	a0,s7
    80007328:	f96bf2e3          	bgeu	s7,s6,800072ac <consoleread+0xb8>
    8000732c:	08f4ac23          	sw	a5,152(s1)
    80007330:	f7dff06f          	j	800072ac <consoleread+0xb8>

0000000080007334 <consputc>:
    80007334:	10000793          	li	a5,256
    80007338:	00f50663          	beq	a0,a5,80007344 <consputc+0x10>
    8000733c:	00001317          	auipc	t1,0x1
    80007340:	9f430067          	jr	-1548(t1) # 80007d30 <uartputc_sync>
    80007344:	ff010113          	addi	sp,sp,-16
    80007348:	00113423          	sd	ra,8(sp)
    8000734c:	00813023          	sd	s0,0(sp)
    80007350:	01010413          	addi	s0,sp,16
    80007354:	00800513          	li	a0,8
    80007358:	00001097          	auipc	ra,0x1
    8000735c:	9d8080e7          	jalr	-1576(ra) # 80007d30 <uartputc_sync>
    80007360:	02000513          	li	a0,32
    80007364:	00001097          	auipc	ra,0x1
    80007368:	9cc080e7          	jalr	-1588(ra) # 80007d30 <uartputc_sync>
    8000736c:	00013403          	ld	s0,0(sp)
    80007370:	00813083          	ld	ra,8(sp)
    80007374:	00800513          	li	a0,8
    80007378:	01010113          	addi	sp,sp,16
    8000737c:	00001317          	auipc	t1,0x1
    80007380:	9b430067          	jr	-1612(t1) # 80007d30 <uartputc_sync>

0000000080007384 <consoleintr>:
    80007384:	fe010113          	addi	sp,sp,-32
    80007388:	00813823          	sd	s0,16(sp)
    8000738c:	00913423          	sd	s1,8(sp)
    80007390:	01213023          	sd	s2,0(sp)
    80007394:	00113c23          	sd	ra,24(sp)
    80007398:	02010413          	addi	s0,sp,32
    8000739c:	00006917          	auipc	s2,0x6
    800073a0:	a5c90913          	addi	s2,s2,-1444 # 8000cdf8 <cons>
    800073a4:	00050493          	mv	s1,a0
    800073a8:	00090513          	mv	a0,s2
    800073ac:	00001097          	auipc	ra,0x1
    800073b0:	e40080e7          	jalr	-448(ra) # 800081ec <acquire>
    800073b4:	02048c63          	beqz	s1,800073ec <consoleintr+0x68>
    800073b8:	0a092783          	lw	a5,160(s2)
    800073bc:	09892703          	lw	a4,152(s2)
    800073c0:	07f00693          	li	a3,127
    800073c4:	40e7873b          	subw	a4,a5,a4
    800073c8:	02e6e263          	bltu	a3,a4,800073ec <consoleintr+0x68>
    800073cc:	00d00713          	li	a4,13
    800073d0:	04e48063          	beq	s1,a4,80007410 <consoleintr+0x8c>
    800073d4:	07f7f713          	andi	a4,a5,127
    800073d8:	00e90733          	add	a4,s2,a4
    800073dc:	0017879b          	addiw	a5,a5,1
    800073e0:	0af92023          	sw	a5,160(s2)
    800073e4:	00970c23          	sb	s1,24(a4)
    800073e8:	08f92e23          	sw	a5,156(s2)
    800073ec:	01013403          	ld	s0,16(sp)
    800073f0:	01813083          	ld	ra,24(sp)
    800073f4:	00813483          	ld	s1,8(sp)
    800073f8:	00013903          	ld	s2,0(sp)
    800073fc:	00006517          	auipc	a0,0x6
    80007400:	9fc50513          	addi	a0,a0,-1540 # 8000cdf8 <cons>
    80007404:	02010113          	addi	sp,sp,32
    80007408:	00001317          	auipc	t1,0x1
    8000740c:	eb030067          	jr	-336(t1) # 800082b8 <release>
    80007410:	00a00493          	li	s1,10
    80007414:	fc1ff06f          	j	800073d4 <consoleintr+0x50>

0000000080007418 <consoleinit>:
    80007418:	fe010113          	addi	sp,sp,-32
    8000741c:	00113c23          	sd	ra,24(sp)
    80007420:	00813823          	sd	s0,16(sp)
    80007424:	00913423          	sd	s1,8(sp)
    80007428:	02010413          	addi	s0,sp,32
    8000742c:	00006497          	auipc	s1,0x6
    80007430:	9cc48493          	addi	s1,s1,-1588 # 8000cdf8 <cons>
    80007434:	00048513          	mv	a0,s1
    80007438:	00002597          	auipc	a1,0x2
    8000743c:	72058593          	addi	a1,a1,1824 # 80009b58 <_ZTV9Semaphore+0x148>
    80007440:	00001097          	auipc	ra,0x1
    80007444:	d88080e7          	jalr	-632(ra) # 800081c8 <initlock>
    80007448:	00000097          	auipc	ra,0x0
    8000744c:	7ac080e7          	jalr	1964(ra) # 80007bf4 <uartinit>
    80007450:	01813083          	ld	ra,24(sp)
    80007454:	01013403          	ld	s0,16(sp)
    80007458:	00000797          	auipc	a5,0x0
    8000745c:	d9c78793          	addi	a5,a5,-612 # 800071f4 <consoleread>
    80007460:	0af4bc23          	sd	a5,184(s1)
    80007464:	00000797          	auipc	a5,0x0
    80007468:	cec78793          	addi	a5,a5,-788 # 80007150 <consolewrite>
    8000746c:	0cf4b023          	sd	a5,192(s1)
    80007470:	00813483          	ld	s1,8(sp)
    80007474:	02010113          	addi	sp,sp,32
    80007478:	00008067          	ret

000000008000747c <console_read>:
    8000747c:	ff010113          	addi	sp,sp,-16
    80007480:	00813423          	sd	s0,8(sp)
    80007484:	01010413          	addi	s0,sp,16
    80007488:	00813403          	ld	s0,8(sp)
    8000748c:	00006317          	auipc	t1,0x6
    80007490:	a2433303          	ld	t1,-1500(t1) # 8000ceb0 <devsw+0x10>
    80007494:	01010113          	addi	sp,sp,16
    80007498:	00030067          	jr	t1

000000008000749c <console_write>:
    8000749c:	ff010113          	addi	sp,sp,-16
    800074a0:	00813423          	sd	s0,8(sp)
    800074a4:	01010413          	addi	s0,sp,16
    800074a8:	00813403          	ld	s0,8(sp)
    800074ac:	00006317          	auipc	t1,0x6
    800074b0:	a0c33303          	ld	t1,-1524(t1) # 8000ceb8 <devsw+0x18>
    800074b4:	01010113          	addi	sp,sp,16
    800074b8:	00030067          	jr	t1

00000000800074bc <panic>:
    800074bc:	fe010113          	addi	sp,sp,-32
    800074c0:	00113c23          	sd	ra,24(sp)
    800074c4:	00813823          	sd	s0,16(sp)
    800074c8:	00913423          	sd	s1,8(sp)
    800074cc:	02010413          	addi	s0,sp,32
    800074d0:	00050493          	mv	s1,a0
    800074d4:	00002517          	auipc	a0,0x2
    800074d8:	68c50513          	addi	a0,a0,1676 # 80009b60 <_ZTV9Semaphore+0x150>
    800074dc:	00006797          	auipc	a5,0x6
    800074e0:	a607ae23          	sw	zero,-1412(a5) # 8000cf58 <pr+0x18>
    800074e4:	00000097          	auipc	ra,0x0
    800074e8:	034080e7          	jalr	52(ra) # 80007518 <__printf>
    800074ec:	00048513          	mv	a0,s1
    800074f0:	00000097          	auipc	ra,0x0
    800074f4:	028080e7          	jalr	40(ra) # 80007518 <__printf>
    800074f8:	00002517          	auipc	a0,0x2
    800074fc:	d5850513          	addi	a0,a0,-680 # 80009250 <_ZTV12ConsumerSync+0x68>
    80007500:	00000097          	auipc	ra,0x0
    80007504:	018080e7          	jalr	24(ra) # 80007518 <__printf>
    80007508:	00100793          	li	a5,1
    8000750c:	00004717          	auipc	a4,0x4
    80007510:	7ef72223          	sw	a5,2020(a4) # 8000bcf0 <panicked>
    80007514:	0000006f          	j	80007514 <panic+0x58>

0000000080007518 <__printf>:
    80007518:	f3010113          	addi	sp,sp,-208
    8000751c:	08813023          	sd	s0,128(sp)
    80007520:	07313423          	sd	s3,104(sp)
    80007524:	09010413          	addi	s0,sp,144
    80007528:	05813023          	sd	s8,64(sp)
    8000752c:	08113423          	sd	ra,136(sp)
    80007530:	06913c23          	sd	s1,120(sp)
    80007534:	07213823          	sd	s2,112(sp)
    80007538:	07413023          	sd	s4,96(sp)
    8000753c:	05513c23          	sd	s5,88(sp)
    80007540:	05613823          	sd	s6,80(sp)
    80007544:	05713423          	sd	s7,72(sp)
    80007548:	03913c23          	sd	s9,56(sp)
    8000754c:	03a13823          	sd	s10,48(sp)
    80007550:	03b13423          	sd	s11,40(sp)
    80007554:	00006317          	auipc	t1,0x6
    80007558:	9ec30313          	addi	t1,t1,-1556 # 8000cf40 <pr>
    8000755c:	01832c03          	lw	s8,24(t1)
    80007560:	00b43423          	sd	a1,8(s0)
    80007564:	00c43823          	sd	a2,16(s0)
    80007568:	00d43c23          	sd	a3,24(s0)
    8000756c:	02e43023          	sd	a4,32(s0)
    80007570:	02f43423          	sd	a5,40(s0)
    80007574:	03043823          	sd	a6,48(s0)
    80007578:	03143c23          	sd	a7,56(s0)
    8000757c:	00050993          	mv	s3,a0
    80007580:	4a0c1663          	bnez	s8,80007a2c <__printf+0x514>
    80007584:	60098c63          	beqz	s3,80007b9c <__printf+0x684>
    80007588:	0009c503          	lbu	a0,0(s3)
    8000758c:	00840793          	addi	a5,s0,8
    80007590:	f6f43c23          	sd	a5,-136(s0)
    80007594:	00000493          	li	s1,0
    80007598:	22050063          	beqz	a0,800077b8 <__printf+0x2a0>
    8000759c:	00002a37          	lui	s4,0x2
    800075a0:	00018ab7          	lui	s5,0x18
    800075a4:	000f4b37          	lui	s6,0xf4
    800075a8:	00989bb7          	lui	s7,0x989
    800075ac:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    800075b0:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    800075b4:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    800075b8:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    800075bc:	00148c9b          	addiw	s9,s1,1
    800075c0:	02500793          	li	a5,37
    800075c4:	01998933          	add	s2,s3,s9
    800075c8:	38f51263          	bne	a0,a5,8000794c <__printf+0x434>
    800075cc:	00094783          	lbu	a5,0(s2)
    800075d0:	00078c9b          	sext.w	s9,a5
    800075d4:	1e078263          	beqz	a5,800077b8 <__printf+0x2a0>
    800075d8:	0024849b          	addiw	s1,s1,2
    800075dc:	07000713          	li	a4,112
    800075e0:	00998933          	add	s2,s3,s1
    800075e4:	38e78a63          	beq	a5,a4,80007978 <__printf+0x460>
    800075e8:	20f76863          	bltu	a4,a5,800077f8 <__printf+0x2e0>
    800075ec:	42a78863          	beq	a5,a0,80007a1c <__printf+0x504>
    800075f0:	06400713          	li	a4,100
    800075f4:	40e79663          	bne	a5,a4,80007a00 <__printf+0x4e8>
    800075f8:	f7843783          	ld	a5,-136(s0)
    800075fc:	0007a603          	lw	a2,0(a5)
    80007600:	00878793          	addi	a5,a5,8
    80007604:	f6f43c23          	sd	a5,-136(s0)
    80007608:	42064a63          	bltz	a2,80007a3c <__printf+0x524>
    8000760c:	00a00713          	li	a4,10
    80007610:	02e677bb          	remuw	a5,a2,a4
    80007614:	00002d97          	auipc	s11,0x2
    80007618:	574d8d93          	addi	s11,s11,1396 # 80009b88 <digits>
    8000761c:	00900593          	li	a1,9
    80007620:	0006051b          	sext.w	a0,a2
    80007624:	00000c93          	li	s9,0
    80007628:	02079793          	slli	a5,a5,0x20
    8000762c:	0207d793          	srli	a5,a5,0x20
    80007630:	00fd87b3          	add	a5,s11,a5
    80007634:	0007c783          	lbu	a5,0(a5)
    80007638:	02e656bb          	divuw	a3,a2,a4
    8000763c:	f8f40023          	sb	a5,-128(s0)
    80007640:	14c5d863          	bge	a1,a2,80007790 <__printf+0x278>
    80007644:	06300593          	li	a1,99
    80007648:	00100c93          	li	s9,1
    8000764c:	02e6f7bb          	remuw	a5,a3,a4
    80007650:	02079793          	slli	a5,a5,0x20
    80007654:	0207d793          	srli	a5,a5,0x20
    80007658:	00fd87b3          	add	a5,s11,a5
    8000765c:	0007c783          	lbu	a5,0(a5)
    80007660:	02e6d73b          	divuw	a4,a3,a4
    80007664:	f8f400a3          	sb	a5,-127(s0)
    80007668:	12a5f463          	bgeu	a1,a0,80007790 <__printf+0x278>
    8000766c:	00a00693          	li	a3,10
    80007670:	00900593          	li	a1,9
    80007674:	02d777bb          	remuw	a5,a4,a3
    80007678:	02079793          	slli	a5,a5,0x20
    8000767c:	0207d793          	srli	a5,a5,0x20
    80007680:	00fd87b3          	add	a5,s11,a5
    80007684:	0007c503          	lbu	a0,0(a5)
    80007688:	02d757bb          	divuw	a5,a4,a3
    8000768c:	f8a40123          	sb	a0,-126(s0)
    80007690:	48e5f263          	bgeu	a1,a4,80007b14 <__printf+0x5fc>
    80007694:	06300513          	li	a0,99
    80007698:	02d7f5bb          	remuw	a1,a5,a3
    8000769c:	02059593          	slli	a1,a1,0x20
    800076a0:	0205d593          	srli	a1,a1,0x20
    800076a4:	00bd85b3          	add	a1,s11,a1
    800076a8:	0005c583          	lbu	a1,0(a1)
    800076ac:	02d7d7bb          	divuw	a5,a5,a3
    800076b0:	f8b401a3          	sb	a1,-125(s0)
    800076b4:	48e57263          	bgeu	a0,a4,80007b38 <__printf+0x620>
    800076b8:	3e700513          	li	a0,999
    800076bc:	02d7f5bb          	remuw	a1,a5,a3
    800076c0:	02059593          	slli	a1,a1,0x20
    800076c4:	0205d593          	srli	a1,a1,0x20
    800076c8:	00bd85b3          	add	a1,s11,a1
    800076cc:	0005c583          	lbu	a1,0(a1)
    800076d0:	02d7d7bb          	divuw	a5,a5,a3
    800076d4:	f8b40223          	sb	a1,-124(s0)
    800076d8:	46e57663          	bgeu	a0,a4,80007b44 <__printf+0x62c>
    800076dc:	02d7f5bb          	remuw	a1,a5,a3
    800076e0:	02059593          	slli	a1,a1,0x20
    800076e4:	0205d593          	srli	a1,a1,0x20
    800076e8:	00bd85b3          	add	a1,s11,a1
    800076ec:	0005c583          	lbu	a1,0(a1)
    800076f0:	02d7d7bb          	divuw	a5,a5,a3
    800076f4:	f8b402a3          	sb	a1,-123(s0)
    800076f8:	46ea7863          	bgeu	s4,a4,80007b68 <__printf+0x650>
    800076fc:	02d7f5bb          	remuw	a1,a5,a3
    80007700:	02059593          	slli	a1,a1,0x20
    80007704:	0205d593          	srli	a1,a1,0x20
    80007708:	00bd85b3          	add	a1,s11,a1
    8000770c:	0005c583          	lbu	a1,0(a1)
    80007710:	02d7d7bb          	divuw	a5,a5,a3
    80007714:	f8b40323          	sb	a1,-122(s0)
    80007718:	3eeaf863          	bgeu	s5,a4,80007b08 <__printf+0x5f0>
    8000771c:	02d7f5bb          	remuw	a1,a5,a3
    80007720:	02059593          	slli	a1,a1,0x20
    80007724:	0205d593          	srli	a1,a1,0x20
    80007728:	00bd85b3          	add	a1,s11,a1
    8000772c:	0005c583          	lbu	a1,0(a1)
    80007730:	02d7d7bb          	divuw	a5,a5,a3
    80007734:	f8b403a3          	sb	a1,-121(s0)
    80007738:	42eb7e63          	bgeu	s6,a4,80007b74 <__printf+0x65c>
    8000773c:	02d7f5bb          	remuw	a1,a5,a3
    80007740:	02059593          	slli	a1,a1,0x20
    80007744:	0205d593          	srli	a1,a1,0x20
    80007748:	00bd85b3          	add	a1,s11,a1
    8000774c:	0005c583          	lbu	a1,0(a1)
    80007750:	02d7d7bb          	divuw	a5,a5,a3
    80007754:	f8b40423          	sb	a1,-120(s0)
    80007758:	42ebfc63          	bgeu	s7,a4,80007b90 <__printf+0x678>
    8000775c:	02079793          	slli	a5,a5,0x20
    80007760:	0207d793          	srli	a5,a5,0x20
    80007764:	00fd8db3          	add	s11,s11,a5
    80007768:	000dc703          	lbu	a4,0(s11)
    8000776c:	00a00793          	li	a5,10
    80007770:	00900c93          	li	s9,9
    80007774:	f8e404a3          	sb	a4,-119(s0)
    80007778:	00065c63          	bgez	a2,80007790 <__printf+0x278>
    8000777c:	f9040713          	addi	a4,s0,-112
    80007780:	00f70733          	add	a4,a4,a5
    80007784:	02d00693          	li	a3,45
    80007788:	fed70823          	sb	a3,-16(a4)
    8000778c:	00078c93          	mv	s9,a5
    80007790:	f8040793          	addi	a5,s0,-128
    80007794:	01978cb3          	add	s9,a5,s9
    80007798:	f7f40d13          	addi	s10,s0,-129
    8000779c:	000cc503          	lbu	a0,0(s9)
    800077a0:	fffc8c93          	addi	s9,s9,-1
    800077a4:	00000097          	auipc	ra,0x0
    800077a8:	b90080e7          	jalr	-1136(ra) # 80007334 <consputc>
    800077ac:	ffac98e3          	bne	s9,s10,8000779c <__printf+0x284>
    800077b0:	00094503          	lbu	a0,0(s2)
    800077b4:	e00514e3          	bnez	a0,800075bc <__printf+0xa4>
    800077b8:	1a0c1663          	bnez	s8,80007964 <__printf+0x44c>
    800077bc:	08813083          	ld	ra,136(sp)
    800077c0:	08013403          	ld	s0,128(sp)
    800077c4:	07813483          	ld	s1,120(sp)
    800077c8:	07013903          	ld	s2,112(sp)
    800077cc:	06813983          	ld	s3,104(sp)
    800077d0:	06013a03          	ld	s4,96(sp)
    800077d4:	05813a83          	ld	s5,88(sp)
    800077d8:	05013b03          	ld	s6,80(sp)
    800077dc:	04813b83          	ld	s7,72(sp)
    800077e0:	04013c03          	ld	s8,64(sp)
    800077e4:	03813c83          	ld	s9,56(sp)
    800077e8:	03013d03          	ld	s10,48(sp)
    800077ec:	02813d83          	ld	s11,40(sp)
    800077f0:	0d010113          	addi	sp,sp,208
    800077f4:	00008067          	ret
    800077f8:	07300713          	li	a4,115
    800077fc:	1ce78a63          	beq	a5,a4,800079d0 <__printf+0x4b8>
    80007800:	07800713          	li	a4,120
    80007804:	1ee79e63          	bne	a5,a4,80007a00 <__printf+0x4e8>
    80007808:	f7843783          	ld	a5,-136(s0)
    8000780c:	0007a703          	lw	a4,0(a5)
    80007810:	00878793          	addi	a5,a5,8
    80007814:	f6f43c23          	sd	a5,-136(s0)
    80007818:	28074263          	bltz	a4,80007a9c <__printf+0x584>
    8000781c:	00002d97          	auipc	s11,0x2
    80007820:	36cd8d93          	addi	s11,s11,876 # 80009b88 <digits>
    80007824:	00f77793          	andi	a5,a4,15
    80007828:	00fd87b3          	add	a5,s11,a5
    8000782c:	0007c683          	lbu	a3,0(a5)
    80007830:	00f00613          	li	a2,15
    80007834:	0007079b          	sext.w	a5,a4
    80007838:	f8d40023          	sb	a3,-128(s0)
    8000783c:	0047559b          	srliw	a1,a4,0x4
    80007840:	0047569b          	srliw	a3,a4,0x4
    80007844:	00000c93          	li	s9,0
    80007848:	0ee65063          	bge	a2,a4,80007928 <__printf+0x410>
    8000784c:	00f6f693          	andi	a3,a3,15
    80007850:	00dd86b3          	add	a3,s11,a3
    80007854:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    80007858:	0087d79b          	srliw	a5,a5,0x8
    8000785c:	00100c93          	li	s9,1
    80007860:	f8d400a3          	sb	a3,-127(s0)
    80007864:	0cb67263          	bgeu	a2,a1,80007928 <__printf+0x410>
    80007868:	00f7f693          	andi	a3,a5,15
    8000786c:	00dd86b3          	add	a3,s11,a3
    80007870:	0006c583          	lbu	a1,0(a3)
    80007874:	00f00613          	li	a2,15
    80007878:	0047d69b          	srliw	a3,a5,0x4
    8000787c:	f8b40123          	sb	a1,-126(s0)
    80007880:	0047d593          	srli	a1,a5,0x4
    80007884:	28f67e63          	bgeu	a2,a5,80007b20 <__printf+0x608>
    80007888:	00f6f693          	andi	a3,a3,15
    8000788c:	00dd86b3          	add	a3,s11,a3
    80007890:	0006c503          	lbu	a0,0(a3)
    80007894:	0087d813          	srli	a6,a5,0x8
    80007898:	0087d69b          	srliw	a3,a5,0x8
    8000789c:	f8a401a3          	sb	a0,-125(s0)
    800078a0:	28b67663          	bgeu	a2,a1,80007b2c <__printf+0x614>
    800078a4:	00f6f693          	andi	a3,a3,15
    800078a8:	00dd86b3          	add	a3,s11,a3
    800078ac:	0006c583          	lbu	a1,0(a3)
    800078b0:	00c7d513          	srli	a0,a5,0xc
    800078b4:	00c7d69b          	srliw	a3,a5,0xc
    800078b8:	f8b40223          	sb	a1,-124(s0)
    800078bc:	29067a63          	bgeu	a2,a6,80007b50 <__printf+0x638>
    800078c0:	00f6f693          	andi	a3,a3,15
    800078c4:	00dd86b3          	add	a3,s11,a3
    800078c8:	0006c583          	lbu	a1,0(a3)
    800078cc:	0107d813          	srli	a6,a5,0x10
    800078d0:	0107d69b          	srliw	a3,a5,0x10
    800078d4:	f8b402a3          	sb	a1,-123(s0)
    800078d8:	28a67263          	bgeu	a2,a0,80007b5c <__printf+0x644>
    800078dc:	00f6f693          	andi	a3,a3,15
    800078e0:	00dd86b3          	add	a3,s11,a3
    800078e4:	0006c683          	lbu	a3,0(a3)
    800078e8:	0147d79b          	srliw	a5,a5,0x14
    800078ec:	f8d40323          	sb	a3,-122(s0)
    800078f0:	21067663          	bgeu	a2,a6,80007afc <__printf+0x5e4>
    800078f4:	02079793          	slli	a5,a5,0x20
    800078f8:	0207d793          	srli	a5,a5,0x20
    800078fc:	00fd8db3          	add	s11,s11,a5
    80007900:	000dc683          	lbu	a3,0(s11)
    80007904:	00800793          	li	a5,8
    80007908:	00700c93          	li	s9,7
    8000790c:	f8d403a3          	sb	a3,-121(s0)
    80007910:	00075c63          	bgez	a4,80007928 <__printf+0x410>
    80007914:	f9040713          	addi	a4,s0,-112
    80007918:	00f70733          	add	a4,a4,a5
    8000791c:	02d00693          	li	a3,45
    80007920:	fed70823          	sb	a3,-16(a4)
    80007924:	00078c93          	mv	s9,a5
    80007928:	f8040793          	addi	a5,s0,-128
    8000792c:	01978cb3          	add	s9,a5,s9
    80007930:	f7f40d13          	addi	s10,s0,-129
    80007934:	000cc503          	lbu	a0,0(s9)
    80007938:	fffc8c93          	addi	s9,s9,-1
    8000793c:	00000097          	auipc	ra,0x0
    80007940:	9f8080e7          	jalr	-1544(ra) # 80007334 <consputc>
    80007944:	ff9d18e3          	bne	s10,s9,80007934 <__printf+0x41c>
    80007948:	0100006f          	j	80007958 <__printf+0x440>
    8000794c:	00000097          	auipc	ra,0x0
    80007950:	9e8080e7          	jalr	-1560(ra) # 80007334 <consputc>
    80007954:	000c8493          	mv	s1,s9
    80007958:	00094503          	lbu	a0,0(s2)
    8000795c:	c60510e3          	bnez	a0,800075bc <__printf+0xa4>
    80007960:	e40c0ee3          	beqz	s8,800077bc <__printf+0x2a4>
    80007964:	00005517          	auipc	a0,0x5
    80007968:	5dc50513          	addi	a0,a0,1500 # 8000cf40 <pr>
    8000796c:	00001097          	auipc	ra,0x1
    80007970:	94c080e7          	jalr	-1716(ra) # 800082b8 <release>
    80007974:	e49ff06f          	j	800077bc <__printf+0x2a4>
    80007978:	f7843783          	ld	a5,-136(s0)
    8000797c:	03000513          	li	a0,48
    80007980:	01000d13          	li	s10,16
    80007984:	00878713          	addi	a4,a5,8
    80007988:	0007bc83          	ld	s9,0(a5)
    8000798c:	f6e43c23          	sd	a4,-136(s0)
    80007990:	00000097          	auipc	ra,0x0
    80007994:	9a4080e7          	jalr	-1628(ra) # 80007334 <consputc>
    80007998:	07800513          	li	a0,120
    8000799c:	00000097          	auipc	ra,0x0
    800079a0:	998080e7          	jalr	-1640(ra) # 80007334 <consputc>
    800079a4:	00002d97          	auipc	s11,0x2
    800079a8:	1e4d8d93          	addi	s11,s11,484 # 80009b88 <digits>
    800079ac:	03ccd793          	srli	a5,s9,0x3c
    800079b0:	00fd87b3          	add	a5,s11,a5
    800079b4:	0007c503          	lbu	a0,0(a5)
    800079b8:	fffd0d1b          	addiw	s10,s10,-1
    800079bc:	004c9c93          	slli	s9,s9,0x4
    800079c0:	00000097          	auipc	ra,0x0
    800079c4:	974080e7          	jalr	-1676(ra) # 80007334 <consputc>
    800079c8:	fe0d12e3          	bnez	s10,800079ac <__printf+0x494>
    800079cc:	f8dff06f          	j	80007958 <__printf+0x440>
    800079d0:	f7843783          	ld	a5,-136(s0)
    800079d4:	0007bc83          	ld	s9,0(a5)
    800079d8:	00878793          	addi	a5,a5,8
    800079dc:	f6f43c23          	sd	a5,-136(s0)
    800079e0:	000c9a63          	bnez	s9,800079f4 <__printf+0x4dc>
    800079e4:	1080006f          	j	80007aec <__printf+0x5d4>
    800079e8:	001c8c93          	addi	s9,s9,1
    800079ec:	00000097          	auipc	ra,0x0
    800079f0:	948080e7          	jalr	-1720(ra) # 80007334 <consputc>
    800079f4:	000cc503          	lbu	a0,0(s9)
    800079f8:	fe0518e3          	bnez	a0,800079e8 <__printf+0x4d0>
    800079fc:	f5dff06f          	j	80007958 <__printf+0x440>
    80007a00:	02500513          	li	a0,37
    80007a04:	00000097          	auipc	ra,0x0
    80007a08:	930080e7          	jalr	-1744(ra) # 80007334 <consputc>
    80007a0c:	000c8513          	mv	a0,s9
    80007a10:	00000097          	auipc	ra,0x0
    80007a14:	924080e7          	jalr	-1756(ra) # 80007334 <consputc>
    80007a18:	f41ff06f          	j	80007958 <__printf+0x440>
    80007a1c:	02500513          	li	a0,37
    80007a20:	00000097          	auipc	ra,0x0
    80007a24:	914080e7          	jalr	-1772(ra) # 80007334 <consputc>
    80007a28:	f31ff06f          	j	80007958 <__printf+0x440>
    80007a2c:	00030513          	mv	a0,t1
    80007a30:	00000097          	auipc	ra,0x0
    80007a34:	7bc080e7          	jalr	1980(ra) # 800081ec <acquire>
    80007a38:	b4dff06f          	j	80007584 <__printf+0x6c>
    80007a3c:	40c0053b          	negw	a0,a2
    80007a40:	00a00713          	li	a4,10
    80007a44:	02e576bb          	remuw	a3,a0,a4
    80007a48:	00002d97          	auipc	s11,0x2
    80007a4c:	140d8d93          	addi	s11,s11,320 # 80009b88 <digits>
    80007a50:	ff700593          	li	a1,-9
    80007a54:	02069693          	slli	a3,a3,0x20
    80007a58:	0206d693          	srli	a3,a3,0x20
    80007a5c:	00dd86b3          	add	a3,s11,a3
    80007a60:	0006c683          	lbu	a3,0(a3)
    80007a64:	02e557bb          	divuw	a5,a0,a4
    80007a68:	f8d40023          	sb	a3,-128(s0)
    80007a6c:	10b65e63          	bge	a2,a1,80007b88 <__printf+0x670>
    80007a70:	06300593          	li	a1,99
    80007a74:	02e7f6bb          	remuw	a3,a5,a4
    80007a78:	02069693          	slli	a3,a3,0x20
    80007a7c:	0206d693          	srli	a3,a3,0x20
    80007a80:	00dd86b3          	add	a3,s11,a3
    80007a84:	0006c683          	lbu	a3,0(a3)
    80007a88:	02e7d73b          	divuw	a4,a5,a4
    80007a8c:	00200793          	li	a5,2
    80007a90:	f8d400a3          	sb	a3,-127(s0)
    80007a94:	bca5ece3          	bltu	a1,a0,8000766c <__printf+0x154>
    80007a98:	ce5ff06f          	j	8000777c <__printf+0x264>
    80007a9c:	40e007bb          	negw	a5,a4
    80007aa0:	00002d97          	auipc	s11,0x2
    80007aa4:	0e8d8d93          	addi	s11,s11,232 # 80009b88 <digits>
    80007aa8:	00f7f693          	andi	a3,a5,15
    80007aac:	00dd86b3          	add	a3,s11,a3
    80007ab0:	0006c583          	lbu	a1,0(a3)
    80007ab4:	ff100613          	li	a2,-15
    80007ab8:	0047d69b          	srliw	a3,a5,0x4
    80007abc:	f8b40023          	sb	a1,-128(s0)
    80007ac0:	0047d59b          	srliw	a1,a5,0x4
    80007ac4:	0ac75e63          	bge	a4,a2,80007b80 <__printf+0x668>
    80007ac8:	00f6f693          	andi	a3,a3,15
    80007acc:	00dd86b3          	add	a3,s11,a3
    80007ad0:	0006c603          	lbu	a2,0(a3)
    80007ad4:	00f00693          	li	a3,15
    80007ad8:	0087d79b          	srliw	a5,a5,0x8
    80007adc:	f8c400a3          	sb	a2,-127(s0)
    80007ae0:	d8b6e4e3          	bltu	a3,a1,80007868 <__printf+0x350>
    80007ae4:	00200793          	li	a5,2
    80007ae8:	e2dff06f          	j	80007914 <__printf+0x3fc>
    80007aec:	00002c97          	auipc	s9,0x2
    80007af0:	07cc8c93          	addi	s9,s9,124 # 80009b68 <_ZTV9Semaphore+0x158>
    80007af4:	02800513          	li	a0,40
    80007af8:	ef1ff06f          	j	800079e8 <__printf+0x4d0>
    80007afc:	00700793          	li	a5,7
    80007b00:	00600c93          	li	s9,6
    80007b04:	e0dff06f          	j	80007910 <__printf+0x3f8>
    80007b08:	00700793          	li	a5,7
    80007b0c:	00600c93          	li	s9,6
    80007b10:	c69ff06f          	j	80007778 <__printf+0x260>
    80007b14:	00300793          	li	a5,3
    80007b18:	00200c93          	li	s9,2
    80007b1c:	c5dff06f          	j	80007778 <__printf+0x260>
    80007b20:	00300793          	li	a5,3
    80007b24:	00200c93          	li	s9,2
    80007b28:	de9ff06f          	j	80007910 <__printf+0x3f8>
    80007b2c:	00400793          	li	a5,4
    80007b30:	00300c93          	li	s9,3
    80007b34:	dddff06f          	j	80007910 <__printf+0x3f8>
    80007b38:	00400793          	li	a5,4
    80007b3c:	00300c93          	li	s9,3
    80007b40:	c39ff06f          	j	80007778 <__printf+0x260>
    80007b44:	00500793          	li	a5,5
    80007b48:	00400c93          	li	s9,4
    80007b4c:	c2dff06f          	j	80007778 <__printf+0x260>
    80007b50:	00500793          	li	a5,5
    80007b54:	00400c93          	li	s9,4
    80007b58:	db9ff06f          	j	80007910 <__printf+0x3f8>
    80007b5c:	00600793          	li	a5,6
    80007b60:	00500c93          	li	s9,5
    80007b64:	dadff06f          	j	80007910 <__printf+0x3f8>
    80007b68:	00600793          	li	a5,6
    80007b6c:	00500c93          	li	s9,5
    80007b70:	c09ff06f          	j	80007778 <__printf+0x260>
    80007b74:	00800793          	li	a5,8
    80007b78:	00700c93          	li	s9,7
    80007b7c:	bfdff06f          	j	80007778 <__printf+0x260>
    80007b80:	00100793          	li	a5,1
    80007b84:	d91ff06f          	j	80007914 <__printf+0x3fc>
    80007b88:	00100793          	li	a5,1
    80007b8c:	bf1ff06f          	j	8000777c <__printf+0x264>
    80007b90:	00900793          	li	a5,9
    80007b94:	00800c93          	li	s9,8
    80007b98:	be1ff06f          	j	80007778 <__printf+0x260>
    80007b9c:	00002517          	auipc	a0,0x2
    80007ba0:	fd450513          	addi	a0,a0,-44 # 80009b70 <_ZTV9Semaphore+0x160>
    80007ba4:	00000097          	auipc	ra,0x0
    80007ba8:	918080e7          	jalr	-1768(ra) # 800074bc <panic>

0000000080007bac <printfinit>:
    80007bac:	fe010113          	addi	sp,sp,-32
    80007bb0:	00813823          	sd	s0,16(sp)
    80007bb4:	00913423          	sd	s1,8(sp)
    80007bb8:	00113c23          	sd	ra,24(sp)
    80007bbc:	02010413          	addi	s0,sp,32
    80007bc0:	00005497          	auipc	s1,0x5
    80007bc4:	38048493          	addi	s1,s1,896 # 8000cf40 <pr>
    80007bc8:	00048513          	mv	a0,s1
    80007bcc:	00002597          	auipc	a1,0x2
    80007bd0:	fb458593          	addi	a1,a1,-76 # 80009b80 <_ZTV9Semaphore+0x170>
    80007bd4:	00000097          	auipc	ra,0x0
    80007bd8:	5f4080e7          	jalr	1524(ra) # 800081c8 <initlock>
    80007bdc:	01813083          	ld	ra,24(sp)
    80007be0:	01013403          	ld	s0,16(sp)
    80007be4:	0004ac23          	sw	zero,24(s1)
    80007be8:	00813483          	ld	s1,8(sp)
    80007bec:	02010113          	addi	sp,sp,32
    80007bf0:	00008067          	ret

0000000080007bf4 <uartinit>:
    80007bf4:	ff010113          	addi	sp,sp,-16
    80007bf8:	00813423          	sd	s0,8(sp)
    80007bfc:	01010413          	addi	s0,sp,16
    80007c00:	100007b7          	lui	a5,0x10000
    80007c04:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    80007c08:	f8000713          	li	a4,-128
    80007c0c:	00e781a3          	sb	a4,3(a5)
    80007c10:	00300713          	li	a4,3
    80007c14:	00e78023          	sb	a4,0(a5)
    80007c18:	000780a3          	sb	zero,1(a5)
    80007c1c:	00e781a3          	sb	a4,3(a5)
    80007c20:	00700693          	li	a3,7
    80007c24:	00d78123          	sb	a3,2(a5)
    80007c28:	00e780a3          	sb	a4,1(a5)
    80007c2c:	00813403          	ld	s0,8(sp)
    80007c30:	01010113          	addi	sp,sp,16
    80007c34:	00008067          	ret

0000000080007c38 <uartputc>:
    80007c38:	00004797          	auipc	a5,0x4
    80007c3c:	0b87a783          	lw	a5,184(a5) # 8000bcf0 <panicked>
    80007c40:	00078463          	beqz	a5,80007c48 <uartputc+0x10>
    80007c44:	0000006f          	j	80007c44 <uartputc+0xc>
    80007c48:	fd010113          	addi	sp,sp,-48
    80007c4c:	02813023          	sd	s0,32(sp)
    80007c50:	00913c23          	sd	s1,24(sp)
    80007c54:	01213823          	sd	s2,16(sp)
    80007c58:	01313423          	sd	s3,8(sp)
    80007c5c:	02113423          	sd	ra,40(sp)
    80007c60:	03010413          	addi	s0,sp,48
    80007c64:	00004917          	auipc	s2,0x4
    80007c68:	09490913          	addi	s2,s2,148 # 8000bcf8 <uart_tx_r>
    80007c6c:	00093783          	ld	a5,0(s2)
    80007c70:	00004497          	auipc	s1,0x4
    80007c74:	09048493          	addi	s1,s1,144 # 8000bd00 <uart_tx_w>
    80007c78:	0004b703          	ld	a4,0(s1)
    80007c7c:	02078693          	addi	a3,a5,32
    80007c80:	00050993          	mv	s3,a0
    80007c84:	02e69c63          	bne	a3,a4,80007cbc <uartputc+0x84>
    80007c88:	00001097          	auipc	ra,0x1
    80007c8c:	834080e7          	jalr	-1996(ra) # 800084bc <push_on>
    80007c90:	00093783          	ld	a5,0(s2)
    80007c94:	0004b703          	ld	a4,0(s1)
    80007c98:	02078793          	addi	a5,a5,32
    80007c9c:	00e79463          	bne	a5,a4,80007ca4 <uartputc+0x6c>
    80007ca0:	0000006f          	j	80007ca0 <uartputc+0x68>
    80007ca4:	00001097          	auipc	ra,0x1
    80007ca8:	88c080e7          	jalr	-1908(ra) # 80008530 <pop_on>
    80007cac:	00093783          	ld	a5,0(s2)
    80007cb0:	0004b703          	ld	a4,0(s1)
    80007cb4:	02078693          	addi	a3,a5,32
    80007cb8:	fce688e3          	beq	a3,a4,80007c88 <uartputc+0x50>
    80007cbc:	01f77693          	andi	a3,a4,31
    80007cc0:	00005597          	auipc	a1,0x5
    80007cc4:	2a058593          	addi	a1,a1,672 # 8000cf60 <uart_tx_buf>
    80007cc8:	00d586b3          	add	a3,a1,a3
    80007ccc:	00170713          	addi	a4,a4,1
    80007cd0:	01368023          	sb	s3,0(a3)
    80007cd4:	00e4b023          	sd	a4,0(s1)
    80007cd8:	10000637          	lui	a2,0x10000
    80007cdc:	02f71063          	bne	a4,a5,80007cfc <uartputc+0xc4>
    80007ce0:	0340006f          	j	80007d14 <uartputc+0xdc>
    80007ce4:	00074703          	lbu	a4,0(a4)
    80007ce8:	00f93023          	sd	a5,0(s2)
    80007cec:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80007cf0:	00093783          	ld	a5,0(s2)
    80007cf4:	0004b703          	ld	a4,0(s1)
    80007cf8:	00f70e63          	beq	a4,a5,80007d14 <uartputc+0xdc>
    80007cfc:	00564683          	lbu	a3,5(a2)
    80007d00:	01f7f713          	andi	a4,a5,31
    80007d04:	00e58733          	add	a4,a1,a4
    80007d08:	0206f693          	andi	a3,a3,32
    80007d0c:	00178793          	addi	a5,a5,1
    80007d10:	fc069ae3          	bnez	a3,80007ce4 <uartputc+0xac>
    80007d14:	02813083          	ld	ra,40(sp)
    80007d18:	02013403          	ld	s0,32(sp)
    80007d1c:	01813483          	ld	s1,24(sp)
    80007d20:	01013903          	ld	s2,16(sp)
    80007d24:	00813983          	ld	s3,8(sp)
    80007d28:	03010113          	addi	sp,sp,48
    80007d2c:	00008067          	ret

0000000080007d30 <uartputc_sync>:
    80007d30:	ff010113          	addi	sp,sp,-16
    80007d34:	00813423          	sd	s0,8(sp)
    80007d38:	01010413          	addi	s0,sp,16
    80007d3c:	00004717          	auipc	a4,0x4
    80007d40:	fb472703          	lw	a4,-76(a4) # 8000bcf0 <panicked>
    80007d44:	02071663          	bnez	a4,80007d70 <uartputc_sync+0x40>
    80007d48:	00050793          	mv	a5,a0
    80007d4c:	100006b7          	lui	a3,0x10000
    80007d50:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80007d54:	02077713          	andi	a4,a4,32
    80007d58:	fe070ce3          	beqz	a4,80007d50 <uartputc_sync+0x20>
    80007d5c:	0ff7f793          	andi	a5,a5,255
    80007d60:	00f68023          	sb	a5,0(a3)
    80007d64:	00813403          	ld	s0,8(sp)
    80007d68:	01010113          	addi	sp,sp,16
    80007d6c:	00008067          	ret
    80007d70:	0000006f          	j	80007d70 <uartputc_sync+0x40>

0000000080007d74 <uartstart>:
    80007d74:	ff010113          	addi	sp,sp,-16
    80007d78:	00813423          	sd	s0,8(sp)
    80007d7c:	01010413          	addi	s0,sp,16
    80007d80:	00004617          	auipc	a2,0x4
    80007d84:	f7860613          	addi	a2,a2,-136 # 8000bcf8 <uart_tx_r>
    80007d88:	00004517          	auipc	a0,0x4
    80007d8c:	f7850513          	addi	a0,a0,-136 # 8000bd00 <uart_tx_w>
    80007d90:	00063783          	ld	a5,0(a2)
    80007d94:	00053703          	ld	a4,0(a0)
    80007d98:	04f70263          	beq	a4,a5,80007ddc <uartstart+0x68>
    80007d9c:	100005b7          	lui	a1,0x10000
    80007da0:	00005817          	auipc	a6,0x5
    80007da4:	1c080813          	addi	a6,a6,448 # 8000cf60 <uart_tx_buf>
    80007da8:	01c0006f          	j	80007dc4 <uartstart+0x50>
    80007dac:	0006c703          	lbu	a4,0(a3)
    80007db0:	00f63023          	sd	a5,0(a2)
    80007db4:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007db8:	00063783          	ld	a5,0(a2)
    80007dbc:	00053703          	ld	a4,0(a0)
    80007dc0:	00f70e63          	beq	a4,a5,80007ddc <uartstart+0x68>
    80007dc4:	01f7f713          	andi	a4,a5,31
    80007dc8:	00e806b3          	add	a3,a6,a4
    80007dcc:	0055c703          	lbu	a4,5(a1)
    80007dd0:	00178793          	addi	a5,a5,1
    80007dd4:	02077713          	andi	a4,a4,32
    80007dd8:	fc071ae3          	bnez	a4,80007dac <uartstart+0x38>
    80007ddc:	00813403          	ld	s0,8(sp)
    80007de0:	01010113          	addi	sp,sp,16
    80007de4:	00008067          	ret

0000000080007de8 <uartgetc>:
    80007de8:	ff010113          	addi	sp,sp,-16
    80007dec:	00813423          	sd	s0,8(sp)
    80007df0:	01010413          	addi	s0,sp,16
    80007df4:	10000737          	lui	a4,0x10000
    80007df8:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    80007dfc:	0017f793          	andi	a5,a5,1
    80007e00:	00078c63          	beqz	a5,80007e18 <uartgetc+0x30>
    80007e04:	00074503          	lbu	a0,0(a4)
    80007e08:	0ff57513          	andi	a0,a0,255
    80007e0c:	00813403          	ld	s0,8(sp)
    80007e10:	01010113          	addi	sp,sp,16
    80007e14:	00008067          	ret
    80007e18:	fff00513          	li	a0,-1
    80007e1c:	ff1ff06f          	j	80007e0c <uartgetc+0x24>

0000000080007e20 <uartintr>:
    80007e20:	100007b7          	lui	a5,0x10000
    80007e24:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80007e28:	0017f793          	andi	a5,a5,1
    80007e2c:	0a078463          	beqz	a5,80007ed4 <uartintr+0xb4>
    80007e30:	fe010113          	addi	sp,sp,-32
    80007e34:	00813823          	sd	s0,16(sp)
    80007e38:	00913423          	sd	s1,8(sp)
    80007e3c:	00113c23          	sd	ra,24(sp)
    80007e40:	02010413          	addi	s0,sp,32
    80007e44:	100004b7          	lui	s1,0x10000
    80007e48:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    80007e4c:	0ff57513          	andi	a0,a0,255
    80007e50:	fffff097          	auipc	ra,0xfffff
    80007e54:	534080e7          	jalr	1332(ra) # 80007384 <consoleintr>
    80007e58:	0054c783          	lbu	a5,5(s1)
    80007e5c:	0017f793          	andi	a5,a5,1
    80007e60:	fe0794e3          	bnez	a5,80007e48 <uartintr+0x28>
    80007e64:	00004617          	auipc	a2,0x4
    80007e68:	e9460613          	addi	a2,a2,-364 # 8000bcf8 <uart_tx_r>
    80007e6c:	00004517          	auipc	a0,0x4
    80007e70:	e9450513          	addi	a0,a0,-364 # 8000bd00 <uart_tx_w>
    80007e74:	00063783          	ld	a5,0(a2)
    80007e78:	00053703          	ld	a4,0(a0)
    80007e7c:	04f70263          	beq	a4,a5,80007ec0 <uartintr+0xa0>
    80007e80:	100005b7          	lui	a1,0x10000
    80007e84:	00005817          	auipc	a6,0x5
    80007e88:	0dc80813          	addi	a6,a6,220 # 8000cf60 <uart_tx_buf>
    80007e8c:	01c0006f          	j	80007ea8 <uartintr+0x88>
    80007e90:	0006c703          	lbu	a4,0(a3)
    80007e94:	00f63023          	sd	a5,0(a2)
    80007e98:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007e9c:	00063783          	ld	a5,0(a2)
    80007ea0:	00053703          	ld	a4,0(a0)
    80007ea4:	00f70e63          	beq	a4,a5,80007ec0 <uartintr+0xa0>
    80007ea8:	01f7f713          	andi	a4,a5,31
    80007eac:	00e806b3          	add	a3,a6,a4
    80007eb0:	0055c703          	lbu	a4,5(a1)
    80007eb4:	00178793          	addi	a5,a5,1
    80007eb8:	02077713          	andi	a4,a4,32
    80007ebc:	fc071ae3          	bnez	a4,80007e90 <uartintr+0x70>
    80007ec0:	01813083          	ld	ra,24(sp)
    80007ec4:	01013403          	ld	s0,16(sp)
    80007ec8:	00813483          	ld	s1,8(sp)
    80007ecc:	02010113          	addi	sp,sp,32
    80007ed0:	00008067          	ret
    80007ed4:	00004617          	auipc	a2,0x4
    80007ed8:	e2460613          	addi	a2,a2,-476 # 8000bcf8 <uart_tx_r>
    80007edc:	00004517          	auipc	a0,0x4
    80007ee0:	e2450513          	addi	a0,a0,-476 # 8000bd00 <uart_tx_w>
    80007ee4:	00063783          	ld	a5,0(a2)
    80007ee8:	00053703          	ld	a4,0(a0)
    80007eec:	04f70263          	beq	a4,a5,80007f30 <uartintr+0x110>
    80007ef0:	100005b7          	lui	a1,0x10000
    80007ef4:	00005817          	auipc	a6,0x5
    80007ef8:	06c80813          	addi	a6,a6,108 # 8000cf60 <uart_tx_buf>
    80007efc:	01c0006f          	j	80007f18 <uartintr+0xf8>
    80007f00:	0006c703          	lbu	a4,0(a3)
    80007f04:	00f63023          	sd	a5,0(a2)
    80007f08:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007f0c:	00063783          	ld	a5,0(a2)
    80007f10:	00053703          	ld	a4,0(a0)
    80007f14:	02f70063          	beq	a4,a5,80007f34 <uartintr+0x114>
    80007f18:	01f7f713          	andi	a4,a5,31
    80007f1c:	00e806b3          	add	a3,a6,a4
    80007f20:	0055c703          	lbu	a4,5(a1)
    80007f24:	00178793          	addi	a5,a5,1
    80007f28:	02077713          	andi	a4,a4,32
    80007f2c:	fc071ae3          	bnez	a4,80007f00 <uartintr+0xe0>
    80007f30:	00008067          	ret
    80007f34:	00008067          	ret

0000000080007f38 <kinit>:
    80007f38:	fc010113          	addi	sp,sp,-64
    80007f3c:	02913423          	sd	s1,40(sp)
    80007f40:	fffff7b7          	lui	a5,0xfffff
    80007f44:	00006497          	auipc	s1,0x6
    80007f48:	03b48493          	addi	s1,s1,59 # 8000df7f <end+0xfff>
    80007f4c:	02813823          	sd	s0,48(sp)
    80007f50:	01313c23          	sd	s3,24(sp)
    80007f54:	00f4f4b3          	and	s1,s1,a5
    80007f58:	02113c23          	sd	ra,56(sp)
    80007f5c:	03213023          	sd	s2,32(sp)
    80007f60:	01413823          	sd	s4,16(sp)
    80007f64:	01513423          	sd	s5,8(sp)
    80007f68:	04010413          	addi	s0,sp,64
    80007f6c:	000017b7          	lui	a5,0x1
    80007f70:	01100993          	li	s3,17
    80007f74:	00f487b3          	add	a5,s1,a5
    80007f78:	01b99993          	slli	s3,s3,0x1b
    80007f7c:	06f9e063          	bltu	s3,a5,80007fdc <kinit+0xa4>
    80007f80:	00005a97          	auipc	s5,0x5
    80007f84:	000a8a93          	mv	s5,s5
    80007f88:	0754ec63          	bltu	s1,s5,80008000 <kinit+0xc8>
    80007f8c:	0734fa63          	bgeu	s1,s3,80008000 <kinit+0xc8>
    80007f90:	00088a37          	lui	s4,0x88
    80007f94:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80007f98:	00004917          	auipc	s2,0x4
    80007f9c:	d7090913          	addi	s2,s2,-656 # 8000bd08 <kmem>
    80007fa0:	00ca1a13          	slli	s4,s4,0xc
    80007fa4:	0140006f          	j	80007fb8 <kinit+0x80>
    80007fa8:	000017b7          	lui	a5,0x1
    80007fac:	00f484b3          	add	s1,s1,a5
    80007fb0:	0554e863          	bltu	s1,s5,80008000 <kinit+0xc8>
    80007fb4:	0534f663          	bgeu	s1,s3,80008000 <kinit+0xc8>
    80007fb8:	00001637          	lui	a2,0x1
    80007fbc:	00100593          	li	a1,1
    80007fc0:	00048513          	mv	a0,s1
    80007fc4:	00000097          	auipc	ra,0x0
    80007fc8:	5e4080e7          	jalr	1508(ra) # 800085a8 <__memset>
    80007fcc:	00093783          	ld	a5,0(s2)
    80007fd0:	00f4b023          	sd	a5,0(s1)
    80007fd4:	00993023          	sd	s1,0(s2)
    80007fd8:	fd4498e3          	bne	s1,s4,80007fa8 <kinit+0x70>
    80007fdc:	03813083          	ld	ra,56(sp)
    80007fe0:	03013403          	ld	s0,48(sp)
    80007fe4:	02813483          	ld	s1,40(sp)
    80007fe8:	02013903          	ld	s2,32(sp)
    80007fec:	01813983          	ld	s3,24(sp)
    80007ff0:	01013a03          	ld	s4,16(sp)
    80007ff4:	00813a83          	ld	s5,8(sp)
    80007ff8:	04010113          	addi	sp,sp,64
    80007ffc:	00008067          	ret
    80008000:	00002517          	auipc	a0,0x2
    80008004:	ba050513          	addi	a0,a0,-1120 # 80009ba0 <digits+0x18>
    80008008:	fffff097          	auipc	ra,0xfffff
    8000800c:	4b4080e7          	jalr	1204(ra) # 800074bc <panic>

0000000080008010 <freerange>:
    80008010:	fc010113          	addi	sp,sp,-64
    80008014:	000017b7          	lui	a5,0x1
    80008018:	02913423          	sd	s1,40(sp)
    8000801c:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80008020:	009504b3          	add	s1,a0,s1
    80008024:	fffff537          	lui	a0,0xfffff
    80008028:	02813823          	sd	s0,48(sp)
    8000802c:	02113c23          	sd	ra,56(sp)
    80008030:	03213023          	sd	s2,32(sp)
    80008034:	01313c23          	sd	s3,24(sp)
    80008038:	01413823          	sd	s4,16(sp)
    8000803c:	01513423          	sd	s5,8(sp)
    80008040:	01613023          	sd	s6,0(sp)
    80008044:	04010413          	addi	s0,sp,64
    80008048:	00a4f4b3          	and	s1,s1,a0
    8000804c:	00f487b3          	add	a5,s1,a5
    80008050:	06f5e463          	bltu	a1,a5,800080b8 <freerange+0xa8>
    80008054:	00005a97          	auipc	s5,0x5
    80008058:	f2ca8a93          	addi	s5,s5,-212 # 8000cf80 <end>
    8000805c:	0954e263          	bltu	s1,s5,800080e0 <freerange+0xd0>
    80008060:	01100993          	li	s3,17
    80008064:	01b99993          	slli	s3,s3,0x1b
    80008068:	0734fc63          	bgeu	s1,s3,800080e0 <freerange+0xd0>
    8000806c:	00058a13          	mv	s4,a1
    80008070:	00004917          	auipc	s2,0x4
    80008074:	c9890913          	addi	s2,s2,-872 # 8000bd08 <kmem>
    80008078:	00002b37          	lui	s6,0x2
    8000807c:	0140006f          	j	80008090 <freerange+0x80>
    80008080:	000017b7          	lui	a5,0x1
    80008084:	00f484b3          	add	s1,s1,a5
    80008088:	0554ec63          	bltu	s1,s5,800080e0 <freerange+0xd0>
    8000808c:	0534fa63          	bgeu	s1,s3,800080e0 <freerange+0xd0>
    80008090:	00001637          	lui	a2,0x1
    80008094:	00100593          	li	a1,1
    80008098:	00048513          	mv	a0,s1
    8000809c:	00000097          	auipc	ra,0x0
    800080a0:	50c080e7          	jalr	1292(ra) # 800085a8 <__memset>
    800080a4:	00093703          	ld	a4,0(s2)
    800080a8:	016487b3          	add	a5,s1,s6
    800080ac:	00e4b023          	sd	a4,0(s1)
    800080b0:	00993023          	sd	s1,0(s2)
    800080b4:	fcfa76e3          	bgeu	s4,a5,80008080 <freerange+0x70>
    800080b8:	03813083          	ld	ra,56(sp)
    800080bc:	03013403          	ld	s0,48(sp)
    800080c0:	02813483          	ld	s1,40(sp)
    800080c4:	02013903          	ld	s2,32(sp)
    800080c8:	01813983          	ld	s3,24(sp)
    800080cc:	01013a03          	ld	s4,16(sp)
    800080d0:	00813a83          	ld	s5,8(sp)
    800080d4:	00013b03          	ld	s6,0(sp)
    800080d8:	04010113          	addi	sp,sp,64
    800080dc:	00008067          	ret
    800080e0:	00002517          	auipc	a0,0x2
    800080e4:	ac050513          	addi	a0,a0,-1344 # 80009ba0 <digits+0x18>
    800080e8:	fffff097          	auipc	ra,0xfffff
    800080ec:	3d4080e7          	jalr	980(ra) # 800074bc <panic>

00000000800080f0 <kfree>:
    800080f0:	fe010113          	addi	sp,sp,-32
    800080f4:	00813823          	sd	s0,16(sp)
    800080f8:	00113c23          	sd	ra,24(sp)
    800080fc:	00913423          	sd	s1,8(sp)
    80008100:	02010413          	addi	s0,sp,32
    80008104:	03451793          	slli	a5,a0,0x34
    80008108:	04079c63          	bnez	a5,80008160 <kfree+0x70>
    8000810c:	00005797          	auipc	a5,0x5
    80008110:	e7478793          	addi	a5,a5,-396 # 8000cf80 <end>
    80008114:	00050493          	mv	s1,a0
    80008118:	04f56463          	bltu	a0,a5,80008160 <kfree+0x70>
    8000811c:	01100793          	li	a5,17
    80008120:	01b79793          	slli	a5,a5,0x1b
    80008124:	02f57e63          	bgeu	a0,a5,80008160 <kfree+0x70>
    80008128:	00001637          	lui	a2,0x1
    8000812c:	00100593          	li	a1,1
    80008130:	00000097          	auipc	ra,0x0
    80008134:	478080e7          	jalr	1144(ra) # 800085a8 <__memset>
    80008138:	00004797          	auipc	a5,0x4
    8000813c:	bd078793          	addi	a5,a5,-1072 # 8000bd08 <kmem>
    80008140:	0007b703          	ld	a4,0(a5)
    80008144:	01813083          	ld	ra,24(sp)
    80008148:	01013403          	ld	s0,16(sp)
    8000814c:	00e4b023          	sd	a4,0(s1)
    80008150:	0097b023          	sd	s1,0(a5)
    80008154:	00813483          	ld	s1,8(sp)
    80008158:	02010113          	addi	sp,sp,32
    8000815c:	00008067          	ret
    80008160:	00002517          	auipc	a0,0x2
    80008164:	a4050513          	addi	a0,a0,-1472 # 80009ba0 <digits+0x18>
    80008168:	fffff097          	auipc	ra,0xfffff
    8000816c:	354080e7          	jalr	852(ra) # 800074bc <panic>

0000000080008170 <kalloc>:
    80008170:	fe010113          	addi	sp,sp,-32
    80008174:	00813823          	sd	s0,16(sp)
    80008178:	00913423          	sd	s1,8(sp)
    8000817c:	00113c23          	sd	ra,24(sp)
    80008180:	02010413          	addi	s0,sp,32
    80008184:	00004797          	auipc	a5,0x4
    80008188:	b8478793          	addi	a5,a5,-1148 # 8000bd08 <kmem>
    8000818c:	0007b483          	ld	s1,0(a5)
    80008190:	02048063          	beqz	s1,800081b0 <kalloc+0x40>
    80008194:	0004b703          	ld	a4,0(s1)
    80008198:	00001637          	lui	a2,0x1
    8000819c:	00500593          	li	a1,5
    800081a0:	00048513          	mv	a0,s1
    800081a4:	00e7b023          	sd	a4,0(a5)
    800081a8:	00000097          	auipc	ra,0x0
    800081ac:	400080e7          	jalr	1024(ra) # 800085a8 <__memset>
    800081b0:	01813083          	ld	ra,24(sp)
    800081b4:	01013403          	ld	s0,16(sp)
    800081b8:	00048513          	mv	a0,s1
    800081bc:	00813483          	ld	s1,8(sp)
    800081c0:	02010113          	addi	sp,sp,32
    800081c4:	00008067          	ret

00000000800081c8 <initlock>:
    800081c8:	ff010113          	addi	sp,sp,-16
    800081cc:	00813423          	sd	s0,8(sp)
    800081d0:	01010413          	addi	s0,sp,16
    800081d4:	00813403          	ld	s0,8(sp)
    800081d8:	00b53423          	sd	a1,8(a0)
    800081dc:	00052023          	sw	zero,0(a0)
    800081e0:	00053823          	sd	zero,16(a0)
    800081e4:	01010113          	addi	sp,sp,16
    800081e8:	00008067          	ret

00000000800081ec <acquire>:
    800081ec:	fe010113          	addi	sp,sp,-32
    800081f0:	00813823          	sd	s0,16(sp)
    800081f4:	00913423          	sd	s1,8(sp)
    800081f8:	00113c23          	sd	ra,24(sp)
    800081fc:	01213023          	sd	s2,0(sp)
    80008200:	02010413          	addi	s0,sp,32
    80008204:	00050493          	mv	s1,a0
    80008208:	10002973          	csrr	s2,sstatus
    8000820c:	100027f3          	csrr	a5,sstatus
    80008210:	ffd7f793          	andi	a5,a5,-3
    80008214:	10079073          	csrw	sstatus,a5
    80008218:	fffff097          	auipc	ra,0xfffff
    8000821c:	8ec080e7          	jalr	-1812(ra) # 80006b04 <mycpu>
    80008220:	07852783          	lw	a5,120(a0)
    80008224:	06078e63          	beqz	a5,800082a0 <acquire+0xb4>
    80008228:	fffff097          	auipc	ra,0xfffff
    8000822c:	8dc080e7          	jalr	-1828(ra) # 80006b04 <mycpu>
    80008230:	07852783          	lw	a5,120(a0)
    80008234:	0004a703          	lw	a4,0(s1)
    80008238:	0017879b          	addiw	a5,a5,1
    8000823c:	06f52c23          	sw	a5,120(a0)
    80008240:	04071063          	bnez	a4,80008280 <acquire+0x94>
    80008244:	00100713          	li	a4,1
    80008248:	00070793          	mv	a5,a4
    8000824c:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80008250:	0007879b          	sext.w	a5,a5
    80008254:	fe079ae3          	bnez	a5,80008248 <acquire+0x5c>
    80008258:	0ff0000f          	fence
    8000825c:	fffff097          	auipc	ra,0xfffff
    80008260:	8a8080e7          	jalr	-1880(ra) # 80006b04 <mycpu>
    80008264:	01813083          	ld	ra,24(sp)
    80008268:	01013403          	ld	s0,16(sp)
    8000826c:	00a4b823          	sd	a0,16(s1)
    80008270:	00013903          	ld	s2,0(sp)
    80008274:	00813483          	ld	s1,8(sp)
    80008278:	02010113          	addi	sp,sp,32
    8000827c:	00008067          	ret
    80008280:	0104b903          	ld	s2,16(s1)
    80008284:	fffff097          	auipc	ra,0xfffff
    80008288:	880080e7          	jalr	-1920(ra) # 80006b04 <mycpu>
    8000828c:	faa91ce3          	bne	s2,a0,80008244 <acquire+0x58>
    80008290:	00002517          	auipc	a0,0x2
    80008294:	91850513          	addi	a0,a0,-1768 # 80009ba8 <digits+0x20>
    80008298:	fffff097          	auipc	ra,0xfffff
    8000829c:	224080e7          	jalr	548(ra) # 800074bc <panic>
    800082a0:	00195913          	srli	s2,s2,0x1
    800082a4:	fffff097          	auipc	ra,0xfffff
    800082a8:	860080e7          	jalr	-1952(ra) # 80006b04 <mycpu>
    800082ac:	00197913          	andi	s2,s2,1
    800082b0:	07252e23          	sw	s2,124(a0)
    800082b4:	f75ff06f          	j	80008228 <acquire+0x3c>

00000000800082b8 <release>:
    800082b8:	fe010113          	addi	sp,sp,-32
    800082bc:	00813823          	sd	s0,16(sp)
    800082c0:	00113c23          	sd	ra,24(sp)
    800082c4:	00913423          	sd	s1,8(sp)
    800082c8:	01213023          	sd	s2,0(sp)
    800082cc:	02010413          	addi	s0,sp,32
    800082d0:	00052783          	lw	a5,0(a0)
    800082d4:	00079a63          	bnez	a5,800082e8 <release+0x30>
    800082d8:	00002517          	auipc	a0,0x2
    800082dc:	8d850513          	addi	a0,a0,-1832 # 80009bb0 <digits+0x28>
    800082e0:	fffff097          	auipc	ra,0xfffff
    800082e4:	1dc080e7          	jalr	476(ra) # 800074bc <panic>
    800082e8:	01053903          	ld	s2,16(a0)
    800082ec:	00050493          	mv	s1,a0
    800082f0:	fffff097          	auipc	ra,0xfffff
    800082f4:	814080e7          	jalr	-2028(ra) # 80006b04 <mycpu>
    800082f8:	fea910e3          	bne	s2,a0,800082d8 <release+0x20>
    800082fc:	0004b823          	sd	zero,16(s1)
    80008300:	0ff0000f          	fence
    80008304:	0f50000f          	fence	iorw,ow
    80008308:	0804a02f          	amoswap.w	zero,zero,(s1)
    8000830c:	ffffe097          	auipc	ra,0xffffe
    80008310:	7f8080e7          	jalr	2040(ra) # 80006b04 <mycpu>
    80008314:	100027f3          	csrr	a5,sstatus
    80008318:	0027f793          	andi	a5,a5,2
    8000831c:	04079a63          	bnez	a5,80008370 <release+0xb8>
    80008320:	07852783          	lw	a5,120(a0)
    80008324:	02f05e63          	blez	a5,80008360 <release+0xa8>
    80008328:	fff7871b          	addiw	a4,a5,-1
    8000832c:	06e52c23          	sw	a4,120(a0)
    80008330:	00071c63          	bnez	a4,80008348 <release+0x90>
    80008334:	07c52783          	lw	a5,124(a0)
    80008338:	00078863          	beqz	a5,80008348 <release+0x90>
    8000833c:	100027f3          	csrr	a5,sstatus
    80008340:	0027e793          	ori	a5,a5,2
    80008344:	10079073          	csrw	sstatus,a5
    80008348:	01813083          	ld	ra,24(sp)
    8000834c:	01013403          	ld	s0,16(sp)
    80008350:	00813483          	ld	s1,8(sp)
    80008354:	00013903          	ld	s2,0(sp)
    80008358:	02010113          	addi	sp,sp,32
    8000835c:	00008067          	ret
    80008360:	00002517          	auipc	a0,0x2
    80008364:	87050513          	addi	a0,a0,-1936 # 80009bd0 <digits+0x48>
    80008368:	fffff097          	auipc	ra,0xfffff
    8000836c:	154080e7          	jalr	340(ra) # 800074bc <panic>
    80008370:	00002517          	auipc	a0,0x2
    80008374:	84850513          	addi	a0,a0,-1976 # 80009bb8 <digits+0x30>
    80008378:	fffff097          	auipc	ra,0xfffff
    8000837c:	144080e7          	jalr	324(ra) # 800074bc <panic>

0000000080008380 <holding>:
    80008380:	00052783          	lw	a5,0(a0)
    80008384:	00079663          	bnez	a5,80008390 <holding+0x10>
    80008388:	00000513          	li	a0,0
    8000838c:	00008067          	ret
    80008390:	fe010113          	addi	sp,sp,-32
    80008394:	00813823          	sd	s0,16(sp)
    80008398:	00913423          	sd	s1,8(sp)
    8000839c:	00113c23          	sd	ra,24(sp)
    800083a0:	02010413          	addi	s0,sp,32
    800083a4:	01053483          	ld	s1,16(a0)
    800083a8:	ffffe097          	auipc	ra,0xffffe
    800083ac:	75c080e7          	jalr	1884(ra) # 80006b04 <mycpu>
    800083b0:	01813083          	ld	ra,24(sp)
    800083b4:	01013403          	ld	s0,16(sp)
    800083b8:	40a48533          	sub	a0,s1,a0
    800083bc:	00153513          	seqz	a0,a0
    800083c0:	00813483          	ld	s1,8(sp)
    800083c4:	02010113          	addi	sp,sp,32
    800083c8:	00008067          	ret

00000000800083cc <push_off>:
    800083cc:	fe010113          	addi	sp,sp,-32
    800083d0:	00813823          	sd	s0,16(sp)
    800083d4:	00113c23          	sd	ra,24(sp)
    800083d8:	00913423          	sd	s1,8(sp)
    800083dc:	02010413          	addi	s0,sp,32
    800083e0:	100024f3          	csrr	s1,sstatus
    800083e4:	100027f3          	csrr	a5,sstatus
    800083e8:	ffd7f793          	andi	a5,a5,-3
    800083ec:	10079073          	csrw	sstatus,a5
    800083f0:	ffffe097          	auipc	ra,0xffffe
    800083f4:	714080e7          	jalr	1812(ra) # 80006b04 <mycpu>
    800083f8:	07852783          	lw	a5,120(a0)
    800083fc:	02078663          	beqz	a5,80008428 <push_off+0x5c>
    80008400:	ffffe097          	auipc	ra,0xffffe
    80008404:	704080e7          	jalr	1796(ra) # 80006b04 <mycpu>
    80008408:	07852783          	lw	a5,120(a0)
    8000840c:	01813083          	ld	ra,24(sp)
    80008410:	01013403          	ld	s0,16(sp)
    80008414:	0017879b          	addiw	a5,a5,1
    80008418:	06f52c23          	sw	a5,120(a0)
    8000841c:	00813483          	ld	s1,8(sp)
    80008420:	02010113          	addi	sp,sp,32
    80008424:	00008067          	ret
    80008428:	0014d493          	srli	s1,s1,0x1
    8000842c:	ffffe097          	auipc	ra,0xffffe
    80008430:	6d8080e7          	jalr	1752(ra) # 80006b04 <mycpu>
    80008434:	0014f493          	andi	s1,s1,1
    80008438:	06952e23          	sw	s1,124(a0)
    8000843c:	fc5ff06f          	j	80008400 <push_off+0x34>

0000000080008440 <pop_off>:
    80008440:	ff010113          	addi	sp,sp,-16
    80008444:	00813023          	sd	s0,0(sp)
    80008448:	00113423          	sd	ra,8(sp)
    8000844c:	01010413          	addi	s0,sp,16
    80008450:	ffffe097          	auipc	ra,0xffffe
    80008454:	6b4080e7          	jalr	1716(ra) # 80006b04 <mycpu>
    80008458:	100027f3          	csrr	a5,sstatus
    8000845c:	0027f793          	andi	a5,a5,2
    80008460:	04079663          	bnez	a5,800084ac <pop_off+0x6c>
    80008464:	07852783          	lw	a5,120(a0)
    80008468:	02f05a63          	blez	a5,8000849c <pop_off+0x5c>
    8000846c:	fff7871b          	addiw	a4,a5,-1
    80008470:	06e52c23          	sw	a4,120(a0)
    80008474:	00071c63          	bnez	a4,8000848c <pop_off+0x4c>
    80008478:	07c52783          	lw	a5,124(a0)
    8000847c:	00078863          	beqz	a5,8000848c <pop_off+0x4c>
    80008480:	100027f3          	csrr	a5,sstatus
    80008484:	0027e793          	ori	a5,a5,2
    80008488:	10079073          	csrw	sstatus,a5
    8000848c:	00813083          	ld	ra,8(sp)
    80008490:	00013403          	ld	s0,0(sp)
    80008494:	01010113          	addi	sp,sp,16
    80008498:	00008067          	ret
    8000849c:	00001517          	auipc	a0,0x1
    800084a0:	73450513          	addi	a0,a0,1844 # 80009bd0 <digits+0x48>
    800084a4:	fffff097          	auipc	ra,0xfffff
    800084a8:	018080e7          	jalr	24(ra) # 800074bc <panic>
    800084ac:	00001517          	auipc	a0,0x1
    800084b0:	70c50513          	addi	a0,a0,1804 # 80009bb8 <digits+0x30>
    800084b4:	fffff097          	auipc	ra,0xfffff
    800084b8:	008080e7          	jalr	8(ra) # 800074bc <panic>

00000000800084bc <push_on>:
    800084bc:	fe010113          	addi	sp,sp,-32
    800084c0:	00813823          	sd	s0,16(sp)
    800084c4:	00113c23          	sd	ra,24(sp)
    800084c8:	00913423          	sd	s1,8(sp)
    800084cc:	02010413          	addi	s0,sp,32
    800084d0:	100024f3          	csrr	s1,sstatus
    800084d4:	100027f3          	csrr	a5,sstatus
    800084d8:	0027e793          	ori	a5,a5,2
    800084dc:	10079073          	csrw	sstatus,a5
    800084e0:	ffffe097          	auipc	ra,0xffffe
    800084e4:	624080e7          	jalr	1572(ra) # 80006b04 <mycpu>
    800084e8:	07852783          	lw	a5,120(a0)
    800084ec:	02078663          	beqz	a5,80008518 <push_on+0x5c>
    800084f0:	ffffe097          	auipc	ra,0xffffe
    800084f4:	614080e7          	jalr	1556(ra) # 80006b04 <mycpu>
    800084f8:	07852783          	lw	a5,120(a0)
    800084fc:	01813083          	ld	ra,24(sp)
    80008500:	01013403          	ld	s0,16(sp)
    80008504:	0017879b          	addiw	a5,a5,1
    80008508:	06f52c23          	sw	a5,120(a0)
    8000850c:	00813483          	ld	s1,8(sp)
    80008510:	02010113          	addi	sp,sp,32
    80008514:	00008067          	ret
    80008518:	0014d493          	srli	s1,s1,0x1
    8000851c:	ffffe097          	auipc	ra,0xffffe
    80008520:	5e8080e7          	jalr	1512(ra) # 80006b04 <mycpu>
    80008524:	0014f493          	andi	s1,s1,1
    80008528:	06952e23          	sw	s1,124(a0)
    8000852c:	fc5ff06f          	j	800084f0 <push_on+0x34>

0000000080008530 <pop_on>:
    80008530:	ff010113          	addi	sp,sp,-16
    80008534:	00813023          	sd	s0,0(sp)
    80008538:	00113423          	sd	ra,8(sp)
    8000853c:	01010413          	addi	s0,sp,16
    80008540:	ffffe097          	auipc	ra,0xffffe
    80008544:	5c4080e7          	jalr	1476(ra) # 80006b04 <mycpu>
    80008548:	100027f3          	csrr	a5,sstatus
    8000854c:	0027f793          	andi	a5,a5,2
    80008550:	04078463          	beqz	a5,80008598 <pop_on+0x68>
    80008554:	07852783          	lw	a5,120(a0)
    80008558:	02f05863          	blez	a5,80008588 <pop_on+0x58>
    8000855c:	fff7879b          	addiw	a5,a5,-1
    80008560:	06f52c23          	sw	a5,120(a0)
    80008564:	07853783          	ld	a5,120(a0)
    80008568:	00079863          	bnez	a5,80008578 <pop_on+0x48>
    8000856c:	100027f3          	csrr	a5,sstatus
    80008570:	ffd7f793          	andi	a5,a5,-3
    80008574:	10079073          	csrw	sstatus,a5
    80008578:	00813083          	ld	ra,8(sp)
    8000857c:	00013403          	ld	s0,0(sp)
    80008580:	01010113          	addi	sp,sp,16
    80008584:	00008067          	ret
    80008588:	00001517          	auipc	a0,0x1
    8000858c:	67050513          	addi	a0,a0,1648 # 80009bf8 <digits+0x70>
    80008590:	fffff097          	auipc	ra,0xfffff
    80008594:	f2c080e7          	jalr	-212(ra) # 800074bc <panic>
    80008598:	00001517          	auipc	a0,0x1
    8000859c:	64050513          	addi	a0,a0,1600 # 80009bd8 <digits+0x50>
    800085a0:	fffff097          	auipc	ra,0xfffff
    800085a4:	f1c080e7          	jalr	-228(ra) # 800074bc <panic>

00000000800085a8 <__memset>:
    800085a8:	ff010113          	addi	sp,sp,-16
    800085ac:	00813423          	sd	s0,8(sp)
    800085b0:	01010413          	addi	s0,sp,16
    800085b4:	1a060e63          	beqz	a2,80008770 <__memset+0x1c8>
    800085b8:	40a007b3          	neg	a5,a0
    800085bc:	0077f793          	andi	a5,a5,7
    800085c0:	00778693          	addi	a3,a5,7
    800085c4:	00b00813          	li	a6,11
    800085c8:	0ff5f593          	andi	a1,a1,255
    800085cc:	fff6071b          	addiw	a4,a2,-1
    800085d0:	1b06e663          	bltu	a3,a6,8000877c <__memset+0x1d4>
    800085d4:	1cd76463          	bltu	a4,a3,8000879c <__memset+0x1f4>
    800085d8:	1a078e63          	beqz	a5,80008794 <__memset+0x1ec>
    800085dc:	00b50023          	sb	a1,0(a0)
    800085e0:	00100713          	li	a4,1
    800085e4:	1ae78463          	beq	a5,a4,8000878c <__memset+0x1e4>
    800085e8:	00b500a3          	sb	a1,1(a0)
    800085ec:	00200713          	li	a4,2
    800085f0:	1ae78a63          	beq	a5,a4,800087a4 <__memset+0x1fc>
    800085f4:	00b50123          	sb	a1,2(a0)
    800085f8:	00300713          	li	a4,3
    800085fc:	18e78463          	beq	a5,a4,80008784 <__memset+0x1dc>
    80008600:	00b501a3          	sb	a1,3(a0)
    80008604:	00400713          	li	a4,4
    80008608:	1ae78263          	beq	a5,a4,800087ac <__memset+0x204>
    8000860c:	00b50223          	sb	a1,4(a0)
    80008610:	00500713          	li	a4,5
    80008614:	1ae78063          	beq	a5,a4,800087b4 <__memset+0x20c>
    80008618:	00b502a3          	sb	a1,5(a0)
    8000861c:	00700713          	li	a4,7
    80008620:	18e79e63          	bne	a5,a4,800087bc <__memset+0x214>
    80008624:	00b50323          	sb	a1,6(a0)
    80008628:	00700e93          	li	t4,7
    8000862c:	00859713          	slli	a4,a1,0x8
    80008630:	00e5e733          	or	a4,a1,a4
    80008634:	01059e13          	slli	t3,a1,0x10
    80008638:	01c76e33          	or	t3,a4,t3
    8000863c:	01859313          	slli	t1,a1,0x18
    80008640:	006e6333          	or	t1,t3,t1
    80008644:	02059893          	slli	a7,a1,0x20
    80008648:	40f60e3b          	subw	t3,a2,a5
    8000864c:	011368b3          	or	a7,t1,a7
    80008650:	02859813          	slli	a6,a1,0x28
    80008654:	0108e833          	or	a6,a7,a6
    80008658:	03059693          	slli	a3,a1,0x30
    8000865c:	003e589b          	srliw	a7,t3,0x3
    80008660:	00d866b3          	or	a3,a6,a3
    80008664:	03859713          	slli	a4,a1,0x38
    80008668:	00389813          	slli	a6,a7,0x3
    8000866c:	00f507b3          	add	a5,a0,a5
    80008670:	00e6e733          	or	a4,a3,a4
    80008674:	000e089b          	sext.w	a7,t3
    80008678:	00f806b3          	add	a3,a6,a5
    8000867c:	00e7b023          	sd	a4,0(a5)
    80008680:	00878793          	addi	a5,a5,8
    80008684:	fed79ce3          	bne	a5,a3,8000867c <__memset+0xd4>
    80008688:	ff8e7793          	andi	a5,t3,-8
    8000868c:	0007871b          	sext.w	a4,a5
    80008690:	01d787bb          	addw	a5,a5,t4
    80008694:	0ce88e63          	beq	a7,a4,80008770 <__memset+0x1c8>
    80008698:	00f50733          	add	a4,a0,a5
    8000869c:	00b70023          	sb	a1,0(a4)
    800086a0:	0017871b          	addiw	a4,a5,1
    800086a4:	0cc77663          	bgeu	a4,a2,80008770 <__memset+0x1c8>
    800086a8:	00e50733          	add	a4,a0,a4
    800086ac:	00b70023          	sb	a1,0(a4)
    800086b0:	0027871b          	addiw	a4,a5,2
    800086b4:	0ac77e63          	bgeu	a4,a2,80008770 <__memset+0x1c8>
    800086b8:	00e50733          	add	a4,a0,a4
    800086bc:	00b70023          	sb	a1,0(a4)
    800086c0:	0037871b          	addiw	a4,a5,3
    800086c4:	0ac77663          	bgeu	a4,a2,80008770 <__memset+0x1c8>
    800086c8:	00e50733          	add	a4,a0,a4
    800086cc:	00b70023          	sb	a1,0(a4)
    800086d0:	0047871b          	addiw	a4,a5,4
    800086d4:	08c77e63          	bgeu	a4,a2,80008770 <__memset+0x1c8>
    800086d8:	00e50733          	add	a4,a0,a4
    800086dc:	00b70023          	sb	a1,0(a4)
    800086e0:	0057871b          	addiw	a4,a5,5
    800086e4:	08c77663          	bgeu	a4,a2,80008770 <__memset+0x1c8>
    800086e8:	00e50733          	add	a4,a0,a4
    800086ec:	00b70023          	sb	a1,0(a4)
    800086f0:	0067871b          	addiw	a4,a5,6
    800086f4:	06c77e63          	bgeu	a4,a2,80008770 <__memset+0x1c8>
    800086f8:	00e50733          	add	a4,a0,a4
    800086fc:	00b70023          	sb	a1,0(a4)
    80008700:	0077871b          	addiw	a4,a5,7
    80008704:	06c77663          	bgeu	a4,a2,80008770 <__memset+0x1c8>
    80008708:	00e50733          	add	a4,a0,a4
    8000870c:	00b70023          	sb	a1,0(a4)
    80008710:	0087871b          	addiw	a4,a5,8
    80008714:	04c77e63          	bgeu	a4,a2,80008770 <__memset+0x1c8>
    80008718:	00e50733          	add	a4,a0,a4
    8000871c:	00b70023          	sb	a1,0(a4)
    80008720:	0097871b          	addiw	a4,a5,9
    80008724:	04c77663          	bgeu	a4,a2,80008770 <__memset+0x1c8>
    80008728:	00e50733          	add	a4,a0,a4
    8000872c:	00b70023          	sb	a1,0(a4)
    80008730:	00a7871b          	addiw	a4,a5,10
    80008734:	02c77e63          	bgeu	a4,a2,80008770 <__memset+0x1c8>
    80008738:	00e50733          	add	a4,a0,a4
    8000873c:	00b70023          	sb	a1,0(a4)
    80008740:	00b7871b          	addiw	a4,a5,11
    80008744:	02c77663          	bgeu	a4,a2,80008770 <__memset+0x1c8>
    80008748:	00e50733          	add	a4,a0,a4
    8000874c:	00b70023          	sb	a1,0(a4)
    80008750:	00c7871b          	addiw	a4,a5,12
    80008754:	00c77e63          	bgeu	a4,a2,80008770 <__memset+0x1c8>
    80008758:	00e50733          	add	a4,a0,a4
    8000875c:	00b70023          	sb	a1,0(a4)
    80008760:	00d7879b          	addiw	a5,a5,13
    80008764:	00c7f663          	bgeu	a5,a2,80008770 <__memset+0x1c8>
    80008768:	00f507b3          	add	a5,a0,a5
    8000876c:	00b78023          	sb	a1,0(a5)
    80008770:	00813403          	ld	s0,8(sp)
    80008774:	01010113          	addi	sp,sp,16
    80008778:	00008067          	ret
    8000877c:	00b00693          	li	a3,11
    80008780:	e55ff06f          	j	800085d4 <__memset+0x2c>
    80008784:	00300e93          	li	t4,3
    80008788:	ea5ff06f          	j	8000862c <__memset+0x84>
    8000878c:	00100e93          	li	t4,1
    80008790:	e9dff06f          	j	8000862c <__memset+0x84>
    80008794:	00000e93          	li	t4,0
    80008798:	e95ff06f          	j	8000862c <__memset+0x84>
    8000879c:	00000793          	li	a5,0
    800087a0:	ef9ff06f          	j	80008698 <__memset+0xf0>
    800087a4:	00200e93          	li	t4,2
    800087a8:	e85ff06f          	j	8000862c <__memset+0x84>
    800087ac:	00400e93          	li	t4,4
    800087b0:	e7dff06f          	j	8000862c <__memset+0x84>
    800087b4:	00500e93          	li	t4,5
    800087b8:	e75ff06f          	j	8000862c <__memset+0x84>
    800087bc:	00600e93          	li	t4,6
    800087c0:	e6dff06f          	j	8000862c <__memset+0x84>

00000000800087c4 <__memmove>:
    800087c4:	ff010113          	addi	sp,sp,-16
    800087c8:	00813423          	sd	s0,8(sp)
    800087cc:	01010413          	addi	s0,sp,16
    800087d0:	0e060863          	beqz	a2,800088c0 <__memmove+0xfc>
    800087d4:	fff6069b          	addiw	a3,a2,-1
    800087d8:	0006881b          	sext.w	a6,a3
    800087dc:	0ea5e863          	bltu	a1,a0,800088cc <__memmove+0x108>
    800087e0:	00758713          	addi	a4,a1,7
    800087e4:	00a5e7b3          	or	a5,a1,a0
    800087e8:	40a70733          	sub	a4,a4,a0
    800087ec:	0077f793          	andi	a5,a5,7
    800087f0:	00f73713          	sltiu	a4,a4,15
    800087f4:	00174713          	xori	a4,a4,1
    800087f8:	0017b793          	seqz	a5,a5
    800087fc:	00e7f7b3          	and	a5,a5,a4
    80008800:	10078863          	beqz	a5,80008910 <__memmove+0x14c>
    80008804:	00900793          	li	a5,9
    80008808:	1107f463          	bgeu	a5,a6,80008910 <__memmove+0x14c>
    8000880c:	0036581b          	srliw	a6,a2,0x3
    80008810:	fff8081b          	addiw	a6,a6,-1
    80008814:	02081813          	slli	a6,a6,0x20
    80008818:	01d85893          	srli	a7,a6,0x1d
    8000881c:	00858813          	addi	a6,a1,8
    80008820:	00058793          	mv	a5,a1
    80008824:	00050713          	mv	a4,a0
    80008828:	01088833          	add	a6,a7,a6
    8000882c:	0007b883          	ld	a7,0(a5)
    80008830:	00878793          	addi	a5,a5,8
    80008834:	00870713          	addi	a4,a4,8
    80008838:	ff173c23          	sd	a7,-8(a4)
    8000883c:	ff0798e3          	bne	a5,a6,8000882c <__memmove+0x68>
    80008840:	ff867713          	andi	a4,a2,-8
    80008844:	02071793          	slli	a5,a4,0x20
    80008848:	0207d793          	srli	a5,a5,0x20
    8000884c:	00f585b3          	add	a1,a1,a5
    80008850:	40e686bb          	subw	a3,a3,a4
    80008854:	00f507b3          	add	a5,a0,a5
    80008858:	06e60463          	beq	a2,a4,800088c0 <__memmove+0xfc>
    8000885c:	0005c703          	lbu	a4,0(a1)
    80008860:	00e78023          	sb	a4,0(a5)
    80008864:	04068e63          	beqz	a3,800088c0 <__memmove+0xfc>
    80008868:	0015c603          	lbu	a2,1(a1)
    8000886c:	00100713          	li	a4,1
    80008870:	00c780a3          	sb	a2,1(a5)
    80008874:	04e68663          	beq	a3,a4,800088c0 <__memmove+0xfc>
    80008878:	0025c603          	lbu	a2,2(a1)
    8000887c:	00200713          	li	a4,2
    80008880:	00c78123          	sb	a2,2(a5)
    80008884:	02e68e63          	beq	a3,a4,800088c0 <__memmove+0xfc>
    80008888:	0035c603          	lbu	a2,3(a1)
    8000888c:	00300713          	li	a4,3
    80008890:	00c781a3          	sb	a2,3(a5)
    80008894:	02e68663          	beq	a3,a4,800088c0 <__memmove+0xfc>
    80008898:	0045c603          	lbu	a2,4(a1)
    8000889c:	00400713          	li	a4,4
    800088a0:	00c78223          	sb	a2,4(a5)
    800088a4:	00e68e63          	beq	a3,a4,800088c0 <__memmove+0xfc>
    800088a8:	0055c603          	lbu	a2,5(a1)
    800088ac:	00500713          	li	a4,5
    800088b0:	00c782a3          	sb	a2,5(a5)
    800088b4:	00e68663          	beq	a3,a4,800088c0 <__memmove+0xfc>
    800088b8:	0065c703          	lbu	a4,6(a1)
    800088bc:	00e78323          	sb	a4,6(a5)
    800088c0:	00813403          	ld	s0,8(sp)
    800088c4:	01010113          	addi	sp,sp,16
    800088c8:	00008067          	ret
    800088cc:	02061713          	slli	a4,a2,0x20
    800088d0:	02075713          	srli	a4,a4,0x20
    800088d4:	00e587b3          	add	a5,a1,a4
    800088d8:	f0f574e3          	bgeu	a0,a5,800087e0 <__memmove+0x1c>
    800088dc:	02069613          	slli	a2,a3,0x20
    800088e0:	02065613          	srli	a2,a2,0x20
    800088e4:	fff64613          	not	a2,a2
    800088e8:	00e50733          	add	a4,a0,a4
    800088ec:	00c78633          	add	a2,a5,a2
    800088f0:	fff7c683          	lbu	a3,-1(a5)
    800088f4:	fff78793          	addi	a5,a5,-1
    800088f8:	fff70713          	addi	a4,a4,-1
    800088fc:	00d70023          	sb	a3,0(a4)
    80008900:	fec798e3          	bne	a5,a2,800088f0 <__memmove+0x12c>
    80008904:	00813403          	ld	s0,8(sp)
    80008908:	01010113          	addi	sp,sp,16
    8000890c:	00008067          	ret
    80008910:	02069713          	slli	a4,a3,0x20
    80008914:	02075713          	srli	a4,a4,0x20
    80008918:	00170713          	addi	a4,a4,1
    8000891c:	00e50733          	add	a4,a0,a4
    80008920:	00050793          	mv	a5,a0
    80008924:	0005c683          	lbu	a3,0(a1)
    80008928:	00178793          	addi	a5,a5,1
    8000892c:	00158593          	addi	a1,a1,1
    80008930:	fed78fa3          	sb	a3,-1(a5)
    80008934:	fee798e3          	bne	a5,a4,80008924 <__memmove+0x160>
    80008938:	f89ff06f          	j	800088c0 <__memmove+0xfc>

000000008000893c <__putc>:
    8000893c:	fe010113          	addi	sp,sp,-32
    80008940:	00813823          	sd	s0,16(sp)
    80008944:	00113c23          	sd	ra,24(sp)
    80008948:	02010413          	addi	s0,sp,32
    8000894c:	00050793          	mv	a5,a0
    80008950:	fef40593          	addi	a1,s0,-17
    80008954:	00100613          	li	a2,1
    80008958:	00000513          	li	a0,0
    8000895c:	fef407a3          	sb	a5,-17(s0)
    80008960:	fffff097          	auipc	ra,0xfffff
    80008964:	b3c080e7          	jalr	-1220(ra) # 8000749c <console_write>
    80008968:	01813083          	ld	ra,24(sp)
    8000896c:	01013403          	ld	s0,16(sp)
    80008970:	02010113          	addi	sp,sp,32
    80008974:	00008067          	ret

0000000080008978 <__getc>:
    80008978:	fe010113          	addi	sp,sp,-32
    8000897c:	00813823          	sd	s0,16(sp)
    80008980:	00113c23          	sd	ra,24(sp)
    80008984:	02010413          	addi	s0,sp,32
    80008988:	fe840593          	addi	a1,s0,-24
    8000898c:	00100613          	li	a2,1
    80008990:	00000513          	li	a0,0
    80008994:	fffff097          	auipc	ra,0xfffff
    80008998:	ae8080e7          	jalr	-1304(ra) # 8000747c <console_read>
    8000899c:	fe844503          	lbu	a0,-24(s0)
    800089a0:	01813083          	ld	ra,24(sp)
    800089a4:	01013403          	ld	s0,16(sp)
    800089a8:	02010113          	addi	sp,sp,32
    800089ac:	00008067          	ret

00000000800089b0 <console_handler>:
    800089b0:	fe010113          	addi	sp,sp,-32
    800089b4:	00813823          	sd	s0,16(sp)
    800089b8:	00113c23          	sd	ra,24(sp)
    800089bc:	00913423          	sd	s1,8(sp)
    800089c0:	02010413          	addi	s0,sp,32
    800089c4:	14202773          	csrr	a4,scause
    800089c8:	100027f3          	csrr	a5,sstatus
    800089cc:	0027f793          	andi	a5,a5,2
    800089d0:	06079e63          	bnez	a5,80008a4c <console_handler+0x9c>
    800089d4:	00074c63          	bltz	a4,800089ec <console_handler+0x3c>
    800089d8:	01813083          	ld	ra,24(sp)
    800089dc:	01013403          	ld	s0,16(sp)
    800089e0:	00813483          	ld	s1,8(sp)
    800089e4:	02010113          	addi	sp,sp,32
    800089e8:	00008067          	ret
    800089ec:	0ff77713          	andi	a4,a4,255
    800089f0:	00900793          	li	a5,9
    800089f4:	fef712e3          	bne	a4,a5,800089d8 <console_handler+0x28>
    800089f8:	ffffe097          	auipc	ra,0xffffe
    800089fc:	6dc080e7          	jalr	1756(ra) # 800070d4 <plic_claim>
    80008a00:	00a00793          	li	a5,10
    80008a04:	00050493          	mv	s1,a0
    80008a08:	02f50c63          	beq	a0,a5,80008a40 <console_handler+0x90>
    80008a0c:	fc0506e3          	beqz	a0,800089d8 <console_handler+0x28>
    80008a10:	00050593          	mv	a1,a0
    80008a14:	00001517          	auipc	a0,0x1
    80008a18:	0ec50513          	addi	a0,a0,236 # 80009b00 <_ZTV9Semaphore+0xf0>
    80008a1c:	fffff097          	auipc	ra,0xfffff
    80008a20:	afc080e7          	jalr	-1284(ra) # 80007518 <__printf>
    80008a24:	01013403          	ld	s0,16(sp)
    80008a28:	01813083          	ld	ra,24(sp)
    80008a2c:	00048513          	mv	a0,s1
    80008a30:	00813483          	ld	s1,8(sp)
    80008a34:	02010113          	addi	sp,sp,32
    80008a38:	ffffe317          	auipc	t1,0xffffe
    80008a3c:	6d430067          	jr	1748(t1) # 8000710c <plic_complete>
    80008a40:	fffff097          	auipc	ra,0xfffff
    80008a44:	3e0080e7          	jalr	992(ra) # 80007e20 <uartintr>
    80008a48:	fddff06f          	j	80008a24 <console_handler+0x74>
    80008a4c:	00001517          	auipc	a0,0x1
    80008a50:	1b450513          	addi	a0,a0,436 # 80009c00 <digits+0x78>
    80008a54:	fffff097          	auipc	ra,0xfffff
    80008a58:	a68080e7          	jalr	-1432(ra) # 800074bc <panic>
	...
