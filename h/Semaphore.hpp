#ifndef _SEMAPHORE_HPP
#define _SEMAPHORE_HPP

#include "../h/tcb.hpp"
#include "../h/list.hpp"

class TCB;

class _Semaphore {
    private:
        int value;
        bool closed;
        List<TCB> blockedQueue;
    public:
        _Semaphore(int init=1);
        ~_Semaphore();
        static int createHandleSemaphore(_Semaphore** handle, unsigned init);

        int wait();
        void signal();

    protected:
        void block();
        void unblock();
};

#endif // _SEMAPHORE_HPP