//
// Created by marko on 20.4.22..
//

#include "../h/scheduler.hpp"
#include "../h/tcb.hpp"


List<TCB> Scheduler::readyThreadQueue;
List<TCB> Scheduler::blockedThreadQueue;
int Scheduler::maxThreads=5;
int Scheduler::tmpThreads=0;

TCB *Scheduler::get()
{
    return readyThreadQueue.removeFirst();
}

void Scheduler::put(TCB *tcb)
{
    readyThreadQueue.addLast(tcb);
}
void Scheduler::setMaxThreads(int n){
    maxThreads=n;
}
void Scheduler::putBlocked(TCB *tcb){
    tcb->setBlocked(true);
    blockedThreadQueue.addLast(tcb);
}
TCB *Scheduler::unblockOne(){
    TCB *t=blockedThreadQueue.removeFirst();
    if(t){
        t->setBlocked(false);
        put(t);
        tmpThreads++;
    }
    return t;
}