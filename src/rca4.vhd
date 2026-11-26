-- rca4.vhd
-- Owner: M2   Name: ________
-- Only ieee.std_logic_1164 is allowed (no numeric_std, no +, -, sll, srl).
library ieee;
use ieee.std_logic_1164.all;

entity rca4 is
  port (
    a : in std_logic_vector(3 downto 0);
    b : in std_logic_vector(3 downto 0);
    cin : in std_logic;
    s : out std_logic_vector(3 downto 0);
    cout : out std_logic
  );
end entity rca4;

architecture structural of rca4 is
begin
  -- TODO: M2 implements this block. Do NOT change the port list without telling the team.
end architecture structural;
