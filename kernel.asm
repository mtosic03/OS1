
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	00006117          	auipc	sp,0x6
    80000004:	06813103          	ld	sp,104(sp) # 80006068 <_GLOBAL_OFFSET_TABLE_+0x8>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	0f5020ef          	jal	ra,80002910 <start>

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
	...

0000000080001020 <_ZN5Riscv14supervisorTrapEv>:
.align 4
.global _ZN5Riscv14supervisorTrapEv
.type _ZN5Riscv14supervisorTrapEv, @function
_ZN5Riscv14supervisorTrapEv:
    # push all registers to stack
    addi sp, sp, -256
    80001020:	f0010113          	addi	sp,sp,-256
    .irp index, 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31 
    sd x\index, \index * 8(sp)
    .endr
    80001024:	00013023          	sd	zero,0(sp)
    80001028:	00113423          	sd	ra,8(sp)
    8000102c:	00213823          	sd	sp,16(sp)
    80001030:	00313c23          	sd	gp,24(sp)
    80001034:	02413023          	sd	tp,32(sp)
    80001038:	02513423          	sd	t0,40(sp)
    8000103c:	02613823          	sd	t1,48(sp)
    80001040:	02713c23          	sd	t2,56(sp)
    80001044:	04813023          	sd	s0,64(sp)
    80001048:	04913423          	sd	s1,72(sp)
    8000104c:	04a13823          	sd	a0,80(sp)
    80001050:	04b13c23          	sd	a1,88(sp)
    80001054:	06c13023          	sd	a2,96(sp)
    80001058:	06d13423          	sd	a3,104(sp)
    8000105c:	06e13823          	sd	a4,112(sp)
    80001060:	06f13c23          	sd	a5,120(sp)
    80001064:	09013023          	sd	a6,128(sp)
    80001068:	09113423          	sd	a7,136(sp)
    8000106c:	09213823          	sd	s2,144(sp)
    80001070:	09313c23          	sd	s3,152(sp)
    80001074:	0b413023          	sd	s4,160(sp)
    80001078:	0b513423          	sd	s5,168(sp)
    8000107c:	0b613823          	sd	s6,176(sp)
    80001080:	0b713c23          	sd	s7,184(sp)
    80001084:	0d813023          	sd	s8,192(sp)
    80001088:	0d913423          	sd	s9,200(sp)
    8000108c:	0da13823          	sd	s10,208(sp)
    80001090:	0db13c23          	sd	s11,216(sp)
    80001094:	0fc13023          	sd	t3,224(sp)
    80001098:	0fd13423          	sd	t4,232(sp)
    8000109c:	0fe13823          	sd	t5,240(sp)
    800010a0:	0ff13c23          	sd	t6,248(sp)

    call _ZN5Riscv20handleSupervisorTrapEv
    800010a4:	7b8000ef          	jal	ra,8000185c <_ZN5Riscv20handleSupervisorTrapEv>

    # pop all registers from stack
    .irp index, 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31
    ld x\index, \index * 8(sp)
    .endr
    800010a8:	00013003          	ld	zero,0(sp)
    800010ac:	00813083          	ld	ra,8(sp)
    800010b0:	01013103          	ld	sp,16(sp)
    800010b4:	01813183          	ld	gp,24(sp)
    800010b8:	02013203          	ld	tp,32(sp)
    800010bc:	02813283          	ld	t0,40(sp)
    800010c0:	03013303          	ld	t1,48(sp)
    800010c4:	03813383          	ld	t2,56(sp)
    800010c8:	04013403          	ld	s0,64(sp)
    800010cc:	04813483          	ld	s1,72(sp)
    800010d0:	05013503          	ld	a0,80(sp)
    800010d4:	05813583          	ld	a1,88(sp)
    800010d8:	06013603          	ld	a2,96(sp)
    800010dc:	06813683          	ld	a3,104(sp)
    800010e0:	07013703          	ld	a4,112(sp)
    800010e4:	07813783          	ld	a5,120(sp)
    800010e8:	08013803          	ld	a6,128(sp)
    800010ec:	08813883          	ld	a7,136(sp)
    800010f0:	09013903          	ld	s2,144(sp)
    800010f4:	09813983          	ld	s3,152(sp)
    800010f8:	0a013a03          	ld	s4,160(sp)
    800010fc:	0a813a83          	ld	s5,168(sp)
    80001100:	0b013b03          	ld	s6,176(sp)
    80001104:	0b813b83          	ld	s7,184(sp)
    80001108:	0c013c03          	ld	s8,192(sp)
    8000110c:	0c813c83          	ld	s9,200(sp)
    80001110:	0d013d03          	ld	s10,208(sp)
    80001114:	0d813d83          	ld	s11,216(sp)
    80001118:	0e013e03          	ld	t3,224(sp)
    8000111c:	0e813e83          	ld	t4,232(sp)
    80001120:	0f013f03          	ld	t5,240(sp)
    80001124:	0f813f83          	ld	t6,248(sp)
    addi sp, sp, 256
    80001128:	10010113          	addi	sp,sp,256

    sret
    8000112c:	10200073          	sret

0000000080001130 <_Z18pair_sync_cpp_testv>:
        _printString(name);
        _printString(" finished.\n");
    }
};

