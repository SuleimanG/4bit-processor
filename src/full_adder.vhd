-- full_adder.vhd
-- Owner: M1   Name: ________
-- Only ieee.std_logic_1164 is allowed (no numeric_std, no +, -, sll, srl).
library ieee;
use ieee.std_logic_1164.all;

entity full_adder is
  port (
    a : in std_logic;
    b : in std_logic;
    cin : in std_logic;
    s : out std_logic;
    cout : out std_logic
  );
end entity full_adder;

architecture structural of full_adder is
begin
  -- TODO: M1 implements this block. Do NOT change the port list without telling the team.
end architecture structural;
