-- operand_cond.vhd
-- Owner: M3   Name: ________
-- Only ieee.std_logic_1164 is allowed (no numeric_std, no +, -, sll, srl).
library ieee;
use ieee.std_logic_1164.all;

entity operand_cond is
  port (
    b : in std_logic_vector(3 downto 0);
    sel_add : in std_logic;
    sel_sub : in std_logic;
    sel_inc : in std_logic;
    sel_dec : in std_logic;
    y : out std_logic_vector(3 downto 0);
    cin : out std_logic
  );
end entity operand_cond;

architecture structural of operand_cond is
begin
  -- TODO: M3 implements this block. Do NOT change the port list without telling the team.
end architecture structural;
