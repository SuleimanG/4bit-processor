-- decoder.vhd
-- Owner: M6   Name: ________
-- Only ieee.std_logic_1164 is allowed (no numeric_std, no +, -, sll, srl).
library ieee;
use ieee.std_logic_1164.all;

entity decoder is
  port (
    opcode : in std_logic_vector(3 downto 0);
    sel_add : out std_logic;
    sel_sub : out std_logic;
    sel_inc : out std_logic;
    sel_dec : out std_logic;
    sel_rotr : out std_logic;
    sel_rotl : out std_logic;
    sel_merge : out std_logic;
    sel_shl : out std_logic
  );
end entity decoder;

architecture structural of decoder is
begin
  -- TODO: M6 implements this block. Do NOT change the port list without telling the team.
end architecture structural;
