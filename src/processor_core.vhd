-- processor_core.vhd
-- Owner: M8   Name: ________
-- Only ieee.std_logic_1164 is allowed (no numeric_std, no +, -, sll, srl).
library ieee;
use ieee.std_logic_1164.all;

entity processor_core is
  port (
    clk : in std_logic;
    a : in std_logic_vector(3 downto 0);
    b : in std_logic_vector(3 downto 0);
    opcode : in std_logic_vector(3 downto 0);
    output_bus : out std_logic_vector(7 downto 0)
  );
end entity processor_core;

architecture structural of processor_core is
begin
  -- TODO: M8 implements this block. Do NOT change the port list without telling the team.
end architecture structural;
