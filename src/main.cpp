//
// Created by marko on 20.4.22..
//

#include "../h/tcb.hpp"
#include "../h/riscv.hpp"
#include "../h/syscall_cpp.hpp"
#include "../h/MemoryAlloc.hpp"
#include "../h/print.hpp"

class SyncThread : public Thread {
    const char* name;
public:
    SyncThread(const char* n) : name(n) {}

    void run() override {
        for (int i = 0; i < 3; i++) {
            _printString(name);
            _printString(" reached sync point ");
            _printInteger(i,10);
            _printString("\n");

            sync();  // čekaj par

            _printString(name);
            _printString(" passed sync point ");
            _printInteger(i,10);
            _printString("\n");

            for (volatile int j = 0; j < 10000; j++){
                for (volatile int k = 0; k < 30000; k++);
            } // simulacija posla
        }
        _printString(name);
        _printString(" finished.\n");
    }
};

void pair_sync_cpp_test() {
    // Kreiraj dve niti
    SyncThread* t1 = new SyncThread("Thread A");
    SyncThread* t2 = new SyncThread("Thread B");

    // Pokreni niti
    t1->start();
    t2->start();

    // Upari ih pomoću C++ API-ja
    Thread::pair(t1, t2);

    // Sačekaj dok ne završe (aktivno čekanje)
    for (;;) {
        thread_dispatch();
    }
}

int main() {
    // Inicijalizacija (isti kod kao i ostali testovi)
    Riscv::w_stvec((uint64)&Riscv::supervisorTrap);
    MemoryAlloc::initMem();

    TCB* mainThread = TCB::createThread(nullptr, nullptr, nullptr);
    TCB::running = mainThread;

    pair_sync_cpp_test();

    return 0;
}

