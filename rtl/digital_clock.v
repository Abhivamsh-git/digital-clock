module Digital_Clock(
    input clk,
    input reset,
    input set_time,
    input [5:0] set_min,
    input [5:0] set_sec,
    output reg [3:0] Anode_Activation,
    output reg [6:0] Cathode_Activation,
    output reg [4:0] hrs
);

    reg [5:0] secs;
    reg [5:0] mins;
    wire clk_1Hz;
   // New register for storing set time hours
    clock_divider cd(clk, clkout);

    always @(posedge clkout or posedge reset) begin
        if (reset == 1'b1) begin // Reset or set time enable
            secs <= 0;
            mins <= 0;
            hrs <= 0;
            // Set hours from input
            if(set_time == 1'b1)
            begin
            mins <= set_min;
            secs <= set_sec;
            end
            end
         else begin
            secs <= secs + 1;
            if (secs == 59) begin
                secs <= 0;
                mins <= mins + 1;
                if (mins == 59) begin
                    mins <= 0;
                    hrs <= hrs + 1;
                    if (hrs == 23) begin
                        hrs <= 0;
                    end
                end
            end
        end
    end

    reg [3:0] LED_BCD;
    reg [19:0] refresh_counter;
    wire [1:0] LED_activation_counter;

    always @(posedge clk or posedge reset) begin
        if (reset == 1) begin
            refresh_counter <= 0;
        end else begin
            refresh_counter <= refresh_counter + 1;
        end
    end
     assign LED_activation_counter = refresh_counter[19:18];

always @(*)
    begin
        case(LED_activation_counter)
        2'b00: begin
            Anode_Activation = 4'b0111; 
            // activate LED1 and Deactivate LED2, LED3, LED4
            LED_BCD = mins/10;
            // the first digit of the 16-bit number
              end
        2'b01: begin
            Anode_Activation = 4'b1011; 
            // activate LED2 and Deactivate LED1, LED3, LED4
            LED_BCD = mins %10;
            // the second digit of the 16-bit number
              end
        2'b10: begin
            Anode_Activation = 4'b1101; 
            // activate LED3 and Deactivate LED2, LED1, LED4
            LED_BCD = secs/10;
            // the third digit of the 16-bit number
                end
        2'b11: begin
            Anode_Activation = 4'b1110; 
            // activate LED4 and Deactivate LED2, LED3, LED1
            LED_BCD = secs % 10;
            // the fourth digit of the 16-bit number    
               end
        endcase
    end
    
    always @(*)
    begin
        case(LED_BCD)
        4'b0000: Cathode_Activation = 7'b0000001; // "0"     
        4'b0001: Cathode_Activation = 7'b1001111; // "1" 
        4'b0010: Cathode_Activation = 7'b0010010; // "2" 
        4'b0011: Cathode_Activation = 7'b0000110; // "3" 
        4'b0100: Cathode_Activation = 7'b1001100; // "4" 
        4'b0101: Cathode_Activation = 7'b0100100; // "5" 
        4'b0110: Cathode_Activation = 7'b0100000; // "6" 
        4'b0111: Cathode_Activation = 7'b0001111; // "7" 
        4'b1000: Cathode_Activation = 7'b0000000; // "8"     
        4'b1001: Cathode_Activation = 7'b0000100; // "9" 
        default: Cathode_Activation = 7'b0000001; // "0"
        endcase
    end
endmodule
