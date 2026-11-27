-- alu.vhd
-- Owner: M8   Name: Ziad Khairy
-- Only ieee.std_logic_1164 is allowed (no numeric_std, no +, -, sll, srl).
library ieee;
use ieee.std_logic_1164.all;

entity alu is
  port (
    a      : in std_logic_vector(3 downto 0);
    b      : in std_logic_vector(3 downto 0);
    opcode : in std_logic_vector(3 downto 0);
    result : out std_logic_vector(7 downto 0)
  );
end entity alu;

architecture structural of alu is
  -- Decoder select signals
  signal sel_add   : std_logic;
  signal sel_sub   : std_logic;
  signal sel_inc   : std_logic;
  signal sel_dec   : std_logic;
  signal sel_rotr  : std_logic;
  signal sel_rotl  : std_logic;
  signal sel_merge : std_logic;
  signal sel_shl   : std_logic;
  signal sel_arith : std_logic;

  -- Arithmetic path signals
  signal y_cond   : std_logic_vector(3 downto 0);
  signal cin_sig  : std_logic;
  signal sum_out  : std_logic_vector(3 downto 0);
  signal cout_sig : std_logic;

  -- Logic & shift outputs
  signal rotr_out  : std_logic_vector(3 downto 0);
  signal rotl_out  : std_logic_vector(3 downto 0);
  signal merge_out : std_logic_vector(7 downto 0);
  signal shl_out   : std_logic_vector(7 downto 0);
begin

  -- Active high when any arithmetic operation is selected
  sel_arith <= sel_add or sel_sub or sel_inc or sel_dec;

  -- M6: Opcode Decoder
  u_decoder : entity work.decoder
    port map (
      opcode    => opcode,
      sel_add   => sel_add,
      sel_sub   => sel_sub,
      sel_inc   => sel_inc,
      sel_dec   => sel_dec,
      sel_rotr  => sel_rotr,
      sel_rotl  => sel_rotl,
      sel_merge => sel_merge,
      sel_shl   => sel_shl
    );

  -- M3: Operand Conditioning
  u_operand_cond : entity work.operand_cond
    port map (
      b       => b,
      sel_add => sel_add,
      sel_sub => sel_sub,
      sel_inc => sel_inc,
      sel_dec => sel_dec,
      y       => y_cond,
      cin     => cin_sig
    );

  -- M2: 4-bit Ripple Carry Adder
  u_rca4 : entity work.rca4
    port map (
      a    => a,
      b    => y_cond,
      cin  => cin_sig,
      s    => sum_out,
      cout => cout_sig
    );

  -- M4: 4-bit Rotate Right
  u_rotr : entity work.rot_right4
    port map (
      b => b,
      y => rotr_out
    );

  -- M4: 4-bit Rotate Left
  u_rotl : entity work.rot_left4
    port map (
      b => b,
      y => rotl_out
    );

  -- M5: 8-bit Merge
  u_merge : entity work.merge8
    port map (
      a => a,
      b => b,
      y => merge_out
    );

  -- M5: 8-bit Shift Left
  u_shl : entity work.shl8
    port map (
      a => a,
      b => b,
      y => shl_out
    );

  -- M7: AND-OR One-Hot Output Multiplexer
  u_mux : entity work.alu_mux
    port map (
      sel_arith => sel_arith,
      sel_rotr  => sel_rotr,
      sel_rotl  => sel_rotl,
      sel_merge => sel_merge,
      sel_shl   => sel_shl,
      s         => sum_out,
      rotr      => rotr_out,
      rotl      => rotl_out,
      merge     => merge_out,
      shl       => shl_out,
      result    => result
    );

end architecture structural;