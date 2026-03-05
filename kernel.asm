
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	0000b117          	auipc	sp,0xb
    80000004:	7d013103          	ld	sp,2000(sp) # 8000b7d0 <_GLOBAL_OFFSET_TABLE_+0x8>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	738060ef          	jal	ra,80006754 <start>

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
    800010c4:	554040ef          	jal	ra,80005618 <_ZN5Riscv20handleSupervisorTrapEv>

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
    8000118c:	bd0080e7          	jalr	-1072(ra) # 80005d58 <_Z9mem_allocm>
    80001190:	00a4b423          	sd	a0,8(s1)
    sem_open(&itemAvailable, 0);
    80001194:	00000593          	li	a1,0
    80001198:	02048513          	addi	a0,s1,32
    8000119c:	00005097          	auipc	ra,0x5
    800011a0:	d58080e7          	jalr	-680(ra) # 80005ef4 <_Z8sem_openPP4_semj>
    sem_open(&spaceAvailable, _cap);
    800011a4:	00090593          	mv	a1,s2
    800011a8:	01848513          	addi	a0,s1,24
    800011ac:	00005097          	auipc	ra,0x5
    800011b0:	d48080e7          	jalr	-696(ra) # 80005ef4 <_Z8sem_openPP4_semj>
    sem_open(&mutexHead, 1);
    800011b4:	00100593          	li	a1,1
    800011b8:	02848513          	addi	a0,s1,40
    800011bc:	00005097          	auipc	ra,0x5
    800011c0:	d38080e7          	jalr	-712(ra) # 80005ef4 <_Z8sem_openPP4_semj>
    sem_open(&mutexTail, 1);
    800011c4:	00100593          	li	a1,1
    800011c8:	03048513          	addi	a0,s1,48
    800011cc:	00005097          	auipc	ra,0x5
    800011d0:	d28080e7          	jalr	-728(ra) # 80005ef4 <_Z8sem_openPP4_semj>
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
    80001214:	d48080e7          	jalr	-696(ra) # 80005f58 <_Z8sem_waitP4_sem>

    sem_wait(mutexTail);
    80001218:	0304b503          	ld	a0,48(s1)
    8000121c:	00005097          	auipc	ra,0x5
    80001220:	d3c080e7          	jalr	-708(ra) # 80005f58 <_Z8sem_waitP4_sem>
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
    80001254:	d38080e7          	jalr	-712(ra) # 80005f88 <_Z10sem_signalP4_sem>

    sem_signal(itemAvailable);
    80001258:	0204b503          	ld	a0,32(s1)
    8000125c:	00005097          	auipc	ra,0x5
    80001260:	d2c080e7          	jalr	-724(ra) # 80005f88 <_Z10sem_signalP4_sem>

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
    800012a0:	cbc080e7          	jalr	-836(ra) # 80005f58 <_Z8sem_waitP4_sem>

    sem_wait(mutexHead);
    800012a4:	0284b503          	ld	a0,40(s1)
    800012a8:	00005097          	auipc	ra,0x5
    800012ac:	cb0080e7          	jalr	-848(ra) # 80005f58 <_Z8sem_waitP4_sem>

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
    800012dc:	cb0080e7          	jalr	-848(ra) # 80005f88 <_Z10sem_signalP4_sem>

    sem_signal(spaceAvailable);
    800012e0:	0184b503          	ld	a0,24(s1)
    800012e4:	00005097          	auipc	ra,0x5
    800012e8:	ca4080e7          	jalr	-860(ra) # 80005f88 <_Z10sem_signalP4_sem>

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
    8000132c:	c30080e7          	jalr	-976(ra) # 80005f58 <_Z8sem_waitP4_sem>
    sem_wait(mutexTail);
    80001330:	0304b503          	ld	a0,48(s1)
    80001334:	00005097          	auipc	ra,0x5
    80001338:	c24080e7          	jalr	-988(ra) # 80005f58 <_Z8sem_waitP4_sem>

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
    80001354:	c38080e7          	jalr	-968(ra) # 80005f88 <_Z10sem_signalP4_sem>
    sem_signal(mutexHead);
    80001358:	0284b503          	ld	a0,40(s1)
    8000135c:	00005097          	auipc	ra,0x5
    80001360:	c2c080e7          	jalr	-980(ra) # 80005f88 <_Z10sem_signalP4_sem>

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
    800013b0:	c54080e7          	jalr	-940(ra) # 80006000 <_Z4putcc>
    printString("Buffer deleted!\n");
    800013b4:	00008517          	auipc	a0,0x8
    800013b8:	c6c50513          	addi	a0,a0,-916 # 80009020 <CONSOLE_STATUS+0x10>
    800013bc:	00002097          	auipc	ra,0x2
    800013c0:	238080e7          	jalr	568(ra) # 800035f4 <_Z11printStringPKc>
    800013c4:	0340006f          	j	800013f8 <_ZN6BufferD1Ev+0x68>
        char ch = buffer[head];
    800013c8:	0084b783          	ld	a5,8(s1)
    800013cc:	0104a703          	lw	a4,16(s1)
    800013d0:	00271713          	slli	a4,a4,0x2
    800013d4:	00e787b3          	add	a5,a5,a4
        putc(ch);
    800013d8:	0007c503          	lbu	a0,0(a5)
    800013dc:	00005097          	auipc	ra,0x5
    800013e0:	c24080e7          	jalr	-988(ra) # 80006000 <_Z4putcc>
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
    80001410:	bf4080e7          	jalr	-1036(ra) # 80006000 <_Z4putcc>
    putc('\n');
    80001414:	00a00513          	li	a0,10
    80001418:	00005097          	auipc	ra,0x5
    8000141c:	be8080e7          	jalr	-1048(ra) # 80006000 <_Z4putcc>
    mem_free(buffer);
    80001420:	0084b503          	ld	a0,8(s1)
    80001424:	00005097          	auipc	ra,0x5
    80001428:	974080e7          	jalr	-1676(ra) # 80005d98 <_Z8mem_freePv>
    sem_close(itemAvailable);
    8000142c:	0204b503          	ld	a0,32(s1)
    80001430:	00005097          	auipc	ra,0x5
    80001434:	af8080e7          	jalr	-1288(ra) # 80005f28 <_Z9sem_closeP4_sem>
    sem_close(spaceAvailable);
    80001438:	0184b503          	ld	a0,24(s1)
    8000143c:	00005097          	auipc	ra,0x5
    80001440:	aec080e7          	jalr	-1300(ra) # 80005f28 <_Z9sem_closeP4_sem>
    sem_close(mutexTail);
    80001444:	0304b503          	ld	a0,48(s1)
    80001448:	00005097          	auipc	ra,0x5
    8000144c:	ae0080e7          	jalr	-1312(ra) # 80005f28 <_Z9sem_closeP4_sem>
    sem_close(mutexHead);
    80001450:	0284b503          	ld	a0,40(s1)
    80001454:	00005097          	auipc	ra,0x5
    80001458:	ad4080e7          	jalr	-1324(ra) # 80005f28 <_Z9sem_closeP4_sem>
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
    800014b0:	8ac080e7          	jalr	-1876(ra) # 80005d58 <_Z9mem_allocm>
    800014b4:	00a4b423          	sd	a0,8(s1)
    itemAvailable = new Semaphore(0);
    800014b8:	01000513          	li	a0,16
    800014bc:	00005097          	auipc	ra,0x5
    800014c0:	c48080e7          	jalr	-952(ra) # 80006104 <_Znwm>
    800014c4:	00050993          	mv	s3,a0
    800014c8:	00000593          	li	a1,0
    800014cc:	00005097          	auipc	ra,0x5
    800014d0:	e38080e7          	jalr	-456(ra) # 80006304 <_ZN9SemaphoreC1Ei>
    800014d4:	0334b023          	sd	s3,32(s1)
    spaceAvailable = new Semaphore(_cap);
    800014d8:	01000513          	li	a0,16
    800014dc:	00005097          	auipc	ra,0x5
    800014e0:	c28080e7          	jalr	-984(ra) # 80006104 <_Znwm>
    800014e4:	00050993          	mv	s3,a0
    800014e8:	00090593          	mv	a1,s2
    800014ec:	00005097          	auipc	ra,0x5
    800014f0:	e18080e7          	jalr	-488(ra) # 80006304 <_ZN9SemaphoreC1Ei>
    800014f4:	0134bc23          	sd	s3,24(s1)
    mutexHead = new Semaphore(1);
    800014f8:	01000513          	li	a0,16
    800014fc:	00005097          	auipc	ra,0x5
    80001500:	c08080e7          	jalr	-1016(ra) # 80006104 <_Znwm>
    80001504:	00050913          	mv	s2,a0
    80001508:	00100593          	li	a1,1
    8000150c:	00005097          	auipc	ra,0x5
    80001510:	df8080e7          	jalr	-520(ra) # 80006304 <_ZN9SemaphoreC1Ei>
    80001514:	0324b423          	sd	s2,40(s1)
    mutexTail = new Semaphore(1);
    80001518:	01000513          	li	a0,16
    8000151c:	00005097          	auipc	ra,0x5
    80001520:	be8080e7          	jalr	-1048(ra) # 80006104 <_Znwm>
    80001524:	00050913          	mv	s2,a0
    80001528:	00100593          	li	a1,1
    8000152c:	00005097          	auipc	ra,0x5
    80001530:	dd8080e7          	jalr	-552(ra) # 80006304 <_ZN9SemaphoreC1Ei>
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
    80001560:	bf8080e7          	jalr	-1032(ra) # 80006154 <_ZdlPv>
    80001564:	00048513          	mv	a0,s1
    80001568:	0000b097          	auipc	ra,0xb
    8000156c:	7d0080e7          	jalr	2000(ra) # 8000cd38 <_Unwind_Resume>
    spaceAvailable = new Semaphore(_cap);
    80001570:	00050493          	mv	s1,a0
    80001574:	00098513          	mv	a0,s3
    80001578:	00005097          	auipc	ra,0x5
    8000157c:	bdc080e7          	jalr	-1060(ra) # 80006154 <_ZdlPv>
    80001580:	00048513          	mv	a0,s1
    80001584:	0000b097          	auipc	ra,0xb
    80001588:	7b4080e7          	jalr	1972(ra) # 8000cd38 <_Unwind_Resume>
    mutexHead = new Semaphore(1);
    8000158c:	00050493          	mv	s1,a0
    80001590:	00090513          	mv	a0,s2
    80001594:	00005097          	auipc	ra,0x5
    80001598:	bc0080e7          	jalr	-1088(ra) # 80006154 <_ZdlPv>
    8000159c:	00048513          	mv	a0,s1
    800015a0:	0000b097          	auipc	ra,0xb
    800015a4:	798080e7          	jalr	1944(ra) # 8000cd38 <_Unwind_Resume>
    mutexTail = new Semaphore(1);
    800015a8:	00050493          	mv	s1,a0
    800015ac:	00090513          	mv	a0,s2
    800015b0:	00005097          	auipc	ra,0x5
    800015b4:	ba4080e7          	jalr	-1116(ra) # 80006154 <_ZdlPv>
    800015b8:	00048513          	mv	a0,s1
    800015bc:	0000b097          	auipc	ra,0xb
    800015c0:	77c080e7          	jalr	1916(ra) # 8000cd38 <_Unwind_Resume>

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
    800015ec:	d54080e7          	jalr	-684(ra) # 8000633c <_ZN9Semaphore4waitEv>

    mutexTail->wait();
    800015f0:	0304b503          	ld	a0,48(s1)
    800015f4:	00005097          	auipc	ra,0x5
    800015f8:	d48080e7          	jalr	-696(ra) # 8000633c <_ZN9Semaphore4waitEv>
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
    8000162c:	d40080e7          	jalr	-704(ra) # 80006368 <_ZN9Semaphore6signalEv>

    itemAvailable->signal();
    80001630:	0204b503          	ld	a0,32(s1)
    80001634:	00005097          	auipc	ra,0x5
    80001638:	d34080e7          	jalr	-716(ra) # 80006368 <_ZN9Semaphore6signalEv>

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
    80001678:	cc8080e7          	jalr	-824(ra) # 8000633c <_ZN9Semaphore4waitEv>

    mutexHead->wait();
    8000167c:	0284b503          	ld	a0,40(s1)
    80001680:	00005097          	auipc	ra,0x5
    80001684:	cbc080e7          	jalr	-836(ra) # 8000633c <_ZN9Semaphore4waitEv>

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
    800016b4:	cb8080e7          	jalr	-840(ra) # 80006368 <_ZN9Semaphore6signalEv>

    spaceAvailable->signal();
    800016b8:	0184b503          	ld	a0,24(s1)
    800016bc:	00005097          	auipc	ra,0x5
    800016c0:	cac080e7          	jalr	-852(ra) # 80006368 <_ZN9Semaphore6signalEv>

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
    80001704:	c3c080e7          	jalr	-964(ra) # 8000633c <_ZN9Semaphore4waitEv>
    mutexTail->wait();
    80001708:	0304b503          	ld	a0,48(s1)
    8000170c:	00005097          	auipc	ra,0x5
    80001710:	c30080e7          	jalr	-976(ra) # 8000633c <_ZN9Semaphore4waitEv>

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
    8000172c:	c40080e7          	jalr	-960(ra) # 80006368 <_ZN9Semaphore6signalEv>
    mutexHead->signal();
    80001730:	0284b503          	ld	a0,40(s1)
    80001734:	00005097          	auipc	ra,0x5
    80001738:	c34080e7          	jalr	-972(ra) # 80006368 <_ZN9Semaphore6signalEv>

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
    80001788:	c38080e7          	jalr	-968(ra) # 800063bc <_ZN7Console4putcEc>
    printString("Buffer deleted!\n");
    8000178c:	00008517          	auipc	a0,0x8
    80001790:	89450513          	addi	a0,a0,-1900 # 80009020 <CONSOLE_STATUS+0x10>
    80001794:	00002097          	auipc	ra,0x2
    80001798:	e60080e7          	jalr	-416(ra) # 800035f4 <_Z11printStringPKc>
    8000179c:	0340006f          	j	800017d0 <_ZN9BufferCPPD1Ev+0x68>
        char ch = buffer[head];
    800017a0:	0084b783          	ld	a5,8(s1)
    800017a4:	0104a703          	lw	a4,16(s1)
    800017a8:	00271713          	slli	a4,a4,0x2
    800017ac:	00e787b3          	add	a5,a5,a4
        Console::putc(ch);
    800017b0:	0007c503          	lbu	a0,0(a5)
    800017b4:	00005097          	auipc	ra,0x5
    800017b8:	c08080e7          	jalr	-1016(ra) # 800063bc <_ZN7Console4putcEc>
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
    800017e8:	bd8080e7          	jalr	-1064(ra) # 800063bc <_ZN7Console4putcEc>
    Console::putc('\n');
    800017ec:	00a00513          	li	a0,10
    800017f0:	00005097          	auipc	ra,0x5
    800017f4:	bcc080e7          	jalr	-1076(ra) # 800063bc <_ZN7Console4putcEc>
    mem_free(buffer);
    800017f8:	0084b503          	ld	a0,8(s1)
    800017fc:	00004097          	auipc	ra,0x4
    80001800:	59c080e7          	jalr	1436(ra) # 80005d98 <_Z8mem_freePv>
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
    800018ac:	d4c080e7          	jalr	-692(ra) # 800035f4 <_Z11printStringPKc>
    getString(input, 30);
    800018b0:	01e00593          	li	a1,30
    800018b4:	f8040513          	addi	a0,s0,-128
    800018b8:	00002097          	auipc	ra,0x2
    800018bc:	dc4080e7          	jalr	-572(ra) # 8000367c <_Z9getStringPci>
    threadNum = stringToInt(input);
    800018c0:	f8040513          	addi	a0,s0,-128
    800018c4:	00002097          	auipc	ra,0x2
    800018c8:	e90080e7          	jalr	-368(ra) # 80003754 <_Z11stringToIntPKc>
    800018cc:	00050993          	mv	s3,a0
    printString("Unesite velicinu bafera?\n");
    800018d0:	00007517          	auipc	a0,0x7
    800018d4:	78850513          	addi	a0,a0,1928 # 80009058 <CONSOLE_STATUS+0x48>
    800018d8:	00002097          	auipc	ra,0x2
    800018dc:	d1c080e7          	jalr	-740(ra) # 800035f4 <_Z11printStringPKc>
    getString(input, 30);
    800018e0:	01e00593          	li	a1,30
    800018e4:	f8040513          	addi	a0,s0,-128
    800018e8:	00002097          	auipc	ra,0x2
    800018ec:	d94080e7          	jalr	-620(ra) # 8000367c <_Z9getStringPci>
    n = stringToInt(input);
    800018f0:	f8040513          	addi	a0,s0,-128
    800018f4:	00002097          	auipc	ra,0x2
    800018f8:	e60080e7          	jalr	-416(ra) # 80003754 <_Z11stringToIntPKc>
    800018fc:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca ");
    80001900:	00007517          	auipc	a0,0x7
    80001904:	77850513          	addi	a0,a0,1912 # 80009078 <CONSOLE_STATUS+0x68>
    80001908:	00002097          	auipc	ra,0x2
    8000190c:	cec080e7          	jalr	-788(ra) # 800035f4 <_Z11printStringPKc>
    printInt(threadNum);
    80001910:	00000613          	li	a2,0
    80001914:	00a00593          	li	a1,10
    80001918:	00098513          	mv	a0,s3
    8000191c:	00002097          	auipc	ra,0x2
    80001920:	e88080e7          	jalr	-376(ra) # 800037a4 <_Z8printIntiii>
    printString(" i velicina bafera ");
    80001924:	00007517          	auipc	a0,0x7
    80001928:	76c50513          	addi	a0,a0,1900 # 80009090 <CONSOLE_STATUS+0x80>
    8000192c:	00002097          	auipc	ra,0x2
    80001930:	cc8080e7          	jalr	-824(ra) # 800035f4 <_Z11printStringPKc>
    printInt(n);
    80001934:	00000613          	li	a2,0
    80001938:	00a00593          	li	a1,10
    8000193c:	00048513          	mv	a0,s1
    80001940:	00002097          	auipc	ra,0x2
    80001944:	e64080e7          	jalr	-412(ra) # 800037a4 <_Z8printIntiii>
    printString(".\n");
    80001948:	00007517          	auipc	a0,0x7
    8000194c:	76050513          	addi	a0,a0,1888 # 800090a8 <CONSOLE_STATUS+0x98>
    80001950:	00002097          	auipc	ra,0x2
    80001954:	ca4080e7          	jalr	-860(ra) # 800035f4 <_Z11printStringPKc>
    if (threadNum > n) {
    80001958:	0334c463          	blt	s1,s3,80001980 <_Z20testConsumerProducerv+0x118>
    } else if (threadNum < 1) {
    8000195c:	03305c63          	blez	s3,80001994 <_Z20testConsumerProducerv+0x12c>
    BufferCPP *buffer = new BufferCPP(n);
    80001960:	03800513          	li	a0,56
    80001964:	00004097          	auipc	ra,0x4
    80001968:	7a0080e7          	jalr	1952(ra) # 80006104 <_Znwm>
    8000196c:	00050a93          	mv	s5,a0
    80001970:	00048593          	mv	a1,s1
    80001974:	00000097          	auipc	ra,0x0
    80001978:	afc080e7          	jalr	-1284(ra) # 80001470 <_ZN9BufferCPPC1Ei>
    8000197c:	0300006f          	j	800019ac <_Z20testConsumerProducerv+0x144>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80001980:	00007517          	auipc	a0,0x7
    80001984:	73050513          	addi	a0,a0,1840 # 800090b0 <CONSOLE_STATUS+0xa0>
    80001988:	00002097          	auipc	ra,0x2
    8000198c:	c6c080e7          	jalr	-916(ra) # 800035f4 <_Z11printStringPKc>
        return;
    80001990:	0140006f          	j	800019a4 <_Z20testConsumerProducerv+0x13c>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80001994:	00007517          	auipc	a0,0x7
    80001998:	75c50513          	addi	a0,a0,1884 # 800090f0 <CONSOLE_STATUS+0xe0>
    8000199c:	00002097          	auipc	ra,0x2
    800019a0:	c58080e7          	jalr	-936(ra) # 800035f4 <_Z11printStringPKc>
        return;
    800019a4:	000c0113          	mv	sp,s8
    800019a8:	2140006f          	j	80001bbc <_Z20testConsumerProducerv+0x354>
    waitForAll = new Semaphore(0);
    800019ac:	01000513          	li	a0,16
    800019b0:	00004097          	auipc	ra,0x4
    800019b4:	754080e7          	jalr	1876(ra) # 80006104 <_Znwm>
    800019b8:	00050913          	mv	s2,a0
    800019bc:	00000593          	li	a1,0
    800019c0:	00005097          	auipc	ra,0x5
    800019c4:	944080e7          	jalr	-1724(ra) # 80006304 <_ZN9SemaphoreC1Ei>
    800019c8:	0000a797          	auipc	a5,0xa
    800019cc:	1d27b023          	sd	s2,448(a5) # 8000bb88 <_ZL10waitForAll>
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
    80001a28:	6e0080e7          	jalr	1760(ra) # 80006104 <_Znwm>
    80001a2c:	00050b93          	mv	s7,a0
    Consumer(thread_data *_td) : Thread(), td(_td) {}
    80001a30:	00005097          	auipc	ra,0x5
    80001a34:	824080e7          	jalr	-2012(ra) # 80006254 <_ZN6ThreadC1Ev>
    80001a38:	00007797          	auipc	a5,0x7
    80001a3c:	74878793          	addi	a5,a5,1864 # 80009180 <_ZTV8Consumer+0x10>
    80001a40:	00fbb023          	sd	a5,0(s7)
    80001a44:	029bb023          	sd	s1,32(s7)
    consumer->start();
    80001a48:	000b8513          	mv	a0,s7
    80001a4c:	00005097          	auipc	ra,0x5
    80001a50:	840080e7          	jalr	-1984(ra) # 8000628c <_ZN6Thread5startEv>
    threadData[0].id = 0;
    80001a54:	000b2023          	sw	zero,0(s6)
    threadData[0].buffer = buffer;
    80001a58:	015b3423          	sd	s5,8(s6)
    threadData[0].sem = waitForAll;
    80001a5c:	0000a797          	auipc	a5,0xa
    80001a60:	12c7b783          	ld	a5,300(a5) # 8000bb88 <_ZL10waitForAll>
    80001a64:	00fb3823          	sd	a5,16(s6)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80001a68:	02800513          	li	a0,40
    80001a6c:	00004097          	auipc	ra,0x4
    80001a70:	698080e7          	jalr	1688(ra) # 80006104 <_Znwm>
    80001a74:	00050493          	mv	s1,a0
    ProducerKeyborad(thread_data *_td) : Thread(), td(_td) {}
    80001a78:	00004097          	auipc	ra,0x4
    80001a7c:	7dc080e7          	jalr	2012(ra) # 80006254 <_ZN6ThreadC1Ev>
    80001a80:	00007797          	auipc	a5,0x7
    80001a84:	6b078793          	addi	a5,a5,1712 # 80009130 <_ZTV16ProducerKeyborad+0x10>
    80001a88:	00f4b023          	sd	a5,0(s1)
    80001a8c:	0364b023          	sd	s6,32(s1)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80001a90:	009a3023          	sd	s1,0(s4)
    producers[0]->start();
    80001a94:	00048513          	mv	a0,s1
    80001a98:	00004097          	auipc	ra,0x4
    80001a9c:	7f4080e7          	jalr	2036(ra) # 8000628c <_ZN6Thread5startEv>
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
    80001acc:	7c4080e7          	jalr	1988(ra) # 8000628c <_ZN6Thread5startEv>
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
    80001af4:	0987b783          	ld	a5,152(a5) # 8000bb88 <_ZL10waitForAll>
    80001af8:	00f4b823          	sd	a5,16(s1)
        producers[i] = new Producer(&threadData[i]);
    80001afc:	02800513          	li	a0,40
    80001b00:	00004097          	auipc	ra,0x4
    80001b04:	604080e7          	jalr	1540(ra) # 80006104 <_Znwm>
    80001b08:	00050c93          	mv	s9,a0
    Producer(thread_data *_td) : Thread(), td(_td) {}
    80001b0c:	00004097          	auipc	ra,0x4
    80001b10:	748080e7          	jalr	1864(ra) # 80006254 <_ZN6ThreadC1Ev>
    80001b14:	f95ff06f          	j	80001aa8 <_Z20testConsumerProducerv+0x240>
    Thread::dispatch();
    80001b18:	00004097          	auipc	ra,0x4
    80001b1c:	7a8080e7          	jalr	1960(ra) # 800062c0 <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    80001b20:	00000493          	li	s1,0
    80001b24:	0180006f          	j	80001b3c <_Z20testConsumerProducerv+0x2d4>
        waitForAll->wait();
    80001b28:	0000a517          	auipc	a0,0xa
    80001b2c:	06053503          	ld	a0,96(a0) # 8000bb88 <_ZL10waitForAll>
    80001b30:	00005097          	auipc	ra,0x5
    80001b34:	80c080e7          	jalr	-2036(ra) # 8000633c <_ZN9Semaphore4waitEv>
    for (int i = 0; i <= threadNum; i++) {
    80001b38:	0014849b          	addiw	s1,s1,1
    80001b3c:	fe99d6e3          	bge	s3,s1,80001b28 <_Z20testConsumerProducerv+0x2c0>
    delete waitForAll;
    80001b40:	0000a517          	auipc	a0,0xa
    80001b44:	04853503          	ld	a0,72(a0) # 8000bb88 <_ZL10waitForAll>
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
    80001bb4:	5a4080e7          	jalr	1444(ra) # 80006154 <_ZdlPv>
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
    80001c00:	558080e7          	jalr	1368(ra) # 80006154 <_ZdlPv>
    80001c04:	00048513          	mv	a0,s1
    80001c08:	0000b097          	auipc	ra,0xb
    80001c0c:	130080e7          	jalr	304(ra) # 8000cd38 <_Unwind_Resume>
    waitForAll = new Semaphore(0);
    80001c10:	00050493          	mv	s1,a0
    80001c14:	00090513          	mv	a0,s2
    80001c18:	00004097          	auipc	ra,0x4
    80001c1c:	53c080e7          	jalr	1340(ra) # 80006154 <_ZdlPv>
    80001c20:	00048513          	mv	a0,s1
    80001c24:	0000b097          	auipc	ra,0xb
    80001c28:	114080e7          	jalr	276(ra) # 8000cd38 <_Unwind_Resume>
    Thread *consumer = new Consumer(&threadData[threadNum]);
    80001c2c:	00050493          	mv	s1,a0
    80001c30:	000b8513          	mv	a0,s7
    80001c34:	00004097          	auipc	ra,0x4
    80001c38:	520080e7          	jalr	1312(ra) # 80006154 <_ZdlPv>
    80001c3c:	00048513          	mv	a0,s1
    80001c40:	0000b097          	auipc	ra,0xb
    80001c44:	0f8080e7          	jalr	248(ra) # 8000cd38 <_Unwind_Resume>
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80001c48:	00050913          	mv	s2,a0
    80001c4c:	00048513          	mv	a0,s1
    80001c50:	00004097          	auipc	ra,0x4
    80001c54:	504080e7          	jalr	1284(ra) # 80006154 <_ZdlPv>
    80001c58:	00090513          	mv	a0,s2
    80001c5c:	0000b097          	auipc	ra,0xb
    80001c60:	0dc080e7          	jalr	220(ra) # 8000cd38 <_Unwind_Resume>
        producers[i] = new Producer(&threadData[i]);
    80001c64:	00050493          	mv	s1,a0
    80001c68:	000c8513          	mv	a0,s9
    80001c6c:	00004097          	auipc	ra,0x4
    80001c70:	4e8080e7          	jalr	1256(ra) # 80006154 <_ZdlPv>
    80001c74:	00048513          	mv	a0,s1
    80001c78:	0000b097          	auipc	ra,0xb
    80001c7c:	0c0080e7          	jalr	192(ra) # 8000cd38 <_Unwind_Resume>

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
    80001ca0:	3e0080e7          	jalr	992(ra) # 8000607c <_ZN6ThreadD1Ev>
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
    80001cdc:	3a4080e7          	jalr	932(ra) # 8000607c <_ZN6ThreadD1Ev>
    80001ce0:	00048513          	mv	a0,s1
    80001ce4:	00004097          	auipc	ra,0x4
    80001ce8:	470080e7          	jalr	1136(ra) # 80006154 <_ZdlPv>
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
    80001d20:	360080e7          	jalr	864(ra) # 8000607c <_ZN6ThreadD1Ev>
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
    80001d5c:	324080e7          	jalr	804(ra) # 8000607c <_ZN6ThreadD1Ev>
    80001d60:	00048513          	mv	a0,s1
    80001d64:	00004097          	auipc	ra,0x4
    80001d68:	3f0080e7          	jalr	1008(ra) # 80006154 <_ZdlPv>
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
    80001da0:	2e0080e7          	jalr	736(ra) # 8000607c <_ZN6ThreadD1Ev>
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
    80001ddc:	2a4080e7          	jalr	676(ra) # 8000607c <_ZN6ThreadD1Ev>
    80001de0:	00048513          	mv	a0,s1
    80001de4:	00004097          	auipc	ra,0x4
    80001de8:	370080e7          	jalr	880(ra) # 80006154 <_ZdlPv>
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
    80001e28:	d5c7a783          	lw	a5,-676(a5) # 8000bb80 <_ZL9threadEnd>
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
    80001e50:	570080e7          	jalr	1392(ra) # 800063bc <_ZN7Console4putcEc>
            if (i % 80 == 0) {
    80001e54:	05000793          	li	a5,80
    80001e58:	02f4e4bb          	remw	s1,s1,a5
    80001e5c:	fc0494e3          	bnez	s1,80001e24 <_ZN8Consumer3runEv+0x24>
                Console::putc('\n');
    80001e60:	00a00513          	li	a0,10
    80001e64:	00004097          	auipc	ra,0x4
    80001e68:	558080e7          	jalr	1368(ra) # 800063bc <_ZN7Console4putcEc>
    80001e6c:	fb9ff06f          	j	80001e24 <_ZN8Consumer3runEv+0x24>
            int key = td->buffer->get();
    80001e70:	02093783          	ld	a5,32(s2)
    80001e74:	0087b503          	ld	a0,8(a5)
    80001e78:	fffff097          	auipc	ra,0xfffff
    80001e7c:	7dc080e7          	jalr	2012(ra) # 80001654 <_ZN9BufferCPP3getEv>
            Console::putc(key);
    80001e80:	0ff57513          	andi	a0,a0,255
    80001e84:	00004097          	auipc	ra,0x4
    80001e88:	538080e7          	jalr	1336(ra) # 800063bc <_ZN7Console4putcEc>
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
    80001eac:	4c0080e7          	jalr	1216(ra) # 80006368 <_ZN9Semaphore6signalEv>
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
    80001efc:	0dc080e7          	jalr	220(ra) # 80005fd4 <_Z4getcv>
    80001f00:	0005059b          	sext.w	a1,a0
    80001f04:	01b00793          	li	a5,27
    80001f08:	fef590e3          	bne	a1,a5,80001ee8 <_ZN16ProducerKeyborad3runEv+0x1c>
        threadEnd = 1;
    80001f0c:	00100793          	li	a5,1
    80001f10:	0000a717          	auipc	a4,0xa
    80001f14:	c6f72823          	sw	a5,-912(a4) # 8000bb80 <_ZL9threadEnd>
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
    80001f38:	434080e7          	jalr	1076(ra) # 80006368 <_ZN9Semaphore6signalEv>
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
    80001fac:	340080e7          	jalr	832(ra) # 800062e8 <_ZN6Thread5sleepEm>
        while (!threadEnd) {
    80001fb0:	0000a797          	auipc	a5,0xa
    80001fb4:	bd07a783          	lw	a5,-1072(a5) # 8000bb80 <_ZL9threadEnd>
    80001fb8:	fa078ee3          	beqz	a5,80001f74 <_ZN8Producer3runEv+0x24>
        td->sem->signal();
    80001fbc:	0204b783          	ld	a5,32(s1)
    80001fc0:	0107b503          	ld	a0,16(a5)
    80001fc4:	00004097          	auipc	ra,0x4
    80001fc8:	3a4080e7          	jalr	932(ra) # 80006368 <_ZN9Semaphore6signalEv>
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
    80002010:	fc8080e7          	jalr	-56(ra) # 80005fd4 <_Z4getcv>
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
    80002050:	274080e7          	jalr	628(ra) # 800062c0 <_ZN6Thread8dispatchEv>
    80002054:	fb9ff06f          	j	8000200c <_ZN16ProducerKeyboard16producerKeyboardEPv+0x28>
        }
    }

    threadEnd = 1;
    80002058:	00100793          	li	a5,1
    8000205c:	0000a717          	auipc	a4,0xa
    80002060:	b2f72a23          	sw	a5,-1228(a4) # 8000bb90 <_ZL9threadEnd>
    td->buffer->put('!');
    80002064:	0209b783          	ld	a5,32(s3)
    80002068:	02100593          	li	a1,33
    8000206c:	0087b503          	ld	a0,8(a5)
    80002070:	fffff097          	auipc	ra,0xfffff
    80002074:	554080e7          	jalr	1364(ra) # 800015c4 <_ZN9BufferCPP3putEi>

    data->wait->signal();
    80002078:	0104b503          	ld	a0,16(s1)
    8000207c:	00004097          	auipc	ra,0x4
    80002080:	2ec080e7          	jalr	748(ra) # 80006368 <_ZN9Semaphore6signalEv>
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
    800020c4:	ad07a783          	lw	a5,-1328(a5) # 8000bb90 <_ZL9threadEnd>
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
    80002104:	1c0080e7          	jalr	448(ra) # 800062c0 <_ZN6Thread8dispatchEv>
    80002108:	fb9ff06f          	j	800020c0 <_ZN12ProducerSync8producerEPv+0x20>
        }
    }

    data->wait->signal();
    8000210c:	0104b503          	ld	a0,16(s1)
    80002110:	00004097          	auipc	ra,0x4
    80002114:	258080e7          	jalr	600(ra) # 80006368 <_ZN9Semaphore6signalEv>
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
    80002160:	a347a783          	lw	a5,-1484(a5) # 8000bb90 <_ZL9threadEnd>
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
    80002184:	e80080e7          	jalr	-384(ra) # 80006000 <_Z4putcc>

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
    800021b0:	e54080e7          	jalr	-428(ra) # 80006000 <_Z4putcc>
    800021b4:	fa9ff06f          	j	8000215c <_ZN12ConsumerSync8consumerEPv+0x2c>
            Thread::dispatch();
    800021b8:	00004097          	auipc	ra,0x4
    800021bc:	108080e7          	jalr	264(ra) # 800062c0 <_ZN6Thread8dispatchEv>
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
    800021dc:	1e4080e7          	jalr	484(ra) # 800063bc <_ZN7Console4putcEc>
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
    800021fc:	170080e7          	jalr	368(ra) # 80006368 <_ZN9Semaphore6signalEv>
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
    80002264:	394080e7          	jalr	916(ra) # 800035f4 <_Z11printStringPKc>
    getString(input, 30);
    80002268:	01e00593          	li	a1,30
    8000226c:	f8040513          	addi	a0,s0,-128
    80002270:	00001097          	auipc	ra,0x1
    80002274:	40c080e7          	jalr	1036(ra) # 8000367c <_Z9getStringPci>
    threadNum = stringToInt(input);
    80002278:	f8040513          	addi	a0,s0,-128
    8000227c:	00001097          	auipc	ra,0x1
    80002280:	4d8080e7          	jalr	1240(ra) # 80003754 <_Z11stringToIntPKc>
    80002284:	00050913          	mv	s2,a0
    printString("Unesite velicinu bafera?\n");
    80002288:	00007517          	auipc	a0,0x7
    8000228c:	dd050513          	addi	a0,a0,-560 # 80009058 <CONSOLE_STATUS+0x48>
    80002290:	00001097          	auipc	ra,0x1
    80002294:	364080e7          	jalr	868(ra) # 800035f4 <_Z11printStringPKc>
    getString(input, 30);
    80002298:	01e00593          	li	a1,30
    8000229c:	f8040513          	addi	a0,s0,-128
    800022a0:	00001097          	auipc	ra,0x1
    800022a4:	3dc080e7          	jalr	988(ra) # 8000367c <_Z9getStringPci>
    n = stringToInt(input);
    800022a8:	f8040513          	addi	a0,s0,-128
    800022ac:	00001097          	auipc	ra,0x1
    800022b0:	4a8080e7          	jalr	1192(ra) # 80003754 <_Z11stringToIntPKc>
    800022b4:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca "); printInt(threadNum);
    800022b8:	00007517          	auipc	a0,0x7
    800022bc:	dc050513          	addi	a0,a0,-576 # 80009078 <CONSOLE_STATUS+0x68>
    800022c0:	00001097          	auipc	ra,0x1
    800022c4:	334080e7          	jalr	820(ra) # 800035f4 <_Z11printStringPKc>
    800022c8:	00000613          	li	a2,0
    800022cc:	00a00593          	li	a1,10
    800022d0:	00090513          	mv	a0,s2
    800022d4:	00001097          	auipc	ra,0x1
    800022d8:	4d0080e7          	jalr	1232(ra) # 800037a4 <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    800022dc:	00007517          	auipc	a0,0x7
    800022e0:	db450513          	addi	a0,a0,-588 # 80009090 <CONSOLE_STATUS+0x80>
    800022e4:	00001097          	auipc	ra,0x1
    800022e8:	310080e7          	jalr	784(ra) # 800035f4 <_Z11printStringPKc>
    800022ec:	00000613          	li	a2,0
    800022f0:	00a00593          	li	a1,10
    800022f4:	00048513          	mv	a0,s1
    800022f8:	00001097          	auipc	ra,0x1
    800022fc:	4ac080e7          	jalr	1196(ra) # 800037a4 <_Z8printIntiii>
    printString(".\n");
    80002300:	00007517          	auipc	a0,0x7
    80002304:	da850513          	addi	a0,a0,-600 # 800090a8 <CONSOLE_STATUS+0x98>
    80002308:	00001097          	auipc	ra,0x1
    8000230c:	2ec080e7          	jalr	748(ra) # 800035f4 <_Z11printStringPKc>
    if(threadNum > n) {
    80002310:	0324c463          	blt	s1,s2,80002338 <_Z29producerConsumer_CPP_Sync_APIv+0x118>
    } else if (threadNum < 1) {
    80002314:	03205c63          	blez	s2,8000234c <_Z29producerConsumer_CPP_Sync_APIv+0x12c>
    BufferCPP *buffer = new BufferCPP(n);
    80002318:	03800513          	li	a0,56
    8000231c:	00004097          	auipc	ra,0x4
    80002320:	de8080e7          	jalr	-536(ra) # 80006104 <_Znwm>
    80002324:	00050a93          	mv	s5,a0
    80002328:	00048593          	mv	a1,s1
    8000232c:	fffff097          	auipc	ra,0xfffff
    80002330:	144080e7          	jalr	324(ra) # 80001470 <_ZN9BufferCPPC1Ei>
    80002334:	0300006f          	j	80002364 <_Z29producerConsumer_CPP_Sync_APIv+0x144>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80002338:	00007517          	auipc	a0,0x7
    8000233c:	d7850513          	addi	a0,a0,-648 # 800090b0 <CONSOLE_STATUS+0xa0>
    80002340:	00001097          	auipc	ra,0x1
    80002344:	2b4080e7          	jalr	692(ra) # 800035f4 <_Z11printStringPKc>
        return;
    80002348:	0140006f          	j	8000235c <_Z29producerConsumer_CPP_Sync_APIv+0x13c>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    8000234c:	00007517          	auipc	a0,0x7
    80002350:	da450513          	addi	a0,a0,-604 # 800090f0 <CONSOLE_STATUS+0xe0>
    80002354:	00001097          	auipc	ra,0x1
    80002358:	2a0080e7          	jalr	672(ra) # 800035f4 <_Z11printStringPKc>
        return;
    8000235c:	000b8113          	mv	sp,s7
    80002360:	2380006f          	j	80002598 <_Z29producerConsumer_CPP_Sync_APIv+0x378>
    waitForAll = new Semaphore(0);
    80002364:	01000513          	li	a0,16
    80002368:	00004097          	auipc	ra,0x4
    8000236c:	d9c080e7          	jalr	-612(ra) # 80006104 <_Znwm>
    80002370:	00050493          	mv	s1,a0
    80002374:	00000593          	li	a1,0
    80002378:	00004097          	auipc	ra,0x4
    8000237c:	f8c080e7          	jalr	-116(ra) # 80006304 <_ZN9SemaphoreC1Ei>
    80002380:	0000a797          	auipc	a5,0xa
    80002384:	8097bc23          	sd	s1,-2024(a5) # 8000bb98 <_ZL10waitForAll>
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
    800023e0:	d28080e7          	jalr	-728(ra) # 80006104 <_Znwm>
    800023e4:	00050b13          	mv	s6,a0
    800023e8:	012c0c33          	add	s8,s8,s2
    800023ec:	003c1c13          	slli	s8,s8,0x3
    800023f0:	018a0c33          	add	s8,s4,s8
    ConsumerSync(thread_data* _td):Thread(), td(_td) {}
    800023f4:	00004097          	auipc	ra,0x4
    800023f8:	e60080e7          	jalr	-416(ra) # 80006254 <_ZN6ThreadC1Ev>
    800023fc:	00007797          	auipc	a5,0x7
    80002400:	dfc78793          	addi	a5,a5,-516 # 800091f8 <_ZTV12ConsumerSync+0x10>
    80002404:	00fb3023          	sd	a5,0(s6)
    80002408:	038b3023          	sd	s8,32(s6)
    consumerThread->start();
    8000240c:	000b0513          	mv	a0,s6
    80002410:	00004097          	auipc	ra,0x4
    80002414:	e7c080e7          	jalr	-388(ra) # 8000628c <_ZN6Thread5startEv>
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
    8000244c:	e44080e7          	jalr	-444(ra) # 8000628c <_ZN6Thread5startEv>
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
    80002474:	72873703          	ld	a4,1832(a4) # 8000bb98 <_ZL10waitForAll>
    80002478:	00e7b823          	sd	a4,16(a5)
        if(i>0) {
    8000247c:	02905863          	blez	s1,800024ac <_Z29producerConsumer_CPP_Sync_APIv+0x28c>
            threads[i] = new ProducerSync(data+i);
    80002480:	02800513          	li	a0,40
    80002484:	00004097          	auipc	ra,0x4
    80002488:	c80080e7          	jalr	-896(ra) # 80006104 <_Znwm>
    8000248c:	00050c93          	mv	s9,a0
    80002490:	00149c13          	slli	s8,s1,0x1
    80002494:	009c0c33          	add	s8,s8,s1
    80002498:	003c1c13          	slli	s8,s8,0x3
    8000249c:	018a0c33          	add	s8,s4,s8
    ProducerSync(thread_data* _td):Thread(), td(_td) {}
    800024a0:	00004097          	auipc	ra,0x4
    800024a4:	db4080e7          	jalr	-588(ra) # 80006254 <_ZN6ThreadC1Ev>
    800024a8:	f79ff06f          	j	80002420 <_Z29producerConsumer_CPP_Sync_APIv+0x200>
            threads[i] = new ProducerKeyboard(data+i);
    800024ac:	02800513          	li	a0,40
    800024b0:	00004097          	auipc	ra,0x4
    800024b4:	c54080e7          	jalr	-940(ra) # 80006104 <_Znwm>
    800024b8:	00050c93          	mv	s9,a0
    800024bc:	00149c13          	slli	s8,s1,0x1
    800024c0:	009c0c33          	add	s8,s8,s1
    800024c4:	003c1c13          	slli	s8,s8,0x3
    800024c8:	018a0c33          	add	s8,s4,s8
    ProducerKeyboard(thread_data* _td):Thread(), td(_td) {}
    800024cc:	00004097          	auipc	ra,0x4
    800024d0:	d88080e7          	jalr	-632(ra) # 80006254 <_ZN6ThreadC1Ev>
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
    800024f8:	dcc080e7          	jalr	-564(ra) # 800062c0 <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    800024fc:	00000493          	li	s1,0
    80002500:	0180006f          	j	80002518 <_Z29producerConsumer_CPP_Sync_APIv+0x2f8>
        waitForAll->wait();
    80002504:	00009517          	auipc	a0,0x9
    80002508:	69453503          	ld	a0,1684(a0) # 8000bb98 <_ZL10waitForAll>
    8000250c:	00004097          	auipc	ra,0x4
    80002510:	e30080e7          	jalr	-464(ra) # 8000633c <_ZN9Semaphore4waitEv>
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
    80002564:	63853503          	ld	a0,1592(a0) # 8000bb98 <_ZL10waitForAll>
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
    80002590:	bc8080e7          	jalr	-1080(ra) # 80006154 <_ZdlPv>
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
    800025dc:	b7c080e7          	jalr	-1156(ra) # 80006154 <_ZdlPv>
    800025e0:	00048513          	mv	a0,s1
    800025e4:	0000a097          	auipc	ra,0xa
    800025e8:	754080e7          	jalr	1876(ra) # 8000cd38 <_Unwind_Resume>
    waitForAll = new Semaphore(0);
    800025ec:	00050913          	mv	s2,a0
    800025f0:	00048513          	mv	a0,s1
    800025f4:	00004097          	auipc	ra,0x4
    800025f8:	b60080e7          	jalr	-1184(ra) # 80006154 <_ZdlPv>
    800025fc:	00090513          	mv	a0,s2
    80002600:	0000a097          	auipc	ra,0xa
    80002604:	738080e7          	jalr	1848(ra) # 8000cd38 <_Unwind_Resume>
    consumerThread = new ConsumerSync(data+threadNum);
    80002608:	00050493          	mv	s1,a0
    8000260c:	000b0513          	mv	a0,s6
    80002610:	00004097          	auipc	ra,0x4
    80002614:	b44080e7          	jalr	-1212(ra) # 80006154 <_ZdlPv>
    80002618:	00048513          	mv	a0,s1
    8000261c:	0000a097          	auipc	ra,0xa
    80002620:	71c080e7          	jalr	1820(ra) # 8000cd38 <_Unwind_Resume>
            threads[i] = new ProducerSync(data+i);
    80002624:	00050493          	mv	s1,a0
    80002628:	000c8513          	mv	a0,s9
    8000262c:	00004097          	auipc	ra,0x4
    80002630:	b28080e7          	jalr	-1240(ra) # 80006154 <_ZdlPv>
    80002634:	00048513          	mv	a0,s1
    80002638:	0000a097          	auipc	ra,0xa
    8000263c:	700080e7          	jalr	1792(ra) # 8000cd38 <_Unwind_Resume>
            threads[i] = new ProducerKeyboard(data+i);
    80002640:	00050493          	mv	s1,a0
    80002644:	000c8513          	mv	a0,s9
    80002648:	00004097          	auipc	ra,0x4
    8000264c:	b0c080e7          	jalr	-1268(ra) # 80006154 <_ZdlPv>
    80002650:	00048513          	mv	a0,s1
    80002654:	0000a097          	auipc	ra,0xa
    80002658:	6e4080e7          	jalr	1764(ra) # 8000cd38 <_Unwind_Resume>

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
    8000267c:	a04080e7          	jalr	-1532(ra) # 8000607c <_ZN6ThreadD1Ev>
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
    800026b8:	9c8080e7          	jalr	-1592(ra) # 8000607c <_ZN6ThreadD1Ev>
    800026bc:	00048513          	mv	a0,s1
    800026c0:	00004097          	auipc	ra,0x4
    800026c4:	a94080e7          	jalr	-1388(ra) # 80006154 <_ZdlPv>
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
    800026fc:	984080e7          	jalr	-1660(ra) # 8000607c <_ZN6ThreadD1Ev>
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
    80002738:	948080e7          	jalr	-1720(ra) # 8000607c <_ZN6ThreadD1Ev>
    8000273c:	00048513          	mv	a0,s1
    80002740:	00004097          	auipc	ra,0x4
    80002744:	a14080e7          	jalr	-1516(ra) # 80006154 <_ZdlPv>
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
    8000277c:	904080e7          	jalr	-1788(ra) # 8000607c <_ZN6ThreadD1Ev>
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
    800027b8:	8c8080e7          	jalr	-1848(ra) # 8000607c <_ZN6ThreadD1Ev>
    800027bc:	00048513          	mv	a0,s1
    800027c0:	00004097          	auipc	ra,0x4
    800027c4:	994080e7          	jalr	-1644(ra) # 80006154 <_ZdlPv>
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
    80002884:	754080e7          	jalr	1876(ra) # 80005fd4 <_Z4getcv>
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
    800028c4:	610080e7          	jalr	1552(ra) # 80005ed0 <_Z15thread_dispatchv>
    800028c8:	fb9ff06f          	j	80002880 <_ZL16producerKeyboardPv+0x20>
        }
    }

    threadEnd = 1;
    800028cc:	00100793          	li	a5,1
    800028d0:	00009717          	auipc	a4,0x9
    800028d4:	2cf72823          	sw	a5,720(a4) # 8000bba0 <_ZL9threadEnd>
    data->buffer->put('!');
    800028d8:	02100593          	li	a1,33
    800028dc:	0084b503          	ld	a0,8(s1)
    800028e0:	fffff097          	auipc	ra,0xfffff
    800028e4:	90c080e7          	jalr	-1780(ra) # 800011ec <_ZN6Buffer3putEi>

    sem_signal(data->wait);
    800028e8:	0104b503          	ld	a0,16(s1)
    800028ec:	00003097          	auipc	ra,0x3
    800028f0:	69c080e7          	jalr	1692(ra) # 80005f88 <_Z10sem_signalP4_sem>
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
    80002930:	2747a783          	lw	a5,628(a5) # 8000bba0 <_ZL9threadEnd>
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
    80002970:	564080e7          	jalr	1380(ra) # 80005ed0 <_Z15thread_dispatchv>
    80002974:	fb9ff06f          	j	8000292c <_ZL8producerPv+0x20>
        }
    }

    sem_signal(data->wait);
    80002978:	0104b503          	ld	a0,16(s1)
    8000297c:	00003097          	auipc	ra,0x3
    80002980:	60c080e7          	jalr	1548(ra) # 80005f88 <_Z10sem_signalP4_sem>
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
    800029c4:	1e07a783          	lw	a5,480(a5) # 8000bba0 <_ZL9threadEnd>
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
    800029e8:	61c080e7          	jalr	1564(ra) # 80006000 <_Z4putcc>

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
    80002a14:	5f0080e7          	jalr	1520(ra) # 80006000 <_Z4putcc>
    80002a18:	fa9ff06f          	j	800029c0 <_ZL8consumerPv+0x24>
            thread_dispatch();
    80002a1c:	00003097          	auipc	ra,0x3
    80002a20:	4b4080e7          	jalr	1204(ra) # 80005ed0 <_Z15thread_dispatchv>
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
    80002a3c:	5c8080e7          	jalr	1480(ra) # 80006000 <_Z4putcc>
    while (data->buffer->getCnt() > 0) {
    80002a40:	00893503          	ld	a0,8(s2)
    80002a44:	fffff097          	auipc	ra,0xfffff
    80002a48:	8c4080e7          	jalr	-1852(ra) # 80001308 <_ZN6Buffer6getCntEv>
    80002a4c:	fca04ee3          	bgtz	a0,80002a28 <_ZL8consumerPv+0x8c>
    }

    sem_signal(data->wait);
    80002a50:	01093503          	ld	a0,16(s2)
    80002a54:	00003097          	auipc	ra,0x3
    80002a58:	534080e7          	jalr	1332(ra) # 80005f88 <_Z10sem_signalP4_sem>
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
    80002aac:	00001097          	auipc	ra,0x1
    80002ab0:	b48080e7          	jalr	-1208(ra) # 800035f4 <_Z11printStringPKc>
    getString(input, 30);
    80002ab4:	01e00593          	li	a1,30
    80002ab8:	fa040513          	addi	a0,s0,-96
    80002abc:	00001097          	auipc	ra,0x1
    80002ac0:	bc0080e7          	jalr	-1088(ra) # 8000367c <_Z9getStringPci>
    threadNum = stringToInt(input);
    80002ac4:	fa040513          	addi	a0,s0,-96
    80002ac8:	00001097          	auipc	ra,0x1
    80002acc:	c8c080e7          	jalr	-884(ra) # 80003754 <_Z11stringToIntPKc>
    80002ad0:	00050913          	mv	s2,a0
    printString("Unesite velicinu bafera?\n");
    80002ad4:	00006517          	auipc	a0,0x6
    80002ad8:	58450513          	addi	a0,a0,1412 # 80009058 <CONSOLE_STATUS+0x48>
    80002adc:	00001097          	auipc	ra,0x1
    80002ae0:	b18080e7          	jalr	-1256(ra) # 800035f4 <_Z11printStringPKc>
    getString(input, 30);
    80002ae4:	01e00593          	li	a1,30
    80002ae8:	fa040513          	addi	a0,s0,-96
    80002aec:	00001097          	auipc	ra,0x1
    80002af0:	b90080e7          	jalr	-1136(ra) # 8000367c <_Z9getStringPci>
    n = stringToInt(input);
    80002af4:	fa040513          	addi	a0,s0,-96
    80002af8:	00001097          	auipc	ra,0x1
    80002afc:	c5c080e7          	jalr	-932(ra) # 80003754 <_Z11stringToIntPKc>
    80002b00:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca "); printInt(threadNum);
    80002b04:	00006517          	auipc	a0,0x6
    80002b08:	57450513          	addi	a0,a0,1396 # 80009078 <CONSOLE_STATUS+0x68>
    80002b0c:	00001097          	auipc	ra,0x1
    80002b10:	ae8080e7          	jalr	-1304(ra) # 800035f4 <_Z11printStringPKc>
    80002b14:	00000613          	li	a2,0
    80002b18:	00a00593          	li	a1,10
    80002b1c:	00090513          	mv	a0,s2
    80002b20:	00001097          	auipc	ra,0x1
    80002b24:	c84080e7          	jalr	-892(ra) # 800037a4 <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    80002b28:	00006517          	auipc	a0,0x6
    80002b2c:	56850513          	addi	a0,a0,1384 # 80009090 <CONSOLE_STATUS+0x80>
    80002b30:	00001097          	auipc	ra,0x1
    80002b34:	ac4080e7          	jalr	-1340(ra) # 800035f4 <_Z11printStringPKc>
    80002b38:	00000613          	li	a2,0
    80002b3c:	00a00593          	li	a1,10
    80002b40:	00048513          	mv	a0,s1
    80002b44:	00001097          	auipc	ra,0x1
    80002b48:	c60080e7          	jalr	-928(ra) # 800037a4 <_Z8printIntiii>
    printString(".\n");
    80002b4c:	00006517          	auipc	a0,0x6
    80002b50:	55c50513          	addi	a0,a0,1372 # 800090a8 <CONSOLE_STATUS+0x98>
    80002b54:	00001097          	auipc	ra,0x1
    80002b58:	aa0080e7          	jalr	-1376(ra) # 800035f4 <_Z11printStringPKc>
    if(threadNum > n) {
    80002b5c:	0324c463          	blt	s1,s2,80002b84 <_Z22producerConsumer_C_APIv+0x10c>
    } else if (threadNum < 1) {
    80002b60:	03205c63          	blez	s2,80002b98 <_Z22producerConsumer_C_APIv+0x120>
    Buffer *buffer = new Buffer(n);
    80002b64:	03800513          	li	a0,56
    80002b68:	00003097          	auipc	ra,0x3
    80002b6c:	59c080e7          	jalr	1436(ra) # 80006104 <_Znwm>
    80002b70:	00050a13          	mv	s4,a0
    80002b74:	00048593          	mv	a1,s1
    80002b78:	ffffe097          	auipc	ra,0xffffe
    80002b7c:	5d8080e7          	jalr	1496(ra) # 80001150 <_ZN6BufferC1Ei>
    80002b80:	0300006f          	j	80002bb0 <_Z22producerConsumer_C_APIv+0x138>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80002b84:	00006517          	auipc	a0,0x6
    80002b88:	52c50513          	addi	a0,a0,1324 # 800090b0 <CONSOLE_STATUS+0xa0>
    80002b8c:	00001097          	auipc	ra,0x1
    80002b90:	a68080e7          	jalr	-1432(ra) # 800035f4 <_Z11printStringPKc>
        return;
    80002b94:	0140006f          	j	80002ba8 <_Z22producerConsumer_C_APIv+0x130>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80002b98:	00006517          	auipc	a0,0x6
    80002b9c:	55850513          	addi	a0,a0,1368 # 800090f0 <CONSOLE_STATUS+0xe0>
    80002ba0:	00001097          	auipc	ra,0x1
    80002ba4:	a54080e7          	jalr	-1452(ra) # 800035f4 <_Z11printStringPKc>
        return;
    80002ba8:	000b0113          	mv	sp,s6
    80002bac:	1500006f          	j	80002cfc <_Z22producerConsumer_C_APIv+0x284>
    sem_open(&waitForAll, 0);
    80002bb0:	00000593          	li	a1,0
    80002bb4:	00009517          	auipc	a0,0x9
    80002bb8:	ff450513          	addi	a0,a0,-12 # 8000bba8 <_ZL10waitForAll>
    80002bbc:	00003097          	auipc	ra,0x3
    80002bc0:	338080e7          	jalr	824(ra) # 80005ef4 <_Z8sem_openPP4_semj>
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
    80002c14:	f9873703          	ld	a4,-104(a4) # 8000bba8 <_ZL10waitForAll>
    80002c18:	00e7b823          	sd	a4,16(a5)
    thread_create(&consumerThread, consumer, data + threadNum);
    80002c1c:	00078613          	mv	a2,a5
    80002c20:	00000597          	auipc	a1,0x0
    80002c24:	d7c58593          	addi	a1,a1,-644 # 8000299c <_ZL8consumerPv>
    80002c28:	f9840513          	addi	a0,s0,-104
    80002c2c:	00003097          	auipc	ra,0x3
    80002c30:	1f8080e7          	jalr	504(ra) # 80005e24 <_Z13thread_createPP7_threadPFvPvES2_>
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
    80002c58:	1d0080e7          	jalr	464(ra) # 80005e24 <_Z13thread_createPP7_threadPFvPvES2_>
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
    80002c80:	f2c73703          	ld	a4,-212(a4) # 8000bba8 <_ZL10waitForAll>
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
    80002ca8:	22c080e7          	jalr	556(ra) # 80005ed0 <_Z15thread_dispatchv>
    for (int i = 0; i <= threadNum; i++) {
    80002cac:	00000493          	li	s1,0
    80002cb0:	0180006f          	j	80002cc8 <_Z22producerConsumer_C_APIv+0x250>
        sem_wait(waitForAll);
    80002cb4:	00009517          	auipc	a0,0x9
    80002cb8:	ef453503          	ld	a0,-268(a0) # 8000bba8 <_ZL10waitForAll>
    80002cbc:	00003097          	auipc	ra,0x3
    80002cc0:	29c080e7          	jalr	668(ra) # 80005f58 <_Z8sem_waitP4_sem>
    for (int i = 0; i <= threadNum; i++) {
    80002cc4:	0014849b          	addiw	s1,s1,1
    80002cc8:	fe9956e3          	bge	s2,s1,80002cb4 <_Z22producerConsumer_C_APIv+0x23c>
    sem_close(waitForAll);
    80002ccc:	00009517          	auipc	a0,0x9
    80002cd0:	edc53503          	ld	a0,-292(a0) # 8000bba8 <_ZL10waitForAll>
    80002cd4:	00003097          	auipc	ra,0x3
    80002cd8:	254080e7          	jalr	596(ra) # 80005f28 <_Z9sem_closeP4_sem>
    delete buffer;
    80002cdc:	000a0e63          	beqz	s4,80002cf8 <_Z22producerConsumer_C_APIv+0x280>
    80002ce0:	000a0513          	mv	a0,s4
    80002ce4:	ffffe097          	auipc	ra,0xffffe
    80002ce8:	6ac080e7          	jalr	1708(ra) # 80001390 <_ZN6BufferD1Ev>
    80002cec:	000a0513          	mv	a0,s4
    80002cf0:	00003097          	auipc	ra,0x3
    80002cf4:	464080e7          	jalr	1124(ra) # 80006154 <_ZdlPv>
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
    80002d34:	424080e7          	jalr	1060(ra) # 80006154 <_ZdlPv>
    80002d38:	00048513          	mv	a0,s1
    80002d3c:	0000a097          	auipc	ra,0xa
    80002d40:	ffc080e7          	jalr	-4(ra) # 8000cd38 <_Unwind_Resume>

0000000080002d44 <_Z18get_thread_id_testv>:
            }
            finished++;
        }
};

void get_thread_id_test(){
    80002d44:	fd010113          	addi	sp,sp,-48
    80002d48:	02113423          	sd	ra,40(sp)
    80002d4c:	02813023          	sd	s0,32(sp)
    80002d50:	00913c23          	sd	s1,24(sp)
    80002d54:	01213823          	sd	s2,16(sp)
    80002d58:	01313423          	sd	s3,8(sp)
    80002d5c:	03010413          	addi	s0,sp,48
    printString("Pocetak cpp testa za threadID\n");
    80002d60:	00006517          	auipc	a0,0x6
    80002d64:	4d050513          	addi	a0,a0,1232 # 80009230 <_ZTV12ConsumerSync+0x48>
    80002d68:	00001097          	auipc	ra,0x1
    80002d6c:	88c080e7          	jalr	-1908(ra) # 800035f4 <_Z11printStringPKc>

    Thread *a=new Test("A");
    80002d70:	02800513          	li	a0,40
    80002d74:	00003097          	auipc	ra,0x3
    80002d78:	390080e7          	jalr	912(ra) # 80006104 <_Znwm>
    80002d7c:	00050993          	mv	s3,a0
        Test(const char *identifikator):identifikator(identifikator){}
    80002d80:	00003097          	auipc	ra,0x3
    80002d84:	4d4080e7          	jalr	1236(ra) # 80006254 <_ZN6ThreadC1Ev>
    80002d88:	00006797          	auipc	a5,0x6
    80002d8c:	51078793          	addi	a5,a5,1296 # 80009298 <_ZTV4Test+0x10>
    80002d90:	00f9b023          	sd	a5,0(s3)
    80002d94:	00006797          	auipc	a5,0x6
    80002d98:	4bc78793          	addi	a5,a5,1212 # 80009250 <_ZTV12ConsumerSync+0x68>
    80002d9c:	02f9b023          	sd	a5,32(s3)
    Thread *b=new Test("B");
    80002da0:	02800513          	li	a0,40
    80002da4:	00003097          	auipc	ra,0x3
    80002da8:	360080e7          	jalr	864(ra) # 80006104 <_Znwm>
    80002dac:	00050913          	mv	s2,a0
        Test(const char *identifikator):identifikator(identifikator){}
    80002db0:	00003097          	auipc	ra,0x3
    80002db4:	4a4080e7          	jalr	1188(ra) # 80006254 <_ZN6ThreadC1Ev>
    80002db8:	00006797          	auipc	a5,0x6
    80002dbc:	4e078793          	addi	a5,a5,1248 # 80009298 <_ZTV4Test+0x10>
    80002dc0:	00f93023          	sd	a5,0(s2)
    80002dc4:	00006797          	auipc	a5,0x6
    80002dc8:	49478793          	addi	a5,a5,1172 # 80009258 <_ZTV12ConsumerSync+0x70>
    80002dcc:	02f93023          	sd	a5,32(s2)
    Thread *c=new Test("C");
    80002dd0:	02800513          	li	a0,40
    80002dd4:	00003097          	auipc	ra,0x3
    80002dd8:	330080e7          	jalr	816(ra) # 80006104 <_Znwm>
    80002ddc:	00050493          	mv	s1,a0
        Test(const char *identifikator):identifikator(identifikator){}
    80002de0:	00003097          	auipc	ra,0x3
    80002de4:	474080e7          	jalr	1140(ra) # 80006254 <_ZN6ThreadC1Ev>
    80002de8:	00006797          	auipc	a5,0x6
    80002dec:	4b078793          	addi	a5,a5,1200 # 80009298 <_ZTV4Test+0x10>
    80002df0:	00f4b023          	sd	a5,0(s1)
    80002df4:	00006797          	auipc	a5,0x6
    80002df8:	46c78793          	addi	a5,a5,1132 # 80009260 <_ZTV12ConsumerSync+0x78>
    80002dfc:	02f4b023          	sd	a5,32(s1)

    a->start();
    80002e00:	00098513          	mv	a0,s3
    80002e04:	00003097          	auipc	ra,0x3
    80002e08:	488080e7          	jalr	1160(ra) # 8000628c <_ZN6Thread5startEv>
    b->start();
    80002e0c:	00090513          	mv	a0,s2
    80002e10:	00003097          	auipc	ra,0x3
    80002e14:	47c080e7          	jalr	1148(ra) # 8000628c <_ZN6Thread5startEv>
    c->start();
    80002e18:	00048513          	mv	a0,s1
    80002e1c:	00003097          	auipc	ra,0x3
    80002e20:	470080e7          	jalr	1136(ra) # 8000628c <_ZN6Thread5startEv>
    80002e24:	00c0006f          	j	80002e30 <_Z18get_thread_id_testv+0xec>

    while (finished!=3)
    {
        Thread::dispatch();
    80002e28:	00003097          	auipc	ra,0x3
    80002e2c:	498080e7          	jalr	1176(ra) # 800062c0 <_ZN6Thread8dispatchEv>
    while (finished!=3)
    80002e30:	00009717          	auipc	a4,0x9
    80002e34:	d8072703          	lw	a4,-640(a4) # 8000bbb0 <_ZL8finished>
    80002e38:	00300793          	li	a5,3
    80002e3c:	fef716e3          	bne	a4,a5,80002e28 <_Z18get_thread_id_testv+0xe4>
    }
    
    delete a;
    80002e40:	00098a63          	beqz	s3,80002e54 <_Z18get_thread_id_testv+0x110>
    80002e44:	0009b783          	ld	a5,0(s3)
    80002e48:	0107b783          	ld	a5,16(a5)
    80002e4c:	00098513          	mv	a0,s3
    80002e50:	000780e7          	jalr	a5
    delete b;
    80002e54:	00090a63          	beqz	s2,80002e68 <_Z18get_thread_id_testv+0x124>
    80002e58:	00093783          	ld	a5,0(s2)
    80002e5c:	0107b783          	ld	a5,16(a5)
    80002e60:	00090513          	mv	a0,s2
    80002e64:	000780e7          	jalr	a5
    delete c;
    80002e68:	00048a63          	beqz	s1,80002e7c <_Z18get_thread_id_testv+0x138>
    80002e6c:	0004b783          	ld	a5,0(s1)
    80002e70:	0107b783          	ld	a5,16(a5)
    80002e74:	00048513          	mv	a0,s1
    80002e78:	000780e7          	jalr	a5

    printString("Zavrsetak testa thread id CPP\n");
    80002e7c:	00006517          	auipc	a0,0x6
    80002e80:	3ec50513          	addi	a0,a0,1004 # 80009268 <_ZTV12ConsumerSync+0x80>
    80002e84:	00000097          	auipc	ra,0x0
    80002e88:	770080e7          	jalr	1904(ra) # 800035f4 <_Z11printStringPKc>

    80002e8c:	02813083          	ld	ra,40(sp)
    80002e90:	02013403          	ld	s0,32(sp)
    80002e94:	01813483          	ld	s1,24(sp)
    80002e98:	01013903          	ld	s2,16(sp)
    80002e9c:	00813983          	ld	s3,8(sp)
    80002ea0:	03010113          	addi	sp,sp,48
    80002ea4:	00008067          	ret
    Thread *a=new Test("A");
    80002ea8:	00050493          	mv	s1,a0
    80002eac:	00098513          	mv	a0,s3
    80002eb0:	00003097          	auipc	ra,0x3
    80002eb4:	2a4080e7          	jalr	676(ra) # 80006154 <_ZdlPv>
    80002eb8:	00048513          	mv	a0,s1
    80002ebc:	0000a097          	auipc	ra,0xa
    80002ec0:	e7c080e7          	jalr	-388(ra) # 8000cd38 <_Unwind_Resume>
    Thread *b=new Test("B");
    80002ec4:	00050493          	mv	s1,a0
    80002ec8:	00090513          	mv	a0,s2
    80002ecc:	00003097          	auipc	ra,0x3
    80002ed0:	288080e7          	jalr	648(ra) # 80006154 <_ZdlPv>
    80002ed4:	00048513          	mv	a0,s1
    80002ed8:	0000a097          	auipc	ra,0xa
    80002edc:	e60080e7          	jalr	-416(ra) # 8000cd38 <_Unwind_Resume>
    Thread *c=new Test("C");
    80002ee0:	00050913          	mv	s2,a0
    80002ee4:	00048513          	mv	a0,s1
    80002ee8:	00003097          	auipc	ra,0x3
    80002eec:	26c080e7          	jalr	620(ra) # 80006154 <_ZdlPv>
    80002ef0:	00090513          	mv	a0,s2
    80002ef4:	0000a097          	auipc	ra,0xa
    80002ef8:	e44080e7          	jalr	-444(ra) # 8000cd38 <_Unwind_Resume>

0000000080002efc <_ZN4TestD1Ev>:
class Test: public Thread{
    80002efc:	ff010113          	addi	sp,sp,-16
    80002f00:	00113423          	sd	ra,8(sp)
    80002f04:	00813023          	sd	s0,0(sp)
    80002f08:	01010413          	addi	s0,sp,16
    80002f0c:	00006797          	auipc	a5,0x6
    80002f10:	38c78793          	addi	a5,a5,908 # 80009298 <_ZTV4Test+0x10>
    80002f14:	00f53023          	sd	a5,0(a0)
    80002f18:	00003097          	auipc	ra,0x3
    80002f1c:	164080e7          	jalr	356(ra) # 8000607c <_ZN6ThreadD1Ev>
    80002f20:	00813083          	ld	ra,8(sp)
    80002f24:	00013403          	ld	s0,0(sp)
    80002f28:	01010113          	addi	sp,sp,16
    80002f2c:	00008067          	ret

0000000080002f30 <_ZN4TestD0Ev>:
    80002f30:	fe010113          	addi	sp,sp,-32
    80002f34:	00113c23          	sd	ra,24(sp)
    80002f38:	00813823          	sd	s0,16(sp)
    80002f3c:	00913423          	sd	s1,8(sp)
    80002f40:	02010413          	addi	s0,sp,32
    80002f44:	00050493          	mv	s1,a0
    80002f48:	00006797          	auipc	a5,0x6
    80002f4c:	35078793          	addi	a5,a5,848 # 80009298 <_ZTV4Test+0x10>
    80002f50:	00f53023          	sd	a5,0(a0)
    80002f54:	00003097          	auipc	ra,0x3
    80002f58:	128080e7          	jalr	296(ra) # 8000607c <_ZN6ThreadD1Ev>
    80002f5c:	00048513          	mv	a0,s1
    80002f60:	00003097          	auipc	ra,0x3
    80002f64:	1f4080e7          	jalr	500(ra) # 80006154 <_ZdlPv>
    80002f68:	01813083          	ld	ra,24(sp)
    80002f6c:	01013403          	ld	s0,16(sp)
    80002f70:	00813483          	ld	s1,8(sp)
    80002f74:	02010113          	addi	sp,sp,32
    80002f78:	00008067          	ret

0000000080002f7c <_ZN4Test3runEv>:
        virtual void run()override{
    80002f7c:	fd010113          	addi	sp,sp,-48
    80002f80:	02113423          	sd	ra,40(sp)
    80002f84:	02813023          	sd	s0,32(sp)
    80002f88:	00913c23          	sd	s1,24(sp)
    80002f8c:	01213823          	sd	s2,16(sp)
    80002f90:	01313423          	sd	s3,8(sp)
    80002f94:	01413023          	sd	s4,0(sp)
    80002f98:	03010413          	addi	s0,sp,48
    80002f9c:	00050a13          	mv	s4,a0
            int id=getThreadId();
    80002fa0:	00003097          	auipc	ra,0x3
    80002fa4:	444080e7          	jalr	1092(ra) # 800063e4 <_ZN6Thread11getThreadIdEv>
    80002fa8:	00050993          	mv	s3,a0
            for(int i=0;i<10;i++){
    80002fac:	00000913          	li	s2,0
    80002fb0:	0380006f          	j	80002fe8 <_ZN4Test3runEv+0x6c>
                    for(int k=0;k<30000;k++);
    80002fb4:	0017071b          	addiw	a4,a4,1
    80002fb8:	000077b7          	lui	a5,0x7
    80002fbc:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80002fc0:	fee7dae3          	bge	a5,a4,80002fb4 <_ZN4Test3runEv+0x38>
                    dispatch();
    80002fc4:	00003097          	auipc	ra,0x3
    80002fc8:	2fc080e7          	jalr	764(ra) # 800062c0 <_ZN6Thread8dispatchEv>
                for(int j=0;j<10000;j++){
    80002fcc:	0014849b          	addiw	s1,s1,1
    80002fd0:	000027b7          	lui	a5,0x2
    80002fd4:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80002fd8:	0097c663          	blt	a5,s1,80002fe4 <_ZN4Test3runEv+0x68>
                    for(int k=0;k<30000;k++);
    80002fdc:	00000713          	li	a4,0
    80002fe0:	fd9ff06f          	j	80002fb8 <_ZN4Test3runEv+0x3c>
            for(int i=0;i<10;i++){
    80002fe4:	0019091b          	addiw	s2,s2,1
    80002fe8:	00900793          	li	a5,9
    80002fec:	0527ce63          	blt	a5,s2,80003048 <_ZN4Test3runEv+0xcc>
                printString("Hello from ");
    80002ff0:	00006517          	auipc	a0,0x6
    80002ff4:	22050513          	addi	a0,a0,544 # 80009210 <_ZTV12ConsumerSync+0x28>
    80002ff8:	00000097          	auipc	ra,0x0
    80002ffc:	5fc080e7          	jalr	1532(ra) # 800035f4 <_Z11printStringPKc>
                printString(identifikator);
    80003000:	020a3503          	ld	a0,32(s4)
    80003004:	00000097          	auipc	ra,0x0
    80003008:	5f0080e7          	jalr	1520(ra) # 800035f4 <_Z11printStringPKc>
                printString(" my id is: ");
    8000300c:	00006517          	auipc	a0,0x6
    80003010:	21450513          	addi	a0,a0,532 # 80009220 <_ZTV12ConsumerSync+0x38>
    80003014:	00000097          	auipc	ra,0x0
    80003018:	5e0080e7          	jalr	1504(ra) # 800035f4 <_Z11printStringPKc>
                printInt(id);
    8000301c:	00000613          	li	a2,0
    80003020:	00a00593          	li	a1,10
    80003024:	00098513          	mv	a0,s3
    80003028:	00000097          	auipc	ra,0x0
    8000302c:	77c080e7          	jalr	1916(ra) # 800037a4 <_Z8printIntiii>
                printString("\n");
    80003030:	00006517          	auipc	a0,0x6
    80003034:	6b850513          	addi	a0,a0,1720 # 800096e8 <_ZTV7WorkerD+0x168>
    80003038:	00000097          	auipc	ra,0x0
    8000303c:	5bc080e7          	jalr	1468(ra) # 800035f4 <_Z11printStringPKc>
                for(int j=0;j<10000;j++){
    80003040:	00000493          	li	s1,0
    80003044:	f8dff06f          	j	80002fd0 <_ZN4Test3runEv+0x54>
            finished++;
    80003048:	00009717          	auipc	a4,0x9
    8000304c:	b6870713          	addi	a4,a4,-1176 # 8000bbb0 <_ZL8finished>
    80003050:	00072783          	lw	a5,0(a4)
    80003054:	0017879b          	addiw	a5,a5,1
    80003058:	00f72023          	sw	a5,0(a4)
        }
    8000305c:	02813083          	ld	ra,40(sp)
    80003060:	02013403          	ld	s0,32(sp)
    80003064:	01813483          	ld	s1,24(sp)
    80003068:	01013903          	ld	s2,16(sp)
    8000306c:	00813983          	ld	s3,8(sp)
    80003070:	00013a03          	ld	s4,0(sp)
    80003074:	03010113          	addi	sp,sp,48
    80003078:	00008067          	ret

000000008000307c <_Z16thread_join_testv>:
            }
            printString("Thread C ended!\n");
        }
};

void thread_join_test(){
    8000307c:	fe010113          	addi	sp,sp,-32
    80003080:	00113c23          	sd	ra,24(sp)
    80003084:	00813823          	sd	s0,16(sp)
    80003088:	00913423          	sd	s1,8(sp)
    8000308c:	01213023          	sd	s2,0(sp)
    80003090:	02010413          	addi	s0,sp,32

    threads[0] = new A();
    80003094:	02000513          	li	a0,32
    80003098:	00003097          	auipc	ra,0x3
    8000309c:	06c080e7          	jalr	108(ra) # 80006104 <_Znwm>
    800030a0:	00050493          	mv	s1,a0
    800030a4:	00053023          	sd	zero,0(a0)
    800030a8:	00053423          	sd	zero,8(a0)
    800030ac:	00053823          	sd	zero,16(a0)
    800030b0:	00053c23          	sd	zero,24(a0)
class A: public Thread {
    800030b4:	00003097          	auipc	ra,0x3
    800030b8:	1a0080e7          	jalr	416(ra) # 80006254 <_ZN6ThreadC1Ev>
    800030bc:	00006797          	auipc	a5,0x6
    800030c0:	2dc78793          	addi	a5,a5,732 # 80009398 <_ZTV1A+0x10>
    800030c4:	00f4b023          	sd	a5,0(s1)
    threads[0] = new A();
    800030c8:	00009797          	auipc	a5,0x9
    800030cc:	b697bc23          	sd	s1,-1160(a5) # 8000bc40 <threads>
    threads[1] = new B();
    800030d0:	02000513          	li	a0,32
    800030d4:	00003097          	auipc	ra,0x3
    800030d8:	030080e7          	jalr	48(ra) # 80006104 <_Znwm>
    800030dc:	00050493          	mv	s1,a0
    800030e0:	00053023          	sd	zero,0(a0)
    800030e4:	00053423          	sd	zero,8(a0)
    800030e8:	00053823          	sd	zero,16(a0)
    800030ec:	00053c23          	sd	zero,24(a0)
class B: public Thread {
    800030f0:	00003097          	auipc	ra,0x3
    800030f4:	164080e7          	jalr	356(ra) # 80006254 <_ZN6ThreadC1Ev>
    800030f8:	00006797          	auipc	a5,0x6
    800030fc:	2c878793          	addi	a5,a5,712 # 800093c0 <_ZTV1B+0x10>
    80003100:	00f4b023          	sd	a5,0(s1)
    threads[1] = new B();
    80003104:	00009797          	auipc	a5,0x9
    80003108:	b497b223          	sd	s1,-1212(a5) # 8000bc48 <threads+0x8>
    threads[2] = new C();
    8000310c:	02000513          	li	a0,32
    80003110:	00003097          	auipc	ra,0x3
    80003114:	ff4080e7          	jalr	-12(ra) # 80006104 <_Znwm>
    80003118:	00050493          	mv	s1,a0
    8000311c:	00053023          	sd	zero,0(a0)
    80003120:	00053423          	sd	zero,8(a0)
    80003124:	00053823          	sd	zero,16(a0)
    80003128:	00053c23          	sd	zero,24(a0)
class C: public Thread {
    8000312c:	00003097          	auipc	ra,0x3
    80003130:	128080e7          	jalr	296(ra) # 80006254 <_ZN6ThreadC1Ev>
    80003134:	00006797          	auipc	a5,0x6
    80003138:	2b478793          	addi	a5,a5,692 # 800093e8 <_ZTV1C+0x10>
    8000313c:	00f4b023          	sd	a5,0(s1)
    threads[2] = new C();
    80003140:	00009797          	auipc	a5,0x9
    80003144:	b097b823          	sd	s1,-1264(a5) # 8000bc50 <threads+0x10>

    for (int i = 0; i < 3; i++) threads[i]->start();
    80003148:	00000493          	li	s1,0
    8000314c:	0240006f          	j	80003170 <_Z16thread_join_testv+0xf4>
    80003150:	00349713          	slli	a4,s1,0x3
    80003154:	00009797          	auipc	a5,0x9
    80003158:	aec78793          	addi	a5,a5,-1300 # 8000bc40 <threads>
    8000315c:	00e787b3          	add	a5,a5,a4
    80003160:	0007b503          	ld	a0,0(a5)
    80003164:	00003097          	auipc	ra,0x3
    80003168:	128080e7          	jalr	296(ra) # 8000628c <_ZN6Thread5startEv>
    8000316c:	0014849b          	addiw	s1,s1,1
    80003170:	00200793          	li	a5,2
    80003174:	fc97dee3          	bge	a5,s1,80003150 <_Z16thread_join_testv+0xd4>

    // C se završava prva, A i B je čekaju.
    // Kad se A završi, znači i C i B su već gotove.
    threads[0]->join();
    80003178:	00009517          	auipc	a0,0x9
    8000317c:	ac853503          	ld	a0,-1336(a0) # 8000bc40 <threads>
    80003180:	00003097          	auipc	ra,0x3
    80003184:	28c080e7          	jalr	652(ra) # 8000640c <_ZN6Thread4joinEv>

    printString("All threads finished!\n");
    80003188:	00006517          	auipc	a0,0x6
    8000318c:	1e850513          	addi	a0,a0,488 # 80009370 <_ZTV4Test+0xe8>
    80003190:	00000097          	auipc	ra,0x0
    80003194:	464080e7          	jalr	1124(ra) # 800035f4 <_Z11printStringPKc>
}
    80003198:	01813083          	ld	ra,24(sp)
    8000319c:	01013403          	ld	s0,16(sp)
    800031a0:	00813483          	ld	s1,8(sp)
    800031a4:	00013903          	ld	s2,0(sp)
    800031a8:	02010113          	addi	sp,sp,32
    800031ac:	00008067          	ret
    threads[0] = new A();
    800031b0:	00050913          	mv	s2,a0
    800031b4:	00048513          	mv	a0,s1
    800031b8:	00003097          	auipc	ra,0x3
    800031bc:	f9c080e7          	jalr	-100(ra) # 80006154 <_ZdlPv>
    800031c0:	00090513          	mv	a0,s2
    800031c4:	0000a097          	auipc	ra,0xa
    800031c8:	b74080e7          	jalr	-1164(ra) # 8000cd38 <_Unwind_Resume>
    threads[1] = new B();
    800031cc:	00050913          	mv	s2,a0
    800031d0:	00048513          	mv	a0,s1
    800031d4:	00003097          	auipc	ra,0x3
    800031d8:	f80080e7          	jalr	-128(ra) # 80006154 <_ZdlPv>
    800031dc:	00090513          	mv	a0,s2
    800031e0:	0000a097          	auipc	ra,0xa
    800031e4:	b58080e7          	jalr	-1192(ra) # 8000cd38 <_Unwind_Resume>
    threads[2] = new C();
    800031e8:	00050913          	mv	s2,a0
    800031ec:	00048513          	mv	a0,s1
    800031f0:	00003097          	auipc	ra,0x3
    800031f4:	f64080e7          	jalr	-156(ra) # 80006154 <_ZdlPv>
    800031f8:	00090513          	mv	a0,s2
    800031fc:	0000a097          	auipc	ra,0xa
    80003200:	b3c080e7          	jalr	-1220(ra) # 8000cd38 <_Unwind_Resume>

0000000080003204 <_ZN1AD1Ev>:
class A: public Thread {
    80003204:	ff010113          	addi	sp,sp,-16
    80003208:	00113423          	sd	ra,8(sp)
    8000320c:	00813023          	sd	s0,0(sp)
    80003210:	01010413          	addi	s0,sp,16
    80003214:	00006797          	auipc	a5,0x6
    80003218:	18478793          	addi	a5,a5,388 # 80009398 <_ZTV1A+0x10>
    8000321c:	00f53023          	sd	a5,0(a0)
    80003220:	00003097          	auipc	ra,0x3
    80003224:	e5c080e7          	jalr	-420(ra) # 8000607c <_ZN6ThreadD1Ev>
    80003228:	00813083          	ld	ra,8(sp)
    8000322c:	00013403          	ld	s0,0(sp)
    80003230:	01010113          	addi	sp,sp,16
    80003234:	00008067          	ret

0000000080003238 <_ZN1AD0Ev>:
    80003238:	fe010113          	addi	sp,sp,-32
    8000323c:	00113c23          	sd	ra,24(sp)
    80003240:	00813823          	sd	s0,16(sp)
    80003244:	00913423          	sd	s1,8(sp)
    80003248:	02010413          	addi	s0,sp,32
    8000324c:	00050493          	mv	s1,a0
    80003250:	00006797          	auipc	a5,0x6
    80003254:	14878793          	addi	a5,a5,328 # 80009398 <_ZTV1A+0x10>
    80003258:	00f53023          	sd	a5,0(a0)
    8000325c:	00003097          	auipc	ra,0x3
    80003260:	e20080e7          	jalr	-480(ra) # 8000607c <_ZN6ThreadD1Ev>
    80003264:	00048513          	mv	a0,s1
    80003268:	00003097          	auipc	ra,0x3
    8000326c:	eec080e7          	jalr	-276(ra) # 80006154 <_ZdlPv>
    80003270:	01813083          	ld	ra,24(sp)
    80003274:	01013403          	ld	s0,16(sp)
    80003278:	00813483          	ld	s1,8(sp)
    8000327c:	02010113          	addi	sp,sp,32
    80003280:	00008067          	ret

0000000080003284 <_ZN1BD1Ev>:
class B: public Thread {
    80003284:	ff010113          	addi	sp,sp,-16
    80003288:	00113423          	sd	ra,8(sp)
    8000328c:	00813023          	sd	s0,0(sp)
    80003290:	01010413          	addi	s0,sp,16
    80003294:	00006797          	auipc	a5,0x6
    80003298:	12c78793          	addi	a5,a5,300 # 800093c0 <_ZTV1B+0x10>
    8000329c:	00f53023          	sd	a5,0(a0)
    800032a0:	00003097          	auipc	ra,0x3
    800032a4:	ddc080e7          	jalr	-548(ra) # 8000607c <_ZN6ThreadD1Ev>
    800032a8:	00813083          	ld	ra,8(sp)
    800032ac:	00013403          	ld	s0,0(sp)
    800032b0:	01010113          	addi	sp,sp,16
    800032b4:	00008067          	ret

00000000800032b8 <_ZN1BD0Ev>:
    800032b8:	fe010113          	addi	sp,sp,-32
    800032bc:	00113c23          	sd	ra,24(sp)
    800032c0:	00813823          	sd	s0,16(sp)
    800032c4:	00913423          	sd	s1,8(sp)
    800032c8:	02010413          	addi	s0,sp,32
    800032cc:	00050493          	mv	s1,a0
    800032d0:	00006797          	auipc	a5,0x6
    800032d4:	0f078793          	addi	a5,a5,240 # 800093c0 <_ZTV1B+0x10>
    800032d8:	00f53023          	sd	a5,0(a0)
    800032dc:	00003097          	auipc	ra,0x3
    800032e0:	da0080e7          	jalr	-608(ra) # 8000607c <_ZN6ThreadD1Ev>
    800032e4:	00048513          	mv	a0,s1
    800032e8:	00003097          	auipc	ra,0x3
    800032ec:	e6c080e7          	jalr	-404(ra) # 80006154 <_ZdlPv>
    800032f0:	01813083          	ld	ra,24(sp)
    800032f4:	01013403          	ld	s0,16(sp)
    800032f8:	00813483          	ld	s1,8(sp)
    800032fc:	02010113          	addi	sp,sp,32
    80003300:	00008067          	ret

0000000080003304 <_ZN1CD1Ev>:
class C: public Thread {
    80003304:	ff010113          	addi	sp,sp,-16
    80003308:	00113423          	sd	ra,8(sp)
    8000330c:	00813023          	sd	s0,0(sp)
    80003310:	01010413          	addi	s0,sp,16
    80003314:	00006797          	auipc	a5,0x6
    80003318:	0d478793          	addi	a5,a5,212 # 800093e8 <_ZTV1C+0x10>
    8000331c:	00f53023          	sd	a5,0(a0)
    80003320:	00003097          	auipc	ra,0x3
    80003324:	d5c080e7          	jalr	-676(ra) # 8000607c <_ZN6ThreadD1Ev>
    80003328:	00813083          	ld	ra,8(sp)
    8000332c:	00013403          	ld	s0,0(sp)
    80003330:	01010113          	addi	sp,sp,16
    80003334:	00008067          	ret

0000000080003338 <_ZN1CD0Ev>:
    80003338:	fe010113          	addi	sp,sp,-32
    8000333c:	00113c23          	sd	ra,24(sp)
    80003340:	00813823          	sd	s0,16(sp)
    80003344:	00913423          	sd	s1,8(sp)
    80003348:	02010413          	addi	s0,sp,32
    8000334c:	00050493          	mv	s1,a0
    80003350:	00006797          	auipc	a5,0x6
    80003354:	09878793          	addi	a5,a5,152 # 800093e8 <_ZTV1C+0x10>
    80003358:	00f53023          	sd	a5,0(a0)
    8000335c:	00003097          	auipc	ra,0x3
    80003360:	d20080e7          	jalr	-736(ra) # 8000607c <_ZN6ThreadD1Ev>
    80003364:	00048513          	mv	a0,s1
    80003368:	00003097          	auipc	ra,0x3
    8000336c:	dec080e7          	jalr	-532(ra) # 80006154 <_ZdlPv>
    80003370:	01813083          	ld	ra,24(sp)
    80003374:	01013403          	ld	s0,16(sp)
    80003378:	00813483          	ld	s1,8(sp)
    8000337c:	02010113          	addi	sp,sp,32
    80003380:	00008067          	ret

0000000080003384 <_ZN1A3runEv>:
        virtual void run () override {
    80003384:	fe010113          	addi	sp,sp,-32
    80003388:	00113c23          	sd	ra,24(sp)
    8000338c:	00813823          	sd	s0,16(sp)
    80003390:	00913423          	sd	s1,8(sp)
    80003394:	02010413          	addi	s0,sp,32
            printString("Thread A started!\n");
    80003398:	00006517          	auipc	a0,0x6
    8000339c:	f1850513          	addi	a0,a0,-232 # 800092b0 <_ZTV4Test+0x28>
    800033a0:	00000097          	auipc	ra,0x0
    800033a4:	254080e7          	jalr	596(ra) # 800035f4 <_Z11printStringPKc>
            printString("IdA: ");
    800033a8:	00006517          	auipc	a0,0x6
    800033ac:	f2050513          	addi	a0,a0,-224 # 800092c8 <_ZTV4Test+0x40>
    800033b0:	00000097          	auipc	ra,0x0
    800033b4:	244080e7          	jalr	580(ra) # 800035f4 <_Z11printStringPKc>
            int id=threads[2]->getThreadId();
    800033b8:	00009497          	auipc	s1,0x9
    800033bc:	88848493          	addi	s1,s1,-1912 # 8000bc40 <threads>
    800033c0:	0104b503          	ld	a0,16(s1)
    800033c4:	00003097          	auipc	ra,0x3
    800033c8:	020080e7          	jalr	32(ra) # 800063e4 <_ZN6Thread11getThreadIdEv>
            printInt(id);
    800033cc:	00000613          	li	a2,0
    800033d0:	00a00593          	li	a1,10
    800033d4:	00000097          	auipc	ra,0x0
    800033d8:	3d0080e7          	jalr	976(ra) # 800037a4 <_Z8printIntiii>
            printString("\n");
    800033dc:	00006517          	auipc	a0,0x6
    800033e0:	30c50513          	addi	a0,a0,780 # 800096e8 <_ZTV7WorkerD+0x168>
    800033e4:	00000097          	auipc	ra,0x0
    800033e8:	210080e7          	jalr	528(ra) # 800035f4 <_Z11printStringPKc>
            threads[2]->join();
    800033ec:	0104b503          	ld	a0,16(s1)
    800033f0:	00003097          	auipc	ra,0x3
    800033f4:	01c080e7          	jalr	28(ra) # 8000640c <_ZN6Thread4joinEv>
            printString("Thread A continued!\n");
    800033f8:	00006517          	auipc	a0,0x6
    800033fc:	ed850513          	addi	a0,a0,-296 # 800092d0 <_ZTV4Test+0x48>
    80003400:	00000097          	auipc	ra,0x0
    80003404:	1f4080e7          	jalr	500(ra) # 800035f4 <_Z11printStringPKc>
            for(int i = 0; i < 10000; i++){
    80003408:	00000493          	li	s1,0
    8000340c:	0200006f          	j	8000342c <_ZN1A3runEv+0xa8>
                for(int j = 0; j < 30000; j++){
    80003410:	0017071b          	addiw	a4,a4,1
    80003414:	000077b7          	lui	a5,0x7
    80003418:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    8000341c:	fee7dae3          	bge	a5,a4,80003410 <_ZN1A3runEv+0x8c>
                thread_dispatch();
    80003420:	00003097          	auipc	ra,0x3
    80003424:	ab0080e7          	jalr	-1360(ra) # 80005ed0 <_Z15thread_dispatchv>
            for(int i = 0; i < 10000; i++){
    80003428:	0014849b          	addiw	s1,s1,1
    8000342c:	000027b7          	lui	a5,0x2
    80003430:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80003434:	0097c663          	blt	a5,s1,80003440 <_ZN1A3runEv+0xbc>
                for(int j = 0; j < 30000; j++){
    80003438:	00000713          	li	a4,0
    8000343c:	fd9ff06f          	j	80003414 <_ZN1A3runEv+0x90>
            printString("Thread A ended!\n");
    80003440:	00006517          	auipc	a0,0x6
    80003444:	ea850513          	addi	a0,a0,-344 # 800092e8 <_ZTV4Test+0x60>
    80003448:	00000097          	auipc	ra,0x0
    8000344c:	1ac080e7          	jalr	428(ra) # 800035f4 <_Z11printStringPKc>
        }
    80003450:	01813083          	ld	ra,24(sp)
    80003454:	01013403          	ld	s0,16(sp)
    80003458:	00813483          	ld	s1,8(sp)
    8000345c:	02010113          	addi	sp,sp,32
    80003460:	00008067          	ret

0000000080003464 <_ZN1B3runEv>:
        virtual void run () override {
    80003464:	fe010113          	addi	sp,sp,-32
    80003468:	00113c23          	sd	ra,24(sp)
    8000346c:	00813823          	sd	s0,16(sp)
    80003470:	00913423          	sd	s1,8(sp)
    80003474:	02010413          	addi	s0,sp,32
            printString("Thread B started!\n");
    80003478:	00006517          	auipc	a0,0x6
    8000347c:	e8850513          	addi	a0,a0,-376 # 80009300 <_ZTV4Test+0x78>
    80003480:	00000097          	auipc	ra,0x0
    80003484:	174080e7          	jalr	372(ra) # 800035f4 <_Z11printStringPKc>
            printString("IdB: ");
    80003488:	00006517          	auipc	a0,0x6
    8000348c:	e9050513          	addi	a0,a0,-368 # 80009318 <_ZTV4Test+0x90>
    80003490:	00000097          	auipc	ra,0x0
    80003494:	164080e7          	jalr	356(ra) # 800035f4 <_Z11printStringPKc>
            int id=threads[1]->getThreadId();
    80003498:	00008497          	auipc	s1,0x8
    8000349c:	7a848493          	addi	s1,s1,1960 # 8000bc40 <threads>
    800034a0:	0084b503          	ld	a0,8(s1)
    800034a4:	00003097          	auipc	ra,0x3
    800034a8:	f40080e7          	jalr	-192(ra) # 800063e4 <_ZN6Thread11getThreadIdEv>
            printInt(id);
    800034ac:	00000613          	li	a2,0
    800034b0:	00a00593          	li	a1,10
    800034b4:	00000097          	auipc	ra,0x0
    800034b8:	2f0080e7          	jalr	752(ra) # 800037a4 <_Z8printIntiii>
            printString("\n");
    800034bc:	00006517          	auipc	a0,0x6
    800034c0:	22c50513          	addi	a0,a0,556 # 800096e8 <_ZTV7WorkerD+0x168>
    800034c4:	00000097          	auipc	ra,0x0
    800034c8:	130080e7          	jalr	304(ra) # 800035f4 <_Z11printStringPKc>
            threads[2]->join();
    800034cc:	0104b503          	ld	a0,16(s1)
    800034d0:	00003097          	auipc	ra,0x3
    800034d4:	f3c080e7          	jalr	-196(ra) # 8000640c <_ZN6Thread4joinEv>
            for(int i = 0; i < 10000; i++){
    800034d8:	00000493          	li	s1,0
    800034dc:	0200006f          	j	800034fc <_ZN1B3runEv+0x98>
                for(int j = 0; j < 30000; j++){
    800034e0:	0017071b          	addiw	a4,a4,1
    800034e4:	000077b7          	lui	a5,0x7
    800034e8:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800034ec:	fee7dae3          	bge	a5,a4,800034e0 <_ZN1B3runEv+0x7c>
                thread_dispatch();
    800034f0:	00003097          	auipc	ra,0x3
    800034f4:	9e0080e7          	jalr	-1568(ra) # 80005ed0 <_Z15thread_dispatchv>
            for(int i = 0; i < 10000; i++){
    800034f8:	0014849b          	addiw	s1,s1,1
    800034fc:	000027b7          	lui	a5,0x2
    80003500:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80003504:	0097c663          	blt	a5,s1,80003510 <_ZN1B3runEv+0xac>
                for(int j = 0; j < 30000; j++){
    80003508:	00000713          	li	a4,0
    8000350c:	fd9ff06f          	j	800034e4 <_ZN1B3runEv+0x80>
            printString("Thread B ended!\n");
    80003510:	00006517          	auipc	a0,0x6
    80003514:	e1050513          	addi	a0,a0,-496 # 80009320 <_ZTV4Test+0x98>
    80003518:	00000097          	auipc	ra,0x0
    8000351c:	0dc080e7          	jalr	220(ra) # 800035f4 <_Z11printStringPKc>
        }
    80003520:	01813083          	ld	ra,24(sp)
    80003524:	01013403          	ld	s0,16(sp)
    80003528:	00813483          	ld	s1,8(sp)
    8000352c:	02010113          	addi	sp,sp,32
    80003530:	00008067          	ret

0000000080003534 <_ZN1C3runEv>:
        virtual void run () override {
    80003534:	fe010113          	addi	sp,sp,-32
    80003538:	00113c23          	sd	ra,24(sp)
    8000353c:	00813823          	sd	s0,16(sp)
    80003540:	00913423          	sd	s1,8(sp)
    80003544:	02010413          	addi	s0,sp,32
            printString("Thread C started!\n");
    80003548:	00006517          	auipc	a0,0x6
    8000354c:	df050513          	addi	a0,a0,-528 # 80009338 <_ZTV4Test+0xb0>
    80003550:	00000097          	auipc	ra,0x0
    80003554:	0a4080e7          	jalr	164(ra) # 800035f4 <_Z11printStringPKc>
            printString("IdC: ");
    80003558:	00006517          	auipc	a0,0x6
    8000355c:	df850513          	addi	a0,a0,-520 # 80009350 <_ZTV4Test+0xc8>
    80003560:	00000097          	auipc	ra,0x0
    80003564:	094080e7          	jalr	148(ra) # 800035f4 <_Z11printStringPKc>
            int id=threads[0]->getThreadId();
    80003568:	00008517          	auipc	a0,0x8
    8000356c:	6d853503          	ld	a0,1752(a0) # 8000bc40 <threads>
    80003570:	00003097          	auipc	ra,0x3
    80003574:	e74080e7          	jalr	-396(ra) # 800063e4 <_ZN6Thread11getThreadIdEv>
            printInt(id);
    80003578:	00000613          	li	a2,0
    8000357c:	00a00593          	li	a1,10
    80003580:	00000097          	auipc	ra,0x0
    80003584:	224080e7          	jalr	548(ra) # 800037a4 <_Z8printIntiii>
            printString("\n");
    80003588:	00006517          	auipc	a0,0x6
    8000358c:	16050513          	addi	a0,a0,352 # 800096e8 <_ZTV7WorkerD+0x168>
    80003590:	00000097          	auipc	ra,0x0
    80003594:	064080e7          	jalr	100(ra) # 800035f4 <_Z11printStringPKc>
            for(int i = 0; i < 10000; i++){
    80003598:	00000493          	li	s1,0
    8000359c:	0200006f          	j	800035bc <_ZN1C3runEv+0x88>
                for(int j = 0; j < 30000; j++){
    800035a0:	0017071b          	addiw	a4,a4,1
    800035a4:	000077b7          	lui	a5,0x7
    800035a8:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800035ac:	fee7dae3          	bge	a5,a4,800035a0 <_ZN1C3runEv+0x6c>
                thread_dispatch();
    800035b0:	00003097          	auipc	ra,0x3
    800035b4:	920080e7          	jalr	-1760(ra) # 80005ed0 <_Z15thread_dispatchv>
            for(int i = 0; i < 10000; i++){
    800035b8:	0014849b          	addiw	s1,s1,1
    800035bc:	000027b7          	lui	a5,0x2
    800035c0:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800035c4:	0097c663          	blt	a5,s1,800035d0 <_ZN1C3runEv+0x9c>
                for(int j = 0; j < 30000; j++){
    800035c8:	00000713          	li	a4,0
    800035cc:	fd9ff06f          	j	800035a4 <_ZN1C3runEv+0x70>
            printString("Thread C ended!\n");
    800035d0:	00006517          	auipc	a0,0x6
    800035d4:	d8850513          	addi	a0,a0,-632 # 80009358 <_ZTV4Test+0xd0>
    800035d8:	00000097          	auipc	ra,0x0
    800035dc:	01c080e7          	jalr	28(ra) # 800035f4 <_Z11printStringPKc>
        }
    800035e0:	01813083          	ld	ra,24(sp)
    800035e4:	01013403          	ld	s0,16(sp)
    800035e8:	00813483          	ld	s1,8(sp)
    800035ec:	02010113          	addi	sp,sp,32
    800035f0:	00008067          	ret

00000000800035f4 <_Z11printStringPKc>:

#define LOCK() while(copy_and_swap(lockPrint, 0, 1)) thread_dispatch()
#define UNLOCK() while(copy_and_swap(lockPrint, 1, 0))

void printString(char const *string)
{
    800035f4:	fe010113          	addi	sp,sp,-32
    800035f8:	00113c23          	sd	ra,24(sp)
    800035fc:	00813823          	sd	s0,16(sp)
    80003600:	00913423          	sd	s1,8(sp)
    80003604:	02010413          	addi	s0,sp,32
    80003608:	00050493          	mv	s1,a0
    8000360c:	00c0006f          	j	80003618 <_Z11printStringPKc+0x24>
    LOCK();
    80003610:	00003097          	auipc	ra,0x3
    80003614:	8c0080e7          	jalr	-1856(ra) # 80005ed0 <_Z15thread_dispatchv>
    80003618:	00100613          	li	a2,1
    8000361c:	00000593          	li	a1,0
    80003620:	00008517          	auipc	a0,0x8
    80003624:	59850513          	addi	a0,a0,1432 # 8000bbb8 <lockPrint>
    80003628:	ffffe097          	auipc	ra,0xffffe
    8000362c:	9ec080e7          	jalr	-1556(ra) # 80001014 <copy_and_swap>
    80003630:	fe0510e3          	bnez	a0,80003610 <_Z11printStringPKc+0x1c>
    80003634:	0100006f          	j	80003644 <_Z11printStringPKc+0x50>
    while (*string != '\0')
    {
        putc(*string);
    80003638:	00003097          	auipc	ra,0x3
    8000363c:	9c8080e7          	jalr	-1592(ra) # 80006000 <_Z4putcc>
        string++;
    80003640:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    80003644:	0004c503          	lbu	a0,0(s1)
    80003648:	fe0518e3          	bnez	a0,80003638 <_Z11printStringPKc+0x44>
    }
    UNLOCK();
    8000364c:	00000613          	li	a2,0
    80003650:	00100593          	li	a1,1
    80003654:	00008517          	auipc	a0,0x8
    80003658:	56450513          	addi	a0,a0,1380 # 8000bbb8 <lockPrint>
    8000365c:	ffffe097          	auipc	ra,0xffffe
    80003660:	9b8080e7          	jalr	-1608(ra) # 80001014 <copy_and_swap>
    80003664:	fe0514e3          	bnez	a0,8000364c <_Z11printStringPKc+0x58>
}
    80003668:	01813083          	ld	ra,24(sp)
    8000366c:	01013403          	ld	s0,16(sp)
    80003670:	00813483          	ld	s1,8(sp)
    80003674:	02010113          	addi	sp,sp,32
    80003678:	00008067          	ret

000000008000367c <_Z9getStringPci>:

char* getString(char *buf, int max) {
    8000367c:	fd010113          	addi	sp,sp,-48
    80003680:	02113423          	sd	ra,40(sp)
    80003684:	02813023          	sd	s0,32(sp)
    80003688:	00913c23          	sd	s1,24(sp)
    8000368c:	01213823          	sd	s2,16(sp)
    80003690:	01313423          	sd	s3,8(sp)
    80003694:	01413023          	sd	s4,0(sp)
    80003698:	03010413          	addi	s0,sp,48
    8000369c:	00050993          	mv	s3,a0
    800036a0:	00058a13          	mv	s4,a1
    LOCK();
    800036a4:	00100613          	li	a2,1
    800036a8:	00000593          	li	a1,0
    800036ac:	00008517          	auipc	a0,0x8
    800036b0:	50c50513          	addi	a0,a0,1292 # 8000bbb8 <lockPrint>
    800036b4:	ffffe097          	auipc	ra,0xffffe
    800036b8:	960080e7          	jalr	-1696(ra) # 80001014 <copy_and_swap>
    800036bc:	00050863          	beqz	a0,800036cc <_Z9getStringPci+0x50>
    800036c0:	00003097          	auipc	ra,0x3
    800036c4:	810080e7          	jalr	-2032(ra) # 80005ed0 <_Z15thread_dispatchv>
    800036c8:	fddff06f          	j	800036a4 <_Z9getStringPci+0x28>
    int i, cc;
    char c;

    for(i=0; i+1 < max; ){
    800036cc:	00000913          	li	s2,0
    800036d0:	00090493          	mv	s1,s2
    800036d4:	0019091b          	addiw	s2,s2,1
    800036d8:	03495a63          	bge	s2,s4,8000370c <_Z9getStringPci+0x90>
        cc = getc();
    800036dc:	00003097          	auipc	ra,0x3
    800036e0:	8f8080e7          	jalr	-1800(ra) # 80005fd4 <_Z4getcv>
        if(cc < 1)
    800036e4:	02050463          	beqz	a0,8000370c <_Z9getStringPci+0x90>
            break;
        c = cc;
        buf[i++] = c;
    800036e8:	009984b3          	add	s1,s3,s1
    800036ec:	00a48023          	sb	a0,0(s1)
        if(c == '\n' || c == '\r')
    800036f0:	00a00793          	li	a5,10
    800036f4:	00f50a63          	beq	a0,a5,80003708 <_Z9getStringPci+0x8c>
    800036f8:	00d00793          	li	a5,13
    800036fc:	fcf51ae3          	bne	a0,a5,800036d0 <_Z9getStringPci+0x54>
        buf[i++] = c;
    80003700:	00090493          	mv	s1,s2
    80003704:	0080006f          	j	8000370c <_Z9getStringPci+0x90>
    80003708:	00090493          	mv	s1,s2
            break;
    }
    buf[i] = '\0';
    8000370c:	009984b3          	add	s1,s3,s1
    80003710:	00048023          	sb	zero,0(s1)

    UNLOCK();
    80003714:	00000613          	li	a2,0
    80003718:	00100593          	li	a1,1
    8000371c:	00008517          	auipc	a0,0x8
    80003720:	49c50513          	addi	a0,a0,1180 # 8000bbb8 <lockPrint>
    80003724:	ffffe097          	auipc	ra,0xffffe
    80003728:	8f0080e7          	jalr	-1808(ra) # 80001014 <copy_and_swap>
    8000372c:	fe0514e3          	bnez	a0,80003714 <_Z9getStringPci+0x98>
    return buf;
}
    80003730:	00098513          	mv	a0,s3
    80003734:	02813083          	ld	ra,40(sp)
    80003738:	02013403          	ld	s0,32(sp)
    8000373c:	01813483          	ld	s1,24(sp)
    80003740:	01013903          	ld	s2,16(sp)
    80003744:	00813983          	ld	s3,8(sp)
    80003748:	00013a03          	ld	s4,0(sp)
    8000374c:	03010113          	addi	sp,sp,48
    80003750:	00008067          	ret

0000000080003754 <_Z11stringToIntPKc>:

int stringToInt(const char *s) {
    80003754:	ff010113          	addi	sp,sp,-16
    80003758:	00813423          	sd	s0,8(sp)
    8000375c:	01010413          	addi	s0,sp,16
    80003760:	00050693          	mv	a3,a0
    int n;

    n = 0;
    80003764:	00000513          	li	a0,0
    80003768:	01c0006f          	j	80003784 <_Z11stringToIntPKc+0x30>
    while ('0' <= *s && *s <= '9')
        n = n * 10 + *s++ - '0';
    8000376c:	0025179b          	slliw	a5,a0,0x2
    80003770:	00a787bb          	addw	a5,a5,a0
    80003774:	0017979b          	slliw	a5,a5,0x1
    80003778:	00168693          	addi	a3,a3,1
    8000377c:	00c787bb          	addw	a5,a5,a2
    80003780:	fd07851b          	addiw	a0,a5,-48
    while ('0' <= *s && *s <= '9')
    80003784:	0006c603          	lbu	a2,0(a3)
    80003788:	fd06071b          	addiw	a4,a2,-48
    8000378c:	0ff77713          	andi	a4,a4,255
    80003790:	00900793          	li	a5,9
    80003794:	fce7fce3          	bgeu	a5,a4,8000376c <_Z11stringToIntPKc+0x18>
    return n;
}
    80003798:	00813403          	ld	s0,8(sp)
    8000379c:	01010113          	addi	sp,sp,16
    800037a0:	00008067          	ret

00000000800037a4 <_Z8printIntiii>:

char digits[] = "0123456789ABCDEF";

void printInt(int xx, int base, int sgn)
{
    800037a4:	fc010113          	addi	sp,sp,-64
    800037a8:	02113c23          	sd	ra,56(sp)
    800037ac:	02813823          	sd	s0,48(sp)
    800037b0:	02913423          	sd	s1,40(sp)
    800037b4:	03213023          	sd	s2,32(sp)
    800037b8:	01313c23          	sd	s3,24(sp)
    800037bc:	04010413          	addi	s0,sp,64
    800037c0:	00050493          	mv	s1,a0
    800037c4:	00058913          	mv	s2,a1
    800037c8:	00060993          	mv	s3,a2
    800037cc:	00c0006f          	j	800037d8 <_Z8printIntiii+0x34>
    LOCK();
    800037d0:	00002097          	auipc	ra,0x2
    800037d4:	700080e7          	jalr	1792(ra) # 80005ed0 <_Z15thread_dispatchv>
    800037d8:	00100613          	li	a2,1
    800037dc:	00000593          	li	a1,0
    800037e0:	00008517          	auipc	a0,0x8
    800037e4:	3d850513          	addi	a0,a0,984 # 8000bbb8 <lockPrint>
    800037e8:	ffffe097          	auipc	ra,0xffffe
    800037ec:	82c080e7          	jalr	-2004(ra) # 80001014 <copy_and_swap>
    800037f0:	fe0510e3          	bnez	a0,800037d0 <_Z8printIntiii+0x2c>
    char buf[16];
    int i, neg;
    uint x;

    neg = 0;
    if(sgn && xx < 0){
    800037f4:	00098463          	beqz	s3,800037fc <_Z8printIntiii+0x58>
    800037f8:	0604c663          	bltz	s1,80003864 <_Z8printIntiii+0xc0>
        neg = 1;
        x = -xx;
    } else {
        x = xx;
    800037fc:	0004851b          	sext.w	a0,s1
    neg = 0;
    80003800:	00000593          	li	a1,0
    }

    i = 0;
    80003804:	00000493          	li	s1,0
    do{
        buf[i++] = digits[x % base];
    80003808:	0009079b          	sext.w	a5,s2
    8000380c:	0325773b          	remuw	a4,a0,s2
    80003810:	00048613          	mv	a2,s1
    80003814:	0014849b          	addiw	s1,s1,1
    80003818:	02071693          	slli	a3,a4,0x20
    8000381c:	0206d693          	srli	a3,a3,0x20
    80003820:	00008717          	auipc	a4,0x8
    80003824:	f9070713          	addi	a4,a4,-112 # 8000b7b0 <digits>
    80003828:	00d70733          	add	a4,a4,a3
    8000382c:	00074683          	lbu	a3,0(a4)
    80003830:	fd040713          	addi	a4,s0,-48
    80003834:	00c70733          	add	a4,a4,a2
    80003838:	fed70823          	sb	a3,-16(a4)
    }while((x /= base) != 0);
    8000383c:	0005071b          	sext.w	a4,a0
    80003840:	0325553b          	divuw	a0,a0,s2
    80003844:	fcf772e3          	bgeu	a4,a5,80003808 <_Z8printIntiii+0x64>
    if(neg)
    80003848:	02058e63          	beqz	a1,80003884 <_Z8printIntiii+0xe0>
        buf[i++] = '-';
    8000384c:	fd040793          	addi	a5,s0,-48
    80003850:	009784b3          	add	s1,a5,s1
    80003854:	02d00793          	li	a5,45
    80003858:	fef48823          	sb	a5,-16(s1)
    8000385c:	0026049b          	addiw	s1,a2,2
    80003860:	0240006f          	j	80003884 <_Z8printIntiii+0xe0>
        x = -xx;
    80003864:	4090053b          	negw	a0,s1
        neg = 1;
    80003868:	00100593          	li	a1,1
        x = -xx;
    8000386c:	f99ff06f          	j	80003804 <_Z8printIntiii+0x60>

    while(--i >= 0)
        putc(buf[i]);
    80003870:	fd040793          	addi	a5,s0,-48
    80003874:	009787b3          	add	a5,a5,s1
    80003878:	ff07c503          	lbu	a0,-16(a5)
    8000387c:	00002097          	auipc	ra,0x2
    80003880:	784080e7          	jalr	1924(ra) # 80006000 <_Z4putcc>
    while(--i >= 0)
    80003884:	fff4849b          	addiw	s1,s1,-1
    80003888:	fe04d4e3          	bgez	s1,80003870 <_Z8printIntiii+0xcc>

    UNLOCK();
    8000388c:	00000613          	li	a2,0
    80003890:	00100593          	li	a1,1
    80003894:	00008517          	auipc	a0,0x8
    80003898:	32450513          	addi	a0,a0,804 # 8000bbb8 <lockPrint>
    8000389c:	ffffd097          	auipc	ra,0xffffd
    800038a0:	778080e7          	jalr	1912(ra) # 80001014 <copy_and_swap>
    800038a4:	fe0514e3          	bnez	a0,8000388c <_Z8printIntiii+0xe8>
    800038a8:	03813083          	ld	ra,56(sp)
    800038ac:	03013403          	ld	s0,48(sp)
    800038b0:	02813483          	ld	s1,40(sp)
    800038b4:	02013903          	ld	s2,32(sp)
    800038b8:	01813983          	ld	s3,24(sp)
    800038bc:	04010113          	addi	sp,sp,64
    800038c0:	00008067          	ret

00000000800038c4 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    800038c4:	fe010113          	addi	sp,sp,-32
    800038c8:	00113c23          	sd	ra,24(sp)
    800038cc:	00813823          	sd	s0,16(sp)
    800038d0:	00913423          	sd	s1,8(sp)
    800038d4:	01213023          	sd	s2,0(sp)
    800038d8:	02010413          	addi	s0,sp,32
    800038dc:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    800038e0:	00100793          	li	a5,1
    800038e4:	02a7f863          	bgeu	a5,a0,80003914 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    800038e8:	00a00793          	li	a5,10
    800038ec:	02f577b3          	remu	a5,a0,a5
    800038f0:	02078e63          	beqz	a5,8000392c <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    800038f4:	fff48513          	addi	a0,s1,-1
    800038f8:	00000097          	auipc	ra,0x0
    800038fc:	fcc080e7          	jalr	-52(ra) # 800038c4 <_ZL9fibonaccim>
    80003900:	00050913          	mv	s2,a0
    80003904:	ffe48513          	addi	a0,s1,-2
    80003908:	00000097          	auipc	ra,0x0
    8000390c:	fbc080e7          	jalr	-68(ra) # 800038c4 <_ZL9fibonaccim>
    80003910:	00a90533          	add	a0,s2,a0
}
    80003914:	01813083          	ld	ra,24(sp)
    80003918:	01013403          	ld	s0,16(sp)
    8000391c:	00813483          	ld	s1,8(sp)
    80003920:	00013903          	ld	s2,0(sp)
    80003924:	02010113          	addi	sp,sp,32
    80003928:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    8000392c:	00002097          	auipc	ra,0x2
    80003930:	5a4080e7          	jalr	1444(ra) # 80005ed0 <_Z15thread_dispatchv>
    80003934:	fc1ff06f          	j	800038f4 <_ZL9fibonaccim+0x30>

0000000080003938 <_ZL11workerBodyDPv>:
    printString("A finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    80003938:	fe010113          	addi	sp,sp,-32
    8000393c:	00113c23          	sd	ra,24(sp)
    80003940:	00813823          	sd	s0,16(sp)
    80003944:	00913423          	sd	s1,8(sp)
    80003948:	01213023          	sd	s2,0(sp)
    8000394c:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80003950:	00a00493          	li	s1,10
    80003954:	0400006f          	j	80003994 <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003958:	00006517          	auipc	a0,0x6
    8000395c:	aa850513          	addi	a0,a0,-1368 # 80009400 <_ZTV1C+0x28>
    80003960:	00000097          	auipc	ra,0x0
    80003964:	c94080e7          	jalr	-876(ra) # 800035f4 <_Z11printStringPKc>
    80003968:	00000613          	li	a2,0
    8000396c:	00a00593          	li	a1,10
    80003970:	00048513          	mv	a0,s1
    80003974:	00000097          	auipc	ra,0x0
    80003978:	e30080e7          	jalr	-464(ra) # 800037a4 <_Z8printIntiii>
    8000397c:	00006517          	auipc	a0,0x6
    80003980:	d6c50513          	addi	a0,a0,-660 # 800096e8 <_ZTV7WorkerD+0x168>
    80003984:	00000097          	auipc	ra,0x0
    80003988:	c70080e7          	jalr	-912(ra) # 800035f4 <_Z11printStringPKc>
    for (; i < 13; i++) {
    8000398c:	0014849b          	addiw	s1,s1,1
    80003990:	0ff4f493          	andi	s1,s1,255
    80003994:	00c00793          	li	a5,12
    80003998:	fc97f0e3          	bgeu	a5,s1,80003958 <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    8000399c:	00006517          	auipc	a0,0x6
    800039a0:	a6c50513          	addi	a0,a0,-1428 # 80009408 <_ZTV1C+0x30>
    800039a4:	00000097          	auipc	ra,0x0
    800039a8:	c50080e7          	jalr	-944(ra) # 800035f4 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    800039ac:	00500313          	li	t1,5
    thread_dispatch();
    800039b0:	00002097          	auipc	ra,0x2
    800039b4:	520080e7          	jalr	1312(ra) # 80005ed0 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    800039b8:	01000513          	li	a0,16
    800039bc:	00000097          	auipc	ra,0x0
    800039c0:	f08080e7          	jalr	-248(ra) # 800038c4 <_ZL9fibonaccim>
    800039c4:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    800039c8:	00006517          	auipc	a0,0x6
    800039cc:	a5050513          	addi	a0,a0,-1456 # 80009418 <_ZTV1C+0x40>
    800039d0:	00000097          	auipc	ra,0x0
    800039d4:	c24080e7          	jalr	-988(ra) # 800035f4 <_Z11printStringPKc>
    800039d8:	00000613          	li	a2,0
    800039dc:	00a00593          	li	a1,10
    800039e0:	0009051b          	sext.w	a0,s2
    800039e4:	00000097          	auipc	ra,0x0
    800039e8:	dc0080e7          	jalr	-576(ra) # 800037a4 <_Z8printIntiii>
    800039ec:	00006517          	auipc	a0,0x6
    800039f0:	cfc50513          	addi	a0,a0,-772 # 800096e8 <_ZTV7WorkerD+0x168>
    800039f4:	00000097          	auipc	ra,0x0
    800039f8:	c00080e7          	jalr	-1024(ra) # 800035f4 <_Z11printStringPKc>
    800039fc:	0400006f          	j	80003a3c <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003a00:	00006517          	auipc	a0,0x6
    80003a04:	a0050513          	addi	a0,a0,-1536 # 80009400 <_ZTV1C+0x28>
    80003a08:	00000097          	auipc	ra,0x0
    80003a0c:	bec080e7          	jalr	-1044(ra) # 800035f4 <_Z11printStringPKc>
    80003a10:	00000613          	li	a2,0
    80003a14:	00a00593          	li	a1,10
    80003a18:	00048513          	mv	a0,s1
    80003a1c:	00000097          	auipc	ra,0x0
    80003a20:	d88080e7          	jalr	-632(ra) # 800037a4 <_Z8printIntiii>
    80003a24:	00006517          	auipc	a0,0x6
    80003a28:	cc450513          	addi	a0,a0,-828 # 800096e8 <_ZTV7WorkerD+0x168>
    80003a2c:	00000097          	auipc	ra,0x0
    80003a30:	bc8080e7          	jalr	-1080(ra) # 800035f4 <_Z11printStringPKc>
    for (; i < 16; i++) {
    80003a34:	0014849b          	addiw	s1,s1,1
    80003a38:	0ff4f493          	andi	s1,s1,255
    80003a3c:	00f00793          	li	a5,15
    80003a40:	fc97f0e3          	bgeu	a5,s1,80003a00 <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    80003a44:	00006517          	auipc	a0,0x6
    80003a48:	9e450513          	addi	a0,a0,-1564 # 80009428 <_ZTV1C+0x50>
    80003a4c:	00000097          	auipc	ra,0x0
    80003a50:	ba8080e7          	jalr	-1112(ra) # 800035f4 <_Z11printStringPKc>
    finishedD = true;
    80003a54:	00100793          	li	a5,1
    80003a58:	00008717          	auipc	a4,0x8
    80003a5c:	16f70423          	sb	a5,360(a4) # 8000bbc0 <_ZL9finishedD>
    thread_dispatch();
    80003a60:	00002097          	auipc	ra,0x2
    80003a64:	470080e7          	jalr	1136(ra) # 80005ed0 <_Z15thread_dispatchv>
}
    80003a68:	01813083          	ld	ra,24(sp)
    80003a6c:	01013403          	ld	s0,16(sp)
    80003a70:	00813483          	ld	s1,8(sp)
    80003a74:	00013903          	ld	s2,0(sp)
    80003a78:	02010113          	addi	sp,sp,32
    80003a7c:	00008067          	ret

0000000080003a80 <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    80003a80:	fe010113          	addi	sp,sp,-32
    80003a84:	00113c23          	sd	ra,24(sp)
    80003a88:	00813823          	sd	s0,16(sp)
    80003a8c:	00913423          	sd	s1,8(sp)
    80003a90:	01213023          	sd	s2,0(sp)
    80003a94:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80003a98:	00000493          	li	s1,0
    80003a9c:	0400006f          	j	80003adc <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    80003aa0:	00006517          	auipc	a0,0x6
    80003aa4:	99850513          	addi	a0,a0,-1640 # 80009438 <_ZTV1C+0x60>
    80003aa8:	00000097          	auipc	ra,0x0
    80003aac:	b4c080e7          	jalr	-1204(ra) # 800035f4 <_Z11printStringPKc>
    80003ab0:	00000613          	li	a2,0
    80003ab4:	00a00593          	li	a1,10
    80003ab8:	00048513          	mv	a0,s1
    80003abc:	00000097          	auipc	ra,0x0
    80003ac0:	ce8080e7          	jalr	-792(ra) # 800037a4 <_Z8printIntiii>
    80003ac4:	00006517          	auipc	a0,0x6
    80003ac8:	c2450513          	addi	a0,a0,-988 # 800096e8 <_ZTV7WorkerD+0x168>
    80003acc:	00000097          	auipc	ra,0x0
    80003ad0:	b28080e7          	jalr	-1240(ra) # 800035f4 <_Z11printStringPKc>
    for (; i < 3; i++) {
    80003ad4:	0014849b          	addiw	s1,s1,1
    80003ad8:	0ff4f493          	andi	s1,s1,255
    80003adc:	00200793          	li	a5,2
    80003ae0:	fc97f0e3          	bgeu	a5,s1,80003aa0 <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    80003ae4:	00006517          	auipc	a0,0x6
    80003ae8:	95c50513          	addi	a0,a0,-1700 # 80009440 <_ZTV1C+0x68>
    80003aec:	00000097          	auipc	ra,0x0
    80003af0:	b08080e7          	jalr	-1272(ra) # 800035f4 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80003af4:	00700313          	li	t1,7
    thread_dispatch();
    80003af8:	00002097          	auipc	ra,0x2
    80003afc:	3d8080e7          	jalr	984(ra) # 80005ed0 <_Z15thread_dispatchv>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80003b00:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    80003b04:	00006517          	auipc	a0,0x6
    80003b08:	94c50513          	addi	a0,a0,-1716 # 80009450 <_ZTV1C+0x78>
    80003b0c:	00000097          	auipc	ra,0x0
    80003b10:	ae8080e7          	jalr	-1304(ra) # 800035f4 <_Z11printStringPKc>
    80003b14:	00000613          	li	a2,0
    80003b18:	00a00593          	li	a1,10
    80003b1c:	0009051b          	sext.w	a0,s2
    80003b20:	00000097          	auipc	ra,0x0
    80003b24:	c84080e7          	jalr	-892(ra) # 800037a4 <_Z8printIntiii>
    80003b28:	00006517          	auipc	a0,0x6
    80003b2c:	bc050513          	addi	a0,a0,-1088 # 800096e8 <_ZTV7WorkerD+0x168>
    80003b30:	00000097          	auipc	ra,0x0
    80003b34:	ac4080e7          	jalr	-1340(ra) # 800035f4 <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    80003b38:	00c00513          	li	a0,12
    80003b3c:	00000097          	auipc	ra,0x0
    80003b40:	d88080e7          	jalr	-632(ra) # 800038c4 <_ZL9fibonaccim>
    80003b44:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80003b48:	00006517          	auipc	a0,0x6
    80003b4c:	91050513          	addi	a0,a0,-1776 # 80009458 <_ZTV1C+0x80>
    80003b50:	00000097          	auipc	ra,0x0
    80003b54:	aa4080e7          	jalr	-1372(ra) # 800035f4 <_Z11printStringPKc>
    80003b58:	00000613          	li	a2,0
    80003b5c:	00a00593          	li	a1,10
    80003b60:	0009051b          	sext.w	a0,s2
    80003b64:	00000097          	auipc	ra,0x0
    80003b68:	c40080e7          	jalr	-960(ra) # 800037a4 <_Z8printIntiii>
    80003b6c:	00006517          	auipc	a0,0x6
    80003b70:	b7c50513          	addi	a0,a0,-1156 # 800096e8 <_ZTV7WorkerD+0x168>
    80003b74:	00000097          	auipc	ra,0x0
    80003b78:	a80080e7          	jalr	-1408(ra) # 800035f4 <_Z11printStringPKc>
    80003b7c:	0400006f          	j	80003bbc <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    80003b80:	00006517          	auipc	a0,0x6
    80003b84:	8b850513          	addi	a0,a0,-1864 # 80009438 <_ZTV1C+0x60>
    80003b88:	00000097          	auipc	ra,0x0
    80003b8c:	a6c080e7          	jalr	-1428(ra) # 800035f4 <_Z11printStringPKc>
    80003b90:	00000613          	li	a2,0
    80003b94:	00a00593          	li	a1,10
    80003b98:	00048513          	mv	a0,s1
    80003b9c:	00000097          	auipc	ra,0x0
    80003ba0:	c08080e7          	jalr	-1016(ra) # 800037a4 <_Z8printIntiii>
    80003ba4:	00006517          	auipc	a0,0x6
    80003ba8:	b4450513          	addi	a0,a0,-1212 # 800096e8 <_ZTV7WorkerD+0x168>
    80003bac:	00000097          	auipc	ra,0x0
    80003bb0:	a48080e7          	jalr	-1464(ra) # 800035f4 <_Z11printStringPKc>
    for (; i < 6; i++) {
    80003bb4:	0014849b          	addiw	s1,s1,1
    80003bb8:	0ff4f493          	andi	s1,s1,255
    80003bbc:	00500793          	li	a5,5
    80003bc0:	fc97f0e3          	bgeu	a5,s1,80003b80 <_ZL11workerBodyCPv+0x100>
    printString("A finished!\n");
    80003bc4:	00006517          	auipc	a0,0x6
    80003bc8:	8a450513          	addi	a0,a0,-1884 # 80009468 <_ZTV1C+0x90>
    80003bcc:	00000097          	auipc	ra,0x0
    80003bd0:	a28080e7          	jalr	-1496(ra) # 800035f4 <_Z11printStringPKc>
    finishedC = true;
    80003bd4:	00100793          	li	a5,1
    80003bd8:	00008717          	auipc	a4,0x8
    80003bdc:	fef704a3          	sb	a5,-23(a4) # 8000bbc1 <_ZL9finishedC>
    thread_dispatch();
    80003be0:	00002097          	auipc	ra,0x2
    80003be4:	2f0080e7          	jalr	752(ra) # 80005ed0 <_Z15thread_dispatchv>
}
    80003be8:	01813083          	ld	ra,24(sp)
    80003bec:	01013403          	ld	s0,16(sp)
    80003bf0:	00813483          	ld	s1,8(sp)
    80003bf4:	00013903          	ld	s2,0(sp)
    80003bf8:	02010113          	addi	sp,sp,32
    80003bfc:	00008067          	ret

0000000080003c00 <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    80003c00:	fe010113          	addi	sp,sp,-32
    80003c04:	00113c23          	sd	ra,24(sp)
    80003c08:	00813823          	sd	s0,16(sp)
    80003c0c:	00913423          	sd	s1,8(sp)
    80003c10:	01213023          	sd	s2,0(sp)
    80003c14:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80003c18:	00000913          	li	s2,0
    80003c1c:	0400006f          	j	80003c5c <_ZL11workerBodyBPv+0x5c>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003c20:	00170713          	addi	a4,a4,1
    80003c24:	000077b7          	lui	a5,0x7
    80003c28:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80003c2c:	fee7fae3          	bgeu	a5,a4,80003c20 <_ZL11workerBodyBPv+0x20>
            thread_dispatch();
    80003c30:	00002097          	auipc	ra,0x2
    80003c34:	2a0080e7          	jalr	672(ra) # 80005ed0 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80003c38:	00148493          	addi	s1,s1,1
    80003c3c:	000027b7          	lui	a5,0x2
    80003c40:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80003c44:	0097e663          	bltu	a5,s1,80003c50 <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003c48:	00000713          	li	a4,0
    80003c4c:	fd9ff06f          	j	80003c24 <_ZL11workerBodyBPv+0x24>
        if (i == 10) {
    80003c50:	00a00793          	li	a5,10
    80003c54:	04f90663          	beq	s2,a5,80003ca0 <_ZL11workerBodyBPv+0xa0>
    for (uint64 i = 0; i < 16; i++) {
    80003c58:	00190913          	addi	s2,s2,1
    80003c5c:	00f00793          	li	a5,15
    80003c60:	0527e463          	bltu	a5,s2,80003ca8 <_ZL11workerBodyBPv+0xa8>
        printString("B: i="); printInt(i); printString("\n");
    80003c64:	00006517          	auipc	a0,0x6
    80003c68:	81450513          	addi	a0,a0,-2028 # 80009478 <_ZTV1C+0xa0>
    80003c6c:	00000097          	auipc	ra,0x0
    80003c70:	988080e7          	jalr	-1656(ra) # 800035f4 <_Z11printStringPKc>
    80003c74:	00000613          	li	a2,0
    80003c78:	00a00593          	li	a1,10
    80003c7c:	0009051b          	sext.w	a0,s2
    80003c80:	00000097          	auipc	ra,0x0
    80003c84:	b24080e7          	jalr	-1244(ra) # 800037a4 <_Z8printIntiii>
    80003c88:	00006517          	auipc	a0,0x6
    80003c8c:	a6050513          	addi	a0,a0,-1440 # 800096e8 <_ZTV7WorkerD+0x168>
    80003c90:	00000097          	auipc	ra,0x0
    80003c94:	964080e7          	jalr	-1692(ra) # 800035f4 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80003c98:	00000493          	li	s1,0
    80003c9c:	fa1ff06f          	j	80003c3c <_ZL11workerBodyBPv+0x3c>
            asm volatile("csrr t6, sepc");
    80003ca0:	14102ff3          	csrr	t6,sepc
    80003ca4:	fb5ff06f          	j	80003c58 <_ZL11workerBodyBPv+0x58>
    printString("B finished!\n");
    80003ca8:	00005517          	auipc	a0,0x5
    80003cac:	7d850513          	addi	a0,a0,2008 # 80009480 <_ZTV1C+0xa8>
    80003cb0:	00000097          	auipc	ra,0x0
    80003cb4:	944080e7          	jalr	-1724(ra) # 800035f4 <_Z11printStringPKc>
    finishedB = true;
    80003cb8:	00100793          	li	a5,1
    80003cbc:	00008717          	auipc	a4,0x8
    80003cc0:	f0f70323          	sb	a5,-250(a4) # 8000bbc2 <_ZL9finishedB>
    thread_dispatch();
    80003cc4:	00002097          	auipc	ra,0x2
    80003cc8:	20c080e7          	jalr	524(ra) # 80005ed0 <_Z15thread_dispatchv>
}
    80003ccc:	01813083          	ld	ra,24(sp)
    80003cd0:	01013403          	ld	s0,16(sp)
    80003cd4:	00813483          	ld	s1,8(sp)
    80003cd8:	00013903          	ld	s2,0(sp)
    80003cdc:	02010113          	addi	sp,sp,32
    80003ce0:	00008067          	ret

0000000080003ce4 <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    80003ce4:	fe010113          	addi	sp,sp,-32
    80003ce8:	00113c23          	sd	ra,24(sp)
    80003cec:	00813823          	sd	s0,16(sp)
    80003cf0:	00913423          	sd	s1,8(sp)
    80003cf4:	01213023          	sd	s2,0(sp)
    80003cf8:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80003cfc:	00000913          	li	s2,0
    80003d00:	0380006f          	j	80003d38 <_ZL11workerBodyAPv+0x54>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003d04:	00170713          	addi	a4,a4,1
    80003d08:	000077b7          	lui	a5,0x7
    80003d0c:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80003d10:	fee7fae3          	bgeu	a5,a4,80003d04 <_ZL11workerBodyAPv+0x20>
            thread_dispatch();
    80003d14:	00002097          	auipc	ra,0x2
    80003d18:	1bc080e7          	jalr	444(ra) # 80005ed0 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80003d1c:	00148493          	addi	s1,s1,1
    80003d20:	000027b7          	lui	a5,0x2
    80003d24:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80003d28:	0097e663          	bltu	a5,s1,80003d34 <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003d2c:	00000713          	li	a4,0
    80003d30:	fd9ff06f          	j	80003d08 <_ZL11workerBodyAPv+0x24>
    for (uint64 i = 0; i < 10; i++) {
    80003d34:	00190913          	addi	s2,s2,1
    80003d38:	00900793          	li	a5,9
    80003d3c:	0527e063          	bltu	a5,s2,80003d7c <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80003d40:	00005517          	auipc	a0,0x5
    80003d44:	75050513          	addi	a0,a0,1872 # 80009490 <_ZTV1C+0xb8>
    80003d48:	00000097          	auipc	ra,0x0
    80003d4c:	8ac080e7          	jalr	-1876(ra) # 800035f4 <_Z11printStringPKc>
    80003d50:	00000613          	li	a2,0
    80003d54:	00a00593          	li	a1,10
    80003d58:	0009051b          	sext.w	a0,s2
    80003d5c:	00000097          	auipc	ra,0x0
    80003d60:	a48080e7          	jalr	-1464(ra) # 800037a4 <_Z8printIntiii>
    80003d64:	00006517          	auipc	a0,0x6
    80003d68:	98450513          	addi	a0,a0,-1660 # 800096e8 <_ZTV7WorkerD+0x168>
    80003d6c:	00000097          	auipc	ra,0x0
    80003d70:	888080e7          	jalr	-1912(ra) # 800035f4 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80003d74:	00000493          	li	s1,0
    80003d78:	fa9ff06f          	j	80003d20 <_ZL11workerBodyAPv+0x3c>
    printString("A finished!\n");
    80003d7c:	00005517          	auipc	a0,0x5
    80003d80:	6ec50513          	addi	a0,a0,1772 # 80009468 <_ZTV1C+0x90>
    80003d84:	00000097          	auipc	ra,0x0
    80003d88:	870080e7          	jalr	-1936(ra) # 800035f4 <_Z11printStringPKc>
    finishedA = true;
    80003d8c:	00100793          	li	a5,1
    80003d90:	00008717          	auipc	a4,0x8
    80003d94:	e2f709a3          	sb	a5,-461(a4) # 8000bbc3 <_ZL9finishedA>
}
    80003d98:	01813083          	ld	ra,24(sp)
    80003d9c:	01013403          	ld	s0,16(sp)
    80003da0:	00813483          	ld	s1,8(sp)
    80003da4:	00013903          	ld	s2,0(sp)
    80003da8:	02010113          	addi	sp,sp,32
    80003dac:	00008067          	ret

0000000080003db0 <_Z16System_Mode_testv>:


void System_Mode_test() {
    80003db0:	fd010113          	addi	sp,sp,-48
    80003db4:	02113423          	sd	ra,40(sp)
    80003db8:	02813023          	sd	s0,32(sp)
    80003dbc:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    80003dc0:	00000613          	li	a2,0
    80003dc4:	00000597          	auipc	a1,0x0
    80003dc8:	f2058593          	addi	a1,a1,-224 # 80003ce4 <_ZL11workerBodyAPv>
    80003dcc:	fd040513          	addi	a0,s0,-48
    80003dd0:	00002097          	auipc	ra,0x2
    80003dd4:	054080e7          	jalr	84(ra) # 80005e24 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadA created\n");
    80003dd8:	00005517          	auipc	a0,0x5
    80003ddc:	6c050513          	addi	a0,a0,1728 # 80009498 <_ZTV1C+0xc0>
    80003de0:	00000097          	auipc	ra,0x0
    80003de4:	814080e7          	jalr	-2028(ra) # 800035f4 <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    80003de8:	00000613          	li	a2,0
    80003dec:	00000597          	auipc	a1,0x0
    80003df0:	e1458593          	addi	a1,a1,-492 # 80003c00 <_ZL11workerBodyBPv>
    80003df4:	fd840513          	addi	a0,s0,-40
    80003df8:	00002097          	auipc	ra,0x2
    80003dfc:	02c080e7          	jalr	44(ra) # 80005e24 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadB created\n");
    80003e00:	00005517          	auipc	a0,0x5
    80003e04:	6b050513          	addi	a0,a0,1712 # 800094b0 <_ZTV1C+0xd8>
    80003e08:	fffff097          	auipc	ra,0xfffff
    80003e0c:	7ec080e7          	jalr	2028(ra) # 800035f4 <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    80003e10:	00000613          	li	a2,0
    80003e14:	00000597          	auipc	a1,0x0
    80003e18:	c6c58593          	addi	a1,a1,-916 # 80003a80 <_ZL11workerBodyCPv>
    80003e1c:	fe040513          	addi	a0,s0,-32
    80003e20:	00002097          	auipc	ra,0x2
    80003e24:	004080e7          	jalr	4(ra) # 80005e24 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadC created\n");
    80003e28:	00005517          	auipc	a0,0x5
    80003e2c:	6a050513          	addi	a0,a0,1696 # 800094c8 <_ZTV1C+0xf0>
    80003e30:	fffff097          	auipc	ra,0xfffff
    80003e34:	7c4080e7          	jalr	1988(ra) # 800035f4 <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    80003e38:	00000613          	li	a2,0
    80003e3c:	00000597          	auipc	a1,0x0
    80003e40:	afc58593          	addi	a1,a1,-1284 # 80003938 <_ZL11workerBodyDPv>
    80003e44:	fe840513          	addi	a0,s0,-24
    80003e48:	00002097          	auipc	ra,0x2
    80003e4c:	fdc080e7          	jalr	-36(ra) # 80005e24 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadD created\n");
    80003e50:	00005517          	auipc	a0,0x5
    80003e54:	69050513          	addi	a0,a0,1680 # 800094e0 <_ZTV1C+0x108>
    80003e58:	fffff097          	auipc	ra,0xfffff
    80003e5c:	79c080e7          	jalr	1948(ra) # 800035f4 <_Z11printStringPKc>
    80003e60:	00c0006f          	j	80003e6c <_Z16System_Mode_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    80003e64:	00002097          	auipc	ra,0x2
    80003e68:	06c080e7          	jalr	108(ra) # 80005ed0 <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80003e6c:	00008797          	auipc	a5,0x8
    80003e70:	d577c783          	lbu	a5,-681(a5) # 8000bbc3 <_ZL9finishedA>
    80003e74:	fe0788e3          	beqz	a5,80003e64 <_Z16System_Mode_testv+0xb4>
    80003e78:	00008797          	auipc	a5,0x8
    80003e7c:	d4a7c783          	lbu	a5,-694(a5) # 8000bbc2 <_ZL9finishedB>
    80003e80:	fe0782e3          	beqz	a5,80003e64 <_Z16System_Mode_testv+0xb4>
    80003e84:	00008797          	auipc	a5,0x8
    80003e88:	d3d7c783          	lbu	a5,-707(a5) # 8000bbc1 <_ZL9finishedC>
    80003e8c:	fc078ce3          	beqz	a5,80003e64 <_Z16System_Mode_testv+0xb4>
    80003e90:	00008797          	auipc	a5,0x8
    80003e94:	d307c783          	lbu	a5,-720(a5) # 8000bbc0 <_ZL9finishedD>
    80003e98:	fc0786e3          	beqz	a5,80003e64 <_Z16System_Mode_testv+0xb4>
    }

}
    80003e9c:	02813083          	ld	ra,40(sp)
    80003ea0:	02013403          	ld	s0,32(sp)
    80003ea4:	03010113          	addi	sp,sp,48
    80003ea8:	00008067          	ret

0000000080003eac <_ZL9sleepyRunPv>:

#include "printing.hpp"

static volatile bool finished[2];

static void sleepyRun(void *arg) {
    80003eac:	fe010113          	addi	sp,sp,-32
    80003eb0:	00113c23          	sd	ra,24(sp)
    80003eb4:	00813823          	sd	s0,16(sp)
    80003eb8:	00913423          	sd	s1,8(sp)
    80003ebc:	01213023          	sd	s2,0(sp)
    80003ec0:	02010413          	addi	s0,sp,32
    time_t sleep_time = *((time_t *) arg);
    80003ec4:	00053903          	ld	s2,0(a0)
    int i = 6;
    80003ec8:	00600493          	li	s1,6
    80003ecc:	0440006f          	j	80003f10 <_ZL9sleepyRunPv+0x64>
    while (--i > 0) {

        printString("Hello ");
    80003ed0:	00005517          	auipc	a0,0x5
    80003ed4:	62850513          	addi	a0,a0,1576 # 800094f8 <_ZTV1C+0x120>
    80003ed8:	fffff097          	auipc	ra,0xfffff
    80003edc:	71c080e7          	jalr	1820(ra) # 800035f4 <_Z11printStringPKc>
        printInt(sleep_time);
    80003ee0:	00000613          	li	a2,0
    80003ee4:	00a00593          	li	a1,10
    80003ee8:	0009051b          	sext.w	a0,s2
    80003eec:	00000097          	auipc	ra,0x0
    80003ef0:	8b8080e7          	jalr	-1864(ra) # 800037a4 <_Z8printIntiii>
        printString(" !\n");
    80003ef4:	00005517          	auipc	a0,0x5
    80003ef8:	60c50513          	addi	a0,a0,1548 # 80009500 <_ZTV1C+0x128>
    80003efc:	fffff097          	auipc	ra,0xfffff
    80003f00:	6f8080e7          	jalr	1784(ra) # 800035f4 <_Z11printStringPKc>
        time_sleep(sleep_time);
    80003f04:	00090513          	mv	a0,s2
    80003f08:	00002097          	auipc	ra,0x2
    80003f0c:	0b0080e7          	jalr	176(ra) # 80005fb8 <_Z10time_sleepm>
    while (--i > 0) {
    80003f10:	fff4849b          	addiw	s1,s1,-1
    80003f14:	fa904ee3          	bgtz	s1,80003ed0 <_ZL9sleepyRunPv+0x24>
    }
    finished[sleep_time/10-1] = true;
    80003f18:	00a00793          	li	a5,10
    80003f1c:	02f95933          	divu	s2,s2,a5
    80003f20:	fff90913          	addi	s2,s2,-1
    80003f24:	00008797          	auipc	a5,0x8
    80003f28:	ca478793          	addi	a5,a5,-860 # 8000bbc8 <_ZL8finished>
    80003f2c:	01278933          	add	s2,a5,s2
    80003f30:	00100793          	li	a5,1
    80003f34:	00f90023          	sb	a5,0(s2)
}
    80003f38:	01813083          	ld	ra,24(sp)
    80003f3c:	01013403          	ld	s0,16(sp)
    80003f40:	00813483          	ld	s1,8(sp)
    80003f44:	00013903          	ld	s2,0(sp)
    80003f48:	02010113          	addi	sp,sp,32
    80003f4c:	00008067          	ret

0000000080003f50 <_Z12testSleepingv>:

void testSleeping() {
    80003f50:	fc010113          	addi	sp,sp,-64
    80003f54:	02113c23          	sd	ra,56(sp)
    80003f58:	02813823          	sd	s0,48(sp)
    80003f5c:	02913423          	sd	s1,40(sp)
    80003f60:	04010413          	addi	s0,sp,64
    const int sleepy_thread_count = 2;
    time_t sleep_times[sleepy_thread_count] = {10, 20};
    80003f64:	00a00793          	li	a5,10
    80003f68:	fcf43823          	sd	a5,-48(s0)
    80003f6c:	01400793          	li	a5,20
    80003f70:	fcf43c23          	sd	a5,-40(s0)
    thread_t sleepyThread[sleepy_thread_count];

    for (int i = 0; i < sleepy_thread_count; i++) {
    80003f74:	00000493          	li	s1,0
    80003f78:	00100793          	li	a5,1
    80003f7c:	0297c863          	blt	a5,s1,80003fac <_Z12testSleepingv+0x5c>
        thread_create(&sleepyThread[i], sleepyRun, sleep_times + i);
    80003f80:	00349513          	slli	a0,s1,0x3
    80003f84:	fd040793          	addi	a5,s0,-48
    80003f88:	00a78633          	add	a2,a5,a0
    80003f8c:	00000597          	auipc	a1,0x0
    80003f90:	f2058593          	addi	a1,a1,-224 # 80003eac <_ZL9sleepyRunPv>
    80003f94:	fc040793          	addi	a5,s0,-64
    80003f98:	00a78533          	add	a0,a5,a0
    80003f9c:	00002097          	auipc	ra,0x2
    80003fa0:	e88080e7          	jalr	-376(ra) # 80005e24 <_Z13thread_createPP7_threadPFvPvES2_>
    for (int i = 0; i < sleepy_thread_count; i++) {
    80003fa4:	0014849b          	addiw	s1,s1,1
    80003fa8:	fd1ff06f          	j	80003f78 <_Z12testSleepingv+0x28>
    }

    while (!(finished[0] && finished[1])) {}
    80003fac:	00008797          	auipc	a5,0x8
    80003fb0:	c1c7c783          	lbu	a5,-996(a5) # 8000bbc8 <_ZL8finished>
    80003fb4:	fe078ce3          	beqz	a5,80003fac <_Z12testSleepingv+0x5c>
    80003fb8:	00008797          	auipc	a5,0x8
    80003fbc:	c117c783          	lbu	a5,-1007(a5) # 8000bbc9 <_ZL8finished+0x1>
    80003fc0:	fe0786e3          	beqz	a5,80003fac <_Z12testSleepingv+0x5c>
}
    80003fc4:	03813083          	ld	ra,56(sp)
    80003fc8:	03013403          	ld	s0,48(sp)
    80003fcc:	02813483          	ld	s1,40(sp)
    80003fd0:	04010113          	addi	sp,sp,64
    80003fd4:	00008067          	ret

0000000080003fd8 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80003fd8:	fe010113          	addi	sp,sp,-32
    80003fdc:	00113c23          	sd	ra,24(sp)
    80003fe0:	00813823          	sd	s0,16(sp)
    80003fe4:	00913423          	sd	s1,8(sp)
    80003fe8:	01213023          	sd	s2,0(sp)
    80003fec:	02010413          	addi	s0,sp,32
    80003ff0:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80003ff4:	00100793          	li	a5,1
    80003ff8:	02a7f863          	bgeu	a5,a0,80004028 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80003ffc:	00a00793          	li	a5,10
    80004000:	02f577b3          	remu	a5,a0,a5
    80004004:	02078e63          	beqz	a5,80004040 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    80004008:	fff48513          	addi	a0,s1,-1
    8000400c:	00000097          	auipc	ra,0x0
    80004010:	fcc080e7          	jalr	-52(ra) # 80003fd8 <_ZL9fibonaccim>
    80004014:	00050913          	mv	s2,a0
    80004018:	ffe48513          	addi	a0,s1,-2
    8000401c:	00000097          	auipc	ra,0x0
    80004020:	fbc080e7          	jalr	-68(ra) # 80003fd8 <_ZL9fibonaccim>
    80004024:	00a90533          	add	a0,s2,a0
}
    80004028:	01813083          	ld	ra,24(sp)
    8000402c:	01013403          	ld	s0,16(sp)
    80004030:	00813483          	ld	s1,8(sp)
    80004034:	00013903          	ld	s2,0(sp)
    80004038:	02010113          	addi	sp,sp,32
    8000403c:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    80004040:	00002097          	auipc	ra,0x2
    80004044:	e90080e7          	jalr	-368(ra) # 80005ed0 <_Z15thread_dispatchv>
    80004048:	fc1ff06f          	j	80004008 <_ZL9fibonaccim+0x30>

000000008000404c <_ZN7WorkerA11workerBodyAEPv>:
    void run() override {
        workerBodyD(nullptr);
    }
};

void WorkerA::workerBodyA(void *arg) {
    8000404c:	fe010113          	addi	sp,sp,-32
    80004050:	00113c23          	sd	ra,24(sp)
    80004054:	00813823          	sd	s0,16(sp)
    80004058:	00913423          	sd	s1,8(sp)
    8000405c:	01213023          	sd	s2,0(sp)
    80004060:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80004064:	00000913          	li	s2,0
    80004068:	0380006f          	j	800040a0 <_ZN7WorkerA11workerBodyAEPv+0x54>
        printString("A: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    8000406c:	00170713          	addi	a4,a4,1
    80004070:	000077b7          	lui	a5,0x7
    80004074:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80004078:	fee7fae3          	bgeu	a5,a4,8000406c <_ZN7WorkerA11workerBodyAEPv+0x20>
            thread_dispatch();
    8000407c:	00002097          	auipc	ra,0x2
    80004080:	e54080e7          	jalr	-428(ra) # 80005ed0 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80004084:	00148493          	addi	s1,s1,1
    80004088:	000027b7          	lui	a5,0x2
    8000408c:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80004090:	0097e663          	bltu	a5,s1,8000409c <_ZN7WorkerA11workerBodyAEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004094:	00000713          	li	a4,0
    80004098:	fd9ff06f          	j	80004070 <_ZN7WorkerA11workerBodyAEPv+0x24>
    for (uint64 i = 0; i < 10; i++) {
    8000409c:	00190913          	addi	s2,s2,1
    800040a0:	00900793          	li	a5,9
    800040a4:	0527e063          	bltu	a5,s2,800040e4 <_ZN7WorkerA11workerBodyAEPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    800040a8:	00005517          	auipc	a0,0x5
    800040ac:	3e850513          	addi	a0,a0,1000 # 80009490 <_ZTV1C+0xb8>
    800040b0:	fffff097          	auipc	ra,0xfffff
    800040b4:	544080e7          	jalr	1348(ra) # 800035f4 <_Z11printStringPKc>
    800040b8:	00000613          	li	a2,0
    800040bc:	00a00593          	li	a1,10
    800040c0:	0009051b          	sext.w	a0,s2
    800040c4:	fffff097          	auipc	ra,0xfffff
    800040c8:	6e0080e7          	jalr	1760(ra) # 800037a4 <_Z8printIntiii>
    800040cc:	00005517          	auipc	a0,0x5
    800040d0:	61c50513          	addi	a0,a0,1564 # 800096e8 <_ZTV7WorkerD+0x168>
    800040d4:	fffff097          	auipc	ra,0xfffff
    800040d8:	520080e7          	jalr	1312(ra) # 800035f4 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    800040dc:	00000493          	li	s1,0
    800040e0:	fa9ff06f          	j	80004088 <_ZN7WorkerA11workerBodyAEPv+0x3c>
        }
    }
    printString("A finished!\n");
    800040e4:	00005517          	auipc	a0,0x5
    800040e8:	38450513          	addi	a0,a0,900 # 80009468 <_ZTV1C+0x90>
    800040ec:	fffff097          	auipc	ra,0xfffff
    800040f0:	508080e7          	jalr	1288(ra) # 800035f4 <_Z11printStringPKc>
    finishedA = true;
    800040f4:	00100793          	li	a5,1
    800040f8:	00008717          	auipc	a4,0x8
    800040fc:	acf70aa3          	sb	a5,-1323(a4) # 8000bbcd <_ZL9finishedA>
}
    80004100:	01813083          	ld	ra,24(sp)
    80004104:	01013403          	ld	s0,16(sp)
    80004108:	00813483          	ld	s1,8(sp)
    8000410c:	00013903          	ld	s2,0(sp)
    80004110:	02010113          	addi	sp,sp,32
    80004114:	00008067          	ret

0000000080004118 <_ZN7WorkerB11workerBodyBEPv>:

void WorkerB::workerBodyB(void *arg) {
    80004118:	fe010113          	addi	sp,sp,-32
    8000411c:	00113c23          	sd	ra,24(sp)
    80004120:	00813823          	sd	s0,16(sp)
    80004124:	00913423          	sd	s1,8(sp)
    80004128:	01213023          	sd	s2,0(sp)
    8000412c:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80004130:	00000913          	li	s2,0
    80004134:	0380006f          	j	8000416c <_ZN7WorkerB11workerBodyBEPv+0x54>
        printString("B: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004138:	00170713          	addi	a4,a4,1
    8000413c:	000077b7          	lui	a5,0x7
    80004140:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80004144:	fee7fae3          	bgeu	a5,a4,80004138 <_ZN7WorkerB11workerBodyBEPv+0x20>
            thread_dispatch();
    80004148:	00002097          	auipc	ra,0x2
    8000414c:	d88080e7          	jalr	-632(ra) # 80005ed0 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80004150:	00148493          	addi	s1,s1,1
    80004154:	000027b7          	lui	a5,0x2
    80004158:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    8000415c:	0097e663          	bltu	a5,s1,80004168 <_ZN7WorkerB11workerBodyBEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004160:	00000713          	li	a4,0
    80004164:	fd9ff06f          	j	8000413c <_ZN7WorkerB11workerBodyBEPv+0x24>
    for (uint64 i = 0; i < 16; i++) {
    80004168:	00190913          	addi	s2,s2,1
    8000416c:	00f00793          	li	a5,15
    80004170:	0527e063          	bltu	a5,s2,800041b0 <_ZN7WorkerB11workerBodyBEPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    80004174:	00005517          	auipc	a0,0x5
    80004178:	30450513          	addi	a0,a0,772 # 80009478 <_ZTV1C+0xa0>
    8000417c:	fffff097          	auipc	ra,0xfffff
    80004180:	478080e7          	jalr	1144(ra) # 800035f4 <_Z11printStringPKc>
    80004184:	00000613          	li	a2,0
    80004188:	00a00593          	li	a1,10
    8000418c:	0009051b          	sext.w	a0,s2
    80004190:	fffff097          	auipc	ra,0xfffff
    80004194:	614080e7          	jalr	1556(ra) # 800037a4 <_Z8printIntiii>
    80004198:	00005517          	auipc	a0,0x5
    8000419c:	55050513          	addi	a0,a0,1360 # 800096e8 <_ZTV7WorkerD+0x168>
    800041a0:	fffff097          	auipc	ra,0xfffff
    800041a4:	454080e7          	jalr	1108(ra) # 800035f4 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    800041a8:	00000493          	li	s1,0
    800041ac:	fa9ff06f          	j	80004154 <_ZN7WorkerB11workerBodyBEPv+0x3c>
        }
    }
    printString("B finished!\n");
    800041b0:	00005517          	auipc	a0,0x5
    800041b4:	2d050513          	addi	a0,a0,720 # 80009480 <_ZTV1C+0xa8>
    800041b8:	fffff097          	auipc	ra,0xfffff
    800041bc:	43c080e7          	jalr	1084(ra) # 800035f4 <_Z11printStringPKc>
    finishedB = true;
    800041c0:	00100793          	li	a5,1
    800041c4:	00008717          	auipc	a4,0x8
    800041c8:	a0f70423          	sb	a5,-1528(a4) # 8000bbcc <_ZL9finishedB>
    thread_dispatch();
    800041cc:	00002097          	auipc	ra,0x2
    800041d0:	d04080e7          	jalr	-764(ra) # 80005ed0 <_Z15thread_dispatchv>
}
    800041d4:	01813083          	ld	ra,24(sp)
    800041d8:	01013403          	ld	s0,16(sp)
    800041dc:	00813483          	ld	s1,8(sp)
    800041e0:	00013903          	ld	s2,0(sp)
    800041e4:	02010113          	addi	sp,sp,32
    800041e8:	00008067          	ret

00000000800041ec <_ZN7WorkerC11workerBodyCEPv>:

void WorkerC::workerBodyC(void *arg) {
    800041ec:	fe010113          	addi	sp,sp,-32
    800041f0:	00113c23          	sd	ra,24(sp)
    800041f4:	00813823          	sd	s0,16(sp)
    800041f8:	00913423          	sd	s1,8(sp)
    800041fc:	01213023          	sd	s2,0(sp)
    80004200:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80004204:	00000493          	li	s1,0
    80004208:	0400006f          	j	80004248 <_ZN7WorkerC11workerBodyCEPv+0x5c>
    for (; i < 3; i++) {
        printString("C: i="); printInt(i); printString("\n");
    8000420c:	00005517          	auipc	a0,0x5
    80004210:	22c50513          	addi	a0,a0,556 # 80009438 <_ZTV1C+0x60>
    80004214:	fffff097          	auipc	ra,0xfffff
    80004218:	3e0080e7          	jalr	992(ra) # 800035f4 <_Z11printStringPKc>
    8000421c:	00000613          	li	a2,0
    80004220:	00a00593          	li	a1,10
    80004224:	00048513          	mv	a0,s1
    80004228:	fffff097          	auipc	ra,0xfffff
    8000422c:	57c080e7          	jalr	1404(ra) # 800037a4 <_Z8printIntiii>
    80004230:	00005517          	auipc	a0,0x5
    80004234:	4b850513          	addi	a0,a0,1208 # 800096e8 <_ZTV7WorkerD+0x168>
    80004238:	fffff097          	auipc	ra,0xfffff
    8000423c:	3bc080e7          	jalr	956(ra) # 800035f4 <_Z11printStringPKc>
    for (; i < 3; i++) {
    80004240:	0014849b          	addiw	s1,s1,1
    80004244:	0ff4f493          	andi	s1,s1,255
    80004248:	00200793          	li	a5,2
    8000424c:	fc97f0e3          	bgeu	a5,s1,8000420c <_ZN7WorkerC11workerBodyCEPv+0x20>
    }

    printString("C: dispatch\n");
    80004250:	00005517          	auipc	a0,0x5
    80004254:	1f050513          	addi	a0,a0,496 # 80009440 <_ZTV1C+0x68>
    80004258:	fffff097          	auipc	ra,0xfffff
    8000425c:	39c080e7          	jalr	924(ra) # 800035f4 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80004260:	00700313          	li	t1,7
    thread_dispatch();
    80004264:	00002097          	auipc	ra,0x2
    80004268:	c6c080e7          	jalr	-916(ra) # 80005ed0 <_Z15thread_dispatchv>

    uint64 t1 = 0;
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    8000426c:	00030913          	mv	s2,t1

    printString("C: t1="); printInt(t1); printString("\n");
    80004270:	00005517          	auipc	a0,0x5
    80004274:	1e050513          	addi	a0,a0,480 # 80009450 <_ZTV1C+0x78>
    80004278:	fffff097          	auipc	ra,0xfffff
    8000427c:	37c080e7          	jalr	892(ra) # 800035f4 <_Z11printStringPKc>
    80004280:	00000613          	li	a2,0
    80004284:	00a00593          	li	a1,10
    80004288:	0009051b          	sext.w	a0,s2
    8000428c:	fffff097          	auipc	ra,0xfffff
    80004290:	518080e7          	jalr	1304(ra) # 800037a4 <_Z8printIntiii>
    80004294:	00005517          	auipc	a0,0x5
    80004298:	45450513          	addi	a0,a0,1108 # 800096e8 <_ZTV7WorkerD+0x168>
    8000429c:	fffff097          	auipc	ra,0xfffff
    800042a0:	358080e7          	jalr	856(ra) # 800035f4 <_Z11printStringPKc>

    uint64 result = fibonacci(12);
    800042a4:	00c00513          	li	a0,12
    800042a8:	00000097          	auipc	ra,0x0
    800042ac:	d30080e7          	jalr	-720(ra) # 80003fd8 <_ZL9fibonaccim>
    800042b0:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    800042b4:	00005517          	auipc	a0,0x5
    800042b8:	1a450513          	addi	a0,a0,420 # 80009458 <_ZTV1C+0x80>
    800042bc:	fffff097          	auipc	ra,0xfffff
    800042c0:	338080e7          	jalr	824(ra) # 800035f4 <_Z11printStringPKc>
    800042c4:	00000613          	li	a2,0
    800042c8:	00a00593          	li	a1,10
    800042cc:	0009051b          	sext.w	a0,s2
    800042d0:	fffff097          	auipc	ra,0xfffff
    800042d4:	4d4080e7          	jalr	1236(ra) # 800037a4 <_Z8printIntiii>
    800042d8:	00005517          	auipc	a0,0x5
    800042dc:	41050513          	addi	a0,a0,1040 # 800096e8 <_ZTV7WorkerD+0x168>
    800042e0:	fffff097          	auipc	ra,0xfffff
    800042e4:	314080e7          	jalr	788(ra) # 800035f4 <_Z11printStringPKc>
    800042e8:	0400006f          	j	80004328 <_ZN7WorkerC11workerBodyCEPv+0x13c>

    for (; i < 6; i++) {
        printString("C: i="); printInt(i); printString("\n");
    800042ec:	00005517          	auipc	a0,0x5
    800042f0:	14c50513          	addi	a0,a0,332 # 80009438 <_ZTV1C+0x60>
    800042f4:	fffff097          	auipc	ra,0xfffff
    800042f8:	300080e7          	jalr	768(ra) # 800035f4 <_Z11printStringPKc>
    800042fc:	00000613          	li	a2,0
    80004300:	00a00593          	li	a1,10
    80004304:	00048513          	mv	a0,s1
    80004308:	fffff097          	auipc	ra,0xfffff
    8000430c:	49c080e7          	jalr	1180(ra) # 800037a4 <_Z8printIntiii>
    80004310:	00005517          	auipc	a0,0x5
    80004314:	3d850513          	addi	a0,a0,984 # 800096e8 <_ZTV7WorkerD+0x168>
    80004318:	fffff097          	auipc	ra,0xfffff
    8000431c:	2dc080e7          	jalr	732(ra) # 800035f4 <_Z11printStringPKc>
    for (; i < 6; i++) {
    80004320:	0014849b          	addiw	s1,s1,1
    80004324:	0ff4f493          	andi	s1,s1,255
    80004328:	00500793          	li	a5,5
    8000432c:	fc97f0e3          	bgeu	a5,s1,800042ec <_ZN7WorkerC11workerBodyCEPv+0x100>
    }

    printString("A finished!\n");
    80004330:	00005517          	auipc	a0,0x5
    80004334:	13850513          	addi	a0,a0,312 # 80009468 <_ZTV1C+0x90>
    80004338:	fffff097          	auipc	ra,0xfffff
    8000433c:	2bc080e7          	jalr	700(ra) # 800035f4 <_Z11printStringPKc>
    finishedC = true;
    80004340:	00100793          	li	a5,1
    80004344:	00008717          	auipc	a4,0x8
    80004348:	88f703a3          	sb	a5,-1913(a4) # 8000bbcb <_ZL9finishedC>
    thread_dispatch();
    8000434c:	00002097          	auipc	ra,0x2
    80004350:	b84080e7          	jalr	-1148(ra) # 80005ed0 <_Z15thread_dispatchv>
}
    80004354:	01813083          	ld	ra,24(sp)
    80004358:	01013403          	ld	s0,16(sp)
    8000435c:	00813483          	ld	s1,8(sp)
    80004360:	00013903          	ld	s2,0(sp)
    80004364:	02010113          	addi	sp,sp,32
    80004368:	00008067          	ret

000000008000436c <_ZN7WorkerD11workerBodyDEPv>:

void WorkerD::workerBodyD(void* arg) {
    8000436c:	fe010113          	addi	sp,sp,-32
    80004370:	00113c23          	sd	ra,24(sp)
    80004374:	00813823          	sd	s0,16(sp)
    80004378:	00913423          	sd	s1,8(sp)
    8000437c:	01213023          	sd	s2,0(sp)
    80004380:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80004384:	00a00493          	li	s1,10
    80004388:	0400006f          	j	800043c8 <_ZN7WorkerD11workerBodyDEPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    8000438c:	00005517          	auipc	a0,0x5
    80004390:	07450513          	addi	a0,a0,116 # 80009400 <_ZTV1C+0x28>
    80004394:	fffff097          	auipc	ra,0xfffff
    80004398:	260080e7          	jalr	608(ra) # 800035f4 <_Z11printStringPKc>
    8000439c:	00000613          	li	a2,0
    800043a0:	00a00593          	li	a1,10
    800043a4:	00048513          	mv	a0,s1
    800043a8:	fffff097          	auipc	ra,0xfffff
    800043ac:	3fc080e7          	jalr	1020(ra) # 800037a4 <_Z8printIntiii>
    800043b0:	00005517          	auipc	a0,0x5
    800043b4:	33850513          	addi	a0,a0,824 # 800096e8 <_ZTV7WorkerD+0x168>
    800043b8:	fffff097          	auipc	ra,0xfffff
    800043bc:	23c080e7          	jalr	572(ra) # 800035f4 <_Z11printStringPKc>
    for (; i < 13; i++) {
    800043c0:	0014849b          	addiw	s1,s1,1
    800043c4:	0ff4f493          	andi	s1,s1,255
    800043c8:	00c00793          	li	a5,12
    800043cc:	fc97f0e3          	bgeu	a5,s1,8000438c <_ZN7WorkerD11workerBodyDEPv+0x20>
    }

    printString("D: dispatch\n");
    800043d0:	00005517          	auipc	a0,0x5
    800043d4:	03850513          	addi	a0,a0,56 # 80009408 <_ZTV1C+0x30>
    800043d8:	fffff097          	auipc	ra,0xfffff
    800043dc:	21c080e7          	jalr	540(ra) # 800035f4 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    800043e0:	00500313          	li	t1,5
    thread_dispatch();
    800043e4:	00002097          	auipc	ra,0x2
    800043e8:	aec080e7          	jalr	-1300(ra) # 80005ed0 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    800043ec:	01000513          	li	a0,16
    800043f0:	00000097          	auipc	ra,0x0
    800043f4:	be8080e7          	jalr	-1048(ra) # 80003fd8 <_ZL9fibonaccim>
    800043f8:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    800043fc:	00005517          	auipc	a0,0x5
    80004400:	01c50513          	addi	a0,a0,28 # 80009418 <_ZTV1C+0x40>
    80004404:	fffff097          	auipc	ra,0xfffff
    80004408:	1f0080e7          	jalr	496(ra) # 800035f4 <_Z11printStringPKc>
    8000440c:	00000613          	li	a2,0
    80004410:	00a00593          	li	a1,10
    80004414:	0009051b          	sext.w	a0,s2
    80004418:	fffff097          	auipc	ra,0xfffff
    8000441c:	38c080e7          	jalr	908(ra) # 800037a4 <_Z8printIntiii>
    80004420:	00005517          	auipc	a0,0x5
    80004424:	2c850513          	addi	a0,a0,712 # 800096e8 <_ZTV7WorkerD+0x168>
    80004428:	fffff097          	auipc	ra,0xfffff
    8000442c:	1cc080e7          	jalr	460(ra) # 800035f4 <_Z11printStringPKc>
    80004430:	0400006f          	j	80004470 <_ZN7WorkerD11workerBodyDEPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80004434:	00005517          	auipc	a0,0x5
    80004438:	fcc50513          	addi	a0,a0,-52 # 80009400 <_ZTV1C+0x28>
    8000443c:	fffff097          	auipc	ra,0xfffff
    80004440:	1b8080e7          	jalr	440(ra) # 800035f4 <_Z11printStringPKc>
    80004444:	00000613          	li	a2,0
    80004448:	00a00593          	li	a1,10
    8000444c:	00048513          	mv	a0,s1
    80004450:	fffff097          	auipc	ra,0xfffff
    80004454:	354080e7          	jalr	852(ra) # 800037a4 <_Z8printIntiii>
    80004458:	00005517          	auipc	a0,0x5
    8000445c:	29050513          	addi	a0,a0,656 # 800096e8 <_ZTV7WorkerD+0x168>
    80004460:	fffff097          	auipc	ra,0xfffff
    80004464:	194080e7          	jalr	404(ra) # 800035f4 <_Z11printStringPKc>
    for (; i < 16; i++) {
    80004468:	0014849b          	addiw	s1,s1,1
    8000446c:	0ff4f493          	andi	s1,s1,255
    80004470:	00f00793          	li	a5,15
    80004474:	fc97f0e3          	bgeu	a5,s1,80004434 <_ZN7WorkerD11workerBodyDEPv+0xc8>
    }

    printString("D finished!\n");
    80004478:	00005517          	auipc	a0,0x5
    8000447c:	fb050513          	addi	a0,a0,-80 # 80009428 <_ZTV1C+0x50>
    80004480:	fffff097          	auipc	ra,0xfffff
    80004484:	174080e7          	jalr	372(ra) # 800035f4 <_Z11printStringPKc>
    finishedD = true;
    80004488:	00100793          	li	a5,1
    8000448c:	00007717          	auipc	a4,0x7
    80004490:	72f70f23          	sb	a5,1854(a4) # 8000bbca <_ZL9finishedD>
    thread_dispatch();
    80004494:	00002097          	auipc	ra,0x2
    80004498:	a3c080e7          	jalr	-1476(ra) # 80005ed0 <_Z15thread_dispatchv>
}
    8000449c:	01813083          	ld	ra,24(sp)
    800044a0:	01013403          	ld	s0,16(sp)
    800044a4:	00813483          	ld	s1,8(sp)
    800044a8:	00013903          	ld	s2,0(sp)
    800044ac:	02010113          	addi	sp,sp,32
    800044b0:	00008067          	ret

00000000800044b4 <_Z20Threads_CPP_API_testv>:


void Threads_CPP_API_test() {
    800044b4:	fc010113          	addi	sp,sp,-64
    800044b8:	02113c23          	sd	ra,56(sp)
    800044bc:	02813823          	sd	s0,48(sp)
    800044c0:	02913423          	sd	s1,40(sp)
    800044c4:	03213023          	sd	s2,32(sp)
    800044c8:	04010413          	addi	s0,sp,64
    Thread* threads[4];

    threads[0] = new WorkerA();
    800044cc:	02000513          	li	a0,32
    800044d0:	00002097          	auipc	ra,0x2
    800044d4:	c34080e7          	jalr	-972(ra) # 80006104 <_Znwm>
    800044d8:	00050493          	mv	s1,a0
    WorkerA():Thread() {}
    800044dc:	00002097          	auipc	ra,0x2
    800044e0:	d78080e7          	jalr	-648(ra) # 80006254 <_ZN6ThreadC1Ev>
    800044e4:	00005797          	auipc	a5,0x5
    800044e8:	03478793          	addi	a5,a5,52 # 80009518 <_ZTV7WorkerA+0x10>
    800044ec:	00f4b023          	sd	a5,0(s1)
    threads[0] = new WorkerA();
    800044f0:	fc943023          	sd	s1,-64(s0)
    printString("ThreadA created\n");
    800044f4:	00005517          	auipc	a0,0x5
    800044f8:	fa450513          	addi	a0,a0,-92 # 80009498 <_ZTV1C+0xc0>
    800044fc:	fffff097          	auipc	ra,0xfffff
    80004500:	0f8080e7          	jalr	248(ra) # 800035f4 <_Z11printStringPKc>

    threads[1] = new WorkerB();
    80004504:	02000513          	li	a0,32
    80004508:	00002097          	auipc	ra,0x2
    8000450c:	bfc080e7          	jalr	-1028(ra) # 80006104 <_Znwm>
    80004510:	00050493          	mv	s1,a0
    WorkerB():Thread() {}
    80004514:	00002097          	auipc	ra,0x2
    80004518:	d40080e7          	jalr	-704(ra) # 80006254 <_ZN6ThreadC1Ev>
    8000451c:	00005797          	auipc	a5,0x5
    80004520:	02478793          	addi	a5,a5,36 # 80009540 <_ZTV7WorkerB+0x10>
    80004524:	00f4b023          	sd	a5,0(s1)
    threads[1] = new WorkerB();
    80004528:	fc943423          	sd	s1,-56(s0)
    printString("ThreadB created\n");
    8000452c:	00005517          	auipc	a0,0x5
    80004530:	f8450513          	addi	a0,a0,-124 # 800094b0 <_ZTV1C+0xd8>
    80004534:	fffff097          	auipc	ra,0xfffff
    80004538:	0c0080e7          	jalr	192(ra) # 800035f4 <_Z11printStringPKc>

    threads[2] = new WorkerC();
    8000453c:	02000513          	li	a0,32
    80004540:	00002097          	auipc	ra,0x2
    80004544:	bc4080e7          	jalr	-1084(ra) # 80006104 <_Znwm>
    80004548:	00050493          	mv	s1,a0
    WorkerC():Thread() {}
    8000454c:	00002097          	auipc	ra,0x2
    80004550:	d08080e7          	jalr	-760(ra) # 80006254 <_ZN6ThreadC1Ev>
    80004554:	00005797          	auipc	a5,0x5
    80004558:	01478793          	addi	a5,a5,20 # 80009568 <_ZTV7WorkerC+0x10>
    8000455c:	00f4b023          	sd	a5,0(s1)
    threads[2] = new WorkerC();
    80004560:	fc943823          	sd	s1,-48(s0)
    printString("ThreadC created\n");
    80004564:	00005517          	auipc	a0,0x5
    80004568:	f6450513          	addi	a0,a0,-156 # 800094c8 <_ZTV1C+0xf0>
    8000456c:	fffff097          	auipc	ra,0xfffff
    80004570:	088080e7          	jalr	136(ra) # 800035f4 <_Z11printStringPKc>

    threads[3] = new WorkerD();
    80004574:	02000513          	li	a0,32
    80004578:	00002097          	auipc	ra,0x2
    8000457c:	b8c080e7          	jalr	-1140(ra) # 80006104 <_Znwm>
    80004580:	00050493          	mv	s1,a0
    WorkerD():Thread() {}
    80004584:	00002097          	auipc	ra,0x2
    80004588:	cd0080e7          	jalr	-816(ra) # 80006254 <_ZN6ThreadC1Ev>
    8000458c:	00005797          	auipc	a5,0x5
    80004590:	00478793          	addi	a5,a5,4 # 80009590 <_ZTV7WorkerD+0x10>
    80004594:	00f4b023          	sd	a5,0(s1)
    threads[3] = new WorkerD();
    80004598:	fc943c23          	sd	s1,-40(s0)
    printString("ThreadD created\n");
    8000459c:	00005517          	auipc	a0,0x5
    800045a0:	f4450513          	addi	a0,a0,-188 # 800094e0 <_ZTV1C+0x108>
    800045a4:	fffff097          	auipc	ra,0xfffff
    800045a8:	050080e7          	jalr	80(ra) # 800035f4 <_Z11printStringPKc>

    for(int i=0; i<4; i++) {
    800045ac:	00000493          	li	s1,0
    800045b0:	00300793          	li	a5,3
    800045b4:	0297c663          	blt	a5,s1,800045e0 <_Z20Threads_CPP_API_testv+0x12c>
        threads[i]->start();
    800045b8:	00349793          	slli	a5,s1,0x3
    800045bc:	fe040713          	addi	a4,s0,-32
    800045c0:	00f707b3          	add	a5,a4,a5
    800045c4:	fe07b503          	ld	a0,-32(a5)
    800045c8:	00002097          	auipc	ra,0x2
    800045cc:	cc4080e7          	jalr	-828(ra) # 8000628c <_ZN6Thread5startEv>
    for(int i=0; i<4; i++) {
    800045d0:	0014849b          	addiw	s1,s1,1
    800045d4:	fddff06f          	j	800045b0 <_Z20Threads_CPP_API_testv+0xfc>
    }

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        Thread::dispatch();
    800045d8:	00002097          	auipc	ra,0x2
    800045dc:	ce8080e7          	jalr	-792(ra) # 800062c0 <_ZN6Thread8dispatchEv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    800045e0:	00007797          	auipc	a5,0x7
    800045e4:	5ed7c783          	lbu	a5,1517(a5) # 8000bbcd <_ZL9finishedA>
    800045e8:	fe0788e3          	beqz	a5,800045d8 <_Z20Threads_CPP_API_testv+0x124>
    800045ec:	00007797          	auipc	a5,0x7
    800045f0:	5e07c783          	lbu	a5,1504(a5) # 8000bbcc <_ZL9finishedB>
    800045f4:	fe0782e3          	beqz	a5,800045d8 <_Z20Threads_CPP_API_testv+0x124>
    800045f8:	00007797          	auipc	a5,0x7
    800045fc:	5d37c783          	lbu	a5,1491(a5) # 8000bbcb <_ZL9finishedC>
    80004600:	fc078ce3          	beqz	a5,800045d8 <_Z20Threads_CPP_API_testv+0x124>
    80004604:	00007797          	auipc	a5,0x7
    80004608:	5c67c783          	lbu	a5,1478(a5) # 8000bbca <_ZL9finishedD>
    8000460c:	fc0786e3          	beqz	a5,800045d8 <_Z20Threads_CPP_API_testv+0x124>
    80004610:	fc040493          	addi	s1,s0,-64
    80004614:	0080006f          	j	8000461c <_Z20Threads_CPP_API_testv+0x168>
    }

    for (auto thread: threads) { delete thread; }
    80004618:	00848493          	addi	s1,s1,8
    8000461c:	fe040793          	addi	a5,s0,-32
    80004620:	08f48663          	beq	s1,a5,800046ac <_Z20Threads_CPP_API_testv+0x1f8>
    80004624:	0004b503          	ld	a0,0(s1)
    80004628:	fe0508e3          	beqz	a0,80004618 <_Z20Threads_CPP_API_testv+0x164>
    8000462c:	00053783          	ld	a5,0(a0)
    80004630:	0107b783          	ld	a5,16(a5)
    80004634:	000780e7          	jalr	a5
    80004638:	fe1ff06f          	j	80004618 <_Z20Threads_CPP_API_testv+0x164>
    threads[0] = new WorkerA();
    8000463c:	00050913          	mv	s2,a0
    80004640:	00048513          	mv	a0,s1
    80004644:	00002097          	auipc	ra,0x2
    80004648:	b10080e7          	jalr	-1264(ra) # 80006154 <_ZdlPv>
    8000464c:	00090513          	mv	a0,s2
    80004650:	00008097          	auipc	ra,0x8
    80004654:	6e8080e7          	jalr	1768(ra) # 8000cd38 <_Unwind_Resume>
    threads[1] = new WorkerB();
    80004658:	00050913          	mv	s2,a0
    8000465c:	00048513          	mv	a0,s1
    80004660:	00002097          	auipc	ra,0x2
    80004664:	af4080e7          	jalr	-1292(ra) # 80006154 <_ZdlPv>
    80004668:	00090513          	mv	a0,s2
    8000466c:	00008097          	auipc	ra,0x8
    80004670:	6cc080e7          	jalr	1740(ra) # 8000cd38 <_Unwind_Resume>
    threads[2] = new WorkerC();
    80004674:	00050913          	mv	s2,a0
    80004678:	00048513          	mv	a0,s1
    8000467c:	00002097          	auipc	ra,0x2
    80004680:	ad8080e7          	jalr	-1320(ra) # 80006154 <_ZdlPv>
    80004684:	00090513          	mv	a0,s2
    80004688:	00008097          	auipc	ra,0x8
    8000468c:	6b0080e7          	jalr	1712(ra) # 8000cd38 <_Unwind_Resume>
    threads[3] = new WorkerD();
    80004690:	00050913          	mv	s2,a0
    80004694:	00048513          	mv	a0,s1
    80004698:	00002097          	auipc	ra,0x2
    8000469c:	abc080e7          	jalr	-1348(ra) # 80006154 <_ZdlPv>
    800046a0:	00090513          	mv	a0,s2
    800046a4:	00008097          	auipc	ra,0x8
    800046a8:	694080e7          	jalr	1684(ra) # 8000cd38 <_Unwind_Resume>
}
    800046ac:	03813083          	ld	ra,56(sp)
    800046b0:	03013403          	ld	s0,48(sp)
    800046b4:	02813483          	ld	s1,40(sp)
    800046b8:	02013903          	ld	s2,32(sp)
    800046bc:	04010113          	addi	sp,sp,64
    800046c0:	00008067          	ret

00000000800046c4 <_ZN7WorkerAD1Ev>:
class WorkerA: public Thread {
    800046c4:	ff010113          	addi	sp,sp,-16
    800046c8:	00113423          	sd	ra,8(sp)
    800046cc:	00813023          	sd	s0,0(sp)
    800046d0:	01010413          	addi	s0,sp,16
    800046d4:	00005797          	auipc	a5,0x5
    800046d8:	e4478793          	addi	a5,a5,-444 # 80009518 <_ZTV7WorkerA+0x10>
    800046dc:	00f53023          	sd	a5,0(a0)
    800046e0:	00002097          	auipc	ra,0x2
    800046e4:	99c080e7          	jalr	-1636(ra) # 8000607c <_ZN6ThreadD1Ev>
    800046e8:	00813083          	ld	ra,8(sp)
    800046ec:	00013403          	ld	s0,0(sp)
    800046f0:	01010113          	addi	sp,sp,16
    800046f4:	00008067          	ret

00000000800046f8 <_ZN7WorkerAD0Ev>:
    800046f8:	fe010113          	addi	sp,sp,-32
    800046fc:	00113c23          	sd	ra,24(sp)
    80004700:	00813823          	sd	s0,16(sp)
    80004704:	00913423          	sd	s1,8(sp)
    80004708:	02010413          	addi	s0,sp,32
    8000470c:	00050493          	mv	s1,a0
    80004710:	00005797          	auipc	a5,0x5
    80004714:	e0878793          	addi	a5,a5,-504 # 80009518 <_ZTV7WorkerA+0x10>
    80004718:	00f53023          	sd	a5,0(a0)
    8000471c:	00002097          	auipc	ra,0x2
    80004720:	960080e7          	jalr	-1696(ra) # 8000607c <_ZN6ThreadD1Ev>
    80004724:	00048513          	mv	a0,s1
    80004728:	00002097          	auipc	ra,0x2
    8000472c:	a2c080e7          	jalr	-1492(ra) # 80006154 <_ZdlPv>
    80004730:	01813083          	ld	ra,24(sp)
    80004734:	01013403          	ld	s0,16(sp)
    80004738:	00813483          	ld	s1,8(sp)
    8000473c:	02010113          	addi	sp,sp,32
    80004740:	00008067          	ret

0000000080004744 <_ZN7WorkerBD1Ev>:
class WorkerB: public Thread {
    80004744:	ff010113          	addi	sp,sp,-16
    80004748:	00113423          	sd	ra,8(sp)
    8000474c:	00813023          	sd	s0,0(sp)
    80004750:	01010413          	addi	s0,sp,16
    80004754:	00005797          	auipc	a5,0x5
    80004758:	dec78793          	addi	a5,a5,-532 # 80009540 <_ZTV7WorkerB+0x10>
    8000475c:	00f53023          	sd	a5,0(a0)
    80004760:	00002097          	auipc	ra,0x2
    80004764:	91c080e7          	jalr	-1764(ra) # 8000607c <_ZN6ThreadD1Ev>
    80004768:	00813083          	ld	ra,8(sp)
    8000476c:	00013403          	ld	s0,0(sp)
    80004770:	01010113          	addi	sp,sp,16
    80004774:	00008067          	ret

0000000080004778 <_ZN7WorkerBD0Ev>:
    80004778:	fe010113          	addi	sp,sp,-32
    8000477c:	00113c23          	sd	ra,24(sp)
    80004780:	00813823          	sd	s0,16(sp)
    80004784:	00913423          	sd	s1,8(sp)
    80004788:	02010413          	addi	s0,sp,32
    8000478c:	00050493          	mv	s1,a0
    80004790:	00005797          	auipc	a5,0x5
    80004794:	db078793          	addi	a5,a5,-592 # 80009540 <_ZTV7WorkerB+0x10>
    80004798:	00f53023          	sd	a5,0(a0)
    8000479c:	00002097          	auipc	ra,0x2
    800047a0:	8e0080e7          	jalr	-1824(ra) # 8000607c <_ZN6ThreadD1Ev>
    800047a4:	00048513          	mv	a0,s1
    800047a8:	00002097          	auipc	ra,0x2
    800047ac:	9ac080e7          	jalr	-1620(ra) # 80006154 <_ZdlPv>
    800047b0:	01813083          	ld	ra,24(sp)
    800047b4:	01013403          	ld	s0,16(sp)
    800047b8:	00813483          	ld	s1,8(sp)
    800047bc:	02010113          	addi	sp,sp,32
    800047c0:	00008067          	ret

00000000800047c4 <_ZN7WorkerCD1Ev>:
class WorkerC: public Thread {
    800047c4:	ff010113          	addi	sp,sp,-16
    800047c8:	00113423          	sd	ra,8(sp)
    800047cc:	00813023          	sd	s0,0(sp)
    800047d0:	01010413          	addi	s0,sp,16
    800047d4:	00005797          	auipc	a5,0x5
    800047d8:	d9478793          	addi	a5,a5,-620 # 80009568 <_ZTV7WorkerC+0x10>
    800047dc:	00f53023          	sd	a5,0(a0)
    800047e0:	00002097          	auipc	ra,0x2
    800047e4:	89c080e7          	jalr	-1892(ra) # 8000607c <_ZN6ThreadD1Ev>
    800047e8:	00813083          	ld	ra,8(sp)
    800047ec:	00013403          	ld	s0,0(sp)
    800047f0:	01010113          	addi	sp,sp,16
    800047f4:	00008067          	ret

00000000800047f8 <_ZN7WorkerCD0Ev>:
    800047f8:	fe010113          	addi	sp,sp,-32
    800047fc:	00113c23          	sd	ra,24(sp)
    80004800:	00813823          	sd	s0,16(sp)
    80004804:	00913423          	sd	s1,8(sp)
    80004808:	02010413          	addi	s0,sp,32
    8000480c:	00050493          	mv	s1,a0
    80004810:	00005797          	auipc	a5,0x5
    80004814:	d5878793          	addi	a5,a5,-680 # 80009568 <_ZTV7WorkerC+0x10>
    80004818:	00f53023          	sd	a5,0(a0)
    8000481c:	00002097          	auipc	ra,0x2
    80004820:	860080e7          	jalr	-1952(ra) # 8000607c <_ZN6ThreadD1Ev>
    80004824:	00048513          	mv	a0,s1
    80004828:	00002097          	auipc	ra,0x2
    8000482c:	92c080e7          	jalr	-1748(ra) # 80006154 <_ZdlPv>
    80004830:	01813083          	ld	ra,24(sp)
    80004834:	01013403          	ld	s0,16(sp)
    80004838:	00813483          	ld	s1,8(sp)
    8000483c:	02010113          	addi	sp,sp,32
    80004840:	00008067          	ret

0000000080004844 <_ZN7WorkerDD1Ev>:
class WorkerD: public Thread {
    80004844:	ff010113          	addi	sp,sp,-16
    80004848:	00113423          	sd	ra,8(sp)
    8000484c:	00813023          	sd	s0,0(sp)
    80004850:	01010413          	addi	s0,sp,16
    80004854:	00005797          	auipc	a5,0x5
    80004858:	d3c78793          	addi	a5,a5,-708 # 80009590 <_ZTV7WorkerD+0x10>
    8000485c:	00f53023          	sd	a5,0(a0)
    80004860:	00002097          	auipc	ra,0x2
    80004864:	81c080e7          	jalr	-2020(ra) # 8000607c <_ZN6ThreadD1Ev>
    80004868:	00813083          	ld	ra,8(sp)
    8000486c:	00013403          	ld	s0,0(sp)
    80004870:	01010113          	addi	sp,sp,16
    80004874:	00008067          	ret

0000000080004878 <_ZN7WorkerDD0Ev>:
    80004878:	fe010113          	addi	sp,sp,-32
    8000487c:	00113c23          	sd	ra,24(sp)
    80004880:	00813823          	sd	s0,16(sp)
    80004884:	00913423          	sd	s1,8(sp)
    80004888:	02010413          	addi	s0,sp,32
    8000488c:	00050493          	mv	s1,a0
    80004890:	00005797          	auipc	a5,0x5
    80004894:	d0078793          	addi	a5,a5,-768 # 80009590 <_ZTV7WorkerD+0x10>
    80004898:	00f53023          	sd	a5,0(a0)
    8000489c:	00001097          	auipc	ra,0x1
    800048a0:	7e0080e7          	jalr	2016(ra) # 8000607c <_ZN6ThreadD1Ev>
    800048a4:	00048513          	mv	a0,s1
    800048a8:	00002097          	auipc	ra,0x2
    800048ac:	8ac080e7          	jalr	-1876(ra) # 80006154 <_ZdlPv>
    800048b0:	01813083          	ld	ra,24(sp)
    800048b4:	01013403          	ld	s0,16(sp)
    800048b8:	00813483          	ld	s1,8(sp)
    800048bc:	02010113          	addi	sp,sp,32
    800048c0:	00008067          	ret

00000000800048c4 <_ZN7WorkerA3runEv>:
    void run() override {
    800048c4:	ff010113          	addi	sp,sp,-16
    800048c8:	00113423          	sd	ra,8(sp)
    800048cc:	00813023          	sd	s0,0(sp)
    800048d0:	01010413          	addi	s0,sp,16
        workerBodyA(nullptr);
    800048d4:	00000593          	li	a1,0
    800048d8:	fffff097          	auipc	ra,0xfffff
    800048dc:	774080e7          	jalr	1908(ra) # 8000404c <_ZN7WorkerA11workerBodyAEPv>
    }
    800048e0:	00813083          	ld	ra,8(sp)
    800048e4:	00013403          	ld	s0,0(sp)
    800048e8:	01010113          	addi	sp,sp,16
    800048ec:	00008067          	ret

00000000800048f0 <_ZN7WorkerB3runEv>:
    void run() override {
    800048f0:	ff010113          	addi	sp,sp,-16
    800048f4:	00113423          	sd	ra,8(sp)
    800048f8:	00813023          	sd	s0,0(sp)
    800048fc:	01010413          	addi	s0,sp,16
        workerBodyB(nullptr);
    80004900:	00000593          	li	a1,0
    80004904:	00000097          	auipc	ra,0x0
    80004908:	814080e7          	jalr	-2028(ra) # 80004118 <_ZN7WorkerB11workerBodyBEPv>
    }
    8000490c:	00813083          	ld	ra,8(sp)
    80004910:	00013403          	ld	s0,0(sp)
    80004914:	01010113          	addi	sp,sp,16
    80004918:	00008067          	ret

000000008000491c <_ZN7WorkerC3runEv>:
    void run() override {
    8000491c:	ff010113          	addi	sp,sp,-16
    80004920:	00113423          	sd	ra,8(sp)
    80004924:	00813023          	sd	s0,0(sp)
    80004928:	01010413          	addi	s0,sp,16
        workerBodyC(nullptr);
    8000492c:	00000593          	li	a1,0
    80004930:	00000097          	auipc	ra,0x0
    80004934:	8bc080e7          	jalr	-1860(ra) # 800041ec <_ZN7WorkerC11workerBodyCEPv>
    }
    80004938:	00813083          	ld	ra,8(sp)
    8000493c:	00013403          	ld	s0,0(sp)
    80004940:	01010113          	addi	sp,sp,16
    80004944:	00008067          	ret

0000000080004948 <_ZN7WorkerD3runEv>:
    void run() override {
    80004948:	ff010113          	addi	sp,sp,-16
    8000494c:	00113423          	sd	ra,8(sp)
    80004950:	00813023          	sd	s0,0(sp)
    80004954:	01010413          	addi	s0,sp,16
        workerBodyD(nullptr);
    80004958:	00000593          	li	a1,0
    8000495c:	00000097          	auipc	ra,0x0
    80004960:	a10080e7          	jalr	-1520(ra) # 8000436c <_ZN7WorkerD11workerBodyDEPv>
    }
    80004964:	00813083          	ld	ra,8(sp)
    80004968:	00013403          	ld	s0,0(sp)
    8000496c:	01010113          	addi	sp,sp,16
    80004970:	00008067          	ret

0000000080004974 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80004974:	fe010113          	addi	sp,sp,-32
    80004978:	00113c23          	sd	ra,24(sp)
    8000497c:	00813823          	sd	s0,16(sp)
    80004980:	00913423          	sd	s1,8(sp)
    80004984:	01213023          	sd	s2,0(sp)
    80004988:	02010413          	addi	s0,sp,32
    8000498c:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80004990:	00100793          	li	a5,1
    80004994:	02a7f863          	bgeu	a5,a0,800049c4 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80004998:	00a00793          	li	a5,10
    8000499c:	02f577b3          	remu	a5,a0,a5
    800049a0:	02078e63          	beqz	a5,800049dc <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    800049a4:	fff48513          	addi	a0,s1,-1
    800049a8:	00000097          	auipc	ra,0x0
    800049ac:	fcc080e7          	jalr	-52(ra) # 80004974 <_ZL9fibonaccim>
    800049b0:	00050913          	mv	s2,a0
    800049b4:	ffe48513          	addi	a0,s1,-2
    800049b8:	00000097          	auipc	ra,0x0
    800049bc:	fbc080e7          	jalr	-68(ra) # 80004974 <_ZL9fibonaccim>
    800049c0:	00a90533          	add	a0,s2,a0
}
    800049c4:	01813083          	ld	ra,24(sp)
    800049c8:	01013403          	ld	s0,16(sp)
    800049cc:	00813483          	ld	s1,8(sp)
    800049d0:	00013903          	ld	s2,0(sp)
    800049d4:	02010113          	addi	sp,sp,32
    800049d8:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    800049dc:	00001097          	auipc	ra,0x1
    800049e0:	4f4080e7          	jalr	1268(ra) # 80005ed0 <_Z15thread_dispatchv>
    800049e4:	fc1ff06f          	j	800049a4 <_ZL9fibonaccim+0x30>

00000000800049e8 <_ZL11workerBodyDPv>:
    printString("A finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    800049e8:	fe010113          	addi	sp,sp,-32
    800049ec:	00113c23          	sd	ra,24(sp)
    800049f0:	00813823          	sd	s0,16(sp)
    800049f4:	00913423          	sd	s1,8(sp)
    800049f8:	01213023          	sd	s2,0(sp)
    800049fc:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80004a00:	00a00493          	li	s1,10
    80004a04:	0400006f          	j	80004a44 <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80004a08:	00005517          	auipc	a0,0x5
    80004a0c:	9f850513          	addi	a0,a0,-1544 # 80009400 <_ZTV1C+0x28>
    80004a10:	fffff097          	auipc	ra,0xfffff
    80004a14:	be4080e7          	jalr	-1052(ra) # 800035f4 <_Z11printStringPKc>
    80004a18:	00000613          	li	a2,0
    80004a1c:	00a00593          	li	a1,10
    80004a20:	00048513          	mv	a0,s1
    80004a24:	fffff097          	auipc	ra,0xfffff
    80004a28:	d80080e7          	jalr	-640(ra) # 800037a4 <_Z8printIntiii>
    80004a2c:	00005517          	auipc	a0,0x5
    80004a30:	cbc50513          	addi	a0,a0,-836 # 800096e8 <_ZTV7WorkerD+0x168>
    80004a34:	fffff097          	auipc	ra,0xfffff
    80004a38:	bc0080e7          	jalr	-1088(ra) # 800035f4 <_Z11printStringPKc>
    for (; i < 13; i++) {
    80004a3c:	0014849b          	addiw	s1,s1,1
    80004a40:	0ff4f493          	andi	s1,s1,255
    80004a44:	00c00793          	li	a5,12
    80004a48:	fc97f0e3          	bgeu	a5,s1,80004a08 <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    80004a4c:	00005517          	auipc	a0,0x5
    80004a50:	9bc50513          	addi	a0,a0,-1604 # 80009408 <_ZTV1C+0x30>
    80004a54:	fffff097          	auipc	ra,0xfffff
    80004a58:	ba0080e7          	jalr	-1120(ra) # 800035f4 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80004a5c:	00500313          	li	t1,5
    thread_dispatch();
    80004a60:	00001097          	auipc	ra,0x1
    80004a64:	470080e7          	jalr	1136(ra) # 80005ed0 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    80004a68:	01000513          	li	a0,16
    80004a6c:	00000097          	auipc	ra,0x0
    80004a70:	f08080e7          	jalr	-248(ra) # 80004974 <_ZL9fibonaccim>
    80004a74:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80004a78:	00005517          	auipc	a0,0x5
    80004a7c:	9a050513          	addi	a0,a0,-1632 # 80009418 <_ZTV1C+0x40>
    80004a80:	fffff097          	auipc	ra,0xfffff
    80004a84:	b74080e7          	jalr	-1164(ra) # 800035f4 <_Z11printStringPKc>
    80004a88:	00000613          	li	a2,0
    80004a8c:	00a00593          	li	a1,10
    80004a90:	0009051b          	sext.w	a0,s2
    80004a94:	fffff097          	auipc	ra,0xfffff
    80004a98:	d10080e7          	jalr	-752(ra) # 800037a4 <_Z8printIntiii>
    80004a9c:	00005517          	auipc	a0,0x5
    80004aa0:	c4c50513          	addi	a0,a0,-948 # 800096e8 <_ZTV7WorkerD+0x168>
    80004aa4:	fffff097          	auipc	ra,0xfffff
    80004aa8:	b50080e7          	jalr	-1200(ra) # 800035f4 <_Z11printStringPKc>
    80004aac:	0400006f          	j	80004aec <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80004ab0:	00005517          	auipc	a0,0x5
    80004ab4:	95050513          	addi	a0,a0,-1712 # 80009400 <_ZTV1C+0x28>
    80004ab8:	fffff097          	auipc	ra,0xfffff
    80004abc:	b3c080e7          	jalr	-1220(ra) # 800035f4 <_Z11printStringPKc>
    80004ac0:	00000613          	li	a2,0
    80004ac4:	00a00593          	li	a1,10
    80004ac8:	00048513          	mv	a0,s1
    80004acc:	fffff097          	auipc	ra,0xfffff
    80004ad0:	cd8080e7          	jalr	-808(ra) # 800037a4 <_Z8printIntiii>
    80004ad4:	00005517          	auipc	a0,0x5
    80004ad8:	c1450513          	addi	a0,a0,-1004 # 800096e8 <_ZTV7WorkerD+0x168>
    80004adc:	fffff097          	auipc	ra,0xfffff
    80004ae0:	b18080e7          	jalr	-1256(ra) # 800035f4 <_Z11printStringPKc>
    for (; i < 16; i++) {
    80004ae4:	0014849b          	addiw	s1,s1,1
    80004ae8:	0ff4f493          	andi	s1,s1,255
    80004aec:	00f00793          	li	a5,15
    80004af0:	fc97f0e3          	bgeu	a5,s1,80004ab0 <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    80004af4:	00005517          	auipc	a0,0x5
    80004af8:	93450513          	addi	a0,a0,-1740 # 80009428 <_ZTV1C+0x50>
    80004afc:	fffff097          	auipc	ra,0xfffff
    80004b00:	af8080e7          	jalr	-1288(ra) # 800035f4 <_Z11printStringPKc>
    finishedD = true;
    80004b04:	00100793          	li	a5,1
    80004b08:	00007717          	auipc	a4,0x7
    80004b0c:	0cf70323          	sb	a5,198(a4) # 8000bbce <_ZL9finishedD>
    thread_dispatch();
    80004b10:	00001097          	auipc	ra,0x1
    80004b14:	3c0080e7          	jalr	960(ra) # 80005ed0 <_Z15thread_dispatchv>
}
    80004b18:	01813083          	ld	ra,24(sp)
    80004b1c:	01013403          	ld	s0,16(sp)
    80004b20:	00813483          	ld	s1,8(sp)
    80004b24:	00013903          	ld	s2,0(sp)
    80004b28:	02010113          	addi	sp,sp,32
    80004b2c:	00008067          	ret

0000000080004b30 <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    80004b30:	fe010113          	addi	sp,sp,-32
    80004b34:	00113c23          	sd	ra,24(sp)
    80004b38:	00813823          	sd	s0,16(sp)
    80004b3c:	00913423          	sd	s1,8(sp)
    80004b40:	01213023          	sd	s2,0(sp)
    80004b44:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80004b48:	00000493          	li	s1,0
    80004b4c:	0400006f          	j	80004b8c <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    80004b50:	00005517          	auipc	a0,0x5
    80004b54:	8e850513          	addi	a0,a0,-1816 # 80009438 <_ZTV1C+0x60>
    80004b58:	fffff097          	auipc	ra,0xfffff
    80004b5c:	a9c080e7          	jalr	-1380(ra) # 800035f4 <_Z11printStringPKc>
    80004b60:	00000613          	li	a2,0
    80004b64:	00a00593          	li	a1,10
    80004b68:	00048513          	mv	a0,s1
    80004b6c:	fffff097          	auipc	ra,0xfffff
    80004b70:	c38080e7          	jalr	-968(ra) # 800037a4 <_Z8printIntiii>
    80004b74:	00005517          	auipc	a0,0x5
    80004b78:	b7450513          	addi	a0,a0,-1164 # 800096e8 <_ZTV7WorkerD+0x168>
    80004b7c:	fffff097          	auipc	ra,0xfffff
    80004b80:	a78080e7          	jalr	-1416(ra) # 800035f4 <_Z11printStringPKc>
    for (; i < 3; i++) {
    80004b84:	0014849b          	addiw	s1,s1,1
    80004b88:	0ff4f493          	andi	s1,s1,255
    80004b8c:	00200793          	li	a5,2
    80004b90:	fc97f0e3          	bgeu	a5,s1,80004b50 <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    80004b94:	00005517          	auipc	a0,0x5
    80004b98:	8ac50513          	addi	a0,a0,-1876 # 80009440 <_ZTV1C+0x68>
    80004b9c:	fffff097          	auipc	ra,0xfffff
    80004ba0:	a58080e7          	jalr	-1448(ra) # 800035f4 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80004ba4:	00700313          	li	t1,7
    thread_dispatch();
    80004ba8:	00001097          	auipc	ra,0x1
    80004bac:	328080e7          	jalr	808(ra) # 80005ed0 <_Z15thread_dispatchv>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80004bb0:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    80004bb4:	00005517          	auipc	a0,0x5
    80004bb8:	89c50513          	addi	a0,a0,-1892 # 80009450 <_ZTV1C+0x78>
    80004bbc:	fffff097          	auipc	ra,0xfffff
    80004bc0:	a38080e7          	jalr	-1480(ra) # 800035f4 <_Z11printStringPKc>
    80004bc4:	00000613          	li	a2,0
    80004bc8:	00a00593          	li	a1,10
    80004bcc:	0009051b          	sext.w	a0,s2
    80004bd0:	fffff097          	auipc	ra,0xfffff
    80004bd4:	bd4080e7          	jalr	-1068(ra) # 800037a4 <_Z8printIntiii>
    80004bd8:	00005517          	auipc	a0,0x5
    80004bdc:	b1050513          	addi	a0,a0,-1264 # 800096e8 <_ZTV7WorkerD+0x168>
    80004be0:	fffff097          	auipc	ra,0xfffff
    80004be4:	a14080e7          	jalr	-1516(ra) # 800035f4 <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    80004be8:	00c00513          	li	a0,12
    80004bec:	00000097          	auipc	ra,0x0
    80004bf0:	d88080e7          	jalr	-632(ra) # 80004974 <_ZL9fibonaccim>
    80004bf4:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80004bf8:	00005517          	auipc	a0,0x5
    80004bfc:	86050513          	addi	a0,a0,-1952 # 80009458 <_ZTV1C+0x80>
    80004c00:	fffff097          	auipc	ra,0xfffff
    80004c04:	9f4080e7          	jalr	-1548(ra) # 800035f4 <_Z11printStringPKc>
    80004c08:	00000613          	li	a2,0
    80004c0c:	00a00593          	li	a1,10
    80004c10:	0009051b          	sext.w	a0,s2
    80004c14:	fffff097          	auipc	ra,0xfffff
    80004c18:	b90080e7          	jalr	-1136(ra) # 800037a4 <_Z8printIntiii>
    80004c1c:	00005517          	auipc	a0,0x5
    80004c20:	acc50513          	addi	a0,a0,-1332 # 800096e8 <_ZTV7WorkerD+0x168>
    80004c24:	fffff097          	auipc	ra,0xfffff
    80004c28:	9d0080e7          	jalr	-1584(ra) # 800035f4 <_Z11printStringPKc>
    80004c2c:	0400006f          	j	80004c6c <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    80004c30:	00005517          	auipc	a0,0x5
    80004c34:	80850513          	addi	a0,a0,-2040 # 80009438 <_ZTV1C+0x60>
    80004c38:	fffff097          	auipc	ra,0xfffff
    80004c3c:	9bc080e7          	jalr	-1604(ra) # 800035f4 <_Z11printStringPKc>
    80004c40:	00000613          	li	a2,0
    80004c44:	00a00593          	li	a1,10
    80004c48:	00048513          	mv	a0,s1
    80004c4c:	fffff097          	auipc	ra,0xfffff
    80004c50:	b58080e7          	jalr	-1192(ra) # 800037a4 <_Z8printIntiii>
    80004c54:	00005517          	auipc	a0,0x5
    80004c58:	a9450513          	addi	a0,a0,-1388 # 800096e8 <_ZTV7WorkerD+0x168>
    80004c5c:	fffff097          	auipc	ra,0xfffff
    80004c60:	998080e7          	jalr	-1640(ra) # 800035f4 <_Z11printStringPKc>
    for (; i < 6; i++) {
    80004c64:	0014849b          	addiw	s1,s1,1
    80004c68:	0ff4f493          	andi	s1,s1,255
    80004c6c:	00500793          	li	a5,5
    80004c70:	fc97f0e3          	bgeu	a5,s1,80004c30 <_ZL11workerBodyCPv+0x100>
    printString("A finished!\n");
    80004c74:	00004517          	auipc	a0,0x4
    80004c78:	7f450513          	addi	a0,a0,2036 # 80009468 <_ZTV1C+0x90>
    80004c7c:	fffff097          	auipc	ra,0xfffff
    80004c80:	978080e7          	jalr	-1672(ra) # 800035f4 <_Z11printStringPKc>
    finishedC = true;
    80004c84:	00100793          	li	a5,1
    80004c88:	00007717          	auipc	a4,0x7
    80004c8c:	f4f703a3          	sb	a5,-185(a4) # 8000bbcf <_ZL9finishedC>
    thread_dispatch();
    80004c90:	00001097          	auipc	ra,0x1
    80004c94:	240080e7          	jalr	576(ra) # 80005ed0 <_Z15thread_dispatchv>
}
    80004c98:	01813083          	ld	ra,24(sp)
    80004c9c:	01013403          	ld	s0,16(sp)
    80004ca0:	00813483          	ld	s1,8(sp)
    80004ca4:	00013903          	ld	s2,0(sp)
    80004ca8:	02010113          	addi	sp,sp,32
    80004cac:	00008067          	ret

0000000080004cb0 <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    80004cb0:	fe010113          	addi	sp,sp,-32
    80004cb4:	00113c23          	sd	ra,24(sp)
    80004cb8:	00813823          	sd	s0,16(sp)
    80004cbc:	00913423          	sd	s1,8(sp)
    80004cc0:	01213023          	sd	s2,0(sp)
    80004cc4:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80004cc8:	00000913          	li	s2,0
    80004ccc:	0380006f          	j	80004d04 <_ZL11workerBodyBPv+0x54>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004cd0:	00170713          	addi	a4,a4,1
    80004cd4:	000077b7          	lui	a5,0x7
    80004cd8:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80004cdc:	fee7fae3          	bgeu	a5,a4,80004cd0 <_ZL11workerBodyBPv+0x20>
            thread_dispatch();
    80004ce0:	00001097          	auipc	ra,0x1
    80004ce4:	1f0080e7          	jalr	496(ra) # 80005ed0 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80004ce8:	00148493          	addi	s1,s1,1
    80004cec:	000027b7          	lui	a5,0x2
    80004cf0:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80004cf4:	0097e663          	bltu	a5,s1,80004d00 <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004cf8:	00000713          	li	a4,0
    80004cfc:	fd9ff06f          	j	80004cd4 <_ZL11workerBodyBPv+0x24>
    for (uint64 i = 0; i < 16; i++) {
    80004d00:	00190913          	addi	s2,s2,1
    80004d04:	00f00793          	li	a5,15
    80004d08:	0527e063          	bltu	a5,s2,80004d48 <_ZL11workerBodyBPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    80004d0c:	00004517          	auipc	a0,0x4
    80004d10:	76c50513          	addi	a0,a0,1900 # 80009478 <_ZTV1C+0xa0>
    80004d14:	fffff097          	auipc	ra,0xfffff
    80004d18:	8e0080e7          	jalr	-1824(ra) # 800035f4 <_Z11printStringPKc>
    80004d1c:	00000613          	li	a2,0
    80004d20:	00a00593          	li	a1,10
    80004d24:	0009051b          	sext.w	a0,s2
    80004d28:	fffff097          	auipc	ra,0xfffff
    80004d2c:	a7c080e7          	jalr	-1412(ra) # 800037a4 <_Z8printIntiii>
    80004d30:	00005517          	auipc	a0,0x5
    80004d34:	9b850513          	addi	a0,a0,-1608 # 800096e8 <_ZTV7WorkerD+0x168>
    80004d38:	fffff097          	auipc	ra,0xfffff
    80004d3c:	8bc080e7          	jalr	-1860(ra) # 800035f4 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80004d40:	00000493          	li	s1,0
    80004d44:	fa9ff06f          	j	80004cec <_ZL11workerBodyBPv+0x3c>
    printString("B finished!\n");
    80004d48:	00004517          	auipc	a0,0x4
    80004d4c:	73850513          	addi	a0,a0,1848 # 80009480 <_ZTV1C+0xa8>
    80004d50:	fffff097          	auipc	ra,0xfffff
    80004d54:	8a4080e7          	jalr	-1884(ra) # 800035f4 <_Z11printStringPKc>
    finishedB = true;
    80004d58:	00100793          	li	a5,1
    80004d5c:	00007717          	auipc	a4,0x7
    80004d60:	e6f70a23          	sb	a5,-396(a4) # 8000bbd0 <_ZL9finishedB>
    thread_dispatch();
    80004d64:	00001097          	auipc	ra,0x1
    80004d68:	16c080e7          	jalr	364(ra) # 80005ed0 <_Z15thread_dispatchv>
}
    80004d6c:	01813083          	ld	ra,24(sp)
    80004d70:	01013403          	ld	s0,16(sp)
    80004d74:	00813483          	ld	s1,8(sp)
    80004d78:	00013903          	ld	s2,0(sp)
    80004d7c:	02010113          	addi	sp,sp,32
    80004d80:	00008067          	ret

0000000080004d84 <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    80004d84:	fe010113          	addi	sp,sp,-32
    80004d88:	00113c23          	sd	ra,24(sp)
    80004d8c:	00813823          	sd	s0,16(sp)
    80004d90:	00913423          	sd	s1,8(sp)
    80004d94:	01213023          	sd	s2,0(sp)
    80004d98:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80004d9c:	00000913          	li	s2,0
    80004da0:	0380006f          	j	80004dd8 <_ZL11workerBodyAPv+0x54>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004da4:	00170713          	addi	a4,a4,1
    80004da8:	000077b7          	lui	a5,0x7
    80004dac:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80004db0:	fee7fae3          	bgeu	a5,a4,80004da4 <_ZL11workerBodyAPv+0x20>
            thread_dispatch();
    80004db4:	00001097          	auipc	ra,0x1
    80004db8:	11c080e7          	jalr	284(ra) # 80005ed0 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80004dbc:	00148493          	addi	s1,s1,1
    80004dc0:	000027b7          	lui	a5,0x2
    80004dc4:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80004dc8:	0097e663          	bltu	a5,s1,80004dd4 <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004dcc:	00000713          	li	a4,0
    80004dd0:	fd9ff06f          	j	80004da8 <_ZL11workerBodyAPv+0x24>
    for (uint64 i = 0; i < 10; i++) {
    80004dd4:	00190913          	addi	s2,s2,1
    80004dd8:	00900793          	li	a5,9
    80004ddc:	0527e063          	bltu	a5,s2,80004e1c <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80004de0:	00004517          	auipc	a0,0x4
    80004de4:	6b050513          	addi	a0,a0,1712 # 80009490 <_ZTV1C+0xb8>
    80004de8:	fffff097          	auipc	ra,0xfffff
    80004dec:	80c080e7          	jalr	-2036(ra) # 800035f4 <_Z11printStringPKc>
    80004df0:	00000613          	li	a2,0
    80004df4:	00a00593          	li	a1,10
    80004df8:	0009051b          	sext.w	a0,s2
    80004dfc:	fffff097          	auipc	ra,0xfffff
    80004e00:	9a8080e7          	jalr	-1624(ra) # 800037a4 <_Z8printIntiii>
    80004e04:	00005517          	auipc	a0,0x5
    80004e08:	8e450513          	addi	a0,a0,-1820 # 800096e8 <_ZTV7WorkerD+0x168>
    80004e0c:	ffffe097          	auipc	ra,0xffffe
    80004e10:	7e8080e7          	jalr	2024(ra) # 800035f4 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80004e14:	00000493          	li	s1,0
    80004e18:	fa9ff06f          	j	80004dc0 <_ZL11workerBodyAPv+0x3c>
    printString("A finished!\n");
    80004e1c:	00004517          	auipc	a0,0x4
    80004e20:	64c50513          	addi	a0,a0,1612 # 80009468 <_ZTV1C+0x90>
    80004e24:	ffffe097          	auipc	ra,0xffffe
    80004e28:	7d0080e7          	jalr	2000(ra) # 800035f4 <_Z11printStringPKc>
    finishedA = true;
    80004e2c:	00100793          	li	a5,1
    80004e30:	00007717          	auipc	a4,0x7
    80004e34:	daf700a3          	sb	a5,-607(a4) # 8000bbd1 <_ZL9finishedA>
}
    80004e38:	01813083          	ld	ra,24(sp)
    80004e3c:	01013403          	ld	s0,16(sp)
    80004e40:	00813483          	ld	s1,8(sp)
    80004e44:	00013903          	ld	s2,0(sp)
    80004e48:	02010113          	addi	sp,sp,32
    80004e4c:	00008067          	ret

0000000080004e50 <_Z18Threads_C_API_testv>:


void Threads_C_API_test() {
    80004e50:	fd010113          	addi	sp,sp,-48
    80004e54:	02113423          	sd	ra,40(sp)
    80004e58:	02813023          	sd	s0,32(sp)
    80004e5c:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    80004e60:	00000613          	li	a2,0
    80004e64:	00000597          	auipc	a1,0x0
    80004e68:	f2058593          	addi	a1,a1,-224 # 80004d84 <_ZL11workerBodyAPv>
    80004e6c:	fd040513          	addi	a0,s0,-48
    80004e70:	00001097          	auipc	ra,0x1
    80004e74:	fb4080e7          	jalr	-76(ra) # 80005e24 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadA created\n");
    80004e78:	00004517          	auipc	a0,0x4
    80004e7c:	62050513          	addi	a0,a0,1568 # 80009498 <_ZTV1C+0xc0>
    80004e80:	ffffe097          	auipc	ra,0xffffe
    80004e84:	774080e7          	jalr	1908(ra) # 800035f4 <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    80004e88:	00000613          	li	a2,0
    80004e8c:	00000597          	auipc	a1,0x0
    80004e90:	e2458593          	addi	a1,a1,-476 # 80004cb0 <_ZL11workerBodyBPv>
    80004e94:	fd840513          	addi	a0,s0,-40
    80004e98:	00001097          	auipc	ra,0x1
    80004e9c:	f8c080e7          	jalr	-116(ra) # 80005e24 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadB created\n");
    80004ea0:	00004517          	auipc	a0,0x4
    80004ea4:	61050513          	addi	a0,a0,1552 # 800094b0 <_ZTV1C+0xd8>
    80004ea8:	ffffe097          	auipc	ra,0xffffe
    80004eac:	74c080e7          	jalr	1868(ra) # 800035f4 <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    80004eb0:	00000613          	li	a2,0
    80004eb4:	00000597          	auipc	a1,0x0
    80004eb8:	c7c58593          	addi	a1,a1,-900 # 80004b30 <_ZL11workerBodyCPv>
    80004ebc:	fe040513          	addi	a0,s0,-32
    80004ec0:	00001097          	auipc	ra,0x1
    80004ec4:	f64080e7          	jalr	-156(ra) # 80005e24 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadC created\n");
    80004ec8:	00004517          	auipc	a0,0x4
    80004ecc:	60050513          	addi	a0,a0,1536 # 800094c8 <_ZTV1C+0xf0>
    80004ed0:	ffffe097          	auipc	ra,0xffffe
    80004ed4:	724080e7          	jalr	1828(ra) # 800035f4 <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    80004ed8:	00000613          	li	a2,0
    80004edc:	00000597          	auipc	a1,0x0
    80004ee0:	b0c58593          	addi	a1,a1,-1268 # 800049e8 <_ZL11workerBodyDPv>
    80004ee4:	fe840513          	addi	a0,s0,-24
    80004ee8:	00001097          	auipc	ra,0x1
    80004eec:	f3c080e7          	jalr	-196(ra) # 80005e24 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadD created\n");
    80004ef0:	00004517          	auipc	a0,0x4
    80004ef4:	5f050513          	addi	a0,a0,1520 # 800094e0 <_ZTV1C+0x108>
    80004ef8:	ffffe097          	auipc	ra,0xffffe
    80004efc:	6fc080e7          	jalr	1788(ra) # 800035f4 <_Z11printStringPKc>
    80004f00:	00c0006f          	j	80004f0c <_Z18Threads_C_API_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    80004f04:	00001097          	auipc	ra,0x1
    80004f08:	fcc080e7          	jalr	-52(ra) # 80005ed0 <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80004f0c:	00007797          	auipc	a5,0x7
    80004f10:	cc57c783          	lbu	a5,-827(a5) # 8000bbd1 <_ZL9finishedA>
    80004f14:	fe0788e3          	beqz	a5,80004f04 <_Z18Threads_C_API_testv+0xb4>
    80004f18:	00007797          	auipc	a5,0x7
    80004f1c:	cb87c783          	lbu	a5,-840(a5) # 8000bbd0 <_ZL9finishedB>
    80004f20:	fe0782e3          	beqz	a5,80004f04 <_Z18Threads_C_API_testv+0xb4>
    80004f24:	00007797          	auipc	a5,0x7
    80004f28:	cab7c783          	lbu	a5,-853(a5) # 8000bbcf <_ZL9finishedC>
    80004f2c:	fc078ce3          	beqz	a5,80004f04 <_Z18Threads_C_API_testv+0xb4>
    80004f30:	00007797          	auipc	a5,0x7
    80004f34:	c9e7c783          	lbu	a5,-866(a5) # 8000bbce <_ZL9finishedD>
    80004f38:	fc0786e3          	beqz	a5,80004f04 <_Z18Threads_C_API_testv+0xb4>
    }

}
    80004f3c:	02813083          	ld	ra,40(sp)
    80004f40:	02013403          	ld	s0,32(sp)
    80004f44:	03010113          	addi	sp,sp,48
    80004f48:	00008067          	ret

0000000080004f4c <_Z8userMainv>:
#include "ThreadID_test.hpp"
#include "join_test.hpp"
#include "setMaxThread_test.hpp"
#include "join_test.hpp"
 
void userMain() {
    80004f4c:	fe010113          	addi	sp,sp,-32
    80004f50:	00113c23          	sd	ra,24(sp)
    80004f54:	00813823          	sd	s0,16(sp)
    80004f58:	00913423          	sd	s1,8(sp)
    80004f5c:	02010413          	addi	s0,sp,32


    printString("Unesite broj testa? [1-8]\n");
    80004f60:	00004517          	auipc	a0,0x4
    80004f64:	64850513          	addi	a0,a0,1608 # 800095a8 <_ZTV7WorkerD+0x28>
    80004f68:	ffffe097          	auipc	ra,0xffffe
    80004f6c:	68c080e7          	jalr	1676(ra) # 800035f4 <_Z11printStringPKc>
    int test = getc() - '0';
    80004f70:	00001097          	auipc	ra,0x1
    80004f74:	064080e7          	jalr	100(ra) # 80005fd4 <_Z4getcv>
    80004f78:	fd05049b          	addiw	s1,a0,-48
    getc(); // Enter posle broja
    80004f7c:	00001097          	auipc	ra,0x1
    80004f80:	058080e7          	jalr	88(ra) # 80005fd4 <_Z4getcv>
            printString("Nije navedeno da je zadatak 4 implementiran\n");
            return;
        }
    }

    switch (test) {
    80004f84:	00800793          	li	a5,8
    80004f88:	1097e663          	bltu	a5,s1,80005094 <_Z8userMainv+0x148>
    80004f8c:	00249493          	slli	s1,s1,0x2
    80004f90:	00005717          	auipc	a4,0x5
    80004f94:	87070713          	addi	a4,a4,-1936 # 80009800 <_ZTV7WorkerD+0x280>
    80004f98:	00e484b3          	add	s1,s1,a4
    80004f9c:	0004a783          	lw	a5,0(s1)
    80004fa0:	00e787b3          	add	a5,a5,a4
    80004fa4:	00078067          	jr	a5
        case 1:
#if LEVEL_2_IMPLEMENTED == 1
            Threads_C_API_test();
    80004fa8:	00000097          	auipc	ra,0x0
    80004fac:	ea8080e7          	jalr	-344(ra) # 80004e50 <_Z18Threads_C_API_testv>
            printString("TEST 1 (zadatak 2, niti C API i sinhrona promena konteksta)\n");
    80004fb0:	00004517          	auipc	a0,0x4
    80004fb4:	61850513          	addi	a0,a0,1560 # 800095c8 <_ZTV7WorkerD+0x48>
    80004fb8:	ffffe097          	auipc	ra,0xffffe
    80004fbc:	63c080e7          	jalr	1596(ra) # 800035f4 <_Z11printStringPKc>
#endif
            break;
    80004fc0:	0c00006f          	j	80005080 <_Z8userMainv+0x134>
        case 2:
#if LEVEL_2_IMPLEMENTED == 1
            Threads_CPP_API_test();
    80004fc4:	fffff097          	auipc	ra,0xfffff
    80004fc8:	4f0080e7          	jalr	1264(ra) # 800044b4 <_Z20Threads_CPP_API_testv>
            printString("TEST 2 (zadatak 2., niti CPP API i sinhrona promena konteksta)\n");
    80004fcc:	00004517          	auipc	a0,0x4
    80004fd0:	63c50513          	addi	a0,a0,1596 # 80009608 <_ZTV7WorkerD+0x88>
    80004fd4:	ffffe097          	auipc	ra,0xffffe
    80004fd8:	620080e7          	jalr	1568(ra) # 800035f4 <_Z11printStringPKc>
#endif
            break;
    80004fdc:	0a40006f          	j	80005080 <_Z8userMainv+0x134>
        case 3:
#if LEVEL_3_IMPLEMENTED == 1
            producerConsumer_C_API();
    80004fe0:	ffffe097          	auipc	ra,0xffffe
    80004fe4:	a98080e7          	jalr	-1384(ra) # 80002a78 <_Z22producerConsumer_C_APIv>
            printString("TEST 3 (zadatak 3., kompletan C API sa semaforima, sinhrona promena konteksta)\n");
    80004fe8:	00004517          	auipc	a0,0x4
    80004fec:	66050513          	addi	a0,a0,1632 # 80009648 <_ZTV7WorkerD+0xc8>
    80004ff0:	ffffe097          	auipc	ra,0xffffe
    80004ff4:	604080e7          	jalr	1540(ra) # 800035f4 <_Z11printStringPKc>
#endif
            break;
    80004ff8:	0880006f          	j	80005080 <_Z8userMainv+0x134>
        case 4:
#if LEVEL_3_IMPLEMENTED == 1
            producerConsumer_CPP_Sync_API();
    80004ffc:	ffffd097          	auipc	ra,0xffffd
    80005000:	224080e7          	jalr	548(ra) # 80002220 <_Z29producerConsumer_CPP_Sync_APIv>
            printString("TEST 4 (zadatak 3., kompletan CPP API sa semaforima, sinhrona promena konteksta)\n");
    80005004:	00004517          	auipc	a0,0x4
    80005008:	69450513          	addi	a0,a0,1684 # 80009698 <_ZTV7WorkerD+0x118>
    8000500c:	ffffe097          	auipc	ra,0xffffe
    80005010:	5e8080e7          	jalr	1512(ra) # 800035f4 <_Z11printStringPKc>
#endif
            break;
    80005014:	06c0006f          	j	80005080 <_Z8userMainv+0x134>
        case 5:
#if LEVEL_4_IMPLEMENTED == 1
            testSleeping();
    80005018:	fffff097          	auipc	ra,0xfffff
    8000501c:	f38080e7          	jalr	-200(ra) # 80003f50 <_Z12testSleepingv>
            printString("TEST 5 (zadatak 4., thread_sleep test C API)\n");
    80005020:	00004517          	auipc	a0,0x4
    80005024:	6d050513          	addi	a0,a0,1744 # 800096f0 <_ZTV7WorkerD+0x170>
    80005028:	ffffe097          	auipc	ra,0xffffe
    8000502c:	5cc080e7          	jalr	1484(ra) # 800035f4 <_Z11printStringPKc>
#endif
            break;
    80005030:	0500006f          	j	80005080 <_Z8userMainv+0x134>
        case 6:
#if LEVEL_4_IMPLEMENTED == 1
            testConsumerProducer();
    80005034:	ffffd097          	auipc	ra,0xffffd
    80005038:	834080e7          	jalr	-1996(ra) # 80001868 <_Z20testConsumerProducerv>
            printString("TEST 6 (zadatak 4. CPP API i asinhrona promena konteksta)\n");
    8000503c:	00004517          	auipc	a0,0x4
    80005040:	6e450513          	addi	a0,a0,1764 # 80009720 <_ZTV7WorkerD+0x1a0>
    80005044:	ffffe097          	auipc	ra,0xffffe
    80005048:	5b0080e7          	jalr	1456(ra) # 800035f4 <_Z11printStringPKc>
#endif
            break;
    8000504c:	0340006f          	j	80005080 <_Z8userMainv+0x134>
        case 7:
#if LEVEL_2_IMPLEMENTED == 1
            System_Mode_test();
    80005050:	fffff097          	auipc	ra,0xfffff
    80005054:	d60080e7          	jalr	-672(ra) # 80003db0 <_Z16System_Mode_testv>
            printString("Test se nije uspesno zavrsio\n");
    80005058:	00004517          	auipc	a0,0x4
    8000505c:	70850513          	addi	a0,a0,1800 # 80009760 <_ZTV7WorkerD+0x1e0>
    80005060:	ffffe097          	auipc	ra,0xffffe
    80005064:	594080e7          	jalr	1428(ra) # 800035f4 <_Z11printStringPKc>
            printString("TEST 7 (zadatak 2., testiranje da li se korisnicki kod izvrsava u korisnickom rezimu)\n");
    80005068:	00004517          	auipc	a0,0x4
    8000506c:	71850513          	addi	a0,a0,1816 # 80009780 <_ZTV7WorkerD+0x200>
    80005070:	ffffe097          	auipc	ra,0xffffe
    80005074:	584080e7          	jalr	1412(ra) # 800035f4 <_Z11printStringPKc>
#endif
        case 8:
#if LEVEL_4_IMPLEMENTED == 1
            //set_max_threads_test();
            thread_join_test();
    80005078:	ffffe097          	auipc	ra,0xffffe
    8000507c:	004080e7          	jalr	4(ra) # 8000307c <_Z16thread_join_testv>
        default:
            printString("Niste uneli odgovarajuci broj za test\n");
    }


}
    80005080:	01813083          	ld	ra,24(sp)
    80005084:	01013403          	ld	s0,16(sp)
    80005088:	00813483          	ld	s1,8(sp)
    8000508c:	02010113          	addi	sp,sp,32
    80005090:	00008067          	ret
            printString("Niste uneli odgovarajuci broj za test\n");
    80005094:	00004517          	auipc	a0,0x4
    80005098:	74450513          	addi	a0,a0,1860 # 800097d8 <_ZTV7WorkerD+0x258>
    8000509c:	ffffe097          	auipc	ra,0xffffe
    800050a0:	558080e7          	jalr	1368(ra) # 800035f4 <_Z11printStringPKc>
    800050a4:	fddff06f          	j	80005080 <_Z8userMainv+0x134>

00000000800050a8 <_Z15userMainWrapperPv>:
#include "../h/MemoryAlloc.hpp"
#include "../h/print.hpp"

extern void userMain();

void userMainWrapper(void* sem){
    800050a8:	fe010113          	addi	sp,sp,-32
    800050ac:	00113c23          	sd	ra,24(sp)
    800050b0:	00813823          	sd	s0,16(sp)
    800050b4:	00913423          	sd	s1,8(sp)
    800050b8:	02010413          	addi	s0,sp,32
    800050bc:	00050493          	mv	s1,a0
    userMain();
    800050c0:	00000097          	auipc	ra,0x0
    800050c4:	e8c080e7          	jalr	-372(ra) # 80004f4c <_Z8userMainv>
    ((Semaphore*)sem)->signal();
    800050c8:	00048513          	mv	a0,s1
    800050cc:	00001097          	auipc	ra,0x1
    800050d0:	29c080e7          	jalr	668(ra) # 80006368 <_ZN9Semaphore6signalEv>
}
    800050d4:	01813083          	ld	ra,24(sp)
    800050d8:	01013403          	ld	s0,16(sp)
    800050dc:	00813483          	ld	s1,8(sp)
    800050e0:	02010113          	addi	sp,sp,32
    800050e4:	00008067          	ret

00000000800050e8 <main>:

int main()
{
    800050e8:	fc010113          	addi	sp,sp,-64
    800050ec:	02113c23          	sd	ra,56(sp)
    800050f0:	02813823          	sd	s0,48(sp)
    800050f4:	02913423          	sd	s1,40(sp)
    800050f8:	03213023          	sd	s2,32(sp)
    800050fc:	04010413          	addi	s0,sp,64
    Riscv::w_stvec((uint64)&Riscv::supervisorTrap);
    80005100:	ffffc797          	auipc	a5,0xffffc
    80005104:	f4078793          	addi	a5,a5,-192 # 80001040 <_ZN5Riscv14supervisorTrapEv>
    return stvec;
}

inline void Riscv::w_stvec(uint64 stvec)
{
    asm volatile ("csrw stvec, %[stvec]" : : [stvec] "r"(stvec));
    80005108:	10579073          	csrw	stvec,a5
    static size_t mem_get_largest_free_block();

    static void tryToJoin(Chunk *curr);

    static void initMem(){
        size_t memStart = ((size_t)HEAP_START_ADDR + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE * MEM_BLOCK_SIZE;
    8000510c:	00006797          	auipc	a5,0x6
    80005110:	6947b783          	ld	a5,1684(a5) # 8000b7a0 <HEAP_START_ADDR>
    80005114:	03f78793          	addi	a5,a5,63
    80005118:	fc07f713          	andi	a4,a5,-64
        size_t memEnd = (size_t)HEAP_END_ADDR-((size_t)HEAP_END_ADDR % MEM_BLOCK_SIZE);
    8000511c:	00006797          	auipc	a5,0x6
    80005120:	67c7b783          	ld	a5,1660(a5) # 8000b798 <HEAP_END_ADDR>
    80005124:	fc07f793          	andi	a5,a5,-64
        head = (Chunk*)memStart;
    80005128:	00007697          	auipc	a3,0x7
    8000512c:	ad068693          	addi	a3,a3,-1328 # 8000bbf8 <_ZN11MemoryAlloc4headE>
    80005130:	00e6b023          	sd	a4,0(a3)
        head->next = nullptr;
    80005134:	00073023          	sd	zero,0(a4)
        head->size = ((char*)memEnd - (char*)memStart);
    80005138:	0006b683          	ld	a3,0(a3)
    8000513c:	40e787b3          	sub	a5,a5,a4
    80005140:	00f6b423          	sd	a5,8(a3)

        freeMemory = head->size;
    80005144:	00007717          	auipc	a4,0x7
    80005148:	aaf73623          	sd	a5,-1364(a4) # 8000bbf0 <_ZN11MemoryAlloc10freeMemoryE>
        largestFreeBlock = head->size;
    8000514c:	00007717          	auipc	a4,0x7
    80005150:	a8f73e23          	sd	a5,-1380(a4) # 8000bbe8 <_ZN11MemoryAlloc16largestFreeBlockE>
    MemoryAlloc::initMem();

    // prva nit ustvari sluzi da mi obmota kontrolni tok ovog main-a
    TCB* mainThread = TCB::createThread(nullptr, nullptr, nullptr);
    80005154:	00000613          	li	a2,0
    80005158:	00000593          	li	a1,0
    8000515c:	00000513          	li	a0,0
    80005160:	00001097          	auipc	ra,0x1
    80005164:	3d4080e7          	jalr	980(ra) # 80006534 <_ZN3TCB12createThreadEPFvPvES0_Pm>
    TCB::running = mainThread;
    80005168:	00007797          	auipc	a5,0x7
    8000516c:	aaa7b423          	sd	a0,-1368(a5) # 8000bc10 <_ZN3TCB7runningE>

    // semafor kojim sinhronizujemo zavrsetak userMain-a
    Semaphore* userMainSem = new Semaphore(0);
    80005170:	01000513          	li	a0,16
    80005174:	00001097          	auipc	ra,0x1
    80005178:	f90080e7          	jalr	-112(ra) # 80006104 <_Znwm>
    8000517c:	00050493          	mv	s1,a0
    80005180:	00000593          	li	a1,0
    80005184:	00001097          	auipc	ra,0x1
    80005188:	180080e7          	jalr	384(ra) # 80006304 <_ZN9SemaphoreC1Ei>
    Thread userThread(userMainWrapper, userMainSem);
    8000518c:	00048613          	mv	a2,s1
    80005190:	00000597          	auipc	a1,0x0
    80005194:	f1858593          	addi	a1,a1,-232 # 800050a8 <_Z15userMainWrapperPv>
    80005198:	fc040513          	addi	a0,s0,-64
    8000519c:	00001097          	auipc	ra,0x1
    800051a0:	088080e7          	jalr	136(ra) # 80006224 <_ZN6ThreadC1EPFvPvES0_>
    userThread.start();
    800051a4:	fc040513          	addi	a0,s0,-64
    800051a8:	00001097          	auipc	ra,0x1
    800051ac:	0e4080e7          	jalr	228(ra) # 8000628c <_ZN6Thread5startEv>

    userMainSem->wait();
    800051b0:	00048513          	mv	a0,s1
    800051b4:	00001097          	auipc	ra,0x1
    800051b8:	188080e7          	jalr	392(ra) # 8000633c <_ZN9Semaphore4waitEv>
    800051bc:	03c0006f          	j	800051f8 <main+0x110>
    Semaphore* userMainSem = new Semaphore(0);
    800051c0:	00050913          	mv	s2,a0
    800051c4:	00048513          	mv	a0,s1
    800051c8:	00001097          	auipc	ra,0x1
    800051cc:	f8c080e7          	jalr	-116(ra) # 80006154 <_ZdlPv>
    800051d0:	00090513          	mv	a0,s2
    800051d4:	00008097          	auipc	ra,0x8
    800051d8:	b64080e7          	jalr	-1180(ra) # 8000cd38 <_Unwind_Resume>
    Thread userThread(userMainWrapper, userMainSem);
    800051dc:	00050493          	mv	s1,a0
    800051e0:	fc040513          	addi	a0,s0,-64
    800051e4:	00001097          	auipc	ra,0x1
    800051e8:	e98080e7          	jalr	-360(ra) # 8000607c <_ZN6ThreadD1Ev>
    800051ec:	00048513          	mv	a0,s1
    800051f0:	00008097          	auipc	ra,0x8
    800051f4:	b48080e7          	jalr	-1208(ra) # 8000cd38 <_Unwind_Resume>
    800051f8:	fc040513          	addi	a0,s0,-64
    800051fc:	00001097          	auipc	ra,0x1
    80005200:	e80080e7          	jalr	-384(ra) # 8000607c <_ZN6ThreadD1Ev>

    return 0;
}
    80005204:	00000513          	li	a0,0
    80005208:	03813083          	ld	ra,56(sp)
    8000520c:	03013403          	ld	s0,48(sp)
    80005210:	02813483          	ld	s1,40(sp)
    80005214:	02013903          	ld	s2,32(sp)
    80005218:	04010113          	addi	sp,sp,64
    8000521c:	00008067          	ret

0000000080005220 <_ZN11MemoryAllocC1Ev>:

MemoryAlloc::Chunk *MemoryAlloc::head = nullptr;
size_t MemoryAlloc::freeMemory = 0;
size_t MemoryAlloc::largestFreeBlock = 0;

MemoryAlloc::MemoryAlloc() {}
    80005220:	ff010113          	addi	sp,sp,-16
    80005224:	00813423          	sd	s0,8(sp)
    80005228:	01010413          	addi	s0,sp,16
    8000522c:	00813403          	ld	s0,8(sp)
    80005230:	01010113          	addi	sp,sp,16
    80005234:	00008067          	ret

0000000080005238 <_ZN11MemoryAlloc11getInstanceEv>:

MemoryAlloc &MemoryAlloc::getInstance() {
    80005238:	ff010113          	addi	sp,sp,-16
    8000523c:	00813423          	sd	s0,8(sp)
    80005240:	01010413          	addi	s0,sp,16
    static MemoryAlloc instance;
    80005244:	00007797          	auipc	a5,0x7
    80005248:	9947c783          	lbu	a5,-1644(a5) # 8000bbd8 <_ZGVZN11MemoryAlloc11getInstanceEvE8instance>
    8000524c:	00079863          	bnez	a5,8000525c <_ZN11MemoryAlloc11getInstanceEv+0x24>
    80005250:	00100793          	li	a5,1
    80005254:	00007717          	auipc	a4,0x7
    80005258:	98f70223          	sb	a5,-1660(a4) # 8000bbd8 <_ZGVZN11MemoryAlloc11getInstanceEvE8instance>
    return instance;
}
    8000525c:	00007517          	auipc	a0,0x7
    80005260:	98450513          	addi	a0,a0,-1660 # 8000bbe0 <_ZZN11MemoryAlloc11getInstanceEvE8instance>
    80005264:	00813403          	ld	s0,8(sp)
    80005268:	01010113          	addi	sp,sp,16
    8000526c:	00008067          	ret

0000000080005270 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>:
    }
    freeMemory -= curr->size + MEM_BLOCK_SIZE;
    updateLargest();
    return (char*)curr + MEM_BLOCK_SIZE;
}
void MemoryAlloc::tryToJoin(Chunk *curr) {
    80005270:	ff010113          	addi	sp,sp,-16
    80005274:	00813423          	sd	s0,8(sp)
    80005278:	01010413          	addi	s0,sp,16
    8000527c:	01c0006f          	j	80005298 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x28>
    while (curr && curr->next &&
           (char*)curr + MEM_BLOCK_SIZE + curr->size == (char*)curr->next) {
        curr->size += MEM_BLOCK_SIZE + curr->next->size;
    80005280:	00873683          	ld	a3,8(a4)
    80005284:	00d787b3          	add	a5,a5,a3
    80005288:	04078793          	addi	a5,a5,64
    8000528c:	00f53423          	sd	a5,8(a0)
        curr->next = curr->next->next;
    80005290:	00073783          	ld	a5,0(a4)
    80005294:	00f53023          	sd	a5,0(a0)
    while (curr && curr->next &&
    80005298:	00050e63          	beqz	a0,800052b4 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x44>
    8000529c:	00053703          	ld	a4,0(a0)
    800052a0:	00070a63          	beqz	a4,800052b4 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x44>
           (char*)curr + MEM_BLOCK_SIZE + curr->size == (char*)curr->next) {
    800052a4:	00853783          	ld	a5,8(a0)
    800052a8:	04078693          	addi	a3,a5,64
    800052ac:	00d506b3          	add	a3,a0,a3
    while (curr && curr->next &&
    800052b0:	fcd708e3          	beq	a4,a3,80005280 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x10>
    }
}
    800052b4:	00813403          	ld	s0,8(sp)
    800052b8:	01010113          	addi	sp,sp,16
    800052bc:	00008067          	ret

00000000800052c0 <_ZN11MemoryAlloc13updateLargestEv>:
        tryToJoin(curr);
    }
    updateLargest();
    return 0;
}
void MemoryAlloc::updateLargest() {
    800052c0:	ff010113          	addi	sp,sp,-16
    800052c4:	00813423          	sd	s0,8(sp)
    800052c8:	01010413          	addi	s0,sp,16
    size_t largest = 0;
    for (Chunk *curr = head; curr != nullptr; curr = curr->next) {
    800052cc:	00007797          	auipc	a5,0x7
    800052d0:	92c7b783          	ld	a5,-1748(a5) # 8000bbf8 <_ZN11MemoryAlloc4headE>
    size_t largest = 0;
    800052d4:	00000693          	li	a3,0
    800052d8:	0080006f          	j	800052e0 <_ZN11MemoryAlloc13updateLargestEv+0x20>
    for (Chunk *curr = head; curr != nullptr; curr = curr->next) {
    800052dc:	0007b783          	ld	a5,0(a5)
    800052e0:	00078a63          	beqz	a5,800052f4 <_ZN11MemoryAlloc13updateLargestEv+0x34>
        if (curr->size > largest)
    800052e4:	0087b703          	ld	a4,8(a5)
    800052e8:	fee6fae3          	bgeu	a3,a4,800052dc <_ZN11MemoryAlloc13updateLargestEv+0x1c>
            largest = curr->size;
    800052ec:	00070693          	mv	a3,a4
    800052f0:	fedff06f          	j	800052dc <_ZN11MemoryAlloc13updateLargestEv+0x1c>
    }
    largestFreeBlock = largest;
    800052f4:	00007797          	auipc	a5,0x7
    800052f8:	8ed7ba23          	sd	a3,-1804(a5) # 8000bbe8 <_ZN11MemoryAlloc16largestFreeBlockE>
}
    800052fc:	00813403          	ld	s0,8(sp)
    80005300:	01010113          	addi	sp,sp,16
    80005304:	00008067          	ret

0000000080005308 <_ZN11MemoryAlloc9mem_allocEm>:
void* MemoryAlloc::mem_alloc(size_t size) {
    80005308:	fe010113          	addi	sp,sp,-32
    8000530c:	00113c23          	sd	ra,24(sp)
    80005310:	00813823          	sd	s0,16(sp)
    80005314:	00913423          	sd	s1,8(sp)
    80005318:	02010413          	addi	s0,sp,32
    if (size == 0 || !head) return nullptr;
    8000531c:	0c058863          	beqz	a1,800053ec <_ZN11MemoryAlloc9mem_allocEm+0xe4>
    80005320:	00007497          	auipc	s1,0x7
    80005324:	8d84b483          	ld	s1,-1832(s1) # 8000bbf8 <_ZN11MemoryAlloc4headE>
    80005328:	08048063          	beqz	s1,800053a8 <_ZN11MemoryAlloc9mem_allocEm+0xa0>
    size = size * MEM_BLOCK_SIZE;
    8000532c:	00659593          	slli	a1,a1,0x6
    Chunk* prev = nullptr;
    80005330:	00000713          	li	a4,0
    while (curr && curr->size < size) {
    80005334:	00048c63          	beqz	s1,8000534c <_ZN11MemoryAlloc9mem_allocEm+0x44>
    80005338:	0084b783          	ld	a5,8(s1)
    8000533c:	00b7f863          	bgeu	a5,a1,8000534c <_ZN11MemoryAlloc9mem_allocEm+0x44>
        prev = curr;
    80005340:	00048713          	mv	a4,s1
        curr = curr->next;
    80005344:	0004b483          	ld	s1,0(s1)
    while (curr && curr->size < size) {
    80005348:	fedff06f          	j	80005334 <_ZN11MemoryAlloc9mem_allocEm+0x2c>
    if (!curr) return nullptr; 
    8000534c:	04048e63          	beqz	s1,800053a8 <_ZN11MemoryAlloc9mem_allocEm+0xa0>
    if (curr->size >= size + MEM_BLOCK_SIZE) {
    80005350:	0084b783          	ld	a5,8(s1)
    80005354:	04058693          	addi	a3,a1,64
    80005358:	06d7ea63          	bltu	a5,a3,800053cc <_ZN11MemoryAlloc9mem_allocEm+0xc4>
        Chunk* newChunk = (Chunk*)((char*)curr + MEM_BLOCK_SIZE + size);
    8000535c:	00d486b3          	add	a3,s1,a3
        newChunk->size = curr->size - size - MEM_BLOCK_SIZE;
    80005360:	40b787b3          	sub	a5,a5,a1
    80005364:	fc078793          	addi	a5,a5,-64
    80005368:	00f6b423          	sd	a5,8(a3)
        newChunk->next = curr->next;
    8000536c:	0004b783          	ld	a5,0(s1)
    80005370:	00f6b023          	sd	a5,0(a3)
        curr->size = size;
    80005374:	00b4b423          	sd	a1,8(s1)
        if (prev) prev->next = newChunk;
    80005378:	04070463          	beqz	a4,800053c0 <_ZN11MemoryAlloc9mem_allocEm+0xb8>
    8000537c:	00d73023          	sd	a3,0(a4)
    freeMemory -= curr->size + MEM_BLOCK_SIZE;
    80005380:	0084b683          	ld	a3,8(s1)
    80005384:	00007717          	auipc	a4,0x7
    80005388:	86c70713          	addi	a4,a4,-1940 # 8000bbf0 <_ZN11MemoryAlloc10freeMemoryE>
    8000538c:	00073783          	ld	a5,0(a4)
    80005390:	40d787b3          	sub	a5,a5,a3
    80005394:	fc078793          	addi	a5,a5,-64
    80005398:	00f73023          	sd	a5,0(a4)
    updateLargest();
    8000539c:	00000097          	auipc	ra,0x0
    800053a0:	f24080e7          	jalr	-220(ra) # 800052c0 <_ZN11MemoryAlloc13updateLargestEv>
    return (char*)curr + MEM_BLOCK_SIZE;
    800053a4:	04048493          	addi	s1,s1,64
}
    800053a8:	00048513          	mv	a0,s1
    800053ac:	01813083          	ld	ra,24(sp)
    800053b0:	01013403          	ld	s0,16(sp)
    800053b4:	00813483          	ld	s1,8(sp)
    800053b8:	02010113          	addi	sp,sp,32
    800053bc:	00008067          	ret
        else head = newChunk;
    800053c0:	00007797          	auipc	a5,0x7
    800053c4:	82d7bc23          	sd	a3,-1992(a5) # 8000bbf8 <_ZN11MemoryAlloc4headE>
    800053c8:	fb9ff06f          	j	80005380 <_ZN11MemoryAlloc9mem_allocEm+0x78>
        if (prev) prev->next = curr->next;
    800053cc:	00070863          	beqz	a4,800053dc <_ZN11MemoryAlloc9mem_allocEm+0xd4>
    800053d0:	0004b783          	ld	a5,0(s1)
    800053d4:	00f73023          	sd	a5,0(a4)
    800053d8:	fa9ff06f          	j	80005380 <_ZN11MemoryAlloc9mem_allocEm+0x78>
        else head = curr->next;
    800053dc:	0004b783          	ld	a5,0(s1)
    800053e0:	00007717          	auipc	a4,0x7
    800053e4:	80f73c23          	sd	a5,-2024(a4) # 8000bbf8 <_ZN11MemoryAlloc4headE>
    800053e8:	f99ff06f          	j	80005380 <_ZN11MemoryAlloc9mem_allocEm+0x78>
    if (size == 0 || !head) return nullptr;
    800053ec:	00000493          	li	s1,0
    800053f0:	fb9ff06f          	j	800053a8 <_ZN11MemoryAlloc9mem_allocEm+0xa0>

00000000800053f4 <_ZN11MemoryAlloc8mem_freeEPv>:
    if (mem == nullptr || (char*)mem < HEAP_START_ADDR || (char*)mem >= HEAP_END_ADDR)
    800053f4:	0c050a63          	beqz	a0,800054c8 <_ZN11MemoryAlloc8mem_freeEPv+0xd4>
    800053f8:	00006797          	auipc	a5,0x6
    800053fc:	3a87b783          	ld	a5,936(a5) # 8000b7a0 <HEAP_START_ADDR>
    80005400:	0cf56863          	bltu	a0,a5,800054d0 <_ZN11MemoryAlloc8mem_freeEPv+0xdc>
    80005404:	00006797          	auipc	a5,0x6
    80005408:	3947b783          	ld	a5,916(a5) # 8000b798 <HEAP_END_ADDR>
    8000540c:	0cf57663          	bgeu	a0,a5,800054d8 <_ZN11MemoryAlloc8mem_freeEPv+0xe4>
int MemoryAlloc::mem_free(void *mem) {
    80005410:	fe010113          	addi	sp,sp,-32
    80005414:	00113c23          	sd	ra,24(sp)
    80005418:	00813823          	sd	s0,16(sp)
    8000541c:	00913423          	sd	s1,8(sp)
    80005420:	02010413          	addi	s0,sp,32
    Chunk *blk = (Chunk*)((char*)mem - MEM_BLOCK_SIZE);
    80005424:	fc050493          	addi	s1,a0,-64
    if (!head || blk < head) {
    80005428:	00006797          	auipc	a5,0x6
    8000542c:	7d07b783          	ld	a5,2000(a5) # 8000bbf8 <_ZN11MemoryAlloc4headE>
    80005430:	00078463          	beqz	a5,80005438 <_ZN11MemoryAlloc8mem_freeEPv+0x44>
    80005434:	06f4fc63          	bgeu	s1,a5,800054ac <_ZN11MemoryAlloc8mem_freeEPv+0xb8>
        blk->next = head;
    80005438:	fcf53023          	sd	a5,-64(a0)
        head = blk;
    8000543c:	00006797          	auipc	a5,0x6
    80005440:	7a97be23          	sd	s1,1980(a5) # 8000bbf8 <_ZN11MemoryAlloc4headE>
    freeMemory += blk->size + MEM_BLOCK_SIZE;
    80005444:	fc853783          	ld	a5,-56(a0)
    80005448:	00006717          	auipc	a4,0x6
    8000544c:	7a870713          	addi	a4,a4,1960 # 8000bbf0 <_ZN11MemoryAlloc10freeMemoryE>
    80005450:	00073683          	ld	a3,0(a4)
    80005454:	00d787b3          	add	a5,a5,a3
    80005458:	04078793          	addi	a5,a5,64
    8000545c:	00f73023          	sd	a5,0(a4)
    tryToJoin(blk);
    80005460:	00048513          	mv	a0,s1
    80005464:	00000097          	auipc	ra,0x0
    80005468:	e0c080e7          	jalr	-500(ra) # 80005270 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>
    if (blk != head) {
    8000546c:	00006797          	auipc	a5,0x6
    80005470:	78c7b783          	ld	a5,1932(a5) # 8000bbf8 <_ZN11MemoryAlloc4headE>
    80005474:	00978c63          	beq	a5,s1,8000548c <_ZN11MemoryAlloc8mem_freeEPv+0x98>
        while (curr->next != blk) curr = curr->next;
    80005478:	00078513          	mv	a0,a5
    8000547c:	0007b783          	ld	a5,0(a5)
    80005480:	fe979ce3          	bne	a5,s1,80005478 <_ZN11MemoryAlloc8mem_freeEPv+0x84>
        tryToJoin(curr);
    80005484:	00000097          	auipc	ra,0x0
    80005488:	dec080e7          	jalr	-532(ra) # 80005270 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>
    updateLargest();
    8000548c:	00000097          	auipc	ra,0x0
    80005490:	e34080e7          	jalr	-460(ra) # 800052c0 <_ZN11MemoryAlloc13updateLargestEv>
    return 0;
    80005494:	00000513          	li	a0,0
}
    80005498:	01813083          	ld	ra,24(sp)
    8000549c:	01013403          	ld	s0,16(sp)
    800054a0:	00813483          	ld	s1,8(sp)
    800054a4:	02010113          	addi	sp,sp,32
    800054a8:	00008067          	ret
        while (curr->next && curr->next < blk) {
    800054ac:	00078713          	mv	a4,a5
    800054b0:	0007b783          	ld	a5,0(a5)
    800054b4:	00078463          	beqz	a5,800054bc <_ZN11MemoryAlloc8mem_freeEPv+0xc8>
    800054b8:	fe97eae3          	bltu	a5,s1,800054ac <_ZN11MemoryAlloc8mem_freeEPv+0xb8>
        blk->next = curr->next;
    800054bc:	fcf53023          	sd	a5,-64(a0)
        curr->next = blk;
    800054c0:	00973023          	sd	s1,0(a4)
    800054c4:	f81ff06f          	j	80005444 <_ZN11MemoryAlloc8mem_freeEPv+0x50>
        return -1;
    800054c8:	fff00513          	li	a0,-1
    800054cc:	00008067          	ret
    800054d0:	fff00513          	li	a0,-1
    800054d4:	00008067          	ret
    800054d8:	fff00513          	li	a0,-1
}
    800054dc:	00008067          	ret

00000000800054e0 <_ZN11MemoryAlloc18mem_get_free_spaceEv>:

size_t MemoryAlloc::mem_get_free_space() {
    800054e0:	ff010113          	addi	sp,sp,-16
    800054e4:	00813423          	sd	s0,8(sp)
    800054e8:	01010413          	addi	s0,sp,16
    return freeMemory;
}
    800054ec:	00006517          	auipc	a0,0x6
    800054f0:	70453503          	ld	a0,1796(a0) # 8000bbf0 <_ZN11MemoryAlloc10freeMemoryE>
    800054f4:	00813403          	ld	s0,8(sp)
    800054f8:	01010113          	addi	sp,sp,16
    800054fc:	00008067          	ret

0000000080005500 <_ZN11MemoryAlloc26mem_get_largest_free_blockEv>:

size_t MemoryAlloc::mem_get_largest_free_block() {
    80005500:	ff010113          	addi	sp,sp,-16
    80005504:	00813423          	sd	s0,8(sp)
    80005508:	01010413          	addi	s0,sp,16
    return largestFreeBlock;
}
    8000550c:	00006517          	auipc	a0,0x6
    80005510:	6dc53503          	ld	a0,1756(a0) # 8000bbe8 <_ZN11MemoryAlloc16largestFreeBlockE>
    80005514:	00813403          	ld	s0,8(sp)
    80005518:	01010113          	addi	sp,sp,16
    8000551c:	00008067          	ret

0000000080005520 <_Z12_printStringPKc>:
#include "../h/print.hpp"
#include "../h/riscv.hpp"
#include "../lib/console.h"

void _printString(char const *string)
{
    80005520:	fe010113          	addi	sp,sp,-32
    80005524:	00113c23          	sd	ra,24(sp)
    80005528:	00813823          	sd	s0,16(sp)
    8000552c:	00913423          	sd	s1,8(sp)
    80005530:	02010413          	addi	s0,sp,32
    80005534:	00050493          	mv	s1,a0
    80005538:	0100006f          	j	80005548 <_Z12_printStringPKc+0x28>
    while (*string != '\0')
    {
        __putc(*string);
    8000553c:	00003097          	auipc	ra,0x3
    80005540:	2e0080e7          	jalr	736(ra) # 8000881c <__putc>
        string++;
    80005544:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    80005548:	0004c503          	lbu	a0,0(s1)
    8000554c:	fe0518e3          	bnez	a0,8000553c <_Z12_printStringPKc+0x1c>
    }
}
    80005550:	01813083          	ld	ra,24(sp)
    80005554:	01013403          	ld	s0,16(sp)
    80005558:	00813483          	ld	s1,8(sp)
    8000555c:	02010113          	addi	sp,sp,32
    80005560:	00008067          	ret

0000000080005564 <_Z13_printIntegermi>:

void _printInteger(uint64 integer, int base)
{
    80005564:	fd010113          	addi	sp,sp,-48
    80005568:	02113423          	sd	ra,40(sp)
    8000556c:	02813023          	sd	s0,32(sp)
    80005570:	00913c23          	sd	s1,24(sp)
    80005574:	03010413          	addi	s0,sp,48
    {
        neg = 1;
        x = -integer;
    } else
    {
        x = integer;
    80005578:	0005051b          	sext.w	a0,a0
    }

    i = 0;
    8000557c:	00000493          	li	s1,0
    do
    {
        buf[i++] = digits[x % base];
    80005580:	0005871b          	sext.w	a4,a1
    80005584:	02b576bb          	remuw	a3,a0,a1
    80005588:	02069613          	slli	a2,a3,0x20
    8000558c:	02065613          	srli	a2,a2,0x20
    80005590:	00004697          	auipc	a3,0x4
    80005594:	29868693          	addi	a3,a3,664 # 80009828 <_ZZ13_printIntegermiE6digits>
    80005598:	00c686b3          	add	a3,a3,a2
    8000559c:	0006c683          	lbu	a3,0(a3)
    800055a0:	fe040613          	addi	a2,s0,-32
    800055a4:	009607b3          	add	a5,a2,s1
    800055a8:	0014849b          	addiw	s1,s1,1
    800055ac:	fed78823          	sb	a3,-16(a5)
    } while ((x /= base) != 0);
    800055b0:	0005069b          	sext.w	a3,a0
    800055b4:	02b5553b          	divuw	a0,a0,a1
    800055b8:	fce6f4e3          	bgeu	a3,a4,80005580 <_Z13_printIntegermi+0x1c>
    800055bc:	0180006f          	j	800055d4 <_Z13_printIntegermi+0x70>
    if (neg)
        buf[i++] = '-';

    while (--i >= 0) { __putc(buf[i]); }
    800055c0:	fe040793          	addi	a5,s0,-32
    800055c4:	009787b3          	add	a5,a5,s1
    800055c8:	ff07c503          	lbu	a0,-16(a5)
    800055cc:	00003097          	auipc	ra,0x3
    800055d0:	250080e7          	jalr	592(ra) # 8000881c <__putc>
    800055d4:	fff4849b          	addiw	s1,s1,-1
    800055d8:	fe04d4e3          	bgez	s1,800055c0 <_Z13_printIntegermi+0x5c>
    800055dc:	02813083          	ld	ra,40(sp)
    800055e0:	02013403          	ld	s0,32(sp)
    800055e4:	01813483          	ld	s1,24(sp)
    800055e8:	03010113          	addi	sp,sp,48
    800055ec:	00008067          	ret

00000000800055f0 <_ZN5Riscv10popSppSpieEv>:
#include "../h/MemoryAlloc.hpp"
#include "../h/print.hpp"
#include "../h/Semaphore.hpp"

void Riscv::popSppSpie()
{
    800055f0:	ff010113          	addi	sp,sp,-16
    800055f4:	00813423          	sd	s0,8(sp)
    800055f8:	01010413          	addi	s0,sp,16
    asm volatile ("csrs sstatus, %[mask]" : : [mask] "r"(mask));
}

inline void Riscv::mc_sstatus(uint64 mask)
{
    asm volatile ("csrc sstatus, %[mask]" : : [mask] "r"(mask));
    800055fc:	10000793          	li	a5,256
    80005600:	1007b073          	csrc	sstatus,a5
    mc_sstatus(SSTATUS_SPP);
    asm volatile("csrw sepc, ra");
    80005604:	14109073          	csrw	sepc,ra
    asm volatile("sret");
    80005608:	10200073          	sret
}
    8000560c:	00813403          	ld	s0,8(sp)
    80005610:	01010113          	addi	sp,sp,16
    80005614:	00008067          	ret

0000000080005618 <_ZN5Riscv20handleSupervisorTrapEv>:

void Riscv::handleSupervisorTrap()
{
    80005618:	f4010113          	addi	sp,sp,-192
    8000561c:	0a113c23          	sd	ra,184(sp)
    80005620:	0a813823          	sd	s0,176(sp)
    80005624:	0a913423          	sd	s1,168(sp)
    80005628:	0c010413          	addi	s0,sp,192
    asm volatile ("csrr %[sepc], sepc" : [sepc] "=r"(sepc));
    8000562c:	141027f3          	csrr	a5,sepc
    80005630:	f4f43c23          	sd	a5,-168(s0)
    return sepc;
    80005634:	f5843783          	ld	a5,-168(s0)
    uint64 volatile sepc = r_sepc();
    80005638:	fcf43c23          	sd	a5,-40(s0)
}

inline uint64 Riscv::r_sstatus()
{
    uint64 volatile sstatus;
    asm volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    8000563c:	100027f3          	csrr	a5,sstatus
    80005640:	f4f43823          	sd	a5,-176(s0)
    return sstatus;
    80005644:	f5043783          	ld	a5,-176(s0)
    uint64 volatile sstatus = r_sstatus();
    80005648:	fcf43823          	sd	a5,-48(s0)
    asm volatile ("csrr %[scause], scause" : [scause] "=r"(scause));
    8000564c:	142027f3          	csrr	a5,scause
    80005650:	f4f43423          	sd	a5,-184(s0)
    return scause;
    80005654:	f4843483          	ld	s1,-184(s0)
    uint64 scause = r_scause();
    if (scause == 8 || scause == 9)
    80005658:	ff848713          	addi	a4,s1,-8
    8000565c:	00100793          	li	a5,1
    80005660:	06e7fc63          	bgeu	a5,a4,800056d8 <_ZN5Riscv20handleSupervisorTrapEv+0xc0>
                __putc(r_stack_reg(A1));
                break;
            }
        }
    }
    else if (scause == 0x8000000000000001UL)
    80005664:	fff00793          	li	a5,-1
    80005668:	03f79793          	slli	a5,a5,0x3f
    8000566c:	00178793          	addi	a5,a5,1
    80005670:	2af48463          	beq	s1,a5,80005918 <_ZN5Riscv20handleSupervisorTrapEv+0x300>
        // {
        //     TCB::timeSliceCounter = 0;
        //     TCB::dispatch();
        // }
    }
    else if (scause == 0x8000000000000009UL)
    80005674:	fff00793          	li	a5,-1
    80005678:	03f79793          	slli	a5,a5,0x3f
    8000567c:	00978793          	addi	a5,a5,9
    80005680:	2cf48263          	beq	s1,a5,80005944 <_ZN5Riscv20handleSupervisorTrapEv+0x32c>
        // interrupt: yes; cause code: supervisor external interrupt (PLIC; could be keyboard)
        console_handler();
    }
    else
    {
        _printString("Unhandled exception, SCAUSE: ");
    80005684:	00004517          	auipc	a0,0x4
    80005688:	1bc50513          	addi	a0,a0,444 # 80009840 <_ZZ13_printIntegermiE6digits+0x18>
    8000568c:	00000097          	auipc	ra,0x0
    80005690:	e94080e7          	jalr	-364(ra) # 80005520 <_Z12_printStringPKc>
        _printInteger(scause, 16);
    80005694:	01000593          	li	a1,16
    80005698:	00048513          	mv	a0,s1
    8000569c:	00000097          	auipc	ra,0x0
    800056a0:	ec8080e7          	jalr	-312(ra) # 80005564 <_Z13_printIntegermi>
        _printString(", SEPC: ");
    800056a4:	00004517          	auipc	a0,0x4
    800056a8:	1bc50513          	addi	a0,a0,444 # 80009860 <_ZZ13_printIntegermiE6digits+0x38>
    800056ac:	00000097          	auipc	ra,0x0
    800056b0:	e74080e7          	jalr	-396(ra) # 80005520 <_Z12_printStringPKc>
        _printInteger(sepc, 16);
    800056b4:	fd843503          	ld	a0,-40(s0)
    800056b8:	01000593          	li	a1,16
    800056bc:	00000097          	auipc	ra,0x0
    800056c0:	ea8080e7          	jalr	-344(ra) # 80005564 <_Z13_printIntegermi>
        _printString("\n");
    800056c4:	00004517          	auipc	a0,0x4
    800056c8:	02450513          	addi	a0,a0,36 # 800096e8 <_ZTV7WorkerD+0x168>
    800056cc:	00000097          	auipc	ra,0x0
    800056d0:	e54080e7          	jalr	-428(ra) # 80005520 <_Z12_printStringPKc>
        while(1);
    800056d4:	0000006f          	j	800056d4 <_ZN5Riscv20handleSupervisorTrapEv+0xbc>
        sepc += 4;
    800056d8:	fd843783          	ld	a5,-40(s0)
    800056dc:	00478793          	addi	a5,a5,4
    800056e0:	fcf43c23          	sd	a5,-40(s0)
};

inline uint64 Riscv::r_stack_reg(uint64 reg)
{
    uint64 volatile regValue;
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800056e4:	05043783          	ld	a5,80(s0)
    800056e8:	f6f43023          	sd	a5,-160(s0)
    return regValue;
    800056ec:	f6043783          	ld	a5,-160(s0)
        switch (call)
    800056f0:	04200713          	li	a4,66
    800056f4:	22f76663          	bltu	a4,a5,80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
    800056f8:	00279793          	slli	a5,a5,0x2
    800056fc:	00004717          	auipc	a4,0x4
    80005700:	17070713          	addi	a4,a4,368 # 8000986c <_ZZ13_printIntegermiE6digits+0x44>
    80005704:	00e787b3          	add	a5,a5,a4
    80005708:	0007a783          	lw	a5,0(a5)
    8000570c:	00e787b3          	add	a5,a5,a4
    80005710:	00078067          	jr	a5
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005714:	05843783          	ld	a5,88(s0)
    80005718:	f6f43423          	sd	a5,-152(s0)
    return regValue;
    8000571c:	f6843483          	ld	s1,-152(s0)
                void * ptr = MemoryAlloc::getInstance().mem_alloc(size);
    80005720:	00000097          	auipc	ra,0x0
    80005724:	b18080e7          	jalr	-1256(ra) # 80005238 <_ZN11MemoryAlloc11getInstanceEv>
    80005728:	00048593          	mv	a1,s1
    8000572c:	00000097          	auipc	ra,0x0
    80005730:	bdc080e7          	jalr	-1060(ra) # 80005308 <_ZN11MemoryAlloc9mem_allocEm>
}

inline void Riscv::w_stack_reg(uint64 reg, uint64 value)
{
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005734:	04a43823          	sd	a0,80(s0)
}
    80005738:	1e80006f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    8000573c:	05843783          	ld	a5,88(s0)
    80005740:	f6f43823          	sd	a5,-144(s0)
    return regValue;
    80005744:	f7043483          	ld	s1,-144(s0)
                int ret=MemoryAlloc::getInstance().mem_free(mem);
    80005748:	00000097          	auipc	ra,0x0
    8000574c:	af0080e7          	jalr	-1296(ra) # 80005238 <_ZN11MemoryAlloc11getInstanceEv>
    80005750:	00048513          	mv	a0,s1
    80005754:	00000097          	auipc	ra,0x0
    80005758:	ca0080e7          	jalr	-864(ra) # 800053f4 <_ZN11MemoryAlloc8mem_freeEPv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    8000575c:	04a43823          	sd	a0,80(s0)
}
    80005760:	1c00006f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
                size_t freeSpace=MemoryAlloc::getInstance().mem_get_free_space();
    80005764:	00000097          	auipc	ra,0x0
    80005768:	ad4080e7          	jalr	-1324(ra) # 80005238 <_ZN11MemoryAlloc11getInstanceEv>
    8000576c:	00000097          	auipc	ra,0x0
    80005770:	d74080e7          	jalr	-652(ra) # 800054e0 <_ZN11MemoryAlloc18mem_get_free_spaceEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005774:	04a43823          	sd	a0,80(s0)
}
    80005778:	1a80006f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
                size_t largestFreeBlock=MemoryAlloc::getInstance().mem_get_largest_free_block();
    8000577c:	00000097          	auipc	ra,0x0
    80005780:	abc080e7          	jalr	-1348(ra) # 80005238 <_ZN11MemoryAlloc11getInstanceEv>
    80005784:	00000097          	auipc	ra,0x0
    80005788:	d7c080e7          	jalr	-644(ra) # 80005500 <_ZN11MemoryAlloc26mem_get_largest_free_blockEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    8000578c:	04a43823          	sd	a0,80(s0)
}
    80005790:	1900006f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005794:	05843783          	ld	a5,88(s0)
    80005798:	f8f43823          	sd	a5,-112(s0)
    return regValue;
    8000579c:	f9043483          	ld	s1,-112(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800057a0:	06043783          	ld	a5,96(s0)
    800057a4:	f8f43423          	sd	a5,-120(s0)
    return regValue;
    800057a8:	f8843503          	ld	a0,-120(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800057ac:	06843783          	ld	a5,104(s0)
    800057b0:	f8f43023          	sd	a5,-128(s0)
    return regValue;
    800057b4:	f8043583          	ld	a1,-128(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800057b8:	07043783          	ld	a5,112(s0)
    800057bc:	f6f43c23          	sd	a5,-136(s0)
    return regValue;
    800057c0:	f7843603          	ld	a2,-136(s0)
                TCB* thread = TCB::createThread((TCB::Body)start_routine, arg, (uint64*)stack);
    800057c4:	00001097          	auipc	ra,0x1
    800057c8:	d70080e7          	jalr	-656(ra) # 80006534 <_ZN3TCB12createThreadEPFvPvES0_Pm>
                if (handle) *handle = (thread_t)thread;
    800057cc:	00048463          	beqz	s1,800057d4 <_ZN5Riscv20handleSupervisorTrapEv+0x1bc>
    800057d0:	00a4b023          	sd	a0,0(s1)
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800057d4:	00000793          	li	a5,0
    800057d8:	04f43823          	sd	a5,80(s0)
}
    800057dc:	1440006f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
                TCB::exit();
    800057e0:	00001097          	auipc	ra,0x1
    800057e4:	e58080e7          	jalr	-424(ra) # 80006638 <_ZN3TCB4exitEv>
                break;
    800057e8:	1380006f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
                TCB::dispatch();
    800057ec:	00001097          	auipc	ra,0x1
    800057f0:	ddc080e7          	jalr	-548(ra) # 800065c8 <_ZN3TCB8dispatchEv>
                break;
    800057f4:	12c0006f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
                int id=TCB::running->getID();
    800057f8:	00006797          	auipc	a5,0x6
    800057fc:	4187b783          	ld	a5,1048(a5) # 8000bc10 <_ZN3TCB7runningE>

    static void exit();

    static void join(TCB* handle);

    int getID(){return id;}
    80005800:	0347a783          	lw	a5,52(a5)
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005804:	04f43823          	sd	a5,80(s0)
}
    80005808:	1180006f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    8000580c:	05843783          	ld	a5,88(s0)
    80005810:	f8f43c23          	sd	a5,-104(s0)
    return regValue;
    80005814:	f9843503          	ld	a0,-104(s0)
                TCB::join((TCB*)thread);
    80005818:	00001097          	auipc	ra,0x1
    8000581c:	eb4080e7          	jalr	-332(ra) # 800066cc <_ZN3TCB4joinEPS_>
                break;
    80005820:	1000006f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005824:	05843783          	ld	a5,88(s0)
    80005828:	faf43423          	sd	a5,-88(s0)
    return regValue;
    8000582c:	fa843503          	ld	a0,-88(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005830:	06043783          	ld	a5,96(s0)
    80005834:	faf43023          	sd	a5,-96(s0)
    return regValue;
    80005838:	fa043583          	ld	a1,-96(s0)
                int ret = _Semaphore::createHandleSemaphore(handle, init);
    8000583c:	0005859b          	sext.w	a1,a1
    80005840:	00000097          	auipc	ra,0x0
    80005844:	4a8080e7          	jalr	1192(ra) # 80005ce8 <_ZN10_Semaphore21createHandleSemaphoreEPPS_j>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005848:	04a43823          	sd	a0,80(s0)
}
    8000584c:	0d40006f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005850:	05843783          	ld	a5,88(s0)
    80005854:	faf43823          	sd	a5,-80(s0)
    return regValue;
    80005858:	fb043483          	ld	s1,-80(s0)
                if (!sem) {
    8000585c:	00049863          	bnez	s1,8000586c <_ZN5Riscv20handleSupervisorTrapEv+0x254>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005860:	fff00793          	li	a5,-1
    80005864:	04f43823          	sd	a5,80(s0)
}
    80005868:	0b80006f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
                delete sem;
    8000586c:	00048513          	mv	a0,s1
    80005870:	00000097          	auipc	ra,0x0
    80005874:	250080e7          	jalr	592(ra) # 80005ac0 <_ZN10_SemaphoreD1Ev>
    80005878:	00048513          	mv	a0,s1
    8000587c:	00001097          	auipc	ra,0x1
    80005880:	8d8080e7          	jalr	-1832(ra) # 80006154 <_ZdlPv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80005884:	00000793          	li	a5,0
    80005888:	04f43823          	sd	a5,80(s0)
}
    8000588c:	0940006f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80005890:	05843783          	ld	a5,88(s0)
    80005894:	faf43c23          	sd	a5,-72(s0)
    return regValue;
    80005898:	fb843503          	ld	a0,-72(s0)
                if (!sem) {
    8000589c:	00051863          	bnez	a0,800058ac <_ZN5Riscv20handleSupervisorTrapEv+0x294>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800058a0:	fff00793          	li	a5,-1
    800058a4:	04f43823          	sd	a5,80(s0)
}
    800058a8:	0780006f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
                int ret = sem->wait();
    800058ac:	00000097          	auipc	ra,0x0
    800058b0:	32c080e7          	jalr	812(ra) # 80005bd8 <_ZN10_Semaphore4waitEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800058b4:	04a43823          	sd	a0,80(s0)
}
    800058b8:	0680006f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800058bc:	05843783          	ld	a5,88(s0)
    800058c0:	fcf43023          	sd	a5,-64(s0)
    return regValue;
    800058c4:	fc043503          	ld	a0,-64(s0)
                if (!sem) {
    800058c8:	00051863          	bnez	a0,800058d8 <_ZN5Riscv20handleSupervisorTrapEv+0x2c0>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800058cc:	fff00793          	li	a5,-1
    800058d0:	04f43823          	sd	a5,80(s0)
}
    800058d4:	04c0006f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
                sem->signal();
    800058d8:	00000097          	auipc	ra,0x0
    800058dc:	3c8080e7          	jalr	968(ra) # 80005ca0 <_ZN10_Semaphore6signalEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800058e0:	00000793          	li	a5,0
    800058e4:	04f43823          	sd	a5,80(s0)
}
    800058e8:	0380006f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
                char c = __getc();
    800058ec:	00003097          	auipc	ra,0x3
    800058f0:	f6c080e7          	jalr	-148(ra) # 80008858 <__getc>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800058f4:	04a43823          	sd	a0,80(s0)
}
    800058f8:	0280006f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800058fc:	05843783          	ld	a5,88(s0)
    80005900:	fcf43423          	sd	a5,-56(s0)
    return regValue;
    80005904:	fc843503          	ld	a0,-56(s0)
                __putc(r_stack_reg(A1));
    80005908:	0ff57513          	andi	a0,a0,255
    8000590c:	00003097          	auipc	ra,0x3
    80005910:	f10080e7          	jalr	-240(ra) # 8000881c <__putc>
                break;
    80005914:	00c0006f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>
    asm volatile ("csrc sip, %[mask]" : : [mask] "r"(mask));
    80005918:	00200793          	li	a5,2
    8000591c:	1447b073          	csrc	sip,a5
    }
    
    w_sstatus(sstatus);
    80005920:	fd043783          	ld	a5,-48(s0)
    asm volatile ("csrw sstatus, %[sstatus]" : : [sstatus] "r"(sstatus));
    80005924:	10079073          	csrw	sstatus,a5
    w_sepc(sepc);
    80005928:	fd843783          	ld	a5,-40(s0)
    asm volatile ("csrw sepc, %[sepc]" : : [sepc] "r"(sepc));
    8000592c:	14179073          	csrw	sepc,a5
    80005930:	0b813083          	ld	ra,184(sp)
    80005934:	0b013403          	ld	s0,176(sp)
    80005938:	0a813483          	ld	s1,168(sp)
    8000593c:	0c010113          	addi	sp,sp,192
    80005940:	00008067          	ret
        console_handler();
    80005944:	00003097          	auipc	ra,0x3
    80005948:	f4c080e7          	jalr	-180(ra) # 80008890 <console_handler>
    8000594c:	fd5ff06f          	j	80005920 <_ZN5Riscv20handleSupervisorTrapEv+0x308>

0000000080005950 <_Z41__static_initialization_and_destruction_0ii>:
}

void Scheduler::put(TCB *tcb)
{
    readyThreadQueue.addLast(tcb);
    80005950:	ff010113          	addi	sp,sp,-16
    80005954:	00813423          	sd	s0,8(sp)
    80005958:	01010413          	addi	s0,sp,16
    8000595c:	00100793          	li	a5,1
    80005960:	00f50863          	beq	a0,a5,80005970 <_Z41__static_initialization_and_destruction_0ii+0x20>
    80005964:	00813403          	ld	s0,8(sp)
    80005968:	01010113          	addi	sp,sp,16
    8000596c:	00008067          	ret
    80005970:	000107b7          	lui	a5,0x10
    80005974:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80005978:	fef596e3          	bne	a1,a5,80005964 <_Z41__static_initialization_and_destruction_0ii+0x14>
        Elem *next;
        Elem(T* data,Elem *next):data(data),next(next){};
    };
    Elem *head,*tail;
public:
    List():head(0),tail(0){};
    8000597c:	00006797          	auipc	a5,0x6
    80005980:	2dc78793          	addi	a5,a5,732 # 8000bc58 <_ZN9Scheduler16readyThreadQueueE>
    80005984:	0007b023          	sd	zero,0(a5)
    80005988:	0007b423          	sd	zero,8(a5)
    8000598c:	fd9ff06f          	j	80005964 <_Z41__static_initialization_and_destruction_0ii+0x14>

0000000080005990 <_ZN9Scheduler3getEv>:
{
    80005990:	fe010113          	addi	sp,sp,-32
    80005994:	00113c23          	sd	ra,24(sp)
    80005998:	00813823          	sd	s0,16(sp)
    8000599c:	00913423          	sd	s1,8(sp)
    800059a0:	02010413          	addi	s0,sp,32
            head=tail=elem;
        }
    }

    T* removeFirst(){
        if(!head){
    800059a4:	00006517          	auipc	a0,0x6
    800059a8:	2b453503          	ld	a0,692(a0) # 8000bc58 <_ZN9Scheduler16readyThreadQueueE>
    800059ac:	04050263          	beqz	a0,800059f0 <_ZN9Scheduler3getEv+0x60>
            return 0;
        }
        else{
            Elem *elem=head;
            head=head->next;
    800059b0:	00853783          	ld	a5,8(a0)
    800059b4:	00006717          	auipc	a4,0x6
    800059b8:	2af73223          	sd	a5,676(a4) # 8000bc58 <_ZN9Scheduler16readyThreadQueueE>
            if(!head){
    800059bc:	02078463          	beqz	a5,800059e4 <_ZN9Scheduler3getEv+0x54>
                tail=0;
            }
            T* ret=elem->data;
    800059c0:	00053483          	ld	s1,0(a0)
            delete elem;
    800059c4:	00000097          	auipc	ra,0x0
    800059c8:	790080e7          	jalr	1936(ra) # 80006154 <_ZdlPv>
}
    800059cc:	00048513          	mv	a0,s1
    800059d0:	01813083          	ld	ra,24(sp)
    800059d4:	01013403          	ld	s0,16(sp)
    800059d8:	00813483          	ld	s1,8(sp)
    800059dc:	02010113          	addi	sp,sp,32
    800059e0:	00008067          	ret
                tail=0;
    800059e4:	00006797          	auipc	a5,0x6
    800059e8:	2607be23          	sd	zero,636(a5) # 8000bc60 <_ZN9Scheduler16readyThreadQueueE+0x8>
    800059ec:	fd5ff06f          	j	800059c0 <_ZN9Scheduler3getEv+0x30>
            return 0;
    800059f0:	00050493          	mv	s1,a0
    return readyThreadQueue.removeFirst();
    800059f4:	fd9ff06f          	j	800059cc <_ZN9Scheduler3getEv+0x3c>

00000000800059f8 <_ZN9Scheduler3putEP3TCB>:
{
    800059f8:	fe010113          	addi	sp,sp,-32
    800059fc:	00113c23          	sd	ra,24(sp)
    80005a00:	00813823          	sd	s0,16(sp)
    80005a04:	00913423          	sd	s1,8(sp)
    80005a08:	02010413          	addi	s0,sp,32
    80005a0c:	00050493          	mv	s1,a0
        Elem *elem=new Elem(data,0);
    80005a10:	01000513          	li	a0,16
    80005a14:	00000097          	auipc	ra,0x0
    80005a18:	6f0080e7          	jalr	1776(ra) # 80006104 <_Znwm>
        Elem(T* data,Elem *next):data(data),next(next){};
    80005a1c:	00953023          	sd	s1,0(a0)
    80005a20:	00053423          	sd	zero,8(a0)
        if(tail){
    80005a24:	00006797          	auipc	a5,0x6
    80005a28:	23c7b783          	ld	a5,572(a5) # 8000bc60 <_ZN9Scheduler16readyThreadQueueE+0x8>
    80005a2c:	02078263          	beqz	a5,80005a50 <_ZN9Scheduler3putEP3TCB+0x58>
            tail->next=elem;
    80005a30:	00a7b423          	sd	a0,8(a5)
            tail=elem;
    80005a34:	00006797          	auipc	a5,0x6
    80005a38:	22a7b623          	sd	a0,556(a5) # 8000bc60 <_ZN9Scheduler16readyThreadQueueE+0x8>
    80005a3c:	01813083          	ld	ra,24(sp)
    80005a40:	01013403          	ld	s0,16(sp)
    80005a44:	00813483          	ld	s1,8(sp)
    80005a48:	02010113          	addi	sp,sp,32
    80005a4c:	00008067          	ret
            head=tail=elem;
    80005a50:	00006797          	auipc	a5,0x6
    80005a54:	20878793          	addi	a5,a5,520 # 8000bc58 <_ZN9Scheduler16readyThreadQueueE>
    80005a58:	00a7b423          	sd	a0,8(a5)
    80005a5c:	00a7b023          	sd	a0,0(a5)
    80005a60:	fddff06f          	j	80005a3c <_ZN9Scheduler3putEP3TCB+0x44>

0000000080005a64 <_GLOBAL__sub_I__ZN9Scheduler16readyThreadQueueE>:
    80005a64:	ff010113          	addi	sp,sp,-16
    80005a68:	00113423          	sd	ra,8(sp)
    80005a6c:	00813023          	sd	s0,0(sp)
    80005a70:	01010413          	addi	s0,sp,16
    80005a74:	000105b7          	lui	a1,0x10
    80005a78:	fff58593          	addi	a1,a1,-1 # ffff <_entry-0x7fff0001>
    80005a7c:	00100513          	li	a0,1
    80005a80:	00000097          	auipc	ra,0x0
    80005a84:	ed0080e7          	jalr	-304(ra) # 80005950 <_Z41__static_initialization_and_destruction_0ii>
    80005a88:	00813083          	ld	ra,8(sp)
    80005a8c:	00013403          	ld	s0,0(sp)
    80005a90:	01010113          	addi	sp,sp,16
    80005a94:	00008067          	ret

0000000080005a98 <_ZN10_SemaphoreC1Ei>:
#include "../h/tcb.hpp"
#include "../h/scheduler.hpp"
#include "../h/MemoryAlloc.hpp"
#include "../h/syscall_cpp.hpp"

_Semaphore::_Semaphore(int init): value(init), closed(false), blockedQueue() {}
    80005a98:	ff010113          	addi	sp,sp,-16
    80005a9c:	00813423          	sd	s0,8(sp)
    80005aa0:	01010413          	addi	s0,sp,16
    80005aa4:	00b52023          	sw	a1,0(a0)
    80005aa8:	00050223          	sb	zero,4(a0)
        Elem *next;
        Elem(T* data,Elem *next):data(data),next(next){};
    };
    Elem *head,*tail;
public:
    List():head(0),tail(0){};
    80005aac:	00053423          	sd	zero,8(a0)
    80005ab0:	00053823          	sd	zero,16(a0)
    80005ab4:	00813403          	ld	s0,8(sp)
    80005ab8:	01010113          	addi	sp,sp,16
    80005abc:	00008067          	ret

0000000080005ac0 <_ZN10_SemaphoreD1Ev>:


_Semaphore::~_Semaphore() {
    80005ac0:	fe010113          	addi	sp,sp,-32
    80005ac4:	00113c23          	sd	ra,24(sp)
    80005ac8:	00813823          	sd	s0,16(sp)
    80005acc:	00913423          	sd	s1,8(sp)
    80005ad0:	01213023          	sd	s2,0(sp)
    80005ad4:	02010413          	addi	s0,sp,32
    80005ad8:	00050913          	mv	s2,a0
    80005adc:	0240006f          	j	80005b00 <_ZN10_SemaphoreD1Ev+0x40>
            Elem *elem=head;
            head=head->next;
            if(!head){
                tail=0;
            }
            T* ret=elem->data;
    80005ae0:	00053483          	ld	s1,0(a0)
            delete elem;
    80005ae4:	00000097          	auipc	ra,0x0
    80005ae8:	670080e7          	jalr	1648(ra) # 80006154 <_ZdlPv>
    while (TCB* t = blockedQueue.removeFirst()) {
    80005aec:	02048c63          	beqz	s1,80005b24 <_ZN10_SemaphoreD1Ev+0x64>
public:
    ~TCB() { delete stack; }

    bool isFinished() const { return finished; }

    void setFinished(bool value) { finished = value; }
    80005af0:	02048823          	sb	zero,48(s1)
        t->setFinished(false);
        Scheduler::put(t);
    80005af4:	00048513          	mv	a0,s1
    80005af8:	00000097          	auipc	ra,0x0
    80005afc:	f00080e7          	jalr	-256(ra) # 800059f8 <_ZN9Scheduler3putEP3TCB>
        if(!head){
    80005b00:	00893503          	ld	a0,8(s2)
    80005b04:	00050c63          	beqz	a0,80005b1c <_ZN10_SemaphoreD1Ev+0x5c>
            head=head->next;
    80005b08:	00853783          	ld	a5,8(a0)
    80005b0c:	00f93423          	sd	a5,8(s2)
            if(!head){
    80005b10:	fc0798e3          	bnez	a5,80005ae0 <_ZN10_SemaphoreD1Ev+0x20>
                tail=0;
    80005b14:	00093823          	sd	zero,16(s2)
    80005b18:	fc9ff06f          	j	80005ae0 <_ZN10_SemaphoreD1Ev+0x20>
            return 0;
    80005b1c:	00050493          	mv	s1,a0
    80005b20:	fcdff06f          	j	80005aec <_ZN10_SemaphoreD1Ev+0x2c>
    }
}
    80005b24:	01813083          	ld	ra,24(sp)
    80005b28:	01013403          	ld	s0,16(sp)
    80005b2c:	00813483          	ld	s1,8(sp)
    80005b30:	00013903          	ld	s2,0(sp)
    80005b34:	02010113          	addi	sp,sp,32
    80005b38:	00008067          	ret

0000000080005b3c <_ZN10_Semaphore5blockEv>:
    if(value <= 0){
        unblock();
    }
}

void _Semaphore::block() {
    80005b3c:	fd010113          	addi	sp,sp,-48
    80005b40:	02113423          	sd	ra,40(sp)
    80005b44:	02813023          	sd	s0,32(sp)
    80005b48:	00913c23          	sd	s1,24(sp)
    80005b4c:	01213823          	sd	s2,16(sp)
    80005b50:	01313423          	sd	s3,8(sp)
    80005b54:	03010413          	addi	s0,sp,48
    if(TCB::running->isFinished()) return;
    80005b58:	00006917          	auipc	s2,0x6
    80005b5c:	0b893903          	ld	s2,184(s2) # 8000bc10 <_ZN3TCB7runningE>
    bool isFinished() const { return finished; }
    80005b60:	03094783          	lbu	a5,48(s2)
    80005b64:	02078063          	beqz	a5,80005b84 <_ZN10_Semaphore5blockEv+0x48>

    blockedQueue.addLast(TCB::running);
    TCB::running->setBlocked(true);
    TCB::dispatch();
}
    80005b68:	02813083          	ld	ra,40(sp)
    80005b6c:	02013403          	ld	s0,32(sp)
    80005b70:	01813483          	ld	s1,24(sp)
    80005b74:	01013903          	ld	s2,16(sp)
    80005b78:	00813983          	ld	s3,8(sp)
    80005b7c:	03010113          	addi	sp,sp,48
    80005b80:	00008067          	ret
    80005b84:	00050493          	mv	s1,a0
    blockedQueue.addLast(TCB::running);
    80005b88:	00850993          	addi	s3,a0,8
        Elem *elem=new Elem(data,0);
    80005b8c:	01000513          	li	a0,16
    80005b90:	00000097          	auipc	ra,0x0
    80005b94:	574080e7          	jalr	1396(ra) # 80006104 <_Znwm>
        Elem(T* data,Elem *next):data(data),next(next){};
    80005b98:	01253023          	sd	s2,0(a0)
    80005b9c:	00053423          	sd	zero,8(a0)
        if(tail){
    80005ba0:	0089b783          	ld	a5,8(s3)
    80005ba4:	02078463          	beqz	a5,80005bcc <_ZN10_Semaphore5blockEv+0x90>
            tail->next=elem;
    80005ba8:	00a7b423          	sd	a0,8(a5)
            tail=elem;
    80005bac:	00a9b423          	sd	a0,8(s3)

    
    bool isBlocked() const { return blocked; }

    void setBlocked(bool value) { blocked = value; }
    80005bb0:	00006797          	auipc	a5,0x6
    80005bb4:	0607b783          	ld	a5,96(a5) # 8000bc10 <_ZN3TCB7runningE>
    80005bb8:	00100713          	li	a4,1
    80005bbc:	02e788a3          	sb	a4,49(a5)
    TCB::dispatch();
    80005bc0:	00001097          	auipc	ra,0x1
    80005bc4:	a08080e7          	jalr	-1528(ra) # 800065c8 <_ZN3TCB8dispatchEv>
    80005bc8:	fa1ff06f          	j	80005b68 <_ZN10_Semaphore5blockEv+0x2c>
            head=tail=elem;
    80005bcc:	00a9b423          	sd	a0,8(s3)
    80005bd0:	00a4b423          	sd	a0,8(s1)
    80005bd4:	fddff06f          	j	80005bb0 <_ZN10_Semaphore5blockEv+0x74>

0000000080005bd8 <_ZN10_Semaphore4waitEv>:
    if(closed)return -1;
    80005bd8:	00454783          	lbu	a5,4(a0)
    80005bdc:	04079663          	bnez	a5,80005c28 <_ZN10_Semaphore4waitEv+0x50>
    value--;
    80005be0:	00052783          	lw	a5,0(a0)
    80005be4:	fff7879b          	addiw	a5,a5,-1
    80005be8:	0007871b          	sext.w	a4,a5
    80005bec:	00f52023          	sw	a5,0(a0)
    if(value < 0){
    80005bf0:	00074663          	bltz	a4,80005bfc <_ZN10_Semaphore4waitEv+0x24>
   return 0;
    80005bf4:	00000513          	li	a0,0
}
    80005bf8:	00008067          	ret
int _Semaphore::wait() {
    80005bfc:	ff010113          	addi	sp,sp,-16
    80005c00:	00113423          	sd	ra,8(sp)
    80005c04:	00813023          	sd	s0,0(sp)
    80005c08:	01010413          	addi	s0,sp,16
        block();
    80005c0c:	00000097          	auipc	ra,0x0
    80005c10:	f30080e7          	jalr	-208(ra) # 80005b3c <_ZN10_Semaphore5blockEv>
   return 0;
    80005c14:	00000513          	li	a0,0
}
    80005c18:	00813083          	ld	ra,8(sp)
    80005c1c:	00013403          	ld	s0,0(sp)
    80005c20:	01010113          	addi	sp,sp,16
    80005c24:	00008067          	ret
    if(closed)return -1;
    80005c28:	fff00513          	li	a0,-1
    80005c2c:	00008067          	ret

0000000080005c30 <_ZN10_Semaphore7unblockEv>:

void _Semaphore::unblock() {
    80005c30:	fe010113          	addi	sp,sp,-32
    80005c34:	00113c23          	sd	ra,24(sp)
    80005c38:	00813823          	sd	s0,16(sp)
    80005c3c:	00913423          	sd	s1,8(sp)
    80005c40:	02010413          	addi	s0,sp,32
    80005c44:	00050793          	mv	a5,a0
        if(!head){
    80005c48:	00853503          	ld	a0,8(a0)
    80005c4c:	04050663          	beqz	a0,80005c98 <_ZN10_Semaphore7unblockEv+0x68>
            head=head->next;
    80005c50:	00853703          	ld	a4,8(a0)
    80005c54:	00e7b423          	sd	a4,8(a5)
            if(!head){
    80005c58:	02070c63          	beqz	a4,80005c90 <_ZN10_Semaphore7unblockEv+0x60>
            T* ret=elem->data;
    80005c5c:	00053483          	ld	s1,0(a0)
            delete elem;
    80005c60:	00000097          	auipc	ra,0x0
    80005c64:	4f4080e7          	jalr	1268(ra) # 80006154 <_ZdlPv>
   TCB* t= blockedQueue.removeFirst();
   if(t){
    80005c68:	00048a63          	beqz	s1,80005c7c <_ZN10_Semaphore7unblockEv+0x4c>
    80005c6c:	020488a3          	sb	zero,49(s1)
        t->setBlocked(false);
        Scheduler::put(t);
    80005c70:	00048513          	mv	a0,s1
    80005c74:	00000097          	auipc	ra,0x0
    80005c78:	d84080e7          	jalr	-636(ra) # 800059f8 <_ZN9Scheduler3putEP3TCB>
   }
}
    80005c7c:	01813083          	ld	ra,24(sp)
    80005c80:	01013403          	ld	s0,16(sp)
    80005c84:	00813483          	ld	s1,8(sp)
    80005c88:	02010113          	addi	sp,sp,32
    80005c8c:	00008067          	ret
                tail=0;
    80005c90:	0007b823          	sd	zero,16(a5)
    80005c94:	fc9ff06f          	j	80005c5c <_ZN10_Semaphore7unblockEv+0x2c>
            return 0;
    80005c98:	00050493          	mv	s1,a0
    80005c9c:	fcdff06f          	j	80005c68 <_ZN10_Semaphore7unblockEv+0x38>

0000000080005ca0 <_ZN10_Semaphore6signalEv>:
    if(closed) return;
    80005ca0:	00454783          	lbu	a5,4(a0)
    80005ca4:	00079c63          	bnez	a5,80005cbc <_ZN10_Semaphore6signalEv+0x1c>
    value++;
    80005ca8:	00052783          	lw	a5,0(a0)
    80005cac:	0017879b          	addiw	a5,a5,1
    80005cb0:	0007871b          	sext.w	a4,a5
    80005cb4:	00f52023          	sw	a5,0(a0)
    if(value <= 0){
    80005cb8:	00e05463          	blez	a4,80005cc0 <_ZN10_Semaphore6signalEv+0x20>
    80005cbc:	00008067          	ret
void _Semaphore::signal() {
    80005cc0:	ff010113          	addi	sp,sp,-16
    80005cc4:	00113423          	sd	ra,8(sp)
    80005cc8:	00813023          	sd	s0,0(sp)
    80005ccc:	01010413          	addi	s0,sp,16
        unblock();
    80005cd0:	00000097          	auipc	ra,0x0
    80005cd4:	f60080e7          	jalr	-160(ra) # 80005c30 <_ZN10_Semaphore7unblockEv>
}
    80005cd8:	00813083          	ld	ra,8(sp)
    80005cdc:	00013403          	ld	s0,0(sp)
    80005ce0:	01010113          	addi	sp,sp,16
    80005ce4:	00008067          	ret

0000000080005ce8 <_ZN10_Semaphore21createHandleSemaphoreEPPS_j>:
int _Semaphore::createHandleSemaphore(_Semaphore** handle, unsigned init) {
    if (!handle) return -1;
    80005ce8:	06050463          	beqz	a0,80005d50 <_ZN10_Semaphore21createHandleSemaphoreEPPS_j+0x68>
int _Semaphore::createHandleSemaphore(_Semaphore** handle, unsigned init) {
    80005cec:	fd010113          	addi	sp,sp,-48
    80005cf0:	02113423          	sd	ra,40(sp)
    80005cf4:	02813023          	sd	s0,32(sp)
    80005cf8:	00913c23          	sd	s1,24(sp)
    80005cfc:	01213823          	sd	s2,16(sp)
    80005d00:	01313423          	sd	s3,8(sp)
    80005d04:	03010413          	addi	s0,sp,48
    80005d08:	00050493          	mv	s1,a0
    80005d0c:	00058913          	mv	s2,a1

    *handle = new _Semaphore(init);
    80005d10:	01800513          	li	a0,24
    80005d14:	00000097          	auipc	ra,0x0
    80005d18:	3f0080e7          	jalr	1008(ra) # 80006104 <_Znwm>
    80005d1c:	00050993          	mv	s3,a0
    80005d20:	00090593          	mv	a1,s2
    80005d24:	00000097          	auipc	ra,0x0
    80005d28:	d74080e7          	jalr	-652(ra) # 80005a98 <_ZN10_SemaphoreC1Ei>
    80005d2c:	0134b023          	sd	s3,0(s1)

    return 0;
    80005d30:	00000513          	li	a0,0
    80005d34:	02813083          	ld	ra,40(sp)
    80005d38:	02013403          	ld	s0,32(sp)
    80005d3c:	01813483          	ld	s1,24(sp)
    80005d40:	01013903          	ld	s2,16(sp)
    80005d44:	00813983          	ld	s3,8(sp)
    80005d48:	03010113          	addi	sp,sp,48
    80005d4c:	00008067          	ret
    if (!handle) return -1;
    80005d50:	fff00513          	li	a0,-1
    80005d54:	00008067          	ret

0000000080005d58 <_Z9mem_allocm>:
#include "../h/syscall_c.hpp"



void *mem_alloc(size_t size) {
    80005d58:	ff010113          	addi	sp,sp,-16
    80005d5c:	00813423          	sd	s0,8(sp)
    80005d60:	01010413          	addi	s0,sp,16
    if(size==0) return nullptr;
    80005d64:	02050663          	beqz	a0,80005d90 <_Z9mem_allocm+0x38>
    size = (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;     
    80005d68:	03f50513          	addi	a0,a0,63
    80005d6c:	00655513          	srli	a0,a0,0x6
    asm volatile("mv a1, %[blocksize]" : :[blocksize] "r"(size));
    80005d70:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(MEM_ALLOC));
    80005d74:	00100793          	li	a5,1
    80005d78:	00078513          	mv	a0,a5

    asm volatile("ecall");
    80005d7c:	00000073          	ecall

    void *ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005d80:	00050513          	mv	a0,a0
    return ret;
}
    80005d84:	00813403          	ld	s0,8(sp)
    80005d88:	01010113          	addi	sp,sp,16
    80005d8c:	00008067          	ret
    if(size==0) return nullptr;
    80005d90:	00000513          	li	a0,0
    80005d94:	ff1ff06f          	j	80005d84 <_Z9mem_allocm+0x2c>

0000000080005d98 <_Z8mem_freePv>:

int mem_free(void *mem) {
    80005d98:	ff010113          	addi	sp,sp,-16
    80005d9c:	00813423          	sd	s0,8(sp)
    80005da0:	01010413          	addi	s0,sp,16
    if(mem==nullptr) return -1;
    80005da4:	02050463          	beqz	a0,80005dcc <_Z8mem_freePv+0x34>
    asm volatile("mv a1, %[mem]" : :[mem] "r"(mem));
    80005da8:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(MEM_FREE));
    80005dac:	00200793          	li	a5,2
    80005db0:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005db4:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005db8:	00050513          	mv	a0,a0
    return ret;
    80005dbc:	0005051b          	sext.w	a0,a0
}
    80005dc0:	00813403          	ld	s0,8(sp)
    80005dc4:	01010113          	addi	sp,sp,16
    80005dc8:	00008067          	ret
    if(mem==nullptr) return -1;
    80005dcc:	fff00513          	li	a0,-1
    80005dd0:	ff1ff06f          	j	80005dc0 <_Z8mem_freePv+0x28>

0000000080005dd4 <_Z18mem_get_free_spacev>:

size_t mem_get_free_space() {
    80005dd4:	ff010113          	addi	sp,sp,-16
    80005dd8:	00813423          	sd	s0,8(sp)
    80005ddc:	01010413          	addi	s0,sp,16
    asm volatile("mv a0,%0"::"r"(MEM_GET_FREE_SPACE));
    80005de0:	00300793          	li	a5,3
    80005de4:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005de8:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005dec:	00050513          	mv	a0,a0
    return ret;
}
    80005df0:	00813403          	ld	s0,8(sp)
    80005df4:	01010113          	addi	sp,sp,16
    80005df8:	00008067          	ret

0000000080005dfc <_Z26mem_get_largest_free_blockv>:

size_t mem_get_largest_free_block() {
    80005dfc:	ff010113          	addi	sp,sp,-16
    80005e00:	00813423          	sd	s0,8(sp)
    80005e04:	01010413          	addi	s0,sp,16
    asm volatile("mv a0,%0"::"r"(MEM_GET_LARGEST_FREE_BLOCK));
    80005e08:	00400793          	li	a5,4
    80005e0c:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005e10:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005e14:	00050513          	mv	a0,a0
    return ret;
}
    80005e18:	00813403          	ld	s0,8(sp)
    80005e1c:	01010113          	addi	sp,sp,16
    80005e20:	00008067          	ret

0000000080005e24 <_Z13thread_createPP7_threadPFvPvES2_>:

int thread_create(thread_t *handle, void(*start_routine)(void *), void *arg) {
    80005e24:	fd010113          	addi	sp,sp,-48
    80005e28:	02113423          	sd	ra,40(sp)
    80005e2c:	02813023          	sd	s0,32(sp)
    80005e30:	00913c23          	sd	s1,24(sp)
    80005e34:	01213823          	sd	s2,16(sp)
    80005e38:	01313423          	sd	s3,8(sp)
    80005e3c:	03010413          	addi	s0,sp,48
    80005e40:	00050913          	mv	s2,a0
    80005e44:	00058493          	mv	s1,a1
    80005e48:	00060993          	mv	s3,a2
    void *stack_space = nullptr;
    if (start_routine) {
    80005e4c:	04058863          	beqz	a1,80005e9c <_Z13thread_createPP7_threadPFvPvES2_+0x78>
        stack_space = mem_alloc(DEFAULT_STACK_SIZE);
    80005e50:	00001537          	lui	a0,0x1
    80005e54:	00000097          	auipc	ra,0x0
    80005e58:	f04080e7          	jalr	-252(ra) # 80005d58 <_Z9mem_allocm>
    }
    asm volatile("mv a4, %[stack]"         : : [stack] "r"(stack_space));
    80005e5c:	00050713          	mv	a4,a0
    asm volatile("mv a3, %[arg]"           : : [arg] "r"(arg));
    80005e60:	00098693          	mv	a3,s3
    asm volatile("mv a2, %[start_routine]" : : [start_routine] "r"(start_routine));
    80005e64:	00048613          	mv	a2,s1
    asm volatile("mv a1, %[handle]"        : : [handle] "r"(handle));
    80005e68:	00090593          	mv	a1,s2
    asm volatile("mv a0, %0"               : : "r"(THREAD_CREATE));
    80005e6c:	01100793          	li	a5,17
    80005e70:	00078513          	mv	a0,a5

    asm volatile("ecall");
    80005e74:	00000073          	ecall

    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005e78:	00050513          	mv	a0,a0
    return ret;
}
    80005e7c:	0005051b          	sext.w	a0,a0
    80005e80:	02813083          	ld	ra,40(sp)
    80005e84:	02013403          	ld	s0,32(sp)
    80005e88:	01813483          	ld	s1,24(sp)
    80005e8c:	01013903          	ld	s2,16(sp)
    80005e90:	00813983          	ld	s3,8(sp)
    80005e94:	03010113          	addi	sp,sp,48
    80005e98:	00008067          	ret
    void *stack_space = nullptr;
    80005e9c:	00000513          	li	a0,0
    80005ea0:	fbdff06f          	j	80005e5c <_Z13thread_createPP7_threadPFvPvES2_+0x38>

0000000080005ea4 <_Z11thread_exitv>:

int thread_exit() {
    80005ea4:	ff010113          	addi	sp,sp,-16
    80005ea8:	00813423          	sd	s0,8(sp)
    80005eac:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(THREAD_EXIT));
    80005eb0:	01200793          	li	a5,18
    80005eb4:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005eb8:	00000073          	ecall

    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005ebc:	00050513          	mv	a0,a0
    return ret;
}
    80005ec0:	0005051b          	sext.w	a0,a0
    80005ec4:	00813403          	ld	s0,8(sp)
    80005ec8:	01010113          	addi	sp,sp,16
    80005ecc:	00008067          	ret

0000000080005ed0 <_Z15thread_dispatchv>:

void thread_dispatch() {
    80005ed0:	ff010113          	addi	sp,sp,-16
    80005ed4:	00813423          	sd	s0,8(sp)
    80005ed8:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(THREAD_DISPATCH));
    80005edc:	01300793          	li	a5,19
    80005ee0:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005ee4:	00000073          	ecall
}
    80005ee8:	00813403          	ld	s0,8(sp)
    80005eec:	01010113          	addi	sp,sp,16
    80005ef0:	00008067          	ret

0000000080005ef4 <_Z8sem_openPP4_semj>:

int sem_open(sem_t *handle, unsigned init) {
    80005ef4:	ff010113          	addi	sp,sp,-16
    80005ef8:	00813423          	sd	s0,8(sp)
    80005efc:	01010413          	addi	s0,sp,16
    asm volatile("mv a2, %[init]"::[init] "r"(init));
    80005f00:	00058613          	mv	a2,a1
    asm volatile("mv a1, %[handle]"::[handle] "r"(handle));
    80005f04:	00050593          	mv	a1,a0
    asm volatile("mv a0, %0"::"r"(SEM_OPEN));
    80005f08:	02100793          	li	a5,33
    80005f0c:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005f10:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005f14:	00050513          	mv	a0,a0
    return ret;
}
    80005f18:	0005051b          	sext.w	a0,a0
    80005f1c:	00813403          	ld	s0,8(sp)
    80005f20:	01010113          	addi	sp,sp,16
    80005f24:	00008067          	ret

0000000080005f28 <_Z9sem_closeP4_sem>:

int sem_close(sem_t handle) {
    80005f28:	ff010113          	addi	sp,sp,-16
    80005f2c:	00813423          	sd	s0,8(sp)
    80005f30:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    80005f34:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_CLOSE));
    80005f38:	02200793          	li	a5,34
    80005f3c:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005f40:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005f44:	00050513          	mv	a0,a0
    return ret;
}
    80005f48:	0005051b          	sext.w	a0,a0
    80005f4c:	00813403          	ld	s0,8(sp)
    80005f50:	01010113          	addi	sp,sp,16
    80005f54:	00008067          	ret

0000000080005f58 <_Z8sem_waitP4_sem>:

int sem_wait(sem_t handle) {
    80005f58:	ff010113          	addi	sp,sp,-16
    80005f5c:	00813423          	sd	s0,8(sp)
    80005f60:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    80005f64:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_WAIT));
    80005f68:	02300793          	li	a5,35
    80005f6c:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005f70:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005f74:	00050513          	mv	a0,a0
    return ret;
}
    80005f78:	0005051b          	sext.w	a0,a0
    80005f7c:	00813403          	ld	s0,8(sp)
    80005f80:	01010113          	addi	sp,sp,16
    80005f84:	00008067          	ret

0000000080005f88 <_Z10sem_signalP4_sem>:

int sem_signal(sem_t handle) {
    80005f88:	ff010113          	addi	sp,sp,-16
    80005f8c:	00813423          	sd	s0,8(sp)
    80005f90:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    80005f94:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_SIGNAL));
    80005f98:	02400793          	li	a5,36
    80005f9c:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005fa0:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80005fa4:	00050513          	mv	a0,a0
    return ret;
}
    80005fa8:	0005051b          	sext.w	a0,a0
    80005fac:	00813403          	ld	s0,8(sp)
    80005fb0:	01010113          	addi	sp,sp,16
    80005fb4:	00008067          	ret

0000000080005fb8 <_Z10time_sleepm>:

int time_sleep(time_t ms) {
    80005fb8:	ff010113          	addi	sp,sp,-16
    80005fbc:	00813423          	sd	s0,8(sp)
    80005fc0:	01010413          	addi	s0,sp,16
    return 0;
}
    80005fc4:	00000513          	li	a0,0
    80005fc8:	00813403          	ld	s0,8(sp)
    80005fcc:	01010113          	addi	sp,sp,16
    80005fd0:	00008067          	ret

0000000080005fd4 <_Z4getcv>:

char getc() {
    80005fd4:	ff010113          	addi	sp,sp,-16
    80005fd8:	00813423          	sd	s0,8(sp)
    80005fdc:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(GETC));
    80005fe0:	04100793          	li	a5,65
    80005fe4:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80005fe8:	00000073          	ecall
    char c;
    asm volatile("mv %[c], a0" : [c] "=r"(c));
    80005fec:	00050513          	mv	a0,a0
    return c;
}
    80005ff0:	0ff57513          	andi	a0,a0,255
    80005ff4:	00813403          	ld	s0,8(sp)
    80005ff8:	01010113          	addi	sp,sp,16
    80005ffc:	00008067          	ret

0000000080006000 <_Z4putcc>:

void putc(char c) {
    80006000:	ff010113          	addi	sp,sp,-16
    80006004:	00813423          	sd	s0,8(sp)
    80006008:	01010413          	addi	s0,sp,16
    asm volatile("mv a1, %[ch]" : : [ch] "r"(c));
    8000600c:	00050593          	mv	a1,a0
    asm volatile("mv a0, %0" :: "r"(PUTC));
    80006010:	04200793          	li	a5,66
    80006014:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80006018:	00000073          	ecall
}
    8000601c:	00813403          	ld	s0,8(sp)
    80006020:	01010113          	addi	sp,sp,16
    80006024:	00008067          	ret

0000000080006028 <_Z11getThreadIdv>:

int getThreadId(){
    80006028:	ff010113          	addi	sp,sp,-16
    8000602c:	00813423          	sd	s0,8(sp)
    80006030:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(GET_THREAD_ID));
    80006034:	01400793          	li	a5,20
    80006038:	00078513          	mv	a0,a5
    asm volatile("ecall");
    8000603c:	00000073          	ecall
    int id;
    asm volatile("mv %[id], a0" : [id] "=r"(id));
    80006040:	00050513          	mv	a0,a0
    return id;
}
    80006044:	0005051b          	sext.w	a0,a0
    80006048:	00813403          	ld	s0,8(sp)
    8000604c:	01010113          	addi	sp,sp,16
    80006050:	00008067          	ret

0000000080006054 <_Z4joinP7_thread>:

void join(thread_t thread){
    80006054:	ff010113          	addi	sp,sp,-16
    80006058:	00813423          	sd	s0,8(sp)
    8000605c:	01010413          	addi	s0,sp,16
    asm volatile("mv a1, %[thread]" : : [thread] "r"(thread));
    80006060:	00050593          	mv	a1,a0
    asm volatile("mv a0, %0" :: "r"(THREAD_JOIN));
    80006064:	01500793          	li	a5,21
    80006068:	00078513          	mv	a0,a5
    asm volatile("ecall");
    8000606c:	00000073          	ecall
    80006070:	00813403          	ld	s0,8(sp)
    80006074:	01010113          	addi	sp,sp,16
    80006078:	00008067          	ret

000000008000607c <_ZN6ThreadD1Ev>:

Thread::Thread(void (*body)(void*), void* arg): handle(nullptr), body(body), arg(arg) {}

Thread::Thread(): handle(nullptr), body(wrapper), arg(this) {}

Thread::~Thread() {}
    8000607c:	ff010113          	addi	sp,sp,-16
    80006080:	00813423          	sd	s0,8(sp)
    80006084:	01010413          	addi	s0,sp,16
    80006088:	00004797          	auipc	a5,0x4
    8000608c:	90078793          	addi	a5,a5,-1792 # 80009988 <_ZTV6Thread+0x10>
    80006090:	00f53023          	sd	a5,0(a0) # 1000 <_entry-0x7ffff000>
    80006094:	00813403          	ld	s0,8(sp)
    80006098:	01010113          	addi	sp,sp,16
    8000609c:	00008067          	ret

00000000800060a0 <_ZN6Thread7wrapperEPv>:

int Thread::start(){
    return thread_create(&handle, body, arg);
}

void Thread::wrapper(void* arg){
    800060a0:	ff010113          	addi	sp,sp,-16
    800060a4:	00113423          	sd	ra,8(sp)
    800060a8:	00813023          	sd	s0,0(sp)
    800060ac:	01010413          	addi	s0,sp,16
    Thread* thread = (Thread*)arg;
    thread->run();
    800060b0:	00053783          	ld	a5,0(a0)
    800060b4:	0007b783          	ld	a5,0(a5)
    800060b8:	000780e7          	jalr	a5
}
    800060bc:	00813083          	ld	ra,8(sp)
    800060c0:	00013403          	ld	s0,0(sp)
    800060c4:	01010113          	addi	sp,sp,16
    800060c8:	00008067          	ret

00000000800060cc <_ZN9SemaphoreD1Ev>:

Semaphore::Semaphore(int value){
    sem_open(&handle, value);
}

Semaphore::~Semaphore(){
    800060cc:	ff010113          	addi	sp,sp,-16
    800060d0:	00113423          	sd	ra,8(sp)
    800060d4:	00813023          	sd	s0,0(sp)
    800060d8:	01010413          	addi	s0,sp,16
    800060dc:	00004797          	auipc	a5,0x4
    800060e0:	8d478793          	addi	a5,a5,-1836 # 800099b0 <_ZTV9Semaphore+0x10>
    800060e4:	00f53023          	sd	a5,0(a0)
    sem_close(handle);
    800060e8:	00853503          	ld	a0,8(a0)
    800060ec:	00000097          	auipc	ra,0x0
    800060f0:	e3c080e7          	jalr	-452(ra) # 80005f28 <_Z9sem_closeP4_sem>
}
    800060f4:	00813083          	ld	ra,8(sp)
    800060f8:	00013403          	ld	s0,0(sp)
    800060fc:	01010113          	addi	sp,sp,16
    80006100:	00008067          	ret

0000000080006104 <_Znwm>:
{
    80006104:	ff010113          	addi	sp,sp,-16
    80006108:	00113423          	sd	ra,8(sp)
    8000610c:	00813023          	sd	s0,0(sp)
    80006110:	01010413          	addi	s0,sp,16
    return mem_alloc(size);
    80006114:	00000097          	auipc	ra,0x0
    80006118:	c44080e7          	jalr	-956(ra) # 80005d58 <_Z9mem_allocm>
}
    8000611c:	00813083          	ld	ra,8(sp)
    80006120:	00013403          	ld	s0,0(sp)
    80006124:	01010113          	addi	sp,sp,16
    80006128:	00008067          	ret

000000008000612c <_Znam>:
{
    8000612c:	ff010113          	addi	sp,sp,-16
    80006130:	00113423          	sd	ra,8(sp)
    80006134:	00813023          	sd	s0,0(sp)
    80006138:	01010413          	addi	s0,sp,16
    return mem_alloc(size);
    8000613c:	00000097          	auipc	ra,0x0
    80006140:	c1c080e7          	jalr	-996(ra) # 80005d58 <_Z9mem_allocm>
}
    80006144:	00813083          	ld	ra,8(sp)
    80006148:	00013403          	ld	s0,0(sp)
    8000614c:	01010113          	addi	sp,sp,16
    80006150:	00008067          	ret

0000000080006154 <_ZdlPv>:
{
    80006154:	ff010113          	addi	sp,sp,-16
    80006158:	00113423          	sd	ra,8(sp)
    8000615c:	00813023          	sd	s0,0(sp)
    80006160:	01010413          	addi	s0,sp,16
    mem_free(ptr);
    80006164:	00000097          	auipc	ra,0x0
    80006168:	c34080e7          	jalr	-972(ra) # 80005d98 <_Z8mem_freePv>
}
    8000616c:	00813083          	ld	ra,8(sp)
    80006170:	00013403          	ld	s0,0(sp)
    80006174:	01010113          	addi	sp,sp,16
    80006178:	00008067          	ret

000000008000617c <_ZN6ThreadD0Ev>:
Thread::~Thread() {}
    8000617c:	fe010113          	addi	sp,sp,-32
    80006180:	00113c23          	sd	ra,24(sp)
    80006184:	00813823          	sd	s0,16(sp)
    80006188:	00913423          	sd	s1,8(sp)
    8000618c:	02010413          	addi	s0,sp,32
    80006190:	00050493          	mv	s1,a0
    80006194:	00000097          	auipc	ra,0x0
    80006198:	ee8080e7          	jalr	-280(ra) # 8000607c <_ZN6ThreadD1Ev>
    8000619c:	00048513          	mv	a0,s1
    800061a0:	00000097          	auipc	ra,0x0
    800061a4:	fb4080e7          	jalr	-76(ra) # 80006154 <_ZdlPv>
    800061a8:	01813083          	ld	ra,24(sp)
    800061ac:	01013403          	ld	s0,16(sp)
    800061b0:	00813483          	ld	s1,8(sp)
    800061b4:	02010113          	addi	sp,sp,32
    800061b8:	00008067          	ret

00000000800061bc <_ZN9SemaphoreD0Ev>:
Semaphore::~Semaphore(){
    800061bc:	fe010113          	addi	sp,sp,-32
    800061c0:	00113c23          	sd	ra,24(sp)
    800061c4:	00813823          	sd	s0,16(sp)
    800061c8:	00913423          	sd	s1,8(sp)
    800061cc:	02010413          	addi	s0,sp,32
    800061d0:	00050493          	mv	s1,a0
}
    800061d4:	00000097          	auipc	ra,0x0
    800061d8:	ef8080e7          	jalr	-264(ra) # 800060cc <_ZN9SemaphoreD1Ev>
    800061dc:	00048513          	mv	a0,s1
    800061e0:	00000097          	auipc	ra,0x0
    800061e4:	f74080e7          	jalr	-140(ra) # 80006154 <_ZdlPv>
    800061e8:	01813083          	ld	ra,24(sp)
    800061ec:	01013403          	ld	s0,16(sp)
    800061f0:	00813483          	ld	s1,8(sp)
    800061f4:	02010113          	addi	sp,sp,32
    800061f8:	00008067          	ret

00000000800061fc <_ZdaPv>:
void operator delete[](void* ptr){
    800061fc:	ff010113          	addi	sp,sp,-16
    80006200:	00113423          	sd	ra,8(sp)
    80006204:	00813023          	sd	s0,0(sp)
    80006208:	01010413          	addi	s0,sp,16
    mem_free(ptr);
    8000620c:	00000097          	auipc	ra,0x0
    80006210:	b8c080e7          	jalr	-1140(ra) # 80005d98 <_Z8mem_freePv>
}
    80006214:	00813083          	ld	ra,8(sp)
    80006218:	00013403          	ld	s0,0(sp)
    8000621c:	01010113          	addi	sp,sp,16
    80006220:	00008067          	ret

0000000080006224 <_ZN6ThreadC1EPFvPvES0_>:
Thread::Thread(void (*body)(void*), void* arg): handle(nullptr), body(body), arg(arg) {}
    80006224:	ff010113          	addi	sp,sp,-16
    80006228:	00813423          	sd	s0,8(sp)
    8000622c:	01010413          	addi	s0,sp,16
    80006230:	00003797          	auipc	a5,0x3
    80006234:	75878793          	addi	a5,a5,1880 # 80009988 <_ZTV6Thread+0x10>
    80006238:	00f53023          	sd	a5,0(a0)
    8000623c:	00053423          	sd	zero,8(a0)
    80006240:	00b53823          	sd	a1,16(a0)
    80006244:	00c53c23          	sd	a2,24(a0)
    80006248:	00813403          	ld	s0,8(sp)
    8000624c:	01010113          	addi	sp,sp,16
    80006250:	00008067          	ret

0000000080006254 <_ZN6ThreadC1Ev>:
Thread::Thread(): handle(nullptr), body(wrapper), arg(this) {}
    80006254:	ff010113          	addi	sp,sp,-16
    80006258:	00813423          	sd	s0,8(sp)
    8000625c:	01010413          	addi	s0,sp,16
    80006260:	00003797          	auipc	a5,0x3
    80006264:	72878793          	addi	a5,a5,1832 # 80009988 <_ZTV6Thread+0x10>
    80006268:	00f53023          	sd	a5,0(a0)
    8000626c:	00053423          	sd	zero,8(a0)
    80006270:	00000797          	auipc	a5,0x0
    80006274:	e3078793          	addi	a5,a5,-464 # 800060a0 <_ZN6Thread7wrapperEPv>
    80006278:	00f53823          	sd	a5,16(a0)
    8000627c:	00a53c23          	sd	a0,24(a0)
    80006280:	00813403          	ld	s0,8(sp)
    80006284:	01010113          	addi	sp,sp,16
    80006288:	00008067          	ret

000000008000628c <_ZN6Thread5startEv>:
int Thread::start(){
    8000628c:	ff010113          	addi	sp,sp,-16
    80006290:	00113423          	sd	ra,8(sp)
    80006294:	00813023          	sd	s0,0(sp)
    80006298:	01010413          	addi	s0,sp,16
    return thread_create(&handle, body, arg);
    8000629c:	01853603          	ld	a2,24(a0)
    800062a0:	01053583          	ld	a1,16(a0)
    800062a4:	00850513          	addi	a0,a0,8
    800062a8:	00000097          	auipc	ra,0x0
    800062ac:	b7c080e7          	jalr	-1156(ra) # 80005e24 <_Z13thread_createPP7_threadPFvPvES2_>
}
    800062b0:	00813083          	ld	ra,8(sp)
    800062b4:	00013403          	ld	s0,0(sp)
    800062b8:	01010113          	addi	sp,sp,16
    800062bc:	00008067          	ret

00000000800062c0 <_ZN6Thread8dispatchEv>:
void Thread::dispatch(){
    800062c0:	ff010113          	addi	sp,sp,-16
    800062c4:	00113423          	sd	ra,8(sp)
    800062c8:	00813023          	sd	s0,0(sp)
    800062cc:	01010413          	addi	s0,sp,16
    thread_dispatch();
    800062d0:	00000097          	auipc	ra,0x0
    800062d4:	c00080e7          	jalr	-1024(ra) # 80005ed0 <_Z15thread_dispatchv>
}
    800062d8:	00813083          	ld	ra,8(sp)
    800062dc:	00013403          	ld	s0,0(sp)
    800062e0:	01010113          	addi	sp,sp,16
    800062e4:	00008067          	ret

00000000800062e8 <_ZN6Thread5sleepEm>:
int Thread::sleep(time_t time){
    800062e8:	ff010113          	addi	sp,sp,-16
    800062ec:	00813423          	sd	s0,8(sp)
    800062f0:	01010413          	addi	s0,sp,16
}
    800062f4:	00000513          	li	a0,0
    800062f8:	00813403          	ld	s0,8(sp)
    800062fc:	01010113          	addi	sp,sp,16
    80006300:	00008067          	ret

0000000080006304 <_ZN9SemaphoreC1Ei>:
Semaphore::Semaphore(int value){
    80006304:	ff010113          	addi	sp,sp,-16
    80006308:	00113423          	sd	ra,8(sp)
    8000630c:	00813023          	sd	s0,0(sp)
    80006310:	01010413          	addi	s0,sp,16
    80006314:	00003797          	auipc	a5,0x3
    80006318:	69c78793          	addi	a5,a5,1692 # 800099b0 <_ZTV9Semaphore+0x10>
    8000631c:	00f53023          	sd	a5,0(a0)
    sem_open(&handle, value);
    80006320:	00850513          	addi	a0,a0,8
    80006324:	00000097          	auipc	ra,0x0
    80006328:	bd0080e7          	jalr	-1072(ra) # 80005ef4 <_Z8sem_openPP4_semj>
}
    8000632c:	00813083          	ld	ra,8(sp)
    80006330:	00013403          	ld	s0,0(sp)
    80006334:	01010113          	addi	sp,sp,16
    80006338:	00008067          	ret

000000008000633c <_ZN9Semaphore4waitEv>:

int Semaphore::wait(){
    8000633c:	ff010113          	addi	sp,sp,-16
    80006340:	00113423          	sd	ra,8(sp)
    80006344:	00813023          	sd	s0,0(sp)
    80006348:	01010413          	addi	s0,sp,16
    return sem_wait(handle);
    8000634c:	00853503          	ld	a0,8(a0)
    80006350:	00000097          	auipc	ra,0x0
    80006354:	c08080e7          	jalr	-1016(ra) # 80005f58 <_Z8sem_waitP4_sem>
}
    80006358:	00813083          	ld	ra,8(sp)
    8000635c:	00013403          	ld	s0,0(sp)
    80006360:	01010113          	addi	sp,sp,16
    80006364:	00008067          	ret

0000000080006368 <_ZN9Semaphore6signalEv>:

int Semaphore::signal(){
    80006368:	ff010113          	addi	sp,sp,-16
    8000636c:	00113423          	sd	ra,8(sp)
    80006370:	00813023          	sd	s0,0(sp)
    80006374:	01010413          	addi	s0,sp,16
    return sem_signal(handle);
    80006378:	00853503          	ld	a0,8(a0)
    8000637c:	00000097          	auipc	ra,0x0
    80006380:	c0c080e7          	jalr	-1012(ra) # 80005f88 <_Z10sem_signalP4_sem>
}
    80006384:	00813083          	ld	ra,8(sp)
    80006388:	00013403          	ld	s0,0(sp)
    8000638c:	01010113          	addi	sp,sp,16
    80006390:	00008067          	ret

0000000080006394 <_ZN7Console4getcEv>:

char Console::getc() {
    80006394:	ff010113          	addi	sp,sp,-16
    80006398:	00113423          	sd	ra,8(sp)
    8000639c:	00813023          	sd	s0,0(sp)
    800063a0:	01010413          	addi	s0,sp,16
    return ::getc();  
    800063a4:	00000097          	auipc	ra,0x0
    800063a8:	c30080e7          	jalr	-976(ra) # 80005fd4 <_Z4getcv>
}
    800063ac:	00813083          	ld	ra,8(sp)
    800063b0:	00013403          	ld	s0,0(sp)
    800063b4:	01010113          	addi	sp,sp,16
    800063b8:	00008067          	ret

00000000800063bc <_ZN7Console4putcEc>:

void Console::putc(char c) {
    800063bc:	ff010113          	addi	sp,sp,-16
    800063c0:	00113423          	sd	ra,8(sp)
    800063c4:	00813023          	sd	s0,0(sp)
    800063c8:	01010413          	addi	s0,sp,16
    ::putc(c);        
    800063cc:	00000097          	auipc	ra,0x0
    800063d0:	c34080e7          	jalr	-972(ra) # 80006000 <_Z4putcc>
}
    800063d4:	00813083          	ld	ra,8(sp)
    800063d8:	00013403          	ld	s0,0(sp)
    800063dc:	01010113          	addi	sp,sp,16
    800063e0:	00008067          	ret

00000000800063e4 <_ZN6Thread11getThreadIdEv>:

int Thread::getThreadId(){
    800063e4:	ff010113          	addi	sp,sp,-16
    800063e8:	00113423          	sd	ra,8(sp)
    800063ec:	00813023          	sd	s0,0(sp)
    800063f0:	01010413          	addi	s0,sp,16
    return ::getThreadId();
    800063f4:	00000097          	auipc	ra,0x0
    800063f8:	c34080e7          	jalr	-972(ra) # 80006028 <_Z11getThreadIdv>
}
    800063fc:	00813083          	ld	ra,8(sp)
    80006400:	00013403          	ld	s0,0(sp)
    80006404:	01010113          	addi	sp,sp,16
    80006408:	00008067          	ret

000000008000640c <_ZN6Thread4joinEv>:
void Thread::join(){
    8000640c:	ff010113          	addi	sp,sp,-16
    80006410:	00113423          	sd	ra,8(sp)
    80006414:	00813023          	sd	s0,0(sp)
    80006418:	01010413          	addi	s0,sp,16
    ::join(handle);
    8000641c:	00853503          	ld	a0,8(a0)
    80006420:	00000097          	auipc	ra,0x0
    80006424:	c34080e7          	jalr	-972(ra) # 80006054 <_Z4joinP7_thread>
    80006428:	00813083          	ld	ra,8(sp)
    8000642c:	00013403          	ld	s0,0(sp)
    80006430:	01010113          	addi	sp,sp,16
    80006434:	00008067          	ret

0000000080006438 <_ZN6Thread3runEv>:
        thread_t handle;
        void (*body)(void*);
        void* arg;
    protected:
        Thread();
        virtual void run(){};
    80006438:	ff010113          	addi	sp,sp,-16
    8000643c:	00813423          	sd	s0,8(sp)
    80006440:	01010413          	addi	s0,sp,16
    80006444:	00813403          	ld	s0,8(sp)
    80006448:	01010113          	addi	sp,sp,16
    8000644c:	00008067          	ret

0000000080006450 <_ZN3TCB13threadWrapperEv>:

    TCB::contextSwitch(&old->context, &running->context);
}

void TCB::threadWrapper()
{
    80006450:	ff010113          	addi	sp,sp,-16
    80006454:	00113423          	sd	ra,8(sp)
    80006458:	00813023          	sd	s0,0(sp)
    8000645c:	01010413          	addi	s0,sp,16
    Riscv::popSppSpie();
    80006460:	fffff097          	auipc	ra,0xfffff
    80006464:	190080e7          	jalr	400(ra) # 800055f0 <_ZN5Riscv10popSppSpieEv>
    running->body(running->arg);
    80006468:	00005797          	auipc	a5,0x5
    8000646c:	7a87b783          	ld	a5,1960(a5) # 8000bc10 <_ZN3TCB7runningE>
    80006470:	0007b703          	ld	a4,0(a5)
    80006474:	0087b503          	ld	a0,8(a5)
    80006478:	000700e7          	jalr	a4
    thread_exit();
    8000647c:	00000097          	auipc	ra,0x0
    80006480:	a28080e7          	jalr	-1496(ra) # 80005ea4 <_Z11thread_exitv>
}
    80006484:	00813083          	ld	ra,8(sp)
    80006488:	00013403          	ld	s0,0(sp)
    8000648c:	01010113          	addi	sp,sp,16
    80006490:	00008067          	ret

0000000080006494 <_ZN3TCBC1EPFvPvES0_Pm>:
            id(identifikator++)
    80006494:	00b53023          	sd	a1,0(a0)
    80006498:	00c53423          	sd	a2,8(a0)
            stack(body != nullptr ? stack : nullptr),
    8000649c:	08058263          	beqz	a1,80006520 <_ZN3TCBC1EPFvPvES0_Pm+0x8c>
    800064a0:	00068793          	mv	a5,a3
            id(identifikator++)
    800064a4:	00f53823          	sd	a5,16(a0)
    800064a8:	00000797          	auipc	a5,0x0
    800064ac:	fa878793          	addi	a5,a5,-88 # 80006450 <_ZN3TCB13threadWrapperEv>
    800064b0:	00f53c23          	sd	a5,24(a0)
                stack != nullptr ? (uint64)((char*)stack + DEFAULT_STACK_SIZE) : 0
    800064b4:	06068a63          	beqz	a3,80006528 <_ZN3TCBC1EPFvPvES0_Pm+0x94>
    800064b8:	000017b7          	lui	a5,0x1
    800064bc:	00f686b3          	add	a3,a3,a5
            id(identifikator++)
    800064c0:	02d53023          	sd	a3,32(a0)
    800064c4:	00200793          	li	a5,2
    800064c8:	02f53423          	sd	a5,40(a0)
    800064cc:	02050823          	sb	zero,48(a0)
    800064d0:	020508a3          	sb	zero,49(a0)
    800064d4:	00005717          	auipc	a4,0x5
    800064d8:	72c70713          	addi	a4,a4,1836 # 8000bc00 <_ZN3TCB13identifikatorE>
    800064dc:	00072783          	lw	a5,0(a4)
    800064e0:	0017869b          	addiw	a3,a5,1
    800064e4:	00d72023          	sw	a3,0(a4)
    800064e8:	02f52a23          	sw	a5,52(a0)
    List():head(0),tail(0){};
    800064ec:	02053c23          	sd	zero,56(a0)
    800064f0:	04053023          	sd	zero,64(a0)
        if (body != nullptr) { Scheduler::put(this); }
    800064f4:	02058e63          	beqz	a1,80006530 <_ZN3TCBC1EPFvPvES0_Pm+0x9c>
TCB::TCB(Body body, void* arg, uint64 *stack) :
    800064f8:	ff010113          	addi	sp,sp,-16
    800064fc:	00113423          	sd	ra,8(sp)
    80006500:	00813023          	sd	s0,0(sp)
    80006504:	01010413          	addi	s0,sp,16
        if (body != nullptr) { Scheduler::put(this); }
    80006508:	fffff097          	auipc	ra,0xfffff
    8000650c:	4f0080e7          	jalr	1264(ra) # 800059f8 <_ZN9Scheduler3putEP3TCB>
    }
    80006510:	00813083          	ld	ra,8(sp)
    80006514:	00013403          	ld	s0,0(sp)
    80006518:	01010113          	addi	sp,sp,16
    8000651c:	00008067          	ret
            stack(body != nullptr ? stack : nullptr),
    80006520:	00000793          	li	a5,0
    80006524:	f81ff06f          	j	800064a4 <_ZN3TCBC1EPFvPvES0_Pm+0x10>
                stack != nullptr ? (uint64)((char*)stack + DEFAULT_STACK_SIZE) : 0
    80006528:	00000693          	li	a3,0
    8000652c:	f95ff06f          	j	800064c0 <_ZN3TCBC1EPFvPvES0_Pm+0x2c>
    80006530:	00008067          	ret

0000000080006534 <_ZN3TCB12createThreadEPFvPvES0_Pm>:
{
    80006534:	fd010113          	addi	sp,sp,-48
    80006538:	02113423          	sd	ra,40(sp)
    8000653c:	02813023          	sd	s0,32(sp)
    80006540:	00913c23          	sd	s1,24(sp)
    80006544:	01213823          	sd	s2,16(sp)
    80006548:	01313423          	sd	s3,8(sp)
    8000654c:	01413023          	sd	s4,0(sp)
    80006550:	03010413          	addi	s0,sp,48
    80006554:	00050913          	mv	s2,a0
    80006558:	00058993          	mv	s3,a1
    8000655c:	00060a13          	mv	s4,a2
    return new TCB(body, arg, stack);
    80006560:	04800513          	li	a0,72
    80006564:	00000097          	auipc	ra,0x0
    80006568:	ba0080e7          	jalr	-1120(ra) # 80006104 <_Znwm>
    8000656c:	00050493          	mv	s1,a0
    80006570:	000a0693          	mv	a3,s4
    80006574:	00098613          	mv	a2,s3
    80006578:	00090593          	mv	a1,s2
    8000657c:	00000097          	auipc	ra,0x0
    80006580:	f18080e7          	jalr	-232(ra) # 80006494 <_ZN3TCBC1EPFvPvES0_Pm>
    80006584:	0200006f          	j	800065a4 <_ZN3TCB12createThreadEPFvPvES0_Pm+0x70>
    80006588:	00050913          	mv	s2,a0
    8000658c:	00048513          	mv	a0,s1
    80006590:	00000097          	auipc	ra,0x0
    80006594:	bc4080e7          	jalr	-1084(ra) # 80006154 <_ZdlPv>
    80006598:	00090513          	mv	a0,s2
    8000659c:	00006097          	auipc	ra,0x6
    800065a0:	79c080e7          	jalr	1948(ra) # 8000cd38 <_Unwind_Resume>
}
    800065a4:	00048513          	mv	a0,s1
    800065a8:	02813083          	ld	ra,40(sp)
    800065ac:	02013403          	ld	s0,32(sp)
    800065b0:	01813483          	ld	s1,24(sp)
    800065b4:	01013903          	ld	s2,16(sp)
    800065b8:	00813983          	ld	s3,8(sp)
    800065bc:	00013a03          	ld	s4,0(sp)
    800065c0:	03010113          	addi	sp,sp,48
    800065c4:	00008067          	ret

00000000800065c8 <_ZN3TCB8dispatchEv>:
{
    800065c8:	fe010113          	addi	sp,sp,-32
    800065cc:	00113c23          	sd	ra,24(sp)
    800065d0:	00813823          	sd	s0,16(sp)
    800065d4:	00913423          	sd	s1,8(sp)
    800065d8:	02010413          	addi	s0,sp,32
    TCB *old = running;
    800065dc:	00005497          	auipc	s1,0x5
    800065e0:	6344b483          	ld	s1,1588(s1) # 8000bc10 <_ZN3TCB7runningE>
    bool isFinished() const { return finished; }
    800065e4:	0304c783          	lbu	a5,48(s1)
    if (!old->isFinished() && !old->isBlocked()) { Scheduler::put(old); }
    800065e8:	00079663          	bnez	a5,800065f4 <_ZN3TCB8dispatchEv+0x2c>
    bool isBlocked() const { return blocked; }
    800065ec:	0314c783          	lbu	a5,49(s1)
    800065f0:	02078c63          	beqz	a5,80006628 <_ZN3TCB8dispatchEv+0x60>
    running = Scheduler::get();
    800065f4:	fffff097          	auipc	ra,0xfffff
    800065f8:	39c080e7          	jalr	924(ra) # 80005990 <_ZN9Scheduler3getEv>
    800065fc:	00005797          	auipc	a5,0x5
    80006600:	60a7ba23          	sd	a0,1556(a5) # 8000bc10 <_ZN3TCB7runningE>
    TCB::contextSwitch(&old->context, &running->context);
    80006604:	01850593          	addi	a1,a0,24
    80006608:	01848513          	addi	a0,s1,24
    8000660c:	ffffb097          	auipc	ra,0xffffb
    80006610:	9f4080e7          	jalr	-1548(ra) # 80001000 <_ZN3TCB13contextSwitchEPNS_7ContextES1_>
}
    80006614:	01813083          	ld	ra,24(sp)
    80006618:	01013403          	ld	s0,16(sp)
    8000661c:	00813483          	ld	s1,8(sp)
    80006620:	02010113          	addi	sp,sp,32
    80006624:	00008067          	ret
    if (!old->isFinished() && !old->isBlocked()) { Scheduler::put(old); }
    80006628:	00048513          	mv	a0,s1
    8000662c:	fffff097          	auipc	ra,0xfffff
    80006630:	3cc080e7          	jalr	972(ra) # 800059f8 <_ZN9Scheduler3putEP3TCB>
    80006634:	fc1ff06f          	j	800065f4 <_ZN3TCB8dispatchEv+0x2c>

0000000080006638 <_ZN3TCB4exitEv>:

void TCB::exit()
{
    80006638:	fe010113          	addi	sp,sp,-32
    8000663c:	00113c23          	sd	ra,24(sp)
    80006640:	00813823          	sd	s0,16(sp)
    80006644:	00913423          	sd	s1,8(sp)
    80006648:	02010413          	addi	s0,sp,32
    8000664c:	0200006f          	j	8000666c <_ZN3TCB4exitEv+0x34>
            T* ret=elem->data;
    80006650:	00053483          	ld	s1,0(a0)
            delete elem;
    80006654:	00000097          	auipc	ra,0x0
    80006658:	b00080e7          	jalr	-1280(ra) # 80006154 <_ZdlPv>
    void setBlocked(bool value) { blocked = value; }
    8000665c:	020488a3          	sb	zero,49(s1)
    while(running->waitingForMe.peekFirst()){
        TCB* t=running->waitingForMe.removeFirst();
        t->setBlocked(false);
        Scheduler::put(t);
    80006660:	00048513          	mv	a0,s1
    80006664:	fffff097          	auipc	ra,0xfffff
    80006668:	394080e7          	jalr	916(ra) # 800059f8 <_ZN9Scheduler3putEP3TCB>
    while(running->waitingForMe.peekFirst()){
    8000666c:	00005797          	auipc	a5,0x5
    80006670:	5a47b783          	ld	a5,1444(a5) # 8000bc10 <_ZN3TCB7runningE>
        return ret;
    }


    T* peekFirst(){
        if(!head){
    80006674:	0387b703          	ld	a4,56(a5)
    80006678:	02070863          	beqz	a4,800066a8 <_ZN3TCB4exitEv+0x70>
            return 0;
        }
        return head->data;
    8000667c:	00073703          	ld	a4,0(a4)
    80006680:	02070463          	beqz	a4,800066a8 <_ZN3TCB4exitEv+0x70>
        if(!head){
    80006684:	0387b503          	ld	a0,56(a5)
    80006688:	00050c63          	beqz	a0,800066a0 <_ZN3TCB4exitEv+0x68>
            head=head->next;
    8000668c:	00853703          	ld	a4,8(a0)
    80006690:	02e7bc23          	sd	a4,56(a5)
            if(!head){
    80006694:	fa071ee3          	bnez	a4,80006650 <_ZN3TCB4exitEv+0x18>
                tail=0;
    80006698:	0407b023          	sd	zero,64(a5)
    8000669c:	fb5ff06f          	j	80006650 <_ZN3TCB4exitEv+0x18>
            return 0;
    800066a0:	00050493          	mv	s1,a0
    800066a4:	fb9ff06f          	j	8000665c <_ZN3TCB4exitEv+0x24>
    void setFinished(bool value) { finished = value; }
    800066a8:	00100713          	li	a4,1
    800066ac:	02e78823          	sb	a4,48(a5)
    }
    running->setFinished(true);
    dispatch();
    800066b0:	00000097          	auipc	ra,0x0
    800066b4:	f18080e7          	jalr	-232(ra) # 800065c8 <_ZN3TCB8dispatchEv>
}
    800066b8:	01813083          	ld	ra,24(sp)
    800066bc:	01013403          	ld	s0,16(sp)
    800066c0:	00813483          	ld	s1,8(sp)
    800066c4:	02010113          	addi	sp,sp,32
    800066c8:	00008067          	ret

00000000800066cc <_ZN3TCB4joinEPS_>:

void TCB::join(TCB *t){
    800066cc:	fd010113          	addi	sp,sp,-48
    800066d0:	02113423          	sd	ra,40(sp)
    800066d4:	02813023          	sd	s0,32(sp)
    800066d8:	00913c23          	sd	s1,24(sp)
    800066dc:	01213823          	sd	s2,16(sp)
    800066e0:	01313423          	sd	s3,8(sp)
    800066e4:	03010413          	addi	s0,sp,48
    800066e8:	00050493          	mv	s1,a0
    running->setBlocked(true);
    800066ec:	00005997          	auipc	s3,0x5
    800066f0:	5249b983          	ld	s3,1316(s3) # 8000bc10 <_ZN3TCB7runningE>
    void setBlocked(bool value) { blocked = value; }
    800066f4:	00100793          	li	a5,1
    800066f8:	02f988a3          	sb	a5,49(s3)
    t->waitingForMe.addLast(running);
    800066fc:	03850913          	addi	s2,a0,56
        Elem *elem=new Elem(data,0);
    80006700:	01000513          	li	a0,16
    80006704:	00000097          	auipc	ra,0x0
    80006708:	a00080e7          	jalr	-1536(ra) # 80006104 <_Znwm>
        Elem(T* data,Elem *next):data(data),next(next){};
    8000670c:	01353023          	sd	s3,0(a0)
    80006710:	00053423          	sd	zero,8(a0)
        if(tail){
    80006714:	00893783          	ld	a5,8(s2)
    80006718:	02078863          	beqz	a5,80006748 <_ZN3TCB4joinEPS_+0x7c>
            tail->next=elem;
    8000671c:	00a7b423          	sd	a0,8(a5)
            tail=elem;
    80006720:	00a93423          	sd	a0,8(s2)
    dispatch();
    80006724:	00000097          	auipc	ra,0x0
    80006728:	ea4080e7          	jalr	-348(ra) # 800065c8 <_ZN3TCB8dispatchEv>
    8000672c:	02813083          	ld	ra,40(sp)
    80006730:	02013403          	ld	s0,32(sp)
    80006734:	01813483          	ld	s1,24(sp)
    80006738:	01013903          	ld	s2,16(sp)
    8000673c:	00813983          	ld	s3,8(sp)
    80006740:	03010113          	addi	sp,sp,48
    80006744:	00008067          	ret
            head=tail=elem;
    80006748:	00a93423          	sd	a0,8(s2)
    8000674c:	02a4bc23          	sd	a0,56(s1)
    80006750:	fd5ff06f          	j	80006724 <_ZN3TCB4joinEPS_+0x58>

0000000080006754 <start>:
    80006754:	ff010113          	addi	sp,sp,-16
    80006758:	00813423          	sd	s0,8(sp)
    8000675c:	01010413          	addi	s0,sp,16
    80006760:	300027f3          	csrr	a5,mstatus
    80006764:	ffffe737          	lui	a4,0xffffe
    80006768:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff192f>
    8000676c:	00e7f7b3          	and	a5,a5,a4
    80006770:	00001737          	lui	a4,0x1
    80006774:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80006778:	00e7e7b3          	or	a5,a5,a4
    8000677c:	30079073          	csrw	mstatus,a5
    80006780:	00000797          	auipc	a5,0x0
    80006784:	16078793          	addi	a5,a5,352 # 800068e0 <system_main>
    80006788:	34179073          	csrw	mepc,a5
    8000678c:	00000793          	li	a5,0
    80006790:	18079073          	csrw	satp,a5
    80006794:	000107b7          	lui	a5,0x10
    80006798:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    8000679c:	30279073          	csrw	medeleg,a5
    800067a0:	30379073          	csrw	mideleg,a5
    800067a4:	104027f3          	csrr	a5,sie
    800067a8:	2227e793          	ori	a5,a5,546
    800067ac:	10479073          	csrw	sie,a5
    800067b0:	fff00793          	li	a5,-1
    800067b4:	00a7d793          	srli	a5,a5,0xa
    800067b8:	3b079073          	csrw	pmpaddr0,a5
    800067bc:	00f00793          	li	a5,15
    800067c0:	3a079073          	csrw	pmpcfg0,a5
    800067c4:	f14027f3          	csrr	a5,mhartid
    800067c8:	0200c737          	lui	a4,0x200c
    800067cc:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    800067d0:	0007869b          	sext.w	a3,a5
    800067d4:	00269713          	slli	a4,a3,0x2
    800067d8:	000f4637          	lui	a2,0xf4
    800067dc:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    800067e0:	00d70733          	add	a4,a4,a3
    800067e4:	0037979b          	slliw	a5,a5,0x3
    800067e8:	020046b7          	lui	a3,0x2004
    800067ec:	00d787b3          	add	a5,a5,a3
    800067f0:	00c585b3          	add	a1,a1,a2
    800067f4:	00371693          	slli	a3,a4,0x3
    800067f8:	00005717          	auipc	a4,0x5
    800067fc:	47870713          	addi	a4,a4,1144 # 8000bc70 <timer_scratch>
    80006800:	00b7b023          	sd	a1,0(a5)
    80006804:	00d70733          	add	a4,a4,a3
    80006808:	00f73c23          	sd	a5,24(a4)
    8000680c:	02c73023          	sd	a2,32(a4)
    80006810:	34071073          	csrw	mscratch,a4
    80006814:	00000797          	auipc	a5,0x0
    80006818:	6ec78793          	addi	a5,a5,1772 # 80006f00 <timervec>
    8000681c:	30579073          	csrw	mtvec,a5
    80006820:	300027f3          	csrr	a5,mstatus
    80006824:	0087e793          	ori	a5,a5,8
    80006828:	30079073          	csrw	mstatus,a5
    8000682c:	304027f3          	csrr	a5,mie
    80006830:	0807e793          	ori	a5,a5,128
    80006834:	30479073          	csrw	mie,a5
    80006838:	f14027f3          	csrr	a5,mhartid
    8000683c:	0007879b          	sext.w	a5,a5
    80006840:	00078213          	mv	tp,a5
    80006844:	30200073          	mret
    80006848:	00813403          	ld	s0,8(sp)
    8000684c:	01010113          	addi	sp,sp,16
    80006850:	00008067          	ret

0000000080006854 <timerinit>:
    80006854:	ff010113          	addi	sp,sp,-16
    80006858:	00813423          	sd	s0,8(sp)
    8000685c:	01010413          	addi	s0,sp,16
    80006860:	f14027f3          	csrr	a5,mhartid
    80006864:	0200c737          	lui	a4,0x200c
    80006868:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    8000686c:	0007869b          	sext.w	a3,a5
    80006870:	00269713          	slli	a4,a3,0x2
    80006874:	000f4637          	lui	a2,0xf4
    80006878:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    8000687c:	00d70733          	add	a4,a4,a3
    80006880:	0037979b          	slliw	a5,a5,0x3
    80006884:	020046b7          	lui	a3,0x2004
    80006888:	00d787b3          	add	a5,a5,a3
    8000688c:	00c585b3          	add	a1,a1,a2
    80006890:	00371693          	slli	a3,a4,0x3
    80006894:	00005717          	auipc	a4,0x5
    80006898:	3dc70713          	addi	a4,a4,988 # 8000bc70 <timer_scratch>
    8000689c:	00b7b023          	sd	a1,0(a5)
    800068a0:	00d70733          	add	a4,a4,a3
    800068a4:	00f73c23          	sd	a5,24(a4)
    800068a8:	02c73023          	sd	a2,32(a4)
    800068ac:	34071073          	csrw	mscratch,a4
    800068b0:	00000797          	auipc	a5,0x0
    800068b4:	65078793          	addi	a5,a5,1616 # 80006f00 <timervec>
    800068b8:	30579073          	csrw	mtvec,a5
    800068bc:	300027f3          	csrr	a5,mstatus
    800068c0:	0087e793          	ori	a5,a5,8
    800068c4:	30079073          	csrw	mstatus,a5
    800068c8:	304027f3          	csrr	a5,mie
    800068cc:	0807e793          	ori	a5,a5,128
    800068d0:	30479073          	csrw	mie,a5
    800068d4:	00813403          	ld	s0,8(sp)
    800068d8:	01010113          	addi	sp,sp,16
    800068dc:	00008067          	ret

00000000800068e0 <system_main>:
    800068e0:	fe010113          	addi	sp,sp,-32
    800068e4:	00813823          	sd	s0,16(sp)
    800068e8:	00913423          	sd	s1,8(sp)
    800068ec:	00113c23          	sd	ra,24(sp)
    800068f0:	02010413          	addi	s0,sp,32
    800068f4:	00000097          	auipc	ra,0x0
    800068f8:	0c4080e7          	jalr	196(ra) # 800069b8 <cpuid>
    800068fc:	00005497          	auipc	s1,0x5
    80006900:	31c48493          	addi	s1,s1,796 # 8000bc18 <started>
    80006904:	02050263          	beqz	a0,80006928 <system_main+0x48>
    80006908:	0004a783          	lw	a5,0(s1)
    8000690c:	0007879b          	sext.w	a5,a5
    80006910:	fe078ce3          	beqz	a5,80006908 <system_main+0x28>
    80006914:	0ff0000f          	fence
    80006918:	00003517          	auipc	a0,0x3
    8000691c:	0d850513          	addi	a0,a0,216 # 800099f0 <_ZTV9Semaphore+0x50>
    80006920:	00001097          	auipc	ra,0x1
    80006924:	a7c080e7          	jalr	-1412(ra) # 8000739c <panic>
    80006928:	00001097          	auipc	ra,0x1
    8000692c:	9d0080e7          	jalr	-1584(ra) # 800072f8 <consoleinit>
    80006930:	00001097          	auipc	ra,0x1
    80006934:	15c080e7          	jalr	348(ra) # 80007a8c <printfinit>
    80006938:	00003517          	auipc	a0,0x3
    8000693c:	db050513          	addi	a0,a0,-592 # 800096e8 <_ZTV7WorkerD+0x168>
    80006940:	00001097          	auipc	ra,0x1
    80006944:	ab8080e7          	jalr	-1352(ra) # 800073f8 <__printf>
    80006948:	00003517          	auipc	a0,0x3
    8000694c:	07850513          	addi	a0,a0,120 # 800099c0 <_ZTV9Semaphore+0x20>
    80006950:	00001097          	auipc	ra,0x1
    80006954:	aa8080e7          	jalr	-1368(ra) # 800073f8 <__printf>
    80006958:	00003517          	auipc	a0,0x3
    8000695c:	d9050513          	addi	a0,a0,-624 # 800096e8 <_ZTV7WorkerD+0x168>
    80006960:	00001097          	auipc	ra,0x1
    80006964:	a98080e7          	jalr	-1384(ra) # 800073f8 <__printf>
    80006968:	00001097          	auipc	ra,0x1
    8000696c:	4b0080e7          	jalr	1200(ra) # 80007e18 <kinit>
    80006970:	00000097          	auipc	ra,0x0
    80006974:	148080e7          	jalr	328(ra) # 80006ab8 <trapinit>
    80006978:	00000097          	auipc	ra,0x0
    8000697c:	16c080e7          	jalr	364(ra) # 80006ae4 <trapinithart>
    80006980:	00000097          	auipc	ra,0x0
    80006984:	5c0080e7          	jalr	1472(ra) # 80006f40 <plicinit>
    80006988:	00000097          	auipc	ra,0x0
    8000698c:	5e0080e7          	jalr	1504(ra) # 80006f68 <plicinithart>
    80006990:	00000097          	auipc	ra,0x0
    80006994:	078080e7          	jalr	120(ra) # 80006a08 <userinit>
    80006998:	0ff0000f          	fence
    8000699c:	00100793          	li	a5,1
    800069a0:	00003517          	auipc	a0,0x3
    800069a4:	03850513          	addi	a0,a0,56 # 800099d8 <_ZTV9Semaphore+0x38>
    800069a8:	00f4a023          	sw	a5,0(s1)
    800069ac:	00001097          	auipc	ra,0x1
    800069b0:	a4c080e7          	jalr	-1460(ra) # 800073f8 <__printf>
    800069b4:	0000006f          	j	800069b4 <system_main+0xd4>

00000000800069b8 <cpuid>:
    800069b8:	ff010113          	addi	sp,sp,-16
    800069bc:	00813423          	sd	s0,8(sp)
    800069c0:	01010413          	addi	s0,sp,16
    800069c4:	00020513          	mv	a0,tp
    800069c8:	00813403          	ld	s0,8(sp)
    800069cc:	0005051b          	sext.w	a0,a0
    800069d0:	01010113          	addi	sp,sp,16
    800069d4:	00008067          	ret

00000000800069d8 <mycpu>:
    800069d8:	ff010113          	addi	sp,sp,-16
    800069dc:	00813423          	sd	s0,8(sp)
    800069e0:	01010413          	addi	s0,sp,16
    800069e4:	00020793          	mv	a5,tp
    800069e8:	00813403          	ld	s0,8(sp)
    800069ec:	0007879b          	sext.w	a5,a5
    800069f0:	00779793          	slli	a5,a5,0x7
    800069f4:	00006517          	auipc	a0,0x6
    800069f8:	2ac50513          	addi	a0,a0,684 # 8000cca0 <cpus>
    800069fc:	00f50533          	add	a0,a0,a5
    80006a00:	01010113          	addi	sp,sp,16
    80006a04:	00008067          	ret

0000000080006a08 <userinit>:
    80006a08:	ff010113          	addi	sp,sp,-16
    80006a0c:	00813423          	sd	s0,8(sp)
    80006a10:	01010413          	addi	s0,sp,16
    80006a14:	00813403          	ld	s0,8(sp)
    80006a18:	01010113          	addi	sp,sp,16
    80006a1c:	ffffe317          	auipc	t1,0xffffe
    80006a20:	6cc30067          	jr	1740(t1) # 800050e8 <main>

0000000080006a24 <either_copyout>:
    80006a24:	ff010113          	addi	sp,sp,-16
    80006a28:	00813023          	sd	s0,0(sp)
    80006a2c:	00113423          	sd	ra,8(sp)
    80006a30:	01010413          	addi	s0,sp,16
    80006a34:	02051663          	bnez	a0,80006a60 <either_copyout+0x3c>
    80006a38:	00058513          	mv	a0,a1
    80006a3c:	00060593          	mv	a1,a2
    80006a40:	0006861b          	sext.w	a2,a3
    80006a44:	00002097          	auipc	ra,0x2
    80006a48:	c60080e7          	jalr	-928(ra) # 800086a4 <__memmove>
    80006a4c:	00813083          	ld	ra,8(sp)
    80006a50:	00013403          	ld	s0,0(sp)
    80006a54:	00000513          	li	a0,0
    80006a58:	01010113          	addi	sp,sp,16
    80006a5c:	00008067          	ret
    80006a60:	00003517          	auipc	a0,0x3
    80006a64:	fb850513          	addi	a0,a0,-72 # 80009a18 <_ZTV9Semaphore+0x78>
    80006a68:	00001097          	auipc	ra,0x1
    80006a6c:	934080e7          	jalr	-1740(ra) # 8000739c <panic>

0000000080006a70 <either_copyin>:
    80006a70:	ff010113          	addi	sp,sp,-16
    80006a74:	00813023          	sd	s0,0(sp)
    80006a78:	00113423          	sd	ra,8(sp)
    80006a7c:	01010413          	addi	s0,sp,16
    80006a80:	02059463          	bnez	a1,80006aa8 <either_copyin+0x38>
    80006a84:	00060593          	mv	a1,a2
    80006a88:	0006861b          	sext.w	a2,a3
    80006a8c:	00002097          	auipc	ra,0x2
    80006a90:	c18080e7          	jalr	-1000(ra) # 800086a4 <__memmove>
    80006a94:	00813083          	ld	ra,8(sp)
    80006a98:	00013403          	ld	s0,0(sp)
    80006a9c:	00000513          	li	a0,0
    80006aa0:	01010113          	addi	sp,sp,16
    80006aa4:	00008067          	ret
    80006aa8:	00003517          	auipc	a0,0x3
    80006aac:	f9850513          	addi	a0,a0,-104 # 80009a40 <_ZTV9Semaphore+0xa0>
    80006ab0:	00001097          	auipc	ra,0x1
    80006ab4:	8ec080e7          	jalr	-1812(ra) # 8000739c <panic>

0000000080006ab8 <trapinit>:
    80006ab8:	ff010113          	addi	sp,sp,-16
    80006abc:	00813423          	sd	s0,8(sp)
    80006ac0:	01010413          	addi	s0,sp,16
    80006ac4:	00813403          	ld	s0,8(sp)
    80006ac8:	00003597          	auipc	a1,0x3
    80006acc:	fa058593          	addi	a1,a1,-96 # 80009a68 <_ZTV9Semaphore+0xc8>
    80006ad0:	00006517          	auipc	a0,0x6
    80006ad4:	25050513          	addi	a0,a0,592 # 8000cd20 <tickslock>
    80006ad8:	01010113          	addi	sp,sp,16
    80006adc:	00001317          	auipc	t1,0x1
    80006ae0:	5cc30067          	jr	1484(t1) # 800080a8 <initlock>

0000000080006ae4 <trapinithart>:
    80006ae4:	ff010113          	addi	sp,sp,-16
    80006ae8:	00813423          	sd	s0,8(sp)
    80006aec:	01010413          	addi	s0,sp,16
    80006af0:	00000797          	auipc	a5,0x0
    80006af4:	30078793          	addi	a5,a5,768 # 80006df0 <kernelvec>
    80006af8:	10579073          	csrw	stvec,a5
    80006afc:	00813403          	ld	s0,8(sp)
    80006b00:	01010113          	addi	sp,sp,16
    80006b04:	00008067          	ret

0000000080006b08 <usertrap>:
    80006b08:	ff010113          	addi	sp,sp,-16
    80006b0c:	00813423          	sd	s0,8(sp)
    80006b10:	01010413          	addi	s0,sp,16
    80006b14:	00813403          	ld	s0,8(sp)
    80006b18:	01010113          	addi	sp,sp,16
    80006b1c:	00008067          	ret

0000000080006b20 <usertrapret>:
    80006b20:	ff010113          	addi	sp,sp,-16
    80006b24:	00813423          	sd	s0,8(sp)
    80006b28:	01010413          	addi	s0,sp,16
    80006b2c:	00813403          	ld	s0,8(sp)
    80006b30:	01010113          	addi	sp,sp,16
    80006b34:	00008067          	ret

0000000080006b38 <kerneltrap>:
    80006b38:	fe010113          	addi	sp,sp,-32
    80006b3c:	00813823          	sd	s0,16(sp)
    80006b40:	00113c23          	sd	ra,24(sp)
    80006b44:	00913423          	sd	s1,8(sp)
    80006b48:	02010413          	addi	s0,sp,32
    80006b4c:	142025f3          	csrr	a1,scause
    80006b50:	100027f3          	csrr	a5,sstatus
    80006b54:	0027f793          	andi	a5,a5,2
    80006b58:	10079c63          	bnez	a5,80006c70 <kerneltrap+0x138>
    80006b5c:	142027f3          	csrr	a5,scause
    80006b60:	0207ce63          	bltz	a5,80006b9c <kerneltrap+0x64>
    80006b64:	00003517          	auipc	a0,0x3
    80006b68:	f4c50513          	addi	a0,a0,-180 # 80009ab0 <_ZTV9Semaphore+0x110>
    80006b6c:	00001097          	auipc	ra,0x1
    80006b70:	88c080e7          	jalr	-1908(ra) # 800073f8 <__printf>
    80006b74:	141025f3          	csrr	a1,sepc
    80006b78:	14302673          	csrr	a2,stval
    80006b7c:	00003517          	auipc	a0,0x3
    80006b80:	f4450513          	addi	a0,a0,-188 # 80009ac0 <_ZTV9Semaphore+0x120>
    80006b84:	00001097          	auipc	ra,0x1
    80006b88:	874080e7          	jalr	-1932(ra) # 800073f8 <__printf>
    80006b8c:	00003517          	auipc	a0,0x3
    80006b90:	f4c50513          	addi	a0,a0,-180 # 80009ad8 <_ZTV9Semaphore+0x138>
    80006b94:	00001097          	auipc	ra,0x1
    80006b98:	808080e7          	jalr	-2040(ra) # 8000739c <panic>
    80006b9c:	0ff7f713          	andi	a4,a5,255
    80006ba0:	00900693          	li	a3,9
    80006ba4:	04d70063          	beq	a4,a3,80006be4 <kerneltrap+0xac>
    80006ba8:	fff00713          	li	a4,-1
    80006bac:	03f71713          	slli	a4,a4,0x3f
    80006bb0:	00170713          	addi	a4,a4,1
    80006bb4:	fae798e3          	bne	a5,a4,80006b64 <kerneltrap+0x2c>
    80006bb8:	00000097          	auipc	ra,0x0
    80006bbc:	e00080e7          	jalr	-512(ra) # 800069b8 <cpuid>
    80006bc0:	06050663          	beqz	a0,80006c2c <kerneltrap+0xf4>
    80006bc4:	144027f3          	csrr	a5,sip
    80006bc8:	ffd7f793          	andi	a5,a5,-3
    80006bcc:	14479073          	csrw	sip,a5
    80006bd0:	01813083          	ld	ra,24(sp)
    80006bd4:	01013403          	ld	s0,16(sp)
    80006bd8:	00813483          	ld	s1,8(sp)
    80006bdc:	02010113          	addi	sp,sp,32
    80006be0:	00008067          	ret
    80006be4:	00000097          	auipc	ra,0x0
    80006be8:	3d0080e7          	jalr	976(ra) # 80006fb4 <plic_claim>
    80006bec:	00a00793          	li	a5,10
    80006bf0:	00050493          	mv	s1,a0
    80006bf4:	06f50863          	beq	a0,a5,80006c64 <kerneltrap+0x12c>
    80006bf8:	fc050ce3          	beqz	a0,80006bd0 <kerneltrap+0x98>
    80006bfc:	00050593          	mv	a1,a0
    80006c00:	00003517          	auipc	a0,0x3
    80006c04:	e9050513          	addi	a0,a0,-368 # 80009a90 <_ZTV9Semaphore+0xf0>
    80006c08:	00000097          	auipc	ra,0x0
    80006c0c:	7f0080e7          	jalr	2032(ra) # 800073f8 <__printf>
    80006c10:	01013403          	ld	s0,16(sp)
    80006c14:	01813083          	ld	ra,24(sp)
    80006c18:	00048513          	mv	a0,s1
    80006c1c:	00813483          	ld	s1,8(sp)
    80006c20:	02010113          	addi	sp,sp,32
    80006c24:	00000317          	auipc	t1,0x0
    80006c28:	3c830067          	jr	968(t1) # 80006fec <plic_complete>
    80006c2c:	00006517          	auipc	a0,0x6
    80006c30:	0f450513          	addi	a0,a0,244 # 8000cd20 <tickslock>
    80006c34:	00001097          	auipc	ra,0x1
    80006c38:	498080e7          	jalr	1176(ra) # 800080cc <acquire>
    80006c3c:	00005717          	auipc	a4,0x5
    80006c40:	fe070713          	addi	a4,a4,-32 # 8000bc1c <ticks>
    80006c44:	00072783          	lw	a5,0(a4)
    80006c48:	00006517          	auipc	a0,0x6
    80006c4c:	0d850513          	addi	a0,a0,216 # 8000cd20 <tickslock>
    80006c50:	0017879b          	addiw	a5,a5,1
    80006c54:	00f72023          	sw	a5,0(a4)
    80006c58:	00001097          	auipc	ra,0x1
    80006c5c:	540080e7          	jalr	1344(ra) # 80008198 <release>
    80006c60:	f65ff06f          	j	80006bc4 <kerneltrap+0x8c>
    80006c64:	00001097          	auipc	ra,0x1
    80006c68:	09c080e7          	jalr	156(ra) # 80007d00 <uartintr>
    80006c6c:	fa5ff06f          	j	80006c10 <kerneltrap+0xd8>
    80006c70:	00003517          	auipc	a0,0x3
    80006c74:	e0050513          	addi	a0,a0,-512 # 80009a70 <_ZTV9Semaphore+0xd0>
    80006c78:	00000097          	auipc	ra,0x0
    80006c7c:	724080e7          	jalr	1828(ra) # 8000739c <panic>

0000000080006c80 <clockintr>:
    80006c80:	fe010113          	addi	sp,sp,-32
    80006c84:	00813823          	sd	s0,16(sp)
    80006c88:	00913423          	sd	s1,8(sp)
    80006c8c:	00113c23          	sd	ra,24(sp)
    80006c90:	02010413          	addi	s0,sp,32
    80006c94:	00006497          	auipc	s1,0x6
    80006c98:	08c48493          	addi	s1,s1,140 # 8000cd20 <tickslock>
    80006c9c:	00048513          	mv	a0,s1
    80006ca0:	00001097          	auipc	ra,0x1
    80006ca4:	42c080e7          	jalr	1068(ra) # 800080cc <acquire>
    80006ca8:	00005717          	auipc	a4,0x5
    80006cac:	f7470713          	addi	a4,a4,-140 # 8000bc1c <ticks>
    80006cb0:	00072783          	lw	a5,0(a4)
    80006cb4:	01013403          	ld	s0,16(sp)
    80006cb8:	01813083          	ld	ra,24(sp)
    80006cbc:	00048513          	mv	a0,s1
    80006cc0:	0017879b          	addiw	a5,a5,1
    80006cc4:	00813483          	ld	s1,8(sp)
    80006cc8:	00f72023          	sw	a5,0(a4)
    80006ccc:	02010113          	addi	sp,sp,32
    80006cd0:	00001317          	auipc	t1,0x1
    80006cd4:	4c830067          	jr	1224(t1) # 80008198 <release>

0000000080006cd8 <devintr>:
    80006cd8:	142027f3          	csrr	a5,scause
    80006cdc:	00000513          	li	a0,0
    80006ce0:	0007c463          	bltz	a5,80006ce8 <devintr+0x10>
    80006ce4:	00008067          	ret
    80006ce8:	fe010113          	addi	sp,sp,-32
    80006cec:	00813823          	sd	s0,16(sp)
    80006cf0:	00113c23          	sd	ra,24(sp)
    80006cf4:	00913423          	sd	s1,8(sp)
    80006cf8:	02010413          	addi	s0,sp,32
    80006cfc:	0ff7f713          	andi	a4,a5,255
    80006d00:	00900693          	li	a3,9
    80006d04:	04d70c63          	beq	a4,a3,80006d5c <devintr+0x84>
    80006d08:	fff00713          	li	a4,-1
    80006d0c:	03f71713          	slli	a4,a4,0x3f
    80006d10:	00170713          	addi	a4,a4,1
    80006d14:	00e78c63          	beq	a5,a4,80006d2c <devintr+0x54>
    80006d18:	01813083          	ld	ra,24(sp)
    80006d1c:	01013403          	ld	s0,16(sp)
    80006d20:	00813483          	ld	s1,8(sp)
    80006d24:	02010113          	addi	sp,sp,32
    80006d28:	00008067          	ret
    80006d2c:	00000097          	auipc	ra,0x0
    80006d30:	c8c080e7          	jalr	-884(ra) # 800069b8 <cpuid>
    80006d34:	06050663          	beqz	a0,80006da0 <devintr+0xc8>
    80006d38:	144027f3          	csrr	a5,sip
    80006d3c:	ffd7f793          	andi	a5,a5,-3
    80006d40:	14479073          	csrw	sip,a5
    80006d44:	01813083          	ld	ra,24(sp)
    80006d48:	01013403          	ld	s0,16(sp)
    80006d4c:	00813483          	ld	s1,8(sp)
    80006d50:	00200513          	li	a0,2
    80006d54:	02010113          	addi	sp,sp,32
    80006d58:	00008067          	ret
    80006d5c:	00000097          	auipc	ra,0x0
    80006d60:	258080e7          	jalr	600(ra) # 80006fb4 <plic_claim>
    80006d64:	00a00793          	li	a5,10
    80006d68:	00050493          	mv	s1,a0
    80006d6c:	06f50663          	beq	a0,a5,80006dd8 <devintr+0x100>
    80006d70:	00100513          	li	a0,1
    80006d74:	fa0482e3          	beqz	s1,80006d18 <devintr+0x40>
    80006d78:	00048593          	mv	a1,s1
    80006d7c:	00003517          	auipc	a0,0x3
    80006d80:	d1450513          	addi	a0,a0,-748 # 80009a90 <_ZTV9Semaphore+0xf0>
    80006d84:	00000097          	auipc	ra,0x0
    80006d88:	674080e7          	jalr	1652(ra) # 800073f8 <__printf>
    80006d8c:	00048513          	mv	a0,s1
    80006d90:	00000097          	auipc	ra,0x0
    80006d94:	25c080e7          	jalr	604(ra) # 80006fec <plic_complete>
    80006d98:	00100513          	li	a0,1
    80006d9c:	f7dff06f          	j	80006d18 <devintr+0x40>
    80006da0:	00006517          	auipc	a0,0x6
    80006da4:	f8050513          	addi	a0,a0,-128 # 8000cd20 <tickslock>
    80006da8:	00001097          	auipc	ra,0x1
    80006dac:	324080e7          	jalr	804(ra) # 800080cc <acquire>
    80006db0:	00005717          	auipc	a4,0x5
    80006db4:	e6c70713          	addi	a4,a4,-404 # 8000bc1c <ticks>
    80006db8:	00072783          	lw	a5,0(a4)
    80006dbc:	00006517          	auipc	a0,0x6
    80006dc0:	f6450513          	addi	a0,a0,-156 # 8000cd20 <tickslock>
    80006dc4:	0017879b          	addiw	a5,a5,1
    80006dc8:	00f72023          	sw	a5,0(a4)
    80006dcc:	00001097          	auipc	ra,0x1
    80006dd0:	3cc080e7          	jalr	972(ra) # 80008198 <release>
    80006dd4:	f65ff06f          	j	80006d38 <devintr+0x60>
    80006dd8:	00001097          	auipc	ra,0x1
    80006ddc:	f28080e7          	jalr	-216(ra) # 80007d00 <uartintr>
    80006de0:	fadff06f          	j	80006d8c <devintr+0xb4>
	...

0000000080006df0 <kernelvec>:
    80006df0:	f0010113          	addi	sp,sp,-256
    80006df4:	00113023          	sd	ra,0(sp)
    80006df8:	00213423          	sd	sp,8(sp)
    80006dfc:	00313823          	sd	gp,16(sp)
    80006e00:	00413c23          	sd	tp,24(sp)
    80006e04:	02513023          	sd	t0,32(sp)
    80006e08:	02613423          	sd	t1,40(sp)
    80006e0c:	02713823          	sd	t2,48(sp)
    80006e10:	02813c23          	sd	s0,56(sp)
    80006e14:	04913023          	sd	s1,64(sp)
    80006e18:	04a13423          	sd	a0,72(sp)
    80006e1c:	04b13823          	sd	a1,80(sp)
    80006e20:	04c13c23          	sd	a2,88(sp)
    80006e24:	06d13023          	sd	a3,96(sp)
    80006e28:	06e13423          	sd	a4,104(sp)
    80006e2c:	06f13823          	sd	a5,112(sp)
    80006e30:	07013c23          	sd	a6,120(sp)
    80006e34:	09113023          	sd	a7,128(sp)
    80006e38:	09213423          	sd	s2,136(sp)
    80006e3c:	09313823          	sd	s3,144(sp)
    80006e40:	09413c23          	sd	s4,152(sp)
    80006e44:	0b513023          	sd	s5,160(sp)
    80006e48:	0b613423          	sd	s6,168(sp)
    80006e4c:	0b713823          	sd	s7,176(sp)
    80006e50:	0b813c23          	sd	s8,184(sp)
    80006e54:	0d913023          	sd	s9,192(sp)
    80006e58:	0da13423          	sd	s10,200(sp)
    80006e5c:	0db13823          	sd	s11,208(sp)
    80006e60:	0dc13c23          	sd	t3,216(sp)
    80006e64:	0fd13023          	sd	t4,224(sp)
    80006e68:	0fe13423          	sd	t5,232(sp)
    80006e6c:	0ff13823          	sd	t6,240(sp)
    80006e70:	cc9ff0ef          	jal	ra,80006b38 <kerneltrap>
    80006e74:	00013083          	ld	ra,0(sp)
    80006e78:	00813103          	ld	sp,8(sp)
    80006e7c:	01013183          	ld	gp,16(sp)
    80006e80:	02013283          	ld	t0,32(sp)
    80006e84:	02813303          	ld	t1,40(sp)
    80006e88:	03013383          	ld	t2,48(sp)
    80006e8c:	03813403          	ld	s0,56(sp)
    80006e90:	04013483          	ld	s1,64(sp)
    80006e94:	04813503          	ld	a0,72(sp)
    80006e98:	05013583          	ld	a1,80(sp)
    80006e9c:	05813603          	ld	a2,88(sp)
    80006ea0:	06013683          	ld	a3,96(sp)
    80006ea4:	06813703          	ld	a4,104(sp)
    80006ea8:	07013783          	ld	a5,112(sp)
    80006eac:	07813803          	ld	a6,120(sp)
    80006eb0:	08013883          	ld	a7,128(sp)
    80006eb4:	08813903          	ld	s2,136(sp)
    80006eb8:	09013983          	ld	s3,144(sp)
    80006ebc:	09813a03          	ld	s4,152(sp)
    80006ec0:	0a013a83          	ld	s5,160(sp)
    80006ec4:	0a813b03          	ld	s6,168(sp)
    80006ec8:	0b013b83          	ld	s7,176(sp)
    80006ecc:	0b813c03          	ld	s8,184(sp)
    80006ed0:	0c013c83          	ld	s9,192(sp)
    80006ed4:	0c813d03          	ld	s10,200(sp)
    80006ed8:	0d013d83          	ld	s11,208(sp)
    80006edc:	0d813e03          	ld	t3,216(sp)
    80006ee0:	0e013e83          	ld	t4,224(sp)
    80006ee4:	0e813f03          	ld	t5,232(sp)
    80006ee8:	0f013f83          	ld	t6,240(sp)
    80006eec:	10010113          	addi	sp,sp,256
    80006ef0:	10200073          	sret
    80006ef4:	00000013          	nop
    80006ef8:	00000013          	nop
    80006efc:	00000013          	nop

0000000080006f00 <timervec>:
    80006f00:	34051573          	csrrw	a0,mscratch,a0
    80006f04:	00b53023          	sd	a1,0(a0)
    80006f08:	00c53423          	sd	a2,8(a0)
    80006f0c:	00d53823          	sd	a3,16(a0)
    80006f10:	01853583          	ld	a1,24(a0)
    80006f14:	02053603          	ld	a2,32(a0)
    80006f18:	0005b683          	ld	a3,0(a1)
    80006f1c:	00c686b3          	add	a3,a3,a2
    80006f20:	00d5b023          	sd	a3,0(a1)
    80006f24:	00200593          	li	a1,2
    80006f28:	14459073          	csrw	sip,a1
    80006f2c:	01053683          	ld	a3,16(a0)
    80006f30:	00853603          	ld	a2,8(a0)
    80006f34:	00053583          	ld	a1,0(a0)
    80006f38:	34051573          	csrrw	a0,mscratch,a0
    80006f3c:	30200073          	mret

0000000080006f40 <plicinit>:
    80006f40:	ff010113          	addi	sp,sp,-16
    80006f44:	00813423          	sd	s0,8(sp)
    80006f48:	01010413          	addi	s0,sp,16
    80006f4c:	00813403          	ld	s0,8(sp)
    80006f50:	0c0007b7          	lui	a5,0xc000
    80006f54:	00100713          	li	a4,1
    80006f58:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    80006f5c:	00e7a223          	sw	a4,4(a5)
    80006f60:	01010113          	addi	sp,sp,16
    80006f64:	00008067          	ret

0000000080006f68 <plicinithart>:
    80006f68:	ff010113          	addi	sp,sp,-16
    80006f6c:	00813023          	sd	s0,0(sp)
    80006f70:	00113423          	sd	ra,8(sp)
    80006f74:	01010413          	addi	s0,sp,16
    80006f78:	00000097          	auipc	ra,0x0
    80006f7c:	a40080e7          	jalr	-1472(ra) # 800069b8 <cpuid>
    80006f80:	0085171b          	slliw	a4,a0,0x8
    80006f84:	0c0027b7          	lui	a5,0xc002
    80006f88:	00e787b3          	add	a5,a5,a4
    80006f8c:	40200713          	li	a4,1026
    80006f90:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80006f94:	00813083          	ld	ra,8(sp)
    80006f98:	00013403          	ld	s0,0(sp)
    80006f9c:	00d5151b          	slliw	a0,a0,0xd
    80006fa0:	0c2017b7          	lui	a5,0xc201
    80006fa4:	00a78533          	add	a0,a5,a0
    80006fa8:	00052023          	sw	zero,0(a0)
    80006fac:	01010113          	addi	sp,sp,16
    80006fb0:	00008067          	ret

0000000080006fb4 <plic_claim>:
    80006fb4:	ff010113          	addi	sp,sp,-16
    80006fb8:	00813023          	sd	s0,0(sp)
    80006fbc:	00113423          	sd	ra,8(sp)
    80006fc0:	01010413          	addi	s0,sp,16
    80006fc4:	00000097          	auipc	ra,0x0
    80006fc8:	9f4080e7          	jalr	-1548(ra) # 800069b8 <cpuid>
    80006fcc:	00813083          	ld	ra,8(sp)
    80006fd0:	00013403          	ld	s0,0(sp)
    80006fd4:	00d5151b          	slliw	a0,a0,0xd
    80006fd8:	0c2017b7          	lui	a5,0xc201
    80006fdc:	00a78533          	add	a0,a5,a0
    80006fe0:	00452503          	lw	a0,4(a0)
    80006fe4:	01010113          	addi	sp,sp,16
    80006fe8:	00008067          	ret

0000000080006fec <plic_complete>:
    80006fec:	fe010113          	addi	sp,sp,-32
    80006ff0:	00813823          	sd	s0,16(sp)
    80006ff4:	00913423          	sd	s1,8(sp)
    80006ff8:	00113c23          	sd	ra,24(sp)
    80006ffc:	02010413          	addi	s0,sp,32
    80007000:	00050493          	mv	s1,a0
    80007004:	00000097          	auipc	ra,0x0
    80007008:	9b4080e7          	jalr	-1612(ra) # 800069b8 <cpuid>
    8000700c:	01813083          	ld	ra,24(sp)
    80007010:	01013403          	ld	s0,16(sp)
    80007014:	00d5179b          	slliw	a5,a0,0xd
    80007018:	0c201737          	lui	a4,0xc201
    8000701c:	00f707b3          	add	a5,a4,a5
    80007020:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80007024:	00813483          	ld	s1,8(sp)
    80007028:	02010113          	addi	sp,sp,32
    8000702c:	00008067          	ret

0000000080007030 <consolewrite>:
    80007030:	fb010113          	addi	sp,sp,-80
    80007034:	04813023          	sd	s0,64(sp)
    80007038:	04113423          	sd	ra,72(sp)
    8000703c:	02913c23          	sd	s1,56(sp)
    80007040:	03213823          	sd	s2,48(sp)
    80007044:	03313423          	sd	s3,40(sp)
    80007048:	03413023          	sd	s4,32(sp)
    8000704c:	01513c23          	sd	s5,24(sp)
    80007050:	05010413          	addi	s0,sp,80
    80007054:	06c05c63          	blez	a2,800070cc <consolewrite+0x9c>
    80007058:	00060993          	mv	s3,a2
    8000705c:	00050a13          	mv	s4,a0
    80007060:	00058493          	mv	s1,a1
    80007064:	00000913          	li	s2,0
    80007068:	fff00a93          	li	s5,-1
    8000706c:	01c0006f          	j	80007088 <consolewrite+0x58>
    80007070:	fbf44503          	lbu	a0,-65(s0)
    80007074:	0019091b          	addiw	s2,s2,1
    80007078:	00148493          	addi	s1,s1,1
    8000707c:	00001097          	auipc	ra,0x1
    80007080:	a9c080e7          	jalr	-1380(ra) # 80007b18 <uartputc>
    80007084:	03298063          	beq	s3,s2,800070a4 <consolewrite+0x74>
    80007088:	00048613          	mv	a2,s1
    8000708c:	00100693          	li	a3,1
    80007090:	000a0593          	mv	a1,s4
    80007094:	fbf40513          	addi	a0,s0,-65
    80007098:	00000097          	auipc	ra,0x0
    8000709c:	9d8080e7          	jalr	-1576(ra) # 80006a70 <either_copyin>
    800070a0:	fd5518e3          	bne	a0,s5,80007070 <consolewrite+0x40>
    800070a4:	04813083          	ld	ra,72(sp)
    800070a8:	04013403          	ld	s0,64(sp)
    800070ac:	03813483          	ld	s1,56(sp)
    800070b0:	02813983          	ld	s3,40(sp)
    800070b4:	02013a03          	ld	s4,32(sp)
    800070b8:	01813a83          	ld	s5,24(sp)
    800070bc:	00090513          	mv	a0,s2
    800070c0:	03013903          	ld	s2,48(sp)
    800070c4:	05010113          	addi	sp,sp,80
    800070c8:	00008067          	ret
    800070cc:	00000913          	li	s2,0
    800070d0:	fd5ff06f          	j	800070a4 <consolewrite+0x74>

00000000800070d4 <consoleread>:
    800070d4:	f9010113          	addi	sp,sp,-112
    800070d8:	06813023          	sd	s0,96(sp)
    800070dc:	04913c23          	sd	s1,88(sp)
    800070e0:	05213823          	sd	s2,80(sp)
    800070e4:	05313423          	sd	s3,72(sp)
    800070e8:	05413023          	sd	s4,64(sp)
    800070ec:	03513c23          	sd	s5,56(sp)
    800070f0:	03613823          	sd	s6,48(sp)
    800070f4:	03713423          	sd	s7,40(sp)
    800070f8:	03813023          	sd	s8,32(sp)
    800070fc:	06113423          	sd	ra,104(sp)
    80007100:	01913c23          	sd	s9,24(sp)
    80007104:	07010413          	addi	s0,sp,112
    80007108:	00060b93          	mv	s7,a2
    8000710c:	00050913          	mv	s2,a0
    80007110:	00058c13          	mv	s8,a1
    80007114:	00060b1b          	sext.w	s6,a2
    80007118:	00006497          	auipc	s1,0x6
    8000711c:	c3048493          	addi	s1,s1,-976 # 8000cd48 <cons>
    80007120:	00400993          	li	s3,4
    80007124:	fff00a13          	li	s4,-1
    80007128:	00a00a93          	li	s5,10
    8000712c:	05705e63          	blez	s7,80007188 <consoleread+0xb4>
    80007130:	09c4a703          	lw	a4,156(s1)
    80007134:	0984a783          	lw	a5,152(s1)
    80007138:	0007071b          	sext.w	a4,a4
    8000713c:	08e78463          	beq	a5,a4,800071c4 <consoleread+0xf0>
    80007140:	07f7f713          	andi	a4,a5,127
    80007144:	00e48733          	add	a4,s1,a4
    80007148:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    8000714c:	0017869b          	addiw	a3,a5,1
    80007150:	08d4ac23          	sw	a3,152(s1)
    80007154:	00070c9b          	sext.w	s9,a4
    80007158:	0b370663          	beq	a4,s3,80007204 <consoleread+0x130>
    8000715c:	00100693          	li	a3,1
    80007160:	f9f40613          	addi	a2,s0,-97
    80007164:	000c0593          	mv	a1,s8
    80007168:	00090513          	mv	a0,s2
    8000716c:	f8e40fa3          	sb	a4,-97(s0)
    80007170:	00000097          	auipc	ra,0x0
    80007174:	8b4080e7          	jalr	-1868(ra) # 80006a24 <either_copyout>
    80007178:	01450863          	beq	a0,s4,80007188 <consoleread+0xb4>
    8000717c:	001c0c13          	addi	s8,s8,1
    80007180:	fffb8b9b          	addiw	s7,s7,-1
    80007184:	fb5c94e3          	bne	s9,s5,8000712c <consoleread+0x58>
    80007188:	000b851b          	sext.w	a0,s7
    8000718c:	06813083          	ld	ra,104(sp)
    80007190:	06013403          	ld	s0,96(sp)
    80007194:	05813483          	ld	s1,88(sp)
    80007198:	05013903          	ld	s2,80(sp)
    8000719c:	04813983          	ld	s3,72(sp)
    800071a0:	04013a03          	ld	s4,64(sp)
    800071a4:	03813a83          	ld	s5,56(sp)
    800071a8:	02813b83          	ld	s7,40(sp)
    800071ac:	02013c03          	ld	s8,32(sp)
    800071b0:	01813c83          	ld	s9,24(sp)
    800071b4:	40ab053b          	subw	a0,s6,a0
    800071b8:	03013b03          	ld	s6,48(sp)
    800071bc:	07010113          	addi	sp,sp,112
    800071c0:	00008067          	ret
    800071c4:	00001097          	auipc	ra,0x1
    800071c8:	1d8080e7          	jalr	472(ra) # 8000839c <push_on>
    800071cc:	0984a703          	lw	a4,152(s1)
    800071d0:	09c4a783          	lw	a5,156(s1)
    800071d4:	0007879b          	sext.w	a5,a5
    800071d8:	fef70ce3          	beq	a4,a5,800071d0 <consoleread+0xfc>
    800071dc:	00001097          	auipc	ra,0x1
    800071e0:	234080e7          	jalr	564(ra) # 80008410 <pop_on>
    800071e4:	0984a783          	lw	a5,152(s1)
    800071e8:	07f7f713          	andi	a4,a5,127
    800071ec:	00e48733          	add	a4,s1,a4
    800071f0:	01874703          	lbu	a4,24(a4)
    800071f4:	0017869b          	addiw	a3,a5,1
    800071f8:	08d4ac23          	sw	a3,152(s1)
    800071fc:	00070c9b          	sext.w	s9,a4
    80007200:	f5371ee3          	bne	a4,s3,8000715c <consoleread+0x88>
    80007204:	000b851b          	sext.w	a0,s7
    80007208:	f96bf2e3          	bgeu	s7,s6,8000718c <consoleread+0xb8>
    8000720c:	08f4ac23          	sw	a5,152(s1)
    80007210:	f7dff06f          	j	8000718c <consoleread+0xb8>

0000000080007214 <consputc>:
    80007214:	10000793          	li	a5,256
    80007218:	00f50663          	beq	a0,a5,80007224 <consputc+0x10>
    8000721c:	00001317          	auipc	t1,0x1
    80007220:	9f430067          	jr	-1548(t1) # 80007c10 <uartputc_sync>
    80007224:	ff010113          	addi	sp,sp,-16
    80007228:	00113423          	sd	ra,8(sp)
    8000722c:	00813023          	sd	s0,0(sp)
    80007230:	01010413          	addi	s0,sp,16
    80007234:	00800513          	li	a0,8
    80007238:	00001097          	auipc	ra,0x1
    8000723c:	9d8080e7          	jalr	-1576(ra) # 80007c10 <uartputc_sync>
    80007240:	02000513          	li	a0,32
    80007244:	00001097          	auipc	ra,0x1
    80007248:	9cc080e7          	jalr	-1588(ra) # 80007c10 <uartputc_sync>
    8000724c:	00013403          	ld	s0,0(sp)
    80007250:	00813083          	ld	ra,8(sp)
    80007254:	00800513          	li	a0,8
    80007258:	01010113          	addi	sp,sp,16
    8000725c:	00001317          	auipc	t1,0x1
    80007260:	9b430067          	jr	-1612(t1) # 80007c10 <uartputc_sync>

0000000080007264 <consoleintr>:
    80007264:	fe010113          	addi	sp,sp,-32
    80007268:	00813823          	sd	s0,16(sp)
    8000726c:	00913423          	sd	s1,8(sp)
    80007270:	01213023          	sd	s2,0(sp)
    80007274:	00113c23          	sd	ra,24(sp)
    80007278:	02010413          	addi	s0,sp,32
    8000727c:	00006917          	auipc	s2,0x6
    80007280:	acc90913          	addi	s2,s2,-1332 # 8000cd48 <cons>
    80007284:	00050493          	mv	s1,a0
    80007288:	00090513          	mv	a0,s2
    8000728c:	00001097          	auipc	ra,0x1
    80007290:	e40080e7          	jalr	-448(ra) # 800080cc <acquire>
    80007294:	02048c63          	beqz	s1,800072cc <consoleintr+0x68>
    80007298:	0a092783          	lw	a5,160(s2)
    8000729c:	09892703          	lw	a4,152(s2)
    800072a0:	07f00693          	li	a3,127
    800072a4:	40e7873b          	subw	a4,a5,a4
    800072a8:	02e6e263          	bltu	a3,a4,800072cc <consoleintr+0x68>
    800072ac:	00d00713          	li	a4,13
    800072b0:	04e48063          	beq	s1,a4,800072f0 <consoleintr+0x8c>
    800072b4:	07f7f713          	andi	a4,a5,127
    800072b8:	00e90733          	add	a4,s2,a4
    800072bc:	0017879b          	addiw	a5,a5,1
    800072c0:	0af92023          	sw	a5,160(s2)
    800072c4:	00970c23          	sb	s1,24(a4)
    800072c8:	08f92e23          	sw	a5,156(s2)
    800072cc:	01013403          	ld	s0,16(sp)
    800072d0:	01813083          	ld	ra,24(sp)
    800072d4:	00813483          	ld	s1,8(sp)
    800072d8:	00013903          	ld	s2,0(sp)
    800072dc:	00006517          	auipc	a0,0x6
    800072e0:	a6c50513          	addi	a0,a0,-1428 # 8000cd48 <cons>
    800072e4:	02010113          	addi	sp,sp,32
    800072e8:	00001317          	auipc	t1,0x1
    800072ec:	eb030067          	jr	-336(t1) # 80008198 <release>
    800072f0:	00a00493          	li	s1,10
    800072f4:	fc1ff06f          	j	800072b4 <consoleintr+0x50>

00000000800072f8 <consoleinit>:
    800072f8:	fe010113          	addi	sp,sp,-32
    800072fc:	00113c23          	sd	ra,24(sp)
    80007300:	00813823          	sd	s0,16(sp)
    80007304:	00913423          	sd	s1,8(sp)
    80007308:	02010413          	addi	s0,sp,32
    8000730c:	00006497          	auipc	s1,0x6
    80007310:	a3c48493          	addi	s1,s1,-1476 # 8000cd48 <cons>
    80007314:	00048513          	mv	a0,s1
    80007318:	00002597          	auipc	a1,0x2
    8000731c:	7d058593          	addi	a1,a1,2000 # 80009ae8 <_ZTV9Semaphore+0x148>
    80007320:	00001097          	auipc	ra,0x1
    80007324:	d88080e7          	jalr	-632(ra) # 800080a8 <initlock>
    80007328:	00000097          	auipc	ra,0x0
    8000732c:	7ac080e7          	jalr	1964(ra) # 80007ad4 <uartinit>
    80007330:	01813083          	ld	ra,24(sp)
    80007334:	01013403          	ld	s0,16(sp)
    80007338:	00000797          	auipc	a5,0x0
    8000733c:	d9c78793          	addi	a5,a5,-612 # 800070d4 <consoleread>
    80007340:	0af4bc23          	sd	a5,184(s1)
    80007344:	00000797          	auipc	a5,0x0
    80007348:	cec78793          	addi	a5,a5,-788 # 80007030 <consolewrite>
    8000734c:	0cf4b023          	sd	a5,192(s1)
    80007350:	00813483          	ld	s1,8(sp)
    80007354:	02010113          	addi	sp,sp,32
    80007358:	00008067          	ret

000000008000735c <console_read>:
    8000735c:	ff010113          	addi	sp,sp,-16
    80007360:	00813423          	sd	s0,8(sp)
    80007364:	01010413          	addi	s0,sp,16
    80007368:	00813403          	ld	s0,8(sp)
    8000736c:	00006317          	auipc	t1,0x6
    80007370:	a9433303          	ld	t1,-1388(t1) # 8000ce00 <devsw+0x10>
    80007374:	01010113          	addi	sp,sp,16
    80007378:	00030067          	jr	t1

000000008000737c <console_write>:
    8000737c:	ff010113          	addi	sp,sp,-16
    80007380:	00813423          	sd	s0,8(sp)
    80007384:	01010413          	addi	s0,sp,16
    80007388:	00813403          	ld	s0,8(sp)
    8000738c:	00006317          	auipc	t1,0x6
    80007390:	a7c33303          	ld	t1,-1412(t1) # 8000ce08 <devsw+0x18>
    80007394:	01010113          	addi	sp,sp,16
    80007398:	00030067          	jr	t1

000000008000739c <panic>:
    8000739c:	fe010113          	addi	sp,sp,-32
    800073a0:	00113c23          	sd	ra,24(sp)
    800073a4:	00813823          	sd	s0,16(sp)
    800073a8:	00913423          	sd	s1,8(sp)
    800073ac:	02010413          	addi	s0,sp,32
    800073b0:	00050493          	mv	s1,a0
    800073b4:	00002517          	auipc	a0,0x2
    800073b8:	73c50513          	addi	a0,a0,1852 # 80009af0 <_ZTV9Semaphore+0x150>
    800073bc:	00006797          	auipc	a5,0x6
    800073c0:	ae07a623          	sw	zero,-1300(a5) # 8000cea8 <pr+0x18>
    800073c4:	00000097          	auipc	ra,0x0
    800073c8:	034080e7          	jalr	52(ra) # 800073f8 <__printf>
    800073cc:	00048513          	mv	a0,s1
    800073d0:	00000097          	auipc	ra,0x0
    800073d4:	028080e7          	jalr	40(ra) # 800073f8 <__printf>
    800073d8:	00002517          	auipc	a0,0x2
    800073dc:	31050513          	addi	a0,a0,784 # 800096e8 <_ZTV7WorkerD+0x168>
    800073e0:	00000097          	auipc	ra,0x0
    800073e4:	018080e7          	jalr	24(ra) # 800073f8 <__printf>
    800073e8:	00100793          	li	a5,1
    800073ec:	00005717          	auipc	a4,0x5
    800073f0:	82f72a23          	sw	a5,-1996(a4) # 8000bc20 <panicked>
    800073f4:	0000006f          	j	800073f4 <panic+0x58>

00000000800073f8 <__printf>:
    800073f8:	f3010113          	addi	sp,sp,-208
    800073fc:	08813023          	sd	s0,128(sp)
    80007400:	07313423          	sd	s3,104(sp)
    80007404:	09010413          	addi	s0,sp,144
    80007408:	05813023          	sd	s8,64(sp)
    8000740c:	08113423          	sd	ra,136(sp)
    80007410:	06913c23          	sd	s1,120(sp)
    80007414:	07213823          	sd	s2,112(sp)
    80007418:	07413023          	sd	s4,96(sp)
    8000741c:	05513c23          	sd	s5,88(sp)
    80007420:	05613823          	sd	s6,80(sp)
    80007424:	05713423          	sd	s7,72(sp)
    80007428:	03913c23          	sd	s9,56(sp)
    8000742c:	03a13823          	sd	s10,48(sp)
    80007430:	03b13423          	sd	s11,40(sp)
    80007434:	00006317          	auipc	t1,0x6
    80007438:	a5c30313          	addi	t1,t1,-1444 # 8000ce90 <pr>
    8000743c:	01832c03          	lw	s8,24(t1)
    80007440:	00b43423          	sd	a1,8(s0)
    80007444:	00c43823          	sd	a2,16(s0)
    80007448:	00d43c23          	sd	a3,24(s0)
    8000744c:	02e43023          	sd	a4,32(s0)
    80007450:	02f43423          	sd	a5,40(s0)
    80007454:	03043823          	sd	a6,48(s0)
    80007458:	03143c23          	sd	a7,56(s0)
    8000745c:	00050993          	mv	s3,a0
    80007460:	4a0c1663          	bnez	s8,8000790c <__printf+0x514>
    80007464:	60098c63          	beqz	s3,80007a7c <__printf+0x684>
    80007468:	0009c503          	lbu	a0,0(s3)
    8000746c:	00840793          	addi	a5,s0,8
    80007470:	f6f43c23          	sd	a5,-136(s0)
    80007474:	00000493          	li	s1,0
    80007478:	22050063          	beqz	a0,80007698 <__printf+0x2a0>
    8000747c:	00002a37          	lui	s4,0x2
    80007480:	00018ab7          	lui	s5,0x18
    80007484:	000f4b37          	lui	s6,0xf4
    80007488:	00989bb7          	lui	s7,0x989
    8000748c:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80007490:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80007494:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80007498:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    8000749c:	00148c9b          	addiw	s9,s1,1
    800074a0:	02500793          	li	a5,37
    800074a4:	01998933          	add	s2,s3,s9
    800074a8:	38f51263          	bne	a0,a5,8000782c <__printf+0x434>
    800074ac:	00094783          	lbu	a5,0(s2)
    800074b0:	00078c9b          	sext.w	s9,a5
    800074b4:	1e078263          	beqz	a5,80007698 <__printf+0x2a0>
    800074b8:	0024849b          	addiw	s1,s1,2
    800074bc:	07000713          	li	a4,112
    800074c0:	00998933          	add	s2,s3,s1
    800074c4:	38e78a63          	beq	a5,a4,80007858 <__printf+0x460>
    800074c8:	20f76863          	bltu	a4,a5,800076d8 <__printf+0x2e0>
    800074cc:	42a78863          	beq	a5,a0,800078fc <__printf+0x504>
    800074d0:	06400713          	li	a4,100
    800074d4:	40e79663          	bne	a5,a4,800078e0 <__printf+0x4e8>
    800074d8:	f7843783          	ld	a5,-136(s0)
    800074dc:	0007a603          	lw	a2,0(a5)
    800074e0:	00878793          	addi	a5,a5,8
    800074e4:	f6f43c23          	sd	a5,-136(s0)
    800074e8:	42064a63          	bltz	a2,8000791c <__printf+0x524>
    800074ec:	00a00713          	li	a4,10
    800074f0:	02e677bb          	remuw	a5,a2,a4
    800074f4:	00002d97          	auipc	s11,0x2
    800074f8:	624d8d93          	addi	s11,s11,1572 # 80009b18 <digits>
    800074fc:	00900593          	li	a1,9
    80007500:	0006051b          	sext.w	a0,a2
    80007504:	00000c93          	li	s9,0
    80007508:	02079793          	slli	a5,a5,0x20
    8000750c:	0207d793          	srli	a5,a5,0x20
    80007510:	00fd87b3          	add	a5,s11,a5
    80007514:	0007c783          	lbu	a5,0(a5)
    80007518:	02e656bb          	divuw	a3,a2,a4
    8000751c:	f8f40023          	sb	a5,-128(s0)
    80007520:	14c5d863          	bge	a1,a2,80007670 <__printf+0x278>
    80007524:	06300593          	li	a1,99
    80007528:	00100c93          	li	s9,1
    8000752c:	02e6f7bb          	remuw	a5,a3,a4
    80007530:	02079793          	slli	a5,a5,0x20
    80007534:	0207d793          	srli	a5,a5,0x20
    80007538:	00fd87b3          	add	a5,s11,a5
    8000753c:	0007c783          	lbu	a5,0(a5)
    80007540:	02e6d73b          	divuw	a4,a3,a4
    80007544:	f8f400a3          	sb	a5,-127(s0)
    80007548:	12a5f463          	bgeu	a1,a0,80007670 <__printf+0x278>
    8000754c:	00a00693          	li	a3,10
    80007550:	00900593          	li	a1,9
    80007554:	02d777bb          	remuw	a5,a4,a3
    80007558:	02079793          	slli	a5,a5,0x20
    8000755c:	0207d793          	srli	a5,a5,0x20
    80007560:	00fd87b3          	add	a5,s11,a5
    80007564:	0007c503          	lbu	a0,0(a5)
    80007568:	02d757bb          	divuw	a5,a4,a3
    8000756c:	f8a40123          	sb	a0,-126(s0)
    80007570:	48e5f263          	bgeu	a1,a4,800079f4 <__printf+0x5fc>
    80007574:	06300513          	li	a0,99
    80007578:	02d7f5bb          	remuw	a1,a5,a3
    8000757c:	02059593          	slli	a1,a1,0x20
    80007580:	0205d593          	srli	a1,a1,0x20
    80007584:	00bd85b3          	add	a1,s11,a1
    80007588:	0005c583          	lbu	a1,0(a1)
    8000758c:	02d7d7bb          	divuw	a5,a5,a3
    80007590:	f8b401a3          	sb	a1,-125(s0)
    80007594:	48e57263          	bgeu	a0,a4,80007a18 <__printf+0x620>
    80007598:	3e700513          	li	a0,999
    8000759c:	02d7f5bb          	remuw	a1,a5,a3
    800075a0:	02059593          	slli	a1,a1,0x20
    800075a4:	0205d593          	srli	a1,a1,0x20
    800075a8:	00bd85b3          	add	a1,s11,a1
    800075ac:	0005c583          	lbu	a1,0(a1)
    800075b0:	02d7d7bb          	divuw	a5,a5,a3
    800075b4:	f8b40223          	sb	a1,-124(s0)
    800075b8:	46e57663          	bgeu	a0,a4,80007a24 <__printf+0x62c>
    800075bc:	02d7f5bb          	remuw	a1,a5,a3
    800075c0:	02059593          	slli	a1,a1,0x20
    800075c4:	0205d593          	srli	a1,a1,0x20
    800075c8:	00bd85b3          	add	a1,s11,a1
    800075cc:	0005c583          	lbu	a1,0(a1)
    800075d0:	02d7d7bb          	divuw	a5,a5,a3
    800075d4:	f8b402a3          	sb	a1,-123(s0)
    800075d8:	46ea7863          	bgeu	s4,a4,80007a48 <__printf+0x650>
    800075dc:	02d7f5bb          	remuw	a1,a5,a3
    800075e0:	02059593          	slli	a1,a1,0x20
    800075e4:	0205d593          	srli	a1,a1,0x20
    800075e8:	00bd85b3          	add	a1,s11,a1
    800075ec:	0005c583          	lbu	a1,0(a1)
    800075f0:	02d7d7bb          	divuw	a5,a5,a3
    800075f4:	f8b40323          	sb	a1,-122(s0)
    800075f8:	3eeaf863          	bgeu	s5,a4,800079e8 <__printf+0x5f0>
    800075fc:	02d7f5bb          	remuw	a1,a5,a3
    80007600:	02059593          	slli	a1,a1,0x20
    80007604:	0205d593          	srli	a1,a1,0x20
    80007608:	00bd85b3          	add	a1,s11,a1
    8000760c:	0005c583          	lbu	a1,0(a1)
    80007610:	02d7d7bb          	divuw	a5,a5,a3
    80007614:	f8b403a3          	sb	a1,-121(s0)
    80007618:	42eb7e63          	bgeu	s6,a4,80007a54 <__printf+0x65c>
    8000761c:	02d7f5bb          	remuw	a1,a5,a3
    80007620:	02059593          	slli	a1,a1,0x20
    80007624:	0205d593          	srli	a1,a1,0x20
    80007628:	00bd85b3          	add	a1,s11,a1
    8000762c:	0005c583          	lbu	a1,0(a1)
    80007630:	02d7d7bb          	divuw	a5,a5,a3
    80007634:	f8b40423          	sb	a1,-120(s0)
    80007638:	42ebfc63          	bgeu	s7,a4,80007a70 <__printf+0x678>
    8000763c:	02079793          	slli	a5,a5,0x20
    80007640:	0207d793          	srli	a5,a5,0x20
    80007644:	00fd8db3          	add	s11,s11,a5
    80007648:	000dc703          	lbu	a4,0(s11)
    8000764c:	00a00793          	li	a5,10
    80007650:	00900c93          	li	s9,9
    80007654:	f8e404a3          	sb	a4,-119(s0)
    80007658:	00065c63          	bgez	a2,80007670 <__printf+0x278>
    8000765c:	f9040713          	addi	a4,s0,-112
    80007660:	00f70733          	add	a4,a4,a5
    80007664:	02d00693          	li	a3,45
    80007668:	fed70823          	sb	a3,-16(a4)
    8000766c:	00078c93          	mv	s9,a5
    80007670:	f8040793          	addi	a5,s0,-128
    80007674:	01978cb3          	add	s9,a5,s9
    80007678:	f7f40d13          	addi	s10,s0,-129
    8000767c:	000cc503          	lbu	a0,0(s9)
    80007680:	fffc8c93          	addi	s9,s9,-1
    80007684:	00000097          	auipc	ra,0x0
    80007688:	b90080e7          	jalr	-1136(ra) # 80007214 <consputc>
    8000768c:	ffac98e3          	bne	s9,s10,8000767c <__printf+0x284>
    80007690:	00094503          	lbu	a0,0(s2)
    80007694:	e00514e3          	bnez	a0,8000749c <__printf+0xa4>
    80007698:	1a0c1663          	bnez	s8,80007844 <__printf+0x44c>
    8000769c:	08813083          	ld	ra,136(sp)
    800076a0:	08013403          	ld	s0,128(sp)
    800076a4:	07813483          	ld	s1,120(sp)
    800076a8:	07013903          	ld	s2,112(sp)
    800076ac:	06813983          	ld	s3,104(sp)
    800076b0:	06013a03          	ld	s4,96(sp)
    800076b4:	05813a83          	ld	s5,88(sp)
    800076b8:	05013b03          	ld	s6,80(sp)
    800076bc:	04813b83          	ld	s7,72(sp)
    800076c0:	04013c03          	ld	s8,64(sp)
    800076c4:	03813c83          	ld	s9,56(sp)
    800076c8:	03013d03          	ld	s10,48(sp)
    800076cc:	02813d83          	ld	s11,40(sp)
    800076d0:	0d010113          	addi	sp,sp,208
    800076d4:	00008067          	ret
    800076d8:	07300713          	li	a4,115
    800076dc:	1ce78a63          	beq	a5,a4,800078b0 <__printf+0x4b8>
    800076e0:	07800713          	li	a4,120
    800076e4:	1ee79e63          	bne	a5,a4,800078e0 <__printf+0x4e8>
    800076e8:	f7843783          	ld	a5,-136(s0)
    800076ec:	0007a703          	lw	a4,0(a5)
    800076f0:	00878793          	addi	a5,a5,8
    800076f4:	f6f43c23          	sd	a5,-136(s0)
    800076f8:	28074263          	bltz	a4,8000797c <__printf+0x584>
    800076fc:	00002d97          	auipc	s11,0x2
    80007700:	41cd8d93          	addi	s11,s11,1052 # 80009b18 <digits>
    80007704:	00f77793          	andi	a5,a4,15
    80007708:	00fd87b3          	add	a5,s11,a5
    8000770c:	0007c683          	lbu	a3,0(a5)
    80007710:	00f00613          	li	a2,15
    80007714:	0007079b          	sext.w	a5,a4
    80007718:	f8d40023          	sb	a3,-128(s0)
    8000771c:	0047559b          	srliw	a1,a4,0x4
    80007720:	0047569b          	srliw	a3,a4,0x4
    80007724:	00000c93          	li	s9,0
    80007728:	0ee65063          	bge	a2,a4,80007808 <__printf+0x410>
    8000772c:	00f6f693          	andi	a3,a3,15
    80007730:	00dd86b3          	add	a3,s11,a3
    80007734:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    80007738:	0087d79b          	srliw	a5,a5,0x8
    8000773c:	00100c93          	li	s9,1
    80007740:	f8d400a3          	sb	a3,-127(s0)
    80007744:	0cb67263          	bgeu	a2,a1,80007808 <__printf+0x410>
    80007748:	00f7f693          	andi	a3,a5,15
    8000774c:	00dd86b3          	add	a3,s11,a3
    80007750:	0006c583          	lbu	a1,0(a3)
    80007754:	00f00613          	li	a2,15
    80007758:	0047d69b          	srliw	a3,a5,0x4
    8000775c:	f8b40123          	sb	a1,-126(s0)
    80007760:	0047d593          	srli	a1,a5,0x4
    80007764:	28f67e63          	bgeu	a2,a5,80007a00 <__printf+0x608>
    80007768:	00f6f693          	andi	a3,a3,15
    8000776c:	00dd86b3          	add	a3,s11,a3
    80007770:	0006c503          	lbu	a0,0(a3)
    80007774:	0087d813          	srli	a6,a5,0x8
    80007778:	0087d69b          	srliw	a3,a5,0x8
    8000777c:	f8a401a3          	sb	a0,-125(s0)
    80007780:	28b67663          	bgeu	a2,a1,80007a0c <__printf+0x614>
    80007784:	00f6f693          	andi	a3,a3,15
    80007788:	00dd86b3          	add	a3,s11,a3
    8000778c:	0006c583          	lbu	a1,0(a3)
    80007790:	00c7d513          	srli	a0,a5,0xc
    80007794:	00c7d69b          	srliw	a3,a5,0xc
    80007798:	f8b40223          	sb	a1,-124(s0)
    8000779c:	29067a63          	bgeu	a2,a6,80007a30 <__printf+0x638>
    800077a0:	00f6f693          	andi	a3,a3,15
    800077a4:	00dd86b3          	add	a3,s11,a3
    800077a8:	0006c583          	lbu	a1,0(a3)
    800077ac:	0107d813          	srli	a6,a5,0x10
    800077b0:	0107d69b          	srliw	a3,a5,0x10
    800077b4:	f8b402a3          	sb	a1,-123(s0)
    800077b8:	28a67263          	bgeu	a2,a0,80007a3c <__printf+0x644>
    800077bc:	00f6f693          	andi	a3,a3,15
    800077c0:	00dd86b3          	add	a3,s11,a3
    800077c4:	0006c683          	lbu	a3,0(a3)
    800077c8:	0147d79b          	srliw	a5,a5,0x14
    800077cc:	f8d40323          	sb	a3,-122(s0)
    800077d0:	21067663          	bgeu	a2,a6,800079dc <__printf+0x5e4>
    800077d4:	02079793          	slli	a5,a5,0x20
    800077d8:	0207d793          	srli	a5,a5,0x20
    800077dc:	00fd8db3          	add	s11,s11,a5
    800077e0:	000dc683          	lbu	a3,0(s11)
    800077e4:	00800793          	li	a5,8
    800077e8:	00700c93          	li	s9,7
    800077ec:	f8d403a3          	sb	a3,-121(s0)
    800077f0:	00075c63          	bgez	a4,80007808 <__printf+0x410>
    800077f4:	f9040713          	addi	a4,s0,-112
    800077f8:	00f70733          	add	a4,a4,a5
    800077fc:	02d00693          	li	a3,45
    80007800:	fed70823          	sb	a3,-16(a4)
    80007804:	00078c93          	mv	s9,a5
    80007808:	f8040793          	addi	a5,s0,-128
    8000780c:	01978cb3          	add	s9,a5,s9
    80007810:	f7f40d13          	addi	s10,s0,-129
    80007814:	000cc503          	lbu	a0,0(s9)
    80007818:	fffc8c93          	addi	s9,s9,-1
    8000781c:	00000097          	auipc	ra,0x0
    80007820:	9f8080e7          	jalr	-1544(ra) # 80007214 <consputc>
    80007824:	ff9d18e3          	bne	s10,s9,80007814 <__printf+0x41c>
    80007828:	0100006f          	j	80007838 <__printf+0x440>
    8000782c:	00000097          	auipc	ra,0x0
    80007830:	9e8080e7          	jalr	-1560(ra) # 80007214 <consputc>
    80007834:	000c8493          	mv	s1,s9
    80007838:	00094503          	lbu	a0,0(s2)
    8000783c:	c60510e3          	bnez	a0,8000749c <__printf+0xa4>
    80007840:	e40c0ee3          	beqz	s8,8000769c <__printf+0x2a4>
    80007844:	00005517          	auipc	a0,0x5
    80007848:	64c50513          	addi	a0,a0,1612 # 8000ce90 <pr>
    8000784c:	00001097          	auipc	ra,0x1
    80007850:	94c080e7          	jalr	-1716(ra) # 80008198 <release>
    80007854:	e49ff06f          	j	8000769c <__printf+0x2a4>
    80007858:	f7843783          	ld	a5,-136(s0)
    8000785c:	03000513          	li	a0,48
    80007860:	01000d13          	li	s10,16
    80007864:	00878713          	addi	a4,a5,8
    80007868:	0007bc83          	ld	s9,0(a5)
    8000786c:	f6e43c23          	sd	a4,-136(s0)
    80007870:	00000097          	auipc	ra,0x0
    80007874:	9a4080e7          	jalr	-1628(ra) # 80007214 <consputc>
    80007878:	07800513          	li	a0,120
    8000787c:	00000097          	auipc	ra,0x0
    80007880:	998080e7          	jalr	-1640(ra) # 80007214 <consputc>
    80007884:	00002d97          	auipc	s11,0x2
    80007888:	294d8d93          	addi	s11,s11,660 # 80009b18 <digits>
    8000788c:	03ccd793          	srli	a5,s9,0x3c
    80007890:	00fd87b3          	add	a5,s11,a5
    80007894:	0007c503          	lbu	a0,0(a5)
    80007898:	fffd0d1b          	addiw	s10,s10,-1
    8000789c:	004c9c93          	slli	s9,s9,0x4
    800078a0:	00000097          	auipc	ra,0x0
    800078a4:	974080e7          	jalr	-1676(ra) # 80007214 <consputc>
    800078a8:	fe0d12e3          	bnez	s10,8000788c <__printf+0x494>
    800078ac:	f8dff06f          	j	80007838 <__printf+0x440>
    800078b0:	f7843783          	ld	a5,-136(s0)
    800078b4:	0007bc83          	ld	s9,0(a5)
    800078b8:	00878793          	addi	a5,a5,8
    800078bc:	f6f43c23          	sd	a5,-136(s0)
    800078c0:	000c9a63          	bnez	s9,800078d4 <__printf+0x4dc>
    800078c4:	1080006f          	j	800079cc <__printf+0x5d4>
    800078c8:	001c8c93          	addi	s9,s9,1
    800078cc:	00000097          	auipc	ra,0x0
    800078d0:	948080e7          	jalr	-1720(ra) # 80007214 <consputc>
    800078d4:	000cc503          	lbu	a0,0(s9)
    800078d8:	fe0518e3          	bnez	a0,800078c8 <__printf+0x4d0>
    800078dc:	f5dff06f          	j	80007838 <__printf+0x440>
    800078e0:	02500513          	li	a0,37
    800078e4:	00000097          	auipc	ra,0x0
    800078e8:	930080e7          	jalr	-1744(ra) # 80007214 <consputc>
    800078ec:	000c8513          	mv	a0,s9
    800078f0:	00000097          	auipc	ra,0x0
    800078f4:	924080e7          	jalr	-1756(ra) # 80007214 <consputc>
    800078f8:	f41ff06f          	j	80007838 <__printf+0x440>
    800078fc:	02500513          	li	a0,37
    80007900:	00000097          	auipc	ra,0x0
    80007904:	914080e7          	jalr	-1772(ra) # 80007214 <consputc>
    80007908:	f31ff06f          	j	80007838 <__printf+0x440>
    8000790c:	00030513          	mv	a0,t1
    80007910:	00000097          	auipc	ra,0x0
    80007914:	7bc080e7          	jalr	1980(ra) # 800080cc <acquire>
    80007918:	b4dff06f          	j	80007464 <__printf+0x6c>
    8000791c:	40c0053b          	negw	a0,a2
    80007920:	00a00713          	li	a4,10
    80007924:	02e576bb          	remuw	a3,a0,a4
    80007928:	00002d97          	auipc	s11,0x2
    8000792c:	1f0d8d93          	addi	s11,s11,496 # 80009b18 <digits>
    80007930:	ff700593          	li	a1,-9
    80007934:	02069693          	slli	a3,a3,0x20
    80007938:	0206d693          	srli	a3,a3,0x20
    8000793c:	00dd86b3          	add	a3,s11,a3
    80007940:	0006c683          	lbu	a3,0(a3)
    80007944:	02e557bb          	divuw	a5,a0,a4
    80007948:	f8d40023          	sb	a3,-128(s0)
    8000794c:	10b65e63          	bge	a2,a1,80007a68 <__printf+0x670>
    80007950:	06300593          	li	a1,99
    80007954:	02e7f6bb          	remuw	a3,a5,a4
    80007958:	02069693          	slli	a3,a3,0x20
    8000795c:	0206d693          	srli	a3,a3,0x20
    80007960:	00dd86b3          	add	a3,s11,a3
    80007964:	0006c683          	lbu	a3,0(a3)
    80007968:	02e7d73b          	divuw	a4,a5,a4
    8000796c:	00200793          	li	a5,2
    80007970:	f8d400a3          	sb	a3,-127(s0)
    80007974:	bca5ece3          	bltu	a1,a0,8000754c <__printf+0x154>
    80007978:	ce5ff06f          	j	8000765c <__printf+0x264>
    8000797c:	40e007bb          	negw	a5,a4
    80007980:	00002d97          	auipc	s11,0x2
    80007984:	198d8d93          	addi	s11,s11,408 # 80009b18 <digits>
    80007988:	00f7f693          	andi	a3,a5,15
    8000798c:	00dd86b3          	add	a3,s11,a3
    80007990:	0006c583          	lbu	a1,0(a3)
    80007994:	ff100613          	li	a2,-15
    80007998:	0047d69b          	srliw	a3,a5,0x4
    8000799c:	f8b40023          	sb	a1,-128(s0)
    800079a0:	0047d59b          	srliw	a1,a5,0x4
    800079a4:	0ac75e63          	bge	a4,a2,80007a60 <__printf+0x668>
    800079a8:	00f6f693          	andi	a3,a3,15
    800079ac:	00dd86b3          	add	a3,s11,a3
    800079b0:	0006c603          	lbu	a2,0(a3)
    800079b4:	00f00693          	li	a3,15
    800079b8:	0087d79b          	srliw	a5,a5,0x8
    800079bc:	f8c400a3          	sb	a2,-127(s0)
    800079c0:	d8b6e4e3          	bltu	a3,a1,80007748 <__printf+0x350>
    800079c4:	00200793          	li	a5,2
    800079c8:	e2dff06f          	j	800077f4 <__printf+0x3fc>
    800079cc:	00002c97          	auipc	s9,0x2
    800079d0:	12cc8c93          	addi	s9,s9,300 # 80009af8 <_ZTV9Semaphore+0x158>
    800079d4:	02800513          	li	a0,40
    800079d8:	ef1ff06f          	j	800078c8 <__printf+0x4d0>
    800079dc:	00700793          	li	a5,7
    800079e0:	00600c93          	li	s9,6
    800079e4:	e0dff06f          	j	800077f0 <__printf+0x3f8>
    800079e8:	00700793          	li	a5,7
    800079ec:	00600c93          	li	s9,6
    800079f0:	c69ff06f          	j	80007658 <__printf+0x260>
    800079f4:	00300793          	li	a5,3
    800079f8:	00200c93          	li	s9,2
    800079fc:	c5dff06f          	j	80007658 <__printf+0x260>
    80007a00:	00300793          	li	a5,3
    80007a04:	00200c93          	li	s9,2
    80007a08:	de9ff06f          	j	800077f0 <__printf+0x3f8>
    80007a0c:	00400793          	li	a5,4
    80007a10:	00300c93          	li	s9,3
    80007a14:	dddff06f          	j	800077f0 <__printf+0x3f8>
    80007a18:	00400793          	li	a5,4
    80007a1c:	00300c93          	li	s9,3
    80007a20:	c39ff06f          	j	80007658 <__printf+0x260>
    80007a24:	00500793          	li	a5,5
    80007a28:	00400c93          	li	s9,4
    80007a2c:	c2dff06f          	j	80007658 <__printf+0x260>
    80007a30:	00500793          	li	a5,5
    80007a34:	00400c93          	li	s9,4
    80007a38:	db9ff06f          	j	800077f0 <__printf+0x3f8>
    80007a3c:	00600793          	li	a5,6
    80007a40:	00500c93          	li	s9,5
    80007a44:	dadff06f          	j	800077f0 <__printf+0x3f8>
    80007a48:	00600793          	li	a5,6
    80007a4c:	00500c93          	li	s9,5
    80007a50:	c09ff06f          	j	80007658 <__printf+0x260>
    80007a54:	00800793          	li	a5,8
    80007a58:	00700c93          	li	s9,7
    80007a5c:	bfdff06f          	j	80007658 <__printf+0x260>
    80007a60:	00100793          	li	a5,1
    80007a64:	d91ff06f          	j	800077f4 <__printf+0x3fc>
    80007a68:	00100793          	li	a5,1
    80007a6c:	bf1ff06f          	j	8000765c <__printf+0x264>
    80007a70:	00900793          	li	a5,9
    80007a74:	00800c93          	li	s9,8
    80007a78:	be1ff06f          	j	80007658 <__printf+0x260>
    80007a7c:	00002517          	auipc	a0,0x2
    80007a80:	08450513          	addi	a0,a0,132 # 80009b00 <_ZTV9Semaphore+0x160>
    80007a84:	00000097          	auipc	ra,0x0
    80007a88:	918080e7          	jalr	-1768(ra) # 8000739c <panic>

0000000080007a8c <printfinit>:
    80007a8c:	fe010113          	addi	sp,sp,-32
    80007a90:	00813823          	sd	s0,16(sp)
    80007a94:	00913423          	sd	s1,8(sp)
    80007a98:	00113c23          	sd	ra,24(sp)
    80007a9c:	02010413          	addi	s0,sp,32
    80007aa0:	00005497          	auipc	s1,0x5
    80007aa4:	3f048493          	addi	s1,s1,1008 # 8000ce90 <pr>
    80007aa8:	00048513          	mv	a0,s1
    80007aac:	00002597          	auipc	a1,0x2
    80007ab0:	06458593          	addi	a1,a1,100 # 80009b10 <_ZTV9Semaphore+0x170>
    80007ab4:	00000097          	auipc	ra,0x0
    80007ab8:	5f4080e7          	jalr	1524(ra) # 800080a8 <initlock>
    80007abc:	01813083          	ld	ra,24(sp)
    80007ac0:	01013403          	ld	s0,16(sp)
    80007ac4:	0004ac23          	sw	zero,24(s1)
    80007ac8:	00813483          	ld	s1,8(sp)
    80007acc:	02010113          	addi	sp,sp,32
    80007ad0:	00008067          	ret

0000000080007ad4 <uartinit>:
    80007ad4:	ff010113          	addi	sp,sp,-16
    80007ad8:	00813423          	sd	s0,8(sp)
    80007adc:	01010413          	addi	s0,sp,16
    80007ae0:	100007b7          	lui	a5,0x10000
    80007ae4:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    80007ae8:	f8000713          	li	a4,-128
    80007aec:	00e781a3          	sb	a4,3(a5)
    80007af0:	00300713          	li	a4,3
    80007af4:	00e78023          	sb	a4,0(a5)
    80007af8:	000780a3          	sb	zero,1(a5)
    80007afc:	00e781a3          	sb	a4,3(a5)
    80007b00:	00700693          	li	a3,7
    80007b04:	00d78123          	sb	a3,2(a5)
    80007b08:	00e780a3          	sb	a4,1(a5)
    80007b0c:	00813403          	ld	s0,8(sp)
    80007b10:	01010113          	addi	sp,sp,16
    80007b14:	00008067          	ret

0000000080007b18 <uartputc>:
    80007b18:	00004797          	auipc	a5,0x4
    80007b1c:	1087a783          	lw	a5,264(a5) # 8000bc20 <panicked>
    80007b20:	00078463          	beqz	a5,80007b28 <uartputc+0x10>
    80007b24:	0000006f          	j	80007b24 <uartputc+0xc>
    80007b28:	fd010113          	addi	sp,sp,-48
    80007b2c:	02813023          	sd	s0,32(sp)
    80007b30:	00913c23          	sd	s1,24(sp)
    80007b34:	01213823          	sd	s2,16(sp)
    80007b38:	01313423          	sd	s3,8(sp)
    80007b3c:	02113423          	sd	ra,40(sp)
    80007b40:	03010413          	addi	s0,sp,48
    80007b44:	00004917          	auipc	s2,0x4
    80007b48:	0e490913          	addi	s2,s2,228 # 8000bc28 <uart_tx_r>
    80007b4c:	00093783          	ld	a5,0(s2)
    80007b50:	00004497          	auipc	s1,0x4
    80007b54:	0e048493          	addi	s1,s1,224 # 8000bc30 <uart_tx_w>
    80007b58:	0004b703          	ld	a4,0(s1)
    80007b5c:	02078693          	addi	a3,a5,32
    80007b60:	00050993          	mv	s3,a0
    80007b64:	02e69c63          	bne	a3,a4,80007b9c <uartputc+0x84>
    80007b68:	00001097          	auipc	ra,0x1
    80007b6c:	834080e7          	jalr	-1996(ra) # 8000839c <push_on>
    80007b70:	00093783          	ld	a5,0(s2)
    80007b74:	0004b703          	ld	a4,0(s1)
    80007b78:	02078793          	addi	a5,a5,32
    80007b7c:	00e79463          	bne	a5,a4,80007b84 <uartputc+0x6c>
    80007b80:	0000006f          	j	80007b80 <uartputc+0x68>
    80007b84:	00001097          	auipc	ra,0x1
    80007b88:	88c080e7          	jalr	-1908(ra) # 80008410 <pop_on>
    80007b8c:	00093783          	ld	a5,0(s2)
    80007b90:	0004b703          	ld	a4,0(s1)
    80007b94:	02078693          	addi	a3,a5,32
    80007b98:	fce688e3          	beq	a3,a4,80007b68 <uartputc+0x50>
    80007b9c:	01f77693          	andi	a3,a4,31
    80007ba0:	00005597          	auipc	a1,0x5
    80007ba4:	31058593          	addi	a1,a1,784 # 8000ceb0 <uart_tx_buf>
    80007ba8:	00d586b3          	add	a3,a1,a3
    80007bac:	00170713          	addi	a4,a4,1
    80007bb0:	01368023          	sb	s3,0(a3)
    80007bb4:	00e4b023          	sd	a4,0(s1)
    80007bb8:	10000637          	lui	a2,0x10000
    80007bbc:	02f71063          	bne	a4,a5,80007bdc <uartputc+0xc4>
    80007bc0:	0340006f          	j	80007bf4 <uartputc+0xdc>
    80007bc4:	00074703          	lbu	a4,0(a4)
    80007bc8:	00f93023          	sd	a5,0(s2)
    80007bcc:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80007bd0:	00093783          	ld	a5,0(s2)
    80007bd4:	0004b703          	ld	a4,0(s1)
    80007bd8:	00f70e63          	beq	a4,a5,80007bf4 <uartputc+0xdc>
    80007bdc:	00564683          	lbu	a3,5(a2)
    80007be0:	01f7f713          	andi	a4,a5,31
    80007be4:	00e58733          	add	a4,a1,a4
    80007be8:	0206f693          	andi	a3,a3,32
    80007bec:	00178793          	addi	a5,a5,1
    80007bf0:	fc069ae3          	bnez	a3,80007bc4 <uartputc+0xac>
    80007bf4:	02813083          	ld	ra,40(sp)
    80007bf8:	02013403          	ld	s0,32(sp)
    80007bfc:	01813483          	ld	s1,24(sp)
    80007c00:	01013903          	ld	s2,16(sp)
    80007c04:	00813983          	ld	s3,8(sp)
    80007c08:	03010113          	addi	sp,sp,48
    80007c0c:	00008067          	ret

0000000080007c10 <uartputc_sync>:
    80007c10:	ff010113          	addi	sp,sp,-16
    80007c14:	00813423          	sd	s0,8(sp)
    80007c18:	01010413          	addi	s0,sp,16
    80007c1c:	00004717          	auipc	a4,0x4
    80007c20:	00472703          	lw	a4,4(a4) # 8000bc20 <panicked>
    80007c24:	02071663          	bnez	a4,80007c50 <uartputc_sync+0x40>
    80007c28:	00050793          	mv	a5,a0
    80007c2c:	100006b7          	lui	a3,0x10000
    80007c30:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80007c34:	02077713          	andi	a4,a4,32
    80007c38:	fe070ce3          	beqz	a4,80007c30 <uartputc_sync+0x20>
    80007c3c:	0ff7f793          	andi	a5,a5,255
    80007c40:	00f68023          	sb	a5,0(a3)
    80007c44:	00813403          	ld	s0,8(sp)
    80007c48:	01010113          	addi	sp,sp,16
    80007c4c:	00008067          	ret
    80007c50:	0000006f          	j	80007c50 <uartputc_sync+0x40>

0000000080007c54 <uartstart>:
    80007c54:	ff010113          	addi	sp,sp,-16
    80007c58:	00813423          	sd	s0,8(sp)
    80007c5c:	01010413          	addi	s0,sp,16
    80007c60:	00004617          	auipc	a2,0x4
    80007c64:	fc860613          	addi	a2,a2,-56 # 8000bc28 <uart_tx_r>
    80007c68:	00004517          	auipc	a0,0x4
    80007c6c:	fc850513          	addi	a0,a0,-56 # 8000bc30 <uart_tx_w>
    80007c70:	00063783          	ld	a5,0(a2)
    80007c74:	00053703          	ld	a4,0(a0)
    80007c78:	04f70263          	beq	a4,a5,80007cbc <uartstart+0x68>
    80007c7c:	100005b7          	lui	a1,0x10000
    80007c80:	00005817          	auipc	a6,0x5
    80007c84:	23080813          	addi	a6,a6,560 # 8000ceb0 <uart_tx_buf>
    80007c88:	01c0006f          	j	80007ca4 <uartstart+0x50>
    80007c8c:	0006c703          	lbu	a4,0(a3)
    80007c90:	00f63023          	sd	a5,0(a2)
    80007c94:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007c98:	00063783          	ld	a5,0(a2)
    80007c9c:	00053703          	ld	a4,0(a0)
    80007ca0:	00f70e63          	beq	a4,a5,80007cbc <uartstart+0x68>
    80007ca4:	01f7f713          	andi	a4,a5,31
    80007ca8:	00e806b3          	add	a3,a6,a4
    80007cac:	0055c703          	lbu	a4,5(a1)
    80007cb0:	00178793          	addi	a5,a5,1
    80007cb4:	02077713          	andi	a4,a4,32
    80007cb8:	fc071ae3          	bnez	a4,80007c8c <uartstart+0x38>
    80007cbc:	00813403          	ld	s0,8(sp)
    80007cc0:	01010113          	addi	sp,sp,16
    80007cc4:	00008067          	ret

0000000080007cc8 <uartgetc>:
    80007cc8:	ff010113          	addi	sp,sp,-16
    80007ccc:	00813423          	sd	s0,8(sp)
    80007cd0:	01010413          	addi	s0,sp,16
    80007cd4:	10000737          	lui	a4,0x10000
    80007cd8:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    80007cdc:	0017f793          	andi	a5,a5,1
    80007ce0:	00078c63          	beqz	a5,80007cf8 <uartgetc+0x30>
    80007ce4:	00074503          	lbu	a0,0(a4)
    80007ce8:	0ff57513          	andi	a0,a0,255
    80007cec:	00813403          	ld	s0,8(sp)
    80007cf0:	01010113          	addi	sp,sp,16
    80007cf4:	00008067          	ret
    80007cf8:	fff00513          	li	a0,-1
    80007cfc:	ff1ff06f          	j	80007cec <uartgetc+0x24>

0000000080007d00 <uartintr>:
    80007d00:	100007b7          	lui	a5,0x10000
    80007d04:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80007d08:	0017f793          	andi	a5,a5,1
    80007d0c:	0a078463          	beqz	a5,80007db4 <uartintr+0xb4>
    80007d10:	fe010113          	addi	sp,sp,-32
    80007d14:	00813823          	sd	s0,16(sp)
    80007d18:	00913423          	sd	s1,8(sp)
    80007d1c:	00113c23          	sd	ra,24(sp)
    80007d20:	02010413          	addi	s0,sp,32
    80007d24:	100004b7          	lui	s1,0x10000
    80007d28:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    80007d2c:	0ff57513          	andi	a0,a0,255
    80007d30:	fffff097          	auipc	ra,0xfffff
    80007d34:	534080e7          	jalr	1332(ra) # 80007264 <consoleintr>
    80007d38:	0054c783          	lbu	a5,5(s1)
    80007d3c:	0017f793          	andi	a5,a5,1
    80007d40:	fe0794e3          	bnez	a5,80007d28 <uartintr+0x28>
    80007d44:	00004617          	auipc	a2,0x4
    80007d48:	ee460613          	addi	a2,a2,-284 # 8000bc28 <uart_tx_r>
    80007d4c:	00004517          	auipc	a0,0x4
    80007d50:	ee450513          	addi	a0,a0,-284 # 8000bc30 <uart_tx_w>
    80007d54:	00063783          	ld	a5,0(a2)
    80007d58:	00053703          	ld	a4,0(a0)
    80007d5c:	04f70263          	beq	a4,a5,80007da0 <uartintr+0xa0>
    80007d60:	100005b7          	lui	a1,0x10000
    80007d64:	00005817          	auipc	a6,0x5
    80007d68:	14c80813          	addi	a6,a6,332 # 8000ceb0 <uart_tx_buf>
    80007d6c:	01c0006f          	j	80007d88 <uartintr+0x88>
    80007d70:	0006c703          	lbu	a4,0(a3)
    80007d74:	00f63023          	sd	a5,0(a2)
    80007d78:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007d7c:	00063783          	ld	a5,0(a2)
    80007d80:	00053703          	ld	a4,0(a0)
    80007d84:	00f70e63          	beq	a4,a5,80007da0 <uartintr+0xa0>
    80007d88:	01f7f713          	andi	a4,a5,31
    80007d8c:	00e806b3          	add	a3,a6,a4
    80007d90:	0055c703          	lbu	a4,5(a1)
    80007d94:	00178793          	addi	a5,a5,1
    80007d98:	02077713          	andi	a4,a4,32
    80007d9c:	fc071ae3          	bnez	a4,80007d70 <uartintr+0x70>
    80007da0:	01813083          	ld	ra,24(sp)
    80007da4:	01013403          	ld	s0,16(sp)
    80007da8:	00813483          	ld	s1,8(sp)
    80007dac:	02010113          	addi	sp,sp,32
    80007db0:	00008067          	ret
    80007db4:	00004617          	auipc	a2,0x4
    80007db8:	e7460613          	addi	a2,a2,-396 # 8000bc28 <uart_tx_r>
    80007dbc:	00004517          	auipc	a0,0x4
    80007dc0:	e7450513          	addi	a0,a0,-396 # 8000bc30 <uart_tx_w>
    80007dc4:	00063783          	ld	a5,0(a2)
    80007dc8:	00053703          	ld	a4,0(a0)
    80007dcc:	04f70263          	beq	a4,a5,80007e10 <uartintr+0x110>
    80007dd0:	100005b7          	lui	a1,0x10000
    80007dd4:	00005817          	auipc	a6,0x5
    80007dd8:	0dc80813          	addi	a6,a6,220 # 8000ceb0 <uart_tx_buf>
    80007ddc:	01c0006f          	j	80007df8 <uartintr+0xf8>
    80007de0:	0006c703          	lbu	a4,0(a3)
    80007de4:	00f63023          	sd	a5,0(a2)
    80007de8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007dec:	00063783          	ld	a5,0(a2)
    80007df0:	00053703          	ld	a4,0(a0)
    80007df4:	02f70063          	beq	a4,a5,80007e14 <uartintr+0x114>
    80007df8:	01f7f713          	andi	a4,a5,31
    80007dfc:	00e806b3          	add	a3,a6,a4
    80007e00:	0055c703          	lbu	a4,5(a1)
    80007e04:	00178793          	addi	a5,a5,1
    80007e08:	02077713          	andi	a4,a4,32
    80007e0c:	fc071ae3          	bnez	a4,80007de0 <uartintr+0xe0>
    80007e10:	00008067          	ret
    80007e14:	00008067          	ret

0000000080007e18 <kinit>:
    80007e18:	fc010113          	addi	sp,sp,-64
    80007e1c:	02913423          	sd	s1,40(sp)
    80007e20:	fffff7b7          	lui	a5,0xfffff
    80007e24:	00006497          	auipc	s1,0x6
    80007e28:	0ab48493          	addi	s1,s1,171 # 8000decf <end+0xfff>
    80007e2c:	02813823          	sd	s0,48(sp)
    80007e30:	01313c23          	sd	s3,24(sp)
    80007e34:	00f4f4b3          	and	s1,s1,a5
    80007e38:	02113c23          	sd	ra,56(sp)
    80007e3c:	03213023          	sd	s2,32(sp)
    80007e40:	01413823          	sd	s4,16(sp)
    80007e44:	01513423          	sd	s5,8(sp)
    80007e48:	04010413          	addi	s0,sp,64
    80007e4c:	000017b7          	lui	a5,0x1
    80007e50:	01100993          	li	s3,17
    80007e54:	00f487b3          	add	a5,s1,a5
    80007e58:	01b99993          	slli	s3,s3,0x1b
    80007e5c:	06f9e063          	bltu	s3,a5,80007ebc <kinit+0xa4>
    80007e60:	00005a97          	auipc	s5,0x5
    80007e64:	070a8a93          	addi	s5,s5,112 # 8000ced0 <end>
    80007e68:	0754ec63          	bltu	s1,s5,80007ee0 <kinit+0xc8>
    80007e6c:	0734fa63          	bgeu	s1,s3,80007ee0 <kinit+0xc8>
    80007e70:	00088a37          	lui	s4,0x88
    80007e74:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80007e78:	00004917          	auipc	s2,0x4
    80007e7c:	dc090913          	addi	s2,s2,-576 # 8000bc38 <kmem>
    80007e80:	00ca1a13          	slli	s4,s4,0xc
    80007e84:	0140006f          	j	80007e98 <kinit+0x80>
    80007e88:	000017b7          	lui	a5,0x1
    80007e8c:	00f484b3          	add	s1,s1,a5
    80007e90:	0554e863          	bltu	s1,s5,80007ee0 <kinit+0xc8>
    80007e94:	0534f663          	bgeu	s1,s3,80007ee0 <kinit+0xc8>
    80007e98:	00001637          	lui	a2,0x1
    80007e9c:	00100593          	li	a1,1
    80007ea0:	00048513          	mv	a0,s1
    80007ea4:	00000097          	auipc	ra,0x0
    80007ea8:	5e4080e7          	jalr	1508(ra) # 80008488 <__memset>
    80007eac:	00093783          	ld	a5,0(s2)
    80007eb0:	00f4b023          	sd	a5,0(s1)
    80007eb4:	00993023          	sd	s1,0(s2)
    80007eb8:	fd4498e3          	bne	s1,s4,80007e88 <kinit+0x70>
    80007ebc:	03813083          	ld	ra,56(sp)
    80007ec0:	03013403          	ld	s0,48(sp)
    80007ec4:	02813483          	ld	s1,40(sp)
    80007ec8:	02013903          	ld	s2,32(sp)
    80007ecc:	01813983          	ld	s3,24(sp)
    80007ed0:	01013a03          	ld	s4,16(sp)
    80007ed4:	00813a83          	ld	s5,8(sp)
    80007ed8:	04010113          	addi	sp,sp,64
    80007edc:	00008067          	ret
    80007ee0:	00002517          	auipc	a0,0x2
    80007ee4:	c5050513          	addi	a0,a0,-944 # 80009b30 <digits+0x18>
    80007ee8:	fffff097          	auipc	ra,0xfffff
    80007eec:	4b4080e7          	jalr	1204(ra) # 8000739c <panic>

0000000080007ef0 <freerange>:
    80007ef0:	fc010113          	addi	sp,sp,-64
    80007ef4:	000017b7          	lui	a5,0x1
    80007ef8:	02913423          	sd	s1,40(sp)
    80007efc:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80007f00:	009504b3          	add	s1,a0,s1
    80007f04:	fffff537          	lui	a0,0xfffff
    80007f08:	02813823          	sd	s0,48(sp)
    80007f0c:	02113c23          	sd	ra,56(sp)
    80007f10:	03213023          	sd	s2,32(sp)
    80007f14:	01313c23          	sd	s3,24(sp)
    80007f18:	01413823          	sd	s4,16(sp)
    80007f1c:	01513423          	sd	s5,8(sp)
    80007f20:	01613023          	sd	s6,0(sp)
    80007f24:	04010413          	addi	s0,sp,64
    80007f28:	00a4f4b3          	and	s1,s1,a0
    80007f2c:	00f487b3          	add	a5,s1,a5
    80007f30:	06f5e463          	bltu	a1,a5,80007f98 <freerange+0xa8>
    80007f34:	00005a97          	auipc	s5,0x5
    80007f38:	f9ca8a93          	addi	s5,s5,-100 # 8000ced0 <end>
    80007f3c:	0954e263          	bltu	s1,s5,80007fc0 <freerange+0xd0>
    80007f40:	01100993          	li	s3,17
    80007f44:	01b99993          	slli	s3,s3,0x1b
    80007f48:	0734fc63          	bgeu	s1,s3,80007fc0 <freerange+0xd0>
    80007f4c:	00058a13          	mv	s4,a1
    80007f50:	00004917          	auipc	s2,0x4
    80007f54:	ce890913          	addi	s2,s2,-792 # 8000bc38 <kmem>
    80007f58:	00002b37          	lui	s6,0x2
    80007f5c:	0140006f          	j	80007f70 <freerange+0x80>
    80007f60:	000017b7          	lui	a5,0x1
    80007f64:	00f484b3          	add	s1,s1,a5
    80007f68:	0554ec63          	bltu	s1,s5,80007fc0 <freerange+0xd0>
    80007f6c:	0534fa63          	bgeu	s1,s3,80007fc0 <freerange+0xd0>
    80007f70:	00001637          	lui	a2,0x1
    80007f74:	00100593          	li	a1,1
    80007f78:	00048513          	mv	a0,s1
    80007f7c:	00000097          	auipc	ra,0x0
    80007f80:	50c080e7          	jalr	1292(ra) # 80008488 <__memset>
    80007f84:	00093703          	ld	a4,0(s2)
    80007f88:	016487b3          	add	a5,s1,s6
    80007f8c:	00e4b023          	sd	a4,0(s1)
    80007f90:	00993023          	sd	s1,0(s2)
    80007f94:	fcfa76e3          	bgeu	s4,a5,80007f60 <freerange+0x70>
    80007f98:	03813083          	ld	ra,56(sp)
    80007f9c:	03013403          	ld	s0,48(sp)
    80007fa0:	02813483          	ld	s1,40(sp)
    80007fa4:	02013903          	ld	s2,32(sp)
    80007fa8:	01813983          	ld	s3,24(sp)
    80007fac:	01013a03          	ld	s4,16(sp)
    80007fb0:	00813a83          	ld	s5,8(sp)
    80007fb4:	00013b03          	ld	s6,0(sp)
    80007fb8:	04010113          	addi	sp,sp,64
    80007fbc:	00008067          	ret
    80007fc0:	00002517          	auipc	a0,0x2
    80007fc4:	b7050513          	addi	a0,a0,-1168 # 80009b30 <digits+0x18>
    80007fc8:	fffff097          	auipc	ra,0xfffff
    80007fcc:	3d4080e7          	jalr	980(ra) # 8000739c <panic>

0000000080007fd0 <kfree>:
    80007fd0:	fe010113          	addi	sp,sp,-32
    80007fd4:	00813823          	sd	s0,16(sp)
    80007fd8:	00113c23          	sd	ra,24(sp)
    80007fdc:	00913423          	sd	s1,8(sp)
    80007fe0:	02010413          	addi	s0,sp,32
    80007fe4:	03451793          	slli	a5,a0,0x34
    80007fe8:	04079c63          	bnez	a5,80008040 <kfree+0x70>
    80007fec:	00005797          	auipc	a5,0x5
    80007ff0:	ee478793          	addi	a5,a5,-284 # 8000ced0 <end>
    80007ff4:	00050493          	mv	s1,a0
    80007ff8:	04f56463          	bltu	a0,a5,80008040 <kfree+0x70>
    80007ffc:	01100793          	li	a5,17
    80008000:	01b79793          	slli	a5,a5,0x1b
    80008004:	02f57e63          	bgeu	a0,a5,80008040 <kfree+0x70>
    80008008:	00001637          	lui	a2,0x1
    8000800c:	00100593          	li	a1,1
    80008010:	00000097          	auipc	ra,0x0
    80008014:	478080e7          	jalr	1144(ra) # 80008488 <__memset>
    80008018:	00004797          	auipc	a5,0x4
    8000801c:	c2078793          	addi	a5,a5,-992 # 8000bc38 <kmem>
    80008020:	0007b703          	ld	a4,0(a5)
    80008024:	01813083          	ld	ra,24(sp)
    80008028:	01013403          	ld	s0,16(sp)
    8000802c:	00e4b023          	sd	a4,0(s1)
    80008030:	0097b023          	sd	s1,0(a5)
    80008034:	00813483          	ld	s1,8(sp)
    80008038:	02010113          	addi	sp,sp,32
    8000803c:	00008067          	ret
    80008040:	00002517          	auipc	a0,0x2
    80008044:	af050513          	addi	a0,a0,-1296 # 80009b30 <digits+0x18>
    80008048:	fffff097          	auipc	ra,0xfffff
    8000804c:	354080e7          	jalr	852(ra) # 8000739c <panic>

0000000080008050 <kalloc>:
    80008050:	fe010113          	addi	sp,sp,-32
    80008054:	00813823          	sd	s0,16(sp)
    80008058:	00913423          	sd	s1,8(sp)
    8000805c:	00113c23          	sd	ra,24(sp)
    80008060:	02010413          	addi	s0,sp,32
    80008064:	00004797          	auipc	a5,0x4
    80008068:	bd478793          	addi	a5,a5,-1068 # 8000bc38 <kmem>
    8000806c:	0007b483          	ld	s1,0(a5)
    80008070:	02048063          	beqz	s1,80008090 <kalloc+0x40>
    80008074:	0004b703          	ld	a4,0(s1)
    80008078:	00001637          	lui	a2,0x1
    8000807c:	00500593          	li	a1,5
    80008080:	00048513          	mv	a0,s1
    80008084:	00e7b023          	sd	a4,0(a5)
    80008088:	00000097          	auipc	ra,0x0
    8000808c:	400080e7          	jalr	1024(ra) # 80008488 <__memset>
    80008090:	01813083          	ld	ra,24(sp)
    80008094:	01013403          	ld	s0,16(sp)
    80008098:	00048513          	mv	a0,s1
    8000809c:	00813483          	ld	s1,8(sp)
    800080a0:	02010113          	addi	sp,sp,32
    800080a4:	00008067          	ret

00000000800080a8 <initlock>:
    800080a8:	ff010113          	addi	sp,sp,-16
    800080ac:	00813423          	sd	s0,8(sp)
    800080b0:	01010413          	addi	s0,sp,16
    800080b4:	00813403          	ld	s0,8(sp)
    800080b8:	00b53423          	sd	a1,8(a0)
    800080bc:	00052023          	sw	zero,0(a0)
    800080c0:	00053823          	sd	zero,16(a0)
    800080c4:	01010113          	addi	sp,sp,16
    800080c8:	00008067          	ret

00000000800080cc <acquire>:
    800080cc:	fe010113          	addi	sp,sp,-32
    800080d0:	00813823          	sd	s0,16(sp)
    800080d4:	00913423          	sd	s1,8(sp)
    800080d8:	00113c23          	sd	ra,24(sp)
    800080dc:	01213023          	sd	s2,0(sp)
    800080e0:	02010413          	addi	s0,sp,32
    800080e4:	00050493          	mv	s1,a0
    800080e8:	10002973          	csrr	s2,sstatus
    800080ec:	100027f3          	csrr	a5,sstatus
    800080f0:	ffd7f793          	andi	a5,a5,-3
    800080f4:	10079073          	csrw	sstatus,a5
    800080f8:	fffff097          	auipc	ra,0xfffff
    800080fc:	8e0080e7          	jalr	-1824(ra) # 800069d8 <mycpu>
    80008100:	07852783          	lw	a5,120(a0)
    80008104:	06078e63          	beqz	a5,80008180 <acquire+0xb4>
    80008108:	fffff097          	auipc	ra,0xfffff
    8000810c:	8d0080e7          	jalr	-1840(ra) # 800069d8 <mycpu>
    80008110:	07852783          	lw	a5,120(a0)
    80008114:	0004a703          	lw	a4,0(s1)
    80008118:	0017879b          	addiw	a5,a5,1
    8000811c:	06f52c23          	sw	a5,120(a0)
    80008120:	04071063          	bnez	a4,80008160 <acquire+0x94>
    80008124:	00100713          	li	a4,1
    80008128:	00070793          	mv	a5,a4
    8000812c:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80008130:	0007879b          	sext.w	a5,a5
    80008134:	fe079ae3          	bnez	a5,80008128 <acquire+0x5c>
    80008138:	0ff0000f          	fence
    8000813c:	fffff097          	auipc	ra,0xfffff
    80008140:	89c080e7          	jalr	-1892(ra) # 800069d8 <mycpu>
    80008144:	01813083          	ld	ra,24(sp)
    80008148:	01013403          	ld	s0,16(sp)
    8000814c:	00a4b823          	sd	a0,16(s1)
    80008150:	00013903          	ld	s2,0(sp)
    80008154:	00813483          	ld	s1,8(sp)
    80008158:	02010113          	addi	sp,sp,32
    8000815c:	00008067          	ret
    80008160:	0104b903          	ld	s2,16(s1)
    80008164:	fffff097          	auipc	ra,0xfffff
    80008168:	874080e7          	jalr	-1932(ra) # 800069d8 <mycpu>
    8000816c:	faa91ce3          	bne	s2,a0,80008124 <acquire+0x58>
    80008170:	00002517          	auipc	a0,0x2
    80008174:	9c850513          	addi	a0,a0,-1592 # 80009b38 <digits+0x20>
    80008178:	fffff097          	auipc	ra,0xfffff
    8000817c:	224080e7          	jalr	548(ra) # 8000739c <panic>
    80008180:	00195913          	srli	s2,s2,0x1
    80008184:	fffff097          	auipc	ra,0xfffff
    80008188:	854080e7          	jalr	-1964(ra) # 800069d8 <mycpu>
    8000818c:	00197913          	andi	s2,s2,1
    80008190:	07252e23          	sw	s2,124(a0)
    80008194:	f75ff06f          	j	80008108 <acquire+0x3c>

0000000080008198 <release>:
    80008198:	fe010113          	addi	sp,sp,-32
    8000819c:	00813823          	sd	s0,16(sp)
    800081a0:	00113c23          	sd	ra,24(sp)
    800081a4:	00913423          	sd	s1,8(sp)
    800081a8:	01213023          	sd	s2,0(sp)
    800081ac:	02010413          	addi	s0,sp,32
    800081b0:	00052783          	lw	a5,0(a0)
    800081b4:	00079a63          	bnez	a5,800081c8 <release+0x30>
    800081b8:	00002517          	auipc	a0,0x2
    800081bc:	98850513          	addi	a0,a0,-1656 # 80009b40 <digits+0x28>
    800081c0:	fffff097          	auipc	ra,0xfffff
    800081c4:	1dc080e7          	jalr	476(ra) # 8000739c <panic>
    800081c8:	01053903          	ld	s2,16(a0)
    800081cc:	00050493          	mv	s1,a0
    800081d0:	fffff097          	auipc	ra,0xfffff
    800081d4:	808080e7          	jalr	-2040(ra) # 800069d8 <mycpu>
    800081d8:	fea910e3          	bne	s2,a0,800081b8 <release+0x20>
    800081dc:	0004b823          	sd	zero,16(s1)
    800081e0:	0ff0000f          	fence
    800081e4:	0f50000f          	fence	iorw,ow
    800081e8:	0804a02f          	amoswap.w	zero,zero,(s1)
    800081ec:	ffffe097          	auipc	ra,0xffffe
    800081f0:	7ec080e7          	jalr	2028(ra) # 800069d8 <mycpu>
    800081f4:	100027f3          	csrr	a5,sstatus
    800081f8:	0027f793          	andi	a5,a5,2
    800081fc:	04079a63          	bnez	a5,80008250 <release+0xb8>
    80008200:	07852783          	lw	a5,120(a0)
    80008204:	02f05e63          	blez	a5,80008240 <release+0xa8>
    80008208:	fff7871b          	addiw	a4,a5,-1
    8000820c:	06e52c23          	sw	a4,120(a0)
    80008210:	00071c63          	bnez	a4,80008228 <release+0x90>
    80008214:	07c52783          	lw	a5,124(a0)
    80008218:	00078863          	beqz	a5,80008228 <release+0x90>
    8000821c:	100027f3          	csrr	a5,sstatus
    80008220:	0027e793          	ori	a5,a5,2
    80008224:	10079073          	csrw	sstatus,a5
    80008228:	01813083          	ld	ra,24(sp)
    8000822c:	01013403          	ld	s0,16(sp)
    80008230:	00813483          	ld	s1,8(sp)
    80008234:	00013903          	ld	s2,0(sp)
    80008238:	02010113          	addi	sp,sp,32
    8000823c:	00008067          	ret
    80008240:	00002517          	auipc	a0,0x2
    80008244:	92050513          	addi	a0,a0,-1760 # 80009b60 <digits+0x48>
    80008248:	fffff097          	auipc	ra,0xfffff
    8000824c:	154080e7          	jalr	340(ra) # 8000739c <panic>
    80008250:	00002517          	auipc	a0,0x2
    80008254:	8f850513          	addi	a0,a0,-1800 # 80009b48 <digits+0x30>
    80008258:	fffff097          	auipc	ra,0xfffff
    8000825c:	144080e7          	jalr	324(ra) # 8000739c <panic>

0000000080008260 <holding>:
    80008260:	00052783          	lw	a5,0(a0)
    80008264:	00079663          	bnez	a5,80008270 <holding+0x10>
    80008268:	00000513          	li	a0,0
    8000826c:	00008067          	ret
    80008270:	fe010113          	addi	sp,sp,-32
    80008274:	00813823          	sd	s0,16(sp)
    80008278:	00913423          	sd	s1,8(sp)
    8000827c:	00113c23          	sd	ra,24(sp)
    80008280:	02010413          	addi	s0,sp,32
    80008284:	01053483          	ld	s1,16(a0)
    80008288:	ffffe097          	auipc	ra,0xffffe
    8000828c:	750080e7          	jalr	1872(ra) # 800069d8 <mycpu>
    80008290:	01813083          	ld	ra,24(sp)
    80008294:	01013403          	ld	s0,16(sp)
    80008298:	40a48533          	sub	a0,s1,a0
    8000829c:	00153513          	seqz	a0,a0
    800082a0:	00813483          	ld	s1,8(sp)
    800082a4:	02010113          	addi	sp,sp,32
    800082a8:	00008067          	ret

00000000800082ac <push_off>:
    800082ac:	fe010113          	addi	sp,sp,-32
    800082b0:	00813823          	sd	s0,16(sp)
    800082b4:	00113c23          	sd	ra,24(sp)
    800082b8:	00913423          	sd	s1,8(sp)
    800082bc:	02010413          	addi	s0,sp,32
    800082c0:	100024f3          	csrr	s1,sstatus
    800082c4:	100027f3          	csrr	a5,sstatus
    800082c8:	ffd7f793          	andi	a5,a5,-3
    800082cc:	10079073          	csrw	sstatus,a5
    800082d0:	ffffe097          	auipc	ra,0xffffe
    800082d4:	708080e7          	jalr	1800(ra) # 800069d8 <mycpu>
    800082d8:	07852783          	lw	a5,120(a0)
    800082dc:	02078663          	beqz	a5,80008308 <push_off+0x5c>
    800082e0:	ffffe097          	auipc	ra,0xffffe
    800082e4:	6f8080e7          	jalr	1784(ra) # 800069d8 <mycpu>
    800082e8:	07852783          	lw	a5,120(a0)
    800082ec:	01813083          	ld	ra,24(sp)
    800082f0:	01013403          	ld	s0,16(sp)
    800082f4:	0017879b          	addiw	a5,a5,1
    800082f8:	06f52c23          	sw	a5,120(a0)
    800082fc:	00813483          	ld	s1,8(sp)
    80008300:	02010113          	addi	sp,sp,32
    80008304:	00008067          	ret
    80008308:	0014d493          	srli	s1,s1,0x1
    8000830c:	ffffe097          	auipc	ra,0xffffe
    80008310:	6cc080e7          	jalr	1740(ra) # 800069d8 <mycpu>
    80008314:	0014f493          	andi	s1,s1,1
    80008318:	06952e23          	sw	s1,124(a0)
    8000831c:	fc5ff06f          	j	800082e0 <push_off+0x34>

0000000080008320 <pop_off>:
    80008320:	ff010113          	addi	sp,sp,-16
    80008324:	00813023          	sd	s0,0(sp)
    80008328:	00113423          	sd	ra,8(sp)
    8000832c:	01010413          	addi	s0,sp,16
    80008330:	ffffe097          	auipc	ra,0xffffe
    80008334:	6a8080e7          	jalr	1704(ra) # 800069d8 <mycpu>
    80008338:	100027f3          	csrr	a5,sstatus
    8000833c:	0027f793          	andi	a5,a5,2
    80008340:	04079663          	bnez	a5,8000838c <pop_off+0x6c>
    80008344:	07852783          	lw	a5,120(a0)
    80008348:	02f05a63          	blez	a5,8000837c <pop_off+0x5c>
    8000834c:	fff7871b          	addiw	a4,a5,-1
    80008350:	06e52c23          	sw	a4,120(a0)
    80008354:	00071c63          	bnez	a4,8000836c <pop_off+0x4c>
    80008358:	07c52783          	lw	a5,124(a0)
    8000835c:	00078863          	beqz	a5,8000836c <pop_off+0x4c>
    80008360:	100027f3          	csrr	a5,sstatus
    80008364:	0027e793          	ori	a5,a5,2
    80008368:	10079073          	csrw	sstatus,a5
    8000836c:	00813083          	ld	ra,8(sp)
    80008370:	00013403          	ld	s0,0(sp)
    80008374:	01010113          	addi	sp,sp,16
    80008378:	00008067          	ret
    8000837c:	00001517          	auipc	a0,0x1
    80008380:	7e450513          	addi	a0,a0,2020 # 80009b60 <digits+0x48>
    80008384:	fffff097          	auipc	ra,0xfffff
    80008388:	018080e7          	jalr	24(ra) # 8000739c <panic>
    8000838c:	00001517          	auipc	a0,0x1
    80008390:	7bc50513          	addi	a0,a0,1980 # 80009b48 <digits+0x30>
    80008394:	fffff097          	auipc	ra,0xfffff
    80008398:	008080e7          	jalr	8(ra) # 8000739c <panic>

000000008000839c <push_on>:
    8000839c:	fe010113          	addi	sp,sp,-32
    800083a0:	00813823          	sd	s0,16(sp)
    800083a4:	00113c23          	sd	ra,24(sp)
    800083a8:	00913423          	sd	s1,8(sp)
    800083ac:	02010413          	addi	s0,sp,32
    800083b0:	100024f3          	csrr	s1,sstatus
    800083b4:	100027f3          	csrr	a5,sstatus
    800083b8:	0027e793          	ori	a5,a5,2
    800083bc:	10079073          	csrw	sstatus,a5
    800083c0:	ffffe097          	auipc	ra,0xffffe
    800083c4:	618080e7          	jalr	1560(ra) # 800069d8 <mycpu>
    800083c8:	07852783          	lw	a5,120(a0)
    800083cc:	02078663          	beqz	a5,800083f8 <push_on+0x5c>
    800083d0:	ffffe097          	auipc	ra,0xffffe
    800083d4:	608080e7          	jalr	1544(ra) # 800069d8 <mycpu>
    800083d8:	07852783          	lw	a5,120(a0)
    800083dc:	01813083          	ld	ra,24(sp)
    800083e0:	01013403          	ld	s0,16(sp)
    800083e4:	0017879b          	addiw	a5,a5,1
    800083e8:	06f52c23          	sw	a5,120(a0)
    800083ec:	00813483          	ld	s1,8(sp)
    800083f0:	02010113          	addi	sp,sp,32
    800083f4:	00008067          	ret
    800083f8:	0014d493          	srli	s1,s1,0x1
    800083fc:	ffffe097          	auipc	ra,0xffffe
    80008400:	5dc080e7          	jalr	1500(ra) # 800069d8 <mycpu>
    80008404:	0014f493          	andi	s1,s1,1
    80008408:	06952e23          	sw	s1,124(a0)
    8000840c:	fc5ff06f          	j	800083d0 <push_on+0x34>

0000000080008410 <pop_on>:
    80008410:	ff010113          	addi	sp,sp,-16
    80008414:	00813023          	sd	s0,0(sp)
    80008418:	00113423          	sd	ra,8(sp)
    8000841c:	01010413          	addi	s0,sp,16
    80008420:	ffffe097          	auipc	ra,0xffffe
    80008424:	5b8080e7          	jalr	1464(ra) # 800069d8 <mycpu>
    80008428:	100027f3          	csrr	a5,sstatus
    8000842c:	0027f793          	andi	a5,a5,2
    80008430:	04078463          	beqz	a5,80008478 <pop_on+0x68>
    80008434:	07852783          	lw	a5,120(a0)
    80008438:	02f05863          	blez	a5,80008468 <pop_on+0x58>
    8000843c:	fff7879b          	addiw	a5,a5,-1
    80008440:	06f52c23          	sw	a5,120(a0)
    80008444:	07853783          	ld	a5,120(a0)
    80008448:	00079863          	bnez	a5,80008458 <pop_on+0x48>
    8000844c:	100027f3          	csrr	a5,sstatus
    80008450:	ffd7f793          	andi	a5,a5,-3
    80008454:	10079073          	csrw	sstatus,a5
    80008458:	00813083          	ld	ra,8(sp)
    8000845c:	00013403          	ld	s0,0(sp)
    80008460:	01010113          	addi	sp,sp,16
    80008464:	00008067          	ret
    80008468:	00001517          	auipc	a0,0x1
    8000846c:	72050513          	addi	a0,a0,1824 # 80009b88 <digits+0x70>
    80008470:	fffff097          	auipc	ra,0xfffff
    80008474:	f2c080e7          	jalr	-212(ra) # 8000739c <panic>
    80008478:	00001517          	auipc	a0,0x1
    8000847c:	6f050513          	addi	a0,a0,1776 # 80009b68 <digits+0x50>
    80008480:	fffff097          	auipc	ra,0xfffff
    80008484:	f1c080e7          	jalr	-228(ra) # 8000739c <panic>

0000000080008488 <__memset>:
    80008488:	ff010113          	addi	sp,sp,-16
    8000848c:	00813423          	sd	s0,8(sp)
    80008490:	01010413          	addi	s0,sp,16
    80008494:	1a060e63          	beqz	a2,80008650 <__memset+0x1c8>
    80008498:	40a007b3          	neg	a5,a0
    8000849c:	0077f793          	andi	a5,a5,7
    800084a0:	00778693          	addi	a3,a5,7
    800084a4:	00b00813          	li	a6,11
    800084a8:	0ff5f593          	andi	a1,a1,255
    800084ac:	fff6071b          	addiw	a4,a2,-1
    800084b0:	1b06e663          	bltu	a3,a6,8000865c <__memset+0x1d4>
    800084b4:	1cd76463          	bltu	a4,a3,8000867c <__memset+0x1f4>
    800084b8:	1a078e63          	beqz	a5,80008674 <__memset+0x1ec>
    800084bc:	00b50023          	sb	a1,0(a0)
    800084c0:	00100713          	li	a4,1
    800084c4:	1ae78463          	beq	a5,a4,8000866c <__memset+0x1e4>
    800084c8:	00b500a3          	sb	a1,1(a0)
    800084cc:	00200713          	li	a4,2
    800084d0:	1ae78a63          	beq	a5,a4,80008684 <__memset+0x1fc>
    800084d4:	00b50123          	sb	a1,2(a0)
    800084d8:	00300713          	li	a4,3
    800084dc:	18e78463          	beq	a5,a4,80008664 <__memset+0x1dc>
    800084e0:	00b501a3          	sb	a1,3(a0)
    800084e4:	00400713          	li	a4,4
    800084e8:	1ae78263          	beq	a5,a4,8000868c <__memset+0x204>
    800084ec:	00b50223          	sb	a1,4(a0)
    800084f0:	00500713          	li	a4,5
    800084f4:	1ae78063          	beq	a5,a4,80008694 <__memset+0x20c>
    800084f8:	00b502a3          	sb	a1,5(a0)
    800084fc:	00700713          	li	a4,7
    80008500:	18e79e63          	bne	a5,a4,8000869c <__memset+0x214>
    80008504:	00b50323          	sb	a1,6(a0)
    80008508:	00700e93          	li	t4,7
    8000850c:	00859713          	slli	a4,a1,0x8
    80008510:	00e5e733          	or	a4,a1,a4
    80008514:	01059e13          	slli	t3,a1,0x10
    80008518:	01c76e33          	or	t3,a4,t3
    8000851c:	01859313          	slli	t1,a1,0x18
    80008520:	006e6333          	or	t1,t3,t1
    80008524:	02059893          	slli	a7,a1,0x20
    80008528:	40f60e3b          	subw	t3,a2,a5
    8000852c:	011368b3          	or	a7,t1,a7
    80008530:	02859813          	slli	a6,a1,0x28
    80008534:	0108e833          	or	a6,a7,a6
    80008538:	03059693          	slli	a3,a1,0x30
    8000853c:	003e589b          	srliw	a7,t3,0x3
    80008540:	00d866b3          	or	a3,a6,a3
    80008544:	03859713          	slli	a4,a1,0x38
    80008548:	00389813          	slli	a6,a7,0x3
    8000854c:	00f507b3          	add	a5,a0,a5
    80008550:	00e6e733          	or	a4,a3,a4
    80008554:	000e089b          	sext.w	a7,t3
    80008558:	00f806b3          	add	a3,a6,a5
    8000855c:	00e7b023          	sd	a4,0(a5)
    80008560:	00878793          	addi	a5,a5,8
    80008564:	fed79ce3          	bne	a5,a3,8000855c <__memset+0xd4>
    80008568:	ff8e7793          	andi	a5,t3,-8
    8000856c:	0007871b          	sext.w	a4,a5
    80008570:	01d787bb          	addw	a5,a5,t4
    80008574:	0ce88e63          	beq	a7,a4,80008650 <__memset+0x1c8>
    80008578:	00f50733          	add	a4,a0,a5
    8000857c:	00b70023          	sb	a1,0(a4)
    80008580:	0017871b          	addiw	a4,a5,1
    80008584:	0cc77663          	bgeu	a4,a2,80008650 <__memset+0x1c8>
    80008588:	00e50733          	add	a4,a0,a4
    8000858c:	00b70023          	sb	a1,0(a4)
    80008590:	0027871b          	addiw	a4,a5,2
    80008594:	0ac77e63          	bgeu	a4,a2,80008650 <__memset+0x1c8>
    80008598:	00e50733          	add	a4,a0,a4
    8000859c:	00b70023          	sb	a1,0(a4)
    800085a0:	0037871b          	addiw	a4,a5,3
    800085a4:	0ac77663          	bgeu	a4,a2,80008650 <__memset+0x1c8>
    800085a8:	00e50733          	add	a4,a0,a4
    800085ac:	00b70023          	sb	a1,0(a4)
    800085b0:	0047871b          	addiw	a4,a5,4
    800085b4:	08c77e63          	bgeu	a4,a2,80008650 <__memset+0x1c8>
    800085b8:	00e50733          	add	a4,a0,a4
    800085bc:	00b70023          	sb	a1,0(a4)
    800085c0:	0057871b          	addiw	a4,a5,5
    800085c4:	08c77663          	bgeu	a4,a2,80008650 <__memset+0x1c8>
    800085c8:	00e50733          	add	a4,a0,a4
    800085cc:	00b70023          	sb	a1,0(a4)
    800085d0:	0067871b          	addiw	a4,a5,6
    800085d4:	06c77e63          	bgeu	a4,a2,80008650 <__memset+0x1c8>
    800085d8:	00e50733          	add	a4,a0,a4
    800085dc:	00b70023          	sb	a1,0(a4)
    800085e0:	0077871b          	addiw	a4,a5,7
    800085e4:	06c77663          	bgeu	a4,a2,80008650 <__memset+0x1c8>
    800085e8:	00e50733          	add	a4,a0,a4
    800085ec:	00b70023          	sb	a1,0(a4)
    800085f0:	0087871b          	addiw	a4,a5,8
    800085f4:	04c77e63          	bgeu	a4,a2,80008650 <__memset+0x1c8>
    800085f8:	00e50733          	add	a4,a0,a4
    800085fc:	00b70023          	sb	a1,0(a4)
    80008600:	0097871b          	addiw	a4,a5,9
    80008604:	04c77663          	bgeu	a4,a2,80008650 <__memset+0x1c8>
    80008608:	00e50733          	add	a4,a0,a4
    8000860c:	00b70023          	sb	a1,0(a4)
    80008610:	00a7871b          	addiw	a4,a5,10
    80008614:	02c77e63          	bgeu	a4,a2,80008650 <__memset+0x1c8>
    80008618:	00e50733          	add	a4,a0,a4
    8000861c:	00b70023          	sb	a1,0(a4)
    80008620:	00b7871b          	addiw	a4,a5,11
    80008624:	02c77663          	bgeu	a4,a2,80008650 <__memset+0x1c8>
    80008628:	00e50733          	add	a4,a0,a4
    8000862c:	00b70023          	sb	a1,0(a4)
    80008630:	00c7871b          	addiw	a4,a5,12
    80008634:	00c77e63          	bgeu	a4,a2,80008650 <__memset+0x1c8>
    80008638:	00e50733          	add	a4,a0,a4
    8000863c:	00b70023          	sb	a1,0(a4)
    80008640:	00d7879b          	addiw	a5,a5,13
    80008644:	00c7f663          	bgeu	a5,a2,80008650 <__memset+0x1c8>
    80008648:	00f507b3          	add	a5,a0,a5
    8000864c:	00b78023          	sb	a1,0(a5)
    80008650:	00813403          	ld	s0,8(sp)
    80008654:	01010113          	addi	sp,sp,16
    80008658:	00008067          	ret
    8000865c:	00b00693          	li	a3,11
    80008660:	e55ff06f          	j	800084b4 <__memset+0x2c>
    80008664:	00300e93          	li	t4,3
    80008668:	ea5ff06f          	j	8000850c <__memset+0x84>
    8000866c:	00100e93          	li	t4,1
    80008670:	e9dff06f          	j	8000850c <__memset+0x84>
    80008674:	00000e93          	li	t4,0
    80008678:	e95ff06f          	j	8000850c <__memset+0x84>
    8000867c:	00000793          	li	a5,0
    80008680:	ef9ff06f          	j	80008578 <__memset+0xf0>
    80008684:	00200e93          	li	t4,2
    80008688:	e85ff06f          	j	8000850c <__memset+0x84>
    8000868c:	00400e93          	li	t4,4
    80008690:	e7dff06f          	j	8000850c <__memset+0x84>
    80008694:	00500e93          	li	t4,5
    80008698:	e75ff06f          	j	8000850c <__memset+0x84>
    8000869c:	00600e93          	li	t4,6
    800086a0:	e6dff06f          	j	8000850c <__memset+0x84>

00000000800086a4 <__memmove>:
    800086a4:	ff010113          	addi	sp,sp,-16
    800086a8:	00813423          	sd	s0,8(sp)
    800086ac:	01010413          	addi	s0,sp,16
    800086b0:	0e060863          	beqz	a2,800087a0 <__memmove+0xfc>
    800086b4:	fff6069b          	addiw	a3,a2,-1
    800086b8:	0006881b          	sext.w	a6,a3
    800086bc:	0ea5e863          	bltu	a1,a0,800087ac <__memmove+0x108>
    800086c0:	00758713          	addi	a4,a1,7
    800086c4:	00a5e7b3          	or	a5,a1,a0
    800086c8:	40a70733          	sub	a4,a4,a0
    800086cc:	0077f793          	andi	a5,a5,7
    800086d0:	00f73713          	sltiu	a4,a4,15
    800086d4:	00174713          	xori	a4,a4,1
    800086d8:	0017b793          	seqz	a5,a5
    800086dc:	00e7f7b3          	and	a5,a5,a4
    800086e0:	10078863          	beqz	a5,800087f0 <__memmove+0x14c>
    800086e4:	00900793          	li	a5,9
    800086e8:	1107f463          	bgeu	a5,a6,800087f0 <__memmove+0x14c>
    800086ec:	0036581b          	srliw	a6,a2,0x3
    800086f0:	fff8081b          	addiw	a6,a6,-1
    800086f4:	02081813          	slli	a6,a6,0x20
    800086f8:	01d85893          	srli	a7,a6,0x1d
    800086fc:	00858813          	addi	a6,a1,8
    80008700:	00058793          	mv	a5,a1
    80008704:	00050713          	mv	a4,a0
    80008708:	01088833          	add	a6,a7,a6
    8000870c:	0007b883          	ld	a7,0(a5)
    80008710:	00878793          	addi	a5,a5,8
    80008714:	00870713          	addi	a4,a4,8
    80008718:	ff173c23          	sd	a7,-8(a4)
    8000871c:	ff0798e3          	bne	a5,a6,8000870c <__memmove+0x68>
    80008720:	ff867713          	andi	a4,a2,-8
    80008724:	02071793          	slli	a5,a4,0x20
    80008728:	0207d793          	srli	a5,a5,0x20
    8000872c:	00f585b3          	add	a1,a1,a5
    80008730:	40e686bb          	subw	a3,a3,a4
    80008734:	00f507b3          	add	a5,a0,a5
    80008738:	06e60463          	beq	a2,a4,800087a0 <__memmove+0xfc>
    8000873c:	0005c703          	lbu	a4,0(a1)
    80008740:	00e78023          	sb	a4,0(a5)
    80008744:	04068e63          	beqz	a3,800087a0 <__memmove+0xfc>
    80008748:	0015c603          	lbu	a2,1(a1)
    8000874c:	00100713          	li	a4,1
    80008750:	00c780a3          	sb	a2,1(a5)
    80008754:	04e68663          	beq	a3,a4,800087a0 <__memmove+0xfc>
    80008758:	0025c603          	lbu	a2,2(a1)
    8000875c:	00200713          	li	a4,2
    80008760:	00c78123          	sb	a2,2(a5)
    80008764:	02e68e63          	beq	a3,a4,800087a0 <__memmove+0xfc>
    80008768:	0035c603          	lbu	a2,3(a1)
    8000876c:	00300713          	li	a4,3
    80008770:	00c781a3          	sb	a2,3(a5)
    80008774:	02e68663          	beq	a3,a4,800087a0 <__memmove+0xfc>
    80008778:	0045c603          	lbu	a2,4(a1)
    8000877c:	00400713          	li	a4,4
    80008780:	00c78223          	sb	a2,4(a5)
    80008784:	00e68e63          	beq	a3,a4,800087a0 <__memmove+0xfc>
    80008788:	0055c603          	lbu	a2,5(a1)
    8000878c:	00500713          	li	a4,5
    80008790:	00c782a3          	sb	a2,5(a5)
    80008794:	00e68663          	beq	a3,a4,800087a0 <__memmove+0xfc>
    80008798:	0065c703          	lbu	a4,6(a1)
    8000879c:	00e78323          	sb	a4,6(a5)
    800087a0:	00813403          	ld	s0,8(sp)
    800087a4:	01010113          	addi	sp,sp,16
    800087a8:	00008067          	ret
    800087ac:	02061713          	slli	a4,a2,0x20
    800087b0:	02075713          	srli	a4,a4,0x20
    800087b4:	00e587b3          	add	a5,a1,a4
    800087b8:	f0f574e3          	bgeu	a0,a5,800086c0 <__memmove+0x1c>
    800087bc:	02069613          	slli	a2,a3,0x20
    800087c0:	02065613          	srli	a2,a2,0x20
    800087c4:	fff64613          	not	a2,a2
    800087c8:	00e50733          	add	a4,a0,a4
    800087cc:	00c78633          	add	a2,a5,a2
    800087d0:	fff7c683          	lbu	a3,-1(a5)
    800087d4:	fff78793          	addi	a5,a5,-1
    800087d8:	fff70713          	addi	a4,a4,-1
    800087dc:	00d70023          	sb	a3,0(a4)
    800087e0:	fec798e3          	bne	a5,a2,800087d0 <__memmove+0x12c>
    800087e4:	00813403          	ld	s0,8(sp)
    800087e8:	01010113          	addi	sp,sp,16
    800087ec:	00008067          	ret
    800087f0:	02069713          	slli	a4,a3,0x20
    800087f4:	02075713          	srli	a4,a4,0x20
    800087f8:	00170713          	addi	a4,a4,1
    800087fc:	00e50733          	add	a4,a0,a4
    80008800:	00050793          	mv	a5,a0
    80008804:	0005c683          	lbu	a3,0(a1)
    80008808:	00178793          	addi	a5,a5,1
    8000880c:	00158593          	addi	a1,a1,1
    80008810:	fed78fa3          	sb	a3,-1(a5)
    80008814:	fee798e3          	bne	a5,a4,80008804 <__memmove+0x160>
    80008818:	f89ff06f          	j	800087a0 <__memmove+0xfc>

000000008000881c <__putc>:
    8000881c:	fe010113          	addi	sp,sp,-32
    80008820:	00813823          	sd	s0,16(sp)
    80008824:	00113c23          	sd	ra,24(sp)
    80008828:	02010413          	addi	s0,sp,32
    8000882c:	00050793          	mv	a5,a0
    80008830:	fef40593          	addi	a1,s0,-17
    80008834:	00100613          	li	a2,1
    80008838:	00000513          	li	a0,0
    8000883c:	fef407a3          	sb	a5,-17(s0)
    80008840:	fffff097          	auipc	ra,0xfffff
    80008844:	b3c080e7          	jalr	-1220(ra) # 8000737c <console_write>
    80008848:	01813083          	ld	ra,24(sp)
    8000884c:	01013403          	ld	s0,16(sp)
    80008850:	02010113          	addi	sp,sp,32
    80008854:	00008067          	ret

0000000080008858 <__getc>:
    80008858:	fe010113          	addi	sp,sp,-32
    8000885c:	00813823          	sd	s0,16(sp)
    80008860:	00113c23          	sd	ra,24(sp)
    80008864:	02010413          	addi	s0,sp,32
    80008868:	fe840593          	addi	a1,s0,-24
    8000886c:	00100613          	li	a2,1
    80008870:	00000513          	li	a0,0
    80008874:	fffff097          	auipc	ra,0xfffff
    80008878:	ae8080e7          	jalr	-1304(ra) # 8000735c <console_read>
    8000887c:	fe844503          	lbu	a0,-24(s0)
    80008880:	01813083          	ld	ra,24(sp)
    80008884:	01013403          	ld	s0,16(sp)
    80008888:	02010113          	addi	sp,sp,32
    8000888c:	00008067          	ret

0000000080008890 <console_handler>:
    80008890:	fe010113          	addi	sp,sp,-32
    80008894:	00813823          	sd	s0,16(sp)
    80008898:	00113c23          	sd	ra,24(sp)
    8000889c:	00913423          	sd	s1,8(sp)
    800088a0:	02010413          	addi	s0,sp,32
    800088a4:	14202773          	csrr	a4,scause
    800088a8:	100027f3          	csrr	a5,sstatus
    800088ac:	0027f793          	andi	a5,a5,2
    800088b0:	06079e63          	bnez	a5,8000892c <console_handler+0x9c>
    800088b4:	00074c63          	bltz	a4,800088cc <console_handler+0x3c>
    800088b8:	01813083          	ld	ra,24(sp)
    800088bc:	01013403          	ld	s0,16(sp)
    800088c0:	00813483          	ld	s1,8(sp)
    800088c4:	02010113          	addi	sp,sp,32
    800088c8:	00008067          	ret
    800088cc:	0ff77713          	andi	a4,a4,255
    800088d0:	00900793          	li	a5,9
    800088d4:	fef712e3          	bne	a4,a5,800088b8 <console_handler+0x28>
    800088d8:	ffffe097          	auipc	ra,0xffffe
    800088dc:	6dc080e7          	jalr	1756(ra) # 80006fb4 <plic_claim>
    800088e0:	00a00793          	li	a5,10
    800088e4:	00050493          	mv	s1,a0
    800088e8:	02f50c63          	beq	a0,a5,80008920 <console_handler+0x90>
    800088ec:	fc0506e3          	beqz	a0,800088b8 <console_handler+0x28>
    800088f0:	00050593          	mv	a1,a0
    800088f4:	00001517          	auipc	a0,0x1
    800088f8:	19c50513          	addi	a0,a0,412 # 80009a90 <_ZTV9Semaphore+0xf0>
    800088fc:	fffff097          	auipc	ra,0xfffff
    80008900:	afc080e7          	jalr	-1284(ra) # 800073f8 <__printf>
    80008904:	01013403          	ld	s0,16(sp)
    80008908:	01813083          	ld	ra,24(sp)
    8000890c:	00048513          	mv	a0,s1
    80008910:	00813483          	ld	s1,8(sp)
    80008914:	02010113          	addi	sp,sp,32
    80008918:	ffffe317          	auipc	t1,0xffffe
    8000891c:	6d430067          	jr	1748(t1) # 80006fec <plic_complete>
    80008920:	fffff097          	auipc	ra,0xfffff
    80008924:	3e0080e7          	jalr	992(ra) # 80007d00 <uartintr>
    80008928:	fddff06f          	j	80008904 <console_handler+0x74>
    8000892c:	00001517          	auipc	a0,0x1
    80008930:	26450513          	addi	a0,a0,612 # 80009b90 <digits+0x78>
    80008934:	fffff097          	auipc	ra,0xfffff
    80008938:	a68080e7          	jalr	-1432(ra) # 8000739c <panic>
	...
