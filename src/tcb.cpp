#include "../h/tcb.hpp"
#include "../h/riscv.hpp"
#include "../h/scheduler.hpp"
#include "../h/syscall_c.hpp"
#include "../h/print.hpp"

TCB *TCB::running = nullptr;
int TCB::identifikator=0;

uint64 TCB::timeSliceCounter = 0;

TCB::TCB(Body body, void* arg, uint64 *stack) :
            body(body),
            arg(arg),
            stack(body != nullptr ? stack : nullptr),
            context({
                (uint64) &threadWrapper,
                stack != nullptr ? (uint64)((char*)stack + DEFAULT_STACK_SIZE) : 0
            }),
            allocBlocks(0),
            pinging(false),
            id(identifikator++)
    {
        if (body != nullptr) { Scheduler::put(this); }
    }

TCB *TCB::createThread(Body body, void* arg, uint64 *stack)
{
    return new TCB(body, arg, stack);
}

void TCB::dispatch()
{
    if(running->pinging){
        _printString("Thread ");
        _printInteger(running->id,10);
        _printString(" has alocated: ");
        _printInteger(running->allocBlocks,10);
        _printString(" blocks\n");
        running->allocBlocks = 0;
        running->pinging = false;
    }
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
    dispatch();
}

void TCB::ping(TCB* handle){
    handle->setPing(true);
}