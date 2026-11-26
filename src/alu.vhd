-- alu.vhd
-- Owner: M8   Name: ________
-- Only ieee.std_logic_1164 is allowed (no numeric_std, no +, -, sll, srl).
library ieee;
use ieee.std_logic_1164.all;

entity alu is
  port (
    a : in std_logic_vector(3 downto 0);
    b : in std_logic_vector(3 downto 0);
    opcode : in std_logic_vector(3 downto 0);
    result : out std_logic_vector(7 downto 0)
  );
end entity alu;

architecture structural of alu is
begin
  -- TODO: M8 implements this block. Do NOT change the port list without telling the team.
end architecture structural;
