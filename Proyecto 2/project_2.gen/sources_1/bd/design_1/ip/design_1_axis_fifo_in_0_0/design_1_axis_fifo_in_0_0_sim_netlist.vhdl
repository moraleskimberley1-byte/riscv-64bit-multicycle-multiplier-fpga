-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
-- Date        : Tue Nov 25 23:06:43 2025
-- Host        : KIM running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/KIMOA/Desktop/FPGA_Proyectos/proyecto_arqui2/project_2/project_2.gen/sources_1/bd/design_1/ip/design_1_axis_fifo_in_0_0/design_1_axis_fifo_in_0_0_sim_netlist.vhdl
-- Design      : design_1_axis_fifo_in_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_axis_fifo_in_0_0_axis_fifo_in is
  port (
    fifo_wr : out STD_LOGIC;
    data_out : out STD_LOGIC_VECTOR ( 64 downto 0 );
    s00_axis_aclk : in STD_LOGIC;
    fifo_full : in STD_LOGIC;
    s00_axis_tvalid : in STD_LOGIC;
    s00_axis_aresetn : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 64 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_axis_fifo_in_0_0_axis_fifo_in : entity is "axis_fifo_in";
end design_1_axis_fifo_in_0_0_axis_fifo_in;

architecture STRUCTURE of design_1_axis_fifo_in_0_0_axis_fifo_in is
  signal \data_out_reg[64]_i_2_n_0\ : STD_LOGIC;
  signal fifo_wr_reg_i_1_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
begin
\data_out_reg[64]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s00_axis_aresetn,
      O => p_0_in
    );
\data_out_reg[64]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => s00_axis_tvalid,
      I1 => fifo_full,
      O => \data_out_reg[64]_i_2_n_0\
    );
\data_out_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(0),
      Q => data_out(0),
      R => p_0_in
    );
\data_out_reg_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(10),
      Q => data_out(10),
      R => p_0_in
    );
\data_out_reg_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(11),
      Q => data_out(11),
      R => p_0_in
    );
\data_out_reg_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(12),
      Q => data_out(12),
      R => p_0_in
    );
\data_out_reg_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(13),
      Q => data_out(13),
      R => p_0_in
    );
\data_out_reg_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(14),
      Q => data_out(14),
      R => p_0_in
    );
\data_out_reg_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(15),
      Q => data_out(15),
      R => p_0_in
    );
\data_out_reg_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(16),
      Q => data_out(16),
      R => p_0_in
    );
\data_out_reg_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(17),
      Q => data_out(17),
      R => p_0_in
    );
\data_out_reg_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(18),
      Q => data_out(18),
      R => p_0_in
    );
\data_out_reg_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(19),
      Q => data_out(19),
      R => p_0_in
    );
\data_out_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(1),
      Q => data_out(1),
      R => p_0_in
    );
\data_out_reg_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(20),
      Q => data_out(20),
      R => p_0_in
    );
\data_out_reg_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(21),
      Q => data_out(21),
      R => p_0_in
    );
\data_out_reg_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(22),
      Q => data_out(22),
      R => p_0_in
    );
\data_out_reg_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(23),
      Q => data_out(23),
      R => p_0_in
    );
\data_out_reg_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(24),
      Q => data_out(24),
      R => p_0_in
    );
\data_out_reg_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(25),
      Q => data_out(25),
      R => p_0_in
    );
\data_out_reg_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(26),
      Q => data_out(26),
      R => p_0_in
    );
\data_out_reg_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(27),
      Q => data_out(27),
      R => p_0_in
    );
\data_out_reg_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(28),
      Q => data_out(28),
      R => p_0_in
    );
\data_out_reg_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(29),
      Q => data_out(29),
      R => p_0_in
    );
\data_out_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(2),
      Q => data_out(2),
      R => p_0_in
    );
\data_out_reg_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(30),
      Q => data_out(30),
      R => p_0_in
    );
\data_out_reg_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(31),
      Q => data_out(31),
      R => p_0_in
    );
\data_out_reg_reg[32]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(32),
      Q => data_out(32),
      R => p_0_in
    );
\data_out_reg_reg[33]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(33),
      Q => data_out(33),
      R => p_0_in
    );
\data_out_reg_reg[34]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(34),
      Q => data_out(34),
      R => p_0_in
    );
\data_out_reg_reg[35]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(35),
      Q => data_out(35),
      R => p_0_in
    );
\data_out_reg_reg[36]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(36),
      Q => data_out(36),
      R => p_0_in
    );
\data_out_reg_reg[37]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(37),
      Q => data_out(37),
      R => p_0_in
    );
\data_out_reg_reg[38]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(38),
      Q => data_out(38),
      R => p_0_in
    );
\data_out_reg_reg[39]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(39),
      Q => data_out(39),
      R => p_0_in
    );
\data_out_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(3),
      Q => data_out(3),
      R => p_0_in
    );
\data_out_reg_reg[40]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(40),
      Q => data_out(40),
      R => p_0_in
    );
\data_out_reg_reg[41]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(41),
      Q => data_out(41),
      R => p_0_in
    );
\data_out_reg_reg[42]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(42),
      Q => data_out(42),
      R => p_0_in
    );
\data_out_reg_reg[43]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(43),
      Q => data_out(43),
      R => p_0_in
    );
\data_out_reg_reg[44]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(44),
      Q => data_out(44),
      R => p_0_in
    );
\data_out_reg_reg[45]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(45),
      Q => data_out(45),
      R => p_0_in
    );
\data_out_reg_reg[46]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(46),
      Q => data_out(46),
      R => p_0_in
    );
\data_out_reg_reg[47]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(47),
      Q => data_out(47),
      R => p_0_in
    );
