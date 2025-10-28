#ifndef OS1_VEZBE07_RISCV_CONTEXT_SWITCH_2_INTERRUPT_TCB_HPP
#define OS1_VEZBE07_RISCV_CONTEXT_SWITCH_2_INTERRUPT_TCB_HPP

#include "../lib/hw.h"

// Thread Control Block
class TCB
{
public:
    ~TCB() { delete stack; }

    bool isFinished() const { return finished; }

    void setFinished(bool value) { finished = value; }

    bool isPinged(){
        return pinging;
    }

    void setPing(bool value){
        pinging=value;
    }

    void addAllocBlocks(size_t blocks){
        allocBlocks+=blocks;
    }

    static void ping(TCB* handle);

    
    bool isBlocked() const { return blocked; }

    void setBlocked(bool value) { blocked = value; }

    uint64 getTimeSlice() const { return timeSlice; }

    using Body = void (*)(void*);

    static TCB *createThread(Body body, void* arg, uint64* stack);

    static TCB *running;

    static void dispatch();

    static void exit();

    int getID(){
        return id;
    }

private:
    TCB(Body body, void* arg, uint64* stack);

    struct Context
    { 
        uint64 ra;
        uint64 sp;
    };

    Body body;
    void* arg;
    uint64 *stack;
    Context context;
    uint64 timeSlice = 2;
    bool finished = false;
    bool blocked = false;

    size_t allocBlocks;
    bool pinging;
    static int identifikator;
    int id;

    friend class Riscv;

    friend class Scheduler;

    static void threadWrapper();

    static void contextSwitch(Context *oldContext, Context *runningContext);

    static uint64 timeSliceCounter;
};

#endif //OS1_VEZBE07_RISCV_CONTEXT_SWITCH_2_INTERRUPT_TCB_HPP
