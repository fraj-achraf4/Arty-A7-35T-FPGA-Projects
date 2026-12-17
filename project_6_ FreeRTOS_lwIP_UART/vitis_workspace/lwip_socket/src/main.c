#include <stdio.h>
#include "xparameters.h"
#include "netif/xadapter.h"
#include "lwip/sockets.h"
#include "FreeRTOS.h"
#include "task.h"
#include "queue.h"

#define PORT 7         // UDP Echo/Monitor Port
#define QUEUE_SIZE 10

QueueHandle_t xPacketQueue;

// Task 1: Ethernet Receiver (The Producer)
void Task_Ethernet_RX(void *p) {
    int sock;
    struct sockaddr_in address;
    char buffer[1024];
    int nBytes;

    // Create UDP Socket
    if ((sock = lwip_socket(AF_INET, SOCK_DGRAM, 0)) < 0) {
        vTaskDelete(NULL);
    }

    address.sin_family = AF_INET;
    address.sin_port = htons(PORT);
    address.sin_addr.s_addr = INADDR_ANY;

    lwip_bind(sock, (struct sockaddr *)&address, sizeof(address));

    while (1) {
        // Blocks until a UDP packet is received
        nBytes = lwip_recvfrom(sock, buffer, sizeof(buffer), 0, NULL, NULL);
        if (nBytes > 0) {
            // Signal Task_Monitor that data arrived (In IDS, you'd send the buffer pointer)
            uint32_t bytes_received = (uint32_t)nBytes;
            xQueueSend(xPacketQueue, &bytes_received, portMAX_DELAY);
        }
    }
}

// Task 2: Monitor/Inference (The Consumer)
void Task_Monitor(void *p) {
    uint32_t rx_size;
    uint32_t total_packets = 0;

    while (1) {
        if (xQueueReceive(xPacketQueue, &rx_size, portMAX_DELAY)) {
            total_packets++;
            xil_printf("[%d] Packet RX: %d bytes\r\n", total_packets, rx_size);
            
            // This is where your IDS logic (Task_AI_Inference) would live
            // e.g., run_model(buffer);
        }
    }
}

int main() {
    xPacketQueue = xQueueCreate(QUEUE_SIZE, sizeof(uint32_t));

    // Start lwIP TCPIP Thread and Hardware initialization here
    // lwip_init() -> IP Addr config -> network_thread_setup()

    xTaskCreate(Task_Ethernet_RX, "Eth_RX", 2048, NULL, 3, NULL);
    xTaskCreate(Task_Monitor, "Monitor", 2048, NULL, 2, NULL);

    vTaskStartScheduler();
    return 0;
}