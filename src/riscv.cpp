//
// Created by marko on 20.4.22..
//

#include "../h/riscv.hpp"
#include "../h/tcb.hpp"
#include "../lib/console.h"
#include "../h/syscall_c.hpp"
#include "../h/MemoryAlloc.hpp"
#include "../h/print.hpp"
#include "../h/Semaphore.hpp"
#include "../h/scheduler.hpp"

void Riscv::popSppSpie()
{
    mc_sstatus(SSTATUS_SPP);
    asm volatile("csrw sepc, ra");
    asm volatile("sret");
}

void Riscv::handleSupervisorTrap()
{
    uint64 volatile sepc = r_sepc();
    uint64 volatile sstatus = r_sstatus();
    uint64 scause = r_scause();
    if (scause == 8 || scause == 9)
    {
        sepc += 4;
        uint64 call = Riscv::r_stack_reg(A0);
        switch (call)
        {
            case MEM_ALLOC:
            {
                size_t size = Riscv::r_stack_reg(A1);
                void * ptr = MemoryAlloc::getInstance().mem_alloc(size);
                Riscv::w_stack_reg(A0, (uint64)ptr);
                break;
            }
            case MEM_FREE:
            {
                void* mem = (void*)Riscv::r_stack_reg(A1);
                int ret=MemoryAlloc::getInstance().mem_free(mem);
                Riscv::w_stack_reg(A0,ret);
                break;
            }
            case MEM_GET_FREE_SPACE:
            {
                size_t freeSpace=MemoryAlloc::getInstance().mem_get_free_space();
                Riscv::w_stack_reg(A0,freeSpace);
                break;

            }
            case MEM_GET_LARGEST_FREE_BLOCK:
            {
                size_t largestFreeBlock=MemoryAlloc::getInstance().mem_get_largest_free_block();
                Riscv::w_stack_reg(A0,largestFreeBlock);
                break;
            }
            case THREAD_CREATE:
            {
                thread_t* handle = (thread_t*)Riscv::r_stack_reg(A1);
                void (*start_routine)(void*) = (void (*)(void*))Riscv::r_stack_reg(A2);
                void* arg = (void*)Riscv::r_stack_reg(A3);
                void* stack = (void*)Riscv::r_stack_reg(A4);
                TCB* thread = TCB::createThread((TCB::Body)start_routine, arg, (uint64*)stack);
                if (handle) *handle = (thread_t)thread;
                Riscv::w_stack_reg(A0, 0);
                break;
            }
            case THREAD_EXIT:
            {
                TCB::exit();
                break;
            }
            case THREAD_DISPATCH:
            {
                TCB::dispatch();
                break;
            }
            case THREAD_GET_ID:
            {
                int id=TCB::getThreadID();
                Riscv::w_stack_reg(A0,id);
                TCB::dispatch();
                break;
            }
            case SET_MAX_THREADS:
            {
                int n=Riscv::r_stack_reg(A1);
                Scheduler::setMaxThreads(n);
                break;
            }
            case SEM_OPEN:
            {
                _Semaphore** handle = (_Semaphore**)Riscv::r_stack_reg(A1);
                unsigned init = (unsigned)Riscv::r_stack_reg(A2);

                int ret = _Semaphore::createHandleSemaphore(handle, init);
                Riscv::w_stack_reg(A0, ret);
                break;
            }
            case SEM_CLOSE:
            {
                _Semaphore* sem = (_Semaphore*)Riscv::r_stack_reg(A1);
                if (!sem) {
                    Riscv::w_stack_reg(A0, -1);
                    break;
                }
                delete sem;
                Riscv::w_stack_reg(A0, 0);
                break;
            }
            case SEM_WAIT:
            {
                _Semaphore* sem = (_Semaphore*)Riscv::r_stack_reg(A1);
                if (!sem) {
                    Riscv::w_stack_reg(A0, -1);
                    break;
                }

                int ret = sem->wait();
                Riscv::w_stack_reg(A0, ret);
                break;
            }
            case SEM_SIGNAL:
            {
                _Semaphore* sem = (_Semaphore*)Riscv::r_stack_reg(A1);
                if (!sem) {
                    Riscv::w_stack_reg(A0, -1);
                    break;
                }

                sem->signal();
                Riscv::w_stack_reg(A0, 0);
                break;
            }
            case TIME_SLEEP:
            {
                break;
            }
            case GETC:
            {
                char c = __getc();
                Riscv::w_stack_reg(A0, c);
                break;
            }
            case PUTC:
            {
                __putc(r_stack_reg(A1));
                break;
            }
        }
    }
    else if (scause == 0x8000000000000001UL)
    {
        // interrupt: yes; cause code: supervisor software interrupt (CLINT; machine timer interrupt)
        mc_sip(SIP_SSIP);
        // TCB::timeSliceCounter++;
        // if (TCB::timeSliceCounter >= TCB::running->getTimeSlice())
        // {
        //     TCB::timeSliceCounter = 0;
        //     TCB::dispatch();
        // }
    }
    else if (scause == 0x8000000000000009UL)
    {
        // interrupt: yes; cause code: supervisor external interrupt (PLIC; could be keyboard)
        console_handler();
    }
    else
    {
        _printString("Unhandled exception, SCAUSE: ");
        _printInteger(scause, 16);
        _printString(", SEPC: ");
        _printInteger(sepc, 16);
        _printString("\n");
        while(1);
    }
    
    w_sstatus(sstatus);
    w_sepc(sepc);
}