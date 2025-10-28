// #include "../../h/syscall_cpp.hpp"
// #include "printing.hpp"

// static volatile bool finished[20]; 
// static int activeThreads = 0;

// class testThread:public Thread{
//     public:
//         Semaphore* sem; 

//         testThread(Semaphore* s) : sem(s) {}
//         virtual void run()override{
//             int tmp=getThreadID();
//             for(int i=0;i<5;i++){
//                 printString("Hello! Thread: ");
//                 printInt(tmp);
//                 printString("\n");
//                 for(int j=0;j<10000;j++){
//                     for(int k=0;k<30000;k++);
//                     dispatch();
//                 }
//             }
//             if (--activeThreads == 0)
//                 sem->signal();
//         }

// };

// void set_max_threads_test(){
//     testThread *threads[20];
//     activeThreads = 20;
//     Semaphore sem(0);
//     for(int i=0;i<20;i++){
//         threads[i]=new testThread(&sem);
//     }

//     for(int i=0;i<20;i++){
//         threads[i]->start();
//     }

//     sem.wait();
//     printString("All threads finished!\n");

//     for(int i=0;i<20;i++){
//         delete threads[i];
//     }


// }