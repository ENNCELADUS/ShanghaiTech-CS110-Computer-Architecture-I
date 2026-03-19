#include "queue.h"
#include <math.h>
#include <stdlib.h>
#include <stdio.h>

Queue *queue_create(void)
{
  Queue *queue = malloc(sizeof(Queue));
  if (queue == NULL)
  {
    fprintf(stderr, "queue_create: failed to allocate queue\n");
    return NULL;
  }

  queue->size = 0;
  queue->capacity = QUEUE_INITIAL_CAPACITY;
  queue->data = malloc(sizeof(double) * queue->capacity);
  if (queue->data == NULL)
  {
    fprintf(stderr, "queue_create: failed to allocate queue data\n");
    free(queue);
    return NULL;
  }

  return queue;
}

void push(Queue *queue, double element)
{
  if (queue == NULL)
  {
    fprintf(stderr, "push: queue is NULL\n");
    return;
  }

  if (queue->size == queue->capacity)
  {
    int capacity = queue->capacity * 2;
    double *new_data = realloc(queue->data, sizeof(double) * capacity);

    if (new_data == NULL)
    {
      fprintf(stderr, "push: failed to grow queue\n");
      return;
    }

    queue->data = new_data;
    queue->capacity = capacity;
  }

  int insert_index = queue->size % queue->capacity;
  queue->data[insert_index] = element;
  queue->size++;
}

double back(Queue *queue)
{
  if (queue == NULL)
  {
    fprintf(stderr, "back: queue is NULL\n");
    return NAN;
  }

  if (queue->size == 0)
  {
    fprintf(stderr, "back: queue is empty\n");
    return NAN;
  }

  return queue->data[queue->size - 1];
}

void queue_free(Queue *queue)
{
  if (queue == NULL)
  {
    return;
  }

  free(queue->data);
  free(queue);
}

void another_queue_free(Queue **queue)
{
  if (queue == NULL || *queue == NULL)
  {
    return;
  }

  queue_free(*queue);
  *queue = NULL;
}
