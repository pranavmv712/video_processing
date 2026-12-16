The hardware used for the project are OV7670 camera module and DE10 cyclone V SoC FPGA from Intel.

50Mhz clock is available in the FPGA. But for standard VGA the clock used is 25MHz and from the datasheet of the camera module the maximum clock frequency that can be used is 48MHz. So the clock division is required.

The clock_div module is to divide the 50MHz clock to 25MHz and this will be using for camera module and VGA.



The vga_controller module generates the timing signals for the VGA output of the standard 640x480 format and 60Hz refresh rate.

https://faculty-web.msoe.edu/johnsontimoj/EE3921/files3921/vga_basics.pdf

