// Generator : SpinalHDL v1.13.0    git head : d9d72474863badf47d8585d187f3e04ae4749c59
// Component : gpio_wb_32b
// SPDX-FileCopyrightText: 2026 aesc silicon
// 
// SPDX-License-Identifier: CERN-OHL-W-2.0

`timescale 1ns/1ps

module gpio_wb_32b (
  input  wire          io_bus_CYC,
  input  wire          io_bus_STB,
  output wire          io_bus_ACK,
  input  wire          io_bus_WE,
  input  wire [9:0]    io_bus_ADR,
  output reg  [31:0]   io_bus_DAT_MISO,
  input  wire [31:0]   io_bus_DAT_MOSI,
  input  wire [31:0]   io_gpio_pins_read,
  output wire [31:0]   io_gpio_pins_write,
  output wire [31:0]   io_gpio_pins_writeEnable,
  output wire          io_interrupt,
  input  wire          clk,
  input  wire          reset
);

  reg        [31:0]   ctrl_io_config_write;
  reg        [31:0]   ctrl_io_config_direction;
  reg        [31:0]   ctrl_io_irqHigh_pending;
  reg        [31:0]   ctrl_io_irqLow_pending;
  reg        [31:0]   ctrl_io_irqRise_pending;
  reg        [31:0]   ctrl_io_irqFall_pending;
  reg        [31:0]   interruptCtrl_4_io_inputs;
  reg        [31:0]   interruptCtrl_4_io_clears;
  reg        [31:0]   interruptCtrl_5_io_inputs;
  reg        [31:0]   interruptCtrl_5_io_clears;
  reg        [31:0]   interruptCtrl_6_io_inputs;
  reg        [31:0]   interruptCtrl_6_io_clears;
  reg        [31:0]   interruptCtrl_7_io_inputs;
  reg        [31:0]   interruptCtrl_7_io_clears;
  wire       [31:0]   ctrl_io_gpio_pins_write;
  wire       [31:0]   ctrl_io_gpio_pins_writeEnable;
  wire       [31:0]   ctrl_io_value;
  wire                ctrl_io_interrupt;
  wire       [31:0]   ctrl_io_irqHigh_valid;
  wire       [31:0]   ctrl_io_irqLow_valid;
  wire       [31:0]   ctrl_io_irqRise_valid;
  wire       [31:0]   ctrl_io_irqFall_valid;
  wire       [31:0]   mapper_idCtrl_io_header;
  wire       [31:0]   mapper_idCtrl_io_version;
  wire       [31:0]   interruptCtrl_4_io_pendings;
  wire       [31:0]   interruptCtrl_5_io_pendings;
  wire       [31:0]   interruptCtrl_6_io_pendings;
  wire       [31:0]   interruptCtrl_7_io_pendings;
  wire       [11:0]   _zz_2;
  wire                _zz_1;
  reg                 _zz_io_bus_ACK;
  reg        [31:0]   io_masks_driver;
  reg        [31:0]   io_masks_driver_1;
  reg        [31:0]   io_masks_driver_2;
  reg        [31:0]   io_masks_driver_3;
  reg                 _zz_io_bus_DAT_MISO;
  reg                 _zz_io_bus_DAT_MISO_1;
  reg                 _zz_io_bus_DAT_MISO_2;
  reg                 _zz_io_bus_DAT_MISO_3;
  reg                 _zz_io_bus_DAT_MISO_4;
  reg                 _zz_io_bus_DAT_MISO_5;
  reg                 _zz_io_bus_DAT_MISO_6;
  reg                 _zz_io_bus_DAT_MISO_7;
  reg                 _zz_io_bus_DAT_MISO_8;
  reg                 _zz_io_bus_DAT_MISO_9;
  reg                 _zz_io_bus_DAT_MISO_10;
  reg                 _zz_io_bus_DAT_MISO_11;
  reg                 _zz_io_bus_DAT_MISO_12;
  reg                 _zz_io_bus_DAT_MISO_13;
  reg                 _zz_io_bus_DAT_MISO_14;
  reg                 _zz_io_bus_DAT_MISO_15;
  reg                 _zz_io_bus_DAT_MISO_16;
  reg                 _zz_io_bus_DAT_MISO_17;
  reg                 _zz_io_bus_DAT_MISO_18;
  reg                 _zz_io_bus_DAT_MISO_19;
  reg                 _zz_io_bus_DAT_MISO_20;
  reg                 _zz_io_bus_DAT_MISO_21;
  reg                 _zz_io_bus_DAT_MISO_22;
  reg                 _zz_io_bus_DAT_MISO_23;
  reg                 _zz_io_bus_DAT_MISO_24;
  reg                 _zz_io_bus_DAT_MISO_25;
  reg                 _zz_io_bus_DAT_MISO_26;
  reg                 _zz_io_bus_DAT_MISO_27;
  reg                 _zz_io_bus_DAT_MISO_28;
  reg                 _zz_io_bus_DAT_MISO_29;
  reg                 _zz_io_bus_DAT_MISO_30;
  reg                 _zz_io_bus_DAT_MISO_31;
  reg                 _zz_io_bus_DAT_MISO_32;
  reg                 _zz_io_bus_DAT_MISO_33;
  reg                 _zz_io_bus_DAT_MISO_34;
  reg                 _zz_io_bus_DAT_MISO_35;
  reg                 _zz_io_bus_DAT_MISO_36;
  reg                 _zz_io_bus_DAT_MISO_37;
  reg                 _zz_io_bus_DAT_MISO_38;
  reg                 _zz_io_bus_DAT_MISO_39;
  reg                 _zz_io_bus_DAT_MISO_40;
  reg                 _zz_io_bus_DAT_MISO_41;
  reg                 _zz_io_bus_DAT_MISO_42;
  reg                 _zz_io_bus_DAT_MISO_43;
  reg                 _zz_io_bus_DAT_MISO_44;
  reg                 _zz_io_bus_DAT_MISO_45;
  reg                 _zz_io_bus_DAT_MISO_46;
  reg                 _zz_io_bus_DAT_MISO_47;
  reg                 _zz_io_bus_DAT_MISO_48;
  reg                 _zz_io_bus_DAT_MISO_49;
  reg                 _zz_io_bus_DAT_MISO_50;
  reg                 _zz_io_bus_DAT_MISO_51;
  reg                 _zz_io_bus_DAT_MISO_52;
  reg                 _zz_io_bus_DAT_MISO_53;
  reg                 _zz_io_bus_DAT_MISO_54;
  reg                 _zz_io_bus_DAT_MISO_55;
  reg                 _zz_io_bus_DAT_MISO_56;
  reg                 _zz_io_bus_DAT_MISO_57;
  reg                 _zz_io_bus_DAT_MISO_58;
  reg                 _zz_io_bus_DAT_MISO_59;
  reg                 _zz_io_bus_DAT_MISO_60;
  reg                 _zz_io_bus_DAT_MISO_61;
  reg                 _zz_io_bus_DAT_MISO_62;
  reg                 _zz_io_bus_DAT_MISO_63;

  assign _zz_2 = ({2'd0,io_bus_ADR} <<< 2'd2);
  GpioCtrl ctrl (
    .io_gpio_pins_read        (io_gpio_pins_read[31:0]            ), //i
    .io_gpio_pins_write       (ctrl_io_gpio_pins_write[31:0]      ), //o
    .io_gpio_pins_writeEnable (ctrl_io_gpio_pins_writeEnable[31:0]), //o
    .io_config_write          (ctrl_io_config_write[31:0]         ), //i
    .io_config_direction      (ctrl_io_config_direction[31:0]     ), //i
    .io_value                 (ctrl_io_value[31:0]                ), //o
    .io_interrupt             (ctrl_io_interrupt                  ), //o
    .io_irqHigh_valid         (ctrl_io_irqHigh_valid[31:0]        ), //o
    .io_irqHigh_pending       (ctrl_io_irqHigh_pending[31:0]      ), //i
    .io_irqLow_valid          (ctrl_io_irqLow_valid[31:0]         ), //o
    .io_irqLow_pending        (ctrl_io_irqLow_pending[31:0]       ), //i
    .io_irqRise_valid         (ctrl_io_irqRise_valid[31:0]        ), //o
    .io_irqRise_pending       (ctrl_io_irqRise_pending[31:0]      ), //i
    .io_irqFall_valid         (ctrl_io_irqFall_valid[31:0]        ), //o
    .io_irqFall_pending       (ctrl_io_irqFall_pending[31:0]      ), //i
    .clk                      (clk                                ), //i
    .reset                    (reset                              )  //i
  );
  IpIdentificationCtrl mapper_idCtrl (
    .io_header  (mapper_idCtrl_io_header[31:0] ), //o
    .io_version (mapper_idCtrl_io_version[31:0]), //o
    .clk        (clk                           ), //i
    .reset      (reset                         )  //i
  );
  InterruptCtrl interruptCtrl_4 (
    .io_inputs   (interruptCtrl_4_io_inputs[31:0]  ), //i
    .io_clears   (interruptCtrl_4_io_clears[31:0]  ), //i
    .io_masks    (io_masks_driver[31:0]            ), //i
    .io_pendings (interruptCtrl_4_io_pendings[31:0]), //o
    .clk         (clk                              ), //i
    .reset       (reset                            )  //i
  );
  InterruptCtrl interruptCtrl_5 (
    .io_inputs   (interruptCtrl_5_io_inputs[31:0]  ), //i
    .io_clears   (interruptCtrl_5_io_clears[31:0]  ), //i
    .io_masks    (io_masks_driver_1[31:0]          ), //i
    .io_pendings (interruptCtrl_5_io_pendings[31:0]), //o
    .clk         (clk                              ), //i
    .reset       (reset                            )  //i
  );
  InterruptCtrl interruptCtrl_6 (
    .io_inputs   (interruptCtrl_6_io_inputs[31:0]  ), //i
    .io_clears   (interruptCtrl_6_io_clears[31:0]  ), //i
    .io_masks    (io_masks_driver_2[31:0]          ), //i
    .io_pendings (interruptCtrl_6_io_pendings[31:0]), //o
    .clk         (clk                              ), //i
    .reset       (reset                            )  //i
  );
  InterruptCtrl interruptCtrl_7 (
    .io_inputs   (interruptCtrl_7_io_inputs[31:0]  ), //i
    .io_clears   (interruptCtrl_7_io_clears[31:0]  ), //i
    .io_masks    (io_masks_driver_3[31:0]          ), //i
    .io_pendings (interruptCtrl_7_io_pendings[31:0]), //o
    .clk         (clk                              ), //i
    .reset       (reset                            )  //i
  );
  assign io_gpio_pins_write = ctrl_io_gpio_pins_write;
  assign io_gpio_pins_writeEnable = ctrl_io_gpio_pins_writeEnable;
  assign io_interrupt = ctrl_io_interrupt;
  always @(*) begin
    io_bus_DAT_MISO = 32'h0;
    case(_zz_2)
      12'h0 : begin
        io_bus_DAT_MISO[31 : 0] = mapper_idCtrl_io_header;
      end
      12'h004 : begin
        io_bus_DAT_MISO[31 : 0] = mapper_idCtrl_io_version;
      end
      12'h008 : begin
        io_bus_DAT_MISO[31 : 0] = {16'h0001,16'h0020};
      end
      12'h018 : begin
        io_bus_DAT_MISO[31 : 0] = interruptCtrl_4_io_pendings;
      end
      12'h01c : begin
        io_bus_DAT_MISO[31 : 0] = io_masks_driver;
      end
      12'h020 : begin
        io_bus_DAT_MISO[31 : 0] = interruptCtrl_5_io_pendings;
      end
      12'h024 : begin
        io_bus_DAT_MISO[31 : 0] = io_masks_driver_1;
      end
      12'h028 : begin
        io_bus_DAT_MISO[31 : 0] = interruptCtrl_6_io_pendings;
      end
      12'h02c : begin
        io_bus_DAT_MISO[31 : 0] = io_masks_driver_2;
      end
      12'h030 : begin
        io_bus_DAT_MISO[31 : 0] = interruptCtrl_7_io_pendings;
      end
      12'h034 : begin
        io_bus_DAT_MISO[31 : 0] = io_masks_driver_3;
      end
      12'h00c : begin
        io_bus_DAT_MISO[0 : 0] = ctrl_io_value[0];
        io_bus_DAT_MISO[1 : 1] = ctrl_io_value[1];
        io_bus_DAT_MISO[2 : 2] = ctrl_io_value[2];
        io_bus_DAT_MISO[3 : 3] = ctrl_io_value[3];
        io_bus_DAT_MISO[4 : 4] = ctrl_io_value[4];
        io_bus_DAT_MISO[5 : 5] = ctrl_io_value[5];
        io_bus_DAT_MISO[6 : 6] = ctrl_io_value[6];
        io_bus_DAT_MISO[7 : 7] = ctrl_io_value[7];
        io_bus_DAT_MISO[8 : 8] = ctrl_io_value[8];
        io_bus_DAT_MISO[9 : 9] = ctrl_io_value[9];
        io_bus_DAT_MISO[10 : 10] = ctrl_io_value[10];
        io_bus_DAT_MISO[11 : 11] = ctrl_io_value[11];
        io_bus_DAT_MISO[12 : 12] = ctrl_io_value[12];
        io_bus_DAT_MISO[13 : 13] = ctrl_io_value[13];
        io_bus_DAT_MISO[14 : 14] = ctrl_io_value[14];
        io_bus_DAT_MISO[15 : 15] = ctrl_io_value[15];
        io_bus_DAT_MISO[16 : 16] = ctrl_io_value[16];
        io_bus_DAT_MISO[17 : 17] = ctrl_io_value[17];
        io_bus_DAT_MISO[18 : 18] = ctrl_io_value[18];
        io_bus_DAT_MISO[19 : 19] = ctrl_io_value[19];
        io_bus_DAT_MISO[20 : 20] = ctrl_io_value[20];
        io_bus_DAT_MISO[21 : 21] = ctrl_io_value[21];
        io_bus_DAT_MISO[22 : 22] = ctrl_io_value[22];
        io_bus_DAT_MISO[23 : 23] = ctrl_io_value[23];
        io_bus_DAT_MISO[24 : 24] = ctrl_io_value[24];
        io_bus_DAT_MISO[25 : 25] = ctrl_io_value[25];
        io_bus_DAT_MISO[26 : 26] = ctrl_io_value[26];
        io_bus_DAT_MISO[27 : 27] = ctrl_io_value[27];
        io_bus_DAT_MISO[28 : 28] = ctrl_io_value[28];
        io_bus_DAT_MISO[29 : 29] = ctrl_io_value[29];
        io_bus_DAT_MISO[30 : 30] = ctrl_io_value[30];
        io_bus_DAT_MISO[31 : 31] = ctrl_io_value[31];
      end
      12'h010 : begin
        io_bus_DAT_MISO[0 : 0] = _zz_io_bus_DAT_MISO;
        io_bus_DAT_MISO[1 : 1] = _zz_io_bus_DAT_MISO_2;
        io_bus_DAT_MISO[2 : 2] = _zz_io_bus_DAT_MISO_4;
        io_bus_DAT_MISO[3 : 3] = _zz_io_bus_DAT_MISO_6;
        io_bus_DAT_MISO[4 : 4] = _zz_io_bus_DAT_MISO_8;
        io_bus_DAT_MISO[5 : 5] = _zz_io_bus_DAT_MISO_10;
        io_bus_DAT_MISO[6 : 6] = _zz_io_bus_DAT_MISO_12;
        io_bus_DAT_MISO[7 : 7] = _zz_io_bus_DAT_MISO_14;
        io_bus_DAT_MISO[8 : 8] = _zz_io_bus_DAT_MISO_16;
        io_bus_DAT_MISO[9 : 9] = _zz_io_bus_DAT_MISO_18;
        io_bus_DAT_MISO[10 : 10] = _zz_io_bus_DAT_MISO_20;
        io_bus_DAT_MISO[11 : 11] = _zz_io_bus_DAT_MISO_22;
        io_bus_DAT_MISO[12 : 12] = _zz_io_bus_DAT_MISO_24;
        io_bus_DAT_MISO[13 : 13] = _zz_io_bus_DAT_MISO_26;
        io_bus_DAT_MISO[14 : 14] = _zz_io_bus_DAT_MISO_28;
        io_bus_DAT_MISO[15 : 15] = _zz_io_bus_DAT_MISO_30;
        io_bus_DAT_MISO[16 : 16] = _zz_io_bus_DAT_MISO_32;
        io_bus_DAT_MISO[17 : 17] = _zz_io_bus_DAT_MISO_34;
        io_bus_DAT_MISO[18 : 18] = _zz_io_bus_DAT_MISO_36;
        io_bus_DAT_MISO[19 : 19] = _zz_io_bus_DAT_MISO_38;
        io_bus_DAT_MISO[20 : 20] = _zz_io_bus_DAT_MISO_40;
        io_bus_DAT_MISO[21 : 21] = _zz_io_bus_DAT_MISO_42;
        io_bus_DAT_MISO[22 : 22] = _zz_io_bus_DAT_MISO_44;
        io_bus_DAT_MISO[23 : 23] = _zz_io_bus_DAT_MISO_46;
        io_bus_DAT_MISO[24 : 24] = _zz_io_bus_DAT_MISO_48;
        io_bus_DAT_MISO[25 : 25] = _zz_io_bus_DAT_MISO_50;
        io_bus_DAT_MISO[26 : 26] = _zz_io_bus_DAT_MISO_52;
        io_bus_DAT_MISO[27 : 27] = _zz_io_bus_DAT_MISO_54;
        io_bus_DAT_MISO[28 : 28] = _zz_io_bus_DAT_MISO_56;
        io_bus_DAT_MISO[29 : 29] = _zz_io_bus_DAT_MISO_58;
        io_bus_DAT_MISO[30 : 30] = _zz_io_bus_DAT_MISO_60;
        io_bus_DAT_MISO[31 : 31] = _zz_io_bus_DAT_MISO_62;
      end
      12'h014 : begin
        io_bus_DAT_MISO[0 : 0] = _zz_io_bus_DAT_MISO_1;
        io_bus_DAT_MISO[1 : 1] = _zz_io_bus_DAT_MISO_3;
        io_bus_DAT_MISO[2 : 2] = _zz_io_bus_DAT_MISO_5;
        io_bus_DAT_MISO[3 : 3] = _zz_io_bus_DAT_MISO_7;
        io_bus_DAT_MISO[4 : 4] = _zz_io_bus_DAT_MISO_9;
        io_bus_DAT_MISO[5 : 5] = _zz_io_bus_DAT_MISO_11;
        io_bus_DAT_MISO[6 : 6] = _zz_io_bus_DAT_MISO_13;
        io_bus_DAT_MISO[7 : 7] = _zz_io_bus_DAT_MISO_15;
        io_bus_DAT_MISO[8 : 8] = _zz_io_bus_DAT_MISO_17;
        io_bus_DAT_MISO[9 : 9] = _zz_io_bus_DAT_MISO_19;
        io_bus_DAT_MISO[10 : 10] = _zz_io_bus_DAT_MISO_21;
        io_bus_DAT_MISO[11 : 11] = _zz_io_bus_DAT_MISO_23;
        io_bus_DAT_MISO[12 : 12] = _zz_io_bus_DAT_MISO_25;
        io_bus_DAT_MISO[13 : 13] = _zz_io_bus_DAT_MISO_27;
        io_bus_DAT_MISO[14 : 14] = _zz_io_bus_DAT_MISO_29;
        io_bus_DAT_MISO[15 : 15] = _zz_io_bus_DAT_MISO_31;
        io_bus_DAT_MISO[16 : 16] = _zz_io_bus_DAT_MISO_33;
        io_bus_DAT_MISO[17 : 17] = _zz_io_bus_DAT_MISO_35;
        io_bus_DAT_MISO[18 : 18] = _zz_io_bus_DAT_MISO_37;
        io_bus_DAT_MISO[19 : 19] = _zz_io_bus_DAT_MISO_39;
        io_bus_DAT_MISO[20 : 20] = _zz_io_bus_DAT_MISO_41;
        io_bus_DAT_MISO[21 : 21] = _zz_io_bus_DAT_MISO_43;
        io_bus_DAT_MISO[22 : 22] = _zz_io_bus_DAT_MISO_45;
        io_bus_DAT_MISO[23 : 23] = _zz_io_bus_DAT_MISO_47;
        io_bus_DAT_MISO[24 : 24] = _zz_io_bus_DAT_MISO_49;
        io_bus_DAT_MISO[25 : 25] = _zz_io_bus_DAT_MISO_51;
        io_bus_DAT_MISO[26 : 26] = _zz_io_bus_DAT_MISO_53;
        io_bus_DAT_MISO[27 : 27] = _zz_io_bus_DAT_MISO_55;
        io_bus_DAT_MISO[28 : 28] = _zz_io_bus_DAT_MISO_57;
        io_bus_DAT_MISO[29 : 29] = _zz_io_bus_DAT_MISO_59;
        io_bus_DAT_MISO[30 : 30] = _zz_io_bus_DAT_MISO_61;
        io_bus_DAT_MISO[31 : 31] = _zz_io_bus_DAT_MISO_63;
      end
      default : begin
      end
    endcase
  end

  assign _zz_1 = (((io_bus_CYC && io_bus_STB) && ((io_bus_CYC && io_bus_ACK) && io_bus_STB)) && io_bus_WE);
  assign io_bus_ACK = (_zz_io_bus_ACK && io_bus_STB);
  always @(*) begin
    interruptCtrl_4_io_clears = 32'h0;
    case(_zz_2)
      12'h018 : begin
        if(_zz_1) begin
          interruptCtrl_4_io_clears = io_bus_DAT_MOSI[31 : 0];
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    interruptCtrl_5_io_clears = 32'h0;
    case(_zz_2)
      12'h020 : begin
        if(_zz_1) begin
          interruptCtrl_5_io_clears = io_bus_DAT_MOSI[31 : 0];
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    interruptCtrl_6_io_clears = 32'h0;
    case(_zz_2)
      12'h028 : begin
        if(_zz_1) begin
          interruptCtrl_6_io_clears = io_bus_DAT_MOSI[31 : 0];
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    interruptCtrl_7_io_clears = 32'h0;
    case(_zz_2)
      12'h030 : begin
        if(_zz_1) begin
          interruptCtrl_7_io_clears = io_bus_DAT_MOSI[31 : 0];
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    ctrl_io_config_write[0] = _zz_io_bus_DAT_MISO;
    ctrl_io_config_write[1] = _zz_io_bus_DAT_MISO_2;
    ctrl_io_config_write[2] = _zz_io_bus_DAT_MISO_4;
    ctrl_io_config_write[3] = _zz_io_bus_DAT_MISO_6;
    ctrl_io_config_write[4] = _zz_io_bus_DAT_MISO_8;
    ctrl_io_config_write[5] = _zz_io_bus_DAT_MISO_10;
    ctrl_io_config_write[6] = _zz_io_bus_DAT_MISO_12;
    ctrl_io_config_write[7] = _zz_io_bus_DAT_MISO_14;
    ctrl_io_config_write[8] = _zz_io_bus_DAT_MISO_16;
    ctrl_io_config_write[9] = _zz_io_bus_DAT_MISO_18;
    ctrl_io_config_write[10] = _zz_io_bus_DAT_MISO_20;
    ctrl_io_config_write[11] = _zz_io_bus_DAT_MISO_22;
    ctrl_io_config_write[12] = _zz_io_bus_DAT_MISO_24;
    ctrl_io_config_write[13] = _zz_io_bus_DAT_MISO_26;
    ctrl_io_config_write[14] = _zz_io_bus_DAT_MISO_28;
    ctrl_io_config_write[15] = _zz_io_bus_DAT_MISO_30;
    ctrl_io_config_write[16] = _zz_io_bus_DAT_MISO_32;
    ctrl_io_config_write[17] = _zz_io_bus_DAT_MISO_34;
    ctrl_io_config_write[18] = _zz_io_bus_DAT_MISO_36;
    ctrl_io_config_write[19] = _zz_io_bus_DAT_MISO_38;
    ctrl_io_config_write[20] = _zz_io_bus_DAT_MISO_40;
    ctrl_io_config_write[21] = _zz_io_bus_DAT_MISO_42;
    ctrl_io_config_write[22] = _zz_io_bus_DAT_MISO_44;
    ctrl_io_config_write[23] = _zz_io_bus_DAT_MISO_46;
    ctrl_io_config_write[24] = _zz_io_bus_DAT_MISO_48;
    ctrl_io_config_write[25] = _zz_io_bus_DAT_MISO_50;
    ctrl_io_config_write[26] = _zz_io_bus_DAT_MISO_52;
    ctrl_io_config_write[27] = _zz_io_bus_DAT_MISO_54;
    ctrl_io_config_write[28] = _zz_io_bus_DAT_MISO_56;
    ctrl_io_config_write[29] = _zz_io_bus_DAT_MISO_58;
    ctrl_io_config_write[30] = _zz_io_bus_DAT_MISO_60;
    ctrl_io_config_write[31] = _zz_io_bus_DAT_MISO_62;
  end

  always @(*) begin
    ctrl_io_config_direction[0] = _zz_io_bus_DAT_MISO_1;
    ctrl_io_config_direction[1] = _zz_io_bus_DAT_MISO_3;
    ctrl_io_config_direction[2] = _zz_io_bus_DAT_MISO_5;
    ctrl_io_config_direction[3] = _zz_io_bus_DAT_MISO_7;
    ctrl_io_config_direction[4] = _zz_io_bus_DAT_MISO_9;
    ctrl_io_config_direction[5] = _zz_io_bus_DAT_MISO_11;
    ctrl_io_config_direction[6] = _zz_io_bus_DAT_MISO_13;
    ctrl_io_config_direction[7] = _zz_io_bus_DAT_MISO_15;
    ctrl_io_config_direction[8] = _zz_io_bus_DAT_MISO_17;
    ctrl_io_config_direction[9] = _zz_io_bus_DAT_MISO_19;
    ctrl_io_config_direction[10] = _zz_io_bus_DAT_MISO_21;
    ctrl_io_config_direction[11] = _zz_io_bus_DAT_MISO_23;
    ctrl_io_config_direction[12] = _zz_io_bus_DAT_MISO_25;
    ctrl_io_config_direction[13] = _zz_io_bus_DAT_MISO_27;
    ctrl_io_config_direction[14] = _zz_io_bus_DAT_MISO_29;
    ctrl_io_config_direction[15] = _zz_io_bus_DAT_MISO_31;
    ctrl_io_config_direction[16] = _zz_io_bus_DAT_MISO_33;
    ctrl_io_config_direction[17] = _zz_io_bus_DAT_MISO_35;
    ctrl_io_config_direction[18] = _zz_io_bus_DAT_MISO_37;
    ctrl_io_config_direction[19] = _zz_io_bus_DAT_MISO_39;
    ctrl_io_config_direction[20] = _zz_io_bus_DAT_MISO_41;
    ctrl_io_config_direction[21] = _zz_io_bus_DAT_MISO_43;
    ctrl_io_config_direction[22] = _zz_io_bus_DAT_MISO_45;
    ctrl_io_config_direction[23] = _zz_io_bus_DAT_MISO_47;
    ctrl_io_config_direction[24] = _zz_io_bus_DAT_MISO_49;
    ctrl_io_config_direction[25] = _zz_io_bus_DAT_MISO_51;
    ctrl_io_config_direction[26] = _zz_io_bus_DAT_MISO_53;
    ctrl_io_config_direction[27] = _zz_io_bus_DAT_MISO_55;
    ctrl_io_config_direction[28] = _zz_io_bus_DAT_MISO_57;
    ctrl_io_config_direction[29] = _zz_io_bus_DAT_MISO_59;
    ctrl_io_config_direction[30] = _zz_io_bus_DAT_MISO_61;
    ctrl_io_config_direction[31] = _zz_io_bus_DAT_MISO_63;
  end

  always @(*) begin
    interruptCtrl_4_io_inputs[0] = ctrl_io_irqHigh_valid[0];
    interruptCtrl_4_io_inputs[1] = ctrl_io_irqHigh_valid[1];
    interruptCtrl_4_io_inputs[2] = ctrl_io_irqHigh_valid[2];
    interruptCtrl_4_io_inputs[3] = ctrl_io_irqHigh_valid[3];
    interruptCtrl_4_io_inputs[4] = ctrl_io_irqHigh_valid[4];
    interruptCtrl_4_io_inputs[5] = ctrl_io_irqHigh_valid[5];
    interruptCtrl_4_io_inputs[6] = ctrl_io_irqHigh_valid[6];
    interruptCtrl_4_io_inputs[7] = ctrl_io_irqHigh_valid[7];
    interruptCtrl_4_io_inputs[8] = ctrl_io_irqHigh_valid[8];
    interruptCtrl_4_io_inputs[9] = ctrl_io_irqHigh_valid[9];
    interruptCtrl_4_io_inputs[10] = ctrl_io_irqHigh_valid[10];
    interruptCtrl_4_io_inputs[11] = ctrl_io_irqHigh_valid[11];
    interruptCtrl_4_io_inputs[12] = ctrl_io_irqHigh_valid[12];
    interruptCtrl_4_io_inputs[13] = ctrl_io_irqHigh_valid[13];
    interruptCtrl_4_io_inputs[14] = ctrl_io_irqHigh_valid[14];
    interruptCtrl_4_io_inputs[15] = ctrl_io_irqHigh_valid[15];
    interruptCtrl_4_io_inputs[16] = ctrl_io_irqHigh_valid[16];
    interruptCtrl_4_io_inputs[17] = ctrl_io_irqHigh_valid[17];
    interruptCtrl_4_io_inputs[18] = ctrl_io_irqHigh_valid[18];
    interruptCtrl_4_io_inputs[19] = ctrl_io_irqHigh_valid[19];
    interruptCtrl_4_io_inputs[20] = ctrl_io_irqHigh_valid[20];
    interruptCtrl_4_io_inputs[21] = ctrl_io_irqHigh_valid[21];
    interruptCtrl_4_io_inputs[22] = ctrl_io_irqHigh_valid[22];
    interruptCtrl_4_io_inputs[23] = ctrl_io_irqHigh_valid[23];
    interruptCtrl_4_io_inputs[24] = ctrl_io_irqHigh_valid[24];
    interruptCtrl_4_io_inputs[25] = ctrl_io_irqHigh_valid[25];
    interruptCtrl_4_io_inputs[26] = ctrl_io_irqHigh_valid[26];
    interruptCtrl_4_io_inputs[27] = ctrl_io_irqHigh_valid[27];
    interruptCtrl_4_io_inputs[28] = ctrl_io_irqHigh_valid[28];
    interruptCtrl_4_io_inputs[29] = ctrl_io_irqHigh_valid[29];
    interruptCtrl_4_io_inputs[30] = ctrl_io_irqHigh_valid[30];
    interruptCtrl_4_io_inputs[31] = ctrl_io_irqHigh_valid[31];
  end

  always @(*) begin
    interruptCtrl_5_io_inputs[0] = ctrl_io_irqLow_valid[0];
    interruptCtrl_5_io_inputs[1] = ctrl_io_irqLow_valid[1];
    interruptCtrl_5_io_inputs[2] = ctrl_io_irqLow_valid[2];
    interruptCtrl_5_io_inputs[3] = ctrl_io_irqLow_valid[3];
    interruptCtrl_5_io_inputs[4] = ctrl_io_irqLow_valid[4];
    interruptCtrl_5_io_inputs[5] = ctrl_io_irqLow_valid[5];
    interruptCtrl_5_io_inputs[6] = ctrl_io_irqLow_valid[6];
    interruptCtrl_5_io_inputs[7] = ctrl_io_irqLow_valid[7];
    interruptCtrl_5_io_inputs[8] = ctrl_io_irqLow_valid[8];
    interruptCtrl_5_io_inputs[9] = ctrl_io_irqLow_valid[9];
    interruptCtrl_5_io_inputs[10] = ctrl_io_irqLow_valid[10];
    interruptCtrl_5_io_inputs[11] = ctrl_io_irqLow_valid[11];
    interruptCtrl_5_io_inputs[12] = ctrl_io_irqLow_valid[12];
    interruptCtrl_5_io_inputs[13] = ctrl_io_irqLow_valid[13];
    interruptCtrl_5_io_inputs[14] = ctrl_io_irqLow_valid[14];
    interruptCtrl_5_io_inputs[15] = ctrl_io_irqLow_valid[15];
    interruptCtrl_5_io_inputs[16] = ctrl_io_irqLow_valid[16];
    interruptCtrl_5_io_inputs[17] = ctrl_io_irqLow_valid[17];
    interruptCtrl_5_io_inputs[18] = ctrl_io_irqLow_valid[18];
    interruptCtrl_5_io_inputs[19] = ctrl_io_irqLow_valid[19];
    interruptCtrl_5_io_inputs[20] = ctrl_io_irqLow_valid[20];
    interruptCtrl_5_io_inputs[21] = ctrl_io_irqLow_valid[21];
    interruptCtrl_5_io_inputs[22] = ctrl_io_irqLow_valid[22];
    interruptCtrl_5_io_inputs[23] = ctrl_io_irqLow_valid[23];
    interruptCtrl_5_io_inputs[24] = ctrl_io_irqLow_valid[24];
    interruptCtrl_5_io_inputs[25] = ctrl_io_irqLow_valid[25];
    interruptCtrl_5_io_inputs[26] = ctrl_io_irqLow_valid[26];
    interruptCtrl_5_io_inputs[27] = ctrl_io_irqLow_valid[27];
    interruptCtrl_5_io_inputs[28] = ctrl_io_irqLow_valid[28];
    interruptCtrl_5_io_inputs[29] = ctrl_io_irqLow_valid[29];
    interruptCtrl_5_io_inputs[30] = ctrl_io_irqLow_valid[30];
    interruptCtrl_5_io_inputs[31] = ctrl_io_irqLow_valid[31];
  end

  always @(*) begin
    interruptCtrl_6_io_inputs[0] = ctrl_io_irqRise_valid[0];
    interruptCtrl_6_io_inputs[1] = ctrl_io_irqRise_valid[1];
    interruptCtrl_6_io_inputs[2] = ctrl_io_irqRise_valid[2];
    interruptCtrl_6_io_inputs[3] = ctrl_io_irqRise_valid[3];
    interruptCtrl_6_io_inputs[4] = ctrl_io_irqRise_valid[4];
    interruptCtrl_6_io_inputs[5] = ctrl_io_irqRise_valid[5];
    interruptCtrl_6_io_inputs[6] = ctrl_io_irqRise_valid[6];
    interruptCtrl_6_io_inputs[7] = ctrl_io_irqRise_valid[7];
    interruptCtrl_6_io_inputs[8] = ctrl_io_irqRise_valid[8];
    interruptCtrl_6_io_inputs[9] = ctrl_io_irqRise_valid[9];
    interruptCtrl_6_io_inputs[10] = ctrl_io_irqRise_valid[10];
    interruptCtrl_6_io_inputs[11] = ctrl_io_irqRise_valid[11];
    interruptCtrl_6_io_inputs[12] = ctrl_io_irqRise_valid[12];
    interruptCtrl_6_io_inputs[13] = ctrl_io_irqRise_valid[13];
    interruptCtrl_6_io_inputs[14] = ctrl_io_irqRise_valid[14];
    interruptCtrl_6_io_inputs[15] = ctrl_io_irqRise_valid[15];
    interruptCtrl_6_io_inputs[16] = ctrl_io_irqRise_valid[16];
    interruptCtrl_6_io_inputs[17] = ctrl_io_irqRise_valid[17];
    interruptCtrl_6_io_inputs[18] = ctrl_io_irqRise_valid[18];
    interruptCtrl_6_io_inputs[19] = ctrl_io_irqRise_valid[19];
    interruptCtrl_6_io_inputs[20] = ctrl_io_irqRise_valid[20];
    interruptCtrl_6_io_inputs[21] = ctrl_io_irqRise_valid[21];
    interruptCtrl_6_io_inputs[22] = ctrl_io_irqRise_valid[22];
    interruptCtrl_6_io_inputs[23] = ctrl_io_irqRise_valid[23];
    interruptCtrl_6_io_inputs[24] = ctrl_io_irqRise_valid[24];
    interruptCtrl_6_io_inputs[25] = ctrl_io_irqRise_valid[25];
    interruptCtrl_6_io_inputs[26] = ctrl_io_irqRise_valid[26];
    interruptCtrl_6_io_inputs[27] = ctrl_io_irqRise_valid[27];
    interruptCtrl_6_io_inputs[28] = ctrl_io_irqRise_valid[28];
    interruptCtrl_6_io_inputs[29] = ctrl_io_irqRise_valid[29];
    interruptCtrl_6_io_inputs[30] = ctrl_io_irqRise_valid[30];
    interruptCtrl_6_io_inputs[31] = ctrl_io_irqRise_valid[31];
  end

  always @(*) begin
    interruptCtrl_7_io_inputs[0] = ctrl_io_irqFall_valid[0];
    interruptCtrl_7_io_inputs[1] = ctrl_io_irqFall_valid[1];
    interruptCtrl_7_io_inputs[2] = ctrl_io_irqFall_valid[2];
    interruptCtrl_7_io_inputs[3] = ctrl_io_irqFall_valid[3];
    interruptCtrl_7_io_inputs[4] = ctrl_io_irqFall_valid[4];
    interruptCtrl_7_io_inputs[5] = ctrl_io_irqFall_valid[5];
    interruptCtrl_7_io_inputs[6] = ctrl_io_irqFall_valid[6];
    interruptCtrl_7_io_inputs[7] = ctrl_io_irqFall_valid[7];
    interruptCtrl_7_io_inputs[8] = ctrl_io_irqFall_valid[8];
    interruptCtrl_7_io_inputs[9] = ctrl_io_irqFall_valid[9];
    interruptCtrl_7_io_inputs[10] = ctrl_io_irqFall_valid[10];
    interruptCtrl_7_io_inputs[11] = ctrl_io_irqFall_valid[11];
    interruptCtrl_7_io_inputs[12] = ctrl_io_irqFall_valid[12];
    interruptCtrl_7_io_inputs[13] = ctrl_io_irqFall_valid[13];
    interruptCtrl_7_io_inputs[14] = ctrl_io_irqFall_valid[14];
    interruptCtrl_7_io_inputs[15] = ctrl_io_irqFall_valid[15];
    interruptCtrl_7_io_inputs[16] = ctrl_io_irqFall_valid[16];
    interruptCtrl_7_io_inputs[17] = ctrl_io_irqFall_valid[17];
    interruptCtrl_7_io_inputs[18] = ctrl_io_irqFall_valid[18];
    interruptCtrl_7_io_inputs[19] = ctrl_io_irqFall_valid[19];
    interruptCtrl_7_io_inputs[20] = ctrl_io_irqFall_valid[20];
    interruptCtrl_7_io_inputs[21] = ctrl_io_irqFall_valid[21];
    interruptCtrl_7_io_inputs[22] = ctrl_io_irqFall_valid[22];
    interruptCtrl_7_io_inputs[23] = ctrl_io_irqFall_valid[23];
    interruptCtrl_7_io_inputs[24] = ctrl_io_irqFall_valid[24];
    interruptCtrl_7_io_inputs[25] = ctrl_io_irqFall_valid[25];
    interruptCtrl_7_io_inputs[26] = ctrl_io_irqFall_valid[26];
    interruptCtrl_7_io_inputs[27] = ctrl_io_irqFall_valid[27];
    interruptCtrl_7_io_inputs[28] = ctrl_io_irqFall_valid[28];
    interruptCtrl_7_io_inputs[29] = ctrl_io_irqFall_valid[29];
    interruptCtrl_7_io_inputs[30] = ctrl_io_irqFall_valid[30];
    interruptCtrl_7_io_inputs[31] = ctrl_io_irqFall_valid[31];
  end

  always @(*) begin
    ctrl_io_irqHigh_pending[0] = interruptCtrl_4_io_pendings[0];
    ctrl_io_irqHigh_pending[1] = interruptCtrl_4_io_pendings[1];
    ctrl_io_irqHigh_pending[2] = interruptCtrl_4_io_pendings[2];
    ctrl_io_irqHigh_pending[3] = interruptCtrl_4_io_pendings[3];
    ctrl_io_irqHigh_pending[4] = interruptCtrl_4_io_pendings[4];
    ctrl_io_irqHigh_pending[5] = interruptCtrl_4_io_pendings[5];
    ctrl_io_irqHigh_pending[6] = interruptCtrl_4_io_pendings[6];
    ctrl_io_irqHigh_pending[7] = interruptCtrl_4_io_pendings[7];
    ctrl_io_irqHigh_pending[8] = interruptCtrl_4_io_pendings[8];
    ctrl_io_irqHigh_pending[9] = interruptCtrl_4_io_pendings[9];
    ctrl_io_irqHigh_pending[10] = interruptCtrl_4_io_pendings[10];
    ctrl_io_irqHigh_pending[11] = interruptCtrl_4_io_pendings[11];
    ctrl_io_irqHigh_pending[12] = interruptCtrl_4_io_pendings[12];
    ctrl_io_irqHigh_pending[13] = interruptCtrl_4_io_pendings[13];
    ctrl_io_irqHigh_pending[14] = interruptCtrl_4_io_pendings[14];
    ctrl_io_irqHigh_pending[15] = interruptCtrl_4_io_pendings[15];
    ctrl_io_irqHigh_pending[16] = interruptCtrl_4_io_pendings[16];
    ctrl_io_irqHigh_pending[17] = interruptCtrl_4_io_pendings[17];
    ctrl_io_irqHigh_pending[18] = interruptCtrl_4_io_pendings[18];
    ctrl_io_irqHigh_pending[19] = interruptCtrl_4_io_pendings[19];
    ctrl_io_irqHigh_pending[20] = interruptCtrl_4_io_pendings[20];
    ctrl_io_irqHigh_pending[21] = interruptCtrl_4_io_pendings[21];
    ctrl_io_irqHigh_pending[22] = interruptCtrl_4_io_pendings[22];
    ctrl_io_irqHigh_pending[23] = interruptCtrl_4_io_pendings[23];
    ctrl_io_irqHigh_pending[24] = interruptCtrl_4_io_pendings[24];
    ctrl_io_irqHigh_pending[25] = interruptCtrl_4_io_pendings[25];
    ctrl_io_irqHigh_pending[26] = interruptCtrl_4_io_pendings[26];
    ctrl_io_irqHigh_pending[27] = interruptCtrl_4_io_pendings[27];
    ctrl_io_irqHigh_pending[28] = interruptCtrl_4_io_pendings[28];
    ctrl_io_irqHigh_pending[29] = interruptCtrl_4_io_pendings[29];
    ctrl_io_irqHigh_pending[30] = interruptCtrl_4_io_pendings[30];
    ctrl_io_irqHigh_pending[31] = interruptCtrl_4_io_pendings[31];
  end

  always @(*) begin
    ctrl_io_irqLow_pending[0] = interruptCtrl_5_io_pendings[0];
    ctrl_io_irqLow_pending[1] = interruptCtrl_5_io_pendings[1];
    ctrl_io_irqLow_pending[2] = interruptCtrl_5_io_pendings[2];
    ctrl_io_irqLow_pending[3] = interruptCtrl_5_io_pendings[3];
    ctrl_io_irqLow_pending[4] = interruptCtrl_5_io_pendings[4];
    ctrl_io_irqLow_pending[5] = interruptCtrl_5_io_pendings[5];
    ctrl_io_irqLow_pending[6] = interruptCtrl_5_io_pendings[6];
    ctrl_io_irqLow_pending[7] = interruptCtrl_5_io_pendings[7];
    ctrl_io_irqLow_pending[8] = interruptCtrl_5_io_pendings[8];
    ctrl_io_irqLow_pending[9] = interruptCtrl_5_io_pendings[9];
    ctrl_io_irqLow_pending[10] = interruptCtrl_5_io_pendings[10];
    ctrl_io_irqLow_pending[11] = interruptCtrl_5_io_pendings[11];
    ctrl_io_irqLow_pending[12] = interruptCtrl_5_io_pendings[12];
    ctrl_io_irqLow_pending[13] = interruptCtrl_5_io_pendings[13];
    ctrl_io_irqLow_pending[14] = interruptCtrl_5_io_pendings[14];
    ctrl_io_irqLow_pending[15] = interruptCtrl_5_io_pendings[15];
    ctrl_io_irqLow_pending[16] = interruptCtrl_5_io_pendings[16];
    ctrl_io_irqLow_pending[17] = interruptCtrl_5_io_pendings[17];
    ctrl_io_irqLow_pending[18] = interruptCtrl_5_io_pendings[18];
    ctrl_io_irqLow_pending[19] = interruptCtrl_5_io_pendings[19];
    ctrl_io_irqLow_pending[20] = interruptCtrl_5_io_pendings[20];
    ctrl_io_irqLow_pending[21] = interruptCtrl_5_io_pendings[21];
    ctrl_io_irqLow_pending[22] = interruptCtrl_5_io_pendings[22];
    ctrl_io_irqLow_pending[23] = interruptCtrl_5_io_pendings[23];
    ctrl_io_irqLow_pending[24] = interruptCtrl_5_io_pendings[24];
    ctrl_io_irqLow_pending[25] = interruptCtrl_5_io_pendings[25];
    ctrl_io_irqLow_pending[26] = interruptCtrl_5_io_pendings[26];
    ctrl_io_irqLow_pending[27] = interruptCtrl_5_io_pendings[27];
    ctrl_io_irqLow_pending[28] = interruptCtrl_5_io_pendings[28];
    ctrl_io_irqLow_pending[29] = interruptCtrl_5_io_pendings[29];
    ctrl_io_irqLow_pending[30] = interruptCtrl_5_io_pendings[30];
    ctrl_io_irqLow_pending[31] = interruptCtrl_5_io_pendings[31];
  end

  always @(*) begin
    ctrl_io_irqRise_pending[0] = interruptCtrl_6_io_pendings[0];
    ctrl_io_irqRise_pending[1] = interruptCtrl_6_io_pendings[1];
    ctrl_io_irqRise_pending[2] = interruptCtrl_6_io_pendings[2];
    ctrl_io_irqRise_pending[3] = interruptCtrl_6_io_pendings[3];
    ctrl_io_irqRise_pending[4] = interruptCtrl_6_io_pendings[4];
    ctrl_io_irqRise_pending[5] = interruptCtrl_6_io_pendings[5];
    ctrl_io_irqRise_pending[6] = interruptCtrl_6_io_pendings[6];
    ctrl_io_irqRise_pending[7] = interruptCtrl_6_io_pendings[7];
    ctrl_io_irqRise_pending[8] = interruptCtrl_6_io_pendings[8];
    ctrl_io_irqRise_pending[9] = interruptCtrl_6_io_pendings[9];
    ctrl_io_irqRise_pending[10] = interruptCtrl_6_io_pendings[10];
    ctrl_io_irqRise_pending[11] = interruptCtrl_6_io_pendings[11];
    ctrl_io_irqRise_pending[12] = interruptCtrl_6_io_pendings[12];
    ctrl_io_irqRise_pending[13] = interruptCtrl_6_io_pendings[13];
    ctrl_io_irqRise_pending[14] = interruptCtrl_6_io_pendings[14];
    ctrl_io_irqRise_pending[15] = interruptCtrl_6_io_pendings[15];
    ctrl_io_irqRise_pending[16] = interruptCtrl_6_io_pendings[16];
    ctrl_io_irqRise_pending[17] = interruptCtrl_6_io_pendings[17];
    ctrl_io_irqRise_pending[18] = interruptCtrl_6_io_pendings[18];
    ctrl_io_irqRise_pending[19] = interruptCtrl_6_io_pendings[19];
    ctrl_io_irqRise_pending[20] = interruptCtrl_6_io_pendings[20];
    ctrl_io_irqRise_pending[21] = interruptCtrl_6_io_pendings[21];
    ctrl_io_irqRise_pending[22] = interruptCtrl_6_io_pendings[22];
    ctrl_io_irqRise_pending[23] = interruptCtrl_6_io_pendings[23];
    ctrl_io_irqRise_pending[24] = interruptCtrl_6_io_pendings[24];
    ctrl_io_irqRise_pending[25] = interruptCtrl_6_io_pendings[25];
    ctrl_io_irqRise_pending[26] = interruptCtrl_6_io_pendings[26];
    ctrl_io_irqRise_pending[27] = interruptCtrl_6_io_pendings[27];
    ctrl_io_irqRise_pending[28] = interruptCtrl_6_io_pendings[28];
    ctrl_io_irqRise_pending[29] = interruptCtrl_6_io_pendings[29];
    ctrl_io_irqRise_pending[30] = interruptCtrl_6_io_pendings[30];
    ctrl_io_irqRise_pending[31] = interruptCtrl_6_io_pendings[31];
  end

  always @(*) begin
    ctrl_io_irqFall_pending[0] = interruptCtrl_7_io_pendings[0];
    ctrl_io_irqFall_pending[1] = interruptCtrl_7_io_pendings[1];
    ctrl_io_irqFall_pending[2] = interruptCtrl_7_io_pendings[2];
    ctrl_io_irqFall_pending[3] = interruptCtrl_7_io_pendings[3];
    ctrl_io_irqFall_pending[4] = interruptCtrl_7_io_pendings[4];
    ctrl_io_irqFall_pending[5] = interruptCtrl_7_io_pendings[5];
    ctrl_io_irqFall_pending[6] = interruptCtrl_7_io_pendings[6];
    ctrl_io_irqFall_pending[7] = interruptCtrl_7_io_pendings[7];
    ctrl_io_irqFall_pending[8] = interruptCtrl_7_io_pendings[8];
    ctrl_io_irqFall_pending[9] = interruptCtrl_7_io_pendings[9];
    ctrl_io_irqFall_pending[10] = interruptCtrl_7_io_pendings[10];
    ctrl_io_irqFall_pending[11] = interruptCtrl_7_io_pendings[11];
    ctrl_io_irqFall_pending[12] = interruptCtrl_7_io_pendings[12];
    ctrl_io_irqFall_pending[13] = interruptCtrl_7_io_pendings[13];
    ctrl_io_irqFall_pending[14] = interruptCtrl_7_io_pendings[14];
    ctrl_io_irqFall_pending[15] = interruptCtrl_7_io_pendings[15];
    ctrl_io_irqFall_pending[16] = interruptCtrl_7_io_pendings[16];
    ctrl_io_irqFall_pending[17] = interruptCtrl_7_io_pendings[17];
    ctrl_io_irqFall_pending[18] = interruptCtrl_7_io_pendings[18];
    ctrl_io_irqFall_pending[19] = interruptCtrl_7_io_pendings[19];
    ctrl_io_irqFall_pending[20] = interruptCtrl_7_io_pendings[20];
    ctrl_io_irqFall_pending[21] = interruptCtrl_7_io_pendings[21];
    ctrl_io_irqFall_pending[22] = interruptCtrl_7_io_pendings[22];
    ctrl_io_irqFall_pending[23] = interruptCtrl_7_io_pendings[23];
    ctrl_io_irqFall_pending[24] = interruptCtrl_7_io_pendings[24];
    ctrl_io_irqFall_pending[25] = interruptCtrl_7_io_pendings[25];
    ctrl_io_irqFall_pending[26] = interruptCtrl_7_io_pendings[26];
    ctrl_io_irqFall_pending[27] = interruptCtrl_7_io_pendings[27];
    ctrl_io_irqFall_pending[28] = interruptCtrl_7_io_pendings[28];
    ctrl_io_irqFall_pending[29] = interruptCtrl_7_io_pendings[29];
    ctrl_io_irqFall_pending[30] = interruptCtrl_7_io_pendings[30];
    ctrl_io_irqFall_pending[31] = interruptCtrl_7_io_pendings[31];
  end

  always @(posedge clk or posedge reset) begin
    if(reset) begin
      _zz_io_bus_ACK <= 1'b0;
      io_masks_driver <= 32'h0;
      io_masks_driver_1 <= 32'h0;
      io_masks_driver_2 <= 32'h0;
      io_masks_driver_3 <= 32'h0;
      _zz_io_bus_DAT_MISO <= 1'b0;
      _zz_io_bus_DAT_MISO_1 <= 1'b0;
      _zz_io_bus_DAT_MISO_2 <= 1'b0;
      _zz_io_bus_DAT_MISO_3 <= 1'b0;
      _zz_io_bus_DAT_MISO_4 <= 1'b0;
      _zz_io_bus_DAT_MISO_5 <= 1'b0;
      _zz_io_bus_DAT_MISO_6 <= 1'b0;
      _zz_io_bus_DAT_MISO_7 <= 1'b0;
      _zz_io_bus_DAT_MISO_8 <= 1'b0;
      _zz_io_bus_DAT_MISO_9 <= 1'b0;
      _zz_io_bus_DAT_MISO_10 <= 1'b0;
      _zz_io_bus_DAT_MISO_11 <= 1'b0;
      _zz_io_bus_DAT_MISO_12 <= 1'b0;
      _zz_io_bus_DAT_MISO_13 <= 1'b0;
      _zz_io_bus_DAT_MISO_14 <= 1'b0;
      _zz_io_bus_DAT_MISO_15 <= 1'b0;
      _zz_io_bus_DAT_MISO_16 <= 1'b0;
      _zz_io_bus_DAT_MISO_17 <= 1'b0;
      _zz_io_bus_DAT_MISO_18 <= 1'b0;
      _zz_io_bus_DAT_MISO_19 <= 1'b0;
      _zz_io_bus_DAT_MISO_20 <= 1'b0;
      _zz_io_bus_DAT_MISO_21 <= 1'b0;
      _zz_io_bus_DAT_MISO_22 <= 1'b0;
      _zz_io_bus_DAT_MISO_23 <= 1'b0;
      _zz_io_bus_DAT_MISO_24 <= 1'b0;
      _zz_io_bus_DAT_MISO_25 <= 1'b0;
      _zz_io_bus_DAT_MISO_26 <= 1'b0;
      _zz_io_bus_DAT_MISO_27 <= 1'b0;
      _zz_io_bus_DAT_MISO_28 <= 1'b0;
      _zz_io_bus_DAT_MISO_29 <= 1'b0;
      _zz_io_bus_DAT_MISO_30 <= 1'b0;
      _zz_io_bus_DAT_MISO_31 <= 1'b0;
      _zz_io_bus_DAT_MISO_32 <= 1'b0;
      _zz_io_bus_DAT_MISO_33 <= 1'b0;
      _zz_io_bus_DAT_MISO_34 <= 1'b0;
      _zz_io_bus_DAT_MISO_35 <= 1'b0;
      _zz_io_bus_DAT_MISO_36 <= 1'b0;
      _zz_io_bus_DAT_MISO_37 <= 1'b0;
      _zz_io_bus_DAT_MISO_38 <= 1'b0;
      _zz_io_bus_DAT_MISO_39 <= 1'b0;
      _zz_io_bus_DAT_MISO_40 <= 1'b0;
      _zz_io_bus_DAT_MISO_41 <= 1'b0;
      _zz_io_bus_DAT_MISO_42 <= 1'b0;
      _zz_io_bus_DAT_MISO_43 <= 1'b0;
      _zz_io_bus_DAT_MISO_44 <= 1'b0;
      _zz_io_bus_DAT_MISO_45 <= 1'b0;
      _zz_io_bus_DAT_MISO_46 <= 1'b0;
      _zz_io_bus_DAT_MISO_47 <= 1'b0;
      _zz_io_bus_DAT_MISO_48 <= 1'b0;
      _zz_io_bus_DAT_MISO_49 <= 1'b0;
      _zz_io_bus_DAT_MISO_50 <= 1'b0;
      _zz_io_bus_DAT_MISO_51 <= 1'b0;
      _zz_io_bus_DAT_MISO_52 <= 1'b0;
      _zz_io_bus_DAT_MISO_53 <= 1'b0;
      _zz_io_bus_DAT_MISO_54 <= 1'b0;
      _zz_io_bus_DAT_MISO_55 <= 1'b0;
      _zz_io_bus_DAT_MISO_56 <= 1'b0;
      _zz_io_bus_DAT_MISO_57 <= 1'b0;
      _zz_io_bus_DAT_MISO_58 <= 1'b0;
      _zz_io_bus_DAT_MISO_59 <= 1'b0;
      _zz_io_bus_DAT_MISO_60 <= 1'b0;
      _zz_io_bus_DAT_MISO_61 <= 1'b0;
      _zz_io_bus_DAT_MISO_62 <= 1'b0;
      _zz_io_bus_DAT_MISO_63 <= 1'b0;
    end else begin
      _zz_io_bus_ACK <= (io_bus_STB && io_bus_CYC);
      case(_zz_2)
        12'h01c : begin
          if(_zz_1) begin
            io_masks_driver <= io_bus_DAT_MOSI[31 : 0];
          end
        end
        12'h024 : begin
          if(_zz_1) begin
            io_masks_driver_1 <= io_bus_DAT_MOSI[31 : 0];
          end
        end
        12'h02c : begin
          if(_zz_1) begin
            io_masks_driver_2 <= io_bus_DAT_MOSI[31 : 0];
          end
        end
        12'h034 : begin
          if(_zz_1) begin
            io_masks_driver_3 <= io_bus_DAT_MOSI[31 : 0];
          end
        end
        12'h010 : begin
          if(_zz_1) begin
            _zz_io_bus_DAT_MISO <= io_bus_DAT_MOSI[0];
            _zz_io_bus_DAT_MISO_2 <= io_bus_DAT_MOSI[1];
            _zz_io_bus_DAT_MISO_4 <= io_bus_DAT_MOSI[2];
            _zz_io_bus_DAT_MISO_6 <= io_bus_DAT_MOSI[3];
            _zz_io_bus_DAT_MISO_8 <= io_bus_DAT_MOSI[4];
            _zz_io_bus_DAT_MISO_10 <= io_bus_DAT_MOSI[5];
            _zz_io_bus_DAT_MISO_12 <= io_bus_DAT_MOSI[6];
            _zz_io_bus_DAT_MISO_14 <= io_bus_DAT_MOSI[7];
            _zz_io_bus_DAT_MISO_16 <= io_bus_DAT_MOSI[8];
            _zz_io_bus_DAT_MISO_18 <= io_bus_DAT_MOSI[9];
            _zz_io_bus_DAT_MISO_20 <= io_bus_DAT_MOSI[10];
            _zz_io_bus_DAT_MISO_22 <= io_bus_DAT_MOSI[11];
            _zz_io_bus_DAT_MISO_24 <= io_bus_DAT_MOSI[12];
            _zz_io_bus_DAT_MISO_26 <= io_bus_DAT_MOSI[13];
            _zz_io_bus_DAT_MISO_28 <= io_bus_DAT_MOSI[14];
            _zz_io_bus_DAT_MISO_30 <= io_bus_DAT_MOSI[15];
            _zz_io_bus_DAT_MISO_32 <= io_bus_DAT_MOSI[16];
            _zz_io_bus_DAT_MISO_34 <= io_bus_DAT_MOSI[17];
            _zz_io_bus_DAT_MISO_36 <= io_bus_DAT_MOSI[18];
            _zz_io_bus_DAT_MISO_38 <= io_bus_DAT_MOSI[19];
            _zz_io_bus_DAT_MISO_40 <= io_bus_DAT_MOSI[20];
            _zz_io_bus_DAT_MISO_42 <= io_bus_DAT_MOSI[21];
            _zz_io_bus_DAT_MISO_44 <= io_bus_DAT_MOSI[22];
            _zz_io_bus_DAT_MISO_46 <= io_bus_DAT_MOSI[23];
            _zz_io_bus_DAT_MISO_48 <= io_bus_DAT_MOSI[24];
            _zz_io_bus_DAT_MISO_50 <= io_bus_DAT_MOSI[25];
            _zz_io_bus_DAT_MISO_52 <= io_bus_DAT_MOSI[26];
            _zz_io_bus_DAT_MISO_54 <= io_bus_DAT_MOSI[27];
            _zz_io_bus_DAT_MISO_56 <= io_bus_DAT_MOSI[28];
            _zz_io_bus_DAT_MISO_58 <= io_bus_DAT_MOSI[29];
            _zz_io_bus_DAT_MISO_60 <= io_bus_DAT_MOSI[30];
            _zz_io_bus_DAT_MISO_62 <= io_bus_DAT_MOSI[31];
          end
        end
        12'h014 : begin
          if(_zz_1) begin
            _zz_io_bus_DAT_MISO_1 <= io_bus_DAT_MOSI[0];
            _zz_io_bus_DAT_MISO_3 <= io_bus_DAT_MOSI[1];
            _zz_io_bus_DAT_MISO_5 <= io_bus_DAT_MOSI[2];
            _zz_io_bus_DAT_MISO_7 <= io_bus_DAT_MOSI[3];
            _zz_io_bus_DAT_MISO_9 <= io_bus_DAT_MOSI[4];
            _zz_io_bus_DAT_MISO_11 <= io_bus_DAT_MOSI[5];
            _zz_io_bus_DAT_MISO_13 <= io_bus_DAT_MOSI[6];
            _zz_io_bus_DAT_MISO_15 <= io_bus_DAT_MOSI[7];
            _zz_io_bus_DAT_MISO_17 <= io_bus_DAT_MOSI[8];
            _zz_io_bus_DAT_MISO_19 <= io_bus_DAT_MOSI[9];
            _zz_io_bus_DAT_MISO_21 <= io_bus_DAT_MOSI[10];
            _zz_io_bus_DAT_MISO_23 <= io_bus_DAT_MOSI[11];
            _zz_io_bus_DAT_MISO_25 <= io_bus_DAT_MOSI[12];
            _zz_io_bus_DAT_MISO_27 <= io_bus_DAT_MOSI[13];
            _zz_io_bus_DAT_MISO_29 <= io_bus_DAT_MOSI[14];
            _zz_io_bus_DAT_MISO_31 <= io_bus_DAT_MOSI[15];
            _zz_io_bus_DAT_MISO_33 <= io_bus_DAT_MOSI[16];
            _zz_io_bus_DAT_MISO_35 <= io_bus_DAT_MOSI[17];
            _zz_io_bus_DAT_MISO_37 <= io_bus_DAT_MOSI[18];
            _zz_io_bus_DAT_MISO_39 <= io_bus_DAT_MOSI[19];
            _zz_io_bus_DAT_MISO_41 <= io_bus_DAT_MOSI[20];
            _zz_io_bus_DAT_MISO_43 <= io_bus_DAT_MOSI[21];
            _zz_io_bus_DAT_MISO_45 <= io_bus_DAT_MOSI[22];
            _zz_io_bus_DAT_MISO_47 <= io_bus_DAT_MOSI[23];
            _zz_io_bus_DAT_MISO_49 <= io_bus_DAT_MOSI[24];
            _zz_io_bus_DAT_MISO_51 <= io_bus_DAT_MOSI[25];
            _zz_io_bus_DAT_MISO_53 <= io_bus_DAT_MOSI[26];
            _zz_io_bus_DAT_MISO_55 <= io_bus_DAT_MOSI[27];
            _zz_io_bus_DAT_MISO_57 <= io_bus_DAT_MOSI[28];
            _zz_io_bus_DAT_MISO_59 <= io_bus_DAT_MOSI[29];
            _zz_io_bus_DAT_MISO_61 <= io_bus_DAT_MOSI[30];
            _zz_io_bus_DAT_MISO_63 <= io_bus_DAT_MOSI[31];
          end
        end
        default : begin
        end
      endcase
    end
  end


endmodule

//InterruptCtrl_3 replaced by InterruptCtrl

//InterruptCtrl_2 replaced by InterruptCtrl

//InterruptCtrl_1 replaced by InterruptCtrl

module InterruptCtrl (
  input  wire [31:0]   io_inputs,
  input  wire [31:0]   io_clears,
  input  wire [31:0]   io_masks,
  output wire [31:0]   io_pendings,
  input  wire          clk,
  input  wire          reset
);

  reg        [31:0]   pendings;

  assign io_pendings = (pendings & io_masks);
  always @(posedge clk or posedge reset) begin
    if(reset) begin
      pendings <= 32'h0;
    end else begin
      pendings <= ((pendings & (~ io_clears)) | io_inputs);
    end
  end


endmodule

module IpIdentificationCtrl (
  output wire [31:0]   io_header,
  output wire [31:0]   io_version,
  input  wire          clk,
  input  wire          reset
);
  localparam Ids_Gpio = 4'd0;
  localparam Ids_Pio = 4'd1;
  localparam Ids_Pwm = 4'd2;
  localparam Ids_Uart = 4'd3;
  localparam Ids_I2cController = 4'd4;
  localparam Ids_I2cDevice = 4'd5;
  localparam Ids_SpiController = 4'd6;
  localparam Ids_SpiXipController = 4'd7;
  localparam Ids_SpiDevice = 4'd8;
  localparam Ids_AesAccelerator = 4'd9;
  localparam Ids_AesMaskedAccelerator = 4'd10;
  localparam Ids_Reset = 4'd11;
  localparam Ids_Clock = 4'd12;

  wire       [15:0]   _zz_header;
  wire       [3:0]    _zz_header_1;
  wire       [31:0]   header;
  wire       [31:0]   version;

  assign _zz_header_1 = Ids_Gpio;
  assign _zz_header = {12'd0, _zz_header_1};
  assign header = {{8'h0,8'h08},_zz_header};
  assign version = {{8'h01,8'h0},16'h0};
  assign io_header = header;
  assign io_version = version;

endmodule

module GpioCtrl (
  input  wire [31:0]   io_gpio_pins_read,
  output wire [31:0]   io_gpio_pins_write,
  output wire [31:0]   io_gpio_pins_writeEnable,
  input  wire [31:0]   io_config_write,
  input  wire [31:0]   io_config_direction,
  output wire [31:0]   io_value,
  output wire          io_interrupt,
  output wire [31:0]   io_irqHigh_valid,
  input  wire [31:0]   io_irqHigh_pending,
  output wire [31:0]   io_irqLow_valid,
  input  wire [31:0]   io_irqLow_pending,
  output wire [31:0]   io_irqRise_valid,
  input  wire [31:0]   io_irqRise_pending,
  output wire [31:0]   io_irqFall_valid,
  input  wire [31:0]   io_irqFall_pending,
  input  wire          clk,
  input  wire          reset
);

  wire       [31:0]   io_gpio_pins_read_buffercc_io_dataOut;
  wire       [31:0]   synchronized;
  reg        [31:0]   last;

  (* keep_hierarchy = "TRUE" *) BufferCC io_gpio_pins_read_buffercc (
    .io_dataIn  (io_gpio_pins_read[31:0]                    ), //i
    .io_dataOut (io_gpio_pins_read_buffercc_io_dataOut[31:0]), //o
    .clk        (clk                                        ), //i
    .reset      (reset                                      )  //i
  );
  assign io_value = io_gpio_pins_read_buffercc_io_dataOut;
  assign synchronized = io_value;
  assign io_gpio_pins_write = io_config_write;
  assign io_gpio_pins_writeEnable = io_config_direction;
  assign io_irqHigh_valid = synchronized;
  assign io_irqLow_valid = (~ synchronized);
  assign io_irqRise_valid = (synchronized & (~ last));
  assign io_irqFall_valid = ((~ synchronized) & last);
  assign io_interrupt = (|(((io_irqHigh_pending | io_irqLow_pending) | io_irqRise_pending) | io_irqFall_pending));
  always @(posedge clk) begin
    last <= synchronized;
  end


endmodule

module BufferCC (
  input  wire [31:0]   io_dataIn,
  output wire [31:0]   io_dataOut,
  input  wire          clk,
  input  wire          reset
);

  (* async_reg = "true" *) reg        [31:0]   buffers_0;
  (* async_reg = "true" *) reg        [31:0]   buffers_1;

  assign io_dataOut = buffers_1;
  always @(posedge clk) begin
    buffers_0 <= io_dataIn;
    buffers_1 <= buffers_0;
  end


endmodule
