#include "../h/tcb.hpp"
#include "../h/riscv.hpp"
#include "../h/scheduler.hpp"
#include "../h/syscall_c.hpp"

TCB *TCB::running = nullptr;

uint64 TCB::timeSliceCounter = 0;
int TCB::identifikator=0;

TCB::TCB(Body body, void* arg, uint64 *stack) :
            body(body),
            arg(arg),
            stack(body != nullptr ? stack : nullptr),
            context({
                (uint64) &threadWrapper,
                stack != nullptr ? (uint64)((char*)stack + DEFAULT_STACK_SIZE) : 0
            }),
            id(identifikator++)
    {
        if (body != nullptr) { 
            if(Scheduler::tmpThreads<Scheduler::maxThreads){
                Scheduler::tmpThreads++;
                Scheduler::put(this);
            }else{
                Scheduler::putBlocked(this);
            }
         }
    }

TCB *TCB::createThread(Body body, void* arg, uint64 *stack)
{
    return new TCB(body, arg, stack);
}

void TCB::dispatch()
{
    TCB *old = running;
    if (!old->isFinished() && !old->isBlocked()) { Scheduler::put(old); }
    running = Scheduler::get();

    TCB::contextSwitch(&old->context, &running->context);
}

void TCB::threadWrapper()
{
    Riscv::popSppSpie();
    running->body(running->arg);
    thread_exit();
}

void TCB::exit()
{
    if(running->body)
        running->setFinished(true);
    Scheduler::tmpThreads--;
    Scheduler::unblockOne();
    dispatch();
}

int TCB::getThreadID(){
    return running->id;
}