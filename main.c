#include <stdint.h>
#include "soc_emu_gpio.h"
#include "soc_uart.h"

static void print_hex8(uint8_t v){
    const char *hex = "0123456789ABCDEF";
    char out[7];
    out[0]='0'; out[1]='x';
    out[2]=hex[(v>>4)&0xF];
    out[3]=hex[v&0xF];
    out[4]='\r'; out[5]='\n'; out[6]=0;
    uart_puts(out);
}

int main(void){
    uart_init(115200);
    emu_gpio_init();

    uint8_t sw_value = 1;

    uart_puts("\nQEMU virt / RV32IM\n");
    uart_puts("u=up, d=down\n");

    for(;;){
        if (uart_tstc()){
            char c = uart_getc();
            if (c=='u' && sw_value<0xFF) sw_value++;
            else if (c=='d' && sw_value>0x00) sw_value--;
            emu_gpio_write_port(sw_value);

            uart_puts("GPIO State: ");
            print_hex8(sw_value);
        }
    }
}
