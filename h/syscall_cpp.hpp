#ifndef _syscall_cpp_hpp_
#define _syscall_cpp_hpp_

#include "../lib/hw.h"
#include "syscall_c.hpp"

class Thread{
    private:
        thread_t handle;
        void (*body)(void*);
        void* arg;
    protected:
        Thread();
        virtual void run(){};
    public:
        Thread(void (*body)(void*), void* arg);
        virtual ~Thread();
        static void wrapper(void*);

        int start();

        static void dispatch();
        static int sleep(time_t time);
};  

class Semaphore{
    private :
        sem_t handle;
    public:
        Semaphore(int value);
        virtual ~Semaphore();
        int wait();
        int signal();
};

class PeriodicThread : public Thread{
    public:
        void terminate();
    protected:
        PeriodicThread(unsigned period);
        virtual void periodicActivation() {};
    private:
        time_t period;
};

class Console{
    public:
        static char getc();
        static void putc(char c);
};

class Resource{
    public:
        Resource(int N);

        void take(int num_of_instances);

        int give_back(int num_of_instances);
    private:

        Semaphore *sem;
        Semaphore *mutex;
        int N;
        int taken;
        int waiting;

};
#endif //_syscall_cpp_hpp_