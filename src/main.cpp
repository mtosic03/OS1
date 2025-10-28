//
// Created by marko on 20.4.22..
//
#include "../h/tcb.hpp"
#include "../h/riscv.hpp"
#include "../h/syscall_cpp.hpp"
#include "../h/MemoryAlloc.hpp"
#include "../h/print.hpp"

extern void userMain();

void userMainWrapper(void* sem){
    userMain();
    ((Semaphore*)sem)->signal();
}

int main()
{
    Riscv::w_stvec((uint64)&Riscv::supervisorTrap);
    MemoryAlloc::initMem();

    // prva nit ustvari sluzi da mi obmota kontrolni tok ovog main-a
    TCB* mainThread = TCB::createThread(nullptr, nullptr, nullptr);
    TCB::running = mainThread;
    
    // semafor kojim sinhronizujemo zavrsetak userMain-a
    Semaphore* userMainSem = new Semaphore(0);
    Thread userThread(userMainWrapper, userMainSem);
    userThread.start();
    userThread.ping();
    userMainSem->wait();

    return 0;
}