void pair_sync_cpp_test() {
    80001130:	fe010113          	addi	sp,sp,-32
    80001134:	00113c23          	sd	ra,24(sp)
    80001138:	00813823          	sd	s0,16(sp)
    8000113c:	00913423          	sd	s1,8(sp)
    80001140:	01213023          	sd	s2,0(sp)
    80001144:	02010413          	addi	s0,sp,32
    _printString("===== Test 8: Thread::pair() + Thread::sync() (C++ API) =====\n");
    80001148:	00004517          	auipc	a0,0x4
    8000114c:	f1850513          	addi	a0,a0,-232 # 80005060 <CONSOLE_STATUS+0x50>
    80001150:	00000097          	auipc	ra,0x0
    80001154:	614080e7          	jalr	1556(ra) # 80001764 <_Z12_printStringPKc>

    // Kreiraj dve niti
    SyncThread* t1 = new SyncThread("Thread A");
    80001158:	02800513          	li	a0,40
    8000115c:	00001097          	auipc	ra,0x1
    80001160:	1f4080e7          	jalr	500(ra) # 80002350 <_Znwm>
    80001164:	00050913          	mv	s2,a0
    SyncThread(const char* n) : name(n) {}
    80001168:	00001097          	auipc	ra,0x1
    8000116c:	338080e7          	jalr	824(ra) # 800024a0 <_ZN6ThreadC1Ev>
    80001170:	00004797          	auipc	a5,0x4
    80001174:	f6078793          	addi	a5,a5,-160 # 800050d0 <_ZTV10SyncThread+0x10>
    80001178:	00f93023          	sd	a5,0(s2)
    8000117c:	00004797          	auipc	a5,0x4
    80001180:	f2478793          	addi	a5,a5,-220 # 800050a0 <CONSOLE_STATUS+0x90>
    80001184:	02f93023          	sd	a5,32(s2)
    SyncThread* t2 = new SyncThread("Thread B");
    80001188:	02800513          	li	a0,40
    8000118c:	00001097          	auipc	ra,0x1
    80001190:	1c4080e7          	jalr	452(ra) # 80002350 <_Znwm>
    80001194:	00050493          	mv	s1,a0
    SyncThread(const char* n) : name(n) {}
    80001198:	00001097          	auipc	ra,0x1
    8000119c:	308080e7          	jalr	776(ra) # 800024a0 <_ZN6ThreadC1Ev>
    800011a0:	00004797          	auipc	a5,0x4
    800011a4:	f3078793          	addi	a5,a5,-208 # 800050d0 <_ZTV10SyncThread+0x10>
    800011a8:	00f4b023          	sd	a5,0(s1)
    800011ac:	00004797          	auipc	a5,0x4
    800011b0:	f0478793          	addi	a5,a5,-252 # 800050b0 <CONSOLE_STATUS+0xa0>
    800011b4:	02f4b023          	sd	a5,32(s1)

    // Pokreni niti
    t1->start();
    800011b8:	00090513          	mv	a0,s2
    800011bc:	00001097          	auipc	ra,0x1
    800011c0:	31c080e7          	jalr	796(ra) # 800024d8 <_ZN6Thread5startEv>
    t2->start();
    800011c4:	00048513          	mv	a0,s1
    800011c8:	00001097          	auipc	ra,0x1
    800011cc:	310080e7          	jalr	784(ra) # 800024d8 <_ZN6Thread5startEv>

    // Upari ih pomoću C++ API-ja
    Thread::pair(t1, t2);
    800011d0:	00048593          	mv	a1,s1
    800011d4:	00090513          	mv	a0,s2
    800011d8:	00001097          	auipc	ra,0x1
    800011dc:	458080e7          	jalr	1112(ra) # 80002630 <_ZN6Thread4pairEPS_S0_>

    // Sačekaj dok ne završe (aktivno čekanje)
    for (;;) {
        thread_dispatch();
    800011e0:	00001097          	auipc	ra,0x1
    800011e4:	f40080e7          	jalr	-192(ra) # 80002120 <_Z15thread_dispatchv>
    for (;;) {
    800011e8:	ff9ff06f          	j	800011e0 <_Z18pair_sync_cpp_testv+0xb0>
    SyncThread* t1 = new SyncThread("Thread A");
    800011ec:	00050493          	mv	s1,a0
    800011f0:	00090513          	mv	a0,s2
    800011f4:	00001097          	auipc	ra,0x1
    800011f8:	1ac080e7          	jalr	428(ra) # 800023a0 <_ZdlPv>
    800011fc:	00048513          	mv	a0,s1
    80001200:	00006097          	auipc	ra,0x6
    80001204:	038080e7          	jalr	56(ra) # 80007238 <_Unwind_Resume>
    SyncThread* t2 = new SyncThread("Thread B");
    80001208:	00050913          	mv	s2,a0
    8000120c:	00048513          	mv	a0,s1
    80001210:	00001097          	auipc	ra,0x1
    80001214:	190080e7          	jalr	400(ra) # 800023a0 <_ZdlPv>
    80001218:	00090513          	mv	a0,s2
    8000121c:	00006097          	auipc	ra,0x6
    80001220:	01c080e7          	jalr	28(ra) # 80007238 <_Unwind_Resume>

0000000080001224 <main>:
    }
}

int main() {
    80001224:	ff010113          	addi	sp,sp,-16
    80001228:	00113423          	sd	ra,8(sp)
    8000122c:	00813023          	sd	s0,0(sp)
    80001230:	01010413          	addi	s0,sp,16
    // Inicijalizacija (isti kod kao i ostali testovi)
    Riscv::w_stvec((uint64)&Riscv::supervisorTrap);
    80001234:	00000797          	auipc	a5,0x0
    80001238:	dec78793          	addi	a5,a5,-532 # 80001020 <_ZN5Riscv14supervisorTrapEv>
    return stvec;
}

inline void Riscv::w_stvec(uint64 stvec)
{
    asm volatile ("csrw stvec, %[stvec]" : : [stvec] "r"(stvec));
    8000123c:	10579073          	csrw	stvec,a5
    static size_t mem_get_largest_free_block();

    static void tryToJoin(Chunk *curr);

    static void initMem(){
        size_t memStart = ((size_t)HEAP_START_ADDR + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE * MEM_BLOCK_SIZE;
    80001240:	00005797          	auipc	a5,0x5
    80001244:	e107b783          	ld	a5,-496(a5) # 80006050 <HEAP_START_ADDR>
    80001248:	03f78793          	addi	a5,a5,63
    8000124c:	fc07f713          	andi	a4,a5,-64
        size_t memEnd = (size_t)HEAP_END_ADDR-((size_t)HEAP_END_ADDR % MEM_BLOCK_SIZE);
    80001250:	00005797          	auipc	a5,0x5
    80001254:	df87b783          	ld	a5,-520(a5) # 80006048 <HEAP_END_ADDR>
    80001258:	fc07f793          	andi	a5,a5,-64
        head = (Chunk*)memStart;
    8000125c:	00005697          	auipc	a3,0x5
    80001260:	ec468693          	addi	a3,a3,-316 # 80006120 <_ZN11MemoryAlloc4headE>
    80001264:	00e6b023          	sd	a4,0(a3)
        head->next = nullptr;
    80001268:	00073023          	sd	zero,0(a4)
        head->size = ((char*)memEnd - (char*)memStart);
    8000126c:	0006b683          	ld	a3,0(a3)
    80001270:	40e787b3          	sub	a5,a5,a4
    80001274:	00f6b423          	sd	a5,8(a3)

        freeMemory = head->size;
    80001278:	00005717          	auipc	a4,0x5
    8000127c:	eaf73023          	sd	a5,-352(a4) # 80006118 <_ZN11MemoryAlloc10freeMemoryE>
        largestFreeBlock = head->size;
    80001280:	00005717          	auipc	a4,0x5
    80001284:	e8f73823          	sd	a5,-368(a4) # 80006110 <_ZN11MemoryAlloc16largestFreeBlockE>
    MemoryAlloc::initMem();

    TCB* mainThread = TCB::createThread(nullptr, nullptr, nullptr);
    80001288:	00000613          	li	a2,0
    8000128c:	00000593          	li	a1,0
    80001290:	00000513          	li	a0,0
    80001294:	00001097          	auipc	ra,0x1
    80001298:	4d8080e7          	jalr	1240(ra) # 8000276c <_ZN3TCB12createThreadEPFvPvES0_Pm>
    TCB::running = mainThread;
    8000129c:	00005797          	auipc	a5,0x5
    800012a0:	e8a7ba23          	sd	a0,-364(a5) # 80006130 <_ZN3TCB7runningE>

    pair_sync_cpp_test();
    800012a4:	00000097          	auipc	ra,0x0
    800012a8:	e8c080e7          	jalr	-372(ra) # 80001130 <_Z18pair_sync_cpp_testv>

00000000800012ac <_ZN10SyncThreadD1Ev>:
class SyncThread : public Thread {
    800012ac:	ff010113          	addi	sp,sp,-16
    800012b0:	00113423          	sd	ra,8(sp)
    800012b4:	00813023          	sd	s0,0(sp)
    800012b8:	01010413          	addi	s0,sp,16
    800012bc:	00004797          	auipc	a5,0x4
    800012c0:	e1478793          	addi	a5,a5,-492 # 800050d0 <_ZTV10SyncThread+0x10>
    800012c4:	00f53023          	sd	a5,0(a0)
    800012c8:	00001097          	auipc	ra,0x1
    800012cc:	000080e7          	jalr	ra # 800022c8 <_ZN6ThreadD1Ev>
    800012d0:	00813083          	ld	ra,8(sp)
    800012d4:	00013403          	ld	s0,0(sp)
    800012d8:	01010113          	addi	sp,sp,16
    800012dc:	00008067          	ret

00000000800012e0 <_ZN10SyncThreadD0Ev>:
    800012e0:	fe010113          	addi	sp,sp,-32
    800012e4:	00113c23          	sd	ra,24(sp)
    800012e8:	00813823          	sd	s0,16(sp)
    800012ec:	00913423          	sd	s1,8(sp)
    800012f0:	02010413          	addi	s0,sp,32
    800012f4:	00050493          	mv	s1,a0
    800012f8:	00004797          	auipc	a5,0x4
    800012fc:	dd878793          	addi	a5,a5,-552 # 800050d0 <_ZTV10SyncThread+0x10>
    80001300:	00f53023          	sd	a5,0(a0)
    80001304:	00001097          	auipc	ra,0x1
    80001308:	fc4080e7          	jalr	-60(ra) # 800022c8 <_ZN6ThreadD1Ev>
    8000130c:	00048513          	mv	a0,s1
    80001310:	00001097          	auipc	ra,0x1
    80001314:	090080e7          	jalr	144(ra) # 800023a0 <_ZdlPv>
    80001318:	01813083          	ld	ra,24(sp)
    8000131c:	01013403          	ld	s0,16(sp)
    80001320:	00813483          	ld	s1,8(sp)
    80001324:	02010113          	addi	sp,sp,32
    80001328:	00008067          	ret

000000008000132c <_ZN10SyncThread3runEv>:
    void run() override {
    8000132c:	fd010113          	addi	sp,sp,-48
    80001330:	02113423          	sd	ra,40(sp)
    80001334:	02813023          	sd	s0,32(sp)
    80001338:	00913c23          	sd	s1,24(sp)
    8000133c:	01213823          	sd	s2,16(sp)
    80001340:	03010413          	addi	s0,sp,48
    80001344:	00050913          	mv	s2,a0
        for (int i = 0; i < 3; i++) {
    80001348:	00000493          	li	s1,0
    8000134c:	0500006f          	j	8000139c <_ZN10SyncThread3runEv+0x70>
            for (volatile int j = 0; j < 10000; j++){
    80001350:	fd842783          	lw	a5,-40(s0)
    80001354:	0017879b          	addiw	a5,a5,1
    80001358:	fcf42c23          	sw	a5,-40(s0)
    8000135c:	fd842703          	lw	a4,-40(s0)
    80001360:	0007071b          	sext.w	a4,a4
    80001364:	000027b7          	lui	a5,0x2
    80001368:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    8000136c:	02e7c663          	blt	a5,a4,80001398 <_ZN10SyncThread3runEv+0x6c>
                for (volatile int k = 0; k < 30000; k++);
    80001370:	fc042e23          	sw	zero,-36(s0)
    80001374:	fdc42703          	lw	a4,-36(s0)
    80001378:	0007071b          	sext.w	a4,a4
    8000137c:	000077b7          	lui	a5,0x7
    80001380:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80001384:	fce7c6e3          	blt	a5,a4,80001350 <_ZN10SyncThread3runEv+0x24>
    80001388:	fdc42783          	lw	a5,-36(s0)
    8000138c:	0017879b          	addiw	a5,a5,1
    80001390:	fcf42e23          	sw	a5,-36(s0)
    80001394:	fe1ff06f          	j	80001374 <_ZN10SyncThread3runEv+0x48>
        for (int i = 0; i < 3; i++) {
    80001398:	0014849b          	addiw	s1,s1,1
    8000139c:	00200793          	li	a5,2
    800013a0:	0897c863          	blt	a5,s1,80001430 <_ZN10SyncThread3runEv+0x104>
            _printString(name);
    800013a4:	02093503          	ld	a0,32(s2)
    800013a8:	00000097          	auipc	ra,0x0
    800013ac:	3bc080e7          	jalr	956(ra) # 80001764 <_Z12_printStringPKc>
            _printString(" reached sync point ");
    800013b0:	00004517          	auipc	a0,0x4
    800013b4:	c7050513          	addi	a0,a0,-912 # 80005020 <CONSOLE_STATUS+0x10>
    800013b8:	00000097          	auipc	ra,0x0
    800013bc:	3ac080e7          	jalr	940(ra) # 80001764 <_Z12_printStringPKc>
            _printInteger(i,10);
    800013c0:	00a00593          	li	a1,10
    800013c4:	00048513          	mv	a0,s1
    800013c8:	00000097          	auipc	ra,0x0
    800013cc:	3e0080e7          	jalr	992(ra) # 800017a8 <_Z13_printIntegermi>
            _printString("\n");
    800013d0:	00004517          	auipc	a0,0x4
    800013d4:	fc050513          	addi	a0,a0,-64 # 80005390 <_ZTV9Semaphore+0x130>
    800013d8:	00000097          	auipc	ra,0x0
    800013dc:	38c080e7          	jalr	908(ra) # 80001764 <_Z12_printStringPKc>
            sync();  // čekaj par
    800013e0:	00090513          	mv	a0,s2
    800013e4:	00001097          	auipc	ra,0x1
    800013e8:	27c080e7          	jalr	636(ra) # 80002660 <_ZN6Thread4syncEv>
            _printString(name);
    800013ec:	02093503          	ld	a0,32(s2)
    800013f0:	00000097          	auipc	ra,0x0
    800013f4:	374080e7          	jalr	884(ra) # 80001764 <_Z12_printStringPKc>
            _printString(" passed sync point ");
    800013f8:	00004517          	auipc	a0,0x4
    800013fc:	c4050513          	addi	a0,a0,-960 # 80005038 <CONSOLE_STATUS+0x28>
    80001400:	00000097          	auipc	ra,0x0
    80001404:	364080e7          	jalr	868(ra) # 80001764 <_Z12_printStringPKc>
            _printInteger(i,10);
    80001408:	00a00593          	li	a1,10
    8000140c:	00048513          	mv	a0,s1
    80001410:	00000097          	auipc	ra,0x0
    80001414:	398080e7          	jalr	920(ra) # 800017a8 <_Z13_printIntegermi>
            _printString("\n");
    80001418:	00004517          	auipc	a0,0x4
    8000141c:	f7850513          	addi	a0,a0,-136 # 80005390 <_ZTV9Semaphore+0x130>
    80001420:	00000097          	auipc	ra,0x0
    80001424:	344080e7          	jalr	836(ra) # 80001764 <_Z12_printStringPKc>
            for (volatile int j = 0; j < 10000; j++){
    80001428:	fc042c23          	sw	zero,-40(s0)
    8000142c:	f31ff06f          	j	8000135c <_ZN10SyncThread3runEv+0x30>
        _printString(name);
    80001430:	02093503          	ld	a0,32(s2)
    80001434:	00000097          	auipc	ra,0x0
    80001438:	330080e7          	jalr	816(ra) # 80001764 <_Z12_printStringPKc>
        _printString(" finished.\n");
    8000143c:	00004517          	auipc	a0,0x4
    80001440:	c1450513          	addi	a0,a0,-1004 # 80005050 <CONSOLE_STATUS+0x40>
    80001444:	00000097          	auipc	ra,0x0
    80001448:	320080e7          	jalr	800(ra) # 80001764 <_Z12_printStringPKc>
    }
    8000144c:	02813083          	ld	ra,40(sp)
    80001450:	02013403          	ld	s0,32(sp)
    80001454:	01813483          	ld	s1,24(sp)
    80001458:	01013903          	ld	s2,16(sp)
    8000145c:	03010113          	addi	sp,sp,48
    80001460:	00008067          	ret

0000000080001464 <_ZN11MemoryAllocC1Ev>:

MemoryAlloc::Chunk *MemoryAlloc::head = nullptr;
size_t MemoryAlloc::freeMemory = 0;
size_t MemoryAlloc::largestFreeBlock = 0;

MemoryAlloc::MemoryAlloc() {}
    80001464:	ff010113          	addi	sp,sp,-16
    80001468:	00813423          	sd	s0,8(sp)
    8000146c:	01010413          	addi	s0,sp,16
    80001470:	00813403          	ld	s0,8(sp)
    80001474:	01010113          	addi	sp,sp,16
    80001478:	00008067          	ret

000000008000147c <_ZN11MemoryAlloc11getInstanceEv>:

MemoryAlloc &MemoryAlloc::getInstance() {
    8000147c:	ff010113          	addi	sp,sp,-16
    80001480:	00813423          	sd	s0,8(sp)
    80001484:	01010413          	addi	s0,sp,16
    static MemoryAlloc instance;
    80001488:	00005797          	auipc	a5,0x5
    8000148c:	c787c783          	lbu	a5,-904(a5) # 80006100 <_ZGVZN11MemoryAlloc11getInstanceEvE8instance>
    80001490:	00079863          	bnez	a5,800014a0 <_ZN11MemoryAlloc11getInstanceEv+0x24>
    80001494:	00100793          	li	a5,1
    80001498:	00005717          	auipc	a4,0x5
    8000149c:	c6f70423          	sb	a5,-920(a4) # 80006100 <_ZGVZN11MemoryAlloc11getInstanceEvE8instance>
    return instance;
}
    800014a0:	00005517          	auipc	a0,0x5
    800014a4:	c6850513          	addi	a0,a0,-920 # 80006108 <_ZZN11MemoryAlloc11getInstanceEvE8instance>
    800014a8:	00813403          	ld	s0,8(sp)
    800014ac:	01010113          	addi	sp,sp,16
    800014b0:	00008067          	ret

00000000800014b4 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>:
    }
    freeMemory -= curr->size + MEM_BLOCK_SIZE;
    updateLargest();
    return (char*)curr + MEM_BLOCK_SIZE;
}
void MemoryAlloc::tryToJoin(Chunk *curr) {
    800014b4:	ff010113          	addi	sp,sp,-16
    800014b8:	00813423          	sd	s0,8(sp)
    800014bc:	01010413          	addi	s0,sp,16
    800014c0:	01c0006f          	j	800014dc <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x28>
    while (curr && curr->next &&
           (char*)curr + MEM_BLOCK_SIZE + curr->size == (char*)curr->next) {
        curr->size += MEM_BLOCK_SIZE + curr->next->size;
    800014c4:	00873683          	ld	a3,8(a4)
    800014c8:	00d787b3          	add	a5,a5,a3
    800014cc:	04078793          	addi	a5,a5,64
    800014d0:	00f53423          	sd	a5,8(a0)
        curr->next = curr->next->next;
    800014d4:	00073783          	ld	a5,0(a4)
    800014d8:	00f53023          	sd	a5,0(a0)
    while (curr && curr->next &&
    800014dc:	00050e63          	beqz	a0,800014f8 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x44>
    800014e0:	00053703          	ld	a4,0(a0)
    800014e4:	00070a63          	beqz	a4,800014f8 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x44>
           (char*)curr + MEM_BLOCK_SIZE + curr->size == (char*)curr->next) {
    800014e8:	00853783          	ld	a5,8(a0)
    800014ec:	04078693          	addi	a3,a5,64
    800014f0:	00d506b3          	add	a3,a0,a3
    while (curr && curr->next &&
    800014f4:	fcd708e3          	beq	a4,a3,800014c4 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE+0x10>
    }
}
    800014f8:	00813403          	ld	s0,8(sp)
    800014fc:	01010113          	addi	sp,sp,16
    80001500:	00008067          	ret

0000000080001504 <_ZN11MemoryAlloc13updateLargestEv>:
        tryToJoin(curr);
    }
    updateLargest();
    return 0;
}
void MemoryAlloc::updateLargest() {
    80001504:	ff010113          	addi	sp,sp,-16
    80001508:	00813423          	sd	s0,8(sp)
    8000150c:	01010413          	addi	s0,sp,16
    size_t largest = 0;
    for (Chunk *curr = head; curr != nullptr; curr = curr->next) {
    80001510:	00005797          	auipc	a5,0x5
    80001514:	c107b783          	ld	a5,-1008(a5) # 80006120 <_ZN11MemoryAlloc4headE>
    size_t largest = 0;
    80001518:	00000693          	li	a3,0
    8000151c:	0080006f          	j	80001524 <_ZN11MemoryAlloc13updateLargestEv+0x20>
    for (Chunk *curr = head; curr != nullptr; curr = curr->next) {
    80001520:	0007b783          	ld	a5,0(a5)
    80001524:	00078a63          	beqz	a5,80001538 <_ZN11MemoryAlloc13updateLargestEv+0x34>
        if (curr->size > largest)
    80001528:	0087b703          	ld	a4,8(a5)
    8000152c:	fee6fae3          	bgeu	a3,a4,80001520 <_ZN11MemoryAlloc13updateLargestEv+0x1c>
            largest = curr->size;
    80001530:	00070693          	mv	a3,a4
    80001534:	fedff06f          	j	80001520 <_ZN11MemoryAlloc13updateLargestEv+0x1c>
    }
    largestFreeBlock = largest;
    80001538:	00005797          	auipc	a5,0x5
    8000153c:	bcd7bc23          	sd	a3,-1064(a5) # 80006110 <_ZN11MemoryAlloc16largestFreeBlockE>
}
    80001540:	00813403          	ld	s0,8(sp)
    80001544:	01010113          	addi	sp,sp,16
    80001548:	00008067          	ret

000000008000154c <_ZN11MemoryAlloc9mem_allocEm>:
void* MemoryAlloc::mem_alloc(size_t size) {
    8000154c:	fe010113          	addi	sp,sp,-32
    80001550:	00113c23          	sd	ra,24(sp)
    80001554:	00813823          	sd	s0,16(sp)
    80001558:	00913423          	sd	s1,8(sp)
    8000155c:	02010413          	addi	s0,sp,32
    if (size == 0 || !head) return nullptr;
    80001560:	0c058863          	beqz	a1,80001630 <_ZN11MemoryAlloc9mem_allocEm+0xe4>
    80001564:	00005497          	auipc	s1,0x5
    80001568:	bbc4b483          	ld	s1,-1092(s1) # 80006120 <_ZN11MemoryAlloc4headE>
    8000156c:	08048063          	beqz	s1,800015ec <_ZN11MemoryAlloc9mem_allocEm+0xa0>
    size = size * MEM_BLOCK_SIZE;
    80001570:	00659593          	slli	a1,a1,0x6
    Chunk* prev = nullptr;
    80001574:	00000713          	li	a4,0
    while (curr && curr->size < size) {
    80001578:	00048c63          	beqz	s1,80001590 <_ZN11MemoryAlloc9mem_allocEm+0x44>
    8000157c:	0084b783          	ld	a5,8(s1)
    80001580:	00b7f863          	bgeu	a5,a1,80001590 <_ZN11MemoryAlloc9mem_allocEm+0x44>
        prev = curr;
    80001584:	00048713          	mv	a4,s1
        curr = curr->next;
    80001588:	0004b483          	ld	s1,0(s1)
    while (curr && curr->size < size) {
    8000158c:	fedff06f          	j	80001578 <_ZN11MemoryAlloc9mem_allocEm+0x2c>
    if (!curr) return nullptr; 
    80001590:	04048e63          	beqz	s1,800015ec <_ZN11MemoryAlloc9mem_allocEm+0xa0>
    if (curr->size >= size + MEM_BLOCK_SIZE) {
    80001594:	0084b783          	ld	a5,8(s1)
    80001598:	04058693          	addi	a3,a1,64
    8000159c:	06d7ea63          	bltu	a5,a3,80001610 <_ZN11MemoryAlloc9mem_allocEm+0xc4>
        Chunk* newChunk = (Chunk*)((char*)curr + MEM_BLOCK_SIZE + size);
    800015a0:	00d486b3          	add	a3,s1,a3
        newChunk->size = curr->size - size - MEM_BLOCK_SIZE;
    800015a4:	40b787b3          	sub	a5,a5,a1
    800015a8:	fc078793          	addi	a5,a5,-64
    800015ac:	00f6b423          	sd	a5,8(a3)
        newChunk->next = curr->next;
    800015b0:	0004b783          	ld	a5,0(s1)
    800015b4:	00f6b023          	sd	a5,0(a3)
        curr->size = size;
    800015b8:	00b4b423          	sd	a1,8(s1)
        if (prev) prev->next = newChunk;
    800015bc:	04070463          	beqz	a4,80001604 <_ZN11MemoryAlloc9mem_allocEm+0xb8>
    800015c0:	00d73023          	sd	a3,0(a4)
    freeMemory -= curr->size + MEM_BLOCK_SIZE;
    800015c4:	0084b683          	ld	a3,8(s1)
    800015c8:	00005717          	auipc	a4,0x5
    800015cc:	b5070713          	addi	a4,a4,-1200 # 80006118 <_ZN11MemoryAlloc10freeMemoryE>
    800015d0:	00073783          	ld	a5,0(a4)
    800015d4:	40d787b3          	sub	a5,a5,a3
    800015d8:	fc078793          	addi	a5,a5,-64
    800015dc:	00f73023          	sd	a5,0(a4)
    updateLargest();
    800015e0:	00000097          	auipc	ra,0x0
    800015e4:	f24080e7          	jalr	-220(ra) # 80001504 <_ZN11MemoryAlloc13updateLargestEv>
    return (char*)curr + MEM_BLOCK_SIZE;
    800015e8:	04048493          	addi	s1,s1,64
}
    800015ec:	00048513          	mv	a0,s1
    800015f0:	01813083          	ld	ra,24(sp)
    800015f4:	01013403          	ld	s0,16(sp)
    800015f8:	00813483          	ld	s1,8(sp)
    800015fc:	02010113          	addi	sp,sp,32
    80001600:	00008067          	ret
        else head = newChunk;
    80001604:	00005797          	auipc	a5,0x5
    80001608:	b0d7be23          	sd	a3,-1252(a5) # 80006120 <_ZN11MemoryAlloc4headE>
    8000160c:	fb9ff06f          	j	800015c4 <_ZN11MemoryAlloc9mem_allocEm+0x78>
        if (prev) prev->next = curr->next;
    80001610:	00070863          	beqz	a4,80001620 <_ZN11MemoryAlloc9mem_allocEm+0xd4>
    80001614:	0004b783          	ld	a5,0(s1)
    80001618:	00f73023          	sd	a5,0(a4)
    8000161c:	fa9ff06f          	j	800015c4 <_ZN11MemoryAlloc9mem_allocEm+0x78>
        else head = curr->next;
    80001620:	0004b783          	ld	a5,0(s1)
    80001624:	00005717          	auipc	a4,0x5
    80001628:	aef73e23          	sd	a5,-1284(a4) # 80006120 <_ZN11MemoryAlloc4headE>
    8000162c:	f99ff06f          	j	800015c4 <_ZN11MemoryAlloc9mem_allocEm+0x78>
    if (size == 0 || !head) return nullptr;
    80001630:	00000493          	li	s1,0
    80001634:	fb9ff06f          	j	800015ec <_ZN11MemoryAlloc9mem_allocEm+0xa0>

0000000080001638 <_ZN11MemoryAlloc8mem_freeEPv>:
    if (mem == nullptr || (char*)mem < HEAP_START_ADDR || (char*)mem >= HEAP_END_ADDR)
    80001638:	0c050a63          	beqz	a0,8000170c <_ZN11MemoryAlloc8mem_freeEPv+0xd4>
    8000163c:	00005797          	auipc	a5,0x5
    80001640:	a147b783          	ld	a5,-1516(a5) # 80006050 <HEAP_START_ADDR>
    80001644:	0cf56863          	bltu	a0,a5,80001714 <_ZN11MemoryAlloc8mem_freeEPv+0xdc>
    80001648:	00005797          	auipc	a5,0x5
    8000164c:	a007b783          	ld	a5,-1536(a5) # 80006048 <HEAP_END_ADDR>
    80001650:	0cf57663          	bgeu	a0,a5,8000171c <_ZN11MemoryAlloc8mem_freeEPv+0xe4>
int MemoryAlloc::mem_free(void *mem) {
    80001654:	fe010113          	addi	sp,sp,-32
    80001658:	00113c23          	sd	ra,24(sp)
    8000165c:	00813823          	sd	s0,16(sp)
    80001660:	00913423          	sd	s1,8(sp)
    80001664:	02010413          	addi	s0,sp,32
    Chunk *blk = (Chunk*)((char*)mem - MEM_BLOCK_SIZE);
    80001668:	fc050493          	addi	s1,a0,-64
    if (!head || blk < head) {
    8000166c:	00005797          	auipc	a5,0x5
    80001670:	ab47b783          	ld	a5,-1356(a5) # 80006120 <_ZN11MemoryAlloc4headE>
    80001674:	00078463          	beqz	a5,8000167c <_ZN11MemoryAlloc8mem_freeEPv+0x44>
    80001678:	06f4fc63          	bgeu	s1,a5,800016f0 <_ZN11MemoryAlloc8mem_freeEPv+0xb8>
        blk->next = head;
    8000167c:	fcf53023          	sd	a5,-64(a0)
        head = blk;
    80001680:	00005797          	auipc	a5,0x5
    80001684:	aa97b023          	sd	s1,-1376(a5) # 80006120 <_ZN11MemoryAlloc4headE>
    freeMemory += blk->size + MEM_BLOCK_SIZE;
    80001688:	fc853783          	ld	a5,-56(a0)
    8000168c:	00005717          	auipc	a4,0x5
    80001690:	a8c70713          	addi	a4,a4,-1396 # 80006118 <_ZN11MemoryAlloc10freeMemoryE>
    80001694:	00073683          	ld	a3,0(a4)
    80001698:	00d787b3          	add	a5,a5,a3
    8000169c:	04078793          	addi	a5,a5,64
    800016a0:	00f73023          	sd	a5,0(a4)
    tryToJoin(blk);
    800016a4:	00048513          	mv	a0,s1
    800016a8:	00000097          	auipc	ra,0x0
    800016ac:	e0c080e7          	jalr	-500(ra) # 800014b4 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>
    if (blk != head) {
    800016b0:	00005797          	auipc	a5,0x5
    800016b4:	a707b783          	ld	a5,-1424(a5) # 80006120 <_ZN11MemoryAlloc4headE>
    800016b8:	00978c63          	beq	a5,s1,800016d0 <_ZN11MemoryAlloc8mem_freeEPv+0x98>
        while (curr->next != blk) curr = curr->next;
    800016bc:	00078513          	mv	a0,a5
    800016c0:	0007b783          	ld	a5,0(a5)
    800016c4:	fe979ce3          	bne	a5,s1,800016bc <_ZN11MemoryAlloc8mem_freeEPv+0x84>
        tryToJoin(curr);
    800016c8:	00000097          	auipc	ra,0x0
    800016cc:	dec080e7          	jalr	-532(ra) # 800014b4 <_ZN11MemoryAlloc9tryToJoinEPNS_5ChunkE>
    updateLargest();
    800016d0:	00000097          	auipc	ra,0x0
    800016d4:	e34080e7          	jalr	-460(ra) # 80001504 <_ZN11MemoryAlloc13updateLargestEv>
    return 0;
    800016d8:	00000513          	li	a0,0
}
    800016dc:	01813083          	ld	ra,24(sp)
    800016e0:	01013403          	ld	s0,16(sp)
    800016e4:	00813483          	ld	s1,8(sp)
    800016e8:	02010113          	addi	sp,sp,32
    800016ec:	00008067          	ret
        while (curr->next && curr->next < blk) {
    800016f0:	00078713          	mv	a4,a5
    800016f4:	0007b783          	ld	a5,0(a5)
    800016f8:	00078463          	beqz	a5,80001700 <_ZN11MemoryAlloc8mem_freeEPv+0xc8>
    800016fc:	fe97eae3          	bltu	a5,s1,800016f0 <_ZN11MemoryAlloc8mem_freeEPv+0xb8>
        blk->next = curr->next;
    80001700:	fcf53023          	sd	a5,-64(a0)
        curr->next = blk;
    80001704:	00973023          	sd	s1,0(a4)
    80001708:	f81ff06f          	j	80001688 <_ZN11MemoryAlloc8mem_freeEPv+0x50>
        return -1;
    8000170c:	fff00513          	li	a0,-1
    80001710:	00008067          	ret
    80001714:	fff00513          	li	a0,-1
    80001718:	00008067          	ret
    8000171c:	fff00513          	li	a0,-1
}
    80001720:	00008067          	ret

0000000080001724 <_ZN11MemoryAlloc18mem_get_free_spaceEv>:

size_t MemoryAlloc::mem_get_free_space() {
    80001724:	ff010113          	addi	sp,sp,-16
    80001728:	00813423          	sd	s0,8(sp)
    8000172c:	01010413          	addi	s0,sp,16
    return freeMemory;
}
    80001730:	00005517          	auipc	a0,0x5
    80001734:	9e853503          	ld	a0,-1560(a0) # 80006118 <_ZN11MemoryAlloc10freeMemoryE>
    80001738:	00813403          	ld	s0,8(sp)
    8000173c:	01010113          	addi	sp,sp,16
    80001740:	00008067          	ret

0000000080001744 <_ZN11MemoryAlloc26mem_get_largest_free_blockEv>:

size_t MemoryAlloc::mem_get_largest_free_block() {
    80001744:	ff010113          	addi	sp,sp,-16
    80001748:	00813423          	sd	s0,8(sp)
    8000174c:	01010413          	addi	s0,sp,16
    return largestFreeBlock;
}
    80001750:	00005517          	auipc	a0,0x5
    80001754:	9c053503          	ld	a0,-1600(a0) # 80006110 <_ZN11MemoryAlloc16largestFreeBlockE>
    80001758:	00813403          	ld	s0,8(sp)
    8000175c:	01010113          	addi	sp,sp,16
    80001760:	00008067          	ret

0000000080001764 <_Z12_printStringPKc>:
#include "../h/print.hpp"
#include "../h/riscv.hpp"
#include "../lib/console.h"

void _printString(char const *string)
{
    80001764:	fe010113          	addi	sp,sp,-32
    80001768:	00113c23          	sd	ra,24(sp)
    8000176c:	00813823          	sd	s0,16(sp)
    80001770:	00913423          	sd	s1,8(sp)
    80001774:	02010413          	addi	s0,sp,32
    80001778:	00050493          	mv	s1,a0
    8000177c:	0100006f          	j	8000178c <_Z12_printStringPKc+0x28>
    while (*string != '\0')
    {
        __putc(*string);
    80001780:	00003097          	auipc	ra,0x3
    80001784:	24c080e7          	jalr	588(ra) # 800049cc <__putc>
        string++;
    80001788:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    8000178c:	0004c503          	lbu	a0,0(s1)
    80001790:	fe0518e3          	bnez	a0,80001780 <_Z12_printStringPKc+0x1c>
    }
}
    80001794:	01813083          	ld	ra,24(sp)
    80001798:	01013403          	ld	s0,16(sp)
    8000179c:	00813483          	ld	s1,8(sp)
    800017a0:	02010113          	addi	sp,sp,32
    800017a4:	00008067          	ret

00000000800017a8 <_Z13_printIntegermi>:

void _printInteger(uint64 integer, int base)
{
    800017a8:	fd010113          	addi	sp,sp,-48
    800017ac:	02113423          	sd	ra,40(sp)
    800017b0:	02813023          	sd	s0,32(sp)
    800017b4:	00913c23          	sd	s1,24(sp)
    800017b8:	03010413          	addi	s0,sp,48
    {
        neg = 1;
        x = -integer;
    } else
    {
        x = integer;
    800017bc:	0005051b          	sext.w	a0,a0
    }

    i = 0;
    800017c0:	00000493          	li	s1,0
    do
    {
        buf[i++] = digits[x % base];
    800017c4:	0005871b          	sext.w	a4,a1
    800017c8:	02b576bb          	remuw	a3,a0,a1
    800017cc:	02069613          	slli	a2,a3,0x20
    800017d0:	02065613          	srli	a2,a2,0x20
    800017d4:	00004697          	auipc	a3,0x4
    800017d8:	91468693          	addi	a3,a3,-1772 # 800050e8 <_ZZ13_printIntegermiE6digits>
    800017dc:	00c686b3          	add	a3,a3,a2
    800017e0:	0006c683          	lbu	a3,0(a3)
    800017e4:	fe040613          	addi	a2,s0,-32
    800017e8:	009607b3          	add	a5,a2,s1
    800017ec:	0014849b          	addiw	s1,s1,1
    800017f0:	fed78823          	sb	a3,-16(a5)
    } while ((x /= base) != 0);
    800017f4:	0005069b          	sext.w	a3,a0
    800017f8:	02b5553b          	divuw	a0,a0,a1
    800017fc:	fce6f4e3          	bgeu	a3,a4,800017c4 <_Z13_printIntegermi+0x1c>
    80001800:	0180006f          	j	80001818 <_Z13_printIntegermi+0x70>
    if (neg)
        buf[i++] = '-';

    while (--i >= 0) { __putc(buf[i]); }
    80001804:	fe040793          	addi	a5,s0,-32
    80001808:	009787b3          	add	a5,a5,s1
    8000180c:	ff07c503          	lbu	a0,-16(a5)
    80001810:	00003097          	auipc	ra,0x3
    80001814:	1bc080e7          	jalr	444(ra) # 800049cc <__putc>
    80001818:	fff4849b          	addiw	s1,s1,-1
    8000181c:	fe04d4e3          	bgez	s1,80001804 <_Z13_printIntegermi+0x5c>
    80001820:	02813083          	ld	ra,40(sp)
    80001824:	02013403          	ld	s0,32(sp)
    80001828:	01813483          	ld	s1,24(sp)
    8000182c:	03010113          	addi	sp,sp,48
    80001830:	00008067          	ret

0000000080001834 <_ZN5Riscv10popSppSpieEv>:
#include "../h/MemoryAlloc.hpp"
#include "../h/print.hpp"
#include "../h/Semaphore.hpp"

void Riscv::popSppSpie()
{
    80001834:	ff010113          	addi	sp,sp,-16
    80001838:	00813423          	sd	s0,8(sp)
    8000183c:	01010413          	addi	s0,sp,16
    asm volatile ("csrs sstatus, %[mask]" : : [mask] "r"(mask));
}

inline void Riscv::mc_sstatus(uint64 mask)
{
    asm volatile ("csrc sstatus, %[mask]" : : [mask] "r"(mask));
    80001840:	10000793          	li	a5,256
    80001844:	1007b073          	csrc	sstatus,a5
    mc_sstatus(SSTATUS_SPP);
    asm volatile("csrw sepc, ra");
    80001848:	14109073          	csrw	sepc,ra
    asm volatile("sret");
    8000184c:	10200073          	sret
}
    80001850:	00813403          	ld	s0,8(sp)
    80001854:	01010113          	addi	sp,sp,16
    80001858:	00008067          	ret

000000008000185c <_ZN5Riscv20handleSupervisorTrapEv>:

void Riscv::handleSupervisorTrap()
{
    8000185c:	f4010113          	addi	sp,sp,-192
    80001860:	0a113c23          	sd	ra,184(sp)
    80001864:	0a813823          	sd	s0,176(sp)
    80001868:	0a913423          	sd	s1,168(sp)
    8000186c:	0c010413          	addi	s0,sp,192
    asm volatile ("csrr %[sepc], sepc" : [sepc] "=r"(sepc));
    80001870:	141027f3          	csrr	a5,sepc
    80001874:	f4f43823          	sd	a5,-176(s0)
    return sepc;
    80001878:	f5043783          	ld	a5,-176(s0)
    uint64 volatile sepc = r_sepc();
    8000187c:	fcf43c23          	sd	a5,-40(s0)
}

inline uint64 Riscv::r_sstatus()
{
    uint64 volatile sstatus;
    asm volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    80001880:	100027f3          	csrr	a5,sstatus
    80001884:	f4f43423          	sd	a5,-184(s0)
    return sstatus;
    80001888:	f4843783          	ld	a5,-184(s0)
    uint64 volatile sstatus = r_sstatus();
    8000188c:	fcf43823          	sd	a5,-48(s0)
    asm volatile ("csrr %[scause], scause" : [scause] "=r"(scause));
    80001890:	142027f3          	csrr	a5,scause
    80001894:	f4f43023          	sd	a5,-192(s0)
    return scause;
    80001898:	f4043483          	ld	s1,-192(s0)
    uint64 scause = r_scause();
    if (scause == 8 || scause == 9)
    8000189c:	ff848713          	addi	a4,s1,-8
    800018a0:	00100793          	li	a5,1
    800018a4:	06e7fc63          	bgeu	a5,a4,8000191c <_ZN5Riscv20handleSupervisorTrapEv+0xc0>
                __putc(r_stack_reg(A1));
                break;
            }
        }
    }
    else if (scause == 0x8000000000000001UL)
    800018a8:	fff00793          	li	a5,-1
    800018ac:	03f79793          	slli	a5,a5,0x3f
    800018b0:	00178793          	addi	a5,a5,1
    800018b4:	2af48a63          	beq	s1,a5,80001b68 <_ZN5Riscv20handleSupervisorTrapEv+0x30c>
        // {
        //     TCB::timeSliceCounter = 0;
        //     TCB::dispatch();
        // }
    }
    else if (scause == 0x8000000000000009UL)
    800018b8:	fff00793          	li	a5,-1
    800018bc:	03f79793          	slli	a5,a5,0x3f
    800018c0:	00978793          	addi	a5,a5,9
    800018c4:	2cf48863          	beq	s1,a5,80001b94 <_ZN5Riscv20handleSupervisorTrapEv+0x338>
        // interrupt: yes; cause code: supervisor external interrupt (PLIC; could be keyboard)
        console_handler();
    }
    else
    {
        _printString("Unhandled exception, SCAUSE: ");
    800018c8:	00004517          	auipc	a0,0x4
    800018cc:	83850513          	addi	a0,a0,-1992 # 80005100 <_ZZ13_printIntegermiE6digits+0x18>
    800018d0:	00000097          	auipc	ra,0x0
    800018d4:	e94080e7          	jalr	-364(ra) # 80001764 <_Z12_printStringPKc>
        _printInteger(scause, 16);
    800018d8:	01000593          	li	a1,16
    800018dc:	00048513          	mv	a0,s1
    800018e0:	00000097          	auipc	ra,0x0
    800018e4:	ec8080e7          	jalr	-312(ra) # 800017a8 <_Z13_printIntegermi>
        _printString(", SEPC: ");
    800018e8:	00004517          	auipc	a0,0x4
    800018ec:	83850513          	addi	a0,a0,-1992 # 80005120 <_ZZ13_printIntegermiE6digits+0x38>
    800018f0:	00000097          	auipc	ra,0x0
    800018f4:	e74080e7          	jalr	-396(ra) # 80001764 <_Z12_printStringPKc>
        _printInteger(sepc, 16);
    800018f8:	fd843503          	ld	a0,-40(s0)
    800018fc:	01000593          	li	a1,16
    80001900:	00000097          	auipc	ra,0x0
    80001904:	ea8080e7          	jalr	-344(ra) # 800017a8 <_Z13_printIntegermi>
        _printString("\n");
    80001908:	00004517          	auipc	a0,0x4
    8000190c:	a8850513          	addi	a0,a0,-1400 # 80005390 <_ZTV9Semaphore+0x130>
    80001910:	00000097          	auipc	ra,0x0
    80001914:	e54080e7          	jalr	-428(ra) # 80001764 <_Z12_printStringPKc>
        while(1);
    80001918:	0000006f          	j	80001918 <_ZN5Riscv20handleSupervisorTrapEv+0xbc>
        sepc += 4;
    8000191c:	fd843783          	ld	a5,-40(s0)
    80001920:	00478793          	addi	a5,a5,4
    80001924:	fcf43c23          	sd	a5,-40(s0)
};

inline uint64 Riscv::r_stack_reg(uint64 reg)
{
    uint64 volatile regValue;
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80001928:	05043783          	ld	a5,80(s0)
    8000192c:	f4f43c23          	sd	a5,-168(s0)
    return regValue;
    80001930:	f5843783          	ld	a5,-168(s0)
        switch (call)
    80001934:	04200713          	li	a4,66
    80001938:	22f76c63          	bltu	a4,a5,80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
    8000193c:	00279793          	slli	a5,a5,0x2
    80001940:	00003717          	auipc	a4,0x3
    80001944:	7ec70713          	addi	a4,a4,2028 # 8000512c <_ZZ13_printIntegermiE6digits+0x44>
    80001948:	00e787b3          	add	a5,a5,a4
    8000194c:	0007a783          	lw	a5,0(a5)
    80001950:	00e787b3          	add	a5,a5,a4
    80001954:	00078067          	jr	a5
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80001958:	05843783          	ld	a5,88(s0)
    8000195c:	f6f43023          	sd	a5,-160(s0)
    return regValue;
    80001960:	f6043483          	ld	s1,-160(s0)
                void * ptr = MemoryAlloc::getInstance().mem_alloc(size);
    80001964:	00000097          	auipc	ra,0x0
    80001968:	b18080e7          	jalr	-1256(ra) # 8000147c <_ZN11MemoryAlloc11getInstanceEv>
    8000196c:	00048593          	mv	a1,s1
    80001970:	00000097          	auipc	ra,0x0
    80001974:	bdc080e7          	jalr	-1060(ra) # 8000154c <_ZN11MemoryAlloc9mem_allocEm>
}

inline void Riscv::w_stack_reg(uint64 reg, uint64 value)
{
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80001978:	04a43823          	sd	a0,80(s0)
}
    8000197c:	1f40006f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80001980:	05843783          	ld	a5,88(s0)
    80001984:	f6f43423          	sd	a5,-152(s0)
    return regValue;
    80001988:	f6843483          	ld	s1,-152(s0)
                int ret=MemoryAlloc::getInstance().mem_free(mem);
    8000198c:	00000097          	auipc	ra,0x0
    80001990:	af0080e7          	jalr	-1296(ra) # 8000147c <_ZN11MemoryAlloc11getInstanceEv>
    80001994:	00048513          	mv	a0,s1
    80001998:	00000097          	auipc	ra,0x0
    8000199c:	ca0080e7          	jalr	-864(ra) # 80001638 <_ZN11MemoryAlloc8mem_freeEPv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800019a0:	04a43823          	sd	a0,80(s0)
}
    800019a4:	1cc0006f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
                size_t freeSpace=MemoryAlloc::getInstance().mem_get_free_space();
    800019a8:	00000097          	auipc	ra,0x0
    800019ac:	ad4080e7          	jalr	-1324(ra) # 8000147c <_ZN11MemoryAlloc11getInstanceEv>
    800019b0:	00000097          	auipc	ra,0x0
    800019b4:	d74080e7          	jalr	-652(ra) # 80001724 <_ZN11MemoryAlloc18mem_get_free_spaceEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800019b8:	04a43823          	sd	a0,80(s0)
}
    800019bc:	1b40006f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
                size_t largestFreeBlock=MemoryAlloc::getInstance().mem_get_largest_free_block();
    800019c0:	00000097          	auipc	ra,0x0
    800019c4:	abc080e7          	jalr	-1348(ra) # 8000147c <_ZN11MemoryAlloc11getInstanceEv>
    800019c8:	00000097          	auipc	ra,0x0
    800019cc:	d7c080e7          	jalr	-644(ra) # 80001744 <_ZN11MemoryAlloc26mem_get_largest_free_blockEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    800019d0:	04a43823          	sd	a0,80(s0)
}
    800019d4:	19c0006f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800019d8:	05843783          	ld	a5,88(s0)
    800019dc:	f8f43423          	sd	a5,-120(s0)
    return regValue;
    800019e0:	f8843483          	ld	s1,-120(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800019e4:	06043783          	ld	a5,96(s0)
    800019e8:	f8f43023          	sd	a5,-128(s0)
    return regValue;
    800019ec:	f8043503          	ld	a0,-128(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800019f0:	06843783          	ld	a5,104(s0)
    800019f4:	f6f43c23          	sd	a5,-136(s0)
    return regValue;
    800019f8:	f7843583          	ld	a1,-136(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    800019fc:	07043783          	ld	a5,112(s0)
    80001a00:	f6f43823          	sd	a5,-144(s0)
    return regValue;
    80001a04:	f7043603          	ld	a2,-144(s0)
                TCB* thread = TCB::createThread((TCB::Body)start_routine, arg, (uint64*)stack);
    80001a08:	00001097          	auipc	ra,0x1
    80001a0c:	d64080e7          	jalr	-668(ra) # 8000276c <_ZN3TCB12createThreadEPFvPvES0_Pm>
                if (handle) *handle = (thread_t)thread;
    80001a10:	00048463          	beqz	s1,80001a18 <_ZN5Riscv20handleSupervisorTrapEv+0x1bc>
    80001a14:	00a4b023          	sd	a0,0(s1)
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80001a18:	00000793          	li	a5,0
    80001a1c:	04f43823          	sd	a5,80(s0)
}
    80001a20:	1500006f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
                TCB::exit();
    80001a24:	00001097          	auipc	ra,0x1
    80001a28:	e4c080e7          	jalr	-436(ra) # 80002870 <_ZN3TCB4exitEv>
                break;
    80001a2c:	1440006f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
                TCB::dispatch();
    80001a30:	00001097          	auipc	ra,0x1
    80001a34:	dd0080e7          	jalr	-560(ra) # 80002800 <_ZN3TCB8dispatchEv>
                break;
    80001a38:	1380006f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80001a3c:	06043783          	ld	a5,96(s0)
    80001a40:	f8f43c23          	sd	a5,-104(s0)
    return regValue;
    80001a44:	f9843783          	ld	a5,-104(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80001a48:	05843703          	ld	a4,88(s0)
    80001a4c:	f8e43823          	sd	a4,-112(s0)
    return regValue;
    80001a50:	f9043703          	ld	a4,-112(s0)

    
    bool isBlocked() const { return blocked; }

    void setPair(TCB* t){
        pair=t;
    80001a54:	02f73c23          	sd	a5,56(a4)
    80001a58:	02e7bc23          	sd	a4,56(a5)
    }
    80001a5c:	1140006f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
                TCB::running->sync();
    80001a60:	00004517          	auipc	a0,0x4
    80001a64:	6d053503          	ld	a0,1744(a0) # 80006130 <_ZN3TCB7runningE>
    80001a68:	00001097          	auipc	ra,0x1
    80001a6c:	e48080e7          	jalr	-440(ra) # 800028b0 <_ZN3TCB4syncEv>
                break;
    80001a70:	1000006f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80001a74:	05843783          	ld	a5,88(s0)
    80001a78:	faf43423          	sd	a5,-88(s0)
    return regValue;
    80001a7c:	fa843503          	ld	a0,-88(s0)
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80001a80:	06043783          	ld	a5,96(s0)
    80001a84:	faf43023          	sd	a5,-96(s0)
    return regValue;
    80001a88:	fa043583          	ld	a1,-96(s0)
                int ret = _Semaphore::createHandleSemaphore(handle, init);
    80001a8c:	0005859b          	sext.w	a1,a1
    80001a90:	00000097          	auipc	ra,0x0
    80001a94:	4a8080e7          	jalr	1192(ra) # 80001f38 <_ZN10_Semaphore21createHandleSemaphoreEPPS_j>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80001a98:	04a43823          	sd	a0,80(s0)
}
    80001a9c:	0d40006f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80001aa0:	05843783          	ld	a5,88(s0)
    80001aa4:	faf43823          	sd	a5,-80(s0)
    return regValue;
    80001aa8:	fb043483          	ld	s1,-80(s0)
                if (!sem) {
    80001aac:	00049863          	bnez	s1,80001abc <_ZN5Riscv20handleSupervisorTrapEv+0x260>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80001ab0:	fff00793          	li	a5,-1
    80001ab4:	04f43823          	sd	a5,80(s0)
}
    80001ab8:	0b80006f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
                delete sem;
    80001abc:	00048513          	mv	a0,s1
    80001ac0:	00000097          	auipc	ra,0x0
    80001ac4:	250080e7          	jalr	592(ra) # 80001d10 <_ZN10_SemaphoreD1Ev>
    80001ac8:	00048513          	mv	a0,s1
    80001acc:	00001097          	auipc	ra,0x1
    80001ad0:	8d4080e7          	jalr	-1836(ra) # 800023a0 <_ZdlPv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80001ad4:	00000793          	li	a5,0
    80001ad8:	04f43823          	sd	a5,80(s0)
}
    80001adc:	0940006f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80001ae0:	05843783          	ld	a5,88(s0)
    80001ae4:	faf43c23          	sd	a5,-72(s0)
    return regValue;
    80001ae8:	fb843503          	ld	a0,-72(s0)
                if (!sem) {
    80001aec:	00051863          	bnez	a0,80001afc <_ZN5Riscv20handleSupervisorTrapEv+0x2a0>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80001af0:	fff00793          	li	a5,-1
    80001af4:	04f43823          	sd	a5,80(s0)
}
    80001af8:	0780006f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
                int ret = sem->wait();
    80001afc:	00000097          	auipc	ra,0x0
    80001b00:	32c080e7          	jalr	812(ra) # 80001e28 <_ZN10_Semaphore4waitEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80001b04:	04a43823          	sd	a0,80(s0)
}
    80001b08:	0680006f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80001b0c:	05843783          	ld	a5,88(s0)
    80001b10:	fcf43023          	sd	a5,-64(s0)
    return regValue;
    80001b14:	fc043503          	ld	a0,-64(s0)
                if (!sem) {
    80001b18:	00051863          	bnez	a0,80001b28 <_ZN5Riscv20handleSupervisorTrapEv+0x2cc>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80001b1c:	fff00793          	li	a5,-1
    80001b20:	04f43823          	sd	a5,80(s0)
}
    80001b24:	04c0006f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
                sem->signal();
    80001b28:	00000097          	auipc	ra,0x0
    80001b2c:	3c8080e7          	jalr	968(ra) # 80001ef0 <_ZN10_Semaphore6signalEv>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80001b30:	00000793          	li	a5,0
    80001b34:	04f43823          	sd	a5,80(s0)
}
    80001b38:	0380006f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
                char c = __getc();
    80001b3c:	00003097          	auipc	ra,0x3
    80001b40:	ecc080e7          	jalr	-308(ra) # 80004a08 <__getc>
    asm volatile("sd %[regVal], %[regNum]*8(fp)" : : [regVal]"r"(value), [regNum] "i"(reg));
    80001b44:	04a43823          	sd	a0,80(s0)
}
    80001b48:	0280006f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
    asm volatile("ld %[regVal], %[regNum]*8(fp)" : [regVal]"=r"(regValue) : [regNum] "i"(reg));
    80001b4c:	05843783          	ld	a5,88(s0)
    80001b50:	fcf43423          	sd	a5,-56(s0)
    return regValue;
    80001b54:	fc843503          	ld	a0,-56(s0)
                __putc(r_stack_reg(A1));
    80001b58:	0ff57513          	andi	a0,a0,255
    80001b5c:	00003097          	auipc	ra,0x3
    80001b60:	e70080e7          	jalr	-400(ra) # 800049cc <__putc>
                break;
    80001b64:	00c0006f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>
    asm volatile ("csrc sip, %[mask]" : : [mask] "r"(mask));
    80001b68:	00200793          	li	a5,2
    80001b6c:	1447b073          	csrc	sip,a5
    }
    
    w_sstatus(sstatus);
    80001b70:	fd043783          	ld	a5,-48(s0)
    asm volatile ("csrw sstatus, %[sstatus]" : : [sstatus] "r"(sstatus));
    80001b74:	10079073          	csrw	sstatus,a5
    w_sepc(sepc);
    80001b78:	fd843783          	ld	a5,-40(s0)
    asm volatile ("csrw sepc, %[sepc]" : : [sepc] "r"(sepc));
    80001b7c:	14179073          	csrw	sepc,a5
    80001b80:	0b813083          	ld	ra,184(sp)
    80001b84:	0b013403          	ld	s0,176(sp)
    80001b88:	0a813483          	ld	s1,168(sp)
    80001b8c:	0c010113          	addi	sp,sp,192
    80001b90:	00008067          	ret
        console_handler();
    80001b94:	00003097          	auipc	ra,0x3
    80001b98:	eac080e7          	jalr	-340(ra) # 80004a40 <console_handler>
    80001b9c:	fd5ff06f          	j	80001b70 <_ZN5Riscv20handleSupervisorTrapEv+0x314>

0000000080001ba0 <_Z41__static_initialization_and_destruction_0ii>:
}

void Scheduler::put(TCB *tcb)
{
    readyThreadQueue.addLast(tcb);
    80001ba0:	ff010113          	addi	sp,sp,-16
    80001ba4:	00813423          	sd	s0,8(sp)
    80001ba8:	01010413          	addi	s0,sp,16
    80001bac:	00100793          	li	a5,1
    80001bb0:	00f50863          	beq	a0,a5,80001bc0 <_Z41__static_initialization_and_destruction_0ii+0x20>
    80001bb4:	00813403          	ld	s0,8(sp)
    80001bb8:	01010113          	addi	sp,sp,16
    80001bbc:	00008067          	ret
    80001bc0:	000107b7          	lui	a5,0x10
    80001bc4:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80001bc8:	fef596e3          	bne	a1,a5,80001bb4 <_Z41__static_initialization_and_destruction_0ii+0x14>
        Elem *next;
        Elem(T* data,Elem *next):data(data),next(next){};
    };
    Elem *head,*tail;
public:
    List():head(0),tail(0){};
    80001bcc:	00004797          	auipc	a5,0x4
    80001bd0:	59478793          	addi	a5,a5,1428 # 80006160 <_ZN9Scheduler16readyThreadQueueE>
    80001bd4:	0007b023          	sd	zero,0(a5)
    80001bd8:	0007b423          	sd	zero,8(a5)
    80001bdc:	fd9ff06f          	j	80001bb4 <_Z41__static_initialization_and_destruction_0ii+0x14>

0000000080001be0 <_ZN9Scheduler3getEv>:
{
    80001be0:	fe010113          	addi	sp,sp,-32
    80001be4:	00113c23          	sd	ra,24(sp)
    80001be8:	00813823          	sd	s0,16(sp)
    80001bec:	00913423          	sd	s1,8(sp)
    80001bf0:	02010413          	addi	s0,sp,32
            head=tail=elem;
        }
    }

    T* removeFirst(){
        if(!head){
    80001bf4:	00004517          	auipc	a0,0x4
    80001bf8:	56c53503          	ld	a0,1388(a0) # 80006160 <_ZN9Scheduler16readyThreadQueueE>
    80001bfc:	04050263          	beqz	a0,80001c40 <_ZN9Scheduler3getEv+0x60>
            return 0;
        }
        else{
            Elem *elem=head;
            head=head->next;
    80001c00:	00853783          	ld	a5,8(a0)
    80001c04:	00004717          	auipc	a4,0x4
    80001c08:	54f73e23          	sd	a5,1372(a4) # 80006160 <_ZN9Scheduler16readyThreadQueueE>
            if(!head){
    80001c0c:	02078463          	beqz	a5,80001c34 <_ZN9Scheduler3getEv+0x54>
                tail=0;
            }
            T* ret=elem->data;
    80001c10:	00053483          	ld	s1,0(a0)
            delete elem;
    80001c14:	00000097          	auipc	ra,0x0
    80001c18:	78c080e7          	jalr	1932(ra) # 800023a0 <_ZdlPv>
}
    80001c1c:	00048513          	mv	a0,s1
    80001c20:	01813083          	ld	ra,24(sp)
    80001c24:	01013403          	ld	s0,16(sp)
    80001c28:	00813483          	ld	s1,8(sp)
    80001c2c:	02010113          	addi	sp,sp,32
    80001c30:	00008067          	ret
                tail=0;
    80001c34:	00004797          	auipc	a5,0x4
    80001c38:	5207ba23          	sd	zero,1332(a5) # 80006168 <_ZN9Scheduler16readyThreadQueueE+0x8>
    80001c3c:	fd5ff06f          	j	80001c10 <_ZN9Scheduler3getEv+0x30>
            return 0;
    80001c40:	00050493          	mv	s1,a0
    return readyThreadQueue.removeFirst();
    80001c44:	fd9ff06f          	j	80001c1c <_ZN9Scheduler3getEv+0x3c>

0000000080001c48 <_ZN9Scheduler3putEP3TCB>:
{
    80001c48:	fe010113          	addi	sp,sp,-32
    80001c4c:	00113c23          	sd	ra,24(sp)
    80001c50:	00813823          	sd	s0,16(sp)
    80001c54:	00913423          	sd	s1,8(sp)
    80001c58:	02010413          	addi	s0,sp,32
    80001c5c:	00050493          	mv	s1,a0
        Elem *elem=new Elem(data,0);
    80001c60:	01000513          	li	a0,16
    80001c64:	00000097          	auipc	ra,0x0
    80001c68:	6ec080e7          	jalr	1772(ra) # 80002350 <_Znwm>
        Elem(T* data,Elem *next):data(data),next(next){};
    80001c6c:	00953023          	sd	s1,0(a0)
    80001c70:	00053423          	sd	zero,8(a0)
        if(tail){
    80001c74:	00004797          	auipc	a5,0x4
    80001c78:	4f47b783          	ld	a5,1268(a5) # 80006168 <_ZN9Scheduler16readyThreadQueueE+0x8>
    80001c7c:	02078263          	beqz	a5,80001ca0 <_ZN9Scheduler3putEP3TCB+0x58>
            tail->next=elem;
    80001c80:	00a7b423          	sd	a0,8(a5)
            tail=elem;
    80001c84:	00004797          	auipc	a5,0x4
    80001c88:	4ea7b223          	sd	a0,1252(a5) # 80006168 <_ZN9Scheduler16readyThreadQueueE+0x8>
    80001c8c:	01813083          	ld	ra,24(sp)
    80001c90:	01013403          	ld	s0,16(sp)
    80001c94:	00813483          	ld	s1,8(sp)
    80001c98:	02010113          	addi	sp,sp,32
    80001c9c:	00008067          	ret
            head=tail=elem;
    80001ca0:	00004797          	auipc	a5,0x4
    80001ca4:	4c078793          	addi	a5,a5,1216 # 80006160 <_ZN9Scheduler16readyThreadQueueE>
    80001ca8:	00a7b423          	sd	a0,8(a5)
    80001cac:	00a7b023          	sd	a0,0(a5)
    80001cb0:	fddff06f          	j	80001c8c <_ZN9Scheduler3putEP3TCB+0x44>

0000000080001cb4 <_GLOBAL__sub_I__ZN9Scheduler16readyThreadQueueE>:
    80001cb4:	ff010113          	addi	sp,sp,-16
    80001cb8:	00113423          	sd	ra,8(sp)
    80001cbc:	00813023          	sd	s0,0(sp)
    80001cc0:	01010413          	addi	s0,sp,16
    80001cc4:	000105b7          	lui	a1,0x10
    80001cc8:	fff58593          	addi	a1,a1,-1 # ffff <_entry-0x7fff0001>
    80001ccc:	00100513          	li	a0,1
    80001cd0:	00000097          	auipc	ra,0x0
    80001cd4:	ed0080e7          	jalr	-304(ra) # 80001ba0 <_Z41__static_initialization_and_destruction_0ii>
    80001cd8:	00813083          	ld	ra,8(sp)
    80001cdc:	00013403          	ld	s0,0(sp)
    80001ce0:	01010113          	addi	sp,sp,16
    80001ce4:	00008067          	ret

0000000080001ce8 <_ZN10_SemaphoreC1Ei>:
#include "../h/tcb.hpp"
#include "../h/scheduler.hpp"
#include "../h/MemoryAlloc.hpp"
#include "../h/syscall_cpp.hpp"

_Semaphore::_Semaphore(int init): value(init), closed(false), blockedQueue() {}
    80001ce8:	ff010113          	addi	sp,sp,-16
    80001cec:	00813423          	sd	s0,8(sp)
    80001cf0:	01010413          	addi	s0,sp,16
    80001cf4:	00b52023          	sw	a1,0(a0)
    80001cf8:	00050223          	sb	zero,4(a0)
        Elem *next;
        Elem(T* data,Elem *next):data(data),next(next){};
    };
    Elem *head,*tail;
public:
    List():head(0),tail(0){};
    80001cfc:	00053423          	sd	zero,8(a0)
    80001d00:	00053823          	sd	zero,16(a0)
    80001d04:	00813403          	ld	s0,8(sp)
    80001d08:	01010113          	addi	sp,sp,16
    80001d0c:	00008067          	ret

0000000080001d10 <_ZN10_SemaphoreD1Ev>:


_Semaphore::~_Semaphore() {
    80001d10:	fe010113          	addi	sp,sp,-32
    80001d14:	00113c23          	sd	ra,24(sp)
    80001d18:	00813823          	sd	s0,16(sp)
    80001d1c:	00913423          	sd	s1,8(sp)
    80001d20:	01213023          	sd	s2,0(sp)
    80001d24:	02010413          	addi	s0,sp,32
    80001d28:	00050913          	mv	s2,a0
    80001d2c:	0240006f          	j	80001d50 <_ZN10_SemaphoreD1Ev+0x40>
            Elem *elem=head;
            head=head->next;
            if(!head){
                tail=0;
            }
            T* ret=elem->data;
    80001d30:	00053483          	ld	s1,0(a0)
            delete elem;
    80001d34:	00000097          	auipc	ra,0x0
    80001d38:	66c080e7          	jalr	1644(ra) # 800023a0 <_ZdlPv>
    while (TCB* t = blockedQueue.removeFirst()) {
    80001d3c:	02048c63          	beqz	s1,80001d74 <_ZN10_SemaphoreD1Ev+0x64>
public:
    ~TCB() { delete stack; }

    bool isFinished() const { return finished; }

    void setFinished(bool value) { finished = value; }
    80001d40:	02048823          	sb	zero,48(s1)
        t->setFinished(false);
        Scheduler::put(t);
    80001d44:	00048513          	mv	a0,s1
    80001d48:	00000097          	auipc	ra,0x0
    80001d4c:	f00080e7          	jalr	-256(ra) # 80001c48 <_ZN9Scheduler3putEP3TCB>
        if(!head){
    80001d50:	00893503          	ld	a0,8(s2)
    80001d54:	00050c63          	beqz	a0,80001d6c <_ZN10_SemaphoreD1Ev+0x5c>
            head=head->next;
    80001d58:	00853783          	ld	a5,8(a0)
    80001d5c:	00f93423          	sd	a5,8(s2)
            if(!head){
    80001d60:	fc0798e3          	bnez	a5,80001d30 <_ZN10_SemaphoreD1Ev+0x20>
                tail=0;
    80001d64:	00093823          	sd	zero,16(s2)
    80001d68:	fc9ff06f          	j	80001d30 <_ZN10_SemaphoreD1Ev+0x20>
            return 0;
    80001d6c:	00050493          	mv	s1,a0
    80001d70:	fcdff06f          	j	80001d3c <_ZN10_SemaphoreD1Ev+0x2c>
    }
}
    80001d74:	01813083          	ld	ra,24(sp)
    80001d78:	01013403          	ld	s0,16(sp)
    80001d7c:	00813483          	ld	s1,8(sp)
    80001d80:	00013903          	ld	s2,0(sp)
    80001d84:	02010113          	addi	sp,sp,32
    80001d88:	00008067          	ret

0000000080001d8c <_ZN10_Semaphore5blockEv>:
    if(value <= 0){
        unblock();
    }
}

void _Semaphore::block() {
    80001d8c:	fd010113          	addi	sp,sp,-48
    80001d90:	02113423          	sd	ra,40(sp)
    80001d94:	02813023          	sd	s0,32(sp)
    80001d98:	00913c23          	sd	s1,24(sp)
    80001d9c:	01213823          	sd	s2,16(sp)
    80001da0:	01313423          	sd	s3,8(sp)
    80001da4:	03010413          	addi	s0,sp,48
    if(TCB::running->isFinished()) return;
    80001da8:	00004917          	auipc	s2,0x4
    80001dac:	38893903          	ld	s2,904(s2) # 80006130 <_ZN3TCB7runningE>
    bool isFinished() const { return finished; }
    80001db0:	03094783          	lbu	a5,48(s2)
    80001db4:	02078063          	beqz	a5,80001dd4 <_ZN10_Semaphore5blockEv+0x48>

    blockedQueue.addLast(TCB::running);
    TCB::running->setBlocked(true);
    TCB::dispatch();
}
    80001db8:	02813083          	ld	ra,40(sp)
    80001dbc:	02013403          	ld	s0,32(sp)
    80001dc0:	01813483          	ld	s1,24(sp)
    80001dc4:	01013903          	ld	s2,16(sp)
    80001dc8:	00813983          	ld	s3,8(sp)
    80001dcc:	03010113          	addi	sp,sp,48
    80001dd0:	00008067          	ret
    80001dd4:	00050493          	mv	s1,a0
    blockedQueue.addLast(TCB::running);
    80001dd8:	00850993          	addi	s3,a0,8
        Elem *elem=new Elem(data,0);
    80001ddc:	01000513          	li	a0,16
    80001de0:	00000097          	auipc	ra,0x0
    80001de4:	570080e7          	jalr	1392(ra) # 80002350 <_Znwm>
        Elem(T* data,Elem *next):data(data),next(next){};
    80001de8:	01253023          	sd	s2,0(a0)
    80001dec:	00053423          	sd	zero,8(a0)
        if(tail){
    80001df0:	0089b783          	ld	a5,8(s3)
    80001df4:	02078463          	beqz	a5,80001e1c <_ZN10_Semaphore5blockEv+0x90>
            tail->next=elem;
    80001df8:	00a7b423          	sd	a0,8(a5)
            tail=elem;
    80001dfc:	00a9b423          	sd	a0,8(s3)
        pair=t;
    }

    void sync();

    void setBlocked(bool value) { blocked = value; }
    80001e00:	00004797          	auipc	a5,0x4
    80001e04:	3307b783          	ld	a5,816(a5) # 80006130 <_ZN3TCB7runningE>
    80001e08:	00100713          	li	a4,1
    80001e0c:	02e788a3          	sb	a4,49(a5)
    TCB::dispatch();
    80001e10:	00001097          	auipc	ra,0x1
    80001e14:	9f0080e7          	jalr	-1552(ra) # 80002800 <_ZN3TCB8dispatchEv>
    80001e18:	fa1ff06f          	j	80001db8 <_ZN10_Semaphore5blockEv+0x2c>
            head=tail=elem;
    80001e1c:	00a9b423          	sd	a0,8(s3)
    80001e20:	00a4b423          	sd	a0,8(s1)
    80001e24:	fddff06f          	j	80001e00 <_ZN10_Semaphore5blockEv+0x74>

0000000080001e28 <_ZN10_Semaphore4waitEv>:
    if(closed)return -1;
    80001e28:	00454783          	lbu	a5,4(a0)
    80001e2c:	04079663          	bnez	a5,80001e78 <_ZN10_Semaphore4waitEv+0x50>
    value--;
    80001e30:	00052783          	lw	a5,0(a0)
    80001e34:	fff7879b          	addiw	a5,a5,-1
    80001e38:	0007871b          	sext.w	a4,a5
    80001e3c:	00f52023          	sw	a5,0(a0)
    if(value < 0){
    80001e40:	00074663          	bltz	a4,80001e4c <_ZN10_Semaphore4waitEv+0x24>
   return 0;
    80001e44:	00000513          	li	a0,0
}
    80001e48:	00008067          	ret
int _Semaphore::wait() {
    80001e4c:	ff010113          	addi	sp,sp,-16
    80001e50:	00113423          	sd	ra,8(sp)
    80001e54:	00813023          	sd	s0,0(sp)
    80001e58:	01010413          	addi	s0,sp,16
        block();
    80001e5c:	00000097          	auipc	ra,0x0
    80001e60:	f30080e7          	jalr	-208(ra) # 80001d8c <_ZN10_Semaphore5blockEv>
   return 0;
    80001e64:	00000513          	li	a0,0
}
    80001e68:	00813083          	ld	ra,8(sp)
    80001e6c:	00013403          	ld	s0,0(sp)
    80001e70:	01010113          	addi	sp,sp,16
    80001e74:	00008067          	ret
    if(closed)return -1;
    80001e78:	fff00513          	li	a0,-1
    80001e7c:	00008067          	ret

0000000080001e80 <_ZN10_Semaphore7unblockEv>:

void _Semaphore::unblock() {
    80001e80:	fe010113          	addi	sp,sp,-32
    80001e84:	00113c23          	sd	ra,24(sp)
    80001e88:	00813823          	sd	s0,16(sp)
    80001e8c:	00913423          	sd	s1,8(sp)
    80001e90:	02010413          	addi	s0,sp,32
    80001e94:	00050793          	mv	a5,a0
        if(!head){
    80001e98:	00853503          	ld	a0,8(a0)
    80001e9c:	04050663          	beqz	a0,80001ee8 <_ZN10_Semaphore7unblockEv+0x68>
            head=head->next;
    80001ea0:	00853703          	ld	a4,8(a0)
    80001ea4:	00e7b423          	sd	a4,8(a5)
            if(!head){
    80001ea8:	02070c63          	beqz	a4,80001ee0 <_ZN10_Semaphore7unblockEv+0x60>
            T* ret=elem->data;
    80001eac:	00053483          	ld	s1,0(a0)
            delete elem;
    80001eb0:	00000097          	auipc	ra,0x0
    80001eb4:	4f0080e7          	jalr	1264(ra) # 800023a0 <_ZdlPv>
   TCB* t= blockedQueue.removeFirst();
   if(t){
    80001eb8:	00048a63          	beqz	s1,80001ecc <_ZN10_Semaphore7unblockEv+0x4c>
    80001ebc:	020488a3          	sb	zero,49(s1)
        t->setBlocked(false);
        Scheduler::put(t);
    80001ec0:	00048513          	mv	a0,s1
    80001ec4:	00000097          	auipc	ra,0x0
    80001ec8:	d84080e7          	jalr	-636(ra) # 80001c48 <_ZN9Scheduler3putEP3TCB>
   }
}
    80001ecc:	01813083          	ld	ra,24(sp)
    80001ed0:	01013403          	ld	s0,16(sp)
    80001ed4:	00813483          	ld	s1,8(sp)
    80001ed8:	02010113          	addi	sp,sp,32
    80001edc:	00008067          	ret
                tail=0;
    80001ee0:	0007b823          	sd	zero,16(a5)
    80001ee4:	fc9ff06f          	j	80001eac <_ZN10_Semaphore7unblockEv+0x2c>
            return 0;
    80001ee8:	00050493          	mv	s1,a0
    80001eec:	fcdff06f          	j	80001eb8 <_ZN10_Semaphore7unblockEv+0x38>

0000000080001ef0 <_ZN10_Semaphore6signalEv>:
    if(closed) return;
    80001ef0:	00454783          	lbu	a5,4(a0)
    80001ef4:	00079c63          	bnez	a5,80001f0c <_ZN10_Semaphore6signalEv+0x1c>
    value++;
    80001ef8:	00052783          	lw	a5,0(a0)
    80001efc:	0017879b          	addiw	a5,a5,1
    80001f00:	0007871b          	sext.w	a4,a5
    80001f04:	00f52023          	sw	a5,0(a0)
    if(value <= 0){
    80001f08:	00e05463          	blez	a4,80001f10 <_ZN10_Semaphore6signalEv+0x20>
    80001f0c:	00008067          	ret
void _Semaphore::signal() {
    80001f10:	ff010113          	addi	sp,sp,-16
    80001f14:	00113423          	sd	ra,8(sp)
    80001f18:	00813023          	sd	s0,0(sp)
    80001f1c:	01010413          	addi	s0,sp,16
        unblock();
    80001f20:	00000097          	auipc	ra,0x0
    80001f24:	f60080e7          	jalr	-160(ra) # 80001e80 <_ZN10_Semaphore7unblockEv>
}
    80001f28:	00813083          	ld	ra,8(sp)
    80001f2c:	00013403          	ld	s0,0(sp)
    80001f30:	01010113          	addi	sp,sp,16
    80001f34:	00008067          	ret

0000000080001f38 <_ZN10_Semaphore21createHandleSemaphoreEPPS_j>:
int _Semaphore::createHandleSemaphore(_Semaphore** handle, unsigned init) {
    if (!handle) return -1;
    80001f38:	06050463          	beqz	a0,80001fa0 <_ZN10_Semaphore21createHandleSemaphoreEPPS_j+0x68>
int _Semaphore::createHandleSemaphore(_Semaphore** handle, unsigned init) {
    80001f3c:	fd010113          	addi	sp,sp,-48
    80001f40:	02113423          	sd	ra,40(sp)
    80001f44:	02813023          	sd	s0,32(sp)
    80001f48:	00913c23          	sd	s1,24(sp)
    80001f4c:	01213823          	sd	s2,16(sp)
    80001f50:	01313423          	sd	s3,8(sp)
    80001f54:	03010413          	addi	s0,sp,48
    80001f58:	00050493          	mv	s1,a0
    80001f5c:	00058913          	mv	s2,a1

    *handle = new _Semaphore(init);
    80001f60:	01800513          	li	a0,24
    80001f64:	00000097          	auipc	ra,0x0
    80001f68:	3ec080e7          	jalr	1004(ra) # 80002350 <_Znwm>
    80001f6c:	00050993          	mv	s3,a0
    80001f70:	00090593          	mv	a1,s2
    80001f74:	00000097          	auipc	ra,0x0
    80001f78:	d74080e7          	jalr	-652(ra) # 80001ce8 <_ZN10_SemaphoreC1Ei>
    80001f7c:	0134b023          	sd	s3,0(s1)

    return 0;
    80001f80:	00000513          	li	a0,0
    80001f84:	02813083          	ld	ra,40(sp)
    80001f88:	02013403          	ld	s0,32(sp)
    80001f8c:	01813483          	ld	s1,24(sp)
    80001f90:	01013903          	ld	s2,16(sp)
    80001f94:	00813983          	ld	s3,8(sp)
    80001f98:	03010113          	addi	sp,sp,48
    80001f9c:	00008067          	ret
    if (!handle) return -1;
    80001fa0:	fff00513          	li	a0,-1
    80001fa4:	00008067          	ret

0000000080001fa8 <_Z9mem_allocm>:
#include "../h/syscall_c.hpp"



void *mem_alloc(size_t size) {
    80001fa8:	ff010113          	addi	sp,sp,-16
    80001fac:	00813423          	sd	s0,8(sp)
    80001fb0:	01010413          	addi	s0,sp,16
    if(size==0) return nullptr;
    80001fb4:	02050663          	beqz	a0,80001fe0 <_Z9mem_allocm+0x38>
    size = (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;     
    80001fb8:	03f50513          	addi	a0,a0,63
    80001fbc:	00655513          	srli	a0,a0,0x6
    asm volatile("mv a1, %[blocksize]" : :[blocksize] "r"(size));
    80001fc0:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(MEM_ALLOC));
    80001fc4:	00100793          	li	a5,1
    80001fc8:	00078513          	mv	a0,a5

    asm volatile("ecall");
    80001fcc:	00000073          	ecall

    void *ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80001fd0:	00050513          	mv	a0,a0
    return ret;
}
    80001fd4:	00813403          	ld	s0,8(sp)
    80001fd8:	01010113          	addi	sp,sp,16
    80001fdc:	00008067          	ret
    if(size==0) return nullptr;
    80001fe0:	00000513          	li	a0,0
    80001fe4:	ff1ff06f          	j	80001fd4 <_Z9mem_allocm+0x2c>

0000000080001fe8 <_Z8mem_freePv>:

int mem_free(void *mem) {
    80001fe8:	ff010113          	addi	sp,sp,-16
    80001fec:	00813423          	sd	s0,8(sp)
    80001ff0:	01010413          	addi	s0,sp,16
    if(mem==nullptr) return -1;
    80001ff4:	02050463          	beqz	a0,8000201c <_Z8mem_freePv+0x34>
    asm volatile("mv a1, %[mem]" : :[mem] "r"(mem));
    80001ff8:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(MEM_FREE));
    80001ffc:	00200793          	li	a5,2
    80002000:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80002004:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80002008:	00050513          	mv	a0,a0
    return ret;
    8000200c:	0005051b          	sext.w	a0,a0
}
    80002010:	00813403          	ld	s0,8(sp)
    80002014:	01010113          	addi	sp,sp,16
    80002018:	00008067          	ret
    if(mem==nullptr) return -1;
    8000201c:	fff00513          	li	a0,-1
    80002020:	ff1ff06f          	j	80002010 <_Z8mem_freePv+0x28>

0000000080002024 <_Z18mem_get_free_spacev>:

size_t mem_get_free_space() {
    80002024:	ff010113          	addi	sp,sp,-16
    80002028:	00813423          	sd	s0,8(sp)
    8000202c:	01010413          	addi	s0,sp,16
    asm volatile("mv a0,%0"::"r"(MEM_GET_FREE_SPACE));
    80002030:	00300793          	li	a5,3
    80002034:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80002038:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    8000203c:	00050513          	mv	a0,a0
    return ret;
}
    80002040:	00813403          	ld	s0,8(sp)
    80002044:	01010113          	addi	sp,sp,16
    80002048:	00008067          	ret

000000008000204c <_Z26mem_get_largest_free_blockv>:

size_t mem_get_largest_free_block() {
    8000204c:	ff010113          	addi	sp,sp,-16
    80002050:	00813423          	sd	s0,8(sp)
    80002054:	01010413          	addi	s0,sp,16
    asm volatile("mv a0,%0"::"r"(MEM_GET_LARGEST_FREE_BLOCK));
    80002058:	00400793          	li	a5,4
    8000205c:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80002060:	00000073          	ecall
    size_t ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80002064:	00050513          	mv	a0,a0
    return ret;
}
    80002068:	00813403          	ld	s0,8(sp)
    8000206c:	01010113          	addi	sp,sp,16
    80002070:	00008067          	ret

0000000080002074 <_Z13thread_createPP7_threadPFvPvES2_>:

int thread_create(thread_t *handle, void(*start_routine)(void *), void *arg) {
    80002074:	fd010113          	addi	sp,sp,-48
    80002078:	02113423          	sd	ra,40(sp)
    8000207c:	02813023          	sd	s0,32(sp)
    80002080:	00913c23          	sd	s1,24(sp)
    80002084:	01213823          	sd	s2,16(sp)
    80002088:	01313423          	sd	s3,8(sp)
    8000208c:	03010413          	addi	s0,sp,48
    80002090:	00050913          	mv	s2,a0
    80002094:	00058493          	mv	s1,a1
    80002098:	00060993          	mv	s3,a2
    void *stack_space = nullptr;
    if (start_routine) {
    8000209c:	04058863          	beqz	a1,800020ec <_Z13thread_createPP7_threadPFvPvES2_+0x78>
        stack_space = mem_alloc(DEFAULT_STACK_SIZE);
    800020a0:	00001537          	lui	a0,0x1
    800020a4:	00000097          	auipc	ra,0x0
    800020a8:	f04080e7          	jalr	-252(ra) # 80001fa8 <_Z9mem_allocm>
    }
    asm volatile("mv a4, %[stack]"         : : [stack] "r"(stack_space));
    800020ac:	00050713          	mv	a4,a0
    asm volatile("mv a3, %[arg]"           : : [arg] "r"(arg));
    800020b0:	00098693          	mv	a3,s3
    asm volatile("mv a2, %[start_routine]" : : [start_routine] "r"(start_routine));
    800020b4:	00048613          	mv	a2,s1
    asm volatile("mv a1, %[handle]"        : : [handle] "r"(handle));
    800020b8:	00090593          	mv	a1,s2
    asm volatile("mv a0, %0"               : : "r"(THREAD_CREATE));
    800020bc:	01100793          	li	a5,17
    800020c0:	00078513          	mv	a0,a5

    asm volatile("ecall");
    800020c4:	00000073          	ecall

    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    800020c8:	00050513          	mv	a0,a0
    return ret;
}
    800020cc:	0005051b          	sext.w	a0,a0
    800020d0:	02813083          	ld	ra,40(sp)
    800020d4:	02013403          	ld	s0,32(sp)
    800020d8:	01813483          	ld	s1,24(sp)
    800020dc:	01013903          	ld	s2,16(sp)
    800020e0:	00813983          	ld	s3,8(sp)
    800020e4:	03010113          	addi	sp,sp,48
    800020e8:	00008067          	ret
    void *stack_space = nullptr;
    800020ec:	00000513          	li	a0,0
    800020f0:	fbdff06f          	j	800020ac <_Z13thread_createPP7_threadPFvPvES2_+0x38>

00000000800020f4 <_Z11thread_exitv>:

int thread_exit() {
    800020f4:	ff010113          	addi	sp,sp,-16
    800020f8:	00813423          	sd	s0,8(sp)
    800020fc:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(THREAD_EXIT));
    80002100:	01200793          	li	a5,18
    80002104:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80002108:	00000073          	ecall

    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    8000210c:	00050513          	mv	a0,a0
    return ret;
}
    80002110:	0005051b          	sext.w	a0,a0
    80002114:	00813403          	ld	s0,8(sp)
    80002118:	01010113          	addi	sp,sp,16
    8000211c:	00008067          	ret

0000000080002120 <_Z15thread_dispatchv>:

void thread_dispatch() {
    80002120:	ff010113          	addi	sp,sp,-16
    80002124:	00813423          	sd	s0,8(sp)
    80002128:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(THREAD_DISPATCH));
    8000212c:	01300793          	li	a5,19
    80002130:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80002134:	00000073          	ecall
}
    80002138:	00813403          	ld	s0,8(sp)
    8000213c:	01010113          	addi	sp,sp,16
    80002140:	00008067          	ret

0000000080002144 <_Z8sem_openPP4_semj>:

int sem_open(sem_t *handle, unsigned init) {
    80002144:	ff010113          	addi	sp,sp,-16
    80002148:	00813423          	sd	s0,8(sp)
    8000214c:	01010413          	addi	s0,sp,16
    asm volatile("mv a2, %[init]"::[init] "r"(init));
    80002150:	00058613          	mv	a2,a1
    asm volatile("mv a1, %[handle]"::[handle] "r"(handle));
    80002154:	00050593          	mv	a1,a0
    asm volatile("mv a0, %0"::"r"(SEM_OPEN));
    80002158:	02100793          	li	a5,33
    8000215c:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80002160:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80002164:	00050513          	mv	a0,a0
    return ret;
}
    80002168:	0005051b          	sext.w	a0,a0
    8000216c:	00813403          	ld	s0,8(sp)
    80002170:	01010113          	addi	sp,sp,16
    80002174:	00008067          	ret

0000000080002178 <_Z9sem_closeP4_sem>:

int sem_close(sem_t handle) {
    80002178:	ff010113          	addi	sp,sp,-16
    8000217c:	00813423          	sd	s0,8(sp)
    80002180:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    80002184:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_CLOSE));
    80002188:	02200793          	li	a5,34
    8000218c:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80002190:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    80002194:	00050513          	mv	a0,a0
    return ret;
}
    80002198:	0005051b          	sext.w	a0,a0
    8000219c:	00813403          	ld	s0,8(sp)
    800021a0:	01010113          	addi	sp,sp,16
    800021a4:	00008067          	ret

00000000800021a8 <_Z8sem_waitP4_sem>:

int sem_wait(sem_t handle) {
    800021a8:	ff010113          	addi	sp,sp,-16
    800021ac:	00813423          	sd	s0,8(sp)
    800021b0:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    800021b4:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_WAIT));
    800021b8:	02300793          	li	a5,35
    800021bc:	00078513          	mv	a0,a5
    asm volatile("ecall");
    800021c0:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    800021c4:	00050513          	mv	a0,a0
    return ret;
}
    800021c8:	0005051b          	sext.w	a0,a0
    800021cc:	00813403          	ld	s0,8(sp)
    800021d0:	01010113          	addi	sp,sp,16
    800021d4:	00008067          	ret

00000000800021d8 <_Z10sem_signalP4_sem>:

int sem_signal(sem_t handle) {
    800021d8:	ff010113          	addi	sp,sp,-16
    800021dc:	00813423          	sd	s0,8(sp)
    800021e0:	01010413          	addi	s0,sp,16
    asm volatile("mv a1,%[handle]"::[handle]"r"(handle));
    800021e4:	00050593          	mv	a1,a0
    asm volatile("mv a0,%0"::"r"(SEM_SIGNAL));
    800021e8:	02400793          	li	a5,36
    800021ec:	00078513          	mv	a0,a5
    asm volatile("ecall");
    800021f0:	00000073          	ecall
    int ret;
    asm volatile("mv %[ret], a0" : [ret] "=r"(ret));
    800021f4:	00050513          	mv	a0,a0
    return ret;
}
    800021f8:	0005051b          	sext.w	a0,a0
    800021fc:	00813403          	ld	s0,8(sp)
    80002200:	01010113          	addi	sp,sp,16
    80002204:	00008067          	ret

0000000080002208 <_Z10time_sleepm>:

int time_sleep(time_t ms) {
    80002208:	ff010113          	addi	sp,sp,-16
    8000220c:	00813423          	sd	s0,8(sp)
    80002210:	01010413          	addi	s0,sp,16
    return 0;
}
    80002214:	00000513          	li	a0,0
    80002218:	00813403          	ld	s0,8(sp)
    8000221c:	01010113          	addi	sp,sp,16
    80002220:	00008067          	ret

0000000080002224 <_Z4getcv>:

char getc() {
    80002224:	ff010113          	addi	sp,sp,-16
    80002228:	00813423          	sd	s0,8(sp)
    8000222c:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(GETC));
    80002230:	04100793          	li	a5,65
    80002234:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80002238:	00000073          	ecall
    char c;
    asm volatile("mv %[c], a0" : [c] "=r"(c));
    8000223c:	00050513          	mv	a0,a0
    return c;
}
    80002240:	0ff57513          	andi	a0,a0,255
    80002244:	00813403          	ld	s0,8(sp)
    80002248:	01010113          	addi	sp,sp,16
    8000224c:	00008067          	ret

0000000080002250 <_Z4putcc>:

void putc(char c) {
    80002250:	ff010113          	addi	sp,sp,-16
    80002254:	00813423          	sd	s0,8(sp)
    80002258:	01010413          	addi	s0,sp,16
    asm volatile("mv a1, %[ch]" : : [ch] "r"(c));
    8000225c:	00050593          	mv	a1,a0
    asm volatile("mv a0, %0" :: "r"(PUTC));
    80002260:	04200793          	li	a5,66
    80002264:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80002268:	00000073          	ecall
}
    8000226c:	00813403          	ld	s0,8(sp)
    80002270:	01010113          	addi	sp,sp,16
    80002274:	00008067          	ret

0000000080002278 <_Z4pairP7_threadS0_>:

void pair(thread_t t1,thread_t t2){
    80002278:	ff010113          	addi	sp,sp,-16
    8000227c:	00813423          	sd	s0,8(sp)
    80002280:	01010413          	addi	s0,sp,16
    asm volatile("mv a2,%[t2]"::[t2]"r"(t2));
    80002284:	00058613          	mv	a2,a1
    asm volatile("mv a1,%[t1]"::[t1]"r"(t1));
    80002288:	00050593          	mv	a1,a0
    asm volatile("mv a0, %0" :: "r"(THREAD_PAIR));
    8000228c:	01400793          	li	a5,20
    80002290:	00078513          	mv	a0,a5
    asm volatile("ecall");
    80002294:	00000073          	ecall
}
    80002298:	00813403          	ld	s0,8(sp)
    8000229c:	01010113          	addi	sp,sp,16
    800022a0:	00008067          	ret

00000000800022a4 <_Z4syncv>:

void sync(){
    800022a4:	ff010113          	addi	sp,sp,-16
    800022a8:	00813423          	sd	s0,8(sp)
    800022ac:	01010413          	addi	s0,sp,16
    asm volatile("mv a0, %0" :: "r"(THREAD_SYNC));
    800022b0:	01500793          	li	a5,21
    800022b4:	00078513          	mv	a0,a5
    asm volatile("ecall");
    800022b8:	00000073          	ecall
}
    800022bc:	00813403          	ld	s0,8(sp)
    800022c0:	01010113          	addi	sp,sp,16
    800022c4:	00008067          	ret

00000000800022c8 <_ZN6ThreadD1Ev>:

Thread::Thread(void (*body)(void*), void* arg): handle(nullptr), body(body), arg(arg) {}

Thread::Thread(): handle(nullptr), body(wrapper), arg(this) {}

Thread::~Thread() {}
    800022c8:	ff010113          	addi	sp,sp,-16
    800022cc:	00813423          	sd	s0,8(sp)
    800022d0:	01010413          	addi	s0,sp,16
    800022d4:	00003797          	auipc	a5,0x3
    800022d8:	f7478793          	addi	a5,a5,-140 # 80005248 <_ZTV6Thread+0x10>
    800022dc:	00f53023          	sd	a5,0(a0) # 1000 <_entry-0x7ffff000>
    800022e0:	00813403          	ld	s0,8(sp)
    800022e4:	01010113          	addi	sp,sp,16
    800022e8:	00008067          	ret

00000000800022ec <_ZN6Thread7wrapperEPv>:

int Thread::start(){
    return thread_create(&handle, body, arg);
}

void Thread::wrapper(void* arg){
    800022ec:	ff010113          	addi	sp,sp,-16
    800022f0:	00113423          	sd	ra,8(sp)
    800022f4:	00813023          	sd	s0,0(sp)
    800022f8:	01010413          	addi	s0,sp,16
    Thread* thread = (Thread*)arg;
    thread->run();
    800022fc:	00053783          	ld	a5,0(a0)
    80002300:	0007b783          	ld	a5,0(a5)
    80002304:	000780e7          	jalr	a5
}
    80002308:	00813083          	ld	ra,8(sp)
    8000230c:	00013403          	ld	s0,0(sp)
    80002310:	01010113          	addi	sp,sp,16
    80002314:	00008067          	ret

0000000080002318 <_ZN9SemaphoreD1Ev>:

Semaphore::Semaphore(int value){
    sem_open(&handle, value);
}

Semaphore::~Semaphore(){
    80002318:	ff010113          	addi	sp,sp,-16
    8000231c:	00113423          	sd	ra,8(sp)
    80002320:	00813023          	sd	s0,0(sp)
    80002324:	01010413          	addi	s0,sp,16
    80002328:	00003797          	auipc	a5,0x3
    8000232c:	f4878793          	addi	a5,a5,-184 # 80005270 <_ZTV9Semaphore+0x10>
    80002330:	00f53023          	sd	a5,0(a0)
    sem_close(handle);
    80002334:	00853503          	ld	a0,8(a0)
    80002338:	00000097          	auipc	ra,0x0
    8000233c:	e40080e7          	jalr	-448(ra) # 80002178 <_Z9sem_closeP4_sem>
}
    80002340:	00813083          	ld	ra,8(sp)
    80002344:	00013403          	ld	s0,0(sp)
    80002348:	01010113          	addi	sp,sp,16
    8000234c:	00008067          	ret

0000000080002350 <_Znwm>:
{
    80002350:	ff010113          	addi	sp,sp,-16
    80002354:	00113423          	sd	ra,8(sp)
    80002358:	00813023          	sd	s0,0(sp)
    8000235c:	01010413          	addi	s0,sp,16
    return mem_alloc(size);
    80002360:	00000097          	auipc	ra,0x0
    80002364:	c48080e7          	jalr	-952(ra) # 80001fa8 <_Z9mem_allocm>
}
    80002368:	00813083          	ld	ra,8(sp)
    8000236c:	00013403          	ld	s0,0(sp)
    80002370:	01010113          	addi	sp,sp,16
    80002374:	00008067          	ret

0000000080002378 <_Znam>:
{
    80002378:	ff010113          	addi	sp,sp,-16
    8000237c:	00113423          	sd	ra,8(sp)
    80002380:	00813023          	sd	s0,0(sp)
    80002384:	01010413          	addi	s0,sp,16
    return mem_alloc(size);
    80002388:	00000097          	auipc	ra,0x0
    8000238c:	c20080e7          	jalr	-992(ra) # 80001fa8 <_Z9mem_allocm>
}
    80002390:	00813083          	ld	ra,8(sp)
    80002394:	00013403          	ld	s0,0(sp)
    80002398:	01010113          	addi	sp,sp,16
    8000239c:	00008067          	ret

00000000800023a0 <_ZdlPv>:
{
    800023a0:	ff010113          	addi	sp,sp,-16
    800023a4:	00113423          	sd	ra,8(sp)
    800023a8:	00813023          	sd	s0,0(sp)
    800023ac:	01010413          	addi	s0,sp,16
    mem_free(ptr);
    800023b0:	00000097          	auipc	ra,0x0
    800023b4:	c38080e7          	jalr	-968(ra) # 80001fe8 <_Z8mem_freePv>
}
    800023b8:	00813083          	ld	ra,8(sp)
    800023bc:	00013403          	ld	s0,0(sp)
    800023c0:	01010113          	addi	sp,sp,16
    800023c4:	00008067          	ret

00000000800023c8 <_ZN6ThreadD0Ev>:
Thread::~Thread() {}
    800023c8:	fe010113          	addi	sp,sp,-32
    800023cc:	00113c23          	sd	ra,24(sp)
    800023d0:	00813823          	sd	s0,16(sp)
    800023d4:	00913423          	sd	s1,8(sp)
    800023d8:	02010413          	addi	s0,sp,32
    800023dc:	00050493          	mv	s1,a0
    800023e0:	00000097          	auipc	ra,0x0
    800023e4:	ee8080e7          	jalr	-280(ra) # 800022c8 <_ZN6ThreadD1Ev>
    800023e8:	00048513          	mv	a0,s1
    800023ec:	00000097          	auipc	ra,0x0
    800023f0:	fb4080e7          	jalr	-76(ra) # 800023a0 <_ZdlPv>
    800023f4:	01813083          	ld	ra,24(sp)
    800023f8:	01013403          	ld	s0,16(sp)
    800023fc:	00813483          	ld	s1,8(sp)
    80002400:	02010113          	addi	sp,sp,32
    80002404:	00008067          	ret

0000000080002408 <_ZN9SemaphoreD0Ev>:
Semaphore::~Semaphore(){
    80002408:	fe010113          	addi	sp,sp,-32
    8000240c:	00113c23          	sd	ra,24(sp)
    80002410:	00813823          	sd	s0,16(sp)
    80002414:	00913423          	sd	s1,8(sp)
    80002418:	02010413          	addi	s0,sp,32
    8000241c:	00050493          	mv	s1,a0
}
    80002420:	00000097          	auipc	ra,0x0
    80002424:	ef8080e7          	jalr	-264(ra) # 80002318 <_ZN9SemaphoreD1Ev>
    80002428:	00048513          	mv	a0,s1
    8000242c:	00000097          	auipc	ra,0x0
    80002430:	f74080e7          	jalr	-140(ra) # 800023a0 <_ZdlPv>
    80002434:	01813083          	ld	ra,24(sp)
    80002438:	01013403          	ld	s0,16(sp)
    8000243c:	00813483          	ld	s1,8(sp)
    80002440:	02010113          	addi	sp,sp,32
    80002444:	00008067          	ret

0000000080002448 <_ZdaPv>:
void operator delete[](void* ptr){
    80002448:	ff010113          	addi	sp,sp,-16
    8000244c:	00113423          	sd	ra,8(sp)
    80002450:	00813023          	sd	s0,0(sp)
    80002454:	01010413          	addi	s0,sp,16
    mem_free(ptr);
    80002458:	00000097          	auipc	ra,0x0
    8000245c:	b90080e7          	jalr	-1136(ra) # 80001fe8 <_Z8mem_freePv>
}
    80002460:	00813083          	ld	ra,8(sp)
    80002464:	00013403          	ld	s0,0(sp)
    80002468:	01010113          	addi	sp,sp,16
    8000246c:	00008067          	ret

0000000080002470 <_ZN6ThreadC1EPFvPvES0_>:
Thread::Thread(void (*body)(void*), void* arg): handle(nullptr), body(body), arg(arg) {}
    80002470:	ff010113          	addi	sp,sp,-16
    80002474:	00813423          	sd	s0,8(sp)
    80002478:	01010413          	addi	s0,sp,16
    8000247c:	00003797          	auipc	a5,0x3
    80002480:	dcc78793          	addi	a5,a5,-564 # 80005248 <_ZTV6Thread+0x10>
    80002484:	00f53023          	sd	a5,0(a0)
    80002488:	00053423          	sd	zero,8(a0)
    8000248c:	00b53823          	sd	a1,16(a0)
    80002490:	00c53c23          	sd	a2,24(a0)
    80002494:	00813403          	ld	s0,8(sp)
    80002498:	01010113          	addi	sp,sp,16
    8000249c:	00008067          	ret

00000000800024a0 <_ZN6ThreadC1Ev>:
Thread::Thread(): handle(nullptr), body(wrapper), arg(this) {}
    800024a0:	ff010113          	addi	sp,sp,-16
    800024a4:	00813423          	sd	s0,8(sp)
    800024a8:	01010413          	addi	s0,sp,16
    800024ac:	00003797          	auipc	a5,0x3
    800024b0:	d9c78793          	addi	a5,a5,-612 # 80005248 <_ZTV6Thread+0x10>
    800024b4:	00f53023          	sd	a5,0(a0)
    800024b8:	00053423          	sd	zero,8(a0)
    800024bc:	00000797          	auipc	a5,0x0
    800024c0:	e3078793          	addi	a5,a5,-464 # 800022ec <_ZN6Thread7wrapperEPv>
    800024c4:	00f53823          	sd	a5,16(a0)
    800024c8:	00a53c23          	sd	a0,24(a0)
    800024cc:	00813403          	ld	s0,8(sp)
    800024d0:	01010113          	addi	sp,sp,16
    800024d4:	00008067          	ret

00000000800024d8 <_ZN6Thread5startEv>:
int Thread::start(){
    800024d8:	ff010113          	addi	sp,sp,-16
    800024dc:	00113423          	sd	ra,8(sp)
    800024e0:	00813023          	sd	s0,0(sp)
    800024e4:	01010413          	addi	s0,sp,16
    return thread_create(&handle, body, arg);
    800024e8:	01853603          	ld	a2,24(a0)
    800024ec:	01053583          	ld	a1,16(a0)
    800024f0:	00850513          	addi	a0,a0,8
    800024f4:	00000097          	auipc	ra,0x0
    800024f8:	b80080e7          	jalr	-1152(ra) # 80002074 <_Z13thread_createPP7_threadPFvPvES2_>
}
    800024fc:	00813083          	ld	ra,8(sp)
    80002500:	00013403          	ld	s0,0(sp)
    80002504:	01010113          	addi	sp,sp,16
    80002508:	00008067          	ret

000000008000250c <_ZN6Thread8dispatchEv>:
void Thread::dispatch(){
    8000250c:	ff010113          	addi	sp,sp,-16
    80002510:	00113423          	sd	ra,8(sp)
    80002514:	00813023          	sd	s0,0(sp)
    80002518:	01010413          	addi	s0,sp,16
    thread_dispatch();
    8000251c:	00000097          	auipc	ra,0x0
    80002520:	c04080e7          	jalr	-1020(ra) # 80002120 <_Z15thread_dispatchv>
}
    80002524:	00813083          	ld	ra,8(sp)
    80002528:	00013403          	ld	s0,0(sp)
    8000252c:	01010113          	addi	sp,sp,16
    80002530:	00008067          	ret

0000000080002534 <_ZN6Thread5sleepEm>:
int Thread::sleep(time_t time){
    80002534:	ff010113          	addi	sp,sp,-16
    80002538:	00813423          	sd	s0,8(sp)
    8000253c:	01010413          	addi	s0,sp,16
}
    80002540:	00000513          	li	a0,0
    80002544:	00813403          	ld	s0,8(sp)
    80002548:	01010113          	addi	sp,sp,16
    8000254c:	00008067          	ret

0000000080002550 <_ZN9SemaphoreC1Ei>:
Semaphore::Semaphore(int value){
    80002550:	ff010113          	addi	sp,sp,-16
    80002554:	00113423          	sd	ra,8(sp)
    80002558:	00813023          	sd	s0,0(sp)
    8000255c:	01010413          	addi	s0,sp,16
    80002560:	00003797          	auipc	a5,0x3
    80002564:	d1078793          	addi	a5,a5,-752 # 80005270 <_ZTV9Semaphore+0x10>
    80002568:	00f53023          	sd	a5,0(a0)
    sem_open(&handle, value);
    8000256c:	00850513          	addi	a0,a0,8
    80002570:	00000097          	auipc	ra,0x0
    80002574:	bd4080e7          	jalr	-1068(ra) # 80002144 <_Z8sem_openPP4_semj>
}
    80002578:	00813083          	ld	ra,8(sp)
    8000257c:	00013403          	ld	s0,0(sp)
    80002580:	01010113          	addi	sp,sp,16
    80002584:	00008067          	ret

0000000080002588 <_ZN9Semaphore4waitEv>:

int Semaphore::wait(){
    80002588:	ff010113          	addi	sp,sp,-16
    8000258c:	00113423          	sd	ra,8(sp)
    80002590:	00813023          	sd	s0,0(sp)
    80002594:	01010413          	addi	s0,sp,16
    return sem_wait(handle);
    80002598:	00853503          	ld	a0,8(a0)
    8000259c:	00000097          	auipc	ra,0x0
    800025a0:	c0c080e7          	jalr	-1012(ra) # 800021a8 <_Z8sem_waitP4_sem>
}
    800025a4:	00813083          	ld	ra,8(sp)
    800025a8:	00013403          	ld	s0,0(sp)
    800025ac:	01010113          	addi	sp,sp,16
    800025b0:	00008067          	ret

00000000800025b4 <_ZN9Semaphore6signalEv>:

int Semaphore::signal(){
    800025b4:	ff010113          	addi	sp,sp,-16
    800025b8:	00113423          	sd	ra,8(sp)
    800025bc:	00813023          	sd	s0,0(sp)
    800025c0:	01010413          	addi	s0,sp,16
    return sem_signal(handle);
    800025c4:	00853503          	ld	a0,8(a0)
    800025c8:	00000097          	auipc	ra,0x0
    800025cc:	c10080e7          	jalr	-1008(ra) # 800021d8 <_Z10sem_signalP4_sem>
}
    800025d0:	00813083          	ld	ra,8(sp)
    800025d4:	00013403          	ld	s0,0(sp)
    800025d8:	01010113          	addi	sp,sp,16
    800025dc:	00008067          	ret

00000000800025e0 <_ZN7Console4getcEv>:

char Console::getc() {
    800025e0:	ff010113          	addi	sp,sp,-16
    800025e4:	00113423          	sd	ra,8(sp)
    800025e8:	00813023          	sd	s0,0(sp)
    800025ec:	01010413          	addi	s0,sp,16
    return ::getc();  
    800025f0:	00000097          	auipc	ra,0x0
    800025f4:	c34080e7          	jalr	-972(ra) # 80002224 <_Z4getcv>
}
    800025f8:	00813083          	ld	ra,8(sp)
    800025fc:	00013403          	ld	s0,0(sp)
    80002600:	01010113          	addi	sp,sp,16
    80002604:	00008067          	ret

0000000080002608 <_ZN7Console4putcEc>:

void Console::putc(char c) {
    80002608:	ff010113          	addi	sp,sp,-16
    8000260c:	00113423          	sd	ra,8(sp)
    80002610:	00813023          	sd	s0,0(sp)
    80002614:	01010413          	addi	s0,sp,16
    ::putc(c);        
    80002618:	00000097          	auipc	ra,0x0
    8000261c:	c38080e7          	jalr	-968(ra) # 80002250 <_Z4putcc>
}
    80002620:	00813083          	ld	ra,8(sp)
    80002624:	00013403          	ld	s0,0(sp)
    80002628:	01010113          	addi	sp,sp,16
    8000262c:	00008067          	ret

0000000080002630 <_ZN6Thread4pairEPS_S0_>:
void Thread::pair(Thread *t1,Thread *t2){
    80002630:	ff010113          	addi	sp,sp,-16
    80002634:	00113423          	sd	ra,8(sp)
    80002638:	00813023          	sd	s0,0(sp)
    8000263c:	01010413          	addi	s0,sp,16
    ::pair(t1->handle,t2->handle);
    80002640:	0085b583          	ld	a1,8(a1)
    80002644:	00853503          	ld	a0,8(a0)
    80002648:	00000097          	auipc	ra,0x0
    8000264c:	c30080e7          	jalr	-976(ra) # 80002278 <_Z4pairP7_threadS0_>
}
    80002650:	00813083          	ld	ra,8(sp)
    80002654:	00013403          	ld	s0,0(sp)
    80002658:	01010113          	addi	sp,sp,16
    8000265c:	00008067          	ret

0000000080002660 <_ZN6Thread4syncEv>:
void Thread::sync(){
    80002660:	ff010113          	addi	sp,sp,-16
    80002664:	00113423          	sd	ra,8(sp)
    80002668:	00813023          	sd	s0,0(sp)
    8000266c:	01010413          	addi	s0,sp,16
    ::sync();
    80002670:	00000097          	auipc	ra,0x0
    80002674:	c34080e7          	jalr	-972(ra) # 800022a4 <_Z4syncv>
    80002678:	00813083          	ld	ra,8(sp)
    8000267c:	00013403          	ld	s0,0(sp)
    80002680:	01010113          	addi	sp,sp,16
    80002684:	00008067          	ret

0000000080002688 <_ZN6Thread3runEv>:
        thread_t handle;
        void (*body)(void*);
        void* arg;
    protected:
        Thread();
        virtual void run(){};
    80002688:	ff010113          	addi	sp,sp,-16
    8000268c:	00813423          	sd	s0,8(sp)
    80002690:	01010413          	addi	s0,sp,16
    80002694:	00813403          	ld	s0,8(sp)
    80002698:	01010113          	addi	sp,sp,16
    8000269c:	00008067          	ret

00000000800026a0 <_ZN3TCB13threadWrapperEv>:

    TCB::contextSwitch(&old->context, &running->context);
}

void TCB::threadWrapper()
{
    800026a0:	ff010113          	addi	sp,sp,-16
    800026a4:	00113423          	sd	ra,8(sp)
    800026a8:	00813023          	sd	s0,0(sp)
    800026ac:	01010413          	addi	s0,sp,16
    Riscv::popSppSpie();
    800026b0:	fffff097          	auipc	ra,0xfffff
    800026b4:	184080e7          	jalr	388(ra) # 80001834 <_ZN5Riscv10popSppSpieEv>
    running->body(running->arg);
    800026b8:	00004797          	auipc	a5,0x4
    800026bc:	a787b783          	ld	a5,-1416(a5) # 80006130 <_ZN3TCB7runningE>
    800026c0:	0007b703          	ld	a4,0(a5)
    800026c4:	0087b503          	ld	a0,8(a5)
    800026c8:	000700e7          	jalr	a4
    thread_exit();
    800026cc:	00000097          	auipc	ra,0x0
    800026d0:	a28080e7          	jalr	-1496(ra) # 800020f4 <_Z11thread_exitv>
}
    800026d4:	00813083          	ld	ra,8(sp)
    800026d8:	00013403          	ld	s0,0(sp)
    800026dc:	01010113          	addi	sp,sp,16
    800026e0:	00008067          	ret

00000000800026e4 <_ZN3TCBC1EPFvPvES0_Pm>:
            synced(false)
    800026e4:	00b53023          	sd	a1,0(a0)
    800026e8:	00c53423          	sd	a2,8(a0)
            stack(body != nullptr ? stack : nullptr),
    800026ec:	06058663          	beqz	a1,80002758 <_ZN3TCBC1EPFvPvES0_Pm+0x74>
    800026f0:	00068793          	mv	a5,a3
            synced(false)
    800026f4:	00f53823          	sd	a5,16(a0)
    800026f8:	00000797          	auipc	a5,0x0
    800026fc:	fa878793          	addi	a5,a5,-88 # 800026a0 <_ZN3TCB13threadWrapperEv>
    80002700:	00f53c23          	sd	a5,24(a0)
                stack != nullptr ? (uint64)((char*)stack + DEFAULT_STACK_SIZE) : 0
    80002704:	04068e63          	beqz	a3,80002760 <_ZN3TCBC1EPFvPvES0_Pm+0x7c>
    80002708:	000017b7          	lui	a5,0x1
    8000270c:	00f686b3          	add	a3,a3,a5
            synced(false)
    80002710:	02d53023          	sd	a3,32(a0)
    80002714:	00200793          	li	a5,2
    80002718:	02f53423          	sd	a5,40(a0)
    8000271c:	02050823          	sb	zero,48(a0)
    80002720:	020508a3          	sb	zero,49(a0)
    80002724:	02053c23          	sd	zero,56(a0)
    80002728:	04050023          	sb	zero,64(a0)
        if (body != nullptr) { Scheduler::put(this); }
    8000272c:	02058e63          	beqz	a1,80002768 <_ZN3TCBC1EPFvPvES0_Pm+0x84>
TCB::TCB(Body body, void* arg, uint64 *stack) :
    80002730:	ff010113          	addi	sp,sp,-16
    80002734:	00113423          	sd	ra,8(sp)
    80002738:	00813023          	sd	s0,0(sp)
    8000273c:	01010413          	addi	s0,sp,16
        if (body != nullptr) { Scheduler::put(this); }
    80002740:	fffff097          	auipc	ra,0xfffff
    80002744:	508080e7          	jalr	1288(ra) # 80001c48 <_ZN9Scheduler3putEP3TCB>
    }
    80002748:	00813083          	ld	ra,8(sp)
    8000274c:	00013403          	ld	s0,0(sp)
    80002750:	01010113          	addi	sp,sp,16
    80002754:	00008067          	ret
            stack(body != nullptr ? stack : nullptr),
    80002758:	00000793          	li	a5,0
    8000275c:	f99ff06f          	j	800026f4 <_ZN3TCBC1EPFvPvES0_Pm+0x10>
                stack != nullptr ? (uint64)((char*)stack + DEFAULT_STACK_SIZE) : 0
    80002760:	00000693          	li	a3,0
    80002764:	fadff06f          	j	80002710 <_ZN3TCBC1EPFvPvES0_Pm+0x2c>
    80002768:	00008067          	ret

000000008000276c <_ZN3TCB12createThreadEPFvPvES0_Pm>:
{
    8000276c:	fd010113          	addi	sp,sp,-48
    80002770:	02113423          	sd	ra,40(sp)
    80002774:	02813023          	sd	s0,32(sp)
    80002778:	00913c23          	sd	s1,24(sp)
    8000277c:	01213823          	sd	s2,16(sp)
    80002780:	01313423          	sd	s3,8(sp)
    80002784:	01413023          	sd	s4,0(sp)
    80002788:	03010413          	addi	s0,sp,48
    8000278c:	00050913          	mv	s2,a0
    80002790:	00058993          	mv	s3,a1
    80002794:	00060a13          	mv	s4,a2
    return new TCB(body, arg, stack);
    80002798:	04800513          	li	a0,72
    8000279c:	00000097          	auipc	ra,0x0
    800027a0:	bb4080e7          	jalr	-1100(ra) # 80002350 <_Znwm>
    800027a4:	00050493          	mv	s1,a0
    800027a8:	000a0693          	mv	a3,s4
    800027ac:	00098613          	mv	a2,s3
    800027b0:	00090593          	mv	a1,s2
    800027b4:	00000097          	auipc	ra,0x0
    800027b8:	f30080e7          	jalr	-208(ra) # 800026e4 <_ZN3TCBC1EPFvPvES0_Pm>
    800027bc:	0200006f          	j	800027dc <_ZN3TCB12createThreadEPFvPvES0_Pm+0x70>
    800027c0:	00050913          	mv	s2,a0
    800027c4:	00048513          	mv	a0,s1
    800027c8:	00000097          	auipc	ra,0x0
    800027cc:	bd8080e7          	jalr	-1064(ra) # 800023a0 <_ZdlPv>
    800027d0:	00090513          	mv	a0,s2
    800027d4:	00005097          	auipc	ra,0x5
    800027d8:	a64080e7          	jalr	-1436(ra) # 80007238 <_Unwind_Resume>
}
    800027dc:	00048513          	mv	a0,s1
    800027e0:	02813083          	ld	ra,40(sp)
    800027e4:	02013403          	ld	s0,32(sp)
    800027e8:	01813483          	ld	s1,24(sp)
    800027ec:	01013903          	ld	s2,16(sp)
    800027f0:	00813983          	ld	s3,8(sp)
    800027f4:	00013a03          	ld	s4,0(sp)
    800027f8:	03010113          	addi	sp,sp,48
    800027fc:	00008067          	ret

0000000080002800 <_ZN3TCB8dispatchEv>:
{
    80002800:	fe010113          	addi	sp,sp,-32
    80002804:	00113c23          	sd	ra,24(sp)
    80002808:	00813823          	sd	s0,16(sp)
    8000280c:	00913423          	sd	s1,8(sp)
    80002810:	02010413          	addi	s0,sp,32
    TCB *old = running;
    80002814:	00004497          	auipc	s1,0x4
    80002818:	91c4b483          	ld	s1,-1764(s1) # 80006130 <_ZN3TCB7runningE>
    bool isFinished() const { return finished; }
    8000281c:	0304c783          	lbu	a5,48(s1)
    if (!old->isFinished() && !old->isBlocked()) { Scheduler::put(old); }
    80002820:	00079663          	bnez	a5,8000282c <_ZN3TCB8dispatchEv+0x2c>
    bool isBlocked() const { return blocked; }
    80002824:	0314c783          	lbu	a5,49(s1)
    80002828:	02078c63          	beqz	a5,80002860 <_ZN3TCB8dispatchEv+0x60>
    running = Scheduler::get();
    8000282c:	fffff097          	auipc	ra,0xfffff
    80002830:	3b4080e7          	jalr	948(ra) # 80001be0 <_ZN9Scheduler3getEv>
    80002834:	00004797          	auipc	a5,0x4
    80002838:	8ea7be23          	sd	a0,-1796(a5) # 80006130 <_ZN3TCB7runningE>
    TCB::contextSwitch(&old->context, &running->context);
    8000283c:	01850593          	addi	a1,a0,24
    80002840:	01848513          	addi	a0,s1,24
    80002844:	ffffe097          	auipc	ra,0xffffe
    80002848:	7bc080e7          	jalr	1980(ra) # 80001000 <_ZN3TCB13contextSwitchEPNS_7ContextES1_>
}
    8000284c:	01813083          	ld	ra,24(sp)
    80002850:	01013403          	ld	s0,16(sp)
    80002854:	00813483          	ld	s1,8(sp)
    80002858:	02010113          	addi	sp,sp,32
    8000285c:	00008067          	ret
    if (!old->isFinished() && !old->isBlocked()) { Scheduler::put(old); }
    80002860:	00048513          	mv	a0,s1
    80002864:	fffff097          	auipc	ra,0xfffff
    80002868:	3e4080e7          	jalr	996(ra) # 80001c48 <_ZN9Scheduler3putEP3TCB>
    8000286c:	fc1ff06f          	j	8000282c <_ZN3TCB8dispatchEv+0x2c>

0000000080002870 <_ZN3TCB4exitEv>:

void TCB::exit()
{
    80002870:	ff010113          	addi	sp,sp,-16
    80002874:	00113423          	sd	ra,8(sp)
    80002878:	00813023          	sd	s0,0(sp)
    8000287c:	01010413          	addi	s0,sp,16
    if(running->body)
    80002880:	00004797          	auipc	a5,0x4
    80002884:	8b07b783          	ld	a5,-1872(a5) # 80006130 <_ZN3TCB7runningE>
    80002888:	0007b703          	ld	a4,0(a5)
    8000288c:	00070663          	beqz	a4,80002898 <_ZN3TCB4exitEv+0x28>
    void setFinished(bool value) { finished = value; }
    80002890:	00100713          	li	a4,1
    80002894:	02e78823          	sb	a4,48(a5)
        running->setFinished(true);
    dispatch();
    80002898:	00000097          	auipc	ra,0x0
    8000289c:	f68080e7          	jalr	-152(ra) # 80002800 <_ZN3TCB8dispatchEv>
}
    800028a0:	00813083          	ld	ra,8(sp)
    800028a4:	00013403          	ld	s0,0(sp)
    800028a8:	01010113          	addi	sp,sp,16
    800028ac:	00008067          	ret

00000000800028b0 <_ZN3TCB4syncEv>:

void TCB::sync(){
    800028b0:	ff010113          	addi	sp,sp,-16
    800028b4:	00113423          	sd	ra,8(sp)
    800028b8:	00813023          	sd	s0,0(sp)
    800028bc:	01010413          	addi	s0,sp,16
    if(pair->synced==false){
    800028c0:	03853783          	ld	a5,56(a0)
    800028c4:	0407c703          	lbu	a4,64(a5)
    800028c8:	02071463          	bnez	a4,800028f0 <_ZN3TCB4syncEv+0x40>
        synced=true;
    800028cc:	00100793          	li	a5,1
    800028d0:	04f50023          	sb	a5,64(a0)
        blocked=true;
    800028d4:	02f508a3          	sb	a5,49(a0)
        dispatch();
    800028d8:	00000097          	auipc	ra,0x0
    800028dc:	f28080e7          	jalr	-216(ra) # 80002800 <_ZN3TCB8dispatchEv>
        synced=false;
        pair->synced=false;
        pair->blocked=false;
        Scheduler::put(pair);
    }
    800028e0:	00813083          	ld	ra,8(sp)
    800028e4:	00013403          	ld	s0,0(sp)
    800028e8:	01010113          	addi	sp,sp,16
    800028ec:	00008067          	ret
        synced=false;
    800028f0:	04050023          	sb	zero,64(a0)
        pair->synced=false;
    800028f4:	04078023          	sb	zero,64(a5)
        pair->blocked=false;
    800028f8:	03853783          	ld	a5,56(a0)
    800028fc:	020788a3          	sb	zero,49(a5)
        Scheduler::put(pair);
    80002900:	03853503          	ld	a0,56(a0)
    80002904:	fffff097          	auipc	ra,0xfffff
    80002908:	344080e7          	jalr	836(ra) # 80001c48 <_ZN9Scheduler3putEP3TCB>
    8000290c:	fd5ff06f          	j	800028e0 <_ZN3TCB4syncEv+0x30>

0000000080002910 <start>:
    80002910:	ff010113          	addi	sp,sp,-16
    80002914:	00813423          	sd	s0,8(sp)
    80002918:	01010413          	addi	s0,sp,16
    8000291c:	300027f3          	csrr	a5,mstatus
    80002920:	ffffe737          	lui	a4,0xffffe
    80002924:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff742f>
    80002928:	00e7f7b3          	and	a5,a5,a4
    8000292c:	00001737          	lui	a4,0x1
    80002930:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80002934:	00e7e7b3          	or	a5,a5,a4
    80002938:	30079073          	csrw	mstatus,a5
    8000293c:	00000797          	auipc	a5,0x0
    80002940:	16078793          	addi	a5,a5,352 # 80002a9c <system_main>
    80002944:	34179073          	csrw	mepc,a5
    80002948:	00000793          	li	a5,0
    8000294c:	18079073          	csrw	satp,a5
    80002950:	000107b7          	lui	a5,0x10
    80002954:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80002958:	30279073          	csrw	medeleg,a5
    8000295c:	30379073          	csrw	mideleg,a5
    80002960:	104027f3          	csrr	a5,sie
    80002964:	2227e793          	ori	a5,a5,546
    80002968:	10479073          	csrw	sie,a5
    8000296c:	fff00793          	li	a5,-1
    80002970:	00a7d793          	srli	a5,a5,0xa
    80002974:	3b079073          	csrw	pmpaddr0,a5
    80002978:	00f00793          	li	a5,15
    8000297c:	3a079073          	csrw	pmpcfg0,a5
    80002980:	f14027f3          	csrr	a5,mhartid
    80002984:	0200c737          	lui	a4,0x200c
    80002988:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    8000298c:	0007869b          	sext.w	a3,a5
    80002990:	00269713          	slli	a4,a3,0x2
    80002994:	000f4637          	lui	a2,0xf4
    80002998:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    8000299c:	00d70733          	add	a4,a4,a3
    800029a0:	0037979b          	slliw	a5,a5,0x3
    800029a4:	020046b7          	lui	a3,0x2004
    800029a8:	00d787b3          	add	a5,a5,a3
    800029ac:	00c585b3          	add	a1,a1,a2
    800029b0:	00371693          	slli	a3,a4,0x3
    800029b4:	00003717          	auipc	a4,0x3
    800029b8:	7bc70713          	addi	a4,a4,1980 # 80006170 <timer_scratch>
    800029bc:	00b7b023          	sd	a1,0(a5)
    800029c0:	00d70733          	add	a4,a4,a3
    800029c4:	00f73c23          	sd	a5,24(a4)
    800029c8:	02c73023          	sd	a2,32(a4)
    800029cc:	34071073          	csrw	mscratch,a4
    800029d0:	00000797          	auipc	a5,0x0
    800029d4:	6e078793          	addi	a5,a5,1760 # 800030b0 <timervec>
    800029d8:	30579073          	csrw	mtvec,a5
    800029dc:	300027f3          	csrr	a5,mstatus
    800029e0:	0087e793          	ori	a5,a5,8
    800029e4:	30079073          	csrw	mstatus,a5
    800029e8:	304027f3          	csrr	a5,mie
    800029ec:	0807e793          	ori	a5,a5,128
    800029f0:	30479073          	csrw	mie,a5
    800029f4:	f14027f3          	csrr	a5,mhartid
    800029f8:	0007879b          	sext.w	a5,a5
    800029fc:	00078213          	mv	tp,a5
    80002a00:	30200073          	mret
    80002a04:	00813403          	ld	s0,8(sp)
    80002a08:	01010113          	addi	sp,sp,16
    80002a0c:	00008067          	ret

0000000080002a10 <timerinit>:
    80002a10:	ff010113          	addi	sp,sp,-16
    80002a14:	00813423          	sd	s0,8(sp)
    80002a18:	01010413          	addi	s0,sp,16
    80002a1c:	f14027f3          	csrr	a5,mhartid
    80002a20:	0200c737          	lui	a4,0x200c
    80002a24:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80002a28:	0007869b          	sext.w	a3,a5
    80002a2c:	00269713          	slli	a4,a3,0x2
    80002a30:	000f4637          	lui	a2,0xf4
    80002a34:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80002a38:	00d70733          	add	a4,a4,a3
    80002a3c:	0037979b          	slliw	a5,a5,0x3
    80002a40:	020046b7          	lui	a3,0x2004
    80002a44:	00d787b3          	add	a5,a5,a3
    80002a48:	00c585b3          	add	a1,a1,a2
    80002a4c:	00371693          	slli	a3,a4,0x3
    80002a50:	00003717          	auipc	a4,0x3
    80002a54:	72070713          	addi	a4,a4,1824 # 80006170 <timer_scratch>
    80002a58:	00b7b023          	sd	a1,0(a5)
    80002a5c:	00d70733          	add	a4,a4,a3
    80002a60:	00f73c23          	sd	a5,24(a4)
    80002a64:	02c73023          	sd	a2,32(a4)
    80002a68:	34071073          	csrw	mscratch,a4
    80002a6c:	00000797          	auipc	a5,0x0
    80002a70:	64478793          	addi	a5,a5,1604 # 800030b0 <timervec>
    80002a74:	30579073          	csrw	mtvec,a5
    80002a78:	300027f3          	csrr	a5,mstatus
    80002a7c:	0087e793          	ori	a5,a5,8
    80002a80:	30079073          	csrw	mstatus,a5
    80002a84:	304027f3          	csrr	a5,mie
    80002a88:	0807e793          	ori	a5,a5,128
    80002a8c:	30479073          	csrw	mie,a5
    80002a90:	00813403          	ld	s0,8(sp)
    80002a94:	01010113          	addi	sp,sp,16
    80002a98:	00008067          	ret

0000000080002a9c <system_main>:
    80002a9c:	fe010113          	addi	sp,sp,-32
    80002aa0:	00813823          	sd	s0,16(sp)
    80002aa4:	00913423          	sd	s1,8(sp)
    80002aa8:	00113c23          	sd	ra,24(sp)
    80002aac:	02010413          	addi	s0,sp,32
    80002ab0:	00000097          	auipc	ra,0x0
    80002ab4:	0c4080e7          	jalr	196(ra) # 80002b74 <cpuid>
    80002ab8:	00003497          	auipc	s1,0x3
    80002abc:	68048493          	addi	s1,s1,1664 # 80006138 <started>
    80002ac0:	02050263          	beqz	a0,80002ae4 <system_main+0x48>
    80002ac4:	0004a783          	lw	a5,0(s1)
    80002ac8:	0007879b          	sext.w	a5,a5
    80002acc:	fe078ce3          	beqz	a5,80002ac4 <system_main+0x28>
    80002ad0:	0ff0000f          	fence
    80002ad4:	00002517          	auipc	a0,0x2
    80002ad8:	7dc50513          	addi	a0,a0,2012 # 800052b0 <_ZTV9Semaphore+0x50>
    80002adc:	00001097          	auipc	ra,0x1
    80002ae0:	a70080e7          	jalr	-1424(ra) # 8000354c <panic>
    80002ae4:	00001097          	auipc	ra,0x1
    80002ae8:	9c4080e7          	jalr	-1596(ra) # 800034a8 <consoleinit>
    80002aec:	00001097          	auipc	ra,0x1
    80002af0:	150080e7          	jalr	336(ra) # 80003c3c <printfinit>
    80002af4:	00003517          	auipc	a0,0x3
    80002af8:	89c50513          	addi	a0,a0,-1892 # 80005390 <_ZTV9Semaphore+0x130>
    80002afc:	00001097          	auipc	ra,0x1
    80002b00:	aac080e7          	jalr	-1364(ra) # 800035a8 <__printf>
    80002b04:	00002517          	auipc	a0,0x2
    80002b08:	77c50513          	addi	a0,a0,1916 # 80005280 <_ZTV9Semaphore+0x20>
    80002b0c:	00001097          	auipc	ra,0x1
    80002b10:	a9c080e7          	jalr	-1380(ra) # 800035a8 <__printf>
    80002b14:	00003517          	auipc	a0,0x3
    80002b18:	87c50513          	addi	a0,a0,-1924 # 80005390 <_ZTV9Semaphore+0x130>
    80002b1c:	00001097          	auipc	ra,0x1
    80002b20:	a8c080e7          	jalr	-1396(ra) # 800035a8 <__printf>
    80002b24:	00001097          	auipc	ra,0x1
    80002b28:	4a4080e7          	jalr	1188(ra) # 80003fc8 <kinit>
    80002b2c:	00000097          	auipc	ra,0x0
    80002b30:	148080e7          	jalr	328(ra) # 80002c74 <trapinit>
    80002b34:	00000097          	auipc	ra,0x0
    80002b38:	16c080e7          	jalr	364(ra) # 80002ca0 <trapinithart>
    80002b3c:	00000097          	auipc	ra,0x0
    80002b40:	5b4080e7          	jalr	1460(ra) # 800030f0 <plicinit>
    80002b44:	00000097          	auipc	ra,0x0
    80002b48:	5d4080e7          	jalr	1492(ra) # 80003118 <plicinithart>
    80002b4c:	00000097          	auipc	ra,0x0
    80002b50:	078080e7          	jalr	120(ra) # 80002bc4 <userinit>
    80002b54:	0ff0000f          	fence
    80002b58:	00100793          	li	a5,1
    80002b5c:	00002517          	auipc	a0,0x2
    80002b60:	73c50513          	addi	a0,a0,1852 # 80005298 <_ZTV9Semaphore+0x38>
    80002b64:	00f4a023          	sw	a5,0(s1)
    80002b68:	00001097          	auipc	ra,0x1
    80002b6c:	a40080e7          	jalr	-1472(ra) # 800035a8 <__printf>
    80002b70:	0000006f          	j	80002b70 <system_main+0xd4>

0000000080002b74 <cpuid>:
    80002b74:	ff010113          	addi	sp,sp,-16
    80002b78:	00813423          	sd	s0,8(sp)
    80002b7c:	01010413          	addi	s0,sp,16
    80002b80:	00020513          	mv	a0,tp
    80002b84:	00813403          	ld	s0,8(sp)
    80002b88:	0005051b          	sext.w	a0,a0
    80002b8c:	01010113          	addi	sp,sp,16
    80002b90:	00008067          	ret

0000000080002b94 <mycpu>:
    80002b94:	ff010113          	addi	sp,sp,-16
    80002b98:	00813423          	sd	s0,8(sp)
    80002b9c:	01010413          	addi	s0,sp,16
    80002ba0:	00020793          	mv	a5,tp
    80002ba4:	00813403          	ld	s0,8(sp)
    80002ba8:	0007879b          	sext.w	a5,a5
    80002bac:	00779793          	slli	a5,a5,0x7
    80002bb0:	00004517          	auipc	a0,0x4
    80002bb4:	5f050513          	addi	a0,a0,1520 # 800071a0 <cpus>
    80002bb8:	00f50533          	add	a0,a0,a5
    80002bbc:	01010113          	addi	sp,sp,16
    80002bc0:	00008067          	ret

0000000080002bc4 <userinit>:
    80002bc4:	ff010113          	addi	sp,sp,-16
    80002bc8:	00813423          	sd	s0,8(sp)
    80002bcc:	01010413          	addi	s0,sp,16
    80002bd0:	00813403          	ld	s0,8(sp)
    80002bd4:	01010113          	addi	sp,sp,16
    80002bd8:	ffffe317          	auipc	t1,0xffffe
    80002bdc:	64c30067          	jr	1612(t1) # 80001224 <main>

0000000080002be0 <either_copyout>:
    80002be0:	ff010113          	addi	sp,sp,-16
    80002be4:	00813023          	sd	s0,0(sp)
    80002be8:	00113423          	sd	ra,8(sp)
    80002bec:	01010413          	addi	s0,sp,16
    80002bf0:	02051663          	bnez	a0,80002c1c <either_copyout+0x3c>
    80002bf4:	00058513          	mv	a0,a1
    80002bf8:	00060593          	mv	a1,a2
    80002bfc:	0006861b          	sext.w	a2,a3
    80002c00:	00002097          	auipc	ra,0x2
    80002c04:	c54080e7          	jalr	-940(ra) # 80004854 <__memmove>
    80002c08:	00813083          	ld	ra,8(sp)
    80002c0c:	00013403          	ld	s0,0(sp)
    80002c10:	00000513          	li	a0,0
    80002c14:	01010113          	addi	sp,sp,16
    80002c18:	00008067          	ret
    80002c1c:	00002517          	auipc	a0,0x2
    80002c20:	6bc50513          	addi	a0,a0,1724 # 800052d8 <_ZTV9Semaphore+0x78>
    80002c24:	00001097          	auipc	ra,0x1
    80002c28:	928080e7          	jalr	-1752(ra) # 8000354c <panic>

0000000080002c2c <either_copyin>:
    80002c2c:	ff010113          	addi	sp,sp,-16
    80002c30:	00813023          	sd	s0,0(sp)
    80002c34:	00113423          	sd	ra,8(sp)
    80002c38:	01010413          	addi	s0,sp,16
    80002c3c:	02059463          	bnez	a1,80002c64 <either_copyin+0x38>
    80002c40:	00060593          	mv	a1,a2
    80002c44:	0006861b          	sext.w	a2,a3
    80002c48:	00002097          	auipc	ra,0x2
    80002c4c:	c0c080e7          	jalr	-1012(ra) # 80004854 <__memmove>
    80002c50:	00813083          	ld	ra,8(sp)
    80002c54:	00013403          	ld	s0,0(sp)
    80002c58:	00000513          	li	a0,0
    80002c5c:	01010113          	addi	sp,sp,16
    80002c60:	00008067          	ret
    80002c64:	00002517          	auipc	a0,0x2
    80002c68:	69c50513          	addi	a0,a0,1692 # 80005300 <_ZTV9Semaphore+0xa0>
    80002c6c:	00001097          	auipc	ra,0x1
    80002c70:	8e0080e7          	jalr	-1824(ra) # 8000354c <panic>

0000000080002c74 <trapinit>:
    80002c74:	ff010113          	addi	sp,sp,-16
    80002c78:	00813423          	sd	s0,8(sp)
    80002c7c:	01010413          	addi	s0,sp,16
    80002c80:	00813403          	ld	s0,8(sp)
    80002c84:	00002597          	auipc	a1,0x2
    80002c88:	6a458593          	addi	a1,a1,1700 # 80005328 <_ZTV9Semaphore+0xc8>
    80002c8c:	00004517          	auipc	a0,0x4
    80002c90:	59450513          	addi	a0,a0,1428 # 80007220 <tickslock>
    80002c94:	01010113          	addi	sp,sp,16
    80002c98:	00001317          	auipc	t1,0x1
    80002c9c:	5c030067          	jr	1472(t1) # 80004258 <initlock>

0000000080002ca0 <trapinithart>:
    80002ca0:	ff010113          	addi	sp,sp,-16
    80002ca4:	00813423          	sd	s0,8(sp)
    80002ca8:	01010413          	addi	s0,sp,16
    80002cac:	00000797          	auipc	a5,0x0
    80002cb0:	2f478793          	addi	a5,a5,756 # 80002fa0 <kernelvec>
    80002cb4:	10579073          	csrw	stvec,a5
    80002cb8:	00813403          	ld	s0,8(sp)
    80002cbc:	01010113          	addi	sp,sp,16
    80002cc0:	00008067          	ret

0000000080002cc4 <usertrap>:
    80002cc4:	ff010113          	addi	sp,sp,-16
    80002cc8:	00813423          	sd	s0,8(sp)
    80002ccc:	01010413          	addi	s0,sp,16
    80002cd0:	00813403          	ld	s0,8(sp)
    80002cd4:	01010113          	addi	sp,sp,16
    80002cd8:	00008067          	ret

0000000080002cdc <usertrapret>:
    80002cdc:	ff010113          	addi	sp,sp,-16
    80002ce0:	00813423          	sd	s0,8(sp)
    80002ce4:	01010413          	addi	s0,sp,16
    80002ce8:	00813403          	ld	s0,8(sp)
    80002cec:	01010113          	addi	sp,sp,16
    80002cf0:	00008067          	ret

0000000080002cf4 <kerneltrap>:
    80002cf4:	fe010113          	addi	sp,sp,-32
    80002cf8:	00813823          	sd	s0,16(sp)
    80002cfc:	00113c23          	sd	ra,24(sp)
    80002d00:	00913423          	sd	s1,8(sp)
    80002d04:	02010413          	addi	s0,sp,32
    80002d08:	142025f3          	csrr	a1,scause
    80002d0c:	100027f3          	csrr	a5,sstatus
    80002d10:	0027f793          	andi	a5,a5,2
    80002d14:	10079c63          	bnez	a5,80002e2c <kerneltrap+0x138>
    80002d18:	142027f3          	csrr	a5,scause
    80002d1c:	0207ce63          	bltz	a5,80002d58 <kerneltrap+0x64>
    80002d20:	00002517          	auipc	a0,0x2
    80002d24:	65050513          	addi	a0,a0,1616 # 80005370 <_ZTV9Semaphore+0x110>
    80002d28:	00001097          	auipc	ra,0x1
    80002d2c:	880080e7          	jalr	-1920(ra) # 800035a8 <__printf>
    80002d30:	141025f3          	csrr	a1,sepc
    80002d34:	14302673          	csrr	a2,stval
    80002d38:	00002517          	auipc	a0,0x2
    80002d3c:	64850513          	addi	a0,a0,1608 # 80005380 <_ZTV9Semaphore+0x120>
    80002d40:	00001097          	auipc	ra,0x1
    80002d44:	868080e7          	jalr	-1944(ra) # 800035a8 <__printf>
    80002d48:	00002517          	auipc	a0,0x2
    80002d4c:	65050513          	addi	a0,a0,1616 # 80005398 <_ZTV9Semaphore+0x138>
    80002d50:	00000097          	auipc	ra,0x0
    80002d54:	7fc080e7          	jalr	2044(ra) # 8000354c <panic>
    80002d58:	0ff7f713          	andi	a4,a5,255
    80002d5c:	00900693          	li	a3,9
    80002d60:	04d70063          	beq	a4,a3,80002da0 <kerneltrap+0xac>
    80002d64:	fff00713          	li	a4,-1
    80002d68:	03f71713          	slli	a4,a4,0x3f
    80002d6c:	00170713          	addi	a4,a4,1
    80002d70:	fae798e3          	bne	a5,a4,80002d20 <kerneltrap+0x2c>
    80002d74:	00000097          	auipc	ra,0x0
    80002d78:	e00080e7          	jalr	-512(ra) # 80002b74 <cpuid>
    80002d7c:	06050663          	beqz	a0,80002de8 <kerneltrap+0xf4>
    80002d80:	144027f3          	csrr	a5,sip
    80002d84:	ffd7f793          	andi	a5,a5,-3
    80002d88:	14479073          	csrw	sip,a5
    80002d8c:	01813083          	ld	ra,24(sp)
    80002d90:	01013403          	ld	s0,16(sp)
    80002d94:	00813483          	ld	s1,8(sp)
    80002d98:	02010113          	addi	sp,sp,32
    80002d9c:	00008067          	ret
    80002da0:	00000097          	auipc	ra,0x0
    80002da4:	3c4080e7          	jalr	964(ra) # 80003164 <plic_claim>
    80002da8:	00a00793          	li	a5,10
    80002dac:	00050493          	mv	s1,a0
    80002db0:	06f50863          	beq	a0,a5,80002e20 <kerneltrap+0x12c>
    80002db4:	fc050ce3          	beqz	a0,80002d8c <kerneltrap+0x98>
    80002db8:	00050593          	mv	a1,a0
    80002dbc:	00002517          	auipc	a0,0x2
    80002dc0:	59450513          	addi	a0,a0,1428 # 80005350 <_ZTV9Semaphore+0xf0>
    80002dc4:	00000097          	auipc	ra,0x0
    80002dc8:	7e4080e7          	jalr	2020(ra) # 800035a8 <__printf>
    80002dcc:	01013403          	ld	s0,16(sp)
    80002dd0:	01813083          	ld	ra,24(sp)
    80002dd4:	00048513          	mv	a0,s1
    80002dd8:	00813483          	ld	s1,8(sp)
    80002ddc:	02010113          	addi	sp,sp,32
    80002de0:	00000317          	auipc	t1,0x0
    80002de4:	3bc30067          	jr	956(t1) # 8000319c <plic_complete>
    80002de8:	00004517          	auipc	a0,0x4
    80002dec:	43850513          	addi	a0,a0,1080 # 80007220 <tickslock>
    80002df0:	00001097          	auipc	ra,0x1
    80002df4:	48c080e7          	jalr	1164(ra) # 8000427c <acquire>
    80002df8:	00003717          	auipc	a4,0x3
    80002dfc:	34470713          	addi	a4,a4,836 # 8000613c <ticks>
    80002e00:	00072783          	lw	a5,0(a4)
    80002e04:	00004517          	auipc	a0,0x4
    80002e08:	41c50513          	addi	a0,a0,1052 # 80007220 <tickslock>
    80002e0c:	0017879b          	addiw	a5,a5,1
    80002e10:	00f72023          	sw	a5,0(a4)
    80002e14:	00001097          	auipc	ra,0x1
    80002e18:	534080e7          	jalr	1332(ra) # 80004348 <release>
    80002e1c:	f65ff06f          	j	80002d80 <kerneltrap+0x8c>
    80002e20:	00001097          	auipc	ra,0x1
    80002e24:	090080e7          	jalr	144(ra) # 80003eb0 <uartintr>
    80002e28:	fa5ff06f          	j	80002dcc <kerneltrap+0xd8>
    80002e2c:	00002517          	auipc	a0,0x2
    80002e30:	50450513          	addi	a0,a0,1284 # 80005330 <_ZTV9Semaphore+0xd0>
    80002e34:	00000097          	auipc	ra,0x0
    80002e38:	718080e7          	jalr	1816(ra) # 8000354c <panic>

0000000080002e3c <clockintr>:
    80002e3c:	fe010113          	addi	sp,sp,-32
    80002e40:	00813823          	sd	s0,16(sp)
    80002e44:	00913423          	sd	s1,8(sp)
    80002e48:	00113c23          	sd	ra,24(sp)
    80002e4c:	02010413          	addi	s0,sp,32
    80002e50:	00004497          	auipc	s1,0x4
    80002e54:	3d048493          	addi	s1,s1,976 # 80007220 <tickslock>
    80002e58:	00048513          	mv	a0,s1
    80002e5c:	00001097          	auipc	ra,0x1
    80002e60:	420080e7          	jalr	1056(ra) # 8000427c <acquire>
    80002e64:	00003717          	auipc	a4,0x3
    80002e68:	2d870713          	addi	a4,a4,728 # 8000613c <ticks>
    80002e6c:	00072783          	lw	a5,0(a4)
    80002e70:	01013403          	ld	s0,16(sp)
    80002e74:	01813083          	ld	ra,24(sp)
    80002e78:	00048513          	mv	a0,s1
    80002e7c:	0017879b          	addiw	a5,a5,1
    80002e80:	00813483          	ld	s1,8(sp)
    80002e84:	00f72023          	sw	a5,0(a4)
    80002e88:	02010113          	addi	sp,sp,32
    80002e8c:	00001317          	auipc	t1,0x1
    80002e90:	4bc30067          	jr	1212(t1) # 80004348 <release>

0000000080002e94 <devintr>:
    80002e94:	142027f3          	csrr	a5,scause
    80002e98:	00000513          	li	a0,0
    80002e9c:	0007c463          	bltz	a5,80002ea4 <devintr+0x10>
    80002ea0:	00008067          	ret
    80002ea4:	fe010113          	addi	sp,sp,-32
    80002ea8:	00813823          	sd	s0,16(sp)
    80002eac:	00113c23          	sd	ra,24(sp)
    80002eb0:	00913423          	sd	s1,8(sp)
    80002eb4:	02010413          	addi	s0,sp,32
    80002eb8:	0ff7f713          	andi	a4,a5,255
    80002ebc:	00900693          	li	a3,9
    80002ec0:	04d70c63          	beq	a4,a3,80002f18 <devintr+0x84>
    80002ec4:	fff00713          	li	a4,-1
    80002ec8:	03f71713          	slli	a4,a4,0x3f
    80002ecc:	00170713          	addi	a4,a4,1
    80002ed0:	00e78c63          	beq	a5,a4,80002ee8 <devintr+0x54>
    80002ed4:	01813083          	ld	ra,24(sp)
    80002ed8:	01013403          	ld	s0,16(sp)
    80002edc:	00813483          	ld	s1,8(sp)
    80002ee0:	02010113          	addi	sp,sp,32
    80002ee4:	00008067          	ret
    80002ee8:	00000097          	auipc	ra,0x0
    80002eec:	c8c080e7          	jalr	-884(ra) # 80002b74 <cpuid>
    80002ef0:	06050663          	beqz	a0,80002f5c <devintr+0xc8>
    80002ef4:	144027f3          	csrr	a5,sip
    80002ef8:	ffd7f793          	andi	a5,a5,-3
    80002efc:	14479073          	csrw	sip,a5
    80002f00:	01813083          	ld	ra,24(sp)
    80002f04:	01013403          	ld	s0,16(sp)
    80002f08:	00813483          	ld	s1,8(sp)
    80002f0c:	00200513          	li	a0,2
    80002f10:	02010113          	addi	sp,sp,32
    80002f14:	00008067          	ret
    80002f18:	00000097          	auipc	ra,0x0
    80002f1c:	24c080e7          	jalr	588(ra) # 80003164 <plic_claim>
    80002f20:	00a00793          	li	a5,10
    80002f24:	00050493          	mv	s1,a0
    80002f28:	06f50663          	beq	a0,a5,80002f94 <devintr+0x100>
    80002f2c:	00100513          	li	a0,1
    80002f30:	fa0482e3          	beqz	s1,80002ed4 <devintr+0x40>
    80002f34:	00048593          	mv	a1,s1
    80002f38:	00002517          	auipc	a0,0x2
    80002f3c:	41850513          	addi	a0,a0,1048 # 80005350 <_ZTV9Semaphore+0xf0>
    80002f40:	00000097          	auipc	ra,0x0
    80002f44:	668080e7          	jalr	1640(ra) # 800035a8 <__printf>
    80002f48:	00048513          	mv	a0,s1
    80002f4c:	00000097          	auipc	ra,0x0
    80002f50:	250080e7          	jalr	592(ra) # 8000319c <plic_complete>
    80002f54:	00100513          	li	a0,1
    80002f58:	f7dff06f          	j	80002ed4 <devintr+0x40>
    80002f5c:	00004517          	auipc	a0,0x4
    80002f60:	2c450513          	addi	a0,a0,708 # 80007220 <tickslock>
    80002f64:	00001097          	auipc	ra,0x1
    80002f68:	318080e7          	jalr	792(ra) # 8000427c <acquire>
    80002f6c:	00003717          	auipc	a4,0x3
    80002f70:	1d070713          	addi	a4,a4,464 # 8000613c <ticks>
    80002f74:	00072783          	lw	a5,0(a4)
    80002f78:	00004517          	auipc	a0,0x4
    80002f7c:	2a850513          	addi	a0,a0,680 # 80007220 <tickslock>
    80002f80:	0017879b          	addiw	a5,a5,1
    80002f84:	00f72023          	sw	a5,0(a4)
    80002f88:	00001097          	auipc	ra,0x1
    80002f8c:	3c0080e7          	jalr	960(ra) # 80004348 <release>
    80002f90:	f65ff06f          	j	80002ef4 <devintr+0x60>
    80002f94:	00001097          	auipc	ra,0x1
    80002f98:	f1c080e7          	jalr	-228(ra) # 80003eb0 <uartintr>
    80002f9c:	fadff06f          	j	80002f48 <devintr+0xb4>

0000000080002fa0 <kernelvec>:
    80002fa0:	f0010113          	addi	sp,sp,-256
    80002fa4:	00113023          	sd	ra,0(sp)
    80002fa8:	00213423          	sd	sp,8(sp)
    80002fac:	00313823          	sd	gp,16(sp)
    80002fb0:	00413c23          	sd	tp,24(sp)
    80002fb4:	02513023          	sd	t0,32(sp)
    80002fb8:	02613423          	sd	t1,40(sp)
    80002fbc:	02713823          	sd	t2,48(sp)
    80002fc0:	02813c23          	sd	s0,56(sp)
    80002fc4:	04913023          	sd	s1,64(sp)
    80002fc8:	04a13423          	sd	a0,72(sp)
    80002fcc:	04b13823          	sd	a1,80(sp)
    80002fd0:	04c13c23          	sd	a2,88(sp)
    80002fd4:	06d13023          	sd	a3,96(sp)
    80002fd8:	06e13423          	sd	a4,104(sp)
    80002fdc:	06f13823          	sd	a5,112(sp)
    80002fe0:	07013c23          	sd	a6,120(sp)
    80002fe4:	09113023          	sd	a7,128(sp)
    80002fe8:	09213423          	sd	s2,136(sp)
    80002fec:	09313823          	sd	s3,144(sp)
    80002ff0:	09413c23          	sd	s4,152(sp)
    80002ff4:	0b513023          	sd	s5,160(sp)
    80002ff8:	0b613423          	sd	s6,168(sp)
    80002ffc:	0b713823          	sd	s7,176(sp)
    80003000:	0b813c23          	sd	s8,184(sp)
    80003004:	0d913023          	sd	s9,192(sp)
    80003008:	0da13423          	sd	s10,200(sp)
    8000300c:	0db13823          	sd	s11,208(sp)
    80003010:	0dc13c23          	sd	t3,216(sp)
    80003014:	0fd13023          	sd	t4,224(sp)
    80003018:	0fe13423          	sd	t5,232(sp)
    8000301c:	0ff13823          	sd	t6,240(sp)
    80003020:	cd5ff0ef          	jal	ra,80002cf4 <kerneltrap>
    80003024:	00013083          	ld	ra,0(sp)
    80003028:	00813103          	ld	sp,8(sp)
    8000302c:	01013183          	ld	gp,16(sp)
    80003030:	02013283          	ld	t0,32(sp)
    80003034:	02813303          	ld	t1,40(sp)
    80003038:	03013383          	ld	t2,48(sp)
    8000303c:	03813403          	ld	s0,56(sp)
    80003040:	04013483          	ld	s1,64(sp)
    80003044:	04813503          	ld	a0,72(sp)
    80003048:	05013583          	ld	a1,80(sp)
    8000304c:	05813603          	ld	a2,88(sp)
    80003050:	06013683          	ld	a3,96(sp)
    80003054:	06813703          	ld	a4,104(sp)
    80003058:	07013783          	ld	a5,112(sp)
    8000305c:	07813803          	ld	a6,120(sp)
    80003060:	08013883          	ld	a7,128(sp)
    80003064:	08813903          	ld	s2,136(sp)
    80003068:	09013983          	ld	s3,144(sp)
    8000306c:	09813a03          	ld	s4,152(sp)
    80003070:	0a013a83          	ld	s5,160(sp)
    80003074:	0a813b03          	ld	s6,168(sp)
    80003078:	0b013b83          	ld	s7,176(sp)
    8000307c:	0b813c03          	ld	s8,184(sp)
    80003080:	0c013c83          	ld	s9,192(sp)
    80003084:	0c813d03          	ld	s10,200(sp)
    80003088:	0d013d83          	ld	s11,208(sp)
    8000308c:	0d813e03          	ld	t3,216(sp)
    80003090:	0e013e83          	ld	t4,224(sp)
    80003094:	0e813f03          	ld	t5,232(sp)
    80003098:	0f013f83          	ld	t6,240(sp)
    8000309c:	10010113          	addi	sp,sp,256
    800030a0:	10200073          	sret
    800030a4:	00000013          	nop
    800030a8:	00000013          	nop
    800030ac:	00000013          	nop

00000000800030b0 <timervec>:
    800030b0:	34051573          	csrrw	a0,mscratch,a0
    800030b4:	00b53023          	sd	a1,0(a0)
    800030b8:	00c53423          	sd	a2,8(a0)
    800030bc:	00d53823          	sd	a3,16(a0)
    800030c0:	01853583          	ld	a1,24(a0)
    800030c4:	02053603          	ld	a2,32(a0)
    800030c8:	0005b683          	ld	a3,0(a1)
    800030cc:	00c686b3          	add	a3,a3,a2
    800030d0:	00d5b023          	sd	a3,0(a1)
    800030d4:	00200593          	li	a1,2
    800030d8:	14459073          	csrw	sip,a1
    800030dc:	01053683          	ld	a3,16(a0)
    800030e0:	00853603          	ld	a2,8(a0)
    800030e4:	00053583          	ld	a1,0(a0)
    800030e8:	34051573          	csrrw	a0,mscratch,a0
    800030ec:	30200073          	mret

00000000800030f0 <plicinit>:
    800030f0:	ff010113          	addi	sp,sp,-16
    800030f4:	00813423          	sd	s0,8(sp)
    800030f8:	01010413          	addi	s0,sp,16
    800030fc:	00813403          	ld	s0,8(sp)
    80003100:	0c0007b7          	lui	a5,0xc000
    80003104:	00100713          	li	a4,1
    80003108:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    8000310c:	00e7a223          	sw	a4,4(a5)
    80003110:	01010113          	addi	sp,sp,16
    80003114:	00008067          	ret

0000000080003118 <plicinithart>:
    80003118:	ff010113          	addi	sp,sp,-16
    8000311c:	00813023          	sd	s0,0(sp)
    80003120:	00113423          	sd	ra,8(sp)
    80003124:	01010413          	addi	s0,sp,16
    80003128:	00000097          	auipc	ra,0x0
    8000312c:	a4c080e7          	jalr	-1460(ra) # 80002b74 <cpuid>
    80003130:	0085171b          	slliw	a4,a0,0x8
    80003134:	0c0027b7          	lui	a5,0xc002
    80003138:	00e787b3          	add	a5,a5,a4
    8000313c:	40200713          	li	a4,1026
    80003140:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80003144:	00813083          	ld	ra,8(sp)
    80003148:	00013403          	ld	s0,0(sp)
    8000314c:	00d5151b          	slliw	a0,a0,0xd
    80003150:	0c2017b7          	lui	a5,0xc201
    80003154:	00a78533          	add	a0,a5,a0
    80003158:	00052023          	sw	zero,0(a0)
    8000315c:	01010113          	addi	sp,sp,16
    80003160:	00008067          	ret

0000000080003164 <plic_claim>:
    80003164:	ff010113          	addi	sp,sp,-16
    80003168:	00813023          	sd	s0,0(sp)
    8000316c:	00113423          	sd	ra,8(sp)
    80003170:	01010413          	addi	s0,sp,16
    80003174:	00000097          	auipc	ra,0x0
    80003178:	a00080e7          	jalr	-1536(ra) # 80002b74 <cpuid>
    8000317c:	00813083          	ld	ra,8(sp)
    80003180:	00013403          	ld	s0,0(sp)
    80003184:	00d5151b          	slliw	a0,a0,0xd
    80003188:	0c2017b7          	lui	a5,0xc201
    8000318c:	00a78533          	add	a0,a5,a0
    80003190:	00452503          	lw	a0,4(a0)
    80003194:	01010113          	addi	sp,sp,16
    80003198:	00008067          	ret

000000008000319c <plic_complete>:
    8000319c:	fe010113          	addi	sp,sp,-32
    800031a0:	00813823          	sd	s0,16(sp)
    800031a4:	00913423          	sd	s1,8(sp)
    800031a8:	00113c23          	sd	ra,24(sp)
    800031ac:	02010413          	addi	s0,sp,32
    800031b0:	00050493          	mv	s1,a0
    800031b4:	00000097          	auipc	ra,0x0
    800031b8:	9c0080e7          	jalr	-1600(ra) # 80002b74 <cpuid>
    800031bc:	01813083          	ld	ra,24(sp)
    800031c0:	01013403          	ld	s0,16(sp)
    800031c4:	00d5179b          	slliw	a5,a0,0xd
    800031c8:	0c201737          	lui	a4,0xc201
    800031cc:	00f707b3          	add	a5,a4,a5
    800031d0:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    800031d4:	00813483          	ld	s1,8(sp)
    800031d8:	02010113          	addi	sp,sp,32
    800031dc:	00008067          	ret

00000000800031e0 <consolewrite>:
    800031e0:	fb010113          	addi	sp,sp,-80
    800031e4:	04813023          	sd	s0,64(sp)
    800031e8:	04113423          	sd	ra,72(sp)
    800031ec:	02913c23          	sd	s1,56(sp)
    800031f0:	03213823          	sd	s2,48(sp)
    800031f4:	03313423          	sd	s3,40(sp)
    800031f8:	03413023          	sd	s4,32(sp)
    800031fc:	01513c23          	sd	s5,24(sp)
    80003200:	05010413          	addi	s0,sp,80
    80003204:	06c05c63          	blez	a2,8000327c <consolewrite+0x9c>
    80003208:	00060993          	mv	s3,a2
    8000320c:	00050a13          	mv	s4,a0
    80003210:	00058493          	mv	s1,a1
    80003214:	00000913          	li	s2,0
    80003218:	fff00a93          	li	s5,-1
    8000321c:	01c0006f          	j	80003238 <consolewrite+0x58>
    80003220:	fbf44503          	lbu	a0,-65(s0)
    80003224:	0019091b          	addiw	s2,s2,1
    80003228:	00148493          	addi	s1,s1,1
    8000322c:	00001097          	auipc	ra,0x1
    80003230:	a9c080e7          	jalr	-1380(ra) # 80003cc8 <uartputc>
    80003234:	03298063          	beq	s3,s2,80003254 <consolewrite+0x74>
    80003238:	00048613          	mv	a2,s1
    8000323c:	00100693          	li	a3,1
    80003240:	000a0593          	mv	a1,s4
    80003244:	fbf40513          	addi	a0,s0,-65
    80003248:	00000097          	auipc	ra,0x0
    8000324c:	9e4080e7          	jalr	-1564(ra) # 80002c2c <either_copyin>
    80003250:	fd5518e3          	bne	a0,s5,80003220 <consolewrite+0x40>
    80003254:	04813083          	ld	ra,72(sp)
    80003258:	04013403          	ld	s0,64(sp)
    8000325c:	03813483          	ld	s1,56(sp)
    80003260:	02813983          	ld	s3,40(sp)
    80003264:	02013a03          	ld	s4,32(sp)
    80003268:	01813a83          	ld	s5,24(sp)
    8000326c:	00090513          	mv	a0,s2
    80003270:	03013903          	ld	s2,48(sp)
    80003274:	05010113          	addi	sp,sp,80
    80003278:	00008067          	ret
    8000327c:	00000913          	li	s2,0
    80003280:	fd5ff06f          	j	80003254 <consolewrite+0x74>

0000000080003284 <consoleread>:
    80003284:	f9010113          	addi	sp,sp,-112
    80003288:	06813023          	sd	s0,96(sp)
    8000328c:	04913c23          	sd	s1,88(sp)
    80003290:	05213823          	sd	s2,80(sp)
    80003294:	05313423          	sd	s3,72(sp)
    80003298:	05413023          	sd	s4,64(sp)
    8000329c:	03513c23          	sd	s5,56(sp)
    800032a0:	03613823          	sd	s6,48(sp)
    800032a4:	03713423          	sd	s7,40(sp)
    800032a8:	03813023          	sd	s8,32(sp)
    800032ac:	06113423          	sd	ra,104(sp)
    800032b0:	01913c23          	sd	s9,24(sp)
    800032b4:	07010413          	addi	s0,sp,112
    800032b8:	00060b93          	mv	s7,a2
    800032bc:	00050913          	mv	s2,a0
    800032c0:	00058c13          	mv	s8,a1
    800032c4:	00060b1b          	sext.w	s6,a2
    800032c8:	00004497          	auipc	s1,0x4
    800032cc:	f8048493          	addi	s1,s1,-128 # 80007248 <cons>
    800032d0:	00400993          	li	s3,4
    800032d4:	fff00a13          	li	s4,-1
    800032d8:	00a00a93          	li	s5,10
    800032dc:	05705e63          	blez	s7,80003338 <consoleread+0xb4>
    800032e0:	09c4a703          	lw	a4,156(s1)
    800032e4:	0984a783          	lw	a5,152(s1)
    800032e8:	0007071b          	sext.w	a4,a4
    800032ec:	08e78463          	beq	a5,a4,80003374 <consoleread+0xf0>
    800032f0:	07f7f713          	andi	a4,a5,127
    800032f4:	00e48733          	add	a4,s1,a4
    800032f8:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    800032fc:	0017869b          	addiw	a3,a5,1
    80003300:	08d4ac23          	sw	a3,152(s1)
    80003304:	00070c9b          	sext.w	s9,a4
    80003308:	0b370663          	beq	a4,s3,800033b4 <consoleread+0x130>
    8000330c:	00100693          	li	a3,1
    80003310:	f9f40613          	addi	a2,s0,-97
    80003314:	000c0593          	mv	a1,s8
    80003318:	00090513          	mv	a0,s2
    8000331c:	f8e40fa3          	sb	a4,-97(s0)
    80003320:	00000097          	auipc	ra,0x0
    80003324:	8c0080e7          	jalr	-1856(ra) # 80002be0 <either_copyout>
    80003328:	01450863          	beq	a0,s4,80003338 <consoleread+0xb4>
    8000332c:	001c0c13          	addi	s8,s8,1
    80003330:	fffb8b9b          	addiw	s7,s7,-1
    80003334:	fb5c94e3          	bne	s9,s5,800032dc <consoleread+0x58>
    80003338:	000b851b          	sext.w	a0,s7
    8000333c:	06813083          	ld	ra,104(sp)
    80003340:	06013403          	ld	s0,96(sp)
    80003344:	05813483          	ld	s1,88(sp)
    80003348:	05013903          	ld	s2,80(sp)
    8000334c:	04813983          	ld	s3,72(sp)
    80003350:	04013a03          	ld	s4,64(sp)
    80003354:	03813a83          	ld	s5,56(sp)
    80003358:	02813b83          	ld	s7,40(sp)
    8000335c:	02013c03          	ld	s8,32(sp)
    80003360:	01813c83          	ld	s9,24(sp)
    80003364:	40ab053b          	subw	a0,s6,a0
    80003368:	03013b03          	ld	s6,48(sp)
    8000336c:	07010113          	addi	sp,sp,112
    80003370:	00008067          	ret
    80003374:	00001097          	auipc	ra,0x1
    80003378:	1d8080e7          	jalr	472(ra) # 8000454c <push_on>
    8000337c:	0984a703          	lw	a4,152(s1)
    80003380:	09c4a783          	lw	a5,156(s1)
    80003384:	0007879b          	sext.w	a5,a5
    80003388:	fef70ce3          	beq	a4,a5,80003380 <consoleread+0xfc>
    8000338c:	00001097          	auipc	ra,0x1
    80003390:	234080e7          	jalr	564(ra) # 800045c0 <pop_on>
    80003394:	0984a783          	lw	a5,152(s1)
    80003398:	07f7f713          	andi	a4,a5,127
    8000339c:	00e48733          	add	a4,s1,a4
    800033a0:	01874703          	lbu	a4,24(a4)
    800033a4:	0017869b          	addiw	a3,a5,1
    800033a8:	08d4ac23          	sw	a3,152(s1)
    800033ac:	00070c9b          	sext.w	s9,a4
    800033b0:	f5371ee3          	bne	a4,s3,8000330c <consoleread+0x88>
    800033b4:	000b851b          	sext.w	a0,s7
    800033b8:	f96bf2e3          	bgeu	s7,s6,8000333c <consoleread+0xb8>
    800033bc:	08f4ac23          	sw	a5,152(s1)
    800033c0:	f7dff06f          	j	8000333c <consoleread+0xb8>

00000000800033c4 <consputc>:
    800033c4:	10000793          	li	a5,256
    800033c8:	00f50663          	beq	a0,a5,800033d4 <consputc+0x10>
    800033cc:	00001317          	auipc	t1,0x1
    800033d0:	9f430067          	jr	-1548(t1) # 80003dc0 <uartputc_sync>
    800033d4:	ff010113          	addi	sp,sp,-16
    800033d8:	00113423          	sd	ra,8(sp)
    800033dc:	00813023          	sd	s0,0(sp)
    800033e0:	01010413          	addi	s0,sp,16
    800033e4:	00800513          	li	a0,8
    800033e8:	00001097          	auipc	ra,0x1
    800033ec:	9d8080e7          	jalr	-1576(ra) # 80003dc0 <uartputc_sync>
    800033f0:	02000513          	li	a0,32
    800033f4:	00001097          	auipc	ra,0x1
    800033f8:	9cc080e7          	jalr	-1588(ra) # 80003dc0 <uartputc_sync>
    800033fc:	00013403          	ld	s0,0(sp)
    80003400:	00813083          	ld	ra,8(sp)
    80003404:	00800513          	li	a0,8
    80003408:	01010113          	addi	sp,sp,16
    8000340c:	00001317          	auipc	t1,0x1
    80003410:	9b430067          	jr	-1612(t1) # 80003dc0 <uartputc_sync>

0000000080003414 <consoleintr>:
    80003414:	fe010113          	addi	sp,sp,-32
    80003418:	00813823          	sd	s0,16(sp)
    8000341c:	00913423          	sd	s1,8(sp)
    80003420:	01213023          	sd	s2,0(sp)
    80003424:	00113c23          	sd	ra,24(sp)
    80003428:	02010413          	addi	s0,sp,32
    8000342c:	00004917          	auipc	s2,0x4
    80003430:	e1c90913          	addi	s2,s2,-484 # 80007248 <cons>
    80003434:	00050493          	mv	s1,a0
    80003438:	00090513          	mv	a0,s2
    8000343c:	00001097          	auipc	ra,0x1
    80003440:	e40080e7          	jalr	-448(ra) # 8000427c <acquire>
    80003444:	02048c63          	beqz	s1,8000347c <consoleintr+0x68>
    80003448:	0a092783          	lw	a5,160(s2)
    8000344c:	09892703          	lw	a4,152(s2)
    80003450:	07f00693          	li	a3,127
    80003454:	40e7873b          	subw	a4,a5,a4
    80003458:	02e6e263          	bltu	a3,a4,8000347c <consoleintr+0x68>
    8000345c:	00d00713          	li	a4,13
    80003460:	04e48063          	beq	s1,a4,800034a0 <consoleintr+0x8c>
    80003464:	07f7f713          	andi	a4,a5,127
    80003468:	00e90733          	add	a4,s2,a4
    8000346c:	0017879b          	addiw	a5,a5,1
    80003470:	0af92023          	sw	a5,160(s2)
    80003474:	00970c23          	sb	s1,24(a4)
    80003478:	08f92e23          	sw	a5,156(s2)
    8000347c:	01013403          	ld	s0,16(sp)
    80003480:	01813083          	ld	ra,24(sp)
    80003484:	00813483          	ld	s1,8(sp)
    80003488:	00013903          	ld	s2,0(sp)
    8000348c:	00004517          	auipc	a0,0x4
    80003490:	dbc50513          	addi	a0,a0,-580 # 80007248 <cons>
    80003494:	02010113          	addi	sp,sp,32
    80003498:	00001317          	auipc	t1,0x1
    8000349c:	eb030067          	jr	-336(t1) # 80004348 <release>
    800034a0:	00a00493          	li	s1,10
    800034a4:	fc1ff06f          	j	80003464 <consoleintr+0x50>

00000000800034a8 <consoleinit>:
    800034a8:	fe010113          	addi	sp,sp,-32
    800034ac:	00113c23          	sd	ra,24(sp)
    800034b0:	00813823          	sd	s0,16(sp)
    800034b4:	00913423          	sd	s1,8(sp)
    800034b8:	02010413          	addi	s0,sp,32
    800034bc:	00004497          	auipc	s1,0x4
    800034c0:	d8c48493          	addi	s1,s1,-628 # 80007248 <cons>
    800034c4:	00048513          	mv	a0,s1
    800034c8:	00002597          	auipc	a1,0x2
    800034cc:	ee058593          	addi	a1,a1,-288 # 800053a8 <_ZTV9Semaphore+0x148>
    800034d0:	00001097          	auipc	ra,0x1
    800034d4:	d88080e7          	jalr	-632(ra) # 80004258 <initlock>
    800034d8:	00000097          	auipc	ra,0x0
    800034dc:	7ac080e7          	jalr	1964(ra) # 80003c84 <uartinit>
    800034e0:	01813083          	ld	ra,24(sp)
    800034e4:	01013403          	ld	s0,16(sp)
    800034e8:	00000797          	auipc	a5,0x0
    800034ec:	d9c78793          	addi	a5,a5,-612 # 80003284 <consoleread>
    800034f0:	0af4bc23          	sd	a5,184(s1)
    800034f4:	00000797          	auipc	a5,0x0
    800034f8:	cec78793          	addi	a5,a5,-788 # 800031e0 <consolewrite>
    800034fc:	0cf4b023          	sd	a5,192(s1)
    80003500:	00813483          	ld	s1,8(sp)
    80003504:	02010113          	addi	sp,sp,32
    80003508:	00008067          	ret

000000008000350c <console_read>:
    8000350c:	ff010113          	addi	sp,sp,-16
    80003510:	00813423          	sd	s0,8(sp)
    80003514:	01010413          	addi	s0,sp,16
    80003518:	00813403          	ld	s0,8(sp)
    8000351c:	00004317          	auipc	t1,0x4
    80003520:	de433303          	ld	t1,-540(t1) # 80007300 <devsw+0x10>
    80003524:	01010113          	addi	sp,sp,16
    80003528:	00030067          	jr	t1

000000008000352c <console_write>:
    8000352c:	ff010113          	addi	sp,sp,-16
    80003530:	00813423          	sd	s0,8(sp)
    80003534:	01010413          	addi	s0,sp,16
    80003538:	00813403          	ld	s0,8(sp)
    8000353c:	00004317          	auipc	t1,0x4
    80003540:	dcc33303          	ld	t1,-564(t1) # 80007308 <devsw+0x18>
    80003544:	01010113          	addi	sp,sp,16
    80003548:	00030067          	jr	t1

000000008000354c <panic>:
    8000354c:	fe010113          	addi	sp,sp,-32
    80003550:	00113c23          	sd	ra,24(sp)
    80003554:	00813823          	sd	s0,16(sp)
    80003558:	00913423          	sd	s1,8(sp)
    8000355c:	02010413          	addi	s0,sp,32
    80003560:	00050493          	mv	s1,a0
    80003564:	00002517          	auipc	a0,0x2
    80003568:	e4c50513          	addi	a0,a0,-436 # 800053b0 <_ZTV9Semaphore+0x150>
    8000356c:	00004797          	auipc	a5,0x4
    80003570:	e207ae23          	sw	zero,-452(a5) # 800073a8 <pr+0x18>
    80003574:	00000097          	auipc	ra,0x0
    80003578:	034080e7          	jalr	52(ra) # 800035a8 <__printf>
    8000357c:	00048513          	mv	a0,s1
    80003580:	00000097          	auipc	ra,0x0
    80003584:	028080e7          	jalr	40(ra) # 800035a8 <__printf>
    80003588:	00002517          	auipc	a0,0x2
    8000358c:	e0850513          	addi	a0,a0,-504 # 80005390 <_ZTV9Semaphore+0x130>
    80003590:	00000097          	auipc	ra,0x0
    80003594:	018080e7          	jalr	24(ra) # 800035a8 <__printf>
    80003598:	00100793          	li	a5,1
    8000359c:	00003717          	auipc	a4,0x3
    800035a0:	baf72223          	sw	a5,-1116(a4) # 80006140 <panicked>
    800035a4:	0000006f          	j	800035a4 <panic+0x58>

00000000800035a8 <__printf>:
    800035a8:	f3010113          	addi	sp,sp,-208
    800035ac:	08813023          	sd	s0,128(sp)
    800035b0:	07313423          	sd	s3,104(sp)
    800035b4:	09010413          	addi	s0,sp,144
    800035b8:	05813023          	sd	s8,64(sp)
    800035bc:	08113423          	sd	ra,136(sp)
    800035c0:	06913c23          	sd	s1,120(sp)
    800035c4:	07213823          	sd	s2,112(sp)
    800035c8:	07413023          	sd	s4,96(sp)
    800035cc:	05513c23          	sd	s5,88(sp)
    800035d0:	05613823          	sd	s6,80(sp)
    800035d4:	05713423          	sd	s7,72(sp)
    800035d8:	03913c23          	sd	s9,56(sp)
    800035dc:	03a13823          	sd	s10,48(sp)
    800035e0:	03b13423          	sd	s11,40(sp)
    800035e4:	00004317          	auipc	t1,0x4
    800035e8:	dac30313          	addi	t1,t1,-596 # 80007390 <pr>
    800035ec:	01832c03          	lw	s8,24(t1)
    800035f0:	00b43423          	sd	a1,8(s0)
    800035f4:	00c43823          	sd	a2,16(s0)
    800035f8:	00d43c23          	sd	a3,24(s0)
    800035fc:	02e43023          	sd	a4,32(s0)
    80003600:	02f43423          	sd	a5,40(s0)
    80003604:	03043823          	sd	a6,48(s0)
    80003608:	03143c23          	sd	a7,56(s0)
    8000360c:	00050993          	mv	s3,a0
    80003610:	4a0c1663          	bnez	s8,80003abc <__printf+0x514>
    80003614:	60098c63          	beqz	s3,80003c2c <__printf+0x684>
    80003618:	0009c503          	lbu	a0,0(s3)
    8000361c:	00840793          	addi	a5,s0,8
    80003620:	f6f43c23          	sd	a5,-136(s0)
    80003624:	00000493          	li	s1,0
    80003628:	22050063          	beqz	a0,80003848 <__printf+0x2a0>
    8000362c:	00002a37          	lui	s4,0x2
    80003630:	00018ab7          	lui	s5,0x18
    80003634:	000f4b37          	lui	s6,0xf4
    80003638:	00989bb7          	lui	s7,0x989
    8000363c:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80003640:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80003644:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80003648:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    8000364c:	00148c9b          	addiw	s9,s1,1
    80003650:	02500793          	li	a5,37
    80003654:	01998933          	add	s2,s3,s9
    80003658:	38f51263          	bne	a0,a5,800039dc <__printf+0x434>
    8000365c:	00094783          	lbu	a5,0(s2)
    80003660:	00078c9b          	sext.w	s9,a5
    80003664:	1e078263          	beqz	a5,80003848 <__printf+0x2a0>
    80003668:	0024849b          	addiw	s1,s1,2
    8000366c:	07000713          	li	a4,112
    80003670:	00998933          	add	s2,s3,s1
    80003674:	38e78a63          	beq	a5,a4,80003a08 <__printf+0x460>
    80003678:	20f76863          	bltu	a4,a5,80003888 <__printf+0x2e0>
    8000367c:	42a78863          	beq	a5,a0,80003aac <__printf+0x504>
    80003680:	06400713          	li	a4,100
    80003684:	40e79663          	bne	a5,a4,80003a90 <__printf+0x4e8>
    80003688:	f7843783          	ld	a5,-136(s0)
    8000368c:	0007a603          	lw	a2,0(a5)
    80003690:	00878793          	addi	a5,a5,8
    80003694:	f6f43c23          	sd	a5,-136(s0)
    80003698:	42064a63          	bltz	a2,80003acc <__printf+0x524>
    8000369c:	00a00713          	li	a4,10
    800036a0:	02e677bb          	remuw	a5,a2,a4
    800036a4:	00002d97          	auipc	s11,0x2
    800036a8:	d34d8d93          	addi	s11,s11,-716 # 800053d8 <digits>
    800036ac:	00900593          	li	a1,9
    800036b0:	0006051b          	sext.w	a0,a2
    800036b4:	00000c93          	li	s9,0
    800036b8:	02079793          	slli	a5,a5,0x20
    800036bc:	0207d793          	srli	a5,a5,0x20
    800036c0:	00fd87b3          	add	a5,s11,a5
    800036c4:	0007c783          	lbu	a5,0(a5)
    800036c8:	02e656bb          	divuw	a3,a2,a4
    800036cc:	f8f40023          	sb	a5,-128(s0)
    800036d0:	14c5d863          	bge	a1,a2,80003820 <__printf+0x278>
    800036d4:	06300593          	li	a1,99
    800036d8:	00100c93          	li	s9,1
    800036dc:	02e6f7bb          	remuw	a5,a3,a4
    800036e0:	02079793          	slli	a5,a5,0x20
    800036e4:	0207d793          	srli	a5,a5,0x20
    800036e8:	00fd87b3          	add	a5,s11,a5
    800036ec:	0007c783          	lbu	a5,0(a5)
    800036f0:	02e6d73b          	divuw	a4,a3,a4
    800036f4:	f8f400a3          	sb	a5,-127(s0)
    800036f8:	12a5f463          	bgeu	a1,a0,80003820 <__printf+0x278>
    800036fc:	00a00693          	li	a3,10
    80003700:	00900593          	li	a1,9
    80003704:	02d777bb          	remuw	a5,a4,a3
    80003708:	02079793          	slli	a5,a5,0x20
    8000370c:	0207d793          	srli	a5,a5,0x20
    80003710:	00fd87b3          	add	a5,s11,a5
    80003714:	0007c503          	lbu	a0,0(a5)
    80003718:	02d757bb          	divuw	a5,a4,a3
    8000371c:	f8a40123          	sb	a0,-126(s0)
    80003720:	48e5f263          	bgeu	a1,a4,80003ba4 <__printf+0x5fc>
    80003724:	06300513          	li	a0,99
    80003728:	02d7f5bb          	remuw	a1,a5,a3
    8000372c:	02059593          	slli	a1,a1,0x20
    80003730:	0205d593          	srli	a1,a1,0x20
    80003734:	00bd85b3          	add	a1,s11,a1
    80003738:	0005c583          	lbu	a1,0(a1)
    8000373c:	02d7d7bb          	divuw	a5,a5,a3
    80003740:	f8b401a3          	sb	a1,-125(s0)
    80003744:	48e57263          	bgeu	a0,a4,80003bc8 <__printf+0x620>
    80003748:	3e700513          	li	a0,999
    8000374c:	02d7f5bb          	remuw	a1,a5,a3
    80003750:	02059593          	slli	a1,a1,0x20
    80003754:	0205d593          	srli	a1,a1,0x20
    80003758:	00bd85b3          	add	a1,s11,a1
    8000375c:	0005c583          	lbu	a1,0(a1)
    80003760:	02d7d7bb          	divuw	a5,a5,a3
    80003764:	f8b40223          	sb	a1,-124(s0)
    80003768:	46e57663          	bgeu	a0,a4,80003bd4 <__printf+0x62c>
    8000376c:	02d7f5bb          	remuw	a1,a5,a3
    80003770:	02059593          	slli	a1,a1,0x20
    80003774:	0205d593          	srli	a1,a1,0x20
    80003778:	00bd85b3          	add	a1,s11,a1
    8000377c:	0005c583          	lbu	a1,0(a1)
    80003780:	02d7d7bb          	divuw	a5,a5,a3
    80003784:	f8b402a3          	sb	a1,-123(s0)
    80003788:	46ea7863          	bgeu	s4,a4,80003bf8 <__printf+0x650>
    8000378c:	02d7f5bb          	remuw	a1,a5,a3
    80003790:	02059593          	slli	a1,a1,0x20
    80003794:	0205d593          	srli	a1,a1,0x20
    80003798:	00bd85b3          	add	a1,s11,a1
    8000379c:	0005c583          	lbu	a1,0(a1)
    800037a0:	02d7d7bb          	divuw	a5,a5,a3
    800037a4:	f8b40323          	sb	a1,-122(s0)
    800037a8:	3eeaf863          	bgeu	s5,a4,80003b98 <__printf+0x5f0>
    800037ac:	02d7f5bb          	remuw	a1,a5,a3
    800037b0:	02059593          	slli	a1,a1,0x20
    800037b4:	0205d593          	srli	a1,a1,0x20
    800037b8:	00bd85b3          	add	a1,s11,a1
    800037bc:	0005c583          	lbu	a1,0(a1)
    800037c0:	02d7d7bb          	divuw	a5,a5,a3
    800037c4:	f8b403a3          	sb	a1,-121(s0)
    800037c8:	42eb7e63          	bgeu	s6,a4,80003c04 <__printf+0x65c>
    800037cc:	02d7f5bb          	remuw	a1,a5,a3
    800037d0:	02059593          	slli	a1,a1,0x20
    800037d4:	0205d593          	srli	a1,a1,0x20
    800037d8:	00bd85b3          	add	a1,s11,a1
    800037dc:	0005c583          	lbu	a1,0(a1)
    800037e0:	02d7d7bb          	divuw	a5,a5,a3
    800037e4:	f8b40423          	sb	a1,-120(s0)
    800037e8:	42ebfc63          	bgeu	s7,a4,80003c20 <__printf+0x678>
    800037ec:	02079793          	slli	a5,a5,0x20
    800037f0:	0207d793          	srli	a5,a5,0x20
    800037f4:	00fd8db3          	add	s11,s11,a5
    800037f8:	000dc703          	lbu	a4,0(s11)
    800037fc:	00a00793          	li	a5,10
    80003800:	00900c93          	li	s9,9
    80003804:	f8e404a3          	sb	a4,-119(s0)
    80003808:	00065c63          	bgez	a2,80003820 <__printf+0x278>
    8000380c:	f9040713          	addi	a4,s0,-112
    80003810:	00f70733          	add	a4,a4,a5
    80003814:	02d00693          	li	a3,45
    80003818:	fed70823          	sb	a3,-16(a4)
    8000381c:	00078c93          	mv	s9,a5
    80003820:	f8040793          	addi	a5,s0,-128
    80003824:	01978cb3          	add	s9,a5,s9
    80003828:	f7f40d13          	addi	s10,s0,-129
    8000382c:	000cc503          	lbu	a0,0(s9)
    80003830:	fffc8c93          	addi	s9,s9,-1
    80003834:	00000097          	auipc	ra,0x0
    80003838:	b90080e7          	jalr	-1136(ra) # 800033c4 <consputc>
    8000383c:	ffac98e3          	bne	s9,s10,8000382c <__printf+0x284>
    80003840:	00094503          	lbu	a0,0(s2)
    80003844:	e00514e3          	bnez	a0,8000364c <__printf+0xa4>
    80003848:	1a0c1663          	bnez	s8,800039f4 <__printf+0x44c>
    8000384c:	08813083          	ld	ra,136(sp)
    80003850:	08013403          	ld	s0,128(sp)
    80003854:	07813483          	ld	s1,120(sp)
    80003858:	07013903          	ld	s2,112(sp)
    8000385c:	06813983          	ld	s3,104(sp)
    80003860:	06013a03          	ld	s4,96(sp)
    80003864:	05813a83          	ld	s5,88(sp)
    80003868:	05013b03          	ld	s6,80(sp)
    8000386c:	04813b83          	ld	s7,72(sp)
    80003870:	04013c03          	ld	s8,64(sp)
    80003874:	03813c83          	ld	s9,56(sp)
    80003878:	03013d03          	ld	s10,48(sp)
    8000387c:	02813d83          	ld	s11,40(sp)
    80003880:	0d010113          	addi	sp,sp,208
    80003884:	00008067          	ret
    80003888:	07300713          	li	a4,115
    8000388c:	1ce78a63          	beq	a5,a4,80003a60 <__printf+0x4b8>
    80003890:	07800713          	li	a4,120
    80003894:	1ee79e63          	bne	a5,a4,80003a90 <__printf+0x4e8>
    80003898:	f7843783          	ld	a5,-136(s0)
    8000389c:	0007a703          	lw	a4,0(a5)
    800038a0:	00878793          	addi	a5,a5,8
    800038a4:	f6f43c23          	sd	a5,-136(s0)
    800038a8:	28074263          	bltz	a4,80003b2c <__printf+0x584>
    800038ac:	00002d97          	auipc	s11,0x2
    800038b0:	b2cd8d93          	addi	s11,s11,-1236 # 800053d8 <digits>
    800038b4:	00f77793          	andi	a5,a4,15
    800038b8:	00fd87b3          	add	a5,s11,a5
    800038bc:	0007c683          	lbu	a3,0(a5)
    800038c0:	00f00613          	li	a2,15
    800038c4:	0007079b          	sext.w	a5,a4
    800038c8:	f8d40023          	sb	a3,-128(s0)
    800038cc:	0047559b          	srliw	a1,a4,0x4
    800038d0:	0047569b          	srliw	a3,a4,0x4
    800038d4:	00000c93          	li	s9,0
    800038d8:	0ee65063          	bge	a2,a4,800039b8 <__printf+0x410>
    800038dc:	00f6f693          	andi	a3,a3,15
    800038e0:	00dd86b3          	add	a3,s11,a3
    800038e4:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    800038e8:	0087d79b          	srliw	a5,a5,0x8
    800038ec:	00100c93          	li	s9,1
    800038f0:	f8d400a3          	sb	a3,-127(s0)
    800038f4:	0cb67263          	bgeu	a2,a1,800039b8 <__printf+0x410>
    800038f8:	00f7f693          	andi	a3,a5,15
    800038fc:	00dd86b3          	add	a3,s11,a3
    80003900:	0006c583          	lbu	a1,0(a3)
    80003904:	00f00613          	li	a2,15
    80003908:	0047d69b          	srliw	a3,a5,0x4
    8000390c:	f8b40123          	sb	a1,-126(s0)
    80003910:	0047d593          	srli	a1,a5,0x4
    80003914:	28f67e63          	bgeu	a2,a5,80003bb0 <__printf+0x608>
    80003918:	00f6f693          	andi	a3,a3,15
    8000391c:	00dd86b3          	add	a3,s11,a3
    80003920:	0006c503          	lbu	a0,0(a3)
    80003924:	0087d813          	srli	a6,a5,0x8
    80003928:	0087d69b          	srliw	a3,a5,0x8
    8000392c:	f8a401a3          	sb	a0,-125(s0)
    80003930:	28b67663          	bgeu	a2,a1,80003bbc <__printf+0x614>
    80003934:	00f6f693          	andi	a3,a3,15
    80003938:	00dd86b3          	add	a3,s11,a3
    8000393c:	0006c583          	lbu	a1,0(a3)
    80003940:	00c7d513          	srli	a0,a5,0xc
    80003944:	00c7d69b          	srliw	a3,a5,0xc
    80003948:	f8b40223          	sb	a1,-124(s0)
    8000394c:	29067a63          	bgeu	a2,a6,80003be0 <__printf+0x638>
    80003950:	00f6f693          	andi	a3,a3,15
    80003954:	00dd86b3          	add	a3,s11,a3
    80003958:	0006c583          	lbu	a1,0(a3)
    8000395c:	0107d813          	srli	a6,a5,0x10
    80003960:	0107d69b          	srliw	a3,a5,0x10
    80003964:	f8b402a3          	sb	a1,-123(s0)
    80003968:	28a67263          	bgeu	a2,a0,80003bec <__printf+0x644>
    8000396c:	00f6f693          	andi	a3,a3,15
    80003970:	00dd86b3          	add	a3,s11,a3
    80003974:	0006c683          	lbu	a3,0(a3)
    80003978:	0147d79b          	srliw	a5,a5,0x14
    8000397c:	f8d40323          	sb	a3,-122(s0)
    80003980:	21067663          	bgeu	a2,a6,80003b8c <__printf+0x5e4>
    80003984:	02079793          	slli	a5,a5,0x20
    80003988:	0207d793          	srli	a5,a5,0x20
    8000398c:	00fd8db3          	add	s11,s11,a5
    80003990:	000dc683          	lbu	a3,0(s11)
    80003994:	00800793          	li	a5,8
    80003998:	00700c93          	li	s9,7
    8000399c:	f8d403a3          	sb	a3,-121(s0)
    800039a0:	00075c63          	bgez	a4,800039b8 <__printf+0x410>
    800039a4:	f9040713          	addi	a4,s0,-112
    800039a8:	00f70733          	add	a4,a4,a5
    800039ac:	02d00693          	li	a3,45
    800039b0:	fed70823          	sb	a3,-16(a4)
    800039b4:	00078c93          	mv	s9,a5
    800039b8:	f8040793          	addi	a5,s0,-128
    800039bc:	01978cb3          	add	s9,a5,s9
    800039c0:	f7f40d13          	addi	s10,s0,-129
    800039c4:	000cc503          	lbu	a0,0(s9)
    800039c8:	fffc8c93          	addi	s9,s9,-1
    800039cc:	00000097          	auipc	ra,0x0
    800039d0:	9f8080e7          	jalr	-1544(ra) # 800033c4 <consputc>
    800039d4:	ff9d18e3          	bne	s10,s9,800039c4 <__printf+0x41c>
    800039d8:	0100006f          	j	800039e8 <__printf+0x440>
    800039dc:	00000097          	auipc	ra,0x0
    800039e0:	9e8080e7          	jalr	-1560(ra) # 800033c4 <consputc>
    800039e4:	000c8493          	mv	s1,s9
    800039e8:	00094503          	lbu	a0,0(s2)
    800039ec:	c60510e3          	bnez	a0,8000364c <__printf+0xa4>
    800039f0:	e40c0ee3          	beqz	s8,8000384c <__printf+0x2a4>
    800039f4:	00004517          	auipc	a0,0x4
    800039f8:	99c50513          	addi	a0,a0,-1636 # 80007390 <pr>
    800039fc:	00001097          	auipc	ra,0x1
    80003a00:	94c080e7          	jalr	-1716(ra) # 80004348 <release>
    80003a04:	e49ff06f          	j	8000384c <__printf+0x2a4>
    80003a08:	f7843783          	ld	a5,-136(s0)
    80003a0c:	03000513          	li	a0,48
    80003a10:	01000d13          	li	s10,16
    80003a14:	00878713          	addi	a4,a5,8
    80003a18:	0007bc83          	ld	s9,0(a5)
    80003a1c:	f6e43c23          	sd	a4,-136(s0)
    80003a20:	00000097          	auipc	ra,0x0
    80003a24:	9a4080e7          	jalr	-1628(ra) # 800033c4 <consputc>
    80003a28:	07800513          	li	a0,120
    80003a2c:	00000097          	auipc	ra,0x0
    80003a30:	998080e7          	jalr	-1640(ra) # 800033c4 <consputc>
    80003a34:	00002d97          	auipc	s11,0x2
    80003a38:	9a4d8d93          	addi	s11,s11,-1628 # 800053d8 <digits>
    80003a3c:	03ccd793          	srli	a5,s9,0x3c
    80003a40:	00fd87b3          	add	a5,s11,a5
    80003a44:	0007c503          	lbu	a0,0(a5)
    80003a48:	fffd0d1b          	addiw	s10,s10,-1
    80003a4c:	004c9c93          	slli	s9,s9,0x4
    80003a50:	00000097          	auipc	ra,0x0
    80003a54:	974080e7          	jalr	-1676(ra) # 800033c4 <consputc>
    80003a58:	fe0d12e3          	bnez	s10,80003a3c <__printf+0x494>
    80003a5c:	f8dff06f          	j	800039e8 <__printf+0x440>
    80003a60:	f7843783          	ld	a5,-136(s0)
    80003a64:	0007bc83          	ld	s9,0(a5)
    80003a68:	00878793          	addi	a5,a5,8
    80003a6c:	f6f43c23          	sd	a5,-136(s0)
    80003a70:	000c9a63          	bnez	s9,80003a84 <__printf+0x4dc>
    80003a74:	1080006f          	j	80003b7c <__printf+0x5d4>
    80003a78:	001c8c93          	addi	s9,s9,1
    80003a7c:	00000097          	auipc	ra,0x0
    80003a80:	948080e7          	jalr	-1720(ra) # 800033c4 <consputc>
    80003a84:	000cc503          	lbu	a0,0(s9)
    80003a88:	fe0518e3          	bnez	a0,80003a78 <__printf+0x4d0>
    80003a8c:	f5dff06f          	j	800039e8 <__printf+0x440>
    80003a90:	02500513          	li	a0,37
    80003a94:	00000097          	auipc	ra,0x0
    80003a98:	930080e7          	jalr	-1744(ra) # 800033c4 <consputc>
    80003a9c:	000c8513          	mv	a0,s9
    80003aa0:	00000097          	auipc	ra,0x0
    80003aa4:	924080e7          	jalr	-1756(ra) # 800033c4 <consputc>
    80003aa8:	f41ff06f          	j	800039e8 <__printf+0x440>
    80003aac:	02500513          	li	a0,37
    80003ab0:	00000097          	auipc	ra,0x0
    80003ab4:	914080e7          	jalr	-1772(ra) # 800033c4 <consputc>
    80003ab8:	f31ff06f          	j	800039e8 <__printf+0x440>
    80003abc:	00030513          	mv	a0,t1
    80003ac0:	00000097          	auipc	ra,0x0
    80003ac4:	7bc080e7          	jalr	1980(ra) # 8000427c <acquire>
    80003ac8:	b4dff06f          	j	80003614 <__printf+0x6c>
    80003acc:	40c0053b          	negw	a0,a2
    80003ad0:	00a00713          	li	a4,10
    80003ad4:	02e576bb          	remuw	a3,a0,a4
    80003ad8:	00002d97          	auipc	s11,0x2
    80003adc:	900d8d93          	addi	s11,s11,-1792 # 800053d8 <digits>
    80003ae0:	ff700593          	li	a1,-9
    80003ae4:	02069693          	slli	a3,a3,0x20
    80003ae8:	0206d693          	srli	a3,a3,0x20
    80003aec:	00dd86b3          	add	a3,s11,a3
    80003af0:	0006c683          	lbu	a3,0(a3)
    80003af4:	02e557bb          	divuw	a5,a0,a4
    80003af8:	f8d40023          	sb	a3,-128(s0)
    80003afc:	10b65e63          	bge	a2,a1,80003c18 <__printf+0x670>
    80003b00:	06300593          	li	a1,99
    80003b04:	02e7f6bb          	remuw	a3,a5,a4
    80003b08:	02069693          	slli	a3,a3,0x20
    80003b0c:	0206d693          	srli	a3,a3,0x20
    80003b10:	00dd86b3          	add	a3,s11,a3
    80003b14:	0006c683          	lbu	a3,0(a3)
    80003b18:	02e7d73b          	divuw	a4,a5,a4
    80003b1c:	00200793          	li	a5,2
    80003b20:	f8d400a3          	sb	a3,-127(s0)
    80003b24:	bca5ece3          	bltu	a1,a0,800036fc <__printf+0x154>
    80003b28:	ce5ff06f          	j	8000380c <__printf+0x264>
    80003b2c:	40e007bb          	negw	a5,a4
    80003b30:	00002d97          	auipc	s11,0x2
    80003b34:	8a8d8d93          	addi	s11,s11,-1880 # 800053d8 <digits>
    80003b38:	00f7f693          	andi	a3,a5,15
    80003b3c:	00dd86b3          	add	a3,s11,a3
    80003b40:	0006c583          	lbu	a1,0(a3)
    80003b44:	ff100613          	li	a2,-15
    80003b48:	0047d69b          	srliw	a3,a5,0x4
    80003b4c:	f8b40023          	sb	a1,-128(s0)
    80003b50:	0047d59b          	srliw	a1,a5,0x4
    80003b54:	0ac75e63          	bge	a4,a2,80003c10 <__printf+0x668>
    80003b58:	00f6f693          	andi	a3,a3,15
    80003b5c:	00dd86b3          	add	a3,s11,a3
    80003b60:	0006c603          	lbu	a2,0(a3)
    80003b64:	00f00693          	li	a3,15
    80003b68:	0087d79b          	srliw	a5,a5,0x8
    80003b6c:	f8c400a3          	sb	a2,-127(s0)
    80003b70:	d8b6e4e3          	bltu	a3,a1,800038f8 <__printf+0x350>
    80003b74:	00200793          	li	a5,2
    80003b78:	e2dff06f          	j	800039a4 <__printf+0x3fc>
    80003b7c:	00002c97          	auipc	s9,0x2
    80003b80:	83cc8c93          	addi	s9,s9,-1988 # 800053b8 <_ZTV9Semaphore+0x158>
    80003b84:	02800513          	li	a0,40
    80003b88:	ef1ff06f          	j	80003a78 <__printf+0x4d0>
    80003b8c:	00700793          	li	a5,7
    80003b90:	00600c93          	li	s9,6
    80003b94:	e0dff06f          	j	800039a0 <__printf+0x3f8>
    80003b98:	00700793          	li	a5,7
    80003b9c:	00600c93          	li	s9,6
    80003ba0:	c69ff06f          	j	80003808 <__printf+0x260>
    80003ba4:	00300793          	li	a5,3
    80003ba8:	00200c93          	li	s9,2
    80003bac:	c5dff06f          	j	80003808 <__printf+0x260>
    80003bb0:	00300793          	li	a5,3
    80003bb4:	00200c93          	li	s9,2
    80003bb8:	de9ff06f          	j	800039a0 <__printf+0x3f8>
    80003bbc:	00400793          	li	a5,4
    80003bc0:	00300c93          	li	s9,3
    80003bc4:	dddff06f          	j	800039a0 <__printf+0x3f8>
    80003bc8:	00400793          	li	a5,4
    80003bcc:	00300c93          	li	s9,3
    80003bd0:	c39ff06f          	j	80003808 <__printf+0x260>
    80003bd4:	00500793          	li	a5,5
    80003bd8:	00400c93          	li	s9,4
    80003bdc:	c2dff06f          	j	80003808 <__printf+0x260>
    80003be0:	00500793          	li	a5,5
    80003be4:	00400c93          	li	s9,4
    80003be8:	db9ff06f          	j	800039a0 <__printf+0x3f8>
    80003bec:	00600793          	li	a5,6
    80003bf0:	00500c93          	li	s9,5
    80003bf4:	dadff06f          	j	800039a0 <__printf+0x3f8>
    80003bf8:	00600793          	li	a5,6
    80003bfc:	00500c93          	li	s9,5
    80003c00:	c09ff06f          	j	80003808 <__printf+0x260>
    80003c04:	00800793          	li	a5,8
    80003c08:	00700c93          	li	s9,7
    80003c0c:	bfdff06f          	j	80003808 <__printf+0x260>
    80003c10:	00100793          	li	a5,1
    80003c14:	d91ff06f          	j	800039a4 <__printf+0x3fc>
    80003c18:	00100793          	li	a5,1
    80003c1c:	bf1ff06f          	j	8000380c <__printf+0x264>
    80003c20:	00900793          	li	a5,9
    80003c24:	00800c93          	li	s9,8
    80003c28:	be1ff06f          	j	80003808 <__printf+0x260>
    80003c2c:	00001517          	auipc	a0,0x1
    80003c30:	79450513          	addi	a0,a0,1940 # 800053c0 <_ZTV9Semaphore+0x160>
    80003c34:	00000097          	auipc	ra,0x0
    80003c38:	918080e7          	jalr	-1768(ra) # 8000354c <panic>

0000000080003c3c <printfinit>:
    80003c3c:	fe010113          	addi	sp,sp,-32
    80003c40:	00813823          	sd	s0,16(sp)
    80003c44:	00913423          	sd	s1,8(sp)
    80003c48:	00113c23          	sd	ra,24(sp)
    80003c4c:	02010413          	addi	s0,sp,32
    80003c50:	00003497          	auipc	s1,0x3
    80003c54:	74048493          	addi	s1,s1,1856 # 80007390 <pr>
    80003c58:	00048513          	mv	a0,s1
    80003c5c:	00001597          	auipc	a1,0x1
    80003c60:	77458593          	addi	a1,a1,1908 # 800053d0 <_ZTV9Semaphore+0x170>
    80003c64:	00000097          	auipc	ra,0x0
    80003c68:	5f4080e7          	jalr	1524(ra) # 80004258 <initlock>
    80003c6c:	01813083          	ld	ra,24(sp)
    80003c70:	01013403          	ld	s0,16(sp)
    80003c74:	0004ac23          	sw	zero,24(s1)
    80003c78:	00813483          	ld	s1,8(sp)
    80003c7c:	02010113          	addi	sp,sp,32
    80003c80:	00008067          	ret

0000000080003c84 <uartinit>:
    80003c84:	ff010113          	addi	sp,sp,-16
    80003c88:	00813423          	sd	s0,8(sp)
    80003c8c:	01010413          	addi	s0,sp,16
    80003c90:	100007b7          	lui	a5,0x10000
    80003c94:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    80003c98:	f8000713          	li	a4,-128
    80003c9c:	00e781a3          	sb	a4,3(a5)
    80003ca0:	00300713          	li	a4,3
    80003ca4:	00e78023          	sb	a4,0(a5)
    80003ca8:	000780a3          	sb	zero,1(a5)
    80003cac:	00e781a3          	sb	a4,3(a5)
    80003cb0:	00700693          	li	a3,7
    80003cb4:	00d78123          	sb	a3,2(a5)
    80003cb8:	00e780a3          	sb	a4,1(a5)
    80003cbc:	00813403          	ld	s0,8(sp)
    80003cc0:	01010113          	addi	sp,sp,16
    80003cc4:	00008067          	ret

0000000080003cc8 <uartputc>:
    80003cc8:	00002797          	auipc	a5,0x2
    80003ccc:	4787a783          	lw	a5,1144(a5) # 80006140 <panicked>
    80003cd0:	00078463          	beqz	a5,80003cd8 <uartputc+0x10>
    80003cd4:	0000006f          	j	80003cd4 <uartputc+0xc>
    80003cd8:	fd010113          	addi	sp,sp,-48
    80003cdc:	02813023          	sd	s0,32(sp)
    80003ce0:	00913c23          	sd	s1,24(sp)
    80003ce4:	01213823          	sd	s2,16(sp)
    80003ce8:	01313423          	sd	s3,8(sp)
    80003cec:	02113423          	sd	ra,40(sp)
    80003cf0:	03010413          	addi	s0,sp,48
    80003cf4:	00002917          	auipc	s2,0x2
    80003cf8:	45490913          	addi	s2,s2,1108 # 80006148 <uart_tx_r>
    80003cfc:	00093783          	ld	a5,0(s2)
    80003d00:	00002497          	auipc	s1,0x2
    80003d04:	45048493          	addi	s1,s1,1104 # 80006150 <uart_tx_w>
    80003d08:	0004b703          	ld	a4,0(s1)
    80003d0c:	02078693          	addi	a3,a5,32
    80003d10:	00050993          	mv	s3,a0
    80003d14:	02e69c63          	bne	a3,a4,80003d4c <uartputc+0x84>
    80003d18:	00001097          	auipc	ra,0x1
    80003d1c:	834080e7          	jalr	-1996(ra) # 8000454c <push_on>
    80003d20:	00093783          	ld	a5,0(s2)
    80003d24:	0004b703          	ld	a4,0(s1)
    80003d28:	02078793          	addi	a5,a5,32
    80003d2c:	00e79463          	bne	a5,a4,80003d34 <uartputc+0x6c>
    80003d30:	0000006f          	j	80003d30 <uartputc+0x68>
    80003d34:	00001097          	auipc	ra,0x1
    80003d38:	88c080e7          	jalr	-1908(ra) # 800045c0 <pop_on>
    80003d3c:	00093783          	ld	a5,0(s2)
    80003d40:	0004b703          	ld	a4,0(s1)
    80003d44:	02078693          	addi	a3,a5,32
    80003d48:	fce688e3          	beq	a3,a4,80003d18 <uartputc+0x50>
    80003d4c:	01f77693          	andi	a3,a4,31
    80003d50:	00003597          	auipc	a1,0x3
    80003d54:	66058593          	addi	a1,a1,1632 # 800073b0 <uart_tx_buf>
    80003d58:	00d586b3          	add	a3,a1,a3
    80003d5c:	00170713          	addi	a4,a4,1
    80003d60:	01368023          	sb	s3,0(a3)
    80003d64:	00e4b023          	sd	a4,0(s1)
    80003d68:	10000637          	lui	a2,0x10000
    80003d6c:	02f71063          	bne	a4,a5,80003d8c <uartputc+0xc4>
    80003d70:	0340006f          	j	80003da4 <uartputc+0xdc>
    80003d74:	00074703          	lbu	a4,0(a4)
    80003d78:	00f93023          	sd	a5,0(s2)
    80003d7c:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80003d80:	00093783          	ld	a5,0(s2)
    80003d84:	0004b703          	ld	a4,0(s1)
    80003d88:	00f70e63          	beq	a4,a5,80003da4 <uartputc+0xdc>
    80003d8c:	00564683          	lbu	a3,5(a2)
    80003d90:	01f7f713          	andi	a4,a5,31
    80003d94:	00e58733          	add	a4,a1,a4
    80003d98:	0206f693          	andi	a3,a3,32
    80003d9c:	00178793          	addi	a5,a5,1
    80003da0:	fc069ae3          	bnez	a3,80003d74 <uartputc+0xac>
    80003da4:	02813083          	ld	ra,40(sp)
    80003da8:	02013403          	ld	s0,32(sp)
    80003dac:	01813483          	ld	s1,24(sp)
    80003db0:	01013903          	ld	s2,16(sp)
    80003db4:	00813983          	ld	s3,8(sp)
    80003db8:	03010113          	addi	sp,sp,48
    80003dbc:	00008067          	ret

0000000080003dc0 <uartputc_sync>:
    80003dc0:	ff010113          	addi	sp,sp,-16
    80003dc4:	00813423          	sd	s0,8(sp)
    80003dc8:	01010413          	addi	s0,sp,16
    80003dcc:	00002717          	auipc	a4,0x2
    80003dd0:	37472703          	lw	a4,884(a4) # 80006140 <panicked>
    80003dd4:	02071663          	bnez	a4,80003e00 <uartputc_sync+0x40>
    80003dd8:	00050793          	mv	a5,a0
    80003ddc:	100006b7          	lui	a3,0x10000
    80003de0:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80003de4:	02077713          	andi	a4,a4,32
    80003de8:	fe070ce3          	beqz	a4,80003de0 <uartputc_sync+0x20>
    80003dec:	0ff7f793          	andi	a5,a5,255
    80003df0:	00f68023          	sb	a5,0(a3)
    80003df4:	00813403          	ld	s0,8(sp)
    80003df8:	01010113          	addi	sp,sp,16
    80003dfc:	00008067          	ret
    80003e00:	0000006f          	j	80003e00 <uartputc_sync+0x40>

0000000080003e04 <uartstart>:
    80003e04:	ff010113          	addi	sp,sp,-16
    80003e08:	00813423          	sd	s0,8(sp)
    80003e0c:	01010413          	addi	s0,sp,16
    80003e10:	00002617          	auipc	a2,0x2
    80003e14:	33860613          	addi	a2,a2,824 # 80006148 <uart_tx_r>
    80003e18:	00002517          	auipc	a0,0x2
    80003e1c:	33850513          	addi	a0,a0,824 # 80006150 <uart_tx_w>
    80003e20:	00063783          	ld	a5,0(a2)
    80003e24:	00053703          	ld	a4,0(a0)
    80003e28:	04f70263          	beq	a4,a5,80003e6c <uartstart+0x68>
    80003e2c:	100005b7          	lui	a1,0x10000
    80003e30:	00003817          	auipc	a6,0x3
    80003e34:	58080813          	addi	a6,a6,1408 # 800073b0 <uart_tx_buf>
    80003e38:	01c0006f          	j	80003e54 <uartstart+0x50>
    80003e3c:	0006c703          	lbu	a4,0(a3)
    80003e40:	00f63023          	sd	a5,0(a2)
    80003e44:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003e48:	00063783          	ld	a5,0(a2)
    80003e4c:	00053703          	ld	a4,0(a0)
    80003e50:	00f70e63          	beq	a4,a5,80003e6c <uartstart+0x68>
    80003e54:	01f7f713          	andi	a4,a5,31
    80003e58:	00e806b3          	add	a3,a6,a4
    80003e5c:	0055c703          	lbu	a4,5(a1)
    80003e60:	00178793          	addi	a5,a5,1
    80003e64:	02077713          	andi	a4,a4,32
    80003e68:	fc071ae3          	bnez	a4,80003e3c <uartstart+0x38>
    80003e6c:	00813403          	ld	s0,8(sp)
    80003e70:	01010113          	addi	sp,sp,16
    80003e74:	00008067          	ret

0000000080003e78 <uartgetc>:
    80003e78:	ff010113          	addi	sp,sp,-16
    80003e7c:	00813423          	sd	s0,8(sp)
    80003e80:	01010413          	addi	s0,sp,16
    80003e84:	10000737          	lui	a4,0x10000
    80003e88:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    80003e8c:	0017f793          	andi	a5,a5,1
    80003e90:	00078c63          	beqz	a5,80003ea8 <uartgetc+0x30>
    80003e94:	00074503          	lbu	a0,0(a4)
    80003e98:	0ff57513          	andi	a0,a0,255
    80003e9c:	00813403          	ld	s0,8(sp)
    80003ea0:	01010113          	addi	sp,sp,16
    80003ea4:	00008067          	ret
    80003ea8:	fff00513          	li	a0,-1
    80003eac:	ff1ff06f          	j	80003e9c <uartgetc+0x24>

0000000080003eb0 <uartintr>:
    80003eb0:	100007b7          	lui	a5,0x10000
    80003eb4:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80003eb8:	0017f793          	andi	a5,a5,1
    80003ebc:	0a078463          	beqz	a5,80003f64 <uartintr+0xb4>
    80003ec0:	fe010113          	addi	sp,sp,-32
    80003ec4:	00813823          	sd	s0,16(sp)
    80003ec8:	00913423          	sd	s1,8(sp)
    80003ecc:	00113c23          	sd	ra,24(sp)
    80003ed0:	02010413          	addi	s0,sp,32
    80003ed4:	100004b7          	lui	s1,0x10000
    80003ed8:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    80003edc:	0ff57513          	andi	a0,a0,255
    80003ee0:	fffff097          	auipc	ra,0xfffff
    80003ee4:	534080e7          	jalr	1332(ra) # 80003414 <consoleintr>
    80003ee8:	0054c783          	lbu	a5,5(s1)
    80003eec:	0017f793          	andi	a5,a5,1
    80003ef0:	fe0794e3          	bnez	a5,80003ed8 <uartintr+0x28>
    80003ef4:	00002617          	auipc	a2,0x2
    80003ef8:	25460613          	addi	a2,a2,596 # 80006148 <uart_tx_r>
    80003efc:	00002517          	auipc	a0,0x2
    80003f00:	25450513          	addi	a0,a0,596 # 80006150 <uart_tx_w>
    80003f04:	00063783          	ld	a5,0(a2)
    80003f08:	00053703          	ld	a4,0(a0)
    80003f0c:	04f70263          	beq	a4,a5,80003f50 <uartintr+0xa0>
    80003f10:	100005b7          	lui	a1,0x10000
    80003f14:	00003817          	auipc	a6,0x3
    80003f18:	49c80813          	addi	a6,a6,1180 # 800073b0 <uart_tx_buf>
    80003f1c:	01c0006f          	j	80003f38 <uartintr+0x88>
    80003f20:	0006c703          	lbu	a4,0(a3)
    80003f24:	00f63023          	sd	a5,0(a2)
    80003f28:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003f2c:	00063783          	ld	a5,0(a2)
    80003f30:	00053703          	ld	a4,0(a0)
    80003f34:	00f70e63          	beq	a4,a5,80003f50 <uartintr+0xa0>
    80003f38:	01f7f713          	andi	a4,a5,31
    80003f3c:	00e806b3          	add	a3,a6,a4
    80003f40:	0055c703          	lbu	a4,5(a1)
    80003f44:	00178793          	addi	a5,a5,1
    80003f48:	02077713          	andi	a4,a4,32
    80003f4c:	fc071ae3          	bnez	a4,80003f20 <uartintr+0x70>
    80003f50:	01813083          	ld	ra,24(sp)
    80003f54:	01013403          	ld	s0,16(sp)
    80003f58:	00813483          	ld	s1,8(sp)
    80003f5c:	02010113          	addi	sp,sp,32
    80003f60:	00008067          	ret
    80003f64:	00002617          	auipc	a2,0x2
    80003f68:	1e460613          	addi	a2,a2,484 # 80006148 <uart_tx_r>
    80003f6c:	00002517          	auipc	a0,0x2
    80003f70:	1e450513          	addi	a0,a0,484 # 80006150 <uart_tx_w>
    80003f74:	00063783          	ld	a5,0(a2)
    80003f78:	00053703          	ld	a4,0(a0)
    80003f7c:	04f70263          	beq	a4,a5,80003fc0 <uartintr+0x110>
    80003f80:	100005b7          	lui	a1,0x10000
    80003f84:	00003817          	auipc	a6,0x3
    80003f88:	42c80813          	addi	a6,a6,1068 # 800073b0 <uart_tx_buf>
    80003f8c:	01c0006f          	j	80003fa8 <uartintr+0xf8>
    80003f90:	0006c703          	lbu	a4,0(a3)
    80003f94:	00f63023          	sd	a5,0(a2)
    80003f98:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80003f9c:	00063783          	ld	a5,0(a2)
    80003fa0:	00053703          	ld	a4,0(a0)
    80003fa4:	02f70063          	beq	a4,a5,80003fc4 <uartintr+0x114>
    80003fa8:	01f7f713          	andi	a4,a5,31
    80003fac:	00e806b3          	add	a3,a6,a4
    80003fb0:	0055c703          	lbu	a4,5(a1)
    80003fb4:	00178793          	addi	a5,a5,1
    80003fb8:	02077713          	andi	a4,a4,32
    80003fbc:	fc071ae3          	bnez	a4,80003f90 <uartintr+0xe0>
    80003fc0:	00008067          	ret
    80003fc4:	00008067          	ret

0000000080003fc8 <kinit>:
    80003fc8:	fc010113          	addi	sp,sp,-64
    80003fcc:	02913423          	sd	s1,40(sp)
    80003fd0:	fffff7b7          	lui	a5,0xfffff
    80003fd4:	00004497          	auipc	s1,0x4
    80003fd8:	3fb48493          	addi	s1,s1,1019 # 800083cf <end+0xfff>
    80003fdc:	02813823          	sd	s0,48(sp)
    80003fe0:	01313c23          	sd	s3,24(sp)
    80003fe4:	00f4f4b3          	and	s1,s1,a5
    80003fe8:	02113c23          	sd	ra,56(sp)
    80003fec:	03213023          	sd	s2,32(sp)
    80003ff0:	01413823          	sd	s4,16(sp)
    80003ff4:	01513423          	sd	s5,8(sp)
    80003ff8:	04010413          	addi	s0,sp,64
    80003ffc:	000017b7          	lui	a5,0x1
    80004000:	01100993          	li	s3,17
    80004004:	00f487b3          	add	a5,s1,a5
    80004008:	01b99993          	slli	s3,s3,0x1b
    8000400c:	06f9e063          	bltu	s3,a5,8000406c <kinit+0xa4>
    80004010:	00003a97          	auipc	s5,0x3
    80004014:	3c0a8a93          	addi	s5,s5,960 # 800073d0 <end>
    80004018:	0754ec63          	bltu	s1,s5,80004090 <kinit+0xc8>
    8000401c:	0734fa63          	bgeu	s1,s3,80004090 <kinit+0xc8>
    80004020:	00088a37          	lui	s4,0x88
    80004024:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80004028:	00002917          	auipc	s2,0x2
    8000402c:	13090913          	addi	s2,s2,304 # 80006158 <kmem>
    80004030:	00ca1a13          	slli	s4,s4,0xc
    80004034:	0140006f          	j	80004048 <kinit+0x80>
    80004038:	000017b7          	lui	a5,0x1
    8000403c:	00f484b3          	add	s1,s1,a5
    80004040:	0554e863          	bltu	s1,s5,80004090 <kinit+0xc8>
    80004044:	0534f663          	bgeu	s1,s3,80004090 <kinit+0xc8>
    80004048:	00001637          	lui	a2,0x1
    8000404c:	00100593          	li	a1,1
    80004050:	00048513          	mv	a0,s1
    80004054:	00000097          	auipc	ra,0x0
    80004058:	5e4080e7          	jalr	1508(ra) # 80004638 <__memset>
    8000405c:	00093783          	ld	a5,0(s2)
    80004060:	00f4b023          	sd	a5,0(s1)
    80004064:	00993023          	sd	s1,0(s2)
    80004068:	fd4498e3          	bne	s1,s4,80004038 <kinit+0x70>
    8000406c:	03813083          	ld	ra,56(sp)
    80004070:	03013403          	ld	s0,48(sp)
    80004074:	02813483          	ld	s1,40(sp)
    80004078:	02013903          	ld	s2,32(sp)
    8000407c:	01813983          	ld	s3,24(sp)
    80004080:	01013a03          	ld	s4,16(sp)
    80004084:	00813a83          	ld	s5,8(sp)
    80004088:	04010113          	addi	sp,sp,64
    8000408c:	00008067          	ret
    80004090:	00001517          	auipc	a0,0x1
    80004094:	36050513          	addi	a0,a0,864 # 800053f0 <digits+0x18>
    80004098:	fffff097          	auipc	ra,0xfffff
    8000409c:	4b4080e7          	jalr	1204(ra) # 8000354c <panic>

00000000800040a0 <freerange>:
    800040a0:	fc010113          	addi	sp,sp,-64
    800040a4:	000017b7          	lui	a5,0x1
    800040a8:	02913423          	sd	s1,40(sp)
    800040ac:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    800040b0:	009504b3          	add	s1,a0,s1
    800040b4:	fffff537          	lui	a0,0xfffff
    800040b8:	02813823          	sd	s0,48(sp)
    800040bc:	02113c23          	sd	ra,56(sp)
    800040c0:	03213023          	sd	s2,32(sp)
    800040c4:	01313c23          	sd	s3,24(sp)
    800040c8:	01413823          	sd	s4,16(sp)
    800040cc:	01513423          	sd	s5,8(sp)
    800040d0:	01613023          	sd	s6,0(sp)
    800040d4:	04010413          	addi	s0,sp,64
    800040d8:	00a4f4b3          	and	s1,s1,a0
    800040dc:	00f487b3          	add	a5,s1,a5
    800040e0:	06f5e463          	bltu	a1,a5,80004148 <freerange+0xa8>
    800040e4:	00003a97          	auipc	s5,0x3
    800040e8:	2eca8a93          	addi	s5,s5,748 # 800073d0 <end>
    800040ec:	0954e263          	bltu	s1,s5,80004170 <freerange+0xd0>
    800040f0:	01100993          	li	s3,17
    800040f4:	01b99993          	slli	s3,s3,0x1b
    800040f8:	0734fc63          	bgeu	s1,s3,80004170 <freerange+0xd0>
    800040fc:	00058a13          	mv	s4,a1
    80004100:	00002917          	auipc	s2,0x2
    80004104:	05890913          	addi	s2,s2,88 # 80006158 <kmem>
    80004108:	00002b37          	lui	s6,0x2
    8000410c:	0140006f          	j	80004120 <freerange+0x80>
    80004110:	000017b7          	lui	a5,0x1
    80004114:	00f484b3          	add	s1,s1,a5
    80004118:	0554ec63          	bltu	s1,s5,80004170 <freerange+0xd0>
    8000411c:	0534fa63          	bgeu	s1,s3,80004170 <freerange+0xd0>
    80004120:	00001637          	lui	a2,0x1
    80004124:	00100593          	li	a1,1
    80004128:	00048513          	mv	a0,s1
    8000412c:	00000097          	auipc	ra,0x0
    80004130:	50c080e7          	jalr	1292(ra) # 80004638 <__memset>
    80004134:	00093703          	ld	a4,0(s2)
    80004138:	016487b3          	add	a5,s1,s6
    8000413c:	00e4b023          	sd	a4,0(s1)
    80004140:	00993023          	sd	s1,0(s2)
    80004144:	fcfa76e3          	bgeu	s4,a5,80004110 <freerange+0x70>
    80004148:	03813083          	ld	ra,56(sp)
    8000414c:	03013403          	ld	s0,48(sp)
    80004150:	02813483          	ld	s1,40(sp)
    80004154:	02013903          	ld	s2,32(sp)
    80004158:	01813983          	ld	s3,24(sp)
    8000415c:	01013a03          	ld	s4,16(sp)
    80004160:	00813a83          	ld	s5,8(sp)
    80004164:	00013b03          	ld	s6,0(sp)
    80004168:	04010113          	addi	sp,sp,64
    8000416c:	00008067          	ret
    80004170:	00001517          	auipc	a0,0x1
    80004174:	28050513          	addi	a0,a0,640 # 800053f0 <digits+0x18>
    80004178:	fffff097          	auipc	ra,0xfffff
    8000417c:	3d4080e7          	jalr	980(ra) # 8000354c <panic>

0000000080004180 <kfree>:
    80004180:	fe010113          	addi	sp,sp,-32
    80004184:	00813823          	sd	s0,16(sp)
    80004188:	00113c23          	sd	ra,24(sp)
    8000418c:	00913423          	sd	s1,8(sp)
    80004190:	02010413          	addi	s0,sp,32
    80004194:	03451793          	slli	a5,a0,0x34
    80004198:	04079c63          	bnez	a5,800041f0 <kfree+0x70>
    8000419c:	00003797          	auipc	a5,0x3
    800041a0:	23478793          	addi	a5,a5,564 # 800073d0 <end>
    800041a4:	00050493          	mv	s1,a0
    800041a8:	04f56463          	bltu	a0,a5,800041f0 <kfree+0x70>
    800041ac:	01100793          	li	a5,17
    800041b0:	01b79793          	slli	a5,a5,0x1b
    800041b4:	02f57e63          	bgeu	a0,a5,800041f0 <kfree+0x70>
    800041b8:	00001637          	lui	a2,0x1
    800041bc:	00100593          	li	a1,1
    800041c0:	00000097          	auipc	ra,0x0
    800041c4:	478080e7          	jalr	1144(ra) # 80004638 <__memset>
    800041c8:	00002797          	auipc	a5,0x2
    800041cc:	f9078793          	addi	a5,a5,-112 # 80006158 <kmem>
    800041d0:	0007b703          	ld	a4,0(a5)
    800041d4:	01813083          	ld	ra,24(sp)
    800041d8:	01013403          	ld	s0,16(sp)
    800041dc:	00e4b023          	sd	a4,0(s1)
    800041e0:	0097b023          	sd	s1,0(a5)
    800041e4:	00813483          	ld	s1,8(sp)
    800041e8:	02010113          	addi	sp,sp,32
    800041ec:	00008067          	ret
    800041f0:	00001517          	auipc	a0,0x1
    800041f4:	20050513          	addi	a0,a0,512 # 800053f0 <digits+0x18>
    800041f8:	fffff097          	auipc	ra,0xfffff
    800041fc:	354080e7          	jalr	852(ra) # 8000354c <panic>

0000000080004200 <kalloc>:
    80004200:	fe010113          	addi	sp,sp,-32
    80004204:	00813823          	sd	s0,16(sp)
    80004208:	00913423          	sd	s1,8(sp)
    8000420c:	00113c23          	sd	ra,24(sp)
    80004210:	02010413          	addi	s0,sp,32
    80004214:	00002797          	auipc	a5,0x2
    80004218:	f4478793          	addi	a5,a5,-188 # 80006158 <kmem>
    8000421c:	0007b483          	ld	s1,0(a5)
    80004220:	02048063          	beqz	s1,80004240 <kalloc+0x40>
    80004224:	0004b703          	ld	a4,0(s1)
    80004228:	00001637          	lui	a2,0x1
    8000422c:	00500593          	li	a1,5
    80004230:	00048513          	mv	a0,s1
    80004234:	00e7b023          	sd	a4,0(a5)
    80004238:	00000097          	auipc	ra,0x0
    8000423c:	400080e7          	jalr	1024(ra) # 80004638 <__memset>
    80004240:	01813083          	ld	ra,24(sp)
    80004244:	01013403          	ld	s0,16(sp)
    80004248:	00048513          	mv	a0,s1
    8000424c:	00813483          	ld	s1,8(sp)
    80004250:	02010113          	addi	sp,sp,32
    80004254:	00008067          	ret

0000000080004258 <initlock>:
    80004258:	ff010113          	addi	sp,sp,-16
    8000425c:	00813423          	sd	s0,8(sp)
    80004260:	01010413          	addi	s0,sp,16
    80004264:	00813403          	ld	s0,8(sp)
    80004268:	00b53423          	sd	a1,8(a0)
    8000426c:	00052023          	sw	zero,0(a0)
    80004270:	00053823          	sd	zero,16(a0)
    80004274:	01010113          	addi	sp,sp,16
    80004278:	00008067          	ret

000000008000427c <acquire>:
    8000427c:	fe010113          	addi	sp,sp,-32
    80004280:	00813823          	sd	s0,16(sp)
    80004284:	00913423          	sd	s1,8(sp)
    80004288:	00113c23          	sd	ra,24(sp)
    8000428c:	01213023          	sd	s2,0(sp)
    80004290:	02010413          	addi	s0,sp,32
    80004294:	00050493          	mv	s1,a0
    80004298:	10002973          	csrr	s2,sstatus
    8000429c:	100027f3          	csrr	a5,sstatus
    800042a0:	ffd7f793          	andi	a5,a5,-3
    800042a4:	10079073          	csrw	sstatus,a5
    800042a8:	fffff097          	auipc	ra,0xfffff
    800042ac:	8ec080e7          	jalr	-1812(ra) # 80002b94 <mycpu>
    800042b0:	07852783          	lw	a5,120(a0)
    800042b4:	06078e63          	beqz	a5,80004330 <acquire+0xb4>
    800042b8:	fffff097          	auipc	ra,0xfffff
    800042bc:	8dc080e7          	jalr	-1828(ra) # 80002b94 <mycpu>
    800042c0:	07852783          	lw	a5,120(a0)
    800042c4:	0004a703          	lw	a4,0(s1)
    800042c8:	0017879b          	addiw	a5,a5,1
    800042cc:	06f52c23          	sw	a5,120(a0)
    800042d0:	04071063          	bnez	a4,80004310 <acquire+0x94>
    800042d4:	00100713          	li	a4,1
    800042d8:	00070793          	mv	a5,a4
    800042dc:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    800042e0:	0007879b          	sext.w	a5,a5
    800042e4:	fe079ae3          	bnez	a5,800042d8 <acquire+0x5c>
    800042e8:	0ff0000f          	fence
    800042ec:	fffff097          	auipc	ra,0xfffff
    800042f0:	8a8080e7          	jalr	-1880(ra) # 80002b94 <mycpu>
    800042f4:	01813083          	ld	ra,24(sp)
    800042f8:	01013403          	ld	s0,16(sp)
    800042fc:	00a4b823          	sd	a0,16(s1)
    80004300:	00013903          	ld	s2,0(sp)
    80004304:	00813483          	ld	s1,8(sp)
    80004308:	02010113          	addi	sp,sp,32
    8000430c:	00008067          	ret
    80004310:	0104b903          	ld	s2,16(s1)
    80004314:	fffff097          	auipc	ra,0xfffff
    80004318:	880080e7          	jalr	-1920(ra) # 80002b94 <mycpu>
    8000431c:	faa91ce3          	bne	s2,a0,800042d4 <acquire+0x58>
    80004320:	00001517          	auipc	a0,0x1
    80004324:	0d850513          	addi	a0,a0,216 # 800053f8 <digits+0x20>
    80004328:	fffff097          	auipc	ra,0xfffff
    8000432c:	224080e7          	jalr	548(ra) # 8000354c <panic>
    80004330:	00195913          	srli	s2,s2,0x1
    80004334:	fffff097          	auipc	ra,0xfffff
    80004338:	860080e7          	jalr	-1952(ra) # 80002b94 <mycpu>
    8000433c:	00197913          	andi	s2,s2,1
    80004340:	07252e23          	sw	s2,124(a0)
    80004344:	f75ff06f          	j	800042b8 <acquire+0x3c>

0000000080004348 <release>:
    80004348:	fe010113          	addi	sp,sp,-32
    8000434c:	00813823          	sd	s0,16(sp)
    80004350:	00113c23          	sd	ra,24(sp)
    80004354:	00913423          	sd	s1,8(sp)
    80004358:	01213023          	sd	s2,0(sp)
    8000435c:	02010413          	addi	s0,sp,32
    80004360:	00052783          	lw	a5,0(a0)
    80004364:	00079a63          	bnez	a5,80004378 <release+0x30>
    80004368:	00001517          	auipc	a0,0x1
    8000436c:	09850513          	addi	a0,a0,152 # 80005400 <digits+0x28>
    80004370:	fffff097          	auipc	ra,0xfffff
    80004374:	1dc080e7          	jalr	476(ra) # 8000354c <panic>
    80004378:	01053903          	ld	s2,16(a0)
    8000437c:	00050493          	mv	s1,a0
    80004380:	fffff097          	auipc	ra,0xfffff
    80004384:	814080e7          	jalr	-2028(ra) # 80002b94 <mycpu>
    80004388:	fea910e3          	bne	s2,a0,80004368 <release+0x20>
    8000438c:	0004b823          	sd	zero,16(s1)
    80004390:	0ff0000f          	fence
    80004394:	0f50000f          	fence	iorw,ow
    80004398:	0804a02f          	amoswap.w	zero,zero,(s1)
    8000439c:	ffffe097          	auipc	ra,0xffffe
    800043a0:	7f8080e7          	jalr	2040(ra) # 80002b94 <mycpu>
    800043a4:	100027f3          	csrr	a5,sstatus
    800043a8:	0027f793          	andi	a5,a5,2
    800043ac:	04079a63          	bnez	a5,80004400 <release+0xb8>
    800043b0:	07852783          	lw	a5,120(a0)
    800043b4:	02f05e63          	blez	a5,800043f0 <release+0xa8>
    800043b8:	fff7871b          	addiw	a4,a5,-1
    800043bc:	06e52c23          	sw	a4,120(a0)
    800043c0:	00071c63          	bnez	a4,800043d8 <release+0x90>
    800043c4:	07c52783          	lw	a5,124(a0)
    800043c8:	00078863          	beqz	a5,800043d8 <release+0x90>
    800043cc:	100027f3          	csrr	a5,sstatus
    800043d0:	0027e793          	ori	a5,a5,2
    800043d4:	10079073          	csrw	sstatus,a5
    800043d8:	01813083          	ld	ra,24(sp)
    800043dc:	01013403          	ld	s0,16(sp)
    800043e0:	00813483          	ld	s1,8(sp)
    800043e4:	00013903          	ld	s2,0(sp)
    800043e8:	02010113          	addi	sp,sp,32
    800043ec:	00008067          	ret
    800043f0:	00001517          	auipc	a0,0x1
    800043f4:	03050513          	addi	a0,a0,48 # 80005420 <digits+0x48>
    800043f8:	fffff097          	auipc	ra,0xfffff
    800043fc:	154080e7          	jalr	340(ra) # 8000354c <panic>
    80004400:	00001517          	auipc	a0,0x1
    80004404:	00850513          	addi	a0,a0,8 # 80005408 <digits+0x30>
    80004408:	fffff097          	auipc	ra,0xfffff
    8000440c:	144080e7          	jalr	324(ra) # 8000354c <panic>

0000000080004410 <holding>:
    80004410:	00052783          	lw	a5,0(a0)
    80004414:	00079663          	bnez	a5,80004420 <holding+0x10>
    80004418:	00000513          	li	a0,0
    8000441c:	00008067          	ret
    80004420:	fe010113          	addi	sp,sp,-32
    80004424:	00813823          	sd	s0,16(sp)
    80004428:	00913423          	sd	s1,8(sp)
    8000442c:	00113c23          	sd	ra,24(sp)
    80004430:	02010413          	addi	s0,sp,32
    80004434:	01053483          	ld	s1,16(a0)
    80004438:	ffffe097          	auipc	ra,0xffffe
    8000443c:	75c080e7          	jalr	1884(ra) # 80002b94 <mycpu>
    80004440:	01813083          	ld	ra,24(sp)
    80004444:	01013403          	ld	s0,16(sp)
    80004448:	40a48533          	sub	a0,s1,a0
    8000444c:	00153513          	seqz	a0,a0
    80004450:	00813483          	ld	s1,8(sp)
    80004454:	02010113          	addi	sp,sp,32
    80004458:	00008067          	ret

000000008000445c <push_off>:
    8000445c:	fe010113          	addi	sp,sp,-32
    80004460:	00813823          	sd	s0,16(sp)
    80004464:	00113c23          	sd	ra,24(sp)
    80004468:	00913423          	sd	s1,8(sp)
    8000446c:	02010413          	addi	s0,sp,32
    80004470:	100024f3          	csrr	s1,sstatus
    80004474:	100027f3          	csrr	a5,sstatus
    80004478:	ffd7f793          	andi	a5,a5,-3
    8000447c:	10079073          	csrw	sstatus,a5
    80004480:	ffffe097          	auipc	ra,0xffffe
    80004484:	714080e7          	jalr	1812(ra) # 80002b94 <mycpu>
    80004488:	07852783          	lw	a5,120(a0)
    8000448c:	02078663          	beqz	a5,800044b8 <push_off+0x5c>
    80004490:	ffffe097          	auipc	ra,0xffffe
    80004494:	704080e7          	jalr	1796(ra) # 80002b94 <mycpu>
    80004498:	07852783          	lw	a5,120(a0)
    8000449c:	01813083          	ld	ra,24(sp)
    800044a0:	01013403          	ld	s0,16(sp)
    800044a4:	0017879b          	addiw	a5,a5,1
    800044a8:	06f52c23          	sw	a5,120(a0)
    800044ac:	00813483          	ld	s1,8(sp)
    800044b0:	02010113          	addi	sp,sp,32
    800044b4:	00008067          	ret
    800044b8:	0014d493          	srli	s1,s1,0x1
    800044bc:	ffffe097          	auipc	ra,0xffffe
    800044c0:	6d8080e7          	jalr	1752(ra) # 80002b94 <mycpu>
    800044c4:	0014f493          	andi	s1,s1,1
    800044c8:	06952e23          	sw	s1,124(a0)
    800044cc:	fc5ff06f          	j	80004490 <push_off+0x34>

00000000800044d0 <pop_off>:
    800044d0:	ff010113          	addi	sp,sp,-16
    800044d4:	00813023          	sd	s0,0(sp)
    800044d8:	00113423          	sd	ra,8(sp)
    800044dc:	01010413          	addi	s0,sp,16
    800044e0:	ffffe097          	auipc	ra,0xffffe
    800044e4:	6b4080e7          	jalr	1716(ra) # 80002b94 <mycpu>
    800044e8:	100027f3          	csrr	a5,sstatus
    800044ec:	0027f793          	andi	a5,a5,2
    800044f0:	04079663          	bnez	a5,8000453c <pop_off+0x6c>
    800044f4:	07852783          	lw	a5,120(a0)
    800044f8:	02f05a63          	blez	a5,8000452c <pop_off+0x5c>
    800044fc:	fff7871b          	addiw	a4,a5,-1
    80004500:	06e52c23          	sw	a4,120(a0)
    80004504:	00071c63          	bnez	a4,8000451c <pop_off+0x4c>
    80004508:	07c52783          	lw	a5,124(a0)
    8000450c:	00078863          	beqz	a5,8000451c <pop_off+0x4c>
    80004510:	100027f3          	csrr	a5,sstatus
    80004514:	0027e793          	ori	a5,a5,2
    80004518:	10079073          	csrw	sstatus,a5
    8000451c:	00813083          	ld	ra,8(sp)
    80004520:	00013403          	ld	s0,0(sp)
    80004524:	01010113          	addi	sp,sp,16
    80004528:	00008067          	ret
    8000452c:	00001517          	auipc	a0,0x1
    80004530:	ef450513          	addi	a0,a0,-268 # 80005420 <digits+0x48>
    80004534:	fffff097          	auipc	ra,0xfffff
    80004538:	018080e7          	jalr	24(ra) # 8000354c <panic>
    8000453c:	00001517          	auipc	a0,0x1
    80004540:	ecc50513          	addi	a0,a0,-308 # 80005408 <digits+0x30>
    80004544:	fffff097          	auipc	ra,0xfffff
    80004548:	008080e7          	jalr	8(ra) # 8000354c <panic>

000000008000454c <push_on>:
    8000454c:	fe010113          	addi	sp,sp,-32
    80004550:	00813823          	sd	s0,16(sp)
    80004554:	00113c23          	sd	ra,24(sp)
    80004558:	00913423          	sd	s1,8(sp)
    8000455c:	02010413          	addi	s0,sp,32
    80004560:	100024f3          	csrr	s1,sstatus
    80004564:	100027f3          	csrr	a5,sstatus
    80004568:	0027e793          	ori	a5,a5,2
    8000456c:	10079073          	csrw	sstatus,a5
    80004570:	ffffe097          	auipc	ra,0xffffe
    80004574:	624080e7          	jalr	1572(ra) # 80002b94 <mycpu>
    80004578:	07852783          	lw	a5,120(a0)
    8000457c:	02078663          	beqz	a5,800045a8 <push_on+0x5c>
    80004580:	ffffe097          	auipc	ra,0xffffe
    80004584:	614080e7          	jalr	1556(ra) # 80002b94 <mycpu>
    80004588:	07852783          	lw	a5,120(a0)
    8000458c:	01813083          	ld	ra,24(sp)
    80004590:	01013403          	ld	s0,16(sp)
    80004594:	0017879b          	addiw	a5,a5,1
    80004598:	06f52c23          	sw	a5,120(a0)
    8000459c:	00813483          	ld	s1,8(sp)
    800045a0:	02010113          	addi	sp,sp,32
    800045a4:	00008067          	ret
    800045a8:	0014d493          	srli	s1,s1,0x1
    800045ac:	ffffe097          	auipc	ra,0xffffe
    800045b0:	5e8080e7          	jalr	1512(ra) # 80002b94 <mycpu>
    800045b4:	0014f493          	andi	s1,s1,1
    800045b8:	06952e23          	sw	s1,124(a0)
    800045bc:	fc5ff06f          	j	80004580 <push_on+0x34>

00000000800045c0 <pop_on>:
    800045c0:	ff010113          	addi	sp,sp,-16
    800045c4:	00813023          	sd	s0,0(sp)
    800045c8:	00113423          	sd	ra,8(sp)
    800045cc:	01010413          	addi	s0,sp,16
    800045d0:	ffffe097          	auipc	ra,0xffffe
    800045d4:	5c4080e7          	jalr	1476(ra) # 80002b94 <mycpu>
    800045d8:	100027f3          	csrr	a5,sstatus
    800045dc:	0027f793          	andi	a5,a5,2
    800045e0:	04078463          	beqz	a5,80004628 <pop_on+0x68>
    800045e4:	07852783          	lw	a5,120(a0)
    800045e8:	02f05863          	blez	a5,80004618 <pop_on+0x58>
    800045ec:	fff7879b          	addiw	a5,a5,-1
    800045f0:	06f52c23          	sw	a5,120(a0)
    800045f4:	07853783          	ld	a5,120(a0)
    800045f8:	00079863          	bnez	a5,80004608 <pop_on+0x48>
    800045fc:	100027f3          	csrr	a5,sstatus
    80004600:	ffd7f793          	andi	a5,a5,-3
    80004604:	10079073          	csrw	sstatus,a5
    80004608:	00813083          	ld	ra,8(sp)
    8000460c:	00013403          	ld	s0,0(sp)
    80004610:	01010113          	addi	sp,sp,16
    80004614:	00008067          	ret
    80004618:	00001517          	auipc	a0,0x1
    8000461c:	e3050513          	addi	a0,a0,-464 # 80005448 <digits+0x70>
    80004620:	fffff097          	auipc	ra,0xfffff
    80004624:	f2c080e7          	jalr	-212(ra) # 8000354c <panic>
    80004628:	00001517          	auipc	a0,0x1
    8000462c:	e0050513          	addi	a0,a0,-512 # 80005428 <digits+0x50>
    80004630:	fffff097          	auipc	ra,0xfffff
    80004634:	f1c080e7          	jalr	-228(ra) # 8000354c <panic>

0000000080004638 <__memset>:
    80004638:	ff010113          	addi	sp,sp,-16
    8000463c:	00813423          	sd	s0,8(sp)
    80004640:	01010413          	addi	s0,sp,16
    80004644:	1a060e63          	beqz	a2,80004800 <__memset+0x1c8>
    80004648:	40a007b3          	neg	a5,a0
    8000464c:	0077f793          	andi	a5,a5,7
    80004650:	00778693          	addi	a3,a5,7
    80004654:	00b00813          	li	a6,11
    80004658:	0ff5f593          	andi	a1,a1,255
    8000465c:	fff6071b          	addiw	a4,a2,-1
    80004660:	1b06e663          	bltu	a3,a6,8000480c <__memset+0x1d4>
    80004664:	1cd76463          	bltu	a4,a3,8000482c <__memset+0x1f4>
    80004668:	1a078e63          	beqz	a5,80004824 <__memset+0x1ec>
    8000466c:	00b50023          	sb	a1,0(a0)
    80004670:	00100713          	li	a4,1
    80004674:	1ae78463          	beq	a5,a4,8000481c <__memset+0x1e4>
    80004678:	00b500a3          	sb	a1,1(a0)
    8000467c:	00200713          	li	a4,2
    80004680:	1ae78a63          	beq	a5,a4,80004834 <__memset+0x1fc>
    80004684:	00b50123          	sb	a1,2(a0)
    80004688:	00300713          	li	a4,3
    8000468c:	18e78463          	beq	a5,a4,80004814 <__memset+0x1dc>
    80004690:	00b501a3          	sb	a1,3(a0)
    80004694:	00400713          	li	a4,4
    80004698:	1ae78263          	beq	a5,a4,8000483c <__memset+0x204>
    8000469c:	00b50223          	sb	a1,4(a0)
    800046a0:	00500713          	li	a4,5
    800046a4:	1ae78063          	beq	a5,a4,80004844 <__memset+0x20c>
    800046a8:	00b502a3          	sb	a1,5(a0)
    800046ac:	00700713          	li	a4,7
    800046b0:	18e79e63          	bne	a5,a4,8000484c <__memset+0x214>
    800046b4:	00b50323          	sb	a1,6(a0)
    800046b8:	00700e93          	li	t4,7
    800046bc:	00859713          	slli	a4,a1,0x8
    800046c0:	00e5e733          	or	a4,a1,a4
    800046c4:	01059e13          	slli	t3,a1,0x10
    800046c8:	01c76e33          	or	t3,a4,t3
    800046cc:	01859313          	slli	t1,a1,0x18
    800046d0:	006e6333          	or	t1,t3,t1
    800046d4:	02059893          	slli	a7,a1,0x20
    800046d8:	40f60e3b          	subw	t3,a2,a5
    800046dc:	011368b3          	or	a7,t1,a7
    800046e0:	02859813          	slli	a6,a1,0x28
    800046e4:	0108e833          	or	a6,a7,a6
    800046e8:	03059693          	slli	a3,a1,0x30
    800046ec:	003e589b          	srliw	a7,t3,0x3
    800046f0:	00d866b3          	or	a3,a6,a3
    800046f4:	03859713          	slli	a4,a1,0x38
    800046f8:	00389813          	slli	a6,a7,0x3
    800046fc:	00f507b3          	add	a5,a0,a5
    80004700:	00e6e733          	or	a4,a3,a4
    80004704:	000e089b          	sext.w	a7,t3
    80004708:	00f806b3          	add	a3,a6,a5
    8000470c:	00e7b023          	sd	a4,0(a5)
    80004710:	00878793          	addi	a5,a5,8
    80004714:	fed79ce3          	bne	a5,a3,8000470c <__memset+0xd4>
    80004718:	ff8e7793          	andi	a5,t3,-8
    8000471c:	0007871b          	sext.w	a4,a5
    80004720:	01d787bb          	addw	a5,a5,t4
    80004724:	0ce88e63          	beq	a7,a4,80004800 <__memset+0x1c8>
    80004728:	00f50733          	add	a4,a0,a5
    8000472c:	00b70023          	sb	a1,0(a4)
    80004730:	0017871b          	addiw	a4,a5,1
    80004734:	0cc77663          	bgeu	a4,a2,80004800 <__memset+0x1c8>
    80004738:	00e50733          	add	a4,a0,a4
    8000473c:	00b70023          	sb	a1,0(a4)
    80004740:	0027871b          	addiw	a4,a5,2
    80004744:	0ac77e63          	bgeu	a4,a2,80004800 <__memset+0x1c8>
    80004748:	00e50733          	add	a4,a0,a4
    8000474c:	00b70023          	sb	a1,0(a4)
    80004750:	0037871b          	addiw	a4,a5,3
    80004754:	0ac77663          	bgeu	a4,a2,80004800 <__memset+0x1c8>
    80004758:	00e50733          	add	a4,a0,a4
    8000475c:	00b70023          	sb	a1,0(a4)
    80004760:	0047871b          	addiw	a4,a5,4
    80004764:	08c77e63          	bgeu	a4,a2,80004800 <__memset+0x1c8>
    80004768:	00e50733          	add	a4,a0,a4
    8000476c:	00b70023          	sb	a1,0(a4)
    80004770:	0057871b          	addiw	a4,a5,5
    80004774:	08c77663          	bgeu	a4,a2,80004800 <__memset+0x1c8>
    80004778:	00e50733          	add	a4,a0,a4
    8000477c:	00b70023          	sb	a1,0(a4)
    80004780:	0067871b          	addiw	a4,a5,6
    80004784:	06c77e63          	bgeu	a4,a2,80004800 <__memset+0x1c8>
    80004788:	00e50733          	add	a4,a0,a4
    8000478c:	00b70023          	sb	a1,0(a4)
    80004790:	0077871b          	addiw	a4,a5,7
    80004794:	06c77663          	bgeu	a4,a2,80004800 <__memset+0x1c8>
    80004798:	00e50733          	add	a4,a0,a4
    8000479c:	00b70023          	sb	a1,0(a4)
    800047a0:	0087871b          	addiw	a4,a5,8
    800047a4:	04c77e63          	bgeu	a4,a2,80004800 <__memset+0x1c8>
    800047a8:	00e50733          	add	a4,a0,a4
    800047ac:	00b70023          	sb	a1,0(a4)
    800047b0:	0097871b          	addiw	a4,a5,9
    800047b4:	04c77663          	bgeu	a4,a2,80004800 <__memset+0x1c8>
    800047b8:	00e50733          	add	a4,a0,a4
    800047bc:	00b70023          	sb	a1,0(a4)
    800047c0:	00a7871b          	addiw	a4,a5,10
    800047c4:	02c77e63          	bgeu	a4,a2,80004800 <__memset+0x1c8>
    800047c8:	00e50733          	add	a4,a0,a4
    800047cc:	00b70023          	sb	a1,0(a4)
    800047d0:	00b7871b          	addiw	a4,a5,11
    800047d4:	02c77663          	bgeu	a4,a2,80004800 <__memset+0x1c8>
    800047d8:	00e50733          	add	a4,a0,a4
    800047dc:	00b70023          	sb	a1,0(a4)
    800047e0:	00c7871b          	addiw	a4,a5,12
    800047e4:	00c77e63          	bgeu	a4,a2,80004800 <__memset+0x1c8>
    800047e8:	00e50733          	add	a4,a0,a4
    800047ec:	00b70023          	sb	a1,0(a4)
    800047f0:	00d7879b          	addiw	a5,a5,13
    800047f4:	00c7f663          	bgeu	a5,a2,80004800 <__memset+0x1c8>
    800047f8:	00f507b3          	add	a5,a0,a5
    800047fc:	00b78023          	sb	a1,0(a5)
    80004800:	00813403          	ld	s0,8(sp)
    80004804:	01010113          	addi	sp,sp,16
    80004808:	00008067          	ret
    8000480c:	00b00693          	li	a3,11
    80004810:	e55ff06f          	j	80004664 <__memset+0x2c>
    80004814:	00300e93          	li	t4,3
    80004818:	ea5ff06f          	j	800046bc <__memset+0x84>
    8000481c:	00100e93          	li	t4,1
    80004820:	e9dff06f          	j	800046bc <__memset+0x84>
    80004824:	00000e93          	li	t4,0
    80004828:	e95ff06f          	j	800046bc <__memset+0x84>
    8000482c:	00000793          	li	a5,0
    80004830:	ef9ff06f          	j	80004728 <__memset+0xf0>
    80004834:	00200e93          	li	t4,2
    80004838:	e85ff06f          	j	800046bc <__memset+0x84>
    8000483c:	00400e93          	li	t4,4
    80004840:	e7dff06f          	j	800046bc <__memset+0x84>
    80004844:	00500e93          	li	t4,5
    80004848:	e75ff06f          	j	800046bc <__memset+0x84>
    8000484c:	00600e93          	li	t4,6
    80004850:	e6dff06f          	j	800046bc <__memset+0x84>

0000000080004854 <__memmove>:
    80004854:	ff010113          	addi	sp,sp,-16
    80004858:	00813423          	sd	s0,8(sp)
    8000485c:	01010413          	addi	s0,sp,16
    80004860:	0e060863          	beqz	a2,80004950 <__memmove+0xfc>
    80004864:	fff6069b          	addiw	a3,a2,-1
    80004868:	0006881b          	sext.w	a6,a3
    8000486c:	0ea5e863          	bltu	a1,a0,8000495c <__memmove+0x108>
    80004870:	00758713          	addi	a4,a1,7
    80004874:	00a5e7b3          	or	a5,a1,a0
    80004878:	40a70733          	sub	a4,a4,a0
    8000487c:	0077f793          	andi	a5,a5,7
    80004880:	00f73713          	sltiu	a4,a4,15
    80004884:	00174713          	xori	a4,a4,1
    80004888:	0017b793          	seqz	a5,a5
    8000488c:	00e7f7b3          	and	a5,a5,a4
    80004890:	10078863          	beqz	a5,800049a0 <__memmove+0x14c>
    80004894:	00900793          	li	a5,9
    80004898:	1107f463          	bgeu	a5,a6,800049a0 <__memmove+0x14c>
    8000489c:	0036581b          	srliw	a6,a2,0x3
    800048a0:	fff8081b          	addiw	a6,a6,-1
    800048a4:	02081813          	slli	a6,a6,0x20
    800048a8:	01d85893          	srli	a7,a6,0x1d
    800048ac:	00858813          	addi	a6,a1,8
    800048b0:	00058793          	mv	a5,a1
    800048b4:	00050713          	mv	a4,a0
    800048b8:	01088833          	add	a6,a7,a6
    800048bc:	0007b883          	ld	a7,0(a5)
    800048c0:	00878793          	addi	a5,a5,8
    800048c4:	00870713          	addi	a4,a4,8
    800048c8:	ff173c23          	sd	a7,-8(a4)
    800048cc:	ff0798e3          	bne	a5,a6,800048bc <__memmove+0x68>
    800048d0:	ff867713          	andi	a4,a2,-8
    800048d4:	02071793          	slli	a5,a4,0x20
    800048d8:	0207d793          	srli	a5,a5,0x20
    800048dc:	00f585b3          	add	a1,a1,a5
    800048e0:	40e686bb          	subw	a3,a3,a4
    800048e4:	00f507b3          	add	a5,a0,a5
    800048e8:	06e60463          	beq	a2,a4,80004950 <__memmove+0xfc>
    800048ec:	0005c703          	lbu	a4,0(a1)
    800048f0:	00e78023          	sb	a4,0(a5)
    800048f4:	04068e63          	beqz	a3,80004950 <__memmove+0xfc>
    800048f8:	0015c603          	lbu	a2,1(a1)
    800048fc:	00100713          	li	a4,1
    80004900:	00c780a3          	sb	a2,1(a5)
    80004904:	04e68663          	beq	a3,a4,80004950 <__memmove+0xfc>
    80004908:	0025c603          	lbu	a2,2(a1)
    8000490c:	00200713          	li	a4,2
    80004910:	00c78123          	sb	a2,2(a5)
    80004914:	02e68e63          	beq	a3,a4,80004950 <__memmove+0xfc>
    80004918:	0035c603          	lbu	a2,3(a1)
    8000491c:	00300713          	li	a4,3
    80004920:	00c781a3          	sb	a2,3(a5)
    80004924:	02e68663          	beq	a3,a4,80004950 <__memmove+0xfc>
    80004928:	0045c603          	lbu	a2,4(a1)
    8000492c:	00400713          	li	a4,4
    80004930:	00c78223          	sb	a2,4(a5)
    80004934:	00e68e63          	beq	a3,a4,80004950 <__memmove+0xfc>
    80004938:	0055c603          	lbu	a2,5(a1)
    8000493c:	00500713          	li	a4,5
    80004940:	00c782a3          	sb	a2,5(a5)
    80004944:	00e68663          	beq	a3,a4,80004950 <__memmove+0xfc>
    80004948:	0065c703          	lbu	a4,6(a1)
    8000494c:	00e78323          	sb	a4,6(a5)
    80004950:	00813403          	ld	s0,8(sp)
    80004954:	01010113          	addi	sp,sp,16
    80004958:	00008067          	ret
    8000495c:	02061713          	slli	a4,a2,0x20
    80004960:	02075713          	srli	a4,a4,0x20
    80004964:	00e587b3          	add	a5,a1,a4
    80004968:	f0f574e3          	bgeu	a0,a5,80004870 <__memmove+0x1c>
    8000496c:	02069613          	slli	a2,a3,0x20
    80004970:	02065613          	srli	a2,a2,0x20
    80004974:	fff64613          	not	a2,a2
    80004978:	00e50733          	add	a4,a0,a4
    8000497c:	00c78633          	add	a2,a5,a2
    80004980:	fff7c683          	lbu	a3,-1(a5)
    80004984:	fff78793          	addi	a5,a5,-1
    80004988:	fff70713          	addi	a4,a4,-1
    8000498c:	00d70023          	sb	a3,0(a4)
    80004990:	fec798e3          	bne	a5,a2,80004980 <__memmove+0x12c>
    80004994:	00813403          	ld	s0,8(sp)
    80004998:	01010113          	addi	sp,sp,16
    8000499c:	00008067          	ret
    800049a0:	02069713          	slli	a4,a3,0x20
    800049a4:	02075713          	srli	a4,a4,0x20
    800049a8:	00170713          	addi	a4,a4,1
    800049ac:	00e50733          	add	a4,a0,a4
    800049b0:	00050793          	mv	a5,a0
    800049b4:	0005c683          	lbu	a3,0(a1)
    800049b8:	00178793          	addi	a5,a5,1
    800049bc:	00158593          	addi	a1,a1,1
    800049c0:	fed78fa3          	sb	a3,-1(a5)
    800049c4:	fee798e3          	bne	a5,a4,800049b4 <__memmove+0x160>
    800049c8:	f89ff06f          	j	80004950 <__memmove+0xfc>

00000000800049cc <__putc>:
    800049cc:	fe010113          	addi	sp,sp,-32
    800049d0:	00813823          	sd	s0,16(sp)
    800049d4:	00113c23          	sd	ra,24(sp)
    800049d8:	02010413          	addi	s0,sp,32
    800049dc:	00050793          	mv	a5,a0
    800049e0:	fef40593          	addi	a1,s0,-17
    800049e4:	00100613          	li	a2,1
    800049e8:	00000513          	li	a0,0
    800049ec:	fef407a3          	sb	a5,-17(s0)
    800049f0:	fffff097          	auipc	ra,0xfffff
    800049f4:	b3c080e7          	jalr	-1220(ra) # 8000352c <console_write>
    800049f8:	01813083          	ld	ra,24(sp)
    800049fc:	01013403          	ld	s0,16(sp)
    80004a00:	02010113          	addi	sp,sp,32
    80004a04:	00008067          	ret

0000000080004a08 <__getc>:
    80004a08:	fe010113          	addi	sp,sp,-32
    80004a0c:	00813823          	sd	s0,16(sp)
    80004a10:	00113c23          	sd	ra,24(sp)
    80004a14:	02010413          	addi	s0,sp,32
    80004a18:	fe840593          	addi	a1,s0,-24
    80004a1c:	00100613          	li	a2,1
    80004a20:	00000513          	li	a0,0
    80004a24:	fffff097          	auipc	ra,0xfffff
    80004a28:	ae8080e7          	jalr	-1304(ra) # 8000350c <console_read>
    80004a2c:	fe844503          	lbu	a0,-24(s0)
    80004a30:	01813083          	ld	ra,24(sp)
    80004a34:	01013403          	ld	s0,16(sp)
    80004a38:	02010113          	addi	sp,sp,32
    80004a3c:	00008067          	ret

0000000080004a40 <console_handler>:
    80004a40:	fe010113          	addi	sp,sp,-32
    80004a44:	00813823          	sd	s0,16(sp)
    80004a48:	00113c23          	sd	ra,24(sp)
    80004a4c:	00913423          	sd	s1,8(sp)
    80004a50:	02010413          	addi	s0,sp,32
    80004a54:	14202773          	csrr	a4,scause
    80004a58:	100027f3          	csrr	a5,sstatus
    80004a5c:	0027f793          	andi	a5,a5,2
    80004a60:	06079e63          	bnez	a5,80004adc <console_handler+0x9c>
    80004a64:	00074c63          	bltz	a4,80004a7c <console_handler+0x3c>
    80004a68:	01813083          	ld	ra,24(sp)
    80004a6c:	01013403          	ld	s0,16(sp)
    80004a70:	00813483          	ld	s1,8(sp)
    80004a74:	02010113          	addi	sp,sp,32
    80004a78:	00008067          	ret
    80004a7c:	0ff77713          	andi	a4,a4,255
    80004a80:	00900793          	li	a5,9
    80004a84:	fef712e3          	bne	a4,a5,80004a68 <console_handler+0x28>
    80004a88:	ffffe097          	auipc	ra,0xffffe
    80004a8c:	6dc080e7          	jalr	1756(ra) # 80003164 <plic_claim>
    80004a90:	00a00793          	li	a5,10
    80004a94:	00050493          	mv	s1,a0
    80004a98:	02f50c63          	beq	a0,a5,80004ad0 <console_handler+0x90>
    80004a9c:	fc0506e3          	beqz	a0,80004a68 <console_handler+0x28>
    80004aa0:	00050593          	mv	a1,a0
    80004aa4:	00001517          	auipc	a0,0x1
    80004aa8:	8ac50513          	addi	a0,a0,-1876 # 80005350 <_ZTV9Semaphore+0xf0>
    80004aac:	fffff097          	auipc	ra,0xfffff
    80004ab0:	afc080e7          	jalr	-1284(ra) # 800035a8 <__printf>
    80004ab4:	01013403          	ld	s0,16(sp)
    80004ab8:	01813083          	ld	ra,24(sp)
    80004abc:	00048513          	mv	a0,s1
    80004ac0:	00813483          	ld	s1,8(sp)
    80004ac4:	02010113          	addi	sp,sp,32
    80004ac8:	ffffe317          	auipc	t1,0xffffe
    80004acc:	6d430067          	jr	1748(t1) # 8000319c <plic_complete>
    80004ad0:	fffff097          	auipc	ra,0xfffff
    80004ad4:	3e0080e7          	jalr	992(ra) # 80003eb0 <uartintr>
    80004ad8:	fddff06f          	j	80004ab4 <console_handler+0x74>
    80004adc:	00001517          	auipc	a0,0x1
    80004ae0:	97450513          	addi	a0,a0,-1676 # 80005450 <digits+0x78>
    80004ae4:	fffff097          	auipc	ra,0xfffff
    80004ae8:	a68080e7          	jalr	-1432(ra) # 8000354c <panic>
	...
