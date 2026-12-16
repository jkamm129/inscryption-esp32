from machine import UART
import machine

uart = UART(1, baudrate=115200, tx=33, rx=32)
uart.write("Init")

endloop = machine.Pin(21, machine.Pin.IN, machine.Pin.PULL_UP)
led = machine.Pin(2, machine.Pin.OUT)

while endloop.value() == 1:
    uart.write("Pin 21: " + str(endloop.value()) + "\n")
    led.value(not led.value())
    machine.sleep(500)