\data_out_reg_reg[48]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(48),
      Q => data_out(48),
      R => p_0_in
    );
\data_out_reg_reg[49]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(49),
      Q => data_out(49),
      R => p_0_in
    );
\data_out_reg_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(4),
      Q => data_out(4),
      R => p_0_in
    );
\data_out_reg_reg[50]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(50),
      Q => data_out(50),
      R => p_0_in
    );
\data_out_reg_reg[51]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(51),
      Q => data_out(51),
      R => p_0_in
    );
\data_out_reg_reg[52]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(52),
      Q => data_out(52),
      R => p_0_in
    );
\data_out_reg_reg[53]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(53),
      Q => data_out(53),
      R => p_0_in
    );
\data_out_reg_reg[54]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(54),
      Q => data_out(54),
      R => p_0_in
    );
\data_out_reg_reg[55]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(55),
      Q => data_out(55),
      R => p_0_in
    );
\data_out_reg_reg[56]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(56),
      Q => data_out(56),
      R => p_0_in
    );
\data_out_reg_reg[57]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(57),
      Q => data_out(57),
      R => p_0_in
    );
\data_out_reg_reg[58]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(58),
      Q => data_out(58),
      R => p_0_in
    );
\data_out_reg_reg[59]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(59),
      Q => data_out(59),
      R => p_0_in
    );
\data_out_reg_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(5),
      Q => data_out(5),
      R => p_0_in
    );
\data_out_reg_reg[60]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(60),
      Q => data_out(60),
      R => p_0_in
    );
\data_out_reg_reg[61]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(61),
      Q => data_out(61),
      R => p_0_in
    );
\data_out_reg_reg[62]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(62),
      Q => data_out(62),
      R => p_0_in
    );
\data_out_reg_reg[63]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(63),
      Q => data_out(63),
      R => p_0_in
    );
\data_out_reg_reg[64]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(64),
      Q => data_out(64),
      R => p_0_in
    );
\data_out_reg_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(6),
      Q => data_out(6),
      R => p_0_in
    );
\data_out_reg_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(7),
      Q => data_out(7),
      R => p_0_in
    );
\data_out_reg_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(8),
      Q => data_out(8),
      R => p_0_in
    );
\data_out_reg_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => \data_out_reg[64]_i_2_n_0\,
      D => D(9),
      Q => data_out(9),
      R => p_0_in
    );
fifo_wr_reg_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => fifo_full,
      I1 => s00_axis_tvalid,
      I2 => s00_axis_aresetn,
      O => fifo_wr_reg_i_1_n_0
    );
fifo_wr_reg_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axis_aclk,
      CE => '1',
      D => fifo_wr_reg_i_1_n_0,
      Q => fifo_wr,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_axis_fifo_in_0_0 is
  port (
    s00_axis_aclk : in STD_LOGIC;
    s00_axis_aresetn : in STD_LOGIC;
    s00_axis_tready : out STD_LOGIC;
    s00_axis_tdata : in STD_LOGIC_VECTOR ( 63 downto 0 );
    s00_axis_tstrb : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s00_axis_tlast : in STD_LOGIC;
    s00_axis_tvalid : in STD_LOGIC;
    data_out : out STD_LOGIC_VECTOR ( 64 downto 0 );
    fifo_full : in STD_LOGIC;
    fifo_wr : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_axis_fifo_in_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_axis_fifo_in_0_0 : entity is "design_1_axis_fifo_in_0_0,axis_fifo_in,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_axis_fifo_in_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_axis_fifo_in_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_axis_fifo_in_0_0 : entity is "axis_fifo_in,Vivado 2024.2";
end design_1_axis_fifo_in_0_0;

architecture STRUCTURE of design_1_axis_fifo_in_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of s00_axis_aclk : signal is "xilinx.com:signal:clock:1.0 s00_axis_aclk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of s00_axis_aclk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of s00_axis_aclk : signal is "XIL_INTERFACENAME s00_axis_aclk, ASSOCIATED_BUSIF s00_axis, ASSOCIATED_RESET s00_axis_aresetn, FREQ_HZ 99999001, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axis_aresetn : signal is "xilinx.com:signal:reset:1.0 s00_axis_aresetn RST";
  attribute X_INTERFACE_MODE of s00_axis_aresetn : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s00_axis_aresetn : signal is "XIL_INTERFACENAME s00_axis_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axis_tlast : signal is "xilinx.com:interface:axis:1.0 s00_axis TLAST";
  attribute X_INTERFACE_INFO of s00_axis_tready : signal is "xilinx.com:interface:axis:1.0 s00_axis TREADY";
  attribute X_INTERFACE_MODE of s00_axis_tready : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s00_axis_tready : signal is "XIL_INTERFACENAME s00_axis, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 s00_axis TVALID";
  attribute X_INTERFACE_INFO of s00_axis_tdata : signal is "xilinx.com:interface:axis:1.0 s00_axis TDATA";
  attribute X_INTERFACE_INFO of s00_axis_tstrb : signal is "xilinx.com:interface:axis:1.0 s00_axis TSTRB";
begin
inst: entity work.design_1_axis_fifo_in_0_0_axis_fifo_in
     port map (
      D(64) => s00_axis_tlast,
      D(63 downto 0) => s00_axis_tdata(63 downto 0),
      data_out(64 downto 0) => data_out(64 downto 0),
      fifo_full => fifo_full,
      fifo_wr => fifo_wr,
      s00_axis_aclk => s00_axis_aclk,
      s00_axis_aresetn => s00_axis_aresetn,
      s00_axis_tvalid => s00_axis_tvalid
    );
s00_axis_tready_INST_0: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => fifo_full,
      O => s00_axis_tready
    );
end STRUCTURE;
