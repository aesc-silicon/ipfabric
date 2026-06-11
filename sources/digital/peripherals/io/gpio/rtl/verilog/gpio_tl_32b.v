// Generator : SpinalHDL v1.14.2    git head : 78f29dc66110fc099a777992b6daa2f803ab445e
// Component : gpio_tl_32b
// SPDX-FileCopyrightText: 2026 aesc silicon
// 
// SPDX-License-Identifier: CERN-OHL-W-2.0

`timescale 1ns/1ps

module gpio_tl_32b (
  input  wire          io_bus_a_valid,
  output wire          io_bus_a_ready,
  input  wire [2:0]    io_bus_a_payload_opcode,
  input  wire [2:0]    io_bus_a_payload_param,
  input  wire [3:0]    io_bus_a_payload_source,
  input  wire [11:0]   io_bus_a_payload_address,
  input  wire [2:0]    io_bus_a_payload_size,
  input  wire [3:0]    io_bus_a_payload_mask,
  input  wire [31:0]   io_bus_a_payload_data,
  input  wire          io_bus_a_payload_corrupt,
  output wire          io_bus_d_valid,
  input  wire          io_bus_d_ready,
  output wire [2:0]    io_bus_d_payload_opcode,
  output wire [2:0]    io_bus_d_payload_param,
  output wire [3:0]    io_bus_d_payload_source,
  output wire [2:0]    io_bus_d_payload_size,
  output wire          io_bus_d_payload_denied,
  output wire [31:0]   io_bus_d_payload_data,
  output wire          io_bus_d_payload_corrupt,
  input  wire [31:0]   io_gpio_pins_read,
  output wire [31:0]   io_gpio_pins_write,
  output wire [31:0]   io_gpio_pins_writeEnable,
  output wire          io_interrupt,
  input  wire          clk,
  input  wire          reset
);
  localparam A_PUT_FULL_DATA = 3'd0;
  localparam A_PUT_PARTIAL_DATA = 3'd1;
  localparam A_GET = 3'd4;
  localparam A_ACQUIRE_BLOCK = 3'd6;
  localparam A_ACQUIRE_PERM = 3'd7;
  localparam D_ACCESS_ACK = 3'd0;
  localparam D_ACCESS_ACK_DATA = 3'd1;
  localparam D_GRANT = 3'd4;
  localparam D_GRANT_DATA = 3'd5;
  localparam D_RELEASE_ACK = 3'd6;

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
  wire       [11:0]   _zz_3;
  wire       [9:0]    _zz_4;
  reg                 _zz_io_bus_a_ready;
  wire       [2:0]    _zz_io_bus_d_payload_opcode;
  reg        [31:0]   _zz_io_bus_d_payload_data;
  wire                _zz_1;
  wire                _zz_2;
  wire                _zz_io_bus_a_ready_1;
  reg        [31:0]   io_masks_driver;
  reg        [31:0]   io_masks_driver_1;
  reg        [31:0]   io_masks_driver_2;
  reg        [31:0]   io_masks_driver_3;
  reg                 _zz_io_config_write;
  reg                 _zz_io_config_direction;
  reg                 _zz_io_config_write_1;
  reg                 _zz_io_config_direction_1;
  reg                 _zz_io_config_write_2;
  reg                 _zz_io_config_direction_2;
  reg                 _zz_io_config_write_3;
  reg                 _zz_io_config_direction_3;
  reg                 _zz_io_config_write_4;
  reg                 _zz_io_config_direction_4;
  reg                 _zz_io_config_write_5;
  reg                 _zz_io_config_direction_5;
  reg                 _zz_io_config_write_6;
  reg                 _zz_io_config_direction_6;
  reg                 _zz_io_config_write_7;
  reg                 _zz_io_config_direction_7;
  reg                 _zz_io_config_write_8;
  reg                 _zz_io_config_direction_8;
  reg                 _zz_io_config_write_9;
  reg                 _zz_io_config_direction_9;
  reg                 _zz_io_config_write_10;
  reg                 _zz_io_config_direction_10;
  reg                 _zz_io_config_write_11;
  reg                 _zz_io_config_direction_11;
  reg                 _zz_io_config_write_12;
  reg                 _zz_io_config_direction_12;
  reg                 _zz_io_config_write_13;
  reg                 _zz_io_config_direction_13;
  reg                 _zz_io_config_write_14;
  reg                 _zz_io_config_direction_14;
  reg                 _zz_io_config_write_15;
  reg                 _zz_io_config_direction_15;
  reg                 _zz_io_config_write_16;
  reg                 _zz_io_config_direction_16;
  reg                 _zz_io_config_write_17;
  reg                 _zz_io_config_direction_17;
  reg                 _zz_io_config_write_18;
  reg                 _zz_io_config_direction_18;
  reg                 _zz_io_config_write_19;
  reg                 _zz_io_config_direction_19;
  reg                 _zz_io_config_write_20;
  reg                 _zz_io_config_direction_20;
  reg                 _zz_io_config_write_21;
  reg                 _zz_io_config_direction_21;
  reg                 _zz_io_config_write_22;
  reg                 _zz_io_config_direction_22;
  reg                 _zz_io_config_write_23;
  reg                 _zz_io_config_direction_23;
  reg                 _zz_io_config_write_24;
  reg                 _zz_io_config_direction_24;
  reg                 _zz_io_config_write_25;
  reg                 _zz_io_config_direction_25;
  reg                 _zz_io_config_write_26;
  reg                 _zz_io_config_direction_26;
  reg                 _zz_io_config_write_27;
  reg                 _zz_io_config_direction_27;
  reg                 _zz_io_config_write_28;
  reg                 _zz_io_config_direction_28;
  reg                 _zz_io_config_write_29;
  reg                 _zz_io_config_direction_29;
  reg                 _zz_io_config_write_30;
  reg                 _zz_io_config_direction_30;
  reg                 _zz_io_config_write_31;
  reg                 _zz_io_config_direction_31;
  wire       [2:0]    _zz_io_bus_d_payload_opcode_1;
  wire                _zz_io_bus_d_valid;
  wire       [2:0]    _zz_io_bus_d_payload_opcode_2;
  reg                 _zz_io_bus_d_valid_1;
  reg        [2:0]    _zz_io_bus_d_payload_opcode_3;
  reg        [2:0]    _zz_io_bus_d_payload_param;
  reg        [3:0]    _zz_io_bus_d_payload_source;
  reg        [2:0]    _zz_io_bus_d_payload_size;
  reg                 _zz_io_bus_d_payload_denied;
  reg        [31:0]   _zz_io_bus_d_payload_data_1;
  reg                 _zz_io_bus_d_payload_corrupt;
  wire                when_Stream_l477;
  `ifndef SYNTHESIS
  reg [127:0] io_bus_a_payload_opcode_string;
  reg [119:0] io_bus_d_payload_opcode_string;
  reg [119:0] _zz_io_bus_d_payload_opcode_string;
  reg [119:0] _zz_io_bus_d_payload_opcode_1_string;
  reg [119:0] _zz_io_bus_d_payload_opcode_2_string;
  reg [119:0] _zz_io_bus_d_payload_opcode_3_string;
  `endif


  assign _zz_3 = ({2'd0,_zz_4} <<< 2'd2);
  assign _zz_4 = (io_bus_a_payload_address >>> 2'd2);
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
  `ifndef SYNTHESIS
  always @(*) begin
    case(io_bus_a_payload_opcode)
      A_PUT_FULL_DATA : io_bus_a_payload_opcode_string = "PUT_FULL_DATA   ";
      A_PUT_PARTIAL_DATA : io_bus_a_payload_opcode_string = "PUT_PARTIAL_DATA";
      A_GET : io_bus_a_payload_opcode_string = "GET             ";
      A_ACQUIRE_BLOCK : io_bus_a_payload_opcode_string = "ACQUIRE_BLOCK   ";
      A_ACQUIRE_PERM : io_bus_a_payload_opcode_string = "ACQUIRE_PERM    ";
      default : io_bus_a_payload_opcode_string = "????????????????";
    endcase
  end
  always @(*) begin
    case(io_bus_d_payload_opcode)
      D_ACCESS_ACK : io_bus_d_payload_opcode_string = "ACCESS_ACK     ";
      D_ACCESS_ACK_DATA : io_bus_d_payload_opcode_string = "ACCESS_ACK_DATA";
      D_GRANT : io_bus_d_payload_opcode_string = "GRANT          ";
      D_GRANT_DATA : io_bus_d_payload_opcode_string = "GRANT_DATA     ";
      D_RELEASE_ACK : io_bus_d_payload_opcode_string = "RELEASE_ACK    ";
      default : io_bus_d_payload_opcode_string = "???????????????";
    endcase
  end
  always @(*) begin
    case(_zz_io_bus_d_payload_opcode)
      D_ACCESS_ACK : _zz_io_bus_d_payload_opcode_string = "ACCESS_ACK     ";
      D_ACCESS_ACK_DATA : _zz_io_bus_d_payload_opcode_string = "ACCESS_ACK_DATA";
      D_GRANT : _zz_io_bus_d_payload_opcode_string = "GRANT          ";
      D_GRANT_DATA : _zz_io_bus_d_payload_opcode_string = "GRANT_DATA     ";
      D_RELEASE_ACK : _zz_io_bus_d_payload_opcode_string = "RELEASE_ACK    ";
      default : _zz_io_bus_d_payload_opcode_string = "???????????????";
    endcase
  end
  always @(*) begin
    case(_zz_io_bus_d_payload_opcode_1)
      D_ACCESS_ACK : _zz_io_bus_d_payload_opcode_1_string = "ACCESS_ACK     ";
      D_ACCESS_ACK_DATA : _zz_io_bus_d_payload_opcode_1_string = "ACCESS_ACK_DATA";
      D_GRANT : _zz_io_bus_d_payload_opcode_1_string = "GRANT          ";
      D_GRANT_DATA : _zz_io_bus_d_payload_opcode_1_string = "GRANT_DATA     ";
      D_RELEASE_ACK : _zz_io_bus_d_payload_opcode_1_string = "RELEASE_ACK    ";
      default : _zz_io_bus_d_payload_opcode_1_string = "???????????????";
    endcase
  end
  always @(*) begin
    case(_zz_io_bus_d_payload_opcode_2)
      D_ACCESS_ACK : _zz_io_bus_d_payload_opcode_2_string = "ACCESS_ACK     ";
      D_ACCESS_ACK_DATA : _zz_io_bus_d_payload_opcode_2_string = "ACCESS_ACK_DATA";
      D_GRANT : _zz_io_bus_d_payload_opcode_2_string = "GRANT          ";
      D_GRANT_DATA : _zz_io_bus_d_payload_opcode_2_string = "GRANT_DATA     ";
      D_RELEASE_ACK : _zz_io_bus_d_payload_opcode_2_string = "RELEASE_ACK    ";
      default : _zz_io_bus_d_payload_opcode_2_string = "???????????????";
    endcase
  end
  always @(*) begin
    case(_zz_io_bus_d_payload_opcode_3)
      D_ACCESS_ACK : _zz_io_bus_d_payload_opcode_3_string = "ACCESS_ACK     ";
      D_ACCESS_ACK_DATA : _zz_io_bus_d_payload_opcode_3_string = "ACCESS_ACK_DATA";
      D_GRANT : _zz_io_bus_d_payload_opcode_3_string = "GRANT          ";
      D_GRANT_DATA : _zz_io_bus_d_payload_opcode_3_string = "GRANT_DATA     ";
      D_RELEASE_ACK : _zz_io_bus_d_payload_opcode_3_string = "RELEASE_ACK    ";
      default : _zz_io_bus_d_payload_opcode_3_string = "???????????????";
    endcase
  end
  `endif

  assign io_gpio_pins_write = ctrl_io_gpio_pins_write;
  assign io_gpio_pins_writeEnable = ctrl_io_gpio_pins_writeEnable;
  assign io_interrupt = ctrl_io_interrupt;
  assign _zz_1 = (io_bus_a_valid && (|{(io_bus_a_payload_opcode == A_PUT_PARTIAL_DATA),(io_bus_a_payload_opcode == A_PUT_FULL_DATA)}));
  assign _zz_2 = (_zz_1 && io_bus_a_ready);
  assign _zz_io_bus_a_ready_1 = 1'b0;
  always @(*) begin
    interruptCtrl_4_io_clears = 32'h0;
    case(_zz_3)
      12'h018 : begin
        if(_zz_2) begin
          interruptCtrl_4_io_clears = io_bus_a_payload_data[31 : 0];
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    interruptCtrl_5_io_clears = 32'h0;
    case(_zz_3)
      12'h020 : begin
        if(_zz_2) begin
          interruptCtrl_5_io_clears = io_bus_a_payload_data[31 : 0];
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    interruptCtrl_6_io_clears = 32'h0;
    case(_zz_3)
      12'h028 : begin
        if(_zz_2) begin
          interruptCtrl_6_io_clears = io_bus_a_payload_data[31 : 0];
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    interruptCtrl_7_io_clears = 32'h0;
    case(_zz_3)
      12'h030 : begin
        if(_zz_2) begin
          interruptCtrl_7_io_clears = io_bus_a_payload_data[31 : 0];
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    ctrl_io_config_write[0] = _zz_io_config_write;
    ctrl_io_config_write[1] = _zz_io_config_write_1;
    ctrl_io_config_write[2] = _zz_io_config_write_2;
    ctrl_io_config_write[3] = _zz_io_config_write_3;
    ctrl_io_config_write[4] = _zz_io_config_write_4;
    ctrl_io_config_write[5] = _zz_io_config_write_5;
    ctrl_io_config_write[6] = _zz_io_config_write_6;
    ctrl_io_config_write[7] = _zz_io_config_write_7;
    ctrl_io_config_write[8] = _zz_io_config_write_8;
    ctrl_io_config_write[9] = _zz_io_config_write_9;
    ctrl_io_config_write[10] = _zz_io_config_write_10;
    ctrl_io_config_write[11] = _zz_io_config_write_11;
    ctrl_io_config_write[12] = _zz_io_config_write_12;
    ctrl_io_config_write[13] = _zz_io_config_write_13;
    ctrl_io_config_write[14] = _zz_io_config_write_14;
    ctrl_io_config_write[15] = _zz_io_config_write_15;
    ctrl_io_config_write[16] = _zz_io_config_write_16;
    ctrl_io_config_write[17] = _zz_io_config_write_17;
    ctrl_io_config_write[18] = _zz_io_config_write_18;
    ctrl_io_config_write[19] = _zz_io_config_write_19;
    ctrl_io_config_write[20] = _zz_io_config_write_20;
    ctrl_io_config_write[21] = _zz_io_config_write_21;
    ctrl_io_config_write[22] = _zz_io_config_write_22;
    ctrl_io_config_write[23] = _zz_io_config_write_23;
    ctrl_io_config_write[24] = _zz_io_config_write_24;
    ctrl_io_config_write[25] = _zz_io_config_write_25;
    ctrl_io_config_write[26] = _zz_io_config_write_26;
    ctrl_io_config_write[27] = _zz_io_config_write_27;
    ctrl_io_config_write[28] = _zz_io_config_write_28;
    ctrl_io_config_write[29] = _zz_io_config_write_29;
    ctrl_io_config_write[30] = _zz_io_config_write_30;
    ctrl_io_config_write[31] = _zz_io_config_write_31;
  end

  always @(*) begin
    ctrl_io_config_direction[0] = _zz_io_config_direction;
    ctrl_io_config_direction[1] = _zz_io_config_direction_1;
    ctrl_io_config_direction[2] = _zz_io_config_direction_2;
    ctrl_io_config_direction[3] = _zz_io_config_direction_3;
    ctrl_io_config_direction[4] = _zz_io_config_direction_4;
    ctrl_io_config_direction[5] = _zz_io_config_direction_5;
    ctrl_io_config_direction[6] = _zz_io_config_direction_6;
    ctrl_io_config_direction[7] = _zz_io_config_direction_7;
    ctrl_io_config_direction[8] = _zz_io_config_direction_8;
    ctrl_io_config_direction[9] = _zz_io_config_direction_9;
    ctrl_io_config_direction[10] = _zz_io_config_direction_10;
    ctrl_io_config_direction[11] = _zz_io_config_direction_11;
    ctrl_io_config_direction[12] = _zz_io_config_direction_12;
    ctrl_io_config_direction[13] = _zz_io_config_direction_13;
    ctrl_io_config_direction[14] = _zz_io_config_direction_14;
    ctrl_io_config_direction[15] = _zz_io_config_direction_15;
    ctrl_io_config_direction[16] = _zz_io_config_direction_16;
    ctrl_io_config_direction[17] = _zz_io_config_direction_17;
    ctrl_io_config_direction[18] = _zz_io_config_direction_18;
    ctrl_io_config_direction[19] = _zz_io_config_direction_19;
    ctrl_io_config_direction[20] = _zz_io_config_direction_20;
    ctrl_io_config_direction[21] = _zz_io_config_direction_21;
    ctrl_io_config_direction[22] = _zz_io_config_direction_22;
    ctrl_io_config_direction[23] = _zz_io_config_direction_23;
    ctrl_io_config_direction[24] = _zz_io_config_direction_24;
    ctrl_io_config_direction[25] = _zz_io_config_direction_25;
    ctrl_io_config_direction[26] = _zz_io_config_direction_26;
    ctrl_io_config_direction[27] = _zz_io_config_direction_27;
    ctrl_io_config_direction[28] = _zz_io_config_direction_28;
    ctrl_io_config_direction[29] = _zz_io_config_direction_29;
    ctrl_io_config_direction[30] = _zz_io_config_direction_30;
    ctrl_io_config_direction[31] = _zz_io_config_direction_31;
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

  assign io_bus_a_ready = (_zz_io_bus_a_ready && (! _zz_io_bus_a_ready_1));
  always @(*) begin
    _zz_io_bus_d_payload_data = 32'h0;
    case(_zz_3)
      12'h0 : begin
        _zz_io_bus_d_payload_data[31 : 0] = mapper_idCtrl_io_header;
      end
      12'h004 : begin
        _zz_io_bus_d_payload_data[31 : 0] = mapper_idCtrl_io_version;
      end
      12'h008 : begin
        _zz_io_bus_d_payload_data[31 : 0] = {16'h0001,16'h0020};
      end
      12'h018 : begin
        _zz_io_bus_d_payload_data[31 : 0] = interruptCtrl_4_io_pendings;
      end
      12'h01c : begin
        _zz_io_bus_d_payload_data[31 : 0] = io_masks_driver;
      end
      12'h020 : begin
        _zz_io_bus_d_payload_data[31 : 0] = interruptCtrl_5_io_pendings;
      end
      12'h024 : begin
        _zz_io_bus_d_payload_data[31 : 0] = io_masks_driver_1;
      end
      12'h028 : begin
        _zz_io_bus_d_payload_data[31 : 0] = interruptCtrl_6_io_pendings;
      end
      12'h02c : begin
        _zz_io_bus_d_payload_data[31 : 0] = io_masks_driver_2;
      end
      12'h030 : begin
        _zz_io_bus_d_payload_data[31 : 0] = interruptCtrl_7_io_pendings;
      end
      12'h034 : begin
        _zz_io_bus_d_payload_data[31 : 0] = io_masks_driver_3;
      end
      12'h00c : begin
        _zz_io_bus_d_payload_data[0 : 0] = ctrl_io_value[0];
        _zz_io_bus_d_payload_data[1 : 1] = ctrl_io_value[1];
        _zz_io_bus_d_payload_data[2 : 2] = ctrl_io_value[2];
        _zz_io_bus_d_payload_data[3 : 3] = ctrl_io_value[3];
        _zz_io_bus_d_payload_data[4 : 4] = ctrl_io_value[4];
        _zz_io_bus_d_payload_data[5 : 5] = ctrl_io_value[5];
        _zz_io_bus_d_payload_data[6 : 6] = ctrl_io_value[6];
        _zz_io_bus_d_payload_data[7 : 7] = ctrl_io_value[7];
        _zz_io_bus_d_payload_data[8 : 8] = ctrl_io_value[8];
        _zz_io_bus_d_payload_data[9 : 9] = ctrl_io_value[9];
        _zz_io_bus_d_payload_data[10 : 10] = ctrl_io_value[10];
        _zz_io_bus_d_payload_data[11 : 11] = ctrl_io_value[11];
        _zz_io_bus_d_payload_data[12 : 12] = ctrl_io_value[12];
        _zz_io_bus_d_payload_data[13 : 13] = ctrl_io_value[13];
        _zz_io_bus_d_payload_data[14 : 14] = ctrl_io_value[14];
        _zz_io_bus_d_payload_data[15 : 15] = ctrl_io_value[15];
        _zz_io_bus_d_payload_data[16 : 16] = ctrl_io_value[16];
        _zz_io_bus_d_payload_data[17 : 17] = ctrl_io_value[17];
        _zz_io_bus_d_payload_data[18 : 18] = ctrl_io_value[18];
        _zz_io_bus_d_payload_data[19 : 19] = ctrl_io_value[19];
        _zz_io_bus_d_payload_data[20 : 20] = ctrl_io_value[20];
        _zz_io_bus_d_payload_data[21 : 21] = ctrl_io_value[21];
        _zz_io_bus_d_payload_data[22 : 22] = ctrl_io_value[22];
        _zz_io_bus_d_payload_data[23 : 23] = ctrl_io_value[23];
        _zz_io_bus_d_payload_data[24 : 24] = ctrl_io_value[24];
        _zz_io_bus_d_payload_data[25 : 25] = ctrl_io_value[25];
        _zz_io_bus_d_payload_data[26 : 26] = ctrl_io_value[26];
        _zz_io_bus_d_payload_data[27 : 27] = ctrl_io_value[27];
        _zz_io_bus_d_payload_data[28 : 28] = ctrl_io_value[28];
        _zz_io_bus_d_payload_data[29 : 29] = ctrl_io_value[29];
        _zz_io_bus_d_payload_data[30 : 30] = ctrl_io_value[30];
        _zz_io_bus_d_payload_data[31 : 31] = ctrl_io_value[31];
      end
      12'h010 : begin
        _zz_io_bus_d_payload_data[0 : 0] = _zz_io_config_write;
        _zz_io_bus_d_payload_data[1 : 1] = _zz_io_config_write_1;
        _zz_io_bus_d_payload_data[2 : 2] = _zz_io_config_write_2;
        _zz_io_bus_d_payload_data[3 : 3] = _zz_io_config_write_3;
        _zz_io_bus_d_payload_data[4 : 4] = _zz_io_config_write_4;
        _zz_io_bus_d_payload_data[5 : 5] = _zz_io_config_write_5;
        _zz_io_bus_d_payload_data[6 : 6] = _zz_io_config_write_6;
        _zz_io_bus_d_payload_data[7 : 7] = _zz_io_config_write_7;
        _zz_io_bus_d_payload_data[8 : 8] = _zz_io_config_write_8;
        _zz_io_bus_d_payload_data[9 : 9] = _zz_io_config_write_9;
        _zz_io_bus_d_payload_data[10 : 10] = _zz_io_config_write_10;
        _zz_io_bus_d_payload_data[11 : 11] = _zz_io_config_write_11;
        _zz_io_bus_d_payload_data[12 : 12] = _zz_io_config_write_12;
        _zz_io_bus_d_payload_data[13 : 13] = _zz_io_config_write_13;
        _zz_io_bus_d_payload_data[14 : 14] = _zz_io_config_write_14;
        _zz_io_bus_d_payload_data[15 : 15] = _zz_io_config_write_15;
        _zz_io_bus_d_payload_data[16 : 16] = _zz_io_config_write_16;
        _zz_io_bus_d_payload_data[17 : 17] = _zz_io_config_write_17;
        _zz_io_bus_d_payload_data[18 : 18] = _zz_io_config_write_18;
        _zz_io_bus_d_payload_data[19 : 19] = _zz_io_config_write_19;
        _zz_io_bus_d_payload_data[20 : 20] = _zz_io_config_write_20;
        _zz_io_bus_d_payload_data[21 : 21] = _zz_io_config_write_21;
        _zz_io_bus_d_payload_data[22 : 22] = _zz_io_config_write_22;
        _zz_io_bus_d_payload_data[23 : 23] = _zz_io_config_write_23;
        _zz_io_bus_d_payload_data[24 : 24] = _zz_io_config_write_24;
        _zz_io_bus_d_payload_data[25 : 25] = _zz_io_config_write_25;
        _zz_io_bus_d_payload_data[26 : 26] = _zz_io_config_write_26;
        _zz_io_bus_d_payload_data[27 : 27] = _zz_io_config_write_27;
        _zz_io_bus_d_payload_data[28 : 28] = _zz_io_config_write_28;
        _zz_io_bus_d_payload_data[29 : 29] = _zz_io_config_write_29;
        _zz_io_bus_d_payload_data[30 : 30] = _zz_io_config_write_30;
        _zz_io_bus_d_payload_data[31 : 31] = _zz_io_config_write_31;
      end
      12'h014 : begin
        _zz_io_bus_d_payload_data[0 : 0] = _zz_io_config_direction;
        _zz_io_bus_d_payload_data[1 : 1] = _zz_io_config_direction_1;
        _zz_io_bus_d_payload_data[2 : 2] = _zz_io_config_direction_2;
        _zz_io_bus_d_payload_data[3 : 3] = _zz_io_config_direction_3;
        _zz_io_bus_d_payload_data[4 : 4] = _zz_io_config_direction_4;
        _zz_io_bus_d_payload_data[5 : 5] = _zz_io_config_direction_5;
        _zz_io_bus_d_payload_data[6 : 6] = _zz_io_config_direction_6;
        _zz_io_bus_d_payload_data[7 : 7] = _zz_io_config_direction_7;
        _zz_io_bus_d_payload_data[8 : 8] = _zz_io_config_direction_8;
        _zz_io_bus_d_payload_data[9 : 9] = _zz_io_config_direction_9;
        _zz_io_bus_d_payload_data[10 : 10] = _zz_io_config_direction_10;
        _zz_io_bus_d_payload_data[11 : 11] = _zz_io_config_direction_11;
        _zz_io_bus_d_payload_data[12 : 12] = _zz_io_config_direction_12;
        _zz_io_bus_d_payload_data[13 : 13] = _zz_io_config_direction_13;
        _zz_io_bus_d_payload_data[14 : 14] = _zz_io_config_direction_14;
        _zz_io_bus_d_payload_data[15 : 15] = _zz_io_config_direction_15;
        _zz_io_bus_d_payload_data[16 : 16] = _zz_io_config_direction_16;
        _zz_io_bus_d_payload_data[17 : 17] = _zz_io_config_direction_17;
        _zz_io_bus_d_payload_data[18 : 18] = _zz_io_config_direction_18;
        _zz_io_bus_d_payload_data[19 : 19] = _zz_io_config_direction_19;
        _zz_io_bus_d_payload_data[20 : 20] = _zz_io_config_direction_20;
        _zz_io_bus_d_payload_data[21 : 21] = _zz_io_config_direction_21;
        _zz_io_bus_d_payload_data[22 : 22] = _zz_io_config_direction_22;
        _zz_io_bus_d_payload_data[23 : 23] = _zz_io_config_direction_23;
        _zz_io_bus_d_payload_data[24 : 24] = _zz_io_config_direction_24;
        _zz_io_bus_d_payload_data[25 : 25] = _zz_io_config_direction_25;
        _zz_io_bus_d_payload_data[26 : 26] = _zz_io_config_direction_26;
        _zz_io_bus_d_payload_data[27 : 27] = _zz_io_config_direction_27;
        _zz_io_bus_d_payload_data[28 : 28] = _zz_io_config_direction_28;
        _zz_io_bus_d_payload_data[29 : 29] = _zz_io_config_direction_29;
        _zz_io_bus_d_payload_data[30 : 30] = _zz_io_config_direction_30;
        _zz_io_bus_d_payload_data[31 : 31] = _zz_io_config_direction_31;
      end
      default : begin
      end
    endcase
  end

  assign _zz_io_bus_d_payload_opcode_1 = ((|(io_bus_a_payload_opcode == A_GET)) ? D_ACCESS_ACK_DATA : D_ACCESS_ACK);
  assign _zz_io_bus_d_payload_opcode = _zz_io_bus_d_payload_opcode_1;
  always @(*) begin
    _zz_io_bus_a_ready = io_bus_d_ready;
    if(when_Stream_l477) begin
      _zz_io_bus_a_ready = 1'b1;
    end
  end

  assign when_Stream_l477 = (! _zz_io_bus_d_valid);
  assign _zz_io_bus_d_valid = _zz_io_bus_d_valid_1;
  assign _zz_io_bus_d_payload_opcode_2 = _zz_io_bus_d_payload_opcode_3;
  assign io_bus_d_valid = _zz_io_bus_d_valid;
  assign io_bus_d_payload_opcode = _zz_io_bus_d_payload_opcode_2;
  assign io_bus_d_payload_param = _zz_io_bus_d_payload_param;
  assign io_bus_d_payload_source = _zz_io_bus_d_payload_source;
  assign io_bus_d_payload_size = _zz_io_bus_d_payload_size;
  assign io_bus_d_payload_denied = _zz_io_bus_d_payload_denied;
  assign io_bus_d_payload_data = _zz_io_bus_d_payload_data_1;
  assign io_bus_d_payload_corrupt = _zz_io_bus_d_payload_corrupt;
  always @(posedge clk or posedge reset) begin
    if(reset) begin
      io_masks_driver <= 32'h0;
      io_masks_driver_1 <= 32'h0;
      io_masks_driver_2 <= 32'h0;
      io_masks_driver_3 <= 32'h0;
      _zz_io_config_write <= 1'b0;
      _zz_io_config_direction <= 1'b0;
      _zz_io_config_write_1 <= 1'b0;
      _zz_io_config_direction_1 <= 1'b0;
      _zz_io_config_write_2 <= 1'b0;
      _zz_io_config_direction_2 <= 1'b0;
      _zz_io_config_write_3 <= 1'b0;
      _zz_io_config_direction_3 <= 1'b0;
      _zz_io_config_write_4 <= 1'b0;
      _zz_io_config_direction_4 <= 1'b0;
      _zz_io_config_write_5 <= 1'b0;
      _zz_io_config_direction_5 <= 1'b0;
      _zz_io_config_write_6 <= 1'b0;
      _zz_io_config_direction_6 <= 1'b0;
      _zz_io_config_write_7 <= 1'b0;
      _zz_io_config_direction_7 <= 1'b0;
      _zz_io_config_write_8 <= 1'b0;
      _zz_io_config_direction_8 <= 1'b0;
      _zz_io_config_write_9 <= 1'b0;
      _zz_io_config_direction_9 <= 1'b0;
      _zz_io_config_write_10 <= 1'b0;
      _zz_io_config_direction_10 <= 1'b0;
      _zz_io_config_write_11 <= 1'b0;
      _zz_io_config_direction_11 <= 1'b0;
      _zz_io_config_write_12 <= 1'b0;
      _zz_io_config_direction_12 <= 1'b0;
      _zz_io_config_write_13 <= 1'b0;
      _zz_io_config_direction_13 <= 1'b0;
      _zz_io_config_write_14 <= 1'b0;
      _zz_io_config_direction_14 <= 1'b0;
      _zz_io_config_write_15 <= 1'b0;
      _zz_io_config_direction_15 <= 1'b0;
      _zz_io_config_write_16 <= 1'b0;
      _zz_io_config_direction_16 <= 1'b0;
      _zz_io_config_write_17 <= 1'b0;
      _zz_io_config_direction_17 <= 1'b0;
      _zz_io_config_write_18 <= 1'b0;
      _zz_io_config_direction_18 <= 1'b0;
      _zz_io_config_write_19 <= 1'b0;
      _zz_io_config_direction_19 <= 1'b0;
      _zz_io_config_write_20 <= 1'b0;
      _zz_io_config_direction_20 <= 1'b0;
      _zz_io_config_write_21 <= 1'b0;
      _zz_io_config_direction_21 <= 1'b0;
      _zz_io_config_write_22 <= 1'b0;
      _zz_io_config_direction_22 <= 1'b0;
      _zz_io_config_write_23 <= 1'b0;
      _zz_io_config_direction_23 <= 1'b0;
      _zz_io_config_write_24 <= 1'b0;
      _zz_io_config_direction_24 <= 1'b0;
      _zz_io_config_write_25 <= 1'b0;
      _zz_io_config_direction_25 <= 1'b0;
      _zz_io_config_write_26 <= 1'b0;
      _zz_io_config_direction_26 <= 1'b0;
      _zz_io_config_write_27 <= 1'b0;
      _zz_io_config_direction_27 <= 1'b0;
      _zz_io_config_write_28 <= 1'b0;
      _zz_io_config_direction_28 <= 1'b0;
      _zz_io_config_write_29 <= 1'b0;
      _zz_io_config_direction_29 <= 1'b0;
      _zz_io_config_write_30 <= 1'b0;
      _zz_io_config_direction_30 <= 1'b0;
      _zz_io_config_write_31 <= 1'b0;
      _zz_io_config_direction_31 <= 1'b0;
      _zz_io_bus_d_valid_1 <= 1'b0;
    end else begin
      if(_zz_io_bus_a_ready) begin
        _zz_io_bus_d_valid_1 <= ((io_bus_a_valid && (! _zz_io_bus_a_ready_1)) && 1'b1);
      end
      case(_zz_3)
        12'h01c : begin
          if(_zz_2) begin
            io_masks_driver <= io_bus_a_payload_data[31 : 0];
          end
        end
        12'h024 : begin
          if(_zz_2) begin
            io_masks_driver_1 <= io_bus_a_payload_data[31 : 0];
          end
        end
        12'h02c : begin
          if(_zz_2) begin
            io_masks_driver_2 <= io_bus_a_payload_data[31 : 0];
          end
        end
        12'h034 : begin
          if(_zz_2) begin
            io_masks_driver_3 <= io_bus_a_payload_data[31 : 0];
          end
        end
        12'h010 : begin
          if(_zz_2) begin
            _zz_io_config_write <= io_bus_a_payload_data[0];
            _zz_io_config_write_1 <= io_bus_a_payload_data[1];
            _zz_io_config_write_2 <= io_bus_a_payload_data[2];
            _zz_io_config_write_3 <= io_bus_a_payload_data[3];
            _zz_io_config_write_4 <= io_bus_a_payload_data[4];
            _zz_io_config_write_5 <= io_bus_a_payload_data[5];
            _zz_io_config_write_6 <= io_bus_a_payload_data[6];
            _zz_io_config_write_7 <= io_bus_a_payload_data[7];
            _zz_io_config_write_8 <= io_bus_a_payload_data[8];
            _zz_io_config_write_9 <= io_bus_a_payload_data[9];
            _zz_io_config_write_10 <= io_bus_a_payload_data[10];
            _zz_io_config_write_11 <= io_bus_a_payload_data[11];
            _zz_io_config_write_12 <= io_bus_a_payload_data[12];
            _zz_io_config_write_13 <= io_bus_a_payload_data[13];
            _zz_io_config_write_14 <= io_bus_a_payload_data[14];
            _zz_io_config_write_15 <= io_bus_a_payload_data[15];
            _zz_io_config_write_16 <= io_bus_a_payload_data[16];
            _zz_io_config_write_17 <= io_bus_a_payload_data[17];
            _zz_io_config_write_18 <= io_bus_a_payload_data[18];
            _zz_io_config_write_19 <= io_bus_a_payload_data[19];
            _zz_io_config_write_20 <= io_bus_a_payload_data[20];
            _zz_io_config_write_21 <= io_bus_a_payload_data[21];
            _zz_io_config_write_22 <= io_bus_a_payload_data[22];
            _zz_io_config_write_23 <= io_bus_a_payload_data[23];
            _zz_io_config_write_24 <= io_bus_a_payload_data[24];
            _zz_io_config_write_25 <= io_bus_a_payload_data[25];
            _zz_io_config_write_26 <= io_bus_a_payload_data[26];
            _zz_io_config_write_27 <= io_bus_a_payload_data[27];
            _zz_io_config_write_28 <= io_bus_a_payload_data[28];
            _zz_io_config_write_29 <= io_bus_a_payload_data[29];
            _zz_io_config_write_30 <= io_bus_a_payload_data[30];
            _zz_io_config_write_31 <= io_bus_a_payload_data[31];
          end
        end
        12'h014 : begin
          if(_zz_2) begin
            _zz_io_config_direction <= io_bus_a_payload_data[0];
            _zz_io_config_direction_1 <= io_bus_a_payload_data[1];
            _zz_io_config_direction_2 <= io_bus_a_payload_data[2];
            _zz_io_config_direction_3 <= io_bus_a_payload_data[3];
            _zz_io_config_direction_4 <= io_bus_a_payload_data[4];
            _zz_io_config_direction_5 <= io_bus_a_payload_data[5];
            _zz_io_config_direction_6 <= io_bus_a_payload_data[6];
            _zz_io_config_direction_7 <= io_bus_a_payload_data[7];
            _zz_io_config_direction_8 <= io_bus_a_payload_data[8];
            _zz_io_config_direction_9 <= io_bus_a_payload_data[9];
            _zz_io_config_direction_10 <= io_bus_a_payload_data[10];
            _zz_io_config_direction_11 <= io_bus_a_payload_data[11];
            _zz_io_config_direction_12 <= io_bus_a_payload_data[12];
            _zz_io_config_direction_13 <= io_bus_a_payload_data[13];
            _zz_io_config_direction_14 <= io_bus_a_payload_data[14];
            _zz_io_config_direction_15 <= io_bus_a_payload_data[15];
            _zz_io_config_direction_16 <= io_bus_a_payload_data[16];
            _zz_io_config_direction_17 <= io_bus_a_payload_data[17];
            _zz_io_config_direction_18 <= io_bus_a_payload_data[18];
            _zz_io_config_direction_19 <= io_bus_a_payload_data[19];
            _zz_io_config_direction_20 <= io_bus_a_payload_data[20];
            _zz_io_config_direction_21 <= io_bus_a_payload_data[21];
            _zz_io_config_direction_22 <= io_bus_a_payload_data[22];
            _zz_io_config_direction_23 <= io_bus_a_payload_data[23];
            _zz_io_config_direction_24 <= io_bus_a_payload_data[24];
            _zz_io_config_direction_25 <= io_bus_a_payload_data[25];
            _zz_io_config_direction_26 <= io_bus_a_payload_data[26];
            _zz_io_config_direction_27 <= io_bus_a_payload_data[27];
            _zz_io_config_direction_28 <= io_bus_a_payload_data[28];
            _zz_io_config_direction_29 <= io_bus_a_payload_data[29];
            _zz_io_config_direction_30 <= io_bus_a_payload_data[30];
            _zz_io_config_direction_31 <= io_bus_a_payload_data[31];
          end
        end
        default : begin
        end
      endcase
    end
  end

  always @(posedge clk) begin
    if(_zz_io_bus_a_ready) begin
      _zz_io_bus_d_payload_opcode_3 <= _zz_io_bus_d_payload_opcode;
      _zz_io_bus_d_payload_param <= 3'b000;
      _zz_io_bus_d_payload_source <= io_bus_a_payload_source;
      _zz_io_bus_d_payload_size <= io_bus_a_payload_size;
      _zz_io_bus_d_payload_denied <= 1'b0;
      _zz_io_bus_d_payload_data_1 <= _zz_io_bus_d_payload_data;
      _zz_io_bus_d_payload_corrupt <= 1'b0;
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
  localparam Ids_Gpio = 5'd0;
  localparam Ids_Pio = 5'd1;
  localparam Ids_Pwm = 5'd2;
  localparam Ids_Uart = 5'd3;
  localparam Ids_I2cController = 5'd4;
  localparam Ids_I2cDevice = 5'd5;
  localparam Ids_SpiController = 5'd6;
  localparam Ids_SpiXipController = 5'd7;
  localparam Ids_SpiDevice = 5'd8;
  localparam Ids_AesAccelerator = 5'd9;
  localparam Ids_AesMaskedAccelerator = 5'd10;
  localparam Ids_Reset = 5'd11;
  localparam Ids_Clock = 5'd12;
  localparam Ids_Pinmux = 5'd13;
  localparam Ids_Semaphore = 5'd14;
  localparam Ids_Mailbox = 5'd15;
  localparam Ids_Prng = 5'd16;
  localparam Ids_Trng = 5'd17;
  localparam Ids_Crc8 = 5'd18;
  localparam Ids_Crc16 = 5'd19;
  localparam Ids_Crc32 = 5'd20;
  localparam Ids_Watchdog = 5'd21;
  localparam Ids_Esm = 5'd22;
  localparam Ids_Timer = 5'd23;
  localparam Ids_Syscon = 5'd24;

  wire       [15:0]   _zz_header;
  wire       [4:0]    _zz_header_1;
  wire       [31:0]   header;
  wire       [31:0]   version;

  assign _zz_header_1 = Ids_Gpio;
  assign _zz_header = {11'd0, _zz_header_1};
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
