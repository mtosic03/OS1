#include "../h/Semaphore.hpp"
#include "../h/tcb.hpp"
#include "../h/scheduler.hpp"
#include "../h/MemoryAlloc.hpp"
#include "../h/syscall_cpp.hpp"

_Semaphore::_Semaphore(int init): value(init), closed(false), blockedQueue() {}


_Semaphore::~_Semaphore() {
    while (TCB* t = blockedQueue.removeFirst()) {
        t->setFinished(false);
        Scheduler::put(t);
    }
}
int _Semaphore::wait() {
    if(closed)return -1;
    value--;
    if(value < 0){
        block();
    }
   return 0;

}

void _Semaphore::signal() {
    if(closed) return;
    value++;
    if(value <= 0){
        unblock();
    }
}

void _Semaphore::block() {
    if(TCB::running->isFinished()) return;

    blockedQueue.addLast(TCB::running);
    TCB::running->setBlocked(true);
    TCB::dispatch();
}

void _Semaphore::unblock() {
   TCB* t= blockedQueue.removeFirst();
   if(t){
        t->setBlocked(false);
        Scheduler::put(t);
   }
}
int _Semaphore::createHandleSemaphore(_Semaphore** handle, unsigned init) {
    if (!handle) return -1;

    *handle = new _Semaphore(init);

    return 0;
}