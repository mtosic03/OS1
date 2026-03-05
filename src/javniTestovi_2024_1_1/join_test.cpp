#include "../../h/syscall_cpp.hpp"
#include "printing.hpp"

Thread* threads[3];

class A: public Thread {
    public:
        virtual void run () override {
            printString("Thread A started!\n");
            printString("IdA: ");
            int id=threads[2]->getThreadId();
            printInt(id);
            printString("\n");
            threads[2]->join();
            printString("Thread A continued!\n");
            for(int i = 0; i < 10000; i++){
                for(int j = 0; j < 30000; j++){

                }
                thread_dispatch();
            }
            printString("Thread A ended!\n");
        }
};


class B: public Thread {
    public:
        virtual void run () override {
            printString("Thread B started!\n");
            printString("IdB: ");
            int id=threads[1]->getThreadId();
            printInt(id);
            printString("\n");
            threads[2]->join();
            
            for(int i = 0; i < 10000; i++){
                for(int j = 0; j < 30000; j++){

                }
                thread_dispatch();
            }
            printString("Thread B ended!\n");
        }
};


class C: public Thread {
    public:
        virtual void run () override {
            printString("Thread C started!\n");
            printString("IdC: ");
            int id=threads[0]->getThreadId();
            printInt(id);
            printString("\n");
            for(int i = 0; i < 10000; i++){
                for(int j = 0; j < 30000; j++){

                }
                thread_dispatch();
            }
            printString("Thread C ended!\n");
        }
};

void thread_join_test(){

    threads[0] = new A();
    threads[1] = new B();
    threads[2] = new C();

    for (int i = 0; i < 3; i++) threads[i]->start();

    // C se završava prva, A i B je čekaju.
    // Kad se A završi, znači i C i B su već gotove.
    threads[0]->join();

    printString("All threads finished!\n");
}
