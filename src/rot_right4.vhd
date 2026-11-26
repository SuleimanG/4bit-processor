-- rot_right4.vhd
-- Owner: M4   Name: ________
-- Only ieee.std_logic_1164 is allowed (no numeric_std, no +, -, sll, srl).
library ieee;
use ieee.std_logic_1164.all;

entity rot_right4 is
  port (
    b : in std_logic_vector(3 downto 0);
    y : out std_logic_vector(3 downto 0)
  );
end entity rot_right4;

architecture structural of rot_right4 is
begin
  -- TODO: M4 implements this block. Do NOT change the port list without telling the team.
end architecture structural;
