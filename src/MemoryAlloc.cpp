//
// Created by os on 7/19/24.
//

#include "../h/MemoryAlloc.hpp"

MemoryAlloc::Chunk *MemoryAlloc::head = nullptr;
size_t MemoryAlloc::freeMemory = 0;
size_t MemoryAlloc::largestFreeBlock = 0;

MemoryAlloc::MemoryAlloc() {}

MemoryAlloc &MemoryAlloc::getInstance() {
    static MemoryAlloc instance;
    return instance;
}

void* MemoryAlloc::mem_alloc(size_t size) {
    if (size == 0 || !head) return nullptr;
    size = size * MEM_BLOCK_SIZE;
    Chunk* prev = nullptr;
    Chunk* curr = head;
    while (curr && curr->size < size) {
        prev = curr;
        curr = curr->next;
    }
    if (!curr) return nullptr; 
    if (curr->size >= size + MEM_BLOCK_SIZE) {
        Chunk* newChunk = (Chunk*)((char*)curr + MEM_BLOCK_SIZE + size);
        newChunk->size = curr->size - size - MEM_BLOCK_SIZE;
        newChunk->next = curr->next;
        curr->size = size;
        if (prev) prev->next = newChunk;
        else head = newChunk;
    } else {
        if (prev) prev->next = curr->next;
        else head = curr->next;
    }
    freeMemory -= curr->size + MEM_BLOCK_SIZE;
    updateLargest();
    return (char*)curr + MEM_BLOCK_SIZE;
}
void MemoryAlloc::tryToJoin(Chunk *curr) {
    while (curr && curr->next &&
           (char*)curr + MEM_BLOCK_SIZE + curr->size == (char*)curr->next) {
        curr->size += MEM_BLOCK_SIZE + curr->next->size;
        curr->next = curr->next->next;
    }
}

int MemoryAlloc::mem_free(void *mem) {
    if (mem == nullptr || (char*)mem < HEAP_START_ADDR || (char*)mem >= HEAP_END_ADDR)
        return -1;
    Chunk *blk = (Chunk*)((char*)mem - MEM_BLOCK_SIZE);
    if (!head || blk < head) {
        blk->next = head;
        head = blk;
    } else {
        Chunk* curr = head;
        while (curr->next && curr->next < blk) {
            curr = curr->next;
        }
        blk->next = curr->next;
        curr->next = blk;
    }
    freeMemory += blk->size + MEM_BLOCK_SIZE;
    tryToJoin(blk);
    if (blk != head) {
        Chunk* curr = head;
        while (curr->next != blk) curr = curr->next;
        tryToJoin(curr);
    }
    updateLargest();
    return 0;
}
void MemoryAlloc::updateLargest() {
    size_t largest = 0;
    for (Chunk *curr = head; curr != nullptr; curr = curr->next) {
        if (curr->size > largest)
            largest = curr->size;
    }
    largestFreeBlock = largest;
}

size_t MemoryAlloc::mem_get_free_space() {
    return freeMemory;
}

size_t MemoryAlloc::mem_get_largest_free_block() {
    return largestFreeBlock;
}
